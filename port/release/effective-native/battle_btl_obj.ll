; ModuleID = '/src/src/battle/btl_obj.c'
source_filename = "/src/src/battle/btl_obj.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlObjVec = type { float, float, float, float }
%struct.BtlResFile = type { i32, i32, i32, i32 }
%struct.BtlObjDrawList = type { [32 x i32], i32 }
%struct.Vec4 = type { float, float, float, float }
%struct.BtlObjPoolE0 = type { %struct.SListNode, [140 x i8], %struct.Vec4, %struct.Vec4, [48 x i8] }
%struct.SListNode = type { i32 }
%struct.BtlObjPool70 = type { %struct.SListNode, [108 x i8] }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.BtlObjBox8 = type { [3 x float], [3 x float] }
%struct.BtlObjView = type { i32, [28 x i8], %struct.Vec4, [16 x i8], float, float, [8 x i8] }

@gBtlObjWork = external local_unnamed_addr global i32, align 4
@sPortObjTbl = internal global [32 x i32] zeroinitializer, align 16, !dbg !0
@gCommonRes = external local_unnamed_addr global i32, align 4
@__const.BtlObjLight_SetDir.eye = private unnamed_addr constant %struct.BtlObjVec { float 0.000000e+00, float 0xBFF9999980000000, float 0.000000e+00, float 1.000000e+00 }, align 8
@sPortObjExtras = internal unnamed_addr global i32 0, align 4, !dbg !361
@sPortObjExtra = internal unnamed_addr global [64 x i32] zeroinitializer, align 16, !dbg !356
@BtlObj_UpdateBounds.dump = internal unnamed_addr global i32 -1, align 4, !dbg !235
@BtlObj_UpdateBounds.seen = internal unnamed_addr global [32 x i32] zeroinitializer, align 16, !dbg !283
@BtlObj_UpdateBounds.seenN = internal unnamed_addr global i32 0, align 4, !dbg !288
@BtlObj_UpdateBounds.seenFrames = internal unnamed_addr global [32 x i32] zeroinitializer, align 16, !dbg !290
@.str = private unnamed_addr constant [20 x i8] c"BT3_STORY_PART_DUMP\00", align 1, !dbg !293
@.str.1 = private unnamed_addr constant [15 x i8] c"story part xyz\00", align 1, !dbg !299
@.str.2 = private unnamed_addr constant [13 x i8] c"story part y\00", align 1, !dbg !304
@gBtlObjFarDist = external local_unnamed_addr global [0 x float], align 4
@__const.BtlObj_CalcViewColor.color = private unnamed_addr constant %struct.BtlObjVec { float 1.280000e+02, float 1.280000e+02, float 1.280000e+02, float 1.280000e+02 }, align 8
@gBtlCamView = external local_unnamed_addr global i32, align 4
@__const.BtlObj_UpdateAll.color = private unnamed_addr constant %struct.BtlObjVec { float 1.000000e+01, float 1.000000e+01, float 4.000000e+01, float 6.400000e+01 }, align 8
@sPortFixedModelRoom = internal unnamed_addr global [3 x i32] zeroinitializer, align 4, !dbg !363
@Port_ResReload.room = internal unnamed_addr constant [3 x i32] [i32 851968, i32 1443840, i32 845824], align 4, !dbg !337, !dbg !309
@sPortResPending = internal unnamed_addr global [26 x i8] zeroinitializer, align 16, !dbg !370
@sPortResNext = internal unnamed_addr global [26 x [3 x %struct.BtlResFile]] zeroinitializer, align 16, !dbg !365
@.str.3 = private unnamed_addr constant [48 x i8] c"fighter file buffer freed: slot / at / file / -\00", align 1, !dbg !353
@sStoryForearmObj = internal unnamed_addr global i32 -1, align 4, !dbg !384
@sStoryForearmRes = internal unnamed_addr global i32 -1, align 4, !dbg !386
@sPortCharaWork = internal global [32 x i32] zeroinitializer, align 16, !dbg !376
@.str.4 = private unnamed_addr constant [42 x i8] c"fighter file buffer: file / at / room / -\00", align 1, !dbg !379

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlObj_InitNop() local_unnamed_addr #0 !dbg !398 {
  ret void, !dbg !401
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlObj_TermNop() local_unnamed_addr #0 !dbg !402 {
  ret void, !dbg !403
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_RebuildTable() local_unnamed_addr #1 !dbg !404 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !407
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !409
  br i1 %2, label %22, label %3, !dbg !410

3:                                                ; preds = %0
  %4 = tail call ptr @memset(ptr noundef nonnull @sPortObjTbl, i32 noundef 0, i32 noundef 128) #12, !dbg !411
  %5 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !413
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !453
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 184332, !dbg !454
  %8 = tail call ptr @List_GetHead(ptr noundef nonnull %7) #12, !dbg !455
    #dbg_value(ptr addrspace(271) poison, !406, !DIExpression(), !456)
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !457
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !458
  br i1 %10, label %22, label %11, !dbg !460

11:                                               ; preds = %3, %11
  %12 = phi ptr addrspace(271) [ %20, %11 ], [ %9, %3 ]
  %13 = phi ptr [ %19, %11 ], [ %8, %3 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !461
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !463
  %16 = load i32, ptr addrspace(271) %15, align 8, !dbg !463
  %17 = sext i32 %16 to i64, !dbg !464
  %18 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjTbl, i64 %17, !dbg !464
  store ptr addrspace(271) %14, ptr %18, align 4, !dbg !465
  %19 = tail call ptr @List_GetNext(ptr noundef %13) #12, !dbg !466
    #dbg_value(ptr addrspace(271) poison, !406, !DIExpression(), !456)
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !457
    #dbg_value(ptr addrspace(271) %20, !406, !DIExpression(), !456)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !467
  br i1 %21, label %22, label %11, !dbg !468, !llvm.loop !469

22:                                               ; preds = %11, %3, %0
  ret void, !dbg !472
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !473 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !476 dso_local ptr @List_GetHead(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @BtlObj_GetUsedList() local_unnamed_addr #4 !dbg !448 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !480
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !482
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 184332, !dbg !483
  ret ptr %3, !dbg !484
}

; Function Attrs: noimplicitfloat
declare !dbg !485 dso_local ptr @List_GetNext(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @BtlObjVis_Get() local_unnamed_addr #4 !dbg !488 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !507
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661040, !dbg !508
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !509
  ret ptr %3, !dbg !510
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjVis_Clear() local_unnamed_addr #1 !dbg !511 {
    #dbg_value(i64 284, !513, !DIExpression(), !517)
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !518
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661040, !dbg !520
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !521
    #dbg_value(ptr %3, !516, !DIExpression(), !517)
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 284) #12, !dbg !522
  ret void, !dbg !523
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlObjVis_AllocBit(i32 noundef %0) local_unnamed_addr #5 !dbg !524 {
    #dbg_value(i32 %0, !528, !DIExpression(), !532)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !533
    #dbg_value(ptr addrspace(271) %2, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !532)
  %3 = shl nuw i32 1, %0, !dbg !535
    #dbg_value(i32 %3, !531, !DIExpression(), !532)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661044, !dbg !536
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !536
  %6 = and i32 %5, %3, !dbg !538
  %7 = icmp eq i32 %6, 0, !dbg !539
  br i1 %7, label %8, label %10, !dbg !540

8:                                                ; preds = %1
  %9 = or i32 %5, %3, !dbg !541
  store i32 %9, ptr addrspace(271) %4, align 4, !dbg !543
  br label %10, !dbg !544

10:                                               ; preds = %1, %8
  %11 = phi i32 [ 1, %8 ], [ 0, %1 ], !dbg !532
  ret i32 %11, !dbg !545
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlObjVis_FreeBit(i32 noundef %0) local_unnamed_addr #5 !dbg !546 {
    #dbg_value(i32 %0, !550, !DIExpression(), !552)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !553
    #dbg_value(ptr addrspace(271) %2, !551, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !552)
  %3 = shl nuw i32 1, %0, !dbg !555
  %4 = xor i32 %3, -1, !dbg !556
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661044, !dbg !557
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !558
  %7 = and i32 %6, %4, !dbg !559
  store i32 %7, ptr addrspace(271) %5, align 4, !dbg !560
  ret void, !dbg !561
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 15) i32 @BtlObjVis_AllocFreeBit() local_unnamed_addr #5 !dbg !562 {
    #dbg_value(i32 0, !566, !DIExpression(), !567)
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661044
  %3 = load i32, ptr addrspace(271) %2, align 4
    #dbg_value(i32 0, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 1, !531, !DIExpression(), !568)
  %4 = and i32 %3, 1, !dbg !573
  %5 = icmp eq i32 %4, 0, !dbg !574
  br i1 %5, label %6, label %10, !dbg !575

6:                                                ; preds = %49, %46, %43, %40, %37, %34, %31, %28, %25, %22, %19, %16, %13, %10, %0
  %7 = phi i32 [ 0, %0 ], [ 1, %10 ], [ 2, %13 ], [ 3, %16 ], [ 4, %19 ], [ 5, %22 ], [ 6, %25 ], [ 7, %28 ], [ 8, %31 ], [ 9, %34 ], [ 10, %37 ], [ 11, %40 ], [ 12, %43 ], [ 13, %46 ], [ 14, %49 ]
  %8 = phi i32 [ 1, %0 ], [ 2, %10 ], [ 4, %13 ], [ 8, %16 ], [ 16, %19 ], [ 32, %22 ], [ 64, %25 ], [ 128, %28 ], [ 256, %31 ], [ 512, %34 ], [ 1024, %37 ], [ 2048, %40 ], [ 4096, %43 ], [ 8192, %46 ], [ 16384, %49 ], !dbg !576
  %9 = or i32 %3, %8, !dbg !577
  store i32 %9, ptr addrspace(271) %2, align 4, !dbg !578
  br label %52, !dbg !579

10:                                               ; preds = %0
    #dbg_value(i32 1, !566, !DIExpression(), !567)
    #dbg_value(i32 1, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 2, !531, !DIExpression(), !568)
  %11 = and i32 %3, 2, !dbg !573
  %12 = icmp eq i32 %11, 0, !dbg !580
  br i1 %12, label %6, label %13, !dbg !581

13:                                               ; preds = %10
    #dbg_value(i32 2, !566, !DIExpression(), !567)
    #dbg_value(i32 2, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 4, !531, !DIExpression(), !568)
  %14 = and i32 %3, 4, !dbg !573
  %15 = icmp eq i32 %14, 0, !dbg !582
  br i1 %15, label %6, label %16, !dbg !583

16:                                               ; preds = %13
    #dbg_value(i32 3, !566, !DIExpression(), !567)
    #dbg_value(i32 3, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 8, !531, !DIExpression(), !568)
  %17 = and i32 %3, 8, !dbg !573
  %18 = icmp eq i32 %17, 0, !dbg !584
  br i1 %18, label %6, label %19, !dbg !585

19:                                               ; preds = %16
    #dbg_value(i32 4, !566, !DIExpression(), !567)
    #dbg_value(i32 4, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 16, !531, !DIExpression(), !568)
  %20 = and i32 %3, 16, !dbg !573
  %21 = icmp eq i32 %20, 0, !dbg !586
  br i1 %21, label %6, label %22, !dbg !587

22:                                               ; preds = %19
    #dbg_value(i32 5, !566, !DIExpression(), !567)
    #dbg_value(i32 5, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 32, !531, !DIExpression(), !568)
  %23 = and i32 %3, 32, !dbg !573
  %24 = icmp eq i32 %23, 0, !dbg !588
  br i1 %24, label %6, label %25, !dbg !589

25:                                               ; preds = %22
    #dbg_value(i32 6, !566, !DIExpression(), !567)
    #dbg_value(i32 6, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 64, !531, !DIExpression(), !568)
  %26 = and i32 %3, 64, !dbg !573
  %27 = icmp eq i32 %26, 0, !dbg !590
  br i1 %27, label %6, label %28, !dbg !591

28:                                               ; preds = %25
    #dbg_value(i32 7, !566, !DIExpression(), !567)
    #dbg_value(i32 7, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 128, !531, !DIExpression(), !568)
  %29 = and i32 %3, 128, !dbg !573
  %30 = icmp eq i32 %29, 0, !dbg !592
  br i1 %30, label %6, label %31, !dbg !593

31:                                               ; preds = %28
    #dbg_value(i32 8, !566, !DIExpression(), !567)
    #dbg_value(i32 8, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 256, !531, !DIExpression(), !568)
  %32 = and i32 %3, 256, !dbg !573
  %33 = icmp eq i32 %32, 0, !dbg !594
  br i1 %33, label %6, label %34, !dbg !595

34:                                               ; preds = %31
    #dbg_value(i32 9, !566, !DIExpression(), !567)
    #dbg_value(i32 9, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 512, !531, !DIExpression(), !568)
  %35 = and i32 %3, 512, !dbg !573
  %36 = icmp eq i32 %35, 0, !dbg !596
  br i1 %36, label %6, label %37, !dbg !597

37:                                               ; preds = %34
    #dbg_value(i32 10, !566, !DIExpression(), !567)
    #dbg_value(i32 10, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 1024, !531, !DIExpression(), !568)
  %38 = and i32 %3, 1024, !dbg !573
  %39 = icmp eq i32 %38, 0, !dbg !598
  br i1 %39, label %6, label %40, !dbg !599

40:                                               ; preds = %37
    #dbg_value(i32 11, !566, !DIExpression(), !567)
    #dbg_value(i32 11, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 2048, !531, !DIExpression(), !568)
  %41 = and i32 %3, 2048, !dbg !573
  %42 = icmp eq i32 %41, 0, !dbg !600
  br i1 %42, label %6, label %43, !dbg !601

43:                                               ; preds = %40
    #dbg_value(i32 12, !566, !DIExpression(), !567)
    #dbg_value(i32 12, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 4096, !531, !DIExpression(), !568)
  %44 = and i32 %3, 4096, !dbg !573
  %45 = icmp eq i32 %44, 0, !dbg !602
  br i1 %45, label %6, label %46, !dbg !603

46:                                               ; preds = %43
    #dbg_value(i32 13, !566, !DIExpression(), !567)
    #dbg_value(i32 13, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 8192, !531, !DIExpression(), !568)
  %47 = and i32 %3, 8192, !dbg !573
  %48 = icmp eq i32 %47, 0, !dbg !604
  br i1 %48, label %6, label %49, !dbg !605

49:                                               ; preds = %46
    #dbg_value(i32 14, !566, !DIExpression(), !567)
    #dbg_value(i32 14, !528, !DIExpression(), !568)
    #dbg_value(ptr addrspace(271) %1, !529, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !568)
    #dbg_value(i32 16384, !531, !DIExpression(), !568)
  %50 = and i32 %3, 16384, !dbg !573
  %51 = icmp eq i32 %50, 0, !dbg !606
  br i1 %51, label %6, label %52, !dbg !607

52:                                               ; preds = %49, %6
  %53 = phi i32 [ %7, %6 ], [ 0, %49 ], !dbg !567
  ret i32 %53, !dbg !608
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlObjVis_GetViewCount() local_unnamed_addr #6 !dbg !609 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !610
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661048, !dbg !611
  %3 = load i32, ptr addrspace(271) %2, align 8, !dbg !612
  ret i32 %3, !dbg !613
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlObjVis_TestFlags(i32 noundef %0) local_unnamed_addr #6 !dbg !614 {
    #dbg_value(i32 %0, !618, !DIExpression(), !619)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !620
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661040, !dbg !621
  %4 = load i32, ptr addrspace(271) %3, align 8, !dbg !622
  %5 = and i32 %4, %0, !dbg !623
  %6 = icmp ne i32 %5, 0, !dbg !624
  %7 = zext i1 %6 to i32, !dbg !625
  ret i32 %7, !dbg !626
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @BtlObjVis_GetList(i32 noundef %0) local_unnamed_addr #4 !dbg !627 {
    #dbg_value(i32 %0, !632, !DIExpression(), !633)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !634
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661060, !dbg !635
  %4 = getelementptr inbounds %struct.BtlObjDrawList, ptr addrspace(271) %3, i32 %0, !dbg !636
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !637
  ret ptr %5, !dbg !638
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlObjVis_GetView(i32 noundef %0) local_unnamed_addr #6 !dbg !639 {
    #dbg_value(i32 %0, !643, !DIExpression(), !644)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !645
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661052, !dbg !646
  %4 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %3, i32 %0, !dbg !645
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !647
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !648
  ret ptr %6, !dbg !649
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @BtlObjLight_Get() local_unnamed_addr #4 !dbg !650 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !662
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 660976, !dbg !663
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !664
  ret ptr %3, !dbg !665
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjLight_Init() local_unnamed_addr #1 !dbg !666 {
  %1 = alloca %struct.BtlObjVec, align 8, !DIAssignID !687
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !688
    #dbg_assign(i1 poison, !668, !DIExpression(), !688, ptr %2, !DIExpression(), !689)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !690
    #dbg_assign(i1 poison, !669, !DIExpression(), !690, ptr %3, !DIExpression(), !689)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !691
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !692
  %4 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !693
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 660976, !dbg !695
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !696
    #dbg_value(ptr addrspace(271) %5, !670, !DIExpression(), !689)
  %7 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !697
    #dbg_value(ptr addrspace(271) %7, !672, !DIExpression(), !689)
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 64) #12, !dbg !698
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !699
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !700
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !701
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !701
  %13 = and i32 %12, -4, !dbg !702
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %13, !dbg !703
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 661024, !dbg !704
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 4, !dbg !705
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !706
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !707
  tail call void @Res_RelocateOffsets(ptr noundef %16, ptr noundef %17, ptr noundef %17) #12, !dbg !708
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef 0x3FD5C28F40000000, float noundef 0xBF789374A0000000, float noundef 0x3FEE1CAC00000000, float noundef 1.000000e+00) #12, !dbg !709
    #dbg_assign(i1 poison, !710, !DIExpression(), !687, ptr %1, !DIExpression(), !725)
    #dbg_value(ptr %2, !716, !DIExpression(), !725)
  %18 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !727
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 660976, !dbg !729
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !730
    #dbg_value(ptr addrspace(271) %19, !717, !DIExpression(), !725)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !731
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1, ptr noundef nonnull align 8 dereferenceable(16) @__const.BtlObjLight_SetDir.eye, i64 16, i1 false), !dbg !732, !DIAssignID !733
    #dbg_assign(i1 poison, !710, !DIExpression(), !733, ptr %1, !DIExpression(), !725)
  call void @Vec4_Copy(ptr noundef %20, ptr noundef nonnull %2) #12, !dbg !734
  call void @Vec3_Normalize(ptr noundef %20, ptr noundef %20) #12, !dbg !735
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 660992, !dbg !736
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !737
  call void @Vec4_Copy(ptr noundef %22, ptr noundef %20) #12, !dbg !738
  call void @Vec4_Add(ptr noundef %22, ptr noundef %22, ptr noundef nonnull %1) #12, !dbg !739
  call void @Vec3_Scale(ptr noundef %22, ptr noundef %22, float noundef 5.000000e-01) #12, !dbg !740
  call void @Vec3_Normalize(ptr noundef %22, ptr noundef %22) #12, !dbg !741
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !742
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef 1.000000e+01, float noundef 1.000000e+01, float noundef 1.000000e+01, float noundef 3.200000e+01) #12, !dbg !743
    #dbg_value(ptr %3, !744, !DIExpression(), !750)
    #dbg_value(ptr %3, !747, !DIExpression(), !752)
  %23 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !753
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 660976, !dbg !755
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !756
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 32, !dbg !757
    #dbg_value(ptr %26, !749, !DIExpression(), !752)
  call void @Vec4_Copy(ptr noundef nonnull %26, ptr noundef nonnull %3) #12, !dbg !758
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !759
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !759
  ret void, !dbg !760
}

; Function Attrs: noimplicitfloat
declare !dbg !761 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !764 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjLight_SetDir(ptr noundef %0) local_unnamed_addr #1 !dbg !711 {
  %2 = alloca %struct.BtlObjVec, align 8, !DIAssignID !767
    #dbg_assign(i1 poison, !710, !DIExpression(), !767, ptr %2, !DIExpression(), !768)
    #dbg_value(ptr %0, !716, !DIExpression(), !768)
  %3 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !769
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 660976, !dbg !771
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !772
    #dbg_value(ptr addrspace(271) %4, !717, !DIExpression(), !768)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !773
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 8 dereferenceable(16) @__const.BtlObjLight_SetDir.eye, i64 16, i1 false), !dbg !774, !DIAssignID !775
    #dbg_assign(i1 poison, !710, !DIExpression(), !775, ptr %2, !DIExpression(), !768)
  tail call void @Vec4_Copy(ptr noundef %5, ptr noundef %0) #12, !dbg !776
  tail call void @Vec3_Normalize(ptr noundef %5, ptr noundef %5) #12, !dbg !777
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 660992, !dbg !778
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !779
  tail call void @Vec4_Copy(ptr noundef %7, ptr noundef %5) #12, !dbg !780
  call void @Vec4_Add(ptr noundef %7, ptr noundef %7, ptr noundef nonnull %2) #12, !dbg !781
  call void @Vec3_Scale(ptr noundef %7, ptr noundef %7, float noundef 5.000000e-01) #12, !dbg !782
  call void @Vec3_Normalize(ptr noundef %7, ptr noundef %7) #12, !dbg !783
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !784
  ret void, !dbg !785
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjLight_SetColor(ptr noundef %0) local_unnamed_addr #1 !dbg !745 {
    #dbg_value(ptr %0, !744, !DIExpression(), !786)
    #dbg_value(ptr %0, !747, !DIExpression(), !787)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !788
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 660976, !dbg !790
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !791
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !792
    #dbg_value(ptr %5, !749, !DIExpression(), !787)
  tail call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %0) #12, !dbg !793
  ret void, !dbg !794
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: noimplicitfloat
declare !dbg !795 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !798 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !799 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !802 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjLight_GetDir(ptr noundef %0) local_unnamed_addr #1 !dbg !805 {
    #dbg_value(ptr %0, !807, !DIExpression(), !811)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !812
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 660976, !dbg !814
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !815
    #dbg_value(ptr %4, !808, !DIExpression(), !816)
    #dbg_value(ptr %0, !810, !DIExpression(), !816)
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef %4) #12, !dbg !817
  ret void, !dbg !818
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjLight_GetHalf(ptr noundef %0) local_unnamed_addr #1 !dbg !819 {
    #dbg_value(ptr %0, !821, !DIExpression(), !825)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !826
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 660976, !dbg !828
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !829
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !830
    #dbg_value(ptr %5, !822, !DIExpression(), !831)
    #dbg_value(ptr %0, !824, !DIExpression(), !831)
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %5) #12, !dbg !832
  ret void, !dbg !833
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjLight_GetColor(ptr noundef %0) local_unnamed_addr #1 !dbg !834 {
    #dbg_value(ptr %0, !836, !DIExpression(), !840)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !841
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 660976, !dbg !843
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !844
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !845
    #dbg_value(ptr %5, !837, !DIExpression(), !846)
    #dbg_value(ptr %0, !839, !DIExpression(), !846)
  tail call void @Vec4_Copy(ptr noundef %0, ptr noundef nonnull %5) #12, !dbg !847
  ret void, !dbg !848
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjLight_FindRes0() local_unnamed_addr #1 !dbg !849 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !853
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 660976, !dbg !855
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !856
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !857
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !858
    #dbg_value(ptr addrspace(271) %5, !851, !DIExpression(), !859)
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !860
  tail call void @TexFile_UploadOne(ptr noundef %6, i32 noundef 0, i32 noundef 15680, i32 noundef -1) #12, !dbg !861
  ret void, !dbg !862
}

; Function Attrs: noimplicitfloat
declare !dbg !863 dso_local void @TexFile_UploadOne(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjLight_FindRes1(i32 noundef %0) local_unnamed_addr #1 !dbg !866 {
    #dbg_value(i32 %0, !868, !DIExpression(), !872)
    #dbg_value(i32 %0, !869, !DIExpression(), !873)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !874
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 660976, !dbg !876
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !877
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !878
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !879
    #dbg_value(ptr addrspace(271) %6, !871, !DIExpression(), !873)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !880
  tail call void @TexFile_UploadOne(ptr noundef %7, i32 noundef 1, i32 noundef %0, i32 noundef -1) #12, !dbg !881
  ret void, !dbg !882
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_ObjExtraAlloc(i32 noundef %0) local_unnamed_addr #1 !dbg !883 {
    #dbg_value(i32 %0, !885, !DIExpression(), !887)
  %2 = load i32, ptr @sPortObjExtras, align 4, !dbg !888
  %3 = icmp sgt i32 %2, 63, !dbg !890
  br i1 %3, label %21, label %4, !dbg !891

4:                                                ; preds = %1
  %5 = tail call i32 @Port_GameBigAlloc(i32 noundef %0) #12, !dbg !892
  %6 = inttoptr i32 %5 to ptr addrspace(271), !dbg !893
    #dbg_value(ptr addrspace(271) %6, !886, !DIExpression(), !887)
  %7 = icmp eq i32 %5, 0, !dbg !894
  br i1 %7, label %8, label %11, !dbg !896

8:                                                ; preds = %4
  %9 = tail call ptr @Heap_Alloc(i32 noundef %0, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !897
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !899
    #dbg_value(ptr addrspace(271) %10, !886, !DIExpression(), !887)
  br label %11, !dbg !900

11:                                               ; preds = %8, %4
  %12 = phi ptr addrspace(271) [ %10, %8 ], [ %6, %4 ], !dbg !887
    #dbg_value(ptr addrspace(271) %12, !886, !DIExpression(), !887)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !901
  br i1 %13, label %21, label %14, !dbg !903

14:                                               ; preds = %11
  %15 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !904
  %16 = tail call ptr @memset(ptr noundef %15, i32 noundef 0, i32 noundef %0) #12, !dbg !906
  %17 = load i32, ptr @sPortObjExtras, align 4, !dbg !907
  %18 = add nsw i32 %17, 1, !dbg !908
  store i32 %18, ptr @sPortObjExtras, align 4, !dbg !909
  %19 = sext i32 %17 to i64, !dbg !910
  %20 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjExtra, i64 %19, !dbg !910
  store ptr addrspace(271) %12, ptr %20, align 4, !dbg !911
  br label %21, !dbg !912

21:                                               ; preds = %14, %11, %1
  %22 = phi ptr [ null, %1 ], [ %15, %14 ], [ addrspacecast (ptr addrspace(271) null to ptr), %11 ], !dbg !887
  ret ptr %22, !dbg !913
}

; Function Attrs: noimplicitfloat
declare !dbg !914 dso_local i32 @Port_GameBigAlloc(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !917 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @BtlObjPoolE0_Get() local_unnamed_addr #4 !dbg !921 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !945
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 504512, !dbg !946
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !947
  ret ptr %3, !dbg !948
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjPoolE0_Init() local_unnamed_addr #1 !dbg !949 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !955
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 504512, !dbg !957
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !958
    #dbg_value(ptr addrspace(271) %2, !951, !DIExpression(), !959)
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 114704) #12, !dbg !960
    #dbg_value(ptr addrspace(271) %2, !953, !DIExpression(), !959)
    #dbg_value(i32 0, !954, !DIExpression(), !959)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619200
  %6 = addrspacecast ptr addrspace(271) %5 to ptr
    #dbg_value(i32 0, !954, !DIExpression(), !959)
    #dbg_value(ptr addrspace(271) %2, !953, !DIExpression(), !959)
  br label %7, !dbg !961

7:                                                ; preds = %0, %7
  %8 = phi i32 [ 0, %0 ], [ %12, %7 ]
  %9 = phi ptr addrspace(271) [ %2, %0 ], [ %11, %7 ]
    #dbg_value(i32 %8, !954, !DIExpression(), !959)
    #dbg_value(ptr addrspace(271) %9, !953, !DIExpression(), !959)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !962
  tail call void @SList_PushFront(ptr noundef %6, ptr noundef %10) #12, !dbg !965
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 224, !dbg !966
    #dbg_value(ptr addrspace(271) %11, !953, !DIExpression(), !959)
  %12 = add nuw nsw i32 %8, 1, !dbg !967
    #dbg_value(i32 %12, !954, !DIExpression(), !959)
  %13 = icmp eq i32 %12, 512, !dbg !968
  br i1 %13, label %14, label %7, !dbg !969, !llvm.loop !970

14:                                               ; preds = %7
  ret void, !dbg !973
}

; Function Attrs: noimplicitfloat
declare !dbg !974 dso_local void @SList_PushFront(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @BtlObjPoolE0_Alloc() local_unnamed_addr #1 !dbg !979 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !994
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 504512, !dbg !996
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !997
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 114688, !dbg !998
  %5 = tail call ptr @SList_PopFront(ptr noundef nonnull %4) #12, !dbg !999
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1000
    #dbg_value(ptr addrspace(271) %6, !984, !DIExpression(), !1001)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1002
  br i1 %7, label %8, label %50, !dbg !1003

8:                                                ; preds = %0
    #dbg_value(i32 28672, !885, !DIExpression(), !1004)
  %9 = load i32, ptr @sPortObjExtras, align 4, !dbg !1006
  %10 = icmp sgt i32 %9, 63, !dbg !1007
  br i1 %10, label %28, label %11, !dbg !1008

11:                                               ; preds = %8
  %12 = tail call i32 @Port_GameBigAlloc(i32 noundef 28672) #12, !dbg !1009
  %13 = inttoptr i32 %12 to ptr addrspace(271), !dbg !1010
    #dbg_value(ptr addrspace(271) %13, !886, !DIExpression(), !1004)
  %14 = icmp eq i32 %12, 0, !dbg !1011
  br i1 %14, label %15, label %18, !dbg !1012

15:                                               ; preds = %11
  %16 = tail call ptr @Heap_Alloc(i32 noundef 28672, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !1013
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1014
    #dbg_value(ptr addrspace(271) %17, !886, !DIExpression(), !1004)
  br label %18, !dbg !1015

18:                                               ; preds = %15, %11
  %19 = phi ptr addrspace(271) [ %17, %15 ], [ %13, %11 ], !dbg !1004
    #dbg_value(ptr addrspace(271) %19, !886, !DIExpression(), !1004)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1016
  br i1 %20, label %28, label %21, !dbg !1017

21:                                               ; preds = %18
  %22 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1018
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 28672) #12, !dbg !1019
  %24 = load i32, ptr @sPortObjExtras, align 4, !dbg !1020
  %25 = add nsw i32 %24, 1, !dbg !1021
  store i32 %25, ptr @sPortObjExtras, align 4, !dbg !1022
  %26 = sext i32 %24 to i64, !dbg !1023
  %27 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjExtra, i64 %26, !dbg !1023
  store ptr addrspace(271) %19, ptr %27, align 4, !dbg !1024
  br label %28, !dbg !1025

28:                                               ; preds = %8, %18, %21
  %29 = phi ptr [ null, %8 ], [ %22, %21 ], [ addrspacecast (ptr addrspace(271) null to ptr), %18 ], !dbg !1004
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !1026
    #dbg_value(ptr addrspace(271) %30, !985, !DIExpression(), !1027)
    #dbg_value(i32 0, !988, !DIExpression(), !1027)
  %31 = icmp eq ptr addrspace(271) %30, null
  br i1 %31, label %42, label %32, !dbg !1028

32:                                               ; preds = %28, %32
  %33 = phi i32 [ %40, %32 ], [ 0, %28 ]
    #dbg_value(i32 %33, !988, !DIExpression(), !1027)
  %34 = getelementptr inbounds nuw %struct.BtlObjPoolE0, ptr addrspace(271) %30, i32 %33, !dbg !1029
    #dbg_value(ptr addrspace(271) %34, !989, !DIExpression(), !1030)
  %35 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1031
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 504512, !dbg !1033
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1034
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 114688, !dbg !1035
    #dbg_value(ptr %38, !993, !DIExpression(), !1030)
  %39 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1036
  tail call void @SList_PushFront(ptr noundef nonnull %38, ptr noundef %39) #12, !dbg !1037
  %40 = add nuw nsw i32 %33, 1, !dbg !1038
    #dbg_value(i32 %40, !988, !DIExpression(), !1027)
  %41 = icmp eq i32 %40, 128, !dbg !1039
  br i1 %41, label %42, label %32, !dbg !1040, !llvm.loop !1041

42:                                               ; preds = %32, %28
  %43 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1044
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 504512, !dbg !1046
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !1047
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 114688, !dbg !1048
  %47 = tail call ptr @SList_PopFront(ptr noundef nonnull %46) #12, !dbg !1049
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !1050
    #dbg_value(ptr addrspace(271) %48, !984, !DIExpression(), !1001)
  %49 = icmp eq ptr addrspace(271) %48, null, !dbg !1051
  br i1 %49, label %58, label %50, !dbg !1053

50:                                               ; preds = %0, %42
  %51 = phi ptr addrspace(271) [ %48, %42 ], [ %6, %0 ]
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !1054
  %53 = tail call ptr @memset(ptr noundef %52, i32 noundef 0, i32 noundef 224) #12, !dbg !1055
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 144, !dbg !1056
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1057
  tail call void @Vec4_Set(ptr noundef %55, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !1058
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 160, !dbg !1059
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1060
  tail call void @Vec4_Set(ptr noundef %57, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #12, !dbg !1061
  br label %58, !dbg !1062

58:                                               ; preds = %42, %50
  %59 = phi ptr [ %52, %50 ], [ null, %42 ], !dbg !1001
  ret ptr %59, !dbg !1063
}

; Function Attrs: noimplicitfloat
declare !dbg !1064 dso_local ptr @SList_PopFront(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlObjPoolE0_FreeList(ptr noundef %0) local_unnamed_addr #1 !dbg !1067 {
    #dbg_value(ptr %0, !1071, !DIExpression(), !1075)
    #dbg_value(ptr %0, !1072, !DIExpression(), !1076)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1077
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 504512, !dbg !1079
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1080
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 114688, !dbg !1081
    #dbg_value(ptr %5, !1074, !DIExpression(), !1076)
  tail call void @SList_AppendList(ptr noundef nonnull %5, ptr noundef %0) #12, !dbg !1082
  ret i32 1, !dbg !1083
}

; Function Attrs: noimplicitfloat
declare !dbg !1084 dso_local void @SList_AppendList(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlObjPoolE0_GetFreeCount() local_unnamed_addr #1 !dbg !1087 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1088
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 504512, !dbg !1090
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1091
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 114688, !dbg !1092
  %5 = tail call i32 @SList_GetCount(ptr noundef nonnull %4) #12, !dbg !1093
  ret i32 %5, !dbg !1094
}

; Function Attrs: noimplicitfloat
declare !dbg !1095 dso_local i32 @SList_GetCount(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @BtlObjPool70_Get() local_unnamed_addr #4 !dbg !1096 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1108
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619216, !dbg !1109
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1110
  ret ptr %3, !dbg !1111
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObjPool70_Init() local_unnamed_addr #1 !dbg !1112 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1117
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619216, !dbg !1119
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1120
    #dbg_value(ptr addrspace(271) %2, !1114, !DIExpression(), !1121)
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 464) #12, !dbg !1122
    #dbg_value(i32 0, !1116, !DIExpression(), !1121)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619664
  %6 = addrspacecast ptr addrspace(271) %5 to ptr
    #dbg_value(i32 0, !1116, !DIExpression(), !1121)
    #dbg_value(i32 0, !1116, !DIExpression(), !1121)
  tail call void @SList_PushFront(ptr noundef %6, ptr noundef %3) #12, !dbg !1123
    #dbg_value(i32 1, !1116, !DIExpression(), !1121)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619328, !dbg !1126
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1127
  tail call void @SList_PushFront(ptr noundef %6, ptr noundef %8) #12, !dbg !1123
    #dbg_value(i32 2, !1116, !DIExpression(), !1121)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619440, !dbg !1126
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1127
  tail call void @SList_PushFront(ptr noundef %6, ptr noundef %10) #12, !dbg !1123
    #dbg_value(i32 3, !1116, !DIExpression(), !1121)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619552, !dbg !1126
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1127
  tail call void @SList_PushFront(ptr noundef %6, ptr noundef %12) #12, !dbg !1123
    #dbg_value(i32 4, !1116, !DIExpression(), !1121)
  ret void, !dbg !1128
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlObjPool70_Alloc() local_unnamed_addr #1 !dbg !1129 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1145
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619216, !dbg !1147
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1148
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 448, !dbg !1149
  %5 = tail call ptr @SList_PopFront(ptr noundef nonnull %4) #12, !dbg !1150
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1151
    #dbg_value(ptr addrspace(271) %6, !1134, !DIExpression(), !1152)
    #dbg_value(ptr addrspace(271) %6, !1135, !DIExpression(), !1152)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1153
  br i1 %7, label %8, label %48, !dbg !1154

8:                                                ; preds = %0
    #dbg_value(i32 3584, !885, !DIExpression(), !1155)
  %9 = load i32, ptr @sPortObjExtras, align 4, !dbg !1157
  %10 = icmp sgt i32 %9, 63, !dbg !1158
  br i1 %10, label %28, label %11, !dbg !1159

11:                                               ; preds = %8
  %12 = tail call i32 @Port_GameBigAlloc(i32 noundef 3584) #12, !dbg !1160
  %13 = inttoptr i32 %12 to ptr addrspace(271), !dbg !1161
    #dbg_value(ptr addrspace(271) %13, !886, !DIExpression(), !1155)
  %14 = icmp eq i32 %12, 0, !dbg !1162
  br i1 %14, label %15, label %18, !dbg !1163

15:                                               ; preds = %11
  %16 = tail call ptr @Heap_Alloc(i32 noundef 3584, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !1164
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1165
    #dbg_value(ptr addrspace(271) %17, !886, !DIExpression(), !1155)
  br label %18, !dbg !1166

18:                                               ; preds = %15, %11
  %19 = phi ptr addrspace(271) [ %17, %15 ], [ %13, %11 ], !dbg !1155
    #dbg_value(ptr addrspace(271) %19, !886, !DIExpression(), !1155)
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !1167
  br i1 %20, label %28, label %21, !dbg !1168

21:                                               ; preds = %18
  %22 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1169
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 3584) #12, !dbg !1170
  %24 = load i32, ptr @sPortObjExtras, align 4, !dbg !1171
  %25 = add nsw i32 %24, 1, !dbg !1172
  store i32 %25, ptr @sPortObjExtras, align 4, !dbg !1173
  %26 = sext i32 %24 to i64, !dbg !1174
  %27 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjExtra, i64 %26, !dbg !1174
  store ptr addrspace(271) %19, ptr %27, align 4, !dbg !1175
  br label %28, !dbg !1176

28:                                               ; preds = %8, %18, %21
  %29 = phi ptr [ null, %8 ], [ %22, %21 ], [ addrspacecast (ptr addrspace(271) null to ptr), %18 ], !dbg !1155
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !1177
    #dbg_value(ptr addrspace(271) %30, !1136, !DIExpression(), !1178)
    #dbg_value(i32 0, !1139, !DIExpression(), !1178)
  %31 = icmp eq ptr addrspace(271) %30, null
  br i1 %31, label %42, label %32, !dbg !1179

32:                                               ; preds = %28, %32
  %33 = phi i32 [ %40, %32 ], [ 0, %28 ]
    #dbg_value(i32 %33, !1139, !DIExpression(), !1178)
  %34 = getelementptr inbounds nuw %struct.BtlObjPool70, ptr addrspace(271) %30, i32 %33, !dbg !1180
    #dbg_value(ptr addrspace(271) %34, !1140, !DIExpression(), !1181)
  %35 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1182
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 619216, !dbg !1184
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1185
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 448, !dbg !1186
    #dbg_value(ptr %38, !1144, !DIExpression(), !1181)
  %39 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1187
  tail call void @SList_PushFront(ptr noundef nonnull %38, ptr noundef %39) #12, !dbg !1188
  %40 = add nuw nsw i32 %33, 1, !dbg !1189
    #dbg_value(i32 %40, !1139, !DIExpression(), !1178)
  %41 = icmp eq i32 %40, 32, !dbg !1190
  br i1 %41, label %42, label %32, !dbg !1191, !llvm.loop !1192

42:                                               ; preds = %32, %28
  %43 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1195
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 619216, !dbg !1197
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !1198
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 448, !dbg !1199
  %47 = tail call ptr @SList_PopFront(ptr noundef nonnull %46) #12, !dbg !1200
    #dbg_value(ptr addrspace(271) poison, !1135, !DIExpression(), !1152)
  br label %48, !dbg !1201

48:                                               ; preds = %42, %0
  %49 = phi ptr [ %47, %42 ], [ %5, %0 ], !dbg !1152
    #dbg_value(ptr addrspace(271) poison, !1135, !DIExpression(), !1152)
  ret ptr %49, !dbg !1202
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlObjPool70_Free(ptr noundef %0) local_unnamed_addr #1 !dbg !1203 {
    #dbg_value(ptr %0, !1207, !DIExpression(), !1211)
    #dbg_value(ptr %0, !1208, !DIExpression(), !1212)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1213
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 619216, !dbg !1215
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1216
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 448, !dbg !1217
    #dbg_value(ptr %5, !1210, !DIExpression(), !1212)
  tail call void @SList_PushBack(ptr noundef nonnull %5, ptr noundef %0) #12, !dbg !1218
  ret i32 1, !dbg !1219
}

; Function Attrs: noimplicitfloat
declare !dbg !1220 dso_local void @SList_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlObjPool70_GetFreeCount() local_unnamed_addr #1 !dbg !1221 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1222
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619216, !dbg !1224
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1225
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 448, !dbg !1226
  %5 = tail call i32 @SList_GetCount(ptr noundef nonnull %4) #12, !dbg !1227
  ret i32 %5, !dbg !1228
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @BtlObjPool3_Get() local_unnamed_addr #4 !dbg !1229 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1242
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619680, !dbg !1243
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1244
  ret ptr %3, !dbg !1245
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlObjPool3_Alloc() local_unnamed_addr #1 !dbg !1246 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1252
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619680, !dbg !1254
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1255
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 41280, !dbg !1256
  %5 = tail call ptr @SList_PopFront(ptr noundef nonnull %4) #12, !dbg !1257
    #dbg_value(ptr addrspace(271) poison, !1250, !DIExpression(), !1258)
    #dbg_value(ptr addrspace(271) poison, !1251, !DIExpression(), !1258)
  ret ptr %5, !dbg !1259
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlObjPool3_Free(ptr noundef %0) local_unnamed_addr #1 !dbg !1260 {
    #dbg_value(ptr %0, !1264, !DIExpression(), !1268)
    #dbg_value(ptr %0, !1265, !DIExpression(), !1269)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1270
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 619680, !dbg !1272
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1273
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 41280, !dbg !1274
    #dbg_value(ptr %5, !1267, !DIExpression(), !1269)
  tail call void @SList_PushBack(ptr noundef nonnull %5, ptr noundef %0) #12, !dbg !1275
  ret i32 1, !dbg !1276
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlObjPool3_GetFreeCount() local_unnamed_addr #1 !dbg !1277 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1278
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 619680, !dbg !1280
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1281
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 41280, !dbg !1282
  %5 = tail call i32 @SList_GetCount(ptr noundef nonnull %4) #12, !dbg !1283
  ret i32 %5, !dbg !1284
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlObj_GetTable() local_unnamed_addr #4 !dbg !414 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1285
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1286
  ret ptr %2, !dbg !1287
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_InitTable() local_unnamed_addr #1 !dbg !1288 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1294
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1296
    #dbg_value(ptr addrspace(271) %1, !1290, !DIExpression(), !1297)
  %3 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 504512) #12, !dbg !1298
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 504452, !dbg !1299
  store float 2.000000e+00, ptr addrspace(271) %4, align 4, !dbg !1300
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 184320, !dbg !1301
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1302
  tail call void @List_Init(ptr noundef %6) #12, !dbg !1303
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 184332, !dbg !1304
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1305
  tail call void @List_Init(ptr noundef %8) #12, !dbg !1306
    #dbg_value(ptr addrspace(271) %1, !1292, !DIExpression(), !1297)
    #dbg_value(i32 0, !1293, !DIExpression(), !1297)
  br label %9, !dbg !1307

9:                                                ; preds = %0, %9
  %10 = phi i32 [ 0, %0 ], [ %15, %9 ]
  %11 = phi ptr addrspace(271) [ %1, %0 ], [ %14, %9 ]
    #dbg_value(i32 %10, !1293, !DIExpression(), !1297)
    #dbg_value(ptr addrspace(271) %11, !1292, !DIExpression(), !1297)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !1308
  store i32 %10, ptr addrspace(271) %12, align 8, !dbg !1311
  %13 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1312
  tail call void @List_PushBack(ptr noundef %6, ptr noundef %13) #12, !dbg !1313
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 5760, !dbg !1314
    #dbg_value(ptr addrspace(271) %14, !1292, !DIExpression(), !1297)
  %15 = add nuw nsw i32 %10, 1, !dbg !1315
    #dbg_value(i32 %15, !1293, !DIExpression(), !1297)
  %16 = icmp eq i32 %15, 32, !dbg !1316
  br i1 %16, label %17, label %9, !dbg !1317, !llvm.loop !1318

17:                                               ; preds = %9
  ret void, !dbg !1321
}

; Function Attrs: noimplicitfloat
declare !dbg !1322 dso_local void @List_Init(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1325 dso_local void @List_PushBack(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @BtlObj_GetUnk44FC4() local_unnamed_addr #6 !dbg !1328 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1331
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1333
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 504452, !dbg !1334
  %4 = load float, ptr %3, align 4, !dbg !1335
  ret float %4, !dbg !1336
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlObj_SetUnk44FC4(float noundef %0) local_unnamed_addr #8 !dbg !1337 {
    #dbg_value(float %0, !1341, !DIExpression(), !1342)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1343
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1345
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 504452, !dbg !1346
  store float %0, ptr %4, align 4, !dbg !1347
  ret void, !dbg !1348
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlObj_GetCount() local_unnamed_addr #1 !dbg !1349 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1350
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !1353
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 184332, !dbg !1354
  %4 = tail call i32 @List_GetCount(ptr noundef nonnull %3) #12, !dbg !1355
  ret i32 %4, !dbg !1356
}

; Function Attrs: noimplicitfloat
declare !dbg !1357 dso_local i32 @List_GetCount(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlObj_AllocId() local_unnamed_addr #1 !dbg !1360 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1364
    #dbg_value(ptr addrspace(271) %1, !1362, !DIExpression(), !1366)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 184320, !dbg !1367
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1368
  %4 = tail call ptr @List_PopFront(ptr noundef %3) #12, !dbg !1369
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1370
    #dbg_value(ptr addrspace(271) %5, !1363, !DIExpression(), !1366)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1371
  br i1 %6, label %34, label %7, !dbg !1373

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 184332, !dbg !1374
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1376
  tail call void @List_PushBack(ptr noundef %9, ptr noundef %4) #12, !dbg !1377
  %10 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1378
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !1380
  br i1 %11, label %31, label %12, !dbg !1381

12:                                               ; preds = %7
  %13 = tail call ptr @memset(ptr noundef nonnull @sPortObjTbl, i32 noundef 0, i32 noundef 128) #12, !dbg !1382
  %14 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1383
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1386
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 184332, !dbg !1387
  %17 = tail call ptr @List_GetHead(ptr noundef nonnull %16) #12, !dbg !1388
    #dbg_value(ptr addrspace(271) poison, !406, !DIExpression(), !1389)
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1390
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !1391
  br i1 %19, label %31, label %20, !dbg !1392

20:                                               ; preds = %12, %20
  %21 = phi ptr addrspace(271) [ %29, %20 ], [ %18, %12 ]
  %22 = phi ptr [ %28, %20 ], [ %17, %12 ]
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !1393
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !1394
  %25 = load i32, ptr addrspace(271) %24, align 8, !dbg !1394
  %26 = sext i32 %25 to i64, !dbg !1395
  %27 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjTbl, i64 %26, !dbg !1395
  store ptr addrspace(271) %23, ptr %27, align 4, !dbg !1396
  %28 = tail call ptr @List_GetNext(ptr noundef %22) #12, !dbg !1397
    #dbg_value(ptr addrspace(271) poison, !406, !DIExpression(), !1389)
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !1390
    #dbg_value(ptr addrspace(271) %29, !406, !DIExpression(), !1389)
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !1398
  br i1 %30, label %31, label %20, !dbg !1399, !llvm.loop !1400

31:                                               ; preds = %20, %7, %12
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1403
  %33 = load i32, ptr addrspace(271) %32, align 8, !dbg !1404
  br label %34, !dbg !1405

34:                                               ; preds = %0, %31
  %35 = phi i32 [ %33, %31 ], [ -1, %0 ], !dbg !1366
  ret i32 %35, !dbg !1406
}

; Function Attrs: noimplicitfloat
declare !dbg !1407 dso_local ptr @List_PopFront(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlObj_FreeId(i32 noundef %0) local_unnamed_addr #1 !dbg !1408 {
    #dbg_value(i32 %0, !1410, !DIExpression(), !1421)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1422
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1424
    #dbg_value(ptr addrspace(271) %2, !1411, !DIExpression(), !1421)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 184332, !dbg !1425
  %5 = tail call ptr @List_GetHead(ptr noundef nonnull %4) #12, !dbg !1427
    #dbg_value(ptr addrspace(271) poison, !1412, !DIExpression(), !1421)
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1421
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1428
  br i1 %7, label %24, label %8, !dbg !1429

8:                                                ; preds = %1, %20
  %9 = phi ptr addrspace(271) [ %22, %20 ], [ %6, %1 ]
  %10 = phi ptr [ %21, %20 ], [ %5, %1 ]
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1430
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !1430
  %13 = icmp eq i32 %12, %0, !dbg !1431
  br i1 %13, label %14, label %20, !dbg !1432

14:                                               ; preds = %8
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 184332, !dbg !1433
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1434
  %17 = tail call ptr @List_Remove(ptr noundef %16, ptr noundef %10) #12, !dbg !1435
    #dbg_value(ptr %17, !1413, !DIExpression(), !1436)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 184320, !dbg !1437
    #dbg_value(ptr addrspace(271) %18, !1419, !DIExpression(), !1436)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1438
  tail call void @List_PushBack(ptr noundef %19, ptr noundef %17) #12, !dbg !1439
  br label %24, !dbg !1440

20:                                               ; preds = %8
  %21 = tail call ptr @List_GetNext(ptr noundef %10) #12, !dbg !1441
    #dbg_value(ptr addrspace(271) poison, !1412, !DIExpression(), !1421)
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !1421
    #dbg_value(ptr addrspace(271) %22, !1412, !DIExpression(), !1421)
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !1442
  br i1 %23, label %24, label %8, !dbg !1443, !llvm.loop !1444

24:                                               ; preds = %20, %1, %14
  %25 = phi i32 [ 1, %14 ], [ 0, %1 ], [ 0, %20 ], !dbg !1421
  ret i32 %25, !dbg !1447
}

; Function Attrs: noimplicitfloat
declare !dbg !1448 dso_local ptr @List_Remove(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlObj_Get(i32 noundef %0) local_unnamed_addr #4 !dbg !1451 {
    #dbg_value(i32 %0, !1455, !DIExpression(), !1456)
  %2 = sext i32 %0 to i64, !dbg !1457
  %3 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjTbl, i64 %2, !dbg !1457
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1458
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1459
  ret ptr %5, !dbg !1460
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlObj_GetCharaWork(i32 noundef %0) local_unnamed_addr #1 !dbg !1461 {
    #dbg_value(i32 %0, !1466, !DIExpression(), !1468)
    #dbg_value(ptr addrspace(271) poison, !1467, !DIExpression(), !1468)
  %2 = icmp ult i32 %0, 3, !dbg !1469
  br i1 %2, label %3, label %8, !dbg !1471

3:                                                ; preds = %1
  %4 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1472
    #dbg_value(ptr addrspace(271) %4, !1467, !DIExpression(), !1468)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 184384, !dbg !1474
  %6 = getelementptr inbounds nuw [106688 x i8], ptr addrspace(271) %5, i32 %0, !dbg !1476
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1477
  br label %45, !dbg !1478

8:                                                ; preds = %1
    #dbg_value(i32 %0, !1479, !DIExpression(), !1482)
  %9 = icmp ugt i32 %0, 31, !dbg !1484
  br i1 %9, label %45, label %10, !dbg !1486

10:                                               ; preds = %8
  %11 = tail call i32 @Port_FightExtras() #12, !dbg !1487
  %12 = add nsw i32 %11, 2, !dbg !1488
  %13 = icmp ult i32 %0, %12, !dbg !1489
  br i1 %13, label %14, label %45, !dbg !1490

14:                                               ; preds = %10
  %15 = zext nneg i32 %0 to i64, !dbg !1491
  %16 = getelementptr inbounds nuw ptr addrspace(271), ptr @sPortCharaWork, i64 %15, !dbg !1491
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !1491
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1493
  br i1 %18, label %19, label %42, !dbg !1494

19:                                               ; preds = %14
    #dbg_value(i32 106688, !885, !DIExpression(), !1495)
  %20 = load i32, ptr @sPortObjExtras, align 4, !dbg !1498
  %21 = icmp sgt i32 %20, 63, !dbg !1499
  br i1 %21, label %39, label %22, !dbg !1500

22:                                               ; preds = %19
  %23 = tail call i32 @Port_GameBigAlloc(i32 noundef 106688) #12, !dbg !1501
  %24 = inttoptr i32 %23 to ptr addrspace(271), !dbg !1502
    #dbg_value(ptr addrspace(271) %24, !886, !DIExpression(), !1495)
  %25 = icmp eq i32 %23, 0, !dbg !1503
  br i1 %25, label %26, label %29, !dbg !1504

26:                                               ; preds = %22
  %27 = tail call ptr @Heap_Alloc(i32 noundef 106688, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !1505
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !1506
    #dbg_value(ptr addrspace(271) %28, !886, !DIExpression(), !1495)
  br label %29, !dbg !1507

29:                                               ; preds = %26, %22
  %30 = phi ptr addrspace(271) [ %28, %26 ], [ %24, %22 ], !dbg !1495
    #dbg_value(ptr addrspace(271) %30, !886, !DIExpression(), !1495)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !1508
  br i1 %31, label %39, label %32, !dbg !1509

32:                                               ; preds = %29
  %33 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1510
  %34 = tail call ptr @memset(ptr noundef %33, i32 noundef 0, i32 noundef 106688) #12, !dbg !1511
  %35 = load i32, ptr @sPortObjExtras, align 4, !dbg !1512
  %36 = add nsw i32 %35, 1, !dbg !1513
  store i32 %36, ptr @sPortObjExtras, align 4, !dbg !1514
  %37 = sext i32 %35 to i64, !dbg !1515
  %38 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjExtra, i64 %37, !dbg !1515
  store ptr addrspace(271) %30, ptr %38, align 4, !dbg !1516
  br label %39, !dbg !1517

39:                                               ; preds = %32, %29, %19
  %40 = phi ptr [ null, %19 ], [ %33, %32 ], [ addrspacecast (ptr addrspace(271) null to ptr), %29 ], !dbg !1495
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !1518
  store ptr addrspace(271) %41, ptr %16, align 4, !dbg !1519
  br label %42, !dbg !1520

42:                                               ; preds = %39, %14
  %43 = phi ptr addrspace(271) [ %41, %39 ], [ %17, %14 ], !dbg !1521
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1522
  br label %45, !dbg !1523

45:                                               ; preds = %42, %10, %8, %3
  %46 = phi ptr [ %7, %3 ], [ %44, %42 ], [ null, %10 ], [ null, %8 ], !dbg !1468
  ret ptr %46, !dbg !1524
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_Setup(ptr noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !1525 {
    #dbg_value(ptr %0, !1530, !DIExpression(), !1537)
    #dbg_value(i32 %1, !1531, !DIExpression(), !1537)
    #dbg_value(ptr %2, !1532, !DIExpression(), !1537)
    #dbg_value(i32 %3, !1533, !DIExpression(), !1537)
    #dbg_value(i32 %4, !1534, !DIExpression(), !1537)
  tail call void @BtlObjMdl_Destroy(ptr noundef %0) #12, !dbg !1538
  tail call void @BtlObjMdl_Create(i32 noundef %1, ptr noundef %0, ptr noundef %2) #12, !dbg !1539
  tail call void @Port_BattleScaleObjectChanged(ptr noundef %0) #12, !dbg !1540
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1542
  store i32 %4, ptr %6, align 8, !dbg !1543
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1544
  store i32 %3, ptr %7, align 8, !dbg !1545
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1546
  %9 = load i32, ptr %8, align 4, !dbg !1546
  %10 = add nsw i32 %9, -1424, !dbg !1547
  %11 = sdiv i32 %10, 10, !dbg !1548
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1549
  store i32 %11, ptr %12, align 4, !dbg !1550
  %13 = load i32, ptr %8, align 4, !dbg !1551
  %14 = tail call i32 @Port_Beta8CharacterForModel(i32 noundef %13) #12, !dbg !1552
    #dbg_value(i32 %14, !1535, !DIExpression(), !1553)
  %15 = icmp sgt i32 %14, -1, !dbg !1554
  br i1 %15, label %18, label %16, !dbg !1556

16:                                               ; preds = %5
  %17 = load i32, ptr %12, align 4, !dbg !1557
  br label %19, !dbg !1556

18:                                               ; preds = %5
  store i32 %14, ptr %12, align 4, !dbg !1559
  br label %19, !dbg !1560

19:                                               ; preds = %16, %18
  %20 = phi i32 [ %17, %16 ], [ %14, %18 ], !dbg !1557
  %21 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1561
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2332, !dbg !1561
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1561
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1561
  tail call void @Port_Beta8Ssj4Load(i32 noundef %3, i32 noundef %20, ptr noundef %24) #12, !dbg !1562
  tail call void @BtlObj_InitChains(ptr noundef nonnull %0) #12, !dbg !1563
  ret void, !dbg !1564
}

; Function Attrs: noimplicitfloat
declare !dbg !1565 dso_local void @BtlObjMdl_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1568 dso_local void @BtlObjMdl_Create(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1571 dso_local void @Port_BattleScaleObjectChanged(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1574 dso_local i32 @Port_Beta8CharacterForModel(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1578 dso_local void @Port_Beta8Ssj4Load(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1581 dso_local void @BtlObj_InitChains(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, -2147483648) i32 @BtlObj_Create(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !1582 {
    #dbg_value(i32 %0, !1586, !DIExpression(), !1591)
    #dbg_value(ptr %1, !1587, !DIExpression(), !1591)
    #dbg_value(i32 %2, !1588, !DIExpression(), !1591)
  %4 = tail call i32 @BtlObj_AllocId() #14, !dbg !1592
    #dbg_value(i32 %4, !1589, !DIExpression(), !1591)
  %5 = icmp slt i32 %4, 0, !dbg !1593
  br i1 %5, label %16, label %6, !dbg !1595

6:                                                ; preds = %3
    #dbg_value(i32 %4, !1455, !DIExpression(), !1596)
  %7 = zext nneg i32 %4 to i64, !dbg !1598
  %8 = getelementptr inbounds nuw ptr addrspace(271), ptr @sPortObjTbl, i64 %7, !dbg !1598
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !1599
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1600
    #dbg_value(ptr addrspace(271) poison, !1590, !DIExpression(), !1591)
  tail call void @BtlObj_Setup(ptr noundef %10, i32 noundef %0, ptr noundef %1, i32 noundef %4, i32 noundef %2) #14, !dbg !1601
  %11 = icmp eq i32 %0, 0, !dbg !1602
  br i1 %11, label %12, label %16, !dbg !1604

12:                                               ; preds = %6
    #dbg_value(ptr addrspace(271) %9, !1590, !DIExpression(), !1591)
  %13 = tail call ptr @BtlObj_GetCharaWork(i32 noundef %4) #14, !dbg !1605
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1607
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 5728, !dbg !1608
  store ptr addrspace(271) %14, ptr addrspace(271) %15, align 8, !dbg !1609
  tail call void @BtlObjFlash_Reset(ptr noundef %10) #12, !dbg !1610
  br label %16, !dbg !1611

16:                                               ; preds = %6, %12, %3
  %17 = phi i32 [ -1, %3 ], [ %4, %12 ], [ %4, %6 ], !dbg !1591
  ret i32 %17, !dbg !1612
}

; Function Attrs: noimplicitfloat
declare !dbg !1613 dso_local void @BtlObjFlash_Reset(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlObj_Destroy(i32 noundef %0) local_unnamed_addr #1 !dbg !1614 {
    #dbg_value(i32 %0, !1616, !DIExpression(), !1618)
    #dbg_value(i32 %0, !1455, !DIExpression(), !1619)
  %2 = sext i32 %0 to i64, !dbg !1621
  %3 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjTbl, i64 %2, !dbg !1621
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1622
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1623
    #dbg_value(ptr addrspace(271) %4, !1617, !DIExpression(), !1618)
  %6 = icmp eq ptr addrspace(271) %4, null, !dbg !1624
  br i1 %6, label %30, label %7, !dbg !1626

7:                                                ; preds = %1
    #dbg_value(i32 %0, !1410, !DIExpression(), !1627)
  %8 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1630
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1632
    #dbg_value(ptr addrspace(271) %8, !1411, !DIExpression(), !1627)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 184332, !dbg !1633
  %11 = tail call ptr @List_GetHead(ptr noundef nonnull %10) #12, !dbg !1635
    #dbg_value(ptr addrspace(271) poison, !1412, !DIExpression(), !1627)
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1627
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !1636
  br i1 %13, label %30, label %14, !dbg !1637

14:                                               ; preds = %7, %20
  %15 = phi ptr addrspace(271) [ %22, %20 ], [ %12, %7 ]
  %16 = phi ptr [ %21, %20 ], [ %11, %7 ]
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !1638
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !1638
  %19 = icmp eq i32 %18, %0, !dbg !1639
  br i1 %19, label %24, label %20, !dbg !1640

20:                                               ; preds = %14
  %21 = tail call ptr @List_GetNext(ptr noundef %16) #12, !dbg !1641
    #dbg_value(ptr addrspace(271) poison, !1412, !DIExpression(), !1627)
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !1627
    #dbg_value(ptr addrspace(271) %22, !1412, !DIExpression(), !1627)
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !1642
  br i1 %23, label %30, label %14, !dbg !1643, !llvm.loop !1644

24:                                               ; preds = %14
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 184332, !dbg !1647
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1648
  %27 = tail call ptr @List_Remove(ptr noundef %26, ptr noundef %16) #12, !dbg !1649
    #dbg_value(ptr %27, !1413, !DIExpression(), !1650)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 184320, !dbg !1651
    #dbg_value(ptr addrspace(271) %28, !1419, !DIExpression(), !1650)
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1652
  tail call void @List_PushBack(ptr noundef %29, ptr noundef %27) #12, !dbg !1653
  tail call void @BtlObjMdl_Destroy(ptr noundef %5) #12, !dbg !1654
  br label %30, !dbg !1655

30:                                               ; preds = %20, %7, %1, %24
  %31 = phi i32 [ 0, %1 ], [ 1, %24 ], [ 0, %7 ], [ 0, %20 ], !dbg !1618
  ret i32 %31, !dbg !1656
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, -2147483648) i32 @BtlObj_CreateChara(i32 noundef %0) local_unnamed_addr #1 !dbg !1657 {
    #dbg_value(i32 %0, !1659, !DIExpression(), !1662)
  %2 = tail call ptr @BtlRes_GetSlot(i32 noundef %0) #14, !dbg !1663
    #dbg_value(ptr %2, !1660, !DIExpression(), !1664)
    #dbg_value(i32 0, !1586, !DIExpression(), !1665)
    #dbg_value(ptr %2, !1587, !DIExpression(), !1665)
    #dbg_value(i32 1, !1588, !DIExpression(), !1665)
  %3 = tail call i32 @BtlObj_AllocId() #14, !dbg !1667
    #dbg_value(i32 %3, !1589, !DIExpression(), !1665)
  %4 = icmp slt i32 %3, 0, !dbg !1668
  br i1 %4, label %13, label %5, !dbg !1669

5:                                                ; preds = %1
    #dbg_value(i32 %3, !1455, !DIExpression(), !1670)
  %6 = zext nneg i32 %3 to i64, !dbg !1672
  %7 = getelementptr inbounds nuw ptr addrspace(271), ptr @sPortObjTbl, i64 %6, !dbg !1672
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1673
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1674
    #dbg_value(ptr addrspace(271) poison, !1590, !DIExpression(), !1665)
  tail call void @BtlObj_Setup(ptr noundef %9, i32 noundef 0, ptr noundef %2, i32 noundef %3, i32 noundef 1) #14, !dbg !1675
    #dbg_value(ptr addrspace(271) %8, !1590, !DIExpression(), !1665)
  %10 = tail call ptr @BtlObj_GetCharaWork(i32 noundef %3) #14, !dbg !1676
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1677
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 5728, !dbg !1678
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 8, !dbg !1679
  tail call void @BtlObjFlash_Reset(ptr noundef %9) #12, !dbg !1680
  br label %13, !dbg !1681

13:                                               ; preds = %1, %5
  %14 = phi i32 [ -1, %1 ], [ %3, %5 ], !dbg !1665
  ret i32 %14, !dbg !1682
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlRes_GetSlot(i32 noundef %0) local_unnamed_addr #6 !dbg !1683 {
    #dbg_value(i32 %0, !1687, !DIExpression(), !1705)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1706
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661324, !dbg !1712
    #dbg_value(ptr addrspace(271) %3, !1688, !DIExpression(), !1705)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662836, !dbg !1713
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1713
  %6 = icmp eq i32 %5, 0, !dbg !1715
  br i1 %6, label %20, label %7, !dbg !1716

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662668, !dbg !1717
    #dbg_value(i32 0, !1704, !DIExpression(), !1705)
    #dbg_value(ptr addrspace(271) %8, !1703, !DIExpression(), !1705)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662720, !dbg !1719
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1719
  %11 = icmp eq i32 %10, %0, !dbg !1723
  br i1 %11, label %12, label %15, !dbg !1724

12:                                               ; preds = %15, %7
  %13 = phi ptr addrspace(271) [ %8, %7 ], [ %16, %15 ]
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1725
  br label %142, !dbg !1727

15:                                               ; preds = %7
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662724, !dbg !1728
    #dbg_value(ptr addrspace(271) %16, !1703, !DIExpression(), !1705)
    #dbg_value(i32 1, !1704, !DIExpression(), !1705)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662776, !dbg !1719
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1719
  %19 = icmp eq i32 %18, %0, !dbg !1729
  br i1 %19, label %12, label %20, !dbg !1730

20:                                               ; preds = %15, %1
    #dbg_value(i32 0, !1704, !DIExpression(), !1705)
    #dbg_value(ptr addrspace(271) %3, !1703, !DIExpression(), !1705)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661376, !dbg !1731
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1731
  %23 = icmp eq i32 %22, %0, !dbg !1735
  br i1 %23, label %24, label %27, !dbg !1736

24:                                               ; preds = %137, %132, %127, %122, %117, %112, %107, %102, %97, %92, %87, %82, %77, %72, %67, %62, %57, %52, %47, %42, %37, %32, %27, %20
  %25 = phi ptr addrspace(271) [ %3, %20 ], [ %28, %27 ], [ %33, %32 ], [ %38, %37 ], [ %43, %42 ], [ %48, %47 ], [ %53, %52 ], [ %58, %57 ], [ %63, %62 ], [ %68, %67 ], [ %73, %72 ], [ %78, %77 ], [ %83, %82 ], [ %88, %87 ], [ %93, %92 ], [ %98, %97 ], [ %103, %102 ], [ %108, %107 ], [ %113, %112 ], [ %118, %117 ], [ %123, %122 ], [ %128, %127 ], [ %133, %132 ], [ %138, %137 ]
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1737
  br label %142, !dbg !1739

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661380, !dbg !1740
    #dbg_value(ptr addrspace(271) %28, !1703, !DIExpression(), !1705)
    #dbg_value(i32 1, !1704, !DIExpression(), !1705)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661432, !dbg !1731
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1731
  %31 = icmp eq i32 %30, %0, !dbg !1741
  br i1 %31, label %24, label %32, !dbg !1742

32:                                               ; preds = %27
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661436, !dbg !1743
    #dbg_value(ptr addrspace(271) %33, !1703, !DIExpression(), !1705)
    #dbg_value(i32 2, !1704, !DIExpression(), !1705)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661488, !dbg !1731
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1731
  %36 = icmp eq i32 %35, %0, !dbg !1744
  br i1 %36, label %24, label %37, !dbg !1745

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661492, !dbg !1746
    #dbg_value(ptr addrspace(271) %38, !1703, !DIExpression(), !1705)
    #dbg_value(i32 3, !1704, !DIExpression(), !1705)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661544, !dbg !1731
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1731
  %41 = icmp eq i32 %40, %0, !dbg !1747
  br i1 %41, label %24, label %42, !dbg !1748

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661548, !dbg !1749
    #dbg_value(ptr addrspace(271) %43, !1703, !DIExpression(), !1705)
    #dbg_value(i32 4, !1704, !DIExpression(), !1705)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661600, !dbg !1731
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1731
  %46 = icmp eq i32 %45, %0, !dbg !1750
  br i1 %46, label %24, label %47, !dbg !1751

47:                                               ; preds = %42
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661604, !dbg !1752
    #dbg_value(ptr addrspace(271) %48, !1703, !DIExpression(), !1705)
    #dbg_value(i32 5, !1704, !DIExpression(), !1705)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661656, !dbg !1731
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1731
  %51 = icmp eq i32 %50, %0, !dbg !1753
  br i1 %51, label %24, label %52, !dbg !1754

52:                                               ; preds = %47
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661660, !dbg !1755
    #dbg_value(ptr addrspace(271) %53, !1703, !DIExpression(), !1705)
    #dbg_value(i32 6, !1704, !DIExpression(), !1705)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661712, !dbg !1731
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1731
  %56 = icmp eq i32 %55, %0, !dbg !1756
  br i1 %56, label %24, label %57, !dbg !1757

57:                                               ; preds = %52
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661716, !dbg !1758
    #dbg_value(ptr addrspace(271) %58, !1703, !DIExpression(), !1705)
    #dbg_value(i32 7, !1704, !DIExpression(), !1705)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661768, !dbg !1731
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1731
  %61 = icmp eq i32 %60, %0, !dbg !1759
  br i1 %61, label %24, label %62, !dbg !1760

62:                                               ; preds = %57
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661772, !dbg !1761
    #dbg_value(ptr addrspace(271) %63, !1703, !DIExpression(), !1705)
    #dbg_value(i32 8, !1704, !DIExpression(), !1705)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661824, !dbg !1731
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1731
  %66 = icmp eq i32 %65, %0, !dbg !1762
  br i1 %66, label %24, label %67, !dbg !1763

67:                                               ; preds = %62
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661828, !dbg !1764
    #dbg_value(ptr addrspace(271) %68, !1703, !DIExpression(), !1705)
    #dbg_value(i32 9, !1704, !DIExpression(), !1705)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661880, !dbg !1731
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1731
  %71 = icmp eq i32 %70, %0, !dbg !1765
  br i1 %71, label %24, label %72, !dbg !1766

72:                                               ; preds = %67
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661884, !dbg !1767
    #dbg_value(ptr addrspace(271) %73, !1703, !DIExpression(), !1705)
    #dbg_value(i32 10, !1704, !DIExpression(), !1705)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661936, !dbg !1731
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1731
  %76 = icmp eq i32 %75, %0, !dbg !1768
  br i1 %76, label %24, label %77, !dbg !1769

77:                                               ; preds = %72
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661940, !dbg !1770
    #dbg_value(ptr addrspace(271) %78, !1703, !DIExpression(), !1705)
    #dbg_value(i32 11, !1704, !DIExpression(), !1705)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661992, !dbg !1731
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !1731
  %81 = icmp eq i32 %80, %0, !dbg !1771
  br i1 %81, label %24, label %82, !dbg !1772

82:                                               ; preds = %77
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661996, !dbg !1773
    #dbg_value(ptr addrspace(271) %83, !1703, !DIExpression(), !1705)
    #dbg_value(i32 12, !1704, !DIExpression(), !1705)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662048, !dbg !1731
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1731
  %86 = icmp eq i32 %85, %0, !dbg !1774
  br i1 %86, label %24, label %87, !dbg !1775

87:                                               ; preds = %82
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662052, !dbg !1776
    #dbg_value(ptr addrspace(271) %88, !1703, !DIExpression(), !1705)
    #dbg_value(i32 13, !1704, !DIExpression(), !1705)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662104, !dbg !1731
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1731
  %91 = icmp eq i32 %90, %0, !dbg !1777
  br i1 %91, label %24, label %92, !dbg !1778

92:                                               ; preds = %87
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662108, !dbg !1779
    #dbg_value(ptr addrspace(271) %93, !1703, !DIExpression(), !1705)
    #dbg_value(i32 14, !1704, !DIExpression(), !1705)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662160, !dbg !1731
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1731
  %96 = icmp eq i32 %95, %0, !dbg !1780
  br i1 %96, label %24, label %97, !dbg !1781

97:                                               ; preds = %92
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662164, !dbg !1782
    #dbg_value(ptr addrspace(271) %98, !1703, !DIExpression(), !1705)
    #dbg_value(i32 15, !1704, !DIExpression(), !1705)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662216, !dbg !1731
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !1731
  %101 = icmp eq i32 %100, %0, !dbg !1783
  br i1 %101, label %24, label %102, !dbg !1784

102:                                              ; preds = %97
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662220, !dbg !1785
    #dbg_value(ptr addrspace(271) %103, !1703, !DIExpression(), !1705)
    #dbg_value(i32 16, !1704, !DIExpression(), !1705)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662272, !dbg !1731
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1731
  %106 = icmp eq i32 %105, %0, !dbg !1786
  br i1 %106, label %24, label %107, !dbg !1787

107:                                              ; preds = %102
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662276, !dbg !1788
    #dbg_value(ptr addrspace(271) %108, !1703, !DIExpression(), !1705)
    #dbg_value(i32 17, !1704, !DIExpression(), !1705)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662328, !dbg !1731
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1731
  %111 = icmp eq i32 %110, %0, !dbg !1789
  br i1 %111, label %24, label %112, !dbg !1790

112:                                              ; preds = %107
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662332, !dbg !1791
    #dbg_value(ptr addrspace(271) %113, !1703, !DIExpression(), !1705)
    #dbg_value(i32 18, !1704, !DIExpression(), !1705)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662384, !dbg !1731
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !1731
  %116 = icmp eq i32 %115, %0, !dbg !1792
  br i1 %116, label %24, label %117, !dbg !1793

117:                                              ; preds = %112
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662388, !dbg !1794
    #dbg_value(ptr addrspace(271) %118, !1703, !DIExpression(), !1705)
    #dbg_value(i32 19, !1704, !DIExpression(), !1705)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662440, !dbg !1731
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !1731
  %121 = icmp eq i32 %120, %0, !dbg !1795
  br i1 %121, label %24, label %122, !dbg !1796

122:                                              ; preds = %117
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662444, !dbg !1797
    #dbg_value(ptr addrspace(271) %123, !1703, !DIExpression(), !1705)
    #dbg_value(i32 20, !1704, !DIExpression(), !1705)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662496, !dbg !1731
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1731
  %126 = icmp eq i32 %125, %0, !dbg !1798
  br i1 %126, label %24, label %127, !dbg !1799

127:                                              ; preds = %122
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662500, !dbg !1800
    #dbg_value(ptr addrspace(271) %128, !1703, !DIExpression(), !1705)
    #dbg_value(i32 21, !1704, !DIExpression(), !1705)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662552, !dbg !1731
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !1731
  %131 = icmp eq i32 %130, %0, !dbg !1801
  br i1 %131, label %24, label %132, !dbg !1802

132:                                              ; preds = %127
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662556, !dbg !1803
    #dbg_value(ptr addrspace(271) %133, !1703, !DIExpression(), !1705)
    #dbg_value(i32 22, !1704, !DIExpression(), !1705)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662608, !dbg !1731
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !1731
  %136 = icmp eq i32 %135, %0, !dbg !1804
  br i1 %136, label %24, label %137, !dbg !1805

137:                                              ; preds = %132
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662612, !dbg !1806
    #dbg_value(ptr addrspace(271) %138, !1703, !DIExpression(), !1705)
    #dbg_value(i32 23, !1704, !DIExpression(), !1705)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662664, !dbg !1731
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !1731
  %141 = icmp eq i32 %140, %0, !dbg !1807
  br i1 %141, label %24, label %142, !dbg !1808

142:                                              ; preds = %137, %24, %12
  %143 = phi ptr [ %14, %12 ], [ %26, %24 ], [ null, %137 ], !dbg !1705
  ret ptr %143, !dbg !1809
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_Rebind(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1810 {
    #dbg_value(i32 %0, !1814, !DIExpression(), !1818)
    #dbg_value(i32 %1, !1815, !DIExpression(), !1818)
  %3 = tail call ptr @BtlRes_GetSlot(i32 noundef %1) #14, !dbg !1819
    #dbg_value(ptr addrspace(271) poison, !1816, !DIExpression(), !1818)
    #dbg_value(i32 %0, !1455, !DIExpression(), !1820)
  %4 = sext i32 %0 to i64, !dbg !1822
  %5 = getelementptr inbounds ptr addrspace(271), ptr @sPortObjTbl, i64 %4, !dbg !1822
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !1823
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1824
    #dbg_value(ptr addrspace(271) %6, !1817, !DIExpression(), !1818)
  tail call void @BtlObj_Setup(ptr noundef %7, i32 noundef 0, ptr noundef %3, i32 noundef %0, i32 noundef 1) #14, !dbg !1825
  %8 = tail call ptr @BtlObj_GetCharaWork(i32 noundef %0) #14, !dbg !1826
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1827
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5728, !dbg !1828
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 8, !dbg !1829
  tail call void @BtlObjFlash_Reset(ptr noundef %7) #12, !dbg !1830
  ret void, !dbg !1831
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local nonnull ptr @BtlRes_GetWork() local_unnamed_addr #4 !dbg !1707 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1832
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661324, !dbg !1833
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1834
  ret ptr %3, !dbg !1835
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlObj_RequestCharaModel(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !1836 {
    #dbg_value(i32 %0, !1838, !DIExpression(), !1847)
    #dbg_value(i32 %1, !1839, !DIExpression(), !1847)
    #dbg_value(i32 %2, !1840, !DIExpression(), !1847)
    #dbg_value(i32 %3, !1841, !DIExpression(), !1847)
  %5 = icmp ne i32 %3, 0, !dbg !1848
  %6 = mul nsw i32 %1, 10, !dbg !1850
    #dbg_value(i32 %9, !1842, !DIExpression(), !1847)
    #dbg_value(i32 %9, !1842, !DIExpression(), !1847)
  %7 = select i1 %5, i32 1428, i32 1424
  %8 = add i32 %2, %7, !dbg !1850
  %9 = add i32 %8, %6, !dbg !1850
    #dbg_value(i32 %9, !1842, !DIExpression(), !1847)
  %10 = zext i1 %5 to i32, !dbg !1851
  %11 = add nsw i32 %6, 1433, !dbg !1852
  %12 = tail call i32 @Port_Beta8ResolveFile(i32 noundef %1, i32 noundef %2, i32 noundef %10, i32 noundef 2, i32 noundef %11) #12, !dbg !1853
    #dbg_value(i32 %12, !1843, !DIExpression(), !1854)
  %13 = add nsw i32 %6, 1432, !dbg !1855
  %14 = tail call i32 @Port_Beta8ResolveFile(i32 noundef %1, i32 noundef %2, i32 noundef %10, i32 noundef 1, i32 noundef %13) #12, !dbg !1856
    #dbg_value(i32 %14, !1845, !DIExpression(), !1854)
  %15 = tail call i32 @Port_Beta8ResolveFile(i32 noundef %1, i32 noundef %2, i32 noundef %10, i32 noundef 0, i32 noundef %9) #12, !dbg !1857
    #dbg_value(i32 %15, !1846, !DIExpression(), !1854)
  %16 = tail call i32 @BtlRes_Request(i32 noundef 1, i32 noundef %15, i32 noundef %14, i32 noundef %12) #14, !dbg !1858
  ret i32 %16, !dbg !1859
}

; Function Attrs: noimplicitfloat
declare !dbg !1860 dso_local i32 @Port_Beta8ResolveFile(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlRes_Request(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !1863 {
    #dbg_value(i32 %0, !1865, !DIExpression(), !1870)
    #dbg_value(i32 %1, !1866, !DIExpression(), !1870)
    #dbg_value(i32 %2, !1867, !DIExpression(), !1870)
    #dbg_value(i32 %3, !1868, !DIExpression(), !1870)
  %5 = icmp eq i32 %0, 1, !dbg !1871
  br i1 %5, label %6, label %78, !dbg !1873

6:                                                ; preds = %4
  %7 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !1874
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 661324, !dbg !1884
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1885
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 1344, !dbg !1886
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1887
    #dbg_value(i32 0, !1881, !DIExpression(), !1888)
    #dbg_value(ptr addrspace(271) %11, !1880, !DIExpression(), !1888)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48, !dbg !1889
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1889
  %14 = and i32 %13, 1, !dbg !1893
  %15 = icmp eq i32 %14, 0, !dbg !1894
  br i1 %15, label %16, label %22, !dbg !1895

16:                                               ; preds = %22, %6
  %17 = phi ptr addrspace(271) [ %11, %6 ], [ %23, %22 ]
  %18 = phi i32 [ %13, %6 ], [ %25, %22 ], !dbg !1889
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48
  %20 = or disjoint i32 %18, 1, !dbg !1896
  store i32 %20, ptr addrspace(271) %19, align 4, !dbg !1898
  %21 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1899
  br label %28, !dbg !1900

22:                                               ; preds = %6
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 56, !dbg !1901
    #dbg_value(ptr addrspace(271) %23, !1880, !DIExpression(), !1888)
    #dbg_value(i32 1, !1881, !DIExpression(), !1888)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 104, !dbg !1889
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1889
  %26 = and i32 %25, 1, !dbg !1893
  %27 = icmp eq i32 %26, 0, !dbg !1902
  br i1 %27, label %16, label %28, !dbg !1903

28:                                               ; preds = %16, %22
  %29 = phi ptr [ %21, %16 ], [ null, %22 ], !dbg !1888
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !1904
    #dbg_value(ptr addrspace(271) %30, !1869, !DIExpression(), !1870)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !1905
  br i1 %31, label %174, label %32, !dbg !1907

32:                                               ; preds = %28
    #dbg_value(ptr %29, !1908, !DIExpression(), !1916)
    #dbg_value(i32 %1, !1913, !DIExpression(), !1916)
    #dbg_value(i32 %2, !1914, !DIExpression(), !1916)
    #dbg_value(i32 %3, !1915, !DIExpression(), !1916)
    #dbg_value(ptr %29, !1918, !DIExpression(), !1925)
    #dbg_value(i32 %1, !1924, !DIExpression(), !1925)
  %33 = icmp sgt i32 %1, -1, !dbg !1927
  br i1 %33, label %34, label %37, !dbg !1929

34:                                               ; preds = %32
  %35 = getelementptr inbounds nuw i8, ptr %29, i64 8, !dbg !1930
  store i32 %1, ptr %35, align 4, !dbg !1932
  %36 = tail call i32 @File_GetSize(i32 noundef %1) #12, !dbg !1933
  br label %41, !dbg !1934

37:                                               ; preds = %32
  %38 = icmp eq i32 %1, -99, !dbg !1935
  br i1 %38, label %45, label %39, !dbg !1937

39:                                               ; preds = %37
  %40 = getelementptr inbounds nuw i8, ptr %29, i64 4, !dbg !1938
  store i32 0, ptr %40, align 4, !dbg !1940
  br label %41, !dbg !1941

41:                                               ; preds = %39, %34
  %42 = phi i64 [ 8, %39 ], [ 4, %34 ]
  %43 = phi i32 [ -1, %39 ], [ %36, %34 ]
  %44 = getelementptr inbounds nuw i8, ptr %29, i64 %42, !dbg !1942
  store i32 %43, ptr %44, align 4, !dbg !1942
  br label %45, !dbg !1943

45:                                               ; preds = %41, %37
  %46 = getelementptr inbounds nuw i8, ptr %29, i64 16, !dbg !1944
    #dbg_value(ptr %46, !1918, !DIExpression(), !1945)
    #dbg_value(i32 %2, !1924, !DIExpression(), !1945)
  %47 = icmp sgt i32 %2, -1, !dbg !1947
  br i1 %47, label %48, label %51, !dbg !1948

48:                                               ; preds = %45
  %49 = getelementptr inbounds nuw i8, ptr %29, i64 24, !dbg !1949
  store i32 %2, ptr %49, align 4, !dbg !1950
  %50 = tail call i32 @File_GetSize(i32 noundef %2) #12, !dbg !1951
  br label %55, !dbg !1952

51:                                               ; preds = %45
  %52 = icmp eq i32 %2, -99, !dbg !1953
  br i1 %52, label %59, label %53, !dbg !1954

53:                                               ; preds = %51
  %54 = getelementptr inbounds nuw i8, ptr %29, i64 20, !dbg !1955
  store i32 0, ptr %54, align 4, !dbg !1956
  br label %55, !dbg !1957

55:                                               ; preds = %53, %48
  %56 = phi i64 [ 8, %53 ], [ 4, %48 ]
  %57 = phi i32 [ -1, %53 ], [ %50, %48 ]
  %58 = getelementptr inbounds nuw i8, ptr %46, i64 %56, !dbg !1958
  store i32 %57, ptr %58, align 4, !dbg !1958
  br label %59, !dbg !1959

59:                                               ; preds = %55, %51
  %60 = getelementptr inbounds nuw i8, ptr %29, i64 32, !dbg !1960
    #dbg_value(ptr %60, !1918, !DIExpression(), !1961)
    #dbg_value(i32 %3, !1924, !DIExpression(), !1961)
  %61 = icmp sgt i32 %3, -1, !dbg !1963
  br i1 %61, label %62, label %65, !dbg !1964

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr %29, i64 40, !dbg !1965
  store i32 %3, ptr %63, align 4, !dbg !1966
  %64 = tail call i32 @File_GetSize(i32 noundef %3) #12, !dbg !1967
  br label %69, !dbg !1968

65:                                               ; preds = %59
  %66 = icmp eq i32 %3, -99, !dbg !1969
  br i1 %66, label %73, label %67, !dbg !1970

67:                                               ; preds = %65
  %68 = getelementptr inbounds nuw i8, ptr %29, i64 36, !dbg !1971
  store i32 0, ptr %68, align 4, !dbg !1972
  br label %69, !dbg !1973

69:                                               ; preds = %67, %62
  %70 = phi i64 [ 8, %67 ], [ 4, %62 ]
  %71 = phi i32 [ -1, %67 ], [ %64, %62 ]
  %72 = getelementptr inbounds nuw i8, ptr %60, i64 %70, !dbg !1974
  store i32 %71, ptr %72, align 4, !dbg !1974
  br label %73, !dbg !1975

73:                                               ; preds = %65, %69
  tail call void @BtlRes_LoadFile(ptr noundef %29, i32 noundef 0) #14, !dbg !1976
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !1977
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1978
  tail call void @BtlRes_LoadFile(ptr noundef %75, i32 noundef 0) #14, !dbg !1979
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 32, !dbg !1980
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1981
  tail call void @BtlRes_LoadFile(ptr noundef %77, i32 noundef 0) #14, !dbg !1982
  br label %170, !dbg !1983

78:                                               ; preds = %4
  %79 = tail call ptr @BtlRes_AllocSlot() #14, !dbg !1984
  %80 = addrspacecast ptr %79 to ptr addrspace(271), !dbg !1986
    #dbg_value(ptr addrspace(271) %80, !1869, !DIExpression(), !1870)
  %81 = icmp eq ptr addrspace(271) %80, null, !dbg !1987
  br i1 %81, label %174, label %82, !dbg !1989

82:                                               ; preds = %78
    #dbg_value(ptr %79, !1908, !DIExpression(), !1990)
    #dbg_value(i32 %1, !1913, !DIExpression(), !1990)
    #dbg_value(i32 %2, !1914, !DIExpression(), !1990)
    #dbg_value(i32 %3, !1915, !DIExpression(), !1990)
    #dbg_value(ptr %79, !1918, !DIExpression(), !1992)
    #dbg_value(i32 %1, !1924, !DIExpression(), !1992)
  %83 = icmp sgt i32 %1, -1, !dbg !1994
  br i1 %83, label %84, label %87, !dbg !1995

84:                                               ; preds = %82
  %85 = getelementptr inbounds nuw i8, ptr %79, i64 8, !dbg !1996
  store i32 %1, ptr %85, align 4, !dbg !1997
  %86 = tail call i32 @File_GetSize(i32 noundef %1) #12, !dbg !1998
  br label %91, !dbg !1999

87:                                               ; preds = %82
  %88 = icmp eq i32 %1, -99, !dbg !2000
  br i1 %88, label %95, label %89, !dbg !2001

89:                                               ; preds = %87
  %90 = getelementptr inbounds nuw i8, ptr %79, i64 4, !dbg !2002
  store i32 0, ptr %90, align 4, !dbg !2003
  br label %91, !dbg !2004

91:                                               ; preds = %89, %84
  %92 = phi i64 [ 8, %89 ], [ 4, %84 ]
  %93 = phi i32 [ -1, %89 ], [ %86, %84 ]
  %94 = getelementptr inbounds nuw i8, ptr %79, i64 %92, !dbg !2005
  store i32 %93, ptr %94, align 4, !dbg !2005
  br label %95, !dbg !2006

95:                                               ; preds = %91, %87
  %96 = getelementptr inbounds nuw i8, ptr %79, i64 16, !dbg !2007
    #dbg_value(ptr %96, !1918, !DIExpression(), !2008)
    #dbg_value(i32 %2, !1924, !DIExpression(), !2008)
  %97 = icmp sgt i32 %2, -1, !dbg !2010
  br i1 %97, label %98, label %101, !dbg !2011

98:                                               ; preds = %95
  %99 = getelementptr inbounds nuw i8, ptr %79, i64 24, !dbg !2012
  store i32 %2, ptr %99, align 4, !dbg !2013
  %100 = tail call i32 @File_GetSize(i32 noundef %2) #12, !dbg !2014
  br label %105, !dbg !2015

101:                                              ; preds = %95
  %102 = icmp eq i32 %2, -99, !dbg !2016
  br i1 %102, label %109, label %103, !dbg !2017

103:                                              ; preds = %101
  %104 = getelementptr inbounds nuw i8, ptr %79, i64 20, !dbg !2018
  store i32 0, ptr %104, align 4, !dbg !2019
  br label %105, !dbg !2020

105:                                              ; preds = %103, %98
  %106 = phi i64 [ 8, %103 ], [ 4, %98 ]
  %107 = phi i32 [ -1, %103 ], [ %100, %98 ]
  %108 = getelementptr inbounds nuw i8, ptr %96, i64 %106, !dbg !2021
  store i32 %107, ptr %108, align 4, !dbg !2021
  br label %109, !dbg !2022

109:                                              ; preds = %105, %101
  %110 = getelementptr inbounds nuw i8, ptr %79, i64 32, !dbg !2023
    #dbg_value(ptr %110, !1918, !DIExpression(), !2024)
    #dbg_value(i32 %3, !1924, !DIExpression(), !2024)
  %111 = icmp sgt i32 %3, -1, !dbg !2026
  br i1 %111, label %112, label %115, !dbg !2027

112:                                              ; preds = %109
  %113 = getelementptr inbounds nuw i8, ptr %79, i64 40, !dbg !2028
  store i32 %3, ptr %113, align 4, !dbg !2029
  %114 = tail call i32 @File_GetSize(i32 noundef %3) #12, !dbg !2030
  br label %119, !dbg !2031

115:                                              ; preds = %109
  %116 = icmp eq i32 %3, -99, !dbg !2032
  br i1 %116, label %123, label %117, !dbg !2033

117:                                              ; preds = %115
  %118 = getelementptr inbounds nuw i8, ptr %79, i64 36, !dbg !2034
  store i32 0, ptr %118, align 4, !dbg !2035
  br label %119, !dbg !2036

119:                                              ; preds = %117, %112
  %120 = phi i64 [ 8, %117 ], [ 4, %112 ]
  %121 = phi i32 [ -1, %117 ], [ %114, %112 ]
  %122 = getelementptr inbounds nuw i8, ptr %110, i64 %120, !dbg !2037
  store i32 %121, ptr %122, align 4, !dbg !2037
  br label %123, !dbg !2038

123:                                              ; preds = %115, %119
    #dbg_value(ptr %79, !2039, !DIExpression(), !2043)
    #dbg_value(i32 1, !2042, !DIExpression(), !2043)
    #dbg_value(ptr %79, !2045, !DIExpression(), !2051)
    #dbg_value(i32 0, !2050, !DIExpression(), !2051)
  %124 = load ptr addrspace(271), ptr %79, align 4, !dbg !2055
  %125 = icmp eq ptr addrspace(271) %124, null, !dbg !2057
  br i1 %125, label %130, label %126, !dbg !2058

126:                                              ; preds = %123
  %127 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !2059
  tail call void @Heap_Free(ptr noundef %127) #12, !dbg !2061
    #dbg_value(i32 1, !2050, !DIExpression(), !2051)
  store ptr addrspace(271) null, ptr %79, align 4, !dbg !2062
  %128 = getelementptr inbounds nuw i8, ptr %79, i64 4, !dbg !2063
  store i32 0, ptr %128, align 4, !dbg !2064
  %129 = getelementptr inbounds nuw i8, ptr %79, i64 8, !dbg !2065
  store i32 -1, ptr %129, align 4, !dbg !2066
    #dbg_value(i32 poison, !2050, !DIExpression(), !2051)
  br label %136, !dbg !2067

130:                                              ; preds = %123
  %131 = getelementptr inbounds nuw i8, ptr %79, i64 8
  %132 = load i32, ptr %131, align 4, !dbg !2069
    #dbg_value(i32 poison, !2050, !DIExpression(), !2051)
  %133 = icmp sgt i32 %132, -1, !dbg !2070
  br i1 %133, label %134, label %136, !dbg !2071

134:                                              ; preds = %130
  %135 = tail call ptr addrspace(271) @File_Request(i32 noundef %132, ptr noundef null, i32 noundef 0) #12, !dbg !2072
  store ptr addrspace(271) %135, ptr %79, align 4, !dbg !2074
  br label %136, !dbg !2075

136:                                              ; preds = %126, %130, %134
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !2076
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !2077
    #dbg_value(ptr %138, !2039, !DIExpression(), !2078)
    #dbg_value(i32 1, !2042, !DIExpression(), !2078)
    #dbg_value(ptr %138, !2045, !DIExpression(), !2080)
    #dbg_value(i32 0, !2050, !DIExpression(), !2080)
  %139 = load ptr addrspace(271), ptr %138, align 4, !dbg !2082
  %140 = icmp eq ptr addrspace(271) %139, null, !dbg !2083
  br i1 %140, label %145, label %141, !dbg !2084

141:                                              ; preds = %136
  %142 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !2085
  tail call void @Heap_Free(ptr noundef %142) #12, !dbg !2086
    #dbg_value(i32 1, !2050, !DIExpression(), !2080)
  store ptr addrspace(271) null, ptr %138, align 4, !dbg !2087
  %143 = getelementptr inbounds nuw i8, ptr %138, i64 4, !dbg !2088
  store i32 0, ptr %143, align 4, !dbg !2089
  %144 = getelementptr inbounds nuw i8, ptr %138, i64 8, !dbg !2090
  store i32 -1, ptr %144, align 4, !dbg !2091
    #dbg_value(i32 poison, !2050, !DIExpression(), !2080)
  br label %151, !dbg !2092

145:                                              ; preds = %136
  %146 = getelementptr inbounds nuw i8, ptr %138, i64 8
  %147 = load i32, ptr %146, align 4, !dbg !2093
    #dbg_value(i32 poison, !2050, !DIExpression(), !2080)
  %148 = icmp sgt i32 %147, -1, !dbg !2094
  br i1 %148, label %149, label %151, !dbg !2095

149:                                              ; preds = %145
  %150 = tail call ptr addrspace(271) @File_Request(i32 noundef %147, ptr noundef null, i32 noundef 0) #12, !dbg !2096
  store ptr addrspace(271) %150, ptr %138, align 4, !dbg !2097
  br label %151, !dbg !2098

151:                                              ; preds = %141, %145, %149
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 32, !dbg !2099
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !2100
    #dbg_value(ptr %153, !2039, !DIExpression(), !2101)
    #dbg_value(i32 1, !2042, !DIExpression(), !2101)
    #dbg_value(ptr %153, !2045, !DIExpression(), !2103)
    #dbg_value(i32 0, !2050, !DIExpression(), !2103)
  %154 = load ptr addrspace(271), ptr %153, align 4, !dbg !2105
  %155 = icmp eq ptr addrspace(271) %154, null, !dbg !2106
  br i1 %155, label %160, label %156, !dbg !2107

156:                                              ; preds = %151
  %157 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !2108
  tail call void @Heap_Free(ptr noundef %157) #12, !dbg !2109
    #dbg_value(i32 1, !2050, !DIExpression(), !2103)
  store ptr addrspace(271) null, ptr %153, align 4, !dbg !2110
  %158 = getelementptr inbounds nuw i8, ptr %153, i64 4, !dbg !2111
  store i32 0, ptr %158, align 4, !dbg !2112
  %159 = getelementptr inbounds nuw i8, ptr %153, i64 8, !dbg !2113
  store i32 -1, ptr %159, align 4, !dbg !2114
    #dbg_value(i32 poison, !2050, !DIExpression(), !2103)
  br label %166, !dbg !2115

160:                                              ; preds = %151
  %161 = getelementptr inbounds nuw i8, ptr %153, i64 8
  %162 = load i32, ptr %161, align 4, !dbg !2116
    #dbg_value(i32 poison, !2050, !DIExpression(), !2103)
  %163 = icmp sgt i32 %162, -1, !dbg !2117
  br i1 %163, label %164, label %166, !dbg !2118

164:                                              ; preds = %160
  %165 = tail call ptr addrspace(271) @File_Request(i32 noundef %162, ptr noundef null, i32 noundef 0) #12, !dbg !2119
  store ptr addrspace(271) %165, ptr %153, align 4, !dbg !2120
  br label %166, !dbg !2121

166:                                              ; preds = %156, %160, %164
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 48, !dbg !2122
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !2123
  %169 = or i32 %168, 2, !dbg !2124
  store i32 %169, ptr addrspace(271) %167, align 4, !dbg !2125
  br label %170

170:                                              ; preds = %166, %73
  %171 = phi ptr addrspace(271) [ %30, %73 ], [ %80, %166 ], !dbg !2126
    #dbg_value(ptr addrspace(271) %171, !1869, !DIExpression(), !1870)
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 52, !dbg !2127
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !2128
  br label %174, !dbg !2129

174:                                              ; preds = %78, %28, %170
  %175 = phi i32 [ -1, %28 ], [ %173, %170 ], [ -1, %78 ], !dbg !1870
  ret i32 %175, !dbg !2130
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlObj_GetWork() local_unnamed_addr #4 !dbg !2131 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2146
  %2 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !2147
  ret ptr %2, !dbg !2148
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BtlObj_IsInit() local_unnamed_addr #4 !dbg !2149 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2150
  %2 = icmp ne ptr addrspace(271) %1, null, !dbg !2151
  %3 = zext i1 %2 to i32, !dbg !2152
  ret i32 %3, !dbg !2153
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlRes_CommitReloadEx() local_unnamed_addr #5 !dbg !2154 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2155
    #dbg_value(ptr addrspace(271) %1, !2159, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !2166)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662832, !dbg !2167
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2167
  %4 = icmp sgt i32 %3, -1, !dbg !2168
  br i1 %4, label %5, label %20, !dbg !2169

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !2159, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !2166)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662828, !dbg !2170
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2171
    #dbg_value(ptr addrspace(271) %7, !2160, !DIExpression(), !2172)
  %8 = tail call ptr @BtlRes_GetSlot(i32 noundef %3) #14, !dbg !2173
    #dbg_value(ptr %8, !2164, !DIExpression(), !2172)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2174
    #dbg_value(ptr %8, !2175, !DIExpression(), !2182)
    #dbg_value(ptr %9, !2180, !DIExpression(), !2182)
  %10 = load ptr addrspace(271), ptr %8, align 4, !dbg !2184
    #dbg_value(ptr addrspace(271) %10, !2181, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2182)
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !2185
  %12 = load i32, ptr %11, align 4, !dbg !2186
    #dbg_value(i32 %12, !2181, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2182)
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2187
  %14 = load i32, ptr %13, align 4, !dbg !2188
    #dbg_value(i32 %14, !2181, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2182)
    #dbg_value(ptr %8, !2189, !DIExpression(), !2193)
    #dbg_value(ptr %9, !2192, !DIExpression(), !2193)
  %15 = load ptr addrspace(271), ptr %9, align 4, !dbg !2195
  store ptr addrspace(271) %15, ptr %8, align 4, !dbg !2196
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !2197
  %17 = load i32, ptr %16, align 4, !dbg !2198
  store i32 %17, ptr %11, align 4, !dbg !2199
  %18 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2200
  %19 = load i32, ptr %18, align 4, !dbg !2201
  store i32 %19, ptr %13, align 4, !dbg !2202
  store ptr addrspace(271) %10, ptr %9, align 4, !dbg !2203
  store i32 %12, ptr %16, align 4, !dbg !2204
  store i32 %14, ptr %18, align 4, !dbg !2205
  store i32 -1, ptr addrspace(271) %2, align 4, !dbg !2206
  br label %20, !dbg !2207

20:                                               ; preds = %0, %5
  ret void, !dbg !2208
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlRes_CommitReload() local_unnamed_addr #5 !dbg !2157 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2209
    #dbg_value(ptr addrspace(271) %1, !2159, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !2211)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662832, !dbg !2212
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2212
  %4 = icmp sgt i32 %3, -1, !dbg !2213
  br i1 %4, label %5, label %20, !dbg !2214

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !2159, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !2211)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662828, !dbg !2215
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2216
    #dbg_value(ptr addrspace(271) %7, !2160, !DIExpression(), !2217)
  %8 = tail call ptr @BtlRes_GetSlot(i32 noundef %3) #14, !dbg !2218
    #dbg_value(ptr %8, !2164, !DIExpression(), !2217)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2219
    #dbg_value(ptr %8, !2175, !DIExpression(), !2220)
    #dbg_value(ptr %9, !2180, !DIExpression(), !2220)
  %10 = load ptr addrspace(271), ptr %8, align 4, !dbg !2222
    #dbg_value(ptr addrspace(271) %10, !2181, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2220)
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !2223
  %12 = load i32, ptr %11, align 4, !dbg !2224
    #dbg_value(i32 %12, !2181, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2220)
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2225
  %14 = load i32, ptr %13, align 4, !dbg !2226
    #dbg_value(i32 %14, !2181, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2220)
    #dbg_value(ptr %8, !2189, !DIExpression(), !2227)
    #dbg_value(ptr %9, !2192, !DIExpression(), !2227)
  %15 = load ptr addrspace(271), ptr %9, align 4, !dbg !2229
  store ptr addrspace(271) %15, ptr %8, align 4, !dbg !2230
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !2231
  %17 = load i32, ptr %16, align 4, !dbg !2232
  store i32 %17, ptr %11, align 4, !dbg !2233
  %18 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2234
  %19 = load i32, ptr %18, align 4, !dbg !2235
  store i32 %19, ptr %13, align 4, !dbg !2236
  store ptr addrspace(271) %10, ptr %9, align 4, !dbg !2237
  store i32 %12, ptr %16, align 4, !dbg !2238
  store i32 %14, ptr %18, align 4, !dbg !2239
  store i32 -1, ptr addrspace(271) %2, align 4, !dbg !2240
  br label %20, !dbg !2241

20:                                               ; preds = %5, %0
  ret void, !dbg !2242
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !2243 {
    #dbg_value(i32 %0, !2245, !DIExpression(), !2246)
  store i32 -1, ptr @sStoryForearmObj, align 4, !dbg !2247
  store i32 -1, ptr @sStoryForearmRes, align 4, !dbg !2251
  tail call void @Port_StoryDetachedClear() #12, !dbg !2252
    #dbg_value(i32 0, !2253, !DIExpression(), !2257)
    #dbg_value(i32 0, !2256, !DIExpression(), !2257)
  %2 = load i32, ptr @sPortObjExtras, align 4, !dbg !2259
  %3 = icmp sgt i32 %2, 0, !dbg !2261
  br i1 %3, label %4, label %14, !dbg !2262

4:                                                ; preds = %1, %4
  %5 = phi i64 [ %10, %4 ], [ 0, %1 ]
    #dbg_value(i64 %5, !2256, !DIExpression(), !2257)
  %6 = getelementptr inbounds nuw ptr addrspace(271), ptr @sPortObjExtra, i64 %5, !dbg !2263
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !2263
  %8 = ptrtoint ptr addrspace(271) %7 to i32, !dbg !2266
  %9 = tail call i32 @Port_GameBigFree(i32 noundef %8) #12, !dbg !2267
  store ptr addrspace(271) null, ptr %6, align 4, !dbg !2268
  %10 = add nuw nsw i64 %5, 1, !dbg !2269
    #dbg_value(i64 %10, !2256, !DIExpression(), !2257)
  %11 = load i32, ptr @sPortObjExtras, align 4, !dbg !2259
  %12 = sext i32 %11 to i64, !dbg !2270
  %13 = icmp slt i64 %10, %12, !dbg !2270
  br i1 %13, label %4, label %14, !dbg !2271, !llvm.loop !2272

14:                                               ; preds = %4, %1
  store i32 0, ptr @sPortObjExtras, align 4, !dbg !2275
  %15 = tail call ptr @memset(ptr noundef nonnull @sPortCharaWork, i32 noundef 0, i32 noundef 128) #12, !dbg !2276
  %16 = tail call ptr @Heap_Alloc(i32 noundef 662848, i32 noundef 32, i32 noundef 0, i32 noundef 2) #12, !dbg !2277
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !2278
  store ptr addrspace(271) %17, ptr @gBtlObjWork, align 4, !dbg !2279
  %18 = tail call ptr @memset(ptr noundef %16, i32 noundef 0, i32 noundef 662848) #12, !dbg !2280
  tail call void @BtlRes_Init(i32 noundef %0) #14, !dbg !2281
  %19 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2282
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2285
    #dbg_value(ptr addrspace(271) %19, !1290, !DIExpression(), !2286)
  %21 = tail call ptr @memset(ptr noundef %20, i32 noundef 0, i32 noundef 504512) #12, !dbg !2287
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 504452, !dbg !2288
  store float 2.000000e+00, ptr addrspace(271) %22, align 4, !dbg !2289
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 184320, !dbg !2290
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2291
  tail call void @List_Init(ptr noundef %24) #12, !dbg !2292
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 184332, !dbg !2293
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2294
  tail call void @List_Init(ptr noundef %26) #12, !dbg !2295
    #dbg_value(ptr addrspace(271) %19, !1292, !DIExpression(), !2286)
    #dbg_value(i32 0, !1293, !DIExpression(), !2286)
  br label %27, !dbg !2296

27:                                               ; preds = %27, %14
  %28 = phi i32 [ 0, %14 ], [ %33, %27 ]
  %29 = phi ptr addrspace(271) [ %19, %14 ], [ %32, %27 ]
    #dbg_value(i32 %28, !1293, !DIExpression(), !2286)
    #dbg_value(ptr addrspace(271) %29, !1292, !DIExpression(), !2286)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !2297
  store i32 %28, ptr addrspace(271) %30, align 8, !dbg !2298
  %31 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !2299
  tail call void @List_PushBack(ptr noundef %24, ptr noundef %31) #12, !dbg !2300
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 5760, !dbg !2301
    #dbg_value(ptr addrspace(271) %32, !1292, !DIExpression(), !2286)
  %33 = add nuw nsw i32 %28, 1, !dbg !2302
    #dbg_value(i32 %33, !1293, !DIExpression(), !2286)
  %34 = icmp eq i32 %33, 32, !dbg !2303
  br i1 %34, label %35, label %27, !dbg !2304, !llvm.loop !2305

35:                                               ; preds = %27
  %36 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2308
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 504512, !dbg !2311
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2312
    #dbg_value(ptr addrspace(271) %37, !951, !DIExpression(), !2313)
  %39 = tail call ptr @memset(ptr noundef %38, i32 noundef 0, i32 noundef 114704) #12, !dbg !2314
    #dbg_value(ptr addrspace(271) %37, !953, !DIExpression(), !2313)
    #dbg_value(i32 0, !954, !DIExpression(), !2313)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 619200
  %41 = addrspacecast ptr addrspace(271) %40 to ptr
  br label %42, !dbg !2315

42:                                               ; preds = %42, %35
  %43 = phi i32 [ 0, %35 ], [ %47, %42 ]
  %44 = phi ptr addrspace(271) [ %37, %35 ], [ %46, %42 ]
    #dbg_value(i32 %43, !954, !DIExpression(), !2313)
    #dbg_value(ptr addrspace(271) %44, !953, !DIExpression(), !2313)
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !2316
  tail call void @SList_PushFront(ptr noundef %41, ptr noundef %45) #12, !dbg !2317
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 224, !dbg !2318
    #dbg_value(ptr addrspace(271) %46, !953, !DIExpression(), !2313)
  %47 = add nuw nsw i32 %43, 1, !dbg !2319
    #dbg_value(i32 %47, !954, !DIExpression(), !2313)
  %48 = icmp eq i32 %47, 512, !dbg !2320
  br i1 %48, label %49, label %42, !dbg !2321, !llvm.loop !2322

49:                                               ; preds = %42
  %50 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2325
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 619216, !dbg !2328
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !2329
    #dbg_value(ptr addrspace(271) %51, !1114, !DIExpression(), !2330)
  %53 = tail call ptr @memset(ptr noundef %52, i32 noundef 0, i32 noundef 464) #12, !dbg !2331
    #dbg_value(i32 0, !1116, !DIExpression(), !2330)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 619664
  %55 = addrspacecast ptr addrspace(271) %54 to ptr
  tail call void @SList_PushFront(ptr noundef %55, ptr noundef %52) #12, !dbg !2332
    #dbg_value(i32 1, !1116, !DIExpression(), !2330)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 619328, !dbg !2333
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !2334
  tail call void @SList_PushFront(ptr noundef %55, ptr noundef %57) #12, !dbg !2332
    #dbg_value(i32 2, !1116, !DIExpression(), !2330)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 619440, !dbg !2333
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !2334
  tail call void @SList_PushFront(ptr noundef %55, ptr noundef %59) #12, !dbg !2332
    #dbg_value(i32 3, !1116, !DIExpression(), !2330)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 619552, !dbg !2333
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !2334
  tail call void @SList_PushFront(ptr noundef %55, ptr noundef %61) #12, !dbg !2332
    #dbg_value(i32 4, !1116, !DIExpression(), !2330)
  tail call void @ObjShadow_InitPool() #12, !dbg !2335
  tail call void @BtlObjLight_Init() #14, !dbg !2336
    #dbg_value(i64 284, !513, !DIExpression(), !2337)
  %62 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2339
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 661040, !dbg !2341
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !2342
    #dbg_value(ptr %64, !516, !DIExpression(), !2337)
  %65 = tail call ptr @memset(ptr noundef %64, i32 noundef 0, i32 noundef 284) #12, !dbg !2343
  tail call void @ObjOutline_Init() #12, !dbg !2344
  tail call void @ObjGlow_Init() #12, !dbg !2347
  tail call void @GfxAlphaKey_Init() #12, !dbg !2348
  ret void, !dbg !2349
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryDetachedReset() local_unnamed_addr #1 !dbg !2248 {
  store i32 -1, ptr @sStoryForearmObj, align 4, !dbg !2350
  store i32 -1, ptr @sStoryForearmRes, align 4, !dbg !2351
  tail call void @Port_StoryDetachedClear() #12, !dbg !2352
  ret void, !dbg !2353
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !2354 {
    #dbg_value(i32 %0, !2356, !DIExpression(), !2362)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2363
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661324, !dbg !2365
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2366
    #dbg_value(ptr addrspace(271) %3, !2357, !DIExpression(), !2362)
    #dbg_value(i32 0, !2358, !DIExpression(), !2362)
  %5 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 1516) #12, !dbg !2367
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662836, !dbg !2368
  store i32 %0, ptr addrspace(271) %6, align 4, !dbg !2369
  %7 = icmp eq i32 %0, 0, !dbg !2370
  br i1 %7, label %86, label %8, !dbg !2372

8:                                                ; preds = %1
    #dbg_value(i32 0, !2361, !DIExpression(), !2362)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662780
    #dbg_value(i64 0, !2361, !DIExpression(), !2362)
  %10 = tail call ptr @Heap_Alloc(i32 noundef 851968, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !2373
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2377
  store ptr addrspace(271) %11, ptr addrspace(271) %9, align 4, !dbg !2378
  store i32 851968, ptr @sPortFixedModelRoom, align 4, !dbg !2379
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662784, !dbg !2380
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !2381
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662788, !dbg !2382
  store i32 -1, ptr addrspace(271) %13, align 4, !dbg !2383
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662792, !dbg !2384
  store ptr addrspace(271) %11, ptr addrspace(271) %14, align 4, !dbg !2385
  %15 = tail call ptr @memset(ptr noundef %10, i32 noundef 0, i32 noundef 851968) #12, !dbg !2386
    #dbg_value(i64 1, !2361, !DIExpression(), !2362)
  %16 = tail call ptr @Heap_Alloc(i32 noundef 851968, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !2387
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !2388
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662796, !dbg !2389
  store ptr addrspace(271) %17, ptr addrspace(271) %18, align 4, !dbg !2390
  store i32 851968, ptr getelementptr inbounds nuw (i8, ptr @sPortFixedModelRoom, i64 4), align 4, !dbg !2391
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662800, !dbg !2380
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !2392
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662804, !dbg !2382
  store i32 -1, ptr addrspace(271) %20, align 4, !dbg !2393
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662808, !dbg !2384
  store ptr addrspace(271) %17, ptr addrspace(271) %21, align 4, !dbg !2394
  %22 = tail call ptr @memset(ptr noundef %16, i32 noundef 0, i32 noundef 851968) #12, !dbg !2386
    #dbg_value(i64 2, !2361, !DIExpression(), !2362)
  %23 = tail call ptr @Heap_Alloc(i32 noundef 851968, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !2395
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !2396
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662812, !dbg !2389
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 4, !dbg !2397
  store i32 851968, ptr getelementptr inbounds nuw (i8, ptr @sPortFixedModelRoom, i64 8), align 4, !dbg !2398
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662816, !dbg !2380
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !2399
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662820, !dbg !2382
  store i32 -1, ptr addrspace(271) %27, align 4, !dbg !2400
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662824, !dbg !2384
  store ptr addrspace(271) %24, ptr addrspace(271) %28, align 4, !dbg !2401
  %29 = tail call ptr @memset(ptr noundef %23, i32 noundef 0, i32 noundef 851968) #12, !dbg !2386
    #dbg_value(i64 3, !2361, !DIExpression(), !2362)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662668
    #dbg_value(i32 0, !2361, !DIExpression(), !2362)
    #dbg_value(i32 0, !2358, !DIExpression(), !2362)
    #dbg_value(i32 0, !2361, !DIExpression(), !2362)
    #dbg_value(i32 0, !2358, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %30, !2359, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %9, !2360, !DIExpression(), !2362)
  %31 = tail call ptr @Heap_Alloc(i32 noundef 1443840, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !2402
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !2405
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662684, !dbg !2406
  store ptr addrspace(271) %32, ptr addrspace(271) %33, align 4, !dbg !2407
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662688, !dbg !2408
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !2409
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662692, !dbg !2410
  store i32 -1, ptr addrspace(271) %35, align 4, !dbg !2411
  %36 = tail call ptr @Heap_Alloc(i32 noundef 845824, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !2412
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !2413
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662700, !dbg !2414
  store ptr addrspace(271) %37, ptr addrspace(271) %38, align 4, !dbg !2415
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662704, !dbg !2416
  store i32 0, ptr addrspace(271) %39, align 4, !dbg !2417
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662708, !dbg !2418
  store i32 -1, ptr addrspace(271) %40, align 4, !dbg !2419
  %41 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !2420
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2421
  %43 = tail call ptr @memset(ptr noundef %42, i32 noundef 0, i32 noundef 1443840) #12, !dbg !2422
  %44 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !2423
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !2424
  %46 = tail call ptr @memset(ptr noundef %45, i32 noundef 0, i32 noundef 845824) #12, !dbg !2425
  %47 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2426
  %48 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2427
    #dbg_value(ptr %47, !2189, !DIExpression(), !2428)
    #dbg_value(ptr %48, !2192, !DIExpression(), !2428)
  %49 = load ptr addrspace(271), ptr %48, align 4, !dbg !2430
  store ptr addrspace(271) %49, ptr %47, align 4, !dbg !2431
  %50 = getelementptr inbounds nuw i8, ptr %48, i64 4, !dbg !2432
  %51 = load i32, ptr %50, align 4, !dbg !2433
  %52 = getelementptr inbounds nuw i8, ptr %47, i64 4, !dbg !2434
  store i32 %51, ptr %52, align 4, !dbg !2435
  %53 = getelementptr inbounds nuw i8, ptr %48, i64 8, !dbg !2436
  %54 = load i32, ptr %53, align 4, !dbg !2437
  %55 = getelementptr inbounds nuw i8, ptr %47, i64 8, !dbg !2438
  store i32 %54, ptr %55, align 4, !dbg !2439
    #dbg_value(i32 1, !2358, !DIExpression(), !2362)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662720, !dbg !2440
  store i32 0, ptr addrspace(271) %56, align 4, !dbg !2441
    #dbg_value(i32 1, !2361, !DIExpression(), !2362)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662724, !dbg !2442
    #dbg_value(ptr addrspace(271) %57, !2359, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %18, !2360, !DIExpression(), !2362)
  %58 = tail call ptr @Heap_Alloc(i32 noundef 1443840, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !2443
  %59 = addrspacecast ptr %58 to ptr addrspace(271), !dbg !2444
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662740, !dbg !2406
  store ptr addrspace(271) %59, ptr addrspace(271) %60, align 4, !dbg !2445
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662744, !dbg !2408
  store i32 0, ptr addrspace(271) %61, align 4, !dbg !2446
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662748, !dbg !2410
  store i32 -1, ptr addrspace(271) %62, align 4, !dbg !2447
  %63 = tail call ptr @Heap_Alloc(i32 noundef 845824, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !2448
  %64 = addrspacecast ptr %63 to ptr addrspace(271), !dbg !2449
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662756, !dbg !2414
  store ptr addrspace(271) %64, ptr addrspace(271) %65, align 4, !dbg !2450
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662760, !dbg !2416
  store i32 0, ptr addrspace(271) %66, align 4, !dbg !2451
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662764, !dbg !2418
  store i32 -1, ptr addrspace(271) %67, align 4, !dbg !2452
  %68 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !2420
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !2421
  %70 = tail call ptr @memset(ptr noundef %69, i32 noundef 0, i32 noundef 1443840) #12, !dbg !2422
  %71 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !2423
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2424
  %73 = tail call ptr @memset(ptr noundef %72, i32 noundef 0, i32 noundef 845824) #12, !dbg !2425
  %74 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !2426
  %75 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !2427
    #dbg_value(ptr %74, !2189, !DIExpression(), !2428)
    #dbg_value(ptr %75, !2192, !DIExpression(), !2428)
  %76 = load ptr addrspace(271), ptr %75, align 4, !dbg !2453
  store ptr addrspace(271) %76, ptr %74, align 4, !dbg !2454
  %77 = getelementptr inbounds nuw i8, ptr %75, i64 4, !dbg !2432
  %78 = load i32, ptr %77, align 4, !dbg !2455
  %79 = getelementptr inbounds nuw i8, ptr %74, i64 4, !dbg !2434
  store i32 %78, ptr %79, align 4, !dbg !2456
  %80 = getelementptr inbounds nuw i8, ptr %75, i64 8, !dbg !2436
  %81 = load i32, ptr %80, align 4, !dbg !2457
  %82 = getelementptr inbounds nuw i8, ptr %74, i64 8, !dbg !2438
  store i32 %81, ptr %82, align 4, !dbg !2458
    #dbg_value(i32 2, !2358, !DIExpression(), !2362)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662776, !dbg !2440
  store i32 1, ptr addrspace(271) %83, align 4, !dbg !2459
    #dbg_value(i32 2, !2361, !DIExpression(), !2362)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662812, !dbg !2460
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662828, !dbg !2461
  store ptr addrspace(271) %84, ptr addrspace(271) %85, align 4, !dbg !2462
  br label %86, !dbg !2463

86:                                               ; preds = %8, %1
  %87 = phi i32 [ 2, %8 ], [ 0, %1 ], !dbg !2464
    #dbg_value(i32 %87, !2358, !DIExpression(), !2362)
    #dbg_value(i32 0, !2361, !DIExpression(), !2362)
    #dbg_value(i32 0, !2361, !DIExpression(), !2362)
    #dbg_value(i32 %87, !2358, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %3, !2359, !DIExpression(), !2362)
  %88 = or disjoint i32 %87, 1, !dbg !2465
    #dbg_value(i32 %88, !2358, !DIExpression(), !2362)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661376, !dbg !2468
  store i32 %87, ptr addrspace(271) %89, align 4, !dbg !2469
    #dbg_value(i32 1, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661380, DW_OP_stack_value), !2362)
  %90 = add nuw nsw i32 %87, 2, !dbg !2470
    #dbg_value(i32 %90, !2358, !DIExpression(), !2362)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661432, !dbg !2468
  store i32 %88, ptr addrspace(271) %91, align 4, !dbg !2471
    #dbg_value(i32 2, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661436, DW_OP_stack_value), !2362)
  %92 = add nuw nsw i32 %87, 3, !dbg !2472
    #dbg_value(i32 %92, !2358, !DIExpression(), !2362)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661488, !dbg !2468
  store i32 %90, ptr addrspace(271) %93, align 4, !dbg !2473
    #dbg_value(i32 3, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661492, DW_OP_stack_value), !2362)
  %94 = or disjoint i32 %87, 4, !dbg !2474
    #dbg_value(i32 %94, !2358, !DIExpression(), !2362)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661544, !dbg !2468
  store i32 %92, ptr addrspace(271) %95, align 4, !dbg !2475
    #dbg_value(i32 4, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661548, DW_OP_stack_value), !2362)
  %96 = or disjoint i32 %87, 5, !dbg !2476
    #dbg_value(i32 %96, !2358, !DIExpression(), !2362)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661600, !dbg !2468
  store i32 %94, ptr addrspace(271) %97, align 4, !dbg !2477
    #dbg_value(i32 5, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661604, DW_OP_stack_value), !2362)
  %98 = add nuw nsw i32 %87, 6, !dbg !2478
    #dbg_value(i32 %98, !2358, !DIExpression(), !2362)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661656, !dbg !2468
  store i32 %96, ptr addrspace(271) %99, align 4, !dbg !2479
    #dbg_value(i32 6, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661660, DW_OP_stack_value), !2362)
  %100 = add nuw nsw i32 %87, 7, !dbg !2480
    #dbg_value(i32 %100, !2358, !DIExpression(), !2362)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661712, !dbg !2468
  store i32 %98, ptr addrspace(271) %101, align 4, !dbg !2481
    #dbg_value(i32 7, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661716, DW_OP_stack_value), !2362)
  %102 = or disjoint i32 %87, 8, !dbg !2482
    #dbg_value(i32 %102, !2358, !DIExpression(), !2362)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661768, !dbg !2468
  store i32 %100, ptr addrspace(271) %103, align 4, !dbg !2483
    #dbg_value(i32 8, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661772, DW_OP_stack_value), !2362)
  %104 = or disjoint i32 %87, 9, !dbg !2484
    #dbg_value(i32 %104, !2358, !DIExpression(), !2362)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661824, !dbg !2468
  store i32 %102, ptr addrspace(271) %105, align 4, !dbg !2485
    #dbg_value(i32 9, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661828, DW_OP_stack_value), !2362)
  %106 = add nuw nsw i32 %87, 10, !dbg !2486
    #dbg_value(i32 %106, !2358, !DIExpression(), !2362)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661880, !dbg !2468
  store i32 %104, ptr addrspace(271) %107, align 4, !dbg !2487
    #dbg_value(i32 10, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661884, DW_OP_stack_value), !2362)
  %108 = add nuw nsw i32 %87, 11, !dbg !2488
    #dbg_value(i32 %108, !2358, !DIExpression(), !2362)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661936, !dbg !2468
  store i32 %106, ptr addrspace(271) %109, align 4, !dbg !2489
    #dbg_value(i32 11, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661940, DW_OP_stack_value), !2362)
  %110 = or disjoint i32 %87, 12, !dbg !2490
    #dbg_value(i32 %110, !2358, !DIExpression(), !2362)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661992, !dbg !2468
  store i32 %108, ptr addrspace(271) %111, align 4, !dbg !2491
    #dbg_value(i32 12, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 661996, DW_OP_stack_value), !2362)
  %112 = or disjoint i32 %87, 13, !dbg !2492
    #dbg_value(i32 %112, !2358, !DIExpression(), !2362)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662048, !dbg !2468
  store i32 %110, ptr addrspace(271) %113, align 4, !dbg !2493
    #dbg_value(i32 13, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662052, DW_OP_stack_value), !2362)
  %114 = add nuw nsw i32 %87, 14, !dbg !2494
    #dbg_value(i32 %114, !2358, !DIExpression(), !2362)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662104, !dbg !2468
  store i32 %112, ptr addrspace(271) %115, align 4, !dbg !2495
    #dbg_value(i32 14, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662108, DW_OP_stack_value), !2362)
  %116 = add nuw nsw i32 %87, 15, !dbg !2496
    #dbg_value(i32 %116, !2358, !DIExpression(), !2362)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662160, !dbg !2468
  store i32 %114, ptr addrspace(271) %117, align 4, !dbg !2497
    #dbg_value(i32 15, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662164, DW_OP_stack_value), !2362)
  %118 = or disjoint i32 %87, 16, !dbg !2498
    #dbg_value(i32 %118, !2358, !DIExpression(), !2362)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662216, !dbg !2468
  store i32 %116, ptr addrspace(271) %119, align 4, !dbg !2499
    #dbg_value(i32 16, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662220, DW_OP_stack_value), !2362)
  %120 = or disjoint i32 %87, 17, !dbg !2500
    #dbg_value(i32 %120, !2358, !DIExpression(), !2362)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662272, !dbg !2468
  store i32 %118, ptr addrspace(271) %121, align 4, !dbg !2501
    #dbg_value(i32 17, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662276, DW_OP_stack_value), !2362)
  %122 = add nuw nsw i32 %87, 18, !dbg !2502
    #dbg_value(i32 %122, !2358, !DIExpression(), !2362)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662328, !dbg !2468
  store i32 %120, ptr addrspace(271) %123, align 4, !dbg !2503
    #dbg_value(i32 18, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662332, DW_OP_stack_value), !2362)
  %124 = add nuw nsw i32 %87, 19, !dbg !2504
    #dbg_value(i32 %124, !2358, !DIExpression(), !2362)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662384, !dbg !2468
  store i32 %122, ptr addrspace(271) %125, align 4, !dbg !2505
    #dbg_value(i32 19, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662388, DW_OP_stack_value), !2362)
  %126 = or disjoint i32 %87, 20, !dbg !2506
    #dbg_value(i32 %126, !2358, !DIExpression(), !2362)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662440, !dbg !2468
  store i32 %124, ptr addrspace(271) %127, align 4, !dbg !2507
    #dbg_value(i32 20, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662444, DW_OP_stack_value), !2362)
  %128 = or disjoint i32 %87, 21, !dbg !2508
    #dbg_value(i32 %128, !2358, !DIExpression(), !2362)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662496, !dbg !2468
  store i32 %126, ptr addrspace(271) %129, align 4, !dbg !2509
    #dbg_value(i32 21, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662500, DW_OP_stack_value), !2362)
  %130 = add nuw nsw i32 %87, 22, !dbg !2510
    #dbg_value(i32 %130, !2358, !DIExpression(), !2362)
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662552, !dbg !2468
  store i32 %128, ptr addrspace(271) %131, align 4, !dbg !2511
    #dbg_value(i32 22, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662556, DW_OP_stack_value), !2362)
  %132 = add nuw nsw i32 %87, 23, !dbg !2512
    #dbg_value(i32 %132, !2358, !DIExpression(), !2362)
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662608, !dbg !2468
  store i32 %130, ptr addrspace(271) %133, align 4, !dbg !2513
    #dbg_value(i32 23, !2361, !DIExpression(), !2362)
    #dbg_value(ptr addrspace(271) %2, !2359, !DIExpression(DW_OP_plus_uconst, 662612, DW_OP_stack_value), !2362)
    #dbg_value(i32 %87, !2358, !DIExpression(DW_OP_plus_uconst, 24, DW_OP_stack_value), !2362)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662664, !dbg !2468
  store i32 %132, ptr addrspace(271) %134, align 4, !dbg !2514
    #dbg_value(i32 24, !2361, !DIExpression(), !2362)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662832, !dbg !2515
  store i32 -1, ptr addrspace(271) %135, align 4, !dbg !2516
  ret void, !dbg !2517
}

; Function Attrs: noimplicitfloat
declare !dbg !2518 dso_local void @ObjShadow_InitPool() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_InitDraw() local_unnamed_addr #1 !dbg !2345 {
  tail call void @ObjOutline_Init() #12, !dbg !2519
  tail call void @ObjGlow_Init() #12, !dbg !2520
  tail call void @GfxAlphaKey_Init() #12, !dbg !2521
  ret void, !dbg !2522
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_Term() local_unnamed_addr #1 !dbg !2523 {
  tail call void @ObjOutline_Term() #12, !dbg !2524
  tail call void @ObjGlow_Term() #12, !dbg !2527
  tail call void @GfxAlphaKey_Term() #12, !dbg !2528
  tail call void @BtlRes_Term() #14, !dbg !2529
  tail call void @ObjShadow_TermPool() #12, !dbg !2530
    #dbg_value(i32 1, !2253, !DIExpression(), !2531)
    #dbg_value(i32 0, !2256, !DIExpression(), !2531)
  %1 = load i32, ptr @sPortObjExtras, align 4, !dbg !2533
  %2 = icmp sgt i32 %1, 0, !dbg !2534
  br i1 %2, label %3, label %18, !dbg !2535

3:                                                ; preds = %0, %13
  %4 = phi i64 [ %14, %13 ], [ 0, %0 ]
    #dbg_value(i64 %4, !2256, !DIExpression(), !2531)
  %5 = getelementptr inbounds nuw ptr addrspace(271), ptr @sPortObjExtra, i64 %4, !dbg !2536
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2536
  %7 = ptrtoint ptr addrspace(271) %6 to i32, !dbg !2537
  %8 = tail call i32 @Port_GameBigFree(i32 noundef %7) #12, !dbg !2538
  %9 = icmp eq i32 %8, 0, !dbg !2539
  br i1 %9, label %10, label %13, !dbg !2540

10:                                               ; preds = %3
  %11 = load ptr addrspace(271), ptr %5, align 4, !dbg !2541
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2541
  tail call void @Heap_Free(ptr noundef %12) #12, !dbg !2543
  br label %13, !dbg !2544

13:                                               ; preds = %10, %3
  store ptr addrspace(271) null, ptr %5, align 4, !dbg !2545
  %14 = add nuw nsw i64 %4, 1, !dbg !2546
    #dbg_value(i64 %14, !2256, !DIExpression(), !2531)
  %15 = load i32, ptr @sPortObjExtras, align 4, !dbg !2533
  %16 = sext i32 %15 to i64, !dbg !2547
  %17 = icmp slt i64 %14, %16, !dbg !2547
  br i1 %17, label %3, label %18, !dbg !2548, !llvm.loop !2549

18:                                               ; preds = %13, %0
  store i32 0, ptr @sPortObjExtras, align 4, !dbg !2552
  %19 = tail call ptr @memset(ptr noundef nonnull @sPortCharaWork, i32 noundef 0, i32 noundef 128) #12, !dbg !2553
  %20 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2554
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !2554
  tail call void @Heap_Free(ptr noundef %21) #12, !dbg !2555
  store ptr addrspace(271) null, ptr @gBtlObjWork, align 4, !dbg !2556
  ret void, !dbg !2557
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_TermDraw() local_unnamed_addr #1 !dbg !2525 {
  tail call void @ObjOutline_Term() #12, !dbg !2558
  tail call void @ObjGlow_Term() #12, !dbg !2559
  tail call void @GfxAlphaKey_Term() #12, !dbg !2560
  ret void, !dbg !2561
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_Term() local_unnamed_addr #1 !dbg !2562 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !2567
    #dbg_value(ptr addrspace(271) %1, !2564, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !2569)
  tail call void @Port_ResCommitAll() #14, !dbg !2570
    #dbg_value(i32 0, !2566, !DIExpression(), !2569)
    #dbg_value(i32 0, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 0) #14, !dbg !2572
    #dbg_value(i32 1, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 1) #14, !dbg !2572
    #dbg_value(i32 2, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 2) #14, !dbg !2572
    #dbg_value(i32 3, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 3) #14, !dbg !2572
    #dbg_value(i32 4, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 4) #14, !dbg !2572
    #dbg_value(i32 5, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 5) #14, !dbg !2572
    #dbg_value(i32 6, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 6) #14, !dbg !2572
    #dbg_value(i32 7, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 7) #14, !dbg !2572
    #dbg_value(i32 8, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 8) #14, !dbg !2572
    #dbg_value(i32 9, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 9) #14, !dbg !2572
    #dbg_value(i32 10, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 10) #14, !dbg !2572
    #dbg_value(i32 11, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 11) #14, !dbg !2572
    #dbg_value(i32 12, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 12) #14, !dbg !2572
    #dbg_value(i32 13, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 13) #14, !dbg !2572
    #dbg_value(i32 14, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 14) #14, !dbg !2572
    #dbg_value(i32 15, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 15) #14, !dbg !2572
    #dbg_value(i32 16, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 16) #14, !dbg !2572
    #dbg_value(i32 17, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 17) #14, !dbg !2572
    #dbg_value(i32 18, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 18) #14, !dbg !2572
    #dbg_value(i32 19, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 19) #14, !dbg !2572
    #dbg_value(i32 20, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 20) #14, !dbg !2572
    #dbg_value(i32 21, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 21) #14, !dbg !2572
    #dbg_value(i32 22, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 22) #14, !dbg !2572
    #dbg_value(i32 23, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 23) #14, !dbg !2572
    #dbg_value(i32 24, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 24) #14, !dbg !2572
    #dbg_value(i32 25, !2566, !DIExpression(), !2569)
  tail call void @Port_ResReleaseOld(i32 noundef 25) #14, !dbg !2572
    #dbg_value(i32 26, !2566, !DIExpression(), !2569)
    #dbg_value(i32 0, !2566, !DIExpression(), !2569)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661376, !dbg !2575
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %3) #14, !dbg !2578
    #dbg_value(i32 1, !2566, !DIExpression(), !2569)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661432, !dbg !2575
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %5) #14, !dbg !2578
    #dbg_value(i32 2, !2566, !DIExpression(), !2569)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661488, !dbg !2575
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %7) #14, !dbg !2578
    #dbg_value(i32 3, !2566, !DIExpression(), !2569)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661544, !dbg !2575
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %9) #14, !dbg !2578
    #dbg_value(i32 4, !2566, !DIExpression(), !2569)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661600, !dbg !2575
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %11) #14, !dbg !2578
    #dbg_value(i32 5, !2566, !DIExpression(), !2569)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661656, !dbg !2575
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %13) #14, !dbg !2578
    #dbg_value(i32 6, !2566, !DIExpression(), !2569)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661712, !dbg !2575
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %15) #14, !dbg !2578
    #dbg_value(i32 7, !2566, !DIExpression(), !2569)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661768, !dbg !2575
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %17) #14, !dbg !2578
    #dbg_value(i32 8, !2566, !DIExpression(), !2569)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661824, !dbg !2575
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %19) #14, !dbg !2578
    #dbg_value(i32 9, !2566, !DIExpression(), !2569)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661880, !dbg !2575
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %21) #14, !dbg !2578
    #dbg_value(i32 10, !2566, !DIExpression(), !2569)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661936, !dbg !2575
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %23) #14, !dbg !2578
    #dbg_value(i32 11, !2566, !DIExpression(), !2569)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661992, !dbg !2575
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %25) #14, !dbg !2578
    #dbg_value(i32 12, !2566, !DIExpression(), !2569)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662048, !dbg !2575
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %27) #14, !dbg !2578
    #dbg_value(i32 13, !2566, !DIExpression(), !2569)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662104, !dbg !2575
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %29) #14, !dbg !2578
    #dbg_value(i32 14, !2566, !DIExpression(), !2569)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662160, !dbg !2575
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %31) #14, !dbg !2578
    #dbg_value(i32 15, !2566, !DIExpression(), !2569)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662216, !dbg !2575
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %33) #14, !dbg !2578
    #dbg_value(i32 16, !2566, !DIExpression(), !2569)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662272, !dbg !2575
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %35) #14, !dbg !2578
    #dbg_value(i32 17, !2566, !DIExpression(), !2569)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662328, !dbg !2575
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %37) #14, !dbg !2578
    #dbg_value(i32 18, !2566, !DIExpression(), !2569)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662384, !dbg !2575
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %39) #14, !dbg !2578
    #dbg_value(i32 19, !2566, !DIExpression(), !2569)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662440, !dbg !2575
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %41) #14, !dbg !2578
    #dbg_value(i32 20, !2566, !DIExpression(), !2569)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662496, !dbg !2575
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %43) #14, !dbg !2578
    #dbg_value(i32 21, !2566, !DIExpression(), !2569)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662552, !dbg !2575
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %45) #14, !dbg !2578
    #dbg_value(i32 22, !2566, !DIExpression(), !2569)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662608, !dbg !2575
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %47) #14, !dbg !2578
    #dbg_value(i32 23, !2566, !DIExpression(), !2569)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662664, !dbg !2575
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !2575
  tail call void @BtlRes_Free(i32 noundef %49) #14, !dbg !2578
    #dbg_value(i32 24, !2566, !DIExpression(), !2569)
    #dbg_value(ptr addrspace(271) %1, !2565, !DIExpression(DW_OP_plus_uconst, 662668, DW_OP_stack_value), !2569)
    #dbg_value(i32 0, !2566, !DIExpression(), !2569)
    #dbg_value(i32 0, !2566, !DIExpression(), !2569)
    #dbg_value(ptr addrspace(271) %1, !2565, !DIExpression(DW_OP_plus_uconst, 662668, DW_OP_stack_value), !2569)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662684, !dbg !2579
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2583
  %52 = icmp eq ptr addrspace(271) %51, null, !dbg !2584
  br i1 %52, label %55, label %53, !dbg !2585

53:                                               ; preds = %0
  %54 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !2586
  tail call void @Heap_Free(ptr noundef %54) #12, !dbg !2588
  br label %55, !dbg !2589

55:                                               ; preds = %53, %0
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662700, !dbg !2590
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !2592
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !2593
  br i1 %58, label %61, label %59, !dbg !2594

59:                                               ; preds = %55
  %60 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !2595
  tail call void @Heap_Free(ptr noundef %60) #12, !dbg !2597
  br label %61, !dbg !2598

61:                                               ; preds = %59, %55
    #dbg_value(ptr addrspace(271) %1, !2565, !DIExpression(DW_OP_plus_uconst, 662724, DW_OP_stack_value), !2569)
    #dbg_value(i32 1, !2566, !DIExpression(), !2569)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662740, !dbg !2579
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !2583
  %64 = icmp eq ptr addrspace(271) %63, null, !dbg !2599
  br i1 %64, label %67, label %65, !dbg !2600

65:                                               ; preds = %61
  %66 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !2586
  tail call void @Heap_Free(ptr noundef %66) #12, !dbg !2588
  br label %67, !dbg !2589

67:                                               ; preds = %65, %61
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662756, !dbg !2590
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !2592
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !2601
  br i1 %70, label %73, label %71, !dbg !2602

71:                                               ; preds = %67
  %72 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !2595
  tail call void @Heap_Free(ptr noundef %72) #12, !dbg !2597
  br label %73, !dbg !2598

73:                                               ; preds = %71, %67
    #dbg_value(ptr addrspace(271) %1, !2565, !DIExpression(DW_OP_plus_uconst, 662780, DW_OP_stack_value), !2569)
    #dbg_value(i32 2, !2566, !DIExpression(), !2569)
    #dbg_value(i32 0, !2566, !DIExpression(), !2569)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662792, !dbg !2603
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !2603
  %76 = icmp eq ptr addrspace(271) %75, null, !dbg !2607
  br i1 %76, label %79, label %77, !dbg !2608

77:                                               ; preds = %73
  %78 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !2609
  tail call void @Heap_Free(ptr noundef %78) #12, !dbg !2611
  br label %79, !dbg !2612

79:                                               ; preds = %73, %77
    #dbg_value(i32 1, !2566, !DIExpression(), !2569)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662808, !dbg !2603
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !2603
  %82 = icmp eq ptr addrspace(271) %81, null, !dbg !2613
  br i1 %82, label %85, label %83, !dbg !2614

83:                                               ; preds = %79
  %84 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !2609
  tail call void @Heap_Free(ptr noundef %84) #12, !dbg !2611
  br label %85, !dbg !2612

85:                                               ; preds = %83, %79
    #dbg_value(i32 2, !2566, !DIExpression(), !2569)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662824, !dbg !2603
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !2603
  %88 = icmp eq ptr addrspace(271) %87, null, !dbg !2615
  br i1 %88, label %91, label %89, !dbg !2616

89:                                               ; preds = %85
  %90 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !2609
  tail call void @Heap_Free(ptr noundef %90) #12, !dbg !2611
  br label %91, !dbg !2612

91:                                               ; preds = %89, %85
    #dbg_value(i32 3, !2566, !DIExpression(), !2569)
  ret void, !dbg !2617
}

; Function Attrs: noimplicitfloat
declare !dbg !2618 dso_local void @ObjShadow_TermPool() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2619 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_UpdateBounds(ptr noundef %0, ptr noundef %1) local_unnamed_addr #1 !dbg !237 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2620
    #dbg_assign(i1 poison, !246, !DIExpression(), !2620, ptr %3, !DIExpression(), !2621)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2622
    #dbg_assign(i1 poison, !247, !DIExpression(), !2622, ptr %4, !DIExpression(), !2621)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !2623
    #dbg_assign(i1 poison, !248, !DIExpression(), !2623, ptr %5, !DIExpression(), !2621)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !2624
    #dbg_assign(i1 poison, !257, !DIExpression(), !2624, ptr %6, !DIExpression(), !2621)
  %7 = alloca [8 x %struct.Vec4], align 16, !DIAssignID !2625
    #dbg_assign(i1 poison, !262, !DIExpression(), !2625, ptr %7, !DIExpression(), !2621)
  %8 = alloca [8 x %struct.Vec4], align 16, !DIAssignID !2626
    #dbg_assign(i1 poison, !264, !DIExpression(), !2626, ptr %8, !DIExpression(), !2621)
    #dbg_value(ptr %0, !244, !DIExpression(), !2621)
    #dbg_value(ptr %1, !245, !DIExpression(), !2621)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !2627
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2628
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2629
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !2630
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !2631
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !2632
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2633
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !2634
    #dbg_value(ptr addrspace(271) %10, !265, !DIExpression(), !2621)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 180, !dbg !2635
  tail call void @StgAabb_SetEmpty(ptr noundef nonnull %11) #12, !dbg !2636
  %12 = addrspacecast ptr %0 to ptr addrspace(271)
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 48
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %16 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 32
  %18 = getelementptr inbounds nuw i8, ptr %7, i64 48
  %19 = getelementptr inbounds nuw i8, ptr %7, i64 64
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 80
  %21 = getelementptr inbounds nuw i8, ptr %7, i64 96
  %22 = getelementptr inbounds nuw i8, ptr %7, i64 112
  %23 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %24 = getelementptr inbounds nuw i8, ptr %8, i64 32
  %25 = getelementptr inbounds nuw i8, ptr %8, i64 48
  %26 = getelementptr inbounds nuw i8, ptr %8, i64 64
  %27 = getelementptr inbounds nuw i8, ptr %8, i64 80
  %28 = getelementptr inbounds nuw i8, ptr %8, i64 96
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 112
  br label %30, !dbg !2637

30:                                               ; preds = %166, %2
  %31 = phi ptr addrspace(271) [ %10, %2 ], [ %168, %166 ], !dbg !2621
    #dbg_value(ptr addrspace(271) %31, !265, !DIExpression(), !2621)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !2638
  %33 = load i16, ptr addrspace(271) %32, align 4, !dbg !2638
  %34 = icmp eq i16 %33, 0, !dbg !2639
  br i1 %34, label %161, label %35, !dbg !2640

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 10, !dbg !2641
  %37 = load i16, ptr addrspace(271) %36, align 2, !dbg !2641
  %38 = zext i16 %37 to i32, !dbg !2642
  %39 = call ptr @BtlObj_GetNode(ptr noundef %0, i32 noundef %38) #12, !dbg !2643
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !2644
    #dbg_value(ptr addrspace(271) %40, !266, !DIExpression(), !2621)
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !2645
  br i1 %41, label %161, label %42, !dbg !2646

42:                                               ; preds = %35
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !2647
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !2647
  %45 = call i32 @BtlObj_IsNodeShown(ptr noundef %0, i32 noundef %44) #12, !dbg !2648
  %46 = icmp eq i32 %45, 1, !dbg !2649
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 12, !dbg !2650
  br i1 %46, label %48, label %160, !dbg !2651

48:                                               ; preds = %42
  store i8 1, ptr addrspace(271) %47, align 4, !dbg !2652
  %49 = load i32, ptr @BtlObj_UpdateBounds.dump, align 4, !dbg !2653
  %50 = icmp slt i32 %49, 0, !dbg !2655
  br i1 %50, label %51, label %55, !dbg !2656

51:                                               ; preds = %48
  %52 = call ptr @getenv(ptr noundef nonnull @.str) #12, !dbg !2657
  %53 = icmp ne ptr %52, null, !dbg !2658
  %54 = zext i1 %53 to i32, !dbg !2659
  store i32 %54, ptr @BtlObj_UpdateBounds.dump, align 4, !dbg !2660
  br label %55, !dbg !2661

55:                                               ; preds = %51, %48
  %56 = phi i32 [ %54, %51 ], [ %49, %48 ], !dbg !2662
  %57 = icmp eq i32 %56, 0, !dbg !2664
  br i1 %57, label %111, label %58, !dbg !2665

58:                                               ; preds = %55
  %59 = load i32, ptr @BtlObj_UpdateBounds.seenN, align 4
    #dbg_value(i32 0, !276, !DIExpression(), !2666)
  %60 = icmp sgt i32 %59, 0, !dbg !2667
  br i1 %60, label %61, label %73, !dbg !2670

61:                                               ; preds = %58
  %62 = zext nneg i32 %59 to i64, !dbg !2671
  br label %63, !dbg !2672

63:                                               ; preds = %61, %68
  %64 = phi i64 [ 0, %61 ], [ %69, %68 ]
    #dbg_value(i64 %64, !276, !DIExpression(), !2666)
  %65 = getelementptr inbounds nuw ptr addrspace(271), ptr @BtlObj_UpdateBounds.seen, i64 %64, !dbg !2673
  %66 = load ptr addrspace(271), ptr %65, align 4, !dbg !2673
  %67 = icmp eq ptr addrspace(271) %66, %12, !dbg !2674
  br i1 %67, label %71, label %68, !dbg !2675

68:                                               ; preds = %63
  %69 = add nuw nsw i64 %64, 1, !dbg !2676
    #dbg_value(i64 %69, !276, !DIExpression(), !2666)
  %70 = icmp eq i64 %69, %62, !dbg !2671
  br i1 %70, label %73, label %63, !dbg !2677, !llvm.loop !2678

71:                                               ; preds = %63
  %72 = trunc nuw nsw i64 %64 to i32
  br label %73, !dbg !2680

73:                                               ; preds = %68, %71, %58
  %74 = phi i32 [ 0, %58 ], [ %72, %71 ], [ %59, %68 ], !dbg !2682
  %75 = icmp eq i32 %74, %59, !dbg !2680
  %76 = icmp slt i32 %59, 32
  %77 = and i1 %75, %76, !dbg !2683
  br i1 %77, label %78, label %83, !dbg !2683

78:                                               ; preds = %73
  %79 = sext i32 %59 to i64, !dbg !2684
  %80 = getelementptr inbounds ptr addrspace(271), ptr @BtlObj_UpdateBounds.seen, i64 %79, !dbg !2684
  store ptr addrspace(271) %12, ptr %80, align 4, !dbg !2686
  %81 = add nsw i32 %59, 1, !dbg !2687
  store i32 %81, ptr @BtlObj_UpdateBounds.seenN, align 4, !dbg !2688
  %82 = getelementptr inbounds i32, ptr @BtlObj_UpdateBounds.seenFrames, i64 %79, !dbg !2689
  store i32 0, ptr %82, align 4, !dbg !2690
  br label %83, !dbg !2691

83:                                               ; preds = %78, %73
  %84 = icmp samesign ult i32 %74, 32, !dbg !2692
  br i1 %84, label %85, label %111, !dbg !2694

85:                                               ; preds = %83
  %86 = zext nneg i32 %74 to i64, !dbg !2695
  %87 = getelementptr inbounds nuw i32, ptr @BtlObj_UpdateBounds.seenFrames, i64 %86, !dbg !2695
  %88 = load i32, ptr %87, align 4, !dbg !2696
  %89 = add nsw i32 %88, 1, !dbg !2697
  store i32 %89, ptr %87, align 4, !dbg !2698
  %90 = add i32 %88, -29999, !dbg !2699
  %91 = icmp ult i32 %90, 160, !dbg !2699
  br i1 %91, label %92, label %111, !dbg !2699

92:                                               ; preds = %85
  %93 = load i32, ptr addrspace(271) %43, align 4, !dbg !2700
  %94 = load i16, ptr addrspace(271) %36, align 2, !dbg !2702
  %95 = zext i16 %94 to i32, !dbg !2703
  %96 = shl nuw i32 %95, 16, !dbg !2704
  %97 = or i32 %96, %93, !dbg !2705
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 64, !dbg !2706
  %99 = load float, ptr addrspace(271) %98, align 4, !dbg !2706
  %100 = fmul float %99, 1.000000e+02, !dbg !2707
  %101 = fptosi float %100 to i32, !dbg !2708
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 72, !dbg !2709
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !2709
  %104 = fmul float %103, 1.000000e+02, !dbg !2710
  %105 = fptosi float %104 to i32, !dbg !2711
  call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %74, i32 noundef %97, i32 noundef %101, i32 noundef %105) #12, !dbg !2712
  %106 = load i32, ptr addrspace(271) %43, align 4, !dbg !2713
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 68, !dbg !2714
  %108 = load float, ptr addrspace(271) %107, align 4, !dbg !2714
  %109 = fmul float %108, 1.000000e+02, !dbg !2715
  %110 = fptosi float %109 to i32, !dbg !2716
  call void @Port_Dbg3(ptr noundef nonnull @.str.2, i32 noundef %74, i32 noundef %106, i32 noundef %110, i32 noundef 0) #12, !dbg !2717
  br label %111, !dbg !2718

111:                                              ; preds = %83, %85, %92, %55
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 64, !dbg !2719
  %113 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !2720
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 16, !dbg !2721
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !2722
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef %113, ptr noundef %115) #12, !dbg !2723
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16, !dbg !2724
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !2725
  call void @Mtx_MulVec4(ptr noundef nonnull %4, ptr noundef %117, ptr noundef nonnull %3) #12, !dbg !2726
  call void @Mtx_Copy(ptr noundef nonnull %5, ptr noundef %117) #12, !dbg !2727
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %4) #12, !dbg !2728
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 80, !dbg !2729
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !2730
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 84, !dbg !2731
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !2731
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 88, !dbg !2732
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !2732
  call void @Vec4_Set(ptr noundef nonnull %6, float noundef %119, float noundef %121, float noundef %123, float noundef 0.000000e+00) #12, !dbg !2733
  %124 = load float, ptr %6, align 4, !dbg !2734
  %125 = load float, ptr %14, align 4, !dbg !2735
  %126 = load float, ptr %15, align 4, !dbg !2736
  call void @Vec4_Set(ptr noundef nonnull %7, float noundef %124, float noundef %125, float noundef %126, float noundef 1.000000e+00) #12, !dbg !2737
  %127 = load float, ptr %6, align 4, !dbg !2738
  %128 = fneg float %127, !dbg !2739
  %129 = load float, ptr %14, align 4, !dbg !2740
  %130 = load float, ptr %15, align 4, !dbg !2741
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %128, float noundef %129, float noundef %130, float noundef 1.000000e+00) #12, !dbg !2742
  %131 = load float, ptr %6, align 4, !dbg !2743
  %132 = load float, ptr %14, align 4, !dbg !2744
  %133 = fneg float %132, !dbg !2745
  %134 = load float, ptr %15, align 4, !dbg !2746
  call void @Vec4_Set(ptr noundef nonnull %17, float noundef %131, float noundef %133, float noundef %134, float noundef 1.000000e+00) #12, !dbg !2747
  %135 = load float, ptr %6, align 4, !dbg !2748
  %136 = fneg float %135, !dbg !2749
  %137 = load float, ptr %14, align 4, !dbg !2750
  %138 = fneg float %137, !dbg !2751
  %139 = load float, ptr %15, align 4, !dbg !2752
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef %136, float noundef %138, float noundef %139, float noundef 1.000000e+00) #12, !dbg !2753
  %140 = load float, ptr %6, align 4, !dbg !2754
  %141 = load float, ptr %14, align 4, !dbg !2755
  %142 = load float, ptr %15, align 4, !dbg !2756
  %143 = fneg float %142, !dbg !2757
  call void @Vec4_Set(ptr noundef nonnull %19, float noundef %140, float noundef %141, float noundef %143, float noundef 1.000000e+00) #12, !dbg !2758
  %144 = load float, ptr %6, align 4, !dbg !2759
  %145 = fneg float %144, !dbg !2760
  %146 = load float, ptr %14, align 4, !dbg !2761
  %147 = load float, ptr %15, align 4, !dbg !2762
  %148 = fneg float %147, !dbg !2763
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %145, float noundef %146, float noundef %148, float noundef 1.000000e+00) #12, !dbg !2764
  %149 = load float, ptr %6, align 4, !dbg !2765
  %150 = load float, ptr %14, align 4, !dbg !2766
  %151 = fneg float %150, !dbg !2767
  %152 = load float, ptr %15, align 4, !dbg !2768
  %153 = fneg float %152, !dbg !2769
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef %149, float noundef %151, float noundef %153, float noundef 1.000000e+00) #12, !dbg !2770
  %154 = load float, ptr %6, align 4, !dbg !2771
  %155 = fneg float %154, !dbg !2772
  %156 = load float, ptr %14, align 4, !dbg !2773
  %157 = fneg float %156, !dbg !2774
  %158 = load float, ptr %15, align 4, !dbg !2775
  %159 = fneg float %158, !dbg !2776
  call void @Vec4_Set(ptr noundef nonnull %22, float noundef %155, float noundef %157, float noundef %159, float noundef 1.000000e+00) #12, !dbg !2777
  call void @Mtx_MulVec4(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef nonnull %7) #12, !dbg !2778
  call void @Mtx_MulVec4(ptr noundef nonnull %23, ptr noundef nonnull %5, ptr noundef nonnull %16) #12, !dbg !2779
  call void @Mtx_MulVec4(ptr noundef nonnull %24, ptr noundef nonnull %5, ptr noundef nonnull %17) #12, !dbg !2780
  call void @Mtx_MulVec4(ptr noundef nonnull %25, ptr noundef nonnull %5, ptr noundef nonnull %18) #12, !dbg !2781
  call void @Mtx_MulVec4(ptr noundef nonnull %26, ptr noundef nonnull %5, ptr noundef nonnull %19) #12, !dbg !2782
  call void @Mtx_MulVec4(ptr noundef nonnull %27, ptr noundef nonnull %5, ptr noundef nonnull %20) #12, !dbg !2783
  call void @Mtx_MulVec4(ptr noundef nonnull %28, ptr noundef nonnull %5, ptr noundef nonnull %21) #12, !dbg !2784
  call void @Mtx_MulVec4(ptr noundef nonnull %29, ptr noundef nonnull %5, ptr noundef nonnull %22) #12, !dbg !2785
  call void @ColBox_AddPoint(ptr noundef nonnull %11, ptr noundef nonnull %8) #12, !dbg !2786
  call void @ColBox_AddPoint(ptr noundef nonnull %11, ptr noundef nonnull %23) #12, !dbg !2787
  call void @ColBox_AddPoint(ptr noundef nonnull %11, ptr noundef nonnull %24) #12, !dbg !2788
  call void @ColBox_AddPoint(ptr noundef nonnull %11, ptr noundef nonnull %25) #12, !dbg !2789
  call void @ColBox_AddPoint(ptr noundef nonnull %11, ptr noundef nonnull %26) #12, !dbg !2790
  call void @ColBox_AddPoint(ptr noundef nonnull %11, ptr noundef nonnull %27) #12, !dbg !2791
  call void @ColBox_AddPoint(ptr noundef nonnull %11, ptr noundef nonnull %28) #12, !dbg !2792
  call void @ColBox_AddPoint(ptr noundef nonnull %11, ptr noundef nonnull %29) #12, !dbg !2793
  br label %161, !dbg !2794

160:                                              ; preds = %42
  store i8 0, ptr addrspace(271) %47, align 4, !dbg !2795
  br label %161, !dbg !2798

161:                                              ; preds = %35, %111, %160, %30
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 6, !dbg !2799
  %163 = load i16, ptr addrspace(271) %162, align 2, !dbg !2799
  %164 = icmp eq i16 %163, 0, !dbg !2801
  br i1 %164, label %166, label %165, !dbg !2802

165:                                              ; preds = %161
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !2803
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !2803
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !2803
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2803
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2803
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !2803
  ret void, !dbg !2804

166:                                              ; preds = %161
  %167 = load i32, ptr addrspace(271) %31, align 4, !dbg !2805
  %168 = getelementptr inbounds i8, ptr addrspace(271) %31, i32 %167, !dbg !2806
    #dbg_value(ptr addrspace(271) %168, !265, !DIExpression(), !2621)
  br label %30, !dbg !2637, !llvm.loop !2807
}

; Function Attrs: noimplicitfloat
declare !dbg !2809 dso_local void @StgAabb_SetEmpty(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2813 dso_local ptr @BtlObj_GetNode(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2817 dso_local i32 @BtlObj_IsNodeShown(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2820 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2826 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2829 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2830 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2834 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2837 dso_local void @ColBox_AddPoint(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_CalcViewDist(ptr noundef %0, ptr noundef captures(none) initializes((68, 72)) %1) local_unnamed_addr #1 !dbg !2840 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2853
    #dbg_assign(i1 poison, !2847, !DIExpression(), !2853, ptr %3, !DIExpression(), !2854)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2855
    #dbg_assign(i1 poison, !2848, !DIExpression(), !2855, ptr %4, !DIExpression(), !2854)
  %5 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2856
    #dbg_assign(i1 poison, !2849, !DIExpression(), !2856, ptr %5, !DIExpression(), !2854)
    #dbg_value(ptr %0, !2845, !DIExpression(), !2854)
    #dbg_value(ptr %1, !2846, !DIExpression(), !2854)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !2857
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2858
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2859
  %6 = load float, ptr @gBtlObjFarDist, align 4, !dbg !2860
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !2861
  store float %6, ptr %7, align 4, !dbg !2862
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !2863
  call void @ColBox_GetCenter(ptr noundef nonnull %8, ptr noundef nonnull %3) #12, !dbg !2864
  call void @ColBox_GetHalf(ptr noundef nonnull %8, ptr noundef nonnull %4) #12, !dbg !2865
  %9 = load float, ptr %4, align 4, !dbg !2866
  %10 = load float, ptr %3, align 4, !dbg !2867
  %11 = fadd float %9, %10, !dbg !2868
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2869
  %13 = load float, ptr %12, align 4, !dbg !2869
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2870
  %15 = load float, ptr %14, align 4, !dbg !2870
  %16 = fadd float %13, %15, !dbg !2871
  call void @Vec4_Set(ptr noundef nonnull %5, float noundef %11, float noundef 0.000000e+00, float noundef %16, float noundef 1.000000e+00) #12, !dbg !2872
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2873
  %18 = load float, ptr %4, align 4, !dbg !2874
  %19 = load float, ptr %3, align 4, !dbg !2875
  %20 = fadd float %18, %19, !dbg !2876
  %21 = load float, ptr %14, align 4, !dbg !2877
  %22 = load float, ptr %12, align 4, !dbg !2878
  %23 = fsub float %21, %22, !dbg !2879
  call void @Vec4_Set(ptr noundef nonnull %17, float noundef %20, float noundef 0.000000e+00, float noundef %23, float noundef 1.000000e+00) #12, !dbg !2880
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !2881
  %25 = load float, ptr %3, align 4, !dbg !2882
  %26 = load float, ptr %4, align 4, !dbg !2883
  %27 = fsub float %25, %26, !dbg !2884
  %28 = load float, ptr %12, align 4, !dbg !2885
  %29 = load float, ptr %14, align 4, !dbg !2886
  %30 = fadd float %28, %29, !dbg !2887
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %27, float noundef 0.000000e+00, float noundef %30, float noundef 1.000000e+00) #12, !dbg !2888
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !2889
  %32 = load float, ptr %3, align 4, !dbg !2890
  %33 = load float, ptr %4, align 4, !dbg !2891
  %34 = fsub float %32, %33, !dbg !2892
  %35 = load float, ptr %14, align 4, !dbg !2893
  %36 = load float, ptr %12, align 4, !dbg !2894
  %37 = fsub float %35, %36, !dbg !2895
  call void @Vec4_Set(ptr noundef nonnull %31, float noundef %34, float noundef 0.000000e+00, float noundef %37, float noundef 1.000000e+00) #12, !dbg !2896
    #dbg_value(i32 0, !2851, !DIExpression(), !2854)
    #dbg_value(i32 0, !2851, !DIExpression(), !2854)
  %38 = call float @View_GetDistXZ(ptr noundef nonnull %31) #12, !dbg !2897
    #dbg_value(float %38, !2852, !DIExpression(), !2854)
  %39 = load float, ptr %7, align 4, !dbg !2900
  %40 = fcmp olt float %38, %39, !dbg !2902
  br i1 %40, label %41, label %42, !dbg !2903

41:                                               ; preds = %2
  store float %38, ptr %7, align 4, !dbg !2904
  br label %42, !dbg !2906

42:                                               ; preds = %2, %41
    #dbg_value(i32 1, !2851, !DIExpression(), !2854)
  %43 = call float @View_GetDistXZ(ptr noundef nonnull %31) #12, !dbg !2907
    #dbg_value(float %43, !2852, !DIExpression(), !2854)
  %44 = load float, ptr %7, align 4, !dbg !2900
  %45 = fcmp olt float %43, %44, !dbg !2908
  br i1 %45, label %46, label %47, !dbg !2909

46:                                               ; preds = %42
  store float %43, ptr %7, align 4, !dbg !2910
  br label %47, !dbg !2906

47:                                               ; preds = %46, %42
    #dbg_value(i32 2, !2851, !DIExpression(), !2854)
  %48 = call float @View_GetDistXZ(ptr noundef nonnull %31) #12, !dbg !2911
    #dbg_value(float %48, !2852, !DIExpression(), !2854)
  %49 = load float, ptr %7, align 4, !dbg !2900
  %50 = fcmp olt float %48, %49, !dbg !2912
  br i1 %50, label %51, label %52, !dbg !2913

51:                                               ; preds = %47
  store float %48, ptr %7, align 4, !dbg !2914
  br label %52, !dbg !2906

52:                                               ; preds = %51, %47
    #dbg_value(i32 3, !2851, !DIExpression(), !2854)
  %53 = call float @View_GetDistXZ(ptr noundef nonnull %31) #12, !dbg !2915
    #dbg_value(float %53, !2852, !DIExpression(), !2854)
  %54 = load float, ptr %7, align 4, !dbg !2900
  %55 = fcmp olt float %53, %54, !dbg !2916
  br i1 %55, label %56, label %57, !dbg !2917

56:                                               ; preds = %52
  store float %53, ptr %7, align 4, !dbg !2918
  br label %57, !dbg !2906

57:                                               ; preds = %56, %52
  %58 = phi float [ %53, %56 ], [ %54, %52 ], !dbg !2919
    #dbg_value(i32 4, !2851, !DIExpression(), !2854)
  %59 = fcmp ogt float %58, 0.000000e+00, !dbg !2921
  br i1 %59, label %60, label %62, !dbg !2922

60:                                               ; preds = %57
  %61 = call float @Port_sqrtf(float noundef %58) #12, !dbg !2923
  store float %61, ptr %7, align 4, !dbg !2925
  br label %62, !dbg !2926

62:                                               ; preds = %60, %57
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2927
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2927
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !2927
  ret void, !dbg !2928
}

; Function Attrs: noimplicitfloat
declare !dbg !2929 dso_local void @ColBox_GetCenter(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2930 dso_local void @ColBox_GetHalf(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2931 dso_local float @View_GetDistXZ(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2935 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlObjView_SetFade(ptr noundef captures(none) initializes((64, 68)) %0, float noundef %1, float noundef %2) local_unnamed_addr #9 !dbg !2938 {
    #dbg_value(ptr %0, !2942, !DIExpression(), !2945)
    #dbg_value(float %1, !2943, !DIExpression(), !2945)
    #dbg_value(float %2, !2944, !DIExpression(), !2945)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2946
  %5 = load float, ptr %4, align 4, !dbg !2946
  %6 = fcmp olt float %2, %5, !dbg !2948
  br i1 %6, label %7, label %11, !dbg !2949

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2950
  store float 0.000000e+00, ptr %8, align 4, !dbg !2952
  %9 = load i32, ptr %0, align 4, !dbg !2953
  %10 = and i32 %9, -9, !dbg !2954
  br label %31, !dbg !2955

11:                                               ; preds = %3
  %12 = fcmp olt float %1, %5, !dbg !2956
  br i1 %12, label %13, label %27, !dbg !2958

13:                                               ; preds = %11
  %14 = fsub float %5, %1, !dbg !2959
  %15 = fsub float %2, %1, !dbg !2961
  %16 = fdiv float %14, %15, !dbg !2962
  %17 = fmul float %16, 1.280000e+02, !dbg !2963
  %18 = fsub float 1.280000e+02, %17, !dbg !2964
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2965
  store float %18, ptr %19, align 4, !dbg !2966
  %20 = fptosi float %18 to i32, !dbg !2967
  %21 = icmp eq i32 %20, 0, !dbg !2969
  %22 = load i32, ptr %0, align 4, !dbg !2970
  br i1 %21, label %23, label %25, !dbg !2971

23:                                               ; preds = %13
  %24 = and i32 %22, -9, !dbg !2972
  br label %31, !dbg !2974

25:                                               ; preds = %13
  %26 = or i32 %22, 8, !dbg !2975
  br label %31

27:                                               ; preds = %11
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2977
  store float 1.280000e+02, ptr %28, align 4, !dbg !2979
  %29 = load i32, ptr %0, align 4, !dbg !2980
  %30 = or i32 %29, 8, !dbg !2981
  br label %31

31:                                               ; preds = %27, %25, %23, %7
  %32 = phi i32 [ %30, %27 ], [ %26, %25 ], [ %24, %23 ], [ %10, %7 ]
  store i32 %32, ptr %0, align 4, !dbg !2982
  ret void, !dbg !2983
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlObj_UpdateAlpha(ptr noundef captures(none) %0) local_unnamed_addr #10 !dbg !2984 {
    #dbg_value(ptr %0, !2986, !DIExpression(), !2993)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !2994
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2995
    #dbg_value(ptr addrspace(271) %3, !2987, !DIExpression(), !2993)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2996
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2997
    #dbg_value(ptr addrspace(271) %5, !2989, !DIExpression(), !2993)
    #dbg_value(i32 0, !2991, !DIExpression(), !2993)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224
    #dbg_value(i32 0, !2991, !DIExpression(), !2993)
    #dbg_value(i32 0, !2991, !DIExpression(), !2993)
  %9 = load i8, ptr addrspace(271) %6, align 4, !dbg !2998
  %10 = zext i8 %9 to i32, !dbg !3001
  %11 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !3003
  %13 = load i8, ptr addrspace(271) %12, align 1, !dbg !3004
  %14 = zext i8 %13 to i32, !dbg !3004
  %15 = add nuw nsw i32 %14, %10, !dbg !3005
    #dbg_value(i32 %15, !2992, !DIExpression(), !2993)
  %16 = tail call i32 @llvm.umin.i32(i32 %15, i32 127), !dbg !3006
    #dbg_value(i32 %16, !2992, !DIExpression(), !2993)
  %17 = trunc nuw nsw i32 %16 to i8, !dbg !3008
  store i8 %17, ptr addrspace(271) %8, align 4, !dbg !3009
    #dbg_value(i32 1, !2991, !DIExpression(), !2993)
  %18 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 45, !dbg !3004
  %20 = load i8, ptr addrspace(271) %19, align 1, !dbg !3004
  %21 = zext i8 %20 to i32, !dbg !3004
  %22 = add nuw nsw i32 %21, %10, !dbg !3010
    #dbg_value(i32 %22, !2992, !DIExpression(), !2993)
  %23 = tail call i32 @llvm.umin.i32(i32 %22, i32 127), !dbg !3011
    #dbg_value(i32 %23, !2992, !DIExpression(), !2993)
  %24 = trunc nuw nsw i32 %23 to i8, !dbg !3012
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 225, !dbg !3013
  store i8 %24, ptr addrspace(271) %25, align 1, !dbg !3014
    #dbg_value(i32 2, !2991, !DIExpression(), !2993)
  %26 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 46, !dbg !3004
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !3004
  %29 = zext i8 %28 to i32, !dbg !3004
  %30 = add nuw nsw i32 %29, %10, !dbg !3015
    #dbg_value(i32 %30, !2992, !DIExpression(), !2993)
  %31 = tail call i32 @llvm.umin.i32(i32 %30, i32 127), !dbg !3016
    #dbg_value(i32 %31, !2992, !DIExpression(), !2993)
  %32 = trunc nuw nsw i32 %31 to i8, !dbg !3017
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 226, !dbg !3013
  store i8 %32, ptr addrspace(271) %33, align 2, !dbg !3018
    #dbg_value(i32 3, !2991, !DIExpression(), !2993)
  %34 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 47, !dbg !3004
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !3004
  %37 = zext i8 %36 to i32, !dbg !3004
  %38 = add nuw nsw i32 %37, %10, !dbg !3019
    #dbg_value(i32 %38, !2992, !DIExpression(), !2993)
  %39 = tail call i32 @llvm.umin.i32(i32 %38, i32 127), !dbg !3020
    #dbg_value(i32 %39, !2992, !DIExpression(), !2993)
  %40 = trunc nuw nsw i32 %39 to i8, !dbg !3021
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 227, !dbg !3013
  store i8 %40, ptr addrspace(271) %41, align 1, !dbg !3022
    #dbg_value(i32 4, !2991, !DIExpression(), !2993)
  %42 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 48, !dbg !3004
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !3004
  %45 = zext i8 %44 to i32, !dbg !3004
  %46 = add nuw nsw i32 %45, %10, !dbg !3023
    #dbg_value(i32 %46, !2992, !DIExpression(), !2993)
  %47 = tail call i32 @llvm.umin.i32(i32 %46, i32 127), !dbg !3024
    #dbg_value(i32 %47, !2992, !DIExpression(), !2993)
  %48 = trunc nuw nsw i32 %47 to i8, !dbg !3025
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 228, !dbg !3013
  store i8 %48, ptr addrspace(271) %49, align 4, !dbg !3026
    #dbg_value(i32 5, !2991, !DIExpression(), !2993)
  %50 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 49, !dbg !3004
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !3004
  %53 = zext i8 %52 to i32, !dbg !3004
  %54 = add nuw nsw i32 %53, %10, !dbg !3027
    #dbg_value(i32 %54, !2992, !DIExpression(), !2993)
  %55 = tail call i32 @llvm.umin.i32(i32 %54, i32 127), !dbg !3028
    #dbg_value(i32 %55, !2992, !DIExpression(), !2993)
  %56 = trunc nuw nsw i32 %55 to i8, !dbg !3029
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 229, !dbg !3013
  store i8 %56, ptr addrspace(271) %57, align 1, !dbg !3030
    #dbg_value(i32 6, !2991, !DIExpression(), !2993)
  %58 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 50, !dbg !3004
  %60 = load i8, ptr addrspace(271) %59, align 1, !dbg !3004
  %61 = zext i8 %60 to i32, !dbg !3004
  %62 = add nuw nsw i32 %61, %10, !dbg !3031
    #dbg_value(i32 %62, !2992, !DIExpression(), !2993)
  %63 = tail call i32 @llvm.umin.i32(i32 %62, i32 127), !dbg !3032
    #dbg_value(i32 %63, !2992, !DIExpression(), !2993)
  %64 = trunc nuw nsw i32 %63 to i8, !dbg !3033
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 230, !dbg !3013
  store i8 %64, ptr addrspace(271) %65, align 2, !dbg !3034
    #dbg_value(i32 7, !2991, !DIExpression(), !2993)
  %66 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 51, !dbg !3004
  %68 = load i8, ptr addrspace(271) %67, align 1, !dbg !3004
  %69 = zext i8 %68 to i32, !dbg !3004
  %70 = add nuw nsw i32 %69, %10, !dbg !3035
    #dbg_value(i32 %70, !2992, !DIExpression(), !2993)
  %71 = tail call i32 @llvm.umin.i32(i32 %70, i32 127), !dbg !3036
    #dbg_value(i32 %71, !2992, !DIExpression(), !2993)
  %72 = trunc nuw nsw i32 %71 to i8, !dbg !3037
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 231, !dbg !3013
  store i8 %72, ptr addrspace(271) %73, align 1, !dbg !3038
    #dbg_value(i32 8, !2991, !DIExpression(), !2993)
  %74 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 52, !dbg !3004
  %76 = load i8, ptr addrspace(271) %75, align 1, !dbg !3004
  %77 = zext i8 %76 to i32, !dbg !3004
  %78 = add nuw nsw i32 %77, %10, !dbg !3039
    #dbg_value(i32 %78, !2992, !DIExpression(), !2993)
  %79 = tail call i32 @llvm.umin.i32(i32 %78, i32 127), !dbg !3040
    #dbg_value(i32 %79, !2992, !DIExpression(), !2993)
  %80 = trunc nuw nsw i32 %79 to i8, !dbg !3041
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !3013
  store i8 %80, ptr addrspace(271) %81, align 4, !dbg !3042
    #dbg_value(i32 9, !2991, !DIExpression(), !2993)
  %82 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 53, !dbg !3004
  %84 = load i8, ptr addrspace(271) %83, align 1, !dbg !3004
  %85 = zext i8 %84 to i32, !dbg !3004
  %86 = add nuw nsw i32 %85, %10, !dbg !3043
    #dbg_value(i32 %86, !2992, !DIExpression(), !2993)
  %87 = tail call i32 @llvm.umin.i32(i32 %86, i32 127), !dbg !3044
    #dbg_value(i32 %87, !2992, !DIExpression(), !2993)
  %88 = trunc nuw nsw i32 %87 to i8, !dbg !3045
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 233, !dbg !3013
  store i8 %88, ptr addrspace(271) %89, align 1, !dbg !3046
    #dbg_value(i32 10, !2991, !DIExpression(), !2993)
  %90 = load i8, ptr addrspace(271) %6, align 4, !dbg !2998
  %91 = zext i8 %90 to i32, !dbg !3001
  %92 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 54, !dbg !3004
  %94 = load i8, ptr addrspace(271) %93, align 1, !dbg !3004
  %95 = zext i8 %94 to i32, !dbg !3004
  %96 = add nuw nsw i32 %95, %91, !dbg !3047
    #dbg_value(i32 %96, !2992, !DIExpression(), !2993)
  %97 = tail call i32 @llvm.umin.i32(i32 %96, i32 127), !dbg !3048
    #dbg_value(i32 %97, !2992, !DIExpression(), !2993)
  %98 = trunc nuw nsw i32 %97 to i8, !dbg !3049
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 234, !dbg !3013
  store i8 %98, ptr addrspace(271) %99, align 2, !dbg !3050
    #dbg_value(i32 11, !2991, !DIExpression(), !2993)
  %100 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 55, !dbg !3004
  %102 = load i8, ptr addrspace(271) %101, align 1, !dbg !3004
  %103 = zext i8 %102 to i32, !dbg !3004
  %104 = add nuw nsw i32 %103, %91, !dbg !3051
    #dbg_value(i32 %104, !2992, !DIExpression(), !2993)
  %105 = tail call i32 @llvm.umin.i32(i32 %104, i32 127), !dbg !3052
    #dbg_value(i32 %105, !2992, !DIExpression(), !2993)
  %106 = trunc nuw nsw i32 %105 to i8, !dbg !3053
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 235, !dbg !3013
  store i8 %106, ptr addrspace(271) %107, align 1, !dbg !3054
    #dbg_value(i32 12, !2991, !DIExpression(), !2993)
  %108 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 56, !dbg !3004
  %110 = load i8, ptr addrspace(271) %109, align 1, !dbg !3004
  %111 = zext i8 %110 to i32, !dbg !3004
  %112 = add nuw nsw i32 %111, %91, !dbg !3055
    #dbg_value(i32 %112, !2992, !DIExpression(), !2993)
  %113 = tail call i32 @llvm.umin.i32(i32 %112, i32 127), !dbg !3056
    #dbg_value(i32 %113, !2992, !DIExpression(), !2993)
  %114 = trunc nuw nsw i32 %113 to i8, !dbg !3057
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 236, !dbg !3013
  store i8 %114, ptr addrspace(271) %115, align 4, !dbg !3058
    #dbg_value(i32 13, !2991, !DIExpression(), !2993)
  %116 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 57, !dbg !3004
  %118 = load i8, ptr addrspace(271) %117, align 1, !dbg !3004
  %119 = zext i8 %118 to i32, !dbg !3004
  %120 = add nuw nsw i32 %119, %91, !dbg !3059
    #dbg_value(i32 %120, !2992, !DIExpression(), !2993)
  %121 = tail call i32 @llvm.umin.i32(i32 %120, i32 127), !dbg !3060
    #dbg_value(i32 %121, !2992, !DIExpression(), !2993)
  %122 = trunc nuw nsw i32 %121 to i8, !dbg !3061
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 237, !dbg !3013
  store i8 %122, ptr addrspace(271) %123, align 1, !dbg !3062
    #dbg_value(i32 14, !2991, !DIExpression(), !2993)
  %124 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 58, !dbg !3004
  %126 = load i8, ptr addrspace(271) %125, align 1, !dbg !3004
  %127 = zext i8 %126 to i32, !dbg !3004
  %128 = add nuw nsw i32 %127, %91, !dbg !3063
    #dbg_value(i32 %128, !2992, !DIExpression(), !2993)
  %129 = tail call i32 @llvm.umin.i32(i32 %128, i32 127), !dbg !3064
    #dbg_value(i32 %129, !2992, !DIExpression(), !2993)
  %130 = trunc nuw nsw i32 %129 to i8, !dbg !3065
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 238, !dbg !3013
  store i8 %130, ptr addrspace(271) %131, align 2, !dbg !3066
    #dbg_value(i32 15, !2991, !DIExpression(), !2993)
  %132 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !3002
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 59, !dbg !3004
  %134 = load i8, ptr addrspace(271) %133, align 1, !dbg !3004
  %135 = zext i8 %134 to i32, !dbg !3004
  %136 = add nuw nsw i32 %135, %91, !dbg !3067
    #dbg_value(i32 %136, !2992, !DIExpression(), !2993)
  %137 = tail call i32 @llvm.umin.i32(i32 %136, i32 127), !dbg !3068
    #dbg_value(i32 %137, !2992, !DIExpression(), !2993)
  %138 = trunc nuw nsw i32 %137 to i8, !dbg !3069
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 239, !dbg !3013
  store i8 %138, ptr addrspace(271) %139, align 1, !dbg !3070
    #dbg_value(i32 16, !2991, !DIExpression(), !2993)
  ret void, !dbg !3071
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_CalcViewColor(ptr readnone captures(none) %0, ptr noundef %1) local_unnamed_addr #1 !dbg !3072 {
  %3 = alloca %struct.BtlObjVec, align 8, !DIAssignID !3081
    #dbg_assign(i1 poison, !3078, !DIExpression(), !3081, ptr %3, !DIExpression(), !3082)
  %4 = alloca [4 x i32], align 16, !DIAssignID !3083
    #dbg_assign(i1 poison, !3079, !DIExpression(), !3083, ptr %4, !DIExpression(), !3082)
    #dbg_value(ptr poison, !3076, !DIExpression(), !3082)
    #dbg_value(ptr %1, !3077, !DIExpression(), !3082)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3084
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) @__const.BtlObj_CalcViewColor.color, i64 16, i1 false), !dbg !3085, !DIAssignID !3086
    #dbg_assign(i1 poison, !3078, !DIExpression(), !3086, ptr %3, !DIExpression(), !3082)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3087
  call void @BtlStage_GetAmbient(ptr noundef nonnull %4) #12, !dbg !3088
  %5 = load i32, ptr %1, align 4, !dbg !3089
  %6 = and i32 %5, 65536, !dbg !3091
  %7 = icmp eq i32 %6, 0, !dbg !3092
  br i1 %7, label %20, label %8, !dbg !3093

8:                                                ; preds = %2
  %9 = load i32, ptr %4, align 16, !dbg !3094
  %10 = sitofp i32 %9 to float, !dbg !3096
  store float %10, ptr %3, align 8, !dbg !3097, !DIAssignID !3098
    #dbg_assign(float %10, !3078, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3098, ptr %3, !DIExpression(), !3082)
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3099
  %12 = load i32, ptr %11, align 4, !dbg !3100
  %13 = sitofp i32 %12 to float, !dbg !3101
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3102
  store float %13, ptr %14, align 4, !dbg !3103, !DIAssignID !3104
    #dbg_assign(float %13, !3078, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3104, ptr %14, !DIExpression(), !3082)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3105
  %16 = load i32, ptr %15, align 8, !dbg !3106
  %17 = sitofp i32 %16 to float, !dbg !3107
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3108
  store float %17, ptr %18, align 8, !dbg !3109, !DIAssignID !3110
    #dbg_assign(float %17, !3078, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3110, ptr %18, !DIExpression(), !3082)
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3111
  call void @Vec4_Copy(ptr noundef nonnull %19, ptr noundef nonnull %3) #12, !dbg !3112
  br label %36, !dbg !3113

20:                                               ; preds = %2
  %21 = and i32 %5, 131072, !dbg !3114
  %22 = icmp eq i32 %21, 0, !dbg !3116
  br i1 %22, label %25, label %23, !dbg !3117

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3118
  call void @Vec4_Copy(ptr noundef nonnull %24, ptr noundef nonnull %3) #12, !dbg !3120
  br label %36, !dbg !3121

25:                                               ; preds = %20
  %26 = and i32 %5, 262144, !dbg !3122
  %27 = icmp eq i32 %26, 0, !dbg !3124
  br i1 %27, label %30, label %28, !dbg !3125

28:                                               ; preds = %25
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3126
  call void @Vec4_Copy(ptr noundef nonnull %29, ptr noundef nonnull %3) #12, !dbg !3128
  br label %36, !dbg !3129

30:                                               ; preds = %25
  %31 = and i32 %5, 524288, !dbg !3130
  %32 = icmp eq i32 %31, 0, !dbg !3132
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3133
  br i1 %32, label %35, label %34, !dbg !3134

34:                                               ; preds = %30
  call void @Vec4_Set(ptr noundef nonnull %33, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.280000e+02) #12, !dbg !3135
  br label %36, !dbg !3137

35:                                               ; preds = %30
  call void @Vec4_Copy(ptr noundef nonnull %33, ptr noundef nonnull %3) #12, !dbg !3138
  br label %36

36:                                               ; preds = %35, %23, %34, %28, %8
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3140
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3140
  ret void, !dbg !3141
}

; Function Attrs: noimplicitfloat
declare !dbg !3142 dso_local void @BtlStage_GetAmbient(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlObj_IsOffscreen(ptr noundef %0) local_unnamed_addr #1 !dbg !3146 {
  %2 = alloca [8 x %struct.Vec4], align 16, !DIAssignID !3165
    #dbg_assign(i1 poison, !3151, !DIExpression(), !3165, ptr %2, !DIExpression(), !3166)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3167
    #dbg_assign(i1 poison, !3152, !DIExpression(), !3167, ptr %3, !DIExpression(), !3166)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3168
    #dbg_assign(i1 poison, !3153, !DIExpression(), !3168, ptr %4, !DIExpression(), !3166)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !3169
    #dbg_assign(i1 poison, !3154, !DIExpression(), !3169, ptr %5, !DIExpression(), !3166)
  %6 = alloca [5 x i32], align 16, !DIAssignID !3170
    #dbg_assign(i1 poison, !3155, !DIExpression(), !3170, ptr %6, !DIExpression(), !3166)
  %7 = alloca [4 x i32], align 16, !DIAssignID !3171
    #dbg_assign(i1 poison, !3159, !DIExpression(), !3171, ptr %7, !DIExpression(), !3166)
    #dbg_value(ptr %0, !3150, !DIExpression(), !3166)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3172
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3173
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3174
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3175
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3176
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !3177
    #dbg_value(i32 0, !3161, !DIExpression(), !3166)
  %8 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 20) #12, !dbg !3178
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 2804, !dbg !3179
    #dbg_value(ptr addrspace(271) poison, !3160, !DIExpression(), !3166)
  call void @ColBox_GetCenter(ptr noundef nonnull %9, ptr noundef nonnull %3) #12, !dbg !3180
  call void @ColBox_GetHalf(ptr noundef nonnull %9, ptr noundef nonnull %4) #12, !dbg !3181
    #dbg_value(i32 0, !3162, !DIExpression(), !3166)
  %10 = load float, ptr %4, align 4, !dbg !3182
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3183
  %12 = load float, ptr %11, align 4, !dbg !3183
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3184
  %14 = load float, ptr %13, align 4, !dbg !3184
  call void @Vec4_Set(ptr noundef nonnull %2, float noundef %10, float noundef %12, float noundef %14, float noundef 1.000000e+00) #12, !dbg !3185
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3186
  %16 = load float, ptr %4, align 4, !dbg !3187
  %17 = fneg float %16, !dbg !3188
  %18 = load float, ptr %11, align 4, !dbg !3189
  %19 = load float, ptr %13, align 4, !dbg !3190
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef %17, float noundef %18, float noundef %19, float noundef 1.000000e+00) #12, !dbg !3191
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !3192
  %21 = load float, ptr %4, align 4, !dbg !3193
  %22 = load float, ptr %11, align 4, !dbg !3194
  %23 = fneg float %22, !dbg !3195
  %24 = load float, ptr %13, align 4, !dbg !3196
  call void @Vec4_Set(ptr noundef nonnull %20, float noundef %21, float noundef %23, float noundef %24, float noundef 1.000000e+00) #12, !dbg !3197
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !3198
  %26 = load float, ptr %4, align 4, !dbg !3199
  %27 = fneg float %26, !dbg !3200
  %28 = load float, ptr %11, align 4, !dbg !3201
  %29 = fneg float %28, !dbg !3202
  %30 = load float, ptr %13, align 4, !dbg !3203
  call void @Vec4_Set(ptr noundef nonnull %25, float noundef %27, float noundef %29, float noundef %30, float noundef 1.000000e+00) #12, !dbg !3204
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 64, !dbg !3205
  %32 = load float, ptr %4, align 4, !dbg !3206
  %33 = load float, ptr %11, align 4, !dbg !3207
  %34 = load float, ptr %13, align 4, !dbg !3208
  %35 = fneg float %34, !dbg !3209
  call void @Vec4_Set(ptr noundef nonnull %31, float noundef %32, float noundef %33, float noundef %35, float noundef 1.000000e+00) #12, !dbg !3210
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !3211
  %37 = load float, ptr %4, align 4, !dbg !3212
  %38 = fneg float %37, !dbg !3213
  %39 = load float, ptr %11, align 4, !dbg !3214
  %40 = load float, ptr %13, align 4, !dbg !3215
  %41 = fneg float %40, !dbg !3216
  call void @Vec4_Set(ptr noundef nonnull %36, float noundef %38, float noundef %39, float noundef %41, float noundef 1.000000e+00) #12, !dbg !3217
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 96, !dbg !3218
  %43 = load float, ptr %4, align 4, !dbg !3219
  %44 = load float, ptr %11, align 4, !dbg !3220
  %45 = fneg float %44, !dbg !3221
  %46 = load float, ptr %13, align 4, !dbg !3222
  %47 = fneg float %46, !dbg !3223
  call void @Vec4_Set(ptr noundef nonnull %42, float noundef %43, float noundef %45, float noundef %47, float noundef 1.000000e+00) #12, !dbg !3224
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !3225
  %49 = load float, ptr %4, align 4, !dbg !3226
  %50 = fneg float %49, !dbg !3227
  %51 = load float, ptr %11, align 4, !dbg !3228
  %52 = fneg float %51, !dbg !3229
  %53 = load float, ptr %13, align 4, !dbg !3230
  %54 = fneg float %53, !dbg !3231
  call void @Vec4_Set(ptr noundef nonnull %48, float noundef %50, float noundef %52, float noundef %54, float noundef 1.000000e+00) #12, !dbg !3232
  call void @Vu0Screen_StoreMtx(ptr noundef nonnull %5) #12, !dbg !3233
    #dbg_value(i32 0, !3164, !DIExpression(), !3166)
    #dbg_value(i32 0, !3162, !DIExpression(), !3166)
    #dbg_value(i32 0, !3161, !DIExpression(), !3166)
  %55 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %56 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %57 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %58 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %59 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %60 = getelementptr inbounds nuw i8, ptr %6, i64 12
  br label %61, !dbg !3234

61:                                               ; preds = %1, %119
  %62 = phi i64 [ 0, %1 ], [ %124, %119 ]
  %63 = phi i32 [ 0, %1 ], [ %120, %119 ]
  %64 = phi i32 [ 0, %1 ], [ %123, %119 ]
    #dbg_value(i64 %62, !3164, !DIExpression(), !3166)
    #dbg_value(i32 %63, !3162, !DIExpression(), !3166)
    #dbg_value(i32 %64, !3161, !DIExpression(), !3166)
  %65 = getelementptr inbounds nuw %struct.Vec4, ptr %2, i64 %62, !dbg !3235
  call void @Vec3_Add(ptr noundef nonnull %65, ptr noundef nonnull %65, ptr noundef nonnull %3) #12, !dbg !3238
  call void @Mtx_ProjectInt(ptr noundef nonnull %7, ptr noundef nonnull %5, ptr noundef nonnull %65) #12, !dbg !3239
  %66 = load i32, ptr %7, align 16, !dbg !3240
  %67 = add nsw i32 %66, -1792, !dbg !3241
  store i32 %67, ptr %7, align 16, !dbg !3242, !DIAssignID !3243
    #dbg_assign(i32 %67, !3159, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3243, ptr %7, !DIExpression(), !3166)
  %68 = load i32, ptr %55, align 4, !dbg !3244
  %69 = add nsw i32 %68, -1824, !dbg !3245
  store i32 %69, ptr %55, align 4, !dbg !3246, !DIAssignID !3247
    #dbg_assign(i32 %69, !3159, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3247, ptr %55, !DIExpression(), !3166)
  %70 = load i32, ptr %56, align 8, !dbg !3248
  %71 = icmp slt i32 %70, 0, !dbg !3250
  br i1 %71, label %72, label %78, !dbg !3251

72:                                               ; preds = %61
  %73 = sub nsw i32 1792, %66, !dbg !3252
  store i32 %73, ptr %7, align 16, !dbg !3254, !DIAssignID !3255
    #dbg_assign(i32 %73, !3159, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3255, ptr %7, !DIExpression(), !3166)
  %74 = sub nsw i32 1824, %68, !dbg !3256
  store i32 %74, ptr %55, align 4, !dbg !3257, !DIAssignID !3258
    #dbg_assign(i32 %74, !3159, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3258, ptr %55, !DIExpression(), !3166)
    #dbg_value(i32 %63, !3163, !DIExpression(), !3166)
  %75 = load i32, ptr %57, align 16, !dbg !3259
  %76 = add nsw i32 %75, 1, !dbg !3262
  store i32 %76, ptr %57, align 16, !dbg !3263, !DIAssignID !3264
    #dbg_assign(i32 %76, !3155, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3264, ptr %57, !DIExpression(), !3166)
  %77 = add nsw i32 %63, 1, !dbg !3265
    #dbg_value(i32 %77, !3162, !DIExpression(), !3166)
  br label %78, !dbg !3266

78:                                               ; preds = %61, %72
  %79 = phi i32 [ %74, %72 ], [ %69, %61 ]
  %80 = phi i32 [ %73, %72 ], [ %67, %61 ], !dbg !3267
  %81 = phi i32 [ %77, %72 ], [ %63, %61 ], !dbg !3166
    #dbg_value(i32 %81, !3162, !DIExpression(), !3166)
  %82 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3269
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 512, !dbg !3270
  %84 = load i32, ptr addrspace(271) %83, align 16, !dbg !3270
  %85 = icmp slt i32 %80, %84, !dbg !3271
  br i1 %85, label %86, label %90, !dbg !3272

86:                                               ; preds = %78
  %87 = load i32, ptr %6, align 16, !dbg !3273
  %88 = add nsw i32 %87, 1, !dbg !3275
  store i32 %88, ptr %6, align 16, !dbg !3276, !DIAssignID !3277
    #dbg_assign(i32 %88, !3155, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3277, ptr %6, !DIExpression(), !3166)
  %89 = add nsw i32 %81, 1, !dbg !3278
    #dbg_value(i32 %89, !3162, !DIExpression(), !3166)
  br label %90, !dbg !3279

90:                                               ; preds = %86, %78
  %91 = phi i32 [ %89, %86 ], [ %81, %78 ], !dbg !3280
    #dbg_value(i32 %91, !3162, !DIExpression(), !3166)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 516, !dbg !3281
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !3281
  %94 = add nsw i32 %93, 1, !dbg !3283
  %95 = icmp slt i32 %94, %80, !dbg !3284
  br i1 %95, label %96, label %100, !dbg !3285

96:                                               ; preds = %90
  %97 = load i32, ptr %58, align 4, !dbg !3286
  %98 = add nsw i32 %97, 1, !dbg !3288
  store i32 %98, ptr %58, align 4, !dbg !3289, !DIAssignID !3290
    #dbg_assign(i32 %98, !3155, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3290, ptr %58, !DIExpression(), !3166)
  %99 = add nsw i32 %91, 1, !dbg !3291
    #dbg_value(i32 %99, !3162, !DIExpression(), !3166)
  br label %100, !dbg !3292

100:                                              ; preds = %96, %90
  %101 = phi i32 [ %99, %96 ], [ %91, %90 ], !dbg !3280
    #dbg_value(i32 %101, !3162, !DIExpression(), !3166)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 520, !dbg !3293
  %103 = load i32, ptr addrspace(271) %102, align 8, !dbg !3293
  %104 = icmp slt i32 %79, %103, !dbg !3295
  br i1 %104, label %105, label %109, !dbg !3296

105:                                              ; preds = %100
  %106 = load i32, ptr %59, align 8, !dbg !3297
  %107 = add nsw i32 %106, 1, !dbg !3299
  store i32 %107, ptr %59, align 8, !dbg !3300, !DIAssignID !3301
    #dbg_assign(i32 %107, !3155, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3301, ptr %59, !DIExpression(), !3166)
  %108 = add nsw i32 %101, 1, !dbg !3302
    #dbg_value(i32 %108, !3162, !DIExpression(), !3166)
  br label %109, !dbg !3303

109:                                              ; preds = %105, %100
  %110 = phi i32 [ %108, %105 ], [ %101, %100 ], !dbg !3280
    #dbg_value(i32 %110, !3162, !DIExpression(), !3166)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 524, !dbg !3304
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !3304
  %113 = add nsw i32 %112, 1, !dbg !3306
  %114 = icmp slt i32 %113, %79, !dbg !3307
  br i1 %114, label %115, label %119, !dbg !3308

115:                                              ; preds = %109
  %116 = load i32, ptr %60, align 4, !dbg !3309
  %117 = add nsw i32 %116, 1, !dbg !3311
  store i32 %117, ptr %60, align 4, !dbg !3312, !DIAssignID !3313
    #dbg_assign(i32 %117, !3155, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3313, ptr %60, !DIExpression(), !3166)
  %118 = add nsw i32 %110, 1, !dbg !3314
    #dbg_value(i32 %118, !3162, !DIExpression(), !3166)
  br label %119, !dbg !3315

119:                                              ; preds = %115, %109
  %120 = phi i32 [ %118, %115 ], [ %110, %109 ], !dbg !3280
    #dbg_value(i32 %120, !3162, !DIExpression(), !3166)
  %121 = icmp ne i32 %63, %120, !dbg !3316
  %122 = zext i1 %121 to i32, !dbg !3318
  %123 = add nuw nsw i32 %64, %122, !dbg !3318
    #dbg_value(i32 %123, !3161, !DIExpression(), !3166)
  %124 = add nuw nsw i64 %62, 1, !dbg !3319
    #dbg_value(i64 %124, !3164, !DIExpression(), !3166)
  %125 = icmp eq i64 %124, 8, !dbg !3320
  br i1 %125, label %126, label %61, !dbg !3321, !llvm.loop !3322

126:                                              ; preds = %119
  %127 = icmp eq i32 %123, 8, !dbg !3325
  br i1 %127, label %128, label %143, !dbg !3327

128:                                              ; preds = %126
  %129 = load i32, ptr %6, align 16, !dbg !3328
  %130 = icmp eq i32 %129, 8, !dbg !3331
  %131 = load i32, ptr %58, align 4
  %132 = icmp eq i32 %131, 8
  %133 = select i1 %130, i1 true, i1 %132, !dbg !3332
  %134 = load i32, ptr %59, align 8
  %135 = icmp eq i32 %134, 8
  %136 = select i1 %133, i1 true, i1 %135, !dbg !3332
  %137 = load i32, ptr %60, align 4
  %138 = icmp eq i32 %137, 8
  %139 = select i1 %136, i1 true, i1 %138, !dbg !3332
  %140 = load i32, ptr %57, align 16
  %141 = icmp eq i32 %140, 8
  %142 = select i1 %139, i1 true, i1 %141, !dbg !3332
  br i1 %142, label %144, label %143, !dbg !3332

143:                                              ; preds = %128, %126
  br label %144, !dbg !3333

144:                                              ; preds = %128, %143
  %145 = phi i32 [ 0, %143 ], [ 1, %128 ], !dbg !3166
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !3334
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3334
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3334
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3334
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3334
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3334
  ret i32 %145, !dbg !3335
}

; Function Attrs: noimplicitfloat
declare !dbg !3336 dso_local void @Vu0Screen_StoreMtx(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3339 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3340 dso_local void @Mtx_ProjectInt(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_UpdateView(ptr noundef %0) local_unnamed_addr #1 !dbg !3343 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !3363
    #dbg_assign(i1 poison, !3357, !DIExpression(), !3363, ptr %2, !DIExpression(), !3364)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3365
    #dbg_assign(i1 poison, !3360, !DIExpression(), !3365, ptr %3, !DIExpression(), !3364)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3366
    #dbg_assign(i1 poison, !3361, !DIExpression(), !3366, ptr %4, !DIExpression(), !3364)
  %5 = alloca %struct.BtlObjBox8, align 8, !DIAssignID !3367
    #dbg_assign(i1 poison, !3362, !DIExpression(), !3367, ptr %5, !DIExpression(), !3364)
    #dbg_value(ptr %0, !3345, !DIExpression(), !3368)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !3369
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3370
    #dbg_value(ptr addrspace(271) %7, !3346, !DIExpression(), !3368)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3371
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3372
    #dbg_value(ptr addrspace(271) %9, !3347, !DIExpression(), !3368)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 2800, !dbg !3373
  %11 = load ptr addrspace(271), ptr %10, align 8, !dbg !3374
    #dbg_value(ptr addrspace(271) %11, !3348, !DIExpression(), !3368)
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3375
  %13 = tail call ptr @memset(ptr noundef %12, i32 noundef 0, i32 noundef 80) #12, !dbg !3376
  %14 = load i32, ptr addrspace(271) %7, align 8, !dbg !3377
  store i32 %14, ptr addrspace(271) %11, align 4, !dbg !3378
  tail call void @BtlObj_CalcViewDist(ptr noundef nonnull %6, ptr noundef %12) #14, !dbg !3379
  %15 = load i32, ptr addrspace(271) %11, align 4, !dbg !3380
  %16 = and i32 %15, 2, !dbg !3381
  %17 = icmp eq i32 %16, 0, !dbg !3382
  br i1 %17, label %109, label %18, !dbg !3383

18:                                               ; preds = %1
  %19 = tail call i32 @BtlObj_IsOffscreen(ptr noundef nonnull %0) #14, !dbg !3384
  %20 = icmp eq i32 %19, 0, !dbg !3385
  br i1 %20, label %24, label %21, !dbg !3386

21:                                               ; preds = %18
  %22 = load i32, ptr addrspace(271) %11, align 4, !dbg !3387
  %23 = and i32 %22, -3, !dbg !3389
  store i32 %23, ptr addrspace(271) %11, align 4, !dbg !3390
  br label %109, !dbg !3391

24:                                               ; preds = %18
  %25 = tail call ptr @Battle_GetWork() #12, !dbg !3392
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 6640, !dbg !3393
  %27 = load i64, ptr %26, align 8, !dbg !3393
  %28 = and i64 %27, 2305843009213693952, !dbg !3394
  %29 = icmp eq i64 %28, 0, !dbg !3395
  br i1 %29, label %30, label %54, !dbg !3396

30:                                               ; preds = %24
  %31 = load i32, ptr %0, align 8, !dbg !3397
  %32 = icmp eq i32 %31, 0, !dbg !3398
  br i1 %32, label %33, label %54, !dbg !3399

33:                                               ; preds = %30
  %34 = load i32, ptr addrspace(271) %7, align 4, !dbg !3400
  %35 = and i32 %34, 33554432, !dbg !3401
  %36 = icmp eq i32 %35, 0, !dbg !3402
  br i1 %36, label %54, label %37, !dbg !3403

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 3920, !dbg !3404
  %39 = addrspacecast ptr %38 to ptr addrspace(271), !dbg !3405
    #dbg_value(ptr addrspace(271) %39, !3349, !DIExpression(), !3406)
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !3407
  br i1 %40, label %54, label %41, !dbg !3408

41:                                               ; preds = %37
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3409
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3410
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3411
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3412
  %42 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3413
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 64, !dbg !3414
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !3415
  call void @Mtx_InverseRT(ptr noundef nonnull %2, ptr noundef %44) #12, !dbg !3416
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 112, !dbg !3417
  %p32fix.4 = addrspacecast ptr addrspace(271) %45 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %5, ptr noundef nonnull align 8 dereferenceable(24) %p32fix.4, i64 24, i1 false), !dbg !3418, !DIAssignID !3419
    #dbg_assign(i1 poison, !3362, !DIExpression(), !3419, ptr %5, !DIExpression(), !3364)
  call void @ColBox_GetCenter(ptr noundef nonnull %5, ptr noundef nonnull %3) #12, !dbg !3420
  call void @ColBox_GetHalf(ptr noundef nonnull %5, ptr noundef nonnull %4) #12, !dbg !3421
  call void @Vec3_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef 0x4001999980000000) #12, !dbg !3422
  call void @StgAabb_SetEmpty(ptr noundef nonnull %5) #12, !dbg !3423
  call void @ColBox_SetCenterHalf(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %4) #12, !dbg !3424
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !3425
  %47 = call i32 @ColBox_ContainsPoint(ptr noundef nonnull %5, ptr noundef nonnull %46) #12, !dbg !3427
  %48 = icmp eq i32 %47, 0, !dbg !3428
  br i1 %48, label %53, label %49, !dbg !3429

49:                                               ; preds = %41
  %50 = load i32, ptr addrspace(271) %11, align 4, !dbg !3430
  %51 = and i32 %50, -16711681, !dbg !3432
  %52 = or disjoint i32 %51, 2097152, !dbg !3433
  store i32 %52, ptr addrspace(271) %11, align 4, !dbg !3434
  br label %53, !dbg !3435

53:                                               ; preds = %49, %41
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3436
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3436
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3436
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3436
  br label %54, !dbg !3437

54:                                               ; preds = %37, %53, %33, %30, %24
  call void @BtlObj_CalcViewColor(ptr nonnull poison, ptr noundef %12) #14, !dbg !3438
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !3439
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !3439
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 12, !dbg !3441
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !3441
  %59 = and i32 %58, 1, !dbg !3442
  %60 = icmp eq i32 %59, 0, !dbg !3443
  br i1 %60, label %105, label %61, !dbg !3444

61:                                               ; preds = %54
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 176, !dbg !3445
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !3445
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !3446
  %65 = and i32 %64, 3670016, !dbg !3447
  %66 = icmp eq i32 %65, 0, !dbg !3447
  br i1 %66, label %67, label %105, !dbg !3447

67:                                               ; preds = %61
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 16, !dbg !3448
  %69 = load float, ptr addrspace(271) %68, align 4, !dbg !3448
  %70 = fcmp oeq float %69, 0.000000e+00, !dbg !3450
  %71 = select i1 %70, float 4.000000e+01, float %69, !dbg !3451
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 20, !dbg !3452
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !3452
  %74 = fcmp oeq float %73, 0.000000e+00, !dbg !3453
  %75 = select i1 %74, float 1.200000e+02, float %73, !dbg !3454
    #dbg_value(ptr %12, !2942, !DIExpression(), !3455)
    #dbg_value(float %71, !2943, !DIExpression(), !3455)
    #dbg_value(float %75, !2944, !DIExpression(), !3455)
  %76 = getelementptr inbounds nuw i8, ptr %12, i64 68, !dbg !3457
  %77 = load float, ptr %76, align 4, !dbg !3457
  %78 = fcmp olt float %75, %77, !dbg !3458
  br i1 %78, label %79, label %83, !dbg !3459

79:                                               ; preds = %67
  %80 = getelementptr inbounds nuw i8, ptr %12, i64 64, !dbg !3460
  store float 0.000000e+00, ptr %80, align 4, !dbg !3461
  %81 = load i32, ptr %12, align 4, !dbg !3462
  %82 = and i32 %81, -9, !dbg !3463
  br label %103, !dbg !3464

83:                                               ; preds = %67
  %84 = fcmp olt float %71, %77, !dbg !3465
  br i1 %84, label %85, label %99, !dbg !3466

85:                                               ; preds = %83
  %86 = fsub float %77, %71, !dbg !3467
  %87 = fsub float %75, %71, !dbg !3468
  %88 = fdiv float %86, %87, !dbg !3469
  %89 = fmul float %88, 1.280000e+02, !dbg !3470
  %90 = fsub float 1.280000e+02, %89, !dbg !3471
  %91 = getelementptr inbounds nuw i8, ptr %12, i64 64, !dbg !3472
  store float %90, ptr %91, align 4, !dbg !3473
  %92 = fptosi float %90 to i32, !dbg !3474
  %93 = icmp eq i32 %92, 0, !dbg !3475
  %94 = load i32, ptr %12, align 4, !dbg !3476
  br i1 %93, label %95, label %97, !dbg !3477

95:                                               ; preds = %85
  %96 = and i32 %94, -9, !dbg !3478
  br label %103, !dbg !3479

97:                                               ; preds = %85
  %98 = or i32 %94, 8, !dbg !3480
  br label %103

99:                                               ; preds = %83
  %100 = getelementptr inbounds nuw i8, ptr %12, i64 64, !dbg !3481
  store float 1.280000e+02, ptr %100, align 4, !dbg !3482
  %101 = load i32, ptr %12, align 4, !dbg !3483
  %102 = or i32 %101, 8, !dbg !3484
  br label %103

103:                                              ; preds = %79, %95, %97, %99
  %104 = phi i32 [ %102, %99 ], [ %98, %97 ], [ %96, %95 ], [ %82, %79 ]
  store i32 %104, ptr %12, align 4, !dbg !3485
  br label %109, !dbg !3486

105:                                              ; preds = %61, %54
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !3487
  store float 0.000000e+00, ptr addrspace(271) %106, align 4, !dbg !3489
  %107 = load i32, ptr addrspace(271) %11, align 4, !dbg !3490
  %108 = and i32 %107, -9, !dbg !3491
  store i32 %108, ptr addrspace(271) %11, align 4, !dbg !3492
  br label %109

109:                                              ; preds = %21, %105, %103, %1
  ret void, !dbg !3493
}

; Function Attrs: noimplicitfloat
declare !dbg !3494 dso_local ptr @Battle_GetWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3647 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: noimplicitfloat
declare !dbg !3648 dso_local void @ColBox_SetCenterHalf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3651 dso_local i32 @ColBox_ContainsPoint(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_BuildDrawList(ptr noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !3654 {
    #dbg_value(ptr %0, !3658, !DIExpression(), !3675)
    #dbg_value(i32 %1, !3659, !DIExpression(), !3675)
    #dbg_value(ptr addrspace(271) null, !3660, !DIExpression(), !3675)
  %3 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 132) #12, !dbg !3676
    #dbg_value(i32 0, !3665, !DIExpression(), !3675)
  %4 = icmp eq i32 %1, 1
  %5 = zext i1 %4 to i32
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 128
  br label %7, !dbg !3677

7:                                                ; preds = %2, %90
  %8 = phi ptr addrspace(271) [ null, %2 ], [ %91, %90 ]
  %9 = phi i32 [ 0, %2 ], [ %92, %90 ]
    #dbg_value(ptr addrspace(271) %8, !3660, !DIExpression(), !3675)
    #dbg_value(i32 %9, !3665, !DIExpression(), !3675)
  %10 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !3678
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !3681
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 184332, !dbg !3682
  %13 = tail call ptr @List_GetHead(ptr noundef nonnull %12) #12, !dbg !3683
    #dbg_value(ptr addrspace(271) poison, !3661, !DIExpression(), !3675)
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !3684
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3685
  br i1 %15, label %90, label %16, !dbg !3686

16:                                               ; preds = %7, %85
  %17 = phi ptr addrspace(271) [ %88, %85 ], [ %14, %7 ]
  %18 = phi ptr addrspace(271) [ %86, %85 ], [ %8, %7 ]
  %19 = phi ptr [ %87, %85 ], [ %13, %7 ]
    #dbg_value(ptr addrspace(271) %18, !3660, !DIExpression(), !3675)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !3687
    #dbg_value(ptr addrspace(271) %20, !3662, !DIExpression(), !3675)
    #dbg_value(ptr addrspace(271) %17, !3663, !DIExpression(DW_OP_plus_uconst, 2640, DW_OP_stack_value), !3675)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !3688
  %22 = tail call ptr @Port_StoryGenkiDrawObject(ptr noundef %21) #12, !dbg !3689
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !3690
    #dbg_value(ptr addrspace(271) %23, !3666, !DIExpression(), !3691)
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !3692
  br i1 %24, label %85, label %25, !dbg !3694

25:                                               ; preds = %16
  %26 = icmp eq ptr addrspace(271) %20, %23, !dbg !3695
  br i1 %26, label %43, label %27, !dbg !3696

27:                                               ; preds = %25
    #dbg_value(i1 %4, !3672, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3697)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2816, !dbg !3698
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !3698
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !3700
  br i1 %30, label %85, label %31, !dbg !3701

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !3702
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !3702
  %34 = icmp eq i32 %33, 0, !dbg !3703
  br i1 %34, label %85, label %35, !dbg !3704

35:                                               ; preds = %31
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !3705
  %37 = load i32, ptr addrspace(271) %36, align 8, !dbg !3705
  %38 = icmp eq i32 %37, 0, !dbg !3706
  br i1 %38, label %85, label %39, !dbg !3707

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2640, !dbg !3708
  %41 = getelementptr inbounds nuw %struct.BtlObjView, ptr addrspace(271) %40, i32 %5, !dbg !3709
  %p32fix.5 = addrspacecast ptr addrspace(271) %41 to ptr
  %p32fix.6 = addrspacecast ptr addrspace(271) %29 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(80) %p32fix.5, ptr noundef nonnull align 4 dereferenceable(80) %p32fix.6, i64 80, i1 false), !dbg !3710
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2800, !dbg !3711
  store ptr addrspace(271) %41, ptr addrspace(271) %42, align 8, !dbg !3712
  br label %43

43:                                               ; preds = %39, %25
    #dbg_value(ptr addrspace(271) %23, !3662, !DIExpression(), !3675)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !3713
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !3713
  %46 = icmp eq i32 %45, 0, !dbg !3715
  br i1 %46, label %85, label %47, !dbg !3716

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 8, !dbg !3717
  %49 = load i32, ptr addrspace(271) %48, align 8, !dbg !3717
  %50 = icmp eq i32 %49, 0, !dbg !3718
  br i1 %50, label %85, label %51, !dbg !3719

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2816, !dbg !3720
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !3722
    #dbg_value(ptr addrspace(271) %53, !3664, !DIExpression(), !3675)
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !3723
  %55 = and i32 %54, 2, !dbg !3725
  %56 = icmp eq i32 %55, 0, !dbg !3726
  br i1 %56, label %85, label %57, !dbg !3727

57:                                               ; preds = %51
  switch i32 %9, label %64 [
    i32 0, label %58
    i32 1, label %61
  ], !dbg !3728

58:                                               ; preds = %57
  %59 = and i32 %54, 3145728, !dbg !3731
  %60 = icmp eq i32 %59, 0, !dbg !3731
  br i1 %60, label %80, label %85, !dbg !3731

61:                                               ; preds = %57
  %62 = and i32 %54, 1048576, !dbg !3734
  %63 = icmp eq i32 %62, 0, !dbg !3738
  br i1 %63, label %85, label %80, !dbg !3739

64:                                               ; preds = %57
  %65 = and i32 %54, 2097152, !dbg !3740
  %66 = icmp eq i32 %65, 0, !dbg !3742
  br i1 %66, label %85, label %67, !dbg !3743

67:                                               ; preds = %64
  %68 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !3744
  %69 = icmp eq i32 %68, 0, !dbg !3747
  br i1 %69, label %72, label %70, !dbg !3748

70:                                               ; preds = %67
  %71 = tail call i32 @Port_ViewOwnObj(i32 noundef %1) #12, !dbg !3749
  br label %72, !dbg !3744

72:                                               ; preds = %67, %70
  %73 = phi i32 [ %71, %70 ], [ %1, %67 ], !dbg !3744
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !3750
  %75 = load i32, ptr addrspace(271) %74, align 8, !dbg !3750
  %76 = icmp eq i32 %73, %75, !dbg !3751
  br i1 %76, label %77, label %80, !dbg !3752

77:                                               ; preds = %72
  %78 = load i32, ptr addrspace(271) %23, align 8, !dbg !3753
  %79 = icmp eq i32 %78, 0, !dbg !3754
  br i1 %79, label %85, label %80, !dbg !3755

80:                                               ; preds = %72, %77, %61, %58
  %81 = load i32, ptr %6, align 4, !dbg !3756
  %82 = add nsw i32 %81, 1, !dbg !3756
  store i32 %82, ptr %6, align 4, !dbg !3756
  %83 = sext i32 %81 to i64, !dbg !3756
  %84 = getelementptr inbounds ptr addrspace(271), ptr %0, i64 %83, !dbg !3756
  store ptr addrspace(271) %23, ptr %84, align 4, !dbg !3756
  br label %85, !dbg !3757

85:                                               ; preds = %80, %27, %31, %35, %16, %77, %43, %47, %58, %64, %61, %51
  %86 = phi ptr addrspace(271) [ %18, %58 ], [ %23, %77 ], [ %18, %35 ], [ %18, %31 ], [ %18, %61 ], [ %18, %43 ], [ %18, %27 ], [ %18, %64 ], [ %18, %51 ], [ %18, %47 ], [ %18, %16 ], [ %18, %80 ], !dbg !3675
    #dbg_value(ptr addrspace(271) %86, !3660, !DIExpression(), !3675)
  %87 = tail call ptr @List_GetNext(ptr noundef %19) #12, !dbg !3757
    #dbg_value(ptr addrspace(271) poison, !3661, !DIExpression(), !3675)
  %88 = addrspacecast ptr %87 to ptr addrspace(271), !dbg !3684
    #dbg_value(ptr addrspace(271) %88, !3661, !DIExpression(), !3675)
  %89 = icmp eq ptr addrspace(271) %88, null, !dbg !3758
  br i1 %89, label %90, label %16, !dbg !3759, !llvm.loop !3760

90:                                               ; preds = %85, %7
  %91 = phi ptr addrspace(271) [ %8, %7 ], [ %86, %85 ], !dbg !3763
  %92 = add nuw nsw i32 %9, 1, !dbg !3764
    #dbg_value(ptr addrspace(271) %91, !3660, !DIExpression(), !3675)
    #dbg_value(i32 %92, !3665, !DIExpression(), !3675)
  %93 = icmp eq i32 %92, 3, !dbg !3765
  br i1 %93, label %94, label %7, !dbg !3766, !llvm.loop !3767

94:                                               ; preds = %90
  %95 = icmp eq ptr addrspace(271) %91, null, !dbg !3770
  br i1 %95, label %101, label %96, !dbg !3772

96:                                               ; preds = %94
  %97 = load i32, ptr %6, align 4, !dbg !3773
  %98 = add nsw i32 %97, 1, !dbg !3775
  store i32 %98, ptr %6, align 4, !dbg !3776
  %99 = sext i32 %97 to i64, !dbg !3777
  %100 = getelementptr inbounds ptr addrspace(271), ptr %0, i64 %99, !dbg !3777
  store ptr addrspace(271) %91, ptr %100, align 4, !dbg !3778
  br label %101, !dbg !3779

101:                                              ; preds = %96, %94
  ret void, !dbg !3780
}

; Function Attrs: noimplicitfloat
declare !dbg !3781 dso_local ptr @Port_StoryGenkiDrawObject(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #7

; Function Attrs: noimplicitfloat
declare !dbg !3784 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3785 dso_local i32 @Port_ViewOwnObj(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_UpdateAll() local_unnamed_addr #1 !dbg !3786 {
  %1 = alloca %struct.BtlObjVec, align 8, !DIAssignID !3796
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3797
    #dbg_assign(i1 poison, !3788, !DIExpression(), !3797, ptr %2, !DIExpression(), !3798)
  %3 = alloca %struct.BtlObjVec, align 8, !DIAssignID !3799
    #dbg_assign(i1 poison, !3792, !DIExpression(), !3799, ptr %3, !DIExpression(), !3800)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3801
  %4 = tail call ptr @Battle_GetWork() #12, !dbg !3802
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !3804
  %6 = load i64, ptr %5, align 8, !dbg !3804
  %7 = and i64 %6, 256, !dbg !3805
  %8 = icmp eq i64 %7, 0, !dbg !3806
  br i1 %8, label %9, label %86, !dbg !3807

9:                                                ; preds = %0
  %10 = tail call i32 @BtlStage_IsReady() #12, !dbg !3808
  %11 = icmp eq i32 %10, 0, !dbg !3809
  br i1 %11, label %39, label %12, !dbg !3810

12:                                               ; preds = %9
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3811
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %3, ptr noundef nonnull align 8 dereferenceable(16) @__const.BtlObj_UpdateAll.color, i64 16, i1 false), !dbg !3812, !DIAssignID !3813
    #dbg_assign(i1 poison, !3792, !DIExpression(), !3813, ptr %3, !DIExpression(), !3800)
  call void @BtlStage_GetLightVecB(ptr noundef nonnull %2) #12, !dbg !3814
  %13 = call ptr @BtlStage_GetLightColors() #12, !dbg !3815
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !3816
    #dbg_value(ptr addrspace(271) %14, !3795, !DIExpression(), !3800)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3817
  br i1 %15, label %29, label %16, !dbg !3819

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !3820
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !3820
  %19 = uitofp i8 %18 to float, !dbg !3820
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 9, !dbg !3822
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !3822
  %22 = uitofp i8 %21 to float, !dbg !3822
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 10, !dbg !3823
  %24 = load i8, ptr addrspace(271) %23, align 1, !dbg !3823
  %25 = uitofp i8 %24 to float, !dbg !3823
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 11, !dbg !3824
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !3824
  %28 = uitofp i8 %27 to float, !dbg !3824
  call void @Vec4_Set(ptr noundef nonnull %3, float noundef %19, float noundef %22, float noundef %25, float noundef %28) #12, !dbg !3825
  br label %29, !dbg !3826

29:                                               ; preds = %16, %12
    #dbg_assign(i1 poison, !710, !DIExpression(), !3796, ptr %1, !DIExpression(), !3827)
    #dbg_value(ptr %2, !716, !DIExpression(), !3827)
  %30 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !3829
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 660976, !dbg !3831
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !3832
    #dbg_value(ptr addrspace(271) %31, !717, !DIExpression(), !3827)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !3833
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %1, ptr noundef nonnull align 8 dereferenceable(16) @__const.BtlObjLight_SetDir.eye, i64 16, i1 false), !dbg !3834, !DIAssignID !3835
    #dbg_assign(i1 poison, !710, !DIExpression(), !3835, ptr %1, !DIExpression(), !3827)
  call void @Vec4_Copy(ptr noundef %32, ptr noundef nonnull %2) #12, !dbg !3836
  call void @Vec3_Normalize(ptr noundef %32, ptr noundef %32) #12, !dbg !3837
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 660992, !dbg !3838
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !3839
  call void @Vec4_Copy(ptr noundef %34, ptr noundef %32) #12, !dbg !3840
  call void @Vec4_Add(ptr noundef %34, ptr noundef %34, ptr noundef nonnull %1) #12, !dbg !3841
  call void @Vec3_Scale(ptr noundef %34, ptr noundef %34, float noundef 5.000000e-01) #12, !dbg !3842
  call void @Vec3_Normalize(ptr noundef %34, ptr noundef %34) #12, !dbg !3843
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !3844
    #dbg_value(ptr %3, !744, !DIExpression(), !3845)
    #dbg_value(ptr %3, !747, !DIExpression(), !3847)
  %35 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !3848
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 660976, !dbg !3850
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !3851
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 32, !dbg !3852
    #dbg_value(ptr %38, !749, !DIExpression(), !3847)
  call void @Vec4_Copy(ptr noundef nonnull %38, ptr noundef nonnull %3) #12, !dbg !3853
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3854
  br label %39, !dbg !3855

39:                                               ; preds = %29, %9
  %40 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !3856
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !3859
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 184332, !dbg !3860
  %43 = call ptr @List_GetHead(ptr noundef nonnull %42) #12, !dbg !3861
    #dbg_value(ptr addrspace(271) poison, !3789, !DIExpression(), !3798)
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !3798
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !3862
  br i1 %45, label %72, label %46, !dbg !3864

46:                                               ; preds = %39, %68
  %47 = phi ptr addrspace(271) [ %70, %68 ], [ %44, %39 ]
  %48 = phi ptr [ %69, %68 ], [ %43, %39 ]
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 16, !dbg !3865
    #dbg_value(ptr addrspace(271) %49, !3790, !DIExpression(), !3798)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 20, !dbg !3867
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !3867
  %52 = icmp eq i32 %51, 0, !dbg !3869
  br i1 %52, label %68, label %53, !dbg !3870

53:                                               ; preds = %46
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 24, !dbg !3871
  %55 = load i32, ptr addrspace(271) %54, align 8, !dbg !3871
  %56 = icmp eq i32 %55, 0, !dbg !3872
  br i1 %56, label %68, label %57, !dbg !3873

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 2640, !dbg !3874
    #dbg_value(ptr addrspace(271) %58, !3791, !DIExpression(), !3798)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 2644, !dbg !3876
  store i32 0, ptr addrspace(271) %59, align 4, !dbg !3877
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 3200, !dbg !3878
  %61 = load i32, ptr addrspace(271) %60, align 8, !dbg !3878
  %62 = icmp eq i32 %61, 0, !dbg !3880
  br i1 %62, label %63, label %65, !dbg !3881

63:                                               ; preds = %57
  %64 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !3882
  call void @BtlObj_SaveNodePositions(ptr noundef %64, i32 noundef 0) #12, !dbg !3884
  call void @BtlObjAnim_Step(ptr noundef %64) #12, !dbg !3885
  call void @BtlObjAnim_SamplePose(ptr noundef %64) #12, !dbg !3886
  call void @BtlObjAnim_UpdateEvents(ptr noundef %64) #12, !dbg !3887
  call void @BtlObjPose_CalcMatrices(ptr noundef %64) #12, !dbg !3888
  call void @BtlObj_UpdateChains(ptr noundef %64) #12, !dbg !3889
  call void @BtlObjPose_CalcMatrices(ptr noundef %64) #12, !dbg !3890
  br label %65, !dbg !3891

65:                                               ; preds = %57, %63
  %66 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !3892
  %67 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !3893
  call void @BtlObj_UpdateBounds(ptr noundef %66, ptr noundef %67) #14, !dbg !3894
  call void @BtlObj_UpdateFace(ptr noundef %66) #12, !dbg !3895
  call void @BtlObjFlash_Step(ptr noundef %66) #12, !dbg !3896
  call void @BtlObjFade_Step(ptr noundef %66) #12, !dbg !3897
  call void @ObjShadow_Update(ptr noundef %66) #12, !dbg !3898
  call void @BtlObj_UpdateAlpha(ptr noundef %66) #14, !dbg !3899
  br label %68, !dbg !3900

68:                                               ; preds = %46, %53, %65
  %69 = call ptr @List_GetNext(ptr noundef %48) #12, !dbg !3901
    #dbg_value(ptr addrspace(271) poison, !3789, !DIExpression(), !3798)
  %70 = addrspacecast ptr %69 to ptr addrspace(271), !dbg !3798
    #dbg_value(ptr addrspace(271) %70, !3789, !DIExpression(), !3798)
  %71 = icmp eq ptr addrspace(271) %70, null, !dbg !3902
  br i1 %71, label %72, label %46, !dbg !3903, !llvm.loop !3904

72:                                               ; preds = %68, %39
  %73 = load i32, ptr @sStoryForearmObj, align 4, !dbg !3907
  %74 = icmp slt i32 %73, 0, !dbg !3912
  br i1 %74, label %86, label %75, !dbg !3913

75:                                               ; preds = %72
  %76 = call i32 @Port_StoryTienArmSceneActive() #12, !dbg !3914
  %77 = icmp eq i32 %76, 0, !dbg !3916
  br i1 %77, label %78, label %85, !dbg !3917

78:                                               ; preds = %75
  call void @Port_StoryDetachedClear() #12, !dbg !3918
  %79 = load i32, ptr @sStoryForearmObj, align 4, !dbg !3920
  %80 = call i32 @BtlObj_Destroy(i32 noundef %79) #14, !dbg !3921
  store i32 -1, ptr @sStoryForearmObj, align 4, !dbg !3922
  %81 = load i32, ptr @sStoryForearmRes, align 4, !dbg !3923
  %82 = icmp sgt i32 %81, -1, !dbg !3925
  br i1 %82, label %83, label %84, !dbg !3926

83:                                               ; preds = %78
  call void @BtlRes_Free(i32 noundef %81) #14, !dbg !3927
  br label %84, !dbg !3927

84:                                               ; preds = %83, %78
  store i32 -1, ptr @sStoryForearmRes, align 4, !dbg !3928
  br label %86, !dbg !3929

85:                                               ; preds = %75
  call void @Port_StoryDetachedMove() #12, !dbg !3930
  br label %86, !dbg !3931

86:                                               ; preds = %85, %84, %72, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3932
  ret void, !dbg !3933
}

; Function Attrs: noimplicitfloat
declare !dbg !3934 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3935 dso_local void @BtlStage_GetLightVecB(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3936 dso_local ptr @BtlStage_GetLightColors() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3939 dso_local void @BtlObj_SaveNodePositions(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3942 dso_local void @BtlObjAnim_Step(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3943 dso_local void @BtlObjAnim_SamplePose(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3944 dso_local void @BtlObjAnim_UpdateEvents(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3945 dso_local void @BtlObjPose_CalcMatrices(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3946 dso_local void @BtlObj_UpdateChains(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3947 dso_local void @BtlObj_UpdateFace(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3948 dso_local void @BtlObjFlash_Step(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3949 dso_local void @BtlObjFade_Step(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3950 dso_local void @ObjShadow_Update(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryDetachedStep() local_unnamed_addr #1 !dbg !3909 {
  %1 = load i32, ptr @sStoryForearmObj, align 4, !dbg !3951
  %2 = icmp slt i32 %1, 0, !dbg !3952
  br i1 %2, label %14, label %3, !dbg !3953

3:                                                ; preds = %0
  %4 = tail call i32 @Port_StoryTienArmSceneActive() #12, !dbg !3954
  %5 = icmp eq i32 %4, 0, !dbg !3955
  br i1 %5, label %6, label %13, !dbg !3956

6:                                                ; preds = %3
  tail call void @Port_StoryDetachedClear() #12, !dbg !3957
  %7 = load i32, ptr @sStoryForearmObj, align 4, !dbg !3958
  %8 = tail call i32 @BtlObj_Destroy(i32 noundef %7) #14, !dbg !3959
  store i32 -1, ptr @sStoryForearmObj, align 4, !dbg !3960
  %9 = load i32, ptr @sStoryForearmRes, align 4, !dbg !3961
  %10 = icmp sgt i32 %9, -1, !dbg !3962
  br i1 %10, label %11, label %12, !dbg !3963

11:                                               ; preds = %6
  tail call void @BtlRes_Free(i32 noundef %9) #14, !dbg !3964
  br label %12, !dbg !3964

12:                                               ; preds = %11, %6
  store i32 -1, ptr @sStoryForearmRes, align 4, !dbg !3965
  br label %14, !dbg !3966

13:                                               ; preds = %3
  tail call void @Port_StoryDetachedMove() #12, !dbg !3967
  br label %14, !dbg !3968

14:                                               ; preds = %0, %13, %12
  ret void, !dbg !3969
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_UpdateVisibility(i32 noundef %0) local_unnamed_addr #1 !dbg !3970 {
    #dbg_value(i32 %0, !3972, !DIExpression(), !3981)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !3982
    #dbg_value(ptr addrspace(271) poison, !3973, !DIExpression(), !3981)
  %3 = tail call ptr @Battle_GetWork() #12, !dbg !3984
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 6640, !dbg !3986
  %5 = load i64, ptr %4, align 8, !dbg !3986
  %6 = and i64 %5, 256, !dbg !3987
  %7 = icmp eq i64 %6, 0, !dbg !3988
  br i1 %7, label %8, label %45, !dbg !3989

8:                                                ; preds = %1
    #dbg_value(ptr addrspace(271) %2, !3973, !DIExpression(DW_OP_plus_uconst, 661040, DW_OP_stack_value), !3981)
  %9 = icmp eq i32 %0, 1, !dbg !3990
  %10 = zext i1 %9 to i32, !dbg !3991
    #dbg_value(i32 %10, !3977, !DIExpression(), !3981)
  %11 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !3992
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661052, !dbg !3993
  %13 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %12, i32 %10, !dbg !3994
  store ptr addrspace(271) %11, ptr addrspace(271) %13, align 4, !dbg !3995
  %14 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !3996
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !3999
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 184332, !dbg !4000
  %17 = tail call ptr @List_GetHead(ptr noundef nonnull %16) #12, !dbg !4001
    #dbg_value(ptr addrspace(271) poison, !3974, !DIExpression(), !3981)
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !3981
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !4002
  br i1 %19, label %40, label %20, !dbg !4004

20:                                               ; preds = %8, %36
  %21 = phi ptr addrspace(271) [ %38, %36 ], [ %18, %8 ]
  %22 = phi ptr [ %37, %36 ], [ %17, %8 ]
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !4005
    #dbg_value(ptr addrspace(271) %23, !3975, !DIExpression(), !3981)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !4007
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !4007
  %26 = icmp eq i32 %25, 0, !dbg !4009
  br i1 %26, label %36, label %27, !dbg !4010

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 24, !dbg !4011
  %29 = load i32, ptr addrspace(271) %28, align 8, !dbg !4011
  %30 = icmp eq i32 %29, 0, !dbg !4012
  br i1 %30, label %36, label %31, !dbg !4013

31:                                               ; preds = %27
    #dbg_value(ptr addrspace(271) %21, !3976, !DIExpression(DW_OP_plus_uconst, 2640, DW_OP_stack_value), !3981)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2656, !dbg !4014
  %33 = getelementptr inbounds nuw %struct.BtlObjView, ptr addrspace(271) %32, i32 %10, !dbg !4016
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2816, !dbg !4017
  store ptr addrspace(271) %33, ptr addrspace(271) %34, align 4, !dbg !4018
  %35 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !4019
  tail call void @BtlObj_UpdateView(ptr noundef %35) #14, !dbg !4020
  br label %36, !dbg !4021

36:                                               ; preds = %20, %27, %31
  %37 = tail call ptr @List_GetNext(ptr noundef %22) #12, !dbg !4022
    #dbg_value(ptr addrspace(271) poison, !3974, !DIExpression(), !3981)
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !3981
    #dbg_value(ptr addrspace(271) %38, !3974, !DIExpression(), !3981)
  %39 = icmp eq ptr addrspace(271) %38, null, !dbg !4023
  br i1 %39, label %40, label %20, !dbg !4024, !llvm.loop !4025

40:                                               ; preds = %36, %8
    #dbg_value(i32 %10, !3978, !DIExpression(), !4028)
    #dbg_value(i32 %10, !632, !DIExpression(), !4029)
  %41 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4031
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 661060, !dbg !4032
  %43 = getelementptr inbounds nuw %struct.BtlObjDrawList, ptr addrspace(271) %42, i32 %10, !dbg !4033
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !4034
    #dbg_value(ptr %44, !3980, !DIExpression(), !4028)
  tail call void @BtlObj_BuildDrawList(ptr noundef %44, i32 noundef %10) #14, !dbg !4035
  br label %45, !dbg !4036

45:                                               ; preds = %1, %40
  ret void, !dbg !4037
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_FinishVisibility(i32 noundef %0) local_unnamed_addr #1 !dbg !4038 {
    #dbg_value(i32 %0, !4040, !DIExpression(), !4047)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4048
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661040, !dbg !4050
    #dbg_value(ptr addrspace(271) %3, !4041, !DIExpression(), !4047)
  %4 = tail call ptr @Battle_GetWork() #12, !dbg !4051
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !4053
  %6 = load i64, ptr %5, align 8, !dbg !4053
  %7 = and i64 %6, 256, !dbg !4054
  %8 = icmp eq i64 %7, 0, !dbg !4055
  br i1 %8, label %9, label %49, !dbg !4056

9:                                                ; preds = %1
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !4057
  %10 = icmp eq i32 %0, 0, !dbg !4058
  %11 = select i1 %10, i32 1, i32 2, !dbg !4059
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661048, !dbg !4060
  store i32 %11, ptr addrspace(271) %12, align 4, !dbg !4061
    #dbg_value(i32 0, !4046, !DIExpression(), !4047)
  br label %13, !dbg !4062

13:                                               ; preds = %9, %44
  %14 = phi i32 [ %45, %44 ], [ 0, %9 ]
    #dbg_value(i32 %14, !4046, !DIExpression(), !4047)
  %15 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4063
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4068
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 184332, !dbg !4069
  %18 = tail call ptr @List_GetHead(ptr noundef nonnull %17) #12, !dbg !4070
    #dbg_value(ptr addrspace(271) poison, !4042, !DIExpression(), !4047)
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !4071
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !4072
  br i1 %20, label %44, label %21, !dbg !4074

21:                                               ; preds = %13, %40
  %22 = phi ptr addrspace(271) [ %42, %40 ], [ %19, %13 ]
  %23 = phi ptr [ %41, %40 ], [ %18, %13 ]
    #dbg_value(ptr addrspace(271) %22, !4043, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !4047)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 20, !dbg !4075
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !4075
  %26 = icmp eq i32 %25, 0, !dbg !4078
  br i1 %26, label %40, label %27, !dbg !4079

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 24, !dbg !4080
  %29 = load i32, ptr addrspace(271) %28, align 8, !dbg !4080
  %30 = icmp eq i32 %29, 0, !dbg !4081
  br i1 %30, label %40, label %31, !dbg !4082

31:                                               ; preds = %27
    #dbg_value(ptr addrspace(271) %22, !4044, !DIExpression(DW_OP_plus_uconst, 2640, DW_OP_stack_value), !4047)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 2656, !dbg !4083
  %33 = getelementptr inbounds nuw %struct.BtlObjView, ptr addrspace(271) %32, i32 %14, !dbg !4085
    #dbg_value(ptr addrspace(271) %33, !4045, !DIExpression(), !4047)
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !4086
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 2644, !dbg !4087
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !4088
  %37 = or i32 %36, %34, !dbg !4089
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !4090
  %38 = load i32, ptr addrspace(271) %3, align 4, !dbg !4091
  %39 = or i32 %38, %34, !dbg !4092
  store i32 %39, ptr addrspace(271) %3, align 4, !dbg !4093
  br label %40, !dbg !4094

40:                                               ; preds = %21, %27, %31
  %41 = tail call ptr @List_GetNext(ptr noundef %23) #12, !dbg !4095
    #dbg_value(ptr addrspace(271) poison, !4042, !DIExpression(), !4047)
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !4071
    #dbg_value(ptr addrspace(271) %42, !4042, !DIExpression(), !4047)
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !4096
  br i1 %43, label %44, label %21, !dbg !4097, !llvm.loop !4098

44:                                               ; preds = %40, %13
  %45 = add nuw nsw i32 %14, 1, !dbg !4101
    #dbg_value(i32 %45, !4046, !DIExpression(), !4047)
  %46 = load i32, ptr addrspace(271) %12, align 4, !dbg !4102
  %47 = icmp slt i32 %45, %46, !dbg !4103
  br i1 %47, label %13, label %48, !dbg !4104, !llvm.loop !4105

48:                                               ; preds = %44
  tail call void @BtlObj_UploadAlphaTable() #14, !dbg !4107
  br label %49, !dbg !4108

49:                                               ; preds = %1, %48
  ret void, !dbg !4109
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_UploadAlphaTable() local_unnamed_addr #1 !dbg !4110 {
  %1 = alloca [256 x i8], align 16, !DIAssignID !4118
    #dbg_assign(i1 poison, !4112, !DIExpression(), !4118, ptr %1, !DIExpression(), !4119)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !4120
  %2 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 256) #12, !dbg !4121
  %3 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4122
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4125
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 184332, !dbg !4126
  %6 = call ptr @List_GetHead(ptr noundef nonnull %5) #12, !dbg !4127
    #dbg_value(ptr addrspace(271) poison, !4116, !DIExpression(), !4119)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4119
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !4128
  br i1 %8, label %26, label %9, !dbg !4130

9:                                                ; preds = %0, %22
  %10 = phi ptr addrspace(271) [ %24, %22 ], [ %7, %0 ]
  %11 = phi ptr [ %23, %22 ], [ %6, %0 ]
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !4131
    #dbg_value(ptr addrspace(271) %12, !4117, !DIExpression(), !4119)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !4133
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !4133
  %15 = icmp eq i32 %14, 0, !dbg !4135
  br i1 %15, label %22, label %16, !dbg !4136

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !4137
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !4137
  %19 = icmp eq i32 %18, 0, !dbg !4138
  br i1 %19, label %22, label %20, !dbg !4139

20:                                               ; preds = %16
  %21 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4140
  call void @BtlObj_FillAlphaRow(ptr noundef nonnull %1, ptr noundef %21) #14, !dbg !4142
  br label %22, !dbg !4143

22:                                               ; preds = %9, %16, %20
  %23 = call ptr @List_GetNext(ptr noundef %11) #12, !dbg !4144
    #dbg_value(ptr addrspace(271) poison, !4116, !DIExpression(), !4119)
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !4119
    #dbg_value(ptr addrspace(271) %24, !4116, !DIExpression(), !4119)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !4145
  br i1 %25, label %26, label %9, !dbg !4146, !llvm.loop !4147

26:                                               ; preds = %22, %0
  call void @ObjGlow_SetAlphaTable(ptr noundef nonnull %1) #12, !dbg !4150
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !4151
  ret void, !dbg !4152
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_FillAlphaRow(ptr noundef writeonly captures(none) %0, ptr noundef %1) local_unnamed_addr #1 !dbg !4153 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4173
    #dbg_assign(i1 poison, !4165, !DIExpression(), !4173, ptr %3, !DIExpression(), !4174)
    #dbg_value(ptr %0, !4157, !DIExpression(), !4175)
    #dbg_value(ptr %1, !4158, !DIExpression(), !4175)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 2624, !dbg !4176
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !4177
    #dbg_value(ptr addrspace(271) %5, !4159, !DIExpression(), !4175)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !4178
  %7 = load ptr addrspace(271), ptr %6, align 8, !dbg !4178
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !4179
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !4179
  %10 = mul nsw i32 %9, 15, !dbg !4180
    #dbg_value(i32 %10, !4160, !DIExpression(), !4175)
    #dbg_value(ptr addrspace(271) poison, !4162, !DIExpression(), !4175)
  %11 = tail call ptr @Port_StoryGenkiRenderSource(ptr noundef %1) #12, !dbg !4181
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !4182
    #dbg_value(ptr addrspace(271) %12, !4163, !DIExpression(), !4183)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !4184
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 2624
  %15 = select i1 %13, ptr %1, ptr %11, !dbg !4186
  %16 = select i1 %13, ptr addrspace(271) %5, ptr addrspace(271) %14, !dbg !4186
    #dbg_value(ptr addrspace(271) %16, !4159, !DIExpression(), !4175)
    #dbg_value(ptr addrspace(271) poison, !4162, !DIExpression(), !4175)
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !4187
  %18 = and i32 %17, 524288, !dbg !4188
  %19 = icmp eq i32 %18, 0, !dbg !4189
  br i1 %19, label %51, label %20, !dbg !4190

20:                                               ; preds = %2
  %21 = sext i32 %10 to i64, !dbg !4191
    #dbg_value(i64 0, !4161, !DIExpression(), !4175)
  %22 = getelementptr inbounds i8, ptr %0, i64 %21, !dbg !4193
  store i8 -1, ptr %22, align 1, !dbg !4196
    #dbg_value(i64 1, !4161, !DIExpression(), !4175)
  %23 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %24 = getelementptr i8, ptr %23, i64 1, !dbg !4193
  store i8 -1, ptr %24, align 1, !dbg !4197
    #dbg_value(i64 2, !4161, !DIExpression(), !4175)
  %25 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %26 = getelementptr i8, ptr %25, i64 2, !dbg !4193
  store i8 -1, ptr %26, align 1, !dbg !4198
    #dbg_value(i64 3, !4161, !DIExpression(), !4175)
  %27 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %28 = getelementptr i8, ptr %27, i64 3, !dbg !4193
  store i8 -1, ptr %28, align 1, !dbg !4199
    #dbg_value(i64 4, !4161, !DIExpression(), !4175)
  %29 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %30 = getelementptr i8, ptr %29, i64 4, !dbg !4193
  store i8 -1, ptr %30, align 1, !dbg !4200
    #dbg_value(i64 5, !4161, !DIExpression(), !4175)
  %31 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %32 = getelementptr i8, ptr %31, i64 5, !dbg !4193
  store i8 -1, ptr %32, align 1, !dbg !4201
    #dbg_value(i64 6, !4161, !DIExpression(), !4175)
  %33 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %34 = getelementptr i8, ptr %33, i64 6, !dbg !4193
  store i8 -1, ptr %34, align 1, !dbg !4202
    #dbg_value(i64 7, !4161, !DIExpression(), !4175)
  %35 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %36 = getelementptr i8, ptr %35, i64 7, !dbg !4193
  store i8 -1, ptr %36, align 1, !dbg !4203
    #dbg_value(i64 8, !4161, !DIExpression(), !4175)
  %37 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %38 = getelementptr i8, ptr %37, i64 8, !dbg !4193
  store i8 -1, ptr %38, align 1, !dbg !4204
    #dbg_value(i64 9, !4161, !DIExpression(), !4175)
  %39 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %40 = getelementptr i8, ptr %39, i64 9, !dbg !4193
  store i8 -1, ptr %40, align 1, !dbg !4205
    #dbg_value(i64 10, !4161, !DIExpression(), !4175)
  %41 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %42 = getelementptr i8, ptr %41, i64 10, !dbg !4193
  store i8 -1, ptr %42, align 1, !dbg !4206
    #dbg_value(i64 11, !4161, !DIExpression(), !4175)
  %43 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %44 = getelementptr i8, ptr %43, i64 11, !dbg !4193
  store i8 -1, ptr %44, align 1, !dbg !4207
    #dbg_value(i64 12, !4161, !DIExpression(), !4175)
  %45 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %46 = getelementptr i8, ptr %45, i64 12, !dbg !4193
  store i8 -1, ptr %46, align 1, !dbg !4208
    #dbg_value(i64 13, !4161, !DIExpression(), !4175)
  %47 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %48 = getelementptr i8, ptr %47, i64 13, !dbg !4193
  store i8 -1, ptr %48, align 1, !dbg !4209
    #dbg_value(i64 14, !4161, !DIExpression(), !4175)
  %49 = getelementptr i8, ptr %0, i64 %21, !dbg !4193
  %50 = getelementptr i8, ptr %49, i64 14, !dbg !4193
  store i8 -1, ptr %50, align 1, !dbg !4210
    #dbg_value(i64 15, !4161, !DIExpression(), !4175)
  br label %188, !dbg !4211

51:                                               ; preds = %2
  %52 = and i32 %17, 262144, !dbg !4212
  %53 = icmp eq i32 %52, 0, !dbg !4213
  br i1 %53, label %89, label %54, !dbg !4214

54:                                               ; preds = %51
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4215
  call void @BtlObjFade_Get(ptr noundef %15, ptr noundef nonnull %3) #12, !dbg !4216
  %55 = load float, ptr %3, align 4, !dbg !4217
  %56 = fmul float %55, 1.280000e+02, !dbg !4218
  %57 = fptoui float %56 to i32, !dbg !4219
  %58 = trunc i32 %57 to i8, !dbg !4220
    #dbg_value(i8 %58, !4169, !DIExpression(), !4174)
    #dbg_value(i32 0, !4161, !DIExpression(), !4175)
  %59 = sext i32 %10 to i64, !dbg !4221
    #dbg_value(i64 0, !4161, !DIExpression(), !4175)
  %60 = getelementptr inbounds i8, ptr %0, i64 %59, !dbg !4222
  store i8 %58, ptr %60, align 1, !dbg !4225
    #dbg_value(i64 1, !4161, !DIExpression(), !4175)
  %61 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %62 = getelementptr i8, ptr %61, i64 1, !dbg !4222
  store i8 %58, ptr %62, align 1, !dbg !4226
    #dbg_value(i64 2, !4161, !DIExpression(), !4175)
  %63 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %64 = getelementptr i8, ptr %63, i64 2, !dbg !4222
  store i8 %58, ptr %64, align 1, !dbg !4227
    #dbg_value(i64 3, !4161, !DIExpression(), !4175)
  %65 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %66 = getelementptr i8, ptr %65, i64 3, !dbg !4222
  store i8 %58, ptr %66, align 1, !dbg !4228
    #dbg_value(i64 4, !4161, !DIExpression(), !4175)
  %67 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %68 = getelementptr i8, ptr %67, i64 4, !dbg !4222
  store i8 %58, ptr %68, align 1, !dbg !4229
    #dbg_value(i64 5, !4161, !DIExpression(), !4175)
  %69 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %70 = getelementptr i8, ptr %69, i64 5, !dbg !4222
  store i8 %58, ptr %70, align 1, !dbg !4230
    #dbg_value(i64 6, !4161, !DIExpression(), !4175)
  %71 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %72 = getelementptr i8, ptr %71, i64 6, !dbg !4222
  store i8 %58, ptr %72, align 1, !dbg !4231
    #dbg_value(i64 7, !4161, !DIExpression(), !4175)
  %73 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %74 = getelementptr i8, ptr %73, i64 7, !dbg !4222
  store i8 %58, ptr %74, align 1, !dbg !4232
    #dbg_value(i64 8, !4161, !DIExpression(), !4175)
  %75 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %76 = getelementptr i8, ptr %75, i64 8, !dbg !4222
  store i8 %58, ptr %76, align 1, !dbg !4233
    #dbg_value(i64 9, !4161, !DIExpression(), !4175)
  %77 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %78 = getelementptr i8, ptr %77, i64 9, !dbg !4222
  store i8 %58, ptr %78, align 1, !dbg !4234
    #dbg_value(i64 10, !4161, !DIExpression(), !4175)
  %79 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %80 = getelementptr i8, ptr %79, i64 10, !dbg !4222
  store i8 %58, ptr %80, align 1, !dbg !4235
    #dbg_value(i64 11, !4161, !DIExpression(), !4175)
  %81 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %82 = getelementptr i8, ptr %81, i64 11, !dbg !4222
  store i8 %58, ptr %82, align 1, !dbg !4236
    #dbg_value(i64 12, !4161, !DIExpression(), !4175)
  %83 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %84 = getelementptr i8, ptr %83, i64 12, !dbg !4222
  store i8 %58, ptr %84, align 1, !dbg !4237
    #dbg_value(i64 13, !4161, !DIExpression(), !4175)
  %85 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %86 = getelementptr i8, ptr %85, i64 13, !dbg !4222
  store i8 %58, ptr %86, align 1, !dbg !4238
    #dbg_value(i64 14, !4161, !DIExpression(), !4175)
  %87 = getelementptr i8, ptr %0, i64 %59, !dbg !4222
  %88 = getelementptr i8, ptr %87, i64 14, !dbg !4222
  store i8 %58, ptr %88, align 1, !dbg !4239
    #dbg_value(i64 15, !4161, !DIExpression(), !4175)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4240
  br label %188, !dbg !4241

89:                                               ; preds = %51
  %90 = and i32 %17, 4194304, !dbg !4242
  %91 = icmp eq i32 %90, 0, !dbg !4243
  br i1 %91, label %92, label %153, !dbg !4244

92:                                               ; preds = %89
  %93 = getelementptr inbounds nuw i8, ptr %1, i64 2848
    #dbg_value(i32 0, !4161, !DIExpression(), !4175)
  %94 = sext i32 %10 to i64, !dbg !4245
    #dbg_value(i64 0, !4161, !DIExpression(), !4175)
  %95 = load i8, ptr %93, align 1, !dbg !4247
  %96 = getelementptr inbounds i8, ptr %0, i64 %94, !dbg !4250
  store i8 %95, ptr %96, align 1, !dbg !4251
    #dbg_value(i64 1, !4161, !DIExpression(), !4175)
  %97 = getelementptr inbounds nuw i8, ptr %1, i64 2849, !dbg !4252
  %98 = load i8, ptr %97, align 1, !dbg !4253
  %99 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %100 = getelementptr i8, ptr %99, i64 1, !dbg !4250
  store i8 %98, ptr %100, align 1, !dbg !4254
    #dbg_value(i64 2, !4161, !DIExpression(), !4175)
  %101 = getelementptr inbounds nuw i8, ptr %1, i64 2850, !dbg !4252
  %102 = load i8, ptr %101, align 1, !dbg !4255
  %103 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %104 = getelementptr i8, ptr %103, i64 2, !dbg !4250
  store i8 %102, ptr %104, align 1, !dbg !4256
    #dbg_value(i64 3, !4161, !DIExpression(), !4175)
  %105 = getelementptr inbounds nuw i8, ptr %1, i64 2851, !dbg !4252
  %106 = load i8, ptr %105, align 1, !dbg !4257
  %107 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %108 = getelementptr i8, ptr %107, i64 3, !dbg !4250
  store i8 %106, ptr %108, align 1, !dbg !4258
    #dbg_value(i64 4, !4161, !DIExpression(), !4175)
  %109 = getelementptr inbounds nuw i8, ptr %1, i64 2852, !dbg !4252
  %110 = load i8, ptr %109, align 1, !dbg !4259
  %111 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %112 = getelementptr i8, ptr %111, i64 4, !dbg !4250
  store i8 %110, ptr %112, align 1, !dbg !4260
    #dbg_value(i64 5, !4161, !DIExpression(), !4175)
  %113 = getelementptr inbounds nuw i8, ptr %1, i64 2853, !dbg !4252
  %114 = load i8, ptr %113, align 1, !dbg !4261
  %115 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %116 = getelementptr i8, ptr %115, i64 5, !dbg !4250
  store i8 %114, ptr %116, align 1, !dbg !4262
    #dbg_value(i64 6, !4161, !DIExpression(), !4175)
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 2854, !dbg !4252
  %118 = load i8, ptr %117, align 1, !dbg !4263
  %119 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %120 = getelementptr i8, ptr %119, i64 6, !dbg !4250
  store i8 %118, ptr %120, align 1, !dbg !4264
    #dbg_value(i64 7, !4161, !DIExpression(), !4175)
  %121 = getelementptr inbounds nuw i8, ptr %1, i64 2855, !dbg !4252
  %122 = load i8, ptr %121, align 1, !dbg !4265
  %123 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %124 = getelementptr i8, ptr %123, i64 7, !dbg !4250
  store i8 %122, ptr %124, align 1, !dbg !4266
    #dbg_value(i64 8, !4161, !DIExpression(), !4175)
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 2856, !dbg !4252
  %126 = load i8, ptr %125, align 1, !dbg !4267
  %127 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %128 = getelementptr i8, ptr %127, i64 8, !dbg !4250
  store i8 %126, ptr %128, align 1, !dbg !4268
    #dbg_value(i64 9, !4161, !DIExpression(), !4175)
  %129 = getelementptr inbounds nuw i8, ptr %1, i64 2857, !dbg !4252
  %130 = load i8, ptr %129, align 1, !dbg !4269
  %131 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %132 = getelementptr i8, ptr %131, i64 9, !dbg !4250
  store i8 %130, ptr %132, align 1, !dbg !4270
    #dbg_value(i64 10, !4161, !DIExpression(), !4175)
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 2858, !dbg !4252
  %134 = load i8, ptr %133, align 1, !dbg !4271
  %135 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %136 = getelementptr i8, ptr %135, i64 10, !dbg !4250
  store i8 %134, ptr %136, align 1, !dbg !4272
    #dbg_value(i64 11, !4161, !DIExpression(), !4175)
  %137 = getelementptr inbounds nuw i8, ptr %1, i64 2859, !dbg !4252
  %138 = load i8, ptr %137, align 1, !dbg !4273
  %139 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %140 = getelementptr i8, ptr %139, i64 11, !dbg !4250
  store i8 %138, ptr %140, align 1, !dbg !4274
    #dbg_value(i64 12, !4161, !DIExpression(), !4175)
  %141 = getelementptr inbounds nuw i8, ptr %1, i64 2860, !dbg !4252
  %142 = load i8, ptr %141, align 1, !dbg !4275
  %143 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %144 = getelementptr i8, ptr %143, i64 12, !dbg !4250
  store i8 %142, ptr %144, align 1, !dbg !4276
    #dbg_value(i64 13, !4161, !DIExpression(), !4175)
  %145 = getelementptr inbounds nuw i8, ptr %1, i64 2861, !dbg !4252
  %146 = load i8, ptr %145, align 1, !dbg !4277
  %147 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %148 = getelementptr i8, ptr %147, i64 13, !dbg !4250
  store i8 %146, ptr %148, align 1, !dbg !4278
    #dbg_value(i64 14, !4161, !DIExpression(), !4175)
  %149 = getelementptr inbounds nuw i8, ptr %1, i64 2862, !dbg !4252
  %150 = load i8, ptr %149, align 1, !dbg !4279
  %151 = getelementptr i8, ptr %0, i64 %94, !dbg !4250
  %152 = getelementptr i8, ptr %151, i64 14, !dbg !4250
  store i8 %150, ptr %152, align 1, !dbg !4280
    #dbg_value(i64 15, !4161, !DIExpression(), !4175)
  br label %188, !dbg !4211

153:                                              ; preds = %89
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 220, !dbg !4281
  %155 = load float, ptr addrspace(271) %154, align 4, !dbg !4282
  %156 = fptoui float %155 to i32, !dbg !4283
  %157 = trunc i32 %156 to i8, !dbg !4284
    #dbg_value(i8 %157, !4170, !DIExpression(), !4285)
    #dbg_value(i32 0, !4161, !DIExpression(), !4175)
  %158 = sext i32 %10 to i64, !dbg !4286
    #dbg_value(i64 0, !4161, !DIExpression(), !4175)
  %159 = getelementptr inbounds i8, ptr %0, i64 %158, !dbg !4287
  store i8 %157, ptr %159, align 1, !dbg !4290
    #dbg_value(i64 1, !4161, !DIExpression(), !4175)
  %160 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %161 = getelementptr i8, ptr %160, i64 1, !dbg !4287
  store i8 %157, ptr %161, align 1, !dbg !4291
    #dbg_value(i64 2, !4161, !DIExpression(), !4175)
  %162 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %163 = getelementptr i8, ptr %162, i64 2, !dbg !4287
  store i8 %157, ptr %163, align 1, !dbg !4292
    #dbg_value(i64 3, !4161, !DIExpression(), !4175)
  %164 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %165 = getelementptr i8, ptr %164, i64 3, !dbg !4287
  store i8 %157, ptr %165, align 1, !dbg !4293
    #dbg_value(i64 4, !4161, !DIExpression(), !4175)
  %166 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %167 = getelementptr i8, ptr %166, i64 4, !dbg !4287
  store i8 %157, ptr %167, align 1, !dbg !4294
    #dbg_value(i64 5, !4161, !DIExpression(), !4175)
  %168 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %169 = getelementptr i8, ptr %168, i64 5, !dbg !4287
  store i8 %157, ptr %169, align 1, !dbg !4295
    #dbg_value(i64 6, !4161, !DIExpression(), !4175)
  %170 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %171 = getelementptr i8, ptr %170, i64 6, !dbg !4287
  store i8 %157, ptr %171, align 1, !dbg !4296
    #dbg_value(i64 7, !4161, !DIExpression(), !4175)
  %172 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %173 = getelementptr i8, ptr %172, i64 7, !dbg !4287
  store i8 %157, ptr %173, align 1, !dbg !4297
    #dbg_value(i64 8, !4161, !DIExpression(), !4175)
  %174 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %175 = getelementptr i8, ptr %174, i64 8, !dbg !4287
  store i8 %157, ptr %175, align 1, !dbg !4298
    #dbg_value(i64 9, !4161, !DIExpression(), !4175)
  %176 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %177 = getelementptr i8, ptr %176, i64 9, !dbg !4287
  store i8 %157, ptr %177, align 1, !dbg !4299
    #dbg_value(i64 10, !4161, !DIExpression(), !4175)
  %178 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %179 = getelementptr i8, ptr %178, i64 10, !dbg !4287
  store i8 %157, ptr %179, align 1, !dbg !4300
    #dbg_value(i64 11, !4161, !DIExpression(), !4175)
  %180 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %181 = getelementptr i8, ptr %180, i64 11, !dbg !4287
  store i8 %157, ptr %181, align 1, !dbg !4301
    #dbg_value(i64 12, !4161, !DIExpression(), !4175)
  %182 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %183 = getelementptr i8, ptr %182, i64 12, !dbg !4287
  store i8 %157, ptr %183, align 1, !dbg !4302
    #dbg_value(i64 13, !4161, !DIExpression(), !4175)
  %184 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %185 = getelementptr i8, ptr %184, i64 13, !dbg !4287
  store i8 %157, ptr %185, align 1, !dbg !4303
    #dbg_value(i64 14, !4161, !DIExpression(), !4175)
  %186 = getelementptr i8, ptr %0, i64 %158, !dbg !4287
  %187 = getelementptr i8, ptr %186, i64 14, !dbg !4287
  store i8 %157, ptr %187, align 1, !dbg !4304
    #dbg_value(i64 15, !4161, !DIExpression(), !4175)
  br label %188, !dbg !4211

188:                                              ; preds = %20, %153, %92, %54
  ret void, !dbg !4211
}

; Function Attrs: noimplicitfloat
declare !dbg !4305 dso_local ptr @Port_StoryGenkiRenderSource(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4306 dso_local void @BtlObjFade_Get(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4309 dso_local void @ObjOutline_Init() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4310 dso_local void @ObjGlow_Init() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4311 dso_local void @GfxAlphaKey_Init() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4312 dso_local void @ObjOutline_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4313 dso_local void @ObjGlow_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4314 dso_local void @GfxAlphaKey_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlObj_BeginDraw() local_unnamed_addr #1 !dbg !4315 {
  tail call void @Dma_AddScissor(i32 noundef 0, i32 noundef 511, i32 noundef 0, i32 noundef 447) #12, !dbg !4316
  tail call void @GfxPost_CopyAlphaToDepth() #12, !dbg !4317
  tail call void @GfxAlphaKey_Draw() #12, !dbg !4318
  tail call void @ObjOutline_Draw() #12, !dbg !4319
  tail call void @ObjGlow_Draw() #12, !dbg !4320
  ret void, !dbg !4321
}

; Function Attrs: noimplicitfloat
declare !dbg !4322 dso_local void @Dma_AddScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4326 dso_local void @GfxPost_CopyAlphaToDepth() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4327 dso_local void @GfxAlphaKey_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4328 dso_local void @ObjOutline_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4329 dso_local void @ObjGlow_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4330 dso_local void @ObjGlow_SetAlphaTable(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlRes_AllocFixed() local_unnamed_addr #5 !dbg !1876 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4333
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661324, !dbg !4335
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !4336
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 1344, !dbg !4337
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !4338
    #dbg_value(i32 0, !1881, !DIExpression(), !4339)
    #dbg_value(ptr addrspace(271) %5, !1880, !DIExpression(), !4339)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !4340
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !4340
  %8 = and i32 %7, 1, !dbg !4341
  %9 = icmp eq i32 %8, 0, !dbg !4342
  br i1 %9, label %10, label %16, !dbg !4343

10:                                               ; preds = %16, %0
  %11 = phi ptr addrspace(271) [ %5, %0 ], [ %17, %16 ]
  %12 = phi i32 [ %7, %0 ], [ %19, %16 ], !dbg !4340
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 48
  %14 = or disjoint i32 %12, 1, !dbg !4344
  store i32 %14, ptr addrspace(271) %13, align 4, !dbg !4345
  %15 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4346
  br label %22, !dbg !4347

16:                                               ; preds = %0
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !4348
    #dbg_value(ptr addrspace(271) %17, !1880, !DIExpression(), !4339)
    #dbg_value(i32 1, !1881, !DIExpression(), !4339)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !4340
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !4340
  %20 = and i32 %19, 1, !dbg !4341
  %21 = icmp eq i32 %20, 0, !dbg !4349
  br i1 %21, label %10, label %22, !dbg !4350

22:                                               ; preds = %16, %10
  %23 = phi ptr [ %15, %10 ], [ null, %16 ], !dbg !4339
  ret ptr %23, !dbg !4351
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlRes_AllocSlot() local_unnamed_addr #5 !dbg !4352 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4356
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661324, !dbg !4358
    #dbg_value(i32 0, !4355, !DIExpression(), !4359)
    #dbg_value(ptr addrspace(271) %2, !4354, !DIExpression(), !4359)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661372, !dbg !4360
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !4360
  %5 = and i32 %4, 1, !dbg !4364
  %6 = icmp eq i32 %5, 0, !dbg !4365
  br i1 %6, label %7, label %13, !dbg !4366

7:                                                ; preds = %145, %139, %133, %127, %121, %115, %109, %103, %97, %91, %85, %79, %73, %67, %61, %55, %49, %43, %37, %31, %25, %19, %13, %0
  %8 = phi ptr addrspace(271) [ %2, %0 ], [ %14, %13 ], [ %20, %19 ], [ %26, %25 ], [ %32, %31 ], [ %38, %37 ], [ %44, %43 ], [ %50, %49 ], [ %56, %55 ], [ %62, %61 ], [ %68, %67 ], [ %74, %73 ], [ %80, %79 ], [ %86, %85 ], [ %92, %91 ], [ %98, %97 ], [ %104, %103 ], [ %110, %109 ], [ %116, %115 ], [ %122, %121 ], [ %128, %127 ], [ %134, %133 ], [ %140, %139 ], [ %146, %145 ]
  %9 = phi i32 [ %4, %0 ], [ %16, %13 ], [ %22, %19 ], [ %28, %25 ], [ %34, %31 ], [ %40, %37 ], [ %46, %43 ], [ %52, %49 ], [ %58, %55 ], [ %64, %61 ], [ %70, %67 ], [ %76, %73 ], [ %82, %79 ], [ %88, %85 ], [ %94, %91 ], [ %100, %97 ], [ %106, %103 ], [ %112, %109 ], [ %118, %115 ], [ %124, %121 ], [ %130, %127 ], [ %136, %133 ], [ %142, %139 ], [ %148, %145 ], !dbg !4360
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 48
  %11 = or disjoint i32 %9, 1, !dbg !4367
  store i32 %11, ptr addrspace(271) %10, align 4, !dbg !4369
  %12 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4370
  br label %151, !dbg !4371

13:                                               ; preds = %0
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661380, !dbg !4372
    #dbg_value(ptr addrspace(271) %14, !4354, !DIExpression(), !4359)
    #dbg_value(i32 1, !4355, !DIExpression(), !4359)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661428, !dbg !4360
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !4360
  %17 = and i32 %16, 1, !dbg !4364
  %18 = icmp eq i32 %17, 0, !dbg !4373
  br i1 %18, label %7, label %19, !dbg !4374

19:                                               ; preds = %13
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661436, !dbg !4375
    #dbg_value(ptr addrspace(271) %20, !4354, !DIExpression(), !4359)
    #dbg_value(i32 2, !4355, !DIExpression(), !4359)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661484, !dbg !4360
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !4360
  %23 = and i32 %22, 1, !dbg !4364
  %24 = icmp eq i32 %23, 0, !dbg !4376
  br i1 %24, label %7, label %25, !dbg !4377

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661492, !dbg !4378
    #dbg_value(ptr addrspace(271) %26, !4354, !DIExpression(), !4359)
    #dbg_value(i32 3, !4355, !DIExpression(), !4359)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661540, !dbg !4360
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !4360
  %29 = and i32 %28, 1, !dbg !4364
  %30 = icmp eq i32 %29, 0, !dbg !4379
  br i1 %30, label %7, label %31, !dbg !4380

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661548, !dbg !4381
    #dbg_value(ptr addrspace(271) %32, !4354, !DIExpression(), !4359)
    #dbg_value(i32 4, !4355, !DIExpression(), !4359)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661596, !dbg !4360
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !4360
  %35 = and i32 %34, 1, !dbg !4364
  %36 = icmp eq i32 %35, 0, !dbg !4382
  br i1 %36, label %7, label %37, !dbg !4383

37:                                               ; preds = %31
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661604, !dbg !4384
    #dbg_value(ptr addrspace(271) %38, !4354, !DIExpression(), !4359)
    #dbg_value(i32 5, !4355, !DIExpression(), !4359)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661652, !dbg !4360
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !4360
  %41 = and i32 %40, 1, !dbg !4364
  %42 = icmp eq i32 %41, 0, !dbg !4385
  br i1 %42, label %7, label %43, !dbg !4386

43:                                               ; preds = %37
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661660, !dbg !4387
    #dbg_value(ptr addrspace(271) %44, !4354, !DIExpression(), !4359)
    #dbg_value(i32 6, !4355, !DIExpression(), !4359)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661708, !dbg !4360
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !4360
  %47 = and i32 %46, 1, !dbg !4364
  %48 = icmp eq i32 %47, 0, !dbg !4388
  br i1 %48, label %7, label %49, !dbg !4389

49:                                               ; preds = %43
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661716, !dbg !4390
    #dbg_value(ptr addrspace(271) %50, !4354, !DIExpression(), !4359)
    #dbg_value(i32 7, !4355, !DIExpression(), !4359)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661764, !dbg !4360
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !4360
  %53 = and i32 %52, 1, !dbg !4364
  %54 = icmp eq i32 %53, 0, !dbg !4391
  br i1 %54, label %7, label %55, !dbg !4392

55:                                               ; preds = %49
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661772, !dbg !4393
    #dbg_value(ptr addrspace(271) %56, !4354, !DIExpression(), !4359)
    #dbg_value(i32 8, !4355, !DIExpression(), !4359)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661820, !dbg !4360
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !4360
  %59 = and i32 %58, 1, !dbg !4364
  %60 = icmp eq i32 %59, 0, !dbg !4394
  br i1 %60, label %7, label %61, !dbg !4395

61:                                               ; preds = %55
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661828, !dbg !4396
    #dbg_value(ptr addrspace(271) %62, !4354, !DIExpression(), !4359)
    #dbg_value(i32 9, !4355, !DIExpression(), !4359)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661876, !dbg !4360
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !4360
  %65 = and i32 %64, 1, !dbg !4364
  %66 = icmp eq i32 %65, 0, !dbg !4397
  br i1 %66, label %7, label %67, !dbg !4398

67:                                               ; preds = %61
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661884, !dbg !4399
    #dbg_value(ptr addrspace(271) %68, !4354, !DIExpression(), !4359)
    #dbg_value(i32 10, !4355, !DIExpression(), !4359)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661932, !dbg !4360
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !4360
  %71 = and i32 %70, 1, !dbg !4364
  %72 = icmp eq i32 %71, 0, !dbg !4400
  br i1 %72, label %7, label %73, !dbg !4401

73:                                               ; preds = %67
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661940, !dbg !4402
    #dbg_value(ptr addrspace(271) %74, !4354, !DIExpression(), !4359)
    #dbg_value(i32 11, !4355, !DIExpression(), !4359)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661988, !dbg !4360
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !4360
  %77 = and i32 %76, 1, !dbg !4364
  %78 = icmp eq i32 %77, 0, !dbg !4403
  br i1 %78, label %7, label %79, !dbg !4404

79:                                               ; preds = %73
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 661996, !dbg !4405
    #dbg_value(ptr addrspace(271) %80, !4354, !DIExpression(), !4359)
    #dbg_value(i32 12, !4355, !DIExpression(), !4359)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662044, !dbg !4360
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !4360
  %83 = and i32 %82, 1, !dbg !4364
  %84 = icmp eq i32 %83, 0, !dbg !4406
  br i1 %84, label %7, label %85, !dbg !4407

85:                                               ; preds = %79
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662052, !dbg !4408
    #dbg_value(ptr addrspace(271) %86, !4354, !DIExpression(), !4359)
    #dbg_value(i32 13, !4355, !DIExpression(), !4359)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662100, !dbg !4360
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !4360
  %89 = and i32 %88, 1, !dbg !4364
  %90 = icmp eq i32 %89, 0, !dbg !4409
  br i1 %90, label %7, label %91, !dbg !4410

91:                                               ; preds = %85
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662108, !dbg !4411
    #dbg_value(ptr addrspace(271) %92, !4354, !DIExpression(), !4359)
    #dbg_value(i32 14, !4355, !DIExpression(), !4359)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662156, !dbg !4360
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !4360
  %95 = and i32 %94, 1, !dbg !4364
  %96 = icmp eq i32 %95, 0, !dbg !4412
  br i1 %96, label %7, label %97, !dbg !4413

97:                                               ; preds = %91
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662164, !dbg !4414
    #dbg_value(ptr addrspace(271) %98, !4354, !DIExpression(), !4359)
    #dbg_value(i32 15, !4355, !DIExpression(), !4359)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662212, !dbg !4360
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !4360
  %101 = and i32 %100, 1, !dbg !4364
  %102 = icmp eq i32 %101, 0, !dbg !4415
  br i1 %102, label %7, label %103, !dbg !4416

103:                                              ; preds = %97
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662220, !dbg !4417
    #dbg_value(ptr addrspace(271) %104, !4354, !DIExpression(), !4359)
    #dbg_value(i32 16, !4355, !DIExpression(), !4359)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662268, !dbg !4360
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !4360
  %107 = and i32 %106, 1, !dbg !4364
  %108 = icmp eq i32 %107, 0, !dbg !4418
  br i1 %108, label %7, label %109, !dbg !4419

109:                                              ; preds = %103
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662276, !dbg !4420
    #dbg_value(ptr addrspace(271) %110, !4354, !DIExpression(), !4359)
    #dbg_value(i32 17, !4355, !DIExpression(), !4359)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662324, !dbg !4360
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !4360
  %113 = and i32 %112, 1, !dbg !4364
  %114 = icmp eq i32 %113, 0, !dbg !4421
  br i1 %114, label %7, label %115, !dbg !4422

115:                                              ; preds = %109
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662332, !dbg !4423
    #dbg_value(ptr addrspace(271) %116, !4354, !DIExpression(), !4359)
    #dbg_value(i32 18, !4355, !DIExpression(), !4359)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662380, !dbg !4360
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !4360
  %119 = and i32 %118, 1, !dbg !4364
  %120 = icmp eq i32 %119, 0, !dbg !4424
  br i1 %120, label %7, label %121, !dbg !4425

121:                                              ; preds = %115
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662388, !dbg !4426
    #dbg_value(ptr addrspace(271) %122, !4354, !DIExpression(), !4359)
    #dbg_value(i32 19, !4355, !DIExpression(), !4359)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662436, !dbg !4360
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !4360
  %125 = and i32 %124, 1, !dbg !4364
  %126 = icmp eq i32 %125, 0, !dbg !4427
  br i1 %126, label %7, label %127, !dbg !4428

127:                                              ; preds = %121
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662444, !dbg !4429
    #dbg_value(ptr addrspace(271) %128, !4354, !DIExpression(), !4359)
    #dbg_value(i32 20, !4355, !DIExpression(), !4359)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662492, !dbg !4360
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !4360
  %131 = and i32 %130, 1, !dbg !4364
  %132 = icmp eq i32 %131, 0, !dbg !4430
  br i1 %132, label %7, label %133, !dbg !4431

133:                                              ; preds = %127
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662500, !dbg !4432
    #dbg_value(ptr addrspace(271) %134, !4354, !DIExpression(), !4359)
    #dbg_value(i32 21, !4355, !DIExpression(), !4359)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662548, !dbg !4360
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !4360
  %137 = and i32 %136, 1, !dbg !4364
  %138 = icmp eq i32 %137, 0, !dbg !4433
  br i1 %138, label %7, label %139, !dbg !4434

139:                                              ; preds = %133
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662556, !dbg !4435
    #dbg_value(ptr addrspace(271) %140, !4354, !DIExpression(), !4359)
    #dbg_value(i32 22, !4355, !DIExpression(), !4359)
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662604, !dbg !4360
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !4360
  %143 = and i32 %142, 1, !dbg !4364
  %144 = icmp eq i32 %143, 0, !dbg !4436
  br i1 %144, label %7, label %145, !dbg !4437

145:                                              ; preds = %139
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662612, !dbg !4438
    #dbg_value(ptr addrspace(271) %146, !4354, !DIExpression(), !4359)
    #dbg_value(i32 23, !4355, !DIExpression(), !4359)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662660, !dbg !4360
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !4360
  %149 = and i32 %148, 1, !dbg !4364
  %150 = icmp eq i32 %149, 0, !dbg !4439
  br i1 %150, label %7, label %151, !dbg !4440

151:                                              ; preds = %145, %7
  %152 = phi ptr [ %12, %7 ], [ null, %145 ], !dbg !4359
  ret ptr %152, !dbg !4441
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @BtlRes_FindSlot(i32 noundef %0) local_unnamed_addr #6 !dbg !4442 {
    #dbg_value(i32 %0, !4444, !DIExpression(), !4447)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4448
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661324, !dbg !4450
    #dbg_value(i32 0, !4446, !DIExpression(), !4447)
    #dbg_value(ptr addrspace(271) %3, !4445, !DIExpression(), !4447)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661376, !dbg !4451
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !4451
  %6 = icmp eq i32 %5, %0, !dbg !4455
  br i1 %6, label %7, label %10, !dbg !4456

7:                                                ; preds = %120, %115, %110, %105, %100, %95, %90, %85, %80, %75, %70, %65, %60, %55, %50, %45, %40, %35, %30, %25, %20, %15, %10, %1
  %8 = phi ptr addrspace(271) [ %3, %1 ], [ %11, %10 ], [ %16, %15 ], [ %21, %20 ], [ %26, %25 ], [ %31, %30 ], [ %36, %35 ], [ %41, %40 ], [ %46, %45 ], [ %51, %50 ], [ %56, %55 ], [ %61, %60 ], [ %66, %65 ], [ %71, %70 ], [ %76, %75 ], [ %81, %80 ], [ %86, %85 ], [ %91, %90 ], [ %96, %95 ], [ %101, %100 ], [ %106, %105 ], [ %111, %110 ], [ %116, %115 ], [ %121, %120 ]
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4457
  br label %125, !dbg !4459

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661380, !dbg !4460
    #dbg_value(ptr addrspace(271) %11, !4445, !DIExpression(), !4447)
    #dbg_value(i32 1, !4446, !DIExpression(), !4447)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661432, !dbg !4451
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !4451
  %14 = icmp eq i32 %13, %0, !dbg !4461
  br i1 %14, label %7, label %15, !dbg !4462

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661436, !dbg !4463
    #dbg_value(ptr addrspace(271) %16, !4445, !DIExpression(), !4447)
    #dbg_value(i32 2, !4446, !DIExpression(), !4447)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661488, !dbg !4451
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !4451
  %19 = icmp eq i32 %18, %0, !dbg !4464
  br i1 %19, label %7, label %20, !dbg !4465

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661492, !dbg !4466
    #dbg_value(ptr addrspace(271) %21, !4445, !DIExpression(), !4447)
    #dbg_value(i32 3, !4446, !DIExpression(), !4447)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661544, !dbg !4451
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !4451
  %24 = icmp eq i32 %23, %0, !dbg !4467
  br i1 %24, label %7, label %25, !dbg !4468

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661548, !dbg !4469
    #dbg_value(ptr addrspace(271) %26, !4445, !DIExpression(), !4447)
    #dbg_value(i32 4, !4446, !DIExpression(), !4447)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661600, !dbg !4451
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !4451
  %29 = icmp eq i32 %28, %0, !dbg !4470
  br i1 %29, label %7, label %30, !dbg !4471

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661604, !dbg !4472
    #dbg_value(ptr addrspace(271) %31, !4445, !DIExpression(), !4447)
    #dbg_value(i32 5, !4446, !DIExpression(), !4447)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661656, !dbg !4451
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !4451
  %34 = icmp eq i32 %33, %0, !dbg !4473
  br i1 %34, label %7, label %35, !dbg !4474

35:                                               ; preds = %30
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661660, !dbg !4475
    #dbg_value(ptr addrspace(271) %36, !4445, !DIExpression(), !4447)
    #dbg_value(i32 6, !4446, !DIExpression(), !4447)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661712, !dbg !4451
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !4451
  %39 = icmp eq i32 %38, %0, !dbg !4476
  br i1 %39, label %7, label %40, !dbg !4477

40:                                               ; preds = %35
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661716, !dbg !4478
    #dbg_value(ptr addrspace(271) %41, !4445, !DIExpression(), !4447)
    #dbg_value(i32 7, !4446, !DIExpression(), !4447)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661768, !dbg !4451
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !4451
  %44 = icmp eq i32 %43, %0, !dbg !4479
  br i1 %44, label %7, label %45, !dbg !4480

45:                                               ; preds = %40
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661772, !dbg !4481
    #dbg_value(ptr addrspace(271) %46, !4445, !DIExpression(), !4447)
    #dbg_value(i32 8, !4446, !DIExpression(), !4447)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661824, !dbg !4451
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !4451
  %49 = icmp eq i32 %48, %0, !dbg !4482
  br i1 %49, label %7, label %50, !dbg !4483

50:                                               ; preds = %45
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661828, !dbg !4484
    #dbg_value(ptr addrspace(271) %51, !4445, !DIExpression(), !4447)
    #dbg_value(i32 9, !4446, !DIExpression(), !4447)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661880, !dbg !4451
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !4451
  %54 = icmp eq i32 %53, %0, !dbg !4485
  br i1 %54, label %7, label %55, !dbg !4486

55:                                               ; preds = %50
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661884, !dbg !4487
    #dbg_value(ptr addrspace(271) %56, !4445, !DIExpression(), !4447)
    #dbg_value(i32 10, !4446, !DIExpression(), !4447)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661936, !dbg !4451
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !4451
  %59 = icmp eq i32 %58, %0, !dbg !4488
  br i1 %59, label %7, label %60, !dbg !4489

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661940, !dbg !4490
    #dbg_value(ptr addrspace(271) %61, !4445, !DIExpression(), !4447)
    #dbg_value(i32 11, !4446, !DIExpression(), !4447)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661992, !dbg !4451
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !4451
  %64 = icmp eq i32 %63, %0, !dbg !4491
  br i1 %64, label %7, label %65, !dbg !4492

65:                                               ; preds = %60
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661996, !dbg !4493
    #dbg_value(ptr addrspace(271) %66, !4445, !DIExpression(), !4447)
    #dbg_value(i32 12, !4446, !DIExpression(), !4447)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662048, !dbg !4451
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !4451
  %69 = icmp eq i32 %68, %0, !dbg !4494
  br i1 %69, label %7, label %70, !dbg !4495

70:                                               ; preds = %65
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662052, !dbg !4496
    #dbg_value(ptr addrspace(271) %71, !4445, !DIExpression(), !4447)
    #dbg_value(i32 13, !4446, !DIExpression(), !4447)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662104, !dbg !4451
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !4451
  %74 = icmp eq i32 %73, %0, !dbg !4497
  br i1 %74, label %7, label %75, !dbg !4498

75:                                               ; preds = %70
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662108, !dbg !4499
    #dbg_value(ptr addrspace(271) %76, !4445, !DIExpression(), !4447)
    #dbg_value(i32 14, !4446, !DIExpression(), !4447)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662160, !dbg !4451
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !4451
  %79 = icmp eq i32 %78, %0, !dbg !4500
  br i1 %79, label %7, label %80, !dbg !4501

80:                                               ; preds = %75
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662164, !dbg !4502
    #dbg_value(ptr addrspace(271) %81, !4445, !DIExpression(), !4447)
    #dbg_value(i32 15, !4446, !DIExpression(), !4447)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662216, !dbg !4451
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !4451
  %84 = icmp eq i32 %83, %0, !dbg !4503
  br i1 %84, label %7, label %85, !dbg !4504

85:                                               ; preds = %80
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662220, !dbg !4505
    #dbg_value(ptr addrspace(271) %86, !4445, !DIExpression(), !4447)
    #dbg_value(i32 16, !4446, !DIExpression(), !4447)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662272, !dbg !4451
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !4451
  %89 = icmp eq i32 %88, %0, !dbg !4506
  br i1 %89, label %7, label %90, !dbg !4507

90:                                               ; preds = %85
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662276, !dbg !4508
    #dbg_value(ptr addrspace(271) %91, !4445, !DIExpression(), !4447)
    #dbg_value(i32 17, !4446, !DIExpression(), !4447)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662328, !dbg !4451
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !4451
  %94 = icmp eq i32 %93, %0, !dbg !4509
  br i1 %94, label %7, label %95, !dbg !4510

95:                                               ; preds = %90
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662332, !dbg !4511
    #dbg_value(ptr addrspace(271) %96, !4445, !DIExpression(), !4447)
    #dbg_value(i32 18, !4446, !DIExpression(), !4447)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662384, !dbg !4451
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !4451
  %99 = icmp eq i32 %98, %0, !dbg !4512
  br i1 %99, label %7, label %100, !dbg !4513

100:                                              ; preds = %95
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662388, !dbg !4514
    #dbg_value(ptr addrspace(271) %101, !4445, !DIExpression(), !4447)
    #dbg_value(i32 19, !4446, !DIExpression(), !4447)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662440, !dbg !4451
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !4451
  %104 = icmp eq i32 %103, %0, !dbg !4515
  br i1 %104, label %7, label %105, !dbg !4516

105:                                              ; preds = %100
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662444, !dbg !4517
    #dbg_value(ptr addrspace(271) %106, !4445, !DIExpression(), !4447)
    #dbg_value(i32 20, !4446, !DIExpression(), !4447)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662496, !dbg !4451
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !4451
  %109 = icmp eq i32 %108, %0, !dbg !4518
  br i1 %109, label %7, label %110, !dbg !4519

110:                                              ; preds = %105
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662500, !dbg !4520
    #dbg_value(ptr addrspace(271) %111, !4445, !DIExpression(), !4447)
    #dbg_value(i32 21, !4446, !DIExpression(), !4447)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662552, !dbg !4451
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !4451
  %114 = icmp eq i32 %113, %0, !dbg !4521
  br i1 %114, label %7, label %115, !dbg !4522

115:                                              ; preds = %110
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662556, !dbg !4523
    #dbg_value(ptr addrspace(271) %116, !4445, !DIExpression(), !4447)
    #dbg_value(i32 22, !4446, !DIExpression(), !4447)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662608, !dbg !4451
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !4451
  %119 = icmp eq i32 %118, %0, !dbg !4524
  br i1 %119, label %7, label %120, !dbg !4525

120:                                              ; preds = %115
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662612, !dbg !4526
    #dbg_value(ptr addrspace(271) %121, !4445, !DIExpression(), !4447)
    #dbg_value(i32 23, !4446, !DIExpression(), !4447)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 662664, !dbg !4451
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !4451
  %124 = icmp eq i32 %123, %0, !dbg !4527
  br i1 %124, label %7, label %125, !dbg !4528

125:                                              ; preds = %120, %7
  %126 = phi ptr [ %9, %7 ], [ null, %120 ], !dbg !4447
  ret ptr %126, !dbg !4529
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlRes_CopyFile(ptr noundef writeonly captures(none) initializes((0, 12)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #9 !dbg !2190 {
    #dbg_value(ptr %0, !2189, !DIExpression(), !4530)
    #dbg_value(ptr %1, !2192, !DIExpression(), !4530)
  %3 = load ptr addrspace(271), ptr %1, align 4, !dbg !4531
  store ptr addrspace(271) %3, ptr %0, align 4, !dbg !4532
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4533
  %5 = load i32, ptr %4, align 4, !dbg !4534
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4535
  store i32 %5, ptr %6, align 4, !dbg !4536
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4537
  %8 = load i32, ptr %7, align 4, !dbg !4538
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4539
  store i32 %8, ptr %9, align 4, !dbg !4540
  ret void, !dbg !4541
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlRes_SwapFile(ptr noundef captures(none) %0, ptr noundef captures(none) %1) local_unnamed_addr #9 !dbg !2176 {
    #dbg_value(ptr %0, !2175, !DIExpression(), !4542)
    #dbg_value(ptr %1, !2180, !DIExpression(), !4542)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !4543
    #dbg_value(ptr addrspace(271) %3, !2181, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4542)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4544
  %5 = load i32, ptr %4, align 4, !dbg !4545
    #dbg_value(i32 %5, !2181, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4542)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4546
  %7 = load i32, ptr %6, align 4, !dbg !4547
    #dbg_value(i32 %7, !2181, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4542)
    #dbg_value(ptr %0, !2189, !DIExpression(), !4548)
    #dbg_value(ptr %1, !2192, !DIExpression(), !4548)
  %8 = load ptr addrspace(271), ptr %1, align 4, !dbg !4550
  store ptr addrspace(271) %8, ptr %0, align 4, !dbg !4551
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4552
  %10 = load i32, ptr %9, align 4, !dbg !4553
  store i32 %10, ptr %4, align 4, !dbg !4554
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !4555
  %12 = load i32, ptr %11, align 4, !dbg !4556
  store i32 %12, ptr %6, align 4, !dbg !4557
  store ptr addrspace(271) %3, ptr %1, align 4, !dbg !4558
  store i32 %5, ptr %9, align 4, !dbg !4559
  store i32 %7, ptr %11, align 4, !dbg !4560
  ret void, !dbg !4561
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_SetFileId(ptr noundef writeonly captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !1919 {
    #dbg_value(ptr %0, !1918, !DIExpression(), !4562)
    #dbg_value(i32 %1, !1924, !DIExpression(), !4562)
  %3 = icmp sgt i32 %1, -1, !dbg !4563
  br i1 %3, label %4, label %7, !dbg !4564

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4565
  store i32 %1, ptr %5, align 4, !dbg !4566
  %6 = tail call i32 @File_GetSize(i32 noundef %1) #12, !dbg !4567
  br label %11, !dbg !4568

7:                                                ; preds = %2
  %8 = icmp eq i32 %1, -99, !dbg !4569
  br i1 %8, label %15, label %9, !dbg !4570

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4571
  store i32 0, ptr %10, align 4, !dbg !4572
  br label %11, !dbg !4573

11:                                               ; preds = %4, %9
  %12 = phi i64 [ 8, %9 ], [ 4, %4 ]
  %13 = phi i32 [ -1, %9 ], [ %6, %4 ]
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 %12, !dbg !4574
  store i32 %13, ptr %14, align 4, !dbg !4574
  br label %15, !dbg !4575

15:                                               ; preds = %11, %7
  ret void, !dbg !4575
}

; Function Attrs: noimplicitfloat
declare !dbg !4576 dso_local i32 @File_GetSize(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_SetIds(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !1909 {
    #dbg_value(ptr %0, !1908, !DIExpression(), !4578)
    #dbg_value(i32 %1, !1913, !DIExpression(), !4578)
    #dbg_value(i32 %2, !1914, !DIExpression(), !4578)
    #dbg_value(i32 %3, !1915, !DIExpression(), !4578)
    #dbg_value(ptr %0, !1918, !DIExpression(), !4579)
    #dbg_value(i32 %1, !1924, !DIExpression(), !4579)
  %5 = icmp sgt i32 %1, -1, !dbg !4581
  br i1 %5, label %6, label %9, !dbg !4582

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4583
  store i32 %1, ptr %7, align 4, !dbg !4584
  %8 = tail call i32 @File_GetSize(i32 noundef %1) #12, !dbg !4585
  br label %13, !dbg !4586

9:                                                ; preds = %4
  %10 = icmp eq i32 %1, -99, !dbg !4587
  br i1 %10, label %17, label %11, !dbg !4588

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4589
  store i32 0, ptr %12, align 4, !dbg !4590
  br label %13, !dbg !4591

13:                                               ; preds = %11, %6
  %14 = phi i64 [ 8, %11 ], [ 4, %6 ]
  %15 = phi i32 [ -1, %11 ], [ %8, %6 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 %14, !dbg !4592
  store i32 %15, ptr %16, align 4, !dbg !4592
  br label %17, !dbg !4593

17:                                               ; preds = %9, %13
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4594
    #dbg_value(ptr %18, !1918, !DIExpression(), !4595)
    #dbg_value(i32 %2, !1924, !DIExpression(), !4595)
  %19 = icmp sgt i32 %2, -1, !dbg !4597
  br i1 %19, label %20, label %23, !dbg !4598

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4599
  store i32 %2, ptr %21, align 4, !dbg !4600
  %22 = tail call i32 @File_GetSize(i32 noundef %2) #12, !dbg !4601
  br label %27, !dbg !4602

23:                                               ; preds = %17
  %24 = icmp eq i32 %2, -99, !dbg !4603
  br i1 %24, label %31, label %25, !dbg !4604

25:                                               ; preds = %23
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4605
  store i32 0, ptr %26, align 4, !dbg !4606
  br label %27, !dbg !4607

27:                                               ; preds = %25, %20
  %28 = phi i64 [ 8, %25 ], [ 4, %20 ]
  %29 = phi i32 [ -1, %25 ], [ %22, %20 ]
  %30 = getelementptr inbounds nuw i8, ptr %18, i64 %28, !dbg !4608
  store i32 %29, ptr %30, align 4, !dbg !4608
  br label %31, !dbg !4609

31:                                               ; preds = %23, %27
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4610
    #dbg_value(ptr %32, !1918, !DIExpression(), !4611)
    #dbg_value(i32 %3, !1924, !DIExpression(), !4611)
  %33 = icmp sgt i32 %3, -1, !dbg !4613
  br i1 %33, label %34, label %37, !dbg !4614

34:                                               ; preds = %31
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4615
  store i32 %3, ptr %35, align 4, !dbg !4616
  %36 = tail call i32 @File_GetSize(i32 noundef %3) #12, !dbg !4617
  br label %41, !dbg !4618

37:                                               ; preds = %31
  %38 = icmp eq i32 %3, -99, !dbg !4619
  br i1 %38, label %45, label %39, !dbg !4620

39:                                               ; preds = %37
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4621
  store i32 0, ptr %40, align 4, !dbg !4622
  br label %41, !dbg !4623

41:                                               ; preds = %39, %34
  %42 = phi i64 [ 8, %39 ], [ 4, %34 ]
  %43 = phi i32 [ -1, %39 ], [ %36, %34 ]
  %44 = getelementptr inbounds nuw i8, ptr %32, i64 %42, !dbg !4624
  store i32 %43, ptr %44, align 4, !dbg !4624
  br label %45, !dbg !4625

45:                                               ; preds = %37, %41
  ret void, !dbg !4626
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlRes_FreeFile(ptr noundef captures(none) %0) local_unnamed_addr #1 !dbg !2046 {
    #dbg_value(ptr %0, !2045, !DIExpression(), !4627)
    #dbg_value(i32 0, !2050, !DIExpression(), !4627)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !4628
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !4629
  br i1 %3, label %8, label %4, !dbg !4630

4:                                                ; preds = %1
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !4631
  tail call void @Heap_Free(ptr noundef %5) #12, !dbg !4632
    #dbg_value(i32 1, !2050, !DIExpression(), !4627)
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !4633
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4634
  store i32 0, ptr %6, align 4, !dbg !4635
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4636
  store i32 -1, ptr %7, align 4, !dbg !4637
  br label %8, !dbg !4638

8:                                                ; preds = %4, %1
  %9 = phi i32 [ 1, %4 ], [ 0, %1 ], !dbg !4627
    #dbg_value(i32 %9, !2050, !DIExpression(), !4627)
  ret i32 %9, !dbg !4639
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_LoadFile(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !2040 {
    #dbg_value(ptr %0, !2039, !DIExpression(), !4640)
    #dbg_value(i32 %1, !2042, !DIExpression(), !4640)
  %3 = icmp eq i32 %1, 1, !dbg !4641
  br i1 %3, label %4, label %17, !dbg !4642

4:                                                ; preds = %2
    #dbg_value(ptr %0, !2045, !DIExpression(), !4643)
    #dbg_value(i32 0, !2050, !DIExpression(), !4643)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !4645
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !4646
  br i1 %6, label %11, label %7, !dbg !4647

7:                                                ; preds = %4
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4648
  tail call void @Heap_Free(ptr noundef %8) #12, !dbg !4649
    #dbg_value(i32 1, !2050, !DIExpression(), !4643)
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !4650
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4651
  store i32 0, ptr %9, align 4, !dbg !4652
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4653
  store i32 -1, ptr %10, align 4, !dbg !4654
    #dbg_value(i32 poison, !2050, !DIExpression(), !4643)
  br label %102, !dbg !4655

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %13 = load i32, ptr %12, align 4, !dbg !4656
    #dbg_value(i32 poison, !2050, !DIExpression(), !4643)
  %14 = icmp sgt i32 %13, -1, !dbg !4657
  br i1 %14, label %15, label %102, !dbg !4658

15:                                               ; preds = %11
  %16 = tail call ptr addrspace(271) @File_Request(i32 noundef %13, ptr noundef null, i32 noundef 0) #12, !dbg !4659
  store ptr addrspace(271) %16, ptr %0, align 4, !dbg !4660
  br label %102, !dbg !4661

17:                                               ; preds = %2
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4662
  %19 = load i32, ptr %18, align 4, !dbg !4662
  %20 = icmp sgt i32 %19, -1, !dbg !4665
  br i1 %20, label %21, label %102, !dbg !4666

21:                                               ; preds = %17
    #dbg_value(ptr %0, !4667, !DIExpression(), !4676)
  %22 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4680
    #dbg_value(ptr addrspace(271) %22, !4670, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !4676)
    #dbg_value(i32 0, !4671, !DIExpression(), !4676)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662780
  %24 = load ptr addrspace(271), ptr %0, align 4
  %25 = icmp eq ptr addrspace(271) %24, null
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662792, !dbg !4682
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !4682
  %28 = icmp ne ptr addrspace(271) %27, %24, !dbg !4685
  %29 = or i1 %25, %28, !dbg !4686
  br i1 %29, label %83, label %30, !dbg !4686

30:                                               ; preds = %89, %83, %21
  %31 = phi i64 [ 0, %21 ], [ 1, %83 ], [ 2, %89 ]
  %32 = phi ptr addrspace(271) [ %23, %21 ], [ %84, %83 ], [ %90, %89 ], !dbg !4687
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 12
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4688
  %35 = load i32, ptr %34, align 4, !dbg !4688
  %36 = getelementptr inbounds nuw i32, ptr @sPortFixedModelRoom, i64 %31, !dbg !4691
  %37 = load i32, ptr %36, align 4, !dbg !4691
  %38 = icmp sgt i32 %35, %37, !dbg !4692
  br i1 %38, label %39, label %95, !dbg !4693

39:                                               ; preds = %30
  %40 = add i32 %35, -2147479553, !dbg !4694
  %41 = icmp ult i32 %40, -2147479552, !dbg !4694
  br i1 %41, label %102, label %42, !dbg !4694

42:                                               ; preds = %39
  %43 = add nuw nsw i32 %35, 2047, !dbg !4696
  %44 = and i32 %43, 2147481600, !dbg !4697
    #dbg_value(i32 %44, !4673, !DIExpression(), !4676)
  %45 = tail call i32 @Port_GameBigAlloc(i32 noundef %44) #12, !dbg !4698
  %46 = inttoptr i32 %45 to ptr addrspace(271), !dbg !4699
    #dbg_value(ptr addrspace(271) %46, !4675, !DIExpression(), !4676)
  %47 = icmp eq i32 %45, 0, !dbg !4700
  br i1 %47, label %48, label %51, !dbg !4702

48:                                               ; preds = %42
  %49 = tail call ptr @Heap_Alloc(i32 noundef %44, i32 noundef 64, i32 noundef 0, i32 noundef 2) #12, !dbg !4703
  %50 = addrspacecast ptr %49 to ptr addrspace(271), !dbg !4704
    #dbg_value(ptr addrspace(271) %50, !4675, !DIExpression(), !4676)
  br label %51, !dbg !4705

51:                                               ; preds = %48, %42
  %52 = phi ptr addrspace(271) [ %50, %48 ], [ %46, %42 ], !dbg !4706
    #dbg_value(ptr addrspace(271) %52, !4675, !DIExpression(), !4676)
  %53 = icmp eq ptr addrspace(271) %52, null, !dbg !4707
  br i1 %53, label %102, label %54, !dbg !4709

54:                                               ; preds = %51
  %55 = load ptr addrspace(271), ptr %0, align 4, !dbg !4710
    #dbg_value(ptr addrspace(271) %55, !4674, !DIExpression(), !4676)
    #dbg_value(i32 0, !4672, !DIExpression(), !4676)
  %56 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !4711
  %57 = icmp eq ptr addrspace(271) %56, %55, !dbg !4714
  br i1 %57, label %58, label %59, !dbg !4715

58:                                               ; preds = %54
  store ptr addrspace(271) %52, ptr addrspace(271) %23, align 4, !dbg !4716
  br label %59, !dbg !4717

59:                                               ; preds = %58, %54
    #dbg_value(i32 1, !4672, !DIExpression(), !4676)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662796, !dbg !4718
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !4711
  %62 = icmp eq ptr addrspace(271) %61, %55, !dbg !4719
  br i1 %62, label %63, label %64, !dbg !4720

63:                                               ; preds = %59
  store ptr addrspace(271) %52, ptr addrspace(271) %60, align 4, !dbg !4721
  br label %64, !dbg !4717

64:                                               ; preds = %63, %59
    #dbg_value(i32 2, !4672, !DIExpression(), !4676)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662812, !dbg !4718
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !4711
  %67 = icmp eq ptr addrspace(271) %66, %55, !dbg !4722
  br i1 %67, label %68, label %69, !dbg !4723

68:                                               ; preds = %64
  store ptr addrspace(271) %52, ptr addrspace(271) %65, align 4, !dbg !4724
  br label %69, !dbg !4717

69:                                               ; preds = %68, %64
    #dbg_value(i32 3, !4672, !DIExpression(), !4676)
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662668
    #dbg_value(i32 0, !4672, !DIExpression(), !4676)
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !4725
  %72 = icmp eq ptr addrspace(271) %71, %55, !dbg !4728
  br i1 %72, label %73, label %74, !dbg !4729

73:                                               ; preds = %69
  store ptr addrspace(271) %52, ptr addrspace(271) %70, align 4, !dbg !4730
  br label %74, !dbg !4731

74:                                               ; preds = %73, %69
    #dbg_value(i32 1, !4672, !DIExpression(), !4676)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662724, !dbg !4732
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !4725
  %77 = icmp eq ptr addrspace(271) %76, %55, !dbg !4733
  br i1 %77, label %78, label %79, !dbg !4734

78:                                               ; preds = %74
  store ptr addrspace(271) %52, ptr addrspace(271) %75, align 4, !dbg !4735
  br label %79, !dbg !4731

79:                                               ; preds = %78, %74
    #dbg_value(i32 2, !4672, !DIExpression(), !4676)
  store ptr addrspace(271) %52, ptr %0, align 4, !dbg !4736
  store ptr addrspace(271) %52, ptr addrspace(271) %33, align 4, !dbg !4737
  store i32 %44, ptr %36, align 4, !dbg !4738
  %80 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !4739
  tail call void @Heap_Free(ptr noundef %80) #12, !dbg !4740
  %81 = load i32, ptr %18, align 4, !dbg !4741
  %82 = load ptr addrspace(271), ptr %0, align 4, !dbg !4742
  br label %95, !dbg !4743

83:                                               ; preds = %21
    #dbg_value(i32 1, !4671, !DIExpression(), !4676)
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662796, !dbg !4687
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662808, !dbg !4682
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !4682
  %87 = icmp ne ptr addrspace(271) %86, %24, !dbg !4744
  %88 = or i1 %25, %87, !dbg !4745
  br i1 %88, label %89, label %30, !dbg !4745

89:                                               ; preds = %83
    #dbg_value(i32 2, !4671, !DIExpression(), !4676)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662812, !dbg !4687
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 662824, !dbg !4682
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !4682
  %93 = icmp ne ptr addrspace(271) %92, %24, !dbg !4746
  %94 = or i1 %25, %93, !dbg !4747
  br i1 %94, label %95, label %30, !dbg !4747

95:                                               ; preds = %30, %79, %89
  %96 = phi ptr addrspace(271) [ %24, %30 ], [ %82, %79 ], [ %24, %89 ], !dbg !4742
  %97 = phi i32 [ %19, %30 ], [ %81, %79 ], [ %19, %89 ], !dbg !4741
  %98 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !4748
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4749
  %100 = load i32, ptr %99, align 4, !dbg !4749
  %101 = tail call ptr addrspace(271) @File_Request(i32 noundef %97, ptr noundef %98, i32 noundef %100) #12, !dbg !4750
  store ptr addrspace(271) %101, ptr %0, align 4, !dbg !4751
  br label %102, !dbg !4752

102:                                              ; preds = %7, %51, %39, %17, %95, %11, %15
  ret void, !dbg !4753
}

; Function Attrs: noimplicitfloat
declare dso_local ptr @File_Request(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ResCommitAll() local_unnamed_addr #5 !dbg !4754 {
    #dbg_value(i32 0, !4756, !DIExpression(), !4757)
    #dbg_value(i32 0, !4756, !DIExpression(), !4757)
  %1 = tail call i32 @Port_ResCommit(i32 noundef 0) #14, !dbg !4758
    #dbg_value(i32 1, !4756, !DIExpression(), !4757)
  %2 = tail call i32 @Port_ResCommit(i32 noundef 1) #14, !dbg !4758
    #dbg_value(i32 2, !4756, !DIExpression(), !4757)
  %3 = tail call i32 @Port_ResCommit(i32 noundef 2) #14, !dbg !4758
    #dbg_value(i32 3, !4756, !DIExpression(), !4757)
  %4 = tail call i32 @Port_ResCommit(i32 noundef 3) #14, !dbg !4758
    #dbg_value(i32 4, !4756, !DIExpression(), !4757)
  %5 = tail call i32 @Port_ResCommit(i32 noundef 4) #14, !dbg !4758
    #dbg_value(i32 5, !4756, !DIExpression(), !4757)
  %6 = tail call i32 @Port_ResCommit(i32 noundef 5) #14, !dbg !4758
    #dbg_value(i32 6, !4756, !DIExpression(), !4757)
  %7 = tail call i32 @Port_ResCommit(i32 noundef 6) #14, !dbg !4758
    #dbg_value(i32 7, !4756, !DIExpression(), !4757)
  %8 = tail call i32 @Port_ResCommit(i32 noundef 7) #14, !dbg !4758
    #dbg_value(i32 8, !4756, !DIExpression(), !4757)
  %9 = tail call i32 @Port_ResCommit(i32 noundef 8) #14, !dbg !4758
    #dbg_value(i32 9, !4756, !DIExpression(), !4757)
  %10 = tail call i32 @Port_ResCommit(i32 noundef 9) #14, !dbg !4758
    #dbg_value(i32 10, !4756, !DIExpression(), !4757)
  %11 = tail call i32 @Port_ResCommit(i32 noundef 10) #14, !dbg !4758
    #dbg_value(i32 11, !4756, !DIExpression(), !4757)
  %12 = tail call i32 @Port_ResCommit(i32 noundef 11) #14, !dbg !4758
    #dbg_value(i32 12, !4756, !DIExpression(), !4757)
  %13 = tail call i32 @Port_ResCommit(i32 noundef 12) #14, !dbg !4758
    #dbg_value(i32 13, !4756, !DIExpression(), !4757)
  %14 = tail call i32 @Port_ResCommit(i32 noundef 13) #14, !dbg !4758
    #dbg_value(i32 14, !4756, !DIExpression(), !4757)
  %15 = tail call i32 @Port_ResCommit(i32 noundef 14) #14, !dbg !4758
    #dbg_value(i32 15, !4756, !DIExpression(), !4757)
  %16 = tail call i32 @Port_ResCommit(i32 noundef 15) #14, !dbg !4758
    #dbg_value(i32 16, !4756, !DIExpression(), !4757)
  %17 = tail call i32 @Port_ResCommit(i32 noundef 16) #14, !dbg !4758
    #dbg_value(i32 17, !4756, !DIExpression(), !4757)
  %18 = tail call i32 @Port_ResCommit(i32 noundef 17) #14, !dbg !4758
    #dbg_value(i32 18, !4756, !DIExpression(), !4757)
  %19 = tail call i32 @Port_ResCommit(i32 noundef 18) #14, !dbg !4758
    #dbg_value(i32 19, !4756, !DIExpression(), !4757)
  %20 = tail call i32 @Port_ResCommit(i32 noundef 19) #14, !dbg !4758
    #dbg_value(i32 20, !4756, !DIExpression(), !4757)
  %21 = tail call i32 @Port_ResCommit(i32 noundef 20) #14, !dbg !4758
    #dbg_value(i32 21, !4756, !DIExpression(), !4757)
  %22 = tail call i32 @Port_ResCommit(i32 noundef 21) #14, !dbg !4758
    #dbg_value(i32 22, !4756, !DIExpression(), !4757)
  %23 = tail call i32 @Port_ResCommit(i32 noundef 22) #14, !dbg !4758
    #dbg_value(i32 23, !4756, !DIExpression(), !4757)
  %24 = tail call i32 @Port_ResCommit(i32 noundef 23) #14, !dbg !4758
    #dbg_value(i32 24, !4756, !DIExpression(), !4757)
  %25 = tail call i32 @Port_ResCommit(i32 noundef 24) #14, !dbg !4758
    #dbg_value(i32 25, !4756, !DIExpression(), !4757)
  %26 = tail call i32 @Port_ResCommit(i32 noundef 25) #14, !dbg !4758
    #dbg_value(i32 26, !4756, !DIExpression(), !4757)
  ret void, !dbg !4761
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ResReleaseOld(i32 noundef %0) local_unnamed_addr #1 !dbg !4762 {
    #dbg_value(i32 %0, !4764, !DIExpression(), !4766)
  %2 = icmp ugt i32 %0, 25, !dbg !4767
  br i1 %2, label %47, label %3, !dbg !4767

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !4769
  %5 = getelementptr inbounds nuw i8, ptr @sPortResPending, i64 %4, !dbg !4769
  %6 = load i8, ptr %5, align 1, !dbg !4769
  %7 = icmp eq i8 %6, 0, !dbg !4770
  br i1 %7, label %8, label %47, !dbg !4771

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw [3 x %struct.BtlResFile], ptr @sPortResNext, i64 %4
    #dbg_value(i64 0, !4765, !DIExpression(), !4766)
  %10 = load ptr addrspace(271), ptr %9, align 16, !dbg !4772
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !4776
  br i1 %11, label %21, label %12, !dbg !4777

12:                                               ; preds = %8
  %13 = ptrtoint ptr addrspace(271) %10 to i32, !dbg !4778
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !4780
  %15 = load i32, ptr %14, align 8, !dbg !4780
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %0, i32 noundef %13, i32 noundef %15, i32 noundef 0) #12, !dbg !4781
  %16 = load ptr addrspace(271), ptr %9, align 16, !dbg !4782
    #dbg_value(ptr %9, !2045, !DIExpression(), !4784)
    #dbg_value(i32 0, !2050, !DIExpression(), !4784)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !4785
  br i1 %17, label %21, label %18, !dbg !4786

18:                                               ; preds = %12
  %19 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !4787
  tail call void @Heap_Free(ptr noundef %19) #12, !dbg !4788
    #dbg_value(i32 1, !2050, !DIExpression(), !4784)
  store ptr addrspace(271) null, ptr %9, align 16, !dbg !4789
  %20 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !4790
  store i32 0, ptr %20, align 4, !dbg !4791
  store i32 -1, ptr %14, align 8, !dbg !4792
  br label %21, !dbg !4793

21:                                               ; preds = %8, %12, %18
    #dbg_value(i32 poison, !2050, !DIExpression(), !4784)
    #dbg_value(i64 1, !4765, !DIExpression(), !4766)
  %22 = getelementptr inbounds nuw i8, ptr %9, i64 16, !dbg !4794
  %23 = load ptr addrspace(271), ptr %22, align 16, !dbg !4772
  %24 = icmp eq ptr addrspace(271) %23, null, !dbg !4795
  br i1 %24, label %34, label %25, !dbg !4796

25:                                               ; preds = %21
  %26 = ptrtoint ptr addrspace(271) %23 to i32, !dbg !4778
  %27 = getelementptr inbounds nuw i8, ptr %9, i64 24, !dbg !4780
  %28 = load i32, ptr %27, align 8, !dbg !4780
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %0, i32 noundef %26, i32 noundef %28, i32 noundef 0) #12, !dbg !4781
  %29 = load ptr addrspace(271), ptr %22, align 16, !dbg !4782
    #dbg_value(ptr %22, !2045, !DIExpression(), !4784)
    #dbg_value(i32 0, !2050, !DIExpression(), !4784)
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !4797
  br i1 %30, label %34, label %31, !dbg !4798

31:                                               ; preds = %25
  %32 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !4787
  tail call void @Heap_Free(ptr noundef %32) #12, !dbg !4788
    #dbg_value(i32 1, !2050, !DIExpression(), !4784)
  store ptr addrspace(271) null, ptr %22, align 16, !dbg !4799
  %33 = getelementptr inbounds nuw i8, ptr %9, i64 20, !dbg !4790
  store i32 0, ptr %33, align 4, !dbg !4800
  store i32 -1, ptr %27, align 8, !dbg !4801
  br label %34, !dbg !4793

34:                                               ; preds = %31, %25, %21
    #dbg_value(i32 poison, !2050, !DIExpression(), !4784)
    #dbg_value(i64 2, !4765, !DIExpression(), !4766)
  %35 = getelementptr inbounds nuw i8, ptr %9, i64 32, !dbg !4794
  %36 = load ptr addrspace(271), ptr %35, align 16, !dbg !4772
  %37 = icmp eq ptr addrspace(271) %36, null, !dbg !4802
  br i1 %37, label %47, label %38, !dbg !4803

38:                                               ; preds = %34
  %39 = ptrtoint ptr addrspace(271) %36 to i32, !dbg !4778
  %40 = getelementptr inbounds nuw i8, ptr %9, i64 40, !dbg !4780
  %41 = load i32, ptr %40, align 8, !dbg !4780
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %0, i32 noundef %39, i32 noundef %41, i32 noundef 0) #12, !dbg !4781
  %42 = load ptr addrspace(271), ptr %35, align 16, !dbg !4782
    #dbg_value(ptr %35, !2045, !DIExpression(), !4784)
    #dbg_value(i32 0, !2050, !DIExpression(), !4784)
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !4804
  br i1 %43, label %47, label %44, !dbg !4805

44:                                               ; preds = %38
  %45 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !4787
  tail call void @Heap_Free(ptr noundef %45) #12, !dbg !4788
    #dbg_value(i32 1, !2050, !DIExpression(), !4784)
  store ptr addrspace(271) null, ptr %35, align 16, !dbg !4806
  %46 = getelementptr inbounds nuw i8, ptr %9, i64 36, !dbg !4790
  store i32 0, ptr %46, align 4, !dbg !4807
  store i32 -1, ptr %40, align 8, !dbg !4808
  br label %47, !dbg !4793

47:                                               ; preds = %34, %38, %44, %1, %3
  ret void, !dbg !4809
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_Free(i32 noundef %0) local_unnamed_addr #1 !dbg !4810 {
    #dbg_value(i32 %0, !4812, !DIExpression(), !4814)
  %2 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4815
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 661324, !dbg !4818
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4819
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 1512, !dbg !4820
  %6 = load i32, ptr %5, align 4, !dbg !4820
  %7 = icmp ne i32 %6, 0, !dbg !4821
  %8 = icmp slt i32 %0, 2
  %9 = and i1 %8, %7, !dbg !4822
  br i1 %9, label %41, label %10, !dbg !4822

10:                                               ; preds = %1
  %11 = tail call ptr @BtlRes_FindSlot(i32 noundef %0) #14, !dbg !4823
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !4824
    #dbg_value(ptr addrspace(271) %12, !4813, !DIExpression(), !4814)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !4825
  br i1 %13, label %41, label %14, !dbg !4827

14:                                               ; preds = %10
    #dbg_value(ptr %11, !2045, !DIExpression(), !4828)
    #dbg_value(i32 0, !2050, !DIExpression(), !4828)
  %15 = load ptr addrspace(271), ptr %11, align 4, !dbg !4831
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !4832
  br i1 %16, label %21, label %17, !dbg !4833

17:                                               ; preds = %14
  %18 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4834
  tail call void @Heap_Free(ptr noundef %18) #12, !dbg !4835
    #dbg_value(i32 1, !2050, !DIExpression(), !4828)
  store ptr addrspace(271) null, ptr %11, align 4, !dbg !4836
  %19 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !4837
  store i32 0, ptr %19, align 4, !dbg !4838
  %20 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !4839
  store i32 -1, ptr %20, align 4, !dbg !4840
  br label %21, !dbg !4841

21:                                               ; preds = %14, %17
    #dbg_value(i32 poison, !2050, !DIExpression(), !4828)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !4842
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4843
    #dbg_value(ptr %23, !2045, !DIExpression(), !4844)
    #dbg_value(i32 0, !2050, !DIExpression(), !4844)
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !4846
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !4847
  br i1 %25, label %30, label %26, !dbg !4848

26:                                               ; preds = %21
  %27 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !4849
  tail call void @Heap_Free(ptr noundef %27) #12, !dbg !4850
    #dbg_value(i32 1, !2050, !DIExpression(), !4844)
  store ptr addrspace(271) null, ptr %23, align 4, !dbg !4851
  %28 = getelementptr inbounds nuw i8, ptr %23, i64 4, !dbg !4852
  store i32 0, ptr %28, align 4, !dbg !4853
  %29 = getelementptr inbounds nuw i8, ptr %23, i64 8, !dbg !4854
  store i32 -1, ptr %29, align 4, !dbg !4855
  br label %30, !dbg !4856

30:                                               ; preds = %21, %26
    #dbg_value(i32 poison, !2050, !DIExpression(), !4844)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 32, !dbg !4857
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !4858
    #dbg_value(ptr %32, !2045, !DIExpression(), !4859)
    #dbg_value(i32 0, !2050, !DIExpression(), !4859)
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !4861
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !4862
  br i1 %34, label %39, label %35, !dbg !4863

35:                                               ; preds = %30
  %36 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !4864
  tail call void @Heap_Free(ptr noundef %36) #12, !dbg !4865
    #dbg_value(i32 1, !2050, !DIExpression(), !4859)
  store ptr addrspace(271) null, ptr %32, align 4, !dbg !4866
  %37 = getelementptr inbounds nuw i8, ptr %32, i64 4, !dbg !4867
  store i32 0, ptr %37, align 4, !dbg !4868
  %38 = getelementptr inbounds nuw i8, ptr %32, i64 8, !dbg !4869
  store i32 -1, ptr %38, align 4, !dbg !4870
  br label %39, !dbg !4871

39:                                               ; preds = %30, %35
    #dbg_value(i32 poison, !2050, !DIExpression(), !4859)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 48, !dbg !4872
  store i32 0, ptr addrspace(271) %40, align 4, !dbg !4873
  br label %41, !dbg !4874

41:                                               ; preds = %10, %39, %1
  ret void, !dbg !4875
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_Reload(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !4876 {
    #dbg_value(i32 %0, !4878, !DIExpression(), !4885)
    #dbg_value(i32 %1, !4879, !DIExpression(), !4885)
    #dbg_value(i32 %2, !4880, !DIExpression(), !4885)
    #dbg_value(i32 %3, !4881, !DIExpression(), !4885)
  %5 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4886
    #dbg_value(ptr addrspace(271) %5, !4882, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !4885)
    #dbg_value(i32 0, !4884, !DIExpression(), !4885)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 662832, !dbg !4888
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !4888
  %8 = icmp slt i32 %7, 0, !dbg !4890
  %9 = icmp slt i32 %0, 2
  %10 = and i1 %9, %8, !dbg !4891
  br i1 %10, label %11, label %92, !dbg !4891

11:                                               ; preds = %4
  %12 = tail call ptr @BtlRes_GetSlot(i32 noundef %0) #14, !dbg !4892
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !4894
    #dbg_value(ptr addrspace(271) %13, !4883, !DIExpression(), !4885)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !4895
  br i1 %14, label %92, label %15, !dbg !4897

15:                                               ; preds = %11
  %16 = icmp eq i32 %1, -1, !dbg !4898
  %17 = and i32 %3, %2, !dbg !4901
  %18 = icmp ne i32 %17, -1, !dbg !4901
  %19 = or i1 %16, %18, !dbg !4901
    #dbg_value(i32 poison, !4884, !DIExpression(), !4885)
  br i1 %19, label %20, label %72, !dbg !4902

20:                                               ; preds = %15
    #dbg_value(ptr %12, !1908, !DIExpression(), !4904)
    #dbg_value(i32 -99, !1913, !DIExpression(), !4904)
    #dbg_value(i32 %2, !1914, !DIExpression(), !4904)
    #dbg_value(i32 %3, !1915, !DIExpression(), !4904)
    #dbg_value(ptr %12, !1918, !DIExpression(), !4907)
    #dbg_value(i32 -99, !1924, !DIExpression(), !4907)
  %21 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !4909
    #dbg_value(ptr %21, !1918, !DIExpression(), !4910)
    #dbg_value(i32 %2, !1924, !DIExpression(), !4910)
  %22 = icmp sgt i32 %2, -1, !dbg !4912
  br i1 %22, label %23, label %26, !dbg !4913

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %12, i64 24, !dbg !4914
  store i32 %2, ptr %24, align 4, !dbg !4915
  %25 = tail call i32 @File_GetSize(i32 noundef %2) #12, !dbg !4916
  br label %30, !dbg !4917

26:                                               ; preds = %20
  %27 = icmp eq i32 %2, -99, !dbg !4918
  br i1 %27, label %34, label %28, !dbg !4919

28:                                               ; preds = %26
  %29 = getelementptr inbounds nuw i8, ptr %12, i64 20, !dbg !4920
  store i32 0, ptr %29, align 4, !dbg !4921
  br label %30, !dbg !4922

30:                                               ; preds = %28, %23
  %31 = phi i64 [ 8, %28 ], [ 4, %23 ]
  %32 = phi i32 [ -1, %28 ], [ %25, %23 ]
  %33 = getelementptr inbounds nuw i8, ptr %21, i64 %31, !dbg !4923
  store i32 %32, ptr %33, align 4, !dbg !4923
  br label %34, !dbg !4924

34:                                               ; preds = %30, %26
  %35 = getelementptr inbounds nuw i8, ptr %12, i64 32, !dbg !4925
    #dbg_value(ptr %35, !1918, !DIExpression(), !4926)
    #dbg_value(i32 %3, !1924, !DIExpression(), !4926)
  %36 = icmp sgt i32 %3, -1, !dbg !4928
  br i1 %36, label %37, label %40, !dbg !4929

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %12, i64 40, !dbg !4930
  store i32 %3, ptr %38, align 4, !dbg !4931
  %39 = tail call i32 @File_GetSize(i32 noundef %3) #12, !dbg !4932
  br label %44, !dbg !4933

40:                                               ; preds = %34
  %41 = icmp eq i32 %3, -99, !dbg !4934
  br i1 %41, label %48, label %42, !dbg !4935

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw i8, ptr %12, i64 36, !dbg !4936
  store i32 0, ptr %43, align 4, !dbg !4937
  br label %44, !dbg !4938

44:                                               ; preds = %42, %37
  %45 = phi i64 [ 8, %42 ], [ 4, %37 ]
  %46 = phi i32 [ -1, %42 ], [ %39, %37 ]
  %47 = getelementptr inbounds nuw i8, ptr %35, i64 %45, !dbg !4939
  store i32 %46, ptr %47, align 4, !dbg !4939
  br label %48, !dbg !4940

48:                                               ; preds = %40, %44
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 662828, !dbg !4941
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !4941
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !4942
    #dbg_value(ptr %51, !1918, !DIExpression(), !4943)
    #dbg_value(i32 %1, !1924, !DIExpression(), !4943)
  %52 = icmp sgt i32 %1, -1, !dbg !4945
  br i1 %52, label %53, label %56, !dbg !4946

53:                                               ; preds = %48
  %54 = getelementptr inbounds nuw i8, ptr %51, i64 8, !dbg !4947
  store i32 %1, ptr %54, align 4, !dbg !4948
  %55 = tail call i32 @File_GetSize(i32 noundef %1) #12, !dbg !4949
  br label %60, !dbg !4950

56:                                               ; preds = %48
  %57 = icmp eq i32 %1, -99, !dbg !4951
  br i1 %57, label %66, label %58, !dbg !4952

58:                                               ; preds = %56
  %59 = getelementptr inbounds nuw i8, ptr %51, i64 4, !dbg !4953
  store i32 0, ptr %59, align 4, !dbg !4954
  br label %60, !dbg !4955

60:                                               ; preds = %58, %53
  %61 = phi i64 [ 8, %58 ], [ 4, %53 ]
  %62 = phi i32 [ -1, %58 ], [ %55, %53 ]
  %63 = getelementptr inbounds nuw i8, ptr %51, i64 %61, !dbg !4956
  store i32 %62, ptr %63, align 4, !dbg !4956
  %64 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !4957
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !4958
  br label %66, !dbg !4959

66:                                               ; preds = %56, %60
  %67 = phi ptr [ %51, %56 ], [ %65, %60 ], !dbg !4958
  tail call void @BtlRes_LoadFile(ptr noundef %67, i32 noundef 0) #14, !dbg !4960
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 16, !dbg !4961
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !4962
  tail call void @BtlRes_LoadFile(ptr noundef %69, i32 noundef 0) #14, !dbg !4963
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 32, !dbg !4964
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !4965
  br label %90, !dbg !4966

72:                                               ; preds = %15
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 662828, !dbg !4967
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !4967
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !4969
    #dbg_value(ptr %75, !1918, !DIExpression(), !4970)
    #dbg_value(i32 %1, !1924, !DIExpression(), !4970)
  %76 = icmp sgt i32 %1, -1, !dbg !4972
  br i1 %76, label %77, label %80, !dbg !4973

77:                                               ; preds = %72
  %78 = getelementptr inbounds nuw i8, ptr %75, i64 8, !dbg !4974
  store i32 %1, ptr %78, align 4, !dbg !4975
  %79 = tail call i32 @File_GetSize(i32 noundef %1) #12, !dbg !4976
  br label %84, !dbg !4977

80:                                               ; preds = %72
  %81 = icmp eq i32 %1, -99, !dbg !4978
  br i1 %81, label %90, label %82, !dbg !4979

82:                                               ; preds = %80
  %83 = getelementptr inbounds nuw i8, ptr %75, i64 4, !dbg !4980
  store i32 0, ptr %83, align 4, !dbg !4981
  br label %84, !dbg !4982

84:                                               ; preds = %82, %77
  %85 = phi i64 [ 8, %82 ], [ 4, %77 ]
  %86 = phi i32 [ -1, %82 ], [ %79, %77 ]
  %87 = getelementptr inbounds nuw i8, ptr %75, i64 %85, !dbg !4983
  store i32 %86, ptr %87, align 4, !dbg !4983
  %88 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !4984
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !4985
  br label %90, !dbg !4986

90:                                               ; preds = %84, %80, %66
  %91 = phi ptr [ %71, %66 ], [ %75, %80 ], [ %89, %84 ]
  tail call void @BtlRes_LoadFile(ptr noundef %91, i32 noundef 0) #14, !dbg !4987
  store i32 %0, ptr addrspace(271) %6, align 4, !dbg !4988
  br label %92, !dbg !4989

92:                                               ; preds = %11, %90, %4
  ret void, !dbg !4990
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlRes_CommitReload2() local_unnamed_addr #5 !dbg !4991 {
  %1 = load ptr addrspace(271), ptr @gBtlObjWork, align 4, !dbg !4999
    #dbg_value(ptr addrspace(271) %1, !4993, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !5001)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662832, !dbg !5002
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !5002
  %4 = icmp sgt i32 %3, -1, !dbg !5003
  br i1 %4, label %5, label %20, !dbg !5004

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !4993, !DIExpression(DW_OP_plus_uconst, 661324, DW_OP_stack_value), !5001)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 662828, !dbg !5005
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !5006
    #dbg_value(ptr addrspace(271) %7, !4994, !DIExpression(), !5007)
  %8 = tail call ptr @BtlRes_GetSlot(i32 noundef %3) #14, !dbg !5008
    #dbg_value(ptr %8, !4998, !DIExpression(), !5007)
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !5009
    #dbg_value(ptr %8, !2175, !DIExpression(), !5010)
    #dbg_value(ptr %9, !2180, !DIExpression(), !5010)
  %10 = load ptr addrspace(271), ptr %8, align 4, !dbg !5012
    #dbg_value(ptr addrspace(271) %10, !2181, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5010)
  %11 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !5013
  %12 = load i32, ptr %11, align 4, !dbg !5014
    #dbg_value(i32 %12, !2181, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5010)
  %13 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !5015
  %14 = load i32, ptr %13, align 4, !dbg !5016
    #dbg_value(i32 %14, !2181, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5010)
    #dbg_value(ptr %8, !2189, !DIExpression(), !5017)
    #dbg_value(ptr %9, !2192, !DIExpression(), !5017)
  %15 = load ptr addrspace(271), ptr %9, align 4, !dbg !5019
  store ptr addrspace(271) %15, ptr %8, align 4, !dbg !5020
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !5021
  %17 = load i32, ptr %16, align 4, !dbg !5022
  store i32 %17, ptr %11, align 4, !dbg !5023
  %18 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !5024
  %19 = load i32, ptr %18, align 4, !dbg !5025
  store i32 %19, ptr %13, align 4, !dbg !5026
  store ptr addrspace(271) %10, ptr %9, align 4, !dbg !5027
  store i32 %12, ptr %16, align 4, !dbg !5028
  store i32 %14, ptr %18, align 4, !dbg !5029
  store i32 -1, ptr addrspace(271) %2, align 4, !dbg !5030
  br label %20, !dbg !5031

20:                                               ; preds = %5, %0
  ret void, !dbg !5032
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_ResRequest(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !311 {
  %4 = alloca i32, align 4, !DIAssignID !5033
    #dbg_value(i32 %0, !315, !DIExpression(), !5034)
    #dbg_value(i32 %1, !316, !DIExpression(), !5034)
    #dbg_value(i32 %2, !317, !DIExpression(), !5034)
  %5 = tail call ptr @BtlRes_AllocSlot() #14, !dbg !5035
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !5036
    #dbg_value(ptr addrspace(271) %6, !318, !DIExpression(), !5034)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !5037
  br i1 %7, label %76, label %8, !dbg !5039

8:                                                ; preds = %3, %67
  %9 = phi i64 [ %68, %67 ], [ 0, %3 ]
    #dbg_value(i64 %9, !334, !DIExpression(), !5034)
  %10 = trunc nuw nsw i64 %9 to i32, !dbg !5040
  %11 = getelementptr inbounds nuw %struct.BtlResFile, ptr addrspace(271) %6, i32 %10, !dbg !5040
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !5043
    #dbg_value(ptr %12, !2045, !DIExpression(), !5044)
    #dbg_value(i32 0, !2050, !DIExpression(), !5044)
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !5046
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !5047
  br i1 %14, label %19, label %15, !dbg !5048

15:                                               ; preds = %8
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !5049
  call void @Heap_Free(ptr noundef %16) #12, !dbg !5050
    #dbg_value(i32 1, !2050, !DIExpression(), !5044)
  store ptr addrspace(271) null, ptr %12, align 4, !dbg !5051
  %17 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !5052
  store i32 0, ptr %17, align 4, !dbg !5053
  %18 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !5054
  store i32 -1, ptr %18, align 4, !dbg !5055
  br label %19, !dbg !5056

19:                                               ; preds = %8, %15
    #dbg_value(i32 poison, !2050, !DIExpression(), !5044)
  %20 = icmp eq i64 %9, 0, !dbg !5057
  %21 = icmp eq i64 %9, 1, !dbg !5058
  %22 = select i1 %21, i32 %1, i32 %2, !dbg !5058
  %23 = select i1 %20, i32 %0, i32 %22, !dbg !5058
    #dbg_value(ptr %12, !1918, !DIExpression(), !5059)
    #dbg_value(i32 %23, !1924, !DIExpression(), !5059)
  %24 = icmp sgt i32 %23, -1, !dbg !5061
  br i1 %24, label %25, label %28, !dbg !5062

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !5063
  store i32 %23, ptr %26, align 4, !dbg !5064
  %27 = call i32 @File_GetSize(i32 noundef %23) #12, !dbg !5065
  br label %32, !dbg !5066

28:                                               ; preds = %19
  %29 = icmp eq i32 %23, -99, !dbg !5067
  br i1 %29, label %36, label %30, !dbg !5068

30:                                               ; preds = %28
  %31 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !5069
  store i32 0, ptr %31, align 4, !dbg !5070
  br label %32, !dbg !5071

32:                                               ; preds = %30, %25
  %33 = phi i64 [ 8, %30 ], [ 4, %25 ]
  %34 = phi i32 [ -1, %30 ], [ %27, %25 ]
  %35 = getelementptr inbounds nuw i8, ptr %12, i64 %33, !dbg !5072
  store i32 %34, ptr %35, align 4, !dbg !5072
  br label %36, !dbg !5073

36:                                               ; preds = %28, %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !5074
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !5074
  %39 = icmp sgt i32 %38, -1, !dbg !5076
  br i1 %39, label %40, label %67, !dbg !5077

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i32, ptr @Port_ResReload.room, i64 %9, !dbg !5078
  %42 = load i32, ptr %41, align 4, !dbg !5078
    #dbg_assign(i1 poison, !5080, !DIExpression(), !5033, ptr %4, !DIExpression(), !5089)
    #dbg_value(i32 %38, !5085, !DIExpression(), !5089)
    #dbg_value(i32 %42, !5086, !DIExpression(), !5089)
  %43 = call i32 @File_GetSize(i32 noundef range(i32 0, -2147483648) %38) #12, !dbg !5091
    #dbg_value(i32 %43, !5087, !DIExpression(), !5089)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !5092
  store i32 0, ptr %4, align 4, !dbg !5093, !DIAssignID !5094
    #dbg_assign(i32 0, !5080, !DIExpression(), !5094, ptr %4, !DIExpression(), !5089)
  %44 = call i32 @llvm.smax.i32(i32 %42, i32 %43), !dbg !5095
    #dbg_value(i32 %44, !5086, !DIExpression(), !5089)
  %45 = call i32 @Port_GameBigAlloc(i32 noundef %44) #12, !dbg !5097
    #dbg_value(i32 %45, !5088, !DIExpression(), !5089)
  %46 = icmp eq i32 %45, 0, !dbg !5098
  br i1 %46, label %52, label %47, !dbg !5100

47:                                               ; preds = %40
  %48 = inttoptr i32 %45 to ptr addrspace(271), !dbg !5101
    #dbg_value(ptr addrspace(271) %48, !5088, !DIExpression(), !5089)
  call void @Port_Dbg3(ptr noundef nonnull @.str.4, i32 noundef range(i32 0, -2147483648) %38, i32 noundef %45, i32 noundef %44, i32 noundef 0) #12, !dbg !5102
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !5104
  %50 = call ptr addrspace(271) @File_Request(i32 noundef range(i32 0, -2147483648) %38, ptr noundef %49, i32 noundef %44) #12, !dbg !5105
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !5106
  br label %60, !dbg !5107

52:                                               ; preds = %40
  %53 = call i32 @Port_HeapFree(ptr noundef nonnull %4) #12, !dbg !5108
  %54 = load i32, ptr %4, align 4, !dbg !5109
  %55 = add nsw i32 %43, 2097152, !dbg !5111
  %56 = icmp slt i32 %54, %55, !dbg !5112
  br i1 %56, label %60, label %57, !dbg !5113

57:                                               ; preds = %52
  %58 = call ptr addrspace(271) @File_Request(i32 noundef range(i32 0, -2147483648) %38, ptr noundef null, i32 noundef 0) #12, !dbg !5114
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !5115
  br label %60, !dbg !5116

60:                                               ; preds = %47, %52, %57
  %61 = phi ptr [ %51, %47 ], [ %59, %57 ], [ null, %52 ], !dbg !5089
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !5117
  %62 = addrspacecast ptr %61 to ptr addrspace(271), !dbg !5118
  store ptr addrspace(271) %62, ptr addrspace(271) %11, align 4, !dbg !5119
  %63 = icmp eq ptr addrspace(271) %62, null, !dbg !5120
  br i1 %63, label %64, label %67, !dbg !5122

64:                                               ; preds = %60
  %65 = load i32, ptr addrspace(271) %37, align 4, !dbg !5123
  %66 = call ptr addrspace(271) @File_Request(i32 noundef %65, ptr noundef null, i32 noundef 0) #12, !dbg !5125
  store ptr addrspace(271) %66, ptr addrspace(271) %11, align 4, !dbg !5126
  br label %67, !dbg !5127

67:                                               ; preds = %36, %64, %60
  %68 = add nuw nsw i64 %9, 1, !dbg !5128
    #dbg_value(i64 %68, !334, !DIExpression(), !5034)
  %69 = icmp eq i64 %68, 3, !dbg !5129
  br i1 %69, label %70, label %8, !dbg !5130, !llvm.loop !5131

70:                                               ; preds = %67
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !5134
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !5135
  %73 = or i32 %72, 2, !dbg !5136
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !5137
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52, !dbg !5138
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !5139
  br label %76, !dbg !5140

76:                                               ; preds = %3, %70
  %77 = phi i32 [ %75, %70 ], [ -1, %3 ], !dbg !5034
  ret i32 %77, !dbg !5141
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ResReload(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !339 {
  %5 = alloca i32, align 4, !DIAssignID !5142
  %6 = alloca [3 x i32], align 4, !DIAssignID !5143
    #dbg_assign(i1 poison, !350, !DIExpression(), !5143, ptr %6, !DIExpression(), !5144)
    #dbg_value(i32 %0, !343, !DIExpression(), !5144)
    #dbg_value(i32 %1, !344, !DIExpression(), !5144)
    #dbg_value(i32 %2, !345, !DIExpression(), !5144)
    #dbg_value(i32 %3, !346, !DIExpression(), !5144)
  %7 = tail call ptr @BtlRes_FindSlot(i32 noundef %0) #14, !dbg !5145
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !5146
    #dbg_value(ptr addrspace(271) %8, !347, !DIExpression(), !5144)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !5147
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !5148
  %10 = icmp ugt i32 %0, 25, !dbg !5150
  %11 = or i1 %10, %9, !dbg !5150
  br i1 %11, label %65, label %12, !dbg !5150

12:                                               ; preds = %4
  %13 = zext nneg i32 %0 to i64, !dbg !5151
  %14 = getelementptr inbounds nuw i8, ptr @sPortResPending, i64 %13, !dbg !5151
  %15 = load i8, ptr %14, align 1, !dbg !5151
  %16 = icmp eq i8 %15, 0, !dbg !5152
  br i1 %16, label %17, label %65, !dbg !5153

17:                                               ; preds = %12
  tail call void @Port_ResReleaseOld(i32 noundef %0) #14, !dbg !5154
  %18 = getelementptr inbounds nuw [3 x %struct.BtlResFile], ptr @sPortResNext, i64 %13, !dbg !5155
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !5156
    #dbg_value(ptr addrspace(271) %19, !348, !DIExpression(), !5144)
  store i32 %1, ptr %6, align 4, !dbg !5157, !DIAssignID !5158
    #dbg_assign(i32 %1, !350, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5158, ptr %6, !DIExpression(), !5144)
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !5159
  store i32 %2, ptr %20, align 4, !dbg !5160, !DIAssignID !5161
    #dbg_assign(i32 %2, !350, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5161, ptr %20, !DIExpression(), !5144)
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !5162
  store i32 %3, ptr %21, align 4, !dbg !5163, !DIAssignID !5164
    #dbg_assign(i32 %3, !350, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5164, ptr %21, !DIExpression(), !5144)
    #dbg_value(i32 0, !352, !DIExpression(), !5144)
  br label %22, !dbg !5165

22:                                               ; preds = %17, %57
  %23 = phi i64 [ 0, %17 ], [ %58, %57 ]
    #dbg_value(i64 %23, !352, !DIExpression(), !5144)
  %24 = trunc nuw nsw i64 %23 to i32, !dbg !5166
  %25 = getelementptr inbounds nuw %struct.BtlResFile, ptr addrspace(271) %19, i32 %24, !dbg !5166
  store ptr addrspace(271) null, ptr addrspace(271) %25, align 4, !dbg !5169
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !5170
  store i32 -1, ptr addrspace(271) %26, align 4, !dbg !5171
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !5172
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !5173
  %28 = getelementptr inbounds nuw i32, ptr %6, i64 %23, !dbg !5174
  %29 = load i32, ptr %28, align 4, !dbg !5174
  %30 = icmp sgt i32 %29, -1, !dbg !5176
  br i1 %30, label %31, label %57, !dbg !5177

31:                                               ; preds = %22
  %32 = getelementptr inbounds nuw i32, ptr @Port_ResReload.room, i64 %23, !dbg !5178
  %33 = load i32, ptr %32, align 4, !dbg !5178
    #dbg_assign(i1 poison, !5080, !DIExpression(), !5142, ptr %5, !DIExpression(), !5180)
    #dbg_value(i32 %29, !5085, !DIExpression(), !5180)
    #dbg_value(i32 %33, !5086, !DIExpression(), !5180)
  %34 = call i32 @File_GetSize(i32 noundef range(i32 0, -2147483648) %29) #12, !dbg !5182
    #dbg_value(i32 %34, !5087, !DIExpression(), !5180)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !5183
  store i32 0, ptr %5, align 4, !dbg !5184, !DIAssignID !5185
    #dbg_assign(i32 0, !5080, !DIExpression(), !5185, ptr %5, !DIExpression(), !5180)
  %35 = call i32 @llvm.smax.i32(i32 %33, i32 %34), !dbg !5186
    #dbg_value(i32 %35, !5086, !DIExpression(), !5180)
  %36 = call i32 @Port_GameBigAlloc(i32 noundef %35) #12, !dbg !5187
    #dbg_value(i32 %36, !5088, !DIExpression(), !5180)
  %37 = icmp eq i32 %36, 0, !dbg !5188
  br i1 %37, label %43, label %38, !dbg !5189

38:                                               ; preds = %31
  %39 = inttoptr i32 %36 to ptr addrspace(271), !dbg !5190
    #dbg_value(ptr addrspace(271) %39, !5088, !DIExpression(), !5180)
  call void @Port_Dbg3(ptr noundef nonnull @.str.4, i32 noundef range(i32 0, -2147483648) %29, i32 noundef %36, i32 noundef %35, i32 noundef 0) #12, !dbg !5191
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !5192
  %41 = call ptr addrspace(271) @File_Request(i32 noundef range(i32 0, -2147483648) %29, ptr noundef %40, i32 noundef %35) #12, !dbg !5193
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !5194
  br label %51, !dbg !5195

43:                                               ; preds = %31
  %44 = call i32 @Port_HeapFree(ptr noundef nonnull %5) #12, !dbg !5196
  %45 = load i32, ptr %5, align 4, !dbg !5197
  %46 = add nsw i32 %34, 2097152, !dbg !5198
  %47 = icmp slt i32 %45, %46, !dbg !5199
  br i1 %47, label %51, label %48, !dbg !5200

48:                                               ; preds = %43
  %49 = call ptr addrspace(271) @File_Request(i32 noundef range(i32 0, -2147483648) %29, ptr noundef null, i32 noundef 0) #12, !dbg !5201
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !5202
  br label %51, !dbg !5203

51:                                               ; preds = %38, %43, %48
  %52 = phi ptr [ %42, %38 ], [ %50, %48 ], [ null, %43 ], !dbg !5180
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !5204
  %53 = addrspacecast ptr %52 to ptr addrspace(271), !dbg !5205
  store ptr addrspace(271) %53, ptr addrspace(271) %25, align 4, !dbg !5206
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !5207
  br i1 %54, label %60, label %55, !dbg !5209

55:                                               ; preds = %51
  store i32 %29, ptr addrspace(271) %26, align 4, !dbg !5210
  %56 = call i32 @File_GetSize(i32 noundef %29) #12, !dbg !5211
  store i32 %56, ptr addrspace(271) %27, align 4, !dbg !5212
  br label %57, !dbg !5213

57:                                               ; preds = %22, %55
  %58 = add nuw nsw i64 %23, 1, !dbg !5214
    #dbg_value(i64 %58, !352, !DIExpression(), !5144)
  %59 = icmp eq i64 %58, 3, !dbg !5215
  br i1 %59, label %60, label %22, !dbg !5216, !llvm.loop !5217

60:                                               ; preds = %51, %57
  %61 = phi i32 [ %24, %51 ], [ 3, %57 ], !dbg !5220
  %62 = icmp eq i32 %61, 3, !dbg !5221
  %63 = select i1 %62, i8 1, i8 2, !dbg !5222
  store i8 %63, ptr %14, align 1, !dbg !5223
  %64 = zext i1 %62 to i32, !dbg !5224
  br label %65, !dbg !5225

65:                                               ; preds = %4, %12, %60
  %66 = phi i32 [ %64, %60 ], [ 0, %12 ], [ 0, %4 ], !dbg !5144
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !5226
  ret i32 %66, !dbg !5227
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_ResCommit(i32 noundef %0) local_unnamed_addr #5 !dbg !5228 {
    #dbg_value(i32 %0, !5230, !DIExpression(), !5234)
  %2 = tail call ptr @BtlRes_FindSlot(i32 noundef %0) #14, !dbg !5235
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5236
    #dbg_value(ptr addrspace(271) %3, !5231, !DIExpression(), !5234)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5237
  %5 = icmp ugt i32 %0, 25, !dbg !5239
  %6 = or i1 %5, %4, !dbg !5239
  br i1 %6, label %60, label %7, !dbg !5239

7:                                                ; preds = %1
  %8 = zext nneg i32 %0 to i64, !dbg !5240
  %9 = getelementptr inbounds nuw i8, ptr @sPortResPending, i64 %8, !dbg !5240
  %10 = load i8, ptr %9, align 1, !dbg !5240
  %11 = icmp eq i8 %10, 0, !dbg !5241
  br i1 %11, label %60, label %12, !dbg !5242

12:                                               ; preds = %7
  %13 = icmp eq i8 %10, 1, !dbg !5243
    #dbg_value(i1 %13, !5232, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5234)
  store i8 0, ptr %9, align 1, !dbg !5244
    #dbg_value(i32 0, !5233, !DIExpression(), !5234)
  br i1 %13, label %14, label %60, !dbg !5245

14:                                               ; preds = %12
  %15 = getelementptr inbounds nuw [3 x %struct.BtlResFile], ptr @sPortResNext, i64 %8
    #dbg_value(i64 0, !5233, !DIExpression(), !5234)
  %16 = load ptr addrspace(271), ptr %15, align 16, !dbg !5246
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !5250
  br i1 %17, label %28, label %18, !dbg !5251

18:                                               ; preds = %14
    #dbg_value(ptr %2, !2175, !DIExpression(), !5252)
    #dbg_value(ptr %15, !2180, !DIExpression(), !5252)
  %19 = load ptr addrspace(271), ptr %2, align 4, !dbg !5255
    #dbg_value(ptr addrspace(271) %19, !2181, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5252)
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !5256
  %21 = load i32, ptr %20, align 4, !dbg !5257
    #dbg_value(i32 %21, !2181, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5252)
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !5258
  %23 = load i32, ptr %22, align 4, !dbg !5259
    #dbg_value(i32 %23, !2181, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5252)
    #dbg_value(ptr %2, !2189, !DIExpression(), !5260)
    #dbg_value(ptr %15, !2192, !DIExpression(), !5260)
  store ptr addrspace(271) %16, ptr %2, align 4, !dbg !5262
  %24 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !5263
  %25 = load i32, ptr %24, align 4, !dbg !5264
  store i32 %25, ptr %20, align 4, !dbg !5265
  %26 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !5266
  %27 = load i32, ptr %26, align 8, !dbg !5267
  store i32 %27, ptr %22, align 4, !dbg !5268
  store ptr addrspace(271) %19, ptr %15, align 16, !dbg !5269
  store i32 %21, ptr %24, align 4, !dbg !5270
  store i32 %23, ptr %26, align 8, !dbg !5271
  br label %28, !dbg !5272

28:                                               ; preds = %14, %18
    #dbg_value(i64 1, !5233, !DIExpression(), !5234)
  %29 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !5273
  %30 = load ptr addrspace(271), ptr %29, align 16, !dbg !5246
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !5274
  br i1 %31, label %44, label %32, !dbg !5275

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !5276
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !5277
    #dbg_value(ptr %34, !2175, !DIExpression(), !5252)
    #dbg_value(ptr %29, !2180, !DIExpression(), !5252)
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !5278
    #dbg_value(ptr addrspace(271) %35, !2181, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5252)
  %36 = getelementptr inbounds nuw i8, ptr %34, i64 4, !dbg !5256
  %37 = load i32, ptr %36, align 4, !dbg !5279
    #dbg_value(i32 %37, !2181, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5252)
  %38 = getelementptr inbounds nuw i8, ptr %34, i64 8, !dbg !5258
  %39 = load i32, ptr %38, align 4, !dbg !5280
    #dbg_value(i32 %39, !2181, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5252)
    #dbg_value(ptr %34, !2189, !DIExpression(), !5260)
    #dbg_value(ptr %29, !2192, !DIExpression(), !5260)
  store ptr addrspace(271) %30, ptr %34, align 4, !dbg !5281
  %40 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !5263
  %41 = load i32, ptr %40, align 4, !dbg !5282
  store i32 %41, ptr %36, align 4, !dbg !5283
  %42 = getelementptr inbounds nuw i8, ptr %15, i64 24, !dbg !5266
  %43 = load i32, ptr %42, align 8, !dbg !5284
  store i32 %43, ptr %38, align 4, !dbg !5285
  store ptr addrspace(271) %35, ptr %29, align 16, !dbg !5286
  store i32 %37, ptr %40, align 4, !dbg !5287
  store i32 %39, ptr %42, align 8, !dbg !5288
  br label %44, !dbg !5272

44:                                               ; preds = %32, %28
    #dbg_value(i64 2, !5233, !DIExpression(), !5234)
  %45 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !5273
  %46 = load ptr addrspace(271), ptr %45, align 16, !dbg !5246
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !5289
  br i1 %47, label %60, label %48, !dbg !5290

48:                                               ; preds = %44
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !5276
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !5277
    #dbg_value(ptr %50, !2175, !DIExpression(), !5252)
    #dbg_value(ptr %45, !2180, !DIExpression(), !5252)
  %51 = load ptr addrspace(271), ptr %50, align 4, !dbg !5291
    #dbg_value(ptr addrspace(271) %51, !2181, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5252)
  %52 = getelementptr inbounds nuw i8, ptr %50, i64 4, !dbg !5256
  %53 = load i32, ptr %52, align 4, !dbg !5292
    #dbg_value(i32 %53, !2181, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5252)
  %54 = getelementptr inbounds nuw i8, ptr %50, i64 8, !dbg !5258
  %55 = load i32, ptr %54, align 4, !dbg !5293
    #dbg_value(i32 %55, !2181, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5252)
    #dbg_value(ptr %50, !2189, !DIExpression(), !5260)
    #dbg_value(ptr %45, !2192, !DIExpression(), !5260)
  store ptr addrspace(271) %46, ptr %50, align 4, !dbg !5294
  %56 = getelementptr inbounds nuw i8, ptr %15, i64 36, !dbg !5263
  %57 = load i32, ptr %56, align 4, !dbg !5295
  store i32 %57, ptr %52, align 4, !dbg !5296
  %58 = getelementptr inbounds nuw i8, ptr %15, i64 40, !dbg !5266
  %59 = load i32, ptr %58, align 8, !dbg !5297
  store i32 %59, ptr %54, align 4, !dbg !5298
  store ptr addrspace(271) %51, ptr %45, align 16, !dbg !5299
  store i32 %53, ptr %56, align 4, !dbg !5300
  store i32 %55, ptr %58, align 8, !dbg !5301
  br label %60, !dbg !5272

60:                                               ; preds = %44, %48, %12, %1, %7
  %61 = phi i32 [ 0, %1 ], [ 0, %7 ], [ 0, %12 ], [ 1, %48 ], [ 1, %44 ]
  ret i32 %61, !dbg !5302
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Port_ResModelFile(i32 noundef %0) local_unnamed_addr #6 !dbg !5303 {
    #dbg_value(i32 %0, !5305, !DIExpression(), !5307)
  %2 = tail call ptr @BtlRes_GetSlot(i32 noundef %0) #14, !dbg !5308
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5309
    #dbg_value(ptr addrspace(271) %3, !5306, !DIExpression(), !5307)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5310
  br i1 %4, label %8, label %5, !dbg !5311

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !5312
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !5312
  br label %8, !dbg !5313

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ -1, %1 ], !dbg !5314
  ret i32 %9, !dbg !5315
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_LoadSingle(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !5316 {
    #dbg_value(i32 %0, !5320, !DIExpression(), !5323)
    #dbg_value(ptr %1, !5321, !DIExpression(), !5323)
    #dbg_value(i32 %2, !5322, !DIExpression(), !5323)
  %4 = icmp sgt i32 %2, 0, !dbg !5324
  br i1 %4, label %5, label %20, !dbg !5326

5:                                                ; preds = %3
  %6 = icmp eq i32 %0, 0, !dbg !5327
  br i1 %6, label %9, label %7, !dbg !5330

7:                                                ; preds = %5
  %8 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 48) #12, !dbg !5331
  br label %12, !dbg !5333

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !5334
  store ptr addrspace(271) null, ptr %10, align 4, !dbg !5336
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !5337
  store ptr addrspace(271) null, ptr %11, align 4, !dbg !5338
  br label %12

12:                                               ; preds = %7, %9
    #dbg_value(ptr %1, !1908, !DIExpression(), !5339)
    #dbg_value(i32 %2, !1913, !DIExpression(), !5339)
    #dbg_value(i32 -1, !1914, !DIExpression(), !5339)
    #dbg_value(i32 -1, !1915, !DIExpression(), !5339)
    #dbg_value(ptr %1, !1918, !DIExpression(), !5341)
    #dbg_value(i32 %2, !1924, !DIExpression(), !5341)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !5343
  store i32 %2, ptr %13, align 4, !dbg !5344
  %14 = tail call i32 @File_GetSize(i32 noundef %2) #12, !dbg !5345
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !5346
  store i32 %14, ptr %15, align 4, !dbg !5346
    #dbg_value(ptr %1, !1918, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !5347)
    #dbg_value(i32 -1, !1924, !DIExpression(), !5347)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !5349
  store i32 0, ptr %16, align 4, !dbg !5350
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !5351
  store i32 -1, ptr %17, align 4, !dbg !5351
    #dbg_value(ptr %1, !1918, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !5352)
    #dbg_value(i32 -1, !1924, !DIExpression(), !5352)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !5354
  store i32 0, ptr %18, align 4, !dbg !5355
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !5356
  store i32 -1, ptr %19, align 4, !dbg !5356
  tail call void @BtlRes_LoadFile(ptr noundef %1, i32 noundef %0) #14, !dbg !5357
  br label %20, !dbg !5358

20:                                               ; preds = %12, %3
  ret void, !dbg !5359
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlRes_FreeSingle(ptr noundef %0) local_unnamed_addr #1 !dbg !5360 {
    #dbg_value(ptr %0, !5364, !DIExpression(), !5365)
    #dbg_value(ptr %0, !2045, !DIExpression(), !5366)
    #dbg_value(i32 0, !2050, !DIExpression(), !5366)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !5368
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !5369
  br i1 %3, label %8, label %4, !dbg !5370

4:                                                ; preds = %1
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !5371
  tail call void @Heap_Free(ptr noundef %5) #12, !dbg !5372
    #dbg_value(i32 1, !2050, !DIExpression(), !5366)
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !5373
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !5374
  store i32 0, ptr %6, align 4, !dbg !5375
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5376
  store i32 -1, ptr %7, align 4, !dbg !5377
  br label %8, !dbg !5378

8:                                                ; preds = %1, %4
    #dbg_value(i32 poison, !2050, !DIExpression(), !5366)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !5379
    #dbg_value(ptr %9, !2045, !DIExpression(), !5380)
    #dbg_value(i32 0, !2050, !DIExpression(), !5380)
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !5382
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !5383
  br i1 %11, label %16, label %12, !dbg !5384

12:                                               ; preds = %8
  %13 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !5385
  tail call void @Heap_Free(ptr noundef %13) #12, !dbg !5386
    #dbg_value(i32 1, !2050, !DIExpression(), !5380)
  store ptr addrspace(271) null, ptr %9, align 4, !dbg !5387
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !5388
  store i32 0, ptr %14, align 4, !dbg !5389
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !5390
  store i32 -1, ptr %15, align 4, !dbg !5391
  br label %16, !dbg !5392

16:                                               ; preds = %8, %12
    #dbg_value(i32 poison, !2050, !DIExpression(), !5380)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !5393
    #dbg_value(ptr %17, !2045, !DIExpression(), !5394)
    #dbg_value(i32 0, !2050, !DIExpression(), !5394)
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !5396
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !5397
  br i1 %19, label %24, label %20, !dbg !5398

20:                                               ; preds = %16
  %21 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !5399
  tail call void @Heap_Free(ptr noundef %21) #12, !dbg !5400
    #dbg_value(i32 1, !2050, !DIExpression(), !5394)
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !5401
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5402
  store i32 0, ptr %22, align 4, !dbg !5403
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !5404
  store i32 -1, ptr %23, align 4, !dbg !5405
  br label %24, !dbg !5406

24:                                               ; preds = %16, %20
    #dbg_value(i32 poison, !2050, !DIExpression(), !5394)
  %25 = tail call ptr @memset(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 48) #12, !dbg !5407
  ret void, !dbg !5408
}

; Function Attrs: noimplicitfloat
declare !dbg !5409 dso_local void @Port_StoryDetachedClear() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryDetachedPrepare() local_unnamed_addr #1 !dbg !5410 {
  %1 = load i32, ptr @sStoryForearmRes, align 4, !dbg !5411
  %2 = icmp slt i32 %1, 0, !dbg !5413
  br i1 %2, label %3, label %5, !dbg !5414

3:                                                ; preds = %0
  %4 = tail call i32 @BtlRes_Request(i32 noundef 0, i32 noundef 1124074553, i32 noundef -1, i32 noundef -1) #14, !dbg !5415
  store i32 %4, ptr @sStoryForearmRes, align 4, !dbg !5416
  br label %5, !dbg !5417

5:                                                ; preds = %3, %0
  ret void, !dbg !5418
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryDetachedReady() local_unnamed_addr #1 !dbg !5419 {
  %1 = load i32, ptr @sStoryForearmRes, align 4, !dbg !5422
  %2 = icmp sgt i32 %1, -1, !dbg !5423
  br i1 %2, label %3, label %7, !dbg !5424

3:                                                ; preds = %0
  %4 = tail call i32 @File_UpdateRequests() #12, !dbg !5425
  %5 = icmp ne i32 %4, 0, !dbg !5426
  %6 = zext i1 %5 to i32, !dbg !5427
  br label %7

7:                                                ; preds = %3, %0
  %8 = phi i32 [ 0, %0 ], [ %6, %3 ], !dbg !5428
  ret i32 %8, !dbg !5429
}

; Function Attrs: noimplicitfloat
declare !dbg !5430 dso_local i32 @File_UpdateRequests() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryDetachedSpawn(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #1 !dbg !5431 {
    #dbg_value(i32 %0, !5435, !DIExpression(), !5446)
    #dbg_value(i32 %1, !5436, !DIExpression(), !5446)
    #dbg_value(float %2, !5437, !DIExpression(), !5446)
  %4 = load i32, ptr @sStoryForearmObj, align 4, !dbg !5447
  %5 = icmp slt i32 %4, 0, !dbg !5449
  %6 = load i32, ptr @sStoryForearmRes, align 4
  %7 = icmp sgt i32 %6, -1
  %8 = select i1 %5, i1 %7, i1 false, !dbg !5450
  br i1 %8, label %9, label %35, !dbg !5450

9:                                                ; preds = %3
  %10 = tail call i32 @File_UpdateRequests() #12, !dbg !5451
  %11 = icmp eq i32 %10, 0, !dbg !5453
  br i1 %11, label %35, label %12, !dbg !5454

12:                                               ; preds = %9
  %13 = load i32, ptr @sStoryForearmRes, align 4, !dbg !5455
  %14 = tail call ptr @BtlRes_GetSlot(i32 noundef %13) #14, !dbg !5456
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !5457
    #dbg_value(ptr addrspace(271) %15, !5438, !DIExpression(), !5446)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !5458
  br i1 %16, label %35, label %17, !dbg !5459

17:                                               ; preds = %12
    #dbg_value(i32 1, !1586, !DIExpression(), !5460)
    #dbg_value(ptr %14, !1587, !DIExpression(), !5460)
    #dbg_value(i32 1, !1588, !DIExpression(), !5460)
  %18 = tail call i32 @BtlObj_AllocId() #14, !dbg !5462
    #dbg_value(i32 %18, !1589, !DIExpression(), !5460)
  %19 = icmp slt i32 %18, 0, !dbg !5463
  br i1 %19, label %34, label %20, !dbg !5464

20:                                               ; preds = %17
    #dbg_value(i32 %18, !1455, !DIExpression(), !5465)
  %21 = zext nneg i32 %18 to i64, !dbg !5467
  %22 = getelementptr inbounds nuw ptr addrspace(271), ptr @sPortObjTbl, i64 %21, !dbg !5467
  %23 = load ptr addrspace(271), ptr %22, align 4, !dbg !5468
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !5469
    #dbg_value(ptr addrspace(271) poison, !1590, !DIExpression(), !5460)
  tail call void @BtlObj_Setup(ptr noundef %24, i32 noundef 1, ptr noundef %14, i32 noundef %18, i32 noundef 1) #14, !dbg !5470
  store i32 %18, ptr @sStoryForearmObj, align 4, !dbg !5471
    #dbg_value(i32 %18, !1455, !DIExpression(), !5472)
  %25 = load ptr addrspace(271), ptr %22, align 4, !dbg !5474
    #dbg_value(ptr addrspace(271) %25, !5439, !DIExpression(), !5446)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 3184, !dbg !5475
  store i32 1, ptr addrspace(271) %26, align 8, !dbg !5476
  %27 = tail call float @BtlCharApi_GetHeight(i32 noundef %0) #12, !dbg !5477
    #dbg_value(float %27, !5440, !DIExpression(), !5478)
    #dbg_value(float %2, !5443, !DIExpression(), !5478)
  %28 = load i32, ptr @sStoryForearmObj, align 4, !dbg !5479
    #dbg_value(i32 %28, !5444, !DIExpression(), !5478)
    #dbg_value(i32 %0, !5445, !DIExpression(), !5478)
  %29 = tail call i32 @Port_StoryDetachedCapture(i32 noundef %0, i32 noundef %28, float noundef %2, float noundef %27) #12, !dbg !5480
  %30 = icmp eq i32 %29, 0, !dbg !5481
  br i1 %30, label %31, label %35, !dbg !5482

31:                                               ; preds = %20
  %32 = load i32, ptr @sStoryForearmObj, align 4, !dbg !5483
  %33 = tail call i32 @BtlObj_Destroy(i32 noundef %32) #14, !dbg !5485
  br label %34, !dbg !5486

34:                                               ; preds = %17, %31
  store i32 -1, ptr @sStoryForearmObj, align 4, !dbg !5487
  br label %35, !dbg !5488

35:                                               ; preds = %34, %20, %3, %9, %12
  %36 = phi i32 [ 0, %9 ], [ 0, %3 ], [ 1, %20 ], [ 0, %12 ], [ 0, %34 ], !dbg !5489
  ret i32 %36, !dbg !5488
}

; Function Attrs: noimplicitfloat
declare !dbg !5490 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !5493 dso_local i32 @Port_StoryDetachedCapture(i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !5496 dso_local i32 @Port_StoryTienArmSceneActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !5497 dso_local void @Port_StoryDetachedMove() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !5498 dso_local i32 @Port_FightExtras() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !5499 dso_local i32 @Port_GameBigFree(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !5502 dso_local i32 @Port_HeapFree(ptr noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!390, !391, !392, !393, !394, !395, !396}
!llvm.ident = !{!397}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sPortObjTbl", scope: !2, file: !238, line: 31, type: !388, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !234, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/btl_obj.c", directory: "/src")
!4 = !{!5, !176, !178, !179, !97, !180, !200, !96, !21, !66, !19, !209, !210, !53, !230, !54}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjNode", file: !7, line: 251, baseType: !8)
!7 = !DIFile(filename: "include/battle/btl_obj.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjNode", file: !7, line: 246, size: 46080, elements: !9)
!9 = !{!10, !18, !22, !23}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !8, file: !7, line: 247, baseType: !11, size: 64)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "ListNode", file: !12, line: 10, baseType: !13)
!12 = !DIFile(filename: "include/sys/list.h", directory: "/src")
!13 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ListNode", file: !12, line: 7, size: 64, elements: !14)
!14 = !{!15, !17}
!15 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !13, file: !12, line: 8, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !13, file: !12, line: 9, baseType: !16, size: 32, offset: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !8, file: !7, line: 248, baseType: !19, size: 32, offset: 64)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !20, line: 17, baseType: !21)
!20 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!21 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !8, file: !7, line: 249, baseType: !19, size: 32, offset: 96)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "obj", scope: !8, file: !7, line: 250, baseType: !24, size: 45952, offset: 128)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObj", file: !7, line: 202, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObj", file: !7, line: 185, size: 45952, elements: !26)
!26 = !{!27, !28, !29, !30, !31, !32, !33, !98, !102, !146, !150, !151, !155, !171, !175, !177}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !25, file: !7, line: 186, baseType: !19, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !25, file: !7, line: 187, baseType: !19, size: 32, offset: 32)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !25, file: !7, line: 188, baseType: !19, size: 32, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !25, file: !7, line: 189, baseType: !19, size: 32, offset: 96)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !25, file: !7, line: 190, baseType: !19, size: 32, offset: 128)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !25, file: !7, line: 191, baseType: !19, size: 32, offset: 160)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "mdl", scope: !25, file: !7, line: 192, baseType: !34, size: 1248, offset: 192)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjMdl", file: !7, line: 159, baseType: !35)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjMdl", file: !7, line: 153, size: 1248, elements: !36)
!36 = !{!37, !43, !65, !91, !95}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !35, file: !7, line: 154, baseType: !38, size: 320)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 320, elements: !41)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !20, line: 14, baseType: !40)
!40 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!41 = !{!42}
!42 = !DISubrange(count: 40)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !35, file: !7, line: 155, baseType: !44, size: 32, offset: 320)
!44 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjModel", file: !7, line: 109, baseType: !46)
!46 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjModel", file: !7, line: 101, size: 480, elements: !47)
!47 = !{!48, !52, !55, !58, !59, !63, !64}
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !46, file: !7, line: 102, baseType: !49, size: 96)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 96, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 12)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !46, file: !7, line: 103, baseType: !53, size: 32, offset: 96)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !20, line: 18, baseType: !54)
!54 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "fadeNear", scope: !46, file: !7, line: 104, baseType: !56, size: 32, offset: 128)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !20, line: 21, baseType: !57)
!57 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "fadeFar", scope: !46, file: !7, line: 105, baseType: !56, size: 32, offset: 160)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !46, file: !7, line: 106, baseType: !60, size: 128, offset: 192)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 128, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 16)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "alphaRow", scope: !46, file: !7, line: 107, baseType: !19, size: 32, offset: 320)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !46, file: !7, line: 108, baseType: !60, size: 128, offset: 352)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "bounds", scope: !35, file: !7, line: 156, baseType: !66, size: 32, offset: 352)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjBound", file: !7, line: 98, baseType: !68)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjBound", file: !7, line: 86, size: 768, elements: !69)
!69 = !{!70, !71, !74, !75, !76, !77, !78, !87, !88, !89, !90}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !68, file: !7, line: 87, baseType: !19, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !68, file: !7, line: 88, baseType: !72, size: 16, offset: 32)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !20, line: 16, baseType: !73)
!73 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !68, file: !7, line: 89, baseType: !72, size: 16, offset: 48)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !68, file: !7, line: 90, baseType: !72, size: 16, offset: 64)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !68, file: !7, line: 91, baseType: !72, size: 16, offset: 80)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk0C", scope: !68, file: !7, line: 92, baseType: !19, size: 32, offset: 96)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !68, file: !7, line: 93, baseType: !79, size: 128, offset: 128)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !80, line: 13, baseType: !81)
!80 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !80, line: 8, size: 128, elements: !82)
!82 = !{!83, !84, !85, !86}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !81, file: !80, line: 9, baseType: !57, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !81, file: !80, line: 10, baseType: !57, size: 32, offset: 32)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !81, file: !80, line: 11, baseType: !57, size: 32, offset: 64)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !81, file: !80, line: 12, baseType: !57, size: 32, offset: 96)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !68, file: !7, line: 94, baseType: !79, size: 128, offset: 256)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !68, file: !7, line: 95, baseType: !79, size: 128, offset: 384)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !68, file: !7, line: 96, baseType: !79, size: 128, offset: 512)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "extent", scope: !68, file: !7, line: 97, baseType: !79, size: 128, offset: 640)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !35, file: !7, line: 157, baseType: !92, size: 832, offset: 384)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 832, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 104)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "anims", scope: !35, file: !7, line: 158, baseType: !96, size: 32, offset: 1216)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unkB4", scope: !25, file: !7, line: 193, baseType: !99, size: 19552, offset: 1440)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 19552, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 2444)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !25, file: !7, line: 194, baseType: !103, size: 1952, offset: 20992)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjState", file: !7, line: 174, baseType: !104)
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjState", file: !7, line: 162, size: 1952, elements: !105)
!105 = !{!106, !107, !108, !112, !129, !131, !140, !141, !142, !143, !144}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !104, file: !7, line: 163, baseType: !53, size: 32)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "viewFlags", scope: !104, file: !7, line: 164, baseType: !53, size: 32, offset: 32)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !104, file: !7, line: 165, baseType: !109, size: 64, offset: 64)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 64, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 8)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "views", scope: !104, file: !7, line: 166, baseType: !113, size: 1280, offset: 128)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !114, size: 1280, elements: !127)
!114 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjView", file: !7, line: 141, baseType: !115)
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjView", file: !7, line: 133, size: 640, elements: !116)
!116 = !{!117, !118, !122, !123, !124, !125, !126}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !115, file: !7, line: 134, baseType: !53, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !115, file: !7, line: 135, baseType: !119, size: 224, offset: 32)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 224, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 28)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !115, file: !7, line: 136, baseType: !79, size: 128, offset: 256)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !115, file: !7, line: 137, baseType: !60, size: 128, offset: 384)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !115, file: !7, line: 138, baseType: !56, size: 32, offset: 512)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !115, file: !7, line: 139, baseType: !56, size: 32, offset: 544)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !115, file: !7, line: 140, baseType: !109, size: 64, offset: 576)
!127 = !{!128}
!128 = !DISubrange(count: 2)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !104, file: !7, line: 167, baseType: !130, size: 32, offset: 1408)
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 32)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !104, file: !7, line: 168, baseType: !132, size: 192, offset: 1440)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjBox", file: !7, line: 124, baseType: !133)
!133 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjBox", file: !7, line: 121, size: 192, elements: !134)
!134 = !{!135, !139}
!135 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !133, file: !7, line: 122, baseType: !136, size: 96)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 96, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 3)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !133, file: !7, line: 123, baseType: !136, size: 96, offset: 96)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unkCC", scope: !104, file: !7, line: 169, baseType: !60, size: 128, offset: 1632)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC", scope: !104, file: !7, line: 170, baseType: !56, size: 32, offset: 1760)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !104, file: !7, line: 171, baseType: !60, size: 128, offset: 1792)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "alphaAdd", scope: !104, file: !7, line: 172, baseType: !39, size: 8, offset: 1920)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unkF1", scope: !104, file: !7, line: 173, baseType: !145, size: 24, offset: 1928)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 24, elements: !137)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unkB34", scope: !25, file: !7, line: 195, baseType: !147, size: 2528, offset: 22944)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 2528, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 316)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "noAnim", scope: !25, file: !7, line: 196, baseType: !19, size: 32, offset: 25472)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unkC74", scope: !25, file: !7, line: 197, baseType: !152, size: 5856, offset: 25504)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 5856, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 732)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !25, file: !7, line: 198, baseType: !156, size: 1344, offset: 31360)
!156 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjBody", file: !7, line: 182, baseType: !157)
!157 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjBody", file: !7, line: 177, size: 1344, elements: !158)
!158 = !{!159, !163, !169, !170}
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !157, file: !7, line: 178, baseType: !160, size: 896)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 896, elements: !161)
!161 = !{!162}
!162 = !DISubrange(count: 112)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !157, file: !7, line: 179, baseType: !164, size: 192, align: 64, offset: 896)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjBox8", file: !7, line: 130, baseType: !165)
!165 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjBox8", file: !7, line: 127, size: 192, align: 64, elements: !166)
!166 = !{!167, !168}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !165, file: !7, line: 128, baseType: !136, size: 96)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !165, file: !7, line: 129, baseType: !136, size: 96, offset: 96)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unk88", scope: !157, file: !7, line: 180, baseType: !119, size: 224, offset: 1088)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !157, file: !7, line: 181, baseType: !56, size: 32, offset: 1312)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF8", scope: !25, file: !7, line: 199, baseType: !172, size: 13120, offset: 32704)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 13120, elements: !173)
!173 = !{!174}
!174 = !DISubrange(count: 1640)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "charaWork", scope: !25, file: !7, line: 200, baseType: !176, size: 32, offset: 45824)
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 32)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unk1664", scope: !25, file: !7, line: 201, baseType: !49, size: 96, offset: 45856)
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!179 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !181, size: 32)
!181 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjPoolE0", file: !7, line: 280, baseType: !182)
!182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjPoolE0", file: !7, line: 274, size: 1792, elements: !183)
!183 = !{!184, !190, !194, !195, !196}
!184 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !182, file: !7, line: 275, baseType: !185, size: 32)
!185 = !DIDerivedType(tag: DW_TAG_typedef, name: "SListNode", file: !12, line: 25, baseType: !186)
!186 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SListNode", file: !12, line: 23, size: 32, elements: !187)
!187 = !{!188}
!188 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !186, file: !12, line: 24, baseType: !189, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !186, size: 32)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !182, file: !7, line: 276, baseType: !191, size: 1120, offset: 32)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 1120, elements: !192)
!192 = !{!193}
!193 = !DISubrange(count: 140)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !182, file: !7, line: 277, baseType: !79, size: 128, offset: 1152)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !182, file: !7, line: 278, baseType: !79, size: 128, offset: 1280)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !182, file: !7, line: 279, baseType: !197, size: 384, offset: 1408)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 384, elements: !198)
!198 = !{!199}
!199 = !DISubrange(count: 48)
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !201, size: 32)
!201 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjPool70", file: !7, line: 291, baseType: !202)
!202 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjPool70", file: !7, line: 288, size: 896, elements: !203)
!203 = !{!204, !205}
!204 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !202, file: !7, line: 289, baseType: !185, size: 32)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !202, file: !7, line: 290, baseType: !206, size: 864, offset: 32)
!206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 864, elements: !207)
!207 = !{!208}
!208 = !DISubrange(count: 108)
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !211, size: 32)
!211 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjFlagBits", file: !7, line: 83, baseType: !212)
!212 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjFlagBits", file: !7, line: 66, size: 64, align: 64, elements: !213)
!213 = !{!214, !215, !216, !217, !218, !219, !220, !221, !222, !223, !224, !225, !226, !227, !228, !229}
!214 = !DIDerivedType(tag: DW_TAG_member, name: "bit0", scope: !212, file: !7, line: 67, baseType: !53, size: 1, flags: DIFlagBitField, extraData: i64 0)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "visible", scope: !212, file: !7, line: 68, baseType: !53, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "bit2", scope: !212, file: !7, line: 69, baseType: !53, size: 1, offset: 2, flags: DIFlagBitField, extraData: i64 0)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !212, file: !7, line: 70, baseType: !53, size: 1, offset: 3, flags: DIFlagBitField, extraData: i64 0)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "bits4", scope: !212, file: !7, line: 71, baseType: !53, size: 12, offset: 4, flags: DIFlagBitField, extraData: i64 0)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "colorStage", scope: !212, file: !7, line: 72, baseType: !53, size: 1, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "colorA", scope: !212, file: !7, line: 73, baseType: !53, size: 1, offset: 17, flags: DIFlagBitField, extraData: i64 0)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "colorB", scope: !212, file: !7, line: 74, baseType: !53, size: 1, offset: 18, flags: DIFlagBitField, extraData: i64 0)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "black", scope: !212, file: !7, line: 75, baseType: !53, size: 1, offset: 19, flags: DIFlagBitField, extraData: i64 0)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "pass1", scope: !212, file: !7, line: 76, baseType: !53, size: 1, offset: 20, flags: DIFlagBitField, extraData: i64 0)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "pass2", scope: !212, file: !7, line: 77, baseType: !53, size: 1, offset: 21, flags: DIFlagBitField, extraData: i64 0)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "colorC", scope: !212, file: !7, line: 78, baseType: !53, size: 1, offset: 22, flags: DIFlagBitField, extraData: i64 0)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "bit23", scope: !212, file: !7, line: 79, baseType: !53, size: 1, offset: 23, flags: DIFlagBitField, extraData: i64 0)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "bit24", scope: !212, file: !7, line: 80, baseType: !53, size: 1, offset: 24, flags: DIFlagBitField, extraData: i64 0)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "checkNear", scope: !212, file: !7, line: 81, baseType: !53, size: 1, offset: 25, flags: DIFlagBitField, extraData: i64 0)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "bits26", scope: !212, file: !7, line: 82, baseType: !53, size: 6, offset: 26, flags: DIFlagBitField, extraData: i64 0)
!230 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !231, size: 32)
!231 = !DISubroutineType(types: !232)
!232 = !{!97, !19, !233, !19}
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!234 = !{!235, !283, !288, !290, !293, !299, !304, !309, !337, !353, !0, !356, !361, !363, !365, !370, !374, !376, !379, !384, !386}
!235 = !DIGlobalVariableExpression(var: !236, expr: !DIExpression())
!236 = distinct !DIGlobalVariable(name: "dump", scope: !237, file: !238, line: 706, type: !21, isLocal: true, isDefinition: true)
!237 = distinct !DISubprogram(name: "BtlObj_UpdateBounds", scope: !238, file: !238, line: 685, type: !239, scopeLine: 685, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !243, keyInstructions: true)
!238 = !DIFile(filename: "src/battle/btl_obj.c", directory: "/src")
!239 = !DISubroutineType(types: !240)
!240 = !{null, !241, !242}
!241 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 64)
!243 = !{!244, !245, !246, !247, !248, !256, !257, !258, !262, !264, !265, !266, !276}
!244 = !DILocalVariable(name: "obj", arg: 1, scope: !237, file: !238, line: 685, type: !241)
!245 = !DILocalVariable(name: "state", arg: 2, scope: !237, file: !238, line: 685, type: !242)
!246 = !DILocalVariable(name: "rel", scope: !237, file: !238, line: 686, type: !79)
!247 = !DILocalVariable(name: "center", scope: !237, file: !238, line: 687, type: !79)
!248 = !DILocalVariable(name: "mtx", scope: !237, file: !238, line: 688, type: !249)
!249 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !80, line: 27, baseType: !250)
!250 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !80, line: 25, size: 512, elements: !251)
!251 = !{!252}
!252 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !250, file: !80, line: 26, baseType: !253, size: 512)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !57, size: 512, elements: !254)
!254 = !{!255, !255}
!255 = !DISubrange(count: 4)
!256 = !DILocalVariable(name: "unk60", scope: !237, file: !238, line: 689, type: !79)
!257 = !DILocalVariable(name: "ext", scope: !237, file: !238, line: 690, type: !79)
!258 = !DILocalVariable(name: "unk80", scope: !237, file: !238, line: 691, type: !259)
!259 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 896, elements: !260)
!260 = !{!261}
!261 = !DISubrange(count: 7)
!262 = !DILocalVariable(name: "corner", scope: !237, file: !238, line: 692, type: !263)
!263 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 1024, elements: !110)
!264 = !DILocalVariable(name: "out", scope: !237, file: !238, line: 693, type: !263)
!265 = !DILocalVariable(name: "bound", scope: !237, file: !238, line: 694, type: !66)
!266 = !DILocalVariable(name: "part", scope: !237, file: !238, line: 695, type: !267)
!267 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !268, size: 32)
!268 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjPart", file: !7, line: 150, baseType: !269)
!269 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjPart", file: !7, line: 144, size: 640, elements: !270)
!270 = !{!271, !272, !273, !274, !275}
!271 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !269, file: !7, line: 145, baseType: !109, size: 64)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "unk08", scope: !269, file: !7, line: 146, baseType: !19, size: 32, offset: 64)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !269, file: !7, line: 147, baseType: !39, size: 8, offset: 96)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "unk0D", scope: !269, file: !7, line: 148, baseType: !145, size: 24, offset: 104)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !269, file: !7, line: 149, baseType: !249, size: 512, offset: 128)
!276 = !DILocalVariable(name: "k", scope: !277, file: !238, line: 706, type: !21)
!277 = distinct !DILexicalBlock(scope: !278, file: !238, line: 704, column: 17)
!278 = distinct !DILexicalBlock(scope: !279, file: !238, line: 701, column: 68)
!279 = distinct !DILexicalBlock(scope: !280, file: !238, line: 701, column: 17)
!280 = distinct !DILexicalBlock(scope: !281, file: !238, line: 699, column: 34)
!281 = distinct !DILexicalBlock(scope: !282, file: !238, line: 699, column: 13)
!282 = distinct !DILexicalBlock(scope: !237, file: !238, line: 698, column: 15)
!283 = !DIGlobalVariableExpression(var: !284, expr: !DIExpression())
!284 = distinct !DIGlobalVariable(name: "seen", scope: !237, file: !238, line: 706, type: !285, isLocal: true, isDefinition: true)
!285 = !DICompositeType(tag: DW_TAG_array_type, baseType: !97, size: 1024, elements: !286)
!286 = !{!287}
!287 = !DISubrange(count: 32)
!288 = !DIGlobalVariableExpression(var: !289, expr: !DIExpression())
!289 = distinct !DIGlobalVariable(name: "seenN", scope: !237, file: !238, line: 706, type: !21, isLocal: true, isDefinition: true)
!290 = !DIGlobalVariableExpression(var: !291, expr: !DIExpression())
!291 = distinct !DIGlobalVariable(name: "seenFrames", scope: !237, file: !238, line: 706, type: !292, isLocal: true, isDefinition: true)
!292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 1024, elements: !286)
!293 = !DIGlobalVariableExpression(var: !294, expr: !DIExpression())
!294 = distinct !DIGlobalVariable(scope: null, file: !238, line: 707, type: !295, isLocal: true, isDefinition: true)
!295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 160, elements: !297)
!296 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!297 = !{!298}
!298 = !DISubrange(count: 20)
!299 = !DIGlobalVariableExpression(var: !300, expr: !DIExpression())
!300 = distinct !DIGlobalVariable(scope: null, file: !238, line: 710, type: !301, isLocal: true, isDefinition: true)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 120, elements: !302)
!302 = !{!303}
!303 = !DISubrange(count: 15)
!304 = !DIGlobalVariableExpression(var: !305, expr: !DIExpression())
!305 = distinct !DIGlobalVariable(scope: null, file: !238, line: 711, type: !306, isLocal: true, isDefinition: true)
!306 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 104, elements: !307)
!307 = !{!308}
!308 = !DISubrange(count: 13)
!309 = !DIGlobalVariableExpression(var: !310, expr: !DIExpression())
!310 = distinct !DIGlobalVariable(name: "room", scope: !311, file: !238, line: 1600, type: !335, isLocal: true, isDefinition: true)
!311 = distinct !DISubprogram(name: "Port_ResRequest", scope: !238, file: !238, line: 1599, type: !312, scopeLine: 1599, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !314, keyInstructions: true)
!312 = !DISubroutineType(types: !313)
!313 = !{!19, !19, !19, !19}
!314 = !{!315, !316, !317, !318, !334}
!315 = !DILocalVariable(name: "model", arg: 1, scope: !311, file: !238, line: 1599, type: !19)
!316 = !DILocalVariable(name: "anim0", arg: 2, scope: !311, file: !238, line: 1599, type: !19)
!317 = !DILocalVariable(name: "anim1", arg: 3, scope: !311, file: !238, line: 1599, type: !19)
!318 = !DILocalVariable(name: "slot", scope: !311, file: !238, line: 1601, type: !319)
!319 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !320, size: 32)
!320 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlResSlot", file: !7, line: 217, baseType: !321)
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlResSlot", file: !7, line: 213, size: 448, elements: !322)
!322 = !{!323, !332, !333}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !321, file: !7, line: 214, baseType: !324, size: 384)
!324 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 384, elements: !137)
!325 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlResFile", file: !7, line: 210, baseType: !326)
!326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlResFile", file: !7, line: 205, size: 128, elements: !327)
!327 = !{!328, !329, !330, !331}
!328 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !326, file: !7, line: 206, baseType: !97, size: 32)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !326, file: !7, line: 207, baseType: !19, size: 32, offset: 32)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !326, file: !7, line: 208, baseType: !19, size: 32, offset: 64)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "orig", scope: !326, file: !7, line: 209, baseType: !97, size: 32, offset: 96)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !321, file: !7, line: 215, baseType: !53, size: 32, offset: 384)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "number", scope: !321, file: !7, line: 216, baseType: !19, size: 32, offset: 416)
!334 = !DILocalVariable(name: "i", scope: !311, file: !238, line: 1602, type: !19)
!335 = !DICompositeType(tag: DW_TAG_array_type, baseType: !336, size: 96, elements: !137)
!336 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!337 = !DIGlobalVariableExpression(var: !338, expr: !DIExpression())
!338 = distinct !DIGlobalVariable(name: "room", scope: !339, file: !238, line: 1623, type: !335, isLocal: true, isDefinition: true)
!339 = distinct !DISubprogram(name: "Port_ResReload", scope: !238, file: !238, line: 1622, type: !340, scopeLine: 1622, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !342, keyInstructions: true)
!340 = !DISubroutineType(types: !341)
!341 = !{!19, !19, !19, !19, !19}
!342 = !{!343, !344, !345, !346, !347, !348, !350, !352}
!343 = !DILocalVariable(name: "number", arg: 1, scope: !339, file: !238, line: 1622, type: !19)
!344 = !DILocalVariable(name: "model", arg: 2, scope: !339, file: !238, line: 1622, type: !19)
!345 = !DILocalVariable(name: "anim0", arg: 3, scope: !339, file: !238, line: 1622, type: !19)
!346 = !DILocalVariable(name: "anim1", arg: 4, scope: !339, file: !238, line: 1622, type: !19)
!347 = !DILocalVariable(name: "slot", scope: !339, file: !238, line: 1624, type: !319)
!348 = !DILocalVariable(name: "next", scope: !339, file: !238, line: 1625, type: !349)
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 32)
!350 = !DILocalVariable(name: "id", scope: !339, file: !238, line: 1626, type: !351)
!351 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !137)
!352 = !DILocalVariable(name: "i", scope: !339, file: !238, line: 1627, type: !19)
!353 = !DIGlobalVariableExpression(var: !354, expr: !DIExpression())
!354 = distinct !DIGlobalVariable(scope: null, file: !238, line: 1692, type: !355, isLocal: true, isDefinition: true)
!355 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 384, elements: !198)
!356 = !DIGlobalVariableExpression(var: !357, expr: !DIExpression())
!357 = distinct !DIGlobalVariable(name: "sPortObjExtra", scope: !2, file: !238, line: 279, type: !358, isLocal: true, isDefinition: true)
!358 = !DICompositeType(tag: DW_TAG_array_type, baseType: !97, size: 2048, elements: !359)
!359 = !{!360}
!360 = !DISubrange(count: 64)
!361 = !DIGlobalVariableExpression(var: !362, expr: !DIExpression())
!362 = distinct !DIGlobalVariable(name: "sPortObjExtras", scope: !2, file: !238, line: 280, type: !19, isLocal: true, isDefinition: true)
!363 = !DIGlobalVariableExpression(var: !364, expr: !DIExpression())
!364 = distinct !DIGlobalVariable(name: "sPortFixedModelRoom", scope: !2, file: !238, line: 1308, type: !351, isLocal: true, isDefinition: true)
!365 = !DIGlobalVariableExpression(var: !366, expr: !DIExpression())
!366 = distinct !DIGlobalVariable(name: "sPortResNext", scope: !2, file: !238, line: 1567, type: !367, isLocal: true, isDefinition: true)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 9984, elements: !368)
!368 = !{!369, !138}
!369 = !DISubrange(count: 26)
!370 = !DIGlobalVariableExpression(var: !371, expr: !DIExpression())
!371 = distinct !DIGlobalVariable(name: "sPortResPending", scope: !2, file: !238, line: 1568, type: !372, isLocal: true, isDefinition: true)
!372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 208, elements: !373)
!373 = !{!369}
!374 = !DIGlobalVariableExpression(var: !375, expr: !DIExpression())
!375 = distinct !DIGlobalVariable(name: "sStoryForearmLife", scope: !2, file: !238, line: 1732, type: !21, isLocal: true, isDefinition: true)
!376 = !DIGlobalVariableExpression(var: !377, expr: !DIExpression())
!377 = distinct !DIGlobalVariable(name: "sPortCharaWork", scope: !2, file: !238, line: 297, type: !378, isLocal: true, isDefinition: true)
!378 = !DICompositeType(tag: DW_TAG_array_type, baseType: !176, size: 1024, elements: !286)
!379 = !DIGlobalVariableExpression(var: !380, expr: !DIExpression())
!380 = distinct !DIGlobalVariable(scope: null, file: !238, line: 1585, type: !381, isLocal: true, isDefinition: true)
!381 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 336, elements: !382)
!382 = !{!383}
!383 = !DISubrange(count: 42)
!384 = !DIGlobalVariableExpression(var: !385, expr: !DIExpression())
!385 = distinct !DIGlobalVariable(name: "sStoryForearmObj", scope: !2, file: !238, line: 1732, type: !21, isLocal: true, isDefinition: true)
!386 = !DIGlobalVariableExpression(var: !387, expr: !DIExpression())
!387 = distinct !DIGlobalVariable(name: "sStoryForearmRes", scope: !2, file: !238, line: 1732, type: !21, isLocal: true, isDefinition: true)
!388 = !DICompositeType(tag: DW_TAG_array_type, baseType: !389, size: 1024, elements: !286)
!389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!390 = !{i32 7, !"Dwarf Version", i32 4}
!391 = !{i32 2, !"Debug Info Version", i32 3}
!392 = !{i32 1, !"wchar_size", i32 2}
!393 = !{i32 8, !"PIC Level", i32 2}
!394 = !{i32 7, !"uwtable", i32 2}
!395 = !{i32 1, !"MaxTLSAlign", i32 65536}
!396 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!397 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!398 = distinct !DISubprogram(name: "BtlObj_InitNop", scope: !238, file: !238, line: 123, type: !399, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!399 = !DISubroutineType(types: !400)
!400 = !{null}
!401 = !DILocation(line: 124, column: 1, scope: !398, atomGroup: 1, atomRank: 1)
!402 = distinct !DISubprogram(name: "BtlObj_TermNop", scope: !238, file: !238, line: 127, type: !399, scopeLine: 127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!403 = !DILocation(line: 128, column: 1, scope: !402, atomGroup: 1, atomRank: 1)
!404 = distinct !DISubprogram(name: "BtlObj_RebuildTable", scope: !238, file: !238, line: 131, type: !399, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !405, keyInstructions: true)
!405 = !{!406}
!406 = !DILocalVariable(name: "node", scope: !404, file: !238, line: 132, type: !5)
!407 = !DILocation(line: 134, column: 9, scope: !408)
!408 = distinct !DILexicalBlock(scope: !404, file: !238, line: 134, column: 9)
!409 = !DILocation(line: 134, column: 21, scope: !408, atomGroup: 1, atomRank: 2)
!410 = !DILocation(line: 134, column: 21, scope: !408, atomGroup: 1, atomRank: 1)
!411 = !DILocation(line: 135, column: 9, scope: !412)
!412 = distinct !DILexicalBlock(scope: !408, file: !238, line: 134, column: 27)
!413 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !447)
!414 = distinct !DISubprogram(name: "BtlObj_GetTable", scope: !238, file: !238, line: 439, type: !415, scopeLine: 439, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!415 = !DISubroutineType(types: !416)
!416 = !{!417}
!417 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !418, size: 64)
!418 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjTable", file: !7, line: 271, baseType: !419)
!419 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjTable", file: !7, line: 254, size: 4036096, elements: !420)
!420 = !{!421, !423, !435, !436, !437, !441, !442, !443}
!421 = !DIDerivedType(tag: DW_TAG_member, name: "objs", scope: !419, file: !7, line: 255, baseType: !422, size: 1474560)
!422 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 1474560, elements: !286)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "freeObjs", scope: !419, file: !7, line: 256, baseType: !424, size: 96, offset: 1474560)
!424 = !DIDerivedType(tag: DW_TAG_typedef, name: "List", file: !12, line: 20, baseType: !425)
!425 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "List", file: !12, line: 16, size: 96, elements: !426)
!426 = !{!427, !429, !430}
!427 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !425, file: !12, line: 17, baseType: !428, size: 32)
!428 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !425, file: !12, line: 18, baseType: !428, size: 32, offset: 32)
!430 = !DIDerivedType(tag: DW_TAG_member, scope: !425, file: !12, line: 19, baseType: !431, size: 32, offset: 64)
!431 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !425, file: !12, line: 19, size: 32, elements: !432)
!432 = !{!433, !434}
!433 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !431, file: !12, line: 19, baseType: !19, size: 32)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !431, file: !12, line: 19, baseType: !428, size: 32)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "usedObjs", scope: !419, file: !7, line: 257, baseType: !424, size: 96, offset: 1474656)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "unk10E18", scope: !419, file: !7, line: 258, baseType: !38, size: 320, offset: 1474752)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "charaWork", scope: !419, file: !7, line: 264, baseType: !438, size: 2560512, offset: 1475072)
!438 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 2560512, elements: !439)
!439 = !{!138, !440}
!440 = !DISubrange(count: 106688)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "unk44FC0", scope: !419, file: !7, line: 268, baseType: !19, size: 32, offset: 4035584)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "unk44FC4", scope: !419, file: !7, line: 269, baseType: !56, size: 32, offset: 4035616)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "unk44FC8", scope: !419, file: !7, line: 270, baseType: !444, size: 448, offset: 4035648)
!444 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 448, elements: !445)
!445 = !{!446}
!446 = !DISubrange(count: 56)
!447 = distinct !DILocation(line: 445, column: 13, scope: !448, inlinedAt: !452)
!448 = distinct !DISubprogram(name: "BtlObj_GetUsedList", scope: !238, file: !238, line: 444, type: !449, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!449 = !DISubroutineType(types: !450)
!450 = !{!451}
!451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !424, size: 64)
!452 = distinct !DILocation(line: 136, column: 64, scope: !412)
!453 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !447, atomGroup: 1, atomRank: 2)
!454 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !452, atomGroup: 1, atomRank: 2)
!455 = !DILocation(line: 136, column: 51, scope: !412, atomGroup: 2, atomRank: 3)
!456 = !DILocation(line: 0, scope: !404)
!457 = !DILocation(line: 0, scope: !412)
!458 = !DILocation(line: 136, column: 92, scope: !459, atomGroup: 50, atomRank: 1)
!459 = distinct !DILexicalBlock(scope: !412, file: !238, line: 136, column: 9)
!460 = !DILocation(line: 136, column: 9, scope: !412, atomGroup: 51, atomRank: 1)
!461 = !DILocation(line: 138, column: 44, scope: !462, atomGroup: 5, atomRank: 2)
!462 = distinct !DILexicalBlock(scope: !459, file: !238, line: 137, column: 78)
!463 = !DILocation(line: 138, column: 31, scope: !462)
!464 = !DILocation(line: 138, column: 13, scope: !462)
!465 = !DILocation(line: 138, column: 35, scope: !462, atomGroup: 5, atomRank: 1)
!466 = !DILocation(line: 137, column: 51, scope: !459, atomGroup: 6, atomRank: 3)
!467 = !DILocation(line: 136, column: 92, scope: !459, atomGroup: 3, atomRank: 1)
!468 = !DILocation(line: 136, column: 9, scope: !412, atomGroup: 4, atomRank: 1)
!469 = distinct !{!469, !470, !471}
!470 = !DILocation(line: 136, column: 9, scope: !412)
!471 = !DILocation(line: 139, column: 9, scope: !412)
!472 = !DILocation(line: 141, column: 1, scope: !404, atomGroup: 8, atomRank: 1)
!473 = !DISubprogram(name: "memset", scope: !238, file: !238, line: 41, type: !474, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!474 = !DISubroutineType(types: !475)
!475 = !{!233, !233, !19, !53}
!476 = !DISubprogram(name: "List_GetHead", scope: !12, file: !12, line: 38, type: !477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!477 = !DISubroutineType(types: !478)
!478 = !{!479, !451}
!479 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!480 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !481)
!481 = distinct !DILocation(line: 445, column: 13, scope: !448)
!482 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !481, atomGroup: 1, atomRank: 2)
!483 = !DILocation(line: 445, column: 32, scope: !448, atomGroup: 1, atomRank: 2)
!484 = !DILocation(line: 445, column: 5, scope: !448, atomGroup: 1, atomRank: 1)
!485 = !DISubprogram(name: "List_GetNext", scope: !12, file: !12, line: 51, type: !486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!486 = !DISubroutineType(types: !487)
!487 = !{!479, !479}
!488 = distinct !DISubprogram(name: "BtlObjVis_Get", scope: !238, file: !238, line: 144, type: !489, scopeLine: 144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!489 = !DISubroutineType(types: !490)
!490 = !{!491}
!491 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !492, size: 64)
!492 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjVis", file: !7, line: 329, baseType: !493)
!493 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjVis", file: !7, line: 322, size: 2272, elements: !494)
!494 = !{!495, !496, !497, !498, !500}
!495 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !493, file: !7, line: 323, baseType: !53, size: 32)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "allocBits", scope: !493, file: !7, line: 324, baseType: !53, size: 32, offset: 32)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "viewCount", scope: !493, file: !7, line: 326, baseType: !19, size: 32, offset: 64)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "views", scope: !493, file: !7, line: 327, baseType: !499, size: 64, offset: 96)
!499 = !DICompositeType(tag: DW_TAG_array_type, baseType: !97, size: 64, elements: !127)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "lists", scope: !493, file: !7, line: 328, baseType: !501, size: 2112, offset: 160)
!501 = !DICompositeType(tag: DW_TAG_array_type, baseType: !502, size: 2112, elements: !127)
!502 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjDrawList", file: !7, line: 319, baseType: !503)
!503 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjDrawList", file: !7, line: 316, size: 1056, elements: !504)
!504 = !{!505, !506}
!505 = !DIDerivedType(tag: DW_TAG_member, name: "objs", scope: !503, file: !7, line: 317, baseType: !388, size: 1024)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !503, file: !7, line: 318, baseType: !19, size: 32, offset: 1024)
!507 = !DILocation(line: 145, column: 13, scope: !488)
!508 = !DILocation(line: 145, column: 26, scope: !488, atomGroup: 1, atomRank: 3)
!509 = !DILocation(line: 145, column: 12, scope: !488, atomGroup: 1, atomRank: 2)
!510 = !DILocation(line: 145, column: 5, scope: !488, atomGroup: 1, atomRank: 1)
!511 = distinct !DISubprogram(name: "BtlObjVis_Clear", scope: !238, file: !238, line: 149, type: !399, scopeLine: 149, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !512, keyInstructions: true)
!512 = !{!513, !516}
!513 = !DILocalVariable(name: "__r2l1", scope: !514, file: !238, line: 150, type: !515)
!514 = distinct !DILexicalBlock(scope: !511, file: !238, line: 150, column: 6)
!515 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!516 = !DILocalVariable(name: "__r2l2", scope: !514, file: !238, line: 150, type: !491)
!517 = !DILocation(line: 0, scope: !514)
!518 = !DILocation(line: 145, column: 13, scope: !488, inlinedAt: !519)
!519 = distinct !DILocation(line: 150, column: 72, scope: !514)
!520 = !DILocation(line: 145, column: 26, scope: !488, inlinedAt: !519, atomGroup: 1, atomRank: 3)
!521 = !DILocation(line: 145, column: 12, scope: !488, inlinedAt: !519, atomGroup: 1, atomRank: 2)
!522 = !DILocation(line: 150, column: 90, scope: !514)
!523 = !DILocation(line: 151, column: 1, scope: !511, atomGroup: 3, atomRank: 1)
!524 = distinct !DISubprogram(name: "BtlObjVis_AllocBit", scope: !238, file: !238, line: 154, type: !525, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !527, keyInstructions: true)
!525 = !DISubroutineType(types: !526)
!526 = !{!19, !19}
!527 = !{!528, !529, !531}
!528 = !DILocalVariable(name: "bit", arg: 1, scope: !524, file: !238, line: 154, type: !19)
!529 = !DILocalVariable(name: "vis", scope: !524, file: !238, line: 155, type: !530)
!530 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !492, size: 32)
!531 = !DILocalVariable(name: "mask", scope: !524, file: !238, line: 156, type: !53)
!532 = !DILocation(line: 0, scope: !524)
!533 = !DILocation(line: 145, column: 13, scope: !488, inlinedAt: !534)
!534 = distinct !DILocation(line: 155, column: 38, scope: !524)
!535 = !DILocation(line: 156, column: 18, scope: !524, atomGroup: 2, atomRank: 2)
!536 = !DILocation(line: 158, column: 16, scope: !537)
!537 = distinct !DILexicalBlock(scope: !524, file: !238, line: 158, column: 9)
!538 = !DILocation(line: 158, column: 26, scope: !537)
!539 = !DILocation(line: 158, column: 26, scope: !537, atomGroup: 3, atomRank: 2)
!540 = !DILocation(line: 158, column: 9, scope: !537, atomGroup: 3, atomRank: 1)
!541 = !DILocation(line: 159, column: 24, scope: !542, atomGroup: 4, atomRank: 2)
!542 = distinct !DILexicalBlock(scope: !537, file: !238, line: 158, column: 35)
!543 = !DILocation(line: 159, column: 24, scope: !542, atomGroup: 4, atomRank: 1)
!544 = !DILocation(line: 160, column: 9, scope: !542, atomGroup: 5, atomRank: 1)
!545 = !DILocation(line: 163, column: 1, scope: !524, atomGroup: 7, atomRank: 1)
!546 = distinct !DISubprogram(name: "BtlObjVis_FreeBit", scope: !238, file: !238, line: 166, type: !547, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !549, keyInstructions: true)
!547 = !DISubroutineType(types: !548)
!548 = !{null, !19}
!549 = !{!550, !551}
!550 = !DILocalVariable(name: "bit", arg: 1, scope: !546, file: !238, line: 166, type: !19)
!551 = !DILocalVariable(name: "vis", scope: !546, file: !238, line: 167, type: !530)
!552 = !DILocation(line: 0, scope: !546)
!553 = !DILocation(line: 145, column: 13, scope: !488, inlinedAt: !554)
!554 = distinct !DILocation(line: 167, column: 38, scope: !546)
!555 = !DILocation(line: 169, column: 27, scope: !546)
!556 = !DILocation(line: 169, column: 23, scope: !546)
!557 = !DILocation(line: 169, column: 10, scope: !546)
!558 = !DILocation(line: 169, column: 20, scope: !546)
!559 = !DILocation(line: 169, column: 20, scope: !546, atomGroup: 2, atomRank: 2)
!560 = !DILocation(line: 169, column: 20, scope: !546, atomGroup: 2, atomRank: 1)
!561 = !DILocation(line: 170, column: 1, scope: !546, atomGroup: 3, atomRank: 1)
!562 = distinct !DISubprogram(name: "BtlObjVis_AllocFreeBit", scope: !238, file: !238, line: 173, type: !563, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !565, keyInstructions: true)
!563 = !DISubroutineType(types: !564)
!564 = !{!19}
!565 = !{!566}
!566 = !DILocalVariable(name: "i", scope: !562, file: !238, line: 174, type: !19)
!567 = !DILocation(line: 0, scope: !562)
!568 = !DILocation(line: 0, scope: !524, inlinedAt: !569)
!569 = distinct !DILocation(line: 177, column: 13, scope: !570)
!570 = distinct !DILexicalBlock(scope: !571, file: !238, line: 177, column: 13)
!571 = distinct !DILexicalBlock(scope: !572, file: !238, line: 176, column: 30)
!572 = distinct !DILexicalBlock(scope: !562, file: !238, line: 176, column: 5)
!573 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569)
!574 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 3, atomRank: 2)
!575 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 3, atomRank: 1)
!576 = !DILocation(line: 156, column: 18, scope: !524, inlinedAt: !569, atomGroup: 2, atomRank: 2)
!577 = !DILocation(line: 159, column: 24, scope: !542, inlinedAt: !569, atomGroup: 4, atomRank: 2)
!578 = !DILocation(line: 159, column: 24, scope: !542, inlinedAt: !569, atomGroup: 4, atomRank: 1)
!579 = !DILocation(line: 177, column: 13, scope: !570, atomGroup: 4, atomRank: 1)
!580 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 56, atomRank: 2)
!581 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 56, atomRank: 1)
!582 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 61, atomRank: 2)
!583 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 61, atomRank: 1)
!584 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 66, atomRank: 2)
!585 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 66, atomRank: 1)
!586 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 71, atomRank: 2)
!587 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 71, atomRank: 1)
!588 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 76, atomRank: 2)
!589 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 76, atomRank: 1)
!590 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 81, atomRank: 2)
!591 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 81, atomRank: 1)
!592 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 86, atomRank: 2)
!593 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 86, atomRank: 1)
!594 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 91, atomRank: 2)
!595 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 91, atomRank: 1)
!596 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 96, atomRank: 2)
!597 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 96, atomRank: 1)
!598 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 101, atomRank: 2)
!599 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 101, atomRank: 1)
!600 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 106, atomRank: 2)
!601 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 106, atomRank: 1)
!602 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 111, atomRank: 2)
!603 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 111, atomRank: 1)
!604 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 116, atomRank: 2)
!605 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 116, atomRank: 1)
!606 = !DILocation(line: 158, column: 26, scope: !537, inlinedAt: !569, atomGroup: 121, atomRank: 2)
!607 = !DILocation(line: 158, column: 9, scope: !537, inlinedAt: !569, atomGroup: 121, atomRank: 1)
!608 = !DILocation(line: 182, column: 1, scope: !562, atomGroup: 9, atomRank: 1)
!609 = distinct !DISubprogram(name: "BtlObjVis_GetViewCount", scope: !238, file: !238, line: 185, type: !563, scopeLine: 185, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!610 = !DILocation(line: 186, column: 12, scope: !609)
!611 = !DILocation(line: 186, column: 29, scope: !609)
!612 = !DILocation(line: 186, column: 29, scope: !609, atomGroup: 1, atomRank: 2)
!613 = !DILocation(line: 186, column: 5, scope: !609, atomGroup: 1, atomRank: 1)
!614 = distinct !DISubprogram(name: "BtlObjVis_TestFlags", scope: !238, file: !238, line: 190, type: !615, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !617, keyInstructions: true)
!615 = !DISubroutineType(types: !616)
!616 = !{!19, !53}
!617 = !{!618}
!618 = !DILocalVariable(name: "mask", arg: 1, scope: !614, file: !238, line: 190, type: !53)
!619 = !DILocation(line: 0, scope: !614)
!620 = !DILocation(line: 191, column: 13, scope: !614)
!621 = !DILocation(line: 191, column: 26, scope: !614)
!622 = !DILocation(line: 191, column: 30, scope: !614)
!623 = !DILocation(line: 191, column: 36, scope: !614)
!624 = !DILocation(line: 191, column: 44, scope: !614, atomGroup: 1, atomRank: 3)
!625 = !DILocation(line: 191, column: 44, scope: !614, atomGroup: 1, atomRank: 2)
!626 = !DILocation(line: 191, column: 5, scope: !614, atomGroup: 1, atomRank: 1)
!627 = distinct !DISubprogram(name: "BtlObjVis_GetList", scope: !238, file: !238, line: 195, type: !628, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !631, keyInstructions: true)
!628 = !DISubroutineType(types: !629)
!629 = !{!630, !19}
!630 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !502, size: 64)
!631 = !{!632}
!632 = !DILocalVariable(name: "view", arg: 1, scope: !627, file: !238, line: 195, type: !19)
!633 = !DILocation(line: 0, scope: !627)
!634 = !DILocation(line: 196, column: 13, scope: !627)
!635 = !DILocation(line: 196, column: 30, scope: !627)
!636 = !DILocation(line: 196, column: 13, scope: !627, atomGroup: 1, atomRank: 3)
!637 = !DILocation(line: 196, column: 12, scope: !627, atomGroup: 1, atomRank: 2)
!638 = !DILocation(line: 196, column: 5, scope: !627, atomGroup: 1, atomRank: 1)
!639 = distinct !DISubprogram(name: "BtlObjVis_GetView", scope: !238, file: !238, line: 200, type: !640, scopeLine: 200, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !642, keyInstructions: true)
!640 = !DISubroutineType(types: !641)
!641 = !{!233, !19}
!642 = !{!643}
!643 = !DILocalVariable(name: "view", arg: 1, scope: !639, file: !238, line: 200, type: !19)
!644 = !DILocation(line: 0, scope: !639)
!645 = !DILocation(line: 201, column: 12, scope: !639)
!646 = !DILocation(line: 201, column: 29, scope: !639)
!647 = !DILocation(line: 201, column: 12, scope: !639, atomGroup: 1, atomRank: 3)
!648 = !DILocation(line: 201, column: 12, scope: !639, atomGroup: 1, atomRank: 2)
!649 = !DILocation(line: 201, column: 5, scope: !639, atomGroup: 1, atomRank: 1)
!650 = distinct !DISubprogram(name: "BtlObjLight_Get", scope: !238, file: !238, line: 205, type: !651, scopeLine: 205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!651 = !DISubroutineType(types: !652)
!652 = !{!653}
!653 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !654, size: 64)
!654 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjLight", file: !7, line: 313, baseType: !655)
!655 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjLight", file: !7, line: 307, size: 512, elements: !656)
!656 = !{!657, !658, !659, !660, !661}
!657 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !655, file: !7, line: 308, baseType: !79, size: 128)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "half", scope: !655, file: !7, line: 309, baseType: !79, size: 128, offset: 128)
!659 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !655, file: !7, line: 310, baseType: !79, size: 128, offset: 256)
!660 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !655, file: !7, line: 311, baseType: !97, size: 32, offset: 384)
!661 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !655, file: !7, line: 312, baseType: !49, size: 96, offset: 416)
!662 = !DILocation(line: 206, column: 13, scope: !650)
!663 = !DILocation(line: 206, column: 26, scope: !650, atomGroup: 1, atomRank: 3)
!664 = !DILocation(line: 206, column: 12, scope: !650, atomGroup: 1, atomRank: 2)
!665 = !DILocation(line: 206, column: 5, scope: !650, atomGroup: 1, atomRank: 1)
!666 = distinct !DISubprogram(name: "BtlObjLight_Init", scope: !238, file: !238, line: 210, type: !399, scopeLine: 210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !667, keyInstructions: true)
!667 = !{!668, !669, !670, !672}
!668 = !DILocalVariable(name: "dir", scope: !666, file: !238, line: 211, type: !79)
!669 = !DILocalVariable(name: "color", scope: !666, file: !238, line: 212, type: !79)
!670 = !DILocalVariable(name: "light", scope: !666, file: !238, line: 213, type: !671)
!671 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !654, size: 32)
!672 = !DILocalVariable(name: "res", scope: !666, file: !238, line: 214, type: !673)
!673 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !674, size: 32)
!674 = !DIDerivedType(tag: DW_TAG_typedef, name: "CommonRes", file: !675, line: 20, baseType: !676)
!675 = !DIFile(filename: "include/sys/common.h", directory: "/src")
!676 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CommonRes", file: !675, line: 14, size: 896, elements: !677)
!677 = !{!678, !679, !681, !682, !683}
!678 = !DIDerivedType(tag: DW_TAG_member, name: "boot", scope: !676, file: !675, line: 15, baseType: !97, size: 32)
!679 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !676, file: !675, line: 16, baseType: !680, size: 96, offset: 32)
!680 = !DICompositeType(tag: DW_TAG_array_type, baseType: !97, size: 96, elements: !137)
!681 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !676, file: !675, line: 17, baseType: !19, size: 32, offset: 128)
!682 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !676, file: !675, line: 18, baseType: !351, size: 96, offset: 160)
!683 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !676, file: !675, line: 19, baseType: !684, size: 640, offset: 256)
!684 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 640, elements: !685)
!685 = !{!686}
!686 = !DISubrange(count: 80)
!687 = distinct !DIAssignID()
!688 = distinct !DIAssignID()
!689 = !DILocation(line: 0, scope: !666)
!690 = distinct !DIAssignID()
!691 = !DILocation(line: 211, column: 5, scope: !666)
!692 = !DILocation(line: 212, column: 5, scope: !666)
!693 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !694)
!694 = distinct !DILocation(line: 213, column: 42, scope: !666)
!695 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !694, atomGroup: 1, atomRank: 3)
!696 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !694, atomGroup: 1, atomRank: 2)
!697 = !DILocation(line: 214, column: 38, scope: !666, atomGroup: 2, atomRank: 2)
!698 = !DILocation(line: 216, column: 5, scope: !666)
!699 = !DILocation(line: 217, column: 45, scope: !666)
!700 = !DILocation(line: 217, column: 40, scope: !666)
!701 = !DILocation(line: 217, column: 57, scope: !666)
!702 = !DILocation(line: 217, column: 104, scope: !666)
!703 = !DILocation(line: 217, column: 53, scope: !666, atomGroup: 3, atomRank: 2)
!704 = !DILocation(line: 217, column: 12, scope: !666)
!705 = !DILocation(line: 217, column: 16, scope: !666, atomGroup: 3, atomRank: 1)
!706 = !DILocation(line: 218, column: 25, scope: !666)
!707 = !DILocation(line: 218, column: 38, scope: !666)
!708 = !DILocation(line: 218, column: 5, scope: !666)
!709 = !DILocation(line: 219, column: 5, scope: !666)
!710 = !DILocalVariable(name: "eye", scope: !711, file: !238, line: 228, type: !718)
!711 = distinct !DISubprogram(name: "BtlObjLight_SetDir", scope: !238, file: !238, line: 226, type: !712, scopeLine: 226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !715, keyInstructions: true)
!712 = !DISubroutineType(types: !713)
!713 = !{null, !714}
!714 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 64)
!715 = !{!716, !717, !710}
!716 = !DILocalVariable(name: "dir", arg: 1, scope: !711, file: !238, line: 226, type: !714)
!717 = !DILocalVariable(name: "light", scope: !711, file: !238, line: 227, type: !671)
!718 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjVec", file: !7, line: 118, baseType: !719)
!719 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjVec", file: !7, line: 113, size: 128, align: 64, elements: !720)
!720 = !{!721, !722, !723, !724}
!721 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !719, file: !7, line: 114, baseType: !56, size: 32)
!722 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !719, file: !7, line: 115, baseType: !56, size: 32, offset: 32)
!723 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !719, file: !7, line: 116, baseType: !56, size: 32, offset: 64)
!724 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !719, file: !7, line: 117, baseType: !56, size: 32, offset: 96)
!725 = !DILocation(line: 0, scope: !711, inlinedAt: !726)
!726 = distinct !DILocation(line: 220, column: 5, scope: !666)
!727 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !728)
!728 = distinct !DILocation(line: 227, column: 42, scope: !711, inlinedAt: !726)
!729 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !728, atomGroup: 1, atomRank: 3)
!730 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !728, atomGroup: 1, atomRank: 2)
!731 = !DILocation(line: 228, column: 5, scope: !711, inlinedAt: !726)
!732 = !DILocation(line: 228, column: 15, scope: !711, inlinedAt: !726, atomGroup: 2, atomRank: 1)
!733 = distinct !DIAssignID()
!734 = !DILocation(line: 230, column: 5, scope: !711, inlinedAt: !726)
!735 = !DILocation(line: 231, column: 5, scope: !711, inlinedAt: !726)
!736 = !DILocation(line: 232, column: 23, scope: !711, inlinedAt: !726)
!737 = !DILocation(line: 232, column: 15, scope: !711, inlinedAt: !726)
!738 = !DILocation(line: 232, column: 5, scope: !711, inlinedAt: !726)
!739 = !DILocation(line: 233, column: 5, scope: !711, inlinedAt: !726)
!740 = !DILocation(line: 234, column: 5, scope: !711, inlinedAt: !726)
!741 = !DILocation(line: 235, column: 5, scope: !711, inlinedAt: !726)
!742 = !DILocation(line: 236, column: 1, scope: !711, inlinedAt: !726)
!743 = !DILocation(line: 221, column: 5, scope: !666)
!744 = !DILocalVariable(name: "color", arg: 1, scope: !745, file: !238, line: 249, type: !714)
!745 = distinct !DISubprogram(name: "BtlObjLight_SetColor", scope: !238, file: !238, line: 249, type: !712, scopeLine: 249, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !746, keyInstructions: true)
!746 = !{!744, !747, !749}
!747 = !DILocalVariable(name: "__r2l7", scope: !748, file: !238, line: 250, type: !714)
!748 = distinct !DILexicalBlock(scope: !745, file: !238, line: 250, column: 6)
!749 = !DILocalVariable(name: "__r2l8", scope: !748, file: !238, line: 250, type: !714)
!750 = !DILocation(line: 0, scope: !745, inlinedAt: !751)
!751 = distinct !DILocation(line: 222, column: 5, scope: !666)
!752 = !DILocation(line: 0, scope: !748, inlinedAt: !751)
!753 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !754)
!754 = distinct !DILocation(line: 250, column: 61, scope: !748, inlinedAt: !751)
!755 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !754, atomGroup: 1, atomRank: 3)
!756 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !754, atomGroup: 1, atomRank: 2)
!757 = !DILocation(line: 250, column: 80, scope: !748, inlinedAt: !751, atomGroup: 2, atomRank: 2)
!758 = !DILocation(line: 250, column: 88, scope: !748, inlinedAt: !751)
!759 = !DILocation(line: 223, column: 1, scope: !666)
!760 = !DILocation(line: 223, column: 1, scope: !666, atomGroup: 4, atomRank: 1)
!761 = !DISubprogram(name: "Res_RelocateOffsets", scope: !238, file: !238, line: 52, type: !762, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!762 = !DISubroutineType(types: !763)
!763 = !{null, !233, !233, !233}
!764 = !DISubprogram(name: "Vec4_Set", scope: !238, file: !238, line: 44, type: !765, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!765 = !DISubroutineType(types: !766)
!766 = !{null, !714, !56, !56, !56, !56}
!767 = distinct !DIAssignID()
!768 = !DILocation(line: 0, scope: !711)
!769 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !770)
!770 = distinct !DILocation(line: 227, column: 42, scope: !711)
!771 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !770, atomGroup: 1, atomRank: 3)
!772 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !770, atomGroup: 1, atomRank: 2)
!773 = !DILocation(line: 228, column: 5, scope: !711)
!774 = !DILocation(line: 228, column: 15, scope: !711, atomGroup: 2, atomRank: 1)
!775 = distinct !DIAssignID()
!776 = !DILocation(line: 230, column: 5, scope: !711)
!777 = !DILocation(line: 231, column: 5, scope: !711)
!778 = !DILocation(line: 232, column: 23, scope: !711)
!779 = !DILocation(line: 232, column: 15, scope: !711)
!780 = !DILocation(line: 232, column: 5, scope: !711)
!781 = !DILocation(line: 233, column: 5, scope: !711)
!782 = !DILocation(line: 234, column: 5, scope: !711)
!783 = !DILocation(line: 235, column: 5, scope: !711)
!784 = !DILocation(line: 236, column: 1, scope: !711)
!785 = !DILocation(line: 236, column: 1, scope: !711, atomGroup: 3, atomRank: 1)
!786 = !DILocation(line: 0, scope: !745)
!787 = !DILocation(line: 0, scope: !748)
!788 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !789)
!789 = distinct !DILocation(line: 250, column: 61, scope: !748)
!790 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !789, atomGroup: 1, atomRank: 3)
!791 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !789, atomGroup: 1, atomRank: 2)
!792 = !DILocation(line: 250, column: 80, scope: !748, atomGroup: 2, atomRank: 2)
!793 = !DILocation(line: 250, column: 88, scope: !748)
!794 = !DILocation(line: 251, column: 1, scope: !745, atomGroup: 3, atomRank: 1)
!795 = !DISubprogram(name: "Vec4_Copy", scope: !238, file: !238, line: 45, type: !796, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!796 = !DISubroutineType(types: !797)
!797 = !{null, !714, !714}
!798 = !DISubprogram(name: "Vec3_Normalize", scope: !238, file: !238, line: 50, type: !796, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!799 = !DISubprogram(name: "Vec4_Add", scope: !238, file: !238, line: 46, type: !800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!800 = !DISubroutineType(types: !801)
!801 = !{null, !714, !714, !714}
!802 = !DISubprogram(name: "Vec3_Scale", scope: !238, file: !238, line: 49, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!803 = !DISubroutineType(types: !804)
!804 = !{null, !714, !714, !56}
!805 = distinct !DISubprogram(name: "BtlObjLight_GetDir", scope: !238, file: !238, line: 239, type: !712, scopeLine: 239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !806, keyInstructions: true)
!806 = !{!807, !808, !810}
!807 = !DILocalVariable(name: "out", arg: 1, scope: !805, file: !238, line: 239, type: !714)
!808 = !DILocalVariable(name: "__r2l3", scope: !809, file: !238, line: 240, type: !714)
!809 = distinct !DILexicalBlock(scope: !805, file: !238, line: 240, column: 6)
!810 = !DILocalVariable(name: "__r2l4", scope: !809, file: !238, line: 240, type: !714)
!811 = !DILocation(line: 0, scope: !805)
!812 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !813)
!813 = distinct !DILocation(line: 240, column: 31, scope: !809)
!814 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !813, atomGroup: 1, atomRank: 3)
!815 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !813, atomGroup: 1, atomRank: 2)
!816 = !DILocation(line: 0, scope: !809)
!817 = !DILocation(line: 240, column: 84, scope: !809)
!818 = !DILocation(line: 241, column: 1, scope: !805, atomGroup: 3, atomRank: 1)
!819 = distinct !DISubprogram(name: "BtlObjLight_GetHalf", scope: !238, file: !238, line: 244, type: !712, scopeLine: 244, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !820, keyInstructions: true)
!820 = !{!821, !822, !824}
!821 = !DILocalVariable(name: "out", arg: 1, scope: !819, file: !238, line: 244, type: !714)
!822 = !DILocalVariable(name: "__r2l5", scope: !823, file: !238, line: 245, type: !714)
!823 = distinct !DILexicalBlock(scope: !819, file: !238, line: 245, column: 6)
!824 = !DILocalVariable(name: "__r2l6", scope: !823, file: !238, line: 245, type: !714)
!825 = !DILocation(line: 0, scope: !819)
!826 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !827)
!827 = distinct !DILocation(line: 245, column: 31, scope: !823)
!828 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !827, atomGroup: 1, atomRank: 3)
!829 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !827, atomGroup: 1, atomRank: 2)
!830 = !DILocation(line: 245, column: 50, scope: !823, atomGroup: 1, atomRank: 2)
!831 = !DILocation(line: 0, scope: !823)
!832 = !DILocation(line: 245, column: 85, scope: !823)
!833 = !DILocation(line: 246, column: 1, scope: !819, atomGroup: 3, atomRank: 1)
!834 = distinct !DISubprogram(name: "BtlObjLight_GetColor", scope: !238, file: !238, line: 254, type: !712, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !835, keyInstructions: true)
!835 = !{!836, !837, !839}
!836 = !DILocalVariable(name: "out", arg: 1, scope: !834, file: !238, line: 254, type: !714)
!837 = !DILocalVariable(name: "__r2l9", scope: !838, file: !238, line: 255, type: !714)
!838 = distinct !DILexicalBlock(scope: !834, file: !238, line: 255, column: 6)
!839 = !DILocalVariable(name: "__r2l10", scope: !838, file: !238, line: 255, type: !714)
!840 = !DILocation(line: 0, scope: !834)
!841 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !842)
!842 = distinct !DILocation(line: 255, column: 31, scope: !838)
!843 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !842, atomGroup: 1, atomRank: 3)
!844 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !842, atomGroup: 1, atomRank: 2)
!845 = !DILocation(line: 255, column: 50, scope: !838, atomGroup: 1, atomRank: 2)
!846 = !DILocation(line: 0, scope: !838)
!847 = !DILocation(line: 255, column: 87, scope: !838)
!848 = !DILocation(line: 256, column: 1, scope: !834, atomGroup: 3, atomRank: 1)
!849 = distinct !DISubprogram(name: "BtlObjLight_FindRes0", scope: !238, file: !238, line: 260, type: !399, scopeLine: 260, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !850, keyInstructions: true)
!850 = !{!851}
!851 = !DILocalVariable(name: "__r2l11", scope: !852, file: !238, line: 261, type: !97)
!852 = distinct !DILexicalBlock(scope: !849, file: !238, line: 261, column: 6)
!853 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !854)
!854 = distinct !DILocation(line: 261, column: 31, scope: !852)
!855 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !854, atomGroup: 1, atomRank: 3)
!856 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !854, atomGroup: 1, atomRank: 2)
!857 = !DILocation(line: 261, column: 50, scope: !852)
!858 = !DILocation(line: 261, column: 50, scope: !852, atomGroup: 1, atomRank: 2)
!859 = !DILocation(line: 0, scope: !852)
!860 = !DILocation(line: 261, column: 74, scope: !852)
!861 = !DILocation(line: 261, column: 56, scope: !852)
!862 = !DILocation(line: 262, column: 1, scope: !849, atomGroup: 2, atomRank: 1)
!863 = !DISubprogram(name: "TexFile_UploadOne", scope: !238, file: !238, line: 57, type: !864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!864 = !DISubroutineType(types: !865)
!865 = !{null, !233, !19, !19, !19}
!866 = distinct !DISubprogram(name: "BtlObjLight_FindRes1", scope: !238, file: !238, line: 265, type: !547, scopeLine: 265, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !867, keyInstructions: true)
!867 = !{!868, !869, !871}
!868 = !DILocalVariable(name: "key", arg: 1, scope: !866, file: !238, line: 265, type: !19)
!869 = !DILocalVariable(name: "__r2l12", scope: !870, file: !238, line: 266, type: !19)
!870 = distinct !DILexicalBlock(scope: !866, file: !238, line: 266, column: 6)
!871 = !DILocalVariable(name: "__r2l13", scope: !870, file: !238, line: 266, type: !97)
!872 = !DILocation(line: 0, scope: !866)
!873 = !DILocation(line: 0, scope: !870)
!874 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !875)
!875 = distinct !DILocation(line: 266, column: 60, scope: !870)
!876 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !875, atomGroup: 1, atomRank: 3)
!877 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !875, atomGroup: 1, atomRank: 2)
!878 = !DILocation(line: 266, column: 79, scope: !870)
!879 = !DILocation(line: 266, column: 79, scope: !870, atomGroup: 2, atomRank: 2)
!880 = !DILocation(line: 266, column: 103, scope: !870)
!881 = !DILocation(line: 266, column: 85, scope: !870)
!882 = !DILocation(line: 267, column: 1, scope: !866, atomGroup: 3, atomRank: 1)
!883 = distinct !DISubprogram(name: "Port_ObjExtraAlloc", scope: !238, file: !238, line: 281, type: !640, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !884, keyInstructions: true)
!884 = !{!885, !886}
!885 = !DILocalVariable(name: "size", arg: 1, scope: !883, file: !238, line: 281, type: !19)
!886 = !DILocalVariable(name: "mem", scope: !883, file: !238, line: 282, type: !97)
!887 = !DILocation(line: 0, scope: !883)
!888 = !DILocation(line: 284, column: 9, scope: !889)
!889 = distinct !DILexicalBlock(scope: !883, file: !238, line: 284, column: 9)
!890 = !DILocation(line: 284, column: 24, scope: !889, atomGroup: 1, atomRank: 2)
!891 = !DILocation(line: 284, column: 24, scope: !889, atomGroup: 1, atomRank: 1)
!892 = !DILocation(line: 287, column: 35, scope: !883, atomGroup: 3, atomRank: 3)
!893 = !DILocation(line: 287, column: 11, scope: !883, atomGroup: 3, atomRank: 2)
!894 = !DILocation(line: 288, column: 13, scope: !895, atomGroup: 4, atomRank: 2)
!895 = distinct !DILexicalBlock(scope: !883, file: !238, line: 288, column: 9)
!896 = !DILocation(line: 288, column: 13, scope: !895, atomGroup: 4, atomRank: 1)
!897 = !DILocation(line: 289, column: 15, scope: !898, atomGroup: 5, atomRank: 3)
!898 = distinct !DILexicalBlock(scope: !895, file: !238, line: 288, column: 19)
!899 = !DILocation(line: 289, column: 15, scope: !898, atomGroup: 5, atomRank: 2)
!900 = !DILocation(line: 290, column: 5, scope: !898)
!901 = !DILocation(line: 291, column: 13, scope: !902, atomGroup: 6, atomRank: 2)
!902 = distinct !DILexicalBlock(scope: !883, file: !238, line: 291, column: 9)
!903 = !DILocation(line: 291, column: 13, scope: !902, atomGroup: 6, atomRank: 1)
!904 = !DILocation(line: 292, column: 16, scope: !905)
!905 = distinct !DILexicalBlock(scope: !902, file: !238, line: 291, column: 19)
!906 = !DILocation(line: 292, column: 9, scope: !905)
!907 = !DILocation(line: 293, column: 37, scope: !905)
!908 = !DILocation(line: 293, column: 37, scope: !905, atomGroup: 8, atomRank: 2)
!909 = !DILocation(line: 293, column: 37, scope: !905, atomGroup: 8, atomRank: 1)
!910 = !DILocation(line: 293, column: 9, scope: !905)
!911 = !DILocation(line: 293, column: 41, scope: !905, atomGroup: 7, atomRank: 1)
!912 = !DILocation(line: 294, column: 5, scope: !905)
!913 = !DILocation(line: 296, column: 1, scope: !883, atomGroup: 10, atomRank: 1)
!914 = !DISubprogram(name: "Port_GameBigAlloc", scope: !238, file: !238, line: 276, type: !915, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!915 = !DISubroutineType(types: !916)
!916 = !{!54, !21}
!917 = !DISubprogram(name: "Heap_Alloc", scope: !918, file: !918, line: 23, type: !919, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!918 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!919 = !DISubroutineType(types: !920)
!920 = !{!233, !19, !53, !19, !19}
!921 = distinct !DISubprogram(name: "BtlObjPoolE0_Get", scope: !238, file: !238, line: 315, type: !922, scopeLine: 315, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!922 = !DISubroutineType(types: !923)
!923 = !{!924}
!924 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !925, size: 64)
!925 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjPoolE0Work", file: !7, line: 286, baseType: !926)
!926 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjPoolE0Work", file: !7, line: 282, size: 917632, elements: !927)
!927 = !{!928, !932, !944}
!928 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !926, file: !7, line: 283, baseType: !929, size: 917504)
!929 = !DICompositeType(tag: DW_TAG_array_type, baseType: !181, size: 917504, elements: !930)
!930 = !{!931}
!931 = !DISubrange(count: 512)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !926, file: !7, line: 284, baseType: !933, size: 96, offset: 917504)
!933 = !DIDerivedType(tag: DW_TAG_typedef, name: "SList", file: !12, line: 32, baseType: !934)
!934 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SList", file: !12, line: 28, size: 96, elements: !935)
!935 = !{!936, !938, !939}
!936 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !934, file: !12, line: 29, baseType: !937, size: 32)
!937 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !185, size: 32)
!938 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !934, file: !12, line: 30, baseType: !937, size: 32, offset: 32)
!939 = !DIDerivedType(tag: DW_TAG_member, scope: !934, file: !12, line: 31, baseType: !940, size: 32, offset: 64)
!940 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !934, file: !12, line: 31, size: 32, elements: !941)
!941 = !{!942, !943}
!942 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !940, file: !12, line: 31, baseType: !19, size: 32)
!943 = !DIDerivedType(tag: DW_TAG_member, name: "countAlias", scope: !940, file: !12, line: 31, baseType: !937, size: 32)
!944 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !926, file: !7, line: 285, baseType: !19, size: 32, offset: 917600)
!945 = !DILocation(line: 316, column: 13, scope: !921)
!946 = !DILocation(line: 316, column: 26, scope: !921, atomGroup: 1, atomRank: 3)
!947 = !DILocation(line: 316, column: 12, scope: !921, atomGroup: 1, atomRank: 2)
!948 = !DILocation(line: 316, column: 5, scope: !921, atomGroup: 1, atomRank: 1)
!949 = distinct !DISubprogram(name: "BtlObjPoolE0_Init", scope: !238, file: !238, line: 320, type: !399, scopeLine: 320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !950, keyInstructions: true)
!950 = !{!951, !953, !954}
!951 = !DILocalVariable(name: "pool", scope: !949, file: !238, line: 321, type: !952)
!952 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !925, size: 32)
!953 = !DILocalVariable(name: "node", scope: !949, file: !238, line: 322, type: !180)
!954 = !DILocalVariable(name: "i", scope: !949, file: !238, line: 323, type: !19)
!955 = !DILocation(line: 316, column: 13, scope: !921, inlinedAt: !956)
!956 = distinct !DILocation(line: 321, column: 46, scope: !949)
!957 = !DILocation(line: 316, column: 26, scope: !921, inlinedAt: !956, atomGroup: 1, atomRank: 3)
!958 = !DILocation(line: 316, column: 12, scope: !921, inlinedAt: !956, atomGroup: 1, atomRank: 2)
!959 = !DILocation(line: 0, scope: !949)
!960 = !DILocation(line: 325, column: 5, scope: !949)
!961 = !DILocation(line: 327, column: 5, scope: !949, atomGroup: 126, atomRank: 1)
!962 = !DILocation(line: 328, column: 38, scope: !963)
!963 = distinct !DILexicalBlock(scope: !964, file: !238, line: 327, column: 31)
!964 = distinct !DILexicalBlock(scope: !949, file: !238, line: 327, column: 5)
!965 = !DILocation(line: 328, column: 9, scope: !963)
!966 = !DILocation(line: 329, column: 13, scope: !963, atomGroup: 6, atomRank: 2)
!967 = !DILocation(line: 327, column: 27, scope: !964, atomGroup: 7, atomRank: 2)
!968 = !DILocation(line: 327, column: 19, scope: !964, atomGroup: 4, atomRank: 1)
!969 = !DILocation(line: 327, column: 5, scope: !949, atomGroup: 5, atomRank: 1)
!970 = distinct !{!970, !971, !972}
!971 = !DILocation(line: 327, column: 5, scope: !949)
!972 = !DILocation(line: 330, column: 5, scope: !949)
!973 = !DILocation(line: 331, column: 1, scope: !949, atomGroup: 9, atomRank: 1)
!974 = !DISubprogram(name: "SList_PushFront", scope: !12, file: !12, line: 58, type: !975, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!975 = !DISubroutineType(types: !976)
!976 = !{null, !977, !978}
!977 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !933, size: 64)
!978 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !185, size: 64)
!979 = distinct !DISubprogram(name: "BtlObjPoolE0_Alloc", scope: !238, file: !238, line: 334, type: !980, scopeLine: 334, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !983, keyInstructions: true)
!980 = !DISubroutineType(types: !981)
!981 = !{!982}
!982 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !181, size: 64)
!983 = !{!984, !985, !988, !989, !993}
!984 = !DILocalVariable(name: "node", scope: !979, file: !238, line: 335, type: !180)
!985 = !DILocalVariable(name: "more", scope: !986, file: !238, line: 339, type: !180)
!986 = distinct !DILexicalBlock(scope: !987, file: !238, line: 338, column: 20)
!987 = distinct !DILexicalBlock(scope: !979, file: !238, line: 338, column: 9)
!988 = !DILocalVariable(name: "i", scope: !986, file: !238, line: 340, type: !19)
!989 = !DILocalVariable(name: "__r2l14", scope: !990, file: !238, line: 343, type: !937)
!990 = distinct !DILexicalBlock(scope: !991, file: !238, line: 343, column: 14)
!991 = distinct !DILexicalBlock(scope: !992, file: !238, line: 342, column: 48)
!992 = distinct !DILexicalBlock(scope: !986, file: !238, line: 342, column: 9)
!993 = !DILocalVariable(name: "__r2l15", scope: !990, file: !238, line: 343, type: !977)
!994 = !DILocation(line: 316, column: 13, scope: !921, inlinedAt: !995)
!995 = distinct !DILocation(line: 335, column: 90, scope: !979)
!996 = !DILocation(line: 316, column: 26, scope: !921, inlinedAt: !995, atomGroup: 1, atomRank: 3)
!997 = !DILocation(line: 316, column: 12, scope: !921, inlinedAt: !995, atomGroup: 1, atomRank: 2)
!998 = !DILocation(line: 335, column: 110, scope: !979)
!999 = !DILocation(line: 335, column: 74, scope: !979, atomGroup: 1, atomRank: 3)
!1000 = !DILocation(line: 335, column: 42, scope: !979, atomGroup: 1, atomRank: 2)
!1001 = !DILocation(line: 0, scope: !979)
!1002 = !DILocation(line: 338, column: 14, scope: !987, atomGroup: 2, atomRank: 2)
!1003 = !DILocation(line: 338, column: 14, scope: !987, atomGroup: 2, atomRank: 1)
!1004 = !DILocation(line: 0, scope: !883, inlinedAt: !1005)
!1005 = distinct !DILocation(line: 339, column: 46, scope: !986)
!1006 = !DILocation(line: 284, column: 9, scope: !889, inlinedAt: !1005)
!1007 = !DILocation(line: 284, column: 24, scope: !889, inlinedAt: !1005, atomGroup: 1, atomRank: 2)
!1008 = !DILocation(line: 284, column: 24, scope: !889, inlinedAt: !1005, atomGroup: 1, atomRank: 1)
!1009 = !DILocation(line: 287, column: 35, scope: !883, inlinedAt: !1005, atomGroup: 3, atomRank: 3)
!1010 = !DILocation(line: 287, column: 11, scope: !883, inlinedAt: !1005, atomGroup: 3, atomRank: 2)
!1011 = !DILocation(line: 288, column: 13, scope: !895, inlinedAt: !1005, atomGroup: 4, atomRank: 2)
!1012 = !DILocation(line: 288, column: 13, scope: !895, inlinedAt: !1005, atomGroup: 4, atomRank: 1)
!1013 = !DILocation(line: 289, column: 15, scope: !898, inlinedAt: !1005, atomGroup: 5, atomRank: 3)
!1014 = !DILocation(line: 289, column: 15, scope: !898, inlinedAt: !1005, atomGroup: 5, atomRank: 2)
!1015 = !DILocation(line: 290, column: 5, scope: !898, inlinedAt: !1005)
!1016 = !DILocation(line: 291, column: 13, scope: !902, inlinedAt: !1005, atomGroup: 6, atomRank: 2)
!1017 = !DILocation(line: 291, column: 13, scope: !902, inlinedAt: !1005, atomGroup: 6, atomRank: 1)
!1018 = !DILocation(line: 292, column: 16, scope: !905, inlinedAt: !1005)
!1019 = !DILocation(line: 292, column: 9, scope: !905, inlinedAt: !1005)
!1020 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1005)
!1021 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1005, atomGroup: 8, atomRank: 2)
!1022 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1005, atomGroup: 8, atomRank: 1)
!1023 = !DILocation(line: 293, column: 9, scope: !905, inlinedAt: !1005)
!1024 = !DILocation(line: 293, column: 41, scope: !905, inlinedAt: !1005, atomGroup: 7, atomRank: 1)
!1025 = !DILocation(line: 294, column: 5, scope: !905, inlinedAt: !1005)
!1026 = !DILocation(line: 339, column: 46, scope: !986, atomGroup: 3, atomRank: 2)
!1027 = !DILocation(line: 0, scope: !986)
!1028 = !DILocation(line: 342, column: 9, scope: !986, atomGroup: 129, atomRank: 1)
!1029 = !DILocation(line: 343, column: 40, scope: !990)
!1030 = !DILocation(line: 0, scope: !990)
!1031 = !DILocation(line: 316, column: 13, scope: !921, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 343, column: 79, scope: !990)
!1033 = !DILocation(line: 316, column: 26, scope: !921, inlinedAt: !1032, atomGroup: 1, atomRank: 3)
!1034 = !DILocation(line: 316, column: 12, scope: !921, inlinedAt: !1032, atomGroup: 1, atomRank: 2)
!1035 = !DILocation(line: 343, column: 99, scope: !990, atomGroup: 8, atomRank: 2)
!1036 = !DILocation(line: 343, column: 131, scope: !990)
!1037 = !DILocation(line: 343, column: 106, scope: !990)
!1038 = !DILocation(line: 342, column: 44, scope: !992, atomGroup: 9, atomRank: 2)
!1039 = !DILocation(line: 342, column: 31, scope: !992, atomGroup: 5, atomRank: 1)
!1040 = !DILocation(line: 342, column: 9, scope: !986, atomGroup: 6, atomRank: 1)
!1041 = distinct !{!1041, !1042, !1043}
!1042 = !DILocation(line: 342, column: 9, scope: !986)
!1043 = !DILocation(line: 344, column: 9, scope: !986)
!1044 = !DILocation(line: 316, column: 13, scope: !921, inlinedAt: !1045)
!1045 = distinct !DILocation(line: 345, column: 64, scope: !986)
!1046 = !DILocation(line: 316, column: 26, scope: !921, inlinedAt: !1045, atomGroup: 1, atomRank: 3)
!1047 = !DILocation(line: 316, column: 12, scope: !921, inlinedAt: !1045, atomGroup: 1, atomRank: 2)
!1048 = !DILocation(line: 345, column: 84, scope: !986)
!1049 = !DILocation(line: 345, column: 48, scope: !986, atomGroup: 11, atomRank: 3)
!1050 = !DILocation(line: 345, column: 16, scope: !986, atomGroup: 11, atomRank: 2)
!1051 = !DILocation(line: 348, column: 14, scope: !1052, atomGroup: 12, atomRank: 2)
!1052 = distinct !DILexicalBlock(scope: !979, file: !238, line: 348, column: 9)
!1053 = !DILocation(line: 348, column: 14, scope: !1052, atomGroup: 12, atomRank: 1)
!1054 = !DILocation(line: 351, column: 12, scope: !979)
!1055 = !DILocation(line: 351, column: 5, scope: !979)
!1056 = !DILocation(line: 352, column: 21, scope: !979)
!1057 = !DILocation(line: 352, column: 14, scope: !979)
!1058 = !DILocation(line: 352, column: 5, scope: !979)
!1059 = !DILocation(line: 353, column: 21, scope: !979)
!1060 = !DILocation(line: 353, column: 14, scope: !979)
!1061 = !DILocation(line: 353, column: 5, scope: !979)
!1062 = !DILocation(line: 354, column: 5, scope: !979, atomGroup: 14, atomRank: 1)
!1063 = !DILocation(line: 355, column: 1, scope: !979, atomGroup: 15, atomRank: 1)
!1064 = !DISubprogram(name: "SList_PopFront", scope: !12, file: !12, line: 62, type: !1065, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1065 = !DISubroutineType(types: !1066)
!1066 = !{!978, !977}
!1067 = distinct !DISubprogram(name: "BtlObjPoolE0_FreeList", scope: !238, file: !238, line: 358, type: !1068, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1070, keyInstructions: true)
!1068 = !DISubroutineType(types: !1069)
!1069 = !{!19, !977}
!1070 = !{!1071, !1072, !1074}
!1071 = !DILocalVariable(name: "list", arg: 1, scope: !1067, file: !238, line: 358, type: !977)
!1072 = !DILocalVariable(name: "__r2l16", scope: !1073, file: !238, line: 359, type: !977)
!1073 = distinct !DILexicalBlock(scope: !1067, file: !238, line: 359, column: 6)
!1074 = !DILocalVariable(name: "__r2l17", scope: !1073, file: !238, line: 359, type: !977)
!1075 = !DILocation(line: 0, scope: !1067)
!1076 = !DILocation(line: 0, scope: !1073)
!1077 = !DILocation(line: 316, column: 13, scope: !921, inlinedAt: !1078)
!1078 = distinct !DILocation(line: 359, column: 62, scope: !1073)
!1079 = !DILocation(line: 316, column: 26, scope: !921, inlinedAt: !1078, atomGroup: 1, atomRank: 3)
!1080 = !DILocation(line: 316, column: 12, scope: !921, inlinedAt: !1078, atomGroup: 1, atomRank: 2)
!1081 = !DILocation(line: 359, column: 82, scope: !1073, atomGroup: 2, atomRank: 2)
!1082 = !DILocation(line: 359, column: 89, scope: !1073)
!1083 = !DILocation(line: 360, column: 5, scope: !1067, atomGroup: 3, atomRank: 1)
!1084 = !DISubprogram(name: "SList_AppendList", scope: !12, file: !12, line: 61, type: !1085, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{null, !977, !977}
!1087 = distinct !DISubprogram(name: "BtlObjPoolE0_GetFreeCount", scope: !238, file: !238, line: 364, type: !563, scopeLine: 364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1088 = !DILocation(line: 316, column: 13, scope: !921, inlinedAt: !1089)
!1089 = distinct !DILocation(line: 365, column: 28, scope: !1087)
!1090 = !DILocation(line: 316, column: 26, scope: !921, inlinedAt: !1089, atomGroup: 1, atomRank: 3)
!1091 = !DILocation(line: 316, column: 12, scope: !921, inlinedAt: !1089, atomGroup: 1, atomRank: 2)
!1092 = !DILocation(line: 365, column: 48, scope: !1087)
!1093 = !DILocation(line: 365, column: 12, scope: !1087, atomGroup: 1, atomRank: 2)
!1094 = !DILocation(line: 365, column: 5, scope: !1087, atomGroup: 1, atomRank: 1)
!1095 = !DISubprogram(name: "SList_GetCount", scope: !12, file: !12, line: 57, type: !1068, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1096 = distinct !DISubprogram(name: "BtlObjPool70_Get", scope: !238, file: !238, line: 369, type: !1097, scopeLine: 369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1097 = !DISubroutineType(types: !1098)
!1098 = !{!1099}
!1099 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1100, size: 64)
!1100 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjPool70Work", file: !7, line: 297, baseType: !1101)
!1101 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjPool70Work", file: !7, line: 293, size: 3712, elements: !1102)
!1102 = !{!1103, !1106, !1107}
!1103 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !1101, file: !7, line: 294, baseType: !1104, size: 3584)
!1104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !201, size: 3584, elements: !1105)
!1105 = !{!255}
!1106 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !1101, file: !7, line: 295, baseType: !933, size: 96, offset: 3584)
!1107 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1101, file: !7, line: 296, baseType: !19, size: 32, offset: 3680)
!1108 = !DILocation(line: 370, column: 13, scope: !1096)
!1109 = !DILocation(line: 370, column: 26, scope: !1096, atomGroup: 1, atomRank: 3)
!1110 = !DILocation(line: 370, column: 12, scope: !1096, atomGroup: 1, atomRank: 2)
!1111 = !DILocation(line: 370, column: 5, scope: !1096, atomGroup: 1, atomRank: 1)
!1112 = distinct !DISubprogram(name: "BtlObjPool70_Init", scope: !238, file: !238, line: 374, type: !399, scopeLine: 374, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1113, keyInstructions: true)
!1113 = !{!1114, !1116}
!1114 = !DILocalVariable(name: "pool", scope: !1112, file: !238, line: 375, type: !1115)
!1115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1100, size: 32)
!1116 = !DILocalVariable(name: "i", scope: !1112, file: !238, line: 376, type: !19)
!1117 = !DILocation(line: 370, column: 13, scope: !1096, inlinedAt: !1118)
!1118 = distinct !DILocation(line: 375, column: 46, scope: !1112)
!1119 = !DILocation(line: 370, column: 26, scope: !1096, inlinedAt: !1118, atomGroup: 1, atomRank: 3)
!1120 = !DILocation(line: 370, column: 12, scope: !1096, inlinedAt: !1118, atomGroup: 1, atomRank: 2)
!1121 = !DILocation(line: 0, scope: !1112)
!1122 = !DILocation(line: 378, column: 5, scope: !1112)
!1123 = !DILocation(line: 380, column: 9, scope: !1124)
!1124 = distinct !DILexicalBlock(scope: !1125, file: !238, line: 379, column: 29)
!1125 = distinct !DILexicalBlock(scope: !1112, file: !238, line: 379, column: 5)
!1126 = !DILocation(line: 380, column: 39, scope: !1124)
!1127 = !DILocation(line: 380, column: 38, scope: !1124)
!1128 = !DILocation(line: 382, column: 1, scope: !1112, atomGroup: 7, atomRank: 1)
!1129 = distinct !DISubprogram(name: "BtlObjPool70_Alloc", scope: !238, file: !238, line: 385, type: !1130, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1133, keyInstructions: true)
!1130 = !DISubroutineType(types: !1131)
!1131 = !{!1132}
!1132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !201, size: 64)
!1133 = !{!1134, !1135, !1136, !1139, !1140, !1144}
!1134 = !DILocalVariable(name: "link", scope: !1129, file: !238, line: 386, type: !937)
!1135 = !DILocalVariable(name: "node", scope: !1129, file: !238, line: 387, type: !200)
!1136 = !DILocalVariable(name: "more", scope: !1137, file: !238, line: 391, type: !200)
!1137 = distinct !DILexicalBlock(scope: !1138, file: !238, line: 390, column: 20)
!1138 = distinct !DILexicalBlock(scope: !1129, file: !238, line: 390, column: 9)
!1139 = !DILocalVariable(name: "i", scope: !1137, file: !238, line: 392, type: !19)
!1140 = !DILocalVariable(name: "__r2l18", scope: !1141, file: !238, line: 395, type: !937)
!1141 = distinct !DILexicalBlock(scope: !1142, file: !238, line: 395, column: 14)
!1142 = distinct !DILexicalBlock(scope: !1143, file: !238, line: 394, column: 47)
!1143 = distinct !DILexicalBlock(scope: !1137, file: !238, line: 394, column: 9)
!1144 = !DILocalVariable(name: "__r2l19", scope: !1141, file: !238, line: 395, type: !977)
!1145 = !DILocation(line: 370, column: 13, scope: !1096, inlinedAt: !1146)
!1146 = distinct !DILocation(line: 386, column: 55, scope: !1129)
!1147 = !DILocation(line: 370, column: 26, scope: !1096, inlinedAt: !1146, atomGroup: 1, atomRank: 3)
!1148 = !DILocation(line: 370, column: 12, scope: !1096, inlinedAt: !1146, atomGroup: 1, atomRank: 2)
!1149 = !DILocation(line: 386, column: 75, scope: !1129)
!1150 = !DILocation(line: 386, column: 39, scope: !1129, atomGroup: 1, atomRank: 3)
!1151 = !DILocation(line: 386, column: 39, scope: !1129, atomGroup: 1, atomRank: 2)
!1152 = !DILocation(line: 0, scope: !1129)
!1153 = !DILocation(line: 390, column: 14, scope: !1138, atomGroup: 3, atomRank: 2)
!1154 = !DILocation(line: 390, column: 14, scope: !1138, atomGroup: 3, atomRank: 1)
!1155 = !DILocation(line: 0, scope: !883, inlinedAt: !1156)
!1156 = distinct !DILocation(line: 391, column: 46, scope: !1137)
!1157 = !DILocation(line: 284, column: 9, scope: !889, inlinedAt: !1156)
!1158 = !DILocation(line: 284, column: 24, scope: !889, inlinedAt: !1156, atomGroup: 1, atomRank: 2)
!1159 = !DILocation(line: 284, column: 24, scope: !889, inlinedAt: !1156, atomGroup: 1, atomRank: 1)
!1160 = !DILocation(line: 287, column: 35, scope: !883, inlinedAt: !1156, atomGroup: 3, atomRank: 3)
!1161 = !DILocation(line: 287, column: 11, scope: !883, inlinedAt: !1156, atomGroup: 3, atomRank: 2)
!1162 = !DILocation(line: 288, column: 13, scope: !895, inlinedAt: !1156, atomGroup: 4, atomRank: 2)
!1163 = !DILocation(line: 288, column: 13, scope: !895, inlinedAt: !1156, atomGroup: 4, atomRank: 1)
!1164 = !DILocation(line: 289, column: 15, scope: !898, inlinedAt: !1156, atomGroup: 5, atomRank: 3)
!1165 = !DILocation(line: 289, column: 15, scope: !898, inlinedAt: !1156, atomGroup: 5, atomRank: 2)
!1166 = !DILocation(line: 290, column: 5, scope: !898, inlinedAt: !1156)
!1167 = !DILocation(line: 291, column: 13, scope: !902, inlinedAt: !1156, atomGroup: 6, atomRank: 2)
!1168 = !DILocation(line: 291, column: 13, scope: !902, inlinedAt: !1156, atomGroup: 6, atomRank: 1)
!1169 = !DILocation(line: 292, column: 16, scope: !905, inlinedAt: !1156)
!1170 = !DILocation(line: 292, column: 9, scope: !905, inlinedAt: !1156)
!1171 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1156)
!1172 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1156, atomGroup: 8, atomRank: 2)
!1173 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1156, atomGroup: 8, atomRank: 1)
!1174 = !DILocation(line: 293, column: 9, scope: !905, inlinedAt: !1156)
!1175 = !DILocation(line: 293, column: 41, scope: !905, inlinedAt: !1156, atomGroup: 7, atomRank: 1)
!1176 = !DILocation(line: 294, column: 5, scope: !905, inlinedAt: !1156)
!1177 = !DILocation(line: 391, column: 46, scope: !1137, atomGroup: 4, atomRank: 2)
!1178 = !DILocation(line: 0, scope: !1137)
!1179 = !DILocation(line: 394, column: 9, scope: !1137, atomGroup: 142, atomRank: 1)
!1180 = !DILocation(line: 395, column: 40, scope: !1141)
!1181 = !DILocation(line: 0, scope: !1141)
!1182 = !DILocation(line: 370, column: 13, scope: !1096, inlinedAt: !1183)
!1183 = distinct !DILocation(line: 395, column: 79, scope: !1141)
!1184 = !DILocation(line: 370, column: 26, scope: !1096, inlinedAt: !1183, atomGroup: 1, atomRank: 3)
!1185 = !DILocation(line: 370, column: 12, scope: !1096, inlinedAt: !1183, atomGroup: 1, atomRank: 2)
!1186 = !DILocation(line: 395, column: 99, scope: !1141, atomGroup: 9, atomRank: 2)
!1187 = !DILocation(line: 395, column: 131, scope: !1141)
!1188 = !DILocation(line: 395, column: 106, scope: !1141)
!1189 = !DILocation(line: 394, column: 43, scope: !1143, atomGroup: 10, atomRank: 2)
!1190 = !DILocation(line: 394, column: 31, scope: !1143, atomGroup: 6, atomRank: 1)
!1191 = !DILocation(line: 394, column: 9, scope: !1137, atomGroup: 7, atomRank: 1)
!1192 = distinct !{!1192, !1193, !1194}
!1193 = !DILocation(line: 394, column: 9, scope: !1137)
!1194 = !DILocation(line: 396, column: 9, scope: !1137)
!1195 = !DILocation(line: 370, column: 13, scope: !1096, inlinedAt: !1196)
!1196 = distinct !DILocation(line: 397, column: 64, scope: !1137)
!1197 = !DILocation(line: 370, column: 26, scope: !1096, inlinedAt: !1196, atomGroup: 1, atomRank: 3)
!1198 = !DILocation(line: 370, column: 12, scope: !1096, inlinedAt: !1196, atomGroup: 1, atomRank: 2)
!1199 = !DILocation(line: 397, column: 84, scope: !1137)
!1200 = !DILocation(line: 397, column: 48, scope: !1137, atomGroup: 12, atomRank: 3)
!1201 = !DILocation(line: 398, column: 5, scope: !1137)
!1202 = !DILocation(line: 400, column: 5, scope: !1129, atomGroup: 14, atomRank: 1)
!1203 = distinct !DISubprogram(name: "BtlObjPool70_Free", scope: !238, file: !238, line: 404, type: !1204, scopeLine: 404, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1206, keyInstructions: true)
!1204 = !DISubroutineType(types: !1205)
!1205 = !{!19, !1132}
!1206 = !{!1207, !1208, !1210}
!1207 = !DILocalVariable(name: "node", arg: 1, scope: !1203, file: !238, line: 404, type: !1132)
!1208 = !DILocalVariable(name: "__r2l20", scope: !1209, file: !238, line: 405, type: !978)
!1209 = distinct !DILexicalBlock(scope: !1203, file: !238, line: 405, column: 6)
!1210 = !DILocalVariable(name: "__r2l21", scope: !1209, file: !238, line: 405, type: !977)
!1211 = !DILocation(line: 0, scope: !1203)
!1212 = !DILocation(line: 0, scope: !1209)
!1213 = !DILocation(line: 370, column: 13, scope: !1096, inlinedAt: !1214)
!1214 = distinct !DILocation(line: 405, column: 69, scope: !1209)
!1215 = !DILocation(line: 370, column: 26, scope: !1096, inlinedAt: !1214, atomGroup: 1, atomRank: 3)
!1216 = !DILocation(line: 370, column: 12, scope: !1096, inlinedAt: !1214, atomGroup: 1, atomRank: 2)
!1217 = !DILocation(line: 405, column: 89, scope: !1209, atomGroup: 2, atomRank: 2)
!1218 = !DILocation(line: 405, column: 96, scope: !1209)
!1219 = !DILocation(line: 406, column: 5, scope: !1203, atomGroup: 3, atomRank: 1)
!1220 = !DISubprogram(name: "SList_PushBack", scope: !12, file: !12, line: 59, type: !975, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1221 = distinct !DISubprogram(name: "BtlObjPool70_GetFreeCount", scope: !238, file: !238, line: 410, type: !563, scopeLine: 410, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1222 = !DILocation(line: 370, column: 13, scope: !1096, inlinedAt: !1223)
!1223 = distinct !DILocation(line: 411, column: 28, scope: !1221)
!1224 = !DILocation(line: 370, column: 26, scope: !1096, inlinedAt: !1223, atomGroup: 1, atomRank: 3)
!1225 = !DILocation(line: 370, column: 12, scope: !1096, inlinedAt: !1223, atomGroup: 1, atomRank: 2)
!1226 = !DILocation(line: 411, column: 48, scope: !1221)
!1227 = !DILocation(line: 411, column: 12, scope: !1221, atomGroup: 1, atomRank: 2)
!1228 = !DILocation(line: 411, column: 5, scope: !1221, atomGroup: 1, atomRank: 1)
!1229 = distinct !DISubprogram(name: "BtlObjPool3_Get", scope: !238, file: !238, line: 415, type: !1230, scopeLine: 415, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1230 = !DISubroutineType(types: !1231)
!1231 = !{!1232}
!1232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1233, size: 64)
!1233 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjPool3Work", file: !7, line: 304, baseType: !1234)
!1234 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjPool3Work", file: !7, line: 300, size: 330368, elements: !1235)
!1235 = !{!1236, !1240, !1241}
!1236 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !1234, file: !7, line: 301, baseType: !1237, size: 330240)
!1237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 330240, elements: !1238)
!1238 = !{!1239}
!1239 = !DISubrange(count: 41280)
!1240 = !DIDerivedType(tag: DW_TAG_member, name: "free", scope: !1234, file: !7, line: 302, baseType: !933, size: 96, offset: 330240)
!1241 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !1234, file: !7, line: 303, baseType: !19, size: 32, offset: 330336)
!1242 = !DILocation(line: 416, column: 13, scope: !1229)
!1243 = !DILocation(line: 416, column: 26, scope: !1229, atomGroup: 1, atomRank: 3)
!1244 = !DILocation(line: 416, column: 12, scope: !1229, atomGroup: 1, atomRank: 2)
!1245 = !DILocation(line: 416, column: 5, scope: !1229, atomGroup: 1, atomRank: 1)
!1246 = distinct !DISubprogram(name: "BtlObjPool3_Alloc", scope: !238, file: !238, line: 420, type: !1247, scopeLine: 420, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1249, keyInstructions: true)
!1247 = !DISubroutineType(types: !1248)
!1248 = !{!978}
!1249 = !{!1250, !1251}
!1250 = !DILocalVariable(name: "link", scope: !1246, file: !238, line: 421, type: !937)
!1251 = !DILocalVariable(name: "node", scope: !1246, file: !238, line: 422, type: !937)
!1252 = !DILocation(line: 416, column: 13, scope: !1229, inlinedAt: !1253)
!1253 = distinct !DILocation(line: 421, column: 55, scope: !1246)
!1254 = !DILocation(line: 416, column: 26, scope: !1229, inlinedAt: !1253, atomGroup: 1, atomRank: 3)
!1255 = !DILocation(line: 416, column: 12, scope: !1229, inlinedAt: !1253, atomGroup: 1, atomRank: 2)
!1256 = !DILocation(line: 421, column: 74, scope: !1246)
!1257 = !DILocation(line: 421, column: 39, scope: !1246, atomGroup: 1, atomRank: 3)
!1258 = !DILocation(line: 0, scope: !1246)
!1259 = !DILocation(line: 424, column: 5, scope: !1246, atomGroup: 4, atomRank: 1)
!1260 = distinct !DISubprogram(name: "BtlObjPool3_Free", scope: !238, file: !238, line: 428, type: !1261, scopeLine: 428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1263, keyInstructions: true)
!1261 = !DISubroutineType(types: !1262)
!1262 = !{!19, !978}
!1263 = !{!1264, !1265, !1267}
!1264 = !DILocalVariable(name: "node", arg: 1, scope: !1260, file: !238, line: 428, type: !978)
!1265 = !DILocalVariable(name: "__r2l22", scope: !1266, file: !238, line: 429, type: !978)
!1266 = distinct !DILexicalBlock(scope: !1260, file: !238, line: 429, column: 6)
!1267 = !DILocalVariable(name: "__r2l23", scope: !1266, file: !238, line: 429, type: !977)
!1268 = !DILocation(line: 0, scope: !1260)
!1269 = !DILocation(line: 0, scope: !1266)
!1270 = !DILocation(line: 416, column: 13, scope: !1229, inlinedAt: !1271)
!1271 = distinct !DILocation(line: 429, column: 62, scope: !1266)
!1272 = !DILocation(line: 416, column: 26, scope: !1229, inlinedAt: !1271, atomGroup: 1, atomRank: 3)
!1273 = !DILocation(line: 416, column: 12, scope: !1229, inlinedAt: !1271, atomGroup: 1, atomRank: 2)
!1274 = !DILocation(line: 429, column: 81, scope: !1266, atomGroup: 2, atomRank: 2)
!1275 = !DILocation(line: 429, column: 88, scope: !1266)
!1276 = !DILocation(line: 430, column: 5, scope: !1260, atomGroup: 3, atomRank: 1)
!1277 = distinct !DISubprogram(name: "BtlObjPool3_GetFreeCount", scope: !238, file: !238, line: 434, type: !563, scopeLine: 434, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1278 = !DILocation(line: 416, column: 13, scope: !1229, inlinedAt: !1279)
!1279 = distinct !DILocation(line: 435, column: 28, scope: !1277)
!1280 = !DILocation(line: 416, column: 26, scope: !1229, inlinedAt: !1279, atomGroup: 1, atomRank: 3)
!1281 = !DILocation(line: 416, column: 12, scope: !1229, inlinedAt: !1279, atomGroup: 1, atomRank: 2)
!1282 = !DILocation(line: 435, column: 47, scope: !1277)
!1283 = !DILocation(line: 435, column: 12, scope: !1277, atomGroup: 1, atomRank: 2)
!1284 = !DILocation(line: 435, column: 5, scope: !1277, atomGroup: 1, atomRank: 1)
!1285 = !DILocation(line: 440, column: 13, scope: !414)
!1286 = !DILocation(line: 440, column: 12, scope: !414, atomGroup: 1, atomRank: 2)
!1287 = !DILocation(line: 440, column: 5, scope: !414, atomGroup: 1, atomRank: 1)
!1288 = distinct !DISubprogram(name: "BtlObj_InitTable", scope: !238, file: !238, line: 449, type: !399, scopeLine: 449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1289, keyInstructions: true)
!1289 = !{!1290, !1292, !1293}
!1290 = !DILocalVariable(name: "tbl", scope: !1288, file: !238, line: 452, type: !1291)
!1291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !418, size: 32)
!1292 = !DILocalVariable(name: "node", scope: !1288, file: !238, line: 453, type: !5)
!1293 = !DILocalVariable(name: "i", scope: !1288, file: !238, line: 454, type: !19)
!1294 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1295)
!1295 = distinct !DILocation(line: 452, column: 40, scope: !1288)
!1296 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !1295, atomGroup: 1, atomRank: 2)
!1297 = !DILocation(line: 0, scope: !1288)
!1298 = !DILocation(line: 456, column: 5, scope: !1288)
!1299 = !DILocation(line: 457, column: 10, scope: !1288)
!1300 = !DILocation(line: 457, column: 19, scope: !1288, atomGroup: 2, atomRank: 1)
!1301 = !DILocation(line: 458, column: 21, scope: !1288)
!1302 = !DILocation(line: 458, column: 15, scope: !1288)
!1303 = !DILocation(line: 458, column: 5, scope: !1288)
!1304 = !DILocation(line: 459, column: 21, scope: !1288)
!1305 = !DILocation(line: 459, column: 15, scope: !1288)
!1306 = !DILocation(line: 459, column: 5, scope: !1288)
!1307 = !DILocation(line: 461, column: 5, scope: !1288, atomGroup: 144, atomRank: 1)
!1308 = !DILocation(line: 462, column: 15, scope: !1309)
!1309 = distinct !DILexicalBlock(scope: !1310, file: !238, line: 461, column: 30)
!1310 = distinct !DILexicalBlock(scope: !1288, file: !238, line: 461, column: 5)
!1311 = !DILocation(line: 462, column: 18, scope: !1309, atomGroup: 7, atomRank: 1)
!1312 = !DILocation(line: 463, column: 39, scope: !1309)
!1313 = !DILocation(line: 463, column: 9, scope: !1309)
!1314 = !DILocation(line: 464, column: 13, scope: !1309, atomGroup: 8, atomRank: 2)
!1315 = !DILocation(line: 461, column: 26, scope: !1310, atomGroup: 9, atomRank: 2)
!1316 = !DILocation(line: 461, column: 19, scope: !1310, atomGroup: 5, atomRank: 1)
!1317 = !DILocation(line: 461, column: 5, scope: !1288, atomGroup: 6, atomRank: 1)
!1318 = distinct !{!1318, !1319, !1320}
!1319 = !DILocation(line: 461, column: 5, scope: !1288)
!1320 = !DILocation(line: 465, column: 5, scope: !1288)
!1321 = !DILocation(line: 466, column: 1, scope: !1288, atomGroup: 11, atomRank: 1)
!1322 = !DISubprogram(name: "List_Init", scope: !12, file: !12, line: 37, type: !1323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1323 = !DISubroutineType(types: !1324)
!1324 = !{null, !451}
!1325 = !DISubprogram(name: "List_PushBack", scope: !12, file: !12, line: 42, type: !1326, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1326 = !DISubroutineType(types: !1327)
!1327 = !{null, !451, !479}
!1328 = distinct !DISubprogram(name: "BtlObj_GetUnk44FC4", scope: !238, file: !238, line: 469, type: !1329, scopeLine: 469, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1329 = !DISubroutineType(types: !1330)
!1330 = !{!56}
!1331 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1332)
!1332 = distinct !DILocation(line: 470, column: 12, scope: !1328)
!1333 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !1332, atomGroup: 1, atomRank: 2)
!1334 = !DILocation(line: 470, column: 31, scope: !1328)
!1335 = !DILocation(line: 470, column: 31, scope: !1328, atomGroup: 1, atomRank: 2)
!1336 = !DILocation(line: 470, column: 5, scope: !1328, atomGroup: 1, atomRank: 1)
!1337 = distinct !DISubprogram(name: "BtlObj_SetUnk44FC4", scope: !238, file: !238, line: 474, type: !1338, scopeLine: 474, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1340, keyInstructions: true)
!1338 = !DISubroutineType(types: !1339)
!1339 = !{null, !56}
!1340 = !{!1341}
!1341 = !DILocalVariable(name: "value", arg: 1, scope: !1337, file: !238, line: 474, type: !56)
!1342 = !DILocation(line: 0, scope: !1337)
!1343 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1344)
!1344 = distinct !DILocation(line: 475, column: 5, scope: !1337)
!1345 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !1344, atomGroup: 1, atomRank: 2)
!1346 = !DILocation(line: 475, column: 24, scope: !1337)
!1347 = !DILocation(line: 475, column: 33, scope: !1337, atomGroup: 1, atomRank: 1)
!1348 = !DILocation(line: 476, column: 1, scope: !1337, atomGroup: 2, atomRank: 1)
!1349 = distinct !DISubprogram(name: "BtlObj_GetCount", scope: !238, file: !238, line: 479, type: !563, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1350 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1351)
!1351 = distinct !DILocation(line: 445, column: 13, scope: !448, inlinedAt: !1352)
!1352 = distinct !DILocation(line: 480, column: 26, scope: !1349)
!1353 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !1351, atomGroup: 1, atomRank: 2)
!1354 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !1352, atomGroup: 1, atomRank: 2)
!1355 = !DILocation(line: 480, column: 12, scope: !1349, atomGroup: 1, atomRank: 2)
!1356 = !DILocation(line: 480, column: 5, scope: !1349, atomGroup: 1, atomRank: 1)
!1357 = !DISubprogram(name: "List_GetCount", scope: !12, file: !12, line: 40, type: !1358, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1358 = !DISubroutineType(types: !1359)
!1359 = !{!19, !451}
!1360 = distinct !DISubprogram(name: "BtlObj_AllocId", scope: !238, file: !238, line: 484, type: !563, scopeLine: 484, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1361, keyInstructions: true)
!1361 = !{!1362, !1363}
!1362 = !DILocalVariable(name: "tbl", scope: !1360, file: !238, line: 485, type: !1291)
!1363 = !DILocalVariable(name: "node", scope: !1360, file: !238, line: 486, type: !5)
!1364 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1365)
!1365 = distinct !DILocation(line: 485, column: 40, scope: !1360)
!1366 = !DILocation(line: 0, scope: !1360)
!1367 = !DILocation(line: 486, column: 90, scope: !1360)
!1368 = !DILocation(line: 486, column: 84, scope: !1360)
!1369 = !DILocation(line: 486, column: 70, scope: !1360, atomGroup: 2, atomRank: 3)
!1370 = !DILocation(line: 486, column: 40, scope: !1360, atomGroup: 2, atomRank: 2)
!1371 = !DILocation(line: 489, column: 14, scope: !1372, atomGroup: 3, atomRank: 2)
!1372 = distinct !DILexicalBlock(scope: !1360, file: !238, line: 489, column: 9)
!1373 = !DILocation(line: 489, column: 14, scope: !1372, atomGroup: 3, atomRank: 1)
!1374 = !DILocation(line: 490, column: 29, scope: !1375)
!1375 = distinct !DILexicalBlock(scope: !1372, file: !238, line: 489, column: 20)
!1376 = !DILocation(line: 490, column: 23, scope: !1375)
!1377 = !DILocation(line: 490, column: 9, scope: !1375)
!1378 = !DILocation(line: 134, column: 9, scope: !408, inlinedAt: !1379)
!1379 = distinct !DILocation(line: 491, column: 9, scope: !1375)
!1380 = !DILocation(line: 134, column: 21, scope: !408, inlinedAt: !1379, atomGroup: 1, atomRank: 2)
!1381 = !DILocation(line: 134, column: 21, scope: !408, inlinedAt: !1379, atomGroup: 1, atomRank: 1)
!1382 = !DILocation(line: 135, column: 9, scope: !412, inlinedAt: !1379)
!1383 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1384)
!1384 = distinct !DILocation(line: 445, column: 13, scope: !448, inlinedAt: !1385)
!1385 = distinct !DILocation(line: 136, column: 64, scope: !412, inlinedAt: !1379)
!1386 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !1384, atomGroup: 1, atomRank: 2)
!1387 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !1385, atomGroup: 1, atomRank: 2)
!1388 = !DILocation(line: 136, column: 51, scope: !412, inlinedAt: !1379, atomGroup: 2, atomRank: 3)
!1389 = !DILocation(line: 0, scope: !404, inlinedAt: !1379)
!1390 = !DILocation(line: 0, scope: !412, inlinedAt: !1379)
!1391 = !DILocation(line: 136, column: 92, scope: !459, inlinedAt: !1379, atomGroup: 50, atomRank: 1)
!1392 = !DILocation(line: 136, column: 9, scope: !412, inlinedAt: !1379, atomGroup: 51, atomRank: 1)
!1393 = !DILocation(line: 138, column: 44, scope: !462, inlinedAt: !1379, atomGroup: 5, atomRank: 2)
!1394 = !DILocation(line: 138, column: 31, scope: !462, inlinedAt: !1379)
!1395 = !DILocation(line: 138, column: 13, scope: !462, inlinedAt: !1379)
!1396 = !DILocation(line: 138, column: 35, scope: !462, inlinedAt: !1379, atomGroup: 5, atomRank: 1)
!1397 = !DILocation(line: 137, column: 51, scope: !459, inlinedAt: !1379, atomGroup: 6, atomRank: 3)
!1398 = !DILocation(line: 136, column: 92, scope: !459, inlinedAt: !1379, atomGroup: 3, atomRank: 1)
!1399 = !DILocation(line: 136, column: 9, scope: !412, inlinedAt: !1379, atomGroup: 4, atomRank: 1)
!1400 = distinct !{!1400, !1401, !1402}
!1401 = !DILocation(line: 136, column: 9, scope: !412, inlinedAt: !1379)
!1402 = !DILocation(line: 139, column: 9, scope: !412, inlinedAt: !1379)
!1403 = !DILocation(line: 492, column: 22, scope: !1375)
!1404 = !DILocation(line: 492, column: 22, scope: !1375, atomGroup: 4, atomRank: 2)
!1405 = !DILocation(line: 492, column: 9, scope: !1375, atomGroup: 4, atomRank: 1)
!1406 = !DILocation(line: 495, column: 1, scope: !1360, atomGroup: 6, atomRank: 1)
!1407 = !DISubprogram(name: "List_PopFront", scope: !12, file: !12, line: 48, type: !477, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1408 = distinct !DISubprogram(name: "BtlObj_FreeId", scope: !238, file: !238, line: 498, type: !525, scopeLine: 498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1409, keyInstructions: true)
!1409 = !{!1410, !1411, !1412, !1413, !1419}
!1410 = !DILocalVariable(name: "id", arg: 1, scope: !1408, file: !238, line: 498, type: !19)
!1411 = !DILocalVariable(name: "tbl", scope: !1408, file: !238, line: 499, type: !1291)
!1412 = !DILocalVariable(name: "node", scope: !1408, file: !238, line: 500, type: !5)
!1413 = !DILocalVariable(name: "__r2l24", scope: !1414, file: !238, line: 505, type: !479)
!1414 = distinct !DILexicalBlock(scope: !1415, file: !238, line: 505, column: 14)
!1415 = distinct !DILexicalBlock(scope: !1416, file: !238, line: 504, column: 29)
!1416 = distinct !DILexicalBlock(scope: !1417, file: !238, line: 504, column: 13)
!1417 = distinct !DILexicalBlock(scope: !1418, file: !238, line: 503, column: 74)
!1418 = distinct !DILexicalBlock(scope: !1408, file: !238, line: 502, column: 5)
!1419 = !DILocalVariable(name: "__r2l25", scope: !1414, file: !238, line: 505, type: !1420)
!1420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !424, size: 32)
!1421 = !DILocation(line: 0, scope: !1408)
!1422 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1423)
!1423 = distinct !DILocation(line: 499, column: 40, scope: !1408)
!1424 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !1423, atomGroup: 1, atomRank: 2)
!1425 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !1426, atomGroup: 1, atomRank: 2)
!1426 = distinct !DILocation(line: 502, column: 60, scope: !1408)
!1427 = !DILocation(line: 502, column: 47, scope: !1408, atomGroup: 2, atomRank: 3)
!1428 = !DILocation(line: 502, column: 88, scope: !1418, atomGroup: 145, atomRank: 1)
!1429 = !DILocation(line: 502, column: 5, scope: !1408, atomGroup: 146, atomRank: 1)
!1430 = !DILocation(line: 504, column: 19, scope: !1416)
!1431 = !DILocation(line: 504, column: 22, scope: !1416, atomGroup: 5, atomRank: 2)
!1432 = !DILocation(line: 504, column: 22, scope: !1416, atomGroup: 5, atomRank: 1)
!1433 = !DILocation(line: 505, column: 57, scope: !1414)
!1434 = !DILocation(line: 505, column: 51, scope: !1414)
!1435 = !DILocation(line: 505, column: 39, scope: !1414, atomGroup: 6, atomRank: 2)
!1436 = !DILocation(line: 0, scope: !1414)
!1437 = !DILocation(line: 505, column: 111, scope: !1414, atomGroup: 7, atomRank: 2)
!1438 = !DILocation(line: 505, column: 136, scope: !1414)
!1439 = !DILocation(line: 505, column: 122, scope: !1414)
!1440 = !DILocation(line: 506, column: 13, scope: !1415, atomGroup: 8, atomRank: 1)
!1441 = !DILocation(line: 503, column: 47, scope: !1418, atomGroup: 9, atomRank: 3)
!1442 = !DILocation(line: 502, column: 88, scope: !1418, atomGroup: 3, atomRank: 1)
!1443 = !DILocation(line: 502, column: 5, scope: !1408, atomGroup: 4, atomRank: 1)
!1444 = distinct !{!1444, !1445, !1446}
!1445 = !DILocation(line: 502, column: 5, scope: !1408)
!1446 = !DILocation(line: 508, column: 5, scope: !1408)
!1447 = !DILocation(line: 510, column: 1, scope: !1408, atomGroup: 12, atomRank: 1)
!1448 = !DISubprogram(name: "List_Remove", scope: !12, file: !12, line: 47, type: !1449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1449 = !DISubroutineType(types: !1450)
!1450 = !{!479, !451, !479}
!1451 = distinct !DISubprogram(name: "BtlObj_Get", scope: !238, file: !238, line: 513, type: !1452, scopeLine: 513, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1454, keyInstructions: true)
!1452 = !DISubroutineType(types: !1453)
!1453 = !{!241, !19}
!1454 = !{!1455}
!1455 = !DILocalVariable(name: "id", arg: 1, scope: !1451, file: !238, line: 513, type: !19)
!1456 = !DILocation(line: 0, scope: !1451)
!1457 = !DILocation(line: 514, column: 12, scope: !1451)
!1458 = !DILocation(line: 514, column: 12, scope: !1451, atomGroup: 1, atomRank: 3)
!1459 = !DILocation(line: 514, column: 12, scope: !1451, atomGroup: 1, atomRank: 2)
!1460 = !DILocation(line: 514, column: 5, scope: !1451, atomGroup: 1, atomRank: 1)
!1461 = distinct !DISubprogram(name: "BtlObj_GetCharaWork", scope: !238, file: !238, line: 534, type: !1462, scopeLine: 534, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1465, keyInstructions: true)
!1462 = !DISubroutineType(types: !1463)
!1463 = !{!1464, !53}
!1464 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!1465 = !{!1466, !1467}
!1466 = !DILocalVariable(name: "id", arg: 1, scope: !1461, file: !238, line: 534, type: !53)
!1467 = !DILocalVariable(name: "tbl", scope: !1461, file: !238, line: 535, type: !1291)
!1468 = !DILocation(line: 0, scope: !1461)
!1469 = !DILocation(line: 537, column: 12, scope: !1470, atomGroup: 2, atomRank: 2)
!1470 = distinct !DILexicalBlock(scope: !1461, file: !238, line: 537, column: 9)
!1471 = !DILocation(line: 537, column: 12, scope: !1470, atomGroup: 2, atomRank: 1)
!1472 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1473)
!1473 = distinct !DILocation(line: 535, column: 40, scope: !1461)
!1474 = !DILocation(line: 538, column: 21, scope: !1475)
!1475 = distinct !DILexicalBlock(scope: !1470, file: !238, line: 537, column: 17)
!1476 = !DILocation(line: 538, column: 16, scope: !1475)
!1477 = !DILocation(line: 538, column: 16, scope: !1475, atomGroup: 3, atomRank: 2)
!1478 = !DILocation(line: 538, column: 9, scope: !1475, atomGroup: 3, atomRank: 1)
!1479 = !DILocalVariable(name: "id", arg: 1, scope: !1480, file: !238, line: 524, type: !53)
!1480 = distinct !DISubprogram(name: "Port_CharaWork", scope: !238, file: !238, line: 524, type: !1462, scopeLine: 524, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1481, keyInstructions: true)
!1481 = !{!1479}
!1482 = !DILocation(line: 0, scope: !1480, inlinedAt: !1483)
!1483 = distinct !DILocation(line: 541, column: 12, scope: !1461)
!1484 = !DILocation(line: 525, column: 12, scope: !1485, inlinedAt: !1483, atomGroup: 1, atomRank: 2)
!1485 = distinct !DILexicalBlock(scope: !1480, file: !238, line: 525, column: 9)
!1486 = !DILocation(line: 525, column: 18, scope: !1485, inlinedAt: !1483, atomGroup: 1, atomRank: 1)
!1487 = !DILocation(line: 525, column: 37, scope: !1485, inlinedAt: !1483)
!1488 = !DILocation(line: 525, column: 35, scope: !1485, inlinedAt: !1483)
!1489 = !DILocation(line: 525, column: 24, scope: !1485, inlinedAt: !1483, atomGroup: 2, atomRank: 2)
!1490 = !DILocation(line: 525, column: 18, scope: !1485, inlinedAt: !1483, atomGroup: 2, atomRank: 1)
!1491 = !DILocation(line: 528, column: 9, scope: !1492, inlinedAt: !1483)
!1492 = distinct !DILexicalBlock(scope: !1480, file: !238, line: 528, column: 9)
!1493 = !DILocation(line: 528, column: 28, scope: !1492, inlinedAt: !1483, atomGroup: 4, atomRank: 2)
!1494 = !DILocation(line: 528, column: 28, scope: !1492, inlinedAt: !1483, atomGroup: 4, atomRank: 1)
!1495 = !DILocation(line: 0, scope: !883, inlinedAt: !1496)
!1496 = distinct !DILocation(line: 529, column: 30, scope: !1497, inlinedAt: !1483)
!1497 = distinct !DILexicalBlock(scope: !1492, file: !238, line: 528, column: 34)
!1498 = !DILocation(line: 284, column: 9, scope: !889, inlinedAt: !1496)
!1499 = !DILocation(line: 284, column: 24, scope: !889, inlinedAt: !1496, atomGroup: 1, atomRank: 2)
!1500 = !DILocation(line: 284, column: 24, scope: !889, inlinedAt: !1496, atomGroup: 1, atomRank: 1)
!1501 = !DILocation(line: 287, column: 35, scope: !883, inlinedAt: !1496, atomGroup: 3, atomRank: 3)
!1502 = !DILocation(line: 287, column: 11, scope: !883, inlinedAt: !1496, atomGroup: 3, atomRank: 2)
!1503 = !DILocation(line: 288, column: 13, scope: !895, inlinedAt: !1496, atomGroup: 4, atomRank: 2)
!1504 = !DILocation(line: 288, column: 13, scope: !895, inlinedAt: !1496, atomGroup: 4, atomRank: 1)
!1505 = !DILocation(line: 289, column: 15, scope: !898, inlinedAt: !1496, atomGroup: 5, atomRank: 3)
!1506 = !DILocation(line: 289, column: 15, scope: !898, inlinedAt: !1496, atomGroup: 5, atomRank: 2)
!1507 = !DILocation(line: 290, column: 5, scope: !898, inlinedAt: !1496)
!1508 = !DILocation(line: 291, column: 13, scope: !902, inlinedAt: !1496, atomGroup: 6, atomRank: 2)
!1509 = !DILocation(line: 291, column: 13, scope: !902, inlinedAt: !1496, atomGroup: 6, atomRank: 1)
!1510 = !DILocation(line: 292, column: 16, scope: !905, inlinedAt: !1496)
!1511 = !DILocation(line: 292, column: 9, scope: !905, inlinedAt: !1496)
!1512 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1496)
!1513 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1496, atomGroup: 8, atomRank: 2)
!1514 = !DILocation(line: 293, column: 37, scope: !905, inlinedAt: !1496, atomGroup: 8, atomRank: 1)
!1515 = !DILocation(line: 293, column: 9, scope: !905, inlinedAt: !1496)
!1516 = !DILocation(line: 293, column: 41, scope: !905, inlinedAt: !1496, atomGroup: 7, atomRank: 1)
!1517 = !DILocation(line: 294, column: 5, scope: !905, inlinedAt: !1496)
!1518 = !DILocation(line: 529, column: 30, scope: !1497, inlinedAt: !1483, atomGroup: 5, atomRank: 2)
!1519 = !DILocation(line: 529, column: 28, scope: !1497, inlinedAt: !1483, atomGroup: 5, atomRank: 1)
!1520 = !DILocation(line: 530, column: 5, scope: !1497, inlinedAt: !1483)
!1521 = !DILocation(line: 531, column: 12, scope: !1480, inlinedAt: !1483, atomGroup: 6, atomRank: 3)
!1522 = !DILocation(line: 531, column: 12, scope: !1480, inlinedAt: !1483, atomGroup: 6, atomRank: 2)
!1523 = !DILocation(line: 531, column: 5, scope: !1480, inlinedAt: !1483, atomGroup: 6, atomRank: 1)
!1524 = !DILocation(line: 545, column: 1, scope: !1461, atomGroup: 5, atomRank: 1)
!1525 = distinct !DISubprogram(name: "BtlObj_Setup", scope: !238, file: !238, line: 548, type: !1526, scopeLine: 548, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1529, keyInstructions: true)
!1526 = !DISubroutineType(types: !1527)
!1527 = !{null, !241, !19, !1528, !19, !19}
!1528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !320, size: 64)
!1529 = !{!1530, !1531, !1532, !1533, !1534, !1535}
!1530 = !DILocalVariable(name: "obj", arg: 1, scope: !1525, file: !238, line: 548, type: !241)
!1531 = !DILocalVariable(name: "type", arg: 2, scope: !1525, file: !238, line: 548, type: !19)
!1532 = !DILocalVariable(name: "res", arg: 3, scope: !1525, file: !238, line: 548, type: !1528)
!1533 = !DILocalVariable(name: "id", arg: 4, scope: !1525, file: !238, line: 548, type: !19)
!1534 = !DILocalVariable(name: "active", arg: 5, scope: !1525, file: !238, line: 548, type: !19)
!1535 = !DILocalVariable(name: "actual", scope: !1536, file: !238, line: 559, type: !19)
!1536 = distinct !DILexicalBlock(scope: !1525, file: !238, line: 559, column: 5)
!1537 = !DILocation(line: 0, scope: !1525)
!1538 = !DILocation(line: 549, column: 5, scope: !1525)
!1539 = !DILocation(line: 550, column: 5, scope: !1525)
!1540 = !DILocation(line: 553, column: 55, scope: !1541)
!1541 = distinct !DILexicalBlock(scope: !1525, file: !238, line: 553, column: 5)
!1542 = !DILocation(line: 555, column: 10, scope: !1525)
!1543 = !DILocation(line: 555, column: 17, scope: !1525, atomGroup: 1, atomRank: 1)
!1544 = !DILocation(line: 556, column: 10, scope: !1525)
!1545 = !DILocation(line: 556, column: 13, scope: !1525, atomGroup: 2, atomRank: 1)
!1546 = !DILocation(line: 557, column: 32, scope: !1525)
!1547 = !DILocation(line: 557, column: 35, scope: !1525)
!1548 = !DILocation(line: 557, column: 44, scope: !1525, atomGroup: 3, atomRank: 2)
!1549 = !DILocation(line: 557, column: 10, scope: !1525)
!1550 = !DILocation(line: 557, column: 16, scope: !1525, atomGroup: 3, atomRank: 1)
!1551 = !DILocation(line: 559, column: 58, scope: !1536)
!1552 = !DILocation(line: 559, column: 17, scope: !1536, atomGroup: 4, atomRank: 2)
!1553 = !DILocation(line: 0, scope: !1536)
!1554 = !DILocation(line: 559, column: 71, scope: !1555, atomGroup: 5, atomRank: 2)
!1555 = distinct !DILexicalBlock(scope: !1536, file: !238, line: 559, column: 65)
!1556 = !DILocation(line: 559, column: 71, scope: !1555, atomGroup: 5, atomRank: 1)
!1557 = !DILocation(line: 560, column: 79, scope: !1558)
!1558 = distinct !DILexicalBlock(scope: !1525, file: !238, line: 560, column: 5)
!1559 = !DILocation(line: 559, column: 85, scope: !1555, atomGroup: 6, atomRank: 1)
!1560 = !DILocation(line: 559, column: 75, scope: !1555)
!1561 = !DILocation(line: 560, column: 85, scope: !1558)
!1562 = !DILocation(line: 560, column: 52, scope: !1558)
!1563 = !DILocation(line: 562, column: 5, scope: !1525)
!1564 = !DILocation(line: 563, column: 1, scope: !1525, atomGroup: 7, atomRank: 1)
!1565 = !DISubprogram(name: "BtlObjMdl_Destroy", scope: !238, file: !238, line: 59, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1566 = !DISubroutineType(types: !1567)
!1567 = !{null, !241}
!1568 = !DISubprogram(name: "BtlObjMdl_Create", scope: !238, file: !238, line: 60, type: !1569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1569 = !DISubroutineType(types: !1570)
!1570 = !{null, !19, !241, !1528}
!1571 = !DISubprogram(name: "Port_BattleScaleObjectChanged", scope: !238, file: !238, line: 553, type: !1572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1572 = !DISubroutineType(types: !1573)
!1573 = !{null, !233}
!1574 = !DISubprogram(name: "Port_Beta8CharacterForModel", scope: !1575, file: !1575, line: 14, type: !1576, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1575 = !DIFile(filename: "port/include/plat_beta8.h", directory: "/src")
!1576 = !DISubroutineType(types: !1577)
!1577 = !{!21, !21}
!1578 = !DISubprogram(name: "Port_Beta8Ssj4Load", scope: !238, file: !238, line: 560, type: !1579, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1579 = !DISubroutineType(types: !1580)
!1580 = !{null, !21, !21, !233}
!1581 = !DISubprogram(name: "BtlObj_InitChains", scope: !238, file: !238, line: 94, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1582 = distinct !DISubprogram(name: "BtlObj_Create", scope: !238, file: !238, line: 566, type: !1583, scopeLine: 566, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1585, keyInstructions: true)
!1583 = !DISubroutineType(types: !1584)
!1584 = !{!19, !19, !1528, !19}
!1585 = !{!1586, !1587, !1588, !1589, !1590}
!1586 = !DILocalVariable(name: "type", arg: 1, scope: !1582, file: !238, line: 566, type: !19)
!1587 = !DILocalVariable(name: "res", arg: 2, scope: !1582, file: !238, line: 566, type: !1528)
!1588 = !DILocalVariable(name: "active", arg: 3, scope: !1582, file: !238, line: 566, type: !19)
!1589 = !DILocalVariable(name: "id", scope: !1582, file: !238, line: 567, type: !19)
!1590 = !DILocalVariable(name: "obj", scope: !1582, file: !238, line: 568, type: !389)
!1591 = !DILocation(line: 0, scope: !1582)
!1592 = !DILocation(line: 567, column: 14, scope: !1582, atomGroup: 1, atomRank: 2)
!1593 = !DILocation(line: 570, column: 12, scope: !1594, atomGroup: 2, atomRank: 2)
!1594 = distinct !DILexicalBlock(scope: !1582, file: !238, line: 570, column: 9)
!1595 = !DILocation(line: 570, column: 12, scope: !1594, atomGroup: 2, atomRank: 1)
!1596 = !DILocation(line: 0, scope: !1451, inlinedAt: !1597)
!1597 = distinct !DILocation(line: 573, column: 11, scope: !1582)
!1598 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1597)
!1599 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1597, atomGroup: 1, atomRank: 3)
!1600 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1597, atomGroup: 1, atomRank: 2)
!1601 = !DILocation(line: 574, column: 5, scope: !1582)
!1602 = !DILocation(line: 575, column: 14, scope: !1603, atomGroup: 5, atomRank: 2)
!1603 = distinct !DILexicalBlock(scope: !1582, file: !238, line: 575, column: 9)
!1604 = !DILocation(line: 575, column: 14, scope: !1603, atomGroup: 5, atomRank: 1)
!1605 = !DILocation(line: 576, column: 26, scope: !1606, atomGroup: 6, atomRank: 3)
!1606 = distinct !DILexicalBlock(scope: !1603, file: !238, line: 575, column: 20)
!1607 = !DILocation(line: 576, column: 26, scope: !1606, atomGroup: 6, atomRank: 2)
!1608 = !DILocation(line: 576, column: 14, scope: !1606)
!1609 = !DILocation(line: 576, column: 24, scope: !1606, atomGroup: 6, atomRank: 1)
!1610 = !DILocation(line: 577, column: 9, scope: !1606)
!1611 = !DILocation(line: 578, column: 5, scope: !1606)
!1612 = !DILocation(line: 580, column: 1, scope: !1582, atomGroup: 8, atomRank: 1)
!1613 = !DISubprogram(name: "BtlObjFlash_Reset", scope: !238, file: !238, line: 86, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1614 = distinct !DISubprogram(name: "BtlObj_Destroy", scope: !238, file: !238, line: 583, type: !525, scopeLine: 583, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1615, keyInstructions: true)
!1615 = !{!1616, !1617}
!1616 = !DILocalVariable(name: "id", arg: 1, scope: !1614, file: !238, line: 583, type: !19)
!1617 = !DILocalVariable(name: "obj", scope: !1614, file: !238, line: 584, type: !389)
!1618 = !DILocation(line: 0, scope: !1614)
!1619 = !DILocation(line: 0, scope: !1451, inlinedAt: !1620)
!1620 = distinct !DILocation(line: 584, column: 35, scope: !1614)
!1621 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1620)
!1622 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1620, atomGroup: 1, atomRank: 3)
!1623 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1620, atomGroup: 1, atomRank: 2)
!1624 = !DILocation(line: 587, column: 13, scope: !1625, atomGroup: 2, atomRank: 2)
!1625 = distinct !DILexicalBlock(scope: !1614, file: !238, line: 587, column: 9)
!1626 = !DILocation(line: 587, column: 13, scope: !1625, atomGroup: 2, atomRank: 1)
!1627 = !DILocation(line: 0, scope: !1408, inlinedAt: !1628)
!1628 = distinct !DILocation(line: 590, column: 10, scope: !1629)
!1629 = distinct !DILexicalBlock(scope: !1614, file: !238, line: 590, column: 9)
!1630 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !1631)
!1631 = distinct !DILocation(line: 499, column: 40, scope: !1408, inlinedAt: !1628)
!1632 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !1631, atomGroup: 1, atomRank: 2)
!1633 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !1634, atomGroup: 1, atomRank: 2)
!1634 = distinct !DILocation(line: 502, column: 60, scope: !1408, inlinedAt: !1628)
!1635 = !DILocation(line: 502, column: 47, scope: !1408, inlinedAt: !1628, atomGroup: 2, atomRank: 3)
!1636 = !DILocation(line: 502, column: 88, scope: !1418, inlinedAt: !1628, atomGroup: 145, atomRank: 1)
!1637 = !DILocation(line: 502, column: 5, scope: !1408, inlinedAt: !1628, atomGroup: 146, atomRank: 1)
!1638 = !DILocation(line: 504, column: 19, scope: !1416, inlinedAt: !1628)
!1639 = !DILocation(line: 504, column: 22, scope: !1416, inlinedAt: !1628, atomGroup: 5, atomRank: 2)
!1640 = !DILocation(line: 504, column: 22, scope: !1416, inlinedAt: !1628, atomGroup: 5, atomRank: 1)
!1641 = !DILocation(line: 503, column: 47, scope: !1418, inlinedAt: !1628, atomGroup: 9, atomRank: 3)
!1642 = !DILocation(line: 502, column: 88, scope: !1418, inlinedAt: !1628, atomGroup: 3, atomRank: 1)
!1643 = !DILocation(line: 502, column: 5, scope: !1408, inlinedAt: !1628, atomGroup: 4, atomRank: 1)
!1644 = distinct !{!1644, !1645, !1646}
!1645 = !DILocation(line: 502, column: 5, scope: !1408, inlinedAt: !1628)
!1646 = !DILocation(line: 508, column: 5, scope: !1408, inlinedAt: !1628)
!1647 = !DILocation(line: 505, column: 57, scope: !1414, inlinedAt: !1628)
!1648 = !DILocation(line: 505, column: 51, scope: !1414, inlinedAt: !1628)
!1649 = !DILocation(line: 505, column: 39, scope: !1414, inlinedAt: !1628, atomGroup: 6, atomRank: 2)
!1650 = !DILocation(line: 0, scope: !1414, inlinedAt: !1628)
!1651 = !DILocation(line: 505, column: 111, scope: !1414, inlinedAt: !1628, atomGroup: 7, atomRank: 2)
!1652 = !DILocation(line: 505, column: 136, scope: !1414, inlinedAt: !1628)
!1653 = !DILocation(line: 505, column: 122, scope: !1414, inlinedAt: !1628)
!1654 = !DILocation(line: 593, column: 5, scope: !1614)
!1655 = !DILocation(line: 594, column: 5, scope: !1614, atomGroup: 6, atomRank: 1)
!1656 = !DILocation(line: 595, column: 1, scope: !1614, atomGroup: 7, atomRank: 1)
!1657 = distinct !DISubprogram(name: "BtlObj_CreateChara", scope: !238, file: !238, line: 598, type: !525, scopeLine: 598, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1658, keyInstructions: true)
!1658 = !{!1659, !1660}
!1659 = !DILocalVariable(name: "slot", arg: 1, scope: !1657, file: !238, line: 598, type: !19)
!1660 = !DILocalVariable(name: "__r2l26", scope: !1661, file: !238, line: 599, type: !1528)
!1661 = distinct !DILexicalBlock(scope: !1657, file: !238, line: 599, column: 13)
!1662 = !DILocation(line: 0, scope: !1657)
!1663 = !DILocation(line: 599, column: 38, scope: !1661, atomGroup: 2, atomRank: 2)
!1664 = !DILocation(line: 0, scope: !1661)
!1665 = !DILocation(line: 0, scope: !1582, inlinedAt: !1666)
!1666 = distinct !DILocation(line: 599, column: 61, scope: !1661)
!1667 = !DILocation(line: 567, column: 14, scope: !1582, inlinedAt: !1666, atomGroup: 1, atomRank: 2)
!1668 = !DILocation(line: 570, column: 12, scope: !1594, inlinedAt: !1666, atomGroup: 2, atomRank: 2)
!1669 = !DILocation(line: 570, column: 12, scope: !1594, inlinedAt: !1666, atomGroup: 2, atomRank: 1)
!1670 = !DILocation(line: 0, scope: !1451, inlinedAt: !1671)
!1671 = distinct !DILocation(line: 573, column: 11, scope: !1582, inlinedAt: !1666)
!1672 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1671)
!1673 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1671, atomGroup: 1, atomRank: 3)
!1674 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1671, atomGroup: 1, atomRank: 2)
!1675 = !DILocation(line: 574, column: 5, scope: !1582, inlinedAt: !1666)
!1676 = !DILocation(line: 576, column: 26, scope: !1606, inlinedAt: !1666, atomGroup: 6, atomRank: 3)
!1677 = !DILocation(line: 576, column: 26, scope: !1606, inlinedAt: !1666, atomGroup: 6, atomRank: 2)
!1678 = !DILocation(line: 576, column: 14, scope: !1606, inlinedAt: !1666)
!1679 = !DILocation(line: 576, column: 24, scope: !1606, inlinedAt: !1666, atomGroup: 6, atomRank: 1)
!1680 = !DILocation(line: 577, column: 9, scope: !1606, inlinedAt: !1666)
!1681 = !DILocation(line: 578, column: 5, scope: !1606, inlinedAt: !1666)
!1682 = !DILocation(line: 599, column: 5, scope: !1657, atomGroup: 1, atomRank: 1)
!1683 = distinct !DISubprogram(name: "BtlRes_GetSlot", scope: !238, file: !238, line: 1486, type: !1684, scopeLine: 1486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1686, keyInstructions: true)
!1684 = !DISubroutineType(types: !1685)
!1685 = !{!1528, !19}
!1686 = !{!1687, !1688, !1703, !1704}
!1687 = !DILocalVariable(name: "number", arg: 1, scope: !1683, file: !238, line: 1486, type: !19)
!1688 = !DILocalVariable(name: "res", scope: !1683, file: !238, line: 1487, type: !1689)
!1689 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1690, size: 32)
!1690 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlResWork", file: !7, line: 243, baseType: !1691)
!1691 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlResWork", file: !7, line: 236, size: 12128, elements: !1692)
!1692 = !{!1693, !1697, !1699, !1700, !1701, !1702}
!1693 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !1691, file: !7, line: 237, baseType: !1694, size: 10752)
!1694 = !DICompositeType(tag: DW_TAG_array_type, baseType: !320, size: 10752, elements: !1695)
!1695 = !{!1696}
!1696 = !DISubrange(count: 24)
!1697 = !DIDerivedType(tag: DW_TAG_member, name: "fixed", scope: !1691, file: !7, line: 238, baseType: !1698, size: 896, offset: 10752)
!1698 = !DICompositeType(tag: DW_TAG_array_type, baseType: !320, size: 896, elements: !127)
!1699 = !DIDerivedType(tag: DW_TAG_member, name: "spare", scope: !1691, file: !7, line: 239, baseType: !324, size: 384, offset: 11648)
!1700 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1691, file: !7, line: 240, baseType: !349, size: 32, offset: 12032)
!1701 = !DIDerivedType(tag: DW_TAG_member, name: "pending", scope: !1691, file: !7, line: 241, baseType: !19, size: 32, offset: 12064)
!1702 = !DIDerivedType(tag: DW_TAG_member, name: "prealloc", scope: !1691, file: !7, line: 242, baseType: !19, size: 32, offset: 12096)
!1703 = !DILocalVariable(name: "slot", scope: !1683, file: !238, line: 1488, type: !319)
!1704 = !DILocalVariable(name: "i", scope: !1683, file: !238, line: 1489, type: !19)
!1705 = !DILocation(line: 0, scope: !1683)
!1706 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !1711)
!1707 = distinct !DISubprogram(name: "BtlRes_GetWork", scope: !238, file: !238, line: 613, type: !1708, scopeLine: 613, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1708 = !DISubroutineType(types: !1709)
!1709 = !{!1710}
!1710 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1690, size: 64)
!1711 = distinct !DILocation(line: 1487, column: 39, scope: !1683)
!1712 = !DILocation(line: 614, column: 26, scope: !1707, inlinedAt: !1711, atomGroup: 1, atomRank: 3)
!1713 = !DILocation(line: 1491, column: 14, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1683, file: !238, line: 1491, column: 9)
!1715 = !DILocation(line: 1491, column: 23, scope: !1714, atomGroup: 2, atomRank: 2)
!1716 = !DILocation(line: 1491, column: 23, scope: !1714, atomGroup: 2, atomRank: 1)
!1717 = !DILocation(line: 1492, column: 21, scope: !1718)
!1718 = distinct !DILexicalBlock(scope: !1714, file: !238, line: 1491, column: 29)
!1719 = !DILocation(line: 1494, column: 23, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1721, file: !238, line: 1494, column: 17)
!1721 = distinct !DILexicalBlock(scope: !1722, file: !238, line: 1493, column: 33)
!1722 = distinct !DILexicalBlock(scope: !1718, file: !238, line: 1493, column: 9)
!1723 = !DILocation(line: 1494, column: 30, scope: !1720, atomGroup: 7, atomRank: 2)
!1724 = !DILocation(line: 1494, column: 30, scope: !1720, atomGroup: 7, atomRank: 1)
!1725 = !DILocation(line: 1495, column: 24, scope: !1726, atomGroup: 8, atomRank: 2)
!1726 = distinct !DILexicalBlock(scope: !1720, file: !238, line: 1494, column: 41)
!1727 = !DILocation(line: 1495, column: 17, scope: !1726, atomGroup: 8, atomRank: 1)
!1728 = !DILocation(line: 1497, column: 17, scope: !1721, atomGroup: 9, atomRank: 2)
!1729 = !DILocation(line: 1494, column: 30, scope: !1720, atomGroup: 152, atomRank: 2)
!1730 = !DILocation(line: 1494, column: 30, scope: !1720, atomGroup: 152, atomRank: 1)
!1731 = !DILocation(line: 1502, column: 19, scope: !1732)
!1732 = distinct !DILexicalBlock(scope: !1733, file: !238, line: 1502, column: 13)
!1733 = distinct !DILexicalBlock(scope: !1734, file: !238, line: 1501, column: 30)
!1734 = distinct !DILexicalBlock(scope: !1683, file: !238, line: 1501, column: 5)
!1735 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 16, atomRank: 2)
!1736 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 16, atomRank: 1)
!1737 = !DILocation(line: 1503, column: 20, scope: !1738, atomGroup: 17, atomRank: 2)
!1738 = distinct !DILexicalBlock(scope: !1732, file: !238, line: 1502, column: 37)
!1739 = !DILocation(line: 1503, column: 13, scope: !1738, atomGroup: 17, atomRank: 1)
!1740 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 18, atomRank: 2)
!1741 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 157, atomRank: 2)
!1742 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 157, atomRank: 1)
!1743 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 158, atomRank: 2)
!1744 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 162, atomRank: 2)
!1745 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 162, atomRank: 1)
!1746 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 163, atomRank: 2)
!1747 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 167, atomRank: 2)
!1748 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 167, atomRank: 1)
!1749 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 168, atomRank: 2)
!1750 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 172, atomRank: 2)
!1751 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 172, atomRank: 1)
!1752 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 173, atomRank: 2)
!1753 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 177, atomRank: 2)
!1754 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 177, atomRank: 1)
!1755 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 178, atomRank: 2)
!1756 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 182, atomRank: 2)
!1757 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 182, atomRank: 1)
!1758 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 183, atomRank: 2)
!1759 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 187, atomRank: 2)
!1760 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 187, atomRank: 1)
!1761 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 188, atomRank: 2)
!1762 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 192, atomRank: 2)
!1763 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 192, atomRank: 1)
!1764 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 193, atomRank: 2)
!1765 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 197, atomRank: 2)
!1766 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 197, atomRank: 1)
!1767 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 198, atomRank: 2)
!1768 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 202, atomRank: 2)
!1769 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 202, atomRank: 1)
!1770 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 203, atomRank: 2)
!1771 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 207, atomRank: 2)
!1772 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 207, atomRank: 1)
!1773 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 208, atomRank: 2)
!1774 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 212, atomRank: 2)
!1775 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 212, atomRank: 1)
!1776 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 213, atomRank: 2)
!1777 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 217, atomRank: 2)
!1778 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 217, atomRank: 1)
!1779 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 218, atomRank: 2)
!1780 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 222, atomRank: 2)
!1781 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 222, atomRank: 1)
!1782 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 223, atomRank: 2)
!1783 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 227, atomRank: 2)
!1784 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 227, atomRank: 1)
!1785 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 228, atomRank: 2)
!1786 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 232, atomRank: 2)
!1787 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 232, atomRank: 1)
!1788 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 233, atomRank: 2)
!1789 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 237, atomRank: 2)
!1790 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 237, atomRank: 1)
!1791 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 238, atomRank: 2)
!1792 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 242, atomRank: 2)
!1793 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 242, atomRank: 1)
!1794 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 243, atomRank: 2)
!1795 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 247, atomRank: 2)
!1796 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 247, atomRank: 1)
!1797 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 248, atomRank: 2)
!1798 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 252, atomRank: 2)
!1799 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 252, atomRank: 1)
!1800 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 253, atomRank: 2)
!1801 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 257, atomRank: 2)
!1802 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 257, atomRank: 1)
!1803 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 258, atomRank: 2)
!1804 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 262, atomRank: 2)
!1805 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 262, atomRank: 1)
!1806 = !DILocation(line: 1505, column: 13, scope: !1733, atomGroup: 263, atomRank: 2)
!1807 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 267, atomRank: 2)
!1808 = !DILocation(line: 1502, column: 26, scope: !1732, atomGroup: 267, atomRank: 1)
!1809 = !DILocation(line: 1508, column: 1, scope: !1683, atomGroup: 22, atomRank: 1)
!1810 = distinct !DISubprogram(name: "BtlObj_Rebind", scope: !238, file: !238, line: 603, type: !1811, scopeLine: 603, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1813, keyInstructions: true)
!1811 = !DISubroutineType(types: !1812)
!1812 = !{null, !19, !19}
!1813 = !{!1814, !1815, !1816, !1817}
!1814 = !DILocalVariable(name: "id", arg: 1, scope: !1810, file: !238, line: 603, type: !19)
!1815 = !DILocalVariable(name: "slot", arg: 2, scope: !1810, file: !238, line: 603, type: !19)
!1816 = !DILocalVariable(name: "res", scope: !1810, file: !238, line: 604, type: !319)
!1817 = !DILocalVariable(name: "obj", scope: !1810, file: !238, line: 605, type: !389)
!1818 = !DILocation(line: 0, scope: !1810)
!1819 = !DILocation(line: 604, column: 39, scope: !1810, atomGroup: 1, atomRank: 3)
!1820 = !DILocation(line: 0, scope: !1451, inlinedAt: !1821)
!1821 = distinct !DILocation(line: 605, column: 35, scope: !1810)
!1822 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1821)
!1823 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1821, atomGroup: 1, atomRank: 3)
!1824 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !1821, atomGroup: 1, atomRank: 2)
!1825 = !DILocation(line: 607, column: 5, scope: !1810)
!1826 = !DILocation(line: 608, column: 22, scope: !1810, atomGroup: 3, atomRank: 3)
!1827 = !DILocation(line: 608, column: 22, scope: !1810, atomGroup: 3, atomRank: 2)
!1828 = !DILocation(line: 608, column: 10, scope: !1810)
!1829 = !DILocation(line: 608, column: 20, scope: !1810, atomGroup: 3, atomRank: 1)
!1830 = !DILocation(line: 609, column: 5, scope: !1810)
!1831 = !DILocation(line: 610, column: 1, scope: !1810, atomGroup: 4, atomRank: 1)
!1832 = !DILocation(line: 614, column: 13, scope: !1707)
!1833 = !DILocation(line: 614, column: 26, scope: !1707, atomGroup: 1, atomRank: 3)
!1834 = !DILocation(line: 614, column: 12, scope: !1707, atomGroup: 1, atomRank: 2)
!1835 = !DILocation(line: 614, column: 5, scope: !1707, atomGroup: 1, atomRank: 1)
!1836 = distinct !DISubprogram(name: "BtlObj_RequestCharaModel", scope: !238, file: !238, line: 618, type: !340, scopeLine: 618, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1837, keyInstructions: true)
!1837 = !{!1838, !1839, !1840, !1841, !1842, !1843, !1845, !1846}
!1838 = !DILocalVariable(name: "side", arg: 1, scope: !1836, file: !238, line: 618, type: !19)
!1839 = !DILocalVariable(name: "chara", arg: 2, scope: !1836, file: !238, line: 618, type: !19)
!1840 = !DILocalVariable(name: "costume", arg: 3, scope: !1836, file: !238, line: 618, type: !19)
!1841 = !DILocalVariable(name: "variant", arg: 4, scope: !1836, file: !238, line: 618, type: !19)
!1842 = !DILocalVariable(name: "model", scope: !1836, file: !238, line: 619, type: !19)
!1843 = !DILocalVariable(name: "__r2l27", scope: !1844, file: !238, line: 627, type: !21)
!1844 = distinct !DILexicalBlock(scope: !1836, file: !238, line: 627, column: 13)
!1845 = !DILocalVariable(name: "__r2l28", scope: !1844, file: !238, line: 627, type: !21)
!1846 = !DILocalVariable(name: "__r2l29", scope: !1844, file: !238, line: 627, type: !21)
!1847 = !DILocation(line: 0, scope: !1836)
!1848 = !DILocation(line: 621, column: 17, scope: !1849, atomGroup: 1, atomRank: 2)
!1849 = distinct !DILexicalBlock(scope: !1836, file: !238, line: 621, column: 9)
!1850 = !DILocation(line: 0, scope: !1849)
!1851 = !DILocation(line: 627, column: 81, scope: !1844)
!1852 = !DILocation(line: 627, column: 95, scope: !1844)
!1853 = !DILocation(line: 627, column: 38, scope: !1844, atomGroup: 5, atomRank: 2)
!1854 = !DILocation(line: 0, scope: !1844)
!1855 = !DILocation(line: 627, column: 185, scope: !1844)
!1856 = !DILocation(line: 627, column: 128, scope: !1844, atomGroup: 6, atomRank: 2)
!1857 = !DILocation(line: 627, column: 218, scope: !1844, atomGroup: 7, atomRank: 2)
!1858 = !DILocation(line: 627, column: 276, scope: !1844, atomGroup: 4, atomRank: 2)
!1859 = !DILocation(line: 627, column: 5, scope: !1836, atomGroup: 8, atomRank: 1)
!1860 = !DISubprogram(name: "Port_Beta8ResolveFile", scope: !1575, file: !1575, line: 13, type: !1861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1861 = !DISubroutineType(types: !1862)
!1862 = !{!21, !21, !21, !21, !21, !21}
!1863 = distinct !DISubprogram(name: "BtlRes_Request", scope: !238, file: !238, line: 1443, type: !340, scopeLine: 1443, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1864, keyInstructions: true)
!1864 = !{!1865, !1866, !1867, !1868, !1869}
!1865 = !DILocalVariable(name: "fixed", arg: 1, scope: !1863, file: !238, line: 1443, type: !19)
!1866 = !DILocalVariable(name: "model", arg: 2, scope: !1863, file: !238, line: 1443, type: !19)
!1867 = !DILocalVariable(name: "anim0", arg: 3, scope: !1863, file: !238, line: 1443, type: !19)
!1868 = !DILocalVariable(name: "anim1", arg: 4, scope: !1863, file: !238, line: 1443, type: !19)
!1869 = !DILocalVariable(name: "slot", scope: !1863, file: !238, line: 1444, type: !319)
!1870 = !DILocation(line: 0, scope: !1863)
!1871 = !DILocation(line: 1446, column: 15, scope: !1872, atomGroup: 1, atomRank: 2)
!1872 = distinct !DILexicalBlock(scope: !1863, file: !238, line: 1446, column: 9)
!1873 = !DILocation(line: 1446, column: 15, scope: !1872, atomGroup: 1, atomRank: 1)
!1874 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !1875)
!1875 = distinct !DILocation(line: 1211, column: 40, scope: !1876, inlinedAt: !1882)
!1876 = distinct !DISubprogram(name: "BtlRes_AllocFixed", scope: !238, file: !238, line: 1210, type: !1877, scopeLine: 1210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1879, keyInstructions: true)
!1877 = !DISubroutineType(types: !1878)
!1878 = !{!1528}
!1879 = !{!1880, !1881}
!1880 = !DILocalVariable(name: "slot", scope: !1876, file: !238, line: 1211, type: !319)
!1881 = !DILocalVariable(name: "i", scope: !1876, file: !238, line: 1212, type: !19)
!1882 = distinct !DILocation(line: 1447, column: 16, scope: !1883)
!1883 = distinct !DILexicalBlock(scope: !1872, file: !238, line: 1446, column: 21)
!1884 = !DILocation(line: 614, column: 26, scope: !1707, inlinedAt: !1875, atomGroup: 1, atomRank: 3)
!1885 = !DILocation(line: 614, column: 12, scope: !1707, inlinedAt: !1875, atomGroup: 1, atomRank: 2)
!1886 = !DILocation(line: 1211, column: 58, scope: !1876, inlinedAt: !1882)
!1887 = !DILocation(line: 1211, column: 40, scope: !1876, inlinedAt: !1882, atomGroup: 1, atomRank: 2)
!1888 = !DILocation(line: 0, scope: !1876, inlinedAt: !1882)
!1889 = !DILocation(line: 1215, column: 21, scope: !1890, inlinedAt: !1882)
!1890 = distinct !DILexicalBlock(scope: !1891, file: !238, line: 1215, column: 13)
!1891 = distinct !DILexicalBlock(scope: !1892, file: !238, line: 1214, column: 29)
!1892 = distinct !DILexicalBlock(scope: !1876, file: !238, line: 1214, column: 5)
!1893 = !DILocation(line: 1215, column: 27, scope: !1890, inlinedAt: !1882)
!1894 = !DILocation(line: 1215, column: 27, scope: !1890, inlinedAt: !1882, atomGroup: 5, atomRank: 2)
!1895 = !DILocation(line: 1215, column: 13, scope: !1890, inlinedAt: !1882, atomGroup: 5, atomRank: 1)
!1896 = !DILocation(line: 1216, column: 25, scope: !1897, inlinedAt: !1882, atomGroup: 6, atomRank: 2)
!1897 = distinct !DILexicalBlock(scope: !1890, file: !238, line: 1215, column: 33)
!1898 = !DILocation(line: 1216, column: 25, scope: !1897, inlinedAt: !1882, atomGroup: 6, atomRank: 1)
!1899 = !DILocation(line: 1217, column: 20, scope: !1897, inlinedAt: !1882, atomGroup: 7, atomRank: 2)
!1900 = !DILocation(line: 1217, column: 13, scope: !1897, inlinedAt: !1882, atomGroup: 7, atomRank: 1)
!1901 = !DILocation(line: 1219, column: 13, scope: !1891, inlinedAt: !1882, atomGroup: 8, atomRank: 2)
!1902 = !DILocation(line: 1215, column: 27, scope: !1890, inlinedAt: !1882, atomGroup: 274, atomRank: 2)
!1903 = !DILocation(line: 1215, column: 13, scope: !1890, inlinedAt: !1882, atomGroup: 274, atomRank: 1)
!1904 = !DILocation(line: 1447, column: 16, scope: !1883, atomGroup: 2, atomRank: 2)
!1905 = !DILocation(line: 1448, column: 18, scope: !1906, atomGroup: 3, atomRank: 2)
!1906 = distinct !DILexicalBlock(scope: !1883, file: !238, line: 1448, column: 13)
!1907 = !DILocation(line: 1448, column: 18, scope: !1906, atomGroup: 3, atomRank: 1)
!1908 = !DILocalVariable(name: "slot", arg: 1, scope: !1909, file: !238, line: 1285, type: !1528)
!1909 = distinct !DISubprogram(name: "BtlRes_SetIds", scope: !238, file: !238, line: 1285, type: !1910, scopeLine: 1285, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1912, keyInstructions: true)
!1910 = !DISubroutineType(types: !1911)
!1911 = !{null, !1528, !19, !19, !19}
!1912 = !{!1908, !1913, !1914, !1915}
!1913 = !DILocalVariable(name: "model", arg: 2, scope: !1909, file: !238, line: 1285, type: !19)
!1914 = !DILocalVariable(name: "anim0", arg: 3, scope: !1909, file: !238, line: 1285, type: !19)
!1915 = !DILocalVariable(name: "anim1", arg: 4, scope: !1909, file: !238, line: 1285, type: !19)
!1916 = !DILocation(line: 0, scope: !1909, inlinedAt: !1917)
!1917 = distinct !DILocation(line: 1451, column: 9, scope: !1883)
!1918 = !DILocalVariable(name: "file", arg: 1, scope: !1919, file: !238, line: 1274, type: !1922)
!1919 = distinct !DISubprogram(name: "BtlRes_SetFileId", scope: !238, file: !238, line: 1274, type: !1920, scopeLine: 1274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1923, keyInstructions: true)
!1920 = !DISubroutineType(types: !1921)
!1921 = !{null, !1922, !19}
!1922 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 64)
!1923 = !{!1918, !1924}
!1924 = !DILocalVariable(name: "id", arg: 2, scope: !1919, file: !238, line: 1274, type: !19)
!1925 = !DILocation(line: 0, scope: !1919, inlinedAt: !1926)
!1926 = distinct !DILocation(line: 1286, column: 5, scope: !1909, inlinedAt: !1917)
!1927 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !1926, atomGroup: 1, atomRank: 2)
!1928 = distinct !DILexicalBlock(scope: !1919, file: !238, line: 1275, column: 9)
!1929 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !1926, atomGroup: 1, atomRank: 1)
!1930 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !1926)
!1931 = distinct !DILexicalBlock(scope: !1928, file: !238, line: 1275, column: 18)
!1932 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !1926, atomGroup: 2, atomRank: 1)
!1933 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !1926, atomGroup: 3, atomRank: 2)
!1934 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !1926)
!1935 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !1926, atomGroup: 4, atomRank: 2)
!1936 = distinct !DILexicalBlock(scope: !1928, file: !238, line: 1278, column: 16)
!1937 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !1926, atomGroup: 4, atomRank: 1)
!1938 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !1926)
!1939 = distinct !DILexicalBlock(scope: !1936, file: !238, line: 1278, column: 29)
!1940 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !1926, atomGroup: 5, atomRank: 1)
!1941 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !1926)
!1942 = !DILocation(line: 0, scope: !1928, inlinedAt: !1926)
!1943 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !1926, atomGroup: 7, atomRank: 1)
!1944 = !DILocation(line: 1287, column: 23, scope: !1909, inlinedAt: !1917)
!1945 = !DILocation(line: 0, scope: !1919, inlinedAt: !1946)
!1946 = distinct !DILocation(line: 1287, column: 5, scope: !1909, inlinedAt: !1917)
!1947 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !1946, atomGroup: 1, atomRank: 2)
!1948 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !1946, atomGroup: 1, atomRank: 1)
!1949 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !1946)
!1950 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !1946, atomGroup: 2, atomRank: 1)
!1951 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !1946, atomGroup: 3, atomRank: 2)
!1952 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !1946)
!1953 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !1946, atomGroup: 4, atomRank: 2)
!1954 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !1946, atomGroup: 4, atomRank: 1)
!1955 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !1946)
!1956 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !1946, atomGroup: 5, atomRank: 1)
!1957 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !1946)
!1958 = !DILocation(line: 0, scope: !1928, inlinedAt: !1946)
!1959 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !1946, atomGroup: 7, atomRank: 1)
!1960 = !DILocation(line: 1288, column: 23, scope: !1909, inlinedAt: !1917)
!1961 = !DILocation(line: 0, scope: !1919, inlinedAt: !1962)
!1962 = distinct !DILocation(line: 1288, column: 5, scope: !1909, inlinedAt: !1917)
!1963 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !1962, atomGroup: 1, atomRank: 2)
!1964 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !1962, atomGroup: 1, atomRank: 1)
!1965 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !1962)
!1966 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !1962, atomGroup: 2, atomRank: 1)
!1967 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !1962, atomGroup: 3, atomRank: 2)
!1968 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !1962)
!1969 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !1962, atomGroup: 4, atomRank: 2)
!1970 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !1962, atomGroup: 4, atomRank: 1)
!1971 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !1962)
!1972 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !1962, atomGroup: 5, atomRank: 1)
!1973 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !1962)
!1974 = !DILocation(line: 0, scope: !1928, inlinedAt: !1962)
!1975 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !1962, atomGroup: 7, atomRank: 1)
!1976 = !DILocation(line: 1452, column: 9, scope: !1883)
!1977 = !DILocation(line: 1453, column: 26, scope: !1883)
!1978 = !DILocation(line: 1453, column: 25, scope: !1883)
!1979 = !DILocation(line: 1453, column: 9, scope: !1883)
!1980 = !DILocation(line: 1454, column: 26, scope: !1883)
!1981 = !DILocation(line: 1454, column: 25, scope: !1883)
!1982 = !DILocation(line: 1454, column: 9, scope: !1883)
!1983 = !DILocation(line: 1455, column: 5, scope: !1883)
!1984 = !DILocation(line: 1456, column: 16, scope: !1985, atomGroup: 5, atomRank: 3)
!1985 = distinct !DILexicalBlock(scope: !1872, file: !238, line: 1455, column: 12)
!1986 = !DILocation(line: 1456, column: 16, scope: !1985, atomGroup: 5, atomRank: 2)
!1987 = !DILocation(line: 1457, column: 18, scope: !1988, atomGroup: 6, atomRank: 2)
!1988 = distinct !DILexicalBlock(scope: !1985, file: !238, line: 1457, column: 13)
!1989 = !DILocation(line: 1457, column: 18, scope: !1988, atomGroup: 6, atomRank: 1)
!1990 = !DILocation(line: 0, scope: !1909, inlinedAt: !1991)
!1991 = distinct !DILocation(line: 1460, column: 9, scope: !1985)
!1992 = !DILocation(line: 0, scope: !1919, inlinedAt: !1993)
!1993 = distinct !DILocation(line: 1286, column: 5, scope: !1909, inlinedAt: !1991)
!1994 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !1993, atomGroup: 1, atomRank: 2)
!1995 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !1993, atomGroup: 1, atomRank: 1)
!1996 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !1993)
!1997 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !1993, atomGroup: 2, atomRank: 1)
!1998 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !1993, atomGroup: 3, atomRank: 2)
!1999 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !1993)
!2000 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !1993, atomGroup: 4, atomRank: 2)
!2001 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !1993, atomGroup: 4, atomRank: 1)
!2002 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !1993)
!2003 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !1993, atomGroup: 5, atomRank: 1)
!2004 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !1993)
!2005 = !DILocation(line: 0, scope: !1928, inlinedAt: !1993)
!2006 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !1993, atomGroup: 7, atomRank: 1)
!2007 = !DILocation(line: 1287, column: 23, scope: !1909, inlinedAt: !1991)
!2008 = !DILocation(line: 0, scope: !1919, inlinedAt: !2009)
!2009 = distinct !DILocation(line: 1287, column: 5, scope: !1909, inlinedAt: !1991)
!2010 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !2009, atomGroup: 1, atomRank: 2)
!2011 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !2009, atomGroup: 1, atomRank: 1)
!2012 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !2009)
!2013 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !2009, atomGroup: 2, atomRank: 1)
!2014 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !2009, atomGroup: 3, atomRank: 2)
!2015 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !2009)
!2016 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !2009, atomGroup: 4, atomRank: 2)
!2017 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !2009, atomGroup: 4, atomRank: 1)
!2018 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !2009)
!2019 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !2009, atomGroup: 5, atomRank: 1)
!2020 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !2009)
!2021 = !DILocation(line: 0, scope: !1928, inlinedAt: !2009)
!2022 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !2009, atomGroup: 7, atomRank: 1)
!2023 = !DILocation(line: 1288, column: 23, scope: !1909, inlinedAt: !1991)
!2024 = !DILocation(line: 0, scope: !1919, inlinedAt: !2025)
!2025 = distinct !DILocation(line: 1288, column: 5, scope: !1909, inlinedAt: !1991)
!2026 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !2025, atomGroup: 1, atomRank: 2)
!2027 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !2025, atomGroup: 1, atomRank: 1)
!2028 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !2025)
!2029 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !2025, atomGroup: 2, atomRank: 1)
!2030 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !2025, atomGroup: 3, atomRank: 2)
!2031 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !2025)
!2032 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !2025, atomGroup: 4, atomRank: 2)
!2033 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !2025, atomGroup: 4, atomRank: 1)
!2034 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !2025)
!2035 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !2025, atomGroup: 5, atomRank: 1)
!2036 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !2025)
!2037 = !DILocation(line: 0, scope: !1928, inlinedAt: !2025)
!2038 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !2025, atomGroup: 7, atomRank: 1)
!2039 = !DILocalVariable(name: "file", arg: 1, scope: !2040, file: !238, line: 1335, type: !1922)
!2040 = distinct !DISubprogram(name: "BtlRes_LoadFile", scope: !238, file: !238, line: 1335, type: !1920, scopeLine: 1335, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2041, keyInstructions: true)
!2041 = !{!2039, !2042}
!2042 = !DILocalVariable(name: "fromHeap", arg: 2, scope: !2040, file: !238, line: 1335, type: !19)
!2043 = !DILocation(line: 0, scope: !2040, inlinedAt: !2044)
!2044 = distinct !DILocation(line: 1461, column: 9, scope: !1985)
!2045 = !DILocalVariable(name: "file", arg: 1, scope: !2046, file: !238, line: 1292, type: !1922)
!2046 = distinct !DISubprogram(name: "BtlRes_FreeFile", scope: !238, file: !238, line: 1292, type: !2047, scopeLine: 1292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2049, keyInstructions: true)
!2047 = !DISubroutineType(types: !2048)
!2048 = !{!19, !1922}
!2049 = !{!2045, !2050}
!2050 = !DILocalVariable(name: "freed", scope: !2046, file: !238, line: 1293, type: !19)
!2051 = !DILocation(line: 0, scope: !2046, inlinedAt: !2052)
!2052 = distinct !DILocation(line: 1337, column: 9, scope: !2053, inlinedAt: !2044)
!2053 = distinct !DILexicalBlock(scope: !2054, file: !238, line: 1336, column: 24)
!2054 = distinct !DILexicalBlock(scope: !2040, file: !238, line: 1336, column: 9)
!2055 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !2052)
!2056 = distinct !DILexicalBlock(scope: !2046, file: !238, line: 1295, column: 9)
!2057 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !2052, atomGroup: 2, atomRank: 2)
!2058 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !2052, atomGroup: 2, atomRank: 1)
!2059 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !2052)
!2060 = distinct !DILexicalBlock(scope: !2056, file: !238, line: 1295, column: 25)
!2061 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !2052)
!2062 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !2052, atomGroup: 4, atomRank: 1)
!2063 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !2052)
!2064 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !2052, atomGroup: 5, atomRank: 1)
!2065 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !2052)
!2066 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !2052, atomGroup: 6, atomRank: 1)
!2067 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2044, atomGroup: 309, atomRank: 1)
!2068 = distinct !DILexicalBlock(scope: !2053, file: !238, line: 1338, column: 13)
!2069 = !DILocation(line: 1338, column: 19, scope: !2068, inlinedAt: !2044)
!2070 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2044, atomGroup: 2, atomRank: 2)
!2071 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2044, atomGroup: 2, atomRank: 1)
!2072 = !DILocation(line: 1339, column: 25, scope: !2073, inlinedAt: !2044, atomGroup: 3, atomRank: 2)
!2073 = distinct !DILexicalBlock(scope: !2068, file: !238, line: 1338, column: 28)
!2074 = !DILocation(line: 1339, column: 23, scope: !2073, inlinedAt: !2044, atomGroup: 3, atomRank: 1)
!2075 = !DILocation(line: 1340, column: 9, scope: !2073, inlinedAt: !2044)
!2076 = !DILocation(line: 1462, column: 26, scope: !1985)
!2077 = !DILocation(line: 1462, column: 25, scope: !1985)
!2078 = !DILocation(line: 0, scope: !2040, inlinedAt: !2079)
!2079 = distinct !DILocation(line: 1462, column: 9, scope: !1985)
!2080 = !DILocation(line: 0, scope: !2046, inlinedAt: !2081)
!2081 = distinct !DILocation(line: 1337, column: 9, scope: !2053, inlinedAt: !2079)
!2082 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !2081)
!2083 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !2081, atomGroup: 2, atomRank: 2)
!2084 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !2081, atomGroup: 2, atomRank: 1)
!2085 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !2081)
!2086 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !2081)
!2087 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !2081, atomGroup: 4, atomRank: 1)
!2088 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !2081)
!2089 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !2081, atomGroup: 5, atomRank: 1)
!2090 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !2081)
!2091 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !2081, atomGroup: 6, atomRank: 1)
!2092 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2079, atomGroup: 309, atomRank: 1)
!2093 = !DILocation(line: 1338, column: 19, scope: !2068, inlinedAt: !2079)
!2094 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2079, atomGroup: 2, atomRank: 2)
!2095 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2079, atomGroup: 2, atomRank: 1)
!2096 = !DILocation(line: 1339, column: 25, scope: !2073, inlinedAt: !2079, atomGroup: 3, atomRank: 2)
!2097 = !DILocation(line: 1339, column: 23, scope: !2073, inlinedAt: !2079, atomGroup: 3, atomRank: 1)
!2098 = !DILocation(line: 1340, column: 9, scope: !2073, inlinedAt: !2079)
!2099 = !DILocation(line: 1463, column: 26, scope: !1985)
!2100 = !DILocation(line: 1463, column: 25, scope: !1985)
!2101 = !DILocation(line: 0, scope: !2040, inlinedAt: !2102)
!2102 = distinct !DILocation(line: 1463, column: 9, scope: !1985)
!2103 = !DILocation(line: 0, scope: !2046, inlinedAt: !2104)
!2104 = distinct !DILocation(line: 1337, column: 9, scope: !2053, inlinedAt: !2102)
!2105 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !2104)
!2106 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !2104, atomGroup: 2, atomRank: 2)
!2107 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !2104, atomGroup: 2, atomRank: 1)
!2108 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !2104)
!2109 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !2104)
!2110 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !2104, atomGroup: 4, atomRank: 1)
!2111 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !2104)
!2112 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !2104, atomGroup: 5, atomRank: 1)
!2113 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !2104)
!2114 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !2104, atomGroup: 6, atomRank: 1)
!2115 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2102, atomGroup: 309, atomRank: 1)
!2116 = !DILocation(line: 1338, column: 19, scope: !2068, inlinedAt: !2102)
!2117 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2102, atomGroup: 2, atomRank: 2)
!2118 = !DILocation(line: 1338, column: 22, scope: !2068, inlinedAt: !2102, atomGroup: 2, atomRank: 1)
!2119 = !DILocation(line: 1339, column: 25, scope: !2073, inlinedAt: !2102, atomGroup: 3, atomRank: 2)
!2120 = !DILocation(line: 1339, column: 23, scope: !2073, inlinedAt: !2102, atomGroup: 3, atomRank: 1)
!2121 = !DILocation(line: 1340, column: 9, scope: !2073, inlinedAt: !2102)
!2122 = !DILocation(line: 1464, column: 15, scope: !1985)
!2123 = !DILocation(line: 1464, column: 21, scope: !1985)
!2124 = !DILocation(line: 1464, column: 21, scope: !1985, atomGroup: 8, atomRank: 2)
!2125 = !DILocation(line: 1464, column: 21, scope: !1985, atomGroup: 8, atomRank: 1)
!2126 = !DILocation(line: 0, scope: !1872)
!2127 = !DILocation(line: 1466, column: 18, scope: !1863)
!2128 = !DILocation(line: 1466, column: 18, scope: !1863, atomGroup: 9, atomRank: 2)
!2129 = !DILocation(line: 1466, column: 5, scope: !1863, atomGroup: 9, atomRank: 1)
!2130 = !DILocation(line: 1467, column: 1, scope: !1863, atomGroup: 10, atomRank: 1)
!2131 = distinct !DISubprogram(name: "BtlObj_GetWork", scope: !238, file: !238, line: 634, type: !2132, scopeLine: 634, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2132 = !DISubroutineType(types: !2133)
!2133 = !{!2134}
!2134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2135, size: 64)
!2135 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlObjWork", file: !7, line: 341, baseType: !2136)
!2136 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlObjWork", file: !7, line: 332, size: 5302784, elements: !2137)
!2137 = !{!2138, !2139, !2140, !2141, !2142, !2143, !2144, !2145}
!2138 = !DIDerivedType(tag: DW_TAG_member, name: "table", scope: !2136, file: !7, line: 333, baseType: !418, size: 4036096)
!2139 = !DIDerivedType(tag: DW_TAG_member, name: "poolE0", scope: !2136, file: !7, line: 334, baseType: !925, size: 917632, offset: 4036096)
!2140 = !DIDerivedType(tag: DW_TAG_member, name: "pool70", scope: !2136, file: !7, line: 335, baseType: !1100, size: 3712, offset: 4953728)
!2141 = !DIDerivedType(tag: DW_TAG_member, name: "pool3", scope: !2136, file: !7, line: 336, baseType: !1233, size: 330368, offset: 4957440)
!2142 = !DIDerivedType(tag: DW_TAG_member, name: "light", scope: !2136, file: !7, line: 337, baseType: !654, size: 512, offset: 5287808)
!2143 = !DIDerivedType(tag: DW_TAG_member, name: "vis", scope: !2136, file: !7, line: 338, baseType: !492, size: 2272, offset: 5288320)
!2144 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !2136, file: !7, line: 339, baseType: !1690, size: 12128, offset: 5290592)
!2145 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !2136, file: !7, line: 340, baseType: !109, size: 64, offset: 5302720)
!2146 = !DILocation(line: 635, column: 12, scope: !2131, atomGroup: 1, atomRank: 3)
!2147 = !DILocation(line: 635, column: 12, scope: !2131, atomGroup: 1, atomRank: 2)
!2148 = !DILocation(line: 635, column: 5, scope: !2131, atomGroup: 1, atomRank: 1)
!2149 = distinct !DISubprogram(name: "BtlObj_IsInit", scope: !238, file: !238, line: 639, type: !563, scopeLine: 639, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2150 = !DILocation(line: 640, column: 12, scope: !2149)
!2151 = !DILocation(line: 640, column: 24, scope: !2149, atomGroup: 1, atomRank: 3)
!2152 = !DILocation(line: 640, column: 24, scope: !2149, atomGroup: 1, atomRank: 2)
!2153 = !DILocation(line: 640, column: 5, scope: !2149, atomGroup: 1, atomRank: 1)
!2154 = distinct !DISubprogram(name: "BtlRes_CommitReloadEx", scope: !238, file: !238, line: 644, type: !399, scopeLine: 644, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2155 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !2156)
!2156 = distinct !DILocation(line: 1353, column: 39, scope: !2157, inlinedAt: !2165)
!2157 = distinct !DISubprogram(name: "BtlRes_CommitReload", scope: !238, file: !238, line: 1352, type: !399, scopeLine: 1352, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2158, keyInstructions: true)
!2158 = !{!2159, !2160, !2164}
!2159 = !DILocalVariable(name: "res", scope: !2157, file: !238, line: 1353, type: !1689)
!2160 = !DILocalVariable(name: "__r2l32", scope: !2161, file: !238, line: 1356, type: !349)
!2161 = distinct !DILexicalBlock(scope: !2162, file: !238, line: 1356, column: 10)
!2162 = distinct !DILexicalBlock(scope: !2163, file: !238, line: 1355, column: 28)
!2163 = distinct !DILexicalBlock(scope: !2157, file: !238, line: 1355, column: 9)
!2164 = !DILocalVariable(name: "__r2l33", scope: !2161, file: !238, line: 1356, type: !1922)
!2165 = distinct !DILocation(line: 645, column: 5, scope: !2154)
!2166 = !DILocation(line: 0, scope: !2157, inlinedAt: !2165)
!2167 = !DILocation(line: 1355, column: 14, scope: !2163, inlinedAt: !2165)
!2168 = !DILocation(line: 1355, column: 22, scope: !2163, inlinedAt: !2165, atomGroup: 2, atomRank: 2)
!2169 = !DILocation(line: 1355, column: 22, scope: !2163, inlinedAt: !2165, atomGroup: 2, atomRank: 1)
!2170 = !DILocation(line: 1356, column: 40, scope: !2161, inlinedAt: !2165)
!2171 = !DILocation(line: 1356, column: 40, scope: !2161, inlinedAt: !2165, atomGroup: 3, atomRank: 2)
!2172 = !DILocation(line: 0, scope: !2161, inlinedAt: !2165)
!2173 = !DILocation(line: 1356, column: 71, scope: !2161, inlinedAt: !2165)
!2174 = !DILocation(line: 1356, column: 136, scope: !2161, inlinedAt: !2165)
!2175 = !DILocalVariable(name: "a", arg: 1, scope: !2176, file: !238, line: 1261, type: !1922)
!2176 = distinct !DISubprogram(name: "BtlRes_SwapFile", scope: !238, file: !238, line: 1261, type: !2177, scopeLine: 1261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2179, keyInstructions: true)
!2177 = !DISubroutineType(types: !2178)
!2178 = !{null, !1922, !1922}
!2179 = !{!2175, !2180, !2181}
!2180 = !DILocalVariable(name: "b", arg: 2, scope: !2176, file: !238, line: 1261, type: !1922)
!2181 = !DILocalVariable(name: "tmp", scope: !2176, file: !238, line: 1262, type: !325)
!2182 = !DILocation(line: 0, scope: !2176, inlinedAt: !2183)
!2183 = distinct !DILocation(line: 1356, column: 111, scope: !2161, inlinedAt: !2165)
!2184 = !DILocation(line: 1264, column: 18, scope: !2176, inlinedAt: !2183, atomGroup: 1, atomRank: 2)
!2185 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !2183)
!2186 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !2183, atomGroup: 2, atomRank: 2)
!2187 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !2183)
!2188 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !2183, atomGroup: 3, atomRank: 2)
!2189 = !DILocalVariable(name: "dst", arg: 1, scope: !2190, file: !238, line: 1254, type: !1922)
!2190 = distinct !DISubprogram(name: "BtlRes_CopyFile", scope: !238, file: !238, line: 1254, type: !2177, scopeLine: 1254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2191, keyInstructions: true)
!2191 = !{!2189, !2192}
!2192 = !DILocalVariable(name: "src", arg: 2, scope: !2190, file: !238, line: 1254, type: !1922)
!2193 = !DILocation(line: 0, scope: !2190, inlinedAt: !2194)
!2194 = distinct !DILocation(line: 1267, column: 5, scope: !2176, inlinedAt: !2183)
!2195 = !DILocation(line: 1255, column: 21, scope: !2190, inlinedAt: !2194, atomGroup: 1, atomRank: 2)
!2196 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !2194, atomGroup: 1, atomRank: 1)
!2197 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !2194)
!2198 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !2194, atomGroup: 2, atomRank: 2)
!2199 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !2194, atomGroup: 2, atomRank: 1)
!2200 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !2194)
!2201 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !2194, atomGroup: 3, atomRank: 2)
!2202 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !2194, atomGroup: 3, atomRank: 1)
!2203 = !DILocation(line: 1268, column: 12, scope: !2176, inlinedAt: !2183, atomGroup: 4, atomRank: 1)
!2204 = !DILocation(line: 1269, column: 13, scope: !2176, inlinedAt: !2183, atomGroup: 5, atomRank: 1)
!2205 = !DILocation(line: 1270, column: 11, scope: !2176, inlinedAt: !2183, atomGroup: 6, atomRank: 1)
!2206 = !DILocation(line: 1357, column: 22, scope: !2162, inlinedAt: !2165, atomGroup: 5, atomRank: 1)
!2207 = !DILocation(line: 1358, column: 5, scope: !2162, inlinedAt: !2165)
!2208 = !DILocation(line: 646, column: 1, scope: !2154, atomGroup: 1, atomRank: 1)
!2209 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !2210)
!2210 = distinct !DILocation(line: 1353, column: 39, scope: !2157)
!2211 = !DILocation(line: 0, scope: !2157)
!2212 = !DILocation(line: 1355, column: 14, scope: !2163)
!2213 = !DILocation(line: 1355, column: 22, scope: !2163, atomGroup: 2, atomRank: 2)
!2214 = !DILocation(line: 1355, column: 22, scope: !2163, atomGroup: 2, atomRank: 1)
!2215 = !DILocation(line: 1356, column: 40, scope: !2161)
!2216 = !DILocation(line: 1356, column: 40, scope: !2161, atomGroup: 3, atomRank: 2)
!2217 = !DILocation(line: 0, scope: !2161)
!2218 = !DILocation(line: 1356, column: 71, scope: !2161)
!2219 = !DILocation(line: 1356, column: 136, scope: !2161)
!2220 = !DILocation(line: 0, scope: !2176, inlinedAt: !2221)
!2221 = distinct !DILocation(line: 1356, column: 111, scope: !2161)
!2222 = !DILocation(line: 1264, column: 18, scope: !2176, inlinedAt: !2221, atomGroup: 1, atomRank: 2)
!2223 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !2221)
!2224 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !2221, atomGroup: 2, atomRank: 2)
!2225 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !2221)
!2226 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !2221, atomGroup: 3, atomRank: 2)
!2227 = !DILocation(line: 0, scope: !2190, inlinedAt: !2228)
!2228 = distinct !DILocation(line: 1267, column: 5, scope: !2176, inlinedAt: !2221)
!2229 = !DILocation(line: 1255, column: 21, scope: !2190, inlinedAt: !2228, atomGroup: 1, atomRank: 2)
!2230 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !2228, atomGroup: 1, atomRank: 1)
!2231 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !2228)
!2232 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !2228, atomGroup: 2, atomRank: 2)
!2233 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !2228, atomGroup: 2, atomRank: 1)
!2234 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !2228)
!2235 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !2228, atomGroup: 3, atomRank: 2)
!2236 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !2228, atomGroup: 3, atomRank: 1)
!2237 = !DILocation(line: 1268, column: 12, scope: !2176, inlinedAt: !2221, atomGroup: 4, atomRank: 1)
!2238 = !DILocation(line: 1269, column: 13, scope: !2176, inlinedAt: !2221, atomGroup: 5, atomRank: 1)
!2239 = !DILocation(line: 1270, column: 11, scope: !2176, inlinedAt: !2221, atomGroup: 6, atomRank: 1)
!2240 = !DILocation(line: 1357, column: 22, scope: !2162, atomGroup: 5, atomRank: 1)
!2241 = !DILocation(line: 1358, column: 5, scope: !2162)
!2242 = !DILocation(line: 1359, column: 1, scope: !2157, atomGroup: 6, atomRank: 1)
!2243 = distinct !DISubprogram(name: "BtlObj_Init", scope: !238, file: !238, line: 649, type: !547, scopeLine: 649, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2244, keyInstructions: true)
!2244 = !{!2245}
!2245 = !DILocalVariable(name: "prealloc", arg: 1, scope: !2243, file: !238, line: 649, type: !19)
!2246 = !DILocation(line: 0, scope: !2243)
!2247 = !DILocation(line: 1733, column: 111, scope: !2248, inlinedAt: !2249, atomGroup: 2, atomRank: 1)
!2248 = distinct !DISubprogram(name: "Port_StoryDetachedReset", scope: !238, file: !238, line: 1733, type: !399, scopeLine: 1733, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2249 = distinct !DILocation(line: 651, column: 45, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !2243, file: !238, line: 651, column: 2)
!2251 = !DILocation(line: 1733, column: 94, scope: !2248, inlinedAt: !2249, atomGroup: 1, atomRank: 1)
!2252 = !DILocation(line: 1733, column: 135, scope: !2248, inlinedAt: !2249)
!2253 = !DILocalVariable(name: "heap", arg: 1, scope: !2254, file: !238, line: 300, type: !19)
!2254 = distinct !DISubprogram(name: "Port_ObjExtraFreeAll", scope: !238, file: !238, line: 300, type: !547, scopeLine: 300, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2255, keyInstructions: true)
!2255 = !{!2253, !2256}
!2256 = !DILocalVariable(name: "i", scope: !2254, file: !238, line: 301, type: !19)
!2257 = !DILocation(line: 0, scope: !2254, inlinedAt: !2258)
!2258 = distinct !DILocation(line: 656, column: 5, scope: !2243)
!2259 = !DILocation(line: 303, column: 21, scope: !2260, inlinedAt: !2258)
!2260 = distinct !DILexicalBlock(scope: !2254, file: !238, line: 303, column: 5)
!2261 = !DILocation(line: 303, column: 19, scope: !2260, inlinedAt: !2258, atomGroup: 427, atomRank: 1)
!2262 = !DILocation(line: 303, column: 5, scope: !2254, inlinedAt: !2258, atomGroup: 428, atomRank: 1)
!2263 = !DILocation(line: 304, column: 41, scope: !2264, inlinedAt: !2258)
!2264 = distinct !DILexicalBlock(scope: !2265, file: !238, line: 304, column: 13)
!2265 = distinct !DILexicalBlock(scope: !2260, file: !238, line: 303, column: 42)
!2266 = !DILocation(line: 304, column: 31, scope: !2264, inlinedAt: !2258)
!2267 = !DILocation(line: 304, column: 14, scope: !2264, inlinedAt: !2258)
!2268 = !DILocation(line: 307, column: 26, scope: !2265, inlinedAt: !2258, atomGroup: 6, atomRank: 1)
!2269 = !DILocation(line: 303, column: 38, scope: !2260, inlinedAt: !2258, atomGroup: 7, atomRank: 2)
!2270 = !DILocation(line: 303, column: 19, scope: !2260, inlinedAt: !2258, atomGroup: 2, atomRank: 1)
!2271 = !DILocation(line: 303, column: 5, scope: !2254, inlinedAt: !2258, atomGroup: 3, atomRank: 1)
!2272 = distinct !{!2272, !2273, !2274}
!2273 = !DILocation(line: 303, column: 5, scope: !2254, inlinedAt: !2258)
!2274 = !DILocation(line: 308, column: 5, scope: !2254, inlinedAt: !2258)
!2275 = !DILocation(line: 309, column: 20, scope: !2254, inlinedAt: !2258, atomGroup: 9, atomRank: 1)
!2276 = !DILocation(line: 310, column: 5, scope: !2254, inlinedAt: !2258)
!2277 = !DILocation(line: 658, column: 19, scope: !2243, atomGroup: 1, atomRank: 3)
!2278 = !DILocation(line: 658, column: 19, scope: !2243, atomGroup: 1, atomRank: 2)
!2279 = !DILocation(line: 658, column: 17, scope: !2243, atomGroup: 1, atomRank: 1)
!2280 = !DILocation(line: 659, column: 5, scope: !2243)
!2281 = !DILocation(line: 660, column: 5, scope: !2243)
!2282 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !2283)
!2283 = distinct !DILocation(line: 452, column: 40, scope: !1288, inlinedAt: !2284)
!2284 = distinct !DILocation(line: 661, column: 5, scope: !2243)
!2285 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !2283, atomGroup: 1, atomRank: 2)
!2286 = !DILocation(line: 0, scope: !1288, inlinedAt: !2284)
!2287 = !DILocation(line: 456, column: 5, scope: !1288, inlinedAt: !2284)
!2288 = !DILocation(line: 457, column: 10, scope: !1288, inlinedAt: !2284)
!2289 = !DILocation(line: 457, column: 19, scope: !1288, inlinedAt: !2284, atomGroup: 2, atomRank: 1)
!2290 = !DILocation(line: 458, column: 21, scope: !1288, inlinedAt: !2284)
!2291 = !DILocation(line: 458, column: 15, scope: !1288, inlinedAt: !2284)
!2292 = !DILocation(line: 458, column: 5, scope: !1288, inlinedAt: !2284)
!2293 = !DILocation(line: 459, column: 21, scope: !1288, inlinedAt: !2284)
!2294 = !DILocation(line: 459, column: 15, scope: !1288, inlinedAt: !2284)
!2295 = !DILocation(line: 459, column: 5, scope: !1288, inlinedAt: !2284)
!2296 = !DILocation(line: 461, column: 5, scope: !1288, inlinedAt: !2284, atomGroup: 144, atomRank: 1)
!2297 = !DILocation(line: 462, column: 15, scope: !1309, inlinedAt: !2284)
!2298 = !DILocation(line: 462, column: 18, scope: !1309, inlinedAt: !2284, atomGroup: 7, atomRank: 1)
!2299 = !DILocation(line: 463, column: 39, scope: !1309, inlinedAt: !2284)
!2300 = !DILocation(line: 463, column: 9, scope: !1309, inlinedAt: !2284)
!2301 = !DILocation(line: 464, column: 13, scope: !1309, inlinedAt: !2284, atomGroup: 8, atomRank: 2)
!2302 = !DILocation(line: 461, column: 26, scope: !1310, inlinedAt: !2284, atomGroup: 9, atomRank: 2)
!2303 = !DILocation(line: 461, column: 19, scope: !1310, inlinedAt: !2284, atomGroup: 5, atomRank: 1)
!2304 = !DILocation(line: 461, column: 5, scope: !1288, inlinedAt: !2284, atomGroup: 6, atomRank: 1)
!2305 = distinct !{!2305, !2306, !2307}
!2306 = !DILocation(line: 461, column: 5, scope: !1288, inlinedAt: !2284)
!2307 = !DILocation(line: 465, column: 5, scope: !1288, inlinedAt: !2284)
!2308 = !DILocation(line: 316, column: 13, scope: !921, inlinedAt: !2309)
!2309 = distinct !DILocation(line: 321, column: 46, scope: !949, inlinedAt: !2310)
!2310 = distinct !DILocation(line: 662, column: 5, scope: !2243)
!2311 = !DILocation(line: 316, column: 26, scope: !921, inlinedAt: !2309, atomGroup: 1, atomRank: 3)
!2312 = !DILocation(line: 316, column: 12, scope: !921, inlinedAt: !2309, atomGroup: 1, atomRank: 2)
!2313 = !DILocation(line: 0, scope: !949, inlinedAt: !2310)
!2314 = !DILocation(line: 325, column: 5, scope: !949, inlinedAt: !2310)
!2315 = !DILocation(line: 327, column: 5, scope: !949, inlinedAt: !2310, atomGroup: 126, atomRank: 1)
!2316 = !DILocation(line: 328, column: 38, scope: !963, inlinedAt: !2310)
!2317 = !DILocation(line: 328, column: 9, scope: !963, inlinedAt: !2310)
!2318 = !DILocation(line: 329, column: 13, scope: !963, inlinedAt: !2310, atomGroup: 6, atomRank: 2)
!2319 = !DILocation(line: 327, column: 27, scope: !964, inlinedAt: !2310, atomGroup: 7, atomRank: 2)
!2320 = !DILocation(line: 327, column: 19, scope: !964, inlinedAt: !2310, atomGroup: 4, atomRank: 1)
!2321 = !DILocation(line: 327, column: 5, scope: !949, inlinedAt: !2310, atomGroup: 5, atomRank: 1)
!2322 = distinct !{!2322, !2323, !2324}
!2323 = !DILocation(line: 327, column: 5, scope: !949, inlinedAt: !2310)
!2324 = !DILocation(line: 330, column: 5, scope: !949, inlinedAt: !2310)
!2325 = !DILocation(line: 370, column: 13, scope: !1096, inlinedAt: !2326)
!2326 = distinct !DILocation(line: 375, column: 46, scope: !1112, inlinedAt: !2327)
!2327 = distinct !DILocation(line: 663, column: 5, scope: !2243)
!2328 = !DILocation(line: 370, column: 26, scope: !1096, inlinedAt: !2326, atomGroup: 1, atomRank: 3)
!2329 = !DILocation(line: 370, column: 12, scope: !1096, inlinedAt: !2326, atomGroup: 1, atomRank: 2)
!2330 = !DILocation(line: 0, scope: !1112, inlinedAt: !2327)
!2331 = !DILocation(line: 378, column: 5, scope: !1112, inlinedAt: !2327)
!2332 = !DILocation(line: 380, column: 9, scope: !1124, inlinedAt: !2327)
!2333 = !DILocation(line: 380, column: 39, scope: !1124, inlinedAt: !2327)
!2334 = !DILocation(line: 380, column: 38, scope: !1124, inlinedAt: !2327)
!2335 = !DILocation(line: 664, column: 5, scope: !2243)
!2336 = !DILocation(line: 666, column: 5, scope: !2243)
!2337 = !DILocation(line: 0, scope: !514, inlinedAt: !2338)
!2338 = distinct !DILocation(line: 667, column: 5, scope: !2243)
!2339 = !DILocation(line: 145, column: 13, scope: !488, inlinedAt: !2340)
!2340 = distinct !DILocation(line: 150, column: 72, scope: !514, inlinedAt: !2338)
!2341 = !DILocation(line: 145, column: 26, scope: !488, inlinedAt: !2340, atomGroup: 1, atomRank: 3)
!2342 = !DILocation(line: 145, column: 12, scope: !488, inlinedAt: !2340, atomGroup: 1, atomRank: 2)
!2343 = !DILocation(line: 150, column: 90, scope: !514, inlinedAt: !2338)
!2344 = !DILocation(line: 1171, column: 5, scope: !2345, inlinedAt: !2346)
!2345 = distinct !DISubprogram(name: "BtlObj_InitDraw", scope: !238, file: !238, line: 1170, type: !399, scopeLine: 1170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2346 = distinct !DILocation(line: 668, column: 5, scope: !2243)
!2347 = !DILocation(line: 1172, column: 5, scope: !2345, inlinedAt: !2346)
!2348 = !DILocation(line: 1173, column: 5, scope: !2345, inlinedAt: !2346)
!2349 = !DILocation(line: 669, column: 1, scope: !2243, atomGroup: 2, atomRank: 1)
!2350 = !DILocation(line: 1733, column: 111, scope: !2248, atomGroup: 2, atomRank: 1)
!2351 = !DILocation(line: 1733, column: 94, scope: !2248, atomGroup: 1, atomRank: 1)
!2352 = !DILocation(line: 1733, column: 135, scope: !2248)
!2353 = !DILocation(line: 1733, column: 161, scope: !2248, atomGroup: 4, atomRank: 1)
!2354 = distinct !DISubprogram(name: "BtlRes_Init", scope: !238, file: !238, line: 1362, type: !547, scopeLine: 1362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2355, keyInstructions: true)
!2355 = !{!2356, !2357, !2358, !2359, !2360, !2361}
!2356 = !DILocalVariable(name: "prealloc", arg: 1, scope: !2354, file: !238, line: 1362, type: !19)
!2357 = !DILocalVariable(name: "res", scope: !2354, file: !238, line: 1363, type: !1689)
!2358 = !DILocalVariable(name: "number", scope: !2354, file: !238, line: 1364, type: !19)
!2359 = !DILocalVariable(name: "slot", scope: !2354, file: !238, line: 1365, type: !319)
!2360 = !DILocalVariable(name: "spare", scope: !2354, file: !238, line: 1366, type: !349)
!2361 = !DILocalVariable(name: "i", scope: !2354, file: !238, line: 1367, type: !19)
!2362 = !DILocation(line: 0, scope: !2354)
!2363 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !2364)
!2364 = distinct !DILocation(line: 1363, column: 39, scope: !2354)
!2365 = !DILocation(line: 614, column: 26, scope: !1707, inlinedAt: !2364, atomGroup: 1, atomRank: 3)
!2366 = !DILocation(line: 614, column: 12, scope: !1707, inlinedAt: !2364, atomGroup: 1, atomRank: 2)
!2367 = !DILocation(line: 1369, column: 5, scope: !2354)
!2368 = !DILocation(line: 1370, column: 10, scope: !2354)
!2369 = !DILocation(line: 1370, column: 19, scope: !2354, atomGroup: 3, atomRank: 1)
!2370 = !DILocation(line: 1371, column: 18, scope: !2371, atomGroup: 4, atomRank: 2)
!2371 = distinct !DILexicalBlock(scope: !2354, file: !238, line: 1371, column: 9)
!2372 = !DILocation(line: 1371, column: 18, scope: !2371, atomGroup: 4, atomRank: 1)
!2373 = !DILocation(line: 1373, column: 33, scope: !2374, atomGroup: 8, atomRank: 3)
!2374 = distinct !DILexicalBlock(scope: !2375, file: !238, line: 1372, column: 33)
!2375 = distinct !DILexicalBlock(scope: !2376, file: !238, line: 1372, column: 9)
!2376 = distinct !DILexicalBlock(scope: !2371, file: !238, line: 1371, column: 24)
!2377 = !DILocation(line: 1373, column: 33, scope: !2374, atomGroup: 8, atomRank: 2)
!2378 = !DILocation(line: 1373, column: 31, scope: !2374, atomGroup: 8, atomRank: 1)
!2379 = !DILocation(line: 1375, column: 35, scope: !2374, atomGroup: 9, atomRank: 1)
!2380 = !DILocation(line: 1377, column: 27, scope: !2374)
!2381 = !DILocation(line: 1377, column: 32, scope: !2374, atomGroup: 10, atomRank: 1)
!2382 = !DILocation(line: 1378, column: 27, scope: !2374)
!2383 = !DILocation(line: 1378, column: 30, scope: !2374, atomGroup: 11, atomRank: 1)
!2384 = !DILocation(line: 1379, column: 27, scope: !2374)
!2385 = !DILocation(line: 1379, column: 32, scope: !2374, atomGroup: 12, atomRank: 1)
!2386 = !DILocation(line: 1380, column: 13, scope: !2374)
!2387 = !DILocation(line: 1373, column: 33, scope: !2374, atomGroup: 435, atomRank: 3)
!2388 = !DILocation(line: 1373, column: 33, scope: !2374, atomGroup: 435, atomRank: 2)
!2389 = !DILocation(line: 1373, column: 13, scope: !2374)
!2390 = !DILocation(line: 1373, column: 31, scope: !2374, atomGroup: 435, atomRank: 1)
!2391 = !DILocation(line: 1375, column: 35, scope: !2374, atomGroup: 436, atomRank: 1)
!2392 = !DILocation(line: 1377, column: 32, scope: !2374, atomGroup: 437, atomRank: 1)
!2393 = !DILocation(line: 1378, column: 30, scope: !2374, atomGroup: 438, atomRank: 1)
!2394 = !DILocation(line: 1379, column: 32, scope: !2374, atomGroup: 439, atomRank: 1)
!2395 = !DILocation(line: 1373, column: 33, scope: !2374, atomGroup: 443, atomRank: 3)
!2396 = !DILocation(line: 1373, column: 33, scope: !2374, atomGroup: 443, atomRank: 2)
!2397 = !DILocation(line: 1373, column: 31, scope: !2374, atomGroup: 443, atomRank: 1)
!2398 = !DILocation(line: 1375, column: 35, scope: !2374, atomGroup: 444, atomRank: 1)
!2399 = !DILocation(line: 1377, column: 32, scope: !2374, atomGroup: 445, atomRank: 1)
!2400 = !DILocation(line: 1378, column: 30, scope: !2374, atomGroup: 446, atomRank: 1)
!2401 = !DILocation(line: 1379, column: 32, scope: !2374, atomGroup: 447, atomRank: 1)
!2402 = !DILocation(line: 1385, column: 33, scope: !2403, atomGroup: 20, atomRank: 3)
!2403 = distinct !DILexicalBlock(scope: !2404, file: !238, line: 1382, column: 33)
!2404 = distinct !DILexicalBlock(scope: !2376, file: !238, line: 1382, column: 9)
!2405 = !DILocation(line: 1385, column: 33, scope: !2403, atomGroup: 20, atomRank: 2)
!2406 = !DILocation(line: 1385, column: 13, scope: !2403)
!2407 = !DILocation(line: 1385, column: 31, scope: !2403, atomGroup: 20, atomRank: 1)
!2408 = !DILocation(line: 1386, column: 27, scope: !2403)
!2409 = !DILocation(line: 1386, column: 32, scope: !2403, atomGroup: 21, atomRank: 1)
!2410 = !DILocation(line: 1387, column: 27, scope: !2403)
!2411 = !DILocation(line: 1387, column: 30, scope: !2403, atomGroup: 22, atomRank: 1)
!2412 = !DILocation(line: 1388, column: 33, scope: !2403, atomGroup: 23, atomRank: 3)
!2413 = !DILocation(line: 1388, column: 33, scope: !2403, atomGroup: 23, atomRank: 2)
!2414 = !DILocation(line: 1388, column: 13, scope: !2403)
!2415 = !DILocation(line: 1388, column: 31, scope: !2403, atomGroup: 23, atomRank: 1)
!2416 = !DILocation(line: 1389, column: 27, scope: !2403)
!2417 = !DILocation(line: 1389, column: 32, scope: !2403, atomGroup: 24, atomRank: 1)
!2418 = !DILocation(line: 1390, column: 27, scope: !2403)
!2419 = !DILocation(line: 1390, column: 30, scope: !2403, atomGroup: 25, atomRank: 1)
!2420 = !DILocation(line: 1391, column: 34, scope: !2403)
!2421 = !DILocation(line: 1391, column: 20, scope: !2403)
!2422 = !DILocation(line: 1391, column: 13, scope: !2403)
!2423 = !DILocation(line: 1392, column: 34, scope: !2403)
!2424 = !DILocation(line: 1392, column: 20, scope: !2403)
!2425 = !DILocation(line: 1392, column: 13, scope: !2403)
!2426 = !DILocation(line: 1393, column: 29, scope: !2403)
!2427 = !DILocation(line: 1393, column: 45, scope: !2403)
!2428 = !DILocation(line: 0, scope: !2190, inlinedAt: !2429)
!2429 = distinct !DILocation(line: 1393, column: 13, scope: !2403)
!2430 = !DILocation(line: 1255, column: 21, scope: !2190, inlinedAt: !2429, atomGroup: 1, atomRank: 2)
!2431 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !2429, atomGroup: 1, atomRank: 1)
!2432 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !2429)
!2433 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !2429, atomGroup: 2, atomRank: 2)
!2434 = !DILocation(line: 1256, column: 10, scope: !2190, inlinedAt: !2429)
!2435 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !2429, atomGroup: 2, atomRank: 1)
!2436 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !2429)
!2437 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !2429, atomGroup: 3, atomRank: 2)
!2438 = !DILocation(line: 1257, column: 10, scope: !2190, inlinedAt: !2429)
!2439 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !2429, atomGroup: 3, atomRank: 1)
!2440 = !DILocation(line: 1394, column: 19, scope: !2403)
!2441 = !DILocation(line: 1394, column: 26, scope: !2403, atomGroup: 26, atomRank: 1)
!2442 = !DILocation(line: 1383, column: 21, scope: !2403, atomGroup: 451, atomRank: 2)
!2443 = !DILocation(line: 1385, column: 33, scope: !2403, atomGroup: 453, atomRank: 3)
!2444 = !DILocation(line: 1385, column: 33, scope: !2403, atomGroup: 453, atomRank: 2)
!2445 = !DILocation(line: 1385, column: 31, scope: !2403, atomGroup: 453, atomRank: 1)
!2446 = !DILocation(line: 1386, column: 32, scope: !2403, atomGroup: 454, atomRank: 1)
!2447 = !DILocation(line: 1387, column: 30, scope: !2403, atomGroup: 455, atomRank: 1)
!2448 = !DILocation(line: 1388, column: 33, scope: !2403, atomGroup: 456, atomRank: 3)
!2449 = !DILocation(line: 1388, column: 33, scope: !2403, atomGroup: 456, atomRank: 2)
!2450 = !DILocation(line: 1388, column: 31, scope: !2403, atomGroup: 456, atomRank: 1)
!2451 = !DILocation(line: 1389, column: 32, scope: !2403, atomGroup: 457, atomRank: 1)
!2452 = !DILocation(line: 1390, column: 30, scope: !2403, atomGroup: 458, atomRank: 1)
!2453 = !DILocation(line: 1255, column: 21, scope: !2190, inlinedAt: !2429, atomGroup: 459, atomRank: 2)
!2454 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !2429, atomGroup: 459, atomRank: 1)
!2455 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !2429, atomGroup: 460, atomRank: 2)
!2456 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !2429, atomGroup: 460, atomRank: 1)
!2457 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !2429, atomGroup: 461, atomRank: 2)
!2458 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !2429, atomGroup: 461, atomRank: 1)
!2459 = !DILocation(line: 1394, column: 26, scope: !2403, atomGroup: 463, atomRank: 1)
!2460 = !DILocation(line: 1396, column: 22, scope: !2376, atomGroup: 30, atomRank: 2)
!2461 = !DILocation(line: 1396, column: 14, scope: !2376)
!2462 = !DILocation(line: 1396, column: 19, scope: !2376, atomGroup: 30, atomRank: 1)
!2463 = !DILocation(line: 1397, column: 5, scope: !2376)
!2464 = !DILocation(line: 1364, column: 9, scope: !2354, atomGroup: 2, atomRank: 1)
!2465 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 36, atomRank: 2)
!2466 = distinct !DILexicalBlock(scope: !2467, file: !238, line: 1398, column: 30)
!2467 = distinct !DILexicalBlock(scope: !2354, file: !238, line: 1398, column: 5)
!2468 = !DILocation(line: 1400, column: 15, scope: !2466)
!2469 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 35, atomRank: 1)
!2470 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 467, atomRank: 2)
!2471 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 468, atomRank: 1)
!2472 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 473, atomRank: 2)
!2473 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 474, atomRank: 1)
!2474 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 479, atomRank: 2)
!2475 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 480, atomRank: 1)
!2476 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 485, atomRank: 2)
!2477 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 486, atomRank: 1)
!2478 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 491, atomRank: 2)
!2479 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 492, atomRank: 1)
!2480 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 497, atomRank: 2)
!2481 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 498, atomRank: 1)
!2482 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 503, atomRank: 2)
!2483 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 504, atomRank: 1)
!2484 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 509, atomRank: 2)
!2485 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 510, atomRank: 1)
!2486 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 515, atomRank: 2)
!2487 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 516, atomRank: 1)
!2488 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 521, atomRank: 2)
!2489 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 522, atomRank: 1)
!2490 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 527, atomRank: 2)
!2491 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 528, atomRank: 1)
!2492 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 533, atomRank: 2)
!2493 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 534, atomRank: 1)
!2494 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 539, atomRank: 2)
!2495 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 540, atomRank: 1)
!2496 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 545, atomRank: 2)
!2497 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 546, atomRank: 1)
!2498 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 551, atomRank: 2)
!2499 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 552, atomRank: 1)
!2500 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 557, atomRank: 2)
!2501 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 558, atomRank: 1)
!2502 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 563, atomRank: 2)
!2503 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 564, atomRank: 1)
!2504 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 569, atomRank: 2)
!2505 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 570, atomRank: 1)
!2506 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 575, atomRank: 2)
!2507 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 576, atomRank: 1)
!2508 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 581, atomRank: 2)
!2509 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 582, atomRank: 1)
!2510 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 587, atomRank: 2)
!2511 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 588, atomRank: 1)
!2512 = !DILocation(line: 1400, column: 30, scope: !2466, atomGroup: 593, atomRank: 2)
!2513 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 594, atomRank: 1)
!2514 = !DILocation(line: 1400, column: 22, scope: !2466, atomGroup: 600, atomRank: 1)
!2515 = !DILocation(line: 1402, column: 10, scope: !2354)
!2516 = !DILocation(line: 1402, column: 18, scope: !2354, atomGroup: 39, atomRank: 1)
!2517 = !DILocation(line: 1403, column: 1, scope: !2354, atomGroup: 40, atomRank: 1)
!2518 = !DISubprogram(name: "ObjShadow_InitPool", scope: !238, file: !238, line: 62, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2519 = !DILocation(line: 1171, column: 5, scope: !2345)
!2520 = !DILocation(line: 1172, column: 5, scope: !2345)
!2521 = !DILocation(line: 1173, column: 5, scope: !2345)
!2522 = !DILocation(line: 1174, column: 1, scope: !2345, atomGroup: 1, atomRank: 1)
!2523 = distinct !DISubprogram(name: "BtlObj_Term", scope: !238, file: !238, line: 672, type: !399, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2524 = !DILocation(line: 1178, column: 5, scope: !2525, inlinedAt: !2526)
!2525 = distinct !DISubprogram(name: "BtlObj_TermDraw", scope: !238, file: !238, line: 1177, type: !399, scopeLine: 1177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2526 = distinct !DILocation(line: 673, column: 5, scope: !2523)
!2527 = !DILocation(line: 1179, column: 5, scope: !2525, inlinedAt: !2526)
!2528 = !DILocation(line: 1180, column: 5, scope: !2525, inlinedAt: !2526)
!2529 = !DILocation(line: 675, column: 5, scope: !2523)
!2530 = !DILocation(line: 676, column: 5, scope: !2523)
!2531 = !DILocation(line: 0, scope: !2254, inlinedAt: !2532)
!2532 = distinct !DILocation(line: 678, column: 5, scope: !2523)
!2533 = !DILocation(line: 303, column: 21, scope: !2260, inlinedAt: !2532)
!2534 = !DILocation(line: 303, column: 19, scope: !2260, inlinedAt: !2532, atomGroup: 427, atomRank: 1)
!2535 = !DILocation(line: 303, column: 5, scope: !2254, inlinedAt: !2532, atomGroup: 428, atomRank: 1)
!2536 = !DILocation(line: 304, column: 41, scope: !2264, inlinedAt: !2532)
!2537 = !DILocation(line: 304, column: 31, scope: !2264, inlinedAt: !2532)
!2538 = !DILocation(line: 304, column: 14, scope: !2264, inlinedAt: !2532)
!2539 = !DILocation(line: 304, column: 14, scope: !2264, inlinedAt: !2532, atomGroup: 4, atomRank: 2)
!2540 = !DILocation(line: 304, column: 59, scope: !2264, inlinedAt: !2532, atomGroup: 4, atomRank: 1)
!2541 = !DILocation(line: 305, column: 23, scope: !2542, inlinedAt: !2532)
!2542 = distinct !DILexicalBlock(scope: !2264, file: !238, line: 304, column: 68)
!2543 = !DILocation(line: 305, column: 13, scope: !2542, inlinedAt: !2532)
!2544 = !DILocation(line: 306, column: 9, scope: !2542, inlinedAt: !2532)
!2545 = !DILocation(line: 307, column: 26, scope: !2265, inlinedAt: !2532, atomGroup: 6, atomRank: 1)
!2546 = !DILocation(line: 303, column: 38, scope: !2260, inlinedAt: !2532, atomGroup: 7, atomRank: 2)
!2547 = !DILocation(line: 303, column: 19, scope: !2260, inlinedAt: !2532, atomGroup: 2, atomRank: 1)
!2548 = !DILocation(line: 303, column: 5, scope: !2254, inlinedAt: !2532, atomGroup: 3, atomRank: 1)
!2549 = distinct !{!2549, !2550, !2551}
!2550 = !DILocation(line: 303, column: 5, scope: !2254, inlinedAt: !2532)
!2551 = !DILocation(line: 308, column: 5, scope: !2254, inlinedAt: !2532)
!2552 = !DILocation(line: 309, column: 20, scope: !2254, inlinedAt: !2532, atomGroup: 9, atomRank: 1)
!2553 = !DILocation(line: 310, column: 5, scope: !2254, inlinedAt: !2532)
!2554 = !DILocation(line: 680, column: 15, scope: !2523)
!2555 = !DILocation(line: 680, column: 5, scope: !2523)
!2556 = !DILocation(line: 681, column: 17, scope: !2523, atomGroup: 1, atomRank: 1)
!2557 = !DILocation(line: 682, column: 1, scope: !2523, atomGroup: 2, atomRank: 1)
!2558 = !DILocation(line: 1178, column: 5, scope: !2525)
!2559 = !DILocation(line: 1179, column: 5, scope: !2525)
!2560 = !DILocation(line: 1180, column: 5, scope: !2525)
!2561 = !DILocation(line: 1181, column: 1, scope: !2525, atomGroup: 1, atomRank: 1)
!2562 = distinct !DISubprogram(name: "BtlRes_Term", scope: !238, file: !238, line: 1406, type: !399, scopeLine: 1406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2563, keyInstructions: true)
!2563 = !{!2564, !2565, !2566}
!2564 = !DILocalVariable(name: "res", scope: !2562, file: !238, line: 1407, type: !1689)
!2565 = !DILocalVariable(name: "slot", scope: !2562, file: !238, line: 1408, type: !319)
!2566 = !DILocalVariable(name: "i", scope: !2562, file: !238, line: 1409, type: !19)
!2567 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !2568)
!2568 = distinct !DILocation(line: 1407, column: 39, scope: !2562)
!2569 = !DILocation(line: 0, scope: !2562)
!2570 = !DILocation(line: 1416, column: 9, scope: !2571)
!2571 = distinct !DILexicalBlock(scope: !2562, file: !238, line: 1412, column: 5)
!2572 = !DILocation(line: 1418, column: 13, scope: !2573)
!2573 = distinct !DILexicalBlock(scope: !2574, file: !238, line: 1417, column: 38)
!2574 = distinct !DILexicalBlock(scope: !2571, file: !238, line: 1417, column: 9)
!2575 = !DILocation(line: 1423, column: 35, scope: !2576)
!2576 = distinct !DILexicalBlock(scope: !2577, file: !238, line: 1422, column: 30)
!2577 = distinct !DILexicalBlock(scope: !2562, file: !238, line: 1422, column: 5)
!2578 = !DILocation(line: 1423, column: 9, scope: !2576)
!2579 = !DILocation(line: 1427, column: 13, scope: !2580)
!2580 = distinct !DILexicalBlock(scope: !2581, file: !238, line: 1427, column: 13)
!2581 = distinct !DILexicalBlock(scope: !2582, file: !238, line: 1426, column: 29)
!2582 = distinct !DILexicalBlock(scope: !2562, file: !238, line: 1426, column: 5)
!2583 = !DILocation(line: 1427, column: 27, scope: !2580)
!2584 = !DILocation(line: 1427, column: 31, scope: !2580, atomGroup: 16, atomRank: 2)
!2585 = !DILocation(line: 1427, column: 31, scope: !2580, atomGroup: 16, atomRank: 1)
!2586 = !DILocation(line: 1428, column: 23, scope: !2587)
!2587 = distinct !DILexicalBlock(scope: !2580, file: !238, line: 1427, column: 37)
!2588 = !DILocation(line: 1428, column: 13, scope: !2587)
!2589 = !DILocation(line: 1429, column: 9, scope: !2587)
!2590 = !DILocation(line: 1430, column: 13, scope: !2591)
!2591 = distinct !DILexicalBlock(scope: !2581, file: !238, line: 1430, column: 13)
!2592 = !DILocation(line: 1430, column: 27, scope: !2591)
!2593 = !DILocation(line: 1430, column: 31, scope: !2591, atomGroup: 17, atomRank: 2)
!2594 = !DILocation(line: 1430, column: 31, scope: !2591, atomGroup: 17, atomRank: 1)
!2595 = !DILocation(line: 1431, column: 23, scope: !2596)
!2596 = distinct !DILexicalBlock(scope: !2591, file: !238, line: 1430, column: 37)
!2597 = !DILocation(line: 1431, column: 13, scope: !2596)
!2598 = !DILocation(line: 1432, column: 9, scope: !2596)
!2599 = !DILocation(line: 1427, column: 31, scope: !2580, atomGroup: 997, atomRank: 2)
!2600 = !DILocation(line: 1427, column: 31, scope: !2580, atomGroup: 997, atomRank: 1)
!2601 = !DILocation(line: 1430, column: 31, scope: !2591, atomGroup: 998, atomRank: 2)
!2602 = !DILocation(line: 1430, column: 31, scope: !2591, atomGroup: 998, atomRank: 1)
!2603 = !DILocation(line: 1436, column: 27, scope: !2604)
!2604 = distinct !DILexicalBlock(scope: !2605, file: !238, line: 1436, column: 13)
!2605 = distinct !DILexicalBlock(scope: !2606, file: !238, line: 1435, column: 29)
!2606 = distinct !DILexicalBlock(scope: !2562, file: !238, line: 1435, column: 5)
!2607 = !DILocation(line: 1436, column: 32, scope: !2604, atomGroup: 24, atomRank: 2)
!2608 = !DILocation(line: 1436, column: 32, scope: !2604, atomGroup: 24, atomRank: 1)
!2609 = !DILocation(line: 1437, column: 23, scope: !2610)
!2610 = distinct !DILexicalBlock(scope: !2604, file: !238, line: 1436, column: 38)
!2611 = !DILocation(line: 1437, column: 13, scope: !2610)
!2612 = !DILocation(line: 1438, column: 9, scope: !2610)
!2613 = !DILocation(line: 1436, column: 32, scope: !2604, atomGroup: 1003, atomRank: 2)
!2614 = !DILocation(line: 1436, column: 32, scope: !2604, atomGroup: 1003, atomRank: 1)
!2615 = !DILocation(line: 1436, column: 32, scope: !2604, atomGroup: 1007, atomRank: 2)
!2616 = !DILocation(line: 1436, column: 32, scope: !2604, atomGroup: 1007, atomRank: 1)
!2617 = !DILocation(line: 1440, column: 1, scope: !2562, atomGroup: 27, atomRank: 1)
!2618 = !DISubprogram(name: "ObjShadow_TermPool", scope: !238, file: !238, line: 63, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2619 = !DISubprogram(name: "Heap_Free", scope: !918, file: !918, line: 24, type: !1572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2620 = distinct !DIAssignID()
!2621 = !DILocation(line: 0, scope: !237)
!2622 = distinct !DIAssignID()
!2623 = distinct !DIAssignID()
!2624 = distinct !DIAssignID()
!2625 = distinct !DIAssignID()
!2626 = distinct !DIAssignID()
!2627 = !DILocation(line: 686, column: 5, scope: !237)
!2628 = !DILocation(line: 687, column: 5, scope: !237)
!2629 = !DILocation(line: 688, column: 5, scope: !237)
!2630 = !DILocation(line: 690, column: 5, scope: !237)
!2631 = !DILocation(line: 692, column: 5, scope: !237)
!2632 = !DILocation(line: 693, column: 5, scope: !237)
!2633 = !DILocation(line: 694, column: 51, scope: !237)
!2634 = !DILocation(line: 694, column: 51, scope: !237, atomGroup: 1, atomRank: 2)
!2635 = !DILocation(line: 697, column: 30, scope: !237)
!2636 = !DILocation(line: 697, column: 5, scope: !237)
!2637 = !DILocation(line: 698, column: 5, scope: !237)
!2638 = !DILocation(line: 699, column: 20, scope: !281)
!2639 = !DILocation(line: 699, column: 28, scope: !281, atomGroup: 2, atomRank: 2)
!2640 = !DILocation(line: 699, column: 28, scope: !281, atomGroup: 2, atomRank: 1)
!2641 = !DILocation(line: 700, column: 47, scope: !280)
!2642 = !DILocation(line: 700, column: 40, scope: !280)
!2643 = !DILocation(line: 700, column: 20, scope: !280, atomGroup: 3, atomRank: 3)
!2644 = !DILocation(line: 700, column: 20, scope: !280, atomGroup: 3, atomRank: 2)
!2645 = !DILocation(line: 701, column: 17, scope: !279, atomGroup: 4, atomRank: 2)
!2646 = !DILocation(line: 701, column: 22, scope: !279, atomGroup: 4, atomRank: 1)
!2647 = !DILocation(line: 701, column: 55, scope: !279)
!2648 = !DILocation(line: 701, column: 25, scope: !279)
!2649 = !DILocation(line: 701, column: 62, scope: !279, atomGroup: 5, atomRank: 2)
!2650 = !DILocation(line: 0, scope: !279)
!2651 = !DILocation(line: 701, column: 22, scope: !279, atomGroup: 5, atomRank: 1)
!2652 = !DILocation(line: 702, column: 30, scope: !278, atomGroup: 6, atomRank: 1)
!2653 = !DILocation(line: 707, column: 23, scope: !2654)
!2654 = distinct !DILexicalBlock(scope: !277, file: !238, line: 707, column: 23)
!2655 = !DILocation(line: 707, column: 28, scope: !2654, atomGroup: 7, atomRank: 2)
!2656 = !DILocation(line: 707, column: 28, scope: !2654, atomGroup: 7, atomRank: 1)
!2657 = !DILocation(line: 707, column: 40, scope: !2654)
!2658 = !DILocation(line: 707, column: 70, scope: !2654, atomGroup: 8, atomRank: 3)
!2659 = !DILocation(line: 707, column: 70, scope: !2654, atomGroup: 8, atomRank: 2)
!2660 = !DILocation(line: 707, column: 38, scope: !2654, atomGroup: 8, atomRank: 1)
!2661 = !DILocation(line: 707, column: 33, scope: !2654)
!2662 = !DILocation(line: 708, column: 23, scope: !2663)
!2663 = distinct !DILexicalBlock(scope: !277, file: !238, line: 708, column: 23)
!2664 = !DILocation(line: 708, column: 23, scope: !2663, atomGroup: 9, atomRank: 2)
!2665 = !DILocation(line: 708, column: 23, scope: !2663, atomGroup: 9, atomRank: 1)
!2666 = !DILocation(line: 0, scope: !277)
!2667 = !DILocation(line: 708, column: 44, scope: !2668, atomGroup: 1011, atomRank: 2)
!2668 = distinct !DILexicalBlock(scope: !2669, file: !238, line: 708, column: 30)
!2669 = distinct !DILexicalBlock(scope: !2663, file: !238, line: 708, column: 29)
!2670 = !DILocation(line: 708, column: 52, scope: !2668, atomGroup: 1011, atomRank: 1)
!2671 = !DILocation(line: 708, column: 44, scope: !2668, atomGroup: 11, atomRank: 2)
!2672 = !DILocation(line: 708, column: 30, scope: !2669)
!2673 = !DILocation(line: 708, column: 55, scope: !2668)
!2674 = !DILocation(line: 708, column: 63, scope: !2668)
!2675 = !DILocation(line: 708, column: 30, scope: !2669, atomGroup: 12, atomRank: 1)
!2676 = !DILocation(line: 708, column: 96, scope: !2668, atomGroup: 13, atomRank: 2)
!2677 = !DILocation(line: 708, column: 52, scope: !2668, atomGroup: 11, atomRank: 1)
!2678 = distinct !{!2678, !2672, !2679}
!2679 = !DILocation(line: 708, column: 99, scope: !2669)
!2680 = !DILocation(line: 709, column: 26, scope: !2681, atomGroup: 15, atomRank: 2)
!2681 = distinct !DILexicalBlock(scope: !2669, file: !238, line: 709, column: 24)
!2682 = !DILocation(line: 708, scope: !2669, atomGroup: 10, atomRank: 1)
!2683 = !DILocation(line: 709, column: 35, scope: !2681, atomGroup: 15, atomRank: 1)
!2684 = !DILocation(line: 709, column: 51, scope: !2685)
!2685 = distinct !DILexicalBlock(scope: !2681, file: !238, line: 709, column: 50)
!2686 = !DILocation(line: 709, column: 63, scope: !2685, atomGroup: 17, atomRank: 1)
!2687 = !DILocation(line: 709, column: 85, scope: !2685, atomGroup: 19, atomRank: 2)
!2688 = !DILocation(line: 709, column: 85, scope: !2685, atomGroup: 19, atomRank: 1)
!2689 = !DILocation(line: 709, column: 69, scope: !2685)
!2690 = !DILocation(line: 709, column: 89, scope: !2685, atomGroup: 18, atomRank: 1)
!2691 = !DILocation(line: 709, column: 93, scope: !2685)
!2692 = !DILocation(line: 710, column: 26, scope: !2693, atomGroup: 20, atomRank: 2)
!2693 = distinct !DILexicalBlock(scope: !2669, file: !238, line: 710, column: 24)
!2694 = !DILocation(line: 710, column: 31, scope: !2693, atomGroup: 20, atomRank: 1)
!2695 = !DILocation(line: 710, column: 36, scope: !2693)
!2696 = !DILocation(line: 710, column: 34, scope: !2693)
!2697 = !DILocation(line: 710, column: 34, scope: !2693, atomGroup: 21, atomRank: 2)
!2698 = !DILocation(line: 710, column: 34, scope: !2693, atomGroup: 21, atomRank: 1)
!2699 = !DILocation(line: 710, column: 59, scope: !2693, atomGroup: 22, atomRank: 1)
!2700 = !DILocation(line: 710, column: 129, scope: !2701)
!2701 = distinct !DILexicalBlock(scope: !2693, file: !238, line: 710, column: 91)
!2702 = !DILocation(line: 710, column: 144, scope: !2701)
!2703 = !DILocation(line: 710, column: 137, scope: !2701)
!2704 = !DILocation(line: 710, column: 149, scope: !2701)
!2705 = !DILocation(line: 710, column: 135, scope: !2701)
!2706 = !DILocation(line: 710, column: 162, scope: !2701)
!2707 = !DILocation(line: 710, column: 180, scope: !2701)
!2708 = !DILocation(line: 710, column: 156, scope: !2701)
!2709 = !DILocation(line: 710, column: 204, scope: !2701)
!2710 = !DILocation(line: 710, column: 222, scope: !2701)
!2711 = !DILocation(line: 710, column: 198, scope: !2701)
!2712 = !DILocation(line: 710, column: 92, scope: !2701)
!2713 = !DILocation(line: 711, column: 56, scope: !2701)
!2714 = !DILocation(line: 711, column: 69, scope: !2701)
!2715 = !DILocation(line: 711, column: 87, scope: !2701)
!2716 = !DILocation(line: 711, column: 63, scope: !2701)
!2717 = !DILocation(line: 711, column: 21, scope: !2701)
!2718 = !DILocation(line: 711, column: 108, scope: !2701)
!2719 = !DILocation(line: 714, column: 40, scope: !278)
!2720 = !DILocation(line: 714, column: 32, scope: !278)
!2721 = !DILocation(line: 714, column: 56, scope: !278)
!2722 = !DILocation(line: 714, column: 48, scope: !278)
!2723 = !DILocation(line: 714, column: 17, scope: !278)
!2724 = !DILocation(line: 715, column: 45, scope: !278)
!2725 = !DILocation(line: 715, column: 38, scope: !278)
!2726 = !DILocation(line: 715, column: 17, scope: !278)
!2727 = !DILocation(line: 716, column: 17, scope: !278)
!2728 = !DILocation(line: 717, column: 17, scope: !278)
!2729 = !DILocation(line: 718, column: 39, scope: !278)
!2730 = !DILocation(line: 718, column: 46, scope: !278)
!2731 = !DILocation(line: 718, column: 63, scope: !278)
!2732 = !DILocation(line: 718, column: 80, scope: !278)
!2733 = !DILocation(line: 718, column: 17, scope: !278)
!2734 = !DILocation(line: 719, column: 42, scope: !278)
!2735 = !DILocation(line: 719, column: 49, scope: !278)
!2736 = !DILocation(line: 719, column: 56, scope: !278)
!2737 = !DILocation(line: 719, column: 17, scope: !278)
!2738 = !DILocation(line: 720, column: 43, scope: !278)
!2739 = !DILocation(line: 720, column: 38, scope: !278)
!2740 = !DILocation(line: 720, column: 50, scope: !278)
!2741 = !DILocation(line: 720, column: 57, scope: !278)
!2742 = !DILocation(line: 720, column: 17, scope: !278)
!2743 = !DILocation(line: 721, column: 42, scope: !278)
!2744 = !DILocation(line: 721, column: 50, scope: !278)
!2745 = !DILocation(line: 721, column: 45, scope: !278)
!2746 = !DILocation(line: 721, column: 57, scope: !278)
!2747 = !DILocation(line: 721, column: 17, scope: !278)
!2748 = !DILocation(line: 722, column: 43, scope: !278)
!2749 = !DILocation(line: 722, column: 38, scope: !278)
!2750 = !DILocation(line: 722, column: 51, scope: !278)
!2751 = !DILocation(line: 722, column: 46, scope: !278)
!2752 = !DILocation(line: 722, column: 58, scope: !278)
!2753 = !DILocation(line: 722, column: 17, scope: !278)
!2754 = !DILocation(line: 723, column: 42, scope: !278)
!2755 = !DILocation(line: 723, column: 49, scope: !278)
!2756 = !DILocation(line: 723, column: 57, scope: !278)
!2757 = !DILocation(line: 723, column: 52, scope: !278)
!2758 = !DILocation(line: 723, column: 17, scope: !278)
!2759 = !DILocation(line: 724, column: 43, scope: !278)
!2760 = !DILocation(line: 724, column: 38, scope: !278)
!2761 = !DILocation(line: 724, column: 50, scope: !278)
!2762 = !DILocation(line: 724, column: 58, scope: !278)
!2763 = !DILocation(line: 724, column: 53, scope: !278)
!2764 = !DILocation(line: 724, column: 17, scope: !278)
!2765 = !DILocation(line: 725, column: 42, scope: !278)
!2766 = !DILocation(line: 725, column: 50, scope: !278)
!2767 = !DILocation(line: 725, column: 45, scope: !278)
!2768 = !DILocation(line: 725, column: 58, scope: !278)
!2769 = !DILocation(line: 725, column: 53, scope: !278)
!2770 = !DILocation(line: 725, column: 17, scope: !278)
!2771 = !DILocation(line: 726, column: 43, scope: !278)
!2772 = !DILocation(line: 726, column: 38, scope: !278)
!2773 = !DILocation(line: 726, column: 51, scope: !278)
!2774 = !DILocation(line: 726, column: 46, scope: !278)
!2775 = !DILocation(line: 726, column: 59, scope: !278)
!2776 = !DILocation(line: 726, column: 54, scope: !278)
!2777 = !DILocation(line: 726, column: 17, scope: !278)
!2778 = !DILocation(line: 727, column: 17, scope: !278)
!2779 = !DILocation(line: 728, column: 17, scope: !278)
!2780 = !DILocation(line: 729, column: 17, scope: !278)
!2781 = !DILocation(line: 730, column: 17, scope: !278)
!2782 = !DILocation(line: 731, column: 17, scope: !278)
!2783 = !DILocation(line: 732, column: 17, scope: !278)
!2784 = !DILocation(line: 733, column: 17, scope: !278)
!2785 = !DILocation(line: 734, column: 17, scope: !278)
!2786 = !DILocation(line: 735, column: 17, scope: !278)
!2787 = !DILocation(line: 736, column: 17, scope: !278)
!2788 = !DILocation(line: 737, column: 17, scope: !278)
!2789 = !DILocation(line: 738, column: 17, scope: !278)
!2790 = !DILocation(line: 739, column: 17, scope: !278)
!2791 = !DILocation(line: 740, column: 17, scope: !278)
!2792 = !DILocation(line: 741, column: 17, scope: !278)
!2793 = !DILocation(line: 742, column: 17, scope: !278)
!2794 = !DILocation(line: 743, column: 13, scope: !278)
!2795 = !DILocation(line: 744, column: 38, scope: !2796, atomGroup: 25, atomRank: 1)
!2796 = distinct !DILexicalBlock(scope: !2797, file: !238, line: 744, column: 20)
!2797 = distinct !DILexicalBlock(scope: !279, file: !238, line: 743, column: 20)
!2798 = !DILocation(line: 744, column: 25, scope: !2796)
!2799 = !DILocation(line: 747, column: 20, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !282, file: !238, line: 747, column: 13)
!2801 = !DILocation(line: 747, column: 25, scope: !2800, atomGroup: 26, atomRank: 2)
!2802 = !DILocation(line: 747, column: 25, scope: !2800, atomGroup: 26, atomRank: 1)
!2803 = !DILocation(line: 752, column: 1, scope: !237)
!2804 = !DILocation(line: 752, column: 1, scope: !237, atomGroup: 29, atomRank: 1)
!2805 = !DILocation(line: 750, column: 86, scope: !282)
!2806 = !DILocation(line: 750, column: 77, scope: !282, atomGroup: 28, atomRank: 2)
!2807 = distinct !{!2807, !2637, !2808}
!2808 = !DILocation(line: 751, column: 5, scope: !237)
!2809 = !DISubprogram(name: "StgAabb_SetEmpty", scope: !238, file: !238, line: 71, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2810 = !DISubroutineType(types: !2811)
!2811 = !{null, !2812}
!2812 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 64)
!2813 = !DISubprogram(name: "BtlObj_GetNode", scope: !238, file: !238, line: 91, type: !2814, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2814 = !DISubroutineType(types: !2815)
!2815 = !{!2816, !241, !19}
!2816 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !268, size: 64)
!2817 = !DISubprogram(name: "BtlObj_IsNodeShown", scope: !238, file: !238, line: 92, type: !2818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2818 = !DISubroutineType(types: !2819)
!2819 = !{!19, !241, !19}
!2820 = !DISubprogram(name: "getenv", scope: !238, file: !238, line: 705, type: !2821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2821 = !DISubroutineType(types: !2822)
!2822 = !{!2823, !2824}
!2823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !296, size: 64)
!2824 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2825, size: 64)
!2825 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !296)
!2826 = !DISubprogram(name: "Port_Dbg3", scope: !238, file: !238, line: 705, type: !2827, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2827 = !DISubroutineType(types: !2828)
!2828 = !{null, !2824, !21, !21, !21, !21}
!2829 = !DISubprogram(name: "Vec3_Sub", scope: !238, file: !238, line: 48, type: !800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2830 = !DISubprogram(name: "Mtx_MulVec4", scope: !238, file: !238, line: 51, type: !2831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2831 = !DISubroutineType(types: !2832)
!2832 = !{null, !714, !2833, !714}
!2833 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !249, size: 64)
!2834 = !DISubprogram(name: "Mtx_Copy", scope: !238, file: !238, line: 66, type: !2835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2835 = !DISubroutineType(types: !2836)
!2836 = !{null, !2833, !2833}
!2837 = !DISubprogram(name: "ColBox_AddPoint", scope: !238, file: !238, line: 73, type: !2838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2838 = !DISubroutineType(types: !2839)
!2839 = !{null, !2812, !714}
!2840 = distinct !DISubprogram(name: "BtlObj_CalcViewDist", scope: !238, file: !238, line: 755, type: !2841, scopeLine: 755, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2844, keyInstructions: true)
!2841 = !DISubroutineType(types: !2842)
!2842 = !{null, !242, !2843}
!2843 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 64)
!2844 = !{!2845, !2846, !2847, !2848, !2849, !2851, !2852}
!2845 = !DILocalVariable(name: "state", arg: 1, scope: !2840, file: !238, line: 755, type: !242)
!2846 = !DILocalVariable(name: "view", arg: 2, scope: !2840, file: !238, line: 755, type: !2843)
!2847 = !DILocalVariable(name: "center", scope: !2840, file: !238, line: 756, type: !79)
!2848 = !DILocalVariable(name: "ext", scope: !2840, file: !238, line: 757, type: !79)
!2849 = !DILocalVariable(name: "corner", scope: !2840, file: !238, line: 758, type: !2850)
!2850 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 512, elements: !1105)
!2851 = !DILocalVariable(name: "i", scope: !2840, file: !238, line: 759, type: !19)
!2852 = !DILocalVariable(name: "dist", scope: !2840, file: !238, line: 760, type: !56)
!2853 = distinct !DIAssignID()
!2854 = !DILocation(line: 0, scope: !2840)
!2855 = distinct !DIAssignID()
!2856 = distinct !DIAssignID()
!2857 = !DILocation(line: 756, column: 5, scope: !2840)
!2858 = !DILocation(line: 757, column: 5, scope: !2840)
!2859 = !DILocation(line: 758, column: 5, scope: !2840)
!2860 = !DILocation(line: 762, column: 18, scope: !2840, atomGroup: 1, atomRank: 2)
!2861 = !DILocation(line: 762, column: 11, scope: !2840)
!2862 = !DILocation(line: 762, column: 16, scope: !2840, atomGroup: 1, atomRank: 1)
!2863 = !DILocation(line: 763, column: 30, scope: !2840)
!2864 = !DILocation(line: 763, column: 5, scope: !2840)
!2865 = !DILocation(line: 764, column: 5, scope: !2840)
!2866 = !DILocation(line: 765, column: 30, scope: !2840)
!2867 = !DILocation(line: 765, column: 41, scope: !2840)
!2868 = !DILocation(line: 765, column: 32, scope: !2840)
!2869 = !DILocation(line: 765, column: 56, scope: !2840)
!2870 = !DILocation(line: 765, column: 67, scope: !2840)
!2871 = !DILocation(line: 765, column: 58, scope: !2840)
!2872 = !DILocation(line: 765, column: 5, scope: !2840)
!2873 = !DILocation(line: 766, column: 15, scope: !2840)
!2874 = !DILocation(line: 766, column: 30, scope: !2840)
!2875 = !DILocation(line: 766, column: 41, scope: !2840)
!2876 = !DILocation(line: 766, column: 32, scope: !2840)
!2877 = !DILocation(line: 766, column: 59, scope: !2840)
!2878 = !DILocation(line: 766, column: 67, scope: !2840)
!2879 = !DILocation(line: 766, column: 61, scope: !2840)
!2880 = !DILocation(line: 766, column: 5, scope: !2840)
!2881 = !DILocation(line: 767, column: 15, scope: !2840)
!2882 = !DILocation(line: 767, column: 33, scope: !2840)
!2883 = !DILocation(line: 767, column: 41, scope: !2840)
!2884 = !DILocation(line: 767, column: 35, scope: !2840)
!2885 = !DILocation(line: 767, column: 56, scope: !2840)
!2886 = !DILocation(line: 767, column: 67, scope: !2840)
!2887 = !DILocation(line: 767, column: 58, scope: !2840)
!2888 = !DILocation(line: 767, column: 5, scope: !2840)
!2889 = !DILocation(line: 768, column: 15, scope: !2840)
!2890 = !DILocation(line: 768, column: 33, scope: !2840)
!2891 = !DILocation(line: 768, column: 41, scope: !2840)
!2892 = !DILocation(line: 768, column: 35, scope: !2840)
!2893 = !DILocation(line: 768, column: 59, scope: !2840)
!2894 = !DILocation(line: 768, column: 67, scope: !2840)
!2895 = !DILocation(line: 768, column: 61, scope: !2840)
!2896 = !DILocation(line: 768, column: 5, scope: !2840)
!2897 = !DILocation(line: 771, column: 16, scope: !2898, atomGroup: 5, atomRank: 2)
!2898 = distinct !DILexicalBlock(scope: !2899, file: !238, line: 770, column: 29)
!2899 = distinct !DILexicalBlock(scope: !2840, file: !238, line: 770, column: 5)
!2900 = !DILocation(line: 772, column: 26, scope: !2901)
!2901 = distinct !DILexicalBlock(scope: !2898, file: !238, line: 772, column: 13)
!2902 = !DILocation(line: 772, column: 18, scope: !2901, atomGroup: 6, atomRank: 2)
!2903 = !DILocation(line: 772, column: 18, scope: !2901, atomGroup: 6, atomRank: 1)
!2904 = !DILocation(line: 773, column: 24, scope: !2905, atomGroup: 7, atomRank: 1)
!2905 = distinct !DILexicalBlock(scope: !2901, file: !238, line: 772, column: 32)
!2906 = !DILocation(line: 774, column: 9, scope: !2905)
!2907 = !DILocation(line: 771, column: 16, scope: !2898, atomGroup: 1014, atomRank: 2)
!2908 = !DILocation(line: 772, column: 18, scope: !2901, atomGroup: 1015, atomRank: 2)
!2909 = !DILocation(line: 772, column: 18, scope: !2901, atomGroup: 1015, atomRank: 1)
!2910 = !DILocation(line: 773, column: 24, scope: !2905, atomGroup: 1016, atomRank: 1)
!2911 = !DILocation(line: 771, column: 16, scope: !2898, atomGroup: 1020, atomRank: 2)
!2912 = !DILocation(line: 772, column: 18, scope: !2901, atomGroup: 1021, atomRank: 2)
!2913 = !DILocation(line: 772, column: 18, scope: !2901, atomGroup: 1021, atomRank: 1)
!2914 = !DILocation(line: 773, column: 24, scope: !2905, atomGroup: 1022, atomRank: 1)
!2915 = !DILocation(line: 771, column: 16, scope: !2898, atomGroup: 1026, atomRank: 2)
!2916 = !DILocation(line: 772, column: 18, scope: !2901, atomGroup: 1027, atomRank: 2)
!2917 = !DILocation(line: 772, column: 18, scope: !2901, atomGroup: 1027, atomRank: 1)
!2918 = !DILocation(line: 773, column: 24, scope: !2905, atomGroup: 1028, atomRank: 1)
!2919 = !DILocation(line: 776, column: 15, scope: !2920)
!2920 = distinct !DILexicalBlock(scope: !2840, file: !238, line: 776, column: 9)
!2921 = !DILocation(line: 776, column: 20, scope: !2920, atomGroup: 10, atomRank: 2)
!2922 = !DILocation(line: 776, column: 20, scope: !2920, atomGroup: 10, atomRank: 1)
!2923 = !DILocation(line: 777, column: 22, scope: !2924, atomGroup: 11, atomRank: 2)
!2924 = distinct !DILexicalBlock(scope: !2920, file: !238, line: 776, column: 30)
!2925 = !DILocation(line: 777, column: 20, scope: !2924, atomGroup: 11, atomRank: 1)
!2926 = !DILocation(line: 778, column: 5, scope: !2924)
!2927 = !DILocation(line: 779, column: 1, scope: !2840)
!2928 = !DILocation(line: 779, column: 1, scope: !2840, atomGroup: 12, atomRank: 1)
!2929 = !DISubprogram(name: "ColBox_GetCenter", scope: !238, file: !238, line: 74, type: !2838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2930 = !DISubprogram(name: "ColBox_GetHalf", scope: !238, file: !238, line: 75, type: !2838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2931 = !DISubprogram(name: "View_GetDistXZ", scope: !2932, file: !2932, line: 133, type: !2933, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2932 = !DIFile(filename: "include/battle/btl_cam.h", directory: "/src")
!2933 = !DISubroutineType(types: !2934)
!2934 = !{!56, !714}
!2935 = !DISubprogram(name: "Port_sqrtf", scope: !238, file: !238, line: 42, type: !2936, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2936 = !DISubroutineType(types: !2937)
!2937 = !{!57, !56}
!2938 = distinct !DISubprogram(name: "BtlObjView_SetFade", scope: !238, file: !238, line: 782, type: !2939, scopeLine: 782, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2941, keyInstructions: true)
!2939 = !DISubroutineType(types: !2940)
!2940 = !{null, !2843, !56, !56}
!2941 = !{!2942, !2943, !2944}
!2942 = !DILocalVariable(name: "view", arg: 1, scope: !2938, file: !238, line: 782, type: !2843)
!2943 = !DILocalVariable(name: "nearDist", arg: 2, scope: !2938, file: !238, line: 782, type: !56)
!2944 = !DILocalVariable(name: "farDist", arg: 3, scope: !2938, file: !238, line: 782, type: !56)
!2945 = !DILocation(line: 0, scope: !2938)
!2946 = !DILocation(line: 783, column: 25, scope: !2947)
!2947 = distinct !DILexicalBlock(scope: !2938, file: !238, line: 783, column: 9)
!2948 = !DILocation(line: 783, column: 17, scope: !2947, atomGroup: 1, atomRank: 2)
!2949 = !DILocation(line: 783, column: 17, scope: !2947, atomGroup: 1, atomRank: 1)
!2950 = !DILocation(line: 784, column: 15, scope: !2951)
!2951 = distinct !DILexicalBlock(scope: !2947, file: !238, line: 783, column: 31)
!2952 = !DILocation(line: 784, column: 20, scope: !2951, atomGroup: 2, atomRank: 1)
!2953 = !DILocation(line: 785, column: 21, scope: !2951)
!2954 = !DILocation(line: 785, column: 21, scope: !2951, atomGroup: 3, atomRank: 2)
!2955 = !DILocation(line: 786, column: 5, scope: !2951)
!2956 = !DILocation(line: 786, column: 25, scope: !2957, atomGroup: 4, atomRank: 2)
!2957 = distinct !DILexicalBlock(scope: !2947, file: !238, line: 786, column: 16)
!2958 = !DILocation(line: 786, column: 25, scope: !2957, atomGroup: 4, atomRank: 1)
!2959 = !DILocation(line: 787, column: 50, scope: !2960)
!2960 = distinct !DILexicalBlock(scope: !2957, file: !238, line: 786, column: 39)
!2961 = !DILocation(line: 787, column: 73, scope: !2960)
!2962 = !DILocation(line: 787, column: 62, scope: !2960)
!2963 = !DILocation(line: 787, column: 85, scope: !2960)
!2964 = !DILocation(line: 787, column: 36, scope: !2960, atomGroup: 5, atomRank: 2)
!2965 = !DILocation(line: 787, column: 15, scope: !2960)
!2966 = !DILocation(line: 787, column: 20, scope: !2960, atomGroup: 5, atomRank: 1)
!2967 = !DILocation(line: 788, column: 13, scope: !2968)
!2968 = distinct !DILexicalBlock(scope: !2960, file: !238, line: 788, column: 13)
!2969 = !DILocation(line: 788, column: 29, scope: !2968, atomGroup: 6, atomRank: 2)
!2970 = !DILocation(line: 0, scope: !2968)
!2971 = !DILocation(line: 788, column: 29, scope: !2968, atomGroup: 6, atomRank: 1)
!2972 = !DILocation(line: 789, column: 25, scope: !2973, atomGroup: 7, atomRank: 2)
!2973 = distinct !DILexicalBlock(scope: !2968, file: !238, line: 788, column: 35)
!2974 = !DILocation(line: 790, column: 9, scope: !2973)
!2975 = !DILocation(line: 791, column: 25, scope: !2976, atomGroup: 8, atomRank: 2)
!2976 = distinct !DILexicalBlock(scope: !2968, file: !238, line: 790, column: 16)
!2977 = !DILocation(line: 794, column: 15, scope: !2978)
!2978 = distinct !DILexicalBlock(scope: !2957, file: !238, line: 793, column: 12)
!2979 = !DILocation(line: 794, column: 20, scope: !2978, atomGroup: 9, atomRank: 1)
!2980 = !DILocation(line: 795, column: 21, scope: !2978)
!2981 = !DILocation(line: 795, column: 21, scope: !2978, atomGroup: 10, atomRank: 2)
!2982 = !DILocation(line: 0, scope: !2947)
!2983 = !DILocation(line: 797, column: 1, scope: !2938, atomGroup: 11, atomRank: 1)
!2984 = distinct !DISubprogram(name: "BtlObj_UpdateAlpha", scope: !238, file: !238, line: 800, type: !1566, scopeLine: 800, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2985, keyInstructions: true)
!2985 = !{!2986, !2987, !2989, !2991, !2992}
!2986 = !DILocalVariable(name: "obj", arg: 1, scope: !2984, file: !238, line: 800, type: !241)
!2987 = !DILocalVariable(name: "state", scope: !2984, file: !238, line: 801, type: !2988)
!2988 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 32)
!2989 = !DILocalVariable(name: "mdl", scope: !2984, file: !238, line: 802, type: !2990)
!2990 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!2991 = !DILocalVariable(name: "i", scope: !2984, file: !238, line: 803, type: !19)
!2992 = !DILocalVariable(name: "alpha", scope: !2984, file: !238, line: 804, type: !19)
!2993 = !DILocation(line: 0, scope: !2984)
!2994 = !DILocation(line: 801, column: 48, scope: !2984, atomGroup: 1, atomRank: 3)
!2995 = !DILocation(line: 801, column: 42, scope: !2984, atomGroup: 1, atomRank: 2)
!2996 = !DILocation(line: 802, column: 44, scope: !2984, atomGroup: 2, atomRank: 3)
!2997 = !DILocation(line: 802, column: 38, scope: !2984, atomGroup: 2, atomRank: 2)
!2998 = !DILocation(line: 807, column: 24, scope: !2999)
!2999 = distinct !DILexicalBlock(scope: !3000, file: !238, line: 806, column: 30)
!3000 = distinct !DILexicalBlock(scope: !2984, file: !238, line: 806, column: 5)
!3001 = !DILocation(line: 807, column: 17, scope: !2999)
!3002 = !DILocation(line: 807, column: 40, scope: !2999)
!3003 = !DILocation(line: 807, column: 47, scope: !2999)
!3004 = !DILocation(line: 807, column: 35, scope: !2999)
!3005 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 6, atomRank: 2)
!3006 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 7, atomRank: 1)
!3007 = distinct !DILexicalBlock(scope: !2999, file: !238, line: 808, column: 13)
!3008 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 9, atomRank: 2)
!3009 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 9, atomRank: 1)
!3010 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1034, atomRank: 2)
!3011 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1035, atomRank: 1)
!3012 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1036, atomRank: 2)
!3013 = !DILocation(line: 811, column: 9, scope: !2999)
!3014 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1036, atomRank: 1)
!3015 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1040, atomRank: 2)
!3016 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1041, atomRank: 1)
!3017 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1042, atomRank: 2)
!3018 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1042, atomRank: 1)
!3019 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1046, atomRank: 2)
!3020 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1047, atomRank: 1)
!3021 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1048, atomRank: 2)
!3022 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1048, atomRank: 1)
!3023 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1052, atomRank: 2)
!3024 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1053, atomRank: 1)
!3025 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1054, atomRank: 2)
!3026 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1054, atomRank: 1)
!3027 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1058, atomRank: 2)
!3028 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1059, atomRank: 1)
!3029 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1060, atomRank: 2)
!3030 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1060, atomRank: 1)
!3031 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1064, atomRank: 2)
!3032 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1065, atomRank: 1)
!3033 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1066, atomRank: 2)
!3034 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1066, atomRank: 1)
!3035 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1070, atomRank: 2)
!3036 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1071, atomRank: 1)
!3037 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1072, atomRank: 2)
!3038 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1072, atomRank: 1)
!3039 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1076, atomRank: 2)
!3040 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1077, atomRank: 1)
!3041 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1078, atomRank: 2)
!3042 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1078, atomRank: 1)
!3043 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1082, atomRank: 2)
!3044 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1083, atomRank: 1)
!3045 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1084, atomRank: 2)
!3046 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1084, atomRank: 1)
!3047 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1088, atomRank: 2)
!3048 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1089, atomRank: 1)
!3049 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1090, atomRank: 2)
!3050 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1090, atomRank: 1)
!3051 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1094, atomRank: 2)
!3052 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1095, atomRank: 1)
!3053 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1096, atomRank: 2)
!3054 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1096, atomRank: 1)
!3055 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1100, atomRank: 2)
!3056 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1101, atomRank: 1)
!3057 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1102, atomRank: 2)
!3058 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1102, atomRank: 1)
!3059 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1106, atomRank: 2)
!3060 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1107, atomRank: 1)
!3061 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1108, atomRank: 2)
!3062 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1108, atomRank: 1)
!3063 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1112, atomRank: 2)
!3064 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1113, atomRank: 1)
!3065 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1114, atomRank: 2)
!3066 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1114, atomRank: 1)
!3067 = !DILocation(line: 807, column: 33, scope: !2999, atomGroup: 1118, atomRank: 2)
!3068 = !DILocation(line: 808, column: 19, scope: !3007, atomGroup: 1119, atomRank: 1)
!3069 = !DILocation(line: 811, column: 27, scope: !2999, atomGroup: 1120, atomRank: 2)
!3070 = !DILocation(line: 811, column: 25, scope: !2999, atomGroup: 1120, atomRank: 1)
!3071 = !DILocation(line: 813, column: 1, scope: !2984, atomGroup: 12, atomRank: 1)
!3072 = distinct !DISubprogram(name: "BtlObj_CalcViewColor", scope: !238, file: !238, line: 816, type: !3073, scopeLine: 816, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3075, keyInstructions: true)
!3073 = !DISubroutineType(types: !3074)
!3074 = !{null, !241, !2843}
!3075 = !{!3076, !3077, !3078, !3079}
!3076 = !DILocalVariable(name: "obj", arg: 1, scope: !3072, file: !238, line: 816, type: !241)
!3077 = !DILocalVariable(name: "view", arg: 2, scope: !3072, file: !238, line: 816, type: !2843)
!3078 = !DILocalVariable(name: "color", scope: !3072, file: !238, line: 817, type: !718)
!3079 = !DILocalVariable(name: "ambient", scope: !3072, file: !238, line: 818, type: !3080)
!3080 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !1105)
!3081 = distinct !DIAssignID()
!3082 = !DILocation(line: 0, scope: !3072)
!3083 = distinct !DIAssignID()
!3084 = !DILocation(line: 817, column: 5, scope: !3072)
!3085 = !DILocation(line: 817, column: 15, scope: !3072, atomGroup: 1, atomRank: 1)
!3086 = distinct !DIAssignID()
!3087 = !DILocation(line: 818, column: 5, scope: !3072)
!3088 = !DILocation(line: 820, column: 5, scope: !3072)
!3089 = !DILocation(line: 821, column: 15, scope: !3090)
!3090 = distinct !DILexicalBlock(scope: !3072, file: !238, line: 821, column: 9)
!3091 = !DILocation(line: 821, column: 21, scope: !3090)
!3092 = !DILocation(line: 821, column: 21, scope: !3090, atomGroup: 2, atomRank: 2)
!3093 = !DILocation(line: 821, column: 21, scope: !3090, atomGroup: 2, atomRank: 1)
!3094 = !DILocation(line: 822, column: 19, scope: !3095, atomGroup: 3, atomRank: 3)
!3095 = distinct !DILexicalBlock(scope: !3090, file: !238, line: 821, column: 32)
!3096 = !DILocation(line: 822, column: 19, scope: !3095, atomGroup: 3, atomRank: 2)
!3097 = !DILocation(line: 822, column: 17, scope: !3095, atomGroup: 3, atomRank: 1)
!3098 = distinct !DIAssignID()
!3099 = !DILocation(line: 823, column: 19, scope: !3095)
!3100 = !DILocation(line: 823, column: 19, scope: !3095, atomGroup: 4, atomRank: 3)
!3101 = !DILocation(line: 823, column: 19, scope: !3095, atomGroup: 4, atomRank: 2)
!3102 = !DILocation(line: 823, column: 15, scope: !3095)
!3103 = !DILocation(line: 823, column: 17, scope: !3095, atomGroup: 4, atomRank: 1)
!3104 = distinct !DIAssignID()
!3105 = !DILocation(line: 824, column: 19, scope: !3095)
!3106 = !DILocation(line: 824, column: 19, scope: !3095, atomGroup: 5, atomRank: 3)
!3107 = !DILocation(line: 824, column: 19, scope: !3095, atomGroup: 5, atomRank: 2)
!3108 = !DILocation(line: 824, column: 15, scope: !3095)
!3109 = !DILocation(line: 824, column: 17, scope: !3095, atomGroup: 5, atomRank: 1)
!3110 = distinct !DIAssignID()
!3111 = !DILocation(line: 825, column: 26, scope: !3095)
!3112 = !DILocation(line: 825, column: 9, scope: !3095)
!3113 = !DILocation(line: 826, column: 5, scope: !3095)
!3114 = !DILocation(line: 826, column: 28, scope: !3115)
!3115 = distinct !DILexicalBlock(scope: !3090, file: !238, line: 826, column: 16)
!3116 = !DILocation(line: 826, column: 28, scope: !3115, atomGroup: 6, atomRank: 2)
!3117 = !DILocation(line: 826, column: 28, scope: !3115, atomGroup: 6, atomRank: 1)
!3118 = !DILocation(line: 827, column: 26, scope: !3119)
!3119 = distinct !DILexicalBlock(scope: !3115, file: !238, line: 826, column: 39)
!3120 = !DILocation(line: 827, column: 9, scope: !3119)
!3121 = !DILocation(line: 828, column: 5, scope: !3119)
!3122 = !DILocation(line: 828, column: 28, scope: !3123)
!3123 = distinct !DILexicalBlock(scope: !3115, file: !238, line: 828, column: 16)
!3124 = !DILocation(line: 828, column: 28, scope: !3123, atomGroup: 7, atomRank: 2)
!3125 = !DILocation(line: 828, column: 28, scope: !3123, atomGroup: 7, atomRank: 1)
!3126 = !DILocation(line: 829, column: 26, scope: !3127)
!3127 = distinct !DILexicalBlock(scope: !3123, file: !238, line: 828, column: 39)
!3128 = !DILocation(line: 829, column: 9, scope: !3127)
!3129 = !DILocation(line: 830, column: 5, scope: !3127)
!3130 = !DILocation(line: 830, column: 28, scope: !3131)
!3131 = distinct !DILexicalBlock(scope: !3123, file: !238, line: 830, column: 16)
!3132 = !DILocation(line: 830, column: 28, scope: !3131, atomGroup: 8, atomRank: 2)
!3133 = !DILocation(line: 0, scope: !3131)
!3134 = !DILocation(line: 830, column: 28, scope: !3131, atomGroup: 8, atomRank: 1)
!3135 = !DILocation(line: 831, column: 9, scope: !3136)
!3136 = distinct !DILexicalBlock(scope: !3131, file: !238, line: 830, column: 39)
!3137 = !DILocation(line: 832, column: 5, scope: !3136)
!3138 = !DILocation(line: 0, scope: !3139)
!3139 = distinct !DILexicalBlock(scope: !3131, file: !238, line: 832, column: 16)
!3140 = !DILocation(line: 839, column: 1, scope: !3072)
!3141 = !DILocation(line: 839, column: 1, scope: !3072, atomGroup: 11, atomRank: 1)
!3142 = !DISubprogram(name: "BtlStage_GetAmbient", scope: !238, file: !238, line: 80, type: !3143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3143 = !DISubroutineType(types: !3144)
!3144 = !{null, !3145}
!3145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!3146 = distinct !DISubprogram(name: "BtlObj_IsOffscreen", scope: !238, file: !238, line: 842, type: !3147, scopeLine: 842, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3149, keyInstructions: true)
!3147 = !DISubroutineType(types: !3148)
!3148 = !{!19, !241}
!3149 = !{!3150, !3151, !3152, !3153, !3154, !3155, !3159, !3160, !3161, !3162, !3163, !3164}
!3150 = !DILocalVariable(name: "obj", arg: 1, scope: !3146, file: !238, line: 842, type: !241)
!3151 = !DILocalVariable(name: "corner", scope: !3146, file: !238, line: 843, type: !263)
!3152 = !DILocalVariable(name: "center", scope: !3146, file: !238, line: 844, type: !79)
!3153 = !DILocalVariable(name: "ext", scope: !3146, file: !238, line: 845, type: !79)
!3154 = !DILocalVariable(name: "mtx", scope: !3146, file: !238, line: 846, type: !249)
!3155 = !DILocalVariable(name: "count", scope: !3146, file: !238, line: 847, type: !3156)
!3156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 160, elements: !3157)
!3157 = !{!3158}
!3158 = !DISubrange(count: 5)
!3159 = !DILocalVariable(name: "scr", scope: !3146, file: !238, line: 848, type: !3080)
!3160 = !DILocalVariable(name: "box", scope: !3146, file: !238, line: 849, type: !209)
!3161 = !DILocalVariable(name: "out", scope: !3146, file: !238, line: 850, type: !19)
!3162 = !DILocalVariable(name: "total", scope: !3146, file: !238, line: 851, type: !19)
!3163 = !DILocalVariable(name: "prev", scope: !3146, file: !238, line: 852, type: !19)
!3164 = !DILocalVariable(name: "i", scope: !3146, file: !238, line: 853, type: !19)
!3165 = distinct !DIAssignID()
!3166 = !DILocation(line: 0, scope: !3146)
!3167 = distinct !DIAssignID()
!3168 = distinct !DIAssignID()
!3169 = distinct !DIAssignID()
!3170 = distinct !DIAssignID()
!3171 = distinct !DIAssignID()
!3172 = !DILocation(line: 843, column: 5, scope: !3146)
!3173 = !DILocation(line: 844, column: 5, scope: !3146)
!3174 = !DILocation(line: 845, column: 5, scope: !3146)
!3175 = !DILocation(line: 846, column: 5, scope: !3146)
!3176 = !DILocation(line: 847, column: 5, scope: !3146)
!3177 = !DILocation(line: 848, column: 5, scope: !3146)
!3178 = !DILocation(line: 855, column: 5, scope: !3146)
!3179 = !DILocation(line: 856, column: 23, scope: !3146, atomGroup: 2, atomRank: 3)
!3180 = !DILocation(line: 857, column: 5, scope: !3146)
!3181 = !DILocation(line: 858, column: 5, scope: !3146)
!3182 = !DILocation(line: 860, column: 30, scope: !3146)
!3183 = !DILocation(line: 860, column: 37, scope: !3146)
!3184 = !DILocation(line: 860, column: 44, scope: !3146)
!3185 = !DILocation(line: 860, column: 5, scope: !3146)
!3186 = !DILocation(line: 861, column: 15, scope: !3146)
!3187 = !DILocation(line: 861, column: 31, scope: !3146)
!3188 = !DILocation(line: 861, column: 26, scope: !3146)
!3189 = !DILocation(line: 861, column: 38, scope: !3146)
!3190 = !DILocation(line: 861, column: 45, scope: !3146)
!3191 = !DILocation(line: 861, column: 5, scope: !3146)
!3192 = !DILocation(line: 862, column: 15, scope: !3146)
!3193 = !DILocation(line: 862, column: 30, scope: !3146)
!3194 = !DILocation(line: 862, column: 38, scope: !3146)
!3195 = !DILocation(line: 862, column: 33, scope: !3146)
!3196 = !DILocation(line: 862, column: 45, scope: !3146)
!3197 = !DILocation(line: 862, column: 5, scope: !3146)
!3198 = !DILocation(line: 863, column: 15, scope: !3146)
!3199 = !DILocation(line: 863, column: 31, scope: !3146)
!3200 = !DILocation(line: 863, column: 26, scope: !3146)
!3201 = !DILocation(line: 863, column: 39, scope: !3146)
!3202 = !DILocation(line: 863, column: 34, scope: !3146)
!3203 = !DILocation(line: 863, column: 46, scope: !3146)
!3204 = !DILocation(line: 863, column: 5, scope: !3146)
!3205 = !DILocation(line: 864, column: 15, scope: !3146)
!3206 = !DILocation(line: 864, column: 30, scope: !3146)
!3207 = !DILocation(line: 864, column: 37, scope: !3146)
!3208 = !DILocation(line: 864, column: 45, scope: !3146)
!3209 = !DILocation(line: 864, column: 40, scope: !3146)
!3210 = !DILocation(line: 864, column: 5, scope: !3146)
!3211 = !DILocation(line: 865, column: 15, scope: !3146)
!3212 = !DILocation(line: 865, column: 31, scope: !3146)
!3213 = !DILocation(line: 865, column: 26, scope: !3146)
!3214 = !DILocation(line: 865, column: 38, scope: !3146)
!3215 = !DILocation(line: 865, column: 46, scope: !3146)
!3216 = !DILocation(line: 865, column: 41, scope: !3146)
!3217 = !DILocation(line: 865, column: 5, scope: !3146)
!3218 = !DILocation(line: 866, column: 15, scope: !3146)
!3219 = !DILocation(line: 866, column: 30, scope: !3146)
!3220 = !DILocation(line: 866, column: 38, scope: !3146)
!3221 = !DILocation(line: 866, column: 33, scope: !3146)
!3222 = !DILocation(line: 866, column: 46, scope: !3146)
!3223 = !DILocation(line: 866, column: 41, scope: !3146)
!3224 = !DILocation(line: 866, column: 5, scope: !3146)
!3225 = !DILocation(line: 867, column: 15, scope: !3146)
!3226 = !DILocation(line: 867, column: 31, scope: !3146)
!3227 = !DILocation(line: 867, column: 26, scope: !3146)
!3228 = !DILocation(line: 867, column: 39, scope: !3146)
!3229 = !DILocation(line: 867, column: 34, scope: !3146)
!3230 = !DILocation(line: 867, column: 47, scope: !3146)
!3231 = !DILocation(line: 867, column: 42, scope: !3146)
!3232 = !DILocation(line: 867, column: 5, scope: !3146)
!3233 = !DILocation(line: 868, column: 5, scope: !3146)
!3234 = !DILocation(line: 869, column: 5, scope: !3146, atomGroup: 1125, atomRank: 1)
!3235 = !DILocation(line: 870, column: 19, scope: !3236)
!3236 = distinct !DILexicalBlock(scope: !3237, file: !238, line: 869, column: 29)
!3237 = distinct !DILexicalBlock(scope: !3146, file: !238, line: 869, column: 5)
!3238 = !DILocation(line: 870, column: 9, scope: !3236)
!3239 = !DILocation(line: 871, column: 9, scope: !3236)
!3240 = !DILocation(line: 872, column: 16, scope: !3236)
!3241 = !DILocation(line: 872, column: 16, scope: !3236, atomGroup: 7, atomRank: 2)
!3242 = !DILocation(line: 872, column: 16, scope: !3236, atomGroup: 7, atomRank: 1)
!3243 = distinct !DIAssignID()
!3244 = !DILocation(line: 873, column: 16, scope: !3236)
!3245 = !DILocation(line: 873, column: 16, scope: !3236, atomGroup: 8, atomRank: 2)
!3246 = !DILocation(line: 873, column: 16, scope: !3236, atomGroup: 8, atomRank: 1)
!3247 = distinct !DIAssignID()
!3248 = !DILocation(line: 874, column: 13, scope: !3249)
!3249 = distinct !DILexicalBlock(scope: !3236, file: !238, line: 874, column: 13)
!3250 = !DILocation(line: 874, column: 20, scope: !3249, atomGroup: 9, atomRank: 2)
!3251 = !DILocation(line: 874, column: 20, scope: !3249, atomGroup: 9, atomRank: 1)
!3252 = !DILocation(line: 875, column: 22, scope: !3253, atomGroup: 10, atomRank: 2)
!3253 = distinct !DILexicalBlock(scope: !3249, file: !238, line: 874, column: 25)
!3254 = !DILocation(line: 875, column: 20, scope: !3253, atomGroup: 10, atomRank: 1)
!3255 = distinct !DIAssignID()
!3256 = !DILocation(line: 876, column: 22, scope: !3253, atomGroup: 11, atomRank: 2)
!3257 = !DILocation(line: 876, column: 20, scope: !3253, atomGroup: 11, atomRank: 1)
!3258 = distinct !DIAssignID()
!3259 = !DILocation(line: 880, column: 21, scope: !3260)
!3260 = distinct !DILexicalBlock(scope: !3261, file: !238, line: 879, column: 25)
!3261 = distinct !DILexicalBlock(scope: !3236, file: !238, line: 879, column: 13)
!3262 = !DILocation(line: 880, column: 21, scope: !3260, atomGroup: 14, atomRank: 2)
!3263 = !DILocation(line: 880, column: 21, scope: !3260, atomGroup: 14, atomRank: 1)
!3264 = distinct !DIAssignID()
!3265 = !DILocation(line: 881, column: 18, scope: !3260, atomGroup: 15, atomRank: 2)
!3266 = !DILocation(line: 882, column: 9, scope: !3260)
!3267 = !DILocation(line: 883, column: 13, scope: !3268)
!3268 = distinct !DILexicalBlock(scope: !3236, file: !238, line: 883, column: 13)
!3269 = !DILocation(line: 883, column: 22, scope: !3268)
!3270 = !DILocation(line: 883, column: 35, scope: !3268)
!3271 = !DILocation(line: 883, column: 20, scope: !3268, atomGroup: 16, atomRank: 2)
!3272 = !DILocation(line: 883, column: 20, scope: !3268, atomGroup: 16, atomRank: 1)
!3273 = !DILocation(line: 884, column: 21, scope: !3274)
!3274 = distinct !DILexicalBlock(scope: !3268, file: !238, line: 883, column: 46)
!3275 = !DILocation(line: 884, column: 21, scope: !3274, atomGroup: 17, atomRank: 2)
!3276 = !DILocation(line: 884, column: 21, scope: !3274, atomGroup: 17, atomRank: 1)
!3277 = distinct !DIAssignID()
!3278 = !DILocation(line: 885, column: 18, scope: !3274, atomGroup: 18, atomRank: 2)
!3279 = !DILocation(line: 886, column: 9, scope: !3274)
!3280 = !DILocation(line: 0, scope: !3236)
!3281 = !DILocation(line: 887, column: 26, scope: !3282)
!3282 = distinct !DILexicalBlock(scope: !3236, file: !238, line: 887, column: 13)
!3283 = !DILocation(line: 887, column: 36, scope: !3282)
!3284 = !DILocation(line: 887, column: 40, scope: !3282, atomGroup: 19, atomRank: 2)
!3285 = !DILocation(line: 887, column: 40, scope: !3282, atomGroup: 19, atomRank: 1)
!3286 = !DILocation(line: 888, column: 21, scope: !3287)
!3287 = distinct !DILexicalBlock(scope: !3282, file: !238, line: 887, column: 50)
!3288 = !DILocation(line: 888, column: 21, scope: !3287, atomGroup: 20, atomRank: 2)
!3289 = !DILocation(line: 888, column: 21, scope: !3287, atomGroup: 20, atomRank: 1)
!3290 = distinct !DIAssignID()
!3291 = !DILocation(line: 889, column: 18, scope: !3287, atomGroup: 21, atomRank: 2)
!3292 = !DILocation(line: 890, column: 9, scope: !3287)
!3293 = !DILocation(line: 891, column: 35, scope: !3294)
!3294 = distinct !DILexicalBlock(scope: !3236, file: !238, line: 891, column: 13)
!3295 = !DILocation(line: 891, column: 20, scope: !3294, atomGroup: 22, atomRank: 2)
!3296 = !DILocation(line: 891, column: 20, scope: !3294, atomGroup: 22, atomRank: 1)
!3297 = !DILocation(line: 892, column: 21, scope: !3298)
!3298 = distinct !DILexicalBlock(scope: !3294, file: !238, line: 891, column: 46)
!3299 = !DILocation(line: 892, column: 21, scope: !3298, atomGroup: 23, atomRank: 2)
!3300 = !DILocation(line: 892, column: 21, scope: !3298, atomGroup: 23, atomRank: 1)
!3301 = distinct !DIAssignID()
!3302 = !DILocation(line: 893, column: 18, scope: !3298, atomGroup: 24, atomRank: 2)
!3303 = !DILocation(line: 894, column: 9, scope: !3298)
!3304 = !DILocation(line: 895, column: 26, scope: !3305)
!3305 = distinct !DILexicalBlock(scope: !3236, file: !238, line: 895, column: 13)
!3306 = !DILocation(line: 895, column: 36, scope: !3305)
!3307 = !DILocation(line: 895, column: 40, scope: !3305, atomGroup: 25, atomRank: 2)
!3308 = !DILocation(line: 895, column: 40, scope: !3305, atomGroup: 25, atomRank: 1)
!3309 = !DILocation(line: 896, column: 21, scope: !3310)
!3310 = distinct !DILexicalBlock(scope: !3305, file: !238, line: 895, column: 50)
!3311 = !DILocation(line: 896, column: 21, scope: !3310, atomGroup: 26, atomRank: 2)
!3312 = !DILocation(line: 896, column: 21, scope: !3310, atomGroup: 26, atomRank: 1)
!3313 = distinct !DIAssignID()
!3314 = !DILocation(line: 897, column: 18, scope: !3310, atomGroup: 27, atomRank: 2)
!3315 = !DILocation(line: 898, column: 9, scope: !3310)
!3316 = !DILocation(line: 899, column: 18, scope: !3317, atomGroup: 28, atomRank: 2)
!3317 = distinct !DILexicalBlock(scope: !3236, file: !238, line: 899, column: 13)
!3318 = !DILocation(line: 899, column: 18, scope: !3317, atomGroup: 28, atomRank: 1)
!3319 = !DILocation(line: 869, column: 25, scope: !3237, atomGroup: 30, atomRank: 2)
!3320 = !DILocation(line: 869, column: 19, scope: !3237, atomGroup: 5, atomRank: 1)
!3321 = !DILocation(line: 869, column: 5, scope: !3146, atomGroup: 6, atomRank: 1)
!3322 = distinct !{!3322, !3323, !3324}
!3323 = !DILocation(line: 869, column: 5, scope: !3146)
!3324 = !DILocation(line: 902, column: 5, scope: !3146)
!3325 = !DILocation(line: 903, column: 13, scope: !3326, atomGroup: 32, atomRank: 2)
!3326 = distinct !DILexicalBlock(scope: !3146, file: !238, line: 903, column: 9)
!3327 = !DILocation(line: 903, column: 13, scope: !3326, atomGroup: 32, atomRank: 1)
!3328 = !DILocation(line: 904, column: 13, scope: !3329)
!3329 = distinct !DILexicalBlock(scope: !3330, file: !238, line: 904, column: 13)
!3330 = distinct !DILexicalBlock(scope: !3326, file: !238, line: 903, column: 19)
!3331 = !DILocation(line: 904, column: 22, scope: !3329, atomGroup: 33, atomRank: 2)
!3332 = !DILocation(line: 904, column: 22, scope: !3329, atomGroup: 33, atomRank: 1)
!3333 = !DILocation(line: 920, column: 5, scope: !3146, atomGroup: 43, atomRank: 1)
!3334 = !DILocation(line: 921, column: 1, scope: !3146)
!3335 = !DILocation(line: 921, column: 1, scope: !3146, atomGroup: 44, atomRank: 1)
!3336 = !DISubprogram(name: "Vu0Screen_StoreMtx", scope: !238, file: !238, line: 68, type: !3337, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3337 = !DISubroutineType(types: !3338)
!3338 = !{null, !2833}
!3339 = !DISubprogram(name: "Vec3_Add", scope: !238, file: !238, line: 47, type: !800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3340 = !DISubprogram(name: "Mtx_ProjectInt", scope: !238, file: !238, line: 69, type: !3341, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3341 = !DISubroutineType(types: !3342)
!3342 = !{null, !3145, !2833, !714}
!3343 = distinct !DISubprogram(name: "BtlObj_UpdateView", scope: !238, file: !238, line: 924, type: !1566, scopeLine: 924, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3344, keyInstructions: true)
!3344 = !{!3345, !3346, !3347, !3348, !3349, !3357, !3360, !3361, !3362}
!3345 = !DILocalVariable(name: "obj", arg: 1, scope: !3343, file: !238, line: 924, type: !241)
!3346 = !DILocalVariable(name: "state", scope: !3343, file: !238, line: 925, type: !2988)
!3347 = !DILocalVariable(name: "mdl", scope: !3343, file: !238, line: 926, type: !2990)
!3348 = !DILocalVariable(name: "view", scope: !3343, file: !238, line: 927, type: !130)
!3349 = !DILocalVariable(name: "body", scope: !3350, file: !238, line: 938, type: !3356)
!3350 = distinct !DILexicalBlock(scope: !3351, file: !238, line: 937, column: 45)
!3351 = distinct !DILexicalBlock(scope: !3352, file: !238, line: 936, column: 17)
!3352 = distinct !DILexicalBlock(scope: !3353, file: !238, line: 935, column: 16)
!3353 = distinct !DILexicalBlock(scope: !3354, file: !238, line: 933, column: 13)
!3354 = distinct !DILexicalBlock(scope: !3355, file: !238, line: 932, column: 28)
!3355 = distinct !DILexicalBlock(scope: !3343, file: !238, line: 932, column: 9)
!3356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 32)
!3357 = !DILocalVariable(name: "cam", scope: !3358, file: !238, line: 941, type: !249)
!3358 = distinct !DILexicalBlock(scope: !3359, file: !238, line: 940, column: 32)
!3359 = distinct !DILexicalBlock(scope: !3350, file: !238, line: 940, column: 21)
!3360 = !DILocalVariable(name: "center", scope: !3358, file: !238, line: 942, type: !79)
!3361 = !DILocalVariable(name: "ext", scope: !3358, file: !238, line: 943, type: !79)
!3362 = !DILocalVariable(name: "box", scope: !3358, file: !238, line: 944, type: !164)
!3363 = distinct !DIAssignID()
!3364 = !DILocation(line: 0, scope: !3358)
!3365 = distinct !DIAssignID()
!3366 = distinct !DIAssignID()
!3367 = distinct !DIAssignID()
!3368 = !DILocation(line: 0, scope: !3343)
!3369 = !DILocation(line: 925, column: 48, scope: !3343, atomGroup: 1, atomRank: 3)
!3370 = !DILocation(line: 925, column: 42, scope: !3343, atomGroup: 1, atomRank: 2)
!3371 = !DILocation(line: 926, column: 44, scope: !3343, atomGroup: 2, atomRank: 3)
!3372 = !DILocation(line: 926, column: 38, scope: !3343, atomGroup: 2, atomRank: 2)
!3373 = !DILocation(line: 927, column: 51, scope: !3343)
!3374 = !DILocation(line: 927, column: 51, scope: !3343, atomGroup: 3, atomRank: 2)
!3375 = !DILocation(line: 929, column: 12, scope: !3343)
!3376 = !DILocation(line: 929, column: 5, scope: !3343)
!3377 = !DILocation(line: 930, column: 26, scope: !3343, atomGroup: 4, atomRank: 2)
!3378 = !DILocation(line: 930, column: 17, scope: !3343, atomGroup: 4, atomRank: 1)
!3379 = !DILocation(line: 931, column: 5, scope: !3343)
!3380 = !DILocation(line: 932, column: 15, scope: !3355)
!3381 = !DILocation(line: 932, column: 21, scope: !3355)
!3382 = !DILocation(line: 932, column: 21, scope: !3355, atomGroup: 5, atomRank: 2)
!3383 = !DILocation(line: 932, column: 21, scope: !3355, atomGroup: 5, atomRank: 1)
!3384 = !DILocation(line: 933, column: 13, scope: !3353)
!3385 = !DILocation(line: 933, column: 13, scope: !3353, atomGroup: 6, atomRank: 2)
!3386 = !DILocation(line: 933, column: 13, scope: !3353, atomGroup: 6, atomRank: 1)
!3387 = !DILocation(line: 934, column: 25, scope: !3388)
!3388 = distinct !DILexicalBlock(scope: !3353, file: !238, line: 933, column: 38)
!3389 = !DILocation(line: 934, column: 25, scope: !3388, atomGroup: 7, atomRank: 2)
!3390 = !DILocation(line: 934, column: 25, scope: !3388, atomGroup: 7, atomRank: 1)
!3391 = !DILocation(line: 935, column: 9, scope: !3388)
!3392 = !DILocation(line: 936, column: 19, scope: !3351)
!3393 = !DILocation(line: 936, column: 37, scope: !3351)
!3394 = !DILocation(line: 936, column: 43, scope: !3351)
!3395 = !DILocation(line: 936, column: 43, scope: !3351, atomGroup: 8, atomRank: 2)
!3396 = !DILocation(line: 936, column: 65, scope: !3351, atomGroup: 8, atomRank: 1)
!3397 = !DILocation(line: 936, column: 73, scope: !3351)
!3398 = !DILocation(line: 936, column: 78, scope: !3351, atomGroup: 9, atomRank: 2)
!3399 = !DILocation(line: 936, column: 83, scope: !3351, atomGroup: 9, atomRank: 1)
!3400 = !DILocation(line: 937, column: 25, scope: !3351)
!3401 = !DILocation(line: 937, column: 31, scope: !3351)
!3402 = !DILocation(line: 937, column: 31, scope: !3351, atomGroup: 10, atomRank: 2)
!3403 = !DILocation(line: 936, column: 83, scope: !3351, atomGroup: 10, atomRank: 1)
!3404 = !DILocation(line: 938, column: 58, scope: !3350, atomGroup: 11, atomRank: 3)
!3405 = !DILocation(line: 938, column: 52, scope: !3350, atomGroup: 11, atomRank: 2)
!3406 = !DILocation(line: 0, scope: !3350)
!3407 = !DILocation(line: 940, column: 26, scope: !3359, atomGroup: 12, atomRank: 2)
!3408 = !DILocation(line: 940, column: 26, scope: !3359, atomGroup: 12, atomRank: 1)
!3409 = !DILocation(line: 941, column: 21, scope: !3358)
!3410 = !DILocation(line: 942, column: 21, scope: !3358)
!3411 = !DILocation(line: 943, column: 21, scope: !3358)
!3412 = !DILocation(line: 944, column: 21, scope: !3358)
!3413 = !DILocation(line: 946, column: 42, scope: !3358)
!3414 = !DILocation(line: 946, column: 55, scope: !3358)
!3415 = !DILocation(line: 946, column: 41, scope: !3358)
!3416 = !DILocation(line: 946, column: 21, scope: !3358)
!3417 = !DILocation(line: 947, column: 33, scope: !3358)
!3418 = !DILocation(line: 947, column: 33, scope: !3358, atomGroup: 13, atomRank: 1)
!3419 = distinct !DIAssignID()
!3420 = !DILocation(line: 948, column: 21, scope: !3358)
!3421 = !DILocation(line: 949, column: 21, scope: !3358)
!3422 = !DILocation(line: 950, column: 21, scope: !3358)
!3423 = !DILocation(line: 951, column: 21, scope: !3358)
!3424 = !DILocation(line: 952, column: 21, scope: !3358)
!3425 = !DILocation(line: 953, column: 105, scope: !3426)
!3426 = distinct !DILexicalBlock(scope: !3358, file: !238, line: 953, column: 25)
!3427 = !DILocation(line: 953, column: 25, scope: !3426)
!3428 = !DILocation(line: 953, column: 25, scope: !3426, atomGroup: 14, atomRank: 2)
!3429 = !DILocation(line: 953, column: 25, scope: !3426, atomGroup: 14, atomRank: 1)
!3430 = !DILocation(line: 954, column: 46, scope: !3431)
!3431 = distinct !DILexicalBlock(scope: !3426, file: !238, line: 953, column: 116)
!3432 = !DILocation(line: 954, column: 52, scope: !3431)
!3433 = !DILocation(line: 954, column: 66, scope: !3431, atomGroup: 15, atomRank: 2)
!3434 = !DILocation(line: 954, column: 37, scope: !3431, atomGroup: 15, atomRank: 1)
!3435 = !DILocation(line: 955, column: 21, scope: !3431)
!3436 = !DILocation(line: 956, column: 17, scope: !3359)
!3437 = !DILocation(line: 956, column: 17, scope: !3358)
!3438 = !DILocation(line: 958, column: 13, scope: !3352)
!3439 = !DILocation(line: 959, column: 23, scope: !3440)
!3440 = distinct !DILexicalBlock(scope: !3352, file: !238, line: 959, column: 17)
!3441 = !DILocation(line: 959, column: 30, scope: !3440)
!3442 = !DILocation(line: 959, column: 36, scope: !3440)
!3443 = !DILocation(line: 959, column: 36, scope: !3440, atomGroup: 16, atomRank: 2)
!3444 = !DILocation(line: 959, column: 41, scope: !3440, atomGroup: 16, atomRank: 1)
!3445 = !DILocation(line: 959, column: 90, scope: !3440)
!3446 = !DILocation(line: 959, column: 105, scope: !3440)
!3447 = !DILocation(line: 959, column: 111, scope: !3440, atomGroup: 17, atomRank: 1)
!3448 = !DILocation(line: 960, column: 55, scope: !3449)
!3449 = distinct !DILexicalBlock(scope: !3440, file: !238, line: 959, column: 249)
!3450 = !DILocation(line: 960, column: 64, scope: !3449, atomGroup: 20, atomRank: 2)
!3451 = !DILocation(line: 960, column: 42, scope: !3449, atomGroup: 20, atomRank: 1)
!3452 = !DILocation(line: 961, column: 49, scope: !3449)
!3453 = !DILocation(line: 961, column: 57, scope: !3449, atomGroup: 21, atomRank: 2)
!3454 = !DILocation(line: 961, column: 36, scope: !3449, atomGroup: 21, atomRank: 1)
!3455 = !DILocation(line: 0, scope: !2938, inlinedAt: !3456)
!3456 = distinct !DILocation(line: 960, column: 17, scope: !3449)
!3457 = !DILocation(line: 783, column: 25, scope: !2947, inlinedAt: !3456)
!3458 = !DILocation(line: 783, column: 17, scope: !2947, inlinedAt: !3456, atomGroup: 1, atomRank: 2)
!3459 = !DILocation(line: 783, column: 17, scope: !2947, inlinedAt: !3456, atomGroup: 1, atomRank: 1)
!3460 = !DILocation(line: 784, column: 15, scope: !2951, inlinedAt: !3456)
!3461 = !DILocation(line: 784, column: 20, scope: !2951, inlinedAt: !3456, atomGroup: 2, atomRank: 1)
!3462 = !DILocation(line: 785, column: 21, scope: !2951, inlinedAt: !3456)
!3463 = !DILocation(line: 785, column: 21, scope: !2951, inlinedAt: !3456, atomGroup: 3, atomRank: 2)
!3464 = !DILocation(line: 786, column: 5, scope: !2951, inlinedAt: !3456)
!3465 = !DILocation(line: 786, column: 25, scope: !2957, inlinedAt: !3456, atomGroup: 4, atomRank: 2)
!3466 = !DILocation(line: 786, column: 25, scope: !2957, inlinedAt: !3456, atomGroup: 4, atomRank: 1)
!3467 = !DILocation(line: 787, column: 50, scope: !2960, inlinedAt: !3456)
!3468 = !DILocation(line: 787, column: 73, scope: !2960, inlinedAt: !3456)
!3469 = !DILocation(line: 787, column: 62, scope: !2960, inlinedAt: !3456)
!3470 = !DILocation(line: 787, column: 85, scope: !2960, inlinedAt: !3456)
!3471 = !DILocation(line: 787, column: 36, scope: !2960, inlinedAt: !3456, atomGroup: 5, atomRank: 2)
!3472 = !DILocation(line: 787, column: 15, scope: !2960, inlinedAt: !3456)
!3473 = !DILocation(line: 787, column: 20, scope: !2960, inlinedAt: !3456, atomGroup: 5, atomRank: 1)
!3474 = !DILocation(line: 788, column: 13, scope: !2968, inlinedAt: !3456)
!3475 = !DILocation(line: 788, column: 29, scope: !2968, inlinedAt: !3456, atomGroup: 6, atomRank: 2)
!3476 = !DILocation(line: 0, scope: !2968, inlinedAt: !3456)
!3477 = !DILocation(line: 788, column: 29, scope: !2968, inlinedAt: !3456, atomGroup: 6, atomRank: 1)
!3478 = !DILocation(line: 789, column: 25, scope: !2973, inlinedAt: !3456, atomGroup: 7, atomRank: 2)
!3479 = !DILocation(line: 790, column: 9, scope: !2973, inlinedAt: !3456)
!3480 = !DILocation(line: 791, column: 25, scope: !2976, inlinedAt: !3456, atomGroup: 8, atomRank: 2)
!3481 = !DILocation(line: 794, column: 15, scope: !2978, inlinedAt: !3456)
!3482 = !DILocation(line: 794, column: 20, scope: !2978, inlinedAt: !3456, atomGroup: 9, atomRank: 1)
!3483 = !DILocation(line: 795, column: 21, scope: !2978, inlinedAt: !3456)
!3484 = !DILocation(line: 795, column: 21, scope: !2978, inlinedAt: !3456, atomGroup: 10, atomRank: 2)
!3485 = !DILocation(line: 0, scope: !2947, inlinedAt: !3456)
!3486 = !DILocation(line: 962, column: 13, scope: !3449)
!3487 = !DILocation(line: 963, column: 23, scope: !3488)
!3488 = distinct !DILexicalBlock(scope: !3440, file: !238, line: 962, column: 20)
!3489 = !DILocation(line: 963, column: 28, scope: !3488, atomGroup: 22, atomRank: 1)
!3490 = !DILocation(line: 964, column: 29, scope: !3488)
!3491 = !DILocation(line: 964, column: 29, scope: !3488, atomGroup: 23, atomRank: 2)
!3492 = !DILocation(line: 964, column: 29, scope: !3488, atomGroup: 23, atomRank: 1)
!3493 = !DILocation(line: 968, column: 1, scope: !3343, atomGroup: 24, atomRank: 1)
!3494 = !DISubprogram(name: "Battle_GetWork", scope: !3495, file: !3495, line: 263, type: !3496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3495 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!3496 = !DISubroutineType(types: !3497)
!3497 = !{!3498}
!3498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3499, size: 64)
!3499 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !3495, line: 260, baseType: !3500)
!3500 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !3495, line: 252, size: 53248, elements: !3501)
!3501 = !{!3502, !3589, !3599, !3627, !3644, !3645, !3646}
!3502 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !3500, file: !3495, line: 253, baseType: !3503, size: 11584)
!3503 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !3495, line: 210, baseType: !3504)
!3504 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !3495, line: 201, size: 11584, elements: !3505)
!3505 = !{!3506, !3508, !3509, !3522, !3535, !3536, !3587, !3588}
!3506 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !3504, file: !3495, line: 202, baseType: !3507, size: 32)
!3507 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 32, elements: !1105)
!3508 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !3504, file: !3495, line: 203, baseType: !19, size: 32, offset: 32)
!3509 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !3504, file: !3495, line: 204, baseType: !3510, size: 288, offset: 64)
!3510 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !3495, line: 189, baseType: !3511)
!3511 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !3495, line: 179, size: 288, elements: !3512)
!3512 = !{!3513, !3514, !3515, !3516, !3517, !3518, !3519, !3520, !3521}
!3513 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !3511, file: !3495, line: 180, baseType: !19, size: 32)
!3514 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !3511, file: !3495, line: 181, baseType: !19, size: 32, offset: 32)
!3515 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !3511, file: !3495, line: 182, baseType: !19, size: 32, offset: 64)
!3516 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !3511, file: !3495, line: 183, baseType: !19, size: 32, offset: 96)
!3517 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !3511, file: !3495, line: 184, baseType: !19, size: 32, offset: 128)
!3518 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !3511, file: !3495, line: 185, baseType: !19, size: 32, offset: 160)
!3519 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !3511, file: !3495, line: 186, baseType: !19, size: 32, offset: 192)
!3520 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !3511, file: !3495, line: 187, baseType: !19, size: 32, offset: 224)
!3521 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !3511, file: !3495, line: 188, baseType: !19, size: 32, offset: 256)
!3522 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !3504, file: !3495, line: 205, baseType: !3523, size: 1152, offset: 352)
!3523 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !3495, line: 198, baseType: !3524)
!3524 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !3495, line: 192, size: 1152, elements: !3525)
!3525 = !{!3526, !3527, !3529, !3530, !3531}
!3526 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !3524, file: !3495, line: 193, baseType: !19, size: 32)
!3527 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !3524, file: !3495, line: 194, baseType: !3528, size: 64, offset: 32)
!3528 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !127)
!3529 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !3524, file: !3495, line: 195, baseType: !3528, size: 64, offset: 96)
!3530 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !3524, file: !3495, line: 196, baseType: !19, size: 32, offset: 160)
!3531 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !3524, file: !3495, line: 197, baseType: !3532, size: 960, offset: 192)
!3532 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 960, elements: !3533)
!3533 = !{!3534}
!3534 = !DISubrange(count: 120)
!3535 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !3504, file: !3495, line: 206, baseType: !19, size: 32, offset: 1504)
!3536 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !3504, file: !3495, line: 207, baseType: !3537, size: 9984, offset: 1536)
!3537 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3538, size: 9984, elements: !127)
!3538 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !3495, line: 176, baseType: !3539)
!3539 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !3495, line: 162, size: 4992, elements: !3540)
!3540 = !{!3541, !3542, !3564, !3565, !3566, !3567, !3568, !3569, !3570, !3577, !3584, !3585, !3586}
!3541 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !3539, file: !3495, line: 163, baseType: !19, size: 32)
!3542 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !3539, file: !3495, line: 164, baseType: !3543, size: 4000, offset: 32)
!3543 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3544, size: 4000, elements: !3157)
!3544 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !3495, line: 147, baseType: !3545)
!3545 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !3495, line: 132, size: 800, elements: !3546)
!3546 = !{!3547, !3548, !3549, !3550, !3551, !3552, !3558, !3560, !3561, !3562, !3563}
!3547 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !3545, file: !3495, line: 133, baseType: !19, size: 32)
!3548 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !3545, file: !3495, line: 134, baseType: !19, size: 32, offset: 32)
!3549 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !3545, file: !3495, line: 135, baseType: !19, size: 32, offset: 64)
!3550 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !3545, file: !3495, line: 136, baseType: !19, size: 32, offset: 96)
!3551 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !3545, file: !3495, line: 137, baseType: !56, size: 32, offset: 128)
!3552 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !3545, file: !3495, line: 138, baseType: !3553, size: 128, offset: 160)
!3553 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !3495, line: 129, baseType: !3554)
!3554 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !3495, line: 127, size: 128, elements: !3555)
!3555 = !{!3556}
!3556 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !3554, file: !3495, line: 128, baseType: !3557, size: 128)
!3557 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 128, elements: !110)
!3558 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !3545, file: !3495, line: 139, baseType: !3559, size: 256, offset: 288)
!3559 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 256, elements: !110)
!3560 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !3545, file: !3495, line: 141, baseType: !19, size: 32, offset: 544)
!3561 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !3545, file: !3495, line: 143, baseType: !3080, size: 128, offset: 576)
!3562 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3545, file: !3495, line: 144, baseType: !97, size: 32, offset: 704)
!3563 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !3545, file: !3495, line: 146, baseType: !499, size: 64, offset: 736)
!3564 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !3539, file: !3495, line: 165, baseType: !19, size: 32, offset: 4032)
!3565 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !3539, file: !3495, line: 166, baseType: !19, size: 32, offset: 4064)
!3566 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !3539, file: !3495, line: 167, baseType: !19, size: 32, offset: 4096)
!3567 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !3539, file: !3495, line: 168, baseType: !19, size: 32, offset: 4128)
!3568 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !3539, file: !3495, line: 169, baseType: !19, size: 32, offset: 4160)
!3569 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !3539, file: !3495, line: 170, baseType: !19, size: 32, offset: 4192)
!3570 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !3539, file: !3495, line: 171, baseType: !3571, size: 512, offset: 4224)
!3571 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !3495, line: 159, baseType: !3572)
!3572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !3495, line: 157, size: 512, elements: !3573)
!3573 = !{!3574}
!3574 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !3572, file: !3495, line: 158, baseType: !3575, size: 512)
!3575 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3576, size: 512, elements: !110)
!3576 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !20, line: 20, baseType: !515)
!3577 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !3539, file: !3495, line: 172, baseType: !3578, size: 96, offset: 4736)
!3578 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !3495, line: 154, baseType: !3579)
!3579 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !3495, line: 150, size: 96, elements: !3580)
!3580 = !{!3581, !3582, !3583}
!3581 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !3579, file: !3495, line: 151, baseType: !19, size: 32)
!3582 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !3579, file: !3495, line: 152, baseType: !19, size: 32, offset: 32)
!3583 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !3579, file: !3495, line: 153, baseType: !19, size: 32, offset: 64)
!3584 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !3539, file: !3495, line: 173, baseType: !3578, size: 96, offset: 4832)
!3585 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3539, file: !3495, line: 174, baseType: !19, size: 32, offset: 4928)
!3586 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !3539, file: !3495, line: 175, baseType: !19, size: 32, offset: 4960)
!3587 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !3504, file: !3495, line: 208, baseType: !19, size: 32, offset: 11520)
!3588 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !3504, file: !3495, line: 209, baseType: !19, size: 32, offset: 11552)
!3589 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !3500, file: !3495, line: 254, baseType: !3590, size: 40064, offset: 11584)
!3590 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !3495, line: 217, baseType: !3591)
!3591 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !3495, line: 213, size: 40064, elements: !3592)
!3592 = !{!3593, !3594, !3595}
!3593 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !3591, file: !3495, line: 214, baseType: !19, size: 32)
!3594 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !3591, file: !3495, line: 215, baseType: !19, size: 32, offset: 32)
!3595 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !3591, file: !3495, line: 216, baseType: !3596, size: 40000, offset: 64)
!3596 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3544, size: 40000, elements: !3597)
!3597 = !{!3598}
!3598 = !DISubrange(count: 50)
!3599 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !3500, file: !3495, line: 255, baseType: !3600, size: 576, offset: 51648)
!3600 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !3495, line: 233, baseType: !3601)
!3601 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !3495, line: 221, size: 576, elements: !3602)
!3602 = !{!3603, !3604, !3605, !3606, !3607, !3608, !3609, !3610, !3611, !3613, !3626}
!3603 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !3601, file: !3495, line: 222, baseType: !19, size: 32)
!3604 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !3601, file: !3495, line: 223, baseType: !19, size: 32, offset: 32)
!3605 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !3601, file: !3495, line: 224, baseType: !19, size: 32, offset: 64)
!3606 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !3601, file: !3495, line: 225, baseType: !19, size: 32, offset: 96)
!3607 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !3601, file: !3495, line: 226, baseType: !3576, size: 64, offset: 128)
!3608 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !3601, file: !3495, line: 227, baseType: !19, size: 32, offset: 192)
!3609 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !3601, file: !3495, line: 228, baseType: !3528, size: 64, offset: 224)
!3610 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !3601, file: !3495, line: 229, baseType: !3528, size: 64, offset: 288)
!3611 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !3601, file: !3495, line: 230, baseType: !3612, size: 64, offset: 352)
!3612 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 64, elements: !127)
!3613 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !3601, file: !3495, line: 231, baseType: !3614, size: 128, offset: 416)
!3614 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !3495, line: 124, baseType: !3615)
!3615 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !3495, line: 116, size: 128, elements: !3616)
!3616 = !{!3617, !3618, !3621, !3622, !3623, !3624, !3625}
!3617 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !3615, file: !3495, line: 117, baseType: !53, size: 32)
!3618 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !3615, file: !3495, line: 118, baseType: !3619, size: 16, offset: 32)
!3619 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !20, line: 15, baseType: !3620)
!3620 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!3621 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !3615, file: !3495, line: 119, baseType: !3619, size: 16, offset: 48)
!3622 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !3615, file: !3495, line: 120, baseType: !3619, size: 16, offset: 64)
!3623 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !3615, file: !3495, line: 121, baseType: !3619, size: 16, offset: 80)
!3624 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !3615, file: !3495, line: 122, baseType: !3619, size: 16, offset: 96)
!3625 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !3615, file: !3495, line: 123, baseType: !3619, size: 16, offset: 112)
!3626 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !3601, file: !3495, line: 232, baseType: !19, size: 32, offset: 544)
!3627 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !3500, file: !3495, line: 256, baseType: !3628, size: 896, offset: 52224)
!3628 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !3495, line: 249, baseType: !3629)
!3629 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !3495, line: 243, size: 896, elements: !3630)
!3630 = !{!3631, !3632, !3633, !3642, !3643}
!3631 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !3629, file: !3495, line: 244, baseType: !19, size: 32)
!3632 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !3629, file: !3495, line: 245, baseType: !19, size: 32, offset: 32)
!3633 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !3629, file: !3495, line: 246, baseType: !3634, size: 768, offset: 64)
!3634 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3635, size: 768, elements: !127)
!3635 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !3495, line: 240, baseType: !3636)
!3636 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !3495, line: 236, size: 384, elements: !3637)
!3637 = !{!3638, !3640, !3641}
!3638 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !3636, file: !3495, line: 237, baseType: !3639, size: 128)
!3639 = !DICompositeType(tag: DW_TAG_array_type, baseType: !3576, size: 128, elements: !127)
!3640 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !3636, file: !3495, line: 238, baseType: !3639, size: 128, offset: 128)
!3641 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !3636, file: !3495, line: 239, baseType: !3639, size: 128, offset: 256)
!3642 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !3629, file: !3495, line: 247, baseType: !19, size: 32, offset: 832)
!3643 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !3629, file: !3495, line: 248, baseType: !19, size: 32, offset: 864)
!3644 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !3500, file: !3495, line: 257, baseType: !3576, size: 64, offset: 53120)
!3645 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !3500, file: !3495, line: 258, baseType: !19, size: 32, offset: 53184)
!3646 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !3500, file: !3495, line: 259, baseType: !19, size: 32, offset: 53216)
!3647 = !DISubprogram(name: "Mtx_InverseRT", scope: !238, file: !238, line: 67, type: !2835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3648 = !DISubprogram(name: "ColBox_SetCenterHalf", scope: !238, file: !238, line: 72, type: !3649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3649 = !DISubroutineType(types: !3650)
!3650 = !{null, !2812, !714, !714}
!3651 = !DISubprogram(name: "ColBox_ContainsPoint", scope: !238, file: !238, line: 76, type: !3652, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3652 = !DISubroutineType(types: !3653)
!3653 = !{!19, !2812, !714}
!3654 = distinct !DISubprogram(name: "BtlObj_BuildDrawList", scope: !238, file: !238, line: 971, type: !3655, scopeLine: 971, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3657, keyInstructions: true)
!3655 = !DISubroutineType(types: !3656)
!3656 = !{null, !630, !19}
!3657 = !{!3658, !3659, !3660, !3661, !3662, !3663, !3664, !3665, !3666, !3672}
!3658 = !DILocalVariable(name: "list", arg: 1, scope: !3654, file: !238, line: 971, type: !630)
!3659 = !DILocalVariable(name: "view", arg: 2, scope: !3654, file: !238, line: 971, type: !19)
!3660 = !DILocalVariable(name: "own", scope: !3654, file: !238, line: 972, type: !389)
!3661 = !DILocalVariable(name: "node", scope: !3654, file: !238, line: 973, type: !5)
!3662 = !DILocalVariable(name: "obj", scope: !3654, file: !238, line: 974, type: !389)
!3663 = !DILocalVariable(name: "state", scope: !3654, file: !238, line: 975, type: !2988)
!3664 = !DILocalVariable(name: "rec", scope: !3654, file: !238, line: 976, type: !130)
!3665 = !DILocalVariable(name: "pass", scope: !3654, file: !238, line: 977, type: !19)
!3666 = !DILocalVariable(name: "draw", scope: !3667, file: !238, line: 986, type: !389)
!3667 = distinct !DILexicalBlock(scope: !3668, file: !238, line: 986, column: 13)
!3668 = distinct !DILexicalBlock(scope: !3669, file: !238, line: 982, column: 78)
!3669 = distinct !DILexicalBlock(scope: !3670, file: !238, line: 981, column: 9)
!3670 = distinct !DILexicalBlock(scope: !3671, file: !238, line: 980, column: 38)
!3671 = distinct !DILexicalBlock(scope: !3654, file: !238, line: 980, column: 5)
!3672 = !DILocalVariable(name: "idx", scope: !3673, file: !238, line: 990, type: !21)
!3673 = distinct !DILexicalBlock(scope: !3674, file: !238, line: 990, column: 27)
!3674 = distinct !DILexicalBlock(scope: !3667, file: !238, line: 990, column: 17)
!3675 = !DILocation(line: 0, scope: !3654)
!3676 = !DILocation(line: 979, column: 5, scope: !3654)
!3677 = !DILocation(line: 980, column: 5, scope: !3654, atomGroup: 1129, atomRank: 1)
!3678 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !3679)
!3679 = distinct !DILocation(line: 445, column: 13, scope: !448, inlinedAt: !3680)
!3680 = distinct !DILocation(line: 981, column: 64, scope: !3670)
!3681 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !3679, atomGroup: 1, atomRank: 2)
!3682 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !3680, atomGroup: 1, atomRank: 2)
!3683 = !DILocation(line: 981, column: 51, scope: !3670, atomGroup: 5, atomRank: 3)
!3684 = !DILocation(line: 0, scope: !3670)
!3685 = !DILocation(line: 981, column: 92, scope: !3669, atomGroup: 1126, atomRank: 1)
!3686 = !DILocation(line: 981, column: 9, scope: !3670, atomGroup: 1127, atomRank: 1)
!3687 = !DILocation(line: 983, column: 26, scope: !3668, atomGroup: 8, atomRank: 2)
!3688 = !DILocation(line: 986, column: 113, scope: !3667)
!3689 = !DILocation(line: 986, column: 87, scope: !3667, atomGroup: 10, atomRank: 3)
!3690 = !DILocation(line: 986, column: 87, scope: !3667, atomGroup: 10, atomRank: 2)
!3691 = !DILocation(line: 0, scope: !3667)
!3692 = !DILocation(line: 987, column: 18, scope: !3693, atomGroup: 11, atomRank: 2)
!3693 = distinct !DILexicalBlock(scope: !3667, file: !238, line: 987, column: 17)
!3694 = !DILocation(line: 987, column: 17, scope: !3693, atomGroup: 11, atomRank: 1)
!3695 = !DILocation(line: 990, column: 21, scope: !3674, atomGroup: 13, atomRank: 2)
!3696 = !DILocation(line: 990, column: 21, scope: !3674, atomGroup: 13, atomRank: 1)
!3697 = !DILocation(line: 0, scope: !3673)
!3698 = !DILocation(line: 990, column: 55, scope: !3699)
!3699 = distinct !DILexicalBlock(scope: !3673, file: !238, line: 990, column: 47)
!3700 = !DILocation(line: 990, column: 48, scope: !3699, atomGroup: 15, atomRank: 2)
!3701 = !DILocation(line: 990, column: 59, scope: !3699, atomGroup: 15, atomRank: 1)
!3702 = !DILocation(line: 990, column: 67, scope: !3699)
!3703 = !DILocation(line: 990, column: 62, scope: !3699, atomGroup: 16, atomRank: 2)
!3704 = !DILocation(line: 990, column: 72, scope: !3699, atomGroup: 16, atomRank: 1)
!3705 = !DILocation(line: 990, column: 80, scope: !3699)
!3706 = !DILocation(line: 990, column: 75, scope: !3699, atomGroup: 17, atomRank: 2)
!3707 = !DILocation(line: 990, column: 72, scope: !3699, atomGroup: 17, atomRank: 1)
!3708 = !DILocation(line: 990, column: 108, scope: !3673)
!3709 = !DILocation(line: 990, column: 96, scope: !3673)
!3710 = !DILocation(line: 990, column: 119, scope: !3673, atomGroup: 19, atomRank: 1)
!3711 = !DILocation(line: 990, column: 144, scope: !3673)
!3712 = !DILocation(line: 990, column: 148, scope: !3673, atomGroup: 20, atomRank: 1)
!3713 = !DILocation(line: 993, column: 22, scope: !3714)
!3714 = distinct !DILexicalBlock(scope: !3668, file: !238, line: 993, column: 17)
!3715 = !DILocation(line: 993, column: 28, scope: !3714, atomGroup: 22, atomRank: 2)
!3716 = !DILocation(line: 993, column: 33, scope: !3714, atomGroup: 22, atomRank: 1)
!3717 = !DILocation(line: 993, column: 41, scope: !3714)
!3718 = !DILocation(line: 993, column: 48, scope: !3714, atomGroup: 23, atomRank: 2)
!3719 = !DILocation(line: 993, column: 33, scope: !3714, atomGroup: 23, atomRank: 1)
!3720 = !DILocation(line: 994, column: 30, scope: !3721)
!3721 = distinct !DILexicalBlock(scope: !3714, file: !238, line: 993, column: 54)
!3722 = !DILocation(line: 994, column: 30, scope: !3721, atomGroup: 24, atomRank: 2)
!3723 = !DILocation(line: 995, column: 26, scope: !3724)
!3724 = distinct !DILexicalBlock(scope: !3721, file: !238, line: 995, column: 21)
!3725 = !DILocation(line: 995, column: 32, scope: !3724)
!3726 = !DILocation(line: 995, column: 32, scope: !3724, atomGroup: 25, atomRank: 2)
!3727 = !DILocation(line: 995, column: 32, scope: !3724, atomGroup: 25, atomRank: 1)
!3728 = !DILocation(line: 996, column: 30, scope: !3729, atomGroup: 26, atomRank: 1)
!3729 = distinct !DILexicalBlock(scope: !3730, file: !238, line: 996, column: 25)
!3730 = distinct !DILexicalBlock(scope: !3724, file: !238, line: 995, column: 39)
!3731 = !DILocation(line: 997, column: 88, scope: !3732, atomGroup: 27, atomRank: 1)
!3732 = distinct !DILexicalBlock(scope: !3733, file: !238, line: 997, column: 29)
!3733 = distinct !DILexicalBlock(scope: !3729, file: !238, line: 996, column: 36)
!3734 = !DILocation(line: 1001, column: 40, scope: !3735)
!3735 = distinct !DILexicalBlock(scope: !3736, file: !238, line: 1001, column: 29)
!3736 = distinct !DILexicalBlock(scope: !3737, file: !238, line: 1000, column: 43)
!3737 = distinct !DILexicalBlock(scope: !3729, file: !238, line: 1000, column: 32)
!3738 = !DILocation(line: 1001, column: 40, scope: !3735, atomGroup: 32, atomRank: 2)
!3739 = !DILocation(line: 1001, column: 40, scope: !3735, atomGroup: 32, atomRank: 1)
!3740 = !DILocation(line: 1004, column: 43, scope: !3741)
!3741 = distinct !DILexicalBlock(scope: !3737, file: !238, line: 1004, column: 32)
!3742 = !DILocation(line: 1004, column: 43, scope: !3741, atomGroup: 35, atomRank: 2)
!3743 = !DILocation(line: 1004, column: 43, scope: !3741, atomGroup: 35, atomRank: 1)
!3744 = !DILocation(line: 1010, column: 30, scope: !3745)
!3745 = distinct !DILexicalBlock(scope: !3746, file: !238, line: 1010, column: 29)
!3746 = distinct !DILexicalBlock(scope: !3741, file: !238, line: 1004, column: 55)
!3747 = !DILocation(line: 1010, column: 30, scope: !3745, atomGroup: 36, atomRank: 2)
!3748 = !DILocation(line: 1010, column: 30, scope: !3745, atomGroup: 36, atomRank: 1)
!3749 = !DILocation(line: 1010, column: 55, scope: !3745)
!3750 = !DILocation(line: 1010, column: 93, scope: !3745)
!3751 = !DILocation(line: 1010, column: 85, scope: !3745, atomGroup: 37, atomRank: 2)
!3752 = !DILocation(line: 1010, column: 96, scope: !3745, atomGroup: 37, atomRank: 1)
!3753 = !DILocation(line: 1010, column: 104, scope: !3745)
!3754 = !DILocation(line: 1010, column: 109, scope: !3745, atomGroup: 38, atomRank: 2)
!3755 = !DILocation(line: 1010, column: 96, scope: !3745, atomGroup: 38, atomRank: 1)
!3756 = !DILocation(line: 0, scope: !3729)
!3757 = !DILocation(line: 982, column: 51, scope: !3669, atomGroup: 42, atomRank: 3)
!3758 = !DILocation(line: 981, column: 92, scope: !3669, atomGroup: 6, atomRank: 1)
!3759 = !DILocation(line: 981, column: 9, scope: !3670, atomGroup: 7, atomRank: 1)
!3760 = distinct !{!3760, !3761, !3762}
!3761 = !DILocation(line: 981, column: 9, scope: !3670)
!3762 = !DILocation(line: 1021, column: 9, scope: !3670)
!3763 = !DILocation(line: 972, column: 29, scope: !3654, atomGroup: 1, atomRank: 1)
!3764 = !DILocation(line: 980, column: 34, scope: !3671, atomGroup: 44, atomRank: 2)
!3765 = !DILocation(line: 980, column: 25, scope: !3671, atomGroup: 3, atomRank: 1)
!3766 = !DILocation(line: 980, column: 5, scope: !3654, atomGroup: 4, atomRank: 1)
!3767 = distinct !{!3767, !3768, !3769}
!3768 = !DILocation(line: 980, column: 5, scope: !3654)
!3769 = !DILocation(line: 1022, column: 5, scope: !3654)
!3770 = !DILocation(line: 1023, column: 13, scope: !3771, atomGroup: 46, atomRank: 2)
!3771 = distinct !DILexicalBlock(scope: !3654, file: !238, line: 1023, column: 9)
!3772 = !DILocation(line: 1023, column: 13, scope: !3771, atomGroup: 46, atomRank: 1)
!3773 = !DILocation(line: 1024, column: 31, scope: !3774)
!3774 = distinct !DILexicalBlock(scope: !3771, file: !238, line: 1023, column: 19)
!3775 = !DILocation(line: 1024, column: 31, scope: !3774, atomGroup: 48, atomRank: 2)
!3776 = !DILocation(line: 1024, column: 31, scope: !3774, atomGroup: 48, atomRank: 1)
!3777 = !DILocation(line: 1024, column: 9, scope: !3774)
!3778 = !DILocation(line: 1024, column: 35, scope: !3774, atomGroup: 47, atomRank: 1)
!3779 = !DILocation(line: 1025, column: 5, scope: !3774)
!3780 = !DILocation(line: 1026, column: 1, scope: !3654, atomGroup: 49, atomRank: 1)
!3781 = !DISubprogram(name: "Port_StoryGenkiDrawObject", scope: !238, file: !238, line: 986, type: !3782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3782 = !DISubroutineType(types: !3783)
!3783 = !{!233, !233}
!3784 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !3495, file: !3495, line: 269, type: !563, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3785 = !DISubprogram(name: "Port_ViewOwnObj", scope: !238, file: !238, line: 1009, type: !525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3786 = distinct !DISubprogram(name: "BtlObj_UpdateAll", scope: !238, file: !238, line: 1029, type: !399, scopeLine: 1029, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3787, keyInstructions: true)
!3787 = !{!3788, !3789, !3790, !3791, !3792, !3795}
!3788 = !DILocalVariable(name: "dir", scope: !3786, file: !238, line: 1030, type: !79)
!3789 = !DILocalVariable(name: "node", scope: !3786, file: !238, line: 1031, type: !5)
!3790 = !DILocalVariable(name: "obj", scope: !3786, file: !238, line: 1032, type: !389)
!3791 = !DILocalVariable(name: "state", scope: !3786, file: !238, line: 1033, type: !2988)
!3792 = !DILocalVariable(name: "color", scope: !3793, file: !238, line: 1039, type: !718)
!3793 = distinct !DILexicalBlock(scope: !3794, file: !238, line: 1038, column: 29)
!3794 = distinct !DILexicalBlock(scope: !3786, file: !238, line: 1038, column: 9)
!3795 = !DILocalVariable(name: "light", scope: !3793, file: !238, line: 1040, type: !176)
!3796 = distinct !DIAssignID()
!3797 = distinct !DIAssignID()
!3798 = !DILocation(line: 0, scope: !3786)
!3799 = distinct !DIAssignID()
!3800 = !DILocation(line: 0, scope: !3793)
!3801 = !DILocation(line: 1030, column: 5, scope: !3786)
!3802 = !DILocation(line: 1035, column: 9, scope: !3803)
!3803 = distinct !DILexicalBlock(scope: !3786, file: !238, line: 1035, column: 9)
!3804 = !DILocation(line: 1035, column: 27, scope: !3803)
!3805 = !DILocation(line: 1035, column: 33, scope: !3803)
!3806 = !DILocation(line: 1035, column: 33, scope: !3803, atomGroup: 1, atomRank: 2)
!3807 = !DILocation(line: 1035, column: 33, scope: !3803, atomGroup: 1, atomRank: 1)
!3808 = !DILocation(line: 1038, column: 9, scope: !3794)
!3809 = !DILocation(line: 1038, column: 9, scope: !3794, atomGroup: 3, atomRank: 2)
!3810 = !DILocation(line: 1038, column: 9, scope: !3794, atomGroup: 3, atomRank: 1)
!3811 = !DILocation(line: 1039, column: 9, scope: !3793)
!3812 = !DILocation(line: 1039, column: 19, scope: !3793, atomGroup: 4, atomRank: 1)
!3813 = distinct !DIAssignID()
!3814 = !DILocation(line: 1042, column: 9, scope: !3793)
!3815 = !DILocation(line: 1043, column: 17, scope: !3793, atomGroup: 5, atomRank: 3)
!3816 = !DILocation(line: 1043, column: 17, scope: !3793, atomGroup: 5, atomRank: 2)
!3817 = !DILocation(line: 1044, column: 19, scope: !3818, atomGroup: 6, atomRank: 2)
!3818 = distinct !DILexicalBlock(scope: !3793, file: !238, line: 1044, column: 13)
!3819 = !DILocation(line: 1044, column: 19, scope: !3818, atomGroup: 6, atomRank: 1)
!3820 = !DILocation(line: 1045, column: 54, scope: !3821)
!3821 = distinct !DILexicalBlock(scope: !3818, file: !238, line: 1044, column: 25)
!3822 = !DILocation(line: 1045, column: 64, scope: !3821)
!3823 = !DILocation(line: 1045, column: 74, scope: !3821)
!3824 = !DILocation(line: 1045, column: 85, scope: !3821)
!3825 = !DILocation(line: 1045, column: 13, scope: !3821)
!3826 = !DILocation(line: 1046, column: 9, scope: !3821)
!3827 = !DILocation(line: 0, scope: !711, inlinedAt: !3828)
!3828 = distinct !DILocation(line: 1047, column: 9, scope: !3793)
!3829 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !3830)
!3830 = distinct !DILocation(line: 227, column: 42, scope: !711, inlinedAt: !3828)
!3831 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !3830, atomGroup: 1, atomRank: 3)
!3832 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !3830, atomGroup: 1, atomRank: 2)
!3833 = !DILocation(line: 228, column: 5, scope: !711, inlinedAt: !3828)
!3834 = !DILocation(line: 228, column: 15, scope: !711, inlinedAt: !3828, atomGroup: 2, atomRank: 1)
!3835 = distinct !DIAssignID()
!3836 = !DILocation(line: 230, column: 5, scope: !711, inlinedAt: !3828)
!3837 = !DILocation(line: 231, column: 5, scope: !711, inlinedAt: !3828)
!3838 = !DILocation(line: 232, column: 23, scope: !711, inlinedAt: !3828)
!3839 = !DILocation(line: 232, column: 15, scope: !711, inlinedAt: !3828)
!3840 = !DILocation(line: 232, column: 5, scope: !711, inlinedAt: !3828)
!3841 = !DILocation(line: 233, column: 5, scope: !711, inlinedAt: !3828)
!3842 = !DILocation(line: 234, column: 5, scope: !711, inlinedAt: !3828)
!3843 = !DILocation(line: 235, column: 5, scope: !711, inlinedAt: !3828)
!3844 = !DILocation(line: 236, column: 1, scope: !711, inlinedAt: !3828)
!3845 = !DILocation(line: 0, scope: !745, inlinedAt: !3846)
!3846 = distinct !DILocation(line: 1048, column: 9, scope: !3793)
!3847 = !DILocation(line: 0, scope: !748, inlinedAt: !3846)
!3848 = !DILocation(line: 206, column: 13, scope: !650, inlinedAt: !3849)
!3849 = distinct !DILocation(line: 250, column: 61, scope: !748, inlinedAt: !3846)
!3850 = !DILocation(line: 206, column: 26, scope: !650, inlinedAt: !3849, atomGroup: 1, atomRank: 3)
!3851 = !DILocation(line: 206, column: 12, scope: !650, inlinedAt: !3849, atomGroup: 1, atomRank: 2)
!3852 = !DILocation(line: 250, column: 80, scope: !748, inlinedAt: !3846, atomGroup: 2, atomRank: 2)
!3853 = !DILocation(line: 250, column: 88, scope: !748, inlinedAt: !3846)
!3854 = !DILocation(line: 1049, column: 5, scope: !3794)
!3855 = !DILocation(line: 1049, column: 5, scope: !3793)
!3856 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !3857)
!3857 = distinct !DILocation(line: 445, column: 13, scope: !448, inlinedAt: !3858)
!3858 = distinct !DILocation(line: 1050, column: 60, scope: !3786)
!3859 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !3857, atomGroup: 1, atomRank: 2)
!3860 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !3858, atomGroup: 1, atomRank: 2)
!3861 = !DILocation(line: 1050, column: 47, scope: !3786, atomGroup: 7, atomRank: 3)
!3862 = !DILocation(line: 1050, column: 88, scope: !3863, atomGroup: 1130, atomRank: 1)
!3863 = distinct !DILexicalBlock(scope: !3786, file: !238, line: 1050, column: 5)
!3864 = !DILocation(line: 1050, column: 5, scope: !3786, atomGroup: 1131, atomRank: 1)
!3865 = !DILocation(line: 1052, column: 22, scope: !3866, atomGroup: 10, atomRank: 2)
!3866 = distinct !DILexicalBlock(scope: !3863, file: !238, line: 1051, column: 74)
!3867 = !DILocation(line: 1053, column: 18, scope: !3868)
!3868 = distinct !DILexicalBlock(scope: !3866, file: !238, line: 1053, column: 13)
!3869 = !DILocation(line: 1053, column: 24, scope: !3868, atomGroup: 11, atomRank: 2)
!3870 = !DILocation(line: 1053, column: 29, scope: !3868, atomGroup: 11, atomRank: 1)
!3871 = !DILocation(line: 1053, column: 37, scope: !3868)
!3872 = !DILocation(line: 1053, column: 44, scope: !3868, atomGroup: 12, atomRank: 2)
!3873 = !DILocation(line: 1053, column: 29, scope: !3868, atomGroup: 12, atomRank: 1)
!3874 = !DILocation(line: 1054, column: 32, scope: !3875, atomGroup: 13, atomRank: 2)
!3875 = distinct !DILexicalBlock(scope: !3868, file: !238, line: 1053, column: 50)
!3876 = !DILocation(line: 1055, column: 20, scope: !3875)
!3877 = !DILocation(line: 1055, column: 30, scope: !3875, atomGroup: 14, atomRank: 1)
!3878 = !DILocation(line: 1056, column: 22, scope: !3879)
!3879 = distinct !DILexicalBlock(scope: !3875, file: !238, line: 1056, column: 17)
!3880 = !DILocation(line: 1056, column: 29, scope: !3879, atomGroup: 15, atomRank: 2)
!3881 = !DILocation(line: 1056, column: 29, scope: !3879, atomGroup: 15, atomRank: 1)
!3882 = !DILocation(line: 1057, column: 42, scope: !3883)
!3883 = distinct !DILexicalBlock(scope: !3879, file: !238, line: 1056, column: 35)
!3884 = !DILocation(line: 1057, column: 17, scope: !3883)
!3885 = !DILocation(line: 1058, column: 17, scope: !3883)
!3886 = !DILocation(line: 1059, column: 17, scope: !3883)
!3887 = !DILocation(line: 1060, column: 17, scope: !3883)
!3888 = !DILocation(line: 1061, column: 17, scope: !3883)
!3889 = !DILocation(line: 1062, column: 17, scope: !3883)
!3890 = !DILocation(line: 1063, column: 17, scope: !3883)
!3891 = !DILocation(line: 1064, column: 13, scope: !3883)
!3892 = !DILocation(line: 1065, column: 33, scope: !3875)
!3893 = !DILocation(line: 1065, column: 38, scope: !3875)
!3894 = !DILocation(line: 1065, column: 13, scope: !3875)
!3895 = !DILocation(line: 1066, column: 13, scope: !3875)
!3896 = !DILocation(line: 1067, column: 13, scope: !3875)
!3897 = !DILocation(line: 1068, column: 13, scope: !3875)
!3898 = !DILocation(line: 1069, column: 13, scope: !3875)
!3899 = !DILocation(line: 1070, column: 13, scope: !3875)
!3900 = !DILocation(line: 1071, column: 9, scope: !3875)
!3901 = !DILocation(line: 1051, column: 47, scope: !3863, atomGroup: 16, atomRank: 3)
!3902 = !DILocation(line: 1050, column: 88, scope: !3863, atomGroup: 8, atomRank: 1)
!3903 = !DILocation(line: 1050, column: 5, scope: !3786, atomGroup: 9, atomRank: 1)
!3904 = distinct !{!3904, !3905, !3906}
!3905 = !DILocation(line: 1050, column: 5, scope: !3786)
!3906 = !DILocation(line: 1072, column: 5, scope: !3786)
!3907 = !DILocation(line: 1737, column: 155, scope: !3908, inlinedAt: !3910)
!3908 = distinct !DILexicalBlock(scope: !3909, file: !238, line: 1737, column: 155)
!3909 = distinct !DISubprogram(name: "Port_StoryDetachedStep", scope: !238, file: !238, line: 1737, type: !399, scopeLine: 1737, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3910 = distinct !DILocation(line: 1074, column: 47, scope: !3911)
!3911 = distinct !DILexicalBlock(scope: !3786, file: !238, line: 1074, column: 5)
!3912 = !DILocation(line: 1737, column: 171, scope: !3908, inlinedAt: !3910, atomGroup: 1, atomRank: 2)
!3913 = !DILocation(line: 1737, column: 171, scope: !3908, inlinedAt: !3910, atomGroup: 1, atomRank: 1)
!3914 = !DILocation(line: 1737, column: 185, scope: !3915, inlinedAt: !3910)
!3915 = distinct !DILexicalBlock(scope: !3909, file: !238, line: 1737, column: 184)
!3916 = !DILocation(line: 1737, column: 185, scope: !3915, inlinedAt: !3910, atomGroup: 3, atomRank: 2)
!3917 = !DILocation(line: 1737, column: 184, scope: !3915, inlinedAt: !3910, atomGroup: 3, atomRank: 1)
!3918 = !DILocation(line: 1737, column: 217, scope: !3919, inlinedAt: !3910)
!3919 = distinct !DILexicalBlock(scope: !3915, file: !238, line: 1737, column: 216)
!3920 = !DILocation(line: 1737, column: 258, scope: !3919, inlinedAt: !3910)
!3921 = !DILocation(line: 1737, column: 243, scope: !3919, inlinedAt: !3910)
!3922 = !DILocation(line: 1737, column: 292, scope: !3919, inlinedAt: !3910, atomGroup: 4, atomRank: 1)
!3923 = !DILocation(line: 1737, column: 299, scope: !3924, inlinedAt: !3910)
!3924 = distinct !DILexicalBlock(scope: !3919, file: !238, line: 1737, column: 299)
!3925 = !DILocation(line: 1737, column: 315, scope: !3924, inlinedAt: !3910, atomGroup: 5, atomRank: 2)
!3926 = !DILocation(line: 1737, column: 315, scope: !3924, inlinedAt: !3910, atomGroup: 5, atomRank: 1)
!3927 = !DILocation(line: 1737, column: 319, scope: !3924, inlinedAt: !3910)
!3928 = !DILocation(line: 1737, column: 365, scope: !3919, inlinedAt: !3910, atomGroup: 6, atomRank: 1)
!3929 = !DILocation(line: 1737, column: 369, scope: !3919, inlinedAt: !3910, atomGroup: 7, atomRank: 1)
!3930 = !DILocation(line: 1737, column: 377, scope: !3909, inlinedAt: !3910)
!3931 = !DILocation(line: 1737, column: 402, scope: !3909, inlinedAt: !3910)
!3932 = !DILocation(line: 1076, column: 1, scope: !3786)
!3933 = !DILocation(line: 1076, column: 1, scope: !3786, atomGroup: 18, atomRank: 1)
!3934 = !DISubprogram(name: "BtlStage_IsReady", scope: !238, file: !238, line: 53, type: !563, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3935 = !DISubprogram(name: "BtlStage_GetLightVecB", scope: !238, file: !238, line: 78, type: !712, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3936 = !DISubprogram(name: "BtlStage_GetLightColors", scope: !238, file: !238, line: 79, type: !3937, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3937 = !DISubroutineType(types: !3938)
!3938 = !{!1464}
!3939 = !DISubprogram(name: "BtlObj_SaveNodePositions", scope: !238, file: !238, line: 93, type: !3940, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3940 = !DISubroutineType(types: !3941)
!3941 = !{null, !241, !19}
!3942 = !DISubprogram(name: "BtlObjAnim_Step", scope: !238, file: !238, line: 84, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3943 = !DISubprogram(name: "BtlObjAnim_SamplePose", scope: !238, file: !238, line: 82, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3944 = !DISubprogram(name: "BtlObjAnim_UpdateEvents", scope: !238, file: !238, line: 83, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3945 = !DISubprogram(name: "BtlObjPose_CalcMatrices", scope: !238, file: !238, line: 85, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3946 = !DISubprogram(name: "BtlObj_UpdateChains", scope: !238, file: !238, line: 95, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3947 = !DISubprogram(name: "BtlObj_UpdateFace", scope: !238, file: !238, line: 90, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3948 = !DISubprogram(name: "BtlObjFlash_Step", scope: !238, file: !238, line: 87, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3949 = !DISubprogram(name: "BtlObjFade_Step", scope: !238, file: !238, line: 88, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3950 = !DISubprogram(name: "ObjShadow_Update", scope: !238, file: !238, line: 61, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3951 = !DILocation(line: 1737, column: 155, scope: !3908)
!3952 = !DILocation(line: 1737, column: 171, scope: !3908, atomGroup: 1, atomRank: 2)
!3953 = !DILocation(line: 1737, column: 171, scope: !3908, atomGroup: 1, atomRank: 1)
!3954 = !DILocation(line: 1737, column: 185, scope: !3915)
!3955 = !DILocation(line: 1737, column: 185, scope: !3915, atomGroup: 3, atomRank: 2)
!3956 = !DILocation(line: 1737, column: 184, scope: !3915, atomGroup: 3, atomRank: 1)
!3957 = !DILocation(line: 1737, column: 217, scope: !3919)
!3958 = !DILocation(line: 1737, column: 258, scope: !3919)
!3959 = !DILocation(line: 1737, column: 243, scope: !3919)
!3960 = !DILocation(line: 1737, column: 292, scope: !3919, atomGroup: 4, atomRank: 1)
!3961 = !DILocation(line: 1737, column: 299, scope: !3924)
!3962 = !DILocation(line: 1737, column: 315, scope: !3924, atomGroup: 5, atomRank: 2)
!3963 = !DILocation(line: 1737, column: 315, scope: !3924, atomGroup: 5, atomRank: 1)
!3964 = !DILocation(line: 1737, column: 319, scope: !3924)
!3965 = !DILocation(line: 1737, column: 365, scope: !3919, atomGroup: 6, atomRank: 1)
!3966 = !DILocation(line: 1737, column: 369, scope: !3919, atomGroup: 7, atomRank: 1)
!3967 = !DILocation(line: 1737, column: 377, scope: !3909)
!3968 = !DILocation(line: 1737, column: 402, scope: !3909)
!3969 = !DILocation(line: 1737, column: 402, scope: !3909, atomGroup: 8, atomRank: 1)
!3970 = distinct !DISubprogram(name: "BtlObj_UpdateVisibility", scope: !238, file: !238, line: 1079, type: !547, scopeLine: 1079, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3971, keyInstructions: true)
!3971 = !{!3972, !3973, !3974, !3975, !3976, !3977, !3978, !3980}
!3972 = !DILocalVariable(name: "view", arg: 1, scope: !3970, file: !238, line: 1079, type: !19)
!3973 = !DILocalVariable(name: "vis", scope: !3970, file: !238, line: 1080, type: !530)
!3974 = !DILocalVariable(name: "node", scope: !3970, file: !238, line: 1081, type: !5)
!3975 = !DILocalVariable(name: "obj", scope: !3970, file: !238, line: 1082, type: !389)
!3976 = !DILocalVariable(name: "state", scope: !3970, file: !238, line: 1083, type: !2988)
!3977 = !DILocalVariable(name: "idx", scope: !3970, file: !238, line: 1084, type: !19)
!3978 = !DILocalVariable(name: "__r2l30", scope: !3979, file: !238, line: 1100, type: !19)
!3979 = distinct !DILexicalBlock(scope: !3970, file: !238, line: 1100, column: 6)
!3980 = !DILocalVariable(name: "__r2l31", scope: !3979, file: !238, line: 1100, type: !630)
!3981 = !DILocation(line: 0, scope: !3970)
!3982 = !DILocation(line: 145, column: 13, scope: !488, inlinedAt: !3983)
!3983 = distinct !DILocation(line: 1080, column: 38, scope: !3970)
!3984 = !DILocation(line: 1086, column: 9, scope: !3985)
!3985 = distinct !DILexicalBlock(scope: !3970, file: !238, line: 1086, column: 9)
!3986 = !DILocation(line: 1086, column: 27, scope: !3985)
!3987 = !DILocation(line: 1086, column: 33, scope: !3985)
!3988 = !DILocation(line: 1086, column: 33, scope: !3985, atomGroup: 2, atomRank: 2)
!3989 = !DILocation(line: 1086, column: 33, scope: !3985, atomGroup: 2, atomRank: 1)
!3990 = !DILocation(line: 1089, column: 16, scope: !3970, atomGroup: 4, atomRank: 3)
!3991 = !DILocation(line: 1089, column: 16, scope: !3970, atomGroup: 4, atomRank: 2)
!3992 = !DILocation(line: 1090, column: 23, scope: !3970, atomGroup: 5, atomRank: 2)
!3993 = !DILocation(line: 1090, column: 10, scope: !3970)
!3994 = !DILocation(line: 1090, column: 5, scope: !3970)
!3995 = !DILocation(line: 1090, column: 21, scope: !3970, atomGroup: 5, atomRank: 1)
!3996 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !3997)
!3997 = distinct !DILocation(line: 445, column: 13, scope: !448, inlinedAt: !3998)
!3998 = distinct !DILocation(line: 1091, column: 60, scope: !3970)
!3999 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !3997, atomGroup: 1, atomRank: 2)
!4000 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !3998, atomGroup: 1, atomRank: 2)
!4001 = !DILocation(line: 1091, column: 47, scope: !3970, atomGroup: 6, atomRank: 3)
!4002 = !DILocation(line: 1091, column: 88, scope: !4003, atomGroup: 1132, atomRank: 1)
!4003 = distinct !DILexicalBlock(scope: !3970, file: !238, line: 1091, column: 5)
!4004 = !DILocation(line: 1091, column: 5, scope: !3970, atomGroup: 1133, atomRank: 1)
!4005 = !DILocation(line: 1093, column: 22, scope: !4006, atomGroup: 9, atomRank: 2)
!4006 = distinct !DILexicalBlock(scope: !4003, file: !238, line: 1092, column: 74)
!4007 = !DILocation(line: 1094, column: 18, scope: !4008)
!4008 = distinct !DILexicalBlock(scope: !4006, file: !238, line: 1094, column: 13)
!4009 = !DILocation(line: 1094, column: 24, scope: !4008, atomGroup: 10, atomRank: 2)
!4010 = !DILocation(line: 1094, column: 29, scope: !4008, atomGroup: 10, atomRank: 1)
!4011 = !DILocation(line: 1094, column: 37, scope: !4008)
!4012 = !DILocation(line: 1094, column: 44, scope: !4008, atomGroup: 11, atomRank: 2)
!4013 = !DILocation(line: 1094, column: 29, scope: !4008, atomGroup: 11, atomRank: 1)
!4014 = !DILocation(line: 1096, column: 35, scope: !4015)
!4015 = distinct !DILexicalBlock(scope: !4008, file: !238, line: 1094, column: 50)
!4016 = !DILocation(line: 1096, column: 28, scope: !4015, atomGroup: 13, atomRank: 2)
!4017 = !DILocation(line: 1096, column: 20, scope: !4015)
!4018 = !DILocation(line: 1096, column: 25, scope: !4015, atomGroup: 13, atomRank: 1)
!4019 = !DILocation(line: 1097, column: 31, scope: !4015)
!4020 = !DILocation(line: 1097, column: 13, scope: !4015)
!4021 = !DILocation(line: 1098, column: 9, scope: !4015)
!4022 = !DILocation(line: 1092, column: 47, scope: !4003, atomGroup: 14, atomRank: 3)
!4023 = !DILocation(line: 1091, column: 88, scope: !4003, atomGroup: 7, atomRank: 1)
!4024 = !DILocation(line: 1091, column: 5, scope: !3970, atomGroup: 8, atomRank: 1)
!4025 = distinct !{!4025, !4026, !4027}
!4026 = !DILocation(line: 1091, column: 5, scope: !3970)
!4027 = !DILocation(line: 1099, column: 5, scope: !3970)
!4028 = !DILocation(line: 0, scope: !3979)
!4029 = !DILocation(line: 0, scope: !627, inlinedAt: !4030)
!4030 = distinct !DILocation(line: 1100, column: 60, scope: !3979)
!4031 = !DILocation(line: 196, column: 13, scope: !627, inlinedAt: !4030)
!4032 = !DILocation(line: 196, column: 30, scope: !627, inlinedAt: !4030)
!4033 = !DILocation(line: 196, column: 13, scope: !627, inlinedAt: !4030, atomGroup: 1, atomRank: 3)
!4034 = !DILocation(line: 196, column: 12, scope: !627, inlinedAt: !4030, atomGroup: 1, atomRank: 2)
!4035 = !DILocation(line: 1100, column: 88, scope: !3979)
!4036 = !DILocation(line: 1101, column: 1, scope: !3970)
!4037 = !DILocation(line: 1101, column: 1, scope: !3970, atomGroup: 18, atomRank: 1)
!4038 = distinct !DISubprogram(name: "BtlObj_FinishVisibility", scope: !238, file: !238, line: 1104, type: !547, scopeLine: 1104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4039, keyInstructions: true)
!4039 = !{!4040, !4041, !4042, !4043, !4044, !4045, !4046}
!4040 = !DILocalVariable(name: "split", arg: 1, scope: !4038, file: !238, line: 1104, type: !19)
!4041 = !DILocalVariable(name: "vis", scope: !4038, file: !238, line: 1105, type: !530)
!4042 = !DILocalVariable(name: "node", scope: !4038, file: !238, line: 1106, type: !5)
!4043 = !DILocalVariable(name: "obj", scope: !4038, file: !238, line: 1107, type: !389)
!4044 = !DILocalVariable(name: "state", scope: !4038, file: !238, line: 1108, type: !2988)
!4045 = !DILocalVariable(name: "rec", scope: !4038, file: !238, line: 1109, type: !130)
!4046 = !DILocalVariable(name: "i", scope: !4038, file: !238, line: 1110, type: !19)
!4047 = !DILocation(line: 0, scope: !4038)
!4048 = !DILocation(line: 145, column: 13, scope: !488, inlinedAt: !4049)
!4049 = distinct !DILocation(line: 1105, column: 38, scope: !4038)
!4050 = !DILocation(line: 145, column: 26, scope: !488, inlinedAt: !4049, atomGroup: 1, atomRank: 3)
!4051 = !DILocation(line: 1112, column: 9, scope: !4052)
!4052 = distinct !DILexicalBlock(scope: !4038, file: !238, line: 1112, column: 9)
!4053 = !DILocation(line: 1112, column: 27, scope: !4052)
!4054 = !DILocation(line: 1112, column: 33, scope: !4052)
!4055 = !DILocation(line: 1112, column: 33, scope: !4052, atomGroup: 2, atomRank: 2)
!4056 = !DILocation(line: 1112, column: 33, scope: !4052, atomGroup: 2, atomRank: 1)
!4057 = !DILocation(line: 1115, column: 16, scope: !4038, atomGroup: 4, atomRank: 1)
!4058 = !DILocation(line: 1116, column: 29, scope: !4038)
!4059 = !DILocation(line: 1116, column: 22, scope: !4038, atomGroup: 5, atomRank: 2)
!4060 = !DILocation(line: 1116, column: 10, scope: !4038)
!4061 = !DILocation(line: 1116, column: 20, scope: !4038, atomGroup: 5, atomRank: 1)
!4062 = !DILocation(line: 1117, column: 5, scope: !4038)
!4063 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !4064)
!4064 = distinct !DILocation(line: 445, column: 13, scope: !448, inlinedAt: !4065)
!4065 = distinct !DILocation(line: 1118, column: 64, scope: !4066)
!4066 = distinct !DILexicalBlock(scope: !4067, file: !238, line: 1117, column: 42)
!4067 = distinct !DILexicalBlock(scope: !4038, file: !238, line: 1117, column: 5)
!4068 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !4064, atomGroup: 1, atomRank: 2)
!4069 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !4065, atomGroup: 1, atomRank: 2)
!4070 = !DILocation(line: 1118, column: 51, scope: !4066, atomGroup: 9, atomRank: 3)
!4071 = !DILocation(line: 0, scope: !4066)
!4072 = !DILocation(line: 1118, column: 92, scope: !4073, atomGroup: 1368, atomRank: 1)
!4073 = distinct !DILexicalBlock(scope: !4066, file: !238, line: 1118, column: 9)
!4074 = !DILocation(line: 1118, column: 9, scope: !4066, atomGroup: 1369, atomRank: 1)
!4075 = !DILocation(line: 1121, column: 22, scope: !4076)
!4076 = distinct !DILexicalBlock(scope: !4077, file: !238, line: 1121, column: 17)
!4077 = distinct !DILexicalBlock(scope: !4073, file: !238, line: 1119, column: 78)
!4078 = !DILocation(line: 1121, column: 28, scope: !4076, atomGroup: 13, atomRank: 2)
!4079 = !DILocation(line: 1121, column: 33, scope: !4076, atomGroup: 13, atomRank: 1)
!4080 = !DILocation(line: 1121, column: 41, scope: !4076)
!4081 = !DILocation(line: 1121, column: 48, scope: !4076, atomGroup: 14, atomRank: 2)
!4082 = !DILocation(line: 1121, column: 33, scope: !4076, atomGroup: 14, atomRank: 1)
!4083 = !DILocation(line: 1123, column: 31, scope: !4084)
!4084 = distinct !DILexicalBlock(scope: !4076, file: !238, line: 1121, column: 54)
!4085 = !DILocation(line: 1123, column: 24, scope: !4084, atomGroup: 16, atomRank: 2)
!4086 = !DILocation(line: 1124, column: 42, scope: !4084)
!4087 = !DILocation(line: 1124, column: 24, scope: !4084)
!4088 = !DILocation(line: 1124, column: 34, scope: !4084)
!4089 = !DILocation(line: 1124, column: 34, scope: !4084, atomGroup: 17, atomRank: 2)
!4090 = !DILocation(line: 1124, column: 34, scope: !4084, atomGroup: 17, atomRank: 1)
!4091 = !DILocation(line: 1125, column: 28, scope: !4084)
!4092 = !DILocation(line: 1125, column: 28, scope: !4084, atomGroup: 18, atomRank: 2)
!4093 = !DILocation(line: 1125, column: 28, scope: !4084, atomGroup: 18, atomRank: 1)
!4094 = !DILocation(line: 1126, column: 13, scope: !4084)
!4095 = !DILocation(line: 1119, column: 51, scope: !4073, atomGroup: 19, atomRank: 3)
!4096 = !DILocation(line: 1118, column: 92, scope: !4073, atomGroup: 10, atomRank: 1)
!4097 = !DILocation(line: 1118, column: 9, scope: !4066, atomGroup: 11, atomRank: 1)
!4098 = distinct !{!4098, !4099, !4100}
!4099 = !DILocation(line: 1118, column: 9, scope: !4066)
!4100 = !DILocation(line: 1127, column: 9, scope: !4066)
!4101 = !DILocation(line: 1117, column: 38, scope: !4067, atomGroup: 21, atomRank: 2)
!4102 = !DILocation(line: 1117, column: 26, scope: !4067)
!4103 = !DILocation(line: 1117, column: 19, scope: !4067, atomGroup: 7, atomRank: 1)
!4104 = !DILocation(line: 1117, column: 5, scope: !4038, atomGroup: 8, atomRank: 1)
!4105 = distinct !{!4105, !4062, !4106}
!4106 = !DILocation(line: 1128, column: 5, scope: !4038)
!4107 = !DILocation(line: 1129, column: 5, scope: !4038)
!4108 = !DILocation(line: 1130, column: 1, scope: !4038)
!4109 = !DILocation(line: 1130, column: 1, scope: !4038, atomGroup: 23, atomRank: 1)
!4110 = distinct !DISubprogram(name: "BtlObj_UploadAlphaTable", scope: !238, file: !238, line: 1193, type: !399, scopeLine: 1193, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4111, keyInstructions: true)
!4111 = !{!4112, !4116, !4117}
!4112 = !DILocalVariable(name: "table", scope: !4110, file: !238, line: 1194, type: !4113)
!4113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 2048, elements: !4114)
!4114 = !{!4115}
!4115 = !DISubrange(count: 256)
!4116 = !DILocalVariable(name: "node", scope: !4110, file: !238, line: 1195, type: !5)
!4117 = !DILocalVariable(name: "obj", scope: !4110, file: !238, line: 1196, type: !389)
!4118 = distinct !DIAssignID()
!4119 = !DILocation(line: 0, scope: !4110)
!4120 = !DILocation(line: 1194, column: 5, scope: !4110)
!4121 = !DILocation(line: 1198, column: 5, scope: !4110)
!4122 = !DILocation(line: 440, column: 13, scope: !414, inlinedAt: !4123)
!4123 = distinct !DILocation(line: 445, column: 13, scope: !448, inlinedAt: !4124)
!4124 = distinct !DILocation(line: 1199, column: 60, scope: !4110)
!4125 = !DILocation(line: 440, column: 12, scope: !414, inlinedAt: !4123, atomGroup: 1, atomRank: 2)
!4126 = !DILocation(line: 445, column: 32, scope: !448, inlinedAt: !4124, atomGroup: 1, atomRank: 2)
!4127 = !DILocation(line: 1199, column: 47, scope: !4110, atomGroup: 1, atomRank: 3)
!4128 = !DILocation(line: 1199, column: 88, scope: !4129, atomGroup: 1366, atomRank: 1)
!4129 = distinct !DILexicalBlock(scope: !4110, file: !238, line: 1199, column: 5)
!4130 = !DILocation(line: 1199, column: 5, scope: !4110, atomGroup: 1367, atomRank: 1)
!4131 = !DILocation(line: 1201, column: 22, scope: !4132, atomGroup: 4, atomRank: 2)
!4132 = distinct !DILexicalBlock(scope: !4129, file: !238, line: 1200, column: 74)
!4133 = !DILocation(line: 1202, column: 18, scope: !4134)
!4134 = distinct !DILexicalBlock(scope: !4132, file: !238, line: 1202, column: 13)
!4135 = !DILocation(line: 1202, column: 24, scope: !4134, atomGroup: 5, atomRank: 2)
!4136 = !DILocation(line: 1202, column: 29, scope: !4134, atomGroup: 5, atomRank: 1)
!4137 = !DILocation(line: 1202, column: 37, scope: !4134)
!4138 = !DILocation(line: 1202, column: 44, scope: !4134, atomGroup: 6, atomRank: 2)
!4139 = !DILocation(line: 1202, column: 29, scope: !4134, atomGroup: 6, atomRank: 1)
!4140 = !DILocation(line: 1203, column: 40, scope: !4141)
!4141 = distinct !DILexicalBlock(scope: !4134, file: !238, line: 1202, column: 50)
!4142 = !DILocation(line: 1203, column: 13, scope: !4141)
!4143 = !DILocation(line: 1204, column: 9, scope: !4141)
!4144 = !DILocation(line: 1200, column: 47, scope: !4129, atomGroup: 7, atomRank: 3)
!4145 = !DILocation(line: 1199, column: 88, scope: !4129, atomGroup: 2, atomRank: 1)
!4146 = !DILocation(line: 1199, column: 5, scope: !4110, atomGroup: 3, atomRank: 1)
!4147 = distinct !{!4147, !4148, !4149}
!4148 = !DILocation(line: 1199, column: 5, scope: !4110)
!4149 = !DILocation(line: 1205, column: 5, scope: !4110)
!4150 = !DILocation(line: 1206, column: 5, scope: !4110)
!4151 = !DILocation(line: 1207, column: 1, scope: !4110)
!4152 = !DILocation(line: 1207, column: 1, scope: !4110, atomGroup: 9, atomRank: 1)
!4153 = distinct !DISubprogram(name: "BtlObj_FillAlphaRow", scope: !238, file: !238, line: 1133, type: !4154, scopeLine: 1133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4156, keyInstructions: true)
!4154 = !DISubroutineType(types: !4155)
!4155 = !{null, !1464, !241}
!4156 = !{!4157, !4158, !4159, !4160, !4161, !4162, !4163, !4165, !4169, !4170}
!4157 = !DILocalVariable(name: "table", arg: 1, scope: !4153, file: !238, line: 1133, type: !1464)
!4158 = !DILocalVariable(name: "obj", arg: 2, scope: !4153, file: !238, line: 1133, type: !241)
!4159 = !DILocalVariable(name: "state", scope: !4153, file: !238, line: 1134, type: !2988)
!4160 = !DILocalVariable(name: "row", scope: !4153, file: !238, line: 1135, type: !19)
!4161 = !DILocalVariable(name: "i", scope: !4153, file: !238, line: 1136, type: !19)
!4162 = !DILocalVariable(name: "appearance", scope: !4153, file: !238, line: 1137, type: !389)
!4163 = !DILocalVariable(name: "source", scope: !4164, file: !238, line: 1139, type: !389)
!4164 = distinct !DILexicalBlock(scope: !4153, file: !238, line: 1139, column: 5)
!4165 = !DILocalVariable(name: "value", scope: !4166, file: !238, line: 1148, type: !79)
!4166 = distinct !DILexicalBlock(scope: !4167, file: !238, line: 1147, column: 40)
!4167 = distinct !DILexicalBlock(scope: !4168, file: !238, line: 1147, column: 16)
!4168 = distinct !DILexicalBlock(scope: !4153, file: !238, line: 1143, column: 9)
!4169 = !DILocalVariable(name: "alpha", scope: !4166, file: !238, line: 1149, type: !39)
!4170 = !DILocalVariable(name: "alpha", scope: !4171, file: !238, line: 1157, type: !39)
!4171 = distinct !DILexicalBlock(scope: !4172, file: !238, line: 1156, column: 41)
!4172 = distinct !DILexicalBlock(scope: !4167, file: !238, line: 1156, column: 16)
!4173 = distinct !DIAssignID()
!4174 = !DILocation(line: 0, scope: !4166)
!4175 = !DILocation(line: 0, scope: !4153)
!4176 = !DILocation(line: 1134, column: 48, scope: !4153, atomGroup: 1, atomRank: 3)
!4177 = !DILocation(line: 1134, column: 42, scope: !4153, atomGroup: 1, atomRank: 2)
!4178 = !DILocation(line: 1135, column: 24, scope: !4153)
!4179 = !DILocation(line: 1135, column: 31, scope: !4153)
!4180 = !DILocation(line: 1135, column: 40, scope: !4153, atomGroup: 2, atomRank: 2)
!4181 = !DILocation(line: 1139, column: 83, scope: !4164, atomGroup: 4, atomRank: 3)
!4182 = !DILocation(line: 1139, column: 83, scope: !4164, atomGroup: 4, atomRank: 2)
!4183 = !DILocation(line: 0, scope: !4164)
!4184 = !DILocation(line: 1140, column: 9, scope: !4185, atomGroup: 5, atomRank: 2)
!4185 = distinct !DILexicalBlock(scope: !4164, file: !238, line: 1140, column: 9)
!4186 = !DILocation(line: 1140, column: 9, scope: !4185, atomGroup: 5, atomRank: 1)
!4187 = !DILocation(line: 1143, column: 16, scope: !4168)
!4188 = !DILocation(line: 1143, column: 22, scope: !4168)
!4189 = !DILocation(line: 1143, column: 22, scope: !4168, atomGroup: 8, atomRank: 2)
!4190 = !DILocation(line: 1143, column: 22, scope: !4168, atomGroup: 8, atomRank: 1)
!4191 = !DILocation(line: 1144, column: 9, scope: !4192)
!4192 = distinct !DILexicalBlock(scope: !4168, file: !238, line: 1143, column: 33)
!4193 = !DILocation(line: 1145, column: 13, scope: !4194)
!4194 = distinct !DILexicalBlock(scope: !4195, file: !238, line: 1144, column: 34)
!4195 = distinct !DILexicalBlock(scope: !4192, file: !238, line: 1144, column: 9)
!4196 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 12, atomRank: 1)
!4197 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1142, atomRank: 1)
!4198 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1146, atomRank: 1)
!4199 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1150, atomRank: 1)
!4200 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1154, atomRank: 1)
!4201 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1158, atomRank: 1)
!4202 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1162, atomRank: 1)
!4203 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1166, atomRank: 1)
!4204 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1170, atomRank: 1)
!4205 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1174, atomRank: 1)
!4206 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1178, atomRank: 1)
!4207 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1182, atomRank: 1)
!4208 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1186, atomRank: 1)
!4209 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1190, atomRank: 1)
!4210 = !DILocation(line: 1145, column: 28, scope: !4194, atomGroup: 1194, atomRank: 1)
!4211 = !DILocation(line: 1167, column: 1, scope: !4153, atomGroup: 37, atomRank: 1)
!4212 = !DILocation(line: 1147, column: 29, scope: !4167)
!4213 = !DILocation(line: 1147, column: 29, scope: !4167, atomGroup: 15, atomRank: 2)
!4214 = !DILocation(line: 1147, column: 29, scope: !4167, atomGroup: 15, atomRank: 1)
!4215 = !DILocation(line: 1148, column: 9, scope: !4166)
!4216 = !DILocation(line: 1151, column: 9, scope: !4166)
!4217 = !DILocation(line: 1152, column: 29, scope: !4166)
!4218 = !DILocation(line: 1152, column: 31, scope: !4166, atomGroup: 16, atomRank: 4)
!4219 = !DILocation(line: 1152, column: 17, scope: !4166, atomGroup: 16, atomRank: 3)
!4220 = !DILocation(line: 1152, column: 17, scope: !4166, atomGroup: 16, atomRank: 2)
!4221 = !DILocation(line: 1153, column: 9, scope: !4166, atomGroup: 1137, atomRank: 1)
!4222 = !DILocation(line: 1154, column: 13, scope: !4223)
!4223 = distinct !DILexicalBlock(scope: !4224, file: !238, line: 1153, column: 34)
!4224 = distinct !DILexicalBlock(scope: !4166, file: !238, line: 1153, column: 9)
!4225 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 20, atomRank: 1)
!4226 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1198, atomRank: 1)
!4227 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1202, atomRank: 1)
!4228 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1206, atomRank: 1)
!4229 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1210, atomRank: 1)
!4230 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1214, atomRank: 1)
!4231 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1218, atomRank: 1)
!4232 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1222, atomRank: 1)
!4233 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1226, atomRank: 1)
!4234 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1230, atomRank: 1)
!4235 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1234, atomRank: 1)
!4236 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1238, atomRank: 1)
!4237 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1242, atomRank: 1)
!4238 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1246, atomRank: 1)
!4239 = !DILocation(line: 1154, column: 28, scope: !4223, atomGroup: 1250, atomRank: 1)
!4240 = !DILocation(line: 1156, column: 5, scope: !4167)
!4241 = !DILocation(line: 1156, column: 5, scope: !4166)
!4242 = !DILocation(line: 1156, column: 29, scope: !4172)
!4243 = !DILocation(line: 1156, column: 29, scope: !4172, atomGroup: 23, atomRank: 2)
!4244 = !DILocation(line: 1156, column: 29, scope: !4172, atomGroup: 23, atomRank: 1)
!4245 = !DILocation(line: 1163, column: 9, scope: !4246, atomGroup: 1141, atomRank: 1)
!4246 = distinct !DILexicalBlock(scope: !4172, file: !238, line: 1162, column: 12)
!4247 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 34, atomRank: 2)
!4248 = distinct !DILexicalBlock(scope: !4249, file: !238, line: 1163, column: 34)
!4249 = distinct !DILexicalBlock(scope: !4246, file: !238, line: 1163, column: 9)
!4250 = !DILocation(line: 1164, column: 13, scope: !4248)
!4251 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 34, atomRank: 1)
!4252 = !DILocation(line: 1164, column: 30, scope: !4248)
!4253 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1310, atomRank: 2)
!4254 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1310, atomRank: 1)
!4255 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1314, atomRank: 2)
!4256 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1314, atomRank: 1)
!4257 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1318, atomRank: 2)
!4258 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1318, atomRank: 1)
!4259 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1322, atomRank: 2)
!4260 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1322, atomRank: 1)
!4261 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1326, atomRank: 2)
!4262 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1326, atomRank: 1)
!4263 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1330, atomRank: 2)
!4264 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1330, atomRank: 1)
!4265 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1334, atomRank: 2)
!4266 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1334, atomRank: 1)
!4267 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1338, atomRank: 2)
!4268 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1338, atomRank: 1)
!4269 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1342, atomRank: 2)
!4270 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1342, atomRank: 1)
!4271 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1346, atomRank: 2)
!4272 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1346, atomRank: 1)
!4273 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1350, atomRank: 2)
!4274 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1350, atomRank: 1)
!4275 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1354, atomRank: 2)
!4276 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1354, atomRank: 1)
!4277 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1358, atomRank: 2)
!4278 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1358, atomRank: 1)
!4279 = !DILocation(line: 1164, column: 30, scope: !4248, atomGroup: 1362, atomRank: 2)
!4280 = !DILocation(line: 1164, column: 28, scope: !4248, atomGroup: 1362, atomRank: 1)
!4281 = !DILocation(line: 1157, column: 32, scope: !4171)
!4282 = !DILocation(line: 1157, column: 32, scope: !4171, atomGroup: 24, atomRank: 4)
!4283 = !DILocation(line: 1157, column: 20, scope: !4171, atomGroup: 24, atomRank: 3)
!4284 = !DILocation(line: 1157, column: 20, scope: !4171, atomGroup: 24, atomRank: 2)
!4285 = !DILocation(line: 0, scope: !4171)
!4286 = !DILocation(line: 1159, column: 9, scope: !4171, atomGroup: 1139, atomRank: 1)
!4287 = !DILocation(line: 1160, column: 13, scope: !4288)
!4288 = distinct !DILexicalBlock(scope: !4289, file: !238, line: 1159, column: 34)
!4289 = distinct !DILexicalBlock(scope: !4171, file: !238, line: 1159, column: 9)
!4290 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 28, atomRank: 1)
!4291 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1254, atomRank: 1)
!4292 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1258, atomRank: 1)
!4293 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1262, atomRank: 1)
!4294 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1266, atomRank: 1)
!4295 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1270, atomRank: 1)
!4296 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1274, atomRank: 1)
!4297 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1278, atomRank: 1)
!4298 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1282, atomRank: 1)
!4299 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1286, atomRank: 1)
!4300 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1290, atomRank: 1)
!4301 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1294, atomRank: 1)
!4302 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1298, atomRank: 1)
!4303 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1302, atomRank: 1)
!4304 = !DILocation(line: 1160, column: 28, scope: !4288, atomGroup: 1306, atomRank: 1)
!4305 = !DISubprogram(name: "Port_StoryGenkiRenderSource", scope: !238, file: !238, line: 1139, type: !3782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4306 = !DISubprogram(name: "BtlObjFade_Get", scope: !238, file: !238, line: 89, type: !4307, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4307 = !DISubroutineType(types: !4308)
!4308 = !{null, !241, !714}
!4309 = !DISubprogram(name: "ObjOutline_Init", scope: !238, file: !238, line: 97, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4310 = !DISubprogram(name: "ObjGlow_Init", scope: !238, file: !238, line: 100, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4311 = !DISubprogram(name: "GfxAlphaKey_Init", scope: !238, file: !238, line: 105, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4312 = !DISubprogram(name: "ObjOutline_Term", scope: !238, file: !238, line: 98, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4313 = !DISubprogram(name: "ObjGlow_Term", scope: !238, file: !238, line: 101, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4314 = !DISubprogram(name: "GfxAlphaKey_Term", scope: !238, file: !238, line: 106, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4315 = distinct !DISubprogram(name: "BtlObj_BeginDraw", scope: !238, file: !238, line: 1184, type: !399, scopeLine: 1184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4316 = !DILocation(line: 1185, column: 5, scope: !4315)
!4317 = !DILocation(line: 1186, column: 5, scope: !4315)
!4318 = !DILocation(line: 1187, column: 5, scope: !4315)
!4319 = !DILocation(line: 1188, column: 5, scope: !4315)
!4320 = !DILocation(line: 1189, column: 5, scope: !4315)
!4321 = !DILocation(line: 1190, column: 1, scope: !4315, atomGroup: 1, atomRank: 1)
!4322 = !DISubprogram(name: "Dma_AddScissor", scope: !4323, file: !4323, line: 149, type: !4324, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4323 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!4324 = !DISubroutineType(types: !4325)
!4325 = !{null, !19, !19, !19, !19}
!4326 = !DISubprogram(name: "GfxPost_CopyAlphaToDepth", scope: !238, file: !238, line: 104, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4327 = !DISubprogram(name: "GfxAlphaKey_Draw", scope: !238, file: !238, line: 107, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4328 = !DISubprogram(name: "ObjOutline_Draw", scope: !238, file: !238, line: 99, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4329 = !DISubprogram(name: "ObjGlow_Draw", scope: !238, file: !238, line: 103, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4330 = !DISubprogram(name: "ObjGlow_SetAlphaTable", scope: !238, file: !238, line: 102, type: !4331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4331 = !DISubroutineType(types: !4332)
!4332 = !{null, !1464}
!4333 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !4334)
!4334 = distinct !DILocation(line: 1211, column: 40, scope: !1876)
!4335 = !DILocation(line: 614, column: 26, scope: !1707, inlinedAt: !4334, atomGroup: 1, atomRank: 3)
!4336 = !DILocation(line: 614, column: 12, scope: !1707, inlinedAt: !4334, atomGroup: 1, atomRank: 2)
!4337 = !DILocation(line: 1211, column: 58, scope: !1876)
!4338 = !DILocation(line: 1211, column: 40, scope: !1876, atomGroup: 1, atomRank: 2)
!4339 = !DILocation(line: 0, scope: !1876)
!4340 = !DILocation(line: 1215, column: 21, scope: !1890)
!4341 = !DILocation(line: 1215, column: 27, scope: !1890)
!4342 = !DILocation(line: 1215, column: 27, scope: !1890, atomGroup: 5, atomRank: 2)
!4343 = !DILocation(line: 1215, column: 13, scope: !1890, atomGroup: 5, atomRank: 1)
!4344 = !DILocation(line: 1216, column: 25, scope: !1897, atomGroup: 6, atomRank: 2)
!4345 = !DILocation(line: 1216, column: 25, scope: !1897, atomGroup: 6, atomRank: 1)
!4346 = !DILocation(line: 1217, column: 20, scope: !1897, atomGroup: 7, atomRank: 2)
!4347 = !DILocation(line: 1217, column: 13, scope: !1897, atomGroup: 7, atomRank: 1)
!4348 = !DILocation(line: 1219, column: 13, scope: !1891, atomGroup: 8, atomRank: 2)
!4349 = !DILocation(line: 1215, column: 27, scope: !1890, atomGroup: 274, atomRank: 2)
!4350 = !DILocation(line: 1215, column: 13, scope: !1890, atomGroup: 274, atomRank: 1)
!4351 = !DILocation(line: 1222, column: 1, scope: !1876, atomGroup: 12, atomRank: 1)
!4352 = distinct !DISubprogram(name: "BtlRes_AllocSlot", scope: !238, file: !238, line: 1225, type: !1877, scopeLine: 1225, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4353, keyInstructions: true)
!4353 = !{!4354, !4355}
!4354 = !DILocalVariable(name: "slot", scope: !4352, file: !238, line: 1226, type: !319)
!4355 = !DILocalVariable(name: "i", scope: !4352, file: !238, line: 1227, type: !19)
!4356 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !4357)
!4357 = distinct !DILocation(line: 1226, column: 40, scope: !4352)
!4358 = !DILocation(line: 614, column: 26, scope: !1707, inlinedAt: !4357, atomGroup: 1, atomRank: 3)
!4359 = !DILocation(line: 0, scope: !4352)
!4360 = !DILocation(line: 1230, column: 21, scope: !4361)
!4361 = distinct !DILexicalBlock(scope: !4362, file: !238, line: 1230, column: 13)
!4362 = distinct !DILexicalBlock(scope: !4363, file: !238, line: 1229, column: 30)
!4363 = distinct !DILexicalBlock(scope: !4352, file: !238, line: 1229, column: 5)
!4364 = !DILocation(line: 1230, column: 27, scope: !4361)
!4365 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 5, atomRank: 2)
!4366 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 5, atomRank: 1)
!4367 = !DILocation(line: 1231, column: 25, scope: !4368, atomGroup: 6, atomRank: 2)
!4368 = distinct !DILexicalBlock(scope: !4361, file: !238, line: 1230, column: 33)
!4369 = !DILocation(line: 1231, column: 25, scope: !4368, atomGroup: 6, atomRank: 1)
!4370 = !DILocation(line: 1232, column: 20, scope: !4368, atomGroup: 7, atomRank: 2)
!4371 = !DILocation(line: 1232, column: 13, scope: !4368, atomGroup: 7, atomRank: 1)
!4372 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 8, atomRank: 2)
!4373 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 312, atomRank: 2)
!4374 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 312, atomRank: 1)
!4375 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 313, atomRank: 2)
!4376 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 317, atomRank: 2)
!4377 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 317, atomRank: 1)
!4378 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 318, atomRank: 2)
!4379 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 322, atomRank: 2)
!4380 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 322, atomRank: 1)
!4381 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 323, atomRank: 2)
!4382 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 327, atomRank: 2)
!4383 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 327, atomRank: 1)
!4384 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 328, atomRank: 2)
!4385 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 332, atomRank: 2)
!4386 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 332, atomRank: 1)
!4387 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 333, atomRank: 2)
!4388 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 337, atomRank: 2)
!4389 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 337, atomRank: 1)
!4390 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 338, atomRank: 2)
!4391 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 342, atomRank: 2)
!4392 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 342, atomRank: 1)
!4393 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 343, atomRank: 2)
!4394 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 347, atomRank: 2)
!4395 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 347, atomRank: 1)
!4396 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 348, atomRank: 2)
!4397 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 352, atomRank: 2)
!4398 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 352, atomRank: 1)
!4399 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 353, atomRank: 2)
!4400 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 357, atomRank: 2)
!4401 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 357, atomRank: 1)
!4402 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 358, atomRank: 2)
!4403 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 362, atomRank: 2)
!4404 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 362, atomRank: 1)
!4405 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 363, atomRank: 2)
!4406 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 367, atomRank: 2)
!4407 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 367, atomRank: 1)
!4408 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 368, atomRank: 2)
!4409 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 372, atomRank: 2)
!4410 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 372, atomRank: 1)
!4411 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 373, atomRank: 2)
!4412 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 377, atomRank: 2)
!4413 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 377, atomRank: 1)
!4414 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 378, atomRank: 2)
!4415 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 382, atomRank: 2)
!4416 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 382, atomRank: 1)
!4417 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 383, atomRank: 2)
!4418 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 387, atomRank: 2)
!4419 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 387, atomRank: 1)
!4420 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 388, atomRank: 2)
!4421 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 392, atomRank: 2)
!4422 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 392, atomRank: 1)
!4423 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 393, atomRank: 2)
!4424 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 397, atomRank: 2)
!4425 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 397, atomRank: 1)
!4426 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 398, atomRank: 2)
!4427 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 402, atomRank: 2)
!4428 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 402, atomRank: 1)
!4429 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 403, atomRank: 2)
!4430 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 407, atomRank: 2)
!4431 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 407, atomRank: 1)
!4432 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 408, atomRank: 2)
!4433 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 412, atomRank: 2)
!4434 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 412, atomRank: 1)
!4435 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 413, atomRank: 2)
!4436 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 417, atomRank: 2)
!4437 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 417, atomRank: 1)
!4438 = !DILocation(line: 1234, column: 13, scope: !4362, atomGroup: 418, atomRank: 2)
!4439 = !DILocation(line: 1230, column: 27, scope: !4361, atomGroup: 422, atomRank: 2)
!4440 = !DILocation(line: 1230, column: 13, scope: !4361, atomGroup: 422, atomRank: 1)
!4441 = !DILocation(line: 1237, column: 1, scope: !4352, atomGroup: 12, atomRank: 1)
!4442 = distinct !DISubprogram(name: "BtlRes_FindSlot", scope: !238, file: !238, line: 1240, type: !1684, scopeLine: 1240, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4443, keyInstructions: true)
!4443 = !{!4444, !4445, !4446}
!4444 = !DILocalVariable(name: "number", arg: 1, scope: !4442, file: !238, line: 1240, type: !19)
!4445 = !DILocalVariable(name: "slot", scope: !4442, file: !238, line: 1241, type: !319)
!4446 = !DILocalVariable(name: "i", scope: !4442, file: !238, line: 1242, type: !19)
!4447 = !DILocation(line: 0, scope: !4442)
!4448 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !4449)
!4449 = distinct !DILocation(line: 1241, column: 40, scope: !4442)
!4450 = !DILocation(line: 614, column: 26, scope: !1707, inlinedAt: !4449, atomGroup: 1, atomRank: 3)
!4451 = !DILocation(line: 1245, column: 19, scope: !4452)
!4452 = distinct !DILexicalBlock(scope: !4453, file: !238, line: 1245, column: 13)
!4453 = distinct !DILexicalBlock(scope: !4454, file: !238, line: 1244, column: 30)
!4454 = distinct !DILexicalBlock(scope: !4442, file: !238, line: 1244, column: 5)
!4455 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 5, atomRank: 2)
!4456 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 5, atomRank: 1)
!4457 = !DILocation(line: 1246, column: 20, scope: !4458, atomGroup: 6, atomRank: 2)
!4458 = distinct !DILexicalBlock(scope: !4452, file: !238, line: 1245, column: 37)
!4459 = !DILocation(line: 1246, column: 13, scope: !4458, atomGroup: 6, atomRank: 1)
!4460 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 7, atomRank: 2)
!4461 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 606, atomRank: 2)
!4462 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 606, atomRank: 1)
!4463 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 607, atomRank: 2)
!4464 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 611, atomRank: 2)
!4465 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 611, atomRank: 1)
!4466 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 612, atomRank: 2)
!4467 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 616, atomRank: 2)
!4468 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 616, atomRank: 1)
!4469 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 617, atomRank: 2)
!4470 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 621, atomRank: 2)
!4471 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 621, atomRank: 1)
!4472 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 622, atomRank: 2)
!4473 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 626, atomRank: 2)
!4474 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 626, atomRank: 1)
!4475 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 627, atomRank: 2)
!4476 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 631, atomRank: 2)
!4477 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 631, atomRank: 1)
!4478 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 632, atomRank: 2)
!4479 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 636, atomRank: 2)
!4480 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 636, atomRank: 1)
!4481 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 637, atomRank: 2)
!4482 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 641, atomRank: 2)
!4483 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 641, atomRank: 1)
!4484 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 642, atomRank: 2)
!4485 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 646, atomRank: 2)
!4486 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 646, atomRank: 1)
!4487 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 647, atomRank: 2)
!4488 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 651, atomRank: 2)
!4489 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 651, atomRank: 1)
!4490 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 652, atomRank: 2)
!4491 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 656, atomRank: 2)
!4492 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 656, atomRank: 1)
!4493 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 657, atomRank: 2)
!4494 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 661, atomRank: 2)
!4495 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 661, atomRank: 1)
!4496 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 662, atomRank: 2)
!4497 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 666, atomRank: 2)
!4498 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 666, atomRank: 1)
!4499 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 667, atomRank: 2)
!4500 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 671, atomRank: 2)
!4501 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 671, atomRank: 1)
!4502 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 672, atomRank: 2)
!4503 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 676, atomRank: 2)
!4504 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 676, atomRank: 1)
!4505 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 677, atomRank: 2)
!4506 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 681, atomRank: 2)
!4507 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 681, atomRank: 1)
!4508 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 682, atomRank: 2)
!4509 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 686, atomRank: 2)
!4510 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 686, atomRank: 1)
!4511 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 687, atomRank: 2)
!4512 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 691, atomRank: 2)
!4513 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 691, atomRank: 1)
!4514 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 692, atomRank: 2)
!4515 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 696, atomRank: 2)
!4516 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 696, atomRank: 1)
!4517 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 697, atomRank: 2)
!4518 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 701, atomRank: 2)
!4519 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 701, atomRank: 1)
!4520 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 702, atomRank: 2)
!4521 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 706, atomRank: 2)
!4522 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 706, atomRank: 1)
!4523 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 707, atomRank: 2)
!4524 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 711, atomRank: 2)
!4525 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 711, atomRank: 1)
!4526 = !DILocation(line: 1248, column: 13, scope: !4453, atomGroup: 712, atomRank: 2)
!4527 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 716, atomRank: 2)
!4528 = !DILocation(line: 1245, column: 26, scope: !4452, atomGroup: 716, atomRank: 1)
!4529 = !DILocation(line: 1251, column: 1, scope: !4442, atomGroup: 11, atomRank: 1)
!4530 = !DILocation(line: 0, scope: !2190)
!4531 = !DILocation(line: 1255, column: 21, scope: !2190, atomGroup: 1, atomRank: 2)
!4532 = !DILocation(line: 1255, column: 14, scope: !2190, atomGroup: 1, atomRank: 1)
!4533 = !DILocation(line: 1256, column: 22, scope: !2190)
!4534 = !DILocation(line: 1256, column: 22, scope: !2190, atomGroup: 2, atomRank: 2)
!4535 = !DILocation(line: 1256, column: 10, scope: !2190)
!4536 = !DILocation(line: 1256, column: 15, scope: !2190, atomGroup: 2, atomRank: 1)
!4537 = !DILocation(line: 1257, column: 20, scope: !2190)
!4538 = !DILocation(line: 1257, column: 20, scope: !2190, atomGroup: 3, atomRank: 2)
!4539 = !DILocation(line: 1257, column: 10, scope: !2190)
!4540 = !DILocation(line: 1257, column: 13, scope: !2190, atomGroup: 3, atomRank: 1)
!4541 = !DILocation(line: 1258, column: 1, scope: !2190, atomGroup: 4, atomRank: 1)
!4542 = !DILocation(line: 0, scope: !2176)
!4543 = !DILocation(line: 1264, column: 18, scope: !2176, atomGroup: 1, atomRank: 2)
!4544 = !DILocation(line: 1265, column: 19, scope: !2176)
!4545 = !DILocation(line: 1265, column: 19, scope: !2176, atomGroup: 2, atomRank: 2)
!4546 = !DILocation(line: 1266, column: 17, scope: !2176)
!4547 = !DILocation(line: 1266, column: 17, scope: !2176, atomGroup: 3, atomRank: 2)
!4548 = !DILocation(line: 0, scope: !2190, inlinedAt: !4549)
!4549 = distinct !DILocation(line: 1267, column: 5, scope: !2176)
!4550 = !DILocation(line: 1255, column: 21, scope: !2190, inlinedAt: !4549, atomGroup: 1, atomRank: 2)
!4551 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !4549, atomGroup: 1, atomRank: 1)
!4552 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !4549)
!4553 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !4549, atomGroup: 2, atomRank: 2)
!4554 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !4549, atomGroup: 2, atomRank: 1)
!4555 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !4549)
!4556 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !4549, atomGroup: 3, atomRank: 2)
!4557 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !4549, atomGroup: 3, atomRank: 1)
!4558 = !DILocation(line: 1268, column: 12, scope: !2176, atomGroup: 4, atomRank: 1)
!4559 = !DILocation(line: 1269, column: 13, scope: !2176, atomGroup: 5, atomRank: 1)
!4560 = !DILocation(line: 1270, column: 11, scope: !2176, atomGroup: 6, atomRank: 1)
!4561 = !DILocation(line: 1271, column: 1, scope: !2176, atomGroup: 7, atomRank: 1)
!4562 = !DILocation(line: 0, scope: !1919)
!4563 = !DILocation(line: 1275, column: 12, scope: !1928, atomGroup: 1, atomRank: 2)
!4564 = !DILocation(line: 1275, column: 12, scope: !1928, atomGroup: 1, atomRank: 1)
!4565 = !DILocation(line: 1276, column: 15, scope: !1931)
!4566 = !DILocation(line: 1276, column: 18, scope: !1931, atomGroup: 2, atomRank: 1)
!4567 = !DILocation(line: 1277, column: 22, scope: !1931, atomGroup: 3, atomRank: 2)
!4568 = !DILocation(line: 1278, column: 5, scope: !1931)
!4569 = !DILocation(line: 1278, column: 19, scope: !1936, atomGroup: 4, atomRank: 2)
!4570 = !DILocation(line: 1278, column: 19, scope: !1936, atomGroup: 4, atomRank: 1)
!4571 = !DILocation(line: 1279, column: 15, scope: !1939)
!4572 = !DILocation(line: 1279, column: 20, scope: !1939, atomGroup: 5, atomRank: 1)
!4573 = !DILocation(line: 1281, column: 5, scope: !1939)
!4574 = !DILocation(line: 0, scope: !1928)
!4575 = !DILocation(line: 1282, column: 1, scope: !1919, atomGroup: 7, atomRank: 1)
!4576 = !DISubprogram(name: "File_GetSize", scope: !4577, file: !4577, line: 114, type: !525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4577 = !DIFile(filename: "include/sys/file.h", directory: "/src")
!4578 = !DILocation(line: 0, scope: !1909)
!4579 = !DILocation(line: 0, scope: !1919, inlinedAt: !4580)
!4580 = distinct !DILocation(line: 1286, column: 5, scope: !1909)
!4581 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4580, atomGroup: 1, atomRank: 2)
!4582 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4580, atomGroup: 1, atomRank: 1)
!4583 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !4580)
!4584 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !4580, atomGroup: 2, atomRank: 1)
!4585 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !4580, atomGroup: 3, atomRank: 2)
!4586 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !4580)
!4587 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4580, atomGroup: 4, atomRank: 2)
!4588 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4580, atomGroup: 4, atomRank: 1)
!4589 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !4580)
!4590 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !4580, atomGroup: 5, atomRank: 1)
!4591 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !4580)
!4592 = !DILocation(line: 0, scope: !1928, inlinedAt: !4580)
!4593 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !4580, atomGroup: 7, atomRank: 1)
!4594 = !DILocation(line: 1287, column: 23, scope: !1909)
!4595 = !DILocation(line: 0, scope: !1919, inlinedAt: !4596)
!4596 = distinct !DILocation(line: 1287, column: 5, scope: !1909)
!4597 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4596, atomGroup: 1, atomRank: 2)
!4598 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4596, atomGroup: 1, atomRank: 1)
!4599 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !4596)
!4600 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !4596, atomGroup: 2, atomRank: 1)
!4601 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !4596, atomGroup: 3, atomRank: 2)
!4602 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !4596)
!4603 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4596, atomGroup: 4, atomRank: 2)
!4604 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4596, atomGroup: 4, atomRank: 1)
!4605 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !4596)
!4606 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !4596, atomGroup: 5, atomRank: 1)
!4607 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !4596)
!4608 = !DILocation(line: 0, scope: !1928, inlinedAt: !4596)
!4609 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !4596, atomGroup: 7, atomRank: 1)
!4610 = !DILocation(line: 1288, column: 23, scope: !1909)
!4611 = !DILocation(line: 0, scope: !1919, inlinedAt: !4612)
!4612 = distinct !DILocation(line: 1288, column: 5, scope: !1909)
!4613 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4612, atomGroup: 1, atomRank: 2)
!4614 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4612, atomGroup: 1, atomRank: 1)
!4615 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !4612)
!4616 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !4612, atomGroup: 2, atomRank: 1)
!4617 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !4612, atomGroup: 3, atomRank: 2)
!4618 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !4612)
!4619 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4612, atomGroup: 4, atomRank: 2)
!4620 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4612, atomGroup: 4, atomRank: 1)
!4621 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !4612)
!4622 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !4612, atomGroup: 5, atomRank: 1)
!4623 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !4612)
!4624 = !DILocation(line: 0, scope: !1928, inlinedAt: !4612)
!4625 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !4612, atomGroup: 7, atomRank: 1)
!4626 = !DILocation(line: 1289, column: 1, scope: !1909, atomGroup: 1, atomRank: 1)
!4627 = !DILocation(line: 0, scope: !2046)
!4628 = !DILocation(line: 1295, column: 15, scope: !2056)
!4629 = !DILocation(line: 1295, column: 19, scope: !2056, atomGroup: 2, atomRank: 2)
!4630 = !DILocation(line: 1295, column: 19, scope: !2056, atomGroup: 2, atomRank: 1)
!4631 = !DILocation(line: 1296, column: 19, scope: !2060)
!4632 = !DILocation(line: 1296, column: 9, scope: !2060)
!4633 = !DILocation(line: 1298, column: 19, scope: !2060, atomGroup: 4, atomRank: 1)
!4634 = !DILocation(line: 1299, column: 15, scope: !2060)
!4635 = !DILocation(line: 1299, column: 20, scope: !2060, atomGroup: 5, atomRank: 1)
!4636 = !DILocation(line: 1300, column: 15, scope: !2060)
!4637 = !DILocation(line: 1300, column: 18, scope: !2060, atomGroup: 6, atomRank: 1)
!4638 = !DILocation(line: 1301, column: 5, scope: !2060)
!4639 = !DILocation(line: 1302, column: 5, scope: !2046, atomGroup: 8, atomRank: 1)
!4640 = !DILocation(line: 0, scope: !2040)
!4641 = !DILocation(line: 1336, column: 18, scope: !2054, atomGroup: 1, atomRank: 2)
!4642 = !DILocation(line: 1336, column: 18, scope: !2054, atomGroup: 1, atomRank: 1)
!4643 = !DILocation(line: 0, scope: !2046, inlinedAt: !4644)
!4644 = distinct !DILocation(line: 1337, column: 9, scope: !2053)
!4645 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !4644)
!4646 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4644, atomGroup: 2, atomRank: 2)
!4647 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4644, atomGroup: 2, atomRank: 1)
!4648 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !4644)
!4649 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !4644)
!4650 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !4644, atomGroup: 4, atomRank: 1)
!4651 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !4644)
!4652 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !4644, atomGroup: 5, atomRank: 1)
!4653 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !4644)
!4654 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !4644, atomGroup: 6, atomRank: 1)
!4655 = !DILocation(line: 1338, column: 22, scope: !2068, atomGroup: 309, atomRank: 1)
!4656 = !DILocation(line: 1338, column: 19, scope: !2068)
!4657 = !DILocation(line: 1338, column: 22, scope: !2068, atomGroup: 2, atomRank: 2)
!4658 = !DILocation(line: 1338, column: 22, scope: !2068, atomGroup: 2, atomRank: 1)
!4659 = !DILocation(line: 1339, column: 25, scope: !2073, atomGroup: 3, atomRank: 2)
!4660 = !DILocation(line: 1339, column: 23, scope: !2073, atomGroup: 3, atomRank: 1)
!4661 = !DILocation(line: 1340, column: 9, scope: !2073)
!4662 = !DILocation(line: 1342, column: 19, scope: !4663)
!4663 = distinct !DILexicalBlock(scope: !4664, file: !238, line: 1342, column: 13)
!4664 = distinct !DILexicalBlock(scope: !2054, file: !238, line: 1341, column: 12)
!4665 = !DILocation(line: 1342, column: 22, scope: !4663, atomGroup: 4, atomRank: 2)
!4666 = !DILocation(line: 1342, column: 22, scope: !4663, atomGroup: 4, atomRank: 1)
!4667 = !DILocalVariable(name: "file", arg: 1, scope: !4668, file: !238, line: 1309, type: !1922)
!4668 = distinct !DISubprogram(name: "Port_ResFitFixedModel", scope: !238, file: !238, line: 1309, type: !2047, scopeLine: 1309, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4669, keyInstructions: true)
!4669 = !{!4667, !4670, !4671, !4672, !4673, !4674, !4675}
!4670 = !DILocalVariable(name: "res", scope: !4668, file: !238, line: 1310, type: !1689)
!4671 = !DILocalVariable(name: "i", scope: !4668, file: !238, line: 1311, type: !19)
!4672 = !DILocalVariable(name: "j", scope: !4668, file: !238, line: 1311, type: !19)
!4673 = !DILocalVariable(name: "room", scope: !4668, file: !238, line: 1311, type: !19)
!4674 = !DILocalVariable(name: "old", scope: !4668, file: !238, line: 1311, type: !97)
!4675 = !DILocalVariable(name: "replacement", scope: !4668, file: !238, line: 1311, type: !97)
!4676 = !DILocation(line: 0, scope: !4668, inlinedAt: !4677)
!4677 = distinct !DILocation(line: 1344, column: 17, scope: !4678)
!4678 = distinct !DILexicalBlock(scope: !4679, file: !238, line: 1344, column: 16)
!4679 = distinct !DILexicalBlock(scope: !4663, file: !238, line: 1342, column: 28)
!4680 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !4681)
!4681 = distinct !DILocation(line: 1310, column: 39, scope: !4668, inlinedAt: !4677)
!4682 = !DILocation(line: 1313, column: 38, scope: !4683, inlinedAt: !4677)
!4683 = distinct !DILexicalBlock(scope: !4684, file: !238, line: 1313, column: 24)
!4684 = distinct !DILexicalBlock(scope: !4668, file: !238, line: 1313, column: 5)
!4685 = !DILocation(line: 1313, column: 42, scope: !4683, inlinedAt: !4677, atomGroup: 5, atomRank: 2)
!4686 = !DILocation(line: 1313, column: 54, scope: !4683, inlinedAt: !4677, atomGroup: 5, atomRank: 1)
!4687 = !DILocation(line: 1313, column: 24, scope: !4683, inlinedAt: !4677)
!4688 = !DILocation(line: 1314, column: 18, scope: !4689, inlinedAt: !4677)
!4689 = distinct !DILexicalBlock(scope: !4690, file: !238, line: 1314, column: 12)
!4690 = distinct !DILexicalBlock(scope: !4683, file: !238, line: 1313, column: 70)
!4691 = !DILocation(line: 1314, column: 24, scope: !4689, inlinedAt: !4677)
!4692 = !DILocation(line: 1314, column: 22, scope: !4689, inlinedAt: !4677, atomGroup: 7, atomRank: 2)
!4693 = !DILocation(line: 1314, column: 22, scope: !4689, inlinedAt: !4677, atomGroup: 7, atomRank: 1)
!4694 = !DILocation(line: 1315, column: 26, scope: !4695, inlinedAt: !4677, atomGroup: 9, atomRank: 1)
!4695 = distinct !DILexicalBlock(scope: !4690, file: !238, line: 1315, column: 12)
!4696 = !DILocation(line: 1316, column: 25, scope: !4690, inlinedAt: !4677)
!4697 = !DILocation(line: 1316, column: 31, scope: !4690, inlinedAt: !4677, atomGroup: 12, atomRank: 2)
!4698 = !DILocation(line: 1317, column: 44, scope: !4690, inlinedAt: !4677, atomGroup: 13, atomRank: 3)
!4699 = !DILocation(line: 1317, column: 21, scope: !4690, inlinedAt: !4677, atomGroup: 13, atomRank: 2)
!4700 = !DILocation(line: 1318, column: 23, scope: !4701, inlinedAt: !4677, atomGroup: 14, atomRank: 2)
!4701 = distinct !DILexicalBlock(scope: !4690, file: !238, line: 1318, column: 12)
!4702 = !DILocation(line: 1318, column: 23, scope: !4701, inlinedAt: !4677, atomGroup: 14, atomRank: 1)
!4703 = !DILocation(line: 1318, column: 39, scope: !4701, inlinedAt: !4677, atomGroup: 15, atomRank: 3)
!4704 = !DILocation(line: 1318, column: 39, scope: !4701, inlinedAt: !4677, atomGroup: 15, atomRank: 2)
!4705 = !DILocation(line: 1318, column: 27, scope: !4701, inlinedAt: !4677)
!4706 = !DILocation(line: 0, scope: !4690, inlinedAt: !4677)
!4707 = !DILocation(line: 1319, column: 23, scope: !4708, inlinedAt: !4677, atomGroup: 16, atomRank: 2)
!4708 = distinct !DILexicalBlock(scope: !4690, file: !238, line: 1319, column: 12)
!4709 = !DILocation(line: 1319, column: 23, scope: !4708, inlinedAt: !4677, atomGroup: 16, atomRank: 1)
!4710 = !DILocation(line: 1320, column: 19, scope: !4690, inlinedAt: !4677, atomGroup: 18, atomRank: 2)
!4711 = !DILocation(line: 1323, column: 42, scope: !4712, inlinedAt: !4677)
!4712 = distinct !DILexicalBlock(scope: !4713, file: !238, line: 1323, column: 28)
!4713 = distinct !DILexicalBlock(scope: !4690, file: !238, line: 1323, column: 9)
!4714 = !DILocation(line: 1323, column: 45, scope: !4712, inlinedAt: !4677, atomGroup: 22, atomRank: 2)
!4715 = !DILocation(line: 1323, column: 45, scope: !4712, inlinedAt: !4677, atomGroup: 22, atomRank: 1)
!4716 = !DILocation(line: 1323, column: 68, scope: !4712, inlinedAt: !4677, atomGroup: 23, atomRank: 1)
!4717 = !DILocation(line: 1323, column: 51, scope: !4712, inlinedAt: !4677)
!4718 = !DILocation(line: 1323, column: 28, scope: !4712, inlinedAt: !4677)
!4719 = !DILocation(line: 1323, column: 45, scope: !4712, inlinedAt: !4677, atomGroup: 293, atomRank: 2)
!4720 = !DILocation(line: 1323, column: 45, scope: !4712, inlinedAt: !4677, atomGroup: 293, atomRank: 1)
!4721 = !DILocation(line: 1323, column: 68, scope: !4712, inlinedAt: !4677, atomGroup: 294, atomRank: 1)
!4722 = !DILocation(line: 1323, column: 45, scope: !4712, inlinedAt: !4677, atomGroup: 298, atomRank: 2)
!4723 = !DILocation(line: 1323, column: 45, scope: !4712, inlinedAt: !4677, atomGroup: 298, atomRank: 1)
!4724 = !DILocation(line: 1323, column: 68, scope: !4712, inlinedAt: !4677, atomGroup: 299, atomRank: 1)
!4725 = !DILocation(line: 1324, column: 50, scope: !4726, inlinedAt: !4677)
!4726 = distinct !DILexicalBlock(scope: !4727, file: !238, line: 1324, column: 28)
!4727 = distinct !DILexicalBlock(scope: !4690, file: !238, line: 1324, column: 9)
!4728 = !DILocation(line: 1324, column: 53, scope: !4726, inlinedAt: !4677, atomGroup: 29, atomRank: 2)
!4729 = !DILocation(line: 1324, column: 53, scope: !4726, inlinedAt: !4677, atomGroup: 29, atomRank: 1)
!4730 = !DILocation(line: 1324, column: 84, scope: !4726, inlinedAt: !4677, atomGroup: 30, atomRank: 1)
!4731 = !DILocation(line: 1324, column: 59, scope: !4726, inlinedAt: !4677)
!4732 = !DILocation(line: 1324, column: 28, scope: !4726, inlinedAt: !4677)
!4733 = !DILocation(line: 1324, column: 53, scope: !4726, inlinedAt: !4677, atomGroup: 303, atomRank: 2)
!4734 = !DILocation(line: 1324, column: 53, scope: !4726, inlinedAt: !4677, atomGroup: 303, atomRank: 1)
!4735 = !DILocation(line: 1324, column: 84, scope: !4726, inlinedAt: !4677, atomGroup: 304, atomRank: 1)
!4736 = !DILocation(line: 1325, column: 18, scope: !4690, inlinedAt: !4677, atomGroup: 33, atomRank: 1)
!4737 = !DILocation(line: 1325, column: 49, scope: !4690, inlinedAt: !4677, atomGroup: 34, atomRank: 1)
!4738 = !DILocation(line: 1326, column: 31, scope: !4690, inlinedAt: !4677, atomGroup: 35, atomRank: 1)
!4739 = !DILocation(line: 1327, column: 19, scope: !4690, inlinedAt: !4677)
!4740 = !DILocation(line: 1327, column: 9, scope: !4690, inlinedAt: !4677)
!4741 = !DILocation(line: 1346, column: 205, scope: !4679)
!4742 = !DILocation(line: 1346, column: 215, scope: !4679)
!4743 = !DILocation(line: 1328, column: 9, scope: !4690, inlinedAt: !4677, atomGroup: 36, atomRank: 1)
!4744 = !DILocation(line: 1313, column: 42, scope: !4683, inlinedAt: !4677, atomGroup: 285, atomRank: 2)
!4745 = !DILocation(line: 1313, column: 54, scope: !4683, inlinedAt: !4677, atomGroup: 285, atomRank: 1)
!4746 = !DILocation(line: 1313, column: 42, scope: !4683, inlinedAt: !4677, atomGroup: 289, atomRank: 2)
!4747 = !DILocation(line: 1313, column: 54, scope: !4683, inlinedAt: !4677, atomGroup: 289, atomRank: 1)
!4748 = !DILocation(line: 1346, column: 209, scope: !4679)
!4749 = !DILocation(line: 1346, column: 226, scope: !4679)
!4750 = !DILocation(line: 1346, column: 25, scope: !4679, atomGroup: 7, atomRank: 2)
!4751 = !DILocation(line: 1346, column: 23, scope: !4679, atomGroup: 7, atomRank: 1)
!4752 = !DILocation(line: 1347, column: 9, scope: !4679)
!4753 = !DILocation(line: 1349, column: 1, scope: !2040, atomGroup: 8, atomRank: 1)
!4754 = distinct !DISubprogram(name: "Port_ResCommitAll", scope: !238, file: !238, line: 1700, type: !399, scopeLine: 1700, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4755, keyInstructions: true)
!4755 = !{!4756}
!4756 = !DILocalVariable(name: "n", scope: !4754, file: !238, line: 1701, type: !19)
!4757 = !DILocation(line: 0, scope: !4754)
!4758 = !DILocation(line: 1704, column: 9, scope: !4759)
!4759 = distinct !DILexicalBlock(scope: !4760, file: !238, line: 1703, column: 34)
!4760 = distinct !DILexicalBlock(scope: !4754, file: !238, line: 1703, column: 5)
!4761 = !DILocation(line: 1706, column: 1, scope: !4754, atomGroup: 6, atomRank: 1)
!4762 = distinct !DISubprogram(name: "Port_ResReleaseOld", scope: !238, file: !238, line: 1684, type: !547, scopeLine: 1684, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4763, keyInstructions: true)
!4763 = !{!4764, !4765}
!4764 = !DILocalVariable(name: "number", arg: 1, scope: !4762, file: !238, line: 1684, type: !19)
!4765 = !DILocalVariable(name: "i", scope: !4762, file: !238, line: 1685, type: !19)
!4766 = !DILocation(line: 0, scope: !4762)
!4767 = !DILocation(line: 1687, column: 20, scope: !4768, atomGroup: 1, atomRank: 1)
!4768 = distinct !DILexicalBlock(scope: !4762, file: !238, line: 1687, column: 9)
!4769 = !DILocation(line: 1687, column: 43, scope: !4768)
!4770 = !DILocation(line: 1687, column: 43, scope: !4768, atomGroup: 3, atomRank: 2)
!4771 = !DILocation(line: 1687, column: 40, scope: !4768, atomGroup: 3, atomRank: 1)
!4772 = !DILocation(line: 1691, column: 37, scope: !4773)
!4773 = distinct !DILexicalBlock(scope: !4774, file: !238, line: 1691, column: 13)
!4774 = distinct !DILexicalBlock(scope: !4775, file: !238, line: 1690, column: 29)
!4775 = distinct !DILexicalBlock(scope: !4762, file: !238, line: 1690, column: 5)
!4776 = !DILocation(line: 1691, column: 41, scope: !4773, atomGroup: 8, atomRank: 2)
!4777 = !DILocation(line: 1691, column: 41, scope: !4773, atomGroup: 8, atomRank: 1)
!4778 = !DILocation(line: 1692, column: 82, scope: !4779)
!4779 = distinct !DILexicalBlock(scope: !4773, file: !238, line: 1691, column: 47)
!4780 = !DILocation(line: 1692, column: 140, scope: !4779)
!4781 = !DILocation(line: 1692, column: 13, scope: !4779)
!4782 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !4783)
!4783 = distinct !DILocation(line: 1694, column: 9, scope: !4774)
!4784 = !DILocation(line: 0, scope: !2046, inlinedAt: !4783)
!4785 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4783, atomGroup: 2, atomRank: 2)
!4786 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4783, atomGroup: 2, atomRank: 1)
!4787 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !4783)
!4788 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !4783)
!4789 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !4783, atomGroup: 4, atomRank: 1)
!4790 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !4783)
!4791 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !4783, atomGroup: 5, atomRank: 1)
!4792 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !4783, atomGroup: 6, atomRank: 1)
!4793 = !DILocation(line: 1301, column: 5, scope: !2060, inlinedAt: !4783)
!4794 = !DILocation(line: 1691, column: 13, scope: !4773)
!4795 = !DILocation(line: 1691, column: 41, scope: !4773, atomGroup: 829, atomRank: 2)
!4796 = !DILocation(line: 1691, column: 41, scope: !4773, atomGroup: 829, atomRank: 1)
!4797 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4783, atomGroup: 830, atomRank: 2)
!4798 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4783, atomGroup: 830, atomRank: 1)
!4799 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !4783, atomGroup: 831, atomRank: 1)
!4800 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !4783, atomGroup: 832, atomRank: 1)
!4801 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !4783, atomGroup: 833, atomRank: 1)
!4802 = !DILocation(line: 1691, column: 41, scope: !4773, atomGroup: 837, atomRank: 2)
!4803 = !DILocation(line: 1691, column: 41, scope: !4773, atomGroup: 837, atomRank: 1)
!4804 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4783, atomGroup: 838, atomRank: 2)
!4805 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4783, atomGroup: 838, atomRank: 1)
!4806 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !4783, atomGroup: 839, atomRank: 1)
!4807 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !4783, atomGroup: 840, atomRank: 1)
!4808 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !4783, atomGroup: 841, atomRank: 1)
!4809 = !DILocation(line: 1696, column: 1, scope: !4762, atomGroup: 11, atomRank: 1)
!4810 = distinct !DISubprogram(name: "BtlRes_Free", scope: !238, file: !238, line: 1470, type: !547, scopeLine: 1470, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4811, keyInstructions: true)
!4811 = !{!4812, !4813}
!4812 = !DILocalVariable(name: "number", arg: 1, scope: !4810, file: !238, line: 1470, type: !19)
!4813 = !DILocalVariable(name: "slot", scope: !4810, file: !238, line: 1471, type: !319)
!4814 = !DILocation(line: 0, scope: !4810)
!4815 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !4816)
!4816 = distinct !DILocation(line: 1473, column: 9, scope: !4817)
!4817 = distinct !DILexicalBlock(scope: !4810, file: !238, line: 1473, column: 9)
!4818 = !DILocation(line: 614, column: 26, scope: !1707, inlinedAt: !4816, atomGroup: 1, atomRank: 3)
!4819 = !DILocation(line: 614, column: 12, scope: !1707, inlinedAt: !4816, atomGroup: 1, atomRank: 2)
!4820 = !DILocation(line: 1473, column: 27, scope: !4817)
!4821 = !DILocation(line: 1473, column: 36, scope: !4817, atomGroup: 1, atomRank: 2)
!4822 = !DILocation(line: 1473, column: 41, scope: !4817, atomGroup: 1, atomRank: 1)
!4823 = !DILocation(line: 1476, column: 12, scope: !4810, atomGroup: 4, atomRank: 3)
!4824 = !DILocation(line: 1476, column: 12, scope: !4810, atomGroup: 4, atomRank: 2)
!4825 = !DILocation(line: 1477, column: 14, scope: !4826, atomGroup: 5, atomRank: 2)
!4826 = distinct !DILexicalBlock(scope: !4810, file: !238, line: 1477, column: 9)
!4827 = !DILocation(line: 1477, column: 14, scope: !4826, atomGroup: 5, atomRank: 1)
!4828 = !DILocation(line: 0, scope: !2046, inlinedAt: !4829)
!4829 = distinct !DILocation(line: 1478, column: 9, scope: !4830)
!4830 = distinct !DILexicalBlock(scope: !4826, file: !238, line: 1477, column: 20)
!4831 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !4829)
!4832 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4829, atomGroup: 2, atomRank: 2)
!4833 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4829, atomGroup: 2, atomRank: 1)
!4834 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !4829)
!4835 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !4829)
!4836 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !4829, atomGroup: 4, atomRank: 1)
!4837 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !4829)
!4838 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !4829, atomGroup: 5, atomRank: 1)
!4839 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !4829)
!4840 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !4829, atomGroup: 6, atomRank: 1)
!4841 = !DILocation(line: 1301, column: 5, scope: !2060, inlinedAt: !4829)
!4842 = !DILocation(line: 1479, column: 26, scope: !4830)
!4843 = !DILocation(line: 1479, column: 25, scope: !4830)
!4844 = !DILocation(line: 0, scope: !2046, inlinedAt: !4845)
!4845 = distinct !DILocation(line: 1479, column: 9, scope: !4830)
!4846 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !4845)
!4847 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4845, atomGroup: 2, atomRank: 2)
!4848 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4845, atomGroup: 2, atomRank: 1)
!4849 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !4845)
!4850 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !4845)
!4851 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !4845, atomGroup: 4, atomRank: 1)
!4852 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !4845)
!4853 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !4845, atomGroup: 5, atomRank: 1)
!4854 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !4845)
!4855 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !4845, atomGroup: 6, atomRank: 1)
!4856 = !DILocation(line: 1301, column: 5, scope: !2060, inlinedAt: !4845)
!4857 = !DILocation(line: 1480, column: 26, scope: !4830)
!4858 = !DILocation(line: 1480, column: 25, scope: !4830)
!4859 = !DILocation(line: 0, scope: !2046, inlinedAt: !4860)
!4860 = distinct !DILocation(line: 1480, column: 9, scope: !4830)
!4861 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !4860)
!4862 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4860, atomGroup: 2, atomRank: 2)
!4863 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !4860, atomGroup: 2, atomRank: 1)
!4864 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !4860)
!4865 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !4860)
!4866 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !4860, atomGroup: 4, atomRank: 1)
!4867 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !4860)
!4868 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !4860, atomGroup: 5, atomRank: 1)
!4869 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !4860)
!4870 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !4860, atomGroup: 6, atomRank: 1)
!4871 = !DILocation(line: 1301, column: 5, scope: !2060, inlinedAt: !4860)
!4872 = !DILocation(line: 1481, column: 15, scope: !4830)
!4873 = !DILocation(line: 1481, column: 21, scope: !4830, atomGroup: 6, atomRank: 1)
!4874 = !DILocation(line: 1482, column: 5, scope: !4830)
!4875 = !DILocation(line: 1483, column: 1, scope: !4810, atomGroup: 7, atomRank: 1)
!4876 = distinct !DISubprogram(name: "BtlRes_Reload", scope: !238, file: !238, line: 1512, type: !4324, scopeLine: 1512, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4877, keyInstructions: true)
!4877 = !{!4878, !4879, !4880, !4881, !4882, !4883, !4884}
!4878 = !DILocalVariable(name: "number", arg: 1, scope: !4876, file: !238, line: 1512, type: !19)
!4879 = !DILocalVariable(name: "model", arg: 2, scope: !4876, file: !238, line: 1512, type: !19)
!4880 = !DILocalVariable(name: "anim0", arg: 3, scope: !4876, file: !238, line: 1512, type: !19)
!4881 = !DILocalVariable(name: "anim1", arg: 4, scope: !4876, file: !238, line: 1512, type: !19)
!4882 = !DILocalVariable(name: "res", scope: !4876, file: !238, line: 1513, type: !1689)
!4883 = !DILocalVariable(name: "slot", scope: !4876, file: !238, line: 1514, type: !319)
!4884 = !DILocalVariable(name: "modelOnly", scope: !4876, file: !238, line: 1515, type: !19)
!4885 = !DILocation(line: 0, scope: !4876)
!4886 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !4887)
!4887 = distinct !DILocation(line: 1513, column: 39, scope: !4876)
!4888 = !DILocation(line: 1517, column: 14, scope: !4889)
!4889 = distinct !DILexicalBlock(scope: !4876, file: !238, line: 1517, column: 9)
!4890 = !DILocation(line: 1517, column: 22, scope: !4889, atomGroup: 3, atomRank: 2)
!4891 = !DILocation(line: 1517, column: 26, scope: !4889, atomGroup: 3, atomRank: 1)
!4892 = !DILocation(line: 1518, column: 16, scope: !4893, atomGroup: 5, atomRank: 3)
!4893 = distinct !DILexicalBlock(scope: !4889, file: !238, line: 1517, column: 41)
!4894 = !DILocation(line: 1518, column: 16, scope: !4893, atomGroup: 5, atomRank: 2)
!4895 = !DILocation(line: 1519, column: 18, scope: !4896, atomGroup: 6, atomRank: 2)
!4896 = distinct !DILexicalBlock(scope: !4893, file: !238, line: 1519, column: 13)
!4897 = !DILocation(line: 1519, column: 18, scope: !4896, atomGroup: 6, atomRank: 1)
!4898 = !DILocation(line: 1520, column: 23, scope: !4899, atomGroup: 7, atomRank: 2)
!4899 = distinct !DILexicalBlock(scope: !4900, file: !238, line: 1520, column: 17)
!4900 = distinct !DILexicalBlock(scope: !4896, file: !238, line: 1519, column: 24)
!4901 = !DILocation(line: 1520, column: 29, scope: !4899, atomGroup: 7, atomRank: 1)
!4902 = !DILocation(line: 1523, column: 17, scope: !4903, atomGroup: 10, atomRank: 1)
!4903 = distinct !DILexicalBlock(scope: !4900, file: !238, line: 1523, column: 17)
!4904 = !DILocation(line: 0, scope: !1909, inlinedAt: !4905)
!4905 = distinct !DILocation(line: 1524, column: 17, scope: !4906)
!4906 = distinct !DILexicalBlock(scope: !4903, file: !238, line: 1523, column: 29)
!4907 = !DILocation(line: 0, scope: !1919, inlinedAt: !4908)
!4908 = distinct !DILocation(line: 1286, column: 5, scope: !1909, inlinedAt: !4905)
!4909 = !DILocation(line: 1287, column: 23, scope: !1909, inlinedAt: !4905)
!4910 = !DILocation(line: 0, scope: !1919, inlinedAt: !4911)
!4911 = distinct !DILocation(line: 1287, column: 5, scope: !1909, inlinedAt: !4905)
!4912 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4911, atomGroup: 1, atomRank: 2)
!4913 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4911, atomGroup: 1, atomRank: 1)
!4914 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !4911)
!4915 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !4911, atomGroup: 2, atomRank: 1)
!4916 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !4911, atomGroup: 3, atomRank: 2)
!4917 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !4911)
!4918 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4911, atomGroup: 4, atomRank: 2)
!4919 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4911, atomGroup: 4, atomRank: 1)
!4920 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !4911)
!4921 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !4911, atomGroup: 5, atomRank: 1)
!4922 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !4911)
!4923 = !DILocation(line: 0, scope: !1928, inlinedAt: !4911)
!4924 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !4911, atomGroup: 7, atomRank: 1)
!4925 = !DILocation(line: 1288, column: 23, scope: !1909, inlinedAt: !4905)
!4926 = !DILocation(line: 0, scope: !1919, inlinedAt: !4927)
!4927 = distinct !DILocation(line: 1288, column: 5, scope: !1909, inlinedAt: !4905)
!4928 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4927, atomGroup: 1, atomRank: 2)
!4929 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4927, atomGroup: 1, atomRank: 1)
!4930 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !4927)
!4931 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !4927, atomGroup: 2, atomRank: 1)
!4932 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !4927, atomGroup: 3, atomRank: 2)
!4933 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !4927)
!4934 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4927, atomGroup: 4, atomRank: 2)
!4935 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4927, atomGroup: 4, atomRank: 1)
!4936 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !4927)
!4937 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !4927, atomGroup: 5, atomRank: 1)
!4938 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !4927)
!4939 = !DILocation(line: 0, scope: !1928, inlinedAt: !4927)
!4940 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !4927, atomGroup: 7, atomRank: 1)
!4941 = !DILocation(line: 1525, column: 39, scope: !4906)
!4942 = !DILocation(line: 1525, column: 34, scope: !4906)
!4943 = !DILocation(line: 0, scope: !1919, inlinedAt: !4944)
!4944 = distinct !DILocation(line: 1525, column: 17, scope: !4906)
!4945 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4944, atomGroup: 1, atomRank: 2)
!4946 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4944, atomGroup: 1, atomRank: 1)
!4947 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !4944)
!4948 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !4944, atomGroup: 2, atomRank: 1)
!4949 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !4944, atomGroup: 3, atomRank: 2)
!4950 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !4944)
!4951 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4944, atomGroup: 4, atomRank: 2)
!4952 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4944, atomGroup: 4, atomRank: 1)
!4953 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !4944)
!4954 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !4944, atomGroup: 5, atomRank: 1)
!4955 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !4944)
!4956 = !DILocation(line: 0, scope: !1928, inlinedAt: !4944)
!4957 = !DILocation(line: 1526, column: 38, scope: !4906)
!4958 = !DILocation(line: 1526, column: 33, scope: !4906)
!4959 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !4944, atomGroup: 7, atomRank: 1)
!4960 = !DILocation(line: 1526, column: 17, scope: !4906)
!4961 = !DILocation(line: 1527, column: 34, scope: !4906)
!4962 = !DILocation(line: 1527, column: 33, scope: !4906)
!4963 = !DILocation(line: 1527, column: 17, scope: !4906)
!4964 = !DILocation(line: 1528, column: 34, scope: !4906)
!4965 = !DILocation(line: 1528, column: 33, scope: !4906)
!4966 = !DILocation(line: 1529, column: 13, scope: !4906)
!4967 = !DILocation(line: 1530, column: 39, scope: !4968)
!4968 = distinct !DILexicalBlock(scope: !4903, file: !238, line: 1529, column: 20)
!4969 = !DILocation(line: 1530, column: 34, scope: !4968)
!4970 = !DILocation(line: 0, scope: !1919, inlinedAt: !4971)
!4971 = distinct !DILocation(line: 1530, column: 17, scope: !4968)
!4972 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4971, atomGroup: 1, atomRank: 2)
!4973 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !4971, atomGroup: 1, atomRank: 1)
!4974 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !4971)
!4975 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !4971, atomGroup: 2, atomRank: 1)
!4976 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !4971, atomGroup: 3, atomRank: 2)
!4977 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !4971)
!4978 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4971, atomGroup: 4, atomRank: 2)
!4979 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !4971, atomGroup: 4, atomRank: 1)
!4980 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !4971)
!4981 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !4971, atomGroup: 5, atomRank: 1)
!4982 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !4971)
!4983 = !DILocation(line: 0, scope: !1928, inlinedAt: !4971)
!4984 = !DILocation(line: 1531, column: 38, scope: !4968)
!4985 = !DILocation(line: 1531, column: 33, scope: !4968)
!4986 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !4971, atomGroup: 7, atomRank: 1)
!4987 = !DILocation(line: 0, scope: !4903)
!4988 = !DILocation(line: 1533, column: 26, scope: !4900, atomGroup: 11, atomRank: 1)
!4989 = !DILocation(line: 1534, column: 9, scope: !4900)
!4990 = !DILocation(line: 1536, column: 1, scope: !4876, atomGroup: 12, atomRank: 1)
!4991 = distinct !DISubprogram(name: "BtlRes_CommitReload2", scope: !238, file: !238, line: 1539, type: !399, scopeLine: 1539, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4992, keyInstructions: true)
!4992 = !{!4993, !4994, !4998}
!4993 = !DILocalVariable(name: "res", scope: !4991, file: !238, line: 1540, type: !1689)
!4994 = !DILocalVariable(name: "__r2l34", scope: !4995, file: !238, line: 1543, type: !349)
!4995 = distinct !DILexicalBlock(scope: !4996, file: !238, line: 1543, column: 10)
!4996 = distinct !DILexicalBlock(scope: !4997, file: !238, line: 1542, column: 28)
!4997 = distinct !DILexicalBlock(scope: !4991, file: !238, line: 1542, column: 9)
!4998 = !DILocalVariable(name: "__r2l35", scope: !4995, file: !238, line: 1543, type: !1922)
!4999 = !DILocation(line: 614, column: 13, scope: !1707, inlinedAt: !5000)
!5000 = distinct !DILocation(line: 1540, column: 39, scope: !4991)
!5001 = !DILocation(line: 0, scope: !4991)
!5002 = !DILocation(line: 1542, column: 14, scope: !4997)
!5003 = !DILocation(line: 1542, column: 22, scope: !4997, atomGroup: 2, atomRank: 2)
!5004 = !DILocation(line: 1542, column: 22, scope: !4997, atomGroup: 2, atomRank: 1)
!5005 = !DILocation(line: 1543, column: 40, scope: !4995)
!5006 = !DILocation(line: 1543, column: 40, scope: !4995, atomGroup: 3, atomRank: 2)
!5007 = !DILocation(line: 0, scope: !4995)
!5008 = !DILocation(line: 1543, column: 71, scope: !4995)
!5009 = !DILocation(line: 1543, column: 136, scope: !4995)
!5010 = !DILocation(line: 0, scope: !2176, inlinedAt: !5011)
!5011 = distinct !DILocation(line: 1543, column: 111, scope: !4995)
!5012 = !DILocation(line: 1264, column: 18, scope: !2176, inlinedAt: !5011, atomGroup: 1, atomRank: 2)
!5013 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !5011)
!5014 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !5011, atomGroup: 2, atomRank: 2)
!5015 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !5011)
!5016 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !5011, atomGroup: 3, atomRank: 2)
!5017 = !DILocation(line: 0, scope: !2190, inlinedAt: !5018)
!5018 = distinct !DILocation(line: 1267, column: 5, scope: !2176, inlinedAt: !5011)
!5019 = !DILocation(line: 1255, column: 21, scope: !2190, inlinedAt: !5018, atomGroup: 1, atomRank: 2)
!5020 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !5018, atomGroup: 1, atomRank: 1)
!5021 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !5018)
!5022 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !5018, atomGroup: 2, atomRank: 2)
!5023 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !5018, atomGroup: 2, atomRank: 1)
!5024 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !5018)
!5025 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !5018, atomGroup: 3, atomRank: 2)
!5026 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !5018, atomGroup: 3, atomRank: 1)
!5027 = !DILocation(line: 1268, column: 12, scope: !2176, inlinedAt: !5011, atomGroup: 4, atomRank: 1)
!5028 = !DILocation(line: 1269, column: 13, scope: !2176, inlinedAt: !5011, atomGroup: 5, atomRank: 1)
!5029 = !DILocation(line: 1270, column: 11, scope: !2176, inlinedAt: !5011, atomGroup: 6, atomRank: 1)
!5030 = !DILocation(line: 1544, column: 22, scope: !4996, atomGroup: 5, atomRank: 1)
!5031 = !DILocation(line: 1545, column: 5, scope: !4996)
!5032 = !DILocation(line: 1546, column: 1, scope: !4991, atomGroup: 6, atomRank: 1)
!5033 = distinct !DIAssignID()
!5034 = !DILocation(line: 0, scope: !311)
!5035 = !DILocation(line: 1601, column: 40, scope: !311, atomGroup: 1, atomRank: 3)
!5036 = !DILocation(line: 1601, column: 40, scope: !311, atomGroup: 1, atomRank: 2)
!5037 = !DILocation(line: 1604, column: 14, scope: !5038, atomGroup: 2, atomRank: 2)
!5038 = distinct !DILexicalBlock(scope: !311, file: !238, line: 1604, column: 9)
!5039 = !DILocation(line: 1604, column: 14, scope: !5038, atomGroup: 2, atomRank: 1)
!5040 = !DILocation(line: 1608, column: 26, scope: !5041)
!5041 = distinct !DILexicalBlock(scope: !5042, file: !238, line: 1607, column: 29)
!5042 = distinct !DILexicalBlock(scope: !311, file: !238, line: 1607, column: 5)
!5043 = !DILocation(line: 1608, column: 25, scope: !5041)
!5044 = !DILocation(line: 0, scope: !2046, inlinedAt: !5045)
!5045 = distinct !DILocation(line: 1608, column: 9, scope: !5041)
!5046 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !5045)
!5047 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !5045, atomGroup: 2, atomRank: 2)
!5048 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !5045, atomGroup: 2, atomRank: 1)
!5049 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !5045)
!5050 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !5045)
!5051 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !5045, atomGroup: 4, atomRank: 1)
!5052 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !5045)
!5053 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !5045, atomGroup: 5, atomRank: 1)
!5054 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !5045)
!5055 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !5045, atomGroup: 6, atomRank: 1)
!5056 = !DILocation(line: 1301, column: 5, scope: !2060, inlinedAt: !5045)
!5057 = !DILocation(line: 1609, column: 44, scope: !5041, atomGroup: 7, atomRank: 2)
!5058 = !DILocation(line: 1609, column: 42, scope: !5041, atomGroup: 7, atomRank: 1)
!5059 = !DILocation(line: 0, scope: !1919, inlinedAt: !5060)
!5060 = distinct !DILocation(line: 1609, column: 9, scope: !5041)
!5061 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !5060, atomGroup: 1, atomRank: 2)
!5062 = !DILocation(line: 1275, column: 12, scope: !1928, inlinedAt: !5060, atomGroup: 1, atomRank: 1)
!5063 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !5060)
!5064 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !5060, atomGroup: 2, atomRank: 1)
!5065 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !5060, atomGroup: 3, atomRank: 2)
!5066 = !DILocation(line: 1278, column: 5, scope: !1931, inlinedAt: !5060)
!5067 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !5060, atomGroup: 4, atomRank: 2)
!5068 = !DILocation(line: 1278, column: 19, scope: !1936, inlinedAt: !5060, atomGroup: 4, atomRank: 1)
!5069 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !5060)
!5070 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !5060, atomGroup: 5, atomRank: 1)
!5071 = !DILocation(line: 1281, column: 5, scope: !1939, inlinedAt: !5060)
!5072 = !DILocation(line: 0, scope: !1928, inlinedAt: !5060)
!5073 = !DILocation(line: 1282, column: 1, scope: !1919, inlinedAt: !5060, atomGroup: 7, atomRank: 1)
!5074 = !DILocation(line: 1610, column: 27, scope: !5075)
!5075 = distinct !DILexicalBlock(scope: !5041, file: !238, line: 1610, column: 13)
!5076 = !DILocation(line: 1610, column: 30, scope: !5075, atomGroup: 9, atomRank: 2)
!5077 = !DILocation(line: 1610, column: 30, scope: !5075, atomGroup: 9, atomRank: 1)
!5078 = !DILocation(line: 1611, column: 66, scope: !5079)
!5079 = distinct !DILexicalBlock(scope: !5075, file: !238, line: 1610, column: 36)
!5080 = !DILocalVariable(name: "largest", scope: !5081, file: !238, line: 1577, type: !19)
!5081 = distinct !DISubprogram(name: "Port_ResBuffer", scope: !238, file: !238, line: 1573, type: !5082, scopeLine: 1573, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5084, keyInstructions: true)
!5082 = !DISubroutineType(types: !5083)
!5083 = !{!233, !19, !19}
!5084 = !{!5085, !5086, !5087, !5080, !5088}
!5085 = !DILocalVariable(name: "id", arg: 1, scope: !5081, file: !238, line: 1573, type: !19)
!5086 = !DILocalVariable(name: "room", arg: 2, scope: !5081, file: !238, line: 1573, type: !19)
!5087 = !DILocalVariable(name: "size", scope: !5081, file: !238, line: 1576, type: !19)
!5088 = !DILocalVariable(name: "buf", scope: !5081, file: !238, line: 1578, type: !97)
!5089 = !DILocation(line: 0, scope: !5081, inlinedAt: !5090)
!5090 = distinct !DILocation(line: 1611, column: 33, scope: !5079)
!5091 = !DILocation(line: 1576, column: 16, scope: !5081, inlinedAt: !5090, atomGroup: 1, atomRank: 2)
!5092 = !DILocation(line: 1577, column: 5, scope: !5081, inlinedAt: !5090)
!5093 = !DILocation(line: 1577, column: 9, scope: !5081, inlinedAt: !5090, atomGroup: 2, atomRank: 1)
!5094 = distinct !DIAssignID()
!5095 = !DILocation(line: 1580, column: 14, scope: !5096, inlinedAt: !5090, atomGroup: 3, atomRank: 1)
!5096 = distinct !DILexicalBlock(scope: !5081, file: !238, line: 1580, column: 9)
!5097 = !DILocation(line: 1583, column: 35, scope: !5081, inlinedAt: !5090, atomGroup: 5, atomRank: 3)
!5098 = !DILocation(line: 1584, column: 13, scope: !5099, inlinedAt: !5090, atomGroup: 6, atomRank: 2)
!5099 = distinct !DILexicalBlock(scope: !5081, file: !238, line: 1584, column: 9)
!5100 = !DILocation(line: 1584, column: 13, scope: !5099, inlinedAt: !5090, atomGroup: 6, atomRank: 1)
!5101 = !DILocation(line: 1583, column: 11, scope: !5081, inlinedAt: !5090, atomGroup: 5, atomRank: 2)
!5102 = !DILocation(line: 1585, column: 9, scope: !5103, inlinedAt: !5090)
!5103 = distinct !DILexicalBlock(scope: !5099, file: !238, line: 1584, column: 19)
!5104 = !DILocation(line: 1586, column: 194, scope: !5103, inlinedAt: !5090)
!5105 = !DILocation(line: 1586, column: 16, scope: !5103, inlinedAt: !5090, atomGroup: 7, atomRank: 3)
!5106 = !DILocation(line: 1586, column: 16, scope: !5103, inlinedAt: !5090, atomGroup: 7, atomRank: 2)
!5107 = !DILocation(line: 1586, column: 9, scope: !5103, inlinedAt: !5090, atomGroup: 7, atomRank: 1)
!5108 = !DILocation(line: 1588, column: 5, scope: !5081, inlinedAt: !5090)
!5109 = !DILocation(line: 1589, column: 9, scope: !5110, inlinedAt: !5090)
!5110 = distinct !DILexicalBlock(scope: !5081, file: !238, line: 1589, column: 9)
!5111 = !DILocation(line: 1589, column: 24, scope: !5110, inlinedAt: !5090)
!5112 = !DILocation(line: 1589, column: 17, scope: !5110, inlinedAt: !5090, atomGroup: 8, atomRank: 2)
!5113 = !DILocation(line: 1589, column: 17, scope: !5110, inlinedAt: !5090, atomGroup: 8, atomRank: 1)
!5114 = !DILocation(line: 1592, column: 12, scope: !5081, inlinedAt: !5090, atomGroup: 10, atomRank: 3)
!5115 = !DILocation(line: 1592, column: 12, scope: !5081, inlinedAt: !5090, atomGroup: 10, atomRank: 2)
!5116 = !DILocation(line: 1592, column: 5, scope: !5081, inlinedAt: !5090, atomGroup: 10, atomRank: 1)
!5117 = !DILocation(line: 1593, column: 1, scope: !5081, inlinedAt: !5090)
!5118 = !DILocation(line: 1611, column: 33, scope: !5079, atomGroup: 10, atomRank: 2)
!5119 = !DILocation(line: 1611, column: 31, scope: !5079, atomGroup: 10, atomRank: 1)
!5120 = !DILocation(line: 1612, column: 35, scope: !5121, atomGroup: 11, atomRank: 2)
!5121 = distinct !DILexicalBlock(scope: !5079, file: !238, line: 1612, column: 17)
!5122 = !DILocation(line: 1612, column: 35, scope: !5121, atomGroup: 11, atomRank: 1)
!5123 = !DILocation(line: 1613, column: 225, scope: !5124)
!5124 = distinct !DILexicalBlock(scope: !5121, file: !238, line: 1612, column: 41)
!5125 = !DILocation(line: 1613, column: 37, scope: !5124, atomGroup: 12, atomRank: 2)
!5126 = !DILocation(line: 1613, column: 35, scope: !5124, atomGroup: 12, atomRank: 1)
!5127 = !DILocation(line: 1614, column: 13, scope: !5124)
!5128 = !DILocation(line: 1607, column: 25, scope: !5042, atomGroup: 13, atomRank: 2)
!5129 = !DILocation(line: 1607, column: 19, scope: !5042, atomGroup: 5, atomRank: 1)
!5130 = !DILocation(line: 1607, column: 5, scope: !311, atomGroup: 6, atomRank: 1)
!5131 = distinct !{!5131, !5132, !5133}
!5132 = !DILocation(line: 1607, column: 5, scope: !311)
!5133 = !DILocation(line: 1616, column: 5, scope: !311)
!5134 = !DILocation(line: 1617, column: 11, scope: !311)
!5135 = !DILocation(line: 1617, column: 17, scope: !311)
!5136 = !DILocation(line: 1617, column: 17, scope: !311, atomGroup: 15, atomRank: 2)
!5137 = !DILocation(line: 1617, column: 17, scope: !311, atomGroup: 15, atomRank: 1)
!5138 = !DILocation(line: 1618, column: 18, scope: !311)
!5139 = !DILocation(line: 1618, column: 18, scope: !311, atomGroup: 16, atomRank: 2)
!5140 = !DILocation(line: 1618, column: 5, scope: !311, atomGroup: 16, atomRank: 1)
!5141 = !DILocation(line: 1619, column: 1, scope: !311, atomGroup: 17, atomRank: 1)
!5142 = distinct !DIAssignID()
!5143 = distinct !DIAssignID()
!5144 = !DILocation(line: 0, scope: !339)
!5145 = !DILocation(line: 1624, column: 40, scope: !339, atomGroup: 1, atomRank: 3)
!5146 = !DILocation(line: 1624, column: 40, scope: !339, atomGroup: 1, atomRank: 2)
!5147 = !DILocation(line: 1626, column: 5, scope: !339)
!5148 = !DILocation(line: 1629, column: 14, scope: !5149, atomGroup: 2, atomRank: 2)
!5149 = distinct !DILexicalBlock(scope: !339, file: !238, line: 1629, column: 9)
!5150 = !DILocation(line: 1629, column: 19, scope: !5149, atomGroup: 2, atomRank: 1)
!5151 = !DILocation(line: 1629, column: 56, scope: !5149)
!5152 = !DILocation(line: 1629, column: 56, scope: !5149, atomGroup: 5, atomRank: 2)
!5153 = !DILocation(line: 1629, column: 53, scope: !5149, atomGroup: 5, atomRank: 1)
!5154 = !DILocation(line: 1632, column: 5, scope: !339)
!5155 = !DILocation(line: 1633, column: 12, scope: !339)
!5156 = !DILocation(line: 1633, column: 12, scope: !339, atomGroup: 7, atomRank: 2)
!5157 = !DILocation(line: 1634, column: 11, scope: !339, atomGroup: 8, atomRank: 1)
!5158 = distinct !DIAssignID()
!5159 = !DILocation(line: 1635, column: 5, scope: !339)
!5160 = !DILocation(line: 1635, column: 11, scope: !339, atomGroup: 9, atomRank: 1)
!5161 = distinct !DIAssignID()
!5162 = !DILocation(line: 1636, column: 5, scope: !339)
!5163 = !DILocation(line: 1636, column: 11, scope: !339, atomGroup: 10, atomRank: 1)
!5164 = distinct !DIAssignID()
!5165 = !DILocation(line: 1637, column: 5, scope: !339, atomGroup: 1375, atomRank: 1)
!5166 = !DILocation(line: 1638, column: 9, scope: !5167)
!5167 = distinct !DILexicalBlock(scope: !5168, file: !238, line: 1637, column: 29)
!5168 = distinct !DILexicalBlock(scope: !339, file: !238, line: 1637, column: 5)
!5169 = !DILocation(line: 1638, column: 21, scope: !5167, atomGroup: 14, atomRank: 1)
!5170 = !DILocation(line: 1639, column: 17, scope: !5167)
!5171 = !DILocation(line: 1639, column: 20, scope: !5167, atomGroup: 15, atomRank: 1)
!5172 = !DILocation(line: 1640, column: 17, scope: !5167)
!5173 = !DILocation(line: 1640, column: 22, scope: !5167, atomGroup: 16, atomRank: 1)
!5174 = !DILocation(line: 1641, column: 13, scope: !5175)
!5175 = distinct !DILexicalBlock(scope: !5167, file: !238, line: 1641, column: 13)
!5176 = !DILocation(line: 1641, column: 19, scope: !5175, atomGroup: 17, atomRank: 2)
!5177 = !DILocation(line: 1641, column: 19, scope: !5175, atomGroup: 17, atomRank: 1)
!5178 = !DILocation(line: 1642, column: 49, scope: !5179)
!5179 = distinct !DILexicalBlock(scope: !5175, file: !238, line: 1641, column: 25)
!5180 = !DILocation(line: 0, scope: !5081, inlinedAt: !5181)
!5181 = distinct !DILocation(line: 1642, column: 27, scope: !5179)
!5182 = !DILocation(line: 1576, column: 16, scope: !5081, inlinedAt: !5181, atomGroup: 1, atomRank: 2)
!5183 = !DILocation(line: 1577, column: 5, scope: !5081, inlinedAt: !5181)
!5184 = !DILocation(line: 1577, column: 9, scope: !5081, inlinedAt: !5181, atomGroup: 2, atomRank: 1)
!5185 = distinct !DIAssignID()
!5186 = !DILocation(line: 1580, column: 14, scope: !5096, inlinedAt: !5181, atomGroup: 3, atomRank: 1)
!5187 = !DILocation(line: 1583, column: 35, scope: !5081, inlinedAt: !5181, atomGroup: 5, atomRank: 3)
!5188 = !DILocation(line: 1584, column: 13, scope: !5099, inlinedAt: !5181, atomGroup: 6, atomRank: 2)
!5189 = !DILocation(line: 1584, column: 13, scope: !5099, inlinedAt: !5181, atomGroup: 6, atomRank: 1)
!5190 = !DILocation(line: 1583, column: 11, scope: !5081, inlinedAt: !5181, atomGroup: 5, atomRank: 2)
!5191 = !DILocation(line: 1585, column: 9, scope: !5103, inlinedAt: !5181)
!5192 = !DILocation(line: 1586, column: 194, scope: !5103, inlinedAt: !5181)
!5193 = !DILocation(line: 1586, column: 16, scope: !5103, inlinedAt: !5181, atomGroup: 7, atomRank: 3)
!5194 = !DILocation(line: 1586, column: 16, scope: !5103, inlinedAt: !5181, atomGroup: 7, atomRank: 2)
!5195 = !DILocation(line: 1586, column: 9, scope: !5103, inlinedAt: !5181, atomGroup: 7, atomRank: 1)
!5196 = !DILocation(line: 1588, column: 5, scope: !5081, inlinedAt: !5181)
!5197 = !DILocation(line: 1589, column: 9, scope: !5110, inlinedAt: !5181)
!5198 = !DILocation(line: 1589, column: 24, scope: !5110, inlinedAt: !5181)
!5199 = !DILocation(line: 1589, column: 17, scope: !5110, inlinedAt: !5181, atomGroup: 8, atomRank: 2)
!5200 = !DILocation(line: 1589, column: 17, scope: !5110, inlinedAt: !5181, atomGroup: 8, atomRank: 1)
!5201 = !DILocation(line: 1592, column: 12, scope: !5081, inlinedAt: !5181, atomGroup: 10, atomRank: 3)
!5202 = !DILocation(line: 1592, column: 12, scope: !5081, inlinedAt: !5181, atomGroup: 10, atomRank: 2)
!5203 = !DILocation(line: 1592, column: 5, scope: !5081, inlinedAt: !5181, atomGroup: 10, atomRank: 1)
!5204 = !DILocation(line: 1593, column: 1, scope: !5081, inlinedAt: !5181)
!5205 = !DILocation(line: 1642, column: 27, scope: !5179, atomGroup: 18, atomRank: 2)
!5206 = !DILocation(line: 1642, column: 25, scope: !5179, atomGroup: 18, atomRank: 1)
!5207 = !DILocation(line: 1643, column: 29, scope: !5208, atomGroup: 19, atomRank: 2)
!5208 = distinct !DILexicalBlock(scope: !5179, file: !238, line: 1643, column: 17)
!5209 = !DILocation(line: 1643, column: 29, scope: !5208, atomGroup: 19, atomRank: 1)
!5210 = !DILocation(line: 1647, column: 24, scope: !5179, atomGroup: 21, atomRank: 1)
!5211 = !DILocation(line: 1648, column: 28, scope: !5179, atomGroup: 22, atomRank: 2)
!5212 = !DILocation(line: 1648, column: 26, scope: !5179, atomGroup: 22, atomRank: 1)
!5213 = !DILocation(line: 1649, column: 9, scope: !5179)
!5214 = !DILocation(line: 1637, column: 25, scope: !5168, atomGroup: 23, atomRank: 2)
!5215 = !DILocation(line: 1637, column: 19, scope: !5168, atomGroup: 12, atomRank: 1)
!5216 = !DILocation(line: 1637, column: 5, scope: !339, atomGroup: 13, atomRank: 1)
!5217 = distinct !{!5217, !5218, !5219}
!5218 = !DILocation(line: 1637, column: 5, scope: !339)
!5219 = !DILocation(line: 1650, column: 5, scope: !339)
!5220 = !DILocation(line: 1637, scope: !339, atomGroup: 11, atomRank: 1)
!5221 = !DILocation(line: 1651, column: 33, scope: !339)
!5222 = !DILocation(line: 1651, column: 31, scope: !339, atomGroup: 25, atomRank: 3)
!5223 = !DILocation(line: 1651, column: 29, scope: !339, atomGroup: 25, atomRank: 1)
!5224 = !DILocation(line: 1652, column: 14, scope: !339, atomGroup: 26, atomRank: 2)
!5225 = !DILocation(line: 1652, column: 5, scope: !339, atomGroup: 26, atomRank: 1)
!5226 = !DILocation(line: 1653, column: 1, scope: !339)
!5227 = !DILocation(line: 1653, column: 1, scope: !339, atomGroup: 27, atomRank: 1)
!5228 = distinct !DISubprogram(name: "Port_ResCommit", scope: !238, file: !238, line: 1658, type: !525, scopeLine: 1658, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5229, keyInstructions: true)
!5229 = !{!5230, !5231, !5232, !5233}
!5230 = !DILocalVariable(name: "number", arg: 1, scope: !5228, file: !238, line: 1658, type: !19)
!5231 = !DILocalVariable(name: "slot", scope: !5228, file: !238, line: 1659, type: !319)
!5232 = !DILocalVariable(name: "whole", scope: !5228, file: !238, line: 1660, type: !19)
!5233 = !DILocalVariable(name: "i", scope: !5228, file: !238, line: 1661, type: !19)
!5234 = !DILocation(line: 0, scope: !5228)
!5235 = !DILocation(line: 1659, column: 40, scope: !5228, atomGroup: 1, atomRank: 3)
!5236 = !DILocation(line: 1659, column: 40, scope: !5228, atomGroup: 1, atomRank: 2)
!5237 = !DILocation(line: 1663, column: 14, scope: !5238, atomGroup: 2, atomRank: 2)
!5238 = distinct !DILexicalBlock(scope: !5228, file: !238, line: 1663, column: 9)
!5239 = !DILocation(line: 1663, column: 19, scope: !5238, atomGroup: 2, atomRank: 1)
!5240 = !DILocation(line: 1663, column: 57, scope: !5238)
!5241 = !DILocation(line: 1663, column: 57, scope: !5238, atomGroup: 5, atomRank: 2)
!5242 = !DILocation(line: 1663, column: 53, scope: !5238, atomGroup: 5, atomRank: 1)
!5243 = !DILocation(line: 1666, column: 37, scope: !5228, atomGroup: 7, atomRank: 3)
!5244 = !DILocation(line: 1667, column: 29, scope: !5228, atomGroup: 8, atomRank: 1)
!5245 = !DILocation(line: 1668, column: 5, scope: !5228, atomGroup: 722, atomRank: 1)
!5246 = !DILocation(line: 1669, column: 37, scope: !5247)
!5247 = distinct !DILexicalBlock(scope: !5248, file: !238, line: 1669, column: 13)
!5248 = distinct !DILexicalBlock(scope: !5249, file: !238, line: 1668, column: 38)
!5249 = distinct !DILexicalBlock(scope: !5228, file: !238, line: 1668, column: 5)
!5250 = !DILocation(line: 1669, column: 41, scope: !5247, atomGroup: 12, atomRank: 2)
!5251 = !DILocation(line: 1669, column: 41, scope: !5247, atomGroup: 12, atomRank: 1)
!5252 = !DILocation(line: 0, scope: !2176, inlinedAt: !5253)
!5253 = distinct !DILocation(line: 1670, column: 13, scope: !5254)
!5254 = distinct !DILexicalBlock(scope: !5247, file: !238, line: 1669, column: 47)
!5255 = !DILocation(line: 1264, column: 18, scope: !2176, inlinedAt: !5253, atomGroup: 1, atomRank: 2)
!5256 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !5253)
!5257 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !5253, atomGroup: 2, atomRank: 2)
!5258 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !5253)
!5259 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !5253, atomGroup: 3, atomRank: 2)
!5260 = !DILocation(line: 0, scope: !2190, inlinedAt: !5261)
!5261 = distinct !DILocation(line: 1267, column: 5, scope: !2176, inlinedAt: !5253)
!5262 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !5261, atomGroup: 1, atomRank: 1)
!5263 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !5261)
!5264 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !5261, atomGroup: 2, atomRank: 2)
!5265 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !5261, atomGroup: 2, atomRank: 1)
!5266 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !5261)
!5267 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !5261, atomGroup: 3, atomRank: 2)
!5268 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !5261, atomGroup: 3, atomRank: 1)
!5269 = !DILocation(line: 1268, column: 12, scope: !2176, inlinedAt: !5253, atomGroup: 4, atomRank: 1)
!5270 = !DILocation(line: 1269, column: 13, scope: !2176, inlinedAt: !5253, atomGroup: 5, atomRank: 1)
!5271 = !DILocation(line: 1270, column: 11, scope: !2176, inlinedAt: !5253, atomGroup: 6, atomRank: 1)
!5272 = !DILocation(line: 1671, column: 9, scope: !5254)
!5273 = !DILocation(line: 1669, column: 13, scope: !5247)
!5274 = !DILocation(line: 1669, column: 41, scope: !5247, atomGroup: 723, atomRank: 2)
!5275 = !DILocation(line: 1669, column: 41, scope: !5247, atomGroup: 723, atomRank: 1)
!5276 = !DILocation(line: 1670, column: 30, scope: !5254)
!5277 = !DILocation(line: 1670, column: 29, scope: !5254)
!5278 = !DILocation(line: 1264, column: 18, scope: !2176, inlinedAt: !5253, atomGroup: 724, atomRank: 2)
!5279 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !5253, atomGroup: 725, atomRank: 2)
!5280 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !5253, atomGroup: 726, atomRank: 2)
!5281 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !5261, atomGroup: 727, atomRank: 1)
!5282 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !5261, atomGroup: 728, atomRank: 2)
!5283 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !5261, atomGroup: 728, atomRank: 1)
!5284 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !5261, atomGroup: 729, atomRank: 2)
!5285 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !5261, atomGroup: 729, atomRank: 1)
!5286 = !DILocation(line: 1268, column: 12, scope: !2176, inlinedAt: !5253, atomGroup: 730, atomRank: 1)
!5287 = !DILocation(line: 1269, column: 13, scope: !2176, inlinedAt: !5253, atomGroup: 731, atomRank: 1)
!5288 = !DILocation(line: 1270, column: 11, scope: !2176, inlinedAt: !5253, atomGroup: 732, atomRank: 1)
!5289 = !DILocation(line: 1669, column: 41, scope: !5247, atomGroup: 736, atomRank: 2)
!5290 = !DILocation(line: 1669, column: 41, scope: !5247, atomGroup: 736, atomRank: 1)
!5291 = !DILocation(line: 1264, column: 18, scope: !2176, inlinedAt: !5253, atomGroup: 737, atomRank: 2)
!5292 = !DILocation(line: 1265, column: 19, scope: !2176, inlinedAt: !5253, atomGroup: 738, atomRank: 2)
!5293 = !DILocation(line: 1266, column: 17, scope: !2176, inlinedAt: !5253, atomGroup: 739, atomRank: 2)
!5294 = !DILocation(line: 1255, column: 14, scope: !2190, inlinedAt: !5261, atomGroup: 740, atomRank: 1)
!5295 = !DILocation(line: 1256, column: 22, scope: !2190, inlinedAt: !5261, atomGroup: 741, atomRank: 2)
!5296 = !DILocation(line: 1256, column: 15, scope: !2190, inlinedAt: !5261, atomGroup: 741, atomRank: 1)
!5297 = !DILocation(line: 1257, column: 20, scope: !2190, inlinedAt: !5261, atomGroup: 742, atomRank: 2)
!5298 = !DILocation(line: 1257, column: 13, scope: !2190, inlinedAt: !5261, atomGroup: 742, atomRank: 1)
!5299 = !DILocation(line: 1268, column: 12, scope: !2176, inlinedAt: !5253, atomGroup: 743, atomRank: 1)
!5300 = !DILocation(line: 1269, column: 13, scope: !2176, inlinedAt: !5253, atomGroup: 744, atomRank: 1)
!5301 = !DILocation(line: 1270, column: 11, scope: !2176, inlinedAt: !5253, atomGroup: 745, atomRank: 1)
!5302 = !DILocation(line: 1674, column: 1, scope: !5228, atomGroup: 16, atomRank: 1)
!5303 = distinct !DISubprogram(name: "Port_ResModelFile", scope: !238, file: !238, line: 1677, type: !525, scopeLine: 1677, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5304, keyInstructions: true)
!5304 = !{!5305, !5306}
!5305 = !DILocalVariable(name: "number", arg: 1, scope: !5303, file: !238, line: 1677, type: !19)
!5306 = !DILocalVariable(name: "slot", scope: !5303, file: !238, line: 1678, type: !319)
!5307 = !DILocation(line: 0, scope: !5303)
!5308 = !DILocation(line: 1678, column: 40, scope: !5303, atomGroup: 1, atomRank: 3)
!5309 = !DILocation(line: 1678, column: 40, scope: !5303, atomGroup: 1, atomRank: 2)
!5310 = !DILocation(line: 1680, column: 17, scope: !5303, atomGroup: 3, atomRank: 2)
!5311 = !DILocation(line: 1680, column: 12, scope: !5303, atomGroup: 3, atomRank: 1)
!5312 = !DILocation(line: 1680, column: 38, scope: !5303)
!5313 = !DILocation(line: 1680, column: 12, scope: !5303)
!5314 = !DILocation(line: 1680, column: 12, scope: !5303, atomGroup: 4, atomRank: 2)
!5315 = !DILocation(line: 1680, column: 5, scope: !5303, atomGroup: 4, atomRank: 1)
!5316 = distinct !DISubprogram(name: "BtlRes_LoadSingle", scope: !238, file: !238, line: 1709, type: !5317, scopeLine: 1709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5319, keyInstructions: true)
!5317 = !DISubroutineType(types: !5318)
!5318 = !{null, !19, !1528, !19}
!5319 = !{!5320, !5321, !5322}
!5320 = !DILocalVariable(name: "fromHeap", arg: 1, scope: !5316, file: !238, line: 1709, type: !19)
!5321 = !DILocalVariable(name: "slot", arg: 2, scope: !5316, file: !238, line: 1709, type: !1528)
!5322 = !DILocalVariable(name: "model", arg: 3, scope: !5316, file: !238, line: 1709, type: !19)
!5323 = !DILocation(line: 0, scope: !5316)
!5324 = !DILocation(line: 1710, column: 15, scope: !5325, atomGroup: 1, atomRank: 2)
!5325 = distinct !DILexicalBlock(scope: !5316, file: !238, line: 1710, column: 9)
!5326 = !DILocation(line: 1710, column: 15, scope: !5325, atomGroup: 1, atomRank: 1)
!5327 = !DILocation(line: 1711, column: 22, scope: !5328, atomGroup: 2, atomRank: 2)
!5328 = distinct !DILexicalBlock(scope: !5329, file: !238, line: 1711, column: 13)
!5329 = distinct !DILexicalBlock(scope: !5325, file: !238, line: 1710, column: 20)
!5330 = !DILocation(line: 1711, column: 22, scope: !5328, atomGroup: 2, atomRank: 1)
!5331 = !DILocation(line: 1712, column: 13, scope: !5332)
!5332 = distinct !DILexicalBlock(scope: !5328, file: !238, line: 1711, column: 28)
!5333 = !DILocation(line: 1713, column: 9, scope: !5332)
!5334 = !DILocation(line: 1714, column: 13, scope: !5335)
!5335 = distinct !DILexicalBlock(scope: !5328, file: !238, line: 1713, column: 16)
!5336 = !DILocation(line: 1714, column: 31, scope: !5335, atomGroup: 3, atomRank: 1)
!5337 = !DILocation(line: 1715, column: 13, scope: !5335)
!5338 = !DILocation(line: 1715, column: 31, scope: !5335, atomGroup: 4, atomRank: 1)
!5339 = !DILocation(line: 0, scope: !1909, inlinedAt: !5340)
!5340 = distinct !DILocation(line: 1717, column: 9, scope: !5329)
!5341 = !DILocation(line: 0, scope: !1919, inlinedAt: !5342)
!5342 = distinct !DILocation(line: 1286, column: 5, scope: !1909, inlinedAt: !5340)
!5343 = !DILocation(line: 1276, column: 15, scope: !1931, inlinedAt: !5342)
!5344 = !DILocation(line: 1276, column: 18, scope: !1931, inlinedAt: !5342, atomGroup: 2, atomRank: 1)
!5345 = !DILocation(line: 1277, column: 22, scope: !1931, inlinedAt: !5342, atomGroup: 3, atomRank: 2)
!5346 = !DILocation(line: 0, scope: !1928, inlinedAt: !5342)
!5347 = !DILocation(line: 0, scope: !1919, inlinedAt: !5348)
!5348 = distinct !DILocation(line: 1287, column: 5, scope: !1909, inlinedAt: !5340)
!5349 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !5348)
!5350 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !5348, atomGroup: 5, atomRank: 1)
!5351 = !DILocation(line: 0, scope: !1928, inlinedAt: !5348)
!5352 = !DILocation(line: 0, scope: !1919, inlinedAt: !5353)
!5353 = distinct !DILocation(line: 1288, column: 5, scope: !1909, inlinedAt: !5340)
!5354 = !DILocation(line: 1279, column: 15, scope: !1939, inlinedAt: !5353)
!5355 = !DILocation(line: 1279, column: 20, scope: !1939, inlinedAt: !5353, atomGroup: 5, atomRank: 1)
!5356 = !DILocation(line: 0, scope: !1928, inlinedAt: !5353)
!5357 = !DILocation(line: 1718, column: 9, scope: !5329)
!5358 = !DILocation(line: 1719, column: 5, scope: !5329)
!5359 = !DILocation(line: 1720, column: 1, scope: !5316, atomGroup: 5, atomRank: 1)
!5360 = distinct !DISubprogram(name: "BtlRes_FreeSingle", scope: !238, file: !238, line: 1723, type: !5361, scopeLine: 1723, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5363, keyInstructions: true)
!5361 = !DISubroutineType(types: !5362)
!5362 = !{null, !1528}
!5363 = !{!5364}
!5364 = !DILocalVariable(name: "slot", arg: 1, scope: !5360, file: !238, line: 1723, type: !1528)
!5365 = !DILocation(line: 0, scope: !5360)
!5366 = !DILocation(line: 0, scope: !2046, inlinedAt: !5367)
!5367 = distinct !DILocation(line: 1724, column: 5, scope: !5360)
!5368 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !5367)
!5369 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !5367, atomGroup: 2, atomRank: 2)
!5370 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !5367, atomGroup: 2, atomRank: 1)
!5371 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !5367)
!5372 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !5367)
!5373 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !5367, atomGroup: 4, atomRank: 1)
!5374 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !5367)
!5375 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !5367, atomGroup: 5, atomRank: 1)
!5376 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !5367)
!5377 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !5367, atomGroup: 6, atomRank: 1)
!5378 = !DILocation(line: 1301, column: 5, scope: !2060, inlinedAt: !5367)
!5379 = !DILocation(line: 1725, column: 22, scope: !5360)
!5380 = !DILocation(line: 0, scope: !2046, inlinedAt: !5381)
!5381 = distinct !DILocation(line: 1725, column: 5, scope: !5360)
!5382 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !5381)
!5383 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !5381, atomGroup: 2, atomRank: 2)
!5384 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !5381, atomGroup: 2, atomRank: 1)
!5385 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !5381)
!5386 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !5381)
!5387 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !5381, atomGroup: 4, atomRank: 1)
!5388 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !5381)
!5389 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !5381, atomGroup: 5, atomRank: 1)
!5390 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !5381)
!5391 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !5381, atomGroup: 6, atomRank: 1)
!5392 = !DILocation(line: 1301, column: 5, scope: !2060, inlinedAt: !5381)
!5393 = !DILocation(line: 1726, column: 22, scope: !5360)
!5394 = !DILocation(line: 0, scope: !2046, inlinedAt: !5395)
!5395 = distinct !DILocation(line: 1726, column: 5, scope: !5360)
!5396 = !DILocation(line: 1295, column: 15, scope: !2056, inlinedAt: !5395)
!5397 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !5395, atomGroup: 2, atomRank: 2)
!5398 = !DILocation(line: 1295, column: 19, scope: !2056, inlinedAt: !5395, atomGroup: 2, atomRank: 1)
!5399 = !DILocation(line: 1296, column: 19, scope: !2060, inlinedAt: !5395)
!5400 = !DILocation(line: 1296, column: 9, scope: !2060, inlinedAt: !5395)
!5401 = !DILocation(line: 1298, column: 19, scope: !2060, inlinedAt: !5395, atomGroup: 4, atomRank: 1)
!5402 = !DILocation(line: 1299, column: 15, scope: !2060, inlinedAt: !5395)
!5403 = !DILocation(line: 1299, column: 20, scope: !2060, inlinedAt: !5395, atomGroup: 5, atomRank: 1)
!5404 = !DILocation(line: 1300, column: 15, scope: !2060, inlinedAt: !5395)
!5405 = !DILocation(line: 1300, column: 18, scope: !2060, inlinedAt: !5395, atomGroup: 6, atomRank: 1)
!5406 = !DILocation(line: 1301, column: 5, scope: !2060, inlinedAt: !5395)
!5407 = !DILocation(line: 1727, column: 5, scope: !5360)
!5408 = !DILocation(line: 1728, column: 1, scope: !5360, atomGroup: 1, atomRank: 1)
!5409 = !DISubprogram(name: "Port_StoryDetachedClear", scope: !238, file: !238, line: 1733, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5410 = distinct !DISubprogram(name: "Port_StoryDetachedPrepare", scope: !238, file: !238, line: 1734, type: !399, scopeLine: 1734, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!5411 = !DILocation(line: 1734, column: 41, scope: !5412)
!5412 = distinct !DILexicalBlock(scope: !5410, file: !238, line: 1734, column: 41)
!5413 = !DILocation(line: 1734, column: 57, scope: !5412, atomGroup: 1, atomRank: 2)
!5414 = !DILocation(line: 1734, column: 57, scope: !5412, atomGroup: 1, atomRank: 1)
!5415 = !DILocation(line: 1734, column: 77, scope: !5412, atomGroup: 2, atomRank: 2)
!5416 = !DILocation(line: 1734, column: 76, scope: !5412, atomGroup: 2, atomRank: 1)
!5417 = !DILocation(line: 1734, column: 60, scope: !5412)
!5418 = !DILocation(line: 1734, column: 112, scope: !5410, atomGroup: 3, atomRank: 1)
!5419 = distinct !DISubprogram(name: "Port_StoryDetachedReady", scope: !238, file: !238, line: 1735, type: !5420, scopeLine: 1735, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!5420 = !DISubroutineType(types: !5421)
!5421 = !{!21}
!5422 = !DILocation(line: 1735, column: 79, scope: !5419)
!5423 = !DILocation(line: 1735, column: 95, scope: !5419, atomGroup: 2, atomRank: 2)
!5424 = !DILocation(line: 1735, column: 98, scope: !5419, atomGroup: 2, atomRank: 1)
!5425 = !DILocation(line: 1735, column: 100, scope: !5419)
!5426 = !DILocation(line: 1735, column: 98, scope: !5419)
!5427 = !DILocation(line: 1735, column: 98, scope: !5419, atomGroup: 1, atomRank: 2)
!5428 = !DILocation(line: 0, scope: !5419)
!5429 = !DILocation(line: 1735, column: 72, scope: !5419, atomGroup: 1, atomRank: 1)
!5430 = !DISubprogram(name: "File_UpdateRequests", scope: !238, file: !238, line: 1735, type: !563, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5431 = distinct !DISubprogram(name: "Port_StoryDetachedSpawn", scope: !238, file: !238, line: 1736, type: !5432, scopeLine: 1736, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5434, keyInstructions: true)
!5432 = !DISubroutineType(types: !5433)
!5433 = !{!21, !21, !21, !57}
!5434 = !{!5435, !5436, !5437, !5438, !5439, !5440, !5443, !5444, !5445}
!5435 = !DILocalVariable(name: "source", arg: 1, scope: !5431, file: !238, line: 1736, type: !21)
!5436 = !DILocalVariable(name: "unused", arg: 2, scope: !5431, file: !238, line: 1736, type: !21)
!5437 = !DILocalVariable(name: "floor", arg: 3, scope: !5431, file: !238, line: 1736, type: !57)
!5438 = !DILocalVariable(name: "r", scope: !5431, file: !238, line: 1736, type: !319)
!5439 = !DILocalVariable(name: "o", scope: !5431, file: !238, line: 1736, type: !389)
!5440 = !DILocalVariable(name: "__r2l36", scope: !5441, file: !238, line: 1736, type: !57)
!5441 = distinct !DILexicalBlock(scope: !5442, file: !238, line: 1736, column: 431)
!5442 = distinct !DILexicalBlock(scope: !5431, file: !238, line: 1736, column: 429)
!5443 = !DILocalVariable(name: "__r2l37", scope: !5441, file: !238, line: 1736, type: !57)
!5444 = !DILocalVariable(name: "__r2l38", scope: !5441, file: !238, line: 1736, type: !21)
!5445 = !DILocalVariable(name: "__r2l39", scope: !5441, file: !238, line: 1736, type: !21)
!5446 = !DILocation(line: 0, scope: !5431)
!5447 = !DILocation(line: 1736, column: 218, scope: !5448)
!5448 = distinct !DILexicalBlock(scope: !5431, file: !238, line: 1736, column: 218)
!5449 = !DILocation(line: 1736, column: 234, scope: !5448, atomGroup: 1, atomRank: 2)
!5450 = !DILocation(line: 1736, column: 237, scope: !5448, atomGroup: 1, atomRank: 1)
!5451 = !DILocation(line: 1735, column: 100, scope: !5419, inlinedAt: !5452)
!5452 = distinct !DILocation(line: 1736, column: 240, scope: !5448)
!5453 = !DILocation(line: 1735, column: 98, scope: !5419, inlinedAt: !5452)
!5454 = !DILocation(line: 1736, column: 265, scope: !5448, atomGroup: 2, atomRank: 1)
!5455 = !DILocation(line: 1736, column: 286, scope: !5448)
!5456 = !DILocation(line: 1736, column: 271, scope: !5448, atomGroup: 3, atomRank: 3)
!5457 = !DILocation(line: 1736, column: 271, scope: !5448, atomGroup: 3, atomRank: 2)
!5458 = !DILocation(line: 1736, column: 270, scope: !5448, atomGroup: 4, atomRank: 2)
!5459 = !DILocation(line: 1736, column: 265, scope: !5448, atomGroup: 4, atomRank: 1)
!5460 = !DILocation(line: 0, scope: !1582, inlinedAt: !5461)
!5461 = distinct !DILocation(line: 1736, column: 331, scope: !5431)
!5462 = !DILocation(line: 567, column: 14, scope: !1582, inlinedAt: !5461, atomGroup: 1, atomRank: 2)
!5463 = !DILocation(line: 570, column: 12, scope: !1594, inlinedAt: !5461, atomGroup: 2, atomRank: 2)
!5464 = !DILocation(line: 570, column: 12, scope: !1594, inlinedAt: !5461, atomGroup: 2, atomRank: 1)
!5465 = !DILocation(line: 0, scope: !1451, inlinedAt: !5466)
!5466 = distinct !DILocation(line: 573, column: 11, scope: !1582, inlinedAt: !5461)
!5467 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !5466)
!5468 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !5466, atomGroup: 1, atomRank: 3)
!5469 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !5466, atomGroup: 1, atomRank: 2)
!5470 = !DILocation(line: 574, column: 5, scope: !1582, inlinedAt: !5461)
!5471 = !DILocation(line: 1736, column: 330, scope: !5431, atomGroup: 6, atomRank: 1)
!5472 = !DILocation(line: 0, scope: !1451, inlinedAt: !5473)
!5473 = distinct !DILocation(line: 1736, column: 385, scope: !5431)
!5474 = !DILocation(line: 514, column: 12, scope: !1451, inlinedAt: !5473, atomGroup: 1, atomRank: 3)
!5475 = !DILocation(line: 1736, column: 417, scope: !5431)
!5476 = !DILocation(line: 1736, column: 423, scope: !5431, atomGroup: 10, atomRank: 1)
!5477 = !DILocation(line: 1736, column: 456, scope: !5441, atomGroup: 11, atomRank: 2)
!5478 = !DILocation(line: 0, scope: !5441)
!5479 = !DILocation(line: 1736, column: 541, scope: !5441, atomGroup: 13, atomRank: 2)
!5480 = !DILocation(line: 1736, column: 592, scope: !5441)
!5481 = !DILocation(line: 1736, column: 430, scope: !5442, atomGroup: 15, atomRank: 2)
!5482 = !DILocation(line: 1736, column: 429, scope: !5442, atomGroup: 15, atomRank: 1)
!5483 = !DILocation(line: 1736, column: 674, scope: !5484)
!5484 = distinct !DILexicalBlock(scope: !5442, file: !238, line: 1736, column: 658)
!5485 = !DILocation(line: 1736, column: 659, scope: !5484)
!5486 = !DILocation(line: 1736, column: 712, scope: !5484, atomGroup: 17, atomRank: 1)
!5487 = !DILocation(line: 1736, scope: !5431, atomGroup: 16, atomRank: 1)
!5488 = !DILocation(line: 1736, column: 753, scope: !5431, atomGroup: 20, atomRank: 1)
!5489 = !DILocation(line: 1736, scope: !5431, atomGroup: 5, atomRank: 1)
!5490 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !238, file: !238, line: 1736, type: !5491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5491 = !DISubroutineType(types: !5492)
!5492 = !{!57, !21}
!5493 = !DISubprogram(name: "Port_StoryDetachedCapture", scope: !238, file: !238, line: 1736, type: !5494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5494 = !DISubroutineType(types: !5495)
!5495 = !{!21, !21, !21, !57, !57}
!5496 = !DISubprogram(name: "Port_StoryTienArmSceneActive", scope: !238, file: !238, line: 1737, type: !5420, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5497 = !DISubprogram(name: "Port_StoryDetachedMove", scope: !238, file: !238, line: 1737, type: !399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5498 = !DISubprogram(name: "Port_FightExtras", scope: !238, file: !238, line: 523, type: !5420, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5499 = !DISubprogram(name: "Port_GameBigFree", scope: !238, file: !238, line: 277, type: !5500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5500 = !DISubroutineType(types: !5501)
!5501 = !{!21, !54}
!5502 = !DISubprogram(name: "Port_HeapFree", scope: !238, file: !238, line: 1575, type: !5503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5503 = !DISubroutineType(types: !5504)
!5504 = !{!21, !5505}
!5505 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)

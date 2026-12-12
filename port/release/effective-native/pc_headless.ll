; ModuleID = '/src/port/src/headless.c'
source_filename = "/src/port/src/headless.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon.1 = type { i32, i32, i32, i32, i32, i32, [2 x i32], [2 x [3 x i32]] }
%struct.anon.3 = type { [2 x i32], [2 x [3 x i32]], i32, i64 }

@sMenuScene3D = internal unnamed_addr global i32 0, align 4, !dbg !0
@gPortMenuMode = common dso_local local_unnamed_addr global i32 0, align 4, !dbg !400
@.str = private unnamed_addr constant [11 x i8] c"BT3_REPLAY\00", align 1, !dbg !24
@.str.1 = private unnamed_addr constant [9 x i8] c"BT3_DEMO\00", align 1, !dbg !30
@__wrap_Progress_Main.selected = internal unnamed_addr global i1 false, align 4, !dbg !437
@.str.2 = private unnamed_addr constant [17 x i8] c"BT3_SELECT_PROBE\00", align 1, !dbg !85
@gProgress = external local_unnamed_addr global i32, align 4
@gSaveData = external local_unnamed_addr global i32, align 4
@sNetEntered = internal unnamed_addr global i1 false, align 4, !dbg !438
@.str.3 = private unnamed_addr constant [38 x i8] c"bt3: net: rules: %s%s, time limit %s\0A\00", align 1, !dbg !90
@.str.4 = private unnamed_addr constant [14 x i8] c"single battle\00", align 1, !dbg !95
@.str.5 = private unnamed_addr constant [12 x i8] c"team battle\00", align 1, !dbg !100
@.str.6 = private unnamed_addr constant [10 x i8] c"DP battle\00", align 1, !dbg !105
@.str.7 = private unnamed_addr constant [6 x i8] c" (10)\00", align 1, !dbg !110
@.str.8 = private unnamed_addr constant [6 x i8] c" (15)\00", align 1, !dbg !115
@.str.9 = private unnamed_addr constant [6 x i8] c" (20)\00", align 1, !dbg !117
@.str.10 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !119
@.str.11 = private unnamed_addr constant [3 x i8] c"60\00", align 1, !dbg !124
@.str.12 = private unnamed_addr constant [3 x i8] c"90\00", align 1, !dbg !129
@.str.13 = private unnamed_addr constant [4 x i8] c"180\00", align 1, !dbg !131
@.str.14 = private unnamed_addr constant [4 x i8] c"240\00", align 1, !dbg !134
@.str.15 = private unnamed_addr constant [5 x i8] c"none\00", align 1, !dbg !136
@sFromMenu = internal unnamed_addr global i1 false, align 4, !dbg !439
@sBattles = internal unnamed_addr global i32 0, align 4, !dbg !396
@.str.16 = private unnamed_addr constant [22 x i8] c"bt3: battle finished\0A\00", align 1, !dbg !141
@__wrap_Progress_Main.buf = internal global [109568 x i8] zeroinitializer, align 16, !dbg !146
@.str.17 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !152
@.str.18 = private unnamed_addr constant [50 x i8] c"bt3: cannot read replay %s (0x%X bytes expected)\0A\00", align 1, !dbg !154
@.str.19 = private unnamed_addr constant [46 x i8] c"bt3: %s is not a replay this version accepts\0A\00", align 1, !dbg !159
@.str.20 = private unnamed_addr constant [16 x i8] c"bt3: replay %s\0A\00", align 1, !dbg !164
@.str.21 = private unnamed_addr constant [21 x i8] c"BT3_BIG_BEAM_FIXTURE\00", align 1, !dbg !169
@.str.22 = private unnamed_addr constant [9 x i8] c"%d,%d,%d\00", align 1, !dbg !174
@.str.23 = private unnamed_addr constant [35 x i8] c"bt3: invalid private beam fixture\0A\00", align 1, !dbg !176
@.str.24 = private unnamed_addr constant [26 x i8] c"bt3: attract-demo battle\0A\00", align 1, !dbg !181
@.str.25 = private unnamed_addr constant [10 x i8] c"BT3_CHARA\00", align 1, !dbg !186
@.str.26 = private unnamed_addr constant [12 x i8] c"BT3_COSTUME\00", align 1, !dbg !188
@.str.27 = private unnamed_addr constant [12 x i8] c"BT3_VARIANT\00", align 1, !dbg !190
@.str.28 = private unnamed_addr constant [41 x i8] c"bt3: side 0 is character %d, costume %d\0A\00", align 1, !dbg !192
@gPortNetMenuRequest = common dso_local global i32 0, align 4, !dbg !418
@.str.29 = private unnamed_addr constant [15 x i8] c"BT3_MENU_ITEM4\00", align 1, !dbg !197
@sNetArrivedAt = internal unnamed_addr global i32 0, align 4, !dbg !409
@gBtlSeq = external local_unnamed_addr global i32, align 4
@Port_Trace.every = internal unnamed_addr global i32 -1, align 4, !dbg !202
@.str.30 = private unnamed_addr constant [9 x i8] c"BT3_HASH\00", align 1, !dbg !295
@gPortRandNext = external local_unnamed_addr global i64, align 8
@gPortUnlockAll = common dso_local global i32 0, align 4, !dbg !402
@gPortUnlockDone = common dso_local global i32 0, align 4, !dbg !405
@.str.31 = private unnamed_addr constant [43 x i8] c"bt3: content unlocked; progress preserved\0A\00", align 1, !dbg !297
@.str.32 = private unnamed_addr constant [10 x i8] c"BT3_TRACE\00", align 1, !dbg !302
@.str.33 = private unnamed_addr constant [7 x i8] c"BT3_AT\00", align 1, !dbg !304
@Port_Trace.last = internal unnamed_addr global i32 -1, align 4, !dbg !309
@.str.34 = private unnamed_addr constant [23 x i8] c"port/build/heap_%u.bin\00", align 1, !dbg !311
@.str.35 = private unnamed_addr constant [3 x i8] c"wb\00", align 1, !dbg !316
@.str.36 = private unnamed_addr constant [48 x i8] c"bt3: tick %u (vblank %u, seq %d): hp %d %d; %s\0A\00", align 1, !dbg !318
@.str.37 = private unnamed_addr constant [9 x i8] c"BT3_DUMP\00", align 1, !dbg !323
@Port_Trace.since = internal unnamed_addr global i32 0, align 4, !dbg !325
@.str.38 = private unnamed_addr constant [80 x i8] c"bt3: end of battle: gBtlSeq %p clock %08x %08x %08x %08x hp %d %d; heap dumped\0A\00", align 1, !dbg !327
@.str.39 = private unnamed_addr constant [14 x i8] c"BT3_TRACE_SEQ\00", align 1, !dbg !332
@Port_Trace.last.40 = internal unnamed_addr global i32 -1, align 4, !dbg !334
@.str.41 = private unnamed_addr constant [43 x i8] c"seq: state %d begins at vertical blank %u\0A\00", align 1, !dbg !336
@.str.42 = private unnamed_addr constant [13 x i8] c"BT3_CAMCHECK\00", align 1, !dbg !338
@gStgColMesh = external local_unnamed_addr global ptr, align 8
@.str.43 = private unnamed_addr constant [111 x i8] c"camcheck: vblank %u, eye (%.2f %.2f %.2f) target (%.2f %.2f %.2f), %d polygons (counts in the header: %d, %d)\0A\00", align 1, !dbg !343
@.str.44 = private unnamed_addr constant [87 x i8] c"camcheck:   polygon %d crosses the line of sight at %.3f of the way (first word %08x)\0A\00", align 1, !dbg !348
@.str.45 = private unnamed_addr constant [116 x i8] c"camcheck: %d polygons cross the line of sight; the game's sweep (eye -> target) returns %d, fraction %.3f, zone %d\0A\00", align 1, !dbg !353
@.str.46 = private unnamed_addr constant [93 x i8] c"camcheck: the game's sweep the other way (target -> eye) returns %d, fraction %.3f, zone %d\0A\00", align 1, !dbg !358
@.str.47 = private unnamed_addr constant [14 x i8] c"BT3_TRACE_CAM\00", align 1, !dbg !363
@.str.48 = private unnamed_addr constant [44 x i8] c"cam tick %u eye %08x %08x %08x ground %08x\0A\00", align 1, !dbg !365
@.str.49 = private unnamed_addr constant [94 x i8] c"vb %7u seq %d clock %08x %08x %08x %08x | hp %6d %6d | p0 %08x %08x %08x | p1 %08x %08x %08x\0A\00", align 1, !dbg !370
@Port_SongDebug.last = internal global [6 x i32] [i32 -99, i32 -99, i32 -99, i32 -99, i32 -99, i32 -99], align 16, !dbg !375
@.str.50 = private unnamed_addr constant [15 x i8] c"BT3_SONG_DEBUG\00", align 1, !dbg !389
@.str.51 = private unnamed_addr constant [95 x i8] c"song name: menu state %d, added song %d, parent at %d,%d, clip offset %d,%d -> drawn at %d,%d\0A\00", align 1, !dbg !391
@gPortStageReplaceCount = common dso_local local_unnamed_addr global i32 0, align 4, !dbg !411
@gPortReplaceOld = common dso_local local_unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !413
@gPortReplaceNew = common dso_local local_unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !416
@port_stage_replace_init.done = internal unnamed_addr global i1 false, align 4, !dbg !440
@.str.52 = private unnamed_addr constant [18 x i8] c"BT3_STAGE_REPLACE\00", align 1, !dbg !432
@switch.table.__wrap_Progress_Main.rel = private unnamed_addr constant [4 x i32] [i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.11 to i64), i64 ptrtoint (ptr @switch.table.__wrap_Progress_Main.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.12 to i64), i64 ptrtoint (ptr @switch.table.__wrap_Progress_Main.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.13 to i64), i64 ptrtoint (ptr @switch.table.__wrap_Progress_Main.rel to i64)) to i32), i32 trunc (i64 sub (i64 ptrtoint (ptr @.str.14 to i64), i64 ptrtoint (ptr @switch.table.__wrap_Progress_Main.rel to i64)) to i32)], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_MenuScene3D(i32 noundef %0) local_unnamed_addr #0 !dbg !449 {
    #dbg_value(i32 %0, !453, !DIExpression(), !454)
  %2 = icmp ne i32 %0, 0, !dbg !455
  %3 = zext i1 %2 to i32, !dbg !456
    #dbg_value(i32 %3, !453, !DIExpression(), !454)
  %4 = load i32, ptr @sMenuScene3D, align 4, !dbg !457
  %5 = icmp eq i32 %4, %3, !dbg !459
  br i1 %5, label %9, label %6, !dbg !460

6:                                                ; preds = %1
  store i32 %3, ptr @sMenuScene3D, align 4, !dbg !461
  %7 = xor i1 %2, true, !dbg !463
  %8 = zext i1 %7 to i32, !dbg !464
  store i32 %8, ptr @gPortMenuMode, align 4, !dbg !465
  br label %9, !dbg !466

9:                                                ; preds = %6, %1
  ret void, !dbg !467
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Progress_Main(i32 noundef %0) local_unnamed_addr #1 !dbg !37 {
  %2 = alloca ptr, align 8, !DIAssignID !468
  %3 = alloca i32, align 4, !DIAssignID !469
    #dbg_assign(i1 poison, !49, !DIExpression(), !469, ptr %3, !DIExpression(), !470)
  %4 = alloca i32, align 4, !DIAssignID !471
    #dbg_assign(i1 poison, !53, !DIExpression(), !471, ptr %4, !DIExpression(), !470)
  %5 = alloca i32, align 4, !DIAssignID !472
    #dbg_assign(i1 poison, !54, !DIExpression(), !472, ptr %5, !DIExpression(), !470)
  %6 = alloca [4 x i32], align 16, !DIAssignID !473
    #dbg_assign(i1 poison, !55, !DIExpression(), !473, ptr %6, !DIExpression(), !474)
  %7 = alloca i32, align 4, !DIAssignID !475
    #dbg_assign(i1 poison, !79, !DIExpression(), !475, ptr %7, !DIExpression(), !476)
  %8 = alloca i32, align 4, !DIAssignID !477
    #dbg_assign(i1 poison, !83, !DIExpression(), !477, ptr %8, !DIExpression(), !476)
  %9 = alloca i32, align 4, !DIAssignID !478
    #dbg_assign(i1 poison, !84, !DIExpression(), !478, ptr %9, !DIExpression(), !476)
    #dbg_value(i32 %0, !41, !DIExpression(), !479)
  tail call void @PortStages_Init() #12, !dbg !480
  tail call void @PortSongs_Init() #12, !dbg !481
  tail call void @Port_VerifyStart() #12, !dbg !482
    #dbg_assign(i1 poison, !427, !DIExpression(), !468, ptr %2, !DIExpression(), !484)
  %10 = load i1, ptr @port_stage_replace_init.done, align 4, !dbg !486
  br i1 %10, label %60, label %11, !dbg !488

11:                                               ; preds = %1
  store i1 true, ptr @port_stage_replace_init.done, align 4, !dbg !489
  %12 = tail call ptr @getenv(ptr noundef nonnull @.str.52) #12, !dbg !490
    #dbg_value(ptr %12, !426, !DIExpression(), !491)
  %13 = icmp eq ptr %12, null, !dbg !492
  br i1 %13, label %60, label %14, !dbg !493

14:                                               ; preds = %11
  %15 = load i32, ptr @gPortStageReplaceCount, align 4
    #dbg_value(ptr %12, !426, !DIExpression(), !491)
  %16 = load i8, ptr %12, align 1, !dbg !494
  %17 = icmp ne i8 %16, 0, !dbg !495
  %18 = icmp slt i32 %15, 16
  %19 = select i1 %17, i1 %18, i1 false, !dbg !496
  br i1 %19, label %20, label %60, !dbg !496

20:                                               ; preds = %14, %55
  %21 = phi ptr [ %50, %55 ], [ %12, %14 ]
    #dbg_value(ptr %21, !426, !DIExpression(), !491)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !497
  %22 = call i32 @strtol(ptr noundef nonnull %21, ptr noundef nonnull %2, i32 noundef 0) #12, !dbg !498
    #dbg_value(i32 %22, !429, !DIExpression(), !484)
  %23 = load ptr, ptr %2, align 8, !dbg !499
  %24 = icmp eq ptr %23, %21, !dbg !501
  br i1 %24, label %54, label %25, !dbg !502

25:                                               ; preds = %20, %28
  %26 = phi ptr [ %29, %28 ], [ %23, %20 ], !dbg !484
    #dbg_value(ptr %26, !426, !DIExpression(), !491)
  %27 = load i8, ptr %26, align 1, !dbg !503
  switch i8 %27, label %32 [
    i8 32, label %28
    i8 61, label %30
  ], !dbg !504

28:                                               ; preds = %25
  %29 = getelementptr inbounds nuw i8, ptr %26, i64 1, !dbg !505
    #dbg_value(ptr %29, !426, !DIExpression(), !491)
  br label %25, !dbg !507, !llvm.loop !508

30:                                               ; preds = %25
  %31 = getelementptr inbounds nuw i8, ptr %26, i64 1, !dbg !510
    #dbg_value(ptr %31, !426, !DIExpression(), !491)
  br label %32, !dbg !513

32:                                               ; preds = %25, %30
  %33 = phi ptr [ %31, %30 ], [ %26, %25 ]
  br label %34, !dbg !514

34:                                               ; preds = %32, %34
  %35 = phi ptr [ %38, %34 ], [ %33, %32 ], !dbg !484
    #dbg_value(ptr %35, !426, !DIExpression(), !491)
  %36 = load i8, ptr %35, align 1, !dbg !515
  %37 = icmp eq i8 %36, 32, !dbg !516
  %38 = getelementptr inbounds nuw i8, ptr %35, i64 1, !dbg !517
    #dbg_value(ptr %38, !426, !DIExpression(), !491)
  br i1 %37, label %34, label %39, !dbg !519, !llvm.loop !520

39:                                               ; preds = %34
  %40 = call i32 @strtol(ptr noundef nonnull %35, ptr noundef nonnull %2, i32 noundef 0) #12, !dbg !522
    #dbg_value(i32 %40, !431, !DIExpression(), !484)
  %41 = load ptr, ptr %2, align 8, !dbg !523
  %42 = icmp eq ptr %41, %35, !dbg !525
  br i1 %42, label %54, label %43, !dbg !526

43:                                               ; preds = %39
    #dbg_value(ptr %41, !426, !DIExpression(), !491)
  %44 = load i32, ptr @gPortStageReplaceCount, align 4, !dbg !527
  %45 = sext i32 %44 to i64, !dbg !528
  %46 = getelementptr inbounds i32, ptr @gPortReplaceOld, i64 %45, !dbg !528
  store i32 %22, ptr %46, align 4, !dbg !529
  %47 = getelementptr inbounds i32, ptr @gPortReplaceNew, i64 %45, !dbg !530
  store i32 %40, ptr %47, align 4, !dbg !531
  %48 = add nsw i32 %44, 1, !dbg !532
  store i32 %48, ptr @gPortStageReplaceCount, align 4, !dbg !533
  br label %49, !dbg !534

49:                                               ; preds = %52, %43
  %50 = phi ptr [ %41, %43 ], [ %53, %52 ], !dbg !484
    #dbg_value(ptr %50, !426, !DIExpression(), !491)
  %51 = load i8, ptr %50, align 1, !dbg !535
  switch i8 %51, label %55 [
    i8 44, label %52
    i8 32, label %52
  ], !dbg !536

52:                                               ; preds = %49, %49
  %53 = getelementptr inbounds nuw i8, ptr %50, i64 1, !dbg !537
    #dbg_value(ptr %53, !426, !DIExpression(), !491)
  br label %49, !dbg !534, !llvm.loop !539

54:                                               ; preds = %39, %20
    #dbg_value(ptr poison, !426, !DIExpression(), !491)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !541
  br label %60

55:                                               ; preds = %49
    #dbg_value(ptr %50, !426, !DIExpression(), !491)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !541
  %56 = load i8, ptr %50, align 1, !dbg !494
  %57 = icmp ne i8 %56, 0, !dbg !542
  %58 = icmp slt i32 %44, 15
  %59 = and i1 %57, %58, !dbg !543
  br i1 %59, label %20, label %60, !dbg !543

60:                                               ; preds = %55, %14, %1, %11, %54
  %61 = call ptr @getenv(ptr noundef nonnull @.str) #12, !dbg !544
    #dbg_value(ptr %61, !42, !DIExpression(), !479)
  %62 = icmp eq ptr %61, null, !dbg !545
  br i1 %62, label %63, label %163, !dbg !546

63:                                               ; preds = %60
  %64 = call ptr @getenv(ptr noundef nonnull @.str.1) #12, !dbg !547
  %65 = icmp eq ptr %64, null, !dbg !548
  br i1 %65, label %66, label %159, !dbg !549

66:                                               ; preds = %63
  %67 = call ptr @getenv(ptr noundef nonnull @.str.2) #12, !dbg !550
  %68 = icmp eq ptr %67, null, !dbg !553
  %69 = load i1, ptr @__wrap_Progress_Main.selected, align 4
  %70 = select i1 %68, i1 true, i1 %69, !dbg !554
  %71 = xor i1 %70, true, !dbg !554
  %72 = load ptr addrspace(271), ptr @gProgress, align 4
  %73 = icmp ne ptr addrspace(271) %72, null
  %74 = select i1 %71, i1 %73, i1 false, !dbg !554
  %75 = load ptr addrspace(271), ptr @gSaveData, align 4
  %76 = icmp ne ptr addrspace(271) %75, null
  %77 = select i1 %74, i1 %76, i1 false, !dbg !554
  br i1 %77, label %78, label %91, !dbg !554

78:                                               ; preds = %66
  store i1 true, ptr @__wrap_Progress_Main.selected, align 4, !dbg !555
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 20, !dbg !557
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !558
  %81 = and i32 %80, -65, !dbg !559
  store i32 %81, ptr addrspace(271) %79, align 4, !dbg !560
  %82 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !561
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !561
  call void @Save_UnlockAll(ptr noundef %83) #12, !dbg !562
  %84 = call i32 @Port_ModesChoosePlayers(i32 noundef 0, i32 noundef 1) #12, !dbg !563
  %85 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !564
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 24, !dbg !565
  store i32 %84, ptr addrspace(271) %86, align 4, !dbg !566
  %87 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !567
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !568
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 1568, !dbg !568
  store i32 0, ptr %89, align 4, !dbg !569
  %90 = getelementptr inbounds nuw i8, ptr %88, i64 1572, !dbg !570
  store i32 1, ptr %90, align 4, !dbg !571
  br label %91, !dbg !572

91:                                               ; preds = %78, %66
  %92 = call i32 @Port_NetSession() #12, !dbg !573
  %93 = icmp eq i32 %92, 0, !dbg !574
  %94 = load i1, ptr @sNetEntered, align 4
  %95 = select i1 %93, i1 true, i1 %94, !dbg !575
  %96 = xor i1 %95, true, !dbg !575
  %97 = load ptr addrspace(271), ptr @gProgress, align 4
  %98 = icmp ne ptr addrspace(271) %97, null
  %99 = select i1 %96, i1 %98, i1 false, !dbg !575
  %100 = load ptr addrspace(271), ptr @gSaveData, align 4
  %101 = icmp ne ptr addrspace(271) %100, null
  %102 = select i1 %99, i1 %101, i1 false, !dbg !575
  br i1 %102, label %103, label %157, !dbg !575

103:                                              ; preds = %91
  store i1 true, ptr @sNetEntered, align 4, !dbg !576
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !577
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !577
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !577
  call void @Port_NetRules(ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %5) #12, !dbg !578
  %104 = load i32, ptr %3, align 4, !dbg !579
  %105 = icmp eq i32 %104, 0, !dbg !580
  %106 = select i1 %105, i32 39, i32 40, !dbg !581
  %107 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !582
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 24, !dbg !583
  store i32 %106, ptr addrspace(271) %108, align 4, !dbg !584
  %109 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !585
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !586
  %111 = getelementptr inbounds nuw i8, ptr %110, i64 1568, !dbg !586
  store i32 1, ptr %111, align 4, !dbg !587
  %112 = load i32, ptr %3, align 4, !dbg !588
  %113 = getelementptr inbounds nuw i8, ptr %110, i64 1572, !dbg !589
  store i32 %112, ptr %113, align 4, !dbg !590
  %114 = load i32, ptr %4, align 4, !dbg !591
  %115 = getelementptr inbounds nuw i8, ptr %110, i64 1584, !dbg !592
  store i32 %114, ptr %115, align 4, !dbg !593
  %116 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !594
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !594
  call void @Save_UnlockAll(ptr noundef %117) #12, !dbg !595
  %118 = load i32, ptr %5, align 4, !dbg !596
  %119 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !597
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !598
  %121 = getelementptr inbounds nuw i8, ptr %120, i64 3124, !dbg !598
  store i32 %118, ptr %121, align 4, !dbg !599
  %122 = call i32 @Port_NetSeed() #12, !dbg !600
  %123 = icmp eq i32 %122, 0, !dbg !601
  br i1 %123, label %133, label %124, !dbg !602

124:                                              ; preds = %103
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !603
  %125 = call i32 @Port_NetSeed() #12, !dbg !604
  call void @Port_Srand(i32 noundef %125) #12, !dbg !605
    #dbg_value(i64 0, !62, !DIExpression(), !474)
  %126 = call i32 @Port_Rand() #12, !dbg !606
  store i32 %126, ptr %6, align 16, !dbg !609
    #dbg_value(i64 1, !62, !DIExpression(), !474)
  %127 = call i32 @Port_Rand() #12, !dbg !610
  %128 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !611
  store i32 %127, ptr %128, align 4, !dbg !612
    #dbg_value(i64 2, !62, !DIExpression(), !474)
  %129 = call i32 @Port_Rand() #12, !dbg !613
  %130 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !611
  store i32 %129, ptr %130, align 8, !dbg !614
    #dbg_value(i64 3, !62, !DIExpression(), !474)
  %131 = call i32 @Port_Rand() #12, !dbg !615
  %132 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !611
  store i32 %131, ptr %132, align 4, !dbg !616
    #dbg_value(i64 4, !62, !DIExpression(), !474)
  call void @Rand_SeedByArray(ptr noundef nonnull %6, i32 noundef 4) #12, !dbg !617
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !618
  br label %133, !dbg !619

133:                                              ; preds = %124, %103
  %134 = call ptr @__acrt_iob_func(i32 noundef 2) #12, !dbg !620
  %135 = load i32, ptr %3, align 4, !dbg !621
  %136 = icmp eq i32 %135, 0, !dbg !622
  %137 = icmp eq i32 %135, 1, !dbg !623
  %138 = select i1 %137, ptr @.str.5, ptr @.str.6, !dbg !623
  %139 = select i1 %136, ptr @.str.4, ptr %138, !dbg !623
  %140 = icmp eq i32 %135, 2, !dbg !624
  br i1 %140, label %141, label %147, !dbg !625

141:                                              ; preds = %133
  %142 = load i32, ptr %4, align 4, !dbg !626
  %143 = icmp eq i32 %142, 0, !dbg !627
  br i1 %143, label %147, label %144, !dbg !628

144:                                              ; preds = %141
  %145 = icmp eq i32 %142, 1, !dbg !629
  %146 = select i1 %145, ptr @.str.8, ptr @.str.9, !dbg !630
  br label %147, !dbg !626

147:                                              ; preds = %133, %144, %141
  %148 = phi ptr [ @.str.7, %141 ], [ %146, %144 ], [ @.str.10, %133 ], !dbg !631
  %149 = load i32, ptr %5, align 4, !dbg !632
  %150 = icmp ult i32 %149, 4, !dbg !633
  br i1 %150, label %151, label %155, !dbg !633

151:                                              ; preds = %147
  %152 = zext nneg i32 %149 to i64, !dbg !633
  %153 = shl i64 %152, 2, !dbg !633
  %154 = call ptr @llvm.load.relative.i64(ptr @switch.table.__wrap_Progress_Main.rel, i64 %153), !dbg !633
  br label %155, !dbg !633

155:                                              ; preds = %147, %151
  %156 = phi ptr [ %154, %151 ], [ @.str.15, %147 ], !dbg !632
  call void (ptr, ptr, ...) @fprintf(ptr noundef %134, ptr noundef @.str.3, ptr noundef nonnull %139, ptr noundef nonnull %148, ptr noundef nonnull %156) #14, !dbg !634
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !635
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !635
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !635
  br label %157, !dbg !636

157:                                              ; preds = %155, %91
  store i32 1, ptr @gPortMenuMode, align 4, !dbg !637
  %158 = call i32 @__real_Progress_Main(i32 noundef %0) #12, !dbg !638
    #dbg_value(i32 %158, !45, !DIExpression(), !639)
  store i32 0, ptr @gPortMenuMode, align 4, !dbg !640
  store i1 true, ptr @sFromMenu, align 4, !dbg !641
  br label %233

159:                                              ; preds = %63
  %160 = load i32, ptr @sBattles, align 4, !dbg !642
  %161 = add nsw i32 %160, 1, !dbg !644
  store i32 %161, ptr @sBattles, align 4, !dbg !645
  %162 = icmp sgt i32 %160, 0, !dbg !646
  br i1 %162, label %167, label %183, !dbg !647

163:                                              ; preds = %60
  %164 = load i32, ptr @sBattles, align 4, !dbg !642
  %165 = add nsw i32 %164, 1, !dbg !648
  store i32 %165, ptr @sBattles, align 4, !dbg !649
  %166 = icmp sgt i32 %164, 0, !dbg !650
  br i1 %166, label %167, label %168, !dbg !651

167:                                              ; preds = %163, %159
  call void (ptr, ...) @printf(ptr noundef @.str.16) #14, !dbg !652
  call void @exit(i32 noundef 0) #15, !dbg !654
  unreachable, !dbg !654

168:                                              ; preds = %163
  %169 = call ptr @fopen(ptr noundef nonnull %61, ptr noundef nonnull @.str.17) #12, !dbg !655
    #dbg_value(ptr %169, !63, !DIExpression(), !656)
  %170 = icmp eq ptr %169, null, !dbg !657
  br i1 %170, label %174, label %171, !dbg !659

171:                                              ; preds = %168
  %172 = call i64 @fread(ptr noundef nonnull @__wrap_Progress_Main.buf, i64 noundef 1, i64 noundef 109568, ptr noundef nonnull %169) #12, !dbg !660
  %173 = icmp eq i64 %172, 109568, !dbg !661
  br i1 %173, label %176, label %174, !dbg !662

174:                                              ; preds = %171, %168
  %175 = call ptr @__acrt_iob_func(i32 noundef 2) #12, !dbg !663
  call void (ptr, ptr, ...) @fprintf(ptr noundef %175, ptr noundef @.str.18, ptr noundef nonnull %61, i32 noundef 109568) #14, !dbg !665
  call void @exit(i32 noundef 2) #15, !dbg !666
  unreachable, !dbg !666

176:                                              ; preds = %171
  %177 = call i32 @fclose(ptr noundef nonnull %169) #12, !dbg !667
  call void @Battle_ClearWork() #12, !dbg !668
  %178 = call i32 @BattleReplay_Load(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @__wrap_Progress_Main.buf, i64 56), i32 noundef 109480) #12, !dbg !669
  %179 = icmp eq i32 %178, 0, !dbg !671
  br i1 %179, label %180, label %182, !dbg !672

180:                                              ; preds = %176
  %181 = call ptr @__acrt_iob_func(i32 noundef 2) #12, !dbg !673
  call void (ptr, ptr, ...) @fprintf(ptr noundef %181, ptr noundef @.str.19, ptr noundef nonnull %61) #14, !dbg !675
  call void @exit(i32 noundef 2) #15, !dbg !676
  unreachable, !dbg !676

182:                                              ; preds = %176
  call void (ptr, ...) @printf(ptr noundef @.str.20, ptr noundef nonnull %61) #14, !dbg !677
  br label %230, !dbg !678

183:                                              ; preds = %159
  %184 = call ptr @getenv(ptr noundef nonnull @.str.21) #12, !dbg !679
  %185 = icmp eq ptr %184, null, !dbg !680
  br i1 %185, label %203, label %186, !dbg !681

186:                                              ; preds = %183
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !682
  store i32 91, ptr %7, align 4, !dbg !683, !DIAssignID !684
    #dbg_assign(i32 91, !79, !DIExpression(), !684, ptr %7, !DIExpression(), !476)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !682
  store i32 25, ptr %8, align 4, !dbg !685, !DIAssignID !686
    #dbg_assign(i32 25, !83, !DIExpression(), !686, ptr %8, !DIExpression(), !476)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !682
  store i32 2, ptr %9, align 4, !dbg !687, !DIAssignID !688
    #dbg_assign(i32 2, !84, !DIExpression(), !688, ptr %9, !DIExpression(), !476)
  %187 = call ptr @getenv(ptr noundef nonnull @.str.21) #12, !dbg !689
  %188 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef %187, ptr poison, ptr noundef nonnull %7, ptr noundef nonnull %8, ptr noundef nonnull %9) #14, !dbg !691
  %189 = icmp ne i32 %188, 3, !dbg !692
  %190 = load i32, ptr %7, align 4
  %191 = icmp ugt i32 %190, 329, !dbg !693
  %192 = select i1 %189, i1 true, i1 %191, !dbg !693
  %193 = load i32, ptr %8, align 4
  %194 = icmp ugt i32 %193, 329, !dbg !693
  %195 = select i1 %192, i1 true, i1 %194, !dbg !693
  %196 = load i32, ptr %9, align 4
  %197 = add i32 %196, -5, !dbg !693
  %198 = icmp ult i32 %197, -3, !dbg !693
  %199 = select i1 %195, i1 true, i1 %198, !dbg !693
  br i1 %199, label %200, label %202, !dbg !693

200:                                              ; preds = %186
  %201 = call ptr @__acrt_iob_func(i32 noundef 2) #12, !dbg !694
  call void (ptr, ptr, ...) @fprintf(ptr noundef %201, ptr noundef @.str.23) #14, !dbg !696
  call void @exit(i32 noundef 2) #15, !dbg !697
  unreachable, !dbg !697

202:                                              ; preds = %186
  call void @Port_BigBeamFixtureSetup(i32 noundef %190, i32 noundef %193, i32 noundef %196) #12, !dbg !698
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !699
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !699
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !699
  br label %204, !dbg !700

203:                                              ; preds = %183
  call void @Demo_SetupBattle() #12, !dbg !701
  br label %204

204:                                              ; preds = %203, %202
  call void (ptr, ...) @printf(ptr noundef @.str.24) #14, !dbg !702
  %205 = call ptr @getenv(ptr noundef nonnull @.str.25) #12, !dbg !703
  %206 = icmp eq ptr %205, null, !dbg !705
  br i1 %206, label %230, label %207, !dbg !706

207:                                              ; preds = %204
  %208 = call ptr @getenv(ptr noundef nonnull @.str.25) #12, !dbg !707
  %209 = call i32 @atoi(ptr noundef %208) #12, !dbg !709
  %210 = call ptr addrspace(271) @BattleSide_GetMember(i32 noundef 0, i32 noundef 0) #12, !dbg !710
  store i32 %209, ptr addrspace(271) %210, align 4, !dbg !711
  %211 = call ptr @getenv(ptr noundef nonnull @.str.26) #12, !dbg !712
  %212 = icmp eq ptr %211, null, !dbg !713
  br i1 %212, label %216, label %213, !dbg !714

213:                                              ; preds = %207
  %214 = call ptr @getenv(ptr noundef nonnull @.str.26) #12, !dbg !715
  %215 = call i32 @atoi(ptr noundef %214) #12, !dbg !716
  br label %216, !dbg !712

216:                                              ; preds = %207, %213
  %217 = phi i32 [ %215, %213 ], [ 0, %207 ], !dbg !717
  %218 = call ptr addrspace(271) @BattleSide_GetMember(i32 noundef 0, i32 noundef 0) #12, !dbg !718
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 4, !dbg !719
  store i32 %217, ptr addrspace(271) %219, align 4, !dbg !720
  %220 = call ptr @getenv(ptr noundef nonnull @.str.27) #12, !dbg !721
  %221 = icmp ne ptr %220, null, !dbg !722
  %222 = zext i1 %221 to i32, !dbg !723
  %223 = call ptr addrspace(271) @BattleSide_GetMember(i32 noundef 0, i32 noundef 0) #12, !dbg !724
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 8, !dbg !725
  store i32 %222, ptr addrspace(271) %224, align 4, !dbg !726
  %225 = call ptr addrspace(271) @BattleSide_GetMember(i32 noundef 0, i32 noundef 0) #12, !dbg !727
  %226 = load i32, ptr addrspace(271) %225, align 4, !dbg !728
  %227 = call ptr addrspace(271) @BattleSide_GetMember(i32 noundef 0, i32 noundef 0) #12, !dbg !729
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 4, !dbg !730
  %229 = load i32, ptr addrspace(271) %228, align 4, !dbg !730
  call void (ptr, ...) @printf(ptr noundef @.str.28, i32 noundef %226, i32 noundef %229) #14, !dbg !731
  br label %230, !dbg !732

230:                                              ; preds = %204, %216, %182
  %231 = call ptr @__acrt_iob_func(i32 noundef 1) #12, !dbg !733
  %232 = call i32 @fflush(ptr noundef %231) #12, !dbg !734
  br label %233, !dbg !735

233:                                              ; preds = %230, %157
  %234 = phi i32 [ %158, %157 ], [ 0, %230 ], !dbg !479
  ret i32 %234, !dbg !736
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !737 dso_local void @PortStages_Init() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !739 dso_local void @PortSongs_Init() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @Port_VerifyStart() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !742 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !746 dso_local void @Save_UnlockAll(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !749 dso_local i32 @Port_ModesChoosePlayers(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !752 dso_local i32 @Port_NetSession() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !755 dso_local void @Port_NetRules(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !758 dso_local i32 @Port_NetSeed() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !761 dso_local void @Port_Srand(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !762 dso_local i32 @Port_Rand() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !763 dso_local void @Rand_SeedByArray(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #4 !dbg !767 {
  %3 = alloca ptr, align 8, !DIAssignID !776
    #dbg_assign(i1 poison, !774, !DIExpression(), !776, ptr %3, !DIExpression(), !777)
    #dbg_value(ptr %0, !771, !DIExpression(), !777)
    #dbg_value(ptr %1, !772, !DIExpression(), !777)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !778
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !779
  %4 = load ptr, ptr %3, align 8, !dbg !780
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #12, !dbg !781
    #dbg_value(i32 %5, !773, !DIExpression(), !777)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !782
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !783
  ret void, !dbg !784
}

; Function Attrs: noimplicitfloat
declare !dbg !785 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !788 dso_local i32 @__real_Progress_Main(i32 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @printf(ptr noundef nonnull %0, ...) unnamed_addr #4 !dbg !789 {
  %2 = alloca ptr, align 8, !DIAssignID !796
    #dbg_assign(i1 poison, !795, !DIExpression(), !796, ptr %2, !DIExpression(), !797)
    #dbg_value(ptr %0, !793, !DIExpression(), !797)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !798
  call void @llvm.va_start.p0(ptr nonnull %2), !dbg !799
  %3 = call ptr @__acrt_iob_func(i32 noundef 1) #12, !dbg !800
  %4 = load ptr, ptr %2, align 8, !dbg !801
  %5 = call i32 @__mingw_vfprintf(ptr noundef %3, ptr noundef nonnull %0, ptr noundef %4) #12, !dbg !802
    #dbg_value(i32 %5, !794, !DIExpression(), !797)
  call void @llvm.va_end.p0(ptr nonnull %2), !dbg !803
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !804
  ret void, !dbg !805
}

; Function Attrs: noimplicitfloat noreturn nounwind
declare dso_local void @exit(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !806 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !810 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !816 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !819 dso_local void @Battle_ClearWork() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !820 dso_local i32 @BattleReplay_Load(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @sscanf(ptr noundef %0, ptr nonnull readnone captures(none) %1, ...) unnamed_addr #4 !dbg !823 {
  %3 = alloca ptr, align 8, !DIAssignID !831
    #dbg_assign(i1 poison, !830, !DIExpression(), !831, ptr %3, !DIExpression(), !832)
    #dbg_value(ptr %0, !827, !DIExpression(), !832)
    #dbg_value(ptr @.str.22, !828, !DIExpression(), !832)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !833
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !834
  %4 = load ptr, ptr %3, align 8, !dbg !835
  %5 = call i32 @__mingw_vsscanf(ptr noundef %0, ptr noundef nonnull @.str.22, ptr noundef %4) #12, !dbg !836
    #dbg_value(i32 %5, !829, !DIExpression(), !832)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !837
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !838
  ret i32 %5, !dbg !839
}

; Function Attrs: noimplicitfloat
declare !dbg !840 dso_local void @Port_BigBeamFixtureSetup(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !843 dso_local void @Demo_SetupBattle() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !844 dso_local i32 @atoi(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !847 dso_local ptr addrspace(271) @BattleSide_GetMember(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !856 dso_local i32 @fflush(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceOpen(ptr noundef readnone captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !857 {
    #dbg_value(ptr %0, !861, !DIExpression(), !863)
    #dbg_value(i32 %1, !862, !DIExpression(), !863)
  ret i32 3, !dbg !864
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceLseek(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #6 !dbg !865 {
    #dbg_value(i32 %0, !869, !DIExpression(), !872)
    #dbg_value(i32 %1, !870, !DIExpression(), !872)
    #dbg_value(i32 %2, !871, !DIExpression(), !872)
  ret i32 0, !dbg !873
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceRead(i32 noundef %0, ptr noundef readnone captures(none) %1, i32 noundef returned %2) local_unnamed_addr #6 !dbg !874 {
    #dbg_value(i32 %0, !878, !DIExpression(), !881)
    #dbg_value(ptr %1, !879, !DIExpression(), !881)
    #dbg_value(i32 %2, !880, !DIExpression(), !881)
  ret i32 %2, !dbg !882
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceClose(i32 noundef %0) local_unnamed_addr #6 !dbg !883 {
    #dbg_value(i32 %0, !885, !DIExpression(), !886)
  ret i32 0, !dbg !887
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_NetMenuOpen() local_unnamed_addr #7 !dbg !888 {
  store volatile i32 1, ptr @gPortNetMenuRequest, align 4, !dbg !889
  ret void, !dbg !890
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_NetMenuListed() local_unnamed_addr #1 !dbg !891 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str.29) #12, !dbg !894
    #dbg_value(ptr %1, !893, !DIExpression(), !895)
  %2 = icmp eq ptr %1, null, !dbg !896
  br i1 %2, label %7, label %3, !dbg !897

3:                                                ; preds = %0
  %4 = tail call i32 @atoi(ptr noundef nonnull %1) #12, !dbg !898
  %5 = icmp ne i32 %4, 0, !dbg !899
  %6 = zext i1 %5 to i32, !dbg !900
  br label %7, !dbg !901

7:                                                ; preds = %3, %0
  %8 = phi i32 [ 1, %0 ], [ %6, %3 ]
  ret i32 %8, !dbg !902
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @Port_NetDigest() local_unnamed_addr #1 !dbg !903 {
  %1 = alloca %struct.anon.1, align 4, !DIAssignID !923
    #dbg_assign(i1 poison, !907, !DIExpression(), !923, ptr %1, !DIExpression(), !924)
  %2 = alloca [4 x float], align 16, !DIAssignID !925
    #dbg_assign(i1 poison, !918, !DIExpression(), !925, ptr %2, !DIExpression(), !924)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !926
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !927
    #dbg_value(i64 -3750763034362895579, !919, !DIExpression(), !924)
    #dbg_value(ptr %1, !920, !DIExpression(), !924)
  %3 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i64 noundef 56) #12, !dbg !928
  %4 = load i32, ptr @sNetArrivedAt, align 4, !dbg !929
  store i32 %4, ptr %1, align 4, !dbg !930, !DIAssignID !931
    #dbg_assign(i32 %4, !907, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !931, ptr %1, !DIExpression(), !924)
  %5 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !932
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !934
  br i1 %6, label %16, label %7, !dbg !935

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !936
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !938
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !939
  store i32 %9, ptr %10, align 4, !dbg !940, !DIAssignID !941
    #dbg_assign(i32 %9, !907, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !941, ptr %10, !DIExpression(), !924)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !942
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !942
  %13 = lshr i32 %12, 6, !dbg !943
  %14 = and i32 %13, 1, !dbg !943
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !944
  store i32 %14, ptr %15, align 4, !dbg !945, !DIAssignID !946
    #dbg_assign(i32 %14, !907, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !946, ptr %15, !DIExpression(), !924)
  br label %16, !dbg !947

16:                                               ; preds = %7, %0
  %17 = load i32, ptr @sBattles, align 4, !dbg !948
  %18 = icmp ne i32 %17, 0, !dbg !950
  %19 = load i1, ptr @sFromMenu, align 4
  %20 = select i1 %18, i1 true, i1 %19, !dbg !951
  %21 = load ptr addrspace(271), ptr @gBtlSeq, align 4
  %22 = icmp ne ptr addrspace(271) %21, null
  %23 = select i1 %20, i1 %22, i1 false, !dbg !951
  br i1 %23, label %24, label %42, !dbg !951

24:                                               ; preds = %16
  %25 = load i32, ptr addrspace(271) %21, align 4, !dbg !952
  %26 = icmp sgt i32 %25, 1, !dbg !953
  br i1 %26, label %27, label %42, !dbg !954

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !955
  store i32 1, ptr %28, align 4, !dbg !957, !DIAssignID !958
    #dbg_assign(i32 1, !907, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !958, ptr %28, !DIExpression(), !924)
  %29 = load i32, ptr addrspace(271) %21, align 4, !dbg !959
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !960
  store i32 %29, ptr %30, align 4, !dbg !961, !DIAssignID !962
    #dbg_assign(i32 %29, !907, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !962, ptr %30, !DIExpression(), !924)
  %31 = call ptr @BtlSeq_GetClock() #12, !dbg !963
  %32 = load i32, ptr %31, align 4, !dbg !964
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !965
  store i32 %32, ptr %33, align 4, !dbg !966, !DIAssignID !967
    #dbg_assign(i32 %32, !907, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !967, ptr %33, !DIExpression(), !924)
    #dbg_value(i32 0, !922, !DIExpression(), !924)
  %34 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 32
    #dbg_value(i64 0, !922, !DIExpression(), !924)
  %36 = call i32 @BtlCharApi_GetHp(i32 noundef 0) #12, !dbg !968
  store i32 %36, ptr %34, align 4, !dbg !971
  call void @BtlCharApi_GetPos(i32 noundef 0, ptr noundef nonnull %2) #12, !dbg !972
  %37 = call ptr @memcpy(ptr noundef nonnull %35, ptr noundef nonnull %2, i64 noundef 12) #12, !dbg !973
    #dbg_value(i64 1, !922, !DIExpression(), !924)
  %38 = call i32 @BtlCharApi_GetHp(i32 noundef 1) #12, !dbg !974
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !975
  store i32 %38, ptr %39, align 4, !dbg !976
  call void @BtlCharApi_GetPos(i32 noundef 1, ptr noundef nonnull %2) #12, !dbg !972
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !977
  %41 = call ptr @memcpy(ptr noundef nonnull %40, ptr noundef nonnull %2, i64 noundef 12) #12, !dbg !973
    #dbg_value(i64 2, !922, !DIExpression(), !924)
  br label %42, !dbg !978

42:                                               ; preds = %27, %16, %24
  br label %43, !dbg !979

43:                                               ; preds = %43, %42
  %44 = phi i64 [ 0, %42 ], [ %69, %43 ]
  %45 = phi i64 [ -3750763034362895579, %42 ], [ %68, %43 ]
    #dbg_value(i64 %44, !921, !DIExpression(), !924)
    #dbg_value(i64 %45, !919, !DIExpression(), !924)
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 %44, !dbg !980
  %47 = load i8, ptr %46, align 4, !dbg !980
  %48 = zext i8 %47 to i64, !dbg !980
  %49 = xor i64 %45, %48, !dbg !983
  %50 = mul i64 %49, 1099511628211, !dbg !984
    #dbg_value(i64 %50, !919, !DIExpression(), !924)
    #dbg_value(i64 %44, !921, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !924)
  %51 = getelementptr inbounds nuw i8, ptr %1, i64 %44, !dbg !980
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 1, !dbg !980
  %53 = load i8, ptr %52, align 1, !dbg !980
  %54 = zext i8 %53 to i64, !dbg !980
  %55 = xor i64 %50, %54, !dbg !983
  %56 = mul i64 %55, 1099511628211, !dbg !985
    #dbg_value(i64 %56, !919, !DIExpression(), !924)
    #dbg_value(i64 %44, !921, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !924)
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 %44, !dbg !980
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 2, !dbg !980
  %59 = load i8, ptr %58, align 2, !dbg !980
  %60 = zext i8 %59 to i64, !dbg !980
  %61 = xor i64 %56, %60, !dbg !983
  %62 = mul i64 %61, 1099511628211, !dbg !986
    #dbg_value(i64 %62, !919, !DIExpression(), !924)
    #dbg_value(i64 %44, !921, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !924)
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 %44, !dbg !980
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 3, !dbg !980
  %65 = load i8, ptr %64, align 1, !dbg !980
  %66 = zext i8 %65 to i64, !dbg !980
  %67 = xor i64 %62, %66, !dbg !983
  %68 = mul i64 %67, 1099511628211, !dbg !987
    #dbg_value(i64 %68, !919, !DIExpression(), !924)
  %69 = add nuw nsw i64 %44, 4, !dbg !988
    #dbg_value(i64 %69, !921, !DIExpression(), !924)
  %70 = icmp eq i64 %69, 56, !dbg !989
  br i1 %70, label %71, label %43, !dbg !990, !llvm.loop !991

71:                                               ; preds = %43
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !993
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !993
  ret i64 %68, !dbg !994
}

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !999 dso_local ptr @BtlSeq_GetClock() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1002 dso_local i32 @BtlCharApi_GetHp(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1003 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1006 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_Trace(i32 noundef %0) local_unnamed_addr #1 !dbg !204 {
  %2 = alloca [2 x [4 x float]], align 16, !DIAssignID !1012
    #dbg_assign(i1 poison, !209, !DIExpression(), !1012, ptr %2, !DIExpression(), !1013)
  %3 = alloca [2 x [3 x i32]], align 16, !DIAssignID !1014
    #dbg_assign(i1 poison, !213, !DIExpression(), !1014, ptr %3, !DIExpression(), !1013)
  %4 = alloca %struct.anon.3, align 8, !DIAssignID !1015
    #dbg_assign(i1 poison, !218, !DIExpression(), !1015, ptr %4, !DIExpression(), !1016)
  %5 = alloca [4 x float], align 16, !DIAssignID !1017
    #dbg_assign(i1 poison, !229, !DIExpression(), !1017, ptr %5, !DIExpression(), !1018)
  %6 = alloca ptr, align 8, !DIAssignID !1019
    #dbg_assign(i1 poison, !237, !DIExpression(), !1019, ptr %6, !DIExpression(), !1020)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1021
    #dbg_assign(i1 poison, !240, !DIExpression(), !1021, ptr %7, !DIExpression(), !1022)
  %8 = alloca [4 x float], align 16, !DIAssignID !1023
    #dbg_assign(i1 poison, !259, !DIExpression(), !1023, ptr %8, !DIExpression(), !1024)
  %9 = alloca [4 x float], align 16, !DIAssignID !1025
    #dbg_assign(i1 poison, !260, !DIExpression(), !1025, ptr %9, !DIExpression(), !1024)
  %10 = alloca [4 x float], align 16, !DIAssignID !1026
    #dbg_assign(i1 poison, !261, !DIExpression(), !1026, ptr %10, !DIExpression(), !1024)
  %11 = alloca [4 x float], align 16, !DIAssignID !1027
    #dbg_assign(i1 poison, !262, !DIExpression(), !1027, ptr %11, !DIExpression(), !1024)
  %12 = alloca float, align 4, !DIAssignID !1028
    #dbg_assign(i1 poison, !263, !DIExpression(), !1028, ptr %12, !DIExpression(), !1024)
  %13 = alloca i32, align 4, !DIAssignID !1029
    #dbg_assign(i1 poison, !266, !DIExpression(), !1029, ptr %13, !DIExpression(), !1024)
  %14 = alloca i32, align 4, !DIAssignID !1030
    #dbg_assign(i1 poison, !283, !DIExpression(), !1030, ptr %14, !DIExpression(), !1031)
  %15 = alloca float, align 4, !DIAssignID !1032
    #dbg_assign(i1 poison, !291, !DIExpression(), !1032, ptr %15, !DIExpression(), !1033)
  %16 = alloca [3 x i32], align 4, !DIAssignID !1034
    #dbg_assign(i1 poison, !292, !DIExpression(), !1034, ptr %16, !DIExpression(), !1033)
  %17 = alloca i32, align 4, !DIAssignID !1035
    #dbg_assign(i1 poison, !294, !DIExpression(), !1035, ptr %17, !DIExpression(), !1033)
    #dbg_value(i32 %0, !208, !DIExpression(), !1013)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1036
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1037
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1038
  %18 = load i32, ptr @sBattles, align 4, !dbg !1039
  %19 = icmp ne i32 %18, 0, !dbg !1040
  %20 = load i1, ptr @sFromMenu, align 4
  %21 = select i1 %19, i1 true, i1 %20, !dbg !1041
  %22 = load ptr addrspace(271), ptr @gBtlSeq, align 4
  %23 = icmp ne ptr addrspace(271) %22, null
  %24 = select i1 %21, i1 %23, i1 false, !dbg !1041
  br i1 %24, label %25, label %45, !dbg !1041

25:                                               ; preds = %1
  %26 = load i32, ptr addrspace(271) %22, align 4, !dbg !1042
  %27 = icmp sgt i32 %26, 1, !dbg !1043
    #dbg_value(i1 %27, !228, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1016)
  br i1 %27, label %28, label %45, !dbg !1044

28:                                               ; preds = %25
  %29 = tail call ptr @getenv(ptr noundef nonnull @.str.30) #12, !dbg !1045
  %30 = icmp eq ptr %29, null, !dbg !1046
  br i1 %30, label %45, label %31, !dbg !1047

31:                                               ; preds = %28
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1048
  %32 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i64 noundef 48) #12, !dbg !1049
    #dbg_value(i32 0, !233, !DIExpression(), !1018)
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 8
    #dbg_value(i64 0, !233, !DIExpression(), !1018)
  %34 = call i32 @BtlCharApi_GetHp(i32 noundef 0) #12, !dbg !1050
  store i32 %34, ptr %4, align 8, !dbg !1053
  call void @BtlCharApi_GetPos(i32 noundef 0, ptr noundef nonnull %5) #12, !dbg !1054
  %35 = call ptr @memcpy(ptr noundef nonnull %33, ptr noundef nonnull %5, i64 noundef 12) #12, !dbg !1055
    #dbg_value(i64 1, !233, !DIExpression(), !1018)
  %36 = call i32 @BtlCharApi_GetHp(i32 noundef 1) #12, !dbg !1056
  %37 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1057
  store i32 %36, ptr %37, align 4, !dbg !1058
  call void @BtlCharApi_GetPos(i32 noundef 1, ptr noundef nonnull %5) #12, !dbg !1054
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !1059
  %39 = call ptr @memcpy(ptr noundef nonnull %38, ptr noundef nonnull %5, i64 noundef 12) #12, !dbg !1055
    #dbg_value(i64 2, !233, !DIExpression(), !1018)
  %40 = call ptr @BtlSeq_GetClock() #12, !dbg !1060
  %41 = load i32, ptr %40, align 4, !dbg !1061
  %42 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !1062
  store i32 %41, ptr %42, align 8, !dbg !1063, !DIAssignID !1064
    #dbg_assign(i32 %41, !218, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1064, ptr %42, !DIExpression(), !1016)
  %43 = load i64, ptr @gPortRandNext, align 8, !dbg !1065
  %44 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !1066
  store i64 %43, ptr %44, align 8, !dbg !1067, !DIAssignID !1068
    #dbg_assign(i64 %43, !218, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !1068, ptr %44, !DIExpression(), !1016)
  call void @Port_StateLog(i32 noundef %0, ptr noundef nonnull %4, i32 noundef 48) #12, !dbg !1069
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1070
  br label %46, !dbg !1071

45:                                               ; preds = %1, %28, %25
  tail call void @Port_StateLog(i32 noundef %0, ptr noundef null, i32 noundef 0) #12, !dbg !1072
  br label %46

46:                                               ; preds = %45, %31
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1074
  %47 = load i1, ptr @sNetEntered, align 4, !dbg !1075
  %48 = load i32, ptr @sNetArrivedAt, align 4
  %49 = icmp eq i32 %48, 0
  %50 = select i1 %47, i1 %49, i1 false, !dbg !1077
  %51 = load ptr addrspace(271), ptr @gProgress, align 4
  %52 = icmp ne ptr addrspace(271) %51, null
  %53 = select i1 %50, i1 %52, i1 false, !dbg !1077
  br i1 %53, label %54, label %60, !dbg !1077

54:                                               ; preds = %46
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 20, !dbg !1078
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1078
  %57 = and i32 %56, 64, !dbg !1079
  %58 = icmp eq i32 %57, 0, !dbg !1080
  br i1 %58, label %59, label %60, !dbg !1081

59:                                               ; preds = %54
  store i32 %0, ptr @sNetArrivedAt, align 4, !dbg !1082
  br label %60, !dbg !1084

60:                                               ; preds = %59, %54, %46
  %61 = call i32 @Port_NetWarp() #12, !dbg !1085
  %62 = icmp ne i32 %61, 0, !dbg !1087
  %63 = load i1, ptr @sNetEntered, align 4
  %64 = select i1 %62, i1 %63, i1 false, !dbg !1088
  %65 = load ptr addrspace(271), ptr @gProgress, align 4
  %66 = icmp ne ptr addrspace(271) %65, null
  %67 = select i1 %64, i1 %66, i1 false, !dbg !1088
  br i1 %67, label %68, label %74, !dbg !1088

68:                                               ; preds = %60
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 20, !dbg !1089
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1089
  %71 = and i32 %70, 64, !dbg !1090
  %72 = icmp eq i32 %71, 0, !dbg !1091
  br i1 %72, label %73, label %74, !dbg !1092

73:                                               ; preds = %68
  call void @Port_NetArrived() #12, !dbg !1093
  br label %74, !dbg !1095

74:                                               ; preds = %73, %68, %60
  %75 = load volatile i32, ptr @gPortUnlockAll, align 4, !dbg !1096
  %76 = icmp eq i32 %75, 0, !dbg !1098
  br i1 %76, label %83, label %77, !dbg !1099

77:                                               ; preds = %74
  store volatile i32 0, ptr @gPortUnlockAll, align 4, !dbg !1100
  %78 = call i32 @Port_UnlockContentAll() #12, !dbg !1102
  %79 = icmp eq i32 %78, 0, !dbg !1105
  br i1 %79, label %83, label %80, !dbg !1106

80:                                               ; preds = %77
  store volatile i32 1, ptr @gPortUnlockDone, align 4, !dbg !1107
  call void (ptr, ...) @printf(ptr noundef @.str.31) #14, !dbg !1109
  %81 = call ptr @__acrt_iob_func(i32 noundef 1) #12, !dbg !1110
  %82 = call i32 @fflush(ptr noundef %81) #12, !dbg !1111
  br label %83, !dbg !1112

83:                                               ; preds = %77, %80, %74
  %84 = load i32, ptr @Port_Trace.every, align 4, !dbg !1113
  %85 = icmp slt i32 %84, 0, !dbg !1115
  br i1 %85, label %86, label %94, !dbg !1116

86:                                               ; preds = %83
  %87 = call ptr @getenv(ptr noundef nonnull @.str.32) #12, !dbg !1117
  %88 = icmp eq ptr %87, null, !dbg !1119
  br i1 %88, label %92, label %89, !dbg !1120

89:                                               ; preds = %86
  %90 = call ptr @getenv(ptr noundef nonnull @.str.32) #12, !dbg !1121
  %91 = call i32 @atoi(ptr noundef %90) #12, !dbg !1122
  br label %92, !dbg !1117

92:                                               ; preds = %86, %89
  %93 = phi i32 [ %91, %89 ], [ 0, %86 ], !dbg !1123
  store i32 %93, ptr @Port_Trace.every, align 4, !dbg !1124
  br label %94, !dbg !1125

94:                                               ; preds = %92, %83
  %95 = load i32, ptr @sBattles, align 4, !dbg !1126
  %96 = icmp ne i32 %95, 0, !dbg !1127
  %97 = load i1, ptr @sFromMenu, align 4
  %98 = select i1 %96, i1 true, i1 %97, !dbg !1128
  %99 = load ptr addrspace(271), ptr @gBtlSeq, align 4
  %100 = icmp ne ptr addrspace(271) %99, null
  %101 = select i1 %98, i1 %100, i1 false, !dbg !1128
  br i1 %101, label %102, label %146, !dbg !1128

102:                                              ; preds = %94
  %103 = load i32, ptr addrspace(271) %99, align 4, !dbg !1129
  %104 = icmp sgt i32 %103, 1, !dbg !1130
  br i1 %104, label %105, label %146, !dbg !1131

105:                                              ; preds = %102
  %106 = call ptr @getenv(ptr noundef nonnull @.str.33) #12, !dbg !1132
  %107 = icmp eq ptr %106, null, !dbg !1133
  br i1 %107, label %146, label %108, !dbg !1134

108:                                              ; preds = %105
  %109 = call ptr @BtlSeq_GetClock() #12, !dbg !1135
  %110 = load i32, ptr %109, align 4, !dbg !1136
    #dbg_value(i32 %110, !234, !DIExpression(), !1137)
  %111 = load i32, ptr @Port_Trace.last, align 4, !dbg !1138
  %112 = icmp eq i32 %110, %111, !dbg !1139
  br i1 %112, label %146, label %113, !dbg !1140

113:                                              ; preds = %108
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !1141
  %114 = call ptr @getenv(ptr noundef nonnull @.str.33) #12, !dbg !1142
  store ptr %114, ptr %6, align 8, !dbg !1143, !DIAssignID !1144
    #dbg_assign(ptr %114, !237, !DIExpression(), !1144, ptr %6, !DIExpression(), !1020)
  store i32 %110, ptr @Port_Trace.last, align 4, !dbg !1145
  %115 = load i8, ptr %114, align 1, !dbg !1146
  %116 = icmp eq i8 %115, 0, !dbg !1147
  br i1 %116, label %145, label %117, !dbg !1148

117:                                              ; preds = %113, %141
  %118 = phi ptr [ %143, %141 ], [ %114, %113 ]
  %119 = call i32 @strtoul(ptr noundef nonnull %118, ptr noundef nonnull %6, i32 noundef 0) #12, !dbg !1149
  %120 = icmp eq i32 %119, %110, !dbg !1150
  br i1 %120, label %121, label %134, !dbg !1151

121:                                              ; preds = %117
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !1152
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %7, i64 poison, ptr poison, i32 noundef %110) #14, !dbg !1153
  %122 = call ptr @fopen(ptr noundef nonnull %7, ptr noundef nonnull @.str.35) #12, !dbg !1154
    #dbg_value(ptr %122, !247, !DIExpression(), !1022)
  %123 = icmp eq ptr %122, null, !dbg !1155
  br i1 %123, label %127, label %124, !dbg !1157

124:                                              ; preds = %121
  %125 = call i64 @fwrite(ptr noundef nonnull inttoptr (i64 3925808 to ptr), i64 noundef 1, i64 noundef 28559588, ptr noundef nonnull %122) #12, !dbg !1158
  %126 = call i32 @fclose(ptr noundef nonnull %122) #12, !dbg !1160
  br label %127, !dbg !1161

127:                                              ; preds = %124, %121
  %128 = load ptr addrspace(271), ptr @gBtlSeq, align 4, !dbg !1162
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1163
  %130 = call i32 @BtlCharApi_GetHp(i32 noundef 0) #12, !dbg !1164
  %131 = call i32 @BtlCharApi_GetHp(i32 noundef 1) #12, !dbg !1165
  call void (ptr, ...) @printf(ptr noundef @.str.36, i32 noundef %110, i32 noundef %0, i32 noundef %129, i32 noundef %130, i32 noundef %131, ptr noundef nonnull %7) #14, !dbg !1166
  %132 = call ptr @__acrt_iob_func(i32 noundef 1) #12, !dbg !1167
  %133 = call i32 @fflush(ptr noundef %132) #12, !dbg !1168
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !1169
  br label %134, !dbg !1170

134:                                              ; preds = %127, %117
  %135 = load ptr, ptr %6, align 8, !dbg !1171
  %136 = load i8, ptr %135, align 1, !dbg !1173
  %137 = icmp eq i8 %136, 44, !dbg !1174
  br i1 %137, label %138, label %141, !dbg !1175

138:                                              ; preds = %134
  %139 = getelementptr inbounds nuw i8, ptr %135, i64 1, !dbg !1176
  store ptr %139, ptr %6, align 8, !dbg !1178, !DIAssignID !1179
    #dbg_assign(ptr %139, !237, !DIExpression(), !1179, ptr %6, !DIExpression(), !1020)
  %140 = load i8, ptr %139, align 1, !dbg !1146
  br label %141, !dbg !1180

141:                                              ; preds = %138, %134
  %142 = phi i8 [ %140, %138 ], [ %136, %134 ], !dbg !1146
  %143 = phi ptr [ %139, %138 ], [ %135, %134 ], !dbg !1181
  %144 = icmp eq i8 %142, 0, !dbg !1182
  br i1 %144, label %145, label %117, !dbg !1183, !llvm.loop !1184

145:                                              ; preds = %141, %113
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !1187
  br label %146, !dbg !1188

146:                                              ; preds = %108, %145, %94, %105, %102
  %147 = load i32, ptr @sBattles, align 4, !dbg !1189
  %148 = icmp ne i32 %147, 0, !dbg !1190
  %149 = load i1, ptr @sFromMenu, align 4
  %150 = select i1 %148, i1 true, i1 %149, !dbg !1191
  %151 = load ptr addrspace(271), ptr @gBtlSeq, align 4
  %152 = icmp ne ptr addrspace(271) %151, null
  %153 = select i1 %150, i1 %152, i1 false, !dbg !1191
  br i1 %153, label %154, label %187, !dbg !1191

154:                                              ; preds = %146
  %155 = load i32, ptr addrspace(271) %151, align 4, !dbg !1192
  %156 = icmp eq i32 %155, 6, !dbg !1193
  br i1 %156, label %157, label %187, !dbg !1194

157:                                              ; preds = %154
  %158 = call ptr @getenv(ptr noundef nonnull @.str.37) #12, !dbg !1195
  %159 = icmp eq ptr %158, null, !dbg !1196
  br i1 %159, label %187, label %160, !dbg !1197

160:                                              ; preds = %157
  %161 = load i32, ptr @Port_Trace.since, align 4, !dbg !1198
  %162 = icmp eq i32 %161, 0, !dbg !1199
  br i1 %162, label %163, label %164, !dbg !1200

163:                                              ; preds = %160
  store i32 %0, ptr @Port_Trace.since, align 4, !dbg !1201
  br label %187, !dbg !1203

164:                                              ; preds = %160
  %165 = sub i32 %0, %161, !dbg !1204
  %166 = icmp eq i32 %165, 600, !dbg !1205
  br i1 %166, label %167, label %187, !dbg !1206

167:                                              ; preds = %164
  %168 = call ptr @getenv(ptr noundef nonnull @.str.37) #12, !dbg !1207
  %169 = call ptr @fopen(ptr noundef %168, ptr noundef nonnull @.str.35) #12, !dbg !1208
    #dbg_value(ptr %169, !248, !DIExpression(), !1209)
  %170 = icmp eq ptr %169, null, !dbg !1210
  br i1 %170, label %174, label %171, !dbg !1212

171:                                              ; preds = %167
  %172 = call i64 @fwrite(ptr noundef nonnull inttoptr (i64 3925808 to ptr), i64 noundef 1, i64 noundef 28559588, ptr noundef nonnull %169) #12, !dbg !1213
  %173 = call i32 @fclose(ptr noundef nonnull %169) #12, !dbg !1215
  br label %174, !dbg !1216

174:                                              ; preds = %171, %167
  %175 = call ptr @BtlSeq_GetClock() #12, !dbg !1217
    #dbg_value(ptr %175, !216, !DIExpression(), !1013)
  %176 = load ptr addrspace(271), ptr @gBtlSeq, align 4, !dbg !1218
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !1219
  %178 = load i32, ptr %175, align 4, !dbg !1220
  %179 = getelementptr inbounds nuw i8, ptr %175, i64 4, !dbg !1221
  %180 = load i32, ptr %179, align 4, !dbg !1221
  %181 = getelementptr inbounds nuw i8, ptr %175, i64 8, !dbg !1222
  %182 = load i32, ptr %181, align 4, !dbg !1222
  %183 = getelementptr inbounds nuw i8, ptr %175, i64 12, !dbg !1223
  %184 = load i32, ptr %183, align 4, !dbg !1223
  %185 = call i32 @BtlCharApi_GetHp(i32 noundef 0) #12, !dbg !1224
  %186 = call i32 @BtlCharApi_GetHp(i32 noundef 1) #12, !dbg !1225
  call void (ptr, ...) @printf(ptr noundef @.str.38, ptr noundef %177, i32 noundef %178, i32 noundef %180, i32 noundef %182, i32 noundef %184, i32 noundef %185, i32 noundef %186) #14, !dbg !1226
  call void @exit(i32 noundef 0) #15, !dbg !1227
  unreachable, !dbg !1227

187:                                              ; preds = %163, %164, %146, %157, %154
  %188 = load i32, ptr @sBattles, align 4, !dbg !1228
  %189 = icmp ne i32 %188, 0, !dbg !1230
  %190 = load i1, ptr @sFromMenu, align 4
  %191 = select i1 %189, i1 true, i1 %190, !dbg !1231
  %192 = load ptr addrspace(271), ptr @gBtlSeq, align 4
  %193 = icmp ne ptr addrspace(271) %192, null
  %194 = select i1 %191, i1 %193, i1 false, !dbg !1231
  br i1 %194, label %195, label %208, !dbg !1231

195:                                              ; preds = %187
  %196 = call ptr @getenv(ptr noundef nonnull @.str.39) #12, !dbg !1232
  %197 = icmp eq ptr %196, null, !dbg !1233
  br i1 %197, label %208, label %198, !dbg !1234

198:                                              ; preds = %195
  %199 = load ptr addrspace(271), ptr @gBtlSeq, align 4, !dbg !1235
  %200 = load i32, ptr addrspace(271) %199, align 4, !dbg !1238
  %201 = load i32, ptr @Port_Trace.last.40, align 4, !dbg !1239
  %202 = icmp eq i32 %200, %201, !dbg !1240
  br i1 %202, label %208, label %203, !dbg !1241

203:                                              ; preds = %198
  call void (ptr, ...) @printf(ptr noundef @.str.41, i32 noundef %200, i32 noundef %0) #14, !dbg !1242
  %204 = call ptr @__acrt_iob_func(i32 noundef 1) #12, !dbg !1244
  %205 = call i32 @fflush(ptr noundef %204) #12, !dbg !1245
  %206 = load ptr addrspace(271), ptr @gBtlSeq, align 4, !dbg !1246
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !1247
  store i32 %207, ptr @Port_Trace.last.40, align 4, !dbg !1248
  br label %208, !dbg !1249

208:                                              ; preds = %198, %203, %187, %195
  %209 = load i32, ptr @Port_Trace.every, align 4, !dbg !1250
  %210 = icmp slt i32 %209, 1, !dbg !1252
  br i1 %210, label %432, label %211, !dbg !1253

211:                                              ; preds = %208
  %212 = urem i32 %0, %209, !dbg !1254
  %213 = icmp ne i32 %212, 0, !dbg !1255
  %214 = load i32, ptr @sBattles, align 4
  %215 = icmp eq i32 %214, 0
  %216 = select i1 %213, i1 true, i1 %215, !dbg !1256
  %217 = load ptr addrspace(271), ptr @gBtlSeq, align 4
  %218 = icmp eq ptr addrspace(271) %217, null
  %219 = select i1 %216, i1 true, i1 %218, !dbg !1256
  br i1 %219, label %432, label %220, !dbg !1256

220:                                              ; preds = %211
  %221 = load i32, ptr addrspace(271) %217, align 4, !dbg !1257
  %222 = icmp slt i32 %221, 2, !dbg !1258
  br i1 %222, label %432, label %223, !dbg !1259

223:                                              ; preds = %220
  %224 = call ptr @BtlSeq_GetClock() #12, !dbg !1260
    #dbg_value(ptr %224, !216, !DIExpression(), !1013)
    #dbg_value(i64 0, !217, !DIExpression(), !1013)
  call void @BtlCharApi_GetPos(i32 noundef 0, ptr noundef nonnull %2) #12, !dbg !1261
  %225 = call ptr @memcpy(ptr noundef nonnull %3, ptr noundef nonnull %2, i64 noundef 12) #12, !dbg !1264
    #dbg_value(i64 1, !217, !DIExpression(), !1013)
  %226 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !1265
  call void @BtlCharApi_GetPos(i32 noundef 1, ptr noundef nonnull %226) #12, !dbg !1261
  %227 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !1266
  %228 = call ptr @memcpy(ptr noundef nonnull %227, ptr noundef nonnull %226, i64 noundef 12) #12, !dbg !1264
    #dbg_value(i64 2, !217, !DIExpression(), !1013)
  %229 = call ptr @getenv(ptr noundef nonnull @.str.42) #12, !dbg !1267
  %230 = icmp eq ptr %229, null, !dbg !1268
  br i1 %230, label %390, label %231, !dbg !1269

231:                                              ; preds = %223
  %232 = call ptr @getenv(ptr noundef nonnull @.str.42) #12, !dbg !1270
  %233 = call i32 @atoi(ptr noundef %232) #12, !dbg !1271
  %234 = icmp eq i32 %0, %233, !dbg !1272
  br i1 %234, label %235, label %390, !dbg !1273

235:                                              ; preds = %231
  %236 = call ptr @BtlChar_FindByObjId(i32 noundef 0) #12, !dbg !1274
    #dbg_value(ptr %236, !254, !DIExpression(), !1024)
  %237 = getelementptr inbounds nuw i8, ptr %236, i64 1056, !dbg !1275
    #dbg_value(ptr %237, !257, !DIExpression(), !1024)
  %238 = getelementptr inbounds nuw i8, ptr %236, i64 1104, !dbg !1276
    #dbg_value(ptr %238, !258, !DIExpression(), !1024)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !1277
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !1277
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !1277
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !1278
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !1278
  store float -1.000000e+00, ptr %12, align 4, !dbg !1279, !DIAssignID !1280
    #dbg_assign(float -1.000000e+00, !263, !DIExpression(), !1280, ptr %12, !DIExpression(), !1024)
  %239 = load ptr, ptr @gStgColMesh, align 8, !dbg !1281
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 4, !dbg !1282
  %241 = load i32, ptr %240, align 4, !dbg !1283
    #dbg_value(i32 %241, !264, !DIExpression(), !1024)
    #dbg_value(i32 0, !265, !DIExpression(), !1024)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !1284
  store i32 -1, ptr %13, align 4, !dbg !1285, !DIAssignID !1286
    #dbg_assign(i32 -1, !266, !DIExpression(), !1286, ptr %13, !DIExpression(), !1024)
  %242 = load float, ptr %238, align 4, !dbg !1287
  %243 = load float, ptr %237, align 4, !dbg !1288
  %244 = fsub float %242, %243, !dbg !1289
  %245 = fpext float %244 to double, !dbg !1290
    #dbg_value(double %245, !269, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1024)
  %246 = getelementptr inbounds nuw i8, ptr %236, i64 1108, !dbg !1291
  %247 = load float, ptr %246, align 4, !dbg !1291
  %248 = getelementptr inbounds nuw i8, ptr %236, i64 1060, !dbg !1292
  %249 = load float, ptr %248, align 4, !dbg !1292
  %250 = fsub float %247, %249, !dbg !1293
  %251 = fpext float %250 to double, !dbg !1294
    #dbg_value(double %251, !269, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1024)
  %252 = getelementptr inbounds nuw i8, ptr %236, i64 1112, !dbg !1295
  %253 = load float, ptr %252, align 4, !dbg !1295
  %254 = getelementptr inbounds nuw i8, ptr %236, i64 1064, !dbg !1296
  %255 = load float, ptr %254, align 4, !dbg !1296
  %256 = fsub float %253, %255, !dbg !1297
  %257 = fpext float %256 to double, !dbg !1298
    #dbg_value(double %257, !269, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !1024)
  %258 = fpext float %243 to double, !dbg !1299
  %259 = fpext float %249 to double, !dbg !1300
  %260 = fpext float %255 to double, !dbg !1301
  %261 = fpext float %242 to double, !dbg !1302
  %262 = fpext float %247 to double, !dbg !1303
  %263 = fpext float %253 to double, !dbg !1304
  %264 = getelementptr inbounds nuw i8, ptr %239, i64 8, !dbg !1305
  %265 = load i32, ptr %264, align 4, !dbg !1305
  call void (ptr, ...) @printf(ptr noundef @.str.43, i32 noundef %0, double noundef %258, double noundef %259, double noundef %260, double noundef %261, double noundef %262, double noundef %263, i32 noundef %241, i32 noundef %241, i32 noundef %265) #14, !dbg !1306
    #dbg_value(i32 0, !267, !DIExpression(), !1024)
  %266 = icmp sgt i32 %241, 0, !dbg !1307
  br i1 %266, label %267, label %378, !dbg !1308

267:                                              ; preds = %235
  %268 = getelementptr inbounds nuw i8, ptr %9, i64 4
  %269 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %270 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %271 = getelementptr inbounds nuw i8, ptr %9, i64 8
  %272 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %273 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %274 = getelementptr inbounds nuw i8, ptr %236, i64 1064
  %275 = getelementptr inbounds nuw i8, ptr %236, i64 1060
  br label %276, !dbg !1308

276:                                              ; preds = %267, %374
  %277 = phi i32 [ 0, %267 ], [ %375, %374 ]
  %278 = phi i32 [ 0, %267 ], [ %376, %374 ]
    #dbg_value(i32 %277, !265, !DIExpression(), !1024)
    #dbg_value(i32 %278, !267, !DIExpression(), !1024)
  %279 = load ptr, ptr @gStgColMesh, align 8, !dbg !1309
  %280 = call ptr @ColMesh_GetPoly(ptr noundef %279, i32 noundef %278) #12, !dbg !1310
  call void @ColMesh_GetPolyVerts(ptr noundef %279, ptr noundef %280, ptr noundef nonnull %8, ptr noundef nonnull %9, ptr noundef nonnull %10) #12, !dbg !1311
    #dbg_value(i64 0, !282, !DIExpression(), !1312)
  %281 = load float, ptr %9, align 16, !dbg !1313
  %282 = load float, ptr %8, align 16, !dbg !1316
  %283 = fsub float %281, %282, !dbg !1317
  %284 = fpext float %283 to double, !dbg !1318
    #dbg_value(double %284, !271, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1312)
  %285 = load float, ptr %10, align 16, !dbg !1319
  %286 = fsub float %285, %282, !dbg !1320
  %287 = fpext float %286 to double, !dbg !1321
    #dbg_value(double %287, !274, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1312)
    #dbg_value(double poison, !276, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1312)
    #dbg_value(i64 1, !282, !DIExpression(), !1312)
  %288 = load float, ptr %268, align 4, !dbg !1313
  %289 = load float, ptr %269, align 4, !dbg !1316
  %290 = fsub float %288, %289, !dbg !1322
  %291 = fpext float %290 to double, !dbg !1323
    #dbg_value(double %291, !271, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1312)
  %292 = load float, ptr %270, align 4, !dbg !1319
  %293 = fsub float %292, %289, !dbg !1324
  %294 = fpext float %293 to double, !dbg !1325
    #dbg_value(double %294, !274, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1312)
    #dbg_value(double poison, !276, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1312)
    #dbg_value(i64 2, !282, !DIExpression(), !1312)
  %295 = load float, ptr %271, align 8, !dbg !1313
  %296 = load float, ptr %272, align 8, !dbg !1316
  %297 = fsub float %295, %296, !dbg !1326
  %298 = fpext float %297 to double, !dbg !1327
    #dbg_value(double %298, !271, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !1312)
  %299 = load float, ptr %273, align 8, !dbg !1319
  %300 = fsub float %299, %296, !dbg !1328
  %301 = fpext float %300 to double, !dbg !1329
    #dbg_value(double %301, !274, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !1312)
    #dbg_value(double poison, !276, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !1312)
    #dbg_value(i64 3, !282, !DIExpression(), !1312)
  %302 = fmul double %301, %251, !dbg !1330
  %303 = fmul double %294, %257, !dbg !1331
  %304 = fsub double %302, %303, !dbg !1332
    #dbg_value(double %304, !275, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1312)
  %305 = fmul double %287, %257, !dbg !1333
  %306 = fmul double %301, %245, !dbg !1334
  %307 = fsub double %305, %306, !dbg !1335
    #dbg_value(double %307, !275, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1312)
  %308 = fmul double %294, %245, !dbg !1336
  %309 = fmul double %287, %251, !dbg !1337
  %310 = fsub double %308, %309, !dbg !1338
    #dbg_value(double %310, !275, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !1312)
  %311 = fmul double %304, %284, !dbg !1339
  %312 = fmul double %307, %291, !dbg !1340
  %313 = fadd double %311, %312, !dbg !1341
  %314 = fmul double %310, %298, !dbg !1342
  %315 = fadd double %313, %314, !dbg !1343
    #dbg_value(double %315, !278, !DIExpression(), !1312)
  %316 = call double @llvm.fabs.f64(double %315), !dbg !1344
  %317 = fcmp olt double %316, 0x3E112E0BE826D694, !dbg !1344
  br i1 %317, label %374, label %318, !dbg !1344

318:                                              ; preds = %276
  %319 = load float, ptr %274, align 4, !dbg !1346
  %320 = fsub float %319, %296, !dbg !1347
  %321 = fpext float %320 to double, !dbg !1348
    #dbg_value(double %321, !276, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !1312)
  %322 = load float, ptr %275, align 4, !dbg !1346
  %323 = fsub float %322, %289, !dbg !1349
  %324 = fpext float %323 to double, !dbg !1350
    #dbg_value(double %324, !276, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1312)
  %325 = load float, ptr %237, align 4, !dbg !1346
  %326 = fsub float %325, %282, !dbg !1351
  %327 = fpext float %326 to double, !dbg !1352
    #dbg_value(double %327, !276, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1312)
  %328 = fmul double %304, %327, !dbg !1353
  %329 = fmul double %307, %324, !dbg !1354
  %330 = fadd double %328, %329, !dbg !1355
  %331 = fmul double %310, %321, !dbg !1356
  %332 = fadd double %330, %331, !dbg !1357
  %333 = fdiv double %332, %315, !dbg !1358
    #dbg_value(double %333, !279, !DIExpression(), !1312)
  %334 = fmul double %298, %324, !dbg !1359
  %335 = fmul double %291, %321, !dbg !1360
  %336 = fsub double %334, %335, !dbg !1361
    #dbg_value(double %336, !277, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1312)
  %337 = fmul double %284, %321, !dbg !1362
  %338 = fmul double %298, %327, !dbg !1363
  %339 = fsub double %337, %338, !dbg !1364
    #dbg_value(double %339, !277, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1312)
  %340 = fmul double %291, %327, !dbg !1365
  %341 = fmul double %284, %324, !dbg !1366
  %342 = fsub double %340, %341, !dbg !1367
    #dbg_value(double %342, !277, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !1312)
  %343 = fmul double %336, %245, !dbg !1368
  %344 = fmul double %339, %251, !dbg !1369
  %345 = fadd double %343, %344, !dbg !1370
  %346 = fmul double %342, %257, !dbg !1371
  %347 = fadd double %346, %345, !dbg !1372
  %348 = fdiv double %347, %315, !dbg !1373
    #dbg_value(double %348, !280, !DIExpression(), !1312)
  %349 = fmul double %336, %287, !dbg !1374
  %350 = fmul double %339, %294, !dbg !1375
  %351 = fadd double %349, %350, !dbg !1376
  %352 = fmul double %342, %301, !dbg !1377
  %353 = fadd double %352, %351, !dbg !1378
  %354 = fdiv double %353, %315, !dbg !1379
    #dbg_value(double %354, !281, !DIExpression(), !1312)
  %355 = fcmp oge double %333, 0.000000e+00, !dbg !1380
  %356 = fcmp oge double %348, 0.000000e+00
  %357 = select i1 %355, i1 %356, i1 false, !dbg !1381
  br i1 %357, label %358, label %374, !dbg !1381

358:                                              ; preds = %318
  %359 = fadd double %333, %348, !dbg !1382
  %360 = fcmp ole double %359, 1.000000e+00, !dbg !1383
  %361 = fcmp oge double %354, 0.000000e+00
  %362 = fcmp ole double %354, 1.000000e+00
  %363 = and i1 %361, %362, !dbg !1384
  %364 = select i1 %360, i1 %363, i1 false, !dbg !1384
  br i1 %364, label %365, label %374, !dbg !1384

365:                                              ; preds = %358
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !1385
  %366 = load ptr, ptr @gStgColMesh, align 8, !dbg !1386
  %367 = call ptr @ColMesh_GetPoly(ptr noundef %366, i32 noundef %278) #12, !dbg !1387
  %368 = call ptr @memcpy(ptr noundef nonnull %14, ptr noundef %367, i64 noundef 4) #12, !dbg !1388
  %369 = add nsw i32 %277, 1, !dbg !1389
    #dbg_value(i32 %369, !265, !DIExpression(), !1024)
  %370 = icmp slt i32 %277, 6, !dbg !1391
  br i1 %370, label %371, label %373, !dbg !1392

371:                                              ; preds = %365
  %372 = load i32, ptr %14, align 4, !dbg !1393
  call void (ptr, ...) @printf(ptr noundef @.str.44, i32 noundef %278, double noundef %354, i32 noundef %372) #14, !dbg !1395
  br label %373, !dbg !1396

373:                                              ; preds = %371, %365
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !1397
  br label %374, !dbg !1398

374:                                              ; preds = %318, %358, %373, %276
  %375 = phi i32 [ %277, %276 ], [ %369, %373 ], [ %277, %358 ], [ %277, %318 ], !dbg !1024
    #dbg_value(i32 %375, !265, !DIExpression(), !1024)
  %376 = add nuw nsw i32 %278, 1, !dbg !1399
    #dbg_value(i32 %376, !267, !DIExpression(), !1024)
  %377 = icmp eq i32 %376, %241, !dbg !1400
  br i1 %377, label %378, label %276, !dbg !1401, !llvm.loop !1402

378:                                              ; preds = %374, %235
  %379 = phi i32 [ 0, %235 ], [ %375, %374 ], !dbg !1405
  %380 = call i32 @BtlCam_TraceStage(ptr noundef nonnull %11, ptr noundef nonnull %237, ptr noundef nonnull %238, ptr noundef nonnull %12, ptr noundef nonnull %13) #12, !dbg !1406
    #dbg_value(i32 %380, !268, !DIExpression(), !1024)
  %381 = load float, ptr %12, align 4, !dbg !1407
  %382 = fpext float %381 to double, !dbg !1408
  %383 = load i32, ptr %13, align 4, !dbg !1409
  call void (ptr, ...) @printf(ptr noundef @.str.45, i32 noundef %379, i32 noundef %380, double noundef %382, i32 noundef %383) #14, !dbg !1410
  %384 = call i32 @BtlCam_TraceStage(ptr noundef nonnull %11, ptr noundef nonnull %238, ptr noundef nonnull %237, ptr noundef nonnull %12, ptr noundef nonnull %13) #12, !dbg !1411
    #dbg_value(i32 %384, !268, !DIExpression(), !1024)
  %385 = load float, ptr %12, align 4, !dbg !1412
  %386 = fpext float %385 to double, !dbg !1413
  %387 = load i32, ptr %13, align 4, !dbg !1414
  call void (ptr, ...) @printf(ptr noundef @.str.46, i32 noundef %384, double noundef %386, i32 noundef %387) #14, !dbg !1415
  %388 = call ptr @__acrt_iob_func(i32 noundef 1) #12, !dbg !1416
  %389 = call i32 @fflush(ptr noundef %388) #12, !dbg !1417
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !1418
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !1418
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !1418
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !1418
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !1418
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !1418
  br label %390, !dbg !1419

390:                                              ; preds = %378, %231, %223
  %391 = call ptr @BtlChar_FindByObjId(i32 noundef 0) #12, !dbg !1420
    #dbg_value(ptr %391, !286, !DIExpression(), !1421)
  %392 = icmp eq ptr %391, null, !dbg !1422
  br i1 %392, label %408, label %393, !dbg !1423

393:                                              ; preds = %390
  %394 = call ptr @getenv(ptr noundef nonnull @.str.47) #12, !dbg !1424
  %395 = icmp eq ptr %394, null, !dbg !1425
  br i1 %395, label %408, label %396, !dbg !1426

396:                                              ; preds = %393
  %397 = getelementptr inbounds nuw i8, ptr %391, i64 1056, !dbg !1427
    #dbg_value(ptr %397, !288, !DIExpression(), !1033)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #13, !dbg !1428
  %398 = call float @BtlCharApi_GetGroundY(i32 noundef 0) #12, !dbg !1429
  store float %398, ptr %15, align 4, !dbg !1430, !DIAssignID !1431
    #dbg_assign(float %398, !291, !DIExpression(), !1431, ptr %15, !DIExpression(), !1033)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #13, !dbg !1432
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #13, !dbg !1432
  %399 = call ptr @memcpy(ptr noundef nonnull %16, ptr noundef nonnull %397, i64 noundef 12) #12, !dbg !1433
  %400 = call ptr @memcpy(ptr noundef nonnull %17, ptr noundef nonnull %15, i64 noundef 4) #12, !dbg !1434
  %401 = load i32, ptr %224, align 4, !dbg !1435
  %402 = load i32, ptr %16, align 4, !dbg !1436
  %403 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !1437
  %404 = load i32, ptr %403, align 4, !dbg !1437
  %405 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !1438
  %406 = load i32, ptr %405, align 4, !dbg !1438
  %407 = load i32, ptr %17, align 4, !dbg !1439
  call void (ptr, ...) @printf(ptr noundef @.str.48, i32 noundef %401, i32 noundef %402, i32 noundef %404, i32 noundef %406, i32 noundef %407) #14, !dbg !1440
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #13, !dbg !1441
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #13, !dbg !1441
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #13, !dbg !1441
  br label %408, !dbg !1442

408:                                              ; preds = %396, %393, %390
  %409 = load ptr addrspace(271), ptr @gBtlSeq, align 4, !dbg !1443
  %410 = load i32, ptr addrspace(271) %409, align 4, !dbg !1444
  %411 = load i32, ptr %224, align 4, !dbg !1445
  %412 = getelementptr inbounds nuw i8, ptr %224, i64 4, !dbg !1446
  %413 = load i32, ptr %412, align 4, !dbg !1446
  %414 = getelementptr inbounds nuw i8, ptr %224, i64 8, !dbg !1447
  %415 = load i32, ptr %414, align 4, !dbg !1447
  %416 = getelementptr inbounds nuw i8, ptr %224, i64 12, !dbg !1448
  %417 = load i32, ptr %416, align 4, !dbg !1448
  %418 = call i32 @BtlCharApi_GetHp(i32 noundef 0) #12, !dbg !1449
  %419 = call i32 @BtlCharApi_GetHp(i32 noundef 1) #12, !dbg !1450
  %420 = load i32, ptr %3, align 16, !dbg !1451
  %421 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1452
  %422 = load i32, ptr %421, align 4, !dbg !1452
  %423 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1453
  %424 = load i32, ptr %423, align 8, !dbg !1453
  %425 = load i32, ptr %227, align 4, !dbg !1454
  %426 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1455
  %427 = load i32, ptr %426, align 16, !dbg !1455
  %428 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1456
  %429 = load i32, ptr %428, align 4, !dbg !1456
  call void (ptr, ...) @printf(ptr noundef @.str.49, i32 noundef %0, i32 noundef %410, i32 noundef %411, i32 noundef %413, i32 noundef %415, i32 noundef %417, i32 noundef %418, i32 noundef %419, i32 noundef %420, i32 noundef %422, i32 noundef %424, i32 noundef %425, i32 noundef %427, i32 noundef %429) #14, !dbg !1457
  %430 = call ptr @__acrt_iob_func(i32 noundef 1) #12, !dbg !1458
  %431 = call i32 @fflush(ptr noundef %430) #12, !dbg !1459
  br label %432, !dbg !1460

432:                                              ; preds = %208, %211, %220, %408
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1460
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1460
  ret void, !dbg !1461
}

; Function Attrs: noimplicitfloat
declare !dbg !1462 dso_local void @Port_StateLog(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1465 dso_local i32 @Port_NetWarp() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1466 dso_local void @Port_NetArrived() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1467 dso_local i32 @Port_UnlockContentAll() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1468 dso_local i32 @strtoul(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef nonnull %0, i64 %1, ptr nonnull readnone captures(none) %2, ...) unnamed_addr #4 !dbg !1473 {
  %4 = alloca ptr, align 8, !DIAssignID !1482
    #dbg_assign(i1 poison, !1481, !DIExpression(), !1482, ptr %4, !DIExpression(), !1483)
    #dbg_value(ptr %0, !1477, !DIExpression(), !1483)
    #dbg_value(i64 64, !1478, !DIExpression(), !1483)
    #dbg_value(ptr @.str.34, !1479, !DIExpression(), !1483)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1484
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !1485
  %5 = load ptr, ptr %4, align 8, !dbg !1486
  %6 = call i32 @__mingw_vsnprintf(ptr noundef nonnull %0, i64 noundef 64, ptr noundef nonnull @.str.34, ptr noundef %5) #12, !dbg !1487
    #dbg_value(i32 %6, !1480, !DIExpression(), !1483)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !1488
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1489
  ret void, !dbg !1490
}

; Function Attrs: noimplicitfloat
declare !dbg !1491 dso_local i64 @fwrite(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1494 dso_local ptr @BtlChar_FindByObjId(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1497 dso_local void @ColMesh_GetPolyVerts(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1500 dso_local ptr @ColMesh_GetPoly(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1503 dso_local i32 @BtlCam_TraceStage(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1506 dso_local float @BtlCharApi_GetGroundY(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SongDebug(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !377 {
  %7 = alloca [6 x i32], align 16, !DIAssignID !1509
    #dbg_assign(i1 poison, !387, !DIExpression(), !1509, ptr %7, !DIExpression(), !1510)
    #dbg_value(i32 %0, !381, !DIExpression(), !1510)
    #dbg_value(i32 %1, !382, !DIExpression(), !1510)
    #dbg_value(i32 %2, !383, !DIExpression(), !1510)
    #dbg_value(i32 %3, !384, !DIExpression(), !1510)
    #dbg_value(i32 %4, !385, !DIExpression(), !1510)
    #dbg_value(i32 %5, !386, !DIExpression(), !1510)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !1511
  store i32 %0, ptr %7, align 16, !dbg !1512, !DIAssignID !1513
    #dbg_assign(i32 %0, !387, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1513, ptr %7, !DIExpression(), !1510)
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1514
  store i32 %1, ptr %8, align 4, !dbg !1515, !DIAssignID !1516
    #dbg_assign(i32 %1, !387, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1516, ptr %8, !DIExpression(), !1510)
  %9 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1517
  store i32 %2, ptr %9, align 8, !dbg !1518, !DIAssignID !1519
    #dbg_assign(i32 %2, !387, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1519, ptr %9, !DIExpression(), !1510)
  %10 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !1520
  store i32 %3, ptr %10, align 4, !dbg !1521, !DIAssignID !1522
    #dbg_assign(i32 %3, !387, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1522, ptr %10, !DIExpression(), !1510)
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !1523
  store i32 %4, ptr %11, align 16, !dbg !1524, !DIAssignID !1525
    #dbg_assign(i32 %4, !387, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1525, ptr %11, !DIExpression(), !1510)
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !1526
  store i32 %5, ptr %12, align 4, !dbg !1527, !DIAssignID !1528
    #dbg_assign(i32 %5, !387, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1528, ptr %12, !DIExpression(), !1510)
  %13 = tail call ptr @getenv(ptr noundef nonnull @.str.50) #12, !dbg !1529
  %14 = icmp eq ptr %13, null, !dbg !1531
  br i1 %14, label %23, label %15, !dbg !1532

15:                                               ; preds = %6
  %16 = call i32 @memcmp(ptr noundef nonnull %7, ptr noundef nonnull @Port_SongDebug.last, i64 noundef 24) #12, !dbg !1533
  %17 = icmp eq i32 %16, 0, !dbg !1534
  br i1 %17, label %23, label %18, !dbg !1535

18:                                               ; preds = %15
  %19 = call ptr @memcpy(ptr noundef nonnull @Port_SongDebug.last, ptr noundef nonnull %7, i64 noundef 24) #12, !dbg !1536
  %20 = call ptr @__acrt_iob_func(i32 noundef 2) #12, !dbg !1538
  %21 = add nsw i32 %4, %2, !dbg !1539
  %22 = add nsw i32 %5, %3, !dbg !1540
  call void (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef @.str.51, i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %21, i32 noundef %22) #14, !dbg !1541
  br label %23, !dbg !1542

23:                                               ; preds = %18, %15, %6
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !1543
  ret void, !dbg !1544
}

; Function Attrs: noimplicitfloat
declare !dbg !1545 dso_local i32 @memcmp(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1548 dso_local i32 @strtol(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #8

; Function Attrs: noimplicitfloat nounwind
declare !dbg !1551 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #8

; Function Attrs: noimplicitfloat
declare !dbg !1557 dso_local i32 @__mingw_vsscanf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1560 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fabs.f64(double) #10

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare ptr @llvm.load.relative.i64(ptr, i64) #11

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat noreturn nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #9 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(argmem: read) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #15 = { nobuiltin noimplicitfloat noreturn nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!441, !442, !443, !444, !445, !446, !447}
!llvm.ident = !{!448}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sMenuScene3D", scope: !2, file: !26, line: 44, type: !7, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !23, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/headless.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5, !6, !8, !10, !11, !14, !15, !18, !20, !22, !7}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!9 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !16, line: 80, baseType: !17)
!16 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!17 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !19, line: 40, baseType: !10)
!19 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!22 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!23 = !{!24, !30, !35, !85, !90, !95, !100, !105, !110, !115, !117, !119, !124, !129, !131, !134, !136, !141, !146, !152, !154, !159, !164, !169, !174, !176, !181, !186, !188, !190, !192, !197, !202, !295, !297, !302, !304, !309, !311, !316, !318, !323, !325, !327, !332, !334, !336, !338, !343, !348, !353, !358, !363, !365, !370, !375, !389, !391, !396, !398, !400, !0, !402, !405, !407, !409, !411, !413, !416, !418, !420, !432}
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !26, line: 123, type: !27, isLocal: true, isDefinition: true)
!26 = !DIFile(filename: "/src/port/src/headless.c", directory: "")
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 88, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 11)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !26, line: 125, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 72, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 9)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "selected", scope: !37, file: !26, line: 128, type: !7, isLocal: true, isDefinition: true)
!37 = distinct !DISubprogram(name: "__wrap_Progress_Main", scope: !26, file: !26, line: 114, type: !38, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !40, keyInstructions: true)
!38 = !DISubroutineType(types: !39)
!39 = !{!7, !7}
!40 = !{!41, !42, !45, !49, !53, !54, !55, !62, !63, !79, !83, !84}
!41 = !DILocalVariable(name: "arg", arg: 1, scope: !37, file: !26, line: 114, type: !7)
!42 = !DILocalVariable(name: "path", scope: !37, file: !26, line: 115, type: !43)
!43 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!44 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!45 = !DILocalVariable(name: "r", scope: !46, file: !26, line: 138, type: !7)
!46 = distinct !DILexicalBlock(scope: !47, file: !26, line: 137, column: 9)
!47 = distinct !DILexicalBlock(scope: !48, file: !26, line: 125, column: 67)
!48 = distinct !DILexicalBlock(scope: !37, file: !26, line: 125, column: 9)
!49 = !DILocalVariable(name: "type", scope: !50, file: !26, line: 155, type: !7)
!50 = distinct !DILexicalBlock(scope: !51, file: !26, line: 154, column: 17)
!51 = distinct !DILexicalBlock(scope: !52, file: !26, line: 142, column: 108)
!52 = distinct !DILexicalBlock(scope: !46, file: !26, line: 142, column: 17)
!53 = !DILocalVariable(name: "dp", scope: !50, file: !26, line: 155, type: !7)
!54 = !DILocalVariable(name: "time", scope: !50, file: !26, line: 155, type: !7)
!55 = !DILocalVariable(name: "key", scope: !56, file: !26, line: 173, type: !59)
!56 = distinct !DILexicalBlock(scope: !57, file: !26, line: 172, column: 50)
!57 = distinct !DILexicalBlock(scope: !58, file: !26, line: 172, column: 29)
!58 = distinct !DILexicalBlock(scope: !50, file: !26, line: 163, column: 21)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 4)
!62 = !DILocalVariable(name: "k", scope: !56, file: !26, line: 174, type: !7)
!63 = !DILocalVariable(name: "fp", scope: !64, file: !26, line: 200, type: !66)
!64 = distinct !DILexicalBlock(scope: !65, file: !26, line: 198, column: 30)
!65 = distinct !DILexicalBlock(scope: !37, file: !26, line: 198, column: 9)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !68, line: 34, baseType: !69)
!68 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !68, line: 24, size: 384, align: 64, elements: !70)
!70 = !{!71, !72, !73, !74, !75, !76, !77, !78}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !69, file: !68, line: 25, baseType: !8, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !69, file: !68, line: 26, baseType: !7, size: 32, offset: 64)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !69, file: !68, line: 27, baseType: !8, size: 64, offset: 128)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !69, file: !68, line: 28, baseType: !7, size: 32, offset: 192)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !69, file: !68, line: 29, baseType: !7, size: 32, offset: 224)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !69, file: !68, line: 30, baseType: !7, size: 32, offset: 256)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !69, file: !68, line: 31, baseType: !7, size: 32, offset: 288)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !69, file: !68, line: 32, baseType: !8, size: 64, offset: 320)
!79 = !DILocalVariable(name: "defender", scope: !80, file: !26, line: 216, type: !7)
!80 = distinct !DILexicalBlock(scope: !81, file: !26, line: 214, column: 43)
!81 = distinct !DILexicalBlock(scope: !82, file: !26, line: 214, column: 12)
!82 = distinct !DILexicalBlock(scope: !65, file: !26, line: 213, column: 12)
!83 = !DILocalVariable(name: "attacker", scope: !80, file: !26, line: 216, type: !7)
!84 = !DILocalVariable(name: "slot", scope: !80, file: !26, line: 216, type: !7)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !26, line: 129, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 136, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 17)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !26, line: 182, type: !92, isLocal: true, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 304, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 38)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !26, line: 182, type: !97, isLocal: true, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 112, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 14)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !26, line: 182, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 12)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !26, line: 182, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 80, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 10)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !26, line: 183, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 48, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 6)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !26, line: 183, type: !112, isLocal: true, isDefinition: true)
!117 = !DIGlobalVariableExpression(var: !118, expr: !DIExpression())
!118 = distinct !DIGlobalVariable(scope: null, file: !26, line: 183, type: !112, isLocal: true, isDefinition: true)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !26, line: 183, type: !121, isLocal: true, isDefinition: true)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 8, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 1)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !26, line: 184, type: !126, isLocal: true, isDefinition: true)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 24, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 3)
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(scope: null, file: !26, line: 184, type: !126, isLocal: true, isDefinition: true)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !26, line: 184, type: !133, isLocal: true, isDefinition: true)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 32, elements: !60)
!134 = !DIGlobalVariableExpression(var: !135, expr: !DIExpression())
!135 = distinct !DIGlobalVariable(scope: null, file: !26, line: 184, type: !133, isLocal: true, isDefinition: true)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !26, line: 184, type: !138, isLocal: true, isDefinition: true)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 40, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 5)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(scope: null, file: !26, line: 195, type: !143, isLocal: true, isDefinition: true)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 176, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 22)
!146 = !DIGlobalVariableExpression(var: !147, expr: !DIExpression())
!147 = distinct !DIGlobalVariable(name: "buf", scope: !37, file: !26, line: 199, type: !148, isLocal: true, isDefinition: true, align: 128)
!148 = !DICompositeType(tag: DW_TAG_array_type, baseType: !149, size: 876544, elements: !150)
!149 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !19, line: 36, baseType: !13)
!150 = !{!151}
!151 = !DISubrange(count: 109568)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !26, line: 200, type: !126, isLocal: true, isDefinition: true)
!154 = !DIGlobalVariableExpression(var: !155, expr: !DIExpression())
!155 = distinct !DIGlobalVariable(scope: null, file: !26, line: 203, type: !156, isLocal: true, isDefinition: true)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 400, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 50)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(scope: null, file: !26, line: 209, type: !161, isLocal: true, isDefinition: true)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 368, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 46)
!164 = !DIGlobalVariableExpression(var: !165, expr: !DIExpression())
!165 = distinct !DIGlobalVariable(scope: null, file: !26, line: 212, type: !166, isLocal: true, isDefinition: true)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !167)
!167 = !{!168}
!168 = !DISubrange(count: 16)
!169 = !DIGlobalVariableExpression(var: !170, expr: !DIExpression())
!170 = distinct !DIGlobalVariable(scope: null, file: !26, line: 214, type: !171, isLocal: true, isDefinition: true)
!171 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 168, elements: !172)
!172 = !{!173}
!173 = !DISubrange(count: 21)
!174 = !DIGlobalVariableExpression(var: !175, expr: !DIExpression())
!175 = distinct !DIGlobalVariable(scope: null, file: !26, line: 217, type: !32, isLocal: true, isDefinition: true)
!176 = !DIGlobalVariableExpression(var: !177, expr: !DIExpression())
!177 = distinct !DIGlobalVariable(scope: null, file: !26, line: 217, type: !178, isLocal: true, isDefinition: true)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 280, elements: !179)
!179 = !{!180}
!180 = !DISubrange(count: 35)
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(scope: null, file: !26, line: 220, type: !183, isLocal: true, isDefinition: true)
!183 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 208, elements: !184)
!184 = !{!185}
!185 = !DISubrange(count: 26)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !26, line: 223, type: !107, isLocal: true, isDefinition: true)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !26, line: 226, type: !102, isLocal: true, isDefinition: true)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(scope: null, file: !26, line: 227, type: !102, isLocal: true, isDefinition: true)
!192 = !DIGlobalVariableExpression(var: !193, expr: !DIExpression())
!193 = distinct !DIGlobalVariable(scope: null, file: !26, line: 228, type: !194, isLocal: true, isDefinition: true)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 328, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 41)
!197 = !DIGlobalVariableExpression(var: !198, expr: !DIExpression())
!198 = distinct !DIGlobalVariable(scope: null, file: !26, line: 262, type: !199, isLocal: true, isDefinition: true)
!199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 120, elements: !200)
!200 = !{!201}
!201 = !DISubrange(count: 15)
!202 = !DIGlobalVariableExpression(var: !203, expr: !DIExpression())
!203 = distinct !DIGlobalVariable(name: "every", scope: !204, file: !26, line: 310, type: !7, isLocal: true, isDefinition: true)
!204 = distinct !DISubprogram(name: "Port_Trace", scope: !26, file: !26, line: 309, type: !205, scopeLine: 309, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !207, keyInstructions: true)
!205 = !DISubroutineType(types: !206)
!206 = !{null, !10}
!207 = !{!208, !209, !213, !216, !217, !218, !228, !229, !233, !234, !237, !240, !247, !248, !254, !257, !258, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !271, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !286, !288, !291, !292, !294}
!208 = !DILocalVariable(name: "vblanks", arg: 1, scope: !204, file: !26, line: 309, type: !10)
!209 = !DILocalVariable(name: "p", scope: !204, file: !26, line: 311, type: !210, align: 128)
!210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 256, elements: !211)
!211 = !{!212, !61}
!212 = !DISubrange(count: 2)
!213 = !DILocalVariable(name: "u", scope: !204, file: !26, line: 312, type: !214)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 192, elements: !215)
!215 = !{!212, !128}
!216 = !DILocalVariable(name: "clock", scope: !204, file: !26, line: 313, type: !6)
!217 = !DILocalVariable(name: "i", scope: !204, file: !26, line: 314, type: !7)
!218 = !DILocalVariable(name: "f", scope: !219, file: !26, line: 322, type: !220)
!219 = distinct !DILexicalBlock(scope: !204, file: !26, line: 316, column: 5)
!220 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !204, file: !26, line: 322, size: 384, elements: !221)
!221 = !{!222, !225, !226, !227}
!222 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !220, file: !26, line: 322, baseType: !223, size: 64)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 64, elements: !224)
!224 = !{!212}
!225 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !220, file: !26, line: 322, baseType: !214, size: 192, offset: 64)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !220, file: !26, line: 322, baseType: !7, size: 32, offset: 256)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "rnd", scope: !220, file: !26, line: 322, baseType: !17, size: 64, offset: 320)
!228 = !DILocalVariable(name: "battle", scope: !219, file: !26, line: 323, type: !7)
!229 = !DILocalVariable(name: "q", scope: !230, file: !26, line: 326, type: !232, align: 128)
!230 = distinct !DILexicalBlock(scope: !231, file: !26, line: 325, column: 58)
!231 = distinct !DILexicalBlock(scope: !219, file: !26, line: 325, column: 13)
!232 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 128, elements: !60)
!233 = !DILocalVariable(name: "k", scope: !230, file: !26, line: 327, type: !7)
!234 = !DILocalVariable(name: "now", scope: !235, file: !26, line: 363, type: !10)
!235 = distinct !DILexicalBlock(scope: !236, file: !26, line: 361, column: 123)
!236 = distinct !DILexicalBlock(scope: !204, file: !26, line: 361, column: 9)
!237 = !DILocalVariable(name: "t", scope: !238, file: !26, line: 366, type: !43)
!238 = distinct !DILexicalBlock(scope: !239, file: !26, line: 365, column: 26)
!239 = distinct !DILexicalBlock(scope: !235, file: !26, line: 365, column: 13)
!240 = !DILocalVariable(name: "name", scope: !241, file: !26, line: 371, type: !244)
!241 = distinct !DILexicalBlock(scope: !242, file: !26, line: 370, column: 66)
!242 = distinct !DILexicalBlock(scope: !243, file: !26, line: 370, column: 21)
!243 = distinct !DILexicalBlock(scope: !238, file: !26, line: 369, column: 32)
!244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !245)
!245 = !{!246}
!246 = !DISubrange(count: 64)
!247 = !DILocalVariable(name: "fp", scope: !241, file: !26, line: 372, type: !66)
!248 = !DILocalVariable(name: "fp", scope: !249, file: !26, line: 413, type: !66)
!249 = distinct !DILexicalBlock(scope: !250, file: !26, line: 412, column: 44)
!250 = distinct !DILexicalBlock(scope: !251, file: !26, line: 412, column: 20)
!251 = distinct !DILexicalBlock(scope: !252, file: !26, line: 410, column: 13)
!252 = distinct !DILexicalBlock(scope: !253, file: !26, line: 407, column: 125)
!253 = distinct !DILexicalBlock(scope: !204, file: !26, line: 407, column: 9)
!254 = !DILocalVariable(name: "chr", scope: !255, file: !26, line: 449, type: !8)
!255 = distinct !DILexicalBlock(scope: !256, file: !26, line: 443, column: 101)
!256 = distinct !DILexicalBlock(scope: !204, file: !26, line: 443, column: 9)
!257 = !DILocalVariable(name: "eye", scope: !255, file: !26, line: 450, type: !20)
!258 = !DILocalVariable(name: "tgt", scope: !255, file: !26, line: 450, type: !20)
!259 = !DILocalVariable(name: "v0", scope: !255, file: !26, line: 451, type: !232, align: 128)
!260 = !DILocalVariable(name: "v1", scope: !255, file: !26, line: 451, type: !232, align: 128)
!261 = !DILocalVariable(name: "v2", scope: !255, file: !26, line: 451, type: !232, align: 128)
!262 = !DILocalVariable(name: "out", scope: !255, file: !26, line: 452, type: !232, align: 128)
!263 = !DILocalVariable(name: "frac", scope: !255, file: !26, line: 452, type: !21)
!264 = !DILocalVariable(name: "n", scope: !255, file: !26, line: 453, type: !7)
!265 = !DILocalVariable(name: "hits", scope: !255, file: !26, line: 453, type: !7)
!266 = !DILocalVariable(name: "obj", scope: !255, file: !26, line: 453, type: !7)
!267 = !DILocalVariable(name: "k", scope: !255, file: !26, line: 453, type: !7)
!268 = !DILocalVariable(name: "r", scope: !255, file: !26, line: 453, type: !7)
!269 = !DILocalVariable(name: "d", scope: !255, file: !26, line: 454, type: !270)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 192, elements: !127)
!271 = !DILocalVariable(name: "e1", scope: !272, file: !26, line: 460, type: !270)
!272 = distinct !DILexicalBlock(scope: !273, file: !26, line: 459, column: 33)
!273 = distinct !DILexicalBlock(scope: !255, file: !26, line: 459, column: 9)
!274 = !DILocalVariable(name: "e2", scope: !272, file: !26, line: 460, type: !270)
!275 = !DILocalVariable(name: "pv", scope: !272, file: !26, line: 460, type: !270)
!276 = !DILocalVariable(name: "tv", scope: !272, file: !26, line: 460, type: !270)
!277 = !DILocalVariable(name: "qv", scope: !272, file: !26, line: 460, type: !270)
!278 = !DILocalVariable(name: "det", scope: !272, file: !26, line: 460, type: !22)
!279 = !DILocalVariable(name: "u", scope: !272, file: !26, line: 460, type: !22)
!280 = !DILocalVariable(name: "v", scope: !272, file: !26, line: 460, type: !22)
!281 = !DILocalVariable(name: "t", scope: !272, file: !26, line: 460, type: !22)
!282 = !DILocalVariable(name: "j", scope: !272, file: !26, line: 461, type: !7)
!283 = !DILocalVariable(name: "flags", scope: !284, file: !26, line: 472, type: !10)
!284 = distinct !DILexicalBlock(scope: !285, file: !26, line: 471, column: 69)
!285 = distinct !DILexicalBlock(scope: !272, file: !26, line: 471, column: 17)
!286 = !DILocalVariable(name: "chr", scope: !287, file: !26, line: 489, type: !20)
!287 = distinct !DILexicalBlock(scope: !204, file: !26, line: 486, column: 5)
!288 = !DILocalVariable(name: "eye", scope: !289, file: !26, line: 491, type: !20)
!289 = distinct !DILexicalBlock(scope: !290, file: !26, line: 490, column: 75)
!290 = distinct !DILexicalBlock(scope: !287, file: !26, line: 490, column: 13)
!291 = !DILocalVariable(name: "g", scope: !289, file: !26, line: 491, type: !21)
!292 = !DILocalVariable(name: "ue", scope: !289, file: !26, line: 492, type: !293)
!293 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 96, elements: !127)
!294 = !DILocalVariable(name: "ug", scope: !289, file: !26, line: 492, type: !10)
!295 = !DIGlobalVariableExpression(var: !296, expr: !DIExpression())
!296 = distinct !DIGlobalVariable(scope: null, file: !26, line: 325, type: !32, isLocal: true, isDefinition: true)
!297 = !DIGlobalVariableExpression(var: !298, expr: !DIExpression())
!298 = distinct !DIGlobalVariable(scope: null, file: !26, line: 351, type: !299, isLocal: true, isDefinition: true)
!299 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 344, elements: !300)
!300 = !{!301}
!301 = !DISubrange(count: 43)
!302 = !DIGlobalVariableExpression(var: !303, expr: !DIExpression())
!303 = distinct !DIGlobalVariable(scope: null, file: !26, line: 357, type: !107, isLocal: true, isDefinition: true)
!304 = !DIGlobalVariableExpression(var: !305, expr: !DIExpression())
!305 = distinct !DIGlobalVariable(scope: null, file: !26, line: 361, type: !306, isLocal: true, isDefinition: true)
!306 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 56, elements: !307)
!307 = !{!308}
!308 = !DISubrange(count: 7)
!309 = !DIGlobalVariableExpression(var: !310, expr: !DIExpression())
!310 = distinct !DIGlobalVariable(name: "last", scope: !204, file: !26, line: 362, type: !10, isLocal: true, isDefinition: true)
!311 = !DIGlobalVariableExpression(var: !312, expr: !DIExpression())
!312 = distinct !DIGlobalVariable(scope: null, file: !26, line: 374, type: !313, isLocal: true, isDefinition: true)
!313 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 184, elements: !314)
!314 = !{!315}
!315 = !DISubrange(count: 23)
!316 = !DIGlobalVariableExpression(var: !317, expr: !DIExpression())
!317 = distinct !DIGlobalVariable(scope: null, file: !26, line: 375, type: !126, isLocal: true, isDefinition: true)
!318 = !DIGlobalVariableExpression(var: !319, expr: !DIExpression())
!319 = distinct !DIGlobalVariable(scope: null, file: !26, line: 395, type: !320, isLocal: true, isDefinition: true)
!320 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 384, elements: !321)
!321 = !{!322}
!322 = !DISubrange(count: 48)
!323 = !DIGlobalVariableExpression(var: !324, expr: !DIExpression())
!324 = distinct !DIGlobalVariable(scope: null, file: !26, line: 407, type: !32, isLocal: true, isDefinition: true)
!325 = !DIGlobalVariableExpression(var: !326, expr: !DIExpression())
!326 = distinct !DIGlobalVariable(name: "since", scope: !204, file: !26, line: 408, type: !10, isLocal: true, isDefinition: true)
!327 = !DIGlobalVariableExpression(var: !328, expr: !DIExpression())
!328 = distinct !DIGlobalVariable(scope: null, file: !26, line: 420, type: !329, isLocal: true, isDefinition: true)
!329 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 640, elements: !330)
!330 = !{!331}
!331 = !DISubrange(count: 80)
!332 = !DIGlobalVariableExpression(var: !333, expr: !DIExpression())
!333 = distinct !DIGlobalVariable(scope: null, file: !26, line: 425, type: !97, isLocal: true, isDefinition: true)
!334 = !DIGlobalVariableExpression(var: !335, expr: !DIExpression())
!335 = distinct !DIGlobalVariable(name: "last", scope: !204, file: !26, line: 426, type: !7, isLocal: true, isDefinition: true)
!336 = !DIGlobalVariableExpression(var: !337, expr: !DIExpression())
!337 = distinct !DIGlobalVariable(scope: null, file: !26, line: 428, type: !299, isLocal: true, isDefinition: true)
!338 = !DIGlobalVariableExpression(var: !339, expr: !DIExpression())
!339 = distinct !DIGlobalVariable(scope: null, file: !26, line: 443, type: !340, isLocal: true, isDefinition: true)
!340 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 104, elements: !341)
!341 = !{!342}
!342 = !DISubrange(count: 13)
!343 = !DIGlobalVariableExpression(var: !344, expr: !DIExpression())
!344 = distinct !DIGlobalVariable(scope: null, file: !26, line: 456, type: !345, isLocal: true, isDefinition: true)
!345 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 888, elements: !346)
!346 = !{!347}
!347 = !DISubrange(count: 111)
!348 = !DIGlobalVariableExpression(var: !349, expr: !DIExpression())
!349 = distinct !DIGlobalVariable(scope: null, file: !26, line: 475, type: !350, isLocal: true, isDefinition: true)
!350 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 696, elements: !351)
!351 = !{!352}
!352 = !DISubrange(count: 87)
!353 = !DIGlobalVariableExpression(var: !354, expr: !DIExpression())
!354 = distinct !DIGlobalVariable(scope: null, file: !26, line: 480, type: !355, isLocal: true, isDefinition: true)
!355 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 928, elements: !356)
!356 = !{!357}
!357 = !DISubrange(count: 116)
!358 = !DIGlobalVariableExpression(var: !359, expr: !DIExpression())
!359 = distinct !DIGlobalVariable(scope: null, file: !26, line: 483, type: !360, isLocal: true, isDefinition: true)
!360 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 744, elements: !361)
!361 = !{!362}
!362 = !DISubrange(count: 93)
!363 = !DIGlobalVariableExpression(var: !364, expr: !DIExpression())
!364 = distinct !DIGlobalVariable(scope: null, file: !26, line: 490, type: !97, isLocal: true, isDefinition: true)
!365 = !DIGlobalVariableExpression(var: !366, expr: !DIExpression())
!366 = distinct !DIGlobalVariable(scope: null, file: !26, line: 495, type: !367, isLocal: true, isDefinition: true)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 352, elements: !368)
!368 = !{!369}
!369 = !DISubrange(count: 44)
!370 = !DIGlobalVariableExpression(var: !371, expr: !DIExpression())
!371 = distinct !DIGlobalVariable(scope: null, file: !26, line: 498, type: !372, isLocal: true, isDefinition: true)
!372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 752, elements: !373)
!373 = !{!374}
!374 = !DISubrange(count: 94)
!375 = !DIGlobalVariableExpression(var: !376, expr: !DIExpression())
!376 = distinct !DIGlobalVariable(name: "last", scope: !377, file: !26, line: 507, type: !388, isLocal: true, isDefinition: true)
!377 = distinct !DISubprogram(name: "Port_SongDebug", scope: !26, file: !26, line: 506, type: !378, scopeLine: 506, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !380, keyInstructions: true)
!378 = !DISubroutineType(types: !379)
!379 = !{null, !7, !7, !7, !7, !7, !7}
!380 = !{!381, !382, !383, !384, !385, !386, !387}
!381 = !DILocalVariable(name: "state", arg: 1, scope: !377, file: !26, line: 506, type: !7)
!382 = !DILocalVariable(name: "idx", arg: 2, scope: !377, file: !26, line: 506, type: !7)
!383 = !DILocalVariable(name: "px", arg: 3, scope: !377, file: !26, line: 506, type: !7)
!384 = !DILocalVariable(name: "py", arg: 4, scope: !377, file: !26, line: 506, type: !7)
!385 = !DILocalVariable(name: "cx", arg: 5, scope: !377, file: !26, line: 506, type: !7)
!386 = !DILocalVariable(name: "cy", arg: 6, scope: !377, file: !26, line: 506, type: !7)
!387 = !DILocalVariable(name: "now", scope: !377, file: !26, line: 508, type: !388)
!388 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 192, elements: !113)
!389 = !DIGlobalVariableExpression(var: !390, expr: !DIExpression())
!390 = distinct !DIGlobalVariable(scope: null, file: !26, line: 510, type: !199, isLocal: true, isDefinition: true)
!391 = !DIGlobalVariableExpression(var: !392, expr: !DIExpression())
!392 = distinct !DIGlobalVariable(scope: null, file: !26, line: 512, type: !393, isLocal: true, isDefinition: true)
!393 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 760, elements: !394)
!394 = !{!395}
!395 = !DISubrange(count: 95)
!396 = !DIGlobalVariableExpression(var: !397, expr: !DIExpression())
!397 = distinct !DIGlobalVariable(name: "sBattles", scope: !2, file: !26, line: 26, type: !7, isLocal: true, isDefinition: true)
!398 = !DIGlobalVariableExpression(var: !399, expr: !DIExpression())
!399 = distinct !DIGlobalVariable(name: "sFromMenu", scope: !2, file: !26, line: 27, type: !7, isLocal: true, isDefinition: true)
!400 = !DIGlobalVariableExpression(var: !401, expr: !DIExpression())
!401 = distinct !DIGlobalVariable(name: "gPortMenuMode", scope: !2, file: !26, line: 40, type: !7, isLocal: false, isDefinition: true)
!402 = !DIGlobalVariableExpression(var: !403, expr: !DIExpression())
!403 = distinct !DIGlobalVariable(name: "gPortUnlockAll", scope: !2, file: !26, line: 53, type: !404, isLocal: false, isDefinition: true)
!404 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !7)
!405 = !DIGlobalVariableExpression(var: !406, expr: !DIExpression())
!406 = distinct !DIGlobalVariable(name: "gPortUnlockDone", scope: !2, file: !26, line: 53, type: !404, isLocal: false, isDefinition: true)
!407 = !DIGlobalVariableExpression(var: !408, expr: !DIExpression())
!408 = distinct !DIGlobalVariable(name: "sNetEntered", scope: !2, file: !26, line: 60, type: !7, isLocal: true, isDefinition: true)
!409 = !DIGlobalVariableExpression(var: !410, expr: !DIExpression())
!410 = distinct !DIGlobalVariable(name: "sNetArrivedAt", scope: !2, file: !26, line: 64, type: !10, isLocal: true, isDefinition: true)
!411 = !DIGlobalVariableExpression(var: !412, expr: !DIExpression())
!412 = distinct !DIGlobalVariable(name: "gPortStageReplaceCount", scope: !2, file: !26, line: 69, type: !7, isLocal: false, isDefinition: true)
!413 = !DIGlobalVariableExpression(var: !414, expr: !DIExpression())
!414 = distinct !DIGlobalVariable(name: "gPortReplaceOld", scope: !2, file: !26, line: 70, type: !415, isLocal: false, isDefinition: true)
!415 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 512, elements: !167)
!416 = !DIGlobalVariableExpression(var: !417, expr: !DIExpression())
!417 = distinct !DIGlobalVariable(name: "gPortReplaceNew", scope: !2, file: !26, line: 71, type: !415, isLocal: false, isDefinition: true)
!418 = !DIGlobalVariableExpression(var: !419, expr: !DIExpression())
!419 = distinct !DIGlobalVariable(name: "gPortNetMenuRequest", scope: !2, file: !26, line: 256, type: !404, isLocal: false, isDefinition: true)
!420 = !DIGlobalVariableExpression(var: !421, expr: !DIExpression())
!421 = distinct !DIGlobalVariable(name: "done", scope: !422, file: !26, line: 74, type: !7, isLocal: true, isDefinition: true)
!422 = distinct !DISubprogram(name: "port_stage_replace_init", scope: !26, file: !26, line: 73, type: !423, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !425, keyInstructions: true)
!423 = !DISubroutineType(types: !424)
!424 = !{null}
!425 = !{!426, !427, !429, !431}
!426 = !DILocalVariable(name: "p", scope: !422, file: !26, line: 75, type: !43)
!427 = !DILocalVariable(name: "end", scope: !428, file: !26, line: 82, type: !8)
!428 = distinct !DILexicalBlock(scope: !422, file: !26, line: 81, column: 75)
!429 = !DILocalVariable(name: "old", scope: !428, file: !26, line: 83, type: !430)
!430 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!431 = !DILocalVariable(name: "nw", scope: !428, file: !26, line: 84, type: !430)
!432 = !DIGlobalVariableExpression(var: !433, expr: !DIExpression())
!433 = distinct !DIGlobalVariable(scope: null, file: !26, line: 80, type: !434, isLocal: true, isDefinition: true)
!434 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 144, elements: !435)
!435 = !{!436}
!436 = !DISubrange(count: 18)
!437 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!438 = !DIGlobalVariableExpression(var: !408, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!439 = !DIGlobalVariableExpression(var: !399, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!440 = !DIGlobalVariableExpression(var: !421, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!441 = !{i32 7, !"Dwarf Version", i32 4}
!442 = !{i32 2, !"Debug Info Version", i32 3}
!443 = !{i32 1, !"wchar_size", i32 2}
!444 = !{i32 8, !"PIC Level", i32 2}
!445 = !{i32 7, !"uwtable", i32 2}
!446 = !{i32 1, !"MaxTLSAlign", i32 65536}
!447 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!448 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!449 = distinct !DISubprogram(name: "Port_MenuScene3D", scope: !26, file: !26, line: 45, type: !450, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !452, keyInstructions: true)
!450 = !DISubroutineType(types: !451)
!451 = !{null, !7}
!452 = !{!453}
!453 = !DILocalVariable(name: "on", arg: 1, scope: !449, file: !26, line: 45, type: !7)
!454 = !DILocation(line: 0, scope: !449)
!455 = !DILocation(line: 46, column: 13, scope: !449, atomGroup: 1, atomRank: 3)
!456 = !DILocation(line: 46, column: 13, scope: !449, atomGroup: 1, atomRank: 2)
!457 = !DILocation(line: 47, column: 15, scope: !458)
!458 = distinct !DILexicalBlock(scope: !449, file: !26, line: 47, column: 9)
!459 = !DILocation(line: 47, column: 12, scope: !458, atomGroup: 2, atomRank: 2)
!460 = !DILocation(line: 47, column: 12, scope: !458, atomGroup: 2, atomRank: 1)
!461 = !DILocation(line: 48, column: 22, scope: !462, atomGroup: 3, atomRank: 1)
!462 = distinct !DILexicalBlock(scope: !458, file: !26, line: 47, column: 29)
!463 = !DILocation(line: 49, column: 25, scope: !462, atomGroup: 4, atomRank: 3)
!464 = !DILocation(line: 49, column: 25, scope: !462, atomGroup: 4, atomRank: 2)
!465 = !DILocation(line: 49, column: 23, scope: !462, atomGroup: 4, atomRank: 1)
!466 = !DILocation(line: 50, column: 5, scope: !462)
!467 = !DILocation(line: 51, column: 1, scope: !449, atomGroup: 5, atomRank: 1)
!468 = distinct !DIAssignID()
!469 = distinct !DIAssignID()
!470 = !DILocation(line: 0, scope: !50)
!471 = distinct !DIAssignID()
!472 = distinct !DIAssignID()
!473 = distinct !DIAssignID()
!474 = !DILocation(line: 0, scope: !56)
!475 = distinct !DIAssignID()
!476 = !DILocation(line: 0, scope: !80)
!477 = distinct !DIAssignID()
!478 = distinct !DIAssignID()
!479 = !DILocation(line: 0, scope: !37)
!480 = !DILocation(line: 116, column: 5, scope: !37)
!481 = !DILocation(line: 117, column: 5, scope: !37)
!482 = !DILocation(line: 120, column: 9, scope: !483)
!483 = distinct !DILexicalBlock(scope: !37, file: !26, line: 118, column: 5)
!484 = !DILocation(line: 0, scope: !428, inlinedAt: !485)
!485 = distinct !DILocation(line: 122, column: 5, scope: !37)
!486 = !DILocation(line: 76, column: 9, scope: !487, inlinedAt: !485)
!487 = distinct !DILexicalBlock(scope: !422, file: !26, line: 76, column: 9)
!488 = !DILocation(line: 76, column: 9, scope: !487, inlinedAt: !485, atomGroup: 1, atomRank: 1)
!489 = !DILocation(line: 79, column: 10, scope: !422, inlinedAt: !485, atomGroup: 3, atomRank: 1)
!490 = !DILocation(line: 80, column: 9, scope: !422, inlinedAt: !485, atomGroup: 4, atomRank: 2)
!491 = !DILocation(line: 0, scope: !422, inlinedAt: !485)
!492 = !DILocation(line: 81, column: 14, scope: !422, inlinedAt: !485, atomGroup: 127, atomRank: 2)
!493 = !DILocation(line: 81, column: 29, scope: !422, inlinedAt: !485, atomGroup: 127, atomRank: 1)
!494 = !DILocation(line: 81, column: 32, scope: !422, inlinedAt: !485)
!495 = !DILocation(line: 81, column: 35, scope: !422, inlinedAt: !485, atomGroup: 130, atomRank: 2)
!496 = !DILocation(line: 81, column: 43, scope: !422, inlinedAt: !485, atomGroup: 130, atomRank: 1)
!497 = !DILocation(line: 82, column: 9, scope: !428, inlinedAt: !485)
!498 = !DILocation(line: 83, column: 20, scope: !428, inlinedAt: !485, atomGroup: 8, atomRank: 2)
!499 = !DILocation(line: 85, column: 13, scope: !500, inlinedAt: !485)
!500 = distinct !DILexicalBlock(scope: !428, file: !26, line: 85, column: 13)
!501 = !DILocation(line: 85, column: 17, scope: !500, inlinedAt: !485, atomGroup: 9, atomRank: 2)
!502 = !DILocation(line: 85, column: 17, scope: !500, inlinedAt: !485, atomGroup: 9, atomRank: 1)
!503 = !DILocation(line: 89, column: 16, scope: !428, inlinedAt: !485)
!504 = !DILocation(line: 89, column: 9, scope: !428, inlinedAt: !485, atomGroup: 13, atomRank: 1)
!505 = !DILocation(line: 90, column: 14, scope: !506, inlinedAt: !485, atomGroup: 14, atomRank: 2)
!506 = distinct !DILexicalBlock(scope: !428, file: !26, line: 89, column: 27)
!507 = !DILocation(line: 89, column: 9, scope: !428, inlinedAt: !485)
!508 = distinct !{!508, !507, !509}
!509 = !DILocation(line: 91, column: 9, scope: !428, inlinedAt: !485)
!510 = !DILocation(line: 93, column: 14, scope: !511, inlinedAt: !485, atomGroup: 16, atomRank: 2)
!511 = distinct !DILexicalBlock(scope: !512, file: !26, line: 92, column: 24)
!512 = distinct !DILexicalBlock(scope: !428, file: !26, line: 92, column: 13)
!513 = !DILocation(line: 94, column: 9, scope: !511, inlinedAt: !485)
!514 = !DILocation(line: 95, column: 9, scope: !428, inlinedAt: !485)
!515 = !DILocation(line: 95, column: 16, scope: !428, inlinedAt: !485)
!516 = !DILocation(line: 95, column: 19, scope: !428, inlinedAt: !485, atomGroup: 17, atomRank: 1)
!517 = !DILocation(line: 96, column: 14, scope: !518, inlinedAt: !485, atomGroup: 19, atomRank: 2)
!518 = distinct !DILexicalBlock(scope: !428, file: !26, line: 95, column: 27)
!519 = !DILocation(line: 95, column: 9, scope: !428, inlinedAt: !485, atomGroup: 18, atomRank: 1)
!520 = distinct !{!520, !514, !521}
!521 = !DILocation(line: 97, column: 9, scope: !428, inlinedAt: !485)
!522 = !DILocation(line: 98, column: 14, scope: !428, inlinedAt: !485, atomGroup: 20, atomRank: 2)
!523 = !DILocation(line: 99, column: 13, scope: !524, inlinedAt: !485)
!524 = distinct !DILexicalBlock(scope: !428, file: !26, line: 99, column: 13)
!525 = !DILocation(line: 99, column: 17, scope: !524, inlinedAt: !485, atomGroup: 21, atomRank: 2)
!526 = !DILocation(line: 99, column: 17, scope: !524, inlinedAt: !485, atomGroup: 21, atomRank: 1)
!527 = !DILocation(line: 103, column: 25, scope: !428, inlinedAt: !485)
!528 = !DILocation(line: 103, column: 9, scope: !428, inlinedAt: !485)
!529 = !DILocation(line: 103, column: 49, scope: !428, inlinedAt: !485, atomGroup: 24, atomRank: 1)
!530 = !DILocation(line: 104, column: 9, scope: !428, inlinedAt: !485)
!531 = !DILocation(line: 104, column: 49, scope: !428, inlinedAt: !485, atomGroup: 25, atomRank: 1)
!532 = !DILocation(line: 105, column: 31, scope: !428, inlinedAt: !485, atomGroup: 26, atomRank: 2)
!533 = !DILocation(line: 105, column: 31, scope: !428, inlinedAt: !485, atomGroup: 26, atomRank: 1)
!534 = !DILocation(line: 106, column: 9, scope: !428, inlinedAt: !485)
!535 = !DILocation(line: 106, column: 16, scope: !428, inlinedAt: !485)
!536 = !DILocation(line: 106, column: 26, scope: !428, inlinedAt: !485, atomGroup: 27, atomRank: 1)
!537 = !DILocation(line: 107, column: 14, scope: !538, inlinedAt: !485, atomGroup: 29, atomRank: 2)
!538 = distinct !DILexicalBlock(scope: !428, file: !26, line: 106, column: 40)
!539 = distinct !{!539, !534, !540}
!540 = !DILocation(line: 108, column: 9, scope: !428, inlinedAt: !485)
!541 = !DILocation(line: 109, column: 5, scope: !422, inlinedAt: !485)
!542 = !DILocation(line: 81, column: 35, scope: !422, inlinedAt: !485, atomGroup: 6, atomRank: 2)
!543 = !DILocation(line: 81, column: 43, scope: !422, inlinedAt: !485, atomGroup: 6, atomRank: 1)
!544 = !DILocation(line: 123, column: 12, scope: !37, atomGroup: 1, atomRank: 2)
!545 = !DILocation(line: 125, column: 14, scope: !48, atomGroup: 2, atomRank: 2)
!546 = !DILocation(line: 125, column: 29, scope: !48, atomGroup: 2, atomRank: 1)
!547 = !DILocation(line: 125, column: 32, scope: !48)
!548 = !DILocation(line: 125, column: 51, scope: !48, atomGroup: 3, atomRank: 2)
!549 = !DILocation(line: 125, column: 29, scope: !48, atomGroup: 3, atomRank: 1)
!550 = !DILocation(line: 129, column: 13, scope: !551)
!551 = distinct !DILexicalBlock(scope: !552, file: !26, line: 129, column: 13)
!552 = distinct !DILexicalBlock(scope: !47, file: !26, line: 128, column: 9)
!553 = !DILocation(line: 129, column: 13, scope: !551, atomGroup: 4, atomRank: 2)
!554 = !DILocation(line: 129, column: 39, scope: !551, atomGroup: 4, atomRank: 1)
!555 = !DILocation(line: 131, column: 22, scope: !556, atomGroup: 8, atomRank: 1)
!556 = distinct !DILexicalBlock(scope: !551, file: !26, line: 129, column: 73)
!557 = !DILocation(line: 131, column: 36, scope: !556)
!558 = !DILocation(line: 131, column: 41, scope: !556)
!559 = !DILocation(line: 131, column: 41, scope: !556, atomGroup: 9, atomRank: 2)
!560 = !DILocation(line: 131, column: 41, scope: !556, atomGroup: 9, atomRank: 1)
!561 = !DILocation(line: 132, column: 29, scope: !556)
!562 = !DILocation(line: 132, column: 14, scope: !556)
!563 = !DILocation(line: 133, column: 30, scope: !556, atomGroup: 10, atomRank: 2)
!564 = !DILocation(line: 133, column: 14, scope: !556)
!565 = !DILocation(line: 133, column: 25, scope: !556)
!566 = !DILocation(line: 133, column: 29, scope: !556, atomGroup: 10, atomRank: 1)
!567 = !DILocation(line: 134, column: 31, scope: !556)
!568 = !DILocation(line: 134, column: 14, scope: !556)
!569 = !DILocation(line: 134, column: 47, scope: !556, atomGroup: 11, atomRank: 1)
!570 = !DILocation(line: 135, column: 14, scope: !556)
!571 = !DILocation(line: 135, column: 47, scope: !556, atomGroup: 12, atomRank: 1)
!572 = !DILocation(line: 136, column: 10, scope: !556)
!573 = !DILocation(line: 142, column: 17, scope: !52)
!574 = !DILocation(line: 142, column: 17, scope: !52, atomGroup: 13, atomRank: 2)
!575 = !DILocation(line: 142, column: 35, scope: !52, atomGroup: 13, atomRank: 1)
!576 = !DILocation(line: 143, column: 29, scope: !51, atomGroup: 17, atomRank: 1)
!577 = !DILocation(line: 155, column: 21, scope: !50)
!578 = !DILocation(line: 156, column: 21, scope: !50)
!579 = !DILocation(line: 157, column: 39, scope: !50)
!580 = !DILocation(line: 157, column: 44, scope: !50)
!581 = !DILocation(line: 157, column: 39, scope: !50, atomGroup: 18, atomRank: 2)
!582 = !DILocation(line: 157, column: 21, scope: !50)
!583 = !DILocation(line: 157, column: 32, scope: !50)
!584 = !DILocation(line: 157, column: 37, scope: !50, atomGroup: 18, atomRank: 1)
!585 = !DILocation(line: 158, column: 38, scope: !50)
!586 = !DILocation(line: 158, column: 21, scope: !50)
!587 = !DILocation(line: 158, column: 57, scope: !50, atomGroup: 19, atomRank: 1)
!588 = !DILocation(line: 159, column: 59, scope: !50, atomGroup: 20, atomRank: 2)
!589 = !DILocation(line: 159, column: 21, scope: !50)
!590 = !DILocation(line: 159, column: 57, scope: !50, atomGroup: 20, atomRank: 1)
!591 = !DILocation(line: 160, column: 59, scope: !50, atomGroup: 21, atomRank: 2)
!592 = !DILocation(line: 160, column: 21, scope: !50)
!593 = !DILocation(line: 160, column: 57, scope: !50, atomGroup: 21, atomRank: 1)
!594 = !DILocation(line: 161, column: 36, scope: !50)
!595 = !DILocation(line: 161, column: 21, scope: !50)
!596 = !DILocation(line: 162, column: 59, scope: !50, atomGroup: 22, atomRank: 2)
!597 = !DILocation(line: 162, column: 38, scope: !50)
!598 = !DILocation(line: 162, column: 21, scope: !50)
!599 = !DILocation(line: 162, column: 57, scope: !50, atomGroup: 22, atomRank: 1)
!600 = !DILocation(line: 172, column: 29, scope: !57)
!601 = !DILocation(line: 172, column: 44, scope: !57, atomGroup: 23, atomRank: 2)
!602 = !DILocation(line: 172, column: 44, scope: !57, atomGroup: 23, atomRank: 1)
!603 = !DILocation(line: 173, column: 29, scope: !56)
!604 = !DILocation(line: 175, column: 40, scope: !56)
!605 = !DILocation(line: 175, column: 29, scope: !56)
!606 = !DILocation(line: 177, column: 52, scope: !607, atomGroup: 27, atomRank: 2)
!607 = distinct !DILexicalBlock(scope: !608, file: !26, line: 176, column: 53)
!608 = distinct !DILexicalBlock(scope: !56, file: !26, line: 176, column: 29)
!609 = !DILocation(line: 177, column: 40, scope: !607, atomGroup: 27, atomRank: 1)
!610 = !DILocation(line: 177, column: 52, scope: !607, atomGroup: 133, atomRank: 2)
!611 = !DILocation(line: 177, column: 33, scope: !607)
!612 = !DILocation(line: 177, column: 40, scope: !607, atomGroup: 133, atomRank: 1)
!613 = !DILocation(line: 177, column: 52, scope: !607, atomGroup: 137, atomRank: 2)
!614 = !DILocation(line: 177, column: 40, scope: !607, atomGroup: 137, atomRank: 1)
!615 = !DILocation(line: 177, column: 52, scope: !607, atomGroup: 141, atomRank: 2)
!616 = !DILocation(line: 177, column: 40, scope: !607, atomGroup: 141, atomRank: 1)
!617 = !DILocation(line: 179, column: 29, scope: !56)
!618 = !DILocation(line: 180, column: 25, scope: !57)
!619 = !DILocation(line: 180, column: 25, scope: !56)
!620 = !DILocation(line: 182, column: 30, scope: !50)
!621 = !DILocation(line: 182, column: 93, scope: !50)
!622 = !DILocation(line: 182, column: 98, scope: !50, atomGroup: 30, atomRank: 2)
!623 = !DILocation(line: 182, column: 93, scope: !50, atomGroup: 30, atomRank: 1)
!624 = !DILocation(line: 183, column: 34, scope: !50, atomGroup: 31, atomRank: 2)
!625 = !DILocation(line: 183, column: 29, scope: !50, atomGroup: 31, atomRank: 1)
!626 = !DILocation(line: 183, column: 42, scope: !50)
!627 = !DILocation(line: 183, column: 45, scope: !50, atomGroup: 32, atomRank: 2)
!628 = !DILocation(line: 183, column: 42, scope: !50, atomGroup: 32, atomRank: 1)
!629 = !DILocation(line: 183, column: 65, scope: !50)
!630 = !DILocation(line: 183, column: 62, scope: !50)
!631 = !DILocation(line: 183, column: 29, scope: !50)
!632 = !DILocation(line: 184, column: 29, scope: !50)
!633 = !DILocation(line: 184, column: 29, scope: !50, atomGroup: 33, atomRank: 1)
!634 = !DILocation(line: 182, column: 21, scope: !50)
!635 = !DILocation(line: 185, column: 17, scope: !51)
!636 = !DILocation(line: 186, column: 13, scope: !51)
!637 = !DILocation(line: 187, column: 27, scope: !46, atomGroup: 36, atomRank: 1)
!638 = !DILocation(line: 188, column: 17, scope: !46, atomGroup: 37, atomRank: 2)
!639 = !DILocation(line: 0, scope: !46)
!640 = !DILocation(line: 189, column: 27, scope: !46, atomGroup: 38, atomRank: 1)
!641 = !DILocation(line: 190, column: 23, scope: !46, atomGroup: 39, atomRank: 1)
!642 = !DILocation(line: 194, column: 17, scope: !643)
!643 = distinct !DILexicalBlock(scope: !37, file: !26, line: 194, column: 9)
!644 = !DILocation(line: 194, column: 17, scope: !643, atomGroup: 41, atomRank: 2)
!645 = !DILocation(line: 194, column: 17, scope: !643, atomGroup: 41, atomRank: 1)
!646 = !DILocation(line: 194, column: 20, scope: !643, atomGroup: 42, atomRank: 2)
!647 = !DILocation(line: 194, column: 20, scope: !643, atomGroup: 42, atomRank: 1)
!648 = !DILocation(line: 194, column: 17, scope: !643, atomGroup: 128, atomRank: 2)
!649 = !DILocation(line: 194, column: 17, scope: !643, atomGroup: 128, atomRank: 1)
!650 = !DILocation(line: 194, column: 20, scope: !643, atomGroup: 129, atomRank: 2)
!651 = !DILocation(line: 194, column: 20, scope: !643, atomGroup: 129, atomRank: 1)
!652 = !DILocation(line: 195, column: 9, scope: !653)
!653 = distinct !DILexicalBlock(scope: !643, file: !26, line: 194, column: 25)
!654 = !DILocation(line: 196, column: 9, scope: !653)
!655 = !DILocation(line: 200, column: 20, scope: !64, atomGroup: 44, atomRank: 2)
!656 = !DILocation(line: 0, scope: !64)
!657 = !DILocation(line: 202, column: 16, scope: !658, atomGroup: 45, atomRank: 2)
!658 = distinct !DILexicalBlock(scope: !64, file: !26, line: 202, column: 13)
!659 = !DILocation(line: 202, column: 31, scope: !658, atomGroup: 45, atomRank: 1)
!660 = !DILocation(line: 202, column: 34, scope: !658)
!661 = !DILocation(line: 202, column: 65, scope: !658, atomGroup: 46, atomRank: 2)
!662 = !DILocation(line: 202, column: 31, scope: !658, atomGroup: 46, atomRank: 1)
!663 = !DILocation(line: 203, column: 22, scope: !664)
!664 = distinct !DILexicalBlock(scope: !658, file: !26, line: 202, column: 81)
!665 = !DILocation(line: 203, column: 13, scope: !664)
!666 = !DILocation(line: 204, column: 13, scope: !664)
!667 = !DILocation(line: 206, column: 9, scope: !64)
!668 = !DILocation(line: 207, column: 9, scope: !64)
!669 = !DILocation(line: 208, column: 14, scope: !670)
!670 = distinct !DILexicalBlock(scope: !64, file: !26, line: 208, column: 13)
!671 = !DILocation(line: 208, column: 14, scope: !670, atomGroup: 47, atomRank: 2)
!672 = !DILocation(line: 208, column: 13, scope: !670, atomGroup: 47, atomRank: 1)
!673 = !DILocation(line: 209, column: 22, scope: !674)
!674 = distinct !DILexicalBlock(scope: !670, file: !26, line: 208, column: 54)
!675 = !DILocation(line: 209, column: 13, scope: !674)
!676 = !DILocation(line: 210, column: 13, scope: !674)
!677 = !DILocation(line: 212, column: 9, scope: !64)
!678 = !DILocation(line: 213, column: 5, scope: !64)
!679 = !DILocation(line: 214, column: 12, scope: !81)
!680 = !DILocation(line: 214, column: 12, scope: !81, atomGroup: 48, atomRank: 2)
!681 = !DILocation(line: 214, column: 12, scope: !81, atomGroup: 48, atomRank: 1)
!682 = !DILocation(line: 216, column: 13, scope: !80)
!683 = !DILocation(line: 216, column: 17, scope: !80, atomGroup: 49, atomRank: 1)
!684 = distinct !DIAssignID()
!685 = !DILocation(line: 216, column: 29, scope: !80, atomGroup: 50, atomRank: 1)
!686 = distinct !DIAssignID()
!687 = !DILocation(line: 216, column: 41, scope: !80, atomGroup: 51, atomRank: 1)
!688 = distinct !DIAssignID()
!689 = !DILocation(line: 217, column: 23, scope: !690)
!690 = distinct !DILexicalBlock(scope: !80, file: !26, line: 217, column: 16)
!691 = !DILocation(line: 217, column: 16, scope: !690)
!692 = !DILocation(line: 217, column: 91, scope: !690, atomGroup: 52, atomRank: 2)
!693 = !DILocation(line: 217, column: 94, scope: !690, atomGroup: 52, atomRank: 1)
!694 = !DILocation(line: 217, column: 173, scope: !695)
!695 = distinct !DILexicalBlock(scope: !690, file: !26, line: 217, column: 163)
!696 = !DILocation(line: 217, column: 164, scope: !695)
!697 = !DILocation(line: 217, column: 232, scope: !695)
!698 = !DILocation(line: 218, column: 13, scope: !80)
!699 = !DILocation(line: 219, column: 9, scope: !81)
!700 = !DILocation(line: 219, column: 9, scope: !80)
!701 = !DILocation(line: 219, column: 15, scope: !81)
!702 = !DILocation(line: 220, column: 9, scope: !82)
!703 = !DILocation(line: 223, column: 13, scope: !704)
!704 = distinct !DILexicalBlock(scope: !82, file: !26, line: 223, column: 13)
!705 = !DILocation(line: 223, column: 33, scope: !704, atomGroup: 59, atomRank: 2)
!706 = !DILocation(line: 223, column: 33, scope: !704, atomGroup: 59, atomRank: 1)
!707 = !DILocation(line: 225, column: 54, scope: !708)
!708 = distinct !DILexicalBlock(scope: !704, file: !26, line: 223, column: 49)
!709 = !DILocation(line: 225, column: 49, scope: !708, atomGroup: 60, atomRank: 2)
!710 = !DILocation(line: 225, column: 13, scope: !708)
!711 = !DILocation(line: 225, column: 47, scope: !708, atomGroup: 60, atomRank: 1)
!712 = !DILocation(line: 226, column: 51, scope: !708)
!713 = !DILocation(line: 226, column: 73, scope: !708, atomGroup: 62, atomRank: 2)
!714 = !DILocation(line: 226, column: 51, scope: !708, atomGroup: 62, atomRank: 1)
!715 = !DILocation(line: 226, column: 95, scope: !708)
!716 = !DILocation(line: 226, column: 90, scope: !708)
!717 = !DILocation(line: 226, column: 51, scope: !708, atomGroup: 61, atomRank: 2)
!718 = !DILocation(line: 226, column: 13, scope: !708)
!719 = !DILocation(line: 226, column: 41, scope: !708)
!720 = !DILocation(line: 226, column: 49, scope: !708, atomGroup: 61, atomRank: 1)
!721 = !DILocation(line: 227, column: 51, scope: !708)
!722 = !DILocation(line: 227, column: 73, scope: !708, atomGroup: 63, atomRank: 3)
!723 = !DILocation(line: 227, column: 73, scope: !708, atomGroup: 63, atomRank: 2)
!724 = !DILocation(line: 227, column: 13, scope: !708)
!725 = !DILocation(line: 227, column: 41, scope: !708)
!726 = !DILocation(line: 227, column: 49, scope: !708, atomGroup: 63, atomRank: 1)
!727 = !DILocation(line: 228, column: 65, scope: !708)
!728 = !DILocation(line: 228, column: 93, scope: !708)
!729 = !DILocation(line: 228, column: 100, scope: !708)
!730 = !DILocation(line: 228, column: 128, scope: !708)
!731 = !DILocation(line: 228, column: 13, scope: !708)
!732 = !DILocation(line: 229, column: 9, scope: !708)
!733 = !DILocation(line: 231, column: 13, scope: !37)
!734 = !DILocation(line: 231, column: 5, scope: !37)
!735 = !DILocation(line: 232, column: 5, scope: !37, atomGroup: 64, atomRank: 1)
!736 = !DILocation(line: 233, column: 1, scope: !37, atomGroup: 65, atomRank: 1)
!737 = !DISubprogram(name: "PortStages_Init", scope: !738, file: !738, line: 13, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!738 = !DIFile(filename: "port/include/plat_stages.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!739 = !DISubprogram(name: "PortSongs_Init", scope: !740, file: !740, line: 22, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!740 = !DIFile(filename: "port/include/plat_songs.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!741 = !DISubprogram(name: "Port_VerifyStart", scope: !26, file: !26, line: 119, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = !DISubprogram(name: "getenv", scope: !743, file: !743, line: 441, type: !744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!743 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!744 = !DISubroutineType(types: !745)
!745 = !{!8, !43}
!746 = !DISubprogram(name: "Save_UnlockAll", scope: !26, file: !26, line: 55, type: !747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!747 = !DISubroutineType(types: !748)
!748 = !{null, !5}
!749 = !DISubprogram(name: "Port_ModesChoosePlayers", scope: !26, file: !26, line: 130, type: !750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!750 = !DISubroutineType(types: !751)
!751 = !{!7, !7, !7}
!752 = !DISubprogram(name: "Port_NetSession", scope: !26, file: !26, line: 56, type: !753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!753 = !DISubroutineType(types: !754)
!754 = !{!7}
!755 = !DISubprogram(name: "Port_NetRules", scope: !26, file: !26, line: 112, type: !756, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!756 = !DISubroutineType(types: !757)
!757 = !{null, !6, !6, !6}
!758 = !DISubprogram(name: "Port_NetSeed", scope: !26, file: !26, line: 168, type: !759, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!759 = !DISubroutineType(types: !760)
!760 = !{!10}
!761 = !DISubprogram(name: "Port_Srand", scope: !26, file: !26, line: 169, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!762 = !DISubprogram(name: "Port_Rand", scope: !26, file: !26, line: 170, type: !753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!763 = !DISubprogram(name: "Rand_SeedByArray", scope: !26, file: !26, line: 171, type: !764, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!764 = !DISubroutineType(types: !765)
!765 = !{null, !766, !7}
!766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!767 = distinct !DISubprogram(name: "fprintf", scope: !68, file: !68, line: 343, type: !768, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !770, keyInstructions: true)
!768 = !DISubroutineType(cc: DW_CC_nocall, types: !769)
!769 = !{!7, !66, !43, null}
!770 = !{!771, !772, !773, !774}
!771 = !DILocalVariable(name: "__stream", arg: 1, scope: !767, file: !68, line: 343, type: !66)
!772 = !DILocalVariable(name: "__format", arg: 2, scope: !767, file: !68, line: 343, type: !43)
!773 = !DILocalVariable(name: "__retval", scope: !767, file: !68, line: 345, type: !7)
!774 = !DILocalVariable(name: "__local_argv", scope: !767, file: !68, line: 346, type: !775)
!775 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !26, baseType: !8)
!776 = distinct !DIAssignID()
!777 = !DILocation(line: 0, scope: !767)
!778 = !DILocation(line: 346, column: 3, scope: !767)
!779 = !DILocation(line: 346, column: 35, scope: !767)
!780 = !DILocation(line: 347, column: 52, scope: !767)
!781 = !DILocation(line: 347, column: 14, scope: !767, atomGroup: 1, atomRank: 2)
!782 = !DILocation(line: 348, column: 3, scope: !767)
!783 = !DILocation(line: 350, column: 1, scope: !767)
!784 = !DILocation(line: 349, column: 3, scope: !767, atomGroup: 3, atomRank: 1)
!785 = !DISubprogram(name: "__acrt_iob_func", scope: !68, file: !68, line: 80, type: !786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!786 = !DISubroutineType(types: !787)
!787 = !{!66, !10}
!788 = !DISubprogram(name: "__real_Progress_Main", scope: !26, file: !26, line: 39, type: !38, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!789 = distinct !DISubprogram(name: "printf", scope: !68, file: !68, line: 354, type: !790, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !792, keyInstructions: true)
!790 = !DISubroutineType(cc: DW_CC_nocall, types: !791)
!791 = !{!7, !43, null}
!792 = !{!793, !794, !795}
!793 = !DILocalVariable(name: "__format", arg: 1, scope: !789, file: !68, line: 354, type: !43)
!794 = !DILocalVariable(name: "__retval", scope: !789, file: !68, line: 356, type: !7)
!795 = !DILocalVariable(name: "__local_argv", scope: !789, file: !68, line: 357, type: !775)
!796 = distinct !DIAssignID()
!797 = !DILocation(line: 0, scope: !789)
!798 = !DILocation(line: 357, column: 3, scope: !789)
!799 = !DILocation(line: 357, column: 35, scope: !789)
!800 = !DILocation(line: 358, column: 33, scope: !789)
!801 = !DILocation(line: 358, column: 64, scope: !789)
!802 = !DILocation(line: 358, column: 14, scope: !789, atomGroup: 1, atomRank: 2)
!803 = !DILocation(line: 359, column: 3, scope: !789)
!804 = !DILocation(line: 361, column: 1, scope: !789)
!805 = !DILocation(line: 360, column: 3, scope: !789, atomGroup: 3, atomRank: 1)
!806 = !DISubprogram(name: "fopen", scope: !68, file: !68, line: 654, type: !807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!807 = !DISubroutineType(types: !808)
!808 = !{!66, !809, !809}
!809 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !43)
!810 = !DISubprogram(name: "fread", scope: !68, file: !68, line: 659, type: !811, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!811 = !DISubroutineType(types: !812)
!812 = !{!813, !814, !813, !813, !815}
!813 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !16, line: 40, baseType: !17)
!814 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !5)
!815 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !66)
!816 = !DISubprogram(name: "fclose", scope: !68, file: !68, line: 633, type: !817, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!817 = !DISubroutineType(types: !818)
!818 = !{!7, !66}
!819 = !DISubprogram(name: "Battle_ClearWork", scope: !26, file: !26, line: 18, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!820 = !DISubprogram(name: "BattleReplay_Load", scope: !26, file: !26, line: 19, type: !821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!821 = !DISubroutineType(types: !822)
!822 = !{!7, !5, !7}
!823 = distinct !DISubprogram(name: "sscanf", scope: !68, file: !68, line: 276, type: !824, scopeLine: 277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !826, keyInstructions: true)
!824 = !DISubroutineType(types: !825)
!825 = !{!7, !43, !43, null}
!826 = !{!827, !828, !829, !830}
!827 = !DILocalVariable(name: "__source", arg: 1, scope: !823, file: !68, line: 276, type: !43)
!828 = !DILocalVariable(name: "__format", arg: 2, scope: !823, file: !68, line: 276, type: !43)
!829 = !DILocalVariable(name: "__retval", scope: !823, file: !68, line: 278, type: !7)
!830 = !DILocalVariable(name: "__local_argv", scope: !823, file: !68, line: 279, type: !775)
!831 = distinct !DIAssignID()
!832 = !DILocation(line: 0, scope: !823)
!833 = !DILocation(line: 279, column: 3, scope: !823)
!834 = !DILocation(line: 279, column: 35, scope: !823)
!835 = !DILocation(line: 280, column: 51, scope: !823)
!836 = !DILocation(line: 280, column: 14, scope: !823, atomGroup: 1, atomRank: 2)
!837 = !DILocation(line: 281, column: 3, scope: !823)
!838 = !DILocation(line: 283, column: 1, scope: !823)
!839 = !DILocation(line: 282, column: 3, scope: !823, atomGroup: 3, atomRank: 1)
!840 = !DISubprogram(name: "Port_BigBeamFixtureSetup", scope: !26, file: !26, line: 215, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!841 = !DISubroutineType(types: !842)
!842 = !{null, !7, !7, !7}
!843 = !DISubprogram(name: "Demo_SetupBattle", scope: !26, file: !26, line: 20, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!844 = !DISubprogram(name: "atoi", scope: !743, file: !743, line: 428, type: !845, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!845 = !DISubroutineType(types: !846)
!846 = !{!7, !43}
!847 = !DISubprogram(name: "BattleSide_GetMember", scope: !26, file: !26, line: 224, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!848 = !DISubroutineType(types: !849)
!849 = !{!850, !7, !7}
!850 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !851, size: 32)
!851 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !37, file: !26, line: 224, size: 96, elements: !852)
!852 = !{!853, !854, !855}
!853 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !851, file: !26, line: 224, baseType: !7, size: 32)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !851, file: !26, line: 224, baseType: !7, size: 32, offset: 32)
!855 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !851, file: !26, line: 224, baseType: !7, size: 32, offset: 64)
!856 = !DISubprogram(name: "fflush", scope: !68, file: !68, line: 642, type: !817, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = distinct !DISubprogram(name: "sceOpen", scope: !26, file: !26, line: 236, type: !858, scopeLine: 236, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !860, keyInstructions: true)
!858 = !DISubroutineType(types: !859)
!859 = !{!7, !8, !7}
!860 = !{!861, !862}
!861 = !DILocalVariable(name: "name", arg: 1, scope: !857, file: !26, line: 236, type: !8)
!862 = !DILocalVariable(name: "flags", arg: 2, scope: !857, file: !26, line: 236, type: !7)
!863 = !DILocation(line: 0, scope: !857)
!864 = !DILocation(line: 236, column: 63, scope: !857, atomGroup: 1, atomRank: 1)
!865 = distinct !DISubprogram(name: "sceLseek", scope: !26, file: !26, line: 237, type: !866, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !868, keyInstructions: true)
!866 = !DISubroutineType(types: !867)
!867 = !{!7, !7, !7, !7}
!868 = !{!869, !870, !871}
!869 = !DILocalVariable(name: "fd", arg: 1, scope: !865, file: !26, line: 237, type: !7)
!870 = !DILocalVariable(name: "offset", arg: 2, scope: !865, file: !26, line: 237, type: !7)
!871 = !DILocalVariable(name: "whence", arg: 3, scope: !865, file: !26, line: 237, type: !7)
!872 = !DILocation(line: 0, scope: !865)
!873 = !DILocation(line: 237, column: 86, scope: !865, atomGroup: 1, atomRank: 1)
!874 = distinct !DISubprogram(name: "sceRead", scope: !26, file: !26, line: 238, type: !875, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !877, keyInstructions: true)
!875 = !DISubroutineType(types: !876)
!876 = !{!7, !7, !5, !7}
!877 = !{!878, !879, !880}
!878 = !DILocalVariable(name: "fd", arg: 1, scope: !874, file: !26, line: 238, type: !7)
!879 = !DILocalVariable(name: "buf", arg: 2, scope: !874, file: !26, line: 238, type: !5)
!880 = !DILocalVariable(name: "size", arg: 3, scope: !874, file: !26, line: 238, type: !7)
!881 = !DILocation(line: 0, scope: !874)
!882 = !DILocation(line: 238, column: 65, scope: !874, atomGroup: 1, atomRank: 1)
!883 = distinct !DISubprogram(name: "sceClose", scope: !26, file: !26, line: 239, type: !38, scopeLine: 239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !884, keyInstructions: true)
!884 = !{!885}
!885 = !DILocalVariable(name: "fd", arg: 1, scope: !883, file: !26, line: 239, type: !7)
!886 = !DILocation(line: 0, scope: !883)
!887 = !DILocation(line: 239, column: 34, scope: !883, atomGroup: 1, atomRank: 1)
!888 = distinct !DISubprogram(name: "Port_NetMenuOpen", scope: !26, file: !26, line: 257, type: !423, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!889 = !DILocation(line: 258, column: 25, scope: !888, atomGroup: 1, atomRank: 1)
!890 = !DILocation(line: 259, column: 1, scope: !888, atomGroup: 2, atomRank: 1)
!891 = distinct !DISubprogram(name: "Port_NetMenuListed", scope: !26, file: !26, line: 261, type: !753, scopeLine: 261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !892, keyInstructions: true)
!892 = !{!893}
!893 = !DILocalVariable(name: "e", scope: !891, file: !26, line: 262, type: !43)
!894 = !DILocation(line: 262, column: 21, scope: !891, atomGroup: 1, atomRank: 2)
!895 = !DILocation(line: 0, scope: !891)
!896 = !DILocation(line: 263, column: 14, scope: !891, atomGroup: 3, atomRank: 2)
!897 = !DILocation(line: 263, column: 29, scope: !891, atomGroup: 3, atomRank: 1)
!898 = !DILocation(line: 263, column: 32, scope: !891)
!899 = !DILocation(line: 263, column: 40, scope: !891)
!900 = !DILocation(line: 263, column: 29, scope: !891, atomGroup: 4, atomRank: 2)
!901 = !DILocation(line: 263, column: 29, scope: !891)
!902 = !DILocation(line: 263, column: 5, scope: !891, atomGroup: 4, atomRank: 1)
!903 = distinct !DISubprogram(name: "Port_NetDigest", scope: !26, file: !26, line: 279, type: !904, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !906, keyInstructions: true)
!904 = !DISubroutineType(types: !905)
!905 = !{!17}
!906 = !{!907, !918, !919, !920, !921, !922}
!907 = !DILocalVariable(name: "d", scope: !903, file: !26, line: 280, type: !908)
!908 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !903, file: !26, line: 280, size: 448, elements: !909)
!909 = !{!910, !911, !912, !913, !914, !915, !916, !917}
!910 = !DIDerivedType(tag: DW_TAG_member, name: "arrived", scope: !908, file: !26, line: 280, baseType: !10, size: 32)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !908, file: !26, line: 280, baseType: !7, size: 32, offset: 32)
!912 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !908, file: !26, line: 280, baseType: !7, size: 32, offset: 64)
!913 = !DIDerivedType(tag: DW_TAG_member, name: "battle", scope: !908, file: !26, line: 280, baseType: !7, size: 32, offset: 96)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !908, file: !26, line: 280, baseType: !7, size: 32, offset: 128)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !908, file: !26, line: 280, baseType: !7, size: 32, offset: 160)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !908, file: !26, line: 280, baseType: !223, size: 64, offset: 192)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !908, file: !26, line: 280, baseType: !214, size: 192, offset: 256)
!918 = !DILocalVariable(name: "q", scope: !903, file: !26, line: 281, type: !232, align: 128)
!919 = !DILocalVariable(name: "h", scope: !903, file: !26, line: 282, type: !17)
!920 = !DILocalVariable(name: "b", scope: !903, file: !26, line: 283, type: !11)
!921 = !DILocalVariable(name: "i", scope: !903, file: !26, line: 284, type: !10)
!922 = !DILocalVariable(name: "k", scope: !903, file: !26, line: 285, type: !7)
!923 = distinct !DIAssignID()
!924 = !DILocation(line: 0, scope: !903)
!925 = distinct !DIAssignID()
!926 = !DILocation(line: 280, column: 5, scope: !903)
!927 = !DILocation(line: 281, column: 5, scope: !903)
!928 = !DILocation(line: 287, column: 5, scope: !903)
!929 = !DILocation(line: 288, column: 17, scope: !903, atomGroup: 3, atomRank: 2)
!930 = !DILocation(line: 288, column: 15, scope: !903, atomGroup: 3, atomRank: 1)
!931 = distinct !DIAssignID()
!932 = !DILocation(line: 289, column: 9, scope: !933)
!933 = distinct !DILexicalBlock(scope: !903, file: !26, line: 289, column: 9)
!934 = !DILocation(line: 289, column: 19, scope: !933, atomGroup: 4, atomRank: 2)
!935 = !DILocation(line: 289, column: 19, scope: !933, atomGroup: 4, atomRank: 1)
!936 = !DILocation(line: 290, column: 29, scope: !937)
!937 = distinct !DILexicalBlock(scope: !933, file: !26, line: 289, column: 35)
!938 = !DILocation(line: 290, column: 29, scope: !937, atomGroup: 5, atomRank: 2)
!939 = !DILocation(line: 290, column: 11, scope: !937)
!940 = !DILocation(line: 290, column: 16, scope: !937, atomGroup: 5, atomRank: 1)
!941 = distinct !DIAssignID()
!942 = !DILocation(line: 291, column: 31, scope: !937)
!943 = !DILocation(line: 291, column: 45, scope: !937, atomGroup: 6, atomRank: 2)
!944 = !DILocation(line: 291, column: 11, scope: !937)
!945 = !DILocation(line: 291, column: 17, scope: !937, atomGroup: 6, atomRank: 1)
!946 = distinct !DIAssignID()
!947 = !DILocation(line: 292, column: 5, scope: !937)
!948 = !DILocation(line: 293, column: 10, scope: !949)
!949 = distinct !DILexicalBlock(scope: !903, file: !26, line: 293, column: 9)
!950 = !DILocation(line: 293, column: 19, scope: !949, atomGroup: 7, atomRank: 2)
!951 = !DILocation(line: 293, column: 24, scope: !949, atomGroup: 7, atomRank: 1)
!952 = !DILocation(line: 293, column: 76, scope: !949)
!953 = !DILocation(line: 293, column: 82, scope: !949, atomGroup: 10, atomRank: 2)
!954 = !DILocation(line: 293, column: 64, scope: !949, atomGroup: 10, atomRank: 1)
!955 = !DILocation(line: 294, column: 11, scope: !956)
!956 = distinct !DILexicalBlock(scope: !949, file: !26, line: 293, column: 88)
!957 = !DILocation(line: 294, column: 18, scope: !956, atomGroup: 11, atomRank: 1)
!958 = distinct !DIAssignID()
!959 = !DILocation(line: 295, column: 26, scope: !956, atomGroup: 12, atomRank: 2)
!960 = !DILocation(line: 295, column: 11, scope: !956)
!961 = !DILocation(line: 295, column: 15, scope: !956, atomGroup: 12, atomRank: 1)
!962 = distinct !DIAssignID()
!963 = !DILocation(line: 296, column: 19, scope: !956)
!964 = !DILocation(line: 296, column: 19, scope: !956, atomGroup: 13, atomRank: 2)
!965 = !DILocation(line: 296, column: 11, scope: !956)
!966 = !DILocation(line: 296, column: 17, scope: !956, atomGroup: 13, atomRank: 1)
!967 = distinct !DIAssignID()
!968 = !DILocation(line: 298, column: 23, scope: !969, atomGroup: 17, atomRank: 2)
!969 = distinct !DILexicalBlock(scope: !970, file: !26, line: 297, column: 33)
!970 = distinct !DILexicalBlock(scope: !956, file: !26, line: 297, column: 9)
!971 = !DILocation(line: 298, column: 21, scope: !969, atomGroup: 17, atomRank: 1)
!972 = !DILocation(line: 299, column: 13, scope: !969)
!973 = !DILocation(line: 300, column: 13, scope: !969)
!974 = !DILocation(line: 298, column: 23, scope: !969, atomGroup: 149, atomRank: 2)
!975 = !DILocation(line: 298, column: 13, scope: !969)
!976 = !DILocation(line: 298, column: 21, scope: !969, atomGroup: 149, atomRank: 1)
!977 = !DILocation(line: 300, column: 20, scope: !969)
!978 = !DILocation(line: 303, column: 5, scope: !903, atomGroup: 148, atomRank: 1)
!979 = !DILocation(line: 303, column: 5, scope: !903)
!980 = !DILocation(line: 304, column: 18, scope: !981)
!981 = distinct !DILexicalBlock(scope: !982, file: !26, line: 303, column: 37)
!982 = distinct !DILexicalBlock(scope: !903, file: !26, line: 303, column: 5)
!983 = !DILocation(line: 304, column: 16, scope: !981)
!984 = !DILocation(line: 304, column: 24, scope: !981, atomGroup: 23, atomRank: 2)
!985 = !DILocation(line: 304, column: 24, scope: !981, atomGroup: 182, atomRank: 2)
!986 = !DILocation(line: 304, column: 24, scope: !981, atomGroup: 186, atomRank: 2)
!987 = !DILocation(line: 304, column: 24, scope: !981, atomGroup: 190, atomRank: 2)
!988 = !DILocation(line: 303, column: 33, scope: !982, atomGroup: 191, atomRank: 2)
!989 = !DILocation(line: 303, column: 19, scope: !982, atomGroup: 192, atomRank: 1)
!990 = !DILocation(line: 303, column: 5, scope: !903, atomGroup: 193, atomRank: 1)
!991 = distinct !{!991, !979, !992}
!992 = !DILocation(line: 305, column: 5, scope: !903)
!993 = !DILocation(line: 307, column: 1, scope: !903)
!994 = !DILocation(line: 306, column: 5, scope: !903, atomGroup: 27, atomRank: 1)
!995 = !DISubprogram(name: "memset", scope: !996, file: !996, line: 53, type: !997, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!997 = !DISubroutineType(types: !998)
!998 = !{!5, !5, !7, !813}
!999 = !DISubprogram(name: "BtlSeq_GetClock", scope: !26, file: !26, line: 248, type: !1000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1000 = !DISubroutineType(types: !1001)
!1001 = !{!6}
!1002 = !DISubprogram(name: "BtlCharApi_GetHp", scope: !26, file: !26, line: 249, type: !38, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1003 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !26, file: !26, line: 250, type: !1004, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{null, !7, !20}
!1006 = !DISubprogram(name: "memcpy", scope: !996, file: !996, line: 50, type: !1007, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1007 = !DISubroutineType(types: !1008)
!1008 = !{!5, !814, !1009, !813}
!1009 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1010)
!1010 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1011, size: 64)
!1011 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1012 = distinct !DIAssignID()
!1013 = !DILocation(line: 0, scope: !204)
!1014 = distinct !DIAssignID()
!1015 = distinct !DIAssignID()
!1016 = !DILocation(line: 0, scope: !219)
!1017 = distinct !DIAssignID()
!1018 = !DILocation(line: 0, scope: !230)
!1019 = distinct !DIAssignID()
!1020 = !DILocation(line: 0, scope: !238)
!1021 = distinct !DIAssignID()
!1022 = !DILocation(line: 0, scope: !241)
!1023 = distinct !DIAssignID()
!1024 = !DILocation(line: 0, scope: !255)
!1025 = distinct !DIAssignID()
!1026 = distinct !DIAssignID()
!1027 = distinct !DIAssignID()
!1028 = distinct !DIAssignID()
!1029 = distinct !DIAssignID()
!1030 = distinct !DIAssignID()
!1031 = !DILocation(line: 0, scope: !284)
!1032 = distinct !DIAssignID()
!1033 = !DILocation(line: 0, scope: !289)
!1034 = distinct !DIAssignID()
!1035 = distinct !DIAssignID()
!1036 = !DILocation(line: 311, column: 5, scope: !204)
!1037 = !DILocation(line: 312, column: 5, scope: !204)
!1038 = !DILocation(line: 322, column: 9, scope: !219)
!1039 = !DILocation(line: 323, column: 23, scope: !219)
!1040 = !DILocation(line: 323, column: 32, scope: !219, atomGroup: 2, atomRank: 2)
!1041 = !DILocation(line: 323, column: 37, scope: !219, atomGroup: 2, atomRank: 1)
!1042 = !DILocation(line: 323, column: 89, scope: !219)
!1043 = !DILocation(line: 323, column: 95, scope: !219)
!1044 = !DILocation(line: 325, column: 20, scope: !231, atomGroup: 5, atomRank: 1)
!1045 = !DILocation(line: 325, column: 23, scope: !231)
!1046 = !DILocation(line: 325, column: 42, scope: !231, atomGroup: 6, atomRank: 2)
!1047 = !DILocation(line: 325, column: 20, scope: !231, atomGroup: 6, atomRank: 1)
!1048 = !DILocation(line: 326, column: 13, scope: !230)
!1049 = !DILocation(line: 328, column: 13, scope: !230)
!1050 = !DILocation(line: 330, column: 27, scope: !1051, atomGroup: 10, atomRank: 2)
!1051 = distinct !DILexicalBlock(scope: !1052, file: !26, line: 329, column: 37)
!1052 = distinct !DILexicalBlock(scope: !230, file: !26, line: 329, column: 13)
!1053 = !DILocation(line: 330, column: 25, scope: !1051, atomGroup: 10, atomRank: 1)
!1054 = !DILocation(line: 331, column: 17, scope: !1051)
!1055 = !DILocation(line: 332, column: 17, scope: !1051)
!1056 = !DILocation(line: 330, column: 27, scope: !1051, atomGroup: 163, atomRank: 2)
!1057 = !DILocation(line: 330, column: 17, scope: !1051)
!1058 = !DILocation(line: 330, column: 25, scope: !1051, atomGroup: 163, atomRank: 1)
!1059 = !DILocation(line: 332, column: 24, scope: !1051)
!1060 = !DILocation(line: 334, column: 23, scope: !230)
!1061 = !DILocation(line: 334, column: 23, scope: !230, atomGroup: 13, atomRank: 2)
!1062 = !DILocation(line: 334, column: 15, scope: !230)
!1063 = !DILocation(line: 334, column: 21, scope: !230, atomGroup: 13, atomRank: 1)
!1064 = distinct !DIAssignID()
!1065 = !DILocation(line: 335, column: 21, scope: !230, atomGroup: 14, atomRank: 2)
!1066 = !DILocation(line: 335, column: 15, scope: !230)
!1067 = !DILocation(line: 335, column: 19, scope: !230, atomGroup: 14, atomRank: 1)
!1068 = distinct !DIAssignID()
!1069 = !DILocation(line: 336, column: 13, scope: !230)
!1070 = !DILocation(line: 337, column: 9, scope: !231)
!1071 = !DILocation(line: 337, column: 9, scope: !230)
!1072 = !DILocation(line: 338, column: 13, scope: !1073)
!1073 = distinct !DILexicalBlock(scope: !231, file: !26, line: 337, column: 16)
!1074 = !DILocation(line: 340, column: 5, scope: !204)
!1075 = !DILocation(line: 341, column: 9, scope: !1076)
!1076 = distinct !DILexicalBlock(scope: !204, file: !26, line: 341, column: 9)
!1077 = !DILocation(line: 341, column: 21, scope: !1076, atomGroup: 15, atomRank: 1)
!1078 = !DILocation(line: 341, column: 87, scope: !1076)
!1079 = !DILocation(line: 341, column: 93, scope: !1076)
!1080 = !DILocation(line: 341, column: 93, scope: !1076, atomGroup: 18, atomRank: 2)
!1081 = !DILocation(line: 341, column: 71, scope: !1076, atomGroup: 18, atomRank: 1)
!1082 = !DILocation(line: 342, column: 23, scope: !1083, atomGroup: 19, atomRank: 1)
!1083 = distinct !DILexicalBlock(scope: !1076, file: !26, line: 341, column: 102)
!1084 = !DILocation(line: 343, column: 5, scope: !1083)
!1085 = !DILocation(line: 344, column: 9, scope: !1086)
!1086 = distinct !DILexicalBlock(scope: !204, file: !26, line: 344, column: 9)
!1087 = !DILocation(line: 344, column: 9, scope: !1086, atomGroup: 20, atomRank: 2)
!1088 = !DILocation(line: 344, column: 24, scope: !1086, atomGroup: 20, atomRank: 1)
!1089 = !DILocation(line: 344, column: 83, scope: !1086)
!1090 = !DILocation(line: 344, column: 89, scope: !1086)
!1091 = !DILocation(line: 344, column: 89, scope: !1086, atomGroup: 23, atomRank: 2)
!1092 = !DILocation(line: 344, column: 67, scope: !1086, atomGroup: 23, atomRank: 1)
!1093 = !DILocation(line: 345, column: 9, scope: !1094)
!1094 = distinct !DILexicalBlock(scope: !1086, file: !26, line: 344, column: 98)
!1095 = !DILocation(line: 346, column: 5, scope: !1094)
!1096 = !DILocation(line: 347, column: 9, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !204, file: !26, line: 347, column: 9)
!1098 = !DILocation(line: 347, column: 9, scope: !1097, atomGroup: 24, atomRank: 2)
!1099 = !DILocation(line: 347, column: 9, scope: !1097, atomGroup: 24, atomRank: 1)
!1100 = !DILocation(line: 348, column: 24, scope: !1101, atomGroup: 25, atomRank: 1)
!1101 = distinct !DILexicalBlock(scope: !1097, file: !26, line: 347, column: 25)
!1102 = !DILocation(line: 349, column: 53, scope: !1103)
!1103 = distinct !DILexicalBlock(scope: !1104, file: !26, line: 349, column: 53)
!1104 = distinct !DILexicalBlock(scope: !1101, file: !26, line: 349, column: 9)
!1105 = !DILocation(line: 349, column: 53, scope: !1103, atomGroup: 26, atomRank: 2)
!1106 = !DILocation(line: 349, column: 53, scope: !1103, atomGroup: 26, atomRank: 1)
!1107 = !DILocation(line: 350, column: 29, scope: !1108, atomGroup: 27, atomRank: 1)
!1108 = distinct !DILexicalBlock(scope: !1103, file: !26, line: 349, column: 78)
!1109 = !DILocation(line: 351, column: 13, scope: !1108)
!1110 = !DILocation(line: 352, column: 21, scope: !1108)
!1111 = !DILocation(line: 352, column: 13, scope: !1108)
!1112 = !DILocation(line: 353, column: 9, scope: !1108)
!1113 = !DILocation(line: 356, column: 9, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !204, file: !26, line: 356, column: 9)
!1115 = !DILocation(line: 356, column: 15, scope: !1114, atomGroup: 28, atomRank: 2)
!1116 = !DILocation(line: 356, column: 15, scope: !1114, atomGroup: 28, atomRank: 1)
!1117 = !DILocation(line: 357, column: 17, scope: !1118)
!1118 = distinct !DILexicalBlock(scope: !1114, file: !26, line: 356, column: 20)
!1119 = !DILocation(line: 357, column: 37, scope: !1118, atomGroup: 30, atomRank: 2)
!1120 = !DILocation(line: 357, column: 17, scope: !1118, atomGroup: 30, atomRank: 1)
!1121 = !DILocation(line: 357, column: 59, scope: !1118)
!1122 = !DILocation(line: 357, column: 54, scope: !1118)
!1123 = !DILocation(line: 357, column: 17, scope: !1118, atomGroup: 29, atomRank: 2)
!1124 = !DILocation(line: 357, column: 15, scope: !1118, atomGroup: 29, atomRank: 1)
!1125 = !DILocation(line: 358, column: 5, scope: !1118)
!1126 = !DILocation(line: 361, column: 10, scope: !236)
!1127 = !DILocation(line: 361, column: 19, scope: !236, atomGroup: 31, atomRank: 2)
!1128 = !DILocation(line: 361, column: 24, scope: !236, atomGroup: 31, atomRank: 1)
!1129 = !DILocation(line: 361, column: 76, scope: !236)
!1130 = !DILocation(line: 361, column: 82, scope: !236, atomGroup: 34, atomRank: 2)
!1131 = !DILocation(line: 361, column: 87, scope: !236, atomGroup: 34, atomRank: 1)
!1132 = !DILocation(line: 361, column: 90, scope: !236)
!1133 = !DILocation(line: 361, column: 107, scope: !236, atomGroup: 35, atomRank: 2)
!1134 = !DILocation(line: 361, column: 87, scope: !236, atomGroup: 35, atomRank: 1)
!1135 = !DILocation(line: 363, column: 34, scope: !235)
!1136 = !DILocation(line: 363, column: 34, scope: !235, atomGroup: 36, atomRank: 2)
!1137 = !DILocation(line: 0, scope: !235)
!1138 = !DILocation(line: 365, column: 20, scope: !239)
!1139 = !DILocation(line: 365, column: 17, scope: !239, atomGroup: 37, atomRank: 2)
!1140 = !DILocation(line: 365, column: 17, scope: !239, atomGroup: 37, atomRank: 1)
!1141 = !DILocation(line: 366, column: 13, scope: !238)
!1142 = !DILocation(line: 366, column: 29, scope: !238, atomGroup: 38, atomRank: 2)
!1143 = !DILocation(line: 366, column: 25, scope: !238, atomGroup: 38, atomRank: 1)
!1144 = distinct !DIAssignID()
!1145 = !DILocation(line: 368, column: 18, scope: !238, atomGroup: 39, atomRank: 1)
!1146 = !DILocation(line: 369, column: 20, scope: !238)
!1147 = !DILocation(line: 369, column: 23, scope: !238, atomGroup: 155, atomRank: 1)
!1148 = !DILocation(line: 369, column: 13, scope: !238, atomGroup: 156, atomRank: 1)
!1149 = !DILocation(line: 370, column: 31, scope: !242)
!1150 = !DILocation(line: 370, column: 58, scope: !242, atomGroup: 42, atomRank: 2)
!1151 = !DILocation(line: 370, column: 58, scope: !242, atomGroup: 42, atomRank: 1)
!1152 = !DILocation(line: 371, column: 21, scope: !241)
!1153 = !DILocation(line: 374, column: 21, scope: !241)
!1154 = !DILocation(line: 375, column: 26, scope: !241, atomGroup: 43, atomRank: 2)
!1155 = !DILocation(line: 376, column: 28, scope: !1156, atomGroup: 44, atomRank: 2)
!1156 = distinct !DILexicalBlock(scope: !241, file: !26, line: 376, column: 25)
!1157 = !DILocation(line: 376, column: 28, scope: !1156, atomGroup: 44, atomRank: 1)
!1158 = !DILocation(line: 377, column: 25, scope: !1159)
!1159 = distinct !DILexicalBlock(scope: !1156, file: !26, line: 376, column: 44)
!1160 = !DILocation(line: 378, column: 25, scope: !1159)
!1161 = !DILocation(line: 379, column: 21, scope: !1159)
!1162 = !DILocation(line: 395, column: 94, scope: !241)
!1163 = !DILocation(line: 395, column: 103, scope: !241)
!1164 = !DILocation(line: 396, column: 28, scope: !241)
!1165 = !DILocation(line: 396, column: 49, scope: !241)
!1166 = !DILocation(line: 395, column: 21, scope: !241)
!1167 = !DILocation(line: 397, column: 29, scope: !241)
!1168 = !DILocation(line: 397, column: 21, scope: !241)
!1169 = !DILocation(line: 398, column: 17, scope: !242)
!1170 = !DILocation(line: 398, column: 17, scope: !241)
!1171 = !DILocation(line: 399, column: 22, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !243, file: !26, line: 399, column: 21)
!1173 = !DILocation(line: 399, column: 21, scope: !1172)
!1174 = !DILocation(line: 399, column: 24, scope: !1172, atomGroup: 45, atomRank: 2)
!1175 = !DILocation(line: 399, column: 24, scope: !1172, atomGroup: 45, atomRank: 1)
!1176 = !DILocation(line: 400, column: 22, scope: !1177, atomGroup: 46, atomRank: 2)
!1177 = distinct !DILexicalBlock(scope: !1172, file: !26, line: 399, column: 32)
!1178 = !DILocation(line: 400, column: 22, scope: !1177, atomGroup: 46, atomRank: 1)
!1179 = distinct !DIAssignID()
!1180 = !DILocation(line: 401, column: 17, scope: !1177)
!1181 = !DILocation(line: 369, column: 21, scope: !238)
!1182 = !DILocation(line: 369, column: 23, scope: !238, atomGroup: 40, atomRank: 1)
!1183 = !DILocation(line: 369, column: 13, scope: !238, atomGroup: 41, atomRank: 1)
!1184 = distinct !{!1184, !1185, !1186}
!1185 = !DILocation(line: 369, column: 13, scope: !238)
!1186 = !DILocation(line: 402, column: 13, scope: !238)
!1187 = !DILocation(line: 403, column: 9, scope: !239)
!1188 = !DILocation(line: 403, column: 9, scope: !238)
!1189 = !DILocation(line: 407, column: 10, scope: !253)
!1190 = !DILocation(line: 407, column: 19, scope: !253, atomGroup: 47, atomRank: 2)
!1191 = !DILocation(line: 407, column: 24, scope: !253, atomGroup: 47, atomRank: 1)
!1192 = !DILocation(line: 407, column: 76, scope: !253)
!1193 = !DILocation(line: 407, column: 82, scope: !253, atomGroup: 50, atomRank: 2)
!1194 = !DILocation(line: 407, column: 87, scope: !253, atomGroup: 50, atomRank: 1)
!1195 = !DILocation(line: 407, column: 90, scope: !253)
!1196 = !DILocation(line: 407, column: 109, scope: !253, atomGroup: 51, atomRank: 2)
!1197 = !DILocation(line: 407, column: 87, scope: !253, atomGroup: 51, atomRank: 1)
!1198 = !DILocation(line: 410, column: 13, scope: !251)
!1199 = !DILocation(line: 410, column: 19, scope: !251, atomGroup: 52, atomRank: 2)
!1200 = !DILocation(line: 410, column: 19, scope: !251, atomGroup: 52, atomRank: 1)
!1201 = !DILocation(line: 411, column: 19, scope: !1202, atomGroup: 53, atomRank: 1)
!1202 = distinct !DILexicalBlock(scope: !251, file: !26, line: 410, column: 25)
!1203 = !DILocation(line: 412, column: 9, scope: !1202)
!1204 = !DILocation(line: 412, column: 28, scope: !250)
!1205 = !DILocation(line: 412, column: 36, scope: !250, atomGroup: 54, atomRank: 2)
!1206 = !DILocation(line: 412, column: 36, scope: !250, atomGroup: 54, atomRank: 1)
!1207 = !DILocation(line: 413, column: 30, scope: !249)
!1208 = !DILocation(line: 413, column: 24, scope: !249, atomGroup: 55, atomRank: 2)
!1209 = !DILocation(line: 0, scope: !249)
!1210 = !DILocation(line: 415, column: 20, scope: !1211, atomGroup: 56, atomRank: 2)
!1211 = distinct !DILexicalBlock(scope: !249, file: !26, line: 415, column: 17)
!1212 = !DILocation(line: 415, column: 20, scope: !1211, atomGroup: 56, atomRank: 1)
!1213 = !DILocation(line: 416, column: 17, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !1211, file: !26, line: 415, column: 36)
!1215 = !DILocation(line: 417, column: 17, scope: !1214)
!1216 = !DILocation(line: 418, column: 13, scope: !1214)
!1217 = !DILocation(line: 419, column: 21, scope: !249, atomGroup: 57, atomRank: 2)
!1218 = !DILocation(line: 420, column: 112, scope: !249)
!1219 = !DILocation(line: 420, column: 104, scope: !249)
!1220 = !DILocation(line: 421, column: 20, scope: !249)
!1221 = !DILocation(line: 421, column: 30, scope: !249)
!1222 = !DILocation(line: 421, column: 40, scope: !249)
!1223 = !DILocation(line: 421, column: 50, scope: !249)
!1224 = !DILocation(line: 421, column: 60, scope: !249)
!1225 = !DILocation(line: 421, column: 81, scope: !249)
!1226 = !DILocation(line: 420, column: 13, scope: !249)
!1227 = !DILocation(line: 422, column: 13, scope: !249)
!1228 = !DILocation(line: 425, column: 10, scope: !1229)
!1229 = distinct !DILexicalBlock(scope: !204, file: !26, line: 425, column: 9)
!1230 = !DILocation(line: 425, column: 19, scope: !1229, atomGroup: 58, atomRank: 2)
!1231 = !DILocation(line: 425, column: 24, scope: !1229, atomGroup: 58, atomRank: 1)
!1232 = !DILocation(line: 425, column: 67, scope: !1229)
!1233 = !DILocation(line: 425, column: 91, scope: !1229, atomGroup: 61, atomRank: 2)
!1234 = !DILocation(line: 425, column: 64, scope: !1229, atomGroup: 61, atomRank: 1)
!1235 = !DILocation(line: 427, column: 13, scope: !1236)
!1236 = distinct !DILexicalBlock(scope: !1237, file: !26, line: 427, column: 13)
!1237 = distinct !DILexicalBlock(scope: !1229, file: !26, line: 425, column: 107)
!1238 = !DILocation(line: 427, column: 22, scope: !1236)
!1239 = !DILocation(line: 427, column: 31, scope: !1236)
!1240 = !DILocation(line: 427, column: 28, scope: !1236, atomGroup: 62, atomRank: 2)
!1241 = !DILocation(line: 427, column: 28, scope: !1236, atomGroup: 62, atomRank: 1)
!1242 = !DILocation(line: 428, column: 13, scope: !1243)
!1243 = distinct !DILexicalBlock(scope: !1236, file: !26, line: 427, column: 37)
!1244 = !DILocation(line: 429, column: 21, scope: !1243)
!1245 = !DILocation(line: 429, column: 13, scope: !1243)
!1246 = !DILocation(line: 430, column: 20, scope: !1243)
!1247 = !DILocation(line: 430, column: 29, scope: !1243, atomGroup: 63, atomRank: 2)
!1248 = !DILocation(line: 430, column: 18, scope: !1243, atomGroup: 63, atomRank: 1)
!1249 = !DILocation(line: 431, column: 9, scope: !1243)
!1250 = !DILocation(line: 433, column: 9, scope: !1251)
!1251 = distinct !DILexicalBlock(scope: !204, file: !26, line: 433, column: 9)
!1252 = !DILocation(line: 433, column: 15, scope: !1251, atomGroup: 64, atomRank: 2)
!1253 = !DILocation(line: 433, column: 20, scope: !1251, atomGroup: 64, atomRank: 1)
!1254 = !DILocation(line: 433, column: 31, scope: !1251)
!1255 = !DILocation(line: 433, column: 49, scope: !1251, atomGroup: 65, atomRank: 2)
!1256 = !DILocation(line: 433, column: 54, scope: !1251, atomGroup: 65, atomRank: 1)
!1257 = !DILocation(line: 433, column: 109, scope: !1251)
!1258 = !DILocation(line: 433, column: 115, scope: !1251, atomGroup: 68, atomRank: 2)
!1259 = !DILocation(line: 433, column: 97, scope: !1251, atomGroup: 68, atomRank: 1)
!1260 = !DILocation(line: 436, column: 13, scope: !204, atomGroup: 70, atomRank: 2)
!1261 = !DILocation(line: 438, column: 9, scope: !1262)
!1262 = distinct !DILexicalBlock(scope: !1263, file: !26, line: 437, column: 29)
!1263 = distinct !DILexicalBlock(scope: !204, file: !26, line: 437, column: 5)
!1264 = !DILocation(line: 439, column: 9, scope: !1262)
!1265 = !DILocation(line: 438, column: 30, scope: !1262)
!1266 = !DILocation(line: 439, column: 16, scope: !1262)
!1267 = !DILocation(line: 443, column: 9, scope: !256)
!1268 = !DILocation(line: 443, column: 32, scope: !256, atomGroup: 76, atomRank: 2)
!1269 = !DILocation(line: 443, column: 47, scope: !256, atomGroup: 76, atomRank: 1)
!1270 = !DILocation(line: 443, column: 76, scope: !256)
!1271 = !DILocation(line: 443, column: 71, scope: !256)
!1272 = !DILocation(line: 443, column: 58, scope: !256, atomGroup: 77, atomRank: 2)
!1273 = !DILocation(line: 443, column: 47, scope: !256, atomGroup: 77, atomRank: 1)
!1274 = !DILocation(line: 449, column: 21, scope: !255, atomGroup: 78, atomRank: 2)
!1275 = !DILocation(line: 450, column: 36, scope: !255, atomGroup: 79, atomRank: 2)
!1276 = !DILocation(line: 450, column: 67, scope: !255, atomGroup: 80, atomRank: 2)
!1277 = !DILocation(line: 451, column: 9, scope: !255)
!1278 = !DILocation(line: 452, column: 9, scope: !255)
!1279 = !DILocation(line: 452, column: 52, scope: !255, atomGroup: 81, atomRank: 1)
!1280 = distinct !DIAssignID()
!1281 = !DILocation(line: 453, column: 17, scope: !255)
!1282 = !DILocation(line: 453, column: 30, scope: !255)
!1283 = !DILocation(line: 453, column: 30, scope: !255, atomGroup: 82, atomRank: 2)
!1284 = !DILocation(line: 453, column: 9, scope: !255)
!1285 = !DILocation(line: 453, column: 46, scope: !255, atomGroup: 84, atomRank: 1)
!1286 = distinct !DIAssignID()
!1287 = !DILocation(line: 454, column: 24, scope: !255)
!1288 = !DILocation(line: 454, column: 33, scope: !255)
!1289 = !DILocation(line: 454, column: 31, scope: !255, atomGroup: 85, atomRank: 3)
!1290 = !DILocation(line: 454, column: 24, scope: !255, atomGroup: 85, atomRank: 2)
!1291 = !DILocation(line: 454, column: 41, scope: !255)
!1292 = !DILocation(line: 454, column: 50, scope: !255)
!1293 = !DILocation(line: 454, column: 48, scope: !255, atomGroup: 85, atomRank: 3)
!1294 = !DILocation(line: 454, column: 41, scope: !255, atomGroup: 85, atomRank: 2)
!1295 = !DILocation(line: 454, column: 58, scope: !255)
!1296 = !DILocation(line: 454, column: 67, scope: !255)
!1297 = !DILocation(line: 454, column: 65, scope: !255, atomGroup: 85, atomRank: 3)
!1298 = !DILocation(line: 454, column: 58, scope: !255, atomGroup: 85, atomRank: 2)
!1299 = !DILocation(line: 457, column: 16, scope: !255)
!1300 = !DILocation(line: 457, column: 32, scope: !255)
!1301 = !DILocation(line: 457, column: 48, scope: !255)
!1302 = !DILocation(line: 457, column: 64, scope: !255)
!1303 = !DILocation(line: 457, column: 80, scope: !255)
!1304 = !DILocation(line: 457, column: 96, scope: !255)
!1305 = !DILocation(line: 458, column: 29, scope: !255)
!1306 = !DILocation(line: 456, column: 9, scope: !255)
!1307 = !DILocation(line: 459, column: 23, scope: !273, atomGroup: 161, atomRank: 1)
!1308 = !DILocation(line: 459, column: 9, scope: !255, atomGroup: 162, atomRank: 1)
!1309 = !DILocation(line: 462, column: 34, scope: !272)
!1310 = !DILocation(line: 462, column: 47, scope: !272)
!1311 = !DILocation(line: 462, column: 13, scope: !272)
!1312 = !DILocation(line: 0, scope: !272)
!1313 = !DILocation(line: 463, column: 47, scope: !1314)
!1314 = distinct !DILexicalBlock(scope: !1315, file: !26, line: 463, column: 37)
!1315 = distinct !DILexicalBlock(scope: !272, file: !26, line: 463, column: 13)
!1316 = !DILocation(line: 463, column: 55, scope: !1314)
!1317 = !DILocation(line: 463, column: 53, scope: !1314, atomGroup: 92, atomRank: 3)
!1318 = !DILocation(line: 463, column: 47, scope: !1314, atomGroup: 92, atomRank: 2)
!1319 = !DILocation(line: 463, column: 70, scope: !1314)
!1320 = !DILocation(line: 463, column: 76, scope: !1314, atomGroup: 93, atomRank: 3)
!1321 = !DILocation(line: 463, column: 70, scope: !1314, atomGroup: 93, atomRank: 2)
!1322 = !DILocation(line: 463, column: 53, scope: !1314, atomGroup: 170, atomRank: 3)
!1323 = !DILocation(line: 463, column: 47, scope: !1314, atomGroup: 170, atomRank: 2)
!1324 = !DILocation(line: 463, column: 76, scope: !1314, atomGroup: 171, atomRank: 3)
!1325 = !DILocation(line: 463, column: 70, scope: !1314, atomGroup: 171, atomRank: 2)
!1326 = !DILocation(line: 463, column: 53, scope: !1314, atomGroup: 176, atomRank: 3)
!1327 = !DILocation(line: 463, column: 47, scope: !1314, atomGroup: 176, atomRank: 2)
!1328 = !DILocation(line: 463, column: 76, scope: !1314, atomGroup: 177, atomRank: 3)
!1329 = !DILocation(line: 463, column: 70, scope: !1314, atomGroup: 177, atomRank: 2)
!1330 = !DILocation(line: 464, column: 26, scope: !272)
!1331 = !DILocation(line: 464, column: 41, scope: !272)
!1332 = !DILocation(line: 464, column: 34, scope: !272, atomGroup: 97, atomRank: 2)
!1333 = !DILocation(line: 464, column: 63, scope: !272)
!1334 = !DILocation(line: 464, column: 78, scope: !272)
!1335 = !DILocation(line: 464, column: 71, scope: !272, atomGroup: 98, atomRank: 2)
!1336 = !DILocation(line: 464, column: 100, scope: !272)
!1337 = !DILocation(line: 464, column: 115, scope: !272)
!1338 = !DILocation(line: 464, column: 108, scope: !272, atomGroup: 99, atomRank: 2)
!1339 = !DILocation(line: 465, column: 25, scope: !272)
!1340 = !DILocation(line: 465, column: 41, scope: !272)
!1341 = !DILocation(line: 465, column: 33, scope: !272)
!1342 = !DILocation(line: 465, column: 57, scope: !272)
!1343 = !DILocation(line: 465, column: 49, scope: !272, atomGroup: 100, atomRank: 2)
!1344 = !DILocation(line: 466, column: 47, scope: !1345, atomGroup: 101, atomRank: 1)
!1345 = distinct !DILexicalBlock(scope: !272, file: !26, line: 466, column: 17)
!1346 = !DILocation(line: 463, column: 93, scope: !1314)
!1347 = !DILocation(line: 463, column: 100, scope: !1314, atomGroup: 178, atomRank: 3)
!1348 = !DILocation(line: 463, column: 93, scope: !1314, atomGroup: 178, atomRank: 2)
!1349 = !DILocation(line: 463, column: 100, scope: !1314, atomGroup: 172, atomRank: 3)
!1350 = !DILocation(line: 463, column: 93, scope: !1314, atomGroup: 172, atomRank: 2)
!1351 = !DILocation(line: 463, column: 100, scope: !1314, atomGroup: 94, atomRank: 3)
!1352 = !DILocation(line: 463, column: 93, scope: !1314, atomGroup: 94, atomRank: 2)
!1353 = !DILocation(line: 467, column: 24, scope: !272)
!1354 = !DILocation(line: 467, column: 40, scope: !272)
!1355 = !DILocation(line: 467, column: 32, scope: !272)
!1356 = !DILocation(line: 467, column: 56, scope: !272)
!1357 = !DILocation(line: 467, column: 48, scope: !272)
!1358 = !DILocation(line: 467, column: 65, scope: !272, atomGroup: 104, atomRank: 2)
!1359 = !DILocation(line: 468, column: 27, scope: !272)
!1360 = !DILocation(line: 468, column: 43, scope: !272)
!1361 = !DILocation(line: 468, column: 35, scope: !272, atomGroup: 105, atomRank: 2)
!1362 = !DILocation(line: 468, column: 66, scope: !272)
!1363 = !DILocation(line: 468, column: 82, scope: !272)
!1364 = !DILocation(line: 468, column: 74, scope: !272, atomGroup: 106, atomRank: 2)
!1365 = !DILocation(line: 468, column: 105, scope: !272)
!1366 = !DILocation(line: 468, column: 121, scope: !272)
!1367 = !DILocation(line: 468, column: 113, scope: !272, atomGroup: 107, atomRank: 2)
!1368 = !DILocation(line: 469, column: 23, scope: !272)
!1369 = !DILocation(line: 469, column: 38, scope: !272)
!1370 = !DILocation(line: 469, column: 31, scope: !272)
!1371 = !DILocation(line: 469, column: 53, scope: !272)
!1372 = !DILocation(line: 469, column: 46, scope: !272)
!1373 = !DILocation(line: 469, column: 62, scope: !272, atomGroup: 108, atomRank: 2)
!1374 = !DILocation(line: 470, column: 24, scope: !272)
!1375 = !DILocation(line: 470, column: 40, scope: !272)
!1376 = !DILocation(line: 470, column: 32, scope: !272)
!1377 = !DILocation(line: 470, column: 56, scope: !272)
!1378 = !DILocation(line: 470, column: 48, scope: !272)
!1379 = !DILocation(line: 470, column: 65, scope: !272, atomGroup: 109, atomRank: 2)
!1380 = !DILocation(line: 471, column: 19, scope: !285, atomGroup: 110, atomRank: 2)
!1381 = !DILocation(line: 471, column: 24, scope: !285, atomGroup: 110, atomRank: 1)
!1382 = !DILocation(line: 471, column: 39, scope: !285)
!1383 = !DILocation(line: 471, column: 43, scope: !285, atomGroup: 112, atomRank: 2)
!1384 = !DILocation(line: 471, column: 48, scope: !285, atomGroup: 112, atomRank: 1)
!1385 = !DILocation(line: 472, column: 17, scope: !284)
!1386 = !DILocation(line: 473, column: 48, scope: !284)
!1387 = !DILocation(line: 473, column: 32, scope: !284)
!1388 = !DILocation(line: 473, column: 17, scope: !284)
!1389 = !DILocation(line: 474, column: 25, scope: !1390, atomGroup: 115, atomRank: 2)
!1390 = distinct !DILexicalBlock(scope: !284, file: !26, line: 474, column: 21)
!1391 = !DILocation(line: 474, column: 28, scope: !1390, atomGroup: 116, atomRank: 2)
!1392 = !DILocation(line: 474, column: 28, scope: !1390, atomGroup: 116, atomRank: 1)
!1393 = !DILocation(line: 475, column: 125, scope: !1394)
!1394 = distinct !DILexicalBlock(scope: !1390, file: !26, line: 474, column: 33)
!1395 = !DILocation(line: 475, column: 21, scope: !1394)
!1396 = !DILocation(line: 476, column: 17, scope: !1394)
!1397 = !DILocation(line: 477, column: 13, scope: !285)
!1398 = !DILocation(line: 477, column: 13, scope: !284)
!1399 = !DILocation(line: 459, column: 29, scope: !273, atomGroup: 117, atomRank: 2)
!1400 = !DILocation(line: 459, column: 23, scope: !273, atomGroup: 87, atomRank: 1)
!1401 = !DILocation(line: 459, column: 9, scope: !255, atomGroup: 88, atomRank: 1)
!1402 = distinct !{!1402, !1403, !1404}
!1403 = !DILocation(line: 459, column: 9, scope: !255)
!1404 = !DILocation(line: 478, column: 9, scope: !255)
!1405 = !DILocation(line: 453, column: 36, scope: !255, atomGroup: 83, atomRank: 1)
!1406 = !DILocation(line: 479, column: 13, scope: !255, atomGroup: 119, atomRank: 2)
!1407 = !DILocation(line: 481, column: 24, scope: !255)
!1408 = !DILocation(line: 481, column: 16, scope: !255)
!1409 = !DILocation(line: 481, column: 30, scope: !255)
!1410 = !DILocation(line: 480, column: 9, scope: !255)
!1411 = !DILocation(line: 482, column: 13, scope: !255, atomGroup: 120, atomRank: 2)
!1412 = !DILocation(line: 483, column: 124, scope: !255)
!1413 = !DILocation(line: 483, column: 116, scope: !255)
!1414 = !DILocation(line: 483, column: 130, scope: !255)
!1415 = !DILocation(line: 483, column: 9, scope: !255)
!1416 = !DILocation(line: 484, column: 17, scope: !255)
!1417 = !DILocation(line: 484, column: 9, scope: !255)
!1418 = !DILocation(line: 485, column: 5, scope: !256)
!1419 = !DILocation(line: 485, column: 5, scope: !255)
!1420 = !DILocation(line: 489, column: 22, scope: !287, atomGroup: 121, atomRank: 2)
!1421 = !DILocation(line: 0, scope: !287)
!1422 = !DILocation(line: 490, column: 17, scope: !290, atomGroup: 122, atomRank: 2)
!1423 = !DILocation(line: 490, column: 32, scope: !290, atomGroup: 122, atomRank: 1)
!1424 = !DILocation(line: 490, column: 35, scope: !290)
!1425 = !DILocation(line: 490, column: 59, scope: !290, atomGroup: 123, atomRank: 2)
!1426 = !DILocation(line: 490, column: 32, scope: !290, atomGroup: 123, atomRank: 1)
!1427 = !DILocation(line: 491, column: 48, scope: !289, atomGroup: 124, atomRank: 2)
!1428 = !DILocation(line: 491, column: 13, scope: !289)
!1429 = !DILocation(line: 491, column: 62, scope: !289, atomGroup: 125, atomRank: 2)
!1430 = !DILocation(line: 491, column: 58, scope: !289, atomGroup: 125, atomRank: 1)
!1431 = distinct !DIAssignID()
!1432 = !DILocation(line: 492, column: 13, scope: !289)
!1433 = !DILocation(line: 493, column: 13, scope: !289)
!1434 = !DILocation(line: 494, column: 13, scope: !289)
!1435 = !DILocation(line: 495, column: 78, scope: !289)
!1436 = !DILocation(line: 495, column: 88, scope: !289)
!1437 = !DILocation(line: 495, column: 95, scope: !289)
!1438 = !DILocation(line: 495, column: 102, scope: !289)
!1439 = !DILocation(line: 495, column: 109, scope: !289)
!1440 = !DILocation(line: 495, column: 13, scope: !289)
!1441 = !DILocation(line: 496, column: 9, scope: !290)
!1442 = !DILocation(line: 496, column: 9, scope: !289)
!1443 = !DILocation(line: 499, column: 12, scope: !204)
!1444 = !DILocation(line: 499, column: 21, scope: !204)
!1445 = !DILocation(line: 499, column: 28, scope: !204)
!1446 = !DILocation(line: 499, column: 38, scope: !204)
!1447 = !DILocation(line: 499, column: 48, scope: !204)
!1448 = !DILocation(line: 499, column: 58, scope: !204)
!1449 = !DILocation(line: 499, column: 68, scope: !204)
!1450 = !DILocation(line: 499, column: 89, scope: !204)
!1451 = !DILocation(line: 500, column: 12, scope: !204)
!1452 = !DILocation(line: 500, column: 21, scope: !204)
!1453 = !DILocation(line: 500, column: 30, scope: !204)
!1454 = !DILocation(line: 500, column: 39, scope: !204)
!1455 = !DILocation(line: 500, column: 48, scope: !204)
!1456 = !DILocation(line: 500, column: 57, scope: !204)
!1457 = !DILocation(line: 498, column: 5, scope: !204)
!1458 = !DILocation(line: 501, column: 13, scope: !204)
!1459 = !DILocation(line: 501, column: 5, scope: !204)
!1460 = !DILocation(line: 502, column: 1, scope: !204)
!1461 = !DILocation(line: 502, column: 1, scope: !204, atomGroup: 126, atomRank: 1)
!1462 = !DISubprogram(name: "Port_StateLog", scope: !26, file: !26, line: 320, type: !1463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1463 = !DISubroutineType(types: !1464)
!1464 = !{null, !10, !1010, !10}
!1465 = !DISubprogram(name: "Port_NetWarp", scope: !26, file: !26, line: 57, type: !753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1466 = !DISubprogram(name: "Port_NetArrived", scope: !26, file: !26, line: 58, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1467 = !DISubprogram(name: "Port_UnlockContentAll", scope: !26, file: !26, line: 349, type: !753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1468 = !DISubprogram(name: "strtoul", scope: !743, file: !743, line: 515, type: !1469, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1469 = !DISubroutineType(types: !1470)
!1470 = !{!1471, !809, !1472, !7}
!1471 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!1472 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !14)
!1473 = distinct !DISubprogram(name: "snprintf", scope: !68, file: !68, line: 437, type: !1474, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1476, keyInstructions: true)
!1474 = !DISubroutineType(cc: DW_CC_nocall, types: !1475)
!1475 = !{!7, !8, !813, !43, null}
!1476 = !{!1477, !1478, !1479, !1480, !1481}
!1477 = !DILocalVariable(name: "__stream", arg: 1, scope: !1473, file: !68, line: 437, type: !8)
!1478 = !DILocalVariable(name: "__n", arg: 2, scope: !1473, file: !68, line: 437, type: !813)
!1479 = !DILocalVariable(name: "__format", arg: 3, scope: !1473, file: !68, line: 437, type: !43)
!1480 = !DILocalVariable(name: "__retval", scope: !1473, file: !68, line: 439, type: !7)
!1481 = !DILocalVariable(name: "__local_argv", scope: !1473, file: !68, line: 440, type: !775)
!1482 = distinct !DIAssignID()
!1483 = !DILocation(line: 0, scope: !1473)
!1484 = !DILocation(line: 440, column: 3, scope: !1473)
!1485 = !DILocation(line: 440, column: 35, scope: !1473)
!1486 = !DILocation(line: 441, column: 58, scope: !1473)
!1487 = !DILocation(line: 441, column: 14, scope: !1473, atomGroup: 1, atomRank: 2)
!1488 = !DILocation(line: 442, column: 3, scope: !1473)
!1489 = !DILocation(line: 444, column: 1, scope: !1473)
!1490 = !DILocation(line: 443, column: 3, scope: !1473, atomGroup: 3, atomRank: 1)
!1491 = !DISubprogram(name: "fwrite", scope: !68, file: !68, line: 705, type: !1492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1492 = !DISubroutineType(types: !1493)
!1493 = !{!813, !1009, !813, !813, !815}
!1494 = !DISubprogram(name: "BtlChar_FindByObjId", scope: !26, file: !26, line: 444, type: !1495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1495 = !DISubroutineType(types: !1496)
!1496 = !{!5, !7}
!1497 = !DISubprogram(name: "ColMesh_GetPolyVerts", scope: !26, file: !26, line: 447, type: !1498, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1498 = !DISubroutineType(types: !1499)
!1499 = !{null, !5, !5, !20, !20, !20}
!1500 = !DISubprogram(name: "ColMesh_GetPoly", scope: !26, file: !26, line: 446, type: !1501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1501 = !DISubroutineType(types: !1502)
!1502 = !{!5, !5, !7}
!1503 = !DISubprogram(name: "BtlCam_TraceStage", scope: !26, file: !26, line: 448, type: !1504, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1504 = !DISubroutineType(types: !1505)
!1505 = !{!7, !20, !20, !20, !20, !6}
!1506 = !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !26, file: !26, line: 487, type: !1507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1507 = !DISubroutineType(types: !1508)
!1508 = !{!21, !7}
!1509 = distinct !DIAssignID()
!1510 = !DILocation(line: 0, scope: !377)
!1511 = !DILocation(line: 508, column: 5, scope: !377)
!1512 = !DILocation(line: 509, column: 12, scope: !377, atomGroup: 1, atomRank: 1)
!1513 = distinct !DIAssignID()
!1514 = !DILocation(line: 509, column: 21, scope: !377)
!1515 = !DILocation(line: 509, column: 28, scope: !377, atomGroup: 2, atomRank: 1)
!1516 = distinct !DIAssignID()
!1517 = !DILocation(line: 509, column: 35, scope: !377)
!1518 = !DILocation(line: 509, column: 42, scope: !377, atomGroup: 3, atomRank: 1)
!1519 = distinct !DIAssignID()
!1520 = !DILocation(line: 509, column: 48, scope: !377)
!1521 = !DILocation(line: 509, column: 55, scope: !377, atomGroup: 4, atomRank: 1)
!1522 = distinct !DIAssignID()
!1523 = !DILocation(line: 509, column: 61, scope: !377)
!1524 = !DILocation(line: 509, column: 68, scope: !377, atomGroup: 5, atomRank: 1)
!1525 = distinct !DIAssignID()
!1526 = !DILocation(line: 509, column: 74, scope: !377)
!1527 = !DILocation(line: 509, column: 81, scope: !377, atomGroup: 6, atomRank: 1)
!1528 = distinct !DIAssignID()
!1529 = !DILocation(line: 510, column: 9, scope: !1530)
!1530 = distinct !DILexicalBlock(scope: !377, file: !26, line: 510, column: 9)
!1531 = !DILocation(line: 510, column: 34, scope: !1530, atomGroup: 7, atomRank: 2)
!1532 = !DILocation(line: 510, column: 49, scope: !1530, atomGroup: 7, atomRank: 1)
!1533 = !DILocation(line: 510, column: 52, scope: !1530)
!1534 = !DILocation(line: 510, column: 83, scope: !1530, atomGroup: 8, atomRank: 2)
!1535 = !DILocation(line: 510, column: 49, scope: !1530, atomGroup: 8, atomRank: 1)
!1536 = !DILocation(line: 511, column: 9, scope: !1537)
!1537 = distinct !DILexicalBlock(scope: !1530, file: !26, line: 510, column: 89)
!1538 = !DILocation(line: 512, column: 18, scope: !1537)
!1539 = !DILocation(line: 513, column: 20, scope: !1537)
!1540 = !DILocation(line: 513, column: 29, scope: !1537)
!1541 = !DILocation(line: 512, column: 9, scope: !1537)
!1542 = !DILocation(line: 514, column: 5, scope: !1537)
!1543 = !DILocation(line: 515, column: 1, scope: !377)
!1544 = !DILocation(line: 515, column: 1, scope: !377, atomGroup: 9, atomRank: 1)
!1545 = !DISubprogram(name: "memcmp", scope: !996, file: !996, line: 49, type: !1546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1546 = !DISubroutineType(types: !1547)
!1547 = !{!7, !1010, !1010, !813}
!1548 = !DISubprogram(name: "strtol", scope: !743, file: !743, line: 513, type: !1549, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1549 = !DISubroutineType(types: !1550)
!1550 = !{!430, !809, !1472, !7}
!1551 = !DISubprogram(name: "__mingw_vfprintf", scope: !68, file: !68, line: 179, type: !1552, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1552 = !DISubroutineType(types: !1553)
!1553 = !{!7, !815, !809, !1554}
!1554 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !1555, line: 31, baseType: !1556)
!1555 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!1556 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !1555, line: 24, baseType: !775)
!1557 = !DISubprogram(name: "__mingw_vsscanf", scope: !68, file: !68, line: 147, type: !1558, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1558 = !DISubroutineType(types: !1559)
!1559 = !{!7, !809, !809, !1554}
!1560 = !DISubprogram(name: "__mingw_vsnprintf", scope: !68, file: !68, line: 163, type: !1561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1561 = !DISubroutineType(types: !1562)
!1562 = !{!7, !1563, !813, !809, !1554}
!1563 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !8)

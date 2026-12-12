; ModuleID = '/src/src/battle/btl_char_fx.c'
source_filename = "/src/src/battle/btl_char_fx.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BloodProgress = type { [160 x %struct.BloodProgressEntry] }
%struct.BloodProgressEntry = type { i32, i32 }
%struct.Vec4 = type { float, float, float, float }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.BtlMemberAuraReq = type { i32, i32, i32, float, float, float, float }
%struct.BtlMemberFx0Req = type { i32, i32 }
%struct.BtlMemberHitFxReq = type { %struct.Vec4, %struct.Vec4, i32, i32, i32 }
%struct.FxPosArg = type { %struct.Vec4, %struct.Vec4, i32, i32, i32, i32 }
%struct.FxHitArg = type { %struct.Vec4, i32, i32, i32, float }
%struct.FxLineArg = type { %struct.Vec4, i32, [3 x i32], float, float, float, float, float, i32, i32, i32, i32, i32, i32, i32, i32, [12 x i8] }
%struct.FxDirArg = type { %struct.Vec4, i32, i32, float, i32 }
%struct.FxArg3 = type { i32, i32, float, i32 }
%struct.FxArg2 = type { i32, float, [2 x i32] }
%struct.FxHitArg2 = type { %struct.Vec4, i16, i16, i16, i16, i16, i8, i8, i16, float, float, float, float, i32, i32, i32, i32, i8, i8, [14 x i8] }

@.str = private unnamed_addr constant [12 x i8] c"BT3_COSTUME\00", align 1, !dbg !0
@sBeamProbe = internal unnamed_addr global i1 false, align 4, !dbg !7
@sBeamProbeSlot = internal unnamed_addr global i32 0, align 4, !dbg !495
@sBeamProbeFrame = internal unnamed_addr global i32 0, align 4, !dbg !497
@sBeamProbeFired = internal unnamed_addr global i32 0, align 4, !dbg !499
@blood_surface_valid = internal unnamed_addr global i32 0, align 4, !dbg !522
@blood_surface_objects = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !518
@blood_surface_native = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !520
@blood_logged_level = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !516
@blood_progress = internal unnamed_addr global %struct.BloodProgress zeroinitializer, align 4, !dbg !501
@gGsFrame = external local_unnamed_addr global i32, align 4
@.str.1 = private unnamed_addr constant [38 x i8] c"blood progress actor/health/max/level\00", align 1, !dbg !405
@.str.2 = private unnamed_addr constant [8 x i8] c"Piccolo\00", align 1, !dbg !411
@.str.3 = private unnamed_addr constant [8 x i8] c"Piccoro\00", align 1, !dbg !414
@BtlFx_UpdateGroundFx.seen = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !433
@.str.10 = private unnamed_addr constant [17 x i8] c"ground_charge_fx\00", align 1, !dbg !482
@.str.11 = private unnamed_addr constant [38 x i8] c"admission(actor,ok,flags,normalYx100)\00", align 1, !dbg !487
@.str.12 = private unnamed_addr constant [23 x i8] c"story native hand glow\00", align 1, !dbg !489
@big_beam_fixture_tick.lastState = internal unnamed_addr global i32 -1, align 4, !dbg !524
@.str.13 = private unnamed_addr constant [48 x i8] c"beam fixture gate active/state/renderFrame/slot\00", align 1, !dbg !540
@.str.14 = private unnamed_addr constant [48 x i8] c"beam fixture defender/attacker/tier/renderFrame\00", align 1, !dbg !543
@.str.15 = private unnamed_addr constant [32 x i8] c"beam fixture technique rejected\00", align 1, !dbg !545
@.str.16 = private unnamed_addr constant [58 x i8] c"beam fixture fired renderFrame/slot/action/defenderStocks\00", align 1, !dbg !548
@.str.17 = private unnamed_addr constant [62 x i8] c"beam fixture after frame/stocks/defenderHealth/attackerHealth\00", align 1, !dbg !553
@big_beam_fixture_tick.lastA = internal unnamed_addr global i32 -1, align 4, !dbg !558
@big_beam_fixture_tick.lastD = internal unnamed_addr global i32 -1, align 4, !dbg !560
@.str.18 = private unnamed_addr constant [57 x i8] c"beam fixture health change frame/defender/attacker/stock\00", align 1, !dbg !562
@.str.20 = private unnamed_addr constant [12 x i8] c"Baby Vegeta\00", align 1, !dbg !573
@.str.23 = private unnamed_addr constant [4 x i8] c"Boo\00", align 1, !dbg !580
@.str.24 = private unnamed_addr constant [10 x i8] c"Majin Kuu\00", align 1, !dbg !582
@.str.25 = private unnamed_addr constant [10 x i8] c"Majin Duu\00", align 1, !dbg !584
@.str.26 = private unnamed_addr constant [5 x i8] c"Baby\00", align 1, !dbg !586
@.str.27 = private unnamed_addr constant [9 x i8] c"Super 17\00", align 1, !dbg !588
@.str.28 = private unnamed_addr constant [10 x i8] c"Super #17\00", align 1, !dbg !591
@.str.29 = private unnamed_addr constant [14 x i8] c"Super Android\00", align 1, !dbg !593
@.str.30 = private unnamed_addr constant [8 x i8] c"Android\00", align 1, !dbg !596
@.str.31 = private unnamed_addr constant [3 x i8] c"17\00", align 1, !dbg !598
@.str.32 = private unnamed_addr constant [3 x i8] c"18\00", align 1, !dbg !601
@.str.33 = private unnamed_addr constant [8 x i8] c"Cell Jr\00", align 1, !dbg !603
@.str.34 = private unnamed_addr constant [10 x i8] c"Bio-Broly\00", align 1, !dbg !605
@.str.35 = private unnamed_addr constant [10 x i8] c"Bio Broly\00", align 1, !dbg !607
@.str.36 = private unnamed_addr constant [5 x i8] c"Gero\00", align 1, !dbg !609
@.str.37 = private unnamed_addr constant [7 x i8] c"Wheelo\00", align 1, !dbg !611
@.str.38 = private unnamed_addr constant [7 x i8] c"Willow\00", align 1, !dbg !613
@.str.39 = private unnamed_addr constant [11 x i8] c"Hatchiyack\00", align 1, !dbg !615
@.str.40 = private unnamed_addr constant [10 x i8] c"Hatchiyak\00", align 1, !dbg !620
@.str.41 = private unnamed_addr constant [6 x i8] c"Metal\00", align 1, !dbg !622
@.str.42 = private unnamed_addr constant [6 x i8] c"robot\00", align 1, !dbg !624
@.str.43 = private unnamed_addr constant [7 x i8] c"Lychee\00", align 1, !dbg !626
@.str.44 = private unnamed_addr constant [6 x i8] c"Rilld\00", align 1, !dbg !628
@.str.45 = private unnamed_addr constant [6 x i8] c"Rildo\00", align 1, !dbg !630
@.str.46 = private unnamed_addr constant [9 x i8] c"Tamagami\00", align 1, !dbg !632
@.str.47 = private unnamed_addr constant [5 x i8] c"Luud\00", align 1, !dbg !634
@.str.56 = private unnamed_addr constant [5 x i8] c"Cell\00", align 1, !dbg !652
@.str.57 = private unnamed_addr constant [7 x i8] c"Saibam\00", align 1, !dbg !654
@.str.58 = private unnamed_addr constant [11 x i8] c"Tambourine\00", align 1, !dbg !656
@.str.59 = private unnamed_addr constant [5 x i8] c"Drum\00", align 1, !dbg !658
@.str.60 = private unnamed_addr constant [7 x i8] c"Cymbal\00", align 1, !dbg !660
@.str.61 = private unnamed_addr constant [5 x i8] c"Slug\00", align 1, !dbg !662
@.str.62 = private unnamed_addr constant [7 x i8] c"Garlic\00", align 1, !dbg !664
@.str.63 = private unnamed_addr constant [6 x i8] c"Nouva\00", align 1, !dbg !666
@.str.64 = private unnamed_addr constant [6 x i8] c"Nuova\00", align 1, !dbg !668
@.str.65 = private unnamed_addr constant [4 x i8] c"Eis\00", align 1, !dbg !670
@.str.66 = private unnamed_addr constant [4 x i8] c"Syn\00", align 1, !dbg !672
@.str.67 = private unnamed_addr constant [6 x i8] c"Omega\00", align 1, !dbg !674
@switch.table.BtlChar_SpawnFxBits0 = private unnamed_addr constant [11 x i32] [i32 1, i32 0, i32 5, i32 6, i32 2, i32 3, i32 4, i32 7, i32 8, i32 9, i32 10], align 4
@switch.table.BtlChar_SpawnHitFx = private unnamed_addr constant [10 x i32] [i32 0, i32 2, i32 2, i32 1, i32 2, i32 3, i32 12, i32 7, i32 8, i32 13], align 4
@switch.table.BtlChar_SpawnHitFx.68 = private unnamed_addr constant [10 x i32] [i32 9, i32 9, i32 9, i32 9, i32 9, i32 10, i32 10, i32 10, i32 10, i32 10], align 4
@switch.table.BtlFx_FireKiBlast = private unnamed_addr constant [11 x i32] [i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3, i32 0, i32 1, i32 2, i32 3], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_BigBeamFixtureSetup(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !684 {
    #dbg_value(i32 %0, !688, !DIExpression(), !695)
    #dbg_value(i32 %1, !689, !DIExpression(), !695)
    #dbg_value(i32 %2, !690, !DIExpression(), !695)
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str) #12, !dbg !696
    #dbg_value(ptr %4, !691, !DIExpression(), !695)
  %5 = icmp eq ptr %4, null, !dbg !697
  br i1 %5, label %8, label %6, !dbg !698

6:                                                ; preds = %3
  %7 = tail call i32 @atoi(ptr noundef nonnull %4) #12, !dbg !699
  br label %8, !dbg !700

8:                                                ; preds = %3, %6
  %9 = phi i32 [ %7, %6 ], [ 0, %3 ], !dbg !701
    #dbg_value(i32 %9, !694, !DIExpression(), !695)
  %10 = icmp ugt i32 %0, 329, !dbg !702
  %11 = icmp ugt i32 %1, 329, !dbg !702
  %12 = or i1 %10, %11, !dbg !702
  %13 = add i32 %2, -5, !dbg !702
  %14 = icmp ult i32 %13, -3, !dbg !702
  %15 = or i1 %12, %14, !dbg !702
  %16 = icmp ugt i32 %9, 7
  %17 = select i1 %15, i1 true, i1 %16, !dbg !702
  br i1 %17, label %21, label %18, !dbg !702

18:                                               ; preds = %8
  %19 = tail call i32 @Battle_ClearWork() #12, !dbg !704
  %20 = tail call i32 @Port_BeamFixtureMode() #12, !dbg !705
  tail call void @BattleSetup_SetRule(i32 noundef 0, i32 noundef %20, i32 noundef 8, i32 noundef 0, i32 noundef 7, i32 noundef 1, i32 noundef 0) #12, !dbg !706
  tail call void @BattleSetup_SetSide(i32 noundef 0, i32 noundef 1, i32 noundef 0, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #12, !dbg !707
  tail call void @BattleSetup_SetSide(i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #12, !dbg !708
  tail call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef 0, i32 noundef %0, i32 noundef %9, i32 noundef 0, i32 noundef -1, float noundef 1.000000e+02, ptr noundef null) #12, !dbg !709
  tail call void @BattleSetup_SetMember(i32 noundef 1, i32 noundef 0, i32 noundef %1, i32 noundef 0, i32 noundef 0, i32 noundef -1, float noundef 1.000000e+02, ptr noundef null) #12, !dbg !710
  tail call void @BattleSetup_Finish() #12, !dbg !711
  store i1 true, ptr @sBeamProbe, align 4, !dbg !712
  store i32 %2, ptr @sBeamProbeSlot, align 4, !dbg !713
  store i32 0, ptr @sBeamProbeFrame, align 4, !dbg !714
  store i32 0, ptr @sBeamProbeFired, align 4, !dbg !715
  br label %21, !dbg !716

21:                                               ; preds = %8, %18
  ret void, !dbg !717
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !723 dso_local i32 @atoi(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !726 dso_local i32 @Battle_ClearWork(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !729 dso_local void @BattleSetup_SetRule(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !733 dso_local i32 @Port_BeamFixtureMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !734 dso_local void @BattleSetup_SetSide(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !744 dso_local void @BattleSetup_SetMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !753 dso_local void @BattleSetup_Finish() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 -1, 16) i32 @Port_BloodSurfaceActor(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !754 {
    #dbg_value(i32 %0, !758, !DIExpression(), !761)
    #dbg_value(i32 %1, !759, !DIExpression(), !761)
  %3 = icmp slt i32 %1, 0, !dbg !762
  br i1 %3, label %37, label %4, !dbg !764

4:                                                ; preds = %2
    #dbg_value(i32 0, !760, !DIExpression(), !761)
  %5 = load i32, ptr @blood_surface_valid, align 4
  br label %6, !dbg !765

6:                                                ; preds = %34, %4
  %7 = phi i64 [ 0, %4 ], [ %35, %34 ]
    #dbg_value(i64 %7, !760, !DIExpression(), !761)
  %8 = trunc nuw nsw i64 %7 to i32, !dbg !766
  %9 = shl nuw nsw i32 1, %8, !dbg !766
  %10 = and i32 %5, %9, !dbg !769
  %11 = icmp eq i32 %10, 0, !dbg !770
  br i1 %11, label %20, label %12, !dbg !771

12:                                               ; preds = %6
  %13 = getelementptr inbounds nuw i32, ptr @blood_surface_objects, i64 %7, !dbg !772
  %14 = load i32, ptr %13, align 8, !dbg !772
  %15 = icmp eq i32 %14, %1, !dbg !773
  br i1 %15, label %37, label %16, !dbg !774

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i32, ptr @blood_surface_native, i64 %7, !dbg !775
  %18 = load i32, ptr %17, align 8, !dbg !775
  %19 = icmp eq i32 %18, %1, !dbg !776
  br i1 %19, label %37, label %20, !dbg !777

20:                                               ; preds = %6, %16
  %21 = or disjoint i64 %7, 1, !dbg !778
    #dbg_value(i64 %21, !760, !DIExpression(), !761)
  %22 = trunc nuw nsw i64 %21 to i32, !dbg !766
  %23 = shl nuw nsw i32 1, %22, !dbg !766
  %24 = and i32 %5, %23, !dbg !769
  %25 = icmp eq i32 %24, 0, !dbg !779
  br i1 %25, label %34, label %26, !dbg !780

26:                                               ; preds = %20
  %27 = getelementptr inbounds nuw i32, ptr @blood_surface_objects, i64 %21, !dbg !772
  %28 = load i32, ptr %27, align 4, !dbg !772
  %29 = icmp eq i32 %28, %1, !dbg !781
  br i1 %29, label %37, label %30, !dbg !782

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i32, ptr @blood_surface_native, i64 %21, !dbg !775
  %32 = load i32, ptr %31, align 4, !dbg !775
  %33 = icmp eq i32 %32, %1, !dbg !783
  br i1 %33, label %37, label %34, !dbg !784

34:                                               ; preds = %30, %20
  %35 = add nuw nsw i64 %7, 2, !dbg !785
    #dbg_value(i64 %35, !760, !DIExpression(), !761)
  %36 = icmp eq i64 %35, 16, !dbg !786
  br i1 %36, label %37, label %6, !dbg !787, !llvm.loop !788

37:                                               ; preds = %12, %16, %26, %30, %34, %2
  %38 = phi i32 [ -1, %2 ], [ -1, %34 ], [ %8, %16 ], [ %8, %12 ], [ %22, %26 ], [ %22, %30 ], !dbg !761
  ret i32 %38, !dbg !791
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_BloodProgressClear() local_unnamed_addr #4 !dbg !792 {
  store i32 0, ptr @blood_surface_valid, align 4, !dbg !795
    #dbg_value(i32 0, !794, !DIExpression(), !796)
  br label %1, !dbg !797

1:                                                ; preds = %1, %0
  %2 = phi i64 [ 0, %0 ], [ %10, %1 ]
    #dbg_value(i64 %2, !794, !DIExpression(), !796)
  %3 = getelementptr inbounds nuw i32, ptr @blood_logged_level, i64 %2, !dbg !798
  store i32 -1, ptr %3, align 8, !dbg !801
  %4 = getelementptr inbounds nuw i32, ptr @blood_surface_native, i64 %2, !dbg !802
  store i32 -1, ptr %4, align 8, !dbg !803
  %5 = getelementptr inbounds nuw i32, ptr @blood_surface_objects, i64 %2, !dbg !804
  store i32 -1, ptr %5, align 8, !dbg !805
  %6 = or disjoint i64 %2, 1, !dbg !806
    #dbg_value(i64 %6, !794, !DIExpression(), !796)
  %7 = getelementptr inbounds nuw i32, ptr @blood_logged_level, i64 %6, !dbg !798
  store i32 -1, ptr %7, align 4, !dbg !807
  %8 = getelementptr inbounds nuw i32, ptr @blood_surface_native, i64 %6, !dbg !802
  store i32 -1, ptr %8, align 4, !dbg !808
  %9 = getelementptr inbounds nuw i32, ptr @blood_surface_objects, i64 %6, !dbg !804
  store i32 -1, ptr %9, align 4, !dbg !809
  %10 = add nuw nsw i64 %2, 2, !dbg !810
    #dbg_value(i64 %10, !794, !DIExpression(), !796)
  %11 = icmp eq i64 %10, 16, !dbg !811
  br i1 %11, label %12, label %1, !dbg !812, !llvm.loop !813

12:                                               ; preds = %1, %12
  %13 = phi i64 [ %28, %12 ], [ 0, %1 ]
    #dbg_value(i64 %13, !816, !DIExpression(), !823)
  %14 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %13, !dbg !825
  store i32 0, ptr %14, align 4, !dbg !828
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !829
  store i32 0, ptr %15, align 4, !dbg !830
    #dbg_value(i64 %13, !816, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !823)
  %16 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %13, !dbg !825
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !825
  store i32 0, ptr %17, align 4, !dbg !831
  %18 = getelementptr inbounds nuw i8, ptr %16, i64 12, !dbg !829
  store i32 0, ptr %18, align 4, !dbg !832
    #dbg_value(i64 %13, !816, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !823)
  %19 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %13, !dbg !825
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !825
  store i32 0, ptr %20, align 4, !dbg !833
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 20, !dbg !829
  store i32 0, ptr %21, align 4, !dbg !834
    #dbg_value(i64 %13, !816, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !823)
  %22 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %13, !dbg !825
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 24, !dbg !825
  store i32 0, ptr %23, align 4, !dbg !835
  %24 = getelementptr inbounds nuw i8, ptr %22, i64 28, !dbg !829
  store i32 0, ptr %24, align 4, !dbg !836
    #dbg_value(i64 %13, !816, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !823)
  %25 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %13, !dbg !825
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 32, !dbg !825
  store i32 0, ptr %26, align 4, !dbg !837
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 36, !dbg !829
  store i32 0, ptr %27, align 4, !dbg !838
  %28 = add nuw nsw i64 %13, 5, !dbg !839
    #dbg_value(i64 %28, !816, !DIExpression(), !823)
  %29 = icmp eq i64 %28, 160, !dbg !840
  br i1 %29, label %30, label %12, !dbg !841, !llvm.loop !842

30:                                               ; preds = %12
  ret void, !dbg !845
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_BloodProgressTick() local_unnamed_addr #0 !dbg !846 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !881
    #dbg_assign(i1 poison, !861, !DIExpression(), !881, ptr %1, !DIExpression(), !882)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !883
    #dbg_assign(i1 poison, !862, !DIExpression(), !883, ptr %2, !DIExpression(), !882)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !884
    #dbg_assign(i1 poison, !877, !DIExpression(), !884, ptr %3, !DIExpression(), !885)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !886
    #dbg_assign(i1 poison, !880, !DIExpression(), !886, ptr %4, !DIExpression(), !885)
  %5 = tail call i32 @Port_BeamFixtureSlot() #12, !dbg !887
    #dbg_value(i32 %5, !538, !DIExpression(), !889)
  %6 = icmp eq i32 %5, 0, !dbg !890
  br i1 %6, label %110, label %7, !dbg !892

7:                                                ; preds = %0
  %8 = load i1, ptr @sBeamProbe, align 4, !dbg !893
  br i1 %8, label %10, label %9, !dbg !895

9:                                                ; preds = %7
  store i1 true, ptr @sBeamProbe, align 4, !dbg !896
  store i32 %5, ptr @sBeamProbeSlot, align 4, !dbg !898
  store i32 0, ptr @sBeamProbeFrame, align 4, !dbg !899
  store i32 0, ptr @sBeamProbeFired, align 4, !dbg !900
  br label %10, !dbg !901

10:                                               ; preds = %9, %7
  %11 = tail call i32 @BtlSeq_GetState() #12, !dbg !902
  %12 = load i32, ptr @big_beam_fixture_tick.lastState, align 4, !dbg !904
  %13 = icmp eq i32 %11, %12, !dbg !905
  br i1 %13, label %19, label %14, !dbg !906

14:                                               ; preds = %10
  %15 = tail call i32 @BtlSeq_GetState() #12, !dbg !907
  store i32 %15, ptr @big_beam_fixture_tick.lastState, align 4, !dbg !909
  %16 = load i1, ptr @sBeamProbe, align 4, !dbg !910
  %17 = zext i1 %16 to i32, !dbg !910
  %18 = load i32, ptr @gGsFrame, align 4, !dbg !911
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.13, i32 noundef %17, i32 noundef %15, i32 noundef %18, i32 noundef %5) #12, !dbg !912
  br label %19, !dbg !913

19:                                               ; preds = %14, %10
  %20 = tail call i32 @BtlSeq_GetState() #12, !dbg !914
  %21 = icmp eq i32 %20, 3, !dbg !916
  br i1 %21, label %22, label %110

22:                                               ; preds = %19
  %23 = tail call ptr @BtlChar_Get(i32 noundef 1) #12, !dbg !917
    #dbg_value(ptr %23, !530, !DIExpression(), !918)
  %24 = tail call ptr @BtlChar_Get(i32 noundef 0) #12, !dbg !919
    #dbg_value(ptr %24, !532, !DIExpression(), !918)
  %25 = icmp ne ptr %23, null, !dbg !920
  %26 = icmp ne ptr %24, null
  %27 = select i1 %25, i1 %26, i1 false, !dbg !922
  br i1 %27, label %28, label %110, !dbg !922

28:                                               ; preds = %22
  %29 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %23) #12, !dbg !923
    #dbg_value(ptr %29, !533, !DIExpression(), !918)
  %30 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %24) #12, !dbg !924
    #dbg_value(ptr %30, !535, !DIExpression(), !918)
  %31 = icmp ne ptr %29, null, !dbg !925
  %32 = icmp ne ptr %30, null
  %33 = select i1 %31, i1 %32, i1 false, !dbg !927
  br i1 %33, label %34, label %110, !dbg !927

34:                                               ; preds = %28
  %35 = load i32, ptr @sBeamProbeFrame, align 4, !dbg !928
  %36 = add nsw i32 %35, 1, !dbg !930
  store i32 %36, ptr @sBeamProbeFrame, align 4, !dbg !931
  %37 = icmp eq i32 %35, 0, !dbg !932
  br i1 %37, label %38, label %55, !dbg !933

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr %29, i64 20, !dbg !934
  store i32 300000, ptr %39, align 4, !dbg !936
  %40 = tail call i32 @Port_BeamFixtureStock() #12, !dbg !937
  %41 = getelementptr inbounds nuw i8, ptr %30, i64 20, !dbg !938
  store i32 %40, ptr %41, align 4, !dbg !939
  %42 = getelementptr inbounds nuw i8, ptr %29, i64 16, !dbg !940
  %43 = load i32, ptr %42, align 4, !dbg !941
  %44 = getelementptr inbounds nuw i8, ptr %29, i64 12, !dbg !942
  store i32 %43, ptr %44, align 4, !dbg !943
  %45 = getelementptr inbounds nuw i8, ptr %30, i64 16, !dbg !944
  %46 = load i32, ptr %45, align 4, !dbg !945
  %47 = getelementptr inbounds nuw i8, ptr %30, i64 12, !dbg !946
  store i32 %46, ptr %47, align 4, !dbg !947
  %48 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %24) #12, !dbg !948
  %49 = load i32, ptr %48, align 4, !dbg !949
  %50 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %23) #12, !dbg !950
  %51 = load i32, ptr %50, align 4, !dbg !951
  %52 = tail call i32 @Port_PowerArmorTier(i32 noundef 1, i32 noundef 0) #12, !dbg !952
  %53 = load i32, ptr @gGsFrame, align 4, !dbg !953
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.14, i32 noundef %49, i32 noundef %51, i32 noundef %52, i32 noundef %53) #12, !dbg !954
  %54 = load i32, ptr @sBeamProbeFrame, align 4, !dbg !955
  br label %55, !dbg !957

55:                                               ; preds = %38, %34
  %56 = phi i32 [ %54, %38 ], [ %36, %34 ], !dbg !955
  %57 = icmp ne i32 %56, 180, !dbg !958
  %58 = load i32, ptr @sBeamProbeFired, align 4
  %59 = icmp ne i32 %58, 0
  %60 = select i1 %57, i1 true, i1 %59, !dbg !959
  br i1 %60, label %83, label %61, !dbg !959

61:                                               ; preds = %55
  %62 = getelementptr inbounds nuw i8, ptr %29, i64 16, !dbg !960
  %63 = load i32, ptr %62, align 4, !dbg !962
  %64 = getelementptr inbounds nuw i8, ptr %29, i64 12, !dbg !963
  store i32 %63, ptr %64, align 4, !dbg !964
  %65 = load i32, ptr @sBeamProbeSlot, align 4, !dbg !965
  %66 = icmp eq i32 %65, 4, !dbg !967
  br i1 %66, label %67, label %69, !dbg !968

67:                                               ; preds = %61
  %68 = getelementptr inbounds nuw i8, ptr %29, i64 28, !dbg !969
  store i32 30000, ptr %68, align 4, !dbg !970
  br label %69, !dbg !971

69:                                               ; preds = %67, %61
  %70 = tail call i32 @BtlCtrl_UseTechnique(i32 noundef 1, i32 noundef %65) #12, !dbg !972
  %71 = icmp eq i32 %70, 0, !dbg !974
  br i1 %71, label %72, label %75, !dbg !975

72:                                               ; preds = %69
  %73 = load i32, ptr @sBeamProbeSlot, align 4, !dbg !976
  %74 = load i32, ptr @gGsFrame, align 4, !dbg !978
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.15, i32 noundef %73, i32 noundef %74, i32 noundef 0, i32 noundef 0) #12, !dbg !979
  store i32 -1, ptr @sBeamProbeFired, align 4, !dbg !980
  br label %110, !dbg !981

75:                                               ; preds = %69
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %23, i32 noundef 250) #12, !dbg !982
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %23, i32 noundef 251) #12, !dbg !983
    #dbg_value(i32 288, !536, !DIExpression(), !918)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %23, i32 noundef 288) #12, !dbg !984
    #dbg_value(i32 289, !536, !DIExpression(), !918)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %23, i32 noundef 289) #12, !dbg !984
    #dbg_value(i32 290, !536, !DIExpression(), !918)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %23, i32 noundef 290) #12, !dbg !984
    #dbg_value(i32 291, !536, !DIExpression(), !918)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %23, i32 noundef 291) #12, !dbg !984
    #dbg_value(i32 292, !536, !DIExpression(), !918)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %23, i32 noundef 292) #12, !dbg !984
    #dbg_value(i32 293, !536, !DIExpression(), !918)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %23, i32 noundef 286) #12, !dbg !986
  %76 = load i32, ptr @sBeamProbeSlot, align 4, !dbg !987
  %77 = tail call i32 @BtlAct_GetTechniqueAction(ptr noundef nonnull %23, i32 noundef %76) #12, !dbg !988
    #dbg_value(i32 %77, !537, !DIExpression(), !918)
  tail call void @BtlAct_Request(ptr noundef nonnull %23, i32 noundef %77) #12, !dbg !989
  store i32 1, ptr @sBeamProbeFired, align 4, !dbg !990
  %78 = load i32, ptr @gGsFrame, align 4, !dbg !991
  %79 = load i32, ptr @sBeamProbeSlot, align 4, !dbg !992
  %80 = getelementptr inbounds nuw i8, ptr %30, i64 20, !dbg !993
  %81 = load i32, ptr %80, align 4, !dbg !993
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.16, i32 noundef %78, i32 noundef %79, i32 noundef %77, i32 noundef %81) #12, !dbg !994
  %82 = load i32, ptr @sBeamProbeFrame, align 4, !dbg !995
  br label %83, !dbg !997

83:                                               ; preds = %75, %55
  %84 = phi i32 [ %82, %75 ], [ %56, %55 ], !dbg !995
  switch i32 %84, label %92 [
    i32 320, label %85
    i32 260, label %85
    i32 220, label %85
  ], !dbg !998

85:                                               ; preds = %83, %83, %83
  %86 = load i32, ptr @gGsFrame, align 4, !dbg !999
  %87 = getelementptr inbounds nuw i8, ptr %30, i64 20, !dbg !1000
  %88 = load i32, ptr %87, align 4, !dbg !1000
  %89 = load i32, ptr %30, align 4, !dbg !1001
  %90 = load i32, ptr %29, align 4, !dbg !1002
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.17, i32 noundef %86, i32 noundef %88, i32 noundef %89, i32 noundef %90) #12, !dbg !1003
  %91 = load i32, ptr @sBeamProbeFrame, align 4
  br label %92, !dbg !1003

92:                                               ; preds = %85, %83
  %93 = phi i32 [ %84, %83 ], [ %91, %85 ]
  %94 = load i32, ptr @sBeamProbeFired, align 4, !dbg !1004
  %95 = icmp ne i32 %94, 0, !dbg !1007
  %96 = icmp slt i32 %93, 500
  %97 = select i1 %95, i1 %96, i1 false, !dbg !1008
  br i1 %97, label %98, label %110, !dbg !1008

98:                                               ; preds = %92
  %99 = load i32, ptr @big_beam_fixture_tick.lastA, align 4, !dbg !1009
  %100 = load i32, ptr %29, align 4, !dbg !1010
  %101 = icmp eq i32 %99, %100, !dbg !1011
  %102 = load i32, ptr %30, align 4, !dbg !1012
  %103 = load i32, ptr @big_beam_fixture_tick.lastD, align 4
  %104 = icmp eq i32 %103, %102
  %105 = select i1 %101, i1 %104, i1 false, !dbg !1014
  br i1 %105, label %110, label %106, !dbg !1014

106:                                              ; preds = %98
  store i32 %100, ptr @big_beam_fixture_tick.lastA, align 4, !dbg !1015
  store i32 %102, ptr @big_beam_fixture_tick.lastD, align 4, !dbg !1016
  %107 = load i32, ptr @gGsFrame, align 4, !dbg !1017
  %108 = getelementptr inbounds nuw i8, ptr %30, i64 20, !dbg !1018
  %109 = load i32, ptr %108, align 4, !dbg !1018
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.18, i32 noundef %107, i32 noundef %102, i32 noundef %100, i32 noundef %109) #12, !dbg !1019
  br label %110, !dbg !1020

110:                                              ; preds = %0, %19, %22, %28, %72, %92, %98, %106
    #dbg_value(i32 0, !848, !DIExpression(), !1021)
  %111 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %112 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %113 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %114, !dbg !1022

114:                                              ; preds = %110, %1519
  %115 = phi i64 [ 0, %110 ], [ %1520, %1519 ]
    #dbg_value(i64 %115, !848, !DIExpression(), !1021)
    #dbg_value(i32 0, !856, !DIExpression(), !882)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !1023
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1023
  %116 = trunc nuw nsw i64 %115 to i32, !dbg !1024
  call void @Port_Fx_SurfaceState(i32 noundef %116, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #12, !dbg !1024
  %117 = getelementptr inbounds nuw i32, ptr @blood_surface_native, i64 %115, !dbg !1025
  store i32 -1, ptr %117, align 4, !dbg !1026
  %118 = getelementptr inbounds nuw i32, ptr @blood_surface_objects, i64 %115, !dbg !1027
  store i32 -1, ptr %118, align 4, !dbg !1028
  %119 = shl nuw nsw i32 1, %116, !dbg !1029
  %120 = xor i32 %119, -1, !dbg !1030
  %121 = load i32, ptr @blood_surface_valid, align 4, !dbg !1031
  %122 = and i32 %121, %120, !dbg !1032
  store i32 %122, ptr @blood_surface_valid, align 4, !dbg !1033
  %123 = call i32 @Port_BloodReviewEnabled(i32 noundef 0) #12, !dbg !1034
  %124 = icmp eq i32 %123, 0, !dbg !1036
  br i1 %124, label %1519, label %125, !dbg !1037

125:                                              ; preds = %114
  %126 = call i32 @BtlChar_GetCount() #12, !dbg !1038
  %127 = sext i32 %126 to i64, !dbg !1040
  %128 = icmp slt i64 %115, %127, !dbg !1040
  br i1 %128, label %129, label %1519, !dbg !1041

129:                                              ; preds = %125
  %130 = call ptr @BtlChar_Get(i32 noundef %116) #12, !dbg !1042
  %131 = addrspacecast ptr %130 to ptr addrspace(271), !dbg !1043
    #dbg_value(ptr addrspace(271) %131, !849, !DIExpression(), !882)
  %132 = icmp eq ptr addrspace(271) %131, null, !dbg !1044
  br i1 %132, label %1519, label %133, !dbg !1045

133:                                              ; preds = %129
  %134 = call ptr @BtlMember_GetActive(ptr noundef %130) #12, !dbg !1046
  %135 = addrspacecast ptr %134 to ptr addrspace(271), !dbg !1047
    #dbg_value(ptr addrspace(271) %135, !852, !DIExpression(), !882)
  %136 = call ptr @BtlMember_GetActiveGauge(ptr noundef %130) #12, !dbg !1048
  %137 = addrspacecast ptr %136 to ptr addrspace(271), !dbg !1049
    #dbg_value(ptr addrspace(271) %137, !854, !DIExpression(), !882)
  %138 = icmp ne ptr addrspace(271) %135, null, !dbg !1050
  %139 = icmp ne ptr addrspace(271) %137, null
  %140 = select i1 %138, i1 %139, i1 false, !dbg !1052
  br i1 %140, label %141, label %1519, !dbg !1052

141:                                              ; preds = %133
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 4, !dbg !1053
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !1053
  %144 = icmp slt i32 %143, 1, !dbg !1054
  br i1 %144, label %1519, label %145, !dbg !1055

145:                                              ; preds = %141
  %146 = load i32, ptr @gGsFrame, align 4, !dbg !1056
  %147 = call i32 @Port_BloodFixtureLevel(i32 noundef %146) #12, !dbg !1057
    #dbg_value(i32 %147, !864, !DIExpression(), !1058)
  %148 = icmp eq i32 %147, 0, !dbg !1059
  br i1 %148, label %169, label %149, !dbg !1061

149:                                              ; preds = %145
  %150 = load i32, ptr addrspace(271) %142, align 4, !dbg !1062
  %151 = sext i32 %150 to i64, !dbg !1064
  %152 = icmp eq i32 %147, 1, !dbg !1065
  %153 = icmp eq i32 %147, 2, !dbg !1066
  %154 = select i1 %153, i64 60, i64 30, !dbg !1066
  %155 = select i1 %152, i64 85, i64 %154, !dbg !1066
  %156 = mul nsw i64 %155, %151, !dbg !1067
  %157 = sdiv i64 %156, 100, !dbg !1068
  %158 = trunc nsw i64 %157 to i32, !dbg !1069
  store i32 %158, ptr addrspace(271) %137, align 4, !dbg !1070
  %159 = icmp eq i64 %115, 0, !dbg !1071
  br i1 %159, label %160, label %169, !dbg !1073

160:                                              ; preds = %149
  %161 = load i32, ptr @gGsFrame, align 4, !dbg !1074
  %162 = call i32 @Port_BloodFixtureDamageAt(i32 noundef %161) #12, !dbg !1075
  %163 = icmp eq i32 %162, 0, !dbg !1076
  br i1 %163, label %169, label %164, !dbg !1077

164:                                              ; preds = %160
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 32, !dbg !1078
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !1078
  %167 = icmp eq i32 %166, 0, !dbg !1079
  br i1 %167, label %168, label %169, !dbg !1080

168:                                              ; preds = %164
  call void @BtlChar_SetHeldFlag(ptr noundef %130, i32 noundef 171) #12, !dbg !1081
  br label %169, !dbg !1081

169:                                              ; preds = %149, %160, %164, %168, %145
  %170 = ptrtoint ptr addrspace(271) %135 to i32, !dbg !1082
    #dbg_value(ptr @blood_progress, !1083, !DIExpression(), !1092)
    #dbg_value(i32 %170, !1090, !DIExpression(), !1092)
    #dbg_value(i32 0, !1091, !DIExpression(), !1092)
  br label %171, !dbg !1094

171:                                              ; preds = %208, %169
  %172 = phi i64 [ 0, %169 ], [ %209, %208 ]
    #dbg_value(i64 %172, !1091, !DIExpression(), !1092)
  %173 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %172, !dbg !1095
  %174 = load i32, ptr %173, align 4, !dbg !1098
  %175 = icmp eq i32 %174, %170, !dbg !1099
  br i1 %175, label %184, label %188, !dbg !1100

176:                                              ; preds = %203
  %177 = getelementptr inbounds nuw i8, ptr %204, i64 32
  br label %184, !dbg !1101

178:                                              ; preds = %198
  %179 = getelementptr inbounds nuw i8, ptr %199, i64 24
  br label %184, !dbg !1101

180:                                              ; preds = %193
  %181 = getelementptr inbounds nuw i8, ptr %194, i64 16
  br label %184, !dbg !1101

182:                                              ; preds = %188
  %183 = getelementptr inbounds nuw i8, ptr %189, i64 8
  br label %184, !dbg !1101

184:                                              ; preds = %171, %182, %180, %178, %176
  %185 = phi ptr [ %183, %182 ], [ %181, %180 ], [ %179, %178 ], [ %177, %176 ], [ %173, %171 ], !dbg !1095
  %186 = getelementptr inbounds nuw i8, ptr %185, i64 4, !dbg !1101
  %187 = load i32, ptr %186, align 4, !dbg !1102
  br label %211, !dbg !1103

188:                                              ; preds = %171
    #dbg_value(i64 %172, !1091, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1092)
  %189 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %172, !dbg !1095
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 8, !dbg !1095
  %191 = load i32, ptr %190, align 4, !dbg !1098
  %192 = icmp eq i32 %191, %170, !dbg !1104
  br i1 %192, label %182, label %193, !dbg !1105

193:                                              ; preds = %188
    #dbg_value(i64 %172, !1091, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !1092)
  %194 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %172, !dbg !1095
  %195 = getelementptr inbounds nuw i8, ptr %194, i64 16, !dbg !1095
  %196 = load i32, ptr %195, align 4, !dbg !1098
  %197 = icmp eq i32 %196, %170, !dbg !1106
  br i1 %197, label %180, label %198, !dbg !1107

198:                                              ; preds = %193
    #dbg_value(i64 %172, !1091, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !1092)
  %199 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %172, !dbg !1095
  %200 = getelementptr inbounds nuw i8, ptr %199, i64 24, !dbg !1095
  %201 = load i32, ptr %200, align 4, !dbg !1098
  %202 = icmp eq i32 %201, %170, !dbg !1108
  br i1 %202, label %178, label %203, !dbg !1109

203:                                              ; preds = %198
    #dbg_value(i64 %172, !1091, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !1092)
  %204 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %172, !dbg !1095
  %205 = getelementptr inbounds nuw i8, ptr %204, i64 32, !dbg !1095
  %206 = load i32, ptr %205, align 4, !dbg !1098
  %207 = icmp eq i32 %206, %170, !dbg !1110
  br i1 %207, label %176, label %208, !dbg !1111

208:                                              ; preds = %203
  %209 = add nuw nsw i64 %172, 5, !dbg !1112
    #dbg_value(i64 %209, !1091, !DIExpression(), !1092)
  %210 = icmp eq i64 %209, 160, !dbg !1113
  br i1 %210, label %211, label %171, !dbg !1114, !llvm.loop !1115

211:                                              ; preds = %208, %184
  %212 = phi i32 [ %187, %184 ], [ 0, %208 ], !dbg !1118
    #dbg_value(i32 %212, !857, !DIExpression(), !882)
  %213 = load i32, ptr addrspace(271) %137, align 4, !dbg !1119
  %214 = icmp slt i32 %213, 1, !dbg !1120
  br i1 %214, label %215, label %223, !dbg !1121

215:                                              ; preds = %211
  %216 = call i32 @Port_StorySceneActor(i32 noundef %116) #12, !dbg !1122
  %217 = icmp eq i32 %216, 0, !dbg !1123
  br i1 %217, label %223, label %218, !dbg !1124

218:                                              ; preds = %215
  %219 = load i32, ptr addrspace(271) %135, align 4, !dbg !1125
  %220 = call fastcc i32 @Blood_None(i32 noundef %219) #14, !dbg !1126
  %221 = icmp eq i32 %220, 0, !dbg !1127
  %222 = select i1 %221, i32 %212, i32 0, !dbg !1128
    #dbg_value(i32 %222, !856, !DIExpression(), !882)
  br label %287, !dbg !1129

223:                                              ; preds = %215, %211
  %224 = load i32, ptr addrspace(271) %135, align 4, !dbg !1130
  %225 = call fastcc i32 @Blood_None(i32 noundef %224) #14, !dbg !1131
    #dbg_value(i32 %225, !866, !DIExpression(), !1132)
  %226 = load i32, ptr addrspace(271) %142, align 4, !dbg !1133
    #dbg_value(i32 %226, !869, !DIExpression(), !1132)
  %227 = load i32, ptr addrspace(271) %137, align 4, !dbg !1134
    #dbg_value(i32 %227, !870, !DIExpression(), !1132)
    #dbg_value(i32 %170, !871, !DIExpression(), !1132)
    #dbg_value(ptr @blood_progress, !872, !DIExpression(), !1132)
    #dbg_value(ptr @blood_progress, !1135, !DIExpression(), !1147)
    #dbg_value(i32 %170, !1140, !DIExpression(), !1147)
    #dbg_value(i32 %227, !1141, !DIExpression(), !1147)
    #dbg_value(i32 %226, !1142, !DIExpression(), !1147)
    #dbg_value(i32 %225, !1143, !DIExpression(), !1147)
    #dbg_value(i32 -1, !1145, !DIExpression(), !1147)
  %228 = icmp slt i32 %226, 1
  br i1 %228, label %287, label %229, !dbg !1149

229:                                              ; preds = %223, %240
  %230 = phi i64 [ %251, %240 ], [ 0, %223 ]
  %231 = phi i32 [ %250, %240 ], [ -1, %223 ]
    #dbg_value(i32 %231, !1145, !DIExpression(), !1147)
    #dbg_value(i64 %230, !1144, !DIExpression(), !1147)
  %232 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %230, !dbg !1151
  %233 = load i32, ptr %232, align 4, !dbg !1155
  %234 = icmp eq i32 %233, %170, !dbg !1156
  br i1 %234, label %260, label %235, !dbg !1157

235:                                              ; preds = %229
    #dbg_value(i32 poison, !1145, !DIExpression(), !1147)
  %236 = or disjoint i64 %230, 1, !dbg !1158
    #dbg_value(i64 %236, !1144, !DIExpression(), !1147)
  %237 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %236, !dbg !1151
  %238 = load i32, ptr %237, align 4, !dbg !1155
  %239 = icmp eq i32 %238, %170, !dbg !1159
  br i1 %239, label %260, label %240, !dbg !1160

240:                                              ; preds = %235
  %241 = icmp slt i32 %231, 0, !dbg !1161
  %242 = icmp eq i32 %233, 0
  %243 = and i1 %241, %242, !dbg !1163
  %244 = trunc nuw nsw i64 %230 to i32, !dbg !1163
  %245 = select i1 %243, i32 %244, i32 %231, !dbg !1163
    #dbg_value(i32 %245, !1145, !DIExpression(), !1147)
  %246 = icmp slt i32 %245, 0, !dbg !1164
  %247 = icmp eq i32 %238, 0
  %248 = and i1 %246, %247, !dbg !1165
  %249 = trunc nuw nsw i64 %236 to i32, !dbg !1165
  %250 = select i1 %248, i32 %249, i32 %245, !dbg !1165
    #dbg_value(i32 %250, !1145, !DIExpression(), !1147)
  %251 = add nuw nsw i64 %230, 2, !dbg !1166
    #dbg_value(i64 %251, !1144, !DIExpression(), !1147)
  %252 = icmp eq i64 %251, 160, !dbg !1167
  br i1 %252, label %253, label %229, !dbg !1168, !llvm.loop !1169

253:                                              ; preds = %240
  %254 = icmp slt i32 %250, 0, !dbg !1172
  %255 = icmp ne i32 %225, 0
  %256 = or i1 %255, %254, !dbg !1176
  br i1 %256, label %287, label %257, !dbg !1176

257:                                              ; preds = %253
    #dbg_value(i32 %250, !1144, !DIExpression(), !1147)
  %258 = zext nneg i32 %250 to i64, !dbg !1177
  %259 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %258, !dbg !1177
  store i32 %170, ptr %259, align 4, !dbg !1178
  br label %264, !dbg !1179

260:                                              ; preds = %235, %229
  %261 = phi i64 [ %230, %229 ], [ %236, %235 ]
  %262 = trunc nuw nsw i64 %261 to i32, !dbg !1181
    #dbg_value(i32 %262, !1144, !DIExpression(), !1147)
  %263 = icmp eq i32 %225, 0, !dbg !1181
  br i1 %263, label %264, label %287, !dbg !1182

264:                                              ; preds = %260, %257
  %265 = phi i32 [ %250, %257 ], [ %262, %260 ]
    #dbg_value(i32 %227, !1183, !DIExpression(), !1188)
    #dbg_value(i32 %226, !1186, !DIExpression(), !1188)
  %266 = zext nneg i32 %226 to i64, !dbg !1190
  %267 = sext i32 %227 to i64, !dbg !1191
  %268 = sub nsw i64 %266, %267, !dbg !1192
    #dbg_value(i64 %268, !1187, !DIExpression(), !1188)
  %269 = mul nsw i64 %268, 100, !dbg !1193
  %270 = mul nuw nsw i64 %266, 70, !dbg !1195
  %271 = icmp slt i64 %269, %270, !dbg !1196
  br i1 %271, label %272, label %279, !dbg !1197

272:                                              ; preds = %264
  %273 = mul nuw nsw i64 %266, 40, !dbg !1198
  %274 = icmp slt i64 %269, %273, !dbg !1200
  br i1 %274, label %275, label %279, !dbg !1201

275:                                              ; preds = %272
  %276 = mul nuw nsw i64 %266, 15, !dbg !1202
  %277 = icmp sge i64 %269, %276, !dbg !1204
  %278 = zext i1 %277 to i32, !dbg !1188
  br label %279, !dbg !1188

279:                                              ; preds = %275, %272, %264
  %280 = phi i32 [ 2, %272 ], [ %278, %275 ], [ 3, %264 ], !dbg !1188
    #dbg_value(i32 %280, !1146, !DIExpression(), !1147)
  %281 = zext nneg i32 %265 to i64, !dbg !1205
  %282 = getelementptr inbounds nuw %struct.BloodProgressEntry, ptr @blood_progress, i64 %281, !dbg !1205
  %283 = getelementptr inbounds nuw i8, ptr %282, i64 4, !dbg !1207
  %284 = load i32, ptr %283, align 4, !dbg !1207
  %285 = icmp sgt i32 %280, %284, !dbg !1208
  br i1 %285, label %286, label %287, !dbg !1209

286:                                              ; preds = %279
  store i32 %280, ptr %283, align 4, !dbg !1210
  br label %287, !dbg !1211

287:                                              ; preds = %286, %279, %260, %253, %223, %218
  %288 = phi i32 [ %222, %218 ], [ 0, %260 ], [ 0, %223 ], [ 0, %253 ], [ %280, %286 ], [ %284, %279 ], !dbg !1212
    #dbg_value(i32 %288, !856, !DIExpression(), !882)
  %289 = getelementptr inbounds nuw i32, ptr @blood_logged_level, i64 %115, !dbg !1213
  %290 = load i32, ptr %289, align 4, !dbg !1213
  %291 = icmp eq i32 %288, %290, !dbg !1215
  br i1 %291, label %295, label %292, !dbg !1216

292:                                              ; preds = %287
  %293 = load i32, ptr addrspace(271) %137, align 4, !dbg !1217
  %294 = load i32, ptr addrspace(271) %142, align 4, !dbg !1219
  call void @Port_Dbg3(ptr noundef nonnull @.str.1, i32 noundef %116, i32 noundef %293, i32 noundef %294, i32 noundef %288) #12, !dbg !1220
  store i32 %288, ptr %289, align 4, !dbg !1221
  br label %295, !dbg !1222

295:                                              ; preds = %292, %287
  %296 = call i32 @Port_Fx_Enabled() #12, !dbg !1223
  %297 = icmp ne i32 %296, 0, !dbg !1225
  %298 = icmp ne i32 %288, 0
  %299 = and i1 %298, %297, !dbg !1226
  br i1 %299, label %300, label %1519, !dbg !1226

300:                                              ; preds = %295
  %301 = load i32, ptr addrspace(271) %135, align 4, !dbg !1227
    #dbg_value(i32 %301, !1228, !DIExpression(), !1241)
    #dbg_value(ptr poison, !1234, !DIExpression(), !1241)
    #dbg_value(ptr poison, !1235, !DIExpression(), !1241)
    #dbg_value(ptr poison, !1236, !DIExpression(), !1241)
  %302 = call ptr @Port_CharaName(i32 noundef %301) #12, !dbg !1243
    #dbg_value(ptr %302, !1237, !DIExpression(), !1241)
    #dbg_value(i32 172, !1238, !DIExpression(), !1241)
    #dbg_value(i32 22, !1239, !DIExpression(), !1241)
    #dbg_value(i32 28, !1240, !DIExpression(), !1241)
  %303 = icmp eq ptr %302, null, !dbg !1244
  br i1 %303, label %888, label %304, !dbg !1246

304:                                              ; preds = %300
    #dbg_value(i64 poison, !1247, !DIExpression(), !1260)
  %305 = load i8, ptr %302, align 1, !dbg !1264
  %306 = icmp eq i8 %305, 0, !dbg !1266
  br i1 %306, label %845, label %312, !dbg !1267

307:                                              ; preds = %312, %370, %366, %359, %355, %348, %344, %337, %333, %326, %322
    #dbg_value(i64 %314, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1260)
  %308 = add i64 %314, 1, !dbg !1268
    #dbg_value(i64 %308, !1254, !DIExpression(), !1260)
  %309 = getelementptr inbounds nuw i8, ptr %302, i64 %308, !dbg !1269
  %310 = load i8, ptr %309, align 1, !dbg !1269
  %311 = icmp eq i8 %310, 0, !dbg !1270
  br i1 %311, label %382, label %312, !dbg !1271, !llvm.loop !1272

312:                                              ; preds = %304, %307
  %313 = phi i8 [ %310, %307 ], [ %305, %304 ], !dbg !1275
  %314 = phi i64 [ %308, %307 ], [ 0, %304 ]
  %315 = getelementptr inbounds nuw i8, ptr %302, i64 %314, !dbg !1276
    #dbg_value(i64 %314, !1254, !DIExpression(), !1260)
    #dbg_value(i64 0, !1257, !DIExpression(), !1277)
  %316 = zext i8 %313 to i32, !dbg !1278
    #dbg_value(i32 %316, !1279, !DIExpression(), !1284)
  %317 = add i8 %313, -65, !dbg !1286
  %318 = icmp ult i8 %317, 26, !dbg !1286
  %319 = add nuw nsw i32 %316, 32, !dbg !1286
  %320 = select i1 %318, i32 %319, i32 %316, !dbg !1286
    #dbg_value(i32 90, !1279, !DIExpression(), !1287)
  %321 = icmp eq i32 %320, 122, !dbg !1289
  br i1 %321, label %322, label %307, !dbg !1290

322:                                              ; preds = %312
    #dbg_value(i64 1, !1257, !DIExpression(), !1277)
  %323 = getelementptr i8, ptr %315, i64 1, !dbg !1275
  %324 = load i8, ptr %323, align 1, !dbg !1275
  %325 = icmp eq i8 %324, 0, !dbg !1291
  br i1 %325, label %307, label %326, !dbg !1292

326:                                              ; preds = %322
  %327 = zext i8 %324 to i32, !dbg !1278
    #dbg_value(i32 %327, !1279, !DIExpression(), !1284)
  %328 = add i8 %324, -65, !dbg !1293
  %329 = icmp ult i8 %328, 26, !dbg !1293
  %330 = add nuw nsw i32 %327, 32, !dbg !1293
  %331 = select i1 %329, i32 %330, i32 %327, !dbg !1293
    #dbg_value(i32 97, !1279, !DIExpression(), !1287)
  %332 = icmp eq i32 %331, 97, !dbg !1289
  br i1 %332, label %333, label %307, !dbg !1294

333:                                              ; preds = %326
    #dbg_value(i64 2, !1257, !DIExpression(), !1277)
  %334 = getelementptr i8, ptr %315, i64 2, !dbg !1275
  %335 = load i8, ptr %334, align 1, !dbg !1275
  %336 = icmp eq i8 %335, 0, !dbg !1295
  br i1 %336, label %307, label %337, !dbg !1296

337:                                              ; preds = %333
  %338 = zext i8 %335 to i32, !dbg !1278
    #dbg_value(i32 %338, !1279, !DIExpression(), !1284)
  %339 = add i8 %335, -65, !dbg !1297
  %340 = icmp ult i8 %339, 26, !dbg !1297
  %341 = add nuw nsw i32 %338, 32, !dbg !1297
  %342 = select i1 %340, i32 %341, i32 %338, !dbg !1297
    #dbg_value(i32 114, !1279, !DIExpression(), !1287)
  %343 = icmp eq i32 %342, 114, !dbg !1289
  br i1 %343, label %344, label %307, !dbg !1298

344:                                              ; preds = %337
    #dbg_value(i64 3, !1257, !DIExpression(), !1277)
  %345 = getelementptr i8, ptr %315, i64 3, !dbg !1275
  %346 = load i8, ptr %345, align 1, !dbg !1275
  %347 = icmp eq i8 %346, 0, !dbg !1299
  br i1 %347, label %307, label %348, !dbg !1300

348:                                              ; preds = %344
  %349 = zext i8 %346 to i32, !dbg !1278
    #dbg_value(i32 %349, !1279, !DIExpression(), !1284)
  %350 = add i8 %346, -65, !dbg !1301
  %351 = icmp ult i8 %350, 26, !dbg !1301
  %352 = add nuw nsw i32 %349, 32, !dbg !1301
  %353 = select i1 %351, i32 %352, i32 %349, !dbg !1301
    #dbg_value(i32 98, !1279, !DIExpression(), !1287)
  %354 = icmp eq i32 %353, 98, !dbg !1289
  br i1 %354, label %355, label %307, !dbg !1302

355:                                              ; preds = %348
    #dbg_value(i64 4, !1257, !DIExpression(), !1277)
  %356 = getelementptr i8, ptr %315, i64 4, !dbg !1275
  %357 = load i8, ptr %356, align 1, !dbg !1275
  %358 = icmp eq i8 %357, 0, !dbg !1303
  br i1 %358, label %307, label %359, !dbg !1304

359:                                              ; preds = %355
  %360 = zext i8 %357 to i32, !dbg !1278
    #dbg_value(i32 %360, !1279, !DIExpression(), !1284)
  %361 = add i8 %357, -65, !dbg !1305
  %362 = icmp ult i8 %361, 26, !dbg !1305
  %363 = add nuw nsw i32 %360, 32, !dbg !1305
  %364 = select i1 %362, i32 %363, i32 %360, !dbg !1305
    #dbg_value(i32 111, !1279, !DIExpression(), !1287)
  %365 = icmp eq i32 %364, 111, !dbg !1289
  br i1 %365, label %366, label %307, !dbg !1306

366:                                              ; preds = %359
    #dbg_value(i64 5, !1257, !DIExpression(), !1277)
  %367 = getelementptr i8, ptr %315, i64 5, !dbg !1275
  %368 = load i8, ptr %367, align 1, !dbg !1275
  %369 = icmp eq i8 %368, 0, !dbg !1307
  br i1 %369, label %307, label %370, !dbg !1308

370:                                              ; preds = %366
  %371 = zext i8 %368 to i32, !dbg !1278
    #dbg_value(i32 %371, !1279, !DIExpression(), !1284)
  %372 = add i8 %368, -65, !dbg !1309
  %373 = icmp ult i8 %372, 26, !dbg !1309
  %374 = add nuw nsw i32 %371, 32, !dbg !1309
  %375 = select i1 %373, i32 %374, i32 %371, !dbg !1309
    #dbg_value(i32 110, !1279, !DIExpression(), !1287)
  %376 = icmp eq i32 %375, 110, !dbg !1289
  br i1 %376, label %888, label %307, !dbg !1310

377:                                              ; preds = %382, %440, %436, %429, %425, %418, %414, %407, %403, %396, %392
    #dbg_value(i64 %384, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1311)
  %378 = add i64 %384, 1, !dbg !1313
    #dbg_value(i64 %378, !1254, !DIExpression(), !1311)
  %379 = getelementptr inbounds nuw i8, ptr %302, i64 %378, !dbg !1314
  %380 = load i8, ptr %379, align 1, !dbg !1314
  %381 = icmp eq i8 %380, 0, !dbg !1315
  br i1 %381, label %452, label %382, !dbg !1316, !llvm.loop !1317

382:                                              ; preds = %307, %377
  %383 = phi i8 [ %380, %377 ], [ %305, %307 ], !dbg !1320
  %384 = phi i64 [ %378, %377 ], [ 0, %307 ]
  %385 = getelementptr inbounds nuw i8, ptr %302, i64 %384, !dbg !1321
    #dbg_value(i64 %384, !1254, !DIExpression(), !1311)
    #dbg_value(i64 0, !1257, !DIExpression(), !1322)
  %386 = zext i8 %383 to i32, !dbg !1323
    #dbg_value(i32 %386, !1279, !DIExpression(), !1324)
  %387 = add i8 %383, -65, !dbg !1326
  %388 = icmp ult i8 %387, 26, !dbg !1326
  %389 = add nuw nsw i32 %386, 32, !dbg !1326
  %390 = select i1 %388, i32 %389, i32 %386, !dbg !1326
    #dbg_value(i32 68, !1279, !DIExpression(), !1327)
  %391 = icmp eq i32 %390, 100, !dbg !1329
  br i1 %391, label %392, label %377, !dbg !1330

392:                                              ; preds = %382
    #dbg_value(i64 1, !1257, !DIExpression(), !1322)
  %393 = getelementptr i8, ptr %385, i64 1, !dbg !1320
  %394 = load i8, ptr %393, align 1, !dbg !1320
  %395 = icmp eq i8 %394, 0, !dbg !1331
  br i1 %395, label %377, label %396, !dbg !1332

396:                                              ; preds = %392
  %397 = zext i8 %394 to i32, !dbg !1323
    #dbg_value(i32 %397, !1279, !DIExpression(), !1324)
  %398 = add i8 %394, -65, !dbg !1333
  %399 = icmp ult i8 %398, 26, !dbg !1333
  %400 = add nuw nsw i32 %397, 32, !dbg !1333
  %401 = select i1 %399, i32 %400, i32 %397, !dbg !1333
    #dbg_value(i32 97, !1279, !DIExpression(), !1327)
  %402 = icmp eq i32 %401, 97, !dbg !1329
  br i1 %402, label %403, label %377, !dbg !1334

403:                                              ; preds = %396
    #dbg_value(i64 2, !1257, !DIExpression(), !1322)
  %404 = getelementptr i8, ptr %385, i64 2, !dbg !1320
  %405 = load i8, ptr %404, align 1, !dbg !1320
  %406 = icmp eq i8 %405, 0, !dbg !1335
  br i1 %406, label %377, label %407, !dbg !1336

407:                                              ; preds = %403
  %408 = zext i8 %405 to i32, !dbg !1323
    #dbg_value(i32 %408, !1279, !DIExpression(), !1324)
  %409 = add i8 %405, -65, !dbg !1337
  %410 = icmp ult i8 %409, 26, !dbg !1337
  %411 = add nuw nsw i32 %408, 32, !dbg !1337
  %412 = select i1 %410, i32 %411, i32 %408, !dbg !1337
    #dbg_value(i32 98, !1279, !DIExpression(), !1327)
  %413 = icmp eq i32 %412, 98, !dbg !1329
  br i1 %413, label %414, label %377, !dbg !1338

414:                                              ; preds = %407
    #dbg_value(i64 3, !1257, !DIExpression(), !1322)
  %415 = getelementptr i8, ptr %385, i64 3, !dbg !1320
  %416 = load i8, ptr %415, align 1, !dbg !1320
  %417 = icmp eq i8 %416, 0, !dbg !1339
  br i1 %417, label %377, label %418, !dbg !1340

418:                                              ; preds = %414
  %419 = zext i8 %416 to i32, !dbg !1323
    #dbg_value(i32 %419, !1279, !DIExpression(), !1324)
  %420 = add i8 %416, -65, !dbg !1341
  %421 = icmp ult i8 %420, 26, !dbg !1341
  %422 = add nuw nsw i32 %419, 32, !dbg !1341
  %423 = select i1 %421, i32 %422, i32 %419, !dbg !1341
    #dbg_value(i32 117, !1279, !DIExpression(), !1327)
  %424 = icmp eq i32 %423, 117, !dbg !1329
  br i1 %424, label %425, label %377, !dbg !1342

425:                                              ; preds = %418
    #dbg_value(i64 4, !1257, !DIExpression(), !1322)
  %426 = getelementptr i8, ptr %385, i64 4, !dbg !1320
  %427 = load i8, ptr %426, align 1, !dbg !1320
  %428 = icmp eq i8 %427, 0, !dbg !1343
  br i1 %428, label %377, label %429, !dbg !1344

429:                                              ; preds = %425
  %430 = zext i8 %427 to i32, !dbg !1323
    #dbg_value(i32 %430, !1279, !DIExpression(), !1324)
  %431 = add i8 %427, -65, !dbg !1345
  %432 = icmp ult i8 %431, 26, !dbg !1345
  %433 = add nuw nsw i32 %430, 32, !dbg !1345
  %434 = select i1 %432, i32 %433, i32 %430, !dbg !1345
    #dbg_value(i32 114, !1279, !DIExpression(), !1327)
  %435 = icmp eq i32 %434, 114, !dbg !1329
  br i1 %435, label %436, label %377, !dbg !1346

436:                                              ; preds = %429
    #dbg_value(i64 5, !1257, !DIExpression(), !1322)
  %437 = getelementptr i8, ptr %385, i64 5, !dbg !1320
  %438 = load i8, ptr %437, align 1, !dbg !1320
  %439 = icmp eq i8 %438, 0, !dbg !1347
  br i1 %439, label %377, label %440, !dbg !1348

440:                                              ; preds = %436
  %441 = zext i8 %438 to i32, !dbg !1323
    #dbg_value(i32 %441, !1279, !DIExpression(), !1324)
  %442 = add i8 %438, -65, !dbg !1349
  %443 = icmp ult i8 %442, 26, !dbg !1349
  %444 = add nuw nsw i32 %441, 32, !dbg !1349
  %445 = select i1 %443, i32 %444, i32 %441, !dbg !1349
    #dbg_value(i32 97, !1279, !DIExpression(), !1327)
  %446 = icmp eq i32 %445, 97, !dbg !1329
  br i1 %446, label %888, label %377, !dbg !1350

447:                                              ; preds = %452, %499, %495, %488, %484, %477, %473, %466, %462
    #dbg_value(i64 %454, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1351)
  %448 = add i64 %454, 1, !dbg !1353
    #dbg_value(i64 %448, !1254, !DIExpression(), !1351)
  %449 = getelementptr inbounds nuw i8, ptr %302, i64 %448, !dbg !1354
  %450 = load i8, ptr %449, align 1, !dbg !1354
  %451 = icmp eq i8 %450, 0, !dbg !1355
  br i1 %451, label %511, label %452, !dbg !1356, !llvm.loop !1357

452:                                              ; preds = %377, %447
  %453 = phi i8 [ %450, %447 ], [ %305, %377 ], !dbg !1360
  %454 = phi i64 [ %448, %447 ], [ 0, %377 ]
  %455 = getelementptr inbounds nuw i8, ptr %302, i64 %454, !dbg !1361
    #dbg_value(i64 %454, !1254, !DIExpression(), !1351)
    #dbg_value(i64 0, !1257, !DIExpression(), !1362)
  %456 = zext i8 %453 to i32, !dbg !1363
    #dbg_value(i32 %456, !1279, !DIExpression(), !1364)
  %457 = add i8 %453, -65, !dbg !1366
  %458 = icmp ult i8 %457, 26, !dbg !1366
  %459 = add nuw nsw i32 %456, 32, !dbg !1366
  %460 = select i1 %458, i32 %459, i32 %456, !dbg !1366
    #dbg_value(i32 71, !1279, !DIExpression(), !1367)
  %461 = icmp eq i32 %460, 103, !dbg !1369
  br i1 %461, label %462, label %447, !dbg !1370

462:                                              ; preds = %452
    #dbg_value(i64 1, !1257, !DIExpression(), !1362)
  %463 = getelementptr i8, ptr %455, i64 1, !dbg !1360
  %464 = load i8, ptr %463, align 1, !dbg !1360
  %465 = icmp eq i8 %464, 0, !dbg !1371
  br i1 %465, label %447, label %466, !dbg !1372

466:                                              ; preds = %462
  %467 = zext i8 %464 to i32, !dbg !1363
    #dbg_value(i32 %467, !1279, !DIExpression(), !1364)
  %468 = add i8 %464, -65, !dbg !1373
  %469 = icmp ult i8 %468, 26, !dbg !1373
  %470 = add nuw nsw i32 %467, 32, !dbg !1373
  %471 = select i1 %469, i32 %470, i32 %467, !dbg !1373
    #dbg_value(i32 105, !1279, !DIExpression(), !1367)
  %472 = icmp eq i32 %471, 105, !dbg !1369
  br i1 %472, label %473, label %447, !dbg !1374

473:                                              ; preds = %466
    #dbg_value(i64 2, !1257, !DIExpression(), !1362)
  %474 = getelementptr i8, ptr %455, i64 2, !dbg !1360
  %475 = load i8, ptr %474, align 1, !dbg !1360
  %476 = icmp eq i8 %475, 0, !dbg !1375
  br i1 %476, label %447, label %477, !dbg !1376

477:                                              ; preds = %473
  %478 = zext i8 %475 to i32, !dbg !1363
    #dbg_value(i32 %478, !1279, !DIExpression(), !1364)
  %479 = add i8 %475, -65, !dbg !1377
  %480 = icmp ult i8 %479, 26, !dbg !1377
  %481 = add nuw nsw i32 %478, 32, !dbg !1377
  %482 = select i1 %480, i32 %481, i32 %478, !dbg !1377
    #dbg_value(i32 110, !1279, !DIExpression(), !1367)
  %483 = icmp eq i32 %482, 110, !dbg !1369
  br i1 %483, label %484, label %447, !dbg !1378

484:                                              ; preds = %477
    #dbg_value(i64 3, !1257, !DIExpression(), !1362)
  %485 = getelementptr i8, ptr %455, i64 3, !dbg !1360
  %486 = load i8, ptr %485, align 1, !dbg !1360
  %487 = icmp eq i8 %486, 0, !dbg !1379
  br i1 %487, label %447, label %488, !dbg !1380

488:                                              ; preds = %484
  %489 = zext i8 %486 to i32, !dbg !1363
    #dbg_value(i32 %489, !1279, !DIExpression(), !1364)
  %490 = add i8 %486, -65, !dbg !1381
  %491 = icmp ult i8 %490, 26, !dbg !1381
  %492 = add nuw nsw i32 %489, 32, !dbg !1381
  %493 = select i1 %491, i32 %492, i32 %489, !dbg !1381
    #dbg_value(i32 121, !1279, !DIExpression(), !1367)
  %494 = icmp eq i32 %493, 121, !dbg !1369
  br i1 %494, label %495, label %447, !dbg !1382

495:                                              ; preds = %488
    #dbg_value(i64 4, !1257, !DIExpression(), !1362)
  %496 = getelementptr i8, ptr %455, i64 4, !dbg !1360
  %497 = load i8, ptr %496, align 1, !dbg !1360
  %498 = icmp eq i8 %497, 0, !dbg !1383
  br i1 %498, label %447, label %499, !dbg !1384

499:                                              ; preds = %495
  %500 = zext i8 %497 to i32, !dbg !1363
    #dbg_value(i32 %500, !1279, !DIExpression(), !1364)
  %501 = add i8 %497, -65, !dbg !1385
  %502 = icmp ult i8 %501, 26, !dbg !1385
  %503 = add nuw nsw i32 %500, 32, !dbg !1385
  %504 = select i1 %502, i32 %503, i32 %500, !dbg !1385
    #dbg_value(i32 117, !1279, !DIExpression(), !1367)
  %505 = icmp eq i32 %504, 117, !dbg !1369
  br i1 %505, label %888, label %447, !dbg !1386

506:                                              ; preds = %511, %558, %554, %547, %543, %536, %532, %525, %521
    #dbg_value(i64 %513, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1387)
  %507 = add i64 %513, 1, !dbg !1389
    #dbg_value(i64 %507, !1254, !DIExpression(), !1387)
  %508 = getelementptr inbounds nuw i8, ptr %302, i64 %507, !dbg !1390
  %509 = load i8, ptr %508, align 1, !dbg !1390
  %510 = icmp eq i8 %509, 0, !dbg !1391
  br i1 %510, label %570, label %511, !dbg !1392, !llvm.loop !1393

511:                                              ; preds = %447, %506
  %512 = phi i8 [ %509, %506 ], [ %305, %447 ], !dbg !1396
  %513 = phi i64 [ %507, %506 ], [ 0, %447 ]
  %514 = getelementptr inbounds nuw i8, ptr %302, i64 %513, !dbg !1397
    #dbg_value(i64 %513, !1254, !DIExpression(), !1387)
    #dbg_value(i64 0, !1257, !DIExpression(), !1398)
  %515 = zext i8 %512 to i32, !dbg !1399
    #dbg_value(i32 %515, !1279, !DIExpression(), !1400)
  %516 = add i8 %512, -65, !dbg !1402
  %517 = icmp ult i8 %516, 26, !dbg !1402
  %518 = add nuw nsw i32 %515, 32, !dbg !1402
  %519 = select i1 %517, i32 %518, i32 %515, !dbg !1402
    #dbg_value(i32 71, !1279, !DIExpression(), !1403)
  %520 = icmp eq i32 %519, 103, !dbg !1405
  br i1 %520, label %521, label %506, !dbg !1406

521:                                              ; preds = %511
    #dbg_value(i64 1, !1257, !DIExpression(), !1398)
  %522 = getelementptr i8, ptr %514, i64 1, !dbg !1396
  %523 = load i8, ptr %522, align 1, !dbg !1396
  %524 = icmp eq i8 %523, 0, !dbg !1407
  br i1 %524, label %506, label %525, !dbg !1408

525:                                              ; preds = %521
  %526 = zext i8 %523 to i32, !dbg !1399
    #dbg_value(i32 %526, !1279, !DIExpression(), !1400)
  %527 = add i8 %523, -65, !dbg !1409
  %528 = icmp ult i8 %527, 26, !dbg !1409
  %529 = add nuw nsw i32 %526, 32, !dbg !1409
  %530 = select i1 %528, i32 %529, i32 %526, !dbg !1409
    #dbg_value(i32 117, !1279, !DIExpression(), !1403)
  %531 = icmp eq i32 %530, 117, !dbg !1405
  br i1 %531, label %532, label %506, !dbg !1410

532:                                              ; preds = %525
    #dbg_value(i64 2, !1257, !DIExpression(), !1398)
  %533 = getelementptr i8, ptr %514, i64 2, !dbg !1396
  %534 = load i8, ptr %533, align 1, !dbg !1396
  %535 = icmp eq i8 %534, 0, !dbg !1411
  br i1 %535, label %506, label %536, !dbg !1412

536:                                              ; preds = %532
  %537 = zext i8 %534 to i32, !dbg !1399
    #dbg_value(i32 %537, !1279, !DIExpression(), !1400)
  %538 = add i8 %534, -65, !dbg !1413
  %539 = icmp ult i8 %538, 26, !dbg !1413
  %540 = add nuw nsw i32 %537, 32, !dbg !1413
  %541 = select i1 %539, i32 %540, i32 %537, !dbg !1413
    #dbg_value(i32 108, !1279, !DIExpression(), !1403)
  %542 = icmp eq i32 %541, 108, !dbg !1405
  br i1 %542, label %543, label %506, !dbg !1414

543:                                              ; preds = %536
    #dbg_value(i64 3, !1257, !DIExpression(), !1398)
  %544 = getelementptr i8, ptr %514, i64 3, !dbg !1396
  %545 = load i8, ptr %544, align 1, !dbg !1396
  %546 = icmp eq i8 %545, 0, !dbg !1415
  br i1 %546, label %506, label %547, !dbg !1416

547:                                              ; preds = %543
  %548 = zext i8 %545 to i32, !dbg !1399
    #dbg_value(i32 %548, !1279, !DIExpression(), !1400)
  %549 = add i8 %545, -65, !dbg !1417
  %550 = icmp ult i8 %549, 26, !dbg !1417
  %551 = add nuw nsw i32 %548, 32, !dbg !1417
  %552 = select i1 %550, i32 %551, i32 %548, !dbg !1417
    #dbg_value(i32 100, !1279, !DIExpression(), !1403)
  %553 = icmp eq i32 %552, 100, !dbg !1405
  br i1 %553, label %554, label %506, !dbg !1418

554:                                              ; preds = %547
    #dbg_value(i64 4, !1257, !DIExpression(), !1398)
  %555 = getelementptr i8, ptr %514, i64 4, !dbg !1396
  %556 = load i8, ptr %555, align 1, !dbg !1396
  %557 = icmp eq i8 %556, 0, !dbg !1419
  br i1 %557, label %506, label %558, !dbg !1420

558:                                              ; preds = %554
  %559 = zext i8 %556 to i32, !dbg !1399
    #dbg_value(i32 %559, !1279, !DIExpression(), !1400)
  %560 = add i8 %556, -65, !dbg !1421
  %561 = icmp ult i8 %560, 26, !dbg !1421
  %562 = add nuw nsw i32 %559, 32, !dbg !1421
  %563 = select i1 %561, i32 %562, i32 %559, !dbg !1421
    #dbg_value(i32 111, !1279, !DIExpression(), !1403)
  %564 = icmp eq i32 %563, 111, !dbg !1405
  br i1 %564, label %888, label %506, !dbg !1422

565:                                              ; preds = %570, %580, %584, %591, %595, %602, %606, %613, %617, %624, %628
    #dbg_value(i64 %572, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1423)
  %566 = add i64 %572, 1, !dbg !1425
    #dbg_value(i64 %566, !1254, !DIExpression(), !1423)
  %567 = getelementptr inbounds nuw i8, ptr %302, i64 %566, !dbg !1426
  %568 = load i8, ptr %567, align 1, !dbg !1426
  %569 = icmp eq i8 %568, 0, !dbg !1427
  br i1 %569, label %640, label %570, !dbg !1428, !llvm.loop !1429

570:                                              ; preds = %506, %565
  %571 = phi i8 [ %568, %565 ], [ %305, %506 ], !dbg !1432
  %572 = phi i64 [ %566, %565 ], [ 0, %506 ]
  %573 = getelementptr inbounds nuw i8, ptr %302, i64 %572, !dbg !1433
    #dbg_value(i64 %572, !1254, !DIExpression(), !1423)
    #dbg_value(i64 0, !1257, !DIExpression(), !1434)
  %574 = zext i8 %571 to i32, !dbg !1435
    #dbg_value(i32 %574, !1279, !DIExpression(), !1436)
  %575 = add i8 %571, -65, !dbg !1438
  %576 = icmp ult i8 %575, 26, !dbg !1438
  %577 = add nuw nsw i32 %574, 32, !dbg !1438
  %578 = select i1 %576, i32 %577, i32 %574, !dbg !1438
    #dbg_value(i32 67, !1279, !DIExpression(), !1439)
  %579 = icmp eq i32 %578, 99, !dbg !1441
  br i1 %579, label %580, label %565, !dbg !1442

580:                                              ; preds = %570
    #dbg_value(i64 1, !1257, !DIExpression(), !1434)
  %581 = getelementptr i8, ptr %573, i64 1, !dbg !1432
  %582 = load i8, ptr %581, align 1, !dbg !1432
  %583 = icmp eq i8 %582, 0, !dbg !1443
  br i1 %583, label %565, label %584, !dbg !1444

584:                                              ; preds = %580
  %585 = zext i8 %582 to i32, !dbg !1435
    #dbg_value(i32 %585, !1279, !DIExpression(), !1436)
  %586 = add i8 %582, -65, !dbg !1445
  %587 = icmp ult i8 %586, 26, !dbg !1445
  %588 = add nuw nsw i32 %585, 32, !dbg !1445
  %589 = select i1 %587, i32 %588, i32 %585, !dbg !1445
    #dbg_value(i32 111, !1279, !DIExpression(), !1439)
  %590 = icmp eq i32 %589, 111, !dbg !1441
  br i1 %590, label %591, label %565, !dbg !1446

591:                                              ; preds = %584
    #dbg_value(i64 2, !1257, !DIExpression(), !1434)
  %592 = getelementptr i8, ptr %573, i64 2, !dbg !1432
  %593 = load i8, ptr %592, align 1, !dbg !1432
  %594 = icmp eq i8 %593, 0, !dbg !1447
  br i1 %594, label %565, label %595, !dbg !1448

595:                                              ; preds = %591
  %596 = zext i8 %593 to i32, !dbg !1435
    #dbg_value(i32 %596, !1279, !DIExpression(), !1436)
  %597 = add i8 %593, -65, !dbg !1449
  %598 = icmp ult i8 %597, 26, !dbg !1449
  %599 = add nuw nsw i32 %596, 32, !dbg !1449
  %600 = select i1 %598, i32 %599, i32 %596, !dbg !1449
    #dbg_value(i32 111, !1279, !DIExpression(), !1439)
  %601 = icmp eq i32 %600, 111, !dbg !1441
  br i1 %601, label %602, label %565, !dbg !1450

602:                                              ; preds = %595
    #dbg_value(i64 3, !1257, !DIExpression(), !1434)
  %603 = getelementptr i8, ptr %573, i64 3, !dbg !1432
  %604 = load i8, ptr %603, align 1, !dbg !1432
  %605 = icmp eq i8 %604, 0, !dbg !1451
  br i1 %605, label %565, label %606, !dbg !1452

606:                                              ; preds = %602
  %607 = zext i8 %604 to i32, !dbg !1435
    #dbg_value(i32 %607, !1279, !DIExpression(), !1436)
  %608 = add i8 %604, -65, !dbg !1453
  %609 = icmp ult i8 %608, 26, !dbg !1453
  %610 = add nuw nsw i32 %607, 32, !dbg !1453
  %611 = select i1 %609, i32 %610, i32 %607, !dbg !1453
    #dbg_value(i32 108, !1279, !DIExpression(), !1439)
  %612 = icmp eq i32 %611, 108, !dbg !1441
  br i1 %612, label %613, label %565, !dbg !1454

613:                                              ; preds = %606
    #dbg_value(i64 4, !1257, !DIExpression(), !1434)
  %614 = getelementptr i8, ptr %573, i64 4, !dbg !1432
  %615 = load i8, ptr %614, align 1, !dbg !1432
  %616 = icmp eq i8 %615, 0, !dbg !1455
  br i1 %616, label %565, label %617, !dbg !1456

617:                                              ; preds = %613
  %618 = zext i8 %615 to i32, !dbg !1435
    #dbg_value(i32 %618, !1279, !DIExpression(), !1436)
  %619 = add i8 %615, -65, !dbg !1457
  %620 = icmp ult i8 %619, 26, !dbg !1457
  %621 = add nuw nsw i32 %618, 32, !dbg !1457
  %622 = select i1 %620, i32 %621, i32 %618, !dbg !1457
    #dbg_value(i32 101, !1279, !DIExpression(), !1439)
  %623 = icmp eq i32 %622, 101, !dbg !1441
  br i1 %623, label %624, label %565, !dbg !1458

624:                                              ; preds = %617
    #dbg_value(i64 5, !1257, !DIExpression(), !1434)
  %625 = getelementptr i8, ptr %573, i64 5, !dbg !1432
  %626 = load i8, ptr %625, align 1, !dbg !1432
  %627 = icmp eq i8 %626, 0, !dbg !1459
  br i1 %627, label %565, label %628, !dbg !1460

628:                                              ; preds = %624
  %629 = zext i8 %626 to i32, !dbg !1435
    #dbg_value(i32 %629, !1279, !DIExpression(), !1436)
  %630 = add i8 %626, -65, !dbg !1461
  %631 = icmp ult i8 %630, 26, !dbg !1461
  %632 = add nuw nsw i32 %629, 32, !dbg !1461
  %633 = select i1 %631, i32 %632, i32 %629, !dbg !1461
    #dbg_value(i32 114, !1279, !DIExpression(), !1439)
  %634 = icmp eq i32 %633, 114, !dbg !1441
  br i1 %634, label %888, label %565, !dbg !1462

635:                                              ; preds = %640, %650, %654, %661, %665, %672, %676, %683, %687
    #dbg_value(i64 %642, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1463)
  %636 = add i64 %642, 1, !dbg !1466
    #dbg_value(i64 %636, !1254, !DIExpression(), !1463)
  %637 = getelementptr inbounds nuw i8, ptr %302, i64 %636, !dbg !1467
  %638 = load i8, ptr %637, align 1, !dbg !1467
  %639 = icmp eq i8 %638, 0, !dbg !1468
  br i1 %639, label %699, label %640, !dbg !1469, !llvm.loop !1470

640:                                              ; preds = %565, %635
  %641 = phi i8 [ %638, %635 ], [ %305, %565 ], !dbg !1473
  %642 = phi i64 [ %636, %635 ], [ 0, %565 ]
  %643 = getelementptr inbounds nuw i8, ptr %302, i64 %642, !dbg !1474
    #dbg_value(i64 %642, !1254, !DIExpression(), !1463)
    #dbg_value(i64 0, !1257, !DIExpression(), !1475)
  %644 = zext i8 %641 to i32, !dbg !1476
    #dbg_value(i32 %644, !1279, !DIExpression(), !1477)
  %645 = add i8 %641, -65, !dbg !1479
  %646 = icmp ult i8 %645, 26, !dbg !1479
  %647 = add nuw nsw i32 %644, 32, !dbg !1479
  %648 = select i1 %646, i32 %647, i32 %644, !dbg !1479
    #dbg_value(i32 74, !1279, !DIExpression(), !1480)
  %649 = icmp eq i32 %648, 106, !dbg !1482
  br i1 %649, label %650, label %635, !dbg !1483

650:                                              ; preds = %640
    #dbg_value(i64 1, !1257, !DIExpression(), !1475)
  %651 = getelementptr i8, ptr %643, i64 1, !dbg !1473
  %652 = load i8, ptr %651, align 1, !dbg !1473
  %653 = icmp eq i8 %652, 0, !dbg !1484
  br i1 %653, label %635, label %654, !dbg !1485

654:                                              ; preds = %650
  %655 = zext i8 %652 to i32, !dbg !1476
    #dbg_value(i32 %655, !1279, !DIExpression(), !1477)
  %656 = add i8 %652, -65, !dbg !1486
  %657 = icmp ult i8 %656, 26, !dbg !1486
  %658 = add nuw nsw i32 %655, 32, !dbg !1486
  %659 = select i1 %657, i32 %658, i32 %655, !dbg !1486
    #dbg_value(i32 101, !1279, !DIExpression(), !1480)
  %660 = icmp eq i32 %659, 101, !dbg !1482
  br i1 %660, label %661, label %635, !dbg !1487

661:                                              ; preds = %654
    #dbg_value(i64 2, !1257, !DIExpression(), !1475)
  %662 = getelementptr i8, ptr %643, i64 2, !dbg !1473
  %663 = load i8, ptr %662, align 1, !dbg !1473
  %664 = icmp eq i8 %663, 0, !dbg !1488
  br i1 %664, label %635, label %665, !dbg !1489

665:                                              ; preds = %661
  %666 = zext i8 %663 to i32, !dbg !1476
    #dbg_value(i32 %666, !1279, !DIExpression(), !1477)
  %667 = add i8 %663, -65, !dbg !1490
  %668 = icmp ult i8 %667, 26, !dbg !1490
  %669 = add nuw nsw i32 %666, 32, !dbg !1490
  %670 = select i1 %668, i32 %669, i32 %666, !dbg !1490
    #dbg_value(i32 105, !1279, !DIExpression(), !1480)
  %671 = icmp eq i32 %670, 105, !dbg !1482
  br i1 %671, label %672, label %635, !dbg !1491

672:                                              ; preds = %665
    #dbg_value(i64 3, !1257, !DIExpression(), !1475)
  %673 = getelementptr i8, ptr %643, i64 3, !dbg !1473
  %674 = load i8, ptr %673, align 1, !dbg !1473
  %675 = icmp eq i8 %674, 0, !dbg !1492
  br i1 %675, label %635, label %676, !dbg !1493

676:                                              ; preds = %672
  %677 = zext i8 %674 to i32, !dbg !1476
    #dbg_value(i32 %677, !1279, !DIExpression(), !1477)
  %678 = add i8 %674, -65, !dbg !1494
  %679 = icmp ult i8 %678, 26, !dbg !1494
  %680 = add nuw nsw i32 %677, 32, !dbg !1494
  %681 = select i1 %679, i32 %680, i32 %677, !dbg !1494
    #dbg_value(i32 99, !1279, !DIExpression(), !1480)
  %682 = icmp eq i32 %681, 99, !dbg !1482
  br i1 %682, label %683, label %635, !dbg !1495

683:                                              ; preds = %676
    #dbg_value(i64 4, !1257, !DIExpression(), !1475)
  %684 = getelementptr i8, ptr %643, i64 4, !dbg !1473
  %685 = load i8, ptr %684, align 1, !dbg !1473
  %686 = icmp eq i8 %685, 0, !dbg !1496
  br i1 %686, label %635, label %687, !dbg !1497

687:                                              ; preds = %683
  %688 = zext i8 %685 to i32, !dbg !1476
    #dbg_value(i32 %688, !1279, !DIExpression(), !1477)
  %689 = add i8 %685, -65, !dbg !1498
  %690 = icmp ult i8 %689, 26, !dbg !1498
  %691 = add nuw nsw i32 %688, 32, !dbg !1498
  %692 = select i1 %690, i32 %691, i32 %688, !dbg !1498
    #dbg_value(i32 101, !1279, !DIExpression(), !1480)
  %693 = icmp eq i32 %692, 101, !dbg !1482
  br i1 %693, label %888, label %635, !dbg !1499

694:                                              ; preds = %699, %709, %713, %720, %724, %731, %735, %742, %746, %753, %757
    #dbg_value(i64 %701, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1500)
  %695 = add i64 %701, 1, !dbg !1503
    #dbg_value(i64 %695, !1254, !DIExpression(), !1500)
  %696 = getelementptr inbounds nuw i8, ptr %302, i64 %695, !dbg !1504
  %697 = load i8, ptr %696, align 1, !dbg !1504
  %698 = icmp eq i8 %697, 0, !dbg !1505
  br i1 %698, label %769, label %699, !dbg !1506, !llvm.loop !1507

699:                                              ; preds = %635, %694
  %700 = phi i8 [ %697, %694 ], [ %305, %635 ], !dbg !1510
  %701 = phi i64 [ %695, %694 ], [ 0, %635 ]
  %702 = getelementptr inbounds nuw i8, ptr %302, i64 %701, !dbg !1511
    #dbg_value(i64 %701, !1254, !DIExpression(), !1500)
    #dbg_value(i64 0, !1257, !DIExpression(), !1512)
  %703 = zext i8 %700 to i32, !dbg !1513
    #dbg_value(i32 %703, !1279, !DIExpression(), !1514)
  %704 = add i8 %700, -65, !dbg !1516
  %705 = icmp ult i8 %704, 26, !dbg !1516
  %706 = add nuw nsw i32 %703, 32, !dbg !1516
  %707 = select i1 %705, i32 %706, i32 %703, !dbg !1516
    #dbg_value(i32 66, !1279, !DIExpression(), !1517)
  %708 = icmp eq i32 %707, 98, !dbg !1519
  br i1 %708, label %709, label %694, !dbg !1520

709:                                              ; preds = %699
    #dbg_value(i64 1, !1257, !DIExpression(), !1512)
  %710 = getelementptr i8, ptr %702, i64 1, !dbg !1510
  %711 = load i8, ptr %710, align 1, !dbg !1510
  %712 = icmp eq i8 %711, 0, !dbg !1521
  br i1 %712, label %694, label %713, !dbg !1522

713:                                              ; preds = %709
  %714 = zext i8 %711 to i32, !dbg !1513
    #dbg_value(i32 %714, !1279, !DIExpression(), !1514)
  %715 = add i8 %711, -65, !dbg !1523
  %716 = icmp ult i8 %715, 26, !dbg !1523
  %717 = add nuw nsw i32 %714, 32, !dbg !1523
  %718 = select i1 %716, i32 %717, i32 %714, !dbg !1523
    #dbg_value(i32 117, !1279, !DIExpression(), !1517)
  %719 = icmp eq i32 %718, 117, !dbg !1519
  br i1 %719, label %720, label %694, !dbg !1524

720:                                              ; preds = %713
    #dbg_value(i64 2, !1257, !DIExpression(), !1512)
  %721 = getelementptr i8, ptr %702, i64 2, !dbg !1510
  %722 = load i8, ptr %721, align 1, !dbg !1510
  %723 = icmp eq i8 %722, 0, !dbg !1525
  br i1 %723, label %694, label %724, !dbg !1526

724:                                              ; preds = %720
  %725 = zext i8 %722 to i32, !dbg !1513
    #dbg_value(i32 %725, !1279, !DIExpression(), !1514)
  %726 = add i8 %722, -65, !dbg !1527
  %727 = icmp ult i8 %726, 26, !dbg !1527
  %728 = add nuw nsw i32 %725, 32, !dbg !1527
  %729 = select i1 %727, i32 %728, i32 %725, !dbg !1527
    #dbg_value(i32 114, !1279, !DIExpression(), !1517)
  %730 = icmp eq i32 %729, 114, !dbg !1519
  br i1 %730, label %731, label %694, !dbg !1528

731:                                              ; preds = %724
    #dbg_value(i64 3, !1257, !DIExpression(), !1512)
  %732 = getelementptr i8, ptr %702, i64 3, !dbg !1510
  %733 = load i8, ptr %732, align 1, !dbg !1510
  %734 = icmp eq i8 %733, 0, !dbg !1529
  br i1 %734, label %694, label %735, !dbg !1530

735:                                              ; preds = %731
  %736 = zext i8 %733 to i32, !dbg !1513
    #dbg_value(i32 %736, !1279, !DIExpression(), !1514)
  %737 = add i8 %733, -65, !dbg !1531
  %738 = icmp ult i8 %737, 26, !dbg !1531
  %739 = add nuw nsw i32 %736, 32, !dbg !1531
  %740 = select i1 %738, i32 %739, i32 %736, !dbg !1531
    #dbg_value(i32 116, !1279, !DIExpression(), !1517)
  %741 = icmp eq i32 %740, 116, !dbg !1519
  br i1 %741, label %742, label %694, !dbg !1532

742:                                              ; preds = %735
    #dbg_value(i64 4, !1257, !DIExpression(), !1512)
  %743 = getelementptr i8, ptr %702, i64 4, !dbg !1510
  %744 = load i8, ptr %743, align 1, !dbg !1510
  %745 = icmp eq i8 %744, 0, !dbg !1533
  br i1 %745, label %694, label %746, !dbg !1534

746:                                              ; preds = %742
  %747 = zext i8 %744 to i32, !dbg !1513
    #dbg_value(i32 %747, !1279, !DIExpression(), !1514)
  %748 = add i8 %744, -65, !dbg !1535
  %749 = icmp ult i8 %748, 26, !dbg !1535
  %750 = add nuw nsw i32 %747, 32, !dbg !1535
  %751 = select i1 %749, i32 %750, i32 %747, !dbg !1535
    #dbg_value(i32 101, !1279, !DIExpression(), !1517)
  %752 = icmp eq i32 %751, 101, !dbg !1519
  br i1 %752, label %753, label %694, !dbg !1536

753:                                              ; preds = %746
    #dbg_value(i64 5, !1257, !DIExpression(), !1512)
  %754 = getelementptr i8, ptr %702, i64 5, !dbg !1510
  %755 = load i8, ptr %754, align 1, !dbg !1510
  %756 = icmp eq i8 %755, 0, !dbg !1537
  br i1 %756, label %694, label %757, !dbg !1538

757:                                              ; preds = %753
  %758 = zext i8 %755 to i32, !dbg !1513
    #dbg_value(i32 %758, !1279, !DIExpression(), !1514)
  %759 = add i8 %755, -65, !dbg !1539
  %760 = icmp ult i8 %759, 26, !dbg !1539
  %761 = add nuw nsw i32 %758, 32, !dbg !1539
  %762 = select i1 %760, i32 %761, i32 %758, !dbg !1539
    #dbg_value(i32 114, !1279, !DIExpression(), !1517)
  %763 = icmp eq i32 %762, 114, !dbg !1519
  br i1 %763, label %888, label %694, !dbg !1540

764:                                              ; preds = %769, %779, %783, %790, %794, %801, %805, %812, %816, %823, %827, %834, %838
    #dbg_value(i64 %771, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1541)
  %765 = add i64 %771, 1, !dbg !1544
    #dbg_value(i64 %765, !1254, !DIExpression(), !1541)
  %766 = getelementptr inbounds nuw i8, ptr %302, i64 %765, !dbg !1545
  %767 = load i8, ptr %766, align 1, !dbg !1545
  %768 = icmp eq i8 %767, 0, !dbg !1546
  br i1 %768, label %845, label %769, !dbg !1547, !llvm.loop !1548

769:                                              ; preds = %694, %764
  %770 = phi i8 [ %767, %764 ], [ %305, %694 ], !dbg !1551
  %771 = phi i64 [ %765, %764 ], [ 0, %694 ]
  %772 = getelementptr inbounds nuw i8, ptr %302, i64 %771, !dbg !1552
    #dbg_value(i64 %771, !1254, !DIExpression(), !1541)
    #dbg_value(i64 0, !1257, !DIExpression(), !1553)
  %773 = zext i8 %770 to i32, !dbg !1554
    #dbg_value(i32 %773, !1279, !DIExpression(), !1555)
  %774 = add i8 %770, -65, !dbg !1557
  %775 = icmp ult i8 %774, 26, !dbg !1557
  %776 = add nuw nsw i32 %773, 32, !dbg !1557
  %777 = select i1 %775, i32 %776, i32 %773, !dbg !1557
    #dbg_value(i32 74, !1279, !DIExpression(), !1558)
  %778 = icmp eq i32 %777, 106, !dbg !1560
  br i1 %778, label %779, label %764, !dbg !1561

779:                                              ; preds = %769
    #dbg_value(i64 1, !1257, !DIExpression(), !1553)
  %780 = getelementptr i8, ptr %772, i64 1, !dbg !1551
  %781 = load i8, ptr %780, align 1, !dbg !1551
  %782 = icmp eq i8 %781, 0, !dbg !1562
  br i1 %782, label %764, label %783, !dbg !1563

783:                                              ; preds = %779
  %784 = zext i8 %781 to i32, !dbg !1554
    #dbg_value(i32 %784, !1279, !DIExpression(), !1555)
  %785 = add i8 %781, -65, !dbg !1564
  %786 = icmp ult i8 %785, 26, !dbg !1564
  %787 = add nuw nsw i32 %784, 32, !dbg !1564
  %788 = select i1 %786, i32 %787, i32 %784, !dbg !1564
    #dbg_value(i32 97, !1279, !DIExpression(), !1558)
  %789 = icmp eq i32 %788, 97, !dbg !1560
  br i1 %789, label %790, label %764, !dbg !1565

790:                                              ; preds = %783
    #dbg_value(i64 2, !1257, !DIExpression(), !1553)
  %791 = getelementptr i8, ptr %772, i64 2, !dbg !1551
  %792 = load i8, ptr %791, align 1, !dbg !1551
  %793 = icmp eq i8 %792, 0, !dbg !1566
  br i1 %793, label %764, label %794, !dbg !1567

794:                                              ; preds = %790
  %795 = zext i8 %792 to i32, !dbg !1554
    #dbg_value(i32 %795, !1279, !DIExpression(), !1555)
  %796 = add i8 %792, -65, !dbg !1568
  %797 = icmp ult i8 %796, 26, !dbg !1568
  %798 = add nuw nsw i32 %795, 32, !dbg !1568
  %799 = select i1 %797, i32 %798, i32 %795, !dbg !1568
    #dbg_value(i32 110, !1279, !DIExpression(), !1558)
  %800 = icmp eq i32 %799, 110, !dbg !1560
  br i1 %800, label %801, label %764, !dbg !1569

801:                                              ; preds = %794
    #dbg_value(i64 3, !1257, !DIExpression(), !1553)
  %802 = getelementptr i8, ptr %772, i64 3, !dbg !1551
  %803 = load i8, ptr %802, align 1, !dbg !1551
  %804 = icmp eq i8 %803, 0, !dbg !1570
  br i1 %804, label %764, label %805, !dbg !1571

805:                                              ; preds = %801
  %806 = zext i8 %803 to i32, !dbg !1554
    #dbg_value(i32 %806, !1279, !DIExpression(), !1555)
  %807 = add i8 %803, -65, !dbg !1572
  %808 = icmp ult i8 %807, 26, !dbg !1572
  %809 = add nuw nsw i32 %806, 32, !dbg !1572
  %810 = select i1 %808, i32 %809, i32 %806, !dbg !1572
    #dbg_value(i32 101, !1279, !DIExpression(), !1558)
  %811 = icmp eq i32 %810, 101, !dbg !1560
  br i1 %811, label %812, label %764, !dbg !1573

812:                                              ; preds = %805
    #dbg_value(i64 4, !1257, !DIExpression(), !1553)
  %813 = getelementptr i8, ptr %772, i64 4, !dbg !1551
  %814 = load i8, ptr %813, align 1, !dbg !1551
  %815 = icmp eq i8 %814, 0, !dbg !1574
  br i1 %815, label %764, label %816, !dbg !1575

816:                                              ; preds = %812
  %817 = zext i8 %814 to i32, !dbg !1554
    #dbg_value(i32 %817, !1279, !DIExpression(), !1555)
  %818 = add i8 %814, -65, !dbg !1576
  %819 = icmp ult i8 %818, 26, !dbg !1576
  %820 = add nuw nsw i32 %817, 32, !dbg !1576
  %821 = select i1 %819, i32 %820, i32 %817, !dbg !1576
    #dbg_value(i32 109, !1279, !DIExpression(), !1558)
  %822 = icmp eq i32 %821, 109, !dbg !1560
  br i1 %822, label %823, label %764, !dbg !1577

823:                                              ; preds = %816
    #dbg_value(i64 5, !1257, !DIExpression(), !1553)
  %824 = getelementptr i8, ptr %772, i64 5, !dbg !1551
  %825 = load i8, ptr %824, align 1, !dbg !1551
  %826 = icmp eq i8 %825, 0, !dbg !1578
  br i1 %826, label %764, label %827, !dbg !1579

827:                                              ; preds = %823
  %828 = zext i8 %825 to i32, !dbg !1554
    #dbg_value(i32 %828, !1279, !DIExpression(), !1555)
  %829 = add i8 %825, -65, !dbg !1580
  %830 = icmp ult i8 %829, 26, !dbg !1580
  %831 = add nuw nsw i32 %828, 32, !dbg !1580
  %832 = select i1 %830, i32 %831, i32 %828, !dbg !1580
    #dbg_value(i32 98, !1279, !DIExpression(), !1558)
  %833 = icmp eq i32 %832, 98, !dbg !1560
  br i1 %833, label %834, label %764, !dbg !1581

834:                                              ; preds = %827
    #dbg_value(i64 6, !1257, !DIExpression(), !1553)
  %835 = getelementptr i8, ptr %772, i64 6, !dbg !1551
  %836 = load i8, ptr %835, align 1, !dbg !1551
  %837 = icmp eq i8 %836, 0, !dbg !1582
  br i1 %837, label %764, label %838, !dbg !1583

838:                                              ; preds = %834
  %839 = zext i8 %836 to i32, !dbg !1554
    #dbg_value(i32 %839, !1279, !DIExpression(), !1555)
  %840 = add i8 %836, -65, !dbg !1584
  %841 = icmp ult i8 %840, 26, !dbg !1584
  %842 = add nuw nsw i32 %839, 32, !dbg !1584
  %843 = select i1 %841, i32 %842, i32 %839, !dbg !1584
    #dbg_value(i32 97, !1279, !DIExpression(), !1558)
  %844 = icmp eq i32 %843, 97, !dbg !1560
  br i1 %844, label %888, label %764, !dbg !1585

845:                                              ; preds = %764, %304
  %846 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.2) #14, !dbg !1586
  %847 = icmp eq i32 %846, 0, !dbg !1588
  br i1 %847, label %848, label %887, !dbg !1589

848:                                              ; preds = %845
  %849 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.3) #14, !dbg !1590
  %850 = icmp eq i32 %849, 0, !dbg !1591
  br i1 %850, label %851, label %887, !dbg !1592

851:                                              ; preds = %848
  %852 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.56) #14, !dbg !1593
  %853 = icmp eq i32 %852, 0, !dbg !1594
  br i1 %853, label %854, label %887, !dbg !1595

854:                                              ; preds = %851
  %855 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.57) #14, !dbg !1596
  %856 = icmp eq i32 %855, 0, !dbg !1597
  br i1 %856, label %857, label %887, !dbg !1598

857:                                              ; preds = %854
  %858 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.58) #14, !dbg !1599
  %859 = icmp eq i32 %858, 0, !dbg !1600
  br i1 %859, label %860, label %887, !dbg !1601

860:                                              ; preds = %857
  %861 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.59) #14, !dbg !1602
  %862 = icmp eq i32 %861, 0, !dbg !1603
  br i1 %862, label %863, label %887, !dbg !1604

863:                                              ; preds = %860
  %864 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.60) #14, !dbg !1605
  %865 = icmp eq i32 %864, 0, !dbg !1606
  br i1 %865, label %866, label %887, !dbg !1607

866:                                              ; preds = %863
  %867 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.61) #14, !dbg !1608
  %868 = icmp eq i32 %867, 0, !dbg !1609
  br i1 %868, label %869, label %887, !dbg !1610

869:                                              ; preds = %866
  %870 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.62) #14, !dbg !1611
  %871 = icmp eq i32 %870, 0, !dbg !1612
  br i1 %871, label %872, label %887, !dbg !1613

872:                                              ; preds = %869
  %873 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.63) #14, !dbg !1614
  %874 = icmp eq i32 %873, 0, !dbg !1615
  br i1 %874, label %875, label %887, !dbg !1616

875:                                              ; preds = %872
  %876 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.64) #14, !dbg !1617
  %877 = icmp eq i32 %876, 0, !dbg !1618
  br i1 %877, label %878, label %887, !dbg !1619

878:                                              ; preds = %875
  %879 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.65) #14, !dbg !1620
  %880 = icmp eq i32 %879, 0, !dbg !1621
  br i1 %880, label %881, label %887, !dbg !1622

881:                                              ; preds = %878
  %882 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.66) #14, !dbg !1623
  %883 = icmp eq i32 %882, 0, !dbg !1624
  br i1 %883, label %884, label %887, !dbg !1625

884:                                              ; preds = %881
  %885 = call fastcc i32 @blood_has(ptr noundef nonnull %302, ptr noundef nonnull @.str.67) #14, !dbg !1626
  %886 = icmp eq i32 %885, 0, !dbg !1627
  br i1 %886, label %888, label %887, !dbg !1628

887:                                              ; preds = %884, %881, %878, %875, %872, %869, %866, %863, %860, %857, %854, %851, %848, %845
    #dbg_value(i32 176, !1238, !DIExpression(), !1241)
    #dbg_value(i32 64, !1239, !DIExpression(), !1241)
    #dbg_value(i32 202, !1240, !DIExpression(), !1241)
  br label %888, !dbg !1629

888:                                              ; preds = %370, %440, %499, %558, %628, %687, %757, %838, %300, %884, %887
  %889 = phi i32 [ 172, %300 ], [ 198, %558 ], [ 124, %838 ], [ 255, %687 ], [ 176, %887 ], [ 172, %884 ], [ 62, %757 ], [ 198, %440 ], [ 198, %628 ], [ 198, %499 ], [ 198, %370 ], !dbg !1241
  %890 = phi i32 [ 22, %300 ], [ 126, %558 ], [ 44, %838 ], [ 92, %687 ], [ 64, %887 ], [ 22, %884 ], [ 96, %757 ], [ 126, %440 ], [ 126, %628 ], [ 126, %499 ], [ 126, %370 ], !dbg !1241
  %891 = phi i32 [ 28, %300 ], [ 226, %558 ], [ 158, %838 ], [ 176, %687 ], [ 202, %887 ], [ 28, %884 ], [ 204, %757 ], [ 226, %440 ], [ 226, %628 ], [ 226, %499 ], [ 226, %370 ], !dbg !1241
    #dbg_value(i32 %891, !1240, !DIExpression(), !1241)
    #dbg_value(i32 %890, !1239, !DIExpression(), !1241)
    #dbg_value(i32 %889, !1238, !DIExpression(), !1241)
    #dbg_value(i32 %889, !858, !DIExpression(), !882)
    #dbg_value(i32 %890, !860, !DIExpression(), !882)
    #dbg_value(i32 %891, !859, !DIExpression(), !882)
  %892 = load i32, ptr addrspace(271) %135, align 4, !dbg !1631
  %893 = call ptr @Port_CharaName(i32 noundef %892) #12, !dbg !1632
    #dbg_value(ptr addrspace(271) poison, !873, !DIExpression(), !1633)
    #dbg_value(i32 0, !876, !DIExpression(), !1633)
    #dbg_value(ptr %893, !1252, !DIExpression(), !1634)
    #dbg_value(ptr @.str.2, !1253, !DIExpression(), !1634)
    #dbg_value(i64 poison, !1247, !DIExpression(), !1634)
  %894 = icmp eq ptr %893, null, !dbg !1637
  br i1 %894, label %1486, label %895, !dbg !1638

895:                                              ; preds = %888
  %896 = load i8, ptr %893, align 1, !dbg !1639
  %897 = icmp eq i8 %896, 0, !dbg !1640
  br i1 %897, label %1486, label %903, !dbg !1641

898:                                              ; preds = %903, %913, %917, %924, %928, %935, %939, %946, %950, %957, %961, %968, %972
    #dbg_value(i64 %905, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1634)
  %899 = add i64 %905, 1, !dbg !1642
    #dbg_value(i64 %899, !1254, !DIExpression(), !1634)
  %900 = getelementptr inbounds nuw i8, ptr %893, i64 %899, !dbg !1643
  %901 = load i8, ptr %900, align 1, !dbg !1643
  %902 = icmp eq i8 %901, 0, !dbg !1644
  br i1 %902, label %979, label %903, !dbg !1645, !llvm.loop !1646

903:                                              ; preds = %895, %898
  %904 = phi i8 [ %901, %898 ], [ %896, %895 ], !dbg !1649
  %905 = phi i64 [ %899, %898 ], [ 0, %895 ]
  %906 = getelementptr inbounds nuw i8, ptr %893, i64 %905, !dbg !1650
    #dbg_value(i64 %905, !1254, !DIExpression(), !1634)
    #dbg_value(i64 0, !1257, !DIExpression(), !1651)
  %907 = zext i8 %904 to i32, !dbg !1652
    #dbg_value(i32 %907, !1279, !DIExpression(), !1653)
  %908 = add i8 %904, -65, !dbg !1655
  %909 = icmp ult i8 %908, 26, !dbg !1655
  %910 = add nuw nsw i32 %907, 32, !dbg !1655
  %911 = select i1 %909, i32 %910, i32 %907, !dbg !1655
    #dbg_value(i32 80, !1279, !DIExpression(), !1656)
  %912 = icmp eq i32 %911, 112, !dbg !1658
  br i1 %912, label %913, label %898, !dbg !1659

913:                                              ; preds = %903
    #dbg_value(i64 1, !1257, !DIExpression(), !1651)
  %914 = getelementptr i8, ptr %906, i64 1, !dbg !1649
  %915 = load i8, ptr %914, align 1, !dbg !1649
  %916 = icmp eq i8 %915, 0, !dbg !1660
  br i1 %916, label %898, label %917, !dbg !1661

917:                                              ; preds = %913
  %918 = zext i8 %915 to i32, !dbg !1652
    #dbg_value(i32 %918, !1279, !DIExpression(), !1653)
  %919 = add i8 %915, -65, !dbg !1662
  %920 = icmp ult i8 %919, 26, !dbg !1662
  %921 = add nuw nsw i32 %918, 32, !dbg !1662
  %922 = select i1 %920, i32 %921, i32 %918, !dbg !1662
    #dbg_value(i32 105, !1279, !DIExpression(), !1656)
  %923 = icmp eq i32 %922, 105, !dbg !1658
  br i1 %923, label %924, label %898, !dbg !1663

924:                                              ; preds = %917
    #dbg_value(i64 2, !1257, !DIExpression(), !1651)
  %925 = getelementptr i8, ptr %906, i64 2, !dbg !1649
  %926 = load i8, ptr %925, align 1, !dbg !1649
  %927 = icmp eq i8 %926, 0, !dbg !1664
  br i1 %927, label %898, label %928, !dbg !1665

928:                                              ; preds = %924
  %929 = zext i8 %926 to i32, !dbg !1652
    #dbg_value(i32 %929, !1279, !DIExpression(), !1653)
  %930 = add i8 %926, -65, !dbg !1666
  %931 = icmp ult i8 %930, 26, !dbg !1666
  %932 = add nuw nsw i32 %929, 32, !dbg !1666
  %933 = select i1 %931, i32 %932, i32 %929, !dbg !1666
    #dbg_value(i32 99, !1279, !DIExpression(), !1656)
  %934 = icmp eq i32 %933, 99, !dbg !1658
  br i1 %934, label %935, label %898, !dbg !1667

935:                                              ; preds = %928
    #dbg_value(i64 3, !1257, !DIExpression(), !1651)
  %936 = getelementptr i8, ptr %906, i64 3, !dbg !1649
  %937 = load i8, ptr %936, align 1, !dbg !1649
  %938 = icmp eq i8 %937, 0, !dbg !1668
  br i1 %938, label %898, label %939, !dbg !1669

939:                                              ; preds = %935
  %940 = zext i8 %937 to i32, !dbg !1652
    #dbg_value(i32 %940, !1279, !DIExpression(), !1653)
  %941 = add i8 %937, -65, !dbg !1670
  %942 = icmp ult i8 %941, 26, !dbg !1670
  %943 = add nuw nsw i32 %940, 32, !dbg !1670
  %944 = select i1 %942, i32 %943, i32 %940, !dbg !1670
    #dbg_value(i32 99, !1279, !DIExpression(), !1656)
  %945 = icmp eq i32 %944, 99, !dbg !1658
  br i1 %945, label %946, label %898, !dbg !1671

946:                                              ; preds = %939
    #dbg_value(i64 4, !1257, !DIExpression(), !1651)
  %947 = getelementptr i8, ptr %906, i64 4, !dbg !1649
  %948 = load i8, ptr %947, align 1, !dbg !1649
  %949 = icmp eq i8 %948, 0, !dbg !1672
  br i1 %949, label %898, label %950, !dbg !1673

950:                                              ; preds = %946
  %951 = zext i8 %948 to i32, !dbg !1652
    #dbg_value(i32 %951, !1279, !DIExpression(), !1653)
  %952 = add i8 %948, -65, !dbg !1674
  %953 = icmp ult i8 %952, 26, !dbg !1674
  %954 = add nuw nsw i32 %951, 32, !dbg !1674
  %955 = select i1 %953, i32 %954, i32 %951, !dbg !1674
    #dbg_value(i32 111, !1279, !DIExpression(), !1656)
  %956 = icmp eq i32 %955, 111, !dbg !1658
  br i1 %956, label %957, label %898, !dbg !1675

957:                                              ; preds = %950
    #dbg_value(i64 5, !1257, !DIExpression(), !1651)
  %958 = getelementptr i8, ptr %906, i64 5, !dbg !1649
  %959 = load i8, ptr %958, align 1, !dbg !1649
  %960 = icmp eq i8 %959, 0, !dbg !1676
  br i1 %960, label %898, label %961, !dbg !1677

961:                                              ; preds = %957
  %962 = zext i8 %959 to i32, !dbg !1652
    #dbg_value(i32 %962, !1279, !DIExpression(), !1653)
  %963 = add i8 %959, -65, !dbg !1678
  %964 = icmp ult i8 %963, 26, !dbg !1678
  %965 = add nuw nsw i32 %962, 32, !dbg !1678
  %966 = select i1 %964, i32 %965, i32 %962, !dbg !1678
    #dbg_value(i32 108, !1279, !DIExpression(), !1656)
  %967 = icmp eq i32 %966, 108, !dbg !1658
  br i1 %967, label %968, label %898, !dbg !1679

968:                                              ; preds = %961
    #dbg_value(i64 6, !1257, !DIExpression(), !1651)
  %969 = getelementptr i8, ptr %906, i64 6, !dbg !1649
  %970 = load i8, ptr %969, align 1, !dbg !1649
  %971 = icmp eq i8 %970, 0, !dbg !1680
  br i1 %971, label %898, label %972, !dbg !1681

972:                                              ; preds = %968
  %973 = zext i8 %970 to i32, !dbg !1652
    #dbg_value(i32 %973, !1279, !DIExpression(), !1653)
  %974 = add i8 %970, -65, !dbg !1682
  %975 = icmp ult i8 %974, 26, !dbg !1682
  %976 = add nuw nsw i32 %973, 32, !dbg !1682
  %977 = select i1 %975, i32 %976, i32 %973, !dbg !1682
    #dbg_value(i32 111, !1279, !DIExpression(), !1656)
  %978 = icmp eq i32 %977, 111, !dbg !1658
  br i1 %978, label %1063, label %898, !dbg !1683

979:                                              ; preds = %898
  %980 = load i8, ptr %893, align 1, !dbg !1684
    #dbg_value(ptr %893, !1252, !DIExpression(), !1686)
    #dbg_value(ptr @.str.3, !1253, !DIExpression(), !1686)
    #dbg_value(i64 poison, !1247, !DIExpression(), !1686)
  %981 = icmp eq i8 %980, 0, !dbg !1687
  br i1 %981, label %1486, label %987, !dbg !1688

982:                                              ; preds = %987, %997, %1001, %1008, %1012, %1019, %1023, %1030, %1034, %1041, %1045, %1052, %1056
    #dbg_value(i64 %989, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1686)
  %983 = add i64 %989, 1, !dbg !1689
    #dbg_value(i64 %983, !1254, !DIExpression(), !1686)
  %984 = getelementptr inbounds nuw i8, ptr %893, i64 %983, !dbg !1690
  %985 = load i8, ptr %984, align 1, !dbg !1690
  %986 = icmp eq i8 %985, 0, !dbg !1691
  br i1 %986, label %1063, label %987, !dbg !1692, !llvm.loop !1693

987:                                              ; preds = %979, %982
  %988 = phi i8 [ %985, %982 ], [ %980, %979 ], !dbg !1696
  %989 = phi i64 [ %983, %982 ], [ 0, %979 ]
  %990 = getelementptr inbounds nuw i8, ptr %893, i64 %989, !dbg !1697
    #dbg_value(i64 %989, !1254, !DIExpression(), !1686)
    #dbg_value(i64 0, !1257, !DIExpression(), !1698)
  %991 = zext i8 %988 to i32, !dbg !1699
    #dbg_value(i32 %991, !1279, !DIExpression(), !1700)
  %992 = add i8 %988, -65, !dbg !1702
  %993 = icmp ult i8 %992, 26, !dbg !1702
  %994 = add nuw nsw i32 %991, 32, !dbg !1702
  %995 = select i1 %993, i32 %994, i32 %991, !dbg !1702
    #dbg_value(i32 80, !1279, !DIExpression(), !1703)
  %996 = icmp eq i32 %995, 112, !dbg !1705
  br i1 %996, label %997, label %982, !dbg !1706

997:                                              ; preds = %987
    #dbg_value(i64 1, !1257, !DIExpression(), !1698)
  %998 = getelementptr i8, ptr %990, i64 1, !dbg !1696
  %999 = load i8, ptr %998, align 1, !dbg !1696
  %1000 = icmp eq i8 %999, 0, !dbg !1707
  br i1 %1000, label %982, label %1001, !dbg !1708

1001:                                             ; preds = %997
  %1002 = zext i8 %999 to i32, !dbg !1699
    #dbg_value(i32 %1002, !1279, !DIExpression(), !1700)
  %1003 = add i8 %999, -65, !dbg !1709
  %1004 = icmp ult i8 %1003, 26, !dbg !1709
  %1005 = add nuw nsw i32 %1002, 32, !dbg !1709
  %1006 = select i1 %1004, i32 %1005, i32 %1002, !dbg !1709
    #dbg_value(i32 105, !1279, !DIExpression(), !1703)
  %1007 = icmp eq i32 %1006, 105, !dbg !1705
  br i1 %1007, label %1008, label %982, !dbg !1710

1008:                                             ; preds = %1001
    #dbg_value(i64 2, !1257, !DIExpression(), !1698)
  %1009 = getelementptr i8, ptr %990, i64 2, !dbg !1696
  %1010 = load i8, ptr %1009, align 1, !dbg !1696
  %1011 = icmp eq i8 %1010, 0, !dbg !1711
  br i1 %1011, label %982, label %1012, !dbg !1712

1012:                                             ; preds = %1008
  %1013 = zext i8 %1010 to i32, !dbg !1699
    #dbg_value(i32 %1013, !1279, !DIExpression(), !1700)
  %1014 = add i8 %1010, -65, !dbg !1713
  %1015 = icmp ult i8 %1014, 26, !dbg !1713
  %1016 = add nuw nsw i32 %1013, 32, !dbg !1713
  %1017 = select i1 %1015, i32 %1016, i32 %1013, !dbg !1713
    #dbg_value(i32 99, !1279, !DIExpression(), !1703)
  %1018 = icmp eq i32 %1017, 99, !dbg !1705
  br i1 %1018, label %1019, label %982, !dbg !1714

1019:                                             ; preds = %1012
    #dbg_value(i64 3, !1257, !DIExpression(), !1698)
  %1020 = getelementptr i8, ptr %990, i64 3, !dbg !1696
  %1021 = load i8, ptr %1020, align 1, !dbg !1696
  %1022 = icmp eq i8 %1021, 0, !dbg !1715
  br i1 %1022, label %982, label %1023, !dbg !1716

1023:                                             ; preds = %1019
  %1024 = zext i8 %1021 to i32, !dbg !1699
    #dbg_value(i32 %1024, !1279, !DIExpression(), !1700)
  %1025 = add i8 %1021, -65, !dbg !1717
  %1026 = icmp ult i8 %1025, 26, !dbg !1717
  %1027 = add nuw nsw i32 %1024, 32, !dbg !1717
  %1028 = select i1 %1026, i32 %1027, i32 %1024, !dbg !1717
    #dbg_value(i32 99, !1279, !DIExpression(), !1703)
  %1029 = icmp eq i32 %1028, 99, !dbg !1705
  br i1 %1029, label %1030, label %982, !dbg !1718

1030:                                             ; preds = %1023
    #dbg_value(i64 4, !1257, !DIExpression(), !1698)
  %1031 = getelementptr i8, ptr %990, i64 4, !dbg !1696
  %1032 = load i8, ptr %1031, align 1, !dbg !1696
  %1033 = icmp eq i8 %1032, 0, !dbg !1719
  br i1 %1033, label %982, label %1034, !dbg !1720

1034:                                             ; preds = %1030
  %1035 = zext i8 %1032 to i32, !dbg !1699
    #dbg_value(i32 %1035, !1279, !DIExpression(), !1700)
  %1036 = add i8 %1032, -65, !dbg !1721
  %1037 = icmp ult i8 %1036, 26, !dbg !1721
  %1038 = add nuw nsw i32 %1035, 32, !dbg !1721
  %1039 = select i1 %1037, i32 %1038, i32 %1035, !dbg !1721
    #dbg_value(i32 111, !1279, !DIExpression(), !1703)
  %1040 = icmp eq i32 %1039, 111, !dbg !1705
  br i1 %1040, label %1041, label %982, !dbg !1722

1041:                                             ; preds = %1034
    #dbg_value(i64 5, !1257, !DIExpression(), !1698)
  %1042 = getelementptr i8, ptr %990, i64 5, !dbg !1696
  %1043 = load i8, ptr %1042, align 1, !dbg !1696
  %1044 = icmp eq i8 %1043, 0, !dbg !1723
  br i1 %1044, label %982, label %1045, !dbg !1724

1045:                                             ; preds = %1041
  %1046 = zext i8 %1043 to i32, !dbg !1699
    #dbg_value(i32 %1046, !1279, !DIExpression(), !1700)
  %1047 = add i8 %1043, -65, !dbg !1725
  %1048 = icmp ult i8 %1047, 26, !dbg !1725
  %1049 = add nuw nsw i32 %1046, 32, !dbg !1725
  %1050 = select i1 %1048, i32 %1049, i32 %1046, !dbg !1725
    #dbg_value(i32 114, !1279, !DIExpression(), !1703)
  %1051 = icmp eq i32 %1050, 114, !dbg !1705
  br i1 %1051, label %1052, label %982, !dbg !1726

1052:                                             ; preds = %1045
    #dbg_value(i64 6, !1257, !DIExpression(), !1698)
  %1053 = getelementptr i8, ptr %990, i64 6, !dbg !1696
  %1054 = load i8, ptr %1053, align 1, !dbg !1696
  %1055 = icmp eq i8 %1054, 0, !dbg !1727
  br i1 %1055, label %982, label %1056, !dbg !1728

1056:                                             ; preds = %1052
  %1057 = zext i8 %1054 to i32, !dbg !1699
    #dbg_value(i32 %1057, !1279, !DIExpression(), !1700)
  %1058 = add i8 %1054, -65, !dbg !1729
  %1059 = icmp ult i8 %1058, 26, !dbg !1729
  %1060 = add nuw nsw i32 %1057, 32, !dbg !1729
  %1061 = select i1 %1059, i32 %1060, i32 %1057, !dbg !1729
    #dbg_value(i32 111, !1279, !DIExpression(), !1703)
  %1062 = icmp eq i32 %1061, 111, !dbg !1705
  br i1 %1062, label %1063, label %982, !dbg !1730

1063:                                             ; preds = %972, %982, %1056
  %1064 = phi i32 [ 1, %1056 ], [ 0, %982 ], [ 1, %972 ]
  %1065 = load i8, ptr %893, align 1, !dbg !1731
    #dbg_value(i32 %1064, !876, !DIExpression(), !1633)
    #dbg_value(ptr %893, !1252, !DIExpression(), !1734)
    #dbg_value(ptr poison, !1253, !DIExpression(), !1734)
    #dbg_value(i64 poison, !1247, !DIExpression(), !1734)
  %1066 = icmp eq i8 %1065, 0, !dbg !1735
  br i1 %1066, label %1483, label %1072, !dbg !1736

1067:                                             ; preds = %1072, %1082, %1086, %1093, %1097, %1104, %1108, %1115, %1119, %1126, %1130
    #dbg_value(i64 %1074, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1734)
  %1068 = add i64 %1074, 1, !dbg !1737
    #dbg_value(i64 %1068, !1254, !DIExpression(), !1734)
  %1069 = getelementptr inbounds nuw i8, ptr %893, i64 %1068, !dbg !1738
  %1070 = load i8, ptr %1069, align 1, !dbg !1738
  %1071 = icmp eq i8 %1070, 0, !dbg !1739
  br i1 %1071, label %1137, label %1072, !dbg !1740, !llvm.loop !1741

1072:                                             ; preds = %1063, %1067
  %1073 = phi i8 [ %1070, %1067 ], [ %1065, %1063 ], !dbg !1744
  %1074 = phi i64 [ %1068, %1067 ], [ 0, %1063 ]
  %1075 = getelementptr inbounds nuw i8, ptr %893, i64 %1074, !dbg !1745
    #dbg_value(i64 %1074, !1254, !DIExpression(), !1734)
    #dbg_value(i64 0, !1257, !DIExpression(), !1746)
  %1076 = zext i8 %1073 to i32, !dbg !1747
    #dbg_value(i32 %1076, !1279, !DIExpression(), !1748)
  %1077 = add i8 %1073, -65, !dbg !1750
  %1078 = icmp ult i8 %1077, 26, !dbg !1750
  %1079 = add nuw nsw i32 %1076, 32, !dbg !1750
  %1080 = select i1 %1078, i32 %1079, i32 %1076, !dbg !1750
    #dbg_value(i32 82, !1279, !DIExpression(), !1751)
  %1081 = icmp eq i32 %1080, 114, !dbg !1753
  br i1 %1081, label %1082, label %1067, !dbg !1754

1082:                                             ; preds = %1072
    #dbg_value(i64 1, !1257, !DIExpression(), !1746)
  %1083 = getelementptr i8, ptr %1075, i64 1, !dbg !1744
  %1084 = load i8, ptr %1083, align 1, !dbg !1744
  %1085 = icmp eq i8 %1084, 0, !dbg !1755
  br i1 %1085, label %1067, label %1086, !dbg !1756

1086:                                             ; preds = %1082
  %1087 = zext i8 %1084 to i32, !dbg !1747
    #dbg_value(i32 %1087, !1279, !DIExpression(), !1748)
  %1088 = add i8 %1084, -65, !dbg !1757
  %1089 = icmp ult i8 %1088, 26, !dbg !1757
  %1090 = add nuw nsw i32 %1087, 32, !dbg !1757
  %1091 = select i1 %1089, i32 %1090, i32 %1087, !dbg !1757
    #dbg_value(i32 97, !1279, !DIExpression(), !1751)
  %1092 = icmp eq i32 %1091, 97, !dbg !1753
  br i1 %1092, label %1093, label %1067, !dbg !1758

1093:                                             ; preds = %1086
    #dbg_value(i64 2, !1257, !DIExpression(), !1746)
  %1094 = getelementptr i8, ptr %1075, i64 2, !dbg !1744
  %1095 = load i8, ptr %1094, align 1, !dbg !1744
  %1096 = icmp eq i8 %1095, 0, !dbg !1759
  br i1 %1096, label %1067, label %1097, !dbg !1760

1097:                                             ; preds = %1093
  %1098 = zext i8 %1095 to i32, !dbg !1747
    #dbg_value(i32 %1098, !1279, !DIExpression(), !1748)
  %1099 = add i8 %1095, -65, !dbg !1761
  %1100 = icmp ult i8 %1099, 26, !dbg !1761
  %1101 = add nuw nsw i32 %1098, 32, !dbg !1761
  %1102 = select i1 %1100, i32 %1101, i32 %1098, !dbg !1761
    #dbg_value(i32 100, !1279, !DIExpression(), !1751)
  %1103 = icmp eq i32 %1102, 100, !dbg !1753
  br i1 %1103, label %1104, label %1067, !dbg !1762

1104:                                             ; preds = %1097
    #dbg_value(i64 3, !1257, !DIExpression(), !1746)
  %1105 = getelementptr i8, ptr %1075, i64 3, !dbg !1744
  %1106 = load i8, ptr %1105, align 1, !dbg !1744
  %1107 = icmp eq i8 %1106, 0, !dbg !1763
  br i1 %1107, label %1067, label %1108, !dbg !1764

1108:                                             ; preds = %1104
  %1109 = zext i8 %1106 to i32, !dbg !1747
    #dbg_value(i32 %1109, !1279, !DIExpression(), !1748)
  %1110 = add i8 %1106, -65, !dbg !1765
  %1111 = icmp ult i8 %1110, 26, !dbg !1765
  %1112 = add nuw nsw i32 %1109, 32, !dbg !1765
  %1113 = select i1 %1111, i32 %1112, i32 %1109, !dbg !1765
    #dbg_value(i32 105, !1279, !DIExpression(), !1751)
  %1114 = icmp eq i32 %1113, 105, !dbg !1753
  br i1 %1114, label %1115, label %1067, !dbg !1766

1115:                                             ; preds = %1108
    #dbg_value(i64 4, !1257, !DIExpression(), !1746)
  %1116 = getelementptr i8, ptr %1075, i64 4, !dbg !1744
  %1117 = load i8, ptr %1116, align 1, !dbg !1744
  %1118 = icmp eq i8 %1117, 0, !dbg !1767
  br i1 %1118, label %1067, label %1119, !dbg !1768

1119:                                             ; preds = %1115
  %1120 = zext i8 %1117 to i32, !dbg !1747
    #dbg_value(i32 %1120, !1279, !DIExpression(), !1748)
  %1121 = add i8 %1117, -65, !dbg !1769
  %1122 = icmp ult i8 %1121, 26, !dbg !1769
  %1123 = add nuw nsw i32 %1120, 32, !dbg !1769
  %1124 = select i1 %1122, i32 %1123, i32 %1120, !dbg !1769
    #dbg_value(i32 116, !1279, !DIExpression(), !1751)
  %1125 = icmp eq i32 %1124, 116, !dbg !1753
  br i1 %1125, label %1126, label %1067, !dbg !1770

1126:                                             ; preds = %1119
    #dbg_value(i64 5, !1257, !DIExpression(), !1746)
  %1127 = getelementptr i8, ptr %1075, i64 5, !dbg !1744
  %1128 = load i8, ptr %1127, align 1, !dbg !1744
  %1129 = icmp eq i8 %1128, 0, !dbg !1771
  br i1 %1129, label %1067, label %1130, !dbg !1772

1130:                                             ; preds = %1126
  %1131 = zext i8 %1128 to i32, !dbg !1747
    #dbg_value(i32 %1131, !1279, !DIExpression(), !1748)
  %1132 = add i8 %1128, -65, !dbg !1773
  %1133 = icmp ult i8 %1132, 26, !dbg !1773
  %1134 = add nuw nsw i32 %1131, 32, !dbg !1773
  %1135 = select i1 %1133, i32 %1134, i32 %1131, !dbg !1773
    #dbg_value(i32 122, !1279, !DIExpression(), !1751)
  %1136 = icmp eq i32 %1135, 122, !dbg !1753
  br i1 %1136, label %1137, label %1067, !dbg !1774

1137:                                             ; preds = %1067, %1130
  %1138 = phi i32 [ 2, %1130 ], [ %1064, %1067 ]
  %1139 = load i8, ptr %893, align 1, !dbg !1775
    #dbg_value(i32 %1138, !876, !DIExpression(), !1633)
    #dbg_value(ptr %893, !1252, !DIExpression(), !1778)
    #dbg_value(ptr poison, !1253, !DIExpression(), !1778)
    #dbg_value(i64 poison, !1247, !DIExpression(), !1778)
  %1140 = icmp eq i8 %1139, 0, !dbg !1779
  br i1 %1140, label %1483, label %1146, !dbg !1780

1141:                                             ; preds = %1146, %1156, %1160, %1167, %1171, %1178, %1182
    #dbg_value(i64 %1148, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1778)
  %1142 = add i64 %1148, 1, !dbg !1781
    #dbg_value(i64 %1142, !1254, !DIExpression(), !1778)
  %1143 = getelementptr inbounds nuw i8, ptr %893, i64 %1142, !dbg !1782
  %1144 = load i8, ptr %1143, align 1, !dbg !1782
  %1145 = icmp eq i8 %1144, 0, !dbg !1783
  br i1 %1145, label %1189, label %1146, !dbg !1784, !llvm.loop !1785

1146:                                             ; preds = %1137, %1141
  %1147 = phi i8 [ %1144, %1141 ], [ %1139, %1137 ], !dbg !1788
  %1148 = phi i64 [ %1142, %1141 ], [ 0, %1137 ]
  %1149 = getelementptr inbounds nuw i8, ptr %893, i64 %1148, !dbg !1789
    #dbg_value(i64 %1148, !1254, !DIExpression(), !1778)
    #dbg_value(i64 0, !1257, !DIExpression(), !1790)
  %1150 = zext i8 %1147 to i32, !dbg !1791
    #dbg_value(i32 %1150, !1279, !DIExpression(), !1792)
  %1151 = add i8 %1147, -65, !dbg !1794
  %1152 = icmp ult i8 %1151, 26, !dbg !1794
  %1153 = add nuw nsw i32 %1150, 32, !dbg !1794
  %1154 = select i1 %1152, i32 %1153, i32 %1150, !dbg !1794
    #dbg_value(i32 71, !1279, !DIExpression(), !1795)
  %1155 = icmp eq i32 %1154, 103, !dbg !1797
  br i1 %1155, label %1156, label %1141, !dbg !1798

1156:                                             ; preds = %1146
    #dbg_value(i64 1, !1257, !DIExpression(), !1790)
  %1157 = getelementptr i8, ptr %1149, i64 1, !dbg !1788
  %1158 = load i8, ptr %1157, align 1, !dbg !1788
  %1159 = icmp eq i8 %1158, 0, !dbg !1799
  br i1 %1159, label %1141, label %1160, !dbg !1800

1160:                                             ; preds = %1156
  %1161 = zext i8 %1158 to i32, !dbg !1791
    #dbg_value(i32 %1161, !1279, !DIExpression(), !1792)
  %1162 = add i8 %1158, -65, !dbg !1801
  %1163 = icmp ult i8 %1162, 26, !dbg !1801
  %1164 = add nuw nsw i32 %1161, 32, !dbg !1801
  %1165 = select i1 %1163, i32 %1164, i32 %1161, !dbg !1801
    #dbg_value(i32 111, !1279, !DIExpression(), !1795)
  %1166 = icmp eq i32 %1165, 111, !dbg !1797
  br i1 %1166, label %1167, label %1141, !dbg !1802

1167:                                             ; preds = %1160
    #dbg_value(i64 2, !1257, !DIExpression(), !1790)
  %1168 = getelementptr i8, ptr %1149, i64 2, !dbg !1788
  %1169 = load i8, ptr %1168, align 1, !dbg !1788
  %1170 = icmp eq i8 %1169, 0, !dbg !1803
  br i1 %1170, label %1141, label %1171, !dbg !1804

1171:                                             ; preds = %1167
  %1172 = zext i8 %1169 to i32, !dbg !1791
    #dbg_value(i32 %1172, !1279, !DIExpression(), !1792)
  %1173 = add i8 %1169, -65, !dbg !1805
  %1174 = icmp ult i8 %1173, 26, !dbg !1805
  %1175 = add nuw nsw i32 %1172, 32, !dbg !1805
  %1176 = select i1 %1174, i32 %1175, i32 %1172, !dbg !1805
    #dbg_value(i32 107, !1279, !DIExpression(), !1795)
  %1177 = icmp eq i32 %1176, 107, !dbg !1797
  br i1 %1177, label %1178, label %1141, !dbg !1806

1178:                                             ; preds = %1171
    #dbg_value(i64 3, !1257, !DIExpression(), !1790)
  %1179 = getelementptr i8, ptr %1149, i64 3, !dbg !1788
  %1180 = load i8, ptr %1179, align 1, !dbg !1788
  %1181 = icmp eq i8 %1180, 0, !dbg !1807
  br i1 %1181, label %1141, label %1182, !dbg !1808

1182:                                             ; preds = %1178
  %1183 = zext i8 %1180 to i32, !dbg !1791
    #dbg_value(i32 %1183, !1279, !DIExpression(), !1792)
  %1184 = add i8 %1180, -65, !dbg !1809
  %1185 = icmp ult i8 %1184, 26, !dbg !1809
  %1186 = add nuw nsw i32 %1183, 32, !dbg !1809
  %1187 = select i1 %1185, i32 %1186, i32 %1183, !dbg !1809
    #dbg_value(i32 117, !1279, !DIExpression(), !1795)
  %1188 = icmp eq i32 %1187, 117, !dbg !1797
  br i1 %1188, label %1189, label %1141, !dbg !1810

1189:                                             ; preds = %1141, %1182
  %1190 = phi i32 [ 3, %1182 ], [ %1138, %1141 ]
  %1191 = load i8, ptr %893, align 1, !dbg !1811
    #dbg_value(i32 %1190, !876, !DIExpression(), !1633)
    #dbg_value(ptr %893, !1252, !DIExpression(), !1814)
    #dbg_value(ptr poison, !1253, !DIExpression(), !1814)
    #dbg_value(i64 poison, !1247, !DIExpression(), !1814)
  %1192 = icmp eq i8 %1191, 0, !dbg !1815
  br i1 %1192, label %1483, label %1198, !dbg !1816

1193:                                             ; preds = %1198, %1208, %1212, %1219, %1223, %1230, %1234, %1241, %1245, %1252, %1256, %1263, %1267
    #dbg_value(i64 %1200, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1814)
  %1194 = add i64 %1200, 1, !dbg !1817
    #dbg_value(i64 %1194, !1254, !DIExpression(), !1814)
  %1195 = getelementptr inbounds nuw i8, ptr %893, i64 %1194, !dbg !1818
  %1196 = load i8, ptr %1195, align 1, !dbg !1818
  %1197 = icmp eq i8 %1196, 0, !dbg !1819
  br i1 %1197, label %1274, label %1198, !dbg !1820, !llvm.loop !1821

1198:                                             ; preds = %1189, %1193
  %1199 = phi i8 [ %1196, %1193 ], [ %1191, %1189 ], !dbg !1824
  %1200 = phi i64 [ %1194, %1193 ], [ 0, %1189 ]
  %1201 = getelementptr inbounds nuw i8, ptr %893, i64 %1200, !dbg !1825
    #dbg_value(i64 %1200, !1254, !DIExpression(), !1814)
    #dbg_value(i64 0, !1257, !DIExpression(), !1826)
  %1202 = zext i8 %1199 to i32, !dbg !1827
    #dbg_value(i32 %1202, !1279, !DIExpression(), !1828)
  %1203 = add i8 %1199, -65, !dbg !1830
  %1204 = icmp ult i8 %1203, 26, !dbg !1830
  %1205 = add nuw nsw i32 %1202, 32, !dbg !1830
  %1206 = select i1 %1204, i32 %1205, i32 %1202, !dbg !1830
    #dbg_value(i32 75, !1279, !DIExpression(), !1831)
  %1207 = icmp eq i32 %1206, 107, !dbg !1833
  br i1 %1207, label %1208, label %1193, !dbg !1834

1208:                                             ; preds = %1198
    #dbg_value(i64 1, !1257, !DIExpression(), !1826)
  %1209 = getelementptr i8, ptr %1201, i64 1, !dbg !1824
  %1210 = load i8, ptr %1209, align 1, !dbg !1824
  %1211 = icmp eq i8 %1210, 0, !dbg !1835
  br i1 %1211, label %1193, label %1212, !dbg !1836

1212:                                             ; preds = %1208
  %1213 = zext i8 %1210 to i32, !dbg !1827
    #dbg_value(i32 %1213, !1279, !DIExpression(), !1828)
  %1214 = add i8 %1210, -65, !dbg !1837
  %1215 = icmp ult i8 %1214, 26, !dbg !1837
  %1216 = add nuw nsw i32 %1213, 32, !dbg !1837
  %1217 = select i1 %1215, i32 %1216, i32 %1213, !dbg !1837
    #dbg_value(i32 114, !1279, !DIExpression(), !1831)
  %1218 = icmp eq i32 %1217, 114, !dbg !1833
  br i1 %1218, label %1219, label %1193, !dbg !1838

1219:                                             ; preds = %1212
    #dbg_value(i64 2, !1257, !DIExpression(), !1826)
  %1220 = getelementptr i8, ptr %1201, i64 2, !dbg !1824
  %1221 = load i8, ptr %1220, align 1, !dbg !1824
  %1222 = icmp eq i8 %1221, 0, !dbg !1839
  br i1 %1222, label %1193, label %1223, !dbg !1840

1223:                                             ; preds = %1219
  %1224 = zext i8 %1221 to i32, !dbg !1827
    #dbg_value(i32 %1224, !1279, !DIExpression(), !1828)
  %1225 = add i8 %1221, -65, !dbg !1841
  %1226 = icmp ult i8 %1225, 26, !dbg !1841
  %1227 = add nuw nsw i32 %1224, 32, !dbg !1841
  %1228 = select i1 %1226, i32 %1227, i32 %1224, !dbg !1841
    #dbg_value(i32 105, !1279, !DIExpression(), !1831)
  %1229 = icmp eq i32 %1228, 105, !dbg !1833
  br i1 %1229, label %1230, label %1193, !dbg !1842

1230:                                             ; preds = %1223
    #dbg_value(i64 3, !1257, !DIExpression(), !1826)
  %1231 = getelementptr i8, ptr %1201, i64 3, !dbg !1824
  %1232 = load i8, ptr %1231, align 1, !dbg !1824
  %1233 = icmp eq i8 %1232, 0, !dbg !1843
  br i1 %1233, label %1193, label %1234, !dbg !1844

1234:                                             ; preds = %1230
  %1235 = zext i8 %1232 to i32, !dbg !1827
    #dbg_value(i32 %1235, !1279, !DIExpression(), !1828)
  %1236 = add i8 %1232, -65, !dbg !1845
  %1237 = icmp ult i8 %1236, 26, !dbg !1845
  %1238 = add nuw nsw i32 %1235, 32, !dbg !1845
  %1239 = select i1 %1237, i32 %1238, i32 %1235, !dbg !1845
    #dbg_value(i32 108, !1279, !DIExpression(), !1831)
  %1240 = icmp eq i32 %1239, 108, !dbg !1833
  br i1 %1240, label %1241, label %1193, !dbg !1846

1241:                                             ; preds = %1234
    #dbg_value(i64 4, !1257, !DIExpression(), !1826)
  %1242 = getelementptr i8, ptr %1201, i64 4, !dbg !1824
  %1243 = load i8, ptr %1242, align 1, !dbg !1824
  %1244 = icmp eq i8 %1243, 0, !dbg !1847
  br i1 %1244, label %1193, label %1245, !dbg !1848

1245:                                             ; preds = %1241
  %1246 = zext i8 %1243 to i32, !dbg !1827
    #dbg_value(i32 %1246, !1279, !DIExpression(), !1828)
  %1247 = add i8 %1243, -65, !dbg !1849
  %1248 = icmp ult i8 %1247, 26, !dbg !1849
  %1249 = add nuw nsw i32 %1246, 32, !dbg !1849
  %1250 = select i1 %1248, i32 %1249, i32 %1246, !dbg !1849
    #dbg_value(i32 108, !1279, !DIExpression(), !1831)
  %1251 = icmp eq i32 %1250, 108, !dbg !1833
  br i1 %1251, label %1252, label %1193, !dbg !1850

1252:                                             ; preds = %1245
    #dbg_value(i64 5, !1257, !DIExpression(), !1826)
  %1253 = getelementptr i8, ptr %1201, i64 5, !dbg !1824
  %1254 = load i8, ptr %1253, align 1, !dbg !1824
  %1255 = icmp eq i8 %1254, 0, !dbg !1851
  br i1 %1255, label %1193, label %1256, !dbg !1852

1256:                                             ; preds = %1252
  %1257 = zext i8 %1254 to i32, !dbg !1827
    #dbg_value(i32 %1257, !1279, !DIExpression(), !1828)
  %1258 = add i8 %1254, -65, !dbg !1853
  %1259 = icmp ult i8 %1258, 26, !dbg !1853
  %1260 = add nuw nsw i32 %1257, 32, !dbg !1853
  %1261 = select i1 %1259, i32 %1260, i32 %1257, !dbg !1853
    #dbg_value(i32 105, !1279, !DIExpression(), !1831)
  %1262 = icmp eq i32 %1261, 105, !dbg !1833
  br i1 %1262, label %1263, label %1193, !dbg !1854

1263:                                             ; preds = %1256
    #dbg_value(i64 6, !1257, !DIExpression(), !1826)
  %1264 = getelementptr i8, ptr %1201, i64 6, !dbg !1824
  %1265 = load i8, ptr %1264, align 1, !dbg !1824
  %1266 = icmp eq i8 %1265, 0, !dbg !1855
  br i1 %1266, label %1193, label %1267, !dbg !1856

1267:                                             ; preds = %1263
  %1268 = zext i8 %1265 to i32, !dbg !1827
    #dbg_value(i32 %1268, !1279, !DIExpression(), !1828)
  %1269 = add i8 %1265, -65, !dbg !1857
  %1270 = icmp ult i8 %1269, 26, !dbg !1857
  %1271 = add nuw nsw i32 %1268, 32, !dbg !1857
  %1272 = select i1 %1270, i32 %1271, i32 %1268, !dbg !1857
    #dbg_value(i32 110, !1279, !DIExpression(), !1831)
  %1273 = icmp eq i32 %1272, 110, !dbg !1833
  br i1 %1273, label %1347, label %1193, !dbg !1858

1274:                                             ; preds = %1193
  %1275 = load i8, ptr %893, align 1, !dbg !1859
    #dbg_value(ptr %893, !1252, !DIExpression(), !1861)
    #dbg_value(ptr poison, !1253, !DIExpression(), !1861)
    #dbg_value(i64 poison, !1247, !DIExpression(), !1861)
  %1276 = icmp eq i8 %1275, 0, !dbg !1862
  br i1 %1276, label %1483, label %1282, !dbg !1863

1277:                                             ; preds = %1282, %1292, %1296, %1303, %1307, %1314, %1318, %1325, %1329, %1336, %1340
    #dbg_value(i64 %1284, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1861)
  %1278 = add i64 %1284, 1, !dbg !1864
    #dbg_value(i64 %1278, !1254, !DIExpression(), !1861)
  %1279 = getelementptr inbounds nuw i8, ptr %893, i64 %1278, !dbg !1865
  %1280 = load i8, ptr %1279, align 1, !dbg !1865
  %1281 = icmp eq i8 %1280, 0, !dbg !1866
  br i1 %1281, label %1347, label %1282, !dbg !1867, !llvm.loop !1868

1282:                                             ; preds = %1274, %1277
  %1283 = phi i8 [ %1280, %1277 ], [ %1275, %1274 ], !dbg !1871
  %1284 = phi i64 [ %1278, %1277 ], [ 0, %1274 ]
  %1285 = getelementptr inbounds nuw i8, ptr %893, i64 %1284, !dbg !1872
    #dbg_value(i64 %1284, !1254, !DIExpression(), !1861)
    #dbg_value(i64 0, !1257, !DIExpression(), !1873)
  %1286 = zext i8 %1283 to i32, !dbg !1874
    #dbg_value(i32 %1286, !1279, !DIExpression(), !1875)
  %1287 = add i8 %1283, -65, !dbg !1877
  %1288 = icmp ult i8 %1287, 26, !dbg !1877
  %1289 = add nuw nsw i32 %1286, 32, !dbg !1877
  %1290 = select i1 %1288, i32 %1289, i32 %1286, !dbg !1877
    #dbg_value(i32 75, !1279, !DIExpression(), !1878)
  %1291 = icmp eq i32 %1290, 107, !dbg !1880
  br i1 %1291, label %1292, label %1277, !dbg !1881

1292:                                             ; preds = %1282
    #dbg_value(i64 1, !1257, !DIExpression(), !1873)
  %1293 = getelementptr i8, ptr %1285, i64 1, !dbg !1871
  %1294 = load i8, ptr %1293, align 1, !dbg !1871
  %1295 = icmp eq i8 %1294, 0, !dbg !1882
  br i1 %1295, label %1277, label %1296, !dbg !1883

1296:                                             ; preds = %1292
  %1297 = zext i8 %1294 to i32, !dbg !1874
    #dbg_value(i32 %1297, !1279, !DIExpression(), !1875)
  %1298 = add i8 %1294, -65, !dbg !1884
  %1299 = icmp ult i8 %1298, 26, !dbg !1884
  %1300 = add nuw nsw i32 %1297, 32, !dbg !1884
  %1301 = select i1 %1299, i32 %1300, i32 %1297, !dbg !1884
    #dbg_value(i32 114, !1279, !DIExpression(), !1878)
  %1302 = icmp eq i32 %1301, 114, !dbg !1880
  br i1 %1302, label %1303, label %1277, !dbg !1885

1303:                                             ; preds = %1296
    #dbg_value(i64 2, !1257, !DIExpression(), !1873)
  %1304 = getelementptr i8, ptr %1285, i64 2, !dbg !1871
  %1305 = load i8, ptr %1304, align 1, !dbg !1871
  %1306 = icmp eq i8 %1305, 0, !dbg !1886
  br i1 %1306, label %1277, label %1307, !dbg !1887

1307:                                             ; preds = %1303
  %1308 = zext i8 %1305 to i32, !dbg !1874
    #dbg_value(i32 %1308, !1279, !DIExpression(), !1875)
  %1309 = add i8 %1305, -65, !dbg !1888
  %1310 = icmp ult i8 %1309, 26, !dbg !1888
  %1311 = add nuw nsw i32 %1308, 32, !dbg !1888
  %1312 = select i1 %1310, i32 %1311, i32 %1308, !dbg !1888
    #dbg_value(i32 105, !1279, !DIExpression(), !1878)
  %1313 = icmp eq i32 %1312, 105, !dbg !1880
  br i1 %1313, label %1314, label %1277, !dbg !1889

1314:                                             ; preds = %1307
    #dbg_value(i64 3, !1257, !DIExpression(), !1873)
  %1315 = getelementptr i8, ptr %1285, i64 3, !dbg !1871
  %1316 = load i8, ptr %1315, align 1, !dbg !1871
  %1317 = icmp eq i8 %1316, 0, !dbg !1890
  br i1 %1317, label %1277, label %1318, !dbg !1891

1318:                                             ; preds = %1314
  %1319 = zext i8 %1316 to i32, !dbg !1874
    #dbg_value(i32 %1319, !1279, !DIExpression(), !1875)
  %1320 = add i8 %1316, -65, !dbg !1892
  %1321 = icmp ult i8 %1320, 26, !dbg !1892
  %1322 = add nuw nsw i32 %1319, 32, !dbg !1892
  %1323 = select i1 %1321, i32 %1322, i32 %1319, !dbg !1892
    #dbg_value(i32 108, !1279, !DIExpression(), !1878)
  %1324 = icmp eq i32 %1323, 108, !dbg !1880
  br i1 %1324, label %1325, label %1277, !dbg !1893

1325:                                             ; preds = %1318
    #dbg_value(i64 4, !1257, !DIExpression(), !1873)
  %1326 = getelementptr i8, ptr %1285, i64 4, !dbg !1871
  %1327 = load i8, ptr %1326, align 1, !dbg !1871
  %1328 = icmp eq i8 %1327, 0, !dbg !1894
  br i1 %1328, label %1277, label %1329, !dbg !1895

1329:                                             ; preds = %1325
  %1330 = zext i8 %1327 to i32, !dbg !1874
    #dbg_value(i32 %1330, !1279, !DIExpression(), !1875)
  %1331 = add i8 %1327, -65, !dbg !1896
  %1332 = icmp ult i8 %1331, 26, !dbg !1896
  %1333 = add nuw nsw i32 %1330, 32, !dbg !1896
  %1334 = select i1 %1332, i32 %1333, i32 %1330, !dbg !1896
    #dbg_value(i32 105, !1279, !DIExpression(), !1878)
  %1335 = icmp eq i32 %1334, 105, !dbg !1880
  br i1 %1335, label %1336, label %1277, !dbg !1897

1336:                                             ; preds = %1329
    #dbg_value(i64 5, !1257, !DIExpression(), !1873)
  %1337 = getelementptr i8, ptr %1285, i64 5, !dbg !1871
  %1338 = load i8, ptr %1337, align 1, !dbg !1871
  %1339 = icmp eq i8 %1338, 0, !dbg !1898
  br i1 %1339, label %1277, label %1340, !dbg !1899

1340:                                             ; preds = %1336
  %1341 = zext i8 %1338 to i32, !dbg !1874
    #dbg_value(i32 %1341, !1279, !DIExpression(), !1875)
  %1342 = add i8 %1338, -65, !dbg !1900
  %1343 = icmp ult i8 %1342, 26, !dbg !1900
  %1344 = add nuw nsw i32 %1341, 32, !dbg !1900
  %1345 = select i1 %1343, i32 %1344, i32 %1341, !dbg !1900
    #dbg_value(i32 110, !1279, !DIExpression(), !1878)
  %1346 = icmp eq i32 %1345, 110, !dbg !1880
  br i1 %1346, label %1347, label %1277, !dbg !1901

1347:                                             ; preds = %1267, %1277, %1340
  %1348 = phi i32 [ 4, %1340 ], [ %1190, %1277 ], [ 4, %1267 ]
  %1349 = load i8, ptr %893, align 1, !dbg !1902
    #dbg_value(i32 %1348, !876, !DIExpression(), !1633)
    #dbg_value(ptr %893, !1252, !DIExpression(), !1905)
    #dbg_value(ptr poison, !1253, !DIExpression(), !1905)
    #dbg_value(i64 poison, !1247, !DIExpression(), !1905)
  %1350 = icmp eq i8 %1349, 0, !dbg !1906
  br i1 %1350, label %1483, label %1356, !dbg !1907

1351:                                             ; preds = %1356, %1366, %1370, %1377, %1381, %1388, %1392, %1399, %1403
    #dbg_value(i64 %1358, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1905)
  %1352 = add i64 %1358, 1, !dbg !1908
    #dbg_value(i64 %1352, !1254, !DIExpression(), !1905)
  %1353 = getelementptr inbounds nuw i8, ptr %893, i64 %1352, !dbg !1909
  %1354 = load i8, ptr %1353, align 1, !dbg !1909
  %1355 = icmp eq i8 %1354, 0, !dbg !1910
  br i1 %1355, label %1410, label %1356, !dbg !1911, !llvm.loop !1912

1356:                                             ; preds = %1347, %1351
  %1357 = phi i8 [ %1354, %1351 ], [ %1349, %1347 ], !dbg !1915
  %1358 = phi i64 [ %1352, %1351 ], [ 0, %1347 ]
  %1359 = getelementptr inbounds nuw i8, ptr %893, i64 %1358, !dbg !1916
    #dbg_value(i64 %1358, !1254, !DIExpression(), !1905)
    #dbg_value(i64 0, !1257, !DIExpression(), !1917)
  %1360 = zext i8 %1357 to i32, !dbg !1918
    #dbg_value(i32 %1360, !1279, !DIExpression(), !1919)
  %1361 = add i8 %1357, -65, !dbg !1921
  %1362 = icmp ult i8 %1361, 26, !dbg !1921
  %1363 = add nuw nsw i32 %1360, 32, !dbg !1921
  %1364 = select i1 %1362, i32 %1363, i32 %1360, !dbg !1921
    #dbg_value(i32 71, !1279, !DIExpression(), !1922)
  %1365 = icmp eq i32 %1364, 103, !dbg !1924
  br i1 %1365, label %1366, label %1351, !dbg !1925

1366:                                             ; preds = %1356
    #dbg_value(i64 1, !1257, !DIExpression(), !1917)
  %1367 = getelementptr i8, ptr %1359, i64 1, !dbg !1915
  %1368 = load i8, ptr %1367, align 1, !dbg !1915
  %1369 = icmp eq i8 %1368, 0, !dbg !1926
  br i1 %1369, label %1351, label %1370, !dbg !1927

1370:                                             ; preds = %1366
  %1371 = zext i8 %1368 to i32, !dbg !1918
    #dbg_value(i32 %1371, !1279, !DIExpression(), !1919)
  %1372 = add i8 %1368, -65, !dbg !1928
  %1373 = icmp ult i8 %1372, 26, !dbg !1928
  %1374 = add nuw nsw i32 %1371, 32, !dbg !1928
  %1375 = select i1 %1373, i32 %1374, i32 %1371, !dbg !1928
    #dbg_value(i32 111, !1279, !DIExpression(), !1922)
  %1376 = icmp eq i32 %1375, 111, !dbg !1924
  br i1 %1376, label %1377, label %1351, !dbg !1929

1377:                                             ; preds = %1370
    #dbg_value(i64 2, !1257, !DIExpression(), !1917)
  %1378 = getelementptr i8, ptr %1359, i64 2, !dbg !1915
  %1379 = load i8, ptr %1378, align 1, !dbg !1915
  %1380 = icmp eq i8 %1379, 0, !dbg !1930
  br i1 %1380, label %1351, label %1381, !dbg !1931

1381:                                             ; preds = %1377
  %1382 = zext i8 %1379 to i32, !dbg !1918
    #dbg_value(i32 %1382, !1279, !DIExpression(), !1919)
  %1383 = add i8 %1379, -65, !dbg !1932
  %1384 = icmp ult i8 %1383, 26, !dbg !1932
  %1385 = add nuw nsw i32 %1382, 32, !dbg !1932
  %1386 = select i1 %1384, i32 %1385, i32 %1382, !dbg !1932
    #dbg_value(i32 104, !1279, !DIExpression(), !1922)
  %1387 = icmp eq i32 %1386, 104, !dbg !1924
  br i1 %1387, label %1388, label %1351, !dbg !1933

1388:                                             ; preds = %1381
    #dbg_value(i64 3, !1257, !DIExpression(), !1917)
  %1389 = getelementptr i8, ptr %1359, i64 3, !dbg !1915
  %1390 = load i8, ptr %1389, align 1, !dbg !1915
  %1391 = icmp eq i8 %1390, 0, !dbg !1934
  br i1 %1391, label %1351, label %1392, !dbg !1935

1392:                                             ; preds = %1388
  %1393 = zext i8 %1390 to i32, !dbg !1918
    #dbg_value(i32 %1393, !1279, !DIExpression(), !1919)
  %1394 = add i8 %1390, -65, !dbg !1936
  %1395 = icmp ult i8 %1394, 26, !dbg !1936
  %1396 = add nuw nsw i32 %1393, 32, !dbg !1936
  %1397 = select i1 %1395, i32 %1396, i32 %1393, !dbg !1936
    #dbg_value(i32 97, !1279, !DIExpression(), !1922)
  %1398 = icmp eq i32 %1397, 97, !dbg !1924
  br i1 %1398, label %1399, label %1351, !dbg !1937

1399:                                             ; preds = %1392
    #dbg_value(i64 4, !1257, !DIExpression(), !1917)
  %1400 = getelementptr i8, ptr %1359, i64 4, !dbg !1915
  %1401 = load i8, ptr %1400, align 1, !dbg !1915
  %1402 = icmp eq i8 %1401, 0, !dbg !1938
  br i1 %1402, label %1351, label %1403, !dbg !1939

1403:                                             ; preds = %1399
  %1404 = zext i8 %1401 to i32, !dbg !1918
    #dbg_value(i32 %1404, !1279, !DIExpression(), !1919)
  %1405 = add i8 %1401, -65, !dbg !1940
  %1406 = icmp ult i8 %1405, 26, !dbg !1940
  %1407 = add nuw nsw i32 %1404, 32, !dbg !1940
  %1408 = select i1 %1406, i32 %1407, i32 %1404, !dbg !1940
    #dbg_value(i32 110, !1279, !DIExpression(), !1922)
  %1409 = icmp eq i32 %1408, 110, !dbg !1924
  br i1 %1409, label %1491, label %1351, !dbg !1941

1410:                                             ; preds = %1351
  %1411 = load i8, ptr %893, align 1, !dbg !1942
    #dbg_value(ptr %893, !1252, !DIExpression(), !1944)
    #dbg_value(ptr poison, !1253, !DIExpression(), !1944)
    #dbg_value(i64 poison, !1247, !DIExpression(), !1944)
  %1412 = icmp eq i8 %1411, 0, !dbg !1945
  br i1 %1412, label %1483, label %1418, !dbg !1946

1413:                                             ; preds = %1418, %1428, %1432, %1439, %1443, %1450, %1454, %1461, %1465, %1472, %1476
    #dbg_value(i64 %1420, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1944)
  %1414 = add i64 %1420, 1, !dbg !1947
    #dbg_value(i64 %1414, !1254, !DIExpression(), !1944)
  %1415 = getelementptr inbounds nuw i8, ptr %893, i64 %1414, !dbg !1948
  %1416 = load i8, ptr %1415, align 1, !dbg !1948
  %1417 = icmp eq i8 %1416, 0, !dbg !1949
  br i1 %1417, label %1483, label %1418, !dbg !1950, !llvm.loop !1951

1418:                                             ; preds = %1410, %1413
  %1419 = phi i8 [ %1416, %1413 ], [ %1411, %1410 ], !dbg !1954
  %1420 = phi i64 [ %1414, %1413 ], [ 0, %1410 ]
  %1421 = getelementptr inbounds nuw i8, ptr %893, i64 %1420, !dbg !1955
    #dbg_value(i64 %1420, !1254, !DIExpression(), !1944)
    #dbg_value(i64 0, !1257, !DIExpression(), !1956)
  %1422 = zext i8 %1419 to i32, !dbg !1957
    #dbg_value(i32 %1422, !1279, !DIExpression(), !1958)
  %1423 = add i8 %1419, -65, !dbg !1960
  %1424 = icmp ult i8 %1423, 26, !dbg !1960
  %1425 = add nuw nsw i32 %1422, 32, !dbg !1960
  %1426 = select i1 %1424, i32 %1425, i32 %1422, !dbg !1960
    #dbg_value(i32 86, !1279, !DIExpression(), !1961)
  %1427 = icmp eq i32 %1426, 118, !dbg !1963
  br i1 %1427, label %1428, label %1413, !dbg !1964

1428:                                             ; preds = %1418
    #dbg_value(i64 1, !1257, !DIExpression(), !1956)
  %1429 = getelementptr i8, ptr %1421, i64 1, !dbg !1954
  %1430 = load i8, ptr %1429, align 1, !dbg !1954
  %1431 = icmp eq i8 %1430, 0, !dbg !1965
  br i1 %1431, label %1413, label %1432, !dbg !1966

1432:                                             ; preds = %1428
  %1433 = zext i8 %1430 to i32, !dbg !1957
    #dbg_value(i32 %1433, !1279, !DIExpression(), !1958)
  %1434 = add i8 %1430, -65, !dbg !1967
  %1435 = icmp ult i8 %1434, 26, !dbg !1967
  %1436 = add nuw nsw i32 %1433, 32, !dbg !1967
  %1437 = select i1 %1435, i32 %1436, i32 %1433, !dbg !1967
    #dbg_value(i32 101, !1279, !DIExpression(), !1961)
  %1438 = icmp eq i32 %1437, 101, !dbg !1963
  br i1 %1438, label %1439, label %1413, !dbg !1968

1439:                                             ; preds = %1432
    #dbg_value(i64 2, !1257, !DIExpression(), !1956)
  %1440 = getelementptr i8, ptr %1421, i64 2, !dbg !1954
  %1441 = load i8, ptr %1440, align 1, !dbg !1954
  %1442 = icmp eq i8 %1441, 0, !dbg !1969
  br i1 %1442, label %1413, label %1443, !dbg !1970

1443:                                             ; preds = %1439
  %1444 = zext i8 %1441 to i32, !dbg !1957
    #dbg_value(i32 %1444, !1279, !DIExpression(), !1958)
  %1445 = add i8 %1441, -65, !dbg !1971
  %1446 = icmp ult i8 %1445, 26, !dbg !1971
  %1447 = add nuw nsw i32 %1444, 32, !dbg !1971
  %1448 = select i1 %1446, i32 %1447, i32 %1444, !dbg !1971
    #dbg_value(i32 103, !1279, !DIExpression(), !1961)
  %1449 = icmp eq i32 %1448, 103, !dbg !1963
  br i1 %1449, label %1450, label %1413, !dbg !1972

1450:                                             ; preds = %1443
    #dbg_value(i64 3, !1257, !DIExpression(), !1956)
  %1451 = getelementptr i8, ptr %1421, i64 3, !dbg !1954
  %1452 = load i8, ptr %1451, align 1, !dbg !1954
  %1453 = icmp eq i8 %1452, 0, !dbg !1973
  br i1 %1453, label %1413, label %1454, !dbg !1974

1454:                                             ; preds = %1450
  %1455 = zext i8 %1452 to i32, !dbg !1957
    #dbg_value(i32 %1455, !1279, !DIExpression(), !1958)
  %1456 = add i8 %1452, -65, !dbg !1975
  %1457 = icmp ult i8 %1456, 26, !dbg !1975
  %1458 = add nuw nsw i32 %1455, 32, !dbg !1975
  %1459 = select i1 %1457, i32 %1458, i32 %1455, !dbg !1975
    #dbg_value(i32 101, !1279, !DIExpression(), !1961)
  %1460 = icmp eq i32 %1459, 101, !dbg !1963
  br i1 %1460, label %1461, label %1413, !dbg !1976

1461:                                             ; preds = %1454
    #dbg_value(i64 4, !1257, !DIExpression(), !1956)
  %1462 = getelementptr i8, ptr %1421, i64 4, !dbg !1954
  %1463 = load i8, ptr %1462, align 1, !dbg !1954
  %1464 = icmp eq i8 %1463, 0, !dbg !1977
  br i1 %1464, label %1413, label %1465, !dbg !1978

1465:                                             ; preds = %1461
  %1466 = zext i8 %1463 to i32, !dbg !1957
    #dbg_value(i32 %1466, !1279, !DIExpression(), !1958)
  %1467 = add i8 %1463, -65, !dbg !1979
  %1468 = icmp ult i8 %1467, 26, !dbg !1979
  %1469 = add nuw nsw i32 %1466, 32, !dbg !1979
  %1470 = select i1 %1468, i32 %1469, i32 %1466, !dbg !1979
    #dbg_value(i32 116, !1279, !DIExpression(), !1961)
  %1471 = icmp eq i32 %1470, 116, !dbg !1963
  br i1 %1471, label %1472, label %1413, !dbg !1980

1472:                                             ; preds = %1465
    #dbg_value(i64 5, !1257, !DIExpression(), !1956)
  %1473 = getelementptr i8, ptr %1421, i64 5, !dbg !1954
  %1474 = load i8, ptr %1473, align 1, !dbg !1954
  %1475 = icmp eq i8 %1474, 0, !dbg !1981
  br i1 %1475, label %1413, label %1476, !dbg !1982

1476:                                             ; preds = %1472
  %1477 = zext i8 %1474 to i32, !dbg !1957
    #dbg_value(i32 %1477, !1279, !DIExpression(), !1958)
  %1478 = add i8 %1474, -65, !dbg !1983
  %1479 = icmp ult i8 %1478, 26, !dbg !1983
  %1480 = add nuw nsw i32 %1477, 32, !dbg !1983
  %1481 = select i1 %1479, i32 %1480, i32 %1477, !dbg !1983
    #dbg_value(i32 97, !1279, !DIExpression(), !1961)
  %1482 = icmp eq i32 %1481, 97, !dbg !1963
  br i1 %1482, label %1491, label %1413, !dbg !1984

1483:                                             ; preds = %1413, %1063, %1137, %1274, %1189, %1347, %1410
  %1484 = phi i32 [ %1064, %1063 ], [ %1348, %1410 ], [ %1348, %1347 ], [ %1190, %1274 ], [ %1190, %1189 ], [ %1138, %1137 ], [ %1348, %1413 ]
    #dbg_value(i32 %1484, !876, !DIExpression(), !1633)
  %1485 = icmp eq i32 %1484, 0, !dbg !1985
  br i1 %1485, label %1486, label %1491, !dbg !1987

1486:                                             ; preds = %979, %895, %888, %1483
  %1487 = load i32, ptr addrspace(271) %135, align 4, !dbg !1988
  switch i32 %1487, label %1490 [
    i32 22, label %1491
    i32 23, label %1491
    i32 155, label %1491
    i32 167, label %1491
    i32 57, label %1489
    i32 3, label %1488
    i32 7, label %1488
    i32 12, label %1488
    i32 13, label %1488
    i32 29, label %1488
    i32 30, label %1488
    i32 31, label %1488
    i32 32, label %1488
    i32 33, label %1488
    i32 34, label %1488
    i32 35, label %1488
    i32 36, label %1488
    i32 37, label %1488
    i32 38, label %1488
    i32 46, label %1488
    i32 71, label %1488
    i32 122, label %1488
    i32 161, label %1488
    i32 182, label %1488
    i32 202, label %1488
    i32 236, label %1488
    i32 240, label %1488
    i32 244, label %1488
    i32 309, label %1488
    i32 316, label %1488
  ], !dbg !1989

1488:                                             ; preds = %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486, %1486
    #dbg_value(i32 5, !876, !DIExpression(), !1633)
  br label %1491, !dbg !1990

1489:                                             ; preds = %1486
  br label %1491, !dbg !1992

1490:                                             ; preds = %1486
  br label %1491, !dbg !1992

1491:                                             ; preds = %1403, %1476, %1486, %1486, %1486, %1486, %1490, %1489, %1483, %1488
  %1492 = phi i32 [ 3, %1489 ], [ 5, %1488 ], [ 1, %1486 ], [ %1484, %1483 ], [ 1, %1486 ], [ 1, %1486 ], [ 5, %1476 ], [ 0, %1490 ], [ 1, %1486 ], [ 5, %1403 ], !dbg !1633
    #dbg_value(i32 %1492, !876, !DIExpression(), !1633)
  call void @Port_Fx_SurfaceState(i32 noundef %116, i32 noundef %288, i32 noundef %1492, i32 noundef %889, i32 noundef %890, i32 noundef %891) #12, !dbg !1992
  %1493 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 12, !dbg !1993
  %1494 = load i32, ptr addrspace(271) %1493, align 4, !dbg !1995
  store i32 %1494, ptr %117, align 4, !dbg !1996
  %1495 = call i32 @Port_StoryVisualObjectId(i32 noundef %116, i32 noundef %1494) #12, !dbg !1997
  store i32 %1495, ptr %118, align 4, !dbg !1998
  %1496 = load i32, ptr @blood_surface_valid, align 4, !dbg !1999
  %1497 = or i32 %1496, %119, !dbg !2000
  store i32 %1497, ptr @blood_surface_valid, align 4, !dbg !2001
  %1498 = call i32 @Port_StoryMouthPose(i32 noundef %116, ptr noundef nonnull %1, ptr noundef nonnull %2) #14, !dbg !2002
  %1499 = icmp eq i32 %1498, 0, !dbg !2004
  br i1 %1499, label %1519, label %1500, !dbg !2005

1500:                                             ; preds = %1491
  %1501 = load i32, ptr addrspace(271) %1493, align 4, !dbg !2006
  %1502 = call float @BtlCharApi_GetHeight(i32 noundef %1501) #12, !dbg !2008
    #dbg_value(float %1502, !863, !DIExpression(), !882)
  %1503 = icmp sgt i32 %288, 1, !dbg !2009
  %1504 = icmp slt i32 %212, 2
  %1505 = select i1 %1503, i1 %1504, i1 false, !dbg !2010
  br i1 %1505, label %1506, label %1519, !dbg !2010

1506:                                             ; preds = %1500
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !2011
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) %2, i64 16, i1 false), !dbg !2012, !DIAssignID !2013
    #dbg_assign(i1 poison, !877, !DIExpression(), !2013, ptr %3, !DIExpression(), !885)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2011
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, ptr noundef nonnull align 4 dereferenceable(16) %2, i64 16, i1 false), !dbg !2014, !DIAssignID !2015
    #dbg_assign(i1 poison, !880, !DIExpression(), !2015, ptr %4, !DIExpression(), !885)
  %1507 = load float, ptr %2, align 4, !dbg !2016
  %1508 = fmul float %1507, 0x3FEFD71300000000, !dbg !2017
  %1509 = load float, ptr %111, align 4, !dbg !2018
  %1510 = fmul float %1509, 0x3FB98EAE80000000, !dbg !2019
  %1511 = fadd float %1508, %1510, !dbg !2020
  store float %1511, ptr %3, align 4, !dbg !2021, !DIAssignID !2022
    #dbg_assign(float %1511, !877, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2022, ptr %3, !DIExpression(), !885)
  %1512 = fmul float %1509, 0x3FEFD71300000000, !dbg !2023
  %1513 = fmul float %1507, 0x3FB98EAE80000000, !dbg !2024
  %1514 = fsub float %1512, %1513, !dbg !2025
  store float %1514, ptr %112, align 4, !dbg !2026, !DIAssignID !2027
    #dbg_assign(float %1514, !877, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2027, ptr %112, !DIExpression(), !885)
  %1515 = fsub float %1508, %1510, !dbg !2028
  store float %1515, ptr %4, align 4, !dbg !2029, !DIAssignID !2030
    #dbg_assign(float %1515, !880, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2030, ptr %4, !DIExpression(), !885)
  %1516 = fadd float %1513, %1512, !dbg !2031
  store float %1516, ptr %113, align 4, !dbg !2032, !DIAssignID !2033
    #dbg_assign(float %1516, !880, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2033, ptr %113, !DIExpression(), !885)
  call void @Port_Fx_SetTint(i32 noundef %889, i32 noundef %890, i32 noundef %891) #12, !dbg !2034
  %1517 = fmul float %1502, 6.400000e+01, !dbg !2035
  %1518 = fptosi float %1517 to i32, !dbg !2036
  call void @Port_Fx_WorldMouthSpit(ptr noundef nonnull %1, ptr noundef nonnull %3, i32 noundef %1518) #12, !dbg !2037
  call void @Port_Fx_WorldMouthSpit(ptr noundef nonnull %1, ptr noundef nonnull %4, i32 noundef %1518) #12, !dbg !2038
  call void @Port_Fx_ResetTint() #12, !dbg !2039
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2040
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !2040
  br label %1519, !dbg !2041

1519:                                             ; preds = %1500, %1506, %1491, %295, %133, %141, %125, %129, %114
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2042
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !2042
  %1520 = add nuw nsw i64 %115, 1, !dbg !2043
    #dbg_value(i64 %1520, !848, !DIExpression(), !1021)
  %1521 = icmp eq i64 %1520, 16, !dbg !2044
  br i1 %1521, label %1522, label %114, !dbg !2045, !llvm.loop !2046

1522:                                             ; preds = %1519
  ret void, !dbg !2049
}

; Function Attrs: noimplicitfloat
declare !dbg !2050 dso_local void @Port_Fx_SurfaceState(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2054 dso_local i32 @Port_BloodReviewEnabled(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2055 dso_local i32 @BtlChar_GetCount(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2056 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2059 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2063 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2066 dso_local i32 @Port_BloodFixtureLevel(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2067 dso_local i32 @Port_BloodFixtureDamageAt(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2068 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2071 dso_local i32 @Port_StorySceneActor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @Blood_None(i32 noundef %0) unnamed_addr #0 !dbg !2072 {
    #dbg_value(i32 %0, !2074, !DIExpression(), !2076)
  %2 = tail call ptr @Port_CharaName(i32 noundef %0) #12, !dbg !2077
    #dbg_value(ptr %2, !2075, !DIExpression(), !2076)
  %3 = icmp eq ptr %2, null, !dbg !2078
  br i1 %3, label %356, label %4, !dbg !2080

4:                                                ; preds = %1
  %5 = load i8, ptr %2, align 1, !dbg !2081
  %6 = icmp eq i8 %5, 0, !dbg !2082
  br i1 %6, label %356, label %12, !dbg !2083

7:                                                ; preds = %12, %22, %26, %33, %37, %44, %48, %55, %59, %66, %70, %77, %81, %88, %92, %99, %103
    #dbg_value(i64 %14, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2084)
  %8 = add i64 %14, 1, !dbg !2087
    #dbg_value(i64 %8, !1254, !DIExpression(), !2084)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 %8, !dbg !2088
  %10 = load i8, ptr %9, align 1, !dbg !2088
  %11 = icmp eq i8 %10, 0, !dbg !2089
  br i1 %11, label %115, label %12, !dbg !2090, !llvm.loop !2091

12:                                               ; preds = %4, %7
  %13 = phi i8 [ %10, %7 ], [ %5, %4 ], !dbg !2094
  %14 = phi i64 [ %8, %7 ], [ 0, %4 ]
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 %14, !dbg !2095
    #dbg_value(i64 %14, !1254, !DIExpression(), !2084)
    #dbg_value(i64 0, !1257, !DIExpression(), !2096)
  %16 = zext i8 %13 to i32, !dbg !2097
    #dbg_value(i32 %16, !1279, !DIExpression(), !2098)
  %17 = add i8 %13, -65, !dbg !2100
  %18 = icmp ult i8 %17, 26, !dbg !2100
  %19 = add nuw nsw i32 %16, 32, !dbg !2100
  %20 = select i1 %18, i32 %19, i32 %16, !dbg !2100
    #dbg_value(i32 66, !1279, !DIExpression(), !2101)
  %21 = icmp eq i32 %20, 98, !dbg !2103
  br i1 %21, label %22, label %7, !dbg !2104

22:                                               ; preds = %12
    #dbg_value(i64 1, !1257, !DIExpression(), !2096)
  %23 = getelementptr i8, ptr %15, i64 1, !dbg !2094
  %24 = load i8, ptr %23, align 1, !dbg !2094
  %25 = icmp eq i8 %24, 0, !dbg !2105
  br i1 %25, label %7, label %26, !dbg !2106

26:                                               ; preds = %22
  %27 = zext i8 %24 to i32, !dbg !2097
    #dbg_value(i32 %27, !1279, !DIExpression(), !2098)
  %28 = add i8 %24, -65, !dbg !2107
  %29 = icmp ult i8 %28, 26, !dbg !2107
  %30 = add nuw nsw i32 %27, 32, !dbg !2107
  %31 = select i1 %29, i32 %30, i32 %27, !dbg !2107
    #dbg_value(i32 97, !1279, !DIExpression(), !2101)
  %32 = icmp eq i32 %31, 97, !dbg !2103
  br i1 %32, label %33, label %7, !dbg !2108

33:                                               ; preds = %26
    #dbg_value(i64 2, !1257, !DIExpression(), !2096)
  %34 = getelementptr i8, ptr %15, i64 2, !dbg !2094
  %35 = load i8, ptr %34, align 1, !dbg !2094
  %36 = icmp eq i8 %35, 0, !dbg !2109
  br i1 %36, label %7, label %37, !dbg !2110

37:                                               ; preds = %33
  %38 = zext i8 %35 to i32, !dbg !2097
    #dbg_value(i32 %38, !1279, !DIExpression(), !2098)
  %39 = add i8 %35, -65, !dbg !2111
  %40 = icmp ult i8 %39, 26, !dbg !2111
  %41 = add nuw nsw i32 %38, 32, !dbg !2111
  %42 = select i1 %40, i32 %41, i32 %38, !dbg !2111
    #dbg_value(i32 98, !1279, !DIExpression(), !2101)
  %43 = icmp eq i32 %42, 98, !dbg !2103
  br i1 %43, label %44, label %7, !dbg !2112

44:                                               ; preds = %37
    #dbg_value(i64 3, !1257, !DIExpression(), !2096)
  %45 = getelementptr i8, ptr %15, i64 3, !dbg !2094
  %46 = load i8, ptr %45, align 1, !dbg !2094
  %47 = icmp eq i8 %46, 0, !dbg !2113
  br i1 %47, label %7, label %48, !dbg !2114

48:                                               ; preds = %44
  %49 = zext i8 %46 to i32, !dbg !2097
    #dbg_value(i32 %49, !1279, !DIExpression(), !2098)
  %50 = add i8 %46, -65, !dbg !2115
  %51 = icmp ult i8 %50, 26, !dbg !2115
  %52 = add nuw nsw i32 %49, 32, !dbg !2115
  %53 = select i1 %51, i32 %52, i32 %49, !dbg !2115
    #dbg_value(i32 121, !1279, !DIExpression(), !2101)
  %54 = icmp eq i32 %53, 121, !dbg !2103
  br i1 %54, label %55, label %7, !dbg !2116

55:                                               ; preds = %48
    #dbg_value(i64 4, !1257, !DIExpression(), !2096)
  %56 = getelementptr i8, ptr %15, i64 4, !dbg !2094
  %57 = load i8, ptr %56, align 1, !dbg !2094
  %58 = icmp eq i8 %57, 0, !dbg !2117
  br i1 %58, label %7, label %59, !dbg !2118

59:                                               ; preds = %55
  %60 = zext i8 %57 to i32, !dbg !2097
    #dbg_value(i32 %60, !1279, !DIExpression(), !2098)
  %61 = add i8 %57, -65, !dbg !2119
  %62 = icmp ult i8 %61, 26, !dbg !2119
  %63 = add nuw nsw i32 %60, 32, !dbg !2119
  %64 = select i1 %62, i32 %63, i32 %60, !dbg !2119
    #dbg_value(i32 32, !1279, !DIExpression(), !2101)
  %65 = icmp eq i32 %64, 32, !dbg !2103
  br i1 %65, label %66, label %7, !dbg !2120

66:                                               ; preds = %59
    #dbg_value(i64 5, !1257, !DIExpression(), !2096)
  %67 = getelementptr i8, ptr %15, i64 5, !dbg !2094
  %68 = load i8, ptr %67, align 1, !dbg !2094
  %69 = icmp eq i8 %68, 0, !dbg !2121
  br i1 %69, label %7, label %70, !dbg !2122

70:                                               ; preds = %66
  %71 = zext i8 %68 to i32, !dbg !2097
    #dbg_value(i32 %71, !1279, !DIExpression(), !2098)
  %72 = add i8 %68, -65, !dbg !2123
  %73 = icmp ult i8 %72, 26, !dbg !2123
  %74 = add nuw nsw i32 %71, 32, !dbg !2123
  %75 = select i1 %73, i32 %74, i32 %71, !dbg !2123
    #dbg_value(i32 71, !1279, !DIExpression(), !2101)
  %76 = icmp eq i32 %75, 103, !dbg !2103
  br i1 %76, label %77, label %7, !dbg !2124

77:                                               ; preds = %70
    #dbg_value(i64 6, !1257, !DIExpression(), !2096)
  %78 = getelementptr i8, ptr %15, i64 6, !dbg !2094
  %79 = load i8, ptr %78, align 1, !dbg !2094
  %80 = icmp eq i8 %79, 0, !dbg !2125
  br i1 %80, label %7, label %81, !dbg !2126

81:                                               ; preds = %77
  %82 = zext i8 %79 to i32, !dbg !2097
    #dbg_value(i32 %82, !1279, !DIExpression(), !2098)
  %83 = add i8 %79, -65, !dbg !2127
  %84 = icmp ult i8 %83, 26, !dbg !2127
  %85 = add nuw nsw i32 %82, 32, !dbg !2127
  %86 = select i1 %84, i32 %85, i32 %82, !dbg !2127
    #dbg_value(i32 111, !1279, !DIExpression(), !2101)
  %87 = icmp eq i32 %86, 111, !dbg !2103
  br i1 %87, label %88, label %7, !dbg !2128

88:                                               ; preds = %81
    #dbg_value(i64 7, !1257, !DIExpression(), !2096)
  %89 = getelementptr i8, ptr %15, i64 7, !dbg !2094
  %90 = load i8, ptr %89, align 1, !dbg !2094
  %91 = icmp eq i8 %90, 0, !dbg !2129
  br i1 %91, label %7, label %92, !dbg !2130

92:                                               ; preds = %88
  %93 = zext i8 %90 to i32, !dbg !2097
    #dbg_value(i32 %93, !1279, !DIExpression(), !2098)
  %94 = add i8 %90, -65, !dbg !2131
  %95 = icmp ult i8 %94, 26, !dbg !2131
  %96 = add nuw nsw i32 %93, 32, !dbg !2131
  %97 = select i1 %95, i32 %96, i32 %93, !dbg !2131
    #dbg_value(i32 107, !1279, !DIExpression(), !2101)
  %98 = icmp eq i32 %97, 107, !dbg !2103
  br i1 %98, label %99, label %7, !dbg !2132

99:                                               ; preds = %92
    #dbg_value(i64 8, !1257, !DIExpression(), !2096)
  %100 = getelementptr i8, ptr %15, i64 8, !dbg !2094
  %101 = load i8, ptr %100, align 1, !dbg !2094
  %102 = icmp eq i8 %101, 0, !dbg !2133
  br i1 %102, label %7, label %103, !dbg !2134

103:                                              ; preds = %99
  %104 = zext i8 %101 to i32, !dbg !2097
    #dbg_value(i32 %104, !1279, !DIExpression(), !2098)
  %105 = add i8 %101, -65, !dbg !2135
  %106 = icmp ult i8 %105, 26, !dbg !2135
  %107 = add nuw nsw i32 %104, 32, !dbg !2135
  %108 = select i1 %106, i32 %107, i32 %104, !dbg !2135
    #dbg_value(i32 117, !1279, !DIExpression(), !2101)
  %109 = icmp eq i32 %108, 117, !dbg !2103
  br i1 %109, label %356, label %7, !dbg !2136

110:                                              ; preds = %140
  %111 = add i64 %116, 1, !dbg !2137
    #dbg_value(i64 %111, !1254, !DIExpression(), !2139)
  %112 = getelementptr inbounds nuw i8, ptr %2, i64 %111, !dbg !2140
  %113 = load i8, ptr %112, align 1, !dbg !2140
  %114 = icmp eq i8 %113, 0, !dbg !2141
  br i1 %114, label %147, label %115, !dbg !2142, !llvm.loop !2143

115:                                              ; preds = %7, %110
  %116 = phi i64 [ %111, %110 ], [ 0, %7 ]
  %117 = getelementptr inbounds nuw i8, ptr %2, i64 %116, !dbg !2146
    #dbg_value(i64 %116, !1254, !DIExpression(), !2139)
    #dbg_value(i64 0, !1257, !DIExpression(), !2147)
  br label %118, !dbg !2148

118:                                              ; preds = %137, %115
  %119 = phi i64 [ %138, %137 ], [ 0, %115 ]
    #dbg_value(i64 %119, !1257, !DIExpression(), !2147)
  %120 = getelementptr i8, ptr %117, i64 %119, !dbg !2149
  %121 = load i8, ptr %120, align 1, !dbg !2149
  %122 = icmp eq i8 %121, 0, !dbg !2150
  br i1 %122, label %140, label %123, !dbg !2151

123:                                              ; preds = %118
  %124 = zext i8 %121 to i32, !dbg !2152
    #dbg_value(i32 %124, !1279, !DIExpression(), !2153)
  %125 = add i8 %121, -65, !dbg !2155
  %126 = icmp ult i8 %125, 26, !dbg !2155
  %127 = add nuw nsw i32 %124, 32, !dbg !2155
  %128 = select i1 %126, i32 %127, i32 %124, !dbg !2155
  %129 = getelementptr inbounds nuw i8, ptr @.str.20, i64 %119, !dbg !2156
  %130 = load i8, ptr %129, align 1, !dbg !2156
  %131 = zext i8 %130 to i32, !dbg !2157
    #dbg_value(i32 %131, !1279, !DIExpression(), !2158)
  %132 = add i8 %130, -65, !dbg !2160
  %133 = icmp ult i8 %132, 26, !dbg !2160
  %134 = add nuw nsw i32 %131, 32, !dbg !2160
  %135 = select i1 %133, i32 %134, i32 %131, !dbg !2160
  %136 = icmp eq i32 %128, %135, !dbg !2161
  br i1 %136, label %137, label %140, !dbg !2162

137:                                              ; preds = %123
  %138 = add nuw nsw i64 %119, 1, !dbg !2163
    #dbg_value(i64 %138, !1257, !DIExpression(), !2147)
  %139 = icmp eq i64 %138, 11, !dbg !2165
  br i1 %139, label %356, label %118, !dbg !2166, !llvm.loop !2167

140:                                              ; preds = %123, %118
  %141 = icmp eq i64 %119, 11, !dbg !2169
    #dbg_value(i64 %116, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2139)
  br i1 %141, label %356, label %110

142:                                              ; preds = %147, %157, %161, %168, %172, %179, %183, %190, %194, %201, %205, %212, %216, %223, %227, %234, %238
    #dbg_value(i64 %149, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2171)
  %143 = add i64 %149, 1, !dbg !2173
    #dbg_value(i64 %143, !1254, !DIExpression(), !2171)
  %144 = getelementptr inbounds nuw i8, ptr %2, i64 %143, !dbg !2174
  %145 = load i8, ptr %144, align 1, !dbg !2174
  %146 = icmp eq i8 %145, 0, !dbg !2175
  br i1 %146, label %250, label %147, !dbg !2176, !llvm.loop !2177

147:                                              ; preds = %110, %142
  %148 = phi i8 [ %145, %142 ], [ %5, %110 ], !dbg !2180
  %149 = phi i64 [ %143, %142 ], [ 0, %110 ]
  %150 = getelementptr inbounds nuw i8, ptr %2, i64 %149, !dbg !2181
    #dbg_value(i64 %149, !1254, !DIExpression(), !2171)
    #dbg_value(i64 0, !1257, !DIExpression(), !2182)
  %151 = zext i8 %148 to i32, !dbg !2183
    #dbg_value(i32 %151, !1279, !DIExpression(), !2184)
  %152 = add i8 %148, -65, !dbg !2186
  %153 = icmp ult i8 %152, 26, !dbg !2186
  %154 = add nuw nsw i32 %151, 32, !dbg !2186
  %155 = select i1 %153, i32 %154, i32 %151, !dbg !2186
    #dbg_value(i32 66, !1279, !DIExpression(), !2187)
  %156 = icmp eq i32 %155, 98, !dbg !2189
  br i1 %156, label %157, label %142, !dbg !2190

157:                                              ; preds = %147
    #dbg_value(i64 1, !1257, !DIExpression(), !2182)
  %158 = getelementptr i8, ptr %150, i64 1, !dbg !2180
  %159 = load i8, ptr %158, align 1, !dbg !2180
  %160 = icmp eq i8 %159, 0, !dbg !2191
  br i1 %160, label %142, label %161, !dbg !2192

161:                                              ; preds = %157
  %162 = zext i8 %159 to i32, !dbg !2183
    #dbg_value(i32 %162, !1279, !DIExpression(), !2184)
  %163 = add i8 %159, -65, !dbg !2193
  %164 = icmp ult i8 %163, 26, !dbg !2193
  %165 = add nuw nsw i32 %162, 32, !dbg !2193
  %166 = select i1 %164, i32 %165, i32 %162, !dbg !2193
    #dbg_value(i32 97, !1279, !DIExpression(), !2187)
  %167 = icmp eq i32 %166, 97, !dbg !2189
  br i1 %167, label %168, label %142, !dbg !2194

168:                                              ; preds = %161
    #dbg_value(i64 2, !1257, !DIExpression(), !2182)
  %169 = getelementptr i8, ptr %150, i64 2, !dbg !2180
  %170 = load i8, ptr %169, align 1, !dbg !2180
  %171 = icmp eq i8 %170, 0, !dbg !2195
  br i1 %171, label %142, label %172, !dbg !2196

172:                                              ; preds = %168
  %173 = zext i8 %170 to i32, !dbg !2183
    #dbg_value(i32 %173, !1279, !DIExpression(), !2184)
  %174 = add i8 %170, -65, !dbg !2197
  %175 = icmp ult i8 %174, 26, !dbg !2197
  %176 = add nuw nsw i32 %173, 32, !dbg !2197
  %177 = select i1 %175, i32 %176, i32 %173, !dbg !2197
    #dbg_value(i32 98, !1279, !DIExpression(), !2187)
  %178 = icmp eq i32 %177, 98, !dbg !2189
  br i1 %178, label %179, label %142, !dbg !2198

179:                                              ; preds = %172
    #dbg_value(i64 3, !1257, !DIExpression(), !2182)
  %180 = getelementptr i8, ptr %150, i64 3, !dbg !2180
  %181 = load i8, ptr %180, align 1, !dbg !2180
  %182 = icmp eq i8 %181, 0, !dbg !2199
  br i1 %182, label %142, label %183, !dbg !2200

183:                                              ; preds = %179
  %184 = zext i8 %181 to i32, !dbg !2183
    #dbg_value(i32 %184, !1279, !DIExpression(), !2184)
  %185 = add i8 %181, -65, !dbg !2201
  %186 = icmp ult i8 %185, 26, !dbg !2201
  %187 = add nuw nsw i32 %184, 32, !dbg !2201
  %188 = select i1 %186, i32 %187, i32 %184, !dbg !2201
    #dbg_value(i32 121, !1279, !DIExpression(), !2187)
  %189 = icmp eq i32 %188, 121, !dbg !2189
  br i1 %189, label %190, label %142, !dbg !2202

190:                                              ; preds = %183
    #dbg_value(i64 4, !1257, !DIExpression(), !2182)
  %191 = getelementptr i8, ptr %150, i64 4, !dbg !2180
  %192 = load i8, ptr %191, align 1, !dbg !2180
  %193 = icmp eq i8 %192, 0, !dbg !2203
  br i1 %193, label %142, label %194, !dbg !2204

194:                                              ; preds = %190
  %195 = zext i8 %192 to i32, !dbg !2183
    #dbg_value(i32 %195, !1279, !DIExpression(), !2184)
  %196 = add i8 %192, -65, !dbg !2205
  %197 = icmp ult i8 %196, 26, !dbg !2205
  %198 = add nuw nsw i32 %195, 32, !dbg !2205
  %199 = select i1 %197, i32 %198, i32 %195, !dbg !2205
    #dbg_value(i32 45, !1279, !DIExpression(), !2187)
  %200 = icmp eq i32 %199, 45, !dbg !2189
  br i1 %200, label %201, label %142, !dbg !2206

201:                                              ; preds = %194
    #dbg_value(i64 5, !1257, !DIExpression(), !2182)
  %202 = getelementptr i8, ptr %150, i64 5, !dbg !2180
  %203 = load i8, ptr %202, align 1, !dbg !2180
  %204 = icmp eq i8 %203, 0, !dbg !2207
  br i1 %204, label %142, label %205, !dbg !2208

205:                                              ; preds = %201
  %206 = zext i8 %203 to i32, !dbg !2183
    #dbg_value(i32 %206, !1279, !DIExpression(), !2184)
  %207 = add i8 %203, -65, !dbg !2209
  %208 = icmp ult i8 %207, 26, !dbg !2209
  %209 = add nuw nsw i32 %206, 32, !dbg !2209
  %210 = select i1 %208, i32 %209, i32 %206, !dbg !2209
    #dbg_value(i32 66, !1279, !DIExpression(), !2187)
  %211 = icmp eq i32 %210, 98, !dbg !2189
  br i1 %211, label %212, label %142, !dbg !2210

212:                                              ; preds = %205
    #dbg_value(i64 6, !1257, !DIExpression(), !2182)
  %213 = getelementptr i8, ptr %150, i64 6, !dbg !2180
  %214 = load i8, ptr %213, align 1, !dbg !2180
  %215 = icmp eq i8 %214, 0, !dbg !2211
  br i1 %215, label %142, label %216, !dbg !2212

216:                                              ; preds = %212
  %217 = zext i8 %214 to i32, !dbg !2183
    #dbg_value(i32 %217, !1279, !DIExpression(), !2184)
  %218 = add i8 %214, -65, !dbg !2213
  %219 = icmp ult i8 %218, 26, !dbg !2213
  %220 = add nuw nsw i32 %217, 32, !dbg !2213
  %221 = select i1 %219, i32 %220, i32 %217, !dbg !2213
    #dbg_value(i32 97, !1279, !DIExpression(), !2187)
  %222 = icmp eq i32 %221, 97, !dbg !2189
  br i1 %222, label %223, label %142, !dbg !2214

223:                                              ; preds = %216
    #dbg_value(i64 7, !1257, !DIExpression(), !2182)
  %224 = getelementptr i8, ptr %150, i64 7, !dbg !2180
  %225 = load i8, ptr %224, align 1, !dbg !2180
  %226 = icmp eq i8 %225, 0, !dbg !2215
  br i1 %226, label %142, label %227, !dbg !2216

227:                                              ; preds = %223
  %228 = zext i8 %225 to i32, !dbg !2183
    #dbg_value(i32 %228, !1279, !DIExpression(), !2184)
  %229 = add i8 %225, -65, !dbg !2217
  %230 = icmp ult i8 %229, 26, !dbg !2217
  %231 = add nuw nsw i32 %228, 32, !dbg !2217
  %232 = select i1 %230, i32 %231, i32 %228, !dbg !2217
    #dbg_value(i32 98, !1279, !DIExpression(), !2187)
  %233 = icmp eq i32 %232, 98, !dbg !2189
  br i1 %233, label %234, label %142, !dbg !2218

234:                                              ; preds = %227
    #dbg_value(i64 8, !1257, !DIExpression(), !2182)
  %235 = getelementptr i8, ptr %150, i64 8, !dbg !2180
  %236 = load i8, ptr %235, align 1, !dbg !2180
  %237 = icmp eq i8 %236, 0, !dbg !2219
  br i1 %237, label %142, label %238, !dbg !2220

238:                                              ; preds = %234
  %239 = zext i8 %236 to i32, !dbg !2183
    #dbg_value(i32 %239, !1279, !DIExpression(), !2184)
  %240 = add i8 %236, -65, !dbg !2221
  %241 = icmp ult i8 %240, 26, !dbg !2221
  %242 = add nuw nsw i32 %239, 32, !dbg !2221
  %243 = select i1 %241, i32 %242, i32 %239, !dbg !2221
    #dbg_value(i32 121, !1279, !DIExpression(), !2187)
  %244 = icmp eq i32 %243, 121, !dbg !2189
  br i1 %244, label %356, label %142, !dbg !2222

245:                                              ; preds = %250, %260, %264, %271, %275
    #dbg_value(i64 %252, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2223)
  %246 = add i64 %252, 1, !dbg !2226
    #dbg_value(i64 %246, !1254, !DIExpression(), !2223)
  %247 = getelementptr inbounds nuw i8, ptr %2, i64 %246, !dbg !2227
  %248 = load i8, ptr %247, align 1, !dbg !2227
  %249 = icmp eq i8 %248, 0, !dbg !2228
  br i1 %249, label %282, label %250, !dbg !2229, !llvm.loop !2230

250:                                              ; preds = %142, %245
  %251 = phi i8 [ %248, %245 ], [ %5, %142 ], !dbg !2233
  %252 = phi i64 [ %246, %245 ], [ 0, %142 ]
  %253 = getelementptr inbounds nuw i8, ptr %2, i64 %252, !dbg !2234
    #dbg_value(i64 %252, !1254, !DIExpression(), !2223)
    #dbg_value(i64 0, !1257, !DIExpression(), !2235)
  %254 = zext i8 %251 to i32, !dbg !2236
    #dbg_value(i32 %254, !1279, !DIExpression(), !2237)
  %255 = add i8 %251, -65, !dbg !2239
  %256 = icmp ult i8 %255, 26, !dbg !2239
  %257 = add nuw nsw i32 %254, 32, !dbg !2239
  %258 = select i1 %256, i32 %257, i32 %254, !dbg !2239
    #dbg_value(i32 66, !1279, !DIExpression(), !2240)
  %259 = icmp eq i32 %258, 98, !dbg !2242
  br i1 %259, label %260, label %245, !dbg !2243

260:                                              ; preds = %250
    #dbg_value(i64 1, !1257, !DIExpression(), !2235)
  %261 = getelementptr i8, ptr %253, i64 1, !dbg !2233
  %262 = load i8, ptr %261, align 1, !dbg !2233
  %263 = icmp eq i8 %262, 0, !dbg !2244
  br i1 %263, label %245, label %264, !dbg !2245

264:                                              ; preds = %260
  %265 = zext i8 %262 to i32, !dbg !2236
    #dbg_value(i32 %265, !1279, !DIExpression(), !2237)
  %266 = add i8 %262, -65, !dbg !2246
  %267 = icmp ult i8 %266, 26, !dbg !2246
  %268 = add nuw nsw i32 %265, 32, !dbg !2246
  %269 = select i1 %267, i32 %268, i32 %265, !dbg !2246
    #dbg_value(i32 117, !1279, !DIExpression(), !2240)
  %270 = icmp eq i32 %269, 117, !dbg !2242
  br i1 %270, label %271, label %245, !dbg !2247

271:                                              ; preds = %264
    #dbg_value(i64 2, !1257, !DIExpression(), !2235)
  %272 = getelementptr i8, ptr %253, i64 2, !dbg !2233
  %273 = load i8, ptr %272, align 1, !dbg !2233
  %274 = icmp eq i8 %273, 0, !dbg !2248
  br i1 %274, label %245, label %275, !dbg !2249

275:                                              ; preds = %271
  %276 = zext i8 %273 to i32, !dbg !2236
    #dbg_value(i32 %276, !1279, !DIExpression(), !2237)
  %277 = add i8 %273, -65, !dbg !2250
  %278 = icmp ult i8 %277, 26, !dbg !2250
  %279 = add nuw nsw i32 %276, 32, !dbg !2250
  %280 = select i1 %278, i32 %279, i32 %276, !dbg !2250
    #dbg_value(i32 117, !1279, !DIExpression(), !2240)
  %281 = icmp eq i32 %280, 117, !dbg !2242
  br i1 %281, label %356, label %245, !dbg !2251

282:                                              ; preds = %245
  %283 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.23) #14, !dbg !2252
  %284 = icmp eq i32 %283, 0, !dbg !2253
  br i1 %284, label %285, label %356, !dbg !2254

285:                                              ; preds = %282
  %286 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.24) #14, !dbg !2255
  %287 = icmp eq i32 %286, 0, !dbg !2256
  br i1 %287, label %288, label %356, !dbg !2257

288:                                              ; preds = %285
  %289 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.25) #14, !dbg !2258
  %290 = icmp eq i32 %289, 0, !dbg !2259
  br i1 %290, label %291, label %356, !dbg !2260

291:                                              ; preds = %288
  %292 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.26) #14, !dbg !2261
  %293 = icmp eq i32 %292, 0, !dbg !2263
  br i1 %293, label %294, label %356, !dbg !2264

294:                                              ; preds = %291
  %295 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.27) #14, !dbg !2265
  %296 = icmp eq i32 %295, 0, !dbg !2267
  br i1 %296, label %297, label %356, !dbg !2268

297:                                              ; preds = %294
  %298 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.28) #14, !dbg !2269
  %299 = icmp eq i32 %298, 0, !dbg !2270
  br i1 %299, label %300, label %356, !dbg !2271

300:                                              ; preds = %297
  %301 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.29) #14, !dbg !2272
  %302 = icmp eq i32 %301, 0, !dbg !2273
  br i1 %302, label %303, label %356, !dbg !2274

303:                                              ; preds = %300
  %304 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.30) #14, !dbg !2275
  %305 = icmp eq i32 %304, 0, !dbg !2277
  br i1 %305, label %312, label %306, !dbg !2278

306:                                              ; preds = %303
  %307 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.31) #14, !dbg !2279
  %308 = icmp eq i32 %307, 0, !dbg !2280
  br i1 %308, label %309, label %356, !dbg !2281

309:                                              ; preds = %306
  %310 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.32) #14, !dbg !2282
  %311 = xor i32 %310, 1, !dbg !2283
  br label %356, !dbg !2283

312:                                              ; preds = %303
  %313 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.33) #14, !dbg !2284
  %314 = icmp eq i32 %313, 0, !dbg !2286
  br i1 %314, label %315, label %356, !dbg !2287

315:                                              ; preds = %312
  %316 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.34) #14, !dbg !2288
  %317 = icmp eq i32 %316, 0, !dbg !2290
  br i1 %317, label %318, label %356, !dbg !2291

318:                                              ; preds = %315
  %319 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.35) #14, !dbg !2292
  %320 = icmp eq i32 %319, 0, !dbg !2293
  br i1 %320, label %321, label %356, !dbg !2294

321:                                              ; preds = %318
  %322 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.36) #14, !dbg !2295
  %323 = icmp eq i32 %322, 0, !dbg !2297
  br i1 %323, label %324, label %356, !dbg !2298

324:                                              ; preds = %321
  %325 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.37) #14, !dbg !2299
  %326 = icmp eq i32 %325, 0, !dbg !2300
  br i1 %326, label %327, label %356, !dbg !2301

327:                                              ; preds = %324
  %328 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.38) #14, !dbg !2302
  %329 = icmp eq i32 %328, 0, !dbg !2303
  br i1 %329, label %330, label %356, !dbg !2304

330:                                              ; preds = %327
  %331 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.39) #14, !dbg !2305
  %332 = icmp eq i32 %331, 0, !dbg !2306
  br i1 %332, label %333, label %356, !dbg !2307

333:                                              ; preds = %330
  %334 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.40) #14, !dbg !2308
  %335 = icmp eq i32 %334, 0, !dbg !2309
  br i1 %335, label %336, label %356, !dbg !2310

336:                                              ; preds = %333
  %337 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.41) #14, !dbg !2311
  %338 = icmp eq i32 %337, 0, !dbg !2313
  br i1 %338, label %339, label %356, !dbg !2314

339:                                              ; preds = %336
  %340 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.42) #14, !dbg !2315
  %341 = icmp eq i32 %340, 0, !dbg !2316
  br i1 %341, label %342, label %356, !dbg !2317

342:                                              ; preds = %339
  %343 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.43) #14, !dbg !2318
  %344 = icmp eq i32 %343, 0, !dbg !2319
  br i1 %344, label %345, label %356, !dbg !2320

345:                                              ; preds = %342
  %346 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.44) #14, !dbg !2321
  %347 = icmp eq i32 %346, 0, !dbg !2322
  br i1 %347, label %348, label %356, !dbg !2323

348:                                              ; preds = %345
  %349 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.45) #14, !dbg !2324
  %350 = icmp eq i32 %349, 0, !dbg !2325
  br i1 %350, label %351, label %356, !dbg !2326

351:                                              ; preds = %348
  %352 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.46) #14, !dbg !2327
  %353 = icmp eq i32 %352, 0, !dbg !2329
  br i1 %353, label %354, label %356, !dbg !2330

354:                                              ; preds = %351
  %355 = tail call fastcc i32 @blood_has(ptr noundef nonnull %2, ptr noundef nonnull @.str.47) #14, !dbg !2331
  br label %356, !dbg !2332

356:                                              ; preds = %103, %140, %137, %238, %275, %309, %354, %351, %336, %339, %342, %345, %348, %321, %324, %327, %330, %333, %315, %318, %312, %306, %294, %297, %300, %291, %282, %285, %288, %1, %4
  %357 = phi i32 [ 1, %351 ], [ 0, %1 ], [ %355, %354 ], [ 0, %140 ], [ 1, %291 ], [ 1, %294 ], [ 0, %306 ], [ 1, %275 ], [ 1, %315 ], [ 1, %321 ], [ 1, %336 ], [ 0, %4 ], [ 0, %137 ], [ 0, %238 ], [ 1, %288 ], [ 1, %285 ], [ 1, %282 ], [ 1, %300 ], [ 1, %297 ], [ %311, %309 ], [ 1, %312 ], [ 1, %318 ], [ 1, %333 ], [ 1, %330 ], [ 1, %327 ], [ 1, %324 ], [ 1, %348 ], [ 1, %345 ], [ 1, %342 ], [ 1, %339 ], [ 0, %103 ], !dbg !2076
  ret i32 %357, !dbg !2333
}

; Function Attrs: noimplicitfloat
declare !dbg !2334 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2337 dso_local i32 @Port_Fx_Enabled() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2338 dso_local ptr @Port_CharaName(i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define internal fastcc range(i32 0, 2) i32 @blood_has(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(none) %1) unnamed_addr #5 !dbg !1248 {
    #dbg_value(ptr %0, !1252, !DIExpression(), !2341)
    #dbg_value(ptr %1, !1253, !DIExpression(), !2341)
    #dbg_value(i64 0, !1247, !DIExpression(), !2341)
  br label %3, !dbg !2342

3:                                                ; preds = %3, %2
  %4 = phi i64 [ 0, %2 ], [ %8, %3 ], !dbg !2341
    #dbg_value(i64 %4, !1247, !DIExpression(), !2341)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 %4, !dbg !2343
  %6 = load i8, ptr %5, align 1, !dbg !2343
  %7 = icmp eq i8 %6, 0, !dbg !2344
  %8 = add i64 %4, 1, !dbg !2345
    #dbg_value(i64 %8, !1247, !DIExpression(), !2341)
  br i1 %7, label %9, label %3, !dbg !2346, !llvm.loop !2347

9:                                                ; preds = %3
  %10 = icmp eq ptr %0, null, !dbg !2349
  br i1 %10, label %48, label %11, !dbg !2350

11:                                               ; preds = %9
  %12 = load i8, ptr %0, align 1, !dbg !2351
  %13 = icmp eq i8 %12, 0, !dbg !2352
  %14 = icmp eq i64 %4, 0
  %15 = or i1 %14, %13, !dbg !2353
  br i1 %15, label %48, label %21, !dbg !2353

16:                                               ; preds = %46
  %17 = add i64 %22, 1, !dbg !2354
    #dbg_value(i64 %17, !1254, !DIExpression(), !2341)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 %17, !dbg !2355
  %19 = load i8, ptr %18, align 1, !dbg !2355
  %20 = icmp eq i8 %19, 0, !dbg !2356
  br i1 %20, label %48, label %21, !dbg !2357, !llvm.loop !2358

21:                                               ; preds = %11, %16
  %22 = phi i64 [ %17, %16 ], [ 0, %11 ]
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 %22, !dbg !2361
    #dbg_value(i64 %22, !1254, !DIExpression(), !2341)
    #dbg_value(i64 0, !1257, !DIExpression(), !2362)
  br label %24, !dbg !2363

24:                                               ; preds = %21, %43
  %25 = phi i64 [ %44, %43 ], [ 0, %21 ]
    #dbg_value(i64 %25, !1257, !DIExpression(), !2362)
  %26 = getelementptr i8, ptr %23, i64 %25, !dbg !2364
  %27 = load i8, ptr %26, align 1, !dbg !2364
  %28 = icmp eq i8 %27, 0, !dbg !2365
  br i1 %28, label %46, label %29, !dbg !2366

29:                                               ; preds = %24
  %30 = zext i8 %27 to i32, !dbg !2367
    #dbg_value(i32 %30, !1279, !DIExpression(), !2368)
  %31 = add i8 %27, -65, !dbg !2370
  %32 = icmp ult i8 %31, 26, !dbg !2370
  %33 = add nuw nsw i32 %30, 32, !dbg !2370
  %34 = select i1 %32, i32 %33, i32 %30, !dbg !2370
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 %25, !dbg !2371
  %36 = load i8, ptr %35, align 1, !dbg !2371
  %37 = zext i8 %36 to i32, !dbg !2372
    #dbg_value(i32 %37, !1279, !DIExpression(), !2373)
  %38 = add i8 %36, -65, !dbg !2375
  %39 = icmp ult i8 %38, 26, !dbg !2375
  %40 = add nuw nsw i32 %37, 32, !dbg !2375
  %41 = select i1 %39, i32 %40, i32 %37, !dbg !2375
  %42 = icmp eq i32 %34, %41, !dbg !2376
  br i1 %42, label %43, label %46, !dbg !2377

43:                                               ; preds = %29
  %44 = add nuw i64 %25, 1, !dbg !2378
    #dbg_value(i64 %44, !1257, !DIExpression(), !2362)
  %45 = icmp eq i64 %44, %4, !dbg !2379
  br i1 %45, label %48, label %24, !dbg !2380, !llvm.loop !2381

46:                                               ; preds = %29, %24
  %47 = icmp eq i64 %25, %4, !dbg !2383
    #dbg_value(i64 %22, !1254, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2341)
  br i1 %47, label %48, label %16

48:                                               ; preds = %46, %16, %43, %9, %11
  %49 = phi i32 [ 0, %9 ], [ 0, %11 ], [ 1, %43 ], [ 1, %46 ], [ 0, %16 ], !dbg !2341
  ret i32 %49, !dbg !2384
}

; Function Attrs: noimplicitfloat
declare !dbg !2385 dso_local i32 @Port_StoryVisualObjectId(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryMouthPose(i32 noundef %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #0 !dbg !2386 {
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !2410
    #dbg_assign(i1 poison, !2397, !DIExpression(), !2410, ptr %4, !DIExpression(), !2411)
  %5 = alloca %struct.Mtx44, align 4, !DIAssignID !2412
    #dbg_assign(i1 poison, !2404, !DIExpression(), !2412, ptr %5, !DIExpression(), !2411)
    #dbg_value(i32 %0, !2391, !DIExpression(), !2411)
    #dbg_value(ptr %1, !2392, !DIExpression(), !2411)
    #dbg_value(ptr %2, !2393, !DIExpression(), !2411)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2413
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2413
  %6 = icmp ugt i32 %0, 15, !dbg !2414
  br i1 %6, label %94, label %7, !dbg !2414

7:                                                ; preds = %3
  %8 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !2416
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2417
    #dbg_value(ptr addrspace(271) %9, !2394, !DIExpression(), !2411)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2418
  br i1 %10, label %94, label %11, !dbg !2419

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !2420
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2420
  %14 = tail call i32 @Port_StoryVisualObjectId(i32 noundef %0, i32 noundef %13) #12, !dbg !2421
    #dbg_value(i32 %14, !2407, !DIExpression(), !2411)
  call void @BtlCharApi_GetNodeMtx(i32 noundef %14, i32 noundef 49, ptr noundef nonnull %4) #12, !dbg !2422
  call void @BtlCharApi_GetNodeMtx(i32 noundef %14, i32 noundef 47, ptr noundef nonnull %5) #12, !dbg !2423
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !2424
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2425
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !2426
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !2426
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !2426
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !2426
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !2426
    #dbg_value(float %17, !2395, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
    #dbg_value(float %19, !2395, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
    #dbg_value(float %21, !2395, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
    #dbg_value(float poison, !2395, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2411)
  %22 = load i32, ptr addrspace(271) %12, align 4, !dbg !2427
  %23 = call float @BtlCharApi_GetHeight(i32 noundef %22) #12, !dbg !2428
    #dbg_value(float %23, !2405, !DIExpression(), !2411)
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !2429
  %25 = load float, ptr %24, align 4, !dbg !2429
    #dbg_value(float poison, !2396, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !2430
  %27 = load float, ptr %26, align 4, !dbg !2430
    #dbg_value(float poison, !2396, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 40, !dbg !2431
  %29 = load float, ptr %28, align 4, !dbg !2431
    #dbg_value(float poison, !2396, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
  %30 = fmul float %25, %25, !dbg !2432
  %31 = fmul float %27, %27, !dbg !2433
  %32 = fadd float %30, %31, !dbg !2434
  %33 = fmul float %29, %29, !dbg !2435
  %34 = fadd float %32, %33, !dbg !2436
  %35 = call float @Port_sqrtf(float noundef %34) #12, !dbg !2437
    #dbg_value(float %35, !2406, !DIExpression(), !2411)
  %36 = fcmp ogt float %35, 0x3F50624DC0000000, !dbg !2438
  br i1 %36, label %37, label %94, !dbg !2440

37:                                               ; preds = %11
  %38 = fneg float %29, !dbg !2441
    #dbg_value(float %38, !2396, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
  %39 = fneg float %27, !dbg !2442
    #dbg_value(float %39, !2396, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
  %40 = fneg float %25, !dbg !2443
    #dbg_value(float %40, !2396, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
  %41 = fdiv float %40, %35, !dbg !2444
    #dbg_value(float %41, !2396, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
  %42 = fdiv float %39, %35, !dbg !2445
    #dbg_value(float %42, !2396, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
  %43 = fdiv float %38, %35, !dbg !2446
    #dbg_value(float %43, !2396, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
  %44 = load i32, ptr addrspace(271) %12, align 4, !dbg !2447
  %45 = call float @BtlCharApi_GetGroundY(i32 noundef %44) #12, !dbg !2448
    #dbg_value(float %45, !2396, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2411)
  %46 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2449
  %47 = load float, ptr %46, align 4, !dbg !2449
  %48 = fmul float %47, %47, !dbg !2450
  %49 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !2451
  %50 = load float, ptr %49, align 4, !dbg !2451
  %51 = fmul float %50, %50, !dbg !2452
  %52 = fadd float %48, %51, !dbg !2453
  %53 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !2454
  %54 = load float, ptr %53, align 4, !dbg !2454
  %55 = fmul float %54, %54, !dbg !2455
  %56 = fadd float %52, %55, !dbg !2456
  %57 = call float @Port_sqrtf(float noundef %56) #12, !dbg !2457
    #dbg_value(float %57, !2408, !DIExpression(), !2458)
  %58 = fcmp ogt float %57, 0x3F50624DC0000000, !dbg !2459
  br i1 %58, label %59, label %75, !dbg !2461

59:                                               ; preds = %37
  %60 = load float, ptr %46, align 4, !dbg !2462
  %61 = fdiv float %60, %57, !dbg !2464
  %62 = fmul float %23, %61, !dbg !2465
  %63 = fmul float %62, 0x3FB47AE140000000, !dbg !2466
  %64 = fadd float %17, %63, !dbg !2467
    #dbg_value(float %64, !2395, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
  %65 = load float, ptr %49, align 4, !dbg !2468
  %66 = fdiv float %65, %57, !dbg !2469
  %67 = fmul float %23, %66, !dbg !2470
  %68 = fmul float %67, 0x3FB47AE140000000, !dbg !2471
  %69 = fadd float %19, %68, !dbg !2472
    #dbg_value(float %69, !2395, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
  %70 = load float, ptr %53, align 4, !dbg !2473
  %71 = fdiv float %70, %57, !dbg !2474
  %72 = fmul float %23, %71, !dbg !2475
  %73 = fmul float %72, 0x3FB47AE140000000, !dbg !2476
  %74 = fadd float %21, %73, !dbg !2477
    #dbg_value(float %74, !2395, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
  br label %75, !dbg !2478

75:                                               ; preds = %59, %37
  %76 = phi float [ %64, %59 ], [ %17, %37 ], !dbg !2411
  %77 = phi float [ %69, %59 ], [ %19, %37 ], !dbg !2411
  %78 = phi float [ %74, %59 ], [ %21, %37 ], !dbg !2411
    #dbg_value(float %78, !2395, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
    #dbg_value(float %77, !2395, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
    #dbg_value(float %76, !2395, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
  %79 = fmul float %23, %41, !dbg !2479
  %80 = fmul float %79, 0x3FA1EB8500000000, !dbg !2480
  %81 = fadd float %80, %76, !dbg !2481
    #dbg_value(float %81, !2395, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2411)
  %82 = fmul float %23, %42, !dbg !2482
  %83 = fmul float %82, 0x3FA1EB8500000000, !dbg !2483
  %84 = fadd float %83, %77, !dbg !2484
    #dbg_value(float %84, !2395, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2411)
  %85 = fmul float %23, %43, !dbg !2485
  %86 = fmul float %85, 0x3FA1EB8500000000, !dbg !2486
  %87 = fadd float %86, %78, !dbg !2487
    #dbg_value(float %87, !2395, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2411)
    #dbg_value(float 1.000000e+00, !2395, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2411)
  store float %81, ptr %1, align 4, !dbg !2488
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2488
  store float %84, ptr %88, align 4, !dbg !2488
  %89 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2488
  store float %87, ptr %89, align 4, !dbg !2488
  %90 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2488
  store float 1.000000e+00, ptr %90, align 4, !dbg !2488
  store float %41, ptr %2, align 4, !dbg !2489
  %91 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2489
  store float %42, ptr %91, align 4, !dbg !2489
  %92 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2489
  store float %43, ptr %92, align 4, !dbg !2489
  %93 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2489
  store float %45, ptr %93, align 4, !dbg !2489
  br label %94, !dbg !2490

94:                                               ; preds = %11, %3, %7, %75
  %95 = phi i32 [ 0, %3 ], [ 1, %75 ], [ 0, %7 ], [ 0, %11 ], !dbg !2411
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2491
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2491
  ret i32 %95, !dbg !2492
}

; Function Attrs: noimplicitfloat
declare !dbg !2493 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !2496 dso_local void @Port_Fx_SetTint(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2497 dso_local void @Port_Fx_WorldMouthSpit(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2502 dso_local void @Port_Fx_ResetTint() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_SetFxBit(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2503 {
    #dbg_value(ptr %0, !2505, !DIExpression(), !2507)
    #dbg_value(i32 %1, !2506, !DIExpression(), !2507)
  %3 = and i32 %1, 7, !dbg !2508
  %4 = shl nuw nsw i32 1, %3, !dbg !2509
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !2510
  %6 = ashr i32 %1, 3, !dbg !2511
  %7 = sext i32 %6 to i64, !dbg !2512
  %8 = getelementptr inbounds i8, ptr %5, i64 %7, !dbg !2512
  %9 = load i8, ptr %8, align 1, !dbg !2513
  %10 = trunc nuw i32 %4 to i8, !dbg !2514
  %11 = or i8 %9, %10, !dbg !2514
  store i8 %11, ptr %8, align 1, !dbg !2515
  ret void, !dbg !2516
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlChar_ClearFxBit(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !2517 {
    #dbg_value(ptr %0, !2519, !DIExpression(), !2522)
    #dbg_value(i32 %1, !2520, !DIExpression(), !2522)
  %3 = and i32 %1, 7, !dbg !2523
  %4 = shl nuw nsw i32 1, %3, !dbg !2524
    #dbg_value(i32 %4, !2521, !DIExpression(), !2522)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !2525
  %6 = ashr i32 %1, 3, !dbg !2526
  %7 = sext i32 %6 to i64, !dbg !2527
  %8 = getelementptr inbounds i8, ptr %5, i64 %7, !dbg !2527
  %9 = load i8, ptr %8, align 1, !dbg !2528
  %10 = trunc nuw i32 %4 to i8, !dbg !2529
  %11 = xor i8 %10, -1, !dbg !2529
  %12 = and i8 %9, %11, !dbg !2529
  store i8 %12, ptr %8, align 1, !dbg !2530
  ret void, !dbg !2531
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_TestFxBit(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2532 {
    #dbg_value(ptr %0, !2536, !DIExpression(), !2539)
    #dbg_value(i32 %1, !2537, !DIExpression(), !2539)
  %3 = and i32 %1, 7, !dbg !2540
    #dbg_value(!DIArgList(i32 1, i32 %3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2539)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !2541
  %5 = ashr i32 %1, 3, !dbg !2542
  %6 = sext i32 %5 to i64, !dbg !2543
  %7 = getelementptr inbounds i8, ptr %4, i64 %6, !dbg !2543
  %8 = load i8, ptr %7, align 1, !dbg !2543
  %9 = zext i8 %8 to i32, !dbg !2543
  %10 = lshr i32 %9, %3, !dbg !2544
  %11 = and i32 %10, 1, !dbg !2544
  ret i32 %11, !dbg !2545
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_TestPrevFxBit(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2546 {
    #dbg_value(ptr %0, !2548, !DIExpression(), !2551)
    #dbg_value(i32 %1, !2549, !DIExpression(), !2551)
  %3 = and i32 %1, 7, !dbg !2552
    #dbg_value(!DIArgList(i32 1, i32 %3), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2551)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !2553
  %5 = ashr i32 %1, 3, !dbg !2554
  %6 = sext i32 %5 to i64, !dbg !2555
  %7 = getelementptr inbounds i8, ptr %4, i64 %6, !dbg !2555
  %8 = load i8, ptr %7, align 1, !dbg !2555
  %9 = zext i8 %8 to i32, !dbg !2555
  %10 = lshr i32 %9, %3, !dbg !2556
  %11 = and i32 %10, 1, !dbg !2556
  ret i32 %11, !dbg !2557
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_IsFxBitNew(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2558 {
    #dbg_value(ptr %0, !2560, !DIExpression(), !2563)
    #dbg_value(i32 %1, !2561, !DIExpression(), !2563)
    #dbg_value(i32 0, !2562, !DIExpression(), !2563)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2564)
    #dbg_value(i32 %1, !2537, !DIExpression(), !2564)
  %3 = and i32 %1, 7, !dbg !2567
    #dbg_value(!DIArgList(i32 1, i32 %3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2564)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !2568
  %5 = ashr i32 %1, 3, !dbg !2569
  %6 = sext i32 %5 to i64, !dbg !2570
  %7 = getelementptr inbounds i8, ptr %4, i64 %6, !dbg !2570
  %8 = load i8, ptr %7, align 1, !dbg !2570
  %9 = zext i8 %8 to i32, !dbg !2570
  %10 = shl nuw nsw i32 1, %3, !dbg !2571
  %11 = and i32 %10, %9, !dbg !2571
  %12 = icmp eq i32 %11, 0, !dbg !2571
  br i1 %12, label %21, label %13, !dbg !2572

13:                                               ; preds = %2
    #dbg_value(ptr %0, !2548, !DIExpression(), !2573)
    #dbg_value(i32 %1, !2549, !DIExpression(), !2573)
    #dbg_value(!DIArgList(i32 1, i32 %3), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2573)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !2576
  %15 = getelementptr inbounds i8, ptr %14, i64 %6, !dbg !2577
  %16 = load i8, ptr %15, align 1, !dbg !2577
  %17 = zext i8 %16 to i32, !dbg !2577
  %18 = lshr i32 %17, %3, !dbg !2578
  %19 = and i32 %18, 1, !dbg !2578
  %20 = xor i32 %19, 1, !dbg !2579
    #dbg_value(i32 %20, !2562, !DIExpression(), !2563)
  br label %21, !dbg !2580

21:                                               ; preds = %13, %2
  %22 = phi i32 [ %20, %13 ], [ 0, %2 ], !dbg !2563
    #dbg_value(i32 %22, !2562, !DIExpression(), !2563)
  ret i32 %22, !dbg !2581
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlChar_IsFxBitEnded(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #8 !dbg !2582 {
    #dbg_value(ptr %0, !2584, !DIExpression(), !2587)
    #dbg_value(i32 %1, !2585, !DIExpression(), !2587)
    #dbg_value(i32 0, !2586, !DIExpression(), !2587)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2588)
    #dbg_value(i32 %1, !2537, !DIExpression(), !2588)
  %3 = and i32 %1, 7, !dbg !2591
    #dbg_value(!DIArgList(i32 1, i32 %3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2588)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !2592
  %5 = ashr i32 %1, 3, !dbg !2593
  %6 = sext i32 %5 to i64, !dbg !2594
  %7 = getelementptr inbounds i8, ptr %4, i64 %6, !dbg !2594
  %8 = load i8, ptr %7, align 1, !dbg !2594
  %9 = zext i8 %8 to i32, !dbg !2594
  %10 = shl nuw nsw i32 1, %3, !dbg !2595
  %11 = and i32 %10, %9, !dbg !2595
  %12 = icmp eq i32 %11, 0, !dbg !2595
  br i1 %12, label %13, label %20, !dbg !2596

13:                                               ; preds = %2
    #dbg_value(ptr %0, !2548, !DIExpression(), !2597)
    #dbg_value(i32 %1, !2549, !DIExpression(), !2597)
    #dbg_value(!DIArgList(i32 1, i32 %3), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2597)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !2600
  %15 = getelementptr inbounds i8, ptr %14, i64 %6, !dbg !2601
  %16 = load i8, ptr %15, align 1, !dbg !2601
  %17 = zext i8 %16 to i32, !dbg !2601
  %18 = lshr i32 %17, %3, !dbg !2602
  %19 = and i32 %18, 1, !dbg !2602
    #dbg_value(i32 %19, !2586, !DIExpression(), !2587)
  br label %20, !dbg !2603

20:                                               ; preds = %13, %2
  %21 = phi i32 [ 0, %2 ], [ %19, %13 ], !dbg !2587
    #dbg_value(i32 %21, !2586, !DIExpression(), !2587)
  ret i32 %21, !dbg !2604
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlChar_GetHitSoundLine(i32 noundef %0) local_unnamed_addr #0 !dbg !2605 {
    #dbg_value(i32 %0, !2607, !DIExpression(), !2608)
  switch i32 %0, label %9 [
    i32 8, label %8
    i32 1, label %2
    i32 2, label %2
    i32 3, label %2
    i32 4, label %2
    i32 5, label %4
    i32 9, label %4
    i32 10, label %4
    i32 11, label %4
    i32 12, label %4
    i32 6, label %10
    i32 7, label %7
  ], !dbg !2609

2:                                                ; preds = %1, %1, %1, %1
  %3 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #12, !dbg !2610
  br label %10, !dbg !2612

4:                                                ; preds = %1, %1, %1, %1, %1
  %5 = tail call i32 @BtlChar_FrameMod(i32 noundef 3) #12, !dbg !2613
  %6 = add nsw i32 %5, 6, !dbg !2614
  br label %10, !dbg !2615

7:                                                ; preds = %1
  br label %10, !dbg !2616

8:                                                ; preds = %1
  br label %10, !dbg !2617

9:                                                ; preds = %1
  br label %10, !dbg !2618

10:                                               ; preds = %1, %9, %8, %7, %4, %2
  %11 = phi i32 [ -1, %9 ], [ 42, %8 ], [ %3, %2 ], [ %6, %4 ], [ 41, %7 ], [ 40, %1 ], !dbg !2608
  ret i32 %11, !dbg !2619
}

; Function Attrs: noimplicitfloat
declare !dbg !2620 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_SpawnFxBits3C(ptr noundef %0) local_unnamed_addr #0 !dbg !2621 {
  %2 = alloca %struct.BtlMemberAuraReq, align 4, !DIAssignID !2641
    #dbg_assign(i1 poison, !2626, !DIExpression(), !2641, ptr %2, !DIExpression(), !2642)
    #dbg_value(ptr %0, !2625, !DIExpression(), !2642)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2643
    #dbg_value(i32 -1, !2637, !DIExpression(), !2642)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2644)
    #dbg_value(i32 60, !2537, !DIExpression(), !2644)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2644)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4713, !dbg !2647
  %4 = load i8, ptr %3, align 1, !dbg !2647
  %5 = zext i8 %4 to i32, !dbg !2647
  %6 = lshr i32 %5, 4, !dbg !2648
  %7 = and i32 %6, 1, !dbg !2648
  %8 = add nsw i32 %7, -1, !dbg !2648
    #dbg_value(i32 %8, !2637, !DIExpression(), !2642)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2649)
    #dbg_value(i32 61, !2537, !DIExpression(), !2649)
    #dbg_value(!DIArgList(i32 1, i32 5), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2649)
  %9 = and i32 %5, 32, !dbg !2652
  %10 = icmp eq i32 %9, 0, !dbg !2652
  %11 = select i1 %10, i32 %8, i32 1, !dbg !2653
    #dbg_value(i32 %11, !2637, !DIExpression(), !2642)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2654)
    #dbg_value(i32 62, !2537, !DIExpression(), !2654)
    #dbg_value(!DIArgList(i32 1, i32 6), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2654)
  %12 = and i32 %5, 64, !dbg !2657
  %13 = icmp eq i32 %12, 0, !dbg !2657
  %14 = select i1 %13, i32 %11, i32 2, !dbg !2658
    #dbg_value(i32 %14, !2637, !DIExpression(), !2642)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2659)
    #dbg_value(i32 63, !2537, !DIExpression(), !2659)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2659)
  %15 = icmp sgt i8 %4, -1, !dbg !2662
  %16 = select i1 %15, i32 %14, i32 3, !dbg !2663
    #dbg_value(i32 %16, !2637, !DIExpression(), !2642)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2664)
    #dbg_value(i32 64, !2537, !DIExpression(), !2664)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2664)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4714, !dbg !2667
  %18 = load i8, ptr %17, align 1, !dbg !2667
  %19 = and i8 %18, 1, !dbg !2668
  %20 = icmp eq i8 %19, 0, !dbg !2669
  %21 = select i1 %20, i32 %16, i32 4, !dbg !2670
    #dbg_value(i32 %21, !2637, !DIExpression(), !2642)
  %22 = icmp sgt i32 %21, -1, !dbg !2671
  br i1 %22, label %23, label %51, !dbg !2672

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2673
  %25 = load i32, ptr %24, align 4, !dbg !2674
  store i32 %25, ptr %2, align 4, !dbg !2675, !DIAssignID !2676
    #dbg_assign(i32 %25, !2626, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2676, ptr %2, !DIExpression(), !2642)
  %26 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #12, !dbg !2677
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 2596, !dbg !2678
  %28 = load i32, ptr %27, align 4, !dbg !2679
    #dbg_value(i32 %28, !2638, !DIExpression(), !2680)
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2681
  store i32 %21, ptr %29, align 4, !dbg !2682, !DIAssignID !2683
    #dbg_assign(i32 %21, !2626, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2683, ptr %29, !DIExpression(), !2642)
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2684
  store i32 %28, ptr %30, align 4, !dbg !2685, !DIAssignID !2686
    #dbg_assign(i32 %28, !2626, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2686, ptr %30, !DIExpression(), !2642)
  %31 = icmp samesign ult i32 %21, 2, !dbg !2687
  br i1 %31, label %32, label %37, !dbg !2687

32:                                               ; preds = %23
  %33 = tail call float @BtlSkill_GetShotUnk30(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !2688
    #dbg_assign(float %33, !2626, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2690, ptr %47, !DIExpression(), !2642)
  %34 = tail call float @BtlSkill_GetShotTime(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !2691
    #dbg_assign(float %34, !2626, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2692, ptr %48, !DIExpression(), !2642)
  %35 = tail call float @BtlSkill_GetShotSpeed(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !2693
    #dbg_assign(float %35, !2626, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2694, ptr %49, !DIExpression(), !2642)
  %36 = tail call float @BtlSkill_GetShotTurnRate(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !2695
    #dbg_assign(float %36, !2626, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2696, ptr %50, !DIExpression(), !2642)
  br label %42, !dbg !2697

37:                                               ; preds = %23
  %38 = tail call float @BtlSuper_GetShotUnk6C(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !2698
    #dbg_assign(float %38, !2626, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2690, ptr %47, !DIExpression(), !2642)
  %39 = tail call float @BtlSuper_GetShotTime(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !2699
    #dbg_assign(float %39, !2626, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2692, ptr %48, !DIExpression(), !2642)
  %40 = tail call float @BtlSuper_GetShotSpeed(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !2700
    #dbg_assign(float %40, !2626, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2694, ptr %49, !DIExpression(), !2642)
  %41 = tail call float @BtlSuper_GetShotTurnRate(ptr noundef nonnull %0, i32 noundef %21) #12, !dbg !2701
    #dbg_assign(float %41, !2626, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2696, ptr %50, !DIExpression(), !2642)
  br label %42, !dbg !2702

42:                                               ; preds = %37, %32
  %43 = phi float [ %33, %32 ], [ %38, %37 ], !dbg !2703
  %44 = phi float [ %34, %32 ], [ %39, %37 ], !dbg !2703
  %45 = phi float [ %35, %32 ], [ %40, %37 ], !dbg !2703
  %46 = phi float [ %36, %32 ], [ %41, %37 ], !dbg !2703
  %47 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2703
  store float %43, ptr %47, align 4, !dbg !2703, !DIAssignID !2690
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !2703
  store float %44, ptr %48, align 4, !dbg !2703, !DIAssignID !2692
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !2703
  store float %45, ptr %49, align 4, !dbg !2703, !DIAssignID !2694
  %50 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !2703
  store float %46, ptr %50, align 4, !dbg !2703, !DIAssignID !2696
  call void @EftShot_Request(ptr noundef nonnull %2) #12, !dbg !2704
  br label %51, !dbg !2705

51:                                               ; preds = %42, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2706
  ret void, !dbg !2707
}

; Function Attrs: noimplicitfloat
declare !dbg !2708 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2725 dso_local float @BtlSkill_GetShotUnk30(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2728 dso_local float @BtlSkill_GetShotTime(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2729 dso_local float @BtlSkill_GetShotSpeed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2730 dso_local float @BtlSkill_GetShotTurnRate(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2731 dso_local float @BtlSuper_GetShotUnk6C(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2732 dso_local float @BtlSuper_GetShotTime(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2733 dso_local float @BtlSuper_GetShotSpeed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2734 dso_local float @BtlSuper_GetShotTurnRate(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2735 dso_local void @EftShot_Request(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_SpawnFxBits0(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2739 {
  %2 = alloca %struct.BtlMemberFx0Req, align 4, !DIAssignID !2748
    #dbg_assign(i1 poison, !2742, !DIExpression(), !2748, ptr %2, !DIExpression(), !2749)
    #dbg_value(ptr %0, !2741, !DIExpression(), !2749)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2750
    #dbg_value(ptr %0, !2536, !DIExpression(), !2751)
    #dbg_value(i32 0, !2537, !DIExpression(), !2751)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2751)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !2754
  %4 = load i8, ptr %3, align 1, !dbg !2755
  %5 = and i8 %4, 1, !dbg !2756
  %6 = icmp eq i8 %5, 0, !dbg !2757
  br i1 %6, label %20, label %7, !dbg !2758

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2759
  %9 = load i32, ptr %8, align 4, !dbg !2761
  store i32 %9, ptr %2, align 4, !dbg !2762, !DIAssignID !2763
    #dbg_assign(i32 %9, !2742, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2763, ptr %2, !DIExpression(), !2749)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2764
  store i32 -1, ptr %10, align 4, !dbg !2765, !DIAssignID !2766
    #dbg_assign(i32 -1, !2742, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2766, ptr %10, !DIExpression(), !2749)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4828, !dbg !2767
  %12 = load i32, ptr %11, align 4, !dbg !2768
  %13 = add i32 %12, -1, !dbg !2769
  %14 = icmp ult i32 %13, 11, !dbg !2769
  br i1 %14, label %15, label %20, !dbg !2769

15:                                               ; preds = %7
  %16 = zext nneg i32 %13 to i64, !dbg !2769
  %17 = getelementptr inbounds nuw i32, ptr @switch.table.BtlChar_SpawnFxBits0, i64 %16, !dbg !2769
  %18 = load i32, ptr %17, align 4, !dbg !2769
  store i32 %18, ptr %10, align 4, !dbg !2770, !DIAssignID !2772
  call void @EftTransform_Start(ptr noundef nonnull %2) #12, !dbg !2773
  %19 = load i8, ptr %3, align 1, !dbg !2776
  br label %20, !dbg !2779

20:                                               ; preds = %7, %15, %1
  %21 = phi i8 [ %4, %1 ], [ %4, %7 ], [ %19, %15 ], !dbg !2776
    #dbg_value(ptr %0, !2536, !DIExpression(), !2780)
    #dbg_value(i32 1, !2537, !DIExpression(), !2780)
    #dbg_value(!DIArgList(i32 1, i32 1), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2780)
  %22 = and i8 %21, 2, !dbg !2781
  %23 = icmp eq i8 %22, 0, !dbg !2781
  br i1 %23, label %30, label %24, !dbg !2782

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4828, !dbg !2783
  %26 = load i32, ptr %25, align 4, !dbg !2783
  %27 = icmp eq i32 %26, 0, !dbg !2784
  br i1 %27, label %30, label %28, !dbg !2785

28:                                               ; preds = %24
  call void @EftTransform_Flash() #12, !dbg !2786
  %29 = load i8, ptr %3, align 1, !dbg !2788
  br label %30, !dbg !2791

30:                                               ; preds = %28, %24, %20
  %31 = phi i8 [ %29, %28 ], [ %21, %24 ], [ %21, %20 ], !dbg !2788
    #dbg_value(ptr %0, !2536, !DIExpression(), !2792)
    #dbg_value(i32 2, !2537, !DIExpression(), !2792)
    #dbg_value(!DIArgList(i32 1, i32 2), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2792)
  %32 = and i8 %31, 4, !dbg !2793
  %33 = icmp eq i8 %32, 0, !dbg !2793
  br i1 %33, label %39, label %34, !dbg !2794

34:                                               ; preds = %30
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 4828, !dbg !2795
  %36 = load i32, ptr %35, align 4, !dbg !2795
  %37 = icmp eq i32 %36, 0, !dbg !2796
  br i1 %37, label %39, label %38, !dbg !2797

38:                                               ; preds = %34
  call void @EftTransform_End() #12, !dbg !2798
  br label %39, !dbg !2800

39:                                               ; preds = %38, %34, %30
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2801
  ret void, !dbg !2802
}

; Function Attrs: noimplicitfloat
declare !dbg !2803 dso_local void @EftTransform_Start(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2807 dso_local void @EftTransform_Flash() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2808 dso_local void @EftTransform_End() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_SpawnHitFx(ptr noundef %0) local_unnamed_addr #0 !dbg !2809 {
  %2 = alloca %struct.BtlMemberHitFxReq, align 4, !DIAssignID !2874
    #dbg_assign(i1 poison, !2812, !DIExpression(), !2874, ptr %2, !DIExpression(), !2875)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2876
    #dbg_assign(i1 poison, !2849, !DIExpression(), !2876, ptr %3, !DIExpression(), !2877)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2878
    #dbg_assign(i1 poison, !2852, !DIExpression(), !2878, ptr %4, !DIExpression(), !2879)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2880
    #dbg_assign(i1 poison, !2855, !DIExpression(), !2880, ptr %5, !DIExpression(), !2881)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !2882
    #dbg_assign(i1 poison, !2864, !DIExpression(), !2882, ptr %6, !DIExpression(), !2883)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !2884
    #dbg_assign(i1 poison, !2865, !DIExpression(), !2884, ptr %7, !DIExpression(), !2883)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !2885
    #dbg_assign(i1 poison, !2866, !DIExpression(), !2885, ptr %8, !DIExpression(), !2883)
    #dbg_value(ptr %0, !2811, !DIExpression(), !2875)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2886
    #dbg_value(i32 -1, !2821, !DIExpression(), !2875)
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #12, !dbg !2887
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2888
    #dbg_value(ptr addrspace(271) %10, !2822, !DIExpression(), !2875)
  %11 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #12, !dbg !2889
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2890
    #dbg_value(ptr addrspace(271) %12, !2835, !DIExpression(), !2875)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !2891
  store i32 -1, ptr %13, align 4, !dbg !2892, !DIAssignID !2893
    #dbg_assign(i32 -1, !2812, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2893, ptr %13, !DIExpression(), !2875)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2894
  %15 = load i32, ptr %14, align 4, !dbg !2895
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !2896
  store i32 %15, ptr %16, align 4, !dbg !2897, !DIAssignID !2898
    #dbg_assign(i32 %15, !2812, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2898, ptr %16, !DIExpression(), !2875)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !2899
  store i32 0, ptr %17, align 4, !dbg !2900, !DIAssignID !2901
    #dbg_assign(i32 0, !2812, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2901, ptr %17, !DIExpression(), !2875)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2902)
    #dbg_value(i32 27, !2537, !DIExpression(), !2902)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2902)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4709, !dbg !2904
  %19 = load i8, ptr %18, align 1, !dbg !2904
  %20 = and i8 %19, 8, !dbg !2905
  %21 = icmp eq i8 %20, 0, !dbg !2905
  br i1 %21, label %66, label %22, !dbg !2906

22:                                               ; preds = %1
    #dbg_value(i32 0, !2837, !DIExpression(), !2907)
  %23 = tail call i32 @BtlAtk_GetHitFxKind(ptr noundef nonnull %0) #12, !dbg !2908
  %24 = add i32 %23, -1, !dbg !2909
  %25 = icmp ult i32 %24, 10, !dbg !2909
  br i1 %25, label %26, label %33, !dbg !2909

26:                                               ; preds = %22
  %27 = zext nneg i32 %24 to i64, !dbg !2909
  %28 = getelementptr inbounds nuw i32, ptr @switch.table.BtlChar_SpawnHitFx, i64 %27, !dbg !2909
  %29 = load i32, ptr %28, align 4, !dbg !2909
  %30 = zext nneg i32 %24 to i64, !dbg !2909
  %31 = getelementptr inbounds nuw i32, ptr @switch.table.BtlChar_SpawnHitFx.68, i64 %30, !dbg !2909
  %32 = load i32, ptr %31, align 4, !dbg !2909
  store i32 %29, ptr %13, align 4, !dbg !2910, !DIAssignID !2912
  br label %33, !dbg !2913

33:                                               ; preds = %22, %26
  %34 = phi i32 [ 9, %22 ], [ %32, %26 ]
  %35 = phi i32 [ -1, %22 ], [ %29, %26 ]
  %36 = tail call i32 @BtlAtk_GetHitSoundLevel(ptr noundef nonnull %0) #12, !dbg !2913
    #dbg_value(i32 %36, !2840, !DIExpression(), !2907)
  %37 = load i32, ptr %14, align 4, !dbg !2914
  %38 = tail call i32 @BtlCharApi_HasWeaponOut(i32 noundef %37) #12, !dbg !2916
  %39 = icmp eq i32 %38, 0, !dbg !2917
  br i1 %39, label %47, label %40, !dbg !2918

40:                                               ; preds = %33
  %41 = tail call i32 @BtlAtk_GetFlags(ptr noundef nonnull %0) #12, !dbg !2919
  %42 = and i32 %41, 8192, !dbg !2920
  %43 = icmp eq i32 %42, 0, !dbg !2921
    #dbg_value(i32 poison, !2837, !DIExpression(), !2907)
  br i1 %43, label %44, label %47, !dbg !2922

44:                                               ; preds = %40
  store i32 %34, ptr %13, align 4, !dbg !2924, !DIAssignID !2927
  %45 = icmp slt i32 %36, 5, !dbg !2928
  %46 = select i1 %45, i32 77, i32 54, !dbg !2929
    #dbg_value(i32 %46, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2930

47:                                               ; preds = %33, %40
  switch i32 %36, label %66 [
    i32 1, label %48
    i32 2, label %51
    i32 3, label %52
    i32 4, label %53
    i32 5, label %54
    i32 6, label %57
    i32 7, label %58
    i32 8, label %59
    i32 9, label %60
    i32 10, label %61
    i32 11, label %62
    i32 12, label %63
    i32 13, label %64
    i32 14, label %65
  ], !dbg !2931

48:                                               ; preds = %47
  %49 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #12, !dbg !2933
  %50 = add nsw i32 %49, 2, !dbg !2935
    #dbg_value(i32 %50, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2936

51:                                               ; preds = %47
    #dbg_value(i32 25, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2937

52:                                               ; preds = %47
    #dbg_value(i32 34, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2938

53:                                               ; preds = %47
    #dbg_value(i32 69, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2939

54:                                               ; preds = %47
  %55 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #12, !dbg !2940
  %56 = add nsw i32 %55, 9, !dbg !2941
    #dbg_value(i32 %56, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2942

57:                                               ; preds = %47
    #dbg_value(i32 37, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2943

58:                                               ; preds = %47
    #dbg_value(i32 38, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2944

59:                                               ; preds = %47
    #dbg_value(i32 39, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2945

60:                                               ; preds = %47
    #dbg_value(i32 73, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2946

61:                                               ; preds = %47
    #dbg_value(i32 78, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2947

62:                                               ; preds = %47
    #dbg_value(i32 80, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2948

63:                                               ; preds = %47
    #dbg_value(i32 79, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2949

64:                                               ; preds = %47
    #dbg_value(i32 75, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2950

65:                                               ; preds = %47
    #dbg_value(i32 14, !2821, !DIExpression(), !2875)
  br label %66, !dbg !2951

66:                                               ; preds = %44, %47, %65, %64, %63, %62, %61, %60, %59, %58, %57, %54, %53, %52, %51, %48, %1
  %67 = phi i32 [ -1, %1 ], [ %34, %44 ], [ %35, %47 ], [ %35, %48 ], [ %35, %51 ], [ %35, %52 ], [ %35, %53 ], [ %35, %54 ], [ %35, %57 ], [ %35, %58 ], [ %35, %59 ], [ %35, %60 ], [ %35, %61 ], [ %35, %62 ], [ %35, %63 ], [ %35, %64 ], [ %35, %65 ]
  %68 = phi i32 [ -1, %1 ], [ %46, %44 ], [ -1, %47 ], [ %50, %48 ], [ 25, %51 ], [ 34, %52 ], [ 69, %53 ], [ %56, %54 ], [ 37, %57 ], [ 38, %58 ], [ 39, %59 ], [ 73, %60 ], [ 78, %61 ], [ 80, %62 ], [ 79, %63 ], [ 75, %64 ], [ 14, %65 ], !dbg !2875
    #dbg_value(i32 %68, !2821, !DIExpression(), !2875)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2952)
    #dbg_value(i32 28, !2537, !DIExpression(), !2952)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2952)
  %69 = load i8, ptr %18, align 1, !dbg !2955
  %70 = and i8 %69, 16, !dbg !2956
  %71 = icmp eq i8 %70, 0, !dbg !2956
  br i1 %71, label %80, label %72, !dbg !2957

72:                                               ; preds = %66
  store i32 6, ptr %13, align 4, !dbg !2958, !DIAssignID !2960
    #dbg_assign(i32 6, !2812, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2960, ptr %13, !DIExpression(), !2875)
  %73 = tail call i32 @BtlAtk_GetHitSoundLevel(ptr noundef nonnull %0) #12, !dbg !2961
  %74 = icmp slt i32 %73, 5, !dbg !2963
  %75 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #12, !dbg !2964
  br i1 %74, label %76, label %78, !dbg !2965

76:                                               ; preds = %72
  %77 = add nsw i32 %75, 4, !dbg !2966
    #dbg_value(i32 %77, !2821, !DIExpression(), !2875)
  br label %80, !dbg !2968

78:                                               ; preds = %72
  %79 = add nsw i32 %75, 12, !dbg !2969
    #dbg_value(i32 %79, !2821, !DIExpression(), !2875)
  br label %80

80:                                               ; preds = %76, %78, %66
  %81 = phi i32 [ 6, %76 ], [ 6, %78 ], [ %67, %66 ]
  %82 = phi i32 [ %77, %76 ], [ %79, %78 ], [ %68, %66 ], !dbg !2875
    #dbg_value(i32 %82, !2821, !DIExpression(), !2875)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2971)
    #dbg_value(i32 33, !2537, !DIExpression(), !2971)
    #dbg_value(!DIArgList(i32 1, i32 1), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2971)
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 4710, !dbg !2974
  %84 = load i8, ptr %83, align 1, !dbg !2974
  %85 = zext i8 %84 to i32, !dbg !2974
  %86 = and i32 %85, 2, !dbg !2975
  %87 = icmp eq i32 %86, 0, !dbg !2975
  %88 = select i1 %87, i32 %82, i32 36, !dbg !2976
    #dbg_value(i32 %88, !2821, !DIExpression(), !2875)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2977)
    #dbg_value(i32 36, !2537, !DIExpression(), !2977)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2977)
  %89 = and i32 %85, 16, !dbg !2980
  %90 = icmp eq i32 %89, 0, !dbg !2980
  %91 = select i1 %90, i32 %88, i32 66, !dbg !2981
  %92 = and i32 %85, 18, !dbg !2982
  %93 = icmp eq i32 %92, 0, !dbg !2982
  br i1 %93, label %95, label %94, !dbg !2985

94:                                               ; preds = %80
  store i32 6, ptr %13, align 4, !dbg !2982
  br label %95, !dbg !2982

95:                                               ; preds = %80, %94
  %96 = phi i32 [ %81, %80 ], [ 6, %94 ]
    #dbg_value(i32 %91, !2821, !DIExpression(), !2875)
    #dbg_value(ptr %0, !2536, !DIExpression(), !2986)
    #dbg_value(i32 34, !2537, !DIExpression(), !2986)
    #dbg_value(!DIArgList(i32 1, i32 2), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !2986)
  %97 = and i32 %85, 4, !dbg !2987
  %98 = icmp eq i32 %97, 0, !dbg !2987
  br i1 %98, label %106, label %99, !dbg !2988

99:                                               ; preds = %95
  %100 = tail call i32 @BtlAtk_GetHitFxKind(ptr noundef nonnull %0) #12, !dbg !2989
  %101 = icmp slt i32 %100, 4, !dbg !2992
  br i1 %101, label %102, label %105, !dbg !2993

102:                                              ; preds = %99
  store i32 4, ptr %13, align 4, !dbg !2994, !DIAssignID !2996
    #dbg_assign(i32 4, !2812, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2996, ptr %13, !DIExpression(), !2875)
  %103 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #12, !dbg !2997
  %104 = add nsw i32 %103, 12, !dbg !2998
    #dbg_value(i32 %104, !2821, !DIExpression(), !2875)
  br label %108, !dbg !2999

105:                                              ; preds = %99
    #dbg_value(i32 36, !2821, !DIExpression(), !2875)
  store i32 5, ptr %13, align 4, !dbg !3000, !DIAssignID !3002
    #dbg_assign(i32 5, !2812, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3002, ptr %13, !DIExpression(), !2875)
  br label %108, !dbg !3003

106:                                              ; preds = %95
    #dbg_value(i32 %91, !2821, !DIExpression(), !2875)
  %107 = icmp sgt i32 %96, -1, !dbg !3004
  br i1 %107, label %108, label %292, !dbg !3005

108:                                              ; preds = %102, %105, %106
  %109 = phi i32 [ 36, %105 ], [ %91, %106 ], [ %104, %102 ]
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 148, !dbg !3006
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !3006
  %112 = tail call float @BtlAtk_GetLaunchAngleA(ptr noundef nonnull %0) #12, !dbg !3007
  %113 = fadd float %111, %112, !dbg !3008
  %114 = tail call float @BtlUtil_WrapAngle(float noundef %113) #12, !dbg !3009
    #dbg_value(float %114, !2841, !DIExpression(), !3010)
  %115 = tail call float @BtlAtk_GetLaunchAngleB(ptr noundef nonnull %0) #12, !dbg !3011
    #dbg_value(float %115, !2844, !DIExpression(), !3010)
  %116 = tail call float @Mathf_Sin(float noundef %114) #12, !dbg !3012
    #dbg_value(float %116, !2845, !DIExpression(), !3010)
  %117 = tail call float @Mathf_Cos(float noundef %114) #12, !dbg !3013
    #dbg_value(float %117, !2846, !DIExpression(), !3010)
  %118 = tail call float @Mathf_Sin(float noundef %115) #12, !dbg !3014
    #dbg_value(float %118, !2847, !DIExpression(), !3010)
  %119 = tail call float @Mathf_Cos(float noundef %115) #12, !dbg !3015
    #dbg_value(float %119, !2848, !DIExpression(), !3010)
  %120 = fmul float %116, %119, !dbg !3016
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3017
  store float %120, ptr %121, align 4, !dbg !3018, !DIAssignID !3019
    #dbg_assign(float %120, !2812, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3019, ptr %121, !DIExpression(), !2875)
  %122 = fneg float %118, !dbg !3020
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !3021
  store float %122, ptr %123, align 4, !dbg !3022, !DIAssignID !3023
    #dbg_assign(float %122, !2812, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3023, ptr %123, !DIExpression(), !2875)
  %124 = fmul float %117, %119, !dbg !3024
  %125 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !3025
  store float %124, ptr %125, align 4, !dbg !3026, !DIAssignID !3027
    #dbg_assign(float %124, !2812, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3027, ptr %125, !DIExpression(), !2875)
  %126 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !3028
  store float 0.000000e+00, ptr %126, align 4, !dbg !3029, !DIAssignID !3030
    #dbg_assign(float 0.000000e+00, !2812, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3030, ptr %126, !DIExpression(), !2875)
    #dbg_value(ptr %0, !2536, !DIExpression(), !3031)
    #dbg_value(i32 37, !2537, !DIExpression(), !3031)
    #dbg_value(!DIArgList(i32 1, i32 5), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3031)
  %127 = load i8, ptr %83, align 1, !dbg !3033
  %128 = zext i8 %127 to i32, !dbg !3033
  %129 = and i32 %128, 32, !dbg !3034
  %130 = icmp eq i32 %129, 0, !dbg !3034
  br i1 %130, label %151, label %131, !dbg !3035

131:                                              ; preds = %108
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3036
  call void @BtlOpp_GetTargetPos(ptr noundef nonnull %0, ptr noundef nonnull %3) #12, !dbg !3037
  %132 = load float, ptr %3, align 4, !dbg !3038
  %133 = load float, ptr addrspace(271) %110, align 4, !dbg !3039
  %134 = call float @Mathf_Sin(float noundef %133) #12, !dbg !3040
  %135 = call float @BtlOpp_GetRadius(ptr noundef nonnull %0) #12, !dbg !3041
  %136 = fmul float %134, %135, !dbg !3042
  %137 = fsub float %132, %136, !dbg !3043
  store float %137, ptr %2, align 4, !dbg !3044, !DIAssignID !3045
    #dbg_assign(float %137, !2812, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3045, ptr %2, !DIExpression(), !2875)
  %138 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !3046
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 4, !dbg !3047
  %140 = load float, ptr %139, align 4, !dbg !3048
  %141 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3049
  store float %140, ptr %141, align 4, !dbg !3050, !DIAssignID !3051
    #dbg_assign(float %140, !2812, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3051, ptr %141, !DIExpression(), !2875)
  %142 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3052
  %143 = load float, ptr %142, align 4, !dbg !3052
  %144 = load float, ptr addrspace(271) %110, align 4, !dbg !3053
  %145 = call float @Mathf_Cos(float noundef %144) #12, !dbg !3054
  %146 = call float @BtlOpp_GetRadius(ptr noundef nonnull %0) #12, !dbg !3055
  %147 = fmul float %145, %146, !dbg !3056
  %148 = fsub float %143, %147, !dbg !3057
  %149 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3058
  store float %148, ptr %149, align 4, !dbg !3059, !DIAssignID !3060
    #dbg_assign(float %148, !2812, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3060, ptr %149, !DIExpression(), !2875)
  %150 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3061
  store float 1.000000e+00, ptr %150, align 4, !dbg !3062, !DIAssignID !3063
    #dbg_assign(float 1.000000e+00, !2812, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3063, ptr %150, !DIExpression(), !2875)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !3064
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3065
  br label %292, !dbg !3066

151:                                              ; preds = %108
    #dbg_value(ptr %0, !2536, !DIExpression(), !3067)
    #dbg_value(i32 38, !2537, !DIExpression(), !3067)
    #dbg_value(!DIArgList(i32 1, i32 6), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3067)
  %152 = and i32 %128, 64, !dbg !3069
  %153 = icmp eq i32 %152, 0, !dbg !3069
  br i1 %153, label %179, label %154, !dbg !3070

154:                                              ; preds = %151
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3071
  call void @BtlOpp_GetTargetPos(ptr noundef nonnull %0, ptr noundef nonnull %4) #12, !dbg !3072
  %155 = load float, ptr %4, align 4, !dbg !3073
  %156 = load float, ptr addrspace(271) %110, align 4, !dbg !3074
  %157 = call float @Mathf_Sin(float noundef %156) #12, !dbg !3075
  %158 = call float @BtlOpp_GetRadius(ptr noundef nonnull %0) #12, !dbg !3076
  %159 = fmul float %157, %158, !dbg !3077
  %160 = fsub float %155, %159, !dbg !3078
  store float %160, ptr %2, align 4, !dbg !3079, !DIAssignID !3080
    #dbg_assign(float %160, !2812, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3080, ptr %2, !DIExpression(), !2875)
  %161 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !3081
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 4, !dbg !3082
  %163 = load float, ptr %162, align 4, !dbg !3083
  %164 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3084
  store float %163, ptr %164, align 4, !dbg !3085, !DIAssignID !3086
    #dbg_assign(float %163, !2812, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3086, ptr %164, !DIExpression(), !2875)
  %165 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3087
  %166 = load float, ptr %165, align 4, !dbg !3087
  %167 = load float, ptr addrspace(271) %110, align 4, !dbg !3088
  %168 = call float @Mathf_Cos(float noundef %167) #12, !dbg !3089
  %169 = call float @BtlOpp_GetRadius(ptr noundef nonnull %0) #12, !dbg !3090
  %170 = fmul float %168, %169, !dbg !3091
  %171 = fsub float %166, %170, !dbg !3092
  %172 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3093
  store float %171, ptr %172, align 4, !dbg !3094, !DIAssignID !3095
    #dbg_assign(float %171, !2812, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3095, ptr %172, !DIExpression(), !2875)
  %173 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3096
  store float 1.000000e+00, ptr %173, align 4, !dbg !3097, !DIAssignID !3098
    #dbg_assign(float 1.000000e+00, !2812, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3098, ptr %173, !DIExpression(), !2875)
  %174 = load i32, ptr %14, align 4, !dbg !3099
  %175 = call float @BtlCharApi_GetHeight(i32 noundef %174) #12, !dbg !3100
  %176 = fmul float %175, 5.000000e-01, !dbg !3101
  %177 = load float, ptr %164, align 4, !dbg !3102
  %178 = fsub float %177, %176, !dbg !3103
  store float %178, ptr %164, align 4, !dbg !3104, !DIAssignID !3105
    #dbg_assign(float %178, !2812, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3105, ptr %164, !DIExpression(), !2875)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !3106
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3107
  br label %292, !dbg !3108

179:                                              ; preds = %151
    #dbg_value(ptr %0, !2536, !DIExpression(), !3109)
    #dbg_value(i32 39, !2537, !DIExpression(), !3109)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3109)
  %180 = icmp sgt i8 %127, -1, !dbg !3111
  br i1 %180, label %205, label %181, !dbg !3112

181:                                              ; preds = %179
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3113
  call void @BtlOpp_GetTargetPos(ptr noundef nonnull %0, ptr noundef nonnull %5) #12, !dbg !3114
  %182 = load float, ptr %5, align 4, !dbg !3115
  %183 = load float, ptr addrspace(271) %110, align 4, !dbg !3116
  %184 = call float @Mathf_Sin(float noundef %183) #12, !dbg !3117
  %185 = call float @BtlOpp_GetRadius(ptr noundef nonnull %0) #12, !dbg !3118
  %186 = fmul float %184, %185, !dbg !3119
  %187 = fsub float %182, %186, !dbg !3120
  store float %187, ptr %2, align 4, !dbg !3121, !DIAssignID !3122
    #dbg_assign(float %187, !2812, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3122, ptr %2, !DIExpression(), !2875)
  %188 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !3123
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 4, !dbg !3124
  %190 = load float, ptr %189, align 4, !dbg !3125
  %191 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3126
  store float %190, ptr %191, align 4, !dbg !3127, !DIAssignID !3128
    #dbg_assign(float %190, !2812, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3128, ptr %191, !DIExpression(), !2875)
  %192 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3129
  %193 = load float, ptr %192, align 4, !dbg !3129
  %194 = load float, ptr addrspace(271) %110, align 4, !dbg !3130
  %195 = call float @Mathf_Cos(float noundef %194) #12, !dbg !3131
  %196 = call float @BtlOpp_GetRadius(ptr noundef nonnull %0) #12, !dbg !3132
  %197 = fmul float %195, %196, !dbg !3133
  %198 = fsub float %193, %197, !dbg !3134
  %199 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3135
  store float %198, ptr %199, align 4, !dbg !3136, !DIAssignID !3137
    #dbg_assign(float %198, !2812, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3137, ptr %199, !DIExpression(), !2875)
  %200 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3138
  store float 1.000000e+00, ptr %200, align 4, !dbg !3139, !DIAssignID !3140
    #dbg_assign(float 1.000000e+00, !2812, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3140, ptr %200, !DIExpression(), !2875)
  %201 = load i32, ptr %14, align 4, !dbg !3141
  %202 = call float @BtlCharApi_GetHeight(i32 noundef %201) #12, !dbg !3142
  %203 = load float, ptr %191, align 4, !dbg !3143
  %204 = fsub float %203, %202, !dbg !3144
  store float %204, ptr %191, align 4, !dbg !3145, !DIAssignID !3146
    #dbg_assign(float %204, !2812, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3146, ptr %191, !DIExpression(), !2875)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !3147
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3148
  br label %292, !dbg !3149

205:                                              ; preds = %179
    #dbg_assign(i1 poison, !2858, !DIExpression(), !3150, ptr poison, !DIExpression(), !2883)
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 3228, !dbg !3151
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !3152
    #dbg_value(i32 %207, !2861, !DIExpression(), !2883)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3153
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !3154
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !3155
  %208 = icmp eq i32 %207, 0, !dbg !3156
  br i1 %208, label %209, label %211, !dbg !3158

209:                                              ; preds = %205
  %210 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %11, i64 noundef 1, i32 noundef 0, i32 noundef 6) #12, !dbg !3159
    #dbg_value(i32 %210, !2861, !DIExpression(), !2883)
  br label %211, !dbg !3161

211:                                              ; preds = %209, %205
  %212 = phi i32 [ %210, %209 ], [ %207, %205 ], !dbg !2883
    #dbg_value(i32 %212, !2861, !DIExpression(), !2883)
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 0, !2863, !DIExpression(), !2883)
  %213 = and i32 %212, 262144, !dbg !3162
    #dbg_value(i32 %213, !2862, !DIExpression(), !2883)
  %214 = icmp eq i32 %213, 0, !dbg !3165
    #dbg_value(i64 0, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %214, label %215, label %269, !dbg !3167

215:                                              ; preds = %211
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 1, !2863, !DIExpression(), !2883)
  %216 = and i32 %212, 2048, !dbg !3168
    #dbg_value(i32 %216, !2862, !DIExpression(), !2883)
  %217 = icmp eq i32 %216, 0, !dbg !3169
    #dbg_value(i64 1, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %217, label %218, label %269, !dbg !3170

218:                                              ; preds = %215
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 2, !2863, !DIExpression(), !2883)
  %219 = and i32 %212, 256, !dbg !3171
    #dbg_value(i32 %219, !2862, !DIExpression(), !2883)
  %220 = icmp eq i32 %219, 0, !dbg !3172
    #dbg_value(i64 2, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %220, label %221, label %269, !dbg !3173

221:                                              ; preds = %218
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 3, !2863, !DIExpression(), !2883)
  %222 = and i32 %212, 1024, !dbg !3174
    #dbg_value(i32 %222, !2862, !DIExpression(), !2883)
  %223 = icmp eq i32 %222, 0, !dbg !3175
    #dbg_value(i64 3, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %223, label %224, label %269, !dbg !3176

224:                                              ; preds = %221
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 4, !2863, !DIExpression(), !2883)
  %225 = and i32 %212, 128, !dbg !3177
    #dbg_value(i32 %225, !2862, !DIExpression(), !2883)
  %226 = icmp eq i32 %225, 0, !dbg !3178
    #dbg_value(i64 4, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %226, label %227, label %269, !dbg !3179

227:                                              ; preds = %224
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 5, !2863, !DIExpression(), !2883)
  %228 = and i32 %212, 32, !dbg !3180
    #dbg_value(i32 %228, !2862, !DIExpression(), !2883)
  %229 = icmp eq i32 %228, 0, !dbg !3181
    #dbg_value(i64 5, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %229, label %230, label %269, !dbg !3182

230:                                              ; preds = %227
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 6, !2863, !DIExpression(), !2883)
  %231 = and i32 %212, 8, !dbg !3183
    #dbg_value(i32 %231, !2862, !DIExpression(), !2883)
  %232 = icmp eq i32 %231, 0, !dbg !3184
    #dbg_value(i64 6, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %232, label %233, label %269, !dbg !3185

233:                                              ; preds = %230
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 7, !2863, !DIExpression(), !2883)
  %234 = and i32 %212, 16, !dbg !3186
    #dbg_value(i32 %234, !2862, !DIExpression(), !2883)
  %235 = icmp eq i32 %234, 0, !dbg !3187
    #dbg_value(i64 7, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %235, label %236, label %269, !dbg !3188

236:                                              ; preds = %233
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i64 8, !2863, !DIExpression(), !2883)
  %237 = and i32 %212, 4, !dbg !3189
    #dbg_value(i32 %237, !2862, !DIExpression(), !2883)
  %238 = icmp eq i32 %237, 0, !dbg !3190
    #dbg_value(i64 8, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %238, label %239, label %269, !dbg !3191

239:                                              ; preds = %236
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 0, !2863, !DIExpression(), !2883)
  %240 = and i32 %212, 1, !dbg !3192
    #dbg_value(i32 %240, !2862, !DIExpression(), !2883)
  %241 = icmp eq i32 %240, 0, !dbg !3197
    #dbg_value(i32 0, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %241, label %242, label %269, !dbg !3199

242:                                              ; preds = %239
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 1, !2863, !DIExpression(), !2883)
  %243 = and i32 %212, 2, !dbg !3200
    #dbg_value(i32 %243, !2862, !DIExpression(), !2883)
  %244 = icmp eq i32 %243, 0, !dbg !3201
    #dbg_value(i32 1, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %244, label %245, label %269, !dbg !3202

245:                                              ; preds = %242
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 6, !2863, !DIExpression(), !2883)
  %246 = and i32 %212, 64, !dbg !3203
    #dbg_value(i32 %246, !2862, !DIExpression(), !2883)
  %247 = icmp eq i32 %246, 0, !dbg !3204
    #dbg_value(i32 6, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %247, label %248, label %269, !dbg !3205

248:                                              ; preds = %245
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 9, !2863, !DIExpression(), !2883)
  %249 = and i32 %212, 512, !dbg !3206
    #dbg_value(i32 %249, !2862, !DIExpression(), !2883)
  %250 = icmp eq i32 %249, 0, !dbg !3207
    #dbg_value(i32 9, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %250, label %251, label %269, !dbg !3208

251:                                              ; preds = %248
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 12, !2863, !DIExpression(), !2883)
  %252 = and i32 %212, 4096, !dbg !3209
    #dbg_value(i32 %252, !2862, !DIExpression(), !2883)
  %253 = icmp eq i32 %252, 0, !dbg !3210
    #dbg_value(i32 12, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %253, label %254, label %269, !dbg !3211

254:                                              ; preds = %251
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 13, !2863, !DIExpression(), !2883)
  %255 = and i32 %212, 8192, !dbg !3212
    #dbg_value(i32 %255, !2862, !DIExpression(), !2883)
  %256 = icmp eq i32 %255, 0, !dbg !3213
    #dbg_value(i32 13, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %256, label %257, label %269, !dbg !3214

257:                                              ; preds = %254
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 14, !2863, !DIExpression(), !2883)
  %258 = and i32 %212, 16384, !dbg !3215
    #dbg_value(i32 %258, !2862, !DIExpression(), !2883)
  %259 = icmp eq i32 %258, 0, !dbg !3216
    #dbg_value(i32 14, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %259, label %260, label %269, !dbg !3217

260:                                              ; preds = %257
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 15, !2863, !DIExpression(), !2883)
  %261 = and i32 %212, 32768, !dbg !3218
    #dbg_value(i32 %261, !2862, !DIExpression(), !2883)
  %262 = icmp eq i32 %261, 0, !dbg !3219
    #dbg_value(i32 15, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %262, label %263, label %269, !dbg !3220

263:                                              ; preds = %260
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 16, !2863, !DIExpression(), !2883)
  %264 = and i32 %212, 65536, !dbg !3221
    #dbg_value(i32 %264, !2862, !DIExpression(), !2883)
  %265 = icmp eq i32 %264, 0, !dbg !3222
    #dbg_value(i32 16, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %265, label %266, label %269, !dbg !3223

266:                                              ; preds = %263
    #dbg_value(i32 0, !2862, !DIExpression(), !2883)
    #dbg_value(i32 17, !2863, !DIExpression(), !2883)
  %267 = and i32 %212, 131072, !dbg !3224
    #dbg_value(i32 %267, !2862, !DIExpression(), !2883)
  %268 = icmp eq i32 %267, 0, !dbg !3225
    #dbg_value(i32 17, !2863, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2883)
  br i1 %268, label %291, label %269, !dbg !3226

269:                                              ; preds = %211, %215, %218, %221, %224, %227, %230, %233, %236, %239, %242, %245, %248, %251, %254, %257, %260, %263, %266
  %270 = phi i32 [ %249, %248 ], [ 1, %239 ], [ %243, %242 ], [ %252, %251 ], [ %267, %266 ], [ %264, %263 ], [ %261, %260 ], [ %246, %245 ], [ %258, %257 ], [ %255, %254 ], [ %213, %211 ], [ %216, %215 ], [ %219, %218 ], [ %222, %221 ], [ %225, %224 ], [ %228, %227 ], [ %231, %230 ], [ %234, %233 ], [ %237, %236 ]
    #dbg_value(i32 %270, !2862, !DIExpression(), !2883)
    #dbg_value(ptr %2, !2870, !DIExpression(), !3227)
  %271 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %270) #12, !dbg !3228
    #dbg_value(i32 %271, !2872, !DIExpression(), !3227)
  %272 = load i32, ptr %14, align 4, !dbg !3229
    #dbg_value(i32 %272, !2873, !DIExpression(), !3227)
  call void @BtlCharApi_GetNodePos(i32 noundef %272, i32 noundef %271, ptr noundef nonnull %2) #12, !dbg !3230
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !3231
  %274 = load float, ptr addrspace(271) %273, align 4, !dbg !3231
  %275 = call float @Mathf_Sin(float noundef %274) #12, !dbg !3232
  store float %275, ptr %6, align 4, !dbg !3233, !DIAssignID !3234
    #dbg_assign(float %275, !2864, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3234, ptr %6, !DIExpression(), !2883)
  %276 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !3235
  store float 0.000000e+00, ptr %276, align 4, !dbg !3236, !DIAssignID !3237
    #dbg_assign(float 0.000000e+00, !2864, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3237, ptr %276, !DIExpression(), !2883)
  %277 = load float, ptr addrspace(271) %273, align 4, !dbg !3238
  %278 = call float @Mathf_Cos(float noundef %277) #12, !dbg !3239
  %279 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !3240
  store float %278, ptr %279, align 4, !dbg !3241, !DIAssignID !3242
    #dbg_assign(float %278, !2864, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3242, ptr %279, !DIExpression(), !2883)
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %6, float noundef 5.000000e+00) #12, !dbg !3243
  call void @Vec4_Add(ptr noundef nonnull %7, ptr noundef %9, ptr noundef nonnull %8) #12, !dbg !3244
  %280 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %7) #12, !dbg !3245
  %281 = fneg float %280, !dbg !3246
  %282 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !3247
  store float %281, ptr %282, align 4, !dbg !3248, !DIAssignID !3249
    #dbg_assign(float %281, !2864, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3249, ptr %282, !DIExpression(), !2883)
  %283 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %2) #12, !dbg !3250
  %284 = load float, ptr %282, align 4, !dbg !3251
  %285 = fadd float %283, %284, !dbg !3252
    #dbg_value(float %285, !2867, !DIExpression(), !3253)
  %286 = fcmp olt float %285, 0.000000e+00, !dbg !3254
  br i1 %286, label %287, label %289, !dbg !3256

287:                                              ; preds = %269
  %288 = fneg float %285, !dbg !3257
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %6, float noundef %288) #12, !dbg !3259
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %8) #12, !dbg !3260
  br label %289, !dbg !3261

289:                                              ; preds = %287, %269
  %290 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3262
  store float 1.000000e+00, ptr %290, align 4, !dbg !3263, !DIAssignID !3264
    #dbg_assign(float 1.000000e+00, !2812, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3264, ptr %290, !DIExpression(), !2875)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !3265
  br label %291, !dbg !3266

291:                                              ; preds = %266, %289
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !3267
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !3267
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3267
  br label %292

292:                                              ; preds = %131, %181, %291, %154, %106
  %293 = phi i32 [ %109, %131 ], [ %109, %181 ], [ %109, %291 ], [ %109, %154 ], [ %91, %106 ]
  %294 = icmp sgt i32 %293, -1, !dbg !3268
  br i1 %294, label %295, label %296, !dbg !3270

295:                                              ; preds = %292
  call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %293) #12, !dbg !3271
  br label %296, !dbg !3273

296:                                              ; preds = %295, %292
  %297 = load i32, ptr %13, align 4, !dbg !3274
  %298 = icmp sgt i32 %297, -1, !dbg !3276
  br i1 %298, label %299, label %300, !dbg !3277

299:                                              ; preds = %296
  call fastcc void @port_blood_at_hit(ptr noundef nonnull %0, ptr noundef nonnull %2) #14, !dbg !3278
  br label %300, !dbg !3278

300:                                              ; preds = %296, %299
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3279
  ret void, !dbg !3280
}

; Function Attrs: noimplicitfloat
declare !dbg !3281 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3285 dso_local i32 @BtlAtk_GetHitFxKind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3288 dso_local i32 @BtlAtk_GetHitSoundLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3289 dso_local i32 @BtlCharApi_HasWeaponOut(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3290 dso_local i32 @BtlAtk_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3291 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3294 dso_local float @BtlAtk_GetLaunchAngleA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3297 dso_local float @BtlAtk_GetLaunchAngleB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3298 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3299 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3300 dso_local void @BtlOpp_GetTargetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3303 dso_local float @BtlOpp_GetRadius(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3304 dso_local void @EftImpact_SpawnHit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3308 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3311 dso_local i32 @BtlObjAnim_MaskToNode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3314 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3317 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3320 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3323 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3326 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @port_blood_at_hit(ptr noundef readonly captures(none) %0, ptr noundef %1) unnamed_addr #0 !dbg !3327 {
  %3 = alloca i32, align 4, !DIAssignID !3343
    #dbg_assign(i1 poison, !3331, !DIExpression(), !3343, ptr %3, !DIExpression(), !3344)
  %4 = alloca i32, align 4, !DIAssignID !3345
    #dbg_assign(i1 poison, !3332, !DIExpression(), !3345, ptr %4, !DIExpression(), !3344)
  %5 = alloca i32, align 4, !DIAssignID !3346
    #dbg_assign(i1 poison, !3333, !DIExpression(), !3346, ptr %5, !DIExpression(), !3344)
  %6 = alloca i32, align 4, !DIAssignID !3347
    #dbg_assign(i1 poison, !3334, !DIExpression(), !3347, ptr %6, !DIExpression(), !3344)
  %7 = alloca float, align 4, !DIAssignID !3348
    #dbg_assign(i1 poison, !3335, !DIExpression(), !3348, ptr %7, !DIExpression(), !3344)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !3349
    #dbg_assign(i1 poison, !3336, !DIExpression(), !3349, ptr %8, !DIExpression(), !3350)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !3351
    #dbg_assign(i1 poison, !3338, !DIExpression(), !3351, ptr %9, !DIExpression(), !3350)
    #dbg_value(ptr %0, !3329, !DIExpression(), !3344)
    #dbg_value(ptr %1, !3330, !DIExpression(), !3344)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3352
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3352
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !3353
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !3353
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !3354
  %10 = icmp eq ptr %1, null, !dbg !3355
  br i1 %10, label %42, label %11, !dbg !3357

11:                                               ; preds = %2
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3358
  %13 = load i32, ptr %12, align 4, !dbg !3358
  %14 = call i32 @Port_Fx_Take(i32 noundef %13, ptr noundef nonnull %5, ptr noundef nonnull %7, ptr noundef nonnull %6) #12, !dbg !3359
  %15 = icmp eq i32 %14, 0, !dbg !3360
  br i1 %15, label %42, label %16, !dbg !3361

16:                                               ; preds = %11
  %17 = call i32 @Port_ProjectPoint(ptr noundef nonnull %1, ptr noundef nonnull %3, ptr noundef nonnull %4) #12, !dbg !3362
  %18 = icmp eq i32 %17, 0, !dbg !3364
  br i1 %18, label %42, label %19, !dbg !3365

19:                                               ; preds = %16
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !3366
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !3366
  %20 = load i32, ptr %12, align 4, !dbg !3367
  %21 = call i32 @BtlCharApi_GetRot(i32 noundef %20, ptr noundef nonnull %8) #12, !dbg !3368
  %22 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !3369
  %23 = load float, ptr %22, align 4, !dbg !3369
  %24 = call float @Port_sinf(float noundef %23) #12, !dbg !3370
  store float %24, ptr %9, align 4, !dbg !3371, !DIAssignID !3372
    #dbg_assign(float %24, !3338, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3372, ptr %9, !DIExpression(), !3350)
  %25 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !3373
  store float 0.000000e+00, ptr %25, align 4, !dbg !3374, !DIAssignID !3375
    #dbg_assign(float 0.000000e+00, !3338, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3375, ptr %25, !DIExpression(), !3350)
  %26 = load float, ptr %22, align 4, !dbg !3376
  %27 = call float @Port_cosf(float noundef %26) #12, !dbg !3377
  %28 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !3378
  store float %27, ptr %28, align 4, !dbg !3379, !DIAssignID !3380
    #dbg_assign(float %27, !3338, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3380, ptr %28, !DIExpression(), !3350)
  %29 = load i32, ptr %12, align 4, !dbg !3381
  %30 = call float @BtlCharApi_GetGroundY(i32 noundef %29) #12, !dbg !3382
  %31 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !3383
  store float %30, ptr %31, align 4, !dbg !3384, !DIAssignID !3385
    #dbg_assign(float %30, !3338, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3385, ptr %31, !DIExpression(), !3350)
  %32 = load i32, ptr %12, align 4, !dbg !3386
  %33 = call float @BtlCharApi_GetHeight(i32 noundef %32) #12, !dbg !3387
  %34 = load float, ptr %7, align 4, !dbg !3388
  %35 = fmul float %33, %34, !dbg !3389
  %36 = load i32, ptr %6, align 4, !dbg !3390
  %37 = icmp eq i32 %36, 0, !dbg !3390
  %38 = select i1 %37, float 0x3FDCCCCCC0000000, float 1.000000e+00, !dbg !3390
  %39 = fmul float %35, %38, !dbg !3391
  %40 = fmul float %39, 2.560000e+02, !dbg !3392
  %41 = fptosi float %40 to i32, !dbg !3393
    #dbg_value(i32 %41, !3339, !DIExpression(), !3394)
    #dbg_value(ptr %9, !3341, !DIExpression(), !3394)
    #dbg_value(ptr %1, !3342, !DIExpression(), !3394)
  call void @Port_Fx_WorldSpit(ptr noundef nonnull %1, ptr noundef nonnull %9, i32 noundef %41) #12, !dbg !3395
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !3396
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !3396
  br label %42, !dbg !3397

42:                                               ; preds = %16, %2, %11, %19
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !3397
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !3397
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !3397
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3397
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3397
  ret void, !dbg !3398
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryBloodImpact(i32 noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !3399 {
    #dbg_value(i32 %0, !3403, !DIExpression(), !3405)
    #dbg_value(float %1, !3404, !DIExpression(), !3405)
  %3 = fmul float %1, 2.560000e+02, !dbg !3406
  %4 = fptosi float %3 to i32, !dbg !3407
  tail call void @Port_StoryMouthBlood(i32 noundef %0, i32 noundef %4) #14, !dbg !3408
  ret void, !dbg !3409
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryMouthBlood(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3410 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3422
    #dbg_assign(i1 poison, !3416, !DIExpression(), !3422, ptr %3, !DIExpression(), !3423)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3424
    #dbg_assign(i1 poison, !3417, !DIExpression(), !3424, ptr %4, !DIExpression(), !3423)
    #dbg_value(i32 %0, !3414, !DIExpression(), !3423)
    #dbg_value(i32 %1, !3415, !DIExpression(), !3423)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !3425
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !3425
  %5 = tail call i32 @Port_Fx_Enabled() #12, !dbg !3426
  %6 = icmp eq i32 %5, 0, !dbg !3428
  br i1 %6, label %18, label %7, !dbg !3429

7:                                                ; preds = %2
  %8 = call i32 @Port_StoryMouthPose(i32 noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #14, !dbg !3430
  %9 = icmp eq i32 %8, 0, !dbg !3431
  br i1 %9, label %18, label %10, !dbg !3432

10:                                               ; preds = %7
  tail call void @Port_StoryFaceFrame(i32 noundef %0, i32 noundef 10) #12, !dbg !3433
  %11 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3435
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !3436
  %13 = load i32, ptr %12, align 4, !dbg !3436
  %14 = tail call float @BtlCharApi_GetHeight(i32 noundef %13) #12, !dbg !3437
  %15 = sitofp i32 %1 to float, !dbg !3438
  %16 = fmul float %14, %15, !dbg !3439
  %17 = fptosi float %16 to i32, !dbg !3440
    #dbg_value(i32 %17, !3418, !DIExpression(), !3441)
    #dbg_value(ptr %4, !3420, !DIExpression(), !3441)
    #dbg_value(ptr %3, !3421, !DIExpression(), !3441)
  call void @Port_Fx_WorldMouthSpit(ptr noundef nonnull %3, ptr noundef nonnull %4, i32 noundef %17) #12, !dbg !3442
  br label %18, !dbg !3443

18:                                               ; preds = %2, %7, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !3443
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !3443
  ret void, !dbg !3444
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryBodyImpact(i32 noundef %0) local_unnamed_addr #0 !dbg !3445 {
  %2 = alloca %struct.BtlMemberHitFxReq, align 4, !DIAssignID !3452
    #dbg_assign(i1 poison, !3451, !DIExpression(), !3452, ptr %2, !DIExpression(), !3453)
    #dbg_value(i32 %0, !3449, !DIExpression(), !3453)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3454
  %3 = icmp ugt i32 %0, 15, !dbg !3455
  br i1 %3, label %15, label %4, !dbg !3455

4:                                                ; preds = %1
  %5 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3457
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3458
    #dbg_value(ptr addrspace(271) %6, !3450, !DIExpression(), !3453)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !3459
  br i1 %7, label %15, label %8, !dbg !3460

8:                                                ; preds = %4
  %9 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 44) #12, !dbg !3461
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !3462
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !3463
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !3464
  store i32 %11, ptr %12, align 4, !dbg !3465, !DIAssignID !3466
    #dbg_assign(i32 %11, !3451, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3466, ptr %12, !DIExpression(), !3453)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !3467
  store i32 2, ptr %13, align 4, !dbg !3468, !DIAssignID !3469
    #dbg_assign(i32 2, !3451, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3469, ptr %13, !DIExpression(), !3453)
  call void @BtlCharApi_GetNodePos(i32 noundef %11, i32 noundef 16, ptr noundef nonnull %2) #12, !dbg !3470
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !3471
  store float 1.000000e+00, ptr %14, align 4, !dbg !3472, !DIAssignID !3473
    #dbg_assign(float 1.000000e+00, !3451, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3473, ptr %14, !DIExpression(), !3453)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !3474
  br label %15, !dbg !3475

15:                                               ; preds = %1, %4, %8
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3475
  ret void, !dbg !3476
}

; Function Attrs: noimplicitfloat
declare !dbg !3477 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3480 dso_local void @BtlCharApi_GetNodeMtx(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !3484 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3488 dso_local float @BtlCharApi_GetGroundY(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3489 dso_local void @Port_StoryFaceFrame(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryHitFx(i32 noundef %0) local_unnamed_addr #0 !dbg !3490 {
  %2 = alloca %struct.BtlMemberHitFxReq, align 4, !DIAssignID !3497
    #dbg_assign(i1 poison, !3496, !DIExpression(), !3497, ptr %2, !DIExpression(), !3498)
    #dbg_value(i32 %0, !3494, !DIExpression(), !3498)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !3499
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3500
    #dbg_value(ptr addrspace(271) %4, !3495, !DIExpression(), !3498)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3501
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3502
  br i1 %5, label %13, label %6, !dbg !3504

6:                                                ; preds = %1
  %7 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 44) #12, !dbg !3505
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !3506
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3507
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !3508
  store i32 %9, ptr %10, align 4, !dbg !3509, !DIAssignID !3510
    #dbg_assign(i32 %9, !3496, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3510, ptr %10, !DIExpression(), !3498)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !3511
  store i32 6, ptr %11, align 4, !dbg !3512, !DIAssignID !3513
    #dbg_assign(i32 6, !3496, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3513, ptr %11, !DIExpression(), !3498)
  call void @BtlCharApi_GetNodePos(i32 noundef %9, i32 noundef 3, ptr noundef nonnull %2) #12, !dbg !3514
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !3515
  store float 1.000000e+00, ptr %12, align 4, !dbg !3516, !DIAssignID !3517
    #dbg_assign(float 1.000000e+00, !3496, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3517, ptr %12, !DIExpression(), !3498)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !3518
  br label %13, !dbg !3519

13:                                               ; preds = %1, %6
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3519
  ret void, !dbg !3520
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnFlashReq20(ptr noundef %0) local_unnamed_addr #0 !dbg !3521 {
  %2 = alloca %struct.FxPosArg, align 4, !DIAssignID !3530
    #dbg_assign(i1 poison, !3524, !DIExpression(), !3530, ptr %2, !DIExpression(), !3531)
    #dbg_value(ptr %0, !3523, !DIExpression(), !3531)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3532
    #dbg_value(ptr %0, !2536, !DIExpression(), !3533)
    #dbg_value(i32 32, !2537, !DIExpression(), !3533)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3533)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4710, !dbg !3535
  %4 = load i8, ptr %3, align 1, !dbg !3535
  %5 = and i8 %4, 1, !dbg !3536
  %6 = icmp eq i8 %5, 0, !dbg !3537
  br i1 %6, label %17, label %7, !dbg !3538

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !3539
  store i32 14, ptr %8, align 4, !dbg !3540, !DIAssignID !3541
    #dbg_assign(i32 14, !3524, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3541, ptr %8, !DIExpression(), !3531)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3542
  %10 = load i32, ptr %9, align 4, !dbg !3543
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !3544
  store i32 %10, ptr %11, align 4, !dbg !3545, !DIAssignID !3546
    #dbg_assign(i32 %10, !3524, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3546, ptr %11, !DIExpression(), !3531)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !3547
  store i32 0, ptr %12, align 4, !dbg !3548, !DIAssignID !3549
    #dbg_assign(i32 0, !3524, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3549, ptr %12, !DIExpression(), !3531)
  call void @BtlCharApi_GetNodePos(i32 noundef %10, i32 noundef 46, ptr noundef nonnull %2) #12, !dbg !3550
  %13 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !3551
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !3552
    #dbg_value(ptr addrspace(271) %14, !3525, !DIExpression(), !3553)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3554
    #dbg_value(ptr %15, !3529, !DIExpression(), !3553)
  %16 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !3555
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %16) #12, !dbg !3556
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !3557
  call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 70) #12, !dbg !3558
  br label %17, !dbg !3559

17:                                               ; preds = %7, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3560
  ret void, !dbg !3561
}

; Function Attrs: noimplicitfloat
declare !dbg !3562 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnFlashReq2B(ptr noundef %0) local_unnamed_addr #0 !dbg !3565 {
  %2 = alloca %struct.FxPosArg, align 4, !DIAssignID !3574
    #dbg_assign(i1 poison, !3568, !DIExpression(), !3574, ptr %2, !DIExpression(), !3575)
    #dbg_value(ptr %0, !3567, !DIExpression(), !3575)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3576
    #dbg_value(ptr %0, !2536, !DIExpression(), !3577)
    #dbg_value(i32 43, !2537, !DIExpression(), !3577)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3577)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4711, !dbg !3579
  %4 = load i8, ptr %3, align 1, !dbg !3579
  %5 = and i8 %4, 8, !dbg !3580
  %6 = icmp eq i8 %5, 0, !dbg !3580
  br i1 %6, label %18, label %7, !dbg !3581

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !3582
  store i32 13, ptr %8, align 4, !dbg !3583, !DIAssignID !3584
    #dbg_assign(i32 13, !3568, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !3584, ptr %8, !DIExpression(), !3575)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3585
  %10 = load i32, ptr %9, align 4, !dbg !3586
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !3587
  store i32 %10, ptr %11, align 4, !dbg !3588, !DIAssignID !3589
    #dbg_assign(i32 %10, !3568, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !3589, ptr %11, !DIExpression(), !3575)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !3590
  store i32 0, ptr %12, align 4, !dbg !3591, !DIAssignID !3592
    #dbg_assign(i32 0, !3568, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !3592, ptr %12, !DIExpression(), !3575)
  %13 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !3593
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !3594
    #dbg_value(ptr addrspace(271) %14, !3569, !DIExpression(), !3595)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3596
    #dbg_value(ptr %15, !3573, !DIExpression(), !3595)
  %16 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !3597
  call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef %16) #12, !dbg !3598
  %17 = load i32, ptr %9, align 4, !dbg !3599
  call void @BtlCharApi_GetNodePos(i32 noundef %17, i32 noundef 16, ptr noundef nonnull %2) #12, !dbg !3600
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !3601
  br label %18, !dbg !3602

18:                                               ; preds = %7, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3603
  ret void, !dbg !3604
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnHitSparkReq17(ptr noundef %0) local_unnamed_addr #0 !dbg !3605 {
  %2 = alloca %struct.FxHitArg, align 4, !DIAssignID !3627
    #dbg_assign(i1 poison, !3608, !DIExpression(), !3627, ptr %2, !DIExpression(), !3628)
    #dbg_value(ptr %0, !3607, !DIExpression(), !3628)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3629
    #dbg_value(ptr %0, !2536, !DIExpression(), !3630)
    #dbg_value(i32 23, !2537, !DIExpression(), !3630)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3630)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4708, !dbg !3632
  %4 = load i8, ptr %3, align 1, !dbg !3632
  %5 = icmp sgt i8 %4, -1, !dbg !3633
  br i1 %5, label %34, label %6, !dbg !3634

6:                                                ; preds = %1
  %7 = tail call i32 @BtlKiBlast_GetType(ptr noundef nonnull %0) #12, !dbg !3635
    #dbg_value(i32 %7, !3617, !DIExpression(), !3628)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !3636
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %8) #12, !dbg !3637
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3638
  %10 = load i32, ptr %9, align 4, !dbg !3639
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3640
  store i32 %10, ptr %11, align 4, !dbg !3641, !DIAssignID !3642
    #dbg_assign(i32 %10, !3608, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3642, ptr %11, !DIExpression(), !3628)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3568, !dbg !3643
  %13 = load i32, ptr %12, align 4, !dbg !3644
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !3645
  store i32 %13, ptr %14, align 4, !dbg !3646, !DIAssignID !3647
    #dbg_assign(i32 %13, !3608, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3647, ptr %14, !DIExpression(), !3628)
  %15 = call i32 @BtlKiBlast_GetUnk3(ptr noundef nonnull %0) #12, !dbg !3648
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !3649
  store i32 %15, ptr %16, align 4, !dbg !3650, !DIAssignID !3651
    #dbg_assign(i32 %15, !3608, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !3651, ptr %16, !DIExpression(), !3628)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !3652
  store float 1.000000e+00, ptr %17, align 4, !dbg !3653, !DIAssignID !3654
    #dbg_assign(float 1.000000e+00, !3608, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !3654, ptr %17, !DIExpression(), !3628)
  %18 = call i32 @BtlChar_TestMemberUnk70(ptr noundef nonnull %0) #12, !dbg !3655
  %19 = icmp eq i32 %18, 0, !dbg !3657
  %20 = select i1 %19, i32 %7, i32 1, !dbg !3658
    #dbg_value(i32 %20, !3617, !DIExpression(), !3628)
  %21 = load i32, ptr %14, align 4, !dbg !3659
  switch i32 %21, label %25 [
    i32 21, label %23
    i32 35, label %22
  ], !dbg !3661

22:                                               ; preds = %6
    #dbg_assign(i32 45, !3608, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !3662, ptr %14, !DIExpression(), !3628)
  br label %23, !dbg !3663

23:                                               ; preds = %6, %22
  %24 = phi i32 [ 45, %22 ], [ 31, %6 ]
  store i32 %24, ptr %14, align 4, !dbg !3666, !DIAssignID !3662
  br label %25, !dbg !3667

25:                                               ; preds = %23, %6
  %26 = phi i32 [ %21, %6 ], [ %24, %23 ]
  switch i32 %20, label %29 [
    i32 5, label %34
    i32 4, label %27
  ], !dbg !3667

27:                                               ; preds = %25
  %28 = call i32 @BtlObj_GetNodeSide(i32 noundef %26) #12, !dbg !3668
    #dbg_value(i32 %28, !3618, !DIExpression(), !3669)
    #dbg_value(ptr %2, !3625, !DIExpression(), !3669)
  call void @EftDisc_SpawnHeld(ptr noundef nonnull %2, i32 noundef %28) #12, !dbg !3670
  br label %34, !dbg !3671

29:                                               ; preds = %25
  %30 = and i32 %20, -2, !dbg !3672
  %31 = icmp eq i32 %30, 2, !dbg !3672
  br i1 %31, label %34, label %32, !dbg !3672

32:                                               ; preds = %29
  %33 = call i32 @EftBlastCharge_Start(ptr noundef nonnull %2) #12, !dbg !3674
  br label %34

34:                                               ; preds = %25, %29, %32, %27, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !3677
  ret void, !dbg !3678
}

; Function Attrs: noimplicitfloat
declare !dbg !3679 dso_local i32 @BtlKiBlast_GetType(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3680 dso_local i32 @BtlKiBlast_GetUnk3(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3681 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3682 dso_local i32 @BtlObj_GetNodeSide(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3683 dso_local void @EftDisc_SpawnHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3686 dso_local i32 @EftBlastCharge_Start(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFx_UpdateAura(ptr noundef %0) local_unnamed_addr #0 !dbg !3689 {
    #dbg_value(ptr %0, !3691, !DIExpression(), !3712)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !3713
    #dbg_value(ptr addrspace(271) %2, !3692, !DIExpression(), !3712)
  %3 = tail call ptr addrspace(271) @BtlMember_GetActiveGauge(ptr noundef %0) #12, !dbg !3714
    #dbg_value(ptr addrspace(271) %3, !3693, !DIExpression(), !3712)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !3715
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3715
  %6 = icmp sgt i32 %5, 0, !dbg !3717
  br i1 %6, label %7, label %15, !dbg !3718

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !3719
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !3719
  %10 = sitofp i32 %9 to float, !dbg !3721
  %11 = uitofp nneg i32 %5 to float, !dbg !3722
  %12 = fdiv float %10, %11, !dbg !3723
    #dbg_value(float %12, !3694, !DIExpression(), !3712)
  %13 = fcmp olt float %12, 5.000000e-01, !dbg !3724
  br i1 %13, label %14, label %15, !dbg !3726

14:                                               ; preds = %7
    #dbg_value(float 0.000000e+00, !3694, !DIExpression(), !3712)
  br label %15, !dbg !3727

15:                                               ; preds = %1, %7, %14
  %16 = phi float [ 0.000000e+00, %14 ], [ %12, %7 ], [ 0.000000e+00, %1 ], !dbg !3729
    #dbg_value(float %16, !3694, !DIExpression(), !3712)
  %17 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #12, !dbg !3730
  %18 = and i32 %17, 16, !dbg !3732
  %19 = icmp eq i32 %18, 0, !dbg !3733
  br i1 %19, label %24, label %20, !dbg !3734

20:                                               ; preds = %15
  %21 = tail call i32 @BtlMember_HasAnyListedAbility(ptr noundef %0) #12, !dbg !3735
  %22 = icmp eq i32 %21, 0, !dbg !3738
  %23 = select i1 %22, float 0.000000e+00, float %16, !dbg !3739
  br label %24, !dbg !3739

24:                                               ; preds = %20, %15
  %25 = phi float [ %23, %20 ], [ %16, %15 ], !dbg !3712
    #dbg_value(float %25, !3694, !DIExpression(), !3712)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2624, !dbg !3740
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !3740
  %28 = and i32 %27, 262144, !dbg !3742
  %29 = icmp eq i32 %28, 0, !dbg !3743
    #dbg_value(float poison, !3694, !DIExpression(), !3712)
    #dbg_value(ptr %0, !2536, !DIExpression(), !3744)
    #dbg_value(i32 19, !2537, !DIExpression(), !3744)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3744)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !3747
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4708, !dbg !3748
  %32 = load i8, ptr %31, align 1, !dbg !3748
  %33 = zext i8 %32 to i32, !dbg !3748
  %34 = and i32 %33, 8, !dbg !3749
  %35 = icmp eq i32 %34, 0, !dbg !3749
  %36 = select i1 %35, i1 %29, i1 false, !dbg !3750
  %37 = select i1 %36, float %25, float 1.000000e+00, !dbg !3750
    #dbg_value(float %37, !3694, !DIExpression(), !3712)
    #dbg_value(ptr %0, !2536, !DIExpression(), !3751)
    #dbg_value(i32 20, !2537, !DIExpression(), !3751)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3751)
  %38 = and i32 %33, 16, !dbg !3754
  %39 = icmp eq i32 %38, 0, !dbg !3754
  br i1 %39, label %43, label %40, !dbg !3755

40:                                               ; preds = %24
    #dbg_value(float 0.000000e+00, !3694, !DIExpression(), !3712)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3756
  %42 = load i32, ptr %41, align 4, !dbg !3756
  tail call void @EftAura_Command(i32 noundef %42, i32 noundef 7) #12, !dbg !3758
  br label %43, !dbg !3759

43:                                               ; preds = %40, %24
  %44 = phi float [ 0.000000e+00, %40 ], [ %37, %24 ], !dbg !3712
    #dbg_value(float %44, !3694, !DIExpression(), !3712)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3760
  %46 = load i32, ptr %45, align 4, !dbg !3760
  %47 = tail call i32 @BtlCharApi_GetChara(i32 noundef %46) #12, !dbg !3761
    #dbg_value(i32 %47, !3695, !DIExpression(), !3762)
  %48 = tail call i32 @Port_Beta8EffectTier(i32 noundef %47) #12, !dbg !3763
    #dbg_value(i32 %48, !3697, !DIExpression(), !3762)
    #dbg_value(ptr %0, !2536, !DIExpression(), !3764)
    #dbg_value(i32 7, !2537, !DIExpression(), !3764)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3764)
  %49 = load i8, ptr %30, align 2, !dbg !3766
  %50 = icmp sgt i8 %49, -1, !dbg !3767
  br i1 %50, label %55, label %51, !dbg !3768

51:                                               ; preds = %43
    #dbg_value(ptr %0, !2536, !DIExpression(), !3769)
    #dbg_value(i32 20, !2537, !DIExpression(), !3769)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3769)
  %52 = load i8, ptr %31, align 1, !dbg !3771
  %53 = and i8 %52, 16, !dbg !3772
  %54 = icmp eq i8 %53, 0, !dbg !3772
  br label %55

55:                                               ; preds = %51, %43
  %56 = phi i1 [ false, %43 ], [ %54, %51 ], !dbg !3762
  %57 = zext i1 %56 to i32, !dbg !3773
    #dbg_value(i32 %57, !3698, !DIExpression(), !3762)
  %58 = load i32, ptr %0, align 4, !dbg !3774
  %59 = load i32, ptr %45, align 4, !dbg !3775
  %60 = tail call float @Port_Beta8ChargeUpdate(i32 noundef %58, i32 noundef %59, i32 noundef %47, i32 noundef %57) #12, !dbg !3776
    #dbg_value(float %60, !3699, !DIExpression(), !3762)
  %61 = fcmp ogt float %60, 0.000000e+00, !dbg !3777
  br i1 %61, label %62, label %77, !dbg !3778

62:                                               ; preds = %55
    #dbg_value(ptr %0, !2536, !DIExpression(), !3779)
    #dbg_value(i32 20, !2537, !DIExpression(), !3779)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3779)
  %63 = load i8, ptr %31, align 1, !dbg !3781
  %64 = and i8 %63, 16, !dbg !3782
  %65 = icmp eq i8 %64, 0, !dbg !3782
  br i1 %65, label %66, label %77, !dbg !3783

66:                                               ; preds = %62
  %67 = fmul float %60, 5.000000e-01, !dbg !3784
  %68 = fadd float %67, 5.000000e-01, !dbg !3785
    #dbg_value(float %68, !3700, !DIExpression(), !3786)
  %69 = fcmp olt float %44, %68, !dbg !3787
  %70 = select i1 %69, float %68, float %44, !dbg !3789
    #dbg_value(float %70, !3694, !DIExpression(), !3712)
  br i1 %56, label %71, label %77, !dbg !3790

71:                                               ; preds = %66
  %72 = icmp eq i32 %48, 2, !dbg !3792
  %73 = icmp eq i32 %48, 1, !dbg !3793
  %74 = select i1 %73, float 2.000000e+00, float 1.500000e+00, !dbg !3793
  %75 = select i1 %72, float 3.500000e+00, float %74, !dbg !3793
  %76 = fmul float %75, %60, !dbg !3794
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef %76, float noundef 0x3FC9999980000000) #12, !dbg !3795
  br label %77, !dbg !3795

77:                                               ; preds = %66, %71, %62, %55
  %78 = phi float [ %44, %62 ], [ %44, %55 ], [ %70, %71 ], [ %70, %66 ], !dbg !3712
    #dbg_value(float %78, !3694, !DIExpression(), !3712)
  %79 = fcmp ogt float %78, 0.000000e+00, !dbg !3796
  %80 = load i32, ptr %45, align 4, !dbg !3798
  br i1 %79, label %81, label %83, !dbg !3799

81:                                               ; preds = %77
  tail call void @EftAura_Command(i32 noundef %80, i32 noundef 0) #12, !dbg !3800
  %82 = load i32, ptr %45, align 4, !dbg !3802
  tail call void @EftAura_SetLevel(i32 noundef %82, float noundef %78) #12, !dbg !3803
  br label %84, !dbg !3804

83:                                               ; preds = %77
  tail call void @EftAura_Command(i32 noundef %80, i32 noundef 1) #12, !dbg !3805
  br label %84

84:                                               ; preds = %83, %81
  %85 = tail call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #12, !dbg !3807
  %86 = and i32 %85, 16, !dbg !3808
  %87 = icmp eq i32 %86, 0, !dbg !3809
  br i1 %87, label %88, label %153, !dbg !3810

88:                                               ; preds = %84
    #dbg_value(ptr %0, !2536, !DIExpression(), !3811)
    #dbg_value(i32 7, !2537, !DIExpression(), !3811)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3811)
  %89 = load i8, ptr %30, align 1, !dbg !3813
  %90 = icmp sgt i8 %89, -1, !dbg !3814
  br i1 %90, label %140, label %91, !dbg !3815

91:                                               ; preds = %88
    #dbg_value(ptr %0, !2536, !DIExpression(), !3816)
    #dbg_value(i32 8, !2537, !DIExpression(), !3816)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3816)
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 4707, !dbg !3818
  %93 = load i8, ptr %92, align 1, !dbg !3818
  %94 = and i8 %93, 1, !dbg !3819
  %95 = icmp eq i8 %94, 0, !dbg !3820
  br i1 %95, label %96, label %115, !dbg !3821

96:                                               ; preds = %91
    #dbg_value(ptr %0, !2536, !DIExpression(), !3822)
    #dbg_value(i32 20, !2537, !DIExpression(), !3822)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3822)
  %97 = load i8, ptr %31, align 1, !dbg !3824
  %98 = and i8 %97, 16, !dbg !3825
  %99 = icmp eq i8 %98, 0, !dbg !3825
  br i1 %99, label %100, label %115, !dbg !3826

100:                                              ; preds = %96
  %101 = tail call i32 @Port_NetActive() #12, !dbg !3827
  %102 = icmp eq i32 %101, 0, !dbg !3828
  br i1 %102, label %103, label %115, !dbg !3829

103:                                              ; preds = %100
  %104 = tail call i32 @BattleReplay_IsActive() #12, !dbg !3830
  %105 = icmp eq i32 %104, 0, !dbg !3831
  br i1 %105, label %106, label %115, !dbg !3832

106:                                              ; preds = %103
  %107 = load i32, ptr %45, align 4, !dbg !3833
  %108 = tail call i32 @BtlCharApi_GetChara(i32 noundef %107) #12, !dbg !3834
    #dbg_value(i32 %108, !3703, !DIExpression(), !3835)
  %109 = tail call i32 @Port_Beta8EffectTier(i32 noundef %108) #12, !dbg !3836
  %110 = freeze i32 %109, !dbg !3838
  %111 = icmp eq i32 %110, 0, !dbg !3838
  br i1 %111, label %112, label %113, !dbg !3839

112:                                              ; preds = %106
  switch i32 %108, label %115 [
    i32 234, label %113
    i32 224, label %113
  ], !dbg !3840

113:                                              ; preds = %112, %112, %106
  %114 = load i32, ptr %45, align 4, !dbg !3841
  tail call void @Port_EftAuraHoldCharge(i32 noundef %114) #12, !dbg !3843
  br label %115, !dbg !3844

115:                                              ; preds = %113, %112, %103, %100, %96, %91
  %116 = load i8, ptr %30, align 1, !dbg !3845
    #dbg_value(ptr %0, !2560, !DIExpression(), !3848)
    #dbg_value(i32 7, !2561, !DIExpression(), !3848)
    #dbg_value(i32 0, !2562, !DIExpression(), !3848)
    #dbg_value(ptr %0, !2536, !DIExpression(), !3849)
    #dbg_value(i32 7, !2537, !DIExpression(), !3849)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3849)
  %117 = icmp sgt i8 %116, -1, !dbg !3850
  br i1 %117, label %140, label %118, !dbg !3851

118:                                              ; preds = %115
    #dbg_value(ptr %0, !2548, !DIExpression(), !3852)
    #dbg_value(i32 7, !2549, !DIExpression(), !3852)
    #dbg_value(!DIArgList(i32 1, i32 7), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3852)
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !3854
  %120 = load i8, ptr %119, align 1, !dbg !3855
  %121 = icmp slt i8 %120, 0, !dbg !3856
    #dbg_value(i1 %121, !2562, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3848)
  br i1 %121, label %146, label %122, !dbg !3857

122:                                              ; preds = %118
  %123 = load i32, ptr %45, align 4, !dbg !3858
  tail call void @EftAura_Command(i32 noundef %123, i32 noundef 2) #12, !dbg !3859
  %124 = load i32, ptr %45, align 4, !dbg !3860
  %125 = tail call i32 @BtlCharApi_GetChara(i32 noundef %124) #12, !dbg !3861
  %126 = tail call i32 @Port_Beta8EffectTier(i32 noundef %125) #12, !dbg !3862
    #dbg_value(i32 %126, !3708, !DIExpression(), !3863)
  %127 = icmp eq i32 %126, 0, !dbg !3864
  br i1 %127, label %137, label %128, !dbg !3866

128:                                              ; preds = %122
  %129 = tail call i32 @Port_NetActive() #12, !dbg !3867
  %130 = icmp eq i32 %129, 0, !dbg !3868
  br i1 %130, label %131, label %137, !dbg !3869

131:                                              ; preds = %128
  %132 = tail call i32 @BattleReplay_IsActive() #12, !dbg !3870
  %133 = icmp eq i32 %132, 0, !dbg !3871
  br i1 %133, label %134, label %137, !dbg !3872

134:                                              ; preds = %131
  %135 = icmp eq i32 %126, 2, !dbg !3873
  %136 = select i1 %135, float 3.000000e+00, float 1.500000e+00, !dbg !3874
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef %136, float noundef 0x3FC9999980000000) #12, !dbg !3875
  br label %137, !dbg !3875

137:                                              ; preds = %122, %128, %131, %134
  tail call void @BtlParam_GetUnk0(ptr noundef nonnull %0) #12, !dbg !3876
  %138 = load i8, ptr %30, align 1, !dbg !3877
  %139 = icmp sgt i8 %138, -1, !dbg !3881
    #dbg_value(ptr %0, !2584, !DIExpression(), !3882)
    #dbg_value(i32 7, !2585, !DIExpression(), !3882)
    #dbg_value(i32 0, !2586, !DIExpression(), !3882)
    #dbg_value(ptr %0, !2536, !DIExpression(), !3883)
    #dbg_value(i32 7, !2537, !DIExpression(), !3883)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3883)
  br i1 %139, label %140, label %146, !dbg !3884

140:                                              ; preds = %88, %115, %137
    #dbg_value(ptr %0, !2548, !DIExpression(), !3885)
    #dbg_value(i32 7, !2549, !DIExpression(), !3885)
    #dbg_value(!DIArgList(i32 1, i32 7), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3885)
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !3887
  %142 = load i8, ptr %141, align 1, !dbg !3888
    #dbg_value(i8 %142, !2586, !DIExpression(DW_OP_constu, 7, DW_OP_shr, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3882)
  %143 = icmp sgt i8 %142, -1, !dbg !3889
  br i1 %143, label %146, label %144, !dbg !3890

144:                                              ; preds = %140
  %145 = load i32, ptr %45, align 4, !dbg !3891
  tail call void @EftAura_Command(i32 noundef %145, i32 noundef 3) #12, !dbg !3893
  tail call void @BtlParam_GetUnk0(ptr noundef nonnull %0) #12, !dbg !3894
  br label %146, !dbg !3895

146:                                              ; preds = %118, %137, %144, %140
    #dbg_value(ptr %0, !2536, !DIExpression(), !3896)
    #dbg_value(i32 8, !2537, !DIExpression(), !3896)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3896)
  %147 = getelementptr inbounds nuw i8, ptr %0, i64 4707, !dbg !3899
  %148 = load i8, ptr %147, align 1, !dbg !3899
  %149 = and i8 %148, 1, !dbg !3900
  %150 = icmp eq i8 %149, 0, !dbg !3901
  br i1 %150, label %153, label %151, !dbg !3902

151:                                              ; preds = %146
  %152 = load i32, ptr %45, align 4, !dbg !3903
  tail call void @EftAura_Command(i32 noundef %152, i32 noundef 4) #12, !dbg !3905
  tail call void @BtlParam_GetUnk0(ptr noundef nonnull %0) #12, !dbg !3906
  br label %153, !dbg !3907

153:                                              ; preds = %146, %151, %84
  ret i32 undef, !dbg !3908
}

; Function Attrs: noimplicitfloat
declare !dbg !3909 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare dso_local i32 @BtlMember_HasAnyListedAbility(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3910 dso_local void @EftAura_Command(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3913 dso_local i32 @BtlCharApi_GetChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3914 dso_local i32 @Port_Beta8EffectTier(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3916 dso_local float @Port_Beta8ChargeUpdate(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3919 dso_local void @ChrCam_AddShake(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3922 dso_local void @EftAura_SetLevel(i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3925 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3926 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3929 dso_local void @Port_EftAuraHoldCharge(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3930 dso_local void @BtlParam_GetUnk0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateChargeFx(ptr noundef %0) local_unnamed_addr #0 !dbg !3931 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !3940
    #dbg_assign(i1 poison, !3934, !DIExpression(), !3940, ptr %2, !DIExpression(), !3941)
    #dbg_value(ptr %0, !3933, !DIExpression(), !3941)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !3942
    #dbg_value(ptr %0, !2536, !DIExpression(), !3943)
    #dbg_value(i32 7, !2537, !DIExpression(), !3943)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3943)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !3946
  %4 = load i8, ptr %3, align 1, !dbg !3947
  %5 = icmp sgt i8 %4, -1, !dbg !3948
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3949
  %7 = load i32, ptr %6, align 4, !dbg !3949
  %8 = tail call i32 @EftCharge_IsActive(i32 noundef %7) #12, !dbg !3949
  %9 = icmp eq i32 %8, 0, !dbg !3949
  br i1 %5, label %13, label %10, !dbg !3950

10:                                               ; preds = %1
  br i1 %9, label %11, label %16, !dbg !3951

11:                                               ; preds = %10
  %12 = load i32, ptr %6, align 4, !dbg !3954
  store i32 %12, ptr %2, align 16, !dbg !3956, !DIAssignID !3957
    #dbg_assign(i32 %12, !3934, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3957, ptr %2, !DIExpression(), !3941)
  call void @EftCharge_Start(ptr noundef nonnull %2) #12, !dbg !3958
  br label %16, !dbg !3959

13:                                               ; preds = %1
  br i1 %9, label %16, label %14, !dbg !3960

14:                                               ; preds = %13
  %15 = load i32, ptr %6, align 4, !dbg !3962
  tail call void @EftCharge_Stop(i32 noundef %15) #12, !dbg !3964
  br label %16, !dbg !3965

16:                                               ; preds = %13, %14, %10, %11
    #dbg_value(ptr %0, !2536, !DIExpression(), !3966)
    #dbg_value(i32 8, !2537, !DIExpression(), !3966)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3966)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4707, !dbg !3968
  %18 = load i8, ptr %17, align 1, !dbg !3968
  %19 = and i8 %18, 1, !dbg !3969
  %20 = icmp eq i8 %19, 0, !dbg !3970
  br i1 %20, label %46, label %21, !dbg !3971

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3972
  %23 = load i32, ptr %22, align 4, !dbg !3972
  call void @EftCharge_Burst(i32 noundef %23) #12, !dbg !3973
    #dbg_value(ptr %0, !2560, !DIExpression(), !3974)
    #dbg_value(i32 8, !2561, !DIExpression(), !3974)
    #dbg_value(i32 0, !2562, !DIExpression(), !3974)
    #dbg_value(ptr %0, !2536, !DIExpression(), !3976)
    #dbg_value(i32 8, !2537, !DIExpression(), !3976)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3976)
  %24 = load i8, ptr %17, align 1, !dbg !3978
  %25 = and i8 %24, 1, !dbg !3979
  %26 = icmp eq i8 %25, 0, !dbg !3979
  br i1 %26, label %46, label %27, !dbg !3980

27:                                               ; preds = %21
    #dbg_value(ptr %0, !2548, !DIExpression(), !3981)
    #dbg_value(i32 8, !2549, !DIExpression(), !3981)
    #dbg_value(!DIArgList(i32 1, i32 0), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !3981)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4716, !dbg !3983
  %29 = load i8, ptr %28, align 1, !dbg !3983
  %30 = and i8 %29, 1, !dbg !3984
    #dbg_value(i8 %30, !2562, !DIExpression(DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3974)
  %31 = icmp eq i8 %30, 0, !dbg !3985
  br i1 %31, label %32, label %46, !dbg !3986

32:                                               ; preds = %27
  %33 = load i32, ptr %22, align 4, !dbg !3987
  %34 = call i32 @BtlCharApi_GetChara(i32 noundef %33) #12, !dbg !3988
  %35 = call i32 @Port_Beta8EffectTier(i32 noundef %34) #12, !dbg !3989
    #dbg_value(i32 %35, !3935, !DIExpression(), !3990)
  %36 = icmp eq i32 %35, 0, !dbg !3991
  br i1 %36, label %46, label %37, !dbg !3993

37:                                               ; preds = %32
  %38 = call i32 @Port_NetActive() #12, !dbg !3994
  %39 = icmp eq i32 %38, 0, !dbg !3995
  br i1 %39, label %40, label %46, !dbg !3996

40:                                               ; preds = %37
  %41 = call i32 @BattleReplay_IsActive() #12, !dbg !3997
  %42 = icmp eq i32 %41, 0, !dbg !3998
  br i1 %42, label %43, label %46, !dbg !3999

43:                                               ; preds = %40
  %44 = icmp eq i32 %35, 2, !dbg !4000
  %45 = select i1 %44, float 3.000000e+00, float 1.500000e+00, !dbg !4001
  call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef %45, float noundef 0x3FC9999980000000) #12, !dbg !4002
  br label %46, !dbg !4002

46:                                               ; preds = %21, %32, %37, %40, %43, %27, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4003
  ret void, !dbg !4004
}

; Function Attrs: noimplicitfloat
declare !dbg !4005 dso_local i32 @EftCharge_IsActive(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4006 dso_local void @EftCharge_Start(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4010 dso_local void @EftCharge_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4011 dso_local void @EftCharge_Burst(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFx_UpdatePowerUpLook(ptr noundef %0) local_unnamed_addr #0 !dbg !4012 {
    #dbg_value(ptr %0, !4014, !DIExpression(), !4016)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !4017
    #dbg_value(ptr addrspace(271) %2, !4015, !DIExpression(), !4016)
  %3 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #12, !dbg !4018
  %4 = and i32 %3, 16, !dbg !4020
  %5 = icmp eq i32 %4, 0, !dbg !4021
  br i1 %5, label %9, label %6, !dbg !4022

6:                                                ; preds = %1
  %7 = tail call i32 @BtlMember_HasAnyListedAbility(ptr noundef %0) #12, !dbg !4023
  %8 = icmp eq i32 %7, 0, !dbg !4024
  br i1 %8, label %42, label %9, !dbg !4025

9:                                                ; preds = %6, %1
    #dbg_value(ptr %0, !2536, !DIExpression(), !4026)
    #dbg_value(i32 5, !2537, !DIExpression(), !4026)
    #dbg_value(!DIArgList(i32 1, i32 5), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4026)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !4030
  %11 = load i8, ptr %10, align 1, !dbg !4031
  %12 = zext i8 %11 to i32, !dbg !4031
  %13 = and i32 %12, 32, !dbg !4032
  %14 = icmp eq i32 %13, 0, !dbg !4032
  br i1 %14, label %15, label %37, !dbg !4033

15:                                               ; preds = %9
    #dbg_value(ptr %0, !2560, !DIExpression(), !4034)
    #dbg_value(i32 4, !2561, !DIExpression(), !4034)
    #dbg_value(i32 0, !2562, !DIExpression(), !4034)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4038)
    #dbg_value(i32 4, !2537, !DIExpression(), !4038)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4038)
  %16 = and i32 %12, 16, !dbg !4040
  %17 = icmp eq i32 %16, 0, !dbg !4040
  br i1 %17, label %28, label %18, !dbg !4041

18:                                               ; preds = %15
    #dbg_value(ptr %0, !2548, !DIExpression(), !4042)
    #dbg_value(i32 4, !2549, !DIExpression(), !4042)
    #dbg_value(!DIArgList(i32 1, i32 4), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4042)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !4044
  %20 = load i8, ptr %19, align 1, !dbg !4045
    #dbg_value(i8 %20, !2562, !DIExpression(DW_OP_constu, 4, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4034)
  %21 = and i8 %20, 16, !dbg !4046
  %22 = icmp eq i8 %21, 0, !dbg !4046
  br i1 %22, label %23, label %28, !dbg !4047

23:                                               ; preds = %18
  %24 = load i32, ptr %0, align 4, !dbg !4048
  tail call void @EftGlow_Request(i32 noundef %24, i32 noundef 0) #12, !dbg !4050
  %25 = load i32, ptr %0, align 4, !dbg !4051
  tail call void @EftAura_Command(i32 noundef %25, i32 noundef 6) #12, !dbg !4052
  %26 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !4053
  tail call void @BtlObj_SetColorMode(ptr noundef %26, i32 noundef 6, i32 noundef 1) #12, !dbg !4054
  %27 = load i8, ptr %10, align 2, !dbg !4055
  br label %28, !dbg !4059

28:                                               ; preds = %15, %23, %18
  %29 = phi i8 [ %11, %15 ], [ %27, %23 ], [ %11, %18 ], !dbg !4055
    #dbg_value(ptr %0, !2584, !DIExpression(), !4060)
    #dbg_value(i32 4, !2585, !DIExpression(), !4060)
    #dbg_value(i32 0, !2586, !DIExpression(), !4060)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4061)
    #dbg_value(i32 4, !2537, !DIExpression(), !4061)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4061)
  %30 = and i8 %29, 16, !dbg !4062
  %31 = icmp eq i8 %30, 0, !dbg !4062
  br i1 %31, label %32, label %42, !dbg !4063

32:                                               ; preds = %28
    #dbg_value(ptr %0, !2548, !DIExpression(), !4064)
    #dbg_value(i32 4, !2549, !DIExpression(), !4064)
    #dbg_value(!DIArgList(i32 1, i32 4), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4064)
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !4066
  %34 = load i8, ptr %33, align 1, !dbg !4067
    #dbg_value(i8 %34, !2586, !DIExpression(DW_OP_constu, 4, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4060)
  %35 = and i8 %34, 16, !dbg !4068
  %36 = icmp eq i8 %35, 0, !dbg !4068
  br i1 %36, label %42, label %37, !dbg !4069

37:                                               ; preds = %32, %9
  %38 = phi i32 [ 2, %9 ], [ 1, %32 ]
  %39 = load i32, ptr %0, align 4, !dbg !4070
  tail call void @EftGlow_Request(i32 noundef %39, i32 noundef %38) #12, !dbg !4070
  %40 = load i32, ptr %0, align 4, !dbg !4070
  tail call void @EftAura_Command(i32 noundef %40, i32 noundef 5) #12, !dbg !4070
  %41 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !4070
  tail call void @BtlObj_SetColorMode(ptr noundef %41, i32 noundef 6, i32 noundef 0) #12, !dbg !4070
  br label %42, !dbg !4071

42:                                               ; preds = %37, %28, %32, %6
  ret i32 undef, !dbg !4071
}

; Function Attrs: noimplicitfloat
declare !dbg !4072 dso_local void @EftGlow_Request(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4073 dso_local void @BtlObj_SetColorMode(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnReq6(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4076 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !4080
    #dbg_assign(i1 poison, !4079, !DIExpression(), !4080, ptr %2, !DIExpression(), !4081)
    #dbg_value(ptr %0, !4078, !DIExpression(), !4081)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4082
    #dbg_value(ptr %0, !2536, !DIExpression(), !4083)
    #dbg_value(i32 6, !2537, !DIExpression(), !4083)
    #dbg_value(!DIArgList(i32 1, i32 6), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4083)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !4086
  %4 = load i8, ptr %3, align 1, !dbg !4087
  %5 = and i8 %4, 64, !dbg !4088
  %6 = icmp eq i8 %5, 0, !dbg !4088
  br i1 %6, label %10, label %7, !dbg !4089

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4090
  %9 = load i32, ptr %8, align 4, !dbg !4092
  store i32 %9, ptr %2, align 16, !dbg !4093, !DIAssignID !4094
    #dbg_assign(i32 %9, !4079, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4094, ptr %2, !DIExpression(), !4081)
  call void @EftShock_Start(ptr noundef nonnull %2) #12, !dbg !4095
  br label %10, !dbg !4096

10:                                               ; preds = %7, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4097
  ret void, !dbg !4098
}

; Function Attrs: noimplicitfloat
declare !dbg !4099 dso_local void @EftShock_Start(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateScreenFilter(ptr noundef %0) local_unnamed_addr #0 !dbg !4100 {
    #dbg_value(ptr %0, !4102, !DIExpression(), !4111)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4112)
    #dbg_value(i32 9, !2537, !DIExpression(), !4112)
    #dbg_value(!DIArgList(i32 1, i32 1), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4112)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4707, !dbg !4115
  %3 = load i8, ptr %2, align 1, !dbg !4115
  %4 = zext i8 %3 to i32, !dbg !4115
  %5 = and i32 %4, 2, !dbg !4116
  %6 = icmp eq i32 %5, 0, !dbg !4116
  br i1 %6, label %13, label %7, !dbg !4117

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4928, !dbg !4118
  %9 = load float, ptr %8, align 4, !dbg !4120
  %10 = fadd float %9, 0x3FC5555560000000, !dbg !4121
  store float %10, ptr %8, align 4, !dbg !4122
  %11 = fcmp ogt float %10, 1.000000e+00, !dbg !4123
  br i1 %11, label %12, label %23, !dbg !4125

12:                                               ; preds = %7
  store float 1.000000e+00, ptr %8, align 4, !dbg !4126
  br label %23, !dbg !4128

13:                                               ; preds = %1
    #dbg_value(ptr %0, !2536, !DIExpression(), !4129)
    #dbg_value(i32 10, !2537, !DIExpression(), !4129)
    #dbg_value(!DIArgList(i32 1, i32 2), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4129)
  %14 = and i32 %4, 4, !dbg !4132
  %15 = icmp eq i32 %14, 0, !dbg !4132
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4928, !dbg !4133
  br i1 %15, label %18, label %17, !dbg !4134

17:                                               ; preds = %13
  store float 1.000000e+00, ptr %16, align 4, !dbg !4135
  br label %23, !dbg !4137

18:                                               ; preds = %13
  %19 = load float, ptr %16, align 4, !dbg !4138
  %20 = fadd float %19, 0xBFD5555560000000, !dbg !4140
  store float %20, ptr %16, align 4, !dbg !4141
  %21 = fcmp olt float %20, 0.000000e+00, !dbg !4142
  br i1 %21, label %22, label %23, !dbg !4144

22:                                               ; preds = %18
  store float 0.000000e+00, ptr %16, align 4, !dbg !4145
  br label %23, !dbg !4147

23:                                               ; preds = %17, %22, %18, %7, %12
  %24 = phi float [ 1.000000e+00, %17 ], [ 0.000000e+00, %22 ], [ %20, %18 ], [ %10, %7 ], [ 1.000000e+00, %12 ], !dbg !4148
  %25 = fmul float %24, 8.000000e+00, !dbg !4149
  %26 = fptoui float %25 to i8, !dbg !4150
    #dbg_value(i8 %26, !4103, !DIExpression(), !4111)
  %27 = fmul float %24, 3.200000e+01, !dbg !4151
  %28 = fptoui float %27 to i8, !dbg !4152
    #dbg_value(i8 %28, !4104, !DIExpression(), !4111)
  %29 = fmul float %24, 1.280000e+02, !dbg !4153
  %30 = fptoui float %29 to i8, !dbg !4154
    #dbg_value(i8 %30, !4105, !DIExpression(), !4111)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4155
  %32 = load i32, ptr %31, align 4, !dbg !4155
  tail call void @StgBlur_SetPasses(i32 noundef %32, i32 noundef 3) #12, !dbg !4156
  %33 = load i32, ptr %31, align 4, !dbg !4157
  tail call void @StgBlur_SetColor3Rgba(i32 noundef %33, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef 64) #12, !dbg !4158
  %34 = load i32, ptr %31, align 4, !dbg !4159
  %35 = zext i8 %26 to i32, !dbg !4160
  tail call void @StgBlur_SetColor0Rgba(i32 noundef %34, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %35) #12, !dbg !4161
  %36 = load i32, ptr %31, align 4, !dbg !4162
  %37 = zext i8 %28 to i32, !dbg !4163
  tail call void @StgBlur_SetColor1Rgba(i32 noundef %36, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %37) #12, !dbg !4164
  %38 = load i32, ptr %31, align 4, !dbg !4165
  %39 = zext i8 %30 to i32, !dbg !4166
  tail call void @StgBlur_SetColor2Rgba(i32 noundef %38, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %39) #12, !dbg !4167
    #dbg_value(ptr %0, !2536, !DIExpression(), !4168)
    #dbg_value(i32 9, !2537, !DIExpression(), !4168)
    #dbg_value(!DIArgList(i32 1, i32 1), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4168)
  %40 = load i8, ptr %2, align 1, !dbg !4170
  %41 = and i8 %40, 2, !dbg !4171
  %42 = icmp eq i8 %41, 0, !dbg !4171
  br i1 %42, label %48, label %43, !dbg !4172

43:                                               ; preds = %23
  %44 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !4173
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 128, !dbg !4174
    #dbg_value(ptr addrspace(271) %45, !4106, !DIExpression(), !4175)
  %46 = load i32, ptr %31, align 4, !dbg !4176
    #dbg_value(i32 %46, !4110, !DIExpression(), !4175)
  %47 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !4177
  tail call void @StgBlur_SetCenter(i32 noundef %46, ptr noundef %47, i32 noundef 0) #12, !dbg !4178
  br label %48, !dbg !4179

48:                                               ; preds = %43, %23
  ret void, !dbg !4180
}

; Function Attrs: noimplicitfloat
declare !dbg !4181 dso_local void @StgBlur_SetPasses(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4182 dso_local void @StgBlur_SetColor3Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4185 dso_local void @StgBlur_SetColor0Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4186 dso_local void @StgBlur_SetColor1Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4187 dso_local void @StgBlur_SetColor2Rgba(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4188 dso_local void @StgBlur_SetCenter(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnBurstReqC(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4191 {
    #dbg_value(ptr %0, !4193, !DIExpression(), !4194)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4195)
    #dbg_value(i32 12, !2537, !DIExpression(), !4195)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4195)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4707, !dbg !4198
  %3 = load i8, ptr %2, align 1, !dbg !4198
  %4 = and i8 %3, 16, !dbg !4199
  %5 = icmp eq i8 %4, 0, !dbg !4199
  br i1 %5, label %10, label %6, !dbg !4200

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4201
  %8 = load i32, ptr %7, align 4, !dbg !4201
  tail call void @EftShotFx_Start(i32 noundef %8, i32 noundef 0) #12, !dbg !4203
  %9 = load i8, ptr %2, align 1, !dbg !4204
  br label %10, !dbg !4207

10:                                               ; preds = %6, %1
  %11 = phi i8 [ %9, %6 ], [ %3, %1 ], !dbg !4204
    #dbg_value(ptr %0, !2536, !DIExpression(), !4208)
    #dbg_value(i32 13, !2537, !DIExpression(), !4208)
    #dbg_value(!DIArgList(i32 1, i32 5), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4208)
  %12 = and i8 %11, 32, !dbg !4209
  %13 = icmp eq i8 %12, 0, !dbg !4209
  br i1 %13, label %18, label %14, !dbg !4210

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4211
  %16 = load i32, ptr %15, align 4, !dbg !4211
  tail call void @EftShotFx_Start(i32 noundef %16, i32 noundef 1) #12, !dbg !4213
  %17 = load i8, ptr %2, align 1, !dbg !4214
  br label %18, !dbg !4217

18:                                               ; preds = %14, %10
  %19 = phi i8 [ %17, %14 ], [ %11, %10 ], !dbg !4214
    #dbg_value(ptr %0, !2536, !DIExpression(), !4218)
    #dbg_value(i32 14, !2537, !DIExpression(), !4218)
    #dbg_value(!DIArgList(i32 1, i32 6), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4218)
  %20 = and i8 %19, 64, !dbg !4219
  %21 = icmp eq i8 %20, 0, !dbg !4219
  br i1 %21, label %26, label %22, !dbg !4220

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4221
  %24 = load i32, ptr %23, align 4, !dbg !4221
  tail call void @EftShotFx_Start(i32 noundef %24, i32 noundef 2) #12, !dbg !4223
  %25 = load i8, ptr %2, align 1, !dbg !4224
  br label %26, !dbg !4227

26:                                               ; preds = %22, %18
  %27 = phi i8 [ %25, %22 ], [ %19, %18 ], !dbg !4224
    #dbg_value(ptr %0, !2536, !DIExpression(), !4228)
    #dbg_value(i32 15, !2537, !DIExpression(), !4228)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4228)
  %28 = icmp sgt i8 %27, -1, !dbg !4229
  br i1 %28, label %32, label %29, !dbg !4230

29:                                               ; preds = %26
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4231
  %31 = load i32, ptr %30, align 4, !dbg !4231
  tail call void @EftShotFx_Start(i32 noundef %31, i32 noundef 3) #12, !dbg !4233
  br label %32, !dbg !4234

32:                                               ; preds = %29, %26
  ret void, !dbg !4235
}

; Function Attrs: noimplicitfloat
declare !dbg !4236 dso_local void @EftShotFx_Start(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnFastMoveFx(ptr noundef %0) local_unnamed_addr #0 !dbg !4237 {
    #dbg_value(ptr %0, !4239, !DIExpression(), !4241)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4242)
    #dbg_value(i32 11, !2537, !DIExpression(), !4242)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4242)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4707, !dbg !4245
  %3 = load i8, ptr %2, align 1, !dbg !4245
  %4 = and i8 %3, 8, !dbg !4246
  %5 = icmp eq i8 %4, 0, !dbg !4246
  br i1 %5, label %21, label %6, !dbg !4247

6:                                                ; preds = %1
  %7 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !4248
    #dbg_value(ptr addrspace(271) %7, !4240, !DIExpression(), !4241)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !4250
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !4250
  %10 = fcmp ogt float %9, 0x3F847AE140000000, !dbg !4252
  br i1 %10, label %11, label %21, !dbg !4253

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 64, !dbg !4254
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4257
  %14 = tail call float @Vec3_Length(ptr noundef %13) #12, !dbg !4258
  %15 = load float, ptr addrspace(271) %8, align 4, !dbg !4259
  %16 = fdiv float %14, %15, !dbg !4260
  %17 = fcmp ogt float %16, 5.000000e-01, !dbg !4261
  br i1 %17, label %18, label %21, !dbg !4262

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4263
  %20 = load i32, ptr %19, align 4, !dbg !4263
  tail call void @EftSpdLine_SpawnBodyTrails(i32 noundef %20) #12, !dbg !4265
  br label %21, !dbg !4266

21:                                               ; preds = %6, %18, %11, %1
  ret void, !dbg !4267
}

; Function Attrs: noimplicitfloat
declare !dbg !4268 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4271 dso_local void @EftSpdLine_SpawnBodyTrails(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnSpeedLines(ptr noundef %0) local_unnamed_addr #0 !dbg !4272 {
    #dbg_assign(i1 poison, !4277, !DIExpression(DW_OP_LLVM_fragment, 672, 96), !4281, ptr poison, !DIExpression(), !4282)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4283
    #dbg_assign(i1 poison, !4280, !DIExpression(), !4283, ptr %2, !DIExpression(), !4282)
  %3 = alloca %struct.FxLineArg, align 16
    #dbg_value(ptr %0, !4274, !DIExpression(), !4284)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4285)
    #dbg_value(i32 21, !2537, !DIExpression(), !4285)
    #dbg_value(!DIArgList(i32 1, i32 5), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4285)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4708, !dbg !4287
  %5 = load i8, ptr %4, align 1, !dbg !4287
  %6 = and i8 %5, 32, !dbg !4288
  %7 = icmp eq i8 %6, 0, !dbg !4288
  br i1 %7, label %57, label %8, !dbg !4289

8:                                                ; preds = %1
    #dbg_value(float 0.000000e+00, !4277, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4282)
    #dbg_value(float 0.000000e+00, !4277, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4282)
    #dbg_value(float 0.000000e+00, !4277, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4282)
    #dbg_value(float 1.000000e+00, !4277, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4282)
    #dbg_value(i32 128, !4277, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4282)
    #dbg_value(i32 128, !4277, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4282)
    #dbg_value(i32 128, !4277, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4282)
    #dbg_value(i32 64, !4277, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4282)
    #dbg_value(float 1.000000e+00, !4277, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4282)
    #dbg_value(float 8.000000e+02, !4277, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4282)
    #dbg_value(float 1.500000e+00, !4277, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !4282)
    #dbg_value(float 0.000000e+00, !4277, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4282)
    #dbg_value(float 5.000000e+01, !4277, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !4282)
    #dbg_value(i32 2, !4277, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !4282)
    #dbg_value(i32 48, !4277, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !4282)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4290
  %10 = load i32, ptr %9, align 4, !dbg !4291
    #dbg_value(i32 %10, !4277, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !4282)
    #dbg_value(i32 1, !4277, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !4282)
    #dbg_value(i32 1, !4277, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !4282)
    #dbg_value(i32 0, !4277, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !4282)
    #dbg_value(i32 0, !4277, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !4282)
    #dbg_value(i32 1, !4277, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !4282)
    #dbg_assign(i8 0, !4277, !DIExpression(DW_OP_LLVM_fragment, 672, 96), !4292, ptr poison, !DIExpression(), !4282)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4293
  call void @BtlOpp_GetDelta(ptr noundef nonnull %0, ptr noundef nonnull %2) #12, !dbg !4294
    #dbg_value(float 0x3F50624DC0000000, !4276, !DIExpression(), !4284)
    #dbg_value(float 0.000000e+00, !4275, !DIExpression(), !4284)
  %11 = load float, ptr %2, align 4, !dbg !4295
  %12 = call float @llvm.fabs.f32(float %11), !dbg !4297
  %13 = fcmp ogt float %12, 0x3F50624DC0000000, !dbg !4298
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %15 = load float, ptr %14, align 4, !dbg !4299
  %16 = call float @llvm.fabs.f32(float %15)
  %17 = fcmp ogt float %16, 0x3F50624DC0000000
  %18 = select i1 %13, i1 true, i1 %17, !dbg !4300
  br i1 %18, label %19, label %26, !dbg !4300

19:                                               ; preds = %8
  %20 = call float @Port_atan2f(float noundef %11, float noundef %15) #12, !dbg !4301
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !4303
  %22 = load float, ptr %21, align 4, !dbg !4303
  %23 = fsub float %20, %22, !dbg !4304
  %24 = call float @BtlUtil_WrapAngle(float noundef %23) #12, !dbg !4305
    #dbg_value(float %24, !4275, !DIExpression(), !4284)
  %25 = call float @llvm.fabs.f32(float %24), !dbg !4306
  br label %26, !dbg !4307

26:                                               ; preds = %8, %19
  %27 = phi float [ %25, %19 ], [ 0.000000e+00, %8 ], !dbg !4282
    #dbg_value(float %27, !4275, !DIExpression(), !4284)
  %28 = fdiv float %27, 0x400921FB40000000, !dbg !4308
  %29 = fmul float %28, 5.000000e-01, !dbg !4309
  %30 = fadd float %29, 0x3FD3333320000000, !dbg !4310
    #dbg_value(float %30, !4277, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !4282)
  %31 = call float @Vec3_Length(ptr noundef nonnull %2) #12, !dbg !4311
  %32 = fmul float %31, 0x3FB9999980000000, !dbg !4312
  %33 = fsub float -2.000000e+01, %32, !dbg !4313
    #dbg_value(float %33, !4277, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4282)
  %34 = fcmp olt float %33, -5.000000e+01, !dbg !4314
  %35 = select i1 %34, float -5.000000e+01, float %33, !dbg !4316
    #dbg_value(float %35, !4277, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4282)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4317
  store float 0.000000e+00, ptr %3, align 16, !dbg !4317
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4317
  store float 0.000000e+00, ptr %36, align 4, !dbg !4317
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !4317
  store float 0.000000e+00, ptr %37, align 8, !dbg !4317
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !4317
  store float 1.000000e+00, ptr %38, align 4, !dbg !4317
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !4317
  store i32 128, ptr %39, align 16, !dbg !4317
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !4317
  store i32 128, ptr %40, align 4, !dbg !4317
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !4317
  store i32 128, ptr %41, align 8, !dbg !4317
  %42 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !4317
  store i32 64, ptr %42, align 4, !dbg !4317
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !4317
  store float %30, ptr %43, align 16, !dbg !4317
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !4317
  store float 8.000000e+02, ptr %44, align 4, !dbg !4317
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !4317
  store float 1.500000e+00, ptr %45, align 8, !dbg !4317
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !4317
  store float %35, ptr %46, align 4, !dbg !4317
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !4317
  store float 5.000000e+01, ptr %47, align 16, !dbg !4317
  %48 = getelementptr inbounds nuw i8, ptr %3, i64 52, !dbg !4317
  store i32 2, ptr %48, align 4, !dbg !4317
  %49 = getelementptr inbounds nuw i8, ptr %3, i64 56, !dbg !4317
  store i32 48, ptr %49, align 8, !dbg !4317
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 60, !dbg !4317
  store i32 %10, ptr %50, align 4, !dbg !4317
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !4317
  store i32 1, ptr %51, align 16, !dbg !4317
  %52 = getelementptr inbounds nuw i8, ptr %3, i64 68, !dbg !4317
  store i32 1, ptr %52, align 4, !dbg !4317
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 72, !dbg !4317
  store i32 0, ptr %53, align 8, !dbg !4317
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 76, !dbg !4317
  store i32 0, ptr %54, align 4, !dbg !4317
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 80, !dbg !4317
  store i32 1, ptr %55, align 16, !dbg !4317
  %56 = getelementptr inbounds nuw i8, ptr %3, i64 84, !dbg !4317
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(12) %56, i8 0, i64 12, i1 false), !dbg !4317
  call void @EftRay_CreateByValue(ptr dead_on_return noundef nonnull %3) #12, !dbg !4317
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4317
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4318
  br label %57, !dbg !4319

57:                                               ; preds = %26, %1
  ret void, !dbg !4320
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #9

; Function Attrs: noimplicitfloat
declare !dbg !4321 dso_local void @BtlOpp_GetDelta(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #10

; Function Attrs: noimplicitfloat
declare !dbg !4324 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4327 dso_local void @EftRay_CreateByValue(ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnReq18(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4330 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4334
    #dbg_assign(i1 poison, !4333, !DIExpression(), !4334, ptr %2, !DIExpression(), !4335)
  %3 = alloca %struct.Vec4, align 4
    #dbg_value(ptr %0, !4332, !DIExpression(), !4335)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4336
    #dbg_value(ptr %0, !2536, !DIExpression(), !4337)
    #dbg_value(i32 24, !2537, !DIExpression(), !4337)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4337)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4709, !dbg !4340
  %5 = load i8, ptr %4, align 1, !dbg !4340
  %6 = and i8 %5, 1, !dbg !4341
  %7 = icmp eq i8 %6, 0, !dbg !4342
  br i1 %7, label %13, label %8, !dbg !4343

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4344
  %10 = load i32, ptr %9, align 4, !dbg !4344
  call void @BtlCharApi_GetNodePos(i32 noundef %10, i32 noundef 17, ptr noundef nonnull %2) #12, !dbg !4346
  %11 = load i32, ptr %9, align 4, !dbg !4347
  %12 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !4348
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4349
  %p32fix.13 = addrspacecast ptr addrspace(271) %12 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef align 4 dereferenceable(16) %p32fix.13, i64 16, i1 false), !dbg !4349
  call void @EftRay_StartHit(i32 noundef %11, ptr dead_on_return noundef nonnull %3, i32 noundef 0, i32 noundef 0, i32 noundef 1, float noundef 5.000000e-01) #12, !dbg !4349
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4349
  br label %13, !dbg !4350

13:                                               ; preds = %8, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4351
  ret void, !dbg !4352
}

; Function Attrs: noimplicitfloat
declare !dbg !4353 dso_local void @EftRay_StartHit(i32 noundef, ptr dead_on_return noundef, i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateGroundFx(ptr noundef %0) local_unnamed_addr #0 !dbg !435 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !4356
    #dbg_assign(i1 poison, !440, !DIExpression(), !4356, ptr %2, !DIExpression(), !4357)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4358
    #dbg_assign(i1 poison, !441, !DIExpression(), !4358, ptr %3, !DIExpression(), !4357)
  %4 = alloca float, align 4, !DIAssignID !4359
    #dbg_assign(i1 poison, !442, !DIExpression(), !4359, ptr %4, !DIExpression(), !4357)
    #dbg_value(ptr %0, !439, !DIExpression(), !4357)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4360
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4361
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !4362
  %5 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #12, !dbg !4363
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 208, !dbg !4365
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !4365
  %8 = and i32 %7, 805306469, !dbg !4366
  %9 = icmp eq i32 %8, 0, !dbg !4367
  br i1 %9, label %17, label %10, !dbg !4368

10:                                               ; preds = %1
    #dbg_value(ptr %0, !2519, !DIExpression(), !4369)
    #dbg_value(i32 47, !2520, !DIExpression(), !4369)
    #dbg_value(i32 128, !2521, !DIExpression(), !4369)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4711, !dbg !4372
  %12 = load i8, ptr %11, align 1, !dbg !4373
  %13 = and i8 %12, 127, !dbg !4374
  store i8 %13, ptr %11, align 1, !dbg !4375
    #dbg_value(ptr %0, !2519, !DIExpression(), !4376)
    #dbg_value(i32 48, !2520, !DIExpression(), !4376)
    #dbg_value(i32 1, !2521, !DIExpression(), !4376)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4712, !dbg !4378
  %15 = load i8, ptr %14, align 1, !dbg !4379
    #dbg_value(ptr %0, !2519, !DIExpression(), !4380)
    #dbg_value(i32 49, !2520, !DIExpression(), !4380)
    #dbg_value(i32 2, !2521, !DIExpression(), !4380)
    #dbg_value(ptr %0, !2519, !DIExpression(), !4382)
    #dbg_value(i32 50, !2520, !DIExpression(), !4382)
    #dbg_value(i32 4, !2521, !DIExpression(), !4382)
    #dbg_value(ptr %0, !2519, !DIExpression(), !4384)
    #dbg_value(i32 51, !2520, !DIExpression(), !4384)
    #dbg_value(i32 8, !2521, !DIExpression(), !4384)
    #dbg_value(ptr %0, !2519, !DIExpression(), !4386)
    #dbg_value(i32 52, !2520, !DIExpression(), !4386)
    #dbg_value(i32 16, !2521, !DIExpression(), !4386)
    #dbg_value(ptr %0, !2519, !DIExpression(), !4388)
    #dbg_value(i32 53, !2520, !DIExpression(), !4388)
    #dbg_value(i32 32, !2521, !DIExpression(), !4388)
    #dbg_value(ptr %0, !2519, !DIExpression(), !4390)
    #dbg_value(i32 54, !2520, !DIExpression(), !4390)
    #dbg_value(i32 64, !2521, !DIExpression(), !4390)
  %16 = and i8 %15, -128, !dbg !4392
  store i8 %16, ptr %14, align 1, !dbg !4393
  br label %17, !dbg !4394

17:                                               ; preds = %10, %1
  %18 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #12, !dbg !4395
    #dbg_value(ptr addrspace(271) %18, !444, !DIExpression(), !4396)
  %19 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %4) #12, !dbg !4397
  %20 = icmp eq i32 %19, 0, !dbg !4398
  br i1 %20, label %26, label %21, !dbg !4399

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 180, !dbg !4400
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !4400
  %24 = load float, ptr %4, align 4, !dbg !4401
  %25 = fcmp oge float %23, %24, !dbg !4402
  br label %26

26:                                               ; preds = %21, %17
  %27 = phi i1 [ false, %17 ], [ %25, %21 ], !dbg !4396
    #dbg_value(i1 %27, !446, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4396)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4403
  %29 = load i32, ptr %28, align 4, !dbg !4403
  %30 = call i32 @BtlCharApi_GetCostume(i32 noundef %29) #12, !dbg !4404
    #dbg_value(i32 %30, !448, !DIExpression(), !4405)
  %31 = load i32, ptr %28, align 4, !dbg !4406
  %32 = call i32 @BtlCharApi_GetChara(i32 noundef %31) #12, !dbg !4407
    #dbg_value(i32 %32, !450, !DIExpression(), !4405)
  %33 = call i64 @Port_CharaPowerValue(i32 noundef %32, i32 noundef %30) #12, !dbg !4408
    #dbg_value(i64 %33, !447, !DIExpression(), !4396)
  %34 = load i32, ptr %28, align 4, !dbg !4409
  %35 = call i32 @BtlCharApi_IsHidden(i32 noundef %34) #12, !dbg !4410
  %36 = icmp eq i32 %35, 0, !dbg !4411
  br i1 %36, label %37, label %49, !dbg !4412

37:                                               ; preds = %26
  %38 = load i32, ptr %0, align 4, !dbg !4413
  %39 = call i32 @Port_StoryHeld(i32 noundef %38) #12, !dbg !4414
  %40 = icmp eq i32 %39, 0, !dbg !4415
  br i1 %40, label %41, label %49, !dbg !4416

41:                                               ; preds = %37
  %42 = load i32, ptr %0, align 4, !dbg !4417
  %43 = call i32 @Port_SequencePartner(i32 noundef %42) #12, !dbg !4418
  %44 = icmp slt i32 %43, 0, !dbg !4419
  br i1 %44, label %45, label %49, !dbg !4420

45:                                               ; preds = %41
  %46 = call float @BtlMember_GetHealthRatio(ptr noundef nonnull %0) #12, !dbg !4421
  %47 = fcmp ogt float %46, 0.000000e+00, !dbg !4422
  %48 = zext i1 %47 to i32, !dbg !4423
  br label %49

49:                                               ; preds = %45, %41, %37, %26
  %50 = phi i32 [ 0, %41 ], [ 0, %37 ], [ 0, %26 ], [ %48, %45 ], !dbg !4424
    #dbg_value(i32 %50, !451, !DIExpression(), !4424)
    #dbg_value(i32 %50, !453, !DIExpression(), !4425)
  %51 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 6) #12, !dbg !4426
    #dbg_value(i32 %51, !455, !DIExpression(), !4425)
  %52 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #12, !dbg !4427
  %53 = icmp eq i32 %52, 55, !dbg !4428
  br i1 %53, label %54, label %59, !dbg !4429

54:                                               ; preds = %49
    #dbg_value(ptr %0, !2536, !DIExpression(), !4430)
    #dbg_value(i32 7, !2537, !DIExpression(), !4430)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4430)
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !4432
  %56 = load i8, ptr %55, align 1, !dbg !4433
  %57 = lshr i8 %56, 7, !dbg !4434
  %58 = zext nneg i8 %57 to i32, !dbg !4434
  br label %59

59:                                               ; preds = %54, %49
  %60 = phi i32 [ 0, %49 ], [ %58, %54 ], !dbg !4425
    #dbg_value(i32 %60, !456, !DIExpression(), !4425)
    #dbg_value(i64 %33, !457, !DIExpression(), !4425)
  %61 = load i32, ptr %0, align 4, !dbg !4435
    #dbg_value(i32 %61, !458, !DIExpression(), !4425)
  call void @Port_GroundChargeAtmosphereTouch(i32 noundef %61, i64 noundef %33, i32 noundef %60, i32 noundef %51, i32 noundef %50) #12, !dbg !4436
  %62 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #12, !dbg !4437
  %63 = icmp eq i32 %62, 55, !dbg !4438
  br i1 %63, label %64, label %84, !dbg !4439

64:                                               ; preds = %59
    #dbg_value(ptr %0, !2536, !DIExpression(), !4440)
    #dbg_value(i32 7, !2537, !DIExpression(), !4440)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4440)
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !4442
  %66 = load i8, ptr %65, align 1, !dbg !4443
  %67 = icmp sgt i8 %66, -1, !dbg !4444
  br i1 %67, label %84, label %68, !dbg !4445

68:                                               ; preds = %64
  %69 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 15) #12, !dbg !4446
  %70 = icmp eq i32 %69, 0, !dbg !4447
  %71 = select i1 %70, i1 true, i1 %27, !dbg !4448
  br i1 %71, label %84, label %72, !dbg !4448

72:                                               ; preds = %68
  %73 = load i32, ptr %28, align 4, !dbg !4449
  %74 = call i32 @BtlCharApi_IsHidden(i32 noundef %73) #12, !dbg !4450
  %75 = icmp eq i32 %74, 0, !dbg !4451
  br i1 %75, label %76, label %84, !dbg !4452

76:                                               ; preds = %72
  %77 = load i32, ptr %0, align 4, !dbg !4453
  %78 = call i32 @Port_StoryHeld(i32 noundef %77) #12, !dbg !4454
  %79 = icmp eq i32 %78, 0, !dbg !4455
  br i1 %79, label %80, label %84, !dbg !4456

80:                                               ; preds = %76
  %81 = load i32, ptr %0, align 4, !dbg !4457
  %82 = call i32 @Port_SequencePartner(i32 noundef %81) #12, !dbg !4458
  %83 = lshr i32 %82, 31, !dbg !4459
  br label %84

84:                                               ; preds = %80, %76, %72, %68, %64, %59
  %85 = phi i32 [ 0, %76 ], [ 0, %72 ], [ %83, %80 ], [ 0, %68 ], [ 0, %64 ], [ 0, %59 ], !dbg !4396
    #dbg_value(i32 %85, !459, !DIExpression(), !4396)
  %86 = call i32 @Port_Setting(ptr noundef nonnull @.str.10, i32 noundef 0) #12, !dbg !4460
  %87 = icmp sgt i32 %86, 0, !dbg !4461
  br i1 %87, label %88, label %130, !dbg !4462

88:                                               ; preds = %84
  %89 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #12, !dbg !4463
  %90 = icmp eq i32 %89, 55, !dbg !4464
  br i1 %90, label %91, label %130, !dbg !4465

91:                                               ; preds = %88
    #dbg_value(ptr %0, !2536, !DIExpression(), !4466)
    #dbg_value(i32 7, !2537, !DIExpression(), !4466)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4466)
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !4468
  %93 = load i8, ptr %92, align 1, !dbg !4469
  %94 = icmp sgt i8 %93, -1, !dbg !4470
  br i1 %94, label %130, label %95, !dbg !4471

95:                                               ; preds = %91
  %96 = load i32, ptr %0, align 4, !dbg !4472
  %97 = icmp ult i32 %96, 16, !dbg !4473
  br i1 %97, label %98, label %130, !dbg !4473

98:                                               ; preds = %95
  %99 = zext nneg i32 %96 to i64, !dbg !4474
  %100 = getelementptr inbounds nuw i32, ptr @BtlFx_UpdateGroundFx.seen, i64 %99, !dbg !4474
  %101 = load i32, ptr %100, align 4, !dbg !4475
  %102 = add nsw i32 %101, 1, !dbg !4476
  store i32 %102, ptr %100, align 4, !dbg !4477
  %103 = icmp slt i32 %101, 12, !dbg !4478
  br i1 %103, label %104, label %130, !dbg !4479

104:                                              ; preds = %98
  %105 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 15) #12, !dbg !4480
  %106 = icmp ne i32 %105, 0, !dbg !4480
  %107 = zext i1 %106 to i32, !dbg !4480
  %108 = select i1 %27, i32 2, i32 0, !dbg !4481
  %109 = or disjoint i32 %108, %107, !dbg !4482
  %110 = load i32, ptr %28, align 4, !dbg !4483
  %111 = call i32 @BtlCharApi_IsHidden(i32 noundef %110) #12, !dbg !4484
  %112 = icmp eq i32 %111, 0, !dbg !4484
  %113 = select i1 %112, i32 0, i32 4, !dbg !4484
  %114 = or disjoint i32 %109, %113, !dbg !4485
  %115 = load i32, ptr %0, align 4, !dbg !4486
  %116 = call i32 @Port_StoryHeld(i32 noundef %115) #12, !dbg !4487
  %117 = icmp eq i32 %116, 0, !dbg !4487
  %118 = select i1 %117, i32 0, i32 8, !dbg !4487
  %119 = or disjoint i32 %114, %118, !dbg !4488
  %120 = load i32, ptr %0, align 4, !dbg !4489
  %121 = call i32 @Port_SequencePartner(i32 noundef %120) #12, !dbg !4490
  %122 = icmp slt i32 %121, 0, !dbg !4490
  %123 = select i1 %122, i32 0, i32 16, !dbg !4490
  %124 = or disjoint i32 %119, %123, !dbg !4491
    #dbg_value(i32 %124, !460, !DIExpression(), !4492)
  %125 = load i32, ptr %0, align 4, !dbg !4493
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 196, !dbg !4494
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !4494
  %128 = fmul float %127, 1.000000e+02, !dbg !4495
  %129 = fptosi float %128 to i32, !dbg !4496
  call void @Port_GroundTrace(ptr noundef nonnull @.str.11, i32 noundef %125, i32 noundef %85, i32 noundef %124, i32 noundef %129) #12, !dbg !4497
  br label %130, !dbg !4498

130:                                              ; preds = %104, %98, %95, %91, %88, %84
    #dbg_value(i64 %33, !464, !DIExpression(), !4499)
  %131 = call i32 @Battle_GetStage() #12, !dbg !4500
    #dbg_value(i32 %131, !466, !DIExpression(), !4499)
  %132 = load i32, ptr %28, align 4, !dbg !4501
  %133 = call float @BtlCharApi_GetHeight(i32 noundef %132) #12, !dbg !4502
    #dbg_value(float %133, !467, !DIExpression(), !4499)
    #dbg_value(i32 %85, !468, !DIExpression(), !4499)
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 192, !dbg !4503
    #dbg_value(ptr addrspace(271) %134, !469, !DIExpression(), !4499)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 176, !dbg !4504
    #dbg_value(ptr addrspace(271) %135, !470, !DIExpression(), !4499)
  %136 = load i32, ptr %0, align 4, !dbg !4505
    #dbg_value(i32 %136, !471, !DIExpression(), !4499)
  %137 = addrspacecast ptr addrspace(271) %135 to ptr, !dbg !4506
  %138 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !4507
  call void @Port_GroundChargeTouch(i32 noundef %136, ptr noundef %137, ptr noundef %138, i32 noundef %85, float noundef %133, i32 noundef %131, i64 noundef %33) #12, !dbg !4508
    #dbg_value(ptr %0, !2560, !DIExpression(), !4509)
    #dbg_value(i32 48, !2561, !DIExpression(), !4509)
    #dbg_value(i32 0, !2562, !DIExpression(), !4509)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4512)
    #dbg_value(i32 48, !2537, !DIExpression(), !4512)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4512)
  %139 = getelementptr inbounds nuw i8, ptr %0, i64 4712, !dbg !4514
  %140 = load i8, ptr %139, align 4, !dbg !4514
  %141 = and i8 %140, 1, !dbg !4515
  %142 = icmp eq i8 %141, 0, !dbg !4515
  br i1 %142, label %151, label %143, !dbg !4516

143:                                              ; preds = %130
    #dbg_value(ptr %0, !2548, !DIExpression(), !4517)
    #dbg_value(i32 48, !2549, !DIExpression(), !4517)
    #dbg_value(!DIArgList(i32 1, i32 0), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4517)
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 4721, !dbg !4519
  %145 = load i8, ptr %144, align 1, !dbg !4519
  %146 = and i8 %145, 1, !dbg !4520
    #dbg_value(i8 %146, !2562, !DIExpression(DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4509)
  %147 = icmp eq i8 %146, 0, !dbg !4521
  br i1 %147, label %148, label %151, !dbg !4522

148:                                              ; preds = %143
  %149 = load i32, ptr %28, align 4, !dbg !4523
  call void @EftGndDust_SetSlide(i32 noundef %149, i32 noundef 0, float noundef 1.000000e+00) #12, !dbg !4525
  %150 = load i8, ptr %139, align 4, !dbg !4526
  br label %151, !dbg !4530

151:                                              ; preds = %130, %148, %143
  %152 = phi i8 [ %140, %130 ], [ %150, %148 ], [ %140, %143 ], !dbg !4526
    #dbg_value(ptr %0, !2584, !DIExpression(), !4531)
    #dbg_value(i32 48, !2585, !DIExpression(), !4531)
    #dbg_value(i32 0, !2586, !DIExpression(), !4531)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4532)
    #dbg_value(i32 48, !2537, !DIExpression(), !4532)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4532)
  %153 = and i8 %152, 1, !dbg !4533
  %154 = icmp eq i8 %153, 0, !dbg !4533
  br i1 %154, label %155, label %163, !dbg !4534

155:                                              ; preds = %151
    #dbg_value(ptr %0, !2548, !DIExpression(), !4535)
    #dbg_value(i32 48, !2549, !DIExpression(), !4535)
    #dbg_value(!DIArgList(i32 1, i32 0), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4535)
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 4721, !dbg !4537
  %157 = load i8, ptr %156, align 1, !dbg !4537
  %158 = and i8 %157, 1, !dbg !4538
    #dbg_value(i8 %158, !2586, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4531)
  %159 = icmp eq i8 %158, 0, !dbg !4539
  br i1 %159, label %163, label %160, !dbg !4540

160:                                              ; preds = %155
  %161 = load i32, ptr %28, align 4, !dbg !4541
  call void @EftGndDust_SetSlide(i32 noundef %161, i32 noundef 1, float noundef 1.000000e+00) #12, !dbg !4543
  %162 = load i8, ptr %139, align 4, !dbg !4544
  br label %163, !dbg !4548

163:                                              ; preds = %151, %160, %155
  %164 = phi i8 [ %152, %151 ], [ %162, %160 ], [ %152, %155 ], !dbg !4544
    #dbg_value(ptr %0, !2560, !DIExpression(), !4549)
    #dbg_value(i32 51, !2561, !DIExpression(), !4549)
    #dbg_value(i32 0, !2562, !DIExpression(), !4549)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4550)
    #dbg_value(i32 51, !2537, !DIExpression(), !4550)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4550)
  %165 = and i8 %164, 8, !dbg !4551
  %166 = icmp eq i8 %165, 0, !dbg !4551
  br i1 %166, label %175, label %167, !dbg !4552

167:                                              ; preds = %163
    #dbg_value(ptr %0, !2548, !DIExpression(), !4553)
    #dbg_value(i32 51, !2549, !DIExpression(), !4553)
    #dbg_value(!DIArgList(i32 1, i32 3), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4553)
  %168 = getelementptr inbounds nuw i8, ptr %0, i64 4721, !dbg !4555
  %169 = load i8, ptr %168, align 1, !dbg !4555
    #dbg_value(i8 %169, !2562, !DIExpression(DW_OP_constu, 3, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4549)
  %170 = and i8 %169, 8, !dbg !4556
  %171 = icmp eq i8 %170, 0, !dbg !4556
  br i1 %171, label %172, label %175, !dbg !4557

172:                                              ; preds = %167
  %173 = load i32, ptr %28, align 4, !dbg !4558
  call void @EftGndDust_SetDash(i32 noundef %173, i32 noundef 0, float noundef 1.000000e+00) #12, !dbg !4560
  %174 = load i8, ptr %139, align 4, !dbg !4561
  br label %175, !dbg !4565

175:                                              ; preds = %163, %172, %167
  %176 = phi i8 [ %164, %163 ], [ %174, %172 ], [ %164, %167 ], !dbg !4561
    #dbg_value(ptr %0, !2584, !DIExpression(), !4566)
    #dbg_value(i32 51, !2585, !DIExpression(), !4566)
    #dbg_value(i32 0, !2586, !DIExpression(), !4566)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4567)
    #dbg_value(i32 51, !2537, !DIExpression(), !4567)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4567)
  %177 = and i8 %176, 8, !dbg !4568
  %178 = icmp eq i8 %177, 0, !dbg !4568
  br i1 %178, label %179, label %187, !dbg !4569

179:                                              ; preds = %175
    #dbg_value(ptr %0, !2548, !DIExpression(), !4570)
    #dbg_value(i32 51, !2549, !DIExpression(), !4570)
    #dbg_value(!DIArgList(i32 1, i32 3), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4570)
  %180 = getelementptr inbounds nuw i8, ptr %0, i64 4721, !dbg !4572
  %181 = load i8, ptr %180, align 1, !dbg !4572
    #dbg_value(i8 %181, !2586, !DIExpression(DW_OP_constu, 3, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4566)
  %182 = and i8 %181, 8, !dbg !4573
  %183 = icmp eq i8 %182, 0, !dbg !4573
  br i1 %183, label %187, label %184, !dbg !4574

184:                                              ; preds = %179
  %185 = load i32, ptr %28, align 4, !dbg !4575
  call void @EftGndDust_SetDash(i32 noundef %185, i32 noundef 1, float noundef 1.000000e+00) #12, !dbg !4577
  %186 = load i8, ptr %139, align 4, !dbg !4578
  br label %187, !dbg !4581

187:                                              ; preds = %175, %184, %179
  %188 = phi i8 [ %176, %175 ], [ %186, %184 ], [ %176, %179 ], !dbg !4578
    #dbg_value(ptr %0, !2536, !DIExpression(), !4582)
    #dbg_value(i32 52, !2537, !DIExpression(), !4582)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4582)
  %189 = and i8 %188, 16, !dbg !4583
  %190 = icmp eq i8 %189, 0, !dbg !4583
  br i1 %190, label %194, label %191, !dbg !4584

191:                                              ; preds = %187
  %192 = load i32, ptr %28, align 4, !dbg !4585
  call void @EftGndDust_SpawnBurst(i32 noundef %192, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !4587
  %193 = load i8, ptr %139, align 4, !dbg !4588
  br label %194, !dbg !4590

194:                                              ; preds = %191, %187
  %195 = phi i8 [ %193, %191 ], [ %188, %187 ], !dbg !4588
    #dbg_value(ptr %0, !2536, !DIExpression(), !4591)
    #dbg_value(i32 53, !2537, !DIExpression(), !4591)
    #dbg_value(!DIArgList(i32 1, i32 5), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4591)
  %196 = and i8 %195, 32, !dbg !4592
  %197 = icmp eq i8 %196, 0, !dbg !4592
  br i1 %197, label %217, label %198, !dbg !4593

198:                                              ; preds = %194
  store float 0.000000e+00, ptr %4, align 4, !dbg !4594, !DIAssignID !4595
    #dbg_assign(float 0.000000e+00, !442, !DIExpression(), !4595, ptr %4, !DIExpression(), !4357)
    #dbg_value(i32 0, !443, !DIExpression(), !4357)
  %199 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %4) #12, !dbg !4596
  %200 = icmp eq i32 %199, 0, !dbg !4598
  br i1 %200, label %209, label %201, !dbg !4599

201:                                              ; preds = %198
  %202 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !4600
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 180, !dbg !4603
  %204 = load float, ptr addrspace(271) %203, align 4, !dbg !4603
  %205 = load float, ptr %4, align 4, !dbg !4604
  %206 = fcmp ogt float %204, %205, !dbg !4605
  br i1 %206, label %207, label %209, !dbg !4606

207:                                              ; preds = %201
    #dbg_value(i32 poison, !443, !DIExpression(), !4357)
  %208 = load i32, ptr %28, align 4, !dbg !4607
  call void @EftGndDust_SpawnBurst(i32 noundef %208, float noundef 1.000000e+00, float noundef 1.000000e+00) #12, !dbg !4609
  br label %217, !dbg !4610

209:                                              ; preds = %198, %201
    #dbg_value(i32 poison, !443, !DIExpression(), !4357)
    #dbg_value(float 1.000000e+00, !472, !DIExpression(), !4611)
  %210 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !4612
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 192, !dbg !4613
    #dbg_value(ptr addrspace(271) %211, !478, !DIExpression(), !4611)
  %212 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !4614
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 176, !dbg !4615
    #dbg_value(ptr addrspace(271) %213, !479, !DIExpression(), !4611)
  %214 = load i32, ptr %28, align 4, !dbg !4616
    #dbg_value(i32 %214, !480, !DIExpression(), !4611)
  %215 = addrspacecast ptr addrspace(271) %213 to ptr, !dbg !4617
  %216 = addrspacecast ptr addrspace(271) %211 to ptr, !dbg !4618
  call void @EftGndDust_SpawnLanding(i32 noundef %214, ptr noundef %215, ptr noundef %216, float noundef 1.000000e+00) #12, !dbg !4619
  br label %217

217:                                              ; preds = %207, %209, %194
    #dbg_value(ptr %0, !2536, !DIExpression(), !4620)
    #dbg_value(i32 49, !2537, !DIExpression(), !4620)
    #dbg_value(!DIArgList(i32 1, i32 1), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4620)
  %218 = load i8, ptr %139, align 1, !dbg !4623
  %219 = and i8 %218, 2, !dbg !4624
  %220 = icmp eq i8 %219, 0, !dbg !4624
  br i1 %220, label %224, label %221, !dbg !4625

221:                                              ; preds = %217
  %222 = load i32, ptr %28, align 4, !dbg !4626
  call void @EftGndDust_Stub(i32 noundef %222, float noundef 1.000000e+00) #12, !dbg !4628
  %223 = load i8, ptr %139, align 4, !dbg !4629
  br label %224, !dbg !4632

224:                                              ; preds = %221, %217
  %225 = phi i8 [ %223, %221 ], [ %218, %217 ], !dbg !4629
    #dbg_value(ptr %0, !2536, !DIExpression(), !4633)
    #dbg_value(i32 50, !2537, !DIExpression(), !4633)
    #dbg_value(!DIArgList(i32 1, i32 2), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4633)
  %226 = and i8 %225, 4, !dbg !4634
  %227 = icmp eq i8 %226, 0, !dbg !4634
  br i1 %227, label %241, label %228, !dbg !4635

228:                                              ; preds = %224
  %229 = load i32, ptr %28, align 4, !dbg !4636
  call void @BtlCharApi_GetNodePos(i32 noundef %229, i32 noundef 15, ptr noundef nonnull %2) #12, !dbg !4638
  %230 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !4639
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 180, !dbg !4640
  %232 = load float, ptr addrspace(271) %231, align 4, !dbg !4641
  %233 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4642
  store float %232, ptr %233, align 4, !dbg !4643, !DIAssignID !4644
    #dbg_assign(float %232, !440, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4644, ptr %233, !DIExpression(), !4357)
  %234 = load i32, ptr %28, align 4, !dbg !4645
  call void @BtlCharApi_GetNodePos(i32 noundef %234, i32 noundef 11, ptr noundef nonnull %3) #12, !dbg !4646
  %235 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !4647
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 180, !dbg !4648
  %237 = load float, ptr addrspace(271) %236, align 4, !dbg !4649
  %238 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4650
  store float %237, ptr %238, align 4, !dbg !4651, !DIAssignID !4652
    #dbg_assign(float %237, !441, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4652, ptr %238, !DIExpression(), !4357)
  %239 = load i32, ptr %28, align 4, !dbg !4653
    #dbg_value(i32 %239, !4654, !DIExpression(), !4661)
    #dbg_value(ptr %2, !4659, !DIExpression(), !4661)
    #dbg_value(float 1.000000e+00, !4660, !DIExpression(), !4661)
  call void @EftGndDust_SpawnImpact(i32 noundef %239, ptr noundef nonnull %2, float noundef 1.000000e+00) #12, !dbg !4663
  %240 = load i32, ptr %28, align 4, !dbg !4664
    #dbg_value(i32 %240, !4654, !DIExpression(), !4665)
    #dbg_value(ptr %3, !4659, !DIExpression(), !4665)
    #dbg_value(float 1.000000e+00, !4660, !DIExpression(), !4665)
  call void @EftGndDust_SpawnImpact(i32 noundef %240, ptr noundef nonnull %3, float noundef 1.000000e+00) #12, !dbg !4667
  br label %241, !dbg !4668

241:                                              ; preds = %228, %224
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !4669
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4669
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4669
  ret void, !dbg !4670
}

; Function Attrs: noimplicitfloat
declare !dbg !4671 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4675 dso_local i32 @BtlCharApi_GetCostume(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4676 dso_local i64 @Port_CharaPowerValue(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4679 dso_local i32 @BtlCharApi_IsHidden(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4680 dso_local i32 @Port_StoryHeld(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4681 dso_local i32 @Port_SequencePartner(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4682 dso_local float @BtlMember_GetHealthRatio(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4683 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4686 dso_local void @Port_GroundChargeAtmosphereTouch(i32 noundef, i64 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4689 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4692 dso_local void @Port_GroundTrace(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4693 dso_local i32 @Battle_GetStage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4694 dso_local void @Port_GroundChargeTouch(i32 noundef, ptr noundef, ptr noundef, i32 noundef, float noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4697 dso_local void @EftGndDust_SetSlide(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4700 dso_local void @EftGndDust_SetDash(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4701 dso_local void @EftGndDust_SpawnBurst(i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4704 dso_local void @EftGndDust_SpawnLanding(i32 noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4707 dso_local void @EftGndDust_Stub(i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateWaterFx(ptr noundef %0) local_unnamed_addr #0 !dbg !4708 {
  %2 = alloca float, align 4, !DIAssignID !4724
    #dbg_assign(i1 poison, !4712, !DIExpression(), !4724, ptr %2, !DIExpression(), !4725)
  %3 = alloca %struct.Vec4, align 4
    #dbg_value(ptr %0, !4710, !DIExpression(), !4725)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4726
  %4 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #12, !dbg !4727
    #dbg_value(ptr addrspace(271) %4, !4713, !DIExpression(), !4725)
  %5 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #12, !dbg !4728
  %6 = tail call i32 @BtlChar_TestPrevFlag(ptr noundef %0, i32 noundef 17) #12, !dbg !4729
  %7 = icmp eq i32 %5, %6, !dbg !4730
  br i1 %7, label %34, label %8, !dbg !4731

8:                                                ; preds = %1
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 36) #12, !dbg !4732
  %10 = icmp eq i32 %9, 0, !dbg !4733
  br i1 %10, label %11, label %34, !dbg !4734

11:                                               ; preds = %8
  %12 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %2) #12, !dbg !4735
  %13 = icmp eq i32 %12, 0, !dbg !4736
  br i1 %13, label %34, label %14, !dbg !4737

14:                                               ; preds = %11
  %15 = load float, ptr addrspace(271) %4, align 4, !dbg !4738
    #dbg_value(float %15, !4711, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4725)
  %16 = load float, ptr %2, align 4, !dbg !4739
    #dbg_value(float %16, !4711, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4725)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !4740
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !4741
    #dbg_value(float %18, !4711, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4725)
    #dbg_value(float 1.000000e+00, !4711, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4725)
  %19 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef %0) #12, !dbg !4742
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 68, !dbg !4743
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !4744
    #dbg_value(float %21, !4714, !DIExpression(), !4745)
    #dbg_value(float %15, !4722, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4745)
    #dbg_value(float %16, !4722, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4745)
    #dbg_value(float %18, !4722, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4745)
    #dbg_value(float 1.000000e+00, !4722, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4745)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4746
  %23 = load i32, ptr %22, align 4, !dbg !4747
    #dbg_value(i32 %23, !4723, !DIExpression(), !4745)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4748
  store float %15, ptr %3, align 4, !dbg !4748
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4748
  store float %16, ptr %24, align 4, !dbg !4748
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !4748
  store float %18, ptr %25, align 4, !dbg !4748
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !4748
  store float 1.000000e+00, ptr %26, align 4, !dbg !4748
  call void @EftWater_AddSplashFor(i32 noundef %23, ptr dead_on_return noundef nonnull %3, i32 noundef 0, float noundef %21) #12, !dbg !4748
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4748
  %27 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #12, !dbg !4749
  %28 = icmp eq i32 %27, 0, !dbg !4751
  %29 = select i1 %28, i32 59, i32 58
  call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %29) #12, !dbg !4752
  %30 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #12, !dbg !4753
  %31 = icmp eq i32 %30, 0, !dbg !4755
  br i1 %31, label %34, label %32, !dbg !4756

32:                                               ; preds = %14
  %33 = load i32, ptr %22, align 4, !dbg !4757
  call void @EftBubble_StartBurst(i32 noundef %33) #12, !dbg !4759
  br label %34, !dbg !4760

34:                                               ; preds = %8, %14, %32, %11, %1
  %35 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 18) #12, !dbg !4761
  %36 = icmp eq i32 %35, 0, !dbg !4763
  br i1 %36, label %46, label %37, !dbg !4764

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !4765
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !4768
  %40 = call float @Vec3_Length(ptr noundef %39) #12, !dbg !4769
  %41 = fcmp ogt float %40, 0x4019ED0940000000, !dbg !4770
  br i1 %41, label %42, label %46, !dbg !4771

42:                                               ; preds = %37
    #dbg_value(ptr %0, !2505, !DIExpression(), !4772)
    #dbg_value(i32 25, !2506, !DIExpression(), !4772)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4709, !dbg !4775
  %44 = load i8, ptr %43, align 1, !dbg !4776
  %45 = or i8 %44, 2, !dbg !4777
  store i8 %45, ptr %43, align 1, !dbg !4778
  br label %46, !dbg !4779

46:                                               ; preds = %37, %42, %34
    #dbg_value(ptr %0, !2560, !DIExpression(), !4780)
    #dbg_value(i32 25, !2561, !DIExpression(), !4780)
    #dbg_value(i32 0, !2562, !DIExpression(), !4780)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4783)
    #dbg_value(i32 25, !2537, !DIExpression(), !4783)
    #dbg_value(!DIArgList(i32 1, i32 1), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4783)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 4709, !dbg !4785
  %48 = load i8, ptr %47, align 1, !dbg !4785
  %49 = and i8 %48, 2, !dbg !4786
  %50 = icmp eq i8 %49, 0, !dbg !4786
  br i1 %50, label %60, label %51, !dbg !4787

51:                                               ; preds = %46
    #dbg_value(ptr %0, !2548, !DIExpression(), !4788)
    #dbg_value(i32 25, !2549, !DIExpression(), !4788)
    #dbg_value(!DIArgList(i32 1, i32 1), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4788)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 4718, !dbg !4790
  %53 = load i8, ptr %52, align 1, !dbg !4790
    #dbg_value(i8 %53, !2562, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4780)
  %54 = and i8 %53, 2, !dbg !4791
  %55 = icmp eq i8 %54, 0, !dbg !4791
  br i1 %55, label %56, label %60, !dbg !4792

56:                                               ; preds = %51
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4793
  %58 = load i32, ptr %57, align 4, !dbg !4793
  call void @EftWater_SetWake(i32 noundef %58, i32 noundef 0) #12, !dbg !4795
  %59 = load i8, ptr %47, align 1, !dbg !4796
  br label %60, !dbg !4800

60:                                               ; preds = %46, %56, %51
  %61 = phi i8 [ %48, %46 ], [ %59, %56 ], [ %48, %51 ], !dbg !4796
    #dbg_value(ptr %0, !2584, !DIExpression(), !4801)
    #dbg_value(i32 25, !2585, !DIExpression(), !4801)
    #dbg_value(i32 0, !2586, !DIExpression(), !4801)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4802)
    #dbg_value(i32 25, !2537, !DIExpression(), !4802)
    #dbg_value(!DIArgList(i32 1, i32 1), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4802)
  %62 = and i8 %61, 2, !dbg !4803
  %63 = icmp eq i8 %62, 0, !dbg !4803
  br i1 %63, label %64, label %72, !dbg !4804

64:                                               ; preds = %60
    #dbg_value(ptr %0, !2548, !DIExpression(), !4805)
    #dbg_value(i32 25, !2549, !DIExpression(), !4805)
    #dbg_value(!DIArgList(i32 1, i32 1), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4805)
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 4718, !dbg !4807
  %66 = load i8, ptr %65, align 1, !dbg !4807
    #dbg_value(i8 %66, !2586, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4801)
  %67 = and i8 %66, 2, !dbg !4808
  %68 = icmp eq i8 %67, 0, !dbg !4808
  br i1 %68, label %72, label %69, !dbg !4809

69:                                               ; preds = %64
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4810
  %71 = load i32, ptr %70, align 4, !dbg !4810
  call void @EftWater_SetWake(i32 noundef %71, i32 noundef 1) #12, !dbg !4812
  br label %72, !dbg !4813

72:                                               ; preds = %60, %69, %64
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4814
  ret void, !dbg !4815
}

; Function Attrs: noimplicitfloat
declare !dbg !4816 dso_local i32 @BtlChar_TestPrevFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4817 dso_local void @EftWater_AddSplashFor(i32 noundef, ptr dead_on_return noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4820 dso_local void @EftBubble_StartBurst(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4821 dso_local void @EftWater_SetWake(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateAimedFxReq28(ptr noundef %0) local_unnamed_addr #0 !dbg !4822 {
  %2 = alloca %struct.FxDirArg, align 4, !DIAssignID !4836
    #dbg_assign(i1 poison, !4825, !DIExpression(), !4836, ptr %2, !DIExpression(), !4837)
    #dbg_value(ptr %0, !4824, !DIExpression(), !4837)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4838
    #dbg_value(ptr %0, !2560, !DIExpression(), !4839)
    #dbg_value(i32 40, !2561, !DIExpression(), !4839)
    #dbg_value(i32 0, !2562, !DIExpression(), !4839)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4842)
    #dbg_value(i32 40, !2537, !DIExpression(), !4842)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4842)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4711, !dbg !4844
  %4 = load i8, ptr %3, align 1, !dbg !4844
  %5 = and i8 %4, 1, !dbg !4845
  %6 = icmp eq i8 %5, 0, !dbg !4845
  br i1 %6, label %39, label %7, !dbg !4846

7:                                                ; preds = %1
    #dbg_value(ptr %0, !2548, !DIExpression(), !4847)
    #dbg_value(i32 40, !2549, !DIExpression(), !4847)
    #dbg_value(!DIArgList(i32 1, i32 0), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4847)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4720, !dbg !4849
  %9 = load i8, ptr %8, align 1, !dbg !4849
  %10 = and i8 %9, 1, !dbg !4850
    #dbg_value(i8 %10, !2562, !DIExpression(DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4839)
  %11 = icmp eq i8 %10, 0, !dbg !4851
  br i1 %11, label %12, label %39, !dbg !4852

12:                                               ; preds = %7
  %13 = tail call float @BtlAtk_GetLaunchAngleBOf(ptr noundef nonnull %0, i32 noundef 134) #12, !dbg !4853
    #dbg_value(float %13, !4834, !DIExpression(), !4837)
  %14 = tail call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !4855
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 148, !dbg !4856
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !4856
  %17 = tail call float @BtlAtk_GetLaunchAngleAOf(ptr noundef nonnull %0, i32 noundef 134) #12, !dbg !4857
  %18 = fadd float %16, %17, !dbg !4858
  %19 = tail call float @BtlUtil_WrapAngle(float noundef %18) #12, !dbg !4859
    #dbg_value(float %19, !4835, !DIExpression(), !4837)
  %20 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 32) #12, !dbg !4860
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4861
  %22 = load i32, ptr %21, align 4, !dbg !4862
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !4863
  store i32 %22, ptr %23, align 4, !dbg !4864, !DIAssignID !4865
    #dbg_assign(i32 %22, !4825, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !4865, ptr %23, !DIExpression(), !4837)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4948, !dbg !4866
  %25 = load i32, ptr %24, align 4, !dbg !4867
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !4868
  store i32 %25, ptr %26, align 4, !dbg !4869, !DIAssignID !4870
    #dbg_assign(i32 %25, !4825, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4870, ptr %26, !DIExpression(), !4837)
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !4871
  store float 1.000000e+00, ptr %27, align 4, !dbg !4872, !DIAssignID !4873
    #dbg_assign(float 1.000000e+00, !4825, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !4873, ptr %27, !DIExpression(), !4837)
  %28 = call float @Mathf_Cos(float noundef %13) #12, !dbg !4874
  %29 = call float @Mathf_Sin(float noundef %19) #12, !dbg !4875
  %30 = fmul float %28, %29, !dbg !4876
  store float %30, ptr %2, align 4, !dbg !4877, !DIAssignID !4878
    #dbg_assign(float %30, !4825, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4878, ptr %2, !DIExpression(), !4837)
  %31 = call float @Mathf_Sin(float noundef %13) #12, !dbg !4879
  %32 = fneg float %31, !dbg !4880
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4881
  store float %32, ptr %33, align 4, !dbg !4882, !DIAssignID !4883
    #dbg_assign(float %32, !4825, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4883, ptr %33, !DIExpression(), !4837)
  %34 = call float @Mathf_Cos(float noundef %13) #12, !dbg !4884
  %35 = call float @Mathf_Cos(float noundef %19) #12, !dbg !4885
  %36 = fmul float %34, %35, !dbg !4886
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4887
  store float %36, ptr %37, align 4, !dbg !4888, !DIAssignID !4889
    #dbg_assign(float %36, !4825, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4889, ptr %37, !DIExpression(), !4837)
  call void @EftRushBurst_Start(ptr noundef nonnull %2) #12, !dbg !4890
  %38 = load i8, ptr %3, align 1, !dbg !4891
  br label %39, !dbg !4895

39:                                               ; preds = %1, %12, %7
  %40 = phi i8 [ %4, %1 ], [ %38, %12 ], [ %4, %7 ], !dbg !4891
    #dbg_value(ptr %0, !2560, !DIExpression(), !4896)
    #dbg_value(i32 41, !2561, !DIExpression(), !4896)
    #dbg_value(i32 0, !2562, !DIExpression(), !4896)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4897)
    #dbg_value(i32 41, !2537, !DIExpression(), !4897)
    #dbg_value(!DIArgList(i32 1, i32 1), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4897)
  %41 = and i8 %40, 2, !dbg !4898
  %42 = icmp eq i8 %41, 0, !dbg !4898
  br i1 %42, label %52, label %43, !dbg !4899

43:                                               ; preds = %39
    #dbg_value(ptr %0, !2548, !DIExpression(), !4900)
    #dbg_value(i32 41, !2549, !DIExpression(), !4900)
    #dbg_value(!DIArgList(i32 1, i32 1), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4900)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 4720, !dbg !4902
  %45 = load i8, ptr %44, align 1, !dbg !4902
    #dbg_value(i8 %45, !2562, !DIExpression(DW_OP_constu, 1, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4896)
  %46 = and i8 %45, 2, !dbg !4903
  %47 = icmp eq i8 %46, 0, !dbg !4903
  br i1 %47, label %48, label %52, !dbg !4904

48:                                               ; preds = %43
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4905
  %50 = load i32, ptr %49, align 4, !dbg !4905
  call void @EftRushBurst_Stage2(i32 noundef %50) #12, !dbg !4907
  %51 = load i8, ptr %3, align 1, !dbg !4908
  br label %52, !dbg !4912

52:                                               ; preds = %39, %48, %43
  %53 = phi i8 [ %40, %39 ], [ %51, %48 ], [ %40, %43 ], !dbg !4908
    #dbg_value(ptr %0, !2560, !DIExpression(), !4913)
    #dbg_value(i32 42, !2561, !DIExpression(), !4913)
    #dbg_value(i32 0, !2562, !DIExpression(), !4913)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4914)
    #dbg_value(i32 42, !2537, !DIExpression(), !4914)
    #dbg_value(!DIArgList(i32 1, i32 2), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4914)
  %54 = and i8 %53, 4, !dbg !4915
  %55 = icmp eq i8 %54, 0, !dbg !4915
  br i1 %55, label %64, label %56, !dbg !4916

56:                                               ; preds = %52
    #dbg_value(ptr %0, !2548, !DIExpression(), !4917)
    #dbg_value(i32 42, !2549, !DIExpression(), !4917)
    #dbg_value(!DIArgList(i32 1, i32 2), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4917)
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 4720, !dbg !4919
  %58 = load i8, ptr %57, align 1, !dbg !4919
    #dbg_value(i8 %58, !2562, !DIExpression(DW_OP_constu, 2, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4913)
  %59 = and i8 %58, 4, !dbg !4920
  %60 = icmp eq i8 %59, 0, !dbg !4920
  br i1 %60, label %61, label %64, !dbg !4921

61:                                               ; preds = %56
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4922
  %63 = load i32, ptr %62, align 4, !dbg !4922
  call void @EftRushBurst_Stop(i32 noundef %63) #12, !dbg !4924
  br label %64, !dbg !4925

64:                                               ; preds = %52, %61, %56
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4926
  ret void, !dbg !4927
}

; Function Attrs: noimplicitfloat
declare !dbg !4928 dso_local float @BtlAtk_GetLaunchAngleBOf(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4931 dso_local float @BtlAtk_GetLaunchAngleAOf(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4932 dso_local void @EftRushBurst_Start(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4936 dso_local void @EftRushBurst_Stage2(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4937 dso_local void @EftRushBurst_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateReq1A(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4938 {
  %2 = alloca %struct.FxArg3, align 4
    #dbg_value(ptr %0, !4940, !DIExpression(), !4942)
    #dbg_value(ptr %0, !2560, !DIExpression(), !4943)
    #dbg_value(i32 26, !2561, !DIExpression(), !4943)
    #dbg_value(i32 0, !2562, !DIExpression(), !4943)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4946)
    #dbg_value(i32 26, !2537, !DIExpression(), !4946)
    #dbg_value(!DIArgList(i32 1, i32 2), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4946)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4709, !dbg !4948
  %4 = load i8, ptr %3, align 1, !dbg !4948
  %5 = and i8 %4, 4, !dbg !4949
  %6 = icmp eq i8 %5, 0, !dbg !4949
  br i1 %6, label %18, label %7, !dbg !4950

7:                                                ; preds = %1
    #dbg_value(ptr %0, !2548, !DIExpression(), !4951)
    #dbg_value(i32 26, !2549, !DIExpression(), !4951)
    #dbg_value(!DIArgList(i32 1, i32 2), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4951)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4718, !dbg !4953
  %9 = load i8, ptr %8, align 1, !dbg !4953
    #dbg_value(i8 %9, !2562, !DIExpression(DW_OP_constu, 2, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4943)
  %10 = and i8 %9, 4, !dbg !4954
  %11 = icmp eq i8 %10, 0, !dbg !4954
  br i1 %11, label %12, label %18, !dbg !4955

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4956
  %14 = load i32, ptr %13, align 4, !dbg !4958
    #dbg_value(i32 %14, !4941, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4942)
    #dbg_value(float 1.000000e+00, !4941, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4942)
    #dbg_value(i32 0, !4941, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4942)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4959
  store i32 %14, ptr %2, align 4, !dbg !4959
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4959
  store i32 0, ptr %15, align 4, !dbg !4959
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4959
  store float 1.000000e+00, ptr %16, align 4, !dbg !4959
  call void @EftBodyFx_Start(ptr dead_on_return noundef nonnull %2) #12, !dbg !4959
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4959
  %17 = load i8, ptr %3, align 1, !dbg !4960
  br label %18, !dbg !4964

18:                                               ; preds = %1, %12, %7
  %19 = phi i8 [ %4, %1 ], [ %17, %12 ], [ %4, %7 ], !dbg !4960
    #dbg_value(ptr %0, !2584, !DIExpression(), !4965)
    #dbg_value(i32 26, !2585, !DIExpression(), !4965)
    #dbg_value(i32 0, !2586, !DIExpression(), !4965)
    #dbg_value(ptr %0, !2536, !DIExpression(), !4966)
    #dbg_value(i32 26, !2537, !DIExpression(), !4966)
    #dbg_value(!DIArgList(i32 1, i32 2), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4966)
  %20 = and i8 %19, 4, !dbg !4967
  %21 = icmp eq i8 %20, 0, !dbg !4967
  br i1 %21, label %22, label %30, !dbg !4968

22:                                               ; preds = %18
    #dbg_value(ptr %0, !2548, !DIExpression(), !4969)
    #dbg_value(i32 26, !2549, !DIExpression(), !4969)
    #dbg_value(!DIArgList(i32 1, i32 2), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !4969)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4718, !dbg !4971
  %24 = load i8, ptr %23, align 1, !dbg !4971
    #dbg_value(i8 %24, !2586, !DIExpression(DW_OP_constu, 2, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4965)
  %25 = and i8 %24, 4, !dbg !4972
  %26 = icmp eq i8 %25, 0, !dbg !4972
  br i1 %26, label %30, label %27, !dbg !4973

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4974
  %29 = load i32, ptr %28, align 4, !dbg !4974
  call void @EftBodyFx_Stop(i32 noundef %29) #12, !dbg !4976
  br label %30, !dbg !4977

30:                                               ; preds = %18, %27, %22
  ret void, !dbg !4978
}

; Function Attrs: noimplicitfloat
declare !dbg !4979 dso_local void @EftBodyFx_Start(ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4982 dso_local void @EftBodyFx_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateReq38(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4983 {
  %2 = alloca %struct.FxArg2, align 4, !DIAssignID !4996
    #dbg_assign(i1 poison, !4986, !DIExpression(), !4996, ptr %2, !DIExpression(), !4997)
    #dbg_value(ptr %0, !4985, !DIExpression(), !4997)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4998
    #dbg_value(ptr %0, !2560, !DIExpression(), !4999)
    #dbg_value(i32 56, !2561, !DIExpression(), !4999)
    #dbg_value(i32 0, !2562, !DIExpression(), !4999)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5002)
    #dbg_value(i32 56, !2537, !DIExpression(), !5002)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5002)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4713, !dbg !5004
  %4 = load i8, ptr %3, align 1, !dbg !5004
  %5 = and i8 %4, 1, !dbg !5005
  %6 = icmp eq i8 %5, 0, !dbg !5005
  br i1 %6, label %17, label %7, !dbg !5006

7:                                                ; preds = %1
    #dbg_value(ptr %0, !2548, !DIExpression(), !5007)
    #dbg_value(i32 56, !2549, !DIExpression(), !5007)
    #dbg_value(!DIArgList(i32 1, i32 0), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5007)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4722, !dbg !5009
  %9 = load i8, ptr %8, align 1, !dbg !5009
  %10 = and i8 %9, 1, !dbg !5010
    #dbg_value(i8 %10, !2562, !DIExpression(DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !4999)
  %11 = icmp eq i8 %10, 0, !dbg !5011
  br i1 %11, label %12, label %17, !dbg !5012

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5013
  %14 = load i32, ptr %13, align 4, !dbg !5015
  store i32 %14, ptr %2, align 4, !dbg !5016, !DIAssignID !5017
    #dbg_assign(i32 %14, !4986, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5017, ptr %2, !DIExpression(), !4997)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !5018
  store float 1.000000e+00, ptr %15, align 4, !dbg !5019, !DIAssignID !5020
    #dbg_assign(float 1.000000e+00, !4986, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5020, ptr %15, !DIExpression(), !4997)
  call void @EftAbsorb_Start(ptr noundef nonnull %2) #12, !dbg !5021
  %16 = load i8, ptr %3, align 1, !dbg !5022
  br label %17, !dbg !5026

17:                                               ; preds = %1, %12, %7
  %18 = phi i8 [ %4, %1 ], [ %16, %12 ], [ %4, %7 ], !dbg !5022
    #dbg_value(ptr %0, !2584, !DIExpression(), !5027)
    #dbg_value(i32 56, !2585, !DIExpression(), !5027)
    #dbg_value(i32 0, !2586, !DIExpression(), !5027)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5028)
    #dbg_value(i32 56, !2537, !DIExpression(), !5028)
    #dbg_value(!DIArgList(i32 1, i32 0), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5028)
  %19 = and i8 %18, 1, !dbg !5029
  %20 = icmp eq i8 %19, 0, !dbg !5029
  br i1 %20, label %21, label %29, !dbg !5030

21:                                               ; preds = %17
    #dbg_value(ptr %0, !2548, !DIExpression(), !5031)
    #dbg_value(i32 56, !2549, !DIExpression(), !5031)
    #dbg_value(!DIArgList(i32 1, i32 0), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5031)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4722, !dbg !5033
  %23 = load i8, ptr %22, align 1, !dbg !5033
  %24 = and i8 %23, 1, !dbg !5034
    #dbg_value(i8 %24, !2586, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5027)
  %25 = icmp eq i8 %24, 0, !dbg !5035
  br i1 %25, label %29, label %26, !dbg !5036

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5037
  %28 = load i32, ptr %27, align 4, !dbg !5037
  call void @EftAbsorb_Stop(i32 noundef %28) #12, !dbg !5039
  br label %29, !dbg !5040

29:                                               ; preds = %17, %26, %21
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !5041
  ret void, !dbg !5042
}

; Function Attrs: noimplicitfloat
declare !dbg !5043 dso_local void @EftAbsorb_Start(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5047 dso_local void @EftAbsorb_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnReq37(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !5048 {
  %2 = alloca %struct.FxArg2, align 4, !DIAssignID !5052
    #dbg_assign(i1 poison, !5051, !DIExpression(), !5052, ptr %2, !DIExpression(), !5053)
    #dbg_value(ptr %0, !5050, !DIExpression(), !5053)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !5054
    #dbg_value(ptr %0, !2536, !DIExpression(), !5055)
    #dbg_value(i32 55, !2537, !DIExpression(), !5055)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5055)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4712, !dbg !5058
  %4 = load i8, ptr %3, align 1, !dbg !5058
  %5 = icmp sgt i8 %4, -1, !dbg !5059
  br i1 %5, label %10, label %6, !dbg !5060

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5061
  %8 = load i32, ptr %7, align 4, !dbg !5063
  store i32 %8, ptr %2, align 4, !dbg !5064, !DIAssignID !5065
    #dbg_assign(i32 %8, !5051, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5065, ptr %2, !DIExpression(), !5053)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !5066
  store float 1.000000e+00, ptr %9, align 4, !dbg !5067, !DIAssignID !5068
    #dbg_assign(float 1.000000e+00, !5051, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5068, ptr %9, !DIExpression(), !5053)
  call void @EftAbsorb_StartHands(ptr noundef nonnull %2) #12, !dbg !5069
  br label %10, !dbg !5070

10:                                               ; preds = %6, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !5071
  ret void, !dbg !5072
}

; Function Attrs: noimplicitfloat
declare !dbg !5073 dso_local void @EftAbsorb_StartHands(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnFlashReq2E(ptr noundef %0) local_unnamed_addr #0 !dbg !5074 {
  %2 = alloca %struct.FxPosArg, align 4, !DIAssignID !5078
    #dbg_assign(i1 poison, !5077, !DIExpression(), !5078, ptr %2, !DIExpression(), !5079)
    #dbg_value(ptr %0, !5076, !DIExpression(), !5079)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !5080
    #dbg_value(ptr %0, !2536, !DIExpression(), !5081)
    #dbg_value(i32 46, !2537, !DIExpression(), !5081)
    #dbg_value(!DIArgList(i32 1, i32 6), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5081)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4711, !dbg !5084
  %4 = load i8, ptr %3, align 1, !dbg !5084
  %5 = and i8 %4, 64, !dbg !5085
  %6 = icmp eq i8 %5, 0, !dbg !5085
  br i1 %6, label %16, label %7, !dbg !5086

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !5087
  store i32 11, ptr %8, align 4, !dbg !5089, !DIAssignID !5090
    #dbg_assign(i32 11, !5077, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5090, ptr %8, !DIExpression(), !5079)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5091
  %10 = load i32, ptr %9, align 4, !dbg !5092
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !5093
  store i32 %10, ptr %11, align 4, !dbg !5094, !DIAssignID !5095
    #dbg_assign(i32 %10, !5077, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5095, ptr %11, !DIExpression(), !5079)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !5096
  store i32 0, ptr %12, align 4, !dbg !5097, !DIAssignID !5098
    #dbg_assign(i32 0, !5077, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5098, ptr %12, !DIExpression(), !5079)
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !5099
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4960, !dbg !5100
  call void @Vec4_Copy(ptr noundef nonnull %13, ptr noundef nonnull %14) #12, !dbg !5101
  %15 = load i32, ptr %9, align 4, !dbg !5102
  call void @BtlCharApi_GetNodePos(i32 noundef %15, i32 noundef 17, ptr noundef nonnull %2) #12, !dbg !5103
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #12, !dbg !5104
  br label %16, !dbg !5105

16:                                               ; preds = %7, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !5106
  ret void, !dbg !5107
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateCharaFx(ptr noundef %0) local_unnamed_addr #0 !dbg !5108 {
  %2 = alloca %struct.FxArg2, align 4, !DIAssignID !5113
    #dbg_assign(i1 poison, !5111, !DIExpression(), !5113, ptr %2, !DIExpression(), !5114)
    #dbg_value(ptr %0, !5110, !DIExpression(), !5114)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !5115
    #dbg_value(i32 0, !5112, !DIExpression(), !5114)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5116
  %4 = load i32, ptr %3, align 4, !dbg !5116
  %5 = tail call i32 @BtlCharApi_IsModelNew(i32 noundef %4) #12, !dbg !5118
  %6 = icmp eq i32 %5, 0, !dbg !5119
  br i1 %6, label %7, label %33, !dbg !5120

7:                                                ; preds = %1
  %8 = tail call ptr addrspace(271) @BtlMember_GetActive(ptr noundef nonnull %0) #12, !dbg !5121
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !5123
  switch i32 %9, label %40 [
    i32 55, label %10
    i32 152, label %10
    i32 153, label %10
  ], !dbg !5124

10:                                               ; preds = %7, %7, %7
    #dbg_value(ptr %0, !2536, !DIExpression(), !5125)
    #dbg_value(i32 58, !2537, !DIExpression(), !5125)
    #dbg_value(!DIArgList(i32 1, i32 2), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5125)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4713, !dbg !5128
  %12 = load i8, ptr %11, align 1, !dbg !5128
  %13 = zext i8 %12 to i32, !dbg !5128
  %14 = and i32 %13, 4, !dbg !5129
  %15 = icmp eq i32 %14, 0, !dbg !5129
  br i1 %15, label %16, label %25, !dbg !5130

16:                                               ; preds = %10
    #dbg_value(ptr %0, !2536, !DIExpression(), !5131)
    #dbg_value(i32 59, !2537, !DIExpression(), !5131)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5131)
  %17 = and i32 %13, 8, !dbg !5134
  %18 = icmp eq i32 %17, 0, !dbg !5134
  br i1 %18, label %19, label %33, !dbg !5135

19:                                               ; preds = %16
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 14) #12, !dbg !5136
  %21 = icmp eq i32 %20, 0, !dbg !5139
  br i1 %21, label %33, label %22, !dbg !5140

22:                                               ; preds = %19
  %23 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #12, !dbg !5141
  %24 = icmp eq i32 %23, 0, !dbg !5143
    #dbg_value(i1 %24, !5112, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5114)
    #dbg_value(i32 poison, !5112, !DIExpression(), !5114)
  br i1 %24, label %25, label %33, !dbg !5144

25:                                               ; preds = %10, %22
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 4936, !dbg !5146
  %27 = load i32, ptr %26, align 4, !dbg !5146
  %28 = icmp eq i32 %27, 0, !dbg !5149
  br i1 %28, label %29, label %32, !dbg !5150

29:                                               ; preds = %25
  %30 = load i32, ptr %3, align 4, !dbg !5151
  store i32 %30, ptr %2, align 4, !dbg !5153, !DIAssignID !5154
    #dbg_assign(i32 %30, !5111, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5154, ptr %2, !DIExpression(), !5114)
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !5155
  store float 1.000000e+00, ptr %31, align 4, !dbg !5156, !DIAssignID !5157
    #dbg_assign(float 1.000000e+00, !5111, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5157, ptr %31, !DIExpression(), !5114)
  call void @EftCharaFx_Start(ptr noundef nonnull %2) #12, !dbg !5158
  br label %32, !dbg !5159

32:                                               ; preds = %29, %25
  store i32 1, ptr %26, align 4, !dbg !5160
  br label %40, !dbg !5161

33:                                               ; preds = %19, %16, %22, %1
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4936, !dbg !5162
  %35 = load i32, ptr %34, align 4, !dbg !5162
  %36 = icmp eq i32 %35, 1, !dbg !5164
  br i1 %36, label %37, label %39, !dbg !5165

37:                                               ; preds = %33
  %38 = load i32, ptr %3, align 4, !dbg !5166
  tail call void @EftCharaFx_Stop(i32 noundef %38) #12, !dbg !5168
  br label %39, !dbg !5169

39:                                               ; preds = %37, %33
  store i32 0, ptr %34, align 4, !dbg !5170
  br label %40, !dbg !5171

40:                                               ; preds = %7, %39, %32
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !5171
  ret void, !dbg !5172
}

; Function Attrs: noimplicitfloat
declare !dbg !5173 dso_local i32 @BtlCharApi_IsModelNew(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5174 dso_local void @EftCharaFx_Start(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5175 dso_local void @EftCharaFx_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnClashFlash(ptr noundef %0) local_unnamed_addr #0 !dbg !5176 {
  %2 = alloca %struct.FxPosArg, align 4, !DIAssignID !5195
    #dbg_assign(i1 poison, !5179, !DIExpression(), !5195, ptr %2, !DIExpression(), !5196)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !5197
    #dbg_assign(i1 poison, !5180, !DIExpression(), !5197, ptr %3, !DIExpression(), !5196)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !5198
    #dbg_assign(i1 poison, !5181, !DIExpression(), !5198, ptr %4, !DIExpression(), !5196)
    #dbg_value(ptr %0, !5178, !DIExpression(), !5196)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !5199
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !5200
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !5201
    #dbg_value(i32 0, !5182, !DIExpression(), !5196)
    #dbg_value(float -1.000000e+00, !5183, !DIExpression(), !5196)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5202)
    #dbg_value(i32 44, !2537, !DIExpression(), !5202)
    #dbg_value(!DIArgList(i32 1, i32 4), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5202)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4711, !dbg !5205
  %6 = load i8, ptr %5, align 1, !dbg !5205
  %7 = zext i8 %6 to i32, !dbg !5205
  %8 = and i32 %7, 16, !dbg !5206
  %9 = icmp eq i32 %8, 0, !dbg !5206
  %10 = select i1 %9, float -1.000000e+00, float 3.000000e+00, !dbg !5207
    #dbg_value(float %10, !5183, !DIExpression(), !5196)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5208)
    #dbg_value(i32 45, !2537, !DIExpression(), !5208)
    #dbg_value(!DIArgList(i32 1, i32 5), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5208)
  %11 = and i32 %7, 32, !dbg !5211
  %12 = icmp eq i32 %11, 0, !dbg !5211
  %13 = select i1 %12, float %10, float 6.000000e+00, !dbg !5212
    #dbg_value(i32 poison, !5182, !DIExpression(), !5196)
    #dbg_value(float %13, !5183, !DIExpression(), !5196)
  %14 = fcmp ogt float %13, 0.000000e+00, !dbg !5213
  br i1 %14, label %15, label %28, !dbg !5214

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5215
  %17 = load i32, ptr %16, align 4, !dbg !5215
  call void @BtlCharApi_GetNodePos(i32 noundef %17, i32 noundef 3, ptr noundef nonnull %3) #12, !dbg !5216
    #dbg_value(ptr %4, !5184, !DIExpression(), !5217)
  %18 = call i32 @BtlOpp_GetObjId(ptr noundef nonnull %0) #12, !dbg !5218
    #dbg_value(i32 %18, !5188, !DIExpression(), !5217)
  call void @BtlCharApi_GetNodePos(i32 noundef %18, i32 noundef 3, ptr noundef nonnull %4) #12, !dbg !5219
  call void @Vec4_Lerp(ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef 5.000000e-01) #12, !dbg !5220
  %19 = load i32, ptr %16, align 4, !dbg !5221
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !5222
  store i32 %19, ptr %20, align 4, !dbg !5223, !DIAssignID !5224
    #dbg_assign(i32 %19, !5179, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5224, ptr %20, !DIExpression(), !5196)
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !5225
  store i32 0, ptr %21, align 4, !dbg !5226, !DIAssignID !5227
    #dbg_assign(i32 0, !5179, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5227, ptr %21, !DIExpression(), !5196)
  %22 = call ptr addrspace(271) @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !5228
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 128, !dbg !5229
    #dbg_value(ptr addrspace(271) %23, !5189, !DIExpression(), !5230)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !5231
    #dbg_value(ptr %24, !5191, !DIExpression(), !5230)
  %25 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !5232
  call void @Vec4_Copy(ptr noundef nonnull %24, ptr noundef %25) #12, !dbg !5233
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !5234
  store i32 6, ptr %26, align 4, !dbg !5235, !DIAssignID !5236
    #dbg_assign(i32 6, !5179, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5236, ptr %26, !DIExpression(), !5196)
  call void @EftImpact_SpawnHitScaled(ptr noundef nonnull %2, float noundef %13) #12, !dbg !5237
  store i32 13, ptr %26, align 4, !dbg !5238, !DIAssignID !5239
    #dbg_assign(i32 13, !5179, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5239, ptr %26, !DIExpression(), !5196)
  call void @EftImpact_SpawnHitScaled(ptr noundef nonnull %2, float noundef %13) #12, !dbg !5240
    #dbg_value(float 2.000000e+02, !5192, !DIExpression(), !5241)
    #dbg_value(float 1.500000e+03, !5194, !DIExpression(), !5241)
  br i1 %12, label %28, label %27, !dbg !5242

27:                                               ; preds = %15
  call void @BtlCharApi_ShakeCamsNear(ptr noundef nonnull %2, float noundef 2.000000e+02, float noundef 1.500000e+03, float noundef 6.000000e+00, float noundef 0x3FC9999980000000) #12, !dbg !5244
  br label %28, !dbg !5246

28:                                               ; preds = %15, %27, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !5247
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !5247
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !5247
  ret void, !dbg !5248
}

; Function Attrs: noimplicitfloat
declare !dbg !5249 dso_local i32 @BtlOpp_GetObjId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5250 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5253 dso_local void @EftImpact_SpawnHitScaled(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5256 dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_TriggerObjReq1D(ptr noundef %0) local_unnamed_addr #0 !dbg !5259 {
    #dbg_value(ptr %0, !5261, !DIExpression(), !5263)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5264
    #dbg_value(ptr addrspace(271) %2, !5262, !DIExpression(), !5263)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5265)
    #dbg_value(i32 29, !2537, !DIExpression(), !5265)
    #dbg_value(!DIArgList(i32 1, i32 5), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5265)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4709, !dbg !5268
  %4 = load i8, ptr %3, align 1, !dbg !5268
  %5 = and i8 %4, 32, !dbg !5269
  %6 = icmp eq i8 %5, 0, !dbg !5269
  br i1 %6, label %9, label %7, !dbg !5270

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !5271
  tail call void @BtlObjFlash_Start(ptr noundef %8, i32 noundef 0) #12, !dbg !5273
  br label %9, !dbg !5274

9:                                                ; preds = %7, %1
  ret void, !dbg !5275
}

; Function Attrs: noimplicitfloat
declare !dbg !5276 dso_local void @BtlObjFlash_Start(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_TriggerObjReq1E(ptr noundef %0) local_unnamed_addr #0 !dbg !5279 {
    #dbg_value(ptr %0, !5281, !DIExpression(), !5283)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5284
    #dbg_value(ptr addrspace(271) %2, !5282, !DIExpression(), !5283)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5285)
    #dbg_value(i32 30, !2537, !DIExpression(), !5285)
    #dbg_value(!DIArgList(i32 1, i32 6), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5285)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4709, !dbg !5288
  %4 = load i8, ptr %3, align 1, !dbg !5288
  %5 = and i8 %4, 64, !dbg !5289
  %6 = icmp eq i8 %5, 0, !dbg !5289
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4940, !dbg !5290
  br i1 %6, label %18, label %8, !dbg !5291

8:                                                ; preds = %1
  %9 = load i32, ptr %7, align 4, !dbg !5292
  %10 = icmp eq i32 %9, 0, !dbg !5295
  br i1 %10, label %11, label %14, !dbg !5296

11:                                               ; preds = %8
  %12 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !5297
  tail call void @BtlObjFlash_Start(ptr noundef %12, i32 noundef 1) #12, !dbg !5299
  %13 = load i32, ptr %7, align 4, !dbg !5300
  br label %14, !dbg !5301

14:                                               ; preds = %11, %8
  %15 = phi i32 [ %13, %11 ], [ %9, %8 ], !dbg !5300
  %16 = add nsw i32 %15, 1, !dbg !5302
  %17 = srem i32 %16, 4, !dbg !5303
  br label %18, !dbg !5304

18:                                               ; preds = %1, %14
  %19 = phi i32 [ %17, %14 ], [ 0, %1 ]
  store i32 %19, ptr %7, align 4, !dbg !5290
  ret void, !dbg !5305
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_TriggerObjReq1F(ptr noundef %0) local_unnamed_addr #0 !dbg !5306 {
    #dbg_value(ptr %0, !5308, !DIExpression(), !5310)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5311
    #dbg_value(ptr addrspace(271) %2, !5309, !DIExpression(), !5310)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5312)
    #dbg_value(i32 31, !2537, !DIExpression(), !5312)
    #dbg_value(!DIArgList(i32 1, i32 7), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5312)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4709, !dbg !5315
  %4 = load i8, ptr %3, align 1, !dbg !5315
  %5 = icmp sgt i8 %4, -1, !dbg !5316
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4944, !dbg !5317
  br i1 %5, label %17, label %7, !dbg !5318

7:                                                ; preds = %1
  %8 = load i32, ptr %6, align 4, !dbg !5319
  %9 = icmp eq i32 %8, 0, !dbg !5322
  br i1 %9, label %10, label %13, !dbg !5323

10:                                               ; preds = %7
  %11 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !5324
  tail call void @BtlObjFlash_Start(ptr noundef %11, i32 noundef 2) #12, !dbg !5326
  %12 = load i32, ptr %6, align 4, !dbg !5327
  br label %13, !dbg !5328

13:                                               ; preds = %10, %7
  %14 = phi i32 [ %12, %10 ], [ %8, %7 ], !dbg !5327
  %15 = add nsw i32 %14, 1, !dbg !5329
  %16 = srem i32 %15, 4, !dbg !5330
  br label %17, !dbg !5331

17:                                               ; preds = %1, %13
  %18 = phi i32 [ %16, %13 ], [ 0, %1 ]
  store i32 %18, ptr %6, align 4, !dbg !5317
  ret void, !dbg !5332
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateObjFlagReq3(ptr noundef %0) local_unnamed_addr #0 !dbg !5333 {
    #dbg_value(ptr %0, !5335, !DIExpression(), !5337)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5338
    #dbg_value(ptr addrspace(271) %2, !5336, !DIExpression(), !5337)
    #dbg_value(ptr %0, !2560, !DIExpression(), !5339)
    #dbg_value(i32 3, !2561, !DIExpression(), !5339)
    #dbg_value(i32 0, !2562, !DIExpression(), !5339)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5342)
    #dbg_value(i32 3, !2537, !DIExpression(), !5342)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5342)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !5344
  %4 = load i8, ptr %3, align 1, !dbg !5345
  %5 = and i8 %4, 8, !dbg !5346
  %6 = icmp eq i8 %5, 0, !dbg !5346
  br i1 %6, label %18, label %7, !dbg !5347

7:                                                ; preds = %1
    #dbg_value(ptr %0, !2548, !DIExpression(), !5348)
    #dbg_value(i32 3, !2549, !DIExpression(), !5348)
    #dbg_value(!DIArgList(i32 1, i32 3), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5348)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !5350
  %9 = load i8, ptr %8, align 1, !dbg !5351
    #dbg_value(i8 %9, !2562, !DIExpression(DW_OP_constu, 3, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_constu, 1, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5339)
  %10 = and i8 %9, 8, !dbg !5352
  %11 = icmp eq i8 %10, 0, !dbg !5352
  br i1 %11, label %12, label %18, !dbg !5353

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2624, !dbg !5354
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !5354
  %15 = and i32 %14, -16711681, !dbg !5356
  %16 = or disjoint i32 %15, 524288, !dbg !5357
  store i32 %16, ptr addrspace(271) %13, align 4, !dbg !5358
  %17 = load i8, ptr %3, align 1, !dbg !5359
  br label %18, !dbg !5363

18:                                               ; preds = %1, %12, %7
  %19 = phi i8 [ %4, %1 ], [ %17, %12 ], [ %4, %7 ], !dbg !5359
    #dbg_value(ptr %0, !2584, !DIExpression(), !5364)
    #dbg_value(i32 3, !2585, !DIExpression(), !5364)
    #dbg_value(i32 0, !2586, !DIExpression(), !5364)
    #dbg_value(ptr %0, !2536, !DIExpression(), !5365)
    #dbg_value(i32 3, !2537, !DIExpression(), !5365)
    #dbg_value(!DIArgList(i32 1, i32 3), !2538, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5365)
  %20 = and i8 %19, 8, !dbg !5366
  %21 = icmp eq i8 %20, 0, !dbg !5366
  br i1 %21, label %22, label %32, !dbg !5367

22:                                               ; preds = %18
    #dbg_value(ptr %0, !2548, !DIExpression(), !5368)
    #dbg_value(i32 3, !2549, !DIExpression(), !5368)
    #dbg_value(!DIArgList(i32 1, i32 3), !2550, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_shl, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_stack_value), !5368)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !5370
  %24 = load i8, ptr %23, align 1, !dbg !5371
    #dbg_value(i8 %24, !2586, !DIExpression(DW_OP_constu, 3, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5364)
  %25 = and i8 %24, 8, !dbg !5372
  %26 = icmp eq i8 %25, 0, !dbg !5372
  br i1 %26, label %32, label %27, !dbg !5373

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2624, !dbg !5374
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !5374
  %30 = and i32 %29, -16711681, !dbg !5376
  %31 = or disjoint i32 %30, 65536, !dbg !5377
  store i32 %31, ptr addrspace(271) %28, align 4, !dbg !5378
  br label %32, !dbg !5379

32:                                               ; preds = %18, %27, %22
  ret void, !dbg !5380
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateOccludedFlag(ptr noundef %0) local_unnamed_addr #0 !dbg !5381 {
    #dbg_value(ptr %0, !5383, !DIExpression(), !5386)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5387
    #dbg_value(ptr addrspace(271) %2, !5384, !DIExpression(), !5386)
    #dbg_value(i32 0, !5385, !DIExpression(), !5386)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1172, !dbg !5388
  %4 = load i32, ptr %3, align 4, !dbg !5388
  %5 = icmp eq i32 %4, 0, !dbg !5390
  br i1 %5, label %13, label %6, !dbg !5391

6:                                                ; preds = %1
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 301) #12, !dbg !5392
  %8 = icmp eq i32 %7, 0, !dbg !5394
    #dbg_value(i1 %8, !5385, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5386)
    #dbg_value(i32 poison, !5385, !DIExpression(), !5386)
  br i1 %8, label %9, label %13, !dbg !5395

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2624, !dbg !5397
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !5399
  %12 = or i32 %11, 33554432, !dbg !5400
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !5401
  br label %17, !dbg !5402

13:                                               ; preds = %1, %6
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2624, !dbg !5403
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !5405
  %16 = and i32 %15, -33554433, !dbg !5406
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !5407
  br label %17

17:                                               ; preds = %13, %9
  ret void, !dbg !5408
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateObjCmdFlag137(ptr noundef %0) local_unnamed_addr #0 !dbg !5409 {
    #dbg_value(ptr %0, !5411, !DIExpression(), !5413)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5414
    #dbg_value(ptr addrspace(271) %2, !5412, !DIExpression(), !5413)
  %3 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 311) #12, !dbg !5415
  %4 = icmp eq i32 %3, 0, !dbg !5417
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !5418
  br i1 %4, label %6, label %9, !dbg !5419

6:                                                ; preds = %1
  %7 = tail call i32 @BtlObj_GetEyeFrame(ptr noundef %5) #12, !dbg !5420
  %8 = icmp eq i32 %7, 1, !dbg !5422
  br i1 %8, label %9, label %11, !dbg !5423

9:                                                ; preds = %6, %1
  %10 = phi i32 [ 1, %1 ], [ 9, %6 ]
  tail call void @BtlObj_SetEyeFrame(ptr noundef %5, i32 noundef %10) #12, !dbg !5418
  br label %11, !dbg !5424

11:                                               ; preds = %9, %6
  ret void, !dbg !5424
}

; Function Attrs: noimplicitfloat
declare !dbg !5425 dso_local void @BtlObj_SetEyeFrame(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5426 dso_local i32 @BtlObj_GetEyeFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateSubStateFlag96(ptr noundef %0) local_unnamed_addr #0 !dbg !5429 {
    #dbg_value(ptr %0, !5431, !DIExpression(), !5434)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 150) #12, !dbg !5435
  %3 = icmp eq i32 %2, 0, !dbg !5437
  %4 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5438
    #dbg_value(ptr addrspace(271) %4, !5432, !DIExpression(), !5434)
    #dbg_value(ptr addrspace(271) %4, !5432, !DIExpression(), !5434)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !5438
  %6 = tail call i32 @BtlObj_GetMouthMode(ptr noundef %5) #12, !dbg !5438
  br i1 %3, label %10, label %7, !dbg !5439

7:                                                ; preds = %1
    #dbg_value(i32 %6, !5433, !DIExpression(), !5434)
  %8 = and i32 %6, -5, !dbg !5440
  %9 = icmp eq i32 %8, 0, !dbg !5440
  br i1 %9, label %12, label %14, !dbg !5440

10:                                               ; preds = %1
  %11 = icmp eq i32 %6, 5, !dbg !5443
  br i1 %11, label %12, label %14, !dbg !5446

12:                                               ; preds = %10, %7
  %13 = phi i32 [ 5, %7 ], [ 0, %10 ]
  tail call void @BtlObj_SetSubState(ptr noundef %5, i32 noundef %13, i32 noundef 0) #12, !dbg !5438
  br label %14, !dbg !5447

14:                                               ; preds = %12, %10, %7
  ret void, !dbg !5447
}

; Function Attrs: noimplicitfloat
declare !dbg !5448 dso_local i32 @BtlObj_GetMouthMode(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5449 dso_local void @BtlObj_SetSubState(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateObjFlag80(ptr noundef %0) local_unnamed_addr #0 !dbg !5450 {
    #dbg_value(ptr %0, !5452, !DIExpression(), !5455)
  %2 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5456
    #dbg_value(ptr addrspace(271) %2, !5453, !DIExpression(), !5455)
    #dbg_value(i32 0, !5454, !DIExpression(), !5455)
  %3 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #12, !dbg !5457
  %4 = and i32 %3, 2097152, !dbg !5459
  %5 = icmp eq i32 %4, 0, !dbg !5460
  br i1 %5, label %17, label %6, !dbg !5461

6:                                                ; preds = %1
  %7 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef 121) #12, !dbg !5462
  %8 = icmp eq i32 %7, 0, !dbg !5464
    #dbg_value(i1 %8, !5454, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5455)
    #dbg_value(i32 poison, !5454, !DIExpression(), !5455)
  br i1 %8, label %17, label %9, !dbg !5465

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2624, !dbg !5467
  %11 = load i64, ptr addrspace(271) %10, align 4, !dbg !5470
  %12 = and i64 %11, 130, !dbg !5471
  %13 = icmp eq i64 %12, 130, !dbg !5472
  br i1 %13, label %25, label %14, !dbg !5473

14:                                               ; preds = %9
  %15 = trunc i64 %11 to i32, !dbg !5473
  %16 = or i32 %15, 128, !dbg !5474
  store i32 %16, ptr addrspace(271) %10, align 4, !dbg !5476
  br label %25, !dbg !5477

17:                                               ; preds = %1, %6
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 2624, !dbg !5478
  %19 = load i64, ptr addrspace(271) %18, align 4, !dbg !5481
  %20 = and i64 %19, 130, !dbg !5482
  %21 = icmp eq i64 %20, 130, !dbg !5483
  br i1 %21, label %22, label %25, !dbg !5484

22:                                               ; preds = %17
  %23 = trunc i64 %19 to i32, !dbg !5484
  %24 = and i32 %23, -129, !dbg !5485
  store i32 %24, ptr addrspace(271) %18, align 4, !dbg !5487
  br label %25, !dbg !5488

25:                                               ; preds = %17, %22, %9, %14
  ret void, !dbg !5489
}

; Function Attrs: noimplicitfloat
declare dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_FireKiBlast(ptr noundef %0) local_unnamed_addr #0 !dbg !5490 {
  %2 = alloca %struct.FxHitArg2, align 4, !DIAssignID !5517
    #dbg_assign(i1 poison, !5493, !DIExpression(), !5517, ptr %2, !DIExpression(), !5518)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !5519
    #dbg_assign(i1 poison, !5494, !DIExpression(), !5519, ptr %3, !DIExpression(), !5518)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !5520
    #dbg_assign(i1 poison, !5495, !DIExpression(), !5520, ptr %4, !DIExpression(), !5518)
  %5 = alloca %struct.FxHitArg2, align 4
  %6 = alloca %struct.FxHitArg2, align 4
  %7 = alloca %struct.FxHitArg2, align 4
    #dbg_value(ptr %0, !5492, !DIExpression(), !5518)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !5521
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !5522
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !5523
  %8 = tail call ptr addrspace(271) @BtlChar_GetObj(ptr noundef %0) #12, !dbg !5524
    #dbg_value(ptr addrspace(271) %8, !5497, !DIExpression(), !5518)
  %9 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 4) #12, !dbg !5525
  %10 = icmp eq i32 %9, 0, !dbg !5526
  br i1 %10, label %153, label %11, !dbg !5527

11:                                               ; preds = %1
  %12 = tail call i32 @BtlKiBlast_GetUnk31(ptr noundef %0) #12, !dbg !5528
    #dbg_value(i32 %12, !5498, !DIExpression(), !5518)
  %13 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !5529
  %14 = tail call i32 @BtlObjAnim_GetEventArg(ptr noundef %13, i64 noundef 4) #12, !dbg !5530
  %15 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %14) #12, !dbg !5531
    #dbg_value(i32 %15, !5496, !DIExpression(), !5518)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !5532
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %16) #12, !dbg !5533
  %17 = call i32 @BtlKiBlast_GetHits(ptr noundef %0) #12, !dbg !5534
    #dbg_value(i32 %17, !5499, !DIExpression(), !5518)
    #dbg_value(i32 poison, !5499, !DIExpression(), !5518)
  %18 = trunc i32 %15 to i16, !dbg !5535
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !5536
  store i16 %18, ptr %19, align 4, !dbg !5537, !DIAssignID !5538
    #dbg_assign(i16 %18, !5493, !DIExpression(DW_OP_LLVM_fragment, 160, 16), !5538, ptr %19, !DIExpression(), !5518)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !5539
  %21 = load i32, ptr %20, align 4, !dbg !5540
  %22 = trunc i32 %21 to i16, !dbg !5541
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 18, !dbg !5542
  store i16 %22, ptr %23, align 2, !dbg !5543, !DIAssignID !5544
    #dbg_assign(i16 %22, !5493, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !5544, ptr %23, !DIExpression(), !5518)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !5545
  store i16 %22, ptr %24, align 4, !dbg !5546, !DIAssignID !5547
    #dbg_assign(i16 %22, !5493, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !5547, ptr %24, !DIExpression(), !5518)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 2596, !dbg !5548
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !5549
  %27 = trunc i32 %26 to i16, !dbg !5550
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 22, !dbg !5551
  store i16 %27, ptr %28, align 2, !dbg !5552, !DIAssignID !5553
    #dbg_assign(i16 %27, !5493, !DIExpression(DW_OP_LLVM_fragment, 176, 16), !5553, ptr %28, !DIExpression(), !5518)
  %29 = call i32 @BtlKiBlast_GetType(ptr noundef %0) #12, !dbg !5554
  %30 = trunc i32 %29 to i8, !dbg !5555
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 26, !dbg !5556
  store i8 %30, ptr %31, align 2, !dbg !5557, !DIAssignID !5558
    #dbg_assign(i8 %30, !5493, !DIExpression(DW_OP_LLVM_fragment, 208, 8), !5558, ptr %31, !DIExpression(), !5518)
  %32 = call i32 @BtlKiBlast_GetUnk3(ptr noundef %0) #12, !dbg !5559
  %33 = trunc i32 %32 to i8, !dbg !5560
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 27, !dbg !5561
  store i8 %33, ptr %34, align 1, !dbg !5562, !DIAssignID !5563
    #dbg_assign(i8 %33, !5493, !DIExpression(DW_OP_LLVM_fragment, 216, 8), !5563, ptr %34, !DIExpression(), !5518)
  %35 = call i32 @BtlKiBlast_GetCurrentKind(ptr noundef %0) #12, !dbg !5564
  %36 = trunc i32 %35 to i16, !dbg !5565
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !5566
  store i16 %36, ptr %37, align 4, !dbg !5567, !DIAssignID !5568
    #dbg_assign(i16 %36, !5493, !DIExpression(DW_OP_LLVM_fragment, 192, 16), !5568, ptr %37, !DIExpression(), !5518)
  %38 = call i32 @BtlKiBlast_GetFrames(ptr noundef %0) #12, !dbg !5569
  %39 = trunc i32 %38 to i16, !dbg !5570
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !5571
  store i16 %39, ptr %40, align 4, !dbg !5572, !DIAssignID !5573
    #dbg_assign(i16 %39, !5493, !DIExpression(DW_OP_LLVM_fragment, 224, 16), !5573, ptr %40, !DIExpression(), !5518)
  %41 = call float @BtlKiBlast_GetSpeed(ptr noundef %0) #12, !dbg !5574
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !5575
  store float %41, ptr %42, align 4, !dbg !5576, !DIAssignID !5577
    #dbg_assign(float %41, !5493, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5577, ptr %42, !DIExpression(), !5518)
  %43 = call float @BtlKiBlast_GetTurnRate(ptr noundef %0) #12, !dbg !5578
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !5579
  store float %43, ptr %44, align 4, !dbg !5580, !DIAssignID !5581
    #dbg_assign(float %43, !5493, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5581, ptr %44, !DIExpression(), !5518)
  %45 = call float @BtlKiBlast_GetUnk28(ptr noundef %0) #12, !dbg !5582
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !5583
  store float %45, ptr %46, align 4, !dbg !5584, !DIAssignID !5585
    #dbg_assign(float %45, !5493, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !5585, ptr %46, !DIExpression(), !5518)
  %47 = call float @BtlKiBlast_GetUnk2C(ptr noundef %0) #12, !dbg !5586
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !5587
  store float %47, ptr %48, align 4, !dbg !5588, !DIAssignID !5589
    #dbg_assign(float %47, !5493, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !5589, ptr %48, !DIExpression(), !5518)
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !5590
  store i32 1, ptr %49, align 4, !dbg !5591, !DIAssignID !5592
    #dbg_assign(i32 1, !5493, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !5592, ptr %49, !DIExpression(), !5518)
  %50 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !5593
  store i32 1, ptr %50, align 4, !dbg !5594, !DIAssignID !5595
    #dbg_assign(i32 1, !5493, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !5595, ptr %50, !DIExpression(), !5518)
  %51 = call i32 @BtlKiBlast_GetFlags(ptr noundef %0) #12, !dbg !5596
  %52 = lshr i32 %51, 5, !dbg !5597
  %53 = and i32 %52, 1, !dbg !5598
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !5599
  store i32 %53, ptr %54, align 4, !dbg !5600, !DIAssignID !5601
    #dbg_assign(i32 %53, !5493, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !5601, ptr %54, !DIExpression(), !5518)
  %55 = call i32 @BtlObjAnim_QueryEvent(ptr noundef %13, i64 noundef 4, i32 noundef 0, i32 noundef 3) #12, !dbg !5602
  %56 = trunc i32 %55 to i8, !dbg !5603
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 65, !dbg !5604
  store i8 %56, ptr %57, align 1, !dbg !5605, !DIAssignID !5606
    #dbg_assign(i8 %56, !5493, !DIExpression(DW_OP_LLVM_fragment, 520, 8), !5606, ptr %57, !DIExpression(), !5518)
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !5607
  %59 = add i16 %36, -1, !dbg !5609
  %60 = icmp ult i16 %59, 11, !dbg !5609
  br i1 %60, label %61, label %65, !dbg !5609

61:                                               ; preds = %11
  %62 = zext nneg i16 %59 to i64, !dbg !5609
  %63 = getelementptr inbounds nuw i32, ptr @switch.table.BtlFx_FireKiBlast, i64 %62, !dbg !5609
  %64 = load i32, ptr %63, align 4, !dbg !5609
  br label %65, !dbg !5609

65:                                               ; preds = %11, %61
  %66 = phi i32 [ %64, %61 ], [ 0, %11 ]
  store i32 %66, ptr %58, align 4, !dbg !5607, !DIAssignID !5610
  %67 = call i32 @BtlChar_TestMemberUnk70(ptr noundef nonnull %0) #12, !dbg !5611
  %68 = icmp eq i32 %67, 0, !dbg !5613
  br i1 %68, label %73, label %69, !dbg !5614

69:                                               ; preds = %65
  switch i16 %36, label %70 [
    i16 0, label %71
    i16 4, label %71
    i16 8, label %71
  ], !dbg !5615

70:                                               ; preds = %69
    #dbg_assign(i8 1, !5493, !DIExpression(DW_OP_LLVM_fragment, 208, 8), !5617, ptr %31, !DIExpression(), !5518)
  br label %71, !dbg !5618

71:                                               ; preds = %69, %69, %69, %70
  %72 = phi i8 [ 1, %70 ], [ 0, %69 ], [ 0, %69 ], [ 0, %69 ]
  store i8 %72, ptr %31, align 2, !dbg !5620, !DIAssignID !5617
  br label %73

73:                                               ; preds = %71, %65
    #dbg_value(i32 0, !5500, !DIExpression(), !5518)
  %74 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %75 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %76 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %77 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %79 = addrspacecast ptr %2 to ptr addrspace(271)
  %80 = call i32 @llvm.smax.i32(i32 %17, i32 1), !dbg !5621
  br label %81, !dbg !5621

81:                                               ; preds = %73, %141
  %82 = phi i32 [ 0, %73 ], [ %142, %141 ]
    #dbg_value(i32 %82, !5500, !DIExpression(), !5518)
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %3) #12, !dbg !5622
  switch i32 %12, label %134 [
    i32 6, label %106
    i32 0, label %83
    i32 2, label %106
    i32 3, label %106
    i32 4, label %106
    i32 5, label %106
  ], !dbg !5623

83:                                               ; preds = %81
  %84 = call float @BtlAct_GetHeight(ptr noundef nonnull %0) #12, !dbg !5624
    #dbg_value(float %84, !5501, !DIExpression(), !5518)
  %85 = load i32, ptr %20, align 4, !dbg !5625
  %86 = call float @BtlCharApi_GetHeight(i32 noundef %85) #12, !dbg !5627
  %87 = fmul float %86, 3.000000e+00, !dbg !5628
  %88 = fcmp olt float %87, %84, !dbg !5629
  %89 = call float @BtlChar_RandF() #12, !dbg !5630
  %90 = fadd float %89, -5.000000e-01, !dbg !5630
  %91 = fmul float %90, 0x3FD9999980000000, !dbg !5630
  %92 = load float, ptr %2, align 4, !dbg !5630
  %93 = fadd float %92, %91, !dbg !5630
  store float %93, ptr %2, align 4, !dbg !5630, !DIAssignID !5631
    #dbg_assign(float %93, !5493, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5631, ptr %2, !DIExpression(), !5518)
    #dbg_assign(float %93, !5493, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5631, ptr %2, !DIExpression(), !5518)
  %94 = call float @BtlChar_RandF() #12, !dbg !5630
  %95 = load float, ptr %74, align 4, !dbg !5630
    #dbg_assign(float %100, !5493, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5632, ptr %74, !DIExpression(), !5518)
    #dbg_assign(float %100, !5493, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5632, ptr %74, !DIExpression(), !5518)
  %96 = select i1 %88, float -5.000000e-01, float -1.000000e+00
  %97 = select i1 %88, float 0x3FD9999980000000, float 0x3FC9999980000000
  %98 = fadd float %94, %96, !dbg !5630
  %99 = fmul float %98, %97, !dbg !5630
  %100 = fadd float %95, %99, !dbg !5630
  store float %100, ptr %74, align 4, !dbg !5630, !DIAssignID !5632
  %101 = call float @BtlChar_RandF() #12, !dbg !5633
  %102 = fadd float %101, -5.000000e-01, !dbg !5634
  %103 = fmul float %102, 0x3FD9999980000000, !dbg !5635
  %104 = load float, ptr %75, align 4, !dbg !5636
  %105 = fadd float %104, %103, !dbg !5637
  store float %105, ptr %75, align 4, !dbg !5638, !DIAssignID !5639
    #dbg_assign(float %105, !5493, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5639, ptr %75, !DIExpression(), !5518)
  br label %134, !dbg !5640

106:                                              ; preds = %81, %81, %81, %81, %81
  %107 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 5) #12, !dbg !5641
  %108 = icmp eq i32 %107, 0, !dbg !5642
  br i1 %108, label %134, label %109, !dbg !5643

109:                                              ; preds = %106
  %110 = call float @BtlOpp_GetDistance(ptr noundef nonnull %0) #12, !dbg !5644
  %111 = fmul float %110, 0x3FE9999980000000, !dbg !5645
  %112 = load float, ptr %42, align 4, !dbg !5646
  %113 = fdiv float %111, %112, !dbg !5647
  %114 = load float, ptr %44, align 4, !dbg !5648
  %115 = fmul float %113, %114, !dbg !5649
    #dbg_value(float %115, !5502, !DIExpression(), !5650)
  %116 = fmul float %115, 5.000000e-01, !dbg !5651
    #dbg_value(float %116, !5502, !DIExpression(), !5650)
  %117 = fcmp ogt float %116, 7.500000e-01, !dbg !5652
  %118 = select i1 %117, float 7.500000e-01, float %116, !dbg !5654
    #dbg_value(float %118, !5502, !DIExpression(), !5650)
  %119 = fcmp olt float %118, 0x3FC9999980000000, !dbg !5655
  %120 = select i1 %119, float 0x3FC9999980000000, float %118, !dbg !5657
    #dbg_value(float %120, !5502, !DIExpression(), !5650)
  switch i32 %12, label %133 [
    i32 2, label %121
    i32 3, label %128
    i32 4, label %131
    i32 6, label %125
  ], !dbg !5658

121:                                              ; preds = %109
  %122 = load float, ptr %76, align 4, !dbg !5659
  store float %122, ptr %4, align 4, !dbg !5661, !DIAssignID !5662
    #dbg_assign(float %122, !5495, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5662, ptr %4, !DIExpression(), !5518)
  store float 0.000000e+00, ptr %77, align 4, !dbg !5663, !DIAssignID !5664
    #dbg_assign(float 0.000000e+00, !5495, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5664, ptr %77, !DIExpression(), !5518)
  %123 = load float, ptr %3, align 4, !dbg !5665
  %124 = fneg float %123, !dbg !5666
  store float %124, ptr %78, align 4, !dbg !5667, !DIAssignID !5668
    #dbg_assign(float %124, !5495, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5668, ptr %78, !DIExpression(), !5518)
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #12, !dbg !5669
  call void @Vec3_RotateAxis(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %4, float noundef %120) #12, !dbg !5670
  br label %134, !dbg !5671

125:                                              ; preds = %109
  %126 = call i32 @BtlObj_GetNodeSide(i32 noundef %15) #12, !dbg !5672
  %127 = icmp eq i32 %126, 0, !dbg !5674
    #dbg_value(i1 %127, !5510, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5675)
  br i1 %127, label %131, label %133, !dbg !5676

128:                                              ; preds = %109
  %129 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 141) #12, !dbg !5678
  %130 = icmp eq i32 %129, 0, !dbg !5679
    #dbg_value(i1 %130, !5510, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5675)
  call void @BtlChar_ToggleHeldFlag(ptr noundef nonnull %0, i32 noundef 141) #12, !dbg !5680
  br i1 %130, label %133, label %131, !dbg !5681

131:                                              ; preds = %125, %109, %128
  %132 = fneg float %120, !dbg !5682
  call void @Vec3_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %132) #12, !dbg !5684
  br label %134, !dbg !5685

133:                                              ; preds = %125, %109, %128
  call void @Vec3_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %120) #12, !dbg !5686
  br label %134

134:                                              ; preds = %121, %133, %131, %106, %81, %83
  %135 = load i8, ptr %31, align 2, !dbg !5688
  switch i8 %135, label %140 [
    i8 5, label %136
    i8 4, label %137
    i8 2, label %138
    i8 3, label %139
  ], !dbg !5690

136:                                              ; preds = %134
  call void @EftDisc_SpawnFromNode(ptr noundef nonnull %2) #12, !dbg !5691
  br label %141, !dbg !5693

137:                                              ; preds = %134
  call void @EftDisc_Throw(ptr noundef nonnull %2) #12, !dbg !5694
  br label %141, !dbg !5697

138:                                              ; preds = %134
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !5698
  %p32fix.56 = addrspacecast ptr addrspace(271) %79 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(80) %5, ptr noundef align 4 dereferenceable(80) %p32fix.56, i64 80, i1 false), !dbg !5698
  call void @EftKiObj_Create(ptr dead_on_return noundef nonnull %5) #12, !dbg !5698
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !5698
  br label %141, !dbg !5701

139:                                              ; preds = %134
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !5702
  %p32fix.57 = addrspacecast ptr addrspace(271) %79 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(80) %6, ptr noundef align 4 dereferenceable(80) %p32fix.57, i64 80, i1 false), !dbg !5702
  call void @EftKiBomb_Fire(ptr dead_on_return noundef nonnull %6) #12, !dbg !5702
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !5702
  br label %141, !dbg !5705

140:                                              ; preds = %134
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !5706
  %p32fix.58 = addrspacecast ptr addrspace(271) %79 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(80) %7, ptr noundef align 4 dereferenceable(80) %p32fix.58, i64 80, i1 false), !dbg !5706
  call void @EftKiBlast_Fire(ptr dead_on_return noundef nonnull %7) #12, !dbg !5706
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !5706
  br label %141

141:                                              ; preds = %136, %138, %140, %139, %137
  %142 = add nuw nsw i32 %82, 1, !dbg !5708
    #dbg_value(i32 %142, !5500, !DIExpression(), !5518)
  %143 = icmp eq i32 %142, %80, !dbg !5709
  br i1 %143, label %144, label %81, !dbg !5710, !llvm.loop !5711

144:                                              ; preds = %141
  %145 = load i8, ptr %31, align 2, !dbg !5714
  %146 = and i8 %145, -2, !dbg !5715
  %147 = icmp eq i8 %146, 2, !dbg !5715
  br i1 %147, label %151, label %148, !dbg !5715

148:                                              ; preds = %144
  %149 = call i32 @BtlChar_FrameMod(i32 noundef 2) #12, !dbg !5716
  %150 = add nsw i32 %149, 15, !dbg !5717
    #dbg_value(i32 %150, !5513, !DIExpression(), !5718)
    #dbg_value(ptr %0, !5516, !DIExpression(), !5718)
  br label %151, !dbg !5719

151:                                              ; preds = %144, %148
  %152 = phi i32 [ %150, %148 ], [ 1, %144 ]
  call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %152) #12, !dbg !5720
  call void @BtlChar_SetSmallVibration(ptr noundef nonnull %0, float noundef 0x3FB9999980000000) #12, !dbg !5721
  br label %153, !dbg !5722

153:                                              ; preds = %151, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !5723
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !5723
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !5723
  ret void, !dbg !5724
}

; Function Attrs: noimplicitfloat
declare dso_local i32 @BtlAnim_TestAttr(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5725 dso_local i32 @BtlKiBlast_GetUnk31(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5726 dso_local i32 @BtlObjAnim_GetEventArg(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5729 dso_local i32 @BtlKiBlast_GetHits(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5730 dso_local i32 @BtlKiBlast_GetCurrentKind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5731 dso_local i32 @BtlKiBlast_GetFrames(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5732 dso_local float @BtlKiBlast_GetSpeed(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5735 dso_local float @BtlKiBlast_GetTurnRate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5736 dso_local float @BtlKiBlast_GetUnk28(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5737 dso_local float @BtlKiBlast_GetUnk2C(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5738 dso_local i32 @BtlKiBlast_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5739 dso_local float @BtlAct_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5740 dso_local float @BtlChar_RandF() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5743 dso_local float @BtlOpp_GetDistance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5744 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5745 dso_local void @Vec3_RotateAxis(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5746 dso_local void @BtlChar_ToggleHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5747 dso_local void @Vec3_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5748 dso_local void @EftDisc_SpawnFromNode(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5752 dso_local void @EftDisc_Throw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5753 dso_local void @EftKiObj_Create(ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5756 dso_local void @EftKiBomb_Fire(ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5757 dso_local void @EftKiBlast_Fire(ptr dead_on_return noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5758 dso_local void @BtlChar_SetSmallVibration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryChargeSpark(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5761 {
  %3 = alloca %struct.FxHitArg, align 4, !DIAssignID !5769
    #dbg_assign(i1 poison, !5766, !DIExpression(), !5769, ptr %3, !DIExpression(), !5770)
    #dbg_value(i32 %0, !5763, !DIExpression(), !5770)
    #dbg_value(i32 %1, !5764, !DIExpression(), !5770)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !5771
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !5772
    #dbg_value(ptr addrspace(271) %5, !5765, !DIExpression(), !5770)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !5773
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !5774
  br i1 %6, label %26, label %7, !dbg !5776

7:                                                ; preds = %2
  %8 = icmp eq i32 %1, 0, !dbg !5777
  br i1 %8, label %9, label %13, !dbg !5779

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !5780
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !5780
  %12 = tail call i32 @EftBlastCharge_Stop(i32 noundef %11) #12, !dbg !5782
  br label %26, !dbg !5783

13:                                               ; preds = %7
  %14 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 32) #12, !dbg !5784
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !5785
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !5786
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !5787
  store i32 %16, ptr %17, align 4, !dbg !5788, !DIAssignID !5789
    #dbg_assign(i32 %16, !5766, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !5789, ptr %17, !DIExpression(), !5770)
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !5790
  store i32 31, ptr %18, align 4, !dbg !5791, !DIAssignID !5792
    #dbg_assign(i32 31, !5766, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !5792, ptr %18, !DIExpression(), !5770)
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !5793
  store float 1.000000e+00, ptr %19, align 4, !dbg !5794, !DIAssignID !5795
    #dbg_assign(float 1.000000e+00, !5766, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5795, ptr %19, !DIExpression(), !5770)
  %20 = call i32 @BtlKiBlast_GetUnk3(ptr noundef %4) #12, !dbg !5796
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !5797
  store i32 %20, ptr %21, align 4, !dbg !5798, !DIAssignID !5799
    #dbg_assign(i32 %20, !5766, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5799, ptr %21, !DIExpression(), !5770)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !5800
  store float 1.000000e+00, ptr %22, align 4, !dbg !5801, !DIAssignID !5802
    #dbg_assign(float 1.000000e+00, !5766, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !5802, ptr %22, !DIExpression(), !5770)
  %23 = call i32 @EftBlastCharge_Start(ptr noundef nonnull %3) #12, !dbg !5803
    #dbg_value(i32 %23, !5767, !DIExpression(), !5804)
  %24 = load i32, ptr addrspace(271) %15, align 4, !dbg !5805
  %25 = load i32, ptr %18, align 4, !dbg !5806
  call void @Port_Dbg3(ptr noundef nonnull @.str.12, i32 noundef %0, i32 noundef %24, i32 noundef %25, i32 noundef %23) #12, !dbg !5807
  br label %26, !dbg !5808

26:                                               ; preds = %2, %13, %9
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !5808
  ret void, !dbg !5809
}

; Function Attrs: noimplicitfloat
declare !dbg !5810 dso_local i32 @EftBlastCharge_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryPiercingBlood(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !5811 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !5825
    #dbg_assign(i1 poison, !5817, !DIExpression(), !5825, ptr %3, !DIExpression(), !5826)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !5827
    #dbg_assign(i1 poison, !5818, !DIExpression(), !5827, ptr %4, !DIExpression(), !5826)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !5828
    #dbg_assign(i1 poison, !5819, !DIExpression(), !5828, ptr %5, !DIExpression(), !5826)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !5829
    #dbg_assign(i1 poison, !5820, !DIExpression(), !5829, ptr %6, !DIExpression(), !5826)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !5830
    #dbg_assign(i1 poison, !5821, !DIExpression(), !5830, ptr %7, !DIExpression(), !5826)
    #dbg_value(i32 %0, !5813, !DIExpression(), !5826)
    #dbg_value(i32 %1, !5814, !DIExpression(), !5826)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !5831
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !5831
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !5831
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !5831
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !5831
  %8 = tail call i32 @Port_Fx_Enabled() #12, !dbg !5832
  %9 = icmp eq i32 %8, 0, !dbg !5834
  br i1 %9, label %87, label %10, !dbg !5835

10:                                               ; preds = %2
  %11 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !5836
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !5837
    #dbg_value(ptr addrspace(271) %12, !5815, !DIExpression(), !5826)
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !5838
  br i1 %13, label %87, label %14, !dbg !5839

14:                                               ; preds = %10
  %15 = tail call ptr @BtlChar_Get(i32 noundef %1) #12, !dbg !5840
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !5841
    #dbg_value(ptr addrspace(271) %16, !5816, !DIExpression(), !5826)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !5842
  br i1 %17, label %87, label %18, !dbg !5843

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !5844
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !5844
  %21 = tail call i32 @Port_StoryVisualObjectId(i32 noundef %0, i32 noundef %20) #12, !dbg !5845
    #dbg_value(i32 %21, !5824, !DIExpression(), !5826)
  %22 = load i32, ptr addrspace(271) %19, align 4, !dbg !5846
  %23 = tail call float @BtlCharApi_GetHeight(i32 noundef %22) #12, !dbg !5847
    #dbg_value(float %23, !5822, !DIExpression(), !5826)
  call void @BtlCharApi_GetNodePos(i32 noundef %21, i32 noundef 3, ptr noundef nonnull %3) #12, !dbg !5848
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !5849
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !5849
  call void @BtlCharApi_GetNodePos(i32 noundef %25, i32 noundef 3, ptr noundef nonnull %4) #12, !dbg !5850
  %26 = load float, ptr %3, align 4, !dbg !5851
  %27 = load float, ptr %4, align 4, !dbg !5852
  %28 = fsub float %26, %27, !dbg !5853
    #dbg_assign(float %28, !5819, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5854, ptr %5, !DIExpression(), !5826)
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !5855
  %30 = load float, ptr %29, align 4, !dbg !5855
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !5856
  %32 = load float, ptr %31, align 4, !dbg !5856
  %33 = fsub float %30, %32, !dbg !5857
    #dbg_assign(float %33, !5819, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5858, ptr %48, !DIExpression(), !5826)
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !5859
  %35 = load float, ptr %34, align 4, !dbg !5859
  %36 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !5860
  %37 = load float, ptr %36, align 4, !dbg !5860
  %38 = fsub float %35, %37, !dbg !5861
    #dbg_assign(float %38, !5819, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5862, ptr %47, !DIExpression(), !5826)
  %39 = fmul float %28, %28, !dbg !5863
  %40 = fmul float %33, %33, !dbg !5864
  %41 = fadd float %39, %40, !dbg !5865
  %42 = fmul float %38, %38, !dbg !5866
  %43 = fadd float %41, %42, !dbg !5867
  %44 = call float @Port_sqrtf(float noundef %43) #12, !dbg !5868
    #dbg_value(float %44, !5823, !DIExpression(), !5826)
  %45 = fcmp olt float %44, 0x3F50624DC0000000, !dbg !5869
  br i1 %45, label %87, label %46, !dbg !5871

46:                                               ; preds = %18
  %47 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !5872
  %48 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !5873
  %49 = fdiv float %28, %44, !dbg !5874
  store float %49, ptr %5, align 4, !dbg !5875, !DIAssignID !5876
    #dbg_assign(float %49, !5819, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5876, ptr %5, !DIExpression(), !5826)
  %50 = fdiv float %33, %44, !dbg !5877
  store float %50, ptr %48, align 4, !dbg !5878, !DIAssignID !5879
    #dbg_assign(float %50, !5819, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5879, ptr %48, !DIExpression(), !5826)
  %51 = fdiv float %38, %44, !dbg !5880
  store float %51, ptr %47, align 4, !dbg !5881, !DIAssignID !5882
    #dbg_assign(float %51, !5819, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5882, ptr %47, !DIExpression(), !5826)
  %52 = load i32, ptr addrspace(271) %19, align 4, !dbg !5883
  %53 = call float @BtlCharApi_GetGroundY(i32 noundef %52) #12, !dbg !5884
  %54 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !5885
  store float %53, ptr %54, align 4, !dbg !5886, !DIAssignID !5887
    #dbg_assign(float %53, !5819, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !5887, ptr %54, !DIExpression(), !5826)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %7, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !5888, !DIAssignID !5889
    #dbg_assign(i1 poison, !5821, !DIExpression(), !5889, ptr %7, !DIExpression(), !5826)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %6, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !5890, !DIAssignID !5891
    #dbg_assign(i1 poison, !5820, !DIExpression(), !5891, ptr %6, !DIExpression(), !5826)
  %55 = fmul float %23, %49, !dbg !5892
  %56 = fmul float %55, 0x3FBEB851E0000000, !dbg !5893
  %57 = load float, ptr %6, align 4, !dbg !5894
  %58 = fsub float %57, %56, !dbg !5895
  store float %58, ptr %6, align 4, !dbg !5896, !DIAssignID !5897
    #dbg_assign(float %58, !5820, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5897, ptr %6, !DIExpression(), !5826)
  %59 = fmul float %23, %50, !dbg !5898
  %60 = fmul float %59, 0x3FBEB851E0000000, !dbg !5899
  %61 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !5900
  %62 = load float, ptr %61, align 4, !dbg !5901
  %63 = fsub float %62, %60, !dbg !5902
  store float %63, ptr %61, align 4, !dbg !5903, !DIAssignID !5904
    #dbg_assign(float %63, !5820, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5904, ptr %61, !DIExpression(), !5826)
  %64 = fmul float %23, %51, !dbg !5905
  %65 = fmul float %64, 0x3FBEB851E0000000, !dbg !5906
  %66 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !5907
  %67 = load float, ptr %66, align 4, !dbg !5908
  %68 = fsub float %67, %65, !dbg !5909
  store float %68, ptr %66, align 4, !dbg !5910, !DIAssignID !5911
    #dbg_assign(float %68, !5820, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5911, ptr %66, !DIExpression(), !5826)
  %69 = load float, ptr %7, align 4, !dbg !5912
  %70 = fadd float %56, %69, !dbg !5913
  store float %70, ptr %7, align 4, !dbg !5914, !DIAssignID !5915
    #dbg_assign(float %70, !5821, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5915, ptr %7, !DIExpression(), !5826)
  %71 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !5916
  %72 = load float, ptr %71, align 4, !dbg !5917
  %73 = fadd float %60, %72, !dbg !5918
  store float %73, ptr %71, align 4, !dbg !5919, !DIAssignID !5920
    #dbg_assign(float %73, !5821, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5920, ptr %71, !DIExpression(), !5826)
  %74 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !5921
  %75 = load float, ptr %74, align 4, !dbg !5922
  %76 = fadd float %65, %75, !dbg !5923
  store float %76, ptr %74, align 4, !dbg !5924, !DIAssignID !5925
    #dbg_assign(float %76, !5821, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5925, ptr %74, !DIExpression(), !5826)
  %77 = fmul float %23, 1.400000e+02, !dbg !5926
  %78 = fptosi float %77 to i32, !dbg !5927
  call void @Port_Fx_WorldSpit(ptr noundef nonnull %7, ptr noundef nonnull %5, i32 noundef %78) #12, !dbg !5928
  %79 = load float, ptr %5, align 4, !dbg !5929
  %80 = fneg float %79, !dbg !5930
  store float %80, ptr %5, align 4, !dbg !5931, !DIAssignID !5932
    #dbg_assign(float %80, !5819, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !5932, ptr %5, !DIExpression(), !5826)
  %81 = load float, ptr %48, align 4, !dbg !5933
  %82 = fneg float %81, !dbg !5934
  store float %82, ptr %48, align 4, !dbg !5935, !DIAssignID !5936
    #dbg_assign(float %82, !5819, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !5936, ptr %48, !DIExpression(), !5826)
  %83 = load float, ptr %47, align 4, !dbg !5937
  %84 = fneg float %83, !dbg !5938
  store float %84, ptr %47, align 4, !dbg !5939, !DIAssignID !5940
    #dbg_assign(float %84, !5819, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !5940, ptr %47, !DIExpression(), !5826)
  %85 = fmul float %23, 1.000000e+02, !dbg !5941
  %86 = fptosi float %85 to i32, !dbg !5942
  call void @Port_Fx_WorldSpit(ptr noundef nonnull %6, ptr noundef nonnull %5, i32 noundef %86) #12, !dbg !5943
  br label %87, !dbg !5944

87:                                               ; preds = %18, %2, %10, %14, %46
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !5944
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !5944
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !5944
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !5944
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !5944
  ret void, !dbg !5945
}

; Function Attrs: noimplicitfloat
declare !dbg !5946 dso_local void @Port_Fx_WorldSpit(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryGuardImpact(i32 noundef %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #0 !dbg !5947 {
  %3 = alloca %struct.FxPosArg, align 4, !DIAssignID !5955
    #dbg_assign(i1 poison, !5954, !DIExpression(), !5955, ptr %3, !DIExpression(), !5956)
    #dbg_value(i32 %0, !5951, !DIExpression(), !5956)
    #dbg_value(ptr %1, !5952, !DIExpression(), !5956)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !5957
  %4 = icmp ult i32 %0, 16, !dbg !5958
  %5 = icmp ne ptr %1, null
  %6 = and i1 %4, %5, !dbg !5958
  br i1 %6, label %7, label %18, !dbg !5958

7:                                                ; preds = %2
  %8 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !5960
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !5961
    #dbg_value(ptr addrspace(271) %9, !5953, !DIExpression(), !5956)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !5962
  br i1 %10, label %18, label %11, !dbg !5963

11:                                               ; preds = %7
  %12 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 48) #12, !dbg !5964
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !5965
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !5966
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !5967
  store i32 %14, ptr %15, align 4, !dbg !5968, !DIAssignID !5969
    #dbg_assign(i32 %14, !5954, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !5969, ptr %15, !DIExpression(), !5956)
  %16 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !5970
  store i32 9, ptr %16, align 4, !dbg !5971, !DIAssignID !5972
    #dbg_assign(i32 9, !5954, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !5972, ptr %16, !DIExpression(), !5956)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 16, i1 false), !dbg !5973, !DIAssignID !5974
    #dbg_assign(i1 poison, !5954, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !5974, ptr %3, !DIExpression(), !5956)
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !5975
  store float 1.000000e+00, ptr %17, align 4, !dbg !5976, !DIAssignID !5977
    #dbg_assign(float 1.000000e+00, !5954, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !5977, ptr %17, !DIExpression(), !5956)
  call void @EftImpact_SpawnHitScaled(ptr noundef nonnull %3, float noundef 0x3FD1EB8500000000) #12, !dbg !5978
  br label %18, !dbg !5979

18:                                               ; preds = %2, %7, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !5979
  ret void, !dbg !5980
}

; Function Attrs: noimplicitfloat
declare !dbg !5981 dso_local i32 @Port_BeamFixtureSlot() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5982 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5983 dso_local i32 @Port_BeamFixtureStock() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5984 dso_local i32 @Port_PowerArmorTier(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5985 dso_local i32 @BtlCtrl_UseTechnique(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5988 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5989 dso_local i32 @BtlAct_GetTechniqueAction(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5992 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5995 dso_local i32 @Port_Fx_Take(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5999 dso_local i32 @Port_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6002 dso_local i32 @BtlCharApi_GetRot(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6003 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6004 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6005 dso_local void @EftGndDust_SpawnImpact(i32 noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #10 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!676, !677, !678, !679, !680, !681, !682}
!llvm.ident = !{!683}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 7, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/include/mod_big_beam_probe.inc", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 12)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!8 = distinct !DIGlobalVariable(name: "sBeamProbe", scope: !9, file: !2, line: 4, type: !12, isLocal: true, isDefinition: true)
!9 = distinct !DICompileUnit(language: DW_LANG_C89, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !404, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/src/src/battle/btl_char_fx.c", directory: "/src")
!11 = !{!12, !13, !14, !17, !18, !28, !84, !113, !126, !129, !196, !53, !208, !211, !234, !348, !356, !360, !363, !366, !369, !373, !402, !403, !44}
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !15, line: 18, baseType: !16)
!15 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !20, line: 13, baseType: !21)
!20 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !20, line: 8, size: 128, elements: !22)
!22 = !{!23, !25, !26, !27}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !21, file: !20, line: 9, baseType: !24, size: 32)
!24 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !21, file: !20, line: 10, baseType: !24, size: 32, offset: 32)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !21, file: !20, line: 11, baseType: !24, size: 32, offset: 64)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !21, file: !20, line: 12, baseType: !24, size: 32, offset: 96)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!29 = !DISubroutineType(types: !30)
!30 = !{!31, !32, !31}
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !15, line: 17, baseType: !12)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxChr", file: !34, line: 126, baseType: !35)
!34 = !DIFile(filename: "include/battle/btl_char_fx.h", directory: "/src")
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxChr", file: !34, line: 102, size: 39808, elements: !36)
!36 = !{!37, !38, !39, !40, !41, !47, !48, !52, !54, !58, !59, !63, !64, !68, !75, !76, !77, !78, !79, !80, !81, !82, !83}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !35, file: !34, line: 103, baseType: !31, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !35, file: !34, line: 104, baseType: !31, size: 32, offset: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !35, file: !34, line: 105, baseType: !31, size: 32, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !35, file: !34, line: 106, baseType: !31, size: 32, offset: 96)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !35, file: !34, line: 107, baseType: !42, size: 9248, offset: 128)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 9248, elements: !45)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !15, line: 14, baseType: !44)
!44 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!45 = !{!46}
!46 = !DISubrange(count: 1156)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "camTrace", scope: !35, file: !34, line: 108, baseType: !31, size: 32, offset: 9376)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk498", scope: !35, file: !34, line: 109, baseType: !49, size: 64, offset: 9408)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 64, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 8)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "camYaw", scope: !35, file: !34, line: 110, baseType: !53, size: 32, offset: 9472)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !15, line: 21, baseType: !24)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A4", scope: !35, file: !34, line: 111, baseType: !55, size: 18784, offset: 9504)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 18784, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 2348)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "hitPos", scope: !35, file: !34, line: 112, baseType: !19, size: 128, offset: 28288)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE0", scope: !35, file: !34, line: 113, baseType: !60, size: 128, offset: 28416)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 128, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 16)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "hitKind", scope: !35, file: !34, line: 114, baseType: !31, size: 32, offset: 28544)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unkDF4", scope: !35, file: !34, line: 115, baseType: !65, size: 10720, offset: 28576)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 10720, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 1340)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "partner", scope: !35, file: !34, line: 116, baseType: !69, size: 96, offset: 39296)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxPartner", file: !34, line: 99, baseType: !70)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxPartner", file: !34, line: 95, size: 96, elements: !71)
!71 = !{!72, !73, !74}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !70, file: !34, line: 96, baseType: !31, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !70, file: !34, line: 97, baseType: !31, size: 32, offset: 32)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !70, file: !34, line: 98, baseType: !31, size: 32, offset: 64)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk133C", scope: !35, file: !34, line: 117, baseType: !31, size: 32, offset: 39392)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !35, file: !34, line: 118, baseType: !53, size: 32, offset: 39424)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk1344", scope: !35, file: !34, line: 119, baseType: !31, size: 32, offset: 39456)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "charaFxOn", scope: !35, file: !34, line: 120, baseType: !31, size: 32, offset: 39488)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "trigger1E", scope: !35, file: !34, line: 121, baseType: !31, size: 32, offset: 39520)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "trigger1F", scope: !35, file: !34, line: 122, baseType: !31, size: 32, offset: 39552)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk1354", scope: !35, file: !34, line: 123, baseType: !31, size: 32, offset: 39584)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk1358", scope: !35, file: !34, line: 124, baseType: !49, size: 64, offset: 39616)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk1360", scope: !35, file: !34, line: 125, baseType: !19, size: 128, offset: 39680)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!85 = !DISubroutineType(types: !86)
!86 = !{!87, !32}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxPose", file: !34, line: 28, baseType: !89)
!89 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxPose", file: !34, line: 14, size: 1696, elements: !90)
!90 = !{!91, !92, !93, !97, !98, !102, !103, !104, !105, !106, !110, !111, !112}
!91 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !89, file: !34, line: 15, baseType: !19, size: 128)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !89, file: !34, line: 16, baseType: !19, size: 128, offset: 128)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !89, file: !34, line: 17, baseType: !94, size: 256, offset: 256)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 256, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !89, file: !34, line: 18, baseType: !19, size: 128, offset: 512)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !89, file: !34, line: 19, baseType: !99, size: 384, offset: 640)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 384, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 48)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !89, file: !34, line: 20, baseType: !19, size: 128, offset: 1024)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !89, file: !34, line: 21, baseType: !53, size: 32, offset: 1152)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !89, file: !34, line: 22, baseType: !53, size: 32, offset: 1184)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !89, file: !34, line: 23, baseType: !53, size: 32, offset: 1216)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !89, file: !34, line: 24, baseType: !107, size: 160, offset: 1248)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 160, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 20)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !89, file: !34, line: 25, baseType: !19, size: 128, offset: 1408)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unkC0", scope: !89, file: !34, line: 26, baseType: !19, size: 128, offset: 1536)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !89, file: !34, line: 27, baseType: !14, size: 32, offset: 1664)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 32)
!114 = !DISubroutineType(types: !115)
!115 = !{null, !116}
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 64)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxPosArg", file: !34, line: 136, baseType: !118)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxPosArg", file: !34, line: 129, size: 384, elements: !119)
!119 = !{!120, !121, !122, !123, !124, !125}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !118, file: !34, line: 130, baseType: !19, size: 128)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "pos2", scope: !118, file: !34, line: 131, baseType: !19, size: 128, offset: 128)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !118, file: !34, line: 132, baseType: !31, size: 32, offset: 256)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !118, file: !34, line: 133, baseType: !31, size: 32, offset: 288)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !118, file: !34, line: 134, baseType: !31, size: 32, offset: 320)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !118, file: !34, line: 135, baseType: !31, size: 32, offset: 352)
!126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 32)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !32, !31}
!129 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 32)
!130 = !DISubroutineType(types: !131)
!131 = !{!132, !32}
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 32)
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxObj", file: !34, line: 92, baseType: !134)
!134 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxObj", file: !34, line: 74, size: 25632, elements: !135)
!135 = !{!136, !138, !139, !140, !144, !151, !152, !153, !154, !155, !159, !163, !164, !168, !169, !173}
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !134, file: !34, line: 75, baseType: !137, size: 96)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 96, elements: !5)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !134, file: !34, line: 76, baseType: !31, size: 32, offset: 96)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !134, file: !34, line: 77, baseType: !31, size: 32, offset: 128)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !134, file: !34, line: 78, baseType: !141, size: 18496, offset: 160)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 18496, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 2312)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !134, file: !34, line: 79, baseType: !145, size: 32, offset: 18656)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !146, size: 32)
!146 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxObjAction", file: !34, line: 43, baseType: !147)
!147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxObjAction", file: !34, line: 40, size: 160, elements: !148)
!148 = !{!149, !150}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !147, file: !34, line: 41, baseType: !60, size: 128)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !147, file: !34, line: 42, baseType: !14, size: 32, offset: 128)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk920", scope: !134, file: !34, line: 80, baseType: !99, size: 384, offset: 18688)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !134, file: !34, line: 81, baseType: !19, size: 128, offset: 19072)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !134, file: !34, line: 82, baseType: !19, size: 128, offset: 19200)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk970", scope: !134, file: !34, line: 83, baseType: !99, size: 384, offset: 19328)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !134, file: !34, line: 84, baseType: !156, size: 512, offset: 19712)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 512, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 64)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk9E0", scope: !134, file: !34, line: 85, baseType: !160, size: 544, offset: 20224)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 544, elements: !161)
!161 = !{!162}
!162 = !DISubrange(count: 68)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unkA24", scope: !134, file: !34, line: 86, baseType: !31, size: 32, offset: 20768)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "unkA28", scope: !134, file: !34, line: 87, baseType: !165, size: 192, offset: 20800)
!165 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 192, elements: !166)
!166 = !{!167}
!167 = !DISubrange(count: 24)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !134, file: !34, line: 88, baseType: !14, size: 32, offset: 20992)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unkA44", scope: !134, file: !34, line: 90, baseType: !170, size: 2016, offset: 21024)
!170 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 2016, elements: !171)
!171 = !{!172}
!172 = !DISubrange(count: 252)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !134, file: !34, line: 91, baseType: !174, size: 2592, offset: 23040)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxObjAnim", file: !34, line: 61, baseType: !175)
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxObjAnim", file: !34, line: 52, size: 2592, elements: !176)
!176 = !{!177, !186, !187, !191, !192, !193, !194, !195}
!177 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !175, file: !34, line: 53, baseType: !178, size: 32)
!178 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !179, size: 32)
!179 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxAnimHead", file: !34, line: 49, baseType: !180)
!180 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxAnimHead", file: !34, line: 46, size: 32, elements: !181)
!181 = !{!182, !185}
!182 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !180, file: !34, line: 47, baseType: !183, size: 16)
!183 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !15, line: 16, baseType: !184)
!184 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !180, file: !34, line: 48, baseType: !183, size: 16, offset: 16)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !175, file: !34, line: 54, baseType: !53, size: 32, offset: 32)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !175, file: !34, line: 55, baseType: !188, size: 2368, offset: 64)
!188 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 2368, elements: !189)
!189 = !{!190}
!190 = !DISubrange(count: 296)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk130", scope: !175, file: !34, line: 56, baseType: !31, size: 32, offset: 2432)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk134", scope: !175, file: !34, line: 57, baseType: !31, size: 32, offset: 2464)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !175, file: !34, line: 58, baseType: !53, size: 32, offset: 2496)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "prevFrame", scope: !175, file: !34, line: 59, baseType: !53, size: 32, offset: 2528)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !175, file: !34, line: 60, baseType: !53, size: 32, offset: 2560)
!196 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !197, size: 32)
!197 = !DISubroutineType(types: !198)
!198 = !{!199, !32}
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !200, size: 32)
!200 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxGauge", file: !34, line: 37, baseType: !201)
!201 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxGauge", file: !34, line: 31, size: 160, elements: !202)
!202 = !{!203, !204, !205, !206, !207}
!203 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !201, file: !34, line: 32, baseType: !31, size: 32)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !201, file: !34, line: 33, baseType: !31, size: 32, offset: 32)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !201, file: !34, line: 34, baseType: !31, size: 32, offset: 64)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !201, file: !34, line: 35, baseType: !31, size: 32, offset: 96)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !201, file: !34, line: 36, baseType: !31, size: 32, offset: 128)
!208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !209, size: 32)
!209 = !DISubroutineType(types: !210)
!210 = !{!31, !32}
!211 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !212, size: 32)
!212 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxLineArg", file: !34, line: 214, baseType: !213)
!213 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxLineArg", file: !34, line: 196, size: 768, align: 128, elements: !214)
!214 = !{!215, !216, !217, !221, !222, !223, !224, !225, !226, !227, !228, !229, !230, !231, !232, !233}
!215 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !213, file: !34, line: 197, baseType: !19, size: 128)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !213, file: !34, line: 198, baseType: !31, size: 32, offset: 128)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "gba", scope: !213, file: !34, line: 200, baseType: !218, size: 96, offset: 160)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 96, elements: !219)
!219 = !{!220}
!220 = !DISubrange(count: 3)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !213, file: !34, line: 201, baseType: !53, size: 32, offset: 256)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !213, file: !34, line: 202, baseType: !53, size: 32, offset: 288)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !213, file: !34, line: 203, baseType: !53, size: 32, offset: 320)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !213, file: !34, line: 204, baseType: !53, size: 32, offset: 352)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !213, file: !34, line: 205, baseType: !53, size: 32, offset: 384)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !213, file: !34, line: 206, baseType: !31, size: 32, offset: 416)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !213, file: !34, line: 207, baseType: !31, size: 32, offset: 448)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !213, file: !34, line: 208, baseType: !31, size: 32, offset: 480)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !213, file: !34, line: 209, baseType: !31, size: 32, offset: 512)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !213, file: !34, line: 210, baseType: !31, size: 32, offset: 544)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !213, file: !34, line: 211, baseType: !31, size: 32, offset: 576)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !213, file: !34, line: 212, baseType: !31, size: 32, offset: 608)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !213, file: !34, line: 213, baseType: !31, size: 32, offset: 640)
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !235, size: 32)
!235 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberChr", file: !236, line: 121, baseType: !237)
!236 = !DIFile(filename: "include/battle/btl_char_member.h", directory: "/src")
!237 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberChr", file: !236, line: 97, size: 45056, elements: !238)
!238 = !{!239, !240, !241, !242, !243, !247, !248, !249, !250, !251, !293, !297, !307, !311, !327, !331, !332, !333, !337, !341, !342, !343, !344}
!239 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !237, file: !236, line: 98, baseType: !31, size: 32)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !237, file: !236, line: 99, baseType: !31, size: 32, offset: 32)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !237, file: !236, line: 100, baseType: !31, size: 32, offset: 64)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !237, file: !236, line: 101, baseType: !31, size: 32, offset: 96)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !237, file: !236, line: 102, baseType: !244, size: 19488, offset: 128)
!244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 19488, elements: !245)
!245 = !{!246}
!246 = !DISubrange(count: 2436)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !237, file: !236, line: 103, baseType: !31, size: 32, offset: 19616)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !237, file: !236, line: 104, baseType: !31, size: 32, offset: 19648)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "unk99C", scope: !237, file: !236, line: 105, baseType: !31, size: 32, offset: 19680)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "switchTarget", scope: !237, file: !236, line: 106, baseType: !31, size: 32, offset: 19712)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !237, file: !236, line: 107, baseType: !252, size: 6560, offset: 19744)
!252 = !DICompositeType(tag: DW_TAG_array_type, baseType: !253, size: 6560, elements: !291)
!253 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMember", file: !236, line: 68, baseType: !254)
!254 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMember", file: !236, line: 58, size: 1312, elements: !255)
!255 = !{!256, !257, !258, !259, !263, !267, !268, !269, !287}
!256 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !254, file: !236, line: 59, baseType: !31, size: 32)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !254, file: !236, line: 60, baseType: !31, size: 32, offset: 32)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !254, file: !236, line: 61, baseType: !31, size: 32, offset: 64)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !254, file: !236, line: 62, baseType: !260, size: 224, offset: 96)
!260 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 224, elements: !261)
!261 = !{!262}
!262 = !DISubrange(count: 7)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !254, file: !236, line: 63, baseType: !264, size: 128, offset: 320)
!264 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 128, elements: !265)
!265 = !{!266}
!266 = !DISubrange(count: 4)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !254, file: !236, line: 64, baseType: !31, size: 32, offset: 448)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !254, file: !236, line: 65, baseType: !31, size: 32, offset: 480)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !254, file: !236, line: 66, baseType: !270, size: 448, offset: 512)
!270 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberGauge", file: !236, line: 55, baseType: !271)
!271 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberGauge", file: !236, line: 40, size: 448, elements: !272)
!272 = !{!273, !274, !275, !276, !277, !278, !279, !280, !281, !282, !283, !284, !285, !286}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !271, file: !236, line: 41, baseType: !31, size: 32)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !271, file: !236, line: 42, baseType: !31, size: 32, offset: 32)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !271, file: !236, line: 43, baseType: !31, size: 32, offset: 64)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !271, file: !236, line: 44, baseType: !31, size: 32, offset: 96)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !271, file: !236, line: 45, baseType: !31, size: 32, offset: 128)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !271, file: !236, line: 46, baseType: !31, size: 32, offset: 160)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !271, file: !236, line: 47, baseType: !31, size: 32, offset: 192)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !271, file: !236, line: 48, baseType: !31, size: 32, offset: 224)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !271, file: !236, line: 49, baseType: !31, size: 32, offset: 256)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !271, file: !236, line: 50, baseType: !31, size: 32, offset: 288)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !271, file: !236, line: 51, baseType: !31, size: 32, offset: 320)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !271, file: !236, line: 52, baseType: !31, size: 32, offset: 352)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !271, file: !236, line: 53, baseType: !31, size: 32, offset: 384)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "fused", scope: !271, file: !236, line: 54, baseType: !31, size: 32, offset: 416)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !254, file: !236, line: 67, baseType: !288, size: 352, offset: 960)
!288 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 352, elements: !289)
!289 = !{!290}
!290 = !DISubrange(count: 44)
!291 = !{!292}
!292 = !DISubrange(count: 5)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "unkCD8", scope: !237, file: !236, line: 108, baseType: !294, size: 832, offset: 26304)
!294 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 832, elements: !295)
!295 = !{!296}
!296 = !DISubrange(count: 104)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "combo", scope: !237, file: !236, line: 109, baseType: !298, size: 192, offset: 27136)
!298 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberCombo", file: !236, line: 78, baseType: !299)
!299 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberCombo", file: !236, line: 71, size: 192, elements: !300)
!300 = !{!301, !302, !303, !304, !305, !306}
!301 = !DIDerivedType(tag: DW_TAG_member, name: "damage", scope: !299, file: !236, line: 72, baseType: !31, size: 32)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !299, file: !236, line: 73, baseType: !31, size: 32, offset: 32)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !299, file: !236, line: 74, baseType: !31, size: 32, offset: 64)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "newHit", scope: !299, file: !236, line: 75, baseType: !31, size: 32, offset: 96)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "changed", scope: !299, file: !236, line: 76, baseType: !31, size: 32, offset: 128)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "drain", scope: !299, file: !236, line: 77, baseType: !31, size: 32, offset: 160)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "unkD58", scope: !237, file: !236, line: 110, baseType: !308, size: 480, offset: 27328)
!308 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 480, elements: !309)
!309 = !{!310}
!310 = !DISubrange(count: 60)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "queue", scope: !237, file: !236, line: 111, baseType: !312, size: 384, offset: 27808)
!312 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberQueue", file: !236, line: 94, baseType: !313)
!313 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberQueue", file: !236, line: 81, size: 384, elements: !314)
!314 = !{!315, !316, !317, !318, !319, !320, !321, !322, !323, !324, !325, !326}
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !313, file: !236, line: 82, baseType: !31, size: 32)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !313, file: !236, line: 83, baseType: !31, size: 32, offset: 32)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "perHit", scope: !313, file: !236, line: 84, baseType: !31, size: 32, offset: 64)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !313, file: !236, line: 85, baseType: !31, size: 32, offset: 96)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !313, file: !236, line: 86, baseType: !31, size: 32, offset: 128)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !313, file: !236, line: 87, baseType: !31, size: 32, offset: 160)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealth", scope: !313, file: !236, line: 88, baseType: !31, size: 32, offset: 192)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealthStep", scope: !313, file: !236, line: 89, baseType: !31, size: 32, offset: 224)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !313, file: !236, line: 90, baseType: !31, size: 32, offset: 256)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "drainKi", scope: !313, file: !236, line: 91, baseType: !31, size: 32, offset: 288)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "drainKiStep", scope: !313, file: !236, line: 92, baseType: !31, size: 32, offset: 320)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "drainFrom", scope: !313, file: !236, line: 93, baseType: !31, size: 32, offset: 352)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC4", scope: !237, file: !236, line: 112, baseType: !328, size: 4320, offset: 28192)
!328 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 4320, elements: !329)
!329 = !{!330}
!330 = !DISubrange(count: 540)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !237, file: !236, line: 113, baseType: !31, size: 32, offset: 32512)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !237, file: !236, line: 114, baseType: !31, size: 32, offset: 32544)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE8", scope: !237, file: !236, line: 115, baseType: !334, size: 5072, offset: 32576)
!334 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 5072, elements: !335)
!335 = !{!336}
!336 = !DISubrange(count: 634)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "fxBits", scope: !237, file: !236, line: 116, baseType: !338, size: 72, offset: 37648)
!338 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 72, elements: !339)
!339 = !{!340}
!340 = !DISubrange(count: 9)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "prevFxBits", scope: !237, file: !236, line: 117, baseType: !338, size: 72, offset: 37720)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "unk1274", scope: !237, file: !236, line: 118, baseType: !294, size: 832, offset: 37792)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "unk12DC", scope: !237, file: !236, line: 119, baseType: !31, size: 32, offset: 38624)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "unk12E0", scope: !237, file: !236, line: 120, baseType: !345, size: 6400, offset: 38656)
!345 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 6400, elements: !346)
!346 = !{!347}
!347 = !DISubrange(count: 800)
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 32)
!349 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxArg3", file: !34, line: 177, baseType: !350)
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxArg3", file: !34, line: 172, size: 128, elements: !351)
!351 = !{!352, !353, !354, !355}
!352 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !350, file: !34, line: 173, baseType: !31, size: 32)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !350, file: !34, line: 174, baseType: !31, size: 32, offset: 32)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !350, file: !34, line: 175, baseType: !53, size: 32, offset: 64)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !350, file: !34, line: 176, baseType: !31, size: 32, offset: 96)
!356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !357, size: 32)
!357 = !DISubroutineType(types: !358)
!358 = !{!359, !32}
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!360 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !361, size: 32)
!361 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !15, line: 20, baseType: !362)
!362 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!363 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !364, size: 32)
!364 = !DISubroutineType(types: !365)
!365 = !{!31, !32, !361}
!366 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !367, size: 32)
!367 = !DISubroutineType(types: !368)
!368 = !{!31, !31}
!369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !370, size: 32)
!370 = !DISubroutineType(types: !371)
!371 = !{!31, !372, !361, !31, !31}
!372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 64)
!373 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !374, size: 32)
!374 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxHitArg2", file: !34, line: 169, baseType: !375)
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxHitArg2", file: !34, line: 148, size: 640, elements: !376)
!376 = !{!377, !378, !379, !380, !381, !382, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !397, !398}
!377 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !375, file: !34, line: 149, baseType: !19, size: 128)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !375, file: !34, line: 150, baseType: !183, size: 16, offset: 128)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "objId2", scope: !375, file: !34, line: 151, baseType: !183, size: 16, offset: 144)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !375, file: !34, line: 152, baseType: !183, size: 16, offset: 160)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !375, file: !34, line: 153, baseType: !183, size: 16, offset: 176)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !375, file: !34, line: 154, baseType: !383, size: 16, offset: 192)
!383 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !15, line: 15, baseType: !384)
!384 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !375, file: !34, line: 155, baseType: !43, size: 8, offset: 208)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B", scope: !375, file: !34, line: 156, baseType: !43, size: 8, offset: 216)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !375, file: !34, line: 157, baseType: !383, size: 16, offset: 224)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !375, file: !34, line: 158, baseType: !53, size: 32, offset: 256)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !375, file: !34, line: 159, baseType: !53, size: 32, offset: 288)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !375, file: !34, line: 160, baseType: !53, size: 32, offset: 320)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !375, file: !34, line: 161, baseType: !53, size: 32, offset: 352)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !375, file: !34, line: 162, baseType: !31, size: 32, offset: 384)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !375, file: !34, line: 163, baseType: !31, size: 32, offset: 416)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !375, file: !34, line: 164, baseType: !31, size: 32, offset: 448)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !375, file: !34, line: 165, baseType: !31, size: 32, offset: 480)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !375, file: !34, line: 166, baseType: !43, size: 8, offset: 512)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "unk41", scope: !375, file: !34, line: 167, baseType: !43, size: 8, offset: 520)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "unk42", scope: !375, file: !34, line: 168, baseType: !399, size: 112, offset: 528)
!399 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 112, elements: !400)
!400 = !{!401}
!401 = !DISubrange(count: 14)
!402 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!403 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!404 = !{!0, !405, !411, !414, !416, !419, !422, !424, !426, !431, !433, !482, !487, !489, !494, !495, !497, !499, !501, !516, !518, !520, !522, !524, !540, !543, !545, !548, !553, !558, !560, !562, !567, !573, !575, !577, !580, !582, !584, !586, !588, !591, !593, !596, !598, !601, !603, !605, !607, !609, !611, !613, !615, !620, !622, !624, !626, !628, !630, !632, !634, !636, !638, !640, !642, !644, !646, !648, !650, !652, !654, !656, !658, !660, !662, !664, !666, !668, !670, !672, !674}
!405 = !DIGlobalVariableExpression(var: !406, expr: !DIExpression())
!406 = distinct !DIGlobalVariable(scope: null, file: !407, line: 66, type: !408, isLocal: true, isDefinition: true)
!407 = !DIFile(filename: "src/battle/btl_char_fx.c", directory: "/src")
!408 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 304, elements: !409)
!409 = !{!410}
!410 = !DISubrange(count: 38)
!411 = !DIGlobalVariableExpression(var: !412, expr: !DIExpression())
!412 = distinct !DIGlobalVariable(scope: null, file: !407, line: 72, type: !413, isLocal: true, isDefinition: true)
!413 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 64, elements: !50)
!414 = !DIGlobalVariableExpression(var: !415, expr: !DIExpression())
!415 = distinct !DIGlobalVariable(scope: null, file: !407, line: 72, type: !413, isLocal: true, isDefinition: true)
!416 = !DIGlobalVariableExpression(var: !417, expr: !DIExpression())
!417 = distinct !DIGlobalVariable(scope: null, file: !407, line: 73, type: !418, isLocal: true, isDefinition: true)
!418 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !261)
!419 = !DIGlobalVariableExpression(var: !420, expr: !DIExpression())
!420 = distinct !DIGlobalVariable(scope: null, file: !407, line: 74, type: !421, isLocal: true, isDefinition: true)
!421 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !291)
!422 = !DIGlobalVariableExpression(var: !423, expr: !DIExpression())
!423 = distinct !DIGlobalVariable(scope: null, file: !407, line: 75, type: !413, isLocal: true, isDefinition: true)
!424 = !DIGlobalVariableExpression(var: !425, expr: !DIExpression())
!425 = distinct !DIGlobalVariable(scope: null, file: !407, line: 75, type: !418, isLocal: true, isDefinition: true)
!426 = !DIGlobalVariableExpression(var: !427, expr: !DIExpression())
!427 = distinct !DIGlobalVariable(scope: null, file: !407, line: 76, type: !428, isLocal: true, isDefinition: true)
!428 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !429)
!429 = !{!430}
!430 = !DISubrange(count: 6)
!431 = !DIGlobalVariableExpression(var: !432, expr: !DIExpression())
!432 = distinct !DIGlobalVariable(scope: null, file: !407, line: 76, type: !418, isLocal: true, isDefinition: true)
!433 = !DIGlobalVariableExpression(var: !434, expr: !DIExpression())
!434 = distinct !DIGlobalVariable(name: "seen", scope: !435, file: !407, line: 1195, type: !481, isLocal: true, isDefinition: true)
!435 = distinct !DISubprogram(name: "BtlFx_UpdateGroundFx", scope: !407, file: !407, line: 1169, type: !436, scopeLine: 1169, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !438, keyInstructions: true)
!436 = !DISubroutineType(types: !437)
!437 = !{null, !32}
!438 = !{!439, !440, !441, !442, !443, !444, !446, !447, !448, !450, !451, !453, !455, !456, !457, !458, !459, !460, !464, !466, !467, !468, !469, !470, !471, !472, !478, !479, !480}
!439 = !DILocalVariable(name: "chr", arg: 1, scope: !435, file: !407, line: 1169, type: !32)
!440 = !DILocalVariable(name: "a", scope: !435, file: !407, line: 1170, type: !19)
!441 = !DILocalVariable(name: "b", scope: !435, file: !407, line: 1171, type: !19)
!442 = !DILocalVariable(name: "water", scope: !435, file: !407, line: 1172, type: !53)
!443 = !DILocalVariable(name: "under", scope: !435, file: !407, line: 1173, type: !31)
!444 = !DILocalVariable(name: "p", scope: !445, file: !407, line: 1187, type: !87)
!445 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1186, column: 5)
!446 = !DILocalVariable(name: "wet", scope: !445, file: !407, line: 1187, type: !12)
!447 = !DILocalVariable(name: "power", scope: !445, file: !407, line: 1188, type: !13)
!448 = !DILocalVariable(name: "__r2l23", scope: !449, file: !407, line: 1188, type: !12)
!449 = distinct !DILexicalBlock(scope: !445, file: !407, line: 1188, column: 23)
!450 = !DILocalVariable(name: "__r2l24", scope: !449, file: !407, line: 1188, type: !31)
!451 = !DILocalVariable(name: "eligible", scope: !452, file: !407, line: 1190, type: !12)
!452 = distinct !DILexicalBlock(scope: !445, file: !407, line: 1189, column: 6)
!453 = !DILocalVariable(name: "__r2l25", scope: !454, file: !407, line: 1191, type: !12)
!454 = distinct !DILexicalBlock(scope: !452, file: !407, line: 1191, column: 8)
!455 = !DILocalVariable(name: "__r2l26", scope: !454, file: !407, line: 1191, type: !31)
!456 = !DILocalVariable(name: "__r2l27", scope: !454, file: !407, line: 1191, type: !12)
!457 = !DILocalVariable(name: "__r2l28", scope: !454, file: !407, line: 1191, type: !13)
!458 = !DILocalVariable(name: "__r2l29", scope: !454, file: !407, line: 1191, type: !31)
!459 = !DILocalVariable(name: "ok", scope: !445, file: !407, line: 1193, type: !12)
!460 = !DILocalVariable(name: "why", scope: !461, file: !407, line: 1197, type: !12)
!461 = distinct !DILexicalBlock(scope: !462, file: !407, line: 1196, column: 295)
!462 = distinct !DILexicalBlock(scope: !463, file: !407, line: 1196, column: 10)
!463 = distinct !DILexicalBlock(scope: !445, file: !407, line: 1195, column: 6)
!464 = !DILocalVariable(name: "__r2l30", scope: !465, file: !407, line: 1199, type: !13)
!465 = distinct !DILexicalBlock(scope: !445, file: !407, line: 1199, column: 7)
!466 = !DILocalVariable(name: "__r2l31", scope: !465, file: !407, line: 1199, type: !31)
!467 = !DILocalVariable(name: "__r2l32", scope: !465, file: !407, line: 1199, type: !53)
!468 = !DILocalVariable(name: "__r2l33", scope: !465, file: !407, line: 1199, type: !12)
!469 = !DILocalVariable(name: "__r2l34", scope: !465, file: !407, line: 1199, type: !18)
!470 = !DILocalVariable(name: "__r2l35", scope: !465, file: !407, line: 1199, type: !18)
!471 = !DILocalVariable(name: "__r2l36", scope: !465, file: !407, line: 1199, type: !31)
!472 = !DILocalVariable(name: "__r2l37", scope: !473, file: !407, line: 1228, type: !24)
!473 = distinct !DILexicalBlock(scope: !474, file: !407, line: 1228, column: 14)
!474 = distinct !DILexicalBlock(scope: !475, file: !407, line: 1227, column: 16)
!475 = distinct !DILexicalBlock(scope: !476, file: !407, line: 1225, column: 13)
!476 = distinct !DILexicalBlock(scope: !477, file: !407, line: 1217, column: 175)
!477 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1217, column: 9)
!478 = !DILocalVariable(name: "__r2l38", scope: !473, file: !407, line: 1228, type: !18)
!479 = !DILocalVariable(name: "__r2l39", scope: !473, file: !407, line: 1228, type: !18)
!480 = !DILocalVariable(name: "__r2l40", scope: !473, file: !407, line: 1228, type: !31)
!481 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 512, elements: !61)
!482 = !DIGlobalVariableExpression(var: !483, expr: !DIExpression())
!483 = distinct !DIGlobalVariable(scope: null, file: !407, line: 1196, type: !484, isLocal: true, isDefinition: true)
!484 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !485)
!485 = !{!486}
!486 = !DISubrange(count: 17)
!487 = !DIGlobalVariableExpression(var: !488, expr: !DIExpression())
!488 = distinct !DIGlobalVariable(scope: null, file: !407, line: 1198, type: !408, isLocal: true, isDefinition: true)
!489 = !DIGlobalVariableExpression(var: !490, expr: !DIExpression())
!490 = distinct !DIGlobalVariable(scope: null, file: !407, line: 1744, type: !491, isLocal: true, isDefinition: true)
!491 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !492)
!492 = !{!493}
!493 = !DISubrange(count: 23)
!494 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!495 = !DIGlobalVariableExpression(var: !496, expr: !DIExpression())
!496 = distinct !DIGlobalVariable(name: "sBeamProbeSlot", scope: !9, file: !2, line: 4, type: !12, isLocal: true, isDefinition: true)
!497 = !DIGlobalVariableExpression(var: !498, expr: !DIExpression())
!498 = distinct !DIGlobalVariable(name: "sBeamProbeFrame", scope: !9, file: !2, line: 4, type: !12, isLocal: true, isDefinition: true)
!499 = !DIGlobalVariableExpression(var: !500, expr: !DIExpression())
!500 = distinct !DIGlobalVariable(name: "sBeamProbeFired", scope: !9, file: !2, line: 4, type: !12, isLocal: true, isDefinition: true)
!501 = !DIGlobalVariableExpression(var: !502, expr: !DIExpression())
!502 = distinct !DIGlobalVariable(name: "blood_progress", scope: !9, file: !407, line: 15, type: !503, isLocal: true, isDefinition: true)
!503 = !DIDerivedType(tag: DW_TAG_typedef, name: "BloodProgress", file: !504, line: 6, baseType: !505)
!504 = !DIFile(filename: "port/include/mod_blood_progress.h", directory: "/src")
!505 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !504, line: 6, size: 10240, elements: !506)
!506 = !{!507}
!507 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !505, file: !504, line: 6, baseType: !508, size: 10240)
!508 = !DICompositeType(tag: DW_TAG_array_type, baseType: !509, size: 10240, elements: !514)
!509 = !DIDerivedType(tag: DW_TAG_typedef, name: "BloodProgressEntry", file: !504, line: 5, baseType: !510)
!510 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !504, line: 5, size: 64, elements: !511)
!511 = !{!512, !513}
!512 = !DIDerivedType(tag: DW_TAG_member, name: "member", scope: !510, file: !504, line: 5, baseType: !16, size: 32)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !510, file: !504, line: 5, baseType: !12, size: 32, offset: 32)
!514 = !{!515}
!515 = !DISubrange(count: 160)
!516 = !DIGlobalVariableExpression(var: !517, expr: !DIExpression())
!517 = distinct !DIGlobalVariable(name: "blood_logged_level", scope: !9, file: !407, line: 16, type: !481, isLocal: true, isDefinition: true)
!518 = !DIGlobalVariableExpression(var: !519, expr: !DIExpression())
!519 = distinct !DIGlobalVariable(name: "blood_surface_objects", scope: !9, file: !407, line: 17, type: !481, isLocal: true, isDefinition: true)
!520 = !DIGlobalVariableExpression(var: !521, expr: !DIExpression())
!521 = distinct !DIGlobalVariable(name: "blood_surface_native", scope: !9, file: !407, line: 17, type: !481, isLocal: true, isDefinition: true)
!522 = !DIGlobalVariableExpression(var: !523, expr: !DIExpression())
!523 = distinct !DIGlobalVariable(name: "blood_surface_valid", scope: !9, file: !407, line: 18, type: !16, isLocal: true, isDefinition: true)
!524 = !DIGlobalVariableExpression(var: !525, expr: !DIExpression())
!525 = distinct !DIGlobalVariable(name: "lastState", scope: !526, file: !2, line: 25, type: !12, isLocal: true, isDefinition: true)
!526 = distinct !DISubprogram(name: "big_beam_fixture_tick", scope: !2, file: !2, line: 18, type: !527, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !529, keyInstructions: true)
!527 = !DISubroutineType(types: !528)
!528 = !{null}
!529 = !{!530, !532, !533, !535, !536, !537, !538}
!530 = !DILocalVariable(name: "by", scope: !526, file: !2, line: 24, type: !531)
!531 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !235, size: 64)
!532 = !DILocalVariable(name: "def", scope: !526, file: !2, line: 24, type: !531)
!533 = !DILocalVariable(name: "a", scope: !526, file: !2, line: 24, type: !534)
!534 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 64)
!535 = !DILocalVariable(name: "d", scope: !526, file: !2, line: 24, type: !534)
!536 = !DILocalVariable(name: "f", scope: !526, file: !2, line: 24, type: !12)
!537 = !DILocalVariable(name: "action", scope: !526, file: !2, line: 24, type: !12)
!538 = !DILocalVariable(name: "slot", scope: !539, file: !2, line: 25, type: !12)
!539 = distinct !DILexicalBlock(scope: !526, file: !2, line: 25, column: 5)
!540 = !DIGlobalVariableExpression(var: !541, expr: !DIExpression())
!541 = distinct !DIGlobalVariable(scope: null, file: !2, line: 28, type: !542, isLocal: true, isDefinition: true)
!542 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 384, elements: !100)
!543 = !DIGlobalVariableExpression(var: !544, expr: !DIExpression())
!544 = distinct !DIGlobalVariable(scope: null, file: !2, line: 34, type: !542, isLocal: true, isDefinition: true)
!545 = !DIGlobalVariableExpression(var: !546, expr: !DIExpression())
!546 = distinct !DIGlobalVariable(scope: null, file: !2, line: 39, type: !547, isLocal: true, isDefinition: true)
!547 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 256, elements: !95)
!548 = !DIGlobalVariableExpression(var: !549, expr: !DIExpression())
!549 = distinct !DIGlobalVariable(scope: null, file: !2, line: 44, type: !550, isLocal: true, isDefinition: true)
!550 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 464, elements: !551)
!551 = !{!552}
!552 = !DISubrange(count: 58)
!553 = !DIGlobalVariableExpression(var: !554, expr: !DIExpression())
!554 = distinct !DIGlobalVariable(scope: null, file: !2, line: 47, type: !555, isLocal: true, isDefinition: true)
!555 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 496, elements: !556)
!556 = !{!557}
!557 = !DISubrange(count: 62)
!558 = !DIGlobalVariableExpression(var: !559, expr: !DIExpression())
!559 = distinct !DIGlobalVariable(name: "lastA", scope: !526, file: !2, line: 48, type: !12, isLocal: true, isDefinition: true)
!560 = !DIGlobalVariableExpression(var: !561, expr: !DIExpression())
!561 = distinct !DIGlobalVariable(name: "lastD", scope: !526, file: !2, line: 48, type: !12, isLocal: true, isDefinition: true)
!562 = !DIGlobalVariableExpression(var: !563, expr: !DIExpression())
!563 = distinct !DIGlobalVariable(scope: null, file: !2, line: 51, type: !564, isLocal: true, isDefinition: true)
!564 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 456, elements: !565)
!565 = !{!566}
!566 = !DISubrange(count: 57)
!567 = !DIGlobalVariableExpression(var: !568, expr: !DIExpression())
!568 = distinct !DIGlobalVariable(scope: null, file: !569, line: 63, type: !570, isLocal: true, isDefinition: true)
!569 = !DIFile(filename: "port/include/mod_blood.h", directory: "/src")
!570 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !571)
!571 = !{!572}
!572 = !DISubrange(count: 10)
!573 = !DIGlobalVariableExpression(var: !574, expr: !DIExpression())
!574 = distinct !DIGlobalVariable(scope: null, file: !569, line: 63, type: !3, isLocal: true, isDefinition: true)
!575 = !DIGlobalVariableExpression(var: !576, expr: !DIExpression())
!576 = distinct !DIGlobalVariable(scope: null, file: !569, line: 63, type: !570, isLocal: true, isDefinition: true)
!577 = !DIGlobalVariableExpression(var: !578, expr: !DIExpression())
!578 = distinct !DIGlobalVariable(scope: null, file: !569, line: 66, type: !579, isLocal: true, isDefinition: true)
!579 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !265)
!580 = !DIGlobalVariableExpression(var: !581, expr: !DIExpression())
!581 = distinct !DIGlobalVariable(scope: null, file: !569, line: 66, type: !579, isLocal: true, isDefinition: true)
!582 = !DIGlobalVariableExpression(var: !583, expr: !DIExpression())
!583 = distinct !DIGlobalVariable(scope: null, file: !569, line: 66, type: !570, isLocal: true, isDefinition: true)
!584 = !DIGlobalVariableExpression(var: !585, expr: !DIExpression())
!585 = distinct !DIGlobalVariable(scope: null, file: !569, line: 66, type: !570, isLocal: true, isDefinition: true)
!586 = !DIGlobalVariableExpression(var: !587, expr: !DIExpression())
!587 = distinct !DIGlobalVariable(scope: null, file: !569, line: 69, type: !421, isLocal: true, isDefinition: true)
!588 = !DIGlobalVariableExpression(var: !589, expr: !DIExpression())
!589 = distinct !DIGlobalVariable(scope: null, file: !569, line: 74, type: !590, isLocal: true, isDefinition: true)
!590 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !339)
!591 = !DIGlobalVariableExpression(var: !592, expr: !DIExpression())
!592 = distinct !DIGlobalVariable(scope: null, file: !569, line: 74, type: !570, isLocal: true, isDefinition: true)
!593 = !DIGlobalVariableExpression(var: !594, expr: !DIExpression())
!594 = distinct !DIGlobalVariable(scope: null, file: !569, line: 74, type: !595, isLocal: true, isDefinition: true)
!595 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !400)
!596 = !DIGlobalVariableExpression(var: !597, expr: !DIExpression())
!597 = distinct !DIGlobalVariable(scope: null, file: !569, line: 79, type: !413, isLocal: true, isDefinition: true)
!598 = !DIGlobalVariableExpression(var: !599, expr: !DIExpression())
!599 = distinct !DIGlobalVariable(scope: null, file: !569, line: 79, type: !600, isLocal: true, isDefinition: true)
!600 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !219)
!601 = !DIGlobalVariableExpression(var: !602, expr: !DIExpression())
!602 = distinct !DIGlobalVariable(scope: null, file: !569, line: 79, type: !600, isLocal: true, isDefinition: true)
!603 = !DIGlobalVariableExpression(var: !604, expr: !DIExpression())
!604 = distinct !DIGlobalVariable(scope: null, file: !569, line: 82, type: !413, isLocal: true, isDefinition: true)
!605 = !DIGlobalVariableExpression(var: !606, expr: !DIExpression())
!606 = distinct !DIGlobalVariable(scope: null, file: !569, line: 86, type: !570, isLocal: true, isDefinition: true)
!607 = !DIGlobalVariableExpression(var: !608, expr: !DIExpression())
!608 = distinct !DIGlobalVariable(scope: null, file: !569, line: 86, type: !570, isLocal: true, isDefinition: true)
!609 = !DIGlobalVariableExpression(var: !610, expr: !DIExpression())
!610 = distinct !DIGlobalVariable(scope: null, file: !569, line: 90, type: !421, isLocal: true, isDefinition: true)
!611 = !DIGlobalVariableExpression(var: !612, expr: !DIExpression())
!612 = distinct !DIGlobalVariable(scope: null, file: !569, line: 90, type: !418, isLocal: true, isDefinition: true)
!613 = !DIGlobalVariableExpression(var: !614, expr: !DIExpression())
!614 = distinct !DIGlobalVariable(scope: null, file: !569, line: 90, type: !418, isLocal: true, isDefinition: true)
!615 = !DIGlobalVariableExpression(var: !616, expr: !DIExpression())
!616 = distinct !DIGlobalVariable(scope: null, file: !569, line: 90, type: !617, isLocal: true, isDefinition: true)
!617 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !618)
!618 = !{!619}
!619 = !DISubrange(count: 11)
!620 = !DIGlobalVariableExpression(var: !621, expr: !DIExpression())
!621 = distinct !DIGlobalVariable(scope: null, file: !569, line: 91, type: !570, isLocal: true, isDefinition: true)
!622 = !DIGlobalVariableExpression(var: !623, expr: !DIExpression())
!623 = distinct !DIGlobalVariable(scope: null, file: !569, line: 94, type: !428, isLocal: true, isDefinition: true)
!624 = !DIGlobalVariableExpression(var: !625, expr: !DIExpression())
!625 = distinct !DIGlobalVariable(scope: null, file: !569, line: 94, type: !428, isLocal: true, isDefinition: true)
!626 = !DIGlobalVariableExpression(var: !627, expr: !DIExpression())
!627 = distinct !DIGlobalVariable(scope: null, file: !569, line: 94, type: !418, isLocal: true, isDefinition: true)
!628 = !DIGlobalVariableExpression(var: !629, expr: !DIExpression())
!629 = distinct !DIGlobalVariable(scope: null, file: !569, line: 94, type: !428, isLocal: true, isDefinition: true)
!630 = !DIGlobalVariableExpression(var: !631, expr: !DIExpression())
!631 = distinct !DIGlobalVariable(scope: null, file: !569, line: 95, type: !428, isLocal: true, isDefinition: true)
!632 = !DIGlobalVariableExpression(var: !633, expr: !DIExpression())
!633 = distinct !DIGlobalVariable(scope: null, file: !569, line: 98, type: !590, isLocal: true, isDefinition: true)
!634 = !DIGlobalVariableExpression(var: !635, expr: !DIExpression())
!635 = distinct !DIGlobalVariable(scope: null, file: !569, line: 98, type: !421, isLocal: true, isDefinition: true)
!636 = !DIGlobalVariableExpression(var: !637, expr: !DIExpression())
!637 = distinct !DIGlobalVariable(scope: null, file: !569, line: 109, type: !418, isLocal: true, isDefinition: true)
!638 = !DIGlobalVariableExpression(var: !639, expr: !DIExpression())
!639 = distinct !DIGlobalVariable(scope: null, file: !569, line: 109, type: !418, isLocal: true, isDefinition: true)
!640 = !DIGlobalVariableExpression(var: !641, expr: !DIExpression())
!641 = distinct !DIGlobalVariable(scope: null, file: !569, line: 109, type: !428, isLocal: true, isDefinition: true)
!642 = !DIGlobalVariableExpression(var: !643, expr: !DIExpression())
!643 = distinct !DIGlobalVariable(scope: null, file: !569, line: 109, type: !428, isLocal: true, isDefinition: true)
!644 = !DIGlobalVariableExpression(var: !645, expr: !DIExpression())
!645 = distinct !DIGlobalVariable(scope: null, file: !569, line: 110, type: !418, isLocal: true, isDefinition: true)
!646 = !DIGlobalVariableExpression(var: !647, expr: !DIExpression())
!647 = distinct !DIGlobalVariable(scope: null, file: !569, line: 112, type: !428, isLocal: true, isDefinition: true)
!648 = !DIGlobalVariableExpression(var: !649, expr: !DIExpression())
!649 = distinct !DIGlobalVariable(scope: null, file: !569, line: 114, type: !418, isLocal: true, isDefinition: true)
!650 = !DIGlobalVariableExpression(var: !651, expr: !DIExpression())
!651 = distinct !DIGlobalVariable(scope: null, file: !569, line: 116, type: !413, isLocal: true, isDefinition: true)
!652 = !DIGlobalVariableExpression(var: !653, expr: !DIExpression())
!653 = distinct !DIGlobalVariable(scope: null, file: !569, line: 118, type: !421, isLocal: true, isDefinition: true)
!654 = !DIGlobalVariableExpression(var: !655, expr: !DIExpression())
!655 = distinct !DIGlobalVariable(scope: null, file: !569, line: 118, type: !418, isLocal: true, isDefinition: true)
!656 = !DIGlobalVariableExpression(var: !657, expr: !DIExpression())
!657 = distinct !DIGlobalVariable(scope: null, file: !569, line: 119, type: !617, isLocal: true, isDefinition: true)
!658 = !DIGlobalVariableExpression(var: !659, expr: !DIExpression())
!659 = distinct !DIGlobalVariable(scope: null, file: !569, line: 119, type: !421, isLocal: true, isDefinition: true)
!660 = !DIGlobalVariableExpression(var: !661, expr: !DIExpression())
!661 = distinct !DIGlobalVariable(scope: null, file: !569, line: 119, type: !418, isLocal: true, isDefinition: true)
!662 = !DIGlobalVariableExpression(var: !663, expr: !DIExpression())
!663 = distinct !DIGlobalVariable(scope: null, file: !569, line: 120, type: !421, isLocal: true, isDefinition: true)
!664 = !DIGlobalVariableExpression(var: !665, expr: !DIExpression())
!665 = distinct !DIGlobalVariable(scope: null, file: !569, line: 120, type: !418, isLocal: true, isDefinition: true)
!666 = !DIGlobalVariableExpression(var: !667, expr: !DIExpression())
!667 = distinct !DIGlobalVariable(scope: null, file: !569, line: 121, type: !428, isLocal: true, isDefinition: true)
!668 = !DIGlobalVariableExpression(var: !669, expr: !DIExpression())
!669 = distinct !DIGlobalVariable(scope: null, file: !569, line: 121, type: !428, isLocal: true, isDefinition: true)
!670 = !DIGlobalVariableExpression(var: !671, expr: !DIExpression())
!671 = distinct !DIGlobalVariable(scope: null, file: !569, line: 121, type: !579, isLocal: true, isDefinition: true)
!672 = !DIGlobalVariableExpression(var: !673, expr: !DIExpression())
!673 = distinct !DIGlobalVariable(scope: null, file: !569, line: 121, type: !579, isLocal: true, isDefinition: true)
!674 = !DIGlobalVariableExpression(var: !675, expr: !DIExpression())
!675 = distinct !DIGlobalVariable(scope: null, file: !569, line: 121, type: !428, isLocal: true, isDefinition: true)
!676 = !{i32 7, !"Dwarf Version", i32 4}
!677 = !{i32 2, !"Debug Info Version", i32 3}
!678 = !{i32 1, !"wchar_size", i32 2}
!679 = !{i32 8, !"PIC Level", i32 2}
!680 = !{i32 7, !"uwtable", i32 2}
!681 = !{i32 1, !"MaxTLSAlign", i32 65536}
!682 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!683 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!684 = distinct !DISubprogram(name: "Port_BigBeamFixtureSetup", scope: !2, file: !2, line: 5, type: !685, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !687, keyInstructions: true)
!685 = !DISubroutineType(types: !686)
!686 = !{null, !12, !12, !12}
!687 = !{!688, !689, !690, !691, !694}
!688 = !DILocalVariable(name: "defender", arg: 1, scope: !684, file: !2, line: 5, type: !12)
!689 = !DILocalVariable(name: "attacker", arg: 2, scope: !684, file: !2, line: 5, type: !12)
!690 = !DILocalVariable(name: "slot", arg: 3, scope: !684, file: !2, line: 5, type: !12)
!691 = !DILocalVariable(name: "outfit", scope: !684, file: !2, line: 7, type: !692)
!692 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !693, size: 64)
!693 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!694 = !DILocalVariable(name: "costume", scope: !684, file: !2, line: 8, type: !12)
!695 = !DILocation(line: 0, scope: !684)
!696 = !DILocation(line: 7, column: 24, scope: !684, atomGroup: 1, atomRank: 2)
!697 = !DILocation(line: 8, column: 17, scope: !684, atomGroup: 3, atomRank: 2)
!698 = !DILocation(line: 8, column: 17, scope: !684, atomGroup: 3, atomRank: 1)
!699 = !DILocation(line: 8, column: 24, scope: !684)
!700 = !DILocation(line: 8, column: 17, scope: !684)
!701 = !DILocation(line: 8, column: 17, scope: !684, atomGroup: 2, atomRank: 2)
!702 = !DILocation(line: 9, column: 18, scope: !703, atomGroup: 4, atomRank: 1)
!703 = distinct !DILexicalBlock(scope: !684, file: !2, line: 9, column: 8)
!704 = !DILocation(line: 11, column: 5, scope: !684)
!705 = !DILocation(line: 11, column: 46, scope: !684)
!706 = !DILocation(line: 11, column: 24, scope: !684)
!707 = !DILocation(line: 12, column: 5, scope: !684)
!708 = !DILocation(line: 13, column: 5, scope: !684)
!709 = !DILocation(line: 14, column: 5, scope: !684)
!710 = !DILocation(line: 15, column: 5, scope: !684)
!711 = !DILocation(line: 16, column: 5, scope: !684)
!712 = !DILocation(line: 16, column: 36, scope: !684, atomGroup: 14, atomRank: 1)
!713 = !DILocation(line: 16, column: 53, scope: !684, atomGroup: 15, atomRank: 1)
!714 = !DILocation(line: 16, column: 74, scope: !684, atomGroup: 16, atomRank: 1)
!715 = !DILocation(line: 16, column: 92, scope: !684, atomGroup: 17, atomRank: 1)
!716 = !DILocation(line: 17, column: 1, scope: !684)
!717 = !DILocation(line: 17, column: 1, scope: !684, atomGroup: 18, atomRank: 1)
!718 = !DISubprogram(name: "getenv", scope: !719, file: !719, line: 441, type: !720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!720 = !DISubroutineType(types: !721)
!721 = !{!722, !692}
!722 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!723 = !DISubprogram(name: "atoi", scope: !719, file: !719, line: 428, type: !724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!724 = !DISubroutineType(types: !725)
!725 = !{!12, !692}
!726 = !DISubprogram(name: "Battle_ClearWork", scope: !2, file: !2, line: 11, type: !727, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!727 = !DISubroutineType(types: !728)
!728 = !{!12}
!729 = !DISubprogram(name: "BattleSetup_SetRule", scope: !730, file: !730, line: 133, type: !731, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!730 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/src")
!731 = !DISubroutineType(types: !732)
!732 = !{null, !31, !31, !31, !31, !31, !31, !31}
!733 = !DISubprogram(name: "Port_BeamFixtureMode", scope: !2, file: !2, line: 6, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!734 = !DISubprogram(name: "BattleSetup_SetSide", scope: !730, file: !730, line: 134, type: !735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!735 = !DISubroutineType(types: !736)
!736 = !{null, !31, !31, !31, !31, !31, !31, !31, !737}
!737 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !738, size: 64)
!738 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !739, line: 159, baseType: !740)
!739 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!740 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !739, line: 157, size: 512, elements: !741)
!741 = !{!742}
!742 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !740, file: !739, line: 158, baseType: !743, size: 512)
!743 = !DICompositeType(tag: DW_TAG_array_type, baseType: !361, size: 512, elements: !50)
!744 = !DISubprogram(name: "BattleSetup_SetMember", scope: !730, file: !730, line: 138, type: !745, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!745 = !DISubroutineType(types: !746)
!746 = !{null, !31, !31, !31, !31, !31, !31, !53, !747}
!747 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !748, size: 64)
!748 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !739, line: 129, baseType: !749)
!749 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !739, line: 127, size: 128, elements: !750)
!750 = !{!751}
!751 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !749, file: !739, line: 128, baseType: !752, size: 128)
!752 = !DICompositeType(tag: DW_TAG_array_type, baseType: !183, size: 128, elements: !50)
!753 = !DISubprogram(name: "BattleSetup_Finish", scope: !730, file: !730, line: 142, type: !527, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!754 = distinct !DISubprogram(name: "Port_BloodSurfaceActor", scope: !407, file: !407, line: 19, type: !755, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !757, keyInstructions: true)
!755 = !DISubroutineType(types: !756)
!756 = !{!12, !12, !12}
!757 = !{!758, !759, !760}
!758 = !DILocalVariable(name: "type", arg: 1, scope: !754, file: !407, line: 19, type: !12)
!759 = !DILocalVariable(name: "object", arg: 2, scope: !754, file: !407, line: 19, type: !12)
!760 = !DILocalVariable(name: "i", scope: !754, file: !407, line: 20, type: !12)
!761 = !DILocation(line: 0, scope: !754)
!762 = !DILocation(line: 21, column: 14, scope: !763, atomGroup: 1, atomRank: 2)
!763 = distinct !DILexicalBlock(scope: !754, file: !407, line: 21, column: 8)
!764 = !DILocation(line: 21, column: 14, scope: !763, atomGroup: 1, atomRank: 1)
!765 = !DILocation(line: 22, column: 5, scope: !754, atomGroup: 149, atomRank: 1)
!766 = !DILocation(line: 22, column: 49, scope: !767)
!767 = distinct !DILexicalBlock(scope: !768, file: !407, line: 22, column: 25)
!768 = distinct !DILexicalBlock(scope: !754, file: !407, line: 22, column: 5)
!769 = !DILocation(line: 22, column: 45, scope: !767)
!770 = !DILocation(line: 22, column: 45, scope: !767, atomGroup: 6, atomRank: 2)
!771 = !DILocation(line: 22, column: 54, scope: !767, atomGroup: 6, atomRank: 1)
!772 = !DILocation(line: 22, column: 57, scope: !767)
!773 = !DILocation(line: 22, column: 81, scope: !767, atomGroup: 7, atomRank: 2)
!774 = !DILocation(line: 22, column: 89, scope: !767, atomGroup: 7, atomRank: 1)
!775 = !DILocation(line: 22, column: 91, scope: !767)
!776 = !DILocation(line: 22, column: 114, scope: !767, atomGroup: 8, atomRank: 2)
!777 = !DILocation(line: 22, column: 54, scope: !767, atomGroup: 8, atomRank: 1)
!778 = !DILocation(line: 22, column: 19, scope: !768, atomGroup: 10, atomRank: 2)
!779 = !DILocation(line: 22, column: 45, scope: !767, atomGroup: 959, atomRank: 2)
!780 = !DILocation(line: 22, column: 54, scope: !767, atomGroup: 959, atomRank: 1)
!781 = !DILocation(line: 22, column: 81, scope: !767, atomGroup: 960, atomRank: 2)
!782 = !DILocation(line: 22, column: 89, scope: !767, atomGroup: 960, atomRank: 1)
!783 = !DILocation(line: 22, column: 114, scope: !767, atomGroup: 961, atomRank: 2)
!784 = !DILocation(line: 22, column: 54, scope: !767, atomGroup: 961, atomRank: 1)
!785 = !DILocation(line: 22, column: 19, scope: !768, atomGroup: 962, atomRank: 2)
!786 = !DILocation(line: 22, column: 14, scope: !768, atomGroup: 963, atomRank: 1)
!787 = !DILocation(line: 22, column: 5, scope: !754, atomGroup: 964, atomRank: 1)
!788 = distinct !{!788, !789, !790}
!789 = !DILocation(line: 22, column: 5, scope: !754)
!790 = !DILocation(line: 22, column: 131, scope: !754)
!791 = !DILocation(line: 24, column: 1, scope: !754, atomGroup: 13, atomRank: 1)
!792 = distinct !DISubprogram(name: "Port_BloodProgressClear", scope: !407, file: !407, line: 25, type: !527, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !793, keyInstructions: true)
!793 = !{!794}
!794 = !DILocalVariable(name: "i", scope: !792, file: !407, line: 27, type: !12)
!795 = !DILocation(line: 26, column: 24, scope: !792, atomGroup: 1, atomRank: 1)
!796 = !DILocation(line: 0, scope: !792)
!797 = !DILocation(line: 27, column: 11, scope: !792, atomGroup: 153, atomRank: 1)
!798 = !DILocation(line: 27, column: 29, scope: !799)
!799 = distinct !DILexicalBlock(scope: !800, file: !407, line: 27, column: 28)
!800 = distinct !DILexicalBlock(scope: !792, file: !407, line: 27, column: 11)
!801 = !DILocation(line: 27, column: 50, scope: !799, atomGroup: 5, atomRank: 1)
!802 = !DILocation(line: 27, column: 79, scope: !799)
!803 = !DILocation(line: 27, column: 102, scope: !799, atomGroup: 7, atomRank: 1)
!804 = !DILocation(line: 27, column: 54, scope: !799)
!805 = !DILocation(line: 27, column: 78, scope: !799, atomGroup: 6, atomRank: 1)
!806 = !DILocation(line: 27, column: 25, scope: !800, atomGroup: 8, atomRank: 2)
!807 = !DILocation(line: 27, column: 50, scope: !799, atomGroup: 965, atomRank: 1)
!808 = !DILocation(line: 27, column: 102, scope: !799, atomGroup: 966, atomRank: 1)
!809 = !DILocation(line: 27, column: 78, scope: !799, atomGroup: 967, atomRank: 1)
!810 = !DILocation(line: 27, column: 25, scope: !800, atomGroup: 968, atomRank: 2)
!811 = !DILocation(line: 27, column: 20, scope: !800, atomGroup: 969, atomRank: 1)
!812 = !DILocation(line: 27, column: 11, scope: !792, atomGroup: 970, atomRank: 1)
!813 = distinct !{!813, !814, !815}
!814 = !DILocation(line: 27, column: 11, scope: !792)
!815 = !DILocation(line: 27, column: 106, scope: !792)
!816 = !DILocalVariable(name: "i", scope: !817, file: !504, line: 20, type: !12)
!817 = distinct !DISubprogram(name: "BloodProgress_Clear", scope: !504, file: !504, line: 19, type: !818, scopeLine: 19, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !821, keyInstructions: true)
!818 = !DISubroutineType(types: !819)
!819 = !{null, !820}
!820 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !503, size: 64)
!821 = !{!822, !816}
!822 = !DILocalVariable(name: "s", arg: 1, scope: !817, file: !504, line: 19, type: !820)
!823 = !DILocation(line: 0, scope: !817, inlinedAt: !824)
!824 = distinct !DILocation(line: 28, column: 5, scope: !792)
!825 = !DILocation(line: 20, column: 30, scope: !826, inlinedAt: !824)
!826 = distinct !DILexicalBlock(scope: !827, file: !504, line: 20, column: 29)
!827 = distinct !DILexicalBlock(scope: !817, file: !504, line: 20, column: 11)
!828 = !DILocation(line: 20, column: 48, scope: !826, inlinedAt: !824, atomGroup: 4, atomRank: 1)
!829 = !DILocation(line: 20, column: 63, scope: !826, inlinedAt: !824)
!830 = !DILocation(line: 20, column: 68, scope: !826, inlinedAt: !824, atomGroup: 5, atomRank: 1)
!831 = !DILocation(line: 20, column: 48, scope: !826, inlinedAt: !824, atomGroup: 971, atomRank: 1)
!832 = !DILocation(line: 20, column: 68, scope: !826, inlinedAt: !824, atomGroup: 972, atomRank: 1)
!833 = !DILocation(line: 20, column: 48, scope: !826, inlinedAt: !824, atomGroup: 976, atomRank: 1)
!834 = !DILocation(line: 20, column: 68, scope: !826, inlinedAt: !824, atomGroup: 977, atomRank: 1)
!835 = !DILocation(line: 20, column: 48, scope: !826, inlinedAt: !824, atomGroup: 981, atomRank: 1)
!836 = !DILocation(line: 20, column: 68, scope: !826, inlinedAt: !824, atomGroup: 982, atomRank: 1)
!837 = !DILocation(line: 20, column: 48, scope: !826, inlinedAt: !824, atomGroup: 986, atomRank: 1)
!838 = !DILocation(line: 20, column: 68, scope: !826, inlinedAt: !824, atomGroup: 987, atomRank: 1)
!839 = !DILocation(line: 20, column: 26, scope: !827, inlinedAt: !824, atomGroup: 988, atomRank: 2)
!840 = !DILocation(line: 20, column: 20, scope: !827, inlinedAt: !824, atomGroup: 989, atomRank: 1)
!841 = !DILocation(line: 20, column: 11, scope: !817, inlinedAt: !824, atomGroup: 990, atomRank: 1)
!842 = distinct !{!842, !843, !844}
!843 = !DILocation(line: 20, column: 11, scope: !817, inlinedAt: !824)
!844 = !DILocation(line: 20, column: 71, scope: !817, inlinedAt: !824)
!845 = !DILocation(line: 29, column: 1, scope: !792, atomGroup: 10, atomRank: 1)
!846 = distinct !DISubprogram(name: "Port_BloodProgressTick", scope: !407, file: !407, line: 32, type: !527, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !847, keyInstructions: true)
!847 = !{!848, !849, !852, !854, !856, !857, !858, !859, !860, !861, !862, !863, !864, !866, !869, !870, !871, !872, !873, !876, !877, !880}
!848 = !DILocalVariable(name: "i", scope: !846, file: !407, line: 37, type: !12)
!849 = !DILocalVariable(name: "c", scope: !850, file: !407, line: 40, type: !234)
!850 = distinct !DILexicalBlock(scope: !851, file: !407, line: 39, column: 23)
!851 = distinct !DILexicalBlock(scope: !846, file: !407, line: 39, column: 5)
!852 = !DILocalVariable(name: "m", scope: !850, file: !407, line: 40, type: !853)
!853 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !253, size: 32)
!854 = !DILocalVariable(name: "g", scope: !850, file: !407, line: 40, type: !855)
!855 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !270, size: 32)
!856 = !DILocalVariable(name: "level", scope: !850, file: !407, line: 40, type: !12)
!857 = !DILocalVariable(name: "prior", scope: !850, file: !407, line: 40, type: !12)
!858 = !DILocalVariable(name: "r", scope: !850, file: !407, line: 40, type: !12)
!859 = !DILocalVariable(name: "b", scope: !850, file: !407, line: 40, type: !12)
!860 = !DILocalVariable(name: "green", scope: !850, file: !407, line: 40, type: !12)
!861 = !DILocalVariable(name: "p", scope: !850, file: !407, line: 40, type: !19)
!862 = !DILocalVariable(name: "d", scope: !850, file: !407, line: 40, type: !19)
!863 = !DILocalVariable(name: "h", scope: !850, file: !407, line: 40, type: !24)
!864 = !DILocalVariable(name: "review", scope: !865, file: !407, line: 48, type: !12)
!865 = distinct !DILexicalBlock(scope: !850, file: !407, line: 48, column: 9)
!866 = !DILocalVariable(name: "__r2l1", scope: !867, file: !407, line: 63, type: !12)
!867 = distinct !DILexicalBlock(scope: !868, file: !407, line: 63, column: 20)
!868 = distinct !DILexicalBlock(scope: !850, file: !407, line: 60, column: 12)
!869 = !DILocalVariable(name: "__r2l2", scope: !867, file: !407, line: 63, type: !31)
!870 = !DILocalVariable(name: "__r2l3", scope: !867, file: !407, line: 63, type: !31)
!871 = !DILocalVariable(name: "__r2l4", scope: !867, file: !407, line: 63, type: !14)
!872 = !DILocalVariable(name: "__r2l5", scope: !867, file: !407, line: 63, type: !820)
!873 = !DILocalVariable(name: "name", scope: !874, file: !407, line: 71, type: !875)
!874 = distinct !DILexicalBlock(scope: !850, file: !407, line: 71, column: 9)
!875 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !693, size: 32)
!876 = !DILocalVariable(name: "profile", scope: !874, file: !407, line: 71, type: !12)
!877 = !DILocalVariable(name: "left", scope: !878, file: !407, line: 91, type: !19)
!878 = distinct !DILexicalBlock(scope: !879, file: !407, line: 89, column: 30)
!879 = distinct !DILexicalBlock(scope: !850, file: !407, line: 89, column: 12)
!880 = !DILocalVariable(name: "right", scope: !878, file: !407, line: 91, type: !19)
!881 = distinct !DIAssignID()
!882 = !DILocation(line: 0, scope: !850)
!883 = distinct !DIAssignID()
!884 = distinct !DIAssignID()
!885 = !DILocation(line: 0, scope: !878)
!886 = distinct !DIAssignID()
!887 = !DILocation(line: 25, column: 15, scope: !539, inlinedAt: !888, atomGroup: 1, atomRank: 2)
!888 = distinct !DILocation(line: 38, column: 5, scope: !846)
!889 = !DILocation(line: 0, scope: !539, inlinedAt: !888)
!890 = !DILocation(line: 26, column: 10, scope: !891, inlinedAt: !888, atomGroup: 2, atomRank: 2)
!891 = distinct !DILexicalBlock(scope: !539, file: !2, line: 26, column: 9)
!892 = !DILocation(line: 26, column: 9, scope: !891, inlinedAt: !888, atomGroup: 2, atomRank: 1)
!893 = !DILocation(line: 27, column: 10, scope: !894, inlinedAt: !888)
!894 = distinct !DILexicalBlock(scope: !539, file: !2, line: 27, column: 9)
!895 = !DILocation(line: 27, column: 9, scope: !894, inlinedAt: !888, atomGroup: 4, atomRank: 1)
!896 = !DILocation(line: 27, column: 32, scope: !897, inlinedAt: !888, atomGroup: 5, atomRank: 1)
!897 = distinct !DILexicalBlock(scope: !894, file: !2, line: 27, column: 21)
!898 = !DILocation(line: 27, column: 49, scope: !897, inlinedAt: !888, atomGroup: 6, atomRank: 1)
!899 = !DILocation(line: 27, column: 70, scope: !897, inlinedAt: !888, atomGroup: 7, atomRank: 1)
!900 = !DILocation(line: 27, column: 88, scope: !897, inlinedAt: !888, atomGroup: 8, atomRank: 1)
!901 = !DILocation(line: 27, column: 91, scope: !897, inlinedAt: !888)
!902 = !DILocation(line: 28, column: 9, scope: !903, inlinedAt: !888)
!903 = distinct !DILexicalBlock(scope: !539, file: !2, line: 28, column: 9)
!904 = !DILocation(line: 28, column: 28, scope: !903, inlinedAt: !888)
!905 = !DILocation(line: 28, column: 26, scope: !903, inlinedAt: !888, atomGroup: 9, atomRank: 2)
!906 = !DILocation(line: 28, column: 26, scope: !903, inlinedAt: !888, atomGroup: 9, atomRank: 1)
!907 = !DILocation(line: 28, column: 49, scope: !908, inlinedAt: !888, atomGroup: 10, atomRank: 2)
!908 = distinct !DILexicalBlock(scope: !903, file: !2, line: 28, column: 38)
!909 = !DILocation(line: 28, column: 48, scope: !908, inlinedAt: !888, atomGroup: 10, atomRank: 1)
!910 = !DILocation(line: 28, column: 127, scope: !908, inlinedAt: !888)
!911 = !DILocation(line: 28, column: 148, scope: !908, inlinedAt: !888)
!912 = !DILocation(line: 28, column: 67, scope: !908, inlinedAt: !888)
!913 = !DILocation(line: 28, column: 163, scope: !908, inlinedAt: !888)
!914 = !DILocation(line: 29, column: 9, scope: !915, inlinedAt: !888)
!915 = distinct !DILexicalBlock(scope: !539, file: !2, line: 29, column: 9)
!916 = !DILocation(line: 29, column: 26, scope: !915, inlinedAt: !888, atomGroup: 11, atomRank: 2)
!917 = !DILocation(line: 30, column: 8, scope: !526, inlinedAt: !888, atomGroup: 13, atomRank: 2)
!918 = !DILocation(line: 0, scope: !526, inlinedAt: !888)
!919 = !DILocation(line: 30, column: 27, scope: !526, inlinedAt: !888, atomGroup: 14, atomRank: 2)
!920 = !DILocation(line: 30, column: 46, scope: !921, inlinedAt: !888, atomGroup: 15, atomRank: 2)
!921 = distinct !DILexicalBlock(scope: !526, file: !2, line: 30, column: 45)
!922 = !DILocation(line: 30, column: 48, scope: !921, inlinedAt: !888, atomGroup: 15, atomRank: 1)
!923 = !DILocation(line: 31, column: 7, scope: !526, inlinedAt: !888, atomGroup: 18, atomRank: 2)
!924 = !DILocation(line: 31, column: 38, scope: !526, inlinedAt: !888, atomGroup: 19, atomRank: 2)
!925 = !DILocation(line: 31, column: 72, scope: !926, inlinedAt: !888, atomGroup: 20, atomRank: 2)
!926 = distinct !DILexicalBlock(scope: !526, file: !2, line: 31, column: 71)
!927 = !DILocation(line: 31, column: 73, scope: !926, inlinedAt: !888, atomGroup: 20, atomRank: 1)
!928 = !DILocation(line: 32, column: 23, scope: !929, inlinedAt: !888)
!929 = distinct !DILexicalBlock(scope: !526, file: !2, line: 32, column: 8)
!930 = !DILocation(line: 32, column: 23, scope: !929, inlinedAt: !888, atomGroup: 23, atomRank: 2)
!931 = !DILocation(line: 32, column: 23, scope: !929, inlinedAt: !888, atomGroup: 23, atomRank: 1)
!932 = !DILocation(line: 32, column: 25, scope: !929, inlinedAt: !888, atomGroup: 24, atomRank: 2)
!933 = !DILocation(line: 32, column: 25, scope: !929, inlinedAt: !888, atomGroup: 24, atomRank: 1)
!934 = !DILocation(line: 33, column: 12, scope: !935, inlinedAt: !888)
!935 = distinct !DILexicalBlock(scope: !929, file: !2, line: 32, column: 29)
!936 = !DILocation(line: 33, column: 17, scope: !935, inlinedAt: !888, atomGroup: 25, atomRank: 1)
!937 = !DILocation(line: 33, column: 34, scope: !935, inlinedAt: !888, atomGroup: 26, atomRank: 2)
!938 = !DILocation(line: 33, column: 28, scope: !935, inlinedAt: !888)
!939 = !DILocation(line: 33, column: 33, scope: !935, inlinedAt: !888, atomGroup: 26, atomRank: 1)
!940 = !DILocation(line: 33, column: 67, scope: !935, inlinedAt: !888)
!941 = !DILocation(line: 33, column: 67, scope: !935, inlinedAt: !888, atomGroup: 27, atomRank: 2)
!942 = !DILocation(line: 33, column: 61, scope: !935, inlinedAt: !888)
!943 = !DILocation(line: 33, column: 63, scope: !935, inlinedAt: !888, atomGroup: 27, atomRank: 1)
!944 = !DILocation(line: 33, column: 82, scope: !935, inlinedAt: !888)
!945 = !DILocation(line: 33, column: 82, scope: !935, inlinedAt: !888, atomGroup: 28, atomRank: 2)
!946 = !DILocation(line: 33, column: 76, scope: !935, inlinedAt: !888)
!947 = !DILocation(line: 33, column: 78, scope: !935, inlinedAt: !888, atomGroup: 28, atomRank: 1)
!948 = !DILocation(line: 34, column: 69, scope: !935, inlinedAt: !888)
!949 = !DILocation(line: 34, column: 95, scope: !935, inlinedAt: !888)
!950 = !DILocation(line: 34, column: 101, scope: !935, inlinedAt: !888)
!951 = !DILocation(line: 34, column: 126, scope: !935, inlinedAt: !888)
!952 = !DILocation(line: 34, column: 132, scope: !935, inlinedAt: !888)
!953 = !DILocation(line: 34, column: 157, scope: !935, inlinedAt: !888)
!954 = !DILocation(line: 34, column: 9, scope: !935, inlinedAt: !888)
!955 = !DILocation(line: 36, column: 8, scope: !956, inlinedAt: !888)
!956 = distinct !DILexicalBlock(scope: !526, file: !2, line: 36, column: 8)
!957 = !DILocation(line: 35, column: 5, scope: !935, inlinedAt: !888)
!958 = !DILocation(line: 36, column: 23, scope: !956, inlinedAt: !888, atomGroup: 29, atomRank: 2)
!959 = !DILocation(line: 36, column: 28, scope: !956, inlinedAt: !888, atomGroup: 29, atomRank: 1)
!960 = !DILocation(line: 37, column: 18, scope: !961, inlinedAt: !888)
!961 = distinct !DILexicalBlock(scope: !956, file: !2, line: 36, column: 47)
!962 = !DILocation(line: 37, column: 18, scope: !961, inlinedAt: !888, atomGroup: 31, atomRank: 2)
!963 = !DILocation(line: 37, column: 12, scope: !961, inlinedAt: !888)
!964 = !DILocation(line: 37, column: 14, scope: !961, inlinedAt: !888, atomGroup: 31, atomRank: 1)
!965 = !DILocation(line: 38, column: 12, scope: !966, inlinedAt: !888)
!966 = distinct !DILexicalBlock(scope: !961, file: !2, line: 38, column: 12)
!967 = !DILocation(line: 38, column: 26, scope: !966, inlinedAt: !888, atomGroup: 32, atomRank: 2)
!968 = !DILocation(line: 38, column: 26, scope: !966, inlinedAt: !888, atomGroup: 32, atomRank: 1)
!969 = !DILocation(line: 38, column: 33, scope: !966, inlinedAt: !888)
!970 = !DILocation(line: 38, column: 41, scope: !966, inlinedAt: !888, atomGroup: 33, atomRank: 1)
!971 = !DILocation(line: 38, column: 30, scope: !966, inlinedAt: !888)
!972 = !DILocation(line: 39, column: 13, scope: !973, inlinedAt: !888)
!973 = distinct !DILexicalBlock(scope: !961, file: !2, line: 39, column: 12)
!974 = !DILocation(line: 39, column: 13, scope: !973, inlinedAt: !888, atomGroup: 34, atomRank: 2)
!975 = !DILocation(line: 39, column: 12, scope: !973, inlinedAt: !888, atomGroup: 34, atomRank: 1)
!976 = !DILocation(line: 39, column: 97, scope: !977, inlinedAt: !888)
!977 = distinct !DILexicalBlock(scope: !973, file: !2, line: 39, column: 52)
!978 = !DILocation(line: 39, column: 112, scope: !977, inlinedAt: !888)
!979 = !DILocation(line: 39, column: 53, scope: !977, inlinedAt: !888)
!980 = !DILocation(line: 39, column: 141, scope: !977, inlinedAt: !888, atomGroup: 35, atomRank: 1)
!981 = !DILocation(line: 39, column: 145, scope: !977, inlinedAt: !888, atomGroup: 36, atomRank: 1)
!982 = !DILocation(line: 40, column: 9, scope: !961, inlinedAt: !888)
!983 = !DILocation(line: 40, column: 36, scope: !961, inlinedAt: !888)
!984 = !DILocation(line: 41, column: 34, scope: !985, inlinedAt: !888)
!985 = distinct !DILexicalBlock(scope: !961, file: !2, line: 41, column: 9)
!986 = !DILocation(line: 42, column: 9, scope: !961, inlinedAt: !888)
!987 = !DILocation(line: 43, column: 45, scope: !961, inlinedAt: !888)
!988 = !DILocation(line: 43, column: 16, scope: !961, inlinedAt: !888, atomGroup: 42, atomRank: 2)
!989 = !DILocation(line: 43, column: 61, scope: !961, inlinedAt: !888)
!990 = !DILocation(line: 43, column: 102, scope: !961, inlinedAt: !888, atomGroup: 43, atomRank: 1)
!991 = !DILocation(line: 44, column: 79, scope: !961, inlinedAt: !888)
!992 = !DILocation(line: 44, column: 88, scope: !961, inlinedAt: !888)
!993 = !DILocation(line: 44, column: 113, scope: !961, inlinedAt: !888)
!994 = !DILocation(line: 44, column: 9, scope: !961, inlinedAt: !888)
!995 = !DILocation(line: 46, column: 8, scope: !996, inlinedAt: !888)
!996 = distinct !DILexicalBlock(scope: !526, file: !2, line: 46, column: 8)
!997 = !DILocation(line: 45, column: 5, scope: !961, inlinedAt: !888)
!998 = !DILocation(line: 46, column: 28, scope: !996, inlinedAt: !888, atomGroup: 44, atomRank: 1)
!999 = !DILocation(line: 47, column: 83, scope: !996, inlinedAt: !888)
!1000 = !DILocation(line: 47, column: 95, scope: !996, inlinedAt: !888)
!1001 = !DILocation(line: 47, column: 104, scope: !996, inlinedAt: !888)
!1002 = !DILocation(line: 47, column: 114, scope: !996, inlinedAt: !888)
!1003 = !DILocation(line: 47, column: 9, scope: !996, inlinedAt: !888)
!1004 = !DILocation(line: 49, column: 9, scope: !1005, inlinedAt: !888)
!1005 = distinct !DILexicalBlock(scope: !1006, file: !2, line: 49, column: 9)
!1006 = distinct !DILexicalBlock(scope: !526, file: !2, line: 48, column: 5)
!1007 = !DILocation(line: 49, column: 9, scope: !1005, inlinedAt: !888, atomGroup: 47, atomRank: 2)
!1008 = !DILocation(line: 49, column: 24, scope: !1005, inlinedAt: !888, atomGroup: 47, atomRank: 1)
!1009 = !DILocation(line: 49, column: 48, scope: !1005, inlinedAt: !888)
!1010 = !DILocation(line: 49, column: 58, scope: !1005, inlinedAt: !888)
!1011 = !DILocation(line: 49, column: 53, scope: !1005, inlinedAt: !888, atomGroup: 49, atomRank: 2)
!1012 = !DILocation(line: 50, column: 33, scope: !1013, inlinedAt: !888, atomGroup: 52, atomRank: 2)
!1013 = distinct !DILexicalBlock(scope: !1005, file: !2, line: 49, column: 84)
!1014 = !DILocation(line: 49, column: 64, scope: !1005, inlinedAt: !888, atomGroup: 49, atomRank: 1)
!1015 = !DILocation(line: 50, column: 13, scope: !1013, inlinedAt: !888, atomGroup: 51, atomRank: 1)
!1016 = !DILocation(line: 50, column: 29, scope: !1013, inlinedAt: !888, atomGroup: 52, atomRank: 1)
!1017 = !DILocation(line: 51, column: 77, scope: !1013, inlinedAt: !888)
!1018 = !DILocation(line: 51, column: 109, scope: !1013, inlinedAt: !888)
!1019 = !DILocation(line: 51, column: 8, scope: !1013, inlinedAt: !888)
!1020 = !DILocation(line: 52, column: 6, scope: !1013, inlinedAt: !888)
!1021 = !DILocation(line: 0, scope: !846)
!1022 = !DILocation(line: 39, column: 5, scope: !846, atomGroup: 418, atomRank: 1)
!1023 = !DILocation(line: 40, column: 132, scope: !850)
!1024 = !DILocation(line: 41, column: 9, scope: !850)
!1025 = !DILocation(line: 42, column: 34, scope: !850)
!1026 = !DILocation(line: 42, column: 57, scope: !850, atomGroup: 6, atomRank: 1)
!1027 = !DILocation(line: 42, column: 9, scope: !850)
!1028 = !DILocation(line: 42, column: 33, scope: !850, atomGroup: 5, atomRank: 1)
!1029 = !DILocation(line: 43, column: 34, scope: !850)
!1030 = !DILocation(line: 43, column: 30, scope: !850)
!1031 = !DILocation(line: 43, column: 28, scope: !850)
!1032 = !DILocation(line: 43, column: 28, scope: !850, atomGroup: 7, atomRank: 2)
!1033 = !DILocation(line: 43, column: 28, scope: !850, atomGroup: 7, atomRank: 1)
!1034 = !DILocation(line: 44, column: 13, scope: !1035)
!1035 = distinct !DILexicalBlock(scope: !850, file: !407, line: 44, column: 12)
!1036 = !DILocation(line: 44, column: 13, scope: !1035, atomGroup: 8, atomRank: 2)
!1037 = !DILocation(line: 44, column: 12, scope: !1035, atomGroup: 8, atomRank: 1)
!1038 = !DILocation(line: 45, column: 15, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !850, file: !407, line: 45, column: 12)
!1040 = !DILocation(line: 45, column: 13, scope: !1039, atomGroup: 10, atomRank: 2)
!1041 = !DILocation(line: 45, column: 33, scope: !1039, atomGroup: 10, atomRank: 1)
!1042 = !DILocation(line: 45, column: 39, scope: !1039, atomGroup: 11, atomRank: 3)
!1043 = !DILocation(line: 45, column: 39, scope: !1039, atomGroup: 11, atomRank: 2)
!1044 = !DILocation(line: 45, column: 38, scope: !1039, atomGroup: 12, atomRank: 2)
!1045 = !DILocation(line: 45, column: 33, scope: !1039, atomGroup: 12, atomRank: 1)
!1046 = !DILocation(line: 46, column: 11, scope: !850, atomGroup: 14, atomRank: 3)
!1047 = !DILocation(line: 46, column: 11, scope: !850, atomGroup: 14, atomRank: 2)
!1048 = !DILocation(line: 46, column: 36, scope: !850, atomGroup: 15, atomRank: 3)
!1049 = !DILocation(line: 46, column: 36, scope: !850, atomGroup: 15, atomRank: 2)
!1050 = !DILocation(line: 47, column: 13, scope: !1051, atomGroup: 16, atomRank: 2)
!1051 = distinct !DILexicalBlock(scope: !850, file: !407, line: 47, column: 12)
!1052 = !DILocation(line: 47, column: 14, scope: !1051, atomGroup: 16, atomRank: 1)
!1053 = !DILocation(line: 47, column: 23, scope: !1051)
!1054 = !DILocation(line: 47, column: 32, scope: !1051, atomGroup: 18, atomRank: 2)
!1055 = !DILocation(line: 47, column: 18, scope: !1051, atomGroup: 18, atomRank: 1)
!1056 = !DILocation(line: 48, column: 112, scope: !865)
!1057 = !DILocation(line: 48, column: 89, scope: !865, atomGroup: 20, atomRank: 2)
!1058 = !DILocation(line: 0, scope: !865)
!1059 = !DILocation(line: 49, column: 13, scope: !1060, atomGroup: 21, atomRank: 2)
!1060 = distinct !DILexicalBlock(scope: !865, file: !407, line: 49, column: 13)
!1061 = !DILocation(line: 49, column: 13, scope: !1060, atomGroup: 21, atomRank: 1)
!1062 = !DILocation(line: 52, column: 44, scope: !1063)
!1063 = distinct !DILexicalBlock(scope: !1060, file: !407, line: 49, column: 21)
!1064 = !DILocation(line: 52, column: 30, scope: !1063)
!1065 = !DILocation(line: 52, column: 61, scope: !1063, atomGroup: 23, atomRank: 2)
!1066 = !DILocation(line: 52, column: 55, scope: !1063, atomGroup: 23, atomRank: 1)
!1067 = !DILocation(line: 52, column: 53, scope: !1063)
!1068 = !DILocation(line: 52, column: 84, scope: !1063, atomGroup: 22, atomRank: 3)
!1069 = !DILocation(line: 52, column: 24, scope: !1063, atomGroup: 22, atomRank: 2)
!1070 = !DILocation(line: 52, column: 23, scope: !1063, atomGroup: 22, atomRank: 1)
!1071 = !DILocation(line: 54, column: 18, scope: !1072, atomGroup: 24, atomRank: 2)
!1072 = distinct !DILexicalBlock(scope: !1063, file: !407, line: 54, column: 17)
!1073 = !DILocation(line: 54, column: 21, scope: !1072, atomGroup: 24, atomRank: 1)
!1074 = !DILocation(line: 54, column: 49, scope: !1072)
!1075 = !DILocation(line: 54, column: 23, scope: !1072)
!1076 = !DILocation(line: 54, column: 23, scope: !1072, atomGroup: 25, atomRank: 2)
!1077 = !DILocation(line: 54, column: 58, scope: !1072, atomGroup: 25, atomRank: 1)
!1078 = !DILocation(line: 54, column: 63, scope: !1072)
!1079 = !DILocation(line: 54, column: 70, scope: !1072, atomGroup: 26, atomRank: 2)
!1080 = !DILocation(line: 54, column: 58, scope: !1072, atomGroup: 26, atomRank: 1)
!1081 = !DILocation(line: 55, column: 18, scope: !1072)
!1082 = !DILocation(line: 57, column: 49, scope: !850)
!1083 = !DILocalVariable(name: "s", arg: 1, scope: !1084, file: !504, line: 7, type: !1087)
!1084 = distinct !DISubprogram(name: "BloodProgress_Get", scope: !504, file: !504, line: 7, type: !1085, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1089, keyInstructions: true)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{!12, !1087, !16}
!1087 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1088, size: 64)
!1088 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !503)
!1089 = !{!1083, !1090, !1091}
!1090 = !DILocalVariable(name: "member", arg: 2, scope: !1084, file: !504, line: 7, type: !16)
!1091 = !DILocalVariable(name: "i", scope: !1084, file: !504, line: 8, type: !12)
!1092 = !DILocation(line: 0, scope: !1084, inlinedAt: !1093)
!1093 = distinct !DILocation(line: 57, column: 15, scope: !850)
!1094 = !DILocation(line: 8, column: 11, scope: !1084, inlinedAt: !1093, atomGroup: 169, atomRank: 1)
!1095 = !DILocation(line: 8, column: 40, scope: !1096, inlinedAt: !1093)
!1096 = distinct !DILexicalBlock(scope: !1097, file: !504, line: 8, column: 32)
!1097 = distinct !DILexicalBlock(scope: !1084, file: !504, line: 8, column: 11)
!1098 = !DILocation(line: 8, column: 52, scope: !1096, inlinedAt: !1093)
!1099 = !DILocation(line: 8, column: 58, scope: !1096, inlinedAt: !1093, atomGroup: 5, atomRank: 2)
!1100 = !DILocation(line: 8, column: 38, scope: !1096, inlinedAt: !1093, atomGroup: 5, atomRank: 1)
!1101 = !DILocation(line: 8, column: 86, scope: !1096, inlinedAt: !1093)
!1102 = !DILocation(line: 8, column: 86, scope: !1096, inlinedAt: !1093, atomGroup: 6, atomRank: 2)
!1103 = !DILocation(line: 8, column: 67, scope: !1096, inlinedAt: !1093, atomGroup: 6, atomRank: 1)
!1104 = !DILocation(line: 8, column: 58, scope: !1096, inlinedAt: !1093, atomGroup: 991, atomRank: 2)
!1105 = !DILocation(line: 8, column: 38, scope: !1096, inlinedAt: !1093, atomGroup: 991, atomRank: 1)
!1106 = !DILocation(line: 8, column: 58, scope: !1096, inlinedAt: !1093, atomGroup: 995, atomRank: 2)
!1107 = !DILocation(line: 8, column: 38, scope: !1096, inlinedAt: !1093, atomGroup: 995, atomRank: 1)
!1108 = !DILocation(line: 8, column: 58, scope: !1096, inlinedAt: !1093, atomGroup: 999, atomRank: 2)
!1109 = !DILocation(line: 8, column: 38, scope: !1096, inlinedAt: !1093, atomGroup: 999, atomRank: 1)
!1110 = !DILocation(line: 8, column: 58, scope: !1096, inlinedAt: !1093, atomGroup: 1003, atomRank: 2)
!1111 = !DILocation(line: 8, column: 38, scope: !1096, inlinedAt: !1093, atomGroup: 1003, atomRank: 1)
!1112 = !DILocation(line: 8, column: 26, scope: !1097, inlinedAt: !1093, atomGroup: 1004, atomRank: 2)
!1113 = !DILocation(line: 8, column: 20, scope: !1097, inlinedAt: !1093, atomGroup: 1005, atomRank: 1)
!1114 = !DILocation(line: 8, column: 11, scope: !1084, inlinedAt: !1093, atomGroup: 1006, atomRank: 1)
!1115 = distinct !{!1115, !1116, !1117}
!1116 = !DILocation(line: 8, column: 11, scope: !1084, inlinedAt: !1093)
!1117 = !DILocation(line: 8, column: 86, scope: !1084, inlinedAt: !1093)
!1118 = !DILocation(line: 8, scope: !1084, inlinedAt: !1093, atomGroup: 6, atomRank: 1)
!1119 = !DILocation(line: 60, column: 15, scope: !868)
!1120 = !DILocation(line: 60, column: 21, scope: !868, atomGroup: 28, atomRank: 2)
!1121 = !DILocation(line: 60, column: 24, scope: !868, atomGroup: 28, atomRank: 1)
!1122 = !DILocation(line: 60, column: 26, scope: !868)
!1123 = !DILocation(line: 60, column: 26, scope: !868, atomGroup: 29, atomRank: 2)
!1124 = !DILocation(line: 60, column: 24, scope: !868, atomGroup: 29, atomRank: 1)
!1125 = !DILocation(line: 61, column: 33, scope: !868)
!1126 = !DILocation(line: 61, column: 19, scope: !868)
!1127 = !DILocation(line: 61, column: 19, scope: !868, atomGroup: 31, atomRank: 2)
!1128 = !DILocation(line: 61, column: 19, scope: !868, atomGroup: 31, atomRank: 1)
!1129 = !DILocation(line: 61, column: 13, scope: !868)
!1130 = !DILocation(line: 63, column: 58, scope: !867)
!1131 = !DILocation(line: 63, column: 44, scope: !867, atomGroup: 33, atomRank: 2)
!1132 = !DILocation(line: 0, scope: !867)
!1133 = !DILocation(line: 63, column: 92, scope: !867, atomGroup: 34, atomRank: 2)
!1134 = !DILocation(line: 63, column: 129, scope: !867, atomGroup: 35, atomRank: 2)
!1135 = !DILocalVariable(name: "s", arg: 1, scope: !1136, file: !504, line: 22, type: !820)
!1136 = distinct !DISubprogram(name: "BloodProgress_Update", scope: !504, file: !504, line: 22, type: !1137, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1139, keyInstructions: true)
!1137 = !DISubroutineType(types: !1138)
!1138 = !{!12, !820, !16, !12, !12, !12}
!1139 = !{!1135, !1140, !1141, !1142, !1143, !1144, !1145, !1146}
!1140 = !DILocalVariable(name: "member", arg: 2, scope: !1136, file: !504, line: 22, type: !16)
!1141 = !DILocalVariable(name: "health", arg: 3, scope: !1136, file: !504, line: 22, type: !12)
!1142 = !DILocalVariable(name: "maximum", arg: 4, scope: !1136, file: !504, line: 22, type: !12)
!1143 = !DILocalVariable(name: "excluded", arg: 5, scope: !1136, file: !504, line: 22, type: !12)
!1144 = !DILocalVariable(name: "i", scope: !1136, file: !504, line: 23, type: !12)
!1145 = !DILocalVariable(name: "empty", scope: !1136, file: !504, line: 23, type: !12)
!1146 = !DILocalVariable(name: "level", scope: !1136, file: !504, line: 23, type: !12)
!1147 = !DILocation(line: 0, scope: !1136, inlinedAt: !1148)
!1148 = distinct !DILocation(line: 63, column: 209, scope: !867)
!1149 = !DILocation(line: 24, column: 15, scope: !1150, inlinedAt: !1148, atomGroup: 2, atomRank: 1)
!1150 = distinct !DILexicalBlock(scope: !1136, file: !504, line: 24, column: 8)
!1151 = !DILocation(line: 26, column: 12, scope: !1152, inlinedAt: !1148)
!1152 = distinct !DILexicalBlock(scope: !1153, file: !504, line: 26, column: 12)
!1153 = distinct !DILexicalBlock(scope: !1154, file: !504, line: 25, column: 24)
!1154 = distinct !DILexicalBlock(scope: !1136, file: !504, line: 25, column: 5)
!1155 = !DILocation(line: 26, column: 24, scope: !1152, inlinedAt: !1148)
!1156 = !DILocation(line: 26, column: 30, scope: !1152, inlinedAt: !1148, atomGroup: 8, atomRank: 2)
!1157 = !DILocation(line: 26, column: 30, scope: !1152, inlinedAt: !1148, atomGroup: 8, atomRank: 1)
!1158 = !DILocation(line: 25, column: 20, scope: !1154, inlinedAt: !1148, atomGroup: 13, atomRank: 2)
!1159 = !DILocation(line: 26, column: 30, scope: !1152, inlinedAt: !1148, atomGroup: 1007, atomRank: 2)
!1160 = !DILocation(line: 26, column: 30, scope: !1152, inlinedAt: !1148, atomGroup: 1007, atomRank: 1)
!1161 = !DILocation(line: 27, column: 17, scope: !1162, inlinedAt: !1148, atomGroup: 10, atomRank: 2)
!1162 = distinct !DILexicalBlock(scope: !1153, file: !504, line: 27, column: 12)
!1163 = !DILocation(line: 27, column: 19, scope: !1162, inlinedAt: !1148, atomGroup: 10, atomRank: 1)
!1164 = !DILocation(line: 27, column: 17, scope: !1162, inlinedAt: !1148, atomGroup: 1008, atomRank: 2)
!1165 = !DILocation(line: 27, column: 19, scope: !1162, inlinedAt: !1148, atomGroup: 1008, atomRank: 1)
!1166 = !DILocation(line: 25, column: 20, scope: !1154, inlinedAt: !1148, atomGroup: 1009, atomRank: 2)
!1167 = !DILocation(line: 25, column: 14, scope: !1154, inlinedAt: !1148, atomGroup: 1010, atomRank: 1)
!1168 = !DILocation(line: 25, column: 5, scope: !1136, inlinedAt: !1148, atomGroup: 1011, atomRank: 1)
!1169 = distinct !{!1169, !1170, !1171}
!1170 = !DILocation(line: 25, column: 5, scope: !1136, inlinedAt: !1148)
!1171 = !DILocation(line: 28, column: 5, scope: !1136, inlinedAt: !1148)
!1172 = !DILocation(line: 30, column: 24, scope: !1173, inlinedAt: !1148, atomGroup: 16, atomRank: 2)
!1173 = distinct !DILexicalBlock(scope: !1174, file: !504, line: 30, column: 19)
!1174 = distinct !DILexicalBlock(scope: !1175, file: !504, line: 30, column: 15)
!1175 = distinct !DILexicalBlock(scope: !1136, file: !504, line: 30, column: 8)
!1176 = !DILocation(line: 30, column: 26, scope: !1173, inlinedAt: !1148, atomGroup: 16, atomRank: 1)
!1177 = !DILocation(line: 30, column: 54, scope: !1174, inlinedAt: !1148)
!1178 = !DILocation(line: 30, column: 72, scope: !1174, inlinedAt: !1148, atomGroup: 20, atomRank: 1)
!1179 = !DILocation(line: 31, column: 8, scope: !1180, inlinedAt: !1148, atomGroup: 287, atomRank: 1)
!1180 = distinct !DILexicalBlock(scope: !1136, file: !504, line: 31, column: 8)
!1181 = !DILocation(line: 31, column: 8, scope: !1180, inlinedAt: !1148, atomGroup: 21, atomRank: 2)
!1182 = !DILocation(line: 31, column: 8, scope: !1180, inlinedAt: !1148, atomGroup: 21, atomRank: 1)
!1183 = !DILocalVariable(name: "health", arg: 1, scope: !1184, file: !504, line: 10, type: !12)
!1184 = distinct !DISubprogram(name: "BloodProgress_Level", scope: !504, file: !504, line: 10, type: !755, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1185, keyInstructions: true)
!1185 = !{!1183, !1186, !1187}
!1186 = !DILocalVariable(name: "maximum", arg: 2, scope: !1184, file: !504, line: 10, type: !12)
!1187 = !DILocalVariable(name: "lost", scope: !1184, file: !504, line: 11, type: !13)
!1188 = !DILocation(line: 0, scope: !1184, inlinedAt: !1189)
!1189 = distinct !DILocation(line: 32, column: 11, scope: !1136, inlinedAt: !1148)
!1190 = !DILocation(line: 13, column: 10, scope: !1184, inlinedAt: !1189)
!1191 = !DILocation(line: 13, column: 29, scope: !1184, inlinedAt: !1189)
!1192 = !DILocation(line: 13, column: 28, scope: !1184, inlinedAt: !1189, atomGroup: 3, atomRank: 2)
!1193 = !DILocation(line: 14, column: 12, scope: !1194, inlinedAt: !1189)
!1194 = distinct !DILexicalBlock(scope: !1184, file: !504, line: 14, column: 8)
!1195 = !DILocation(line: 14, column: 25, scope: !1194, inlinedAt: !1189)
!1196 = !DILocation(line: 14, column: 16, scope: !1194, inlinedAt: !1189, atomGroup: 4, atomRank: 2)
!1197 = !DILocation(line: 14, column: 16, scope: !1194, inlinedAt: !1189, atomGroup: 4, atomRank: 1)
!1198 = !DILocation(line: 15, column: 25, scope: !1199, inlinedAt: !1189)
!1199 = distinct !DILexicalBlock(scope: !1184, file: !504, line: 15, column: 8)
!1200 = !DILocation(line: 15, column: 16, scope: !1199, inlinedAt: !1189, atomGroup: 6, atomRank: 2)
!1201 = !DILocation(line: 15, column: 16, scope: !1199, inlinedAt: !1189, atomGroup: 6, atomRank: 1)
!1202 = !DILocation(line: 16, column: 25, scope: !1203, inlinedAt: !1189)
!1203 = distinct !DILexicalBlock(scope: !1184, file: !504, line: 16, column: 8)
!1204 = !DILocation(line: 16, column: 16, scope: !1203, inlinedAt: !1189, atomGroup: 8, atomRank: 2)
!1205 = !DILocation(line: 33, column: 14, scope: !1206, inlinedAt: !1148)
!1206 = distinct !DILexicalBlock(scope: !1136, file: !504, line: 33, column: 8)
!1207 = !DILocation(line: 33, column: 26, scope: !1206, inlinedAt: !1148)
!1208 = !DILocation(line: 33, column: 13, scope: !1206, inlinedAt: !1148, atomGroup: 24, atomRank: 2)
!1209 = !DILocation(line: 33, column: 13, scope: !1206, inlinedAt: !1148, atomGroup: 24, atomRank: 1)
!1210 = !DILocation(line: 33, column: 49, scope: !1206, inlinedAt: !1148, atomGroup: 25, atomRank: 1)
!1211 = !DILocation(line: 33, column: 32, scope: !1206, inlinedAt: !1148)
!1212 = !DILocation(line: 0, scope: !868)
!1213 = !DILocation(line: 64, column: 19, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !850, file: !407, line: 64, column: 12)
!1215 = !DILocation(line: 64, column: 17, scope: !1214, atomGroup: 38, atomRank: 2)
!1216 = !DILocation(line: 64, column: 17, scope: !1214, atomGroup: 38, atomRank: 1)
!1217 = !DILocation(line: 66, column: 68, scope: !1218)
!1218 = distinct !DILexicalBlock(scope: !1214, file: !407, line: 64, column: 41)
!1219 = !DILocation(line: 66, column: 78, scope: !1218)
!1220 = !DILocation(line: 66, column: 13, scope: !1218)
!1221 = !DILocation(line: 67, column: 34, scope: !1218, atomGroup: 39, atomRank: 1)
!1222 = !DILocation(line: 68, column: 9, scope: !1218)
!1223 = !DILocation(line: 69, column: 13, scope: !1224)
!1224 = distinct !DILexicalBlock(scope: !850, file: !407, line: 69, column: 12)
!1225 = !DILocation(line: 69, column: 13, scope: !1224, atomGroup: 40, atomRank: 2)
!1226 = !DILocation(line: 69, column: 30, scope: !1224, atomGroup: 40, atomRank: 1)
!1227 = !DILocation(line: 70, column: 24, scope: !850)
!1228 = !DILocalVariable(name: "chara", arg: 1, scope: !1229, file: !569, line: 105, type: !12)
!1229 = distinct !DISubprogram(name: "Blood_Color", scope: !569, file: !569, line: 105, type: !1230, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1233, keyInstructions: true)
!1230 = !DISubroutineType(types: !1231)
!1231 = !{null, !12, !1232, !1232, !1232}
!1232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!1233 = !{!1228, !1234, !1235, !1236, !1237, !1238, !1239, !1240}
!1234 = !DILocalVariable(name: "r", arg: 2, scope: !1229, file: !569, line: 105, type: !1232)
!1235 = !DILocalVariable(name: "g", arg: 3, scope: !1229, file: !569, line: 105, type: !1232)
!1236 = !DILocalVariable(name: "b", arg: 4, scope: !1229, file: !569, line: 105, type: !1232)
!1237 = !DILocalVariable(name: "n", scope: !1229, file: !569, line: 106, type: !692)
!1238 = !DILocalVariable(name: "R", scope: !1229, file: !569, line: 107, type: !12)
!1239 = !DILocalVariable(name: "G", scope: !1229, file: !569, line: 107, type: !12)
!1240 = !DILocalVariable(name: "B", scope: !1229, file: !569, line: 107, type: !12)
!1241 = !DILocation(line: 0, scope: !1229, inlinedAt: !1242)
!1242 = distinct !DILocation(line: 70, column: 9, scope: !850)
!1243 = !DILocation(line: 106, column: 21, scope: !1229, inlinedAt: !1242, atomGroup: 1, atomRank: 2)
!1244 = !DILocation(line: 108, column: 11, scope: !1245, inlinedAt: !1242, atomGroup: 5, atomRank: 2)
!1245 = distinct !DILexicalBlock(scope: !1229, file: !569, line: 108, column: 9)
!1246 = !DILocation(line: 108, column: 11, scope: !1245, inlinedAt: !1242, atomGroup: 5, atomRank: 1)
!1247 = !DILocalVariable(name: "n", scope: !1248, file: !569, line: 39, type: !1255)
!1248 = distinct !DISubprogram(name: "blood_has", scope: !569, file: !569, line: 38, type: !1249, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1251, keyInstructions: true)
!1249 = !DISubroutineType(types: !1250)
!1250 = !{!12, !692, !692}
!1251 = !{!1252, !1253, !1254, !1247, !1257}
!1252 = !DILocalVariable(name: "name", arg: 1, scope: !1248, file: !569, line: 38, type: !692)
!1253 = !DILocalVariable(name: "key", arg: 2, scope: !1248, file: !569, line: 38, type: !692)
!1254 = !DILocalVariable(name: "i", scope: !1248, file: !569, line: 39, type: !1255)
!1255 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !1256, line: 18, baseType: !362)
!1256 = !DIFile(filename: "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h", directory: "")
!1257 = !DILocalVariable(name: "k", scope: !1258, file: !569, line: 45, type: !1255)
!1258 = distinct !DILexicalBlock(scope: !1259, file: !569, line: 44, column: 39)
!1259 = distinct !DILexicalBlock(scope: !1248, file: !569, line: 44, column: 5)
!1260 = !DILocation(line: 0, scope: !1248, inlinedAt: !1261)
!1261 = distinct !DILocation(line: 109, column: 13, scope: !1262, inlinedAt: !1242)
!1262 = distinct !DILexicalBlock(scope: !1263, file: !569, line: 109, column: 13)
!1263 = distinct !DILexicalBlock(scope: !1245, file: !569, line: 108, column: 26)
!1264 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1261)
!1265 = distinct !DILexicalBlock(scope: !1248, file: !569, line: 41, column: 9)
!1266 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1261, atomGroup: 6, atomRank: 2)
!1267 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1261, atomGroup: 6, atomRank: 1)
!1268 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1261, atomGroup: 19, atomRank: 2)
!1269 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1261)
!1270 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1261, atomGroup: 10, atomRank: 1)
!1271 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1261, atomGroup: 11, atomRank: 1)
!1272 = distinct !{!1272, !1273, !1274}
!1273 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1261)
!1274 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1261)
!1275 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1261)
!1276 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1261, atomGroup: 170, atomRank: 1)
!1277 = !DILocation(line: 0, scope: !1258, inlinedAt: !1261)
!1278 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1261)
!1279 = !DILocalVariable(name: "c", arg: 1, scope: !1280, file: !569, line: 33, type: !12)
!1280 = distinct !DISubprogram(name: "blood_lower", scope: !569, file: !569, line: 33, type: !1281, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1283, keyInstructions: true)
!1281 = !DISubroutineType(types: !1282)
!1282 = !{!12, !12}
!1283 = !{!1279}
!1284 = !DILocation(line: 0, scope: !1280, inlinedAt: !1285)
!1285 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1261)
!1286 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1285, atomGroup: 2, atomRank: 1)
!1287 = !DILocation(line: 0, scope: !1280, inlinedAt: !1288)
!1288 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1261)
!1289 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1261)
!1290 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1261, atomGroup: 15, atomRank: 1)
!1291 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1261, atomGroup: 294, atomRank: 2)
!1292 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1261, atomGroup: 294, atomRank: 1)
!1293 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1285, atomGroup: 295, atomRank: 1)
!1294 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1261, atomGroup: 297, atomRank: 1)
!1295 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1261, atomGroup: 300, atomRank: 2)
!1296 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1261, atomGroup: 300, atomRank: 1)
!1297 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1285, atomGroup: 301, atomRank: 1)
!1298 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1261, atomGroup: 303, atomRank: 1)
!1299 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1261, atomGroup: 306, atomRank: 2)
!1300 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1261, atomGroup: 306, atomRank: 1)
!1301 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1285, atomGroup: 307, atomRank: 1)
!1302 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1261, atomGroup: 309, atomRank: 1)
!1303 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1261, atomGroup: 312, atomRank: 2)
!1304 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1261, atomGroup: 312, atomRank: 1)
!1305 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1285, atomGroup: 313, atomRank: 1)
!1306 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1261, atomGroup: 315, atomRank: 1)
!1307 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1261, atomGroup: 318, atomRank: 2)
!1308 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1261, atomGroup: 318, atomRank: 1)
!1309 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1285, atomGroup: 319, atomRank: 1)
!1310 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1261, atomGroup: 321, atomRank: 1)
!1311 = !DILocation(line: 0, scope: !1248, inlinedAt: !1312)
!1312 = distinct !DILocation(line: 109, column: 39, scope: !1262, inlinedAt: !1242)
!1313 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1312, atomGroup: 19, atomRank: 2)
!1314 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1312)
!1315 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1312, atomGroup: 10, atomRank: 1)
!1316 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1312, atomGroup: 11, atomRank: 1)
!1317 = distinct !{!1317, !1318, !1319}
!1318 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1312)
!1319 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1312)
!1320 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1312)
!1321 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1312, atomGroup: 170, atomRank: 1)
!1322 = !DILocation(line: 0, scope: !1258, inlinedAt: !1312)
!1323 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1312)
!1324 = !DILocation(line: 0, scope: !1280, inlinedAt: !1325)
!1325 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1312)
!1326 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1325, atomGroup: 2, atomRank: 1)
!1327 = !DILocation(line: 0, scope: !1280, inlinedAt: !1328)
!1328 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1312)
!1329 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1312)
!1330 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1312, atomGroup: 15, atomRank: 1)
!1331 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1312, atomGroup: 324, atomRank: 2)
!1332 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1312, atomGroup: 324, atomRank: 1)
!1333 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1325, atomGroup: 325, atomRank: 1)
!1334 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1312, atomGroup: 327, atomRank: 1)
!1335 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1312, atomGroup: 330, atomRank: 2)
!1336 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1312, atomGroup: 330, atomRank: 1)
!1337 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1325, atomGroup: 331, atomRank: 1)
!1338 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1312, atomGroup: 333, atomRank: 1)
!1339 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1312, atomGroup: 336, atomRank: 2)
!1340 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1312, atomGroup: 336, atomRank: 1)
!1341 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1325, atomGroup: 337, atomRank: 1)
!1342 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1312, atomGroup: 339, atomRank: 1)
!1343 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1312, atomGroup: 342, atomRank: 2)
!1344 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1312, atomGroup: 342, atomRank: 1)
!1345 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1325, atomGroup: 343, atomRank: 1)
!1346 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1312, atomGroup: 345, atomRank: 1)
!1347 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1312, atomGroup: 348, atomRank: 2)
!1348 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1312, atomGroup: 348, atomRank: 1)
!1349 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1325, atomGroup: 349, atomRank: 1)
!1350 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1312, atomGroup: 351, atomRank: 1)
!1351 = !DILocation(line: 0, scope: !1248, inlinedAt: !1352)
!1352 = distinct !DILocation(line: 109, column: 65, scope: !1262, inlinedAt: !1242)
!1353 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1352, atomGroup: 19, atomRank: 2)
!1354 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1352)
!1355 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1352, atomGroup: 10, atomRank: 1)
!1356 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1352, atomGroup: 11, atomRank: 1)
!1357 = distinct !{!1357, !1358, !1359}
!1358 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1352)
!1359 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1352)
!1360 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1352)
!1361 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1352, atomGroup: 170, atomRank: 1)
!1362 = !DILocation(line: 0, scope: !1258, inlinedAt: !1352)
!1363 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1352)
!1364 = !DILocation(line: 0, scope: !1280, inlinedAt: !1365)
!1365 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1352)
!1366 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1365, atomGroup: 2, atomRank: 1)
!1367 = !DILocation(line: 0, scope: !1280, inlinedAt: !1368)
!1368 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1352)
!1369 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1352)
!1370 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1352, atomGroup: 15, atomRank: 1)
!1371 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1352, atomGroup: 354, atomRank: 2)
!1372 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1352, atomGroup: 354, atomRank: 1)
!1373 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1365, atomGroup: 355, atomRank: 1)
!1374 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1352, atomGroup: 357, atomRank: 1)
!1375 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1352, atomGroup: 360, atomRank: 2)
!1376 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1352, atomGroup: 360, atomRank: 1)
!1377 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1365, atomGroup: 361, atomRank: 1)
!1378 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1352, atomGroup: 363, atomRank: 1)
!1379 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1352, atomGroup: 366, atomRank: 2)
!1380 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1352, atomGroup: 366, atomRank: 1)
!1381 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1365, atomGroup: 367, atomRank: 1)
!1382 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1352, atomGroup: 369, atomRank: 1)
!1383 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1352, atomGroup: 372, atomRank: 2)
!1384 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1352, atomGroup: 372, atomRank: 1)
!1385 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1365, atomGroup: 373, atomRank: 1)
!1386 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1352, atomGroup: 375, atomRank: 1)
!1387 = !DILocation(line: 0, scope: !1248, inlinedAt: !1388)
!1388 = distinct !DILocation(line: 109, column: 90, scope: !1262, inlinedAt: !1242)
!1389 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1388, atomGroup: 19, atomRank: 2)
!1390 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1388)
!1391 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1388, atomGroup: 10, atomRank: 1)
!1392 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1388, atomGroup: 11, atomRank: 1)
!1393 = distinct !{!1393, !1394, !1395}
!1394 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1388)
!1395 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1388)
!1396 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1388)
!1397 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1388, atomGroup: 170, atomRank: 1)
!1398 = !DILocation(line: 0, scope: !1258, inlinedAt: !1388)
!1399 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1388)
!1400 = !DILocation(line: 0, scope: !1280, inlinedAt: !1401)
!1401 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1388)
!1402 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1401, atomGroup: 2, atomRank: 1)
!1403 = !DILocation(line: 0, scope: !1280, inlinedAt: !1404)
!1404 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1388)
!1405 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1388)
!1406 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1388, atomGroup: 15, atomRank: 1)
!1407 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1388, atomGroup: 378, atomRank: 2)
!1408 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1388, atomGroup: 378, atomRank: 1)
!1409 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1401, atomGroup: 379, atomRank: 1)
!1410 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1388, atomGroup: 381, atomRank: 1)
!1411 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1388, atomGroup: 384, atomRank: 2)
!1412 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1388, atomGroup: 384, atomRank: 1)
!1413 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1401, atomGroup: 385, atomRank: 1)
!1414 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1388, atomGroup: 387, atomRank: 1)
!1415 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1388, atomGroup: 390, atomRank: 2)
!1416 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1388, atomGroup: 390, atomRank: 1)
!1417 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1401, atomGroup: 391, atomRank: 1)
!1418 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1388, atomGroup: 393, atomRank: 1)
!1419 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1388, atomGroup: 396, atomRank: 2)
!1420 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1388, atomGroup: 396, atomRank: 1)
!1421 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1401, atomGroup: 397, atomRank: 1)
!1422 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1388, atomGroup: 399, atomRank: 1)
!1423 = !DILocation(line: 0, scope: !1248, inlinedAt: !1424)
!1424 = distinct !DILocation(line: 110, column: 13, scope: !1262, inlinedAt: !1242)
!1425 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1424, atomGroup: 19, atomRank: 2)
!1426 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1424)
!1427 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1424, atomGroup: 10, atomRank: 1)
!1428 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1424, atomGroup: 11, atomRank: 1)
!1429 = distinct !{!1429, !1430, !1431}
!1430 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1424)
!1431 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1424)
!1432 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1424)
!1433 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1424, atomGroup: 170, atomRank: 1)
!1434 = !DILocation(line: 0, scope: !1258, inlinedAt: !1424)
!1435 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1424)
!1436 = !DILocation(line: 0, scope: !1280, inlinedAt: !1437)
!1437 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1424)
!1438 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1437, atomGroup: 2, atomRank: 1)
!1439 = !DILocation(line: 0, scope: !1280, inlinedAt: !1440)
!1440 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1424)
!1441 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1424)
!1442 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1424, atomGroup: 15, atomRank: 1)
!1443 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1424, atomGroup: 419, atomRank: 2)
!1444 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1424, atomGroup: 419, atomRank: 1)
!1445 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1437, atomGroup: 420, atomRank: 1)
!1446 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1424, atomGroup: 422, atomRank: 1)
!1447 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1424, atomGroup: 425, atomRank: 2)
!1448 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1424, atomGroup: 425, atomRank: 1)
!1449 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1437, atomGroup: 426, atomRank: 1)
!1450 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1424, atomGroup: 428, atomRank: 1)
!1451 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1424, atomGroup: 431, atomRank: 2)
!1452 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1424, atomGroup: 431, atomRank: 1)
!1453 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1437, atomGroup: 432, atomRank: 1)
!1454 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1424, atomGroup: 434, atomRank: 1)
!1455 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1424, atomGroup: 437, atomRank: 2)
!1456 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1424, atomGroup: 437, atomRank: 1)
!1457 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1437, atomGroup: 438, atomRank: 1)
!1458 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1424, atomGroup: 440, atomRank: 1)
!1459 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1424, atomGroup: 443, atomRank: 2)
!1460 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1424, atomGroup: 443, atomRank: 1)
!1461 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1437, atomGroup: 444, atomRank: 1)
!1462 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1424, atomGroup: 446, atomRank: 1)
!1463 = !DILocation(line: 0, scope: !1248, inlinedAt: !1464)
!1464 = distinct !DILocation(line: 112, column: 20, scope: !1465, inlinedAt: !1242)
!1465 = distinct !DILexicalBlock(scope: !1262, file: !569, line: 112, column: 20)
!1466 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1464, atomGroup: 19, atomRank: 2)
!1467 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1464)
!1468 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1464, atomGroup: 10, atomRank: 1)
!1469 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1464, atomGroup: 11, atomRank: 1)
!1470 = distinct !{!1470, !1471, !1472}
!1471 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1464)
!1472 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1464)
!1473 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1464)
!1474 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1464, atomGroup: 170, atomRank: 1)
!1475 = !DILocation(line: 0, scope: !1258, inlinedAt: !1464)
!1476 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1464)
!1477 = !DILocation(line: 0, scope: !1280, inlinedAt: !1478)
!1478 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1464)
!1479 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1478, atomGroup: 2, atomRank: 1)
!1480 = !DILocation(line: 0, scope: !1280, inlinedAt: !1481)
!1481 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1464)
!1482 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1464)
!1483 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1464, atomGroup: 15, atomRank: 1)
!1484 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1464, atomGroup: 449, atomRank: 2)
!1485 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1464, atomGroup: 449, atomRank: 1)
!1486 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1478, atomGroup: 450, atomRank: 1)
!1487 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1464, atomGroup: 452, atomRank: 1)
!1488 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1464, atomGroup: 455, atomRank: 2)
!1489 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1464, atomGroup: 455, atomRank: 1)
!1490 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1478, atomGroup: 456, atomRank: 1)
!1491 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1464, atomGroup: 458, atomRank: 1)
!1492 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1464, atomGroup: 461, atomRank: 2)
!1493 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1464, atomGroup: 461, atomRank: 1)
!1494 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1478, atomGroup: 462, atomRank: 1)
!1495 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1464, atomGroup: 464, atomRank: 1)
!1496 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1464, atomGroup: 467, atomRank: 2)
!1497 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1464, atomGroup: 467, atomRank: 1)
!1498 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1478, atomGroup: 468, atomRank: 1)
!1499 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1464, atomGroup: 470, atomRank: 1)
!1500 = !DILocation(line: 0, scope: !1248, inlinedAt: !1501)
!1501 = distinct !DILocation(line: 114, column: 20, scope: !1502, inlinedAt: !1242)
!1502 = distinct !DILexicalBlock(scope: !1465, file: !569, line: 114, column: 20)
!1503 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1501, atomGroup: 19, atomRank: 2)
!1504 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1501)
!1505 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1501, atomGroup: 10, atomRank: 1)
!1506 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1501, atomGroup: 11, atomRank: 1)
!1507 = distinct !{!1507, !1508, !1509}
!1508 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1501)
!1509 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1501)
!1510 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1501)
!1511 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1501, atomGroup: 170, atomRank: 1)
!1512 = !DILocation(line: 0, scope: !1258, inlinedAt: !1501)
!1513 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1501)
!1514 = !DILocation(line: 0, scope: !1280, inlinedAt: !1515)
!1515 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1501)
!1516 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1515, atomGroup: 2, atomRank: 1)
!1517 = !DILocation(line: 0, scope: !1280, inlinedAt: !1518)
!1518 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1501)
!1519 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1501)
!1520 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1501, atomGroup: 15, atomRank: 1)
!1521 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1501, atomGroup: 473, atomRank: 2)
!1522 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1501, atomGroup: 473, atomRank: 1)
!1523 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1515, atomGroup: 474, atomRank: 1)
!1524 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1501, atomGroup: 476, atomRank: 1)
!1525 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1501, atomGroup: 479, atomRank: 2)
!1526 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1501, atomGroup: 479, atomRank: 1)
!1527 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1515, atomGroup: 480, atomRank: 1)
!1528 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1501, atomGroup: 482, atomRank: 1)
!1529 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1501, atomGroup: 485, atomRank: 2)
!1530 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1501, atomGroup: 485, atomRank: 1)
!1531 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1515, atomGroup: 486, atomRank: 1)
!1532 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1501, atomGroup: 488, atomRank: 1)
!1533 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1501, atomGroup: 491, atomRank: 2)
!1534 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1501, atomGroup: 491, atomRank: 1)
!1535 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1515, atomGroup: 492, atomRank: 1)
!1536 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1501, atomGroup: 494, atomRank: 1)
!1537 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1501, atomGroup: 497, atomRank: 2)
!1538 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1501, atomGroup: 497, atomRank: 1)
!1539 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1515, atomGroup: 498, atomRank: 1)
!1540 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1501, atomGroup: 500, atomRank: 1)
!1541 = !DILocation(line: 0, scope: !1248, inlinedAt: !1542)
!1542 = distinct !DILocation(line: 116, column: 20, scope: !1543, inlinedAt: !1242)
!1543 = distinct !DILexicalBlock(scope: !1502, file: !569, line: 116, column: 20)
!1544 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1542, atomGroup: 19, atomRank: 2)
!1545 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1542)
!1546 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1542, atomGroup: 10, atomRank: 1)
!1547 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1542, atomGroup: 11, atomRank: 1)
!1548 = distinct !{!1548, !1549, !1550}
!1549 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1542)
!1550 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1542)
!1551 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1542)
!1552 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1542, atomGroup: 170, atomRank: 1)
!1553 = !DILocation(line: 0, scope: !1258, inlinedAt: !1542)
!1554 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1542)
!1555 = !DILocation(line: 0, scope: !1280, inlinedAt: !1556)
!1556 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1542)
!1557 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1556, atomGroup: 2, atomRank: 1)
!1558 = !DILocation(line: 0, scope: !1280, inlinedAt: !1559)
!1559 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1542)
!1560 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1542)
!1561 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1542, atomGroup: 15, atomRank: 1)
!1562 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1542, atomGroup: 503, atomRank: 2)
!1563 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1542, atomGroup: 503, atomRank: 1)
!1564 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1556, atomGroup: 504, atomRank: 1)
!1565 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1542, atomGroup: 506, atomRank: 1)
!1566 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1542, atomGroup: 509, atomRank: 2)
!1567 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1542, atomGroup: 509, atomRank: 1)
!1568 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1556, atomGroup: 510, atomRank: 1)
!1569 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1542, atomGroup: 512, atomRank: 1)
!1570 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1542, atomGroup: 515, atomRank: 2)
!1571 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1542, atomGroup: 515, atomRank: 1)
!1572 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1556, atomGroup: 516, atomRank: 1)
!1573 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1542, atomGroup: 518, atomRank: 1)
!1574 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1542, atomGroup: 521, atomRank: 2)
!1575 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1542, atomGroup: 521, atomRank: 1)
!1576 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1556, atomGroup: 522, atomRank: 1)
!1577 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1542, atomGroup: 524, atomRank: 1)
!1578 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1542, atomGroup: 527, atomRank: 2)
!1579 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1542, atomGroup: 527, atomRank: 1)
!1580 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1556, atomGroup: 528, atomRank: 1)
!1581 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1542, atomGroup: 530, atomRank: 1)
!1582 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1542, atomGroup: 533, atomRank: 2)
!1583 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1542, atomGroup: 533, atomRank: 1)
!1584 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1556, atomGroup: 534, atomRank: 1)
!1585 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1542, atomGroup: 536, atomRank: 1)
!1586 = !DILocation(line: 118, column: 20, scope: !1587, inlinedAt: !1242)
!1587 = distinct !DILexicalBlock(scope: !1543, file: !569, line: 118, column: 20)
!1588 = !DILocation(line: 118, column: 20, scope: !1587, inlinedAt: !1242, atomGroup: 26, atomRank: 2)
!1589 = !DILocation(line: 118, column: 44, scope: !1587, inlinedAt: !1242, atomGroup: 26, atomRank: 1)
!1590 = !DILocation(line: 118, column: 47, scope: !1587, inlinedAt: !1242)
!1591 = !DILocation(line: 118, column: 47, scope: !1587, inlinedAt: !1242, atomGroup: 27, atomRank: 2)
!1592 = !DILocation(line: 118, column: 71, scope: !1587, inlinedAt: !1242, atomGroup: 27, atomRank: 1)
!1593 = !DILocation(line: 118, column: 74, scope: !1587, inlinedAt: !1242)
!1594 = !DILocation(line: 118, column: 74, scope: !1587, inlinedAt: !1242, atomGroup: 28, atomRank: 2)
!1595 = !DILocation(line: 118, column: 95, scope: !1587, inlinedAt: !1242, atomGroup: 28, atomRank: 1)
!1596 = !DILocation(line: 118, column: 98, scope: !1587, inlinedAt: !1242)
!1597 = !DILocation(line: 118, column: 98, scope: !1587, inlinedAt: !1242, atomGroup: 29, atomRank: 2)
!1598 = !DILocation(line: 118, column: 121, scope: !1587, inlinedAt: !1242, atomGroup: 29, atomRank: 1)
!1599 = !DILocation(line: 119, column: 20, scope: !1587, inlinedAt: !1242)
!1600 = !DILocation(line: 119, column: 20, scope: !1587, inlinedAt: !1242, atomGroup: 30, atomRank: 2)
!1601 = !DILocation(line: 119, column: 47, scope: !1587, inlinedAt: !1242, atomGroup: 30, atomRank: 1)
!1602 = !DILocation(line: 119, column: 50, scope: !1587, inlinedAt: !1242)
!1603 = !DILocation(line: 119, column: 50, scope: !1587, inlinedAt: !1242, atomGroup: 31, atomRank: 2)
!1604 = !DILocation(line: 119, column: 71, scope: !1587, inlinedAt: !1242, atomGroup: 31, atomRank: 1)
!1605 = !DILocation(line: 119, column: 74, scope: !1587, inlinedAt: !1242)
!1606 = !DILocation(line: 119, column: 74, scope: !1587, inlinedAt: !1242, atomGroup: 32, atomRank: 2)
!1607 = !DILocation(line: 119, column: 97, scope: !1587, inlinedAt: !1242, atomGroup: 32, atomRank: 1)
!1608 = !DILocation(line: 120, column: 20, scope: !1587, inlinedAt: !1242)
!1609 = !DILocation(line: 120, column: 20, scope: !1587, inlinedAt: !1242, atomGroup: 33, atomRank: 2)
!1610 = !DILocation(line: 120, column: 41, scope: !1587, inlinedAt: !1242, atomGroup: 33, atomRank: 1)
!1611 = !DILocation(line: 120, column: 44, scope: !1587, inlinedAt: !1242)
!1612 = !DILocation(line: 120, column: 44, scope: !1587, inlinedAt: !1242, atomGroup: 34, atomRank: 2)
!1613 = !DILocation(line: 120, column: 67, scope: !1587, inlinedAt: !1242, atomGroup: 34, atomRank: 1)
!1614 = !DILocation(line: 121, column: 20, scope: !1587, inlinedAt: !1242)
!1615 = !DILocation(line: 121, column: 20, scope: !1587, inlinedAt: !1242, atomGroup: 35, atomRank: 2)
!1616 = !DILocation(line: 121, column: 42, scope: !1587, inlinedAt: !1242, atomGroup: 35, atomRank: 1)
!1617 = !DILocation(line: 121, column: 45, scope: !1587, inlinedAt: !1242)
!1618 = !DILocation(line: 121, column: 45, scope: !1587, inlinedAt: !1242, atomGroup: 36, atomRank: 2)
!1619 = !DILocation(line: 121, column: 67, scope: !1587, inlinedAt: !1242, atomGroup: 36, atomRank: 1)
!1620 = !DILocation(line: 121, column: 70, scope: !1587, inlinedAt: !1242)
!1621 = !DILocation(line: 121, column: 70, scope: !1587, inlinedAt: !1242, atomGroup: 37, atomRank: 2)
!1622 = !DILocation(line: 121, column: 90, scope: !1587, inlinedAt: !1242, atomGroup: 37, atomRank: 1)
!1623 = !DILocation(line: 121, column: 93, scope: !1587, inlinedAt: !1242)
!1624 = !DILocation(line: 121, column: 93, scope: !1587, inlinedAt: !1242, atomGroup: 38, atomRank: 2)
!1625 = !DILocation(line: 121, column: 113, scope: !1587, inlinedAt: !1242, atomGroup: 38, atomRank: 1)
!1626 = !DILocation(line: 121, column: 116, scope: !1587, inlinedAt: !1242)
!1627 = !DILocation(line: 121, column: 116, scope: !1587, inlinedAt: !1242, atomGroup: 39, atomRank: 2)
!1628 = !DILocation(line: 121, column: 113, scope: !1587, inlinedAt: !1242, atomGroup: 39, atomRank: 1)
!1629 = !DILocation(line: 123, column: 9, scope: !1630, inlinedAt: !1242)
!1630 = distinct !DILexicalBlock(scope: !1587, file: !569, line: 121, column: 139)
!1631 = !DILocation(line: 71, column: 61, scope: !874)
!1632 = !DILocation(line: 71, column: 43, scope: !874, atomGroup: 43, atomRank: 3)
!1633 = !DILocation(line: 0, scope: !874)
!1634 = !DILocation(line: 0, scope: !1248, inlinedAt: !1635)
!1635 = distinct !DILocation(line: 72, column: 13, scope: !1636)
!1636 = distinct !DILexicalBlock(scope: !874, file: !407, line: 72, column: 13)
!1637 = !DILocation(line: 41, column: 14, scope: !1265, inlinedAt: !1635, atomGroup: 5, atomRank: 2)
!1638 = !DILocation(line: 41, column: 28, scope: !1265, inlinedAt: !1635, atomGroup: 5, atomRank: 1)
!1639 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1635)
!1640 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1635, atomGroup: 6, atomRank: 2)
!1641 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1635, atomGroup: 6, atomRank: 1)
!1642 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1635, atomGroup: 19, atomRank: 2)
!1643 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1635)
!1644 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1635, atomGroup: 10, atomRank: 1)
!1645 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1635, atomGroup: 11, atomRank: 1)
!1646 = distinct !{!1646, !1647, !1648}
!1647 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1635)
!1648 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1635)
!1649 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1635)
!1650 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1635, atomGroup: 170, atomRank: 1)
!1651 = !DILocation(line: 0, scope: !1258, inlinedAt: !1635)
!1652 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1635)
!1653 = !DILocation(line: 0, scope: !1280, inlinedAt: !1654)
!1654 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1635)
!1655 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1654, atomGroup: 2, atomRank: 1)
!1656 = !DILocation(line: 0, scope: !1280, inlinedAt: !1657)
!1657 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1635)
!1658 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1635)
!1659 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1635, atomGroup: 15, atomRank: 1)
!1660 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1635, atomGroup: 539, atomRank: 2)
!1661 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1635, atomGroup: 539, atomRank: 1)
!1662 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1654, atomGroup: 540, atomRank: 1)
!1663 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1635, atomGroup: 542, atomRank: 1)
!1664 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1635, atomGroup: 545, atomRank: 2)
!1665 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1635, atomGroup: 545, atomRank: 1)
!1666 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1654, atomGroup: 546, atomRank: 1)
!1667 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1635, atomGroup: 548, atomRank: 1)
!1668 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1635, atomGroup: 551, atomRank: 2)
!1669 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1635, atomGroup: 551, atomRank: 1)
!1670 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1654, atomGroup: 552, atomRank: 1)
!1671 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1635, atomGroup: 554, atomRank: 1)
!1672 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1635, atomGroup: 557, atomRank: 2)
!1673 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1635, atomGroup: 557, atomRank: 1)
!1674 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1654, atomGroup: 558, atomRank: 1)
!1675 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1635, atomGroup: 560, atomRank: 1)
!1676 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1635, atomGroup: 563, atomRank: 2)
!1677 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1635, atomGroup: 563, atomRank: 1)
!1678 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1654, atomGroup: 564, atomRank: 1)
!1679 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1635, atomGroup: 566, atomRank: 1)
!1680 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1635, atomGroup: 569, atomRank: 2)
!1681 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1635, atomGroup: 569, atomRank: 1)
!1682 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1654, atomGroup: 570, atomRank: 1)
!1683 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1635, atomGroup: 572, atomRank: 1)
!1684 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1685)
!1685 = distinct !DILocation(line: 72, column: 40, scope: !1636)
!1686 = !DILocation(line: 0, scope: !1248, inlinedAt: !1685)
!1687 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1685, atomGroup: 6, atomRank: 2)
!1688 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1685, atomGroup: 6, atomRank: 1)
!1689 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1685, atomGroup: 19, atomRank: 2)
!1690 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1685)
!1691 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1685, atomGroup: 10, atomRank: 1)
!1692 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1685, atomGroup: 11, atomRank: 1)
!1693 = distinct !{!1693, !1694, !1695}
!1694 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1685)
!1695 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1685)
!1696 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1685)
!1697 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1685, atomGroup: 170, atomRank: 1)
!1698 = !DILocation(line: 0, scope: !1258, inlinedAt: !1685)
!1699 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1685)
!1700 = !DILocation(line: 0, scope: !1280, inlinedAt: !1701)
!1701 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1685)
!1702 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1701, atomGroup: 2, atomRank: 1)
!1703 = !DILocation(line: 0, scope: !1280, inlinedAt: !1704)
!1704 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1685)
!1705 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1685)
!1706 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1685, atomGroup: 15, atomRank: 1)
!1707 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1685, atomGroup: 575, atomRank: 2)
!1708 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1685, atomGroup: 575, atomRank: 1)
!1709 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1701, atomGroup: 576, atomRank: 1)
!1710 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1685, atomGroup: 578, atomRank: 1)
!1711 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1685, atomGroup: 581, atomRank: 2)
!1712 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1685, atomGroup: 581, atomRank: 1)
!1713 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1701, atomGroup: 582, atomRank: 1)
!1714 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1685, atomGroup: 584, atomRank: 1)
!1715 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1685, atomGroup: 587, atomRank: 2)
!1716 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1685, atomGroup: 587, atomRank: 1)
!1717 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1701, atomGroup: 588, atomRank: 1)
!1718 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1685, atomGroup: 590, atomRank: 1)
!1719 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1685, atomGroup: 593, atomRank: 2)
!1720 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1685, atomGroup: 593, atomRank: 1)
!1721 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1701, atomGroup: 594, atomRank: 1)
!1722 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1685, atomGroup: 596, atomRank: 1)
!1723 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1685, atomGroup: 599, atomRank: 2)
!1724 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1685, atomGroup: 599, atomRank: 1)
!1725 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1701, atomGroup: 600, atomRank: 1)
!1726 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1685, atomGroup: 602, atomRank: 1)
!1727 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1685, atomGroup: 605, atomRank: 2)
!1728 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1685, atomGroup: 605, atomRank: 1)
!1729 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1701, atomGroup: 606, atomRank: 1)
!1730 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1685, atomGroup: 608, atomRank: 1)
!1731 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1732)
!1732 = distinct !DILocation(line: 73, column: 13, scope: !1733)
!1733 = distinct !DILexicalBlock(scope: !874, file: !407, line: 73, column: 13)
!1734 = !DILocation(line: 0, scope: !1248, inlinedAt: !1732)
!1735 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1732, atomGroup: 6, atomRank: 2)
!1736 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1732, atomGroup: 6, atomRank: 1)
!1737 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1732, atomGroup: 19, atomRank: 2)
!1738 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1732)
!1739 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1732, atomGroup: 10, atomRank: 1)
!1740 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1732, atomGroup: 11, atomRank: 1)
!1741 = distinct !{!1741, !1742, !1743}
!1742 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1732)
!1743 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1732)
!1744 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1732)
!1745 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1732, atomGroup: 170, atomRank: 1)
!1746 = !DILocation(line: 0, scope: !1258, inlinedAt: !1732)
!1747 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1732)
!1748 = !DILocation(line: 0, scope: !1280, inlinedAt: !1749)
!1749 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1732)
!1750 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1749, atomGroup: 2, atomRank: 1)
!1751 = !DILocation(line: 0, scope: !1280, inlinedAt: !1752)
!1752 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1732)
!1753 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1732)
!1754 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1732, atomGroup: 15, atomRank: 1)
!1755 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1732, atomGroup: 611, atomRank: 2)
!1756 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1732, atomGroup: 611, atomRank: 1)
!1757 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1749, atomGroup: 612, atomRank: 1)
!1758 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1732, atomGroup: 614, atomRank: 1)
!1759 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1732, atomGroup: 617, atomRank: 2)
!1760 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1732, atomGroup: 617, atomRank: 1)
!1761 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1749, atomGroup: 618, atomRank: 1)
!1762 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1732, atomGroup: 620, atomRank: 1)
!1763 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1732, atomGroup: 623, atomRank: 2)
!1764 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1732, atomGroup: 623, atomRank: 1)
!1765 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1749, atomGroup: 624, atomRank: 1)
!1766 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1732, atomGroup: 626, atomRank: 1)
!1767 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1732, atomGroup: 629, atomRank: 2)
!1768 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1732, atomGroup: 629, atomRank: 1)
!1769 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1749, atomGroup: 630, atomRank: 1)
!1770 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1732, atomGroup: 632, atomRank: 1)
!1771 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1732, atomGroup: 635, atomRank: 2)
!1772 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1732, atomGroup: 635, atomRank: 1)
!1773 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1749, atomGroup: 636, atomRank: 1)
!1774 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1732, atomGroup: 638, atomRank: 1)
!1775 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1776)
!1776 = distinct !DILocation(line: 74, column: 13, scope: !1777)
!1777 = distinct !DILexicalBlock(scope: !874, file: !407, line: 74, column: 13)
!1778 = !DILocation(line: 0, scope: !1248, inlinedAt: !1776)
!1779 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1776, atomGroup: 6, atomRank: 2)
!1780 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1776, atomGroup: 6, atomRank: 1)
!1781 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1776, atomGroup: 19, atomRank: 2)
!1782 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1776)
!1783 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1776, atomGroup: 10, atomRank: 1)
!1784 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1776, atomGroup: 11, atomRank: 1)
!1785 = distinct !{!1785, !1786, !1787}
!1786 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1776)
!1787 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1776)
!1788 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1776)
!1789 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1776, atomGroup: 170, atomRank: 1)
!1790 = !DILocation(line: 0, scope: !1258, inlinedAt: !1776)
!1791 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1776)
!1792 = !DILocation(line: 0, scope: !1280, inlinedAt: !1793)
!1793 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1776)
!1794 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1793, atomGroup: 2, atomRank: 1)
!1795 = !DILocation(line: 0, scope: !1280, inlinedAt: !1796)
!1796 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1776)
!1797 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1776)
!1798 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1776, atomGroup: 15, atomRank: 1)
!1799 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1776, atomGroup: 641, atomRank: 2)
!1800 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1776, atomGroup: 641, atomRank: 1)
!1801 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1793, atomGroup: 642, atomRank: 1)
!1802 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1776, atomGroup: 644, atomRank: 1)
!1803 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1776, atomGroup: 647, atomRank: 2)
!1804 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1776, atomGroup: 647, atomRank: 1)
!1805 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1793, atomGroup: 648, atomRank: 1)
!1806 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1776, atomGroup: 650, atomRank: 1)
!1807 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1776, atomGroup: 653, atomRank: 2)
!1808 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1776, atomGroup: 653, atomRank: 1)
!1809 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1793, atomGroup: 654, atomRank: 1)
!1810 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1776, atomGroup: 656, atomRank: 1)
!1811 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1812)
!1812 = distinct !DILocation(line: 75, column: 13, scope: !1813)
!1813 = distinct !DILexicalBlock(scope: !874, file: !407, line: 75, column: 13)
!1814 = !DILocation(line: 0, scope: !1248, inlinedAt: !1812)
!1815 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1812, atomGroup: 6, atomRank: 2)
!1816 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1812, atomGroup: 6, atomRank: 1)
!1817 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1812, atomGroup: 19, atomRank: 2)
!1818 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1812)
!1819 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1812, atomGroup: 10, atomRank: 1)
!1820 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1812, atomGroup: 11, atomRank: 1)
!1821 = distinct !{!1821, !1822, !1823}
!1822 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1812)
!1823 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1812)
!1824 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1812)
!1825 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1812, atomGroup: 170, atomRank: 1)
!1826 = !DILocation(line: 0, scope: !1258, inlinedAt: !1812)
!1827 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1812)
!1828 = !DILocation(line: 0, scope: !1280, inlinedAt: !1829)
!1829 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1812)
!1830 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1829, atomGroup: 2, atomRank: 1)
!1831 = !DILocation(line: 0, scope: !1280, inlinedAt: !1832)
!1832 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1812)
!1833 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1812)
!1834 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1812, atomGroup: 15, atomRank: 1)
!1835 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1812, atomGroup: 659, atomRank: 2)
!1836 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1812, atomGroup: 659, atomRank: 1)
!1837 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1829, atomGroup: 660, atomRank: 1)
!1838 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1812, atomGroup: 662, atomRank: 1)
!1839 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1812, atomGroup: 665, atomRank: 2)
!1840 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1812, atomGroup: 665, atomRank: 1)
!1841 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1829, atomGroup: 666, atomRank: 1)
!1842 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1812, atomGroup: 668, atomRank: 1)
!1843 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1812, atomGroup: 671, atomRank: 2)
!1844 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1812, atomGroup: 671, atomRank: 1)
!1845 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1829, atomGroup: 672, atomRank: 1)
!1846 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1812, atomGroup: 674, atomRank: 1)
!1847 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1812, atomGroup: 677, atomRank: 2)
!1848 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1812, atomGroup: 677, atomRank: 1)
!1849 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1829, atomGroup: 678, atomRank: 1)
!1850 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1812, atomGroup: 680, atomRank: 1)
!1851 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1812, atomGroup: 683, atomRank: 2)
!1852 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1812, atomGroup: 683, atomRank: 1)
!1853 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1829, atomGroup: 684, atomRank: 1)
!1854 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1812, atomGroup: 686, atomRank: 1)
!1855 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1812, atomGroup: 689, atomRank: 2)
!1856 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1812, atomGroup: 689, atomRank: 1)
!1857 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1829, atomGroup: 690, atomRank: 1)
!1858 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1812, atomGroup: 692, atomRank: 1)
!1859 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1860)
!1860 = distinct !DILocation(line: 75, column: 40, scope: !1813)
!1861 = !DILocation(line: 0, scope: !1248, inlinedAt: !1860)
!1862 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1860, atomGroup: 6, atomRank: 2)
!1863 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1860, atomGroup: 6, atomRank: 1)
!1864 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1860, atomGroup: 19, atomRank: 2)
!1865 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1860)
!1866 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1860, atomGroup: 10, atomRank: 1)
!1867 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1860, atomGroup: 11, atomRank: 1)
!1868 = distinct !{!1868, !1869, !1870}
!1869 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1860)
!1870 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1860)
!1871 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1860)
!1872 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1860, atomGroup: 170, atomRank: 1)
!1873 = !DILocation(line: 0, scope: !1258, inlinedAt: !1860)
!1874 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1860)
!1875 = !DILocation(line: 0, scope: !1280, inlinedAt: !1876)
!1876 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1860)
!1877 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1876, atomGroup: 2, atomRank: 1)
!1878 = !DILocation(line: 0, scope: !1280, inlinedAt: !1879)
!1879 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1860)
!1880 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1860)
!1881 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1860, atomGroup: 15, atomRank: 1)
!1882 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1860, atomGroup: 695, atomRank: 2)
!1883 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1860, atomGroup: 695, atomRank: 1)
!1884 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1876, atomGroup: 696, atomRank: 1)
!1885 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1860, atomGroup: 698, atomRank: 1)
!1886 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1860, atomGroup: 701, atomRank: 2)
!1887 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1860, atomGroup: 701, atomRank: 1)
!1888 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1876, atomGroup: 702, atomRank: 1)
!1889 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1860, atomGroup: 704, atomRank: 1)
!1890 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1860, atomGroup: 707, atomRank: 2)
!1891 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1860, atomGroup: 707, atomRank: 1)
!1892 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1876, atomGroup: 708, atomRank: 1)
!1893 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1860, atomGroup: 710, atomRank: 1)
!1894 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1860, atomGroup: 713, atomRank: 2)
!1895 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1860, atomGroup: 713, atomRank: 1)
!1896 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1876, atomGroup: 714, atomRank: 1)
!1897 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1860, atomGroup: 716, atomRank: 1)
!1898 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1860, atomGroup: 719, atomRank: 2)
!1899 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1860, atomGroup: 719, atomRank: 1)
!1900 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1876, atomGroup: 720, atomRank: 1)
!1901 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1860, atomGroup: 722, atomRank: 1)
!1902 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1903)
!1903 = distinct !DILocation(line: 76, column: 13, scope: !1904)
!1904 = distinct !DILexicalBlock(scope: !874, file: !407, line: 76, column: 13)
!1905 = !DILocation(line: 0, scope: !1248, inlinedAt: !1903)
!1906 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1903, atomGroup: 6, atomRank: 2)
!1907 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1903, atomGroup: 6, atomRank: 1)
!1908 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1903, atomGroup: 19, atomRank: 2)
!1909 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1903)
!1910 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1903, atomGroup: 10, atomRank: 1)
!1911 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1903, atomGroup: 11, atomRank: 1)
!1912 = distinct !{!1912, !1913, !1914}
!1913 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1903)
!1914 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1903)
!1915 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1903)
!1916 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1903, atomGroup: 170, atomRank: 1)
!1917 = !DILocation(line: 0, scope: !1258, inlinedAt: !1903)
!1918 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1903)
!1919 = !DILocation(line: 0, scope: !1280, inlinedAt: !1920)
!1920 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1903)
!1921 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1920, atomGroup: 2, atomRank: 1)
!1922 = !DILocation(line: 0, scope: !1280, inlinedAt: !1923)
!1923 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1903)
!1924 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1903)
!1925 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1903, atomGroup: 15, atomRank: 1)
!1926 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1903, atomGroup: 725, atomRank: 2)
!1927 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1903, atomGroup: 725, atomRank: 1)
!1928 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1920, atomGroup: 726, atomRank: 1)
!1929 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1903, atomGroup: 728, atomRank: 1)
!1930 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1903, atomGroup: 731, atomRank: 2)
!1931 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1903, atomGroup: 731, atomRank: 1)
!1932 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1920, atomGroup: 732, atomRank: 1)
!1933 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1903, atomGroup: 734, atomRank: 1)
!1934 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1903, atomGroup: 737, atomRank: 2)
!1935 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1903, atomGroup: 737, atomRank: 1)
!1936 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1920, atomGroup: 738, atomRank: 1)
!1937 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1903, atomGroup: 740, atomRank: 1)
!1938 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1903, atomGroup: 743, atomRank: 2)
!1939 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1903, atomGroup: 743, atomRank: 1)
!1940 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1920, atomGroup: 744, atomRank: 1)
!1941 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1903, atomGroup: 746, atomRank: 1)
!1942 = !DILocation(line: 41, column: 31, scope: !1265, inlinedAt: !1943)
!1943 = distinct !DILocation(line: 76, column: 38, scope: !1904)
!1944 = !DILocation(line: 0, scope: !1248, inlinedAt: !1943)
!1945 = !DILocation(line: 41, column: 37, scope: !1265, inlinedAt: !1943, atomGroup: 6, atomRank: 2)
!1946 = !DILocation(line: 41, column: 45, scope: !1265, inlinedAt: !1943, atomGroup: 6, atomRank: 1)
!1947 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !1943, atomGroup: 19, atomRank: 2)
!1948 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !1943)
!1949 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !1943, atomGroup: 10, atomRank: 1)
!1950 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1943, atomGroup: 11, atomRank: 1)
!1951 = distinct !{!1951, !1952, !1953}
!1952 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !1943)
!1953 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !1943)
!1954 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !1943)
!1955 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !1943, atomGroup: 170, atomRank: 1)
!1956 = !DILocation(line: 0, scope: !1258, inlinedAt: !1943)
!1957 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !1943)
!1958 = !DILocation(line: 0, scope: !1280, inlinedAt: !1959)
!1959 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !1943)
!1960 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1959, atomGroup: 2, atomRank: 1)
!1961 = !DILocation(line: 0, scope: !1280, inlinedAt: !1962)
!1962 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !1943)
!1963 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !1943)
!1964 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1943, atomGroup: 15, atomRank: 1)
!1965 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1943, atomGroup: 749, atomRank: 2)
!1966 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1943, atomGroup: 749, atomRank: 1)
!1967 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1959, atomGroup: 750, atomRank: 1)
!1968 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1943, atomGroup: 752, atomRank: 1)
!1969 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1943, atomGroup: 755, atomRank: 2)
!1970 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1943, atomGroup: 755, atomRank: 1)
!1971 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1959, atomGroup: 756, atomRank: 1)
!1972 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1943, atomGroup: 758, atomRank: 1)
!1973 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1943, atomGroup: 761, atomRank: 2)
!1974 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1943, atomGroup: 761, atomRank: 1)
!1975 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1959, atomGroup: 762, atomRank: 1)
!1976 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1943, atomGroup: 764, atomRank: 1)
!1977 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1943, atomGroup: 767, atomRank: 2)
!1978 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1943, atomGroup: 767, atomRank: 1)
!1979 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1959, atomGroup: 768, atomRank: 1)
!1980 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1943, atomGroup: 770, atomRank: 1)
!1981 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !1943, atomGroup: 773, atomRank: 2)
!1982 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !1943, atomGroup: 773, atomRank: 1)
!1983 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !1959, atomGroup: 774, atomRank: 1)
!1984 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !1943, atomGroup: 776, atomRank: 1)
!1985 = !DILocation(line: 77, column: 14, scope: !1986, atomGroup: 58, atomRank: 2)
!1986 = distinct !DILexicalBlock(scope: !874, file: !407, line: 77, column: 13)
!1987 = !DILocation(line: 77, column: 21, scope: !1986, atomGroup: 58, atomRank: 1)
!1988 = !DILocation(line: 77, column: 27, scope: !1986)
!1989 = !DILocation(line: 77, column: 36, scope: !1986, atomGroup: 59, atomRank: 1)
!1990 = !DILocation(line: 79, column: 381, scope: !1991)
!1991 = distinct !DILexicalBlock(scope: !874, file: !407, line: 79, column: 13)
!1992 = !DILocation(line: 80, column: 10, scope: !874)
!1993 = !DILocation(line: 82, column: 37, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !850, file: !407, line: 81, column: 9)
!1995 = !DILocation(line: 82, column: 37, scope: !1994, atomGroup: 94, atomRank: 2)
!1996 = !DILocation(line: 82, column: 33, scope: !1994, atomGroup: 94, atomRank: 1)
!1997 = !DILocation(line: 83, column: 35, scope: !1994, atomGroup: 95, atomRank: 2)
!1998 = !DILocation(line: 83, column: 34, scope: !1994, atomGroup: 95, atomRank: 1)
!1999 = !DILocation(line: 84, column: 29, scope: !1994)
!2000 = !DILocation(line: 84, column: 29, scope: !1994, atomGroup: 96, atomRank: 2)
!2001 = !DILocation(line: 84, column: 29, scope: !1994, atomGroup: 96, atomRank: 1)
!2002 = !DILocation(line: 87, column: 13, scope: !2003)
!2003 = distinct !DILexicalBlock(scope: !850, file: !407, line: 87, column: 12)
!2004 = !DILocation(line: 87, column: 13, scope: !2003, atomGroup: 97, atomRank: 2)
!2005 = !DILocation(line: 87, column: 12, scope: !2003, atomGroup: 97, atomRank: 1)
!2006 = !DILocation(line: 88, column: 75, scope: !2007)
!2007 = distinct !DILexicalBlock(scope: !850, file: !407, line: 88, column: 9)
!2008 = !DILocation(line: 88, column: 51, scope: !2007, atomGroup: 99, atomRank: 2)
!2009 = !DILocation(line: 89, column: 17, scope: !879, atomGroup: 100, atomRank: 2)
!2010 = !DILocation(line: 89, column: 20, scope: !879, atomGroup: 100, atomRank: 1)
!2011 = !DILocation(line: 91, column: 13, scope: !878)
!2012 = !DILocation(line: 91, column: 23, scope: !878, atomGroup: 102, atomRank: 1)
!2013 = distinct !DIAssignID()
!2014 = !DILocation(line: 91, column: 31, scope: !878, atomGroup: 103, atomRank: 1)
!2015 = distinct !DIAssignID()
!2016 = !DILocation(line: 92, column: 22, scope: !878)
!2017 = !DILocation(line: 92, column: 23, scope: !878)
!2018 = !DILocation(line: 92, column: 40, scope: !878)
!2019 = !DILocation(line: 92, column: 41, scope: !878)
!2020 = !DILocation(line: 92, column: 37, scope: !878, atomGroup: 104, atomRank: 2)
!2021 = !DILocation(line: 92, column: 19, scope: !878, atomGroup: 104, atomRank: 1)
!2022 = distinct !DIAssignID()
!2023 = !DILocation(line: 92, column: 66, scope: !878)
!2024 = !DILocation(line: 92, column: 84, scope: !878)
!2025 = !DILocation(line: 92, column: 80, scope: !878, atomGroup: 105, atomRank: 2)
!2026 = !DILocation(line: 92, column: 62, scope: !878, atomGroup: 105, atomRank: 1)
!2027 = distinct !DIAssignID()
!2028 = !DILocation(line: 93, column: 38, scope: !878, atomGroup: 106, atomRank: 2)
!2029 = !DILocation(line: 93, column: 20, scope: !878, atomGroup: 106, atomRank: 1)
!2030 = distinct !DIAssignID()
!2031 = !DILocation(line: 93, column: 82, scope: !878, atomGroup: 107, atomRank: 2)
!2032 = !DILocation(line: 93, column: 64, scope: !878, atomGroup: 107, atomRank: 1)
!2033 = distinct !DIAssignID()
!2034 = !DILocation(line: 94, column: 13, scope: !878)
!2035 = !DILocation(line: 95, column: 52, scope: !878)
!2036 = !DILocation(line: 95, column: 45, scope: !878)
!2037 = !DILocation(line: 95, column: 13, scope: !878)
!2038 = !DILocation(line: 96, column: 13, scope: !878)
!2039 = !DILocation(line: 97, column: 13, scope: !878)
!2040 = !DILocation(line: 98, column: 9, scope: !879)
!2041 = !DILocation(line: 98, column: 9, scope: !878)
!2042 = !DILocation(line: 99, column: 5, scope: !851)
!2043 = !DILocation(line: 39, column: 19, scope: !851, atomGroup: 108, atomRank: 2)
!2044 = !DILocation(line: 39, column: 14, scope: !851, atomGroup: 2, atomRank: 1)
!2045 = !DILocation(line: 39, column: 5, scope: !846, atomGroup: 3, atomRank: 1)
!2046 = distinct !{!2046, !2047, !2048}
!2047 = !DILocation(line: 39, column: 5, scope: !846)
!2048 = !DILocation(line: 99, column: 5, scope: !846)
!2049 = !DILocation(line: 100, column: 1, scope: !846, atomGroup: 110, atomRank: 1)
!2050 = !DISubprogram(name: "Port_Fx_SurfaceState", scope: !2051, file: !2051, line: 43, type: !2052, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2051 = !DIFile(filename: "port/include/plat_fx.h", directory: "/src")
!2052 = !DISubroutineType(types: !2053)
!2053 = !{null, !12, !12, !12, !12, !12, !12}
!2054 = !DISubprogram(name: "Port_BloodReviewEnabled", scope: !407, file: !407, line: 33, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2055 = !DISubprogram(name: "BtlChar_GetCount", scope: !407, file: !407, line: 45, type: !727, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!2056 = !DISubprogram(name: "BtlChar_Get", scope: !407, file: !407, line: 34, type: !2057, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2057 = !DISubroutineType(types: !2058)
!2058 = !{!531, !31}
!2059 = !DISubprogram(name: "BtlMember_GetActive", scope: !236, file: !236, line: 196, type: !2060, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2060 = !DISubroutineType(types: !2061)
!2061 = !{!2062, !531}
!2062 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !253, size: 64)
!2063 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !236, file: !236, line: 200, type: !2064, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2064 = !DISubroutineType(types: !2065)
!2065 = !{!534, !531}
!2066 = !DISubprogram(name: "Port_BloodFixtureLevel", scope: !407, file: !407, line: 48, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2067 = !DISubprogram(name: "Port_BloodFixtureDamageAt", scope: !407, file: !407, line: 50, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2068 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !407, file: !407, line: 51, type: !2069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2069 = !DISubroutineType(types: !2070)
!2070 = !{null, !531, !31}
!2071 = !DISubprogram(name: "Port_StorySceneActor", scope: !407, file: !407, line: 36, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2072 = distinct !DISubprogram(name: "Blood_None", scope: !569, file: !569, line: 57, type: !1281, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2073, keyInstructions: true)
!2073 = !{!2074, !2075}
!2074 = !DILocalVariable(name: "chara", arg: 1, scope: !2072, file: !569, line: 57, type: !12)
!2075 = !DILocalVariable(name: "n", scope: !2072, file: !569, line: 58, type: !692)
!2076 = !DILocation(line: 0, scope: !2072)
!2077 = !DILocation(line: 58, column: 21, scope: !2072, atomGroup: 1, atomRank: 2)
!2078 = !DILocation(line: 59, column: 11, scope: !2079, atomGroup: 2, atomRank: 2)
!2079 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 59, column: 9)
!2080 = !DILocation(line: 59, column: 25, scope: !2079, atomGroup: 2, atomRank: 1)
!2081 = !DILocation(line: 59, column: 28, scope: !2079)
!2082 = !DILocation(line: 59, column: 31, scope: !2079, atomGroup: 3, atomRank: 2)
!2083 = !DILocation(line: 59, column: 25, scope: !2079, atomGroup: 3, atomRank: 1)
!2084 = !DILocation(line: 0, scope: !1248, inlinedAt: !2085)
!2085 = distinct !DILocation(line: 63, column: 9, scope: !2086)
!2086 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 63, column: 9)
!2087 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !2085, atomGroup: 19, atomRank: 2)
!2088 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !2085)
!2089 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !2085, atomGroup: 10, atomRank: 1)
!2090 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !2085, atomGroup: 11, atomRank: 1)
!2091 = distinct !{!2091, !2092, !2093}
!2092 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !2085)
!2093 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !2085)
!2094 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !2085)
!2095 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !2085, atomGroup: 170, atomRank: 1)
!2096 = !DILocation(line: 0, scope: !1258, inlinedAt: !2085)
!2097 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !2085)
!2098 = !DILocation(line: 0, scope: !1280, inlinedAt: !2099)
!2099 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !2085)
!2100 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 2, atomRank: 1)
!2101 = !DILocation(line: 0, scope: !1280, inlinedAt: !2102)
!2102 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !2085)
!2103 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !2085)
!2104 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 15, atomRank: 1)
!2105 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2085, atomGroup: 178, atomRank: 2)
!2106 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2085, atomGroup: 178, atomRank: 1)
!2107 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 179, atomRank: 1)
!2108 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 181, atomRank: 1)
!2109 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2085, atomGroup: 184, atomRank: 2)
!2110 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2085, atomGroup: 184, atomRank: 1)
!2111 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 185, atomRank: 1)
!2112 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 187, atomRank: 1)
!2113 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2085, atomGroup: 190, atomRank: 2)
!2114 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2085, atomGroup: 190, atomRank: 1)
!2115 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 191, atomRank: 1)
!2116 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 193, atomRank: 1)
!2117 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2085, atomGroup: 196, atomRank: 2)
!2118 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2085, atomGroup: 196, atomRank: 1)
!2119 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 197, atomRank: 1)
!2120 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 199, atomRank: 1)
!2121 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2085, atomGroup: 202, atomRank: 2)
!2122 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2085, atomGroup: 202, atomRank: 1)
!2123 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 203, atomRank: 1)
!2124 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 205, atomRank: 1)
!2125 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2085, atomGroup: 208, atomRank: 2)
!2126 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2085, atomGroup: 208, atomRank: 1)
!2127 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 209, atomRank: 1)
!2128 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 211, atomRank: 1)
!2129 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2085, atomGroup: 214, atomRank: 2)
!2130 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2085, atomGroup: 214, atomRank: 1)
!2131 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 215, atomRank: 1)
!2132 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 217, atomRank: 1)
!2133 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2085, atomGroup: 220, atomRank: 2)
!2134 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2085, atomGroup: 220, atomRank: 1)
!2135 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2099, atomGroup: 221, atomRank: 1)
!2136 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2085, atomGroup: 223, atomRank: 1)
!2137 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !2138, atomGroup: 19, atomRank: 2)
!2138 = distinct !DILocation(line: 63, column: 38, scope: !2086)
!2139 = !DILocation(line: 0, scope: !1248, inlinedAt: !2138)
!2140 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !2138)
!2141 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !2138, atomGroup: 10, atomRank: 1)
!2142 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !2138, atomGroup: 11, atomRank: 1)
!2143 = distinct !{!2143, !2144, !2145}
!2144 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !2138)
!2145 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !2138)
!2146 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !2138, atomGroup: 170, atomRank: 1)
!2147 = !DILocation(line: 0, scope: !1258, inlinedAt: !2138)
!2148 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2138)
!2149 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !2138)
!2150 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2138, atomGroup: 14, atomRank: 2)
!2151 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2138, atomGroup: 14, atomRank: 1)
!2152 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !2138)
!2153 = !DILocation(line: 0, scope: !1280, inlinedAt: !2154)
!2154 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !2138)
!2155 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2154, atomGroup: 2, atomRank: 1)
!2156 = !DILocation(line: 46, column: 118, scope: !1258, inlinedAt: !2138)
!2157 = !DILocation(line: 46, column: 103, scope: !1258, inlinedAt: !2138)
!2158 = !DILocation(line: 0, scope: !1280, inlinedAt: !2159)
!2159 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !2138)
!2160 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2159, atomGroup: 2, atomRank: 1)
!2161 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !2138)
!2162 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2138, atomGroup: 15, atomRank: 1)
!2163 = !DILocation(line: 47, column: 14, scope: !2164, inlinedAt: !2138, atomGroup: 16, atomRank: 2)
!2164 = distinct !DILexicalBlock(scope: !1258, file: !569, line: 46, column: 127)
!2165 = !DILocation(line: 46, column: 18, scope: !1258, inlinedAt: !2138, atomGroup: 13, atomRank: 2)
!2166 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !2138, atomGroup: 13, atomRank: 1)
!2167 = distinct !{!2167, !2148, !2168}
!2168 = !DILocation(line: 48, column: 9, scope: !1258, inlinedAt: !2138)
!2169 = !DILocation(line: 49, column: 15, scope: !2170, inlinedAt: !2138, atomGroup: 17, atomRank: 2)
!2170 = distinct !DILexicalBlock(scope: !1258, file: !569, line: 49, column: 13)
!2171 = !DILocation(line: 0, scope: !1248, inlinedAt: !2172)
!2172 = distinct !DILocation(line: 63, column: 69, scope: !2086)
!2173 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !2172, atomGroup: 19, atomRank: 2)
!2174 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !2172)
!2175 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !2172, atomGroup: 10, atomRank: 1)
!2176 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !2172, atomGroup: 11, atomRank: 1)
!2177 = distinct !{!2177, !2178, !2179}
!2178 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !2172)
!2179 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !2172)
!2180 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !2172)
!2181 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !2172, atomGroup: 170, atomRank: 1)
!2182 = !DILocation(line: 0, scope: !1258, inlinedAt: !2172)
!2183 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !2172)
!2184 = !DILocation(line: 0, scope: !1280, inlinedAt: !2185)
!2185 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !2172)
!2186 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 2, atomRank: 1)
!2187 = !DILocation(line: 0, scope: !1280, inlinedAt: !2188)
!2188 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !2172)
!2189 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !2172)
!2190 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 15, atomRank: 1)
!2191 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2172, atomGroup: 226, atomRank: 2)
!2192 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2172, atomGroup: 226, atomRank: 1)
!2193 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 227, atomRank: 1)
!2194 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 229, atomRank: 1)
!2195 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2172, atomGroup: 232, atomRank: 2)
!2196 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2172, atomGroup: 232, atomRank: 1)
!2197 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 233, atomRank: 1)
!2198 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 235, atomRank: 1)
!2199 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2172, atomGroup: 238, atomRank: 2)
!2200 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2172, atomGroup: 238, atomRank: 1)
!2201 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 239, atomRank: 1)
!2202 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 241, atomRank: 1)
!2203 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2172, atomGroup: 244, atomRank: 2)
!2204 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2172, atomGroup: 244, atomRank: 1)
!2205 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 245, atomRank: 1)
!2206 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 247, atomRank: 1)
!2207 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2172, atomGroup: 250, atomRank: 2)
!2208 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2172, atomGroup: 250, atomRank: 1)
!2209 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 251, atomRank: 1)
!2210 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 253, atomRank: 1)
!2211 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2172, atomGroup: 256, atomRank: 2)
!2212 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2172, atomGroup: 256, atomRank: 1)
!2213 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 257, atomRank: 1)
!2214 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 259, atomRank: 1)
!2215 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2172, atomGroup: 262, atomRank: 2)
!2216 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2172, atomGroup: 262, atomRank: 1)
!2217 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 263, atomRank: 1)
!2218 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 265, atomRank: 1)
!2219 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2172, atomGroup: 268, atomRank: 2)
!2220 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2172, atomGroup: 268, atomRank: 1)
!2221 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2185, atomGroup: 269, atomRank: 1)
!2222 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2172, atomGroup: 271, atomRank: 1)
!2223 = !DILocation(line: 0, scope: !1248, inlinedAt: !2224)
!2224 = distinct !DILocation(line: 66, column: 9, scope: !2225)
!2225 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 66, column: 9)
!2226 = !DILocation(line: 44, column: 35, scope: !1259, inlinedAt: !2224, atomGroup: 19, atomRank: 2)
!2227 = !DILocation(line: 44, column: 17, scope: !1259, inlinedAt: !2224)
!2228 = !DILocation(line: 44, column: 25, scope: !1259, inlinedAt: !2224, atomGroup: 10, atomRank: 1)
!2229 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !2224, atomGroup: 11, atomRank: 1)
!2230 = distinct !{!2230, !2231, !2232}
!2231 = !DILocation(line: 44, column: 5, scope: !1248, inlinedAt: !2224)
!2232 = !DILocation(line: 52, column: 5, scope: !1248, inlinedAt: !2224)
!2233 = !DILocation(line: 46, column: 25, scope: !1258, inlinedAt: !2224)
!2234 = !DILocation(line: 46, column: 22, scope: !1258, inlinedAt: !2224, atomGroup: 170, atomRank: 1)
!2235 = !DILocation(line: 0, scope: !1258, inlinedAt: !2224)
!2236 = !DILocation(line: 46, column: 60, scope: !1258, inlinedAt: !2224)
!2237 = !DILocation(line: 0, scope: !1280, inlinedAt: !2238)
!2238 = distinct !DILocation(line: 46, column: 48, scope: !1258, inlinedAt: !2224)
!2239 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2238, atomGroup: 2, atomRank: 1)
!2240 = !DILocation(line: 0, scope: !1280, inlinedAt: !2241)
!2241 = distinct !DILocation(line: 46, column: 91, scope: !1258, inlinedAt: !2224)
!2242 = !DILocation(line: 46, column: 88, scope: !1258, inlinedAt: !2224)
!2243 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2224, atomGroup: 15, atomRank: 1)
!2244 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2224, atomGroup: 274, atomRank: 2)
!2245 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2224, atomGroup: 274, atomRank: 1)
!2246 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2238, atomGroup: 275, atomRank: 1)
!2247 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2224, atomGroup: 277, atomRank: 1)
!2248 = !DILocation(line: 46, column: 37, scope: !1258, inlinedAt: !2224, atomGroup: 280, atomRank: 2)
!2249 = !DILocation(line: 46, column: 45, scope: !1258, inlinedAt: !2224, atomGroup: 280, atomRank: 1)
!2250 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2238, atomGroup: 281, atomRank: 1)
!2251 = !DILocation(line: 46, column: 9, scope: !1258, inlinedAt: !2224, atomGroup: 283, atomRank: 1)
!2252 = !DILocation(line: 66, column: 32, scope: !2225)
!2253 = !DILocation(line: 66, column: 32, scope: !2225, atomGroup: 10, atomRank: 2)
!2254 = !DILocation(line: 66, column: 52, scope: !2225, atomGroup: 10, atomRank: 1)
!2255 = !DILocation(line: 66, column: 55, scope: !2225)
!2256 = !DILocation(line: 66, column: 55, scope: !2225, atomGroup: 11, atomRank: 2)
!2257 = !DILocation(line: 66, column: 81, scope: !2225, atomGroup: 11, atomRank: 1)
!2258 = !DILocation(line: 66, column: 84, scope: !2225)
!2259 = !DILocation(line: 66, column: 84, scope: !2225, atomGroup: 12, atomRank: 2)
!2260 = !DILocation(line: 66, column: 81, scope: !2225, atomGroup: 12, atomRank: 1)
!2261 = !DILocation(line: 69, column: 9, scope: !2262)
!2262 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 69, column: 9)
!2263 = !DILocation(line: 69, column: 9, scope: !2262, atomGroup: 14, atomRank: 2)
!2264 = !DILocation(line: 69, column: 9, scope: !2262, atomGroup: 14, atomRank: 1)
!2265 = !DILocation(line: 74, column: 9, scope: !2266)
!2266 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 74, column: 9)
!2267 = !DILocation(line: 74, column: 9, scope: !2266, atomGroup: 16, atomRank: 2)
!2268 = !DILocation(line: 74, column: 34, scope: !2266, atomGroup: 16, atomRank: 1)
!2269 = !DILocation(line: 74, column: 37, scope: !2266)
!2270 = !DILocation(line: 74, column: 37, scope: !2266, atomGroup: 17, atomRank: 2)
!2271 = !DILocation(line: 74, column: 63, scope: !2266, atomGroup: 17, atomRank: 1)
!2272 = !DILocation(line: 74, column: 66, scope: !2266)
!2273 = !DILocation(line: 74, column: 66, scope: !2266, atomGroup: 18, atomRank: 2)
!2274 = !DILocation(line: 74, column: 63, scope: !2266, atomGroup: 18, atomRank: 1)
!2275 = !DILocation(line: 79, column: 9, scope: !2276)
!2276 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 79, column: 9)
!2277 = !DILocation(line: 79, column: 9, scope: !2276, atomGroup: 20, atomRank: 2)
!2278 = !DILocation(line: 79, column: 33, scope: !2276, atomGroup: 20, atomRank: 1)
!2279 = !DILocation(line: 79, column: 37, scope: !2276)
!2280 = !DILocation(line: 79, column: 37, scope: !2276, atomGroup: 21, atomRank: 2)
!2281 = !DILocation(line: 79, column: 56, scope: !2276, atomGroup: 21, atomRank: 1)
!2282 = !DILocation(line: 79, column: 59, scope: !2276)
!2283 = !DILocation(line: 79, column: 33, scope: !2276, atomGroup: 22, atomRank: 1)
!2284 = !DILocation(line: 82, column: 36, scope: !2285)
!2285 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 82, column: 9)
!2286 = !DILocation(line: 82, column: 36, scope: !2285, atomGroup: 25, atomRank: 2)
!2287 = !DILocation(line: 82, column: 33, scope: !2285, atomGroup: 25, atomRank: 1)
!2288 = !DILocation(line: 86, column: 9, scope: !2289)
!2289 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 86, column: 9)
!2290 = !DILocation(line: 86, column: 9, scope: !2289, atomGroup: 27, atomRank: 2)
!2291 = !DILocation(line: 86, column: 35, scope: !2289, atomGroup: 27, atomRank: 1)
!2292 = !DILocation(line: 86, column: 38, scope: !2289)
!2293 = !DILocation(line: 86, column: 38, scope: !2289, atomGroup: 28, atomRank: 2)
!2294 = !DILocation(line: 86, column: 35, scope: !2289, atomGroup: 28, atomRank: 1)
!2295 = !DILocation(line: 90, column: 9, scope: !2296)
!2296 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 90, column: 9)
!2297 = !DILocation(line: 90, column: 9, scope: !2296, atomGroup: 30, atomRank: 2)
!2298 = !DILocation(line: 90, column: 30, scope: !2296, atomGroup: 30, atomRank: 1)
!2299 = !DILocation(line: 90, column: 33, scope: !2296)
!2300 = !DILocation(line: 90, column: 33, scope: !2296, atomGroup: 31, atomRank: 2)
!2301 = !DILocation(line: 90, column: 56, scope: !2296, atomGroup: 31, atomRank: 1)
!2302 = !DILocation(line: 90, column: 59, scope: !2296)
!2303 = !DILocation(line: 90, column: 59, scope: !2296, atomGroup: 32, atomRank: 2)
!2304 = !DILocation(line: 90, column: 82, scope: !2296, atomGroup: 32, atomRank: 1)
!2305 = !DILocation(line: 90, column: 85, scope: !2296)
!2306 = !DILocation(line: 90, column: 85, scope: !2296, atomGroup: 33, atomRank: 2)
!2307 = !DILocation(line: 90, column: 112, scope: !2296, atomGroup: 33, atomRank: 1)
!2308 = !DILocation(line: 91, column: 9, scope: !2296)
!2309 = !DILocation(line: 91, column: 9, scope: !2296, atomGroup: 34, atomRank: 2)
!2310 = !DILocation(line: 90, column: 112, scope: !2296, atomGroup: 34, atomRank: 1)
!2311 = !DILocation(line: 94, column: 9, scope: !2312)
!2312 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 94, column: 9)
!2313 = !DILocation(line: 94, column: 9, scope: !2312, atomGroup: 36, atomRank: 2)
!2314 = !DILocation(line: 94, column: 31, scope: !2312, atomGroup: 36, atomRank: 1)
!2315 = !DILocation(line: 94, column: 34, scope: !2312)
!2316 = !DILocation(line: 94, column: 34, scope: !2312, atomGroup: 37, atomRank: 2)
!2317 = !DILocation(line: 94, column: 56, scope: !2312, atomGroup: 37, atomRank: 1)
!2318 = !DILocation(line: 94, column: 59, scope: !2312)
!2319 = !DILocation(line: 94, column: 59, scope: !2312, atomGroup: 38, atomRank: 2)
!2320 = !DILocation(line: 94, column: 82, scope: !2312, atomGroup: 38, atomRank: 1)
!2321 = !DILocation(line: 94, column: 85, scope: !2312)
!2322 = !DILocation(line: 94, column: 85, scope: !2312, atomGroup: 39, atomRank: 2)
!2323 = !DILocation(line: 94, column: 107, scope: !2312, atomGroup: 39, atomRank: 1)
!2324 = !DILocation(line: 95, column: 9, scope: !2312)
!2325 = !DILocation(line: 95, column: 9, scope: !2312, atomGroup: 40, atomRank: 2)
!2326 = !DILocation(line: 94, column: 107, scope: !2312, atomGroup: 40, atomRank: 1)
!2327 = !DILocation(line: 98, column: 9, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2072, file: !569, line: 98, column: 9)
!2329 = !DILocation(line: 98, column: 9, scope: !2328, atomGroup: 42, atomRank: 2)
!2330 = !DILocation(line: 98, column: 34, scope: !2328, atomGroup: 42, atomRank: 1)
!2331 = !DILocation(line: 98, column: 37, scope: !2328)
!2332 = !DILocation(line: 98, column: 34, scope: !2328, atomGroup: 43, atomRank: 1)
!2333 = !DILocation(line: 102, column: 1, scope: !2072, atomGroup: 46, atomRank: 1)
!2334 = !DISubprogram(name: "Port_Dbg3", scope: !407, file: !407, line: 65, type: !2335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2335 = !DISubroutineType(types: !2336)
!2336 = !{null, !692, !12, !12, !12, !12}
!2337 = !DISubprogram(name: "Port_Fx_Enabled", scope: !2051, file: !2051, line: 27, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2338 = !DISubprogram(name: "Port_CharaName", scope: !569, file: !569, line: 31, type: !2339, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2339 = !DISubroutineType(types: !2340)
!2340 = !{!692, !12}
!2341 = !DILocation(line: 0, scope: !1248)
!2342 = !DILocation(line: 40, column: 5, scope: !1248)
!2343 = !DILocation(line: 40, column: 11, scope: !1248)
!2344 = !DILocation(line: 40, column: 5, scope: !1248, atomGroup: 2, atomRank: 1)
!2345 = !DILocation(line: 40, column: 19, scope: !1248, atomGroup: 4, atomRank: 2)
!2346 = !DILocation(line: 40, column: 5, scope: !1248, atomGroup: 3, atomRank: 1)
!2347 = distinct !{!2347, !2342, !2348}
!2348 = !DILocation(line: 40, column: 19, scope: !1248)
!2349 = !DILocation(line: 41, column: 14, scope: !1265, atomGroup: 5, atomRank: 2)
!2350 = !DILocation(line: 41, column: 28, scope: !1265, atomGroup: 5, atomRank: 1)
!2351 = !DILocation(line: 41, column: 31, scope: !1265)
!2352 = !DILocation(line: 41, column: 37, scope: !1265, atomGroup: 6, atomRank: 2)
!2353 = !DILocation(line: 41, column: 45, scope: !1265, atomGroup: 6, atomRank: 1)
!2354 = !DILocation(line: 44, column: 35, scope: !1259, atomGroup: 19, atomRank: 2)
!2355 = !DILocation(line: 44, column: 17, scope: !1259)
!2356 = !DILocation(line: 44, column: 25, scope: !1259, atomGroup: 10, atomRank: 1)
!2357 = !DILocation(line: 44, column: 5, scope: !1248, atomGroup: 11, atomRank: 1)
!2358 = distinct !{!2358, !2359, !2360}
!2359 = !DILocation(line: 44, column: 5, scope: !1248)
!2360 = !DILocation(line: 52, column: 5, scope: !1248)
!2361 = !DILocation(line: 46, column: 22, scope: !1258, atomGroup: 170, atomRank: 1)
!2362 = !DILocation(line: 0, scope: !1258)
!2363 = !DILocation(line: 46, column: 9, scope: !1258)
!2364 = !DILocation(line: 46, column: 25, scope: !1258)
!2365 = !DILocation(line: 46, column: 37, scope: !1258, atomGroup: 14, atomRank: 2)
!2366 = !DILocation(line: 46, column: 45, scope: !1258, atomGroup: 14, atomRank: 1)
!2367 = !DILocation(line: 46, column: 60, scope: !1258)
!2368 = !DILocation(line: 0, scope: !1280, inlinedAt: !2369)
!2369 = distinct !DILocation(line: 46, column: 48, scope: !1258)
!2370 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2369, atomGroup: 2, atomRank: 1)
!2371 = !DILocation(line: 46, column: 118, scope: !1258)
!2372 = !DILocation(line: 46, column: 103, scope: !1258)
!2373 = !DILocation(line: 0, scope: !1280, inlinedAt: !2374)
!2374 = distinct !DILocation(line: 46, column: 91, scope: !1258)
!2375 = !DILocation(line: 34, column: 21, scope: !1280, inlinedAt: !2374, atomGroup: 2, atomRank: 1)
!2376 = !DILocation(line: 46, column: 88, scope: !1258)
!2377 = !DILocation(line: 46, column: 9, scope: !1258, atomGroup: 15, atomRank: 1)
!2378 = !DILocation(line: 47, column: 14, scope: !2164, atomGroup: 16, atomRank: 2)
!2379 = !DILocation(line: 46, column: 18, scope: !1258, atomGroup: 13, atomRank: 2)
!2380 = !DILocation(line: 46, column: 22, scope: !1258, atomGroup: 13, atomRank: 1)
!2381 = distinct !{!2381, !2363, !2382}
!2382 = !DILocation(line: 48, column: 9, scope: !1258)
!2383 = !DILocation(line: 49, column: 15, scope: !2170, atomGroup: 17, atomRank: 2)
!2384 = !DILocation(line: 54, column: 1, scope: !1248, atomGroup: 22, atomRank: 1)
!2385 = !DISubprogram(name: "Port_StoryVisualObjectId", scope: !407, file: !407, line: 81, type: !755, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2386 = distinct !DISubprogram(name: "Port_StoryMouthPose", scope: !407, file: !407, line: 629, type: !2387, scopeLine: 629, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2390, keyInstructions: true)
!2387 = !DISubroutineType(types: !2388)
!2388 = !{!12, !12, !2389, !2389}
!2389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!2390 = !{!2391, !2392, !2393, !2394, !2395, !2396, !2397, !2404, !2405, !2406, !2407, !2408}
!2391 = !DILocalVariable(name: "actor", arg: 1, scope: !2386, file: !407, line: 629, type: !12)
!2392 = !DILocalVariable(name: "out", arg: 2, scope: !2386, file: !407, line: 629, type: !2389)
!2393 = !DILocalVariable(name: "forward", arg: 3, scope: !2386, file: !407, line: 629, type: !2389)
!2394 = !DILocalVariable(name: "c", scope: !2386, file: !407, line: 630, type: !234)
!2395 = !DILocalVariable(name: "mouth", scope: !2386, file: !407, line: 630, type: !19)
!2396 = !DILocalVariable(name: "dir", scope: !2386, file: !407, line: 630, type: !19)
!2397 = !DILocalVariable(name: "jaw", scope: !2386, file: !407, line: 630, type: !2398)
!2398 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !20, line: 27, baseType: !2399)
!2399 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !20, line: 25, size: 512, elements: !2400)
!2400 = !{!2401}
!2401 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !2399, file: !20, line: 26, baseType: !2402, size: 512)
!2402 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 512, elements: !2403)
!2403 = !{!266, !266}
!2404 = !DILocalVariable(name: "head", scope: !2386, file: !407, line: 630, type: !2398)
!2405 = !DILocalVariable(name: "h", scope: !2386, file: !407, line: 630, type: !24)
!2406 = !DILocalVariable(name: "len", scope: !2386, file: !407, line: 630, type: !24)
!2407 = !DILocalVariable(name: "object", scope: !2386, file: !407, line: 630, type: !12)
!2408 = !DILocalVariable(name: "dy", scope: !2409, file: !407, line: 644, type: !24)
!2409 = distinct !DILexicalBlock(scope: !2386, file: !407, line: 644, column: 2)
!2410 = distinct !DIAssignID()
!2411 = !DILocation(line: 0, scope: !2386)
!2412 = distinct !DIAssignID()
!2413 = !DILocation(line: 630, column: 85, scope: !2386)
!2414 = !DILocation(line: 633, column: 12, scope: !2415, atomGroup: 1, atomRank: 1)
!2415 = distinct !DILexicalBlock(scope: !2386, file: !407, line: 633, column: 5)
!2416 = !DILocation(line: 633, column: 28, scope: !2415, atomGroup: 3, atomRank: 3)
!2417 = !DILocation(line: 633, column: 28, scope: !2415, atomGroup: 3, atomRank: 2)
!2418 = !DILocation(line: 633, column: 47, scope: !2415, atomGroup: 4, atomRank: 2)
!2419 = !DILocation(line: 633, column: 23, scope: !2415, atomGroup: 4, atomRank: 1)
!2420 = !DILocation(line: 636, column: 43, scope: !2386)
!2421 = !DILocation(line: 636, column: 9, scope: !2386, atomGroup: 6, atomRank: 2)
!2422 = !DILocation(line: 637, column: 2, scope: !2386)
!2423 = !DILocation(line: 637, column: 42, scope: !2386)
!2424 = !DILocation(line: 638, column: 33, scope: !2386)
!2425 = !DILocation(line: 638, column: 8, scope: !2386)
!2426 = !DILocation(line: 638, column: 8, scope: !2386, atomGroup: 7, atomRank: 1)
!2427 = !DILocation(line: 638, column: 68, scope: !2386)
!2428 = !DILocation(line: 638, column: 44, scope: !2386, atomGroup: 8, atomRank: 2)
!2429 = !DILocation(line: 639, column: 9, scope: !2386)
!2430 = !DILocation(line: 639, column: 29, scope: !2386)
!2431 = !DILocation(line: 639, column: 49, scope: !2386)
!2432 = !DILocation(line: 640, column: 22, scope: !2386)
!2433 = !DILocation(line: 640, column: 34, scope: !2386)
!2434 = !DILocation(line: 640, column: 28, scope: !2386)
!2435 = !DILocation(line: 640, column: 46, scope: !2386)
!2436 = !DILocation(line: 640, column: 40, scope: !2386)
!2437 = !DILocation(line: 640, column: 6, scope: !2386, atomGroup: 12, atomRank: 2)
!2438 = !DILocation(line: 640, column: 62, scope: !2439, atomGroup: 13, atomRank: 2)
!2439 = distinct !DILexicalBlock(scope: !2386, file: !407, line: 640, column: 57)
!2440 = !DILocation(line: 640, column: 57, scope: !2439, atomGroup: 13, atomRank: 1)
!2441 = !DILocation(line: 639, column: 48, scope: !2386, atomGroup: 11, atomRank: 2)
!2442 = !DILocation(line: 639, column: 28, scope: !2386, atomGroup: 10, atomRank: 2)
!2443 = !DILocation(line: 639, column: 8, scope: !2386, atomGroup: 9, atomRank: 2)
!2444 = !DILocation(line: 641, column: 7, scope: !2386, atomGroup: 15, atomRank: 2)
!2445 = !DILocation(line: 641, column: 18, scope: !2386, atomGroup: 16, atomRank: 2)
!2446 = !DILocation(line: 641, column: 29, scope: !2386, atomGroup: 17, atomRank: 2)
!2447 = !DILocation(line: 641, column: 66, scope: !2386)
!2448 = !DILocation(line: 641, column: 41, scope: !2386, atomGroup: 18, atomRank: 2)
!2449 = !DILocation(line: 644, column: 23, scope: !2409)
!2450 = !DILocation(line: 644, column: 35, scope: !2409)
!2451 = !DILocation(line: 644, column: 49, scope: !2409)
!2452 = !DILocation(line: 644, column: 61, scope: !2409)
!2453 = !DILocation(line: 644, column: 48, scope: !2409)
!2454 = !DILocation(line: 644, column: 75, scope: !2409)
!2455 = !DILocation(line: 644, column: 87, scope: !2409)
!2456 = !DILocation(line: 644, column: 74, scope: !2409)
!2457 = !DILocation(line: 644, column: 12, scope: !2409, atomGroup: 19, atomRank: 2)
!2458 = !DILocation(line: 0, scope: !2409)
!2459 = !DILocation(line: 645, column: 8, scope: !2460, atomGroup: 20, atomRank: 2)
!2460 = distinct !DILexicalBlock(scope: !2409, file: !407, line: 645, column: 6)
!2461 = !DILocation(line: 645, column: 8, scope: !2460, atomGroup: 20, atomRank: 1)
!2462 = !DILocation(line: 645, column: 33, scope: !2463)
!2463 = distinct !DILexicalBlock(scope: !2460, file: !407, line: 645, column: 23)
!2464 = !DILocation(line: 645, column: 45, scope: !2463)
!2465 = !DILocation(line: 645, column: 48, scope: !2463)
!2466 = !DILocation(line: 645, column: 50, scope: !2463)
!2467 = !DILocation(line: 645, column: 31, scope: !2463, atomGroup: 21, atomRank: 2)
!2468 = !DILocation(line: 645, column: 74, scope: !2463)
!2469 = !DILocation(line: 645, column: 86, scope: !2463)
!2470 = !DILocation(line: 645, column: 89, scope: !2463)
!2471 = !DILocation(line: 645, column: 91, scope: !2463)
!2472 = !DILocation(line: 645, column: 72, scope: !2463, atomGroup: 22, atomRank: 2)
!2473 = !DILocation(line: 645, column: 115, scope: !2463)
!2474 = !DILocation(line: 645, column: 127, scope: !2463)
!2475 = !DILocation(line: 645, column: 130, scope: !2463)
!2476 = !DILocation(line: 645, column: 132, scope: !2463)
!2477 = !DILocation(line: 645, column: 113, scope: !2463, atomGroup: 23, atomRank: 2)
!2478 = !DILocation(line: 645, column: 147, scope: !2463)
!2479 = !DILocation(line: 646, column: 16, scope: !2386)
!2480 = !DILocation(line: 646, column: 18, scope: !2386)
!2481 = !DILocation(line: 646, column: 9, scope: !2386, atomGroup: 24, atomRank: 2)
!2482 = !DILocation(line: 646, column: 47, scope: !2386)
!2483 = !DILocation(line: 646, column: 49, scope: !2386)
!2484 = !DILocation(line: 646, column: 40, scope: !2386, atomGroup: 25, atomRank: 2)
!2485 = !DILocation(line: 646, column: 78, scope: !2386)
!2486 = !DILocation(line: 646, column: 80, scope: !2386)
!2487 = !DILocation(line: 646, column: 71, scope: !2386, atomGroup: 26, atomRank: 2)
!2488 = !DILocation(line: 647, column: 7, scope: !2386, atomGroup: 28, atomRank: 1)
!2489 = !DILocation(line: 647, column: 22, scope: !2386, atomGroup: 29, atomRank: 1)
!2490 = !DILocation(line: 647, column: 26, scope: !2386, atomGroup: 30, atomRank: 1)
!2491 = !DILocation(line: 648, column: 1, scope: !2386)
!2492 = !DILocation(line: 648, column: 1, scope: !2386, atomGroup: 31, atomRank: 1)
!2493 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !407, file: !407, line: 88, type: !2494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2494 = !DISubroutineType(types: !2495)
!2495 = !{!24, !31}
!2496 = !DISubprogram(name: "Port_Fx_SetTint", scope: !2051, file: !2051, line: 39, type: !685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2497 = !DISubprogram(name: "Port_Fx_WorldMouthSpit", scope: !407, file: !407, line: 90, type: !2498, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2498 = !DISubroutineType(types: !2499)
!2499 = !{null, !2500, !2500, !12}
!2500 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2501, size: 64)
!2501 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!2502 = !DISubprogram(name: "Port_Fx_ResetTint", scope: !2051, file: !2051, line: 40, type: !527, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2503 = distinct !DISubprogram(name: "BtlChar_SetFxBit", scope: !407, file: !407, line: 183, type: !2069, scopeLine: 183, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2504, keyInstructions: true)
!2504 = !{!2505, !2506}
!2505 = !DILocalVariable(name: "chr", arg: 1, scope: !2503, file: !407, line: 183, type: !531)
!2506 = !DILocalVariable(name: "n", arg: 2, scope: !2503, file: !407, line: 183, type: !31)
!2507 = !DILocation(line: 0, scope: !2503)
!2508 = !DILocation(line: 184, column: 36, scope: !2503)
!2509 = !DILocation(line: 184, column: 30, scope: !2503)
!2510 = !DILocation(line: 184, column: 10, scope: !2503)
!2511 = !DILocation(line: 184, column: 19, scope: !2503)
!2512 = !DILocation(line: 184, column: 5, scope: !2503)
!2513 = !DILocation(line: 184, column: 25, scope: !2503)
!2514 = !DILocation(line: 184, column: 25, scope: !2503, atomGroup: 1, atomRank: 2)
!2515 = !DILocation(line: 184, column: 25, scope: !2503, atomGroup: 1, atomRank: 1)
!2516 = !DILocation(line: 185, column: 1, scope: !2503, atomGroup: 2, atomRank: 1)
!2517 = distinct !DISubprogram(name: "BtlChar_ClearFxBit", scope: !407, file: !407, line: 188, type: !2069, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2518, keyInstructions: true)
!2518 = !{!2519, !2520, !2521}
!2519 = !DILocalVariable(name: "chr", arg: 1, scope: !2517, file: !407, line: 188, type: !531)
!2520 = !DILocalVariable(name: "n", arg: 2, scope: !2517, file: !407, line: 188, type: !31)
!2521 = !DILocalVariable(name: "mask", scope: !2517, file: !407, line: 189, type: !43)
!2522 = !DILocation(line: 0, scope: !2517)
!2523 = !DILocation(line: 189, column: 23, scope: !2517)
!2524 = !DILocation(line: 189, column: 17, scope: !2517, atomGroup: 1, atomRank: 3)
!2525 = !DILocation(line: 191, column: 10, scope: !2517)
!2526 = !DILocation(line: 191, column: 19, scope: !2517)
!2527 = !DILocation(line: 191, column: 5, scope: !2517)
!2528 = !DILocation(line: 191, column: 25, scope: !2517)
!2529 = !DILocation(line: 191, column: 25, scope: !2517, atomGroup: 2, atomRank: 2)
!2530 = !DILocation(line: 191, column: 25, scope: !2517, atomGroup: 2, atomRank: 1)
!2531 = !DILocation(line: 192, column: 1, scope: !2517, atomGroup: 3, atomRank: 1)
!2532 = distinct !DISubprogram(name: "BtlChar_TestFxBit", scope: !407, file: !407, line: 195, type: !2533, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2535, keyInstructions: true)
!2533 = !DISubroutineType(types: !2534)
!2534 = !{!31, !531, !31}
!2535 = !{!2536, !2537, !2538}
!2536 = !DILocalVariable(name: "chr", arg: 1, scope: !2532, file: !407, line: 195, type: !531)
!2537 = !DILocalVariable(name: "n", arg: 2, scope: !2532, file: !407, line: 195, type: !31)
!2538 = !DILocalVariable(name: "mask", scope: !2532, file: !407, line: 196, type: !43)
!2539 = !DILocation(line: 0, scope: !2532)
!2540 = !DILocation(line: 196, column: 23, scope: !2532)
!2541 = !DILocation(line: 198, column: 18, scope: !2532)
!2542 = !DILocation(line: 198, column: 27, scope: !2532)
!2543 = !DILocation(line: 198, column: 13, scope: !2532)
!2544 = !DILocation(line: 198, column: 41, scope: !2532, atomGroup: 3, atomRank: 2)
!2545 = !DILocation(line: 198, column: 5, scope: !2532, atomGroup: 3, atomRank: 1)
!2546 = distinct !DISubprogram(name: "BtlChar_TestPrevFxBit", scope: !407, file: !407, line: 202, type: !2533, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2547, keyInstructions: true)
!2547 = !{!2548, !2549, !2550}
!2548 = !DILocalVariable(name: "chr", arg: 1, scope: !2546, file: !407, line: 202, type: !531)
!2549 = !DILocalVariable(name: "n", arg: 2, scope: !2546, file: !407, line: 202, type: !31)
!2550 = !DILocalVariable(name: "mask", scope: !2546, file: !407, line: 203, type: !43)
!2551 = !DILocation(line: 0, scope: !2546)
!2552 = !DILocation(line: 203, column: 23, scope: !2546)
!2553 = !DILocation(line: 205, column: 18, scope: !2546)
!2554 = !DILocation(line: 205, column: 31, scope: !2546)
!2555 = !DILocation(line: 205, column: 13, scope: !2546)
!2556 = !DILocation(line: 205, column: 45, scope: !2546, atomGroup: 3, atomRank: 2)
!2557 = !DILocation(line: 205, column: 5, scope: !2546, atomGroup: 3, atomRank: 1)
!2558 = distinct !DISubprogram(name: "BtlChar_IsFxBitNew", scope: !407, file: !407, line: 209, type: !2533, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2559, keyInstructions: true)
!2559 = !{!2560, !2561, !2562}
!2560 = !DILocalVariable(name: "chr", arg: 1, scope: !2558, file: !407, line: 209, type: !531)
!2561 = !DILocalVariable(name: "n", arg: 2, scope: !2558, file: !407, line: 209, type: !31)
!2562 = !DILocalVariable(name: "r", scope: !2558, file: !407, line: 210, type: !31)
!2563 = !DILocation(line: 0, scope: !2558)
!2564 = !DILocation(line: 0, scope: !2532, inlinedAt: !2565)
!2565 = distinct !DILocation(line: 212, column: 9, scope: !2566)
!2566 = distinct !DILexicalBlock(scope: !2558, file: !407, line: 212, column: 9)
!2567 = !DILocation(line: 196, column: 23, scope: !2532, inlinedAt: !2565)
!2568 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !2565)
!2569 = !DILocation(line: 198, column: 27, scope: !2532, inlinedAt: !2565)
!2570 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2565)
!2571 = !DILocation(line: 212, column: 9, scope: !2566, atomGroup: 2, atomRank: 2)
!2572 = !DILocation(line: 212, column: 9, scope: !2566, atomGroup: 2, atomRank: 1)
!2573 = !DILocation(line: 0, scope: !2546, inlinedAt: !2574)
!2574 = distinct !DILocation(line: 213, column: 13, scope: !2575)
!2575 = distinct !DILexicalBlock(scope: !2566, file: !407, line: 212, column: 36)
!2576 = !DILocation(line: 205, column: 18, scope: !2546, inlinedAt: !2574)
!2577 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !2574)
!2578 = !DILocation(line: 205, column: 45, scope: !2546, inlinedAt: !2574, atomGroup: 3, atomRank: 2)
!2579 = !DILocation(line: 213, column: 43, scope: !2575, atomGroup: 3, atomRank: 2)
!2580 = !DILocation(line: 214, column: 5, scope: !2575)
!2581 = !DILocation(line: 215, column: 5, scope: !2558, atomGroup: 5, atomRank: 1)
!2582 = distinct !DISubprogram(name: "BtlChar_IsFxBitEnded", scope: !407, file: !407, line: 219, type: !2533, scopeLine: 219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2583, keyInstructions: true)
!2583 = !{!2584, !2585, !2586}
!2584 = !DILocalVariable(name: "chr", arg: 1, scope: !2582, file: !407, line: 219, type: !531)
!2585 = !DILocalVariable(name: "n", arg: 2, scope: !2582, file: !407, line: 219, type: !31)
!2586 = !DILocalVariable(name: "r", scope: !2582, file: !407, line: 220, type: !31)
!2587 = !DILocation(line: 0, scope: !2582)
!2588 = !DILocation(line: 0, scope: !2532, inlinedAt: !2589)
!2589 = distinct !DILocation(line: 222, column: 10, scope: !2590)
!2590 = distinct !DILexicalBlock(scope: !2582, file: !407, line: 222, column: 9)
!2591 = !DILocation(line: 196, column: 23, scope: !2532, inlinedAt: !2589)
!2592 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !2589)
!2593 = !DILocation(line: 198, column: 27, scope: !2532, inlinedAt: !2589)
!2594 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2589)
!2595 = !DILocation(line: 222, column: 10, scope: !2590, atomGroup: 2, atomRank: 2)
!2596 = !DILocation(line: 222, column: 9, scope: !2590, atomGroup: 2, atomRank: 1)
!2597 = !DILocation(line: 0, scope: !2546, inlinedAt: !2598)
!2598 = distinct !DILocation(line: 223, column: 13, scope: !2599)
!2599 = distinct !DILexicalBlock(scope: !2590, file: !407, line: 222, column: 37)
!2600 = !DILocation(line: 205, column: 18, scope: !2546, inlinedAt: !2598)
!2601 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !2598)
!2602 = !DILocation(line: 205, column: 45, scope: !2546, inlinedAt: !2598, atomGroup: 3, atomRank: 2)
!2603 = !DILocation(line: 224, column: 5, scope: !2599)
!2604 = !DILocation(line: 225, column: 5, scope: !2582, atomGroup: 5, atomRank: 1)
!2605 = distinct !DISubprogram(name: "BtlChar_GetHitSoundLine", scope: !407, file: !407, line: 229, type: !367, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2606, keyInstructions: true)
!2606 = !{!2607}
!2607 = !DILocalVariable(name: "kind", arg: 1, scope: !2605, file: !407, line: 229, type: !31)
!2608 = !DILocation(line: 0, scope: !2605)
!2609 = !DILocation(line: 230, column: 5, scope: !2605, atomGroup: 1, atomRank: 1)
!2610 = !DILocation(line: 237, column: 16, scope: !2611, atomGroup: 2, atomRank: 2)
!2611 = distinct !DILexicalBlock(scope: !2605, file: !407, line: 230, column: 19)
!2612 = !DILocation(line: 237, column: 9, scope: !2611, atomGroup: 2, atomRank: 1)
!2613 = !DILocation(line: 243, column: 16, scope: !2611)
!2614 = !DILocation(line: 243, column: 36, scope: !2611, atomGroup: 3, atomRank: 2)
!2615 = !DILocation(line: 243, column: 9, scope: !2611, atomGroup: 3, atomRank: 1)
!2616 = !DILocation(line: 247, column: 9, scope: !2611, atomGroup: 5, atomRank: 1)
!2617 = !DILocation(line: 249, column: 9, scope: !2611, atomGroup: 6, atomRank: 1)
!2618 = !DILocation(line: 251, column: 5, scope: !2605, atomGroup: 7, atomRank: 1)
!2619 = !DILocation(line: 252, column: 1, scope: !2605, atomGroup: 8, atomRank: 1)
!2620 = !DISubprogram(name: "BtlChar_FrameMod", scope: !407, file: !407, line: 130, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2621 = distinct !DISubprogram(name: "BtlChar_SpawnFxBits3C", scope: !407, file: !407, line: 255, type: !2622, scopeLine: 255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2624, keyInstructions: true)
!2622 = !DISubroutineType(types: !2623)
!2623 = !{null, !531}
!2624 = !{!2625, !2626, !2637, !2638}
!2625 = !DILocalVariable(name: "chr", arg: 1, scope: !2621, file: !407, line: 255, type: !531)
!2626 = !DILocalVariable(name: "req", scope: !2621, file: !407, line: 256, type: !2627)
!2627 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberAuraReq", file: !236, line: 176, baseType: !2628)
!2628 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberAuraReq", file: !236, line: 168, size: 224, elements: !2629)
!2629 = !{!2630, !2631, !2632, !2633, !2634, !2635, !2636}
!2630 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !2628, file: !236, line: 169, baseType: !31, size: 32)
!2631 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !2628, file: !236, line: 170, baseType: !31, size: 32, offset: 32)
!2632 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !2628, file: !236, line: 171, baseType: !31, size: 32, offset: 64)
!2633 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !2628, file: !236, line: 172, baseType: !53, size: 32, offset: 96)
!2634 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !2628, file: !236, line: 173, baseType: !53, size: 32, offset: 128)
!2635 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !2628, file: !236, line: 174, baseType: !53, size: 32, offset: 160)
!2636 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !2628, file: !236, line: 175, baseType: !53, size: 32, offset: 192)
!2637 = !DILocalVariable(name: "kind", scope: !2621, file: !407, line: 257, type: !31)
!2638 = !DILocalVariable(name: "unkA24", scope: !2639, file: !407, line: 275, type: !31)
!2639 = distinct !DILexicalBlock(scope: !2640, file: !407, line: 274, column: 20)
!2640 = distinct !DILexicalBlock(scope: !2621, file: !407, line: 274, column: 9)
!2641 = distinct !DIAssignID()
!2642 = !DILocation(line: 0, scope: !2621)
!2643 = !DILocation(line: 256, column: 5, scope: !2621)
!2644 = !DILocation(line: 0, scope: !2532, inlinedAt: !2645)
!2645 = distinct !DILocation(line: 259, column: 9, scope: !2646)
!2646 = distinct !DILexicalBlock(scope: !2621, file: !407, line: 259, column: 9)
!2647 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2645)
!2648 = !DILocation(line: 259, column: 9, scope: !2646, atomGroup: 2, atomRank: 1)
!2649 = !DILocation(line: 0, scope: !2532, inlinedAt: !2650)
!2650 = distinct !DILocation(line: 262, column: 9, scope: !2651)
!2651 = distinct !DILexicalBlock(scope: !2621, file: !407, line: 262, column: 9)
!2652 = !DILocation(line: 262, column: 9, scope: !2651, atomGroup: 4, atomRank: 2)
!2653 = !DILocation(line: 262, column: 9, scope: !2651, atomGroup: 4, atomRank: 1)
!2654 = !DILocation(line: 0, scope: !2532, inlinedAt: !2655)
!2655 = distinct !DILocation(line: 265, column: 9, scope: !2656)
!2656 = distinct !DILexicalBlock(scope: !2621, file: !407, line: 265, column: 9)
!2657 = !DILocation(line: 265, column: 9, scope: !2656, atomGroup: 6, atomRank: 2)
!2658 = !DILocation(line: 265, column: 9, scope: !2656, atomGroup: 6, atomRank: 1)
!2659 = !DILocation(line: 0, scope: !2532, inlinedAt: !2660)
!2660 = distinct !DILocation(line: 268, column: 9, scope: !2661)
!2661 = distinct !DILexicalBlock(scope: !2621, file: !407, line: 268, column: 9)
!2662 = !DILocation(line: 268, column: 9, scope: !2661, atomGroup: 8, atomRank: 2)
!2663 = !DILocation(line: 268, column: 9, scope: !2661, atomGroup: 8, atomRank: 1)
!2664 = !DILocation(line: 0, scope: !2532, inlinedAt: !2665)
!2665 = distinct !DILocation(line: 271, column: 9, scope: !2666)
!2666 = distinct !DILexicalBlock(scope: !2621, file: !407, line: 271, column: 9)
!2667 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2665)
!2668 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !2665, atomGroup: 3, atomRank: 2)
!2669 = !DILocation(line: 271, column: 9, scope: !2666, atomGroup: 10, atomRank: 2)
!2670 = !DILocation(line: 271, column: 9, scope: !2666, atomGroup: 10, atomRank: 1)
!2671 = !DILocation(line: 274, column: 14, scope: !2640, atomGroup: 12, atomRank: 2)
!2672 = !DILocation(line: 274, column: 14, scope: !2640, atomGroup: 12, atomRank: 1)
!2673 = !DILocation(line: 277, column: 26, scope: !2639)
!2674 = !DILocation(line: 277, column: 26, scope: !2639, atomGroup: 13, atomRank: 2)
!2675 = !DILocation(line: 277, column: 19, scope: !2639, atomGroup: 13, atomRank: 1)
!2676 = distinct !DIAssignID()
!2677 = !DILocation(line: 278, column: 18, scope: !2639)
!2678 = !DILocation(line: 278, column: 39, scope: !2639)
!2679 = !DILocation(line: 278, column: 39, scope: !2639, atomGroup: 14, atomRank: 2)
!2680 = !DILocation(line: 0, scope: !2639)
!2681 = !DILocation(line: 279, column: 13, scope: !2639)
!2682 = !DILocation(line: 279, column: 18, scope: !2639, atomGroup: 15, atomRank: 1)
!2683 = distinct !DIAssignID()
!2684 = !DILocation(line: 280, column: 13, scope: !2639)
!2685 = !DILocation(line: 280, column: 18, scope: !2639, atomGroup: 16, atomRank: 1)
!2686 = distinct !DIAssignID()
!2687 = !DILocation(line: 281, column: 9, scope: !2639, atomGroup: 17, atomRank: 1)
!2688 = !DILocation(line: 284, column: 24, scope: !2689, atomGroup: 18, atomRank: 2)
!2689 = distinct !DILexicalBlock(scope: !2639, file: !407, line: 281, column: 23)
!2690 = distinct !DIAssignID()
!2691 = !DILocation(line: 285, column: 25, scope: !2689, atomGroup: 19, atomRank: 2)
!2692 = distinct !DIAssignID()
!2693 = !DILocation(line: 286, column: 25, scope: !2689, atomGroup: 20, atomRank: 2)
!2694 = distinct !DIAssignID()
!2695 = !DILocation(line: 287, column: 25, scope: !2689, atomGroup: 21, atomRank: 2)
!2696 = distinct !DIAssignID()
!2697 = !DILocation(line: 288, column: 13, scope: !2689, atomGroup: 22, atomRank: 1)
!2698 = !DILocation(line: 292, column: 24, scope: !2689, atomGroup: 23, atomRank: 2)
!2699 = !DILocation(line: 293, column: 25, scope: !2689, atomGroup: 24, atomRank: 2)
!2700 = !DILocation(line: 294, column: 25, scope: !2689, atomGroup: 25, atomRank: 2)
!2701 = !DILocation(line: 295, column: 25, scope: !2689, atomGroup: 26, atomRank: 2)
!2702 = !DILocation(line: 296, column: 13, scope: !2689, atomGroup: 27, atomRank: 1)
!2703 = !DILocation(line: 0, scope: !2689)
!2704 = !DILocation(line: 298, column: 9, scope: !2639)
!2705 = !DILocation(line: 299, column: 5, scope: !2639)
!2706 = !DILocation(line: 300, column: 1, scope: !2621)
!2707 = !DILocation(line: 300, column: 1, scope: !2621, atomGroup: 28, atomRank: 1)
!2708 = !DISubprogram(name: "BtlChar_GetObj", scope: !407, file: !407, line: 127, type: !2709, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2709 = !DISubroutineType(types: !2710)
!2710 = !{!2711, !531}
!2711 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2712, size: 64)
!2712 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberObj", file: !236, line: 156, baseType: !2713)
!2713 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberObj", file: !236, line: 151, size: 25856, elements: !2714)
!2714 = !{!2715, !2719, !2720, !2724}
!2715 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2713, file: !236, line: 152, baseType: !2716, size: 20768)
!2716 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 20768, elements: !2717)
!2717 = !{!2718}
!2718 = !DISubrange(count: 2596)
!2719 = !DIDerivedType(tag: DW_TAG_member, name: "unkA24", scope: !2713, file: !236, line: 153, baseType: !31, size: 32, offset: 20768)
!2720 = !DIDerivedType(tag: DW_TAG_member, name: "unkA28", scope: !2713, file: !236, line: 154, baseType: !2721, size: 5024, offset: 20800)
!2721 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 5024, elements: !2722)
!2722 = !{!2723}
!2723 = !DISubrange(count: 628)
!2724 = !DIDerivedType(tag: DW_TAG_member, name: "unkC9C", scope: !2713, file: !236, line: 155, baseType: !14, size: 32, offset: 25824)
!2725 = !DISubprogram(name: "BtlSkill_GetShotUnk30", scope: !407, file: !407, line: 150, type: !2726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2726 = !DISubroutineType(types: !2727)
!2727 = !{!53, !531, !31}
!2728 = !DISubprogram(name: "BtlSkill_GetShotTime", scope: !407, file: !407, line: 151, type: !2726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2729 = !DISubprogram(name: "BtlSkill_GetShotSpeed", scope: !407, file: !407, line: 152, type: !2726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2730 = !DISubprogram(name: "BtlSkill_GetShotTurnRate", scope: !407, file: !407, line: 153, type: !2726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2731 = !DISubprogram(name: "BtlSuper_GetShotUnk6C", scope: !407, file: !407, line: 154, type: !2726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2732 = !DISubprogram(name: "BtlSuper_GetShotTime", scope: !407, file: !407, line: 155, type: !2726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2733 = !DISubprogram(name: "BtlSuper_GetShotSpeed", scope: !407, file: !407, line: 156, type: !2726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2734 = !DISubprogram(name: "BtlSuper_GetShotTurnRate", scope: !407, file: !407, line: 157, type: !2726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2735 = !DISubprogram(name: "EftShot_Request", scope: !407, file: !407, line: 158, type: !2736, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2736 = !DISubroutineType(types: !2737)
!2737 = !{null, !2738}
!2738 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2627, size: 64)
!2739 = distinct !DISubprogram(name: "BtlChar_SpawnFxBits0", scope: !407, file: !407, line: 303, type: !2622, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2740, keyInstructions: true)
!2740 = !{!2741, !2742}
!2741 = !DILocalVariable(name: "chr", arg: 1, scope: !2739, file: !407, line: 303, type: !531)
!2742 = !DILocalVariable(name: "req", scope: !2739, file: !407, line: 304, type: !2743)
!2743 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberFx0Req", file: !236, line: 182, baseType: !2744)
!2744 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberFx0Req", file: !236, line: 179, size: 64, elements: !2745)
!2745 = !{!2746, !2747}
!2746 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !2744, file: !236, line: 180, baseType: !31, size: 32)
!2747 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !2744, file: !236, line: 181, baseType: !31, size: 32, offset: 32)
!2748 = distinct !DIAssignID()
!2749 = !DILocation(line: 0, scope: !2739)
!2750 = !DILocation(line: 304, column: 5, scope: !2739)
!2751 = !DILocation(line: 0, scope: !2532, inlinedAt: !2752)
!2752 = distinct !DILocation(line: 306, column: 9, scope: !2753)
!2753 = distinct !DILexicalBlock(scope: !2739, file: !407, line: 306, column: 9)
!2754 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !2752)
!2755 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2752)
!2756 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !2752, atomGroup: 3, atomRank: 2)
!2757 = !DILocation(line: 306, column: 9, scope: !2753, atomGroup: 1, atomRank: 2)
!2758 = !DILocation(line: 306, column: 9, scope: !2753, atomGroup: 1, atomRank: 1)
!2759 = !DILocation(line: 307, column: 26, scope: !2760)
!2760 = distinct !DILexicalBlock(scope: !2753, file: !407, line: 306, column: 36)
!2761 = !DILocation(line: 307, column: 26, scope: !2760, atomGroup: 2, atomRank: 2)
!2762 = !DILocation(line: 307, column: 19, scope: !2760, atomGroup: 2, atomRank: 1)
!2763 = distinct !DIAssignID()
!2764 = !DILocation(line: 308, column: 13, scope: !2760)
!2765 = !DILocation(line: 308, column: 18, scope: !2760, atomGroup: 3, atomRank: 1)
!2766 = distinct !DIAssignID()
!2767 = !DILocation(line: 309, column: 22, scope: !2760)
!2768 = !DILocation(line: 309, column: 22, scope: !2760, atomGroup: 4, atomRank: 2)
!2769 = !DILocation(line: 309, column: 9, scope: !2760, atomGroup: 4, atomRank: 1)
!2770 = !DILocation(line: 0, scope: !2771)
!2771 = distinct !DILexicalBlock(scope: !2760, file: !407, line: 309, column: 31)
!2772 = distinct !DIAssignID()
!2773 = !DILocation(line: 348, column: 13, scope: !2774)
!2774 = distinct !DILexicalBlock(scope: !2775, file: !407, line: 347, column: 28)
!2775 = distinct !DILexicalBlock(scope: !2760, file: !407, line: 347, column: 13)
!2776 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2777)
!2777 = distinct !DILocation(line: 351, column: 9, scope: !2778)
!2778 = distinct !DILexicalBlock(scope: !2739, file: !407, line: 351, column: 9)
!2779 = !DILocation(line: 349, column: 9, scope: !2774)
!2780 = !DILocation(line: 0, scope: !2532, inlinedAt: !2777)
!2781 = !DILocation(line: 351, column: 9, scope: !2778, atomGroup: 30, atomRank: 2)
!2782 = !DILocation(line: 351, column: 35, scope: !2778, atomGroup: 30, atomRank: 1)
!2783 = !DILocation(line: 351, column: 43, scope: !2778)
!2784 = !DILocation(line: 351, column: 51, scope: !2778, atomGroup: 31, atomRank: 2)
!2785 = !DILocation(line: 351, column: 35, scope: !2778, atomGroup: 31, atomRank: 1)
!2786 = !DILocation(line: 352, column: 9, scope: !2787)
!2787 = distinct !DILexicalBlock(scope: !2778, file: !407, line: 351, column: 57)
!2788 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2789)
!2789 = distinct !DILocation(line: 354, column: 9, scope: !2790)
!2790 = distinct !DILexicalBlock(scope: !2739, file: !407, line: 354, column: 9)
!2791 = !DILocation(line: 353, column: 5, scope: !2787)
!2792 = !DILocation(line: 0, scope: !2532, inlinedAt: !2789)
!2793 = !DILocation(line: 354, column: 9, scope: !2790, atomGroup: 32, atomRank: 2)
!2794 = !DILocation(line: 354, column: 35, scope: !2790, atomGroup: 32, atomRank: 1)
!2795 = !DILocation(line: 354, column: 43, scope: !2790)
!2796 = !DILocation(line: 354, column: 51, scope: !2790, atomGroup: 33, atomRank: 2)
!2797 = !DILocation(line: 354, column: 35, scope: !2790, atomGroup: 33, atomRank: 1)
!2798 = !DILocation(line: 355, column: 9, scope: !2799)
!2799 = distinct !DILexicalBlock(scope: !2790, file: !407, line: 354, column: 57)
!2800 = !DILocation(line: 356, column: 5, scope: !2799)
!2801 = !DILocation(line: 357, column: 1, scope: !2739)
!2802 = !DILocation(line: 357, column: 1, scope: !2739, atomGroup: 34, atomRank: 1)
!2803 = !DISubprogram(name: "EftTransform_Start", scope: !407, file: !407, line: 159, type: !2804, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2804 = !DISubroutineType(types: !2805)
!2805 = !{null, !2806}
!2806 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2743, size: 64)
!2807 = !DISubprogram(name: "EftTransform_Flash", scope: !407, file: !407, line: 160, type: !527, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2808 = !DISubprogram(name: "EftTransform_End", scope: !407, file: !407, line: 161, type: !527, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2809 = distinct !DISubprogram(name: "BtlChar_SpawnHitFx", scope: !407, file: !407, line: 389, type: !2622, scopeLine: 389, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2810, keyInstructions: true)
!2810 = !{!2811, !2812, !2821, !2822, !2835, !2837, !2840, !2841, !2844, !2845, !2846, !2847, !2848, !2849, !2852, !2855, !2858, !2861, !2862, !2863, !2864, !2865, !2866, !2867, !2870, !2872, !2873}
!2811 = !DILocalVariable(name: "chr", arg: 1, scope: !2809, file: !407, line: 389, type: !531)
!2812 = !DILocalVariable(name: "req", scope: !2809, file: !407, line: 390, type: !2813)
!2813 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberHitFxReq", file: !236, line: 191, baseType: !2814)
!2814 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberHitFxReq", file: !236, line: 185, size: 352, elements: !2815)
!2815 = !{!2816, !2817, !2818, !2819, !2820}
!2816 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2814, file: !236, line: 186, baseType: !19, size: 128)
!2817 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !2814, file: !236, line: 187, baseType: !19, size: 128, offset: 128)
!2818 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !2814, file: !236, line: 188, baseType: !31, size: 32, offset: 256)
!2819 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !2814, file: !236, line: 189, baseType: !31, size: 32, offset: 288)
!2820 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !2814, file: !236, line: 190, baseType: !31, size: 32, offset: 320)
!2821 = !DILocalVariable(name: "sound", scope: !2809, file: !407, line: 391, type: !31)
!2822 = !DILocalVariable(name: "pose", scope: !2809, file: !407, line: 392, type: !2823)
!2823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2824, size: 32)
!2824 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberPose", file: !236, line: 165, baseType: !2825)
!2825 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberPose", file: !236, line: 159, size: 1216, elements: !2826)
!2826 = !{!2827, !2828, !2829, !2830, !2834}
!2827 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !2825, file: !236, line: 160, baseType: !19, size: 128)
!2828 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !2825, file: !236, line: 161, baseType: !53, size: 32, offset: 128)
!2829 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !2825, file: !236, line: 162, baseType: !53, size: 32, offset: 160)
!2830 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !2825, file: !236, line: 163, baseType: !2831, size: 992, offset: 192)
!2831 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 992, elements: !2832)
!2832 = !{!2833}
!2833 = !DISubrange(count: 124)
!2834 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !2825, file: !236, line: 164, baseType: !53, size: 32, offset: 1184)
!2835 = !DILocalVariable(name: "obj", scope: !2809, file: !407, line: 393, type: !2836)
!2836 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2712, size: 32)
!2837 = !DILocalVariable(name: "guarded", scope: !2838, file: !407, line: 399, type: !31)
!2838 = distinct !DILexicalBlock(scope: !2839, file: !407, line: 398, column: 39)
!2839 = distinct !DILexicalBlock(scope: !2809, file: !407, line: 398, column: 9)
!2840 = !DILocalVariable(name: "level", scope: !2838, file: !407, line: 400, type: !31)
!2841 = !DILocalVariable(name: "yaw", scope: !2842, file: !407, line: 518, type: !53)
!2842 = distinct !DILexicalBlock(scope: !2843, file: !407, line: 517, column: 24)
!2843 = distinct !DILexicalBlock(scope: !2809, file: !407, line: 517, column: 9)
!2844 = !DILocalVariable(name: "pitch", scope: !2842, file: !407, line: 519, type: !53)
!2845 = !DILocalVariable(name: "sinYaw", scope: !2842, file: !407, line: 520, type: !53)
!2846 = !DILocalVariable(name: "cosYaw", scope: !2842, file: !407, line: 521, type: !53)
!2847 = !DILocalVariable(name: "sinPitch", scope: !2842, file: !407, line: 522, type: !53)
!2848 = !DILocalVariable(name: "cosPitch", scope: !2842, file: !407, line: 523, type: !53)
!2849 = !DILocalVariable(name: "target", scope: !2850, file: !407, line: 530, type: !19)
!2850 = distinct !DILexicalBlock(scope: !2851, file: !407, line: 529, column: 43)
!2851 = distinct !DILexicalBlock(scope: !2842, file: !407, line: 529, column: 13)
!2852 = !DILocalVariable(name: "target", scope: !2853, file: !407, line: 539, type: !19)
!2853 = distinct !DILexicalBlock(scope: !2854, file: !407, line: 538, column: 50)
!2854 = distinct !DILexicalBlock(scope: !2851, file: !407, line: 538, column: 20)
!2855 = !DILocalVariable(name: "target", scope: !2856, file: !407, line: 549, type: !19)
!2856 = distinct !DILexicalBlock(scope: !2857, file: !407, line: 548, column: 50)
!2857 = distinct !DILexicalBlock(scope: !2854, file: !407, line: 548, column: 20)
!2858 = !DILocalVariable(name: "masks", scope: !2859, file: !407, line: 559, type: !2860)
!2859 = distinct !DILexicalBlock(scope: !2857, file: !407, line: 558, column: 16)
!2860 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 288, elements: !339)
!2861 = !DILocalVariable(name: "bits", scope: !2859, file: !407, line: 560, type: !14)
!2862 = !DILocalVariable(name: "hit", scope: !2859, file: !407, line: 561, type: !14)
!2863 = !DILocalVariable(name: "i", scope: !2859, file: !407, line: 562, type: !31)
!2864 = !DILocalVariable(name: "fwd", scope: !2859, file: !407, line: 563, type: !19)
!2865 = !DILocalVariable(name: "point", scope: !2859, file: !407, line: 564, type: !19)
!2866 = !DILocalVariable(name: "tmp", scope: !2859, file: !407, line: 565, type: !19)
!2867 = !DILocalVariable(name: "d", scope: !2868, file: !407, line: 585, type: !53)
!2868 = distinct !DILexicalBlock(scope: !2869, file: !407, line: 584, column: 27)
!2869 = distinct !DILexicalBlock(scope: !2859, file: !407, line: 584, column: 17)
!2870 = !DILocalVariable(name: "__r2l9", scope: !2871, file: !407, line: 587, type: !2389)
!2871 = distinct !DILexicalBlock(scope: !2868, file: !407, line: 587, column: 18)
!2872 = !DILocalVariable(name: "__r2l10", scope: !2871, file: !407, line: 587, type: !31)
!2873 = !DILocalVariable(name: "__r2l11", scope: !2871, file: !407, line: 587, type: !31)
!2874 = distinct !DIAssignID()
!2875 = !DILocation(line: 0, scope: !2809)
!2876 = distinct !DIAssignID()
!2877 = !DILocation(line: 0, scope: !2850)
!2878 = distinct !DIAssignID()
!2879 = !DILocation(line: 0, scope: !2853)
!2880 = distinct !DIAssignID()
!2881 = !DILocation(line: 0, scope: !2856)
!2882 = distinct !DIAssignID()
!2883 = !DILocation(line: 0, scope: !2859)
!2884 = distinct !DIAssignID()
!2885 = distinct !DIAssignID()
!2886 = !DILocation(line: 390, column: 5, scope: !2809)
!2887 = !DILocation(line: 392, column: 43, scope: !2809, atomGroup: 2, atomRank: 3)
!2888 = !DILocation(line: 392, column: 43, scope: !2809, atomGroup: 2, atomRank: 2)
!2889 = !DILocation(line: 393, column: 41, scope: !2809, atomGroup: 3, atomRank: 3)
!2890 = !DILocation(line: 393, column: 41, scope: !2809, atomGroup: 3, atomRank: 2)
!2891 = !DILocation(line: 395, column: 9, scope: !2809)
!2892 = !DILocation(line: 395, column: 14, scope: !2809, atomGroup: 4, atomRank: 1)
!2893 = distinct !DIAssignID()
!2894 = !DILocation(line: 396, column: 22, scope: !2809)
!2895 = !DILocation(line: 396, column: 22, scope: !2809, atomGroup: 5, atomRank: 2)
!2896 = !DILocation(line: 396, column: 9, scope: !2809)
!2897 = !DILocation(line: 396, column: 15, scope: !2809, atomGroup: 5, atomRank: 1)
!2898 = distinct !DIAssignID()
!2899 = !DILocation(line: 397, column: 9, scope: !2809)
!2900 = !DILocation(line: 397, column: 15, scope: !2809, atomGroup: 6, atomRank: 1)
!2901 = distinct !DIAssignID()
!2902 = !DILocation(line: 0, scope: !2532, inlinedAt: !2903)
!2903 = distinct !DILocation(line: 398, column: 9, scope: !2839)
!2904 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2903)
!2905 = !DILocation(line: 398, column: 9, scope: !2839, atomGroup: 7, atomRank: 2)
!2906 = !DILocation(line: 398, column: 9, scope: !2839, atomGroup: 7, atomRank: 1)
!2907 = !DILocation(line: 0, scope: !2838)
!2908 = !DILocation(line: 402, column: 17, scope: !2838, atomGroup: 9, atomRank: 2)
!2909 = !DILocation(line: 402, column: 9, scope: !2838, atomGroup: 9, atomRank: 1)
!2910 = !DILocation(line: 0, scope: !2911)
!2911 = distinct !DILexicalBlock(scope: !2838, file: !407, line: 402, column: 43)
!2912 = distinct !DIAssignID()
!2913 = !DILocation(line: 434, column: 17, scope: !2838, atomGroup: 30, atomRank: 2)
!2914 = !DILocation(line: 435, column: 42, scope: !2915)
!2915 = distinct !DILexicalBlock(scope: !2838, file: !407, line: 435, column: 13)
!2916 = !DILocation(line: 435, column: 13, scope: !2915)
!2917 = !DILocation(line: 435, column: 13, scope: !2915, atomGroup: 31, atomRank: 2)
!2918 = !DILocation(line: 435, column: 49, scope: !2915, atomGroup: 31, atomRank: 1)
!2919 = !DILocation(line: 435, column: 54, scope: !2915)
!2920 = !DILocation(line: 435, column: 75, scope: !2915)
!2921 = !DILocation(line: 435, column: 75, scope: !2915, atomGroup: 32, atomRank: 2)
!2922 = !DILocation(line: 438, column: 13, scope: !2923, atomGroup: 34, atomRank: 1)
!2923 = distinct !DILexicalBlock(scope: !2838, file: !407, line: 438, column: 13)
!2924 = !DILocation(line: 0, scope: !2925)
!2925 = distinct !DILexicalBlock(scope: !2926, file: !407, line: 439, column: 17)
!2926 = distinct !DILexicalBlock(scope: !2923, file: !407, line: 438, column: 22)
!2927 = distinct !DIAssignID()
!2928 = !DILocation(line: 444, column: 27, scope: !2926)
!2929 = !DILocation(line: 444, column: 21, scope: !2926, atomGroup: 38, atomRank: 2)
!2930 = !DILocation(line: 445, column: 9, scope: !2926)
!2931 = !DILocation(line: 446, column: 13, scope: !2932, atomGroup: 39, atomRank: 1)
!2932 = distinct !DILexicalBlock(scope: !2923, file: !407, line: 445, column: 16)
!2933 = !DILocation(line: 448, column: 25, scope: !2934)
!2934 = distinct !DILexicalBlock(scope: !2932, file: !407, line: 446, column: 28)
!2935 = !DILocation(line: 448, column: 45, scope: !2934, atomGroup: 40, atomRank: 2)
!2936 = !DILocation(line: 449, column: 17, scope: !2934, atomGroup: 41, atomRank: 1)
!2937 = !DILocation(line: 452, column: 17, scope: !2934, atomGroup: 43, atomRank: 1)
!2938 = !DILocation(line: 455, column: 17, scope: !2934, atomGroup: 45, atomRank: 1)
!2939 = !DILocation(line: 458, column: 17, scope: !2934, atomGroup: 47, atomRank: 1)
!2940 = !DILocation(line: 460, column: 25, scope: !2934)
!2941 = !DILocation(line: 460, column: 45, scope: !2934, atomGroup: 48, atomRank: 2)
!2942 = !DILocation(line: 461, column: 17, scope: !2934, atomGroup: 49, atomRank: 1)
!2943 = !DILocation(line: 464, column: 17, scope: !2934, atomGroup: 51, atomRank: 1)
!2944 = !DILocation(line: 467, column: 17, scope: !2934, atomGroup: 53, atomRank: 1)
!2945 = !DILocation(line: 470, column: 17, scope: !2934, atomGroup: 55, atomRank: 1)
!2946 = !DILocation(line: 473, column: 17, scope: !2934, atomGroup: 57, atomRank: 1)
!2947 = !DILocation(line: 476, column: 17, scope: !2934, atomGroup: 59, atomRank: 1)
!2948 = !DILocation(line: 479, column: 17, scope: !2934, atomGroup: 61, atomRank: 1)
!2949 = !DILocation(line: 482, column: 17, scope: !2934, atomGroup: 63, atomRank: 1)
!2950 = !DILocation(line: 485, column: 17, scope: !2934, atomGroup: 65, atomRank: 1)
!2951 = !DILocation(line: 488, column: 17, scope: !2934, atomGroup: 67, atomRank: 1)
!2952 = !DILocation(line: 0, scope: !2532, inlinedAt: !2953)
!2953 = distinct !DILocation(line: 492, column: 9, scope: !2954)
!2954 = distinct !DILexicalBlock(scope: !2809, file: !407, line: 492, column: 9)
!2955 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2953)
!2956 = !DILocation(line: 492, column: 9, scope: !2954, atomGroup: 68, atomRank: 2)
!2957 = !DILocation(line: 492, column: 9, scope: !2954, atomGroup: 68, atomRank: 1)
!2958 = !DILocation(line: 493, column: 18, scope: !2959, atomGroup: 69, atomRank: 1)
!2959 = distinct !DILexicalBlock(scope: !2954, file: !407, line: 492, column: 39)
!2960 = distinct !DIAssignID()
!2961 = !DILocation(line: 494, column: 13, scope: !2962)
!2962 = distinct !DILexicalBlock(scope: !2959, file: !407, line: 494, column: 13)
!2963 = !DILocation(line: 494, column: 42, scope: !2962, atomGroup: 70, atomRank: 2)
!2964 = !DILocation(line: 0, scope: !2962)
!2965 = !DILocation(line: 494, column: 42, scope: !2962, atomGroup: 70, atomRank: 1)
!2966 = !DILocation(line: 495, column: 41, scope: !2967, atomGroup: 71, atomRank: 2)
!2967 = distinct !DILexicalBlock(scope: !2962, file: !407, line: 494, column: 47)
!2968 = !DILocation(line: 496, column: 9, scope: !2967)
!2969 = !DILocation(line: 497, column: 41, scope: !2970, atomGroup: 72, atomRank: 2)
!2970 = distinct !DILexicalBlock(scope: !2962, file: !407, line: 496, column: 16)
!2971 = !DILocation(line: 0, scope: !2532, inlinedAt: !2972)
!2972 = distinct !DILocation(line: 500, column: 9, scope: !2973)
!2973 = distinct !DILexicalBlock(scope: !2809, file: !407, line: 500, column: 9)
!2974 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !2972)
!2975 = !DILocation(line: 500, column: 9, scope: !2973, atomGroup: 73, atomRank: 2)
!2976 = !DILocation(line: 500, column: 9, scope: !2973, atomGroup: 73, atomRank: 1)
!2977 = !DILocation(line: 0, scope: !2532, inlinedAt: !2978)
!2978 = distinct !DILocation(line: 504, column: 9, scope: !2979)
!2979 = distinct !DILexicalBlock(scope: !2809, file: !407, line: 504, column: 9)
!2980 = !DILocation(line: 504, column: 9, scope: !2979, atomGroup: 76, atomRank: 2)
!2981 = !DILocation(line: 504, column: 9, scope: !2979, atomGroup: 76, atomRank: 1)
!2982 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !2983, atomGroup: 3, atomRank: 2)
!2983 = distinct !DILocation(line: 508, column: 9, scope: !2984)
!2984 = distinct !DILexicalBlock(scope: !2809, file: !407, line: 508, column: 9)
!2985 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !2983)
!2986 = !DILocation(line: 0, scope: !2532, inlinedAt: !2983)
!2987 = !DILocation(line: 508, column: 9, scope: !2984, atomGroup: 79, atomRank: 2)
!2988 = !DILocation(line: 508, column: 9, scope: !2984, atomGroup: 79, atomRank: 1)
!2989 = !DILocation(line: 509, column: 13, scope: !2990)
!2990 = distinct !DILexicalBlock(scope: !2991, file: !407, line: 509, column: 13)
!2991 = distinct !DILexicalBlock(scope: !2984, file: !407, line: 508, column: 39)
!2992 = !DILocation(line: 509, column: 38, scope: !2990, atomGroup: 80, atomRank: 2)
!2993 = !DILocation(line: 509, column: 38, scope: !2990, atomGroup: 80, atomRank: 1)
!2994 = !DILocation(line: 510, column: 22, scope: !2995, atomGroup: 81, atomRank: 1)
!2995 = distinct !DILexicalBlock(scope: !2990, file: !407, line: 509, column: 43)
!2996 = distinct !DIAssignID()
!2997 = !DILocation(line: 511, column: 21, scope: !2995)
!2998 = !DILocation(line: 511, column: 41, scope: !2995, atomGroup: 82, atomRank: 2)
!2999 = !DILocation(line: 517, column: 18, scope: !2843, atomGroup: 933, atomRank: 1)
!3000 = !DILocation(line: 514, column: 22, scope: !3001, atomGroup: 84, atomRank: 1)
!3001 = distinct !DILexicalBlock(scope: !2990, file: !407, line: 512, column: 16)
!3002 = distinct !DIAssignID()
!3003 = !DILocation(line: 517, column: 18, scope: !2843, atomGroup: 796, atomRank: 1)
!3004 = !DILocation(line: 517, column: 18, scope: !2843, atomGroup: 85, atomRank: 2)
!3005 = !DILocation(line: 517, column: 18, scope: !2843, atomGroup: 85, atomRank: 1)
!3006 = !DILocation(line: 518, column: 43, scope: !2842)
!3007 = !DILocation(line: 518, column: 49, scope: !2842)
!3008 = !DILocation(line: 518, column: 47, scope: !2842)
!3009 = !DILocation(line: 518, column: 19, scope: !2842, atomGroup: 86, atomRank: 2)
!3010 = !DILocation(line: 0, scope: !2842)
!3011 = !DILocation(line: 519, column: 21, scope: !2842, atomGroup: 87, atomRank: 2)
!3012 = !DILocation(line: 520, column: 22, scope: !2842, atomGroup: 88, atomRank: 2)
!3013 = !DILocation(line: 521, column: 22, scope: !2842, atomGroup: 89, atomRank: 2)
!3014 = !DILocation(line: 522, column: 24, scope: !2842, atomGroup: 90, atomRank: 2)
!3015 = !DILocation(line: 523, column: 24, scope: !2842, atomGroup: 91, atomRank: 2)
!3016 = !DILocation(line: 525, column: 30, scope: !2842, atomGroup: 92, atomRank: 2)
!3017 = !DILocation(line: 525, column: 13, scope: !2842)
!3018 = !DILocation(line: 525, column: 19, scope: !2842, atomGroup: 92, atomRank: 1)
!3019 = distinct !DIAssignID()
!3020 = !DILocation(line: 526, column: 21, scope: !2842, atomGroup: 93, atomRank: 2)
!3021 = !DILocation(line: 526, column: 17, scope: !2842)
!3022 = !DILocation(line: 526, column: 19, scope: !2842, atomGroup: 93, atomRank: 1)
!3023 = distinct !DIAssignID()
!3024 = !DILocation(line: 527, column: 30, scope: !2842, atomGroup: 94, atomRank: 2)
!3025 = !DILocation(line: 527, column: 17, scope: !2842)
!3026 = !DILocation(line: 527, column: 19, scope: !2842, atomGroup: 94, atomRank: 1)
!3027 = distinct !DIAssignID()
!3028 = !DILocation(line: 528, column: 17, scope: !2842)
!3029 = !DILocation(line: 528, column: 19, scope: !2842, atomGroup: 95, atomRank: 1)
!3030 = distinct !DIAssignID()
!3031 = !DILocation(line: 0, scope: !2532, inlinedAt: !3032)
!3032 = distinct !DILocation(line: 529, column: 13, scope: !2851)
!3033 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3032)
!3034 = !DILocation(line: 529, column: 13, scope: !2851, atomGroup: 96, atomRank: 2)
!3035 = !DILocation(line: 529, column: 13, scope: !2851, atomGroup: 96, atomRank: 1)
!3036 = !DILocation(line: 530, column: 13, scope: !2850)
!3037 = !DILocation(line: 532, column: 13, scope: !2850)
!3038 = !DILocation(line: 533, column: 32, scope: !2850)
!3039 = !DILocation(line: 533, column: 52, scope: !2850)
!3040 = !DILocation(line: 533, column: 36, scope: !2850)
!3041 = !DILocation(line: 533, column: 59, scope: !2850)
!3042 = !DILocation(line: 533, column: 57, scope: !2850)
!3043 = !DILocation(line: 533, column: 34, scope: !2850, atomGroup: 97, atomRank: 2)
!3044 = !DILocation(line: 533, column: 23, scope: !2850, atomGroup: 97, atomRank: 1)
!3045 = distinct !DIAssignID()
!3046 = !DILocation(line: 534, column: 25, scope: !2850)
!3047 = !DILocation(line: 534, column: 50, scope: !2850)
!3048 = !DILocation(line: 534, column: 50, scope: !2850, atomGroup: 98, atomRank: 2)
!3049 = !DILocation(line: 534, column: 21, scope: !2850)
!3050 = !DILocation(line: 534, column: 23, scope: !2850, atomGroup: 98, atomRank: 1)
!3051 = distinct !DIAssignID()
!3052 = !DILocation(line: 535, column: 32, scope: !2850)
!3053 = !DILocation(line: 535, column: 52, scope: !2850)
!3054 = !DILocation(line: 535, column: 36, scope: !2850)
!3055 = !DILocation(line: 535, column: 59, scope: !2850)
!3056 = !DILocation(line: 535, column: 57, scope: !2850)
!3057 = !DILocation(line: 535, column: 34, scope: !2850, atomGroup: 99, atomRank: 2)
!3058 = !DILocation(line: 535, column: 21, scope: !2850)
!3059 = !DILocation(line: 535, column: 23, scope: !2850, atomGroup: 99, atomRank: 1)
!3060 = distinct !DIAssignID()
!3061 = !DILocation(line: 536, column: 21, scope: !2850)
!3062 = !DILocation(line: 536, column: 23, scope: !2850, atomGroup: 100, atomRank: 1)
!3063 = distinct !DIAssignID()
!3064 = !DILocation(line: 537, column: 13, scope: !2850)
!3065 = !DILocation(line: 538, column: 9, scope: !2851)
!3066 = !DILocation(line: 538, column: 9, scope: !2850)
!3067 = !DILocation(line: 0, scope: !2532, inlinedAt: !3068)
!3068 = distinct !DILocation(line: 538, column: 20, scope: !2854)
!3069 = !DILocation(line: 538, column: 20, scope: !2854, atomGroup: 101, atomRank: 2)
!3070 = !DILocation(line: 538, column: 20, scope: !2854, atomGroup: 101, atomRank: 1)
!3071 = !DILocation(line: 539, column: 13, scope: !2853)
!3072 = !DILocation(line: 541, column: 13, scope: !2853)
!3073 = !DILocation(line: 542, column: 32, scope: !2853)
!3074 = !DILocation(line: 542, column: 52, scope: !2853)
!3075 = !DILocation(line: 542, column: 36, scope: !2853)
!3076 = !DILocation(line: 542, column: 59, scope: !2853)
!3077 = !DILocation(line: 542, column: 57, scope: !2853)
!3078 = !DILocation(line: 542, column: 34, scope: !2853, atomGroup: 102, atomRank: 2)
!3079 = !DILocation(line: 542, column: 23, scope: !2853, atomGroup: 102, atomRank: 1)
!3080 = distinct !DIAssignID()
!3081 = !DILocation(line: 543, column: 25, scope: !2853)
!3082 = !DILocation(line: 543, column: 50, scope: !2853)
!3083 = !DILocation(line: 543, column: 50, scope: !2853, atomGroup: 103, atomRank: 2)
!3084 = !DILocation(line: 543, column: 21, scope: !2853)
!3085 = !DILocation(line: 543, column: 23, scope: !2853, atomGroup: 103, atomRank: 1)
!3086 = distinct !DIAssignID()
!3087 = !DILocation(line: 544, column: 32, scope: !2853)
!3088 = !DILocation(line: 544, column: 52, scope: !2853)
!3089 = !DILocation(line: 544, column: 36, scope: !2853)
!3090 = !DILocation(line: 544, column: 59, scope: !2853)
!3091 = !DILocation(line: 544, column: 57, scope: !2853)
!3092 = !DILocation(line: 544, column: 34, scope: !2853, atomGroup: 104, atomRank: 2)
!3093 = !DILocation(line: 544, column: 21, scope: !2853)
!3094 = !DILocation(line: 544, column: 23, scope: !2853, atomGroup: 104, atomRank: 1)
!3095 = distinct !DIAssignID()
!3096 = !DILocation(line: 545, column: 21, scope: !2853)
!3097 = !DILocation(line: 545, column: 23, scope: !2853, atomGroup: 105, atomRank: 1)
!3098 = distinct !DIAssignID()
!3099 = !DILocation(line: 546, column: 52, scope: !2853)
!3100 = !DILocation(line: 546, column: 26, scope: !2853)
!3101 = !DILocation(line: 546, column: 59, scope: !2853)
!3102 = !DILocation(line: 546, column: 23, scope: !2853)
!3103 = !DILocation(line: 546, column: 23, scope: !2853, atomGroup: 106, atomRank: 2)
!3104 = !DILocation(line: 546, column: 23, scope: !2853, atomGroup: 106, atomRank: 1)
!3105 = distinct !DIAssignID()
!3106 = !DILocation(line: 547, column: 13, scope: !2853)
!3107 = !DILocation(line: 548, column: 9, scope: !2854)
!3108 = !DILocation(line: 548, column: 9, scope: !2853)
!3109 = !DILocation(line: 0, scope: !2532, inlinedAt: !3110)
!3110 = distinct !DILocation(line: 548, column: 20, scope: !2857)
!3111 = !DILocation(line: 548, column: 20, scope: !2857, atomGroup: 107, atomRank: 2)
!3112 = !DILocation(line: 548, column: 20, scope: !2857, atomGroup: 107, atomRank: 1)
!3113 = !DILocation(line: 549, column: 13, scope: !2856)
!3114 = !DILocation(line: 551, column: 13, scope: !2856)
!3115 = !DILocation(line: 552, column: 32, scope: !2856)
!3116 = !DILocation(line: 552, column: 52, scope: !2856)
!3117 = !DILocation(line: 552, column: 36, scope: !2856)
!3118 = !DILocation(line: 552, column: 59, scope: !2856)
!3119 = !DILocation(line: 552, column: 57, scope: !2856)
!3120 = !DILocation(line: 552, column: 34, scope: !2856, atomGroup: 108, atomRank: 2)
!3121 = !DILocation(line: 552, column: 23, scope: !2856, atomGroup: 108, atomRank: 1)
!3122 = distinct !DIAssignID()
!3123 = !DILocation(line: 553, column: 25, scope: !2856)
!3124 = !DILocation(line: 553, column: 50, scope: !2856)
!3125 = !DILocation(line: 553, column: 50, scope: !2856, atomGroup: 109, atomRank: 2)
!3126 = !DILocation(line: 553, column: 21, scope: !2856)
!3127 = !DILocation(line: 553, column: 23, scope: !2856, atomGroup: 109, atomRank: 1)
!3128 = distinct !DIAssignID()
!3129 = !DILocation(line: 554, column: 32, scope: !2856)
!3130 = !DILocation(line: 554, column: 52, scope: !2856)
!3131 = !DILocation(line: 554, column: 36, scope: !2856)
!3132 = !DILocation(line: 554, column: 59, scope: !2856)
!3133 = !DILocation(line: 554, column: 57, scope: !2856)
!3134 = !DILocation(line: 554, column: 34, scope: !2856, atomGroup: 110, atomRank: 2)
!3135 = !DILocation(line: 554, column: 21, scope: !2856)
!3136 = !DILocation(line: 554, column: 23, scope: !2856, atomGroup: 110, atomRank: 1)
!3137 = distinct !DIAssignID()
!3138 = !DILocation(line: 555, column: 21, scope: !2856)
!3139 = !DILocation(line: 555, column: 23, scope: !2856, atomGroup: 111, atomRank: 1)
!3140 = distinct !DIAssignID()
!3141 = !DILocation(line: 556, column: 52, scope: !2856)
!3142 = !DILocation(line: 556, column: 26, scope: !2856)
!3143 = !DILocation(line: 556, column: 23, scope: !2856)
!3144 = !DILocation(line: 556, column: 23, scope: !2856, atomGroup: 112, atomRank: 2)
!3145 = !DILocation(line: 556, column: 23, scope: !2856, atomGroup: 112, atomRank: 1)
!3146 = distinct !DIAssignID()
!3147 = !DILocation(line: 557, column: 13, scope: !2856)
!3148 = !DILocation(line: 558, column: 9, scope: !2857)
!3149 = !DILocation(line: 558, column: 9, scope: !2856)
!3150 = distinct !DIAssignID()
!3151 = !DILocation(line: 560, column: 29, scope: !2859)
!3152 = !DILocation(line: 560, column: 29, scope: !2859, atomGroup: 114, atomRank: 2)
!3153 = !DILocation(line: 563, column: 13, scope: !2859)
!3154 = !DILocation(line: 564, column: 13, scope: !2859)
!3155 = !DILocation(line: 565, column: 13, scope: !2859)
!3156 = !DILocation(line: 567, column: 22, scope: !3157, atomGroup: 115, atomRank: 2)
!3157 = distinct !DILexicalBlock(scope: !2859, file: !407, line: 567, column: 17)
!3158 = !DILocation(line: 567, column: 22, scope: !3157, atomGroup: 115, atomRank: 1)
!3159 = !DILocation(line: 568, column: 24, scope: !3160, atomGroup: 116, atomRank: 2)
!3160 = distinct !DILexicalBlock(scope: !3157, file: !407, line: 567, column: 28)
!3161 = !DILocation(line: 569, column: 13, scope: !3160)
!3162 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 120, atomRank: 2)
!3163 = distinct !DILexicalBlock(scope: !3164, file: !407, line: 570, column: 37)
!3164 = distinct !DILexicalBlock(scope: !2859, file: !407, line: 570, column: 13)
!3165 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 121, atomRank: 2)
!3166 = distinct !DILexicalBlock(scope: !3163, file: !407, line: 572, column: 21)
!3167 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 121, atomRank: 1)
!3168 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 803, atomRank: 2)
!3169 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 804, atomRank: 2)
!3170 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 804, atomRank: 1)
!3171 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 808, atomRank: 2)
!3172 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 809, atomRank: 2)
!3173 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 809, atomRank: 1)
!3174 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 813, atomRank: 2)
!3175 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 814, atomRank: 2)
!3176 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 814, atomRank: 1)
!3177 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 818, atomRank: 2)
!3178 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 819, atomRank: 2)
!3179 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 819, atomRank: 1)
!3180 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 823, atomRank: 2)
!3181 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 824, atomRank: 2)
!3182 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 824, atomRank: 1)
!3183 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 828, atomRank: 2)
!3184 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 829, atomRank: 2)
!3185 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 829, atomRank: 1)
!3186 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 833, atomRank: 2)
!3187 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 834, atomRank: 2)
!3188 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 834, atomRank: 1)
!3189 = !DILocation(line: 571, column: 28, scope: !3163, atomGroup: 838, atomRank: 2)
!3190 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 839, atomRank: 2)
!3191 = !DILocation(line: 572, column: 25, scope: !3166, atomGroup: 839, atomRank: 1)
!3192 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 129, atomRank: 2)
!3193 = distinct !DILexicalBlock(scope: !3194, file: !407, line: 577, column: 44)
!3194 = distinct !DILexicalBlock(scope: !3195, file: !407, line: 577, column: 17)
!3195 = distinct !DILexicalBlock(scope: !3196, file: !407, line: 576, column: 27)
!3196 = distinct !DILexicalBlock(scope: !2859, file: !407, line: 576, column: 17)
!3197 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 130, atomRank: 2)
!3198 = distinct !DILexicalBlock(scope: !3193, file: !407, line: 579, column: 25)
!3199 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 130, atomRank: 1)
!3200 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 843, atomRank: 2)
!3201 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 844, atomRank: 2)
!3202 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 844, atomRank: 1)
!3203 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 868, atomRank: 2)
!3204 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 869, atomRank: 2)
!3205 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 869, atomRank: 1)
!3206 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 883, atomRank: 2)
!3207 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 884, atomRank: 2)
!3208 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 884, atomRank: 1)
!3209 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 898, atomRank: 2)
!3210 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 899, atomRank: 2)
!3211 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 899, atomRank: 1)
!3212 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 903, atomRank: 2)
!3213 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 904, atomRank: 2)
!3214 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 904, atomRank: 1)
!3215 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 908, atomRank: 2)
!3216 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 909, atomRank: 2)
!3217 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 909, atomRank: 1)
!3218 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 913, atomRank: 2)
!3219 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 914, atomRank: 2)
!3220 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 914, atomRank: 1)
!3221 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 918, atomRank: 2)
!3222 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 919, atomRank: 2)
!3223 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 919, atomRank: 1)
!3224 = !DILocation(line: 578, column: 32, scope: !3193, atomGroup: 923, atomRank: 2)
!3225 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 924, atomRank: 2)
!3226 = !DILocation(line: 579, column: 29, scope: !3198, atomGroup: 924, atomRank: 1)
!3227 = !DILocation(line: 0, scope: !2871)
!3228 = !DILocation(line: 587, column: 76, scope: !2871, atomGroup: 136, atomRank: 2)
!3229 = !DILocation(line: 587, column: 133, scope: !2871, atomGroup: 137, atomRank: 2)
!3230 = !DILocation(line: 587, column: 141, scope: !2871)
!3231 = !DILocation(line: 588, column: 41, scope: !2868)
!3232 = !DILocation(line: 588, column: 25, scope: !2868, atomGroup: 138, atomRank: 2)
!3233 = !DILocation(line: 588, column: 23, scope: !2868, atomGroup: 138, atomRank: 1)
!3234 = distinct !DIAssignID()
!3235 = !DILocation(line: 589, column: 21, scope: !2868)
!3236 = !DILocation(line: 589, column: 23, scope: !2868, atomGroup: 139, atomRank: 1)
!3237 = distinct !DIAssignID()
!3238 = !DILocation(line: 590, column: 41, scope: !2868)
!3239 = !DILocation(line: 590, column: 25, scope: !2868, atomGroup: 140, atomRank: 2)
!3240 = !DILocation(line: 590, column: 21, scope: !2868)
!3241 = !DILocation(line: 590, column: 23, scope: !2868, atomGroup: 140, atomRank: 1)
!3242 = distinct !DIAssignID()
!3243 = !DILocation(line: 591, column: 17, scope: !2868)
!3244 = !DILocation(line: 592, column: 17, scope: !2868)
!3245 = !DILocation(line: 593, column: 26, scope: !2868)
!3246 = !DILocation(line: 593, column: 25, scope: !2868, atomGroup: 141, atomRank: 2)
!3247 = !DILocation(line: 593, column: 21, scope: !2868)
!3248 = !DILocation(line: 593, column: 23, scope: !2868, atomGroup: 141, atomRank: 1)
!3249 = distinct !DIAssignID()
!3250 = !DILocation(line: 594, column: 21, scope: !2868)
!3251 = !DILocation(line: 594, column: 52, scope: !2868)
!3252 = !DILocation(line: 594, column: 46, scope: !2868, atomGroup: 142, atomRank: 2)
!3253 = !DILocation(line: 0, scope: !2868)
!3254 = !DILocation(line: 595, column: 23, scope: !3255, atomGroup: 143, atomRank: 2)
!3255 = distinct !DILexicalBlock(scope: !2868, file: !407, line: 595, column: 21)
!3256 = !DILocation(line: 595, column: 23, scope: !3255, atomGroup: 143, atomRank: 1)
!3257 = !DILocation(line: 596, column: 44, scope: !3258)
!3258 = distinct !DILexicalBlock(scope: !3255, file: !407, line: 595, column: 33)
!3259 = !DILocation(line: 596, column: 21, scope: !3258)
!3260 = !DILocation(line: 597, column: 21, scope: !3258)
!3261 = !DILocation(line: 598, column: 17, scope: !3258)
!3262 = !DILocation(line: 599, column: 25, scope: !2868)
!3263 = !DILocation(line: 599, column: 27, scope: !2868, atomGroup: 144, atomRank: 1)
!3264 = distinct !DIAssignID()
!3265 = !DILocation(line: 600, column: 17, scope: !2868)
!3266 = !DILocation(line: 601, column: 13, scope: !2868)
!3267 = !DILocation(line: 602, column: 9, scope: !2857)
!3268 = !DILocation(line: 604, column: 15, scope: !3269, atomGroup: 145, atomRank: 2)
!3269 = distinct !DILexicalBlock(scope: !2809, file: !407, line: 604, column: 9)
!3270 = !DILocation(line: 604, column: 15, scope: !3269, atomGroup: 145, atomRank: 1)
!3271 = !DILocation(line: 605, column: 9, scope: !3272)
!3272 = distinct !DILexicalBlock(scope: !3269, file: !407, line: 604, column: 21)
!3273 = !DILocation(line: 606, column: 5, scope: !3272)
!3274 = !DILocation(line: 608, column: 12, scope: !3275)
!3275 = distinct !DILexicalBlock(scope: !2809, file: !407, line: 608, column: 8)
!3276 = !DILocation(line: 608, column: 16, scope: !3275, atomGroup: 146, atomRank: 2)
!3277 = !DILocation(line: 608, column: 16, scope: !3275, atomGroup: 146, atomRank: 1)
!3278 = !DILocation(line: 608, column: 20, scope: !3275)
!3279 = !DILocation(line: 611, column: 1, scope: !2809)
!3280 = !DILocation(line: 611, column: 1, scope: !2809, atomGroup: 147, atomRank: 1)
!3281 = !DISubprogram(name: "BtlChar_GetPos", scope: !407, file: !407, line: 128, type: !3282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3282 = !DISubroutineType(types: !3283)
!3283 = !{!3284, !531}
!3284 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2824, size: 64)
!3285 = !DISubprogram(name: "BtlAtk_GetHitFxKind", scope: !407, file: !407, line: 162, type: !3286, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3286 = !DISubroutineType(types: !3287)
!3287 = !{!31, !531}
!3288 = !DISubprogram(name: "BtlAtk_GetHitSoundLevel", scope: !407, file: !407, line: 163, type: !3286, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3289 = !DISubprogram(name: "BtlCharApi_HasWeaponOut", scope: !407, file: !407, line: 164, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3290 = !DISubprogram(name: "BtlAtk_GetFlags", scope: !407, file: !407, line: 165, type: !3286, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3291 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !407, file: !407, line: 124, type: !3292, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3292 = !DISubroutineType(types: !3293)
!3293 = !{!53, !53}
!3294 = !DISubprogram(name: "BtlAtk_GetLaunchAngleA", scope: !407, file: !407, line: 166, type: !3295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3295 = !DISubroutineType(types: !3296)
!3296 = !{!53, !531}
!3297 = !DISubprogram(name: "BtlAtk_GetLaunchAngleB", scope: !407, file: !407, line: 167, type: !3295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3298 = !DISubprogram(name: "Mathf_Sin", scope: !407, file: !407, line: 137, type: !3292, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3299 = !DISubprogram(name: "Mathf_Cos", scope: !407, file: !407, line: 138, type: !3292, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3300 = !DISubprogram(name: "BtlOpp_GetTargetPos", scope: !407, file: !407, line: 168, type: !3301, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3301 = !DISubroutineType(types: !3302)
!3302 = !{null, !531, !2389}
!3303 = !DISubprogram(name: "BtlOpp_GetRadius", scope: !407, file: !407, line: 169, type: !3295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3304 = !DISubprogram(name: "EftImpact_SpawnHit", scope: !407, file: !407, line: 170, type: !3305, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3305 = !DISubroutineType(types: !3306)
!3306 = !{null, !3307}
!3307 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2813, size: 64)
!3308 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !407, file: !407, line: 172, type: !3309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3309 = !DISubroutineType(types: !3310)
!3310 = !{!14, !2711, !361, !31, !31}
!3311 = !DISubprogram(name: "BtlObjAnim_MaskToNode", scope: !407, file: !407, line: 173, type: !3312, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3312 = !DISubroutineType(types: !3313)
!3313 = !{!31, !14}
!3314 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !407, file: !407, line: 174, type: !3315, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3315 = !DISubroutineType(types: !3316)
!3316 = !{null, !31, !31, !2389}
!3317 = !DISubprogram(name: "Vec4_Scale", scope: !407, file: !407, line: 177, type: !3318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3318 = !DISubroutineType(types: !3319)
!3319 = !{null, !2389, !2389, !53}
!3320 = !DISubprogram(name: "Vec4_Add", scope: !407, file: !407, line: 176, type: !3321, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3321 = !DISubroutineType(types: !3322)
!3322 = !{null, !2389, !2389, !2389}
!3323 = !DISubprogram(name: "Vec3_Dot", scope: !407, file: !407, line: 178, type: !3324, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3324 = !DISubroutineType(types: !3325)
!3325 = !{!53, !2389, !2389}
!3326 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !407, file: !407, line: 175, type: !2069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3327 = distinct !DISubprogram(name: "port_blood_at_hit", scope: !407, file: !407, line: 368, type: !3301, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3328, keyInstructions: true)
!3328 = !{!3329, !3330, !3331, !3332, !3333, !3334, !3335, !3336, !3338, !3339, !3341, !3342}
!3329 = !DILocalVariable(name: "chr", arg: 1, scope: !3327, file: !407, line: 368, type: !531)
!3330 = !DILocalVariable(name: "pos", arg: 2, scope: !3327, file: !407, line: 368, type: !2389)
!3331 = !DILocalVariable(name: "x", scope: !3327, file: !407, line: 369, type: !31)
!3332 = !DILocalVariable(name: "y", scope: !3327, file: !407, line: 369, type: !31)
!3333 = !DILocalVariable(name: "kind", scope: !3327, file: !407, line: 370, type: !12)
!3334 = !DILocalVariable(name: "spit", scope: !3327, file: !407, line: 370, type: !12)
!3335 = !DILocalVariable(name: "scale", scope: !3327, file: !407, line: 371, type: !24)
!3336 = !DILocalVariable(name: "rot", scope: !3337, file: !407, line: 381, type: !19)
!3337 = distinct !DILexicalBlock(scope: !3327, file: !407, line: 381, column: 5)
!3338 = !DILocalVariable(name: "dir", scope: !3337, file: !407, line: 381, type: !19)
!3339 = !DILocalVariable(name: "__r2l6", scope: !3340, file: !407, line: 384, type: !12)
!3340 = distinct !DILexicalBlock(scope: !3337, file: !407, line: 384, column: 7)
!3341 = !DILocalVariable(name: "__r2l7", scope: !3340, file: !407, line: 384, type: !2389)
!3342 = !DILocalVariable(name: "__r2l8", scope: !3340, file: !407, line: 384, type: !2389)
!3343 = distinct !DIAssignID()
!3344 = !DILocation(line: 0, scope: !3327)
!3345 = distinct !DIAssignID()
!3346 = distinct !DIAssignID()
!3347 = distinct !DIAssignID()
!3348 = distinct !DIAssignID()
!3349 = distinct !DIAssignID()
!3350 = !DILocation(line: 0, scope: !3337)
!3351 = distinct !DIAssignID()
!3352 = !DILocation(line: 369, column: 5, scope: !3327)
!3353 = !DILocation(line: 370, column: 5, scope: !3327)
!3354 = !DILocation(line: 371, column: 5, scope: !3327)
!3355 = !DILocation(line: 373, column: 13, scope: !3356, atomGroup: 1, atomRank: 2)
!3356 = distinct !DILexicalBlock(scope: !3327, file: !407, line: 373, column: 9)
!3357 = !DILocation(line: 373, column: 43, scope: !3356, atomGroup: 1, atomRank: 1)
!3358 = !DILocation(line: 373, column: 65, scope: !3356)
!3359 = !DILocation(line: 373, column: 47, scope: !3356)
!3360 = !DILocation(line: 373, column: 47, scope: !3356, atomGroup: 2, atomRank: 2)
!3361 = !DILocation(line: 373, column: 43, scope: !3356, atomGroup: 2, atomRank: 1)
!3362 = !DILocation(line: 376, column: 10, scope: !3363)
!3363 = distinct !DILexicalBlock(scope: !3327, file: !407, line: 376, column: 9)
!3364 = !DILocation(line: 376, column: 10, scope: !3363, atomGroup: 4, atomRank: 2)
!3365 = !DILocation(line: 376, column: 9, scope: !3363, atomGroup: 4, atomRank: 1)
!3366 = !DILocation(line: 381, column: 6, scope: !3337)
!3367 = !DILocation(line: 383, column: 29, scope: !3337)
!3368 = !DILocation(line: 383, column: 6, scope: !3337)
!3369 = !DILocation(line: 383, column: 61, scope: !3337)
!3370 = !DILocation(line: 383, column: 47, scope: !3337, atomGroup: 6, atomRank: 2)
!3371 = !DILocation(line: 383, column: 46, scope: !3337, atomGroup: 6, atomRank: 1)
!3372 = distinct !DIAssignID()
!3373 = !DILocation(line: 383, column: 68, scope: !3337)
!3374 = !DILocation(line: 383, column: 69, scope: !3337, atomGroup: 7, atomRank: 1)
!3375 = distinct !DIAssignID()
!3376 = !DILocation(line: 383, column: 92, scope: !3337)
!3377 = !DILocation(line: 383, column: 78, scope: !3337, atomGroup: 8, atomRank: 2)
!3378 = !DILocation(line: 383, column: 76, scope: !3337)
!3379 = !DILocation(line: 383, column: 77, scope: !3337, atomGroup: 8, atomRank: 1)
!3380 = distinct !DIAssignID()
!3381 = !DILocation(line: 383, column: 128, scope: !3337)
!3382 = !DILocation(line: 383, column: 101, scope: !3337, atomGroup: 9, atomRank: 2)
!3383 = !DILocation(line: 383, column: 99, scope: !3337)
!3384 = !DILocation(line: 383, column: 100, scope: !3337, atomGroup: 9, atomRank: 1)
!3385 = distinct !DIAssignID()
!3386 = !DILocation(line: 384, column: 63, scope: !3340)
!3387 = !DILocation(line: 384, column: 37, scope: !3340)
!3388 = !DILocation(line: 384, column: 70, scope: !3340)
!3389 = !DILocation(line: 384, column: 69, scope: !3340)
!3390 = !DILocation(line: 384, column: 77, scope: !3340)
!3391 = !DILocation(line: 384, column: 75, scope: !3340)
!3392 = !DILocation(line: 384, column: 110, scope: !3340, atomGroup: 10, atomRank: 3)
!3393 = !DILocation(line: 384, column: 31, scope: !3340, atomGroup: 10, atomRank: 2)
!3394 = !DILocation(line: 0, scope: !3340)
!3395 = !DILocation(line: 384, column: 185, scope: !3340)
!3396 = !DILocation(line: 385, column: 5, scope: !3327)
!3397 = !DILocation(line: 386, column: 1, scope: !3327)
!3398 = !DILocation(line: 386, column: 1, scope: !3327, atomGroup: 13, atomRank: 1)
!3399 = distinct !DISubprogram(name: "Port_StoryBloodImpact", scope: !407, file: !407, line: 616, type: !3400, scopeLine: 616, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3402, keyInstructions: true)
!3400 = !DISubroutineType(types: !3401)
!3401 = !{null, !31, !24}
!3402 = !{!3403, !3404}
!3403 = !DILocalVariable(name: "actor", arg: 1, scope: !3399, file: !407, line: 616, type: !31)
!3404 = !DILocalVariable(name: "scale", arg: 2, scope: !3399, file: !407, line: 616, type: !24)
!3405 = !DILocation(line: 0, scope: !3399)
!3406 = !DILocation(line: 618, column: 40, scope: !3399)
!3407 = !DILocation(line: 618, column: 29, scope: !3399)
!3408 = !DILocation(line: 618, column: 2, scope: !3399)
!3409 = !DILocation(line: 619, column: 1, scope: !3399, atomGroup: 1, atomRank: 1)
!3410 = distinct !DISubprogram(name: "Port_StoryMouthBlood", scope: !407, file: !407, line: 649, type: !3411, scopeLine: 649, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3413, keyInstructions: true)
!3411 = !DISubroutineType(types: !3412)
!3412 = !{null, !12, !12}
!3413 = !{!3414, !3415, !3416, !3417, !3418, !3420, !3421}
!3414 = !DILocalVariable(name: "actor", arg: 1, scope: !3410, file: !407, line: 649, type: !12)
!3415 = !DILocalVariable(name: "scaleQ8", arg: 2, scope: !3410, file: !407, line: 649, type: !12)
!3416 = !DILocalVariable(name: "p", scope: !3410, file: !407, line: 650, type: !19)
!3417 = !DILocalVariable(name: "d", scope: !3410, file: !407, line: 650, type: !19)
!3418 = !DILocalVariable(name: "__r2l12", scope: !3419, file: !407, line: 654, type: !12)
!3419 = distinct !DILexicalBlock(scope: !3410, file: !407, line: 654, column: 3)
!3420 = !DILocalVariable(name: "__r2l13", scope: !3419, file: !407, line: 654, type: !2389)
!3421 = !DILocalVariable(name: "__r2l14", scope: !3419, file: !407, line: 654, type: !2389)
!3422 = distinct !DIAssignID()
!3423 = !DILocation(line: 0, scope: !3410)
!3424 = distinct !DIAssignID()
!3425 = !DILocation(line: 650, column: 2, scope: !3410)
!3426 = !DILocation(line: 652, column: 6, scope: !3427)
!3427 = distinct !DILexicalBlock(scope: !3410, file: !407, line: 652, column: 5)
!3428 = !DILocation(line: 652, column: 6, scope: !3427, atomGroup: 1, atomRank: 2)
!3429 = !DILocation(line: 652, column: 23, scope: !3427, atomGroup: 1, atomRank: 1)
!3430 = !DILocation(line: 652, column: 26, scope: !3427)
!3431 = !DILocation(line: 652, column: 26, scope: !3427, atomGroup: 2, atomRank: 2)
!3432 = !DILocation(line: 652, column: 23, scope: !3427, atomGroup: 2, atomRank: 1)
!3433 = !DILocation(line: 653, column: 44, scope: !3434)
!3434 = distinct !DILexicalBlock(scope: !3410, file: !407, line: 653, column: 2)
!3435 = !DILocation(line: 654, column: 55, scope: !3419)
!3436 = !DILocation(line: 654, column: 75, scope: !3419)
!3437 = !DILocation(line: 654, column: 34, scope: !3419)
!3438 = !DILocation(line: 654, column: 82, scope: !3419)
!3439 = !DILocation(line: 654, column: 81, scope: !3419, atomGroup: 4, atomRank: 3)
!3440 = !DILocation(line: 654, column: 28, scope: !3419, atomGroup: 4, atomRank: 2)
!3441 = !DILocation(line: 0, scope: !3419)
!3442 = !DILocation(line: 654, column: 149, scope: !3419)
!3443 = !DILocation(line: 655, column: 1, scope: !3410)
!3444 = !DILocation(line: 655, column: 1, scope: !3410, atomGroup: 7, atomRank: 1)
!3445 = distinct !DISubprogram(name: "Port_StoryBodyImpact", scope: !407, file: !407, line: 624, type: !3446, scopeLine: 624, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3448, keyInstructions: true)
!3446 = !DISubroutineType(types: !3447)
!3447 = !{null, !12}
!3448 = !{!3449, !3450, !3451}
!3449 = !DILocalVariable(name: "actor", arg: 1, scope: !3445, file: !407, line: 624, type: !12)
!3450 = !DILocalVariable(name: "c", scope: !3445, file: !407, line: 625, type: !234)
!3451 = !DILocalVariable(name: "req", scope: !3445, file: !407, line: 625, type: !2813)
!3452 = distinct !DIAssignID()
!3453 = !DILocation(line: 0, scope: !3445)
!3454 = !DILocation(line: 625, column: 70, scope: !3445)
!3455 = !DILocation(line: 626, column: 12, scope: !3456, atomGroup: 1, atomRank: 1)
!3456 = distinct !DILexicalBlock(scope: !3445, file: !407, line: 626, column: 5)
!3457 = !DILocation(line: 626, column: 28, scope: !3456, atomGroup: 3, atomRank: 3)
!3458 = !DILocation(line: 626, column: 28, scope: !3456, atomGroup: 3, atomRank: 2)
!3459 = !DILocation(line: 626, column: 47, scope: !3456, atomGroup: 4, atomRank: 2)
!3460 = !DILocation(line: 626, column: 23, scope: !3456, atomGroup: 4, atomRank: 1)
!3461 = !DILocation(line: 626, column: 83, scope: !3445)
!3462 = !DILocation(line: 626, column: 123, scope: !3445)
!3463 = !DILocation(line: 626, column: 123, scope: !3445, atomGroup: 6, atomRank: 2)
!3464 = !DILocation(line: 626, column: 114, scope: !3445)
!3465 = !DILocation(line: 626, column: 119, scope: !3445, atomGroup: 6, atomRank: 1)
!3466 = distinct !DIAssignID()
!3467 = !DILocation(line: 626, column: 133, scope: !3445)
!3468 = !DILocation(line: 626, column: 137, scope: !3445, atomGroup: 7, atomRank: 1)
!3469 = distinct !DIAssignID()
!3470 = !DILocation(line: 627, column: 2, scope: !3445)
!3471 = !DILocation(line: 627, column: 56, scope: !3445)
!3472 = !DILocation(line: 627, column: 57, scope: !3445, atomGroup: 8, atomRank: 1)
!3473 = distinct !DIAssignID()
!3474 = !DILocation(line: 627, column: 72, scope: !3445)
!3475 = !DILocation(line: 628, column: 1, scope: !3445)
!3476 = !DILocation(line: 628, column: 1, scope: !3445, atomGroup: 9, atomRank: 1)
!3477 = !DISubprogram(name: "memset", scope: !407, file: !407, line: 120, type: !3478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3478 = !DISubroutineType(types: !3479)
!3479 = !{!403, !403, !31, !14}
!3480 = !DISubprogram(name: "BtlCharApi_GetNodeMtx", scope: !407, file: !407, line: 631, type: !3481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3481 = !DISubroutineType(types: !3482)
!3482 = !{null, !31, !31, !3483}
!3483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2398, size: 64)
!3484 = !DISubprogram(name: "Port_sqrtf", scope: !3485, file: !3485, line: 11, type: !3486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3485 = !DIFile(filename: "port/include/port_libm.h", directory: "/src")
!3486 = !DISubroutineType(types: !3487)
!3487 = !{!24, !24}
!3488 = !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !407, file: !407, line: 632, type: !2494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3489 = !DISubprogram(name: "Port_StoryFaceFrame", scope: !407, file: !407, line: 653, type: !3411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3490 = distinct !DISubprogram(name: "Port_StoryHitFx", scope: !407, file: !407, line: 657, type: !3491, scopeLine: 657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3493, keyInstructions: true)
!3491 = !DISubroutineType(types: !3492)
!3492 = !{null, !31}
!3493 = !{!3494, !3495, !3496}
!3494 = !DILocalVariable(name: "actor", arg: 1, scope: !3490, file: !407, line: 657, type: !31)
!3495 = !DILocalVariable(name: "c", scope: !3490, file: !407, line: 659, type: !234)
!3496 = !DILocalVariable(name: "req", scope: !3490, file: !407, line: 659, type: !2813)
!3497 = distinct !DIAssignID()
!3498 = !DILocation(line: 0, scope: !3490)
!3499 = !DILocation(line: 659, column: 33, scope: !3490, atomGroup: 1, atomRank: 3)
!3500 = !DILocation(line: 659, column: 33, scope: !3490, atomGroup: 1, atomRank: 2)
!3501 = !DILocation(line: 659, column: 52, scope: !3490)
!3502 = !DILocation(line: 660, column: 6, scope: !3503, atomGroup: 2, atomRank: 2)
!3503 = distinct !DILexicalBlock(scope: !3490, file: !407, line: 660, column: 5)
!3504 = !DILocation(line: 660, column: 5, scope: !3503, atomGroup: 2, atomRank: 1)
!3505 = !DILocation(line: 660, column: 15, scope: !3490)
!3506 = !DILocation(line: 660, column: 55, scope: !3490)
!3507 = !DILocation(line: 660, column: 55, scope: !3490, atomGroup: 4, atomRank: 2)
!3508 = !DILocation(line: 660, column: 46, scope: !3490)
!3509 = !DILocation(line: 660, column: 51, scope: !3490, atomGroup: 4, atomRank: 1)
!3510 = distinct !DIAssignID()
!3511 = !DILocation(line: 660, column: 65, scope: !3490)
!3512 = !DILocation(line: 660, column: 69, scope: !3490, atomGroup: 5, atomRank: 1)
!3513 = distinct !DIAssignID()
!3514 = !DILocation(line: 661, column: 2, scope: !3490)
!3515 = !DILocation(line: 661, column: 53, scope: !3490)
!3516 = !DILocation(line: 661, column: 54, scope: !3490, atomGroup: 6, atomRank: 1)
!3517 = distinct !DIAssignID()
!3518 = !DILocation(line: 662, column: 2, scope: !3490)
!3519 = !DILocation(line: 663, column: 1, scope: !3490)
!3520 = !DILocation(line: 663, column: 1, scope: !3490, atomGroup: 7, atomRank: 1)
!3521 = distinct !DISubprogram(name: "BtlFx_SpawnFlashReq20", scope: !407, file: !407, line: 735, type: !436, scopeLine: 735, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3522, keyInstructions: true)
!3522 = !{!3523, !3524, !3525, !3529}
!3523 = !DILocalVariable(name: "chr", arg: 1, scope: !3521, file: !407, line: 735, type: !32)
!3524 = !DILocalVariable(name: "arg", scope: !3521, file: !407, line: 736, type: !117)
!3525 = !DILocalVariable(name: "__r2l15", scope: !3526, file: !407, line: 743, type: !18)
!3526 = distinct !DILexicalBlock(scope: !3527, file: !407, line: 743, column: 10)
!3527 = distinct !DILexicalBlock(scope: !3528, file: !407, line: 738, column: 175)
!3528 = distinct !DILexicalBlock(scope: !3521, file: !407, line: 738, column: 9)
!3529 = !DILocalVariable(name: "__r2l16", scope: !3526, file: !407, line: 743, type: !2389)
!3530 = distinct !DIAssignID()
!3531 = !DILocation(line: 0, scope: !3521)
!3532 = !DILocation(line: 736, column: 5, scope: !3521)
!3533 = !DILocation(line: 0, scope: !2532, inlinedAt: !3534)
!3534 = distinct !DILocation(line: 738, column: 9, scope: !3528)
!3535 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3534)
!3536 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !3534, atomGroup: 3, atomRank: 2)
!3537 = !DILocation(line: 738, column: 9, scope: !3528, atomGroup: 1, atomRank: 2)
!3538 = !DILocation(line: 738, column: 9, scope: !3528, atomGroup: 1, atomRank: 1)
!3539 = !DILocation(line: 739, column: 13, scope: !3527)
!3540 = !DILocation(line: 739, column: 18, scope: !3527, atomGroup: 2, atomRank: 1)
!3541 = distinct !DIAssignID()
!3542 = !DILocation(line: 740, column: 26, scope: !3527)
!3543 = !DILocation(line: 740, column: 26, scope: !3527, atomGroup: 3, atomRank: 2)
!3544 = !DILocation(line: 740, column: 13, scope: !3527)
!3545 = !DILocation(line: 740, column: 19, scope: !3527, atomGroup: 3, atomRank: 1)
!3546 = distinct !DIAssignID()
!3547 = !DILocation(line: 741, column: 13, scope: !3527)
!3548 = !DILocation(line: 741, column: 19, scope: !3527, atomGroup: 4, atomRank: 1)
!3549 = distinct !DIAssignID()
!3550 = !DILocation(line: 742, column: 9, scope: !3527)
!3551 = !DILocation(line: 743, column: 36, scope: !3526)
!3552 = !DILocation(line: 743, column: 212, scope: !3526, atomGroup: 5, atomRank: 2)
!3553 = !DILocation(line: 0, scope: !3526)
!3554 = !DILocation(line: 743, column: 248, scope: !3526, atomGroup: 6, atomRank: 2)
!3555 = !DILocation(line: 743, column: 274, scope: !3526)
!3556 = !DILocation(line: 743, column: 255, scope: !3526)
!3557 = !DILocation(line: 744, column: 9, scope: !3527)
!3558 = !DILocation(line: 745, column: 9, scope: !3527)
!3559 = !DILocation(line: 746, column: 5, scope: !3527)
!3560 = !DILocation(line: 747, column: 1, scope: !3521)
!3561 = !DILocation(line: 747, column: 1, scope: !3521, atomGroup: 7, atomRank: 1)
!3562 = !DISubprogram(name: "Vec4_Copy", scope: !407, file: !407, line: 684, type: !3563, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3563 = !DISubroutineType(types: !3564)
!3564 = !{null, !2389, !2389}
!3565 = distinct !DISubprogram(name: "BtlFx_SpawnFlashReq2B", scope: !407, file: !407, line: 750, type: !436, scopeLine: 750, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3566, keyInstructions: true)
!3566 = !{!3567, !3568, !3569, !3573}
!3567 = !DILocalVariable(name: "chr", arg: 1, scope: !3565, file: !407, line: 750, type: !32)
!3568 = !DILocalVariable(name: "arg", scope: !3565, file: !407, line: 751, type: !117)
!3569 = !DILocalVariable(name: "__r2l17", scope: !3570, file: !407, line: 757, type: !18)
!3570 = distinct !DILexicalBlock(scope: !3571, file: !407, line: 757, column: 10)
!3571 = distinct !DILexicalBlock(scope: !3572, file: !407, line: 753, column: 175)
!3572 = distinct !DILexicalBlock(scope: !3565, file: !407, line: 753, column: 9)
!3573 = !DILocalVariable(name: "__r2l18", scope: !3570, file: !407, line: 757, type: !2389)
!3574 = distinct !DIAssignID()
!3575 = !DILocation(line: 0, scope: !3565)
!3576 = !DILocation(line: 751, column: 5, scope: !3565)
!3577 = !DILocation(line: 0, scope: !2532, inlinedAt: !3578)
!3578 = distinct !DILocation(line: 753, column: 9, scope: !3572)
!3579 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3578)
!3580 = !DILocation(line: 753, column: 9, scope: !3572, atomGroup: 1, atomRank: 2)
!3581 = !DILocation(line: 753, column: 9, scope: !3572, atomGroup: 1, atomRank: 1)
!3582 = !DILocation(line: 754, column: 13, scope: !3571)
!3583 = !DILocation(line: 754, column: 18, scope: !3571, atomGroup: 2, atomRank: 1)
!3584 = distinct !DIAssignID()
!3585 = !DILocation(line: 755, column: 26, scope: !3571)
!3586 = !DILocation(line: 755, column: 26, scope: !3571, atomGroup: 3, atomRank: 2)
!3587 = !DILocation(line: 755, column: 13, scope: !3571)
!3588 = !DILocation(line: 755, column: 19, scope: !3571, atomGroup: 3, atomRank: 1)
!3589 = distinct !DIAssignID()
!3590 = !DILocation(line: 756, column: 13, scope: !3571)
!3591 = !DILocation(line: 756, column: 19, scope: !3571, atomGroup: 4, atomRank: 1)
!3592 = distinct !DIAssignID()
!3593 = !DILocation(line: 757, column: 36, scope: !3570)
!3594 = !DILocation(line: 757, column: 212, scope: !3570, atomGroup: 5, atomRank: 2)
!3595 = !DILocation(line: 0, scope: !3570)
!3596 = !DILocation(line: 757, column: 248, scope: !3570, atomGroup: 6, atomRank: 2)
!3597 = !DILocation(line: 757, column: 274, scope: !3570)
!3598 = !DILocation(line: 757, column: 255, scope: !3570)
!3599 = !DILocation(line: 758, column: 36, scope: !3571)
!3600 = !DILocation(line: 758, column: 9, scope: !3571)
!3601 = !DILocation(line: 759, column: 9, scope: !3571)
!3602 = !DILocation(line: 760, column: 5, scope: !3571)
!3603 = !DILocation(line: 761, column: 1, scope: !3565)
!3604 = !DILocation(line: 761, column: 1, scope: !3565, atomGroup: 7, atomRank: 1)
!3605 = distinct !DISubprogram(name: "BtlFx_SpawnHitSparkReq17", scope: !407, file: !407, line: 764, type: !436, scopeLine: 764, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3606, keyInstructions: true)
!3606 = !{!3607, !3608, !3617, !3618, !3625}
!3607 = !DILocalVariable(name: "chr", arg: 1, scope: !3605, file: !407, line: 764, type: !32)
!3608 = !DILocalVariable(name: "arg", scope: !3605, file: !407, line: 765, type: !3609)
!3609 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxHitArg", file: !34, line: 145, baseType: !3610)
!3610 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxHitArg", file: !34, line: 139, size: 256, elements: !3611)
!3611 = !{!3612, !3613, !3614, !3615, !3616}
!3612 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3610, file: !34, line: 140, baseType: !19, size: 128)
!3613 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !3610, file: !34, line: 141, baseType: !31, size: 32, offset: 128)
!3614 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !3610, file: !34, line: 142, baseType: !31, size: 32, offset: 160)
!3615 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !3610, file: !34, line: 143, baseType: !31, size: 32, offset: 192)
!3616 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !3610, file: !34, line: 144, baseType: !53, size: 32, offset: 224)
!3617 = !DILocalVariable(name: "type", scope: !3605, file: !407, line: 766, type: !31)
!3618 = !DILocalVariable(name: "__r2l19", scope: !3619, file: !407, line: 786, type: !31)
!3619 = distinct !DILexicalBlock(scope: !3620, file: !407, line: 786, column: 14)
!3620 = distinct !DILexicalBlock(scope: !3621, file: !407, line: 785, column: 31)
!3621 = distinct !DILexicalBlock(scope: !3622, file: !407, line: 785, column: 20)
!3622 = distinct !DILexicalBlock(scope: !3623, file: !407, line: 784, column: 13)
!3623 = distinct !DILexicalBlock(scope: !3624, file: !407, line: 768, column: 175)
!3624 = distinct !DILexicalBlock(scope: !3605, file: !407, line: 768, column: 9)
!3625 = !DILocalVariable(name: "__r2l20", scope: !3619, file: !407, line: 786, type: !3626)
!3626 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3609, size: 64)
!3627 = distinct !DIAssignID()
!3628 = !DILocation(line: 0, scope: !3605)
!3629 = !DILocation(line: 765, column: 5, scope: !3605)
!3630 = !DILocation(line: 0, scope: !2532, inlinedAt: !3631)
!3631 = distinct !DILocation(line: 768, column: 9, scope: !3624)
!3632 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3631)
!3633 = !DILocation(line: 768, column: 9, scope: !3624, atomGroup: 1, atomRank: 2)
!3634 = !DILocation(line: 768, column: 9, scope: !3624, atomGroup: 1, atomRank: 1)
!3635 = !DILocation(line: 769, column: 16, scope: !3623, atomGroup: 2, atomRank: 2)
!3636 = !DILocation(line: 770, column: 35, scope: !3623)
!3637 = !DILocation(line: 770, column: 9, scope: !3623)
!3638 = !DILocation(line: 771, column: 26, scope: !3623)
!3639 = !DILocation(line: 771, column: 26, scope: !3623, atomGroup: 3, atomRank: 2)
!3640 = !DILocation(line: 771, column: 13, scope: !3623)
!3641 = !DILocation(line: 771, column: 19, scope: !3623, atomGroup: 3, atomRank: 1)
!3642 = distinct !DIAssignID()
!3643 = !DILocation(line: 772, column: 25, scope: !3623)
!3644 = !DILocation(line: 772, column: 25, scope: !3623, atomGroup: 4, atomRank: 2)
!3645 = !DILocation(line: 772, column: 13, scope: !3623)
!3646 = !DILocation(line: 772, column: 18, scope: !3623, atomGroup: 4, atomRank: 1)
!3647 = distinct !DIAssignID()
!3648 = !DILocation(line: 773, column: 21, scope: !3623, atomGroup: 5, atomRank: 2)
!3649 = !DILocation(line: 773, column: 13, scope: !3623)
!3650 = !DILocation(line: 773, column: 19, scope: !3623, atomGroup: 5, atomRank: 1)
!3651 = distinct !DIAssignID()
!3652 = !DILocation(line: 774, column: 13, scope: !3623)
!3653 = !DILocation(line: 774, column: 19, scope: !3623, atomGroup: 6, atomRank: 1)
!3654 = distinct !DIAssignID()
!3655 = !DILocation(line: 775, column: 13, scope: !3656)
!3656 = distinct !DILexicalBlock(scope: !3623, file: !407, line: 775, column: 13)
!3657 = !DILocation(line: 775, column: 13, scope: !3656, atomGroup: 7, atomRank: 2)
!3658 = !DILocation(line: 775, column: 13, scope: !3656, atomGroup: 7, atomRank: 1)
!3659 = !DILocation(line: 778, column: 17, scope: !3660)
!3660 = distinct !DILexicalBlock(scope: !3623, file: !407, line: 778, column: 13)
!3661 = !DILocation(line: 778, column: 22, scope: !3660, atomGroup: 9, atomRank: 1)
!3662 = distinct !DIAssignID()
!3663 = !DILocation(line: 783, column: 9, scope: !3664)
!3664 = distinct !DILexicalBlock(scope: !3665, file: !407, line: 781, column: 31)
!3665 = distinct !DILexicalBlock(scope: !3623, file: !407, line: 781, column: 13)
!3666 = !DILocation(line: 0, scope: !3623)
!3667 = !DILocation(line: 784, column: 18, scope: !3622, atomGroup: 13, atomRank: 1)
!3668 = !DILocation(line: 786, column: 39, scope: !3619, atomGroup: 15, atomRank: 2)
!3669 = !DILocation(line: 0, scope: !3619)
!3670 = !DILocation(line: 786, column: 100, scope: !3619)
!3671 = !DILocation(line: 787, column: 9, scope: !3620)
!3672 = !DILocation(line: 787, column: 25, scope: !3673, atomGroup: 17, atomRank: 1)
!3673 = distinct !DILexicalBlock(scope: !3621, file: !407, line: 787, column: 20)
!3674 = !DILocation(line: 790, column: 13, scope: !3675)
!3675 = distinct !DILexicalBlock(scope: !3676, file: !407, line: 789, column: 16)
!3676 = distinct !DILexicalBlock(scope: !3673, file: !407, line: 788, column: 20)
!3677 = !DILocation(line: 793, column: 1, scope: !3605)
!3678 = !DILocation(line: 793, column: 1, scope: !3605, atomGroup: 19, atomRank: 1)
!3679 = !DISubprogram(name: "BtlKiBlast_GetType", scope: !407, file: !407, line: 704, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3680 = !DISubprogram(name: "BtlKiBlast_GetUnk3", scope: !407, file: !407, line: 705, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3681 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !407, file: !407, line: 689, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3682 = !DISubprogram(name: "BtlObj_GetNodeSide", scope: !407, file: !407, line: 707, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3683 = !DISubprogram(name: "EftDisc_SpawnHeld", scope: !407, file: !407, line: 711, type: !3684, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3684 = !DISubroutineType(types: !3685)
!3685 = !{null, !3626, !31}
!3686 = !DISubprogram(name: "EftBlastCharge_Start", scope: !407, file: !407, line: 717, type: !3687, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3687 = !DISubroutineType(types: !3688)
!3688 = !{!31, !3626}
!3689 = distinct !DISubprogram(name: "BtlFx_UpdateAura", scope: !407, file: !407, line: 800, type: !209, scopeLine: 800, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3690, keyInstructions: true)
!3690 = !{!3691, !3692, !3693, !3694, !3695, !3697, !3698, !3699, !3700, !3703, !3708}
!3691 = !DILocalVariable(name: "chr", arg: 1, scope: !3689, file: !407, line: 800, type: !32)
!3692 = !DILocalVariable(name: "obj", scope: !3689, file: !407, line: 801, type: !132)
!3693 = !DILocalVariable(name: "g", scope: !3689, file: !407, line: 802, type: !199)
!3694 = !DILocalVariable(name: "level", scope: !3689, file: !407, line: 803, type: !53)
!3695 = !DILocalVariable(name: "c", scope: !3696, file: !407, line: 829, type: !12)
!3696 = distinct !DILexicalBlock(scope: !3689, file: !407, line: 829, column: 5)
!3697 = !DILocalVariable(name: "tier", scope: !3696, file: !407, line: 829, type: !12)
!3698 = !DILocalVariable(name: "held", scope: !3696, file: !407, line: 830, type: !12)
!3699 = !DILocalVariable(name: "amount", scope: !3696, file: !407, line: 831, type: !24)
!3700 = !DILocalVariable(name: "charging", scope: !3701, file: !407, line: 833, type: !24)
!3701 = distinct !DILexicalBlock(scope: !3702, file: !407, line: 832, column: 184)
!3702 = distinct !DILexicalBlock(scope: !3696, file: !407, line: 832, column: 9)
!3703 = !DILocalVariable(name: "c", scope: !3704, file: !407, line: 848, type: !12)
!3704 = distinct !DILexicalBlock(scope: !3705, file: !407, line: 847, column: 547)
!3705 = distinct !DILexicalBlock(scope: !3706, file: !407, line: 847, column: 12)
!3706 = distinct !DILexicalBlock(scope: !3707, file: !407, line: 843, column: 43)
!3707 = distinct !DILexicalBlock(scope: !3689, file: !407, line: 843, column: 9)
!3708 = !DILocalVariable(name: "tier", scope: !3709, file: !407, line: 855, type: !12)
!3709 = distinct !DILexicalBlock(scope: !3710, file: !407, line: 855, column: 13)
!3710 = distinct !DILexicalBlock(scope: !3711, file: !407, line: 852, column: 178)
!3711 = distinct !DILexicalBlock(scope: !3706, file: !407, line: 852, column: 13)
!3712 = !DILocation(line: 0, scope: !3689)
!3713 = !DILocation(line: 801, column: 34, scope: !3689, atomGroup: 1, atomRank: 2)
!3714 = !DILocation(line: 802, column: 34, scope: !3689, atomGroup: 2, atomRank: 2)
!3715 = !DILocation(line: 805, column: 12, scope: !3716)
!3716 = distinct !DILexicalBlock(scope: !3689, file: !407, line: 805, column: 9)
!3717 = !DILocation(line: 805, column: 18, scope: !3716, atomGroup: 3, atomRank: 2)
!3718 = !DILocation(line: 805, column: 18, scope: !3716, atomGroup: 3, atomRank: 1)
!3719 = !DILocation(line: 806, column: 25, scope: !3720)
!3720 = distinct !DILexicalBlock(scope: !3716, file: !407, line: 805, column: 23)
!3721 = !DILocation(line: 806, column: 17, scope: !3720)
!3722 = !DILocation(line: 806, column: 30, scope: !3720)
!3723 = !DILocation(line: 806, column: 28, scope: !3720, atomGroup: 4, atomRank: 2)
!3724 = !DILocation(line: 807, column: 19, scope: !3725, atomGroup: 5, atomRank: 2)
!3725 = distinct !DILexicalBlock(scope: !3720, file: !407, line: 807, column: 13)
!3726 = !DILocation(line: 807, column: 19, scope: !3725, atomGroup: 5, atomRank: 1)
!3727 = !DILocation(line: 809, column: 9, scope: !3728)
!3728 = distinct !DILexicalBlock(scope: !3725, file: !407, line: 807, column: 36)
!3729 = !DILocation(line: 0, scope: !3716)
!3730 = !DILocation(line: 813, column: 9, scope: !3731)
!3731 = distinct !DILexicalBlock(scope: !3689, file: !407, line: 813, column: 9)
!3732 = !DILocation(line: 813, column: 32, scope: !3731)
!3733 = !DILocation(line: 813, column: 32, scope: !3731, atomGroup: 8, atomRank: 2)
!3734 = !DILocation(line: 813, column: 32, scope: !3731, atomGroup: 8, atomRank: 1)
!3735 = !DILocation(line: 814, column: 14, scope: !3736)
!3736 = distinct !DILexicalBlock(scope: !3737, file: !407, line: 814, column: 13)
!3737 = distinct !DILexicalBlock(scope: !3731, file: !407, line: 813, column: 40)
!3738 = !DILocation(line: 814, column: 14, scope: !3736, atomGroup: 9, atomRank: 2)
!3739 = !DILocation(line: 814, column: 13, scope: !3736, atomGroup: 9, atomRank: 1)
!3740 = !DILocation(line: 818, column: 14, scope: !3741)
!3741 = distinct !DILexicalBlock(scope: !3689, file: !407, line: 818, column: 9)
!3742 = !DILocation(line: 818, column: 20, scope: !3741)
!3743 = !DILocation(line: 818, column: 20, scope: !3741, atomGroup: 11, atomRank: 2)
!3744 = !DILocation(line: 0, scope: !2532, inlinedAt: !3745)
!3745 = distinct !DILocation(line: 821, column: 9, scope: !3746)
!3746 = distinct !DILexicalBlock(scope: !3689, file: !407, line: 821, column: 9)
!3747 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !3745)
!3748 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3745)
!3749 = !DILocation(line: 821, column: 9, scope: !3746, atomGroup: 13, atomRank: 2)
!3750 = !DILocation(line: 821, column: 9, scope: !3746, atomGroup: 13, atomRank: 1)
!3751 = !DILocation(line: 0, scope: !2532, inlinedAt: !3752)
!3752 = distinct !DILocation(line: 824, column: 9, scope: !3753)
!3753 = distinct !DILexicalBlock(scope: !3689, file: !407, line: 824, column: 9)
!3754 = !DILocation(line: 824, column: 9, scope: !3753, atomGroup: 15, atomRank: 2)
!3755 = !DILocation(line: 824, column: 9, scope: !3753, atomGroup: 15, atomRank: 1)
!3756 = !DILocation(line: 826, column: 30, scope: !3757)
!3757 = distinct !DILexicalBlock(scope: !3753, file: !407, line: 824, column: 175)
!3758 = !DILocation(line: 826, column: 9, scope: !3757)
!3759 = !DILocation(line: 827, column: 5, scope: !3757)
!3760 = !DILocation(line: 829, column: 37, scope: !3696)
!3761 = !DILocation(line: 829, column: 12, scope: !3696, atomGroup: 17, atomRank: 2)
!3762 = !DILocation(line: 0, scope: !3696)
!3763 = !DILocation(line: 829, column: 49, scope: !3696, atomGroup: 18, atomRank: 2)
!3764 = !DILocation(line: 0, scope: !2532, inlinedAt: !3765)
!3765 = distinct !DILocation(line: 830, column: 15, scope: !3696)
!3766 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3765)
!3767 = !DILocation(line: 830, column: 15, scope: !3696, atomGroup: 20, atomRank: 2)
!3768 = !DILocation(line: 830, column: 175, scope: !3696, atomGroup: 20, atomRank: 1)
!3769 = !DILocation(line: 0, scope: !2532, inlinedAt: !3770)
!3770 = distinct !DILocation(line: 830, column: 178, scope: !3696)
!3771 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3770)
!3772 = !DILocation(line: 830, column: 177, scope: !3696)
!3773 = !DILocation(line: 830, column: 175, scope: !3696, atomGroup: 19, atomRank: 2)
!3774 = !DILocation(line: 831, column: 47, scope: !3696)
!3775 = !DILocation(line: 831, column: 59, scope: !3696)
!3776 = !DILocation(line: 831, column: 19, scope: !3696, atomGroup: 21, atomRank: 2)
!3777 = !DILocation(line: 832, column: 15, scope: !3702, atomGroup: 22, atomRank: 2)
!3778 = !DILocation(line: 832, column: 17, scope: !3702, atomGroup: 22, atomRank: 1)
!3779 = !DILocation(line: 0, scope: !2532, inlinedAt: !3780)
!3780 = distinct !DILocation(line: 832, column: 20, scope: !3702)
!3781 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3780)
!3782 = !DILocation(line: 832, column: 20, scope: !3702, atomGroup: 23, atomRank: 2)
!3783 = !DILocation(line: 832, column: 17, scope: !3702, atomGroup: 23, atomRank: 1)
!3784 = !DILocation(line: 833, column: 49, scope: !3701)
!3785 = !DILocation(line: 833, column: 35, scope: !3701, atomGroup: 24, atomRank: 2)
!3786 = !DILocation(line: 0, scope: !3701)
!3787 = !DILocation(line: 833, column: 65, scope: !3788, atomGroup: 25, atomRank: 2)
!3788 = distinct !DILexicalBlock(scope: !3701, file: !407, line: 833, column: 60)
!3789 = !DILocation(line: 833, column: 65, scope: !3788, atomGroup: 25, atomRank: 1)
!3790 = !DILocation(line: 834, column: 10, scope: !3791, atomGroup: 27, atomRank: 1)
!3791 = distinct !DILexicalBlock(scope: !3701, file: !407, line: 834, column: 10)
!3792 = !DILocation(line: 834, column: 40, scope: !3791, atomGroup: 28, atomRank: 2)
!3793 = !DILocation(line: 834, column: 36, scope: !3791, atomGroup: 28, atomRank: 1)
!3794 = !DILocation(line: 834, column: 94, scope: !3791)
!3795 = !DILocation(line: 834, column: 15, scope: !3791)
!3796 = !DILocation(line: 837, column: 15, scope: !3797, atomGroup: 29, atomRank: 2)
!3797 = distinct !DILexicalBlock(scope: !3689, file: !407, line: 837, column: 9)
!3798 = !DILocation(line: 0, scope: !3797)
!3799 = !DILocation(line: 837, column: 15, scope: !3797, atomGroup: 29, atomRank: 1)
!3800 = !DILocation(line: 838, column: 9, scope: !3801)
!3801 = distinct !DILexicalBlock(scope: !3797, file: !407, line: 837, column: 25)
!3802 = !DILocation(line: 839, column: 31, scope: !3801)
!3803 = !DILocation(line: 839, column: 9, scope: !3801)
!3804 = !DILocation(line: 840, column: 5, scope: !3801)
!3805 = !DILocation(line: 841, column: 9, scope: !3806)
!3806 = distinct !DILexicalBlock(scope: !3797, file: !407, line: 840, column: 12)
!3807 = !DILocation(line: 843, column: 11, scope: !3707)
!3808 = !DILocation(line: 843, column: 34, scope: !3707)
!3809 = !DILocation(line: 843, column: 34, scope: !3707, atomGroup: 30, atomRank: 2)
!3810 = !DILocation(line: 843, column: 9, scope: !3707, atomGroup: 30, atomRank: 1)
!3811 = !DILocation(line: 0, scope: !2532, inlinedAt: !3812)
!3812 = distinct !DILocation(line: 847, column: 12, scope: !3705)
!3813 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3812)
!3814 = !DILocation(line: 847, column: 12, scope: !3705, atomGroup: 31, atomRank: 2)
!3815 = !DILocation(line: 847, column: 172, scope: !3705, atomGroup: 31, atomRank: 1)
!3816 = !DILocation(line: 0, scope: !2532, inlinedAt: !3817)
!3817 = distinct !DILocation(line: 847, column: 175, scope: !3705)
!3818 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3817)
!3819 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !3817, atomGroup: 3, atomRank: 2)
!3820 = !DILocation(line: 847, column: 175, scope: !3705, atomGroup: 32, atomRank: 2)
!3821 = !DILocation(line: 847, column: 335, scope: !3705, atomGroup: 32, atomRank: 1)
!3822 = !DILocation(line: 0, scope: !2532, inlinedAt: !3823)
!3823 = distinct !DILocation(line: 847, column: 338, scope: !3705)
!3824 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3823)
!3825 = !DILocation(line: 847, column: 338, scope: !3705, atomGroup: 33, atomRank: 2)
!3826 = !DILocation(line: 847, column: 501, scope: !3705, atomGroup: 33, atomRank: 1)
!3827 = !DILocation(line: 847, column: 504, scope: !3705)
!3828 = !DILocation(line: 847, column: 504, scope: !3705, atomGroup: 34, atomRank: 2)
!3829 = !DILocation(line: 847, column: 520, scope: !3705, atomGroup: 34, atomRank: 1)
!3830 = !DILocation(line: 847, column: 523, scope: !3705)
!3831 = !DILocation(line: 847, column: 523, scope: !3705, atomGroup: 35, atomRank: 2)
!3832 = !DILocation(line: 847, column: 520, scope: !3705, atomGroup: 35, atomRank: 1)
!3833 = !DILocation(line: 848, column: 44, scope: !3704)
!3834 = !DILocation(line: 848, column: 19, scope: !3704, atomGroup: 36, atomRank: 2)
!3835 = !DILocation(line: 0, scope: !3704)
!3836 = !DILocation(line: 849, column: 16, scope: !3837)
!3837 = distinct !DILexicalBlock(scope: !3704, file: !407, line: 849, column: 16)
!3838 = !DILocation(line: 849, column: 16, scope: !3837, atomGroup: 37, atomRank: 2)
!3839 = !DILocation(line: 849, column: 39, scope: !3837)
!3840 = !DILocation(line: 849, column: 39, scope: !3837, atomGroup: 37, atomRank: 1)
!3841 = !DILocation(line: 849, column: 125, scope: !3842)
!3842 = distinct !DILexicalBlock(scope: !3837, file: !407, line: 849, column: 56)
!3843 = !DILocation(line: 849, column: 97, scope: !3842)
!3844 = !DILocation(line: 849, column: 132, scope: !3842)
!3845 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3846)
!3846 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !3847)
!3847 = distinct !DILocation(line: 852, column: 13, scope: !3711)
!3848 = !DILocation(line: 0, scope: !2558, inlinedAt: !3847)
!3849 = !DILocation(line: 0, scope: !2532, inlinedAt: !3846)
!3850 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !3847, atomGroup: 2, atomRank: 2)
!3851 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !3847, atomGroup: 2, atomRank: 1)
!3852 = !DILocation(line: 0, scope: !2546, inlinedAt: !3853)
!3853 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !3847)
!3854 = !DILocation(line: 205, column: 18, scope: !2546, inlinedAt: !3853)
!3855 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !3853)
!3856 = !DILocation(line: 213, column: 43, scope: !2575, inlinedAt: !3847, atomGroup: 3, atomRank: 2)
!3857 = !DILocation(line: 852, column: 13, scope: !3711, atomGroup: 40, atomRank: 1)
!3858 = !DILocation(line: 853, column: 34, scope: !3710)
!3859 = !DILocation(line: 853, column: 13, scope: !3710)
!3860 = !DILocation(line: 855, column: 70, scope: !3709)
!3861 = !DILocation(line: 855, column: 45, scope: !3709)
!3862 = !DILocation(line: 855, column: 24, scope: !3709, atomGroup: 41, atomRank: 2)
!3863 = !DILocation(line: 0, scope: !3709)
!3864 = !DILocation(line: 856, column: 18, scope: !3865, atomGroup: 42, atomRank: 2)
!3865 = distinct !DILexicalBlock(scope: !3709, file: !407, line: 856, column: 18)
!3866 = !DILocation(line: 856, column: 22, scope: !3865, atomGroup: 42, atomRank: 1)
!3867 = !DILocation(line: 856, column: 25, scope: !3865)
!3868 = !DILocation(line: 856, column: 25, scope: !3865, atomGroup: 43, atomRank: 2)
!3869 = !DILocation(line: 856, column: 41, scope: !3865, atomGroup: 43, atomRank: 1)
!3870 = !DILocation(line: 856, column: 44, scope: !3865)
!3871 = !DILocation(line: 856, column: 44, scope: !3865, atomGroup: 44, atomRank: 2)
!3872 = !DILocation(line: 856, column: 41, scope: !3865, atomGroup: 44, atomRank: 1)
!3873 = !DILocation(line: 856, column: 92, scope: !3865)
!3874 = !DILocation(line: 856, column: 88, scope: !3865)
!3875 = !DILocation(line: 856, column: 68, scope: !3865)
!3876 = !DILocation(line: 858, column: 13, scope: !3710)
!3877 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3878)
!3878 = distinct !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !3879)
!3879 = distinct !DILocation(line: 860, column: 13, scope: !3880)
!3880 = distinct !DILexicalBlock(scope: !3706, file: !407, line: 860, column: 13)
!3881 = !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !3879, atomGroup: 2, atomRank: 2)
!3882 = !DILocation(line: 0, scope: !2582, inlinedAt: !3879)
!3883 = !DILocation(line: 0, scope: !2532, inlinedAt: !3878)
!3884 = !DILocation(line: 222, column: 9, scope: !2590, inlinedAt: !3879, atomGroup: 2, atomRank: 1)
!3885 = !DILocation(line: 0, scope: !2546, inlinedAt: !3886)
!3886 = distinct !DILocation(line: 223, column: 13, scope: !2599, inlinedAt: !3879)
!3887 = !DILocation(line: 205, column: 18, scope: !2546, inlinedAt: !3886)
!3888 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !3886)
!3889 = !DILocation(line: 860, column: 13, scope: !3880, atomGroup: 45, atomRank: 2)
!3890 = !DILocation(line: 860, column: 13, scope: !3880, atomGroup: 45, atomRank: 1)
!3891 = !DILocation(line: 861, column: 34, scope: !3892)
!3892 = distinct !DILexicalBlock(scope: !3880, file: !407, line: 860, column: 182)
!3893 = !DILocation(line: 861, column: 13, scope: !3892)
!3894 = !DILocation(line: 862, column: 13, scope: !3892)
!3895 = !DILocation(line: 863, column: 9, scope: !3892)
!3896 = !DILocation(line: 0, scope: !2532, inlinedAt: !3897)
!3897 = distinct !DILocation(line: 864, column: 13, scope: !3898)
!3898 = distinct !DILexicalBlock(scope: !3706, file: !407, line: 864, column: 13)
!3899 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3897)
!3900 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !3897, atomGroup: 3, atomRank: 2)
!3901 = !DILocation(line: 864, column: 13, scope: !3898, atomGroup: 46, atomRank: 2)
!3902 = !DILocation(line: 864, column: 13, scope: !3898, atomGroup: 46, atomRank: 1)
!3903 = !DILocation(line: 865, column: 34, scope: !3904)
!3904 = distinct !DILexicalBlock(scope: !3898, file: !407, line: 864, column: 176)
!3905 = !DILocation(line: 865, column: 13, scope: !3904)
!3906 = !DILocation(line: 866, column: 13, scope: !3904)
!3907 = !DILocation(line: 867, column: 9, scope: !3904)
!3908 = !DILocation(line: 869, column: 1, scope: !3689, atomGroup: 47, atomRank: 1)
!3909 = !DISubprogram(name: "BtlParam_GetFlags", scope: !407, file: !407, line: 698, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3910 = !DISubprogram(name: "EftAura_Command", scope: !407, file: !407, line: 710, type: !3911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3911 = !DISubroutineType(types: !3912)
!3912 = !{null, !31, !31}
!3913 = !DISubprogram(name: "BtlCharApi_GetChara", scope: !407, file: !407, line: 4, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3914 = !DISubprogram(name: "Port_Beta8EffectTier", scope: !3915, file: !3915, line: 40, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3915 = !DIFile(filename: "port/include/plat_beta8.h", directory: "/src")
!3916 = !DISubprogram(name: "Port_Beta8ChargeUpdate", scope: !3915, file: !3915, line: 43, type: !3917, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3917 = !DISubroutineType(types: !3918)
!3918 = !{!24, !12, !12, !12, !12}
!3919 = !DISubprogram(name: "ChrCam_AddShake", scope: !407, file: !407, line: 701, type: !3920, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3920 = !DISubroutineType(types: !3921)
!3921 = !{null, !32, !53, !53}
!3922 = !DISubprogram(name: "EftAura_SetLevel", scope: !407, file: !407, line: 709, type: !3923, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3923 = !DISubroutineType(types: !3924)
!3924 = !{null, !31, !53}
!3925 = !DISubprogram(name: "Port_NetActive", scope: !407, file: !407, line: 702, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3926 = !DISubprogram(name: "BattleReplay_IsActive", scope: !407, file: !407, line: 702, type: !3927, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3927 = !DISubroutineType(types: !3928)
!3928 = !{!31}
!3929 = !DISubprogram(name: "Port_EftAuraHoldCharge", scope: !407, file: !407, line: 849, type: !3446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3930 = !DISubprogram(name: "BtlParam_GetUnk0", scope: !407, file: !407, line: 699, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3931 = distinct !DISubprogram(name: "BtlFx_UpdateChargeFx", scope: !407, file: !407, line: 872, type: !436, scopeLine: 872, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3932, keyInstructions: true)
!3932 = !{!3933, !3934, !3935}
!3933 = !DILocalVariable(name: "chr", arg: 1, scope: !3931, file: !407, line: 872, type: !32)
!3934 = !DILocalVariable(name: "arg", scope: !3931, file: !407, line: 873, type: !264)
!3935 = !DILocalVariable(name: "tier", scope: !3936, file: !407, line: 886, type: !12)
!3936 = distinct !DILexicalBlock(scope: !3937, file: !407, line: 886, column: 175)
!3937 = distinct !DILexicalBlock(scope: !3938, file: !407, line: 886, column: 12)
!3938 = distinct !DILexicalBlock(scope: !3939, file: !407, line: 883, column: 172)
!3939 = distinct !DILexicalBlock(scope: !3931, file: !407, line: 883, column: 9)
!3940 = distinct !DIAssignID()
!3941 = !DILocation(line: 0, scope: !3931)
!3942 = !DILocation(line: 873, column: 5, scope: !3931)
!3943 = !DILocation(line: 0, scope: !2532, inlinedAt: !3944)
!3944 = distinct !DILocation(line: 875, column: 9, scope: !3945)
!3945 = distinct !DILexicalBlock(scope: !3931, file: !407, line: 875, column: 9)
!3946 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !3944)
!3947 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3944)
!3948 = !DILocation(line: 875, column: 9, scope: !3945, atomGroup: 1, atomRank: 2)
!3949 = !DILocation(line: 0, scope: !3945)
!3950 = !DILocation(line: 875, column: 9, scope: !3945, atomGroup: 1, atomRank: 1)
!3951 = !DILocation(line: 876, column: 13, scope: !3952, atomGroup: 2, atomRank: 1)
!3952 = distinct !DILexicalBlock(scope: !3953, file: !407, line: 876, column: 13)
!3953 = distinct !DILexicalBlock(scope: !3945, file: !407, line: 875, column: 172)
!3954 = !DILocation(line: 877, column: 27, scope: !3955, atomGroup: 3, atomRank: 2)
!3955 = distinct !DILexicalBlock(scope: !3952, file: !407, line: 876, column: 46)
!3956 = !DILocation(line: 877, column: 20, scope: !3955, atomGroup: 3, atomRank: 1)
!3957 = distinct !DIAssignID()
!3958 = !DILocation(line: 878, column: 13, scope: !3955)
!3959 = !DILocation(line: 879, column: 9, scope: !3955)
!3960 = !DILocation(line: 880, column: 16, scope: !3961, atomGroup: 4, atomRank: 1)
!3961 = distinct !DILexicalBlock(scope: !3945, file: !407, line: 880, column: 16)
!3962 = !DILocation(line: 881, column: 29, scope: !3963)
!3963 = distinct !DILexicalBlock(scope: !3961, file: !407, line: 880, column: 48)
!3964 = !DILocation(line: 881, column: 9, scope: !3963)
!3965 = !DILocation(line: 882, column: 5, scope: !3963)
!3966 = !DILocation(line: 0, scope: !2532, inlinedAt: !3967)
!3967 = distinct !DILocation(line: 883, column: 9, scope: !3939)
!3968 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3967)
!3969 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !3967, atomGroup: 3, atomRank: 2)
!3970 = !DILocation(line: 883, column: 9, scope: !3939, atomGroup: 5, atomRank: 2)
!3971 = !DILocation(line: 883, column: 9, scope: !3939, atomGroup: 5, atomRank: 1)
!3972 = !DILocation(line: 884, column: 30, scope: !3938)
!3973 = !DILocation(line: 884, column: 9, scope: !3938)
!3974 = !DILocation(line: 0, scope: !2558, inlinedAt: !3975)
!3975 = distinct !DILocation(line: 886, column: 12, scope: !3937)
!3976 = !DILocation(line: 0, scope: !2532, inlinedAt: !3977)
!3977 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !3975)
!3978 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !3977)
!3979 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !3975, atomGroup: 2, atomRank: 2)
!3980 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !3975, atomGroup: 2, atomRank: 1)
!3981 = !DILocation(line: 0, scope: !2546, inlinedAt: !3982)
!3982 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !3975)
!3983 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !3982)
!3984 = !DILocation(line: 205, column: 45, scope: !2546, inlinedAt: !3982, atomGroup: 3, atomRank: 2)
!3985 = !DILocation(line: 886, column: 12, scope: !3937, atomGroup: 6, atomRank: 2)
!3986 = !DILocation(line: 886, column: 12, scope: !3937, atomGroup: 6, atomRank: 1)
!3987 = !DILocation(line: 886, column: 231, scope: !3936)
!3988 = !DILocation(line: 886, column: 206, scope: !3936)
!3989 = !DILocation(line: 886, column: 185, scope: !3936, atomGroup: 7, atomRank: 2)
!3990 = !DILocation(line: 0, scope: !3936)
!3991 = !DILocation(line: 886, column: 242, scope: !3992, atomGroup: 8, atomRank: 2)
!3992 = distinct !DILexicalBlock(scope: !3936, file: !407, line: 886, column: 242)
!3993 = !DILocation(line: 886, column: 246, scope: !3992, atomGroup: 8, atomRank: 1)
!3994 = !DILocation(line: 886, column: 249, scope: !3992)
!3995 = !DILocation(line: 886, column: 249, scope: !3992, atomGroup: 9, atomRank: 2)
!3996 = !DILocation(line: 886, column: 265, scope: !3992, atomGroup: 9, atomRank: 1)
!3997 = !DILocation(line: 886, column: 268, scope: !3992)
!3998 = !DILocation(line: 886, column: 268, scope: !3992, atomGroup: 10, atomRank: 2)
!3999 = !DILocation(line: 886, column: 265, scope: !3992, atomGroup: 10, atomRank: 1)
!4000 = !DILocation(line: 886, column: 316, scope: !3992)
!4001 = !DILocation(line: 886, column: 312, scope: !3992)
!4002 = !DILocation(line: 886, column: 292, scope: !3992)
!4003 = !DILocation(line: 889, column: 1, scope: !3931)
!4004 = !DILocation(line: 889, column: 1, scope: !3931, atomGroup: 11, atomRank: 1)
!4005 = !DISubprogram(name: "EftCharge_IsActive", scope: !407, file: !407, line: 713, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4006 = !DISubprogram(name: "EftCharge_Start", scope: !407, file: !407, line: 714, type: !4007, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4007 = !DISubroutineType(types: !4008)
!4008 = !{null, !4009}
!4009 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!4010 = !DISubprogram(name: "EftCharge_Stop", scope: !407, file: !407, line: 716, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4011 = !DISubprogram(name: "EftCharge_Burst", scope: !407, file: !407, line: 715, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4012 = distinct !DISubprogram(name: "BtlFx_UpdatePowerUpLook", scope: !407, file: !407, line: 892, type: !209, scopeLine: 892, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4013, keyInstructions: true)
!4013 = !{!4014, !4015}
!4014 = !DILocalVariable(name: "chr", arg: 1, scope: !4012, file: !407, line: 892, type: !32)
!4015 = !DILocalVariable(name: "obj", scope: !4012, file: !407, line: 893, type: !132)
!4016 = !DILocation(line: 0, scope: !4012)
!4017 = !DILocation(line: 893, column: 34, scope: !4012, atomGroup: 1, atomRank: 2)
!4018 = !DILocation(line: 895, column: 11, scope: !4019)
!4019 = distinct !DILexicalBlock(scope: !4012, file: !407, line: 895, column: 9)
!4020 = !DILocation(line: 895, column: 34, scope: !4019)
!4021 = !DILocation(line: 895, column: 34, scope: !4019, atomGroup: 2, atomRank: 2)
!4022 = !DILocation(line: 895, column: 42, scope: !4019, atomGroup: 2, atomRank: 1)
!4023 = !DILocation(line: 895, column: 45, scope: !4019)
!4024 = !DILocation(line: 895, column: 45, scope: !4019, atomGroup: 3, atomRank: 2)
!4025 = !DILocation(line: 895, column: 42, scope: !4019, atomGroup: 3, atomRank: 1)
!4026 = !DILocation(line: 0, scope: !2532, inlinedAt: !4027)
!4027 = distinct !DILocation(line: 896, column: 13, scope: !4028)
!4028 = distinct !DILexicalBlock(scope: !4029, file: !407, line: 896, column: 13)
!4029 = distinct !DILexicalBlock(scope: !4019, file: !407, line: 895, column: 211)
!4030 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !4027)
!4031 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4027)
!4032 = !DILocation(line: 896, column: 13, scope: !4028, atomGroup: 4, atomRank: 2)
!4033 = !DILocation(line: 896, column: 13, scope: !4028, atomGroup: 4, atomRank: 1)
!4034 = !DILocation(line: 0, scope: !2558, inlinedAt: !4035)
!4035 = distinct !DILocation(line: 901, column: 17, scope: !4036)
!4036 = distinct !DILexicalBlock(scope: !4037, file: !407, line: 901, column: 17)
!4037 = distinct !DILexicalBlock(scope: !4028, file: !407, line: 900, column: 16)
!4038 = !DILocation(line: 0, scope: !2532, inlinedAt: !4039)
!4039 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4035)
!4040 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4035, atomGroup: 2, atomRank: 2)
!4041 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4035, atomGroup: 2, atomRank: 1)
!4042 = !DILocation(line: 0, scope: !2546, inlinedAt: !4043)
!4043 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !4035)
!4044 = !DILocation(line: 205, column: 18, scope: !2546, inlinedAt: !4043)
!4045 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4043)
!4046 = !DILocation(line: 901, column: 17, scope: !4036, atomGroup: 5, atomRank: 2)
!4047 = !DILocation(line: 901, column: 17, scope: !4036, atomGroup: 5, atomRank: 1)
!4048 = !DILocation(line: 902, column: 38, scope: !4049)
!4049 = distinct !DILexicalBlock(scope: !4036, file: !407, line: 901, column: 182)
!4050 = !DILocation(line: 902, column: 17, scope: !4049)
!4051 = !DILocation(line: 903, column: 38, scope: !4049)
!4052 = !DILocation(line: 903, column: 17, scope: !4049)
!4053 = !DILocation(line: 904, column: 37, scope: !4049)
!4054 = !DILocation(line: 904, column: 17, scope: !4049)
!4055 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4056)
!4056 = distinct !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4057)
!4057 = distinct !DILocation(line: 906, column: 17, scope: !4058)
!4058 = distinct !DILexicalBlock(scope: !4037, file: !407, line: 906, column: 17)
!4059 = !DILocation(line: 905, column: 13, scope: !4049)
!4060 = !DILocation(line: 0, scope: !2582, inlinedAt: !4057)
!4061 = !DILocation(line: 0, scope: !2532, inlinedAt: !4056)
!4062 = !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4057, atomGroup: 2, atomRank: 2)
!4063 = !DILocation(line: 222, column: 9, scope: !2590, inlinedAt: !4057, atomGroup: 2, atomRank: 1)
!4064 = !DILocation(line: 0, scope: !2546, inlinedAt: !4065)
!4065 = distinct !DILocation(line: 223, column: 13, scope: !2599, inlinedAt: !4057)
!4066 = !DILocation(line: 205, column: 18, scope: !2546, inlinedAt: !4065)
!4067 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4065)
!4068 = !DILocation(line: 906, column: 17, scope: !4058, atomGroup: 6, atomRank: 2)
!4069 = !DILocation(line: 906, column: 17, scope: !4058, atomGroup: 6, atomRank: 1)
!4070 = !DILocation(line: 0, scope: !4028)
!4071 = !DILocation(line: 913, column: 1, scope: !4012, atomGroup: 7, atomRank: 1)
!4072 = !DISubprogram(name: "EftGlow_Request", scope: !407, file: !407, line: 712, type: !3911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4073 = !DISubprogram(name: "BtlObj_SetColorMode", scope: !407, file: !407, line: 706, type: !4074, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4074 = !DISubroutineType(types: !4075)
!4075 = !{null, !372, !31, !31}
!4076 = distinct !DISubprogram(name: "BtlFx_SpawnReq6", scope: !407, file: !407, line: 916, type: !436, scopeLine: 916, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4077, keyInstructions: true)
!4077 = !{!4078, !4079}
!4078 = !DILocalVariable(name: "chr", arg: 1, scope: !4076, file: !407, line: 916, type: !32)
!4079 = !DILocalVariable(name: "arg", scope: !4076, file: !407, line: 917, type: !264)
!4080 = distinct !DIAssignID()
!4081 = !DILocation(line: 0, scope: !4076)
!4082 = !DILocation(line: 917, column: 5, scope: !4076)
!4083 = !DILocation(line: 0, scope: !2532, inlinedAt: !4084)
!4084 = distinct !DILocation(line: 919, column: 9, scope: !4085)
!4085 = distinct !DILexicalBlock(scope: !4076, file: !407, line: 919, column: 9)
!4086 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !4084)
!4087 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4084)
!4088 = !DILocation(line: 919, column: 9, scope: !4085, atomGroup: 1, atomRank: 2)
!4089 = !DILocation(line: 919, column: 9, scope: !4085, atomGroup: 1, atomRank: 1)
!4090 = !DILocation(line: 920, column: 23, scope: !4091)
!4091 = distinct !DILexicalBlock(scope: !4085, file: !407, line: 919, column: 172)
!4092 = !DILocation(line: 920, column: 23, scope: !4091, atomGroup: 2, atomRank: 2)
!4093 = !DILocation(line: 920, column: 16, scope: !4091, atomGroup: 2, atomRank: 1)
!4094 = distinct !DIAssignID()
!4095 = !DILocation(line: 921, column: 9, scope: !4091)
!4096 = !DILocation(line: 922, column: 5, scope: !4091)
!4097 = !DILocation(line: 923, column: 1, scope: !4076)
!4098 = !DILocation(line: 923, column: 1, scope: !4076, atomGroup: 3, atomRank: 1)
!4099 = !DISubprogram(name: "EftShock_Start", scope: !407, file: !407, line: 726, type: !4007, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4100 = distinct !DISubprogram(name: "BtlFx_UpdateScreenFilter", scope: !407, file: !407, line: 930, type: !436, scopeLine: 930, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4101, keyInstructions: true)
!4101 = !{!4102, !4103, !4104, !4105, !4106, !4110}
!4102 = !DILocalVariable(name: "chr", arg: 1, scope: !4100, file: !407, line: 930, type: !32)
!4103 = !DILocalVariable(name: "a", scope: !4100, file: !407, line: 931, type: !43)
!4104 = !DILocalVariable(name: "b", scope: !4100, file: !407, line: 931, type: !43)
!4105 = !DILocalVariable(name: "c", scope: !4100, file: !407, line: 931, type: !43)
!4106 = !DILocalVariable(name: "__r2l21", scope: !4107, file: !407, line: 955, type: !18)
!4107 = distinct !DILexicalBlock(scope: !4108, file: !407, line: 955, column: 10)
!4108 = distinct !DILexicalBlock(scope: !4109, file: !407, line: 954, column: 172)
!4109 = distinct !DILexicalBlock(scope: !4100, file: !407, line: 954, column: 9)
!4110 = !DILocalVariable(name: "__r2l22", scope: !4107, file: !407, line: 955, type: !31)
!4111 = !DILocation(line: 0, scope: !4100)
!4112 = !DILocation(line: 0, scope: !2532, inlinedAt: !4113)
!4113 = distinct !DILocation(line: 933, column: 9, scope: !4114)
!4114 = distinct !DILexicalBlock(scope: !4100, file: !407, line: 933, column: 9)
!4115 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4113)
!4116 = !DILocation(line: 933, column: 9, scope: !4114, atomGroup: 1, atomRank: 2)
!4117 = !DILocation(line: 933, column: 9, scope: !4114, atomGroup: 1, atomRank: 1)
!4118 = !DILocation(line: 934, column: 14, scope: !4119)
!4119 = distinct !DILexicalBlock(scope: !4114, file: !407, line: 933, column: 172)
!4120 = !DILocation(line: 934, column: 21, scope: !4119)
!4121 = !DILocation(line: 934, column: 21, scope: !4119, atomGroup: 2, atomRank: 2)
!4122 = !DILocation(line: 934, column: 21, scope: !4119, atomGroup: 2, atomRank: 1)
!4123 = !DILocation(line: 935, column: 25, scope: !4124, atomGroup: 3, atomRank: 2)
!4124 = distinct !DILexicalBlock(scope: !4119, file: !407, line: 935, column: 13)
!4125 = !DILocation(line: 935, column: 25, scope: !4124, atomGroup: 3, atomRank: 1)
!4126 = !DILocation(line: 936, column: 25, scope: !4127, atomGroup: 4, atomRank: 1)
!4127 = distinct !DILexicalBlock(scope: !4124, file: !407, line: 935, column: 42)
!4128 = !DILocation(line: 937, column: 9, scope: !4127)
!4129 = !DILocation(line: 0, scope: !2532, inlinedAt: !4130)
!4130 = distinct !DILocation(line: 938, column: 16, scope: !4131)
!4131 = distinct !DILexicalBlock(scope: !4114, file: !407, line: 938, column: 16)
!4132 = !DILocation(line: 938, column: 16, scope: !4131, atomGroup: 5, atomRank: 2)
!4133 = !DILocation(line: 0, scope: !4131)
!4134 = !DILocation(line: 938, column: 16, scope: !4131, atomGroup: 5, atomRank: 1)
!4135 = !DILocation(line: 939, column: 21, scope: !4136, atomGroup: 6, atomRank: 1)
!4136 = distinct !DILexicalBlock(scope: !4131, file: !407, line: 938, column: 181)
!4137 = !DILocation(line: 940, column: 5, scope: !4136)
!4138 = !DILocation(line: 941, column: 21, scope: !4139)
!4139 = distinct !DILexicalBlock(scope: !4131, file: !407, line: 940, column: 12)
!4140 = !DILocation(line: 941, column: 21, scope: !4139, atomGroup: 7, atomRank: 2)
!4141 = !DILocation(line: 941, column: 21, scope: !4139, atomGroup: 7, atomRank: 1)
!4142 = !DILocation(line: 942, column: 25, scope: !4143, atomGroup: 8, atomRank: 2)
!4143 = distinct !DILexicalBlock(scope: !4139, file: !407, line: 942, column: 13)
!4144 = !DILocation(line: 942, column: 25, scope: !4143, atomGroup: 8, atomRank: 1)
!4145 = !DILocation(line: 943, column: 25, scope: !4146, atomGroup: 9, atomRank: 1)
!4146 = distinct !DILexicalBlock(scope: !4143, file: !407, line: 942, column: 35)
!4147 = !DILocation(line: 944, column: 9, scope: !4146)
!4148 = !DILocation(line: 946, column: 14, scope: !4100)
!4149 = !DILocation(line: 946, column: 21, scope: !4100, atomGroup: 10, atomRank: 3)
!4150 = !DILocation(line: 946, column: 9, scope: !4100, atomGroup: 10, atomRank: 2)
!4151 = !DILocation(line: 947, column: 21, scope: !4100, atomGroup: 11, atomRank: 3)
!4152 = !DILocation(line: 947, column: 9, scope: !4100, atomGroup: 11, atomRank: 2)
!4153 = !DILocation(line: 948, column: 21, scope: !4100, atomGroup: 12, atomRank: 3)
!4154 = !DILocation(line: 948, column: 9, scope: !4100, atomGroup: 12, atomRank: 2)
!4155 = !DILocation(line: 949, column: 28, scope: !4100)
!4156 = !DILocation(line: 949, column: 5, scope: !4100)
!4157 = !DILocation(line: 950, column: 32, scope: !4100)
!4158 = !DILocation(line: 950, column: 5, scope: !4100)
!4159 = !DILocation(line: 951, column: 32, scope: !4100)
!4160 = !DILocation(line: 951, column: 56, scope: !4100)
!4161 = !DILocation(line: 951, column: 5, scope: !4100)
!4162 = !DILocation(line: 952, column: 32, scope: !4100)
!4163 = !DILocation(line: 952, column: 56, scope: !4100)
!4164 = !DILocation(line: 952, column: 5, scope: !4100)
!4165 = !DILocation(line: 953, column: 32, scope: !4100)
!4166 = !DILocation(line: 953, column: 56, scope: !4100)
!4167 = !DILocation(line: 953, column: 5, scope: !4100)
!4168 = !DILocation(line: 0, scope: !2532, inlinedAt: !4169)
!4169 = distinct !DILocation(line: 954, column: 9, scope: !4109)
!4170 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4169)
!4171 = !DILocation(line: 954, column: 9, scope: !4109, atomGroup: 13, atomRank: 2)
!4172 = !DILocation(line: 954, column: 9, scope: !4109, atomGroup: 13, atomRank: 1)
!4173 = !DILocation(line: 955, column: 36, scope: !4107)
!4174 = !DILocation(line: 955, column: 212, scope: !4107, atomGroup: 14, atomRank: 2)
!4175 = !DILocation(line: 0, scope: !4107)
!4176 = !DILocation(line: 955, column: 248, scope: !4107, atomGroup: 15, atomRank: 2)
!4177 = !DILocation(line: 955, column: 282, scope: !4107)
!4178 = !DILocation(line: 955, column: 255, scope: !4107)
!4179 = !DILocation(line: 956, column: 5, scope: !4108)
!4180 = !DILocation(line: 957, column: 1, scope: !4100, atomGroup: 16, atomRank: 1)
!4181 = !DISubprogram(name: "StgBlur_SetPasses", scope: !407, file: !407, line: 727, type: !3911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4182 = !DISubprogram(name: "StgBlur_SetColor3Rgba", scope: !407, file: !407, line: 732, type: !4183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4183 = !DISubroutineType(types: !4184)
!4184 = !{null, !31, !31, !31, !31, !31}
!4185 = !DISubprogram(name: "StgBlur_SetColor0Rgba", scope: !407, file: !407, line: 729, type: !4183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4186 = !DISubprogram(name: "StgBlur_SetColor1Rgba", scope: !407, file: !407, line: 730, type: !4183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4187 = !DISubprogram(name: "StgBlur_SetColor2Rgba", scope: !407, file: !407, line: 731, type: !4183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4188 = !DISubprogram(name: "StgBlur_SetCenter", scope: !407, file: !407, line: 728, type: !4189, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4189 = !DISubroutineType(types: !4190)
!4190 = !{null, !31, !2389, !31}
!4191 = distinct !DISubprogram(name: "BtlFx_SpawnBurstReqC", scope: !407, file: !407, line: 960, type: !436, scopeLine: 960, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4192, keyInstructions: true)
!4192 = !{!4193}
!4193 = !DILocalVariable(name: "chr", arg: 1, scope: !4191, file: !407, line: 960, type: !32)
!4194 = !DILocation(line: 0, scope: !4191)
!4195 = !DILocation(line: 0, scope: !2532, inlinedAt: !4196)
!4196 = distinct !DILocation(line: 961, column: 9, scope: !4197)
!4197 = distinct !DILexicalBlock(scope: !4191, file: !407, line: 961, column: 9)
!4198 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4196)
!4199 = !DILocation(line: 961, column: 9, scope: !4197, atomGroup: 1, atomRank: 2)
!4200 = !DILocation(line: 961, column: 9, scope: !4197, atomGroup: 1, atomRank: 1)
!4201 = !DILocation(line: 962, column: 30, scope: !4202)
!4202 = distinct !DILexicalBlock(scope: !4197, file: !407, line: 961, column: 174)
!4203 = !DILocation(line: 962, column: 9, scope: !4202)
!4204 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4205)
!4205 = distinct !DILocation(line: 964, column: 9, scope: !4206)
!4206 = distinct !DILexicalBlock(scope: !4191, file: !407, line: 964, column: 9)
!4207 = !DILocation(line: 963, column: 5, scope: !4202)
!4208 = !DILocation(line: 0, scope: !2532, inlinedAt: !4205)
!4209 = !DILocation(line: 964, column: 9, scope: !4206, atomGroup: 2, atomRank: 2)
!4210 = !DILocation(line: 964, column: 9, scope: !4206, atomGroup: 2, atomRank: 1)
!4211 = !DILocation(line: 965, column: 30, scope: !4212)
!4212 = distinct !DILexicalBlock(scope: !4206, file: !407, line: 964, column: 174)
!4213 = !DILocation(line: 965, column: 9, scope: !4212)
!4214 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4215)
!4215 = distinct !DILocation(line: 967, column: 9, scope: !4216)
!4216 = distinct !DILexicalBlock(scope: !4191, file: !407, line: 967, column: 9)
!4217 = !DILocation(line: 966, column: 5, scope: !4212)
!4218 = !DILocation(line: 0, scope: !2532, inlinedAt: !4215)
!4219 = !DILocation(line: 967, column: 9, scope: !4216, atomGroup: 3, atomRank: 2)
!4220 = !DILocation(line: 967, column: 9, scope: !4216, atomGroup: 3, atomRank: 1)
!4221 = !DILocation(line: 968, column: 30, scope: !4222)
!4222 = distinct !DILexicalBlock(scope: !4216, file: !407, line: 967, column: 174)
!4223 = !DILocation(line: 968, column: 9, scope: !4222)
!4224 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4225)
!4225 = distinct !DILocation(line: 970, column: 9, scope: !4226)
!4226 = distinct !DILexicalBlock(scope: !4191, file: !407, line: 970, column: 9)
!4227 = !DILocation(line: 969, column: 5, scope: !4222)
!4228 = !DILocation(line: 0, scope: !2532, inlinedAt: !4225)
!4229 = !DILocation(line: 970, column: 9, scope: !4226, atomGroup: 4, atomRank: 2)
!4230 = !DILocation(line: 970, column: 9, scope: !4226, atomGroup: 4, atomRank: 1)
!4231 = !DILocation(line: 971, column: 30, scope: !4232)
!4232 = distinct !DILexicalBlock(scope: !4226, file: !407, line: 970, column: 174)
!4233 = !DILocation(line: 971, column: 9, scope: !4232)
!4234 = !DILocation(line: 972, column: 5, scope: !4232)
!4235 = !DILocation(line: 973, column: 1, scope: !4191, atomGroup: 5, atomRank: 1)
!4236 = !DISubprogram(name: "EftShotFx_Start", scope: !407, file: !407, line: 724, type: !3911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4237 = distinct !DISubprogram(name: "BtlFx_SpawnFastMoveFx", scope: !407, file: !407, line: 976, type: !436, scopeLine: 976, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4238, keyInstructions: true)
!4238 = !{!4239, !4240}
!4239 = !DILocalVariable(name: "chr", arg: 1, scope: !4237, file: !407, line: 976, type: !32)
!4240 = !DILocalVariable(name: "pose", scope: !4237, file: !407, line: 977, type: !87)
!4241 = !DILocation(line: 0, scope: !4237)
!4242 = !DILocation(line: 0, scope: !2532, inlinedAt: !4243)
!4243 = distinct !DILocation(line: 979, column: 9, scope: !4244)
!4244 = distinct !DILexicalBlock(scope: !4237, file: !407, line: 979, column: 9)
!4245 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4243)
!4246 = !DILocation(line: 979, column: 9, scope: !4244, atomGroup: 1, atomRank: 2)
!4247 = !DILocation(line: 979, column: 9, scope: !4244, atomGroup: 1, atomRank: 1)
!4248 = !DILocation(line: 980, column: 16, scope: !4249, atomGroup: 2, atomRank: 2)
!4249 = distinct !DILexicalBlock(scope: !4244, file: !407, line: 979, column: 174)
!4250 = !DILocation(line: 981, column: 19, scope: !4251)
!4251 = distinct !DILexicalBlock(scope: !4249, file: !407, line: 981, column: 13)
!4252 = !DILocation(line: 981, column: 25, scope: !4251, atomGroup: 3, atomRank: 2)
!4253 = !DILocation(line: 981, column: 25, scope: !4251, atomGroup: 3, atomRank: 1)
!4254 = !DILocation(line: 982, column: 36, scope: !4255)
!4255 = distinct !DILexicalBlock(scope: !4256, file: !407, line: 982, column: 17)
!4256 = distinct !DILexicalBlock(scope: !4251, file: !407, line: 981, column: 42)
!4257 = !DILocation(line: 982, column: 29, scope: !4255)
!4258 = !DILocation(line: 982, column: 17, scope: !4255)
!4259 = !DILocation(line: 982, column: 49, scope: !4255)
!4260 = !DILocation(line: 982, column: 41, scope: !4255)
!4261 = !DILocation(line: 982, column: 55, scope: !4255, atomGroup: 4, atomRank: 2)
!4262 = !DILocation(line: 982, column: 55, scope: !4255, atomGroup: 4, atomRank: 1)
!4263 = !DILocation(line: 983, column: 49, scope: !4264)
!4264 = distinct !DILexicalBlock(scope: !4255, file: !407, line: 982, column: 72)
!4265 = !DILocation(line: 983, column: 17, scope: !4264)
!4266 = !DILocation(line: 984, column: 13, scope: !4264)
!4267 = !DILocation(line: 987, column: 1, scope: !4237, atomGroup: 5, atomRank: 1)
!4268 = !DISubprogram(name: "Vec3_Length", scope: !407, file: !407, line: 685, type: !4269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4269 = !DISubroutineType(types: !4270)
!4270 = !{!53, !2389}
!4271 = !DISubprogram(name: "EftSpdLine_SpawnBodyTrails", scope: !407, file: !407, line: 708, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4272 = distinct !DISubprogram(name: "BtlFx_SpawnSpeedLines", scope: !407, file: !407, line: 996, type: !436, scopeLine: 996, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4273, keyInstructions: true)
!4273 = !{!4274, !4275, !4276, !4277, !4280}
!4274 = !DILocalVariable(name: "chr", arg: 1, scope: !4272, file: !407, line: 996, type: !32)
!4275 = !DILocalVariable(name: "angle", scope: !4272, file: !407, line: 997, type: !53)
!4276 = !DILocalVariable(name: "eps", scope: !4272, file: !407, line: 998, type: !53)
!4277 = !DILocalVariable(name: "arg", scope: !4278, file: !407, line: 1001, type: !212)
!4278 = distinct !DILexicalBlock(scope: !4279, file: !407, line: 1000, column: 175)
!4279 = distinct !DILexicalBlock(scope: !4272, file: !407, line: 1000, column: 9)
!4280 = !DILocalVariable(name: "d", scope: !4278, file: !407, line: 1003, type: !19)
!4281 = distinct !DIAssignID()
!4282 = !DILocation(line: 0, scope: !4278)
!4283 = distinct !DIAssignID()
!4284 = !DILocation(line: 0, scope: !4272)
!4285 = !DILocation(line: 0, scope: !2532, inlinedAt: !4286)
!4286 = distinct !DILocation(line: 1000, column: 9, scope: !4279)
!4287 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4286)
!4288 = !DILocation(line: 1000, column: 9, scope: !4279, atomGroup: 1, atomRank: 2)
!4289 = !DILocation(line: 1000, column: 9, scope: !4279, atomGroup: 1, atomRank: 1)
!4290 = !DILocation(line: 1002, column: 41, scope: !4278)
!4291 = !DILocation(line: 1002, column: 41, scope: !4278, atomGroup: 2, atomRank: 2)
!4292 = distinct !DIAssignID()
!4293 = !DILocation(line: 1003, column: 9, scope: !4278)
!4294 = !DILocation(line: 1005, column: 9, scope: !4278)
!4295 = !DILocation(line: 1008, column: 31, scope: !4296)
!4296 = distinct !DILexicalBlock(scope: !4278, file: !407, line: 1008, column: 13)
!4297 = !DILocation(line: 1008, column: 13, scope: !4296)
!4298 = !DILocation(line: 1008, column: 34, scope: !4296, atomGroup: 5, atomRank: 2)
!4299 = !DILocation(line: 0, scope: !4296)
!4300 = !DILocation(line: 1008, column: 40, scope: !4296, atomGroup: 5, atomRank: 1)
!4301 = !DILocation(line: 1009, column: 39, scope: !4302)
!4302 = distinct !DILexicalBlock(scope: !4296, file: !407, line: 1008, column: 71)
!4303 = !DILocation(line: 1009, column: 68, scope: !4302)
!4304 = !DILocation(line: 1009, column: 61, scope: !4302)
!4305 = !DILocation(line: 1009, column: 21, scope: !4302, atomGroup: 7, atomRank: 2)
!4306 = !DILocation(line: 1011, column: 21, scope: !4278)
!4307 = !DILocation(line: 1010, column: 9, scope: !4302)
!4308 = !DILocation(line: 1011, column: 44, scope: !4278)
!4309 = !DILocation(line: 1011, column: 60, scope: !4278)
!4310 = !DILocation(line: 1011, column: 76, scope: !4278, atomGroup: 8, atomRank: 2)
!4311 = !DILocation(line: 1012, column: 40, scope: !4278)
!4312 = !DILocation(line: 1012, column: 56, scope: !4278)
!4313 = !DILocation(line: 1012, column: 38, scope: !4278, atomGroup: 9, atomRank: 2)
!4314 = !DILocation(line: 1013, column: 23, scope: !4315, atomGroup: 10, atomRank: 2)
!4315 = distinct !DILexicalBlock(scope: !4278, file: !407, line: 1013, column: 13)
!4316 = !DILocation(line: 1013, column: 23, scope: !4315, atomGroup: 10, atomRank: 1)
!4317 = !DILocation(line: 1016, column: 9, scope: !4278)
!4318 = !DILocation(line: 1017, column: 5, scope: !4279)
!4319 = !DILocation(line: 1017, column: 5, scope: !4278)
!4320 = !DILocation(line: 1018, column: 1, scope: !4272, atomGroup: 12, atomRank: 1)
!4321 = !DISubprogram(name: "BtlOpp_GetDelta", scope: !407, file: !407, line: 697, type: !4322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4322 = !DISubroutineType(types: !4323)
!4323 = !{null, !32, !2389}
!4324 = !DISubprogram(name: "Port_atan2f", scope: !407, file: !407, line: 683, type: !4325, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4325 = !DISubroutineType(types: !4326)
!4326 = !{!24, !53, !53}
!4327 = !DISubprogram(name: "EftRay_CreateByValue", scope: !407, file: !407, line: 719, type: !4328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4328 = !DISubroutineType(types: !4329)
!4329 = !{null, !212}
!4330 = distinct !DISubprogram(name: "BtlFx_SpawnReq18", scope: !407, file: !407, line: 1145, type: !436, scopeLine: 1145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4331, keyInstructions: true)
!4331 = !{!4332, !4333}
!4332 = !DILocalVariable(name: "chr", arg: 1, scope: !4330, file: !407, line: 1145, type: !32)
!4333 = !DILocalVariable(name: "pos", scope: !4330, file: !407, line: 1146, type: !19)
!4334 = distinct !DIAssignID()
!4335 = !DILocation(line: 0, scope: !4330)
!4336 = !DILocation(line: 1146, column: 5, scope: !4330)
!4337 = !DILocation(line: 0, scope: !2532, inlinedAt: !4338)
!4338 = distinct !DILocation(line: 1148, column: 9, scope: !4339)
!4339 = distinct !DILexicalBlock(scope: !4330, file: !407, line: 1148, column: 9)
!4340 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4338)
!4341 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !4338, atomGroup: 3, atomRank: 2)
!4342 = !DILocation(line: 1148, column: 9, scope: !4339, atomGroup: 1, atomRank: 2)
!4343 = !DILocation(line: 1148, column: 9, scope: !4339, atomGroup: 1, atomRank: 1)
!4344 = !DILocation(line: 1149, column: 36, scope: !4345)
!4345 = distinct !DILexicalBlock(scope: !4339, file: !407, line: 1148, column: 175)
!4346 = !DILocation(line: 1149, column: 9, scope: !4345)
!4347 = !DILocation(line: 1150, column: 30, scope: !4345)
!4348 = !DILocation(line: 1150, column: 37, scope: !4345)
!4349 = !DILocation(line: 1150, column: 9, scope: !4345)
!4350 = !DILocation(line: 1151, column: 5, scope: !4345)
!4351 = !DILocation(line: 1152, column: 1, scope: !4330)
!4352 = !DILocation(line: 1152, column: 1, scope: !4330, atomGroup: 2, atomRank: 1)
!4353 = !DISubprogram(name: "EftRay_StartHit", scope: !407, file: !407, line: 1074, type: !4354, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4354 = !DISubroutineType(types: !4355)
!4355 = !{null, !31, !19, !31, !31, !31, !53}
!4356 = distinct !DIAssignID()
!4357 = !DILocation(line: 0, scope: !435)
!4358 = distinct !DIAssignID()
!4359 = distinct !DIAssignID()
!4360 = !DILocation(line: 1170, column: 5, scope: !435)
!4361 = !DILocation(line: 1171, column: 5, scope: !435)
!4362 = !DILocation(line: 1172, column: 5, scope: !435)
!4363 = !DILocation(line: 1175, column: 9, scope: !4364)
!4364 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1175, column: 9)
!4365 = !DILocation(line: 1175, column: 185, scope: !4364)
!4366 = !DILocation(line: 1175, column: 191, scope: !4364)
!4367 = !DILocation(line: 1175, column: 191, scope: !4364, atomGroup: 1, atomRank: 2)
!4368 = !DILocation(line: 1175, column: 191, scope: !4364, atomGroup: 1, atomRank: 1)
!4369 = !DILocation(line: 0, scope: !2517, inlinedAt: !4370)
!4370 = distinct !DILocation(line: 1176, column: 9, scope: !4371)
!4371 = distinct !DILexicalBlock(scope: !4364, file: !407, line: 1175, column: 205)
!4372 = !DILocation(line: 191, column: 5, scope: !2517, inlinedAt: !4370)
!4373 = !DILocation(line: 191, column: 25, scope: !2517, inlinedAt: !4370)
!4374 = !DILocation(line: 191, column: 25, scope: !2517, inlinedAt: !4370, atomGroup: 2, atomRank: 2)
!4375 = !DILocation(line: 191, column: 25, scope: !2517, inlinedAt: !4370, atomGroup: 2, atomRank: 1)
!4376 = !DILocation(line: 0, scope: !2517, inlinedAt: !4377)
!4377 = distinct !DILocation(line: 1177, column: 9, scope: !4371)
!4378 = !DILocation(line: 191, column: 5, scope: !2517, inlinedAt: !4377)
!4379 = !DILocation(line: 191, column: 25, scope: !2517, inlinedAt: !4377)
!4380 = !DILocation(line: 0, scope: !2517, inlinedAt: !4381)
!4381 = distinct !DILocation(line: 1178, column: 9, scope: !4371)
!4382 = !DILocation(line: 0, scope: !2517, inlinedAt: !4383)
!4383 = distinct !DILocation(line: 1179, column: 9, scope: !4371)
!4384 = !DILocation(line: 0, scope: !2517, inlinedAt: !4385)
!4385 = distinct !DILocation(line: 1180, column: 9, scope: !4371)
!4386 = !DILocation(line: 0, scope: !2517, inlinedAt: !4387)
!4387 = distinct !DILocation(line: 1181, column: 9, scope: !4371)
!4388 = !DILocation(line: 0, scope: !2517, inlinedAt: !4389)
!4389 = distinct !DILocation(line: 1182, column: 9, scope: !4371)
!4390 = !DILocation(line: 0, scope: !2517, inlinedAt: !4391)
!4391 = distinct !DILocation(line: 1183, column: 9, scope: !4371)
!4392 = !DILocation(line: 191, column: 25, scope: !2517, inlinedAt: !4391, atomGroup: 2, atomRank: 2)
!4393 = !DILocation(line: 191, column: 25, scope: !2517, inlinedAt: !4391, atomGroup: 2, atomRank: 1)
!4394 = !DILocation(line: 1184, column: 5, scope: !4371)
!4395 = !DILocation(line: 1187, column: 31, scope: !445, atomGroup: 2, atomRank: 2)
!4396 = !DILocation(line: 0, scope: !445)
!4397 = !DILocation(line: 1187, column: 214, scope: !445)
!4398 = !DILocation(line: 1187, column: 214, scope: !445, atomGroup: 4, atomRank: 2)
!4399 = !DILocation(line: 1187, column: 244, scope: !445, atomGroup: 4, atomRank: 1)
!4400 = !DILocation(line: 1187, column: 255, scope: !445)
!4401 = !DILocation(line: 1187, column: 258, scope: !445)
!4402 = !DILocation(line: 1187, column: 256, scope: !445)
!4403 = !DILocation(line: 1188, column: 75, scope: !449)
!4404 = !DILocation(line: 1188, column: 48, scope: !449, atomGroup: 6, atomRank: 2)
!4405 = !DILocation(line: 0, scope: !449)
!4406 = !DILocation(line: 1188, column: 132, scope: !449)
!4407 = !DILocation(line: 1188, column: 107, scope: !449, atomGroup: 7, atomRank: 2)
!4408 = !DILocation(line: 1188, column: 141, scope: !449, atomGroup: 5, atomRank: 2)
!4409 = !DILocation(line: 1190, column: 46, scope: !452)
!4410 = !DILocation(line: 1190, column: 21, scope: !452)
!4411 = !DILocation(line: 1190, column: 21, scope: !452, atomGroup: 9, atomRank: 2)
!4412 = !DILocation(line: 1190, column: 52, scope: !452, atomGroup: 9, atomRank: 1)
!4413 = !DILocation(line: 1190, column: 75, scope: !452)
!4414 = !DILocation(line: 1190, column: 55, scope: !452)
!4415 = !DILocation(line: 1190, column: 55, scope: !452, atomGroup: 10, atomRank: 2)
!4416 = !DILocation(line: 1190, column: 82, scope: !452, atomGroup: 10, atomRank: 1)
!4417 = !DILocation(line: 1190, column: 110, scope: !452)
!4418 = !DILocation(line: 1190, column: 84, scope: !452)
!4419 = !DILocation(line: 1190, column: 117, scope: !452, atomGroup: 11, atomRank: 2)
!4420 = !DILocation(line: 1190, column: 119, scope: !452, atomGroup: 11, atomRank: 1)
!4421 = !DILocation(line: 1190, column: 121, scope: !452)
!4422 = !DILocation(line: 1190, column: 181, scope: !452)
!4423 = !DILocation(line: 1190, column: 119, scope: !452, atomGroup: 8, atomRank: 2)
!4424 = !DILocation(line: 0, scope: !452)
!4425 = !DILocation(line: 0, scope: !454)
!4426 = !DILocation(line: 1191, column: 67, scope: !454, atomGroup: 13, atomRank: 2)
!4427 = !DILocation(line: 1191, column: 253, scope: !454)
!4428 = !DILocation(line: 1191, column: 275, scope: !454, atomGroup: 15, atomRank: 2)
!4429 = !DILocation(line: 1191, column: 281, scope: !454, atomGroup: 15, atomRank: 1)
!4430 = !DILocation(line: 0, scope: !2532, inlinedAt: !4431)
!4431 = distinct !DILocation(line: 1191, column: 283, scope: !454)
!4432 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !4431)
!4433 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4431)
!4434 = !DILocation(line: 198, column: 41, scope: !2532, inlinedAt: !4431, atomGroup: 3, atomRank: 2)
!4435 = !DILocation(line: 1191, column: 505, scope: !454, atomGroup: 17, atomRank: 2)
!4436 = !DILocation(line: 1191, column: 514, scope: !454)
!4437 = !DILocation(line: 1193, column: 13, scope: !445)
!4438 = !DILocation(line: 1193, column: 35, scope: !445, atomGroup: 19, atomRank: 2)
!4439 = !DILocation(line: 1193, column: 41, scope: !445, atomGroup: 19, atomRank: 1)
!4440 = !DILocation(line: 0, scope: !2532, inlinedAt: !4441)
!4441 = distinct !DILocation(line: 1193, column: 43, scope: !445)
!4442 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !4441)
!4443 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4441)
!4444 = !DILocation(line: 1193, column: 43, scope: !445, atomGroup: 20, atomRank: 2)
!4445 = !DILocation(line: 1193, column: 203, scope: !445, atomGroup: 20, atomRank: 1)
!4446 = !DILocation(line: 1193, column: 205, scope: !445)
!4447 = !DILocation(line: 1193, column: 205, scope: !445, atomGroup: 21, atomRank: 2)
!4448 = !DILocation(line: 1193, column: 367, scope: !445, atomGroup: 21, atomRank: 1)
!4449 = !DILocation(line: 1193, column: 401, scope: !445)
!4450 = !DILocation(line: 1193, column: 376, scope: !445)
!4451 = !DILocation(line: 1193, column: 376, scope: !445, atomGroup: 23, atomRank: 2)
!4452 = !DILocation(line: 1193, column: 407, scope: !445, atomGroup: 23, atomRank: 1)
!4453 = !DILocation(line: 1193, column: 430, scope: !445)
!4454 = !DILocation(line: 1193, column: 410, scope: !445)
!4455 = !DILocation(line: 1193, column: 410, scope: !445, atomGroup: 24, atomRank: 2)
!4456 = !DILocation(line: 1193, column: 437, scope: !445, atomGroup: 24, atomRank: 1)
!4457 = !DILocation(line: 1193, column: 465, scope: !445)
!4458 = !DILocation(line: 1193, column: 439, scope: !445)
!4459 = !DILocation(line: 1193, column: 437, scope: !445, atomGroup: 18, atomRank: 2)
!4460 = !DILocation(line: 1196, column: 10, scope: !462)
!4461 = !DILocation(line: 1196, column: 44, scope: !462, atomGroup: 25, atomRank: 2)
!4462 = !DILocation(line: 1196, column: 46, scope: !462, atomGroup: 25, atomRank: 1)
!4463 = !DILocation(line: 1196, column: 48, scope: !462)
!4464 = !DILocation(line: 1196, column: 70, scope: !462, atomGroup: 26, atomRank: 2)
!4465 = !DILocation(line: 1196, column: 76, scope: !462, atomGroup: 26, atomRank: 1)
!4466 = !DILocation(line: 0, scope: !2532, inlinedAt: !4467)
!4467 = distinct !DILocation(line: 1196, column: 78, scope: !462)
!4468 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !4467)
!4469 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4467)
!4470 = !DILocation(line: 1196, column: 78, scope: !462, atomGroup: 27, atomRank: 2)
!4471 = !DILocation(line: 1196, column: 238, scope: !462, atomGroup: 27, atomRank: 1)
!4472 = !DILocation(line: 1196, column: 245, scope: !462)
!4473 = !DILocation(line: 1196, column: 254, scope: !462, atomGroup: 28, atomRank: 1)
!4474 = !DILocation(line: 1196, column: 272, scope: !462)
!4475 = !DILocation(line: 1196, column: 289, scope: !462)
!4476 = !DILocation(line: 1196, column: 289, scope: !462, atomGroup: 30, atomRank: 2)
!4477 = !DILocation(line: 1196, column: 289, scope: !462, atomGroup: 30, atomRank: 1)
!4478 = !DILocation(line: 1196, column: 291, scope: !462, atomGroup: 31, atomRank: 2)
!4479 = !DILocation(line: 1196, column: 270, scope: !462, atomGroup: 31, atomRank: 1)
!4480 = !DILocation(line: 1197, column: 17, scope: !461)
!4481 = !DILocation(line: 1197, column: 186, scope: !461)
!4482 = !DILocation(line: 1197, column: 184, scope: !461)
!4483 = !DILocation(line: 1197, column: 221, scope: !461)
!4484 = !DILocation(line: 1197, column: 196, scope: !461)
!4485 = !DILocation(line: 1197, column: 194, scope: !461)
!4486 = !DILocation(line: 1197, column: 254, scope: !461)
!4487 = !DILocation(line: 1197, column: 234, scope: !461)
!4488 = !DILocation(line: 1197, column: 232, scope: !461)
!4489 = !DILocation(line: 1197, column: 294, scope: !461)
!4490 = !DILocation(line: 1197, column: 268, scope: !461)
!4491 = !DILocation(line: 1197, column: 266, scope: !461, atomGroup: 32, atomRank: 2)
!4492 = !DILocation(line: 0, scope: !461)
!4493 = !DILocation(line: 1198, column: 70, scope: !461)
!4494 = !DILocation(line: 1198, column: 99, scope: !461)
!4495 = !DILocation(line: 1198, column: 100, scope: !461)
!4496 = !DILocation(line: 1198, column: 84, scope: !461)
!4497 = !DILocation(line: 1198, column: 8, scope: !461)
!4498 = !DILocation(line: 1198, column: 107, scope: !461)
!4499 = !DILocation(line: 0, scope: !465)
!4500 = !DILocation(line: 1199, column: 63, scope: !465, atomGroup: 34, atomRank: 2)
!4501 = !DILocation(line: 1199, column: 132, scope: !465)
!4502 = !DILocation(line: 1199, column: 106, scope: !465, atomGroup: 35, atomRank: 2)
!4503 = !DILocation(line: 1199, column: 196, scope: !465, atomGroup: 37, atomRank: 2)
!4504 = !DILocation(line: 1199, column: 231, scope: !465, atomGroup: 38, atomRank: 2)
!4505 = !DILocation(line: 1199, column: 267, scope: !465, atomGroup: 39, atomRank: 2)
!4506 = !DILocation(line: 1199, column: 308, scope: !465)
!4507 = !DILocation(line: 1199, column: 317, scope: !465)
!4508 = !DILocation(line: 1199, column: 276, scope: !465)
!4509 = !DILocation(line: 0, scope: !2558, inlinedAt: !4510)
!4510 = distinct !DILocation(line: 1202, column: 9, scope: !4511)
!4511 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1202, column: 9)
!4512 = !DILocation(line: 0, scope: !2532, inlinedAt: !4513)
!4513 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4510)
!4514 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4513)
!4515 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4510, atomGroup: 2, atomRank: 2)
!4516 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4510, atomGroup: 2, atomRank: 1)
!4517 = !DILocation(line: 0, scope: !2546, inlinedAt: !4518)
!4518 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !4510)
!4519 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4518)
!4520 = !DILocation(line: 205, column: 45, scope: !2546, inlinedAt: !4518, atomGroup: 3, atomRank: 2)
!4521 = !DILocation(line: 1202, column: 9, scope: !4511, atomGroup: 40, atomRank: 2)
!4522 = !DILocation(line: 1202, column: 9, scope: !4511, atomGroup: 40, atomRank: 1)
!4523 = !DILocation(line: 1203, column: 34, scope: !4524)
!4524 = distinct !DILexicalBlock(scope: !4511, file: !407, line: 1202, column: 177)
!4525 = !DILocation(line: 1203, column: 9, scope: !4524)
!4526 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4527)
!4527 = distinct !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4528)
!4528 = distinct !DILocation(line: 1205, column: 9, scope: !4529)
!4529 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1205, column: 9)
!4530 = !DILocation(line: 1204, column: 5, scope: !4524)
!4531 = !DILocation(line: 0, scope: !2582, inlinedAt: !4528)
!4532 = !DILocation(line: 0, scope: !2532, inlinedAt: !4527)
!4533 = !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4528, atomGroup: 2, atomRank: 2)
!4534 = !DILocation(line: 222, column: 9, scope: !2590, inlinedAt: !4528, atomGroup: 2, atomRank: 1)
!4535 = !DILocation(line: 0, scope: !2546, inlinedAt: !4536)
!4536 = distinct !DILocation(line: 223, column: 13, scope: !2599, inlinedAt: !4528)
!4537 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4536)
!4538 = !DILocation(line: 205, column: 45, scope: !2546, inlinedAt: !4536, atomGroup: 3, atomRank: 2)
!4539 = !DILocation(line: 1205, column: 9, scope: !4529, atomGroup: 41, atomRank: 2)
!4540 = !DILocation(line: 1205, column: 9, scope: !4529, atomGroup: 41, atomRank: 1)
!4541 = !DILocation(line: 1206, column: 34, scope: !4542)
!4542 = distinct !DILexicalBlock(scope: !4529, file: !407, line: 1205, column: 181)
!4543 = !DILocation(line: 1206, column: 9, scope: !4542)
!4544 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4545)
!4545 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4546)
!4546 = distinct !DILocation(line: 1208, column: 9, scope: !4547)
!4547 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1208, column: 9)
!4548 = !DILocation(line: 1207, column: 5, scope: !4542)
!4549 = !DILocation(line: 0, scope: !2558, inlinedAt: !4546)
!4550 = !DILocation(line: 0, scope: !2532, inlinedAt: !4545)
!4551 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4546, atomGroup: 2, atomRank: 2)
!4552 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4546, atomGroup: 2, atomRank: 1)
!4553 = !DILocation(line: 0, scope: !2546, inlinedAt: !4554)
!4554 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !4546)
!4555 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4554)
!4556 = !DILocation(line: 1208, column: 9, scope: !4547, atomGroup: 42, atomRank: 2)
!4557 = !DILocation(line: 1208, column: 9, scope: !4547, atomGroup: 42, atomRank: 1)
!4558 = !DILocation(line: 1209, column: 33, scope: !4559)
!4559 = distinct !DILexicalBlock(scope: !4547, file: !407, line: 1208, column: 177)
!4560 = !DILocation(line: 1209, column: 9, scope: !4559)
!4561 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4562)
!4562 = distinct !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4563)
!4563 = distinct !DILocation(line: 1211, column: 9, scope: !4564)
!4564 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1211, column: 9)
!4565 = !DILocation(line: 1210, column: 5, scope: !4559)
!4566 = !DILocation(line: 0, scope: !2582, inlinedAt: !4563)
!4567 = !DILocation(line: 0, scope: !2532, inlinedAt: !4562)
!4568 = !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4563, atomGroup: 2, atomRank: 2)
!4569 = !DILocation(line: 222, column: 9, scope: !2590, inlinedAt: !4563, atomGroup: 2, atomRank: 1)
!4570 = !DILocation(line: 0, scope: !2546, inlinedAt: !4571)
!4571 = distinct !DILocation(line: 223, column: 13, scope: !2599, inlinedAt: !4563)
!4572 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4571)
!4573 = !DILocation(line: 1211, column: 9, scope: !4564, atomGroup: 43, atomRank: 2)
!4574 = !DILocation(line: 1211, column: 9, scope: !4564, atomGroup: 43, atomRank: 1)
!4575 = !DILocation(line: 1212, column: 33, scope: !4576)
!4576 = distinct !DILexicalBlock(scope: !4564, file: !407, line: 1211, column: 181)
!4577 = !DILocation(line: 1212, column: 9, scope: !4576)
!4578 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4579)
!4579 = distinct !DILocation(line: 1214, column: 9, scope: !4580)
!4580 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1214, column: 9)
!4581 = !DILocation(line: 1213, column: 5, scope: !4576)
!4582 = !DILocation(line: 0, scope: !2532, inlinedAt: !4579)
!4583 = !DILocation(line: 1214, column: 9, scope: !4580, atomGroup: 44, atomRank: 2)
!4584 = !DILocation(line: 1214, column: 9, scope: !4580, atomGroup: 44, atomRank: 1)
!4585 = !DILocation(line: 1215, column: 36, scope: !4586)
!4586 = distinct !DILexicalBlock(scope: !4580, file: !407, line: 1214, column: 175)
!4587 = !DILocation(line: 1215, column: 9, scope: !4586)
!4588 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4589)
!4589 = distinct !DILocation(line: 1217, column: 9, scope: !477)
!4590 = !DILocation(line: 1216, column: 5, scope: !4586)
!4591 = !DILocation(line: 0, scope: !2532, inlinedAt: !4589)
!4592 = !DILocation(line: 1217, column: 9, scope: !477, atomGroup: 45, atomRank: 2)
!4593 = !DILocation(line: 1217, column: 9, scope: !477, atomGroup: 45, atomRank: 1)
!4594 = !DILocation(line: 1218, column: 15, scope: !476, atomGroup: 46, atomRank: 1)
!4595 = distinct !DIAssignID()
!4596 = !DILocation(line: 1220, column: 13, scope: !4597)
!4597 = distinct !DILexicalBlock(scope: !476, file: !407, line: 1220, column: 13)
!4598 = !DILocation(line: 1220, column: 13, scope: !4597, atomGroup: 48, atomRank: 2)
!4599 = !DILocation(line: 1220, column: 13, scope: !4597, atomGroup: 48, atomRank: 1)
!4600 = !DILocation(line: 1221, column: 17, scope: !4601)
!4601 = distinct !DILexicalBlock(scope: !4602, file: !407, line: 1221, column: 17)
!4602 = distinct !DILexicalBlock(scope: !4597, file: !407, line: 1220, column: 45)
!4603 = !DILocation(line: 1221, column: 199, scope: !4601)
!4604 = !DILocation(line: 1221, column: 203, scope: !4601)
!4605 = !DILocation(line: 1221, column: 201, scope: !4601, atomGroup: 49, atomRank: 2)
!4606 = !DILocation(line: 1221, column: 201, scope: !4601, atomGroup: 49, atomRank: 1)
!4607 = !DILocation(line: 1226, column: 40, scope: !4608)
!4608 = distinct !DILexicalBlock(scope: !475, file: !407, line: 1225, column: 20)
!4609 = !DILocation(line: 1226, column: 13, scope: !4608)
!4610 = !DILocation(line: 1227, column: 9, scope: !4608)
!4611 = !DILocation(line: 0, scope: !473)
!4612 = !DILocation(line: 1228, column: 79, scope: !473)
!4613 = !DILocation(line: 1228, column: 255, scope: !473, atomGroup: 53, atomRank: 2)
!4614 = !DILocation(line: 1228, column: 287, scope: !473)
!4615 = !DILocation(line: 1228, column: 463, scope: !473, atomGroup: 54, atomRank: 2)
!4616 = !DILocation(line: 1228, column: 499, scope: !473, atomGroup: 55, atomRank: 2)
!4617 = !DILocation(line: 1228, column: 540, scope: !473)
!4618 = !DILocation(line: 1228, column: 549, scope: !473)
!4619 = !DILocation(line: 1228, column: 507, scope: !473)
!4620 = !DILocation(line: 0, scope: !2532, inlinedAt: !4621)
!4621 = distinct !DILocation(line: 1231, column: 9, scope: !4622)
!4622 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1231, column: 9)
!4623 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4621)
!4624 = !DILocation(line: 1231, column: 9, scope: !4622, atomGroup: 56, atomRank: 2)
!4625 = !DILocation(line: 1231, column: 9, scope: !4622, atomGroup: 56, atomRank: 1)
!4626 = !DILocation(line: 1232, column: 30, scope: !4627)
!4627 = distinct !DILexicalBlock(scope: !4622, file: !407, line: 1231, column: 175)
!4628 = !DILocation(line: 1232, column: 9, scope: !4627)
!4629 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4630)
!4630 = distinct !DILocation(line: 1234, column: 9, scope: !4631)
!4631 = distinct !DILexicalBlock(scope: !435, file: !407, line: 1234, column: 9)
!4632 = !DILocation(line: 1233, column: 5, scope: !4627)
!4633 = !DILocation(line: 0, scope: !2532, inlinedAt: !4630)
!4634 = !DILocation(line: 1234, column: 9, scope: !4631, atomGroup: 57, atomRank: 2)
!4635 = !DILocation(line: 1234, column: 9, scope: !4631, atomGroup: 57, atomRank: 1)
!4636 = !DILocation(line: 1235, column: 36, scope: !4637)
!4637 = distinct !DILexicalBlock(scope: !4631, file: !407, line: 1234, column: 175)
!4638 = !DILocation(line: 1235, column: 9, scope: !4637)
!4639 = !DILocation(line: 1236, column: 15, scope: !4637)
!4640 = !DILocation(line: 1236, column: 197, scope: !4637)
!4641 = !DILocation(line: 1236, column: 197, scope: !4637, atomGroup: 58, atomRank: 2)
!4642 = !DILocation(line: 1236, column: 11, scope: !4637)
!4643 = !DILocation(line: 1236, column: 13, scope: !4637, atomGroup: 58, atomRank: 1)
!4644 = distinct !DIAssignID()
!4645 = !DILocation(line: 1237, column: 36, scope: !4637)
!4646 = !DILocation(line: 1237, column: 9, scope: !4637)
!4647 = !DILocation(line: 1238, column: 15, scope: !4637)
!4648 = !DILocation(line: 1238, column: 197, scope: !4637)
!4649 = !DILocation(line: 1238, column: 197, scope: !4637, atomGroup: 59, atomRank: 2)
!4650 = !DILocation(line: 1238, column: 11, scope: !4637)
!4651 = !DILocation(line: 1238, column: 13, scope: !4637, atomGroup: 59, atomRank: 1)
!4652 = distinct !DIAssignID()
!4653 = !DILocation(line: 1239, column: 26, scope: !4637)
!4654 = !DILocalVariable(name: "objId", arg: 1, scope: !4655, file: !407, line: 1165, type: !31)
!4655 = distinct !DISubprogram(name: "Fx_FootDust", scope: !407, file: !407, line: 1165, type: !4656, scopeLine: 1165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4658, keyInstructions: true)
!4656 = !DISubroutineType(types: !4657)
!4657 = !{null, !31, !2389, !53}
!4658 = !{!4654, !4659, !4660}
!4659 = !DILocalVariable(name: "pos", arg: 2, scope: !4655, file: !407, line: 1165, type: !2389)
!4660 = !DILocalVariable(name: "scale", arg: 3, scope: !4655, file: !407, line: 1165, type: !53)
!4661 = !DILocation(line: 0, scope: !4655, inlinedAt: !4662)
!4662 = distinct !DILocation(line: 1239, column: 9, scope: !4637)
!4663 = !DILocation(line: 1166, column: 5, scope: !4655, inlinedAt: !4662)
!4664 = !DILocation(line: 1240, column: 26, scope: !4637)
!4665 = !DILocation(line: 0, scope: !4655, inlinedAt: !4666)
!4666 = distinct !DILocation(line: 1240, column: 9, scope: !4637)
!4667 = !DILocation(line: 1166, column: 5, scope: !4655, inlinedAt: !4666)
!4668 = !DILocation(line: 1241, column: 5, scope: !4637)
!4669 = !DILocation(line: 1242, column: 1, scope: !435)
!4670 = !DILocation(line: 1242, column: 1, scope: !435, atomGroup: 60, atomRank: 1)
!4671 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !407, file: !407, line: 1050, type: !4672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4672 = !DISubroutineType(types: !4673)
!4673 = !{!31, !4674}
!4674 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!4675 = !DISubprogram(name: "BtlCharApi_GetCostume", scope: !407, file: !407, line: 1186, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4676 = !DISubprogram(name: "Port_CharaPowerValue", scope: !407, file: !407, line: 1186, type: !4677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4677 = !DISubroutineType(types: !4678)
!4678 = !{!13, !12, !12}
!4679 = !DISubprogram(name: "BtlCharApi_IsHidden", scope: !407, file: !407, line: 1186, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4680 = !DISubprogram(name: "Port_StoryHeld", scope: !407, file: !407, line: 1186, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4681 = !DISubprogram(name: "Port_SequencePartner", scope: !407, file: !407, line: 1186, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4682 = !DISubprogram(name: "BtlMember_GetHealthRatio", scope: !236, file: !236, line: 223, type: !3295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4683 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !407, file: !407, line: 1186, type: !4684, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4684 = !DISubroutineType(types: !4685)
!4685 = !{!12, !403}
!4686 = !DISubprogram(name: "Port_GroundChargeAtmosphereTouch", scope: !407, file: !407, line: 1189, type: !4687, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4687 = !DISubroutineType(types: !4688)
!4688 = !{null, !12, !13, !12, !12, !12}
!4689 = !DISubprogram(name: "Port_Setting", scope: !407, file: !407, line: 1195, type: !4690, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4690 = !DISubroutineType(types: !4691)
!4691 = !{!12, !692, !12}
!4692 = !DISubprogram(name: "Port_GroundTrace", scope: !407, file: !407, line: 1195, type: !2335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4693 = !DISubprogram(name: "Battle_GetStage", scope: !407, file: !407, line: 1186, type: !3927, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4694 = !DISubprogram(name: "Port_GroundChargeTouch", scope: !407, file: !407, line: 1186, type: !4695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4695 = !DISubroutineType(types: !4696)
!4696 = !{null, !12, !403, !403, !12, !24, !12, !13}
!4697 = !DISubprogram(name: "EftGndDust_SetSlide", scope: !407, file: !407, line: 1080, type: !4698, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4698 = !DISubroutineType(types: !4699)
!4699 = !{null, !31, !31, !53}
!4700 = !DISubprogram(name: "EftGndDust_SetDash", scope: !407, file: !407, line: 1081, type: !4698, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4701 = !DISubprogram(name: "EftGndDust_SpawnBurst", scope: !407, file: !407, line: 1082, type: !4702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4702 = !DISubroutineType(types: !4703)
!4703 = !{null, !31, !53, !53}
!4704 = !DISubprogram(name: "EftGndDust_SpawnLanding", scope: !407, file: !407, line: 1083, type: !4705, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4705 = !DISubroutineType(types: !4706)
!4706 = !{null, !31, !2389, !2389, !53}
!4707 = !DISubprogram(name: "EftGndDust_Stub", scope: !407, file: !407, line: 1084, type: !3923, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4708 = distinct !DISubprogram(name: "BtlFx_UpdateWaterFx", scope: !407, file: !407, line: 1245, type: !436, scopeLine: 1245, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4709, keyInstructions: true)
!4709 = !{!4710, !4711, !4712, !4713, !4714, !4722, !4723}
!4710 = !DILocalVariable(name: "chr", arg: 1, scope: !4708, file: !407, line: 1245, type: !32)
!4711 = !DILocalVariable(name: "pos", scope: !4708, file: !407, line: 1246, type: !19)
!4712 = !DILocalVariable(name: "water", scope: !4708, file: !407, line: 1247, type: !53)
!4713 = !DILocalVariable(name: "pose", scope: !4708, file: !407, line: 1248, type: !87)
!4714 = !DILocalVariable(name: "__r2l41", scope: !4715, file: !407, line: 1257, type: !24)
!4715 = distinct !DILexicalBlock(scope: !4716, file: !407, line: 1257, column: 18)
!4716 = distinct !DILexicalBlock(scope: !4717, file: !407, line: 1252, column: 49)
!4717 = distinct !DILexicalBlock(scope: !4718, file: !407, line: 1252, column: 17)
!4718 = distinct !DILexicalBlock(scope: !4719, file: !407, line: 1251, column: 180)
!4719 = distinct !DILexicalBlock(scope: !4720, file: !407, line: 1251, column: 13)
!4720 = distinct !DILexicalBlock(scope: !4721, file: !407, line: 1250, column: 210)
!4721 = distinct !DILexicalBlock(scope: !4708, file: !407, line: 1250, column: 9)
!4722 = !DILocalVariable(name: "__r2l42", scope: !4715, file: !407, line: 1257, type: !19)
!4723 = !DILocalVariable(name: "__r2l43", scope: !4715, file: !407, line: 1257, type: !31)
!4724 = distinct !DIAssignID()
!4725 = !DILocation(line: 0, scope: !4708)
!4726 = !DILocation(line: 1247, column: 5, scope: !4708)
!4727 = !DILocation(line: 1248, column: 36, scope: !4708, atomGroup: 1, atomRank: 2)
!4728 = !DILocation(line: 1250, column: 9, scope: !4721)
!4729 = !DILocation(line: 1250, column: 177, scope: !4721)
!4730 = !DILocation(line: 1250, column: 174, scope: !4721, atomGroup: 2, atomRank: 2)
!4731 = !DILocation(line: 1250, column: 174, scope: !4721, atomGroup: 2, atomRank: 1)
!4732 = !DILocation(line: 1251, column: 14, scope: !4719)
!4733 = !DILocation(line: 1251, column: 14, scope: !4719, atomGroup: 3, atomRank: 2)
!4734 = !DILocation(line: 1251, column: 13, scope: !4719, atomGroup: 3, atomRank: 1)
!4735 = !DILocation(line: 1252, column: 17, scope: !4717)
!4736 = !DILocation(line: 1252, column: 17, scope: !4717, atomGroup: 4, atomRank: 2)
!4737 = !DILocation(line: 1252, column: 17, scope: !4717, atomGroup: 4, atomRank: 1)
!4738 = !DILocation(line: 1253, column: 35, scope: !4716, atomGroup: 5, atomRank: 2)
!4739 = !DILocation(line: 1254, column: 25, scope: !4716, atomGroup: 6, atomRank: 2)
!4740 = !DILocation(line: 1255, column: 35, scope: !4716)
!4741 = !DILocation(line: 1255, column: 35, scope: !4716, atomGroup: 7, atomRank: 2)
!4742 = !DILocation(line: 1257, column: 43, scope: !4715)
!4743 = !DILocation(line: 1257, column: 223, scope: !4715)
!4744 = !DILocation(line: 1257, column: 223, scope: !4715, atomGroup: 9, atomRank: 2)
!4745 = !DILocation(line: 0, scope: !4715)
!4746 = !DILocation(line: 1257, column: 312, scope: !4715)
!4747 = !DILocation(line: 1257, column: 312, scope: !4715, atomGroup: 11, atomRank: 2)
!4748 = !DILocation(line: 1257, column: 320, scope: !4715)
!4749 = !DILocation(line: 1258, column: 21, scope: !4750)
!4750 = distinct !DILexicalBlock(scope: !4716, file: !407, line: 1258, column: 21)
!4751 = !DILocation(line: 1258, column: 21, scope: !4750, atomGroup: 12, atomRank: 2)
!4752 = !DILocation(line: 0, scope: !4750)
!4753 = !DILocation(line: 1263, column: 21, scope: !4754)
!4754 = distinct !DILexicalBlock(scope: !4716, file: !407, line: 1263, column: 21)
!4755 = !DILocation(line: 1263, column: 21, scope: !4754, atomGroup: 13, atomRank: 2)
!4756 = !DILocation(line: 1263, column: 21, scope: !4754, atomGroup: 13, atomRank: 1)
!4757 = !DILocation(line: 1264, column: 47, scope: !4758)
!4758 = distinct !DILexicalBlock(scope: !4754, file: !407, line: 1263, column: 187)
!4759 = !DILocation(line: 1264, column: 21, scope: !4758)
!4760 = !DILocation(line: 1265, column: 17, scope: !4758)
!4761 = !DILocation(line: 1269, column: 9, scope: !4762)
!4762 = distinct !DILexicalBlock(scope: !4708, file: !407, line: 1269, column: 9)
!4763 = !DILocation(line: 1269, column: 9, scope: !4762, atomGroup: 14, atomRank: 2)
!4764 = !DILocation(line: 1269, column: 9, scope: !4762, atomGroup: 14, atomRank: 1)
!4765 = !DILocation(line: 1270, column: 32, scope: !4766)
!4766 = distinct !DILexicalBlock(scope: !4767, file: !407, line: 1270, column: 13)
!4767 = distinct !DILexicalBlock(scope: !4762, file: !407, line: 1269, column: 175)
!4768 = !DILocation(line: 1270, column: 25, scope: !4766)
!4769 = !DILocation(line: 1270, column: 13, scope: !4766)
!4770 = !DILocation(line: 1270, column: 37, scope: !4766, atomGroup: 15, atomRank: 2)
!4771 = !DILocation(line: 1270, column: 37, scope: !4766, atomGroup: 15, atomRank: 1)
!4772 = !DILocation(line: 0, scope: !2503, inlinedAt: !4773)
!4773 = distinct !DILocation(line: 1271, column: 13, scope: !4774)
!4774 = distinct !DILexicalBlock(scope: !4766, file: !407, line: 1270, column: 54)
!4775 = !DILocation(line: 184, column: 5, scope: !2503, inlinedAt: !4773)
!4776 = !DILocation(line: 184, column: 25, scope: !2503, inlinedAt: !4773)
!4777 = !DILocation(line: 184, column: 25, scope: !2503, inlinedAt: !4773, atomGroup: 1, atomRank: 2)
!4778 = !DILocation(line: 184, column: 25, scope: !2503, inlinedAt: !4773, atomGroup: 1, atomRank: 1)
!4779 = !DILocation(line: 1272, column: 9, scope: !4774)
!4780 = !DILocation(line: 0, scope: !2558, inlinedAt: !4781)
!4781 = distinct !DILocation(line: 1274, column: 9, scope: !4782)
!4782 = distinct !DILexicalBlock(scope: !4708, file: !407, line: 1274, column: 9)
!4783 = !DILocation(line: 0, scope: !2532, inlinedAt: !4784)
!4784 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4781)
!4785 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4784)
!4786 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4781, atomGroup: 2, atomRank: 2)
!4787 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4781, atomGroup: 2, atomRank: 1)
!4788 = !DILocation(line: 0, scope: !2546, inlinedAt: !4789)
!4789 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !4781)
!4790 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4789)
!4791 = !DILocation(line: 1274, column: 9, scope: !4782, atomGroup: 16, atomRank: 2)
!4792 = !DILocation(line: 1274, column: 9, scope: !4782, atomGroup: 16, atomRank: 1)
!4793 = !DILocation(line: 1275, column: 31, scope: !4794)
!4794 = distinct !DILexicalBlock(scope: !4782, file: !407, line: 1274, column: 177)
!4795 = !DILocation(line: 1275, column: 9, scope: !4794)
!4796 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4797)
!4797 = distinct !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4798)
!4798 = distinct !DILocation(line: 1277, column: 9, scope: !4799)
!4799 = distinct !DILexicalBlock(scope: !4708, file: !407, line: 1277, column: 9)
!4800 = !DILocation(line: 1276, column: 5, scope: !4794)
!4801 = !DILocation(line: 0, scope: !2582, inlinedAt: !4798)
!4802 = !DILocation(line: 0, scope: !2532, inlinedAt: !4797)
!4803 = !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4798, atomGroup: 2, atomRank: 2)
!4804 = !DILocation(line: 222, column: 9, scope: !2590, inlinedAt: !4798, atomGroup: 2, atomRank: 1)
!4805 = !DILocation(line: 0, scope: !2546, inlinedAt: !4806)
!4806 = distinct !DILocation(line: 223, column: 13, scope: !2599, inlinedAt: !4798)
!4807 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4806)
!4808 = !DILocation(line: 1277, column: 9, scope: !4799, atomGroup: 17, atomRank: 2)
!4809 = !DILocation(line: 1277, column: 9, scope: !4799, atomGroup: 17, atomRank: 1)
!4810 = !DILocation(line: 1278, column: 31, scope: !4811)
!4811 = distinct !DILexicalBlock(scope: !4799, file: !407, line: 1277, column: 181)
!4812 = !DILocation(line: 1278, column: 9, scope: !4811)
!4813 = !DILocation(line: 1279, column: 5, scope: !4811)
!4814 = !DILocation(line: 1280, column: 1, scope: !4708)
!4815 = !DILocation(line: 1280, column: 1, scope: !4708, atomGroup: 18, atomRank: 1)
!4816 = !DISubprogram(name: "BtlChar_TestPrevFlag", scope: !407, file: !407, line: 1044, type: !29, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4817 = !DISubprogram(name: "EftWater_AddSplashFor", scope: !407, file: !407, line: 1055, type: !4818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4818 = !DISubroutineType(types: !4819)
!4819 = !{null, !31, !19, !31, !53}
!4820 = !DISubprogram(name: "EftBubble_StartBurst", scope: !407, file: !407, line: 1052, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4821 = !DISubprogram(name: "EftWater_SetWake", scope: !407, file: !407, line: 1053, type: !3911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4822 = distinct !DISubprogram(name: "BtlFx_UpdateAimedFxReq28", scope: !407, file: !407, line: 1283, type: !436, scopeLine: 1283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4823, keyInstructions: true)
!4823 = !{!4824, !4825, !4834, !4835}
!4824 = !DILocalVariable(name: "chr", arg: 1, scope: !4822, file: !407, line: 1283, type: !32)
!4825 = !DILocalVariable(name: "arg", scope: !4822, file: !407, line: 1284, type: !4826)
!4826 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxDirArg", file: !34, line: 193, baseType: !4827)
!4827 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxDirArg", file: !34, line: 187, size: 256, elements: !4828)
!4828 = !{!4829, !4830, !4831, !4832, !4833}
!4829 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !4827, file: !34, line: 188, baseType: !19, size: 128)
!4830 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !4827, file: !34, line: 189, baseType: !31, size: 32, offset: 128)
!4831 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !4827, file: !34, line: 190, baseType: !31, size: 32, offset: 160)
!4832 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !4827, file: !34, line: 191, baseType: !53, size: 32, offset: 192)
!4833 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !4827, file: !34, line: 192, baseType: !31, size: 32, offset: 224)
!4834 = !DILocalVariable(name: "pitch", scope: !4822, file: !407, line: 1285, type: !53)
!4835 = !DILocalVariable(name: "yaw", scope: !4822, file: !407, line: 1286, type: !53)
!4836 = distinct !DIAssignID()
!4837 = !DILocation(line: 0, scope: !4822)
!4838 = !DILocation(line: 1284, column: 5, scope: !4822)
!4839 = !DILocation(line: 0, scope: !2558, inlinedAt: !4840)
!4840 = distinct !DILocation(line: 1288, column: 9, scope: !4841)
!4841 = distinct !DILexicalBlock(scope: !4822, file: !407, line: 1288, column: 9)
!4842 = !DILocation(line: 0, scope: !2532, inlinedAt: !4843)
!4843 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4840)
!4844 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4843)
!4845 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4840, atomGroup: 2, atomRank: 2)
!4846 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4840, atomGroup: 2, atomRank: 1)
!4847 = !DILocation(line: 0, scope: !2546, inlinedAt: !4848)
!4848 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !4840)
!4849 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4848)
!4850 = !DILocation(line: 205, column: 45, scope: !2546, inlinedAt: !4848, atomGroup: 3, atomRank: 2)
!4851 = !DILocation(line: 1288, column: 9, scope: !4841, atomGroup: 1, atomRank: 2)
!4852 = !DILocation(line: 1288, column: 9, scope: !4841, atomGroup: 1, atomRank: 1)
!4853 = !DILocation(line: 1289, column: 17, scope: !4854, atomGroup: 2, atomRank: 2)
!4854 = distinct !DILexicalBlock(scope: !4841, file: !407, line: 1288, column: 177)
!4855 = !DILocation(line: 1290, column: 33, scope: !4854)
!4856 = !DILocation(line: 1290, column: 209, scope: !4854)
!4857 = !DILocation(line: 1290, column: 215, scope: !4854)
!4858 = !DILocation(line: 1290, column: 213, scope: !4854)
!4859 = !DILocation(line: 1290, column: 15, scope: !4854, atomGroup: 3, atomRank: 2)
!4860 = !DILocation(line: 1291, column: 9, scope: !4854)
!4861 = !DILocation(line: 1292, column: 26, scope: !4854)
!4862 = !DILocation(line: 1292, column: 26, scope: !4854, atomGroup: 4, atomRank: 2)
!4863 = !DILocation(line: 1292, column: 13, scope: !4854)
!4864 = !DILocation(line: 1292, column: 19, scope: !4854, atomGroup: 4, atomRank: 1)
!4865 = distinct !DIAssignID()
!4866 = !DILocation(line: 1293, column: 26, scope: !4854)
!4867 = !DILocation(line: 1293, column: 26, scope: !4854, atomGroup: 5, atomRank: 2)
!4868 = !DILocation(line: 1293, column: 13, scope: !4854)
!4869 = !DILocation(line: 1293, column: 19, scope: !4854, atomGroup: 5, atomRank: 1)
!4870 = distinct !DIAssignID()
!4871 = !DILocation(line: 1294, column: 13, scope: !4854)
!4872 = !DILocation(line: 1294, column: 19, scope: !4854, atomGroup: 6, atomRank: 1)
!4873 = distinct !DIAssignID()
!4874 = !DILocation(line: 1295, column: 21, scope: !4854)
!4875 = !DILocation(line: 1295, column: 40, scope: !4854)
!4876 = !DILocation(line: 1295, column: 38, scope: !4854, atomGroup: 7, atomRank: 2)
!4877 = !DILocation(line: 1295, column: 19, scope: !4854, atomGroup: 7, atomRank: 1)
!4878 = distinct !DIAssignID()
!4879 = !DILocation(line: 1296, column: 22, scope: !4854)
!4880 = !DILocation(line: 1296, column: 21, scope: !4854, atomGroup: 8, atomRank: 2)
!4881 = !DILocation(line: 1296, column: 17, scope: !4854)
!4882 = !DILocation(line: 1296, column: 19, scope: !4854, atomGroup: 8, atomRank: 1)
!4883 = distinct !DIAssignID()
!4884 = !DILocation(line: 1297, column: 21, scope: !4854)
!4885 = !DILocation(line: 1297, column: 40, scope: !4854)
!4886 = !DILocation(line: 1297, column: 38, scope: !4854, atomGroup: 9, atomRank: 2)
!4887 = !DILocation(line: 1297, column: 17, scope: !4854)
!4888 = !DILocation(line: 1297, column: 19, scope: !4854, atomGroup: 9, atomRank: 1)
!4889 = distinct !DIAssignID()
!4890 = !DILocation(line: 1298, column: 9, scope: !4854)
!4891 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4892)
!4892 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4893)
!4893 = distinct !DILocation(line: 1300, column: 9, scope: !4894)
!4894 = distinct !DILexicalBlock(scope: !4822, file: !407, line: 1300, column: 9)
!4895 = !DILocation(line: 1299, column: 5, scope: !4854)
!4896 = !DILocation(line: 0, scope: !2558, inlinedAt: !4893)
!4897 = !DILocation(line: 0, scope: !2532, inlinedAt: !4892)
!4898 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4893, atomGroup: 2, atomRank: 2)
!4899 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4893, atomGroup: 2, atomRank: 1)
!4900 = !DILocation(line: 0, scope: !2546, inlinedAt: !4901)
!4901 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !4893)
!4902 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4901)
!4903 = !DILocation(line: 1300, column: 9, scope: !4894, atomGroup: 10, atomRank: 2)
!4904 = !DILocation(line: 1300, column: 9, scope: !4894, atomGroup: 10, atomRank: 1)
!4905 = !DILocation(line: 1301, column: 34, scope: !4906)
!4906 = distinct !DILexicalBlock(scope: !4894, file: !407, line: 1300, column: 177)
!4907 = !DILocation(line: 1301, column: 9, scope: !4906)
!4908 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4909)
!4909 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4910)
!4910 = distinct !DILocation(line: 1303, column: 9, scope: !4911)
!4911 = distinct !DILexicalBlock(scope: !4822, file: !407, line: 1303, column: 9)
!4912 = !DILocation(line: 1302, column: 5, scope: !4906)
!4913 = !DILocation(line: 0, scope: !2558, inlinedAt: !4910)
!4914 = !DILocation(line: 0, scope: !2532, inlinedAt: !4909)
!4915 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4910, atomGroup: 2, atomRank: 2)
!4916 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4910, atomGroup: 2, atomRank: 1)
!4917 = !DILocation(line: 0, scope: !2546, inlinedAt: !4918)
!4918 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !4910)
!4919 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4918)
!4920 = !DILocation(line: 1303, column: 9, scope: !4911, atomGroup: 11, atomRank: 2)
!4921 = !DILocation(line: 1303, column: 9, scope: !4911, atomGroup: 11, atomRank: 1)
!4922 = !DILocation(line: 1304, column: 32, scope: !4923)
!4923 = distinct !DILexicalBlock(scope: !4911, file: !407, line: 1303, column: 177)
!4924 = !DILocation(line: 1304, column: 9, scope: !4923)
!4925 = !DILocation(line: 1305, column: 5, scope: !4923)
!4926 = !DILocation(line: 1306, column: 1, scope: !4822)
!4927 = !DILocation(line: 1306, column: 1, scope: !4822, atomGroup: 12, atomRank: 1)
!4928 = !DISubprogram(name: "BtlAtk_GetLaunchAngleBOf", scope: !407, file: !407, line: 1047, type: !4929, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4929 = !DISubroutineType(types: !4930)
!4930 = !{!53, !32, !31}
!4931 = !DISubprogram(name: "BtlAtk_GetLaunchAngleAOf", scope: !407, file: !407, line: 1046, type: !4929, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4932 = !DISubprogram(name: "EftRushBurst_Start", scope: !407, file: !407, line: 1070, type: !4933, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4933 = !DISubroutineType(types: !4934)
!4934 = !{null, !4935}
!4935 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4826, size: 64)
!4936 = !DISubprogram(name: "EftRushBurst_Stage2", scope: !407, file: !407, line: 1071, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4937 = !DISubprogram(name: "EftRushBurst_Stop", scope: !407, file: !407, line: 1072, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4938 = distinct !DISubprogram(name: "BtlFx_UpdateReq1A", scope: !407, file: !407, line: 1309, type: !436, scopeLine: 1309, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4939, keyInstructions: true)
!4939 = !{!4940, !4941}
!4940 = !DILocalVariable(name: "chr", arg: 1, scope: !4938, file: !407, line: 1309, type: !32)
!4941 = !DILocalVariable(name: "arg", scope: !4938, file: !407, line: 1310, type: !349)
!4942 = !DILocation(line: 0, scope: !4938)
!4943 = !DILocation(line: 0, scope: !2558, inlinedAt: !4944)
!4944 = distinct !DILocation(line: 1312, column: 9, scope: !4945)
!4945 = distinct !DILexicalBlock(scope: !4938, file: !407, line: 1312, column: 9)
!4946 = !DILocation(line: 0, scope: !2532, inlinedAt: !4947)
!4947 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4944)
!4948 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4947)
!4949 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4944, atomGroup: 2, atomRank: 2)
!4950 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !4944, atomGroup: 2, atomRank: 1)
!4951 = !DILocation(line: 0, scope: !2546, inlinedAt: !4952)
!4952 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !4944)
!4953 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4952)
!4954 = !DILocation(line: 1312, column: 9, scope: !4945, atomGroup: 1, atomRank: 2)
!4955 = !DILocation(line: 1312, column: 9, scope: !4945, atomGroup: 1, atomRank: 1)
!4956 = !DILocation(line: 1313, column: 26, scope: !4957)
!4957 = distinct !DILexicalBlock(scope: !4945, file: !407, line: 1312, column: 177)
!4958 = !DILocation(line: 1313, column: 26, scope: !4957, atomGroup: 2, atomRank: 2)
!4959 = !DILocation(line: 1316, column: 9, scope: !4957)
!4960 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !4961)
!4961 = distinct !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4962)
!4962 = distinct !DILocation(line: 1318, column: 9, scope: !4963)
!4963 = distinct !DILexicalBlock(scope: !4938, file: !407, line: 1318, column: 9)
!4964 = !DILocation(line: 1317, column: 5, scope: !4957)
!4965 = !DILocation(line: 0, scope: !2582, inlinedAt: !4962)
!4966 = !DILocation(line: 0, scope: !2532, inlinedAt: !4961)
!4967 = !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !4962, atomGroup: 2, atomRank: 2)
!4968 = !DILocation(line: 222, column: 9, scope: !2590, inlinedAt: !4962, atomGroup: 2, atomRank: 1)
!4969 = !DILocation(line: 0, scope: !2546, inlinedAt: !4970)
!4970 = distinct !DILocation(line: 223, column: 13, scope: !2599, inlinedAt: !4962)
!4971 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !4970)
!4972 = !DILocation(line: 1318, column: 9, scope: !4963, atomGroup: 5, atomRank: 2)
!4973 = !DILocation(line: 1318, column: 9, scope: !4963, atomGroup: 5, atomRank: 1)
!4974 = !DILocation(line: 1319, column: 29, scope: !4975)
!4975 = distinct !DILexicalBlock(scope: !4963, file: !407, line: 1318, column: 181)
!4976 = !DILocation(line: 1319, column: 9, scope: !4975)
!4977 = !DILocation(line: 1320, column: 5, scope: !4975)
!4978 = !DILocation(line: 1321, column: 1, scope: !4938, atomGroup: 6, atomRank: 1)
!4979 = !DISubprogram(name: "EftBodyFx_Start", scope: !407, file: !407, line: 1064, type: !4980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4980 = !DISubroutineType(types: !4981)
!4981 = !{null, !349}
!4982 = !DISubprogram(name: "EftBodyFx_Stop", scope: !407, file: !407, line: 1069, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4983 = distinct !DISubprogram(name: "BtlFx_UpdateReq38", scope: !407, file: !407, line: 1324, type: !436, scopeLine: 1324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !4984, keyInstructions: true)
!4984 = !{!4985, !4986}
!4985 = !DILocalVariable(name: "chr", arg: 1, scope: !4983, file: !407, line: 1324, type: !32)
!4986 = !DILocalVariable(name: "arg", scope: !4983, file: !407, line: 1325, type: !4987)
!4987 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxArg2", file: !34, line: 184, baseType: !4988)
!4988 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxArg2", file: !34, line: 180, size: 128, elements: !4989)
!4989 = !{!4990, !4991, !4992}
!4990 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !4988, file: !34, line: 181, baseType: !31, size: 32)
!4991 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !4988, file: !34, line: 182, baseType: !53, size: 32, offset: 32)
!4992 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !4988, file: !34, line: 183, baseType: !4993, size: 64, offset: 64)
!4993 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 64, elements: !4994)
!4994 = !{!4995}
!4995 = !DISubrange(count: 2)
!4996 = distinct !DIAssignID()
!4997 = !DILocation(line: 0, scope: !4983)
!4998 = !DILocation(line: 1325, column: 5, scope: !4983)
!4999 = !DILocation(line: 0, scope: !2558, inlinedAt: !5000)
!5000 = distinct !DILocation(line: 1327, column: 9, scope: !5001)
!5001 = distinct !DILexicalBlock(scope: !4983, file: !407, line: 1327, column: 9)
!5002 = !DILocation(line: 0, scope: !2532, inlinedAt: !5003)
!5003 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !5000)
!5004 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5003)
!5005 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !5000, atomGroup: 2, atomRank: 2)
!5006 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !5000, atomGroup: 2, atomRank: 1)
!5007 = !DILocation(line: 0, scope: !2546, inlinedAt: !5008)
!5008 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !5000)
!5009 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !5008)
!5010 = !DILocation(line: 205, column: 45, scope: !2546, inlinedAt: !5008, atomGroup: 3, atomRank: 2)
!5011 = !DILocation(line: 1327, column: 9, scope: !5001, atomGroup: 1, atomRank: 2)
!5012 = !DILocation(line: 1327, column: 9, scope: !5001, atomGroup: 1, atomRank: 1)
!5013 = !DILocation(line: 1328, column: 26, scope: !5014)
!5014 = distinct !DILexicalBlock(scope: !5001, file: !407, line: 1327, column: 177)
!5015 = !DILocation(line: 1328, column: 26, scope: !5014, atomGroup: 2, atomRank: 2)
!5016 = !DILocation(line: 1328, column: 19, scope: !5014, atomGroup: 2, atomRank: 1)
!5017 = distinct !DIAssignID()
!5018 = !DILocation(line: 1329, column: 13, scope: !5014)
!5019 = !DILocation(line: 1329, column: 19, scope: !5014, atomGroup: 3, atomRank: 1)
!5020 = distinct !DIAssignID()
!5021 = !DILocation(line: 1330, column: 9, scope: !5014)
!5022 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5023)
!5023 = distinct !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !5024)
!5024 = distinct !DILocation(line: 1332, column: 9, scope: !5025)
!5025 = distinct !DILexicalBlock(scope: !4983, file: !407, line: 1332, column: 9)
!5026 = !DILocation(line: 1331, column: 5, scope: !5014)
!5027 = !DILocation(line: 0, scope: !2582, inlinedAt: !5024)
!5028 = !DILocation(line: 0, scope: !2532, inlinedAt: !5023)
!5029 = !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !5024, atomGroup: 2, atomRank: 2)
!5030 = !DILocation(line: 222, column: 9, scope: !2590, inlinedAt: !5024, atomGroup: 2, atomRank: 1)
!5031 = !DILocation(line: 0, scope: !2546, inlinedAt: !5032)
!5032 = distinct !DILocation(line: 223, column: 13, scope: !2599, inlinedAt: !5024)
!5033 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !5032)
!5034 = !DILocation(line: 205, column: 45, scope: !2546, inlinedAt: !5032, atomGroup: 3, atomRank: 2)
!5035 = !DILocation(line: 1332, column: 9, scope: !5025, atomGroup: 4, atomRank: 2)
!5036 = !DILocation(line: 1332, column: 9, scope: !5025, atomGroup: 4, atomRank: 1)
!5037 = !DILocation(line: 1333, column: 29, scope: !5038)
!5038 = distinct !DILexicalBlock(scope: !5025, file: !407, line: 1332, column: 181)
!5039 = !DILocation(line: 1333, column: 9, scope: !5038)
!5040 = !DILocation(line: 1334, column: 5, scope: !5038)
!5041 = !DILocation(line: 1335, column: 1, scope: !4983)
!5042 = !DILocation(line: 1335, column: 1, scope: !4983, atomGroup: 5, atomRank: 1)
!5043 = !DISubprogram(name: "EftAbsorb_Start", scope: !407, file: !407, line: 1060, type: !5044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5044 = !DISubroutineType(types: !5045)
!5045 = !{null, !5046}
!5046 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4987, size: 64)
!5047 = !DISubprogram(name: "EftAbsorb_Stop", scope: !407, file: !407, line: 1061, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5048 = distinct !DISubprogram(name: "BtlFx_SpawnReq37", scope: !407, file: !407, line: 1338, type: !436, scopeLine: 1338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5049, keyInstructions: true)
!5049 = !{!5050, !5051}
!5050 = !DILocalVariable(name: "chr", arg: 1, scope: !5048, file: !407, line: 1338, type: !32)
!5051 = !DILocalVariable(name: "arg", scope: !5048, file: !407, line: 1339, type: !4987)
!5052 = distinct !DIAssignID()
!5053 = !DILocation(line: 0, scope: !5048)
!5054 = !DILocation(line: 1339, column: 5, scope: !5048)
!5055 = !DILocation(line: 0, scope: !2532, inlinedAt: !5056)
!5056 = distinct !DILocation(line: 1341, column: 9, scope: !5057)
!5057 = distinct !DILexicalBlock(scope: !5048, file: !407, line: 1341, column: 9)
!5058 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5056)
!5059 = !DILocation(line: 1341, column: 9, scope: !5057, atomGroup: 1, atomRank: 2)
!5060 = !DILocation(line: 1341, column: 9, scope: !5057, atomGroup: 1, atomRank: 1)
!5061 = !DILocation(line: 1342, column: 26, scope: !5062)
!5062 = distinct !DILexicalBlock(scope: !5057, file: !407, line: 1341, column: 175)
!5063 = !DILocation(line: 1342, column: 26, scope: !5062, atomGroup: 2, atomRank: 2)
!5064 = !DILocation(line: 1342, column: 19, scope: !5062, atomGroup: 2, atomRank: 1)
!5065 = distinct !DIAssignID()
!5066 = !DILocation(line: 1343, column: 13, scope: !5062)
!5067 = !DILocation(line: 1343, column: 19, scope: !5062, atomGroup: 3, atomRank: 1)
!5068 = distinct !DIAssignID()
!5069 = !DILocation(line: 1344, column: 9, scope: !5062)
!5070 = !DILocation(line: 1345, column: 5, scope: !5062)
!5071 = !DILocation(line: 1346, column: 1, scope: !5048)
!5072 = !DILocation(line: 1346, column: 1, scope: !5048, atomGroup: 4, atomRank: 1)
!5073 = !DISubprogram(name: "EftAbsorb_StartHands", scope: !407, file: !407, line: 1062, type: !5044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5074 = distinct !DISubprogram(name: "BtlFx_SpawnFlashReq2E", scope: !407, file: !407, line: 1349, type: !436, scopeLine: 1349, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5075, keyInstructions: true)
!5075 = !{!5076, !5077}
!5076 = !DILocalVariable(name: "chr", arg: 1, scope: !5074, file: !407, line: 1349, type: !32)
!5077 = !DILocalVariable(name: "arg", scope: !5074, file: !407, line: 1350, type: !117)
!5078 = distinct !DIAssignID()
!5079 = !DILocation(line: 0, scope: !5074)
!5080 = !DILocation(line: 1350, column: 5, scope: !5074)
!5081 = !DILocation(line: 0, scope: !2532, inlinedAt: !5082)
!5082 = distinct !DILocation(line: 1352, column: 9, scope: !5083)
!5083 = distinct !DILexicalBlock(scope: !5074, file: !407, line: 1352, column: 9)
!5084 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5082)
!5085 = !DILocation(line: 1352, column: 9, scope: !5083, atomGroup: 1, atomRank: 2)
!5086 = !DILocation(line: 1352, column: 9, scope: !5083, atomGroup: 1, atomRank: 1)
!5087 = !DILocation(line: 1353, column: 13, scope: !5088)
!5088 = distinct !DILexicalBlock(scope: !5083, file: !407, line: 1352, column: 175)
!5089 = !DILocation(line: 1353, column: 18, scope: !5088, atomGroup: 2, atomRank: 1)
!5090 = distinct !DIAssignID()
!5091 = !DILocation(line: 1354, column: 26, scope: !5088)
!5092 = !DILocation(line: 1354, column: 26, scope: !5088, atomGroup: 3, atomRank: 2)
!5093 = !DILocation(line: 1354, column: 13, scope: !5088)
!5094 = !DILocation(line: 1354, column: 19, scope: !5088, atomGroup: 3, atomRank: 1)
!5095 = distinct !DIAssignID()
!5096 = !DILocation(line: 1355, column: 13, scope: !5088)
!5097 = !DILocation(line: 1355, column: 19, scope: !5088, atomGroup: 4, atomRank: 1)
!5098 = distinct !DIAssignID()
!5099 = !DILocation(line: 1356, column: 24, scope: !5088)
!5100 = !DILocation(line: 1356, column: 36, scope: !5088)
!5101 = !DILocation(line: 1356, column: 9, scope: !5088)
!5102 = !DILocation(line: 1357, column: 36, scope: !5088)
!5103 = !DILocation(line: 1357, column: 9, scope: !5088)
!5104 = !DILocation(line: 1358, column: 9, scope: !5088)
!5105 = !DILocation(line: 1359, column: 5, scope: !5088)
!5106 = !DILocation(line: 1360, column: 1, scope: !5074)
!5107 = !DILocation(line: 1360, column: 1, scope: !5074, atomGroup: 5, atomRank: 1)
!5108 = distinct !DISubprogram(name: "BtlFx_UpdateCharaFx", scope: !407, file: !407, line: 1363, type: !436, scopeLine: 1363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5109, keyInstructions: true)
!5109 = !{!5110, !5111, !5112}
!5110 = !DILocalVariable(name: "chr", arg: 1, scope: !5108, file: !407, line: 1363, type: !32)
!5111 = !DILocalVariable(name: "arg", scope: !5108, file: !407, line: 1364, type: !4987)
!5112 = !DILocalVariable(name: "on", scope: !5108, file: !407, line: 1365, type: !31)
!5113 = distinct !DIAssignID()
!5114 = !DILocation(line: 0, scope: !5108)
!5115 = !DILocation(line: 1364, column: 5, scope: !5108)
!5116 = !DILocation(line: 1367, column: 37, scope: !5117)
!5117 = distinct !DILexicalBlock(scope: !5108, file: !407, line: 1367, column: 9)
!5118 = !DILocation(line: 1367, column: 10, scope: !5117)
!5119 = !DILocation(line: 1367, column: 10, scope: !5117, atomGroup: 2, atomRank: 2)
!5120 = !DILocation(line: 1367, column: 9, scope: !5117, atomGroup: 2, atomRank: 1)
!5121 = !DILocation(line: 1368, column: 18, scope: !5122)
!5122 = distinct !DILexicalBlock(scope: !5117, file: !407, line: 1367, column: 45)
!5123 = !DILocation(line: 1368, column: 17, scope: !5122, atomGroup: 3, atomRank: 2)
!5124 = !DILocation(line: 1368, column: 9, scope: !5122, atomGroup: 3, atomRank: 1)
!5125 = !DILocation(line: 0, scope: !2532, inlinedAt: !5126)
!5126 = distinct !DILocation(line: 1376, column: 13, scope: !5127)
!5127 = distinct !DILexicalBlock(scope: !5122, file: !407, line: 1376, column: 13)
!5128 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5126)
!5129 = !DILocation(line: 1376, column: 13, scope: !5127, atomGroup: 6, atomRank: 2)
!5130 = !DILocation(line: 1376, column: 13, scope: !5127, atomGroup: 6, atomRank: 1)
!5131 = !DILocation(line: 0, scope: !2532, inlinedAt: !5132)
!5132 = distinct !DILocation(line: 1378, column: 21, scope: !5133)
!5133 = distinct !DILexicalBlock(scope: !5127, file: !407, line: 1378, column: 20)
!5134 = !DILocation(line: 1378, column: 21, scope: !5133, atomGroup: 8, atomRank: 2)
!5135 = !DILocation(line: 1378, column: 20, scope: !5133, atomGroup: 8, atomRank: 1)
!5136 = !DILocation(line: 1379, column: 17, scope: !5137)
!5137 = distinct !DILexicalBlock(scope: !5138, file: !407, line: 1379, column: 17)
!5138 = distinct !DILexicalBlock(scope: !5133, file: !407, line: 1378, column: 187)
!5139 = !DILocation(line: 1379, column: 17, scope: !5137, atomGroup: 9, atomRank: 2)
!5140 = !DILocation(line: 1379, column: 17, scope: !5137, atomGroup: 9, atomRank: 1)
!5141 = !DILocation(line: 1380, column: 23, scope: !5142)
!5142 = distinct !DILexicalBlock(scope: !5137, file: !407, line: 1379, column: 182)
!5143 = !DILocation(line: 1380, column: 22, scope: !5142)
!5144 = !DILocation(line: 1383, column: 13, scope: !5145, atomGroup: 11, atomRank: 1)
!5145 = distinct !DILexicalBlock(scope: !5122, file: !407, line: 1383, column: 13)
!5146 = !DILocation(line: 1384, column: 22, scope: !5147)
!5147 = distinct !DILexicalBlock(scope: !5148, file: !407, line: 1384, column: 17)
!5148 = distinct !DILexicalBlock(scope: !5145, file: !407, line: 1383, column: 17)
!5149 = !DILocation(line: 1384, column: 32, scope: !5147, atomGroup: 12, atomRank: 2)
!5150 = !DILocation(line: 1384, column: 32, scope: !5147, atomGroup: 12, atomRank: 1)
!5151 = !DILocation(line: 1385, column: 34, scope: !5152, atomGroup: 13, atomRank: 2)
!5152 = distinct !DILexicalBlock(scope: !5147, file: !407, line: 1384, column: 38)
!5153 = !DILocation(line: 1385, column: 27, scope: !5152, atomGroup: 13, atomRank: 1)
!5154 = distinct !DIAssignID()
!5155 = !DILocation(line: 1386, column: 21, scope: !5152)
!5156 = !DILocation(line: 1386, column: 27, scope: !5152, atomGroup: 14, atomRank: 1)
!5157 = distinct !DIAssignID()
!5158 = !DILocation(line: 1387, column: 17, scope: !5152)
!5159 = !DILocation(line: 1388, column: 13, scope: !5152)
!5160 = !DILocation(line: 1389, column: 28, scope: !5148, atomGroup: 15, atomRank: 1)
!5161 = !DILocation(line: 1390, column: 13, scope: !5148, atomGroup: 16, atomRank: 1)
!5162 = !DILocation(line: 1393, column: 14, scope: !5163)
!5163 = distinct !DILexicalBlock(scope: !5108, file: !407, line: 1393, column: 9)
!5164 = !DILocation(line: 1393, column: 24, scope: !5163, atomGroup: 17, atomRank: 2)
!5165 = !DILocation(line: 1393, column: 24, scope: !5163, atomGroup: 17, atomRank: 1)
!5166 = !DILocation(line: 1394, column: 30, scope: !5167)
!5167 = distinct !DILexicalBlock(scope: !5163, file: !407, line: 1393, column: 30)
!5168 = !DILocation(line: 1394, column: 9, scope: !5167)
!5169 = !DILocation(line: 1395, column: 5, scope: !5167)
!5170 = !DILocation(line: 1396, column: 20, scope: !5108, atomGroup: 18, atomRank: 1)
!5171 = !DILocation(line: 1397, column: 1, scope: !5108)
!5172 = !DILocation(line: 1397, column: 1, scope: !5108, atomGroup: 19, atomRank: 1)
!5173 = !DISubprogram(name: "BtlCharApi_IsModelNew", scope: !407, file: !407, line: 1091, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5174 = !DISubprogram(name: "EftCharaFx_Start", scope: !407, file: !407, line: 1086, type: !5044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5175 = !DISubprogram(name: "EftCharaFx_Stop", scope: !407, file: !407, line: 1087, type: !3491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5176 = distinct !DISubprogram(name: "BtlFx_SpawnClashFlash", scope: !407, file: !407, line: 1400, type: !436, scopeLine: 1400, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5177, keyInstructions: true)
!5177 = !{!5178, !5179, !5180, !5181, !5182, !5183, !5184, !5188, !5189, !5191, !5192, !5194}
!5178 = !DILocalVariable(name: "chr", arg: 1, scope: !5176, file: !407, line: 1400, type: !32)
!5179 = !DILocalVariable(name: "arg", scope: !5176, file: !407, line: 1401, type: !117)
!5180 = !DILocalVariable(name: "a", scope: !5176, file: !407, line: 1402, type: !19)
!5181 = !DILocalVariable(name: "b", scope: !5176, file: !407, line: 1403, type: !19)
!5182 = !DILocalVariable(name: "shake", scope: !5176, file: !407, line: 1404, type: !31)
!5183 = !DILocalVariable(name: "size", scope: !5176, file: !407, line: 1405, type: !53)
!5184 = !DILocalVariable(name: "__r2l44", scope: !5185, file: !407, line: 1416, type: !2389)
!5185 = distinct !DILexicalBlock(scope: !5186, file: !407, line: 1416, column: 10)
!5186 = distinct !DILexicalBlock(scope: !5187, file: !407, line: 1414, column: 24)
!5187 = distinct !DILexicalBlock(scope: !5176, file: !407, line: 1414, column: 9)
!5188 = !DILocalVariable(name: "__r2l45", scope: !5185, file: !407, line: 1416, type: !31)
!5189 = !DILocalVariable(name: "__r2l46", scope: !5190, file: !407, line: 1420, type: !18)
!5190 = distinct !DILexicalBlock(scope: !5186, file: !407, line: 1420, column: 10)
!5191 = !DILocalVariable(name: "__r2l47", scope: !5190, file: !407, line: 1420, type: !2389)
!5192 = !DILocalVariable(name: "near", scope: !5193, file: !407, line: 1426, type: !53)
!5193 = distinct !DILexicalBlock(scope: !5186, file: !407, line: 1425, column: 9)
!5194 = !DILocalVariable(name: "far", scope: !5193, file: !407, line: 1427, type: !53)
!5195 = distinct !DIAssignID()
!5196 = !DILocation(line: 0, scope: !5176)
!5197 = distinct !DIAssignID()
!5198 = distinct !DIAssignID()
!5199 = !DILocation(line: 1401, column: 5, scope: !5176)
!5200 = !DILocation(line: 1402, column: 5, scope: !5176)
!5201 = !DILocation(line: 1403, column: 5, scope: !5176)
!5202 = !DILocation(line: 0, scope: !2532, inlinedAt: !5203)
!5203 = distinct !DILocation(line: 1407, column: 9, scope: !5204)
!5204 = distinct !DILexicalBlock(scope: !5176, file: !407, line: 1407, column: 9)
!5205 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5203)
!5206 = !DILocation(line: 1407, column: 9, scope: !5204, atomGroup: 3, atomRank: 2)
!5207 = !DILocation(line: 1407, column: 9, scope: !5204, atomGroup: 3, atomRank: 1)
!5208 = !DILocation(line: 0, scope: !2532, inlinedAt: !5209)
!5209 = distinct !DILocation(line: 1410, column: 9, scope: !5210)
!5210 = distinct !DILexicalBlock(scope: !5176, file: !407, line: 1410, column: 9)
!5211 = !DILocation(line: 1410, column: 9, scope: !5210, atomGroup: 5, atomRank: 2)
!5212 = !DILocation(line: 1410, column: 9, scope: !5210, atomGroup: 5, atomRank: 1)
!5213 = !DILocation(line: 1414, column: 14, scope: !5187, atomGroup: 8, atomRank: 2)
!5214 = !DILocation(line: 1414, column: 14, scope: !5187, atomGroup: 8, atomRank: 1)
!5215 = !DILocation(line: 1415, column: 36, scope: !5186)
!5216 = !DILocation(line: 1415, column: 9, scope: !5186)
!5217 = !DILocation(line: 0, scope: !5185)
!5218 = !DILocation(line: 1416, column: 63, scope: !5185, atomGroup: 10, atomRank: 2)
!5219 = !DILocation(line: 1416, column: 86, scope: !5185)
!5220 = !DILocation(line: 1417, column: 9, scope: !5186)
!5221 = !DILocation(line: 1418, column: 26, scope: !5186, atomGroup: 11, atomRank: 2)
!5222 = !DILocation(line: 1418, column: 13, scope: !5186)
!5223 = !DILocation(line: 1418, column: 19, scope: !5186, atomGroup: 11, atomRank: 1)
!5224 = distinct !DIAssignID()
!5225 = !DILocation(line: 1419, column: 13, scope: !5186)
!5226 = !DILocation(line: 1419, column: 19, scope: !5186, atomGroup: 12, atomRank: 1)
!5227 = distinct !DIAssignID()
!5228 = !DILocation(line: 1420, column: 36, scope: !5190)
!5229 = !DILocation(line: 1420, column: 212, scope: !5190, atomGroup: 13, atomRank: 2)
!5230 = !DILocation(line: 0, scope: !5190)
!5231 = !DILocation(line: 1420, column: 248, scope: !5190, atomGroup: 14, atomRank: 2)
!5232 = !DILocation(line: 1420, column: 274, scope: !5190)
!5233 = !DILocation(line: 1420, column: 255, scope: !5190)
!5234 = !DILocation(line: 1421, column: 13, scope: !5186)
!5235 = !DILocation(line: 1421, column: 18, scope: !5186, atomGroup: 15, atomRank: 1)
!5236 = distinct !DIAssignID()
!5237 = !DILocation(line: 1422, column: 9, scope: !5186)
!5238 = !DILocation(line: 1423, column: 18, scope: !5186, atomGroup: 16, atomRank: 1)
!5239 = distinct !DIAssignID()
!5240 = !DILocation(line: 1424, column: 9, scope: !5186)
!5241 = !DILocation(line: 0, scope: !5193)
!5242 = !DILocation(line: 1429, column: 17, scope: !5243, atomGroup: 19, atomRank: 1)
!5243 = distinct !DILexicalBlock(scope: !5193, file: !407, line: 1429, column: 17)
!5244 = !DILocation(line: 1430, column: 17, scope: !5245)
!5245 = distinct !DILexicalBlock(scope: !5243, file: !407, line: 1429, column: 24)
!5246 = !DILocation(line: 1431, column: 13, scope: !5245)
!5247 = !DILocation(line: 1434, column: 1, scope: !5176)
!5248 = !DILocation(line: 1434, column: 1, scope: !5176, atomGroup: 20, atomRank: 1)
!5249 = !DISubprogram(name: "BtlOpp_GetObjId", scope: !407, file: !407, line: 1090, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5250 = !DISubprogram(name: "Vec4_Lerp", scope: !407, file: !407, line: 1089, type: !5251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5251 = !DISubroutineType(types: !5252)
!5252 = !{null, !2389, !2389, !2389, !53}
!5253 = !DISubprogram(name: "EftImpact_SpawnHitScaled", scope: !407, file: !407, line: 1088, type: !5254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5254 = !DISubroutineType(types: !5255)
!5255 = !{null, !116, !53}
!5256 = !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !407, file: !407, line: 1094, type: !5257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5257 = !DISubroutineType(types: !5258)
!5258 = !{null, !2389, !53, !53, !53, !53}
!5259 = distinct !DISubprogram(name: "BtlFx_TriggerObjReq1D", scope: !407, file: !407, line: 1437, type: !436, scopeLine: 1437, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5260, keyInstructions: true)
!5260 = !{!5261, !5262}
!5261 = !DILocalVariable(name: "chr", arg: 1, scope: !5259, file: !407, line: 1437, type: !32)
!5262 = !DILocalVariable(name: "obj", scope: !5259, file: !407, line: 1438, type: !132)
!5263 = !DILocation(line: 0, scope: !5259)
!5264 = !DILocation(line: 1438, column: 34, scope: !5259, atomGroup: 1, atomRank: 2)
!5265 = !DILocation(line: 0, scope: !2532, inlinedAt: !5266)
!5266 = distinct !DILocation(line: 1440, column: 9, scope: !5267)
!5267 = distinct !DILexicalBlock(scope: !5259, file: !407, line: 1440, column: 9)
!5268 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5266)
!5269 = !DILocation(line: 1440, column: 9, scope: !5267, atomGroup: 2, atomRank: 2)
!5270 = !DILocation(line: 1440, column: 9, scope: !5267, atomGroup: 2, atomRank: 1)
!5271 = !DILocation(line: 1441, column: 27, scope: !5272)
!5272 = distinct !DILexicalBlock(scope: !5267, file: !407, line: 1440, column: 175)
!5273 = !DILocation(line: 1441, column: 9, scope: !5272)
!5274 = !DILocation(line: 1442, column: 5, scope: !5272)
!5275 = !DILocation(line: 1443, column: 1, scope: !5259, atomGroup: 3, atomRank: 1)
!5276 = !DISubprogram(name: "BtlObjFlash_Start", scope: !407, file: !407, line: 1095, type: !5277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5277 = !DISubroutineType(types: !5278)
!5278 = !{null, !372, !31}
!5279 = distinct !DISubprogram(name: "BtlFx_TriggerObjReq1E", scope: !407, file: !407, line: 1446, type: !436, scopeLine: 1446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5280, keyInstructions: true)
!5280 = !{!5281, !5282}
!5281 = !DILocalVariable(name: "chr", arg: 1, scope: !5279, file: !407, line: 1446, type: !32)
!5282 = !DILocalVariable(name: "obj", scope: !5279, file: !407, line: 1447, type: !132)
!5283 = !DILocation(line: 0, scope: !5279)
!5284 = !DILocation(line: 1447, column: 34, scope: !5279, atomGroup: 1, atomRank: 2)
!5285 = !DILocation(line: 0, scope: !2532, inlinedAt: !5286)
!5286 = distinct !DILocation(line: 1449, column: 9, scope: !5287)
!5287 = distinct !DILexicalBlock(scope: !5279, file: !407, line: 1449, column: 9)
!5288 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5286)
!5289 = !DILocation(line: 1449, column: 9, scope: !5287, atomGroup: 2, atomRank: 2)
!5290 = !DILocation(line: 0, scope: !5287)
!5291 = !DILocation(line: 1449, column: 9, scope: !5287, atomGroup: 2, atomRank: 1)
!5292 = !DILocation(line: 1450, column: 18, scope: !5293)
!5293 = distinct !DILexicalBlock(scope: !5294, file: !407, line: 1450, column: 13)
!5294 = distinct !DILexicalBlock(scope: !5287, file: !407, line: 1449, column: 175)
!5295 = !DILocation(line: 1450, column: 28, scope: !5293, atomGroup: 3, atomRank: 2)
!5296 = !DILocation(line: 1450, column: 28, scope: !5293, atomGroup: 3, atomRank: 1)
!5297 = !DILocation(line: 1451, column: 31, scope: !5298)
!5298 = distinct !DILexicalBlock(scope: !5293, file: !407, line: 1450, column: 34)
!5299 = !DILocation(line: 1451, column: 13, scope: !5298)
!5300 = !DILocation(line: 1453, column: 32, scope: !5294)
!5301 = !DILocation(line: 1452, column: 9, scope: !5298)
!5302 = !DILocation(line: 1453, column: 42, scope: !5294)
!5303 = !DILocation(line: 1453, column: 47, scope: !5294, atomGroup: 4, atomRank: 2)
!5304 = !DILocation(line: 1454, column: 5, scope: !5294)
!5305 = !DILocation(line: 1457, column: 1, scope: !5279, atomGroup: 6, atomRank: 1)
!5306 = distinct !DISubprogram(name: "BtlFx_TriggerObjReq1F", scope: !407, file: !407, line: 1460, type: !436, scopeLine: 1460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5307, keyInstructions: true)
!5307 = !{!5308, !5309}
!5308 = !DILocalVariable(name: "chr", arg: 1, scope: !5306, file: !407, line: 1460, type: !32)
!5309 = !DILocalVariable(name: "obj", scope: !5306, file: !407, line: 1461, type: !132)
!5310 = !DILocation(line: 0, scope: !5306)
!5311 = !DILocation(line: 1461, column: 34, scope: !5306, atomGroup: 1, atomRank: 2)
!5312 = !DILocation(line: 0, scope: !2532, inlinedAt: !5313)
!5313 = distinct !DILocation(line: 1463, column: 9, scope: !5314)
!5314 = distinct !DILexicalBlock(scope: !5306, file: !407, line: 1463, column: 9)
!5315 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5313)
!5316 = !DILocation(line: 1463, column: 9, scope: !5314, atomGroup: 2, atomRank: 2)
!5317 = !DILocation(line: 0, scope: !5314)
!5318 = !DILocation(line: 1463, column: 9, scope: !5314, atomGroup: 2, atomRank: 1)
!5319 = !DILocation(line: 1464, column: 18, scope: !5320)
!5320 = distinct !DILexicalBlock(scope: !5321, file: !407, line: 1464, column: 13)
!5321 = distinct !DILexicalBlock(scope: !5314, file: !407, line: 1463, column: 175)
!5322 = !DILocation(line: 1464, column: 28, scope: !5320, atomGroup: 3, atomRank: 2)
!5323 = !DILocation(line: 1464, column: 28, scope: !5320, atomGroup: 3, atomRank: 1)
!5324 = !DILocation(line: 1465, column: 31, scope: !5325)
!5325 = distinct !DILexicalBlock(scope: !5320, file: !407, line: 1464, column: 34)
!5326 = !DILocation(line: 1465, column: 13, scope: !5325)
!5327 = !DILocation(line: 1467, column: 32, scope: !5321)
!5328 = !DILocation(line: 1466, column: 9, scope: !5325)
!5329 = !DILocation(line: 1467, column: 42, scope: !5321)
!5330 = !DILocation(line: 1467, column: 47, scope: !5321, atomGroup: 4, atomRank: 2)
!5331 = !DILocation(line: 1468, column: 5, scope: !5321)
!5332 = !DILocation(line: 1471, column: 1, scope: !5306, atomGroup: 6, atomRank: 1)
!5333 = distinct !DISubprogram(name: "BtlFx_UpdateObjFlagReq3", scope: !407, file: !407, line: 1474, type: !436, scopeLine: 1474, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5334, keyInstructions: true)
!5334 = !{!5335, !5336}
!5335 = !DILocalVariable(name: "chr", arg: 1, scope: !5333, file: !407, line: 1474, type: !32)
!5336 = !DILocalVariable(name: "obj", scope: !5333, file: !407, line: 1475, type: !132)
!5337 = !DILocation(line: 0, scope: !5333)
!5338 = !DILocation(line: 1475, column: 34, scope: !5333, atomGroup: 1, atomRank: 2)
!5339 = !DILocation(line: 0, scope: !2558, inlinedAt: !5340)
!5340 = distinct !DILocation(line: 1477, column: 9, scope: !5341)
!5341 = distinct !DILexicalBlock(scope: !5333, file: !407, line: 1477, column: 9)
!5342 = !DILocation(line: 0, scope: !2532, inlinedAt: !5343)
!5343 = distinct !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !5340)
!5344 = !DILocation(line: 198, column: 18, scope: !2532, inlinedAt: !5343)
!5345 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5343)
!5346 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !5340, atomGroup: 2, atomRank: 2)
!5347 = !DILocation(line: 212, column: 9, scope: !2566, inlinedAt: !5340, atomGroup: 2, atomRank: 1)
!5348 = !DILocation(line: 0, scope: !2546, inlinedAt: !5349)
!5349 = distinct !DILocation(line: 213, column: 13, scope: !2575, inlinedAt: !5340)
!5350 = !DILocation(line: 205, column: 18, scope: !2546, inlinedAt: !5349)
!5351 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !5349)
!5352 = !DILocation(line: 1477, column: 9, scope: !5341, atomGroup: 2, atomRank: 2)
!5353 = !DILocation(line: 1477, column: 9, scope: !5341, atomGroup: 2, atomRank: 1)
!5354 = !DILocation(line: 1478, column: 28, scope: !5355)
!5355 = distinct !DILexicalBlock(scope: !5341, file: !407, line: 1477, column: 174)
!5356 = !DILocation(line: 1478, column: 34, scope: !5355)
!5357 = !DILocation(line: 1478, column: 48, scope: !5355, atomGroup: 3, atomRank: 2)
!5358 = !DILocation(line: 1478, column: 20, scope: !5355, atomGroup: 3, atomRank: 1)
!5359 = !DILocation(line: 198, column: 13, scope: !2532, inlinedAt: !5360)
!5360 = distinct !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !5361)
!5361 = distinct !DILocation(line: 1480, column: 9, scope: !5362)
!5362 = distinct !DILexicalBlock(scope: !5333, file: !407, line: 1480, column: 9)
!5363 = !DILocation(line: 1479, column: 5, scope: !5355)
!5364 = !DILocation(line: 0, scope: !2582, inlinedAt: !5361)
!5365 = !DILocation(line: 0, scope: !2532, inlinedAt: !5360)
!5366 = !DILocation(line: 222, column: 10, scope: !2590, inlinedAt: !5361, atomGroup: 2, atomRank: 2)
!5367 = !DILocation(line: 222, column: 9, scope: !2590, inlinedAt: !5361, atomGroup: 2, atomRank: 1)
!5368 = !DILocation(line: 0, scope: !2546, inlinedAt: !5369)
!5369 = distinct !DILocation(line: 223, column: 13, scope: !2599, inlinedAt: !5361)
!5370 = !DILocation(line: 205, column: 18, scope: !2546, inlinedAt: !5369)
!5371 = !DILocation(line: 205, column: 13, scope: !2546, inlinedAt: !5369)
!5372 = !DILocation(line: 1480, column: 9, scope: !5362, atomGroup: 4, atomRank: 2)
!5373 = !DILocation(line: 1480, column: 9, scope: !5362, atomGroup: 4, atomRank: 1)
!5374 = !DILocation(line: 1481, column: 28, scope: !5375)
!5375 = distinct !DILexicalBlock(scope: !5362, file: !407, line: 1480, column: 178)
!5376 = !DILocation(line: 1481, column: 34, scope: !5375)
!5377 = !DILocation(line: 1481, column: 48, scope: !5375, atomGroup: 5, atomRank: 2)
!5378 = !DILocation(line: 1481, column: 20, scope: !5375, atomGroup: 5, atomRank: 1)
!5379 = !DILocation(line: 1482, column: 5, scope: !5375)
!5380 = !DILocation(line: 1483, column: 1, scope: !5333, atomGroup: 6, atomRank: 1)
!5381 = distinct !DISubprogram(name: "BtlFx_UpdateOccludedFlag", scope: !407, file: !407, line: 1486, type: !436, scopeLine: 1486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5382, keyInstructions: true)
!5382 = !{!5383, !5384, !5385}
!5383 = !DILocalVariable(name: "chr", arg: 1, scope: !5381, file: !407, line: 1486, type: !32)
!5384 = !DILocalVariable(name: "obj", scope: !5381, file: !407, line: 1487, type: !132)
!5385 = !DILocalVariable(name: "on", scope: !5381, file: !407, line: 1488, type: !31)
!5386 = !DILocation(line: 0, scope: !5381)
!5387 = !DILocation(line: 1487, column: 34, scope: !5381, atomGroup: 1, atomRank: 2)
!5388 = !DILocation(line: 1490, column: 14, scope: !5389)
!5389 = distinct !DILexicalBlock(scope: !5381, file: !407, line: 1490, column: 9)
!5390 = !DILocation(line: 1490, column: 23, scope: !5389, atomGroup: 3, atomRank: 2)
!5391 = !DILocation(line: 1490, column: 23, scope: !5389, atomGroup: 3, atomRank: 1)
!5392 = !DILocation(line: 1491, column: 15, scope: !5393)
!5393 = distinct !DILexicalBlock(scope: !5389, file: !407, line: 1490, column: 29)
!5394 = !DILocation(line: 1491, column: 14, scope: !5393)
!5395 = !DILocation(line: 1493, column: 9, scope: !5396, atomGroup: 5, atomRank: 1)
!5396 = distinct !DILexicalBlock(scope: !5381, file: !407, line: 1493, column: 9)
!5397 = !DILocation(line: 1494, column: 14, scope: !5398)
!5398 = distinct !DILexicalBlock(scope: !5396, file: !407, line: 1493, column: 13)
!5399 = !DILocation(line: 1494, column: 20, scope: !5398)
!5400 = !DILocation(line: 1494, column: 20, scope: !5398, atomGroup: 6, atomRank: 2)
!5401 = !DILocation(line: 1494, column: 20, scope: !5398, atomGroup: 6, atomRank: 1)
!5402 = !DILocation(line: 1495, column: 5, scope: !5398)
!5403 = !DILocation(line: 1496, column: 14, scope: !5404)
!5404 = distinct !DILexicalBlock(scope: !5396, file: !407, line: 1495, column: 12)
!5405 = !DILocation(line: 1496, column: 20, scope: !5404)
!5406 = !DILocation(line: 1496, column: 20, scope: !5404, atomGroup: 7, atomRank: 2)
!5407 = !DILocation(line: 1496, column: 20, scope: !5404, atomGroup: 7, atomRank: 1)
!5408 = !DILocation(line: 1498, column: 1, scope: !5381, atomGroup: 8, atomRank: 1)
!5409 = distinct !DISubprogram(name: "BtlFx_UpdateObjCmdFlag137", scope: !407, file: !407, line: 1501, type: !436, scopeLine: 1501, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5410, keyInstructions: true)
!5410 = !{!5411, !5412}
!5411 = !DILocalVariable(name: "chr", arg: 1, scope: !5409, file: !407, line: 1501, type: !32)
!5412 = !DILocalVariable(name: "obj", scope: !5409, file: !407, line: 1502, type: !132)
!5413 = !DILocation(line: 0, scope: !5409)
!5414 = !DILocation(line: 1502, column: 34, scope: !5409, atomGroup: 1, atomRank: 2)
!5415 = !DILocation(line: 1504, column: 9, scope: !5416)
!5416 = distinct !DILexicalBlock(scope: !5409, file: !407, line: 1504, column: 9)
!5417 = !DILocation(line: 1504, column: 9, scope: !5416, atomGroup: 2, atomRank: 2)
!5418 = !DILocation(line: 0, scope: !5416)
!5419 = !DILocation(line: 1504, column: 9, scope: !5416, atomGroup: 2, atomRank: 1)
!5420 = !DILocation(line: 1506, column: 16, scope: !5421)
!5421 = distinct !DILexicalBlock(scope: !5416, file: !407, line: 1506, column: 16)
!5422 = !DILocation(line: 1506, column: 40, scope: !5421, atomGroup: 3, atomRank: 2)
!5423 = !DILocation(line: 1506, column: 40, scope: !5421, atomGroup: 3, atomRank: 1)
!5424 = !DILocation(line: 1509, column: 1, scope: !5409, atomGroup: 4, atomRank: 1)
!5425 = !DISubprogram(name: "BtlObj_SetEyeFrame", scope: !407, file: !407, line: 1096, type: !5277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5426 = !DISubprogram(name: "BtlObj_GetEyeFrame", scope: !407, file: !407, line: 1098, type: !5427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5427 = !DISubroutineType(types: !5428)
!5428 = !{!31, !372}
!5429 = distinct !DISubprogram(name: "BtlFx_UpdateSubStateFlag96", scope: !407, file: !407, line: 1512, type: !436, scopeLine: 1512, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5430, keyInstructions: true)
!5430 = !{!5431, !5432, !5433}
!5431 = !DILocalVariable(name: "chr", arg: 1, scope: !5429, file: !407, line: 1512, type: !32)
!5432 = !DILocalVariable(name: "obj", scope: !5429, file: !407, line: 1513, type: !132)
!5433 = !DILocalVariable(name: "state", scope: !5429, file: !407, line: 1514, type: !31)
!5434 = !DILocation(line: 0, scope: !5429)
!5435 = !DILocation(line: 1516, column: 9, scope: !5436)
!5436 = distinct !DILexicalBlock(scope: !5429, file: !407, line: 1516, column: 9)
!5437 = !DILocation(line: 1516, column: 9, scope: !5436, atomGroup: 1, atomRank: 2)
!5438 = !DILocation(line: 0, scope: !5436)
!5439 = !DILocation(line: 1516, column: 9, scope: !5436, atomGroup: 1, atomRank: 1)
!5440 = !DILocation(line: 1519, column: 24, scope: !5441, atomGroup: 4, atomRank: 1)
!5441 = distinct !DILexicalBlock(scope: !5442, file: !407, line: 1519, column: 13)
!5442 = distinct !DILexicalBlock(scope: !5436, file: !407, line: 1516, column: 175)
!5443 = !DILocation(line: 1524, column: 38, scope: !5444, atomGroup: 7, atomRank: 2)
!5444 = distinct !DILexicalBlock(scope: !5445, file: !407, line: 1524, column: 13)
!5445 = distinct !DILexicalBlock(scope: !5436, file: !407, line: 1522, column: 12)
!5446 = !DILocation(line: 1524, column: 38, scope: !5444, atomGroup: 7, atomRank: 1)
!5447 = !DILocation(line: 1528, column: 1, scope: !5429, atomGroup: 8, atomRank: 1)
!5448 = !DISubprogram(name: "BtlObj_GetMouthMode", scope: !407, file: !407, line: 1097, type: !5427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5449 = !DISubprogram(name: "BtlObj_SetSubState", scope: !407, file: !407, line: 1099, type: !4074, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5450 = distinct !DISubprogram(name: "BtlFx_UpdateObjFlag80", scope: !407, file: !407, line: 1531, type: !436, scopeLine: 1531, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5451, keyInstructions: true)
!5451 = !{!5452, !5453, !5454}
!5452 = !DILocalVariable(name: "chr", arg: 1, scope: !5450, file: !407, line: 1531, type: !32)
!5453 = !DILocalVariable(name: "obj", scope: !5450, file: !407, line: 1532, type: !132)
!5454 = !DILocalVariable(name: "on", scope: !5450, file: !407, line: 1533, type: !31)
!5455 = !DILocation(line: 0, scope: !5450)
!5456 = !DILocation(line: 1532, column: 34, scope: !5450, atomGroup: 1, atomRank: 2)
!5457 = !DILocation(line: 1535, column: 9, scope: !5458)
!5458 = distinct !DILexicalBlock(scope: !5450, file: !407, line: 1535, column: 9)
!5459 = !DILocation(line: 1535, column: 32, scope: !5458)
!5460 = !DILocation(line: 1535, column: 32, scope: !5458, atomGroup: 3, atomRank: 2)
!5461 = !DILocation(line: 1535, column: 32, scope: !5458, atomGroup: 3, atomRank: 1)
!5462 = !DILocation(line: 1536, column: 14, scope: !5463)
!5463 = distinct !DILexicalBlock(scope: !5458, file: !407, line: 1535, column: 44)
!5464 = !DILocation(line: 1536, column: 189, scope: !5463, atomGroup: 4, atomRank: 3)
!5465 = !DILocation(line: 1538, column: 9, scope: !5466, atomGroup: 5, atomRank: 1)
!5466 = distinct !DILexicalBlock(scope: !5450, file: !407, line: 1538, column: 9)
!5467 = !DILocation(line: 1539, column: 44, scope: !5468)
!5468 = distinct !DILexicalBlock(scope: !5469, file: !407, line: 1539, column: 13)
!5469 = distinct !DILexicalBlock(scope: !5466, file: !407, line: 1538, column: 13)
!5470 = !DILocation(line: 1539, column: 14, scope: !5468)
!5471 = !DILocation(line: 1539, column: 50, scope: !5468)
!5472 = !DILocation(line: 1539, column: 58, scope: !5468, atomGroup: 6, atomRank: 2)
!5473 = !DILocation(line: 1539, column: 58, scope: !5468, atomGroup: 6, atomRank: 1)
!5474 = !DILocation(line: 1540, column: 24, scope: !5475, atomGroup: 7, atomRank: 2)
!5475 = distinct !DILexicalBlock(scope: !5468, file: !407, line: 1539, column: 67)
!5476 = !DILocation(line: 1540, column: 24, scope: !5475, atomGroup: 7, atomRank: 1)
!5477 = !DILocation(line: 1541, column: 9, scope: !5475)
!5478 = !DILocation(line: 1543, column: 44, scope: !5479)
!5479 = distinct !DILexicalBlock(scope: !5480, file: !407, line: 1543, column: 13)
!5480 = distinct !DILexicalBlock(scope: !5466, file: !407, line: 1542, column: 12)
!5481 = !DILocation(line: 1543, column: 14, scope: !5479)
!5482 = !DILocation(line: 1543, column: 50, scope: !5479)
!5483 = !DILocation(line: 1543, column: 58, scope: !5479, atomGroup: 8, atomRank: 2)
!5484 = !DILocation(line: 1543, column: 58, scope: !5479, atomGroup: 8, atomRank: 1)
!5485 = !DILocation(line: 1544, column: 24, scope: !5486, atomGroup: 9, atomRank: 2)
!5486 = distinct !DILexicalBlock(scope: !5479, file: !407, line: 1543, column: 67)
!5487 = !DILocation(line: 1544, column: 24, scope: !5486, atomGroup: 9, atomRank: 1)
!5488 = !DILocation(line: 1545, column: 9, scope: !5486)
!5489 = !DILocation(line: 1547, column: 1, scope: !5450, atomGroup: 10, atomRank: 1)
!5490 = distinct !DISubprogram(name: "BtlFx_FireKiBlast", scope: !407, file: !407, line: 1561, type: !436, scopeLine: 1561, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5491, keyInstructions: true)
!5491 = !{!5492, !5493, !5494, !5495, !5496, !5497, !5498, !5499, !5500, !5501, !5502, !5510, !5513, !5516}
!5492 = !DILocalVariable(name: "chr", arg: 1, scope: !5490, file: !407, line: 1561, type: !32)
!5493 = !DILocalVariable(name: "arg", scope: !5490, file: !407, line: 1562, type: !374)
!5494 = !DILocalVariable(name: "hitPos", scope: !5490, file: !407, line: 1563, type: !19)
!5495 = !DILocalVariable(name: "dir", scope: !5490, file: !407, line: 1564, type: !19)
!5496 = !DILocalVariable(name: "code", scope: !5490, file: !407, line: 1565, type: !31)
!5497 = !DILocalVariable(name: "obj", scope: !5490, file: !407, line: 1566, type: !132)
!5498 = !DILocalVariable(name: "react", scope: !5490, file: !407, line: 1567, type: !31)
!5499 = !DILocalVariable(name: "count", scope: !5490, file: !407, line: 1568, type: !31)
!5500 = !DILocalVariable(name: "i", scope: !5490, file: !407, line: 1569, type: !31)
!5501 = !DILocalVariable(name: "speed", scope: !5490, file: !407, line: 1570, type: !53)
!5502 = !DILocalVariable(name: "d", scope: !5503, file: !407, line: 1671, type: !53)
!5503 = distinct !DILexicalBlock(scope: !5504, file: !407, line: 1670, column: 184)
!5504 = distinct !DILexicalBlock(scope: !5505, file: !407, line: 1670, column: 21)
!5505 = distinct !DILexicalBlock(scope: !5506, file: !407, line: 1651, column: 28)
!5506 = distinct !DILexicalBlock(scope: !5507, file: !407, line: 1649, column: 37)
!5507 = distinct !DILexicalBlock(scope: !5508, file: !407, line: 1649, column: 9)
!5508 = distinct !DILexicalBlock(scope: !5509, file: !407, line: 1572, column: 172)
!5509 = distinct !DILexicalBlock(scope: !5490, file: !407, line: 1572, column: 9)
!5510 = !DILocalVariable(name: "back", scope: !5511, file: !407, line: 1687, type: !31)
!5511 = distinct !DILexicalBlock(scope: !5512, file: !407, line: 1686, column: 28)
!5512 = distinct !DILexicalBlock(scope: !5503, file: !407, line: 1680, column: 25)
!5513 = !DILocalVariable(name: "__r2l48", scope: !5514, file: !407, line: 1730, type: !12)
!5514 = distinct !DILexicalBlock(scope: !5515, file: !407, line: 1730, column: 14)
!5515 = distinct !DILexicalBlock(scope: !5508, file: !407, line: 1724, column: 27)
!5516 = !DILocalVariable(name: "__r2l49", scope: !5514, file: !407, line: 1730, type: !32)
!5517 = distinct !DIAssignID()
!5518 = !DILocation(line: 0, scope: !5490)
!5519 = distinct !DIAssignID()
!5520 = distinct !DIAssignID()
!5521 = !DILocation(line: 1562, column: 5, scope: !5490)
!5522 = !DILocation(line: 1563, column: 5, scope: !5490)
!5523 = !DILocation(line: 1564, column: 5, scope: !5490)
!5524 = !DILocation(line: 1566, column: 34, scope: !5490, atomGroup: 1, atomRank: 2)
!5525 = !DILocation(line: 1572, column: 9, scope: !5509)
!5526 = !DILocation(line: 1572, column: 9, scope: !5509, atomGroup: 2, atomRank: 2)
!5527 = !DILocation(line: 1572, column: 9, scope: !5509, atomGroup: 2, atomRank: 1)
!5528 = !DILocation(line: 1573, column: 17, scope: !5508, atomGroup: 3, atomRank: 2)
!5529 = !DILocation(line: 1574, column: 179, scope: !5508)
!5530 = !DILocation(line: 1574, column: 156, scope: !5508)
!5531 = !DILocation(line: 1574, column: 16, scope: !5508, atomGroup: 4, atomRank: 2)
!5532 = !DILocation(line: 1575, column: 34, scope: !5508)
!5533 = !DILocation(line: 1575, column: 9, scope: !5508)
!5534 = !DILocation(line: 1576, column: 17, scope: !5508, atomGroup: 5, atomRank: 2)
!5535 = !DILocation(line: 1580, column: 20, scope: !5508, atomGroup: 8, atomRank: 2)
!5536 = !DILocation(line: 1580, column: 13, scope: !5508)
!5537 = !DILocation(line: 1580, column: 18, scope: !5508, atomGroup: 8, atomRank: 1)
!5538 = distinct !DIAssignID()
!5539 = !DILocation(line: 1581, column: 27, scope: !5508)
!5540 = !DILocation(line: 1581, column: 27, scope: !5508, atomGroup: 9, atomRank: 3)
!5541 = !DILocation(line: 1581, column: 22, scope: !5508, atomGroup: 9, atomRank: 2)
!5542 = !DILocation(line: 1581, column: 13, scope: !5508)
!5543 = !DILocation(line: 1581, column: 20, scope: !5508, atomGroup: 9, atomRank: 1)
!5544 = distinct !DIAssignID()
!5545 = !DILocation(line: 1582, column: 13, scope: !5508)
!5546 = !DILocation(line: 1582, column: 19, scope: !5508, atomGroup: 10, atomRank: 1)
!5547 = distinct !DIAssignID()
!5548 = !DILocation(line: 1583, column: 26, scope: !5508)
!5549 = !DILocation(line: 1583, column: 26, scope: !5508, atomGroup: 11, atomRank: 3)
!5550 = !DILocation(line: 1583, column: 21, scope: !5508, atomGroup: 11, atomRank: 2)
!5551 = !DILocation(line: 1583, column: 13, scope: !5508)
!5552 = !DILocation(line: 1583, column: 19, scope: !5508, atomGroup: 11, atomRank: 1)
!5553 = distinct !DIAssignID()
!5554 = !DILocation(line: 1584, column: 20, scope: !5508, atomGroup: 12, atomRank: 3)
!5555 = !DILocation(line: 1584, column: 20, scope: !5508, atomGroup: 12, atomRank: 2)
!5556 = !DILocation(line: 1584, column: 13, scope: !5508)
!5557 = !DILocation(line: 1584, column: 18, scope: !5508, atomGroup: 12, atomRank: 1)
!5558 = distinct !DIAssignID()
!5559 = !DILocation(line: 1585, column: 21, scope: !5508, atomGroup: 13, atomRank: 3)
!5560 = !DILocation(line: 1585, column: 21, scope: !5508, atomGroup: 13, atomRank: 2)
!5561 = !DILocation(line: 1585, column: 13, scope: !5508)
!5562 = !DILocation(line: 1585, column: 19, scope: !5508, atomGroup: 13, atomRank: 1)
!5563 = distinct !DIAssignID()
!5564 = !DILocation(line: 1586, column: 21, scope: !5508, atomGroup: 14, atomRank: 3)
!5565 = !DILocation(line: 1586, column: 21, scope: !5508, atomGroup: 14, atomRank: 2)
!5566 = !DILocation(line: 1586, column: 13, scope: !5508)
!5567 = !DILocation(line: 1586, column: 19, scope: !5508, atomGroup: 14, atomRank: 1)
!5568 = distinct !DIAssignID()
!5569 = !DILocation(line: 1587, column: 21, scope: !5508, atomGroup: 15, atomRank: 3)
!5570 = !DILocation(line: 1587, column: 21, scope: !5508, atomGroup: 15, atomRank: 2)
!5571 = !DILocation(line: 1587, column: 13, scope: !5508)
!5572 = !DILocation(line: 1587, column: 19, scope: !5508, atomGroup: 15, atomRank: 1)
!5573 = distinct !DIAssignID()
!5574 = !DILocation(line: 1588, column: 21, scope: !5508, atomGroup: 16, atomRank: 2)
!5575 = !DILocation(line: 1588, column: 13, scope: !5508)
!5576 = !DILocation(line: 1588, column: 19, scope: !5508, atomGroup: 16, atomRank: 1)
!5577 = distinct !DIAssignID()
!5578 = !DILocation(line: 1589, column: 21, scope: !5508, atomGroup: 17, atomRank: 2)
!5579 = !DILocation(line: 1589, column: 13, scope: !5508)
!5580 = !DILocation(line: 1589, column: 19, scope: !5508, atomGroup: 17, atomRank: 1)
!5581 = distinct !DIAssignID()
!5582 = !DILocation(line: 1590, column: 21, scope: !5508, atomGroup: 18, atomRank: 2)
!5583 = !DILocation(line: 1590, column: 13, scope: !5508)
!5584 = !DILocation(line: 1590, column: 19, scope: !5508, atomGroup: 18, atomRank: 1)
!5585 = distinct !DIAssignID()
!5586 = !DILocation(line: 1591, column: 21, scope: !5508, atomGroup: 19, atomRank: 2)
!5587 = !DILocation(line: 1591, column: 13, scope: !5508)
!5588 = !DILocation(line: 1591, column: 19, scope: !5508, atomGroup: 19, atomRank: 1)
!5589 = distinct !DIAssignID()
!5590 = !DILocation(line: 1592, column: 13, scope: !5508)
!5591 = !DILocation(line: 1592, column: 19, scope: !5508, atomGroup: 20, atomRank: 1)
!5592 = distinct !DIAssignID()
!5593 = !DILocation(line: 1593, column: 13, scope: !5508)
!5594 = !DILocation(line: 1593, column: 19, scope: !5508, atomGroup: 21, atomRank: 1)
!5595 = distinct !DIAssignID()
!5596 = !DILocation(line: 1594, column: 22, scope: !5508)
!5597 = !DILocation(line: 1594, column: 47, scope: !5508)
!5598 = !DILocation(line: 1594, column: 53, scope: !5508, atomGroup: 22, atomRank: 2)
!5599 = !DILocation(line: 1594, column: 13, scope: !5508)
!5600 = !DILocation(line: 1594, column: 19, scope: !5508, atomGroup: 22, atomRank: 1)
!5601 = distinct !DIAssignID()
!5602 = !DILocation(line: 1595, column: 21, scope: !5508, atomGroup: 23, atomRank: 3)
!5603 = !DILocation(line: 1595, column: 21, scope: !5508, atomGroup: 23, atomRank: 2)
!5604 = !DILocation(line: 1595, column: 13, scope: !5508)
!5605 = !DILocation(line: 1595, column: 19, scope: !5508, atomGroup: 23, atomRank: 1)
!5606 = distinct !DIAssignID()
!5607 = !DILocation(line: 0, scope: !5608)
!5608 = distinct !DILexicalBlock(scope: !5508, file: !407, line: 1596, column: 28)
!5609 = !DILocation(line: 1596, column: 9, scope: !5508, atomGroup: 24, atomRank: 1)
!5610 = distinct !DIAssignID()
!5611 = !DILocation(line: 1637, column: 13, scope: !5612)
!5612 = distinct !DILexicalBlock(scope: !5508, file: !407, line: 1637, column: 13)
!5613 = !DILocation(line: 1637, column: 13, scope: !5612, atomGroup: 51, atomRank: 2)
!5614 = !DILocation(line: 1637, column: 13, scope: !5612, atomGroup: 51, atomRank: 1)
!5615 = !DILocation(line: 1638, column: 13, scope: !5616, atomGroup: 52, atomRank: 1)
!5616 = distinct !DILexicalBlock(scope: !5612, file: !407, line: 1637, column: 43)
!5617 = distinct !DIAssignID()
!5618 = !DILocation(line: 1646, column: 17, scope: !5619, atomGroup: 56, atomRank: 1)
!5619 = distinct !DILexicalBlock(scope: !5616, file: !407, line: 1638, column: 32)
!5620 = !DILocation(line: 0, scope: !5619)
!5621 = !DILocation(line: 1649, column: 9, scope: !5508, atomGroup: 958, atomRank: 1)
!5622 = !DILocation(line: 1650, column: 13, scope: !5506)
!5623 = !DILocation(line: 1651, column: 13, scope: !5506, atomGroup: 60, atomRank: 1)
!5624 = !DILocation(line: 1655, column: 25, scope: !5505, atomGroup: 61, atomRank: 2)
!5625 = !DILocation(line: 1656, column: 49, scope: !5626)
!5626 = distinct !DILexicalBlock(scope: !5505, file: !407, line: 1656, column: 21)
!5627 = !DILocation(line: 1656, column: 23, scope: !5626)
!5628 = !DILocation(line: 1656, column: 56, scope: !5626)
!5629 = !DILocation(line: 1656, column: 72, scope: !5626, atomGroup: 62, atomRank: 2)
!5630 = !DILocation(line: 0, scope: !5626)
!5631 = distinct !DIAssignID()
!5632 = distinct !DIAssignID()
!5633 = !DILocation(line: 1663, column: 31, scope: !5505)
!5634 = !DILocation(line: 1663, column: 47, scope: !5505)
!5635 = !DILocation(line: 1663, column: 64, scope: !5505)
!5636 = !DILocation(line: 1663, column: 27, scope: !5505)
!5637 = !DILocation(line: 1663, column: 27, scope: !5505, atomGroup: 67, atomRank: 2)
!5638 = !DILocation(line: 1663, column: 27, scope: !5505, atomGroup: 67, atomRank: 1)
!5639 = distinct !DIAssignID()
!5640 = !DILocation(line: 1664, column: 17, scope: !5505, atomGroup: 68, atomRank: 1)
!5641 = !DILocation(line: 1670, column: 21, scope: !5504)
!5642 = !DILocation(line: 1670, column: 21, scope: !5504, atomGroup: 69, atomRank: 2)
!5643 = !DILocation(line: 1670, column: 21, scope: !5504, atomGroup: 69, atomRank: 1)
!5644 = !DILocation(line: 1671, column: 29, scope: !5503)
!5645 = !DILocation(line: 1671, column: 53, scope: !5503)
!5646 = !DILocation(line: 1671, column: 75, scope: !5503)
!5647 = !DILocation(line: 1671, column: 69, scope: !5503)
!5648 = !DILocation(line: 1671, column: 87, scope: !5503)
!5649 = !DILocation(line: 1671, column: 81, scope: !5503, atomGroup: 70, atomRank: 2)
!5650 = !DILocation(line: 0, scope: !5503)
!5651 = !DILocation(line: 1673, column: 23, scope: !5503, atomGroup: 71, atomRank: 2)
!5652 = !DILocation(line: 1674, column: 27, scope: !5653, atomGroup: 72, atomRank: 2)
!5653 = distinct !DILexicalBlock(scope: !5503, file: !407, line: 1674, column: 25)
!5654 = !DILocation(line: 1674, column: 27, scope: !5653, atomGroup: 72, atomRank: 1)
!5655 = !DILocation(line: 1677, column: 27, scope: !5656, atomGroup: 74, atomRank: 2)
!5656 = distinct !DILexicalBlock(scope: !5503, file: !407, line: 1677, column: 25)
!5657 = !DILocation(line: 1677, column: 27, scope: !5656, atomGroup: 74, atomRank: 1)
!5658 = !DILocation(line: 1680, column: 31, scope: !5512, atomGroup: 76, atomRank: 1)
!5659 = !DILocation(line: 1681, column: 40, scope: !5660, atomGroup: 77, atomRank: 2)
!5660 = distinct !DILexicalBlock(scope: !5512, file: !407, line: 1680, column: 37)
!5661 = !DILocation(line: 1681, column: 31, scope: !5660, atomGroup: 77, atomRank: 1)
!5662 = distinct !DIAssignID()
!5663 = !DILocation(line: 1682, column: 31, scope: !5660, atomGroup: 78, atomRank: 1)
!5664 = distinct !DIAssignID()
!5665 = !DILocation(line: 1683, column: 41, scope: !5660)
!5666 = !DILocation(line: 1683, column: 33, scope: !5660, atomGroup: 79, atomRank: 2)
!5667 = !DILocation(line: 1683, column: 31, scope: !5660, atomGroup: 79, atomRank: 1)
!5668 = distinct !DIAssignID()
!5669 = !DILocation(line: 1684, column: 25, scope: !5660)
!5670 = !DILocation(line: 1685, column: 25, scope: !5660)
!5671 = !DILocation(line: 1686, column: 21, scope: !5660)
!5672 = !DILocation(line: 1700, column: 36, scope: !5673)
!5673 = distinct !DILexicalBlock(scope: !5511, file: !407, line: 1689, column: 40)
!5674 = !DILocation(line: 1700, column: 61, scope: !5673, atomGroup: 86, atomRank: 3)
!5675 = !DILocation(line: 0, scope: !5511)
!5676 = !DILocation(line: 1703, column: 29, scope: !5677, atomGroup: 956, atomRank: 1)
!5677 = distinct !DILexicalBlock(scope: !5511, file: !407, line: 1703, column: 29)
!5678 = !DILocation(line: 1691, column: 36, scope: !5673)
!5679 = !DILocation(line: 1691, column: 201, scope: !5673, atomGroup: 82, atomRank: 3)
!5680 = !DILocation(line: 1692, column: 29, scope: !5673)
!5681 = !DILocation(line: 1703, column: 29, scope: !5677, atomGroup: 88, atomRank: 1)
!5682 = !DILocation(line: 1704, column: 62, scope: !5683)
!5683 = distinct !DILexicalBlock(scope: !5677, file: !407, line: 1703, column: 35)
!5684 = !DILocation(line: 1704, column: 29, scope: !5683)
!5685 = !DILocation(line: 1705, column: 25, scope: !5683)
!5686 = !DILocation(line: 1706, column: 29, scope: !5687)
!5687 = distinct !DILexicalBlock(scope: !5677, file: !407, line: 1705, column: 32)
!5688 = !DILocation(line: 1712, column: 21, scope: !5689)
!5689 = distinct !DILexicalBlock(scope: !5506, file: !407, line: 1712, column: 17)
!5690 = !DILocation(line: 1712, column: 26, scope: !5689, atomGroup: 90, atomRank: 1)
!5691 = !DILocation(line: 1713, column: 17, scope: !5692)
!5692 = distinct !DILexicalBlock(scope: !5689, file: !407, line: 1712, column: 32)
!5693 = !DILocation(line: 1714, column: 13, scope: !5692)
!5694 = !DILocation(line: 1715, column: 17, scope: !5695)
!5695 = distinct !DILexicalBlock(scope: !5696, file: !407, line: 1714, column: 39)
!5696 = distinct !DILexicalBlock(scope: !5689, file: !407, line: 1714, column: 24)
!5697 = !DILocation(line: 1716, column: 13, scope: !5695)
!5698 = !DILocation(line: 1717, column: 17, scope: !5699)
!5699 = distinct !DILexicalBlock(scope: !5700, file: !407, line: 1716, column: 39)
!5700 = distinct !DILexicalBlock(scope: !5696, file: !407, line: 1716, column: 24)
!5701 = !DILocation(line: 1718, column: 13, scope: !5699)
!5702 = !DILocation(line: 1719, column: 17, scope: !5703)
!5703 = distinct !DILexicalBlock(scope: !5704, file: !407, line: 1718, column: 39)
!5704 = distinct !DILexicalBlock(scope: !5700, file: !407, line: 1718, column: 24)
!5705 = !DILocation(line: 1720, column: 13, scope: !5703)
!5706 = !DILocation(line: 1721, column: 17, scope: !5707)
!5707 = distinct !DILexicalBlock(scope: !5704, file: !407, line: 1720, column: 20)
!5708 = !DILocation(line: 1649, column: 33, scope: !5507, atomGroup: 94, atomRank: 2)
!5709 = !DILocation(line: 1649, column: 23, scope: !5507, atomGroup: 58, atomRank: 1)
!5710 = !DILocation(line: 1649, column: 9, scope: !5508, atomGroup: 59, atomRank: 1)
!5711 = distinct !{!5711, !5712, !5713}
!5712 = !DILocation(line: 1649, column: 9, scope: !5508)
!5713 = !DILocation(line: 1723, column: 9, scope: !5508)
!5714 = !DILocation(line: 1724, column: 21, scope: !5508, atomGroup: 96, atomRank: 3)
!5715 = !DILocation(line: 1724, column: 9, scope: !5508, atomGroup: 96, atomRank: 1)
!5716 = !DILocation(line: 1730, column: 39, scope: !5514)
!5717 = !DILocation(line: 1730, column: 59, scope: !5514, atomGroup: 98, atomRank: 2)
!5718 = !DILocation(line: 0, scope: !5514)
!5719 = !DILocation(line: 1731, column: 13, scope: !5515, atomGroup: 100, atomRank: 1)
!5720 = !DILocation(line: 0, scope: !5515)
!5721 = !DILocation(line: 1733, column: 9, scope: !5508)
!5722 = !DILocation(line: 1734, column: 5, scope: !5508)
!5723 = !DILocation(line: 1735, column: 1, scope: !5490)
!5724 = !DILocation(line: 1735, column: 1, scope: !5490, atomGroup: 101, atomRank: 1)
!5725 = !DISubprogram(name: "BtlKiBlast_GetUnk31", scope: !407, file: !407, line: 1110, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5726 = !DISubprogram(name: "BtlObjAnim_GetEventArg", scope: !407, file: !407, line: 1114, type: !5727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5727 = !DISubroutineType(types: !5728)
!5728 = !{!31, !372, !361}
!5729 = !DISubprogram(name: "BtlKiBlast_GetHits", scope: !407, file: !407, line: 1111, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5730 = !DISubprogram(name: "BtlKiBlast_GetCurrentKind", scope: !407, file: !407, line: 1105, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5731 = !DISubprogram(name: "BtlKiBlast_GetFrames", scope: !407, file: !407, line: 1109, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5732 = !DISubprogram(name: "BtlKiBlast_GetSpeed", scope: !407, file: !407, line: 1107, type: !5733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5733 = !DISubroutineType(types: !5734)
!5734 = !{!53, !32}
!5735 = !DISubprogram(name: "BtlKiBlast_GetTurnRate", scope: !407, file: !407, line: 1108, type: !5733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5736 = !DISubprogram(name: "BtlKiBlast_GetUnk28", scope: !407, file: !407, line: 1112, type: !5733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5737 = !DISubprogram(name: "BtlKiBlast_GetUnk2C", scope: !407, file: !407, line: 1113, type: !5733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5738 = !DISubprogram(name: "BtlKiBlast_GetFlags", scope: !407, file: !407, line: 1106, type: !209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5739 = !DISubprogram(name: "BtlAct_GetHeight", scope: !407, file: !407, line: 1103, type: !5733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5740 = !DISubprogram(name: "BtlChar_RandF", scope: !407, file: !407, line: 1140, type: !5741, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5741 = !DISubroutineType(types: !5742)
!5742 = !{!53}
!5743 = !DISubprogram(name: "BtlOpp_GetDistance", scope: !407, file: !407, line: 1101, type: !5733, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5744 = !DISubprogram(name: "Vec3_Normalize", scope: !407, file: !407, line: 1117, type: !3563, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5745 = !DISubprogram(name: "Vec3_RotateAxis", scope: !407, file: !407, line: 1118, type: !5251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5746 = !DISubprogram(name: "BtlChar_ToggleHeldFlag", scope: !407, file: !407, line: 1102, type: !127, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5747 = !DISubprogram(name: "Vec3_RotateY", scope: !407, file: !407, line: 1119, type: !3318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5748 = !DISubprogram(name: "EftDisc_SpawnFromNode", scope: !407, file: !407, line: 1121, type: !5749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5749 = !DISubroutineType(types: !5750)
!5750 = !{null, !5751}
!5751 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !374, size: 64)
!5752 = !DISubprogram(name: "EftDisc_Throw", scope: !407, file: !407, line: 1120, type: !5749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5753 = !DISubprogram(name: "EftKiObj_Create", scope: !407, file: !407, line: 1135, type: !5754, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5754 = !DISubroutineType(types: !5755)
!5755 = !{null, !374}
!5756 = !DISubprogram(name: "EftKiBomb_Fire", scope: !407, file: !407, line: 1129, type: !5754, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5757 = !DISubprogram(name: "EftKiBlast_Fire", scope: !407, file: !407, line: 1123, type: !5754, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5758 = !DISubprogram(name: "BtlChar_SetSmallVibration", scope: !407, file: !407, line: 1142, type: !5759, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5759 = !DISubroutineType(types: !5760)
!5760 = !{null, !32, !53}
!5761 = distinct !DISubprogram(name: "Port_StoryChargeSpark", scope: !407, file: !407, line: 1739, type: !3911, scopeLine: 1739, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5762, keyInstructions: true)
!5762 = !{!5763, !5764, !5765, !5766, !5767}
!5763 = !DILocalVariable(name: "actor", arg: 1, scope: !5761, file: !407, line: 1739, type: !31)
!5764 = !DILocalVariable(name: "on", arg: 2, scope: !5761, file: !407, line: 1739, type: !31)
!5765 = !DILocalVariable(name: "c", scope: !5761, file: !407, line: 1740, type: !402)
!5766 = !DILocalVariable(name: "arg", scope: !5761, file: !407, line: 1740, type: !3609)
!5767 = !DILocalVariable(name: "ok", scope: !5768, file: !407, line: 1744, type: !12)
!5768 = distinct !DILexicalBlock(scope: !5761, file: !407, line: 1744, column: 2)
!5769 = distinct !DIAssignID()
!5770 = !DILocation(line: 0, scope: !5761)
!5771 = !DILocation(line: 1740, column: 50, scope: !5761, atomGroup: 1, atomRank: 3)
!5772 = !DILocation(line: 1740, column: 26, scope: !5761, atomGroup: 1, atomRank: 2)
!5773 = !DILocation(line: 1740, column: 69, scope: !5761)
!5774 = !DILocation(line: 1741, column: 6, scope: !5775, atomGroup: 2, atomRank: 2)
!5775 = distinct !DILexicalBlock(scope: !5761, file: !407, line: 1741, column: 5)
!5776 = !DILocation(line: 1741, column: 5, scope: !5775, atomGroup: 2, atomRank: 1)
!5777 = !DILocation(line: 1742, column: 6, scope: !5778, atomGroup: 4, atomRank: 2)
!5778 = distinct !DILexicalBlock(scope: !5761, file: !407, line: 1742, column: 5)
!5779 = !DILocation(line: 1742, column: 5, scope: !5778, atomGroup: 4, atomRank: 1)
!5780 = !DILocation(line: 1742, column: 33, scope: !5781)
!5781 = distinct !DILexicalBlock(scope: !5778, file: !407, line: 1742, column: 9)
!5782 = !DILocation(line: 1742, column: 10, scope: !5781)
!5783 = !DILocation(line: 1742, column: 40, scope: !5781, atomGroup: 5, atomRank: 1)
!5784 = !DILocation(line: 1743, column: 2, scope: !5761)
!5785 = !DILocation(line: 1743, column: 42, scope: !5761)
!5786 = !DILocation(line: 1743, column: 42, scope: !5761, atomGroup: 6, atomRank: 2)
!5787 = !DILocation(line: 1743, column: 33, scope: !5761)
!5788 = !DILocation(line: 1743, column: 38, scope: !5761, atomGroup: 6, atomRank: 1)
!5789 = distinct !DIAssignID()
!5790 = !DILocation(line: 1743, column: 52, scope: !5761)
!5791 = !DILocation(line: 1743, column: 56, scope: !5761, atomGroup: 7, atomRank: 1)
!5792 = distinct !DIAssignID()
!5793 = !DILocation(line: 1743, column: 70, scope: !5761)
!5794 = !DILocation(line: 1743, column: 71, scope: !5761, atomGroup: 8, atomRank: 1)
!5795 = distinct !DIAssignID()
!5796 = !DILocation(line: 1743, column: 96, scope: !5761, atomGroup: 9, atomRank: 2)
!5797 = !DILocation(line: 1743, column: 90, scope: !5761)
!5798 = !DILocation(line: 1743, column: 95, scope: !5761, atomGroup: 9, atomRank: 1)
!5799 = distinct !DIAssignID()
!5800 = !DILocation(line: 1743, column: 122, scope: !5761)
!5801 = !DILocation(line: 1743, column: 127, scope: !5761, atomGroup: 10, atomRank: 1)
!5802 = distinct !DIAssignID()
!5803 = !DILocation(line: 1744, column: 61, scope: !5768, atomGroup: 11, atomRank: 2)
!5804 = !DILocation(line: 0, scope: !5768)
!5805 = !DILocation(line: 1744, column: 132, scope: !5768)
!5806 = !DILocation(line: 1744, column: 142, scope: !5768)
!5807 = !DILocation(line: 1744, column: 88, scope: !5768)
!5808 = !DILocation(line: 1745, column: 1, scope: !5761)
!5809 = !DILocation(line: 1745, column: 1, scope: !5761, atomGroup: 12, atomRank: 1)
!5810 = !DISubprogram(name: "EftBlastCharge_Stop", scope: !407, file: !407, line: 1738, type: !367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5811 = distinct !DISubprogram(name: "Port_StoryPiercingBlood", scope: !407, file: !407, line: 1751, type: !3411, scopeLine: 1751, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5812, keyInstructions: true)
!5812 = !{!5813, !5814, !5815, !5816, !5817, !5818, !5819, !5820, !5821, !5822, !5823, !5824}
!5813 = !DILocalVariable(name: "actor", arg: 1, scope: !5811, file: !407, line: 1751, type: !12)
!5814 = !DILocalVariable(name: "caster", arg: 2, scope: !5811, file: !407, line: 1751, type: !12)
!5815 = !DILocalVariable(name: "c", scope: !5811, file: !407, line: 1755, type: !234)
!5816 = !DILocalVariable(name: "by", scope: !5811, file: !407, line: 1755, type: !234)
!5817 = !DILocalVariable(name: "at", scope: !5811, file: !407, line: 1755, type: !19)
!5818 = !DILocalVariable(name: "from", scope: !5811, file: !407, line: 1755, type: !19)
!5819 = !DILocalVariable(name: "d", scope: !5811, file: !407, line: 1755, type: !19)
!5820 = !DILocalVariable(name: "entry", scope: !5811, file: !407, line: 1755, type: !19)
!5821 = !DILocalVariable(name: "exit", scope: !5811, file: !407, line: 1755, type: !19)
!5822 = !DILocalVariable(name: "h", scope: !5811, file: !407, line: 1755, type: !24)
!5823 = !DILocalVariable(name: "len", scope: !5811, file: !407, line: 1755, type: !24)
!5824 = !DILocalVariable(name: "object", scope: !5811, file: !407, line: 1755, type: !12)
!5825 = distinct !DIAssignID()
!5826 = !DILocation(line: 0, scope: !5811)
!5827 = distinct !DIAssignID()
!5828 = distinct !DIAssignID()
!5829 = distinct !DIAssignID()
!5830 = distinct !DIAssignID()
!5831 = !DILocation(line: 1755, column: 53, scope: !5811)
!5832 = !DILocation(line: 1756, column: 6, scope: !5833)
!5833 = distinct !DILexicalBlock(scope: !5811, file: !407, line: 1756, column: 5)
!5834 = !DILocation(line: 1756, column: 6, scope: !5833, atomGroup: 1, atomRank: 2)
!5835 = !DILocation(line: 1756, column: 23, scope: !5833, atomGroup: 1, atomRank: 1)
!5836 = !DILocation(line: 1756, column: 29, scope: !5833, atomGroup: 2, atomRank: 3)
!5837 = !DILocation(line: 1756, column: 29, scope: !5833, atomGroup: 2, atomRank: 2)
!5838 = !DILocation(line: 1756, column: 28, scope: !5833, atomGroup: 3, atomRank: 2)
!5839 = !DILocation(line: 1756, column: 48, scope: !5833, atomGroup: 3, atomRank: 1)
!5840 = !DILocation(line: 1756, column: 55, scope: !5833, atomGroup: 4, atomRank: 3)
!5841 = !DILocation(line: 1756, column: 55, scope: !5833, atomGroup: 4, atomRank: 2)
!5842 = !DILocation(line: 1756, column: 54, scope: !5833, atomGroup: 5, atomRank: 2)
!5843 = !DILocation(line: 1756, column: 48, scope: !5833, atomGroup: 5, atomRank: 1)
!5844 = !DILocation(line: 1757, column: 43, scope: !5811)
!5845 = !DILocation(line: 1757, column: 9, scope: !5811, atomGroup: 7, atomRank: 2)
!5846 = !DILocation(line: 1757, column: 76, scope: !5811)
!5847 = !DILocation(line: 1757, column: 52, scope: !5811, atomGroup: 8, atomRank: 2)
!5848 = !DILocation(line: 1758, column: 2, scope: !5811)
!5849 = !DILocation(line: 1758, column: 64, scope: !5811)
!5850 = !DILocation(line: 1758, column: 38, scope: !5811)
!5851 = !DILocation(line: 1759, column: 9, scope: !5811)
!5852 = !DILocation(line: 1759, column: 16, scope: !5811)
!5853 = !DILocation(line: 1759, column: 10, scope: !5811, atomGroup: 9, atomRank: 2)
!5854 = distinct !DIAssignID()
!5855 = !DILocation(line: 1759, column: 25, scope: !5811)
!5856 = !DILocation(line: 1759, column: 32, scope: !5811)
!5857 = !DILocation(line: 1759, column: 26, scope: !5811, atomGroup: 10, atomRank: 2)
!5858 = distinct !DIAssignID()
!5859 = !DILocation(line: 1759, column: 41, scope: !5811)
!5860 = !DILocation(line: 1759, column: 48, scope: !5811)
!5861 = !DILocation(line: 1759, column: 42, scope: !5811, atomGroup: 11, atomRank: 2)
!5862 = distinct !DIAssignID()
!5863 = !DILocation(line: 1759, column: 68, scope: !5811)
!5864 = !DILocation(line: 1759, column: 76, scope: !5811)
!5865 = !DILocation(line: 1759, column: 72, scope: !5811)
!5866 = !DILocation(line: 1759, column: 84, scope: !5811)
!5867 = !DILocation(line: 1759, column: 80, scope: !5811)
!5868 = !DILocation(line: 1759, column: 54, scope: !5811, atomGroup: 12, atomRank: 2)
!5869 = !DILocation(line: 1759, column: 96, scope: !5870, atomGroup: 13, atomRank: 2)
!5870 = distinct !DILexicalBlock(scope: !5811, file: !407, line: 1759, column: 93)
!5871 = !DILocation(line: 1759, column: 96, scope: !5870, atomGroup: 13, atomRank: 1)
!5872 = !DILocation(line: 1759, column: 36, scope: !5811)
!5873 = !DILocation(line: 1759, column: 20, scope: !5811)
!5874 = !DILocation(line: 1760, column: 5, scope: !5811, atomGroup: 15, atomRank: 2)
!5875 = !DILocation(line: 1760, column: 5, scope: !5811, atomGroup: 15, atomRank: 1)
!5876 = distinct !DIAssignID()
!5877 = !DILocation(line: 1760, column: 14, scope: !5811, atomGroup: 16, atomRank: 2)
!5878 = !DILocation(line: 1760, column: 14, scope: !5811, atomGroup: 16, atomRank: 1)
!5879 = distinct !DIAssignID()
!5880 = !DILocation(line: 1760, column: 23, scope: !5811, atomGroup: 17, atomRank: 2)
!5881 = !DILocation(line: 1760, column: 23, scope: !5811, atomGroup: 17, atomRank: 1)
!5882 = distinct !DIAssignID()
!5883 = !DILocation(line: 1760, column: 58, scope: !5811)
!5884 = !DILocation(line: 1760, column: 33, scope: !5811, atomGroup: 18, atomRank: 2)
!5885 = !DILocation(line: 1760, column: 31, scope: !5811)
!5886 = !DILocation(line: 1760, column: 32, scope: !5811, atomGroup: 18, atomRank: 1)
!5887 = distinct !DIAssignID()
!5888 = !DILocation(line: 1761, column: 13, scope: !5811, atomGroup: 20, atomRank: 1)
!5889 = distinct !DIAssignID()
!5890 = !DILocation(line: 1761, column: 12, scope: !5811, atomGroup: 20, atomRank: 1)
!5891 = distinct !DIAssignID()
!5892 = !DILocation(line: 1761, column: 28, scope: !5811)
!5893 = !DILocation(line: 1761, column: 30, scope: !5811)
!5894 = !DILocation(line: 1761, column: 23, scope: !5811)
!5895 = !DILocation(line: 1761, column: 23, scope: !5811, atomGroup: 21, atomRank: 2)
!5896 = !DILocation(line: 1761, column: 23, scope: !5811, atomGroup: 21, atomRank: 1)
!5897 = distinct !DIAssignID()
!5898 = !DILocation(line: 1761, column: 57, scope: !5811)
!5899 = !DILocation(line: 1761, column: 59, scope: !5811)
!5900 = !DILocation(line: 1761, column: 51, scope: !5811)
!5901 = !DILocation(line: 1761, column: 52, scope: !5811)
!5902 = !DILocation(line: 1761, column: 52, scope: !5811, atomGroup: 22, atomRank: 2)
!5903 = !DILocation(line: 1761, column: 52, scope: !5811, atomGroup: 22, atomRank: 1)
!5904 = distinct !DIAssignID()
!5905 = !DILocation(line: 1761, column: 86, scope: !5811)
!5906 = !DILocation(line: 1761, column: 88, scope: !5811)
!5907 = !DILocation(line: 1761, column: 80, scope: !5811)
!5908 = !DILocation(line: 1761, column: 81, scope: !5811)
!5909 = !DILocation(line: 1761, column: 81, scope: !5811, atomGroup: 23, atomRank: 2)
!5910 = !DILocation(line: 1761, column: 81, scope: !5811, atomGroup: 23, atomRank: 1)
!5911 = distinct !DIAssignID()
!5912 = !DILocation(line: 1762, column: 8, scope: !5811)
!5913 = !DILocation(line: 1762, column: 8, scope: !5811, atomGroup: 24, atomRank: 2)
!5914 = !DILocation(line: 1762, column: 8, scope: !5811, atomGroup: 24, atomRank: 1)
!5915 = distinct !DIAssignID()
!5916 = !DILocation(line: 1762, column: 35, scope: !5811)
!5917 = !DILocation(line: 1762, column: 36, scope: !5811)
!5918 = !DILocation(line: 1762, column: 36, scope: !5811, atomGroup: 25, atomRank: 2)
!5919 = !DILocation(line: 1762, column: 36, scope: !5811, atomGroup: 25, atomRank: 1)
!5920 = distinct !DIAssignID()
!5921 = !DILocation(line: 1762, column: 63, scope: !5811)
!5922 = !DILocation(line: 1762, column: 64, scope: !5811)
!5923 = !DILocation(line: 1762, column: 64, scope: !5811, atomGroup: 26, atomRank: 2)
!5924 = !DILocation(line: 1762, column: 64, scope: !5811, atomGroup: 26, atomRank: 1)
!5925 = distinct !DIAssignID()
!5926 = !DILocation(line: 1763, column: 36, scope: !5811)
!5927 = !DILocation(line: 1763, column: 29, scope: !5811)
!5928 = !DILocation(line: 1763, column: 2, scope: !5811)
!5929 = !DILocation(line: 1763, column: 60, scope: !5811)
!5930 = !DILocation(line: 1763, column: 57, scope: !5811, atomGroup: 27, atomRank: 2)
!5931 = !DILocation(line: 1763, column: 56, scope: !5811, atomGroup: 27, atomRank: 1)
!5932 = distinct !DIAssignID()
!5933 = !DILocation(line: 1763, column: 69, scope: !5811)
!5934 = !DILocation(line: 1763, column: 66, scope: !5811, atomGroup: 28, atomRank: 2)
!5935 = !DILocation(line: 1763, column: 65, scope: !5811, atomGroup: 28, atomRank: 1)
!5936 = distinct !DIAssignID()
!5937 = !DILocation(line: 1763, column: 78, scope: !5811)
!5938 = !DILocation(line: 1763, column: 75, scope: !5811, atomGroup: 29, atomRank: 2)
!5939 = !DILocation(line: 1763, column: 74, scope: !5811, atomGroup: 29, atomRank: 1)
!5940 = distinct !DIAssignID()
!5941 = !DILocation(line: 1764, column: 37, scope: !5811)
!5942 = !DILocation(line: 1764, column: 30, scope: !5811)
!5943 = !DILocation(line: 1764, column: 2, scope: !5811)
!5944 = !DILocation(line: 1765, column: 1, scope: !5811)
!5945 = !DILocation(line: 1765, column: 1, scope: !5811, atomGroup: 30, atomRank: 1)
!5946 = !DISubprogram(name: "Port_Fx_WorldSpit", scope: !407, file: !407, line: 1754, type: !2498, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5947 = distinct !DISubprogram(name: "Port_StoryGuardImpact", scope: !407, file: !407, line: 1772, type: !5948, scopeLine: 1772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !5950, keyInstructions: true)
!5948 = !DISubroutineType(types: !5949)
!5949 = !{null, !12, !2500}
!5950 = !{!5951, !5952, !5953, !5954}
!5951 = !DILocalVariable(name: "actor", arg: 1, scope: !5947, file: !407, line: 1772, type: !12)
!5952 = !DILocalVariable(name: "point", arg: 2, scope: !5947, file: !407, line: 1772, type: !2500)
!5953 = !DILocalVariable(name: "c", scope: !5947, file: !407, line: 1773, type: !234)
!5954 = !DILocalVariable(name: "req", scope: !5947, file: !407, line: 1773, type: !117)
!5955 = distinct !DIAssignID()
!5956 = !DILocation(line: 0, scope: !5947)
!5957 = !DILocation(line: 1773, column: 70, scope: !5947)
!5958 = !DILocation(line: 1774, column: 12, scope: !5959, atomGroup: 1, atomRank: 1)
!5959 = distinct !DILexicalBlock(scope: !5947, file: !407, line: 1774, column: 5)
!5960 = !DILocation(line: 1774, column: 36, scope: !5959, atomGroup: 4, atomRank: 3)
!5961 = !DILocation(line: 1774, column: 36, scope: !5959, atomGroup: 4, atomRank: 2)
!5962 = !DILocation(line: 1774, column: 55, scope: !5959, atomGroup: 5, atomRank: 2)
!5963 = !DILocation(line: 1774, column: 31, scope: !5959, atomGroup: 5, atomRank: 1)
!5964 = !DILocation(line: 1775, column: 2, scope: !5947)
!5965 = !DILocation(line: 1775, column: 42, scope: !5947)
!5966 = !DILocation(line: 1775, column: 42, scope: !5947, atomGroup: 7, atomRank: 2)
!5967 = !DILocation(line: 1775, column: 33, scope: !5947)
!5968 = !DILocation(line: 1775, column: 38, scope: !5947, atomGroup: 7, atomRank: 1)
!5969 = distinct !DIAssignID()
!5970 = !DILocation(line: 1775, column: 52, scope: !5947)
!5971 = !DILocation(line: 1775, column: 56, scope: !5947, atomGroup: 8, atomRank: 1)
!5972 = distinct !DIAssignID()
!5973 = !DILocation(line: 1775, column: 67, scope: !5947, atomGroup: 9, atomRank: 1)
!5974 = distinct !DIAssignID()
!5975 = !DILocation(line: 1775, column: 83, scope: !5947)
!5976 = !DILocation(line: 1775, column: 84, scope: !5947, atomGroup: 10, atomRank: 1)
!5977 = distinct !DIAssignID()
!5978 = !DILocation(line: 1775, column: 99, scope: !5947)
!5979 = !DILocation(line: 1776, column: 1, scope: !5947)
!5980 = !DILocation(line: 1776, column: 1, scope: !5947, atomGroup: 11, atomRank: 1)
!5981 = !DISubprogram(name: "Port_BeamFixtureSlot", scope: !2, file: !2, line: 23, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5982 = !DISubprogram(name: "BtlSeq_GetState", scope: !2, file: !2, line: 19, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5983 = !DISubprogram(name: "Port_BeamFixtureStock", scope: !2, file: !2, line: 23, type: !727, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5984 = !DISubprogram(name: "Port_PowerArmorTier", scope: !2, file: !2, line: 19, type: !755, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5985 = !DISubprogram(name: "BtlCtrl_UseTechnique", scope: !2, file: !2, line: 20, type: !5986, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5986 = !DISubroutineType(types: !5987)
!5987 = !{!31, !31, !31}
!5988 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !407, file: !407, line: 10, type: !2069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5989 = !DISubprogram(name: "BtlAct_GetTechniqueAction", scope: !2, file: !2, line: 20, type: !5990, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5990 = !DISubroutineType(types: !5991)
!5991 = !{!31, !403, !31}
!5992 = !DISubprogram(name: "BtlAct_Request", scope: !2, file: !2, line: 21, type: !5993, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5993 = !DISubroutineType(types: !5994)
!5994 = !{null, !403, !31}
!5995 = !DISubprogram(name: "Port_Fx_Take", scope: !407, file: !407, line: 364, type: !5996, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5996 = !DISubroutineType(types: !5997)
!5997 = !{!12, !12, !1232, !5998, !1232}
!5998 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!5999 = !DISubprogram(name: "Port_ProjectPoint", scope: !407, file: !407, line: 366, type: !6000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6000 = !DISubroutineType(types: !6001)
!6001 = !{!31, !2389, !4009, !4009}
!6002 = !DISubprogram(name: "BtlCharApi_GetRot", scope: !407, file: !407, line: 383, type: !727, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!6003 = !DISubprogram(name: "Port_sinf", scope: !3485, file: !3485, line: 5, type: !3486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6004 = !DISubprogram(name: "Port_cosf", scope: !3485, file: !3485, line: 6, type: !3486, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6005 = !DISubprogram(name: "EftGndDust_SpawnImpact", scope: !407, file: !407, line: 1085, type: !4656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

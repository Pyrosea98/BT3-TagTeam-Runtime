; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.anon = type { [3 x float], i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, float, float, i32, i32 }
%struct.BtlMgrMember = type { i32, i32, i32, [7 x i32], [4 x i32], i32, i32, %struct.BtlMgrGauge, [44 x i8] }
%struct.BtlMgrGauge = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.BattleItemSet = type { [8 x i16] }
%struct.BattleMember = type { i32, i32, i32, i32, float, %struct.BattleItemSet, [8 x i32], i32, [4 x i32], i32, [2 x i32] }

@gPortExtraObj = external local_unnamed_addr global [0 x i32], align 4
@sEggDragonHeal = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [5 x i8] c"bind\00", align 1, !dbg !28
@.str.1 = private unnamed_addr constant [12 x i8] c"change-wait\00", align 1, !dbg !35
@gBtlChars = external local_unnamed_addr global i32, align 4
@Port_FormPresentationOwner.pending = internal unnamed_addr constant [5 x i32] [i32 2380, i32 2388, i32 2392, i32 2396, i32 2400], align 16, !dbg !338
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@BtlChar_UpdateMotion.trace = internal unnamed_addr global i32 -1, align 4, !dbg !355
@BtlChar_UpdateMotion.tick = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !386
@.str.2 = private unnamed_addr constant [20 x i8] c"BT3_STORY_SCENE_LOG\00", align 1, !dbg !389
@.str.3 = private unnamed_addr constant [21 x i8] c"story held animation\00", align 1, !dbg !392
@sCase06Root = internal global [16 x %struct.anon] zeroinitializer, align 16, !dbg !585
@gPortCamOf = external local_unnamed_addr global i32, align 4
@.str.4 = private unnamed_addr constant [5 x i8] c"tick\00", align 1, !dbg !397
@gCommonRes = external local_unnamed_addr global i32, align 4
@.str.5 = private unnamed_addr constant [59 x i8] c"bt3: story tune actor %d health %d attack %+d defence %+d\0A\00", align 1, !dbg !465
@.str.6 = private unnamed_addr constant [78 x i8] c"bt3: Scenario Cell boss HP%d/%d, attack/defence/techniques +10 native levels\0A\00", align 1, !dbg !473
@BtlChars_UpdateMain.n = internal unnamed_addr global i32 0, align 4, !dbg !478
@BtlChars_UpdateMain.lost = internal unnamed_addr global i32 0, align 4, !dbg !544
@.str.7 = private unnamed_addr constant [87 x i8] c"a fighter's place is not on the map: fighter / action / its target / that one's action\00", align 1, !dbg !546
@.str.8 = private unnamed_addr constant [48 x i8] c"... frame / its animation / previous action / -\00", align 1, !dbg !551
@.str.9 = private unnamed_addr constant [38 x i8] c"fighter / action / animation / frozen\00", align 1, !dbg !556
@BtlChars_UpdateMain.probe = internal unnamed_addr global i32 -1, align 4, !dbg !561
@.str.10 = private unnamed_addr constant [21 x i8] c"BT3_STORY_WAVE_PROBE\00", align 1, !dbg !563
@.str.11 = private unnamed_addr constant [27 x i8] c"story wave flags/hp/target\00", align 1, !dbg !565
@.str.12 = private unnamed_addr constant [34 x i8] c"targets of 0, 1, 2 / time stopped\00", align 1, !dbg !570
@.str.13 = private unnamed_addr constant [57 x i8] c"fighters / the battle's flags / the sequence's state / -\00", align 1, !dbg !575
@.str.14 = private unnamed_addr constant [65 x i8] c"the heap: fighters / free in all, bytes / the largest free block\00", align 1, !dbg !580
@sShadowMelee = internal unnamed_addr constant [163 x [2 x i32]] [[2 x i32] [i32 15761, i32 0], [2 x i32] [i32 15761, i32 0], [2 x i32] [i32 15761, i32 0], [2 x i32] [i32 14544, i32 0], [2 x i32] [i32 14544, i32 0], [2 x i32] [i32 14544, i32 0], [2 x i32] [i32 43459, i32 0], [2 x i32] [i32 43459, i32 0], [2 x i32] [i32 23832, i32 0], [2 x i32] [i32 23832, i32 0], [2 x i32] [i32 23832, i32 0], [2 x i32] [i32 23832, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] zeroinitializer, [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 14461, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0], [2 x i32] [i32 28922, i32 0]], align 16, !dbg !622
@Port_FusionCombatTrace.armed = internal unnamed_addr global i1 false, align 4, !dbg !757
@Port_FusionCombatTrace.count = internal unnamed_addr global i32 0, align 4, !dbg !664
@Port_FusionCombatTrace.last = internal unnamed_addr global [12 x [9 x i32]] zeroinitializer, align 16, !dbg !666
@Port_FusionCombatTrace.seen = internal unnamed_addr global [12 x i32] zeroinitializer, align 16, !dbg !670
@Port_FusionCombatTrace.ticks = internal unnamed_addr global [12 x i32] zeroinitializer, align 16, !dbg !673
@Port_FusionCombatTrace.log = internal unnamed_addr global ptr null, align 8, !dbg !675
@.str.15 = private unnamed_addr constant [22 x i8] c"bt3_fusion_combat.log\00", align 1, !dbg !677
@.str.16 = private unnamed_addr constant [2 x i8] c"a\00", align 1, !dbg !682
@.str.17 = private unnamed_addr constant [256 x i8] c"fusion-combat phase=%s actor=%d object=%d chara=%d costume=%d fused=%d variant=%d action=%x anim=%x atk_id=%d reaction=%d pending_target=%d flagBE=%d consumed=%d param=%08x expected_param=%08x atk=%08x expected_atk=%08x atk_match=%d entry1=%08x body=%08x\0A\00", align 1, !dbg !685
@.str.18 = private unnamed_addr constant [92 x i8] c"bt3: Omega absorption actor%d siblings%d HP%d/%d bonus melee%d defence%d beam%d ultimate%d\0A\00", align 1, !dbg !690
@st_rush_collision_audit.ticks = internal unnamed_addr global i32 0, align 4, !dbg !695
@st_rush_collision_audit.reports = internal unnamed_addr global i32 0, align 4, !dbg !728
@.str.19 = private unnamed_addr constant [146 x i8] c"bt3: story rush admission by%d at%d actions%d/%d victimCostume%d damage%d meleePass%d frozenMask%X rush%d blocked%d warp%d victim42%d victim46%d\0A\00", align 1, !dbg !730
@gGsFrame = external local_unnamed_addr global i32, align 4
@.str.20 = private unnamed_addr constant [51 x i8] c"case06 native vanish frame object kind accelerated\00", align 1, !dbg !735
@.str.21 = private unnamed_addr constant [53 x i8] c"case06 continuous descent frame object y100 floor100\00", align 1, !dbg !740
@.str.22 = private unnamed_addr constant [53 x i8] c"case06 follows target down frame actor y100 floor100\00", align 1, !dbg !745
@.str.23 = private unnamed_addr constant [52 x i8] c"case06 caster support frame object surfaceY100 prop\00", align 1, !dbg !747
@.str.24 = private unnamed_addr constant [58 x i8] c"case06 attacker support frame object floor100 previous100\00", align 1, !dbg !752
@switch.table.BtlChar_UpdateSeqFlags = private unnamed_addr constant [7 x i32] [i32 1, i32 1, i32 2, i32 3, i32 4, i32 4, i32 4], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_BindObject(ptr noundef initializes((12, 16)) %0) local_unnamed_addr #0 !dbg !766 {
    #dbg_value(ptr %0, !768, !DIExpression(), !771)
  %2 = load i32, ptr %0, align 8, !dbg !772
  %3 = tail call i32 @BattleSide_GetObjId(i32 noundef %2) #7, !dbg !773
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !774
  store i32 %3, ptr %4, align 4, !dbg !775
  %5 = load i32, ptr %0, align 8, !dbg !776
  %6 = icmp sgt i32 %5, 1, !dbg !779
  br i1 %6, label %7, label %12, !dbg !780

7:                                                ; preds = %1
  %8 = zext nneg i32 %5 to i64, !dbg !781
  %9 = getelementptr i32, ptr @gPortExtraObj, i64 %8, !dbg !781
  %10 = getelementptr i8, ptr %9, i64 -8, !dbg !781
  %11 = load i32, ptr %10, align 4, !dbg !783
  store i32 %11, ptr %4, align 4, !dbg !784
  br label %12, !dbg !785

12:                                               ; preds = %7, %1
  %13 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #7, !dbg !786
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !787
    #dbg_value(ptr addrspace(271) %14, !769, !DIExpression(), !771)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 2432, !dbg !788
  store i32 -1, ptr %15, align 8, !dbg !789
    #dbg_value(i32 0, !770, !DIExpression(), !771)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 164
    #dbg_value(i32 0, !770, !DIExpression(), !771)
    #dbg_value(i64 0, !770, !DIExpression(), !771)
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !790
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !794
  br i1 %18, label %25, label %19, !dbg !795

19:                                               ; preds = %12
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 5608
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !796
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !796
  %23 = lshr i32 %22, 2, !dbg !798
  %24 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %23, !dbg !799
  store ptr addrspace(271) %24, ptr %20, align 4, !dbg !800
  br label %25, !dbg !801

25:                                               ; preds = %12, %19
    #dbg_value(i64 1, !770, !DIExpression(), !771)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 168, !dbg !790
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !790
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !802
  br i1 %28, label %35, label %29, !dbg !803

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 12, !dbg !796
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !796
  %32 = lshr i32 %31, 2, !dbg !798
  %33 = getelementptr inbounds nuw i32, ptr addrspace(271) %27, i32 %32, !dbg !804
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 5612, !dbg !805
  store ptr addrspace(271) %33, ptr %34, align 4, !dbg !806
  br label %35, !dbg !801

35:                                               ; preds = %29, %25
    #dbg_value(i64 2, !770, !DIExpression(), !771)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 172, !dbg !790
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !790
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !807
  br i1 %38, label %45, label %39, !dbg !808

39:                                               ; preds = %35
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !796
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !796
  %42 = lshr i32 %41, 2, !dbg !798
  %43 = getelementptr inbounds nuw i32, ptr addrspace(271) %37, i32 %42, !dbg !809
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 5616, !dbg !805
  store ptr addrspace(271) %43, ptr %44, align 4, !dbg !810
  br label %45, !dbg !801

45:                                               ; preds = %39, %35
    #dbg_value(i64 3, !770, !DIExpression(), !771)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 190) #7, !dbg !811
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 152, i32 noundef 153) #7, !dbg !812
  tail call void @BtlObj_InitChains(ptr noundef %13) #7, !dbg !813
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 3584, !dbg !814
  %47 = tail call ptr @memset(ptr noundef nonnull %46, i32 noundef 0, i32 noundef 64) #7, !dbg !815
  tail call void @BtlStat_Reset(ptr noundef nonnull %0) #7, !dbg !816
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 5728, !dbg !817
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !817
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 98344, !dbg !818
  store i32 0, ptr addrspace(271) %50, align 4, !dbg !819
  ret void, !dbg !820
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !821 dso_local i32 @BattleSide_GetObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !825 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !828 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !831 dso_local void @BtlChar_ClearFlagRange(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !834 dso_local void @BtlObj_InitChains(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !837 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !841 dso_local void @BtlStat_Reset(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_CopyMemberBonus(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !842 {
    #dbg_value(ptr %0, !844, !DIExpression(), !873)
    #dbg_value(i32 %1, !845, !DIExpression(), !873)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !874
  %4 = sext i32 %1 to i64, !dbg !875
  %5 = getelementptr inbounds %struct.BtlMgrMember, ptr %3, i64 %4, !dbg !876
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !877
    #dbg_value(ptr addrspace(271) %6, !846, !DIExpression(), !873)
  %7 = load i32, ptr %0, align 8, !dbg !878
  %8 = tail call ptr @BattleSide_GetMember(i32 noundef %7, i32 noundef %1) #7, !dbg !879
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !880
    #dbg_value(ptr addrspace(271) %9, !847, !DIExpression(), !873)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 40, !dbg !881
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !882
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !883
  store i32 %11, ptr addrspace(271) %12, align 4, !dbg !884
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 44, !dbg !885
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !886
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !887
  store i32 %14, ptr addrspace(271) %15, align 4, !dbg !888
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 48, !dbg !889
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !890
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !891
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !892
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 52, !dbg !893
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !894
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 24, !dbg !895
  store i32 %20, ptr addrspace(271) %21, align 4, !dbg !896
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !897
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !898
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !899
  store i32 %23, ptr addrspace(271) %24, align 4, !dbg !900
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 60, !dbg !901
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !902
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !903
  store i32 %26, ptr addrspace(271) %27, align 4, !dbg !904
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !905
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !906
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 36, !dbg !907
  store i32 %29, ptr addrspace(271) %30, align 4, !dbg !908
  ret void, !dbg !909
}

; Function Attrs: noimplicitfloat
declare !dbg !910 dso_local ptr @BattleSide_GetMember(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_CopyAllBonus(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !914 {
    #dbg_value(ptr %0, !916, !DIExpression(), !918)
    #dbg_value(i32 0, !917, !DIExpression(), !918)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %3 = load i32, ptr %2, align 8, !dbg !919
  %4 = icmp sgt i32 %3, 0, !dbg !921
  br i1 %4, label %5, label %40, !dbg !922

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  br label %7, !dbg !922

7:                                                ; preds = %5, %7
  %8 = phi i64 [ 0, %5 ], [ %36, %7 ]
    #dbg_value(i64 %8, !917, !DIExpression(), !918)
    #dbg_value(ptr %0, !844, !DIExpression(), !923)
    #dbg_value(i64 %8, !845, !DIExpression(), !923)
  %9 = getelementptr inbounds nuw %struct.BtlMgrMember, ptr %6, i64 %8, !dbg !926
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !927
    #dbg_value(ptr addrspace(271) %10, !846, !DIExpression(), !923)
  %11 = load i32, ptr %0, align 8, !dbg !928
  %12 = trunc nuw nsw i64 %8 to i32, !dbg !929
  %13 = tail call ptr @BattleSide_GetMember(i32 noundef %11, i32 noundef %12) #7, !dbg !929
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !930
    #dbg_value(ptr addrspace(271) %14, !847, !DIExpression(), !923)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 40, !dbg !931
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !932
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !933
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !934
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 44, !dbg !935
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !936
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !937
  store i32 %19, ptr addrspace(271) %20, align 4, !dbg !938
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 48, !dbg !939
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !940
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !941
  store i32 %22, ptr addrspace(271) %23, align 4, !dbg !942
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !943
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !944
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !945
  store i32 %25, ptr addrspace(271) %26, align 4, !dbg !946
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !947
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !948
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !949
  store i32 %28, ptr addrspace(271) %29, align 4, !dbg !950
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 60, !dbg !951
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !952
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 32, !dbg !953
  store i32 %31, ptr addrspace(271) %32, align 4, !dbg !954
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !955
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !956
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 36, !dbg !957
  store i32 %34, ptr addrspace(271) %35, align 4, !dbg !958
  %36 = add nuw nsw i64 %8, 1, !dbg !959
    #dbg_value(i64 %36, !917, !DIExpression(), !918)
  %37 = load i32, ptr %2, align 8, !dbg !919
  %38 = sext i32 %37 to i64, !dbg !960
  %39 = icmp slt i64 %36, %38, !dbg !960
  br i1 %39, label %7, label %40, !dbg !961, !llvm.loop !962

40:                                               ; preds = %7, %1
  ret void, !dbg !965
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_CopyMemberAbility(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !966 {
    #dbg_value(ptr %0, !968, !DIExpression(), !973)
    #dbg_value(i32 %1, !969, !DIExpression(), !973)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2468, !dbg !974
  %4 = sext i32 %1 to i64, !dbg !975
  %5 = getelementptr inbounds %struct.BtlMgrMember, ptr %3, i64 %4, !dbg !976
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !977
    #dbg_value(ptr addrspace(271) %6, !970, !DIExpression(), !973)
  %7 = load i32, ptr %0, align 8, !dbg !978
  %8 = tail call ptr @BattleSide_GetMember(i32 noundef %7, i32 noundef %1) #7, !dbg !979
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !980
    #dbg_value(ptr addrspace(271) %9, !971, !DIExpression(), !973)
    #dbg_value(i32 0, !972, !DIExpression(), !973)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40
    #dbg_value(i32 0, !972, !DIExpression(), !973)
    #dbg_value(i32 0, !972, !DIExpression(), !973)
  %12 = load i32, ptr addrspace(271) %10, align 4, !dbg !981
  store i32 %12, ptr addrspace(271) %11, align 4, !dbg !984
    #dbg_value(i32 1, !972, !DIExpression(), !973)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !985
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !986
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !987
  store i32 %14, ptr addrspace(271) %15, align 4, !dbg !988
    #dbg_value(i32 2, !972, !DIExpression(), !973)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !985
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !989
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !987
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !990
    #dbg_value(i32 3, !972, !DIExpression(), !973)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !985
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !991
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52, !dbg !987
  store i32 %20, ptr addrspace(271) %21, align 4, !dbg !992
    #dbg_value(i32 4, !972, !DIExpression(), !973)
  ret void, !dbg !993
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_CopyAllAbility(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !994 {
    #dbg_value(ptr %0, !996, !DIExpression(), !998)
    #dbg_value(i32 0, !997, !DIExpression(), !998)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %3 = load i32, ptr %2, align 8, !dbg !999
  %4 = icmp sgt i32 %3, 0, !dbg !1001
  br i1 %4, label %5, label %31, !dbg !1002

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  br label %7, !dbg !1002

7:                                                ; preds = %5, %7
  %8 = phi i64 [ 0, %5 ], [ %27, %7 ]
    #dbg_value(i64 %8, !997, !DIExpression(), !998)
    #dbg_value(ptr %0, !968, !DIExpression(), !1003)
    #dbg_value(i64 %8, !969, !DIExpression(), !1003)
  %9 = getelementptr inbounds nuw %struct.BtlMgrMember, ptr %6, i64 %8, !dbg !1006
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1007
    #dbg_value(ptr addrspace(271) %10, !970, !DIExpression(), !1003)
  %11 = load i32, ptr %0, align 8, !dbg !1008
  %12 = trunc nuw nsw i64 %8 to i32, !dbg !1009
  %13 = tail call ptr @BattleSide_GetMember(i32 noundef %11, i32 noundef %12) #7, !dbg !1009
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1010
    #dbg_value(ptr addrspace(271) %14, !971, !DIExpression(), !1003)
    #dbg_value(i32 0, !972, !DIExpression(), !1003)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 72
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 40
  %17 = load i32, ptr addrspace(271) %15, align 4, !dbg !1011
  store i32 %17, ptr addrspace(271) %16, align 4, !dbg !1012
    #dbg_value(i32 1, !972, !DIExpression(), !1003)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 76, !dbg !1013
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1014
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !1015
  store i32 %19, ptr addrspace(271) %20, align 4, !dbg !1016
    #dbg_value(i32 2, !972, !DIExpression(), !1003)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 80, !dbg !1013
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1017
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !1015
  store i32 %22, ptr addrspace(271) %23, align 4, !dbg !1018
    #dbg_value(i32 3, !972, !DIExpression(), !1003)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 84, !dbg !1013
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1019
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 52, !dbg !1015
  store i32 %25, ptr addrspace(271) %26, align 4, !dbg !1020
    #dbg_value(i32 4, !972, !DIExpression(), !1003)
  %27 = add nuw nsw i64 %8, 1, !dbg !1021
    #dbg_value(i64 %27, !997, !DIExpression(), !998)
  %28 = load i32, ptr %2, align 8, !dbg !999
  %29 = sext i32 %28 to i64, !dbg !1022
  %30 = icmp slt i64 %27, %29, !dbg !1022
  br i1 %30, label %7, label %31, !dbg !1023, !llvm.loop !1024

31:                                               ; preds = %7, %1
  ret void, !dbg !1027
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_EggDragonAbsorbBegin(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !1028 {
    #dbg_value(i32 %0, !1032, !DIExpression(), !1034)
    #dbg_value(i32 %1, !1033, !DIExpression(), !1034)
  %3 = icmp ult i32 %0, 16, !dbg !1035
  br i1 %3, label %4, label %7, !dbg !1035

4:                                                ; preds = %2
  %5 = zext nneg i32 %0 to i64, !dbg !1037
  %6 = getelementptr inbounds nuw i32, ptr @sEggDragonHeal, i64 %5, !dbg !1037
  store i32 %1, ptr %6, align 4, !dbg !1038
  br label %7, !dbg !1037

7:                                                ; preds = %4, %2
  ret void, !dbg !1039
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_EggMergeDragonBonus(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1040 {
    #dbg_value(i32 %0, !1042, !DIExpression(), !1048)
    #dbg_value(i32 %1, !1043, !DIExpression(), !1048)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #7, !dbg !1049
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1050
    #dbg_value(ptr addrspace(271) %4, !1044, !DIExpression(), !1048)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %1) #7, !dbg !1051
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1052
    #dbg_value(ptr addrspace(271) %6, !1045, !DIExpression(), !1048)
  %7 = icmp eq ptr addrspace(271) %4, null, !dbg !1053
  %8 = icmp eq ptr addrspace(271) %6, null
  %9 = select i1 %7, i1 true, i1 %8, !dbg !1055
  %10 = icmp eq i32 %0, %1
  %11 = or i1 %10, %9, !dbg !1055
  br i1 %11, label %76, label %12, !dbg !1055

12:                                               ; preds = %2
  %13 = tail call ptr @BtlMember_GetActive(ptr noundef %3) #7, !dbg !1056
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !1057
    #dbg_value(ptr addrspace(271) %14, !1046, !DIExpression(), !1048)
  %15 = tail call ptr @BtlMember_GetActive(ptr noundef %5) #7, !dbg !1058
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1059
    #dbg_value(ptr addrspace(271) %16, !1047, !DIExpression(), !1048)
  %17 = icmp ne ptr addrspace(271) %14, null, !dbg !1060
  %18 = icmp ne ptr addrspace(271) %16, null
  %19 = select i1 %17, i1 %18, i1 false, !dbg !1062
  br i1 %19, label %20, label %76, !dbg !1062

20:                                               ; preds = %12
  %21 = load i32, ptr addrspace(271) %14, align 4, !dbg !1063
  %22 = icmp eq i32 %21, 146, !dbg !1064
  br i1 %22, label %23, label %76, !dbg !1065

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !1066
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1067
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !1068
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1069
    #dbg_value(ptr %25, !615, !DIExpression(), !1070)
    #dbg_value(ptr %27, !616, !DIExpression(), !1070)
    #dbg_value(i32 0, !617, !DIExpression(), !1070)
    #dbg_value(i64 0, !617, !DIExpression(), !1070)
    #dbg_value(i32 1, !618, !DIExpression(), !1072)
  %28 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !1073
  %29 = load i32, ptr %28, align 4, !dbg !1073
  %30 = sext i32 %29 to i64, !dbg !1074
  %31 = add nsw i64 %30, 5, !dbg !1075
  %32 = getelementptr inbounds nuw i8, ptr %27, i64 4, !dbg !1076
  %33 = load i32, ptr %32, align 4, !dbg !1076
  %34 = tail call i32 @llvm.smax.i32(i32 %33, i32 0), !dbg !1077
  %35 = zext nneg i32 %34 to i64, !dbg !1077
  %36 = add nsw i64 %31, %35, !dbg !1078
    #dbg_value(i64 %36, !621, !DIExpression(), !1072)
  %37 = tail call i64 @llvm.smax.i64(i64 %36, i64 -20), !dbg !1079
  %38 = tail call i64 @llvm.smin.i64(i64 %37, i64 40), !dbg !1079
  %39 = trunc nsw i64 %38 to i32, !dbg !1079
  store i32 %39, ptr %28, align 4, !dbg !1080
    #dbg_value(i64 1, !617, !DIExpression(), !1070)
    #dbg_value(i32 2, !618, !DIExpression(), !1072)
  %40 = getelementptr inbounds nuw i8, ptr %25, i64 8, !dbg !1073
  %41 = load i32, ptr %40, align 4, !dbg !1073
  %42 = sext i32 %41 to i64, !dbg !1074
  %43 = add nsw i64 %42, 5, !dbg !1075
  %44 = getelementptr inbounds nuw i8, ptr %27, i64 8, !dbg !1076
  %45 = load i32, ptr %44, align 4, !dbg !1076
  %46 = tail call i32 @llvm.smax.i32(i32 %45, i32 0), !dbg !1081
  %47 = zext nneg i32 %46 to i64, !dbg !1081
  %48 = add nsw i64 %43, %47, !dbg !1082
    #dbg_value(i64 %48, !621, !DIExpression(), !1072)
  %49 = tail call i64 @llvm.smax.i64(i64 %48, i64 -20), !dbg !1083
  %50 = tail call i64 @llvm.smin.i64(i64 %49, i64 40), !dbg !1083
  %51 = trunc nsw i64 %50 to i32, !dbg !1083
  store i32 %51, ptr %40, align 4, !dbg !1084
    #dbg_value(i64 2, !617, !DIExpression(), !1070)
    #dbg_value(i32 5, !618, !DIExpression(), !1072)
  %52 = getelementptr inbounds nuw i8, ptr %25, i64 20, !dbg !1073
  %53 = load i32, ptr %52, align 4, !dbg !1073
  %54 = sext i32 %53 to i64, !dbg !1074
  %55 = add nsw i64 %54, 5, !dbg !1075
  %56 = getelementptr inbounds nuw i8, ptr %27, i64 20, !dbg !1076
  %57 = load i32, ptr %56, align 4, !dbg !1076
  %58 = tail call i32 @llvm.smax.i32(i32 %57, i32 0), !dbg !1085
  %59 = zext nneg i32 %58 to i64, !dbg !1085
  %60 = add nsw i64 %55, %59, !dbg !1086
    #dbg_value(i64 %60, !621, !DIExpression(), !1072)
  %61 = tail call i64 @llvm.smax.i64(i64 %60, i64 -20), !dbg !1087
  %62 = tail call i64 @llvm.smin.i64(i64 %61, i64 40), !dbg !1087
  %63 = trunc nsw i64 %62 to i32, !dbg !1087
  store i32 %63, ptr %52, align 4, !dbg !1088
    #dbg_value(i64 3, !617, !DIExpression(), !1070)
    #dbg_value(i32 6, !618, !DIExpression(), !1072)
  %64 = getelementptr inbounds nuw i8, ptr %25, i64 24, !dbg !1073
  %65 = load i32, ptr %64, align 4, !dbg !1073
  %66 = sext i32 %65 to i64, !dbg !1074
  %67 = add nsw i64 %66, 5, !dbg !1075
  %68 = getelementptr inbounds nuw i8, ptr %27, i64 24, !dbg !1076
  %69 = load i32, ptr %68, align 4, !dbg !1076
  %70 = tail call i32 @llvm.smax.i32(i32 %69, i32 0), !dbg !1089
  %71 = zext nneg i32 %70 to i64, !dbg !1089
  %72 = add nsw i64 %67, %71, !dbg !1090
    #dbg_value(i64 %72, !621, !DIExpression(), !1072)
  %73 = tail call i64 @llvm.smax.i64(i64 %72, i64 -20), !dbg !1091
  %74 = tail call i64 @llvm.smin.i64(i64 %73, i64 40), !dbg !1091
  %75 = trunc nsw i64 %74 to i32, !dbg !1091
  store i32 %75, ptr %64, align 4, !dbg !1092
    #dbg_value(i64 4, !617, !DIExpression(), !1070)
  br label %76, !dbg !1093

76:                                               ; preds = %12, %20, %2, %23
  ret void, !dbg !1094
}

; Function Attrs: noimplicitfloat
declare !dbg !1095 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1098 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_Reset(ptr noundef %0) local_unnamed_addr #0 !dbg !1101 {
  %2 = alloca %struct.BattleItemSet, align 2, !DIAssignID !1154
    #dbg_assign(i1 poison, !1144, !DIExpression(), !1154, ptr %2, !DIExpression(), !1155)
  %3 = alloca %struct.BattleMember, align 4, !DIAssignID !1156
    #dbg_assign(i1 poison, !1146, !DIExpression(), !1156, ptr %3, !DIExpression(), !1157)
    #dbg_value(ptr %0, !1103, !DIExpression(), !1158)
  %4 = load i32, ptr %0, align 8, !dbg !1159
    #dbg_value(i32 %4, !1104, !DIExpression(), !1158)
  %5 = icmp ult i32 %4, 16, !dbg !1160
  br i1 %5, label %6, label %9, !dbg !1160

6:                                                ; preds = %1
  %7 = zext nneg i32 %4 to i64, !dbg !1162
  %8 = getelementptr inbounds nuw i32, ptr @sEggDragonHeal, i64 %7, !dbg !1162
  store i32 0, ptr %8, align 4, !dbg !1163
  br label %9, !dbg !1162

9:                                                ; preds = %6, %1
  tail call void @BtlChar_SetStage(ptr noundef nonnull %0, i32 noundef 1) #7, !dbg !1164
  %10 = tail call i32 @BattleSide_GetOptionA(i32 noundef %4) #7, !dbg !1165
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 1180, !dbg !1166
  store i32 %10, ptr %11, align 4, !dbg !1167
  %12 = tail call i32 @BattleSide_GetOptionB(i32 noundef %4) #7, !dbg !1168
  %13 = icmp eq i32 %12, 0, !dbg !1169
  %14 = zext i1 %13 to i32, !dbg !1170
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 1208, !dbg !1171
  store i32 %14, ptr %15, align 8, !dbg !1172
  %16 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1173
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 5640, !dbg !1174
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !1174
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1175
  %20 = load i32, ptr %19, align 4, !dbg !1175
  %21 = icmp slt i32 %20, 2, !dbg !1176
  %22 = shl nuw nsw i32 2, %20, !dbg !1177
  %23 = select i1 %21, i32 %22, i32 2, !dbg !1178
  %24 = and i32 %23, %18, !dbg !1179
  %25 = icmp ne i32 %24, 0, !dbg !1180
  %26 = zext i1 %25 to i32, !dbg !1181
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 5584, !dbg !1182
  store i32 %26, ptr %27, align 8, !dbg !1183
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 5520, !dbg !1184
  store i32 -1, ptr %28, align 8, !dbg !1185
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !1186
  store i32 -1, ptr %29, align 4, !dbg !1187
  tail call void @BtlInput_Init(ptr noundef nonnull %0) #7, !dbg !1188
  tail call void @BtlAct_ClearQueue(ptr noundef nonnull %0) #7, !dbg !1189
  %30 = tail call i32 @BattleSide_IsCpu(i32 noundef %4) #7, !dbg !1190
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4728, !dbg !1191
  store i32 %30, ptr %31, align 8, !dbg !1192
  %32 = icmp sgt i32 %4, 1, !dbg !1193
  br i1 %32, label %33, label %41, !dbg !1196

33:                                               ; preds = %9
  %34 = add nsw i32 %4, -2, !dbg !1197
  %35 = tail call i32 @Port_FightPad(i32 noundef %34) #7, !dbg !1199
  %36 = icmp sgt i32 %35, -1, !dbg !1200
  br i1 %36, label %39, label %37, !dbg !1201

37:                                               ; preds = %33
  %38 = tail call i32 @Port_ThirdAi() #7, !dbg !1202
  br label %39, !dbg !1199

39:                                               ; preds = %33, %37
  %40 = phi i32 [ %38, %37 ], [ 0, %33 ], !dbg !1203
  store i32 %40, ptr %31, align 8, !dbg !1204
  br label %41, !dbg !1205

41:                                               ; preds = %39, %9
  %42 = phi i32 [ %40, %39 ], [ %30, %9 ], !dbg !1206
  %43 = load i32, ptr %19, align 4, !dbg !1208
  tail call void @Port_PlayerLog(i32 noundef %4, i32 noundef %43, i32 noundef %42) #7, !dbg !1209
  tail call void @Port_TakeoverApply(ptr noundef nonnull %0) #7, !dbg !1210
  tail call void @BtlChar_PlaceAtStart(ptr noundef nonnull %0) #7, !dbg !1212
  tail call void @BtlReplay_Rewind(ptr noundef nonnull %0) #7, !dbg !1213
  tail call void @BtlChar_ResetLook(ptr noundef nonnull %0) #7, !dbg !1214
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 5) #7, !dbg !1215
  %44 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #7, !dbg !1216
    #dbg_value(ptr addrspace(271) poison, !1106, !DIExpression(), !1158)
  tail call void @BtlChar_PoseToObj(ptr noundef nonnull %0, i32 noundef 1) #7, !dbg !1217
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef 0, float noundef 0.000000e+00) #7, !dbg !1218
  tail call void @BtlObjAnim_SamplePose(ptr noundef %44) #7, !dbg !1219
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %44) #7, !dbg !1220
  %45 = tail call i32 @BattleSide_GetMemberCount(i32 noundef %4) #7, !dbg !1221
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 2456, !dbg !1222
  store i32 %45, ptr %46, align 8, !dbg !1223
  %47 = tail call i32 @BattleSide_GetUnk1FC(i32 noundef %4) #7, !dbg !1224
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 4864, !dbg !1225
  store i32 %47, ptr %48, align 8, !dbg !1226
  %49 = tail call i32 @BattleSide_GetUnk200(i32 noundef %4) #7, !dbg !1227
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 3316, !dbg !1228
  store i32 %49, ptr %50, align 4, !dbg !1229
    #dbg_value(ptr %0, !916, !DIExpression(), !1230)
    #dbg_value(i32 0, !917, !DIExpression(), !1230)
  %51 = load i32, ptr %46, align 8, !dbg !1232
  %52 = icmp sgt i32 %51, 0, !dbg !1233
  br i1 %52, label %53, label %231, !dbg !1234

53:                                               ; preds = %41
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  br label %55, !dbg !1234

55:                                               ; preds = %55, %53
  %56 = phi i64 [ 0, %53 ], [ %84, %55 ]
    #dbg_value(i64 %56, !917, !DIExpression(), !1230)
    #dbg_value(ptr %0, !844, !DIExpression(), !1235)
    #dbg_value(i64 %56, !845, !DIExpression(), !1235)
  %57 = getelementptr inbounds nuw %struct.BtlMgrMember, ptr %54, i64 %56, !dbg !1237
  %58 = addrspacecast ptr %57 to ptr addrspace(271), !dbg !1238
    #dbg_value(ptr addrspace(271) %58, !846, !DIExpression(), !1235)
  %59 = load i32, ptr %0, align 8, !dbg !1239
  %60 = trunc nuw nsw i64 %56 to i32, !dbg !1240
  %61 = tail call ptr @BattleSide_GetMember(i32 noundef %59, i32 noundef %60) #7, !dbg !1240
  %62 = addrspacecast ptr %61 to ptr addrspace(271), !dbg !1241
    #dbg_value(ptr addrspace(271) %62, !847, !DIExpression(), !1235)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 40, !dbg !1242
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1243
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 12, !dbg !1244
  store i32 %64, ptr addrspace(271) %65, align 4, !dbg !1245
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 44, !dbg !1246
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1247
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 16, !dbg !1248
  store i32 %67, ptr addrspace(271) %68, align 4, !dbg !1249
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 48, !dbg !1250
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1251
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 20, !dbg !1252
  store i32 %70, ptr addrspace(271) %71, align 4, !dbg !1253
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 52, !dbg !1254
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1255
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 24, !dbg !1256
  store i32 %73, ptr addrspace(271) %74, align 4, !dbg !1257
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 56, !dbg !1258
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1259
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 28, !dbg !1260
  store i32 %76, ptr addrspace(271) %77, align 4, !dbg !1261
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 60, !dbg !1262
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1263
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 32, !dbg !1264
  store i32 %79, ptr addrspace(271) %80, align 4, !dbg !1265
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 64, !dbg !1266
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1267
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 36, !dbg !1268
  store i32 %82, ptr addrspace(271) %83, align 4, !dbg !1269
  %84 = add nuw nsw i64 %56, 1, !dbg !1270
    #dbg_value(i64 %84, !917, !DIExpression(), !1230)
  %85 = load i32, ptr %46, align 8, !dbg !1232
  %86 = sext i32 %85 to i64, !dbg !1271
  %87 = icmp slt i64 %84, %86, !dbg !1271
  br i1 %87, label %55, label %88, !dbg !1272, !llvm.loop !1273

88:                                               ; preds = %55
    #dbg_value(ptr %0, !996, !DIExpression(), !1276)
    #dbg_value(i32 0, !997, !DIExpression(), !1276)
  %89 = icmp sgt i32 %85, 0, !dbg !1278
  br i1 %89, label %90, label %231, !dbg !1279

90:                                               ; preds = %88, %90
  %91 = phi i64 [ %110, %90 ], [ 0, %88 ]
    #dbg_value(i64 %91, !997, !DIExpression(), !1276)
    #dbg_value(ptr %0, !968, !DIExpression(), !1280)
    #dbg_value(i64 %91, !969, !DIExpression(), !1280)
  %92 = getelementptr inbounds nuw %struct.BtlMgrMember, ptr %54, i64 %91, !dbg !1282
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !1283
    #dbg_value(ptr addrspace(271) %93, !970, !DIExpression(), !1280)
  %94 = load i32, ptr %0, align 8, !dbg !1284
  %95 = trunc nuw nsw i64 %91 to i32, !dbg !1285
  %96 = tail call ptr @BattleSide_GetMember(i32 noundef %94, i32 noundef %95) #7, !dbg !1285
  %97 = addrspacecast ptr %96 to ptr addrspace(271), !dbg !1286
    #dbg_value(ptr addrspace(271) %97, !971, !DIExpression(), !1280)
    #dbg_value(i32 0, !972, !DIExpression(), !1280)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 72
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 40
  %100 = load i32, ptr addrspace(271) %98, align 4, !dbg !1287
  store i32 %100, ptr addrspace(271) %99, align 4, !dbg !1288
    #dbg_value(i32 1, !972, !DIExpression(), !1280)
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 76, !dbg !1289
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !1290
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 44, !dbg !1291
  store i32 %102, ptr addrspace(271) %103, align 4, !dbg !1292
    #dbg_value(i32 2, !972, !DIExpression(), !1280)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 80, !dbg !1289
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1293
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 48, !dbg !1291
  store i32 %105, ptr addrspace(271) %106, align 4, !dbg !1294
    #dbg_value(i32 3, !972, !DIExpression(), !1280)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 84, !dbg !1289
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !1295
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 52, !dbg !1291
  store i32 %108, ptr addrspace(271) %109, align 4, !dbg !1296
    #dbg_value(i32 4, !972, !DIExpression(), !1280)
  %110 = add nuw nsw i64 %91, 1, !dbg !1297
    #dbg_value(i64 %110, !997, !DIExpression(), !1276)
  %111 = load i32, ptr %46, align 8, !dbg !1298
  %112 = sext i32 %111 to i64, !dbg !1299
  %113 = icmp slt i64 %110, %112, !dbg !1299
  br i1 %113, label %90, label %114, !dbg !1300, !llvm.loop !1301

114:                                              ; preds = %90
  %115 = icmp sgt i32 %111, 0, !dbg !1304
    #dbg_value(i32 0, !1105, !DIExpression(), !1158)
  br i1 %115, label %116, label %231, !dbg !1305

116:                                              ; preds = %114
  %117 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  %118 = add nsw i32 %4, -2
  %119 = addrspacecast ptr %117 to ptr addrspace(271)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 12
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 16
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 20
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 24
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 28
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 32
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 36
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 40
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 44
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 48
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 52
  %131 = getelementptr inbounds nuw i8, ptr %3, i64 40
  %132 = getelementptr inbounds nuw i8, ptr %3, i64 44
  %133 = getelementptr inbounds nuw i8, ptr %3, i64 48
  %134 = getelementptr inbounds nuw i8, ptr %3, i64 52
  %135 = getelementptr inbounds nuw i8, ptr %3, i64 56
  %136 = getelementptr inbounds nuw i8, ptr %3, i64 60
  %137 = getelementptr inbounds nuw i8, ptr %3, i64 64
  %138 = getelementptr inbounds nuw i8, ptr %3, i64 72
  %139 = getelementptr inbounds nuw i8, ptr %3, i64 76
  %140 = getelementptr inbounds nuw i8, ptr %3, i64 80
  %141 = getelementptr inbounds nuw i8, ptr %3, i64 84
  %142 = getelementptr inbounds nuw i8, ptr %3, i64 68
  br label %143, !dbg !1305

143:                                              ; preds = %116, %222
  %144 = phi i64 [ 0, %116 ], [ %227, %222 ]
    #dbg_value(i64 %144, !1105, !DIExpression(), !1158)
  %145 = getelementptr inbounds nuw %struct.BtlMgrMember, ptr %117, i64 %144, !dbg !1306
  %146 = addrspacecast ptr %145 to ptr addrspace(271), !dbg !1307
    #dbg_value(ptr addrspace(271) %146, !1108, !DIExpression(), !1158)
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 8, !dbg !1308
  store i32 1, ptr addrspace(271) %147, align 4, !dbg !1309
  %148 = trunc nuw nsw i64 %144 to i32, !dbg !1310
  %149 = call i32 @BattleSide_GetMemberChara(i32 noundef %4, i32 noundef %148) #7, !dbg !1310
  store i32 %149, ptr addrspace(271) %146, align 4, !dbg !1311
  %150 = call i32 @BattleSide_GetMemberCostume(i32 noundef %4, i32 noundef %148) #7, !dbg !1312
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 4, !dbg !1313
  store i32 %150, ptr addrspace(271) %151, align 4, !dbg !1314
  %152 = call ptr @BattleSide_GetMember(i32 noundef %4, i32 noundef %148) #7, !dbg !1315
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 12, !dbg !1316
  %154 = load i32, ptr %153, align 4, !dbg !1317
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 56, !dbg !1318
  store i32 %154, ptr addrspace(271) %155, align 4, !dbg !1319
  %156 = call ptr @BattleSide_GetMember(i32 noundef %4, i32 noundef %148) #7, !dbg !1320
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 68, !dbg !1321
  %158 = load i32, ptr %157, align 4, !dbg !1322
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 60, !dbg !1323
  store i32 %158, ptr addrspace(271) %159, align 4, !dbg !1324
  %160 = call ptr @BattleSide_GetMember(i32 noundef %4, i32 noundef %148) #7, !dbg !1325
  %161 = addrspacecast ptr %160 to ptr addrspace(271), !dbg !1326
    #dbg_value(ptr addrspace(271) %161, !1107, !DIExpression(), !1158)
  br i1 %32, label %162, label %220, !dbg !1327

162:                                              ; preds = %143
  %163 = call i32 @Port_FightMember(i32 noundef %118) #7, !dbg !1328
    #dbg_value(i32 %163, !1139, !DIExpression(), !1329)
  store i32 1, ptr %46, align 8, !dbg !1330
  %164 = call i32 @Port_FightChara(i32 noundef %118) #7, !dbg !1331
  store i32 %164, ptr addrspace(271) %146, align 4, !dbg !1332
  %165 = call i32 @Port_FightCostume(i32 noundef %118) #7, !dbg !1333
  store i32 %165, ptr addrspace(271) %151, align 4, !dbg !1334
  %166 = icmp sgt i32 %163, -1, !dbg !1335
  br i1 %166, label %167, label %196, !dbg !1337

167:                                              ; preds = %162
  %168 = lshr i32 %163, 3, !dbg !1338
  %169 = and i32 %163, 7, !dbg !1340
  %170 = call ptr @BattleSide_GetMember(i32 noundef %168, i32 noundef %169) #7, !dbg !1341
  %171 = addrspacecast ptr %170 to ptr addrspace(271), !dbg !1342
    #dbg_value(ptr addrspace(271) %171, !1107, !DIExpression(), !1158)
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 68, !dbg !1343
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !1344
  store i32 %173, ptr addrspace(271) %159, align 4, !dbg !1345
    #dbg_value(ptr %0, !1346, !DIExpression(), !1354)
    #dbg_value(ptr %170, !1351, !DIExpression(), !1354)
    #dbg_value(ptr addrspace(271) %119, !1352, !DIExpression(), !1354)
    #dbg_value(i64 0, !1353, !DIExpression(), !1354)
  %174 = getelementptr inbounds nuw i8, ptr %170, i64 40, !dbg !1356
  %175 = load i32, ptr %174, align 4, !dbg !1359
  store i32 %175, ptr addrspace(271) %120, align 4, !dbg !1360
    #dbg_value(i64 1, !1353, !DIExpression(), !1354)
  %176 = getelementptr inbounds nuw i8, ptr %170, i64 44, !dbg !1356
  %177 = load i32, ptr %176, align 4, !dbg !1361
  store i32 %177, ptr addrspace(271) %121, align 4, !dbg !1362
    #dbg_value(i64 2, !1353, !DIExpression(), !1354)
  %178 = getelementptr inbounds nuw i8, ptr %170, i64 48, !dbg !1356
  %179 = load i32, ptr %178, align 4, !dbg !1363
  store i32 %179, ptr addrspace(271) %122, align 4, !dbg !1364
    #dbg_value(i64 3, !1353, !DIExpression(), !1354)
  %180 = getelementptr inbounds nuw i8, ptr %170, i64 52, !dbg !1356
  %181 = load i32, ptr %180, align 4, !dbg !1365
  store i32 %181, ptr addrspace(271) %123, align 4, !dbg !1366
    #dbg_value(i64 4, !1353, !DIExpression(), !1354)
  %182 = getelementptr inbounds nuw i8, ptr %170, i64 56, !dbg !1356
  %183 = load i32, ptr %182, align 4, !dbg !1367
  store i32 %183, ptr addrspace(271) %124, align 4, !dbg !1368
    #dbg_value(i64 5, !1353, !DIExpression(), !1354)
  %184 = getelementptr inbounds nuw i8, ptr %170, i64 60, !dbg !1356
  %185 = load i32, ptr %184, align 4, !dbg !1369
  store i32 %185, ptr addrspace(271) %125, align 4, !dbg !1370
    #dbg_value(i64 6, !1353, !DIExpression(), !1354)
  %186 = getelementptr inbounds nuw i8, ptr %170, i64 64, !dbg !1356
  %187 = load i32, ptr %186, align 4, !dbg !1371
  store i32 %187, ptr addrspace(271) %126, align 4, !dbg !1372
    #dbg_value(i64 7, !1353, !DIExpression(), !1354)
  %188 = getelementptr inbounds nuw i8, ptr %170, i64 72
    #dbg_value(i64 0, !1353, !DIExpression(), !1354)
  %189 = load i32, ptr %188, align 4, !dbg !1373
  store i32 %189, ptr addrspace(271) %127, align 4, !dbg !1376
    #dbg_value(i64 1, !1353, !DIExpression(), !1354)
  %190 = getelementptr inbounds nuw i8, ptr %170, i64 76, !dbg !1377
  %191 = load i32, ptr %190, align 4, !dbg !1378
  store i32 %191, ptr addrspace(271) %128, align 4, !dbg !1379
    #dbg_value(i64 2, !1353, !DIExpression(), !1354)
  %192 = getelementptr inbounds nuw i8, ptr %170, i64 80, !dbg !1377
  %193 = load i32, ptr %192, align 4, !dbg !1380
  store i32 %193, ptr addrspace(271) %129, align 4, !dbg !1381
    #dbg_value(i64 3, !1353, !DIExpression(), !1354)
  %194 = getelementptr inbounds nuw i8, ptr %170, i64 84, !dbg !1377
  %195 = load i32, ptr %194, align 4, !dbg !1382
  store i32 %195, ptr addrspace(271) %130, align 4, !dbg !1383
    #dbg_value(i64 4, !1353, !DIExpression(), !1354)
  br label %196, !dbg !1384

196:                                              ; preds = %167, %162
  %197 = phi ptr addrspace(271) [ %171, %167 ], [ %161, %162 ], !dbg !1385
    #dbg_value(ptr addrspace(271) %197, !1107, !DIExpression(), !1158)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1386
  %198 = call i32 @Port_ModSelectItems(i32 noundef %4, ptr noundef nonnull %2) #7, !dbg !1387
  %199 = icmp eq i32 %198, 0, !dbg !1388
  br i1 %199, label %219, label %200, !dbg !1389

200:                                              ; preds = %196
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1390
  %201 = load i32, ptr addrspace(271) %146, align 4, !dbg !1391
  %202 = load i32, ptr addrspace(271) %151, align 4, !dbg !1392
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 12, !dbg !1393
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !1393
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 16, !dbg !1394
  %206 = load float, ptr addrspace(271) %205, align 4, !dbg !1394
  call void @BtlMember_Init(ptr noundef nonnull %3, i32 noundef %201, i32 noundef %202, i32 noundef 0, i32 noundef %204, float noundef %206, ptr noundef nonnull %2) #7, !dbg !1395
    #dbg_value(ptr %0, !1346, !DIExpression(), !1396)
    #dbg_value(ptr %3, !1351, !DIExpression(), !1396)
    #dbg_value(ptr addrspace(271) %119, !1352, !DIExpression(), !1396)
    #dbg_value(i64 0, !1353, !DIExpression(), !1396)
  %207 = load i32, ptr %131, align 4, !dbg !1398
  store i32 %207, ptr addrspace(271) %120, align 4, !dbg !1399
    #dbg_value(i64 1, !1353, !DIExpression(), !1396)
  %208 = load i32, ptr %132, align 4, !dbg !1400
  store i32 %208, ptr addrspace(271) %121, align 4, !dbg !1401
    #dbg_value(i64 2, !1353, !DIExpression(), !1396)
  %209 = load i32, ptr %133, align 4, !dbg !1402
  store i32 %209, ptr addrspace(271) %122, align 4, !dbg !1403
    #dbg_value(i64 3, !1353, !DIExpression(), !1396)
  %210 = load i32, ptr %134, align 4, !dbg !1404
  store i32 %210, ptr addrspace(271) %123, align 4, !dbg !1405
    #dbg_value(i64 4, !1353, !DIExpression(), !1396)
  %211 = load i32, ptr %135, align 4, !dbg !1406
  store i32 %211, ptr addrspace(271) %124, align 4, !dbg !1407
    #dbg_value(i64 5, !1353, !DIExpression(), !1396)
  %212 = load i32, ptr %136, align 4, !dbg !1408
  store i32 %212, ptr addrspace(271) %125, align 4, !dbg !1409
    #dbg_value(i64 6, !1353, !DIExpression(), !1396)
  %213 = load i32, ptr %137, align 4, !dbg !1410
  store i32 %213, ptr addrspace(271) %126, align 4, !dbg !1411
    #dbg_value(i64 0, !1353, !DIExpression(), !1396)
  %214 = load i32, ptr %138, align 4, !dbg !1412
  store i32 %214, ptr addrspace(271) %127, align 4, !dbg !1413
    #dbg_value(i64 1, !1353, !DIExpression(), !1396)
  %215 = load i32, ptr %139, align 4, !dbg !1414
  store i32 %215, ptr addrspace(271) %128, align 4, !dbg !1415
    #dbg_value(i64 2, !1353, !DIExpression(), !1396)
  %216 = load i32, ptr %140, align 4, !dbg !1416
  store i32 %216, ptr addrspace(271) %129, align 4, !dbg !1417
    #dbg_value(i64 3, !1353, !DIExpression(), !1396)
  %217 = load i32, ptr %141, align 4, !dbg !1418
  store i32 %217, ptr addrspace(271) %130, align 4, !dbg !1419
    #dbg_value(i64 4, !1353, !DIExpression(), !1396)
  %218 = load i32, ptr %142, align 4, !dbg !1420
  store i32 %218, ptr addrspace(271) %159, align 4, !dbg !1421
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1422
  br label %219, !dbg !1423

219:                                              ; preds = %200, %196
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1424
  br label %222

220:                                              ; preds = %143
  %221 = call i32 @BattleSide_GetMemberVariant(i32 noundef %4, i32 noundef %148) #7, !dbg !1425
    #dbg_value(i32 %221, !1149, !DIExpression(), !1426)
    #dbg_value(float %226, !1151, !DIExpression(), !1426)
    #dbg_value(i64 %144, !1152, !DIExpression(), !1426)
    #dbg_value(ptr %0, !1153, !DIExpression(), !1426)
  br label %222, !dbg !1427

222:                                              ; preds = %220, %219
  %223 = phi ptr addrspace(271) [ %161, %220 ], [ %197, %219 ]
  %224 = phi i32 [ %221, %220 ], [ 0, %219 ]
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 16, !dbg !1385
  %226 = load float, ptr addrspace(271) %225, align 4, !dbg !1385
  call void @BtlMember_LoadParams(ptr noundef nonnull %0, i32 noundef %148, i32 noundef 1, float noundef %226, i32 noundef %224) #7, !dbg !1385
  %227 = add nuw nsw i64 %144, 1, !dbg !1428
    #dbg_value(i64 %227, !1105, !DIExpression(), !1158)
  %228 = load i32, ptr %46, align 8, !dbg !1429
  %229 = sext i32 %228 to i64, !dbg !1430
  %230 = icmp slt i64 %227, %229, !dbg !1430
  br i1 %230, label %143, label %231, !dbg !1431, !llvm.loop !1432

231:                                              ; preds = %222, %88, %41, %114
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 2460, !dbg !1435
  store i32 0, ptr %232, align 4, !dbg !1436
  %233 = call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 27) #7, !dbg !1437
  %234 = icmp eq i32 %233, 0, !dbg !1439
  br i1 %234, label %236, label %235, !dbg !1440

235:                                              ; preds = %231
  store i32 100000, ptr %232, align 4, !dbg !1441
  br label %236, !dbg !1443

236:                                              ; preds = %235, %231
  %237 = call ptr @BattleResult_GetPtr() #7, !dbg !1444
  %238 = addrspacecast ptr %237 to ptr addrspace(271), !dbg !1445
    #dbg_value(ptr addrspace(271) %238, !1109, !DIExpression(), !1158)
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 28, !dbg !1446
  %240 = load i32, ptr %0, align 8, !dbg !1447
  %241 = getelementptr inbounds i32, ptr addrspace(271) %239, i32 %240, !dbg !1448
  store i32 0, ptr addrspace(271) %241, align 4, !dbg !1449
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 36, !dbg !1450
  %243 = load i32, ptr %0, align 8, !dbg !1451
  %244 = getelementptr inbounds i32, ptr addrspace(271) %242, i32 %243, !dbg !1452
  store i32 0, ptr addrspace(271) %244, align 4, !dbg !1453
  %245 = call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #7, !dbg !1454
  %246 = getelementptr inbounds nuw i8, ptr %245, i64 32, !dbg !1456
  %247 = load i32, ptr %246, align 4, !dbg !1456
  %248 = icmp eq i32 %247, 0, !dbg !1457
  br i1 %248, label %254, label %249, !dbg !1458

249:                                              ; preds = %236
  %250 = call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #7, !dbg !1459
  %251 = getelementptr inbounds nuw i8, ptr %250, i64 2624, !dbg !1461
  %252 = load i32, ptr %251, align 4, !dbg !1462
  %253 = or i32 %252, 1073741824, !dbg !1463
  store i32 %253, ptr %251, align 4, !dbg !1464
  br label %254, !dbg !1465

254:                                              ; preds = %249, %236
  call fastcc void @Port_PatchFighterSkillData(ptr noundef nonnull %0) #9, !dbg !1466
  call void @Port_StoryCombatBind(ptr noundef nonnull %0, i32 noundef 1) #7, !dbg !1467
  call fastcc void @Port_FusionCombatTrace(ptr noundef nonnull %0, ptr noundef nonnull @.str) #9, !dbg !1469
  ret void, !dbg !1470
}

; Function Attrs: noimplicitfloat
declare !dbg !1471 dso_local void @BtlChar_SetStage(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1472 dso_local i32 @BattleSide_GetOptionA(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1473 dso_local i32 @BattleSide_GetOptionB(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1474 dso_local void @BtlInput_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1475 dso_local void @BtlAct_ClearQueue(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1476 dso_local i32 @BattleSide_IsCpu(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1477 dso_local i32 @Port_FightPad(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1480 dso_local i32 @Port_ThirdAi() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1481 dso_local void @Port_PlayerLog(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1484 dso_local void @Port_TakeoverApply(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1487 dso_local void @BtlChar_PlaceAtStart(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1488 dso_local void @BtlReplay_Rewind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1489 dso_local void @BtlChar_ResetLook(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1490 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1491 dso_local void @BtlChar_PoseToObj(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1492 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1495 dso_local void @BtlObjAnim_SamplePose(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1496 dso_local void @BtlObjPose_CalcMatrices(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1497 dso_local i32 @BattleSide_GetMemberCount(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1498 dso_local i32 @BattleSide_GetUnk1FC(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1499 dso_local i32 @BattleSide_GetUnk200(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1500 dso_local i32 @BattleSide_GetMemberChara(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1503 dso_local i32 @BattleSide_GetMemberCostume(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1504 dso_local i32 @Port_FightMember(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local i32 @Port_FightChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1506 dso_local i32 @Port_FightCostume(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1507 dso_local i32 @Port_ModSelectItems(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1511 dso_local void @BtlMember_Init(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1515 dso_local void @BtlMember_LoadParams(ptr noundef, i32 noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1518 dso_local i32 @BattleSide_GetMemberVariant(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1519 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1522 dso_local ptr @BattleResult_GetPtr() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1526 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @Port_PatchFighterSkillData(ptr noundef %0) unnamed_addr #0 !dbg !1530 {
    #dbg_value(ptr %0, !1532, !DIExpression(), !1535)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !1536
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1537
    #dbg_value(ptr addrspace(271) %3, !1533, !DIExpression(), !1535)
  %4 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #7, !dbg !1538
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1539
    #dbg_value(ptr addrspace(271) %5, !1534, !DIExpression(), !1535)
  %6 = icmp ne ptr addrspace(271) %3, null, !dbg !1540
  %7 = icmp ne ptr addrspace(271) %5, null
  %8 = select i1 %6, i1 %7, i1 false, !dbg !1542
  br i1 %8, label %9, label %116, !dbg !1542

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1543
  %11 = load i32, ptr %10, align 4, !dbg !1543
  %12 = load i32, ptr addrspace(271) %5, align 4, !dbg !1545
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2332, !dbg !1546
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1546
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1546
  tail call void @Port_Beta8Ssj4Load(i32 noundef %11, i32 noundef %12, ptr noundef %15) #7, !dbg !1547
  %16 = load i32, ptr addrspace(271) %5, align 4, !dbg !1548
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1549
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1549
  %19 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1550
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1550
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 188, !dbg !1551
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1552
  tail call void @Port_PatchSkillText(i32 noundef %16, i32 noundef %18, ptr noundef %20, ptr noundef %22) #7, !dbg !1553
  %23 = load i32, ptr addrspace(271) %5, align 4, !dbg !1554
  %24 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1555
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1555
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2336, !dbg !1556
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !1556
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1556
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2340, !dbg !1557
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !1557
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1557
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2348, !dbg !1558
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !1558
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1558
    #dbg_value(i32 %23, !1559, !DIExpression(), !1578)
    #dbg_value(ptr %25, !1564, !DIExpression(), !1578)
    #dbg_value(ptr %28, !1565, !DIExpression(), !1578)
    #dbg_value(ptr %31, !1566, !DIExpression(), !1578)
    #dbg_value(ptr %34, !1567, !DIExpression(), !1578)
  switch i32 %23, label %115 [
    i32 276, label %35
    i32 275, label %35
    i32 261, label %35
  ], !dbg !1580

35:                                               ; preds = %9, %9, %9
  %36 = icmp eq ptr %25, null, !dbg !1582
  br i1 %36, label %39, label %37, !dbg !1583

37:                                               ; preds = %35
    #dbg_value(float 0x3FB5400000000000, !1569, !DIExpression(), !1584)
  %38 = getelementptr inbounds nuw i8, ptr %25, i64 124, !dbg !1585
    #dbg_value(ptr %38, !1586, !DIExpression(), !1593)
    #dbg_value(i32 1034551296, !1591, !DIExpression(), !1593)
    #dbg_value(i32 1034551296, !1592, !DIExpression(), !1593)
  store i32 1034551296, ptr %38, align 1, !dbg !1595
  br label %39, !dbg !1596

39:                                               ; preds = %37, %35
  %40 = icmp eq ptr %28, null, !dbg !1597
  br i1 %40, label %77, label %41, !dbg !1599

41:                                               ; preds = %39, %67
  %42 = phi i64 [ %76, %67 ], [ 0, %39 ]
    #dbg_value(i64 %42, !1568, !DIExpression(), !1578)
  %43 = mul nuw nsw i64 %42, 48, !dbg !1600
  %44 = getelementptr inbounds nuw i8, ptr %28, i64 %43, !dbg !1603
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 4, !dbg !1604
  %46 = getelementptr inbounds nuw [2 x i32], ptr @sShadowMelee, i64 %42, !dbg !1605
  %47 = load i32, ptr %46, align 16, !dbg !1605
    #dbg_value(ptr %45, !1606, !DIExpression(), !1610)
    #dbg_value(i32 %47, !1609, !DIExpression(), !1610)
  %48 = trunc i32 %47 to i16, !dbg !1612
  store i16 %48, ptr %45, align 1, !dbg !1613
  %49 = getelementptr inbounds nuw i8, ptr %44, i64 6, !dbg !1614
    #dbg_value(ptr %49, !1606, !DIExpression(), !1615)
    #dbg_value(i32 0, !1609, !DIExpression(), !1615)
  store i16 0, ptr %49, align 1, !dbg !1617
  %50 = or disjoint i64 %42, 1, !dbg !1618
    #dbg_value(i64 %50, !1568, !DIExpression(), !1578)
  %51 = mul nuw nsw i64 %50, 48, !dbg !1600
  %52 = getelementptr inbounds nuw i8, ptr %28, i64 %51, !dbg !1603
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 4, !dbg !1604
  %54 = getelementptr inbounds nuw [2 x i32], ptr @sShadowMelee, i64 %50, !dbg !1605
  %55 = load i32, ptr %54, align 8, !dbg !1605
    #dbg_value(ptr %53, !1606, !DIExpression(), !1610)
    #dbg_value(i32 %55, !1609, !DIExpression(), !1610)
  %56 = trunc i32 %55 to i16, !dbg !1619
  store i16 %56, ptr %53, align 1, !dbg !1620
  %57 = getelementptr inbounds nuw i8, ptr %52, i64 6, !dbg !1614
    #dbg_value(ptr %57, !1606, !DIExpression(), !1615)
  store i16 0, ptr %57, align 1, !dbg !1621
  %58 = or disjoint i64 %42, 2, !dbg !1622
    #dbg_value(i64 %58, !1568, !DIExpression(), !1578)
  %59 = mul nuw nsw i64 %58, 48, !dbg !1600
  %60 = getelementptr inbounds nuw i8, ptr %28, i64 %59, !dbg !1603
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 4, !dbg !1604
  %62 = getelementptr inbounds nuw [2 x i32], ptr @sShadowMelee, i64 %58, !dbg !1605
  %63 = load i32, ptr %62, align 16, !dbg !1605
    #dbg_value(ptr %61, !1606, !DIExpression(), !1610)
    #dbg_value(i32 %63, !1609, !DIExpression(), !1610)
  %64 = trunc i32 %63 to i16, !dbg !1623
  store i16 %64, ptr %61, align 1, !dbg !1624
  %65 = getelementptr inbounds nuw i8, ptr %60, i64 6, !dbg !1614
    #dbg_value(ptr %65, !1606, !DIExpression(), !1615)
  store i16 0, ptr %65, align 1, !dbg !1625
    #dbg_value(i64 %42, !1568, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1578)
  %66 = icmp eq i64 %42, 160, !dbg !1626
  br i1 %66, label %77, label %67, !dbg !1627, !llvm.loop !1628

67:                                               ; preds = %41
  %68 = or disjoint i64 %42, 3, !dbg !1631
    #dbg_value(i64 %68, !1568, !DIExpression(), !1578)
    #dbg_value(i64 %68, !1568, !DIExpression(), !1578)
  %69 = mul nuw nsw i64 %68, 48, !dbg !1600
  %70 = getelementptr inbounds nuw i8, ptr %28, i64 %69, !dbg !1603
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 4, !dbg !1604
  %72 = getelementptr inbounds nuw [2 x i32], ptr @sShadowMelee, i64 %68, !dbg !1605
  %73 = load i32, ptr %72, align 8, !dbg !1605
    #dbg_value(ptr %71, !1606, !DIExpression(), !1610)
    #dbg_value(i32 %73, !1609, !DIExpression(), !1610)
  %74 = trunc i32 %73 to i16, !dbg !1632
  store i16 %74, ptr %71, align 1, !dbg !1633
  %75 = getelementptr inbounds nuw i8, ptr %70, i64 6, !dbg !1614
    #dbg_value(ptr %75, !1606, !DIExpression(), !1615)
    #dbg_value(i32 0, !1609, !DIExpression(), !1615)
  store i16 0, ptr %75, align 1, !dbg !1634
  %76 = add nuw nsw i64 %42, 4, !dbg !1635
    #dbg_value(i64 %76, !1568, !DIExpression(), !1578)
  br label %41, !dbg !1636

77:                                               ; preds = %41, %39
  %78 = icmp eq ptr %31, null, !dbg !1637
  br i1 %78, label %106, label %79, !dbg !1639

79:                                               ; preds = %77
    #dbg_value(i64 0, !1568, !DIExpression(), !1578)
  %80 = getelementptr inbounds nuw i8, ptr %31, i64 4, !dbg !1640
    #dbg_value(ptr %80, !1586, !DIExpression(), !1643)
    #dbg_value(i32 15148, !1591, !DIExpression(), !1643)
    #dbg_value(i32 15148, !1592, !DIExpression(), !1643)
  store i32 15148, ptr %80, align 1, !dbg !1645
  %81 = getelementptr inbounds nuw i8, ptr %31, i64 8, !dbg !1646
    #dbg_value(ptr %81, !1586, !DIExpression(), !1647)
    #dbg_value(i32 7574, !1591, !DIExpression(), !1647)
    #dbg_value(i32 7574, !1592, !DIExpression(), !1647)
  store i32 7574, ptr %81, align 1, !dbg !1649
    #dbg_value(i64 1, !1568, !DIExpression(), !1578)
  %82 = getelementptr inbounds nuw i8, ptr %31, i64 56, !dbg !1640
    #dbg_value(ptr %82, !1586, !DIExpression(), !1643)
    #dbg_value(i32 75829, !1591, !DIExpression(), !1643)
    #dbg_value(i32 75829, !1592, !DIExpression(), !1643)
  store i32 75829, ptr %82, align 1, !dbg !1650
  %83 = getelementptr inbounds nuw i8, ptr %31, i64 60, !dbg !1646
    #dbg_value(ptr %83, !1586, !DIExpression(), !1647)
    #dbg_value(i32 37914, !1591, !DIExpression(), !1647)
    #dbg_value(i32 37914, !1592, !DIExpression(), !1647)
  store i32 37914, ptr %83, align 1, !dbg !1651
    #dbg_value(i64 2, !1568, !DIExpression(), !1578)
  %84 = getelementptr inbounds nuw i8, ptr %31, i64 108, !dbg !1640
    #dbg_value(ptr %84, !1586, !DIExpression(), !1643)
  store i32 75829, ptr %84, align 1, !dbg !1652
  %85 = getelementptr inbounds nuw i8, ptr %31, i64 112, !dbg !1646
    #dbg_value(ptr %85, !1586, !DIExpression(), !1647)
  store i32 37914, ptr %85, align 1, !dbg !1653
    #dbg_value(i64 3, !1568, !DIExpression(), !1578)
  %86 = getelementptr inbounds nuw i8, ptr %31, i64 160, !dbg !1640
    #dbg_value(ptr %86, !1586, !DIExpression(), !1643)
  store i32 75829, ptr %86, align 1, !dbg !1654
  %87 = getelementptr inbounds nuw i8, ptr %31, i64 164, !dbg !1646
    #dbg_value(ptr %87, !1586, !DIExpression(), !1647)
  store i32 37914, ptr %87, align 1, !dbg !1655
    #dbg_value(i64 4, !1568, !DIExpression(), !1578)
  %88 = getelementptr inbounds nuw i8, ptr %31, i64 212, !dbg !1640
    #dbg_value(ptr %88, !1586, !DIExpression(), !1643)
  store i32 75829, ptr %88, align 1, !dbg !1656
  %89 = getelementptr inbounds nuw i8, ptr %31, i64 216, !dbg !1646
    #dbg_value(ptr %89, !1586, !DIExpression(), !1647)
  store i32 37914, ptr %89, align 1, !dbg !1657
    #dbg_value(i64 5, !1568, !DIExpression(), !1578)
  %90 = getelementptr inbounds nuw i8, ptr %31, i64 264, !dbg !1640
    #dbg_value(ptr %90, !1586, !DIExpression(), !1643)
  store i32 75829, ptr %90, align 1, !dbg !1658
  %91 = getelementptr inbounds nuw i8, ptr %31, i64 268, !dbg !1646
    #dbg_value(ptr %91, !1586, !DIExpression(), !1647)
  store i32 37914, ptr %91, align 1, !dbg !1659
    #dbg_value(i64 6, !1568, !DIExpression(), !1578)
  %92 = getelementptr inbounds nuw i8, ptr %31, i64 316, !dbg !1640
    #dbg_value(ptr %92, !1586, !DIExpression(), !1643)
    #dbg_value(i32 1674, !1591, !DIExpression(), !1643)
    #dbg_value(i32 1674, !1592, !DIExpression(), !1643)
  store i32 1674, ptr %92, align 1, !dbg !1660
  %93 = getelementptr inbounds nuw i8, ptr %31, i64 320, !dbg !1646
    #dbg_value(ptr %93, !1586, !DIExpression(), !1647)
    #dbg_value(i32 504, !1591, !DIExpression(), !1647)
    #dbg_value(i32 504, !1592, !DIExpression(), !1647)
  store i32 504, ptr %93, align 1, !dbg !1661
    #dbg_value(i64 7, !1568, !DIExpression(), !1578)
  %94 = getelementptr inbounds nuw i8, ptr %31, i64 368, !dbg !1640
    #dbg_value(ptr %94, !1586, !DIExpression(), !1643)
    #dbg_value(i32 75829, !1591, !DIExpression(), !1643)
    #dbg_value(i32 75829, !1592, !DIExpression(), !1643)
  store i32 75829, ptr %94, align 1, !dbg !1662
  %95 = getelementptr inbounds nuw i8, ptr %31, i64 372, !dbg !1646
    #dbg_value(ptr %95, !1586, !DIExpression(), !1647)
    #dbg_value(i32 37914, !1591, !DIExpression(), !1647)
    #dbg_value(i32 37914, !1592, !DIExpression(), !1647)
  store i32 37914, ptr %95, align 1, !dbg !1663
    #dbg_value(i64 8, !1568, !DIExpression(), !1578)
  %96 = getelementptr inbounds nuw i8, ptr %31, i64 420, !dbg !1640
    #dbg_value(ptr %96, !1586, !DIExpression(), !1643)
  store i32 75829, ptr %96, align 1, !dbg !1664
  %97 = getelementptr inbounds nuw i8, ptr %31, i64 424, !dbg !1646
    #dbg_value(ptr %97, !1586, !DIExpression(), !1647)
  store i32 37914, ptr %97, align 1, !dbg !1665
    #dbg_value(i64 9, !1568, !DIExpression(), !1578)
  %98 = getelementptr inbounds nuw i8, ptr %31, i64 472, !dbg !1640
    #dbg_value(ptr %98, !1586, !DIExpression(), !1643)
  store i32 75829, ptr %98, align 1, !dbg !1666
  %99 = getelementptr inbounds nuw i8, ptr %31, i64 476, !dbg !1646
    #dbg_value(ptr %99, !1586, !DIExpression(), !1647)
  store i32 37914, ptr %99, align 1, !dbg !1667
    #dbg_value(i64 10, !1568, !DIExpression(), !1578)
  %100 = getelementptr inbounds nuw i8, ptr %31, i64 524, !dbg !1640
    #dbg_value(ptr %100, !1586, !DIExpression(), !1643)
    #dbg_value(i32 1674, !1591, !DIExpression(), !1643)
    #dbg_value(i32 1674, !1592, !DIExpression(), !1643)
  store i32 1674, ptr %100, align 1, !dbg !1668
  %101 = getelementptr inbounds nuw i8, ptr %31, i64 528, !dbg !1646
    #dbg_value(ptr %101, !1586, !DIExpression(), !1647)
    #dbg_value(i32 504, !1591, !DIExpression(), !1647)
    #dbg_value(i32 504, !1592, !DIExpression(), !1647)
  store i32 504, ptr %101, align 1, !dbg !1669
    #dbg_value(i64 11, !1568, !DIExpression(), !1578)
  %102 = getelementptr inbounds nuw i8, ptr %31, i64 576, !dbg !1640
    #dbg_value(ptr %102, !1586, !DIExpression(), !1643)
    #dbg_value(i32 75829, !1591, !DIExpression(), !1643)
    #dbg_value(i32 75829, !1592, !DIExpression(), !1643)
  store i32 75829, ptr %102, align 1, !dbg !1670
  %103 = getelementptr inbounds nuw i8, ptr %31, i64 580, !dbg !1646
    #dbg_value(ptr %103, !1586, !DIExpression(), !1647)
    #dbg_value(i32 37914, !1591, !DIExpression(), !1647)
    #dbg_value(i32 37914, !1592, !DIExpression(), !1647)
  store i32 37914, ptr %103, align 1, !dbg !1671
    #dbg_value(i64 12, !1568, !DIExpression(), !1578)
  %104 = getelementptr inbounds nuw i8, ptr %31, i64 628, !dbg !1640
    #dbg_value(ptr %104, !1586, !DIExpression(), !1643)
    #dbg_value(i32 207, !1591, !DIExpression(), !1643)
    #dbg_value(i32 207, !1592, !DIExpression(), !1643)
  store i32 207, ptr %104, align 1, !dbg !1672
  %105 = getelementptr inbounds nuw i8, ptr %31, i64 632, !dbg !1646
    #dbg_value(ptr %105, !1586, !DIExpression(), !1647)
    #dbg_value(i32 45, !1591, !DIExpression(), !1647)
    #dbg_value(i32 45, !1592, !DIExpression(), !1647)
  store i32 45, ptr %105, align 1, !dbg !1673
    #dbg_value(i64 13, !1568, !DIExpression(), !1578)
  br label %106, !dbg !1674

106:                                              ; preds = %79, %77
  %107 = icmp eq ptr %34, null, !dbg !1674
  br i1 %107, label %115, label %108, !dbg !1676

108:                                              ; preds = %106
  %109 = getelementptr inbounds nuw i8, ptr %34, i64 388
  %110 = getelementptr inbounds nuw i8, ptr %34, i64 400
    #dbg_value(i64 0, !1568, !DIExpression(), !1578)
    #dbg_value(ptr %109, !1586, !DIExpression(), !1677)
    #dbg_value(i32 345600, !1591, !DIExpression(), !1677)
    #dbg_value(i32 345600, !1592, !DIExpression(), !1677)
  store i32 345600, ptr %109, align 1, !dbg !1681
    #dbg_value(ptr %110, !1586, !DIExpression(), !1682)
    #dbg_value(i32 172800, !1591, !DIExpression(), !1682)
    #dbg_value(i32 172800, !1592, !DIExpression(), !1682)
  store i32 172800, ptr %110, align 1, !dbg !1684
    #dbg_value(i64 1, !1568, !DIExpression(), !1578)
  %111 = getelementptr inbounds nuw i8, ptr %34, i64 392, !dbg !1685
    #dbg_value(ptr %111, !1586, !DIExpression(), !1677)
    #dbg_value(i32 336600, !1591, !DIExpression(), !1677)
    #dbg_value(i32 336600, !1592, !DIExpression(), !1677)
  store i32 336600, ptr %111, align 1, !dbg !1686
  %112 = getelementptr inbounds nuw i8, ptr %34, i64 404, !dbg !1687
    #dbg_value(ptr %112, !1586, !DIExpression(), !1682)
    #dbg_value(i32 163800, !1591, !DIExpression(), !1682)
    #dbg_value(i32 163800, !1592, !DIExpression(), !1682)
  store i32 163800, ptr %112, align 1, !dbg !1688
    #dbg_value(i64 2, !1568, !DIExpression(), !1578)
  %113 = getelementptr inbounds nuw i8, ptr %34, i64 396, !dbg !1685
    #dbg_value(ptr %113, !1586, !DIExpression(), !1677)
    #dbg_value(i32 691200, !1591, !DIExpression(), !1677)
    #dbg_value(i32 691200, !1592, !DIExpression(), !1677)
  store i32 691200, ptr %113, align 1, !dbg !1689
  %114 = getelementptr inbounds nuw i8, ptr %34, i64 408, !dbg !1687
    #dbg_value(ptr %114, !1586, !DIExpression(), !1682)
    #dbg_value(i32 345600, !1591, !DIExpression(), !1682)
    #dbg_value(i32 345600, !1592, !DIExpression(), !1682)
  store i32 345600, ptr %114, align 1, !dbg !1690
    #dbg_value(i64 3, !1568, !DIExpression(), !1578)
  br label %115, !dbg !1691

115:                                              ; preds = %9, %106, %108
  tail call void @Port_BattleScaleObjectChanged(ptr noundef %2) #7, !dbg !1692
  br label %116, !dbg !1694

116:                                              ; preds = %115, %1
  ret void, !dbg !1695
}

; Function Attrs: noimplicitfloat
declare !dbg !1696 dso_local void @Port_StoryCombatBind(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @Port_FusionCombatTrace(ptr noundef %0, ptr noundef %1) unnamed_addr #0 !dbg !639 {
    #dbg_value(ptr %0, !646, !DIExpression(), !1699)
    #dbg_value(ptr %1, !647, !DIExpression(), !1699)
    #dbg_value(i32 0, !656, !DIExpression(), !1699)
    #dbg_value(i32 0, !657, !DIExpression(), !1699)
    #dbg_value(i32 0, !661, !DIExpression(), !1699)
  %3 = icmp eq ptr %0, null, !dbg !1700
  %4 = load i32, ptr @Port_FusionCombatTrace.count, align 4
  %5 = icmp sgt i32 %4, 511
  %6 = select i1 %3, i1 true, i1 %5, !dbg !1702
  br i1 %6, label %171, label %7, !dbg !1702

7:                                                ; preds = %2
  %8 = load i32, ptr %0, align 8, !dbg !1703
    #dbg_value(i32 %8, !663, !DIExpression(), !1699)
  %9 = icmp ugt i32 %8, 11, !dbg !1704
  br i1 %9, label %171, label %10, !dbg !1704

10:                                               ; preds = %7
  %11 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #7, !dbg !1706
    #dbg_value(ptr %11, !648, !DIExpression(), !1699)
  %12 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #7, !dbg !1707
    #dbg_value(ptr %12, !650, !DIExpression(), !1699)
  %13 = icmp ne ptr %11, null, !dbg !1708
  %14 = icmp ne ptr %12, null
  %15 = select i1 %13, i1 %14, i1 false, !dbg !1710
  br i1 %15, label %16, label %171, !dbg !1710

16:                                               ; preds = %10
  %17 = load i32, ptr %11, align 4, !dbg !1711
  %18 = add i32 %17, -224, !dbg !1713
  %19 = icmp ult i32 %18, 18, !dbg !1713
  br i1 %19, label %20, label %21, !dbg !1713

20:                                               ; preds = %16
  store i1 true, ptr @Port_FusionCombatTrace.armed, align 4, !dbg !1714
  br label %23, !dbg !1715

21:                                               ; preds = %16
  %22 = load i1, ptr @Port_FusionCombatTrace.armed, align 4, !dbg !1717
  br i1 %22, label %23, label %171, !dbg !1715

23:                                               ; preds = %20, %21
    #dbg_value(i32 %17, !658, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1699)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !1718
  %25 = load i32, ptr %24, align 8, !dbg !1720
    #dbg_value(i32 %25, !658, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1699)
  %26 = load i8, ptr %1, align 1, !dbg !1721
  %27 = icmp eq i8 %26, 116, !dbg !1722
  br i1 %27, label %28, label %30, !dbg !1723

28:                                               ; preds = %23
  %29 = tail call i32 @BtlAtk_GetId(ptr noundef nonnull %0) #7, !dbg !1724
  br label %30, !dbg !1721

30:                                               ; preds = %23, %28
  %31 = phi i32 [ %29, %28 ], [ -1, %23 ], !dbg !1725
    #dbg_value(i32 %31, !658, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1699)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1726
  %33 = load i32, ptr %32, align 4, !dbg !1727
    #dbg_value(i32 %33, !658, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1699)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3904, !dbg !1728
  %35 = load i32, ptr %34, align 4, !dbg !1729
    #dbg_value(i32 %35, !658, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1699)
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 190) #7, !dbg !1730
    #dbg_value(i32 %36, !658, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1699)
  %37 = getelementptr inbounds nuw i8, ptr %11, i64 96, !dbg !1731
  %38 = load i32, ptr %37, align 4, !dbg !1732
    #dbg_value(i32 %38, !658, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1699)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1733
  %40 = load i32, ptr %39, align 4, !dbg !1734
    #dbg_value(i32 %40, !658, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1699)
  %41 = tail call i32 @Port_FusionConsumedActor(i32 noundef %8) #7, !dbg !1735
    #dbg_value(i32 %41, !658, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1699)
  %42 = zext nneg i32 %8 to i64, !dbg !1736
  %43 = getelementptr inbounds nuw i32, ptr @Port_FusionCombatTrace.ticks, i64 %42, !dbg !1736
  %44 = load i32, ptr %43, align 4, !dbg !1737
  %45 = add nsw i32 %44, 1, !dbg !1738
  store i32 %45, ptr %43, align 4, !dbg !1739
    #dbg_value(i1 %56, !662, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i32 0, !660, !DIExpression(), !1699)
  %46 = getelementptr inbounds nuw [9 x i32], ptr @Port_FusionCombatTrace.last, i64 %42
    #dbg_value(i32 0, !661, !DIExpression(), !1699)
    #dbg_value(i32 0, !661, !DIExpression(), !1699)
    #dbg_value(i64 0, !660, !DIExpression(), !1699)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i64 1, !660, !DIExpression(), !1699)
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 4, !dbg !1740
    #dbg_value(!DIArgList(i1 poison, i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i64 2, !660, !DIExpression(), !1699)
  %48 = getelementptr inbounds nuw i8, ptr %46, i64 8, !dbg !1740
    #dbg_value(!DIArgList(i1 poison, i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i64 3, !660, !DIExpression(), !1699)
  %49 = getelementptr inbounds nuw i8, ptr %46, i64 12, !dbg !1740
    #dbg_value(!DIArgList(i1 poison, i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i64 4, !660, !DIExpression(), !1699)
  %50 = getelementptr inbounds nuw i8, ptr %46, i64 16, !dbg !1740
    #dbg_value(!DIArgList(i1 poison, i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i64 5, !660, !DIExpression(), !1699)
  %51 = getelementptr inbounds nuw i8, ptr %46, i64 20, !dbg !1740
    #dbg_value(!DIArgList(i1 poison, i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i64 6, !660, !DIExpression(), !1699)
  %52 = getelementptr inbounds nuw i8, ptr %46, i64 24, !dbg !1740
    #dbg_value(!DIArgList(i1 poison, i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i64 7, !660, !DIExpression(), !1699)
  %53 = getelementptr inbounds nuw i8, ptr %46, i64 28, !dbg !1740
    #dbg_value(!DIArgList(i1 poison, i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
    #dbg_value(i64 8, !660, !DIExpression(), !1699)
  %54 = getelementptr inbounds nuw i8, ptr %46, i64 32, !dbg !1740
    #dbg_value(!DIArgList(i1 poison, i1 poison, i32 poison, i32 poison), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_or, DW_OP_stack_value), !1699)
    #dbg_value(i64 9, !660, !DIExpression(), !1699)
  %55 = srem i32 %45, 120, !dbg !1742
  %56 = icmp eq i32 %55, 0, !dbg !1743
  %57 = load i8, ptr %1, align 1, !dbg !1744
  %58 = icmp eq i8 %57, 116, !dbg !1746
  br i1 %58, label %59, label %91, !dbg !1747

59:                                               ; preds = %30
  %60 = load i32, ptr %54, align 4, !dbg !1740
  %61 = icmp ne i32 %60, %41, !dbg !1748
  %62 = load i32, ptr %46, align 4, !dbg !1740
    #dbg_value(!DIArgList(i32 %62, i32 %17), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_ne, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %63 = icmp ne i32 %62, %17, !dbg !1748
    #dbg_value(i1 %63, !661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %64 = load i32, ptr %47, align 4, !dbg !1740
    #dbg_value(!DIArgList(i1 %63, i32 %64, i32 %25), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %65 = icmp ne i32 %64, %25, !dbg !1748
    #dbg_value(!DIArgList(i1 %63, i1 %65), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %66 = or i1 %63, %65, !dbg !1749
    #dbg_value(i1 %66, !661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %67 = load i32, ptr %48, align 4, !dbg !1740
    #dbg_value(!DIArgList(i1 %66, i32 %67, i32 %31), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %68 = icmp ne i32 %67, %31, !dbg !1748
    #dbg_value(!DIArgList(i1 %66, i1 %68), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %69 = or i1 %66, %68, !dbg !1750
    #dbg_value(i1 %69, !661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %70 = load i32, ptr %49, align 4, !dbg !1740
    #dbg_value(!DIArgList(i1 %69, i32 %70, i32 %33), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %71 = icmp ne i32 %70, %33, !dbg !1748
    #dbg_value(!DIArgList(i1 %69, i1 %71), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %72 = or i1 %69, %71, !dbg !1751
    #dbg_value(i1 %72, !661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %73 = load i32, ptr %50, align 4, !dbg !1740
    #dbg_value(!DIArgList(i1 %72, i32 %73, i32 %35), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %74 = icmp ne i32 %73, %35, !dbg !1748
    #dbg_value(!DIArgList(i1 %72, i1 %74), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %75 = or i1 %72, %74, !dbg !1752
    #dbg_value(i1 %75, !661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %76 = load i32, ptr %51, align 4, !dbg !1740
    #dbg_value(!DIArgList(i1 %75, i32 %76, i32 %36), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %77 = icmp ne i32 %76, %36, !dbg !1748
    #dbg_value(!DIArgList(i1 %75, i1 %77), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %78 = or i1 %75, %77, !dbg !1753
    #dbg_value(i1 %78, !661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %79 = load i32, ptr %52, align 4, !dbg !1740
    #dbg_value(!DIArgList(i1 %78, i32 %79, i32 %38), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %80 = icmp ne i32 %79, %38, !dbg !1748
    #dbg_value(!DIArgList(i1 %78, i1 %80), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %81 = or i1 %78, %80, !dbg !1754
    #dbg_value(i1 %81, !661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %82 = load i32, ptr %53, align 4, !dbg !1740
    #dbg_value(!DIArgList(i1 %81, i1 %61, i32 %82, i32 %40), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_ne, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_or, DW_OP_stack_value), !1699)
  %83 = icmp ne i32 %82, %40, !dbg !1748
    #dbg_value(!DIArgList(i1 %81, i1 %61, i1 %83), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_or, DW_OP_stack_value), !1699)
  %84 = or i1 %81, %83, !dbg !1755
    #dbg_value(!DIArgList(i1 %84, i1 %61), !661, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_or, DW_OP_stack_value), !1699)
  %85 = or i1 %84, %61, !dbg !1756
    #dbg_value(i1 %85, !661, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1699)
  %86 = getelementptr inbounds nuw i32, ptr @Port_FusionCombatTrace.seen, i64 %42, !dbg !1757
  %87 = load i32, ptr %86, align 4, !dbg !1757
  %88 = icmp eq i32 %87, 0, !dbg !1758
  %89 = select i1 %88, i1 true, i1 %85, !dbg !1759
  %90 = select i1 %89, i1 true, i1 %56, !dbg !1759
  br i1 %90, label %91, label %171, !dbg !1759

91:                                               ; preds = %59, %30
    #dbg_value(i32 0, !660, !DIExpression(), !1699)
    #dbg_value(i64 0, !660, !DIExpression(), !1699)
  store i32 %17, ptr %46, align 4, !dbg !1760
    #dbg_value(i64 1, !660, !DIExpression(), !1699)
  store i32 %25, ptr %47, align 4, !dbg !1762
    #dbg_value(i64 2, !660, !DIExpression(), !1699)
  store i32 %31, ptr %48, align 4, !dbg !1763
    #dbg_value(i64 3, !660, !DIExpression(), !1699)
  store i32 %33, ptr %49, align 4, !dbg !1764
    #dbg_value(i64 4, !660, !DIExpression(), !1699)
  store i32 %35, ptr %50, align 4, !dbg !1765
    #dbg_value(i64 5, !660, !DIExpression(), !1699)
  store i32 %36, ptr %51, align 4, !dbg !1766
    #dbg_value(i64 6, !660, !DIExpression(), !1699)
  store i32 %38, ptr %52, align 4, !dbg !1767
    #dbg_value(i64 7, !660, !DIExpression(), !1699)
  store i32 %40, ptr %53, align 4, !dbg !1768
    #dbg_value(i64 8, !660, !DIExpression(), !1699)
  store i32 %41, ptr %54, align 4, !dbg !1769
    #dbg_value(i64 9, !660, !DIExpression(), !1699)
  %92 = getelementptr inbounds nuw i32, ptr @Port_FusionCombatTrace.seen, i64 %42, !dbg !1770
  store i32 1, ptr %92, align 4, !dbg !1771
  %93 = getelementptr inbounds nuw i8, ptr %12, i64 2332, !dbg !1772
  %94 = load i32, ptr %93, align 4, !dbg !1773
    #dbg_value(i32 %94, !652, !DIExpression(), !1699)
  %95 = getelementptr inbounds nuw i8, ptr %12, i64 2336, !dbg !1774
  %96 = load i32, ptr %95, align 4, !dbg !1775
    #dbg_value(i32 %96, !653, !DIExpression(), !1699)
  %97 = getelementptr inbounds nuw i8, ptr %12, i64 80, !dbg !1776
  %98 = load i32, ptr %97, align 4, !dbg !1777
    #dbg_value(i32 %98, !655, !DIExpression(), !1699)
  %99 = getelementptr inbounds nuw i8, ptr %12, i64 84, !dbg !1778
  %100 = load i32, ptr %99, align 4, !dbg !1779
    #dbg_value(i32 %100, !654, !DIExpression(), !1699)
  %101 = getelementptr inbounds nuw i8, ptr %12, i64 164, !dbg !1780
  %102 = load ptr addrspace(271), ptr %101, align 4, !dbg !1782
  %103 = icmp eq ptr addrspace(271) %102, null, !dbg !1783
  br i1 %103, label %118, label %104, !dbg !1784

104:                                              ; preds = %91
  %105 = load i32, ptr addrspace(271) %102, align 4, !dbg !1785
  %106 = add i32 %105, -80, !dbg !1786
  %107 = icmp ult i32 %106, 65456, !dbg !1786
  br i1 %107, label %108, label %118, !dbg !1786

108:                                              ; preds = %104
  %109 = ptrtoint ptr addrspace(271) %102 to i32, !dbg !1787
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 72, !dbg !1789
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !1789
  %112 = and i32 %111, -4, !dbg !1790
  %113 = add i32 %112, %109, !dbg !1791
    #dbg_value(i32 %113, !656, !DIExpression(), !1699)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 76, !dbg !1792
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !1792
  %116 = and i32 %115, -4, !dbg !1793
  %117 = add i32 %116, %109, !dbg !1794
    #dbg_value(i32 %117, !657, !DIExpression(), !1699)
  br label %118, !dbg !1795

118:                                              ; preds = %108, %104, %91
  %119 = phi i32 [ %117, %108 ], [ 0, %91 ], [ 0, %104 ], !dbg !1699
  %120 = phi i32 [ %113, %108 ], [ 0, %91 ], [ 0, %104 ], !dbg !1699
    #dbg_value(i32 %120, !656, !DIExpression(), !1699)
    #dbg_value(i32 %119, !657, !DIExpression(), !1699)
  %121 = load ptr, ptr @Port_FusionCombatTrace.log, align 8, !dbg !1796
  %122 = icmp eq ptr %121, null, !dbg !1798
  br i1 %122, label %126, label %123, !dbg !1799

123:                                              ; preds = %118
  %124 = load i32, ptr @Port_FusionCombatTrace.count, align 4, !dbg !1800
  %125 = add nsw i32 %124, 1, !dbg !1801
  store i32 %125, ptr @Port_FusionCombatTrace.count, align 4, !dbg !1802
  br label %138, !dbg !1803

126:                                              ; preds = %118
  %127 = tail call ptr @fopen(ptr noundef nonnull @.str.15, ptr noundef nonnull @.str.16) #7, !dbg !1805
  store ptr %127, ptr @Port_FusionCombatTrace.log, align 8, !dbg !1807
  %128 = icmp eq ptr %127, null, !dbg !1808
  br i1 %128, label %129, label %132, !dbg !1810

129:                                              ; preds = %126
  %130 = load i32, ptr @Port_FusionCombatTrace.count, align 4, !dbg !1800
  %131 = add nsw i32 %130, 1, !dbg !1811
  store i32 %131, ptr @Port_FusionCombatTrace.count, align 4, !dbg !1812
  br label %171, !dbg !1813

132:                                              ; preds = %126
  %133 = tail call i32 @setvbuf(ptr noundef nonnull %127, ptr noundef null, i32 noundef 0, i64 noundef 16384) #7, !dbg !1814
  %134 = load ptr, ptr @Port_FusionCombatTrace.log, align 8, !dbg !1815
  %135 = load i32, ptr @Port_FusionCombatTrace.count, align 4, !dbg !1800
  %136 = add nsw i32 %135, 1, !dbg !1816
  store i32 %136, ptr @Port_FusionCombatTrace.count, align 4, !dbg !1817
  %137 = icmp eq ptr %134, null, !dbg !1818
  br i1 %137, label %171, label %138, !dbg !1819

138:                                              ; preds = %123, %132
  %139 = phi ptr [ %121, %123 ], [ %134, %132 ]
  %140 = load i32, ptr %39, align 4, !dbg !1820
  %141 = load i32, ptr %11, align 4, !dbg !1822
  %142 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !1823
  %143 = load i32, ptr %142, align 4, !dbg !1823
  %144 = getelementptr inbounds nuw i8, ptr %11, i64 116, !dbg !1824
  %145 = load i32, ptr %144, align 4, !dbg !1824
  %146 = load i32, ptr %37, align 4, !dbg !1825
  %147 = load i32, ptr %24, align 8, !dbg !1826
  %148 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #7, !dbg !1827
  %149 = icmp eq i32 %119, 0, !dbg !1828
  %150 = icmp eq i32 %96, %119, !dbg !1829
  %151 = zext i1 %150 to i32, !dbg !1829
  %152 = select i1 %149, i32 -1, i32 %151, !dbg !1829
  %153 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef nonnull %139, ptr noundef nonnull @.str.17, ptr noundef nonnull %1, i32 noundef %8, i32 noundef %140, i32 noundef %141, i32 noundef %143, i32 noundef %145, i32 noundef %146, i32 noundef %147, i32 noundef %148, i32 noundef %31, i32 noundef %33, i32 noundef %35, i32 noundef %36, i32 noundef %41, i32 noundef %94, i32 noundef %120, i32 noundef %96, i32 noundef %119, i32 noundef %152, i32 noundef %98, i32 noundef %100) #7, !dbg !1830
  %154 = load i8, ptr %1, align 1, !dbg !1831
  %155 = icmp ne i8 %154, 116, !dbg !1833
  %156 = select i1 %155, i1 true, i1 %56, !dbg !1834
  br i1 %156, label %161, label %157, !dbg !1834

157:                                              ; preds = %138
  %158 = load i32, ptr @Port_FusionCombatTrace.count, align 4, !dbg !1835
  %159 = and i32 %158, 31, !dbg !1836
  %160 = icmp eq i32 %159, 0, !dbg !1836
  br i1 %160, label %161, label %165, !dbg !1837

161:                                              ; preds = %157, %138
  %162 = load ptr, ptr @Port_FusionCombatTrace.log, align 8, !dbg !1838
  %163 = tail call i32 @fflush(ptr noundef %162) #7, !dbg !1839
  %164 = load i32, ptr @Port_FusionCombatTrace.count, align 4, !dbg !1840
  br label %165, !dbg !1839

165:                                              ; preds = %161, %157
  %166 = phi i32 [ %164, %161 ], [ %158, %157 ], !dbg !1840
  %167 = icmp eq i32 %166, 512, !dbg !1842
  br i1 %167, label %168, label %171, !dbg !1843

168:                                              ; preds = %165
  %169 = load ptr, ptr @Port_FusionCombatTrace.log, align 8, !dbg !1844
  %170 = tail call i32 @fclose(ptr noundef %169) #7, !dbg !1846
  store ptr null, ptr @Port_FusionCombatTrace.log, align 8, !dbg !1847
  br label %171, !dbg !1848

171:                                              ; preds = %129, %132, %168, %165, %59, %21, %10, %7, %2
  ret void, !dbg !1849
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_FusionReloadCheckpoint(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1850 {
    #dbg_value(i32 %0, !1854, !DIExpression(), !1867)
    #dbg_value(ptr %1, !1855, !DIExpression(), !1867)
  %3 = tail call ptr @BtlChar_Get(i32 noundef %0) #7, !dbg !1868
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1869
    #dbg_value(ptr addrspace(271) %4, !1856, !DIExpression(), !1867)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1870
  br i1 %5, label %20, label %6, !dbg !1872

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAct_GetCurrent(ptr noundef %3) #7, !dbg !1873
    #dbg_value(i32 %7, !1857, !DIExpression(), !1867)
  %8 = add i32 %7, -243, !dbg !1874
  %9 = icmp ult i32 %8, -2, !dbg !1874
  br i1 %9, label %20, label %10, !dbg !1874

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4856, !dbg !1876
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !1877
    #dbg_value(i32 %12, !1858, !DIExpression(), !1878)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4816, !dbg !1879
  %14 = load i32, ptr addrspace(271) %13, align 8, !dbg !1880
    #dbg_value(i32 %14, !1860, !DIExpression(), !1878)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1881
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1882
    #dbg_value(i32 %16, !1861, !DIExpression(), !1878)
  %17 = tail call i32 @BtlAnim_GetId(ptr noundef %3) #7, !dbg !1883
    #dbg_value(i32 %17, !1862, !DIExpression(), !1878)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2404, !dbg !1884
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1885
    #dbg_value(i32 %19, !1863, !DIExpression(), !1878)
    #dbg_value(i32 %7, !1864, !DIExpression(), !1878)
    #dbg_value(i32 %0, !1865, !DIExpression(), !1878)
    #dbg_value(ptr %1, !1866, !DIExpression(), !1878)
  tail call void @Port_FusionStageLog(ptr noundef %1, i32 noundef %0, i32 noundef %7, i32 noundef %19, i32 noundef %17, i32 noundef -1, i32 noundef %16, i32 noundef %14, i32 noundef %12) #7, !dbg !1886
  br label %20, !dbg !1887

20:                                               ; preds = %6, %2, %10
  ret void, !dbg !1888
}

; Function Attrs: noimplicitfloat
declare !dbg !1889 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1892 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1893 dso_local void @Port_FusionStageLog(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_OnModelLoaded(ptr noundef %0) local_unnamed_addr #0 !dbg !42 {
  %2 = alloca i32, align 4, !DIAssignID !1896
    #dbg_assign(i1 poison, !323, !DIExpression(), !1896, ptr %2, !DIExpression(), !1897)
  %3 = alloca i32, align 4, !DIAssignID !1898
    #dbg_assign(i1 poison, !326, !DIExpression(), !1898, ptr %3, !DIExpression(), !1897)
  %4 = alloca i32, align 4, !DIAssignID !1899
    #dbg_assign(i1 poison, !327, !DIExpression(), !1899, ptr %4, !DIExpression(), !1897)
    #dbg_value(ptr %0, !260, !DIExpression(), !1900)
    #dbg_value(ptr %0, !1901, !DIExpression(), !1908)
  %5 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #7, !dbg !1910
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1911
    #dbg_value(ptr addrspace(271) %6, !1906, !DIExpression(), !1908)
  %7 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #7, !dbg !1912
    #dbg_value(i32 %7, !1907, !DIExpression(), !1908)
  %8 = icmp eq ptr addrspace(271) %6, null, !dbg !1913
  br i1 %8, label %17, label %9, !dbg !1914

9:                                                ; preds = %1
  %10 = load i32, ptr addrspace(271) %6, align 4, !dbg !1915
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !1916
  %12 = load i32, ptr %11, align 8, !dbg !1916
  %13 = icmp eq i32 %10, %12, !dbg !1917
  br i1 %13, label %17, label %14, !dbg !1918

14:                                               ; preds = %9
  %15 = add i32 %7, -243, !dbg !1919
  %16 = icmp ult i32 %15, -2, !dbg !1919
  br label %17

17:                                               ; preds = %1, %9, %14
  %18 = phi i1 [ true, %9 ], [ true, %1 ], [ %16, %14 ], !dbg !1908
    #dbg_value(i32 poison, !289, !DIExpression(), !1900)
    #dbg_value(i32 0, !290, !DIExpression(), !1900)
  %19 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1920
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1921
    #dbg_value(i32 %20, !291, !DIExpression(), !1922)
  %21 = icmp ult i32 %20, 16, !dbg !1923
  br i1 %21, label %22, label %25, !dbg !1923

22:                                               ; preds = %17
  %23 = tail call i32 @Port_ChangeWaited(i32 noundef %20) #7, !dbg !1924
    #dbg_value(i32 %23, !293, !DIExpression(), !1925)
  %24 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #7, !dbg !1926
    #dbg_value(i32 %24, !297, !DIExpression(), !1925)
    #dbg_value(i32 %20, !298, !DIExpression(), !1925)
    #dbg_value(ptr @.str.1, !299, !DIExpression(), !1925)
  tail call void @Port_FusionStageLog(ptr noundef nonnull @.str.1, i32 noundef %20, i32 noundef %24, i32 noundef %23, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef -1) #7, !dbg !1927
  br label %25, !dbg !1928

25:                                               ; preds = %22, %17
  tail call void @Port_BodyChangeBeforeLoaded(ptr noundef %0) #7, !dbg !1929
  tail call void @BtlChar_BindObject(ptr noundef %0) #9, !dbg !1931
  %26 = load i32, ptr %0, align 8, !dbg !1932
  %27 = tail call i32 @Port_StoryNappaOutfitLoaded(ptr noundef nonnull %0, i32 noundef %26) #7, !dbg !1934
    #dbg_value(i32 %27, !290, !DIExpression(), !1900)
  %28 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #7, !dbg !1935
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !1936
    #dbg_value(ptr addrspace(271) %29, !261, !DIExpression(), !1900)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 299) #7, !dbg !1937
  %30 = icmp eq i32 %27, 0, !dbg !1938
  br i1 %30, label %32, label %31, !dbg !1940

31:                                               ; preds = %25
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef 0, float noundef 0.000000e+00) #7, !dbg !1941
  br label %35, !dbg !1941

32:                                               ; preds = %25
  br i1 %18, label %34, label %33, !dbg !1942

33:                                               ; preds = %32
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef 420, float noundef 0.000000e+00) #7, !dbg !1944
  br label %35, !dbg !1944

34:                                               ; preds = %32
  tail call void @BtlAnim_FlushRequest(ptr noundef nonnull %0) #7, !dbg !1945
  br label %35

35:                                               ; preds = %33, %34, %31
  tail call void @BtlObjAnim_SamplePose(ptr noundef %28) #7, !dbg !1946
  tail call void @BtlChar_PoseToObj(ptr noundef nonnull %0, i32 noundef 1) #7, !dbg !1947
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %28) #7, !dbg !1948
  %36 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #7, !dbg !1949
  switch i32 %36, label %289 [
    i32 236, label %37
    i32 237, label %37
    i32 238, label %37
    i32 239, label %37
    i32 240, label %37
    i32 243, label %97
    i32 244, label %97
    i32 245, label %97
    i32 246, label %97
    i32 247, label %97
    i32 248, label %97
    i32 241, label %125
    i32 242, label %125
    i32 260, label %270
    i32 262, label %270
    i32 263, label %270
    i32 264, label %270
    i32 301, label %270
    i32 302, label %270
    i32 303, label %270
    i32 313, label %270
    i32 314, label %270
    i32 315, label %270
  ], !dbg !1950

37:                                               ; preds = %35, %35, %35, %35, %35
  %38 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #7, !dbg !1951
  %39 = addrspacecast ptr %38 to ptr addrspace(271), !dbg !1952
    #dbg_value(ptr addrspace(271) %39, !281, !DIExpression(), !1900)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !1953
  %41 = load i32, ptr %40, align 8, !dbg !1954
  store i32 %41, ptr addrspace(271) %39, align 4, !dbg !1955
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 64, !dbg !1956
    #dbg_value(ptr addrspace(271) %42, !283, !DIExpression(), !1900)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !1957
  %44 = load i32, ptr %43, align 4, !dbg !1958
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !1959
  store i32 %44, ptr addrspace(271) %45, align 4, !dbg !1960
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !1961
  %47 = load i32, ptr %46, align 8, !dbg !1962
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 96, !dbg !1963
  store i32 %47, ptr addrspace(271) %48, align 4, !dbg !1964
    #dbg_value(i32 0, !301, !DIExpression(), !1965)
  %49 = load i32, ptr %0, align 8, !dbg !1966
  %50 = tail call i32 @Port_ScenarioWeak(i32 noundef %49) #7, !dbg !1969
  %51 = icmp eq i32 %50, 0, !dbg !1970
  br i1 %51, label %54, label %52, !dbg !1971

52:                                               ; preds = %37
  %53 = load i32, ptr addrspace(271) %42, align 4, !dbg !1972
    #dbg_value(i32 %53, !301, !DIExpression(), !1965)
  br label %54, !dbg !1973

54:                                               ; preds = %52, %37
  %55 = phi i32 [ %53, %52 ], [ 0, %37 ], !dbg !1965
    #dbg_value(i32 %55, !301, !DIExpression(), !1965)
  %56 = tail call float @BtlMember_GetHealthRatio(ptr noundef nonnull %0) #7, !dbg !1974
    #dbg_value(float %56, !287, !DIExpression(), !1900)
    #dbg_value(float 0.000000e+00, !303, !DIExpression(), !1975)
  %57 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef nonnull %0) #7, !dbg !1976
    #dbg_value(i32 %57, !305, !DIExpression(), !1975)
    #dbg_value(ptr %0, !306, !DIExpression(), !1975)
  tail call void @BtlMember_LoadParams(ptr noundef nonnull %0, i32 noundef %57, i32 noundef 0, float noundef 0.000000e+00, i32 noundef 0) #7, !dbg !1977
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 68, !dbg !1978
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1978
  %60 = sitofp i32 %59 to float, !dbg !1979
  %61 = fmul float %56, %60, !dbg !1980
  %62 = fadd float %61, 5.000000e-01, !dbg !1981
  %63 = fptosi float %62 to i32, !dbg !1982
  store i32 %63, ptr addrspace(271) %42, align 4, !dbg !1983
  %64 = tail call i32 @BtlParam_GetUnkAD(ptr noundef nonnull %0) #7, !dbg !1984
  %65 = and i32 %64, 1, !dbg !1986
  %66 = icmp eq i32 %65, 0, !dbg !1987
  br i1 %66, label %70, label %67, !dbg !1988

67:                                               ; preds = %54
  %68 = load i32, ptr addrspace(271) %42, align 4, !dbg !1989
  %69 = add nsw i32 %68, 5000, !dbg !1991
  store i32 %69, ptr addrspace(271) %42, align 4, !dbg !1992
  br label %70, !dbg !1993

70:                                               ; preds = %67, %54
  %71 = tail call i32 @BtlParam_GetUnkAD(ptr noundef nonnull %0) #7, !dbg !1994
  %72 = and i32 %71, 2, !dbg !1996
  %73 = icmp eq i32 %72, 0, !dbg !1997
  br i1 %73, label %77, label %74, !dbg !1998

74:                                               ; preds = %70
  %75 = load i32, ptr addrspace(271) %42, align 4, !dbg !1999
  %76 = add nsw i32 %75, 10000, !dbg !2001
  store i32 %76, ptr addrspace(271) %42, align 4, !dbg !2002
  br label %77, !dbg !2003

77:                                               ; preds = %74, %70
  %78 = tail call i32 @BtlParam_GetUnkAD(ptr noundef nonnull %0) #7, !dbg !2004
  %79 = and i32 %78, 4, !dbg !2006
  %80 = icmp eq i32 %79, 0, !dbg !2007
  br i1 %80, label %85, label %81, !dbg !2008

81:                                               ; preds = %77
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 80, !dbg !2009
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !2011
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 76, !dbg !2012
  store i32 %83, ptr addrspace(271) %84, align 4, !dbg !2013
  br label %85, !dbg !2014

85:                                               ; preds = %81, %77
  %86 = load i32, ptr addrspace(271) %42, align 4, !dbg !2015
  %87 = load i32, ptr addrspace(271) %58, align 4, !dbg !2016
  %88 = tail call i32 @BtlUtil_Clamp(i32 noundef %86, i32 noundef 1, i32 noundef %87) #7, !dbg !2017
  %89 = icmp sgt i32 %55, 0, !dbg !2018
  %90 = tail call i32 @llvm.smin.i32(i32 %88, i32 %55), !dbg !2020
  %91 = select i1 %89, i32 %90, i32 %88, !dbg !2020
  store i32 %91, ptr addrspace(271) %42, align 4, !dbg !2021
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 84, !dbg !2022
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !2022
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 88, !dbg !2023
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !2023
  %96 = tail call i32 @BtlUtil_Clamp(i32 noundef %93, i32 noundef 0, i32 noundef %95) #7, !dbg !2024
  store i32 %96, ptr addrspace(271) %92, align 4, !dbg !2025
  br label %289, !dbg !2026

97:                                               ; preds = %35, %35, %35, %35, %35, %35
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 3288, !dbg !2027
  %99 = load i32, ptr %98, align 8, !dbg !2027
  tail call void @BtlMember_SetActiveIndex(ptr noundef nonnull %0, i32 noundef %99) #7, !dbg !2028
  %100 = tail call i32 @BtlMember_GetSwitchTarget(ptr noundef nonnull %0) #7, !dbg !2029
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 2460, !dbg !2030
  store i32 0, ptr %101, align 4, !dbg !2031
  %102 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #7, !dbg !2032
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 64, !dbg !2033
  %104 = addrspacecast ptr %103 to ptr addrspace(271), !dbg !2034
    #dbg_value(ptr addrspace(271) %104, !283, !DIExpression(), !1900)
  %105 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 67) #7, !dbg !2035
  %106 = icmp eq i32 %105, 0, !dbg !2037
  br i1 %106, label %111, label %107, !dbg !2038

107:                                              ; preds = %97
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 6) #7, !dbg !2039
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !2041
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !2042
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 12, !dbg !2043
  store i32 %109, ptr addrspace(271) %110, align 4, !dbg !2044
  br label %112, !dbg !2045

111:                                              ; preds = %97
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 6) #7, !dbg !2046
  br label %112

112:                                              ; preds = %111, %107
  %113 = phi i32 [ 0, %111 ], [ 30000, %107 ], !dbg !2048
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 28, !dbg !2048
  store i32 %113, ptr addrspace(271) %114, align 4, !dbg !2048
  %115 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 97) #7, !dbg !2049
  %116 = icmp eq i32 %115, 0, !dbg !2051
  br i1 %116, label %121, label %117, !dbg !2052

117:                                              ; preds = %112
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 24, !dbg !2053
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !2055
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 20, !dbg !2056
  store i32 %119, ptr addrspace(271) %120, align 4, !dbg !2057
  br label %121, !dbg !2058

121:                                              ; preds = %117, %112
  %122 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef nonnull %0) #7, !dbg !2059
  %123 = icmp eq i32 %122, 0, !dbg !2061
  br i1 %123, label %289, label %124, !dbg !2062

124:                                              ; preds = %121
  tail call void @BtlObj_BindCommonTables(ptr noundef %28) #7, !dbg !2063
  br label %289, !dbg !2065

125:                                              ; preds = %35, %35
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 4856, !dbg !2066
  %127 = load i32, ptr %126, align 8, !dbg !2066
  tail call void @Port_FusionControlsCapture(ptr noundef nonnull %0, i32 noundef %127) #7, !dbg !2067
  %128 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #7, !dbg !2068
    #dbg_value(i32 %128, !307, !DIExpression(), !2069)
  %129 = load i32, ptr %126, align 8, !dbg !2070
    #dbg_value(i32 %129, !310, !DIExpression(), !2069)
    #dbg_value(ptr %0, !311, !DIExpression(), !2069)
  tail call void @Port_FusionClockCapture(ptr noundef nonnull %0, i32 noundef %129, i32 noundef %128) #7, !dbg !2071
  %130 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #7, !dbg !2072
  %131 = addrspacecast ptr %130 to ptr addrspace(271), !dbg !2073
    #dbg_value(ptr addrspace(271) %131, !281, !DIExpression(), !1900)
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 64, !dbg !2074
    #dbg_value(ptr addrspace(271) %132, !283, !DIExpression(), !1900)
  %133 = load i32, ptr %126, align 8, !dbg !2075
  %134 = tail call ptr @BtlMember_Get(ptr noundef nonnull %0, i32 noundef %133) #7, !dbg !2076
  %135 = addrspacecast ptr %134 to ptr addrspace(271), !dbg !2077
    #dbg_value(ptr addrspace(271) %135, !285, !DIExpression(), !1900)
  %136 = icmp eq ptr addrspace(271) %135, null, !dbg !2078
  br i1 %136, label %260, label %137, !dbg !2080

137:                                              ; preds = %125
    #dbg_value(ptr addrspace(271) %200, !286, !DIExpression(), !1900)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 12, !dbg !2081
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !2083
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 12, !dbg !2084
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !2085
  %142 = add nsw i32 %141, %139, !dbg !2086
  %143 = tail call i32 @BtlUtil_Clamp(i32 noundef %142, i32 noundef -20, i32 noundef 40) #7, !dbg !2087
  store i32 %143, ptr addrspace(271) %138, align 4, !dbg !2088
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 16, !dbg !2089
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !2089
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 16, !dbg !2090
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !2090
  %148 = add nsw i32 %147, %145, !dbg !2091
  %149 = tail call i32 @BtlUtil_Clamp(i32 noundef %148, i32 noundef -20, i32 noundef 40) #7, !dbg !2092
  store i32 %149, ptr addrspace(271) %144, align 4, !dbg !2093
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 20, !dbg !2094
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !2094
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 20, !dbg !2095
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !2095
  %154 = add nsw i32 %153, %151, !dbg !2096
  %155 = tail call i32 @BtlUtil_Clamp(i32 noundef %154, i32 noundef -20, i32 noundef 40) #7, !dbg !2097
  store i32 %155, ptr addrspace(271) %150, align 4, !dbg !2098
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 24, !dbg !2099
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !2099
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 24, !dbg !2100
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !2100
  %160 = add nsw i32 %159, %157, !dbg !2101
  %161 = tail call i32 @BtlUtil_Clamp(i32 noundef %160, i32 noundef -20, i32 noundef 40) #7, !dbg !2102
  store i32 %161, ptr addrspace(271) %156, align 4, !dbg !2103
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 28, !dbg !2104
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !2104
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 28, !dbg !2105
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !2105
  %166 = add nsw i32 %165, %163, !dbg !2106
  %167 = tail call i32 @BtlUtil_Clamp(i32 noundef %166, i32 noundef -20, i32 noundef 40) #7, !dbg !2107
  store i32 %167, ptr addrspace(271) %162, align 4, !dbg !2108
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 32, !dbg !2109
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !2109
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 32, !dbg !2110
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !2110
  %172 = add nsw i32 %171, %169, !dbg !2111
  %173 = tail call i32 @BtlUtil_Clamp(i32 noundef %172, i32 noundef -20, i32 noundef 40) #7, !dbg !2112
  store i32 %173, ptr addrspace(271) %168, align 4, !dbg !2113
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 36, !dbg !2114
  %175 = load i32, ptr addrspace(271) %174, align 4, !dbg !2114
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 36, !dbg !2115
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !2115
  %178 = add nsw i32 %177, %175, !dbg !2116
  %179 = tail call i32 @BtlUtil_Clamp(i32 noundef %178, i32 noundef -20, i32 noundef 40) #7, !dbg !2117
  store i32 %179, ptr addrspace(271) %174, align 4, !dbg !2118
    #dbg_value(i32 0, !288, !DIExpression(), !1900)
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 40
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 40
    #dbg_value(i32 0, !288, !DIExpression(), !1900)
    #dbg_value(i32 0, !288, !DIExpression(), !1900)
  %182 = load i32, ptr addrspace(271) %180, align 4, !dbg !2119
  %183 = load i32, ptr addrspace(271) %181, align 4, !dbg !2122
  %184 = or i32 %183, %182, !dbg !2123
  store i32 %184, ptr addrspace(271) %181, align 4, !dbg !2124
    #dbg_value(i32 1, !288, !DIExpression(), !1900)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 44, !dbg !2119
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !2119
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 44, !dbg !2125
  %188 = load i32, ptr addrspace(271) %187, align 4, !dbg !2122
  %189 = or i32 %188, %186, !dbg !2126
  store i32 %189, ptr addrspace(271) %187, align 4, !dbg !2127
    #dbg_value(i32 2, !288, !DIExpression(), !1900)
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 48, !dbg !2119
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !2119
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 48, !dbg !2125
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !2122
  %194 = or i32 %193, %191, !dbg !2128
  store i32 %194, ptr addrspace(271) %192, align 4, !dbg !2129
    #dbg_value(i32 3, !288, !DIExpression(), !1900)
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 52, !dbg !2119
  %196 = load i32, ptr addrspace(271) %195, align 4, !dbg !2119
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 52, !dbg !2125
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !2122
  %199 = or i32 %198, %196, !dbg !2130
  store i32 %199, ptr addrspace(271) %197, align 4, !dbg !2131
    #dbg_value(i32 4, !288, !DIExpression(), !1900)
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 64, !dbg !2132
  %201 = load i32, ptr addrspace(271) %200, align 4, !dbg !2133
  %202 = load i32, ptr addrspace(271) %132, align 4, !dbg !2134
  %203 = add nsw i32 %202, %201, !dbg !2135
  store i32 %203, ptr addrspace(271) %132, align 4, !dbg !2136
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 68, !dbg !2137
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !2137
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 68, !dbg !2138
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !2139
  %208 = add nsw i32 %207, %205, !dbg !2140
  store i32 %208, ptr addrspace(271) %206, align 4, !dbg !2141
  %209 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !2142
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 48, !dbg !2142
  %211 = load ptr addrspace(271), ptr addrspace(271) %210, align 8, !dbg !2142
  %212 = load i32, ptr addrspace(271) %131, align 4, !dbg !2143
  %213 = shl i32 %212, 4, !dbg !2142
  %214 = getelementptr i8, ptr addrspace(271) %211, i32 %213, !dbg !2142
  %215 = getelementptr i8, ptr addrspace(271) %214, i32 12, !dbg !2142
  %216 = load i32, ptr addrspace(271) %215, align 4, !dbg !2142
  %217 = mul i32 %216, 100000, !dbg !2144
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 88, !dbg !2145
  store i32 %217, ptr addrspace(271) %218, align 4, !dbg !2146
  %219 = tail call i32 @BtlParam_GetUnkAD(ptr noundef nonnull %0) #7, !dbg !2147
  %220 = and i32 %219, 1, !dbg !2149
  %221 = icmp eq i32 %220, 0, !dbg !2150
  br i1 %221, label %225, label %222, !dbg !2151

222:                                              ; preds = %137
  %223 = load i32, ptr addrspace(271) %132, align 4, !dbg !2152
  %224 = add nsw i32 %223, 5000, !dbg !2154
  store i32 %224, ptr addrspace(271) %132, align 4, !dbg !2155
  br label %225, !dbg !2156

225:                                              ; preds = %222, %137
  %226 = tail call i32 @BtlParam_GetUnkAD(ptr noundef nonnull %0) #7, !dbg !2157
  %227 = and i32 %226, 2, !dbg !2159
  %228 = icmp eq i32 %227, 0, !dbg !2160
  br i1 %228, label %232, label %229, !dbg !2161

229:                                              ; preds = %225
  %230 = load i32, ptr addrspace(271) %132, align 4, !dbg !2162
  %231 = add nsw i32 %230, 10000, !dbg !2164
  store i32 %231, ptr addrspace(271) %132, align 4, !dbg !2165
  br label %232, !dbg !2166

232:                                              ; preds = %229, %225
  %233 = tail call i32 @BtlParam_GetUnkAD(ptr noundef nonnull %0) #7, !dbg !2167
  %234 = and i32 %233, 4, !dbg !2169
  %235 = icmp eq i32 %234, 0, !dbg !2170
  br i1 %235, label %240, label %236, !dbg !2171

236:                                              ; preds = %232
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 80, !dbg !2172
  %238 = load i32, ptr addrspace(271) %237, align 4, !dbg !2174
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 76, !dbg !2175
  store i32 %238, ptr addrspace(271) %239, align 4, !dbg !2176
  br label %240, !dbg !2177

240:                                              ; preds = %236, %232
  %241 = tail call i32 @BtlParam_GetUnkAD(ptr noundef nonnull %0) #7, !dbg !2178
  %242 = and i32 %241, 8, !dbg !2180
  %243 = icmp eq i32 %242, 0, !dbg !2181
  br i1 %243, label %249, label %244, !dbg !2182

244:                                              ; preds = %240
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 6) #7, !dbg !2183
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 92, !dbg !2185
  store i32 30000, ptr addrspace(271) %245, align 4, !dbg !2186
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 80, !dbg !2187
  %247 = load i32, ptr addrspace(271) %246, align 4, !dbg !2188
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 76, !dbg !2189
  store i32 %247, ptr addrspace(271) %248, align 4, !dbg !2190
  br label %249, !dbg !2191

249:                                              ; preds = %244, %240
  %250 = load i32, ptr addrspace(271) %132, align 4, !dbg !2192
  %251 = load i32, ptr addrspace(271) %206, align 4, !dbg !2193
  %252 = tail call i32 @BtlUtil_Clamp(i32 noundef %250, i32 noundef 1, i32 noundef %251) #7, !dbg !2194
  store i32 %252, ptr addrspace(271) %132, align 4, !dbg !2195
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 84, !dbg !2196
  %254 = load i32, ptr addrspace(271) %253, align 4, !dbg !2196
  %255 = load i32, ptr addrspace(271) %218, align 4, !dbg !2197
  %256 = tail call i32 @BtlUtil_Clamp(i32 noundef %254, i32 noundef 0, i32 noundef %255) #7, !dbg !2198
  store i32 %256, ptr addrspace(271) %253, align 4, !dbg !2199
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 8, !dbg !2200
  store i32 0, ptr addrspace(271) %257, align 4, !dbg !2201
  store i32 0, ptr addrspace(271) %200, align 4, !dbg !2202
  %258 = load i32, ptr %0, align 8, !dbg !2203
  %259 = load i32, ptr %126, align 8, !dbg !2204
  tail call void @Port_ExtraFusionConsume(i32 noundef %258, i32 noundef %259) #7, !dbg !2205
  br label %260, !dbg !2206

260:                                              ; preds = %249, %125
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 116, !dbg !2207
  store i32 1, ptr addrspace(271) %261, align 4, !dbg !2208
  %262 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2209
  %263 = load i32, ptr %262, align 8, !dbg !2210
  store i32 %263, ptr addrspace(271) %131, align 4, !dbg !2211
  %264 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !2212
  %265 = load i32, ptr %264, align 4, !dbg !2213
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 4, !dbg !2214
  store i32 %265, ptr addrspace(271) %266, align 4, !dbg !2215
  %267 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !2216
  %268 = load i32, ptr %267, align 8, !dbg !2217
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 96, !dbg !2218
  store i32 %268, ptr addrspace(271) %269, align 4, !dbg !2219
  br label %289, !dbg !2220

270:                                              ; preds = %35, %35, %35, %35, %35, %35, %35, %35, %35, %35
  %271 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #7, !dbg !2221
  %272 = addrspacecast ptr %271 to ptr addrspace(271), !dbg !2222
    #dbg_value(ptr addrspace(271) %272, !281, !DIExpression(), !1900)
  %273 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !2223
  %274 = load i32, ptr %273, align 8, !dbg !2224
  store i32 %274, ptr addrspace(271) %272, align 4, !dbg !2225
    #dbg_value(ptr addrspace(271) %272, !283, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1900)
  %275 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !2226
  %276 = load i32, ptr %275, align 4, !dbg !2227
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 4, !dbg !2228
  store i32 %276, ptr addrspace(271) %277, align 4, !dbg !2229
  %278 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !2230
  %279 = load i32, ptr %278, align 8, !dbg !2231
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 96, !dbg !2232
  store i32 %279, ptr addrspace(271) %280, align 4, !dbg !2233
  %281 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 166) #7, !dbg !2234
  %282 = icmp eq i32 %281, 0, !dbg !2235
  br i1 %282, label %289, label %283, !dbg !2236

283:                                              ; preds = %270
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 64, !dbg !2237
    #dbg_value(ptr addrspace(271) %284, !283, !DIExpression(), !1900)
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 112, !dbg !2238
  store i32 1, ptr addrspace(271) %285, align 4, !dbg !2239
  tail call void @BtlObj_BindCommonTables(ptr noundef %28) #7, !dbg !2240
    #dbg_value(float 0.000000e+00, !312, !DIExpression(), !2241)
  %286 = tail call i32 @BtlMember_GetActiveIndex(ptr noundef nonnull %0) #7, !dbg !2242
    #dbg_value(i32 %286, !316, !DIExpression(), !2241)
    #dbg_value(ptr %0, !317, !DIExpression(), !2241)
  tail call void @BtlMember_LoadParams(ptr noundef nonnull %0, i32 noundef %286, i32 noundef 0, float noundef 0.000000e+00, i32 noundef 0) #7, !dbg !2243
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 68, !dbg !2244
  %288 = load i32, ptr addrspace(271) %287, align 4, !dbg !2245
  store i32 %288, ptr addrspace(271) %284, align 4, !dbg !2246
  br label %289, !dbg !2247

289:                                              ; preds = %270, %283, %121, %124, %35, %260, %85
  %290 = tail call i32 @BtlParam_GetAuraKind(ptr noundef nonnull %0) #7, !dbg !2248
    #dbg_value(i32 %290, !318, !DIExpression(), !2249)
    #dbg_value(ptr addrspace(271) %29, !320, !DIExpression(), !2249)
  tail call void @BtlObj_SetColorPreset(ptr noundef %28, i32 noundef %290, i32 noundef -1) #7, !dbg !2250
  %291 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #7, !dbg !2251
  %292 = getelementptr inbounds nuw i8, ptr %291, i64 32, !dbg !2253
  %293 = load i32, ptr %292, align 4, !dbg !2253
  %294 = icmp eq i32 %293, 0, !dbg !2254
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 2624, !dbg !2255
  %296 = load i32, ptr addrspace(271) %295, align 4, !dbg !2255
  %297 = and i32 %296, -1073741825, !dbg !2256
  %298 = select i1 %294, i32 0, i32 1073741824, !dbg !2256
  %299 = or disjoint i32 %297, %298, !dbg !2256
  store i32 %299, ptr addrspace(271) %295, align 4, !dbg !2255
  tail call fastcc void @Port_PatchFighterSkillData(ptr noundef nonnull %0) #9, !dbg !2257
    #dbg_value(ptr %0, !2258, !DIExpression(), !2277)
  %300 = load i32, ptr %0, align 8, !dbg !2279
  %301 = icmp ult i32 %300, 16, !dbg !2280
  br i1 %301, label %302, label %337, !dbg !2280

302:                                              ; preds = %289
  %303 = zext nneg i32 %300 to i64, !dbg !2281
  %304 = getelementptr inbounds nuw i32, ptr @sEggDragonHeal, i64 %303, !dbg !2281
  %305 = load i32, ptr %304, align 4, !dbg !2281
  %306 = icmp eq i32 %305, 0, !dbg !2282
  br i1 %306, label %337, label %307, !dbg !2283

307:                                              ; preds = %302
  %308 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #7, !dbg !2284
  %309 = addrspacecast ptr %308 to ptr addrspace(271), !dbg !2285
    #dbg_value(ptr addrspace(271) %309, !2261, !DIExpression(), !2286)
  %310 = icmp eq ptr addrspace(271) %309, null, !dbg !2287
  br i1 %310, label %337, label %311, !dbg !2288

311:                                              ; preds = %307
  %312 = load i32, ptr addrspace(271) %309, align 4, !dbg !2289
  %313 = icmp eq i32 %312, 147, !dbg !2290
  br i1 %313, label %314, label %337, !dbg !2291

314:                                              ; preds = %311
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 64, !dbg !2292
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 68, !dbg !2293
  %317 = load i32, ptr addrspace(271) %316, align 4, !dbg !2294
  store i32 %317, ptr addrspace(271) %315, align 4, !dbg !2295
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 104, !dbg !2296
  store i32 0, ptr addrspace(271) %318, align 4, !dbg !2297
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 100, !dbg !2298
  store i32 0, ptr addrspace(271) %319, align 4, !dbg !2299
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 36, !dbg !2300
  %321 = load i32, ptr addrspace(271) %320, align 4, !dbg !2301
    #dbg_value(i32 %321, !2264, !DIExpression(), !2302)
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 32, !dbg !2303
  %323 = load i32, ptr addrspace(271) %322, align 4, !dbg !2304
    #dbg_value(i32 %323, !2268, !DIExpression(), !2302)
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 20, !dbg !2305
  %325 = load i32, ptr addrspace(271) %324, align 4, !dbg !2306
    #dbg_value(i32 %325, !2269, !DIExpression(), !2302)
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 16, !dbg !2307
  %327 = load i32, ptr addrspace(271) %326, align 4, !dbg !2308
    #dbg_value(i32 %327, !2270, !DIExpression(), !2302)
    #dbg_value(i32 %317, !2271, !DIExpression(), !2302)
    #dbg_value(i32 %317, !2272, !DIExpression(), !2302)
  %328 = load i32, ptr %0, align 8, !dbg !2309
  %329 = sext i32 %328 to i64, !dbg !2310
  %330 = getelementptr inbounds i32, ptr @sEggDragonHeal, i64 %329, !dbg !2310
  %331 = load i32, ptr %330, align 4, !dbg !2311
    #dbg_value(i32 %331, !2273, !DIExpression(), !2302)
    #dbg_value(i32 %328, !2274, !DIExpression(), !2302)
    #dbg_value(ptr @.str.18, !2275, !DIExpression(), !2302)
  %332 = tail call ptr @__acrt_iob_func(i32 noundef 2) #7, !dbg !2312
    #dbg_value(ptr %332, !2276, !DIExpression(), !2302)
  %333 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %332, ptr noundef nonnull @.str.18, i32 noundef %328, i32 noundef %331, i32 noundef %317, i32 noundef %317, i32 noundef %327, i32 noundef %325, i32 noundef %323, i32 noundef %321) #7, !dbg !2313
  %334 = load i32, ptr %0, align 8, !dbg !2314
  %335 = sext i32 %334 to i64, !dbg !2315
  %336 = getelementptr inbounds i32, ptr @sEggDragonHeal, i64 %335, !dbg !2315
  store i32 0, ptr %336, align 4, !dbg !2316
  br label %337, !dbg !2317

337:                                              ; preds = %289, %302, %307, %311, %314
  %338 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #7, !dbg !2318
  %339 = addrspacecast ptr %338 to ptr addrspace(271), !dbg !2319
    #dbg_value(ptr addrspace(271) %339, !321, !DIExpression(), !2320)
  tail call void @Port_StoryCombatBind(ptr noundef nonnull %0, i32 noundef 1) #7, !dbg !2321
  %340 = icmp eq ptr addrspace(271) %339, null, !dbg !2322
  br i1 %340, label %381, label %341, !dbg !2323

341:                                              ; preds = %337
  %342 = load i32, ptr %0, align 8, !dbg !2324
  %343 = load i32, ptr addrspace(271) %339, align 4, !dbg !2325
  %344 = tail call i32 @Port_StoryEraPower(i32 noundef %342, i32 noundef %343) #7, !dbg !2326
  %345 = icmp sgt i32 %344, 0, !dbg !2327
  br i1 %345, label %346, label %381, !dbg !2328

346:                                              ; preds = %341
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !2329
  store i32 100, ptr %2, align 4, !dbg !2330, !DIAssignID !2331
    #dbg_assign(i32 100, !323, !DIExpression(), !2331, ptr %2, !DIExpression(), !1897)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !2329
  store i32 0, ptr %3, align 4, !dbg !2332, !DIAssignID !2333
    #dbg_assign(i32 0, !326, !DIExpression(), !2333, ptr %3, !DIExpression(), !1897)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !2329
  store i32 0, ptr %4, align 4, !dbg !2334, !DIAssignID !2335
    #dbg_assign(i32 0, !327, !DIExpression(), !2335, ptr %4, !DIExpression(), !1897)
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 64, !dbg !2336
    #dbg_value(ptr addrspace(271) %347, !331, !DIExpression(), !1897)
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 68, !dbg !2337
  %349 = load i32, ptr addrspace(271) %348, align 4, !dbg !2337
  %350 = icmp sgt i32 %349, 0, !dbg !2338
  br i1 %350, label %351, label %356, !dbg !2339

351:                                              ; preds = %346
  %352 = load i32, ptr addrspace(271) %347, align 4, !dbg !2340
  %353 = sitofp i32 %352 to float, !dbg !2341
  %354 = uitofp nneg i32 %349 to float, !dbg !2342
  %355 = fdiv float %353, %354, !dbg !2343
  br label %356, !dbg !2344

356:                                              ; preds = %346, %351
  %357 = phi float [ %355, %351 ], [ 0.000000e+00, %346 ], !dbg !2345
    #dbg_value(float %357, !330, !DIExpression(), !1897)
  %358 = load i32, ptr %0, align 8, !dbg !2346
  %359 = call i32 @Port_StoryTune(i32 noundef %358, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %4) #7, !dbg !2347
  %360 = load i32, ptr %0, align 8, !dbg !2348
  %361 = load i32, ptr addrspace(271) %348, align 4, !dbg !2349
  %362 = call i32 @Port_StoryEraHealth(i32 noundef %360, i32 noundef %361) #7, !dbg !2350
  %363 = sext i32 %362 to i64, !dbg !2351
  %364 = load i32, ptr %2, align 4, !dbg !2352
  %365 = sext i32 %364 to i64, !dbg !2352
  %366 = mul nsw i64 %365, %363, !dbg !2353
  %367 = sdiv i64 %366, 100, !dbg !2354
    #dbg_value(i64 %367, !329, !DIExpression(), !1897)
  %368 = call i64 @llvm.smax.i64(i64 %367, i64 10000), !dbg !2355
    #dbg_value(i64 %368, !329, !DIExpression(), !1897)
  %369 = call i64 @llvm.umin.i64(i64 %368, i64 2000000000), !dbg !2357
    #dbg_value(i64 %369, !329, !DIExpression(), !1897)
  %370 = trunc nuw nsw i64 %369 to i32, !dbg !2359
  store i32 %370, ptr addrspace(271) %348, align 4, !dbg !2360
  %371 = uitofp nneg i64 %369 to float, !dbg !2361
  %372 = fmul float %357, %371, !dbg !2362
  %373 = fadd float %372, 5.000000e-01, !dbg !2363
  %374 = fptosi float %373 to i32, !dbg !2364
  store i32 %374, ptr addrspace(271) %347, align 4, !dbg !2365
    #dbg_value(i32 0, !328, !DIExpression(), !1897)
    #dbg_value(i32 0, !328, !DIExpression(), !1897)
    #dbg_value(i64 0, !328, !DIExpression(), !1897)
  %375 = load i32, ptr %3, align 4, !dbg !2366
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 16, !dbg !2368
  store i32 %375, ptr addrspace(271) %376, align 4, !dbg !2369
    #dbg_value(i64 1, !328, !DIExpression(), !1897)
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 32, !dbg !2368
  store i32 %375, ptr addrspace(271) %377, align 4, !dbg !2370
    #dbg_value(i64 2, !328, !DIExpression(), !1897)
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 36, !dbg !2368
  store i32 %375, ptr addrspace(271) %378, align 4, !dbg !2371
    #dbg_value(i64 3, !328, !DIExpression(), !1897)
  %379 = load i32, ptr %4, align 4, !dbg !2372
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 20, !dbg !2373
  store i32 %379, ptr addrspace(271) %380, align 4, !dbg !2374
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !2375
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !2375
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !2375
  br label %381, !dbg !2376

381:                                              ; preds = %356, %341, %337
  %382 = call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #7, !dbg !2377
  %383 = load i32, ptr %382, align 4, !dbg !2378
    #dbg_value(i32 %383, !332, !DIExpression(), !2379)
  %384 = load i32, ptr %0, align 8, !dbg !2380
    #dbg_value(i32 %384, !335, !DIExpression(), !2379)
  call void @Port_ScenarioObserve(i32 noundef %384, i32 noundef %383) #7, !dbg !2381
  call fastcc void @Port_FusionCombatTrace(ptr noundef nonnull %0, ptr noundef nonnull @.str) #9, !dbg !2382
  call void @Port_BodyChangeLoaded(ptr noundef nonnull %0) #7, !dbg !2383
  call void @Port_FusionClockOnReload(ptr noundef nonnull %0) #7, !dbg !2385
  ret void, !dbg !2387
}

; Function Attrs: noimplicitfloat
declare !dbg !2388 dso_local i32 @Port_ChangeWaited(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2391 dso_local void @Port_BodyChangeBeforeLoaded(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2392 dso_local i32 @Port_StoryNappaOutfitLoaded(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2395 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2396 dso_local void @BtlAnim_FlushRequest(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2397 dso_local i32 @Port_ScenarioWeak(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2398 dso_local float @BtlMember_GetHealthRatio(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2401 dso_local i32 @BtlMember_GetActiveIndex(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2402 dso_local i32 @BtlParam_GetUnkAD(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2403 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2406 dso_local void @BtlMember_SetActiveIndex(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2407 dso_local i32 @BtlMember_GetSwitchTarget(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2408 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2409 dso_local void @BtlObj_BindCommonTables(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2410 dso_local void @Port_FusionControlsCapture(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2411 dso_local void @Port_FusionClockCapture(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2414 dso_local ptr @BtlMember_Get(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2417 dso_local void @Port_ExtraFusionConsume(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2418 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2419 dso_local i32 @BtlParam_GetAuraKind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2420 dso_local void @BtlObj_SetColorPreset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2423 dso_local i32 @Port_StoryEraPower(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2426 dso_local i32 @Port_StoryTune(i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2429 dso_local i32 @Port_StoryEraHealth(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2430 dso_local void @Port_ScenarioObserve(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2431 dso_local void @Port_BodyChangeLoaded(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2432 dso_local void @Port_FusionClockOnReload(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_OnStageLoaded(ptr noundef %0) local_unnamed_addr #0 !dbg !2433 {
    #dbg_value(ptr %0, !2435, !DIExpression(), !2437)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !2438
    #dbg_value(ptr addrspace(271) poison, !2436, !DIExpression(), !2437)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2439
  %4 = tail call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 720) #7, !dbg !2440
  tail call void @BtlChar_PlaceAtStart(ptr noundef %0) #7, !dbg !2441
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #7, !dbg !2442
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 15) #7, !dbg !2443
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 5588, !dbg !2444
  store i32 0, ptr %5, align 4, !dbg !2445
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 5592, !dbg !2446
  store i32 0, ptr %6, align 4, !dbg !2447
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 5596, !dbg !2448
  store i32 0, ptr %7, align 4, !dbg !2449
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 5600, !dbg !2450
  store i32 0, ptr %8, align 4, !dbg !2451
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 5604, !dbg !2452
  store i32 0, ptr %9, align 4, !dbg !2453
  tail call void @BtlChar_ResetLook(ptr noundef %0) #7, !dbg !2454
  tail call void @BtlChar_PoseToObj(ptr noundef %0, i32 noundef 1) #7, !dbg !2455
  %10 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #7, !dbg !2456
  %11 = tail call i32 @BtlAnim_GetFlags(i32 noundef %10) #7, !dbg !2458
  %12 = and i32 %11, 16, !dbg !2459
  %13 = icmp eq i32 %12, 0, !dbg !2460
  br i1 %13, label %14, label %19, !dbg !2461

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !2462
  %16 = load i32, ptr %15, align 8, !dbg !2462
  %17 = icmp sgt i32 %16, 2, !dbg !2463
  %18 = select i1 %17, i32 314, i32 313, !dbg !2464
  br label %19, !dbg !2464

19:                                               ; preds = %14, %1
  %20 = phi i32 [ 314, %1 ], [ %18, %14 ]
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef %20) #7, !dbg !2465
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !2466
  store i32 1, ptr %21, align 8, !dbg !2467
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef 0, float noundef 0.000000e+00) #7, !dbg !2468
  tail call void @BtlObjAnim_SamplePose(ptr noundef %2) #7, !dbg !2469
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %2) #7, !dbg !2470
  ret void, !dbg !2471
}

; Function Attrs: noimplicitfloat
declare !dbg !2472 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ResetRound(ptr noundef %0) local_unnamed_addr #0 !dbg !2473 {
    #dbg_value(ptr %0, !2475, !DIExpression(), !2477)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !2478
  %3 = load i32, ptr %2, align 8, !dbg !2478
  %4 = icmp eq i32 %3, 0, !dbg !2480
  br i1 %4, label %6, label %5, !dbg !2481

5:                                                ; preds = %1
  tail call void @BtlPartner_Release(ptr noundef nonnull %0) #7, !dbg !2482
  br label %6, !dbg !2484

6:                                                ; preds = %5, %1
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 14) #7, !dbg !2485
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 15) #7, !dbg !2486
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 5) #7, !dbg !2487
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 293) #7, !dbg !2488
  tail call void @BtlChar_PlaceAtStart(ptr noundef nonnull %0) #7, !dbg !2489
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !2490
  %8 = load i32, ptr %7, align 8, !dbg !2491
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !2492
  store i32 %8, ptr %9, align 8, !dbg !2493
  store i32 249, ptr %7, align 8, !dbg !2494
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !2495
  store i32 -1, ptr %10, align 4, !dbg !2496
  tail call void @BtlAct_ClearQueue(ptr noundef nonnull %0) #7, !dbg !2497
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !2498
  store i32 1, ptr %11, align 8, !dbg !2499
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3416, !dbg !2500
  store float 5.000000e-01, ptr %12, align 8, !dbg !2501
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3420, !dbg !2502
  store float 5.000000e+02, ptr %13, align 4, !dbg !2503
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4900, !dbg !2504
  store i32 0, ptr %14, align 4, !dbg !2505
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4904, !dbg !2506
  store i32 0, ptr %15, align 8, !dbg !2507
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4896, !dbg !2508
  store i32 0, ptr %16, align 8, !dbg !2509
  tail call void @BtlChar_ResetLook(ptr noundef nonnull %0) #7, !dbg !2510
  %17 = tail call i32 @Battle_GetMode() #7, !dbg !2511
  %18 = icmp eq i32 %17, 3, !dbg !2513
  br i1 %18, label %19, label %23, !dbg !2514

19:                                               ; preds = %6
  %20 = load i32, ptr %0, align 8, !dbg !2515
  %21 = icmp eq i32 %20, 0, !dbg !2516
  br i1 %21, label %22, label %23, !dbg !2517

22:                                               ; preds = %19
  tail call void @BtlMember_AddHealth(ptr noundef nonnull %0, i32 noundef 10000) #7, !dbg !2518
  br label %23, !dbg !2520

23:                                               ; preds = %22, %19, %6
  ret void, !dbg !2521
}

; Function Attrs: noimplicitfloat
declare !dbg !2522 dso_local void @BtlPartner_Release(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2523 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2526 dso_local void @BtlMember_AddHealth(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ResetObjWork(ptr noundef %0) local_unnamed_addr #0 !dbg !2527 {
    #dbg_value(ptr %0, !2529, !DIExpression(), !2530)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !2531
  tail call void @BtlObj_InitChains(ptr noundef %2) #7, !dbg !2532
  ret void, !dbg !2533
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_FormPresentationOwner() local_unnamed_addr #0 !dbg !340 {
  %1 = tail call i32 @BtlChar_GetCount() #7, !dbg !2534
    #dbg_value(i32 %1, !346, !DIExpression(), !2535)
  %2 = tail call i32 @Port_NetActive() #7, !dbg !2536
  %3 = icmp eq i32 %2, 0, !dbg !2538
  br i1 %3, label %4, label %52, !dbg !2539

4:                                                ; preds = %0
  %5 = tail call i32 @BattleReplay_IsActive() #7, !dbg !2540
  %6 = icmp ne i32 %5, 0, !dbg !2541
  %7 = icmp slt i32 %1, 3
  %8 = select i1 %6, i1 true, i1 %7, !dbg !2542
  br i1 %8, label %52, label %9, !dbg !2542

9:                                                ; preds = %4
  %10 = tail call i32 @Port_ChangeOwner() #7, !dbg !2543
    #dbg_value(i32 %10, !347, !DIExpression(), !2535)
    #dbg_value(i32 0, !345, !DIExpression(), !2535)
  %11 = tail call i32 @llvm.umin.i32(i32 %1, i32 16)
  br label %12, !dbg !2544

12:                                               ; preds = %49, %9
  %13 = phi i64 [ 0, %9 ], [ %50, %49 ]
    #dbg_value(i64 %13, !345, !DIExpression(), !2535)
    #dbg_value(i32 0, !344, !DIExpression(), !2535)
  %14 = icmp eq i64 %13, 0
  %15 = getelementptr i32, ptr @Port_FormPresentationOwner.pending, i64 %13
  %16 = getelementptr i8, ptr %15, i64 -4
  br label %17, !dbg !2545

17:                                               ; preds = %12, %46
  %18 = phi i32 [ 0, %12 ], [ %47, %46 ]
    #dbg_value(i32 %18, !344, !DIExpression(), !2535)
  %19 = tail call ptr @BtlChar_Get(i32 noundef %18) #7, !dbg !2546
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !2547
    #dbg_value(ptr addrspace(271) %20, !348, !DIExpression(), !2548)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !2549
  br i1 %21, label %46, label %22, !dbg !2551

22:                                               ; preds = %17
  br i1 %14, label %23, label %31, !dbg !2552

23:                                               ; preds = %22
  %24 = tail call i32 @Port_DefusionPresenting(i32 noundef %18) #7, !dbg !2554
  %25 = icmp eq i32 %24, 0, !dbg !2555
  br i1 %25, label %35, label %26, !dbg !2556

26:                                               ; preds = %23
  %27 = icmp sgt i32 %10, -1, !dbg !2557
  %28 = icmp slt i32 %10, %1
  %29 = select i1 %27, i1 %28, i1 false, !dbg !2558
  %30 = select i1 %29, i32 %10, i32 %18, !dbg !2558
  br label %52, !dbg !2559

31:                                               ; preds = %22
  %32 = load i32, ptr %16, align 4, !dbg !2560
  %33 = getelementptr inbounds i8, ptr addrspace(271) %20, i32 %32, !dbg !2561
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2561
  br label %37, !dbg !2562

35:                                               ; preds = %23
  %36 = tail call i32 @BtlAct_GetCurrent(ptr noundef %19) #7, !dbg !2563
  br label %37, !dbg !2562

37:                                               ; preds = %35, %31
  %38 = phi i32 [ %34, %31 ], [ %36, %35 ], !dbg !2564
    #dbg_value(i32 %38, !353, !DIExpression(), !2548)
  %39 = add i32 %38, -236, !dbg !2565
  %40 = icmp ult i32 %39, 7, !dbg !2565
  br i1 %40, label %41, label %46, !dbg !2565

41:                                               ; preds = %37
  %42 = icmp sgt i32 %10, -1, !dbg !2567
  %43 = icmp slt i32 %10, %1
  %44 = select i1 %42, i1 %43, i1 false, !dbg !2568
  %45 = select i1 %44, i32 %10, i32 %18, !dbg !2568
  br label %52, !dbg !2569

46:                                               ; preds = %17, %37
  %47 = add nuw nsw i32 %18, 1, !dbg !2570
    #dbg_value(i32 %47, !344, !DIExpression(), !2535)
  %48 = icmp eq i32 %47, %11, !dbg !2571
  br i1 %48, label %49, label %17, !dbg !2572, !llvm.loop !2573

49:                                               ; preds = %46
  %50 = add nuw nsw i64 %13, 1, !dbg !2576
    #dbg_value(i64 %50, !345, !DIExpression(), !2535)
  %51 = icmp eq i64 %50, 6, !dbg !2577
  br i1 %51, label %52, label %12, !dbg !2578, !llvm.loop !2579

52:                                               ; preds = %49, %26, %41, %0, %4
  %53 = phi i32 [ -1, %0 ], [ %45, %41 ], [ -1, %4 ], [ %30, %26 ], [ -1, %49 ], !dbg !2535
  ret i32 %53, !dbg !2582
}

; Function Attrs: noimplicitfloat
declare !dbg !2583 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2584 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2585 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2586 dso_local i32 @Port_ChangeOwner() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2587 dso_local i32 @Port_DefusionPresenting(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_UpdateFreeze() local_unnamed_addr #0 !dbg !2588 {
  %1 = alloca [16 x i32], align 16, !DIAssignID !2621
    #dbg_assign(i1 poison, !2590, !DIExpression(), !2621, ptr %1, !DIExpression(), !2622)
  %2 = alloca [16 x i32], align 16, !DIAssignID !2623
    #dbg_assign(i1 poison, !2592, !DIExpression(), !2623, ptr %2, !DIExpression(), !2622)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !2624
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !2625
    #dbg_value(i32 0, !2594, !DIExpression(), !2622)
    #dbg_value(ptr addrspace(271) poison, !2595, !DIExpression(), !2622)
  %3 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 64) #7, !dbg !2626
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
  %4 = call i32 @BtlChar_GetCount() #7, !dbg !2627
  %5 = icmp sgt i32 %4, 0, !dbg !2629
  br i1 %5, label %10, label %6, !dbg !2630

6:                                                ; preds = %63, %0
  %7 = phi i32 [ 0, %0 ], [ %64, %63 ], !dbg !2631
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
  %8 = call i32 @BtlChar_GetCount() #7, !dbg !2632
  %9 = icmp sgt i32 %8, 0, !dbg !2633
  br i1 %9, label %69, label %85, !dbg !2634

10:                                               ; preds = %0, %63
  %11 = phi i64 [ %65, %63 ], [ 0, %0 ]
  %12 = phi i32 [ %64, %63 ], [ 0, %0 ]
    #dbg_value(i64 %11, !2593, !DIExpression(), !2622)
    #dbg_value(i32 %12, !2594, !DIExpression(), !2622)
  %13 = trunc nuw nsw i64 %11 to i32, !dbg !2635
  %14 = call ptr @BtlChar_Get(i32 noundef %13) #7, !dbg !2635
    #dbg_value(ptr addrspace(271) poison, !2596, !DIExpression(), !2622)
  %15 = call i32 @Port_StorySceneParked(i32 noundef %13) #7, !dbg !2637
  %16 = icmp eq i32 %15, 0, !dbg !2640
  br i1 %16, label %19, label %17, !dbg !2641

17:                                               ; preds = %10
  %18 = getelementptr inbounds nuw i32, ptr %2, i64 %11, !dbg !2642
  store i32 0, ptr %18, align 4, !dbg !2644
  br label %63, !dbg !2645

19:                                               ; preds = %10
  %20 = call i32 @BtlChar_TestFlag(ptr noundef %14, i32 noundef 293) #7, !dbg !2646
  %21 = icmp eq i32 %20, 0, !dbg !2648
  br i1 %21, label %24, label %22, !dbg !2649

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i32, ptr %1, i64 %11, !dbg !2650
  store i32 2, ptr %23, align 4, !dbg !2652
  br label %32, !dbg !2653

24:                                               ; preds = %19
  %25 = call i32 @BtlChar_TestFlag(ptr noundef %14, i32 noundef 294) #7, !dbg !2654
  %26 = icmp eq i32 %25, 0, !dbg !2656
  %27 = getelementptr inbounds nuw i32, ptr %1, i64 %11
  br i1 %26, label %29, label %28, !dbg !2657

28:                                               ; preds = %24
  store i32 1, ptr %27, align 4, !dbg !2658
  br label %32, !dbg !2660

29:                                               ; preds = %24
  %30 = load i32, ptr %27, align 4, !dbg !2661
  %31 = icmp eq i32 %30, 0, !dbg !2664
  br i1 %31, label %44, label %32, !dbg !2665

32:                                               ; preds = %22, %28, %29
  %33 = getelementptr inbounds nuw i32, ptr %1, i64 %11, !dbg !2661
  %34 = call i32 @BtlChar_GetCount() #7, !dbg !2666
  %35 = icmp sgt i32 %34, 2, !dbg !2667
  br i1 %35, label %36, label %46, !dbg !2668

36:                                               ; preds = %32
  %37 = call i32 @Port_ChangeOwner() #7, !dbg !2669
  %38 = icmp sgt i32 %37, -1, !dbg !2670
  br i1 %38, label %39, label %46, !dbg !2671

39:                                               ; preds = %36
  %40 = call i32 @Port_ChangeOwner() #7, !dbg !2672
  %41 = zext i32 %40 to i64, !dbg !2673
  %42 = icmp eq i64 %11, %41, !dbg !2673
  br i1 %42, label %46, label %43, !dbg !2674

43:                                               ; preds = %39
  store i32 0, ptr %33, align 4, !dbg !2675
  br label %44, !dbg !2677

44:                                               ; preds = %43, %29
  %45 = getelementptr inbounds nuw i32, ptr %2, i64 %11, !dbg !2678
  store i32 0, ptr %45, align 4, !dbg !2679
  br label %60, !dbg !2680

46:                                               ; preds = %39, %36, %32
  %47 = load i32, ptr %33, align 4, !dbg !2682
  %48 = getelementptr inbounds nuw i32, ptr %2, i64 %11, !dbg !2678
  store i32 0, ptr %48, align 4, !dbg !2683
  %49 = icmp eq i32 %47, 0, !dbg !2684
  br i1 %49, label %60, label %50, !dbg !2685

50:                                               ; preds = %46
  %51 = call i32 @BtlChar_GetCount() #7, !dbg !2686
  %52 = icmp sgt i32 %51, 2, !dbg !2687
  br i1 %52, label %55, label %53, !dbg !2688

53:                                               ; preds = %50
  %54 = load i32, ptr %33, align 4, !dbg !2689
  br label %60, !dbg !2688

55:                                               ; preds = %50
  %56 = call i32 @Port_StoryActive() #7, !dbg !2691
  %57 = icmp eq i32 %56, 0, !dbg !2692
  %58 = load i32, ptr %33, align 4, !dbg !2689
  br i1 %57, label %59, label %60, !dbg !2693

59:                                               ; preds = %55
  store i32 %58, ptr %48, align 4, !dbg !2694
  store i32 0, ptr %33, align 4, !dbg !2696
  br label %60, !dbg !2697

60:                                               ; preds = %53, %44, %59, %55, %46
  %61 = phi i32 [ %54, %53 ], [ 0, %44 ], [ 0, %59 ], [ %58, %55 ], [ 0, %46 ], !dbg !2689
  %62 = call i32 @llvm.smax.i32(i32 %12, i32 %61), !dbg !2698
  br label %63, !dbg !2698

63:                                               ; preds = %60, %17
  %64 = phi i32 [ %12, %17 ], [ %62, %60 ], !dbg !2622
    #dbg_value(i32 %64, !2594, !DIExpression(), !2622)
  %65 = add nuw nsw i64 %11, 1, !dbg !2699
    #dbg_value(i64 %65, !2593, !DIExpression(), !2622)
  %66 = call i32 @BtlChar_GetCount() #7, !dbg !2627
  %67 = sext i32 %66 to i64, !dbg !2700
  %68 = icmp slt i64 %65, %67, !dbg !2700
  br i1 %68, label %10, label %6, !dbg !2701, !llvm.loop !2702

69:                                               ; preds = %6, %69
  %70 = phi i64 [ %81, %69 ], [ 0, %6 ]
    #dbg_value(i64 %70, !2593, !DIExpression(), !2622)
  %71 = trunc nuw nsw i64 %70 to i32, !dbg !2705
  %72 = call ptr @BtlChar_Get(i32 noundef %71) #7, !dbg !2705
  %73 = addrspacecast ptr %72 to ptr addrspace(271), !dbg !2706
    #dbg_value(ptr addrspace(271) %73, !2596, !DIExpression(), !2622)
  %74 = call i32 @BtlChar_GetCount() #7, !dbg !2707
    #dbg_value(i32 %74, !2597, !DIExpression(), !2708)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4900, !dbg !2709
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !2710
    #dbg_value(i32 %76, !2602, !DIExpression(), !2708)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 2376, !dbg !2711
  %78 = load i32, ptr addrspace(271) %77, align 8, !dbg !2712
    #dbg_value(i32 %78, !2603, !DIExpression(), !2708)
  %79 = getelementptr inbounds nuw i32, ptr %1, i64 %70, !dbg !2713
  %80 = load i32, ptr %79, align 4, !dbg !2714
    #dbg_value(i32 %80, !2604, !DIExpression(), !2708)
    #dbg_value(i64 %70, !2605, !DIExpression(), !2708)
  call void @Port_FreezeLog(i32 noundef %71, i32 noundef %80, i32 noundef %78, i32 noundef %76, i32 noundef %74) #7, !dbg !2715
  %81 = add nuw nsw i64 %70, 1, !dbg !2716
    #dbg_value(i64 %81, !2593, !DIExpression(), !2622)
  %82 = call i32 @BtlChar_GetCount() #7, !dbg !2632
  %83 = sext i32 %82 to i64, !dbg !2717
  %84 = icmp slt i64 %81, %83, !dbg !2717
  br i1 %84, label %69, label %85, !dbg !2718, !llvm.loop !2719

85:                                               ; preds = %69, %6
  %86 = icmp sgt i32 %7, 0, !dbg !2722
  br i1 %86, label %87, label %127, !dbg !2724

87:                                               ; preds = %85
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
  %88 = call i32 @BtlChar_GetCount() #7, !dbg !2725
  %89 = icmp sgt i32 %88, 0, !dbg !2728
  br i1 %89, label %95, label %90, !dbg !2729

90:                                               ; preds = %95, %87
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
  %91 = call i32 @BtlChar_GetCount() #7, !dbg !2730
  %92 = icmp sgt i32 %91, 0, !dbg !2732
  br i1 %92, label %93, label %127, !dbg !2733

93:                                               ; preds = %90
  %94 = icmp eq i32 %7, 1
  br label %104, !dbg !2733

95:                                               ; preds = %87, %95
  %96 = phi i32 [ %101, %95 ], [ 0, %87 ]
    #dbg_value(i32 %96, !2593, !DIExpression(), !2622)
  %97 = call ptr @BtlChar_Get(i32 noundef %96) #7, !dbg !2734
  %98 = addrspacecast ptr %97 to ptr addrspace(271), !dbg !2736
    #dbg_value(ptr addrspace(271) %98, !2596, !DIExpression(), !2622)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 4900, !dbg !2737
  store i32 1, ptr addrspace(271) %99, align 4, !dbg !2738
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 4904, !dbg !2739
  store i32 0, ptr addrspace(271) %100, align 8, !dbg !2740
  %101 = add nuw nsw i32 %96, 1, !dbg !2741
    #dbg_value(i32 %101, !2593, !DIExpression(), !2622)
  %102 = call i32 @BtlChar_GetCount() #7, !dbg !2725
  %103 = icmp slt i32 %101, %102, !dbg !2742
  br i1 %103, label %95, label %90, !dbg !2743, !llvm.loop !2744

104:                                              ; preds = %93, %122
  %105 = phi i64 [ 0, %93 ], [ %123, %122 ]
    #dbg_value(i64 %105, !2593, !DIExpression(), !2622)
  %106 = trunc nuw nsw i64 %105 to i32, !dbg !2747
  %107 = call ptr @BtlChar_Get(i32 noundef %106) #7, !dbg !2747
  %108 = addrspacecast ptr %107 to ptr addrspace(271), !dbg !2749
    #dbg_value(ptr addrspace(271) %108, !2596, !DIExpression(), !2622)
  %109 = getelementptr inbounds nuw i32, ptr %1, i64 %105, !dbg !2750
  %110 = load i32, ptr %109, align 4, !dbg !2750
  %111 = icmp eq i32 %7, %110, !dbg !2752
  br i1 %111, label %112, label %115, !dbg !2753

112:                                              ; preds = %104
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 4900, !dbg !2754
  store i32 0, ptr addrspace(271) %113, align 4, !dbg !2756
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 4904, !dbg !2757
  store i32 0, ptr addrspace(271) %114, align 8, !dbg !2758
  br i1 %94, label %115, label %127, !dbg !2759

115:                                              ; preds = %112, %104
  %116 = call i32 @BtlChar_TestFlag(ptr noundef %107, i32 noundef 295) #7, !dbg !2761
  %117 = icmp ne i32 %116, 0, !dbg !2763
  %118 = select i1 %117, i1 %94, i1 false, !dbg !2764
  br i1 %118, label %119, label %122, !dbg !2764

119:                                              ; preds = %115
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 4900, !dbg !2765
  store i32 0, ptr addrspace(271) %120, align 4, !dbg !2769
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 4904, !dbg !2770
  store i32 0, ptr addrspace(271) %121, align 8, !dbg !2771
  br label %122, !dbg !2772

122:                                              ; preds = %115, %119
  %123 = add nuw nsw i64 %105, 1, !dbg !2773
    #dbg_value(i64 %123, !2593, !DIExpression(), !2622)
  %124 = call i32 @BtlChar_GetCount() #7, !dbg !2730
  %125 = sext i32 %124 to i64, !dbg !2774
  %126 = icmp slt i64 %123, %125, !dbg !2774
  br i1 %126, label %104, label %127, !dbg !2775, !llvm.loop !2776

127:                                              ; preds = %112, %122, %90, %85
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
  %128 = call i32 @BtlChar_GetCount() #7, !dbg !2779
  %129 = icmp sgt i32 %128, 0, !dbg !2780
  br i1 %129, label %130, label %167, !dbg !2781

130:                                              ; preds = %127, %160
  %131 = phi i64 [ %161, %160 ], [ 0, %127 ]
    #dbg_value(i64 %131, !2593, !DIExpression(), !2622)
  %132 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %131, !dbg !2782
  %133 = load i32, ptr %132, align 4, !dbg !2783
    #dbg_value(i32 %133, !2606, !DIExpression(), !2784)
  %134 = getelementptr inbounds nuw i32, ptr %2, i64 %131, !dbg !2785
  %135 = load i32, ptr %134, align 4, !dbg !2785
  %136 = icmp sgt i32 %135, 0, !dbg !2787
  br i1 %136, label %137, label %160, !dbg !2788

137:                                              ; preds = %130
  %138 = call i32 @BtlChar_GetCount() #7, !dbg !2789
  %139 = icmp uge i32 %133, %138, !dbg !2790
  %140 = zext i32 %133 to i64
  %141 = icmp eq i64 %131, %140
  %142 = or i1 %139, %141, !dbg !2791
  br i1 %142, label %160, label %143, !dbg !2791

143:                                              ; preds = %137
  %144 = sext i32 %133 to i64, !dbg !2792
  %145 = getelementptr inbounds i32, ptr %1, i64 %144, !dbg !2792
  %146 = load i32, ptr %145, align 4, !dbg !2792
  %147 = getelementptr inbounds i32, ptr %2, i64 %144, !dbg !2793
  %148 = load i32, ptr %147, align 4, !dbg !2793
  %149 = add nsw i32 %148, %146, !dbg !2794
  %150 = icmp slt i32 %149, %135, !dbg !2795
  br i1 %150, label %151, label %160, !dbg !2796

151:                                              ; preds = %143
  %152 = call ptr @BtlChar_Get(i32 noundef %133) #7, !dbg !2797
    #dbg_value(ptr addrspace(271) poison, !2596, !DIExpression(), !2622)
  %153 = call i32 @BtlChar_TestFlag(ptr noundef %152, i32 noundef 295) #7, !dbg !2799
  %154 = icmp eq i32 %153, 0, !dbg !2801
  br i1 %154, label %155, label %160, !dbg !2802

155:                                              ; preds = %151
  %156 = addrspacecast ptr %152 to ptr addrspace(271), !dbg !2803
    #dbg_value(ptr addrspace(271) %156, !2596, !DIExpression(), !2622)
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 4900, !dbg !2804
  store i32 1, ptr addrspace(271) %157, align 4, !dbg !2806
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 4904, !dbg !2807
  store i32 0, ptr addrspace(271) %158, align 8, !dbg !2808
  %159 = trunc nuw nsw i64 %131 to i32, !dbg !2809
  call void @Port_HoldLog(i32 noundef %159, i32 noundef %133, i32 noundef %135) #7, !dbg !2809
  br label %160, !dbg !2810

160:                                              ; preds = %151, %155, %143, %137, %130
  %161 = add nuw nsw i64 %131, 1, !dbg !2811
    #dbg_value(i64 %161, !2593, !DIExpression(), !2622)
  %162 = call i32 @BtlChar_GetCount() #7, !dbg !2779
  %163 = sext i32 %162 to i64, !dbg !2812
  %164 = icmp slt i64 %161, %163, !dbg !2812
  %165 = icmp samesign ult i64 %131, 15, !dbg !2813
  %166 = select i1 %164, i1 %165, i1 false, !dbg !2813
  br i1 %166, label %130, label %167, !dbg !2814, !llvm.loop !2815

167:                                              ; preds = %160, %127
  %168 = call i32 @Port_FormPresentationOwner() #9, !dbg !2818
    #dbg_value(i32 %168, !2609, !DIExpression(), !2819)
  %169 = icmp sgt i32 %168, -1, !dbg !2820
  br i1 %169, label %170, label %189, !dbg !2822

170:                                              ; preds = %167
  %171 = call i32 @Port_DefusionPresenting(i32 noundef %168) #7, !dbg !2823
  %172 = icmp eq i32 %171, 0, !dbg !2824
  br i1 %172, label %173, label %189, !dbg !2825

173:                                              ; preds = %170
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
  %174 = call i32 @BtlChar_GetCount() #7, !dbg !2826
  %175 = icmp sgt i32 %174, 0, !dbg !2828
  br i1 %175, label %176, label %189, !dbg !2829

176:                                              ; preds = %173, %176
  %177 = phi i32 [ %184, %176 ], [ 0, %173 ]
    #dbg_value(i32 %177, !2593, !DIExpression(), !2622)
  %178 = call ptr @BtlChar_Get(i32 noundef %177) #7, !dbg !2830
  %179 = addrspacecast ptr %178 to ptr addrspace(271), !dbg !2832
    #dbg_value(ptr addrspace(271) %179, !2596, !DIExpression(), !2622)
  %180 = icmp ne i32 %177, %168, !dbg !2833
  %181 = zext i1 %180 to i32, !dbg !2834
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 4900, !dbg !2835
  store i32 %181, ptr addrspace(271) %182, align 4, !dbg !2836
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 4904, !dbg !2837
  store i32 0, ptr addrspace(271) %183, align 8, !dbg !2838
  %184 = add nuw nsw i32 %177, 1, !dbg !2839
    #dbg_value(i32 %184, !2593, !DIExpression(), !2622)
  %185 = call i32 @BtlChar_GetCount() #7, !dbg !2826
  %186 = icmp slt i32 %184, %185, !dbg !2840
  %187 = icmp samesign ult i32 %177, 15, !dbg !2841
  %188 = select i1 %186, i1 %187, i1 false, !dbg !2841
  br i1 %188, label %176, label %189, !dbg !2842, !llvm.loop !2843

189:                                              ; preds = %176, %173, %170, %167
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
  %190 = call i32 @BtlChar_GetCount() #7, !dbg !2846
  %191 = icmp sgt i32 %190, 0, !dbg !2848
  br i1 %191, label %195, label %192, !dbg !2849

192:                                              ; preds = %205, %189
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
    #dbg_value(i32 0, !2611, !DIExpression(), !2850)
  %193 = call i32 @BtlChar_GetCount() #7, !dbg !2851
  %194 = icmp sgt i32 %193, 0, !dbg !2853
  br i1 %194, label %211, label %223, !dbg !2854

195:                                              ; preds = %189, %205
  %196 = phi i32 [ %206, %205 ], [ 0, %189 ]
    #dbg_value(i32 %196, !2593, !DIExpression(), !2622)
  %197 = call i32 @Port_StoryBeamPairActor(i32 noundef %196) #7, !dbg !2855
  %198 = icmp eq i32 %197, 0, !dbg !2857
  br i1 %198, label %205, label %199, !dbg !2858

199:                                              ; preds = %195
  %200 = call ptr @BtlChar_Get(i32 noundef %196) #7, !dbg !2859
  %201 = addrspacecast ptr %200 to ptr addrspace(271), !dbg !2861
    #dbg_value(ptr addrspace(271) %201, !2596, !DIExpression(), !2622)
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 4896, !dbg !2862
  store i32 0, ptr addrspace(271) %202, align 8, !dbg !2863
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 4904, !dbg !2864
  store i32 0, ptr addrspace(271) %203, align 8, !dbg !2865
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 4900, !dbg !2866
  store i32 0, ptr addrspace(271) %204, align 4, !dbg !2867
  br label %205, !dbg !2868

205:                                              ; preds = %195, %199
  %206 = add nuw nsw i32 %196, 1, !dbg !2869
    #dbg_value(i32 %206, !2593, !DIExpression(), !2622)
  %207 = call i32 @BtlChar_GetCount() #7, !dbg !2846
  %208 = icmp slt i32 %206, %207, !dbg !2870
  %209 = icmp samesign ult i32 %196, 15, !dbg !2871
  %210 = select i1 %208, i1 %209, i1 false, !dbg !2871
  br i1 %210, label %195, label %192, !dbg !2872, !llvm.loop !2873

211:                                              ; preds = %192, %211
  %212 = phi i32 [ %220, %211 ], [ 0, %192 ]
  %213 = phi i32 [ %219, %211 ], [ 0, %192 ]
    #dbg_value(i32 %212, !2593, !DIExpression(), !2622)
    #dbg_value(i32 %213, !2611, !DIExpression(), !2850)
  %214 = call ptr @BtlChar_Get(i32 noundef %212) #7, !dbg !2876
  %215 = getelementptr inbounds nuw i8, ptr %214, i64 4900, !dbg !2878
  %216 = load i32, ptr %215, align 4, !dbg !2878
  %217 = icmp ne i32 %216, 0, !dbg !2879
  %218 = zext i1 %217 to i32, !dbg !2879
  %219 = add nuw nsw i32 %213, %218, !dbg !2880
    #dbg_value(i32 %219, !2611, !DIExpression(), !2850)
  %220 = add nuw nsw i32 %212, 1, !dbg !2881
    #dbg_value(i32 %220, !2593, !DIExpression(), !2622)
  %221 = call i32 @BtlChar_GetCount() #7, !dbg !2851
  %222 = icmp slt i32 %220, %221, !dbg !2882
  br i1 %222, label %211, label %223, !dbg !2883, !llvm.loop !2884

223:                                              ; preds = %211, %192
  %224 = phi i32 [ 0, %192 ], [ %219, %211 ], !dbg !2850
  %225 = call i32 @BtlChar_GetCount() #7, !dbg !2887
    #dbg_value(i32 %225, !2613, !DIExpression(), !2888)
    #dbg_value(i32 %224, !2615, !DIExpression(), !2888)
  call void @Port_FreezeCount(i32 noundef %224, i32 noundef %225) #7, !dbg !2889
    #dbg_value(i32 0, !2593, !DIExpression(), !2622)
  %226 = call i32 @BtlChar_GetCount() #7, !dbg !2890
  %227 = icmp sgt i32 %226, 0, !dbg !2891
  br i1 %227, label %228, label %252, !dbg !2892

228:                                              ; preds = %223, %248
  %229 = phi i32 [ %249, %248 ], [ 0, %223 ]
    #dbg_value(i32 %229, !2593, !DIExpression(), !2622)
  %230 = call ptr @BtlChar_Get(i32 noundef %229) #7, !dbg !2893
  %231 = addrspacecast ptr %230 to ptr addrspace(271), !dbg !2894
    #dbg_value(ptr addrspace(271) %231, !2596, !DIExpression(), !2622)
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 4896, !dbg !2895
  %233 = load i32, ptr addrspace(271) %232, align 8, !dbg !2895
  %234 = icmp sgt i32 %233, 0, !dbg !2896
  br i1 %234, label %235, label %237, !dbg !2897

235:                                              ; preds = %228
  %236 = add nsw i32 %233, -1, !dbg !2898
    #dbg_value(i32 %236, !2616, !DIExpression(), !2899)
  store i32 %236, ptr addrspace(271) %232, align 8, !dbg !2900
  br label %237, !dbg !2901

237:                                              ; preds = %235, %228
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 4900, !dbg !2902
  %239 = load i32, ptr addrspace(271) %238, align 4, !dbg !2902
  %240 = icmp eq i32 %239, 0, !dbg !2904
  br i1 %240, label %248, label %241, !dbg !2905

241:                                              ; preds = %237
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 4904, !dbg !2906
  %243 = load i32, ptr addrspace(271) %242, align 8, !dbg !2906
  %244 = icmp eq i32 %243, 0, !dbg !2909
  br i1 %244, label %247, label %245, !dbg !2910

245:                                              ; preds = %241
  %246 = add nsw i32 %243, -1, !dbg !2911
  store i32 %246, ptr addrspace(271) %242, align 8, !dbg !2913
  br label %248, !dbg !2914

247:                                              ; preds = %241
  store i32 %239, ptr addrspace(271) %232, align 8, !dbg !2915
  store i32 0, ptr addrspace(271) %238, align 4, !dbg !2917
  br label %248

248:                                              ; preds = %237, %247, %245
  %249 = add nuw nsw i32 %229, 1, !dbg !2918
    #dbg_value(i32 %249, !2593, !DIExpression(), !2622)
  %250 = call i32 @BtlChar_GetCount() #7, !dbg !2890
  %251 = icmp slt i32 %249, %250, !dbg !2919
  br i1 %251, label %228, label %252, !dbg !2920, !llvm.loop !2921

252:                                              ; preds = %248, %223
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !2924
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !2924
  ret void, !dbg !2925
}

; Function Attrs: noimplicitfloat
declare !dbg !2926 dso_local i32 @Port_StorySceneParked(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2927 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2928 dso_local void @Port_FreezeLog(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2931 dso_local void @Port_HoldLog(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2932 dso_local i32 @Port_StoryBeamPairActor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2933 dso_local void @Port_FreezeCount(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_UpdateObjFlag2() local_unnamed_addr #0 !dbg !2934 {
  %1 = alloca [16 x i8], align 16, !DIAssignID !2966
    #dbg_assign(i1 poison, !2939, !DIExpression(), !2966, ptr %1, !DIExpression(), !2967)
    #dbg_value(i32 -1, !2937, !DIExpression(), !2968)
  %2 = tail call i32 @BtlChar_GetCount() #7, !dbg !2969
  %3 = icmp sgt i32 %2, 2, !dbg !2970
  br i1 %3, label %7, label %4, !dbg !2971

4:                                                ; preds = %0
    #dbg_value(i32 0, !2936, !DIExpression(), !2968)
  %5 = tail call i32 @BtlChar_GetCount() #7, !dbg !2972
  %6 = icmp sgt i32 %5, 0, !dbg !2973
  br i1 %6, label %100, label %115, !dbg !2974

7:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !2975
  %8 = tail call i32 @Port_FormPresentationOwner() #9, !dbg !2976
    #dbg_value(i32 %8, !2942, !DIExpression(), !2967)
  %9 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 16) #7, !dbg !2977
    #dbg_value(i32 0, !2936, !DIExpression(), !2968)
  %10 = call i32 @BtlChar_GetCount() #7, !dbg !2978
  %11 = icmp sgt i32 %10, 0, !dbg !2979
  br i1 %11, label %15, label %12, !dbg !2980

12:                                               ; preds = %47, %7
    #dbg_value(i32 0, !2936, !DIExpression(), !2968)
  %13 = call i32 @BtlChar_GetCount() #7, !dbg !2981
  %14 = icmp sgt i32 %13, 0, !dbg !2982
  br i1 %14, label %54, label %99, !dbg !2983

15:                                               ; preds = %7, %47
  %16 = phi i64 [ %48, %47 ], [ 0, %7 ]
    #dbg_value(i64 %16, !2936, !DIExpression(), !2968)
  %17 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %16, !dbg !2984
  %18 = load i32, ptr %17, align 4, !dbg !2985
    #dbg_value(i32 %18, !2943, !DIExpression(), !2986)
  %19 = trunc nuw nsw i64 %16 to i32, !dbg !2987
  %20 = call ptr @BtlChar_Get(i32 noundef %19) #7, !dbg !2987
    #dbg_value(ptr %20, !2947, !DIExpression(), !2988)
  %21 = call i32 @BtlChar_TestFlag(ptr noundef %20, i32 noundef 298) #7, !dbg !2989
  %22 = icmp eq i32 %21, 0, !dbg !2990
  br i1 %22, label %47, label %23, !dbg !2991

23:                                               ; preds = %15
  %24 = call i32 @Port_AboutPlayer(i32 noundef %19) #7, !dbg !2992
  %25 = icmp eq i32 %24, 0, !dbg !2993
  br i1 %25, label %47, label %26, !dbg !2994

26:                                               ; preds = %23
  %27 = call i32 @BtlChar_GetCount() #7, !dbg !2995
  %28 = icmp uge i32 %18, %27, !dbg !2997
  %29 = icmp sgt i32 %18, 15
  %30 = or i1 %29, %28, !dbg !2998
  %31 = zext i32 %18 to i64
  %32 = icmp eq i64 %16, %31
  %33 = or i1 %30, %32, !dbg !2998
  %34 = icmp eq i32 %18, %8
  %35 = select i1 %33, i1 true, i1 %34, !dbg !2998
  br i1 %35, label %47, label %36, !dbg !2998

36:                                               ; preds = %26
  %37 = call ptr @BtlChar_Get(i32 noundef %18) #7, !dbg !2999
    #dbg_value(ptr addrspace(271) poison, !2938, !DIExpression(), !2968)
  %38 = call i32 @BtlAct_GetCurrent(ptr noundef %37) #7, !dbg !3000
    #dbg_value(i32 %38, !2946, !DIExpression(), !2986)
  %39 = call i32 @BtlChar_TestFlag(ptr noundef %37, i32 noundef 298) #7, !dbg !3001
  %40 = icmp ne i32 %39, 0, !dbg !3003
  %41 = add i32 %38, -236
  %42 = icmp ult i32 %41, 13
  %43 = select i1 %40, i1 true, i1 %42, !dbg !3004
  br i1 %43, label %47, label %44, !dbg !3004

44:                                               ; preds = %36
  %45 = sext i32 %18 to i64, !dbg !3005
  %46 = getelementptr inbounds i8, ptr %1, i64 %45, !dbg !3005
  store i8 1, ptr %46, align 1, !dbg !3007
  br label %47, !dbg !3008

47:                                               ; preds = %36, %44, %26, %15, %23
  %48 = add nuw nsw i64 %16, 1, !dbg !3009
    #dbg_value(i64 %48, !2936, !DIExpression(), !2968)
  %49 = call i32 @BtlChar_GetCount() #7, !dbg !2978
  %50 = sext i32 %49 to i64, !dbg !3010
  %51 = icmp slt i64 %48, %50, !dbg !3010
  %52 = icmp samesign ult i64 %16, 15, !dbg !3011
  %53 = select i1 %51, i1 %52, i1 false, !dbg !3011
  br i1 %53, label %15, label %12, !dbg !3012, !llvm.loop !3013

54:                                               ; preds = %12, %94
  %55 = phi i64 [ %95, %94 ], [ 0, %12 ]
    #dbg_value(i64 %55, !2936, !DIExpression(), !2968)
  %56 = trunc nuw nsw i64 %55 to i32, !dbg !3016
  %57 = call i32 @Port_TeamShotVisibility(i32 noundef %56) #7, !dbg !3016
    #dbg_value(i32 %57, !2950, !DIExpression(), !3017)
  %58 = call i32 @Port_FusionPresentationPartner(i32 noundef %56) #7, !dbg !3018
  %59 = icmp eq i32 %58, 0, !dbg !3020
  %60 = select i1 %59, i32 %57, i32 0, !dbg !3021
    #dbg_value(i32 %60, !2950, !DIExpression(), !3017)
  %61 = call ptr @BtlChar_Get(i32 noundef %56) #7, !dbg !3022
    #dbg_value(ptr addrspace(271) poison, !2938, !DIExpression(), !2968)
  %62 = icmp sgt i32 %60, -1, !dbg !3023
  br i1 %62, label %63, label %72, !dbg !3025

63:                                               ; preds = %54
  %64 = icmp eq i32 %60, 0, !dbg !3026
  %65 = call ptr @BtlChar_GetObj(ptr noundef %61) #7, !dbg !3029
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 2624, !dbg !3029
  %67 = load i32, ptr %66, align 4, !dbg !3029
  br i1 %64, label %70, label %68, !dbg !3030

68:                                               ; preds = %63
  %69 = or i32 %67, 2, !dbg !3031
  store i32 %69, ptr %66, align 4, !dbg !3032
  br label %94, !dbg !3033

70:                                               ; preds = %63
  %71 = and i32 %67, -3, !dbg !3034
  store i32 %71, ptr %66, align 4, !dbg !3035
  br label %94

72:                                               ; preds = %54
  %73 = icmp samesign ult i64 %55, 16, !dbg !3036
  br i1 %73, label %74, label %78, !dbg !3038

74:                                               ; preds = %72
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 %55, !dbg !3039
  %76 = load i8, ptr %75, align 1, !dbg !3039
  %77 = icmp eq i8 %76, 0, !dbg !3040
  br i1 %77, label %78, label %84, !dbg !3041

78:                                               ; preds = %74, %72
  %79 = call i32 @BtlChar_TestFlag(ptr noundef %61, i32 noundef 48) #7, !dbg !3042
  %80 = icmp eq i32 %79, 0, !dbg !3043
  br i1 %80, label %81, label %84, !dbg !3044

81:                                               ; preds = %78
  %82 = call i32 @BtlChar_TestFlag(ptr noundef %61, i32 noundef 11) #7, !dbg !3045
  %83 = icmp eq i32 %82, 0, !dbg !3046
  br i1 %83, label %89, label %84, !dbg !3047

84:                                               ; preds = %81, %78, %74
  %85 = call ptr @BtlChar_GetObj(ptr noundef %61) #7, !dbg !3048
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 2624, !dbg !3050
  %87 = load i32, ptr %86, align 4, !dbg !3051
  %88 = and i32 %87, -3, !dbg !3052
  store i32 %88, ptr %86, align 4, !dbg !3053
  br label %94, !dbg !3054

89:                                               ; preds = %81
  %90 = call ptr @BtlChar_GetObj(ptr noundef %61) #7, !dbg !3055
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 2624, !dbg !3057
  %92 = load i32, ptr %91, align 4, !dbg !3058
  %93 = or i32 %92, 2, !dbg !3059
  store i32 %93, ptr %91, align 4, !dbg !3060
  br label %94

94:                                               ; preds = %84, %89, %68, %70
  %95 = add nuw nsw i64 %55, 1, !dbg !3061
    #dbg_value(i64 %95, !2936, !DIExpression(), !2968)
  %96 = call i32 @BtlChar_GetCount() #7, !dbg !2981
  %97 = sext i32 %96 to i64, !dbg !3062
  %98 = icmp slt i64 %95, %97, !dbg !3062
  br i1 %98, label %54, label %99, !dbg !3063, !llvm.loop !3064

99:                                               ; preds = %94, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !3067
  br label %169

100:                                              ; preds = %4, %108
  %101 = phi i32 [ %109, %108 ], [ 0, %4 ]
    #dbg_value(i32 %101, !2936, !DIExpression(), !2968)
  %102 = tail call ptr @BtlChar_Get(i32 noundef %101) #7, !dbg !3068
    #dbg_value(ptr %102, !2953, !DIExpression(), !3069)
  %103 = tail call i32 @BtlChar_TestFlag(ptr noundef %102, i32 noundef 298) #7, !dbg !3070
  %104 = icmp eq i32 %103, 0, !dbg !3071
  br i1 %104, label %108, label %105, !dbg !3072

105:                                              ; preds = %100
  %106 = tail call i32 @Port_AboutPlayer(i32 noundef %101) #7, !dbg !3073
  %107 = icmp eq i32 %106, 0, !dbg !3074
  br i1 %107, label %108, label %112, !dbg !3075

108:                                              ; preds = %100, %105
  %109 = add nuw nsw i32 %101, 1, !dbg !3076
    #dbg_value(i32 %109, !2936, !DIExpression(), !2968)
  %110 = tail call i32 @BtlChar_GetCount() #7, !dbg !2972
  %111 = icmp slt i32 %109, %110, !dbg !3077
  br i1 %111, label %100, label %115, !dbg !3078, !llvm.loop !3079

112:                                              ; preds = %105
    #dbg_value(i32 %101, !2937, !DIExpression(), !2968)
    #dbg_value(i32 0, !2936, !DIExpression(), !2968)
  %113 = tail call i32 @BtlChar_GetCount() #7, !dbg !3082
  %114 = icmp sgt i32 %113, 0, !dbg !3086
  br i1 %114, label %140, label %169, !dbg !3087

115:                                              ; preds = %108, %4
    #dbg_value(i32 -1, !2937, !DIExpression(), !2968)
    #dbg_value(i32 0, !2936, !DIExpression(), !2968)
  %116 = tail call i32 @BtlChar_GetCount() #7, !dbg !3088
  %117 = icmp sgt i32 %116, 0, !dbg !3091
  br i1 %117, label %118, label %169, !dbg !3092

118:                                              ; preds = %115, %136
  %119 = phi i32 [ %137, %136 ], [ 0, %115 ]
    #dbg_value(i32 %119, !2936, !DIExpression(), !2968)
  %120 = tail call ptr @BtlChar_Get(i32 noundef %119) #7, !dbg !3093
    #dbg_value(ptr addrspace(271) poison, !2938, !DIExpression(), !2968)
  %121 = tail call i32 @BtlChar_TestFlag(ptr noundef %120, i32 noundef 48) #7, !dbg !3095
  %122 = icmp eq i32 %121, 0, !dbg !3097
  br i1 %122, label %123, label %126, !dbg !3098

123:                                              ; preds = %118
  %124 = tail call i32 @BtlChar_TestFlag(ptr noundef %120, i32 noundef 11) #7, !dbg !3099
  %125 = icmp eq i32 %124, 0, !dbg !3100
  br i1 %125, label %131, label %126, !dbg !3101

126:                                              ; preds = %123, %118
  %127 = tail call ptr @BtlChar_GetObj(ptr noundef %120) #7, !dbg !3102
  %128 = getelementptr inbounds nuw i8, ptr %127, i64 2624, !dbg !3104
  %129 = load i32, ptr %128, align 4, !dbg !3105
  %130 = and i32 %129, -3, !dbg !3106
  store i32 %130, ptr %128, align 4, !dbg !3107
  br label %136, !dbg !3108

131:                                              ; preds = %123
  %132 = tail call ptr @BtlChar_GetObj(ptr noundef %120) #7, !dbg !3109
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 2624, !dbg !3111
  %134 = load i32, ptr %133, align 4, !dbg !3112
  %135 = or i32 %134, 2, !dbg !3113
  store i32 %135, ptr %133, align 4, !dbg !3114
  br label %136

136:                                              ; preds = %126, %131
  %137 = add nuw nsw i32 %119, 1, !dbg !3115
    #dbg_value(i32 %137, !2936, !DIExpression(), !2968)
  %138 = tail call i32 @BtlChar_GetCount() #7, !dbg !3088
  %139 = icmp slt i32 %137, %138, !dbg !3116
  br i1 %139, label %118, label %169, !dbg !3117, !llvm.loop !3118

140:                                              ; preds = %112, %165
  %141 = phi i32 [ %166, %165 ], [ 0, %112 ]
    #dbg_value(i32 %141, !2936, !DIExpression(), !2968)
  %142 = tail call ptr @BtlChar_Get(i32 noundef %141) #7, !dbg !3121
    #dbg_value(ptr addrspace(271) poison, !2938, !DIExpression(), !2968)
  %143 = icmp eq i32 %141, %101, !dbg !3123
  br i1 %143, label %144, label %160, !dbg !3125

144:                                              ; preds = %140
  %145 = tail call i32 @BtlChar_TestFlag(ptr noundef %142, i32 noundef 48) #7, !dbg !3126
  %146 = icmp eq i32 %145, 0, !dbg !3129
  br i1 %146, label %147, label %150, !dbg !3130

147:                                              ; preds = %144
  %148 = tail call i32 @BtlChar_TestFlag(ptr noundef %142, i32 noundef 11) #7, !dbg !3131
  %149 = icmp eq i32 %148, 0, !dbg !3132
  br i1 %149, label %155, label %150, !dbg !3133

150:                                              ; preds = %147, %144
  %151 = tail call ptr @BtlChar_GetObj(ptr noundef %142) #7, !dbg !3134
  %152 = getelementptr inbounds nuw i8, ptr %151, i64 2624, !dbg !3136
  %153 = load i32, ptr %152, align 4, !dbg !3137
  %154 = and i32 %153, -3, !dbg !3138
  store i32 %154, ptr %152, align 4, !dbg !3139
  br label %165, !dbg !3140

155:                                              ; preds = %147
  %156 = tail call ptr @BtlChar_GetObj(ptr noundef %142) #7, !dbg !3141
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 2624, !dbg !3143
  %158 = load i32, ptr %157, align 4, !dbg !3144
  %159 = or i32 %158, 2, !dbg !3145
  store i32 %159, ptr %157, align 4, !dbg !3146
  br label %165

160:                                              ; preds = %140
  %161 = tail call ptr @BtlChar_GetObj(ptr noundef %142) #7, !dbg !3147
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 2624, !dbg !3149
  %163 = load i32, ptr %162, align 4, !dbg !3150
  %164 = and i32 %163, -3, !dbg !3151
  store i32 %164, ptr %162, align 4, !dbg !3152
  br label %165

165:                                              ; preds = %160, %155, %150
  %166 = add nuw nsw i32 %141, 1, !dbg !3153
    #dbg_value(i32 %166, !2936, !DIExpression(), !2968)
  %167 = tail call i32 @BtlChar_GetCount() #7, !dbg !3082
  %168 = icmp slt i32 %166, %167, !dbg !3154
  br i1 %168, label %140, label %169, !dbg !3155, !llvm.loop !3156

169:                                              ; preds = %165, %136, %112, %115, %99
    #dbg_label(!2958, !3159)
    #dbg_value(i32 0, !2936, !DIExpression(), !2968)
  %170 = call i32 @BtlChar_GetCount() #7, !dbg !3160
  %171 = icmp sgt i32 %170, 0, !dbg !3163
  br i1 %171, label %175, label %172, !dbg !3164

172:                                              ; preds = %185, %169
    #dbg_value(i32 0, !2936, !DIExpression(), !2968)
  %173 = call i32 @BtlChar_GetCount() #7, !dbg !3165
  %174 = icmp sgt i32 %173, 0, !dbg !3168
  br i1 %174, label %192, label %189, !dbg !3169

175:                                              ; preds = %169, %185
  %176 = phi i32 [ %186, %185 ], [ 0, %169 ]
    #dbg_value(i32 %176, !2936, !DIExpression(), !2968)
  %177 = call i32 @Port_StorySceneActorShown(i32 noundef %176) #7, !dbg !3170
  %178 = icmp eq i32 %177, 0, !dbg !3172
  br i1 %178, label %185, label %179, !dbg !3173

179:                                              ; preds = %175
  %180 = call ptr @BtlChar_Get(i32 noundef %176) #7, !dbg !3174
  %181 = call ptr @BtlChar_GetObj(ptr noundef %180) #7, !dbg !3175
  %182 = getelementptr inbounds nuw i8, ptr %181, i64 2624, !dbg !3176
  %183 = load i32, ptr %182, align 4, !dbg !3177
  %184 = or i32 %183, 2, !dbg !3178
  store i32 %184, ptr %182, align 4, !dbg !3179
  br label %185, !dbg !3175

185:                                              ; preds = %175, %179
  %186 = add nuw nsw i32 %176, 1, !dbg !3180
    #dbg_value(i32 %186, !2936, !DIExpression(), !2968)
  %187 = call i32 @BtlChar_GetCount() #7, !dbg !3160
  %188 = icmp slt i32 %186, %187, !dbg !3181
  br i1 %188, label %175, label %172, !dbg !3182, !llvm.loop !3183

189:                                              ; preds = %202, %172
    #dbg_value(i32 0, !2936, !DIExpression(), !2968)
  %190 = call i32 @BtlChar_GetCount() #7, !dbg !3186
  %191 = icmp sgt i32 %190, 0, !dbg !3187
  br i1 %191, label %206, label %227, !dbg !3188

192:                                              ; preds = %172, %202
  %193 = phi i32 [ %203, %202 ], [ 0, %172 ]
    #dbg_value(i32 %193, !2936, !DIExpression(), !2968)
  %194 = call i32 @Port_StoryHiddenAttackHelper(i32 noundef %193) #7, !dbg !3189
  %195 = icmp eq i32 %194, 0, !dbg !3191
  br i1 %195, label %202, label %196, !dbg !3192

196:                                              ; preds = %192
  %197 = call ptr @BtlChar_Get(i32 noundef %193) #7, !dbg !3193
  %198 = call ptr @BtlChar_GetObj(ptr noundef %197) #7, !dbg !3194
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 2624, !dbg !3195
  %200 = load i32, ptr %199, align 4, !dbg !3196
  %201 = and i32 %200, -3, !dbg !3197
  store i32 %201, ptr %199, align 4, !dbg !3198
  br label %202, !dbg !3194

202:                                              ; preds = %192, %196
  %203 = add nuw nsw i32 %193, 1, !dbg !3199
    #dbg_value(i32 %203, !2936, !DIExpression(), !2968)
  %204 = call i32 @BtlChar_GetCount() #7, !dbg !3165
  %205 = icmp slt i32 %203, %204, !dbg !3200
  br i1 %205, label %192, label %189, !dbg !3201, !llvm.loop !3202

206:                                              ; preds = %189, %223
  %207 = phi i32 [ %224, %223 ], [ 0, %189 ]
    #dbg_value(i32 %207, !2936, !DIExpression(), !2968)
  %208 = call ptr @BtlChar_Get(i32 noundef %207) #7, !dbg !3205
  %209 = addrspacecast ptr %208 to ptr addrspace(271), !dbg !3206
    #dbg_value(ptr addrspace(271) %209, !2938, !DIExpression(), !2968)
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 12, !dbg !3207
  %211 = load i32, ptr addrspace(271) %210, align 4, !dbg !3207
  %212 = call i32 @Port_AssistQteLeader(i32 noundef %211) #7, !dbg !3208
    #dbg_value(i32 %212, !2959, !DIExpression(), !3209)
  %213 = icmp sgt i32 %212, -1, !dbg !3210
  br i1 %213, label %214, label %223, !dbg !3211

214:                                              ; preds = %206
  %215 = call ptr @BtlChar_Get(i32 noundef %212) #7, !dbg !3212
    #dbg_value(ptr %215, !2961, !DIExpression(), !3213)
  %216 = call i32 @BtlChar_TestFlag(ptr noundef %215, i32 noundef 11) #7, !dbg !3214
  %217 = icmp eq i32 %216, 0, !dbg !3215
  br i1 %217, label %223, label %218, !dbg !3216

218:                                              ; preds = %214
  %219 = call ptr @BtlChar_GetObj(ptr noundef %208) #7, !dbg !3217
  %220 = getelementptr inbounds nuw i8, ptr %219, i64 2624, !dbg !3218
  %221 = load i32, ptr %220, align 4, !dbg !3219
  %222 = and i32 %221, -3, !dbg !3220
  store i32 %222, ptr %220, align 4, !dbg !3221
  br label %223, !dbg !3217

223:                                              ; preds = %206, %214, %218
  %224 = add nuw nsw i32 %207, 1, !dbg !3222
    #dbg_value(i32 %224, !2936, !DIExpression(), !2968)
  %225 = call i32 @BtlChar_GetCount() #7, !dbg !3186
  %226 = icmp slt i32 %224, %225, !dbg !3223
  br i1 %226, label %206, label %227, !dbg !3224, !llvm.loop !3225

227:                                              ; preds = %223, %189
  ret void, !dbg !3228
}

; Function Attrs: noimplicitfloat
declare !dbg !3229 dso_local i32 @Port_AboutPlayer(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3230 dso_local i32 @Port_TeamShotVisibility(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3231 dso_local i32 @Port_FusionPresentationPartner(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3232 dso_local i32 @Port_StorySceneActorShown(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3233 dso_local i32 @Port_StoryHiddenAttackHelper(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3234 dso_local i32 @Port_AssistQteLeader(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_ClearObjFlag2() local_unnamed_addr #0 !dbg !3235 {
    #dbg_value(i32 0, !3237, !DIExpression(), !3238)
  %1 = tail call i32 @BtlChar_GetCount() #7, !dbg !3239
  %2 = icmp sgt i32 %1, 0, !dbg !3241
  br i1 %2, label %3, label %13, !dbg !3242

3:                                                ; preds = %0, %3
  %4 = phi i32 [ %10, %3 ], [ 0, %0 ]
    #dbg_value(i32 %4, !3237, !DIExpression(), !3238)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #7, !dbg !3243
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %5) #7, !dbg !3245
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 2624, !dbg !3246
  %8 = load i32, ptr %7, align 4, !dbg !3247
  %9 = and i32 %8, -3, !dbg !3248
  store i32 %9, ptr %7, align 4, !dbg !3249
  %10 = add nuw nsw i32 %4, 1, !dbg !3250
    #dbg_value(i32 %10, !3237, !DIExpression(), !3238)
  %11 = tail call i32 @BtlChar_GetCount() #7, !dbg !3239
  %12 = icmp slt i32 %10, %11, !dbg !3251
  br i1 %12, label %3, label %13, !dbg !3252, !llvm.loop !3253

13:                                               ; preds = %3, %0
  ret void, !dbg !3256
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_UpdateCollision() local_unnamed_addr #0 !dbg !3257 {
    #dbg_value(i32 1, !3260, !DIExpression(), !3261)
    #dbg_value(i32 0, !3259, !DIExpression(), !3261)
  %1 = tail call i32 @BtlChar_GetCount() #7, !dbg !3262
  %2 = icmp sgt i32 %1, 0, !dbg !3264
  br i1 %2, label %3, label %18, !dbg !3265

3:                                                ; preds = %0, %11
  %4 = phi i32 [ %12, %11 ], [ 0, %0 ]
    #dbg_value(i32 %4, !3259, !DIExpression(), !3261)
  %5 = tail call i32 @Port_FusionConsumedActor(i32 noundef %4) #7, !dbg !3266
  %6 = icmp eq i32 %5, 0, !dbg !3270
  br i1 %6, label %7, label %11, !dbg !3271

7:                                                ; preds = %3
  %8 = tail call ptr @BtlChar_Get(i32 noundef %4) #7, !dbg !3272
  %9 = tail call i32 @BtlChar_IsFrozen(ptr noundef %8) #7, !dbg !3274
  %10 = icmp eq i32 %9, 0, !dbg !3275
  br i1 %10, label %11, label %15, !dbg !3276

11:                                               ; preds = %7, %3
  %12 = add nuw nsw i32 %4, 1, !dbg !3277
    #dbg_value(i32 %12, !3259, !DIExpression(), !3261)
  %13 = tail call i32 @BtlChar_GetCount() #7, !dbg !3262
  %14 = icmp slt i32 %12, %13, !dbg !3278
  br i1 %14, label %3, label %18, !dbg !3279, !llvm.loop !3280

15:                                               ; preds = %7
    #dbg_value(i32 0, !3260, !DIExpression(), !3261)
  tail call fastcc void @st_rush_collision_audit(i32 noundef 0) #9, !dbg !3283
    #dbg_value(i32 0, !3259, !DIExpression(), !3261)
  %16 = tail call i32 @BtlChar_GetCount() #7, !dbg !3284
  %17 = icmp sgt i32 %16, 0, !dbg !3288
  br i1 %17, label %19, label %25, !dbg !3289

18:                                               ; preds = %11, %0
    #dbg_value(i32 0, !3260, !DIExpression(), !3261)
  tail call fastcc void @st_rush_collision_audit(i32 noundef 1) #9, !dbg !3283
  tail call void @BtlBodyHit_Update() #7, !dbg !3290
  tail call void @BtlColl_Update() #7, !dbg !3292
  br label %25, !dbg !3293

19:                                               ; preds = %15, %19
  %20 = phi i32 [ %22, %19 ], [ 0, %15 ]
    #dbg_value(i32 %20, !3259, !DIExpression(), !3261)
  %21 = tail call ptr @BtlChar_Get(i32 noundef %20) #7, !dbg !3294
  tail call void @BtlColl_UpdateFrozen(ptr noundef %21) #7, !dbg !3296
  %22 = add nuw nsw i32 %20, 1, !dbg !3297
    #dbg_value(i32 %22, !3259, !DIExpression(), !3261)
  %23 = tail call i32 @BtlChar_GetCount() #7, !dbg !3284
  %24 = icmp slt i32 %22, %23, !dbg !3298
  br i1 %24, label %19, label %25, !dbg !3299, !llvm.loop !3300

25:                                               ; preds = %19, %15, %18
  ret void, !dbg !3303
}

; Function Attrs: noimplicitfloat
declare !dbg !3304 dso_local i32 @Port_FusionConsumedActor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3305 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @st_rush_collision_audit(i32 noundef range(i32 0, 2) %0) unnamed_addr #0 !dbg !697 {
    #dbg_value(i32 %0, !701, !DIExpression(), !3306)
    #dbg_value(i32 0, !705, !DIExpression(), !3306)
  %2 = tail call i32 @Port_StoryActive() #7, !dbg !3307
  %3 = icmp eq i32 %2, 0, !dbg !3309
  br i1 %3, label %4, label %5, !dbg !3310

4:                                                ; preds = %1
  store i32 0, ptr @st_rush_collision_audit.reports, align 4, !dbg !3311
  store i32 0, ptr @st_rush_collision_audit.ticks, align 4, !dbg !3313
  br label %75, !dbg !3314

5:                                                ; preds = %1
  %6 = load i32, ptr @st_rush_collision_audit.reports, align 4, !dbg !3315
  %7 = icmp sgt i32 %6, 47, !dbg !3317
  br i1 %7, label %75, label %8, !dbg !3318

8:                                                ; preds = %5
    #dbg_value(i32 0, !702, !DIExpression(), !3306)
    #dbg_value(i32 0, !705, !DIExpression(), !3306)
  %9 = tail call i32 @BtlChar_GetCount() #7, !dbg !3319
  %10 = icmp sgt i32 %9, 0, !dbg !3320
  br i1 %10, label %11, label %75, !dbg !3321

11:                                               ; preds = %8, %71
  %12 = phi i32 [ %72, %71 ], [ 0, %8 ]
    #dbg_value(i32 %12, !702, !DIExpression(), !3306)
    #dbg_value(i32 0, !703, !DIExpression(), !3306)
    #dbg_value(i32 0, !705, !DIExpression(), !3306)
  %13 = tail call i32 @BtlChar_GetCount() #7, !dbg !3322
  %14 = icmp sgt i32 %13, 0, !dbg !3323
  br i1 %14, label %15, label %71, !dbg !3324

15:                                               ; preds = %11, %67
  %16 = phi i32 [ %68, %67 ], [ 0, %11 ]
    #dbg_value(i32 %16, !703, !DIExpression(), !3306)
  %17 = tail call i32 @Port_StoryAuthoredVictim(i32 noundef %12, i32 noundef %16, i32 noundef 3) #7, !dbg !3325
  %18 = icmp eq i32 %17, 0, !dbg !3327
  br i1 %18, label %67, label %19, !dbg !3328

19:                                               ; preds = %15
  %20 = load i32, ptr @st_rush_collision_audit.ticks, align 4, !dbg !3329
  %21 = add nsw i32 %20, 1, !dbg !3331
  store i32 %21, ptr @st_rush_collision_audit.ticks, align 4, !dbg !3332
  %22 = srem i32 %21, 15, !dbg !3333
  %23 = icmp eq i32 %22, 0, !dbg !3334
  br i1 %23, label %24, label %75, !dbg !3335

24:                                               ; preds = %19
  %25 = load i32, ptr @st_rush_collision_audit.reports, align 4, !dbg !3336
  %26 = add nsw i32 %25, 1, !dbg !3337
  store i32 %26, ptr @st_rush_collision_audit.reports, align 4, !dbg !3338
  %27 = tail call ptr @BtlChar_Get(i32 noundef %12) #7, !dbg !3339
    #dbg_value(ptr addrspace(271) poison, !706, !DIExpression(), !3340)
  %28 = tail call ptr @BtlChar_Get(i32 noundef %16) #7, !dbg !3341
    #dbg_value(ptr addrspace(271) poison, !710, !DIExpression(), !3340)
  %29 = tail call ptr @BtlMember_GetActive(ptr noundef %28) #7, !dbg !3342
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !3343
    #dbg_value(ptr addrspace(271) %30, !711, !DIExpression(), !3340)
    #dbg_value(i32 0, !704, !DIExpression(), !3306)
    #dbg_value(i32 0, !705, !DIExpression(), !3306)
  %31 = tail call i32 @BtlChar_GetCount() #7, !dbg !3344
  %32 = icmp sgt i32 %31, 0, !dbg !3346
  br i1 %32, label %33, label %47, !dbg !3347

33:                                               ; preds = %24, %33
  %34 = phi i32 [ %42, %33 ], [ 0, %24 ]
  %35 = phi i32 [ %41, %33 ], [ 0, %24 ]
    #dbg_value(i32 %34, !704, !DIExpression(), !3306)
    #dbg_value(i32 %35, !705, !DIExpression(), !3306)
  %36 = tail call ptr @BtlChar_Get(i32 noundef %34) #7, !dbg !3348
  %37 = tail call i32 @BtlChar_IsFrozen(ptr noundef %36) #7, !dbg !3350
  %38 = icmp eq i32 %37, 0, !dbg !3351
  %39 = shl nuw nsw i32 1, %34, !dbg !3352
  %40 = select i1 %38, i32 0, i32 %39, !dbg !3352
  %41 = or i32 %40, %35, !dbg !3352
    #dbg_value(i32 %41, !705, !DIExpression(), !3306)
  %42 = add nuw nsw i32 %34, 1, !dbg !3353
    #dbg_value(i32 %42, !704, !DIExpression(), !3306)
  %43 = tail call i32 @BtlChar_GetCount() #7, !dbg !3344
  %44 = icmp slt i32 %42, %43, !dbg !3354
  %45 = icmp samesign ult i32 %34, 15, !dbg !3355
  %46 = select i1 %44, i1 %45, i1 false, !dbg !3355
  br i1 %46, label %33, label %47, !dbg !3356, !llvm.loop !3357

47:                                               ; preds = %33, %24
  %48 = phi i32 [ 0, %24 ], [ %41, %33 ], !dbg !3306
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef %28, i32 noundef 70) #7, !dbg !3360
    #dbg_value(i32 %49, !712, !DIExpression(), !3361)
  %50 = tail call i32 @BtlChar_TestFlag(ptr noundef %28, i32 noundef 66) #7, !dbg !3362
    #dbg_value(i32 %50, !714, !DIExpression(), !3361)
  %51 = tail call i32 @BtlChar_TestFlag(ptr noundef %27, i32 noundef 63) #7, !dbg !3363
    #dbg_value(i32 %51, !715, !DIExpression(), !3361)
  %52 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %27) #7, !dbg !3364
    #dbg_value(i32 %52, !716, !DIExpression(), !3361)
  %53 = tail call i32 @BtlChar_TestFlag(ptr noundef %27, i32 noundef 73) #7, !dbg !3365
    #dbg_value(i32 %53, !717, !DIExpression(), !3361)
    #dbg_value(i32 %48, !718, !DIExpression(), !3361)
    #dbg_value(i32 %0, !719, !DIExpression(), !3361)
  %54 = icmp eq ptr addrspace(271) %30, null, !dbg !3366
  br i1 %54, label %60, label %55, !dbg !3367

55:                                               ; preds = %47
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 96, !dbg !3368
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !3368
    #dbg_value(i32 %57, !720, !DIExpression(), !3361)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !3369
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !3369
  br label %60, !dbg !3370

60:                                               ; preds = %47, %55
  %61 = phi i32 [ %57, %55 ], [ -1, %47 ]
  %62 = phi i32 [ %59, %55 ], [ -1, %47 ], !dbg !3371
    #dbg_value(i32 %62, !721, !DIExpression(), !3361)
  %63 = tail call i32 @BtlAct_GetCurrent(ptr noundef %28) #7, !dbg !3372
    #dbg_value(i32 %63, !722, !DIExpression(), !3361)
  %64 = tail call i32 @BtlAct_GetCurrent(ptr noundef %27) #7, !dbg !3373
    #dbg_value(i32 %64, !723, !DIExpression(), !3361)
    #dbg_value(i32 %16, !724, !DIExpression(), !3361)
    #dbg_value(i32 %12, !725, !DIExpression(), !3361)
    #dbg_value(ptr @.str.19, !726, !DIExpression(), !3361)
  %65 = tail call ptr @__acrt_iob_func(i32 noundef 2) #7, !dbg !3374
    #dbg_value(ptr %65, !727, !DIExpression(), !3361)
  %66 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %65, ptr noundef nonnull @.str.19, i32 noundef %12, i32 noundef %16, i32 noundef %64, i32 noundef %63, i32 noundef %62, i32 noundef %61, i32 noundef %0, i32 noundef %48, i32 noundef %53, i32 noundef %52, i32 noundef %51, i32 noundef %50, i32 noundef %49) #7, !dbg !3375
    #dbg_value(i32 %48, !705, !DIExpression(), !3306)
  br label %75

67:                                               ; preds = %15
  %68 = add nuw nsw i32 %16, 1, !dbg !3376
    #dbg_value(i32 %68, !703, !DIExpression(), !3306)
    #dbg_value(i32 0, !705, !DIExpression(), !3306)
  %69 = tail call i32 @BtlChar_GetCount() #7, !dbg !3322
  %70 = icmp slt i32 %68, %69, !dbg !3377
  br i1 %70, label %15, label %71, !dbg !3378, !llvm.loop !3379

71:                                               ; preds = %67, %11
  %72 = add nuw nsw i32 %12, 1, !dbg !3382
    #dbg_value(i32 %72, !702, !DIExpression(), !3306)
    #dbg_value(i32 0, !705, !DIExpression(), !3306)
  %73 = tail call i32 @BtlChar_GetCount() #7, !dbg !3319
  %74 = icmp slt i32 %72, %73, !dbg !3383
  br i1 %74, label %11, label %75, !dbg !3384, !llvm.loop !3385

75:                                               ; preds = %71, %8, %60, %19, %5, %4
  ret void, !dbg !3388
}

; Function Attrs: noimplicitfloat
declare !dbg !3389 dso_local void @BtlBodyHit_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3390 dso_local void @BtlColl_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3391 dso_local void @BtlColl_UpdateFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_RaiseEvents(ptr noundef %0) local_unnamed_addr #0 !dbg !3392 {
    #dbg_value(ptr %0, !3394, !DIExpression(), !3402)
  %2 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #7, !dbg !3403
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3404
    #dbg_value(ptr addrspace(271) %3, !3395, !DIExpression(), !3402)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !3405
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !3405
  %6 = load i32, ptr addrspace(271) %3, align 4, !dbg !3406
  %7 = sub nsw i32 %5, %6, !dbg !3407
    #dbg_value(i32 %7, !3396, !DIExpression(), !3402)
  %8 = icmp sgt i32 %7, 69999, !dbg !3408
  br i1 %8, label %21, label %9, !dbg !3410

9:                                                ; preds = %1
  %10 = icmp sgt i32 %7, 59999, !dbg !3411
  br i1 %10, label %21, label %11, !dbg !3413

11:                                               ; preds = %9
  %12 = icmp sgt i32 %7, 49999, !dbg !3414
  br i1 %12, label %21, label %13, !dbg !3416

13:                                               ; preds = %11
  %14 = icmp sgt i32 %7, 39999, !dbg !3417
  br i1 %14, label %21, label %15, !dbg !3419

15:                                               ; preds = %13
  %16 = icmp sgt i32 %7, 29999, !dbg !3420
  br i1 %16, label %21, label %17, !dbg !3422

17:                                               ; preds = %15
  %18 = icmp sgt i32 %7, 19999, !dbg !3423
  br i1 %18, label %21, label %19, !dbg !3425

19:                                               ; preds = %17
  %20 = icmp sgt i32 %7, 9999, !dbg !3426
  br i1 %20, label %21, label %24, !dbg !3428

21:                                               ; preds = %19, %17, %15, %13, %11, %9, %1
  %22 = phi i32 [ 28, %1 ], [ 26, %11 ], [ 24, %15 ], [ 23, %17 ], [ 25, %13 ], [ 27, %9 ], [ 22, %19 ]
  %23 = load i32, ptr %0, align 8, !dbg !3429
  tail call void @BtlEvent_Raise(i32 noundef %23, i32 noundef %22) #7, !dbg !3429
  br label %24, !dbg !3430

24:                                               ; preds = %21, %19
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !3430
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3430
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !3432
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !3432
  %29 = icmp eq i32 %26, %28, !dbg !3433
  br i1 %29, label %30, label %32, !dbg !3434

30:                                               ; preds = %24
  %31 = load i32, ptr %0, align 8, !dbg !3435
  tail call void @BtlEvent_Raise(i32 noundef %31, i32 noundef 29) #7, !dbg !3437
  br label %32, !dbg !3438

32:                                               ; preds = %30, %24
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !3439
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !3439
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !3441
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !3441
  %37 = icmp eq i32 %34, %36, !dbg !3442
  br i1 %37, label %38, label %40, !dbg !3443

38:                                               ; preds = %32
  %39 = load i32, ptr %0, align 8, !dbg !3444
  tail call void @BtlEvent_Raise(i32 noundef %39, i32 noundef 30) #7, !dbg !3446
  br label %40, !dbg !3447

40:                                               ; preds = %38, %32
  %41 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 6) #7, !dbg !3448
  %42 = icmp eq i32 %41, 0, !dbg !3450
  br i1 %42, label %45, label %43, !dbg !3451

43:                                               ; preds = %40
  %44 = load i32, ptr %0, align 8, !dbg !3452
  tail call void @BtlEvent_Raise(i32 noundef %44, i32 noundef 31) #7, !dbg !3454
  br label %45, !dbg !3455

45:                                               ; preds = %43, %40
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3456
  %47 = load i32, ptr %46, align 4, !dbg !3456
  %48 = tail call i32 @BtlCharApi_EnteredTechnique(i32 noundef %47) #7, !dbg !3458
  %49 = icmp eq i32 %48, 0, !dbg !3459
  br i1 %49, label %57, label %50, !dbg !3460

50:                                               ; preds = %45
  %51 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef nonnull %0) #7, !dbg !3461
  %52 = add i32 %51, -2, !dbg !3463
  %53 = icmp ult i32 %52, 3, !dbg !3463
  br i1 %53, label %54, label %57, !dbg !3463

54:                                               ; preds = %50
  %55 = add nuw nsw i32 %51, 36, !dbg !3463
  %56 = load i32, ptr %0, align 8, !dbg !3464
  tail call void @BtlEvent_Raise(i32 noundef %56, i32 noundef %55) #7, !dbg !3464
  br label %57, !dbg !3466

57:                                               ; preds = %50, %54, %45
  %58 = load i32, ptr %46, align 4, !dbg !3466
  %59 = tail call i32 @BtlCharApi_IsSkillStart(i32 noundef %58) #7, !dbg !3468
  %60 = icmp eq i32 %59, 0, !dbg !3469
  br i1 %60, label %67, label %61, !dbg !3470

61:                                               ; preds = %57
  %62 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef nonnull %0) #7, !dbg !3471
  switch i32 %62, label %67 [
    i32 0, label %64
    i32 1, label %63
  ], !dbg !3473

63:                                               ; preds = %61
  br label %64, !dbg !3474

64:                                               ; preds = %61, %63
  %65 = phi i32 [ 37, %63 ], [ 36, %61 ]
  %66 = load i32, ptr %0, align 8, !dbg !3476
  tail call void @BtlEvent_Raise(i32 noundef %66, i32 noundef %65) #7, !dbg !3476
  br label %67, !dbg !3477

67:                                               ; preds = %64, %61, %57
  %68 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 8) #7, !dbg !3477
  %69 = icmp eq i32 %68, 0, !dbg !3479
  br i1 %69, label %84, label %70, !dbg !3480

70:                                               ; preds = %67
  %71 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #7, !dbg !3481
  switch i32 %71, label %84 [
    i32 304, label %81
    i32 305, label %81
    i32 306, label %81
    i32 137, label %72
    i32 138, label %72
    i32 139, label %72
    i32 140, label %72
    i32 65, label %73
    i32 66, label %74
    i32 25, label %75
    i32 250, label %79
    i32 252, label %79
    i32 67, label %80
  ], !dbg !3483

72:                                               ; preds = %70, %70, %70, %70
  br label %81, !dbg !3484

73:                                               ; preds = %70
  br label %81, !dbg !3486

74:                                               ; preds = %70
  br label %81, !dbg !3487

75:                                               ; preds = %70
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !3488
  %77 = load i32, ptr %76, align 8, !dbg !3488
  %78 = icmp sgt i32 %77, 0, !dbg !3490
  br i1 %78, label %81, label %84, !dbg !3491

79:                                               ; preds = %70, %70
  br label %81, !dbg !3492

80:                                               ; preds = %70
  br label %81, !dbg !3493

81:                                               ; preds = %75, %70, %70, %70, %80, %79, %74, %73, %72
  %82 = phi i32 [ 20, %70 ], [ 66, %72 ], [ 68, %73 ], [ 69, %74 ], [ 21, %79 ], [ 33, %80 ], [ 20, %70 ], [ 20, %70 ], [ 49, %75 ]
  %83 = load i32, ptr %0, align 8, !dbg !3494
  tail call void @BtlEvent_Raise(i32 noundef %83, i32 noundef %82) #7, !dbg !3494
  br label %84, !dbg !3495

84:                                               ; preds = %81, %70, %75, %67
  %85 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 91) #7, !dbg !3495
  %86 = icmp eq i32 %85, 0, !dbg !3497
  br i1 %86, label %129, label %87, !dbg !3498

87:                                               ; preds = %84
  %88 = tail call i32 @BtlAtk_GetId(ptr noundef nonnull %0) #7, !dbg !3499
    #dbg_value(i32 %88, !3397, !DIExpression(), !3402)
  switch i32 %88, label %118 [
    i32 0, label %89
    i32 1, label %89
    i32 2, label %89
    i32 3, label %89
    i32 4, label %89
    i32 5, label %89
    i32 6, label %89
    i32 7, label %89
    i32 8, label %89
    i32 9, label %89
    i32 10, label %89
    i32 103, label %91
    i32 104, label %91
    i32 105, label %91
    i32 106, label %91
    i32 107, label %91
    i32 62, label %93
    i32 63, label %93
    i32 64, label %93
    i32 65, label %93
    i32 66, label %93
    i32 67, label %99
    i32 68, label %99
    i32 69, label %99
    i32 70, label %99
    i32 85, label %105
    i32 35, label %107
    i32 37, label %107
    i32 39, label %107
    i32 41, label %109
    i32 43, label %109
    i32 45, label %109
    i32 138, label %111
    i32 83, label %113
    i32 16, label %115
    i32 82, label %115
    i32 88, label %115
    i32 96, label %115
    i32 101, label %115
    i32 111, label %115
    i32 114, label %115
    i32 116, label %115
    i32 123, label %115
    i32 125, label %115
    i32 144, label %115
    i32 146, label %115
    i32 117, label %117
    i32 118, label %117
    i32 119, label %117
    i32 120, label %117
  ], !dbg !3501

89:                                               ; preds = %87, %87, %87, %87, %87, %87, %87, %87, %87, %87, %87
  %90 = load i32, ptr %0, align 8, !dbg !3502
  tail call void @BtlEvent_Raise(i32 noundef %90, i32 noundef 61) #7, !dbg !3504
  br label %118, !dbg !3505

91:                                               ; preds = %87, %87, %87, %87, %87
  %92 = load i32, ptr %0, align 8, !dbg !3506
  tail call void @BtlEvent_Raise(i32 noundef %92, i32 noundef 52) #7, !dbg !3507
  br label %118, !dbg !3508

93:                                               ; preds = %87, %87, %87, %87, %87
  %94 = load i32, ptr %0, align 8, !dbg !3509
  tail call void @BtlEvent_Raise(i32 noundef %94, i32 noundef 62) #7, !dbg !3510
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 32) #7, !dbg !3511
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 3440, !dbg !3512
  %96 = load i32, ptr %95, align 8, !dbg !3512
  %97 = icmp sgt i32 %96, 0, !dbg !3514
  br i1 %97, label %98, label %118, !dbg !3515

98:                                               ; preds = %93
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 1048576) #7, !dbg !3516
  br label %118, !dbg !3518

99:                                               ; preds = %87, %87, %87, %87
  %100 = load i32, ptr %0, align 8, !dbg !3519
  tail call void @BtlEvent_Raise(i32 noundef %100, i32 noundef 50) #7, !dbg !3520
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 32) #7, !dbg !3521
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !3522
  %102 = load i32, ptr %101, align 8, !dbg !3522
  %103 = icmp sgt i32 %102, 0, !dbg !3524
  br i1 %103, label %104, label %118, !dbg !3525

104:                                              ; preds = %99
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 1048576) #7, !dbg !3526
  br label %118, !dbg !3528

105:                                              ; preds = %87
  %106 = load i32, ptr %0, align 8, !dbg !3529
  tail call void @BtlEvent_Raise(i32 noundef %106, i32 noundef 51) #7, !dbg !3530
  br label %129, !dbg !3531

107:                                              ; preds = %87, %87, %87
  %108 = load i32, ptr %0, align 8, !dbg !3532
  tail call void @BtlEvent_Raise(i32 noundef %108, i32 noundef 64) #7, !dbg !3533
  br label %118, !dbg !3534

109:                                              ; preds = %87, %87, %87
  %110 = load i32, ptr %0, align 8, !dbg !3535
  tail call void @BtlEvent_Raise(i32 noundef %110, i32 noundef 86) #7, !dbg !3536
  br label %118, !dbg !3537

111:                                              ; preds = %87
  %112 = load i32, ptr %0, align 8, !dbg !3538
  tail call void @BtlEvent_Raise(i32 noundef %112, i32 noundef 63) #7, !dbg !3539
  br label %129, !dbg !3540

113:                                              ; preds = %87
  %114 = load i32, ptr %0, align 8, !dbg !3541
  tail call void @BtlEvent_Raise(i32 noundef %114, i32 noundef 75) #7, !dbg !3542
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 524288) #7, !dbg !3543
  br label %129, !dbg !3544

115:                                              ; preds = %87, %87, %87, %87, %87, %87, %87, %87, %87, %87, %87, %87
  %116 = load i32, ptr %0, align 8, !dbg !3545
  tail call void @BtlEvent_Raise(i32 noundef %116, i32 noundef 75) #7, !dbg !3546
  br label %118, !dbg !3547

117:                                              ; preds = %87, %87, %87, %87
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 33554432) #7, !dbg !3548
  br label %118, !dbg !3549

118:                                              ; preds = %99, %104, %93, %98, %87, %117, %115, %109, %107, %91, %89
  switch i32 %88, label %129 [
    i32 29, label %119
    i32 62, label %119
    i32 103, label %119
    i32 30, label %121
    i32 63, label %121
    i32 104, label %121
    i32 31, label %123
    i32 64, label %123
    i32 105, label %123
    i32 32, label %125
    i32 65, label %125
    i32 106, label %125
    i32 33, label %127
    i32 66, label %127
    i32 107, label %127
  ], !dbg !3550

119:                                              ; preds = %118, %118, %118
  %120 = load i32, ptr %0, align 8, !dbg !3551
  tail call void @BtlEvent_Raise(i32 noundef %120, i32 noundef 55) #7, !dbg !3553
  br label %129, !dbg !3554

121:                                              ; preds = %118, %118, %118
  %122 = load i32, ptr %0, align 8, !dbg !3555
  tail call void @BtlEvent_Raise(i32 noundef %122, i32 noundef 56) #7, !dbg !3556
  br label %129, !dbg !3557

123:                                              ; preds = %118, %118, %118
  %124 = load i32, ptr %0, align 8, !dbg !3558
  tail call void @BtlEvent_Raise(i32 noundef %124, i32 noundef 57) #7, !dbg !3559
  br label %129, !dbg !3560

125:                                              ; preds = %118, %118, %118
  %126 = load i32, ptr %0, align 8, !dbg !3561
  tail call void @BtlEvent_Raise(i32 noundef %126, i32 noundef 58) #7, !dbg !3562
  br label %129, !dbg !3563

127:                                              ; preds = %118, %118, %118
  %128 = load i32, ptr %0, align 8, !dbg !3564
  tail call void @BtlEvent_Raise(i32 noundef %128, i32 noundef 59) #7, !dbg !3565
  br label %129, !dbg !3566

129:                                              ; preds = %105, %111, %113, %119, %121, %123, %125, %127, %118, %84
  %130 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 112) #7, !dbg !3567
  %131 = icmp eq i32 %130, 0, !dbg !3569
  br i1 %131, label %134, label %132, !dbg !3570

132:                                              ; preds = %129
  %133 = load i32, ptr %0, align 8, !dbg !3571
  tail call void @BtlEvent_Raise(i32 noundef %133, i32 noundef 67) #7, !dbg !3573
  br label %134, !dbg !3574

134:                                              ; preds = %132, %129
  %135 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 190) #7, !dbg !3575
  %136 = icmp eq i32 %135, 0, !dbg !3577
  br i1 %136, label %139, label %137, !dbg !3578

137:                                              ; preds = %134
  %138 = load i32, ptr %0, align 8, !dbg !3579
  tail call void @BtlEvent_Raise(i32 noundef %138, i32 noundef 35) #7, !dbg !3581
  br label %139, !dbg !3582

139:                                              ; preds = %137, %134
  %140 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 191) #7, !dbg !3583
  %141 = icmp eq i32 %140, 0, !dbg !3585
  br i1 %141, label %144, label %142, !dbg !3586

142:                                              ; preds = %139
  %143 = load i32, ptr %0, align 8, !dbg !3587
  tail call void @BtlEvent_Raise(i32 noundef %143, i32 noundef 71) #7, !dbg !3589
  br label %144, !dbg !3590

144:                                              ; preds = %142, %139
  %145 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 193) #7, !dbg !3591
  %146 = icmp eq i32 %145, 0, !dbg !3593
  br i1 %146, label %149, label %147, !dbg !3594

147:                                              ; preds = %144
  %148 = load i32, ptr %0, align 8, !dbg !3595
  tail call void @BtlEvent_Raise(i32 noundef %148, i32 noundef 70) #7, !dbg !3597
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 8388608) #7, !dbg !3598
  br label %149, !dbg !3599

149:                                              ; preds = %147, %144
  %150 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 108) #7, !dbg !3600
  %151 = icmp eq i32 %150, 0, !dbg !3602
  br i1 %151, label %154, label %152, !dbg !3603

152:                                              ; preds = %149
  %153 = load i32, ptr %0, align 8, !dbg !3604
  tail call void @BtlEvent_Raise(i32 noundef %153, i32 noundef 87) #7, !dbg !3606
  br label %154, !dbg !3607

154:                                              ; preds = %152, %149
  %155 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 3) #7, !dbg !3608
  %156 = icmp eq i32 %155, 0, !dbg !3609
  br i1 %156, label %192, label %157, !dbg !3610

157:                                              ; preds = %154
  %158 = tail call ptr @BattleResult_GetPtr() #7, !dbg !3611
  %159 = addrspacecast ptr %158 to ptr addrspace(271), !dbg !3612
    #dbg_value(ptr addrspace(271) %159, !3398, !DIExpression(), !3613)
  %160 = tail call i32 @BtlOpp_GetPlayer(ptr noundef nonnull %0) #7, !dbg !3614
    #dbg_value(i32 %160, !3401, !DIExpression(), !3613)
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 28, !dbg !3615
  %162 = getelementptr inbounds i32, ptr addrspace(271) %161, i32 %160, !dbg !3617
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !3617
  %164 = getelementptr inbounds nuw i8, ptr %0, i64 3392, !dbg !3618
  %165 = load i32, ptr %164, align 8, !dbg !3618
  %166 = icmp slt i32 %163, %165, !dbg !3619
  br i1 %166, label %167, label %168, !dbg !3620

167:                                              ; preds = %157
  store i32 %165, ptr addrspace(271) %162, align 4, !dbg !3621
  br label %168, !dbg !3623

168:                                              ; preds = %167, %157
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 36, !dbg !3624
  %170 = getelementptr inbounds i32, ptr addrspace(271) %169, i32 %160, !dbg !3626
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !3626
  %172 = getelementptr inbounds nuw i8, ptr %0, i64 3396, !dbg !3627
  %173 = load i32, ptr %172, align 4, !dbg !3627
  %174 = icmp slt i32 %171, %173, !dbg !3628
  br i1 %174, label %175, label %176, !dbg !3629

175:                                              ; preds = %168
  store i32 %173, ptr addrspace(271) %170, align 4, !dbg !3630
  br label %176, !dbg !3632

176:                                              ; preds = %175, %168
  %177 = tail call float @BtlMember_GetTeamHealthRatio(ptr noundef nonnull %0) #7, !dbg !3633
  %178 = fmul float %177, 1.000000e+02, !dbg !3634
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 44, !dbg !3635
  %180 = load i32, ptr %0, align 8, !dbg !3636
  %181 = getelementptr inbounds float, ptr addrspace(271) %179, i32 %180, !dbg !3637
  store float %178, ptr addrspace(271) %181, align 4, !dbg !3638
  %182 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #7, !dbg !3639
  %183 = load i32, ptr %182, align 4, !dbg !3641
  %184 = icmp eq i32 %183, 1, !dbg !3642
  br i1 %184, label %185, label %192, !dbg !3643

185:                                              ; preds = %176
  %186 = tail call i32 @BtlOpp_GetPlayer(ptr noundef nonnull %0) #7, !dbg !3644
  %187 = tail call ptr @BtlChar_Get(i32 noundef %186) #7, !dbg !3647
  %188 = tail call i32 @BtlMember_CountAlive(ptr noundef %187) #7, !dbg !3648
  %189 = icmp slt i32 %188, 1, !dbg !3649
  br i1 %189, label %190, label %192, !dbg !3650

190:                                              ; preds = %185
  %191 = load i32, ptr %0, align 8, !dbg !3651
  tail call void @BtlEvent_Raise(i32 noundef %191, i32 noundef 84) #7, !dbg !3653
  br label %192, !dbg !3654

192:                                              ; preds = %176, %190, %185, %154
  %193 = tail call i32 @BtlInput_IsPressed(ptr noundef nonnull %0, i32 noundef 8192) #7, !dbg !3655
  %194 = icmp eq i32 %193, 0, !dbg !3657
  br i1 %194, label %201, label %195, !dbg !3658

195:                                              ; preds = %192
  %196 = load i32, ptr %0, align 8, !dbg !3659
  %197 = tail call i32 @BtlCtrl_CanAct(i32 noundef %196) #7, !dbg !3660
  %198 = icmp eq i32 %197, 0, !dbg !3661
  br i1 %198, label %201, label %199, !dbg !3662

199:                                              ; preds = %195
  %200 = load i32, ptr %0, align 8, !dbg !3663
  tail call void @BtlEvent_Raise(i32 noundef %200, i32 noundef 80) #7, !dbg !3665
  br label %201, !dbg !3666

201:                                              ; preds = %199, %195, %192
  %202 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 7) #7, !dbg !3667
  %203 = icmp eq i32 %202, 0, !dbg !3669
  br i1 %203, label %206, label %204, !dbg !3670

204:                                              ; preds = %201
  %205 = load i32, ptr %0, align 8, !dbg !3671
  tail call void @BtlEvent_Raise(i32 noundef %205, i32 noundef 73) #7, !dbg !3673
  br label %206, !dbg !3674

206:                                              ; preds = %204, %201
  %207 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 132) #7, !dbg !3675
  %208 = icmp eq i32 %207, 0, !dbg !3677
  br i1 %208, label %210, label %209, !dbg !3678

209:                                              ; preds = %206
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 67108864) #7, !dbg !3679
  br label %210, !dbg !3681

210:                                              ; preds = %209, %206
  %211 = tail call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 164) #7, !dbg !3682
  %212 = icmp eq i32 %211, 0, !dbg !3684
  br i1 %212, label %214, label %213, !dbg !3685

213:                                              ; preds = %210
  tail call void @BtlChar_SetFrameBits(ptr noundef nonnull %0, i64 noundef 16777216) #7, !dbg !3686
  br label %214, !dbg !3688

214:                                              ; preds = %213, %210
  ret void, !dbg !3689
}

; Function Attrs: noimplicitfloat
declare !dbg !3690 dso_local void @BtlEvent_Raise(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3693 dso_local i32 @BtlChar_IsFlagRaised(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3694 dso_local i32 @BtlCharApi_EnteredTechnique(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3695 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3696 dso_local i32 @BtlCharApi_IsSkillStart(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3697 dso_local i32 @BtlAtk_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3698 dso_local void @BtlChar_SetFrameBits(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3701 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3702 dso_local float @BtlMember_GetTeamHealthRatio(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3703 dso_local i32 @BtlMember_CountAlive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3704 dso_local i32 @BtlInput_IsPressed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3707 dso_local i32 @BtlCtrl_CanAct(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_CheckRoundReset() local_unnamed_addr #0 !dbg !3708 {
    #dbg_value(i32 0, !3711, !DIExpression(), !3717)
    #dbg_value(i32 0, !3710, !DIExpression(), !3717)
  %1 = tail call i32 @BtlChar_GetCount() #7, !dbg !3718
  %2 = icmp sgt i32 %1, 0, !dbg !3719
  br i1 %2, label %7, label %22, !dbg !3720

3:                                                ; preds = %7
  %4 = add nuw nsw i32 %8, 1, !dbg !3721
    #dbg_value(i32 %4, !3710, !DIExpression(), !3717)
  %5 = tail call i32 @BtlChar_GetCount() #7, !dbg !3718
  %6 = icmp slt i32 %4, %5, !dbg !3722
  br i1 %6, label %7, label %22, !dbg !3723, !llvm.loop !3724

7:                                                ; preds = %0, %3
  %8 = phi i32 [ %4, %3 ], [ 0, %0 ]
    #dbg_value(i32 %8, !3710, !DIExpression(), !3717)
  %9 = tail call ptr @BtlChar_Get(i32 noundef %8) #7, !dbg !3727
    #dbg_value(ptr %9, !3712, !DIExpression(), !3728)
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %9, i32 noundef 249) #7, !dbg !3729
  %11 = icmp eq i32 %10, 0, !dbg !3730
    #dbg_value(i32 %8, !3710, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3717)
  br i1 %11, label %3, label %12, !dbg !3731

12:                                               ; preds = %7
    #dbg_value(i32 0, !3710, !DIExpression(), !3717)
  %13 = tail call i32 @BtlChar_GetCount() #7, !dbg !3732
  %14 = icmp sgt i32 %13, 0, !dbg !3736
  br i1 %14, label %15, label %21, !dbg !3737

15:                                               ; preds = %12, %15
  %16 = phi i32 [ %18, %15 ], [ 0, %12 ]
    #dbg_value(i32 %16, !3710, !DIExpression(), !3717)
  %17 = tail call ptr @BtlChar_Get(i32 noundef %16) #7, !dbg !3738
  tail call void @BtlChar_ResetRound(ptr noundef %17) #9, !dbg !3740
  %18 = add nuw nsw i32 %16, 1, !dbg !3741
    #dbg_value(i32 %18, !3710, !DIExpression(), !3717)
  %19 = tail call i32 @BtlChar_GetCount() #7, !dbg !3732
  %20 = icmp slt i32 %18, %19, !dbg !3742
  br i1 %20, label %15, label %21, !dbg !3743, !llvm.loop !3744

21:                                               ; preds = %15, %12
  tail call void @BtlScene_Reset(i32 noundef 4) #7, !dbg !3747
  br label %22, !dbg !3748

22:                                               ; preds = %3, %0, %21
  ret void, !dbg !3749
}

; Function Attrs: noimplicitfloat
declare !dbg !3750 dso_local void @BtlScene_Reset(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ApplyBonusRequests(ptr noundef %0) local_unnamed_addr #0 !dbg !3754 {
    #dbg_value(ptr %0, !3756, !DIExpression(), !3758)
    #dbg_value(i32 0, !3757, !DIExpression(), !3758)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  br label %3, !dbg !3759

3:                                                ; preds = %1, %37
  %4 = phi i64 [ 0, %1 ], [ %38, %37 ]
    #dbg_value(i64 %4, !3757, !DIExpression(), !3758)
  %5 = trunc i64 %4 to i32, !dbg !3760
  %6 = add i32 %5, 259, !dbg !3760
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef %6) #7, !dbg !3760
  %8 = icmp eq i32 %7, 0, !dbg !3764
  br i1 %8, label %37, label %9, !dbg !3765

9:                                                ; preds = %3
    #dbg_value(ptr %0, !844, !DIExpression(), !3766)
    #dbg_value(i64 %4, !845, !DIExpression(), !3766)
  %10 = getelementptr inbounds nuw %struct.BtlMgrMember, ptr %2, i64 %4, !dbg !3769
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !3770
    #dbg_value(ptr addrspace(271) %11, !846, !DIExpression(), !3766)
  %12 = load i32, ptr %0, align 8, !dbg !3771
  %13 = trunc nuw nsw i64 %4 to i32, !dbg !3772
  %14 = tail call ptr @BattleSide_GetMember(i32 noundef %12, i32 noundef %13) #7, !dbg !3772
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !3773
    #dbg_value(ptr addrspace(271) %15, !847, !DIExpression(), !3766)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 40, !dbg !3774
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3775
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !3776
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !3777
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 44, !dbg !3778
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3779
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !3780
  store i32 %20, ptr addrspace(271) %21, align 4, !dbg !3781
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 48, !dbg !3782
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !3783
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !3784
  store i32 %23, ptr addrspace(271) %24, align 4, !dbg !3785
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 52, !dbg !3786
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3787
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !3788
  store i32 %26, ptr addrspace(271) %27, align 4, !dbg !3789
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 56, !dbg !3790
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !3791
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !3792
  store i32 %29, ptr addrspace(271) %30, align 4, !dbg !3793
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 60, !dbg !3794
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !3795
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !3796
  store i32 %32, ptr addrspace(271) %33, align 4, !dbg !3797
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 64, !dbg !3798
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !3799
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !3800
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !3801
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef %6) #7, !dbg !3802
  br label %37, !dbg !3803

37:                                               ; preds = %3, %9
  %38 = add nuw nsw i64 %4, 1, !dbg !3804
    #dbg_value(i64 %38, !3757, !DIExpression(), !3758)
  %39 = icmp eq i64 %38, 5, !dbg !3805
  br i1 %39, label %40, label %3, !dbg !3806, !llvm.loop !3807

40:                                               ; preds = %37
  ret void, !dbg !3810
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ApplyAbilityRequests(ptr noundef %0) local_unnamed_addr #0 !dbg !3811 {
    #dbg_value(ptr %0, !3813, !DIExpression(), !3815)
    #dbg_value(i32 0, !3814, !DIExpression(), !3815)
    #dbg_value(i64 0, !3814, !DIExpression(), !3815)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 264) #7, !dbg !3816
  %3 = icmp eq i32 %2, 0, !dbg !3820
  br i1 %3, label %22, label %4, !dbg !3821

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2468
    #dbg_value(ptr %0, !968, !DIExpression(), !3822)
    #dbg_value(i64 0, !969, !DIExpression(), !3822)
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !3825
    #dbg_value(ptr addrspace(271) %6, !970, !DIExpression(), !3822)
  %7 = load i32, ptr %0, align 8, !dbg !3826
  %8 = tail call ptr @BattleSide_GetMember(i32 noundef %7, i32 noundef 0) #7, !dbg !3827
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3828
    #dbg_value(ptr addrspace(271) %9, !971, !DIExpression(), !3822)
    #dbg_value(i32 0, !972, !DIExpression(), !3822)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 40
  %12 = load i32, ptr addrspace(271) %10, align 4, !dbg !3829
  store i32 %12, ptr addrspace(271) %11, align 4, !dbg !3830
    #dbg_value(i32 1, !972, !DIExpression(), !3822)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 76, !dbg !3831
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !3832
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !3833
  store i32 %14, ptr addrspace(271) %15, align 8, !dbg !3834
    #dbg_value(i32 2, !972, !DIExpression(), !3822)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !3831
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !3835
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !3833
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !3836
    #dbg_value(i32 3, !972, !DIExpression(), !3822)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 84, !dbg !3831
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !3837
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 52, !dbg !3833
  store i32 %20, ptr addrspace(271) %21, align 8, !dbg !3838
    #dbg_value(i32 4, !972, !DIExpression(), !3822)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 264) #7, !dbg !3839
  br label %22, !dbg !3840

22:                                               ; preds = %1, %4
    #dbg_value(i64 1, !3814, !DIExpression(), !3815)
  %23 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 265) #7, !dbg !3816
  %24 = icmp eq i32 %23, 0, !dbg !3841
  br i1 %24, label %43, label %25, !dbg !3842

25:                                               ; preds = %22
    #dbg_value(ptr %0, !968, !DIExpression(), !3822)
    #dbg_value(i64 1, !969, !DIExpression(), !3822)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 2632, !dbg !3843
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !3844
    #dbg_value(ptr addrspace(271) %27, !970, !DIExpression(), !3822)
  %28 = load i32, ptr %0, align 8, !dbg !3826
  %29 = tail call ptr @BattleSide_GetMember(i32 noundef %28, i32 noundef 1) #7, !dbg !3845
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !3846
    #dbg_value(ptr addrspace(271) %30, !971, !DIExpression(), !3822)
    #dbg_value(i32 0, !972, !DIExpression(), !3822)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 72
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 40
  %33 = load i32, ptr addrspace(271) %31, align 4, !dbg !3847
  store i32 %33, ptr addrspace(271) %32, align 8, !dbg !3848
    #dbg_value(i32 1, !972, !DIExpression(), !3822)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 76, !dbg !3831
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !3849
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 44, !dbg !3833
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !3850
    #dbg_value(i32 2, !972, !DIExpression(), !3822)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 80, !dbg !3831
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !3851
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 48, !dbg !3833
  store i32 %38, ptr addrspace(271) %39, align 8, !dbg !3852
    #dbg_value(i32 3, !972, !DIExpression(), !3822)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 84, !dbg !3831
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !3853
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 52, !dbg !3833
  store i32 %41, ptr addrspace(271) %42, align 4, !dbg !3854
    #dbg_value(i32 4, !972, !DIExpression(), !3822)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 265) #7, !dbg !3839
  br label %43, !dbg !3840

43:                                               ; preds = %25, %22
    #dbg_value(i64 2, !3814, !DIExpression(), !3815)
  %44 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 266) #7, !dbg !3816
  %45 = icmp eq i32 %44, 0, !dbg !3855
  br i1 %45, label %64, label %46, !dbg !3856

46:                                               ; preds = %43
    #dbg_value(ptr %0, !968, !DIExpression(), !3822)
    #dbg_value(i64 2, !969, !DIExpression(), !3822)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 2796, !dbg !3857
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !3858
    #dbg_value(ptr addrspace(271) %48, !970, !DIExpression(), !3822)
  %49 = load i32, ptr %0, align 8, !dbg !3826
  %50 = tail call ptr @BattleSide_GetMember(i32 noundef %49, i32 noundef 2) #7, !dbg !3859
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !3860
    #dbg_value(ptr addrspace(271) %51, !971, !DIExpression(), !3822)
    #dbg_value(i32 0, !972, !DIExpression(), !3822)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 72
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 40
  %54 = load i32, ptr addrspace(271) %52, align 4, !dbg !3861
  store i32 %54, ptr addrspace(271) %53, align 4, !dbg !3862
    #dbg_value(i32 1, !972, !DIExpression(), !3822)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 76, !dbg !3831
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !3863
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 44, !dbg !3833
  store i32 %56, ptr addrspace(271) %57, align 8, !dbg !3864
    #dbg_value(i32 2, !972, !DIExpression(), !3822)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 80, !dbg !3831
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !3865
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 48, !dbg !3833
  store i32 %59, ptr addrspace(271) %60, align 4, !dbg !3866
    #dbg_value(i32 3, !972, !DIExpression(), !3822)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 84, !dbg !3831
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !3867
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 52, !dbg !3833
  store i32 %62, ptr addrspace(271) %63, align 8, !dbg !3868
    #dbg_value(i32 4, !972, !DIExpression(), !3822)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 266) #7, !dbg !3839
  br label %64, !dbg !3840

64:                                               ; preds = %46, %43
    #dbg_value(i64 3, !3814, !DIExpression(), !3815)
  %65 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 267) #7, !dbg !3816
  %66 = icmp eq i32 %65, 0, !dbg !3869
  br i1 %66, label %85, label %67, !dbg !3870

67:                                               ; preds = %64
    #dbg_value(ptr %0, !968, !DIExpression(), !3822)
    #dbg_value(i64 3, !969, !DIExpression(), !3822)
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 2960, !dbg !3871
  %69 = addrspacecast ptr %68 to ptr addrspace(271), !dbg !3872
    #dbg_value(ptr addrspace(271) %69, !970, !DIExpression(), !3822)
  %70 = load i32, ptr %0, align 8, !dbg !3826
  %71 = tail call ptr @BattleSide_GetMember(i32 noundef %70, i32 noundef 3) #7, !dbg !3873
  %72 = addrspacecast ptr %71 to ptr addrspace(271), !dbg !3874
    #dbg_value(ptr addrspace(271) %72, !971, !DIExpression(), !3822)
    #dbg_value(i32 0, !972, !DIExpression(), !3822)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 72
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 40
  %75 = load i32, ptr addrspace(271) %73, align 4, !dbg !3875
  store i32 %75, ptr addrspace(271) %74, align 8, !dbg !3876
    #dbg_value(i32 1, !972, !DIExpression(), !3822)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 76, !dbg !3831
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !3877
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 44, !dbg !3833
  store i32 %77, ptr addrspace(271) %78, align 4, !dbg !3878
    #dbg_value(i32 2, !972, !DIExpression(), !3822)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 80, !dbg !3831
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !3879
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 48, !dbg !3833
  store i32 %80, ptr addrspace(271) %81, align 8, !dbg !3880
    #dbg_value(i32 3, !972, !DIExpression(), !3822)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 84, !dbg !3831
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !3881
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 52, !dbg !3833
  store i32 %83, ptr addrspace(271) %84, align 4, !dbg !3882
    #dbg_value(i32 4, !972, !DIExpression(), !3822)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 267) #7, !dbg !3839
  br label %85, !dbg !3840

85:                                               ; preds = %67, %64
    #dbg_value(i64 4, !3814, !DIExpression(), !3815)
  %86 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 268) #7, !dbg !3816
  %87 = icmp eq i32 %86, 0, !dbg !3883
  br i1 %87, label %106, label %88, !dbg !3884

88:                                               ; preds = %85
    #dbg_value(ptr %0, !968, !DIExpression(), !3822)
    #dbg_value(i64 4, !969, !DIExpression(), !3822)
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 3124, !dbg !3885
  %90 = addrspacecast ptr %89 to ptr addrspace(271), !dbg !3886
    #dbg_value(ptr addrspace(271) %90, !970, !DIExpression(), !3822)
  %91 = load i32, ptr %0, align 8, !dbg !3826
  %92 = tail call ptr @BattleSide_GetMember(i32 noundef %91, i32 noundef 4) #7, !dbg !3887
  %93 = addrspacecast ptr %92 to ptr addrspace(271), !dbg !3888
    #dbg_value(ptr addrspace(271) %93, !971, !DIExpression(), !3822)
    #dbg_value(i32 0, !972, !DIExpression(), !3822)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 72
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 40
  %96 = load i32, ptr addrspace(271) %94, align 4, !dbg !3889
  store i32 %96, ptr addrspace(271) %95, align 4, !dbg !3890
    #dbg_value(i32 1, !972, !DIExpression(), !3822)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 76, !dbg !3831
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !3891
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 44, !dbg !3833
  store i32 %98, ptr addrspace(271) %99, align 8, !dbg !3892
    #dbg_value(i32 2, !972, !DIExpression(), !3822)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 80, !dbg !3831
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !3893
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 48, !dbg !3833
  store i32 %101, ptr addrspace(271) %102, align 4, !dbg !3894
    #dbg_value(i32 3, !972, !DIExpression(), !3822)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 84, !dbg !3831
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !3895
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 52, !dbg !3833
  store i32 %104, ptr addrspace(271) %105, align 8, !dbg !3896
    #dbg_value(i32 4, !972, !DIExpression(), !3822)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 268) #7, !dbg !3839
  br label %106, !dbg !3840

106:                                              ; preds = %88, %85
    #dbg_value(i64 5, !3814, !DIExpression(), !3815)
  ret void, !dbg !3897
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_SampleInput(ptr noundef %0) local_unnamed_addr #0 !dbg !3898 {
    #dbg_value(ptr %0, !3900, !DIExpression(), !3901)
  %2 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !3902
  %3 = icmp eq i32 %2, 0, !dbg !3904
  br i1 %3, label %4, label %5, !dbg !3905

4:                                                ; preds = %1
  tail call void @BtlChar_SetStage(ptr noundef %0, i32 noundef 2) #7, !dbg !3906
  tail call void @BtlInput_Sample(ptr noundef %0) #7, !dbg !3908
  br label %5, !dbg !3909

5:                                                ; preds = %4, %1
  ret void, !dbg !3910
}

; Function Attrs: noimplicitfloat
declare !dbg !3911 dso_local void @BtlInput_Sample(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_BeginFrame(ptr noundef %0) local_unnamed_addr #0 !dbg !3912 {
    #dbg_value(ptr %0, !3914, !DIExpression(), !3915)
  %2 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !3916
  %3 = icmp eq i32 %2, 0, !dbg !3918
  br i1 %3, label %5, label %4, !dbg !3919

4:                                                ; preds = %1
  tail call void @BtlInput_Stub(ptr noundef %0) #7, !dbg !3920
  br label %99, !dbg !3922

5:                                                ; preds = %1
  tail call void @BtlChar_SetStage(ptr noundef %0, i32 noundef 3) #7, !dbg !3923
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !3924
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3925
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(240) %6, ptr noundef nonnull align 8 dereferenceable(240) %7, i64 240, i1 false), !dbg !3926
  tail call void @BtlChar_ObjToPose(ptr noundef %0) #7, !dbg !3927
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !3928
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 160, !dbg !3929
  store i32 0, ptr %9, align 8, !dbg !3930
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !3931
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 164, !dbg !3932
  store i32 0, ptr %11, align 4, !dbg !3933
  tail call void @BtlChar_ClearSnapshots(ptr noundef %0) #7, !dbg !3934
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !3935
  %13 = load i32, ptr %12, align 8, !dbg !3936
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !3937
  store i32 %13, ptr %14, align 8, !dbg !3938
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !3939
  %16 = load i32, ptr %15, align 4, !dbg !3940
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 2408, !dbg !3941
  store i32 %16, ptr %17, align 8, !dbg !3942
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2420, !dbg !3943
  %19 = load i32, ptr %18, align 4, !dbg !3944
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 2428, !dbg !3945
  store i32 %19, ptr %20, align 4, !dbg !3946
  tail call void @BtlAnim_SetObjRate(ptr noundef %0, float noundef 1.000000e+00) #7, !dbg !3947
  tail call void @BtlAnim_SetRate(ptr noundef %0, float noundef 1.000000e+00) #7, !dbg !3948
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 3404, !dbg !3949
  store i32 0, ptr %21, align 4, !dbg !3950
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3408, !dbg !3951
  store i32 0, ptr %22, align 8, !dbg !3952
  tail call void @BtlChar_SetLookEnabled(ptr noundef %0, i32 noundef 0) #7, !dbg !3953
  tail call void @BtlChar_TickVoiceTimers(ptr noundef %0) #7, !dbg !3954
  tail call void @BtlColl_ClearActionBits(ptr noundef %0) #7, !dbg !3955
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4715, !dbg !3956
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4706, !dbg !3957
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 1 dereferenceable(9) %23, ptr noundef nonnull align 2 dereferenceable(9) %24, i64 9, i1 false), !dbg !3958
  %25 = tail call ptr @memset(ptr noundef nonnull %24, i32 noundef 0, i32 noundef 9) #7, !dbg !3959
  %26 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 6) #7, !dbg !3960
  %27 = icmp eq i32 %26, 0, !dbg !3962
  br i1 %27, label %32, label %28, !dbg !3963

28:                                               ; preds = %5
  %29 = tail call i32 @BtlParam_GetUnk70(ptr noundef nonnull %0) #7, !dbg !3964
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3436, !dbg !3966
  store i32 %29, ptr %30, align 4, !dbg !3967
  %31 = tail call i32 @BtlParam_GetUnk72(ptr noundef nonnull %0) #7, !dbg !3968
  br label %34, !dbg !3969

32:                                               ; preds = %5
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 3436, !dbg !3970
  store i32 1, ptr %33, align 4, !dbg !3972
  br label %34

34:                                               ; preds = %32, %28
  %35 = phi i32 [ 1, %32 ], [ %31, %28 ], !dbg !3973
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 3444, !dbg !3973
  store i32 %35, ptr %36, align 4, !dbg !3973
  %37 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 1) #7, !dbg !3974
  %38 = icmp eq i32 %37, 0, !dbg !3976
  br i1 %38, label %39, label %42, !dbg !3977

39:                                               ; preds = %34
  %40 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 0) #7, !dbg !3978
  %41 = icmp eq i32 %40, 0, !dbg !3980
  br i1 %41, label %47, label %42, !dbg !3981

42:                                               ; preds = %39, %34
  %43 = phi i32 [ 2, %34 ], [ 1, %39 ]
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 3436, !dbg !3982
  %45 = load i32, ptr %44, align 4, !dbg !3982
  %46 = add nsw i32 %45, %43, !dbg !3982
  store i32 %46, ptr %44, align 4, !dbg !3982
  br label %47, !dbg !3983

47:                                               ; preds = %42, %39
  %48 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 3) #7, !dbg !3983
  %49 = icmp eq i32 %48, 0, !dbg !3985
  br i1 %49, label %50, label %53, !dbg !3986

50:                                               ; preds = %47
  %51 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 2) #7, !dbg !3987
  %52 = icmp eq i32 %51, 0, !dbg !3989
  br i1 %52, label %57, label %53, !dbg !3990

53:                                               ; preds = %50, %47
  %54 = phi i32 [ 2, %47 ], [ 1, %50 ]
  %55 = load i32, ptr %36, align 4, !dbg !3991
  %56 = add nsw i32 %55, %54, !dbg !3991
  store i32 %56, ptr %36, align 4, !dbg !3991
  br label %57, !dbg !3992

57:                                               ; preds = %53, %50
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 5432, !dbg !3992
  store i64 0, ptr %58, align 8, !dbg !3993
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 5520, !dbg !3994
  store i32 -1, ptr %59, align 8, !dbg !3995
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 5524, !dbg !3996
  store i32 -1, ptr %60, align 4, !dbg !3997
  tail call void @BtlInput_Update(ptr noundef nonnull %0) #7, !dbg !3998
    #dbg_value(ptr %0, !3756, !DIExpression(), !3999)
    #dbg_value(i32 0, !3757, !DIExpression(), !3999)
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 2468
  br label %62, !dbg !4001

62:                                               ; preds = %95, %57
  %63 = phi i64 [ 0, %57 ], [ %96, %95 ]
    #dbg_value(i64 %63, !3757, !DIExpression(), !3999)
  %64 = trunc i64 %63 to i32, !dbg !4002
  %65 = add i32 %64, 259, !dbg !4002
  %66 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef %65) #7, !dbg !4002
  %67 = icmp eq i32 %66, 0, !dbg !4003
  br i1 %67, label %95, label %68, !dbg !4004

68:                                               ; preds = %62
    #dbg_value(ptr %0, !844, !DIExpression(), !4005)
    #dbg_value(i64 %63, !845, !DIExpression(), !4005)
  %69 = getelementptr inbounds nuw %struct.BtlMgrMember, ptr %61, i64 %63, !dbg !4007
  %70 = addrspacecast ptr %69 to ptr addrspace(271), !dbg !4008
    #dbg_value(ptr addrspace(271) %70, !846, !DIExpression(), !4005)
  %71 = load i32, ptr %0, align 8, !dbg !4009
  %72 = tail call ptr @BattleSide_GetMember(i32 noundef %71, i32 noundef %64) #7, !dbg !4010
  %73 = addrspacecast ptr %72 to ptr addrspace(271), !dbg !4011
    #dbg_value(ptr addrspace(271) %73, !847, !DIExpression(), !4005)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 40, !dbg !4012
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !4013
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 12, !dbg !4014
  store i32 %75, ptr addrspace(271) %76, align 4, !dbg !4015
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 44, !dbg !4016
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !4017
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 16, !dbg !4018
  store i32 %78, ptr addrspace(271) %79, align 4, !dbg !4019
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 48, !dbg !4020
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !4021
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 20, !dbg !4022
  store i32 %81, ptr addrspace(271) %82, align 4, !dbg !4023
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 52, !dbg !4024
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !4025
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 24, !dbg !4026
  store i32 %84, ptr addrspace(271) %85, align 4, !dbg !4027
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 56, !dbg !4028
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !4029
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 28, !dbg !4030
  store i32 %87, ptr addrspace(271) %88, align 4, !dbg !4031
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 60, !dbg !4032
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !4033
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 32, !dbg !4034
  store i32 %90, ptr addrspace(271) %91, align 4, !dbg !4035
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 64, !dbg !4036
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !4037
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 36, !dbg !4038
  store i32 %93, ptr addrspace(271) %94, align 4, !dbg !4039
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef %65) #7, !dbg !4040
  br label %95, !dbg !4041

95:                                               ; preds = %68, %62
  %96 = add nuw nsw i64 %63, 1, !dbg !4042
    #dbg_value(i64 %96, !3757, !DIExpression(), !3999)
  %97 = icmp eq i64 %96, 5, !dbg !4043
  br i1 %97, label %98, label %62, !dbg !4044, !llvm.loop !4045

98:                                               ; preds = %95
  tail call void @BtlChar_ApplyAbilityRequests(ptr noundef %0) #9, !dbg !4048
  br label %99, !dbg !4049

99:                                               ; preds = %98, %4
  ret void, !dbg !4050
}

; Function Attrs: noimplicitfloat
declare !dbg !4051 dso_local void @BtlInput_Stub(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !4052 dso_local void @BtlChar_ObjToPose(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4053 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4056 dso_local void @BtlChar_ClearSnapshots(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4057 dso_local void @BtlAnim_SetObjRate(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4060 dso_local void @BtlAnim_SetRate(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4061 dso_local void @BtlChar_SetLookEnabled(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4062 dso_local void @BtlChar_TickVoiceTimers(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4063 dso_local void @BtlColl_ClearActionBits(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4064 dso_local i32 @BtlParam_GetUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4065 dso_local i32 @BtlParam_GetUnk72(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4066 dso_local void @BtlInput_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateSeqFlags(ptr noundef %0) local_unnamed_addr #0 !dbg !4067 {
    #dbg_value(ptr %0, !4069, !DIExpression(), !4070)
  %2 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !4071
  %3 = icmp eq i32 %2, 0, !dbg !4073
  br i1 %3, label %4, label %25, !dbg !4074

4:                                                ; preds = %1
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 1) #7, !dbg !4075
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 2) #7, !dbg !4076
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 3) #7, !dbg !4077
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 4) #7, !dbg !4078
  %5 = tail call i32 @BtlSeq_GetState() #7, !dbg !4079
  %6 = icmp ult i32 %5, 7, !dbg !4080
  br i1 %6, label %7, label %11, !dbg !4080

7:                                                ; preds = %4
  %8 = zext nneg i32 %5 to i64, !dbg !4080
  %9 = getelementptr inbounds nuw i32, ptr @switch.table.BtlChar_UpdateSeqFlags, i64 %8, !dbg !4080
  %10 = load i32, ptr %9, align 4, !dbg !4080
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef %10) #7, !dbg !4081
  br label %11, !dbg !4083

11:                                               ; preds = %4, %7
  tail call void @BtlChar_UpdateLockOn(ptr noundef %0) #7, !dbg !4083
  %12 = tail call i32 @BtlChars_IsTimeStopped() #7, !dbg !4084
  %13 = icmp eq i32 %12, 0, !dbg !4086
  br i1 %13, label %15, label %14, !dbg !4087

14:                                               ; preds = %11
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 309) #7, !dbg !4088
  br label %16, !dbg !4090

15:                                               ; preds = %11
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 309) #7, !dbg !4091
  br label %16

16:                                               ; preds = %15, %14
  %17 = tail call i32 @BtlChar_IsFlagDropped(ptr noundef %0, i32 noundef 309) #7, !dbg !4093
  %18 = icmp eq i32 %17, 0, !dbg !4095
  br i1 %18, label %21, label %19, !dbg !4096

19:                                               ; preds = %16
    #dbg_value(ptr %0, !2529, !DIExpression(), !4097)
  %20 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !4100
  tail call void @BtlObj_InitChains(ptr noundef %20) #7, !dbg !4101
  br label %21, !dbg !4102

21:                                               ; preds = %19, %16
  %22 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 175) #7, !dbg !4103
  %23 = icmp eq i32 %22, 0, !dbg !4105
  br i1 %23, label %24, label %25, !dbg !4106

24:                                               ; preds = %21
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 128) #7, !dbg !4107
  br label %25, !dbg !4109

25:                                               ; preds = %1, %24, %21
  ret void, !dbg !4110
}

; Function Attrs: noimplicitfloat
declare !dbg !4111 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4113 dso_local void @BtlChar_UpdateLockOn(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4114 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4115 dso_local i32 @BtlChar_IsFlagDropped(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateMotion(ptr noundef %0) local_unnamed_addr #0 !dbg !357 {
  %2 = alloca [2 x i64], align 16, !DIAssignID !4116
    #dbg_assign(i1 poison, !361, !DIExpression(), !4116, ptr %2, !DIExpression(), !4117)
    #dbg_value(ptr %0, !359, !DIExpression(), !4118)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !4119
    #dbg_value(ptr addrspace(271) poison, !360, !DIExpression(), !4118)
  %4 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !4120
  %5 = icmp eq i32 %4, 0, !dbg !4122
  br i1 %5, label %6, label %55, !dbg !4123

6:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !4124
  %7 = load i32, ptr %0, align 8, !dbg !4125
  %8 = tail call i32 @Port_StoryHeld(i32 noundef %7) #7, !dbg !4126
    #dbg_value(i32 %8, !363, !DIExpression(), !4117)
  %9 = icmp ne i32 %8, 0, !dbg !4127
  br i1 %9, label %10, label %13, !dbg !4128

10:                                               ; preds = %6
    #dbg_value(i64 16, !364, !DIExpression(), !4129)
  %11 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !4130
    #dbg_value(ptr %11, !367, !DIExpression(), !4129)
    #dbg_value(ptr %2, !369, !DIExpression(), !4129)
  %12 = call i32 @memcpy(ptr noundef nonnull %2, ptr noundef %11, i64 noundef 16) #7, !dbg !4131
  br label %13, !dbg !4132

13:                                               ; preds = %10, %6
  %14 = load i32, ptr %0, align 8, !dbg !4133
  %15 = call float @Port_StoryAnimRate(i32 noundef %14) #7, !dbg !4134
    #dbg_value(float %15, !371, !DIExpression(), !4135)
  %16 = fcmp ogt float %15, 0.000000e+00, !dbg !4136
  br i1 %16, label %17, label %18, !dbg !4138

17:                                               ; preds = %13
  call void @BtlAnim_SetObjRate(ptr noundef nonnull %0, float noundef %15) #7, !dbg !4139
  br label %18, !dbg !4141

18:                                               ; preds = %17, %13
  call void @BtlMove_UpdateAction(ptr noundef nonnull %0) #7, !dbg !4142
  br i1 %9, label %19, label %22, !dbg !4143

19:                                               ; preds = %18
    #dbg_value(i64 16, !373, !DIExpression(), !4144)
    #dbg_value(ptr %2, !376, !DIExpression(), !4144)
  %20 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !4145
    #dbg_value(ptr %20, !377, !DIExpression(), !4144)
  %21 = call i32 @memcpy(ptr noundef %20, ptr noundef nonnull %2, i64 noundef 16) #7, !dbg !4146
  br label %22, !dbg !4147

22:                                               ; preds = %19, %18
  %23 = load i32, ptr @BtlChar_UpdateMotion.trace, align 4, !dbg !4148
  %24 = icmp slt i32 %23, 0, !dbg !4150
  br i1 %24, label %25, label %29, !dbg !4151

25:                                               ; preds = %22
  %26 = call ptr @getenv(ptr noundef nonnull @.str.2) #7, !dbg !4152
  %27 = icmp ne ptr %26, null, !dbg !4153
  %28 = zext i1 %27 to i32, !dbg !4154
  store i32 %28, ptr @BtlChar_UpdateMotion.trace, align 4, !dbg !4155
  br label %29, !dbg !4156

29:                                               ; preds = %25, %22
  %30 = phi i32 [ %28, %25 ], [ %23, %22 ], !dbg !4157
  %31 = icmp ne i32 %30, 0, !dbg !4158
  %32 = and i1 %9, %31, !dbg !4159
  br i1 %32, label %33, label %50, !dbg !4159

33:                                               ; preds = %29
  %34 = load i32, ptr %0, align 8, !dbg !4160
  %35 = icmp ult i32 %34, 16, !dbg !4161
  br i1 %35, label %36, label %50, !dbg !4161

36:                                               ; preds = %33
  %37 = zext nneg i32 %34 to i64, !dbg !4162
  %38 = getelementptr inbounds nuw i32, ptr @BtlChar_UpdateMotion.tick, i64 %37, !dbg !4162
  %39 = load i32, ptr %38, align 4, !dbg !4163
  %40 = add nsw i32 %39, 1, !dbg !4164
  store i32 %40, ptr %38, align 4, !dbg !4165
  %41 = srem i32 %40, 15, !dbg !4166
  %42 = icmp eq i32 %41, 0, !dbg !4167
  br i1 %42, label %43, label %50, !dbg !4168

43:                                               ; preds = %36
  %44 = call float @BtlAnim_GetProgress(ptr noundef nonnull %0) #7, !dbg !4169
  %45 = fmul float %44, 1.000000e+03, !dbg !4170
  %46 = fptosi float %45 to i32, !dbg !4171
    #dbg_value(i32 %46, !378, !DIExpression(), !4172)
  %47 = call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #7, !dbg !4173
    #dbg_value(i32 %47, !382, !DIExpression(), !4172)
  %48 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #7, !dbg !4174
    #dbg_value(i32 %48, !383, !DIExpression(), !4172)
  %49 = load i32, ptr %0, align 8, !dbg !4175
    #dbg_value(i32 %49, !384, !DIExpression(), !4172)
    #dbg_value(ptr @.str.3, !385, !DIExpression(), !4172)
  call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %49, i32 noundef %48, i32 noundef %47, i32 noundef %46) #7, !dbg !4176
  br label %50, !dbg !4177

50:                                               ; preds = %43, %36, %33, %29
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !4178
  %51 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 43) #7, !dbg !4179
  %52 = icmp ne i32 %51, 0, !dbg !4181
  %53 = zext i1 %52 to i32
  call void @BtlObj_SaveNodePositions(ptr noundef %3, i32 noundef %53) #7, !dbg !4182
  call void @BtlChar_PlaceRestart(ptr noundef nonnull %0) #7, !dbg !4183
  call void @BtlChar_PlaceCenter(ptr noundef nonnull %0) #7, !dbg !4184
  call void @BtlChar_PlaceRelative(ptr noundef nonnull %0) #7, !dbg !4185
  call void @BtlChar_PlaceOnPath(ptr noundef nonnull %0) #7, !dbg !4186
  call void @BtlChar_PlaceCenterHigh(ptr noundef nonnull %0) #7, !dbg !4187
  call void @BtlChar_PlaceSaved(ptr noundef nonnull %0) #7, !dbg !4188
  call void @BtlChar_PlaceWarp(ptr noundef nonnull %0) #7, !dbg !4189
  %54 = load i32, ptr %0, align 8, !dbg !4190
  call void @Port_StoryRestoreEndingPlacement(i32 noundef %54) #7, !dbg !4192
  call void @BtlChar_PoseToObj(ptr noundef nonnull %0, i32 noundef 1) #7, !dbg !4193
  call void @BtlObjAnim_SamplePose(ptr noundef %3) #7, !dbg !4194
  call void @BtlObjAnim_UpdateEvents(ptr noundef %3) #7, !dbg !4195
  call void @BtlChar_UpdateLean(ptr noundef nonnull %0) #7, !dbg !4196
  call void @BtlFx_UpdateObjEvents(ptr noundef nonnull %0) #7, !dbg !4197
  call void @BtlObjPose_CalcMatrices(ptr noundef %3) #7, !dbg !4198
  call void @BtlChar_ObjToPose(ptr noundef nonnull %0) #7, !dbg !4199
  call void @BtlChar_UpdateLookOffset(ptr noundef nonnull %0) #7, !dbg !4200
  br label %55, !dbg !4201

55:                                               ; preds = %1, %50
  ret void, !dbg !4202
}

; Function Attrs: noimplicitfloat
declare !dbg !4203 dso_local i32 @Port_StoryHeld(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4204 dso_local i32 @memcpy(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4205 dso_local float @Port_StoryAnimRate(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4208 dso_local void @BtlMove_UpdateAction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4209 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4212 dso_local float @BtlAnim_GetProgress(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4215 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4218 dso_local void @BtlObj_SaveNodePositions(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4221 dso_local void @BtlChar_PlaceRestart(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4222 dso_local void @BtlChar_PlaceCenter(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4223 dso_local void @BtlChar_PlaceRelative(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4224 dso_local void @BtlChar_PlaceOnPath(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4225 dso_local void @BtlChar_PlaceCenterHigh(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4226 dso_local void @BtlChar_PlaceSaved(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4227 dso_local void @BtlChar_PlaceWarp(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4228 dso_local void @Port_StoryRestoreEndingPlacement(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4229 dso_local void @BtlObjAnim_UpdateEvents(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4230 dso_local void @BtlChar_UpdateLean(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4231 dso_local void @BtlFx_UpdateObjEvents(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4232 dso_local void @BtlChar_UpdateLookOffset(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateStage6(ptr noundef %0) local_unnamed_addr #0 !dbg !4233 {
    #dbg_value(ptr %0, !4235, !DIExpression(), !4236)
  %2 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !4237
  %3 = icmp eq i32 %2, 0, !dbg !4239
  br i1 %3, label %4, label %5, !dbg !4240

4:                                                ; preds = %1
  tail call void @BtlChar_SetStage(ptr noundef %0, i32 noundef 6) #7, !dbg !4241
  tail call void @BtlOpp_MirrorFlags(ptr noundef %0) #7, !dbg !4243
  tail call void @BtlPartner_Update(ptr noundef %0) #7, !dbg !4244
  br label %5, !dbg !4245

5:                                                ; preds = %4, %1
  ret void, !dbg !4246
}

; Function Attrs: noimplicitfloat
declare !dbg !4247 dso_local void @BtlOpp_MirrorFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4248 dso_local void @BtlPartner_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateStage7(ptr noundef %0) local_unnamed_addr #0 !dbg !4249 {
    #dbg_value(ptr %0, !4251, !DIExpression(), !4253)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !4254
    #dbg_value(ptr addrspace(271) poison, !4252, !DIExpression(), !4253)
  %3 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !4255
  %4 = icmp eq i32 %3, 0, !dbg !4257
  br i1 %4, label %5, label %10, !dbg !4258

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !4259
  %7 = tail call i32 @Port_StoryHeld(i32 noundef %6) #7, !dbg !4260
  %8 = icmp eq i32 %7, 0, !dbg !4261
  br i1 %8, label %9, label %10, !dbg !4262

9:                                                ; preds = %5
  tail call void @BtlChar_SetStage(ptr noundef nonnull %0, i32 noundef 7) #7, !dbg !4263
  tail call void @BtlMove_PushOut(ptr noundef nonnull %0) #7, !dbg !4265
  tail call void @BtlMove_ApplyOrbit(ptr noundef nonnull %0) #7, !dbg !4266
  tail call void @BtlChar_PoseToObj(ptr noundef nonnull %0, i32 noundef 0) #7, !dbg !4267
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %2) #7, !dbg !4268
  tail call void @BtlChar_ObjToPose(ptr noundef nonnull %0) #7, !dbg !4269
  br label %10, !dbg !4270

10:                                               ; preds = %9, %5, %1
  ret void, !dbg !4271
}

; Function Attrs: noimplicitfloat
declare !dbg !4272 dso_local void @BtlMove_PushOut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4273 dso_local void @BtlMove_ApplyOrbit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateStage8(ptr noundef %0) local_unnamed_addr #0 !dbg !4274 {
    #dbg_value(ptr %0, !4276, !DIExpression(), !4284)
    #dbg_value(i32 1, !4278, !DIExpression(), !4284)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !4285
    #dbg_value(ptr addrspace(271) poison, !4277, !DIExpression(), !4284)
  %3 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !4286
  %4 = icmp eq i32 %3, 0, !dbg !4288
  br i1 %4, label %5, label %29, !dbg !4289

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 8, !dbg !4290
  %7 = tail call i32 @Port_StoryHeld(i32 noundef %6) #7, !dbg !4292
  %8 = icmp eq i32 %7, 0, !dbg !4293
  tail call void @BtlChar_SetStage(ptr noundef nonnull %0, i32 noundef 8) #7, !dbg !4284
  br i1 %8, label %10, label %9, !dbg !4294

9:                                                ; preds = %5
  tail call void @BtlChar_PoseToObj(ptr noundef nonnull %0, i32 noundef 0) #7, !dbg !4295
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %2) #7, !dbg !4297
  tail call void @Port_StorySyncHeldBody(ptr noundef %2) #7, !dbg !4298
  br label %29, !dbg !4299

10:                                               ; preds = %5
  tail call void @BtlMove_ClampToStage(ptr noundef nonnull %0) #7, !dbg !4300
  tail call void @BtlChar_PoseToObj(ptr noundef nonnull %0, i32 noundef 0) #7, !dbg !4301
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %2) #7, !dbg !4302
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 85) #7, !dbg !4303
  %12 = icmp eq i32 %11, 0, !dbg !4305
  br i1 %12, label %15, label %13, !dbg !4306

13:                                               ; preds = %10
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4880, !dbg !4307
  tail call void @BtlObjBody_Warp(ptr noundef %2, ptr noundef nonnull %14) #7, !dbg !4309
    #dbg_value(i32 0, !4278, !DIExpression(), !4284)
  br label %15, !dbg !4310

15:                                               ; preds = %13, %10
  %16 = phi i32 [ 0, %13 ], [ 1, %10 ], !dbg !4284
    #dbg_value(i32 %16, !4278, !DIExpression(), !4284)
    #dbg_value(i32 0, !4279, !DIExpression(), !4284)
  %17 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !4311
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !4313
  %19 = load i32, ptr addrspace(271) %18, align 8, !dbg !4313
  %20 = and i32 %19, 1, !dbg !4314
    #dbg_value(i32 %20, !4279, !DIExpression(), !4284)
  %21 = tail call i32 @BtlChars_IsTimeStopped() #7, !dbg !4315
  %22 = icmp eq i32 %21, 0, !dbg !4317
    #dbg_value(i32 poison, !4279, !DIExpression(), !4284)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4318
  %24 = load i32, ptr %23, align 4, !dbg !4318
  %25 = tail call i32 @BtlCharApi_IsChanging(i32 noundef %24) #7, !dbg !4319
  %26 = icmp eq i32 %25, 0, !dbg !4320
  %27 = select i1 %26, i1 %22, i1 false, !dbg !4321
  %28 = select i1 %27, i32 %20, i32 0, !dbg !4321
    #dbg_value(i32 %28, !4280, !DIExpression(), !4322)
    #dbg_value(i32 %16, !4282, !DIExpression(), !4322)
    #dbg_value(ptr addrspace(271) poison, !4283, !DIExpression(), !4322)
  tail call void @StgCol_UpdateFighter(ptr noundef %2, i32 noundef %16, i32 noundef %28) #7, !dbg !4323
  tail call void @StgGround_UpdateFighter(ptr noundef %2) #7, !dbg !4324
  tail call void @BtlChar_ObjToPose(ptr noundef nonnull %0) #7, !dbg !4325
  br label %29, !dbg !4326

29:                                               ; preds = %1, %15, %9
  ret void, !dbg !4327
}

; Function Attrs: noimplicitfloat
declare !dbg !4328 dso_local void @Port_StorySyncHeldBody(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4329 dso_local void @BtlMove_ClampToStage(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4330 dso_local void @BtlObjBody_Warp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4333 dso_local i32 @BtlCharApi_IsChanging(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4334 dso_local void @StgCol_UpdateFighter(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4335 dso_local void @StgGround_UpdateFighter(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_Case06BlendPhase(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !4336 {
  %6 = alloca float, align 4, !DIAssignID !4351
    #dbg_assign(i1 poison, !4345, !DIExpression(), !4351, ptr %6, !DIExpression(), !4352)
    #dbg_value(i32 %0, !4340, !DIExpression(), !4353)
    #dbg_value(i32 %1, !4341, !DIExpression(), !4353)
    #dbg_value(i32 %2, !4342, !DIExpression(), !4353)
    #dbg_value(i32 %3, !4343, !DIExpression(), !4353)
    #dbg_value(i32 %4, !4344, !DIExpression(), !4353)
  %7 = tail call i32 @Port_LocalCinematicsEnabled() #7, !dbg !4354
  %8 = icmp ne i32 %7, 0, !dbg !4355
  %9 = icmp ult i32 %0, 16
  %10 = and i1 %9, %8, !dbg !4356
  br i1 %10, label %11, label %53, !dbg !4356

11:                                               ; preds = %5
  %12 = zext nneg i32 %0 to i64, !dbg !4357
  %13 = getelementptr inbounds nuw %struct.anon, ptr @sCase06Root, i64 %12, !dbg !4357
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 64, !dbg !4358
  %15 = load i32, ptr %14, align 4, !dbg !4358
  %16 = icmp eq i32 %15, 0, !dbg !4359
  br i1 %16, label %53, label %17, !dbg !4360

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !4361
  %19 = load i32, ptr %18, align 4, !dbg !4361
  %20 = sub i32 %1, %19, !dbg !4362
  %21 = icmp ult i32 %20, 2, !dbg !4363
  br i1 %21, label %22, label %53, !dbg !4364

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !4365
  %24 = load i32, ptr %23, align 4, !dbg !4365
  %25 = add i32 %1, 18, !dbg !4366
  %26 = icmp eq i32 %24, %25, !dbg !4367
  br i1 %26, label %53, label %27, !dbg !4368

27:                                               ; preds = %22
  store i32 %25, ptr %23, align 4, !dbg !4369
  %28 = getelementptr inbounds nuw i8, ptr %13, i64 60, !dbg !4370
  store i32 0, ptr %28, align 4, !dbg !4371
  %29 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !4372
  store i32 %2, ptr %29, align 4, !dbg !4373
  %30 = getelementptr inbounds nuw i8, ptr %13, i64 28, !dbg !4374
  store i32 %3, ptr %30, align 4, !dbg !4375
  %31 = icmp slt i32 %3, 2, !dbg !4376
  br i1 %31, label %32, label %53, !dbg !4377

32:                                               ; preds = %27
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !4378
    #dbg_value(ptr addrspace(271) poison, !4350, !DIExpression(), !4352)
  %33 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !4379
  store i32 0, ptr %33, align 4, !dbg !4380
  %34 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !4381
  store i32 0, ptr %34, align 4, !dbg !4382
  %35 = getelementptr inbounds nuw i8, ptr %13, i64 44, !dbg !4383
  store i32 0, ptr %35, align 4, !dbg !4384
  %36 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !4385
  store i32 -1, ptr %36, align 4, !dbg !4386
  %37 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !4387
  store i32 0, ptr %37, align 4, !dbg !4388
  %38 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !4389
  store float -1.000000e+00, ptr %38, align 4, !dbg !4390
  %39 = icmp eq i32 %2, 698, !dbg !4391
  %40 = icmp ne i32 %4, 0
  %41 = and i1 %39, %40, !dbg !4393
  br i1 %41, label %42, label %52, !dbg !4393

42:                                               ; preds = %32
  %43 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !4394
    #dbg_value(ptr addrspace(271) %43, !4350, !DIExpression(), !4352)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !4395
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !4395
  %46 = call i32 @Port_Case06Support(ptr noundef nonnull %13, float noundef %45, ptr noundef nonnull %6, ptr noundef null) #7, !dbg !4396
  %47 = icmp eq i32 %46, 0, !dbg !4397
  br i1 %47, label %52, label %48, !dbg !4398

48:                                               ; preds = %42
  %49 = load float, ptr %6, align 4, !dbg !4399
  %50 = load float, ptr addrspace(271) %44, align 4, !dbg !4400
  %51 = fsub float %49, %50, !dbg !4401
  store float %51, ptr %38, align 4, !dbg !4402
  br label %52, !dbg !4403

52:                                               ; preds = %48, %42, %32
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !4404
  br label %53, !dbg !4405

53:                                               ; preds = %27, %52, %22, %17, %11, %5
  ret void, !dbg !4406
}

; Function Attrs: noimplicitfloat
declare !dbg !4407 dso_local i32 @Port_LocalCinematicsEnabled() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4408 dso_local i32 @Port_Case06Support(ptr noundef, float noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_Case06TurlesFloorImpact(i32 noundef %0) local_unnamed_addr #5 !dbg !4413 {
    #dbg_value(i32 %0, !4417, !DIExpression(), !4419)
    #dbg_value(i32 0, !4418, !DIExpression(), !4419)
  br label %2, !dbg !4420

2:                                                ; preds = %1, %22
  %3 = phi i64 [ 0, %1 ], [ %23, %22 ]
    #dbg_value(i64 %3, !4418, !DIExpression(), !4419)
  %4 = getelementptr inbounds nuw %struct.anon, ptr @sCase06Root, i64 %3, !dbg !4421
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !4425
  %6 = load i32, ptr %5, align 4, !dbg !4425
  %7 = icmp eq i32 %6, 698, !dbg !4426
  br i1 %7, label %8, label %22, !dbg !4427

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !4428
  %10 = load i32, ptr %9, align 4, !dbg !4428
  %11 = icmp eq i32 %10, 4, !dbg !4429
  br i1 %11, label %12, label %22, !dbg !4430

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !4431
  %14 = load i32, ptr %13, align 4, !dbg !4431
  %15 = sub i32 %0, %14, !dbg !4432
  %16 = icmp ult i32 %15, 2, !dbg !4433
  br i1 %16, label %17, label %22, !dbg !4434

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !4435
  %19 = load i32, ptr %18, align 4, !dbg !4435
  %20 = icmp eq i32 %19, 0, !dbg !4436
  br i1 %20, label %21, label %22, !dbg !4437

21:                                               ; preds = %17
  store i32 %0, ptr %18, align 4, !dbg !4438
  br label %22, !dbg !4439

22:                                               ; preds = %2, %8, %12, %17, %21
  %23 = add nuw nsw i64 %3, 1, !dbg !4440
    #dbg_value(i64 %23, !4418, !DIExpression(), !4419)
  %24 = icmp eq i64 %23, 16, !dbg !4441
  br i1 %24, label %25, label %2, !dbg !4442, !llvm.loop !4443

25:                                               ; preds = %22
  ret void, !dbg !4446
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_Case06TurlesBodyContact(i32 noundef %0) local_unnamed_addr #0 !dbg !4447 {
    #dbg_value(i32 %0, !4449, !DIExpression(), !4453)
  %2 = icmp ugt i32 %0, 15, !dbg !4454
  br i1 %2, label %23, label %3, !dbg !4456

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !4457
  %5 = getelementptr inbounds nuw %struct.anon, ptr @sCase06Root, i64 %4, !dbg !4457
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !4458
  %7 = load i32, ptr %6, align 4, !dbg !4458
  %8 = icmp eq i32 %7, 698, !dbg !4459
  br i1 %8, label %9, label %23, !dbg !4460

9:                                                ; preds = %3
  %10 = tail call i32 @Port_LocalCinematicsEnabled() #7, !dbg !4461
  %11 = icmp eq i32 %10, 0, !dbg !4462
  br i1 %11, label %23, label %12, !dbg !4463

12:                                               ; preds = %9
  %13 = tail call i32 @Battle_GetStage() #7, !dbg !4464
    #dbg_value(i32 %13, !4452, !DIExpression(), !4453)
  switch i32 %13, label %23 [
    i32 10, label %14
    i32 5, label %14
    i32 1, label %14
  ], !dbg !4465

14:                                               ; preds = %12, %12, %12
  %15 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #7, !dbg !4467
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !4468
    #dbg_value(ptr addrspace(271) %16, !4450, !DIExpression(), !4453)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !4469
  br i1 %17, label %23, label %18, !dbg !4471

18:                                               ; preds = %14
  %19 = tail call i32 @BtlAct_GetCurrent(ptr noundef %15) #7, !dbg !4472
    #dbg_value(i32 %19, !4451, !DIExpression(), !4453)
  %20 = add i32 %19, -301, !dbg !4473
  %21 = icmp ult i32 %20, 3, !dbg !4473
  %22 = zext i1 %21 to i32, !dbg !4474
  br label %23, !dbg !4475

23:                                               ; preds = %14, %12, %1, %3, %9, %18
  %24 = phi i32 [ 0, %12 ], [ 0, %1 ], [ %22, %18 ], [ 0, %9 ], [ 0, %3 ], [ 0, %14 ], !dbg !4453
  ret i32 %24, !dbg !4476
}

; Function Attrs: noimplicitfloat
declare !dbg !4477 dso_local i32 @Battle_GetStage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4478 dso_local ptr @BtlChar_FindByObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateStage9(ptr noundef %0) local_unnamed_addr #0 !dbg !4479 {
  %2 = alloca float, align 4, !DIAssignID !4483
    #dbg_assign(i1 poison, !4484, !DIExpression(), !4483, ptr %2, !DIExpression(), !4525)
  %3 = alloca i32, align 4, !DIAssignID !4559
    #dbg_assign(i1 poison, !4496, !DIExpression(), !4559, ptr %3, !DIExpression(), !4525)
  %4 = alloca float, align 4, !DIAssignID !4560
  %5 = alloca float, align 4, !DIAssignID !4561
    #dbg_value(ptr %0, !4481, !DIExpression(), !4562)
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !4563
    #dbg_value(ptr addrspace(271) poison, !4482, !DIExpression(), !4562)
  %7 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !4564
  %8 = icmp eq i32 %7, 0, !dbg !4565
  br i1 %8, label %9, label %419, !dbg !4566

9:                                                ; preds = %1
  tail call void @BtlChar_SetStage(ptr noundef %0, i32 noundef 9) #7, !dbg !4567
  %10 = load i32, ptr %0, align 8, !dbg !4568
  %11 = tail call i32 @Port_StoryScenePlacementOwned(i32 noundef %10) #7, !dbg !4571
  %12 = icmp eq i32 %11, 0, !dbg !4572
  br i1 %12, label %13, label %14, !dbg !4573

13:                                               ; preds = %9
  tail call void @BtlColl_UpdateGround(ptr noundef nonnull %0) #7, !dbg !4574
  br label %14, !dbg !4574

14:                                               ; preds = %13, %9
  %15 = load i32, ptr %0, align 8, !dbg !4575
  tail call void @Port_StoryRestoreEndingPlacement(i32 noundef %15) #7, !dbg !4577
    #dbg_assign(i1 poison, !4552, !DIExpression(), !4561, ptr %5, !DIExpression(), !4578)
    #dbg_value(ptr %0, !4532, !DIExpression(), !4579)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4580
  %17 = load i32, ptr %16, align 4, !dbg !4581
    #dbg_value(i32 %17, !4533, !DIExpression(), !4579)
  %18 = tail call i32 @Port_LocalCinematicsEnabled() #7, !dbg !4582
  %19 = icmp eq i32 %18, 0, !dbg !4584
  %20 = icmp ugt i32 %17, 15
  %21 = select i1 %19, i1 true, i1 %20, !dbg !4585
  br i1 %21, label %418, label %22, !dbg !4585

22:                                               ; preds = %14
  %23 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !4586
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !4587
    #dbg_value(ptr addrspace(271) %24, !4534, !DIExpression(), !4579)
  %25 = zext nneg i32 %17 to i64, !dbg !4588
  %26 = getelementptr inbounds nuw %struct.anon, ptr @sCase06Root, i64 %25, !dbg !4588
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 64, !dbg !4589
  %28 = load i32, ptr %27, align 4, !dbg !4589
  %29 = icmp eq i32 %28, 0, !dbg !4590
  br i1 %29, label %109, label %30, !dbg !4591

30:                                               ; preds = %22
  %31 = load i32, ptr @gGsFrame, align 4, !dbg !4592
  %32 = getelementptr inbounds nuw i8, ptr %26, i64 12, !dbg !4593
  %33 = load i32, ptr %32, align 4, !dbg !4593
  %34 = sub i32 %31, %33, !dbg !4594
  %35 = icmp ult i32 %34, 2, !dbg !4595
  br i1 %35, label %36, label %109, !dbg !4596

36:                                               ; preds = %30
  %37 = getelementptr inbounds nuw i8, ptr %26, i64 16, !dbg !4597
  %38 = load i32, ptr %37, align 4, !dbg !4597
  %39 = icmp ult i32 %38, %31, !dbg !4598
  br i1 %39, label %109, label %40, !dbg !4599

40:                                               ; preds = %36
    #dbg_value(float 0.000000e+00, !4539, !DIExpression(), !4600)
  %41 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #7, !dbg !4601
    #dbg_value(i32 %41, !4540, !DIExpression(), !4600)
  switch i32 %41, label %108 [
    i32 315, label %42
    i32 314, label %42
    i32 313, label %42
    i32 303, label %42
    i32 302, label %42
    i32 301, label %42
  ], !dbg !4602

42:                                               ; preds = %40, %40, %40, %40, %40, %40
  %43 = icmp samesign ult i32 %41, 304, !dbg !4602
    #dbg_value(i64 0, !4535, !DIExpression(), !4579)
    #dbg_value(float 0.000000e+00, !4539, !DIExpression(), !4600)
  %44 = load float, ptr addrspace(271) %24, align 4, !dbg !4603
  %45 = load float, ptr %26, align 4, !dbg !4606
  %46 = fsub float %44, %45, !dbg !4607
    #dbg_value(float %46, !4536, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4600)
  %47 = fmul float %46, %46, !dbg !4608
    #dbg_value(float %47, !4539, !DIExpression(), !4600)
    #dbg_value(i64 1, !4535, !DIExpression(), !4579)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !4603
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !4603
  %50 = getelementptr inbounds nuw i8, ptr %26, i64 4, !dbg !4606
  %51 = load float, ptr %50, align 4, !dbg !4606
  %52 = fsub float %49, %51, !dbg !4609
    #dbg_value(float %52, !4536, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4600)
  %53 = fmul float %52, %52, !dbg !4608
  %54 = fadd float %47, %53, !dbg !4610
    #dbg_value(float %54, !4539, !DIExpression(), !4600)
    #dbg_value(i64 2, !4535, !DIExpression(), !4579)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !4603
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !4603
  %57 = getelementptr inbounds nuw i8, ptr %26, i64 8, !dbg !4606
  %58 = load float, ptr %57, align 4, !dbg !4606
  %59 = fsub float %56, %58, !dbg !4611
    #dbg_value(float %59, !4536, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4600)
  %60 = fmul float %59, %59, !dbg !4608
  %61 = fadd float %54, %60, !dbg !4612
    #dbg_value(float %61, !4539, !DIExpression(), !4600)
    #dbg_value(i64 3, !4535, !DIExpression(), !4579)
  br i1 %43, label %62, label %94, !dbg !4613

62:                                               ; preds = %42
  %63 = load i32, ptr @gGsFrame, align 4, !dbg !4615
  %64 = fcmp ogt float %61, 3.240000e+02, !dbg !4616
  %65 = zext i1 %64 to i32, !dbg !4616
    #dbg_value(i32 %17, !4617, !DIExpression(), !4628)
    #dbg_value(i32 %63, !4622, !DIExpression(), !4628)
    #dbg_value(i32 %65, !4623, !DIExpression(), !4628)
  %66 = getelementptr inbounds nuw i8, ptr %26, i64 32, !dbg !4630
  %67 = load i32, ptr %66, align 4, !dbg !4630
  %68 = icmp eq i32 %67, 698, !dbg !4632
  br i1 %68, label %69, label %94, !dbg !4633

69:                                               ; preds = %62
  %70 = xor i1 %64, true, !dbg !4634
  %71 = getelementptr inbounds nuw i8, ptr %26, i64 60
  %72 = load i32, ptr %71, align 4, !dbg !4635
  %73 = icmp eq i32 %72, 0
  %74 = select i1 %64, i1 %73, i1 false, !dbg !4636
  br i1 %74, label %75, label %80, !dbg !4636

75:                                               ; preds = %69
  %76 = tail call i32 @Port_EftShotFx_StartCinematic(i32 noundef range(i32 0, 16) %17, i8 noundef 0) #7, !dbg !4637
  %77 = icmp eq i32 %76, 0, !dbg !4640
  br i1 %77, label %94, label %78, !dbg !4641

78:                                               ; preds = %75
  store i32 1, ptr %71, align 4, !dbg !4642
  %79 = getelementptr inbounds nuw i8, ptr %26, i64 20, !dbg !4644
  store i32 %63, ptr %79, align 4, !dbg !4645
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.20, i32 noundef %63, i32 noundef range(i32 0, 16) %17, i32 noundef 0, i32 noundef 1) #7, !dbg !4646
  br label %94, !dbg !4647

80:                                               ; preds = %69
  %81 = icmp eq i32 %72, 1, !dbg !4648
  br i1 %81, label %82, label %94, !dbg !4649

82:                                               ; preds = %80
  %83 = getelementptr inbounds nuw i8, ptr %26, i64 20, !dbg !4650
  %84 = load i32, ptr %83, align 4, !dbg !4650
  %85 = sub i32 %63, %84, !dbg !4651
    #dbg_value(i32 %85, !4624, !DIExpression(), !4652)
  %86 = icmp ugt i32 %85, 3, !dbg !4653
  %87 = icmp ugt i32 %85, 7
  %88 = or i1 %87, %70
  %89 = and i1 %86, %88, !dbg !4655
  br i1 %89, label %90, label %94, !dbg !4655

90:                                               ; preds = %82
  %91 = tail call i32 @Port_EftShotFx_StartCinematic(i32 noundef range(i32 0, 16) %17, i8 noundef 1) #7, !dbg !4656
  %92 = icmp eq i32 %91, 0, !dbg !4657
  br i1 %92, label %94, label %93, !dbg !4658

93:                                               ; preds = %90
  store i32 2, ptr %71, align 4, !dbg !4659
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.20, i32 noundef %63, i32 noundef range(i32 0, 16) %17, i32 noundef 1, i32 noundef range(i32 0, 2) %65) #7, !dbg !4661
  br label %94, !dbg !4662

94:                                               ; preds = %93, %90, %82, %80, %78, %75, %62, %42
  %95 = fcmp ogt float %61, 3.240000e+02, !dbg !4663
  br i1 %95, label %96, label %109, !dbg !4664

96:                                               ; preds = %94
  %97 = tail call float @Port_sqrtf(float noundef %61) #7, !dbg !4665
  %98 = fdiv float 1.800000e+01, %97, !dbg !4666
    #dbg_value(float %98, !4541, !DIExpression(), !4667)
    #dbg_value(i64 0, !4535, !DIExpression(), !4579)
  %99 = load float, ptr %26, align 4, !dbg !4668
  %100 = fmul float %46, %98, !dbg !4670
  %101 = fadd float %99, %100, !dbg !4671
  store float %101, ptr addrspace(271) %24, align 4, !dbg !4672
    #dbg_value(i64 1, !4535, !DIExpression(), !4579)
  %102 = load float, ptr %50, align 4, !dbg !4668
  %103 = fmul float %52, %98, !dbg !4670
  %104 = fadd float %103, %102, !dbg !4673
  store float %104, ptr addrspace(271) %48, align 4, !dbg !4674
    #dbg_value(i64 2, !4535, !DIExpression(), !4579)
  %105 = load float, ptr %57, align 4, !dbg !4668
  %106 = fmul float %59, %98, !dbg !4670
  %107 = fadd float %106, %105, !dbg !4675
  store float %107, ptr addrspace(271) %55, align 4, !dbg !4676
    #dbg_value(i64 3, !4535, !DIExpression(), !4579)
  br label %109, !dbg !4677

108:                                              ; preds = %40
  store i32 0, ptr %37, align 4, !dbg !4678
  br label %109

109:                                              ; preds = %108, %96, %94, %36, %30, %22
  %110 = getelementptr inbounds nuw i8, ptr %26, i64 32, !dbg !4680
  %111 = load i32, ptr %110, align 4, !dbg !4680
  %112 = icmp eq i32 %111, 616, !dbg !4681
  br i1 %112, label %113, label %158, !dbg !4682

113:                                              ; preds = %109
  %114 = load i32, ptr @gGsFrame, align 4, !dbg !4683
  %115 = getelementptr inbounds nuw i8, ptr %26, i64 12, !dbg !4684
  %116 = load i32, ptr %115, align 4, !dbg !4684
  %117 = sub i32 %114, %116, !dbg !4685
  %118 = icmp ult i32 %117, 2, !dbg !4686
  br i1 %118, label %119, label %156, !dbg !4687

119:                                              ; preds = %113
  %120 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #7, !dbg !4688
    #dbg_value(i32 %120, !4546, !DIExpression(), !4689)
  %121 = add i32 %120, -313, !dbg !4690
  %122 = icmp ult i32 %121, 3, !dbg !4690
  br i1 %122, label %123, label %140, !dbg !4690

123:                                              ; preds = %119
  %124 = getelementptr inbounds nuw i8, ptr %26, i64 4, !dbg !4691
  %125 = load float, ptr %124, align 4, !dbg !4692
    #dbg_value(float %125, !4549, !DIExpression(), !4693)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !4694
  %127 = load float, ptr addrspace(271) %126, align 4, !dbg !4694
  %128 = fadd float %125, -2.000000e+00, !dbg !4696
  %129 = fcmp olt float %127, %128, !dbg !4697
  %130 = getelementptr inbounds nuw i8, ptr %26, i64 40
  br i1 %129, label %131, label %133, !dbg !4698

131:                                              ; preds = %123
  store i32 1, ptr %130, align 4, !dbg !4699
  %132 = load float, ptr addrspace(271) %126, align 4, !dbg !4700
  br label %136, !dbg !4702

133:                                              ; preds = %123
  %134 = load i32, ptr %130, align 4, !dbg !4703
  %135 = icmp eq i32 %134, 0, !dbg !4704
  br i1 %135, label %156, label %136, !dbg !4702

136:                                              ; preds = %133, %131
  %137 = phi float [ %127, %133 ], [ %132, %131 ], !dbg !4700
  %138 = fcmp ogt float %137, %125, !dbg !4705
  br i1 %138, label %139, label %156, !dbg !4706

139:                                              ; preds = %136
  store float %125, ptr addrspace(271) %126, align 4, !dbg !4707
  br label %156, !dbg !4708

140:                                              ; preds = %119
  %141 = add i32 %120, -301, !dbg !4709
  %142 = icmp ult i32 %141, 3, !dbg !4709
  br i1 %142, label %143, label %155, !dbg !4709

143:                                              ; preds = %140
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !4710
  %144 = getelementptr inbounds nuw i8, ptr %26, i64 4, !dbg !4711
  %145 = load float, ptr %144, align 4, !dbg !4712
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !4713
  store float %145, ptr addrspace(271) %146, align 4, !dbg !4714
  %147 = call i32 @Port_Case06Support(ptr noundef %23, float noundef %145, ptr noundef nonnull %5, ptr noundef null) #7, !dbg !4715
  %148 = icmp eq i32 %147, 0, !dbg !4717
  br i1 %148, label %154, label %149, !dbg !4718

149:                                              ; preds = %143
  %150 = load float, ptr addrspace(271) %146, align 4, !dbg !4719
  %151 = load float, ptr %5, align 4, !dbg !4720
  %152 = fcmp ogt float %150, %151, !dbg !4721
  br i1 %152, label %153, label %154, !dbg !4722

153:                                              ; preds = %149
  store float %151, ptr addrspace(271) %146, align 4, !dbg !4723
  br label %154, !dbg !4724

154:                                              ; preds = %153, %149, %143
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !4725
  br label %156, !dbg !4726

155:                                              ; preds = %140
  store i32 0, ptr %110, align 4, !dbg !4727
  br label %408, !dbg !4729

156:                                              ; preds = %154, %139, %136, %133, %113
  %157 = load i32, ptr %110, align 4, !dbg !4730
  br label %158, !dbg !4730

158:                                              ; preds = %156, %109
  %159 = phi i32 [ %157, %156 ], [ %111, %109 ], !dbg !4730
  %160 = icmp eq i32 %159, 698, !dbg !4731
  br i1 %160, label %161, label %408, !dbg !4732

161:                                              ; preds = %158
  %162 = load i32, ptr @gGsFrame, align 4, !dbg !4733
  %163 = getelementptr inbounds nuw i8, ptr %26, i64 12, !dbg !4734
  %164 = load i32, ptr %163, align 4, !dbg !4734
  %165 = sub i32 %162, %164, !dbg !4735
  %166 = icmp ult i32 %165, 2, !dbg !4736
  br i1 %166, label %167, label %408, !dbg !4737

167:                                              ; preds = %161
  %168 = call i32 @Battle_GetStage() #7, !dbg !4738
  %169 = icmp eq i32 %168, 1, !dbg !4739
  br i1 %169, label %176, label %170, !dbg !4740

170:                                              ; preds = %167
  %171 = call i32 @Battle_GetStage() #7, !dbg !4741
  %172 = icmp eq i32 %171, 5, !dbg !4742
  br i1 %172, label %176, label %173, !dbg !4743

173:                                              ; preds = %170
  %174 = call i32 @Battle_GetStage() #7, !dbg !4744
  %175 = icmp eq i32 %174, 10, !dbg !4745
  br i1 %175, label %176, label %408, !dbg !4746

176:                                              ; preds = %173, %170, %167
  %177 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #7, !dbg !4747
    #dbg_value(i32 %177, !4555, !DIExpression(), !4748)
  switch i32 %177, label %407 [
    i32 315, label %178
    i32 314, label %178
    i32 313, label %178
    i32 303, label %178
    i32 302, label %178
    i32 301, label %178
  ], !dbg !4749

178:                                              ; preds = %176, %176, %176, %176, %176, %176
    #dbg_assign(i1 poison, !4516, !DIExpression(), !4560, ptr %4, !DIExpression(), !4750)
    #dbg_value(ptr %0, !4489, !DIExpression(), !4525)
    #dbg_value(i32 %17, !4490, !DIExpression(), !4525)
    #dbg_value(i32 %177, !4491, !DIExpression(), !4525)
    #dbg_value(ptr %23, !4492, !DIExpression(), !4525)
  %179 = getelementptr inbounds nuw i8, ptr %26, i64 28, !dbg !4751
  %180 = load i32, ptr %179, align 4, !dbg !4752
    #dbg_value(i32 %180, !4493, !DIExpression(), !4525)
  %181 = getelementptr inbounds nuw i8, ptr %26, i64 4, !dbg !4753
  %182 = load float, ptr %181, align 4, !dbg !4754
    #dbg_value(float %182, !4494, !DIExpression(), !4525)
  %183 = getelementptr inbounds nuw i8, ptr %23, i64 4, !dbg !4755
  %184 = load float, ptr %183, align 4, !dbg !4756
    #dbg_value(float %184, !4495, !DIExpression(), !4525)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !4757
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !4758
  %185 = fcmp olt float %184, %182, !dbg !4759
  %186 = select i1 %185, float %184, float %182, !dbg !4761
  %187 = call i32 @Port_Case06Support(ptr noundef %23, float noundef %186, ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !4762
  %188 = icmp eq i32 %187, 0, !dbg !4763
  br i1 %188, label %189, label %191, !dbg !4764

189:                                              ; preds = %178
  %190 = getelementptr inbounds nuw i8, ptr %26, i64 36, !dbg !4765
  store i32 0, ptr %190, align 4, !dbg !4767
  br label %406, !dbg !4768

191:                                              ; preds = %178
  %192 = add nsw i32 %177, -313, !dbg !4769
  %193 = icmp ult i32 %192, 3, !dbg !4769
  %194 = icmp sgt i32 %180, 1
  %195 = select i1 %193, i1 %194, i1 false, !dbg !4769
  br i1 %195, label %196, label %239, !dbg !4769

196:                                              ; preds = %191
  %197 = getelementptr inbounds nuw i8, ptr %26, i64 36, !dbg !4770
  %198 = load i32, ptr %197, align 4, !dbg !4770
  %199 = icmp eq i32 %198, 0, !dbg !4772
  %200 = icmp eq i32 %180, 2
  %201 = select i1 %199, i1 %200, i1 false, !dbg !4773
  %202 = fadd float %182, 2.000000e+00
  %203 = fcmp ogt float %184, %202
  %204 = and i1 %203, %201, !dbg !4773
  br i1 %204, label %205, label %213, !dbg !4773

205:                                              ; preds = %196
  store i32 1, ptr %197, align 4, !dbg !4774
  %206 = load i32, ptr @gGsFrame, align 4, !dbg !4776
  %207 = fmul float %184, 1.000000e+02, !dbg !4777
  %208 = fptosi float %207 to i32, !dbg !4778
  %209 = load float, ptr %2, align 4, !dbg !4779
  %210 = fmul float %209, 1.000000e+02, !dbg !4780
  %211 = fptosi float %210 to i32, !dbg !4781
  call void @Port_Dbg3(ptr noundef nonnull @.str.21, i32 noundef %206, i32 noundef range(i32 0, 16) %17, i32 noundef %208, i32 noundef %211) #7, !dbg !4782
  %212 = load i32, ptr %197, align 4, !dbg !4783
  br label %213, !dbg !4784

213:                                              ; preds = %205, %196
  %214 = phi i32 [ %212, %205 ], [ %198, %196 ], !dbg !4783
  %215 = icmp eq i32 %214, 0, !dbg !4785
  br i1 %215, label %404, label %216, !dbg !4786

216:                                              ; preds = %213
    #dbg_value(float poison, !4497, !DIExpression(), !4787)
  %217 = getelementptr inbounds nuw i8, ptr %26, i64 24, !dbg !4788
  %218 = load i32, ptr %217, align 4, !dbg !4788
  %219 = icmp ne i32 %218, 0, !dbg !4790
  %220 = load i32, ptr @gGsFrame, align 4
  %221 = icmp ugt i32 %220, %218
  %222 = select i1 %219, i1 %221, i1 false, !dbg !4791
  br i1 %222, label %223, label %230, !dbg !4791

223:                                              ; preds = %216
  %224 = getelementptr inbounds nuw i8, ptr %26, i64 56, !dbg !4792
  %225 = load float, ptr %224, align 4, !dbg !4792
  %226 = fsub float %184, %225, !dbg !4793
    #dbg_value(float %226, !4497, !DIExpression(), !4787)
  %227 = fcmp olt float %226, -1.800000e+01, !dbg !4794
  %228 = select i1 %227, float -1.800000e+01, float %226, !dbg !4796
  %229 = fadd float %182, %228, !dbg !4797
  store float %229, ptr %183, align 4, !dbg !4798
  br label %234, !dbg !4799

230:                                              ; preds = %216
  br i1 %185, label %233, label %231, !dbg !4800

231:                                              ; preds = %230
  %232 = load float, ptr %183, align 4, !dbg !4802
  br label %234, !dbg !4800

233:                                              ; preds = %230
  store float %182, ptr %183, align 4, !dbg !4804
  br label %234, !dbg !4806

234:                                              ; preds = %233, %231, %223
  %235 = phi float [ %232, %231 ], [ %182, %233 ], [ %229, %223 ], !dbg !4802
  %236 = load float, ptr %2, align 4, !dbg !4807
  %237 = fcmp ogt float %235, %236, !dbg !4808
  br i1 %237, label %238, label %404, !dbg !4809

238:                                              ; preds = %234
  store float %236, ptr %183, align 4, !dbg !4810
  br label %404, !dbg !4811

239:                                              ; preds = %191
  %240 = icmp samesign ult i32 %177, 304, !dbg !4812
  %241 = select i1 %240, i1 %194, i1 false, !dbg !4812
  br i1 %241, label %242, label %404, !dbg !4812

242:                                              ; preds = %239
  %243 = getelementptr inbounds nuw i8, ptr %26, i64 52, !dbg !4813
  %244 = load float, ptr %243, align 4, !dbg !4814
    #dbg_value(float %244, !4502, !DIExpression(), !4815)
  %245 = load float, ptr %2, align 4, !dbg !4816
    #dbg_value(float %245, !4505, !DIExpression(), !4815)
    #dbg_value(i32 0, !4506, !DIExpression(), !4815)
  %246 = getelementptr inbounds nuw i8, ptr %26, i64 44, !dbg !4817
  %247 = load i32, ptr %246, align 4, !dbg !4817
  %248 = icmp eq i32 %247, 0, !dbg !4818
  br i1 %248, label %249, label %321, !dbg !4819

249:                                              ; preds = %242
  %250 = fcmp ogt float %244, 8.000000e+00, !dbg !4820
  %251 = icmp eq i32 %180, 4
  %252 = select i1 %250, i1 true, i1 %251, !dbg !4821
  br i1 %252, label %253, label %321, !dbg !4821

253:                                              ; preds = %249
  %254 = call i32 @BtlOpp_GetPlayer(ptr noundef nonnull %0) #7, !dbg !4822
  %255 = call ptr @BtlChar_Get(i32 noundef %254) #7, !dbg !4823
  %256 = addrspacecast ptr %255 to ptr addrspace(271), !dbg !4824
    #dbg_value(ptr addrspace(271) %256, !4507, !DIExpression(), !4825)
  %257 = icmp eq ptr addrspace(271) %256, null, !dbg !4826
  %258 = addrspacecast ptr %0 to ptr addrspace(271)
  %259 = icmp eq ptr addrspace(271) %256, %258
  %260 = select i1 %257, i1 true, i1 %259, !dbg !4827
  br i1 %260, label %321, label %261, !dbg !4827

261:                                              ; preds = %253
  %262 = call ptr @BtlChar_GetPos(ptr noundef %255) #7, !dbg !4828
  %263 = addrspacecast ptr %262 to ptr addrspace(271), !dbg !4829
    #dbg_value(ptr addrspace(271) %263, !4510, !DIExpression(), !4750)
  %264 = load float, ptr addrspace(271) %263, align 4, !dbg !4830
  %265 = load float, ptr %23, align 4, !dbg !4831
    #dbg_value(float poison, !4513, !DIExpression(), !4750)
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 8, !dbg !4832
  %267 = load float, ptr addrspace(271) %266, align 4, !dbg !4832
  %268 = getelementptr inbounds nuw i8, ptr %23, i64 8, !dbg !4833
  %269 = load float, ptr %268, align 4, !dbg !4833
    #dbg_value(float poison, !4514, !DIExpression(), !4750)
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 12, !dbg !4834
  %271 = load i32, ptr addrspace(271) %270, align 4, !dbg !4835
    #dbg_value(i32 %271, !4515, !DIExpression(), !4750)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !4836
  %272 = icmp ult i32 %271, 16, !dbg !4837
  br i1 %272, label %273, label %318, !dbg !4838

273:                                              ; preds = %261
  %274 = fsub float %267, %269, !dbg !4839
    #dbg_value(float %274, !4514, !DIExpression(), !4750)
  %275 = fsub float %264, %265, !dbg !4840
    #dbg_value(float %275, !4513, !DIExpression(), !4750)
  %276 = fmul float %275, %275, !dbg !4841
  %277 = fmul float %274, %274, !dbg !4842
  %278 = fadd float %276, %277, !dbg !4843
  %279 = fcmp ugt float %278, 1.440000e+04, !dbg !4844
  br i1 %279, label %318, label %280, !dbg !4845

280:                                              ; preds = %273
  br i1 %251, label %291, label %281, !dbg !4846

281:                                              ; preds = %280
  %282 = zext nneg i32 %271 to i64, !dbg !4847
  %283 = getelementptr inbounds nuw %struct.anon, ptr @sCase06Root, i64 %282, !dbg !4847
  %284 = getelementptr inbounds nuw i8, ptr %283, i64 32, !dbg !4848
  %285 = load i32, ptr %284, align 4, !dbg !4848
  %286 = icmp eq i32 %285, 698, !dbg !4849
  br i1 %286, label %287, label %318, !dbg !4850

287:                                              ; preds = %281
  %288 = getelementptr inbounds nuw i8, ptr %283, i64 36, !dbg !4851
  %289 = load i32, ptr %288, align 4, !dbg !4851
  %290 = icmp eq i32 %289, 0, !dbg !4852
  br i1 %290, label %318, label %291, !dbg !4853

291:                                              ; preds = %287, %280
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 4, !dbg !4854
  %293 = load float, ptr addrspace(271) %292, align 4, !dbg !4854
  %294 = call i32 @Port_Case06Support(ptr noundef %262, float noundef %293, ptr noundef nonnull %4, ptr noundef null) #7, !dbg !4855
  %295 = icmp eq i32 %294, 0, !dbg !4856
  br i1 %295, label %318, label %296, !dbg !4857

296:                                              ; preds = %291
  %297 = load float, ptr %4, align 4, !dbg !4858
  %298 = load float, ptr addrspace(271) %292, align 4, !dbg !4859
  %299 = fsub float %297, %298, !dbg !4860
    #dbg_value(float %299, !4517, !DIExpression(), !4861)
  %300 = fcmp oge float %299, -2.000000e+00, !dbg !4862
  %301 = fcmp ole float %299, 4.800000e+01
  %302 = and i1 %300, %301, !dbg !4864
  br i1 %302, label %303, label %310, !dbg !4864

303:                                              ; preds = %296
  store i32 1, ptr %246, align 4, !dbg !4865
  %304 = load i32, ptr @gGsFrame, align 4, !dbg !4867
  %305 = fmul float %182, 1.000000e+02, !dbg !4868
  %306 = fptosi float %305 to i32, !dbg !4869
  %307 = load float, ptr %2, align 4, !dbg !4870
  %308 = fmul float %307, 1.000000e+02, !dbg !4871
  %309 = fptosi float %308 to i32, !dbg !4872
  call void @Port_Dbg3(ptr noundef nonnull @.str.22, i32 noundef %304, i32 noundef range(i32 0, 16) %17, i32 noundef %306, i32 noundef %309) #7, !dbg !4873
  br label %318, !dbg !4874

310:                                              ; preds = %296
  %311 = fcmp ogt float %299, 4.800000e+01, !dbg !4875
  %312 = and i1 %250, %311, !dbg !4877
  %313 = icmp samesign ult i32 %180, 4
  %314 = select i1 %312, i1 %313, i1 false, !dbg !4877
  %315 = fadd float %298, -6.000000e+00
  %316 = xor i1 %314, true, !dbg !4877
  %317 = select i1 %314, float %315, float %245, !dbg !4877
  br label %318, !dbg !4877

318:                                              ; preds = %310, %303, %291, %287, %281, %273, %261
  %319 = phi i1 [ true, %261 ], [ true, %291 ], [ true, %287 ], [ true, %281 ], [ true, %273 ], [ true, %303 ], [ %316, %310 ], !dbg !4878
  %320 = phi float [ %245, %261 ], [ %245, %291 ], [ %245, %287 ], [ %245, %281 ], [ %245, %273 ], [ %245, %303 ], [ %317, %310 ], !dbg !4879
    #dbg_value(float %320, !4505, !DIExpression(), !4815)
    #dbg_value(i1 %319, !4506, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !4815)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !4880
  br label %321, !dbg !4881

321:                                              ; preds = %318, %253, %249, %242
  %322 = phi i1 [ true, %242 ], [ true, %249 ], [ %319, %318 ], [ true, %253 ], !dbg !4878
  %323 = phi float [ %245, %242 ], [ %245, %249 ], [ %320, %318 ], [ %245, %253 ], !dbg !4879
    #dbg_value(float %323, !4505, !DIExpression(), !4815)
    #dbg_value(i1 %322, !4506, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !4815)
  %324 = getelementptr inbounds nuw i8, ptr %26, i64 48, !dbg !4882
  %325 = load i32, ptr %324, align 4, !dbg !4882
  %326 = load i32, ptr %3, align 4, !dbg !4884
  %327 = icmp eq i32 %325, %326, !dbg !4885
  br i1 %327, label %333, label %328, !dbg !4886

328:                                              ; preds = %321
  store i32 %326, ptr %324, align 4, !dbg !4887
  %329 = load i32, ptr @gGsFrame, align 4, !dbg !4889
  %330 = load float, ptr %2, align 4, !dbg !4890
  %331 = fmul float %330, 1.000000e+02, !dbg !4891
  %332 = fptosi float %331 to i32, !dbg !4892
  call void @Port_Dbg3(ptr noundef nonnull @.str.23, i32 noundef %329, i32 noundef range(i32 0, 16) %17, i32 noundef %332, i32 noundef %326) #7, !dbg !4893
  br label %333, !dbg !4894

333:                                              ; preds = %328, %321
  %334 = load i32, ptr %246, align 4, !dbg !4895
  %335 = icmp eq i32 %334, 0, !dbg !4896
  br i1 %335, label %336, label %342, !dbg !4897

336:                                              ; preds = %333
  %337 = icmp eq i32 %180, 4, !dbg !4898
  %338 = fcmp oge float %244, 0.000000e+00
  %339 = fcmp ole float %244, 8.000000e+00
  %340 = and i1 %338, %339, !dbg !4899
  %341 = select i1 %337, i1 %340, i1 false, !dbg !4899
  br i1 %341, label %342, label %376, !dbg !4899

342:                                              ; preds = %336, %333
  %343 = fadd float %182, 6.000000e+00, !dbg !4900
  store float %343, ptr %183, align 4, !dbg !4902
  %344 = load i32, ptr %3, align 4, !dbg !4903
  %345 = icmp slt i32 %344, 0, !dbg !4905
  %346 = load float, ptr %2, align 4
  %347 = fcmp ult float %343, %346
  %348 = select i1 %345, i1 true, i1 %347, !dbg !4906
  br i1 %348, label %356, label %349, !dbg !4906

349:                                              ; preds = %342
  %350 = call i32 @Port_Case06BreakSupport(ptr noundef nonnull %23, float noundef %182, float noundef %343, i32 noundef %344) #7, !dbg !4907
  %351 = icmp eq i32 %350, 0, !dbg !4908
  br i1 %351, label %356, label %352, !dbg !4909

352:                                              ; preds = %349
  %353 = call i32 @Port_Case06Support(ptr noundef nonnull %23, float noundef %182, ptr noundef nonnull %2, ptr noundef null) #7, !dbg !4910
  %354 = icmp eq i32 %353, 0, !dbg !4911
  br i1 %354, label %355, label %356, !dbg !4912

355:                                              ; preds = %352
  store float %182, ptr %2, align 4, !dbg !4913, !DIAssignID !4914
    #dbg_assign(float %182, !4484, !DIExpression(), !4914, ptr %2, !DIExpression(), !4525)
  br label %356, !dbg !4915

356:                                              ; preds = %355, %352, %349, %342
  %357 = load float, ptr %183, align 4, !dbg !4916
  %358 = load float, ptr %2, align 4, !dbg !4918
  %359 = fcmp ogt float %357, %358, !dbg !4919
  br i1 %359, label %360, label %361, !dbg !4920

360:                                              ; preds = %356
  store float %358, ptr %183, align 4, !dbg !4921
  br label %361, !dbg !4922

361:                                              ; preds = %360, %356
  %362 = phi float [ %358, %360 ], [ %357, %356 ], !dbg !4923
  %363 = fcmp oeq float %362, %358, !dbg !4925
  br i1 %363, label %364, label %404, !dbg !4926

364:                                              ; preds = %361
  %365 = fadd float %358, 0xBFB9999980000000, !dbg !4927
  %366 = fcmp olt float %182, %365, !dbg !4928
  %367 = fadd float %358, 0x3FB9999980000000
  %368 = fcmp ogt float %182, %367
  %369 = or i1 %366, %368, !dbg !4929
  br i1 %369, label %370, label %404, !dbg !4929

370:                                              ; preds = %364
  %371 = load i32, ptr @gGsFrame, align 4, !dbg !4930
  %372 = fmul float %358, 1.000000e+02, !dbg !4931
  %373 = fptosi float %372 to i32, !dbg !4932
  %374 = fmul float %182, 1.000000e+02, !dbg !4933
  %375 = fptosi float %374 to i32, !dbg !4934
  call void @Port_Dbg3(ptr noundef nonnull @.str.24, i32 noundef %371, i32 noundef range(i32 0, 16) %17, i32 noundef %373, i32 noundef %375) #7, !dbg !4935
  br label %404, !dbg !4935

376:                                              ; preds = %336
  br i1 %322, label %386, label %377, !dbg !4936

377:                                              ; preds = %376
  %378 = fcmp ogt float %323, %182, !dbg !4937
  %379 = fadd float %182, 8.000000e+00, !dbg !4940
  %380 = fcmp olt float %323, %379, !dbg !4940
  %381 = select i1 %380, float %323, float %379, !dbg !4940
  %382 = select i1 %378, float %381, float %182, !dbg !4940
  store float %382, ptr %183, align 4, !dbg !4941
  %383 = load float, ptr %2, align 4, !dbg !4942
  %384 = fcmp ogt float %382, %383, !dbg !4944
  br i1 %384, label %385, label %404, !dbg !4945

385:                                              ; preds = %377
  store float %383, ptr %183, align 4, !dbg !4946
  br label %404, !dbg !4947

386:                                              ; preds = %376
  %387 = fcmp ogt float %244, 8.000000e+00, !dbg !4948
  br i1 %387, label %388, label %404, !dbg !4949

388:                                              ; preds = %386
  %389 = load float, ptr %2, align 4, !dbg !4950
  %390 = fmul float %244, 0x3FECCCCCC0000000, !dbg !4951
  %391 = fsub float %389, %390, !dbg !4952
    #dbg_value(float %391, !4520, !DIExpression(), !4953)
  %392 = load float, ptr %183, align 4, !dbg !4954
  %393 = fcmp ogt float %392, %391, !dbg !4956
  br i1 %393, label %394, label %399, !dbg !4957

394:                                              ; preds = %388
  %395 = fadd float %391, 6.000000e+00, !dbg !4958
  %396 = fcmp ogt float %182, %395, !dbg !4961
  %397 = fadd float %182, -6.000000e+00, !dbg !4962
  %398 = select i1 %396, float %397, float %391, !dbg !4962
  store float %398, ptr %183, align 4, !dbg !4963
  br label %399, !dbg !4964

399:                                              ; preds = %394, %388
  %400 = phi float [ %392, %388 ], [ %398, %394 ], !dbg !4966
  %401 = fadd float %182, 1.200000e+01, !dbg !4964
  %402 = fcmp ogt float %400, %401, !dbg !4967
  br i1 %402, label %403, label %404, !dbg !4968

403:                                              ; preds = %399
  store float %401, ptr %183, align 4, !dbg !4969
  br label %404, !dbg !4970

404:                                              ; preds = %403, %399, %386, %385, %377, %370, %364, %361, %239, %238, %234, %213
  %405 = getelementptr inbounds nuw i8, ptr %26, i64 56, !dbg !4971
  store float %184, ptr %405, align 4, !dbg !4972
  br label %406, !dbg !4973

406:                                              ; preds = %404, %189
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !4973
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !4973
  br label %408, !dbg !4974

407:                                              ; preds = %176
  store i32 0, ptr %110, align 4, !dbg !4975
  br label %408

408:                                              ; preds = %407, %406, %173, %161, %158, %155
    #dbg_value(i64 0, !4535, !DIExpression(), !4579)
  %409 = load float, ptr addrspace(271) %24, align 4, !dbg !4976
  store float %409, ptr %26, align 4, !dbg !4978
    #dbg_value(i64 1, !4535, !DIExpression(), !4579)
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !4979
  %411 = load float, ptr addrspace(271) %410, align 4, !dbg !4980
  %412 = getelementptr inbounds nuw i8, ptr %26, i64 4, !dbg !4981
  store float %411, ptr %412, align 4, !dbg !4982
    #dbg_value(i64 2, !4535, !DIExpression(), !4579)
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !4979
  %414 = load float, ptr addrspace(271) %413, align 4, !dbg !4983
  %415 = getelementptr inbounds nuw i8, ptr %26, i64 8, !dbg !4981
  store float %414, ptr %415, align 4, !dbg !4984
    #dbg_value(i64 3, !4535, !DIExpression(), !4579)
  %416 = load i32, ptr @gGsFrame, align 4, !dbg !4985
  %417 = getelementptr inbounds nuw i8, ptr %26, i64 12, !dbg !4986
  store i32 %416, ptr %417, align 4, !dbg !4987
  store i32 1, ptr %27, align 4, !dbg !4988
  br label %418, !dbg !4989

418:                                              ; preds = %14, %408
  call void @BtlChar_PoseToObj(ptr noundef nonnull %0, i32 noundef 0) #7, !dbg !4990
  call void @BtlObjPose_CalcMatrices(ptr noundef %6) #7, !dbg !4991
  br label %419, !dbg !4992

419:                                              ; preds = %418, %1
  ret void, !dbg !4993
}

; Function Attrs: noimplicitfloat
declare !dbg !4994 dso_local i32 @Port_StoryScenePlacementOwned(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4995 dso_local void @BtlColl_UpdateGround(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateCamera(ptr noundef %0) local_unnamed_addr #0 !dbg !4996 {
    #dbg_value(ptr %0, !4998, !DIExpression(), !5005)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !5006
    #dbg_value(ptr addrspace(271) poison, !4999, !DIExpression(), !5005)
  %3 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !5007
  %4 = icmp eq i32 %3, 0, !dbg !5008
  br i1 %4, label %5, label %10, !dbg !5009

5:                                                ; preds = %1
  tail call void @ChrCam_StartCut(ptr noundef %0) #7, !dbg !5010
  tail call void @ChrCam_UpdateDemo(ptr noundef %0) #7, !dbg !5011
  %6 = load i32, ptr %0, align 8, !dbg !5012
  store i32 %6, ptr @gPortCamOf, align 4, !dbg !5014
  tail call void @ChrCam_UpdateInput(ptr noundef nonnull %0) #7, !dbg !5015
  store i32 -1, ptr @gPortCamOf, align 4, !dbg !5016
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #7, !dbg !5017
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 48, !dbg !5018
    #dbg_value(ptr %8, !5000, !DIExpression(), !5019)
    #dbg_value(ptr addrspace(271) poison, !5004, !DIExpression(), !5019)
  tail call void @BtlObj_SetMoveVec(ptr noundef %2, ptr noundef nonnull %8) #7, !dbg !5020
  tail call void @BtlObj_UpdateChains(ptr noundef %2) #7, !dbg !5021
  tail call void @BtlChar_UpdateHead(ptr noundef nonnull %0) #7, !dbg !5022
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %2) #7, !dbg !5023
  %9 = load i32, ptr %0, align 8, !dbg !5024
  tail call void @Port_StoryFxFrame(i32 noundef %9) #7, !dbg !5026
  tail call void @BtlFx_UpdateAll(ptr noundef nonnull %0) #7, !dbg !5027
  tail call void @BtlObjHit_BuildVolumes(ptr noundef %2) #7, !dbg !5028
  br label %10, !dbg !5029

10:                                               ; preds = %5, %1
  ret void, !dbg !5030
}

; Function Attrs: noimplicitfloat
declare !dbg !5031 dso_local void @ChrCam_StartCut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5032 dso_local void @ChrCam_UpdateDemo(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5033 dso_local void @ChrCam_UpdateInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5034 dso_local void @BtlObj_SetMoveVec(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5035 dso_local void @BtlObj_UpdateChains(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5036 dso_local void @BtlChar_UpdateHead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5037 dso_local void @Port_StoryFxFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5038 dso_local void @BtlFx_UpdateAll(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5039 dso_local void @BtlObjHit_BuildVolumes(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateStage10(ptr noundef %0) local_unnamed_addr #0 !dbg !5040 {
    #dbg_value(ptr %0, !5042, !DIExpression(), !5043)
  %2 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !5044
  %3 = icmp eq i32 %2, 0, !dbg !5046
  br i1 %3, label %4, label %5, !dbg !5047

4:                                                ; preds = %1
  tail call void @BtlChar_SetStage(ptr noundef %0, i32 noundef 10) #7, !dbg !5048
  tail call void @BtlPartner_UpdateEvents(ptr noundef %0) #7, !dbg !5050
  tail call void @BtlFx_UpdateAfterHits(ptr noundef %0) #7, !dbg !5051
  br label %5, !dbg !5052

5:                                                ; preds = %4, %1
  ret void, !dbg !5053
}

; Function Attrs: noimplicitfloat
declare !dbg !5054 dso_local void @BtlPartner_UpdateEvents(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5055 dso_local void @BtlFx_UpdateAfterHits(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_PostScene(ptr noundef %0) local_unnamed_addr #0 !dbg !5056 {
    #dbg_value(ptr %0, !5058, !DIExpression(), !5060)
  %2 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !5061
  %3 = icmp eq i32 %2, 0, !dbg !5063
  br i1 %3, label %4, label %49, !dbg !5064

4:                                                ; preds = %1
  tail call void @BtlChar_ObjToPose(ptr noundef %0) #7, !dbg !5065
  %5 = load i32, ptr %0, align 8, !dbg !5066
  store i32 %5, ptr @gPortCamOf, align 4, !dbg !5068
  tail call void @ChrCam_Update(ptr noundef nonnull %0) #7, !dbg !5069
  store i32 -1, ptr @gPortCamOf, align 4, !dbg !5070
  tail call void @BtlFx_UpdatePostScene(ptr noundef nonnull %0) #7, !dbg !5071
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #7, !dbg !5072
  %7 = load i32, ptr %6, align 4, !dbg !5074
  %8 = icmp slt i32 %7, 10000, !dbg !5075
  %9 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #7, !dbg !5076
  br i1 %8, label %10, label %27, !dbg !5077

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 36, !dbg !5078
  store i32 1, ptr %11, align 4, !dbg !5080
  %12 = tail call i32 @BtlParam_GetUnk0(ptr noundef nonnull %0) #7, !dbg !5081
  %13 = and i32 %12, 128, !dbg !5083
  %14 = icmp eq i32 %13, 0, !dbg !5084
  br i1 %14, label %15, label %26, !dbg !5085

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3604, !dbg !5086
  %17 = load i32, ptr %16, align 4, !dbg !5086
  %18 = icmp slt i32 %17, 1, !dbg !5087
  br i1 %18, label %19, label %26, !dbg !5088

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 3608, !dbg !5089
  %21 = load i32, ptr %20, align 8, !dbg !5089
  %22 = icmp slt i32 %21, 1, !dbg !5090
  br i1 %22, label %23, label %26, !dbg !5091

23:                                               ; preds = %19
  %24 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 6) #7, !dbg !5092
  %25 = icmp eq i32 %24, 0, !dbg !5093
  br i1 %25, label %29, label %26, !dbg !5094

26:                                               ; preds = %23, %19, %15, %10
  br label %29

27:                                               ; preds = %4
  %28 = getelementptr inbounds nuw i8, ptr %9, i64 40, !dbg !5095
  store i32 0, ptr %28, align 4, !dbg !5097
  br label %29

29:                                               ; preds = %23, %26, %27
  %30 = phi i64 [ 36, %27 ], [ 40, %26 ], [ 40, %23 ]
  %31 = phi i32 [ 0, %27 ], [ 0, %26 ], [ 1, %23 ]
  %32 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #7, !dbg !5076
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 %30, !dbg !5076
  store i32 %31, ptr %33, align 4, !dbg !5076
  %34 = tail call i32 @BtlOpp_GetPlayer(ptr noundef nonnull %0) #7, !dbg !5098
  %35 = tail call ptr @BtlChar_Get(i32 noundef %34) #7, !dbg !5099
  %36 = addrspacecast ptr %35 to ptr addrspace(271), !dbg !5100
    #dbg_value(ptr addrspace(271) %36, !5059, !DIExpression(), !5060)
  %37 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 151) #7, !dbg !5101
  %38 = icmp eq i32 %37, 0, !dbg !5103
  br i1 %38, label %46, label %39, !dbg !5104

39:                                               ; preds = %29
  %40 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 48) #7, !dbg !5105
  %41 = icmp eq i32 %40, 0, !dbg !5108
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 3888, !dbg !5109
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !5109
  br i1 %41, label %44, label %45, !dbg !5110

44:                                               ; preds = %39
  tail call void @BtlChar_GetSnapDelta(ptr noundef nonnull %0, ptr noundef %43, i32 noundef 1, i32 noundef 4) #7, !dbg !5111
  br label %49, !dbg !5113

45:                                               ; preds = %39
  tail call void @Vec4_SetZero(ptr noundef %43) #7, !dbg !5114
  br label %49

46:                                               ; preds = %29
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 3888, !dbg !5116
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !5118
  tail call void @Vec4_SetZero(ptr noundef %48) #7, !dbg !5119
  br label %49

49:                                               ; preds = %46, %45, %44, %1
  ret void, !dbg !5120
}

; Function Attrs: noimplicitfloat
declare !dbg !5121 dso_local void @ChrCam_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5122 dso_local void @BtlFx_UpdatePostScene(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5123 dso_local i32 @BtlParam_GetUnk0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5124 dso_local void @BtlChar_GetSnapDelta(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5127 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_UpdateLate(ptr noundef %0) local_unnamed_addr #0 !dbg !5128 {
    #dbg_value(ptr %0, !5130, !DIExpression(), !5132)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #7, !dbg !5133
    #dbg_value(ptr addrspace(271) poison, !5131, !DIExpression(), !5132)
  %3 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !5134
  %4 = icmp eq i32 %3, 0, !dbg !5136
  br i1 %4, label %5, label %14, !dbg !5137

5:                                                ; preds = %1
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5138
    #dbg_value(ptr addrspace(271) %6, !5131, !DIExpression(), !5132)
  tail call void @BtlFx_UpdateLate(ptr noundef %0) #7, !dbg !5139
  tail call void @BtlChar_StopVoiceOnFlag(ptr noundef %0) #7, !dbg !5140
  tail call void @BtlCharSnd_PlayTechSounds(ptr noundef %0) #7, !dbg !5141
  tail call void @BtlMove_UpdateAnimVoice(ptr noundef %0) #7, !dbg !5142
  tail call void @BtlStat_ClearFrameMods(ptr noundef %0) #7, !dbg !5143
  %7 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef %0) #7, !dbg !5144
  %8 = icmp eq i32 %7, 0, !dbg !5146
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5728, !dbg !5147
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !5147
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 98344, !dbg !5147
  br i1 %8, label %13, label %12, !dbg !5148

12:                                               ; preds = %5
  store i32 1, ptr addrspace(271) %11, align 4, !dbg !5149
  tail call void @BtlStat_SetFrameMod(ptr noundef %0, i32 noundef 0, i32 noundef -10, i32 noundef 1) #7, !dbg !5151
  tail call void @BtlStat_SetFrameMod(ptr noundef %0, i32 noundef 1, i32 noundef -10, i32 noundef 1) #7, !dbg !5152
  tail call void @BtlStat_SetFrameMod(ptr noundef %0, i32 noundef 2, i32 noundef -10, i32 noundef 1) #7, !dbg !5153
  tail call void @BtlStat_SetFrameMod(ptr noundef %0, i32 noundef 3, i32 noundef -10, i32 noundef 1) #7, !dbg !5154
  br label %14, !dbg !5155

13:                                               ; preds = %5
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !5156
  br label %14

14:                                               ; preds = %12, %13, %1
  ret void, !dbg !5158
}

; Function Attrs: noimplicitfloat
declare !dbg !5159 dso_local void @BtlFx_UpdateLate(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5160 dso_local void @BtlChar_StopVoiceOnFlag(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5161 dso_local void @BtlCharSnd_PlayTechSounds(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5162 dso_local void @BtlMove_UpdateAnimVoice(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5163 dso_local void @BtlStat_ClearFrameMods(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5164 dso_local void @BtlStat_SetFrameMod(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_EndFrame(ptr noundef %0) local_unnamed_addr #0 !dbg !5167 {
    #dbg_value(ptr %0, !5169, !DIExpression(), !5172)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #7, !dbg !5173
    #dbg_value(ptr addrspace(271) poison, !5170, !DIExpression(), !5172)
  %3 = tail call i32 @BtlChar_IsFrozen(ptr noundef %0) #7, !dbg !5174
  %4 = icmp eq i32 %3, 0, !dbg !5176
  br i1 %4, label %5, label %16, !dbg !5177

5:                                                ; preds = %1
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5178
    #dbg_value(ptr addrspace(271) %6, !5170, !DIExpression(), !5172)
  tail call fastcc void @Port_FusionCombatTrace(ptr noundef %0, ptr noundef nonnull @.str.4) #9, !dbg !5179
  tail call void @BtlChar_SetStage(ptr noundef %0, i32 noundef 11) #7, !dbg !5180
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 36) #7, !dbg !5181
  %8 = icmp eq i32 %7, 0, !dbg !5183
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !5184
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !5184
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !5184
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !5184
  br i1 %8, label %13, label %14, !dbg !5185

13:                                               ; preds = %5
  tail call void @BtlChar_GetSnapDelta(ptr noundef %0, ptr noundef %10, i32 noundef 0, i32 noundef 1) #7, !dbg !5186
  tail call void @BtlChar_GetMoveSince(ptr noundef %0, ptr noundef %12, i32 noundef 0) #7, !dbg !5188
  br label %15, !dbg !5189

14:                                               ; preds = %5
  tail call void @Vec4_SetZero(ptr noundef %10) #7, !dbg !5190
  tail call void @Vec4_SetZero(ptr noundef %12) #7, !dbg !5192
  br label %15

15:                                               ; preds = %14, %13
  tail call void @BtlChar_RaiseEvents(ptr noundef %0) #9, !dbg !5193
  tail call void @BtlChar_UpdateVibration(ptr noundef %0) #7, !dbg !5194
  tail call void @BtlChar_SetStage(ptr noundef %0, i32 noundef 12) #7, !dbg !5195
  br label %16, !dbg !5196

16:                                               ; preds = %1, %15
  ret void, !dbg !5197
}

; Function Attrs: noimplicitfloat
declare !dbg !5198 dso_local void @BtlChar_GetMoveSince(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5201 dso_local void @BtlChar_UpdateVibration(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_AllocAll(i32 noundef %0) local_unnamed_addr #0 !dbg !5202 {
    #dbg_value(i32 %0, !5204, !DIExpression(), !5205)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 640, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !5206
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5207
  store ptr addrspace(271) %3, ptr @gBtlChars, align 4, !dbg !5208
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 640) #7, !dbg !5209
  %5 = mul nsw i32 %0, 5632, !dbg !5210
  %6 = tail call ptr @Heap_Alloc(i32 noundef %5, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !5211
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !5212
  %8 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5213
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !5214
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !5215
  %10 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5216
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !5217
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !5217
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !5216
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef %5) #7, !dbg !5218
  %15 = mul nsw i32 %0, 52, !dbg !5219
  %16 = tail call ptr @Heap_Alloc(i32 noundef %15, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !5220
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !5221
  %18 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5222
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !5223
  store ptr addrspace(271) %17, ptr addrspace(271) %19, align 8, !dbg !5224
  %20 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5225
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !5226
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 8, !dbg !5226
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !5225
  %24 = tail call ptr @memset(ptr noundef %23, i32 noundef 0, i32 noundef %15) #7, !dbg !5227
  %25 = tail call ptr @Heap_Alloc(i32 noundef %15, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !5228
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !5229
  %27 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5230
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 12, !dbg !5231
  store ptr addrspace(271) %26, ptr addrspace(271) %28, align 4, !dbg !5232
  %29 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5233
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !5234
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !5234
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !5233
  %33 = tail call ptr @memset(ptr noundef %32, i32 noundef 0, i32 noundef %15) #7, !dbg !5235
  %34 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5236
  store i32 %0, ptr addrspace(271) %34, align 8, !dbg !5237
  %35 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !5238
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !5239
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !5238
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !5240
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !5240
  %40 = lshr i32 %39, 2, !dbg !5241
  %41 = getelementptr inbounds nuw i32, ptr addrspace(271) %37, i32 %40, !dbg !5242
  %42 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5243
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 32, !dbg !5244
  store ptr addrspace(271) %41, ptr addrspace(271) %43, align 8, !dbg !5245
  %44 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !5246
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !5247
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !5246
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !5248
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !5248
  %49 = lshr i32 %48, 2, !dbg !5249
  %50 = getelementptr inbounds nuw i32, ptr addrspace(271) %46, i32 %49, !dbg !5250
  %51 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5251
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 36, !dbg !5251
  store ptr addrspace(271) %50, ptr addrspace(271) %52, align 4, !dbg !5252
  %53 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !5253
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !5254
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !5253
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 24, !dbg !5255
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !5255
  %58 = lshr i32 %57, 2, !dbg !5256
  %59 = getelementptr inbounds nuw i32, ptr addrspace(271) %55, i32 %58, !dbg !5257
  %60 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5258
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 40, !dbg !5258
  store ptr addrspace(271) %59, ptr addrspace(271) %61, align 8, !dbg !5259
  %62 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !5260
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 4, !dbg !5261
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !5260
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 28, !dbg !5262
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !5262
  %67 = lshr i32 %66, 2, !dbg !5263
  %68 = getelementptr inbounds nuw i32, ptr addrspace(271) %64, i32 %67, !dbg !5264
  %69 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5265
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 44, !dbg !5265
  store ptr addrspace(271) %68, ptr addrspace(271) %70, align 4, !dbg !5266
  %71 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !5267
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !5268
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !5267
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 32, !dbg !5269
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !5269
  %76 = lshr i32 %75, 2, !dbg !5270
  %77 = getelementptr inbounds nuw i32, ptr addrspace(271) %73, i32 %76, !dbg !5271
  %78 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5272
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 48, !dbg !5272
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 8, !dbg !5273
  %80 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !5274
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !5275
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !5274
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 36, !dbg !5276
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !5276
  %85 = lshr i32 %84, 2, !dbg !5277
  %86 = getelementptr inbounds nuw i32, ptr addrspace(271) %82, i32 %85, !dbg !5278
  %87 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5279
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 52, !dbg !5279
  store ptr addrspace(271) %86, ptr addrspace(271) %88, align 4, !dbg !5280
  %89 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5281
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 48, !dbg !5281
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 8, !dbg !5281
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !5281
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 52, !dbg !5283
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !5283
  %95 = ptrtoint ptr addrspace(271) %94 to i32, !dbg !5284
  %96 = zext i32 %95 to i64, !dbg !5284
  %97 = ptrtoint ptr addrspace(271) %91 to i32, !dbg !5284
  %98 = zext i32 %97 to i64, !dbg !5284
  %99 = sub nsw i64 %96, %98, !dbg !5284
  %100 = sdiv i64 %99, 16, !dbg !5285
  %101 = trunc nsw i64 %100 to i32, !dbg !5286
  tail call void @Port_Beta8ApplyMemberStats(ptr noundef %92, i32 noundef %101) #7, !dbg !5287
  %102 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5288
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 48, !dbg !5288
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 8, !dbg !5288
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !5288
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 52, !dbg !5290
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !5290
  %108 = ptrtoint ptr addrspace(271) %107 to i32, !dbg !5291
  %109 = zext i32 %108 to i64, !dbg !5291
  %110 = ptrtoint ptr addrspace(271) %104 to i32, !dbg !5291
  %111 = zext i32 %110 to i64, !dbg !5291
  %112 = sub nsw i64 %109, %111, !dbg !5291
  %113 = sdiv i64 %112, 16, !dbg !5292
  %114 = trunc nsw i64 %113 to i32, !dbg !5293
  %115 = tail call ptr @Port_Beta8MultiverseGaugeRows(ptr noundef %105, i32 noundef %114) #7, !dbg !5294
  %116 = addrspacecast ptr %115 to ptr addrspace(271), !dbg !5295
  %117 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5296
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 48, !dbg !5296
  store ptr addrspace(271) %116, ptr addrspace(271) %118, align 8, !dbg !5297
  tail call void @BtlChar_ResetAll() #9, !dbg !5298
  tail call void @BtlCharSnd_Init() #7, !dbg !5299
  ret void, !dbg !5300
}

; Function Attrs: noimplicitfloat
declare !dbg !5301 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5305 dso_local void @Port_Beta8ApplyMemberStats(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5306 dso_local ptr @Port_Beta8MultiverseGaugeRows(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_ResetAll() local_unnamed_addr #0 !dbg !401 {
  %1 = alloca i32, align 4, !DIAssignID !5309
    #dbg_assign(i1 poison, !415, !DIExpression(), !5309, ptr %1, !DIExpression(), !5310)
  %2 = alloca i32, align 4, !DIAssignID !5311
    #dbg_assign(i1 poison, !417, !DIExpression(), !5311, ptr %2, !DIExpression(), !5310)
  %3 = alloca i32, align 4, !DIAssignID !5312
    #dbg_assign(i1 poison, !418, !DIExpression(), !5312, ptr %3, !DIExpression(), !5310)
  tail call void @Port_StorySbcReleaseRetained() #7, !dbg !5313
  tail call void @Port_FusionClockReset() #7, !dbg !5315
  tail call void @Port_ExtraRoundReset() #7, !dbg !5317
  tail call void @Port_TakeoverReset() #7, !dbg !5318
  tail call void @Port_TrainingHealthReset() #7, !dbg !5320
  tail call void @Port_AssistReset() #7, !dbg !5322
  tail call void @Port_ReviveReset() #7, !dbg !5324
  tail call void @Port_CpuTacticsReset() #7, !dbg !5326
    #dbg_value(i32 0, !405, !DIExpression(), !5328)
  %4 = tail call i32 @BtlChar_GetCount() #7, !dbg !5329
  %5 = icmp sgt i32 %4, 0, !dbg !5331
  br i1 %5, label %6, label %12, !dbg !5332

6:                                                ; preds = %0, %6
  %7 = phi i32 [ %9, %6 ], [ 0, %0 ]
    #dbg_value(i32 %7, !405, !DIExpression(), !5328)
  %8 = tail call ptr @BtlChar_Get(i32 noundef %7) #7, !dbg !5333
  tail call void @BtlPartner_Release(ptr noundef %8) #7, !dbg !5335
  %9 = add nuw nsw i32 %7, 1, !dbg !5336
    #dbg_value(i32 %9, !405, !DIExpression(), !5328)
  %10 = tail call i32 @BtlChar_GetCount() #7, !dbg !5329
  %11 = icmp slt i32 %9, %10, !dbg !5337
  br i1 %11, label %6, label %12, !dbg !5338, !llvm.loop !5339

12:                                               ; preds = %6, %0
  tail call void @Port_ScenarioRoundReset() #7, !dbg !5342
  tail call void @Port_StoryCombatReset() #7, !dbg !5344
  %13 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5345
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !5346
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !5347
  %15 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5348
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 24, !dbg !5349
  store i32 0, ptr addrspace(271) %16, align 8, !dbg !5350
  %17 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5351
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !5352
  store i32 0, ptr addrspace(271) %18, align 8, !dbg !5353
  %19 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5354
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 28, !dbg !5355
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !5356
  %21 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5357
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 160, !dbg !5358
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !5357
  %24 = tail call ptr @memset(ptr noundef %23, i32 noundef 0, i32 noundef 144) #7, !dbg !5359
  %25 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5360
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 312, !dbg !5361
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !5360
  %28 = tail call ptr @memset(ptr noundef %27, i32 noundef 0, i32 noundef 320) #7, !dbg !5362
  %29 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5363
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 64, !dbg !5364
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !5363
  %32 = tail call ptr @memset(ptr noundef %31, i32 noundef 0, i32 noundef 96) #7, !dbg !5365
  %33 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5366
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !5367
  store i64 0, ptr addrspace(271) %34, align 8, !dbg !5368
  %35 = tail call i32 @BtlChar_GetCount() #7, !dbg !5369
  %36 = mul nsw i32 %35, 5632, !dbg !5370
    #dbg_value(i32 %36, !408, !DIExpression(), !5371)
  %37 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5372
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 4, !dbg !5373
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !5374
    #dbg_value(ptr addrspace(271) %39, !410, !DIExpression(), !5371)
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !5375
  %41 = tail call ptr @memset(ptr noundef %40, i32 noundef 0, i32 noundef %36) #7, !dbg !5376
  tail call void @BtlChange_Reset() #7, !dbg !5377
  tail call void @BtlReplay_ResetViewer() #7, !dbg !5378
    #dbg_value(i32 0, !405, !DIExpression(), !5328)
  %42 = tail call i32 @BtlChar_GetCount() #7, !dbg !5379
  %43 = icmp sgt i32 %42, 0, !dbg !5380
  br i1 %43, label %44, label %165, !dbg !5381

44:                                               ; preds = %12, %159
  %45 = phi i32 [ %162, %159 ], [ 0, %12 ]
    #dbg_value(i32 %45, !405, !DIExpression(), !5328)
  %46 = call ptr @BtlChar_Get(i32 noundef %45) #7, !dbg !5382
  %47 = addrspacecast ptr %46 to ptr addrspace(271), !dbg !5383
    #dbg_value(ptr addrspace(271) %47, !406, !DIExpression(), !5328)
  store i32 %45, ptr addrspace(271) %47, align 8, !dbg !5384
  %48 = call i32 @BattleSide_GetPad(i32 noundef %45) #7, !dbg !5385
    #dbg_value(i32 %48, !407, !DIExpression(), !5328)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 8, !dbg !5386
  store i32 %45, ptr addrspace(271) %49, align 8, !dbg !5387
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 4, !dbg !5388
  store i32 %48, ptr addrspace(271) %50, align 4, !dbg !5389
  %51 = icmp samesign ugt i32 %45, 1, !dbg !5390
  br i1 %51, label %52, label %58, !dbg !5392

52:                                               ; preds = %44
  store i32 1, ptr addrspace(271) %49, align 8, !dbg !5393
  %53 = add nsw i32 %45, -2, !dbg !5395
  %54 = call i32 @Port_FightPad(i32 noundef %53) #7, !dbg !5397
  %55 = icmp sgt i32 %54, -1, !dbg !5398
  br i1 %55, label %56, label %58, !dbg !5399

56:                                               ; preds = %52
  %57 = call i32 @Port_FightPad(i32 noundef %53) #7, !dbg !5400
  store i32 %57, ptr addrspace(271) %50, align 4, !dbg !5402
  br label %58, !dbg !5403

58:                                               ; preds = %52, %56, %44
  call void @BtlChar_BindObject(ptr noundef %46) #9, !dbg !5404
  call void @BtlChar_Reset(ptr noundef %46) #9, !dbg !5405
  %59 = call ptr @BtlMember_GetActiveGauge(ptr noundef %46) #7, !dbg !5406
  %60 = addrspacecast ptr %59 to ptr addrspace(271), !dbg !5407
    #dbg_value(ptr addrspace(271) %60, !411, !DIExpression(), !5408)
  %61 = call i32 @Port_ScenarioWeak(i32 noundef %45) #7, !dbg !5409
  %62 = icmp eq i32 %61, 0, !dbg !5411
  br i1 %62, label %67, label %63, !dbg !5412

63:                                               ; preds = %58
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !5413
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !5413
  %66 = call i32 @llvm.smin.i32(i32 %65, i32 25000), !dbg !5414
  store i32 %66, ptr addrspace(271) %60, align 4, !dbg !5415
  br label %67, !dbg !5416

67:                                               ; preds = %63, %58
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !5417
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !5417
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !5417
  %68 = call i32 @Port_StoryTune(i32 noundef %45, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3) #7, !dbg !5418
  %69 = icmp eq i32 %68, 0, !dbg !5419
  br i1 %69, label %132, label %70, !dbg !5420

70:                                               ; preds = %67
  %71 = call ptr @BtlMember_GetActive(ptr noundef %46) #7, !dbg !5421
  %72 = addrspacecast ptr %71 to ptr addrspace(271), !dbg !5422
    #dbg_value(ptr addrspace(271) %72, !420, !DIExpression(), !5423)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !5424
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !5424
  %75 = sext i32 %74 to i64, !dbg !5425
  %76 = load i32, ptr %1, align 4, !dbg !5426
  %77 = sext i32 %76 to i64, !dbg !5426
  %78 = mul nsw i64 %77, %75, !dbg !5427
  %79 = freeze i64 %78, !dbg !5428
  %80 = sdiv i64 %79, 100, !dbg !5428
    #dbg_value(i64 %80, !423, !DIExpression(), !5423)
  %81 = add nsw i64 %80, 500, !dbg !5429
  %82 = srem i64 %81, 1000, !dbg !5430
  %83 = sub nsw i64 %81, %82, !dbg !5430
    #dbg_value(i64 %83, !423, !DIExpression(), !5423)
  %84 = call i64 @llvm.smax.i64(i64 %83, i64 10000), !dbg !5431
    #dbg_value(i64 %84, !423, !DIExpression(), !5423)
  %85 = call i64 @llvm.umin.i64(i64 %84, i64 2000000000), !dbg !5433
    #dbg_value(i64 %85, !423, !DIExpression(), !5423)
  %86 = trunc nuw nsw i64 %85 to i32, !dbg !5435
  store i32 %86, ptr addrspace(271) %73, align 4, !dbg !5436
  store i32 %86, ptr addrspace(271) %60, align 4, !dbg !5437
    #dbg_value(i64 0, !419, !DIExpression(), !5310)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 16, !dbg !5438
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !5438
  %89 = load i32, ptr %2, align 4, !dbg !5439
  %90 = add nsw i32 %89, %88, !dbg !5440
    #dbg_value(i32 %90, !424, !DIExpression(), !5441)
  %91 = call i32 @Port_StoryChapter() #7, !dbg !5442
  %92 = load i32, ptr %2, align 4
  %93 = icmp slt i32 %91, 0, !dbg !5445
  %94 = select i1 %93, i32 %90, i32 %92, !dbg !5445
    #dbg_value(i32 %94, !424, !DIExpression(), !5441)
  %95 = call i32 @llvm.smax.i32(i32 %94, i32 -20), !dbg !5446
  %96 = call i32 @llvm.smin.i32(i32 %95, i32 40), !dbg !5446
  store i32 %96, ptr addrspace(271) %87, align 4, !dbg !5447
    #dbg_value(i64 1, !419, !DIExpression(), !5310)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 32, !dbg !5438
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !5438
  %99 = load i32, ptr %2, align 4, !dbg !5439
  %100 = add nsw i32 %99, %98, !dbg !5448
    #dbg_value(i32 %100, !424, !DIExpression(), !5441)
  %101 = call i32 @Port_StoryChapter() #7, !dbg !5442
  %102 = load i32, ptr %2, align 4
  %103 = icmp slt i32 %101, 0, !dbg !5449
  %104 = select i1 %103, i32 %100, i32 %102, !dbg !5449
    #dbg_value(i32 %104, !424, !DIExpression(), !5441)
  %105 = call i32 @llvm.smax.i32(i32 %104, i32 -20), !dbg !5450
  %106 = call i32 @llvm.smin.i32(i32 %105, i32 40), !dbg !5450
  store i32 %106, ptr addrspace(271) %97, align 4, !dbg !5451
    #dbg_value(i64 2, !419, !DIExpression(), !5310)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 36, !dbg !5438
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !5438
  %109 = load i32, ptr %2, align 4, !dbg !5439
  %110 = add nsw i32 %109, %108, !dbg !5452
    #dbg_value(i32 %110, !424, !DIExpression(), !5441)
  %111 = call i32 @Port_StoryChapter() #7, !dbg !5442
  %112 = load i32, ptr %2, align 4
  %113 = icmp slt i32 %111, 0, !dbg !5453
  %114 = select i1 %113, i32 %110, i32 %112, !dbg !5453
    #dbg_value(i32 %114, !424, !DIExpression(), !5441)
  %115 = call i32 @llvm.smax.i32(i32 %114, i32 -20), !dbg !5454
  %116 = call i32 @llvm.smin.i32(i32 %115, i32 40), !dbg !5454
  store i32 %116, ptr addrspace(271) %107, align 4, !dbg !5455
    #dbg_value(i64 3, !419, !DIExpression(), !5310)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 20, !dbg !5456
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !5456
  %119 = load i32, ptr %3, align 4, !dbg !5457
  %120 = add nsw i32 %119, %118, !dbg !5458
    #dbg_value(i32 %120, !427, !DIExpression(), !5459)
  %121 = call i32 @Port_StoryChapter() #7, !dbg !5460
  %122 = load i32, ptr %3, align 4
  %123 = icmp slt i32 %121, 0, !dbg !5463
  %124 = select i1 %123, i32 %120, i32 %122, !dbg !5463
    #dbg_value(i32 %124, !427, !DIExpression(), !5459)
  %125 = call i32 @llvm.smax.i32(i32 %124, i32 -20), !dbg !5464
  %126 = call i32 @llvm.smin.i32(i32 %125, i32 40), !dbg !5464
  store i32 %126, ptr addrspace(271) %117, align 4, !dbg !5465
  %127 = load i32, ptr %3, align 4, !dbg !5466
    #dbg_value(i32 %127, !429, !DIExpression(), !5467)
  %128 = load i32, ptr %2, align 4, !dbg !5468
    #dbg_value(i32 %128, !431, !DIExpression(), !5467)
  %129 = load i32, ptr addrspace(271) %73, align 4, !dbg !5469
    #dbg_value(i32 %129, !432, !DIExpression(), !5467)
    #dbg_value(i32 %45, !433, !DIExpression(), !5467)
    #dbg_value(ptr @.str.5, !434, !DIExpression(), !5467)
  %130 = call ptr @__acrt_iob_func(i32 noundef 2) #7, !dbg !5470
    #dbg_value(ptr %130, !435, !DIExpression(), !5467)
  %131 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %130, ptr noundef nonnull @.str.5, i32 noundef %45, i32 noundef %129, i32 noundef %128, i32 noundef %127) #7, !dbg !5471
  br label %132, !dbg !5472

132:                                              ; preds = %70, %67
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !5473
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !5473
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !5473
  %133 = call i32 @Port_ScenarioBossBuff(i32 noundef %45) #7, !dbg !5474
  %134 = icmp eq i32 %133, 0, !dbg !5475
  br i1 %134, label %159, label %135, !dbg !5476

135:                                              ; preds = %132
  %136 = call ptr @BtlMember_GetActive(ptr noundef %46) #7, !dbg !5477
  %137 = addrspacecast ptr %136 to ptr addrspace(271), !dbg !5478
    #dbg_value(ptr addrspace(271) %137, !449, !DIExpression(), !5479)
    #dbg_value(i64 0, !453, !DIExpression(), !5479)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 16, !dbg !5480
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !5480
    #dbg_value(i32 %139, !454, !DIExpression(DW_OP_plus_uconst, 10, DW_OP_stack_value), !5481)
  %140 = call i32 @llvm.smin.i32(i32 %139, i32 30), !dbg !5482
  %141 = add nsw i32 %140, 10, !dbg !5482
  store i32 %141, ptr addrspace(271) %138, align 4, !dbg !5483
    #dbg_value(i64 1, !453, !DIExpression(), !5479)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 20, !dbg !5480
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !5480
    #dbg_value(i32 %143, !454, !DIExpression(DW_OP_plus_uconst, 10, DW_OP_stack_value), !5481)
  %144 = call i32 @llvm.smin.i32(i32 %143, i32 30), !dbg !5484
  %145 = add nsw i32 %144, 10, !dbg !5484
  store i32 %145, ptr addrspace(271) %142, align 4, !dbg !5485
    #dbg_value(i64 2, !453, !DIExpression(), !5479)
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 32, !dbg !5480
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !5480
    #dbg_value(i32 %147, !454, !DIExpression(DW_OP_plus_uconst, 10, DW_OP_stack_value), !5481)
  %148 = call i32 @llvm.smin.i32(i32 %147, i32 30), !dbg !5486
  %149 = add nsw i32 %148, 10, !dbg !5486
  store i32 %149, ptr addrspace(271) %146, align 4, !dbg !5487
    #dbg_value(i64 3, !453, !DIExpression(), !5479)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 36, !dbg !5480
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !5480
    #dbg_value(i32 %151, !454, !DIExpression(DW_OP_plus_uconst, 10, DW_OP_stack_value), !5481)
  %152 = call i32 @llvm.smin.i32(i32 %151, i32 30), !dbg !5488
  %153 = add nsw i32 %152, 10, !dbg !5488
  store i32 %153, ptr addrspace(271) %150, align 4, !dbg !5489
    #dbg_value(i64 4, !453, !DIExpression(), !5479)
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !5490
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !5491
    #dbg_value(i32 %155, !457, !DIExpression(), !5492)
  %156 = load i32, ptr addrspace(271) %60, align 4, !dbg !5493
    #dbg_value(i32 %156, !459, !DIExpression(), !5492)
    #dbg_value(ptr @.str.6, !460, !DIExpression(), !5492)
  %157 = call ptr @__acrt_iob_func(i32 noundef 2) #7, !dbg !5494
    #dbg_value(ptr %157, !461, !DIExpression(), !5492)
  %158 = call i32 (ptr, ptr, ...) @fprintf(ptr noundef %157, ptr noundef nonnull @.str.6, i32 noundef %156, i32 noundef %155) #7, !dbg !5495
  br label %159, !dbg !5496

159:                                              ; preds = %135, %132
  %160 = call ptr @BtlMember_GetActive(ptr noundef %46) #7, !dbg !5497
  %161 = load i32, ptr %160, align 4, !dbg !5498
    #dbg_value(i32 %161, !462, !DIExpression(), !5499)
    #dbg_value(i32 %45, !464, !DIExpression(), !5499)
  call void @Port_ScenarioObserve(i32 noundef %45, i32 noundef %161) #7, !dbg !5500
  %162 = add nuw nsw i32 %45, 1, !dbg !5501
    #dbg_value(i32 %162, !405, !DIExpression(), !5328)
  %163 = call i32 @BtlChar_GetCount() #7, !dbg !5379
  %164 = icmp slt i32 %162, %163, !dbg !5502
  br i1 %164, label %44, label %165, !dbg !5503, !llvm.loop !5504

165:                                              ; preds = %159, %12
  ret void, !dbg !5507
}

; Function Attrs: noimplicitfloat
declare !dbg !5508 dso_local void @BtlCharSnd_Init() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChar_FreeAll() local_unnamed_addr #0 !dbg !5509 {
  tail call void @Port_StorySbcReleaseRetained() #7, !dbg !5510
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5512
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !5513
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !5513
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !5512
  tail call void @Heap_Free(ptr noundef %4) #7, !dbg !5514
  %5 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5515
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !5516
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !5516
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !5515
  tail call void @Heap_Free(ptr noundef %8) #7, !dbg !5517
  %9 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5518
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !5519
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !5519
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !5518
  tail call void @Heap_Free(ptr noundef %12) #7, !dbg !5520
  %13 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5521
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !5521
  tail call void @Heap_Free(ptr noundef %14) #7, !dbg !5522
  store ptr addrspace(271) null, ptr @gBtlChars, align 4, !dbg !5523
  ret void, !dbg !5524
}

; Function Attrs: noimplicitfloat
declare !dbg !5525 dso_local void @Port_StorySbcReleaseRetained() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5526 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5527 dso_local void @Port_FusionClockReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5528 dso_local void @Port_ExtraRoundReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5529 dso_local void @Port_TakeoverReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5530 dso_local void @Port_TrainingHealthReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5531 dso_local void @Port_AssistReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5532 dso_local void @Port_ReviveReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5533 dso_local void @Port_CpuTacticsReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5534 dso_local void @Port_ScenarioRoundReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5535 dso_local void @Port_StoryCombatReset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5536 dso_local void @BtlChange_Reset() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5537 dso_local void @BtlReplay_ResetViewer() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5538 dso_local i32 @BattleSide_GetPad(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5539 dso_local i32 @Port_StoryChapter() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5540 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5543 dso_local i32 @fprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5548 dso_local i32 @Port_ScenarioBossBuff(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_OnModelLoaded(i32 noundef %0) local_unnamed_addr #0 !dbg !5549 {
    #dbg_value(i32 %0, !5551, !DIExpression(), !5553)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #7, !dbg !5554
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !5555
    #dbg_value(ptr addrspace(271) %3, !5552, !DIExpression(), !5553)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !5556
  br i1 %4, label %12, label %5, !dbg !5558

5:                                                ; preds = %1
  tail call void @BtlChar_OnModelLoaded(ptr noundef %2) #9, !dbg !5559
  %6 = tail call i32 @Port_StoryRetired(i32 noundef %0) #7, !dbg !5561
  %7 = icmp eq i32 %6, 0, !dbg !5564
  br i1 %7, label %8, label %11, !dbg !5565

8:                                                ; preds = %5
  %9 = tail call i32 @Port_StorySceneParked(i32 noundef %0) #7, !dbg !5566
  %10 = icmp eq i32 %9, 0, !dbg !5567
  br i1 %10, label %12, label %11, !dbg !5568

11:                                               ; preds = %8, %5
  tail call void @BtlChange_SetDone(i32 noundef %0) #7, !dbg !5569
  br label %12, !dbg !5569

12:                                               ; preds = %8, %11, %1
  ret void, !dbg !5570
}

; Function Attrs: noimplicitfloat
declare !dbg !5571 dso_local i32 @Port_StoryRetired(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5572 dso_local void @BtlChange_SetDone(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_OnStageLoaded() local_unnamed_addr #0 !dbg !5573 {
    #dbg_value(i32 0, !5575, !DIExpression(), !5576)
  %1 = tail call i32 @BtlChar_GetCount() #7, !dbg !5577
  %2 = icmp sgt i32 %1, 0, !dbg !5579
  br i1 %2, label %3, label %9, !dbg !5580

3:                                                ; preds = %0, %3
  %4 = phi i32 [ %6, %3 ], [ 0, %0 ]
    #dbg_value(i32 %4, !5575, !DIExpression(), !5576)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #7, !dbg !5581
  tail call void @BtlChar_OnStageLoaded(ptr noundef %5) #9, !dbg !5583
  %6 = add nuw nsw i32 %4, 1, !dbg !5584
    #dbg_value(i32 %6, !5575, !DIExpression(), !5576)
  %7 = tail call i32 @BtlChar_GetCount() #7, !dbg !5577
  %8 = icmp slt i32 %6, %7, !dbg !5585
  br i1 %8, label %3, label %9, !dbg !5586, !llvm.loop !5587

9:                                                ; preds = %3, %0
  ret void, !dbg !5590
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_SampleInput() local_unnamed_addr #0 !dbg !5591 {
  %1 = tail call ptr @Battle_GetWork() #7, !dbg !5594
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !5596
  %3 = load i64, ptr %2, align 8, !dbg !5596
  %4 = and i64 %3, 256, !dbg !5597
  %5 = icmp eq i64 %4, 0, !dbg !5598
  br i1 %5, label %6, label %25, !dbg !5599

6:                                                ; preds = %0
  %7 = tail call ptr @Battle_GetWork() #7, !dbg !5600
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !5602
  %9 = load i64, ptr %8, align 8, !dbg !5602
  %10 = and i64 %9, 8192, !dbg !5603
  %11 = icmp eq i64 %10, 0, !dbg !5604
  br i1 %11, label %12, label %25, !dbg !5605

12:                                               ; preds = %6
    #dbg_value(i32 0, !5593, !DIExpression(), !5606)
  %13 = tail call i32 @BtlChar_GetCount() #7, !dbg !5607
  %14 = icmp sgt i32 %13, 0, !dbg !5609
  br i1 %14, label %15, label %25, !dbg !5610

15:                                               ; preds = %12, %21
  %16 = phi i32 [ %22, %21 ], [ 0, %12 ]
    #dbg_value(i32 %16, !5593, !DIExpression(), !5606)
  %17 = tail call ptr @BtlChar_Get(i32 noundef %16) #7, !dbg !5611
    #dbg_value(ptr %17, !3900, !DIExpression(), !5613)
  %18 = tail call i32 @BtlChar_IsFrozen(ptr noundef %17) #7, !dbg !5615
  %19 = icmp eq i32 %18, 0, !dbg !5616
  br i1 %19, label %20, label %21, !dbg !5617

20:                                               ; preds = %15
  tail call void @BtlChar_SetStage(ptr noundef %17, i32 noundef 2) #7, !dbg !5618
  tail call void @BtlInput_Sample(ptr noundef %17) #7, !dbg !5619
  br label %21, !dbg !5620

21:                                               ; preds = %15, %20
  %22 = add nuw nsw i32 %16, 1, !dbg !5621
    #dbg_value(i32 %22, !5593, !DIExpression(), !5606)
  %23 = tail call i32 @BtlChar_GetCount() #7, !dbg !5607
  %24 = icmp slt i32 %22, %23, !dbg !5622
  br i1 %24, label %15, label %25, !dbg !5623, !llvm.loop !5624

25:                                               ; preds = %21, %12, %6, %0
  ret void, !dbg !5627
}

; Function Attrs: noimplicitfloat
declare !dbg !5628 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlChars_CheckStart() local_unnamed_addr #0 !dbg !5729 {
    #dbg_value(i32 0, !5731, !DIExpression(), !5732)
  %1 = tail call i32 @BtlSeq_GetState() #7, !dbg !5733
  %2 = icmp eq i32 %1, 2, !dbg !5735
  br i1 %2, label %6, label %3, !dbg !5736

3:                                                ; preds = %0
  %4 = tail call i32 @BtlSeq_GetState() #7, !dbg !5737
  %5 = icmp eq i32 %4, 3, !dbg !5738
  br i1 %5, label %6, label %28, !dbg !5739

6:                                                ; preds = %3, %0
  %7 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5740
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !5743
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !5743
  %10 = and i32 %9, 1, !dbg !5744
  %11 = icmp eq i32 %10, 0, !dbg !5745
  br i1 %11, label %12, label %22, !dbg !5746

12:                                               ; preds = %6
  %13 = tail call i32 @Battle_GetMode() #7, !dbg !5747
  %14 = icmp eq i32 %13, 1, !dbg !5750
  br i1 %14, label %22, label %15, !dbg !5751

15:                                               ; preds = %12
  %16 = tail call i32 @Port_StoryActive() #7, !dbg !5752
  %17 = icmp eq i32 %16, 0, !dbg !5755
  br i1 %17, label %21, label %18, !dbg !5756

18:                                               ; preds = %15
  %19 = tail call i32 @Port_StoryEvents() #7, !dbg !5757
  %20 = icmp eq i32 %19, 0, !dbg !5758
  br i1 %20, label %21, label %22, !dbg !5759

21:                                               ; preds = %18, %15
  tail call void @BtlChar_ResetAll() #9, !dbg !5760
    #dbg_value(i32 1, !5731, !DIExpression(), !5732)
  br label %22, !dbg !5762

22:                                               ; preds = %12, %21, %18, %6
  %23 = phi i32 [ 0, %6 ], [ 0, %18 ], [ 1, %21 ], [ 0, %12 ], !dbg !5732
    #dbg_value(i32 %23, !5731, !DIExpression(), !5732)
  %24 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5763
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !5764
  %26 = load i32, ptr addrspace(271) %25, align 8, !dbg !5765
  %27 = or i32 %26, 1, !dbg !5766
  store i32 %27, ptr addrspace(271) %25, align 8, !dbg !5767
  br label %28, !dbg !5768

28:                                               ; preds = %22, %3
  %29 = phi i32 [ %23, %22 ], [ 0, %3 ], !dbg !5769
    #dbg_value(i32 %29, !5731, !DIExpression(), !5732)
  ret i32 %29, !dbg !5770
}

; Function Attrs: noimplicitfloat
declare !dbg !5771 dso_local i32 @Port_StoryEvents() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_UpdateInput() local_unnamed_addr #0 !dbg !5774 {
  %1 = tail call ptr @Battle_GetWork() #7, !dbg !5777
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !5779
  %3 = load i64, ptr %2, align 8, !dbg !5779
  %4 = and i64 %3, 256, !dbg !5780
  %5 = icmp eq i64 %4, 0, !dbg !5781
  br i1 %5, label %6, label %68, !dbg !5782

6:                                                ; preds = %0
  %7 = tail call ptr @Battle_GetWork() #7, !dbg !5783
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !5785
  %9 = load i64, ptr %8, align 8, !dbg !5785
  %10 = and i64 %9, 8192, !dbg !5786
  %11 = icmp eq i64 %10, 0, !dbg !5787
  br i1 %11, label %25, label %12, !dbg !5788

12:                                               ; preds = %6
    #dbg_value(i32 0, !3237, !DIExpression(), !5789)
  %13 = tail call i32 @BtlChar_GetCount() #7, !dbg !5792
  %14 = icmp sgt i32 %13, 0, !dbg !5793
  br i1 %14, label %15, label %68, !dbg !5794

15:                                               ; preds = %12, %15
  %16 = phi i32 [ %22, %15 ], [ 0, %12 ]
    #dbg_value(i32 %16, !3237, !DIExpression(), !5789)
  %17 = tail call ptr @BtlChar_Get(i32 noundef %16) #7, !dbg !5795
  %18 = tail call ptr @BtlChar_GetObj(ptr noundef %17) #7, !dbg !5796
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 2624, !dbg !5797
  %20 = load i32, ptr %19, align 4, !dbg !5798
  %21 = and i32 %20, -3, !dbg !5799
  store i32 %21, ptr %19, align 4, !dbg !5800
  %22 = add nuw nsw i32 %16, 1, !dbg !5801
    #dbg_value(i32 %22, !3237, !DIExpression(), !5789)
  %23 = tail call i32 @BtlChar_GetCount() #7, !dbg !5792
  %24 = icmp slt i32 %22, %23, !dbg !5802
  br i1 %24, label %15, label %68, !dbg !5803, !llvm.loop !5804

25:                                               ; preds = %6
  %26 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5807
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !5809
  %28 = load i32, ptr addrspace(271) %27, align 8, !dbg !5809
  %29 = and i32 %28, 1, !dbg !5810
  %30 = icmp eq i32 %29, 0, !dbg !5811
  br i1 %30, label %50, label %31, !dbg !5812

31:                                               ; preds = %25
  %32 = tail call i32 @BtlChars_IsTimeStopped() #7, !dbg !5813
  %33 = icmp eq i32 %32, 0, !dbg !5814
  br i1 %33, label %34, label %50, !dbg !5815

34:                                               ; preds = %31
  %35 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5816
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 20, !dbg !5818
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !5819
  %38 = add nsw i32 %37, 1, !dbg !5820
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !5821
  %39 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5822
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 20, !dbg !5823
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !5824
  %42 = and i32 %41, 1073741823, !dbg !5825
  store i32 %42, ptr addrspace(271) %40, align 4, !dbg !5826
  %43 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5827
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 28, !dbg !5828
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !5828
  %46 = add nsw i32 %45, -1, !dbg !5829
  %47 = tail call i32 @BtlUtil_Max(i32 noundef %46, i32 noundef 0) #7, !dbg !5830
  %48 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !5831
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 28, !dbg !5832
  store i32 %47, ptr addrspace(271) %49, align 4, !dbg !5833
  br label %50, !dbg !5834

50:                                               ; preds = %34, %31, %25
  tail call void @BtlChars_CheckRoundReset() #9, !dbg !5835
  tail call void @BtlChars_UpdateFreeze() #9, !dbg !5836
  tail call void @BtlCharSnd_ClearRequests() #7, !dbg !5837
    #dbg_value(i32 0, !5776, !DIExpression(), !5838)
  %51 = tail call i32 @BtlChar_GetCount() #7, !dbg !5839
  %52 = icmp sgt i32 %51, 0, !dbg !5841
  br i1 %52, label %53, label %59, !dbg !5842

53:                                               ; preds = %50, %53
  %54 = phi i32 [ %56, %53 ], [ 0, %50 ]
    #dbg_value(i32 %54, !5776, !DIExpression(), !5838)
  %55 = tail call ptr @BtlChar_Get(i32 noundef %54) #7, !dbg !5843
  tail call void @BtlChar_BeginFrame(ptr noundef %55) #9, !dbg !5845
  %56 = add nuw nsw i32 %54, 1, !dbg !5846
    #dbg_value(i32 %56, !5776, !DIExpression(), !5838)
  %57 = tail call i32 @BtlChar_GetCount() #7, !dbg !5839
  %58 = icmp slt i32 %56, %57, !dbg !5847
  br i1 %58, label %53, label %59, !dbg !5848, !llvm.loop !5849

59:                                               ; preds = %53, %50
  tail call void @BtlChars_Snapshot(i32 noundef 0) #7, !dbg !5852
  tail call void @BtlChars_UpdateSightFlag() #7, !dbg !5853
    #dbg_value(i32 0, !5776, !DIExpression(), !5838)
  %60 = tail call i32 @BtlChar_GetCount() #7, !dbg !5854
  %61 = icmp sgt i32 %60, 0, !dbg !5856
  br i1 %61, label %62, label %68, !dbg !5857

62:                                               ; preds = %59, %62
  %63 = phi i32 [ %65, %62 ], [ 0, %59 ]
    #dbg_value(i32 %63, !5776, !DIExpression(), !5838)
  %64 = tail call ptr @BtlChar_Get(i32 noundef %63) #7, !dbg !5858
  tail call void @BtlChar_UpdateSeqFlags(ptr noundef %64) #9, !dbg !5860
  %65 = add nuw nsw i32 %63, 1, !dbg !5861
    #dbg_value(i32 %65, !5776, !DIExpression(), !5838)
  %66 = tail call i32 @BtlChar_GetCount() #7, !dbg !5854
  %67 = icmp slt i32 %65, %66, !dbg !5862
  br i1 %67, label %62, label %68, !dbg !5863, !llvm.loop !5864

68:                                               ; preds = %15, %62, %59, %12, %0
  ret void, !dbg !5867
}

; Function Attrs: noimplicitfloat
declare !dbg !5868 dso_local i32 @BtlUtil_Max(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5869 dso_local void @BtlCharSnd_ClearRequests() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5870 dso_local void @BtlChars_Snapshot(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !5871 dso_local void @BtlChars_UpdateSightFlag() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_FighterObjId(i32 noundef %0) local_unnamed_addr #0 !dbg !5872 {
    #dbg_value(i32 %0, !5874, !DIExpression(), !5875)
  %2 = icmp sgt i32 %0, -1, !dbg !5876
  br i1 %2, label %3, label %10, !dbg !5877

3:                                                ; preds = %1
  %4 = tail call i32 @BtlChar_GetCount() #7, !dbg !5878
  %5 = icmp slt i32 %0, %4, !dbg !5879
  br i1 %5, label %6, label %10, !dbg !5880

6:                                                ; preds = %3
  %7 = tail call ptr @BtlChar_Get(i32 noundef %0) #7, !dbg !5881
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !5882
  %9 = load i32, ptr %8, align 4, !dbg !5882
  br label %10, !dbg !5883

10:                                               ; preds = %1, %3, %6
  %11 = phi i32 [ %9, %6 ], [ -1, %3 ], [ -1, %1 ], !dbg !5884
  ret i32 %11, !dbg !5885
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_UpdateMain() local_unnamed_addr #0 !dbg !480 {
  %1 = alloca i32, align 4, !DIAssignID !5886
    #dbg_assign(i1 poison, !531, !DIExpression(), !5886, ptr %1, !DIExpression(), !5887)
  tail call void @Port_UpdateTarget() #7, !dbg !5888
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %2 = tail call i32 @BtlChar_GetCount() #7, !dbg !5890
  %3 = icmp sgt i32 %2, 0, !dbg !5891
  br i1 %3, label %4, label %44, !dbg !5892

4:                                                ; preds = %0, %39
  %5 = phi i64 [ %40, %39 ], [ 0, %0 ]
    #dbg_value(i64 %5, !482, !DIExpression(), !5889)
  %6 = trunc nuw nsw i64 %5 to i32, !dbg !5893
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #7, !dbg !5893
    #dbg_value(ptr addrspace(271) poison, !483, !DIExpression(), !5894)
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %7) #7, !dbg !5895
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !5896
    #dbg_value(ptr addrspace(271) %9, !487, !DIExpression(), !5894)
  %10 = load i32, ptr @BtlChars_UpdateMain.lost, align 4, !dbg !5897
  %11 = shl nuw i32 1, %6, !dbg !5898
  %12 = and i32 %10, %11, !dbg !5899
  %13 = icmp eq i32 %12, 0, !dbg !5900
  br i1 %13, label %14, label %39, !dbg !5901

14:                                               ; preds = %4
  %15 = load float, ptr addrspace(271) %9, align 4, !dbg !5902
  %16 = tail call float @llvm.fabs.f32(float %15), !dbg !5903
  %17 = fcmp olt float %16, 1.000000e+06, !dbg !5903
  br i1 %17, label %18, label %28, !dbg !5903

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !5904
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !5904
  %21 = tail call float @llvm.fabs.f32(float %20), !dbg !5905
  %22 = fcmp olt float %21, 1.000000e+06, !dbg !5905
  br i1 %22, label %23, label %28, !dbg !5905

23:                                               ; preds = %18
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !5906
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !5906
  %26 = tail call float @llvm.fabs.f32(float %25), !dbg !5907
  %27 = fcmp olt float %26, 1.000000e+06, !dbg !5907
  br i1 %27, label %39, label %28, !dbg !5907

28:                                               ; preds = %23, %18, %14
  %29 = or i32 %10, %11, !dbg !5908
  store i32 %29, ptr @BtlChars_UpdateMain.lost, align 4, !dbg !5909
  %30 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %5, !dbg !5910
  %31 = load i32, ptr %30, align 4, !dbg !5910
  %32 = tail call ptr @BtlChar_Get(i32 noundef %31) #7, !dbg !5911
  %33 = tail call i32 @BtlAct_GetCurrent(ptr noundef %32) #7, !dbg !5912
    #dbg_value(i32 %33, !488, !DIExpression(), !5913)
  %34 = load i32, ptr %30, align 4, !dbg !5914
    #dbg_value(i32 %34, !492, !DIExpression(), !5913)
  %35 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #7, !dbg !5915
    #dbg_value(i32 %35, !493, !DIExpression(), !5913)
    #dbg_value(i64 %5, !494, !DIExpression(), !5913)
    #dbg_value(ptr @.str.7, !495, !DIExpression(), !5913)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.7, i32 noundef %6, i32 noundef %35, i32 noundef %34, i32 noundef %33) #7, !dbg !5916
  %36 = tail call i32 @BtlAct_GetPrev(ptr noundef %7) #7, !dbg !5917
    #dbg_value(i32 %36, !496, !DIExpression(), !5918)
  %37 = tail call i32 @BtlAnim_GetId(ptr noundef %7) #7, !dbg !5919
    #dbg_value(i32 %37, !498, !DIExpression(), !5918)
  %38 = load i32, ptr @BtlChars_UpdateMain.n, align 4, !dbg !5920
    #dbg_value(i32 %38, !499, !DIExpression(), !5918)
    #dbg_value(ptr @.str.8, !500, !DIExpression(), !5918)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.8, i32 noundef %38, i32 noundef %37, i32 noundef %36, i32 noundef 0) #7, !dbg !5921
  br label %39, !dbg !5922

39:                                               ; preds = %23, %28, %4
  %40 = add nuw nsw i64 %5, 1, !dbg !5923
    #dbg_value(i64 %40, !482, !DIExpression(), !5889)
  %41 = tail call i32 @BtlChar_GetCount() #7, !dbg !5890
  %42 = sext i32 %41 to i64, !dbg !5924
  %43 = icmp slt i64 %40, %42, !dbg !5924
  br i1 %43, label %4, label %44, !dbg !5925, !llvm.loop !5926

44:                                               ; preds = %39, %0
  %45 = load i32, ptr @BtlChars_UpdateMain.n, align 4, !dbg !5929
  %46 = add nsw i32 %45, 1, !dbg !5930
  store i32 %46, ptr @BtlChars_UpdateMain.n, align 4, !dbg !5931
  %47 = srem i32 %46, 150, !dbg !5932
  %48 = icmp eq i32 %47, 0, !dbg !5933
  br i1 %48, label %49, label %133, !dbg !5934

49:                                               ; preds = %44
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %50 = tail call i32 @BtlChar_GetCount() #7, !dbg !5935
  %51 = icmp sgt i32 %50, 0, !dbg !5936
  br i1 %51, label %52, label %119, !dbg !5937

52:                                               ; preds = %49, %114
  %53 = phi i64 [ %115, %114 ], [ 0, %49 ]
    #dbg_value(i64 %53, !482, !DIExpression(), !5889)
  %54 = trunc nuw nsw i64 %53 to i32, !dbg !5938
  %55 = tail call ptr @BtlChar_Get(i32 noundef %54) #7, !dbg !5938
    #dbg_value(ptr addrspace(271) poison, !501, !DIExpression(), !5939)
  %56 = tail call i32 @BtlChar_IsFrozen(ptr noundef %55) #7, !dbg !5940
    #dbg_value(i32 %56, !506, !DIExpression(), !5941)
  %57 = tail call i32 @BtlAnim_GetId(ptr noundef %55) #7, !dbg !5942
    #dbg_value(i32 %57, !508, !DIExpression(), !5941)
  %58 = tail call i32 @BtlAct_GetCurrent(ptr noundef %55) #7, !dbg !5943
    #dbg_value(i32 %58, !509, !DIExpression(), !5941)
    #dbg_value(i64 %53, !510, !DIExpression(), !5941)
    #dbg_value(ptr @.str.9, !511, !DIExpression(), !5941)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.9, i32 noundef %54, i32 noundef %58, i32 noundef %57, i32 noundef %56) #7, !dbg !5944
  %59 = load i32, ptr @BtlChars_UpdateMain.probe, align 4, !dbg !5945
  %60 = icmp slt i32 %59, 0, !dbg !5947
  br i1 %60, label %61, label %65, !dbg !5948

61:                                               ; preds = %52
  %62 = tail call ptr @getenv(ptr noundef nonnull @.str.10) #7, !dbg !5949
  %63 = icmp ne ptr %62, null, !dbg !5950
  %64 = zext i1 %63 to i32, !dbg !5951
  store i32 %64, ptr @BtlChars_UpdateMain.probe, align 4, !dbg !5952
  br label %65, !dbg !5953

65:                                               ; preds = %61, %52
  %66 = phi i32 [ %64, %61 ], [ %59, %52 ], !dbg !5954
  %67 = icmp eq i32 %66, 0, !dbg !5955
  br i1 %67, label %114, label %68, !dbg !5956

68:                                               ; preds = %65
    #dbg_value(i32 0, !516, !DIExpression(), !5957)
  %69 = tail call ptr @BtlMember_GetActive(ptr noundef %55) #7, !dbg !5958
    #dbg_value(ptr addrspace(271) %105, !517, !DIExpression(), !5957)
    #dbg_assign(i1 poison, !518, !DIExpression(), !5959, ptr poison, !DIExpression(), !5957)
    #dbg_value(i64 0, !512, !DIExpression(), !5957)
  %70 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 3) #7, !dbg !5960
  %71 = icmp ne i32 %70, 0, !dbg !5963
  %72 = zext i1 %71 to i32, !dbg !5964
    #dbg_value(i32 %72, !516, !DIExpression(), !5957)
    #dbg_value(i64 1, !512, !DIExpression(), !5957)
  %73 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 66) #7, !dbg !5960
  %74 = icmp eq i32 %73, 0, !dbg !5965
  %75 = select i1 %74, i32 0, i32 2, !dbg !5966
  %76 = or disjoint i32 %75, %72, !dbg !5966
    #dbg_value(i32 %76, !516, !DIExpression(), !5957)
    #dbg_value(i64 2, !512, !DIExpression(), !5957)
  %77 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 67) #7, !dbg !5960
  %78 = icmp eq i32 %77, 0, !dbg !5967
  %79 = select i1 %78, i32 0, i32 4, !dbg !5968
  %80 = or disjoint i32 %79, %76, !dbg !5968
    #dbg_value(i32 %80, !516, !DIExpression(), !5957)
    #dbg_value(i64 3, !512, !DIExpression(), !5957)
  %81 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 68) #7, !dbg !5960
  %82 = icmp eq i32 %81, 0, !dbg !5969
  %83 = select i1 %82, i32 0, i32 8, !dbg !5970
  %84 = or disjoint i32 %83, %80, !dbg !5970
    #dbg_value(i32 %84, !516, !DIExpression(), !5957)
    #dbg_value(i64 4, !512, !DIExpression(), !5957)
  %85 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 69) #7, !dbg !5960
  %86 = icmp eq i32 %85, 0, !dbg !5971
  %87 = select i1 %86, i32 0, i32 16, !dbg !5972
  %88 = or disjoint i32 %87, %84, !dbg !5972
    #dbg_value(i32 %88, !516, !DIExpression(), !5957)
    #dbg_value(i64 5, !512, !DIExpression(), !5957)
  %89 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 70) #7, !dbg !5960
  %90 = icmp eq i32 %89, 0, !dbg !5973
  %91 = select i1 %90, i32 0, i32 32, !dbg !5974
  %92 = or disjoint i32 %91, %88, !dbg !5974
    #dbg_value(i32 %92, !516, !DIExpression(), !5957)
    #dbg_value(i64 6, !512, !DIExpression(), !5957)
  %93 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 296) #7, !dbg !5960
  %94 = icmp eq i32 %93, 0, !dbg !5975
  %95 = select i1 %94, i32 0, i32 64, !dbg !5976
  %96 = or i32 %95, %92, !dbg !5976
    #dbg_value(i32 %96, !516, !DIExpression(), !5957)
    #dbg_value(i64 7, !512, !DIExpression(), !5957)
  %97 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 250) #7, !dbg !5960
  %98 = icmp eq i32 %97, 0, !dbg !5977
  %99 = select i1 %98, i32 0, i32 128, !dbg !5978
  %100 = or i32 %99, %96, !dbg !5978
    #dbg_value(i32 %100, !516, !DIExpression(), !5957)
    #dbg_value(i64 8, !512, !DIExpression(), !5957)
  %101 = tail call i32 @BtlChar_TestFlag(ptr noundef %55, i32 noundef 251) #7, !dbg !5960
  %102 = icmp eq i32 %101, 0, !dbg !5979
  %103 = select i1 %102, i32 0, i32 256, !dbg !5980
  %104 = or i32 %103, %100, !dbg !5980
    #dbg_value(i32 %104, !516, !DIExpression(), !5957)
    #dbg_value(i64 9, !512, !DIExpression(), !5957)
  %105 = addrspacecast ptr %69 to ptr addrspace(271), !dbg !5981
  %106 = icmp eq ptr addrspace(271) %105, null, !dbg !5982
  br i1 %106, label %110, label %107, !dbg !5983

107:                                              ; preds = %68
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 64, !dbg !5984
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !5985
  br label %110, !dbg !5986

110:                                              ; preds = %68, %107
  %111 = phi i32 [ %109, %107 ], [ -1, %68 ], !dbg !5986
  %112 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %53, !dbg !5987
  %113 = load i32, ptr %112, align 4, !dbg !5987
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.11, i32 noundef %54, i32 noundef %104, i32 noundef %111, i32 noundef %113) #7, !dbg !5988
  br label %114, !dbg !5989

114:                                              ; preds = %110, %65
  %115 = add nuw nsw i64 %53, 1, !dbg !5990
    #dbg_value(i64 %115, !482, !DIExpression(), !5889)
  %116 = tail call i32 @BtlChar_GetCount() #7, !dbg !5935
  %117 = sext i32 %116 to i64, !dbg !5991
  %118 = icmp slt i64 %115, %117, !dbg !5991
  br i1 %118, label %52, label %119, !dbg !5992, !llvm.loop !5993

119:                                              ; preds = %114, %49
  %120 = tail call i32 @BtlChars_IsTimeStopped() #7, !dbg !5996
    #dbg_value(i32 %120, !520, !DIExpression(), !5997)
  %121 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortTarget, i64 8), align 4, !dbg !5998
    #dbg_value(i32 %121, !522, !DIExpression(), !5997)
  %122 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortTarget, i64 4), align 4, !dbg !5999
    #dbg_value(i32 %122, !523, !DIExpression(), !5997)
  %123 = load i32, ptr @gPortTarget, align 4, !dbg !6000
    #dbg_value(i32 %123, !524, !DIExpression(), !5997)
    #dbg_value(ptr @.str.12, !525, !DIExpression(), !5997)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.12, i32 noundef %123, i32 noundef %122, i32 noundef %121, i32 noundef %120) #7, !dbg !6001
  %124 = tail call i32 @BtlSeq_GetState() #7, !dbg !6002
    #dbg_value(i32 %124, !526, !DIExpression(), !6003)
  %125 = tail call ptr @Battle_GetWork() #7, !dbg !6004
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 6640, !dbg !6005
  %127 = load i64, ptr %126, align 8, !dbg !6006
  %128 = trunc i64 %127 to i32, !dbg !6007
    #dbg_value(i32 %128, !528, !DIExpression(), !6003)
  %129 = tail call i32 @BtlChar_GetCount() #7, !dbg !6008
    #dbg_value(i32 %129, !529, !DIExpression(), !6003)
    #dbg_value(ptr @.str.13, !530, !DIExpression(), !6003)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.13, i32 noundef %129, i32 noundef %128, i32 noundef %124, i32 noundef 0) #7, !dbg !6009
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !6010
  store i32 0, ptr %1, align 4, !dbg !6011, !DIAssignID !6012
    #dbg_assign(i32 0, !531, !DIExpression(), !6012, ptr %1, !DIExpression(), !5887)
  %130 = call i32 @Port_HeapFree(ptr noundef nonnull %1) #7, !dbg !6013
    #dbg_value(i32 %130, !533, !DIExpression(), !5887)
  %131 = load i32, ptr %1, align 4, !dbg !6014
    #dbg_value(i32 %131, !534, !DIExpression(), !6015)
    #dbg_value(i32 %130, !536, !DIExpression(), !6015)
  %132 = call i32 @BtlChar_GetCount() #7, !dbg !6016
    #dbg_value(i32 %132, !537, !DIExpression(), !6015)
    #dbg_value(ptr @.str.14, !538, !DIExpression(), !6015)
  call void @Port_Dbg3(ptr noundef nonnull @.str.14, i32 noundef %132, i32 noundef %130, i32 noundef %131, i32 noundef 0) #7, !dbg !6017
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !6018
  br label %133, !dbg !6019

133:                                              ; preds = %119, %44
  %134 = call i32 @BtlChar_GetCount() #7, !dbg !6020
  %135 = icmp sgt i32 %134, 2, !dbg !6021
  br i1 %135, label %136, label %142, !dbg !6022

136:                                              ; preds = %133
  %137 = call i32 @BtlChar_FrameMod(i32 noundef 2147483647) #7, !dbg !6023
  %138 = call i32 @Port_ThirdDamagedDue(i32 noundef %137) #7, !dbg !6024
  %139 = icmp eq i32 %138, 0, !dbg !6025
  br i1 %139, label %142, label %140, !dbg !6026

140:                                              ; preds = %136
  %141 = call ptr @BtlChar_Get(i32 noundef 2) #7, !dbg !6027
    #dbg_value(ptr %141, !539, !DIExpression(), !6028)
  call void @BtlChar_SetHeldFlag(ptr noundef %141, i32 noundef 171) #7, !dbg !6029
  br label %142, !dbg !6030

142:                                              ; preds = %140, %136, %133
  %143 = call ptr @Battle_GetWork() #7, !dbg !6031
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 6640, !dbg !6033
  %145 = load i64, ptr %144, align 8, !dbg !6033
  %146 = and i64 %145, 256, !dbg !6034
  %147 = icmp eq i64 %146, 0, !dbg !6035
  br i1 %147, label %148, label %226, !dbg !6036

148:                                              ; preds = %142
  %149 = call ptr @Battle_GetWork() #7, !dbg !6037
  %150 = getelementptr inbounds nuw i8, ptr %149, i64 6640, !dbg !6039
  %151 = load i64, ptr %150, align 8, !dbg !6039
  %152 = and i64 %151, 8192, !dbg !6040
  %153 = icmp eq i64 %152, 0, !dbg !6041
  br i1 %153, label %154, label %226, !dbg !6042

154:                                              ; preds = %148
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %155 = call i32 @BtlChar_GetCount() #7, !dbg !6043
  %156 = icmp sgt i32 %155, 0, !dbg !6045
  br i1 %156, label %160, label %157, !dbg !6046

157:                                              ; preds = %160, %154
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %158 = call i32 @BtlChar_GetCount() #7, !dbg !6047
  %159 = icmp sgt i32 %158, 0, !dbg !6049
  br i1 %159, label %166, label %176, !dbg !6050

160:                                              ; preds = %154, %160
  %161 = phi i32 [ %163, %160 ], [ 0, %154 ]
    #dbg_value(i32 %161, !482, !DIExpression(), !5889)
  %162 = call ptr @BtlChar_Get(i32 noundef %161) #7, !dbg !6051
  call void @BtlChar_UpdateMotion(ptr noundef %162) #9, !dbg !6053
  %163 = add nuw nsw i32 %161, 1, !dbg !6054
    #dbg_value(i32 %163, !482, !DIExpression(), !5889)
  %164 = call i32 @BtlChar_GetCount() #7, !dbg !6043
  %165 = icmp slt i32 %163, %164, !dbg !6055
  br i1 %165, label %160, label %157, !dbg !6056, !llvm.loop !6057

166:                                              ; preds = %157, %172
  %167 = phi i32 [ %173, %172 ], [ 0, %157 ]
    #dbg_value(i32 %167, !482, !DIExpression(), !5889)
  %168 = call ptr @BtlChar_Get(i32 noundef %167) #7, !dbg !6060
    #dbg_value(ptr %168, !4235, !DIExpression(), !6062)
  %169 = call i32 @BtlChar_IsFrozen(ptr noundef %168) #7, !dbg !6064
  %170 = icmp eq i32 %169, 0, !dbg !6065
  br i1 %170, label %171, label %172, !dbg !6066

171:                                              ; preds = %166
  call void @BtlChar_SetStage(ptr noundef %168, i32 noundef 6) #7, !dbg !6067
  call void @BtlOpp_MirrorFlags(ptr noundef %168) #7, !dbg !6068
  call void @BtlPartner_Update(ptr noundef %168) #7, !dbg !6069
  br label %172, !dbg !6070

172:                                              ; preds = %166, %171
  %173 = add nuw nsw i32 %167, 1, !dbg !6071
    #dbg_value(i32 %173, !482, !DIExpression(), !5889)
  %174 = call i32 @BtlChar_GetCount() #7, !dbg !6047
  %175 = icmp slt i32 %173, %174, !dbg !6072
  br i1 %175, label %166, label %176, !dbg !6073, !llvm.loop !6074

176:                                              ; preds = %172, %157
  call void @BtlChars_UpdateHold() #7, !dbg !6077
  call void @BtlChars_Snapshot(i32 noundef 1) #7, !dbg !6078
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %177 = call i32 @BtlChar_GetCount() #7, !dbg !6079
  %178 = icmp sgt i32 %177, 0, !dbg !6081
  br i1 %178, label %179, label %185, !dbg !6082

179:                                              ; preds = %176, %179
  %180 = phi i32 [ %182, %179 ], [ 0, %176 ]
    #dbg_value(i32 %180, !482, !DIExpression(), !5889)
  %181 = call ptr @BtlChar_Get(i32 noundef %180) #7, !dbg !6083
  call void @BtlChar_UpdateStage7(ptr noundef %181) #9, !dbg !6085
  %182 = add nuw nsw i32 %180, 1, !dbg !6086
    #dbg_value(i32 %182, !482, !DIExpression(), !5889)
  %183 = call i32 @BtlChar_GetCount() #7, !dbg !6079
  %184 = icmp slt i32 %182, %183, !dbg !6087
  br i1 %184, label %179, label %185, !dbg !6088, !llvm.loop !6089

185:                                              ; preds = %179, %176
  call void @BtlChars_Snapshot(i32 noundef 2) #7, !dbg !6092
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %186 = call i32 @BtlChar_GetCount() #7, !dbg !6093
  %187 = icmp sgt i32 %186, 0, !dbg !6095
  br i1 %187, label %188, label %194, !dbg !6096

188:                                              ; preds = %185, %188
  %189 = phi i32 [ %191, %188 ], [ 0, %185 ]
    #dbg_value(i32 %189, !482, !DIExpression(), !5889)
  %190 = call ptr @BtlChar_Get(i32 noundef %189) #7, !dbg !6097
  call void @BtlChar_UpdateStage8(ptr noundef %190) #9, !dbg !6099
  %191 = add nuw nsw i32 %189, 1, !dbg !6100
    #dbg_value(i32 %191, !482, !DIExpression(), !5889)
  %192 = call i32 @BtlChar_GetCount() #7, !dbg !6093
  %193 = icmp slt i32 %191, %192, !dbg !6101
  br i1 %193, label %188, label %194, !dbg !6102, !llvm.loop !6103

194:                                              ; preds = %188, %185
  call void @BtlChars_Snapshot(i32 noundef 3) #7, !dbg !6106
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %195 = call i32 @BtlChar_GetCount() #7, !dbg !6107
  %196 = icmp sgt i32 %195, 0, !dbg !6109
  br i1 %196, label %197, label %203, !dbg !6110

197:                                              ; preds = %194, %197
  %198 = phi i32 [ %200, %197 ], [ 0, %194 ]
    #dbg_value(i32 %198, !482, !DIExpression(), !5889)
  %199 = call ptr @BtlChar_Get(i32 noundef %198) #7, !dbg !6111
  call void @BtlChar_UpdateStage9(ptr noundef %199) #9, !dbg !6113
  %200 = add nuw nsw i32 %198, 1, !dbg !6114
    #dbg_value(i32 %200, !482, !DIExpression(), !5889)
  %201 = call i32 @BtlChar_GetCount() #7, !dbg !6107
  %202 = icmp slt i32 %200, %201, !dbg !6115
  br i1 %202, label %197, label %203, !dbg !6116, !llvm.loop !6117

203:                                              ; preds = %197, %194
  call void @BtlChars_Snapshot(i32 noundef 4) #7, !dbg !6120
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %204 = call i32 @BtlChar_GetCount() #7, !dbg !6121
  %205 = icmp sgt i32 %204, 0, !dbg !6123
  br i1 %205, label %206, label %212, !dbg !6124

206:                                              ; preds = %203, %206
  %207 = phi i32 [ %209, %206 ], [ 0, %203 ]
    #dbg_value(i32 %207, !482, !DIExpression(), !5889)
  %208 = call ptr @BtlChar_Get(i32 noundef %207) #7, !dbg !6125
  call void @BtlChar_UpdateCamera(ptr noundef %208) #9, !dbg !6127
  %209 = add nuw nsw i32 %207, 1, !dbg !6128
    #dbg_value(i32 %209, !482, !DIExpression(), !5889)
  %210 = call i32 @BtlChar_GetCount() #7, !dbg !6121
  %211 = icmp slt i32 %209, %210, !dbg !6129
  br i1 %211, label %206, label %212, !dbg !6130, !llvm.loop !6131

212:                                              ; preds = %206, %203
  call void @Port_StoryFinalizePairs() #7, !dbg !6134
  call void @BtlReplay_UpdateViewer() #7, !dbg !6136
  call void @BtlFx_UpdateRoster() #7, !dbg !6137
  call void @BtlMembers_UpdateQueuedDamage() #7, !dbg !6138
  call void @BtlChars_UpdateCollision() #9, !dbg !6139
    #dbg_value(i32 0, !482, !DIExpression(), !5889)
  %213 = call i32 @BtlChar_GetCount() #7, !dbg !6140
  %214 = icmp sgt i32 %213, 0, !dbg !6142
  br i1 %214, label %215, label %225, !dbg !6143

215:                                              ; preds = %212, %221
  %216 = phi i32 [ %222, %221 ], [ 0, %212 ]
    #dbg_value(i32 %216, !482, !DIExpression(), !5889)
  %217 = call ptr @BtlChar_Get(i32 noundef %216) #7, !dbg !6144
    #dbg_value(ptr %217, !5042, !DIExpression(), !6146)
  %218 = call i32 @BtlChar_IsFrozen(ptr noundef %217) #7, !dbg !6148
  %219 = icmp eq i32 %218, 0, !dbg !6149
  br i1 %219, label %220, label %221, !dbg !6150

220:                                              ; preds = %215
  call void @BtlChar_SetStage(ptr noundef %217, i32 noundef 10) #7, !dbg !6151
  call void @BtlPartner_UpdateEvents(ptr noundef %217) #7, !dbg !6152
  call void @BtlFx_UpdateAfterHits(ptr noundef %217) #7, !dbg !6153
  br label %221, !dbg !6154

221:                                              ; preds = %215, %220
  %222 = add nuw nsw i32 %216, 1, !dbg !6155
    #dbg_value(i32 %222, !482, !DIExpression(), !5889)
  %223 = call i32 @BtlChar_GetCount() #7, !dbg !6140
  %224 = icmp slt i32 %222, %223, !dbg !6156
  br i1 %224, label %215, label %225, !dbg !6157, !llvm.loop !6158

225:                                              ; preds = %221, %212
  call void @BtlClash_Update() #7, !dbg !6161
  call void @Port_ExtraConsumedUpdate() #7, !dbg !6162
  call void @Port_FusionClockTick() #7, !dbg !6164
  call void @Port_FusionControlsTick() #7, !dbg !6166
  call void @Port_FusionConsentTick() #7, !dbg !6167
  call void @Port_ReviveTick() #7, !dbg !6169
  call void @Port_CpuTacticsTick() #7, !dbg !6171
  call void @Port_AssistTick() #7, !dbg !6173
  call void @Port_TrainingHealthTick() #7, !dbg !6175
  br label %226, !dbg !6177

226:                                              ; preds = %148, %142, %225
  ret void, !dbg !6178
}

; Function Attrs: noimplicitfloat
declare !dbg !6179 dso_local void @Port_UpdateTarget() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6180 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6181 dso_local i32 @Port_HeapFree(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6184 dso_local i32 @Port_ThirdDamagedDue(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6185 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6186 dso_local void @BtlChars_UpdateHold() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6187 dso_local void @Port_StoryFinalizePairs() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6188 dso_local void @BtlReplay_UpdateViewer() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6189 dso_local void @BtlFx_UpdateRoster() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6190 dso_local void @BtlMembers_UpdateQueuedDamage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6191 dso_local void @BtlClash_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6192 dso_local void @Port_ExtraConsumedUpdate() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6193 dso_local void @Port_FusionClockTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6194 dso_local void @Port_FusionControlsTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6195 dso_local void @Port_FusionConsentTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6196 dso_local void @Port_ReviveTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6197 dso_local void @Port_CpuTacticsTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6198 dso_local void @Port_AssistTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6199 dso_local void @Port_TrainingHealthTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_PostScene() local_unnamed_addr #0 !dbg !6200 {
  %1 = tail call ptr @Battle_GetWork() #7, !dbg !6203
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !6205
  %3 = load i64, ptr %2, align 8, !dbg !6205
  %4 = and i64 %3, 256, !dbg !6206
  %5 = icmp eq i64 %4, 0, !dbg !6207
  br i1 %5, label %6, label %21, !dbg !6208

6:                                                ; preds = %0
  %7 = tail call ptr @Battle_GetWork() #7, !dbg !6209
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !6211
  %9 = load i64, ptr %8, align 8, !dbg !6211
  %10 = and i64 %9, 8192, !dbg !6212
  %11 = icmp eq i64 %10, 0, !dbg !6213
  br i1 %11, label %12, label %21, !dbg !6214

12:                                               ; preds = %6
    #dbg_value(i32 0, !6202, !DIExpression(), !6215)
  %13 = tail call i32 @BtlChar_GetCount() #7, !dbg !6216
  %14 = icmp sgt i32 %13, 0, !dbg !6218
  br i1 %14, label %15, label %21, !dbg !6219

15:                                               ; preds = %12, %15
  %16 = phi i32 [ %18, %15 ], [ 0, %12 ]
    #dbg_value(i32 %16, !6202, !DIExpression(), !6215)
  %17 = tail call ptr @BtlChar_Get(i32 noundef %16) #7, !dbg !6220
  tail call void @BtlChar_PostScene(ptr noundef %17) #9, !dbg !6222
  %18 = add nuw nsw i32 %16, 1, !dbg !6223
    #dbg_value(i32 %18, !6202, !DIExpression(), !6215)
  %19 = tail call i32 @BtlChar_GetCount() #7, !dbg !6216
  %20 = icmp slt i32 %18, %19, !dbg !6224
  br i1 %20, label %15, label %21, !dbg !6225, !llvm.loop !6226

21:                                               ; preds = %15, %12, %6, %0
  ret void, !dbg !6229
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlChars_EndFrame() local_unnamed_addr #0 !dbg !6230 {
  %1 = tail call ptr @Battle_GetWork() #7, !dbg !6233
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !6235
  %3 = load i64, ptr %2, align 8, !dbg !6235
  %4 = and i64 %3, 8192, !dbg !6236
  %5 = icmp eq i64 %4, 0, !dbg !6237
  br i1 %5, label %6, label %31, !dbg !6238

6:                                                ; preds = %0
  tail call void @BtlChange_Update() #7, !dbg !6239
  %7 = tail call ptr @Battle_GetWork() #7, !dbg !6240
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !6242
  %9 = load i64, ptr %8, align 8, !dbg !6242
  %10 = and i64 %9, 256, !dbg !6243
  %11 = icmp eq i64 %10, 0, !dbg !6244
  br i1 %11, label %12, label %31, !dbg !6245

12:                                               ; preds = %6
    #dbg_value(i32 0, !6232, !DIExpression(), !6246)
  %13 = tail call i32 @BtlChar_GetCount() #7, !dbg !6247
  %14 = icmp sgt i32 %13, 0, !dbg !6249
  br i1 %14, label %15, label %21, !dbg !6250

15:                                               ; preds = %12, %15
  %16 = phi i32 [ %18, %15 ], [ 0, %12 ]
    #dbg_value(i32 %16, !6232, !DIExpression(), !6246)
  %17 = tail call ptr @BtlChar_Get(i32 noundef %16) #7, !dbg !6251
  tail call void @BtlChar_UpdateLate(ptr noundef %17) #9, !dbg !6253
  %18 = add nuw nsw i32 %16, 1, !dbg !6254
    #dbg_value(i32 %18, !6232, !DIExpression(), !6246)
  %19 = tail call i32 @BtlChar_GetCount() #7, !dbg !6247
  %20 = icmp slt i32 %18, %19, !dbg !6255
  br i1 %20, label %15, label %21, !dbg !6256, !llvm.loop !6257

21:                                               ; preds = %15, %12
  tail call void @BtlChars_UpdateObjFlag2() #9, !dbg !6260
  tail call void @BtlCharSnd_PlayRequests() #7, !dbg !6261
    #dbg_value(i32 0, !6232, !DIExpression(), !6246)
  %22 = tail call i32 @BtlChar_GetCount() #7, !dbg !6262
  %23 = icmp sgt i32 %22, 0, !dbg !6264
  br i1 %23, label %24, label %30, !dbg !6265

24:                                               ; preds = %21, %24
  %25 = phi i32 [ %27, %24 ], [ 0, %21 ]
    #dbg_value(i32 %25, !6232, !DIExpression(), !6246)
  %26 = tail call ptr @BtlChar_Get(i32 noundef %25) #7, !dbg !6266
  tail call void @BtlChar_EndFrame(ptr noundef %26) #9, !dbg !6268
  %27 = add nuw nsw i32 %25, 1, !dbg !6269
    #dbg_value(i32 %27, !6232, !DIExpression(), !6246)
  %28 = tail call i32 @BtlChar_GetCount() #7, !dbg !6262
  %29 = icmp slt i32 %27, %28, !dbg !6270
  br i1 %29, label %24, label %30, !dbg !6271, !llvm.loop !6272

30:                                               ; preds = %24, %21
  tail call void @BtlChars_Snapshot(i32 noundef 5) #7, !dbg !6275
  br label %31, !dbg !6276

31:                                               ; preds = %6, %0, %30
  ret void, !dbg !6277
}

; Function Attrs: noimplicitfloat
declare !dbg !6278 dso_local void @BtlChange_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6279 dso_local void @BtlCharSnd_PlayRequests() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_AssistCommitPosition(i32 noundef %0, ptr noundef readonly captures(none) %1, float noundef %2) local_unnamed_addr #0 !dbg !6280 {
    #dbg_value(i32 %0, !6284, !DIExpression(), !6291)
    #dbg_value(ptr %1, !6285, !DIExpression(), !6291)
    #dbg_value(float %2, !6286, !DIExpression(), !6291)
  %4 = icmp slt i32 %0, 0, !dbg !6292
  br i1 %4, label %48, label %5, !dbg !6294

5:                                                ; preds = %3
  %6 = tail call i32 @BtlChar_GetCount() #7, !dbg !6295
  %7 = icmp slt i32 %0, %6, !dbg !6296
  br i1 %7, label %8, label %48, !dbg !6297

8:                                                ; preds = %5
  %9 = tail call ptr @BtlChar_Get(i32 noundef %0) #7, !dbg !6298
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !6299
    #dbg_value(ptr addrspace(271) %10, !6287, !DIExpression(), !6291)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !6300
  br i1 %11, label %48, label %12, !dbg !6302

12:                                               ; preds = %8
  %13 = tail call i32 @BtlChar_IsFrozen(ptr noundef %9) #7, !dbg !6303
  %14 = icmp eq i32 %13, 0, !dbg !6304
  br i1 %14, label %15, label %48, !dbg !6305

15:                                               ; preds = %12
  %16 = tail call ptr @BtlChar_GetObj(ptr noundef %9) #7, !dbg !6306
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !6307
    #dbg_value(ptr addrspace(271) %17, !6288, !DIExpression(), !6291)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !6308
  br i1 %18, label %48, label %19, !dbg !6310

19:                                               ; preds = %15
    #dbg_value(i64 0, !6290, !DIExpression(), !6291)
  %20 = load float, ptr %1, align 4, !dbg !6311
  %21 = tail call float @llvm.fabs.f32(float %20), !dbg !6314
  %22 = fcmp ugt float %21, 1.000000e+06, !dbg !6314
    #dbg_value(i64 0, !6290, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !6291)
  br i1 %22, label %48, label %23, !dbg !6314

23:                                               ; preds = %19
    #dbg_value(i64 1, !6290, !DIExpression(), !6291)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !6311
  %25 = load float, ptr %24, align 4, !dbg !6311
  %26 = tail call float @llvm.fabs.f32(float %25), !dbg !6315
  %27 = fcmp ugt float %26, 1.000000e+06, !dbg !6315
    #dbg_value(i64 1, !6290, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !6291)
  br i1 %27, label %48, label %28, !dbg !6315

28:                                               ; preds = %23
    #dbg_value(i64 2, !6290, !DIExpression(), !6291)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !6311
  %30 = load float, ptr %29, align 4, !dbg !6311
  %31 = tail call float @llvm.fabs.f32(float %30), !dbg !6316
  %32 = fcmp ugt float %31, 1.000000e+06, !dbg !6316
    #dbg_value(i64 2, !6290, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !6291)
    #dbg_value(i64 3, !6290, !DIExpression(), !6291)
  %33 = tail call float @llvm.fabs.f32(float %2)
  %34 = fcmp ugt float %33, 1.000000e+06
  %35 = or i1 %32, %34, !dbg !6316
  br i1 %35, label %48, label %36, !dbg !6316

36:                                               ; preds = %28
  %37 = tail call ptr @BtlChar_GetPos(ptr noundef %9) #7, !dbg !6317
  %38 = addrspacecast ptr %37 to ptr addrspace(271), !dbg !6318
    #dbg_value(ptr addrspace(271) %38, !6289, !DIExpression(), !6291)
    #dbg_value(i64 0, !6290, !DIExpression(), !6291)
  %39 = load float, ptr %1, align 4, !dbg !6319
  store float %39, ptr addrspace(271) %38, align 4, !dbg !6321
    #dbg_value(i64 1, !6290, !DIExpression(), !6291)
  %40 = load float, ptr %24, align 4, !dbg !6322
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !6323
  store float %40, ptr addrspace(271) %41, align 4, !dbg !6324
    #dbg_value(i64 2, !6290, !DIExpression(), !6291)
  %42 = load float, ptr %29, align 4, !dbg !6325
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !6323
  store float %42, ptr addrspace(271) %43, align 4, !dbg !6326
    #dbg_value(i64 3, !6290, !DIExpression(), !6291)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !6327
  store float 1.000000e+00, ptr addrspace(271) %44, align 4, !dbg !6328
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 20, !dbg !6329
  store float %2, ptr addrspace(271) %45, align 4, !dbg !6330
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 156, !dbg !6331
  store float 0.000000e+00, ptr addrspace(271) %46, align 4, !dbg !6332
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 152, !dbg !6333
  store float 0.000000e+00, ptr addrspace(271) %47, align 4, !dbg !6334
  tail call void @BtlMove_ClampToStage(ptr noundef %9) #7, !dbg !6335
  tail call void @BtlChar_PoseToObj(ptr noundef %9, i32 noundef 0) #7, !dbg !6336
  tail call void @BtlObjPose_CalcMatrices(ptr noundef %16) #7, !dbg !6337
  br label %48, !dbg !6338

48:                                               ; preds = %19, %23, %28, %15, %8, %12, %3, %5, %36
  %49 = phi i32 [ 0, %8 ], [ 0, %3 ], [ 0, %15 ], [ 1, %36 ], [ 0, %19 ], [ 0, %5 ], [ 0, %12 ], [ 0, %28 ], [ 0, %23 ], !dbg !6291
  ret i32 %49, !dbg !6339
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_DefusionBurst(i32 noundef %0) local_unnamed_addr #0 !dbg !6340 {
  %2 = alloca [4 x float], align 16, !DIAssignID !6348
    #dbg_assign(i1 poison, !6345, !DIExpression(), !6348, ptr %2, !DIExpression(), !6349)
    #dbg_value(i32 %0, !6342, !DIExpression(), !6349)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !6350
  %3 = icmp slt i32 %0, 0, !dbg !6351
  br i1 %3, label %33, label %4, !dbg !6353

4:                                                ; preds = %1
  %5 = tail call i32 @BtlChar_GetCount() #7, !dbg !6354
  %6 = icmp slt i32 %0, %5, !dbg !6355
  br i1 %6, label %7, label %33, !dbg !6356

7:                                                ; preds = %4
  %8 = tail call ptr @BtlChar_Get(i32 noundef %0) #7, !dbg !6357
    #dbg_value(ptr addrspace(271) poison, !6343, !DIExpression(), !6349)
  %9 = tail call ptr @BtlChar_GetObj(ptr noundef %8) #7, !dbg !6358
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !6359
    #dbg_value(ptr addrspace(271) %10, !6344, !DIExpression(), !6349)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !6360
  br i1 %11, label %33, label %12, !dbg !6362

12:                                               ; preds = %7
  %13 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !6363
    #dbg_value(ptr addrspace(271) %13, !6343, !DIExpression(), !6349)
  %14 = tail call i32 @BtlObjFlash_Start(ptr noundef %9, i32 noundef 1) #7, !dbg !6364
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !6365
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !6365
  call void @BtlCharApi_GetNodePos(i32 noundef %16, i32 noundef 3, ptr noundef nonnull %2) #7, !dbg !6366
    #dbg_value(i64 0, !6347, !DIExpression(), !6349)
  %17 = load float, ptr %2, align 16, !dbg !6367
  %18 = call float @llvm.fabs.f32(float %17), !dbg !6370
  %19 = fcmp ugt float %18, 1.000000e+06, !dbg !6370
    #dbg_value(i64 0, !6347, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !6349)
  br i1 %19, label %33, label %20, !dbg !6370

20:                                               ; preds = %12
    #dbg_value(i64 1, !6347, !DIExpression(), !6349)
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !6367
  %22 = load float, ptr %21, align 4, !dbg !6367
  %23 = call float @llvm.fabs.f32(float %22), !dbg !6371
  %24 = fcmp ugt float %23, 1.000000e+06, !dbg !6371
    #dbg_value(i64 1, !6347, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !6349)
  br i1 %24, label %33, label %25, !dbg !6371

25:                                               ; preds = %20
    #dbg_value(i64 2, !6347, !DIExpression(), !6349)
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !6367
  %27 = load float, ptr %26, align 8, !dbg !6367
  %28 = call float @llvm.fabs.f32(float %27), !dbg !6372
  %29 = fcmp ugt float %28, 1.000000e+06, !dbg !6372
    #dbg_value(i64 2, !6347, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !6349)
  br i1 %29, label %33, label %30, !dbg !6372

30:                                               ; preds = %25
    #dbg_value(i64 3, !6347, !DIExpression(), !6349)
  %31 = load i32, ptr addrspace(271) %15, align 4, !dbg !6373
  %32 = call i32 @ScrWarp_Spawn(i32 noundef %31, ptr noundef nonnull %2, float noundef 0x3FE1999980000000, float noundef 6.000000e+00, float noundef 3.200000e+01, float noundef 8.000000e+00, float noundef 0x3FC3333320000000) #7, !dbg !6374
  br label %33, !dbg !6375

33:                                               ; preds = %12, %20, %25, %7, %1, %4, %30
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !6375
  ret void, !dbg !6376
}

; Function Attrs: noimplicitfloat
declare !dbg !6377 dso_local i32 @BtlObjFlash_Start(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6380 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6383 dso_local i32 @ScrWarp_Spawn(i32 noundef, ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_AssistQteSample(i32 noundef %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #0 !dbg !6386 {
    #dbg_value(i32 %0, !6391, !DIExpression(), !6398)
    #dbg_value(ptr %1, !6392, !DIExpression(), !6398)
    #dbg_value(ptr %2, !6393, !DIExpression(), !6398)
  %4 = tail call i32 @Port_AssistQteLeader(i32 noundef %0) #7, !dbg !6399
    #dbg_value(i32 %4, !6394, !DIExpression(), !6398)
  %5 = icmp slt i32 %4, 0, !dbg !6400
  br i1 %5, label %17, label %6, !dbg !6402

6:                                                ; preds = %3
  %7 = tail call ptr @BtlChar_Get(i32 noundef %4) #7, !dbg !6403
    #dbg_value(ptr addrspace(271) poison, !6397, !DIExpression(), !6398)
  %8 = tail call i32 @BtlAnim_GetId(ptr noundef %7) #7, !dbg !6404
    #dbg_value(i32 %8, !6395, !DIExpression(), !6398)
  switch i32 %8, label %17 [
    i32 246, label %9
    i32 79, label %9
    i32 76, label %9
    i32 64, label %9
    i32 59, label %9
  ], !dbg !6405

9:                                                ; preds = %6, %6, %6, %6, %6
  %10 = tail call float @BtlAnim_GetProgress(ptr noundef %7) #7, !dbg !6407
    #dbg_value(float %10, !6396, !DIExpression(), !6398)
  %11 = fcmp oge float %10, 0.000000e+00, !dbg !6408
  %12 = fcmp ole float %10, 1.000000e+06
  %13 = and i1 %11, %12, !dbg !6410
  br i1 %13, label %14, label %17, !dbg !6410

14:                                               ; preds = %9
  store i32 %8, ptr %1, align 4, !dbg !6411
  %15 = fcmp ogt float %10, 1.000000e+00, !dbg !6412
  %16 = select i1 %15, float 1.000000e+00, float %10, !dbg !6413
  store float %16, ptr %2, align 4, !dbg !6414
  br label %17, !dbg !6415

17:                                               ; preds = %9, %6, %3, %14
  %18 = phi i32 [ 0, %6 ], [ 0, %3 ], [ 1, %14 ], [ 0, %9 ], !dbg !6398
  ret i32 %18, !dbg !6416
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_ScenarioActorForm(i32 noundef %0) local_unnamed_addr #0 !dbg !6417 {
    #dbg_value(i32 %0, !6419, !DIExpression(), !6421)
  %2 = icmp sgt i32 %0, -1, !dbg !6422
  br i1 %2, label %3, label %8, !dbg !6423

3:                                                ; preds = %1
  %4 = tail call i32 @BtlChar_GetCount() #7, !dbg !6424
  %5 = icmp slt i32 %0, %4, !dbg !6425
  br i1 %5, label %6, label %8, !dbg !6426

6:                                                ; preds = %3
  %7 = tail call ptr @BtlChar_Get(i32 noundef %0) #7, !dbg !6427
  br label %8, !dbg !6428

8:                                                ; preds = %1, %3, %6
  %9 = phi ptr [ %7, %6 ], [ null, %3 ], [ null, %1 ], !dbg !6429
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !6430
    #dbg_value(ptr addrspace(271) %10, !6420, !DIExpression(), !6421)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !6431
  br i1 %11, label %15, label %12, !dbg !6432

12:                                               ; preds = %8
  %13 = tail call ptr @BtlMember_GetActive(ptr noundef %9) #7, !dbg !6433
  %14 = load i32, ptr %13, align 4, !dbg !6434
  br label %15, !dbg !6435

15:                                               ; preds = %8, %12
  %16 = phi i32 [ %14, %12 ], [ -1, %8 ], !dbg !6436
  ret i32 %16, !dbg !6437
}

; Function Attrs: noimplicitfloat
declare !dbg !6438 dso_local void @Port_Beta8Ssj4Load(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6439 dso_local void @Port_PatchSkillText(i32 noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6442 dso_local void @Port_BattleScaleObjectChanged(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6443 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6446 dso_local i32 @setvbuf(ptr noundef, ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6452 dso_local i32 @fflush(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6455 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6456 dso_local i32 @Port_StoryAuthoredVictim(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6459 dso_local i32 @BtlMove_IsBlockedByOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6462 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6465 dso_local i32 @Port_EftShotFx_StartCinematic(i32 noundef, i8 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !6468 dso_local i32 @Port_Case06BreakSupport(ptr noundef, float noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #6

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!758, !759, !760, !761, !762, !763, !764}
!llvm.ident = !{!765}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sEggDragonHeal", scope: !2, file: !30, line: 341, type: !388, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !27, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!4 = !{!5, !9, !12, !15, !16, !17, !11, !6, !18, !10, !19, !21, !8, !14, !22, !23, !24, !25}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !11)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !14)
!14 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !16)
!16 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!17 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!27 = !{!28, !35, !40, !338, !355, !386, !389, !392, !397, !399, !465, !470, !473, !478, !544, !546, !551, !556, !561, !563, !565, !570, !575, !580, !0, !585, !606, !622, !628, !633, !637, !664, !666, !670, !673, !675, !677, !682, !685, !690, !695, !728, !730, !735, !740, !745, !747, !752}
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !30, line: 486, type: !31, isLocal: true, isDefinition: true)
!30 = !DIFile(filename: "bt3-regresiones-ea69fb99-v2/src/battle/btl_char_mgr.c", directory: "/tmp")
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 40, elements: !33)
!32 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!33 = !{!34}
!34 = !DISubrange(count: 5)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !30, line: 528, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 96, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 12)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "slots", scope: !42, file: !30, line: 699, type: !336, isLocal: true, isDefinition: true)
!42 = distinct !DISubprogram(name: "BtlChar_OnModelLoaded", scope: !30, file: !30, line: 513, type: !43, scopeLine: 513, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !259, keyInstructions: true)
!43 = !DISubroutineType(types: !44)
!44 = !{null, !45}
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrChr", file: !47, line: 178, baseType: !48)
!47 = !DIFile(filename: "include/battle/btl_char_mgr.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrChr", file: !47, line: 92, size: 45056, elements: !49)
!49 = !{!50, !51, !52, !53, !54, !79, !80, !84, !88, !89, !93, !94, !98, !99, !100, !101, !105, !106, !107, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !160, !161, !162, !163, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !184, !186, !187, !188, !192, !193, !197, !198, !202, !210, !211, !213, !214, !218, !219, !220, !221, !222, !226, !227, !228, !229, !231, !232, !233, !234, !235, !236, !237, !241, !242, !246, !247, !248, !252, !253, !254, !258}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !48, file: !47, line: 93, baseType: !10, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !48, file: !47, line: 94, baseType: !10, size: 32, offset: 32)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !48, file: !47, line: 95, baseType: !10, size: 32, offset: 64)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !48, file: !47, line: 96, baseType: !10, size: 32, offset: 96)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !48, file: !47, line: 97, baseType: !55, size: 1920, offset: 128)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrPose", file: !47, line: 73, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrPose", file: !47, line: 65, size: 1920, elements: !57)
!57 = !{!58, !64, !68, !69, !73, !74, !75}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !56, file: !47, line: 66, baseType: !59, size: 384)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 384, elements: !62)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !61)
!61 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!62 = !{!63}
!63 = !DISubrange(count: 6)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !56, file: !47, line: 67, baseType: !65, size: 128, offset: 384)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 128, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 2)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !56, file: !47, line: 68, baseType: !65, size: 128, offset: 512)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !56, file: !47, line: 69, baseType: !70, size: 640, offset: 640)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 640, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 10)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !56, file: !47, line: 70, baseType: !10, size: 32, offset: 1280)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !56, file: !47, line: 71, baseType: !10, size: 32, offset: 1312)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !56, file: !47, line: 72, baseType: !76, size: 576, offset: 1344)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 576, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 9)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "prevPose", scope: !48, file: !47, line: 98, baseType: !55, size: 1920, offset: 2048)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "unk1F0", scope: !48, file: !47, line: 99, baseType: !81, size: 1920, offset: 3968)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 1920, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 240)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk2E0", scope: !48, file: !47, line: 100, baseType: !85, size: 3552, offset: 5888)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 3552, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 444)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !48, file: !47, line: 101, baseType: !10, size: 32, offset: 9440)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A0", scope: !48, file: !47, line: 102, baseType: !90, size: 192, offset: 9472)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 192, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 24)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "optBOff", scope: !48, file: !47, line: 103, baseType: !10, size: 32, offset: 9664)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "unk4BC", scope: !48, file: !47, line: 104, baseType: !95, size: 9312, offset: 9696)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 9312, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 1164)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !48, file: !47, line: 105, baseType: !10, size: 32, offset: 19008)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk94C", scope: !48, file: !47, line: 106, baseType: !10, size: 32, offset: 19040)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "prevAction", scope: !48, file: !47, line: 107, baseType: !10, size: 32, offset: 19072)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk954", scope: !48, file: !47, line: 108, baseType: !102, size: 128, offset: 19104)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 128, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 16)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unk964", scope: !48, file: !47, line: 109, baseType: !10, size: 32, offset: 19232)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "prev964", scope: !48, file: !47, line: 110, baseType: !10, size: 32, offset: 19264)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk96C", scope: !48, file: !47, line: 111, baseType: !108, size: 64, offset: 19296)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 64, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 8)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !48, file: !47, line: 112, baseType: !10, size: 32, offset: 19360)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk978", scope: !48, file: !47, line: 113, baseType: !10, size: 32, offset: 19392)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "prev974", scope: !48, file: !47, line: 114, baseType: !10, size: 32, offset: 19424)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk980", scope: !48, file: !47, line: 115, baseType: !10, size: 32, offset: 19456)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unk984", scope: !48, file: !47, line: 116, baseType: !102, size: 128, offset: 19488)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "curMember", scope: !48, file: !47, line: 117, baseType: !10, size: 32, offset: 19616)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !48, file: !47, line: 118, baseType: !10, size: 32, offset: 19648)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "unk99C", scope: !48, file: !47, line: 119, baseType: !10, size: 32, offset: 19680)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unk9A0", scope: !48, file: !47, line: 120, baseType: !10, size: 32, offset: 19712)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !48, file: !47, line: 121, baseType: !121, size: 6560, offset: 19744)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 6560, elements: !33)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrMember", file: !47, line: 62, baseType: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrMember", file: !47, line: 52, size: 1312, elements: !124)
!124 = !{!125, !126, !127, !128, !132, !136, !137, !138, !156}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !123, file: !47, line: 53, baseType: !10, size: 32)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !123, file: !47, line: 54, baseType: !10, size: 32, offset: 32)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !123, file: !47, line: 55, baseType: !10, size: 32, offset: 64)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !123, file: !47, line: 56, baseType: !129, size: 224, offset: 96)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 224, elements: !130)
!130 = !{!131}
!131 = !DISubrange(count: 7)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !123, file: !47, line: 57, baseType: !133, size: 128, offset: 320)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 4)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !123, file: !47, line: 58, baseType: !10, size: 32, offset: 448)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !123, file: !47, line: 59, baseType: !10, size: 32, offset: 480)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !123, file: !47, line: 60, baseType: !139, size: 448, offset: 512)
!139 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrGauge", file: !47, line: 49, baseType: !140)
!140 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrGauge", file: !47, line: 34, size: 448, elements: !141)
!141 = !{!142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !140, file: !47, line: 35, baseType: !10, size: 32)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !140, file: !47, line: 36, baseType: !10, size: 32, offset: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !140, file: !47, line: 37, baseType: !10, size: 32, offset: 64)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !140, file: !47, line: 38, baseType: !10, size: 32, offset: 96)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !140, file: !47, line: 39, baseType: !10, size: 32, offset: 128)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !140, file: !47, line: 40, baseType: !10, size: 32, offset: 160)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !140, file: !47, line: 41, baseType: !10, size: 32, offset: 192)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !140, file: !47, line: 42, baseType: !10, size: 32, offset: 224)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !140, file: !47, line: 43, baseType: !10, size: 32, offset: 256)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "lowHealth", scope: !140, file: !47, line: 44, baseType: !10, size: 32, offset: 288)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "lowHealthIdle", scope: !140, file: !47, line: 45, baseType: !10, size: 32, offset: 320)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !140, file: !47, line: 46, baseType: !10, size: 32, offset: 352)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !140, file: !47, line: 47, baseType: !10, size: 32, offset: 384)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !140, file: !47, line: 48, baseType: !10, size: 32, offset: 416)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !123, file: !47, line: 61, baseType: !157, size: 352, offset: 960)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 352, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 44)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "nextMember", scope: !48, file: !47, line: 122, baseType: !10, size: 32, offset: 26304)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "unkCDC", scope: !48, file: !47, line: 123, baseType: !90, size: 192, offset: 26336)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF4", scope: !48, file: !47, line: 124, baseType: !10, size: 32, offset: 26528)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF8", scope: !48, file: !47, line: 125, baseType: !164, size: 576, offset: 26560)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 576, elements: !165)
!165 = !{!166}
!166 = !DISubrange(count: 72)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unkD40", scope: !48, file: !47, line: 126, baseType: !10, size: 32, offset: 27136)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "unkD44", scope: !48, file: !47, line: 127, baseType: !10, size: 32, offset: 27168)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unkD48", scope: !48, file: !47, line: 128, baseType: !10, size: 32, offset: 27200)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4C", scope: !48, file: !47, line: 129, baseType: !10, size: 32, offset: 27232)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unkD50", scope: !48, file: !47, line: 130, baseType: !10, size: 32, offset: 27264)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unkD54", scope: !48, file: !47, line: 131, baseType: !10, size: 32, offset: 27296)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unkD58", scope: !48, file: !47, line: 132, baseType: !15, size: 32, offset: 27328)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unkD5C", scope: !48, file: !47, line: 133, baseType: !15, size: 32, offset: 27360)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unkD60", scope: !48, file: !47, line: 134, baseType: !108, size: 64, offset: 27392)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "unkD68", scope: !48, file: !47, line: 135, baseType: !10, size: 32, offset: 27456)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unkD6C", scope: !48, file: !47, line: 136, baseType: !10, size: 32, offset: 27488)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unkD70", scope: !48, file: !47, line: 137, baseType: !10, size: 32, offset: 27520)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unkD74", scope: !48, file: !47, line: 138, baseType: !10, size: 32, offset: 27552)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "unkD78", scope: !48, file: !47, line: 139, baseType: !181, size: 1088, offset: 27584)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 1088, elements: !182)
!182 = !{!183}
!183 = !DISubrange(count: 136)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unkE00", scope: !48, file: !47, line: 140, baseType: !185, size: 160, offset: 28672)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 160, elements: !33)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unkE14", scope: !48, file: !47, line: 141, baseType: !10, size: 32, offset: 28832)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "unkE18", scope: !48, file: !47, line: 142, baseType: !10, size: 32, offset: 28864)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unkE1C", scope: !48, file: !47, line: 143, baseType: !189, size: 2208, offset: 28896)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 2208, elements: !190)
!190 = !{!191}
!191 = !DISubrange(count: 276)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unkF30", scope: !48, file: !47, line: 144, baseType: !65, size: 128, offset: 31104)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unkF40", scope: !48, file: !47, line: 145, baseType: !194, size: 896, offset: 31232)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 896, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 112)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !48, file: !47, line: 146, baseType: !10, size: 32, offset: 32128)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !48, file: !47, line: 147, baseType: !199, size: 5488, offset: 32160)
!199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 5488, elements: !200)
!200 = !{!201}
!201 = !DISubrange(count: 686)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unk1262", scope: !48, file: !47, line: 148, baseType: !203, size: 72, offset: 37648)
!203 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrBytes9", file: !47, line: 78, baseType: !204)
!204 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrBytes9", file: !47, line: 76, size: 72, elements: !205)
!205 = !{!206}
!206 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !204, file: !47, line: 77, baseType: !207, size: 72)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !208, size: 72, elements: !77)
!208 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !7, line: 13, baseType: !209)
!209 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "prev1262", scope: !48, file: !47, line: 149, baseType: !203, size: 72, offset: 37720)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unk1274", scope: !48, file: !47, line: 150, baseType: !212, size: 32, offset: 37792)
!212 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 32, elements: !134)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "injectOn", scope: !48, file: !47, line: 151, baseType: !10, size: 32, offset: 37824)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "unk127C", scope: !48, file: !47, line: 152, baseType: !215, size: 672, offset: 37856)
!215 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 672, elements: !216)
!216 = !{!217}
!217 = !DISubrange(count: 84)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "newChara", scope: !48, file: !47, line: 153, baseType: !10, size: 32, offset: 38528)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "newCostume", scope: !48, file: !47, line: 154, baseType: !10, size: 32, offset: 38560)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "unk12D8", scope: !48, file: !47, line: 155, baseType: !108, size: 64, offset: 38592)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "new20", scope: !48, file: !47, line: 156, baseType: !10, size: 32, offset: 38656)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "unk12E4", scope: !48, file: !47, line: 157, baseType: !223, size: 160, offset: 38688)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 160, elements: !224)
!224 = !{!225}
!225 = !DISubrange(count: 20)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "fusionMember", scope: !48, file: !47, line: 158, baseType: !10, size: 32, offset: 38848)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "unk12FC", scope: !48, file: !47, line: 159, baseType: !10, size: 32, offset: 38880)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "unk1300", scope: !48, file: !47, line: 160, baseType: !10, size: 32, offset: 38912)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "unk1304", scope: !48, file: !47, line: 161, baseType: !230, size: 96, offset: 38944)
!230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 96, elements: !38)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "unk1310", scope: !48, file: !47, line: 162, baseType: !65, size: 128, offset: 39040)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "freeze", scope: !48, file: !47, line: 163, baseType: !10, size: 32, offset: 39168)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "freezeNext", scope: !48, file: !47, line: 164, baseType: !10, size: 32, offset: 39200)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "freezeDelay", scope: !48, file: !47, line: 165, baseType: !10, size: 32, offset: 39232)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "unk132C", scope: !48, file: !47, line: 166, baseType: !10, size: 32, offset: 39264)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "unk1330", scope: !48, file: !47, line: 167, baseType: !10, size: 32, offset: 39296)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "unk1334", scope: !48, file: !47, line: 168, baseType: !238, size: 4128, offset: 39328)
!238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 4128, elements: !239)
!239 = !{!240}
!240 = !DISubrange(count: 516)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "frameBits", scope: !48, file: !47, line: 169, baseType: !60, size: 64, offset: 43456)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "unk1540", scope: !48, file: !47, line: 170, baseType: !243, size: 640, offset: 43520)
!243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 640, elements: !244)
!244 = !{!245}
!245 = !DISubrange(count: 80)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "unk1590", scope: !48, file: !47, line: 171, baseType: !10, size: 32, offset: 44160)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "unk1594", scope: !48, file: !47, line: 172, baseType: !10, size: 32, offset: 44192)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "unk1598", scope: !48, file: !47, line: 173, baseType: !249, size: 448, offset: 44224)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 448, elements: !250)
!250 = !{!251}
!251 = !DISubrange(count: 56)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "padFlagA", scope: !48, file: !47, line: 174, baseType: !10, size: 32, offset: 44672)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "unk15D4", scope: !48, file: !47, line: 175, baseType: !185, size: 160, offset: 44704)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "objTbl", scope: !48, file: !47, line: 176, baseType: !255, size: 96, offset: 44864)
!255 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 96, elements: !256)
!256 = !{!257}
!257 = !DISubrange(count: 3)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "unk15F4", scope: !48, file: !47, line: 177, baseType: !230, size: 96, offset: 44960)
!259 = !{!260, !261, !281, !283, !285, !286, !287, !288, !289, !290, !291, !293, !297, !298, !299, !301, !303, !305, !306, !307, !310, !311, !312, !316, !317, !318, !320, !321, !323, !326, !327, !328, !329, !330, !331, !332, !335}
!260 = !DILocalVariable(name: "chr", arg: 1, scope: !42, file: !30, line: 513, type: !45)
!261 = !DILocalVariable(name: "obj", scope: !42, file: !30, line: 514, type: !262)
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 32)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMgrObj", file: !47, line: 89, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMgrObj", file: !47, line: 81, size: 45856, elements: !265)
!265 = !{!266, !270, !271, !275, !276, !280}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !264, file: !47, line: 82, baseType: !267, size: 1312)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 1312, elements: !268)
!268 = !{!269}
!269 = !DISubrange(count: 164)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !264, file: !47, line: 83, baseType: !255, size: 96, offset: 1312)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !264, file: !47, line: 84, baseType: !272, size: 19584, offset: 1408)
!272 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 19584, elements: !273)
!273 = !{!274}
!274 = !DISubrange(count: 2448)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !264, file: !47, line: 85, baseType: !6, size: 32, offset: 20992)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "unkA44", scope: !264, file: !47, line: 87, baseType: !277, size: 24800, offset: 21024)
!277 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 24800, elements: !278)
!278 = !{!279}
!279 = !DISubrange(count: 3100)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unk1660", scope: !264, file: !47, line: 88, baseType: !12, size: 32, offset: 45824)
!281 = !DILocalVariable(name: "m", scope: !42, file: !30, line: 515, type: !282)
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 32)
!283 = !DILocalVariable(name: "g", scope: !42, file: !30, line: 516, type: !284)
!284 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 32)
!285 = !DILocalVariable(name: "other", scope: !42, file: !30, line: 517, type: !282)
!286 = !DILocalVariable(name: "og", scope: !42, file: !30, line: 518, type: !284)
!287 = !DILocalVariable(name: "ratio", scope: !42, file: !30, line: 519, type: !15)
!288 = !DILocalVariable(name: "i", scope: !42, file: !30, line: 520, type: !10)
!289 = !DILocalVariable(name: "gtBaseClosing", scope: !42, file: !30, line: 522, type: !10)
!290 = !DILocalVariable(name: "storyOutfitLoaded", scope: !42, file: !30, line: 522, type: !10)
!291 = !DILocalVariable(name: "p", scope: !292, file: !30, line: 526, type: !10)
!292 = distinct !DILexicalBlock(scope: !42, file: !30, line: 525, column: 5)
!293 = !DILocalVariable(name: "__r2l23", scope: !294, file: !30, line: 528, type: !11)
!294 = distinct !DILexicalBlock(scope: !295, file: !30, line: 528, column: 12)
!295 = distinct !DILexicalBlock(scope: !296, file: !30, line: 527, column: 29)
!296 = distinct !DILexicalBlock(scope: !292, file: !30, line: 527, column: 11)
!297 = !DILocalVariable(name: "__r2l24", scope: !294, file: !30, line: 528, type: !10)
!298 = !DILocalVariable(name: "__r2l25", scope: !294, file: !30, line: 528, type: !10)
!299 = !DILocalVariable(name: "__r2l26", scope: !294, file: !30, line: 528, type: !300)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!301 = !DILocalVariable(name: "scenarioHp", scope: !302, file: !30, line: 563, type: !10)
!302 = distinct !DILexicalBlock(scope: !42, file: !30, line: 550, column: 37)
!303 = !DILocalVariable(name: "__r2l27", scope: !304, file: !30, line: 568, type: !16)
!304 = distinct !DILexicalBlock(scope: !302, file: !30, line: 568, column: 10)
!305 = !DILocalVariable(name: "__r2l28", scope: !304, file: !30, line: 568, type: !10)
!306 = !DILocalVariable(name: "__r2l29", scope: !304, file: !30, line: 568, type: !45)
!307 = !DILocalVariable(name: "__r2l30", scope: !308, file: !30, line: 616, type: !10)
!308 = distinct !DILexicalBlock(scope: !309, file: !30, line: 616, column: 163)
!309 = distinct !DILexicalBlock(scope: !302, file: !30, line: 616, column: 9)
!310 = !DILocalVariable(name: "__r2l31", scope: !308, file: !30, line: 616, type: !10)
!311 = !DILocalVariable(name: "__r2l32", scope: !308, file: !30, line: 616, type: !45)
!312 = !DILocalVariable(name: "__r2l33", scope: !313, file: !30, line: 683, type: !16)
!313 = distinct !DILexicalBlock(scope: !314, file: !30, line: 683, column: 14)
!314 = distinct !DILexicalBlock(scope: !315, file: !30, line: 680, column: 42)
!315 = distinct !DILexicalBlock(scope: !302, file: !30, line: 680, column: 13)
!316 = !DILocalVariable(name: "__r2l34", scope: !313, file: !30, line: 683, type: !10)
!317 = !DILocalVariable(name: "__r2l35", scope: !313, file: !30, line: 683, type: !45)
!318 = !DILocalVariable(name: "__r2l36", scope: !319, file: !30, line: 688, type: !10)
!319 = distinct !DILexicalBlock(scope: !42, file: !30, line: 688, column: 6)
!320 = !DILocalVariable(name: "__r2l37", scope: !319, file: !30, line: 688, type: !262)
!321 = !DILocalVariable(name: "sm", scope: !322, file: !30, line: 698, type: !282)
!322 = distinct !DILexicalBlock(scope: !42, file: !30, line: 697, column: 5)
!323 = !DILocalVariable(name: "hp", scope: !324, file: !30, line: 699, type: !11)
!324 = distinct !DILexicalBlock(scope: !325, file: !30, line: 699, column: 55)
!325 = distinct !DILexicalBlock(scope: !322, file: !30, line: 699, column: 9)
!326 = !DILocalVariable(name: "atk", scope: !324, file: !30, line: 699, type: !11)
!327 = !DILocalVariable(name: "def", scope: !324, file: !30, line: 699, type: !11)
!328 = !DILocalVariable(name: "k", scope: !324, file: !30, line: 699, type: !11)
!329 = !DILocalVariable(name: "max", scope: !324, file: !30, line: 699, type: !17)
!330 = !DILocalVariable(name: "ratio", scope: !324, file: !30, line: 699, type: !16)
!331 = !DILocalVariable(name: "sg", scope: !324, file: !30, line: 700, type: !284)
!332 = !DILocalVariable(name: "__r2l38", scope: !333, file: !30, line: 705, type: !10)
!333 = distinct !DILexicalBlock(scope: !334, file: !30, line: 705, column: 49)
!334 = distinct !DILexicalBlock(scope: !42, file: !30, line: 705, column: 5)
!335 = !DILocalVariable(name: "__r2l39", scope: !333, file: !30, line: 705, type: !10)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 96, elements: !256)
!337 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!338 = !DIGlobalVariableExpression(var: !339, expr: !DIExpression())
!339 = distinct !DIGlobalVariable(name: "pending", scope: !340, file: !30, line: 779, type: !354, isLocal: true, isDefinition: true)
!340 = distinct !DISubprogram(name: "Port_FormPresentationOwner", scope: !30, file: !30, line: 777, type: !341, scopeLine: 777, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !343, keyInstructions: true)
!341 = !DISubroutineType(types: !342)
!342 = !{!11}
!343 = !{!344, !345, !346, !347, !348, !353}
!344 = !DILocalVariable(name: "i", scope: !340, file: !30, line: 780, type: !11)
!345 = !DILocalVariable(name: "pass", scope: !340, file: !30, line: 780, type: !11)
!346 = !DILocalVariable(name: "n", scope: !340, file: !30, line: 780, type: !11)
!347 = !DILocalVariable(name: "loadOwner", scope: !340, file: !30, line: 780, type: !11)
!348 = !DILocalVariable(name: "c", scope: !349, file: !30, line: 786, type: !352)
!349 = distinct !DILexicalBlock(scope: !350, file: !30, line: 785, column: 49)
!350 = distinct !DILexicalBlock(scope: !351, file: !30, line: 785, column: 27)
!351 = distinct !DILexicalBlock(scope: !340, file: !30, line: 785, column: 2)
!352 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!353 = !DILocalVariable(name: "a", scope: !349, file: !30, line: 786, type: !11)
!354 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 160, elements: !33)
!355 = !DIGlobalVariableExpression(var: !356, expr: !DIExpression())
!356 = distinct !DIGlobalVariable(name: "trace", scope: !357, file: !30, line: 1524, type: !11, isLocal: true, isDefinition: true)
!357 = distinct !DISubprogram(name: "BtlChar_UpdateMotion", scope: !30, file: !30, line: 1509, type: !43, scopeLine: 1509, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !358, keyInstructions: true)
!358 = !{!359, !360, !361, !363, !364, !367, !369, !371, !373, !376, !377, !378, !382, !383, !384, !385}
!359 = !DILocalVariable(name: "chr", arg: 1, scope: !357, file: !30, line: 1509, type: !45)
!360 = !DILocalVariable(name: "obj", scope: !357, file: !30, line: 1510, type: !262)
!361 = !DILocalVariable(name: "at", scope: !362, file: !30, line: 1519, type: !65)
!362 = distinct !DILexicalBlock(scope: !357, file: !30, line: 1519, column: 5)
!363 = !DILocalVariable(name: "held", scope: !362, file: !30, line: 1519, type: !11)
!364 = !DILocalVariable(name: "__r2l66", scope: !365, file: !30, line: 1520, type: !61)
!365 = distinct !DILexicalBlock(scope: !366, file: !30, line: 1520, column: 16)
!366 = distinct !DILexicalBlock(scope: !362, file: !30, line: 1520, column: 10)
!367 = !DILocalVariable(name: "__r2l67", scope: !365, file: !30, line: 1520, type: !368)
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!369 = !DILocalVariable(name: "__r2l68", scope: !365, file: !30, line: 1520, type: !370)
!370 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64)
!371 = !DILocalVariable(name: "r", scope: !372, file: !30, line: 1521, type: !16)
!372 = distinct !DILexicalBlock(scope: !362, file: !30, line: 1521, column: 7)
!373 = !DILocalVariable(name: "__r2l69", scope: !374, file: !30, line: 1523, type: !61)
!374 = distinct !DILexicalBlock(scope: !375, file: !30, line: 1523, column: 16)
!375 = distinct !DILexicalBlock(scope: !362, file: !30, line: 1523, column: 10)
!376 = !DILocalVariable(name: "__r2l70", scope: !374, file: !30, line: 1523, type: !370)
!377 = !DILocalVariable(name: "__r2l71", scope: !374, file: !30, line: 1523, type: !368)
!378 = !DILocalVariable(name: "__r2l72", scope: !379, file: !30, line: 1527, type: !11)
!379 = distinct !DILexicalBlock(scope: !380, file: !30, line: 1527, column: 11)
!380 = distinct !DILexicalBlock(scope: !381, file: !30, line: 1526, column: 11)
!381 = distinct !DILexicalBlock(scope: !362, file: !30, line: 1524, column: 7)
!382 = !DILocalVariable(name: "__r2l73", scope: !379, file: !30, line: 1527, type: !10)
!383 = !DILocalVariable(name: "__r2l74", scope: !379, file: !30, line: 1527, type: !10)
!384 = !DILocalVariable(name: "__r2l75", scope: !379, file: !30, line: 1527, type: !10)
!385 = !DILocalVariable(name: "__r2l76", scope: !379, file: !30, line: 1527, type: !300)
!386 = !DIGlobalVariableExpression(var: !387, expr: !DIExpression())
!387 = distinct !DIGlobalVariable(name: "tick", scope: !357, file: !30, line: 1524, type: !388, isLocal: true, isDefinition: true)
!388 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 512, elements: !103)
!389 = !DIGlobalVariableExpression(var: !390, expr: !DIExpression())
!390 = distinct !DIGlobalVariable(scope: null, file: !30, line: 1525, type: !391, isLocal: true, isDefinition: true)
!391 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 160, elements: !224)
!392 = !DIGlobalVariableExpression(var: !393, expr: !DIExpression())
!393 = distinct !DIGlobalVariable(scope: null, file: !30, line: 1527, type: !394, isLocal: true, isDefinition: true)
!394 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 168, elements: !395)
!395 = !{!396}
!396 = !DISubrange(count: 21)
!397 = !DIGlobalVariableExpression(var: !398, expr: !DIExpression())
!398 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2021, type: !31, isLocal: true, isDefinition: true)
!399 = !DIGlobalVariableExpression(var: !400, expr: !DIExpression())
!400 = distinct !DIGlobalVariable(name: "slot", scope: !401, file: !30, line: 2130, type: !336, isLocal: true, isDefinition: true)
!401 = distinct !DISubprogram(name: "BtlChar_ResetAll", scope: !30, file: !30, line: 2075, type: !402, scopeLine: 2075, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !404, keyInstructions: true)
!402 = !DISubroutineType(types: !403)
!403 = !{null}
!404 = !{!405, !406, !407, !408, !410, !411, !415, !417, !418, !419, !420, !423, !424, !427, !429, !431, !432, !433, !434, !435, !449, !453, !454, !457, !459, !460, !461, !462, !464}
!405 = !DILocalVariable(name: "i", scope: !401, file: !30, line: 2082, type: !10)
!406 = !DILocalVariable(name: "chr", scope: !401, file: !30, line: 2083, type: !352)
!407 = !DILocalVariable(name: "pad", scope: !401, file: !30, line: 2084, type: !10)
!408 = !DILocalVariable(name: "__r2l82", scope: !409, file: !30, line: 2100, type: !11)
!409 = distinct !DILexicalBlock(scope: !401, file: !30, line: 2100, column: 6)
!410 = !DILocalVariable(name: "__r2l83", scope: !409, file: !30, line: 2100, type: !352)
!411 = !DILocalVariable(name: "g", scope: !412, file: !30, line: 2124, type: !284)
!412 = distinct !DILexicalBlock(scope: !413, file: !30, line: 2124, column: 9)
!413 = distinct !DILexicalBlock(scope: !414, file: !30, line: 2103, column: 46)
!414 = distinct !DILexicalBlock(scope: !401, file: !30, line: 2103, column: 5)
!415 = !DILocalVariable(name: "hp", scope: !416, file: !30, line: 2129, type: !11)
!416 = distinct !DILexicalBlock(scope: !412, file: !30, line: 2129, column: 10)
!417 = !DILocalVariable(name: "atk", scope: !416, file: !30, line: 2129, type: !11)
!418 = !DILocalVariable(name: "def", scope: !416, file: !30, line: 2129, type: !11)
!419 = !DILocalVariable(name: "j", scope: !416, file: !30, line: 2129, type: !11)
!420 = !DILocalVariable(name: "mm", scope: !421, file: !30, line: 2130, type: !282)
!421 = distinct !DILexicalBlock(scope: !422, file: !30, line: 2130, column: 46)
!422 = distinct !DILexicalBlock(scope: !416, file: !30, line: 2130, column: 14)
!423 = !DILocalVariable(name: "v", scope: !421, file: !30, line: 2130, type: !17)
!424 = !DILocalVariable(name: "b", scope: !425, file: !30, line: 2132, type: !11)
!425 = distinct !DILexicalBlock(scope: !426, file: !30, line: 2132, column: 28)
!426 = distinct !DILexicalBlock(scope: !421, file: !30, line: 2132, column: 12)
!427 = !DILocalVariable(name: "b", scope: !428, file: !30, line: 2133, type: !11)
!428 = distinct !DILexicalBlock(scope: !421, file: !30, line: 2133, column: 12)
!429 = !DILocalVariable(name: "__r2l84", scope: !430, file: !30, line: 2134, type: !11)
!430 = distinct !DILexicalBlock(scope: !421, file: !30, line: 2134, column: 13)
!431 = !DILocalVariable(name: "__r2l85", scope: !430, file: !30, line: 2134, type: !11)
!432 = !DILocalVariable(name: "__r2l86", scope: !430, file: !30, line: 2134, type: !10)
!433 = !DILocalVariable(name: "__r2l87", scope: !430, file: !30, line: 2134, type: !10)
!434 = !DILocalVariable(name: "__r2l88", scope: !430, file: !30, line: 2134, type: !300)
!435 = !DILocalVariable(name: "__r2l89", scope: !430, file: !30, line: 2134, type: !436)
!436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !437, size: 64)
!437 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !438, line: 34, baseType: !439)
!438 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!439 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !438, line: 24, size: 384, align: 64, elements: !440)
!440 = !{!441, !442, !443, !444, !445, !446, !447, !448}
!441 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !439, file: !438, line: 25, baseType: !300, size: 64)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !439, file: !438, line: 26, baseType: !11, size: 32, offset: 64)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !439, file: !438, line: 27, baseType: !300, size: 64, offset: 128)
!444 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !439, file: !438, line: 28, baseType: !11, size: 32, offset: 192)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !439, file: !438, line: 29, baseType: !11, size: 32, offset: 224)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !439, file: !438, line: 30, baseType: !11, size: 32, offset: 256)
!447 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !439, file: !438, line: 31, baseType: !11, size: 32, offset: 288)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !439, file: !438, line: 32, baseType: !300, size: 64, offset: 320)
!449 = !DILocalVariable(name: "m", scope: !450, file: !30, line: 2135, type: !282)
!450 = distinct !DILexicalBlock(scope: !451, file: !30, line: 2135, column: 77)
!451 = distinct !DILexicalBlock(scope: !452, file: !30, line: 2135, column: 52)
!452 = distinct !DILexicalBlock(scope: !412, file: !30, line: 2135, column: 10)
!453 = !DILocalVariable(name: "j", scope: !450, file: !30, line: 2135, type: !11)
!454 = !DILocalVariable(name: "value", scope: !455, file: !30, line: 2135, type: !11)
!455 = distinct !DILexicalBlock(scope: !456, file: !30, line: 2135, column: 191)
!456 = distinct !DILexicalBlock(scope: !450, file: !30, line: 2135, column: 175)
!457 = !DILocalVariable(name: "__r2l90", scope: !458, file: !30, line: 2135, type: !10)
!458 = distinct !DILexicalBlock(scope: !450, file: !30, line: 2135, column: 263)
!459 = !DILocalVariable(name: "__r2l91", scope: !458, file: !30, line: 2135, type: !10)
!460 = !DILocalVariable(name: "__r2l92", scope: !458, file: !30, line: 2135, type: !300)
!461 = !DILocalVariable(name: "__r2l93", scope: !458, file: !30, line: 2135, type: !436)
!462 = !DILocalVariable(name: "__r2l94", scope: !463, file: !30, line: 2136, type: !10)
!463 = distinct !DILexicalBlock(scope: !412, file: !30, line: 2136, column: 11)
!464 = !DILocalVariable(name: "__r2l95", scope: !463, file: !30, line: 2136, type: !10)
!465 = !DIGlobalVariableExpression(var: !466, expr: !DIExpression())
!466 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2134, type: !467, isLocal: true, isDefinition: true)
!467 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 472, elements: !468)
!468 = !{!469}
!469 = !DISubrange(count: 59)
!470 = !DIGlobalVariableExpression(var: !471, expr: !DIExpression())
!471 = distinct !DIGlobalVariable(name: "slots", scope: !401, file: !30, line: 2135, type: !472, isLocal: true, isDefinition: true)
!472 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 128, elements: !134)
!473 = !DIGlobalVariableExpression(var: !474, expr: !DIExpression())
!474 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2135, type: !475, isLocal: true, isDefinition: true)
!475 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 624, elements: !476)
!476 = !{!477}
!477 = !DISubrange(count: 78)
!478 = !DIGlobalVariableExpression(var: !479, expr: !DIExpression())
!479 = distinct !DIGlobalVariable(name: "n", scope: !480, file: !30, line: 2251, type: !10, isLocal: true, isDefinition: true)
!480 = distinct !DISubprogram(name: "BtlChars_UpdateMain", scope: !30, file: !30, line: 2239, type: !402, scopeLine: 2239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !481, keyInstructions: true)
!481 = !{!482, !483, !487, !488, !492, !493, !494, !495, !496, !498, !499, !500, !501, !506, !508, !509, !510, !511, !512, !516, !517, !518, !520, !522, !523, !524, !525, !526, !528, !529, !530, !531, !533, !534, !536, !537, !538, !539}
!482 = !DILocalVariable(name: "i", scope: !480, file: !30, line: 2240, type: !10)
!483 = !DILocalVariable(name: "c", scope: !484, file: !30, line: 2254, type: !352)
!484 = distinct !DILexicalBlock(scope: !485, file: !30, line: 2253, column: 50)
!485 = distinct !DILexicalBlock(scope: !486, file: !30, line: 2253, column: 9)
!486 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2244, column: 5)
!487 = !DILocalVariable(name: "at", scope: !484, file: !30, line: 2255, type: !18)
!488 = !DILocalVariable(name: "__r2l96", scope: !489, file: !30, line: 2258, type: !10)
!489 = distinct !DILexicalBlock(scope: !490, file: !30, line: 2258, column: 18)
!490 = distinct !DILexicalBlock(scope: !491, file: !30, line: 2256, column: 193)
!491 = distinct !DILexicalBlock(scope: !484, file: !30, line: 2256, column: 17)
!492 = !DILocalVariable(name: "__r2l97", scope: !489, file: !30, line: 2258, type: !10)
!493 = !DILocalVariable(name: "__r2l98", scope: !489, file: !30, line: 2258, type: !10)
!494 = !DILocalVariable(name: "__r2l99", scope: !489, file: !30, line: 2258, type: !10)
!495 = !DILocalVariable(name: "__r2l100", scope: !489, file: !30, line: 2258, type: !300)
!496 = !DILocalVariable(name: "__r2l101", scope: !497, file: !30, line: 2259, type: !10)
!497 = distinct !DILexicalBlock(scope: !490, file: !30, line: 2259, column: 18)
!498 = !DILocalVariable(name: "__r2l102", scope: !497, file: !30, line: 2259, type: !10)
!499 = !DILocalVariable(name: "__r2l103", scope: !497, file: !30, line: 2259, type: !10)
!500 = !DILocalVariable(name: "__r2l104", scope: !497, file: !30, line: 2259, type: !300)
!501 = !DILocalVariable(name: "c", scope: !502, file: !30, line: 2264, type: !352)
!502 = distinct !DILexicalBlock(scope: !503, file: !30, line: 2263, column: 54)
!503 = distinct !DILexicalBlock(scope: !504, file: !30, line: 2263, column: 13)
!504 = distinct !DILexicalBlock(scope: !505, file: !30, line: 2262, column: 29)
!505 = distinct !DILexicalBlock(scope: !486, file: !30, line: 2262, column: 13)
!506 = !DILocalVariable(name: "__r2l105", scope: !507, file: !30, line: 2265, type: !10)
!507 = distinct !DILexicalBlock(scope: !502, file: !30, line: 2265, column: 18)
!508 = !DILocalVariable(name: "__r2l106", scope: !507, file: !30, line: 2265, type: !10)
!509 = !DILocalVariable(name: "__r2l107", scope: !507, file: !30, line: 2265, type: !10)
!510 = !DILocalVariable(name: "__r2l108", scope: !507, file: !30, line: 2265, type: !10)
!511 = !DILocalVariable(name: "__r2l109", scope: !507, file: !30, line: 2265, type: !300)
!512 = !DILocalVariable(name: "f", scope: !513, file: !30, line: 2267, type: !11)
!513 = distinct !DILexicalBlock(scope: !514, file: !30, line: 2267, column: 27)
!514 = distinct !DILexicalBlock(scope: !515, file: !30, line: 2267, column: 21)
!515 = distinct !DILexicalBlock(scope: !502, file: !30, line: 2266, column: 17)
!516 = !DILocalVariable(name: "mask", scope: !513, file: !30, line: 2267, type: !11)
!517 = !DILocalVariable(name: "m", scope: !513, file: !30, line: 2267, type: !282)
!518 = !DILocalVariable(name: "bits", scope: !513, file: !30, line: 2268, type: !519)
!519 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 288, elements: !77)
!520 = !DILocalVariable(name: "__r2l110", scope: !521, file: !30, line: 2273, type: !10)
!521 = distinct !DILexicalBlock(scope: !504, file: !30, line: 2273, column: 14)
!522 = !DILocalVariable(name: "__r2l111", scope: !521, file: !30, line: 2273, type: !10)
!523 = !DILocalVariable(name: "__r2l112", scope: !521, file: !30, line: 2273, type: !10)
!524 = !DILocalVariable(name: "__r2l113", scope: !521, file: !30, line: 2273, type: !10)
!525 = !DILocalVariable(name: "__r2l114", scope: !521, file: !30, line: 2273, type: !300)
!526 = !DILocalVariable(name: "__r2l115", scope: !527, file: !30, line: 2274, type: !10)
!527 = distinct !DILexicalBlock(scope: !504, file: !30, line: 2274, column: 14)
!528 = !DILocalVariable(name: "__r2l116", scope: !527, file: !30, line: 2274, type: !10)
!529 = !DILocalVariable(name: "__r2l117", scope: !527, file: !30, line: 2274, type: !10)
!530 = !DILocalVariable(name: "__r2l118", scope: !527, file: !30, line: 2274, type: !300)
!531 = !DILocalVariable(name: "largest", scope: !532, file: !30, line: 2277, type: !10)
!532 = distinct !DILexicalBlock(scope: !504, file: !30, line: 2275, column: 13)
!533 = !DILocalVariable(name: "all", scope: !532, file: !30, line: 2278, type: !10)
!534 = !DILocalVariable(name: "__r2l119", scope: !535, file: !30, line: 2279, type: !10)
!535 = distinct !DILexicalBlock(scope: !532, file: !30, line: 2279, column: 18)
!536 = !DILocalVariable(name: "__r2l120", scope: !535, file: !30, line: 2279, type: !10)
!537 = !DILocalVariable(name: "__r2l121", scope: !535, file: !30, line: 2279, type: !10)
!538 = !DILocalVariable(name: "__r2l122", scope: !535, file: !30, line: 2279, type: !300)
!539 = !DILocalVariable(name: "__r2l123", scope: !540, file: !30, line: 2290, type: !45)
!540 = distinct !DILexicalBlock(scope: !541, file: !30, line: 2290, column: 14)
!541 = distinct !DILexicalBlock(scope: !542, file: !30, line: 2289, column: 91)
!542 = distinct !DILexicalBlock(scope: !543, file: !30, line: 2289, column: 13)
!543 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2283, column: 5)
!544 = !DIGlobalVariableExpression(var: !545, expr: !DIExpression())
!545 = distinct !DIGlobalVariable(name: "lost", scope: !480, file: !30, line: 2252, type: !10, isLocal: true, isDefinition: true)
!546 = !DIGlobalVariableExpression(var: !547, expr: !DIExpression())
!547 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2258, type: !548, isLocal: true, isDefinition: true)
!548 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 696, elements: !549)
!549 = !{!550}
!550 = !DISubrange(count: 87)
!551 = !DIGlobalVariableExpression(var: !552, expr: !DIExpression())
!552 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2259, type: !553, isLocal: true, isDefinition: true)
!553 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 384, elements: !554)
!554 = !{!555}
!555 = !DISubrange(count: 48)
!556 = !DIGlobalVariableExpression(var: !557, expr: !DIExpression())
!557 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2265, type: !558, isLocal: true, isDefinition: true)
!558 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 304, elements: !559)
!559 = !{!560}
!560 = !DISubrange(count: 38)
!561 = !DIGlobalVariableExpression(var: !562, expr: !DIExpression())
!562 = distinct !DIGlobalVariable(name: "probe", scope: !480, file: !30, line: 2266, type: !11, isLocal: true, isDefinition: true)
!563 = !DIGlobalVariableExpression(var: !564, expr: !DIExpression())
!564 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2266, type: !394, isLocal: true, isDefinition: true)
!565 = !DIGlobalVariableExpression(var: !566, expr: !DIExpression())
!566 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2270, type: !567, isLocal: true, isDefinition: true)
!567 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 216, elements: !568)
!568 = !{!569}
!569 = !DISubrange(count: 27)
!570 = !DIGlobalVariableExpression(var: !571, expr: !DIExpression())
!571 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2273, type: !572, isLocal: true, isDefinition: true)
!572 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 272, elements: !573)
!573 = !{!574}
!574 = !DISubrange(count: 34)
!575 = !DIGlobalVariableExpression(var: !576, expr: !DIExpression())
!576 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2274, type: !577, isLocal: true, isDefinition: true)
!577 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 456, elements: !578)
!578 = !{!579}
!579 = !DISubrange(count: 57)
!580 = !DIGlobalVariableExpression(var: !581, expr: !DIExpression())
!581 = distinct !DIGlobalVariable(scope: null, file: !30, line: 2279, type: !582, isLocal: true, isDefinition: true)
!582 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 520, elements: !583)
!583 = !{!584}
!584 = !DISubrange(count: 65)
!585 = !DIGlobalVariableExpression(var: !586, expr: !DIExpression())
!586 = distinct !DIGlobalVariable(name: "sCase06Root", scope: !2, file: !30, line: 1642, type: !587, isLocal: true, isDefinition: true)
!587 = !DICompositeType(tag: DW_TAG_array_type, baseType: !588, size: 8704, elements: !103)
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !30, line: 1626, size: 544, elements: !589)
!589 = !{!590, !592, !593, !594, !595, !596, !597, !598, !599, !600, !601, !602, !603, !604, !605}
!590 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !588, file: !30, line: 1627, baseType: !591, size: 96)
!591 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 96, elements: !256)
!592 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !588, file: !30, line: 1628, baseType: !8, size: 32, offset: 96)
!593 = !DIDerivedType(tag: DW_TAG_member, name: "until", scope: !588, file: !30, line: 1629, baseType: !8, size: 32, offset: 128)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "fxAt", scope: !588, file: !30, line: 1630, baseType: !8, size: 32, offset: 160)
!595 = !DIDerivedType(tag: DW_TAG_member, name: "impactAt", scope: !588, file: !30, line: 1631, baseType: !8, size: 32, offset: 192)
!596 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !588, file: !30, line: 1632, baseType: !11, size: 32, offset: 224)
!597 = !DIDerivedType(tag: DW_TAG_member, name: "technique", scope: !588, file: !30, line: 1633, baseType: !11, size: 32, offset: 256)
!598 = !DIDerivedType(tag: DW_TAG_member, name: "landing", scope: !588, file: !30, line: 1634, baseType: !11, size: 32, offset: 288)
!599 = !DIDerivedType(tag: DW_TAG_member, name: "rising", scope: !588, file: !30, line: 1635, baseType: !11, size: 32, offset: 320)
!600 = !DIDerivedType(tag: DW_TAG_member, name: "followingDown", scope: !588, file: !30, line: 1636, baseType: !11, size: 32, offset: 352)
!601 = !DIDerivedType(tag: DW_TAG_member, name: "supportObject", scope: !588, file: !30, line: 1637, baseType: !11, size: 32, offset: 384)
!602 = !DIDerivedType(tag: DW_TAG_member, name: "launchClearance", scope: !588, file: !30, line: 1638, baseType: !15, size: 32, offset: 416)
!603 = !DIDerivedType(tag: DW_TAG_member, name: "rawY", scope: !588, file: !30, line: 1639, baseType: !15, size: 32, offset: 448)
!604 = !DIDerivedType(tag: DW_TAG_member, name: "fxStage", scope: !588, file: !30, line: 1640, baseType: !11, size: 32, offset: 480)
!605 = !DIDerivedType(tag: DW_TAG_member, name: "valid", scope: !588, file: !30, line: 1641, baseType: !11, size: 32, offset: 512)
!606 = !DIGlobalVariableExpression(var: !607, expr: !DIExpression())
!607 = distinct !DIGlobalVariable(name: "slots", scope: !608, file: !609, line: 7, type: !472, isLocal: true, isDefinition: true)
!608 = distinct !DISubprogram(name: "DA_Merge", scope: !609, file: !609, line: 6, type: !610, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !614, keyInstructions: true)
!609 = !DIFile(filename: "port/include/mod_dragon_absorb.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!610 = !DISubroutineType(types: !611)
!611 = !{null, !612, !613}
!612 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!613 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !337, size: 64)
!614 = !{!615, !616, !617, !618, !621}
!615 = !DILocalVariable(name: "dst", arg: 1, scope: !608, file: !609, line: 6, type: !612)
!616 = !DILocalVariable(name: "donor", arg: 2, scope: !608, file: !609, line: 6, type: !613)
!617 = !DILocalVariable(name: "i", scope: !608, file: !609, line: 7, type: !11)
!618 = !DILocalVariable(name: "k", scope: !619, file: !609, line: 8, type: !11)
!619 = distinct !DILexicalBlock(scope: !620, file: !609, line: 8, column: 18)
!620 = distinct !DILexicalBlock(scope: !608, file: !609, line: 8, column: 2)
!621 = !DILocalVariable(name: "v", scope: !619, file: !609, line: 8, type: !17)
!622 = !DIGlobalVariableExpression(var: !623, expr: !DIExpression())
!623 = distinct !DIGlobalVariable(name: "sShadowMelee", scope: !2, file: !624, line: 5, type: !625, isLocal: true, isDefinition: true)
!624 = !DIFile(filename: "port/include/mod_shadow_balance.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!625 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 10432, elements: !626)
!626 = !{!627, !67}
!627 = !DISubrange(count: 163)
!628 = !DIGlobalVariableExpression(var: !629, expr: !DIExpression())
!629 = distinct !DIGlobalVariable(name: "sShadowKi", scope: !2, file: !624, line: 169, type: !630, isLocal: true, isDefinition: true)
!630 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 832, elements: !631)
!631 = !{!632, !67}
!632 = !DISubrange(count: 13)
!633 = !DIGlobalVariableExpression(var: !634, expr: !DIExpression())
!634 = distinct !DIGlobalVariable(name: "sShadowSuper", scope: !2, file: !624, line: 183, type: !635, isLocal: true, isDefinition: true)
!635 = !DICompositeType(tag: DW_TAG_array_type, baseType: !337, size: 192, elements: !636)
!636 = !{!257, !67}
!637 = !DIGlobalVariableExpression(var: !638, expr: !DIExpression())
!638 = distinct !DIGlobalVariable(name: "armed", scope: !639, file: !640, line: 6, type: !11, isLocal: true, isDefinition: true)
!639 = distinct !DISubprogram(name: "Port_FusionCombatTrace", scope: !640, file: !640, line: 5, type: !641, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !645, keyInstructions: true)
!640 = !DIFile(filename: "port/include/mod_fusion_combat_trace.inc", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!641 = !DISubroutineType(types: !642)
!642 = !{null, !45, !643}
!643 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !644, size: 64)
!644 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !32)
!645 = !{!646, !647, !648, !650, !652, !653, !654, !655, !656, !657, !658, !660, !661, !662, !663}
!646 = !DILocalVariable(name: "chr", arg: 1, scope: !639, file: !640, line: 5, type: !45)
!647 = !DILocalVariable(name: "phase", arg: 2, scope: !639, file: !640, line: 5, type: !643)
!648 = !DILocalVariable(name: "m", scope: !639, file: !640, line: 7, type: !649)
!649 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 64)
!650 = !DILocalVariable(name: "obj", scope: !639, file: !640, line: 7, type: !651)
!651 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 64)
!652 = !DILocalVariable(name: "param", scope: !639, file: !640, line: 7, type: !6)
!653 = !DILocalVariable(name: "atk", scope: !639, file: !640, line: 7, type: !6)
!654 = !DILocalVariable(name: "body", scope: !639, file: !640, line: 7, type: !6)
!655 = !DILocalVariable(name: "entry1", scope: !639, file: !640, line: 7, type: !6)
!656 = !DILocalVariable(name: "expectedParam", scope: !639, file: !640, line: 7, type: !6)
!657 = !DILocalVariable(name: "expectedAtk", scope: !639, file: !640, line: 7, type: !6)
!658 = !DILocalVariable(name: "state", scope: !639, file: !640, line: 7, type: !659)
!659 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 288, elements: !77)
!660 = !DILocalVariable(name: "i", scope: !639, file: !640, line: 7, type: !11)
!661 = !DILocalVariable(name: "changed", scope: !639, file: !640, line: 7, type: !11)
!662 = !DILocalVariable(name: "heartbeat", scope: !639, file: !640, line: 7, type: !11)
!663 = !DILocalVariable(name: "who", scope: !639, file: !640, line: 7, type: !11)
!664 = !DIGlobalVariableExpression(var: !665, expr: !DIExpression())
!665 = distinct !DIGlobalVariable(name: "count", scope: !639, file: !640, line: 6, type: !11, isLocal: true, isDefinition: true)
!666 = !DIGlobalVariableExpression(var: !667, expr: !DIExpression())
!667 = distinct !DIGlobalVariable(name: "last", scope: !639, file: !640, line: 6, type: !668, isLocal: true, isDefinition: true)
!668 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 3456, elements: !669)
!669 = !{!39, !78}
!670 = !DIGlobalVariableExpression(var: !671, expr: !DIExpression())
!671 = distinct !DIGlobalVariable(name: "seen", scope: !639, file: !640, line: 6, type: !672, isLocal: true, isDefinition: true)
!672 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 384, elements: !38)
!673 = !DIGlobalVariableExpression(var: !674, expr: !DIExpression())
!674 = distinct !DIGlobalVariable(name: "ticks", scope: !639, file: !640, line: 6, type: !672, isLocal: true, isDefinition: true)
!675 = !DIGlobalVariableExpression(var: !676, expr: !DIExpression())
!676 = distinct !DIGlobalVariable(name: "log", scope: !639, file: !640, line: 6, type: !436, isLocal: true, isDefinition: true)
!677 = !DIGlobalVariableExpression(var: !678, expr: !DIExpression())
!678 = distinct !DIGlobalVariable(scope: null, file: !640, line: 17, type: !679, isLocal: true, isDefinition: true)
!679 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 176, elements: !680)
!680 = !{!681}
!681 = !DISubrange(count: 22)
!682 = !DIGlobalVariableExpression(var: !683, expr: !DIExpression())
!683 = distinct !DIGlobalVariable(scope: null, file: !640, line: 17, type: !684, isLocal: true, isDefinition: true)
!684 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 16, elements: !66)
!685 = !DIGlobalVariableExpression(var: !686, expr: !DIExpression())
!686 = distinct !DIGlobalVariable(scope: null, file: !640, line: 18, type: !687, isLocal: true, isDefinition: true)
!687 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 2048, elements: !688)
!688 = !{!689}
!689 = !DISubrange(count: 256)
!690 = !DIGlobalVariableExpression(var: !691, expr: !DIExpression())
!691 = distinct !DIGlobalVariable(scope: null, file: !30, line: 374, type: !692, isLocal: true, isDefinition: true)
!692 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 736, elements: !693)
!693 = !{!694}
!694 = !DISubrange(count: 92)
!695 = !DIGlobalVariableExpression(var: !696, expr: !DIExpression())
!696 = distinct !DIGlobalVariable(name: "ticks", scope: !697, file: !30, line: 1078, type: !11, isLocal: true, isDefinition: true)
!697 = distinct !DISubprogram(name: "st_rush_collision_audit", scope: !30, file: !30, line: 1077, type: !698, scopeLine: 1077, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !700, keyInstructions: true)
!698 = !DISubroutineType(types: !699)
!699 = !{null, !11}
!700 = !{!701, !702, !703, !704, !705, !706, !710, !711, !712, !714, !715, !716, !717, !718, !719, !720, !721, !722, !723, !724, !725, !726, !727}
!701 = !DILocalVariable(name: "nobodyFrozen", arg: 1, scope: !697, file: !30, line: 1077, type: !11)
!702 = !DILocalVariable(name: "a", scope: !697, file: !30, line: 1078, type: !11)
!703 = !DILocalVariable(name: "b", scope: !697, file: !30, line: 1078, type: !11)
!704 = !DILocalVariable(name: "i", scope: !697, file: !30, line: 1078, type: !11)
!705 = !DILocalVariable(name: "mask", scope: !697, file: !30, line: 1078, type: !11)
!706 = !DILocalVariable(name: "x", scope: !707, file: !30, line: 1083, type: !352)
!707 = distinct !DILexicalBlock(scope: !708, file: !30, line: 1082, column: 68)
!708 = distinct !DILexicalBlock(scope: !709, file: !30, line: 1082, column: 35)
!709 = distinct !DILexicalBlock(scope: !697, file: !30, line: 1082, column: 2)
!710 = !DILocalVariable(name: "y", scope: !707, file: !30, line: 1083, type: !352)
!711 = !DILocalVariable(name: "m", scope: !707, file: !30, line: 1083, type: !282)
!712 = !DILocalVariable(name: "__r2l50", scope: !713, file: !30, line: 1087, type: !10)
!713 = distinct !DILexicalBlock(scope: !707, file: !30, line: 1087, column: 4)
!714 = !DILocalVariable(name: "__r2l51", scope: !713, file: !30, line: 1087, type: !10)
!715 = !DILocalVariable(name: "__r2l52", scope: !713, file: !30, line: 1087, type: !10)
!716 = !DILocalVariable(name: "__r2l53", scope: !713, file: !30, line: 1087, type: !11)
!717 = !DILocalVariable(name: "__r2l54", scope: !713, file: !30, line: 1087, type: !10)
!718 = !DILocalVariable(name: "__r2l55", scope: !713, file: !30, line: 1087, type: !11)
!719 = !DILocalVariable(name: "__r2l56", scope: !713, file: !30, line: 1087, type: !11)
!720 = !DILocalVariable(name: "__r2l57", scope: !713, file: !30, line: 1087, type: !11)
!721 = !DILocalVariable(name: "__r2l58", scope: !713, file: !30, line: 1087, type: !11)
!722 = !DILocalVariable(name: "__r2l59", scope: !713, file: !30, line: 1087, type: !10)
!723 = !DILocalVariable(name: "__r2l60", scope: !713, file: !30, line: 1087, type: !10)
!724 = !DILocalVariable(name: "__r2l61", scope: !713, file: !30, line: 1087, type: !11)
!725 = !DILocalVariable(name: "__r2l62", scope: !713, file: !30, line: 1087, type: !11)
!726 = !DILocalVariable(name: "__r2l63", scope: !713, file: !30, line: 1087, type: !300)
!727 = !DILocalVariable(name: "__r2l64", scope: !713, file: !30, line: 1087, type: !436)
!728 = !DIGlobalVariableExpression(var: !729, expr: !DIExpression())
!729 = distinct !DIGlobalVariable(name: "reports", scope: !697, file: !30, line: 1078, type: !11, isLocal: true, isDefinition: true)
!730 = !DIGlobalVariableExpression(var: !731, expr: !DIExpression())
!731 = distinct !DIGlobalVariable(scope: null, file: !30, line: 1087, type: !732, isLocal: true, isDefinition: true)
!732 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 1168, elements: !733)
!733 = !{!734}
!734 = !DISubrange(count: 146)
!735 = !DIGlobalVariableExpression(var: !736, expr: !DIExpression())
!736 = distinct !DIGlobalVariable(scope: null, file: !30, line: 1805, type: !737, isLocal: true, isDefinition: true)
!737 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 408, elements: !738)
!738 = !{!739}
!739 = !DISubrange(count: 51)
!740 = !DIGlobalVariableExpression(var: !741, expr: !DIExpression())
!741 = distinct !DIGlobalVariable(scope: null, file: !30, line: 1711, type: !742, isLocal: true, isDefinition: true)
!742 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 424, elements: !743)
!743 = !{!744}
!744 = !DISubrange(count: 53)
!745 = !DIGlobalVariableExpression(var: !746, expr: !DIExpression())
!746 = distinct !DIGlobalVariable(scope: null, file: !30, line: 1745, type: !742, isLocal: true, isDefinition: true)
!747 = !DIGlobalVariableExpression(var: !748, expr: !DIExpression())
!748 = distinct !DIGlobalVariable(scope: null, file: !30, line: 1757, type: !749, isLocal: true, isDefinition: true)
!749 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 416, elements: !750)
!750 = !{!751}
!751 = !DISubrange(count: 52)
!752 = !DIGlobalVariableExpression(var: !753, expr: !DIExpression())
!753 = distinct !DIGlobalVariable(scope: null, file: !30, line: 1772, type: !754, isLocal: true, isDefinition: true)
!754 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 464, elements: !755)
!755 = !{!756}
!756 = !DISubrange(count: 58)
!757 = !DIGlobalVariableExpression(var: !638, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!758 = !{i32 7, !"Dwarf Version", i32 4}
!759 = !{i32 2, !"Debug Info Version", i32 3}
!760 = !{i32 1, !"wchar_size", i32 2}
!761 = !{i32 8, !"PIC Level", i32 2}
!762 = !{i32 7, !"uwtable", i32 2}
!763 = !{i32 1, !"MaxTLSAlign", i32 65536}
!764 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!765 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!766 = distinct !DISubprogram(name: "BtlChar_BindObject", scope: !30, file: !30, line: 249, type: !43, scopeLine: 249, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !767, keyInstructions: true)
!767 = !{!768, !769, !770}
!768 = !DILocalVariable(name: "chr", arg: 1, scope: !766, file: !30, line: 249, type: !45)
!769 = !DILocalVariable(name: "obj", scope: !766, file: !30, line: 250, type: !262)
!770 = !DILocalVariable(name: "i", scope: !766, file: !30, line: 251, type: !10)
!771 = !DILocation(line: 0, scope: !766)
!772 = !DILocation(line: 253, column: 43, scope: !766)
!773 = !DILocation(line: 253, column: 18, scope: !766, atomGroup: 1, atomRank: 2)
!774 = !DILocation(line: 253, column: 10, scope: !766)
!775 = !DILocation(line: 253, column: 16, scope: !766, atomGroup: 1, atomRank: 1)
!776 = !DILocation(line: 257, column: 18, scope: !777)
!777 = distinct !DILexicalBlock(scope: !778, file: !30, line: 257, column: 13)
!778 = distinct !DILexicalBlock(scope: !766, file: !30, line: 255, column: 5)
!779 = !DILocation(line: 257, column: 23, scope: !777, atomGroup: 2, atomRank: 2)
!780 = !DILocation(line: 257, column: 23, scope: !777, atomGroup: 2, atomRank: 1)
!781 = !DILocation(line: 258, column: 26, scope: !782)
!782 = distinct !DILexicalBlock(scope: !777, file: !30, line: 257, column: 29)
!783 = !DILocation(line: 258, column: 26, scope: !782, atomGroup: 3, atomRank: 2)
!784 = !DILocation(line: 258, column: 24, scope: !782, atomGroup: 3, atomRank: 1)
!785 = !DILocation(line: 259, column: 9, scope: !782)
!786 = !DILocation(line: 262, column: 11, scope: !766, atomGroup: 4, atomRank: 3)
!787 = !DILocation(line: 262, column: 11, scope: !766, atomGroup: 4, atomRank: 2)
!788 = !DILocation(line: 263, column: 10, scope: !766)
!789 = !DILocation(line: 263, column: 17, scope: !766, atomGroup: 5, atomRank: 1)
!790 = !DILocation(line: 265, column: 13, scope: !791)
!791 = distinct !DILexicalBlock(scope: !792, file: !30, line: 265, column: 13)
!792 = distinct !DILexicalBlock(scope: !793, file: !30, line: 264, column: 29)
!793 = distinct !DILexicalBlock(scope: !766, file: !30, line: 264, column: 5)
!794 = !DILocation(line: 265, column: 26, scope: !791, atomGroup: 9, atomRank: 2)
!795 = !DILocation(line: 265, column: 26, scope: !791, atomGroup: 9, atomRank: 1)
!796 = !DILocation(line: 266, column: 71, scope: !797)
!797 = distinct !DILexicalBlock(scope: !791, file: !30, line: 265, column: 32)
!798 = !DILocation(line: 266, column: 114, scope: !797)
!799 = !DILocation(line: 266, column: 69, scope: !797, atomGroup: 10, atomRank: 2)
!800 = !DILocation(line: 266, column: 28, scope: !797, atomGroup: 10, atomRank: 1)
!801 = !DILocation(line: 267, column: 9, scope: !797)
!802 = !DILocation(line: 265, column: 26, scope: !791, atomGroup: 137, atomRank: 2)
!803 = !DILocation(line: 265, column: 26, scope: !791, atomGroup: 137, atomRank: 1)
!804 = !DILocation(line: 266, column: 69, scope: !797, atomGroup: 138, atomRank: 2)
!805 = !DILocation(line: 266, column: 13, scope: !797)
!806 = !DILocation(line: 266, column: 28, scope: !797, atomGroup: 138, atomRank: 1)
!807 = !DILocation(line: 265, column: 26, scope: !791, atomGroup: 142, atomRank: 2)
!808 = !DILocation(line: 265, column: 26, scope: !791, atomGroup: 142, atomRank: 1)
!809 = !DILocation(line: 266, column: 69, scope: !797, atomGroup: 143, atomRank: 2)
!810 = !DILocation(line: 266, column: 28, scope: !797, atomGroup: 143, atomRank: 1)
!811 = !DILocation(line: 269, column: 5, scope: !766)
!812 = !DILocation(line: 270, column: 5, scope: !766)
!813 = !DILocation(line: 271, column: 5, scope: !766)
!814 = !DILocation(line: 272, column: 17, scope: !766)
!815 = !DILocation(line: 272, column: 5, scope: !766)
!816 = !DILocation(line: 273, column: 5, scope: !766)
!817 = !DILocation(line: 274, column: 38, scope: !766)
!818 = !DILocation(line: 274, column: 6, scope: !766)
!819 = !DILocation(line: 274, column: 58, scope: !766, atomGroup: 13, atomRank: 1)
!820 = !DILocation(line: 275, column: 1, scope: !766, atomGroup: 14, atomRank: 1)
!821 = !DISubprogram(name: "BattleSide_GetObjId", scope: !822, file: !822, line: 187, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!822 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!823 = !DISubroutineType(types: !824)
!824 = !{!10, !10}
!825 = !DISubprogram(name: "BtlChar_GetObj", scope: !30, file: !30, line: 206, type: !826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!826 = !DISubroutineType(types: !827)
!827 = !{!651, !45}
!828 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !30, file: !30, line: 110, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!829 = !DISubroutineType(types: !830)
!830 = !{null, !45, !10}
!831 = !DISubprogram(name: "BtlChar_ClearFlagRange", scope: !30, file: !30, line: 196, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!832 = !DISubroutineType(types: !833)
!833 = !{null, !45, !10, !10}
!834 = !DISubprogram(name: "BtlObj_InitChains", scope: !30, file: !30, line: 239, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!835 = !DISubroutineType(types: !836)
!836 = !{null, !651}
!837 = !DISubprogram(name: "memset", scope: !30, file: !30, line: 103, type: !838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!838 = !DISubroutineType(types: !839)
!839 = !{!840, !840, !10, !6}
!840 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!841 = !DISubprogram(name: "BtlStat_Reset", scope: !30, file: !30, line: 123, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!842 = distinct !DISubprogram(name: "BtlChar_CopyMemberBonus", scope: !30, file: !30, line: 278, type: !829, scopeLine: 278, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !843, keyInstructions: true)
!843 = !{!844, !845, !846, !847}
!844 = !DILocalVariable(name: "chr", arg: 1, scope: !842, file: !30, line: 278, type: !45)
!845 = !DILocalVariable(name: "idx", arg: 2, scope: !842, file: !30, line: 278, type: !10)
!846 = !DILocalVariable(name: "dst", scope: !842, file: !30, line: 279, type: !282)
!847 = !DILocalVariable(name: "src", scope: !842, file: !30, line: 280, type: !848)
!848 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !849, size: 32)
!849 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !850, line: 147, baseType: !851)
!850 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!851 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !850, line: 132, size: 800, elements: !852)
!852 = !{!853, !854, !855, !856, !857, !858, !866, !868, !869, !870, !871}
!853 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !851, file: !850, line: 133, baseType: !10, size: 32)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !851, file: !850, line: 134, baseType: !10, size: 32, offset: 32)
!855 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !851, file: !850, line: 135, baseType: !10, size: 32, offset: 64)
!856 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !851, file: !850, line: 136, baseType: !10, size: 32, offset: 96)
!857 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !851, file: !850, line: 137, baseType: !15, size: 32, offset: 128)
!858 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !851, file: !850, line: 138, baseType: !859, size: 128, offset: 160)
!859 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !850, line: 129, baseType: !860)
!860 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !850, line: 127, size: 128, elements: !861)
!861 = !{!862}
!862 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !860, file: !850, line: 128, baseType: !863, size: 128)
!863 = !DICompositeType(tag: DW_TAG_array_type, baseType: !864, size: 128, elements: !109)
!864 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !865)
!865 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!866 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !851, file: !850, line: 139, baseType: !867, size: 256, offset: 288)
!867 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 256, elements: !109)
!868 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !851, file: !850, line: 141, baseType: !10, size: 32, offset: 544)
!869 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !851, file: !850, line: 143, baseType: !133, size: 128, offset: 576)
!870 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !851, file: !850, line: 144, baseType: !20, size: 32, offset: 704)
!871 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !851, file: !850, line: 146, baseType: !872, size: 64, offset: 736)
!872 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 64, elements: !66)
!873 = !DILocation(line: 0, scope: !842)
!874 = !DILocation(line: 279, column: 47, scope: !842)
!875 = !DILocation(line: 279, column: 42, scope: !842)
!876 = !DILocation(line: 279, column: 42, scope: !842, atomGroup: 1, atomRank: 3)
!877 = !DILocation(line: 279, column: 41, scope: !842, atomGroup: 1, atomRank: 2)
!878 = !DILocation(line: 280, column: 67, scope: !842)
!879 = !DILocation(line: 280, column: 41, scope: !842, atomGroup: 2, atomRank: 3)
!880 = !DILocation(line: 280, column: 41, scope: !842, atomGroup: 2, atomRank: 2)
!881 = !DILocation(line: 282, column: 21, scope: !842)
!882 = !DILocation(line: 282, column: 21, scope: !842, atomGroup: 3, atomRank: 2)
!883 = !DILocation(line: 282, column: 10, scope: !842)
!884 = !DILocation(line: 282, column: 19, scope: !842, atomGroup: 3, atomRank: 1)
!885 = !DILocation(line: 283, column: 21, scope: !842)
!886 = !DILocation(line: 283, column: 21, scope: !842, atomGroup: 4, atomRank: 2)
!887 = !DILocation(line: 283, column: 5, scope: !842)
!888 = !DILocation(line: 283, column: 19, scope: !842, atomGroup: 4, atomRank: 1)
!889 = !DILocation(line: 284, column: 21, scope: !842)
!890 = !DILocation(line: 284, column: 21, scope: !842, atomGroup: 5, atomRank: 2)
!891 = !DILocation(line: 284, column: 5, scope: !842)
!892 = !DILocation(line: 284, column: 19, scope: !842, atomGroup: 5, atomRank: 1)
!893 = !DILocation(line: 285, column: 21, scope: !842)
!894 = !DILocation(line: 285, column: 21, scope: !842, atomGroup: 6, atomRank: 2)
!895 = !DILocation(line: 285, column: 5, scope: !842)
!896 = !DILocation(line: 285, column: 19, scope: !842, atomGroup: 6, atomRank: 1)
!897 = !DILocation(line: 286, column: 21, scope: !842)
!898 = !DILocation(line: 286, column: 21, scope: !842, atomGroup: 7, atomRank: 2)
!899 = !DILocation(line: 286, column: 5, scope: !842)
!900 = !DILocation(line: 286, column: 19, scope: !842, atomGroup: 7, atomRank: 1)
!901 = !DILocation(line: 287, column: 21, scope: !842)
!902 = !DILocation(line: 287, column: 21, scope: !842, atomGroup: 8, atomRank: 2)
!903 = !DILocation(line: 287, column: 5, scope: !842)
!904 = !DILocation(line: 287, column: 19, scope: !842, atomGroup: 8, atomRank: 1)
!905 = !DILocation(line: 288, column: 21, scope: !842)
!906 = !DILocation(line: 288, column: 21, scope: !842, atomGroup: 9, atomRank: 2)
!907 = !DILocation(line: 288, column: 5, scope: !842)
!908 = !DILocation(line: 288, column: 19, scope: !842, atomGroup: 9, atomRank: 1)
!909 = !DILocation(line: 289, column: 1, scope: !842, atomGroup: 10, atomRank: 1)
!910 = !DISubprogram(name: "BattleSide_GetMember", scope: !822, file: !822, line: 193, type: !911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!911 = !DISubroutineType(types: !912)
!912 = !{!913, !10, !10}
!913 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !849, size: 64)
!914 = distinct !DISubprogram(name: "BtlChar_CopyAllBonus", scope: !30, file: !30, line: 292, type: !43, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !915, keyInstructions: true)
!915 = !{!916, !917}
!916 = !DILocalVariable(name: "chr", arg: 1, scope: !914, file: !30, line: 292, type: !45)
!917 = !DILocalVariable(name: "i", scope: !914, file: !30, line: 293, type: !10)
!918 = !DILocation(line: 0, scope: !914)
!919 = !DILocation(line: 295, column: 26, scope: !920)
!920 = distinct !DILexicalBlock(scope: !914, file: !30, line: 295, column: 5)
!921 = !DILocation(line: 295, column: 19, scope: !920, atomGroup: 147, atomRank: 1)
!922 = !DILocation(line: 295, column: 5, scope: !914, atomGroup: 148, atomRank: 1)
!923 = !DILocation(line: 0, scope: !842, inlinedAt: !924)
!924 = distinct !DILocation(line: 296, column: 9, scope: !925)
!925 = distinct !DILexicalBlock(scope: !920, file: !30, line: 295, column: 44)
!926 = !DILocation(line: 279, column: 42, scope: !842, inlinedAt: !924, atomGroup: 1, atomRank: 3)
!927 = !DILocation(line: 279, column: 41, scope: !842, inlinedAt: !924, atomGroup: 1, atomRank: 2)
!928 = !DILocation(line: 280, column: 67, scope: !842, inlinedAt: !924)
!929 = !DILocation(line: 280, column: 41, scope: !842, inlinedAt: !924, atomGroup: 2, atomRank: 3)
!930 = !DILocation(line: 280, column: 41, scope: !842, inlinedAt: !924, atomGroup: 2, atomRank: 2)
!931 = !DILocation(line: 282, column: 21, scope: !842, inlinedAt: !924)
!932 = !DILocation(line: 282, column: 21, scope: !842, inlinedAt: !924, atomGroup: 3, atomRank: 2)
!933 = !DILocation(line: 282, column: 10, scope: !842, inlinedAt: !924)
!934 = !DILocation(line: 282, column: 19, scope: !842, inlinedAt: !924, atomGroup: 3, atomRank: 1)
!935 = !DILocation(line: 283, column: 21, scope: !842, inlinedAt: !924)
!936 = !DILocation(line: 283, column: 21, scope: !842, inlinedAt: !924, atomGroup: 4, atomRank: 2)
!937 = !DILocation(line: 283, column: 5, scope: !842, inlinedAt: !924)
!938 = !DILocation(line: 283, column: 19, scope: !842, inlinedAt: !924, atomGroup: 4, atomRank: 1)
!939 = !DILocation(line: 284, column: 21, scope: !842, inlinedAt: !924)
!940 = !DILocation(line: 284, column: 21, scope: !842, inlinedAt: !924, atomGroup: 5, atomRank: 2)
!941 = !DILocation(line: 284, column: 5, scope: !842, inlinedAt: !924)
!942 = !DILocation(line: 284, column: 19, scope: !842, inlinedAt: !924, atomGroup: 5, atomRank: 1)
!943 = !DILocation(line: 285, column: 21, scope: !842, inlinedAt: !924)
!944 = !DILocation(line: 285, column: 21, scope: !842, inlinedAt: !924, atomGroup: 6, atomRank: 2)
!945 = !DILocation(line: 285, column: 5, scope: !842, inlinedAt: !924)
!946 = !DILocation(line: 285, column: 19, scope: !842, inlinedAt: !924, atomGroup: 6, atomRank: 1)
!947 = !DILocation(line: 286, column: 21, scope: !842, inlinedAt: !924)
!948 = !DILocation(line: 286, column: 21, scope: !842, inlinedAt: !924, atomGroup: 7, atomRank: 2)
!949 = !DILocation(line: 286, column: 5, scope: !842, inlinedAt: !924)
!950 = !DILocation(line: 286, column: 19, scope: !842, inlinedAt: !924, atomGroup: 7, atomRank: 1)
!951 = !DILocation(line: 287, column: 21, scope: !842, inlinedAt: !924)
!952 = !DILocation(line: 287, column: 21, scope: !842, inlinedAt: !924, atomGroup: 8, atomRank: 2)
!953 = !DILocation(line: 287, column: 5, scope: !842, inlinedAt: !924)
!954 = !DILocation(line: 287, column: 19, scope: !842, inlinedAt: !924, atomGroup: 8, atomRank: 1)
!955 = !DILocation(line: 288, column: 21, scope: !842, inlinedAt: !924)
!956 = !DILocation(line: 288, column: 21, scope: !842, inlinedAt: !924, atomGroup: 9, atomRank: 2)
!957 = !DILocation(line: 288, column: 5, scope: !842, inlinedAt: !924)
!958 = !DILocation(line: 288, column: 19, scope: !842, inlinedAt: !924, atomGroup: 9, atomRank: 1)
!959 = !DILocation(line: 295, column: 40, scope: !920, atomGroup: 4, atomRank: 2)
!960 = !DILocation(line: 295, column: 19, scope: !920, atomGroup: 2, atomRank: 1)
!961 = !DILocation(line: 295, column: 5, scope: !914, atomGroup: 3, atomRank: 1)
!962 = distinct !{!962, !963, !964}
!963 = !DILocation(line: 295, column: 5, scope: !914)
!964 = !DILocation(line: 297, column: 5, scope: !914)
!965 = !DILocation(line: 298, column: 1, scope: !914, atomGroup: 6, atomRank: 1)
!966 = distinct !DISubprogram(name: "BtlChar_CopyMemberAbility", scope: !30, file: !30, line: 301, type: !829, scopeLine: 301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !967, keyInstructions: true)
!967 = !{!968, !969, !970, !971, !972}
!968 = !DILocalVariable(name: "chr", arg: 1, scope: !966, file: !30, line: 301, type: !45)
!969 = !DILocalVariable(name: "idx", arg: 2, scope: !966, file: !30, line: 301, type: !10)
!970 = !DILocalVariable(name: "dst", scope: !966, file: !30, line: 302, type: !282)
!971 = !DILocalVariable(name: "src", scope: !966, file: !30, line: 303, type: !848)
!972 = !DILocalVariable(name: "i", scope: !966, file: !30, line: 304, type: !10)
!973 = !DILocation(line: 0, scope: !966)
!974 = !DILocation(line: 302, column: 47, scope: !966)
!975 = !DILocation(line: 302, column: 42, scope: !966)
!976 = !DILocation(line: 302, column: 42, scope: !966, atomGroup: 1, atomRank: 3)
!977 = !DILocation(line: 302, column: 41, scope: !966, atomGroup: 1, atomRank: 2)
!978 = !DILocation(line: 303, column: 67, scope: !966)
!979 = !DILocation(line: 303, column: 41, scope: !966, atomGroup: 2, atomRank: 3)
!980 = !DILocation(line: 303, column: 41, scope: !966, atomGroup: 2, atomRank: 2)
!981 = !DILocation(line: 307, column: 27, scope: !982, atomGroup: 6, atomRank: 2)
!982 = distinct !DILexicalBlock(scope: !983, file: !30, line: 306, column: 29)
!983 = distinct !DILexicalBlock(scope: !966, file: !30, line: 306, column: 5)
!984 = !DILocation(line: 307, column: 25, scope: !982, atomGroup: 6, atomRank: 1)
!985 = !DILocation(line: 307, column: 27, scope: !982)
!986 = !DILocation(line: 307, column: 27, scope: !982, atomGroup: 151, atomRank: 2)
!987 = !DILocation(line: 307, column: 9, scope: !982)
!988 = !DILocation(line: 307, column: 25, scope: !982, atomGroup: 151, atomRank: 1)
!989 = !DILocation(line: 307, column: 27, scope: !982, atomGroup: 155, atomRank: 2)
!990 = !DILocation(line: 307, column: 25, scope: !982, atomGroup: 155, atomRank: 1)
!991 = !DILocation(line: 307, column: 27, scope: !982, atomGroup: 159, atomRank: 2)
!992 = !DILocation(line: 307, column: 25, scope: !982, atomGroup: 159, atomRank: 1)
!993 = !DILocation(line: 309, column: 1, scope: !966, atomGroup: 9, atomRank: 1)
!994 = distinct !DISubprogram(name: "BtlChar_CopyAllAbility", scope: !30, file: !30, line: 312, type: !43, scopeLine: 312, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !995, keyInstructions: true)
!995 = !{!996, !997}
!996 = !DILocalVariable(name: "chr", arg: 1, scope: !994, file: !30, line: 312, type: !45)
!997 = !DILocalVariable(name: "i", scope: !994, file: !30, line: 313, type: !10)
!998 = !DILocation(line: 0, scope: !994)
!999 = !DILocation(line: 315, column: 26, scope: !1000)
!1000 = distinct !DILexicalBlock(scope: !994, file: !30, line: 315, column: 5)
!1001 = !DILocation(line: 315, column: 19, scope: !1000, atomGroup: 163, atomRank: 1)
!1002 = !DILocation(line: 315, column: 5, scope: !994, atomGroup: 164, atomRank: 1)
!1003 = !DILocation(line: 0, scope: !966, inlinedAt: !1004)
!1004 = distinct !DILocation(line: 316, column: 9, scope: !1005)
!1005 = distinct !DILexicalBlock(scope: !1000, file: !30, line: 315, column: 44)
!1006 = !DILocation(line: 302, column: 42, scope: !966, inlinedAt: !1004, atomGroup: 1, atomRank: 3)
!1007 = !DILocation(line: 302, column: 41, scope: !966, inlinedAt: !1004, atomGroup: 1, atomRank: 2)
!1008 = !DILocation(line: 303, column: 67, scope: !966, inlinedAt: !1004)
!1009 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !1004, atomGroup: 2, atomRank: 3)
!1010 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !1004, atomGroup: 2, atomRank: 2)
!1011 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1004, atomGroup: 6, atomRank: 2)
!1012 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !1004, atomGroup: 6, atomRank: 1)
!1013 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1004)
!1014 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1004, atomGroup: 151, atomRank: 2)
!1015 = !DILocation(line: 307, column: 9, scope: !982, inlinedAt: !1004)
!1016 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !1004, atomGroup: 151, atomRank: 1)
!1017 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1004, atomGroup: 155, atomRank: 2)
!1018 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !1004, atomGroup: 155, atomRank: 1)
!1019 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1004, atomGroup: 159, atomRank: 2)
!1020 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !1004, atomGroup: 159, atomRank: 1)
!1021 = !DILocation(line: 315, column: 40, scope: !1000, atomGroup: 4, atomRank: 2)
!1022 = !DILocation(line: 315, column: 19, scope: !1000, atomGroup: 2, atomRank: 1)
!1023 = !DILocation(line: 315, column: 5, scope: !994, atomGroup: 3, atomRank: 1)
!1024 = distinct !{!1024, !1025, !1026}
!1025 = !DILocation(line: 315, column: 5, scope: !994)
!1026 = !DILocation(line: 317, column: 5, scope: !994)
!1027 = !DILocation(line: 318, column: 1, scope: !994, atomGroup: 6, atomRank: 1)
!1028 = distinct !DISubprogram(name: "Port_EggDragonAbsorbBegin", scope: !30, file: !30, line: 342, type: !1029, scopeLine: 342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1031, keyInstructions: true)
!1029 = !DISubroutineType(types: !1030)
!1030 = !{null, !11, !11}
!1031 = !{!1032, !1033}
!1032 = !DILocalVariable(name: "who", arg: 1, scope: !1028, file: !30, line: 342, type: !11)
!1033 = !DILocalVariable(name: "count", arg: 2, scope: !1028, file: !30, line: 342, type: !11)
!1034 = !DILocation(line: 0, scope: !1028)
!1035 = !DILocation(line: 342, column: 60, scope: !1036, atomGroup: 1, atomRank: 1)
!1036 = distinct !DILexicalBlock(scope: !1028, file: !30, line: 342, column: 54)
!1037 = !DILocation(line: 342, column: 69, scope: !1036)
!1038 = !DILocation(line: 342, column: 88, scope: !1036, atomGroup: 3, atomRank: 1)
!1039 = !DILocation(line: 342, column: 95, scope: !1028, atomGroup: 4, atomRank: 1)
!1040 = distinct !DISubprogram(name: "Port_EggMergeDragonBonus", scope: !30, file: !30, line: 345, type: !1029, scopeLine: 345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1041, keyInstructions: true)
!1041 = !{!1042, !1043, !1044, !1045, !1046, !1047}
!1042 = !DILocalVariable(name: "who", arg: 1, scope: !1040, file: !30, line: 345, type: !11)
!1043 = !DILocalVariable(name: "donor", arg: 2, scope: !1040, file: !30, line: 345, type: !11)
!1044 = !DILocalVariable(name: "c", scope: !1040, file: !30, line: 346, type: !352)
!1045 = !DILocalVariable(name: "d", scope: !1040, file: !30, line: 346, type: !352)
!1046 = !DILocalVariable(name: "m", scope: !1040, file: !30, line: 346, type: !282)
!1047 = !DILocalVariable(name: "other", scope: !1040, file: !30, line: 346, type: !282)
!1048 = !DILocation(line: 0, scope: !1040)
!1049 = !DILocation(line: 346, column: 31, scope: !1040, atomGroup: 1, atomRank: 3)
!1050 = !DILocation(line: 346, column: 31, scope: !1040, atomGroup: 1, atomRank: 2)
!1051 = !DILocation(line: 346, column: 67, scope: !1040, atomGroup: 2, atomRank: 3)
!1052 = !DILocation(line: 346, column: 67, scope: !1040, atomGroup: 2, atomRank: 2)
!1053 = !DILocation(line: 347, column: 6, scope: !1054, atomGroup: 3, atomRank: 2)
!1054 = distinct !DILexicalBlock(scope: !1040, file: !30, line: 347, column: 5)
!1055 = !DILocation(line: 347, column: 7, scope: !1054, atomGroup: 3, atomRank: 1)
!1056 = !DILocation(line: 347, column: 33, scope: !1040, atomGroup: 7, atomRank: 3)
!1057 = !DILocation(line: 347, column: 33, scope: !1040, atomGroup: 7, atomRank: 2)
!1058 = !DILocation(line: 347, column: 62, scope: !1040, atomGroup: 8, atomRank: 3)
!1059 = !DILocation(line: 347, column: 62, scope: !1040, atomGroup: 8, atomRank: 2)
!1060 = !DILocation(line: 348, column: 6, scope: !1061, atomGroup: 9, atomRank: 2)
!1061 = distinct !DILexicalBlock(scope: !1040, file: !30, line: 348, column: 5)
!1062 = !DILocation(line: 348, column: 7, scope: !1061, atomGroup: 9, atomRank: 1)
!1063 = !DILocation(line: 348, column: 20, scope: !1061)
!1064 = !DILocation(line: 348, column: 25, scope: !1061, atomGroup: 11, atomRank: 2)
!1065 = !DILocation(line: 348, column: 15, scope: !1061, atomGroup: 11, atomRank: 1)
!1066 = !DILocation(line: 349, column: 14, scope: !1040)
!1067 = !DILocation(line: 349, column: 11, scope: !1040)
!1068 = !DILocation(line: 349, column: 27, scope: !1040)
!1069 = !DILocation(line: 349, column: 20, scope: !1040)
!1070 = !DILocation(line: 0, scope: !608, inlinedAt: !1071)
!1071 = distinct !DILocation(line: 349, column: 2, scope: !1040)
!1072 = !DILocation(line: 0, scope: !619, inlinedAt: !1071)
!1073 = !DILocation(line: 8, column: 57, scope: !619, inlinedAt: !1071)
!1074 = !DILocation(line: 8, column: 46, scope: !619, inlinedAt: !1071)
!1075 = !DILocation(line: 8, column: 63, scope: !619, inlinedAt: !1071)
!1076 = !DILocation(line: 8, column: 67, scope: !619, inlinedAt: !1071)
!1077 = !DILocation(line: 8, column: 67, scope: !619, inlinedAt: !1071, atomGroup: 6, atomRank: 1)
!1078 = !DILocation(line: 8, column: 65, scope: !619, inlinedAt: !1071, atomGroup: 5, atomRank: 2)
!1079 = !DILocation(line: 8, column: 97, scope: !619, inlinedAt: !1071, atomGroup: 8, atomRank: 1)
!1080 = !DILocation(line: 8, column: 96, scope: !619, inlinedAt: !1071, atomGroup: 7, atomRank: 1)
!1081 = !DILocation(line: 8, column: 67, scope: !619, inlinedAt: !1071, atomGroup: 168, atomRank: 1)
!1082 = !DILocation(line: 8, column: 65, scope: !619, inlinedAt: !1071, atomGroup: 169, atomRank: 2)
!1083 = !DILocation(line: 8, column: 97, scope: !619, inlinedAt: !1071, atomGroup: 170, atomRank: 1)
!1084 = !DILocation(line: 8, column: 96, scope: !619, inlinedAt: !1071, atomGroup: 171, atomRank: 1)
!1085 = !DILocation(line: 8, column: 67, scope: !619, inlinedAt: !1071, atomGroup: 176, atomRank: 1)
!1086 = !DILocation(line: 8, column: 65, scope: !619, inlinedAt: !1071, atomGroup: 177, atomRank: 2)
!1087 = !DILocation(line: 8, column: 97, scope: !619, inlinedAt: !1071, atomGroup: 178, atomRank: 1)
!1088 = !DILocation(line: 8, column: 96, scope: !619, inlinedAt: !1071, atomGroup: 179, atomRank: 1)
!1089 = !DILocation(line: 8, column: 67, scope: !619, inlinedAt: !1071, atomGroup: 184, atomRank: 1)
!1090 = !DILocation(line: 8, column: 65, scope: !619, inlinedAt: !1071, atomGroup: 185, atomRank: 2)
!1091 = !DILocation(line: 8, column: 97, scope: !619, inlinedAt: !1071, atomGroup: 186, atomRank: 1)
!1092 = !DILocation(line: 8, column: 96, scope: !619, inlinedAt: !1071, atomGroup: 187, atomRank: 1)
!1093 = !DILocation(line: 350, column: 1, scope: !1040)
!1094 = !DILocation(line: 350, column: 1, scope: !1040, atomGroup: 13, atomRank: 1)
!1095 = !DISubprogram(name: "BtlChar_Get", scope: !30, file: !30, line: 106, type: !1096, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1096 = !DISubroutineType(types: !1097)
!1097 = !{!45, !10}
!1098 = !DISubprogram(name: "BtlMember_GetActive", scope: !30, file: !30, line: 141, type: !1099, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1099 = !DISubroutineType(types: !1100)
!1100 = !{!649, !45}
!1101 = distinct !DISubprogram(name: "BtlChar_Reset", scope: !30, file: !30, line: 382, type: !43, scopeLine: 382, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1102, keyInstructions: true)
!1102 = !{!1103, !1104, !1105, !1106, !1107, !1108, !1109, !1139, !1144, !1146, !1149, !1151, !1152, !1153}
!1103 = !DILocalVariable(name: "chr", arg: 1, scope: !1101, file: !30, line: 382, type: !45)
!1104 = !DILocalVariable(name: "side", scope: !1101, file: !30, line: 383, type: !10)
!1105 = !DILocalVariable(name: "i", scope: !1101, file: !30, line: 384, type: !10)
!1106 = !DILocalVariable(name: "obj", scope: !1101, file: !30, line: 385, type: !262)
!1107 = !DILocalVariable(name: "m", scope: !1101, file: !30, line: 386, type: !848)
!1108 = !DILocalVariable(name: "mem", scope: !1101, file: !30, line: 387, type: !282)
!1109 = !DILocalVariable(name: "res", scope: !1101, file: !30, line: 388, type: !1110)
!1110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1111, size: 32)
!1111 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !850, line: 233, baseType: !1112)
!1112 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !850, line: 221, size: 576, elements: !1113)
!1113 = !{!1114, !1115, !1116, !1117, !1118, !1119, !1120, !1122, !1123, !1125, !1138}
!1114 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !1112, file: !850, line: 222, baseType: !10, size: 32)
!1115 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !1112, file: !850, line: 223, baseType: !10, size: 32, offset: 32)
!1116 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1112, file: !850, line: 224, baseType: !10, size: 32, offset: 64)
!1117 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1112, file: !850, line: 225, baseType: !10, size: 32, offset: 96)
!1118 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !1112, file: !850, line: 226, baseType: !60, size: 64, offset: 128)
!1119 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !1112, file: !850, line: 227, baseType: !10, size: 32, offset: 192)
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1112, file: !850, line: 228, baseType: !1121, size: 64, offset: 224)
!1121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !66)
!1122 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !1112, file: !850, line: 229, baseType: !1121, size: 64, offset: 288)
!1123 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1112, file: !850, line: 230, baseType: !1124, size: 64, offset: 352)
!1124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 64, elements: !66)
!1125 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !1112, file: !850, line: 231, baseType: !1126, size: 128, offset: 416)
!1126 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !850, line: 124, baseType: !1127)
!1127 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !850, line: 116, size: 128, elements: !1128)
!1128 = !{!1129, !1130, !1133, !1134, !1135, !1136, !1137}
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !1127, file: !850, line: 117, baseType: !6, size: 32)
!1130 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !1127, file: !850, line: 118, baseType: !1131, size: 16, offset: 32)
!1131 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !7, line: 15, baseType: !1132)
!1132 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!1133 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !1127, file: !850, line: 119, baseType: !1131, size: 16, offset: 48)
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1127, file: !850, line: 120, baseType: !1131, size: 16, offset: 64)
!1135 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !1127, file: !850, line: 121, baseType: !1131, size: 16, offset: 80)
!1136 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !1127, file: !850, line: 122, baseType: !1131, size: 16, offset: 96)
!1137 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !1127, file: !850, line: 123, baseType: !1131, size: 16, offset: 112)
!1138 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !1112, file: !850, line: 232, baseType: !10, size: 32, offset: 544)
!1139 = !DILocalVariable(name: "from", scope: !1140, file: !30, line: 451, type: !10)
!1140 = distinct !DILexicalBlock(scope: !1141, file: !30, line: 445, column: 24)
!1141 = distinct !DILexicalBlock(scope: !1142, file: !30, line: 445, column: 13)
!1142 = distinct !DILexicalBlock(scope: !1143, file: !30, line: 436, column: 44)
!1143 = distinct !DILexicalBlock(scope: !1101, file: !30, line: 436, column: 5)
!1144 = !DILocalVariable(name: "set", scope: !1145, file: !30, line: 464, type: !859)
!1145 = distinct !DILexicalBlock(scope: !1140, file: !30, line: 463, column: 13)
!1146 = !DILocalVariable(name: "custom", scope: !1147, file: !30, line: 465, type: !849)
!1147 = distinct !DILexicalBlock(scope: !1148, file: !30, line: 465, column: 53)
!1148 = distinct !DILexicalBlock(scope: !1145, file: !30, line: 465, column: 20)
!1149 = !DILocalVariable(name: "__r2l11", scope: !1150, file: !30, line: 471, type: !10)
!1150 = distinct !DILexicalBlock(scope: !1142, file: !30, line: 471, column: 10)
!1151 = !DILocalVariable(name: "__r2l12", scope: !1150, file: !30, line: 471, type: !15)
!1152 = !DILocalVariable(name: "__r2l13", scope: !1150, file: !30, line: 471, type: !10)
!1153 = !DILocalVariable(name: "__r2l14", scope: !1150, file: !30, line: 471, type: !45)
!1154 = distinct !DIAssignID()
!1155 = !DILocation(line: 0, scope: !1145)
!1156 = distinct !DIAssignID()
!1157 = !DILocation(line: 0, scope: !1147)
!1158 = !DILocation(line: 0, scope: !1101)
!1159 = !DILocation(line: 383, column: 21, scope: !1101, atomGroup: 1, atomRank: 2)
!1160 = !DILocation(line: 391, column: 20, scope: !1161, atomGroup: 2, atomRank: 1)
!1161 = distinct !DILexicalBlock(scope: !1101, file: !30, line: 391, column: 8)
!1162 = !DILocation(line: 391, column: 35, scope: !1161)
!1163 = !DILocation(line: 391, column: 60, scope: !1161, atomGroup: 4, atomRank: 1)
!1164 = !DILocation(line: 393, column: 5, scope: !1101)
!1165 = !DILocation(line: 394, column: 17, scope: !1101, atomGroup: 5, atomRank: 2)
!1166 = !DILocation(line: 394, column: 10, scope: !1101)
!1167 = !DILocation(line: 394, column: 15, scope: !1101, atomGroup: 5, atomRank: 1)
!1168 = !DILocation(line: 395, column: 20, scope: !1101)
!1169 = !DILocation(line: 395, column: 48, scope: !1101, atomGroup: 6, atomRank: 3)
!1170 = !DILocation(line: 395, column: 48, scope: !1101, atomGroup: 6, atomRank: 2)
!1171 = !DILocation(line: 395, column: 10, scope: !1101)
!1172 = !DILocation(line: 395, column: 18, scope: !1101, atomGroup: 6, atomRank: 1)
!1173 = !DILocation(line: 397, column: 22, scope: !1101)
!1174 = !DILocation(line: 397, column: 33, scope: !1101)
!1175 = !DILocation(line: 397, column: 53, scope: !1101)
!1176 = !DILocation(line: 397, column: 57, scope: !1101, atomGroup: 8, atomRank: 2)
!1177 = !DILocation(line: 397, column: 44, scope: !1101)
!1178 = !DILocation(line: 397, column: 48, scope: !1101, atomGroup: 8, atomRank: 1)
!1179 = !DILocation(line: 397, column: 39, scope: !1101)
!1180 = !DILocation(line: 397, column: 79, scope: !1101, atomGroup: 7, atomRank: 3)
!1181 = !DILocation(line: 397, column: 79, scope: !1101, atomGroup: 7, atomRank: 2)
!1182 = !DILocation(line: 397, column: 10, scope: !1101)
!1183 = !DILocation(line: 397, column: 19, scope: !1101, atomGroup: 7, atomRank: 1)
!1184 = !DILocation(line: 401, column: 10, scope: !1101)
!1185 = !DILocation(line: 401, column: 18, scope: !1101, atomGroup: 9, atomRank: 1)
!1186 = !DILocation(line: 402, column: 10, scope: !1101)
!1187 = !DILocation(line: 402, column: 18, scope: !1101, atomGroup: 10, atomRank: 1)
!1188 = !DILocation(line: 403, column: 5, scope: !1101)
!1189 = !DILocation(line: 404, column: 5, scope: !1101)
!1190 = !DILocation(line: 405, column: 21, scope: !1101, atomGroup: 11, atomRank: 2)
!1191 = !DILocation(line: 405, column: 10, scope: !1101)
!1192 = !DILocation(line: 405, column: 19, scope: !1101, atomGroup: 11, atomRank: 1)
!1193 = !DILocation(line: 410, column: 18, scope: !1194, atomGroup: 12, atomRank: 2)
!1194 = distinct !DILexicalBlock(scope: !1195, file: !30, line: 410, column: 13)
!1195 = distinct !DILexicalBlock(scope: !1101, file: !30, line: 407, column: 5)
!1196 = !DILocation(line: 410, column: 18, scope: !1194, atomGroup: 12, atomRank: 1)
!1197 = !DILocation(line: 411, column: 48, scope: !1198)
!1198 = distinct !DILexicalBlock(scope: !1194, file: !30, line: 410, column: 24)
!1199 = !DILocation(line: 411, column: 29, scope: !1198)
!1200 = !DILocation(line: 411, column: 53, scope: !1198, atomGroup: 14, atomRank: 2)
!1201 = !DILocation(line: 411, column: 29, scope: !1198, atomGroup: 14, atomRank: 1)
!1202 = !DILocation(line: 411, column: 64, scope: !1198)
!1203 = !DILocation(line: 411, column: 29, scope: !1198, atomGroup: 13, atomRank: 2)
!1204 = !DILocation(line: 411, column: 27, scope: !1198, atomGroup: 13, atomRank: 1)
!1205 = !DILocation(line: 412, column: 9, scope: !1198)
!1206 = !DILocation(line: 415, column: 49, scope: !1207)
!1207 = distinct !DILexicalBlock(scope: !1195, file: !30, line: 413, column: 9)
!1208 = !DILocation(line: 415, column: 39, scope: !1207)
!1209 = !DILocation(line: 415, column: 13, scope: !1207)
!1210 = !DILocation(line: 420, column: 44, scope: !1211)
!1211 = distinct !DILexicalBlock(scope: !1101, file: !30, line: 420, column: 5)
!1212 = !DILocation(line: 422, column: 5, scope: !1101)
!1213 = !DILocation(line: 423, column: 5, scope: !1101)
!1214 = !DILocation(line: 424, column: 5, scope: !1101)
!1215 = !DILocation(line: 425, column: 5, scope: !1101)
!1216 = !DILocation(line: 426, column: 11, scope: !1101, atomGroup: 15, atomRank: 3)
!1217 = !DILocation(line: 427, column: 5, scope: !1101)
!1218 = !DILocation(line: 428, column: 5, scope: !1101)
!1219 = !DILocation(line: 429, column: 5, scope: !1101)
!1220 = !DILocation(line: 430, column: 5, scope: !1101)
!1221 = !DILocation(line: 431, column: 24, scope: !1101, atomGroup: 16, atomRank: 2)
!1222 = !DILocation(line: 431, column: 10, scope: !1101)
!1223 = !DILocation(line: 431, column: 22, scope: !1101, atomGroup: 16, atomRank: 1)
!1224 = !DILocation(line: 432, column: 20, scope: !1101, atomGroup: 17, atomRank: 2)
!1225 = !DILocation(line: 432, column: 10, scope: !1101)
!1226 = !DILocation(line: 432, column: 18, scope: !1101, atomGroup: 17, atomRank: 1)
!1227 = !DILocation(line: 433, column: 19, scope: !1101, atomGroup: 18, atomRank: 2)
!1228 = !DILocation(line: 433, column: 10, scope: !1101)
!1229 = !DILocation(line: 433, column: 17, scope: !1101, atomGroup: 18, atomRank: 1)
!1230 = !DILocation(line: 0, scope: !914, inlinedAt: !1231)
!1231 = distinct !DILocation(line: 434, column: 5, scope: !1101)
!1232 = !DILocation(line: 295, column: 26, scope: !920, inlinedAt: !1231)
!1233 = !DILocation(line: 295, column: 19, scope: !920, inlinedAt: !1231, atomGroup: 147, atomRank: 1)
!1234 = !DILocation(line: 295, column: 5, scope: !914, inlinedAt: !1231, atomGroup: 148, atomRank: 1)
!1235 = !DILocation(line: 0, scope: !842, inlinedAt: !1236)
!1236 = distinct !DILocation(line: 296, column: 9, scope: !925, inlinedAt: !1231)
!1237 = !DILocation(line: 279, column: 42, scope: !842, inlinedAt: !1236, atomGroup: 1, atomRank: 3)
!1238 = !DILocation(line: 279, column: 41, scope: !842, inlinedAt: !1236, atomGroup: 1, atomRank: 2)
!1239 = !DILocation(line: 280, column: 67, scope: !842, inlinedAt: !1236)
!1240 = !DILocation(line: 280, column: 41, scope: !842, inlinedAt: !1236, atomGroup: 2, atomRank: 3)
!1241 = !DILocation(line: 280, column: 41, scope: !842, inlinedAt: !1236, atomGroup: 2, atomRank: 2)
!1242 = !DILocation(line: 282, column: 21, scope: !842, inlinedAt: !1236)
!1243 = !DILocation(line: 282, column: 21, scope: !842, inlinedAt: !1236, atomGroup: 3, atomRank: 2)
!1244 = !DILocation(line: 282, column: 10, scope: !842, inlinedAt: !1236)
!1245 = !DILocation(line: 282, column: 19, scope: !842, inlinedAt: !1236, atomGroup: 3, atomRank: 1)
!1246 = !DILocation(line: 283, column: 21, scope: !842, inlinedAt: !1236)
!1247 = !DILocation(line: 283, column: 21, scope: !842, inlinedAt: !1236, atomGroup: 4, atomRank: 2)
!1248 = !DILocation(line: 283, column: 5, scope: !842, inlinedAt: !1236)
!1249 = !DILocation(line: 283, column: 19, scope: !842, inlinedAt: !1236, atomGroup: 4, atomRank: 1)
!1250 = !DILocation(line: 284, column: 21, scope: !842, inlinedAt: !1236)
!1251 = !DILocation(line: 284, column: 21, scope: !842, inlinedAt: !1236, atomGroup: 5, atomRank: 2)
!1252 = !DILocation(line: 284, column: 5, scope: !842, inlinedAt: !1236)
!1253 = !DILocation(line: 284, column: 19, scope: !842, inlinedAt: !1236, atomGroup: 5, atomRank: 1)
!1254 = !DILocation(line: 285, column: 21, scope: !842, inlinedAt: !1236)
!1255 = !DILocation(line: 285, column: 21, scope: !842, inlinedAt: !1236, atomGroup: 6, atomRank: 2)
!1256 = !DILocation(line: 285, column: 5, scope: !842, inlinedAt: !1236)
!1257 = !DILocation(line: 285, column: 19, scope: !842, inlinedAt: !1236, atomGroup: 6, atomRank: 1)
!1258 = !DILocation(line: 286, column: 21, scope: !842, inlinedAt: !1236)
!1259 = !DILocation(line: 286, column: 21, scope: !842, inlinedAt: !1236, atomGroup: 7, atomRank: 2)
!1260 = !DILocation(line: 286, column: 5, scope: !842, inlinedAt: !1236)
!1261 = !DILocation(line: 286, column: 19, scope: !842, inlinedAt: !1236, atomGroup: 7, atomRank: 1)
!1262 = !DILocation(line: 287, column: 21, scope: !842, inlinedAt: !1236)
!1263 = !DILocation(line: 287, column: 21, scope: !842, inlinedAt: !1236, atomGroup: 8, atomRank: 2)
!1264 = !DILocation(line: 287, column: 5, scope: !842, inlinedAt: !1236)
!1265 = !DILocation(line: 287, column: 19, scope: !842, inlinedAt: !1236, atomGroup: 8, atomRank: 1)
!1266 = !DILocation(line: 288, column: 21, scope: !842, inlinedAt: !1236)
!1267 = !DILocation(line: 288, column: 21, scope: !842, inlinedAt: !1236, atomGroup: 9, atomRank: 2)
!1268 = !DILocation(line: 288, column: 5, scope: !842, inlinedAt: !1236)
!1269 = !DILocation(line: 288, column: 19, scope: !842, inlinedAt: !1236, atomGroup: 9, atomRank: 1)
!1270 = !DILocation(line: 295, column: 40, scope: !920, inlinedAt: !1231, atomGroup: 4, atomRank: 2)
!1271 = !DILocation(line: 295, column: 19, scope: !920, inlinedAt: !1231, atomGroup: 2, atomRank: 1)
!1272 = !DILocation(line: 295, column: 5, scope: !914, inlinedAt: !1231, atomGroup: 3, atomRank: 1)
!1273 = distinct !{!1273, !1274, !1275}
!1274 = !DILocation(line: 295, column: 5, scope: !914, inlinedAt: !1231)
!1275 = !DILocation(line: 297, column: 5, scope: !914, inlinedAt: !1231)
!1276 = !DILocation(line: 0, scope: !994, inlinedAt: !1277)
!1277 = distinct !DILocation(line: 435, column: 5, scope: !1101)
!1278 = !DILocation(line: 315, column: 19, scope: !1000, inlinedAt: !1277, atomGroup: 163, atomRank: 1)
!1279 = !DILocation(line: 315, column: 5, scope: !994, inlinedAt: !1277, atomGroup: 164, atomRank: 1)
!1280 = !DILocation(line: 0, scope: !966, inlinedAt: !1281)
!1281 = distinct !DILocation(line: 316, column: 9, scope: !1005, inlinedAt: !1277)
!1282 = !DILocation(line: 302, column: 42, scope: !966, inlinedAt: !1281, atomGroup: 1, atomRank: 3)
!1283 = !DILocation(line: 302, column: 41, scope: !966, inlinedAt: !1281, atomGroup: 1, atomRank: 2)
!1284 = !DILocation(line: 303, column: 67, scope: !966, inlinedAt: !1281)
!1285 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !1281, atomGroup: 2, atomRank: 3)
!1286 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !1281, atomGroup: 2, atomRank: 2)
!1287 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1281, atomGroup: 6, atomRank: 2)
!1288 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !1281, atomGroup: 6, atomRank: 1)
!1289 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1281)
!1290 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1281, atomGroup: 151, atomRank: 2)
!1291 = !DILocation(line: 307, column: 9, scope: !982, inlinedAt: !1281)
!1292 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !1281, atomGroup: 151, atomRank: 1)
!1293 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1281, atomGroup: 155, atomRank: 2)
!1294 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !1281, atomGroup: 155, atomRank: 1)
!1295 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !1281, atomGroup: 159, atomRank: 2)
!1296 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !1281, atomGroup: 159, atomRank: 1)
!1297 = !DILocation(line: 315, column: 40, scope: !1000, inlinedAt: !1277, atomGroup: 4, atomRank: 2)
!1298 = !DILocation(line: 315, column: 26, scope: !1000, inlinedAt: !1277)
!1299 = !DILocation(line: 315, column: 19, scope: !1000, inlinedAt: !1277, atomGroup: 2, atomRank: 1)
!1300 = !DILocation(line: 315, column: 5, scope: !994, inlinedAt: !1277, atomGroup: 3, atomRank: 1)
!1301 = distinct !{!1301, !1302, !1303}
!1302 = !DILocation(line: 315, column: 5, scope: !994, inlinedAt: !1277)
!1303 = !DILocation(line: 317, column: 5, scope: !994, inlinedAt: !1277)
!1304 = !DILocation(line: 436, column: 19, scope: !1143, atomGroup: 374, atomRank: 1)
!1305 = !DILocation(line: 436, column: 5, scope: !1101, atomGroup: 375, atomRank: 1)
!1306 = !DILocation(line: 437, column: 16, scope: !1142, atomGroup: 22, atomRank: 3)
!1307 = !DILocation(line: 437, column: 15, scope: !1142, atomGroup: 22, atomRank: 2)
!1308 = !DILocation(line: 438, column: 14, scope: !1142)
!1309 = !DILocation(line: 438, column: 22, scope: !1142, atomGroup: 23, atomRank: 1)
!1310 = !DILocation(line: 439, column: 22, scope: !1142, atomGroup: 24, atomRank: 2)
!1311 = !DILocation(line: 439, column: 20, scope: !1142, atomGroup: 24, atomRank: 1)
!1312 = !DILocation(line: 440, column: 24, scope: !1142, atomGroup: 25, atomRank: 2)
!1313 = !DILocation(line: 440, column: 14, scope: !1142)
!1314 = !DILocation(line: 440, column: 22, scope: !1142, atomGroup: 25, atomRank: 1)
!1315 = !DILocation(line: 441, column: 25, scope: !1142)
!1316 = !DILocation(line: 441, column: 56, scope: !1142)
!1317 = !DILocation(line: 441, column: 56, scope: !1142, atomGroup: 26, atomRank: 2)
!1318 = !DILocation(line: 441, column: 14, scope: !1142)
!1319 = !DILocation(line: 441, column: 23, scope: !1142, atomGroup: 26, atomRank: 1)
!1320 = !DILocation(line: 442, column: 23, scope: !1142)
!1321 = !DILocation(line: 442, column: 54, scope: !1142)
!1322 = !DILocation(line: 442, column: 54, scope: !1142, atomGroup: 27, atomRank: 2)
!1323 = !DILocation(line: 442, column: 14, scope: !1142)
!1324 = !DILocation(line: 442, column: 21, scope: !1142, atomGroup: 27, atomRank: 1)
!1325 = !DILocation(line: 443, column: 13, scope: !1142, atomGroup: 28, atomRank: 3)
!1326 = !DILocation(line: 443, column: 13, scope: !1142, atomGroup: 28, atomRank: 2)
!1327 = !DILocation(line: 445, column: 18, scope: !1141, atomGroup: 29, atomRank: 1)
!1328 = !DILocation(line: 451, column: 24, scope: !1140, atomGroup: 30, atomRank: 2)
!1329 = !DILocation(line: 0, scope: !1140)
!1330 = !DILocation(line: 453, column: 30, scope: !1140, atomGroup: 31, atomRank: 1)
!1331 = !DILocation(line: 454, column: 26, scope: !1140, atomGroup: 32, atomRank: 2)
!1332 = !DILocation(line: 454, column: 24, scope: !1140, atomGroup: 32, atomRank: 1)
!1333 = !DILocation(line: 455, column: 28, scope: !1140, atomGroup: 33, atomRank: 2)
!1334 = !DILocation(line: 455, column: 26, scope: !1140, atomGroup: 33, atomRank: 1)
!1335 = !DILocation(line: 456, column: 22, scope: !1336, atomGroup: 34, atomRank: 2)
!1336 = distinct !DILexicalBlock(scope: !1140, file: !30, line: 456, column: 17)
!1337 = !DILocation(line: 456, column: 22, scope: !1336, atomGroup: 34, atomRank: 1)
!1338 = !DILocation(line: 459, column: 47, scope: !1339)
!1339 = distinct !DILexicalBlock(scope: !1336, file: !30, line: 456, column: 28)
!1340 = !DILocation(line: 459, column: 58, scope: !1339)
!1341 = !DILocation(line: 459, column: 21, scope: !1339, atomGroup: 35, atomRank: 3)
!1342 = !DILocation(line: 459, column: 21, scope: !1339, atomGroup: 35, atomRank: 2)
!1343 = !DILocation(line: 460, column: 34, scope: !1339)
!1344 = !DILocation(line: 460, column: 34, scope: !1339, atomGroup: 36, atomRank: 2)
!1345 = !DILocation(line: 460, column: 29, scope: !1339, atomGroup: 36, atomRank: 1)
!1346 = !DILocalVariable(name: "chr", arg: 1, scope: !1347, file: !30, line: 324, type: !45)
!1347 = distinct !DISubprogram(name: "Port_CopyMemberItems", scope: !30, file: !30, line: 324, type: !1348, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1350, keyInstructions: true)
!1348 = !DISubroutineType(types: !1349)
!1349 = !{null, !45, !913}
!1350 = !{!1346, !1351, !1352, !1353}
!1351 = !DILocalVariable(name: "src", arg: 2, scope: !1347, file: !30, line: 324, type: !913)
!1352 = !DILocalVariable(name: "dst", scope: !1347, file: !30, line: 325, type: !282)
!1353 = !DILocalVariable(name: "i", scope: !1347, file: !30, line: 326, type: !10)
!1354 = !DILocation(line: 0, scope: !1347, inlinedAt: !1355)
!1355 = distinct !DILocation(line: 461, column: 17, scope: !1339)
!1356 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1355)
!1357 = distinct !DILexicalBlock(scope: !1358, file: !30, line: 328, column: 29)
!1358 = distinct !DILexicalBlock(scope: !1347, file: !30, line: 328, column: 5)
!1359 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1355, atomGroup: 5, atomRank: 2)
!1360 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1355, atomGroup: 5, atomRank: 1)
!1361 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1355, atomGroup: 195, atomRank: 2)
!1362 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1355, atomGroup: 195, atomRank: 1)
!1363 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1355, atomGroup: 198, atomRank: 2)
!1364 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1355, atomGroup: 198, atomRank: 1)
!1365 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1355, atomGroup: 201, atomRank: 2)
!1366 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1355, atomGroup: 201, atomRank: 1)
!1367 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1355, atomGroup: 204, atomRank: 2)
!1368 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1355, atomGroup: 204, atomRank: 1)
!1369 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1355, atomGroup: 207, atomRank: 2)
!1370 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1355, atomGroup: 207, atomRank: 1)
!1371 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1355, atomGroup: 210, atomRank: 2)
!1372 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1355, atomGroup: 210, atomRank: 1)
!1373 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1355, atomGroup: 11, atomRank: 2)
!1374 = distinct !DILexicalBlock(scope: !1375, file: !30, line: 331, column: 29)
!1375 = distinct !DILexicalBlock(scope: !1347, file: !30, line: 331, column: 5)
!1376 = !DILocation(line: 332, column: 25, scope: !1374, inlinedAt: !1355, atomGroup: 11, atomRank: 1)
!1377 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1355)
!1378 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1355, atomGroup: 213, atomRank: 2)
!1379 = !DILocation(line: 332, column: 25, scope: !1374, inlinedAt: !1355, atomGroup: 213, atomRank: 1)
!1380 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1355, atomGroup: 217, atomRank: 2)
!1381 = !DILocation(line: 332, column: 25, scope: !1374, inlinedAt: !1355, atomGroup: 217, atomRank: 1)
!1382 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1355, atomGroup: 221, atomRank: 2)
!1383 = !DILocation(line: 332, column: 25, scope: !1374, inlinedAt: !1355, atomGroup: 221, atomRank: 1)
!1384 = !DILocation(line: 462, column: 13, scope: !1339)
!1385 = !DILocation(line: 0, scope: !1142)
!1386 = !DILocation(line: 464, column: 69, scope: !1145)
!1387 = !DILocation(line: 465, column: 20, scope: !1148)
!1388 = !DILocation(line: 465, column: 20, scope: !1148, atomGroup: 37, atomRank: 2)
!1389 = !DILocation(line: 465, column: 20, scope: !1148, atomGroup: 37, atomRank: 1)
!1390 = !DILocation(line: 465, column: 54, scope: !1147)
!1391 = !DILocation(line: 465, column: 102, scope: !1147)
!1392 = !DILocation(line: 465, column: 113, scope: !1147)
!1393 = !DILocation(line: 465, column: 126, scope: !1147)
!1394 = !DILocation(line: 465, column: 138, scope: !1147)
!1395 = !DILocation(line: 465, column: 74, scope: !1147)
!1396 = !DILocation(line: 0, scope: !1347, inlinedAt: !1397)
!1397 = distinct !DILocation(line: 465, column: 151, scope: !1147)
!1398 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1397, atomGroup: 5, atomRank: 2)
!1399 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1397, atomGroup: 5, atomRank: 1)
!1400 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1397, atomGroup: 195, atomRank: 2)
!1401 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1397, atomGroup: 195, atomRank: 1)
!1402 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1397, atomGroup: 198, atomRank: 2)
!1403 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1397, atomGroup: 198, atomRank: 1)
!1404 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1397, atomGroup: 201, atomRank: 2)
!1405 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1397, atomGroup: 201, atomRank: 1)
!1406 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1397, atomGroup: 204, atomRank: 2)
!1407 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1397, atomGroup: 204, atomRank: 1)
!1408 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1397, atomGroup: 207, atomRank: 2)
!1409 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1397, atomGroup: 207, atomRank: 1)
!1410 = !DILocation(line: 329, column: 25, scope: !1357, inlinedAt: !1397, atomGroup: 210, atomRank: 2)
!1411 = !DILocation(line: 329, column: 23, scope: !1357, inlinedAt: !1397, atomGroup: 210, atomRank: 1)
!1412 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1397, atomGroup: 11, atomRank: 2)
!1413 = !DILocation(line: 332, column: 25, scope: !1374, inlinedAt: !1397, atomGroup: 11, atomRank: 1)
!1414 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1397, atomGroup: 213, atomRank: 2)
!1415 = !DILocation(line: 332, column: 25, scope: !1374, inlinedAt: !1397, atomGroup: 213, atomRank: 1)
!1416 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1397, atomGroup: 217, atomRank: 2)
!1417 = !DILocation(line: 332, column: 25, scope: !1374, inlinedAt: !1397, atomGroup: 217, atomRank: 1)
!1418 = !DILocation(line: 332, column: 27, scope: !1374, inlinedAt: !1397, atomGroup: 221, atomRank: 2)
!1419 = !DILocation(line: 332, column: 25, scope: !1374, inlinedAt: !1397, atomGroup: 221, atomRank: 1)
!1420 = !DILocation(line: 465, column: 204, scope: !1147, atomGroup: 38, atomRank: 2)
!1421 = !DILocation(line: 465, column: 196, scope: !1147, atomGroup: 38, atomRank: 1)
!1422 = !DILocation(line: 465, column: 211, scope: !1148)
!1423 = !DILocation(line: 465, column: 211, scope: !1147)
!1424 = !DILocation(line: 466, column: 13, scope: !1140)
!1425 = !DILocation(line: 471, column: 35, scope: !1150, atomGroup: 40, atomRank: 2)
!1426 = !DILocation(line: 0, scope: !1150)
!1427 = !DILocation(line: 472, column: 5, scope: !1142, atomGroup: 45, atomRank: 1)
!1428 = !DILocation(line: 436, column: 40, scope: !1143, atomGroup: 44, atomRank: 2)
!1429 = !DILocation(line: 436, column: 26, scope: !1143)
!1430 = !DILocation(line: 436, column: 19, scope: !1143, atomGroup: 20, atomRank: 1)
!1431 = !DILocation(line: 436, column: 5, scope: !1101, atomGroup: 21, atomRank: 1)
!1432 = distinct !{!1432, !1433, !1434}
!1433 = !DILocation(line: 436, column: 5, scope: !1101)
!1434 = !DILocation(line: 472, column: 5, scope: !1101)
!1435 = !DILocation(line: 473, column: 10, scope: !1101)
!1436 = !DILocation(line: 473, column: 17, scope: !1101, atomGroup: 46, atomRank: 1)
!1437 = !DILocation(line: 474, column: 9, scope: !1438)
!1438 = distinct !DILexicalBlock(scope: !1101, file: !30, line: 474, column: 9)
!1439 = !DILocation(line: 474, column: 9, scope: !1438, atomGroup: 47, atomRank: 2)
!1440 = !DILocation(line: 474, column: 9, scope: !1438, atomGroup: 47, atomRank: 1)
!1441 = !DILocation(line: 475, column: 21, scope: !1442, atomGroup: 48, atomRank: 1)
!1442 = distinct !DILexicalBlock(scope: !1438, file: !30, line: 474, column: 42)
!1443 = !DILocation(line: 476, column: 5, scope: !1442)
!1444 = !DILocation(line: 477, column: 11, scope: !1101, atomGroup: 49, atomRank: 3)
!1445 = !DILocation(line: 477, column: 11, scope: !1101, atomGroup: 49, atomRank: 2)
!1446 = !DILocation(line: 478, column: 10, scope: !1101)
!1447 = !DILocation(line: 478, column: 21, scope: !1101)
!1448 = !DILocation(line: 478, column: 5, scope: !1101)
!1449 = !DILocation(line: 478, column: 27, scope: !1101, atomGroup: 50, atomRank: 1)
!1450 = !DILocation(line: 479, column: 10, scope: !1101)
!1451 = !DILocation(line: 479, column: 21, scope: !1101)
!1452 = !DILocation(line: 479, column: 5, scope: !1101)
!1453 = !DILocation(line: 479, column: 27, scope: !1101, atomGroup: 51, atomRank: 1)
!1454 = !DILocation(line: 480, column: 9, scope: !1455)
!1455 = distinct !DILexicalBlock(scope: !1101, file: !30, line: 480, column: 9)
!1456 = !DILocation(line: 480, column: 40, scope: !1455)
!1457 = !DILocation(line: 480, column: 46, scope: !1455, atomGroup: 52, atomRank: 2)
!1458 = !DILocation(line: 480, column: 46, scope: !1455, atomGroup: 52, atomRank: 1)
!1459 = !DILocation(line: 481, column: 9, scope: !1460)
!1460 = distinct !DILexicalBlock(scope: !1455, file: !30, line: 480, column: 52)
!1461 = !DILocation(line: 481, column: 30, scope: !1460)
!1462 = !DILocation(line: 481, column: 36, scope: !1460)
!1463 = !DILocation(line: 481, column: 36, scope: !1460, atomGroup: 53, atomRank: 2)
!1464 = !DILocation(line: 481, column: 36, scope: !1460, atomGroup: 53, atomRank: 1)
!1465 = !DILocation(line: 482, column: 5, scope: !1460)
!1466 = !DILocation(line: 484, column: 5, scope: !1101)
!1467 = !DILocation(line: 485, column: 50, scope: !1468)
!1468 = distinct !DILexicalBlock(scope: !1101, file: !30, line: 485, column: 5)
!1469 = !DILocation(line: 486, column: 5, scope: !1101)
!1470 = !DILocation(line: 488, column: 1, scope: !1101, atomGroup: 54, atomRank: 1)
!1471 = !DISubprogram(name: "BtlChar_SetStage", scope: !30, file: !30, line: 195, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1472 = !DISubprogram(name: "BattleSide_GetOptionA", scope: !822, file: !822, line: 169, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1473 = !DISubprogram(name: "BattleSide_GetOptionB", scope: !822, file: !822, line: 170, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1474 = !DISubprogram(name: "BtlInput_Init", scope: !30, file: !30, line: 111, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1475 = !DISubprogram(name: "BtlAct_ClearQueue", scope: !30, file: !30, line: 218, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1476 = !DISubprogram(name: "BattleSide_IsCpu", scope: !822, file: !822, line: 173, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1477 = !DISubprogram(name: "Port_FightPad", scope: !30, file: !30, line: 409, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1478 = !DISubroutineType(types: !1479)
!1479 = !{!11, !11}
!1480 = !DISubprogram(name: "Port_ThirdAi", scope: !30, file: !30, line: 408, type: !341, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1481 = !DISubprogram(name: "Port_PlayerLog", scope: !30, file: !30, line: 414, type: !1482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1482 = !DISubroutineType(types: !1483)
!1483 = !{null, !11, !11, !11}
!1484 = !DISubprogram(name: "Port_TakeoverApply", scope: !30, file: !30, line: 420, type: !1485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1485 = !DISubroutineType(types: !1486)
!1486 = !{null, !840}
!1487 = !DISubprogram(name: "BtlChar_PlaceAtStart", scope: !30, file: !30, line: 174, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1488 = !DISubprogram(name: "BtlReplay_Rewind", scope: !30, file: !30, line: 187, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1489 = !DISubprogram(name: "BtlChar_ResetLook", scope: !30, file: !30, line: 167, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1490 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !30, file: !30, line: 109, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1491 = !DISubprogram(name: "BtlChar_PoseToObj", scope: !30, file: !30, line: 172, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1492 = !DISubprogram(name: "BtlAnim_Play", scope: !30, file: !30, line: 125, type: !1493, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1493 = !DISubroutineType(types: !1494)
!1494 = !{null, !45, !10, !15}
!1495 = !DISubprogram(name: "BtlObjAnim_SamplePose", scope: !30, file: !30, line: 230, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1496 = !DISubprogram(name: "BtlObjPose_CalcMatrices", scope: !30, file: !30, line: 234, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1497 = !DISubprogram(name: "BattleSide_GetMemberCount", scope: !822, file: !822, line: 186, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1498 = !DISubprogram(name: "BattleSide_GetUnk1FC", scope: !822, file: !822, line: 175, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1499 = !DISubprogram(name: "BattleSide_GetUnk200", scope: !822, file: !822, line: 174, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1500 = !DISubprogram(name: "BattleSide_GetMemberChara", scope: !822, file: !822, line: 183, type: !1501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1501 = !DISubroutineType(types: !1502)
!1502 = !{!10, !10, !10}
!1503 = !DISubprogram(name: "BattleSide_GetMemberCostume", scope: !822, file: !822, line: 184, type: !1501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1504 = !DISubprogram(name: "Port_FightMember", scope: !30, file: !30, line: 450, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1505 = !DISubprogram(name: "Port_FightChara", scope: !30, file: !30, line: 450, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = !DISubprogram(name: "Port_FightCostume", scope: !30, file: !30, line: 450, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1507 = !DISubprogram(name: "Port_ModSelectItems", scope: !30, file: !30, line: 464, type: !1508, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1508 = !DISubroutineType(types: !1509)
!1509 = !{!11, !11, !1510}
!1510 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !865, size: 64)
!1511 = !DISubprogram(name: "BtlMember_Init", scope: !822, file: !822, line: 123, type: !1512, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1512 = !DISubroutineType(types: !1513)
!1513 = !{null, !913, !10, !10, !10, !10, !15, !1514}
!1514 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !859, size: 64)
!1515 = !DISubprogram(name: "BtlMember_LoadParams", scope: !30, file: !30, line: 139, type: !1516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1516 = !DISubroutineType(types: !1517)
!1517 = !{null, !45, !10, !10, !15, !10}
!1518 = !DISubprogram(name: "BattleSide_GetMemberVariant", scope: !822, file: !822, line: 185, type: !1501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1519 = !DISubprogram(name: "BtlMember_HasAbility", scope: !30, file: !30, line: 150, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1520 = !DISubroutineType(types: !1521)
!1521 = !{!10, !45, !10}
!1522 = !DISubprogram(name: "BattleResult_GetPtr", scope: !822, file: !822, line: 101, type: !1523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1523 = !DISubroutineType(types: !1524)
!1524 = !{!1525}
!1525 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1111, size: 64)
!1526 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !30, file: !30, line: 142, type: !1527, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1527 = !DISubroutineType(types: !1528)
!1528 = !{!1529, !45}
!1529 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !139, size: 64)
!1530 = distinct !DISubprogram(name: "Port_PatchFighterSkillData", scope: !30, file: !30, line: 351, type: !43, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1531, keyInstructions: true)
!1531 = !{!1532, !1533, !1534}
!1532 = !DILocalVariable(name: "chr", arg: 1, scope: !1530, file: !30, line: 351, type: !45)
!1533 = !DILocalVariable(name: "obj", scope: !1530, file: !30, line: 353, type: !262)
!1534 = !DILocalVariable(name: "m", scope: !1530, file: !30, line: 353, type: !282)
!1535 = !DILocation(line: 0, scope: !1530)
!1536 = !DILocation(line: 353, column: 36, scope: !1530, atomGroup: 1, atomRank: 3)
!1537 = !DILocation(line: 353, column: 36, scope: !1530, atomGroup: 1, atomRank: 2)
!1538 = !DILocation(line: 353, column: 88, scope: !1530, atomGroup: 2, atomRank: 3)
!1539 = !DILocation(line: 353, column: 88, scope: !1530, atomGroup: 2, atomRank: 2)
!1540 = !DILocation(line: 354, column: 8, scope: !1541, atomGroup: 3, atomRank: 2)
!1541 = distinct !DILexicalBlock(scope: !1530, file: !30, line: 354, column: 8)
!1542 = !DILocation(line: 354, column: 11, scope: !1541, atomGroup: 3, atomRank: 1)
!1543 = !DILocation(line: 356, column: 33, scope: !1544)
!1544 = distinct !DILexicalBlock(scope: !1541, file: !30, line: 354, column: 15)
!1545 = !DILocation(line: 356, column: 42, scope: !1544)
!1546 = !DILocation(line: 356, column: 48, scope: !1544)
!1547 = !DILocation(line: 356, column: 9, scope: !1544)
!1548 = !DILocation(line: 357, column: 32, scope: !1544)
!1549 = !DILocation(line: 357, column: 41, scope: !1544)
!1550 = !DILocation(line: 357, column: 49, scope: !1544)
!1551 = !DILocation(line: 357, column: 147, scope: !1544)
!1552 = !DILocation(line: 357, column: 123, scope: !1544)
!1553 = !DILocation(line: 357, column: 9, scope: !1544)
!1554 = !DILocation(line: 358, column: 21, scope: !1544)
!1555 = !DILocation(line: 358, column: 27, scope: !1544)
!1556 = !DILocation(line: 358, column: 101, scope: !1544)
!1557 = !DILocation(line: 358, column: 175, scope: !1544)
!1558 = !DILocation(line: 358, column: 249, scope: !1544)
!1559 = !DILocalVariable(name: "chara", arg: 1, scope: !1560, file: !624, line: 189, type: !11)
!1560 = distinct !DISubprogram(name: "SB_Apply", scope: !624, file: !624, line: 189, type: !1561, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1563, keyInstructions: true)
!1561 = !DISubroutineType(types: !1562)
!1562 = !{null, !11, !840, !840, !840, !840}
!1563 = !{!1559, !1564, !1565, !1566, !1567, !1568, !1569}
!1564 = !DILocalVariable(name: "param", arg: 2, scope: !1560, file: !624, line: 189, type: !840)
!1565 = !DILocalVariable(name: "melee", arg: 3, scope: !1560, file: !624, line: 189, type: !840)
!1566 = !DILocalVariable(name: "ki", arg: 4, scope: !1560, file: !624, line: 189, type: !840)
!1567 = !DILocalVariable(name: "super", arg: 5, scope: !1560, file: !624, line: 189, type: !840)
!1568 = !DILocalVariable(name: "i", scope: !1560, file: !624, line: 190, type: !11)
!1569 = !DILocalVariable(name: "value", scope: !1570, file: !624, line: 191, type: !1572)
!1570 = distinct !DILexicalBlock(scope: !1571, file: !624, line: 191, column: 11)
!1571 = distinct !DILexicalBlock(scope: !1560, file: !624, line: 191, column: 5)
!1572 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1560, file: !624, line: 191, size: 32, elements: !1573)
!1573 = !{!1574, !1575}
!1574 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !1572, file: !624, line: 191, baseType: !16, size: 32)
!1575 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !1572, file: !624, line: 191, baseType: !1576, size: 32)
!1576 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !1577, line: 40, baseType: !8)
!1577 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!1578 = !DILocation(line: 0, scope: !1560, inlinedAt: !1579)
!1579 = distinct !DILocation(line: 358, column: 9, scope: !1544)
!1580 = !DILocation(line: 190, column: 21, scope: !1581, inlinedAt: !1579, atomGroup: 1, atomRank: 1)
!1581 = distinct !DILexicalBlock(scope: !1560, file: !624, line: 190, column: 11)
!1582 = !DILocation(line: 191, column: 5, scope: !1571, inlinedAt: !1579, atomGroup: 5, atomRank: 2)
!1583 = !DILocation(line: 191, column: 5, scope: !1571, inlinedAt: !1579, atomGroup: 5, atomRank: 1)
!1584 = !DILocation(line: 0, scope: !1570, inlinedAt: !1579)
!1585 = !DILocation(line: 191, column: 99, scope: !1570, inlinedAt: !1579)
!1586 = !DILocalVariable(name: "p", arg: 1, scope: !1587, file: !624, line: 188, type: !21)
!1587 = distinct !DISubprogram(name: "SB_Write32", scope: !624, file: !624, line: 188, type: !1588, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1590, keyInstructions: true)
!1588 = !DISubroutineType(types: !1589)
!1589 = !{null, !21, !11}
!1590 = !{!1586, !1591, !1592}
!1591 = !DILocalVariable(name: "value", arg: 2, scope: !1587, file: !624, line: 188, type: !11)
!1592 = !DILocalVariable(name: "v", scope: !1587, file: !624, line: 188, type: !8)
!1593 = !DILocation(line: 0, scope: !1587, inlinedAt: !1594)
!1594 = distinct !DILocation(line: 191, column: 67, scope: !1570, inlinedAt: !1579)
!1595 = !DILocation(line: 188, scope: !1587, inlinedAt: !1594, atomGroup: 2, atomRank: 1)
!1596 = !DILocation(line: 191, column: 119, scope: !1570, inlinedAt: !1579)
!1597 = !DILocation(line: 192, column: 5, scope: !1598, inlinedAt: !1579, atomGroup: 7, atomRank: 2)
!1598 = distinct !DILexicalBlock(scope: !1560, file: !624, line: 192, column: 5)
!1599 = !DILocation(line: 192, column: 5, scope: !1598, inlinedAt: !1579, atomGroup: 7, atomRank: 1)
!1600 = !DILocation(line: 192, column: 64, scope: !1601, inlinedAt: !1579)
!1601 = distinct !DILexicalBlock(scope: !1602, file: !624, line: 192, column: 29)
!1602 = distinct !DILexicalBlock(scope: !1598, file: !624, line: 192, column: 11)
!1603 = !DILocation(line: 192, column: 62, scope: !1601, inlinedAt: !1579)
!1604 = !DILocation(line: 192, column: 67, scope: !1601, inlinedAt: !1579)
!1605 = !DILocation(line: 192, column: 70, scope: !1601, inlinedAt: !1579)
!1606 = !DILocalVariable(name: "p", arg: 1, scope: !1607, file: !624, line: 187, type: !21)
!1607 = distinct !DISubprogram(name: "SB_Write16", scope: !624, file: !624, line: 187, type: !1588, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1608, keyInstructions: true)
!1608 = !{!1606, !1609}
!1609 = !DILocalVariable(name: "value", arg: 2, scope: !1607, file: !624, line: 187, type: !11)
!1610 = !DILocation(line: 0, scope: !1607, inlinedAt: !1611)
!1611 = distinct !DILocation(line: 192, column: 30, scope: !1601, inlinedAt: !1579)
!1612 = !DILocation(line: 187, column: 55, scope: !1607, inlinedAt: !1611, atomGroup: 1, atomRank: 1)
!1613 = !DILocation(line: 187, scope: !1607, inlinedAt: !1611, atomGroup: 1, atomRank: 1)
!1614 = !DILocation(line: 192, column: 127, scope: !1601, inlinedAt: !1579)
!1615 = !DILocation(line: 0, scope: !1607, inlinedAt: !1616)
!1616 = distinct !DILocation(line: 192, column: 90, scope: !1601, inlinedAt: !1579)
!1617 = !DILocation(line: 187, scope: !1607, inlinedAt: !1616, atomGroup: 1, atomRank: 1)
!1618 = !DILocation(line: 192, column: 26, scope: !1602, inlinedAt: !1579, atomGroup: 11, atomRank: 2)
!1619 = !DILocation(line: 187, column: 55, scope: !1607, inlinedAt: !1611, atomGroup: 673, atomRank: 1)
!1620 = !DILocation(line: 187, scope: !1607, inlinedAt: !1611, atomGroup: 673, atomRank: 1)
!1621 = !DILocation(line: 187, scope: !1607, inlinedAt: !1616, atomGroup: 674, atomRank: 1)
!1622 = !DILocation(line: 192, column: 26, scope: !1602, inlinedAt: !1579, atomGroup: 675, atomRank: 2)
!1623 = !DILocation(line: 187, column: 55, scope: !1607, inlinedAt: !1611, atomGroup: 678, atomRank: 1)
!1624 = !DILocation(line: 187, scope: !1607, inlinedAt: !1611, atomGroup: 678, atomRank: 1)
!1625 = !DILocation(line: 187, scope: !1607, inlinedAt: !1616, atomGroup: 679, atomRank: 1)
!1626 = !DILocation(line: 192, column: 20, scope: !1602, inlinedAt: !1579, atomGroup: 681, atomRank: 1)
!1627 = !DILocation(line: 192, column: 11, scope: !1598, inlinedAt: !1579, atomGroup: 682, atomRank: 1)
!1628 = distinct !{!1628, !1629, !1630}
!1629 = !DILocation(line: 192, column: 11, scope: !1598, inlinedAt: !1579)
!1630 = !DILocation(line: 192, column: 150, scope: !1598, inlinedAt: !1579)
!1631 = !DILocation(line: 192, column: 26, scope: !1602, inlinedAt: !1579, atomGroup: 680, atomRank: 2)
!1632 = !DILocation(line: 187, column: 55, scope: !1607, inlinedAt: !1611, atomGroup: 683, atomRank: 1)
!1633 = !DILocation(line: 187, scope: !1607, inlinedAt: !1611, atomGroup: 683, atomRank: 1)
!1634 = !DILocation(line: 187, scope: !1607, inlinedAt: !1616, atomGroup: 684, atomRank: 1)
!1635 = !DILocation(line: 192, column: 26, scope: !1602, inlinedAt: !1579, atomGroup: 685, atomRank: 2)
!1636 = !DILocation(line: 192, column: 11, scope: !1598, inlinedAt: !1579, atomGroup: 687, atomRank: 1)
!1637 = !DILocation(line: 193, column: 5, scope: !1638, inlinedAt: !1579, atomGroup: 13, atomRank: 2)
!1638 = distinct !DILexicalBlock(scope: !1560, file: !624, line: 193, column: 5)
!1639 = !DILocation(line: 193, column: 5, scope: !1638, inlinedAt: !1579, atomGroup: 13, atomRank: 1)
!1640 = !DILocation(line: 193, column: 60, scope: !1641, inlinedAt: !1579)
!1641 = distinct !DILexicalBlock(scope: !1642, file: !624, line: 193, column: 25)
!1642 = distinct !DILexicalBlock(scope: !1638, file: !624, line: 193, column: 8)
!1643 = !DILocation(line: 0, scope: !1587, inlinedAt: !1644)
!1644 = distinct !DILocation(line: 193, column: 26, scope: !1641, inlinedAt: !1579)
!1645 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 2, atomRank: 1)
!1646 = !DILocation(line: 193, column: 114, scope: !1641, inlinedAt: !1579)
!1647 = !DILocation(line: 0, scope: !1587, inlinedAt: !1648)
!1648 = distinct !DILocation(line: 193, column: 80, scope: !1641, inlinedAt: !1579)
!1649 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 2, atomRank: 1)
!1650 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 231, atomRank: 1)
!1651 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 232, atomRank: 1)
!1652 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 236, atomRank: 1)
!1653 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 237, atomRank: 1)
!1654 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 241, atomRank: 1)
!1655 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 242, atomRank: 1)
!1656 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 246, atomRank: 1)
!1657 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 247, atomRank: 1)
!1658 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 251, atomRank: 1)
!1659 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 252, atomRank: 1)
!1660 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 256, atomRank: 1)
!1661 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 257, atomRank: 1)
!1662 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 261, atomRank: 1)
!1663 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 262, atomRank: 1)
!1664 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 266, atomRank: 1)
!1665 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 267, atomRank: 1)
!1666 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 271, atomRank: 1)
!1667 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 272, atomRank: 1)
!1668 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 276, atomRank: 1)
!1669 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 277, atomRank: 1)
!1670 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 281, atomRank: 1)
!1671 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 282, atomRank: 1)
!1672 = !DILocation(line: 188, scope: !1587, inlinedAt: !1644, atomGroup: 286, atomRank: 1)
!1673 = !DILocation(line: 188, scope: !1587, inlinedAt: !1648, atomGroup: 287, atomRank: 1)
!1674 = !DILocation(line: 194, column: 5, scope: !1675, inlinedAt: !1579, atomGroup: 19, atomRank: 2)
!1675 = distinct !DILexicalBlock(scope: !1560, file: !624, line: 194, column: 5)
!1676 = !DILocation(line: 194, column: 5, scope: !1675, inlinedAt: !1579, atomGroup: 19, atomRank: 1)
!1677 = !DILocation(line: 0, scope: !1587, inlinedAt: !1678)
!1678 = distinct !DILocation(line: 194, column: 28, scope: !1679, inlinedAt: !1579)
!1679 = distinct !DILexicalBlock(scope: !1680, file: !624, line: 194, column: 27)
!1680 = distinct !DILexicalBlock(scope: !1675, file: !624, line: 194, column: 11)
!1681 = !DILocation(line: 188, scope: !1587, inlinedAt: !1678, atomGroup: 2, atomRank: 1)
!1682 = !DILocation(line: 0, scope: !1587, inlinedAt: !1683)
!1683 = distinct !DILocation(line: 194, column: 91, scope: !1679, inlinedAt: !1579)
!1684 = !DILocation(line: 188, scope: !1587, inlinedAt: !1683, atomGroup: 2, atomRank: 1)
!1685 = !DILocation(line: 194, column: 66, scope: !1679, inlinedAt: !1579)
!1686 = !DILocation(line: 188, scope: !1587, inlinedAt: !1678, atomGroup: 291, atomRank: 1)
!1687 = !DILocation(line: 194, column: 129, scope: !1679, inlinedAt: !1579)
!1688 = !DILocation(line: 188, scope: !1587, inlinedAt: !1683, atomGroup: 292, atomRank: 1)
!1689 = !DILocation(line: 188, scope: !1587, inlinedAt: !1678, atomGroup: 296, atomRank: 1)
!1690 = !DILocation(line: 188, scope: !1587, inlinedAt: !1683, atomGroup: 297, atomRank: 1)
!1691 = !DILocation(line: 195, column: 1, scope: !1560, inlinedAt: !1579, atomGroup: 25, atomRank: 1)
!1692 = !DILocation(line: 360, column: 59, scope: !1693)
!1693 = distinct !DILexicalBlock(scope: !1544, file: !30, line: 360, column: 9)
!1694 = !DILocation(line: 361, column: 5, scope: !1544)
!1695 = !DILocation(line: 362, column: 1, scope: !1530, atomGroup: 5, atomRank: 1)
!1696 = !DISubprogram(name: "Port_StoryCombatBind", scope: !30, file: !30, line: 485, type: !1697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1697 = !DISubroutineType(types: !1698)
!1698 = !{null, !840, !11}
!1699 = !DILocation(line: 0, scope: !639)
!1700 = !DILocation(line: 8, column: 6, scope: !1701, atomGroup: 4, atomRank: 2)
!1701 = distinct !DILexicalBlock(scope: !639, file: !640, line: 8, column: 5)
!1702 = !DILocation(line: 8, column: 9, scope: !1701, atomGroup: 4, atomRank: 1)
!1703 = !DILocation(line: 8, column: 38, scope: !639, atomGroup: 7, atomRank: 2)
!1704 = !DILocation(line: 8, column: 51, scope: !1705, atomGroup: 8, atomRank: 1)
!1705 = distinct !DILexicalBlock(scope: !639, file: !640, line: 8, column: 46)
!1706 = !DILocation(line: 9, column: 4, scope: !639, atomGroup: 11, atomRank: 2)
!1707 = !DILocation(line: 9, column: 33, scope: !639, atomGroup: 12, atomRank: 2)
!1708 = !DILocation(line: 9, column: 57, scope: !1709, atomGroup: 13, atomRank: 2)
!1709 = distinct !DILexicalBlock(scope: !639, file: !640, line: 9, column: 56)
!1710 = !DILocation(line: 9, column: 58, scope: !1709, atomGroup: 13, atomRank: 1)
!1711 = !DILocation(line: 10, column: 8, scope: !1712)
!1712 = distinct !DILexicalBlock(scope: !639, file: !640, line: 10, column: 5)
!1713 = !DILocation(line: 10, column: 18, scope: !1712, atomGroup: 16, atomRank: 1)
!1714 = !DILocation(line: 10, column: 39, scope: !1712, atomGroup: 18, atomRank: 1)
!1715 = !DILocation(line: 10, column: 45, scope: !1716, atomGroup: 19, atomRank: 1)
!1716 = distinct !DILexicalBlock(scope: !639, file: !640, line: 10, column: 45)
!1717 = !DILocation(line: 10, column: 46, scope: !1716)
!1718 = !DILocation(line: 11, column: 76, scope: !1719)
!1719 = distinct !DILexicalBlock(scope: !639, file: !640, line: 11, column: 2)
!1720 = !DILocation(line: 11, column: 76, scope: !1719, atomGroup: 22, atomRank: 2)
!1721 = !DILocation(line: 11, column: 92, scope: !1719)
!1722 = !DILocation(line: 11, column: 100, scope: !1719, atomGroup: 24, atomRank: 2)
!1723 = !DILocation(line: 11, column: 92, scope: !1719, atomGroup: 24, atomRank: 1)
!1724 = !DILocation(line: 11, column: 106, scope: !1719)
!1725 = !DILocation(line: 11, column: 92, scope: !1719, atomGroup: 23, atomRank: 2)
!1726 = !DILocation(line: 11, column: 136, scope: !1719)
!1727 = !DILocation(line: 11, column: 136, scope: !1719, atomGroup: 25, atomRank: 2)
!1728 = !DILocation(line: 11, column: 169, scope: !1719)
!1729 = !DILocation(line: 11, column: 169, scope: !1719, atomGroup: 26, atomRank: 2)
!1730 = !DILocation(line: 11, column: 202, scope: !1719, atomGroup: 27, atomRank: 2)
!1731 = !DILocation(line: 11, column: 247, scope: !1719)
!1732 = !DILocation(line: 11, column: 247, scope: !1719, atomGroup: 28, atomRank: 2)
!1733 = !DILocation(line: 11, column: 267, scope: !1719)
!1734 = !DILocation(line: 11, column: 267, scope: !1719, atomGroup: 29, atomRank: 2)
!1735 = !DILocation(line: 11, column: 282, scope: !1719, atomGroup: 30, atomRank: 2)
!1736 = !DILocation(line: 12, column: 15, scope: !639)
!1737 = !DILocation(line: 12, column: 13, scope: !639)
!1738 = !DILocation(line: 12, column: 13, scope: !639, atomGroup: 32, atomRank: 2)
!1739 = !DILocation(line: 12, column: 13, scope: !639, atomGroup: 32, atomRank: 1)
!1740 = !DILocation(line: 12, column: 59, scope: !1741)
!1741 = distinct !DILexicalBlock(scope: !639, file: !640, line: 12, column: 34)
!1742 = !DILocation(line: 12, column: 25, scope: !639)
!1743 = !DILocation(line: 12, column: 30, scope: !639, atomGroup: 31, atomRank: 3)
!1744 = !DILocation(line: 13, column: 5, scope: !1745)
!1745 = distinct !DILexicalBlock(scope: !639, file: !640, line: 13, column: 5)
!1746 = !DILocation(line: 13, column: 13, scope: !1745, atomGroup: 39, atomRank: 2)
!1747 = !DILocation(line: 13, column: 18, scope: !1745, atomGroup: 39, atomRank: 1)
!1748 = !DILocation(line: 12, column: 71, scope: !1741)
!1749 = !DILocation(line: 12, column: 57, scope: !1741, atomGroup: 309, atomRank: 2)
!1750 = !DILocation(line: 12, column: 57, scope: !1741, atomGroup: 313, atomRank: 2)
!1751 = !DILocation(line: 12, column: 57, scope: !1741, atomGroup: 317, atomRank: 2)
!1752 = !DILocation(line: 12, column: 57, scope: !1741, atomGroup: 321, atomRank: 2)
!1753 = !DILocation(line: 12, column: 57, scope: !1741, atomGroup: 325, atomRank: 2)
!1754 = !DILocation(line: 12, column: 57, scope: !1741, atomGroup: 329, atomRank: 2)
!1755 = !DILocation(line: 12, column: 57, scope: !1741, atomGroup: 333, atomRank: 2)
!1756 = !DILocation(line: 12, column: 57, scope: !1741, atomGroup: 337, atomRank: 2)
!1757 = !DILocation(line: 13, column: 20, scope: !1745)
!1758 = !DILocation(line: 13, column: 20, scope: !1745, atomGroup: 40, atomRank: 2)
!1759 = !DILocation(line: 13, column: 29, scope: !1745, atomGroup: 40, atomRank: 1)
!1760 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 47, atomRank: 1)
!1761 = distinct !DILexicalBlock(scope: !639, file: !640, line: 14, column: 2)
!1762 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 341, atomRank: 1)
!1763 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 345, atomRank: 1)
!1764 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 349, atomRank: 1)
!1765 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 353, atomRank: 1)
!1766 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 357, atomRank: 1)
!1767 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 361, atomRank: 1)
!1768 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 365, atomRank: 1)
!1769 = !DILocation(line: 14, column: 30, scope: !1761, atomGroup: 369, atomRank: 1)
!1770 = !DILocation(line: 14, column: 40, scope: !639)
!1771 = !DILocation(line: 14, column: 49, scope: !639, atomGroup: 50, atomRank: 1)
!1772 = !DILocation(line: 15, column: 8, scope: !639)
!1773 = !DILocation(line: 15, column: 8, scope: !639, atomGroup: 51, atomRank: 2)
!1774 = !DILocation(line: 15, column: 36, scope: !639)
!1775 = !DILocation(line: 15, column: 36, scope: !639, atomGroup: 52, atomRank: 2)
!1776 = !DILocation(line: 15, column: 67, scope: !639)
!1777 = !DILocation(line: 15, column: 67, scope: !639, atomGroup: 53, atomRank: 2)
!1778 = !DILocation(line: 15, column: 95, scope: !639)
!1779 = !DILocation(line: 15, column: 95, scope: !639, atomGroup: 54, atomRank: 2)
!1780 = !DILocation(line: 16, column: 10, scope: !1781)
!1781 = distinct !DILexicalBlock(scope: !639, file: !640, line: 16, column: 5)
!1782 = !DILocation(line: 16, column: 5, scope: !1781)
!1783 = !DILocation(line: 16, column: 5, scope: !1781, atomGroup: 55, atomRank: 2)
!1784 = !DILocation(line: 16, column: 17, scope: !1781, atomGroup: 55, atomRank: 1)
!1785 = !DILocation(line: 16, column: 19, scope: !1781)
!1786 = !DILocation(line: 16, column: 38, scope: !1781, atomGroup: 56, atomRank: 1)
!1787 = !DILocation(line: 16, column: 77, scope: !1788)
!1788 = distinct !DILexicalBlock(scope: !1781, file: !640, line: 16, column: 62)
!1789 = !DILocation(line: 16, column: 96, scope: !1788)
!1790 = !DILocation(line: 16, column: 112, scope: !1788)
!1791 = !DILocation(line: 16, column: 94, scope: !1788, atomGroup: 58, atomRank: 2)
!1792 = !DILocation(line: 16, column: 149, scope: !1788)
!1793 = !DILocation(line: 16, column: 165, scope: !1788)
!1794 = !DILocation(line: 16, column: 147, scope: !1788, atomGroup: 59, atomRank: 2)
!1795 = !DILocation(line: 16, column: 171, scope: !1788)
!1796 = !DILocation(line: 17, column: 6, scope: !1797)
!1797 = distinct !DILexicalBlock(scope: !639, file: !640, line: 17, column: 5)
!1798 = !DILocation(line: 17, column: 6, scope: !1797, atomGroup: 60, atomRank: 2)
!1799 = !DILocation(line: 17, column: 5, scope: !1797, atomGroup: 60, atomRank: 1)
!1800 = !DILocation(line: 17, column: 91, scope: !639)
!1801 = !DILocation(line: 17, column: 91, scope: !639, atomGroup: 303, atomRank: 2)
!1802 = !DILocation(line: 17, column: 91, scope: !639, atomGroup: 303, atomRank: 1)
!1803 = !DILocation(line: 18, column: 5, scope: !1804, atomGroup: 304, atomRank: 1)
!1804 = distinct !DILexicalBlock(scope: !639, file: !640, line: 18, column: 5)
!1805 = !DILocation(line: 17, column: 15, scope: !1806, atomGroup: 61, atomRank: 2)
!1806 = distinct !DILexicalBlock(scope: !1797, file: !640, line: 17, column: 10)
!1807 = !DILocation(line: 17, column: 14, scope: !1806, atomGroup: 61, atomRank: 1)
!1808 = !DILocation(line: 17, column: 53, scope: !1809, atomGroup: 62, atomRank: 2)
!1809 = distinct !DILexicalBlock(scope: !1806, file: !640, line: 17, column: 53)
!1810 = !DILocation(line: 17, column: 53, scope: !1809, atomGroup: 62, atomRank: 1)
!1811 = !DILocation(line: 17, column: 91, scope: !639, atomGroup: 301, atomRank: 2)
!1812 = !DILocation(line: 17, column: 91, scope: !639, atomGroup: 301, atomRank: 1)
!1813 = !DILocation(line: 18, column: 5, scope: !1804, atomGroup: 302, atomRank: 1)
!1814 = !DILocation(line: 17, column: 57, scope: !1809)
!1815 = !DILocation(line: 18, column: 5, scope: !1804)
!1816 = !DILocation(line: 17, column: 91, scope: !639, atomGroup: 63, atomRank: 2)
!1817 = !DILocation(line: 17, column: 91, scope: !639, atomGroup: 63, atomRank: 1)
!1818 = !DILocation(line: 18, column: 5, scope: !1804, atomGroup: 64, atomRank: 2)
!1819 = !DILocation(line: 18, column: 5, scope: !1804, atomGroup: 64, atomRank: 1)
!1820 = !DILocation(line: 18, column: 296, scope: !1821)
!1821 = distinct !DILexicalBlock(scope: !1804, file: !640, line: 18, column: 9)
!1822 = !DILocation(line: 18, column: 305, scope: !1821)
!1823 = !DILocation(line: 18, column: 314, scope: !1821)
!1824 = !DILocation(line: 18, column: 331, scope: !1821)
!1825 = !DILocation(line: 18, column: 346, scope: !1821)
!1826 = !DILocation(line: 18, column: 357, scope: !1821)
!1827 = !DILocation(line: 18, column: 364, scope: !1821)
!1828 = !DILocation(line: 18, column: 464, scope: !1821, atomGroup: 65, atomRank: 2)
!1829 = !DILocation(line: 18, column: 464, scope: !1821, atomGroup: 65, atomRank: 1)
!1830 = !DILocation(line: 18, column: 10, scope: !1821)
!1831 = !DILocation(line: 19, column: 6, scope: !1832)
!1832 = distinct !DILexicalBlock(scope: !1821, file: !640, line: 19, column: 6)
!1833 = !DILocation(line: 19, column: 14, scope: !1832, atomGroup: 66, atomRank: 2)
!1834 = !DILocation(line: 19, column: 19, scope: !1832, atomGroup: 66, atomRank: 1)
!1835 = !DILocation(line: 19, column: 32, scope: !1832)
!1836 = !DILocation(line: 19, column: 40, scope: !1832, atomGroup: 68, atomRank: 2)
!1837 = !DILocation(line: 19, column: 30, scope: !1832, atomGroup: 68, atomRank: 1)
!1838 = !DILocation(line: 19, column: 51, scope: !1832)
!1839 = !DILocation(line: 19, column: 44, scope: !1832)
!1840 = !DILocation(line: 19, column: 59, scope: !1841)
!1841 = distinct !DILexicalBlock(scope: !1821, file: !640, line: 19, column: 59)
!1842 = !DILocation(line: 19, column: 64, scope: !1841, atomGroup: 69, atomRank: 2)
!1843 = !DILocation(line: 19, column: 64, scope: !1841, atomGroup: 69, atomRank: 1)
!1844 = !DILocation(line: 19, column: 78, scope: !1845)
!1845 = distinct !DILexicalBlock(scope: !1841, file: !640, line: 19, column: 70)
!1846 = !DILocation(line: 19, column: 71, scope: !1845)
!1847 = !DILocation(line: 19, column: 86, scope: !1845, atomGroup: 70, atomRank: 1)
!1848 = !DILocation(line: 19, column: 89, scope: !1845)
!1849 = !DILocation(line: 20, column: 1, scope: !639, atomGroup: 71, atomRank: 1)
!1850 = distinct !DISubprogram(name: "Port_FusionReloadCheckpoint", scope: !30, file: !30, line: 501, type: !1851, scopeLine: 501, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1853, keyInstructions: true)
!1851 = !DISubroutineType(types: !1852)
!1852 = !{null, !11, !643}
!1853 = !{!1854, !1855, !1856, !1857, !1858, !1860, !1861, !1862, !1863, !1864, !1865, !1866}
!1854 = !DILocalVariable(name: "who", arg: 1, scope: !1850, file: !30, line: 501, type: !11)
!1855 = !DILocalVariable(name: "stage", arg: 2, scope: !1850, file: !30, line: 501, type: !643)
!1856 = !DILocalVariable(name: "c", scope: !1850, file: !30, line: 502, type: !352)
!1857 = !DILocalVariable(name: "action", scope: !1850, file: !30, line: 504, type: !11)
!1858 = !DILocalVariable(name: "__r2l15", scope: !1859, file: !30, line: 508, type: !10)
!1859 = distinct !DILexicalBlock(scope: !1850, file: !30, line: 508, column: 6)
!1860 = !DILocalVariable(name: "__r2l16", scope: !1859, file: !30, line: 508, type: !10)
!1861 = !DILocalVariable(name: "__r2l17", scope: !1859, file: !30, line: 508, type: !10)
!1862 = !DILocalVariable(name: "__r2l18", scope: !1859, file: !30, line: 508, type: !10)
!1863 = !DILocalVariable(name: "__r2l19", scope: !1859, file: !30, line: 508, type: !10)
!1864 = !DILocalVariable(name: "__r2l20", scope: !1859, file: !30, line: 508, type: !11)
!1865 = !DILocalVariable(name: "__r2l21", scope: !1859, file: !30, line: 508, type: !11)
!1866 = !DILocalVariable(name: "__r2l22", scope: !1859, file: !30, line: 508, type: !643)
!1867 = !DILocation(line: 0, scope: !1850)
!1868 = !DILocation(line: 502, column: 36, scope: !1850, atomGroup: 1, atomRank: 3)
!1869 = !DILocation(line: 502, column: 36, scope: !1850, atomGroup: 1, atomRank: 2)
!1870 = !DILocation(line: 505, column: 10, scope: !1871, atomGroup: 2, atomRank: 2)
!1871 = distinct !DILexicalBlock(scope: !1850, file: !30, line: 505, column: 9)
!1872 = !DILocation(line: 505, column: 9, scope: !1871, atomGroup: 2, atomRank: 1)
!1873 = !DILocation(line: 506, column: 14, scope: !1850, atomGroup: 4, atomRank: 2)
!1874 = !DILocation(line: 507, column: 24, scope: !1875, atomGroup: 5, atomRank: 1)
!1875 = distinct !DILexicalBlock(scope: !1850, file: !30, line: 507, column: 9)
!1876 = !DILocation(line: 508, column: 34, scope: !1859)
!1877 = !DILocation(line: 508, column: 34, scope: !1859, atomGroup: 8, atomRank: 2)
!1878 = !DILocation(line: 0, scope: !1859)
!1879 = !DILocation(line: 508, column: 75, scope: !1859)
!1880 = !DILocation(line: 508, column: 75, scope: !1859, atomGroup: 9, atomRank: 2)
!1881 = !DILocation(line: 508, column: 112, scope: !1859)
!1882 = !DILocation(line: 508, column: 112, scope: !1859, atomGroup: 10, atomRank: 2)
!1883 = !DILocation(line: 508, column: 143, scope: !1859, atomGroup: 11, atomRank: 2)
!1884 = !DILocation(line: 508, column: 185, scope: !1859)
!1885 = !DILocation(line: 508, column: 185, scope: !1859, atomGroup: 12, atomRank: 2)
!1886 = !DILocation(line: 508, column: 333, scope: !1859)
!1887 = !DILocation(line: 509, column: 1, scope: !1850)
!1888 = !DILocation(line: 509, column: 1, scope: !1850, atomGroup: 16, atomRank: 1)
!1889 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !30, file: !30, line: 219, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1890 = !DISubroutineType(types: !1891)
!1891 = !{!10, !45}
!1892 = !DISubprogram(name: "BtlAnim_GetId", scope: !640, file: !640, line: 4, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1893 = !DISubprogram(name: "Port_FusionStageLog", scope: !30, file: !30, line: 503, type: !1894, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1894 = !DISubroutineType(types: !1895)
!1895 = !{null, !643, !11, !11, !11, !11, !11, !11, !11, !11}
!1896 = distinct !DIAssignID()
!1897 = !DILocation(line: 0, scope: !324)
!1898 = distinct !DIAssignID()
!1899 = distinct !DIAssignID()
!1900 = !DILocation(line: 0, scope: !42)
!1901 = !DILocalVariable(name: "chr", arg: 1, scope: !1902, file: !30, line: 493, type: !45)
!1902 = distinct !DISubprogram(name: "Port_GtBaseClosingReload", scope: !30, file: !30, line: 493, type: !1903, scopeLine: 493, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1905, keyInstructions: true)
!1903 = !DISubroutineType(types: !1904)
!1904 = !{!11, !45}
!1905 = !{!1901, !1906, !1907}
!1906 = !DILocalVariable(name: "m", scope: !1902, file: !30, line: 494, type: !282)
!1907 = !DILocalVariable(name: "action", scope: !1902, file: !30, line: 495, type: !10)
!1908 = !DILocation(line: 0, scope: !1902, inlinedAt: !1909)
!1909 = distinct !DILocation(line: 522, column: 25, scope: !42)
!1910 = !DILocation(line: 494, column: 39, scope: !1902, inlinedAt: !1909, atomGroup: 1, atomRank: 3)
!1911 = !DILocation(line: 494, column: 39, scope: !1902, inlinedAt: !1909, atomGroup: 1, atomRank: 2)
!1912 = !DILocation(line: 495, column: 18, scope: !1902, inlinedAt: !1909, atomGroup: 2, atomRank: 2)
!1913 = !DILocation(line: 496, column: 12, scope: !1902, inlinedAt: !1909, atomGroup: 4, atomRank: 2)
!1914 = !DILocation(line: 496, column: 14, scope: !1902, inlinedAt: !1909, atomGroup: 4, atomRank: 1)
!1915 = !DILocation(line: 496, column: 20, scope: !1902, inlinedAt: !1909)
!1916 = !DILocation(line: 496, column: 34, scope: !1902, inlinedAt: !1909)
!1917 = !DILocation(line: 496, column: 26, scope: !1902, inlinedAt: !1909, atomGroup: 5, atomRank: 2)
!1918 = !DILocation(line: 496, column: 43, scope: !1902, inlinedAt: !1909, atomGroup: 5, atomRank: 1)
!1919 = !DILocation(line: 497, column: 28, scope: !1902, inlinedAt: !1909, atomGroup: 6, atomRank: 1)
!1920 = !DILocation(line: 526, column: 15, scope: !292)
!1921 = !DILocation(line: 526, column: 15, scope: !292, atomGroup: 3, atomRank: 2)
!1922 = !DILocation(line: 0, scope: !292)
!1923 = !DILocation(line: 527, column: 18, scope: !296, atomGroup: 4, atomRank: 1)
!1924 = !DILocation(line: 528, column: 37, scope: !294, atomGroup: 6, atomRank: 2)
!1925 = !DILocation(line: 0, scope: !294)
!1926 = !DILocation(line: 528, column: 83, scope: !294, atomGroup: 7, atomRank: 2)
!1927 = !DILocation(line: 528, column: 174, scope: !294)
!1928 = !DILocation(line: 529, column: 7, scope: !295)
!1929 = !DILocation(line: 533, column: 53, scope: !1930)
!1930 = distinct !DILexicalBlock(scope: !42, file: !30, line: 533, column: 5)
!1931 = !DILocation(line: 535, column: 5, scope: !42)
!1932 = !DILocation(line: 538, column: 61, scope: !1933)
!1933 = distinct !DILexicalBlock(scope: !42, file: !30, line: 537, column: 5)
!1934 = !DILocation(line: 538, column: 24, scope: !1933, atomGroup: 10, atomRank: 2)
!1935 = !DILocation(line: 540, column: 11, scope: !42, atomGroup: 11, atomRank: 3)
!1936 = !DILocation(line: 540, column: 11, scope: !42, atomGroup: 11, atomRank: 2)
!1937 = !DILocation(line: 541, column: 5, scope: !42)
!1938 = !DILocation(line: 543, column: 9, scope: !1939, atomGroup: 12, atomRank: 2)
!1939 = distinct !DILexicalBlock(scope: !42, file: !30, line: 543, column: 9)
!1940 = !DILocation(line: 543, column: 9, scope: !1939, atomGroup: 12, atomRank: 1)
!1941 = !DILocation(line: 543, column: 28, scope: !1939)
!1942 = !DILocation(line: 544, column: 9, scope: !1943, atomGroup: 13, atomRank: 1)
!1943 = distinct !DILexicalBlock(scope: !1939, file: !30, line: 544, column: 9)
!1944 = !DILocation(line: 544, column: 24, scope: !1943)
!1945 = !DILocation(line: 546, column: 5, scope: !1943)
!1946 = !DILocation(line: 547, column: 5, scope: !42)
!1947 = !DILocation(line: 548, column: 5, scope: !42)
!1948 = !DILocation(line: 549, column: 5, scope: !42)
!1949 = !DILocation(line: 550, column: 13, scope: !42, atomGroup: 14, atomRank: 2)
!1950 = !DILocation(line: 550, column: 5, scope: !42, atomGroup: 14, atomRank: 1)
!1951 = !DILocation(line: 557, column: 13, scope: !302, atomGroup: 15, atomRank: 3)
!1952 = !DILocation(line: 557, column: 13, scope: !302, atomGroup: 15, atomRank: 2)
!1953 = !DILocation(line: 558, column: 25, scope: !302)
!1954 = !DILocation(line: 558, column: 25, scope: !302, atomGroup: 16, atomRank: 2)
!1955 = !DILocation(line: 558, column: 18, scope: !302, atomGroup: 16, atomRank: 1)
!1956 = !DILocation(line: 559, column: 17, scope: !302, atomGroup: 17, atomRank: 2)
!1957 = !DILocation(line: 560, column: 27, scope: !302)
!1958 = !DILocation(line: 560, column: 27, scope: !302, atomGroup: 18, atomRank: 2)
!1959 = !DILocation(line: 560, column: 12, scope: !302)
!1960 = !DILocation(line: 560, column: 20, scope: !302, atomGroup: 18, atomRank: 1)
!1961 = !DILocation(line: 561, column: 25, scope: !302)
!1962 = !DILocation(line: 561, column: 25, scope: !302, atomGroup: 19, atomRank: 2)
!1963 = !DILocation(line: 561, column: 12, scope: !302)
!1964 = !DILocation(line: 561, column: 18, scope: !302, atomGroup: 19, atomRank: 1)
!1965 = !DILocation(line: 0, scope: !302)
!1966 = !DILocation(line: 565, column: 36, scope: !1967)
!1967 = distinct !DILexicalBlock(scope: !1968, file: !30, line: 565, column: 13)
!1968 = distinct !DILexicalBlock(scope: !302, file: !30, line: 564, column: 9)
!1969 = !DILocation(line: 565, column: 13, scope: !1967)
!1970 = !DILocation(line: 565, column: 13, scope: !1967, atomGroup: 21, atomRank: 2)
!1971 = !DILocation(line: 565, column: 13, scope: !1967, atomGroup: 21, atomRank: 1)
!1972 = !DILocation(line: 565, column: 56, scope: !1967, atomGroup: 22, atomRank: 2)
!1973 = !DILocation(line: 565, column: 42, scope: !1967)
!1974 = !DILocation(line: 567, column: 17, scope: !302, atomGroup: 23, atomRank: 2)
!1975 = !DILocation(line: 0, scope: !304)
!1976 = !DILocation(line: 568, column: 67, scope: !304, atomGroup: 25, atomRank: 2)
!1977 = !DILocation(line: 568, column: 128, scope: !304)
!1978 = !DILocation(line: 569, column: 29, scope: !302)
!1979 = !DILocation(line: 569, column: 21, scope: !302)
!1980 = !DILocation(line: 569, column: 39, scope: !302)
!1981 = !DILocation(line: 569, column: 47, scope: !302, atomGroup: 27, atomRank: 3)
!1982 = !DILocation(line: 569, column: 21, scope: !302, atomGroup: 27, atomRank: 2)
!1983 = !DILocation(line: 569, column: 19, scope: !302, atomGroup: 27, atomRank: 1)
!1984 = !DILocation(line: 570, column: 13, scope: !1985)
!1985 = distinct !DILexicalBlock(scope: !302, file: !30, line: 570, column: 13)
!1986 = !DILocation(line: 570, column: 36, scope: !1985)
!1987 = !DILocation(line: 570, column: 36, scope: !1985, atomGroup: 28, atomRank: 2)
!1988 = !DILocation(line: 570, column: 36, scope: !1985, atomGroup: 28, atomRank: 1)
!1989 = !DILocation(line: 571, column: 23, scope: !1990)
!1990 = distinct !DILexicalBlock(scope: !1985, file: !30, line: 570, column: 41)
!1991 = !DILocation(line: 571, column: 23, scope: !1990, atomGroup: 29, atomRank: 2)
!1992 = !DILocation(line: 571, column: 23, scope: !1990, atomGroup: 29, atomRank: 1)
!1993 = !DILocation(line: 572, column: 9, scope: !1990)
!1994 = !DILocation(line: 573, column: 13, scope: !1995)
!1995 = distinct !DILexicalBlock(scope: !302, file: !30, line: 573, column: 13)
!1996 = !DILocation(line: 573, column: 36, scope: !1995)
!1997 = !DILocation(line: 573, column: 36, scope: !1995, atomGroup: 30, atomRank: 2)
!1998 = !DILocation(line: 573, column: 36, scope: !1995, atomGroup: 30, atomRank: 1)
!1999 = !DILocation(line: 574, column: 23, scope: !2000)
!2000 = distinct !DILexicalBlock(scope: !1995, file: !30, line: 573, column: 41)
!2001 = !DILocation(line: 574, column: 23, scope: !2000, atomGroup: 31, atomRank: 2)
!2002 = !DILocation(line: 574, column: 23, scope: !2000, atomGroup: 31, atomRank: 1)
!2003 = !DILocation(line: 575, column: 9, scope: !2000)
!2004 = !DILocation(line: 576, column: 13, scope: !2005)
!2005 = distinct !DILexicalBlock(scope: !302, file: !30, line: 576, column: 13)
!2006 = !DILocation(line: 576, column: 36, scope: !2005)
!2007 = !DILocation(line: 576, column: 36, scope: !2005, atomGroup: 32, atomRank: 2)
!2008 = !DILocation(line: 576, column: 36, scope: !2005, atomGroup: 32, atomRank: 1)
!2009 = !DILocation(line: 577, column: 24, scope: !2010)
!2010 = distinct !DILexicalBlock(scope: !2005, file: !30, line: 576, column: 41)
!2011 = !DILocation(line: 577, column: 24, scope: !2010, atomGroup: 33, atomRank: 2)
!2012 = !DILocation(line: 577, column: 16, scope: !2010)
!2013 = !DILocation(line: 577, column: 19, scope: !2010, atomGroup: 33, atomRank: 1)
!2014 = !DILocation(line: 578, column: 9, scope: !2010)
!2015 = !DILocation(line: 579, column: 38, scope: !302)
!2016 = !DILocation(line: 579, column: 52, scope: !302)
!2017 = !DILocation(line: 579, column: 21, scope: !302, atomGroup: 34, atomRank: 2)
!2018 = !DILocation(line: 582, column: 22, scope: !2019, atomGroup: 35, atomRank: 2)
!2019 = distinct !DILexicalBlock(scope: !302, file: !30, line: 582, column: 12)
!2020 = !DILocation(line: 582, column: 24, scope: !2019, atomGroup: 35, atomRank: 1)
!2021 = !DILocation(line: 582, scope: !2019, atomGroup: 35, atomRank: 1)
!2022 = !DILocation(line: 584, column: 37, scope: !302)
!2023 = !DILocation(line: 584, column: 50, scope: !302)
!2024 = !DILocation(line: 584, column: 20, scope: !302, atomGroup: 38, atomRank: 2)
!2025 = !DILocation(line: 584, column: 18, scope: !302, atomGroup: 38, atomRank: 1)
!2026 = !DILocation(line: 585, column: 9, scope: !302, atomGroup: 39, atomRank: 1)
!2027 = !DILocation(line: 593, column: 44, scope: !302)
!2028 = !DILocation(line: 593, column: 9, scope: !302)
!2029 = !DILocation(line: 594, column: 9, scope: !302)
!2030 = !DILocation(line: 595, column: 14, scope: !302)
!2031 = !DILocation(line: 595, column: 21, scope: !302, atomGroup: 40, atomRank: 1)
!2032 = !DILocation(line: 596, column: 14, scope: !302)
!2033 = !DILocation(line: 596, column: 40, scope: !302, atomGroup: 41, atomRank: 3)
!2034 = !DILocation(line: 596, column: 13, scope: !302, atomGroup: 41, atomRank: 2)
!2035 = !DILocation(line: 597, column: 13, scope: !2036)
!2036 = distinct !DILexicalBlock(scope: !302, file: !30, line: 597, column: 13)
!2037 = !DILocation(line: 597, column: 13, scope: !2036, atomGroup: 42, atomRank: 2)
!2038 = !DILocation(line: 597, column: 13, scope: !2036, atomGroup: 42, atomRank: 1)
!2039 = !DILocation(line: 598, column: 13, scope: !2040)
!2040 = distinct !DILexicalBlock(scope: !2036, file: !30, line: 597, column: 46)
!2041 = !DILocation(line: 600, column: 24, scope: !2040)
!2042 = !DILocation(line: 600, column: 24, scope: !2040, atomGroup: 44, atomRank: 2)
!2043 = !DILocation(line: 600, column: 16, scope: !2040)
!2044 = !DILocation(line: 600, column: 19, scope: !2040, atomGroup: 44, atomRank: 1)
!2045 = !DILocation(line: 601, column: 9, scope: !2040)
!2046 = !DILocation(line: 602, column: 13, scope: !2047)
!2047 = distinct !DILexicalBlock(scope: !2036, file: !30, line: 601, column: 16)
!2048 = !DILocation(line: 0, scope: !2036)
!2049 = !DILocation(line: 605, column: 13, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !302, file: !30, line: 605, column: 13)
!2051 = !DILocation(line: 605, column: 13, scope: !2050, atomGroup: 46, atomRank: 2)
!2052 = !DILocation(line: 605, column: 13, scope: !2050, atomGroup: 46, atomRank: 1)
!2053 = !DILocation(line: 606, column: 27, scope: !2054)
!2054 = distinct !DILexicalBlock(scope: !2050, file: !30, line: 605, column: 46)
!2055 = !DILocation(line: 606, column: 27, scope: !2054, atomGroup: 47, atomRank: 2)
!2056 = !DILocation(line: 606, column: 16, scope: !2054)
!2057 = !DILocation(line: 606, column: 22, scope: !2054, atomGroup: 47, atomRank: 1)
!2058 = !DILocation(line: 607, column: 9, scope: !2054)
!2059 = !DILocation(line: 608, column: 13, scope: !2060)
!2060 = distinct !DILexicalBlock(scope: !302, file: !30, line: 608, column: 13)
!2061 = !DILocation(line: 608, column: 13, scope: !2060, atomGroup: 48, atomRank: 2)
!2062 = !DILocation(line: 608, column: 13, scope: !2060, atomGroup: 48, atomRank: 1)
!2063 = !DILocation(line: 609, column: 13, scope: !2064)
!2064 = distinct !DILexicalBlock(scope: !2060, file: !30, line: 608, column: 43)
!2065 = !DILocation(line: 610, column: 9, scope: !2064)
!2066 = !DILocation(line: 616, column: 148, scope: !309)
!2067 = !DILocation(line: 616, column: 112, scope: !309)
!2068 = !DILocation(line: 616, column: 188, scope: !308, atomGroup: 50, atomRank: 2)
!2069 = !DILocation(line: 0, scope: !308)
!2070 = !DILocation(line: 616, column: 241, scope: !308, atomGroup: 51, atomRank: 2)
!2071 = !DILocation(line: 616, column: 285, scope: !308)
!2072 = !DILocation(line: 618, column: 13, scope: !302, atomGroup: 53, atomRank: 3)
!2073 = !DILocation(line: 618, column: 13, scope: !302, atomGroup: 53, atomRank: 2)
!2074 = !DILocation(line: 619, column: 17, scope: !302, atomGroup: 54, atomRank: 2)
!2075 = !DILocation(line: 620, column: 41, scope: !302)
!2076 = !DILocation(line: 620, column: 17, scope: !302, atomGroup: 55, atomRank: 3)
!2077 = !DILocation(line: 620, column: 17, scope: !302, atomGroup: 55, atomRank: 2)
!2078 = !DILocation(line: 621, column: 19, scope: !2079, atomGroup: 56, atomRank: 2)
!2079 = distinct !DILexicalBlock(scope: !302, file: !30, line: 621, column: 13)
!2080 = !DILocation(line: 621, column: 19, scope: !2079, atomGroup: 56, atomRank: 1)
!2081 = !DILocation(line: 623, column: 44, scope: !2082)
!2082 = distinct !DILexicalBlock(scope: !2079, file: !30, line: 621, column: 25)
!2083 = !DILocation(line: 623, column: 41, scope: !2082)
!2084 = !DILocation(line: 623, column: 62, scope: !2082)
!2085 = !DILocation(line: 623, column: 55, scope: !2082)
!2086 = !DILocation(line: 623, column: 53, scope: !2082)
!2087 = !DILocation(line: 623, column: 27, scope: !2082, atomGroup: 58, atomRank: 2)
!2088 = !DILocation(line: 623, column: 25, scope: !2082, atomGroup: 58, atomRank: 1)
!2089 = !DILocation(line: 624, column: 41, scope: !2082)
!2090 = !DILocation(line: 624, column: 55, scope: !2082)
!2091 = !DILocation(line: 624, column: 53, scope: !2082)
!2092 = !DILocation(line: 624, column: 27, scope: !2082, atomGroup: 59, atomRank: 2)
!2093 = !DILocation(line: 624, column: 25, scope: !2082, atomGroup: 59, atomRank: 1)
!2094 = !DILocation(line: 625, column: 41, scope: !2082)
!2095 = !DILocation(line: 625, column: 55, scope: !2082)
!2096 = !DILocation(line: 625, column: 53, scope: !2082)
!2097 = !DILocation(line: 625, column: 27, scope: !2082, atomGroup: 60, atomRank: 2)
!2098 = !DILocation(line: 625, column: 25, scope: !2082, atomGroup: 60, atomRank: 1)
!2099 = !DILocation(line: 626, column: 41, scope: !2082)
!2100 = !DILocation(line: 626, column: 55, scope: !2082)
!2101 = !DILocation(line: 626, column: 53, scope: !2082)
!2102 = !DILocation(line: 626, column: 27, scope: !2082, atomGroup: 61, atomRank: 2)
!2103 = !DILocation(line: 626, column: 25, scope: !2082, atomGroup: 61, atomRank: 1)
!2104 = !DILocation(line: 627, column: 41, scope: !2082)
!2105 = !DILocation(line: 627, column: 55, scope: !2082)
!2106 = !DILocation(line: 627, column: 53, scope: !2082)
!2107 = !DILocation(line: 627, column: 27, scope: !2082, atomGroup: 62, atomRank: 2)
!2108 = !DILocation(line: 627, column: 25, scope: !2082, atomGroup: 62, atomRank: 1)
!2109 = !DILocation(line: 628, column: 41, scope: !2082)
!2110 = !DILocation(line: 628, column: 55, scope: !2082)
!2111 = !DILocation(line: 628, column: 53, scope: !2082)
!2112 = !DILocation(line: 628, column: 27, scope: !2082, atomGroup: 63, atomRank: 2)
!2113 = !DILocation(line: 628, column: 25, scope: !2082, atomGroup: 63, atomRank: 1)
!2114 = !DILocation(line: 629, column: 41, scope: !2082)
!2115 = !DILocation(line: 629, column: 55, scope: !2082)
!2116 = !DILocation(line: 629, column: 53, scope: !2082)
!2117 = !DILocation(line: 629, column: 27, scope: !2082, atomGroup: 64, atomRank: 2)
!2118 = !DILocation(line: 629, column: 25, scope: !2082, atomGroup: 64, atomRank: 1)
!2119 = !DILocation(line: 631, column: 34, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !2121, file: !30, line: 630, column: 37)
!2121 = distinct !DILexicalBlock(scope: !2082, file: !30, line: 630, column: 13)
!2122 = !DILocation(line: 631, column: 31, scope: !2120)
!2123 = !DILocation(line: 631, column: 31, scope: !2120, atomGroup: 68, atomRank: 2)
!2124 = !DILocation(line: 631, column: 31, scope: !2120, atomGroup: 68, atomRank: 1)
!2125 = !DILocation(line: 631, column: 17, scope: !2120)
!2126 = !DILocation(line: 631, column: 31, scope: !2120, atomGroup: 380, atomRank: 2)
!2127 = !DILocation(line: 631, column: 31, scope: !2120, atomGroup: 380, atomRank: 1)
!2128 = !DILocation(line: 631, column: 31, scope: !2120, atomGroup: 384, atomRank: 2)
!2129 = !DILocation(line: 631, column: 31, scope: !2120, atomGroup: 384, atomRank: 1)
!2130 = !DILocation(line: 631, column: 31, scope: !2120, atomGroup: 388, atomRank: 2)
!2131 = !DILocation(line: 631, column: 31, scope: !2120, atomGroup: 388, atomRank: 1)
!2132 = !DILocation(line: 622, column: 26, scope: !2082, atomGroup: 57, atomRank: 2)
!2133 = !DILocation(line: 633, column: 30, scope: !2082)
!2134 = !DILocation(line: 633, column: 23, scope: !2082)
!2135 = !DILocation(line: 633, column: 23, scope: !2082, atomGroup: 71, atomRank: 2)
!2136 = !DILocation(line: 633, column: 23, scope: !2082, atomGroup: 71, atomRank: 1)
!2137 = !DILocation(line: 634, column: 33, scope: !2082)
!2138 = !DILocation(line: 634, column: 16, scope: !2082)
!2139 = !DILocation(line: 634, column: 26, scope: !2082)
!2140 = !DILocation(line: 634, column: 26, scope: !2082, atomGroup: 72, atomRank: 2)
!2141 = !DILocation(line: 634, column: 26, scope: !2082, atomGroup: 72, atomRank: 1)
!2142 = !DILocation(line: 635, column: 27, scope: !2082)
!2143 = !DILocation(line: 635, column: 48, scope: !2082)
!2144 = !DILocation(line: 635, column: 63, scope: !2082, atomGroup: 73, atomRank: 2)
!2145 = !DILocation(line: 635, column: 16, scope: !2082)
!2146 = !DILocation(line: 635, column: 25, scope: !2082, atomGroup: 73, atomRank: 1)
!2147 = !DILocation(line: 636, column: 17, scope: !2148)
!2148 = distinct !DILexicalBlock(scope: !2082, file: !30, line: 636, column: 17)
!2149 = !DILocation(line: 636, column: 40, scope: !2148)
!2150 = !DILocation(line: 636, column: 40, scope: !2148, atomGroup: 74, atomRank: 2)
!2151 = !DILocation(line: 636, column: 40, scope: !2148, atomGroup: 74, atomRank: 1)
!2152 = !DILocation(line: 637, column: 27, scope: !2153)
!2153 = distinct !DILexicalBlock(scope: !2148, file: !30, line: 636, column: 45)
!2154 = !DILocation(line: 637, column: 27, scope: !2153, atomGroup: 75, atomRank: 2)
!2155 = !DILocation(line: 637, column: 27, scope: !2153, atomGroup: 75, atomRank: 1)
!2156 = !DILocation(line: 638, column: 13, scope: !2153)
!2157 = !DILocation(line: 639, column: 17, scope: !2158)
!2158 = distinct !DILexicalBlock(scope: !2082, file: !30, line: 639, column: 17)
!2159 = !DILocation(line: 639, column: 40, scope: !2158)
!2160 = !DILocation(line: 639, column: 40, scope: !2158, atomGroup: 76, atomRank: 2)
!2161 = !DILocation(line: 639, column: 40, scope: !2158, atomGroup: 76, atomRank: 1)
!2162 = !DILocation(line: 640, column: 27, scope: !2163)
!2163 = distinct !DILexicalBlock(scope: !2158, file: !30, line: 639, column: 45)
!2164 = !DILocation(line: 640, column: 27, scope: !2163, atomGroup: 77, atomRank: 2)
!2165 = !DILocation(line: 640, column: 27, scope: !2163, atomGroup: 77, atomRank: 1)
!2166 = !DILocation(line: 641, column: 13, scope: !2163)
!2167 = !DILocation(line: 642, column: 17, scope: !2168)
!2168 = distinct !DILexicalBlock(scope: !2082, file: !30, line: 642, column: 17)
!2169 = !DILocation(line: 642, column: 40, scope: !2168)
!2170 = !DILocation(line: 642, column: 40, scope: !2168, atomGroup: 78, atomRank: 2)
!2171 = !DILocation(line: 642, column: 40, scope: !2168, atomGroup: 78, atomRank: 1)
!2172 = !DILocation(line: 643, column: 28, scope: !2173)
!2173 = distinct !DILexicalBlock(scope: !2168, file: !30, line: 642, column: 45)
!2174 = !DILocation(line: 643, column: 28, scope: !2173, atomGroup: 79, atomRank: 2)
!2175 = !DILocation(line: 643, column: 20, scope: !2173)
!2176 = !DILocation(line: 643, column: 23, scope: !2173, atomGroup: 79, atomRank: 1)
!2177 = !DILocation(line: 644, column: 13, scope: !2173)
!2178 = !DILocation(line: 645, column: 17, scope: !2179)
!2179 = distinct !DILexicalBlock(scope: !2082, file: !30, line: 645, column: 17)
!2180 = !DILocation(line: 645, column: 40, scope: !2179)
!2181 = !DILocation(line: 645, column: 40, scope: !2179, atomGroup: 80, atomRank: 2)
!2182 = !DILocation(line: 645, column: 40, scope: !2179, atomGroup: 80, atomRank: 1)
!2183 = !DILocation(line: 646, column: 17, scope: !2184)
!2184 = distinct !DILexicalBlock(scope: !2179, file: !30, line: 645, column: 45)
!2185 = !DILocation(line: 647, column: 20, scope: !2184)
!2186 = !DILocation(line: 647, column: 26, scope: !2184, atomGroup: 81, atomRank: 1)
!2187 = !DILocation(line: 648, column: 28, scope: !2184)
!2188 = !DILocation(line: 648, column: 28, scope: !2184, atomGroup: 82, atomRank: 2)
!2189 = !DILocation(line: 648, column: 20, scope: !2184)
!2190 = !DILocation(line: 648, column: 23, scope: !2184, atomGroup: 82, atomRank: 1)
!2191 = !DILocation(line: 649, column: 13, scope: !2184)
!2192 = !DILocation(line: 650, column: 42, scope: !2082)
!2193 = !DILocation(line: 650, column: 56, scope: !2082)
!2194 = !DILocation(line: 650, column: 25, scope: !2082, atomGroup: 83, atomRank: 2)
!2195 = !DILocation(line: 650, column: 23, scope: !2082, atomGroup: 83, atomRank: 1)
!2196 = !DILocation(line: 651, column: 41, scope: !2082)
!2197 = !DILocation(line: 651, column: 54, scope: !2082)
!2198 = !DILocation(line: 651, column: 24, scope: !2082, atomGroup: 84, atomRank: 2)
!2199 = !DILocation(line: 651, column: 22, scope: !2082, atomGroup: 84, atomRank: 1)
!2200 = !DILocation(line: 652, column: 20, scope: !2082)
!2201 = !DILocation(line: 652, column: 28, scope: !2082, atomGroup: 85, atomRank: 1)
!2202 = !DILocation(line: 653, column: 24, scope: !2082, atomGroup: 86, atomRank: 1)
!2203 = !DILocation(line: 657, column: 42, scope: !2082)
!2204 = !DILocation(line: 657, column: 53, scope: !2082)
!2205 = !DILocation(line: 657, column: 13, scope: !2082)
!2206 = !DILocation(line: 659, column: 9, scope: !2082)
!2207 = !DILocation(line: 660, column: 12, scope: !302)
!2208 = !DILocation(line: 660, column: 18, scope: !302, atomGroup: 87, atomRank: 1)
!2209 = !DILocation(line: 661, column: 25, scope: !302)
!2210 = !DILocation(line: 661, column: 25, scope: !302, atomGroup: 88, atomRank: 2)
!2211 = !DILocation(line: 661, column: 18, scope: !302, atomGroup: 88, atomRank: 1)
!2212 = !DILocation(line: 662, column: 27, scope: !302)
!2213 = !DILocation(line: 662, column: 27, scope: !302, atomGroup: 89, atomRank: 2)
!2214 = !DILocation(line: 662, column: 12, scope: !302)
!2215 = !DILocation(line: 662, column: 20, scope: !302, atomGroup: 89, atomRank: 1)
!2216 = !DILocation(line: 663, column: 25, scope: !302)
!2217 = !DILocation(line: 663, column: 25, scope: !302, atomGroup: 90, atomRank: 2)
!2218 = !DILocation(line: 663, column: 12, scope: !302)
!2219 = !DILocation(line: 663, column: 18, scope: !302, atomGroup: 90, atomRank: 1)
!2220 = !DILocation(line: 664, column: 9, scope: !302, atomGroup: 91, atomRank: 1)
!2221 = !DILocation(line: 675, column: 13, scope: !302, atomGroup: 92, atomRank: 3)
!2222 = !DILocation(line: 675, column: 13, scope: !302, atomGroup: 92, atomRank: 2)
!2223 = !DILocation(line: 676, column: 25, scope: !302)
!2224 = !DILocation(line: 676, column: 25, scope: !302, atomGroup: 93, atomRank: 2)
!2225 = !DILocation(line: 676, column: 18, scope: !302, atomGroup: 93, atomRank: 1)
!2226 = !DILocation(line: 678, column: 27, scope: !302)
!2227 = !DILocation(line: 678, column: 27, scope: !302, atomGroup: 95, atomRank: 2)
!2228 = !DILocation(line: 678, column: 12, scope: !302)
!2229 = !DILocation(line: 678, column: 20, scope: !302, atomGroup: 95, atomRank: 1)
!2230 = !DILocation(line: 679, column: 25, scope: !302)
!2231 = !DILocation(line: 679, column: 25, scope: !302, atomGroup: 96, atomRank: 2)
!2232 = !DILocation(line: 679, column: 12, scope: !302)
!2233 = !DILocation(line: 679, column: 18, scope: !302, atomGroup: 96, atomRank: 1)
!2234 = !DILocation(line: 680, column: 13, scope: !315)
!2235 = !DILocation(line: 680, column: 13, scope: !315, atomGroup: 97, atomRank: 2)
!2236 = !DILocation(line: 680, column: 13, scope: !315, atomGroup: 97, atomRank: 1)
!2237 = !DILocation(line: 677, column: 17, scope: !302, atomGroup: 94, atomRank: 2)
!2238 = !DILocation(line: 681, column: 16, scope: !314)
!2239 = !DILocation(line: 681, column: 22, scope: !314, atomGroup: 98, atomRank: 1)
!2240 = !DILocation(line: 682, column: 13, scope: !314)
!2241 = !DILocation(line: 0, scope: !313)
!2242 = !DILocation(line: 683, column: 71, scope: !313, atomGroup: 100, atomRank: 2)
!2243 = !DILocation(line: 683, column: 132, scope: !313)
!2244 = !DILocation(line: 684, column: 28, scope: !314)
!2245 = !DILocation(line: 684, column: 28, scope: !314, atomGroup: 102, atomRank: 2)
!2246 = !DILocation(line: 684, column: 23, scope: !314, atomGroup: 102, atomRank: 1)
!2247 = !DILocation(line: 685, column: 9, scope: !314)
!2248 = !DILocation(line: 688, column: 31, scope: !319, atomGroup: 104, atomRank: 2)
!2249 = !DILocation(line: 0, scope: !319)
!2250 = !DILocation(line: 688, column: 88, scope: !319)
!2251 = !DILocation(line: 689, column: 9, scope: !2252)
!2252 = distinct !DILexicalBlock(scope: !42, file: !30, line: 689, column: 9)
!2253 = !DILocation(line: 689, column: 40, scope: !2252)
!2254 = !DILocation(line: 689, column: 46, scope: !2252, atomGroup: 106, atomRank: 2)
!2255 = !DILocation(line: 0, scope: !2252)
!2256 = !DILocation(line: 689, column: 46, scope: !2252, atomGroup: 106, atomRank: 1)
!2257 = !DILocation(line: 695, column: 5, scope: !42)
!2258 = !DILocalVariable(name: "chr", arg: 1, scope: !2259, file: !30, line: 368, type: !45)
!2259 = distinct !DISubprogram(name: "Port_EggDragonAbsorbFinish", scope: !30, file: !30, line: 368, type: !43, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2260, keyInstructions: true)
!2260 = !{!2258, !2261, !2264, !2268, !2269, !2270, !2271, !2272, !2273, !2274, !2275, !2276}
!2261 = !DILocalVariable(name: "absorber", scope: !2262, file: !30, line: 370, type: !282)
!2262 = distinct !DILexicalBlock(scope: !2263, file: !30, line: 369, column: 62)
!2263 = distinct !DILexicalBlock(scope: !2259, file: !30, line: 369, column: 8)
!2264 = !DILocalVariable(name: "__r2l1", scope: !2265, file: !30, line: 374, type: !10)
!2265 = distinct !DILexicalBlock(scope: !2266, file: !30, line: 374, column: 14)
!2266 = distinct !DILexicalBlock(scope: !2267, file: !30, line: 371, column: 43)
!2267 = distinct !DILexicalBlock(scope: !2262, file: !30, line: 371, column: 12)
!2268 = !DILocalVariable(name: "__r2l2", scope: !2265, file: !30, line: 374, type: !10)
!2269 = !DILocalVariable(name: "__r2l3", scope: !2265, file: !30, line: 374, type: !10)
!2270 = !DILocalVariable(name: "__r2l4", scope: !2265, file: !30, line: 374, type: !10)
!2271 = !DILocalVariable(name: "__r2l5", scope: !2265, file: !30, line: 374, type: !10)
!2272 = !DILocalVariable(name: "__r2l6", scope: !2265, file: !30, line: 374, type: !10)
!2273 = !DILocalVariable(name: "__r2l7", scope: !2265, file: !30, line: 374, type: !11)
!2274 = !DILocalVariable(name: "__r2l8", scope: !2265, file: !30, line: 374, type: !10)
!2275 = !DILocalVariable(name: "__r2l9", scope: !2265, file: !30, line: 374, type: !300)
!2276 = !DILocalVariable(name: "__r2l10", scope: !2265, file: !30, line: 374, type: !436)
!2277 = !DILocation(line: 0, scope: !2259, inlinedAt: !2278)
!2278 = distinct !DILocation(line: 696, column: 5, scope: !42)
!2279 = !DILocation(line: 369, column: 13, scope: !2263, inlinedAt: !2278)
!2280 = !DILocation(line: 369, column: 20, scope: !2263, inlinedAt: !2278, atomGroup: 1, atomRank: 1)
!2281 = !DILocation(line: 369, column: 36, scope: !2263, inlinedAt: !2278)
!2282 = !DILocation(line: 369, column: 36, scope: !2263, inlinedAt: !2278, atomGroup: 3, atomRank: 2)
!2283 = !DILocation(line: 369, column: 34, scope: !2263, inlinedAt: !2278, atomGroup: 3, atomRank: 1)
!2284 = !DILocation(line: 370, column: 48, scope: !2262, inlinedAt: !2278, atomGroup: 4, atomRank: 3)
!2285 = !DILocation(line: 370, column: 48, scope: !2262, inlinedAt: !2278, atomGroup: 4, atomRank: 2)
!2286 = !DILocation(line: 0, scope: !2262, inlinedAt: !2278)
!2287 = !DILocation(line: 371, column: 12, scope: !2267, inlinedAt: !2278, atomGroup: 5, atomRank: 2)
!2288 = !DILocation(line: 371, column: 20, scope: !2267, inlinedAt: !2278, atomGroup: 5, atomRank: 1)
!2289 = !DILocation(line: 371, column: 32, scope: !2267, inlinedAt: !2278)
!2290 = !DILocation(line: 371, column: 37, scope: !2267, inlinedAt: !2278, atomGroup: 6, atomRank: 2)
!2291 = !DILocation(line: 371, column: 20, scope: !2267, inlinedAt: !2278, atomGroup: 6, atomRank: 1)
!2292 = !DILocation(line: 372, column: 46, scope: !2266, inlinedAt: !2278)
!2293 = !DILocation(line: 372, column: 52, scope: !2266, inlinedAt: !2278)
!2294 = !DILocation(line: 372, column: 52, scope: !2266, inlinedAt: !2278, atomGroup: 7, atomRank: 2)
!2295 = !DILocation(line: 372, column: 35, scope: !2266, inlinedAt: !2278, atomGroup: 7, atomRank: 1)
!2296 = !DILocation(line: 373, column: 55, scope: !2266, inlinedAt: !2278)
!2297 = !DILocation(line: 373, column: 68, scope: !2266, inlinedAt: !2278, atomGroup: 9, atomRank: 1)
!2298 = !DILocation(line: 373, column: 29, scope: !2266, inlinedAt: !2278)
!2299 = !DILocation(line: 373, column: 38, scope: !2266, inlinedAt: !2278, atomGroup: 8, atomRank: 1)
!2300 = !DILocation(line: 374, column: 38, scope: !2265, inlinedAt: !2278)
!2301 = !DILocation(line: 374, column: 38, scope: !2265, inlinedAt: !2278, atomGroup: 10, atomRank: 2)
!2302 = !DILocation(line: 0, scope: !2265, inlinedAt: !2278)
!2303 = !DILocation(line: 374, column: 81, scope: !2265, inlinedAt: !2278)
!2304 = !DILocation(line: 374, column: 81, scope: !2265, inlinedAt: !2278, atomGroup: 11, atomRank: 2)
!2305 = !DILocation(line: 374, column: 124, scope: !2265, inlinedAt: !2278)
!2306 = !DILocation(line: 374, column: 124, scope: !2265, inlinedAt: !2278, atomGroup: 12, atomRank: 2)
!2307 = !DILocation(line: 374, column: 167, scope: !2265, inlinedAt: !2278)
!2308 = !DILocation(line: 374, column: 167, scope: !2265, inlinedAt: !2278, atomGroup: 13, atomRank: 2)
!2309 = !DILocation(line: 374, column: 327, scope: !2265, inlinedAt: !2278)
!2310 = !DILocation(line: 374, column: 307, scope: !2265, inlinedAt: !2278)
!2311 = !DILocation(line: 374, column: 307, scope: !2265, inlinedAt: !2278, atomGroup: 16, atomRank: 2)
!2312 = !DILocation(line: 374, column: 512, scope: !2265, inlinedAt: !2278, atomGroup: 19, atomRank: 2)
!2313 = !DILocation(line: 374, column: 534, scope: !2265, inlinedAt: !2278)
!2314 = !DILocation(line: 375, column: 33, scope: !2266, inlinedAt: !2278)
!2315 = !DILocation(line: 375, column: 13, scope: !2266, inlinedAt: !2278)
!2316 = !DILocation(line: 375, column: 38, scope: !2266, inlinedAt: !2278, atomGroup: 20, atomRank: 1)
!2317 = !DILocation(line: 376, column: 9, scope: !2266, inlinedAt: !2278)
!2318 = !DILocation(line: 698, column: 38, scope: !322, atomGroup: 109, atomRank: 3)
!2319 = !DILocation(line: 698, column: 38, scope: !322, atomGroup: 109, atomRank: 2)
!2320 = !DILocation(line: 0, scope: !322)
!2321 = !DILocation(line: 698, column: 63, scope: !322)
!2322 = !DILocation(line: 699, column: 9, scope: !325, atomGroup: 110, atomRank: 2)
!2323 = !DILocation(line: 699, column: 11, scope: !325, atomGroup: 110, atomRank: 1)
!2324 = !DILocation(line: 699, column: 37, scope: !325)
!2325 = !DILocation(line: 699, column: 46, scope: !325)
!2326 = !DILocation(line: 699, column: 13, scope: !325)
!2327 = !DILocation(line: 699, column: 52, scope: !325, atomGroup: 111, atomRank: 2)
!2328 = !DILocation(line: 699, column: 11, scope: !325, atomGroup: 111, atomRank: 1)
!2329 = !DILocation(line: 699, column: 56, scope: !324)
!2330 = !DILocation(line: 699, column: 60, scope: !324, atomGroup: 112, atomRank: 1)
!2331 = distinct !DIAssignID()
!2332 = !DILocation(line: 699, column: 67, scope: !324, atomGroup: 113, atomRank: 1)
!2333 = distinct !DIAssignID()
!2334 = !DILocation(line: 699, column: 73, scope: !324, atomGroup: 114, atomRank: 1)
!2335 = distinct !DIAssignID()
!2336 = !DILocation(line: 700, column: 43, scope: !324, atomGroup: 115, atomRank: 2)
!2337 = !DILocation(line: 700, column: 59, scope: !324)
!2338 = !DILocation(line: 700, column: 68, scope: !324, atomGroup: 117, atomRank: 2)
!2339 = !DILocation(line: 700, column: 55, scope: !324, atomGroup: 117, atomRank: 1)
!2340 = !DILocation(line: 700, column: 82, scope: !324)
!2341 = !DILocation(line: 700, column: 71, scope: !324)
!2342 = !DILocation(line: 700, column: 89, scope: !324)
!2343 = !DILocation(line: 700, column: 88, scope: !324)
!2344 = !DILocation(line: 700, column: 55, scope: !324)
!2345 = !DILocation(line: 700, column: 55, scope: !324, atomGroup: 116, atomRank: 2)
!2346 = !DILocation(line: 701, column: 27, scope: !324)
!2347 = !DILocation(line: 701, column: 7, scope: !324)
!2348 = !DILocation(line: 701, column: 87, scope: !324)
!2349 = !DILocation(line: 701, column: 96, scope: !324)
!2350 = !DILocation(line: 701, column: 62, scope: !324)
!2351 = !DILocation(line: 701, column: 51, scope: !324)
!2352 = !DILocation(line: 701, column: 107, scope: !324)
!2353 = !DILocation(line: 701, column: 106, scope: !324)
!2354 = !DILocation(line: 701, column: 109, scope: !324, atomGroup: 118, atomRank: 2)
!2355 = !DILocation(line: 702, column: 13, scope: !2356, atomGroup: 119, atomRank: 1)
!2356 = distinct !DILexicalBlock(scope: !324, file: !30, line: 702, column: 10)
!2357 = !DILocation(line: 702, column: 36, scope: !2358, atomGroup: 121, atomRank: 1)
!2358 = distinct !DILexicalBlock(scope: !324, file: !30, line: 702, column: 33)
!2359 = !DILocation(line: 702, column: 77, scope: !324, atomGroup: 123, atomRank: 2)
!2360 = !DILocation(line: 702, column: 76, scope: !324, atomGroup: 123, atomRank: 1)
!2361 = !DILocation(line: 702, column: 103, scope: !324)
!2362 = !DILocation(line: 702, column: 106, scope: !324)
!2363 = !DILocation(line: 702, column: 112, scope: !324, atomGroup: 124, atomRank: 3)
!2364 = !DILocation(line: 702, column: 97, scope: !324, atomGroup: 124, atomRank: 2)
!2365 = !DILocation(line: 702, column: 96, scope: !324, atomGroup: 124, atomRank: 1)
!2366 = !DILocation(line: 703, column: 43, scope: !2367, atomGroup: 128, atomRank: 2)
!2367 = distinct !DILexicalBlock(scope: !324, file: !30, line: 703, column: 7)
!2368 = !DILocation(line: 703, column: 23, scope: !2367)
!2369 = !DILocation(line: 703, column: 42, scope: !2367, atomGroup: 128, atomRank: 1)
!2370 = !DILocation(line: 703, column: 42, scope: !2367, atomGroup: 392, atomRank: 1)
!2371 = !DILocation(line: 703, column: 42, scope: !2367, atomGroup: 396, atomRank: 1)
!2372 = !DILocation(line: 703, column: 60, scope: !324, atomGroup: 131, atomRank: 2)
!2373 = !DILocation(line: 703, column: 47, scope: !324)
!2374 = !DILocation(line: 703, column: 59, scope: !324, atomGroup: 131, atomRank: 1)
!2375 = !DILocation(line: 704, column: 6, scope: !325)
!2376 = !DILocation(line: 704, column: 6, scope: !324)
!2377 = !DILocation(line: 705, column: 74, scope: !333)
!2378 = !DILocation(line: 705, column: 100, scope: !333, atomGroup: 132, atomRank: 2)
!2379 = !DILocation(line: 0, scope: !333)
!2380 = !DILocation(line: 705, column: 136, scope: !333, atomGroup: 133, atomRank: 2)
!2381 = !DILocation(line: 705, column: 143, scope: !333)
!2382 = !DILocation(line: 706, column: 5, scope: !42)
!2383 = !DILocation(line: 707, column: 47, scope: !2384)
!2384 = distinct !DILexicalBlock(scope: !42, file: !30, line: 707, column: 5)
!2385 = !DILocation(line: 710, column: 51, scope: !2386)
!2386 = distinct !DILexicalBlock(scope: !42, file: !30, line: 710, column: 5)
!2387 = !DILocation(line: 713, column: 1, scope: !42, atomGroup: 134, atomRank: 1)
!2388 = !DISubprogram(name: "Port_ChangeWaited", scope: !30, file: !30, line: 525, type: !2389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2389 = !DISubroutineType(types: !2390)
!2390 = !{!11, !10}
!2391 = !DISubprogram(name: "Port_BodyChangeBeforeLoaded", scope: !30, file: !30, line: 533, type: !1485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2392 = !DISubprogram(name: "Port_StoryNappaOutfitLoaded", scope: !30, file: !30, line: 537, type: !2393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2393 = !DISubroutineType(types: !2394)
!2394 = !{!11, !840, !11}
!2395 = !DISubprogram(name: "BtlChar_SetFlag", scope: !30, file: !30, line: 107, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2396 = !DISubprogram(name: "BtlAnim_FlushRequest", scope: !30, file: !30, line: 126, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2397 = !DISubprogram(name: "Port_ScenarioWeak", scope: !30, file: !30, line: 564, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2398 = !DISubprogram(name: "BtlMember_GetHealthRatio", scope: !30, file: !30, line: 148, type: !2399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2399 = !DISubroutineType(types: !2400)
!2400 = !{!15, !45}
!2401 = !DISubprogram(name: "BtlMember_GetActiveIndex", scope: !30, file: !30, line: 145, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2402 = !DISubprogram(name: "BtlParam_GetUnkAD", scope: !30, file: !30, line: 226, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2403 = !DISubprogram(name: "BtlUtil_Clamp", scope: !30, file: !30, line: 204, type: !2404, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2404 = !DISubroutineType(types: !2405)
!2405 = !{!10, !10, !10, !10}
!2406 = !DISubprogram(name: "BtlMember_SetActiveIndex", scope: !30, file: !30, line: 143, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2407 = !DISubprogram(name: "BtlMember_GetSwitchTarget", scope: !30, file: !30, line: 146, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2408 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !30, file: !30, line: 209, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2409 = !DISubprogram(name: "BtlObj_BindCommonTables", scope: !30, file: !30, line: 236, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2410 = !DISubprogram(name: "Port_FusionControlsCapture", scope: !30, file: !30, line: 616, type: !1697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2411 = !DISubprogram(name: "Port_FusionClockCapture", scope: !30, file: !30, line: 616, type: !2412, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2412 = !DISubroutineType(types: !2413)
!2413 = !{null, !840, !11, !11}
!2414 = !DISubprogram(name: "BtlMember_Get", scope: !30, file: !30, line: 140, type: !2415, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2415 = !DISubroutineType(types: !2416)
!2416 = !{!649, !45, !10}
!2417 = !DISubprogram(name: "Port_ExtraFusionConsume", scope: !30, file: !30, line: 164, type: !1029, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2418 = !DISubprogram(name: "BtlChar_TestFlag", scope: !30, file: !30, line: 108, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2419 = !DISubprogram(name: "BtlParam_GetAuraKind", scope: !30, file: !30, line: 227, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2420 = !DISubprogram(name: "BtlObj_SetColorPreset", scope: !30, file: !30, line: 235, type: !2421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2421 = !DISubroutineType(types: !2422)
!2422 = !{null, !651, !10, !10}
!2423 = !DISubprogram(name: "Port_StoryEraPower", scope: !30, file: !30, line: 697, type: !2424, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2424 = !DISubroutineType(types: !2425)
!2425 = !{!11, !11, !11}
!2426 = !DISubprogram(name: "Port_StoryTune", scope: !30, file: !30, line: 697, type: !2427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2427 = !DISubroutineType(types: !2428)
!2428 = !{!11, !11, !612, !612, !612}
!2429 = !DISubprogram(name: "Port_StoryEraHealth", scope: !30, file: !30, line: 697, type: !2424, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2430 = !DISubprogram(name: "Port_ScenarioObserve", scope: !30, file: !30, line: 705, type: !1029, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2431 = !DISubprogram(name: "Port_BodyChangeLoaded", scope: !30, file: !30, line: 707, type: !1485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2432 = !DISubprogram(name: "Port_FusionClockOnReload", scope: !30, file: !30, line: 710, type: !1485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2433 = distinct !DISubprogram(name: "BtlChar_OnStageLoaded", scope: !30, file: !30, line: 716, type: !43, scopeLine: 716, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2434, keyInstructions: true)
!2434 = !{!2435, !2436}
!2435 = !DILocalVariable(name: "chr", arg: 1, scope: !2433, file: !30, line: 716, type: !45)
!2436 = !DILocalVariable(name: "obj", scope: !2433, file: !30, line: 717, type: !262)
!2437 = !DILocation(line: 0, scope: !2433)
!2438 = !DILocation(line: 717, column: 38, scope: !2433, atomGroup: 1, atomRank: 3)
!2439 = !DILocation(line: 719, column: 18, scope: !2433)
!2440 = !DILocation(line: 719, column: 5, scope: !2433)
!2441 = !DILocation(line: 720, column: 5, scope: !2433)
!2442 = !DILocation(line: 721, column: 5, scope: !2433)
!2443 = !DILocation(line: 722, column: 5, scope: !2433)
!2444 = !DILocation(line: 723, column: 10, scope: !2433)
!2445 = !DILocation(line: 723, column: 21, scope: !2433, atomGroup: 2, atomRank: 1)
!2446 = !DILocation(line: 724, column: 5, scope: !2433)
!2447 = !DILocation(line: 724, column: 21, scope: !2433, atomGroup: 3, atomRank: 1)
!2448 = !DILocation(line: 725, column: 5, scope: !2433)
!2449 = !DILocation(line: 725, column: 21, scope: !2433, atomGroup: 4, atomRank: 1)
!2450 = !DILocation(line: 726, column: 5, scope: !2433)
!2451 = !DILocation(line: 726, column: 21, scope: !2433, atomGroup: 5, atomRank: 1)
!2452 = !DILocation(line: 727, column: 5, scope: !2433)
!2453 = !DILocation(line: 727, column: 21, scope: !2433, atomGroup: 6, atomRank: 1)
!2454 = !DILocation(line: 728, column: 5, scope: !2433)
!2455 = !DILocation(line: 729, column: 5, scope: !2433)
!2456 = !DILocation(line: 730, column: 27, scope: !2457)
!2457 = distinct !DILexicalBlock(scope: !2433, file: !30, line: 730, column: 9)
!2458 = !DILocation(line: 730, column: 10, scope: !2457)
!2459 = !DILocation(line: 730, column: 47, scope: !2457)
!2460 = !DILocation(line: 730, column: 47, scope: !2457, atomGroup: 7, atomRank: 2)
!2461 = !DILocation(line: 730, column: 55, scope: !2457, atomGroup: 7, atomRank: 1)
!2462 = !DILocation(line: 730, column: 63, scope: !2457)
!2463 = !DILocation(line: 730, column: 70, scope: !2457, atomGroup: 8, atomRank: 2)
!2464 = !DILocation(line: 730, column: 55, scope: !2457, atomGroup: 8, atomRank: 1)
!2465 = !DILocation(line: 0, scope: !2457)
!2466 = !DILocation(line: 735, column: 10, scope: !2433)
!2467 = !DILocation(line: 735, column: 17, scope: !2433, atomGroup: 9, atomRank: 1)
!2468 = !DILocation(line: 736, column: 5, scope: !2433)
!2469 = !DILocation(line: 737, column: 5, scope: !2433)
!2470 = !DILocation(line: 738, column: 5, scope: !2433)
!2471 = !DILocation(line: 739, column: 1, scope: !2433, atomGroup: 10, atomRank: 1)
!2472 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !30, file: !30, line: 130, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2473 = distinct !DISubprogram(name: "BtlChar_ResetRound", scope: !30, file: !30, line: 742, type: !43, scopeLine: 742, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2474, keyInstructions: true)
!2474 = !{!2475, !2476}
!2475 = !DILocalVariable(name: "chr", arg: 1, scope: !2473, file: !30, line: 742, type: !45)
!2476 = !DILocalVariable(name: "prev", scope: !2473, file: !30, line: 743, type: !10)
!2477 = !DILocation(line: 0, scope: !2473)
!2478 = !DILocation(line: 745, column: 14, scope: !2479)
!2479 = distinct !DILexicalBlock(scope: !2473, file: !30, line: 745, column: 9)
!2480 = !DILocation(line: 745, column: 22, scope: !2479, atomGroup: 1, atomRank: 2)
!2481 = !DILocation(line: 745, column: 22, scope: !2479, atomGroup: 1, atomRank: 1)
!2482 = !DILocation(line: 746, column: 9, scope: !2483)
!2483 = distinct !DILexicalBlock(scope: !2479, file: !30, line: 745, column: 28)
!2484 = !DILocation(line: 747, column: 5, scope: !2483)
!2485 = !DILocation(line: 748, column: 5, scope: !2473)
!2486 = !DILocation(line: 749, column: 5, scope: !2473)
!2487 = !DILocation(line: 750, column: 5, scope: !2473)
!2488 = !DILocation(line: 751, column: 5, scope: !2473)
!2489 = !DILocation(line: 752, column: 5, scope: !2473)
!2490 = !DILocation(line: 753, column: 28, scope: !2473)
!2491 = !DILocation(line: 753, column: 28, scope: !2473, atomGroup: 2, atomRank: 2)
!2492 = !DILocation(line: 753, column: 10, scope: !2473)
!2493 = !DILocation(line: 753, column: 21, scope: !2473, atomGroup: 2, atomRank: 1)
!2494 = !DILocation(line: 754, column: 17, scope: !2473, atomGroup: 3, atomRank: 1)
!2495 = !DILocation(line: 755, column: 10, scope: !2473)
!2496 = !DILocation(line: 755, column: 17, scope: !2473, atomGroup: 4, atomRank: 1)
!2497 = !DILocation(line: 756, column: 5, scope: !2473)
!2498 = !DILocation(line: 757, column: 10, scope: !2473)
!2499 = !DILocation(line: 757, column: 17, scope: !2473, atomGroup: 5, atomRank: 1)
!2500 = !DILocation(line: 758, column: 10, scope: !2473)
!2501 = !DILocation(line: 758, column: 17, scope: !2473, atomGroup: 6, atomRank: 1)
!2502 = !DILocation(line: 759, column: 10, scope: !2473)
!2503 = !DILocation(line: 759, column: 17, scope: !2473, atomGroup: 7, atomRank: 1)
!2504 = !DILocation(line: 760, column: 10, scope: !2473)
!2505 = !DILocation(line: 760, column: 21, scope: !2473, atomGroup: 8, atomRank: 1)
!2506 = !DILocation(line: 761, column: 10, scope: !2473)
!2507 = !DILocation(line: 761, column: 22, scope: !2473, atomGroup: 9, atomRank: 1)
!2508 = !DILocation(line: 762, column: 10, scope: !2473)
!2509 = !DILocation(line: 762, column: 17, scope: !2473, atomGroup: 10, atomRank: 1)
!2510 = !DILocation(line: 763, column: 5, scope: !2473)
!2511 = !DILocation(line: 764, column: 9, scope: !2512)
!2512 = distinct !DILexicalBlock(scope: !2473, file: !30, line: 764, column: 9)
!2513 = !DILocation(line: 764, column: 26, scope: !2512, atomGroup: 11, atomRank: 2)
!2514 = !DILocation(line: 764, column: 31, scope: !2512, atomGroup: 11, atomRank: 1)
!2515 = !DILocation(line: 764, column: 39, scope: !2512)
!2516 = !DILocation(line: 764, column: 44, scope: !2512, atomGroup: 12, atomRank: 2)
!2517 = !DILocation(line: 764, column: 31, scope: !2512, atomGroup: 12, atomRank: 1)
!2518 = !DILocation(line: 765, column: 9, scope: !2519)
!2519 = distinct !DILexicalBlock(scope: !2512, file: !30, line: 764, column: 50)
!2520 = !DILocation(line: 766, column: 5, scope: !2519)
!2521 = !DILocation(line: 767, column: 1, scope: !2473, atomGroup: 13, atomRank: 1)
!2522 = !DISubprogram(name: "BtlPartner_Release", scope: !30, file: !30, line: 158, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2523 = !DISubprogram(name: "Battle_GetMode", scope: !850, file: !850, line: 270, type: !2524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2524 = !DISubroutineType(types: !2525)
!2525 = !{!10}
!2526 = !DISubprogram(name: "BtlMember_AddHealth", scope: !30, file: !30, line: 147, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2527 = distinct !DISubprogram(name: "BtlChar_ResetObjWork", scope: !30, file: !30, line: 770, type: !43, scopeLine: 770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2528, keyInstructions: true)
!2528 = !{!2529}
!2529 = !DILocalVariable(name: "chr", arg: 1, scope: !2527, file: !30, line: 770, type: !45)
!2530 = !DILocation(line: 0, scope: !2527)
!2531 = !DILocation(line: 771, column: 23, scope: !2527)
!2532 = !DILocation(line: 771, column: 5, scope: !2527)
!2533 = !DILocation(line: 772, column: 1, scope: !2527, atomGroup: 1, atomRank: 1)
!2534 = !DILocation(line: 780, column: 15, scope: !340, atomGroup: 1, atomRank: 2)
!2535 = !DILocation(line: 0, scope: !340)
!2536 = !DILocation(line: 781, column: 5, scope: !2537)
!2537 = distinct !DILexicalBlock(scope: !340, file: !30, line: 781, column: 5)
!2538 = !DILocation(line: 781, column: 5, scope: !2537, atomGroup: 2, atomRank: 2)
!2539 = !DILocation(line: 781, column: 21, scope: !2537, atomGroup: 2, atomRank: 1)
!2540 = !DILocation(line: 781, column: 23, scope: !2537)
!2541 = !DILocation(line: 781, column: 23, scope: !2537, atomGroup: 3, atomRank: 2)
!2542 = !DILocation(line: 781, column: 46, scope: !2537, atomGroup: 3, atomRank: 1)
!2543 = !DILocation(line: 784, column: 12, scope: !340, atomGroup: 6, atomRank: 2)
!2544 = !DILocation(line: 785, column: 2, scope: !340, atomGroup: 403, atomRank: 1)
!2545 = !DILocation(line: 785, column: 27, scope: !351, atomGroup: 401, atomRank: 1)
!2546 = !DILocation(line: 786, column: 31, scope: !349, atomGroup: 13, atomRank: 3)
!2547 = !DILocation(line: 786, column: 31, scope: !349, atomGroup: 13, atomRank: 2)
!2548 = !DILocation(line: 0, scope: !349)
!2549 = !DILocation(line: 786, column: 56, scope: !2550, atomGroup: 14, atomRank: 2)
!2550 = distinct !DILexicalBlock(scope: !349, file: !30, line: 786, column: 55)
!2551 = !DILocation(line: 786, column: 55, scope: !2550, atomGroup: 14, atomRank: 1)
!2552 = !DILocation(line: 787, column: 11, scope: !2553, atomGroup: 16, atomRank: 1)
!2553 = distinct !DILexicalBlock(scope: !349, file: !30, line: 787, column: 6)
!2554 = !DILocation(line: 787, column: 13, scope: !2553)
!2555 = !DILocation(line: 787, column: 13, scope: !2553, atomGroup: 17, atomRank: 2)
!2556 = !DILocation(line: 787, column: 11, scope: !2553, atomGroup: 17, atomRank: 1)
!2557 = !DILocation(line: 787, column: 56, scope: !2553, atomGroup: 19, atomRank: 2)
!2558 = !DILocation(line: 787, column: 59, scope: !2553, atomGroup: 19, atomRank: 1)
!2559 = !DILocation(line: 787, column: 40, scope: !2553, atomGroup: 18, atomRank: 1)
!2560 = !DILocation(line: 788, column: 57, scope: !349)
!2561 = !DILocation(line: 788, column: 10, scope: !349)
!2562 = !DILocation(line: 788, column: 5, scope: !349)
!2563 = !DILocation(line: 788, column: 74, scope: !349)
!2564 = !DILocation(line: 788, column: 5, scope: !349, atomGroup: 21, atomRank: 2)
!2565 = !DILocation(line: 789, column: 13, scope: !2566, atomGroup: 23, atomRank: 1)
!2566 = distinct !DILexicalBlock(scope: !349, file: !30, line: 789, column: 6)
!2567 = !DILocation(line: 789, column: 39, scope: !2566, atomGroup: 26, atomRank: 2)
!2568 = !DILocation(line: 789, column: 42, scope: !2566, atomGroup: 26, atomRank: 1)
!2569 = !DILocation(line: 789, column: 23, scope: !2566, atomGroup: 25, atomRank: 1)
!2570 = !DILocation(line: 785, column: 46, scope: !350, atomGroup: 28, atomRank: 2)
!2571 = !DILocation(line: 785, column: 38, scope: !350, atomGroup: 11, atomRank: 1)
!2572 = !DILocation(line: 785, column: 27, scope: !351, atomGroup: 12, atomRank: 1)
!2573 = distinct !{!2573, !2574, !2575}
!2574 = !DILocation(line: 785, column: 27, scope: !351)
!2575 = !DILocation(line: 790, column: 2, scope: !351)
!2576 = !DILocation(line: 785, column: 24, scope: !351, atomGroup: 30, atomRank: 2)
!2577 = !DILocation(line: 785, column: 17, scope: !351, atomGroup: 8, atomRank: 1)
!2578 = !DILocation(line: 785, column: 2, scope: !340, atomGroup: 9, atomRank: 1)
!2579 = distinct !{!2579, !2580, !2581}
!2580 = !DILocation(line: 785, column: 2, scope: !340)
!2581 = !DILocation(line: 790, column: 2, scope: !340)
!2582 = !DILocation(line: 791, column: 1, scope: !340, atomGroup: 33, atomRank: 1)
!2583 = !DISubprogram(name: "BtlChar_GetCount", scope: !30, file: !30, line: 105, type: !2524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2584 = !DISubprogram(name: "Port_NetActive", scope: !30, file: !30, line: 778, type: !341, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2585 = !DISubprogram(name: "BattleReplay_IsActive", scope: !30, file: !30, line: 778, type: !2524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2586 = !DISubprogram(name: "Port_ChangeOwner", scope: !30, file: !30, line: 780, type: !2524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2587 = !DISubprogram(name: "Port_DefusionPresenting", scope: !30, file: !30, line: 778, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2588 = distinct !DISubprogram(name: "BtlChars_UpdateFreeze", scope: !30, file: !30, line: 795, type: !402, scopeLine: 795, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2589, keyInstructions: true)
!2589 = !{!2590, !2592, !2593, !2594, !2595, !2596, !2597, !2602, !2603, !2604, !2605, !2606, !2609, !2611, !2613, !2615, !2616}
!2590 = !DILocalVariable(name: "level", scope: !2588, file: !30, line: 800, type: !2591)
!2591 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 512, elements: !103)
!2592 = !DILocalVariable(name: "local", scope: !2588, file: !30, line: 801, type: !2591)
!2593 = !DILocalVariable(name: "i", scope: !2588, file: !30, line: 807, type: !10)
!2594 = !DILocalVariable(name: "max", scope: !2588, file: !30, line: 808, type: !10)
!2595 = !DILocalVariable(name: "bytes", scope: !2588, file: !30, line: 809, type: !12)
!2596 = !DILocalVariable(name: "chr", scope: !2588, file: !30, line: 810, type: !352)
!2597 = !DILocalVariable(name: "__r2l40", scope: !2598, file: !30, line: 858, type: !10)
!2598 = distinct !DILexicalBlock(scope: !2599, file: !30, line: 858, column: 14)
!2599 = distinct !DILexicalBlock(scope: !2600, file: !30, line: 856, column: 50)
!2600 = distinct !DILexicalBlock(scope: !2601, file: !30, line: 856, column: 9)
!2601 = distinct !DILexicalBlock(scope: !2588, file: !30, line: 854, column: 5)
!2602 = !DILocalVariable(name: "__r2l41", scope: !2598, file: !30, line: 858, type: !10)
!2603 = !DILocalVariable(name: "__r2l42", scope: !2598, file: !30, line: 858, type: !10)
!2604 = !DILocalVariable(name: "__r2l43", scope: !2598, file: !30, line: 858, type: !10)
!2605 = !DILocalVariable(name: "__r2l44", scope: !2598, file: !30, line: 858, type: !10)
!2606 = !DILocalVariable(name: "t", scope: !2607, file: !30, line: 887, type: !10)
!2607 = distinct !DILexicalBlock(scope: !2608, file: !30, line: 886, column: 56)
!2608 = distinct !DILexicalBlock(scope: !2588, file: !30, line: 886, column: 5)
!2609 = !DILocalVariable(name: "owner", scope: !2610, file: !30, line: 904, type: !11)
!2610 = distinct !DILexicalBlock(scope: !2588, file: !30, line: 904, column: 5)
!2611 = !DILocalVariable(name: "held", scope: !2612, file: !30, line: 920, type: !10)
!2612 = distinct !DILexicalBlock(scope: !2588, file: !30, line: 918, column: 5)
!2613 = !DILocalVariable(name: "__r2l45", scope: !2614, file: !30, line: 924, type: !10)
!2614 = distinct !DILexicalBlock(scope: !2612, file: !30, line: 924, column: 10)
!2615 = !DILocalVariable(name: "__r2l46", scope: !2614, file: !30, line: 924, type: !10)
!2616 = !DILocalVariable(name: "v", scope: !2617, file: !30, line: 930, type: !10)
!2617 = distinct !DILexicalBlock(scope: !2618, file: !30, line: 929, column: 30)
!2618 = distinct !DILexicalBlock(scope: !2619, file: !30, line: 929, column: 13)
!2619 = distinct !DILexicalBlock(scope: !2620, file: !30, line: 927, column: 46)
!2620 = distinct !DILexicalBlock(scope: !2588, file: !30, line: 927, column: 5)
!2621 = distinct !DIAssignID()
!2622 = !DILocation(line: 0, scope: !2588)
!2623 = distinct !DIAssignID()
!2624 = !DILocation(line: 800, column: 5, scope: !2588)
!2625 = !DILocation(line: 801, column: 5, scope: !2588)
!2626 = !DILocation(line: 814, column: 5, scope: !2588)
!2627 = !DILocation(line: 815, column: 21, scope: !2628)
!2628 = distinct !DILexicalBlock(scope: !2588, file: !30, line: 815, column: 5)
!2629 = !DILocation(line: 815, column: 19, scope: !2628, atomGroup: 406, atomRank: 1)
!2630 = !DILocation(line: 815, column: 5, scope: !2588, atomGroup: 407, atomRank: 1)
!2631 = !DILocation(line: 812, column: 9, scope: !2588, atomGroup: 1, atomRank: 1)
!2632 = !DILocation(line: 856, column: 25, scope: !2600)
!2633 = !DILocation(line: 856, column: 23, scope: !2600, atomGroup: 408, atomRank: 1)
!2634 = !DILocation(line: 856, column: 9, scope: !2601, atomGroup: 409, atomRank: 1)
!2635 = !DILocation(line: 816, column: 15, scope: !2636, atomGroup: 6, atomRank: 3)
!2636 = distinct !DILexicalBlock(scope: !2628, file: !30, line: 815, column: 46)
!2637 = !DILocation(line: 821, column: 13, scope: !2638)
!2638 = distinct !DILexicalBlock(scope: !2639, file: !30, line: 821, column: 13)
!2639 = distinct !DILexicalBlock(scope: !2636, file: !30, line: 820, column: 9)
!2640 = !DILocation(line: 821, column: 13, scope: !2638, atomGroup: 7, atomRank: 2)
!2641 = !DILocation(line: 821, column: 13, scope: !2638, atomGroup: 7, atomRank: 1)
!2642 = !DILocation(line: 821, column: 39, scope: !2643)
!2643 = distinct !DILexicalBlock(scope: !2638, file: !30, line: 821, column: 38)
!2644 = !DILocation(line: 821, column: 47, scope: !2643, atomGroup: 8, atomRank: 1)
!2645 = !DILocation(line: 821, column: 50, scope: !2643, atomGroup: 9, atomRank: 1)
!2646 = !DILocation(line: 823, column: 13, scope: !2647)
!2647 = distinct !DILexicalBlock(scope: !2636, file: !30, line: 823, column: 13)
!2648 = !DILocation(line: 823, column: 13, scope: !2647, atomGroup: 10, atomRank: 2)
!2649 = !DILocation(line: 823, column: 13, scope: !2647, atomGroup: 10, atomRank: 1)
!2650 = !DILocation(line: 824, column: 13, scope: !2651)
!2651 = distinct !DILexicalBlock(scope: !2647, file: !30, line: 823, column: 43)
!2652 = !DILocation(line: 824, column: 22, scope: !2651, atomGroup: 11, atomRank: 1)
!2653 = !DILocation(line: 825, column: 9, scope: !2651)
!2654 = !DILocation(line: 825, column: 20, scope: !2655)
!2655 = distinct !DILexicalBlock(scope: !2647, file: !30, line: 825, column: 20)
!2656 = !DILocation(line: 825, column: 20, scope: !2655, atomGroup: 12, atomRank: 2)
!2657 = !DILocation(line: 825, column: 20, scope: !2655, atomGroup: 12, atomRank: 1)
!2658 = !DILocation(line: 826, column: 22, scope: !2659, atomGroup: 13, atomRank: 1)
!2659 = distinct !DILexicalBlock(scope: !2655, file: !30, line: 825, column: 50)
!2660 = !DILocation(line: 827, column: 9, scope: !2659)
!2661 = !DILocation(line: 833, column: 17, scope: !2662)
!2662 = distinct !DILexicalBlock(scope: !2663, file: !30, line: 833, column: 17)
!2663 = distinct !DILexicalBlock(scope: !2636, file: !30, line: 829, column: 9)
!2664 = !DILocation(line: 833, column: 26, scope: !2662, atomGroup: 14, atomRank: 2)
!2665 = !DILocation(line: 833, column: 31, scope: !2662, atomGroup: 14, atomRank: 1)
!2666 = !DILocation(line: 833, column: 34, scope: !2662)
!2667 = !DILocation(line: 833, column: 53, scope: !2662, atomGroup: 15, atomRank: 2)
!2668 = !DILocation(line: 833, column: 57, scope: !2662, atomGroup: 15, atomRank: 1)
!2669 = !DILocation(line: 833, column: 60, scope: !2662)
!2670 = !DILocation(line: 833, column: 79, scope: !2662, atomGroup: 16, atomRank: 2)
!2671 = !DILocation(line: 833, column: 84, scope: !2662, atomGroup: 16, atomRank: 1)
!2672 = !DILocation(line: 833, column: 87, scope: !2662)
!2673 = !DILocation(line: 833, column: 106, scope: !2662, atomGroup: 17, atomRank: 2)
!2674 = !DILocation(line: 833, column: 84, scope: !2662, atomGroup: 17, atomRank: 1)
!2675 = !DILocation(line: 834, column: 26, scope: !2676, atomGroup: 18, atomRank: 1)
!2676 = distinct !DILexicalBlock(scope: !2662, file: !30, line: 833, column: 112)
!2677 = !DILocation(line: 835, column: 13, scope: !2676)
!2678 = !DILocation(line: 842, column: 13, scope: !2663)
!2679 = !DILocation(line: 842, column: 22, scope: !2663, atomGroup: 404, atomRank: 1)
!2680 = !DILocation(line: 843, column: 31, scope: !2681, atomGroup: 405, atomRank: 1)
!2681 = distinct !DILexicalBlock(scope: !2663, file: !30, line: 843, column: 17)
!2682 = !DILocation(line: 843, column: 17, scope: !2681)
!2683 = !DILocation(line: 842, column: 22, scope: !2663, atomGroup: 19, atomRank: 1)
!2684 = !DILocation(line: 843, column: 26, scope: !2681, atomGroup: 20, atomRank: 2)
!2685 = !DILocation(line: 843, column: 31, scope: !2681, atomGroup: 20, atomRank: 1)
!2686 = !DILocation(line: 843, column: 34, scope: !2681)
!2687 = !DILocation(line: 843, column: 53, scope: !2681, atomGroup: 21, atomRank: 2)
!2688 = !DILocation(line: 843, column: 57, scope: !2681, atomGroup: 21, atomRank: 1)
!2689 = !DILocation(line: 849, column: 19, scope: !2690)
!2690 = distinct !DILexicalBlock(scope: !2636, file: !30, line: 849, column: 13)
!2691 = !DILocation(line: 843, column: 61, scope: !2681)
!2692 = !DILocation(line: 843, column: 61, scope: !2681, atomGroup: 22, atomRank: 2)
!2693 = !DILocation(line: 843, column: 57, scope: !2681, atomGroup: 22, atomRank: 1)
!2694 = !DILocation(line: 844, column: 26, scope: !2695, atomGroup: 23, atomRank: 1)
!2695 = distinct !DILexicalBlock(scope: !2681, file: !30, line: 843, column: 81)
!2696 = !DILocation(line: 845, column: 26, scope: !2695, atomGroup: 24, atomRank: 1)
!2697 = !DILocation(line: 846, column: 13, scope: !2695)
!2698 = !DILocation(line: 849, column: 17, scope: !2690, atomGroup: 25, atomRank: 1)
!2699 = !DILocation(line: 815, column: 42, scope: !2628, atomGroup: 27, atomRank: 2)
!2700 = !DILocation(line: 815, column: 19, scope: !2628, atomGroup: 4, atomRank: 1)
!2701 = !DILocation(line: 815, column: 5, scope: !2588, atomGroup: 5, atomRank: 1)
!2702 = distinct !{!2702, !2703, !2704}
!2703 = !DILocation(line: 815, column: 5, scope: !2588)
!2704 = !DILocation(line: 852, column: 5, scope: !2588)
!2705 = !DILocation(line: 857, column: 19, scope: !2599, atomGroup: 32, atomRank: 3)
!2706 = !DILocation(line: 857, column: 19, scope: !2599, atomGroup: 32, atomRank: 2)
!2707 = !DILocation(line: 858, column: 39, scope: !2598, atomGroup: 33, atomRank: 2)
!2708 = !DILocation(line: 0, scope: !2598)
!2709 = !DILocation(line: 858, column: 88, scope: !2598)
!2710 = !DILocation(line: 858, column: 88, scope: !2598, atomGroup: 34, atomRank: 2)
!2711 = !DILocation(line: 858, column: 129, scope: !2598)
!2712 = !DILocation(line: 858, column: 129, scope: !2598, atomGroup: 35, atomRank: 2)
!2713 = !DILocation(line: 858, column: 161, scope: !2598)
!2714 = !DILocation(line: 858, column: 161, scope: !2598, atomGroup: 36, atomRank: 2)
!2715 = !DILocation(line: 858, column: 199, scope: !2598)
!2716 = !DILocation(line: 856, column: 46, scope: !2600, atomGroup: 38, atomRank: 2)
!2717 = !DILocation(line: 856, column: 23, scope: !2600, atomGroup: 30, atomRank: 1)
!2718 = !DILocation(line: 856, column: 9, scope: !2601, atomGroup: 31, atomRank: 1)
!2719 = distinct !{!2719, !2720, !2721}
!2720 = !DILocation(line: 856, column: 9, scope: !2601)
!2721 = !DILocation(line: 859, column: 9, scope: !2601)
!2722 = !DILocation(line: 862, column: 13, scope: !2723, atomGroup: 40, atomRank: 2)
!2723 = distinct !DILexicalBlock(scope: !2588, file: !30, line: 862, column: 9)
!2724 = !DILocation(line: 862, column: 13, scope: !2723, atomGroup: 40, atomRank: 1)
!2725 = !DILocation(line: 863, column: 25, scope: !2726)
!2726 = distinct !DILexicalBlock(scope: !2727, file: !30, line: 863, column: 9)
!2727 = distinct !DILexicalBlock(scope: !2723, file: !30, line: 862, column: 18)
!2728 = !DILocation(line: 863, column: 23, scope: !2726, atomGroup: 410, atomRank: 1)
!2729 = !DILocation(line: 863, column: 9, scope: !2727, atomGroup: 411, atomRank: 1)
!2730 = !DILocation(line: 868, column: 25, scope: !2731)
!2731 = distinct !DILexicalBlock(scope: !2727, file: !30, line: 868, column: 9)
!2732 = !DILocation(line: 868, column: 23, scope: !2731, atomGroup: 412, atomRank: 1)
!2733 = !DILocation(line: 868, column: 9, scope: !2727, atomGroup: 413, atomRank: 1)
!2734 = !DILocation(line: 864, column: 19, scope: !2735, atomGroup: 44, atomRank: 3)
!2735 = distinct !DILexicalBlock(scope: !2726, file: !30, line: 863, column: 50)
!2736 = !DILocation(line: 864, column: 19, scope: !2735, atomGroup: 44, atomRank: 2)
!2737 = !DILocation(line: 865, column: 18, scope: !2735)
!2738 = !DILocation(line: 865, column: 29, scope: !2735, atomGroup: 45, atomRank: 1)
!2739 = !DILocation(line: 866, column: 18, scope: !2735)
!2740 = !DILocation(line: 866, column: 30, scope: !2735, atomGroup: 46, atomRank: 1)
!2741 = !DILocation(line: 863, column: 46, scope: !2726, atomGroup: 47, atomRank: 2)
!2742 = !DILocation(line: 863, column: 23, scope: !2726, atomGroup: 42, atomRank: 1)
!2743 = !DILocation(line: 863, column: 9, scope: !2727, atomGroup: 43, atomRank: 1)
!2744 = distinct !{!2744, !2745, !2746}
!2745 = !DILocation(line: 863, column: 9, scope: !2727)
!2746 = !DILocation(line: 867, column: 9, scope: !2727)
!2747 = !DILocation(line: 869, column: 19, scope: !2748, atomGroup: 52, atomRank: 3)
!2748 = distinct !DILexicalBlock(scope: !2731, file: !30, line: 868, column: 50)
!2749 = !DILocation(line: 869, column: 19, scope: !2748, atomGroup: 52, atomRank: 2)
!2750 = !DILocation(line: 870, column: 24, scope: !2751)
!2751 = distinct !DILexicalBlock(scope: !2748, file: !30, line: 870, column: 17)
!2752 = !DILocation(line: 870, column: 21, scope: !2751, atomGroup: 53, atomRank: 2)
!2753 = !DILocation(line: 870, column: 21, scope: !2751, atomGroup: 53, atomRank: 1)
!2754 = !DILocation(line: 871, column: 22, scope: !2755)
!2755 = distinct !DILexicalBlock(scope: !2751, file: !30, line: 870, column: 34)
!2756 = !DILocation(line: 871, column: 33, scope: !2755, atomGroup: 54, atomRank: 1)
!2757 = !DILocation(line: 872, column: 22, scope: !2755)
!2758 = !DILocation(line: 872, column: 34, scope: !2755, atomGroup: 55, atomRank: 1)
!2759 = !DILocation(line: 873, column: 25, scope: !2760, atomGroup: 56, atomRank: 1)
!2760 = distinct !DILexicalBlock(scope: !2755, file: !30, line: 873, column: 21)
!2761 = !DILocation(line: 877, column: 17, scope: !2762)
!2762 = distinct !DILexicalBlock(scope: !2748, file: !30, line: 877, column: 17)
!2763 = !DILocation(line: 877, column: 17, scope: !2762, atomGroup: 58, atomRank: 2)
!2764 = !DILocation(line: 877, column: 17, scope: !2762, atomGroup: 58, atomRank: 1)
!2765 = !DILocation(line: 879, column: 26, scope: !2766)
!2766 = distinct !DILexicalBlock(scope: !2767, file: !30, line: 878, column: 31)
!2767 = distinct !DILexicalBlock(scope: !2768, file: !30, line: 878, column: 21)
!2768 = distinct !DILexicalBlock(scope: !2762, file: !30, line: 877, column: 47)
!2769 = !DILocation(line: 879, column: 37, scope: !2766, atomGroup: 60, atomRank: 1)
!2770 = !DILocation(line: 880, column: 26, scope: !2766)
!2771 = !DILocation(line: 880, column: 38, scope: !2766, atomGroup: 61, atomRank: 1)
!2772 = !DILocation(line: 881, column: 17, scope: !2766)
!2773 = !DILocation(line: 868, column: 46, scope: !2731, atomGroup: 62, atomRank: 2)
!2774 = !DILocation(line: 868, column: 23, scope: !2731, atomGroup: 50, atomRank: 1)
!2775 = !DILocation(line: 868, column: 9, scope: !2727, atomGroup: 51, atomRank: 1)
!2776 = distinct !{!2776, !2777, !2778}
!2777 = !DILocation(line: 868, column: 9, scope: !2727)
!2778 = !DILocation(line: 883, column: 9, scope: !2727)
!2779 = !DILocation(line: 886, column: 21, scope: !2608)
!2780 = !DILocation(line: 886, column: 19, scope: !2608, atomGroup: 414, atomRank: 2)
!2781 = !DILocation(line: 886, column: 5, scope: !2588, atomGroup: 415, atomRank: 1)
!2782 = !DILocation(line: 887, column: 17, scope: !2607)
!2783 = !DILocation(line: 887, column: 17, scope: !2607, atomGroup: 67, atomRank: 2)
!2784 = !DILocation(line: 0, scope: !2607)
!2785 = !DILocation(line: 889, column: 13, scope: !2786)
!2786 = distinct !DILexicalBlock(scope: !2607, file: !30, line: 889, column: 13)
!2787 = !DILocation(line: 889, column: 22, scope: !2786, atomGroup: 68, atomRank: 2)
!2788 = !DILocation(line: 889, column: 26, scope: !2786, atomGroup: 68, atomRank: 1)
!2789 = !DILocation(line: 889, column: 43, scope: !2786)
!2790 = !DILocation(line: 889, column: 36, scope: !2786, atomGroup: 69, atomRank: 2)
!2791 = !DILocation(line: 889, column: 62, scope: !2786, atomGroup: 69, atomRank: 1)
!2792 = !DILocation(line: 889, column: 75, scope: !2786)
!2793 = !DILocation(line: 889, column: 86, scope: !2786)
!2794 = !DILocation(line: 889, column: 84, scope: !2786)
!2795 = !DILocation(line: 889, column: 95, scope: !2786, atomGroup: 71, atomRank: 2)
!2796 = !DILocation(line: 889, column: 72, scope: !2786, atomGroup: 71, atomRank: 1)
!2797 = !DILocation(line: 890, column: 19, scope: !2798, atomGroup: 72, atomRank: 3)
!2798 = distinct !DILexicalBlock(scope: !2786, file: !30, line: 889, column: 107)
!2799 = !DILocation(line: 894, column: 18, scope: !2800)
!2800 = distinct !DILexicalBlock(scope: !2798, file: !30, line: 894, column: 17)
!2801 = !DILocation(line: 894, column: 18, scope: !2800, atomGroup: 73, atomRank: 2)
!2802 = !DILocation(line: 894, column: 17, scope: !2800, atomGroup: 73, atomRank: 1)
!2803 = !DILocation(line: 890, column: 19, scope: !2798, atomGroup: 72, atomRank: 2)
!2804 = !DILocation(line: 896, column: 22, scope: !2805)
!2805 = distinct !DILexicalBlock(scope: !2800, file: !30, line: 894, column: 48)
!2806 = !DILocation(line: 896, column: 33, scope: !2805, atomGroup: 74, atomRank: 1)
!2807 = !DILocation(line: 897, column: 22, scope: !2805)
!2808 = !DILocation(line: 897, column: 34, scope: !2805, atomGroup: 75, atomRank: 1)
!2809 = !DILocation(line: 898, column: 17, scope: !2805)
!2810 = !DILocation(line: 899, column: 13, scope: !2805)
!2811 = !DILocation(line: 886, column: 52, scope: !2608, atomGroup: 76, atomRank: 2)
!2812 = !DILocation(line: 886, column: 19, scope: !2608, atomGroup: 65, atomRank: 2)
!2813 = !DILocation(line: 886, column: 40, scope: !2608, atomGroup: 65, atomRank: 1)
!2814 = !DILocation(line: 886, column: 5, scope: !2588, atomGroup: 66, atomRank: 1)
!2815 = distinct !{!2815, !2816, !2817}
!2816 = !DILocation(line: 886, column: 5, scope: !2588)
!2817 = !DILocation(line: 901, column: 5, scope: !2588)
!2818 = !DILocation(line: 904, column: 17, scope: !2610, atomGroup: 78, atomRank: 2)
!2819 = !DILocation(line: 0, scope: !2610)
!2820 = !DILocation(line: 905, column: 15, scope: !2821, atomGroup: 79, atomRank: 2)
!2821 = distinct !DILexicalBlock(scope: !2610, file: !30, line: 905, column: 10)
!2822 = !DILocation(line: 905, column: 18, scope: !2821, atomGroup: 79, atomRank: 1)
!2823 = !DILocation(line: 905, column: 21, scope: !2821)
!2824 = !DILocation(line: 905, column: 21, scope: !2821, atomGroup: 80, atomRank: 2)
!2825 = !DILocation(line: 905, column: 18, scope: !2821, atomGroup: 80, atomRank: 1)
!2826 = !DILocation(line: 905, column: 62, scope: !2827)
!2827 = distinct !DILexicalBlock(scope: !2821, file: !30, line: 905, column: 52)
!2828 = !DILocation(line: 905, column: 61, scope: !2827, atomGroup: 416, atomRank: 2)
!2829 = !DILocation(line: 905, column: 52, scope: !2821, atomGroup: 417, atomRank: 1)
!2830 = !DILocation(line: 906, column: 12, scope: !2831, atomGroup: 84, atomRank: 3)
!2831 = distinct !DILexicalBlock(scope: !2827, file: !30, line: 905, column: 91)
!2832 = !DILocation(line: 906, column: 12, scope: !2831, atomGroup: 84, atomRank: 2)
!2833 = !DILocation(line: 906, column: 44, scope: !2831, atomGroup: 85, atomRank: 3)
!2834 = !DILocation(line: 906, column: 44, scope: !2831, atomGroup: 85, atomRank: 2)
!2835 = !DILocation(line: 906, column: 32, scope: !2831)
!2836 = !DILocation(line: 906, column: 42, scope: !2831, atomGroup: 85, atomRank: 1)
!2837 = !DILocation(line: 906, column: 57, scope: !2831)
!2838 = !DILocation(line: 906, column: 68, scope: !2831, atomGroup: 86, atomRank: 1)
!2839 = !DILocation(line: 905, column: 88, scope: !2827, atomGroup: 87, atomRank: 2)
!2840 = !DILocation(line: 905, column: 61, scope: !2827, atomGroup: 82, atomRank: 2)
!2841 = !DILocation(line: 905, column: 80, scope: !2827, atomGroup: 82, atomRank: 1)
!2842 = !DILocation(line: 905, column: 52, scope: !2821, atomGroup: 83, atomRank: 1)
!2843 = distinct !{!2843, !2844, !2845}
!2844 = !DILocation(line: 905, column: 52, scope: !2821)
!2845 = !DILocation(line: 907, column: 7, scope: !2821)
!2846 = !DILocation(line: 913, column: 15, scope: !2847)
!2847 = distinct !DILexicalBlock(scope: !2588, file: !30, line: 913, column: 5)
!2848 = !DILocation(line: 913, column: 14, scope: !2847, atomGroup: 418, atomRank: 2)
!2849 = !DILocation(line: 913, column: 5, scope: !2588, atomGroup: 419, atomRank: 1)
!2850 = !DILocation(line: 0, scope: !2612)
!2851 = !DILocation(line: 921, column: 25, scope: !2852)
!2852 = distinct !DILexicalBlock(scope: !2612, file: !30, line: 921, column: 9)
!2853 = !DILocation(line: 921, column: 23, scope: !2852, atomGroup: 420, atomRank: 1)
!2854 = !DILocation(line: 921, column: 9, scope: !2612, atomGroup: 421, atomRank: 1)
!2855 = !DILocation(line: 913, column: 47, scope: !2856)
!2856 = distinct !DILexicalBlock(scope: !2847, file: !30, line: 913, column: 47)
!2857 = !DILocation(line: 913, column: 47, scope: !2856, atomGroup: 92, atomRank: 2)
!2858 = !DILocation(line: 913, column: 47, scope: !2856, atomGroup: 92, atomRank: 1)
!2859 = !DILocation(line: 914, column: 11, scope: !2860, atomGroup: 93, atomRank: 3)
!2860 = distinct !DILexicalBlock(scope: !2856, file: !30, line: 913, column: 74)
!2861 = !DILocation(line: 914, column: 11, scope: !2860, atomGroup: 93, atomRank: 2)
!2862 = !DILocation(line: 914, column: 64, scope: !2860)
!2863 = !DILocation(line: 914, column: 70, scope: !2860, atomGroup: 96, atomRank: 1)
!2864 = !DILocation(line: 914, column: 47, scope: !2860)
!2865 = !DILocation(line: 914, column: 58, scope: !2860, atomGroup: 95, atomRank: 1)
!2866 = !DILocation(line: 914, column: 31, scope: !2860)
!2867 = !DILocation(line: 914, column: 41, scope: !2860, atomGroup: 94, atomRank: 1)
!2868 = !DILocation(line: 915, column: 5, scope: !2860)
!2869 = !DILocation(line: 913, column: 41, scope: !2847, atomGroup: 97, atomRank: 2)
!2870 = !DILocation(line: 913, column: 14, scope: !2847, atomGroup: 90, atomRank: 2)
!2871 = !DILocation(line: 913, column: 33, scope: !2847, atomGroup: 90, atomRank: 1)
!2872 = !DILocation(line: 913, column: 5, scope: !2588, atomGroup: 91, atomRank: 1)
!2873 = distinct !{!2873, !2874, !2875}
!2874 = !DILocation(line: 913, column: 5, scope: !2588)
!2875 = !DILocation(line: 915, column: 5, scope: !2588)
!2876 = !DILocation(line: 922, column: 21, scope: !2877)
!2877 = distinct !DILexicalBlock(scope: !2852, file: !30, line: 921, column: 50)
!2878 = !DILocation(line: 922, column: 37, scope: !2877)
!2879 = !DILocation(line: 922, column: 48, scope: !2877)
!2880 = !DILocation(line: 922, column: 18, scope: !2877, atomGroup: 103, atomRank: 2)
!2881 = !DILocation(line: 921, column: 46, scope: !2852, atomGroup: 104, atomRank: 2)
!2882 = !DILocation(line: 921, column: 23, scope: !2852, atomGroup: 101, atomRank: 1)
!2883 = !DILocation(line: 921, column: 9, scope: !2612, atomGroup: 102, atomRank: 1)
!2884 = distinct !{!2884, !2885, !2886}
!2885 = !DILocation(line: 921, column: 9, scope: !2612)
!2886 = !DILocation(line: 923, column: 9, scope: !2612)
!2887 = !DILocation(line: 924, column: 35, scope: !2614, atomGroup: 106, atomRank: 2)
!2888 = !DILocation(line: 0, scope: !2614)
!2889 = !DILocation(line: 924, column: 86, scope: !2614)
!2890 = !DILocation(line: 927, column: 21, scope: !2620)
!2891 = !DILocation(line: 927, column: 19, scope: !2620, atomGroup: 422, atomRank: 1)
!2892 = !DILocation(line: 927, column: 5, scope: !2588, atomGroup: 423, atomRank: 1)
!2893 = !DILocation(line: 928, column: 15, scope: !2619, atomGroup: 111, atomRank: 3)
!2894 = !DILocation(line: 928, column: 15, scope: !2619, atomGroup: 111, atomRank: 2)
!2895 = !DILocation(line: 929, column: 18, scope: !2618)
!2896 = !DILocation(line: 929, column: 25, scope: !2618, atomGroup: 112, atomRank: 2)
!2897 = !DILocation(line: 929, column: 25, scope: !2618, atomGroup: 112, atomRank: 1)
!2898 = !DILocation(line: 930, column: 33, scope: !2617, atomGroup: 113, atomRank: 2)
!2899 = !DILocation(line: 0, scope: !2617)
!2900 = !DILocation(line: 935, column: 25, scope: !2617, atomGroup: 116, atomRank: 1)
!2901 = !DILocation(line: 936, column: 9, scope: !2617)
!2902 = !DILocation(line: 937, column: 18, scope: !2903)
!2903 = distinct !DILexicalBlock(scope: !2619, file: !30, line: 937, column: 13)
!2904 = !DILocation(line: 937, column: 29, scope: !2903, atomGroup: 117, atomRank: 2)
!2905 = !DILocation(line: 937, column: 29, scope: !2903, atomGroup: 117, atomRank: 1)
!2906 = !DILocation(line: 938, column: 22, scope: !2907)
!2907 = distinct !DILexicalBlock(scope: !2908, file: !30, line: 938, column: 17)
!2908 = distinct !DILexicalBlock(scope: !2903, file: !30, line: 937, column: 35)
!2909 = !DILocation(line: 938, column: 34, scope: !2907, atomGroup: 118, atomRank: 2)
!2910 = !DILocation(line: 938, column: 34, scope: !2907, atomGroup: 118, atomRank: 1)
!2911 = !DILocation(line: 939, column: 33, scope: !2912, atomGroup: 119, atomRank: 2)
!2912 = distinct !DILexicalBlock(scope: !2907, file: !30, line: 938, column: 40)
!2913 = !DILocation(line: 939, column: 33, scope: !2912, atomGroup: 119, atomRank: 1)
!2914 = !DILocation(line: 940, column: 13, scope: !2912)
!2915 = !DILocation(line: 941, column: 29, scope: !2916, atomGroup: 120, atomRank: 1)
!2916 = distinct !DILexicalBlock(scope: !2907, file: !30, line: 940, column: 20)
!2917 = !DILocation(line: 942, column: 33, scope: !2916, atomGroup: 121, atomRank: 1)
!2918 = !DILocation(line: 927, column: 42, scope: !2620, atomGroup: 122, atomRank: 2)
!2919 = !DILocation(line: 927, column: 19, scope: !2620, atomGroup: 109, atomRank: 1)
!2920 = !DILocation(line: 927, column: 5, scope: !2588, atomGroup: 110, atomRank: 1)
!2921 = distinct !{!2921, !2922, !2923}
!2922 = !DILocation(line: 927, column: 5, scope: !2588)
!2923 = !DILocation(line: 945, column: 5, scope: !2588)
!2924 = !DILocation(line: 946, column: 1, scope: !2588)
!2925 = !DILocation(line: 946, column: 1, scope: !2588, atomGroup: 124, atomRank: 1)
!2926 = !DISubprogram(name: "Port_StorySceneParked", scope: !30, file: !30, line: 820, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2927 = !DISubprogram(name: "Port_StoryActive", scope: !30, file: !30, line: 797, type: !341, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2928 = !DISubprogram(name: "Port_FreezeLog", scope: !30, file: !30, line: 855, type: !2929, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2929 = !DISubroutineType(types: !2930)
!2930 = !{null, !11, !11, !11, !11, !11}
!2931 = !DISubprogram(name: "Port_HoldLog", scope: !30, file: !30, line: 895, type: !1482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2932 = !DISubprogram(name: "Port_StoryBeamPairActor", scope: !30, file: !30, line: 797, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2933 = !DISubprogram(name: "Port_FreezeCount", scope: !30, file: !30, line: 919, type: !1029, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2934 = distinct !DISubprogram(name: "BtlChars_UpdateObjFlag2", scope: !30, file: !30, line: 949, type: !402, scopeLine: 949, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2935, keyInstructions: true)
!2935 = !{!2936, !2937, !2938, !2939, !2942, !2943, !2946, !2947, !2950, !2953, !2958, !2959, !2961}
!2936 = !DILocalVariable(name: "i", scope: !2934, file: !30, line: 950, type: !10)
!2937 = !DILocalVariable(name: "found", scope: !2934, file: !30, line: 951, type: !10)
!2938 = !DILocalVariable(name: "chr", scope: !2934, file: !30, line: 952, type: !352)
!2939 = !DILocalVariable(name: "hide", scope: !2940, file: !30, line: 965, type: !102)
!2940 = distinct !DILexicalBlock(scope: !2941, file: !30, line: 961, column: 33)
!2941 = distinct !DILexicalBlock(scope: !2934, file: !30, line: 961, column: 9)
!2942 = !DILocalVariable(name: "owner", scope: !2940, file: !30, line: 966, type: !10)
!2943 = !DILocalVariable(name: "t", scope: !2944, file: !30, line: 970, type: !10)
!2944 = distinct !DILexicalBlock(scope: !2945, file: !30, line: 969, column: 60)
!2945 = distinct !DILexicalBlock(scope: !2940, file: !30, line: 969, column: 9)
!2946 = !DILocalVariable(name: "a", scope: !2944, file: !30, line: 971, type: !10)
!2947 = !DILocalVariable(name: "__r2l47", scope: !2948, file: !30, line: 973, type: !45)
!2948 = distinct !DILexicalBlock(scope: !2949, file: !30, line: 973, column: 19)
!2949 = distinct !DILexicalBlock(scope: !2944, file: !30, line: 973, column: 17)
!2950 = !DILocalVariable(name: "visible", scope: !2951, file: !30, line: 988, type: !10)
!2951 = distinct !DILexicalBlock(scope: !2952, file: !30, line: 985, column: 50)
!2952 = distinct !DILexicalBlock(scope: !2940, file: !30, line: 985, column: 9)
!2953 = !DILocalVariable(name: "__r2l48", scope: !2954, file: !30, line: 1010, type: !45)
!2954 = distinct !DILexicalBlock(scope: !2955, file: !30, line: 1010, column: 14)
!2955 = distinct !DILexicalBlock(scope: !2956, file: !30, line: 1010, column: 13)
!2956 = distinct !DILexicalBlock(scope: !2957, file: !30, line: 1006, column: 46)
!2957 = distinct !DILexicalBlock(scope: !2934, file: !30, line: 1006, column: 5)
!2958 = !DILabel(scope: !2934, name: "qte", file: !30, line: 1042, column: 1)
!2959 = !DILocalVariable(name: "leader", scope: !2960, file: !30, line: 1055, type: !11)
!2960 = distinct !DILexicalBlock(scope: !2934, file: !30, line: 1055, column: 5)
!2961 = !DILocalVariable(name: "__r2l49", scope: !2962, file: !30, line: 1058, type: !45)
!2962 = distinct !DILexicalBlock(scope: !2963, file: !30, line: 1058, column: 22)
!2963 = distinct !DILexicalBlock(scope: !2964, file: !30, line: 1058, column: 10)
!2964 = distinct !DILexicalBlock(scope: !2965, file: !30, line: 1056, column: 39)
!2965 = distinct !DILexicalBlock(scope: !2960, file: !30, line: 1056, column: 6)
!2966 = distinct !DIAssignID()
!2967 = !DILocation(line: 0, scope: !2940)
!2968 = !DILocation(line: 0, scope: !2934)
!2969 = !DILocation(line: 961, column: 9, scope: !2941)
!2970 = !DILocation(line: 961, column: 28, scope: !2941, atomGroup: 2, atomRank: 2)
!2971 = !DILocation(line: 961, column: 28, scope: !2941, atomGroup: 2, atomRank: 1)
!2972 = !DILocation(line: 1006, column: 21, scope: !2957)
!2973 = !DILocation(line: 1006, column: 19, scope: !2957, atomGroup: 424, atomRank: 1)
!2974 = !DILocation(line: 1006, column: 5, scope: !2934, atomGroup: 425, atomRank: 1)
!2975 = !DILocation(line: 965, column: 9, scope: !2940)
!2976 = !DILocation(line: 966, column: 21, scope: !2940, atomGroup: 3, atomRank: 2)
!2977 = !DILocation(line: 968, column: 9, scope: !2940)
!2978 = !DILocation(line: 969, column: 25, scope: !2945)
!2979 = !DILocation(line: 969, column: 23, scope: !2945, atomGroup: 430, atomRank: 2)
!2980 = !DILocation(line: 969, column: 9, scope: !2940, atomGroup: 431, atomRank: 1)
!2981 = !DILocation(line: 985, column: 25, scope: !2952)
!2982 = !DILocation(line: 985, column: 23, scope: !2952, atomGroup: 432, atomRank: 1)
!2983 = !DILocation(line: 985, column: 9, scope: !2940, atomGroup: 433, atomRank: 1)
!2984 = !DILocation(line: 970, column: 21, scope: !2944)
!2985 = !DILocation(line: 970, column: 21, scope: !2944, atomGroup: 7, atomRank: 2)
!2986 = !DILocation(line: 0, scope: !2944)
!2987 = !DILocation(line: 973, column: 44, scope: !2948, atomGroup: 8, atomRank: 2)
!2988 = !DILocation(line: 0, scope: !2948)
!2989 = !DILocation(line: 973, column: 61, scope: !2948)
!2990 = !DILocation(line: 973, column: 18, scope: !2949, atomGroup: 9, atomRank: 2)
!2991 = !DILocation(line: 973, column: 98, scope: !2949, atomGroup: 9, atomRank: 1)
!2992 = !DILocation(line: 973, column: 102, scope: !2949)
!2993 = !DILocation(line: 973, column: 102, scope: !2949, atomGroup: 10, atomRank: 2)
!2994 = !DILocation(line: 973, column: 98, scope: !2949, atomGroup: 10, atomRank: 1)
!2995 = !DILocation(line: 976, column: 32, scope: !2996)
!2996 = distinct !DILexicalBlock(scope: !2944, file: !30, line: 976, column: 17)
!2997 = !DILocation(line: 976, column: 24, scope: !2996, atomGroup: 12, atomRank: 2)
!2998 = !DILocation(line: 976, column: 51, scope: !2996, atomGroup: 12, atomRank: 1)
!2999 = !DILocation(line: 979, column: 19, scope: !2944, atomGroup: 17, atomRank: 3)
!3000 = !DILocation(line: 980, column: 17, scope: !2944, atomGroup: 18, atomRank: 2)
!3001 = !DILocation(line: 981, column: 18, scope: !3002)
!3002 = distinct !DILexicalBlock(scope: !2944, file: !30, line: 981, column: 17)
!3003 = !DILocation(line: 981, column: 18, scope: !3002, atomGroup: 19, atomRank: 2)
!3004 = !DILocation(line: 981, column: 47, scope: !3002, atomGroup: 19, atomRank: 1)
!3005 = !DILocation(line: 982, column: 17, scope: !3006)
!3006 = distinct !DILexicalBlock(scope: !3002, file: !30, line: 981, column: 77)
!3007 = !DILocation(line: 982, column: 25, scope: !3006, atomGroup: 22, atomRank: 1)
!3008 = !DILocation(line: 983, column: 13, scope: !3006)
!3009 = !DILocation(line: 969, column: 56, scope: !2945, atomGroup: 23, atomRank: 2)
!3010 = !DILocation(line: 969, column: 23, scope: !2945, atomGroup: 5, atomRank: 2)
!3011 = !DILocation(line: 969, column: 44, scope: !2945, atomGroup: 5, atomRank: 1)
!3012 = !DILocation(line: 969, column: 9, scope: !2940, atomGroup: 6, atomRank: 1)
!3013 = distinct !{!3013, !3014, !3015}
!3014 = !DILocation(line: 969, column: 9, scope: !2940)
!3015 = !DILocation(line: 984, column: 9, scope: !2940)
!3016 = !DILocation(line: 988, column: 27, scope: !2951, atomGroup: 28, atomRank: 2)
!3017 = !DILocation(line: 0, scope: !2951)
!3018 = !DILocation(line: 989, column: 16, scope: !3019)
!3019 = distinct !DILexicalBlock(scope: !2951, file: !30, line: 989, column: 16)
!3020 = !DILocation(line: 989, column: 16, scope: !3019, atomGroup: 29, atomRank: 2)
!3021 = !DILocation(line: 989, column: 16, scope: !3019, atomGroup: 29, atomRank: 1)
!3022 = !DILocation(line: 990, column: 19, scope: !2951, atomGroup: 31, atomRank: 3)
!3023 = !DILocation(line: 991, column: 25, scope: !3024, atomGroup: 32, atomRank: 2)
!3024 = distinct !DILexicalBlock(scope: !2951, file: !30, line: 991, column: 17)
!3025 = !DILocation(line: 991, column: 25, scope: !3024, atomGroup: 32, atomRank: 1)
!3026 = !DILocation(line: 992, column: 21, scope: !3027, atomGroup: 33, atomRank: 2)
!3027 = distinct !DILexicalBlock(scope: !3028, file: !30, line: 992, column: 21)
!3028 = distinct !DILexicalBlock(scope: !3024, file: !30, line: 991, column: 31)
!3029 = !DILocation(line: 0, scope: !3027)
!3030 = !DILocation(line: 992, column: 21, scope: !3027, atomGroup: 33, atomRank: 1)
!3031 = !DILocation(line: 992, column: 57, scope: !3027, atomGroup: 34, atomRank: 2)
!3032 = !DILocation(line: 992, column: 57, scope: !3027, atomGroup: 34, atomRank: 1)
!3033 = !DILocation(line: 992, column: 30, scope: !3027)
!3034 = !DILocation(line: 993, column: 49, scope: !3027, atomGroup: 35, atomRank: 2)
!3035 = !DILocation(line: 993, column: 49, scope: !3027, atomGroup: 35, atomRank: 1)
!3036 = !DILocation(line: 996, column: 20, scope: !3037, atomGroup: 37, atomRank: 2)
!3037 = distinct !DILexicalBlock(scope: !2951, file: !30, line: 996, column: 17)
!3038 = !DILocation(line: 996, column: 25, scope: !3037, atomGroup: 37, atomRank: 1)
!3039 = !DILocation(line: 996, column: 28, scope: !3037)
!3040 = !DILocation(line: 996, column: 28, scope: !3037, atomGroup: 38, atomRank: 2)
!3041 = !DILocation(line: 996, column: 37, scope: !3037, atomGroup: 38, atomRank: 1)
!3042 = !DILocation(line: 996, column: 40, scope: !3037)
!3043 = !DILocation(line: 996, column: 40, scope: !3037, atomGroup: 39, atomRank: 2)
!3044 = !DILocation(line: 996, column: 68, scope: !3037, atomGroup: 39, atomRank: 1)
!3045 = !DILocation(line: 996, column: 71, scope: !3037)
!3046 = !DILocation(line: 996, column: 71, scope: !3037, atomGroup: 40, atomRank: 2)
!3047 = !DILocation(line: 996, column: 68, scope: !3037, atomGroup: 40, atomRank: 1)
!3048 = !DILocation(line: 997, column: 17, scope: !3049)
!3049 = distinct !DILexicalBlock(scope: !3037, file: !30, line: 996, column: 99)
!3050 = !DILocation(line: 997, column: 38, scope: !3049)
!3051 = !DILocation(line: 997, column: 44, scope: !3049)
!3052 = !DILocation(line: 997, column: 44, scope: !3049, atomGroup: 41, atomRank: 2)
!3053 = !DILocation(line: 997, column: 44, scope: !3049, atomGroup: 41, atomRank: 1)
!3054 = !DILocation(line: 998, column: 13, scope: !3049)
!3055 = !DILocation(line: 999, column: 17, scope: !3056)
!3056 = distinct !DILexicalBlock(scope: !3037, file: !30, line: 998, column: 20)
!3057 = !DILocation(line: 999, column: 38, scope: !3056)
!3058 = !DILocation(line: 999, column: 44, scope: !3056)
!3059 = !DILocation(line: 999, column: 44, scope: !3056, atomGroup: 42, atomRank: 2)
!3060 = !DILocation(line: 999, column: 44, scope: !3056, atomGroup: 42, atomRank: 1)
!3061 = !DILocation(line: 985, column: 46, scope: !2952, atomGroup: 43, atomRank: 2)
!3062 = !DILocation(line: 985, column: 23, scope: !2952, atomGroup: 26, atomRank: 1)
!3063 = !DILocation(line: 985, column: 9, scope: !2940, atomGroup: 27, atomRank: 1)
!3064 = distinct !{!3064, !3065, !3066}
!3065 = !DILocation(line: 985, column: 9, scope: !2940)
!3066 = !DILocation(line: 1001, column: 9, scope: !2940)
!3067 = !DILocation(line: 1003, column: 5, scope: !2941)
!3068 = !DILocation(line: 1010, column: 39, scope: !2954, atomGroup: 49, atomRank: 2)
!3069 = !DILocation(line: 0, scope: !2954)
!3070 = !DILocation(line: 1010, column: 56, scope: !2954)
!3071 = !DILocation(line: 1010, column: 13, scope: !2955, atomGroup: 50, atomRank: 2)
!3072 = !DILocation(line: 1010, column: 93, scope: !2955, atomGroup: 50, atomRank: 1)
!3073 = !DILocation(line: 1010, column: 96, scope: !2955)
!3074 = !DILocation(line: 1010, column: 96, scope: !2955, atomGroup: 51, atomRank: 2)
!3075 = !DILocation(line: 1010, column: 93, scope: !2955, atomGroup: 51, atomRank: 1)
!3076 = !DILocation(line: 1006, column: 42, scope: !2957, atomGroup: 54, atomRank: 2)
!3077 = !DILocation(line: 1006, column: 19, scope: !2957, atomGroup: 47, atomRank: 1)
!3078 = !DILocation(line: 1006, column: 5, scope: !2934, atomGroup: 48, atomRank: 1)
!3079 = distinct !{!3079, !3080, !3081}
!3080 = !DILocation(line: 1006, column: 5, scope: !2934)
!3081 = !DILocation(line: 1017, column: 5, scope: !2934)
!3082 = !DILocation(line: 1028, column: 25, scope: !3083)
!3083 = distinct !DILexicalBlock(scope: !3084, file: !30, line: 1028, column: 9)
!3084 = distinct !DILexicalBlock(scope: !3085, file: !30, line: 1027, column: 12)
!3085 = distinct !DILexicalBlock(scope: !2934, file: !30, line: 1018, column: 9)
!3086 = !DILocation(line: 1028, column: 23, scope: !3083, atomGroup: 426, atomRank: 1)
!3087 = !DILocation(line: 1028, column: 9, scope: !3084, atomGroup: 427, atomRank: 1)
!3088 = !DILocation(line: 1019, column: 25, scope: !3089)
!3089 = distinct !DILexicalBlock(scope: !3090, file: !30, line: 1019, column: 9)
!3090 = distinct !DILexicalBlock(scope: !3085, file: !30, line: 1018, column: 20)
!3091 = !DILocation(line: 1019, column: 23, scope: !3089, atomGroup: 428, atomRank: 1)
!3092 = !DILocation(line: 1019, column: 9, scope: !3090, atomGroup: 429, atomRank: 1)
!3093 = !DILocation(line: 1020, column: 19, scope: !3094, atomGroup: 60, atomRank: 3)
!3094 = distinct !DILexicalBlock(scope: !3089, file: !30, line: 1019, column: 50)
!3095 = !DILocation(line: 1021, column: 17, scope: !3096)
!3096 = distinct !DILexicalBlock(scope: !3094, file: !30, line: 1021, column: 17)
!3097 = !DILocation(line: 1021, column: 17, scope: !3096, atomGroup: 61, atomRank: 2)
!3098 = !DILocation(line: 1021, column: 45, scope: !3096, atomGroup: 61, atomRank: 1)
!3099 = !DILocation(line: 1021, column: 48, scope: !3096)
!3100 = !DILocation(line: 1021, column: 48, scope: !3096, atomGroup: 62, atomRank: 2)
!3101 = !DILocation(line: 1021, column: 45, scope: !3096, atomGroup: 62, atomRank: 1)
!3102 = !DILocation(line: 1022, column: 17, scope: !3103)
!3103 = distinct !DILexicalBlock(scope: !3096, file: !30, line: 1021, column: 76)
!3104 = !DILocation(line: 1022, column: 38, scope: !3103)
!3105 = !DILocation(line: 1022, column: 44, scope: !3103)
!3106 = !DILocation(line: 1022, column: 44, scope: !3103, atomGroup: 63, atomRank: 2)
!3107 = !DILocation(line: 1022, column: 44, scope: !3103, atomGroup: 63, atomRank: 1)
!3108 = !DILocation(line: 1023, column: 13, scope: !3103)
!3109 = !DILocation(line: 1024, column: 17, scope: !3110)
!3110 = distinct !DILexicalBlock(scope: !3096, file: !30, line: 1023, column: 20)
!3111 = !DILocation(line: 1024, column: 38, scope: !3110)
!3112 = !DILocation(line: 1024, column: 44, scope: !3110)
!3113 = !DILocation(line: 1024, column: 44, scope: !3110, atomGroup: 64, atomRank: 2)
!3114 = !DILocation(line: 1024, column: 44, scope: !3110, atomGroup: 64, atomRank: 1)
!3115 = !DILocation(line: 1019, column: 46, scope: !3089, atomGroup: 65, atomRank: 2)
!3116 = !DILocation(line: 1019, column: 23, scope: !3089, atomGroup: 58, atomRank: 1)
!3117 = !DILocation(line: 1019, column: 9, scope: !3090, atomGroup: 59, atomRank: 1)
!3118 = distinct !{!3118, !3119, !3120}
!3119 = !DILocation(line: 1019, column: 9, scope: !3090)
!3120 = !DILocation(line: 1026, column: 9, scope: !3090)
!3121 = !DILocation(line: 1029, column: 19, scope: !3122, atomGroup: 70, atomRank: 3)
!3122 = distinct !DILexicalBlock(scope: !3083, file: !30, line: 1028, column: 50)
!3123 = !DILocation(line: 1030, column: 19, scope: !3124, atomGroup: 71, atomRank: 2)
!3124 = distinct !DILexicalBlock(scope: !3122, file: !30, line: 1030, column: 17)
!3125 = !DILocation(line: 1030, column: 19, scope: !3124, atomGroup: 71, atomRank: 1)
!3126 = !DILocation(line: 1031, column: 21, scope: !3127)
!3127 = distinct !DILexicalBlock(scope: !3128, file: !30, line: 1031, column: 21)
!3128 = distinct !DILexicalBlock(scope: !3124, file: !30, line: 1030, column: 29)
!3129 = !DILocation(line: 1031, column: 21, scope: !3127, atomGroup: 72, atomRank: 2)
!3130 = !DILocation(line: 1031, column: 49, scope: !3127, atomGroup: 72, atomRank: 1)
!3131 = !DILocation(line: 1031, column: 52, scope: !3127)
!3132 = !DILocation(line: 1031, column: 52, scope: !3127, atomGroup: 73, atomRank: 2)
!3133 = !DILocation(line: 1031, column: 49, scope: !3127, atomGroup: 73, atomRank: 1)
!3134 = !DILocation(line: 1032, column: 21, scope: !3135)
!3135 = distinct !DILexicalBlock(scope: !3127, file: !30, line: 1031, column: 80)
!3136 = !DILocation(line: 1032, column: 42, scope: !3135)
!3137 = !DILocation(line: 1032, column: 48, scope: !3135)
!3138 = !DILocation(line: 1032, column: 48, scope: !3135, atomGroup: 74, atomRank: 2)
!3139 = !DILocation(line: 1032, column: 48, scope: !3135, atomGroup: 74, atomRank: 1)
!3140 = !DILocation(line: 1033, column: 17, scope: !3135)
!3141 = !DILocation(line: 1034, column: 21, scope: !3142)
!3142 = distinct !DILexicalBlock(scope: !3127, file: !30, line: 1033, column: 24)
!3143 = !DILocation(line: 1034, column: 42, scope: !3142)
!3144 = !DILocation(line: 1034, column: 48, scope: !3142)
!3145 = !DILocation(line: 1034, column: 48, scope: !3142, atomGroup: 75, atomRank: 2)
!3146 = !DILocation(line: 1034, column: 48, scope: !3142, atomGroup: 75, atomRank: 1)
!3147 = !DILocation(line: 1037, column: 17, scope: !3148)
!3148 = distinct !DILexicalBlock(scope: !3124, file: !30, line: 1036, column: 20)
!3149 = !DILocation(line: 1037, column: 38, scope: !3148)
!3150 = !DILocation(line: 1037, column: 44, scope: !3148)
!3151 = !DILocation(line: 1037, column: 44, scope: !3148, atomGroup: 76, atomRank: 2)
!3152 = !DILocation(line: 1037, column: 44, scope: !3148, atomGroup: 76, atomRank: 1)
!3153 = !DILocation(line: 1028, column: 46, scope: !3083, atomGroup: 77, atomRank: 2)
!3154 = !DILocation(line: 1028, column: 23, scope: !3083, atomGroup: 68, atomRank: 1)
!3155 = !DILocation(line: 1028, column: 9, scope: !3084, atomGroup: 69, atomRank: 1)
!3156 = distinct !{!3156, !3157, !3158}
!3157 = !DILocation(line: 1028, column: 9, scope: !3084)
!3158 = !DILocation(line: 1039, column: 9, scope: !3084)
!3159 = !DILocation(line: 1042, column: 1, scope: !2934)
!3160 = !DILocation(line: 1046, column: 16, scope: !3161)
!3161 = distinct !DILexicalBlock(scope: !3162, file: !30, line: 1046, column: 6)
!3162 = distinct !DILexicalBlock(scope: !2934, file: !30, line: 1045, column: 5)
!3163 = !DILocation(line: 1046, column: 15, scope: !3161, atomGroup: 434, atomRank: 1)
!3164 = !DILocation(line: 1046, column: 6, scope: !3162, atomGroup: 435, atomRank: 1)
!3165 = !DILocation(line: 1051, column: 16, scope: !3166)
!3166 = distinct !DILexicalBlock(scope: !3167, file: !30, line: 1051, column: 6)
!3167 = distinct !DILexicalBlock(scope: !2934, file: !30, line: 1050, column: 5)
!3168 = !DILocation(line: 1051, column: 15, scope: !3166, atomGroup: 436, atomRank: 1)
!3169 = !DILocation(line: 1051, column: 6, scope: !3167, atomGroup: 437, atomRank: 1)
!3170 = !DILocation(line: 1046, column: 42, scope: !3171)
!3171 = distinct !DILexicalBlock(scope: !3161, file: !30, line: 1046, column: 42)
!3172 = !DILocation(line: 1046, column: 42, scope: !3171, atomGroup: 82, atomRank: 2)
!3173 = !DILocation(line: 1046, column: 42, scope: !3171, atomGroup: 82, atomRank: 1)
!3174 = !DILocation(line: 1047, column: 23, scope: !3171)
!3175 = !DILocation(line: 1047, column: 8, scope: !3171)
!3176 = !DILocation(line: 1047, column: 40, scope: !3171)
!3177 = !DILocation(line: 1047, column: 45, scope: !3171)
!3178 = !DILocation(line: 1047, column: 45, scope: !3171, atomGroup: 83, atomRank: 2)
!3179 = !DILocation(line: 1047, column: 45, scope: !3171, atomGroup: 83, atomRank: 1)
!3180 = !DILocation(line: 1046, column: 36, scope: !3161, atomGroup: 84, atomRank: 2)
!3181 = !DILocation(line: 1046, column: 15, scope: !3161, atomGroup: 80, atomRank: 1)
!3182 = !DILocation(line: 1046, column: 6, scope: !3162, atomGroup: 81, atomRank: 1)
!3183 = distinct !{!3183, !3184, !3185}
!3184 = !DILocation(line: 1046, column: 6, scope: !3162)
!3185 = !DILocation(line: 1047, column: 47, scope: !3162)
!3186 = !DILocation(line: 1056, column: 16, scope: !2965)
!3187 = !DILocation(line: 1056, column: 15, scope: !2965, atomGroup: 438, atomRank: 1)
!3188 = !DILocation(line: 1056, column: 6, scope: !2960, atomGroup: 439, atomRank: 1)
!3189 = !DILocation(line: 1051, column: 42, scope: !3190)
!3190 = distinct !DILexicalBlock(scope: !3166, file: !30, line: 1051, column: 42)
!3191 = !DILocation(line: 1051, column: 42, scope: !3190, atomGroup: 89, atomRank: 2)
!3192 = !DILocation(line: 1051, column: 42, scope: !3190, atomGroup: 89, atomRank: 1)
!3193 = !DILocation(line: 1052, column: 23, scope: !3190)
!3194 = !DILocation(line: 1052, column: 8, scope: !3190)
!3195 = !DILocation(line: 1052, column: 40, scope: !3190)
!3196 = !DILocation(line: 1052, column: 45, scope: !3190)
!3197 = !DILocation(line: 1052, column: 45, scope: !3190, atomGroup: 90, atomRank: 2)
!3198 = !DILocation(line: 1052, column: 45, scope: !3190, atomGroup: 90, atomRank: 1)
!3199 = !DILocation(line: 1051, column: 36, scope: !3166, atomGroup: 91, atomRank: 2)
!3200 = !DILocation(line: 1051, column: 15, scope: !3166, atomGroup: 87, atomRank: 1)
!3201 = !DILocation(line: 1051, column: 6, scope: !3167, atomGroup: 88, atomRank: 1)
!3202 = distinct !{!3202, !3203, !3204}
!3203 = !DILocation(line: 1051, column: 6, scope: !3167)
!3204 = !DILocation(line: 1052, column: 48, scope: !3167)
!3205 = !DILocation(line: 1057, column: 11, scope: !2964, atomGroup: 96, atomRank: 3)
!3206 = !DILocation(line: 1057, column: 11, scope: !2964, atomGroup: 96, atomRank: 2)
!3207 = !DILocation(line: 1057, column: 59, scope: !2964)
!3208 = !DILocation(line: 1057, column: 33, scope: !2964, atomGroup: 97, atomRank: 2)
!3209 = !DILocation(line: 0, scope: !2960)
!3210 = !DILocation(line: 1058, column: 16, scope: !2963, atomGroup: 98, atomRank: 2)
!3211 = !DILocation(line: 1058, column: 19, scope: !2963, atomGroup: 98, atomRank: 1)
!3212 = !DILocation(line: 1058, column: 47, scope: !2962, atomGroup: 99, atomRank: 2)
!3213 = !DILocation(line: 0, scope: !2962)
!3214 = !DILocation(line: 1058, column: 69, scope: !2962)
!3215 = !DILocation(line: 1058, column: 21, scope: !2963, atomGroup: 100, atomRank: 2)
!3216 = !DILocation(line: 1058, column: 19, scope: !2963, atomGroup: 100, atomRank: 1)
!3217 = !DILocation(line: 1059, column: 8, scope: !2963)
!3218 = !DILocation(line: 1059, column: 29, scope: !2963)
!3219 = !DILocation(line: 1059, column: 34, scope: !2963)
!3220 = !DILocation(line: 1059, column: 34, scope: !2963, atomGroup: 101, atomRank: 2)
!3221 = !DILocation(line: 1059, column: 34, scope: !2963, atomGroup: 101, atomRank: 1)
!3222 = !DILocation(line: 1056, column: 36, scope: !2965, atomGroup: 102, atomRank: 2)
!3223 = !DILocation(line: 1056, column: 15, scope: !2965, atomGroup: 94, atomRank: 1)
!3224 = !DILocation(line: 1056, column: 6, scope: !2960, atomGroup: 95, atomRank: 1)
!3225 = distinct !{!3225, !3226, !3227}
!3226 = !DILocation(line: 1056, column: 6, scope: !2960)
!3227 = !DILocation(line: 1060, column: 6, scope: !2960)
!3228 = !DILocation(line: 1062, column: 1, scope: !2934, atomGroup: 104, atomRank: 1)
!3229 = !DISubprogram(name: "Port_AboutPlayer", scope: !30, file: !30, line: 963, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3230 = !DISubprogram(name: "Port_TeamShotVisibility", scope: !30, file: !30, line: 986, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3231 = !DISubprogram(name: "Port_FusionPresentationPartner", scope: !30, file: !30, line: 987, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3232 = !DISubprogram(name: "Port_StorySceneActorShown", scope: !30, file: !30, line: 1045, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3233 = !DISubprogram(name: "Port_StoryHiddenAttackHelper", scope: !30, file: !30, line: 1050, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3234 = !DISubprogram(name: "Port_AssistQteLeader", scope: !30, file: !30, line: 1055, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3235 = distinct !DISubprogram(name: "BtlChars_ClearObjFlag2", scope: !30, file: !30, line: 1065, type: !402, scopeLine: 1065, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3236, keyInstructions: true)
!3236 = !{!3237}
!3237 = !DILocalVariable(name: "i", scope: !3235, file: !30, line: 1066, type: !10)
!3238 = !DILocation(line: 0, scope: !3235)
!3239 = !DILocation(line: 1068, column: 21, scope: !3240)
!3240 = distinct !DILexicalBlock(scope: !3235, file: !30, line: 1068, column: 5)
!3241 = !DILocation(line: 1068, column: 19, scope: !3240, atomGroup: 441, atomRank: 1)
!3242 = !DILocation(line: 1068, column: 5, scope: !3235, atomGroup: 442, atomRank: 1)
!3243 = !DILocation(line: 1069, column: 24, scope: !3244)
!3244 = distinct !DILexicalBlock(scope: !3240, file: !30, line: 1068, column: 46)
!3245 = !DILocation(line: 1069, column: 9, scope: !3244)
!3246 = !DILocation(line: 1069, column: 41, scope: !3244)
!3247 = !DILocation(line: 1069, column: 47, scope: !3244)
!3248 = !DILocation(line: 1069, column: 47, scope: !3244, atomGroup: 4, atomRank: 2)
!3249 = !DILocation(line: 1069, column: 47, scope: !3244, atomGroup: 4, atomRank: 1)
!3250 = !DILocation(line: 1068, column: 42, scope: !3240, atomGroup: 5, atomRank: 2)
!3251 = !DILocation(line: 1068, column: 19, scope: !3240, atomGroup: 2, atomRank: 1)
!3252 = !DILocation(line: 1068, column: 5, scope: !3235, atomGroup: 3, atomRank: 1)
!3253 = distinct !{!3253, !3254, !3255}
!3254 = !DILocation(line: 1068, column: 5, scope: !3235)
!3255 = !DILocation(line: 1070, column: 5, scope: !3235)
!3256 = !DILocation(line: 1071, column: 1, scope: !3235, atomGroup: 7, atomRank: 1)
!3257 = distinct !DISubprogram(name: "BtlChars_UpdateCollision", scope: !30, file: !30, line: 1094, type: !402, scopeLine: 1094, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3258, keyInstructions: true)
!3258 = !{!3259, !3260}
!3259 = !DILocalVariable(name: "i", scope: !3257, file: !30, line: 1095, type: !10)
!3260 = !DILocalVariable(name: "nobodyFrozen", scope: !3257, file: !30, line: 1096, type: !10)
!3261 = !DILocation(line: 0, scope: !3257)
!3262 = !DILocation(line: 1098, column: 21, scope: !3263)
!3263 = distinct !DILexicalBlock(scope: !3257, file: !30, line: 1098, column: 5)
!3264 = !DILocation(line: 1098, column: 19, scope: !3263, atomGroup: 452, atomRank: 1)
!3265 = !DILocation(line: 1098, column: 5, scope: !3257, atomGroup: 453, atomRank: 1)
!3266 = !DILocation(line: 1102, column: 54, scope: !3267)
!3267 = distinct !DILexicalBlock(scope: !3268, file: !30, line: 1102, column: 54)
!3268 = distinct !DILexicalBlock(scope: !3269, file: !30, line: 1102, column: 9)
!3269 = distinct !DILexicalBlock(scope: !3263, file: !30, line: 1098, column: 46)
!3270 = !DILocation(line: 1102, column: 54, scope: !3267, atomGroup: 5, atomRank: 2)
!3271 = !DILocation(line: 1102, column: 54, scope: !3267, atomGroup: 5, atomRank: 1)
!3272 = !DILocation(line: 1104, column: 30, scope: !3273)
!3273 = distinct !DILexicalBlock(scope: !3269, file: !30, line: 1104, column: 13)
!3274 = !DILocation(line: 1104, column: 13, scope: !3273)
!3275 = !DILocation(line: 1104, column: 13, scope: !3273, atomGroup: 7, atomRank: 2)
!3276 = !DILocation(line: 1104, column: 13, scope: !3273, atomGroup: 7, atomRank: 1)
!3277 = !DILocation(line: 1098, column: 42, scope: !3263, atomGroup: 10, atomRank: 2)
!3278 = !DILocation(line: 1098, column: 19, scope: !3263, atomGroup: 3, atomRank: 1)
!3279 = !DILocation(line: 1098, column: 5, scope: !3257, atomGroup: 4, atomRank: 1)
!3280 = distinct !{!3280, !3281, !3282}
!3281 = !DILocation(line: 1098, column: 5, scope: !3257)
!3282 = !DILocation(line: 1108, column: 5, scope: !3257)
!3283 = !DILocation(line: 1110, column: 5, scope: !3257)
!3284 = !DILocation(line: 1116, column: 25, scope: !3285)
!3285 = distinct !DILexicalBlock(scope: !3286, file: !30, line: 1116, column: 9)
!3286 = distinct !DILexicalBlock(scope: !3287, file: !30, line: 1115, column: 12)
!3287 = distinct !DILexicalBlock(scope: !3257, file: !30, line: 1112, column: 9)
!3288 = !DILocation(line: 1116, column: 23, scope: !3285, atomGroup: 454, atomRank: 1)
!3289 = !DILocation(line: 1116, column: 9, scope: !3286, atomGroup: 455, atomRank: 1)
!3290 = !DILocation(line: 1113, column: 9, scope: !3291)
!3291 = distinct !DILexicalBlock(scope: !3287, file: !30, line: 1112, column: 23)
!3292 = !DILocation(line: 1114, column: 9, scope: !3291)
!3293 = !DILocation(line: 1115, column: 5, scope: !3291)
!3294 = !DILocation(line: 1117, column: 34, scope: !3295)
!3295 = distinct !DILexicalBlock(scope: !3285, file: !30, line: 1116, column: 50)
!3296 = !DILocation(line: 1117, column: 13, scope: !3295)
!3297 = !DILocation(line: 1116, column: 46, scope: !3285, atomGroup: 16, atomRank: 2)
!3298 = !DILocation(line: 1116, column: 23, scope: !3285, atomGroup: 14, atomRank: 1)
!3299 = !DILocation(line: 1116, column: 9, scope: !3286, atomGroup: 15, atomRank: 1)
!3300 = distinct !{!3300, !3301, !3302}
!3301 = !DILocation(line: 1116, column: 9, scope: !3286)
!3302 = !DILocation(line: 1118, column: 9, scope: !3286)
!3303 = !DILocation(line: 1120, column: 1, scope: !3257, atomGroup: 18, atomRank: 1)
!3304 = !DISubprogram(name: "Port_FusionConsumedActor", scope: !30, file: !30, line: 1102, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3305 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !30, file: !30, line: 208, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3306 = !DILocation(line: 0, scope: !697)
!3307 = !DILocation(line: 1080, column: 6, scope: !3308)
!3308 = distinct !DILexicalBlock(scope: !697, file: !30, line: 1080, column: 5)
!3309 = !DILocation(line: 1080, column: 6, scope: !3308, atomGroup: 2, atomRank: 2)
!3310 = !DILocation(line: 1080, column: 5, scope: !3308, atomGroup: 2, atomRank: 1)
!3311 = !DILocation(line: 1080, column: 39, scope: !3312, atomGroup: 4, atomRank: 1)
!3312 = distinct !DILexicalBlock(scope: !3308, file: !30, line: 1080, column: 25)
!3313 = !DILocation(line: 1080, column: 31, scope: !3312, atomGroup: 3, atomRank: 1)
!3314 = !DILocation(line: 1080, column: 42, scope: !3312, atomGroup: 5, atomRank: 1)
!3315 = !DILocation(line: 1081, column: 5, scope: !3316)
!3316 = distinct !DILexicalBlock(scope: !697, file: !30, line: 1081, column: 5)
!3317 = !DILocation(line: 1081, column: 12, scope: !3316, atomGroup: 6, atomRank: 2)
!3318 = !DILocation(line: 1081, column: 12, scope: !3316, atomGroup: 6, atomRank: 1)
!3319 = !DILocation(line: 1082, column: 12, scope: !709)
!3320 = !DILocation(line: 1082, column: 11, scope: !709, atomGroup: 448, atomRank: 1)
!3321 = !DILocation(line: 1082, column: 2, scope: !697, atomGroup: 449, atomRank: 1)
!3322 = !DILocation(line: 1082, column: 45, scope: !708)
!3323 = !DILocation(line: 1082, column: 44, scope: !708, atomGroup: 446, atomRank: 1)
!3324 = !DILocation(line: 1082, column: 35, scope: !709, atomGroup: 447, atomRank: 1)
!3325 = !DILocation(line: 1084, column: 7, scope: !3326)
!3326 = distinct !DILexicalBlock(scope: !707, file: !30, line: 1084, column: 6)
!3327 = !DILocation(line: 1084, column: 7, scope: !3326, atomGroup: 14, atomRank: 2)
!3328 = !DILocation(line: 1084, column: 6, scope: !3326, atomGroup: 14, atomRank: 1)
!3329 = !DILocation(line: 1085, column: 6, scope: !3330)
!3330 = distinct !DILexicalBlock(scope: !707, file: !30, line: 1085, column: 6)
!3331 = !DILocation(line: 1085, column: 6, scope: !3330, atomGroup: 16, atomRank: 2)
!3332 = !DILocation(line: 1085, column: 6, scope: !3330, atomGroup: 16, atomRank: 1)
!3333 = !DILocation(line: 1085, column: 13, scope: !3330)
!3334 = !DILocation(line: 1085, column: 13, scope: !3330, atomGroup: 17, atomRank: 2)
!3335 = !DILocation(line: 1085, column: 13, scope: !3330, atomGroup: 17, atomRank: 1)
!3336 = !DILocation(line: 1085, column: 31, scope: !707)
!3337 = !DILocation(line: 1085, column: 31, scope: !707, atomGroup: 19, atomRank: 2)
!3338 = !DILocation(line: 1085, column: 31, scope: !707, atomGroup: 19, atomRank: 1)
!3339 = !DILocation(line: 1085, column: 36, scope: !707, atomGroup: 20, atomRank: 3)
!3340 = !DILocation(line: 0, scope: !707)
!3341 = !DILocation(line: 1085, column: 53, scope: !707, atomGroup: 21, atomRank: 3)
!3342 = !DILocation(line: 1085, column: 70, scope: !707, atomGroup: 22, atomRank: 3)
!3343 = !DILocation(line: 1085, column: 70, scope: !707, atomGroup: 22, atomRank: 2)
!3344 = !DILocation(line: 1086, column: 13, scope: !3345)
!3345 = distinct !DILexicalBlock(scope: !707, file: !30, line: 1086, column: 3)
!3346 = !DILocation(line: 1086, column: 12, scope: !3345, atomGroup: 450, atomRank: 2)
!3347 = !DILocation(line: 1086, column: 3, scope: !707, atomGroup: 451, atomRank: 1)
!3348 = !DILocation(line: 1086, column: 62, scope: !3349)
!3349 = distinct !DILexicalBlock(scope: !3345, file: !30, line: 1086, column: 45)
!3350 = !DILocation(line: 1086, column: 45, scope: !3349)
!3351 = !DILocation(line: 1086, column: 45, scope: !3349, atomGroup: 26, atomRank: 2)
!3352 = !DILocation(line: 1086, column: 45, scope: !3349, atomGroup: 26, atomRank: 1)
!3353 = !DILocation(line: 1086, column: 39, scope: !3345, atomGroup: 28, atomRank: 2)
!3354 = !DILocation(line: 1086, column: 12, scope: !3345, atomGroup: 24, atomRank: 2)
!3355 = !DILocation(line: 1086, column: 31, scope: !3345, atomGroup: 24, atomRank: 1)
!3356 = !DILocation(line: 1086, column: 3, scope: !707, atomGroup: 25, atomRank: 1)
!3357 = distinct !{!3357, !3358, !3359}
!3358 = !DILocation(line: 1086, column: 3, scope: !707)
!3359 = !DILocation(line: 1086, column: 87, scope: !707)
!3360 = !DILocation(line: 1087, column: 29, scope: !713, atomGroup: 30, atomRank: 2)
!3361 = !DILocation(line: 0, scope: !713)
!3362 = !DILocation(line: 1087, column: 79, scope: !713, atomGroup: 31, atomRank: 2)
!3363 = !DILocation(line: 1087, column: 129, scope: !713, atomGroup: 32, atomRank: 2)
!3364 = !DILocation(line: 1087, column: 179, scope: !713, atomGroup: 33, atomRank: 2)
!3365 = !DILocation(line: 1087, column: 235, scope: !713, atomGroup: 34, atomRank: 2)
!3366 = !DILocation(line: 1087, column: 353, scope: !713, atomGroup: 38, atomRank: 2)
!3367 = !DILocation(line: 1087, column: 353, scope: !713, atomGroup: 38, atomRank: 1)
!3368 = !DILocation(line: 1087, column: 364, scope: !713)
!3369 = !DILocation(line: 1087, column: 403, scope: !713)
!3370 = !DILocation(line: 1087, column: 398, scope: !713)
!3371 = !DILocation(line: 1087, column: 398, scope: !713, atomGroup: 39, atomRank: 2)
!3372 = !DILocation(line: 1087, column: 439, scope: !713, atomGroup: 41, atomRank: 2)
!3373 = !DILocation(line: 1087, column: 485, scope: !713, atomGroup: 42, atomRank: 2)
!3374 = !DILocation(line: 1087, column: 760, scope: !713, atomGroup: 46, atomRank: 2)
!3375 = !DILocation(line: 1087, column: 782, scope: !713)
!3376 = !DILocation(line: 1082, column: 65, scope: !708, atomGroup: 48, atomRank: 2)
!3377 = !DILocation(line: 1082, column: 44, scope: !708, atomGroup: 12, atomRank: 1)
!3378 = !DILocation(line: 1082, column: 35, scope: !709, atomGroup: 13, atomRank: 1)
!3379 = distinct !{!3379, !3380, !3381}
!3380 = !DILocation(line: 1082, column: 35, scope: !709)
!3381 = !DILocation(line: 1089, column: 2, scope: !709)
!3382 = !DILocation(line: 1082, column: 32, scope: !709, atomGroup: 49, atomRank: 2)
!3383 = !DILocation(line: 1082, column: 11, scope: !709, atomGroup: 9, atomRank: 1)
!3384 = !DILocation(line: 1082, column: 2, scope: !697, atomGroup: 10, atomRank: 1)
!3385 = distinct !{!3385, !3386, !3387}
!3386 = !DILocation(line: 1082, column: 2, scope: !697)
!3387 = !DILocation(line: 1089, column: 2, scope: !697)
!3388 = !DILocation(line: 1090, column: 1, scope: !697, atomGroup: 51, atomRank: 1)
!3389 = !DISubprogram(name: "BtlBodyHit_Update", scope: !30, file: !30, line: 119, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3390 = !DISubprogram(name: "BtlColl_Update", scope: !30, file: !30, line: 135, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3391 = !DISubprogram(name: "BtlColl_UpdateFrozen", scope: !30, file: !30, line: 136, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3392 = distinct !DISubprogram(name: "BtlChar_RaiseEvents", scope: !30, file: !30, line: 1123, type: !43, scopeLine: 1123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3393, keyInstructions: true)
!3393 = !{!3394, !3395, !3396, !3397, !3398, !3401}
!3394 = !DILocalVariable(name: "chr", arg: 1, scope: !3392, file: !30, line: 1123, type: !45)
!3395 = !DILocalVariable(name: "g", scope: !3392, file: !30, line: 1124, type: !284)
!3396 = !DILocalVariable(name: "lost", scope: !3392, file: !30, line: 1125, type: !10)
!3397 = !DILocalVariable(name: "tech", scope: !3392, file: !30, line: 1126, type: !10)
!3398 = !DILocalVariable(name: "res", scope: !3399, file: !30, line: 1338, type: !1110)
!3399 = distinct !DILexicalBlock(scope: !3400, file: !30, line: 1337, column: 35)
!3400 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1337, column: 9)
!3401 = !DILocalVariable(name: "opp", scope: !3399, file: !30, line: 1339, type: !10)
!3402 = !DILocation(line: 0, scope: !3392)
!3403 = !DILocation(line: 1124, column: 38, scope: !3392, atomGroup: 1, atomRank: 3)
!3404 = !DILocation(line: 1124, column: 38, scope: !3392, atomGroup: 1, atomRank: 2)
!3405 = !DILocation(line: 1125, column: 19, scope: !3392)
!3406 = !DILocation(line: 1125, column: 34, scope: !3392)
!3407 = !DILocation(line: 1125, column: 29, scope: !3392, atomGroup: 2, atomRank: 2)
!3408 = !DILocation(line: 1128, column: 14, scope: !3409, atomGroup: 3, atomRank: 2)
!3409 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1128, column: 9)
!3410 = !DILocation(line: 1128, column: 14, scope: !3409, atomGroup: 3, atomRank: 1)
!3411 = !DILocation(line: 1130, column: 21, scope: !3412, atomGroup: 4, atomRank: 2)
!3412 = distinct !DILexicalBlock(scope: !3409, file: !30, line: 1130, column: 16)
!3413 = !DILocation(line: 1130, column: 21, scope: !3412, atomGroup: 4, atomRank: 1)
!3414 = !DILocation(line: 1132, column: 21, scope: !3415, atomGroup: 5, atomRank: 2)
!3415 = distinct !DILexicalBlock(scope: !3412, file: !30, line: 1132, column: 16)
!3416 = !DILocation(line: 1132, column: 21, scope: !3415, atomGroup: 5, atomRank: 1)
!3417 = !DILocation(line: 1134, column: 21, scope: !3418, atomGroup: 6, atomRank: 2)
!3418 = distinct !DILexicalBlock(scope: !3415, file: !30, line: 1134, column: 16)
!3419 = !DILocation(line: 1134, column: 21, scope: !3418, atomGroup: 6, atomRank: 1)
!3420 = !DILocation(line: 1136, column: 21, scope: !3421, atomGroup: 7, atomRank: 2)
!3421 = distinct !DILexicalBlock(scope: !3418, file: !30, line: 1136, column: 16)
!3422 = !DILocation(line: 1136, column: 21, scope: !3421, atomGroup: 7, atomRank: 1)
!3423 = !DILocation(line: 1138, column: 21, scope: !3424, atomGroup: 8, atomRank: 2)
!3424 = distinct !DILexicalBlock(scope: !3421, file: !30, line: 1138, column: 16)
!3425 = !DILocation(line: 1138, column: 21, scope: !3424, atomGroup: 8, atomRank: 1)
!3426 = !DILocation(line: 1140, column: 21, scope: !3427, atomGroup: 9, atomRank: 2)
!3427 = distinct !DILexicalBlock(scope: !3424, file: !30, line: 1140, column: 16)
!3428 = !DILocation(line: 1140, column: 21, scope: !3427, atomGroup: 9, atomRank: 1)
!3429 = !DILocation(line: 0, scope: !3409)
!3430 = !DILocation(line: 1143, column: 12, scope: !3431)
!3431 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1143, column: 9)
!3432 = !DILocation(line: 1143, column: 21, scope: !3431)
!3433 = !DILocation(line: 1143, column: 15, scope: !3431, atomGroup: 10, atomRank: 2)
!3434 = !DILocation(line: 1143, column: 15, scope: !3431, atomGroup: 10, atomRank: 1)
!3435 = !DILocation(line: 1144, column: 29, scope: !3436)
!3436 = distinct !DILexicalBlock(scope: !3431, file: !30, line: 1143, column: 28)
!3437 = !DILocation(line: 1144, column: 9, scope: !3436)
!3438 = !DILocation(line: 1145, column: 5, scope: !3436)
!3439 = !DILocation(line: 1146, column: 12, scope: !3440)
!3440 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1146, column: 9)
!3441 = !DILocation(line: 1146, column: 24, scope: !3440)
!3442 = !DILocation(line: 1146, column: 18, scope: !3440, atomGroup: 11, atomRank: 2)
!3443 = !DILocation(line: 1146, column: 18, scope: !3440, atomGroup: 11, atomRank: 1)
!3444 = !DILocation(line: 1147, column: 29, scope: !3445)
!3445 = distinct !DILexicalBlock(scope: !3440, file: !30, line: 1146, column: 34)
!3446 = !DILocation(line: 1147, column: 9, scope: !3445)
!3447 = !DILocation(line: 1148, column: 5, scope: !3445)
!3448 = !DILocation(line: 1149, column: 9, scope: !3449)
!3449 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1149, column: 9)
!3450 = !DILocation(line: 1149, column: 9, scope: !3449, atomGroup: 12, atomRank: 2)
!3451 = !DILocation(line: 1149, column: 9, scope: !3449, atomGroup: 12, atomRank: 1)
!3452 = !DILocation(line: 1150, column: 29, scope: !3453)
!3453 = distinct !DILexicalBlock(scope: !3449, file: !30, line: 1149, column: 39)
!3454 = !DILocation(line: 1150, column: 9, scope: !3453)
!3455 = !DILocation(line: 1151, column: 5, scope: !3453)
!3456 = !DILocation(line: 1152, column: 42, scope: !3457)
!3457 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1152, column: 9)
!3458 = !DILocation(line: 1152, column: 9, scope: !3457)
!3459 = !DILocation(line: 1152, column: 9, scope: !3457, atomGroup: 13, atomRank: 2)
!3460 = !DILocation(line: 1152, column: 9, scope: !3457, atomGroup: 13, atomRank: 1)
!3461 = !DILocation(line: 1153, column: 17, scope: !3462, atomGroup: 14, atomRank: 2)
!3462 = distinct !DILexicalBlock(scope: !3457, file: !30, line: 1152, column: 50)
!3463 = !DILocation(line: 1153, column: 9, scope: !3462, atomGroup: 14, atomRank: 1)
!3464 = !DILocation(line: 0, scope: !3465)
!3465 = distinct !DILexicalBlock(scope: !3462, file: !30, line: 1153, column: 46)
!3466 = !DILocation(line: 1165, column: 38, scope: !3467)
!3467 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1165, column: 9)
!3468 = !DILocation(line: 1165, column: 9, scope: !3467)
!3469 = !DILocation(line: 1165, column: 9, scope: !3467, atomGroup: 18, atomRank: 2)
!3470 = !DILocation(line: 1165, column: 9, scope: !3467, atomGroup: 18, atomRank: 1)
!3471 = !DILocation(line: 1166, column: 17, scope: !3472, atomGroup: 19, atomRank: 2)
!3472 = distinct !DILexicalBlock(scope: !3467, file: !30, line: 1165, column: 46)
!3473 = !DILocation(line: 1166, column: 9, scope: !3472, atomGroup: 19, atomRank: 1)
!3474 = !DILocation(line: 1172, column: 13, scope: !3475, atomGroup: 21, atomRank: 1)
!3475 = distinct !DILexicalBlock(scope: !3472, file: !30, line: 1166, column: 46)
!3476 = !DILocation(line: 0, scope: !3475)
!3477 = !DILocation(line: 1175, column: 9, scope: !3478)
!3478 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1175, column: 9)
!3479 = !DILocation(line: 1175, column: 9, scope: !3478, atomGroup: 22, atomRank: 2)
!3480 = !DILocation(line: 1175, column: 9, scope: !3478, atomGroup: 22, atomRank: 1)
!3481 = !DILocation(line: 1176, column: 17, scope: !3482, atomGroup: 23, atomRank: 2)
!3482 = distinct !DILexicalBlock(scope: !3478, file: !30, line: 1175, column: 35)
!3483 = !DILocation(line: 1176, column: 9, scope: !3482, atomGroup: 23, atomRank: 1)
!3484 = !DILocation(line: 1187, column: 13, scope: !3485, atomGroup: 25, atomRank: 1)
!3485 = distinct !DILexicalBlock(scope: !3482, file: !30, line: 1176, column: 41)
!3486 = !DILocation(line: 1190, column: 13, scope: !3485, atomGroup: 26, atomRank: 1)
!3487 = !DILocation(line: 1193, column: 13, scope: !3485, atomGroup: 27, atomRank: 1)
!3488 = !DILocation(line: 1195, column: 22, scope: !3489)
!3489 = distinct !DILexicalBlock(scope: !3485, file: !30, line: 1195, column: 17)
!3490 = !DILocation(line: 1195, column: 29, scope: !3489, atomGroup: 28, atomRank: 2)
!3491 = !DILocation(line: 1195, column: 29, scope: !3489, atomGroup: 28, atomRank: 1)
!3492 = !DILocation(line: 1202, column: 13, scope: !3485, atomGroup: 30, atomRank: 1)
!3493 = !DILocation(line: 1205, column: 13, scope: !3485, atomGroup: 31, atomRank: 1)
!3494 = !DILocation(line: 0, scope: !3485)
!3495 = !DILocation(line: 1208, column: 9, scope: !3496)
!3496 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1208, column: 9)
!3497 = !DILocation(line: 1208, column: 9, scope: !3496, atomGroup: 32, atomRank: 2)
!3498 = !DILocation(line: 1208, column: 9, scope: !3496, atomGroup: 32, atomRank: 1)
!3499 = !DILocation(line: 1209, column: 16, scope: !3500, atomGroup: 33, atomRank: 2)
!3500 = distinct !DILexicalBlock(scope: !3496, file: !30, line: 1208, column: 42)
!3501 = !DILocation(line: 1210, column: 9, scope: !3500, atomGroup: 34, atomRank: 1)
!3502 = !DILocation(line: 1222, column: 33, scope: !3503)
!3503 = distinct !DILexicalBlock(scope: !3500, file: !30, line: 1210, column: 23)
!3504 = !DILocation(line: 1222, column: 13, scope: !3503)
!3505 = !DILocation(line: 1223, column: 13, scope: !3503, atomGroup: 35, atomRank: 1)
!3506 = !DILocation(line: 1229, column: 33, scope: !3503)
!3507 = !DILocation(line: 1229, column: 13, scope: !3503)
!3508 = !DILocation(line: 1230, column: 13, scope: !3503, atomGroup: 36, atomRank: 1)
!3509 = !DILocation(line: 1236, column: 33, scope: !3503)
!3510 = !DILocation(line: 1236, column: 13, scope: !3503)
!3511 = !DILocation(line: 1237, column: 13, scope: !3503)
!3512 = !DILocation(line: 1238, column: 22, scope: !3513)
!3513 = distinct !DILexicalBlock(scope: !3503, file: !30, line: 1238, column: 17)
!3514 = !DILocation(line: 1238, column: 29, scope: !3513, atomGroup: 37, atomRank: 2)
!3515 = !DILocation(line: 1238, column: 29, scope: !3513, atomGroup: 37, atomRank: 1)
!3516 = !DILocation(line: 1239, column: 17, scope: !3517)
!3517 = distinct !DILexicalBlock(scope: !3513, file: !30, line: 1238, column: 34)
!3518 = !DILocation(line: 1240, column: 13, scope: !3517)
!3519 = !DILocation(line: 1246, column: 33, scope: !3503)
!3520 = !DILocation(line: 1246, column: 13, scope: !3503)
!3521 = !DILocation(line: 1247, column: 13, scope: !3503)
!3522 = !DILocation(line: 1248, column: 22, scope: !3523)
!3523 = distinct !DILexicalBlock(scope: !3503, file: !30, line: 1248, column: 17)
!3524 = !DILocation(line: 1248, column: 29, scope: !3523, atomGroup: 39, atomRank: 2)
!3525 = !DILocation(line: 1248, column: 29, scope: !3523, atomGroup: 39, atomRank: 1)
!3526 = !DILocation(line: 1249, column: 17, scope: !3527)
!3527 = distinct !DILexicalBlock(scope: !3523, file: !30, line: 1248, column: 34)
!3528 = !DILocation(line: 1250, column: 13, scope: !3527)
!3529 = !DILocation(line: 1253, column: 33, scope: !3503)
!3530 = !DILocation(line: 1253, column: 13, scope: !3503)
!3531 = !DILocation(line: 1254, column: 13, scope: !3503, atomGroup: 41, atomRank: 1)
!3532 = !DILocation(line: 1258, column: 33, scope: !3503)
!3533 = !DILocation(line: 1258, column: 13, scope: !3503)
!3534 = !DILocation(line: 1259, column: 13, scope: !3503, atomGroup: 42, atomRank: 1)
!3535 = !DILocation(line: 1263, column: 33, scope: !3503)
!3536 = !DILocation(line: 1263, column: 13, scope: !3503)
!3537 = !DILocation(line: 1264, column: 13, scope: !3503, atomGroup: 43, atomRank: 1)
!3538 = !DILocation(line: 1266, column: 33, scope: !3503)
!3539 = !DILocation(line: 1266, column: 13, scope: !3503)
!3540 = !DILocation(line: 1267, column: 13, scope: !3503, atomGroup: 44, atomRank: 1)
!3541 = !DILocation(line: 1269, column: 33, scope: !3503)
!3542 = !DILocation(line: 1269, column: 13, scope: !3503)
!3543 = !DILocation(line: 1270, column: 13, scope: !3503)
!3544 = !DILocation(line: 1271, column: 13, scope: !3503, atomGroup: 45, atomRank: 1)
!3545 = !DILocation(line: 1284, column: 33, scope: !3503)
!3546 = !DILocation(line: 1284, column: 13, scope: !3503)
!3547 = !DILocation(line: 1285, column: 13, scope: !3503, atomGroup: 46, atomRank: 1)
!3548 = !DILocation(line: 1290, column: 13, scope: !3503)
!3549 = !DILocation(line: 1291, column: 13, scope: !3503, atomGroup: 47, atomRank: 1)
!3550 = !DILocation(line: 1293, column: 9, scope: !3500, atomGroup: 48, atomRank: 1)
!3551 = !DILocation(line: 1297, column: 33, scope: !3552)
!3552 = distinct !DILexicalBlock(scope: !3500, file: !30, line: 1293, column: 23)
!3553 = !DILocation(line: 1297, column: 13, scope: !3552)
!3554 = !DILocation(line: 1298, column: 13, scope: !3552, atomGroup: 49, atomRank: 1)
!3555 = !DILocation(line: 1302, column: 33, scope: !3552)
!3556 = !DILocation(line: 1302, column: 13, scope: !3552)
!3557 = !DILocation(line: 1303, column: 13, scope: !3552, atomGroup: 50, atomRank: 1)
!3558 = !DILocation(line: 1307, column: 33, scope: !3552)
!3559 = !DILocation(line: 1307, column: 13, scope: !3552)
!3560 = !DILocation(line: 1308, column: 13, scope: !3552, atomGroup: 51, atomRank: 1)
!3561 = !DILocation(line: 1312, column: 33, scope: !3552)
!3562 = !DILocation(line: 1312, column: 13, scope: !3552)
!3563 = !DILocation(line: 1313, column: 13, scope: !3552, atomGroup: 52, atomRank: 1)
!3564 = !DILocation(line: 1317, column: 33, scope: !3552)
!3565 = !DILocation(line: 1317, column: 13, scope: !3552)
!3566 = !DILocation(line: 1318, column: 13, scope: !3552, atomGroup: 53, atomRank: 1)
!3567 = !DILocation(line: 1321, column: 9, scope: !3568)
!3568 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1321, column: 9)
!3569 = !DILocation(line: 1321, column: 9, scope: !3568, atomGroup: 54, atomRank: 2)
!3570 = !DILocation(line: 1321, column: 9, scope: !3568, atomGroup: 54, atomRank: 1)
!3571 = !DILocation(line: 1322, column: 29, scope: !3572)
!3572 = distinct !DILexicalBlock(scope: !3568, file: !30, line: 1321, column: 38)
!3573 = !DILocation(line: 1322, column: 9, scope: !3572)
!3574 = !DILocation(line: 1323, column: 5, scope: !3572)
!3575 = !DILocation(line: 1324, column: 9, scope: !3576)
!3576 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1324, column: 9)
!3577 = !DILocation(line: 1324, column: 9, scope: !3576, atomGroup: 55, atomRank: 2)
!3578 = !DILocation(line: 1324, column: 9, scope: !3576, atomGroup: 55, atomRank: 1)
!3579 = !DILocation(line: 1325, column: 29, scope: !3580)
!3580 = distinct !DILexicalBlock(scope: !3576, file: !30, line: 1324, column: 42)
!3581 = !DILocation(line: 1325, column: 9, scope: !3580)
!3582 = !DILocation(line: 1326, column: 5, scope: !3580)
!3583 = !DILocation(line: 1327, column: 9, scope: !3584)
!3584 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1327, column: 9)
!3585 = !DILocation(line: 1327, column: 9, scope: !3584, atomGroup: 56, atomRank: 2)
!3586 = !DILocation(line: 1327, column: 9, scope: !3584, atomGroup: 56, atomRank: 1)
!3587 = !DILocation(line: 1328, column: 29, scope: !3588)
!3588 = distinct !DILexicalBlock(scope: !3584, file: !30, line: 1327, column: 38)
!3589 = !DILocation(line: 1328, column: 9, scope: !3588)
!3590 = !DILocation(line: 1329, column: 5, scope: !3588)
!3591 = !DILocation(line: 1330, column: 9, scope: !3592)
!3592 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1330, column: 9)
!3593 = !DILocation(line: 1330, column: 9, scope: !3592, atomGroup: 57, atomRank: 2)
!3594 = !DILocation(line: 1330, column: 9, scope: !3592, atomGroup: 57, atomRank: 1)
!3595 = !DILocation(line: 1331, column: 29, scope: !3596)
!3596 = distinct !DILexicalBlock(scope: !3592, file: !30, line: 1330, column: 38)
!3597 = !DILocation(line: 1331, column: 9, scope: !3596)
!3598 = !DILocation(line: 1332, column: 9, scope: !3596)
!3599 = !DILocation(line: 1333, column: 5, scope: !3596)
!3600 = !DILocation(line: 1334, column: 9, scope: !3601)
!3601 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1334, column: 9)
!3602 = !DILocation(line: 1334, column: 9, scope: !3601, atomGroup: 58, atomRank: 2)
!3603 = !DILocation(line: 1334, column: 9, scope: !3601, atomGroup: 58, atomRank: 1)
!3604 = !DILocation(line: 1335, column: 29, scope: !3605)
!3605 = distinct !DILexicalBlock(scope: !3601, file: !30, line: 1334, column: 38)
!3606 = !DILocation(line: 1335, column: 9, scope: !3605)
!3607 = !DILocation(line: 1336, column: 5, scope: !3605)
!3608 = !DILocation(line: 1337, column: 9, scope: !3400)
!3609 = !DILocation(line: 1337, column: 9, scope: !3400, atomGroup: 59, atomRank: 2)
!3610 = !DILocation(line: 1337, column: 9, scope: !3400, atomGroup: 59, atomRank: 1)
!3611 = !DILocation(line: 1338, column: 45, scope: !3399, atomGroup: 60, atomRank: 3)
!3612 = !DILocation(line: 1338, column: 45, scope: !3399, atomGroup: 60, atomRank: 2)
!3613 = !DILocation(line: 0, scope: !3399)
!3614 = !DILocation(line: 1339, column: 19, scope: !3399, atomGroup: 61, atomRank: 2)
!3615 = !DILocation(line: 1341, column: 18, scope: !3616)
!3616 = distinct !DILexicalBlock(scope: !3399, file: !30, line: 1341, column: 13)
!3617 = !DILocation(line: 1341, column: 13, scope: !3616)
!3618 = !DILocation(line: 1341, column: 36, scope: !3616)
!3619 = !DILocation(line: 1341, column: 29, scope: !3616, atomGroup: 62, atomRank: 2)
!3620 = !DILocation(line: 1341, column: 29, scope: !3616, atomGroup: 62, atomRank: 1)
!3621 = !DILocation(line: 1342, column: 29, scope: !3622, atomGroup: 63, atomRank: 1)
!3622 = distinct !DILexicalBlock(scope: !3616, file: !30, line: 1341, column: 44)
!3623 = !DILocation(line: 1343, column: 9, scope: !3622)
!3624 = !DILocation(line: 1344, column: 18, scope: !3625)
!3625 = distinct !DILexicalBlock(scope: !3399, file: !30, line: 1344, column: 13)
!3626 = !DILocation(line: 1344, column: 13, scope: !3625)
!3627 = !DILocation(line: 1344, column: 36, scope: !3625)
!3628 = !DILocation(line: 1344, column: 29, scope: !3625, atomGroup: 64, atomRank: 2)
!3629 = !DILocation(line: 1344, column: 29, scope: !3625, atomGroup: 64, atomRank: 1)
!3630 = !DILocation(line: 1345, column: 29, scope: !3631, atomGroup: 65, atomRank: 1)
!3631 = distinct !DILexicalBlock(scope: !3625, file: !30, line: 1344, column: 44)
!3632 = !DILocation(line: 1346, column: 9, scope: !3631)
!3633 = !DILocation(line: 1347, column: 34, scope: !3399)
!3634 = !DILocation(line: 1347, column: 68, scope: !3399, atomGroup: 66, atomRank: 2)
!3635 = !DILocation(line: 1347, column: 14, scope: !3399)
!3636 = !DILocation(line: 1347, column: 26, scope: !3399)
!3637 = !DILocation(line: 1347, column: 9, scope: !3399)
!3638 = !DILocation(line: 1347, column: 32, scope: !3399, atomGroup: 66, atomRank: 1)
!3639 = !DILocation(line: 1348, column: 13, scope: !3640)
!3640 = distinct !DILexicalBlock(scope: !3399, file: !30, line: 1348, column: 13)
!3641 = !DILocation(line: 1348, column: 44, scope: !3640)
!3642 = !DILocation(line: 1348, column: 51, scope: !3640, atomGroup: 67, atomRank: 2)
!3643 = !DILocation(line: 1348, column: 51, scope: !3640, atomGroup: 67, atomRank: 1)
!3644 = !DILocation(line: 1349, column: 50, scope: !3645)
!3645 = distinct !DILexicalBlock(scope: !3646, file: !30, line: 1349, column: 17)
!3646 = distinct !DILexicalBlock(scope: !3640, file: !30, line: 1348, column: 57)
!3647 = !DILocation(line: 1349, column: 38, scope: !3645)
!3648 = !DILocation(line: 1349, column: 17, scope: !3645)
!3649 = !DILocation(line: 1349, column: 74, scope: !3645, atomGroup: 68, atomRank: 2)
!3650 = !DILocation(line: 1349, column: 74, scope: !3645, atomGroup: 68, atomRank: 1)
!3651 = !DILocation(line: 1350, column: 37, scope: !3652)
!3652 = distinct !DILexicalBlock(scope: !3645, file: !30, line: 1349, column: 80)
!3653 = !DILocation(line: 1350, column: 17, scope: !3652)
!3654 = !DILocation(line: 1351, column: 13, scope: !3652)
!3655 = !DILocation(line: 1354, column: 9, scope: !3656)
!3656 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1354, column: 9)
!3657 = !DILocation(line: 1354, column: 9, scope: !3656, atomGroup: 69, atomRank: 2)
!3658 = !DILocation(line: 1354, column: 41, scope: !3656, atomGroup: 69, atomRank: 1)
!3659 = !DILocation(line: 1354, column: 64, scope: !3656)
!3660 = !DILocation(line: 1354, column: 44, scope: !3656)
!3661 = !DILocation(line: 1354, column: 44, scope: !3656, atomGroup: 70, atomRank: 2)
!3662 = !DILocation(line: 1354, column: 41, scope: !3656, atomGroup: 70, atomRank: 1)
!3663 = !DILocation(line: 1355, column: 29, scope: !3664)
!3664 = distinct !DILexicalBlock(scope: !3656, file: !30, line: 1354, column: 71)
!3665 = !DILocation(line: 1355, column: 9, scope: !3664)
!3666 = !DILocation(line: 1356, column: 5, scope: !3664)
!3667 = !DILocation(line: 1357, column: 9, scope: !3668)
!3668 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1357, column: 9)
!3669 = !DILocation(line: 1357, column: 9, scope: !3668, atomGroup: 71, atomRank: 2)
!3670 = !DILocation(line: 1357, column: 9, scope: !3668, atomGroup: 71, atomRank: 1)
!3671 = !DILocation(line: 1358, column: 29, scope: !3672)
!3672 = distinct !DILexicalBlock(scope: !3668, file: !30, line: 1357, column: 35)
!3673 = !DILocation(line: 1358, column: 9, scope: !3672)
!3674 = !DILocation(line: 1359, column: 5, scope: !3672)
!3675 = !DILocation(line: 1360, column: 9, scope: !3676)
!3676 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1360, column: 9)
!3677 = !DILocation(line: 1360, column: 9, scope: !3676, atomGroup: 72, atomRank: 2)
!3678 = !DILocation(line: 1360, column: 9, scope: !3676, atomGroup: 72, atomRank: 1)
!3679 = !DILocation(line: 1361, column: 9, scope: !3680)
!3680 = distinct !DILexicalBlock(scope: !3676, file: !30, line: 1360, column: 42)
!3681 = !DILocation(line: 1362, column: 5, scope: !3680)
!3682 = !DILocation(line: 1363, column: 9, scope: !3683)
!3683 = distinct !DILexicalBlock(scope: !3392, file: !30, line: 1363, column: 9)
!3684 = !DILocation(line: 1363, column: 9, scope: !3683, atomGroup: 73, atomRank: 2)
!3685 = !DILocation(line: 1363, column: 9, scope: !3683, atomGroup: 73, atomRank: 1)
!3686 = !DILocation(line: 1364, column: 9, scope: !3687)
!3687 = distinct !DILexicalBlock(scope: !3683, file: !30, line: 1363, column: 42)
!3688 = !DILocation(line: 1365, column: 5, scope: !3687)
!3689 = !DILocation(line: 1366, column: 1, scope: !3392, atomGroup: 74, atomRank: 1)
!3690 = !DISubprogram(name: "BtlEvent_Raise", scope: !822, file: !822, line: 112, type: !3691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3691 = !DISubroutineType(types: !3692)
!3692 = !{null, !10, !10}
!3693 = !DISubprogram(name: "BtlChar_IsFlagRaised", scope: !30, file: !30, line: 197, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3694 = !DISubprogram(name: "BtlCharApi_EnteredTechnique", scope: !30, file: !30, line: 221, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3695 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !30, file: !30, line: 220, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3696 = !DISubprogram(name: "BtlCharApi_IsSkillStart", scope: !30, file: !30, line: 222, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3697 = !DISubprogram(name: "BtlAtk_GetId", scope: !640, file: !640, line: 3, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3698 = !DISubprogram(name: "BtlChar_SetFrameBits", scope: !30, file: !30, line: 201, type: !3699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3699 = !DISubroutineType(types: !3700)
!3700 = !{null, !45, !60}
!3701 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !30, file: !30, line: 202, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3702 = !DISubprogram(name: "BtlMember_GetTeamHealthRatio", scope: !30, file: !30, line: 149, type: !2399, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3703 = !DISubprogram(name: "BtlMember_CountAlive", scope: !30, file: !30, line: 144, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3704 = !DISubprogram(name: "BtlInput_IsPressed", scope: !30, file: !30, line: 115, type: !3705, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3705 = !DISubroutineType(types: !3706)
!3706 = !{!10, !45, !6}
!3707 = !DISubprogram(name: "BtlCtrl_CanAct", scope: !30, file: !30, line: 116, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3708 = distinct !DISubprogram(name: "BtlChars_CheckRoundReset", scope: !30, file: !30, line: 1369, type: !402, scopeLine: 1369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3709, keyInstructions: true)
!3709 = !{!3710, !3711, !3712}
!3710 = !DILocalVariable(name: "i", scope: !3708, file: !30, line: 1370, type: !10)
!3711 = !DILocalVariable(name: "any", scope: !3708, file: !30, line: 1371, type: !10)
!3712 = !DILocalVariable(name: "__r2l65", scope: !3713, file: !30, line: 1374, type: !45)
!3713 = distinct !DILexicalBlock(scope: !3714, file: !30, line: 1374, column: 14)
!3714 = distinct !DILexicalBlock(scope: !3715, file: !30, line: 1374, column: 13)
!3715 = distinct !DILexicalBlock(scope: !3716, file: !30, line: 1373, column: 46)
!3716 = distinct !DILexicalBlock(scope: !3708, file: !30, line: 1373, column: 5)
!3717 = !DILocation(line: 0, scope: !3708)
!3718 = !DILocation(line: 1373, column: 21, scope: !3716)
!3719 = !DILocation(line: 1373, column: 19, scope: !3716, atomGroup: 456, atomRank: 1)
!3720 = !DILocation(line: 1373, column: 5, scope: !3708, atomGroup: 457, atomRank: 1)
!3721 = !DILocation(line: 1373, column: 42, scope: !3716, atomGroup: 9, atomRank: 2)
!3722 = !DILocation(line: 1373, column: 19, scope: !3716, atomGroup: 3, atomRank: 1)
!3723 = !DILocation(line: 1373, column: 5, scope: !3708, atomGroup: 4, atomRank: 1)
!3724 = distinct !{!3724, !3725, !3726}
!3725 = !DILocation(line: 1373, column: 5, scope: !3708)
!3726 = !DILocation(line: 1378, column: 5, scope: !3708)
!3727 = !DILocation(line: 1374, column: 39, scope: !3713, atomGroup: 5, atomRank: 2)
!3728 = !DILocation(line: 0, scope: !3713)
!3729 = !DILocation(line: 1374, column: 56, scope: !3713)
!3730 = !DILocation(line: 1374, column: 13, scope: !3714, atomGroup: 6, atomRank: 2)
!3731 = !DILocation(line: 1374, column: 13, scope: !3714, atomGroup: 6, atomRank: 1)
!3732 = !DILocation(line: 1380, column: 25, scope: !3733)
!3733 = distinct !DILexicalBlock(scope: !3734, file: !30, line: 1380, column: 9)
!3734 = distinct !DILexicalBlock(scope: !3735, file: !30, line: 1379, column: 14)
!3735 = distinct !DILexicalBlock(scope: !3708, file: !30, line: 1379, column: 9)
!3736 = !DILocation(line: 1380, column: 23, scope: !3733, atomGroup: 458, atomRank: 1)
!3737 = !DILocation(line: 1380, column: 9, scope: !3734, atomGroup: 459, atomRank: 1)
!3738 = !DILocation(line: 1381, column: 32, scope: !3739)
!3739 = distinct !DILexicalBlock(scope: !3733, file: !30, line: 1380, column: 50)
!3740 = !DILocation(line: 1381, column: 13, scope: !3739)
!3741 = !DILocation(line: 1380, column: 46, scope: !3733, atomGroup: 15, atomRank: 2)
!3742 = !DILocation(line: 1380, column: 23, scope: !3733, atomGroup: 13, atomRank: 1)
!3743 = !DILocation(line: 1380, column: 9, scope: !3734, atomGroup: 14, atomRank: 1)
!3744 = distinct !{!3744, !3745, !3746}
!3745 = !DILocation(line: 1380, column: 9, scope: !3734)
!3746 = !DILocation(line: 1382, column: 9, scope: !3734)
!3747 = !DILocation(line: 1383, column: 9, scope: !3734)
!3748 = !DILocation(line: 1384, column: 5, scope: !3734)
!3749 = !DILocation(line: 1385, column: 1, scope: !3708, atomGroup: 17, atomRank: 1)
!3750 = !DISubprogram(name: "BtlScene_Reset", scope: !3751, file: !3751, line: 133, type: !3752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3751 = !DIFile(filename: "include/battle/btl_scene.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!3752 = !DISubroutineType(types: !3753)
!3753 = !{null, !10}
!3754 = distinct !DISubprogram(name: "BtlChar_ApplyBonusRequests", scope: !30, file: !30, line: 1388, type: !43, scopeLine: 1388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3755, keyInstructions: true)
!3755 = !{!3756, !3757}
!3756 = !DILocalVariable(name: "chr", arg: 1, scope: !3754, file: !30, line: 1388, type: !45)
!3757 = !DILocalVariable(name: "i", scope: !3754, file: !30, line: 1389, type: !10)
!3758 = !DILocation(line: 0, scope: !3754)
!3759 = !DILocation(line: 1391, column: 5, scope: !3754, atomGroup: 461, atomRank: 1)
!3760 = !DILocation(line: 1392, column: 13, scope: !3761)
!3761 = distinct !DILexicalBlock(scope: !3762, file: !30, line: 1392, column: 13)
!3762 = distinct !DILexicalBlock(scope: !3763, file: !30, line: 1391, column: 29)
!3763 = distinct !DILexicalBlock(scope: !3754, file: !30, line: 1391, column: 5)
!3764 = !DILocation(line: 1392, column: 13, scope: !3761, atomGroup: 4, atomRank: 2)
!3765 = !DILocation(line: 1392, column: 13, scope: !3761, atomGroup: 4, atomRank: 1)
!3766 = !DILocation(line: 0, scope: !842, inlinedAt: !3767)
!3767 = distinct !DILocation(line: 1393, column: 13, scope: !3768)
!3768 = distinct !DILexicalBlock(scope: !3761, file: !30, line: 1392, column: 47)
!3769 = !DILocation(line: 279, column: 42, scope: !842, inlinedAt: !3767, atomGroup: 1, atomRank: 3)
!3770 = !DILocation(line: 279, column: 41, scope: !842, inlinedAt: !3767, atomGroup: 1, atomRank: 2)
!3771 = !DILocation(line: 280, column: 67, scope: !842, inlinedAt: !3767)
!3772 = !DILocation(line: 280, column: 41, scope: !842, inlinedAt: !3767, atomGroup: 2, atomRank: 3)
!3773 = !DILocation(line: 280, column: 41, scope: !842, inlinedAt: !3767, atomGroup: 2, atomRank: 2)
!3774 = !DILocation(line: 282, column: 21, scope: !842, inlinedAt: !3767)
!3775 = !DILocation(line: 282, column: 21, scope: !842, inlinedAt: !3767, atomGroup: 3, atomRank: 2)
!3776 = !DILocation(line: 282, column: 10, scope: !842, inlinedAt: !3767)
!3777 = !DILocation(line: 282, column: 19, scope: !842, inlinedAt: !3767, atomGroup: 3, atomRank: 1)
!3778 = !DILocation(line: 283, column: 21, scope: !842, inlinedAt: !3767)
!3779 = !DILocation(line: 283, column: 21, scope: !842, inlinedAt: !3767, atomGroup: 4, atomRank: 2)
!3780 = !DILocation(line: 283, column: 5, scope: !842, inlinedAt: !3767)
!3781 = !DILocation(line: 283, column: 19, scope: !842, inlinedAt: !3767, atomGroup: 4, atomRank: 1)
!3782 = !DILocation(line: 284, column: 21, scope: !842, inlinedAt: !3767)
!3783 = !DILocation(line: 284, column: 21, scope: !842, inlinedAt: !3767, atomGroup: 5, atomRank: 2)
!3784 = !DILocation(line: 284, column: 5, scope: !842, inlinedAt: !3767)
!3785 = !DILocation(line: 284, column: 19, scope: !842, inlinedAt: !3767, atomGroup: 5, atomRank: 1)
!3786 = !DILocation(line: 285, column: 21, scope: !842, inlinedAt: !3767)
!3787 = !DILocation(line: 285, column: 21, scope: !842, inlinedAt: !3767, atomGroup: 6, atomRank: 2)
!3788 = !DILocation(line: 285, column: 5, scope: !842, inlinedAt: !3767)
!3789 = !DILocation(line: 285, column: 19, scope: !842, inlinedAt: !3767, atomGroup: 6, atomRank: 1)
!3790 = !DILocation(line: 286, column: 21, scope: !842, inlinedAt: !3767)
!3791 = !DILocation(line: 286, column: 21, scope: !842, inlinedAt: !3767, atomGroup: 7, atomRank: 2)
!3792 = !DILocation(line: 286, column: 5, scope: !842, inlinedAt: !3767)
!3793 = !DILocation(line: 286, column: 19, scope: !842, inlinedAt: !3767, atomGroup: 7, atomRank: 1)
!3794 = !DILocation(line: 287, column: 21, scope: !842, inlinedAt: !3767)
!3795 = !DILocation(line: 287, column: 21, scope: !842, inlinedAt: !3767, atomGroup: 8, atomRank: 2)
!3796 = !DILocation(line: 287, column: 5, scope: !842, inlinedAt: !3767)
!3797 = !DILocation(line: 287, column: 19, scope: !842, inlinedAt: !3767, atomGroup: 8, atomRank: 1)
!3798 = !DILocation(line: 288, column: 21, scope: !842, inlinedAt: !3767)
!3799 = !DILocation(line: 288, column: 21, scope: !842, inlinedAt: !3767, atomGroup: 9, atomRank: 2)
!3800 = !DILocation(line: 288, column: 5, scope: !842, inlinedAt: !3767)
!3801 = !DILocation(line: 288, column: 19, scope: !842, inlinedAt: !3767, atomGroup: 9, atomRank: 1)
!3802 = !DILocation(line: 1394, column: 13, scope: !3768)
!3803 = !DILocation(line: 1395, column: 9, scope: !3768)
!3804 = !DILocation(line: 1391, column: 25, scope: !3763, atomGroup: 5, atomRank: 2)
!3805 = !DILocation(line: 1391, column: 19, scope: !3763, atomGroup: 2, atomRank: 1)
!3806 = !DILocation(line: 1391, column: 5, scope: !3754, atomGroup: 3, atomRank: 1)
!3807 = distinct !{!3807, !3808, !3809}
!3808 = !DILocation(line: 1391, column: 5, scope: !3754)
!3809 = !DILocation(line: 1396, column: 5, scope: !3754)
!3810 = !DILocation(line: 1397, column: 1, scope: !3754, atomGroup: 7, atomRank: 1)
!3811 = distinct !DISubprogram(name: "BtlChar_ApplyAbilityRequests", scope: !30, file: !30, line: 1400, type: !43, scopeLine: 1400, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3812, keyInstructions: true)
!3812 = !{!3813, !3814}
!3813 = !DILocalVariable(name: "chr", arg: 1, scope: !3811, file: !30, line: 1400, type: !45)
!3814 = !DILocalVariable(name: "i", scope: !3811, file: !30, line: 1401, type: !10)
!3815 = !DILocation(line: 0, scope: !3811)
!3816 = !DILocation(line: 1404, column: 13, scope: !3817)
!3817 = distinct !DILexicalBlock(scope: !3818, file: !30, line: 1404, column: 13)
!3818 = distinct !DILexicalBlock(scope: !3819, file: !30, line: 1403, column: 29)
!3819 = distinct !DILexicalBlock(scope: !3811, file: !30, line: 1403, column: 5)
!3820 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 4, atomRank: 2)
!3821 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 4, atomRank: 1)
!3822 = !DILocation(line: 0, scope: !966, inlinedAt: !3823)
!3823 = distinct !DILocation(line: 1405, column: 13, scope: !3824)
!3824 = distinct !DILexicalBlock(scope: !3817, file: !30, line: 1404, column: 47)
!3825 = !DILocation(line: 302, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 1, atomRank: 2)
!3826 = !DILocation(line: 303, column: 67, scope: !966, inlinedAt: !3823)
!3827 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 2, atomRank: 3)
!3828 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 2, atomRank: 2)
!3829 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 6, atomRank: 2)
!3830 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 6, atomRank: 1)
!3831 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823)
!3832 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 151, atomRank: 2)
!3833 = !DILocation(line: 307, column: 9, scope: !982, inlinedAt: !3823)
!3834 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 151, atomRank: 1)
!3835 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 155, atomRank: 2)
!3836 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 155, atomRank: 1)
!3837 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 159, atomRank: 2)
!3838 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 159, atomRank: 1)
!3839 = !DILocation(line: 1406, column: 13, scope: !3824)
!3840 = !DILocation(line: 1407, column: 9, scope: !3824)
!3841 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 464, atomRank: 2)
!3842 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 464, atomRank: 1)
!3843 = !DILocation(line: 302, column: 42, scope: !966, inlinedAt: !3823, atomGroup: 465, atomRank: 3)
!3844 = !DILocation(line: 302, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 465, atomRank: 2)
!3845 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 466, atomRank: 3)
!3846 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 466, atomRank: 2)
!3847 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 467, atomRank: 2)
!3848 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 467, atomRank: 1)
!3849 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 468, atomRank: 2)
!3850 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 468, atomRank: 1)
!3851 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 469, atomRank: 2)
!3852 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 469, atomRank: 1)
!3853 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 470, atomRank: 2)
!3854 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 470, atomRank: 1)
!3855 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 474, atomRank: 2)
!3856 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 474, atomRank: 1)
!3857 = !DILocation(line: 302, column: 42, scope: !966, inlinedAt: !3823, atomGroup: 475, atomRank: 3)
!3858 = !DILocation(line: 302, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 475, atomRank: 2)
!3859 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 476, atomRank: 3)
!3860 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 476, atomRank: 2)
!3861 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 477, atomRank: 2)
!3862 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 477, atomRank: 1)
!3863 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 478, atomRank: 2)
!3864 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 478, atomRank: 1)
!3865 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 479, atomRank: 2)
!3866 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 479, atomRank: 1)
!3867 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 480, atomRank: 2)
!3868 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 480, atomRank: 1)
!3869 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 484, atomRank: 2)
!3870 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 484, atomRank: 1)
!3871 = !DILocation(line: 302, column: 42, scope: !966, inlinedAt: !3823, atomGroup: 485, atomRank: 3)
!3872 = !DILocation(line: 302, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 485, atomRank: 2)
!3873 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 486, atomRank: 3)
!3874 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 486, atomRank: 2)
!3875 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 487, atomRank: 2)
!3876 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 487, atomRank: 1)
!3877 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 488, atomRank: 2)
!3878 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 488, atomRank: 1)
!3879 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 489, atomRank: 2)
!3880 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 489, atomRank: 1)
!3881 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 490, atomRank: 2)
!3882 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 490, atomRank: 1)
!3883 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 494, atomRank: 2)
!3884 = !DILocation(line: 1404, column: 13, scope: !3817, atomGroup: 494, atomRank: 1)
!3885 = !DILocation(line: 302, column: 42, scope: !966, inlinedAt: !3823, atomGroup: 495, atomRank: 3)
!3886 = !DILocation(line: 302, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 495, atomRank: 2)
!3887 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 496, atomRank: 3)
!3888 = !DILocation(line: 303, column: 41, scope: !966, inlinedAt: !3823, atomGroup: 496, atomRank: 2)
!3889 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 497, atomRank: 2)
!3890 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 497, atomRank: 1)
!3891 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 498, atomRank: 2)
!3892 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 498, atomRank: 1)
!3893 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 499, atomRank: 2)
!3894 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 499, atomRank: 1)
!3895 = !DILocation(line: 307, column: 27, scope: !982, inlinedAt: !3823, atomGroup: 500, atomRank: 2)
!3896 = !DILocation(line: 307, column: 25, scope: !982, inlinedAt: !3823, atomGroup: 500, atomRank: 1)
!3897 = !DILocation(line: 1409, column: 1, scope: !3811, atomGroup: 7, atomRank: 1)
!3898 = distinct !DISubprogram(name: "BtlChar_SampleInput", scope: !30, file: !30, line: 1412, type: !43, scopeLine: 1412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3899, keyInstructions: true)
!3899 = !{!3900}
!3900 = !DILocalVariable(name: "chr", arg: 1, scope: !3898, file: !30, line: 1412, type: !45)
!3901 = !DILocation(line: 0, scope: !3898)
!3902 = !DILocation(line: 1413, column: 10, scope: !3903)
!3903 = distinct !DILexicalBlock(scope: !3898, file: !30, line: 1413, column: 9)
!3904 = !DILocation(line: 1413, column: 10, scope: !3903, atomGroup: 1, atomRank: 2)
!3905 = !DILocation(line: 1413, column: 9, scope: !3903, atomGroup: 1, atomRank: 1)
!3906 = !DILocation(line: 1414, column: 9, scope: !3907)
!3907 = distinct !DILexicalBlock(scope: !3903, file: !30, line: 1413, column: 33)
!3908 = !DILocation(line: 1415, column: 9, scope: !3907)
!3909 = !DILocation(line: 1416, column: 5, scope: !3907)
!3910 = !DILocation(line: 1417, column: 1, scope: !3898, atomGroup: 2, atomRank: 1)
!3911 = !DISubprogram(name: "BtlInput_Sample", scope: !30, file: !30, line: 112, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3912 = distinct !DISubprogram(name: "BtlChar_BeginFrame", scope: !30, file: !30, line: 1420, type: !43, scopeLine: 1420, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3913, keyInstructions: true)
!3913 = !{!3914}
!3914 = !DILocalVariable(name: "chr", arg: 1, scope: !3912, file: !30, line: 1420, type: !45)
!3915 = !DILocation(line: 0, scope: !3912)
!3916 = !DILocation(line: 1421, column: 9, scope: !3917)
!3917 = distinct !DILexicalBlock(scope: !3912, file: !30, line: 1421, column: 9)
!3918 = !DILocation(line: 1421, column: 9, scope: !3917, atomGroup: 1, atomRank: 2)
!3919 = !DILocation(line: 1421, column: 9, scope: !3917, atomGroup: 1, atomRank: 1)
!3920 = !DILocation(line: 1422, column: 9, scope: !3921)
!3921 = distinct !DILexicalBlock(scope: !3917, file: !30, line: 1421, column: 32)
!3922 = !DILocation(line: 1423, column: 9, scope: !3921, atomGroup: 2, atomRank: 1)
!3923 = !DILocation(line: 1425, column: 5, scope: !3912)
!3924 = !DILocation(line: 1426, column: 10, scope: !3912)
!3925 = !DILocation(line: 1426, column: 26, scope: !3912)
!3926 = !DILocation(line: 1426, column: 26, scope: !3912, atomGroup: 3, atomRank: 1)
!3927 = !DILocation(line: 1427, column: 5, scope: !3912)
!3928 = !DILocation(line: 1428, column: 5, scope: !3912)
!3929 = !DILocation(line: 1428, column: 26, scope: !3912)
!3930 = !DILocation(line: 1428, column: 32, scope: !3912, atomGroup: 4, atomRank: 1)
!3931 = !DILocation(line: 1429, column: 5, scope: !3912)
!3932 = !DILocation(line: 1429, column: 26, scope: !3912)
!3933 = !DILocation(line: 1429, column: 32, scope: !3912, atomGroup: 5, atomRank: 1)
!3934 = !DILocation(line: 1430, column: 5, scope: !3912)
!3935 = !DILocation(line: 1431, column: 28, scope: !3912)
!3936 = !DILocation(line: 1431, column: 28, scope: !3912, atomGroup: 6, atomRank: 2)
!3937 = !DILocation(line: 1431, column: 10, scope: !3912)
!3938 = !DILocation(line: 1431, column: 21, scope: !3912, atomGroup: 6, atomRank: 1)
!3939 = !DILocation(line: 1432, column: 25, scope: !3912)
!3940 = !DILocation(line: 1432, column: 25, scope: !3912, atomGroup: 7, atomRank: 2)
!3941 = !DILocation(line: 1432, column: 10, scope: !3912)
!3942 = !DILocation(line: 1432, column: 18, scope: !3912, atomGroup: 7, atomRank: 1)
!3943 = !DILocation(line: 1433, column: 25, scope: !3912)
!3944 = !DILocation(line: 1433, column: 25, scope: !3912, atomGroup: 8, atomRank: 2)
!3945 = !DILocation(line: 1433, column: 10, scope: !3912)
!3946 = !DILocation(line: 1433, column: 18, scope: !3912, atomGroup: 8, atomRank: 1)
!3947 = !DILocation(line: 1434, column: 5, scope: !3912)
!3948 = !DILocation(line: 1435, column: 5, scope: !3912)
!3949 = !DILocation(line: 1436, column: 10, scope: !3912)
!3950 = !DILocation(line: 1436, column: 17, scope: !3912, atomGroup: 9, atomRank: 1)
!3951 = !DILocation(line: 1437, column: 10, scope: !3912)
!3952 = !DILocation(line: 1437, column: 17, scope: !3912, atomGroup: 10, atomRank: 1)
!3953 = !DILocation(line: 1438, column: 5, scope: !3912)
!3954 = !DILocation(line: 1439, column: 5, scope: !3912)
!3955 = !DILocation(line: 1440, column: 5, scope: !3912)
!3956 = !DILocation(line: 1441, column: 10, scope: !3912)
!3957 = !DILocation(line: 1441, column: 26, scope: !3912)
!3958 = !DILocation(line: 1441, column: 26, scope: !3912, atomGroup: 11, atomRank: 1)
!3959 = !DILocation(line: 1442, column: 5, scope: !3912)
!3960 = !DILocation(line: 1443, column: 9, scope: !3961)
!3961 = distinct !DILexicalBlock(scope: !3912, file: !30, line: 1443, column: 9)
!3962 = !DILocation(line: 1443, column: 9, scope: !3961, atomGroup: 12, atomRank: 2)
!3963 = !DILocation(line: 1443, column: 9, scope: !3961, atomGroup: 12, atomRank: 1)
!3964 = !DILocation(line: 1444, column: 23, scope: !3965, atomGroup: 13, atomRank: 2)
!3965 = distinct !DILexicalBlock(scope: !3961, file: !30, line: 1443, column: 35)
!3966 = !DILocation(line: 1444, column: 14, scope: !3965)
!3967 = !DILocation(line: 1444, column: 21, scope: !3965, atomGroup: 13, atomRank: 1)
!3968 = !DILocation(line: 1445, column: 23, scope: !3965, atomGroup: 14, atomRank: 2)
!3969 = !DILocation(line: 1446, column: 5, scope: !3965)
!3970 = !DILocation(line: 1447, column: 14, scope: !3971)
!3971 = distinct !DILexicalBlock(scope: !3961, file: !30, line: 1446, column: 12)
!3972 = !DILocation(line: 1447, column: 21, scope: !3971, atomGroup: 15, atomRank: 1)
!3973 = !DILocation(line: 0, scope: !3961)
!3974 = !DILocation(line: 1450, column: 9, scope: !3975)
!3975 = distinct !DILexicalBlock(scope: !3912, file: !30, line: 1450, column: 9)
!3976 = !DILocation(line: 1450, column: 9, scope: !3975, atomGroup: 17, atomRank: 2)
!3977 = !DILocation(line: 1450, column: 9, scope: !3975, atomGroup: 17, atomRank: 1)
!3978 = !DILocation(line: 1452, column: 16, scope: !3979)
!3979 = distinct !DILexicalBlock(scope: !3975, file: !30, line: 1452, column: 16)
!3980 = !DILocation(line: 1452, column: 16, scope: !3979, atomGroup: 19, atomRank: 2)
!3981 = !DILocation(line: 1452, column: 16, scope: !3979, atomGroup: 19, atomRank: 1)
!3982 = !DILocation(line: 0, scope: !3975)
!3983 = !DILocation(line: 1455, column: 9, scope: !3984)
!3984 = distinct !DILexicalBlock(scope: !3912, file: !30, line: 1455, column: 9)
!3985 = !DILocation(line: 1455, column: 9, scope: !3984, atomGroup: 21, atomRank: 2)
!3986 = !DILocation(line: 1455, column: 9, scope: !3984, atomGroup: 21, atomRank: 1)
!3987 = !DILocation(line: 1457, column: 16, scope: !3988)
!3988 = distinct !DILexicalBlock(scope: !3984, file: !30, line: 1457, column: 16)
!3989 = !DILocation(line: 1457, column: 16, scope: !3988, atomGroup: 23, atomRank: 2)
!3990 = !DILocation(line: 1457, column: 16, scope: !3988, atomGroup: 23, atomRank: 1)
!3991 = !DILocation(line: 0, scope: !3984)
!3992 = !DILocation(line: 1460, column: 10, scope: !3912)
!3993 = !DILocation(line: 1460, column: 20, scope: !3912, atomGroup: 25, atomRank: 1)
!3994 = !DILocation(line: 1461, column: 10, scope: !3912)
!3995 = !DILocation(line: 1461, column: 18, scope: !3912, atomGroup: 26, atomRank: 1)
!3996 = !DILocation(line: 1462, column: 10, scope: !3912)
!3997 = !DILocation(line: 1462, column: 18, scope: !3912, atomGroup: 27, atomRank: 1)
!3998 = !DILocation(line: 1463, column: 5, scope: !3912)
!3999 = !DILocation(line: 0, scope: !3754, inlinedAt: !4000)
!4000 = distinct !DILocation(line: 1464, column: 5, scope: !3912)
!4001 = !DILocation(line: 1391, column: 5, scope: !3754, inlinedAt: !4000, atomGroup: 461, atomRank: 1)
!4002 = !DILocation(line: 1392, column: 13, scope: !3761, inlinedAt: !4000)
!4003 = !DILocation(line: 1392, column: 13, scope: !3761, inlinedAt: !4000, atomGroup: 4, atomRank: 2)
!4004 = !DILocation(line: 1392, column: 13, scope: !3761, inlinedAt: !4000, atomGroup: 4, atomRank: 1)
!4005 = !DILocation(line: 0, scope: !842, inlinedAt: !4006)
!4006 = distinct !DILocation(line: 1393, column: 13, scope: !3768, inlinedAt: !4000)
!4007 = !DILocation(line: 279, column: 42, scope: !842, inlinedAt: !4006, atomGroup: 1, atomRank: 3)
!4008 = !DILocation(line: 279, column: 41, scope: !842, inlinedAt: !4006, atomGroup: 1, atomRank: 2)
!4009 = !DILocation(line: 280, column: 67, scope: !842, inlinedAt: !4006)
!4010 = !DILocation(line: 280, column: 41, scope: !842, inlinedAt: !4006, atomGroup: 2, atomRank: 3)
!4011 = !DILocation(line: 280, column: 41, scope: !842, inlinedAt: !4006, atomGroup: 2, atomRank: 2)
!4012 = !DILocation(line: 282, column: 21, scope: !842, inlinedAt: !4006)
!4013 = !DILocation(line: 282, column: 21, scope: !842, inlinedAt: !4006, atomGroup: 3, atomRank: 2)
!4014 = !DILocation(line: 282, column: 10, scope: !842, inlinedAt: !4006)
!4015 = !DILocation(line: 282, column: 19, scope: !842, inlinedAt: !4006, atomGroup: 3, atomRank: 1)
!4016 = !DILocation(line: 283, column: 21, scope: !842, inlinedAt: !4006)
!4017 = !DILocation(line: 283, column: 21, scope: !842, inlinedAt: !4006, atomGroup: 4, atomRank: 2)
!4018 = !DILocation(line: 283, column: 5, scope: !842, inlinedAt: !4006)
!4019 = !DILocation(line: 283, column: 19, scope: !842, inlinedAt: !4006, atomGroup: 4, atomRank: 1)
!4020 = !DILocation(line: 284, column: 21, scope: !842, inlinedAt: !4006)
!4021 = !DILocation(line: 284, column: 21, scope: !842, inlinedAt: !4006, atomGroup: 5, atomRank: 2)
!4022 = !DILocation(line: 284, column: 5, scope: !842, inlinedAt: !4006)
!4023 = !DILocation(line: 284, column: 19, scope: !842, inlinedAt: !4006, atomGroup: 5, atomRank: 1)
!4024 = !DILocation(line: 285, column: 21, scope: !842, inlinedAt: !4006)
!4025 = !DILocation(line: 285, column: 21, scope: !842, inlinedAt: !4006, atomGroup: 6, atomRank: 2)
!4026 = !DILocation(line: 285, column: 5, scope: !842, inlinedAt: !4006)
!4027 = !DILocation(line: 285, column: 19, scope: !842, inlinedAt: !4006, atomGroup: 6, atomRank: 1)
!4028 = !DILocation(line: 286, column: 21, scope: !842, inlinedAt: !4006)
!4029 = !DILocation(line: 286, column: 21, scope: !842, inlinedAt: !4006, atomGroup: 7, atomRank: 2)
!4030 = !DILocation(line: 286, column: 5, scope: !842, inlinedAt: !4006)
!4031 = !DILocation(line: 286, column: 19, scope: !842, inlinedAt: !4006, atomGroup: 7, atomRank: 1)
!4032 = !DILocation(line: 287, column: 21, scope: !842, inlinedAt: !4006)
!4033 = !DILocation(line: 287, column: 21, scope: !842, inlinedAt: !4006, atomGroup: 8, atomRank: 2)
!4034 = !DILocation(line: 287, column: 5, scope: !842, inlinedAt: !4006)
!4035 = !DILocation(line: 287, column: 19, scope: !842, inlinedAt: !4006, atomGroup: 8, atomRank: 1)
!4036 = !DILocation(line: 288, column: 21, scope: !842, inlinedAt: !4006)
!4037 = !DILocation(line: 288, column: 21, scope: !842, inlinedAt: !4006, atomGroup: 9, atomRank: 2)
!4038 = !DILocation(line: 288, column: 5, scope: !842, inlinedAt: !4006)
!4039 = !DILocation(line: 288, column: 19, scope: !842, inlinedAt: !4006, atomGroup: 9, atomRank: 1)
!4040 = !DILocation(line: 1394, column: 13, scope: !3768, inlinedAt: !4000)
!4041 = !DILocation(line: 1395, column: 9, scope: !3768, inlinedAt: !4000)
!4042 = !DILocation(line: 1391, column: 25, scope: !3763, inlinedAt: !4000, atomGroup: 5, atomRank: 2)
!4043 = !DILocation(line: 1391, column: 19, scope: !3763, inlinedAt: !4000, atomGroup: 2, atomRank: 1)
!4044 = !DILocation(line: 1391, column: 5, scope: !3754, inlinedAt: !4000, atomGroup: 3, atomRank: 1)
!4045 = distinct !{!4045, !4046, !4047}
!4046 = !DILocation(line: 1391, column: 5, scope: !3754, inlinedAt: !4000)
!4047 = !DILocation(line: 1396, column: 5, scope: !3754, inlinedAt: !4000)
!4048 = !DILocation(line: 1465, column: 5, scope: !3912)
!4049 = !DILocation(line: 1466, column: 1, scope: !3912)
!4050 = !DILocation(line: 1466, column: 1, scope: !3912, atomGroup: 28, atomRank: 1)
!4051 = !DISubprogram(name: "BtlInput_Stub", scope: !30, file: !30, line: 114, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4052 = !DISubprogram(name: "BtlChar_ObjToPose", scope: !30, file: !30, line: 171, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4053 = !DISubprogram(name: "BtlChar_GetPos", scope: !30, file: !30, line: 207, type: !4054, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4054 = !DISubroutineType(types: !4055)
!4055 = !{!368, !45}
!4056 = !DISubprogram(name: "BtlChar_ClearSnapshots", scope: !30, file: !30, line: 183, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4057 = !DISubprogram(name: "BtlAnim_SetObjRate", scope: !30, file: !30, line: 127, type: !4058, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4058 = !DISubroutineType(types: !4059)
!4059 = !{null, !45, !15}
!4060 = !DISubprogram(name: "BtlAnim_SetRate", scope: !30, file: !30, line: 128, type: !4058, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4061 = !DISubprogram(name: "BtlChar_SetLookEnabled", scope: !30, file: !30, line: 169, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4062 = !DISubprogram(name: "BtlChar_TickVoiceTimers", scope: !30, file: !30, line: 212, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4063 = !DISubprogram(name: "BtlColl_ClearActionBits", scope: !30, file: !30, line: 138, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4064 = !DISubprogram(name: "BtlParam_GetUnk70", scope: !30, file: !30, line: 228, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4065 = !DISubprogram(name: "BtlParam_GetUnk72", scope: !30, file: !30, line: 229, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4066 = !DISubprogram(name: "BtlInput_Update", scope: !30, file: !30, line: 113, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4067 = distinct !DISubprogram(name: "BtlChar_UpdateSeqFlags", scope: !30, file: !30, line: 1469, type: !43, scopeLine: 1469, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4068, keyInstructions: true)
!4068 = !{!4069}
!4069 = !DILocalVariable(name: "chr", arg: 1, scope: !4067, file: !30, line: 1469, type: !45)
!4070 = !DILocation(line: 0, scope: !4067)
!4071 = !DILocation(line: 1470, column: 9, scope: !4072)
!4072 = distinct !DILexicalBlock(scope: !4067, file: !30, line: 1470, column: 9)
!4073 = !DILocation(line: 1470, column: 9, scope: !4072, atomGroup: 1, atomRank: 2)
!4074 = !DILocation(line: 1470, column: 9, scope: !4072, atomGroup: 1, atomRank: 1)
!4075 = !DILocation(line: 1473, column: 5, scope: !4067)
!4076 = !DILocation(line: 1474, column: 5, scope: !4067)
!4077 = !DILocation(line: 1475, column: 5, scope: !4067)
!4078 = !DILocation(line: 1476, column: 5, scope: !4067)
!4079 = !DILocation(line: 1477, column: 13, scope: !4067, atomGroup: 3, atomRank: 2)
!4080 = !DILocation(line: 1477, column: 5, scope: !4067, atomGroup: 3, atomRank: 1)
!4081 = !DILocation(line: 0, scope: !4082)
!4082 = distinct !DILexicalBlock(scope: !4067, file: !30, line: 1477, column: 32)
!4083 = !DILocation(line: 1494, column: 5, scope: !4067)
!4084 = !DILocation(line: 1495, column: 9, scope: !4085)
!4085 = distinct !DILexicalBlock(scope: !4067, file: !30, line: 1495, column: 9)
!4086 = !DILocation(line: 1495, column: 9, scope: !4085, atomGroup: 8, atomRank: 2)
!4087 = !DILocation(line: 1495, column: 9, scope: !4085, atomGroup: 8, atomRank: 1)
!4088 = !DILocation(line: 1496, column: 9, scope: !4089)
!4089 = distinct !DILexicalBlock(scope: !4085, file: !30, line: 1495, column: 35)
!4090 = !DILocation(line: 1497, column: 5, scope: !4089)
!4091 = !DILocation(line: 1498, column: 9, scope: !4092)
!4092 = distinct !DILexicalBlock(scope: !4085, file: !30, line: 1497, column: 12)
!4093 = !DILocation(line: 1500, column: 9, scope: !4094)
!4094 = distinct !DILexicalBlock(scope: !4067, file: !30, line: 1500, column: 9)
!4095 = !DILocation(line: 1500, column: 9, scope: !4094, atomGroup: 9, atomRank: 2)
!4096 = !DILocation(line: 1500, column: 9, scope: !4094, atomGroup: 9, atomRank: 1)
!4097 = !DILocation(line: 0, scope: !2527, inlinedAt: !4098)
!4098 = distinct !DILocation(line: 1501, column: 9, scope: !4099)
!4099 = distinct !DILexicalBlock(scope: !4094, file: !30, line: 1500, column: 44)
!4100 = !DILocation(line: 771, column: 23, scope: !2527, inlinedAt: !4098)
!4101 = !DILocation(line: 771, column: 5, scope: !2527, inlinedAt: !4098)
!4102 = !DILocation(line: 1502, column: 5, scope: !4099)
!4103 = !DILocation(line: 1503, column: 10, scope: !4104)
!4104 = distinct !DILexicalBlock(scope: !4067, file: !30, line: 1503, column: 9)
!4105 = !DILocation(line: 1503, column: 10, scope: !4104, atomGroup: 10, atomRank: 2)
!4106 = !DILocation(line: 1503, column: 9, scope: !4104, atomGroup: 10, atomRank: 1)
!4107 = !DILocation(line: 1504, column: 9, scope: !4108)
!4108 = distinct !DILexicalBlock(scope: !4104, file: !30, line: 1503, column: 39)
!4109 = !DILocation(line: 1505, column: 5, scope: !4108)
!4110 = !DILocation(line: 1506, column: 1, scope: !4067, atomGroup: 11, atomRank: 1)
!4111 = !DISubprogram(name: "BtlSeq_GetState", scope: !4112, file: !4112, line: 120, type: !2524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4112 = !DIFile(filename: "include/battle/btl_seq.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!4113 = !DISubprogram(name: "BtlChar_UpdateLockOn", scope: !30, file: !30, line: 199, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4114 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !30, file: !30, line: 166, type: !2524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4115 = !DISubprogram(name: "BtlChar_IsFlagDropped", scope: !30, file: !30, line: 198, type: !1520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4116 = distinct !DIAssignID()
!4117 = !DILocation(line: 0, scope: !362)
!4118 = !DILocation(line: 0, scope: !357)
!4119 = !DILocation(line: 1510, column: 38, scope: !357, atomGroup: 1, atomRank: 3)
!4120 = !DILocation(line: 1512, column: 9, scope: !4121)
!4121 = distinct !DILexicalBlock(scope: !357, file: !30, line: 1512, column: 9)
!4122 = !DILocation(line: 1512, column: 9, scope: !4121, atomGroup: 2, atomRank: 2)
!4123 = !DILocation(line: 1512, column: 9, scope: !4121, atomGroup: 2, atomRank: 1)
!4124 = !DILocation(line: 1519, column: 7, scope: !362)
!4125 = !DILocation(line: 1519, column: 46, scope: !362)
!4126 = !DILocation(line: 1519, column: 26, scope: !362, atomGroup: 4, atomRank: 2)
!4127 = !DILocation(line: 1520, column: 10, scope: !366, atomGroup: 5, atomRank: 2)
!4128 = !DILocation(line: 1520, column: 10, scope: !366, atomGroup: 5, atomRank: 1)
!4129 = !DILocation(line: 0, scope: !365)
!4130 = !DILocation(line: 1520, column: 77, scope: !365, atomGroup: 7, atomRank: 2)
!4131 = !DILocation(line: 1520, column: 127, scope: !365)
!4132 = !DILocation(line: 1520, column: 15, scope: !366)
!4133 = !DILocation(line: 1521, column: 77, scope: !372)
!4134 = !DILocation(line: 1521, column: 53, scope: !372, atomGroup: 9, atomRank: 2)
!4135 = !DILocation(line: 0, scope: !372)
!4136 = !DILocation(line: 1521, column: 87, scope: !4137, atomGroup: 10, atomRank: 2)
!4137 = distinct !DILexicalBlock(scope: !372, file: !30, line: 1521, column: 86)
!4138 = !DILocation(line: 1521, column: 87, scope: !4137, atomGroup: 10, atomRank: 1)
!4139 = !DILocation(line: 1521, column: 91, scope: !4140)
!4140 = distinct !DILexicalBlock(scope: !4137, file: !30, line: 1521, column: 90)
!4141 = !DILocation(line: 1521, column: 118, scope: !4140)
!4142 = !DILocation(line: 1522, column: 7, scope: !362)
!4143 = !DILocation(line: 1523, column: 10, scope: !375, atomGroup: 11, atomRank: 1)
!4144 = !DILocation(line: 0, scope: !374)
!4145 = !DILocation(line: 1523, column: 105, scope: !374, atomGroup: 14, atomRank: 2)
!4146 = !DILocation(line: 1523, column: 127, scope: !374)
!4147 = !DILocation(line: 1523, column: 15, scope: !375)
!4148 = !DILocation(line: 1525, column: 11, scope: !4149)
!4149 = distinct !DILexicalBlock(scope: !381, file: !30, line: 1525, column: 11)
!4150 = !DILocation(line: 1525, column: 16, scope: !4149, atomGroup: 15, atomRank: 2)
!4151 = !DILocation(line: 1525, column: 16, scope: !4149, atomGroup: 15, atomRank: 1)
!4152 = !DILocation(line: 1525, column: 25, scope: !4149)
!4153 = !DILocation(line: 1525, column: 54, scope: !4149, atomGroup: 16, atomRank: 3)
!4154 = !DILocation(line: 1525, column: 54, scope: !4149, atomGroup: 16, atomRank: 2)
!4155 = !DILocation(line: 1525, column: 24, scope: !4149, atomGroup: 16, atomRank: 1)
!4156 = !DILocation(line: 1525, column: 19, scope: !4149)
!4157 = !DILocation(line: 1526, column: 11, scope: !380)
!4158 = !DILocation(line: 1526, column: 11, scope: !380, atomGroup: 17, atomRank: 2)
!4159 = !DILocation(line: 1526, column: 16, scope: !380, atomGroup: 17, atomRank: 1)
!4160 = !DILocation(line: 1526, column: 29, scope: !380)
!4161 = !DILocation(line: 1526, column: 36, scope: !380, atomGroup: 19, atomRank: 1)
!4162 = !DILocation(line: 1526, column: 54, scope: !380)
!4163 = !DILocation(line: 1526, column: 52, scope: !380)
!4164 = !DILocation(line: 1526, column: 52, scope: !380, atomGroup: 21, atomRank: 2)
!4165 = !DILocation(line: 1526, column: 52, scope: !380, atomGroup: 21, atomRank: 1)
!4166 = !DILocation(line: 1526, column: 69, scope: !380)
!4167 = !DILocation(line: 1526, column: 72, scope: !380, atomGroup: 22, atomRank: 2)
!4168 = !DILocation(line: 1526, column: 50, scope: !380, atomGroup: 22, atomRank: 1)
!4169 = !DILocation(line: 1527, column: 42, scope: !379)
!4170 = !DILocation(line: 1527, column: 66, scope: !379, atomGroup: 23, atomRank: 3)
!4171 = !DILocation(line: 1527, column: 36, scope: !379, atomGroup: 23, atomRank: 2)
!4172 = !DILocation(line: 0, scope: !379)
!4173 = !DILocation(line: 1527, column: 98, scope: !379, atomGroup: 24, atomRank: 2)
!4174 = !DILocation(line: 1527, column: 142, scope: !379, atomGroup: 25, atomRank: 2)
!4175 = !DILocation(line: 1527, column: 195, scope: !379, atomGroup: 26, atomRank: 2)
!4176 = !DILocation(line: 1527, column: 250, scope: !379)
!4177 = !DILocation(line: 1527, column: 10, scope: !380)
!4178 = !DILocation(line: 1528, column: 5, scope: !357)
!4179 = !DILocation(line: 1532, column: 9, scope: !4180)
!4180 = distinct !DILexicalBlock(scope: !357, file: !30, line: 1532, column: 9)
!4181 = !DILocation(line: 1532, column: 9, scope: !4180, atomGroup: 28, atomRank: 2)
!4182 = !DILocation(line: 0, scope: !4180)
!4183 = !DILocation(line: 1537, column: 5, scope: !357)
!4184 = !DILocation(line: 1538, column: 5, scope: !357)
!4185 = !DILocation(line: 1539, column: 5, scope: !357)
!4186 = !DILocation(line: 1540, column: 5, scope: !357)
!4187 = !DILocation(line: 1541, column: 5, scope: !357)
!4188 = !DILocation(line: 1542, column: 5, scope: !357)
!4189 = !DILocation(line: 1543, column: 5, scope: !357)
!4190 = !DILocation(line: 1545, column: 94, scope: !4191)
!4191 = distinct !DILexicalBlock(scope: !357, file: !30, line: 1545, column: 5)
!4192 = !DILocation(line: 1545, column: 56, scope: !4191)
!4193 = !DILocation(line: 1547, column: 5, scope: !357)
!4194 = !DILocation(line: 1548, column: 5, scope: !357)
!4195 = !DILocation(line: 1549, column: 5, scope: !357)
!4196 = !DILocation(line: 1550, column: 5, scope: !357)
!4197 = !DILocation(line: 1551, column: 5, scope: !357)
!4198 = !DILocation(line: 1552, column: 5, scope: !357)
!4199 = !DILocation(line: 1553, column: 5, scope: !357)
!4200 = !DILocation(line: 1554, column: 5, scope: !357)
!4201 = !DILocation(line: 1555, column: 1, scope: !357)
!4202 = !DILocation(line: 1555, column: 1, scope: !357, atomGroup: 29, atomRank: 1)
!4203 = !DISubprogram(name: "Port_StoryHeld", scope: !30, file: !30, line: 3, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4204 = !DISubprogram(name: "memcpy", scope: !30, file: !30, line: 1520, type: !341, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!4205 = !DISubprogram(name: "Port_StoryAnimRate", scope: !30, file: !30, line: 1521, type: !4206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4206 = !DISubroutineType(types: !4207)
!4207 = !{!16, !11}
!4208 = !DISubprogram(name: "BtlMove_UpdateAction", scope: !30, file: !30, line: 214, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4209 = !DISubprogram(name: "getenv", scope: !30, file: !30, line: 1524, type: !4210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4210 = !DISubroutineType(types: !4211)
!4211 = !{!300, !643}
!4212 = !DISubprogram(name: "BtlAnim_GetProgress", scope: !30, file: !30, line: 1524, type: !4213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4213 = !DISubroutineType(types: !4214)
!4214 = !{!16, !45}
!4215 = !DISubprogram(name: "Port_Dbg3", scope: !30, file: !30, line: 1524, type: !4216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4216 = !DISubroutineType(types: !4217)
!4217 = !{null, !643, !11, !11, !11, !11}
!4218 = !DISubprogram(name: "BtlObj_SaveNodePositions", scope: !30, file: !30, line: 237, type: !4219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4219 = !DISubroutineType(types: !4220)
!4220 = !{null, !651, !10}
!4221 = !DISubprogram(name: "BtlChar_PlaceRestart", scope: !30, file: !30, line: 175, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4222 = !DISubprogram(name: "BtlChar_PlaceCenter", scope: !30, file: !30, line: 176, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4223 = !DISubprogram(name: "BtlChar_PlaceRelative", scope: !30, file: !30, line: 177, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4224 = !DISubprogram(name: "BtlChar_PlaceOnPath", scope: !30, file: !30, line: 178, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4225 = !DISubprogram(name: "BtlChar_PlaceCenterHigh", scope: !30, file: !30, line: 179, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4226 = !DISubprogram(name: "BtlChar_PlaceSaved", scope: !30, file: !30, line: 180, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4227 = !DISubprogram(name: "BtlChar_PlaceWarp", scope: !30, file: !30, line: 181, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4228 = !DISubprogram(name: "Port_StoryRestoreEndingPlacement", scope: !30, file: !30, line: 1545, type: !698, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4229 = !DISubprogram(name: "BtlObjAnim_UpdateEvents", scope: !30, file: !30, line: 231, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4230 = !DISubprogram(name: "BtlChar_UpdateLean", scope: !30, file: !30, line: 173, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4231 = !DISubprogram(name: "BtlFx_UpdateObjEvents", scope: !30, file: !30, line: 152, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4232 = !DISubprogram(name: "BtlChar_UpdateLookOffset", scope: !30, file: !30, line: 168, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4233 = distinct !DISubprogram(name: "BtlChar_UpdateStage6", scope: !30, file: !30, line: 1558, type: !43, scopeLine: 1558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4234, keyInstructions: true)
!4234 = !{!4235}
!4235 = !DILocalVariable(name: "chr", arg: 1, scope: !4233, file: !30, line: 1558, type: !45)
!4236 = !DILocation(line: 0, scope: !4233)
!4237 = !DILocation(line: 1559, column: 10, scope: !4238)
!4238 = distinct !DILexicalBlock(scope: !4233, file: !30, line: 1559, column: 9)
!4239 = !DILocation(line: 1559, column: 10, scope: !4238, atomGroup: 1, atomRank: 2)
!4240 = !DILocation(line: 1559, column: 9, scope: !4238, atomGroup: 1, atomRank: 1)
!4241 = !DILocation(line: 1560, column: 9, scope: !4242)
!4242 = distinct !DILexicalBlock(scope: !4238, file: !30, line: 1559, column: 33)
!4243 = !DILocation(line: 1561, column: 9, scope: !4242)
!4244 = !DILocation(line: 1562, column: 9, scope: !4242)
!4245 = !DILocation(line: 1563, column: 5, scope: !4242)
!4246 = !DILocation(line: 1564, column: 1, scope: !4233, atomGroup: 2, atomRank: 1)
!4247 = !DISubprogram(name: "BtlOpp_MirrorFlags", scope: !30, file: !30, line: 203, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4248 = !DISubprogram(name: "BtlPartner_Update", scope: !30, file: !30, line: 159, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4249 = distinct !DISubprogram(name: "BtlChar_UpdateStage7", scope: !30, file: !30, line: 1567, type: !43, scopeLine: 1567, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4250, keyInstructions: true)
!4250 = !{!4251, !4252}
!4251 = !DILocalVariable(name: "chr", arg: 1, scope: !4249, file: !30, line: 1567, type: !45)
!4252 = !DILocalVariable(name: "obj", scope: !4249, file: !30, line: 1568, type: !262)
!4253 = !DILocation(line: 0, scope: !4249)
!4254 = !DILocation(line: 1568, column: 38, scope: !4249, atomGroup: 1, atomRank: 3)
!4255 = !DILocation(line: 1570, column: 10, scope: !4256)
!4256 = distinct !DILexicalBlock(scope: !4249, file: !30, line: 1570, column: 9)
!4257 = !DILocation(line: 1570, column: 10, scope: !4256, atomGroup: 2, atomRank: 2)
!4258 = !DILocation(line: 1572, column: 9, scope: !4256, atomGroup: 2, atomRank: 1)
!4259 = !DILocation(line: 1572, column: 33, scope: !4256)
!4260 = !DILocation(line: 1572, column: 13, scope: !4256)
!4261 = !DILocation(line: 1572, column: 13, scope: !4256, atomGroup: 3, atomRank: 2)
!4262 = !DILocation(line: 1572, column: 9, scope: !4256, atomGroup: 3, atomRank: 1)
!4263 = !DILocation(line: 1575, column: 9, scope: !4264)
!4264 = distinct !DILexicalBlock(scope: !4256, file: !30, line: 1574, column: 7)
!4265 = !DILocation(line: 1576, column: 9, scope: !4264)
!4266 = !DILocation(line: 1577, column: 9, scope: !4264)
!4267 = !DILocation(line: 1578, column: 9, scope: !4264)
!4268 = !DILocation(line: 1579, column: 9, scope: !4264)
!4269 = !DILocation(line: 1580, column: 9, scope: !4264)
!4270 = !DILocation(line: 1581, column: 5, scope: !4264)
!4271 = !DILocation(line: 1582, column: 1, scope: !4249, atomGroup: 4, atomRank: 1)
!4272 = !DISubprogram(name: "BtlMove_PushOut", scope: !30, file: !30, line: 217, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4273 = !DISubprogram(name: "BtlMove_ApplyOrbit", scope: !30, file: !30, line: 216, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4274 = distinct !DISubprogram(name: "BtlChar_UpdateStage8", scope: !30, file: !30, line: 1585, type: !43, scopeLine: 1585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4275, keyInstructions: true)
!4275 = !{!4276, !4277, !4278, !4279, !4280, !4282, !4283}
!4276 = !DILocalVariable(name: "chr", arg: 1, scope: !4274, file: !30, line: 1585, type: !45)
!4277 = !DILocalVariable(name: "obj", scope: !4274, file: !30, line: 1586, type: !262)
!4278 = !DILocalVariable(name: "flag", scope: !4274, file: !30, line: 1587, type: !10)
!4279 = !DILocalVariable(name: "started", scope: !4274, file: !30, line: 1588, type: !10)
!4280 = !DILocalVariable(name: "__r2l77", scope: !4281, file: !30, line: 1618, type: !11)
!4281 = distinct !DILexicalBlock(scope: !4274, file: !30, line: 1618, column: 6)
!4282 = !DILocalVariable(name: "__r2l78", scope: !4281, file: !30, line: 1618, type: !10)
!4283 = !DILocalVariable(name: "__r2l79", scope: !4281, file: !30, line: 1618, type: !262)
!4284 = !DILocation(line: 0, scope: !4274)
!4285 = !DILocation(line: 1590, column: 11, scope: !4274, atomGroup: 2, atomRank: 3)
!4286 = !DILocation(line: 1591, column: 9, scope: !4287)
!4287 = distinct !DILexicalBlock(scope: !4274, file: !30, line: 1591, column: 9)
!4288 = !DILocation(line: 1591, column: 9, scope: !4287, atomGroup: 3, atomRank: 2)
!4289 = !DILocation(line: 1591, column: 9, scope: !4287, atomGroup: 3, atomRank: 1)
!4290 = !DILocation(line: 1595, column: 28, scope: !4291)
!4291 = distinct !DILexicalBlock(scope: !4274, file: !30, line: 1595, column: 8)
!4292 = !DILocation(line: 1595, column: 8, scope: !4291)
!4293 = !DILocation(line: 1595, column: 8, scope: !4291, atomGroup: 5, atomRank: 2)
!4294 = !DILocation(line: 1595, column: 8, scope: !4291, atomGroup: 5, atomRank: 1)
!4295 = !DILocation(line: 1598, column: 7, scope: !4296)
!4296 = distinct !DILexicalBlock(scope: !4291, file: !30, line: 1595, column: 34)
!4297 = !DILocation(line: 1598, column: 32, scope: !4296)
!4298 = !DILocation(line: 1599, column: 7, scope: !4296)
!4299 = !DILocation(line: 1600, column: 7, scope: !4296, atomGroup: 6, atomRank: 1)
!4300 = !DILocation(line: 1604, column: 5, scope: !4274)
!4301 = !DILocation(line: 1605, column: 5, scope: !4274)
!4302 = !DILocation(line: 1606, column: 5, scope: !4274)
!4303 = !DILocation(line: 1607, column: 9, scope: !4304)
!4304 = distinct !DILexicalBlock(scope: !4274, file: !30, line: 1607, column: 9)
!4305 = !DILocation(line: 1607, column: 9, scope: !4304, atomGroup: 7, atomRank: 2)
!4306 = !DILocation(line: 1607, column: 9, scope: !4304, atomGroup: 7, atomRank: 1)
!4307 = !DILocation(line: 1608, column: 35, scope: !4308)
!4308 = distinct !DILexicalBlock(scope: !4304, file: !30, line: 1607, column: 38)
!4309 = !DILocation(line: 1608, column: 9, scope: !4308)
!4310 = !DILocation(line: 1610, column: 5, scope: !4308)
!4311 = !DILocation(line: 1612, column: 9, scope: !4312)
!4312 = distinct !DILexicalBlock(scope: !4274, file: !30, line: 1612, column: 9)
!4313 = !DILocation(line: 1612, column: 20, scope: !4312)
!4314 = !DILocation(line: 1612, column: 26, scope: !4312)
!4315 = !DILocation(line: 1615, column: 9, scope: !4316)
!4316 = distinct !DILexicalBlock(scope: !4274, file: !30, line: 1615, column: 9)
!4317 = !DILocation(line: 1615, column: 9, scope: !4316, atomGroup: 12, atomRank: 2)
!4318 = !DILocation(line: 1618, column: 58, scope: !4281)
!4319 = !DILocation(line: 1618, column: 31, scope: !4281)
!4320 = !DILocation(line: 1618, column: 31, scope: !4281, atomGroup: 15, atomRank: 2)
!4321 = !DILocation(line: 1618, column: 31, scope: !4281, atomGroup: 15, atomRank: 1)
!4322 = !DILocation(line: 0, scope: !4281)
!4323 = !DILocation(line: 1618, column: 140, scope: !4281)
!4324 = !DILocation(line: 1619, column: 5, scope: !4274)
!4325 = !DILocation(line: 1620, column: 5, scope: !4274)
!4326 = !DILocation(line: 1621, column: 1, scope: !4274)
!4327 = !DILocation(line: 1621, column: 1, scope: !4274, atomGroup: 18, atomRank: 1)
!4328 = !DISubprogram(name: "Port_StorySyncHeldBody", scope: !30, file: !30, line: 1596, type: !1485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4329 = !DISubprogram(name: "BtlMove_ClampToStage", scope: !30, file: !30, line: 215, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4330 = !DISubprogram(name: "BtlObjBody_Warp", scope: !30, file: !30, line: 232, type: !4331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4331 = !DISubroutineType(types: !4332)
!4332 = !{null, !651, !840}
!4333 = !DISubprogram(name: "BtlCharApi_IsChanging", scope: !30, file: !30, line: 223, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4334 = !DISubprogram(name: "StgCol_UpdateFighter", scope: !30, file: !30, line: 121, type: !2421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4335 = !DISubprogram(name: "StgGround_UpdateFighter", scope: !30, file: !30, line: 120, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4336 = distinct !DISubprogram(name: "Port_Case06BlendPhase", scope: !30, file: !30, line: 1647, type: !4337, scopeLine: 1647, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4339, keyInstructions: true)
!4337 = !DISubroutineType(types: !4338)
!4338 = !{null, !11, !8, !11, !11, !11}
!4339 = !{!4340, !4341, !4342, !4343, !4344, !4345, !4350}
!4340 = !DILocalVariable(name: "object", arg: 1, scope: !4336, file: !30, line: 1647, type: !11)
!4341 = !DILocalVariable(name: "frame", arg: 2, scope: !4336, file: !30, line: 1647, type: !8)
!4342 = !DILocalVariable(name: "technique", arg: 3, scope: !4336, file: !30, line: 1647, type: !11)
!4343 = !DILocalVariable(name: "phase", arg: 4, scope: !4336, file: !30, line: 1647, type: !11)
!4344 = !DILocalVariable(name: "attacker", arg: 5, scope: !4336, file: !30, line: 1647, type: !11)
!4345 = !DILocalVariable(name: "floorY", scope: !4346, file: !30, line: 1656, type: !15)
!4346 = distinct !DILexicalBlock(scope: !4347, file: !30, line: 1655, column: 25)
!4347 = distinct !DILexicalBlock(scope: !4348, file: !30, line: 1655, column: 13)
!4348 = distinct !DILexicalBlock(scope: !4349, file: !30, line: 1650, column: 50)
!4349 = distinct !DILexicalBlock(scope: !4336, file: !30, line: 1648, column: 9)
!4350 = !DILocalVariable(name: "pos", scope: !4346, file: !30, line: 1657, type: !25)
!4351 = distinct !DIAssignID()
!4352 = !DILocation(line: 0, scope: !4346)
!4353 = !DILocation(line: 0, scope: !4336)
!4354 = !DILocation(line: 1648, column: 9, scope: !4349)
!4355 = !DILocation(line: 1648, column: 9, scope: !4349, atomGroup: 1, atomRank: 2)
!4356 = !DILocation(line: 1648, column: 39, scope: !4349, atomGroup: 1, atomRank: 1)
!4357 = !DILocation(line: 1648, column: 62, scope: !4349)
!4358 = !DILocation(line: 1648, column: 82, scope: !4349)
!4359 = !DILocation(line: 1648, column: 62, scope: !4349, atomGroup: 3, atomRank: 2)
!4360 = !DILocation(line: 1648, column: 88, scope: !4349, atomGroup: 3, atomRank: 1)
!4361 = !DILocation(line: 1649, column: 37, scope: !4349)
!4362 = !DILocation(line: 1649, column: 15, scope: !4349)
!4363 = !DILocation(line: 1649, column: 43, scope: !4349, atomGroup: 4, atomRank: 2)
!4364 = !DILocation(line: 1649, column: 48, scope: !4349, atomGroup: 4, atomRank: 1)
!4365 = !DILocation(line: 1650, column: 29, scope: !4349)
!4366 = !DILocation(line: 1650, column: 44, scope: !4349)
!4367 = !DILocation(line: 1650, column: 35, scope: !4349, atomGroup: 5, atomRank: 2)
!4368 = !DILocation(line: 1649, column: 48, scope: !4349, atomGroup: 5, atomRank: 1)
!4369 = !DILocation(line: 1651, column: 35, scope: !4348, atomGroup: 6, atomRank: 1)
!4370 = !DILocation(line: 1652, column: 29, scope: !4348)
!4371 = !DILocation(line: 1652, column: 37, scope: !4348, atomGroup: 7, atomRank: 1)
!4372 = !DILocation(line: 1653, column: 29, scope: !4348)
!4373 = !DILocation(line: 1653, column: 39, scope: !4348, atomGroup: 8, atomRank: 1)
!4374 = !DILocation(line: 1654, column: 29, scope: !4348)
!4375 = !DILocation(line: 1654, column: 35, scope: !4348, atomGroup: 9, atomRank: 1)
!4376 = !DILocation(line: 1655, column: 19, scope: !4347, atomGroup: 10, atomRank: 2)
!4377 = !DILocation(line: 1655, column: 19, scope: !4347, atomGroup: 10, atomRank: 1)
!4378 = !DILocation(line: 1656, column: 13, scope: !4346)
!4379 = !DILocation(line: 1658, column: 33, scope: !4346)
!4380 = !DILocation(line: 1658, column: 41, scope: !4346, atomGroup: 12, atomRank: 1)
!4381 = !DILocation(line: 1659, column: 33, scope: !4346)
!4382 = !DILocation(line: 1659, column: 40, scope: !4346, atomGroup: 13, atomRank: 1)
!4383 = !DILocation(line: 1660, column: 33, scope: !4346)
!4384 = !DILocation(line: 1660, column: 47, scope: !4346, atomGroup: 14, atomRank: 1)
!4385 = !DILocation(line: 1661, column: 33, scope: !4346)
!4386 = !DILocation(line: 1661, column: 47, scope: !4346, atomGroup: 15, atomRank: 1)
!4387 = !DILocation(line: 1662, column: 33, scope: !4346)
!4388 = !DILocation(line: 1662, column: 42, scope: !4346, atomGroup: 16, atomRank: 1)
!4389 = !DILocation(line: 1663, column: 33, scope: !4346)
!4390 = !DILocation(line: 1663, column: 49, scope: !4346, atomGroup: 17, atomRank: 1)
!4391 = !DILocation(line: 1664, column: 27, scope: !4392, atomGroup: 18, atomRank: 2)
!4392 = distinct !DILexicalBlock(scope: !4346, file: !30, line: 1664, column: 17)
!4393 = !DILocation(line: 1664, column: 34, scope: !4392, atomGroup: 18, atomRank: 1)
!4394 = !DILocation(line: 1657, column: 46, scope: !4346, atomGroup: 11, atomRank: 2)
!4395 = !DILocation(line: 1664, column: 73, scope: !4392)
!4396 = !DILocation(line: 1664, column: 49, scope: !4392)
!4397 = !DILocation(line: 1664, column: 49, scope: !4392, atomGroup: 20, atomRank: 2)
!4398 = !DILocation(line: 1664, column: 46, scope: !4392, atomGroup: 20, atomRank: 1)
!4399 = !DILocation(line: 1665, column: 55, scope: !4392)
!4400 = !DILocation(line: 1665, column: 64, scope: !4392)
!4401 = !DILocation(line: 1665, column: 62, scope: !4392, atomGroup: 21, atomRank: 2)
!4402 = !DILocation(line: 1665, column: 53, scope: !4392, atomGroup: 21, atomRank: 1)
!4403 = !DILocation(line: 1665, column: 17, scope: !4392)
!4404 = !DILocation(line: 1666, column: 9, scope: !4347)
!4405 = !DILocation(line: 1666, column: 9, scope: !4346)
!4406 = !DILocation(line: 1668, column: 1, scope: !4336, atomGroup: 22, atomRank: 1)
!4407 = !DISubprogram(name: "Port_LocalCinematicsEnabled", scope: !30, file: !30, line: 1645, type: !341, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4408 = !DISubprogram(name: "Port_Case06Support", scope: !30, file: !30, line: 1644, type: !4409, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4409 = !DISubroutineType(types: !4410)
!4410 = !{!11, !4411, !15, !4412, !612}
!4411 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!4412 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!4413 = distinct !DISubprogram(name: "Port_Case06TurlesFloorImpact", scope: !30, file: !30, line: 1670, type: !4414, scopeLine: 1670, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4416, keyInstructions: true)
!4414 = !DISubroutineType(types: !4415)
!4415 = !{null, !8}
!4416 = !{!4417, !4418}
!4417 = !DILocalVariable(name: "frame", arg: 1, scope: !4413, file: !30, line: 1670, type: !8)
!4418 = !DILocalVariable(name: "object", scope: !4413, file: !30, line: 1671, type: !11)
!4419 = !DILocation(line: 0, scope: !4413)
!4420 = !DILocation(line: 1672, column: 5, scope: !4413, atomGroup: 505, atomRank: 1)
!4421 = !DILocation(line: 1673, column: 13, scope: !4422)
!4422 = distinct !DILexicalBlock(scope: !4423, file: !30, line: 1673, column: 13)
!4423 = distinct !DILexicalBlock(scope: !4424, file: !30, line: 1672, column: 45)
!4424 = distinct !DILexicalBlock(scope: !4413, file: !30, line: 1672, column: 5)
!4425 = !DILocation(line: 1673, column: 33, scope: !4422)
!4426 = !DILocation(line: 1673, column: 43, scope: !4422, atomGroup: 4, atomRank: 2)
!4427 = !DILocation(line: 1673, column: 50, scope: !4422, atomGroup: 4, atomRank: 1)
!4428 = !DILocation(line: 1673, column: 73, scope: !4422)
!4429 = !DILocation(line: 1673, column: 79, scope: !4422, atomGroup: 5, atomRank: 2)
!4430 = !DILocation(line: 1673, column: 84, scope: !4422, atomGroup: 5, atomRank: 1)
!4431 = !DILocation(line: 1674, column: 41, scope: !4422)
!4432 = !DILocation(line: 1674, column: 19, scope: !4422)
!4433 = !DILocation(line: 1674, column: 47, scope: !4422, atomGroup: 6, atomRank: 2)
!4434 = !DILocation(line: 1674, column: 52, scope: !4422, atomGroup: 6, atomRank: 1)
!4435 = !DILocation(line: 1674, column: 76, scope: !4422)
!4436 = !DILocation(line: 1674, column: 56, scope: !4422, atomGroup: 7, atomRank: 2)
!4437 = !DILocation(line: 1674, column: 52, scope: !4422, atomGroup: 7, atomRank: 1)
!4438 = !DILocation(line: 1675, column: 42, scope: !4422, atomGroup: 8, atomRank: 1)
!4439 = !DILocation(line: 1675, column: 13, scope: !4422)
!4440 = !DILocation(line: 1672, column: 41, scope: !4424, atomGroup: 9, atomRank: 2)
!4441 = !DILocation(line: 1672, column: 29, scope: !4424, atomGroup: 2, atomRank: 1)
!4442 = !DILocation(line: 1672, column: 5, scope: !4413, atomGroup: 3, atomRank: 1)
!4443 = distinct !{!4443, !4444, !4445}
!4444 = !DILocation(line: 1672, column: 5, scope: !4413)
!4445 = !DILocation(line: 1676, column: 5, scope: !4413)
!4446 = !DILocation(line: 1677, column: 1, scope: !4413, atomGroup: 11, atomRank: 1)
!4447 = distinct !DISubprogram(name: "Port_Case06TurlesBodyContact", scope: !30, file: !30, line: 1679, type: !1478, scopeLine: 1679, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4448, keyInstructions: true)
!4448 = !{!4449, !4450, !4451, !4452}
!4449 = !DILocalVariable(name: "object", arg: 1, scope: !4447, file: !30, line: 1679, type: !11)
!4450 = !DILocalVariable(name: "chr", scope: !4447, file: !30, line: 1681, type: !352)
!4451 = !DILocalVariable(name: "action", scope: !4447, file: !30, line: 1682, type: !11)
!4452 = !DILocalVariable(name: "stage", scope: !4447, file: !30, line: 1682, type: !11)
!4453 = !DILocation(line: 0, scope: !4447)
!4454 = !DILocation(line: 1683, column: 21, scope: !4455, atomGroup: 1, atomRank: 2)
!4455 = distinct !DILexicalBlock(scope: !4447, file: !30, line: 1683, column: 9)
!4456 = !DILocation(line: 1683, column: 27, scope: !4455, atomGroup: 1, atomRank: 1)
!4457 = !DILocation(line: 1683, column: 30, scope: !4455)
!4458 = !DILocation(line: 1683, column: 50, scope: !4455)
!4459 = !DILocation(line: 1683, column: 60, scope: !4455, atomGroup: 2, atomRank: 2)
!4460 = !DILocation(line: 1683, column: 67, scope: !4455, atomGroup: 2, atomRank: 1)
!4461 = !DILocation(line: 1684, column: 10, scope: !4455)
!4462 = !DILocation(line: 1684, column: 10, scope: !4455, atomGroup: 3, atomRank: 2)
!4463 = !DILocation(line: 1683, column: 67, scope: !4455, atomGroup: 3, atomRank: 1)
!4464 = !DILocation(line: 1686, column: 13, scope: !4447, atomGroup: 5, atomRank: 2)
!4465 = !DILocation(line: 1687, column: 20, scope: !4466, atomGroup: 6, atomRank: 1)
!4466 = distinct !DILexicalBlock(scope: !4447, file: !30, line: 1687, column: 9)
!4467 = !DILocation(line: 1689, column: 11, scope: !4447, atomGroup: 10, atomRank: 3)
!4468 = !DILocation(line: 1689, column: 11, scope: !4447, atomGroup: 10, atomRank: 2)
!4469 = !DILocation(line: 1690, column: 10, scope: !4470, atomGroup: 11, atomRank: 2)
!4470 = distinct !DILexicalBlock(scope: !4447, file: !30, line: 1690, column: 9)
!4471 = !DILocation(line: 1690, column: 9, scope: !4470, atomGroup: 11, atomRank: 1)
!4472 = !DILocation(line: 1692, column: 14, scope: !4447, atomGroup: 13, atomRank: 2)
!4473 = !DILocation(line: 1693, column: 28, scope: !4447, atomGroup: 15, atomRank: 1)
!4474 = !DILocation(line: 1693, column: 28, scope: !4447, atomGroup: 14, atomRank: 2)
!4475 = !DILocation(line: 1693, column: 5, scope: !4447, atomGroup: 14, atomRank: 1)
!4476 = !DILocation(line: 1694, column: 1, scope: !4447, atomGroup: 16, atomRank: 1)
!4477 = !DISubprogram(name: "Battle_GetStage", scope: !822, file: !822, line: 161, type: !2524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4478 = !DISubprogram(name: "BtlChar_FindByObjId", scope: !30, file: !30, line: 1680, type: !1096, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4479 = distinct !DISubprogram(name: "BtlChar_UpdateStage9", scope: !30, file: !30, line: 1883, type: !43, scopeLine: 1883, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4480, keyInstructions: true)
!4480 = !{!4481, !4482}
!4481 = !DILocalVariable(name: "chr", arg: 1, scope: !4479, file: !30, line: 1883, type: !45)
!4482 = !DILocalVariable(name: "obj", scope: !4479, file: !30, line: 1884, type: !262)
!4483 = distinct !DIAssignID()
!4484 = !DILocalVariable(name: "floorY", scope: !4485, file: !30, line: 1702, type: !15)
!4485 = distinct !DISubprogram(name: "case06_continue_turles_height", scope: !30, file: !30, line: 1696, type: !4486, scopeLine: 1696, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4488, keyInstructions: true)
!4486 = !DISubroutineType(types: !4487)
!4487 = !{null, !45, !11, !11, !4412}
!4488 = !{!4489, !4490, !4491, !4492, !4493, !4494, !4495, !4484, !4496, !4497, !4502, !4505, !4506, !4507, !4510, !4513, !4514, !4515, !4516, !4517, !4520}
!4489 = !DILocalVariable(name: "chr", arg: 1, scope: !4485, file: !30, line: 1696, type: !45)
!4490 = !DILocalVariable(name: "object", arg: 2, scope: !4485, file: !30, line: 1696, type: !11)
!4491 = !DILocalVariable(name: "action", arg: 3, scope: !4485, file: !30, line: 1696, type: !11)
!4492 = !DILocalVariable(name: "pos", arg: 4, scope: !4485, file: !30, line: 1696, type: !4412)
!4493 = !DILocalVariable(name: "phase", scope: !4485, file: !30, line: 1699, type: !337)
!4494 = !DILocalVariable(name: "previous", scope: !4485, file: !30, line: 1700, type: !26)
!4495 = !DILocalVariable(name: "raw", scope: !4485, file: !30, line: 1701, type: !26)
!4496 = !DILocalVariable(name: "supportObject", scope: !4485, file: !30, line: 1703, type: !11)
!4497 = !DILocalVariable(name: "change", scope: !4498, file: !30, line: 1715, type: !26)
!4498 = distinct !DILexicalBlock(scope: !4499, file: !30, line: 1714, column: 42)
!4499 = distinct !DILexicalBlock(scope: !4500, file: !30, line: 1714, column: 13)
!4500 = distinct !DILexicalBlock(scope: !4501, file: !30, line: 1708, column: 59)
!4501 = distinct !DILexicalBlock(scope: !4485, file: !30, line: 1708, column: 9)
!4502 = !DILocalVariable(name: "launchClearance", scope: !4503, file: !30, line: 1727, type: !26)
!4503 = distinct !DILexicalBlock(scope: !4504, file: !30, line: 1726, column: 59)
!4504 = distinct !DILexicalBlock(scope: !4485, file: !30, line: 1726, column: 9)
!4505 = !DILocalVariable(name: "goalY", scope: !4503, file: !30, line: 1728, type: !15)
!4506 = !DILocalVariable(name: "followsFall", scope: !4503, file: !30, line: 1729, type: !11)
!4507 = !DILocalVariable(name: "target", scope: !4508, file: !30, line: 1731, type: !352)
!4508 = distinct !DILexicalBlock(scope: !4509, file: !30, line: 1730, column: 100)
!4509 = distinct !DILexicalBlock(scope: !4503, file: !30, line: 1730, column: 13)
!4510 = !DILocalVariable(name: "targetPos", scope: !4511, file: !30, line: 1733, type: !25)
!4511 = distinct !DILexicalBlock(scope: !4512, file: !30, line: 1732, column: 42)
!4512 = distinct !DILexicalBlock(scope: !4508, file: !30, line: 1732, column: 17)
!4513 = !DILocalVariable(name: "dx", scope: !4511, file: !30, line: 1734, type: !26)
!4514 = !DILocalVariable(name: "dz", scope: !4511, file: !30, line: 1735, type: !26)
!4515 = !DILocalVariable(name: "targetId", scope: !4511, file: !30, line: 1736, type: !337)
!4516 = !DILocalVariable(name: "targetFloor", scope: !4511, file: !30, line: 1737, type: !15)
!4517 = !DILocalVariable(name: "clearance", scope: !4518, file: !30, line: 1742, type: !26)
!4518 = distinct !DILexicalBlock(scope: !4519, file: !30, line: 1741, column: 83)
!4519 = distinct !DILexicalBlock(scope: !4511, file: !30, line: 1738, column: 21)
!4520 = !DILocalVariable(name: "limit", scope: !4521, file: !30, line: 1782, type: !26)
!4521 = distinct !DILexicalBlock(scope: !4522, file: !30, line: 1780, column: 53)
!4522 = distinct !DILexicalBlock(scope: !4523, file: !30, line: 1780, column: 20)
!4523 = distinct !DILexicalBlock(scope: !4524, file: !30, line: 1774, column: 20)
!4524 = distinct !DILexicalBlock(scope: !4503, file: !30, line: 1760, column: 13)
!4525 = !DILocation(line: 0, scope: !4485, inlinedAt: !4526)
!4526 = distinct !DILocation(line: 1872, column: 13, scope: !4527, inlinedAt: !4556)
!4527 = distinct !DILexicalBlock(scope: !4528, file: !30, line: 1871, column: 13)
!4528 = distinct !DILexicalBlock(scope: !4529, file: !30, line: 1869, column: 88)
!4529 = distinct !DILexicalBlock(scope: !4530, file: !30, line: 1867, column: 9)
!4530 = distinct !DISubprogram(name: "case06_update_phase_root", scope: !30, file: !30, line: 1816, type: !43, scopeLine: 1816, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4531, keyInstructions: true)
!4531 = !{!4532, !4533, !4534, !4535, !4536, !4539, !4540, !4541, !4546, !4549, !4552, !4555}
!4532 = !DILocalVariable(name: "chr", arg: 1, scope: !4530, file: !30, line: 1816, type: !45)
!4533 = !DILocalVariable(name: "object", scope: !4530, file: !30, line: 1819, type: !337)
!4534 = !DILocalVariable(name: "pos", scope: !4530, file: !30, line: 1820, type: !18)
!4535 = !DILocalVariable(name: "axis", scope: !4530, file: !30, line: 1821, type: !11)
!4536 = !DILocalVariable(name: "delta", scope: !4537, file: !30, line: 1827, type: !591)
!4537 = distinct !DILexicalBlock(scope: !4538, file: !30, line: 1826, column: 48)
!4538 = distinct !DILexicalBlock(scope: !4530, file: !30, line: 1825, column: 9)
!4539 = !DILocalVariable(name: "length2", scope: !4537, file: !30, line: 1828, type: !15)
!4540 = !DILocalVariable(name: "action", scope: !4537, file: !30, line: 1829, type: !11)
!4541 = !DILocalVariable(name: "rate", scope: !4542, file: !30, line: 1839, type: !26)
!4542 = distinct !DILexicalBlock(scope: !4543, file: !30, line: 1838, column: 42)
!4543 = distinct !DILexicalBlock(scope: !4544, file: !30, line: 1838, column: 17)
!4544 = distinct !DILexicalBlock(scope: !4545, file: !30, line: 1830, column: 91)
!4545 = distinct !DILexicalBlock(scope: !4537, file: !30, line: 1830, column: 13)
!4546 = !DILocalVariable(name: "action", scope: !4547, file: !30, line: 1849, type: !337)
!4547 = distinct !DILexicalBlock(scope: !4548, file: !30, line: 1848, column: 52)
!4548 = distinct !DILexicalBlock(scope: !4530, file: !30, line: 1847, column: 9)
!4549 = !DILocalVariable(name: "previous", scope: !4550, file: !30, line: 1851, type: !26)
!4550 = distinct !DILexicalBlock(scope: !4551, file: !30, line: 1850, column: 49)
!4551 = distinct !DILexicalBlock(scope: !4547, file: !30, line: 1850, column: 13)
!4552 = !DILocalVariable(name: "floorY", scope: !4553, file: !30, line: 1857, type: !15)
!4553 = distinct !DILexicalBlock(scope: !4554, file: !30, line: 1856, column: 56)
!4554 = distinct !DILexicalBlock(scope: !4551, file: !30, line: 1856, column: 20)
!4555 = !DILocalVariable(name: "action", scope: !4528, file: !30, line: 1870, type: !337)
!4556 = distinct !DILocation(line: 1902, column: 9, scope: !4557)
!4557 = distinct !DILexicalBlock(scope: !4558, file: !30, line: 1886, column: 33)
!4558 = distinct !DILexicalBlock(scope: !4479, file: !30, line: 1886, column: 9)
!4559 = distinct !DIAssignID()
!4560 = distinct !DIAssignID()
!4561 = distinct !DIAssignID()
!4562 = !DILocation(line: 0, scope: !4479)
!4563 = !DILocation(line: 1884, column: 38, scope: !4479, atomGroup: 1, atomRank: 3)
!4564 = !DILocation(line: 1886, column: 10, scope: !4558)
!4565 = !DILocation(line: 1886, column: 10, scope: !4558, atomGroup: 2, atomRank: 2)
!4566 = !DILocation(line: 1886, column: 9, scope: !4558, atomGroup: 2, atomRank: 1)
!4567 = !DILocation(line: 1887, column: 9, scope: !4557)
!4568 = !DILocation(line: 1892, column: 49, scope: !4569)
!4569 = distinct !DILexicalBlock(scope: !4570, file: !30, line: 1892, column: 13)
!4570 = distinct !DILexicalBlock(scope: !4557, file: !30, line: 1891, column: 9)
!4571 = !DILocation(line: 1892, column: 14, scope: !4569)
!4572 = !DILocation(line: 1892, column: 14, scope: !4569, atomGroup: 3, atomRank: 2)
!4573 = !DILocation(line: 1892, column: 13, scope: !4569, atomGroup: 3, atomRank: 1)
!4574 = !DILocation(line: 1892, column: 55, scope: !4569)
!4575 = !DILocation(line: 1898, column: 99, scope: !4576)
!4576 = distinct !DILexicalBlock(scope: !4557, file: !30, line: 1896, column: 9)
!4577 = !DILocation(line: 1898, column: 61, scope: !4576)
!4578 = !DILocation(line: 0, scope: !4553, inlinedAt: !4556)
!4579 = !DILocation(line: 0, scope: !4530, inlinedAt: !4556)
!4580 = !DILocation(line: 1819, column: 29, scope: !4530, inlinedAt: !4556)
!4581 = !DILocation(line: 1819, column: 29, scope: !4530, inlinedAt: !4556, atomGroup: 1, atomRank: 2)
!4582 = !DILocation(line: 1822, column: 10, scope: !4583, inlinedAt: !4556)
!4583 = distinct !DILexicalBlock(scope: !4530, file: !30, line: 1822, column: 9)
!4584 = !DILocation(line: 1822, column: 10, scope: !4583, inlinedAt: !4556, atomGroup: 2, atomRank: 2)
!4585 = !DILocation(line: 1822, column: 40, scope: !4583, inlinedAt: !4556, atomGroup: 2, atomRank: 1)
!4586 = !DILocation(line: 1824, column: 34, scope: !4530, inlinedAt: !4556, atomGroup: 5, atomRank: 3)
!4587 = !DILocation(line: 1824, column: 11, scope: !4530, inlinedAt: !4556, atomGroup: 5, atomRank: 2)
!4588 = !DILocation(line: 1825, column: 9, scope: !4538, inlinedAt: !4556)
!4589 = !DILocation(line: 1825, column: 29, scope: !4538, inlinedAt: !4556)
!4590 = !DILocation(line: 1825, column: 9, scope: !4538, inlinedAt: !4556, atomGroup: 6, atomRank: 2)
!4591 = !DILocation(line: 1825, column: 35, scope: !4538, inlinedAt: !4556, atomGroup: 6, atomRank: 1)
!4592 = !DILocation(line: 1825, column: 38, scope: !4538, inlinedAt: !4556)
!4593 = !DILocation(line: 1825, column: 69, scope: !4538, inlinedAt: !4556)
!4594 = !DILocation(line: 1825, column: 47, scope: !4538, inlinedAt: !4556)
!4595 = !DILocation(line: 1825, column: 75, scope: !4538, inlinedAt: !4556, atomGroup: 7, atomRank: 2)
!4596 = !DILocation(line: 1825, column: 80, scope: !4538, inlinedAt: !4556, atomGroup: 7, atomRank: 1)
!4597 = !DILocation(line: 1826, column: 29, scope: !4538, inlinedAt: !4556)
!4598 = !DILocation(line: 1826, column: 35, scope: !4538, inlinedAt: !4556, atomGroup: 8, atomRank: 2)
!4599 = !DILocation(line: 1825, column: 80, scope: !4538, inlinedAt: !4556, atomGroup: 8, atomRank: 1)
!4600 = !DILocation(line: 0, scope: !4537, inlinedAt: !4556)
!4601 = !DILocation(line: 1829, column: 22, scope: !4537, inlinedAt: !4556, atomGroup: 10, atomRank: 2)
!4602 = !DILocation(line: 1830, column: 30, scope: !4545, inlinedAt: !4556, atomGroup: 11, atomRank: 1)
!4603 = !DILocation(line: 1832, column: 31, scope: !4604, inlinedAt: !4556)
!4604 = distinct !DILexicalBlock(scope: !4605, file: !30, line: 1831, column: 46)
!4605 = distinct !DILexicalBlock(scope: !4544, file: !30, line: 1831, column: 13)
!4606 = !DILocation(line: 1832, column: 43, scope: !4604, inlinedAt: !4556)
!4607 = !DILocation(line: 1832, column: 41, scope: !4604, inlinedAt: !4556, atomGroup: 18, atomRank: 2)
!4608 = !DILocation(line: 1833, column: 40, scope: !4604, inlinedAt: !4556)
!4609 = !DILocation(line: 1832, column: 41, scope: !4604, inlinedAt: !4556, atomGroup: 514, atomRank: 2)
!4610 = !DILocation(line: 1833, column: 25, scope: !4604, inlinedAt: !4556, atomGroup: 515, atomRank: 2)
!4611 = !DILocation(line: 1832, column: 41, scope: !4604, inlinedAt: !4556, atomGroup: 519, atomRank: 2)
!4612 = !DILocation(line: 1833, column: 25, scope: !4604, inlinedAt: !4556, atomGroup: 520, atomRank: 2)
!4613 = !DILocation(line: 1836, column: 33, scope: !4614, inlinedAt: !4556, atomGroup: 22, atomRank: 1)
!4614 = distinct !DILexicalBlock(scope: !4544, file: !30, line: 1836, column: 17)
!4615 = !DILocation(line: 1837, column: 47, scope: !4614, inlinedAt: !4556)
!4616 = !DILocation(line: 1837, column: 65, scope: !4614, inlinedAt: !4556)
!4617 = !DILocalVariable(name: "object", arg: 1, scope: !4618, file: !30, line: 1796, type: !11)
!4618 = distinct !DISubprogram(name: "case06_show_fast_step", scope: !30, file: !30, line: 1796, type: !4619, scopeLine: 1796, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4621, keyInstructions: true)
!4619 = !DISubroutineType(types: !4620)
!4620 = !{null, !11, !8, !11}
!4621 = !{!4617, !4622, !4623, !4624}
!4622 = !DILocalVariable(name: "frame", arg: 2, scope: !4618, file: !30, line: 1796, type: !8)
!4623 = !DILocalVariable(name: "accelerated", arg: 3, scope: !4618, file: !30, line: 1796, type: !11)
!4624 = !DILocalVariable(name: "age", scope: !4625, file: !30, line: 1808, type: !8)
!4625 = distinct !DILexicalBlock(scope: !4626, file: !30, line: 1807, column: 50)
!4626 = distinct !DILexicalBlock(scope: !4627, file: !30, line: 1807, column: 16)
!4627 = distinct !DILexicalBlock(scope: !4618, file: !30, line: 1801, column: 9)
!4628 = !DILocation(line: 0, scope: !4618, inlinedAt: !4629)
!4629 = distinct !DILocation(line: 1837, column: 17, scope: !4614, inlinedAt: !4556)
!4630 = !DILocation(line: 1799, column: 29, scope: !4631, inlinedAt: !4629)
!4631 = distinct !DILexicalBlock(scope: !4618, file: !30, line: 1799, column: 9)
!4632 = !DILocation(line: 1799, column: 39, scope: !4631, inlinedAt: !4629, atomGroup: 1, atomRank: 2)
!4633 = !DILocation(line: 1799, column: 39, scope: !4631, inlinedAt: !4629, atomGroup: 1, atomRank: 1)
!4634 = !DILocation(line: 1801, column: 9, scope: !4627, inlinedAt: !4629, atomGroup: 3, atomRank: 2)
!4635 = !DILocation(line: 0, scope: !4627, inlinedAt: !4629)
!4636 = !DILocation(line: 1801, column: 21, scope: !4627, inlinedAt: !4629, atomGroup: 3, atomRank: 1)
!4637 = !DILocation(line: 1802, column: 13, scope: !4638, inlinedAt: !4629)
!4638 = distinct !DILexicalBlock(scope: !4639, file: !30, line: 1802, column: 13)
!4639 = distinct !DILexicalBlock(scope: !4627, file: !30, line: 1801, column: 58)
!4640 = !DILocation(line: 1802, column: 13, scope: !4638, inlinedAt: !4629, atomGroup: 5, atomRank: 2)
!4641 = !DILocation(line: 1802, column: 13, scope: !4638, inlinedAt: !4629, atomGroup: 5, atomRank: 1)
!4642 = !DILocation(line: 1803, column: 41, scope: !4643, inlinedAt: !4629, atomGroup: 6, atomRank: 1)
!4643 = distinct !DILexicalBlock(scope: !4638, file: !30, line: 1802, column: 55)
!4644 = !DILocation(line: 1804, column: 33, scope: !4643, inlinedAt: !4629)
!4645 = !DILocation(line: 1804, column: 38, scope: !4643, inlinedAt: !4629, atomGroup: 7, atomRank: 1)
!4646 = !DILocation(line: 1805, column: 13, scope: !4643, inlinedAt: !4629)
!4647 = !DILocation(line: 1806, column: 9, scope: !4643, inlinedAt: !4629)
!4648 = !DILocation(line: 1807, column: 44, scope: !4626, inlinedAt: !4629, atomGroup: 8, atomRank: 2)
!4649 = !DILocation(line: 1807, column: 44, scope: !4626, inlinedAt: !4629, atomGroup: 8, atomRank: 1)
!4650 = !DILocation(line: 1808, column: 56, scope: !4625, inlinedAt: !4629)
!4651 = !DILocation(line: 1808, column: 34, scope: !4625, inlinedAt: !4629, atomGroup: 9, atomRank: 2)
!4652 = !DILocation(line: 0, scope: !4625, inlinedAt: !4629)
!4653 = !DILocation(line: 1809, column: 17, scope: !4654, inlinedAt: !4629, atomGroup: 10, atomRank: 2)
!4654 = distinct !DILexicalBlock(scope: !4625, file: !30, line: 1809, column: 13)
!4655 = !DILocation(line: 1809, column: 22, scope: !4654, inlinedAt: !4629, atomGroup: 10, atomRank: 1)
!4656 = !DILocation(line: 1809, column: 55, scope: !4654, inlinedAt: !4629)
!4657 = !DILocation(line: 1809, column: 55, scope: !4654, inlinedAt: !4629, atomGroup: 13, atomRank: 2)
!4658 = !DILocation(line: 1809, column: 52, scope: !4654, inlinedAt: !4629, atomGroup: 13, atomRank: 1)
!4659 = !DILocation(line: 1810, column: 41, scope: !4660, inlinedAt: !4629, atomGroup: 14, atomRank: 1)
!4660 = distinct !DILexicalBlock(scope: !4654, file: !30, line: 1809, column: 97)
!4661 = !DILocation(line: 1811, column: 13, scope: !4660, inlinedAt: !4629)
!4662 = !DILocation(line: 1812, column: 9, scope: !4660, inlinedAt: !4629)
!4663 = !DILocation(line: 1838, column: 25, scope: !4543, inlinedAt: !4556, atomGroup: 24, atomRank: 2)
!4664 = !DILocation(line: 1838, column: 25, scope: !4543, inlinedAt: !4556, atomGroup: 24, atomRank: 1)
!4665 = !DILocation(line: 1839, column: 50, scope: !4542, inlinedAt: !4556)
!4666 = !DILocation(line: 1839, column: 48, scope: !4542, inlinedAt: !4556, atomGroup: 25, atomRank: 2)
!4667 = !DILocation(line: 0, scope: !4542, inlinedAt: !4556)
!4668 = !DILocation(line: 1841, column: 33, scope: !4669, inlinedAt: !4556)
!4669 = distinct !DILexicalBlock(scope: !4542, file: !30, line: 1840, column: 17)
!4670 = !DILocation(line: 1841, column: 77, scope: !4669, inlinedAt: !4556)
!4671 = !DILocation(line: 1841, column: 63, scope: !4669, inlinedAt: !4556, atomGroup: 29, atomRank: 2)
!4672 = !DILocation(line: 1841, column: 31, scope: !4669, inlinedAt: !4556, atomGroup: 29, atomRank: 1)
!4673 = !DILocation(line: 1841, column: 63, scope: !4669, inlinedAt: !4556, atomGroup: 524, atomRank: 2)
!4674 = !DILocation(line: 1841, column: 31, scope: !4669, inlinedAt: !4556, atomGroup: 524, atomRank: 1)
!4675 = !DILocation(line: 1841, column: 63, scope: !4669, inlinedAt: !4556, atomGroup: 528, atomRank: 2)
!4676 = !DILocation(line: 1841, column: 31, scope: !4669, inlinedAt: !4556, atomGroup: 528, atomRank: 1)
!4677 = !DILocation(line: 1846, column: 5, scope: !4538, inlinedAt: !4556)
!4678 = !DILocation(line: 1844, column: 39, scope: !4679, inlinedAt: !4556, atomGroup: 32, atomRank: 1)
!4679 = distinct !DILexicalBlock(scope: !4545, file: !30, line: 1843, column: 16)
!4680 = !DILocation(line: 1847, column: 29, scope: !4548, inlinedAt: !4556)
!4681 = !DILocation(line: 1847, column: 39, scope: !4548, inlinedAt: !4556, atomGroup: 33, atomRank: 2)
!4682 = !DILocation(line: 1847, column: 46, scope: !4548, inlinedAt: !4556, atomGroup: 33, atomRank: 1)
!4683 = !DILocation(line: 1848, column: 9, scope: !4548, inlinedAt: !4556)
!4684 = !DILocation(line: 1848, column: 40, scope: !4548, inlinedAt: !4556)
!4685 = !DILocation(line: 1848, column: 18, scope: !4548, inlinedAt: !4556)
!4686 = !DILocation(line: 1848, column: 46, scope: !4548, inlinedAt: !4556, atomGroup: 34, atomRank: 2)
!4687 = !DILocation(line: 1847, column: 46, scope: !4548, inlinedAt: !4556, atomGroup: 34, atomRank: 1)
!4688 = !DILocation(line: 1849, column: 28, scope: !4547, inlinedAt: !4556, atomGroup: 35, atomRank: 2)
!4689 = !DILocation(line: 0, scope: !4547, inlinedAt: !4556)
!4690 = !DILocation(line: 1850, column: 29, scope: !4551, inlinedAt: !4556, atomGroup: 36, atomRank: 1)
!4691 = !DILocation(line: 1851, column: 34, scope: !4550, inlinedAt: !4556)
!4692 = !DILocation(line: 1851, column: 34, scope: !4550, inlinedAt: !4556, atomGroup: 38, atomRank: 2)
!4693 = !DILocation(line: 0, scope: !4550, inlinedAt: !4556)
!4694 = !DILocation(line: 1852, column: 17, scope: !4695, inlinedAt: !4556)
!4695 = distinct !DILexicalBlock(scope: !4550, file: !30, line: 1852, column: 17)
!4696 = !DILocation(line: 1852, column: 35, scope: !4695, inlinedAt: !4556)
!4697 = !DILocation(line: 1852, column: 24, scope: !4695, inlinedAt: !4556, atomGroup: 39, atomRank: 2)
!4698 = !DILocation(line: 1852, column: 24, scope: !4695, inlinedAt: !4556, atomGroup: 39, atomRank: 1)
!4699 = !DILocation(line: 1853, column: 44, scope: !4695, inlinedAt: !4556, atomGroup: 40, atomRank: 1)
!4700 = !DILocation(line: 1854, column: 47, scope: !4701, inlinedAt: !4556)
!4701 = distinct !DILexicalBlock(scope: !4550, file: !30, line: 1854, column: 17)
!4702 = !DILocation(line: 1854, column: 44, scope: !4701, inlinedAt: !4556, atomGroup: 41, atomRank: 1)
!4703 = !DILocation(line: 1854, column: 37, scope: !4701, inlinedAt: !4556)
!4704 = !DILocation(line: 1854, column: 17, scope: !4701, inlinedAt: !4556, atomGroup: 41, atomRank: 2)
!4705 = !DILocation(line: 1854, column: 54, scope: !4701, inlinedAt: !4556, atomGroup: 42, atomRank: 2)
!4706 = !DILocation(line: 1854, column: 44, scope: !4701, inlinedAt: !4556, atomGroup: 42, atomRank: 1)
!4707 = !DILocation(line: 1855, column: 24, scope: !4701, inlinedAt: !4556, atomGroup: 43, atomRank: 1)
!4708 = !DILocation(line: 1855, column: 17, scope: !4701, inlinedAt: !4556)
!4709 = !DILocation(line: 1856, column: 36, scope: !4554, inlinedAt: !4556, atomGroup: 44, atomRank: 1)
!4710 = !DILocation(line: 1857, column: 13, scope: !4553, inlinedAt: !4556)
!4711 = !DILocation(line: 1860, column: 22, scope: !4553, inlinedAt: !4556)
!4712 = !DILocation(line: 1860, column: 22, scope: !4553, inlinedAt: !4556, atomGroup: 46, atomRank: 2)
!4713 = !DILocation(line: 1860, column: 13, scope: !4553, inlinedAt: !4556)
!4714 = !DILocation(line: 1860, column: 20, scope: !4553, inlinedAt: !4556, atomGroup: 46, atomRank: 1)
!4715 = !DILocation(line: 1861, column: 17, scope: !4716, inlinedAt: !4556)
!4716 = distinct !DILexicalBlock(scope: !4553, file: !30, line: 1861, column: 17)
!4717 = !DILocation(line: 1861, column: 17, scope: !4716, inlinedAt: !4556, atomGroup: 47, atomRank: 2)
!4718 = !DILocation(line: 1861, column: 61, scope: !4716, inlinedAt: !4556, atomGroup: 47, atomRank: 1)
!4719 = !DILocation(line: 1861, column: 64, scope: !4716, inlinedAt: !4556)
!4720 = !DILocation(line: 1861, column: 73, scope: !4716, inlinedAt: !4556)
!4721 = !DILocation(line: 1861, column: 71, scope: !4716, inlinedAt: !4556, atomGroup: 48, atomRank: 2)
!4722 = !DILocation(line: 1861, column: 61, scope: !4716, inlinedAt: !4556, atomGroup: 48, atomRank: 1)
!4723 = !DILocation(line: 1862, column: 24, scope: !4716, inlinedAt: !4556, atomGroup: 49, atomRank: 1)
!4724 = !DILocation(line: 1862, column: 17, scope: !4716, inlinedAt: !4556)
!4725 = !DILocation(line: 1863, column: 9, scope: !4554, inlinedAt: !4556)
!4726 = !DILocation(line: 1863, column: 9, scope: !4553, inlinedAt: !4556)
!4727 = !DILocation(line: 1864, column: 43, scope: !4728, inlinedAt: !4556, atomGroup: 50, atomRank: 1)
!4728 = distinct !DILexicalBlock(scope: !4554, file: !30, line: 1863, column: 16)
!4729 = !DILocation(line: 1867, column: 46, scope: !4529, inlinedAt: !4556, atomGroup: 507, atomRank: 1)
!4730 = !DILocation(line: 1867, column: 29, scope: !4529, inlinedAt: !4556)
!4731 = !DILocation(line: 1867, column: 39, scope: !4529, inlinedAt: !4556, atomGroup: 51, atomRank: 2)
!4732 = !DILocation(line: 1867, column: 46, scope: !4529, inlinedAt: !4556, atomGroup: 51, atomRank: 1)
!4733 = !DILocation(line: 1868, column: 9, scope: !4529, inlinedAt: !4556)
!4734 = !DILocation(line: 1868, column: 40, scope: !4529, inlinedAt: !4556)
!4735 = !DILocation(line: 1868, column: 18, scope: !4529, inlinedAt: !4556)
!4736 = !DILocation(line: 1868, column: 46, scope: !4529, inlinedAt: !4556, atomGroup: 52, atomRank: 2)
!4737 = !DILocation(line: 1868, column: 51, scope: !4529, inlinedAt: !4556, atomGroup: 52, atomRank: 1)
!4738 = !DILocation(line: 1869, column: 10, scope: !4529, inlinedAt: !4556)
!4739 = !DILocation(line: 1869, column: 28, scope: !4529, inlinedAt: !4556, atomGroup: 53, atomRank: 2)
!4740 = !DILocation(line: 1869, column: 33, scope: !4529, inlinedAt: !4556, atomGroup: 53, atomRank: 1)
!4741 = !DILocation(line: 1869, column: 36, scope: !4529, inlinedAt: !4556)
!4742 = !DILocation(line: 1869, column: 54, scope: !4529, inlinedAt: !4556, atomGroup: 54, atomRank: 2)
!4743 = !DILocation(line: 1869, column: 59, scope: !4529, inlinedAt: !4556, atomGroup: 54, atomRank: 1)
!4744 = !DILocation(line: 1869, column: 62, scope: !4529, inlinedAt: !4556)
!4745 = !DILocation(line: 1869, column: 80, scope: !4529, inlinedAt: !4556, atomGroup: 55, atomRank: 2)
!4746 = !DILocation(line: 1868, column: 51, scope: !4529, inlinedAt: !4556, atomGroup: 55, atomRank: 1)
!4747 = !DILocation(line: 1870, column: 28, scope: !4528, inlinedAt: !4556, atomGroup: 56, atomRank: 2)
!4748 = !DILocation(line: 0, scope: !4528, inlinedAt: !4556)
!4749 = !DILocation(line: 1871, column: 30, scope: !4527, inlinedAt: !4556, atomGroup: 57, atomRank: 1)
!4750 = !DILocation(line: 0, scope: !4511, inlinedAt: !4526)
!4751 = !DILocation(line: 1699, column: 43, scope: !4485, inlinedAt: !4526)
!4752 = !DILocation(line: 1699, column: 43, scope: !4485, inlinedAt: !4526, atomGroup: 1, atomRank: 2)
!4753 = !DILocation(line: 1700, column: 26, scope: !4485, inlinedAt: !4526)
!4754 = !DILocation(line: 1700, column: 26, scope: !4485, inlinedAt: !4526, atomGroup: 2, atomRank: 2)
!4755 = !DILocation(line: 1701, column: 21, scope: !4485, inlinedAt: !4526)
!4756 = !DILocation(line: 1701, column: 21, scope: !4485, inlinedAt: !4526, atomGroup: 3, atomRank: 2)
!4757 = !DILocation(line: 1702, column: 5, scope: !4485, inlinedAt: !4526)
!4758 = !DILocation(line: 1703, column: 5, scope: !4485, inlinedAt: !4526)
!4759 = !DILocation(line: 1704, column: 38, scope: !4760, inlinedAt: !4526, atomGroup: 4, atomRank: 2)
!4760 = distinct !DILexicalBlock(scope: !4485, file: !30, line: 1704, column: 9)
!4761 = !DILocation(line: 1704, column: 34, scope: !4760, inlinedAt: !4526, atomGroup: 4, atomRank: 1)
!4762 = !DILocation(line: 1704, column: 10, scope: !4760, inlinedAt: !4526)
!4763 = !DILocation(line: 1704, column: 10, scope: !4760, inlinedAt: !4526, atomGroup: 5, atomRank: 2)
!4764 = !DILocation(line: 1704, column: 9, scope: !4760, inlinedAt: !4526, atomGroup: 5, atomRank: 1)
!4765 = !DILocation(line: 1705, column: 29, scope: !4766, inlinedAt: !4526)
!4766 = distinct !DILexicalBlock(scope: !4760, file: !30, line: 1704, column: 93)
!4767 = !DILocation(line: 1705, column: 37, scope: !4766, inlinedAt: !4526, atomGroup: 6, atomRank: 1)
!4768 = !DILocation(line: 1706, column: 9, scope: !4766, inlinedAt: !4526, atomGroup: 7, atomRank: 1)
!4769 = !DILocation(line: 1708, column: 25, scope: !4501, inlinedAt: !4526, atomGroup: 8, atomRank: 1)
!4770 = !DILocation(line: 1709, column: 34, scope: !4771, inlinedAt: !4526)
!4771 = distinct !DILexicalBlock(scope: !4500, file: !30, line: 1709, column: 13)
!4772 = !DILocation(line: 1709, column: 14, scope: !4771, inlinedAt: !4526, atomGroup: 11, atomRank: 2)
!4773 = !DILocation(line: 1709, column: 42, scope: !4771, inlinedAt: !4526, atomGroup: 11, atomRank: 1)
!4774 = !DILocation(line: 1710, column: 41, scope: !4775, inlinedAt: !4526, atomGroup: 14, atomRank: 1)
!4775 = distinct !DILexicalBlock(scope: !4771, file: !30, line: 1709, column: 91)
!4776 = !DILocation(line: 1712, column: 23, scope: !4775, inlinedAt: !4526)
!4777 = !DILocation(line: 1712, column: 51, scope: !4775, inlinedAt: !4526)
!4778 = !DILocation(line: 1712, column: 41, scope: !4775, inlinedAt: !4526)
!4779 = !DILocation(line: 1712, column: 75, scope: !4775, inlinedAt: !4526)
!4780 = !DILocation(line: 1712, column: 82, scope: !4775, inlinedAt: !4526)
!4781 = !DILocation(line: 1712, column: 69, scope: !4775, inlinedAt: !4526)
!4782 = !DILocation(line: 1711, column: 13, scope: !4775, inlinedAt: !4526)
!4783 = !DILocation(line: 1714, column: 33, scope: !4499, inlinedAt: !4526)
!4784 = !DILocation(line: 1713, column: 9, scope: !4775, inlinedAt: !4526)
!4785 = !DILocation(line: 1714, column: 13, scope: !4499, inlinedAt: !4526, atomGroup: 15, atomRank: 2)
!4786 = !DILocation(line: 1714, column: 13, scope: !4499, inlinedAt: !4526, atomGroup: 15, atomRank: 1)
!4787 = !DILocation(line: 0, scope: !4498, inlinedAt: !4526)
!4788 = !DILocation(line: 1716, column: 37, scope: !4789, inlinedAt: !4526)
!4789 = distinct !DILexicalBlock(scope: !4498, file: !30, line: 1716, column: 17)
!4790 = !DILocation(line: 1716, column: 17, scope: !4789, inlinedAt: !4526, atomGroup: 17, atomRank: 2)
!4791 = !DILocation(line: 1716, column: 46, scope: !4789, inlinedAt: !4526, atomGroup: 17, atomRank: 1)
!4792 = !DILocation(line: 1715, column: 58, scope: !4498, inlinedAt: !4526)
!4793 = !DILocation(line: 1715, column: 36, scope: !4498, inlinedAt: !4526, atomGroup: 16, atomRank: 2)
!4794 = !DILocation(line: 1718, column: 45, scope: !4795, inlinedAt: !4526, atomGroup: 20, atomRank: 2)
!4795 = distinct !DILexicalBlock(scope: !4789, file: !30, line: 1716, column: 90)
!4796 = !DILocation(line: 1718, column: 38, scope: !4795, inlinedAt: !4526, atomGroup: 20, atomRank: 1)
!4797 = !DILocation(line: 1718, column: 35, scope: !4795, inlinedAt: !4526, atomGroup: 19, atomRank: 2)
!4798 = !DILocation(line: 1718, column: 24, scope: !4795, inlinedAt: !4526, atomGroup: 19, atomRank: 1)
!4799 = !DILocation(line: 1719, column: 13, scope: !4795, inlinedAt: !4526)
!4800 = !DILocation(line: 1719, column: 28, scope: !4801, inlinedAt: !4526, atomGroup: 21, atomRank: 1)
!4801 = distinct !DILexicalBlock(scope: !4789, file: !30, line: 1719, column: 24)
!4802 = !DILocation(line: 1722, column: 17, scope: !4803, inlinedAt: !4526)
!4803 = distinct !DILexicalBlock(scope: !4498, file: !30, line: 1722, column: 17)
!4804 = !DILocation(line: 1720, column: 24, scope: !4805, inlinedAt: !4526, atomGroup: 22, atomRank: 1)
!4805 = distinct !DILexicalBlock(scope: !4801, file: !30, line: 1719, column: 40)
!4806 = !DILocation(line: 1721, column: 13, scope: !4805, inlinedAt: !4526)
!4807 = !DILocation(line: 1722, column: 26, scope: !4803, inlinedAt: !4526)
!4808 = !DILocation(line: 1722, column: 24, scope: !4803, inlinedAt: !4526, atomGroup: 23, atomRank: 2)
!4809 = !DILocation(line: 1722, column: 24, scope: !4803, inlinedAt: !4526, atomGroup: 23, atomRank: 1)
!4810 = !DILocation(line: 1723, column: 24, scope: !4803, inlinedAt: !4526, atomGroup: 24, atomRank: 1)
!4811 = !DILocation(line: 1723, column: 17, scope: !4803, inlinedAt: !4526)
!4812 = !DILocation(line: 1726, column: 25, scope: !4504, inlinedAt: !4526, atomGroup: 25, atomRank: 1)
!4813 = !DILocation(line: 1727, column: 57, scope: !4503, inlinedAt: !4526)
!4814 = !DILocation(line: 1727, column: 57, scope: !4503, inlinedAt: !4526, atomGroup: 28, atomRank: 2)
!4815 = !DILocation(line: 0, scope: !4503, inlinedAt: !4526)
!4816 = !DILocation(line: 1728, column: 21, scope: !4503, inlinedAt: !4526, atomGroup: 29, atomRank: 2)
!4817 = !DILocation(line: 1730, column: 34, scope: !4509, inlinedAt: !4526)
!4818 = !DILocation(line: 1730, column: 14, scope: !4509, inlinedAt: !4526, atomGroup: 31, atomRank: 2)
!4819 = !DILocation(line: 1730, column: 48, scope: !4509, inlinedAt: !4526, atomGroup: 31, atomRank: 1)
!4820 = !DILocation(line: 1730, column: 68, scope: !4509, inlinedAt: !4526, atomGroup: 32, atomRank: 2)
!4821 = !DILocation(line: 1730, column: 84, scope: !4509, inlinedAt: !4526, atomGroup: 32, atomRank: 1)
!4822 = !DILocation(line: 1731, column: 61, scope: !4508, inlinedAt: !4526)
!4823 = !DILocation(line: 1731, column: 49, scope: !4508, inlinedAt: !4526, atomGroup: 34, atomRank: 3)
!4824 = !DILocation(line: 1731, column: 49, scope: !4508, inlinedAt: !4526, atomGroup: 34, atomRank: 2)
!4825 = !DILocation(line: 0, scope: !4508, inlinedAt: !4526)
!4826 = !DILocation(line: 1732, column: 17, scope: !4512, inlinedAt: !4526, atomGroup: 35, atomRank: 2)
!4827 = !DILocation(line: 1732, column: 24, scope: !4512, inlinedAt: !4526, atomGroup: 35, atomRank: 1)
!4828 = !DILocation(line: 1733, column: 85, scope: !4511, inlinedAt: !4526, atomGroup: 37, atomRank: 3)
!4829 = !DILocation(line: 1733, column: 56, scope: !4511, inlinedAt: !4526, atomGroup: 37, atomRank: 2)
!4830 = !DILocation(line: 1734, column: 32, scope: !4511, inlinedAt: !4526)
!4831 = !DILocation(line: 1734, column: 47, scope: !4511, inlinedAt: !4526)
!4832 = !DILocation(line: 1735, column: 32, scope: !4511, inlinedAt: !4526)
!4833 = !DILocation(line: 1735, column: 47, scope: !4511, inlinedAt: !4526)
!4834 = !DILocation(line: 1736, column: 46, scope: !4511, inlinedAt: !4526)
!4835 = !DILocation(line: 1736, column: 46, scope: !4511, inlinedAt: !4526, atomGroup: 40, atomRank: 2)
!4836 = !DILocation(line: 1737, column: 17, scope: !4511, inlinedAt: !4526)
!4837 = !DILocation(line: 1738, column: 35, scope: !4519, inlinedAt: !4526, atomGroup: 41, atomRank: 2)
!4838 = !DILocation(line: 1738, column: 40, scope: !4519, inlinedAt: !4526, atomGroup: 41, atomRank: 1)
!4839 = !DILocation(line: 1735, column: 45, scope: !4511, inlinedAt: !4526, atomGroup: 39, atomRank: 2)
!4840 = !DILocation(line: 1734, column: 45, scope: !4511, inlinedAt: !4526, atomGroup: 38, atomRank: 2)
!4841 = !DILocation(line: 1738, column: 46, scope: !4519, inlinedAt: !4526)
!4842 = !DILocation(line: 1738, column: 56, scope: !4519, inlinedAt: !4526)
!4843 = !DILocation(line: 1738, column: 51, scope: !4519, inlinedAt: !4526)
!4844 = !DILocation(line: 1738, column: 61, scope: !4519, inlinedAt: !4526, atomGroup: 42, atomRank: 2)
!4845 = !DILocation(line: 1738, column: 78, scope: !4519, inlinedAt: !4526, atomGroup: 42, atomRank: 1)
!4846 = !DILocation(line: 1739, column: 33, scope: !4519, inlinedAt: !4526, atomGroup: 43, atomRank: 1)
!4847 = !DILocation(line: 1739, column: 37, scope: !4519, inlinedAt: !4526)
!4848 = !DILocation(line: 1739, column: 59, scope: !4519, inlinedAt: !4526)
!4849 = !DILocation(line: 1739, column: 69, scope: !4519, inlinedAt: !4526, atomGroup: 44, atomRank: 2)
!4850 = !DILocation(line: 1739, column: 76, scope: !4519, inlinedAt: !4526, atomGroup: 44, atomRank: 1)
!4851 = !DILocation(line: 1740, column: 59, scope: !4519, inlinedAt: !4526)
!4852 = !DILocation(line: 1740, column: 37, scope: !4519, inlinedAt: !4526, atomGroup: 45, atomRank: 2)
!4853 = !DILocation(line: 1740, column: 69, scope: !4519, inlinedAt: !4526, atomGroup: 45, atomRank: 1)
!4854 = !DILocation(line: 1741, column: 51, scope: !4519, inlinedAt: !4526)
!4855 = !DILocation(line: 1741, column: 21, scope: !4519, inlinedAt: !4526)
!4856 = !DILocation(line: 1741, column: 21, scope: !4519, inlinedAt: !4526, atomGroup: 46, atomRank: 2)
!4857 = !DILocation(line: 1740, column: 69, scope: !4519, inlinedAt: !4526, atomGroup: 46, atomRank: 1)
!4858 = !DILocation(line: 1742, column: 43, scope: !4518, inlinedAt: !4526)
!4859 = !DILocation(line: 1742, column: 57, scope: !4518, inlinedAt: !4526)
!4860 = !DILocation(line: 1742, column: 55, scope: !4518, inlinedAt: !4526, atomGroup: 47, atomRank: 2)
!4861 = !DILocation(line: 0, scope: !4518, inlinedAt: !4526)
!4862 = !DILocation(line: 1743, column: 35, scope: !4863, inlinedAt: !4526, atomGroup: 48, atomRank: 2)
!4863 = distinct !DILexicalBlock(scope: !4518, file: !30, line: 1743, column: 25)
!4864 = !DILocation(line: 1743, column: 55, scope: !4863, inlinedAt: !4526, atomGroup: 48, atomRank: 1)
!4865 = !DILocation(line: 1744, column: 59, scope: !4866, inlinedAt: !4526, atomGroup: 50, atomRank: 1)
!4866 = distinct !DILexicalBlock(scope: !4863, file: !30, line: 1743, column: 86)
!4867 = !DILocation(line: 1746, column: 35, scope: !4866, inlinedAt: !4526)
!4868 = !DILocation(line: 1746, column: 68, scope: !4866, inlinedAt: !4526)
!4869 = !DILocation(line: 1746, column: 53, scope: !4866, inlinedAt: !4526)
!4870 = !DILocation(line: 1746, column: 92, scope: !4866, inlinedAt: !4526)
!4871 = !DILocation(line: 1746, column: 99, scope: !4866, inlinedAt: !4526)
!4872 = !DILocation(line: 1746, column: 86, scope: !4866, inlinedAt: !4526)
!4873 = !DILocation(line: 1745, column: 25, scope: !4866, inlinedAt: !4526)
!4874 = !DILocation(line: 1747, column: 21, scope: !4866, inlinedAt: !4526)
!4875 = !DILocation(line: 1747, column: 42, scope: !4876, inlinedAt: !4526, atomGroup: 51, atomRank: 2)
!4876 = distinct !DILexicalBlock(scope: !4863, file: !30, line: 1747, column: 32)
!4877 = !DILocation(line: 1747, column: 58, scope: !4876, inlinedAt: !4526, atomGroup: 51, atomRank: 1)
!4878 = !DILocation(line: 1729, column: 13, scope: !4503, inlinedAt: !4526, atomGroup: 30, atomRank: 1)
!4879 = !DILocation(line: 1728, column: 13, scope: !4503, inlinedAt: !4526, atomGroup: 29, atomRank: 1)
!4880 = !DILocation(line: 1753, column: 13, scope: !4512, inlinedAt: !4526)
!4881 = !DILocation(line: 1753, column: 13, scope: !4511, inlinedAt: !4526)
!4882 = !DILocation(line: 1755, column: 33, scope: !4883, inlinedAt: !4526)
!4883 = distinct !DILexicalBlock(scope: !4503, file: !30, line: 1755, column: 13)
!4884 = !DILocation(line: 1755, column: 50, scope: !4883, inlinedAt: !4526)
!4885 = !DILocation(line: 1755, column: 47, scope: !4883, inlinedAt: !4526, atomGroup: 56, atomRank: 2)
!4886 = !DILocation(line: 1755, column: 47, scope: !4883, inlinedAt: !4526, atomGroup: 56, atomRank: 1)
!4887 = !DILocation(line: 1756, column: 47, scope: !4888, inlinedAt: !4526, atomGroup: 57, atomRank: 1)
!4888 = distinct !DILexicalBlock(scope: !4883, file: !30, line: 1755, column: 65)
!4889 = !DILocation(line: 1758, column: 23, scope: !4888, inlinedAt: !4526)
!4890 = !DILocation(line: 1758, column: 47, scope: !4888, inlinedAt: !4526)
!4891 = !DILocation(line: 1758, column: 54, scope: !4888, inlinedAt: !4526)
!4892 = !DILocation(line: 1758, column: 41, scope: !4888, inlinedAt: !4526)
!4893 = !DILocation(line: 1757, column: 13, scope: !4888, inlinedAt: !4526)
!4894 = !DILocation(line: 1759, column: 9, scope: !4888, inlinedAt: !4526)
!4895 = !DILocation(line: 1760, column: 33, scope: !4524, inlinedAt: !4526)
!4896 = !DILocation(line: 1760, column: 13, scope: !4524, inlinedAt: !4526, atomGroup: 58, atomRank: 2)
!4897 = !DILocation(line: 1760, column: 47, scope: !4524, inlinedAt: !4526, atomGroup: 58, atomRank: 1)
!4898 = !DILocation(line: 1761, column: 20, scope: !4524, inlinedAt: !4526, atomGroup: 59, atomRank: 2)
!4899 = !DILocation(line: 1761, column: 25, scope: !4524, inlinedAt: !4526, atomGroup: 59, atomRank: 1)
!4900 = !DILocation(line: 1764, column: 31, scope: !4901, inlinedAt: !4526, atomGroup: 62, atomRank: 2)
!4901 = distinct !DILexicalBlock(scope: !4524, file: !30, line: 1761, column: 92)
!4902 = !DILocation(line: 1764, column: 20, scope: !4901, inlinedAt: !4526, atomGroup: 62, atomRank: 1)
!4903 = !DILocation(line: 1765, column: 17, scope: !4904, inlinedAt: !4526)
!4904 = distinct !DILexicalBlock(scope: !4901, file: !30, line: 1765, column: 17)
!4905 = !DILocation(line: 1765, column: 31, scope: !4904, inlinedAt: !4526, atomGroup: 63, atomRank: 2)
!4906 = !DILocation(line: 1765, column: 36, scope: !4904, inlinedAt: !4526, atomGroup: 63, atomRank: 1)
!4907 = !DILocation(line: 1766, column: 17, scope: !4904, inlinedAt: !4526)
!4908 = !DILocation(line: 1766, column: 17, scope: !4904, inlinedAt: !4526, atomGroup: 65, atomRank: 2)
!4909 = !DILocation(line: 1766, column: 79, scope: !4904, inlinedAt: !4526, atomGroup: 65, atomRank: 1)
!4910 = !DILocation(line: 1767, column: 18, scope: !4904, inlinedAt: !4526)
!4911 = !DILocation(line: 1767, column: 18, scope: !4904, inlinedAt: !4526, atomGroup: 66, atomRank: 2)
!4912 = !DILocation(line: 1766, column: 79, scope: !4904, inlinedAt: !4526, atomGroup: 66, atomRank: 1)
!4913 = !DILocation(line: 1768, column: 24, scope: !4904, inlinedAt: !4526, atomGroup: 67, atomRank: 1)
!4914 = distinct !DIAssignID()
!4915 = !DILocation(line: 1768, column: 17, scope: !4904, inlinedAt: !4526)
!4916 = !DILocation(line: 1769, column: 17, scope: !4917, inlinedAt: !4526)
!4917 = distinct !DILexicalBlock(scope: !4901, file: !30, line: 1769, column: 17)
!4918 = !DILocation(line: 1769, column: 26, scope: !4917, inlinedAt: !4526)
!4919 = !DILocation(line: 1769, column: 24, scope: !4917, inlinedAt: !4526, atomGroup: 68, atomRank: 2)
!4920 = !DILocation(line: 1769, column: 24, scope: !4917, inlinedAt: !4526, atomGroup: 68, atomRank: 1)
!4921 = !DILocation(line: 1770, column: 24, scope: !4917, inlinedAt: !4526, atomGroup: 69, atomRank: 1)
!4922 = !DILocation(line: 1770, column: 17, scope: !4917, inlinedAt: !4526)
!4923 = !DILocation(line: 1771, column: 17, scope: !4924, inlinedAt: !4526)
!4924 = distinct !DILexicalBlock(scope: !4901, file: !30, line: 1771, column: 17)
!4925 = !DILocation(line: 1771, column: 24, scope: !4924, inlinedAt: !4526, atomGroup: 70, atomRank: 2)
!4926 = !DILocation(line: 1771, column: 34, scope: !4924, inlinedAt: !4526, atomGroup: 70, atomRank: 1)
!4927 = !DILocation(line: 1771, column: 56, scope: !4924, inlinedAt: !4526)
!4928 = !DILocation(line: 1771, column: 47, scope: !4924, inlinedAt: !4526, atomGroup: 71, atomRank: 2)
!4929 = !DILocation(line: 1771, column: 72, scope: !4924, inlinedAt: !4526, atomGroup: 71, atomRank: 1)
!4930 = !DILocation(line: 1773, column: 27, scope: !4924, inlinedAt: !4526)
!4931 = !DILocation(line: 1773, column: 58, scope: !4924, inlinedAt: !4526)
!4932 = !DILocation(line: 1773, column: 45, scope: !4924, inlinedAt: !4526)
!4933 = !DILocation(line: 1773, column: 91, scope: !4924, inlinedAt: !4526)
!4934 = !DILocation(line: 1773, column: 76, scope: !4924, inlinedAt: !4526)
!4935 = !DILocation(line: 1772, column: 17, scope: !4924, inlinedAt: !4526)
!4936 = !DILocation(line: 1774, column: 20, scope: !4523, inlinedAt: !4526, atomGroup: 73, atomRank: 1)
!4937 = !DILocation(line: 1776, column: 23, scope: !4938, inlinedAt: !4526, atomGroup: 75, atomRank: 2)
!4938 = distinct !DILexicalBlock(scope: !4939, file: !30, line: 1776, column: 17)
!4939 = distinct !DILexicalBlock(scope: !4523, file: !30, line: 1774, column: 33)
!4940 = !DILocation(line: 1776, column: 23, scope: !4938, inlinedAt: !4526, atomGroup: 75, atomRank: 1)
!4941 = !DILocation(line: 0, scope: !4939, inlinedAt: !4526)
!4942 = !DILocation(line: 1778, column: 26, scope: !4943, inlinedAt: !4526)
!4943 = distinct !DILexicalBlock(scope: !4939, file: !30, line: 1778, column: 17)
!4944 = !DILocation(line: 1778, column: 24, scope: !4943, inlinedAt: !4526, atomGroup: 78, atomRank: 2)
!4945 = !DILocation(line: 1778, column: 24, scope: !4943, inlinedAt: !4526, atomGroup: 78, atomRank: 1)
!4946 = !DILocation(line: 1779, column: 24, scope: !4943, inlinedAt: !4526, atomGroup: 79, atomRank: 1)
!4947 = !DILocation(line: 1779, column: 17, scope: !4943, inlinedAt: !4526)
!4948 = !DILocation(line: 1780, column: 36, scope: !4522, inlinedAt: !4526, atomGroup: 80, atomRank: 2)
!4949 = !DILocation(line: 1780, column: 36, scope: !4522, inlinedAt: !4526, atomGroup: 80, atomRank: 1)
!4950 = !DILocation(line: 1782, column: 31, scope: !4521, inlinedAt: !4526)
!4951 = !DILocation(line: 1782, column: 54, scope: !4521, inlinedAt: !4526)
!4952 = !DILocation(line: 1782, column: 38, scope: !4521, inlinedAt: !4526, atomGroup: 81, atomRank: 2)
!4953 = !DILocation(line: 0, scope: !4521, inlinedAt: !4526)
!4954 = !DILocation(line: 1783, column: 17, scope: !4955, inlinedAt: !4526)
!4955 = distinct !DILexicalBlock(scope: !4521, file: !30, line: 1783, column: 17)
!4956 = !DILocation(line: 1783, column: 24, scope: !4955, inlinedAt: !4526, atomGroup: 82, atomRank: 2)
!4957 = !DILocation(line: 1783, column: 24, scope: !4955, inlinedAt: !4526, atomGroup: 82, atomRank: 1)
!4958 = !DILocation(line: 1784, column: 38, scope: !4959, inlinedAt: !4526)
!4959 = distinct !DILexicalBlock(scope: !4960, file: !30, line: 1784, column: 21)
!4960 = distinct !DILexicalBlock(scope: !4955, file: !30, line: 1783, column: 33)
!4961 = !DILocation(line: 1784, column: 30, scope: !4959, inlinedAt: !4526, atomGroup: 83, atomRank: 2)
!4962 = !DILocation(line: 1784, column: 30, scope: !4959, inlinedAt: !4526, atomGroup: 83, atomRank: 1)
!4963 = !DILocation(line: 0, scope: !4959, inlinedAt: !4526)
!4964 = !DILocation(line: 1789, column: 35, scope: !4965, inlinedAt: !4526)
!4965 = distinct !DILexicalBlock(scope: !4521, file: !30, line: 1789, column: 17)
!4966 = !DILocation(line: 1789, column: 17, scope: !4965, inlinedAt: !4526)
!4967 = !DILocation(line: 1789, column: 24, scope: !4965, inlinedAt: !4526, atomGroup: 86, atomRank: 2)
!4968 = !DILocation(line: 1789, column: 24, scope: !4965, inlinedAt: !4526, atomGroup: 86, atomRank: 1)
!4969 = !DILocation(line: 1790, column: 24, scope: !4965, inlinedAt: !4526, atomGroup: 87, atomRank: 1)
!4970 = !DILocation(line: 1790, column: 17, scope: !4965, inlinedAt: !4526)
!4971 = !DILocation(line: 1793, column: 25, scope: !4485, inlinedAt: !4526)
!4972 = !DILocation(line: 1793, column: 30, scope: !4485, inlinedAt: !4526, atomGroup: 88, atomRank: 1)
!4973 = !DILocation(line: 1794, column: 1, scope: !4485, inlinedAt: !4526)
!4974 = !DILocation(line: 1872, column: 13, scope: !4527, inlinedAt: !4556)
!4975 = !DILocation(line: 1874, column: 43, scope: !4527, inlinedAt: !4556, atomGroup: 61, atomRank: 1)
!4976 = !DILocation(line: 1877, column: 41, scope: !4977, inlinedAt: !4556, atomGroup: 65, atomRank: 2)
!4977 = distinct !DILexicalBlock(scope: !4530, file: !30, line: 1876, column: 5)
!4978 = !DILocation(line: 1877, column: 39, scope: !4977, inlinedAt: !4556, atomGroup: 65, atomRank: 1)
!4979 = !DILocation(line: 1877, column: 41, scope: !4977, inlinedAt: !4556)
!4980 = !DILocation(line: 1877, column: 41, scope: !4977, inlinedAt: !4556, atomGroup: 532, atomRank: 2)
!4981 = !DILocation(line: 1877, column: 9, scope: !4977, inlinedAt: !4556)
!4982 = !DILocation(line: 1877, column: 39, scope: !4977, inlinedAt: !4556, atomGroup: 532, atomRank: 1)
!4983 = !DILocation(line: 1877, column: 41, scope: !4977, inlinedAt: !4556, atomGroup: 536, atomRank: 2)
!4984 = !DILocation(line: 1877, column: 39, scope: !4977, inlinedAt: !4556, atomGroup: 536, atomRank: 1)
!4985 = !DILocation(line: 1878, column: 33, scope: !4530, inlinedAt: !4556, atomGroup: 68, atomRank: 2)
!4986 = !DILocation(line: 1878, column: 25, scope: !4530, inlinedAt: !4556)
!4987 = !DILocation(line: 1878, column: 31, scope: !4530, inlinedAt: !4556, atomGroup: 68, atomRank: 1)
!4988 = !DILocation(line: 1879, column: 31, scope: !4530, inlinedAt: !4556, atomGroup: 69, atomRank: 1)
!4989 = !DILocation(line: 1880, column: 1, scope: !4530, inlinedAt: !4556)
!4990 = !DILocation(line: 1904, column: 9, scope: !4557)
!4991 = !DILocation(line: 1905, column: 9, scope: !4557)
!4992 = !DILocation(line: 1906, column: 5, scope: !4557)
!4993 = !DILocation(line: 1907, column: 1, scope: !4479, atomGroup: 4, atomRank: 1)
!4994 = !DISubprogram(name: "Port_StoryScenePlacementOwned", scope: !30, file: !30, line: 1891, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4995 = !DISubprogram(name: "BtlColl_UpdateGround", scope: !30, file: !30, line: 137, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4996 = distinct !DISubprogram(name: "BtlChar_UpdateCamera", scope: !30, file: !30, line: 1910, type: !43, scopeLine: 1910, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4997, keyInstructions: true)
!4997 = !{!4998, !4999, !5000, !5004}
!4998 = !DILocalVariable(name: "chr", arg: 1, scope: !4996, file: !30, line: 1910, type: !45)
!4999 = !DILocalVariable(name: "obj", scope: !4996, file: !30, line: 1911, type: !262)
!5000 = !DILocalVariable(name: "__r2l80", scope: !5001, file: !30, line: 1927, type: !370)
!5001 = distinct !DILexicalBlock(scope: !5002, file: !30, line: 1927, column: 10)
!5002 = distinct !DILexicalBlock(scope: !5003, file: !30, line: 1913, column: 33)
!5003 = distinct !DILexicalBlock(scope: !4996, file: !30, line: 1913, column: 9)
!5004 = !DILocalVariable(name: "__r2l81", scope: !5001, file: !30, line: 1927, type: !262)
!5005 = !DILocation(line: 0, scope: !4996)
!5006 = !DILocation(line: 1911, column: 38, scope: !4996, atomGroup: 1, atomRank: 3)
!5007 = !DILocation(line: 1913, column: 10, scope: !5003)
!5008 = !DILocation(line: 1913, column: 10, scope: !5003, atomGroup: 2, atomRank: 2)
!5009 = !DILocation(line: 1913, column: 9, scope: !5003, atomGroup: 2, atomRank: 1)
!5010 = !DILocation(line: 1914, column: 9, scope: !5002)
!5011 = !DILocation(line: 1915, column: 9, scope: !5002)
!5012 = !DILocation(line: 1920, column: 31, scope: !5013, atomGroup: 3, atomRank: 2)
!5013 = distinct !DILexicalBlock(scope: !5002, file: !30, line: 1917, column: 9)
!5014 = !DILocation(line: 1920, column: 24, scope: !5013, atomGroup: 3, atomRank: 1)
!5015 = !DILocation(line: 1921, column: 13, scope: !5013)
!5016 = !DILocation(line: 1922, column: 24, scope: !5013, atomGroup: 4, atomRank: 1)
!5017 = !DILocation(line: 1927, column: 35, scope: !5001)
!5018 = !DILocation(line: 1927, column: 56, scope: !5001)
!5019 = !DILocation(line: 0, scope: !5001)
!5020 = !DILocation(line: 1927, column: 93, scope: !5001)
!5021 = !DILocation(line: 1928, column: 9, scope: !5002)
!5022 = !DILocation(line: 1929, column: 9, scope: !5002)
!5023 = !DILocation(line: 1930, column: 9, scope: !5002)
!5024 = !DILocation(line: 1932, column: 68, scope: !5025)
!5025 = distinct !DILexicalBlock(scope: !5002, file: !30, line: 1932, column: 9)
!5026 = !DILocation(line: 1932, column: 45, scope: !5025)
!5027 = !DILocation(line: 1934, column: 9, scope: !5002)
!5028 = !DILocation(line: 1935, column: 9, scope: !5002)
!5029 = !DILocation(line: 1936, column: 5, scope: !5002)
!5030 = !DILocation(line: 1937, column: 1, scope: !4996, atomGroup: 7, atomRank: 1)
!5031 = !DISubprogram(name: "ChrCam_StartCut", scope: !30, file: !30, line: 134, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5032 = !DISubprogram(name: "ChrCam_UpdateDemo", scope: !30, file: !30, line: 133, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5033 = !DISubprogram(name: "ChrCam_UpdateInput", scope: !30, file: !30, line: 131, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5034 = !DISubprogram(name: "BtlObj_SetMoveVec", scope: !30, file: !30, line: 238, type: !4331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5035 = !DISubprogram(name: "BtlObj_UpdateChains", scope: !30, file: !30, line: 240, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5036 = !DISubprogram(name: "BtlChar_UpdateHead", scope: !30, file: !30, line: 170, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5037 = !DISubprogram(name: "Port_StoryFxFrame", scope: !30, file: !30, line: 1932, type: !698, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5038 = !DISubprogram(name: "BtlFx_UpdateAll", scope: !30, file: !30, line: 153, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5039 = !DISubprogram(name: "BtlObjHit_BuildVolumes", scope: !30, file: !30, line: 233, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5040 = distinct !DISubprogram(name: "BtlChar_UpdateStage10", scope: !30, file: !30, line: 1940, type: !43, scopeLine: 1940, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5041, keyInstructions: true)
!5041 = !{!5042}
!5042 = !DILocalVariable(name: "chr", arg: 1, scope: !5040, file: !30, line: 1940, type: !45)
!5043 = !DILocation(line: 0, scope: !5040)
!5044 = !DILocation(line: 1941, column: 10, scope: !5045)
!5045 = distinct !DILexicalBlock(scope: !5040, file: !30, line: 1941, column: 9)
!5046 = !DILocation(line: 1941, column: 10, scope: !5045, atomGroup: 1, atomRank: 2)
!5047 = !DILocation(line: 1941, column: 9, scope: !5045, atomGroup: 1, atomRank: 1)
!5048 = !DILocation(line: 1942, column: 9, scope: !5049)
!5049 = distinct !DILexicalBlock(scope: !5045, file: !30, line: 1941, column: 33)
!5050 = !DILocation(line: 1943, column: 9, scope: !5049)
!5051 = !DILocation(line: 1944, column: 9, scope: !5049)
!5052 = !DILocation(line: 1945, column: 5, scope: !5049)
!5053 = !DILocation(line: 1946, column: 1, scope: !5040, atomGroup: 2, atomRank: 1)
!5054 = !DISubprogram(name: "BtlPartner_UpdateEvents", scope: !30, file: !30, line: 160, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5055 = !DISubprogram(name: "BtlFx_UpdateAfterHits", scope: !30, file: !30, line: 154, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5056 = distinct !DISubprogram(name: "BtlChar_PostScene", scope: !30, file: !30, line: 1949, type: !43, scopeLine: 1949, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5057, keyInstructions: true)
!5057 = !{!5058, !5059}
!5058 = !DILocalVariable(name: "chr", arg: 1, scope: !5056, file: !30, line: 1949, type: !45)
!5059 = !DILocalVariable(name: "opp", scope: !5056, file: !30, line: 1950, type: !352)
!5060 = !DILocation(line: 0, scope: !5056)
!5061 = !DILocation(line: 1952, column: 9, scope: !5062)
!5062 = distinct !DILexicalBlock(scope: !5056, file: !30, line: 1952, column: 9)
!5063 = !DILocation(line: 1952, column: 9, scope: !5062, atomGroup: 1, atomRank: 2)
!5064 = !DILocation(line: 1952, column: 9, scope: !5062, atomGroup: 1, atomRank: 1)
!5065 = !DILocation(line: 1955, column: 5, scope: !5056)
!5066 = !DILocation(line: 1959, column: 27, scope: !5067, atomGroup: 3, atomRank: 2)
!5067 = distinct !DILexicalBlock(scope: !5056, file: !30, line: 1957, column: 5)
!5068 = !DILocation(line: 1959, column: 20, scope: !5067, atomGroup: 3, atomRank: 1)
!5069 = !DILocation(line: 1960, column: 9, scope: !5067)
!5070 = !DILocation(line: 1961, column: 20, scope: !5067, atomGroup: 4, atomRank: 1)
!5071 = !DILocation(line: 1966, column: 5, scope: !5056)
!5072 = !DILocation(line: 1967, column: 9, scope: !5073)
!5073 = distinct !DILexicalBlock(scope: !5056, file: !30, line: 1967, column: 9)
!5074 = !DILocation(line: 1967, column: 40, scope: !5073)
!5075 = !DILocation(line: 1967, column: 47, scope: !5073, atomGroup: 5, atomRank: 2)
!5076 = !DILocation(line: 0, scope: !5073)
!5077 = !DILocation(line: 1967, column: 47, scope: !5073, atomGroup: 5, atomRank: 1)
!5078 = !DILocation(line: 1968, column: 40, scope: !5079)
!5079 = distinct !DILexicalBlock(scope: !5073, file: !30, line: 1967, column: 56)
!5080 = !DILocation(line: 1968, column: 50, scope: !5079, atomGroup: 6, atomRank: 1)
!5081 = !DILocation(line: 1969, column: 15, scope: !5082)
!5082 = distinct !DILexicalBlock(scope: !5079, file: !30, line: 1969, column: 13)
!5083 = !DILocation(line: 1969, column: 37, scope: !5082)
!5084 = !DILocation(line: 1969, column: 37, scope: !5082, atomGroup: 7, atomRank: 2)
!5085 = !DILocation(line: 1969, column: 45, scope: !5082, atomGroup: 7, atomRank: 1)
!5086 = !DILocation(line: 1969, column: 53, scope: !5082)
!5087 = !DILocation(line: 1969, column: 60, scope: !5082, atomGroup: 8, atomRank: 2)
!5088 = !DILocation(line: 1969, column: 65, scope: !5082, atomGroup: 8, atomRank: 1)
!5089 = !DILocation(line: 1969, column: 73, scope: !5082)
!5090 = !DILocation(line: 1969, column: 80, scope: !5082, atomGroup: 9, atomRank: 2)
!5091 = !DILocation(line: 1969, column: 85, scope: !5082, atomGroup: 9, atomRank: 1)
!5092 = !DILocation(line: 1969, column: 89, scope: !5082)
!5093 = !DILocation(line: 1969, column: 89, scope: !5082, atomGroup: 10, atomRank: 2)
!5094 = !DILocation(line: 1969, column: 85, scope: !5082, atomGroup: 10, atomRank: 1)
!5095 = !DILocation(line: 1975, column: 40, scope: !5096)
!5096 = distinct !DILexicalBlock(scope: !5073, file: !30, line: 1974, column: 12)
!5097 = !DILocation(line: 1975, column: 54, scope: !5096, atomGroup: 13, atomRank: 1)
!5098 = !DILocation(line: 1978, column: 23, scope: !5056)
!5099 = !DILocation(line: 1978, column: 11, scope: !5056, atomGroup: 15, atomRank: 3)
!5100 = !DILocation(line: 1978, column: 11, scope: !5056, atomGroup: 15, atomRank: 2)
!5101 = !DILocation(line: 1979, column: 9, scope: !5102)
!5102 = distinct !DILexicalBlock(scope: !5056, file: !30, line: 1979, column: 9)
!5103 = !DILocation(line: 1979, column: 9, scope: !5102, atomGroup: 16, atomRank: 2)
!5104 = !DILocation(line: 1979, column: 9, scope: !5102, atomGroup: 16, atomRank: 1)
!5105 = !DILocation(line: 1980, column: 14, scope: !5106)
!5106 = distinct !DILexicalBlock(scope: !5107, file: !30, line: 1980, column: 13)
!5107 = distinct !DILexicalBlock(scope: !5102, file: !30, line: 1979, column: 38)
!5108 = !DILocation(line: 1980, column: 14, scope: !5106, atomGroup: 17, atomRank: 2)
!5109 = !DILocation(line: 0, scope: !5106)
!5110 = !DILocation(line: 1980, column: 13, scope: !5106, atomGroup: 17, atomRank: 1)
!5111 = !DILocation(line: 1981, column: 13, scope: !5112)
!5112 = distinct !DILexicalBlock(scope: !5106, file: !30, line: 1980, column: 43)
!5113 = !DILocation(line: 1982, column: 9, scope: !5112)
!5114 = !DILocation(line: 1983, column: 13, scope: !5115)
!5115 = distinct !DILexicalBlock(scope: !5106, file: !30, line: 1982, column: 16)
!5116 = !DILocation(line: 1986, column: 27, scope: !5117)
!5117 = distinct !DILexicalBlock(scope: !5102, file: !30, line: 1985, column: 12)
!5118 = !DILocation(line: 1986, column: 22, scope: !5117)
!5119 = !DILocation(line: 1986, column: 9, scope: !5117)
!5120 = !DILocation(line: 1988, column: 1, scope: !5056, atomGroup: 18, atomRank: 1)
!5121 = !DISubprogram(name: "ChrCam_Update", scope: !30, file: !30, line: 132, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5122 = !DISubprogram(name: "BtlFx_UpdatePostScene", scope: !30, file: !30, line: 155, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5123 = !DISubprogram(name: "BtlParam_GetUnk0", scope: !30, file: !30, line: 225, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5124 = !DISubprogram(name: "BtlChar_GetSnapDelta", scope: !30, file: !30, line: 185, type: !5125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5125 = !DISubroutineType(types: !5126)
!5126 = !{null, !45, !840, !10, !10}
!5127 = !DISubprogram(name: "Vec4_SetZero", scope: !30, file: !30, line: 118, type: !1485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5128 = distinct !DISubprogram(name: "BtlChar_UpdateLate", scope: !30, file: !30, line: 1991, type: !43, scopeLine: 1991, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5129, keyInstructions: true)
!5129 = !{!5130, !5131}
!5130 = !DILocalVariable(name: "chr", arg: 1, scope: !5128, file: !30, line: 1991, type: !45)
!5131 = !DILocalVariable(name: "obj", scope: !5128, file: !30, line: 1992, type: !262)
!5132 = !DILocation(line: 0, scope: !5128)
!5133 = !DILocation(line: 1992, column: 38, scope: !5128, atomGroup: 1, atomRank: 3)
!5134 = !DILocation(line: 1994, column: 9, scope: !5135)
!5135 = distinct !DILexicalBlock(scope: !5128, file: !30, line: 1994, column: 9)
!5136 = !DILocation(line: 1994, column: 9, scope: !5135, atomGroup: 2, atomRank: 2)
!5137 = !DILocation(line: 1994, column: 9, scope: !5135, atomGroup: 2, atomRank: 1)
!5138 = !DILocation(line: 1992, column: 38, scope: !5128, atomGroup: 1, atomRank: 2)
!5139 = !DILocation(line: 1997, column: 5, scope: !5128)
!5140 = !DILocation(line: 1998, column: 5, scope: !5128)
!5141 = !DILocation(line: 1999, column: 5, scope: !5128)
!5142 = !DILocation(line: 2000, column: 5, scope: !5128)
!5143 = !DILocation(line: 2001, column: 5, scope: !5128)
!5144 = !DILocation(line: 2002, column: 9, scope: !5145)
!5145 = distinct !DILexicalBlock(scope: !5128, file: !30, line: 2002, column: 9)
!5146 = !DILocation(line: 2002, column: 9, scope: !5145, atomGroup: 4, atomRank: 2)
!5147 = !DILocation(line: 0, scope: !5145)
!5148 = !DILocation(line: 2002, column: 9, scope: !5145, atomGroup: 4, atomRank: 1)
!5149 = !DILocation(line: 2003, column: 62, scope: !5150, atomGroup: 5, atomRank: 1)
!5150 = distinct !DILexicalBlock(scope: !5145, file: !30, line: 2002, column: 39)
!5151 = !DILocation(line: 2004, column: 9, scope: !5150)
!5152 = !DILocation(line: 2005, column: 9, scope: !5150)
!5153 = !DILocation(line: 2006, column: 9, scope: !5150)
!5154 = !DILocation(line: 2007, column: 9, scope: !5150)
!5155 = !DILocation(line: 2008, column: 5, scope: !5150)
!5156 = !DILocation(line: 2009, column: 62, scope: !5157, atomGroup: 6, atomRank: 1)
!5157 = distinct !DILexicalBlock(scope: !5145, file: !30, line: 2008, column: 12)
!5158 = !DILocation(line: 2011, column: 1, scope: !5128, atomGroup: 7, atomRank: 1)
!5159 = !DISubprogram(name: "BtlFx_UpdateLate", scope: !30, file: !30, line: 156, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5160 = !DISubprogram(name: "BtlChar_StopVoiceOnFlag", scope: !30, file: !30, line: 211, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5161 = !DISubprogram(name: "BtlCharSnd_PlayTechSounds", scope: !30, file: !30, line: 194, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5162 = !DISubprogram(name: "BtlMove_UpdateAnimVoice", scope: !30, file: !30, line: 213, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5163 = !DISubprogram(name: "BtlStat_ClearFrameMods", scope: !30, file: !30, line: 122, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5164 = !DISubprogram(name: "BtlStat_SetFrameMod", scope: !30, file: !30, line: 124, type: !5165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5165 = !DISubroutineType(types: !5166)
!5166 = !{null, !45, !10, !10, !10}
!5167 = distinct !DISubprogram(name: "BtlChar_EndFrame", scope: !30, file: !30, line: 2014, type: !43, scopeLine: 2014, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5168, keyInstructions: true)
!5168 = !{!5169, !5170}
!5169 = !DILocalVariable(name: "chr", arg: 1, scope: !5167, file: !30, line: 2014, type: !45)
!5170 = !DILocalVariable(name: "pose", scope: !5167, file: !30, line: 2015, type: !5171)
!5171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 32)
!5172 = !DILocation(line: 0, scope: !5167)
!5173 = !DILocation(line: 2015, column: 40, scope: !5167, atomGroup: 1, atomRank: 3)
!5174 = !DILocation(line: 2017, column: 9, scope: !5175)
!5175 = distinct !DILexicalBlock(scope: !5167, file: !30, line: 2017, column: 9)
!5176 = !DILocation(line: 2017, column: 9, scope: !5175, atomGroup: 2, atomRank: 2)
!5177 = !DILocation(line: 2017, column: 9, scope: !5175, atomGroup: 2, atomRank: 1)
!5178 = !DILocation(line: 2015, column: 40, scope: !5167, atomGroup: 1, atomRank: 2)
!5179 = !DILocation(line: 2021, column: 5, scope: !5167)
!5180 = !DILocation(line: 2023, column: 5, scope: !5167)
!5181 = !DILocation(line: 2024, column: 10, scope: !5182)
!5182 = distinct !DILexicalBlock(scope: !5167, file: !30, line: 2024, column: 9)
!5183 = !DILocation(line: 2024, column: 10, scope: !5182, atomGroup: 4, atomRank: 2)
!5184 = !DILocation(line: 0, scope: !5182)
!5185 = !DILocation(line: 2024, column: 9, scope: !5182, atomGroup: 4, atomRank: 1)
!5186 = !DILocation(line: 2025, column: 9, scope: !5187)
!5187 = distinct !DILexicalBlock(scope: !5182, file: !30, line: 2024, column: 39)
!5188 = !DILocation(line: 2026, column: 9, scope: !5187)
!5189 = !DILocation(line: 2027, column: 5, scope: !5187)
!5190 = !DILocation(line: 2028, column: 9, scope: !5191)
!5191 = distinct !DILexicalBlock(scope: !5182, file: !30, line: 2027, column: 12)
!5192 = !DILocation(line: 2029, column: 9, scope: !5191)
!5193 = !DILocation(line: 2031, column: 5, scope: !5167)
!5194 = !DILocation(line: 2032, column: 5, scope: !5167)
!5195 = !DILocation(line: 2033, column: 5, scope: !5167)
!5196 = !DILocation(line: 2034, column: 1, scope: !5167)
!5197 = !DILocation(line: 2034, column: 1, scope: !5167, atomGroup: 5, atomRank: 1)
!5198 = !DISubprogram(name: "BtlChar_GetMoveSince", scope: !30, file: !30, line: 186, type: !5199, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5199 = !DISubroutineType(types: !5200)
!5200 = !{null, !45, !840, !10}
!5201 = !DISubprogram(name: "BtlChar_UpdateVibration", scope: !30, file: !30, line: 210, type: !43, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5202 = distinct !DISubprogram(name: "BtlChar_AllocAll", scope: !30, file: !30, line: 2037, type: !3752, scopeLine: 2037, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5203, keyInstructions: true)
!5203 = !{!5204}
!5204 = !DILocalVariable(name: "count", arg: 1, scope: !5202, file: !30, line: 2037, type: !10)
!5205 = !DILocation(line: 0, scope: !5202)
!5206 = !DILocation(line: 2038, column: 17, scope: !5202, atomGroup: 1, atomRank: 3)
!5207 = !DILocation(line: 2038, column: 17, scope: !5202, atomGroup: 1, atomRank: 2)
!5208 = !DILocation(line: 2038, column: 15, scope: !5202, atomGroup: 1, atomRank: 1)
!5209 = !DILocation(line: 2039, column: 5, scope: !5202)
!5210 = !DILocation(line: 2040, column: 41, scope: !5202)
!5211 = !DILocation(line: 2040, column: 24, scope: !5202, atomGroup: 2, atomRank: 3)
!5212 = !DILocation(line: 2040, column: 24, scope: !5202, atomGroup: 2, atomRank: 2)
!5213 = !DILocation(line: 2040, column: 5, scope: !5202)
!5214 = !DILocation(line: 2040, column: 16, scope: !5202)
!5215 = !DILocation(line: 2040, column: 22, scope: !5202, atomGroup: 2, atomRank: 1)
!5216 = !DILocation(line: 2041, column: 12, scope: !5202)
!5217 = !DILocation(line: 2041, column: 23, scope: !5202)
!5218 = !DILocation(line: 2041, column: 5, scope: !5202)
!5219 = !DILocation(line: 2042, column: 40, scope: !5202)
!5220 = !DILocation(line: 2042, column: 23, scope: !5202, atomGroup: 3, atomRank: 3)
!5221 = !DILocation(line: 2042, column: 23, scope: !5202, atomGroup: 3, atomRank: 2)
!5222 = !DILocation(line: 2042, column: 5, scope: !5202)
!5223 = !DILocation(line: 2042, column: 16, scope: !5202)
!5224 = !DILocation(line: 2042, column: 21, scope: !5202, atomGroup: 3, atomRank: 1)
!5225 = !DILocation(line: 2043, column: 12, scope: !5202)
!5226 = !DILocation(line: 2043, column: 23, scope: !5202)
!5227 = !DILocation(line: 2043, column: 5, scope: !5202)
!5228 = !DILocation(line: 2044, column: 23, scope: !5202, atomGroup: 4, atomRank: 3)
!5229 = !DILocation(line: 2044, column: 23, scope: !5202, atomGroup: 4, atomRank: 2)
!5230 = !DILocation(line: 2044, column: 5, scope: !5202)
!5231 = !DILocation(line: 2044, column: 16, scope: !5202)
!5232 = !DILocation(line: 2044, column: 21, scope: !5202, atomGroup: 4, atomRank: 1)
!5233 = !DILocation(line: 2045, column: 12, scope: !5202)
!5234 = !DILocation(line: 2045, column: 23, scope: !5202)
!5235 = !DILocation(line: 2045, column: 5, scope: !5202)
!5236 = !DILocation(line: 2046, column: 5, scope: !5202)
!5237 = !DILocation(line: 2046, column: 22, scope: !5202, atomGroup: 5, atomRank: 1)
!5238 = !DILocation(line: 2047, column: 50, scope: !5202)
!5239 = !DILocation(line: 2047, column: 62, scope: !5202)
!5240 = !DILocation(line: 2047, column: 73, scope: !5202)
!5241 = !DILocation(line: 2047, column: 123, scope: !5202)
!5242 = !DILocation(line: 2047, column: 71, scope: !5202, atomGroup: 6, atomRank: 2)
!5243 = !DILocation(line: 2047, column: 5, scope: !5202)
!5244 = !DILocation(line: 2047, column: 16, scope: !5202)
!5245 = !DILocation(line: 2047, column: 23, scope: !5202, atomGroup: 6, atomRank: 1)
!5246 = !DILocation(line: 2048, column: 50, scope: !5202)
!5247 = !DILocation(line: 2048, column: 62, scope: !5202)
!5248 = !DILocation(line: 2048, column: 73, scope: !5202)
!5249 = !DILocation(line: 2048, column: 123, scope: !5202)
!5250 = !DILocation(line: 2048, column: 71, scope: !5202, atomGroup: 7, atomRank: 2)
!5251 = !DILocation(line: 2048, column: 5, scope: !5202)
!5252 = !DILocation(line: 2048, column: 23, scope: !5202, atomGroup: 7, atomRank: 1)
!5253 = !DILocation(line: 2049, column: 50, scope: !5202)
!5254 = !DILocation(line: 2049, column: 62, scope: !5202)
!5255 = !DILocation(line: 2049, column: 73, scope: !5202)
!5256 = !DILocation(line: 2049, column: 123, scope: !5202)
!5257 = !DILocation(line: 2049, column: 71, scope: !5202, atomGroup: 8, atomRank: 2)
!5258 = !DILocation(line: 2049, column: 5, scope: !5202)
!5259 = !DILocation(line: 2049, column: 23, scope: !5202, atomGroup: 8, atomRank: 1)
!5260 = !DILocation(line: 2050, column: 50, scope: !5202)
!5261 = !DILocation(line: 2050, column: 62, scope: !5202)
!5262 = !DILocation(line: 2050, column: 73, scope: !5202)
!5263 = !DILocation(line: 2050, column: 123, scope: !5202)
!5264 = !DILocation(line: 2050, column: 71, scope: !5202, atomGroup: 9, atomRank: 2)
!5265 = !DILocation(line: 2050, column: 5, scope: !5202)
!5266 = !DILocation(line: 2050, column: 23, scope: !5202, atomGroup: 9, atomRank: 1)
!5267 = !DILocation(line: 2051, column: 50, scope: !5202)
!5268 = !DILocation(line: 2051, column: 62, scope: !5202)
!5269 = !DILocation(line: 2051, column: 73, scope: !5202)
!5270 = !DILocation(line: 2051, column: 123, scope: !5202)
!5271 = !DILocation(line: 2051, column: 71, scope: !5202, atomGroup: 10, atomRank: 2)
!5272 = !DILocation(line: 2051, column: 5, scope: !5202)
!5273 = !DILocation(line: 2051, column: 23, scope: !5202, atomGroup: 10, atomRank: 1)
!5274 = !DILocation(line: 2052, column: 50, scope: !5202)
!5275 = !DILocation(line: 2052, column: 62, scope: !5202)
!5276 = !DILocation(line: 2052, column: 73, scope: !5202)
!5277 = !DILocation(line: 2052, column: 123, scope: !5202)
!5278 = !DILocation(line: 2052, column: 71, scope: !5202, atomGroup: 11, atomRank: 2)
!5279 = !DILocation(line: 2052, column: 5, scope: !5202)
!5280 = !DILocation(line: 2052, column: 23, scope: !5202, atomGroup: 11, atomRank: 1)
!5281 = !DILocation(line: 2055, column: 34, scope: !5282)
!5282 = distinct !DILexicalBlock(scope: !5202, file: !30, line: 2054, column: 5)
!5283 = !DILocation(line: 2055, column: 74, scope: !5282)
!5284 = !DILocation(line: 2055, column: 91, scope: !5282)
!5285 = !DILocation(line: 2055, column: 131, scope: !5282)
!5286 = !DILocation(line: 2055, column: 52, scope: !5282)
!5287 = !DILocation(line: 2055, column: 7, scope: !5282)
!5288 = !DILocation(line: 2056, column: 106, scope: !5289)
!5289 = distinct !DILexicalBlock(scope: !5202, file: !30, line: 2056, column: 5)
!5290 = !DILocation(line: 2056, column: 146, scope: !5289)
!5291 = !DILocation(line: 2056, column: 163, scope: !5289)
!5292 = !DILocation(line: 2056, column: 203, scope: !5289)
!5293 = !DILocation(line: 2056, column: 124, scope: !5289)
!5294 = !DILocation(line: 2056, column: 76, scope: !5289, atomGroup: 12, atomRank: 3)
!5295 = !DILocation(line: 2056, column: 76, scope: !5289, atomGroup: 12, atomRank: 2)
!5296 = !DILocation(line: 2056, column: 58, scope: !5289)
!5297 = !DILocation(line: 2056, column: 75, scope: !5289, atomGroup: 12, atomRank: 1)
!5298 = !DILocation(line: 2058, column: 5, scope: !5202)
!5299 = !DILocation(line: 2059, column: 5, scope: !5202)
!5300 = !DILocation(line: 2060, column: 1, scope: !5202, atomGroup: 13, atomRank: 1)
!5301 = !DISubprogram(name: "Heap_Alloc", scope: !5302, file: !5302, line: 23, type: !5303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5302 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!5303 = !DISubroutineType(types: !5304)
!5304 = !{!840, !10, !6, !10, !10}
!5305 = !DISubprogram(name: "Port_Beta8ApplyMemberStats", scope: !30, file: !30, line: 2054, type: !1697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5306 = !DISubprogram(name: "Port_Beta8MultiverseGaugeRows", scope: !30, file: !30, line: 2056, type: !5307, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5307 = !DISubroutineType(types: !5308)
!5308 = !{!612, !612, !11}
!5309 = distinct !DIAssignID()
!5310 = !DILocation(line: 0, scope: !416)
!5311 = distinct !DIAssignID()
!5312 = distinct !DIAssignID()
!5313 = !DILocation(line: 2077, column: 53, scope: !5314)
!5314 = distinct !DILexicalBlock(scope: !401, file: !30, line: 2077, column: 5)
!5315 = !DILocation(line: 2080, column: 74, scope: !5316)
!5316 = distinct !DILexicalBlock(scope: !401, file: !30, line: 2080, column: 5)
!5317 = !DILocation(line: 2080, column: 98, scope: !5316)
!5318 = !DILocation(line: 2080, column: 159, scope: !5319)
!5319 = distinct !DILexicalBlock(scope: !5316, file: !30, line: 2080, column: 121)
!5320 = !DILocation(line: 2080, column: 224, scope: !5321)
!5321 = distinct !DILexicalBlock(scope: !5319, file: !30, line: 2080, column: 180)
!5322 = !DILocation(line: 2080, column: 289, scope: !5323)
!5323 = distinct !DILexicalBlock(scope: !5316, file: !30, line: 2080, column: 253)
!5324 = !DILocation(line: 2080, column: 345, scope: !5325)
!5325 = distinct !DILexicalBlock(scope: !5316, file: !30, line: 2080, column: 309)
!5326 = !DILocation(line: 2080, column: 404, scope: !5327)
!5327 = distinct !DILexicalBlock(scope: !5325, file: !30, line: 2080, column: 364)
!5328 = !DILocation(line: 0, scope: !401)
!5329 = !DILocation(line: 2086, column: 21, scope: !5330)
!5330 = distinct !DILexicalBlock(scope: !401, file: !30, line: 2086, column: 5)
!5331 = !DILocation(line: 2086, column: 19, scope: !5330, atomGroup: 540, atomRank: 1)
!5332 = !DILocation(line: 2086, column: 5, scope: !401, atomGroup: 541, atomRank: 1)
!5333 = !DILocation(line: 2087, column: 28, scope: !5334)
!5334 = distinct !DILexicalBlock(scope: !5330, file: !30, line: 2086, column: 46)
!5335 = !DILocation(line: 2087, column: 9, scope: !5334)
!5336 = !DILocation(line: 2086, column: 42, scope: !5330, atomGroup: 4, atomRank: 2)
!5337 = !DILocation(line: 2086, column: 19, scope: !5330, atomGroup: 2, atomRank: 1)
!5338 = !DILocation(line: 2086, column: 5, scope: !401, atomGroup: 3, atomRank: 1)
!5339 = distinct !{!5339, !5340, !5341}
!5340 = !DILocation(line: 2086, column: 5, scope: !401)
!5341 = !DILocation(line: 2088, column: 5, scope: !401)
!5342 = !DILocation(line: 2090, column: 76, scope: !5343)
!5343 = distinct !DILexicalBlock(scope: !401, file: !30, line: 2090, column: 5)
!5344 = !DILocation(line: 2090, column: 102, scope: !5343)
!5345 = !DILocation(line: 2092, column: 5, scope: !401)
!5346 = !DILocation(line: 2092, column: 16, scope: !401)
!5347 = !DILocation(line: 2092, column: 22, scope: !401, atomGroup: 6, atomRank: 1)
!5348 = !DILocation(line: 2093, column: 5, scope: !401)
!5349 = !DILocation(line: 2093, column: 16, scope: !401)
!5350 = !DILocation(line: 2093, column: 22, scope: !401, atomGroup: 7, atomRank: 1)
!5351 = !DILocation(line: 2094, column: 5, scope: !401)
!5352 = !DILocation(line: 2094, column: 16, scope: !401)
!5353 = !DILocation(line: 2094, column: 22, scope: !401, atomGroup: 8, atomRank: 1)
!5354 = !DILocation(line: 2095, column: 5, scope: !401)
!5355 = !DILocation(line: 2095, column: 16, scope: !401)
!5356 = !DILocation(line: 2095, column: 22, scope: !401, atomGroup: 9, atomRank: 1)
!5357 = !DILocation(line: 2096, column: 12, scope: !401)
!5358 = !DILocation(line: 2096, column: 23, scope: !401)
!5359 = !DILocation(line: 2096, column: 5, scope: !401)
!5360 = !DILocation(line: 2097, column: 12, scope: !401)
!5361 = !DILocation(line: 2097, column: 23, scope: !401)
!5362 = !DILocation(line: 2097, column: 5, scope: !401)
!5363 = !DILocation(line: 2098, column: 12, scope: !401)
!5364 = !DILocation(line: 2098, column: 23, scope: !401)
!5365 = !DILocation(line: 2098, column: 5, scope: !401)
!5366 = !DILocation(line: 2099, column: 5, scope: !401)
!5367 = !DILocation(line: 2099, column: 16, scope: !401)
!5368 = !DILocation(line: 2099, column: 23, scope: !401, atomGroup: 10, atomRank: 1)
!5369 = !DILocation(line: 2100, column: 31, scope: !409)
!5370 = !DILocation(line: 2100, column: 50, scope: !409, atomGroup: 11, atomRank: 2)
!5371 = !DILocation(line: 0, scope: !409)
!5372 = !DILocation(line: 2100, column: 84, scope: !409)
!5373 = !DILocation(line: 2100, column: 95, scope: !409)
!5374 = !DILocation(line: 2100, column: 95, scope: !409, atomGroup: 12, atomRank: 2)
!5375 = !DILocation(line: 2100, column: 110, scope: !409)
!5376 = !DILocation(line: 2100, column: 103, scope: !409)
!5377 = !DILocation(line: 2101, column: 5, scope: !401)
!5378 = !DILocation(line: 2102, column: 5, scope: !401)
!5379 = !DILocation(line: 2103, column: 21, scope: !414)
!5380 = !DILocation(line: 2103, column: 19, scope: !414, atomGroup: 546, atomRank: 1)
!5381 = !DILocation(line: 2103, column: 5, scope: !401, atomGroup: 547, atomRank: 1)
!5382 = !DILocation(line: 2104, column: 15, scope: !413, atomGroup: 16, atomRank: 3)
!5383 = !DILocation(line: 2104, column: 15, scope: !413, atomGroup: 16, atomRank: 2)
!5384 = !DILocation(line: 2105, column: 19, scope: !413, atomGroup: 17, atomRank: 1)
!5385 = !DILocation(line: 2106, column: 15, scope: !413, atomGroup: 18, atomRank: 2)
!5386 = !DILocation(line: 2107, column: 14, scope: !413)
!5387 = !DILocation(line: 2107, column: 20, scope: !413, atomGroup: 19, atomRank: 1)
!5388 = !DILocation(line: 2108, column: 14, scope: !413)
!5389 = !DILocation(line: 2108, column: 18, scope: !413, atomGroup: 20, atomRank: 1)
!5390 = !DILocation(line: 2110, column: 15, scope: !5391, atomGroup: 21, atomRank: 2)
!5391 = distinct !DILexicalBlock(scope: !413, file: !30, line: 2110, column: 13)
!5392 = !DILocation(line: 2110, column: 15, scope: !5391, atomGroup: 21, atomRank: 1)
!5393 = !DILocation(line: 2115, column: 24, scope: !5394, atomGroup: 22, atomRank: 1)
!5394 = distinct !DILexicalBlock(scope: !5391, file: !30, line: 2110, column: 21)
!5395 = !DILocation(line: 2116, column: 33, scope: !5396)
!5396 = distinct !DILexicalBlock(scope: !5394, file: !30, line: 2116, column: 17)
!5397 = !DILocation(line: 2116, column: 17, scope: !5396)
!5398 = !DILocation(line: 2116, column: 38, scope: !5396, atomGroup: 23, atomRank: 2)
!5399 = !DILocation(line: 2116, column: 38, scope: !5396, atomGroup: 23, atomRank: 1)
!5400 = !DILocation(line: 2117, column: 28, scope: !5401, atomGroup: 24, atomRank: 2)
!5401 = distinct !DILexicalBlock(scope: !5396, file: !30, line: 2116, column: 44)
!5402 = !DILocation(line: 2117, column: 26, scope: !5401, atomGroup: 24, atomRank: 1)
!5403 = !DILocation(line: 2118, column: 13, scope: !5401)
!5404 = !DILocation(line: 2121, column: 9, scope: !413)
!5405 = !DILocation(line: 2122, column: 9, scope: !413)
!5406 = !DILocation(line: 2124, column: 116, scope: !412, atomGroup: 25, atomRank: 3)
!5407 = !DILocation(line: 2124, column: 116, scope: !412, atomGroup: 25, atomRank: 2)
!5408 = !DILocation(line: 0, scope: !412)
!5409 = !DILocation(line: 2125, column: 13, scope: !5410)
!5410 = distinct !DILexicalBlock(scope: !412, file: !30, line: 2125, column: 13)
!5411 = !DILocation(line: 2125, column: 13, scope: !5410, atomGroup: 26, atomRank: 2)
!5412 = !DILocation(line: 2125, column: 13, scope: !5410, atomGroup: 26, atomRank: 1)
!5413 = !DILocation(line: 2125, column: 47, scope: !5410)
!5414 = !DILocation(line: 2125, column: 44, scope: !5410, atomGroup: 28, atomRank: 1)
!5415 = !DILocation(line: 2125, column: 43, scope: !5410, atomGroup: 27, atomRank: 1)
!5416 = !DILocation(line: 2125, column: 34, scope: !5410)
!5417 = !DILocation(line: 2129, column: 57, scope: !416)
!5418 = !DILocation(line: 2130, column: 14, scope: !422)
!5419 = !DILocation(line: 2130, column: 14, scope: !422, atomGroup: 29, atomRank: 2)
!5420 = !DILocation(line: 2130, column: 14, scope: !422, atomGroup: 29, atomRank: 1)
!5421 = !DILocation(line: 2130, column: 111, scope: !421, atomGroup: 30, atomRank: 3)
!5422 = !DILocation(line: 2130, column: 111, scope: !421, atomGroup: 30, atomRank: 2)
!5423 = !DILocation(line: 0, scope: !421)
!5424 = !DILocation(line: 2130, column: 162, scope: !421)
!5425 = !DILocation(line: 2130, column: 148, scope: !421)
!5426 = !DILocation(line: 2130, column: 172, scope: !421)
!5427 = !DILocation(line: 2130, column: 171, scope: !421)
!5428 = !DILocation(line: 2130, column: 174, scope: !421, atomGroup: 31, atomRank: 2)
!5429 = !DILocation(line: 2131, column: 16, scope: !421)
!5430 = !DILocation(line: 2131, column: 26, scope: !421, atomGroup: 32, atomRank: 2)
!5431 = !DILocation(line: 2131, column: 36, scope: !5432, atomGroup: 33, atomRank: 1)
!5432 = distinct !DILexicalBlock(scope: !421, file: !30, line: 2131, column: 35)
!5433 = !DILocation(line: 2131, column: 55, scope: !5434, atomGroup: 35, atomRank: 1)
!5434 = distinct !DILexicalBlock(scope: !421, file: !30, line: 2131, column: 54)
!5435 = !DILocation(line: 2131, column: 93, scope: !421, atomGroup: 37, atomRank: 2)
!5436 = !DILocation(line: 2131, column: 92, scope: !421, atomGroup: 37, atomRank: 1)
!5437 = !DILocation(line: 2131, column: 109, scope: !421, atomGroup: 38, atomRank: 1)
!5438 = !DILocation(line: 2132, column: 35, scope: !425)
!5439 = !DILocation(line: 2132, column: 54, scope: !425)
!5440 = !DILocation(line: 2132, column: 53, scope: !425, atomGroup: 42, atomRank: 2)
!5441 = !DILocation(line: 0, scope: !425)
!5442 = !DILocation(line: 2132, column: 97, scope: !5443)
!5443 = distinct !DILexicalBlock(scope: !5444, file: !30, line: 2132, column: 97)
!5444 = distinct !DILexicalBlock(scope: !425, file: !30, line: 2132, column: 58)
!5445 = !DILocation(line: 2132, column: 116, scope: !5443, atomGroup: 43, atomRank: 1)
!5446 = !DILocation(line: 2132, column: 146, scope: !425, atomGroup: 46, atomRank: 1)
!5447 = !DILocation(line: 2132, column: 145, scope: !425, atomGroup: 45, atomRank: 1)
!5448 = !DILocation(line: 2132, column: 53, scope: !425, atomGroup: 548, atomRank: 2)
!5449 = !DILocation(line: 2132, column: 116, scope: !5443, atomGroup: 549, atomRank: 1)
!5450 = !DILocation(line: 2132, column: 146, scope: !425, atomGroup: 550, atomRank: 1)
!5451 = !DILocation(line: 2132, column: 145, scope: !425, atomGroup: 551, atomRank: 1)
!5452 = !DILocation(line: 2132, column: 53, scope: !425, atomGroup: 555, atomRank: 2)
!5453 = !DILocation(line: 2132, column: 116, scope: !5443, atomGroup: 556, atomRank: 1)
!5454 = !DILocation(line: 2132, column: 146, scope: !425, atomGroup: 557, atomRank: 1)
!5455 = !DILocation(line: 2132, column: 145, scope: !425, atomGroup: 558, atomRank: 1)
!5456 = !DILocation(line: 2133, column: 19, scope: !428)
!5457 = !DILocation(line: 2133, column: 32, scope: !428)
!5458 = !DILocation(line: 2133, column: 31, scope: !428, atomGroup: 50, atomRank: 2)
!5459 = !DILocation(line: 0, scope: !428)
!5460 = !DILocation(line: 2133, column: 75, scope: !5461)
!5461 = distinct !DILexicalBlock(scope: !5462, file: !30, line: 2133, column: 75)
!5462 = distinct !DILexicalBlock(scope: !428, file: !30, line: 2133, column: 36)
!5463 = !DILocation(line: 2133, column: 94, scope: !5461, atomGroup: 51, atomRank: 1)
!5464 = !DILocation(line: 2133, column: 118, scope: !428, atomGroup: 54, atomRank: 1)
!5465 = !DILocation(line: 2133, column: 117, scope: !428, atomGroup: 53, atomRank: 1)
!5466 = !DILocation(line: 2134, column: 38, scope: !430, atomGroup: 56, atomRank: 2)
!5467 = !DILocation(line: 0, scope: !430)
!5468 = !DILocation(line: 2134, column: 67, scope: !430, atomGroup: 57, atomRank: 2)
!5469 = !DILocation(line: 2134, column: 99, scope: !430, atomGroup: 58, atomRank: 2)
!5470 = !DILocation(line: 2134, column: 249, scope: !430, atomGroup: 61, atomRank: 2)
!5471 = !DILocation(line: 2134, column: 271, scope: !430)
!5472 = !DILocation(line: 2134, column: 337, scope: !421)
!5473 = !DILocation(line: 2134, column: 338, scope: !412)
!5474 = !DILocation(line: 2135, column: 52, scope: !451)
!5475 = !DILocation(line: 2135, column: 52, scope: !451, atomGroup: 62, atomRank: 2)
!5476 = !DILocation(line: 2135, column: 52, scope: !451, atomGroup: 62, atomRank: 1)
!5477 = !DILocation(line: 2135, column: 144, scope: !450, atomGroup: 63, atomRank: 3)
!5478 = !DILocation(line: 2135, column: 144, scope: !450, atomGroup: 63, atomRank: 2)
!5479 = !DILocation(line: 0, scope: !450)
!5480 = !DILocation(line: 2135, column: 202, scope: !455)
!5481 = !DILocation(line: 0, scope: !455)
!5482 = !DILocation(line: 2135, column: 243, scope: !455, atomGroup: 69, atomRank: 1)
!5483 = !DILocation(line: 2135, column: 242, scope: !455, atomGroup: 68, atomRank: 1)
!5484 = !DILocation(line: 2135, column: 243, scope: !455, atomGroup: 562, atomRank: 1)
!5485 = !DILocation(line: 2135, column: 242, scope: !455, atomGroup: 563, atomRank: 1)
!5486 = !DILocation(line: 2135, column: 243, scope: !455, atomGroup: 567, atomRank: 1)
!5487 = !DILocation(line: 2135, column: 242, scope: !455, atomGroup: 568, atomRank: 1)
!5488 = !DILocation(line: 2135, column: 243, scope: !455, atomGroup: 572, atomRank: 1)
!5489 = !DILocation(line: 2135, column: 242, scope: !455, atomGroup: 573, atomRank: 1)
!5490 = !DILocation(line: 2135, column: 291, scope: !458)
!5491 = !DILocation(line: 2135, column: 291, scope: !458, atomGroup: 72, atomRank: 2)
!5492 = !DILocation(line: 0, scope: !458)
!5493 = !DILocation(line: 2135, column: 329, scope: !458, atomGroup: 73, atomRank: 2)
!5494 = !DILocation(line: 2135, column: 468, scope: !458, atomGroup: 75, atomRank: 2)
!5495 = !DILocation(line: 2135, column: 490, scope: !458)
!5496 = !DILocation(line: 2135, column: 538, scope: !450)
!5497 = !DILocation(line: 2136, column: 36, scope: !463)
!5498 = !DILocation(line: 2136, column: 62, scope: !463, atomGroup: 76, atomRank: 2)
!5499 = !DILocation(line: 0, scope: !463)
!5500 = !DILocation(line: 2136, column: 97, scope: !463)
!5501 = !DILocation(line: 2103, column: 42, scope: !414, atomGroup: 78, atomRank: 2)
!5502 = !DILocation(line: 2103, column: 19, scope: !414, atomGroup: 14, atomRank: 1)
!5503 = !DILocation(line: 2103, column: 5, scope: !401, atomGroup: 15, atomRank: 1)
!5504 = distinct !{!5504, !5505, !5506}
!5505 = !DILocation(line: 2103, column: 5, scope: !401)
!5506 = !DILocation(line: 2138, column: 5, scope: !401)
!5507 = !DILocation(line: 2139, column: 1, scope: !401, atomGroup: 80, atomRank: 1)
!5508 = !DISubprogram(name: "BtlCharSnd_Init", scope: !30, file: !30, line: 191, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5509 = distinct !DISubprogram(name: "BtlChar_FreeAll", scope: !30, file: !30, line: 2063, type: !402, scopeLine: 2063, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!5510 = !DILocation(line: 2065, column: 53, scope: !5511)
!5511 = distinct !DILexicalBlock(scope: !5509, file: !30, line: 2065, column: 5)
!5512 = !DILocation(line: 2067, column: 15, scope: !5509)
!5513 = !DILocation(line: 2067, column: 26, scope: !5509)
!5514 = !DILocation(line: 2067, column: 5, scope: !5509)
!5515 = !DILocation(line: 2068, column: 15, scope: !5509)
!5516 = !DILocation(line: 2068, column: 26, scope: !5509)
!5517 = !DILocation(line: 2068, column: 5, scope: !5509)
!5518 = !DILocation(line: 2069, column: 15, scope: !5509)
!5519 = !DILocation(line: 2069, column: 26, scope: !5509)
!5520 = !DILocation(line: 2069, column: 5, scope: !5509)
!5521 = !DILocation(line: 2070, column: 15, scope: !5509)
!5522 = !DILocation(line: 2070, column: 5, scope: !5509)
!5523 = !DILocation(line: 2071, column: 15, scope: !5509, atomGroup: 1, atomRank: 1)
!5524 = !DILocation(line: 2072, column: 1, scope: !5509, atomGroup: 2, atomRank: 1)
!5525 = !DISubprogram(name: "Port_StorySbcReleaseRetained", scope: !30, file: !30, line: 2065, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5526 = !DISubprogram(name: "Heap_Free", scope: !5302, file: !5302, line: 24, type: !1485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5527 = !DISubprogram(name: "Port_FusionClockReset", scope: !30, file: !30, line: 2080, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5528 = !DISubprogram(name: "Port_ExtraRoundReset", scope: !30, file: !30, line: 2080, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5529 = !DISubprogram(name: "Port_TakeoverReset", scope: !30, file: !30, line: 2080, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5530 = !DISubprogram(name: "Port_TrainingHealthReset", scope: !30, file: !30, line: 2080, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5531 = !DISubprogram(name: "Port_AssistReset", scope: !30, file: !30, line: 2080, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5532 = !DISubprogram(name: "Port_ReviveReset", scope: !30, file: !30, line: 2080, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5533 = !DISubprogram(name: "Port_CpuTacticsReset", scope: !30, file: !30, line: 2080, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5534 = !DISubprogram(name: "Port_ScenarioRoundReset", scope: !30, file: !30, line: 2090, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5535 = !DISubprogram(name: "Port_StoryCombatReset", scope: !30, file: !30, line: 2090, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5536 = !DISubprogram(name: "BtlChange_Reset", scope: !30, file: !30, line: 161, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5537 = !DISubprogram(name: "BtlReplay_ResetViewer", scope: !30, file: !30, line: 188, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5538 = !DISubprogram(name: "BattleSide_GetPad", scope: !822, file: !822, line: 171, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5539 = !DISubprogram(name: "Port_StoryChapter", scope: !30, file: !30, line: 2132, type: !341, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5540 = !DISubprogram(name: "__acrt_iob_func", scope: !438, file: !438, line: 80, type: !5541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5541 = !DISubroutineType(types: !5542)
!5542 = !{!436, !8}
!5543 = !DISubprogram(name: "fprintf", scope: !438, file: !438, line: 561, type: !5544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5544 = !DISubroutineType(types: !5545)
!5545 = !{!11, !5546, !5547, null}
!5546 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !436)
!5547 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !643)
!5548 = !DISubprogram(name: "Port_ScenarioBossBuff", scope: !30, file: !30, line: 2135, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5549 = distinct !DISubprogram(name: "BtlChars_OnModelLoaded", scope: !30, file: !30, line: 2142, type: !3752, scopeLine: 2142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5550, keyInstructions: true)
!5550 = !{!5551, !5552}
!5551 = !DILocalVariable(name: "side", arg: 1, scope: !5549, file: !30, line: 2142, type: !10)
!5552 = !DILocalVariable(name: "chr", scope: !5549, file: !30, line: 2143, type: !352)
!5553 = !DILocation(line: 0, scope: !5549)
!5554 = !DILocation(line: 2143, column: 38, scope: !5549, atomGroup: 1, atomRank: 3)
!5555 = !DILocation(line: 2143, column: 38, scope: !5549, atomGroup: 1, atomRank: 2)
!5556 = !DILocation(line: 2145, column: 13, scope: !5557, atomGroup: 2, atomRank: 2)
!5557 = distinct !DILexicalBlock(scope: !5549, file: !30, line: 2145, column: 9)
!5558 = !DILocation(line: 2145, column: 13, scope: !5557, atomGroup: 2, atomRank: 1)
!5559 = !DILocation(line: 2146, column: 9, scope: !5560)
!5560 = distinct !DILexicalBlock(scope: !5557, file: !30, line: 2145, column: 19)
!5561 = !DILocation(line: 2151, column: 13, scope: !5562)
!5562 = distinct !DILexicalBlock(scope: !5563, file: !30, line: 2151, column: 13)
!5563 = distinct !DILexicalBlock(scope: !5560, file: !30, line: 2150, column: 9)
!5564 = !DILocation(line: 2151, column: 13, scope: !5562, atomGroup: 3, atomRank: 2)
!5565 = !DILocation(line: 2151, column: 36, scope: !5562, atomGroup: 3, atomRank: 1)
!5566 = !DILocation(line: 2151, column: 38, scope: !5562)
!5567 = !DILocation(line: 2151, column: 38, scope: !5562, atomGroup: 4, atomRank: 2)
!5568 = !DILocation(line: 2151, column: 36, scope: !5562, atomGroup: 4, atomRank: 1)
!5569 = !DILocation(line: 2151, column: 66, scope: !5562)
!5570 = !DILocation(line: 2154, column: 1, scope: !5549, atomGroup: 5, atomRank: 1)
!5571 = !DISubprogram(name: "Port_StoryRetired", scope: !30, file: !30, line: 2150, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5572 = !DISubprogram(name: "BtlChange_SetDone", scope: !30, file: !30, line: 2150, type: !3752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5573 = distinct !DISubprogram(name: "BtlChars_OnStageLoaded", scope: !30, file: !30, line: 2157, type: !402, scopeLine: 2157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5574, keyInstructions: true)
!5574 = !{!5575}
!5575 = !DILocalVariable(name: "i", scope: !5573, file: !30, line: 2158, type: !10)
!5576 = !DILocation(line: 0, scope: !5573)
!5577 = !DILocation(line: 2160, column: 21, scope: !5578)
!5578 = distinct !DILexicalBlock(scope: !5573, file: !30, line: 2160, column: 5)
!5579 = !DILocation(line: 2160, column: 19, scope: !5578, atomGroup: 577, atomRank: 1)
!5580 = !DILocation(line: 2160, column: 5, scope: !5573, atomGroup: 578, atomRank: 1)
!5581 = !DILocation(line: 2161, column: 31, scope: !5582)
!5582 = distinct !DILexicalBlock(scope: !5578, file: !30, line: 2160, column: 46)
!5583 = !DILocation(line: 2161, column: 9, scope: !5582)
!5584 = !DILocation(line: 2160, column: 42, scope: !5578, atomGroup: 4, atomRank: 2)
!5585 = !DILocation(line: 2160, column: 19, scope: !5578, atomGroup: 2, atomRank: 1)
!5586 = !DILocation(line: 2160, column: 5, scope: !5573, atomGroup: 3, atomRank: 1)
!5587 = distinct !{!5587, !5588, !5589}
!5588 = !DILocation(line: 2160, column: 5, scope: !5573)
!5589 = !DILocation(line: 2162, column: 5, scope: !5573)
!5590 = !DILocation(line: 2163, column: 1, scope: !5573, atomGroup: 6, atomRank: 1)
!5591 = distinct !DISubprogram(name: "BtlChars_SampleInput", scope: !30, file: !30, line: 2166, type: !402, scopeLine: 2166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5592, keyInstructions: true)
!5592 = !{!5593}
!5593 = !DILocalVariable(name: "i", scope: !5591, file: !30, line: 2167, type: !10)
!5594 = !DILocation(line: 2169, column: 9, scope: !5595)
!5595 = distinct !DILexicalBlock(scope: !5591, file: !30, line: 2169, column: 9)
!5596 = !DILocation(line: 2169, column: 27, scope: !5595)
!5597 = !DILocation(line: 2169, column: 33, scope: !5595)
!5598 = !DILocation(line: 2169, column: 33, scope: !5595, atomGroup: 1, atomRank: 2)
!5599 = !DILocation(line: 2169, column: 33, scope: !5595, atomGroup: 1, atomRank: 1)
!5600 = !DILocation(line: 2172, column: 9, scope: !5601)
!5601 = distinct !DILexicalBlock(scope: !5591, file: !30, line: 2172, column: 9)
!5602 = !DILocation(line: 2172, column: 27, scope: !5601)
!5603 = !DILocation(line: 2172, column: 33, scope: !5601)
!5604 = !DILocation(line: 2172, column: 33, scope: !5601, atomGroup: 3, atomRank: 2)
!5605 = !DILocation(line: 2172, column: 33, scope: !5601, atomGroup: 3, atomRank: 1)
!5606 = !DILocation(line: 0, scope: !5591)
!5607 = !DILocation(line: 2175, column: 21, scope: !5608)
!5608 = distinct !DILexicalBlock(scope: !5591, file: !30, line: 2175, column: 5)
!5609 = !DILocation(line: 2175, column: 19, scope: !5608, atomGroup: 579, atomRank: 1)
!5610 = !DILocation(line: 2175, column: 5, scope: !5591, atomGroup: 580, atomRank: 1)
!5611 = !DILocation(line: 2176, column: 29, scope: !5612)
!5612 = distinct !DILexicalBlock(scope: !5608, file: !30, line: 2175, column: 46)
!5613 = !DILocation(line: 0, scope: !3898, inlinedAt: !5614)
!5614 = distinct !DILocation(line: 2176, column: 9, scope: !5612)
!5615 = !DILocation(line: 1413, column: 10, scope: !3903, inlinedAt: !5614)
!5616 = !DILocation(line: 1413, column: 10, scope: !3903, inlinedAt: !5614, atomGroup: 1, atomRank: 2)
!5617 = !DILocation(line: 1413, column: 9, scope: !3903, inlinedAt: !5614, atomGroup: 1, atomRank: 1)
!5618 = !DILocation(line: 1414, column: 9, scope: !3907, inlinedAt: !5614)
!5619 = !DILocation(line: 1415, column: 9, scope: !3907, inlinedAt: !5614)
!5620 = !DILocation(line: 1416, column: 5, scope: !3907, inlinedAt: !5614)
!5621 = !DILocation(line: 2175, column: 42, scope: !5608, atomGroup: 8, atomRank: 2)
!5622 = !DILocation(line: 2175, column: 19, scope: !5608, atomGroup: 6, atomRank: 1)
!5623 = !DILocation(line: 2175, column: 5, scope: !5591, atomGroup: 7, atomRank: 1)
!5624 = distinct !{!5624, !5625, !5626}
!5625 = !DILocation(line: 2175, column: 5, scope: !5591)
!5626 = !DILocation(line: 2177, column: 5, scope: !5591)
!5627 = !DILocation(line: 2178, column: 1, scope: !5591, atomGroup: 10, atomRank: 1)
!5628 = !DISubprogram(name: "Battle_GetWork", scope: !850, file: !850, line: 263, type: !5629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5629 = !DISubroutineType(types: !5630)
!5630 = !{!5631}
!5631 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5632, size: 64)
!5632 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !850, line: 260, baseType: !5633)
!5633 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !850, line: 252, size: 53248, elements: !5634)
!5634 = !{!5635, !5699, !5709, !5710, !5726, !5727, !5728}
!5635 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !5633, file: !850, line: 253, baseType: !5636, size: 11584)
!5636 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !850, line: 210, baseType: !5637)
!5637 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !850, line: 201, size: 11584, elements: !5638)
!5638 = !{!5639, !5640, !5641, !5654, !5666, !5667, !5697, !5698}
!5639 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !5637, file: !850, line: 202, baseType: !212, size: 32)
!5640 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !5637, file: !850, line: 203, baseType: !10, size: 32, offset: 32)
!5641 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !5637, file: !850, line: 204, baseType: !5642, size: 288, offset: 64)
!5642 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !850, line: 189, baseType: !5643)
!5643 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !850, line: 179, size: 288, elements: !5644)
!5644 = !{!5645, !5646, !5647, !5648, !5649, !5650, !5651, !5652, !5653}
!5645 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !5643, file: !850, line: 180, baseType: !10, size: 32)
!5646 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !5643, file: !850, line: 181, baseType: !10, size: 32, offset: 32)
!5647 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !5643, file: !850, line: 182, baseType: !10, size: 32, offset: 64)
!5648 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !5643, file: !850, line: 183, baseType: !10, size: 32, offset: 96)
!5649 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !5643, file: !850, line: 184, baseType: !10, size: 32, offset: 128)
!5650 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !5643, file: !850, line: 185, baseType: !10, size: 32, offset: 160)
!5651 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !5643, file: !850, line: 186, baseType: !10, size: 32, offset: 192)
!5652 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !5643, file: !850, line: 187, baseType: !10, size: 32, offset: 224)
!5653 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !5643, file: !850, line: 188, baseType: !10, size: 32, offset: 256)
!5654 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !5637, file: !850, line: 205, baseType: !5655, size: 1152, offset: 352)
!5655 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !850, line: 198, baseType: !5656)
!5656 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !850, line: 192, size: 1152, elements: !5657)
!5657 = !{!5658, !5659, !5660, !5661, !5662}
!5658 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !5656, file: !850, line: 193, baseType: !10, size: 32)
!5659 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !5656, file: !850, line: 194, baseType: !1121, size: 64, offset: 32)
!5660 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !5656, file: !850, line: 195, baseType: !1121, size: 64, offset: 96)
!5661 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !5656, file: !850, line: 196, baseType: !10, size: 32, offset: 160)
!5662 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !5656, file: !850, line: 197, baseType: !5663, size: 960, offset: 192)
!5663 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 960, elements: !5664)
!5664 = !{!5665}
!5665 = !DISubrange(count: 120)
!5666 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !5637, file: !850, line: 206, baseType: !10, size: 32, offset: 1504)
!5667 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !5637, file: !850, line: 207, baseType: !5668, size: 9984, offset: 1536)
!5668 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5669, size: 9984, elements: !66)
!5669 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !850, line: 176, baseType: !5670)
!5670 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !850, line: 162, size: 4992, elements: !5671)
!5671 = !{!5672, !5673, !5675, !5676, !5677, !5678, !5679, !5680, !5681, !5687, !5694, !5695, !5696}
!5672 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !5670, file: !850, line: 163, baseType: !10, size: 32)
!5673 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !5670, file: !850, line: 164, baseType: !5674, size: 4000, offset: 32)
!5674 = !DICompositeType(tag: DW_TAG_array_type, baseType: !849, size: 4000, elements: !33)
!5675 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !5670, file: !850, line: 165, baseType: !10, size: 32, offset: 4032)
!5676 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !5670, file: !850, line: 166, baseType: !10, size: 32, offset: 4064)
!5677 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !5670, file: !850, line: 167, baseType: !10, size: 32, offset: 4096)
!5678 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !5670, file: !850, line: 168, baseType: !10, size: 32, offset: 4128)
!5679 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !5670, file: !850, line: 169, baseType: !10, size: 32, offset: 4160)
!5680 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !5670, file: !850, line: 170, baseType: !10, size: 32, offset: 4192)
!5681 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !5670, file: !850, line: 171, baseType: !5682, size: 512, offset: 4224)
!5682 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !850, line: 159, baseType: !5683)
!5683 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !850, line: 157, size: 512, elements: !5684)
!5684 = !{!5685}
!5685 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !5683, file: !850, line: 158, baseType: !5686, size: 512)
!5686 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 512, elements: !109)
!5687 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !5670, file: !850, line: 172, baseType: !5688, size: 96, offset: 4736)
!5688 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !850, line: 154, baseType: !5689)
!5689 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !850, line: 150, size: 96, elements: !5690)
!5690 = !{!5691, !5692, !5693}
!5691 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !5689, file: !850, line: 151, baseType: !10, size: 32)
!5692 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !5689, file: !850, line: 152, baseType: !10, size: 32, offset: 32)
!5693 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !5689, file: !850, line: 153, baseType: !10, size: 32, offset: 64)
!5694 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !5670, file: !850, line: 173, baseType: !5688, size: 96, offset: 4832)
!5695 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !5670, file: !850, line: 174, baseType: !10, size: 32, offset: 4928)
!5696 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !5670, file: !850, line: 175, baseType: !10, size: 32, offset: 4960)
!5697 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !5637, file: !850, line: 208, baseType: !10, size: 32, offset: 11520)
!5698 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !5637, file: !850, line: 209, baseType: !10, size: 32, offset: 11552)
!5699 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !5633, file: !850, line: 254, baseType: !5700, size: 40064, offset: 11584)
!5700 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !850, line: 217, baseType: !5701)
!5701 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !850, line: 213, size: 40064, elements: !5702)
!5702 = !{!5703, !5704, !5705}
!5703 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !5701, file: !850, line: 214, baseType: !10, size: 32)
!5704 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !5701, file: !850, line: 215, baseType: !10, size: 32, offset: 32)
!5705 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !5701, file: !850, line: 216, baseType: !5706, size: 40000, offset: 64)
!5706 = !DICompositeType(tag: DW_TAG_array_type, baseType: !849, size: 40000, elements: !5707)
!5707 = !{!5708}
!5708 = !DISubrange(count: 50)
!5709 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !5633, file: !850, line: 255, baseType: !1111, size: 576, offset: 51648)
!5710 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !5633, file: !850, line: 256, baseType: !5711, size: 896, offset: 52224)
!5711 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !850, line: 249, baseType: !5712)
!5712 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !850, line: 243, size: 896, elements: !5713)
!5713 = !{!5714, !5715, !5716, !5724, !5725}
!5714 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !5712, file: !850, line: 244, baseType: !10, size: 32)
!5715 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !5712, file: !850, line: 245, baseType: !10, size: 32, offset: 32)
!5716 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !5712, file: !850, line: 246, baseType: !5717, size: 768, offset: 64)
!5717 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5718, size: 768, elements: !66)
!5718 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !850, line: 240, baseType: !5719)
!5719 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !850, line: 236, size: 384, elements: !5720)
!5720 = !{!5721, !5722, !5723}
!5721 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !5719, file: !850, line: 237, baseType: !65, size: 128)
!5722 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !5719, file: !850, line: 238, baseType: !65, size: 128, offset: 128)
!5723 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !5719, file: !850, line: 239, baseType: !65, size: 128, offset: 256)
!5724 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !5712, file: !850, line: 247, baseType: !10, size: 32, offset: 832)
!5725 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !5712, file: !850, line: 248, baseType: !10, size: 32, offset: 864)
!5726 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !5633, file: !850, line: 257, baseType: !60, size: 64, offset: 53120)
!5727 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !5633, file: !850, line: 258, baseType: !10, size: 32, offset: 53184)
!5728 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !5633, file: !850, line: 259, baseType: !10, size: 32, offset: 53216)
!5729 = distinct !DISubprogram(name: "BtlChars_CheckStart", scope: !30, file: !30, line: 2181, type: !2524, scopeLine: 2181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5730, keyInstructions: true)
!5730 = !{!5731}
!5731 = !DILocalVariable(name: "ret", scope: !5729, file: !30, line: 2182, type: !10)
!5732 = !DILocation(line: 0, scope: !5729)
!5733 = !DILocation(line: 2184, column: 9, scope: !5734)
!5734 = distinct !DILexicalBlock(scope: !5729, file: !30, line: 2184, column: 9)
!5735 = !DILocation(line: 2184, column: 27, scope: !5734, atomGroup: 2, atomRank: 2)
!5736 = !DILocation(line: 2184, column: 32, scope: !5734, atomGroup: 2, atomRank: 1)
!5737 = !DILocation(line: 2184, column: 35, scope: !5734)
!5738 = !DILocation(line: 2184, column: 53, scope: !5734, atomGroup: 3, atomRank: 2)
!5739 = !DILocation(line: 2184, column: 32, scope: !5734, atomGroup: 3, atomRank: 1)
!5740 = !DILocation(line: 2185, column: 15, scope: !5741)
!5741 = distinct !DILexicalBlock(scope: !5742, file: !30, line: 2185, column: 13)
!5742 = distinct !DILexicalBlock(scope: !5734, file: !30, line: 2184, column: 59)
!5743 = !DILocation(line: 2185, column: 26, scope: !5741)
!5744 = !DILocation(line: 2185, column: 32, scope: !5741)
!5745 = !DILocation(line: 2185, column: 32, scope: !5741, atomGroup: 4, atomRank: 2)
!5746 = !DILocation(line: 2185, column: 13, scope: !5741, atomGroup: 4, atomRank: 1)
!5747 = !DILocation(line: 2186, column: 17, scope: !5748)
!5748 = distinct !DILexicalBlock(scope: !5749, file: !30, line: 2186, column: 17)
!5749 = distinct !DILexicalBlock(scope: !5741, file: !30, line: 2185, column: 38)
!5750 = !DILocation(line: 2186, column: 34, scope: !5748, atomGroup: 5, atomRank: 2)
!5751 = !DILocation(line: 2186, column: 34, scope: !5748, atomGroup: 5, atomRank: 1)
!5752 = !DILocation(line: 2191, column: 22, scope: !5753)
!5753 = distinct !DILexicalBlock(scope: !5754, file: !30, line: 2191, column: 20)
!5754 = distinct !DILexicalBlock(scope: !5748, file: !30, line: 2186, column: 40)
!5755 = !DILocation(line: 2191, column: 22, scope: !5753, atomGroup: 6, atomRank: 2)
!5756 = !DILocation(line: 2191, column: 40, scope: !5753, atomGroup: 6, atomRank: 1)
!5757 = !DILocation(line: 2191, column: 42, scope: !5753)
!5758 = !DILocation(line: 2191, column: 60, scope: !5753, atomGroup: 7, atomRank: 2)
!5759 = !DILocation(line: 2191, column: 20, scope: !5753, atomGroup: 7, atomRank: 1)
!5760 = !DILocation(line: 2193, column: 18, scope: !5761)
!5761 = distinct !DILexicalBlock(scope: !5753, file: !30, line: 2193, column: 17)
!5762 = !DILocation(line: 2193, column: 43, scope: !5761)
!5763 = !DILocation(line: 2196, column: 9, scope: !5742)
!5764 = !DILocation(line: 2196, column: 20, scope: !5742)
!5765 = !DILocation(line: 2196, column: 26, scope: !5742)
!5766 = !DILocation(line: 2196, column: 26, scope: !5742, atomGroup: 9, atomRank: 2)
!5767 = !DILocation(line: 2196, column: 26, scope: !5742, atomGroup: 9, atomRank: 1)
!5768 = !DILocation(line: 2197, column: 5, scope: !5742)
!5769 = !DILocation(line: 2182, column: 9, scope: !5729, atomGroup: 1, atomRank: 1)
!5770 = !DILocation(line: 2198, column: 5, scope: !5729, atomGroup: 11, atomRank: 1)
!5771 = !DISubprogram(name: "Port_StoryEvents", scope: !30, file: !30, line: 2190, type: !5772, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5772 = !DISubroutineType(types: !5773)
!5773 = !{!8}
!5774 = distinct !DISubprogram(name: "BtlChars_UpdateInput", scope: !30, file: !30, line: 2202, type: !402, scopeLine: 2202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5775, keyInstructions: true)
!5775 = !{!5776}
!5776 = !DILocalVariable(name: "i", scope: !5774, file: !30, line: 2203, type: !10)
!5777 = !DILocation(line: 2205, column: 9, scope: !5778)
!5778 = distinct !DILexicalBlock(scope: !5774, file: !30, line: 2205, column: 9)
!5779 = !DILocation(line: 2205, column: 27, scope: !5778)
!5780 = !DILocation(line: 2205, column: 33, scope: !5778)
!5781 = !DILocation(line: 2205, column: 33, scope: !5778, atomGroup: 1, atomRank: 2)
!5782 = !DILocation(line: 2205, column: 33, scope: !5778, atomGroup: 1, atomRank: 1)
!5783 = !DILocation(line: 2208, column: 9, scope: !5784)
!5784 = distinct !DILexicalBlock(scope: !5774, file: !30, line: 2208, column: 9)
!5785 = !DILocation(line: 2208, column: 27, scope: !5784)
!5786 = !DILocation(line: 2208, column: 33, scope: !5784)
!5787 = !DILocation(line: 2208, column: 33, scope: !5784, atomGroup: 3, atomRank: 2)
!5788 = !DILocation(line: 2208, column: 33, scope: !5784, atomGroup: 3, atomRank: 1)
!5789 = !DILocation(line: 0, scope: !3235, inlinedAt: !5790)
!5790 = distinct !DILocation(line: 2209, column: 9, scope: !5791)
!5791 = distinct !DILexicalBlock(scope: !5784, file: !30, line: 2208, column: 43)
!5792 = !DILocation(line: 1068, column: 21, scope: !3240, inlinedAt: !5790)
!5793 = !DILocation(line: 1068, column: 19, scope: !3240, inlinedAt: !5790, atomGroup: 441, atomRank: 1)
!5794 = !DILocation(line: 1068, column: 5, scope: !3235, inlinedAt: !5790, atomGroup: 442, atomRank: 1)
!5795 = !DILocation(line: 1069, column: 24, scope: !3244, inlinedAt: !5790)
!5796 = !DILocation(line: 1069, column: 9, scope: !3244, inlinedAt: !5790)
!5797 = !DILocation(line: 1069, column: 41, scope: !3244, inlinedAt: !5790)
!5798 = !DILocation(line: 1069, column: 47, scope: !3244, inlinedAt: !5790)
!5799 = !DILocation(line: 1069, column: 47, scope: !3244, inlinedAt: !5790, atomGroup: 4, atomRank: 2)
!5800 = !DILocation(line: 1069, column: 47, scope: !3244, inlinedAt: !5790, atomGroup: 4, atomRank: 1)
!5801 = !DILocation(line: 1068, column: 42, scope: !3240, inlinedAt: !5790, atomGroup: 5, atomRank: 2)
!5802 = !DILocation(line: 1068, column: 19, scope: !3240, inlinedAt: !5790, atomGroup: 2, atomRank: 1)
!5803 = !DILocation(line: 1068, column: 5, scope: !3235, inlinedAt: !5790, atomGroup: 3, atomRank: 1)
!5804 = distinct !{!5804, !5805, !5806}
!5805 = !DILocation(line: 1068, column: 5, scope: !3235, inlinedAt: !5790)
!5806 = !DILocation(line: 1070, column: 5, scope: !3235, inlinedAt: !5790)
!5807 = !DILocation(line: 2212, column: 10, scope: !5808)
!5808 = distinct !DILexicalBlock(scope: !5774, file: !30, line: 2212, column: 9)
!5809 = !DILocation(line: 2212, column: 21, scope: !5808)
!5810 = !DILocation(line: 2212, column: 27, scope: !5808)
!5811 = !DILocation(line: 2212, column: 27, scope: !5808, atomGroup: 5, atomRank: 2)
!5812 = !DILocation(line: 2212, column: 32, scope: !5808, atomGroup: 5, atomRank: 1)
!5813 = !DILocation(line: 2212, column: 36, scope: !5808)
!5814 = !DILocation(line: 2212, column: 36, scope: !5808, atomGroup: 6, atomRank: 2)
!5815 = !DILocation(line: 2212, column: 32, scope: !5808, atomGroup: 6, atomRank: 1)
!5816 = !DILocation(line: 2213, column: 9, scope: !5817)
!5817 = distinct !DILexicalBlock(scope: !5808, file: !30, line: 2212, column: 62)
!5818 = !DILocation(line: 2213, column: 20, scope: !5817)
!5819 = !DILocation(line: 2213, column: 25, scope: !5817)
!5820 = !DILocation(line: 2213, column: 25, scope: !5817, atomGroup: 7, atomRank: 2)
!5821 = !DILocation(line: 2213, column: 25, scope: !5817, atomGroup: 7, atomRank: 1)
!5822 = !DILocation(line: 2214, column: 9, scope: !5817)
!5823 = !DILocation(line: 2214, column: 20, scope: !5817)
!5824 = !DILocation(line: 2214, column: 26, scope: !5817)
!5825 = !DILocation(line: 2214, column: 26, scope: !5817, atomGroup: 8, atomRank: 2)
!5826 = !DILocation(line: 2214, column: 26, scope: !5817, atomGroup: 8, atomRank: 1)
!5827 = !DILocation(line: 2215, column: 40, scope: !5817)
!5828 = !DILocation(line: 2215, column: 51, scope: !5817)
!5829 = !DILocation(line: 2215, column: 57, scope: !5817)
!5830 = !DILocation(line: 2215, column: 28, scope: !5817, atomGroup: 9, atomRank: 2)
!5831 = !DILocation(line: 2215, column: 9, scope: !5817)
!5832 = !DILocation(line: 2215, column: 20, scope: !5817)
!5833 = !DILocation(line: 2215, column: 26, scope: !5817, atomGroup: 9, atomRank: 1)
!5834 = !DILocation(line: 2216, column: 5, scope: !5817)
!5835 = !DILocation(line: 2217, column: 5, scope: !5774)
!5836 = !DILocation(line: 2218, column: 5, scope: !5774)
!5837 = !DILocation(line: 2219, column: 5, scope: !5774)
!5838 = !DILocation(line: 0, scope: !5774)
!5839 = !DILocation(line: 2220, column: 21, scope: !5840)
!5840 = distinct !DILexicalBlock(scope: !5774, file: !30, line: 2220, column: 5)
!5841 = !DILocation(line: 2220, column: 19, scope: !5840, atomGroup: 581, atomRank: 1)
!5842 = !DILocation(line: 2220, column: 5, scope: !5774, atomGroup: 582, atomRank: 1)
!5843 = !DILocation(line: 2221, column: 28, scope: !5844)
!5844 = distinct !DILexicalBlock(scope: !5840, file: !30, line: 2220, column: 46)
!5845 = !DILocation(line: 2221, column: 9, scope: !5844)
!5846 = !DILocation(line: 2220, column: 42, scope: !5840, atomGroup: 13, atomRank: 2)
!5847 = !DILocation(line: 2220, column: 19, scope: !5840, atomGroup: 11, atomRank: 1)
!5848 = !DILocation(line: 2220, column: 5, scope: !5774, atomGroup: 12, atomRank: 1)
!5849 = distinct !{!5849, !5850, !5851}
!5850 = !DILocation(line: 2220, column: 5, scope: !5774)
!5851 = !DILocation(line: 2222, column: 5, scope: !5774)
!5852 = !DILocation(line: 2223, column: 5, scope: !5774)
!5853 = !DILocation(line: 2224, column: 5, scope: !5774)
!5854 = !DILocation(line: 2225, column: 21, scope: !5855)
!5855 = distinct !DILexicalBlock(scope: !5774, file: !30, line: 2225, column: 5)
!5856 = !DILocation(line: 2225, column: 19, scope: !5855, atomGroup: 583, atomRank: 1)
!5857 = !DILocation(line: 2225, column: 5, scope: !5774, atomGroup: 584, atomRank: 1)
!5858 = !DILocation(line: 2226, column: 32, scope: !5859)
!5859 = distinct !DILexicalBlock(scope: !5855, file: !30, line: 2225, column: 46)
!5860 = !DILocation(line: 2226, column: 9, scope: !5859)
!5861 = !DILocation(line: 2225, column: 42, scope: !5855, atomGroup: 18, atomRank: 2)
!5862 = !DILocation(line: 2225, column: 19, scope: !5855, atomGroup: 16, atomRank: 1)
!5863 = !DILocation(line: 2225, column: 5, scope: !5774, atomGroup: 17, atomRank: 1)
!5864 = distinct !{!5864, !5865, !5866}
!5865 = !DILocation(line: 2225, column: 5, scope: !5774)
!5866 = !DILocation(line: 2227, column: 5, scope: !5774)
!5867 = !DILocation(line: 2228, column: 1, scope: !5774, atomGroup: 20, atomRank: 1)
!5868 = !DISubprogram(name: "BtlUtil_Max", scope: !30, file: !30, line: 205, type: !1501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5869 = !DISubprogram(name: "BtlCharSnd_ClearRequests", scope: !30, file: !30, line: 192, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5870 = !DISubprogram(name: "BtlChars_Snapshot", scope: !30, file: !30, line: 184, type: !3752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5871 = !DISubprogram(name: "BtlChars_UpdateSightFlag", scope: !30, file: !30, line: 200, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5872 = distinct !DISubprogram(name: "Port_FighterObjId", scope: !30, file: !30, line: 2234, type: !823, scopeLine: 2234, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !5873, keyInstructions: true)
!5873 = !{!5874}
!5874 = !DILocalVariable(name: "i", arg: 1, scope: !5872, file: !30, line: 2234, type: !10)
!5875 = !DILocation(line: 0, scope: !5872)
!5876 = !DILocation(line: 2235, column: 14, scope: !5872, atomGroup: 2, atomRank: 2)
!5877 = !DILocation(line: 2235, column: 19, scope: !5872, atomGroup: 2, atomRank: 1)
!5878 = !DILocation(line: 2235, column: 26, scope: !5872)
!5879 = !DILocation(line: 2235, column: 24, scope: !5872, atomGroup: 3, atomRank: 2)
!5880 = !DILocation(line: 2235, column: 12, scope: !5872, atomGroup: 3, atomRank: 1)
!5881 = !DILocation(line: 2235, column: 47, scope: !5872)
!5882 = !DILocation(line: 2235, column: 63, scope: !5872)
!5883 = !DILocation(line: 2235, column: 12, scope: !5872)
!5884 = !DILocation(line: 2235, column: 12, scope: !5872, atomGroup: 1, atomRank: 2)
!5885 = !DILocation(line: 2235, column: 5, scope: !5872, atomGroup: 1, atomRank: 1)
!5886 = distinct !DIAssignID()
!5887 = !DILocation(line: 0, scope: !532)
!5888 = !DILocation(line: 2243, column: 5, scope: !480)
!5889 = !DILocation(line: 0, scope: !480)
!5890 = !DILocation(line: 2253, column: 25, scope: !485)
!5891 = !DILocation(line: 2253, column: 23, scope: !485, atomGroup: 585, atomRank: 1)
!5892 = !DILocation(line: 2253, column: 9, scope: !486, atomGroup: 586, atomRank: 1)
!5893 = !DILocation(line: 2254, column: 44, scope: !484, atomGroup: 4, atomRank: 3)
!5894 = !DILocation(line: 0, scope: !484)
!5895 = !DILocation(line: 2255, column: 62, scope: !484, atomGroup: 5, atomRank: 3)
!5896 = !DILocation(line: 2255, column: 39, scope: !484, atomGroup: 5, atomRank: 2)
!5897 = !DILocation(line: 2256, column: 19, scope: !491)
!5898 = !DILocation(line: 2256, column: 29, scope: !491)
!5899 = !DILocation(line: 2256, column: 24, scope: !491)
!5900 = !DILocation(line: 2256, column: 24, scope: !491, atomGroup: 6, atomRank: 2)
!5901 = !DILocation(line: 2256, column: 36, scope: !491, atomGroup: 6, atomRank: 1)
!5902 = !DILocation(line: 2256, column: 41, scope: !491)
!5903 = !DILocation(line: 2256, column: 65, scope: !491, atomGroup: 7, atomRank: 1)
!5904 = !DILocation(line: 2256, column: 92, scope: !491)
!5905 = !DILocation(line: 2256, column: 116, scope: !491, atomGroup: 9, atomRank: 1)
!5906 = !DILocation(line: 2256, column: 143, scope: !491)
!5907 = !DILocation(line: 2256, column: 167, scope: !491, atomGroup: 11, atomRank: 1)
!5908 = !DILocation(line: 2257, column: 22, scope: !490, atomGroup: 13, atomRank: 2)
!5909 = !DILocation(line: 2257, column: 22, scope: !490, atomGroup: 13, atomRank: 1)
!5910 = !DILocation(line: 2258, column: 73, scope: !489)
!5911 = !DILocation(line: 2258, column: 61, scope: !489)
!5912 = !DILocation(line: 2258, column: 43, scope: !489, atomGroup: 14, atomRank: 2)
!5913 = !DILocation(line: 0, scope: !489)
!5914 = !DILocation(line: 2258, column: 115, scope: !489, atomGroup: 15, atomRank: 2)
!5915 = !DILocation(line: 2258, column: 155, scope: !489, atomGroup: 16, atomRank: 2)
!5916 = !DILocation(line: 2258, column: 320, scope: !489)
!5917 = !DILocation(line: 2259, column: 44, scope: !497, atomGroup: 19, atomRank: 2)
!5918 = !DILocation(line: 0, scope: !497)
!5919 = !DILocation(line: 2259, column: 88, scope: !497, atomGroup: 20, atomRank: 2)
!5920 = !DILocation(line: 2259, column: 131, scope: !497, atomGroup: 21, atomRank: 2)
!5921 = !DILocation(line: 2259, column: 211, scope: !497)
!5922 = !DILocation(line: 2260, column: 13, scope: !490)
!5923 = !DILocation(line: 2253, column: 46, scope: !485, atomGroup: 23, atomRank: 2)
!5924 = !DILocation(line: 2253, column: 23, scope: !485, atomGroup: 2, atomRank: 1)
!5925 = !DILocation(line: 2253, column: 9, scope: !486, atomGroup: 3, atomRank: 1)
!5926 = distinct !{!5926, !5927, !5928}
!5927 = !DILocation(line: 2253, column: 9, scope: !486)
!5928 = !DILocation(line: 2261, column: 9, scope: !486)
!5929 = !DILocation(line: 2262, column: 13, scope: !505)
!5930 = !DILocation(line: 2262, column: 13, scope: !505, atomGroup: 25, atomRank: 2)
!5931 = !DILocation(line: 2262, column: 13, scope: !505, atomGroup: 25, atomRank: 1)
!5932 = !DILocation(line: 2262, column: 17, scope: !505)
!5933 = !DILocation(line: 2262, column: 23, scope: !505, atomGroup: 26, atomRank: 2)
!5934 = !DILocation(line: 2262, column: 23, scope: !505, atomGroup: 26, atomRank: 1)
!5935 = !DILocation(line: 2263, column: 29, scope: !503)
!5936 = !DILocation(line: 2263, column: 27, scope: !503, atomGroup: 589, atomRank: 1)
!5937 = !DILocation(line: 2263, column: 13, scope: !504, atomGroup: 590, atomRank: 1)
!5938 = !DILocation(line: 2264, column: 48, scope: !502, atomGroup: 30, atomRank: 3)
!5939 = !DILocation(line: 0, scope: !502)
!5940 = !DILocation(line: 2265, column: 44, scope: !507, atomGroup: 31, atomRank: 2)
!5941 = !DILocation(line: 0, scope: !507)
!5942 = !DILocation(line: 2265, column: 90, scope: !507, atomGroup: 32, atomRank: 2)
!5943 = !DILocation(line: 2265, column: 133, scope: !507, atomGroup: 33, atomRank: 2)
!5944 = !DILocation(line: 2265, column: 250, scope: !507)
!5945 = !DILocation(line: 2266, column: 73, scope: !5946)
!5946 = distinct !DILexicalBlock(scope: !515, file: !30, line: 2266, column: 73)
!5947 = !DILocation(line: 2266, column: 78, scope: !5946, atomGroup: 36, atomRank: 2)
!5948 = !DILocation(line: 2266, column: 78, scope: !5946, atomGroup: 36, atomRank: 1)
!5949 = !DILocation(line: 2266, column: 87, scope: !5946)
!5950 = !DILocation(line: 2266, column: 117, scope: !5946, atomGroup: 37, atomRank: 3)
!5951 = !DILocation(line: 2266, column: 117, scope: !5946, atomGroup: 37, atomRank: 2)
!5952 = !DILocation(line: 2266, column: 86, scope: !5946, atomGroup: 37, atomRank: 1)
!5953 = !DILocation(line: 2266, column: 81, scope: !5946)
!5954 = !DILocation(line: 2267, column: 21, scope: !514)
!5955 = !DILocation(line: 2267, column: 21, scope: !514, atomGroup: 38, atomRank: 2)
!5956 = !DILocation(line: 2267, column: 21, scope: !514, atomGroup: 38, atomRank: 1)
!5957 = !DILocation(line: 0, scope: !513)
!5958 = !DILocation(line: 2267, column: 72, scope: !513, atomGroup: 40, atomRank: 3)
!5959 = distinct !DIAssignID()
!5960 = !DILocation(line: 2269, column: 38, scope: !5961)
!5961 = distinct !DILexicalBlock(scope: !5962, file: !30, line: 2269, column: 38)
!5962 = distinct !DILexicalBlock(scope: !513, file: !30, line: 2269, column: 19)
!5963 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 45, atomRank: 2)
!5964 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 45, atomRank: 1)
!5965 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 605, atomRank: 2)
!5966 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 605, atomRank: 1)
!5967 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 609, atomRank: 2)
!5968 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 609, atomRank: 1)
!5969 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 613, atomRank: 2)
!5970 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 613, atomRank: 1)
!5971 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 617, atomRank: 2)
!5972 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 617, atomRank: 1)
!5973 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 621, atomRank: 2)
!5974 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 621, atomRank: 1)
!5975 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 625, atomRank: 2)
!5976 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 625, atomRank: 1)
!5977 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 629, atomRank: 2)
!5978 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 629, atomRank: 1)
!5979 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 633, atomRank: 2)
!5980 = !DILocation(line: 2269, column: 38, scope: !5961, atomGroup: 633, atomRank: 1)
!5981 = !DILocation(line: 2267, column: 72, scope: !513, atomGroup: 40, atomRank: 2)
!5982 = !DILocation(line: 2270, column: 65, scope: !513, atomGroup: 49, atomRank: 2)
!5983 = !DILocation(line: 2270, column: 65, scope: !513, atomGroup: 49, atomRank: 1)
!5984 = !DILocation(line: 2270, column: 70, scope: !513)
!5985 = !DILocation(line: 2270, column: 76, scope: !513)
!5986 = !DILocation(line: 2270, column: 65, scope: !513)
!5987 = !DILocation(line: 2270, column: 86, scope: !513)
!5988 = !DILocation(line: 2270, column: 19, scope: !513)
!5989 = !DILocation(line: 2270, column: 102, scope: !513)
!5990 = !DILocation(line: 2263, column: 50, scope: !503, atomGroup: 50, atomRank: 2)
!5991 = !DILocation(line: 2263, column: 27, scope: !503, atomGroup: 28, atomRank: 1)
!5992 = !DILocation(line: 2263, column: 13, scope: !504, atomGroup: 29, atomRank: 1)
!5993 = distinct !{!5993, !5994, !5995}
!5994 = !DILocation(line: 2263, column: 13, scope: !504)
!5995 = !DILocation(line: 2272, column: 13, scope: !504)
!5996 = !DILocation(line: 2273, column: 40, scope: !521, atomGroup: 52, atomRank: 2)
!5997 = !DILocation(line: 0, scope: !521)
!5998 = !DILocation(line: 2273, column: 91, scope: !521, atomGroup: 53, atomRank: 2)
!5999 = !DILocation(line: 2273, column: 132, scope: !521, atomGroup: 54, atomRank: 2)
!6000 = !DILocation(line: 2273, column: 173, scope: !521, atomGroup: 55, atomRank: 2)
!6001 = !DILocation(line: 2273, column: 252, scope: !521)
!6002 = !DILocation(line: 2274, column: 40, scope: !527, atomGroup: 57, atomRank: 2)
!6003 = !DILocation(line: 0, scope: !527)
!6004 = !DILocation(line: 2274, column: 89, scope: !527)
!6005 = !DILocation(line: 2274, column: 107, scope: !527)
!6006 = !DILocation(line: 2274, column: 107, scope: !527, atomGroup: 58, atomRank: 3)
!6007 = !DILocation(line: 2274, column: 84, scope: !527, atomGroup: 58, atomRank: 2)
!6008 = !DILocation(line: 2274, column: 139, scope: !527, atomGroup: 59, atomRank: 2)
!6009 = !DILocation(line: 2274, column: 245, scope: !527)
!6010 = !DILocation(line: 2277, column: 17, scope: !532)
!6011 = !DILocation(line: 2277, column: 21, scope: !532, atomGroup: 61, atomRank: 1)
!6012 = distinct !DIAssignID()
!6013 = !DILocation(line: 2278, column: 27, scope: !532, atomGroup: 62, atomRank: 2)
!6014 = !DILocation(line: 2279, column: 44, scope: !535, atomGroup: 63, atomRank: 2)
!6015 = !DILocation(line: 0, scope: !535)
!6016 = !DILocation(line: 2279, column: 108, scope: !535, atomGroup: 65, atomRank: 2)
!6017 = !DILocation(line: 2279, column: 222, scope: !535)
!6018 = !DILocation(line: 2280, column: 13, scope: !504)
!6019 = !DILocation(line: 2281, column: 9, scope: !504)
!6020 = !DILocation(line: 2289, column: 13, scope: !542)
!6021 = !DILocation(line: 2289, column: 32, scope: !542, atomGroup: 67, atomRank: 2)
!6022 = !DILocation(line: 2289, column: 36, scope: !542, atomGroup: 67, atomRank: 1)
!6023 = !DILocation(line: 2289, column: 60, scope: !542)
!6024 = !DILocation(line: 2289, column: 39, scope: !542)
!6025 = !DILocation(line: 2289, column: 39, scope: !542, atomGroup: 68, atomRank: 2)
!6026 = !DILocation(line: 2289, column: 36, scope: !542, atomGroup: 68, atomRank: 1)
!6027 = !DILocation(line: 2290, column: 40, scope: !540, atomGroup: 69, atomRank: 2)
!6028 = !DILocation(line: 0, scope: !540)
!6029 = !DILocation(line: 2290, column: 57, scope: !540)
!6030 = !DILocation(line: 2291, column: 9, scope: !541)
!6031 = !DILocation(line: 2294, column: 9, scope: !6032)
!6032 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2294, column: 9)
!6033 = !DILocation(line: 2294, column: 27, scope: !6032)
!6034 = !DILocation(line: 2294, column: 33, scope: !6032)
!6035 = !DILocation(line: 2294, column: 33, scope: !6032, atomGroup: 70, atomRank: 2)
!6036 = !DILocation(line: 2294, column: 33, scope: !6032, atomGroup: 70, atomRank: 1)
!6037 = !DILocation(line: 2297, column: 9, scope: !6038)
!6038 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2297, column: 9)
!6039 = !DILocation(line: 2297, column: 27, scope: !6038)
!6040 = !DILocation(line: 2297, column: 33, scope: !6038)
!6041 = !DILocation(line: 2297, column: 33, scope: !6038, atomGroup: 72, atomRank: 2)
!6042 = !DILocation(line: 2297, column: 33, scope: !6038, atomGroup: 72, atomRank: 1)
!6043 = !DILocation(line: 2300, column: 21, scope: !6044)
!6044 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2300, column: 5)
!6045 = !DILocation(line: 2300, column: 19, scope: !6044, atomGroup: 591, atomRank: 1)
!6046 = !DILocation(line: 2300, column: 5, scope: !480, atomGroup: 592, atomRank: 1)
!6047 = !DILocation(line: 2303, column: 21, scope: !6048)
!6048 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2303, column: 5)
!6049 = !DILocation(line: 2303, column: 19, scope: !6048, atomGroup: 593, atomRank: 1)
!6050 = !DILocation(line: 2303, column: 5, scope: !480, atomGroup: 594, atomRank: 1)
!6051 = !DILocation(line: 2301, column: 30, scope: !6052)
!6052 = distinct !DILexicalBlock(scope: !6044, file: !30, line: 2300, column: 46)
!6053 = !DILocation(line: 2301, column: 9, scope: !6052)
!6054 = !DILocation(line: 2300, column: 42, scope: !6044, atomGroup: 77, atomRank: 2)
!6055 = !DILocation(line: 2300, column: 19, scope: !6044, atomGroup: 75, atomRank: 1)
!6056 = !DILocation(line: 2300, column: 5, scope: !480, atomGroup: 76, atomRank: 1)
!6057 = distinct !{!6057, !6058, !6059}
!6058 = !DILocation(line: 2300, column: 5, scope: !480)
!6059 = !DILocation(line: 2302, column: 5, scope: !480)
!6060 = !DILocation(line: 2304, column: 30, scope: !6061)
!6061 = distinct !DILexicalBlock(scope: !6048, file: !30, line: 2303, column: 46)
!6062 = !DILocation(line: 0, scope: !4233, inlinedAt: !6063)
!6063 = distinct !DILocation(line: 2304, column: 9, scope: !6061)
!6064 = !DILocation(line: 1559, column: 10, scope: !4238, inlinedAt: !6063)
!6065 = !DILocation(line: 1559, column: 10, scope: !4238, inlinedAt: !6063, atomGroup: 1, atomRank: 2)
!6066 = !DILocation(line: 1559, column: 9, scope: !4238, inlinedAt: !6063, atomGroup: 1, atomRank: 1)
!6067 = !DILocation(line: 1560, column: 9, scope: !4242, inlinedAt: !6063)
!6068 = !DILocation(line: 1561, column: 9, scope: !4242, inlinedAt: !6063)
!6069 = !DILocation(line: 1562, column: 9, scope: !4242, inlinedAt: !6063)
!6070 = !DILocation(line: 1563, column: 5, scope: !4242, inlinedAt: !6063)
!6071 = !DILocation(line: 2303, column: 42, scope: !6048, atomGroup: 82, atomRank: 2)
!6072 = !DILocation(line: 2303, column: 19, scope: !6048, atomGroup: 80, atomRank: 1)
!6073 = !DILocation(line: 2303, column: 5, scope: !480, atomGroup: 81, atomRank: 1)
!6074 = distinct !{!6074, !6075, !6076}
!6075 = !DILocation(line: 2303, column: 5, scope: !480)
!6076 = !DILocation(line: 2305, column: 5, scope: !480)
!6077 = !DILocation(line: 2306, column: 5, scope: !480)
!6078 = !DILocation(line: 2307, column: 5, scope: !480)
!6079 = !DILocation(line: 2308, column: 21, scope: !6080)
!6080 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2308, column: 5)
!6081 = !DILocation(line: 2308, column: 19, scope: !6080, atomGroup: 595, atomRank: 1)
!6082 = !DILocation(line: 2308, column: 5, scope: !480, atomGroup: 596, atomRank: 1)
!6083 = !DILocation(line: 2309, column: 30, scope: !6084)
!6084 = distinct !DILexicalBlock(scope: !6080, file: !30, line: 2308, column: 46)
!6085 = !DILocation(line: 2309, column: 9, scope: !6084)
!6086 = !DILocation(line: 2308, column: 42, scope: !6080, atomGroup: 87, atomRank: 2)
!6087 = !DILocation(line: 2308, column: 19, scope: !6080, atomGroup: 85, atomRank: 1)
!6088 = !DILocation(line: 2308, column: 5, scope: !480, atomGroup: 86, atomRank: 1)
!6089 = distinct !{!6089, !6090, !6091}
!6090 = !DILocation(line: 2308, column: 5, scope: !480)
!6091 = !DILocation(line: 2310, column: 5, scope: !480)
!6092 = !DILocation(line: 2311, column: 5, scope: !480)
!6093 = !DILocation(line: 2312, column: 21, scope: !6094)
!6094 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2312, column: 5)
!6095 = !DILocation(line: 2312, column: 19, scope: !6094, atomGroup: 597, atomRank: 1)
!6096 = !DILocation(line: 2312, column: 5, scope: !480, atomGroup: 598, atomRank: 1)
!6097 = !DILocation(line: 2313, column: 30, scope: !6098)
!6098 = distinct !DILexicalBlock(scope: !6094, file: !30, line: 2312, column: 46)
!6099 = !DILocation(line: 2313, column: 9, scope: !6098)
!6100 = !DILocation(line: 2312, column: 42, scope: !6094, atomGroup: 92, atomRank: 2)
!6101 = !DILocation(line: 2312, column: 19, scope: !6094, atomGroup: 90, atomRank: 1)
!6102 = !DILocation(line: 2312, column: 5, scope: !480, atomGroup: 91, atomRank: 1)
!6103 = distinct !{!6103, !6104, !6105}
!6104 = !DILocation(line: 2312, column: 5, scope: !480)
!6105 = !DILocation(line: 2314, column: 5, scope: !480)
!6106 = !DILocation(line: 2315, column: 5, scope: !480)
!6107 = !DILocation(line: 2316, column: 21, scope: !6108)
!6108 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2316, column: 5)
!6109 = !DILocation(line: 2316, column: 19, scope: !6108, atomGroup: 599, atomRank: 1)
!6110 = !DILocation(line: 2316, column: 5, scope: !480, atomGroup: 600, atomRank: 1)
!6111 = !DILocation(line: 2317, column: 30, scope: !6112)
!6112 = distinct !DILexicalBlock(scope: !6108, file: !30, line: 2316, column: 46)
!6113 = !DILocation(line: 2317, column: 9, scope: !6112)
!6114 = !DILocation(line: 2316, column: 42, scope: !6108, atomGroup: 97, atomRank: 2)
!6115 = !DILocation(line: 2316, column: 19, scope: !6108, atomGroup: 95, atomRank: 1)
!6116 = !DILocation(line: 2316, column: 5, scope: !480, atomGroup: 96, atomRank: 1)
!6117 = distinct !{!6117, !6118, !6119}
!6118 = !DILocation(line: 2316, column: 5, scope: !480)
!6119 = !DILocation(line: 2318, column: 5, scope: !480)
!6120 = !DILocation(line: 2319, column: 5, scope: !480)
!6121 = !DILocation(line: 2320, column: 21, scope: !6122)
!6122 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2320, column: 5)
!6123 = !DILocation(line: 2320, column: 19, scope: !6122, atomGroup: 601, atomRank: 1)
!6124 = !DILocation(line: 2320, column: 5, scope: !480, atomGroup: 602, atomRank: 1)
!6125 = !DILocation(line: 2321, column: 30, scope: !6126)
!6126 = distinct !DILexicalBlock(scope: !6122, file: !30, line: 2320, column: 46)
!6127 = !DILocation(line: 2321, column: 9, scope: !6126)
!6128 = !DILocation(line: 2320, column: 42, scope: !6122, atomGroup: 102, atomRank: 2)
!6129 = !DILocation(line: 2320, column: 19, scope: !6122, atomGroup: 100, atomRank: 1)
!6130 = !DILocation(line: 2320, column: 5, scope: !480, atomGroup: 101, atomRank: 1)
!6131 = distinct !{!6131, !6132, !6133}
!6132 = !DILocation(line: 2320, column: 5, scope: !480)
!6133 = !DILocation(line: 2322, column: 5, scope: !480)
!6134 = !DILocation(line: 2324, column: 48, scope: !6135)
!6135 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2324, column: 5)
!6136 = !DILocation(line: 2326, column: 5, scope: !480)
!6137 = !DILocation(line: 2327, column: 5, scope: !480)
!6138 = !DILocation(line: 2328, column: 5, scope: !480)
!6139 = !DILocation(line: 2329, column: 5, scope: !480)
!6140 = !DILocation(line: 2330, column: 21, scope: !6141)
!6141 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2330, column: 5)
!6142 = !DILocation(line: 2330, column: 19, scope: !6141, atomGroup: 603, atomRank: 1)
!6143 = !DILocation(line: 2330, column: 5, scope: !480, atomGroup: 604, atomRank: 1)
!6144 = !DILocation(line: 2331, column: 31, scope: !6145)
!6145 = distinct !DILexicalBlock(scope: !6141, file: !30, line: 2330, column: 46)
!6146 = !DILocation(line: 0, scope: !5040, inlinedAt: !6147)
!6147 = distinct !DILocation(line: 2331, column: 9, scope: !6145)
!6148 = !DILocation(line: 1941, column: 10, scope: !5045, inlinedAt: !6147)
!6149 = !DILocation(line: 1941, column: 10, scope: !5045, inlinedAt: !6147, atomGroup: 1, atomRank: 2)
!6150 = !DILocation(line: 1941, column: 9, scope: !5045, inlinedAt: !6147, atomGroup: 1, atomRank: 1)
!6151 = !DILocation(line: 1942, column: 9, scope: !5049, inlinedAt: !6147)
!6152 = !DILocation(line: 1943, column: 9, scope: !5049, inlinedAt: !6147)
!6153 = !DILocation(line: 1944, column: 9, scope: !5049, inlinedAt: !6147)
!6154 = !DILocation(line: 1945, column: 5, scope: !5049, inlinedAt: !6147)
!6155 = !DILocation(line: 2330, column: 42, scope: !6141, atomGroup: 107, atomRank: 2)
!6156 = !DILocation(line: 2330, column: 19, scope: !6141, atomGroup: 105, atomRank: 1)
!6157 = !DILocation(line: 2330, column: 5, scope: !480, atomGroup: 106, atomRank: 1)
!6158 = distinct !{!6158, !6159, !6160}
!6159 = !DILocation(line: 2330, column: 5, scope: !480)
!6160 = !DILocation(line: 2332, column: 5, scope: !480)
!6161 = !DILocation(line: 2333, column: 5, scope: !480)
!6162 = !DILocation(line: 2339, column: 9, scope: !6163)
!6163 = distinct !DILexicalBlock(scope: !480, file: !30, line: 2335, column: 5)
!6164 = !DILocation(line: 2340, column: 80, scope: !6165)
!6165 = distinct !DILexicalBlock(scope: !6163, file: !30, line: 2340, column: 9)
!6166 = !DILocation(line: 2340, column: 103, scope: !6165)
!6167 = !DILocation(line: 2340, column: 171, scope: !6168)
!6168 = distinct !DILexicalBlock(scope: !6165, file: !30, line: 2340, column: 129)
!6169 = !DILocation(line: 2340, column: 232, scope: !6170)
!6170 = distinct !DILexicalBlock(scope: !6165, file: !30, line: 2340, column: 197)
!6171 = !DILocation(line: 2340, column: 289, scope: !6172)
!6172 = distinct !DILexicalBlock(scope: !6170, file: !30, line: 2340, column: 250)
!6173 = !DILocation(line: 2340, column: 346, scope: !6174)
!6174 = distinct !DILexicalBlock(scope: !6172, file: !30, line: 2340, column: 311)
!6175 = !DILocation(line: 2340, column: 407, scope: !6176)
!6176 = distinct !DILexicalBlock(scope: !6174, file: !30, line: 2340, column: 364)
!6177 = !DILocation(line: 2343, column: 1, scope: !480)
!6178 = !DILocation(line: 2343, column: 1, scope: !480, atomGroup: 109, atomRank: 1)
!6179 = !DISubprogram(name: "Port_UpdateTarget", scope: !30, file: !30, line: 2232, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6180 = !DISubprogram(name: "BtlAct_GetPrev", scope: !30, file: !30, line: 2249, type: !1890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6181 = !DISubprogram(name: "Port_HeapFree", scope: !30, file: !30, line: 2276, type: !6182, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6182 = !DISubroutineType(types: !6183)
!6183 = !{!11, !612}
!6184 = !DISubprogram(name: "Port_ThirdDamagedDue", scope: !30, file: !30, line: 2287, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6185 = !DISubprogram(name: "BtlChar_FrameMod", scope: !30, file: !30, line: 2288, type: !823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6186 = !DISubprogram(name: "BtlChars_UpdateHold", scope: !30, file: !30, line: 182, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6187 = !DISubprogram(name: "Port_StoryFinalizePairs", scope: !30, file: !30, line: 2324, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6188 = !DISubprogram(name: "BtlReplay_UpdateViewer", scope: !30, file: !30, line: 189, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6189 = !DISubprogram(name: "BtlFx_UpdateRoster", scope: !30, file: !30, line: 157, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6190 = !DISubprogram(name: "BtlMembers_UpdateQueuedDamage", scope: !30, file: !30, line: 151, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6191 = !DISubprogram(name: "BtlClash_Update", scope: !30, file: !30, line: 190, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6192 = !DISubprogram(name: "Port_ExtraConsumedUpdate", scope: !30, file: !30, line: 2338, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6193 = !DISubprogram(name: "Port_FusionClockTick", scope: !30, file: !30, line: 2340, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6194 = !DISubprogram(name: "Port_FusionControlsTick", scope: !30, file: !30, line: 2340, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6195 = !DISubprogram(name: "Port_FusionConsentTick", scope: !30, file: !30, line: 2340, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6196 = !DISubprogram(name: "Port_ReviveTick", scope: !30, file: !30, line: 2340, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6197 = !DISubprogram(name: "Port_CpuTacticsTick", scope: !30, file: !30, line: 2340, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6198 = !DISubprogram(name: "Port_AssistTick", scope: !30, file: !30, line: 2340, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6199 = !DISubprogram(name: "Port_TrainingHealthTick", scope: !30, file: !30, line: 2340, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6200 = distinct !DISubprogram(name: "BtlChars_PostScene", scope: !30, file: !30, line: 2346, type: !402, scopeLine: 2346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6201, keyInstructions: true)
!6201 = !{!6202}
!6202 = !DILocalVariable(name: "i", scope: !6200, file: !30, line: 2347, type: !10)
!6203 = !DILocation(line: 2349, column: 9, scope: !6204)
!6204 = distinct !DILexicalBlock(scope: !6200, file: !30, line: 2349, column: 9)
!6205 = !DILocation(line: 2349, column: 27, scope: !6204)
!6206 = !DILocation(line: 2349, column: 33, scope: !6204)
!6207 = !DILocation(line: 2349, column: 33, scope: !6204, atomGroup: 1, atomRank: 2)
!6208 = !DILocation(line: 2349, column: 33, scope: !6204, atomGroup: 1, atomRank: 1)
!6209 = !DILocation(line: 2352, column: 9, scope: !6210)
!6210 = distinct !DILexicalBlock(scope: !6200, file: !30, line: 2352, column: 9)
!6211 = !DILocation(line: 2352, column: 27, scope: !6210)
!6212 = !DILocation(line: 2352, column: 33, scope: !6210)
!6213 = !DILocation(line: 2352, column: 33, scope: !6210, atomGroup: 3, atomRank: 2)
!6214 = !DILocation(line: 2352, column: 33, scope: !6210, atomGroup: 3, atomRank: 1)
!6215 = !DILocation(line: 0, scope: !6200)
!6216 = !DILocation(line: 2355, column: 21, scope: !6217)
!6217 = distinct !DILexicalBlock(scope: !6200, file: !30, line: 2355, column: 5)
!6218 = !DILocation(line: 2355, column: 19, scope: !6217, atomGroup: 637, atomRank: 1)
!6219 = !DILocation(line: 2355, column: 5, scope: !6200, atomGroup: 638, atomRank: 1)
!6220 = !DILocation(line: 2356, column: 27, scope: !6221)
!6221 = distinct !DILexicalBlock(scope: !6217, file: !30, line: 2355, column: 46)
!6222 = !DILocation(line: 2356, column: 9, scope: !6221)
!6223 = !DILocation(line: 2355, column: 42, scope: !6217, atomGroup: 8, atomRank: 2)
!6224 = !DILocation(line: 2355, column: 19, scope: !6217, atomGroup: 6, atomRank: 1)
!6225 = !DILocation(line: 2355, column: 5, scope: !6200, atomGroup: 7, atomRank: 1)
!6226 = distinct !{!6226, !6227, !6228}
!6227 = !DILocation(line: 2355, column: 5, scope: !6200)
!6228 = !DILocation(line: 2357, column: 5, scope: !6200)
!6229 = !DILocation(line: 2358, column: 1, scope: !6200, atomGroup: 10, atomRank: 1)
!6230 = distinct !DISubprogram(name: "BtlChars_EndFrame", scope: !30, file: !30, line: 2361, type: !402, scopeLine: 2361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6231, keyInstructions: true)
!6231 = !{!6232}
!6232 = !DILocalVariable(name: "i", scope: !6230, file: !30, line: 2362, type: !10)
!6233 = !DILocation(line: 2364, column: 9, scope: !6234)
!6234 = distinct !DILexicalBlock(scope: !6230, file: !30, line: 2364, column: 9)
!6235 = !DILocation(line: 2364, column: 27, scope: !6234)
!6236 = !DILocation(line: 2364, column: 33, scope: !6234)
!6237 = !DILocation(line: 2364, column: 33, scope: !6234, atomGroup: 1, atomRank: 2)
!6238 = !DILocation(line: 2364, column: 33, scope: !6234, atomGroup: 1, atomRank: 1)
!6239 = !DILocation(line: 2367, column: 5, scope: !6230)
!6240 = !DILocation(line: 2368, column: 9, scope: !6241)
!6241 = distinct !DILexicalBlock(scope: !6230, file: !30, line: 2368, column: 9)
!6242 = !DILocation(line: 2368, column: 27, scope: !6241)
!6243 = !DILocation(line: 2368, column: 33, scope: !6241)
!6244 = !DILocation(line: 2368, column: 33, scope: !6241, atomGroup: 3, atomRank: 2)
!6245 = !DILocation(line: 2368, column: 33, scope: !6241, atomGroup: 3, atomRank: 1)
!6246 = !DILocation(line: 0, scope: !6230)
!6247 = !DILocation(line: 2371, column: 21, scope: !6248)
!6248 = distinct !DILexicalBlock(scope: !6230, file: !30, line: 2371, column: 5)
!6249 = !DILocation(line: 2371, column: 19, scope: !6248, atomGroup: 639, atomRank: 1)
!6250 = !DILocation(line: 2371, column: 5, scope: !6230, atomGroup: 640, atomRank: 1)
!6251 = !DILocation(line: 2372, column: 28, scope: !6252)
!6252 = distinct !DILexicalBlock(scope: !6248, file: !30, line: 2371, column: 46)
!6253 = !DILocation(line: 2372, column: 9, scope: !6252)
!6254 = !DILocation(line: 2371, column: 42, scope: !6248, atomGroup: 8, atomRank: 2)
!6255 = !DILocation(line: 2371, column: 19, scope: !6248, atomGroup: 6, atomRank: 1)
!6256 = !DILocation(line: 2371, column: 5, scope: !6230, atomGroup: 7, atomRank: 1)
!6257 = distinct !{!6257, !6258, !6259}
!6258 = !DILocation(line: 2371, column: 5, scope: !6230)
!6259 = !DILocation(line: 2373, column: 5, scope: !6230)
!6260 = !DILocation(line: 2374, column: 5, scope: !6230)
!6261 = !DILocation(line: 2375, column: 5, scope: !6230)
!6262 = !DILocation(line: 2376, column: 21, scope: !6263)
!6263 = distinct !DILexicalBlock(scope: !6230, file: !30, line: 2376, column: 5)
!6264 = !DILocation(line: 2376, column: 19, scope: !6263, atomGroup: 641, atomRank: 1)
!6265 = !DILocation(line: 2376, column: 5, scope: !6230, atomGroup: 642, atomRank: 1)
!6266 = !DILocation(line: 2377, column: 26, scope: !6267)
!6267 = distinct !DILexicalBlock(scope: !6263, file: !30, line: 2376, column: 46)
!6268 = !DILocation(line: 2377, column: 9, scope: !6267)
!6269 = !DILocation(line: 2376, column: 42, scope: !6263, atomGroup: 13, atomRank: 2)
!6270 = !DILocation(line: 2376, column: 19, scope: !6263, atomGroup: 11, atomRank: 1)
!6271 = !DILocation(line: 2376, column: 5, scope: !6230, atomGroup: 12, atomRank: 1)
!6272 = distinct !{!6272, !6273, !6274}
!6273 = !DILocation(line: 2376, column: 5, scope: !6230)
!6274 = !DILocation(line: 2378, column: 5, scope: !6230)
!6275 = !DILocation(line: 2379, column: 5, scope: !6230)
!6276 = !DILocation(line: 2380, column: 1, scope: !6230)
!6277 = !DILocation(line: 2380, column: 1, scope: !6230, atomGroup: 15, atomRank: 1)
!6278 = !DISubprogram(name: "BtlChange_Update", scope: !30, file: !30, line: 162, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6279 = !DISubprogram(name: "BtlCharSnd_PlayRequests", scope: !30, file: !30, line: 193, type: !402, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6280 = distinct !DISubprogram(name: "Port_AssistCommitPosition", scope: !30, file: !30, line: 2383, type: !6281, scopeLine: 2383, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6283, keyInstructions: true)
!6281 = !DISubroutineType(types: !6282)
!6282 = !{!10, !10, !4411, !15}
!6283 = !{!6284, !6285, !6286, !6287, !6288, !6289, !6290}
!6284 = !DILocalVariable(name: "who", arg: 1, scope: !6280, file: !30, line: 2383, type: !10)
!6285 = !DILocalVariable(name: "position", arg: 2, scope: !6280, file: !30, line: 2383, type: !4411)
!6286 = !DILocalVariable(name: "yaw", arg: 3, scope: !6280, file: !30, line: 2383, type: !15)
!6287 = !DILocalVariable(name: "c", scope: !6280, file: !30, line: 2384, type: !352)
!6288 = !DILocalVariable(name: "obj", scope: !6280, file: !30, line: 2384, type: !262)
!6289 = !DILocalVariable(name: "p", scope: !6280, file: !30, line: 2384, type: !18)
!6290 = !DILocalVariable(name: "j", scope: !6280, file: !30, line: 2384, type: !10)
!6291 = !DILocation(line: 0, scope: !6280)
!6292 = !DILocation(line: 2384, column: 94, scope: !6293, atomGroup: 1, atomRank: 2)
!6293 = distinct !DILexicalBlock(scope: !6280, file: !30, line: 2384, column: 91)
!6294 = !DILocation(line: 2384, column: 96, scope: !6293, atomGroup: 1, atomRank: 1)
!6295 = !DILocation(line: 2384, column: 103, scope: !6293)
!6296 = !DILocation(line: 2384, column: 101, scope: !6293, atomGroup: 2, atomRank: 2)
!6297 = !DILocation(line: 2384, column: 96, scope: !6293, atomGroup: 2, atomRank: 1)
!6298 = !DILocation(line: 2385, column: 4, scope: !6280, atomGroup: 4, atomRank: 3)
!6299 = !DILocation(line: 2385, column: 4, scope: !6280, atomGroup: 4, atomRank: 2)
!6300 = !DILocation(line: 2385, column: 25, scope: !6301, atomGroup: 5, atomRank: 2)
!6301 = distinct !DILexicalBlock(scope: !6280, file: !30, line: 2385, column: 24)
!6302 = !DILocation(line: 2385, column: 26, scope: !6301, atomGroup: 5, atomRank: 1)
!6303 = !DILocation(line: 2385, column: 28, scope: !6301)
!6304 = !DILocation(line: 2385, column: 28, scope: !6301, atomGroup: 6, atomRank: 2)
!6305 = !DILocation(line: 2385, column: 26, scope: !6301, atomGroup: 6, atomRank: 1)
!6306 = !DILocation(line: 2385, column: 61, scope: !6280, atomGroup: 8, atomRank: 3)
!6307 = !DILocation(line: 2385, column: 61, scope: !6280, atomGroup: 8, atomRank: 2)
!6308 = !DILocation(line: 2385, column: 83, scope: !6309, atomGroup: 9, atomRank: 2)
!6309 = distinct !DILexicalBlock(scope: !6280, file: !30, line: 2385, column: 82)
!6310 = !DILocation(line: 2385, column: 82, scope: !6309, atomGroup: 9, atomRank: 1)
!6311 = !DILocation(line: 2386, column: 23, scope: !6312)
!6312 = distinct !DILexicalBlock(scope: !6313, file: !30, line: 2386, column: 21)
!6313 = distinct !DILexicalBlock(scope: !6280, file: !30, line: 2386, column: 2)
!6314 = !DILocation(line: 2386, column: 44, scope: !6312, atomGroup: 14, atomRank: 1)
!6315 = !DILocation(line: 2386, column: 44, scope: !6312, atomGroup: 647, atomRank: 1)
!6316 = !DILocation(line: 2386, column: 44, scope: !6312, atomGroup: 651, atomRank: 1)
!6317 = !DILocation(line: 2387, column: 26, scope: !6280, atomGroup: 22, atomRank: 3)
!6318 = !DILocation(line: 2387, column: 4, scope: !6280, atomGroup: 22, atomRank: 2)
!6319 = !DILocation(line: 2387, column: 65, scope: !6320, atomGroup: 26, atomRank: 2)
!6320 = distinct !DILexicalBlock(scope: !6280, file: !30, line: 2387, column: 44)
!6321 = !DILocation(line: 2387, column: 64, scope: !6320, atomGroup: 26, atomRank: 1)
!6322 = !DILocation(line: 2387, column: 65, scope: !6320, atomGroup: 655, atomRank: 2)
!6323 = !DILocation(line: 2387, column: 60, scope: !6320)
!6324 = !DILocation(line: 2387, column: 64, scope: !6320, atomGroup: 655, atomRank: 1)
!6325 = !DILocation(line: 2387, column: 65, scope: !6320, atomGroup: 659, atomRank: 2)
!6326 = !DILocation(line: 2387, column: 64, scope: !6320, atomGroup: 659, atomRank: 1)
!6327 = !DILocation(line: 2387, column: 77, scope: !6280)
!6328 = !DILocation(line: 2387, column: 81, scope: !6280, atomGroup: 29, atomRank: 1)
!6329 = !DILocation(line: 2387, column: 84, scope: !6280)
!6330 = !DILocation(line: 2387, column: 88, scope: !6280, atomGroup: 30, atomRank: 1)
!6331 = !DILocation(line: 2387, column: 103, scope: !6280)
!6332 = !DILocation(line: 2387, column: 112, scope: !6280, atomGroup: 32, atomRank: 1)
!6333 = !DILocation(line: 2387, column: 93, scope: !6280)
!6334 = !DILocation(line: 2387, column: 102, scope: !6280, atomGroup: 31, atomRank: 1)
!6335 = !DILocation(line: 2388, column: 2, scope: !6280)
!6336 = !DILocation(line: 2388, column: 26, scope: !6280)
!6337 = !DILocation(line: 2388, column: 49, scope: !6280)
!6338 = !DILocation(line: 2388, column: 78, scope: !6280, atomGroup: 33, atomRank: 1)
!6339 = !DILocation(line: 2389, column: 1, scope: !6280, atomGroup: 34, atomRank: 1)
!6340 = distinct !DISubprogram(name: "Port_DefusionBurst", scope: !30, file: !30, line: 2395, type: !698, scopeLine: 2395, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6341, keyInstructions: true)
!6341 = !{!6342, !6343, !6344, !6345, !6347}
!6342 = !DILocalVariable(name: "who", arg: 1, scope: !6340, file: !30, line: 2395, type: !11)
!6343 = !DILocalVariable(name: "c", scope: !6340, file: !30, line: 2397, type: !352)
!6344 = !DILocalVariable(name: "obj", scope: !6340, file: !30, line: 2397, type: !262)
!6345 = !DILocalVariable(name: "point", scope: !6340, file: !30, line: 2397, type: !6346)
!6346 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 128, elements: !134)
!6347 = !DILocalVariable(name: "j", scope: !6340, file: !30, line: 2397, type: !11)
!6348 = distinct !DIAssignID()
!6349 = !DILocation(line: 0, scope: !6340)
!6350 = !DILocation(line: 2397, column: 109, scope: !6340)
!6351 = !DILocation(line: 2398, column: 8, scope: !6352, atomGroup: 1, atomRank: 2)
!6352 = distinct !DILexicalBlock(scope: !6340, file: !30, line: 2398, column: 5)
!6353 = !DILocation(line: 2398, column: 10, scope: !6352, atomGroup: 1, atomRank: 1)
!6354 = !DILocation(line: 2398, column: 17, scope: !6352)
!6355 = !DILocation(line: 2398, column: 15, scope: !6352, atomGroup: 2, atomRank: 2)
!6356 = !DILocation(line: 2398, column: 10, scope: !6352, atomGroup: 2, atomRank: 1)
!6357 = !DILocation(line: 2398, column: 45, scope: !6340, atomGroup: 4, atomRank: 3)
!6358 = !DILocation(line: 2398, column: 66, scope: !6340, atomGroup: 5, atomRank: 3)
!6359 = !DILocation(line: 2398, column: 66, scope: !6340, atomGroup: 5, atomRank: 2)
!6360 = !DILocation(line: 2398, column: 88, scope: !6361, atomGroup: 6, atomRank: 2)
!6361 = distinct !DILexicalBlock(scope: !6340, file: !30, line: 2398, column: 87)
!6362 = !DILocation(line: 2398, column: 87, scope: !6361, atomGroup: 6, atomRank: 1)
!6363 = !DILocation(line: 2398, column: 45, scope: !6340, atomGroup: 4, atomRank: 2)
!6364 = !DILocation(line: 2399, column: 2, scope: !6340)
!6365 = !DILocation(line: 2399, column: 52, scope: !6340)
!6366 = !DILocation(line: 2399, column: 27, scope: !6340)
!6367 = !DILocation(line: 2400, column: 23, scope: !6368)
!6368 = distinct !DILexicalBlock(scope: !6369, file: !30, line: 2400, column: 21)
!6369 = distinct !DILexicalBlock(scope: !6340, file: !30, line: 2400, column: 2)
!6370 = !DILocation(line: 2400, column: 41, scope: !6368, atomGroup: 11, atomRank: 1)
!6371 = !DILocation(line: 2400, column: 41, scope: !6368, atomGroup: 665, atomRank: 1)
!6372 = !DILocation(line: 2400, column: 41, scope: !6368, atomGroup: 669, atomRank: 1)
!6373 = !DILocation(line: 2401, column: 19, scope: !6340)
!6374 = !DILocation(line: 2401, column: 2, scope: !6340)
!6375 = !DILocation(line: 2402, column: 1, scope: !6340)
!6376 = !DILocation(line: 2402, column: 1, scope: !6340, atomGroup: 16, atomRank: 1)
!6377 = !DISubprogram(name: "BtlObjFlash_Start", scope: !30, file: !30, line: 2396, type: !6378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6378 = !DISubroutineType(types: !6379)
!6379 = !{!11, !651, !11}
!6380 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !30, file: !30, line: 2397, type: !6381, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6381 = !DISubroutineType(types: !6382)
!6382 = !{null, !11, !11, !840}
!6383 = !DISubprogram(name: "ScrWarp_Spawn", scope: !30, file: !30, line: 2396, type: !6384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6384 = !DISubroutineType(types: !6385)
!6385 = !{!11, !11, !840, !16, !16, !16, !16, !16}
!6386 = distinct !DISubprogram(name: "Port_AssistQteSample", scope: !30, file: !30, line: 2407, type: !6387, scopeLine: 2407, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6390, keyInstructions: true)
!6387 = !DISubroutineType(types: !6388)
!6388 = !{!11, !11, !612, !6389}
!6389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!6390 = !{!6391, !6392, !6393, !6394, !6395, !6396, !6397}
!6391 = !DILocalVariable(name: "objectId", arg: 1, scope: !6386, file: !30, line: 2407, type: !11)
!6392 = !DILocalVariable(name: "anim", arg: 2, scope: !6386, file: !30, line: 2407, type: !612)
!6393 = !DILocalVariable(name: "ratio", arg: 3, scope: !6386, file: !30, line: 2407, type: !6389)
!6394 = !DILocalVariable(name: "leader", scope: !6386, file: !30, line: 2410, type: !11)
!6395 = !DILocalVariable(name: "a", scope: !6386, file: !30, line: 2410, type: !11)
!6396 = !DILocalVariable(name: "p", scope: !6386, file: !30, line: 2410, type: !16)
!6397 = !DILocalVariable(name: "c", scope: !6386, file: !30, line: 2410, type: !352)
!6398 = !DILocation(line: 0, scope: !6386)
!6399 = !DILocation(line: 2410, column: 13, scope: !6386, atomGroup: 1, atomRank: 2)
!6400 = !DILocation(line: 2411, column: 11, scope: !6401, atomGroup: 2, atomRank: 2)
!6401 = distinct !DILexicalBlock(scope: !6386, file: !30, line: 2411, column: 5)
!6402 = !DILocation(line: 2411, column: 11, scope: !6401, atomGroup: 2, atomRank: 1)
!6403 = !DILocation(line: 2411, column: 25, scope: !6386, atomGroup: 4, atomRank: 3)
!6404 = !DILocation(line: 2411, column: 47, scope: !6386, atomGroup: 5, atomRank: 2)
!6405 = !DILocation(line: 2412, column: 12, scope: !6406, atomGroup: 6, atomRank: 1)
!6406 = distinct !DILexicalBlock(scope: !6386, file: !30, line: 2412, column: 5)
!6407 = !DILocation(line: 2413, column: 4, scope: !6386, atomGroup: 12, atomRank: 2)
!6408 = !DILocation(line: 2413, column: 33, scope: !6409, atomGroup: 13, atomRank: 2)
!6409 = distinct !DILexicalBlock(scope: !6386, file: !30, line: 2413, column: 30)
!6410 = !DILocation(line: 2413, column: 36, scope: !6409, atomGroup: 13, atomRank: 1)
!6411 = !DILocation(line: 2414, column: 7, scope: !6386, atomGroup: 16, atomRank: 1)
!6412 = !DILocation(line: 2414, column: 18, scope: !6386, atomGroup: 18, atomRank: 2)
!6413 = !DILocation(line: 2414, column: 17, scope: !6386, atomGroup: 18, atomRank: 1)
!6414 = !DILocation(line: 2414, column: 16, scope: !6386, atomGroup: 17, atomRank: 1)
!6415 = !DILocation(line: 2414, column: 25, scope: !6386, atomGroup: 19, atomRank: 1)
!6416 = !DILocation(line: 2415, column: 1, scope: !6386, atomGroup: 20, atomRank: 1)
!6417 = distinct !DISubprogram(name: "Port_ScenarioActorForm", scope: !30, file: !30, line: 2418, type: !1478, scopeLine: 2418, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !6418, keyInstructions: true)
!6418 = !{!6419, !6420}
!6419 = !DILocalVariable(name: "who", arg: 1, scope: !6417, file: !30, line: 2418, type: !11)
!6420 = !DILocalVariable(name: "c", scope: !6417, file: !30, line: 2418, type: !352)
!6421 = !DILocation(line: 0, scope: !6417)
!6422 = !DILocation(line: 2418, column: 68, scope: !6417, atomGroup: 2, atomRank: 2)
!6423 = !DILocation(line: 2418, column: 71, scope: !6417, atomGroup: 2, atomRank: 1)
!6424 = !DILocation(line: 2418, column: 77, scope: !6417)
!6425 = !DILocation(line: 2418, column: 76, scope: !6417, atomGroup: 3, atomRank: 2)
!6426 = !DILocation(line: 2418, column: 65, scope: !6417, atomGroup: 3, atomRank: 1)
!6427 = !DILocation(line: 2418, column: 96, scope: !6417)
!6428 = !DILocation(line: 2418, column: 65, scope: !6417)
!6429 = !DILocation(line: 2418, column: 65, scope: !6417, atomGroup: 1, atomRank: 3)
!6430 = !DILocation(line: 2418, column: 65, scope: !6417, atomGroup: 1, atomRank: 2)
!6431 = !DILocation(line: 2418, column: 122, scope: !6417, atomGroup: 5, atomRank: 2)
!6432 = !DILocation(line: 2418, column: 122, scope: !6417, atomGroup: 5, atomRank: 1)
!6433 = !DILocation(line: 2418, column: 124, scope: !6417)
!6434 = !DILocation(line: 2418, column: 148, scope: !6417)
!6435 = !DILocation(line: 2418, column: 122, scope: !6417)
!6436 = !DILocation(line: 2418, column: 122, scope: !6417, atomGroup: 6, atomRank: 2)
!6437 = !DILocation(line: 2418, column: 115, scope: !6417, atomGroup: 6, atomRank: 1)
!6438 = !DISubprogram(name: "Port_Beta8Ssj4Load", scope: !30, file: !30, line: 355, type: !6381, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6439 = !DISubprogram(name: "Port_PatchSkillText", scope: !30, file: !30, line: 352, type: !6440, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6440 = !DISubroutineType(types: !6441)
!6441 = !{null, !11, !11, !840, !840}
!6442 = !DISubprogram(name: "Port_BattleScaleObjectChanged", scope: !30, file: !30, line: 360, type: !1485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6443 = !DISubprogram(name: "fopen", scope: !438, file: !438, line: 654, type: !6444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6444 = !DISubroutineType(types: !6445)
!6445 = !{!436, !5547, !5547}
!6446 = !DISubprogram(name: "setvbuf", scope: !438, file: !438, line: 742, type: !6447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6447 = !DISubroutineType(types: !6448)
!6448 = !{!11, !5546, !6449, !11, !6450}
!6449 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !300)
!6450 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !6451, line: 40, baseType: !61)
!6451 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!6452 = !DISubprogram(name: "fflush", scope: !438, file: !438, line: 642, type: !6453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6453 = !DISubroutineType(types: !6454)
!6454 = !{!11, !436}
!6455 = !DISubprogram(name: "fclose", scope: !438, file: !438, line: 633, type: !6453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6456 = !DISubprogram(name: "Port_StoryAuthoredVictim", scope: !30, file: !30, line: 1078, type: !6457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6457 = !DISubroutineType(types: !6458)
!6458 = !{!11, !11, !11, !11}
!6459 = !DISubprogram(name: "BtlMove_IsBlockedByOpponent", scope: !30, file: !30, line: 1079, type: !6460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6460 = !DISubroutineType(types: !6461)
!6461 = !{!11, !840}
!6462 = !DISubprogram(name: "Port_sqrtf", scope: !30, file: !30, line: 1818, type: !6463, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6463 = !DISubroutineType(types: !6464)
!6464 = !{!16, !15}
!6465 = !DISubprogram(name: "Port_EftShotFx_StartCinematic", scope: !30, file: !30, line: 1797, type: !6466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6466 = !DISubroutineType(types: !6467)
!6467 = !{!10, !10, !13}
!6468 = !DISubprogram(name: "Port_Case06BreakSupport", scope: !30, file: !30, line: 1762, type: !6469, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!6469 = !DISubroutineType(types: !6470)
!6470 = !{!11, !4411, !15, !15, !11}

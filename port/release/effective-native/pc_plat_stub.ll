; ModuleID = '/src/port/src/plat_stub.c'
source_filename = "/src/port/src/plat_stub.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.timespec = type { i64, i32 }

@sStoreBp = internal unnamed_addr global i32 0, align 4, !dbg !0
@sStoreW = internal unnamed_addr global i32 0, align 4, !dbg !546
@sStoreH = internal unnamed_addr global i32 0, align 4, !dbg !548
@sVsyncHandler = internal unnamed_addr global ptr null, align 8, !dbg !543
@gPortSleptNs = dso_local local_unnamed_addr global i64 0, section ".porthst", align 8, !dbg !41
@gPortPaceShiftNs = dso_local local_unnamed_addr global i32 0, section ".porthst", align 4, !dbg !43
@gPortLiveBlanks = dso_local local_unnamed_addr global i32 0, section ".porthst", align 4, !dbg !45
@sPaceNext = internal unnamed_addr global i64 0, section ".porthst", align 8, !dbg !560
@sSpeedPercent = internal unnamed_addr global i32 -1, section ".porthst", align 4, !dbg !562
@.str = private unnamed_addr constant [11 x i8] c"game_speed\00", align 1, !dbg !47
@Port_LagMark.on = internal unnamed_addr global i32 -1, section ".porthst", align 4, !dbg !52
@Port_LagMark.first = internal unnamed_addr global i64 0, section ".porthst", align 8, !dbg !60
@.str.1 = private unnamed_addr constant [12 x i8] c"BT3_LAG_LOG\00", align 1, !dbg !62
@.str.2 = private unnamed_addr constant [14 x i8] c"lag %c %u %u\0A\00", align 1, !dbg !67
@gGsFrame = external local_unnamed_addr global i32, align 4
@sLateOn = internal unnamed_addr global i32 -1, section ".porthst", align 4, !dbg !564
@.str.3 = private unnamed_addr constant [15 x i8] c"BT3_LATE_INPUT\00", align 1, !dbg !72
@.str.4 = private unnamed_addr constant [11 x i8] c"late_input\00", align 1, !dbg !77
@gPortResim = external local_unnamed_addr global i32, align 4
@.str.5 = private unnamed_addr constant [10 x i8] c"BT3_PACED\00", align 1, !dbg !79
@.str.6 = private unnamed_addr constant [13 x i8] c"BT3_UNCAPPED\00", align 1, !dbg !84
@gsInterp = external local_unnamed_addr global i32, align 4
@sLateOwed = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !566
@Port_VBlank.enabled = internal unnamed_addr global i32 -1, align 4, !dbg !89
@Port_VBlank.samples = internal unnamed_addr global i32 0, align 4, !dbg !105
@Port_VBlank.total = internal unnamed_addr global i64 0, align 8, !dbg !107
@Port_VBlank.peak = internal unnamed_addr global i64 0, align 8, !dbg !109
@.str.7 = private unnamed_addr constant [16 x i8] c"BT3_HUD_PROFILE\00", align 1, !dbg !111
@.str.8 = private unnamed_addr constant [74 x i8] c"bt3: hud-profile snapshot avg_us=%llu peak_us=%llu samples=%u (CPU only)\0A\00", align 1, !dbg !116
@Port_VBlank.table = internal unnamed_addr global ptr null, section ".porthst", align 8, !dbg !121
@Port_VBlank.tried = internal unnamed_addr global i1 false, section ".porthst", align 4, !dbg !650
@.str.9 = private unnamed_addr constant [14 x i8] c"BT3_PAD_TABLE\00", align 1, !dbg !138
@.str.10 = private unnamed_addr constant [3 x i8] c"wb\00", align 1, !dbg !140
@gPortVBlanks = dso_local local_unnamed_addr global i32 0, align 4, !dbg !550
@sPadSockets = internal unnamed_addr global i32 0, align 4, !dbg !552
@sPadPlay = internal unnamed_addr global ptr null, section ".porthst", align 8, !dbg !608
@sAspectMilli = internal unnamed_addr global i32 -1, section ".porthst", align 4, !dbg !636
@.str.11 = private unnamed_addr constant [13 x i8] c"aspect_milli\00", align 1, !dbg !145
@.str.12 = private unnamed_addr constant [9 x i8] c"BT3_WIDE\00", align 1, !dbg !147
@.str.13 = private unnamed_addr constant [11 x i8] c"BT3_ASPECT\00", align 1, !dbg !152
@.str.14 = private unnamed_addr constant [6 x i8] c"%d:%d\00", align 1, !dbg !154
@.str.15 = private unnamed_addr constant [11 x i8] c"BT3_WINDOW\00", align 1, !dbg !159
@.str.16 = private unnamed_addr constant [6 x i8] c"%dx%d\00", align 1, !dbg !161
@Port_AspectMilli.at = internal unnamed_addr global i32 -2, align 4, !dbg !163
@Port_AspectMilli.to = internal unnamed_addr global i32 0, align 4, !dbg !184
@.str.17 = private unnamed_addr constant [14 x i8] c"BT3_ASPECT_AT\00", align 1, !dbg !186
@.str.18 = private unnamed_addr constant [9 x i8] c"%d:%d:%d\00", align 1, !dbg !188
@Port_ThirdChara.id = internal unnamed_addr global i32 -2, align 4, !dbg !190
@.str.19 = private unnamed_addr constant [10 x i8] c"BT3_THIRD\00", align 1, !dbg !193
@gPortExtraSlot = dso_local local_unnamed_addr global [14 x i32] [i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1], align 16, !dbg !195
@gPortExtraObj = dso_local local_unnamed_addr global [14 x i32] [i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1], align 16, !dbg !198
@Port_Dbg2.count = internal unnamed_addr global i32 0, align 4, !dbg !200
@.str.20 = private unnamed_addr constant [12 x i8] c"BT3_HEAPCHK\00", align 1, !dbg !209
@.str.21 = private unnamed_addr constant [20 x i8] c"bt3: dbg: %s %d %d\0A\00", align 1, !dbg !211
@.str.22 = private unnamed_addr constant [35 x i8] c"bt3: ground-charge %s %d %d %d %d\0A\00", align 1, !dbg !216
@.str.23 = private unnamed_addr constant [29 x i8] c"bt3: dbg: %s: %d %#x %#x %d\0A\00", align 1, !dbg !221
@.str.24 = private unnamed_addr constant [54 x i8] c"bt3: EFFECT ARENA %d IS FULL: %d bytes, %d asked for\0A\00", align 1, !dbg !226
@.str.25 = private unnamed_addr constant [65 x i8] c"bt3: effect textures: more than fit in one frame (%s: %d of %d)\0A\00", align 1, !dbg !231
@.str.26 = private unnamed_addr constant [21 x i8] c"textures in the list\00", align 1, !dbg !236
@.str.27 = private unnamed_addr constant [29 x i8] c"the images end at VRAM block\00", align 1, !dbg !241
@Port_HeapCheck.on = internal unnamed_addr global i32 -1, align 4, !dbg !243
@Port_HeapCheck.said = internal unnamed_addr global i1 false, align 4, !dbg !651
@gHeapStart = external local_unnamed_addr global [0 x i32], align 4
@gHeapEnd = external local_unnamed_addr global [0 x i32], align 4
@.str.28 = private unnamed_addr constant [57 x i8] c"bt3: HEAP BROKEN at \22%s\22: the block at %p is not a block\00", align 1, !dbg !254
@.str.29 = private unnamed_addr constant [67 x i8] c"; the one before it: data %#x, %d bytes asked (block %d), used %d\0A\00", align 1, !dbg !259
@.str.30 = private unnamed_addr constant [14 x i8] c" (the first)\0A\00", align 1, !dbg !264
@.str.31 = private unnamed_addr constant [12 x i8] c"BT3_TEST_HP\00", align 1, !dbg !266
@.str.32 = private unnamed_addr constant [108 x i8] c"bt3: the third fighter is made to transform at frame %d (picture %u): transformation %d, into character %d\0A\00", align 1, !dbg !268
@Port_ThirdDamagedDue.at = internal unnamed_addr global i32 -2, align 4, !dbg !273
@.str.33 = private unnamed_addr constant [18 x i8] c"BT3_THIRD_DAMAGED\00", align 1, !dbg !280
@.str.34 = private unnamed_addr constant [93 x i8] c"bt3: the third fighter is told it was hit by a finishing technique at frame %d (picture %u)\0A\00", align 1, !dbg !285
@Port_DemoHud.on = internal unnamed_addr global i32 -1, align 4, !dbg !290
@.str.35 = private unnamed_addr constant [13 x i8] c"BT3_DEMO_HUD\00", align 1, !dbg !293
@Port_HudTestRows.n = internal unnamed_addr global i32 -1, align 4, !dbg !295
@.str.36 = private unnamed_addr constant [13 x i8] c"BT3_HUD_ROWS\00", align 1, !dbg !298
@.str.37 = private unnamed_addr constant [13 x i8] c"BT3_THIRD_AI\00", align 1, !dbg !300
@gPortMenuMode = external local_unnamed_addr global i32, align 4
@sMenus43 = internal unnamed_addr global i32 -1, section ".porthst", align 4, !dbg !648
@.str.38 = private unnamed_addr constant [9 x i8] c"menus_43\00", align 1, !dbg !302
@Port_ClashPairLog.on = internal unnamed_addr global i32 -1, align 4, !dbg !304
@.str.39 = private unnamed_addr constant [19 x i8] c"BT3_CLASH_PAIR_LOG\00", align 1, !dbg !316
@.str.40 = private unnamed_addr constant [81 x i8] c"bt3: clash: frame %u: %s: fighters %d and %d, counts %d and %d, fighter %d wins\0A\00", align 1, !dbg !321
@.str.41 = private unnamed_addr constant [46 x i8] c"bt3: clash: frame %u: %s: fighters %d and %d\0A\00", align 1, !dbg !326
@sForceClashCalls = internal unnamed_addr global i32 0, align 4, !dbg !556
@sForceClashNext = internal unnamed_addr global i32 0, align 4, !dbg !558
@Port_ForceClash.every = internal global i32 -1, align 4, !dbg !331
@Port_ForceClash.fa = internal global i32 0, align 4, !dbg !343
@Port_ForceClash.fb = internal global i32 0, align 4, !dbg !345
@Port_ForceClash.kind = internal global i32 1, align 4, !dbg !347
@.str.42 = private unnamed_addr constant [16 x i8] c"BT3_FORCE_CLASH\00", align 1, !dbg !349
@.str.43 = private unnamed_addr constant [12 x i8] c"%d,%d,%d,%d\00", align 1, !dbg !351
@Port_CamLog.on = internal unnamed_addr global i32 -1, align 4, !dbg !353
@Port_CamLog.last = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !366
@.str.44 = private unnamed_addr constant [12 x i8] c"BT3_CAM_LOG\00", align 1, !dbg !369
@.str.45 = private unnamed_addr constant [46 x i8] c"bt3: camera: fighter %d's cut (target %d) %s\0A\00", align 1, !dbg !371
@.str.46 = private unnamed_addr constant [17 x i8] c"takes the screen\00", align 1, !dbg !373
@.str.47 = private unnamed_addr constant [20 x i8] c"kept off the screen\00", align 1, !dbg !378
@Port_HoldLog.on = internal unnamed_addr global i32 -1, align 4, !dbg !380
@Port_HoldLog.frames = internal unnamed_addr global i32 0, align 4, !dbg !391
@Port_HoldLog.last = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !393
@.str.48 = private unnamed_addr constant [86 x i8] c"bt3: camera: fighter %d's hold (level %d) on fighter %d only (%d frames held so far)\0A\00", align 1, !dbg !395
@Port_TargetTestFlick.period = internal unnamed_addr global i32 -1, align 4, !dbg !400
@Port_TargetTestFlick.frames = internal unnamed_addr global i32 0, align 4, !dbg !408
@.str.49 = private unnamed_addr constant [17 x i8] c"BT3_TARGET_FLICK\00", align 1, !dbg !410
@Port_CamFollowLog.on = internal unnamed_addr global i32 -1, align 4, !dbg !412
@.str.50 = private unnamed_addr constant [76 x i8] c"bt3: target: fighter %d's camera on %d, the game's target %d (action 0x%X)\0A\00", align 1, !dbg !425
@Port_TargetLog.on = internal unnamed_addr global i32 -1, align 4, !dbg !430
@.str.51 = private unnamed_addr constant [58 x i8] c"bt3: target: fighter %d chooses fighter %d (screen x %d)\0A\00", align 1, !dbg !441
@.str.52 = private unnamed_addr constant [64 x i8] c"bt3: target: fighter %d's choice %d is down: the nearest again\0A\00", align 1, !dbg !446
@Port_SpectateLog.on = internal unnamed_addr global i32 -1, align 4, !dbg !451
@.str.53 = private unnamed_addr constant [17 x i8] c"BT3_SPECTATE_LOG\00", align 1, !dbg !458
@.str.54 = private unnamed_addr constant [40 x i8] c"bt3: player %d watches fighter %d (%s)\0A\00", align 1, !dbg !460
@.str.55 = private unnamed_addr constant [20 x i8] c"its fighter is down\00", align 1, !dbg !465
@.str.56 = private unnamed_addr constant [26 x i8] c"the one watched went down\00", align 1, !dbg !467
@.str.57 = private unnamed_addr constant [3 x i8] c"R3\00", align 1, !dbg !472
@Port_BeamLog.on = internal unnamed_addr global i32 -1, align 4, !dbg !474
@.str.58 = private unnamed_addr constant [13 x i8] c"BT3_BEAM_LOG\00", align 1, !dbg !481
@.str.59 = private unnamed_addr constant [67 x i8] c"bt3: beam of fighter %d also hits fighter %d (its own victim: %d)\0A\00", align 1, !dbg !483
@.str.60 = private unnamed_addr constant [79 x i8] c"bt3: the frame's display list took %ld bytes, past its buffer of %ld: stopped\0A\00", align 1, !dbg !485
@Port_B1Log.on = internal unnamed_addr global i32 -1, align 4, !dbg !490
@Port_B1Log.n = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !495
@.str.61 = private unnamed_addr constant [11 x i8] c"BT3_B1_LOG\00", align 1, !dbg !498
@.str.62 = private unnamed_addr constant [86 x i8] c"bt3: fighter %d stands with its input dropped for 'the opponent is down' (%u frames)\0A\00", align 1, !dbg !500
@Port_FreezeCount.on = internal unnamed_addr global i32 -1, align 4, !dbg !502
@Port_FreezeCount.frame = internal unnamed_addr global i32 0, align 4, !dbg !510
@.str.63 = private unnamed_addr constant [17 x i8] c"BT3_FREEZE_COUNT\00", align 1, !dbg !512
@.str.64 = private unnamed_addr constant [40 x i8] c"bt3: held %d of %d fighters (frame %d)\0A\00", align 1, !dbg !514
@Port_FreezeLog.on = internal unnamed_addr global i32 -1, align 4, !dbg !516
@Port_FreezeLog.calls = internal unnamed_addr global i32 0, align 4, !dbg !527
@.str.65 = private unnamed_addr constant [15 x i8] c"BT3_FREEZE_LOG\00", align 1, !dbg !529
@.str.66 = private unnamed_addr constant [61 x i8] c"bt3: freeze %d: fighter %d of %d: level %d, action 0x%X, %s\0A\00", align 1, !dbg !531
@.str.67 = private unnamed_addr constant [7 x i8] c"frozen\00", align 1, !dbg !536
@.str.68 = private unnamed_addr constant [7 x i8] c"moving\00", align 1, !dbg !541
@gPortExtraObjs = dso_local local_unnamed_addr global i32 0, align 4, !dbg !554
@sPaceLate = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !594
@vblank_wait.asked = internal unnamed_addr global i1 false, align 4, !dbg !652
@sPaceReset = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !596
@sPacePrev = internal unnamed_addr global i64 0, section ".porthst", align 8, !dbg !598
@sPaceMin = internal unnamed_addr global i64 -1, section ".porthst", align 8, !dbg !600
@sPaceMax = internal unnamed_addr global i64 0, section ".porthst", align 8, !dbg !602
@sPaceOff = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !604
@sPaceCount = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !606
@.str.69 = private unnamed_addr constant [15 x i8] c"BT3_GS_VERBOSE\00", align 1, !dbg !587
@.str.70 = private unnamed_addr constant [103 x i8] c"pace: 60 vertical blanks: %u.%02u to %u.%02u ms apart, %u reached late (not waited for), %u new grids\0A\00", align 1, !dbg !589
@sPadLast = internal global [4 x <{ i8, i8, i8, i8, i8, i8, [12 x i8] }>] [<{ i8, i8, i8, i8, i8, i8, [12 x i8] }> <{ i8 -1, i8 -1, i8 -128, i8 -128, i8 -128, i8 -128, [12 x i8] zeroinitializer }>, <{ i8, i8, i8, i8, i8, i8, [12 x i8] }> <{ i8 -1, i8 -1, i8 -128, i8 -128, i8 -128, i8 -128, [12 x i8] zeroinitializer }>, <{ i8, i8, i8, i8, i8, i8, [12 x i8] }> <{ i8 -1, i8 -1, i8 -128, i8 -128, i8 -128, i8 -128, [12 x i8] zeroinitializer }>, <{ i8, i8, i8, i8, i8, i8, [12 x i8] }> <{ i8 -1, i8 -1, i8 -128, i8 -128, i8 -128, i8 -128, [12 x i8] zeroinitializer }>], align 16, !dbg !610
@sPadFilesTried = internal unnamed_addr global i1 false, section ".porthst", align 4, !dbg !653
@.str.72 = private unnamed_addr constant [13 x i8] c"BT3_PAD_PLAY\00", align 1, !dbg !615
@.str.73 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !617
@.str.74 = private unnamed_addr constant [12 x i8] c"BT3_PAD_REC\00", align 1, !dbg !619
@sPadRec = internal unnamed_addr global ptr null, section ".porthst", align 8, !dbg !634
@pad_read.said = internal unnamed_addr global i1 false, section ".porthst", align 4, !dbg !654
@.str.75 = private unnamed_addr constant [35 x i8] c"bt3: the recorded input has ended\0A\00", align 1, !dbg !630
@third_transform_next.p = internal unnamed_addr global ptr null, align 8, !dbg !638
@third_transform_next.at = internal unnamed_addr global i32 -2, align 4, !dbg !644
@.str.76 = private unnamed_addr constant [20 x i8] c"BT3_THIRD_TRANSFORM\00", align 1, !dbg !646

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceSifInitIopHeap() local_unnamed_addr #0 !dbg !663 {
  ret i32 0, !dbg !664
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @sceSifAllocIopHeap(i32 noundef %0) local_unnamed_addr #1 !dbg !665 {
    #dbg_value(i32 %0, !669, !DIExpression(), !670)
  %2 = sext i32 %0 to i64, !dbg !671
  %3 = tail call ptr @Port_LowAlloc(i64 noundef %2) #14, !dbg !672
  ret ptr %3, !dbg !673
}

; Function Attrs: noimplicitfloat
declare !dbg !674 dso_local ptr @Port_LowAlloc(i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @sceSifFreeIopHeap(ptr noundef %0) local_unnamed_addr #1 !dbg !677 {
    #dbg_value(ptr %0, !681, !DIExpression(), !682)
  tail call void @Port_LowFree(ptr noundef %0) #14, !dbg !683
  ret i32 0, !dbg !684
}

; Function Attrs: noimplicitfloat
declare !dbg !685 dso_local void @Port_LowFree(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceSifQueryTotalFreeMemSize() local_unnamed_addr #0 !dbg !688 {
  ret i32 1048576, !dbg !689
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceSifQueryMaxFreeMemSize() local_unnamed_addr #0 !dbg !690 {
  ret i32 1048576, !dbg !691
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local noundef i32 @sceSifBindRpc(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !692 {
    #dbg_value(ptr %0, !696, !DIExpression(), !699)
    #dbg_value(i32 %1, !697, !DIExpression(), !699)
    #dbg_value(i32 %2, !698, !DIExpression(), !699)
  %4 = ptrtoint ptr %0 to i64, !dbg !700
  %5 = trunc i64 %4 to i32, !dbg !701
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !702
  store i32 %5, ptr %6, align 4, !dbg !703
  ret i32 0, !dbg !704
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @func_002B4AF0() local_unnamed_addr #0 !dbg !705 {
  ret i32 0, !dbg !706
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceSifDmaStat() local_unnamed_addr #0 !dbg !707 {
  ret i32 -1, !dbg !708
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceSdRemoteInit() local_unnamed_addr #0 !dbg !709 {
  ret i32 0, !dbg !710
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @func_00296B48() local_unnamed_addr #0 !dbg !711 {
  ret i32 0, !dbg !712
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @sceGsResetGraph() local_unnamed_addr #0 !dbg !713 {
  ret void, !dbg !714
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @sceGsResetPath() local_unnamed_addr #0 !dbg !715 {
  ret void, !dbg !716
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local noundef i32 @sceGsSetDefStoreImage(ptr noundef readnone captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #4 !dbg !717 {
    #dbg_value(ptr %0, !721, !DIExpression(), !729)
    #dbg_value(i32 %1, !722, !DIExpression(), !729)
    #dbg_value(i32 %2, !723, !DIExpression(), !729)
    #dbg_value(i32 %3, !724, !DIExpression(), !729)
    #dbg_value(i32 %4, !725, !DIExpression(), !729)
    #dbg_value(i32 %5, !726, !DIExpression(), !729)
    #dbg_value(i32 %6, !727, !DIExpression(), !729)
    #dbg_value(i32 %7, !728, !DIExpression(), !729)
  %9 = and i32 %1, 65535, !dbg !730
  store i32 %9, ptr @sStoreBp, align 4, !dbg !731
  %10 = and i32 %6, 65535, !dbg !732
  store i32 %10, ptr @sStoreW, align 4, !dbg !733
  %11 = and i32 %7, 65535, !dbg !734
  store i32 %11, ptr @sStoreH, align 4, !dbg !735
  ret i32 0, !dbg !736
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @sceGsExecStoreImage(ptr noundef readnone captures(none) %0, ptr noundef %1) local_unnamed_addr #1 !dbg !737 {
    #dbg_value(ptr %0, !741, !DIExpression(), !743)
    #dbg_value(ptr %1, !742, !DIExpression(), !743)
  %3 = load i32, ptr @sStoreBp, align 4, !dbg !744
  %4 = load i32, ptr @sStoreW, align 4, !dbg !745
  %5 = load i32, ptr @sStoreH, align 4, !dbg !746
  tail call void @Gs_StoreImage(i32 noundef %3, i32 noundef %4, i32 noundef %5, ptr noundef %1) #14, !dbg !747
  ret i32 0, !dbg !748
}

; Function Attrs: noimplicitfloat
declare !dbg !749 dso_local void @Gs_StoreImage(i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceGsSyncPath() local_unnamed_addr #0 !dbg !752 {
  ret i32 0, !dbg !753
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @sceGsSyncVCallback(ptr noundef %0) local_unnamed_addr #5 !dbg !754 {
    #dbg_value(ptr %0, !758, !DIExpression(), !760)
  %2 = load ptr, ptr @sVsyncHandler, align 8, !dbg !761
    #dbg_value(ptr %2, !759, !DIExpression(), !760)
  store ptr %0, ptr @sVsyncHandler, align 8, !dbg !762
  ret ptr %2, !dbg !763
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #6

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 100000) i32 @Port_VBlankUsLeft() local_unnamed_addr #1 !dbg !764 {
  %1 = alloca %struct.timespec, align 8, !DIAssignID !767
    #dbg_assign(i1 poison, !768, !DIExpression(), !767, ptr %1, !DIExpression(), !773)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #15, !dbg !775
  %2 = call i32 @clock_gettime(i32 noundef 1, ptr noundef nonnull %1) #14, !dbg !776
  %3 = load i64, ptr %1, align 8, !dbg !777
  %4 = mul i64 %3, 1000000000, !dbg !778
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !779
  %6 = load i32, ptr %5, align 8, !dbg !779
  %7 = sext i32 %6 to i64, !dbg !780
  %8 = add i64 %4, %7, !dbg !781
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #15, !dbg !782
    #dbg_value(i64 %8, !766, !DIExpression(), !783)
  %9 = load i64, ptr @sPaceNext, align 8, !dbg !784
  %10 = icmp ugt i64 %9, %8, !dbg !785
  br i1 %10, label %11, label %17, !dbg !786

11:                                               ; preds = %0
  %12 = sub nuw i64 %9, %8, !dbg !787
  %13 = icmp ult i64 %12, 100000000, !dbg !788
  br i1 %13, label %14, label %17, !dbg !789

14:                                               ; preds = %11
  %15 = trunc nuw nsw i64 %12 to i32, !dbg !790
  %16 = udiv i32 %15, 1000, !dbg !790
  br label %17, !dbg !784

17:                                               ; preds = %0, %11, %14
  %18 = phi i32 [ %16, %14 ], [ 0, %11 ], [ 0, %0 ], !dbg !791
  ret i32 %18, !dbg !792
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 100000) i32 @Port_PaceBehindUs() local_unnamed_addr #1 !dbg !793 {
  %1 = alloca %struct.timespec, align 8, !DIAssignID !796
    #dbg_assign(i1 poison, !768, !DIExpression(), !796, ptr %1, !DIExpression(), !797)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #15, !dbg !799
  %2 = call i32 @clock_gettime(i32 noundef 1, ptr noundef nonnull %1) #14, !dbg !800
  %3 = load i64, ptr %1, align 8, !dbg !801
  %4 = mul i64 %3, 1000000000, !dbg !802
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !803
  %6 = load i32, ptr %5, align 8, !dbg !803
  %7 = sext i32 %6 to i64, !dbg !804
  %8 = add i64 %4, %7, !dbg !805
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #15, !dbg !806
    #dbg_value(i64 %8, !795, !DIExpression(), !807)
  %9 = load i64, ptr @sPaceNext, align 8, !dbg !808
  %10 = icmp ne i64 %9, 0, !dbg !809
  %11 = icmp ugt i64 %8, %9
  %12 = select i1 %10, i1 %11, i1 false, !dbg !810
  br i1 %12, label %13, label %19, !dbg !810

13:                                               ; preds = %0
  %14 = sub nuw i64 %8, %9, !dbg !811
  %15 = icmp ult i64 %14, 100000000, !dbg !812
  br i1 %15, label %16, label %19, !dbg !813

16:                                               ; preds = %13
  %17 = trunc nuw nsw i64 %14 to i32, !dbg !814
  %18 = udiv i32 %17, 1000, !dbg !814
  br label %19, !dbg !808

19:                                               ; preds = %0, %13, %16
  %20 = phi i32 [ %18, %16 ], [ 0, %13 ], [ 0, %0 ], !dbg !815
  ret i32 %20, !dbg !816
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, -2147483648) i32 @Port_GameSpeed() local_unnamed_addr #1 !dbg !817 {
  %1 = load i32, ptr @sSpeedPercent, align 4, !dbg !822
  %2 = icmp slt i32 %1, 0, !dbg !823
  br i1 %2, label %3, label %7, !dbg !824

3:                                                ; preds = %0
  %4 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 100) #14, !dbg !825
    #dbg_value(i32 %4, !819, !DIExpression(), !826)
  %5 = tail call i32 @llvm.smax.i32(i32 %4, i32 50), !dbg !827
  %6 = tail call i32 @llvm.umin.i32(i32 %5, i32 200), !dbg !827
  store i32 %6, ptr @sSpeedPercent, align 4, !dbg !828
  br label %7, !dbg !829

7:                                                ; preds = %3, %0
  %8 = phi i32 [ %6, %3 ], [ %1, %0 ], !dbg !830
  ret i32 %8, !dbg !831
}

; Function Attrs: noimplicitfloat
declare !dbg !832 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_GameSpeedSet(i32 noundef %0) local_unnamed_addr #1 !dbg !835 {
    #dbg_value(i32 %0, !837, !DIExpression(), !838)
  %2 = tail call i32 @llvm.smax.i32(i32 %0, i32 50), !dbg !839
  %3 = tail call i32 @llvm.umin.i32(i32 %2, i32 200), !dbg !839
    #dbg_value(i32 %3, !837, !DIExpression(), !838)
  %4 = load i32, ptr @sSpeedPercent, align 4, !dbg !840
  %5 = icmp slt i32 %4, 0, !dbg !843
  br i1 %5, label %6, label %10, !dbg !844

6:                                                ; preds = %1
  %7 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 100) #14, !dbg !845
    #dbg_value(i32 %7, !819, !DIExpression(), !846)
  %8 = tail call i32 @llvm.smax.i32(i32 %7, i32 50), !dbg !847
  %9 = tail call i32 @llvm.umin.i32(i32 %8, i32 200), !dbg !847
  store i32 %9, ptr @sSpeedPercent, align 4, !dbg !848
  br label %10, !dbg !849

10:                                               ; preds = %1, %6
  %11 = phi i32 [ %9, %6 ], [ %4, %1 ], !dbg !850
  %12 = icmp eq i32 %3, %11, !dbg !851
  br i1 %12, label %14, label %13, !dbg !852

13:                                               ; preds = %10
  store i32 %3, ptr @sSpeedPercent, align 4, !dbg !853
  tail call void @Port_SettingSave(ptr noundef nonnull @.str, i32 noundef %3) #14, !dbg !855
  br label %14, !dbg !856

14:                                               ; preds = %13, %10
  ret void, !dbg !857
}

; Function Attrs: noimplicitfloat
declare !dbg !858 dso_local void @Port_SettingSave(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_SpeedMilli() local_unnamed_addr #1 !dbg !861 {
  %1 = tail call i32 @Port_NetSession() #14, !dbg !862
  %2 = icmp eq i32 %1, 0, !dbg !863
  br i1 %2, label %3, label %6, !dbg !864

3:                                                ; preds = %0
  %4 = tail call i32 @Port_NetActive() #14, !dbg !865
  %5 = icmp eq i32 %4, 0, !dbg !866
  br i1 %5, label %8, label %6, !dbg !867

6:                                                ; preds = %3, %0
  %7 = tail call i32 @Port_NetSpeedMilli() #14, !dbg !868
  br label %18, !dbg !862

8:                                                ; preds = %3
  %9 = load i32, ptr @sSpeedPercent, align 4, !dbg !869
  %10 = icmp slt i32 %9, 0, !dbg !871
  br i1 %10, label %11, label %15, !dbg !872

11:                                               ; preds = %8
  %12 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 100) #14, !dbg !873
    #dbg_value(i32 %12, !819, !DIExpression(), !874)
  %13 = tail call i32 @llvm.smax.i32(i32 %12, i32 50), !dbg !875
  %14 = tail call i32 @llvm.umin.i32(i32 %13, i32 200), !dbg !875
  store i32 %14, ptr @sSpeedPercent, align 4, !dbg !876
  br label %15, !dbg !877

15:                                               ; preds = %8, %11
  %16 = phi i32 [ %14, %11 ], [ %9, %8 ], !dbg !878
  %17 = mul nuw nsw i32 %16, 10, !dbg !879
  br label %18, !dbg !862

18:                                               ; preds = %15, %6
  %19 = phi i32 [ %7, %6 ], [ %17, %15 ], !dbg !880
  ret i32 %19, !dbg !881
}

; Function Attrs: noimplicitfloat
declare !dbg !882 dso_local i32 @Port_NetSession() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !883 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !884 dso_local i32 @Port_NetSpeedMilli() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_LagMark(i32 noundef %0) local_unnamed_addr #1 !dbg !54 {
  %2 = alloca %struct.timespec, align 8, !DIAssignID !885
    #dbg_value(i32 %0, !58, !DIExpression(), !886)
  %3 = load i32, ptr @Port_LagMark.on, align 4, !dbg !887
  %4 = icmp slt i32 %3, 0, !dbg !889
  br i1 %4, label %5, label %9, !dbg !890

5:                                                ; preds = %1
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str.1) #14, !dbg !891
  %7 = icmp ne ptr %6, null, !dbg !893
  %8 = zext i1 %7 to i32, !dbg !894
  store i32 %8, ptr @Port_LagMark.on, align 4, !dbg !895
  br label %9, !dbg !896

9:                                                ; preds = %5, %1
  %10 = phi i32 [ %8, %5 ], [ %3, %1 ], !dbg !897
  %11 = icmp eq i32 %10, 0, !dbg !899
  br i1 %11, label %30, label %12, !dbg !900

12:                                               ; preds = %9
    #dbg_assign(i1 poison, !768, !DIExpression(), !885, ptr %2, !DIExpression(), !901)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #15, !dbg !903
  %13 = call i32 @clock_gettime(i32 noundef 1, ptr noundef nonnull %2) #14, !dbg !904
  %14 = load i64, ptr %2, align 8, !dbg !905
  %15 = mul i64 %14, 1000000000, !dbg !906
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !907
  %17 = load i32, ptr %16, align 8, !dbg !907
  %18 = sext i32 %17 to i64, !dbg !908
  %19 = add i64 %15, %18, !dbg !909
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #15, !dbg !910
    #dbg_value(i64 %19, !59, !DIExpression(), !886)
  %20 = load i64, ptr @Port_LagMark.first, align 8, !dbg !911
  %21 = icmp eq i64 %20, 0, !dbg !913
  br i1 %21, label %22, label %23, !dbg !914

22:                                               ; preds = %12
  store i64 %19, ptr @Port_LagMark.first, align 8, !dbg !915
  br label %23, !dbg !917

23:                                               ; preds = %22, %12
  %24 = call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !918
  %25 = load i64, ptr @Port_LagMark.first, align 8, !dbg !920
  %26 = sub i64 %19, %25, !dbg !921
  %27 = udiv i64 %26, 1000, !dbg !922
  %28 = trunc i64 %27 to i32, !dbg !923
  %29 = load i32, ptr @gGsFrame, align 4, !dbg !924
  call void (ptr, ptr, ...) @fprintf(ptr noundef %24, ptr noundef @.str.2, i32 noundef %0, i32 noundef %28, i32 noundef %29) #16, !dbg !925
  br label %30, !dbg !926

30:                                               ; preds = %9, %23
  ret void, !dbg !927
}

; Function Attrs: noimplicitfloat
declare !dbg !928 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #7 !dbg !932 {
  %3 = alloca ptr, align 8, !DIAssignID !941
    #dbg_assign(i1 poison, !939, !DIExpression(), !941, ptr %3, !DIExpression(), !942)
    #dbg_value(ptr %0, !936, !DIExpression(), !942)
    #dbg_value(ptr %1, !937, !DIExpression(), !942)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !943
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !944
  %4 = load ptr, ptr %3, align 8, !dbg !945
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #14, !dbg !946
    #dbg_value(i32 %5, !938, !DIExpression(), !942)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !947
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !948
  ret void, !dbg !949
}

; Function Attrs: noimplicitfloat
declare !dbg !950 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i64 0, 16683350001) i64 @Port_BlankNs() local_unnamed_addr #1 !dbg !953 {
  %1 = tail call i32 @Port_NetSession() #14, !dbg !954
  %2 = icmp eq i32 %1, 0, !dbg !956
  br i1 %2, label %3, label %6, !dbg !957

3:                                                ; preds = %0
  %4 = tail call i32 @Port_NetActive() #14, !dbg !958
  %5 = icmp eq i32 %4, 0, !dbg !959
  br i1 %5, label %8, label %6, !dbg !960

6:                                                ; preds = %3, %0
  %7 = tail call i32 @Port_NetSpeedMilli() #14, !dbg !961
  br label %18, !dbg !954

8:                                                ; preds = %3
  %9 = load i32, ptr @sSpeedPercent, align 4, !dbg !962
  %10 = icmp slt i32 %9, 0, !dbg !964
  br i1 %10, label %11, label %15, !dbg !965

11:                                               ; preds = %8
  %12 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 100) #14, !dbg !966
    #dbg_value(i32 %12, !819, !DIExpression(), !967)
  %13 = tail call i32 @llvm.smax.i32(i32 %12, i32 50), !dbg !968
  %14 = tail call i32 @llvm.umin.i32(i32 %13, i32 200), !dbg !968
  store i32 %14, ptr @sSpeedPercent, align 4, !dbg !969
  br label %15, !dbg !970

15:                                               ; preds = %11, %8
  %16 = phi i32 [ %14, %11 ], [ %9, %8 ], !dbg !971
  %17 = mul nuw nsw i32 %16, 10, !dbg !972
  br label %18, !dbg !954

18:                                               ; preds = %6, %15
  %19 = phi i32 [ %7, %6 ], [ %17, %15 ], !dbg !973
  %20 = sext i32 %19 to i64, !dbg !974
  %21 = udiv i64 16683350000, %20, !dbg !975
  ret i64 %21, !dbg !976
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_LateInput() local_unnamed_addr #1 !dbg !977 {
  %1 = load i32, ptr @sLateOn, align 4, !dbg !978
  %2 = icmp slt i32 %1, 0, !dbg !980
  br i1 %2, label %3, label %15, !dbg !981

3:                                                ; preds = %0
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str.3) #14, !dbg !982
  %5 = icmp eq ptr %4, null, !dbg !984
  br i1 %5, label %9, label %6, !dbg !985

6:                                                ; preds = %3
  %7 = tail call ptr @getenv(ptr noundef nonnull @.str.3) #14, !dbg !986
  %8 = tail call i32 @atoi(ptr noundef %7) #14, !dbg !987
  br label %11, !dbg !982

9:                                                ; preds = %3
  %10 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 0) #14, !dbg !988
  br label %11, !dbg !982

11:                                               ; preds = %9, %6
  %12 = phi i32 [ %8, %6 ], [ %10, %9 ]
  %13 = icmp ne i32 %12, 0, !dbg !989
  %14 = zext i1 %13 to i32, !dbg !989
  store i32 %14, ptr @sLateOn, align 4, !dbg !990
  br label %15, !dbg !991

15:                                               ; preds = %11, %0
  %16 = phi i32 [ %14, %11 ], [ %1, %0 ], !dbg !992
  ret i32 %16, !dbg !993
}

; Function Attrs: noimplicitfloat
declare !dbg !994 dso_local i32 @atoi(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_LateInputSet(i32 noundef %0) local_unnamed_addr #1 !dbg !995 {
    #dbg_value(i32 %0, !997, !DIExpression(), !998)
  %2 = icmp ne i32 %0, 0, !dbg !999
  %3 = zext i1 %2 to i32, !dbg !1000
  store i32 %3, ptr @sLateOn, align 4, !dbg !1001
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.4, i32 noundef %3) #14, !dbg !1002
  ret void, !dbg !1003
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_VBlank() local_unnamed_addr #1 !dbg !91 {
  tail call void @Port_LagMark(i32 noundef 87) #16, !dbg !1004
  tail call void @Port_SessionPoll() #14, !dbg !1005
  tail call void @Port_LobbyAuto() #14, !dbg !1007
  %1 = tail call i32 @Port_NetWarp() #14, !dbg !1009
    #dbg_value(i32 %1, !95, !DIExpression(), !1010)
  %2 = tail call i32 @Port_NetResim() #14, !dbg !1011
    #dbg_value(i32 %2, !97, !DIExpression(), !1010)
  %3 = tail call i32 @Port_NetSession() #14, !dbg !1012
  %4 = icmp ne i32 %3, 0, !dbg !1014
  %5 = icmp ne i32 %2, 0
  %6 = select i1 %4, i1 true, i1 %5, !dbg !1015
  br i1 %6, label %7, label %11, !dbg !1015

7:                                                ; preds = %0
  %8 = icmp ne i32 %1, 0, !dbg !1016
  %9 = select i1 %8, i1 true, i1 %5, !dbg !1018
  %10 = zext i1 %9 to i32, !dbg !1019
  store i32 %10, ptr @gPortResim, align 4, !dbg !1020
  br label %11, !dbg !1021

11:                                               ; preds = %0, %7
  %12 = tail call i32 @GsGpu_Enabled() #14, !dbg !1022
  %13 = icmp eq i32 %12, 0, !dbg !1023
  br i1 %13, label %14, label %17, !dbg !1024

14:                                               ; preds = %11
  %15 = tail call ptr @getenv(ptr noundef nonnull @.str.5) #14, !dbg !1025
  %16 = icmp eq ptr %15, null, !dbg !1026
  br i1 %16, label %52, label %17, !dbg !1027

17:                                               ; preds = %11, %14
  %18 = tail call ptr @getenv(ptr noundef nonnull @.str.6) #14, !dbg !1028
  %19 = icmp ne ptr %18, null, !dbg !1029
  %20 = icmp ne i32 %1, 0
  %21 = select i1 %19, i1 true, i1 %20
  %22 = select i1 %21, i1 true, i1 %5, !dbg !1030
    #dbg_value(i1 %22, !98, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1032)
  br i1 %22, label %52, label %23, !dbg !1030

23:                                               ; preds = %17
  %24 = load i32, ptr @sLateOn, align 4, !dbg !1033
  %25 = icmp slt i32 %24, 0, !dbg !1035
  br i1 %25, label %26, label %38, !dbg !1036

26:                                               ; preds = %23
  %27 = tail call ptr @getenv(ptr noundef nonnull @.str.3) #14, !dbg !1037
  %28 = icmp eq ptr %27, null, !dbg !1038
  br i1 %28, label %32, label %29, !dbg !1039

29:                                               ; preds = %26
  %30 = tail call ptr @getenv(ptr noundef nonnull @.str.3) #14, !dbg !1040
  %31 = tail call i32 @atoi(ptr noundef %30) #14, !dbg !1041
  br label %34, !dbg !1037

32:                                               ; preds = %26
  %33 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 0) #14, !dbg !1042
  br label %34, !dbg !1037

34:                                               ; preds = %32, %29
  %35 = phi i32 [ %31, %29 ], [ %33, %32 ]
  %36 = icmp ne i32 %35, 0, !dbg !1043
  %37 = zext i1 %36 to i32, !dbg !1043
  store i32 %37, ptr @sLateOn, align 4, !dbg !1044
  br label %38, !dbg !1045

38:                                               ; preds = %23, %34
  %39 = phi i32 [ %37, %34 ], [ %24, %23 ], !dbg !1046
  %40 = icmp eq i32 %39, 0, !dbg !1047
  br i1 %40, label %52, label %41, !dbg !1048

41:                                               ; preds = %38
  %42 = tail call i32 @Port_NetSession() #14, !dbg !1049
  %43 = icmp eq i32 %42, 0, !dbg !1050
  %44 = load i32, ptr @gsInterp, align 4
  %45 = icmp slt i32 %44, 1
  %46 = select i1 %43, i1 %45, i1 false, !dbg !1051
  %47 = load i32, ptr @sLateOwed, align 4
  %48 = icmp slt i32 %47, 2
  %49 = select i1 %46, i1 %48, i1 false, !dbg !1051
  br i1 %49, label %50, label %52, !dbg !1051

50:                                               ; preds = %41
  %51 = add nuw nsw i32 %47, 1, !dbg !1052
  store i32 %51, ptr @sLateOwed, align 4, !dbg !1054
  br label %62, !dbg !1055

52:                                               ; preds = %14, %41, %38, %17
  %53 = phi i1 [ false, %17 ], [ true, %41 ], [ true, %38 ], [ false, %14 ]
  %54 = tail call i32 @GsGpu_Enabled() #14, !dbg !1056
  %55 = icmp eq i32 %54, 0, !dbg !1059
  %56 = icmp ne i32 %1, 0
  %57 = select i1 %55, i1 true, i1 %56, !dbg !1060
  %58 = select i1 %57, i1 true, i1 %5, !dbg !1060
  br i1 %58, label %60, label %59, !dbg !1060

59:                                               ; preds = %52
  tail call void @GsGpu_InterpPump(i32 noundef -1, i32 noundef 0) #14, !dbg !1061
  br label %60, !dbg !1063

60:                                               ; preds = %59, %52
  br i1 %53, label %61, label %62, !dbg !1064

61:                                               ; preds = %60
  tail call fastcc void @vblank_wait() #16, !dbg !1066
  br label %62, !dbg !1068

62:                                               ; preds = %60, %61, %50
  %63 = tail call i32 @GsGpu_Enabled() #14, !dbg !1069
  %64 = icmp eq i32 %63, 0, !dbg !1071
  %65 = icmp ne i32 %1, 0
  %66 = select i1 %64, i1 true, i1 %65, !dbg !1072
  %67 = select i1 %66, i1 true, i1 %5, !dbg !1072
  br i1 %67, label %69, label %68, !dbg !1072

68:                                               ; preds = %62
  tail call void @GsGpu_InterpPump(i32 noundef 6, i32 noundef 0) #14, !dbg !1073
  br label %69, !dbg !1075

69:                                               ; preds = %68, %62
  tail call void @PortA11y_GameTick() #14, !dbg !1076
    #dbg_value(i64 0, !100, !DIExpression(), !1078)
  %70 = load i32, ptr @Port_VBlank.enabled, align 4, !dbg !1079
  %71 = icmp slt i32 %70, 0, !dbg !1081
  br i1 %71, label %72, label %76, !dbg !1082

72:                                               ; preds = %69
  %73 = tail call ptr @getenv(ptr noundef nonnull @.str.7) #14, !dbg !1083
  %74 = icmp ne ptr %73, null, !dbg !1084
  %75 = zext i1 %74 to i32, !dbg !1085
  store i32 %75, ptr @Port_VBlank.enabled, align 4, !dbg !1086
  br label %76, !dbg !1087

76:                                               ; preds = %72, %69
  %77 = phi i32 [ %75, %72 ], [ %70, %69 ], !dbg !1088
  %78 = icmp eq i32 %77, 0, !dbg !1090
  br i1 %78, label %81, label %79, !dbg !1091

79:                                               ; preds = %76
  %80 = tail call i64 @SDL_GetTicksNS() #14, !dbg !1092
    #dbg_value(i64 %80, !100, !DIExpression(), !1078)
  br label %81, !dbg !1093

81:                                               ; preds = %79, %76
  %82 = phi i64 [ %80, %79 ], [ 0, %76 ], !dbg !1078
    #dbg_value(i64 %82, !100, !DIExpression(), !1078)
  tail call void @PortPanels_GameTick() #14, !dbg !1094
  %83 = load i32, ptr @Port_VBlank.enabled, align 4, !dbg !1095
  %84 = icmp eq i32 %83, 0, !dbg !1097
  br i1 %84, label %106, label %85, !dbg !1098

85:                                               ; preds = %81
  %86 = tail call i64 @SDL_GetTicksNS() #14, !dbg !1099
  %87 = sub i64 %86, %82, !dbg !1101
    #dbg_value(i64 %87, !104, !DIExpression(), !1078)
  %88 = load i64, ptr @Port_VBlank.total, align 8, !dbg !1102
  %89 = add i64 %88, %87, !dbg !1103
  store i64 %89, ptr @Port_VBlank.total, align 8, !dbg !1104
  %90 = load i64, ptr @Port_VBlank.peak, align 8, !dbg !1105
  %91 = icmp ugt i64 %87, %90, !dbg !1107
  br i1 %91, label %92, label %93, !dbg !1108

92:                                               ; preds = %85
  store i64 %87, ptr @Port_VBlank.peak, align 8, !dbg !1109
  br label %93, !dbg !1110

93:                                               ; preds = %92, %85
  %94 = load i32, ptr @Port_VBlank.samples, align 4, !dbg !1111
  %95 = add i32 %94, 1, !dbg !1113
  store i32 %95, ptr @Port_VBlank.samples, align 4, !dbg !1114
  %96 = icmp eq i32 %95, 240, !dbg !1115
  br i1 %96, label %97, label %106, !dbg !1116

97:                                               ; preds = %93
  %98 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1117
  %99 = load i64, ptr @Port_VBlank.total, align 8, !dbg !1119
  %100 = load i32, ptr @Port_VBlank.samples, align 4, !dbg !1120
  %101 = zext i32 %100 to i64, !dbg !1120
  %102 = udiv i64 %99, %101, !dbg !1121
  %103 = udiv i64 %102, 1000, !dbg !1122
  %104 = load i64, ptr @Port_VBlank.peak, align 8, !dbg !1123
  %105 = udiv i64 %104, 1000, !dbg !1124
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %98, ptr noundef @.str.8, i64 noundef %103, i64 noundef %105, i32 noundef %100) #16, !dbg !1125
  store i32 0, ptr @Port_VBlank.samples, align 4, !dbg !1126
  store i64 0, ptr @Port_VBlank.peak, align 8, !dbg !1127
  store i64 0, ptr @Port_VBlank.total, align 8, !dbg !1128
  br label %106, !dbg !1129

106:                                              ; preds = %93, %97, %81
  %107 = load i1, ptr @Port_VBlank.tried, align 4, !dbg !1130
  br i1 %107, label %116, label %108, !dbg !1133

108:                                              ; preds = %106
  store i1 true, ptr @Port_VBlank.tried, align 4, !dbg !1134
  %109 = tail call ptr @getenv(ptr noundef nonnull @.str.9) #14, !dbg !1136
  %110 = icmp eq ptr %109, null, !dbg !1137
  br i1 %110, label %114, label %111, !dbg !1138

111:                                              ; preds = %108
  %112 = tail call ptr @getenv(ptr noundef nonnull @.str.9) #14, !dbg !1139
  %113 = tail call ptr @fopen(ptr noundef %112, ptr noundef nonnull @.str.10) #14, !dbg !1140
  br label %114, !dbg !1136

114:                                              ; preds = %108, %111
  %115 = phi ptr [ %113, %111 ], [ null, %108 ], !dbg !1141
  store ptr %115, ptr @Port_VBlank.table, align 8, !dbg !1142
  br label %118, !dbg !1143

116:                                              ; preds = %106
  %117 = load ptr, ptr @Port_VBlank.table, align 8, !dbg !1144
  br label %118, !dbg !1144

118:                                              ; preds = %116, %114
  %119 = phi ptr [ %117, %116 ], [ %115, %114 ], !dbg !1144
  %120 = icmp eq ptr %119, null, !dbg !1146
  br i1 %120, label %125, label %121, !dbg !1147

121:                                              ; preds = %118
  %122 = tail call i64 @fwrite(ptr noundef nonnull @sPadLast, i64 noundef 1, i64 noundef 72, ptr noundef nonnull %119) #14, !dbg !1148
  %123 = load ptr, ptr @Port_VBlank.table, align 8, !dbg !1150
  %124 = tail call i32 @fflush(ptr noundef %123) #14, !dbg !1151
  br label %125, !dbg !1152

125:                                              ; preds = %121, %118
  tail call void @Port_LagMark(i32 noundef 86) #16, !dbg !1153
  %126 = load i32, ptr @gPortVBlanks, align 4, !dbg !1154
  %127 = add i32 %126, 1, !dbg !1155
  store i32 %127, ptr @gPortVBlanks, align 4, !dbg !1156
  %128 = load i32, ptr @gPortResim, align 4, !dbg !1157
  %129 = icmp eq i32 %128, 0, !dbg !1160
  br i1 %129, label %130, label %133, !dbg !1161

130:                                              ; preds = %125
  %131 = load i32, ptr @gPortLiveBlanks, align 4, !dbg !1162
  %132 = add i32 %131, 1, !dbg !1164
  store i32 %132, ptr @gPortLiveBlanks, align 4, !dbg !1165
  br label %133, !dbg !1166

133:                                              ; preds = %130, %125
  tail call void @Port_NetBeginTick(i32 noundef %127) #14, !dbg !1167
  tail call void @Port_AdxTick() #14, !dbg !1169
  %134 = load i32, ptr @gPortVBlanks, align 4, !dbg !1171
  tail call void @Port_SyncTest(i32 noundef %134) #14, !dbg !1172
  %135 = load i32, ptr @gPortVBlanks, align 4, !dbg !1173
  tail call void @Port_Trace(i32 noundef %135) #14, !dbg !1174
  %136 = load ptr, ptr @sVsyncHandler, align 8, !dbg !1175
  %137 = icmp eq ptr %136, null, !dbg !1177
  br i1 %137, label %140, label %138, !dbg !1178

138:                                              ; preds = %133
  %139 = tail call i32 %136(i32 noundef 0) #14, !dbg !1179
  br label %140, !dbg !1181

140:                                              ; preds = %138, %133
  ret void, !dbg !1182
}

; Function Attrs: noimplicitfloat
declare !dbg !1183 dso_local void @Port_SessionPoll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1184 dso_local void @Port_LobbyAuto() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1185 dso_local i32 @Port_NetWarp() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1186 dso_local i32 @Port_NetResim() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1187 dso_local i32 @GsGpu_Enabled() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1188 dso_local void @GsGpu_InterpPump(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @vblank_wait() unnamed_addr #1 !dbg !570 {
  %1 = alloca %struct.timespec, align 8, !DIAssignID !1189
  %2 = alloca %struct.timespec, align 8, !DIAssignID !1190
  %3 = alloca %struct.timespec, align 8, !DIAssignID !1191
    #dbg_assign(i1 poison, !768, !DIExpression(), !1191, ptr %3, !DIExpression(), !1192)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !1194
  %4 = call i32 @clock_gettime(i32 noundef 1, ptr noundef nonnull %3) #14, !dbg !1195
  %5 = load i64, ptr %3, align 8, !dbg !1196
  %6 = mul i64 %5, 1000000000, !dbg !1197
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1198
  %8 = load i32, ptr %7, align 8, !dbg !1198
  %9 = sext i32 %8 to i64, !dbg !1199
  %10 = add i64 %6, %9, !dbg !1200
  %11 = freeze i64 %10, !dbg !1201
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1203
    #dbg_value(i64 %10, !582, !DIExpression(), !1204)
  %12 = load i32, ptr @gPortPaceShiftNs, align 4, !dbg !1205
  %13 = icmp eq i32 %12, 0, !dbg !1207
  %14 = load i64, ptr @sPaceNext, align 8, !dbg !1208
  br i1 %13, label %22, label %15, !dbg !1209

15:                                               ; preds = %0
  %16 = icmp eq i64 %14, 0, !dbg !1210
  br i1 %16, label %20, label %17, !dbg !1213

17:                                               ; preds = %15
  %18 = zext i32 %12 to i64, !dbg !1214
  %19 = add i64 %14, %18, !dbg !1216
  store i64 %19, ptr @sPaceNext, align 8, !dbg !1217
  br label %20, !dbg !1218

20:                                               ; preds = %17, %15
  %21 = phi i64 [ %19, %17 ], [ 0, %15 ]
  store i32 0, ptr @gPortPaceShiftNs, align 4, !dbg !1219
  br label %22, !dbg !1220

22:                                               ; preds = %20, %0
  %23 = phi i64 [ %21, %20 ], [ %14, %0 ], !dbg !1208
  %24 = add i64 %23, -1, !dbg !1201
  %25 = icmp ult i64 %24, %11, !dbg !1201
  %26 = sub nuw i64 %11, %23
  %27 = icmp ult i64 %26, 100000000
  %28 = select i1 %25, i1 %27, i1 false, !dbg !1201
  br i1 %28, label %29, label %55, !dbg !1201

29:                                               ; preds = %22
    #dbg_value(i64 %10, !583, !DIExpression(), !1204)
  %30 = call i32 @Port_NetSession() #14, !dbg !1221
  %31 = icmp eq i32 %30, 0, !dbg !1224
  br i1 %31, label %32, label %35, !dbg !1225

32:                                               ; preds = %29
  %33 = call i32 @Port_NetActive() #14, !dbg !1226
  %34 = icmp eq i32 %33, 0, !dbg !1227
  br i1 %34, label %37, label %35, !dbg !1228

35:                                               ; preds = %32, %29
  %36 = call i32 @Port_NetSpeedMilli() #14, !dbg !1229
  br label %47, !dbg !1221

37:                                               ; preds = %32
  %38 = load i32, ptr @sSpeedPercent, align 4, !dbg !1230
  %39 = icmp slt i32 %38, 0, !dbg !1232
  br i1 %39, label %40, label %44, !dbg !1233

40:                                               ; preds = %37
  %41 = call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 100) #14, !dbg !1234
    #dbg_value(i32 %41, !819, !DIExpression(), !1235)
  %42 = call i32 @llvm.smax.i32(i32 %41, i32 50), !dbg !1236
  %43 = call i32 @llvm.umin.i32(i32 %42, i32 200), !dbg !1236
  store i32 %43, ptr @sSpeedPercent, align 4, !dbg !1237
  br label %44, !dbg !1238

44:                                               ; preds = %40, %37
  %45 = phi i32 [ %43, %40 ], [ %38, %37 ], !dbg !1239
  %46 = mul nuw nsw i32 %45, 10, !dbg !1240
  br label %47, !dbg !1221

47:                                               ; preds = %35, %44
  %48 = phi i32 [ %36, %35 ], [ %46, %44 ], !dbg !1241
  %49 = sext i32 %48 to i64, !dbg !1242
  %50 = udiv i64 16683350000, %49, !dbg !1243
  %51 = load i64, ptr @sPaceNext, align 8, !dbg !1244
  %52 = add i64 %51, %50, !dbg !1245
  store i64 %52, ptr @sPaceNext, align 8, !dbg !1246
  %53 = load i32, ptr @sPaceLate, align 4, !dbg !1247
  %54 = add i32 %53, 1, !dbg !1248
  store i32 %54, ptr @sPaceLate, align 4, !dbg !1249
  br label %151, !dbg !1250

55:                                               ; preds = %22
  %56 = icmp ult i64 %11, %23
  %57 = sub i64 %23, %11
  %58 = icmp ult i64 %57, 100000000
  %59 = and i1 %56, %58, !dbg !1251
  br i1 %59, label %60, label %126, !dbg !1251

60:                                               ; preds = %55
  %61 = load i1, ptr @vblank_wait.asked, align 4, !dbg !1253
  br i1 %61, label %66, label %62, !dbg !1256

62:                                               ; preds = %60
  store i1 true, ptr @vblank_wait.asked, align 4, !dbg !1257
  %63 = call i32 @timeBeginPeriod(i32 noundef 1) #14, !dbg !1259
  %64 = load i64, ptr @sPaceNext, align 8, !dbg !1260
  %65 = sub i64 %64, %11, !dbg !1262
  br label %66, !dbg !1263

66:                                               ; preds = %62, %60
  %67 = phi i64 [ %65, %62 ], [ %57, %60 ], !dbg !1262
  %68 = icmp ugt i64 %67, 1500000, !dbg !1264
  br i1 %68, label %69, label %73, !dbg !1265

69:                                               ; preds = %66
  %70 = add i64 %67, -1500000, !dbg !1266
  %71 = udiv i64 %70, 1000000, !dbg !1268
  %72 = trunc i64 %71 to i32, !dbg !1269
  call void @Sleep(i32 noundef %72) #14, !dbg !1270
  br label %73, !dbg !1271

73:                                               ; preds = %69, %66
    #dbg_assign(i1 poison, !768, !DIExpression(), !1190, ptr %2, !DIExpression(), !1272)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #15, !dbg !1274
  %74 = call i32 @clock_gettime(i32 noundef 1, ptr noundef nonnull %2) #14, !dbg !1275
  %75 = load i64, ptr %2, align 8, !dbg !1276
  %76 = mul i64 %75, 1000000000, !dbg !1277
  %77 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1278
  %78 = load i32, ptr %77, align 8, !dbg !1278
  %79 = sext i32 %78 to i64, !dbg !1279
  %80 = add i64 %76, %79, !dbg !1280
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #15, !dbg !1281
  %81 = load i64, ptr @sPaceNext, align 8, !dbg !1282
  %82 = icmp ult i64 %80, %81, !dbg !1283
  br i1 %82, label %83, label %92, !dbg !1284

83:                                               ; preds = %73, %83
  call void @Sleep(i32 noundef 0) #14, !dbg !1285
    #dbg_assign(i1 poison, !768, !DIExpression(), !1190, ptr %2, !DIExpression(), !1272)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #15, !dbg !1274
  %84 = call i32 @clock_gettime(i32 noundef 1, ptr noundef nonnull %2) #14, !dbg !1275
  %85 = load i64, ptr %2, align 8, !dbg !1276
  %86 = mul i64 %85, 1000000000, !dbg !1277
  %87 = load i32, ptr %77, align 8, !dbg !1278
  %88 = sext i32 %87 to i64, !dbg !1279
  %89 = add i64 %86, %88, !dbg !1287
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #15, !dbg !1281
  %90 = load i64, ptr @sPaceNext, align 8, !dbg !1282
  %91 = icmp ult i64 %89, %90, !dbg !1288
  br i1 %91, label %83, label %92, !dbg !1289, !llvm.loop !1290

92:                                               ; preds = %83, %73
    #dbg_assign(i1 poison, !768, !DIExpression(), !1189, ptr %1, !DIExpression(), !1293)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #15, !dbg !1295
  %93 = call i32 @clock_gettime(i32 noundef 1, ptr noundef nonnull %1) #14, !dbg !1296
  %94 = load i64, ptr %1, align 8, !dbg !1297
  %95 = mul i64 %94, 1000000000, !dbg !1298
  %96 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1299
  %97 = load i32, ptr %96, align 8, !dbg !1299
  %98 = sext i32 %97 to i64, !dbg !1300
  %99 = add i64 %95, %98, !dbg !1301
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #15, !dbg !1302
    #dbg_value(i64 %99, !583, !DIExpression(), !1204)
  %100 = sub i64 %99, %11, !dbg !1303
  %101 = load i64, ptr @gPortSleptNs, align 8, !dbg !1304
  %102 = add i64 %100, %101, !dbg !1305
  store i64 %102, ptr @gPortSleptNs, align 8, !dbg !1306
  %103 = call i32 @Port_NetSession() #14, !dbg !1307
  %104 = icmp eq i32 %103, 0, !dbg !1309
  br i1 %104, label %105, label %108, !dbg !1310

105:                                              ; preds = %92
  %106 = call i32 @Port_NetActive() #14, !dbg !1311
  %107 = icmp eq i32 %106, 0, !dbg !1312
  br i1 %107, label %110, label %108, !dbg !1313

108:                                              ; preds = %105, %92
  %109 = call i32 @Port_NetSpeedMilli() #14, !dbg !1314
  br label %120, !dbg !1307

110:                                              ; preds = %105
  %111 = load i32, ptr @sSpeedPercent, align 4, !dbg !1315
  %112 = icmp slt i32 %111, 0, !dbg !1317
  br i1 %112, label %113, label %117, !dbg !1318

113:                                              ; preds = %110
  %114 = call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 100) #14, !dbg !1319
    #dbg_value(i32 %114, !819, !DIExpression(), !1320)
  %115 = call i32 @llvm.smax.i32(i32 %114, i32 50), !dbg !1321
  %116 = call i32 @llvm.umin.i32(i32 %115, i32 200), !dbg !1321
  store i32 %116, ptr @sSpeedPercent, align 4, !dbg !1322
  br label %117, !dbg !1323

117:                                              ; preds = %113, %110
  %118 = phi i32 [ %116, %113 ], [ %111, %110 ], !dbg !1324
  %119 = mul nuw nsw i32 %118, 10, !dbg !1325
  br label %120, !dbg !1307

120:                                              ; preds = %108, %117
  %121 = phi i32 [ %109, %108 ], [ %119, %117 ], !dbg !1326
  %122 = sext i32 %121 to i64, !dbg !1327
  %123 = udiv i64 16683350000, %122, !dbg !1328
  %124 = load i64, ptr @sPaceNext, align 8, !dbg !1329
  %125 = add i64 %124, %123, !dbg !1330
  store i64 %125, ptr @sPaceNext, align 8, !dbg !1331
  br label %151, !dbg !1332

126:                                              ; preds = %55
    #dbg_value(i64 %10, !583, !DIExpression(), !1204)
  %127 = call i32 @Port_NetSession() #14, !dbg !1333
  %128 = icmp eq i32 %127, 0, !dbg !1336
  br i1 %128, label %129, label %132, !dbg !1337

129:                                              ; preds = %126
  %130 = call i32 @Port_NetActive() #14, !dbg !1338
  %131 = icmp eq i32 %130, 0, !dbg !1339
  br i1 %131, label %134, label %132, !dbg !1340

132:                                              ; preds = %129, %126
  %133 = call i32 @Port_NetSpeedMilli() #14, !dbg !1341
  br label %144, !dbg !1333

134:                                              ; preds = %129
  %135 = load i32, ptr @sSpeedPercent, align 4, !dbg !1342
  %136 = icmp slt i32 %135, 0, !dbg !1344
  br i1 %136, label %137, label %141, !dbg !1345

137:                                              ; preds = %134
  %138 = call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 100) #14, !dbg !1346
    #dbg_value(i32 %138, !819, !DIExpression(), !1347)
  %139 = call i32 @llvm.smax.i32(i32 %138, i32 50), !dbg !1348
  %140 = call i32 @llvm.umin.i32(i32 %139, i32 200), !dbg !1348
  store i32 %140, ptr @sSpeedPercent, align 4, !dbg !1349
  br label %141, !dbg !1350

141:                                              ; preds = %137, %134
  %142 = phi i32 [ %140, %137 ], [ %135, %134 ], !dbg !1351
  %143 = mul nuw nsw i32 %142, 10, !dbg !1352
  br label %144, !dbg !1333

144:                                              ; preds = %132, %141
  %145 = phi i32 [ %133, %132 ], [ %143, %141 ], !dbg !1353
  %146 = sext i32 %145 to i64, !dbg !1354
  %147 = udiv i64 16683350000, %146, !dbg !1355
  %148 = add i64 %147, %11, !dbg !1356
  store i64 %148, ptr @sPaceNext, align 8, !dbg !1357
  %149 = load i32, ptr @sPaceReset, align 4, !dbg !1358
  %150 = add i32 %149, 1, !dbg !1359
  store i32 %150, ptr @sPaceReset, align 4, !dbg !1360
  br label %151

151:                                              ; preds = %120, %144, %47
  %152 = phi i64 [ %11, %47 ], [ %99, %120 ], [ %11, %144 ], !dbg !1361
    #dbg_value(i64 %152, !583, !DIExpression(), !1204)
  %153 = load i64, ptr @sPacePrev, align 8, !dbg !1362
  %154 = icmp eq i64 %153, 0, !dbg !1363
  br i1 %154, label %170, label %155, !dbg !1364

155:                                              ; preds = %151
  %156 = sub i64 %152, %153, !dbg !1365
    #dbg_value(i64 %156, !584, !DIExpression(), !1366)
  %157 = load i64, ptr @sPaceMin, align 8, !dbg !1367
  %158 = icmp ult i64 %156, %157, !dbg !1369
  br i1 %158, label %159, label %160, !dbg !1370

159:                                              ; preds = %155
  store i64 %156, ptr @sPaceMin, align 8, !dbg !1371
  br label %160, !dbg !1373

160:                                              ; preds = %159, %155
  %161 = load i64, ptr @sPaceMax, align 8, !dbg !1374
  %162 = icmp ugt i64 %156, %161, !dbg !1376
  br i1 %162, label %163, label %164, !dbg !1377

163:                                              ; preds = %160
  store i64 %156, ptr @sPaceMax, align 8, !dbg !1378
  br label %164, !dbg !1380

164:                                              ; preds = %163, %160
  %165 = add i64 %156, -18000001, !dbg !1381
  %166 = icmp ult i64 %165, -2600001, !dbg !1381
  br i1 %166, label %167, label %170, !dbg !1381

167:                                              ; preds = %164
  %168 = load i32, ptr @sPaceOff, align 4, !dbg !1383
  %169 = add i32 %168, 1, !dbg !1385
  store i32 %169, ptr @sPaceOff, align 4, !dbg !1386
  br label %170, !dbg !1387

170:                                              ; preds = %167, %164, %151
  store i64 %152, ptr @sPacePrev, align 8, !dbg !1388
  %171 = load i32, ptr @sPaceCount, align 4, !dbg !1389
  %172 = add i32 %171, 1, !dbg !1391
  store i32 %172, ptr @sPaceCount, align 4, !dbg !1392
  %173 = icmp eq i32 %172, 60, !dbg !1393
  br i1 %173, label %174, label %194, !dbg !1394

174:                                              ; preds = %170
  %175 = call ptr @getenv(ptr noundef nonnull @.str.69) #14, !dbg !1395
  %176 = icmp eq ptr %175, null, !dbg !1398
  br i1 %176, label %193, label %177, !dbg !1399

177:                                              ; preds = %174
  %178 = call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1400
  %179 = load i64, ptr @sPaceMin, align 8, !dbg !1402
  %180 = udiv i64 %179, 1000000, !dbg !1403
  %181 = trunc i64 %180 to i32, !dbg !1404
  %182 = udiv i64 %179, 10000, !dbg !1405
  %183 = urem i64 %182, 100, !dbg !1406
  %184 = trunc nuw nsw i64 %183 to i32, !dbg !1407
  %185 = load i64, ptr @sPaceMax, align 8, !dbg !1408
  %186 = udiv i64 %185, 1000000, !dbg !1409
  %187 = trunc i64 %186 to i32, !dbg !1410
  %188 = udiv i64 %185, 10000, !dbg !1411
  %189 = urem i64 %188, 100, !dbg !1412
  %190 = trunc nuw nsw i64 %189 to i32, !dbg !1413
  %191 = load i32, ptr @sPaceLate, align 4, !dbg !1414
  %192 = load i32, ptr @sPaceReset, align 4, !dbg !1415
  call void (ptr, ptr, ...) @fprintf(ptr noundef %178, ptr noundef @.str.70, i32 noundef %181, i32 noundef %184, i32 noundef %187, i32 noundef %190, i32 noundef %191, i32 noundef %192) #16, !dbg !1416
  br label %193, !dbg !1417

193:                                              ; preds = %177, %174
  store i32 0, ptr @sPaceReset, align 4, !dbg !1418
  store i32 0, ptr @sPaceLate, align 4, !dbg !1419
  store i32 0, ptr @sPaceOff, align 4, !dbg !1420
  store i32 0, ptr @sPaceCount, align 4, !dbg !1421
  store i64 -1, ptr @sPaceMin, align 8, !dbg !1422
  store i64 0, ptr @sPaceMax, align 8, !dbg !1423
  br label %194, !dbg !1424

194:                                              ; preds = %193, %170
  ret void, !dbg !1425
}

; Function Attrs: noimplicitfloat
declare !dbg !1426 dso_local void @PortA11y_GameTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1427 dso_local i64 @SDL_GetTicksNS() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1430 dso_local void @PortPanels_GameTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1431 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1435 dso_local i64 @fwrite(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1442 dso_local i32 @fflush(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1445 dso_local void @Port_NetBeginTick(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1448 dso_local void @Port_AdxTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1449 dso_local void @Port_SyncTest(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1450 dso_local void @Port_Trace(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @sceGsSyncV() local_unnamed_addr #1 !dbg !1451 {
  tail call void @Port_VBlank() #16, !dbg !1452
  ret i32 0, !dbg !1453
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceDbcInit() local_unnamed_addr #0 !dbg !1454 {
  ret i32 1, !dbg !1455
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @scePad2Init() local_unnamed_addr #0 !dbg !1456 {
  ret i32 1, !dbg !1457
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @scePad2CreateSocket() local_unnamed_addr #5 !dbg !1458 {
  %1 = load i32, ptr @sPadSockets, align 4, !dbg !1459
  %2 = add nsw i32 %1, 1, !dbg !1460
  store i32 %2, ptr @sPadSockets, align 4, !dbg !1461
  ret i32 %1, !dbg !1462
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @scePad2GetState() local_unnamed_addr #0 !dbg !1463 {
  ret i32 1, !dbg !1464
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local noundef i32 @scePad2GetButtonProfile(i32 noundef %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #3 !dbg !1465 {
    #dbg_value(i32 %0, !1467, !DIExpression(), !1469)
    #dbg_value(ptr %1, !1468, !DIExpression(), !1469)
  store i8 -1, ptr %1, align 1, !dbg !1470
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 1, !dbg !1471
  store i8 -1, ptr %3, align 1, !dbg !1472
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 2, !dbg !1473
  store i8 -1, ptr %4, align 1, !dbg !1474
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 3, !dbg !1475
  store i8 3, ptr %5, align 1, !dbg !1476
  ret i32 4, !dbg !1477
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_PadPlayPos() local_unnamed_addr #1 !dbg !1478 {
  %1 = load ptr, ptr @sPadPlay, align 8, !dbg !1481
  %2 = icmp eq ptr %1, null, !dbg !1482
  br i1 %2, label %5, label %3, !dbg !1483

3:                                                ; preds = %0
  %4 = tail call i32 @ftell(ptr noundef nonnull %1) #14, !dbg !1484
  br label %5, !dbg !1481

5:                                                ; preds = %0, %3
  %6 = phi i32 [ %4, %3 ], [ -1, %0 ], !dbg !1485
  ret i32 %6, !dbg !1486
}

; Function Attrs: noimplicitfloat
declare !dbg !1487 dso_local i32 @ftell(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_PadPlaySeek(i32 noundef %0) local_unnamed_addr #1 !dbg !1490 {
    #dbg_value(i32 %0, !1494, !DIExpression(), !1495)
  %2 = load ptr, ptr @sPadPlay, align 8, !dbg !1496
  %3 = icmp eq ptr %2, null, !dbg !1498
  br i1 %3, label %7, label %4, !dbg !1499

4:                                                ; preds = %1
  %5 = tail call i32 @llvm.smax.i32(i32 %0, i32 0), !dbg !1500
  %6 = tail call i32 @fseek(ptr noundef nonnull %2, i32 noundef %5, i32 noundef 0) #14, !dbg !1502
  br label %7, !dbg !1503

7:                                                ; preds = %4, %1
  ret void, !dbg !1504
}

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local i32 @fseek(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @scePad2Read(i32 noundef %0, ptr noundef %1) local_unnamed_addr #1 !dbg !1508 {
    #dbg_value(i32 %0, !1510, !DIExpression(), !1513)
    #dbg_value(ptr %1, !1511, !DIExpression(), !1513)
  %3 = icmp eq i32 %0, 0, !dbg !1514
  br i1 %3, label %4, label %19, !dbg !1516

4:                                                ; preds = %2
  %5 = load i32, ptr @sLateOwed, align 4, !dbg !1517
  %6 = icmp eq i32 %5, 0, !dbg !1522
  br i1 %6, label %18, label %7, !dbg !1523

7:                                                ; preds = %4
  %8 = icmp sgt i32 %5, 0, !dbg !1524
  br i1 %8, label %9, label %14, !dbg !1525

9:                                                ; preds = %7, %9
  %10 = phi i32 [ %12, %9 ], [ %5, %7 ]
  %11 = add nsw i32 %10, -1, !dbg !1526
  store i32 %11, ptr @sLateOwed, align 4, !dbg !1528
  tail call fastcc void @vblank_wait() #16, !dbg !1529
  %12 = load i32, ptr @sLateOwed, align 4, !dbg !1530
  %13 = icmp sgt i32 %12, 0, !dbg !1531
  br i1 %13, label %9, label %14, !dbg !1532, !llvm.loop !1533

14:                                               ; preds = %9, %7
  tail call void @Port_LagMark(i32 noundef 76) #16, !dbg !1536
  %15 = tail call i32 @GsGpu_Enabled() #14, !dbg !1537
  %16 = icmp eq i32 %15, 0, !dbg !1539
  br i1 %16, label %18, label %17, !dbg !1540

17:                                               ; preds = %14
  tail call void @PortInput_Fresh() #14, !dbg !1541
  br label %18, !dbg !1543

18:                                               ; preds = %4, %14, %17
  tail call void @Port_LagMark(i32 noundef 82) #16, !dbg !1544
  br label %19, !dbg !1545

19:                                               ; preds = %18, %2
  %20 = tail call i32 @Port_NetActive() #14, !dbg !1546
  %21 = icmp eq i32 %20, 0, !dbg !1548
  br i1 %21, label %23, label %22, !dbg !1549

22:                                               ; preds = %19
  tail call void @Port_NetInput(i32 noundef %0, ptr noundef %1) #14, !dbg !1550
    #dbg_value(i32 18, !1512, !DIExpression(), !1513)
  br label %82, !dbg !1552

23:                                               ; preds = %19
    #dbg_value(i32 %0, !627, !DIExpression(), !1553)
    #dbg_value(ptr %1, !628, !DIExpression(), !1553)
  %24 = load i1, ptr @sPadFilesTried, align 4, !dbg !1556
  br i1 %24, label %37, label %25, !dbg !1558

25:                                               ; preds = %23
  store i1 true, ptr @sPadFilesTried, align 4, !dbg !1559
  %26 = tail call ptr @getenv(ptr noundef nonnull @.str.72) #14, !dbg !1561
  %27 = icmp eq ptr %26, null, !dbg !1563
  br i1 %27, label %31, label %28, !dbg !1564

28:                                               ; preds = %25
  %29 = tail call ptr @getenv(ptr noundef nonnull @.str.72) #14, !dbg !1565
  %30 = tail call ptr @fopen(ptr noundef %29, ptr noundef nonnull @.str.73) #14, !dbg !1567
  store ptr %30, ptr @sPadPlay, align 8, !dbg !1568
  br label %39, !dbg !1569

31:                                               ; preds = %25
  %32 = tail call ptr @getenv(ptr noundef nonnull @.str.74) #14, !dbg !1570
  %33 = icmp eq ptr %32, null, !dbg !1572
  br i1 %33, label %37, label %34, !dbg !1573

34:                                               ; preds = %31
  %35 = tail call ptr @getenv(ptr noundef nonnull @.str.74) #14, !dbg !1574
  %36 = tail call ptr @fopen(ptr noundef %35, ptr noundef nonnull @.str.10) #14, !dbg !1576
  store ptr %36, ptr @sPadRec, align 8, !dbg !1577
  br label %37, !dbg !1578

37:                                               ; preds = %34, %31, %23
  %38 = load ptr, ptr @sPadPlay, align 8, !dbg !1579
  br label %39, !dbg !1579

39:                                               ; preds = %37, %28
  %40 = phi ptr [ %38, %37 ], [ %30, %28 ], !dbg !1579
  %41 = icmp eq ptr %40, null, !dbg !1581
  br i1 %41, label %50, label %42, !dbg !1582

42:                                               ; preds = %39
  tail call void @Port_StateTouch(ptr noundef %1, i32 noundef 18) #14, !dbg !1583
  %43 = load ptr, ptr @sPadPlay, align 8, !dbg !1585
  %44 = tail call i64 @fread(ptr noundef %1, i64 noundef 1, i64 noundef 18, ptr noundef %43) #14, !dbg !1587
  %45 = icmp eq i64 %44, 18, !dbg !1588
  br i1 %45, label %81, label %46, !dbg !1589

46:                                               ; preds = %42
  %47 = load i1, ptr @pad_read.said, align 4, !dbg !1590
  br i1 %47, label %56, label %48, !dbg !1592

48:                                               ; preds = %46
  store i1 true, ptr @pad_read.said, align 4, !dbg !1593
  %49 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1595
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %49, ptr noundef @.str.75) #16, !dbg !1596
  br label %56, !dbg !1597

50:                                               ; preds = %39
  %51 = tail call i32 @Port_PadRead(i32 noundef %0, ptr noundef %1) #14, !dbg !1598
  %52 = icmp eq i32 %51, 0, !dbg !1600
  br i1 %52, label %56, label %53, !dbg !1601

53:                                               ; preds = %50
  %54 = load ptr, ptr @sPadRec, align 8, !dbg !1602
  %55 = icmp eq ptr %54, null, !dbg !1605
  br i1 %55, label %81, label %76, !dbg !1606

56:                                               ; preds = %50, %48, %46
  store i8 -1, ptr %1, align 1, !dbg !1607
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 1, !dbg !1608
  store i8 -1, ptr %57, align 1, !dbg !1609
    #dbg_value(i64 2, !629, !DIExpression(), !1553)
  %58 = getelementptr inbounds nuw i8, ptr %1, i64 2, !dbg !1610
  store i8 -128, ptr %58, align 1, !dbg !1614
    #dbg_value(i64 3, !629, !DIExpression(), !1553)
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 3, !dbg !1610
  store i8 -128, ptr %59, align 1, !dbg !1615
    #dbg_value(i64 4, !629, !DIExpression(), !1553)
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1610
  store i8 -128, ptr %60, align 1, !dbg !1616
    #dbg_value(i64 5, !629, !DIExpression(), !1553)
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 5, !dbg !1610
  store i8 -128, ptr %61, align 1, !dbg !1617
    #dbg_value(i64 6, !629, !DIExpression(), !1553)
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 6, !dbg !1618
  store i8 0, ptr %62, align 1, !dbg !1622
    #dbg_value(i64 7, !629, !DIExpression(), !1553)
  %63 = getelementptr inbounds nuw i8, ptr %1, i64 7, !dbg !1618
  store i8 0, ptr %63, align 1, !dbg !1623
    #dbg_value(i64 8, !629, !DIExpression(), !1553)
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1618
  store i8 0, ptr %64, align 1, !dbg !1624
    #dbg_value(i64 9, !629, !DIExpression(), !1553)
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 9, !dbg !1618
  store i8 0, ptr %65, align 1, !dbg !1625
    #dbg_value(i64 10, !629, !DIExpression(), !1553)
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 10, !dbg !1618
  store i8 0, ptr %66, align 1, !dbg !1626
    #dbg_value(i64 11, !629, !DIExpression(), !1553)
  %67 = getelementptr inbounds nuw i8, ptr %1, i64 11, !dbg !1618
  store i8 0, ptr %67, align 1, !dbg !1627
    #dbg_value(i64 12, !629, !DIExpression(), !1553)
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1618
  store i8 0, ptr %68, align 1, !dbg !1628
    #dbg_value(i64 13, !629, !DIExpression(), !1553)
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 13, !dbg !1618
  store i8 0, ptr %69, align 1, !dbg !1629
    #dbg_value(i64 14, !629, !DIExpression(), !1553)
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 14, !dbg !1618
  store i8 0, ptr %70, align 1, !dbg !1630
    #dbg_value(i64 15, !629, !DIExpression(), !1553)
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 15, !dbg !1618
  store i8 0, ptr %71, align 1, !dbg !1631
    #dbg_value(i64 16, !629, !DIExpression(), !1553)
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1618
  store i8 0, ptr %72, align 1, !dbg !1632
    #dbg_value(i64 17, !629, !DIExpression(), !1553)
  %73 = getelementptr inbounds nuw i8, ptr %1, i64 17, !dbg !1618
  store i8 0, ptr %73, align 1, !dbg !1633
    #dbg_value(i64 18, !629, !DIExpression(), !1553)
  %74 = load ptr, ptr @sPadRec, align 8, !dbg !1634
  %75 = icmp eq ptr %74, null, !dbg !1636
  br i1 %75, label %81, label %76, !dbg !1637

76:                                               ; preds = %56, %53
  %77 = phi ptr [ %54, %53 ], [ %74, %56 ]
  %78 = tail call i64 @fwrite(ptr noundef %1, i64 noundef 1, i64 noundef 18, ptr noundef nonnull %77) #14, !dbg !1553
  %79 = load ptr, ptr @sPadRec, align 8, !dbg !1553
  %80 = tail call i32 @fflush(ptr noundef %79) #14, !dbg !1553
  br label %81, !dbg !1638

81:                                               ; preds = %42, %53, %56, %76
    #dbg_value(i32 18, !1512, !DIExpression(), !1513)
  tail call void @Port_ModesPad(i32 noundef %0) #14, !dbg !1639
  br label %82

82:                                               ; preds = %81, %22
    #dbg_value(i32 18, !1512, !DIExpression(), !1513)
  %83 = icmp ult i32 %0, 4, !dbg !1640
  br i1 %83, label %84, label %88, !dbg !1640

84:                                               ; preds = %82
  %85 = zext nneg i32 %0 to i64, !dbg !1642
  %86 = getelementptr inbounds nuw [18 x i8], ptr @sPadLast, i64 %85, !dbg !1642
  %87 = tail call ptr @memcpy(ptr noundef nonnull %86, ptr noundef %1, i64 noundef 18) #14, !dbg !1644
  br label %88, !dbg !1645

88:                                               ; preds = %84, %82
  ret i32 18, !dbg !1646
}

; Function Attrs: noimplicitfloat
declare !dbg !1647 dso_local void @Port_NetInput(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1650 dso_local void @Port_ModesPad(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1651 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @sceVibGetProfile() local_unnamed_addr #0 !dbg !1656 {
  ret i32 0, !dbg !1657
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @sceVibSetActParam(i32 noundef %0, i32 noundef %1, ptr noundef readnone captures(none) %2, i32 noundef %3, ptr noundef readonly captures(address_is_null) %4) local_unnamed_addr #1 !dbg !1658 {
    #dbg_value(i32 %0, !1662, !DIExpression(), !1667)
    #dbg_value(i32 %1, !1663, !DIExpression(), !1667)
    #dbg_value(ptr %2, !1664, !DIExpression(), !1667)
    #dbg_value(i32 %3, !1665, !DIExpression(), !1667)
    #dbg_value(ptr %4, !1666, !DIExpression(), !1667)
  %6 = icmp sgt i32 %3, 0, !dbg !1668
  %7 = icmp ne ptr %4, null
  %8 = and i1 %6, %7, !dbg !1670
  br i1 %8, label %9, label %14, !dbg !1670

9:                                                ; preds = %5
  %10 = load i8, ptr %4, align 1, !dbg !1671
  %11 = zext i8 %10 to i32, !dbg !1671
  %12 = and i32 %11, 1, !dbg !1673
  %13 = lshr i32 %11, 1, !dbg !1674
  tail call void @Port_PadVibrate(i32 noundef %0, i32 noundef %12, i32 noundef %13) #14, !dbg !1675
  br label %14, !dbg !1676

14:                                               ; preds = %9, %5
  ret i32 0, !dbg !1677
}

; Function Attrs: noimplicitfloat
declare !dbg !1678 dso_local void @Port_PadVibrate(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_AspectMilli() local_unnamed_addr #1 !dbg !165 {
  %1 = alloca i32, align 4, !DIAssignID !1679
    #dbg_assign(i1 poison, !169, !DIExpression(), !1679, ptr %1, !DIExpression(), !1680)
  %2 = alloca i32, align 4, !DIAssignID !1681
    #dbg_assign(i1 poison, !172, !DIExpression(), !1681, ptr %2, !DIExpression(), !1680)
  %3 = alloca i32, align 4, !DIAssignID !1682
    #dbg_assign(i1 poison, !173, !DIExpression(), !1682, ptr %3, !DIExpression(), !1680)
  %4 = alloca i32, align 4, !DIAssignID !1683
    #dbg_assign(i1 poison, !174, !DIExpression(), !1683, ptr %4, !DIExpression(), !1680)
  %5 = alloca i32, align 4, !DIAssignID !1684
    #dbg_assign(i1 poison, !175, !DIExpression(), !1684, ptr %5, !DIExpression(), !1685)
  %6 = alloca i32, align 4, !DIAssignID !1686
    #dbg_assign(i1 poison, !179, !DIExpression(), !1686, ptr %6, !DIExpression(), !1685)
  %7 = alloca i32, align 4, !DIAssignID !1687
    #dbg_assign(i1 poison, !180, !DIExpression(), !1687, ptr %7, !DIExpression(), !1685)
  %8 = load i32, ptr @sAspectMilli, align 4, !dbg !1688
  %9 = icmp slt i32 %8, 0, !dbg !1689
  br i1 %9, label %10, label %65, !dbg !1690

10:                                               ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #15, !dbg !1691
  store i32 0, ptr %1, align 4, !dbg !1692, !DIAssignID !1693
    #dbg_assign(i32 0, !169, !DIExpression(), !1693, ptr %1, !DIExpression(), !1680)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #15, !dbg !1691
  store i32 0, ptr %2, align 4, !dbg !1694, !DIAssignID !1695
    #dbg_assign(i32 0, !172, !DIExpression(), !1695, ptr %2, !DIExpression(), !1680)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !1691
  store i32 0, ptr %3, align 4, !dbg !1696, !DIAssignID !1697
    #dbg_assign(i32 0, !173, !DIExpression(), !1697, ptr %3, !DIExpression(), !1680)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !1691
  store i32 0, ptr %4, align 4, !dbg !1698, !DIAssignID !1699
    #dbg_assign(i32 0, !174, !DIExpression(), !1699, ptr %4, !DIExpression(), !1680)
  %11 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.11, i32 noundef 1333) #14, !dbg !1700
  store i32 %11, ptr @sAspectMilli, align 4, !dbg !1701
  %12 = tail call ptr @getenv(ptr noundef nonnull @.str.12) #14, !dbg !1702
  %13 = icmp eq ptr %12, null, !dbg !1704
  br i1 %13, label %18, label %14, !dbg !1705

14:                                               ; preds = %10
  %15 = tail call ptr @getenv(ptr noundef nonnull @.str.12) #14, !dbg !1706
  %16 = tail call i32 @atoi(ptr noundef %15) #14, !dbg !1707
  %17 = icmp eq i32 %16, 0, !dbg !1708
  br i1 %17, label %62, label %18, !dbg !1709

18:                                               ; preds = %14, %10
  %19 = tail call ptr @getenv(ptr noundef nonnull @.str.13) #14, !dbg !1710
  %20 = icmp eq ptr %19, null, !dbg !1712
  br i1 %20, label %34, label %21, !dbg !1713

21:                                               ; preds = %18
  %22 = tail call ptr @getenv(ptr noundef nonnull @.str.13) #14, !dbg !1714
  %23 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef %22, ptr noundef @.str.14, ptr noundef nonnull %1, ptr noundef nonnull %2) #16, !dbg !1715
  %24 = icmp eq i32 %23, 2, !dbg !1716
  %25 = load i32, ptr %1, align 4
  %26 = icmp sgt i32 %25, 0
  %27 = select i1 %24, i1 %26, i1 false, !dbg !1717
  %28 = load i32, ptr %2, align 4
  %29 = icmp sgt i32 %28, 0
  %30 = select i1 %27, i1 %29, i1 false, !dbg !1717
  br i1 %30, label %31, label %34, !dbg !1717

31:                                               ; preds = %21
  %32 = mul nuw nsw i32 %25, 1000, !dbg !1718
  %33 = udiv i32 %32, %28, !dbg !1720
  store i32 %33, ptr @sAspectMilli, align 4, !dbg !1721
  br label %57, !dbg !1722

34:                                               ; preds = %21, %18
  %35 = call ptr @getenv(ptr noundef nonnull @.str.12) #14, !dbg !1723
  %36 = icmp eq ptr %35, null, !dbg !1725
  br i1 %36, label %37, label %62, !dbg !1726

37:                                               ; preds = %34
  %38 = call ptr @getenv(ptr noundef nonnull @.str.15) #14, !dbg !1727
  %39 = icmp eq ptr %38, null, !dbg !1729
  br i1 %39, label %55, label %40, !dbg !1730

40:                                               ; preds = %37
  %41 = call ptr @getenv(ptr noundef nonnull @.str.15) #14, !dbg !1731
  %42 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef %41, ptr noundef @.str.16, ptr noundef nonnull %3, ptr noundef nonnull %4) #16, !dbg !1732
  %43 = icmp eq i32 %42, 2, !dbg !1733
  %44 = load i32, ptr %4, align 4
  %45 = icmp sgt i32 %44, 0
  %46 = select i1 %43, i1 %45, i1 false, !dbg !1734
  br i1 %46, label %47, label %55, !dbg !1734

47:                                               ; preds = %40
  %48 = load i32, ptr %3, align 4, !dbg !1735
  %49 = shl nsw i32 %48, 1, !dbg !1736
  %50 = mul nuw nsw i32 %44, 3, !dbg !1737
  %51 = icmp sgt i32 %49, %50, !dbg !1738
  br i1 %51, label %52, label %55, !dbg !1739

52:                                               ; preds = %47
  %53 = mul nsw i32 %48, 1000, !dbg !1740
  %54 = sdiv i32 %53, %44, !dbg !1742
  store i32 %54, ptr @sAspectMilli, align 4, !dbg !1743
  br label %57, !dbg !1744

55:                                               ; preds = %47, %40, %37
  %56 = load i32, ptr @sAspectMilli, align 4, !dbg !1745
  br label %57, !dbg !1745

57:                                               ; preds = %55, %31, %52
  %58 = phi i32 [ %56, %55 ], [ %33, %31 ], [ %54, %52 ], !dbg !1745
  %59 = icmp slt i32 %58, 1333, !dbg !1747
  br i1 %59, label %62, label %60, !dbg !1748

60:                                               ; preds = %57
  %61 = icmp samesign ugt i32 %58, 4000, !dbg !1749
  br i1 %61, label %62, label %64, !dbg !1751

62:                                               ; preds = %60, %57, %34, %14
  %63 = phi i32 [ 1333, %14 ], [ 1333, %57 ], [ 1778, %34 ], [ 4000, %60 ]
  store i32 %63, ptr @sAspectMilli, align 4, !dbg !1680
  br label %64, !dbg !1752

64:                                               ; preds = %62, %60
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !1752
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1752
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #15, !dbg !1752
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #15, !dbg !1752
  br label %65, !dbg !1753

65:                                               ; preds = %64, %0
  %66 = load i32, ptr @Port_AspectMilli.at, align 4, !dbg !1754
  %67 = icmp eq i32 %66, -2, !dbg !1755
  br i1 %67, label %68, label %88, !dbg !1756

68:                                               ; preds = %65
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !1757
  store i32 0, ptr %5, align 4, !dbg !1758, !DIAssignID !1759
    #dbg_assign(i32 0, !175, !DIExpression(), !1759, ptr %5, !DIExpression(), !1685)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #15, !dbg !1757
  store i32 0, ptr %6, align 4, !dbg !1760, !DIAssignID !1761
    #dbg_assign(i32 0, !179, !DIExpression(), !1761, ptr %6, !DIExpression(), !1685)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #15, !dbg !1757
  store i32 0, ptr %7, align 4, !dbg !1762, !DIAssignID !1763
    #dbg_assign(i32 0, !180, !DIExpression(), !1763, ptr %7, !DIExpression(), !1685)
  %69 = call ptr @getenv(ptr noundef nonnull @.str.17) #14, !dbg !1764
    #dbg_value(ptr %69, !181, !DIExpression(), !1685)
  store i32 -1, ptr @Port_AspectMilli.at, align 4, !dbg !1765
  %70 = icmp eq ptr %69, null, !dbg !1766
  br i1 %70, label %86, label %71, !dbg !1768

71:                                               ; preds = %68
  %72 = call i32 (ptr, ptr, ...) @sscanf(ptr noundef nonnull %69, ptr noundef @.str.18, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %7) #16, !dbg !1769
  %73 = icmp eq i32 %72, 3, !dbg !1770
  %74 = load i32, ptr %6, align 4
  %75 = icmp sgt i32 %74, 0
  %76 = select i1 %73, i1 %75, i1 false, !dbg !1771
  %77 = load i32, ptr %7, align 4
  %78 = icmp sgt i32 %77, 0
  %79 = select i1 %76, i1 %78, i1 false, !dbg !1771
  br i1 %79, label %82, label %80, !dbg !1771

80:                                               ; preds = %71
  %81 = load i32, ptr @Port_AspectMilli.at, align 4, !dbg !1772
  br label %86, !dbg !1771

82:                                               ; preds = %71
  %83 = load i32, ptr %5, align 4, !dbg !1774
  store i32 %83, ptr @Port_AspectMilli.at, align 4, !dbg !1776
  %84 = mul nuw nsw i32 %74, 1000, !dbg !1777
  %85 = udiv i32 %84, %77, !dbg !1778
  store i32 %85, ptr @Port_AspectMilli.to, align 4, !dbg !1779
  br label %86, !dbg !1780

86:                                               ; preds = %80, %82, %68
  %87 = phi i32 [ %81, %80 ], [ %83, %82 ], [ -1, %68 ], !dbg !1772
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #15, !dbg !1781
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #15, !dbg !1781
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !1781
  br label %88, !dbg !1782

88:                                               ; preds = %86, %65
  %89 = phi i32 [ %87, %86 ], [ %66, %65 ], !dbg !1772
  %90 = icmp slt i32 %89, 0, !dbg !1783
  %91 = load i32, ptr @gGsFrame, align 4
  %92 = icmp slt i32 %91, %89
  %93 = select i1 %90, i1 true, i1 %92, !dbg !1784
  br i1 %93, label %98, label %94, !dbg !1784

94:                                               ; preds = %88
  %95 = load i32, ptr @Port_AspectMilli.to, align 4, !dbg !1785
  %96 = call i32 @llvm.smax.i32(i32 %95, i32 1333), !dbg !1787
  %97 = call i32 @llvm.umin.i32(i32 %96, i32 4000), !dbg !1787
  br label %100, !dbg !1788

98:                                               ; preds = %88
  %99 = load i32, ptr @sAspectMilli, align 4, !dbg !1789
  br label %100, !dbg !1790

100:                                              ; preds = %98, %94
  %101 = phi i32 [ %97, %94 ], [ %99, %98 ], !dbg !1791
  ret i32 %101, !dbg !1792
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @sscanf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #7 !dbg !1793 {
  %3 = alloca ptr, align 8, !DIAssignID !1801
    #dbg_assign(i1 poison, !1800, !DIExpression(), !1801, ptr %3, !DIExpression(), !1802)
    #dbg_value(ptr %0, !1797, !DIExpression(), !1802)
    #dbg_value(ptr %1, !1798, !DIExpression(), !1802)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !1803
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !1804
  %4 = load ptr, ptr %3, align 8, !dbg !1805
  %5 = call i32 @__mingw_vsscanf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #14, !dbg !1806
    #dbg_value(i32 %5, !1799, !DIExpression(), !1802)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !1807
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1808
  ret i32 %5, !dbg !1809
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_SetAspectMilli(i32 noundef %0) local_unnamed_addr #4 !dbg !1810 {
    #dbg_value(i32 %0, !1812, !DIExpression(), !1813)
  %2 = tail call i32 @llvm.smax.i32(i32 %0, i32 1333), !dbg !1814
  %3 = tail call i32 @llvm.umin.i32(i32 %2, i32 4000), !dbg !1814
  store i32 %3, ptr @sAspectMilli, align 4, !dbg !1815
  ret void, !dbg !1816
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_ThirdChara() local_unnamed_addr #1 !dbg !192 {
  %1 = load i32, ptr @Port_ThirdChara.id, align 4, !dbg !1817
  %2 = icmp eq i32 %1, -2, !dbg !1819
  br i1 %2, label %3, label %14, !dbg !1820

3:                                                ; preds = %0
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str.19) #14, !dbg !1821
  %5 = icmp eq ptr %4, null, !dbg !1823
  br i1 %5, label %12, label %6, !dbg !1824

6:                                                ; preds = %3
  %7 = tail call ptr @getenv(ptr noundef nonnull @.str.19) #14, !dbg !1825
  %8 = tail call i32 @atoi(ptr noundef %7) #14, !dbg !1826
  %9 = freeze i32 %8, !dbg !1827
  %10 = icmp sgt i32 %9, 160, !dbg !1827
  %11 = select i1 %10, i32 -1, i32 %9, !dbg !1829
  br label %12, !dbg !1829

12:                                               ; preds = %6, %3
  %13 = phi i32 [ -1, %3 ], [ %11, %6 ], !dbg !1830
  store i32 %13, ptr @Port_ThirdChara.id, align 4, !dbg !1831
  br label %14, !dbg !1832

14:                                               ; preds = %12, %0
  %15 = phi i32 [ %13, %12 ], [ %1, %0 ], !dbg !1833
  ret i32 %15, !dbg !1834
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_Dbg2(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !202 {
    #dbg_value(ptr %0, !206, !DIExpression(), !1835)
    #dbg_value(i32 %1, !207, !DIExpression(), !1835)
    #dbg_value(i32 %2, !208, !DIExpression(), !1835)
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str.20) #14, !dbg !1836
  %5 = icmp eq ptr %4, null, !dbg !1838
  br i1 %5, label %12, label %6, !dbg !1839

6:                                                ; preds = %3
  %7 = load i32, ptr @Port_Dbg2.count, align 4, !dbg !1840
  %8 = add nsw i32 %7, 1, !dbg !1841
  store i32 %8, ptr @Port_Dbg2.count, align 4, !dbg !1842
  %9 = icmp slt i32 %7, 12, !dbg !1843
  br i1 %9, label %10, label %12, !dbg !1844

10:                                               ; preds = %6
  %11 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1845
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %11, ptr noundef @.str.21, ptr noundef %0, i32 noundef %1, i32 noundef %2) #16, !dbg !1847
  br label %12, !dbg !1848

12:                                               ; preds = %10, %6, %3
  ret void, !dbg !1849
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_GroundTrace(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !1850 {
    #dbg_value(ptr %0, !1854, !DIExpression(), !1859)
    #dbg_value(i32 %1, !1855, !DIExpression(), !1859)
    #dbg_value(i32 %2, !1856, !DIExpression(), !1859)
    #dbg_value(i32 %3, !1857, !DIExpression(), !1859)
    #dbg_value(i32 %4, !1858, !DIExpression(), !1859)
  %6 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1860
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %6, ptr noundef @.str.22, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) #16, !dbg !1861
  ret void, !dbg !1862
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_Dbg3(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !1863 {
    #dbg_value(ptr %0, !1865, !DIExpression(), !1870)
    #dbg_value(i32 %1, !1866, !DIExpression(), !1870)
    #dbg_value(i32 %2, !1867, !DIExpression(), !1870)
    #dbg_value(i32 %3, !1868, !DIExpression(), !1870)
    #dbg_value(i32 %4, !1869, !DIExpression(), !1870)
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str.20) #14, !dbg !1871
  %7 = icmp eq ptr %6, null, !dbg !1873
  br i1 %7, label %10, label %8, !dbg !1874

8:                                                ; preds = %5
  %9 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1875
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %9, ptr noundef @.str.23, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) #16, !dbg !1877
  br label %10, !dbg !1878

10:                                               ; preds = %8, %5
  ret void, !dbg !1879
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_PoolFull(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !1880 {
    #dbg_value(i32 %0, !1882, !DIExpression(), !1885)
    #dbg_value(i32 %1, !1883, !DIExpression(), !1885)
    #dbg_value(i32 %2, !1884, !DIExpression(), !1885)
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1886
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef @.str.24, i32 noundef %0, i32 noundef %1, i32 noundef %2) #16, !dbg !1887
  ret void, !dbg !1888
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_VramFull(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !1889 {
    #dbg_value(i32 %0, !1891, !DIExpression(), !1894)
    #dbg_value(i32 %1, !1892, !DIExpression(), !1894)
    #dbg_value(i32 %2, !1893, !DIExpression(), !1894)
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1895
  %5 = icmp eq i32 %0, 0, !dbg !1896
  %6 = select i1 %5, ptr @.str.26, ptr @.str.27, !dbg !1897
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef @.str.25, ptr noundef nonnull %6, i32 noundef %1, i32 noundef %2) #16, !dbg !1898
  ret void, !dbg !1899
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_HeapCheck(ptr noundef %0) local_unnamed_addr #1 !dbg !245 {
    #dbg_value(ptr %0, !249, !DIExpression(), !1900)
    #dbg_value(ptr null, !251, !DIExpression(), !1900)
  %2 = load i32, ptr @Port_HeapCheck.on, align 4, !dbg !1901
  %3 = icmp slt i32 %2, 0, !dbg !1903
  br i1 %3, label %4, label %8, !dbg !1904

4:                                                ; preds = %1
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.20) #14, !dbg !1905
  %6 = icmp ne ptr %5, null, !dbg !1907
  %7 = zext i1 %6 to i32, !dbg !1908
  store i32 %7, ptr @Port_HeapCheck.on, align 4, !dbg !1909
  br label %8, !dbg !1910

8:                                                ; preds = %4, %1
  %9 = phi i32 [ %7, %4 ], [ %2, %1 ], !dbg !1911
  %10 = icmp eq i32 %9, 0, !dbg !1913
  %11 = load i1, ptr @Port_HeapCheck.said, align 4
  %12 = select i1 %10, i1 true, i1 %11, !dbg !1914
  br i1 %12, label %57, label %13, !dbg !1914

13:                                               ; preds = %8
  %14 = load i32, ptr @gHeapStart, align 4, !dbg !1915
  %15 = zext i32 %14 to i64, !dbg !1917
  %16 = inttoptr i64 %15 to ptr, !dbg !1918
    #dbg_value(ptr %16, !250, !DIExpression(), !1900)
  br label %17, !dbg !1919

17:                                               ; preds = %38, %13
  %18 = phi ptr [ %16, %13 ], [ %39, %38 ], !dbg !1920
  %19 = phi ptr [ null, %13 ], [ %18, %38 ], !dbg !1900
    #dbg_value(ptr %19, !251, !DIExpression(), !1900)
    #dbg_value(ptr %18, !250, !DIExpression(), !1900)
  %20 = icmp eq ptr %18, null, !dbg !1921
  br i1 %20, label %57, label %21, !dbg !1923

21:                                               ; preds = %17
  %22 = ptrtoint ptr %18 to i64, !dbg !1924
  %23 = load i32, ptr @gHeapEnd, align 4, !dbg !1925
  %24 = zext i32 %23 to i64, !dbg !1925
  %25 = icmp eq i64 %22, %24, !dbg !1926
  br i1 %25, label %57, label %26, !dbg !1927

26:                                               ; preds = %21
  %27 = load i32, ptr %18, align 4, !dbg !1928
  %28 = load i32, ptr %16, align 4, !dbg !1931
  %29 = icmp eq i32 %27, %28, !dbg !1932
  br i1 %29, label %30, label %43, !dbg !1933

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !1934
  %32 = load i32, ptr %31, align 4, !dbg !1934
  %33 = icmp slt i32 %32, 32, !dbg !1936
  br i1 %33, label %43, label %34, !dbg !1937

34:                                               ; preds = %30
  %35 = zext nneg i32 %32 to i64, !dbg !1938
  %36 = add i64 %35, %22, !dbg !1939
  %37 = icmp ugt i64 %36, %24, !dbg !1940
  br i1 %37, label %43, label %38, !dbg !1941

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr %18, i64 %35, !dbg !1942
  %40 = getelementptr inbounds i8, ptr %39, i64 -4, !dbg !1942
  %41 = load i32, ptr %40, align 4, !dbg !1942
  %42 = icmp eq i32 %41, %32, !dbg !1943
  br i1 %42, label %17, label %43, !dbg !1944

43:                                               ; preds = %30, %34, %38, %26
  store i1 true, ptr @Port_HeapCheck.said, align 4, !dbg !1945
  %44 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1946
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %44, ptr noundef @.str.28, ptr noundef %0, ptr noundef nonnull %18) #16, !dbg !1947
  %45 = icmp eq ptr %19, null, !dbg !1948
  %46 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !1950
  br i1 %45, label %56, label %47, !dbg !1951

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr %19, i64 20, !dbg !1952
  %49 = load i32, ptr %48, align 4, !dbg !1952
  %50 = getelementptr inbounds nuw i8, ptr %19, i64 24, !dbg !1954
  %51 = load i32, ptr %50, align 4, !dbg !1954
  %52 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !1955
  %53 = load i32, ptr %52, align 4, !dbg !1955
  %54 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !1956
  %55 = load i32, ptr %54, align 4, !dbg !1956
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %46, ptr noundef @.str.29, i32 noundef %49, i32 noundef %51, i32 noundef %53, i32 noundef %55) #16, !dbg !1957
  br label %57, !dbg !1958

56:                                               ; preds = %43
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %46, ptr noundef @.str.30) #16, !dbg !1959
  br label %57

57:                                               ; preds = %17, %21, %47, %56, %8
  %58 = phi i32 [ 0, %47 ], [ 1, %8 ], [ 0, %56 ], [ 1, %21 ], [ 1, %17 ], !dbg !1900
  ret i32 %58, !dbg !1961
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_TestHp(i32 noundef %0) local_unnamed_addr #1 !dbg !1962 {
    #dbg_value(i32 %0, !1964, !DIExpression(), !1967)
  %2 = tail call ptr @getenv(ptr noundef nonnull @.str.31) #14, !dbg !1968
    #dbg_value(ptr %2, !1965, !DIExpression(), !1967)
    #dbg_value(i32 0, !1966, !DIExpression(), !1967)
    #dbg_value(i32 %0, !1964, !DIExpression(), !1967)
  %3 = icmp ne ptr %2, null, !dbg !1969
  %4 = icmp sgt i32 %0, -1, !dbg !1972
  %5 = and i1 %3, %4, !dbg !1972
  br i1 %5, label %6, label %21, !dbg !1973

6:                                                ; preds = %1, %6
  %7 = phi ptr [ %13, %6 ], [ %2, %1 ]
  %8 = phi i32 [ %14, %6 ], [ %0, %1 ]
    #dbg_value(ptr %7, !1965, !DIExpression(), !1967)
    #dbg_value(i32 %8, !1964, !DIExpression(), !1967)
  %9 = tail call i32 @atoi(ptr noundef nonnull %7) #14, !dbg !1974
    #dbg_value(i32 %9, !1966, !DIExpression(), !1967)
  %10 = tail call ptr @strchr(ptr noundef nonnull %7, i32 noundef 44) #14, !dbg !1976
    #dbg_value(ptr %10, !1965, !DIExpression(), !1967)
  %11 = icmp eq ptr %10, null, !dbg !1977
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 1, !dbg !1978
  %13 = select i1 %11, ptr null, ptr %12, !dbg !1978
    #dbg_value(ptr %13, !1965, !DIExpression(), !1967)
    #dbg_value(i32 poison, !1966, !DIExpression(), !1967)
  %14 = add nsw i32 %8, -1, !dbg !1979
    #dbg_value(i32 %14, !1964, !DIExpression(), !1967)
  %15 = icmp eq i32 %8, 0, !dbg !1980
  %16 = select i1 %11, i1 true, i1 %15, !dbg !1981
  br i1 %16, label %17, label %6, !dbg !1981, !llvm.loop !1982

17:                                               ; preds = %6
  %18 = icmp ne i32 %8, 0
  %19 = select i1 %11, i1 %18, i1 false
  %20 = select i1 %19, i32 0, i32 %9
  br label %21, !dbg !1981

21:                                               ; preds = %17, %1
  %22 = phi i32 [ %20, %17 ], [ 0, %1 ], !dbg !1967
  ret i32 %22, !dbg !1985
}

; Function Attrs: noimplicitfloat
declare !dbg !1986 dso_local ptr @strchr(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, -2147483648) i32 @Port_HeapFree(ptr noundef writeonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !1989 {
    #dbg_value(ptr %0, !1993, !DIExpression(), !1998)
    #dbg_value(i32 0, !1997, !DIExpression(), !1998)
    #dbg_value(i32 0, !1996, !DIExpression(), !1998)
    #dbg_value(i64 0, !1995, !DIExpression(), !1998)
  %2 = load i32, ptr @gHeapStart, align 4, !dbg !1999
  %3 = icmp eq i32 %2, 0, !dbg !2004
  br i1 %3, label %34, label %4, !dbg !2005

4:                                                ; preds = %1
    #dbg_value(i32 %2, !1994, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value), !1998)
  %5 = load i32, ptr @gHeapEnd, align 4
  %6 = zext i32 %5 to i64
    #dbg_value(i32 0, !1997, !DIExpression(), !1998)
    #dbg_value(i32 0, !1996, !DIExpression(), !1998)
  %7 = icmp eq i32 %2, %5, !dbg !2006
  br i1 %7, label %34, label %8, !dbg !2009

8:                                                ; preds = %4
  %9 = zext i32 %2 to i64, !dbg !2010
    #dbg_value(i64 %9, !1994, !DIExpression(), !1998)
  %10 = inttoptr i64 %9 to ptr, !dbg !2011
    #dbg_value(ptr %10, !1994, !DIExpression(), !1998)
  %11 = load i32, ptr %10, align 4
  br label %12, !dbg !2009

12:                                               ; preds = %8, %22
  %13 = phi i32 [ 0, %8 ], [ %29, %22 ]
  %14 = phi i32 [ 0, %8 ], [ %28, %22 ]
  %15 = phi ptr [ %10, %8 ], [ %31, %22 ]
    #dbg_value(i32 %13, !1997, !DIExpression(), !1998)
    #dbg_value(i32 %14, !1996, !DIExpression(), !1998)
    #dbg_value(ptr %15, !1994, !DIExpression(), !1998)
  %16 = load i32, ptr %15, align 4, !dbg !2012
  %17 = icmp eq i32 %16, %11, !dbg !2015
  br i1 %17, label %18, label %34, !dbg !2016

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 16, !dbg !2017
  %20 = load i32, ptr %19, align 4, !dbg !2017
  %21 = icmp slt i32 %20, 32, !dbg !2018
  br i1 %21, label %34, label %22, !dbg !2019

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !2020
  %24 = load i32, ptr %23, align 4, !dbg !2020
  %25 = icmp eq i32 %24, 0, !dbg !2022
  %26 = tail call i32 @llvm.smax.i32(i32 %20, i32 %13), !dbg !2023
  %27 = select i1 %25, i32 %20, i32 0, !dbg !2023
  %28 = add nuw nsw i32 %27, %14, !dbg !2023
  %29 = select i1 %25, i32 %26, i32 %13, !dbg !2023
    #dbg_value(i32 %29, !1997, !DIExpression(), !1998)
    #dbg_value(i32 %28, !1996, !DIExpression(), !1998)
  %30 = zext nneg i32 %20 to i64, !dbg !2024
  %31 = getelementptr inbounds nuw i8, ptr %15, i64 %30, !dbg !2025
    #dbg_value(ptr %31, !1994, !DIExpression(), !1998)
  %32 = ptrtoint ptr %31 to i64, !dbg !2026
  %33 = icmp eq i64 %32, %6, !dbg !2027
  br i1 %33, label %34, label %12, !dbg !2028, !llvm.loop !2029

34:                                               ; preds = %12, %18, %22, %4, %1
  %35 = phi i32 [ 0, %1 ], [ 0, %4 ], [ %14, %12 ], [ %14, %18 ], [ %28, %22 ], !dbg !2032
  %36 = phi i32 [ 0, %1 ], [ 0, %4 ], [ %13, %12 ], [ %13, %18 ], [ %29, %22 ], !dbg !2033
    #dbg_value(i32 %36, !1997, !DIExpression(), !1998)
    #dbg_value(i32 %35, !1996, !DIExpression(), !1998)
    #dbg_value(i64 1, !1995, !DIExpression(), !1998)
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gHeapStart, i64 4), align 4, !dbg !1999
  %38 = icmp eq i32 %37, 0, !dbg !2034
  br i1 %38, label %69, label %39, !dbg !2035

39:                                               ; preds = %34
    #dbg_value(i32 %37, !1994, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value), !1998)
  %40 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gHeapEnd, i64 4), align 4
  %41 = zext i32 %40 to i64
    #dbg_value(i32 %36, !1997, !DIExpression(), !1998)
    #dbg_value(i32 %35, !1996, !DIExpression(), !1998)
  %42 = icmp eq i32 %37, %40, !dbg !2036
  br i1 %42, label %69, label %43, !dbg !2037

43:                                               ; preds = %39
  %44 = zext i32 %37 to i64, !dbg !2038
    #dbg_value(i64 %44, !1994, !DIExpression(), !1998)
  %45 = inttoptr i64 %44 to ptr, !dbg !2039
    #dbg_value(ptr %45, !1994, !DIExpression(), !1998)
  %46 = load i32, ptr %45, align 4
  br label %47, !dbg !2040

47:                                               ; preds = %57, %43
  %48 = phi i32 [ %36, %43 ], [ %64, %57 ]
  %49 = phi i32 [ %35, %43 ], [ %63, %57 ]
  %50 = phi ptr [ %45, %43 ], [ %66, %57 ]
    #dbg_value(i32 %48, !1997, !DIExpression(), !1998)
    #dbg_value(i32 %49, !1996, !DIExpression(), !1998)
    #dbg_value(ptr %50, !1994, !DIExpression(), !1998)
  %51 = load i32, ptr %50, align 4, !dbg !2012
  %52 = icmp eq i32 %51, %46, !dbg !2041
  br i1 %52, label %53, label %69, !dbg !2042

53:                                               ; preds = %47
  %54 = getelementptr inbounds nuw i8, ptr %50, i64 16, !dbg !2017
  %55 = load i32, ptr %54, align 4, !dbg !2017
  %56 = icmp slt i32 %55, 32, !dbg !2043
  br i1 %56, label %69, label %57, !dbg !2044

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr %50, i64 4, !dbg !2020
  %59 = load i32, ptr %58, align 4, !dbg !2020
  %60 = icmp eq i32 %59, 0, !dbg !2045
  %61 = tail call i32 @llvm.smax.i32(i32 %55, i32 %48), !dbg !2046
  %62 = select i1 %60, i32 %55, i32 0, !dbg !2046
  %63 = add nuw nsw i32 %62, %49, !dbg !2046
  %64 = select i1 %60, i32 %61, i32 %48, !dbg !2046
    #dbg_value(i32 %64, !1997, !DIExpression(), !1998)
    #dbg_value(i32 %63, !1996, !DIExpression(), !1998)
  %65 = zext nneg i32 %55 to i64, !dbg !2024
  %66 = getelementptr inbounds nuw i8, ptr %50, i64 %65, !dbg !2047
    #dbg_value(ptr %66, !1994, !DIExpression(), !1998)
  %67 = ptrtoint ptr %66 to i64, !dbg !2026
  %68 = icmp eq i64 %67, %41, !dbg !2048
  br i1 %68, label %69, label %47, !dbg !2049, !llvm.loop !2029

69:                                               ; preds = %47, %53, %57, %39, %34
  %70 = phi i32 [ %35, %34 ], [ %35, %39 ], [ %49, %47 ], [ %49, %53 ], [ %63, %57 ], !dbg !2050
  %71 = phi i32 [ %36, %34 ], [ %36, %39 ], [ %48, %47 ], [ %48, %53 ], [ %64, %57 ], !dbg !2051
    #dbg_value(i32 %71, !1997, !DIExpression(), !1998)
    #dbg_value(i32 %70, !1996, !DIExpression(), !1998)
    #dbg_value(i64 2, !1995, !DIExpression(), !1998)
  %72 = icmp eq ptr %0, null, !dbg !2052
  br i1 %72, label %74, label %73, !dbg !2054

73:                                               ; preds = %69
  store i32 %71, ptr %0, align 4, !dbg !2055
  br label %74, !dbg !2057

74:                                               ; preds = %73, %69
  ret i32 %70, !dbg !2058
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ThirdTransformDue(i32 noundef %0) local_unnamed_addr #1 !dbg !2059 {
    #dbg_value(i32 %0, !2061, !DIExpression(), !2063)
    #dbg_value(i32 0, !642, !DIExpression(), !2064)
  %2 = load i32, ptr @third_transform_next.at, align 4, !dbg !2066
    #dbg_value(i32 %2, !643, !DIExpression(), !2064)
  %3 = icmp eq i32 %2, -2, !dbg !2067
  br i1 %3, label %4, label %23, !dbg !2069

4:                                                ; preds = %1
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.76) #14, !dbg !2070
  store ptr %5, ptr @third_transform_next.p, align 8, !dbg !2074
  %6 = icmp eq ptr %5, null, !dbg !2075
  br i1 %6, label %7, label %8, !dbg !2076

7:                                                ; preds = %4
  store i32 -1, ptr @third_transform_next.at, align 4, !dbg !2077
  br label %23, !dbg !2078

8:                                                ; preds = %4
  %9 = load i8, ptr %5, align 1, !dbg !2080
  %10 = icmp eq i8 %9, 0, !dbg !2081
  br i1 %10, label %11, label %12, !dbg !2082

11:                                               ; preds = %8
  store i32 -1, ptr @third_transform_next.at, align 4, !dbg !2083
  br label %16, !dbg !2084

12:                                               ; preds = %8
  %13 = tail call i32 @atoi(ptr noundef nonnull %5) #14, !dbg !2085
  %14 = load ptr, ptr @third_transform_next.p, align 8, !dbg !2086
  store i32 %13, ptr @third_transform_next.at, align 4, !dbg !2087
  %15 = icmp eq ptr %14, null, !dbg !2088
  br i1 %15, label %23, label %16, !dbg !2089

16:                                               ; preds = %12, %11
  %17 = phi ptr [ %5, %11 ], [ %14, %12 ]
  %18 = tail call ptr @strchr(ptr noundef nonnull %17, i32 noundef 44) #14, !dbg !2090
  %19 = icmp eq ptr %18, null, !dbg !2092
  %20 = getelementptr inbounds nuw i8, ptr %18, i64 1, !dbg !2093
  %21 = select i1 %19, ptr null, ptr %20, !dbg !2093
  store ptr %21, ptr @third_transform_next.p, align 8, !dbg !2094
  %22 = load i32, ptr @third_transform_next.at, align 4
  br label %23, !dbg !2095

23:                                               ; preds = %7, %12, %16, %1
  %24 = phi i32 [ %2, %1 ], [ %22, %16 ], [ %13, %12 ], [ -1, %7 ], !dbg !2096
    #dbg_value(i32 poison, !643, !DIExpression(), !2064)
    #dbg_value(i32 %24, !2062, !DIExpression(), !2063)
  %25 = icmp sgt i32 %24, -1, !dbg !2097
  %26 = icmp sge i32 %0, %24, !dbg !2098
  %27 = and i1 %25, %26, !dbg !2098
  %28 = zext i1 %27 to i32, !dbg !2099
  ret i32 %28, !dbg !2100
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ThirdTransformTaken(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !2101 {
    #dbg_value(i32 %0, !2103, !DIExpression(), !2106)
    #dbg_value(i32 %1, !2104, !DIExpression(), !2106)
    #dbg_value(i32 %2, !2105, !DIExpression(), !2106)
    #dbg_value(i32 1, !642, !DIExpression(), !2107)
  %4 = load i32, ptr @third_transform_next.at, align 4, !dbg !2109
    #dbg_value(i32 %4, !643, !DIExpression(), !2107)
  %5 = icmp eq i32 %4, -2, !dbg !2110
  br i1 %5, label %6, label %8, !dbg !2111

6:                                                ; preds = %3
  %7 = tail call ptr @getenv(ptr noundef nonnull @.str.76) #14, !dbg !2112
  store ptr %7, ptr @third_transform_next.p, align 8, !dbg !2113
  br label %10, !dbg !2114

8:                                                ; preds = %3
  %9 = load ptr, ptr @third_transform_next.p, align 8, !dbg !2115
  br label %10, !dbg !2115

10:                                               ; preds = %8, %6
  %11 = phi ptr [ %9, %8 ], [ %7, %6 ], !dbg !2115
  %12 = icmp eq ptr %11, null, !dbg !2116
  br i1 %12, label %13, label %14, !dbg !2117

13:                                               ; preds = %10
  store i32 -1, ptr @third_transform_next.at, align 4, !dbg !2118
  br label %28, !dbg !2119

14:                                               ; preds = %10
  %15 = load i8, ptr %11, align 1, !dbg !2120
  %16 = icmp eq i8 %15, 0, !dbg !2121
  br i1 %16, label %17, label %18, !dbg !2122

17:                                               ; preds = %14
  store i32 -1, ptr @third_transform_next.at, align 4, !dbg !2123
  br label %22, !dbg !2124

18:                                               ; preds = %14
  %19 = tail call i32 @atoi(ptr noundef nonnull %11) #14, !dbg !2125
  %20 = load ptr, ptr @third_transform_next.p, align 8, !dbg !2126
  store i32 %19, ptr @third_transform_next.at, align 4, !dbg !2127
  %21 = icmp eq ptr %20, null, !dbg !2128
  br i1 %21, label %28, label %22, !dbg !2129

22:                                               ; preds = %18, %17
  %23 = phi ptr [ %11, %17 ], [ %20, %18 ]
  %24 = tail call ptr @strchr(ptr noundef nonnull %23, i32 noundef 44) #14, !dbg !2130
  %25 = icmp eq ptr %24, null, !dbg !2131
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 1, !dbg !2132
  %27 = select i1 %25, ptr null, ptr %26, !dbg !2132
  store ptr %27, ptr @third_transform_next.p, align 8, !dbg !2133
  br label %28, !dbg !2134

28:                                               ; preds = %13, %18, %22
    #dbg_value(i32 poison, !643, !DIExpression(), !2107)
  %29 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2135
  %30 = load i32, ptr @gGsFrame, align 4, !dbg !2136
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %29, ptr noundef @.str.32, i32 noundef %0, i32 noundef %30, i32 noundef %1, i32 noundef %2) #16, !dbg !2137
  ret void, !dbg !2138
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ThirdDamagedDue(i32 noundef %0) local_unnamed_addr #1 !dbg !275 {
    #dbg_value(i32 %0, !279, !DIExpression(), !2139)
  %2 = load i32, ptr @Port_ThirdDamagedDue.at, align 4, !dbg !2140
  %3 = icmp eq i32 %2, -2, !dbg !2142
  br i1 %3, label %4, label %12, !dbg !2143

4:                                                ; preds = %1
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.33) #14, !dbg !2144
  %6 = icmp eq ptr %5, null, !dbg !2146
  br i1 %6, label %10, label %7, !dbg !2147

7:                                                ; preds = %4
  %8 = tail call ptr @getenv(ptr noundef nonnull @.str.33) #14, !dbg !2148
  %9 = tail call i32 @atoi(ptr noundef %8) #14, !dbg !2149
  br label %10, !dbg !2144

10:                                               ; preds = %4, %7
  %11 = phi i32 [ %9, %7 ], [ -1, %4 ], !dbg !2150
  store i32 %11, ptr @Port_ThirdDamagedDue.at, align 4, !dbg !2151
  br label %12, !dbg !2152

12:                                               ; preds = %10, %1
  %13 = phi i32 [ %11, %10 ], [ %2, %1 ], !dbg !2153
  %14 = icmp slt i32 %13, 0, !dbg !2155
  %15 = icmp slt i32 %0, %13
  %16 = or i1 %14, %15, !dbg !2156
  br i1 %16, label %20, label %17, !dbg !2156

17:                                               ; preds = %12
  store i32 -1, ptr @Port_ThirdDamagedDue.at, align 4, !dbg !2157
  %18 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2158
  %19 = load i32, ptr @gGsFrame, align 4, !dbg !2159
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef @.str.34, i32 noundef %0, i32 noundef %19) #16, !dbg !2160
  br label %20, !dbg !2161

20:                                               ; preds = %12, %17
  %21 = phi i32 [ 1, %17 ], [ 0, %12 ], !dbg !2139
  ret i32 %21, !dbg !2162
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_DemoHud() local_unnamed_addr #1 !dbg !292 {
  %1 = load i32, ptr @Port_DemoHud.on, align 4, !dbg !2163
  %2 = icmp slt i32 %1, 0, !dbg !2165
  br i1 %2, label %3, label %13, !dbg !2166

3:                                                ; preds = %0
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str.35) #14, !dbg !2167
  %5 = icmp eq ptr %4, null, !dbg !2169
  br i1 %5, label %11, label %6, !dbg !2170

6:                                                ; preds = %3
  %7 = tail call ptr @getenv(ptr noundef nonnull @.str.35) #14, !dbg !2171
  %8 = tail call i32 @atoi(ptr noundef %7) #14, !dbg !2172
  %9 = icmp ne i32 %8, 0, !dbg !2173
  %10 = zext i1 %9 to i32, !dbg !2174
  br label %11

11:                                               ; preds = %6, %3
  %12 = phi i32 [ 0, %3 ], [ %10, %6 ], !dbg !2175
  store i32 %12, ptr @Port_DemoHud.on, align 4, !dbg !2176
  br label %13, !dbg !2177

13:                                               ; preds = %11, %0
  %14 = phi i32 [ %12, %11 ], [ %1, %0 ], !dbg !2178
  ret i32 %14, !dbg !2179
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_HudTestRows() local_unnamed_addr #1 !dbg !297 {
  %1 = load i32, ptr @Port_HudTestRows.n, align 4, !dbg !2180
  %2 = icmp slt i32 %1, 0, !dbg !2182
  br i1 %2, label %3, label %14, !dbg !2183

3:                                                ; preds = %0
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str.36) #14, !dbg !2184
  %5 = icmp eq ptr %4, null, !dbg !2186
  br i1 %5, label %9, label %6, !dbg !2187

6:                                                ; preds = %3
  %7 = tail call ptr @getenv(ptr noundef nonnull @.str.36) #14, !dbg !2188
  %8 = tail call i32 @atoi(ptr noundef %7) #14, !dbg !2189
  br label %9, !dbg !2184

9:                                                ; preds = %3, %6
  %10 = phi i32 [ %8, %6 ], [ 1, %3 ], !dbg !2190
  %11 = add i32 %10, -9, !dbg !2191
  %12 = icmp ult i32 %11, -8, !dbg !2191
  %13 = select i1 %12, i32 1, i32 %10, !dbg !2191
  store i32 %13, ptr @Port_HudTestRows.n, align 4, !dbg !2193
  br label %14, !dbg !2191

14:                                               ; preds = %9, %0
  %15 = phi i32 [ %13, %9 ], [ %1, %0 ], !dbg !2194
  ret i32 %15, !dbg !2195
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ThirdAi() local_unnamed_addr #1 !dbg !2196 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str.37) #14, !dbg !2197
  %2 = icmp eq ptr %1, null, !dbg !2198
  br i1 %2, label %8, label %3, !dbg !2199

3:                                                ; preds = %0
  %4 = tail call ptr @getenv(ptr noundef nonnull @.str.37) #14, !dbg !2200
  %5 = tail call i32 @atoi(ptr noundef %4) #14, !dbg !2201
  %6 = icmp ne i32 %5, 0, !dbg !2202
  %7 = zext i1 %6 to i32, !dbg !2203
  br label %8

8:                                                ; preds = %3, %0
  %9 = phi i32 [ 1, %0 ], [ %7, %3 ], !dbg !2204
  ret i32 %9, !dbg !2205
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_IsWide() local_unnamed_addr #1 !dbg !2206 {
  %1 = tail call i32 @Port_AspectMilli() #16, !dbg !2207
  %2 = icmp sgt i32 %1, 1340, !dbg !2208
  %3 = zext i1 %2 to i32, !dbg !2209
  ret i32 %3, !dbg !2210
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Port_WideFactor() local_unnamed_addr #1 !dbg !2211 {
  %1 = tail call i32 @Port_AspectMilli() #16, !dbg !2214
  %2 = icmp slt i32 %1, 1341, !dbg !2216
  %3 = load i32, ptr @gPortMenuMode, align 4
  %4 = icmp ne i32 %3, 0
  %5 = select i1 %2, i1 true, i1 %4, !dbg !2217
  br i1 %5, label %11, label %6, !dbg !2217

6:                                                ; preds = %0
  %7 = tail call i32 @Port_AspectMilli() #16, !dbg !2218
  %8 = sitofp i32 %7 to float, !dbg !2219
  %9 = fmul float %8, 3.000000e+00, !dbg !2220
  %10 = fdiv float %9, 4.000000e+03, !dbg !2221
  br label %11, !dbg !2222

11:                                               ; preds = %0, %6
  %12 = phi float [ %10, %6 ], [ 1.000000e+00, %0 ], !dbg !2223
  ret float %12, !dbg !2224
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_Menus43() local_unnamed_addr #1 !dbg !2225 {
  %1 = load i32, ptr @sMenus43, align 4, !dbg !2226
  %2 = icmp slt i32 %1, 0, !dbg !2228
  br i1 %2, label %3, label %7, !dbg !2229

3:                                                ; preds = %0
  %4 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.38, i32 noundef 0) #14, !dbg !2230
  %5 = icmp ne i32 %4, 0, !dbg !2232
  %6 = zext i1 %5 to i32, !dbg !2233
  store i32 %6, ptr @sMenus43, align 4, !dbg !2234
  br label %7, !dbg !2235

7:                                                ; preds = %3, %0
  %8 = phi i32 [ %6, %3 ], [ %1, %0 ], !dbg !2236
  ret i32 %8, !dbg !2237
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_Menus43Set(i32 noundef %0) local_unnamed_addr #4 !dbg !2238 {
    #dbg_value(i32 %0, !2240, !DIExpression(), !2241)
  %2 = icmp ne i32 %0, 0, !dbg !2242
  %3 = zext i1 %2 to i32, !dbg !2243
  store i32 %3, ptr @sMenus43, align 4, !dbg !2244
  ret void, !dbg !2245
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_PageAspectMilli() local_unnamed_addr #1 !dbg !2246 {
  %1 = load i32, ptr @gPortMenuMode, align 4, !dbg !2247
  %2 = icmp eq i32 %1, 0, !dbg !2248
  br i1 %2, label %13, label %3, !dbg !2249

3:                                                ; preds = %0
  %4 = load i32, ptr @sMenus43, align 4, !dbg !2250
  %5 = icmp slt i32 %4, 0, !dbg !2252
  br i1 %5, label %6, label %10, !dbg !2253

6:                                                ; preds = %3
  %7 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.38, i32 noundef 0) #14, !dbg !2254
  %8 = icmp ne i32 %7, 0, !dbg !2255
  %9 = zext i1 %8 to i32, !dbg !2256
  store i32 %9, ptr @sMenus43, align 4, !dbg !2257
  br label %10, !dbg !2258

10:                                               ; preds = %3, %6
  %11 = phi i32 [ %9, %6 ], [ %4, %3 ], !dbg !2259
  %12 = icmp eq i32 %11, 0, !dbg !2260
  br i1 %12, label %13, label %15, !dbg !2261

13:                                               ; preds = %10, %0
  %14 = tail call i32 @Port_AspectMilli() #16, !dbg !2262
  br label %15, !dbg !2247

15:                                               ; preds = %10, %13
  %16 = phi i32 [ %14, %13 ], [ 1333, %10 ], !dbg !2263
  ret i32 %16, !dbg !2264
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ClashPairLog(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !306 {
    #dbg_value(ptr %0, !310, !DIExpression(), !2265)
    #dbg_value(i32 %1, !311, !DIExpression(), !2265)
    #dbg_value(i32 %2, !312, !DIExpression(), !2265)
    #dbg_value(i32 %3, !313, !DIExpression(), !2265)
    #dbg_value(i32 %4, !314, !DIExpression(), !2265)
    #dbg_value(i32 %5, !315, !DIExpression(), !2265)
  %7 = load i32, ptr @Port_ClashPairLog.on, align 4, !dbg !2266
  %8 = icmp slt i32 %7, 0, !dbg !2268
  br i1 %8, label %9, label %13, !dbg !2269

9:                                                ; preds = %6
  %10 = tail call ptr @getenv(ptr noundef nonnull @.str.39) #14, !dbg !2270
  %11 = icmp ne ptr %10, null, !dbg !2272
  %12 = zext i1 %11 to i32, !dbg !2273
  store i32 %12, ptr @Port_ClashPairLog.on, align 4, !dbg !2274
  br label %13, !dbg !2275

13:                                               ; preds = %9, %6
  %14 = phi i32 [ %12, %9 ], [ %7, %6 ], !dbg !2276
  %15 = icmp eq i32 %14, 0, !dbg !2278
  br i1 %15, label %22, label %16, !dbg !2279

16:                                               ; preds = %13
  %17 = icmp sgt i32 %5, -1, !dbg !2280
  %18 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2282
  %19 = load i32, ptr @gGsFrame, align 4, !dbg !2282
  br i1 %17, label %20, label %21, !dbg !2283

20:                                               ; preds = %16
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef @.str.40, i32 noundef %19, ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #16, !dbg !2284
  br label %22, !dbg !2286

21:                                               ; preds = %16
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %18, ptr noundef @.str.41, i32 noundef %19, ptr noundef %0, i32 noundef %1, i32 noundef %2) #16, !dbg !2287
  br label %22

22:                                               ; preds = %13, %21, %20
  ret void, !dbg !2289
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ForceClashDone() local_unnamed_addr #5 !dbg !2290 {
  %1 = load i32, ptr @sForceClashCalls, align 4, !dbg !2291
  store i32 %1, ptr @sForceClashNext, align 4, !dbg !2292
  ret void, !dbg !2293
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_ForceClash(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #1 !dbg !333 {
    #dbg_value(ptr %0, !338, !DIExpression(), !2294)
    #dbg_value(ptr %1, !339, !DIExpression(), !2294)
  %3 = load i32, ptr @Port_ForceClash.every, align 4, !dbg !2295
  %4 = icmp slt i32 %3, 0, !dbg !2296
  br i1 %4, label %5, label %16, !dbg !2297

5:                                                ; preds = %2
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str.42) #14, !dbg !2298
    #dbg_value(ptr %6, !340, !DIExpression(), !2299)
  store i32 0, ptr @Port_ForceClash.every, align 4, !dbg !2300
  %7 = icmp eq ptr %6, null, !dbg !2301
  br i1 %7, label %32, label %8, !dbg !2303

8:                                                ; preds = %5
  %9 = tail call i32 (ptr, ptr, ...) @sscanf(ptr noundef nonnull %6, ptr noundef @.str.43, ptr noundef nonnull @Port_ForceClash.every, ptr noundef nonnull @Port_ForceClash.fa, ptr noundef nonnull @Port_ForceClash.fb, ptr noundef nonnull @Port_ForceClash.kind) #16, !dbg !2304
  %10 = icmp slt i32 %9, 3, !dbg !2305
  br i1 %10, label %11, label %12, !dbg !2306

11:                                               ; preds = %8
  store i32 0, ptr @Port_ForceClash.every, align 4, !dbg !2307
  br label %32, !dbg !2309

12:                                               ; preds = %8
  %13 = load i32, ptr @Port_ForceClash.every, align 4, !dbg !2310
  %14 = icmp slt i32 %13, 0, !dbg !2312
  br i1 %14, label %15, label %16, !dbg !2313

15:                                               ; preds = %12
  store i32 0, ptr @Port_ForceClash.every, align 4, !dbg !2314
  br label %32, !dbg !2316

16:                                               ; preds = %12, %2
  %17 = phi i32 [ %3, %2 ], [ %13, %12 ], !dbg !2318
  %18 = icmp eq i32 %17, 0, !dbg !2319
  br i1 %18, label %32, label %19, !dbg !2320

19:                                               ; preds = %16
  %20 = load i32, ptr @sForceClashCalls, align 4, !dbg !2321
  %21 = add nsw i32 %20, 1, !dbg !2322
  store i32 %21, ptr @sForceClashCalls, align 4, !dbg !2323
  %22 = load i32, ptr @sForceClashNext, align 4, !dbg !2324
  %23 = add nsw i32 %22, %17, !dbg !2326
  %24 = icmp slt i32 %21, %23, !dbg !2327
  br i1 %24, label %32, label %25, !dbg !2328

25:                                               ; preds = %19
  %26 = load i32, ptr @Port_ForceClash.fa, align 4, !dbg !2329
  store i32 %26, ptr %0, align 4, !dbg !2330
  %27 = load i32, ptr @Port_ForceClash.fb, align 4, !dbg !2331
  store i32 %27, ptr %1, align 4, !dbg !2332
  %28 = load i32, ptr @Port_ForceClash.kind, align 4, !dbg !2333
  %29 = and i32 %28, -2, !dbg !2334
  %30 = icmp eq i32 %29, 2, !dbg !2334
  %31 = select i1 %30, i32 %28, i32 1, !dbg !2334
  br label %32, !dbg !2335

32:                                               ; preds = %5, %11, %15, %19, %16, %25
  %33 = phi i32 [ %31, %25 ], [ 0, %16 ], [ 0, %19 ], [ 0, %15 ], [ 0, %11 ], [ 0, %5 ], !dbg !2294
  ret i32 %33, !dbg !2336
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_CamLog(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !355 {
    #dbg_value(i32 %0, !359, !DIExpression(), !2337)
    #dbg_value(i32 %1, !360, !DIExpression(), !2337)
    #dbg_value(i32 %2, !361, !DIExpression(), !2337)
  %4 = shl nsw i32 %1, 1, !dbg !2338
  %5 = or disjoint i32 %4, 1, !dbg !2339
  %6 = icmp ne i32 %2, 0, !dbg !2340
  %7 = zext i1 %6 to i32, !dbg !2340
  %8 = add nsw i32 %5, %7, !dbg !2341
    #dbg_value(i32 %8, !362, !DIExpression(), !2337)
  %9 = load i32, ptr @Port_CamLog.on, align 4, !dbg !2342
  %10 = icmp slt i32 %9, 0, !dbg !2343
  br i1 %10, label %11, label %20, !dbg !2344

11:                                               ; preds = %3
  %12 = tail call ptr @getenv(ptr noundef nonnull @.str.44) #14, !dbg !2345
    #dbg_value(ptr %12, !363, !DIExpression(), !2346)
  %13 = icmp eq ptr %12, null, !dbg !2347
  br i1 %13, label %18, label %14, !dbg !2348

14:                                               ; preds = %11
  %15 = load i8, ptr %12, align 1, !dbg !2349
  %16 = icmp eq i8 %15, 49, !dbg !2350
  %17 = zext i1 %16 to i32, !dbg !2351
  br label %18

18:                                               ; preds = %14, %11
  %19 = phi i32 [ 0, %11 ], [ %17, %14 ], !dbg !2346
  store i32 %19, ptr @Port_CamLog.on, align 4, !dbg !2352
  br label %20, !dbg !2353

20:                                               ; preds = %18, %3
  %21 = phi i32 [ %19, %18 ], [ %9, %3 ], !dbg !2354
  %22 = icmp eq i32 %21, 0, !dbg !2356
  %23 = icmp ugt i32 %0, 15, !dbg !2357
  %24 = or i1 %23, %22, !dbg !2357
  br i1 %24, label %33, label %25, !dbg !2357

25:                                               ; preds = %20
  %26 = zext nneg i32 %0 to i64, !dbg !2358
  %27 = getelementptr inbounds nuw i32, ptr @Port_CamLog.last, i64 %26, !dbg !2358
  %28 = load i32, ptr %27, align 4, !dbg !2358
  %29 = icmp eq i32 %28, %8, !dbg !2359
  br i1 %29, label %33, label %30, !dbg !2360

30:                                               ; preds = %25
  store i32 %8, ptr %27, align 4, !dbg !2361
  %31 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2362
  %32 = select i1 %6, ptr @.str.46, ptr @.str.47, !dbg !2363
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %31, ptr noundef @.str.45, i32 noundef %0, i32 noundef %1, ptr noundef nonnull %32) #16, !dbg !2364
  br label %33, !dbg !2365

33:                                               ; preds = %20, %25, %30
  ret void, !dbg !2366
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_HoldLog(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !382 {
    #dbg_value(i32 %0, !384, !DIExpression(), !2367)
    #dbg_value(i32 %1, !385, !DIExpression(), !2367)
    #dbg_value(i32 %2, !386, !DIExpression(), !2367)
  %4 = mul nsw i32 %1, 3, !dbg !2368
  %5 = add nsw i32 %4, 1, !dbg !2369
  %6 = add nsw i32 %5, %2, !dbg !2370
    #dbg_value(i32 %6, !387, !DIExpression(), !2367)
  %7 = load i32, ptr @Port_HoldLog.on, align 4, !dbg !2371
  %8 = icmp slt i32 %7, 0, !dbg !2372
  br i1 %8, label %9, label %18, !dbg !2373

9:                                                ; preds = %3
  %10 = tail call ptr @getenv(ptr noundef nonnull @.str.44) #14, !dbg !2374
    #dbg_value(ptr %10, !388, !DIExpression(), !2375)
  %11 = icmp eq ptr %10, null, !dbg !2376
  br i1 %11, label %16, label %12, !dbg !2377

12:                                               ; preds = %9
  %13 = load i8, ptr %10, align 1, !dbg !2378
  %14 = icmp eq i8 %13, 49, !dbg !2379
  %15 = zext i1 %14 to i32, !dbg !2380
  br label %16

16:                                               ; preds = %12, %9
  %17 = phi i32 [ 0, %9 ], [ %15, %12 ], !dbg !2375
  store i32 %17, ptr @Port_HoldLog.on, align 4, !dbg !2381
  br label %18, !dbg !2382

18:                                               ; preds = %16, %3
  %19 = phi i32 [ %17, %16 ], [ %7, %3 ], !dbg !2383
  %20 = icmp eq i32 %19, 0, !dbg !2385
  %21 = icmp ugt i32 %0, 15, !dbg !2386
  %22 = or i1 %21, %20, !dbg !2386
  br i1 %22, label %33, label %23, !dbg !2386

23:                                               ; preds = %18
  %24 = load i32, ptr @Port_HoldLog.frames, align 4, !dbg !2387
  %25 = add nsw i32 %24, 1, !dbg !2388
  store i32 %25, ptr @Port_HoldLog.frames, align 4, !dbg !2389
  %26 = zext nneg i32 %0 to i64, !dbg !2390
  %27 = getelementptr inbounds nuw i32, ptr @Port_HoldLog.last, i64 %26, !dbg !2390
  %28 = load i32, ptr %27, align 4, !dbg !2390
  %29 = icmp eq i32 %28, %6, !dbg !2392
  br i1 %29, label %33, label %30, !dbg !2393

30:                                               ; preds = %23
  store i32 %6, ptr %27, align 4, !dbg !2394
  %31 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2395
  %32 = load i32, ptr @Port_HoldLog.frames, align 4, !dbg !2396
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %31, ptr noundef @.str.48, i32 noundef %0, i32 noundef %2, i32 noundef %1, i32 noundef %32) #16, !dbg !2397
  br label %33, !dbg !2398

33:                                               ; preds = %23, %18, %30
  ret void, !dbg !2399
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TargetTestFlick(i32 noundef %0) local_unnamed_addr #1 !dbg !402 {
    #dbg_value(i32 %0, !404, !DIExpression(), !2400)
  %2 = load i32, ptr @Port_TargetTestFlick.period, align 4, !dbg !2401
  %3 = icmp slt i32 %2, 0, !dbg !2402
  br i1 %3, label %4, label %11, !dbg !2403

4:                                                ; preds = %1
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.49) #14, !dbg !2404
    #dbg_value(ptr %5, !405, !DIExpression(), !2405)
  %6 = icmp eq ptr %5, null, !dbg !2406
  br i1 %6, label %9, label %7, !dbg !2407

7:                                                ; preds = %4
  %8 = tail call i32 @atoi(ptr noundef nonnull %5) #14, !dbg !2408
  br label %9, !dbg !2409

9:                                                ; preds = %4, %7
  %10 = phi i32 [ %8, %7 ], [ 0, %4 ], !dbg !2410
  store i32 %10, ptr @Port_TargetTestFlick.period, align 4, !dbg !2411
  br label %11, !dbg !2412

11:                                               ; preds = %9, %1
  %12 = phi i32 [ %10, %9 ], [ %2, %1 ]
  %13 = icmp slt i32 %0, 0, !dbg !2413
  %14 = icmp slt i32 %12, 1
  %15 = select i1 %13, i1 true, i1 %14, !dbg !2415
  br i1 %15, label %16, label %18, !dbg !2415

16:                                               ; preds = %11
  %17 = icmp sgt i32 %12, 0, !dbg !2416
  br label %25, !dbg !2418

18:                                               ; preds = %11
  %19 = icmp eq i32 %0, 0, !dbg !2419
  br i1 %19, label %20, label %25, !dbg !2421

20:                                               ; preds = %18
  %21 = load i32, ptr @Port_TargetTestFlick.frames, align 4, !dbg !2422
  %22 = add nsw i32 %21, 1, !dbg !2423
  store i32 %22, ptr @Port_TargetTestFlick.frames, align 4, !dbg !2424
  %23 = srem i32 %22, %12, !dbg !2425
  %24 = icmp eq i32 %23, 0, !dbg !2426
  br label %25, !dbg !2427

25:                                               ; preds = %18, %20, %16
  %26 = phi i1 [ %17, %16 ], [ %24, %20 ], [ false, %18 ]
  %27 = zext i1 %26 to i32, !dbg !2400
  ret i32 %27, !dbg !2428
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_CamFollowLog(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !414 {
    #dbg_value(i32 %0, !418, !DIExpression(), !2429)
    #dbg_value(i32 %1, !419, !DIExpression(), !2429)
    #dbg_value(i32 %2, !420, !DIExpression(), !2429)
    #dbg_value(i32 %3, !421, !DIExpression(), !2429)
  %5 = load i32, ptr @Port_CamFollowLog.on, align 4, !dbg !2430
  %6 = icmp slt i32 %5, 0, !dbg !2431
  br i1 %6, label %7, label %16, !dbg !2432

7:                                                ; preds = %4
  %8 = tail call ptr @getenv(ptr noundef nonnull @.str.44) #14, !dbg !2433
    #dbg_value(ptr %8, !422, !DIExpression(), !2434)
  %9 = icmp eq ptr %8, null, !dbg !2435
  br i1 %9, label %14, label %10, !dbg !2436

10:                                               ; preds = %7
  %11 = load i8, ptr %8, align 1, !dbg !2437
  %12 = icmp eq i8 %11, 49, !dbg !2438
  %13 = zext i1 %12 to i32, !dbg !2439
  br label %14

14:                                               ; preds = %10, %7
  %15 = phi i32 [ 0, %7 ], [ %13, %10 ], !dbg !2434
  store i32 %15, ptr @Port_CamFollowLog.on, align 4, !dbg !2440
  br label %16, !dbg !2441

16:                                               ; preds = %14, %4
  %17 = phi i32 [ %15, %14 ], [ %5, %4 ], !dbg !2442
  %18 = icmp eq i32 %17, 0, !dbg !2444
  br i1 %18, label %21, label %19, !dbg !2445

19:                                               ; preds = %16
  %20 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2446
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %20, ptr noundef @.str.50, i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #16, !dbg !2448
  br label %21, !dbg !2449

21:                                               ; preds = %19, %16
  ret void, !dbg !2450
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TargetLog(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #1 !dbg !432 {
    #dbg_value(i32 %0, !434, !DIExpression(), !2451)
    #dbg_value(i32 %1, !435, !DIExpression(), !2451)
    #dbg_value(i32 %2, !436, !DIExpression(), !2451)
    #dbg_value(i32 %3, !437, !DIExpression(), !2451)
  %5 = load i32, ptr @Port_TargetLog.on, align 4, !dbg !2452
  %6 = icmp slt i32 %5, 0, !dbg !2453
  br i1 %6, label %7, label %16, !dbg !2454

7:                                                ; preds = %4
  %8 = tail call ptr @getenv(ptr noundef nonnull @.str.44) #14, !dbg !2455
    #dbg_value(ptr %8, !438, !DIExpression(), !2456)
  %9 = icmp eq ptr %8, null, !dbg !2457
  br i1 %9, label %14, label %10, !dbg !2458

10:                                               ; preds = %7
  %11 = load i8, ptr %8, align 1, !dbg !2459
  %12 = icmp eq i8 %11, 49, !dbg !2460
  %13 = zext i1 %12 to i32, !dbg !2461
  br label %14

14:                                               ; preds = %10, %7
  %15 = phi i32 [ 0, %7 ], [ %13, %10 ], !dbg !2456
  store i32 %15, ptr @Port_TargetLog.on, align 4, !dbg !2462
  br label %16, !dbg !2463

16:                                               ; preds = %14, %4
  %17 = phi i32 [ %15, %14 ], [ %5, %4 ], !dbg !2464
  %18 = icmp eq i32 %17, 0, !dbg !2466
  br i1 %18, label %26, label %19, !dbg !2467

19:                                               ; preds = %16
  %20 = icmp eq i32 %3, 0, !dbg !2468
  %21 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2471
  br i1 %20, label %25, label %22, !dbg !2472

22:                                               ; preds = %19
  %23 = add nsw i32 %2, -28672, !dbg !2473
  %24 = sdiv i32 %23, 16, !dbg !2475
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %21, ptr noundef @.str.51, i32 noundef %0, i32 noundef %1, i32 noundef %24) #16, !dbg !2476
  br label %26, !dbg !2477

25:                                               ; preds = %19
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %21, ptr noundef @.str.52, i32 noundef %0, i32 noundef %1) #16, !dbg !2478
  br label %26

26:                                               ; preds = %22, %25, %16
  ret void, !dbg !2480
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SpectateLog(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !453 {
    #dbg_value(i32 %0, !455, !DIExpression(), !2481)
    #dbg_value(i32 %1, !456, !DIExpression(), !2481)
    #dbg_value(i32 %2, !457, !DIExpression(), !2481)
  %4 = load i32, ptr @Port_SpectateLog.on, align 4, !dbg !2482
  %5 = icmp slt i32 %4, 0, !dbg !2484
  br i1 %5, label %6, label %10, !dbg !2485

6:                                                ; preds = %3
  %7 = tail call ptr @getenv(ptr noundef nonnull @.str.53) #14, !dbg !2486
  %8 = icmp ne ptr %7, null, !dbg !2488
  %9 = zext i1 %8 to i32, !dbg !2489
  store i32 %9, ptr @Port_SpectateLog.on, align 4, !dbg !2490
  br label %10, !dbg !2491

10:                                               ; preds = %6, %3
  %11 = phi i32 [ %9, %6 ], [ %4, %3 ], !dbg !2492
  %12 = icmp eq i32 %11, 0, !dbg !2494
  br i1 %12, label %20, label %13, !dbg !2495

13:                                               ; preds = %10
  %14 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2496
  %15 = add nsw i32 %0, 1, !dbg !2498
  %16 = icmp eq i32 %2, 0, !dbg !2499
  %17 = icmp eq i32 %2, 1, !dbg !2500
  %18 = select i1 %17, ptr @.str.56, ptr @.str.57, !dbg !2500
  %19 = select i1 %16, ptr @.str.55, ptr %18, !dbg !2500
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %14, ptr noundef @.str.54, i32 noundef %15, i32 noundef %1, ptr noundef nonnull %19) #16, !dbg !2501
  br label %20, !dbg !2502

20:                                               ; preds = %13, %10
  ret void, !dbg !2503
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_BeamLog(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !476 {
    #dbg_value(i32 %0, !478, !DIExpression(), !2504)
    #dbg_value(i32 %1, !479, !DIExpression(), !2504)
    #dbg_value(i32 %2, !480, !DIExpression(), !2504)
  %4 = load i32, ptr @Port_BeamLog.on, align 4, !dbg !2505
  %5 = icmp slt i32 %4, 0, !dbg !2507
  br i1 %5, label %6, label %10, !dbg !2508

6:                                                ; preds = %3
  %7 = tail call ptr @getenv(ptr noundef nonnull @.str.58) #14, !dbg !2509
  %8 = icmp ne ptr %7, null, !dbg !2511
  %9 = zext i1 %8 to i32, !dbg !2512
  store i32 %9, ptr @Port_BeamLog.on, align 4, !dbg !2513
  br label %10, !dbg !2514

10:                                               ; preds = %6, %3
  %11 = phi i32 [ %9, %6 ], [ %4, %3 ], !dbg !2515
  %12 = icmp eq i32 %11, 0, !dbg !2517
  br i1 %12, label %15, label %13, !dbg !2518

13:                                               ; preds = %10
  %14 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2519
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %14, ptr noundef @.str.59, i32 noundef %0, i32 noundef %1, i32 noundef %2) #16, !dbg !2521
  br label %15, !dbg !2522

15:                                               ; preds = %13, %10
  ret void, !dbg !2523
}

; Function Attrs: noimplicitfloat noreturn nounwind uwtable
define dso_local void @Port_DmaOverflow(i32 noundef %0, i32 noundef %1) local_unnamed_addr #9 !dbg !2524 {
    #dbg_value(i32 %0, !2528, !DIExpression(), !2530)
    #dbg_value(i32 %1, !2529, !DIExpression(), !2530)
  %3 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2531
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %3, ptr noundef @.str.60, i32 noundef %0, i32 noundef %1) #16, !dbg !2532
  tail call void @abort() #17, !dbg !2533
  unreachable, !dbg !2533
}

; Function Attrs: noimplicitfloat noreturn
declare dso_local void @abort() local_unnamed_addr #10

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_B1Log(i32 noundef %0) local_unnamed_addr #1 !dbg !492 {
    #dbg_value(i32 %0, !494, !DIExpression(), !2534)
  %2 = load i32, ptr @Port_B1Log.on, align 4, !dbg !2535
  %3 = icmp slt i32 %2, 0, !dbg !2537
  br i1 %3, label %4, label %8, !dbg !2538

4:                                                ; preds = %1
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.61) #14, !dbg !2539
  %6 = icmp ne ptr %5, null, !dbg !2541
  %7 = zext i1 %6 to i32, !dbg !2542
  store i32 %7, ptr @Port_B1Log.on, align 4, !dbg !2543
  br label %8, !dbg !2544

8:                                                ; preds = %4, %1
  %9 = phi i32 [ %7, %4 ], [ %2, %1 ], !dbg !2545
  %10 = icmp eq i32 %9, 0, !dbg !2547
  %11 = icmp ugt i32 %0, 15, !dbg !2548
  %12 = or i1 %11, %10, !dbg !2548
  br i1 %12, label %23, label %13, !dbg !2548

13:                                               ; preds = %8
  %14 = zext nneg i32 %0 to i64, !dbg !2549
  %15 = getelementptr inbounds nuw i32, ptr @Port_B1Log.n, i64 %14, !dbg !2549
  %16 = load i32, ptr %15, align 4, !dbg !2551
  %17 = add i32 %16, 1, !dbg !2552
  store i32 %17, ptr %15, align 4, !dbg !2553
  %18 = urem i32 %16, 300, !dbg !2554
  %19 = icmp eq i32 %18, 0, !dbg !2555
  br i1 %19, label %20, label %23, !dbg !2556

20:                                               ; preds = %13
  %21 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2557
  %22 = load i32, ptr %15, align 4, !dbg !2559
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %21, ptr noundef @.str.62, i32 noundef %0, i32 noundef %22) #16, !dbg !2560
  br label %23, !dbg !2561

23:                                               ; preds = %8, %20, %13
  ret void, !dbg !2562
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_FreezeCount(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !504 {
    #dbg_value(i32 %0, !508, !DIExpression(), !2563)
    #dbg_value(i32 %1, !509, !DIExpression(), !2563)
  %3 = load i32, ptr @Port_FreezeCount.on, align 4, !dbg !2564
  %4 = icmp slt i32 %3, 0, !dbg !2566
  br i1 %4, label %5, label %9, !dbg !2567

5:                                                ; preds = %2
  %6 = tail call ptr @getenv(ptr noundef nonnull @.str.63) #14, !dbg !2568
  %7 = icmp ne ptr %6, null, !dbg !2570
  %8 = zext i1 %7 to i32, !dbg !2571
  store i32 %8, ptr @Port_FreezeCount.on, align 4, !dbg !2572
  br label %9, !dbg !2573

9:                                                ; preds = %5, %2
  %10 = phi i32 [ %8, %5 ], [ %3, %2 ], !dbg !2574
  %11 = icmp eq i32 %10, 0, !dbg !2576
  br i1 %11, label %19, label %12, !dbg !2577

12:                                               ; preds = %9
  %13 = load i32, ptr @Port_FreezeCount.frame, align 4, !dbg !2578
  %14 = add nsw i32 %13, 1, !dbg !2579
  store i32 %14, ptr @Port_FreezeCount.frame, align 4, !dbg !2580
  %15 = icmp sgt i32 %0, 2, !dbg !2581
  br i1 %15, label %16, label %19, !dbg !2583

16:                                               ; preds = %12
  %17 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2584
  %18 = load i32, ptr @Port_FreezeCount.frame, align 4, !dbg !2586
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %17, ptr noundef @.str.64, i32 noundef %0, i32 noundef %1, i32 noundef %18) #16, !dbg !2587
  br label %19, !dbg !2588

19:                                               ; preds = %9, %16, %12
  ret void, !dbg !2589
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_FreezeLog(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !518 {
    #dbg_value(i32 %0, !522, !DIExpression(), !2590)
    #dbg_value(i32 %1, !523, !DIExpression(), !2590)
    #dbg_value(i32 %2, !524, !DIExpression(), !2590)
    #dbg_value(i32 %3, !525, !DIExpression(), !2590)
    #dbg_value(i32 %4, !526, !DIExpression(), !2590)
  %6 = load i32, ptr @Port_FreezeLog.on, align 4, !dbg !2591
  %7 = icmp slt i32 %6, 0, !dbg !2593
  br i1 %7, label %8, label %12, !dbg !2594

8:                                                ; preds = %5
  %9 = tail call ptr @getenv(ptr noundef nonnull @.str.65) #14, !dbg !2595
  %10 = icmp ne ptr %9, null, !dbg !2597
  %11 = zext i1 %10 to i32, !dbg !2598
  store i32 %11, ptr @Port_FreezeLog.on, align 4, !dbg !2599
  br label %12, !dbg !2600

12:                                               ; preds = %8, %5
  %13 = phi i32 [ %11, %8 ], [ %6, %5 ], !dbg !2601
  %14 = icmp eq i32 %13, 0, !dbg !2603
  br i1 %14, label %29, label %15, !dbg !2604

15:                                               ; preds = %12
  %16 = icmp eq i32 %0, 0, !dbg !2605
  %17 = load i32, ptr @Port_FreezeLog.calls, align 4, !dbg !2607
  br i1 %16, label %18, label %20, !dbg !2609

18:                                               ; preds = %15
  %19 = add nsw i32 %17, 1, !dbg !2610
  store i32 %19, ptr @Port_FreezeLog.calls, align 4, !dbg !2612
  br label %20, !dbg !2613

20:                                               ; preds = %18, %15
  %21 = phi i32 [ %19, %18 ], [ %17, %15 ], !dbg !2607
  %22 = srem i32 %21, 120, !dbg !2614
  %23 = icmp eq i32 %22, 0, !dbg !2615
  br i1 %23, label %24, label %29, !dbg !2616

24:                                               ; preds = %20
  %25 = tail call ptr @__acrt_iob_func(i32 noundef 2) #14, !dbg !2617
  %26 = load i32, ptr @Port_FreezeLog.calls, align 4, !dbg !2619
  %27 = icmp eq i32 %3, 0, !dbg !2620
  %28 = select i1 %27, ptr @.str.68, ptr @.str.67, !dbg !2620
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %25, ptr noundef @.str.66, i32 noundef %26, i32 noundef %0, i32 noundef %4, i32 noundef %1, i32 noundef %2, ptr noundef nonnull %28) #16, !dbg !2621
  br label %29, !dbg !2622

29:                                               ; preds = %12, %24, %20
  ret void, !dbg !2623
}

; Function Attrs: noimplicitfloat
declare !dbg !2624 dso_local i32 @clock_gettime(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #11

; Function Attrs: noimplicitfloat nounwind
declare !dbg !2630 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #11

; Function Attrs: noimplicitfloat
declare !dbg !2636 dllimport i32 @timeBeginPeriod(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2642 dllimport void @Sleep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2646 dso_local void @PortInput_Fresh() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2647 dso_local void @Port_StateTouch(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2650 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2653 dso_local i32 @Port_PadRead(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2654 dso_local i32 @__mingw_vsscanf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #13

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #13

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { noimplicitfloat noreturn nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { noimplicitfloat noreturn "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #12 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #13 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #14 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #15 = { nounwind }
attributes #16 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #17 = { nobuiltin noimplicitfloat noreturn nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!655, !656, !657, !658, !659, !660, !661}
!llvm.ident = !{!662}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sStoreBp", scope: !2, file: !21, line: 48, type: !18, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !40, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/src/plat_stub.c", directory: "/src")
!4 = !{!5, !8, !11, !12, !13, !10, !16, !17, !18, !7, !19, !33, !34, !36, !37}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !6, line: 40, baseType: !7)
!6 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!7 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 40, baseType: !10)
!9 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !6, line: 80, baseType: !7)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !9, line: 36, baseType: !15)
!15 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!18 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "PortHeapBlock", file: !21, line: 561, baseType: !22)
!21 = !DIFile(filename: "port/src/plat_stub.c", directory: "/src")
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !21, line: 561, size: 256, elements: !23)
!23 = !{!24, !25, !27, !28, !29, !30, !31, !32}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !22, file: !21, line: 561, baseType: !8, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !22, file: !21, line: 561, baseType: !26, size: 32, offset: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !9, line: 39, baseType: !18)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "fromTail", scope: !22, file: !21, line: 561, baseType: !26, size: 32, offset: 64)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !22, file: !21, line: 561, baseType: !8, size: 32, offset: 96)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !22, file: !21, line: 561, baseType: !26, size: 32, offset: 128)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !22, file: !21, line: 561, baseType: !8, size: 32, offset: 160)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !22, file: !21, line: 561, baseType: !26, size: 32, offset: 192)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !22, file: !21, line: 561, baseType: !26, size: 32, offset: 224)
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!35 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!36 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "DWORD", file: !38, line: 141, baseType: !39)
!38 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/minwindef.h", directory: "")
!39 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!40 = !{!41, !43, !45, !47, !52, !60, !62, !67, !72, !77, !79, !84, !89, !105, !107, !109, !111, !116, !121, !136, !138, !140, !145, !147, !152, !154, !159, !161, !163, !184, !186, !188, !190, !193, !195, !198, !200, !209, !211, !216, !221, !226, !231, !236, !241, !243, !252, !254, !259, !264, !266, !268, !273, !280, !285, !290, !293, !295, !298, !300, !302, !304, !316, !321, !326, !331, !343, !345, !347, !349, !351, !353, !366, !369, !371, !373, !378, !380, !391, !393, !395, !400, !408, !410, !412, !425, !430, !441, !446, !451, !458, !460, !465, !467, !472, !474, !481, !483, !485, !490, !495, !498, !500, !502, !510, !512, !514, !516, !527, !529, !531, !536, !541, !543, !0, !546, !548, !550, !552, !554, !556, !558, !560, !562, !564, !566, !568, !587, !589, !594, !596, !598, !600, !602, !604, !606, !608, !610, !615, !617, !619, !621, !630, !632, !634, !636, !638, !644, !646, !648}
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(name: "gPortSleptNs", scope: !2, file: !21, line: 70, type: !7, isLocal: false, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "gPortPaceShiftNs", scope: !2, file: !21, line: 84, type: !10, isLocal: false, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "gPortLiveBlanks", scope: !2, file: !21, line: 86, type: !10, isLocal: false, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !21, line: 116, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 88, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 11)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "on", scope: !54, file: !21, line: 135, type: !18, isLocal: true, isDefinition: true)
!54 = distinct !DISubprogram(name: "Port_LagMark", scope: !21, file: !21, line: 134, type: !55, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !57, keyInstructions: true)
!55 = !DISubroutineType(types: !56)
!56 = !{null, !18}
!57 = !{!58, !59}
!58 = !DILocalVariable(name: "what", arg: 1, scope: !54, file: !21, line: 134, type: !18)
!59 = !DILocalVariable(name: "t", scope: !54, file: !21, line: 137, type: !7)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "first", scope: !54, file: !21, line: 136, type: !7, isLocal: true, isDefinition: true)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !21, line: 139, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 96, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 12)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !21, line: 150, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 112, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 14)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !21, line: 245, type: !74, isLocal: true, isDefinition: true)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 120, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 15)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !21, line: 245, type: !49, isLocal: true, isDefinition: true)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(scope: null, file: !21, line: 297, type: !81, isLocal: true, isDefinition: true)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 80, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 10)
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(scope: null, file: !21, line: 297, type: !86, isLocal: true, isDefinition: true)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 104, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 13)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(name: "enabled", scope: !91, file: !21, line: 325, type: !18, isLocal: true, isDefinition: true)
!91 = distinct !DISubprogram(name: "Port_VBlank", scope: !21, file: !21, line: 271, type: !92, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !94, keyInstructions: true)
!92 = !DISubroutineType(types: !93)
!93 = !{null}
!94 = !{!95, !97, !98, !100, !104}
!95 = !DILocalVariable(name: "warp", scope: !96, file: !21, line: 286, type: !18)
!96 = distinct !DILexicalBlock(scope: !91, file: !21, line: 283, column: 5)
!97 = !DILocalVariable(name: "again", scope: !96, file: !21, line: 288, type: !18)
!98 = !DILocalVariable(name: "timed", scope: !99, file: !21, line: 297, type: !18)
!99 = distinct !DILexicalBlock(scope: !96, file: !21, line: 292, column: 9)
!100 = !DILocalVariable(name: "start", scope: !101, file: !21, line: 326, type: !103)
!101 = distinct !DILexicalBlock(scope: !102, file: !21, line: 325, column: 9)
!102 = distinct !DILexicalBlock(scope: !91, file: !21, line: 323, column: 5)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !9, line: 42, baseType: !7)
!104 = !DILocalVariable(name: "elapsed", scope: !101, file: !21, line: 326, type: !103)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(name: "samples", scope: !91, file: !21, line: 325, type: !10, isLocal: true, isDefinition: true)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(name: "total", scope: !91, file: !21, line: 325, type: !103, isLocal: true, isDefinition: true)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(name: "peak", scope: !91, file: !21, line: 325, type: !103, isLocal: true, isDefinition: true)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !21, line: 327, type: !113, isLocal: true, isDefinition: true)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 128, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 16)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !21, line: 331, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 592, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 74)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(name: "table", scope: !91, file: !21, line: 336, type: !123, isLocal: true, isDefinition: true)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !124, size: 64)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !125, line: 34, baseType: !126)
!125 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!126 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !125, line: 24, size: 384, align: 64, elements: !127)
!127 = !{!128, !129, !130, !131, !132, !133, !134, !135}
!128 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !126, file: !125, line: 25, baseType: !34, size: 64)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !126, file: !125, line: 26, baseType: !18, size: 32, offset: 64)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !126, file: !125, line: 27, baseType: !34, size: 64, offset: 128)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !126, file: !125, line: 28, baseType: !18, size: 32, offset: 192)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !126, file: !125, line: 29, baseType: !18, size: 32, offset: 224)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !126, file: !125, line: 30, baseType: !18, size: 32, offset: 256)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !126, file: !125, line: 31, baseType: !18, size: 32, offset: 288)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !126, file: !125, line: 32, baseType: !34, size: 64, offset: 320)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(name: "tried", scope: !91, file: !21, line: 337, type: !18, isLocal: true, isDefinition: true)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(scope: null, file: !21, line: 340, type: !69, isLocal: true, isDefinition: true)
!140 = !DIGlobalVariableExpression(var: !141, expr: !DIExpression())
!141 = distinct !DIGlobalVariable(scope: null, file: !21, line: 340, type: !142, isLocal: true, isDefinition: true)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 24, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 3)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !21, line: 505, type: !86, isLocal: true, isDefinition: true)
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !21, line: 506, type: !149, isLocal: true, isDefinition: true)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 72, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 9)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !21, line: 508, type: !49, isLocal: true, isDefinition: true)
!154 = !DIGlobalVariableExpression(var: !155, expr: !DIExpression())
!155 = distinct !DIGlobalVariable(scope: null, file: !21, line: 508, type: !156, isLocal: true, isDefinition: true)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 48, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 6)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(scope: null, file: !21, line: 512, type: !49, isLocal: true, isDefinition: true)
!161 = !DIGlobalVariableExpression(var: !162, expr: !DIExpression())
!162 = distinct !DIGlobalVariable(scope: null, file: !21, line: 512, type: !156, isLocal: true, isDefinition: true)
!163 = !DIGlobalVariableExpression(var: !164, expr: !DIExpression())
!164 = distinct !DIGlobalVariable(name: "at", scope: !165, file: !21, line: 521, type: !18, isLocal: true, isDefinition: true)
!165 = distinct !DISubprogram(name: "Port_AspectMilli", scope: !21, file: !21, line: 502, type: !166, scopeLine: 502, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !168, keyInstructions: true)
!166 = !DISubroutineType(types: !167)
!167 = !{!18}
!168 = !{!169, !172, !173, !174, !175, !179, !180, !181}
!169 = !DILocalVariable(name: "a", scope: !170, file: !21, line: 504, type: !18)
!170 = distinct !DILexicalBlock(scope: !171, file: !21, line: 503, column: 27)
!171 = distinct !DILexicalBlock(scope: !165, file: !21, line: 503, column: 9)
!172 = !DILocalVariable(name: "b", scope: !170, file: !21, line: 504, type: !18)
!173 = !DILocalVariable(name: "w", scope: !170, file: !21, line: 504, type: !18)
!174 = !DILocalVariable(name: "h", scope: !170, file: !21, line: 504, type: !18)
!175 = !DILocalVariable(name: "f", scope: !176, file: !21, line: 524, type: !18)
!176 = distinct !DILexicalBlock(scope: !177, file: !21, line: 523, column: 23)
!177 = distinct !DILexicalBlock(scope: !178, file: !21, line: 523, column: 13)
!178 = distinct !DILexicalBlock(scope: !165, file: !21, line: 518, column: 5)
!179 = !DILocalVariable(name: "w", scope: !176, file: !21, line: 524, type: !18)
!180 = !DILocalVariable(name: "h", scope: !176, file: !21, line: 524, type: !18)
!181 = !DILocalVariable(name: "e", scope: !176, file: !21, line: 525, type: !182)
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 64)
!183 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !35)
!184 = !DIGlobalVariableExpression(var: !185, expr: !DIExpression())
!185 = distinct !DIGlobalVariable(name: "to", scope: !165, file: !21, line: 521, type: !18, isLocal: true, isDefinition: true)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !21, line: 525, type: !69, isLocal: true, isDefinition: true)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !21, line: 527, type: !149, isLocal: true, isDefinition: true)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(name: "id", scope: !192, file: !21, line: 544, type: !18, isLocal: true, isDefinition: true)
!192 = distinct !DISubprogram(name: "Port_ThirdChara", scope: !21, file: !21, line: 543, type: !166, scopeLine: 543, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(scope: null, file: !21, line: 546, type: !81, isLocal: true, isDefinition: true)
!195 = !DIGlobalVariableExpression(var: !196, expr: !DIExpression())
!196 = distinct !DIGlobalVariable(name: "gPortExtraSlot", scope: !2, file: !21, line: 556, type: !197, isLocal: false, isDefinition: true)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 448, elements: !70)
!198 = !DIGlobalVariableExpression(var: !199, expr: !DIExpression())
!199 = distinct !DIGlobalVariable(name: "gPortExtraObj", scope: !2, file: !21, line: 556, type: !197, isLocal: false, isDefinition: true)
!200 = !DIGlobalVariableExpression(var: !201, expr: !DIExpression())
!201 = distinct !DIGlobalVariable(name: "count", scope: !202, file: !21, line: 564, type: !18, isLocal: true, isDefinition: true)
!202 = distinct !DISubprogram(name: "Port_Dbg2", scope: !21, file: !21, line: 563, type: !203, scopeLine: 563, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !205, keyInstructions: true)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !182, !18, !18}
!205 = !{!206, !207, !208}
!206 = !DILocalVariable(name: "what", arg: 1, scope: !202, file: !21, line: 563, type: !182)
!207 = !DILocalVariable(name: "a", arg: 2, scope: !202, file: !21, line: 563, type: !18)
!208 = !DILocalVariable(name: "b", arg: 3, scope: !202, file: !21, line: 563, type: !18)
!209 = !DIGlobalVariableExpression(var: !210, expr: !DIExpression())
!210 = distinct !DIGlobalVariable(scope: null, file: !21, line: 565, type: !64, isLocal: true, isDefinition: true)
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(scope: null, file: !21, line: 566, type: !213, isLocal: true, isDefinition: true)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 160, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 20)
!216 = !DIGlobalVariableExpression(var: !217, expr: !DIExpression())
!217 = distinct !DIGlobalVariable(scope: null, file: !21, line: 570, type: !218, isLocal: true, isDefinition: true)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 280, elements: !219)
!219 = !{!220}
!220 = !DISubrange(count: 35)
!221 = !DIGlobalVariableExpression(var: !222, expr: !DIExpression())
!222 = distinct !DIGlobalVariable(scope: null, file: !21, line: 573, type: !223, isLocal: true, isDefinition: true)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 232, elements: !224)
!224 = !{!225}
!225 = !DISubrange(count: 29)
!226 = !DIGlobalVariableExpression(var: !227, expr: !DIExpression())
!227 = distinct !DIGlobalVariable(scope: null, file: !21, line: 579, type: !228, isLocal: true, isDefinition: true)
!228 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 432, elements: !229)
!229 = !{!230}
!230 = !DISubrange(count: 54)
!231 = !DIGlobalVariableExpression(var: !232, expr: !DIExpression())
!232 = distinct !DIGlobalVariable(scope: null, file: !21, line: 584, type: !233, isLocal: true, isDefinition: true)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 520, elements: !234)
!234 = !{!235}
!235 = !DISubrange(count: 65)
!236 = !DIGlobalVariableExpression(var: !237, expr: !DIExpression())
!237 = distinct !DIGlobalVariable(scope: null, file: !21, line: 584, type: !238, isLocal: true, isDefinition: true)
!238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 168, elements: !239)
!239 = !{!240}
!240 = !DISubrange(count: 21)
!241 = !DIGlobalVariableExpression(var: !242, expr: !DIExpression())
!242 = distinct !DIGlobalVariable(scope: null, file: !21, line: 584, type: !223, isLocal: true, isDefinition: true)
!243 = !DIGlobalVariableExpression(var: !244, expr: !DIExpression())
!244 = distinct !DIGlobalVariable(name: "on", scope: !245, file: !21, line: 587, type: !18, isLocal: true, isDefinition: true)
!245 = distinct !DISubprogram(name: "Port_HeapCheck", scope: !21, file: !21, line: 586, type: !246, scopeLine: 586, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !248, keyInstructions: true)
!246 = !DISubroutineType(types: !247)
!247 = !{!18, !182}
!248 = !{!249, !250, !251}
!249 = !DILocalVariable(name: "where", arg: 1, scope: !245, file: !21, line: 586, type: !182)
!250 = !DILocalVariable(name: "b", scope: !245, file: !21, line: 588, type: !19)
!251 = !DILocalVariable(name: "prev", scope: !245, file: !21, line: 588, type: !19)
!252 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression())
!253 = distinct !DIGlobalVariable(name: "said", scope: !245, file: !21, line: 587, type: !18, isLocal: true, isDefinition: true)
!254 = !DIGlobalVariableExpression(var: !255, expr: !DIExpression())
!255 = distinct !DIGlobalVariable(scope: null, file: !21, line: 598, type: !256, isLocal: true, isDefinition: true)
!256 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 456, elements: !257)
!257 = !{!258}
!258 = !DISubrange(count: 57)
!259 = !DIGlobalVariableExpression(var: !260, expr: !DIExpression())
!260 = distinct !DIGlobalVariable(scope: null, file: !21, line: 600, type: !261, isLocal: true, isDefinition: true)
!261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 536, elements: !262)
!262 = !{!263}
!263 = !DISubrange(count: 67)
!264 = !DIGlobalVariableExpression(var: !265, expr: !DIExpression())
!265 = distinct !DIGlobalVariable(scope: null, file: !21, line: 602, type: !69, isLocal: true, isDefinition: true)
!266 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression())
!267 = distinct !DIGlobalVariable(scope: null, file: !21, line: 607, type: !64, isLocal: true, isDefinition: true)
!268 = !DIGlobalVariableExpression(var: !269, expr: !DIExpression())
!269 = distinct !DIGlobalVariable(scope: null, file: !21, line: 662, type: !270, isLocal: true, isDefinition: true)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 864, elements: !271)
!271 = !{!272}
!272 = !DISubrange(count: 108)
!273 = !DIGlobalVariableExpression(var: !274, expr: !DIExpression())
!274 = distinct !DIGlobalVariable(name: "at", scope: !275, file: !21, line: 666, type: !18, isLocal: true, isDefinition: true)
!275 = distinct !DISubprogram(name: "Port_ThirdDamagedDue", scope: !21, file: !21, line: 665, type: !276, scopeLine: 665, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !278, keyInstructions: true)
!276 = !DISubroutineType(types: !277)
!277 = !{!18, !18}
!278 = !{!279}
!279 = !DILocalVariable(name: "frame", arg: 1, scope: !275, file: !21, line: 665, type: !18)
!280 = !DIGlobalVariableExpression(var: !281, expr: !DIExpression())
!281 = distinct !DIGlobalVariable(scope: null, file: !21, line: 668, type: !282, isLocal: true, isDefinition: true)
!282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 144, elements: !283)
!283 = !{!284}
!284 = !DISubrange(count: 18)
!285 = !DIGlobalVariableExpression(var: !286, expr: !DIExpression())
!286 = distinct !DIGlobalVariable(scope: null, file: !21, line: 671, type: !287, isLocal: true, isDefinition: true)
!287 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 744, elements: !288)
!288 = !{!289}
!289 = !DISubrange(count: 93)
!290 = !DIGlobalVariableExpression(var: !291, expr: !DIExpression())
!291 = distinct !DIGlobalVariable(name: "on", scope: !292, file: !21, line: 676, type: !18, isLocal: true, isDefinition: true)
!292 = distinct !DISubprogram(name: "Port_DemoHud", scope: !21, file: !21, line: 675, type: !166, scopeLine: 675, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!293 = !DIGlobalVariableExpression(var: !294, expr: !DIExpression())
!294 = distinct !DIGlobalVariable(scope: null, file: !21, line: 677, type: !86, isLocal: true, isDefinition: true)
!295 = !DIGlobalVariableExpression(var: !296, expr: !DIExpression())
!296 = distinct !DIGlobalVariable(name: "n", scope: !297, file: !21, line: 683, type: !18, isLocal: true, isDefinition: true)
!297 = distinct !DISubprogram(name: "Port_HudTestRows", scope: !21, file: !21, line: 682, type: !166, scopeLine: 682, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!298 = !DIGlobalVariableExpression(var: !299, expr: !DIExpression())
!299 = distinct !DIGlobalVariable(scope: null, file: !21, line: 685, type: !86, isLocal: true, isDefinition: true)
!300 = !DIGlobalVariableExpression(var: !301, expr: !DIExpression())
!301 = distinct !DIGlobalVariable(scope: null, file: !21, line: 691, type: !86, isLocal: true, isDefinition: true)
!302 = !DIGlobalVariableExpression(var: !303, expr: !DIExpression())
!303 = distinct !DIGlobalVariable(scope: null, file: !21, line: 710, type: !149, isLocal: true, isDefinition: true)
!304 = !DIGlobalVariableExpression(var: !305, expr: !DIExpression())
!305 = distinct !DIGlobalVariable(name: "on", scope: !306, file: !21, line: 732, type: !18, isLocal: true, isDefinition: true)
!306 = distinct !DISubprogram(name: "Port_ClashPairLog", scope: !21, file: !21, line: 730, type: !307, scopeLine: 730, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !309, keyInstructions: true)
!307 = !DISubroutineType(types: !308)
!308 = !{null, !182, !18, !18, !18, !18, !18}
!309 = !{!310, !311, !312, !313, !314, !315}
!310 = !DILocalVariable(name: "what", arg: 1, scope: !306, file: !21, line: 730, type: !182)
!311 = !DILocalVariable(name: "a", arg: 2, scope: !306, file: !21, line: 730, type: !18)
!312 = !DILocalVariable(name: "b", arg: 3, scope: !306, file: !21, line: 730, type: !18)
!313 = !DILocalVariable(name: "countA", arg: 4, scope: !306, file: !21, line: 730, type: !18)
!314 = !DILocalVariable(name: "countB", arg: 5, scope: !306, file: !21, line: 730, type: !18)
!315 = !DILocalVariable(name: "winner", arg: 6, scope: !306, file: !21, line: 730, type: !18)
!316 = !DIGlobalVariableExpression(var: !317, expr: !DIExpression())
!317 = distinct !DIGlobalVariable(scope: null, file: !21, line: 733, type: !318, isLocal: true, isDefinition: true)
!318 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 152, elements: !319)
!319 = !{!320}
!320 = !DISubrange(count: 19)
!321 = !DIGlobalVariableExpression(var: !322, expr: !DIExpression())
!322 = distinct !DIGlobalVariable(scope: null, file: !21, line: 736, type: !323, isLocal: true, isDefinition: true)
!323 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 648, elements: !324)
!324 = !{!325}
!325 = !DISubrange(count: 81)
!326 = !DIGlobalVariableExpression(var: !327, expr: !DIExpression())
!327 = distinct !DIGlobalVariable(scope: null, file: !21, line: 738, type: !328, isLocal: true, isDefinition: true)
!328 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 368, elements: !329)
!329 = !{!330}
!330 = !DISubrange(count: 46)
!331 = !DIGlobalVariableExpression(var: !332, expr: !DIExpression())
!332 = distinct !DIGlobalVariable(name: "every", scope: !333, file: !21, line: 746, type: !18, isLocal: true, isDefinition: true)
!333 = distinct !DISubprogram(name: "Port_ForceClash", scope: !21, file: !21, line: 745, type: !334, scopeLine: 745, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !337, keyInstructions: true)
!334 = !DISubroutineType(types: !335)
!335 = !{!18, !336, !336}
!336 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!337 = !{!338, !339, !340}
!338 = !DILocalVariable(name: "a", arg: 1, scope: !333, file: !21, line: 745, type: !336)
!339 = !DILocalVariable(name: "b", arg: 2, scope: !333, file: !21, line: 745, type: !336)
!340 = !DILocalVariable(name: "e", scope: !341, file: !21, line: 748, type: !182)
!341 = distinct !DILexicalBlock(scope: !342, file: !21, line: 747, column: 20)
!342 = distinct !DILexicalBlock(scope: !333, file: !21, line: 747, column: 9)
!343 = !DIGlobalVariableExpression(var: !344, expr: !DIExpression())
!344 = distinct !DIGlobalVariable(name: "fa", scope: !333, file: !21, line: 746, type: !18, isLocal: true, isDefinition: true)
!345 = !DIGlobalVariableExpression(var: !346, expr: !DIExpression())
!346 = distinct !DIGlobalVariable(name: "fb", scope: !333, file: !21, line: 746, type: !18, isLocal: true, isDefinition: true)
!347 = !DIGlobalVariableExpression(var: !348, expr: !DIExpression())
!348 = distinct !DIGlobalVariable(name: "kind", scope: !333, file: !21, line: 746, type: !18, isLocal: true, isDefinition: true)
!349 = !DIGlobalVariableExpression(var: !350, expr: !DIExpression())
!350 = distinct !DIGlobalVariable(scope: null, file: !21, line: 748, type: !113, isLocal: true, isDefinition: true)
!351 = !DIGlobalVariableExpression(var: !352, expr: !DIExpression())
!352 = distinct !DIGlobalVariable(scope: null, file: !21, line: 750, type: !64, isLocal: true, isDefinition: true)
!353 = !DIGlobalVariableExpression(var: !354, expr: !DIExpression())
!354 = distinct !DIGlobalVariable(name: "on", scope: !355, file: !21, line: 764, type: !18, isLocal: true, isDefinition: true)
!355 = distinct !DISubprogram(name: "Port_CamLog", scope: !21, file: !21, line: 763, type: !356, scopeLine: 763, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !358, keyInstructions: true)
!356 = !DISubroutineType(types: !357)
!357 = !{null, !18, !18, !18}
!358 = !{!359, !360, !361, !362, !363}
!359 = !DILocalVariable(name: "fighter", arg: 1, scope: !355, file: !21, line: 763, type: !18)
!360 = !DILocalVariable(name: "target", arg: 2, scope: !355, file: !21, line: 763, type: !18)
!361 = !DILocalVariable(name: "shown", arg: 3, scope: !355, file: !21, line: 763, type: !18)
!362 = !DILocalVariable(name: "v", scope: !355, file: !21, line: 766, type: !18)
!363 = !DILocalVariable(name: "e", scope: !364, file: !21, line: 769, type: !182)
!364 = distinct !DILexicalBlock(scope: !365, file: !21, line: 768, column: 17)
!365 = distinct !DILexicalBlock(scope: !355, file: !21, line: 768, column: 9)
!366 = !DIGlobalVariableExpression(var: !367, expr: !DIExpression())
!367 = distinct !DIGlobalVariable(name: "last", scope: !355, file: !21, line: 765, type: !368, isLocal: true, isDefinition: true)
!368 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 512, elements: !114)
!369 = !DIGlobalVariableExpression(var: !370, expr: !DIExpression())
!370 = distinct !DIGlobalVariable(scope: null, file: !21, line: 769, type: !64, isLocal: true, isDefinition: true)
!371 = !DIGlobalVariableExpression(var: !372, expr: !DIExpression())
!372 = distinct !DIGlobalVariable(scope: null, file: !21, line: 776, type: !328, isLocal: true, isDefinition: true)
!373 = !DIGlobalVariableExpression(var: !374, expr: !DIExpression())
!374 = distinct !DIGlobalVariable(scope: null, file: !21, line: 777, type: !375, isLocal: true, isDefinition: true)
!375 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 136, elements: !376)
!376 = !{!377}
!377 = !DISubrange(count: 17)
!378 = !DIGlobalVariableExpression(var: !379, expr: !DIExpression())
!379 = distinct !DIGlobalVariable(scope: null, file: !21, line: 777, type: !213, isLocal: true, isDefinition: true)
!380 = !DIGlobalVariableExpression(var: !381, expr: !DIExpression())
!381 = distinct !DIGlobalVariable(name: "on", scope: !382, file: !21, line: 783, type: !18, isLocal: true, isDefinition: true)
!382 = distinct !DISubprogram(name: "Port_HoldLog", scope: !21, file: !21, line: 782, type: !356, scopeLine: 782, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !383, keyInstructions: true)
!383 = !{!384, !385, !386, !387, !388}
!384 = !DILocalVariable(name: "fighter", arg: 1, scope: !382, file: !21, line: 782, type: !18)
!385 = !DILocalVariable(name: "target", arg: 2, scope: !382, file: !21, line: 782, type: !18)
!386 = !DILocalVariable(name: "level", arg: 3, scope: !382, file: !21, line: 782, type: !18)
!387 = !DILocalVariable(name: "v", scope: !382, file: !21, line: 785, type: !18)
!388 = !DILocalVariable(name: "e", scope: !389, file: !21, line: 788, type: !182)
!389 = distinct !DILexicalBlock(scope: !390, file: !21, line: 787, column: 17)
!390 = distinct !DILexicalBlock(scope: !382, file: !21, line: 787, column: 9)
!391 = !DIGlobalVariableExpression(var: !392, expr: !DIExpression())
!392 = distinct !DIGlobalVariable(name: "frames", scope: !382, file: !21, line: 783, type: !18, isLocal: true, isDefinition: true)
!393 = !DIGlobalVariableExpression(var: !394, expr: !DIExpression())
!394 = distinct !DIGlobalVariable(name: "last", scope: !382, file: !21, line: 784, type: !368, isLocal: true, isDefinition: true)
!395 = !DIGlobalVariableExpression(var: !396, expr: !DIExpression())
!396 = distinct !DIGlobalVariable(scope: null, file: !21, line: 799, type: !397, isLocal: true, isDefinition: true)
!397 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 688, elements: !398)
!398 = !{!399}
!399 = !DISubrange(count: 86)
!400 = !DIGlobalVariableExpression(var: !401, expr: !DIExpression())
!401 = distinct !DIGlobalVariable(name: "period", scope: !402, file: !21, line: 806, type: !18, isLocal: true, isDefinition: true)
!402 = distinct !DISubprogram(name: "Port_TargetTestFlick", scope: !21, file: !21, line: 805, type: !276, scopeLine: 805, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !403, keyInstructions: true)
!403 = !{!404, !405}
!404 = !DILocalVariable(name: "i", arg: 1, scope: !402, file: !21, line: 805, type: !18)
!405 = !DILocalVariable(name: "e", scope: !406, file: !21, line: 809, type: !182)
!406 = distinct !DILexicalBlock(scope: !407, file: !21, line: 808, column: 21)
!407 = distinct !DILexicalBlock(scope: !402, file: !21, line: 808, column: 9)
!408 = !DIGlobalVariableExpression(var: !409, expr: !DIExpression())
!409 = distinct !DIGlobalVariable(name: "frames", scope: !402, file: !21, line: 806, type: !18, isLocal: true, isDefinition: true)
!410 = !DIGlobalVariableExpression(var: !411, expr: !DIExpression())
!411 = distinct !DIGlobalVariable(scope: null, file: !21, line: 809, type: !375, isLocal: true, isDefinition: true)
!412 = !DIGlobalVariableExpression(var: !413, expr: !DIExpression())
!413 = distinct !DIGlobalVariable(name: "on", scope: !414, file: !21, line: 823, type: !18, isLocal: true, isDefinition: true)
!414 = distinct !DISubprogram(name: "Port_CamFollowLog", scope: !21, file: !21, line: 822, type: !415, scopeLine: 822, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !417, keyInstructions: true)
!415 = !DISubroutineType(types: !416)
!416 = !{null, !18, !18, !18, !18}
!417 = !{!418, !419, !420, !421, !422}
!418 = !DILocalVariable(name: "i", arg: 1, scope: !414, file: !21, line: 822, type: !18)
!419 = !DILocalVariable(name: "cam", arg: 2, scope: !414, file: !21, line: 822, type: !18)
!420 = !DILocalVariable(name: "game", arg: 3, scope: !414, file: !21, line: 822, type: !18)
!421 = !DILocalVariable(name: "action", arg: 4, scope: !414, file: !21, line: 822, type: !18)
!422 = !DILocalVariable(name: "e", scope: !423, file: !21, line: 826, type: !182)
!423 = distinct !DILexicalBlock(scope: !424, file: !21, line: 825, column: 17)
!424 = distinct !DILexicalBlock(scope: !414, file: !21, line: 825, column: 9)
!425 = !DIGlobalVariableExpression(var: !426, expr: !DIExpression())
!426 = distinct !DIGlobalVariable(scope: null, file: !21, line: 830, type: !427, isLocal: true, isDefinition: true)
!427 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 608, elements: !428)
!428 = !{!429}
!429 = !DISubrange(count: 76)
!430 = !DIGlobalVariableExpression(var: !431, expr: !DIExpression())
!431 = distinct !DIGlobalVariable(name: "on", scope: !432, file: !21, line: 836, type: !18, isLocal: true, isDefinition: true)
!432 = distinct !DISubprogram(name: "Port_TargetLog", scope: !21, file: !21, line: 835, type: !415, scopeLine: 835, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !433, keyInstructions: true)
!433 = !{!434, !435, !436, !437, !438}
!434 = !DILocalVariable(name: "i", arg: 1, scope: !432, file: !21, line: 835, type: !18)
!435 = !DILocalVariable(name: "target", arg: 2, scope: !432, file: !21, line: 835, type: !18)
!436 = !DILocalVariable(name: "x", arg: 3, scope: !432, file: !21, line: 835, type: !18)
!437 = !DILocalVariable(name: "locked", arg: 4, scope: !432, file: !21, line: 835, type: !18)
!438 = !DILocalVariable(name: "e", scope: !439, file: !21, line: 839, type: !182)
!439 = distinct !DILexicalBlock(scope: !440, file: !21, line: 838, column: 17)
!440 = distinct !DILexicalBlock(scope: !432, file: !21, line: 838, column: 9)
!441 = !DIGlobalVariableExpression(var: !442, expr: !DIExpression())
!442 = distinct !DIGlobalVariable(scope: null, file: !21, line: 844, type: !443, isLocal: true, isDefinition: true)
!443 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 464, elements: !444)
!444 = !{!445}
!445 = !DISubrange(count: 58)
!446 = !DIGlobalVariableExpression(var: !447, expr: !DIExpression())
!447 = distinct !DIGlobalVariable(scope: null, file: !21, line: 846, type: !448, isLocal: true, isDefinition: true)
!448 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 512, elements: !449)
!449 = !{!450}
!450 = !DISubrange(count: 64)
!451 = !DIGlobalVariableExpression(var: !452, expr: !DIExpression())
!452 = distinct !DIGlobalVariable(name: "on", scope: !453, file: !21, line: 854, type: !18, isLocal: true, isDefinition: true)
!453 = distinct !DISubprogram(name: "Port_SpectateLog", scope: !21, file: !21, line: 853, type: !356, scopeLine: 853, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !454, keyInstructions: true)
!454 = !{!455, !456, !457}
!455 = !DILocalVariable(name: "p", arg: 1, scope: !453, file: !21, line: 853, type: !18)
!456 = !DILocalVariable(name: "fighter", arg: 2, scope: !453, file: !21, line: 853, type: !18)
!457 = !DILocalVariable(name: "why", arg: 3, scope: !453, file: !21, line: 853, type: !18)
!458 = !DIGlobalVariableExpression(var: !459, expr: !DIExpression())
!459 = distinct !DIGlobalVariable(scope: null, file: !21, line: 855, type: !375, isLocal: true, isDefinition: true)
!460 = !DIGlobalVariableExpression(var: !461, expr: !DIExpression())
!461 = distinct !DIGlobalVariable(scope: null, file: !21, line: 857, type: !462, isLocal: true, isDefinition: true)
!462 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 320, elements: !463)
!463 = !{!464}
!464 = !DISubrange(count: 40)
!465 = !DIGlobalVariableExpression(var: !466, expr: !DIExpression())
!466 = distinct !DIGlobalVariable(scope: null, file: !21, line: 858, type: !213, isLocal: true, isDefinition: true)
!467 = !DIGlobalVariableExpression(var: !468, expr: !DIExpression())
!468 = distinct !DIGlobalVariable(scope: null, file: !21, line: 858, type: !469, isLocal: true, isDefinition: true)
!469 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 208, elements: !470)
!470 = !{!471}
!471 = !DISubrange(count: 26)
!472 = !DIGlobalVariableExpression(var: !473, expr: !DIExpression())
!473 = distinct !DIGlobalVariable(scope: null, file: !21, line: 858, type: !142, isLocal: true, isDefinition: true)
!474 = !DIGlobalVariableExpression(var: !475, expr: !DIExpression())
!475 = distinct !DIGlobalVariable(name: "on", scope: !476, file: !21, line: 864, type: !18, isLocal: true, isDefinition: true)
!476 = distinct !DISubprogram(name: "Port_BeamLog", scope: !21, file: !21, line: 863, type: !356, scopeLine: 863, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !477, keyInstructions: true)
!477 = !{!478, !479, !480}
!478 = !DILocalVariable(name: "owner", arg: 1, scope: !476, file: !21, line: 863, type: !18)
!479 = !DILocalVariable(name: "victim", arg: 2, scope: !476, file: !21, line: 863, type: !18)
!480 = !DILocalVariable(name: "primary", arg: 3, scope: !476, file: !21, line: 863, type: !18)
!481 = !DIGlobalVariableExpression(var: !482, expr: !DIExpression())
!482 = distinct !DIGlobalVariable(scope: null, file: !21, line: 865, type: !86, isLocal: true, isDefinition: true)
!483 = !DIGlobalVariableExpression(var: !484, expr: !DIExpression())
!484 = distinct !DIGlobalVariable(scope: null, file: !21, line: 867, type: !261, isLocal: true, isDefinition: true)
!485 = !DIGlobalVariableExpression(var: !486, expr: !DIExpression())
!486 = distinct !DIGlobalVariable(scope: null, file: !21, line: 872, type: !487, isLocal: true, isDefinition: true)
!487 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 632, elements: !488)
!488 = !{!489}
!489 = !DISubrange(count: 79)
!490 = !DIGlobalVariableExpression(var: !491, expr: !DIExpression())
!491 = distinct !DIGlobalVariable(name: "on", scope: !492, file: !21, line: 877, type: !18, isLocal: true, isDefinition: true)
!492 = distinct !DISubprogram(name: "Port_B1Log", scope: !21, file: !21, line: 876, type: !55, scopeLine: 876, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !493, keyInstructions: true)
!493 = !{!494}
!494 = !DILocalVariable(name: "fighter", arg: 1, scope: !492, file: !21, line: 876, type: !18)
!495 = !DIGlobalVariableExpression(var: !496, expr: !DIExpression())
!496 = distinct !DIGlobalVariable(name: "n", scope: !492, file: !21, line: 878, type: !497, isLocal: true, isDefinition: true)
!497 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 512, elements: !114)
!498 = !DIGlobalVariableExpression(var: !499, expr: !DIExpression())
!499 = distinct !DIGlobalVariable(scope: null, file: !21, line: 879, type: !49, isLocal: true, isDefinition: true)
!500 = !DIGlobalVariableExpression(var: !501, expr: !DIExpression())
!501 = distinct !DIGlobalVariable(scope: null, file: !21, line: 882, type: !397, isLocal: true, isDefinition: true)
!502 = !DIGlobalVariableExpression(var: !503, expr: !DIExpression())
!503 = distinct !DIGlobalVariable(name: "on", scope: !504, file: !21, line: 887, type: !18, isLocal: true, isDefinition: true)
!504 = distinct !DISubprogram(name: "Port_FreezeCount", scope: !21, file: !21, line: 886, type: !505, scopeLine: 886, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !507, keyInstructions: true)
!505 = !DISubroutineType(types: !506)
!506 = !{null, !18, !18}
!507 = !{!508, !509}
!508 = !DILocalVariable(name: "held", arg: 1, scope: !504, file: !21, line: 886, type: !18)
!509 = !DILocalVariable(name: "count", arg: 2, scope: !504, file: !21, line: 886, type: !18)
!510 = !DIGlobalVariableExpression(var: !511, expr: !DIExpression())
!511 = distinct !DIGlobalVariable(name: "frame", scope: !504, file: !21, line: 887, type: !18, isLocal: true, isDefinition: true)
!512 = !DIGlobalVariableExpression(var: !513, expr: !DIExpression())
!513 = distinct !DIGlobalVariable(scope: null, file: !21, line: 888, type: !375, isLocal: true, isDefinition: true)
!514 = !DIGlobalVariableExpression(var: !515, expr: !DIExpression())
!515 = distinct !DIGlobalVariable(scope: null, file: !21, line: 892, type: !462, isLocal: true, isDefinition: true)
!516 = !DIGlobalVariableExpression(var: !517, expr: !DIExpression())
!517 = distinct !DIGlobalVariable(name: "on", scope: !518, file: !21, line: 897, type: !18, isLocal: true, isDefinition: true)
!518 = distinct !DISubprogram(name: "Port_FreezeLog", scope: !21, file: !21, line: 896, type: !519, scopeLine: 896, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !521, keyInstructions: true)
!519 = !DISubroutineType(types: !520)
!520 = !{null, !18, !18, !18, !18, !18}
!521 = !{!522, !523, !524, !525, !526}
!522 = !DILocalVariable(name: "i", arg: 1, scope: !518, file: !21, line: 896, type: !18)
!523 = !DILocalVariable(name: "level", arg: 2, scope: !518, file: !21, line: 896, type: !18)
!524 = !DILocalVariable(name: "action", arg: 3, scope: !518, file: !21, line: 896, type: !18)
!525 = !DILocalVariable(name: "frozen", arg: 4, scope: !518, file: !21, line: 896, type: !18)
!526 = !DILocalVariable(name: "count", arg: 5, scope: !518, file: !21, line: 896, type: !18)
!527 = !DIGlobalVariableExpression(var: !528, expr: !DIExpression())
!528 = distinct !DIGlobalVariable(name: "calls", scope: !518, file: !21, line: 897, type: !18, isLocal: true, isDefinition: true)
!529 = !DIGlobalVariableExpression(var: !530, expr: !DIExpression())
!530 = distinct !DIGlobalVariable(scope: null, file: !21, line: 898, type: !74, isLocal: true, isDefinition: true)
!531 = !DIGlobalVariableExpression(var: !532, expr: !DIExpression())
!532 = distinct !DIGlobalVariable(scope: null, file: !21, line: 902, type: !533, isLocal: true, isDefinition: true)
!533 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 488, elements: !534)
!534 = !{!535}
!535 = !DISubrange(count: 61)
!536 = !DIGlobalVariableExpression(var: !537, expr: !DIExpression())
!537 = distinct !DIGlobalVariable(scope: null, file: !21, line: 902, type: !538, isLocal: true, isDefinition: true)
!538 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 56, elements: !539)
!539 = !{!540}
!540 = !DISubrange(count: 7)
!541 = !DIGlobalVariableExpression(var: !542, expr: !DIExpression())
!542 = distinct !DIGlobalVariable(scope: null, file: !21, line: 902, type: !538, isLocal: true, isDefinition: true)
!543 = !DIGlobalVariableExpression(var: !544, expr: !DIExpression())
!544 = distinct !DIGlobalVariable(name: "sVsyncHandler", scope: !2, file: !21, line: 43, type: !545, isLocal: true, isDefinition: true)
!545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 64)
!546 = !DIGlobalVariableExpression(var: !547, expr: !DIExpression())
!547 = distinct !DIGlobalVariable(name: "sStoreW", scope: !2, file: !21, line: 48, type: !18, isLocal: true, isDefinition: true)
!548 = !DIGlobalVariableExpression(var: !549, expr: !DIExpression())
!549 = distinct !DIGlobalVariable(name: "sStoreH", scope: !2, file: !21, line: 48, type: !18, isLocal: true, isDefinition: true)
!550 = !DIGlobalVariableExpression(var: !551, expr: !DIExpression())
!551 = distinct !DIGlobalVariable(name: "gPortVBlanks", scope: !2, file: !21, line: 66, type: !10, isLocal: false, isDefinition: true)
!552 = !DIGlobalVariableExpression(var: !553, expr: !DIExpression())
!553 = distinct !DIGlobalVariable(name: "sPadSockets", scope: !2, file: !21, line: 375, type: !18, isLocal: true, isDefinition: true)
!554 = !DIGlobalVariableExpression(var: !555, expr: !DIExpression())
!555 = distinct !DIGlobalVariable(name: "gPortExtraObjs", scope: !2, file: !21, line: 557, type: !18, isLocal: false, isDefinition: true)
!556 = !DIGlobalVariableExpression(var: !557, expr: !DIExpression())
!557 = distinct !DIGlobalVariable(name: "sForceClashCalls", scope: !2, file: !21, line: 741, type: !18, isLocal: true, isDefinition: true)
!558 = !DIGlobalVariableExpression(var: !559, expr: !DIExpression())
!559 = distinct !DIGlobalVariable(name: "sForceClashNext", scope: !2, file: !21, line: 741, type: !18, isLocal: true, isDefinition: true)
!560 = !DIGlobalVariableExpression(var: !561, expr: !DIExpression())
!561 = distinct !DIGlobalVariable(name: "sPaceNext", scope: !2, file: !21, line: 88, type: !7, isLocal: true, isDefinition: true)
!562 = !DIGlobalVariableExpression(var: !563, expr: !DIExpression())
!563 = distinct !DIGlobalVariable(name: "sSpeedPercent", scope: !2, file: !21, line: 113, type: !18, isLocal: true, isDefinition: true)
!564 = !DIGlobalVariableExpression(var: !565, expr: !DIExpression())
!565 = distinct !DIGlobalVariable(name: "sLateOn", scope: !2, file: !21, line: 241, type: !18, isLocal: true, isDefinition: true)
!566 = !DIGlobalVariableExpression(var: !567, expr: !DIExpression())
!567 = distinct !DIGlobalVariable(name: "sLateOwed", scope: !2, file: !21, line: 241, type: !18, isLocal: true, isDefinition: true)
!568 = !DIGlobalVariableExpression(var: !569, expr: !DIExpression())
!569 = distinct !DIGlobalVariable(name: "asked", scope: !570, file: !21, line: 184, type: !18, isLocal: true, isDefinition: true)
!570 = distinct !DISubprogram(name: "vblank_wait", scope: !21, file: !21, line: 160, type: !92, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !571, keyInstructions: true)
!571 = !{!572, !582, !583, !584}
!572 = !DILocalVariable(name: "ts", scope: !570, file: !21, line: 161, type: !573)
!573 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "timespec", file: !574, line: 91, size: 128, align: 64, elements: !575)
!574 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/sys/timeb.h", directory: "")
!575 = !{!576, !580}
!576 = !DIDerivedType(tag: DW_TAG_member, name: "tv_sec", scope: !573, file: !574, line: 92, baseType: !577, size: 64)
!577 = !DIDerivedType(tag: DW_TAG_typedef, name: "time_t", file: !6, line: 143, baseType: !578)
!578 = !DIDerivedType(tag: DW_TAG_typedef, name: "__time64_t", file: !6, line: 128, baseType: !579)
!579 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!580 = !DIDerivedType(tag: DW_TAG_member, name: "tv_nsec", scope: !573, file: !574, line: 93, baseType: !581, size: 32, offset: 64)
!581 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!582 = !DILocalVariable(name: "t", scope: !570, file: !21, line: 162, type: !7)
!583 = !DILocalVariable(name: "after", scope: !570, file: !21, line: 162, type: !7)
!584 = !DILocalVariable(name: "d", scope: !585, file: !21, line: 210, type: !7)
!585 = distinct !DILexicalBlock(scope: !586, file: !21, line: 209, column: 25)
!586 = distinct !DILexicalBlock(scope: !570, file: !21, line: 209, column: 9)
!587 = !DIGlobalVariableExpression(var: !588, expr: !DIExpression())
!588 = distinct !DIGlobalVariable(scope: null, file: !21, line: 217, type: !74, isLocal: true, isDefinition: true)
!589 = !DIGlobalVariableExpression(var: !590, expr: !DIExpression())
!590 = distinct !DIGlobalVariable(scope: null, file: !21, line: 219, type: !591, isLocal: true, isDefinition: true)
!591 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 824, elements: !592)
!592 = !{!593}
!593 = !DISubrange(count: 103)
!594 = !DIGlobalVariableExpression(var: !595, expr: !DIExpression())
!595 = distinct !DIGlobalVariable(name: "sPaceLate", scope: !2, file: !21, line: 80, type: !10, isLocal: true, isDefinition: true)
!596 = !DIGlobalVariableExpression(var: !597, expr: !DIExpression())
!597 = distinct !DIGlobalVariable(name: "sPaceReset", scope: !2, file: !21, line: 80, type: !10, isLocal: true, isDefinition: true)
!598 = !DIGlobalVariableExpression(var: !599, expr: !DIExpression())
!599 = distinct !DIGlobalVariable(name: "sPacePrev", scope: !2, file: !21, line: 79, type: !7, isLocal: true, isDefinition: true)
!600 = !DIGlobalVariableExpression(var: !601, expr: !DIExpression())
!601 = distinct !DIGlobalVariable(name: "sPaceMin", scope: !2, file: !21, line: 79, type: !7, isLocal: true, isDefinition: true)
!602 = !DIGlobalVariableExpression(var: !603, expr: !DIExpression())
!603 = distinct !DIGlobalVariable(name: "sPaceMax", scope: !2, file: !21, line: 79, type: !7, isLocal: true, isDefinition: true)
!604 = !DIGlobalVariableExpression(var: !605, expr: !DIExpression())
!605 = distinct !DIGlobalVariable(name: "sPaceOff", scope: !2, file: !21, line: 80, type: !10, isLocal: true, isDefinition: true)
!606 = !DIGlobalVariableExpression(var: !607, expr: !DIExpression())
!607 = distinct !DIGlobalVariable(name: "sPaceCount", scope: !2, file: !21, line: 80, type: !10, isLocal: true, isDefinition: true)
!608 = !DIGlobalVariableExpression(var: !609, expr: !DIExpression())
!609 = distinct !DIGlobalVariable(name: "sPadPlay", scope: !2, file: !21, line: 394, type: !123, isLocal: true, isDefinition: true)
!610 = !DIGlobalVariableExpression(var: !611, expr: !DIExpression())
!611 = distinct !DIGlobalVariable(name: "sPadLast", scope: !2, file: !21, line: 404, type: !612, isLocal: true, isDefinition: true)
!612 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 576, elements: !613)
!613 = !{!614, !284}
!614 = !DISubrange(count: 4)
!615 = !DIGlobalVariableExpression(var: !616, expr: !DIExpression())
!616 = distinct !DIGlobalVariable(scope: null, file: !21, line: 436, type: !86, isLocal: true, isDefinition: true)
!617 = !DIGlobalVariableExpression(var: !618, expr: !DIExpression())
!618 = distinct !DIGlobalVariable(scope: null, file: !21, line: 437, type: !142, isLocal: true, isDefinition: true)
!619 = !DIGlobalVariableExpression(var: !620, expr: !DIExpression())
!620 = distinct !DIGlobalVariable(scope: null, file: !21, line: 438, type: !64, isLocal: true, isDefinition: true)
!621 = !DIGlobalVariableExpression(var: !622, expr: !DIExpression())
!622 = distinct !DIGlobalVariable(name: "said", scope: !623, file: !21, line: 447, type: !18, isLocal: true, isDefinition: true)
!623 = distinct !DISubprogram(name: "pad_read", scope: !21, file: !21, line: 431, type: !624, scopeLine: 431, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !626, keyInstructions: true)
!624 = !DISubroutineType(types: !625)
!625 = !{!18, !18, !16}
!626 = !{!627, !628, !629}
!627 = !DILocalVariable(name: "socket", arg: 1, scope: !623, file: !21, line: 431, type: !18)
!628 = !DILocalVariable(name: "data", arg: 2, scope: !623, file: !21, line: 431, type: !16)
!629 = !DILocalVariable(name: "i", scope: !623, file: !21, line: 432, type: !18)
!630 = !DIGlobalVariableExpression(var: !631, expr: !DIExpression())
!631 = distinct !DIGlobalVariable(scope: null, file: !21, line: 454, type: !218, isLocal: true, isDefinition: true)
!632 = !DIGlobalVariableExpression(var: !633, expr: !DIExpression())
!633 = distinct !DIGlobalVariable(name: "sPadFilesTried", scope: !2, file: !21, line: 395, type: !18, isLocal: true, isDefinition: true)
!634 = !DIGlobalVariableExpression(var: !635, expr: !DIExpression())
!635 = distinct !DIGlobalVariable(name: "sPadRec", scope: !2, file: !21, line: 394, type: !123, isLocal: true, isDefinition: true)
!636 = !DIGlobalVariableExpression(var: !637, expr: !DIExpression())
!637 = distinct !DIGlobalVariable(name: "sAspectMilli", scope: !2, file: !21, line: 500, type: !18, isLocal: true, isDefinition: true)
!638 = !DIGlobalVariableExpression(var: !639, expr: !DIExpression())
!639 = distinct !DIGlobalVariable(name: "p", scope: !640, file: !21, line: 641, type: !182, isLocal: true, isDefinition: true)
!640 = distinct !DISubprogram(name: "third_transform_next", scope: !21, file: !21, line: 640, type: !276, scopeLine: 640, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !641, keyInstructions: true)
!641 = !{!642, !643}
!642 = !DILocalVariable(name: "take", arg: 1, scope: !640, file: !21, line: 640, type: !18)
!643 = !DILocalVariable(name: "was", scope: !640, file: !21, line: 643, type: !18)
!644 = !DIGlobalVariableExpression(var: !645, expr: !DIExpression())
!645 = distinct !DIGlobalVariable(name: "at", scope: !640, file: !21, line: 642, type: !18, isLocal: true, isDefinition: true)
!646 = !DIGlobalVariableExpression(var: !647, expr: !DIExpression())
!647 = distinct !DIGlobalVariable(scope: null, file: !21, line: 645, type: !213, isLocal: true, isDefinition: true)
!648 = !DIGlobalVariableExpression(var: !649, expr: !DIExpression())
!649 = distinct !DIGlobalVariable(name: "sMenus43", scope: !2, file: !21, line: 707, type: !18, isLocal: true, isDefinition: true)
!650 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!651 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!652 = !DIGlobalVariableExpression(var: !569, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!653 = !DIGlobalVariableExpression(var: !633, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!654 = !DIGlobalVariableExpression(var: !622, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!655 = !{i32 7, !"Dwarf Version", i32 4}
!656 = !{i32 2, !"Debug Info Version", i32 3}
!657 = !{i32 1, !"wchar_size", i32 2}
!658 = !{i32 8, !"PIC Level", i32 2}
!659 = !{i32 7, !"uwtable", i32 2}
!660 = !{i32 1, !"MaxTLSAlign", i32 65536}
!661 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!662 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!663 = distinct !DISubprogram(name: "sceSifInitIopHeap", scope: !21, file: !21, line: 22, type: !166, scopeLine: 22, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!664 = !DILocation(line: 22, column: 27, scope: !663, atomGroup: 1, atomRank: 1)
!665 = distinct !DISubprogram(name: "sceSifAllocIopHeap", scope: !21, file: !21, line: 25, type: !666, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !668, keyInstructions: true)
!666 = !DISubroutineType(types: !667)
!667 = !{!17, !18}
!668 = !{!669}
!669 = !DILocalVariable(name: "size", arg: 1, scope: !665, file: !21, line: 25, type: !18)
!670 = !DILocation(line: 0, scope: !665)
!671 = !DILocation(line: 25, column: 59, scope: !665)
!672 = !DILocation(line: 25, column: 45, scope: !665, atomGroup: 1, atomRank: 2)
!673 = !DILocation(line: 25, column: 38, scope: !665, atomGroup: 1, atomRank: 1)
!674 = !DISubprogram(name: "Port_LowAlloc", scope: !21, file: !21, line: 23, type: !675, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!675 = !DISubroutineType(types: !676)
!676 = !{!17, !5}
!677 = distinct !DISubprogram(name: "sceSifFreeIopHeap", scope: !21, file: !21, line: 26, type: !678, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !680, keyInstructions: true)
!678 = !DISubroutineType(types: !679)
!679 = !{!18, !17}
!680 = !{!681}
!681 = !DILocalVariable(name: "addr", arg: 1, scope: !677, file: !21, line: 26, type: !17)
!682 = !DILocation(line: 0, scope: !677)
!683 = !DILocation(line: 26, column: 37, scope: !677)
!684 = !DILocation(line: 26, column: 57, scope: !677, atomGroup: 1, atomRank: 1)
!685 = !DISubprogram(name: "Port_LowFree", scope: !21, file: !21, line: 24, type: !686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!686 = !DISubroutineType(types: !687)
!687 = !{null, !17}
!688 = distinct !DISubprogram(name: "sceSifQueryTotalFreeMemSize", scope: !21, file: !21, line: 27, type: !166, scopeLine: 27, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!689 = !DILocation(line: 27, column: 37, scope: !688, atomGroup: 1, atomRank: 1)
!690 = distinct !DISubprogram(name: "sceSifQueryMaxFreeMemSize", scope: !21, file: !21, line: 28, type: !166, scopeLine: 28, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!691 = !DILocation(line: 28, column: 35, scope: !690, atomGroup: 1, atomRank: 1)
!692 = distinct !DISubprogram(name: "sceSifBindRpc", scope: !21, file: !21, line: 30, type: !693, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !695, keyInstructions: true)
!693 = !DISubroutineType(types: !694)
!694 = !{!18, !17, !18, !18}
!695 = !{!696, !697, !698}
!696 = !DILocalVariable(name: "client", arg: 1, scope: !692, file: !21, line: 30, type: !17)
!697 = !DILocalVariable(name: "id", arg: 2, scope: !692, file: !21, line: 30, type: !18)
!698 = !DILocalVariable(name: "mode", arg: 3, scope: !692, file: !21, line: 30, type: !18)
!699 = !DILocation(line: 0, scope: !692)
!700 = !DILocation(line: 30, column: 128, scope: !692, atomGroup: 1, atomRank: 3)
!701 = !DILocation(line: 30, column: 118, scope: !692, atomGroup: 1, atomRank: 2)
!702 = !DILocation(line: 30, column: 75, scope: !692)
!703 = !DILocation(line: 30, column: 115, scope: !692, atomGroup: 1, atomRank: 1)
!704 = !DILocation(line: 30, column: 150, scope: !692, atomGroup: 2, atomRank: 1)
!705 = distinct !DISubprogram(name: "func_002B4AF0", scope: !21, file: !21, line: 31, type: !166, scopeLine: 31, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!706 = !DILocation(line: 31, column: 23, scope: !705, atomGroup: 1, atomRank: 1)
!707 = distinct !DISubprogram(name: "sceSifDmaStat", scope: !21, file: !21, line: 33, type: !166, scopeLine: 33, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!708 = !DILocation(line: 33, column: 23, scope: !707, atomGroup: 1, atomRank: 1)
!709 = distinct !DISubprogram(name: "sceSdRemoteInit", scope: !21, file: !21, line: 36, type: !166, scopeLine: 36, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!710 = !DILocation(line: 36, column: 25, scope: !709, atomGroup: 1, atomRank: 1)
!711 = distinct !DISubprogram(name: "func_00296B48", scope: !21, file: !21, line: 37, type: !166, scopeLine: 37, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!712 = !DILocation(line: 37, column: 23, scope: !711, atomGroup: 1, atomRank: 1)
!713 = distinct !DISubprogram(name: "sceGsResetGraph", scope: !21, file: !21, line: 44, type: !92, scopeLine: 44, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!714 = !DILocation(line: 44, column: 25, scope: !713, atomGroup: 1, atomRank: 1)
!715 = distinct !DISubprogram(name: "sceGsResetPath", scope: !21, file: !21, line: 45, type: !92, scopeLine: 45, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!716 = !DILocation(line: 45, column: 24, scope: !715, atomGroup: 1, atomRank: 1)
!717 = distinct !DISubprogram(name: "sceGsSetDefStoreImage", scope: !21, file: !21, line: 49, type: !718, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !720, keyInstructions: true)
!718 = !DISubroutineType(types: !719)
!719 = !{!18, !17, !18, !18, !18, !18, !18, !18, !18}
!720 = !{!721, !722, !723, !724, !725, !726, !727, !728}
!721 = !DILocalVariable(name: "si", arg: 1, scope: !717, file: !21, line: 49, type: !17)
!722 = !DILocalVariable(name: "sbp", arg: 2, scope: !717, file: !21, line: 49, type: !18)
!723 = !DILocalVariable(name: "sbw", arg: 3, scope: !717, file: !21, line: 49, type: !18)
!724 = !DILocalVariable(name: "spsm", arg: 4, scope: !717, file: !21, line: 49, type: !18)
!725 = !DILocalVariable(name: "x", arg: 5, scope: !717, file: !21, line: 49, type: !18)
!726 = !DILocalVariable(name: "y", arg: 6, scope: !717, file: !21, line: 49, type: !18)
!727 = !DILocalVariable(name: "w", arg: 7, scope: !717, file: !21, line: 49, type: !18)
!728 = !DILocalVariable(name: "h", arg: 8, scope: !717, file: !21, line: 49, type: !18)
!729 = !DILocation(line: 0, scope: !717)
!730 = !DILocation(line: 51, column: 20, scope: !717, atomGroup: 1, atomRank: 2)
!731 = !DILocation(line: 51, column: 14, scope: !717, atomGroup: 1, atomRank: 1)
!732 = !DILocation(line: 52, column: 17, scope: !717, atomGroup: 2, atomRank: 2)
!733 = !DILocation(line: 52, column: 13, scope: !717, atomGroup: 2, atomRank: 1)
!734 = !DILocation(line: 53, column: 17, scope: !717, atomGroup: 3, atomRank: 2)
!735 = !DILocation(line: 53, column: 13, scope: !717, atomGroup: 3, atomRank: 1)
!736 = !DILocation(line: 54, column: 5, scope: !717, atomGroup: 4, atomRank: 1)
!737 = distinct !DISubprogram(name: "sceGsExecStoreImage", scope: !21, file: !21, line: 56, type: !738, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !740, keyInstructions: true)
!738 = !DISubroutineType(types: !739)
!739 = !{!18, !17, !17}
!740 = !{!741, !742}
!741 = !DILocalVariable(name: "si", arg: 1, scope: !737, file: !21, line: 56, type: !17)
!742 = !DILocalVariable(name: "dst", arg: 2, scope: !737, file: !21, line: 56, type: !17)
!743 = !DILocation(line: 0, scope: !737)
!744 = !DILocation(line: 59, column: 29, scope: !737)
!745 = !DILocation(line: 59, column: 49, scope: !737)
!746 = !DILocation(line: 59, column: 68, scope: !737)
!747 = !DILocation(line: 59, column: 5, scope: !737)
!748 = !DILocation(line: 60, column: 5, scope: !737, atomGroup: 1, atomRank: 1)
!749 = !DISubprogram(name: "Gs_StoreImage", scope: !21, file: !21, line: 57, type: !750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!750 = !DISubroutineType(types: !751)
!751 = !{null, !10, !10, !10, !16}
!752 = distinct !DISubprogram(name: "sceGsSyncPath", scope: !21, file: !21, line: 62, type: !166, scopeLine: 62, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!753 = !DILocation(line: 62, column: 23, scope: !752, atomGroup: 1, atomRank: 1)
!754 = distinct !DISubprogram(name: "sceGsSyncVCallback", scope: !21, file: !21, line: 63, type: !755, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !757, keyInstructions: true)
!755 = !DISubroutineType(types: !756)
!756 = !{!17, !545}
!757 = !{!758, !759}
!758 = !DILocalVariable(name: "handler", arg: 1, scope: !754, file: !21, line: 63, type: !545)
!759 = !DILocalVariable(name: "old", scope: !754, file: !21, line: 63, type: !17)
!760 = !DILocation(line: 0, scope: !754)
!761 = !DILocation(line: 63, column: 69, scope: !754, atomGroup: 1, atomRank: 2)
!762 = !DILocation(line: 63, column: 98, scope: !754, atomGroup: 2, atomRank: 1)
!763 = !DILocation(line: 63, column: 109, scope: !754, atomGroup: 4, atomRank: 1)
!764 = distinct !DISubprogram(name: "Port_VBlankUsLeft", scope: !21, file: !21, line: 92, type: !166, scopeLine: 92, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !765, keyInstructions: true)
!765 = !{!766}
!766 = !DILocalVariable(name: "t", scope: !764, file: !21, line: 93, type: !7)
!767 = distinct !DIAssignID()
!768 = !DILocalVariable(name: "ts", scope: !769, file: !21, line: 73, type: !573)
!769 = distinct !DISubprogram(name: "now_ns", scope: !21, file: !21, line: 72, type: !770, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !772, keyInstructions: true)
!770 = !DISubroutineType(types: !771)
!771 = !{!7}
!772 = !{!768}
!773 = !DILocation(line: 0, scope: !769, inlinedAt: !774)
!774 = distinct !DILocation(line: 93, column: 28, scope: !764)
!775 = !DILocation(line: 73, column: 5, scope: !769, inlinedAt: !774)
!776 = !DILocation(line: 74, column: 5, scope: !769, inlinedAt: !774)
!777 = !DILocation(line: 75, column: 35, scope: !769, inlinedAt: !774)
!778 = !DILocation(line: 75, column: 42, scope: !769, inlinedAt: !774)
!779 = !DILocation(line: 75, column: 83, scope: !769, inlinedAt: !774)
!780 = !DILocation(line: 75, column: 60, scope: !769, inlinedAt: !774)
!781 = !DILocation(line: 75, column: 58, scope: !769, inlinedAt: !774, atomGroup: 2, atomRank: 2)
!782 = !DILocation(line: 76, column: 1, scope: !769, inlinedAt: !774)
!783 = !DILocation(line: 0, scope: !764)
!784 = !DILocation(line: 94, column: 12, scope: !764)
!785 = !DILocation(line: 94, column: 22, scope: !764, atomGroup: 3, atomRank: 2)
!786 = !DILocation(line: 94, column: 26, scope: !764, atomGroup: 3, atomRank: 1)
!787 = !DILocation(line: 94, column: 39, scope: !764)
!788 = !DILocation(line: 94, column: 43, scope: !764, atomGroup: 4, atomRank: 2)
!789 = !DILocation(line: 94, column: 12, scope: !764, atomGroup: 4, atomRank: 1)
!790 = !DILocation(line: 94, column: 82, scope: !764)
!791 = !DILocation(line: 94, column: 12, scope: !764, atomGroup: 5, atomRank: 2)
!792 = !DILocation(line: 94, column: 5, scope: !764, atomGroup: 5, atomRank: 1)
!793 = distinct !DISubprogram(name: "Port_PaceBehindUs", scope: !21, file: !21, line: 99, type: !166, scopeLine: 99, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !794, keyInstructions: true)
!794 = !{!795}
!795 = !DILocalVariable(name: "t", scope: !793, file: !21, line: 100, type: !7)
!796 = distinct !DIAssignID()
!797 = !DILocation(line: 0, scope: !769, inlinedAt: !798)
!798 = distinct !DILocation(line: 100, column: 28, scope: !793)
!799 = !DILocation(line: 73, column: 5, scope: !769, inlinedAt: !798)
!800 = !DILocation(line: 74, column: 5, scope: !769, inlinedAt: !798)
!801 = !DILocation(line: 75, column: 35, scope: !769, inlinedAt: !798)
!802 = !DILocation(line: 75, column: 42, scope: !769, inlinedAt: !798)
!803 = !DILocation(line: 75, column: 83, scope: !769, inlinedAt: !798)
!804 = !DILocation(line: 75, column: 60, scope: !769, inlinedAt: !798)
!805 = !DILocation(line: 75, column: 58, scope: !769, inlinedAt: !798, atomGroup: 2, atomRank: 2)
!806 = !DILocation(line: 76, column: 1, scope: !769, inlinedAt: !798)
!807 = !DILocation(line: 0, scope: !793)
!808 = !DILocation(line: 101, column: 12, scope: !793)
!809 = !DILocation(line: 101, column: 22, scope: !793, atomGroup: 3, atomRank: 2)
!810 = !DILocation(line: 101, column: 27, scope: !793, atomGroup: 3, atomRank: 1)
!811 = !DILocation(line: 101, column: 49, scope: !793)
!812 = !DILocation(line: 101, column: 61, scope: !793, atomGroup: 5, atomRank: 2)
!813 = !DILocation(line: 101, column: 12, scope: !793, atomGroup: 5, atomRank: 1)
!814 = !DILocation(line: 101, column: 100, scope: !793)
!815 = !DILocation(line: 101, column: 12, scope: !793, atomGroup: 6, atomRank: 2)
!816 = !DILocation(line: 101, column: 5, scope: !793, atomGroup: 6, atomRank: 1)
!817 = distinct !DISubprogram(name: "Port_GameSpeed", scope: !21, file: !21, line: 114, type: !166, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !818, keyInstructions: true)
!818 = !{!819}
!819 = !DILocalVariable(name: "v", scope: !820, file: !21, line: 116, type: !18)
!820 = distinct !DILexicalBlock(scope: !821, file: !21, line: 115, column: 28)
!821 = distinct !DILexicalBlock(scope: !817, file: !21, line: 115, column: 9)
!822 = !DILocation(line: 115, column: 9, scope: !821)
!823 = !DILocation(line: 115, column: 23, scope: !821, atomGroup: 1, atomRank: 2)
!824 = !DILocation(line: 115, column: 23, scope: !821, atomGroup: 1, atomRank: 1)
!825 = !DILocation(line: 116, column: 17, scope: !820, atomGroup: 2, atomRank: 2)
!826 = !DILocation(line: 0, scope: !820)
!827 = !DILocation(line: 117, column: 25, scope: !820, atomGroup: 4, atomRank: 1)
!828 = !DILocation(line: 117, column: 23, scope: !820, atomGroup: 3, atomRank: 1)
!829 = !DILocation(line: 118, column: 5, scope: !820)
!830 = !DILocation(line: 119, column: 12, scope: !817, atomGroup: 6, atomRank: 2)
!831 = !DILocation(line: 119, column: 5, scope: !817, atomGroup: 6, atomRank: 1)
!832 = !DISubprogram(name: "Port_Setting", scope: !21, file: !21, line: 111, type: !833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!833 = !DISubroutineType(types: !834)
!834 = !{!18, !182, !18}
!835 = distinct !DISubprogram(name: "Port_GameSpeedSet", scope: !21, file: !21, line: 121, type: !55, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !836, keyInstructions: true)
!836 = !{!837}
!837 = !DILocalVariable(name: "percent", arg: 1, scope: !835, file: !21, line: 121, type: !18)
!838 = !DILocation(line: 0, scope: !835)
!839 = !DILocation(line: 122, column: 15, scope: !835, atomGroup: 2, atomRank: 1)
!840 = !DILocation(line: 115, column: 9, scope: !821, inlinedAt: !841)
!841 = distinct !DILocation(line: 123, column: 20, scope: !842)
!842 = distinct !DILexicalBlock(scope: !835, file: !21, line: 123, column: 9)
!843 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !841, atomGroup: 1, atomRank: 2)
!844 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !841, atomGroup: 1, atomRank: 1)
!845 = !DILocation(line: 116, column: 17, scope: !820, inlinedAt: !841, atomGroup: 2, atomRank: 2)
!846 = !DILocation(line: 0, scope: !820, inlinedAt: !841)
!847 = !DILocation(line: 117, column: 25, scope: !820, inlinedAt: !841, atomGroup: 4, atomRank: 1)
!848 = !DILocation(line: 117, column: 23, scope: !820, inlinedAt: !841, atomGroup: 3, atomRank: 1)
!849 = !DILocation(line: 118, column: 5, scope: !820, inlinedAt: !841)
!850 = !DILocation(line: 119, column: 12, scope: !817, inlinedAt: !841, atomGroup: 6, atomRank: 2)
!851 = !DILocation(line: 123, column: 17, scope: !842, atomGroup: 4, atomRank: 2)
!852 = !DILocation(line: 123, column: 17, scope: !842, atomGroup: 4, atomRank: 1)
!853 = !DILocation(line: 124, column: 23, scope: !854, atomGroup: 5, atomRank: 1)
!854 = distinct !DILexicalBlock(scope: !842, file: !21, line: 123, column: 38)
!855 = !DILocation(line: 125, column: 9, scope: !854)
!856 = !DILocation(line: 126, column: 5, scope: !854)
!857 = !DILocation(line: 127, column: 1, scope: !835, atomGroup: 6, atomRank: 1)
!858 = !DISubprogram(name: "Port_SettingSave", scope: !21, file: !21, line: 112, type: !859, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!859 = !DISubroutineType(types: !860)
!860 = !{null, !182, !18}
!861 = distinct !DISubprogram(name: "Port_SpeedMilli", scope: !21, file: !21, line: 128, type: !166, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!862 = !DILocation(line: 129, column: 12, scope: !861)
!863 = !DILocation(line: 129, column: 12, scope: !861, atomGroup: 2, atomRank: 2)
!864 = !DILocation(line: 129, column: 30, scope: !861, atomGroup: 2, atomRank: 1)
!865 = !DILocation(line: 129, column: 33, scope: !861)
!866 = !DILocation(line: 129, column: 33, scope: !861, atomGroup: 3, atomRank: 2)
!867 = !DILocation(line: 129, column: 12, scope: !861, atomGroup: 3, atomRank: 1)
!868 = !DILocation(line: 129, column: 52, scope: !861)
!869 = !DILocation(line: 115, column: 9, scope: !821, inlinedAt: !870)
!870 = distinct !DILocation(line: 129, column: 75, scope: !861)
!871 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !870, atomGroup: 1, atomRank: 2)
!872 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !870, atomGroup: 1, atomRank: 1)
!873 = !DILocation(line: 116, column: 17, scope: !820, inlinedAt: !870, atomGroup: 2, atomRank: 2)
!874 = !DILocation(line: 0, scope: !820, inlinedAt: !870)
!875 = !DILocation(line: 117, column: 25, scope: !820, inlinedAt: !870, atomGroup: 4, atomRank: 1)
!876 = !DILocation(line: 117, column: 23, scope: !820, inlinedAt: !870, atomGroup: 3, atomRank: 1)
!877 = !DILocation(line: 118, column: 5, scope: !820, inlinedAt: !870)
!878 = !DILocation(line: 119, column: 12, scope: !817, inlinedAt: !870, atomGroup: 6, atomRank: 2)
!879 = !DILocation(line: 129, column: 92, scope: !861)
!880 = !DILocation(line: 129, column: 12, scope: !861, atomGroup: 1, atomRank: 2)
!881 = !DILocation(line: 129, column: 5, scope: !861, atomGroup: 1, atomRank: 1)
!882 = !DISubprogram(name: "Port_NetSession", scope: !21, file: !21, line: 109, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!883 = !DISubprogram(name: "Port_NetActive", scope: !21, file: !21, line: 110, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!884 = !DISubprogram(name: "Port_NetSpeedMilli", scope: !21, file: !21, line: 108, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!885 = distinct !DIAssignID()
!886 = !DILocation(line: 0, scope: !54)
!887 = !DILocation(line: 138, column: 9, scope: !888)
!888 = distinct !DILexicalBlock(scope: !54, file: !21, line: 138, column: 9)
!889 = !DILocation(line: 138, column: 12, scope: !888, atomGroup: 1, atomRank: 2)
!890 = !DILocation(line: 138, column: 12, scope: !888, atomGroup: 1, atomRank: 1)
!891 = !DILocation(line: 139, column: 14, scope: !892)
!892 = distinct !DILexicalBlock(scope: !888, file: !21, line: 138, column: 17)
!893 = !DILocation(line: 139, column: 36, scope: !892, atomGroup: 2, atomRank: 3)
!894 = !DILocation(line: 139, column: 36, scope: !892, atomGroup: 2, atomRank: 2)
!895 = !DILocation(line: 139, column: 12, scope: !892, atomGroup: 2, atomRank: 1)
!896 = !DILocation(line: 140, column: 5, scope: !892)
!897 = !DILocation(line: 141, column: 10, scope: !898)
!898 = distinct !DILexicalBlock(scope: !54, file: !21, line: 141, column: 9)
!899 = !DILocation(line: 141, column: 10, scope: !898, atomGroup: 3, atomRank: 2)
!900 = !DILocation(line: 141, column: 9, scope: !898, atomGroup: 3, atomRank: 1)
!901 = !DILocation(line: 0, scope: !769, inlinedAt: !902)
!902 = distinct !DILocation(line: 144, column: 9, scope: !54)
!903 = !DILocation(line: 73, column: 5, scope: !769, inlinedAt: !902)
!904 = !DILocation(line: 74, column: 5, scope: !769, inlinedAt: !902)
!905 = !DILocation(line: 75, column: 35, scope: !769, inlinedAt: !902)
!906 = !DILocation(line: 75, column: 42, scope: !769, inlinedAt: !902)
!907 = !DILocation(line: 75, column: 83, scope: !769, inlinedAt: !902)
!908 = !DILocation(line: 75, column: 60, scope: !769, inlinedAt: !902)
!909 = !DILocation(line: 75, column: 58, scope: !769, inlinedAt: !902, atomGroup: 2, atomRank: 2)
!910 = !DILocation(line: 76, column: 1, scope: !769, inlinedAt: !902)
!911 = !DILocation(line: 145, column: 9, scope: !912)
!912 = distinct !DILexicalBlock(scope: !54, file: !21, line: 145, column: 9)
!913 = !DILocation(line: 145, column: 15, scope: !912, atomGroup: 6, atomRank: 2)
!914 = !DILocation(line: 145, column: 15, scope: !912, atomGroup: 6, atomRank: 1)
!915 = !DILocation(line: 146, column: 15, scope: !916, atomGroup: 7, atomRank: 1)
!916 = distinct !DILexicalBlock(scope: !912, file: !21, line: 145, column: 21)
!917 = !DILocation(line: 147, column: 5, scope: !916)
!918 = !DILocation(line: 150, column: 18, scope: !919)
!919 = distinct !DILexicalBlock(scope: !54, file: !21, line: 148, column: 5)
!920 = !DILocation(line: 150, column: 79, scope: !919)
!921 = !DILocation(line: 150, column: 77, scope: !919)
!922 = !DILocation(line: 150, column: 86, scope: !919)
!923 = !DILocation(line: 150, column: 63, scope: !919)
!924 = !DILocation(line: 150, column: 98, scope: !919)
!925 = !DILocation(line: 150, column: 9, scope: !919)
!926 = !DILocation(line: 152, column: 1, scope: !54)
!927 = !DILocation(line: 152, column: 1, scope: !54, atomGroup: 8, atomRank: 1)
!928 = !DISubprogram(name: "getenv", scope: !929, file: !929, line: 441, type: !930, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!929 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!930 = !DISubroutineType(types: !931)
!931 = !{!34, !182}
!932 = distinct !DISubprogram(name: "fprintf", scope: !125, file: !125, line: 343, type: !933, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !935, keyInstructions: true)
!933 = !DISubroutineType(cc: DW_CC_nocall, types: !934)
!934 = !{!18, !123, !182, null}
!935 = !{!936, !937, !938, !939}
!936 = !DILocalVariable(name: "__stream", arg: 1, scope: !932, file: !125, line: 343, type: !123)
!937 = !DILocalVariable(name: "__format", arg: 2, scope: !932, file: !125, line: 343, type: !182)
!938 = !DILocalVariable(name: "__retval", scope: !932, file: !125, line: 345, type: !18)
!939 = !DILocalVariable(name: "__local_argv", scope: !932, file: !125, line: 346, type: !940)
!940 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !21, baseType: !34)
!941 = distinct !DIAssignID()
!942 = !DILocation(line: 0, scope: !932)
!943 = !DILocation(line: 346, column: 3, scope: !932)
!944 = !DILocation(line: 346, column: 35, scope: !932)
!945 = !DILocation(line: 347, column: 52, scope: !932)
!946 = !DILocation(line: 347, column: 14, scope: !932, atomGroup: 1, atomRank: 2)
!947 = !DILocation(line: 348, column: 3, scope: !932)
!948 = !DILocation(line: 350, column: 1, scope: !932)
!949 = !DILocation(line: 349, column: 3, scope: !932, atomGroup: 3, atomRank: 1)
!950 = !DISubprogram(name: "__acrt_iob_func", scope: !125, file: !125, line: 80, type: !951, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!951 = !DISubroutineType(types: !952)
!952 = !{!123, !10}
!953 = distinct !DISubprogram(name: "Port_BlankNs", scope: !21, file: !21, line: 158, type: !770, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!954 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !955)
!955 = distinct !DILocation(line: 158, column: 93, scope: !953)
!956 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !955, atomGroup: 2, atomRank: 2)
!957 = !DILocation(line: 129, column: 30, scope: !861, inlinedAt: !955, atomGroup: 2, atomRank: 1)
!958 = !DILocation(line: 129, column: 33, scope: !861, inlinedAt: !955)
!959 = !DILocation(line: 129, column: 33, scope: !861, inlinedAt: !955, atomGroup: 3, atomRank: 2)
!960 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !955, atomGroup: 3, atomRank: 1)
!961 = !DILocation(line: 129, column: 52, scope: !861, inlinedAt: !955)
!962 = !DILocation(line: 115, column: 9, scope: !821, inlinedAt: !963)
!963 = distinct !DILocation(line: 129, column: 75, scope: !861, inlinedAt: !955)
!964 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !963, atomGroup: 1, atomRank: 2)
!965 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !963, atomGroup: 1, atomRank: 1)
!966 = !DILocation(line: 116, column: 17, scope: !820, inlinedAt: !963, atomGroup: 2, atomRank: 2)
!967 = !DILocation(line: 0, scope: !820, inlinedAt: !963)
!968 = !DILocation(line: 117, column: 25, scope: !820, inlinedAt: !963, atomGroup: 4, atomRank: 1)
!969 = !DILocation(line: 117, column: 23, scope: !820, inlinedAt: !963, atomGroup: 3, atomRank: 1)
!970 = !DILocation(line: 118, column: 5, scope: !820, inlinedAt: !963)
!971 = !DILocation(line: 119, column: 12, scope: !817, inlinedAt: !963, atomGroup: 6, atomRank: 2)
!972 = !DILocation(line: 129, column: 92, scope: !861, inlinedAt: !955)
!973 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !955, atomGroup: 1, atomRank: 2)
!974 = !DILocation(line: 158, column: 73, scope: !953)
!975 = !DILocation(line: 158, column: 71, scope: !953, atomGroup: 1, atomRank: 2)
!976 = !DILocation(line: 158, column: 41, scope: !953, atomGroup: 1, atomRank: 1)
!977 = distinct !DISubprogram(name: "Port_LateInput", scope: !21, file: !21, line: 243, type: !166, scopeLine: 243, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!978 = !DILocation(line: 244, column: 9, scope: !979)
!979 = distinct !DILexicalBlock(scope: !977, file: !21, line: 244, column: 9)
!980 = !DILocation(line: 244, column: 17, scope: !979, atomGroup: 1, atomRank: 2)
!981 = !DILocation(line: 244, column: 17, scope: !979, atomGroup: 1, atomRank: 1)
!982 = !DILocation(line: 245, column: 19, scope: !983)
!983 = distinct !DILexicalBlock(scope: !979, file: !21, line: 244, column: 22)
!984 = !DILocation(line: 245, column: 44, scope: !983, atomGroup: 3, atomRank: 2)
!985 = !DILocation(line: 245, column: 19, scope: !983, atomGroup: 3, atomRank: 1)
!986 = !DILocation(line: 245, column: 66, scope: !983)
!987 = !DILocation(line: 245, column: 61, scope: !983)
!988 = !DILocation(line: 245, column: 99, scope: !983)
!989 = !DILocation(line: 245, scope: !983)
!990 = !DILocation(line: 245, column: 17, scope: !983, atomGroup: 2, atomRank: 1)
!991 = !DILocation(line: 246, column: 5, scope: !983)
!992 = !DILocation(line: 247, column: 12, scope: !977, atomGroup: 4, atomRank: 2)
!993 = !DILocation(line: 247, column: 5, scope: !977, atomGroup: 4, atomRank: 1)
!994 = !DISubprogram(name: "atoi", scope: !929, file: !929, line: 428, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!995 = distinct !DISubprogram(name: "Port_LateInputSet", scope: !21, file: !21, line: 250, type: !55, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !996, keyInstructions: true)
!996 = !{!997}
!997 = !DILocalVariable(name: "on", arg: 1, scope: !995, file: !21, line: 250, type: !18)
!998 = !DILocation(line: 0, scope: !995)
!999 = !DILocation(line: 252, column: 18, scope: !995, atomGroup: 1, atomRank: 3)
!1000 = !DILocation(line: 252, column: 18, scope: !995, atomGroup: 1, atomRank: 2)
!1001 = !DILocation(line: 252, column: 13, scope: !995, atomGroup: 1, atomRank: 1)
!1002 = !DILocation(line: 253, column: 5, scope: !995)
!1003 = !DILocation(line: 254, column: 1, scope: !995, atomGroup: 2, atomRank: 1)
!1004 = !DILocation(line: 272, column: 5, scope: !91)
!1005 = !DILocation(line: 276, column: 9, scope: !1006)
!1006 = distinct !DILexicalBlock(scope: !91, file: !21, line: 273, column: 5)
!1007 = !DILocation(line: 280, column: 9, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !91, file: !21, line: 278, column: 5)
!1009 = !DILocation(line: 286, column: 20, scope: !96, atomGroup: 1, atomRank: 2)
!1010 = !DILocation(line: 0, scope: !96)
!1011 = !DILocation(line: 288, column: 21, scope: !96, atomGroup: 2, atomRank: 2)
!1012 = !DILocation(line: 289, column: 13, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !96, file: !21, line: 289, column: 13)
!1014 = !DILocation(line: 289, column: 13, scope: !1013, atomGroup: 3, atomRank: 2)
!1015 = !DILocation(line: 289, column: 31, scope: !1013, atomGroup: 3, atomRank: 1)
!1016 = !DILocation(line: 290, column: 26, scope: !1017, atomGroup: 6, atomRank: 2)
!1017 = distinct !DILexicalBlock(scope: !1013, file: !21, line: 289, column: 41)
!1018 = !DILocation(line: 290, column: 31, scope: !1017, atomGroup: 6, atomRank: 1)
!1019 = !DILocation(line: 290, column: 31, scope: !1017, atomGroup: 5, atomRank: 2)
!1020 = !DILocation(line: 290, column: 24, scope: !1017, atomGroup: 5, atomRank: 1)
!1021 = !DILocation(line: 291, column: 9, scope: !1017)
!1022 = !DILocation(line: 297, column: 26, scope: !99)
!1023 = !DILocation(line: 297, column: 26, scope: !99, atomGroup: 8, atomRank: 2)
!1024 = !DILocation(line: 297, column: 42, scope: !99, atomGroup: 8, atomRank: 1)
!1025 = !DILocation(line: 297, column: 45, scope: !99)
!1026 = !DILocation(line: 297, column: 65, scope: !99, atomGroup: 9, atomRank: 2)
!1027 = !DILocation(line: 297, column: 81, scope: !99, atomGroup: 9, atomRank: 1)
!1028 = !DILocation(line: 297, column: 84, scope: !99)
!1029 = !DILocation(line: 297, column: 107, scope: !99, atomGroup: 10, atomRank: 2)
!1030 = !DILocation(line: 300, column: 23, scope: !1031, atomGroup: 12, atomRank: 1)
!1031 = distinct !DILexicalBlock(scope: !99, file: !21, line: 300, column: 17)
!1032 = !DILocation(line: 0, scope: !99)
!1033 = !DILocation(line: 244, column: 9, scope: !979, inlinedAt: !1034)
!1034 = distinct !DILocation(line: 300, column: 26, scope: !1031)
!1035 = !DILocation(line: 244, column: 17, scope: !979, inlinedAt: !1034, atomGroup: 1, atomRank: 2)
!1036 = !DILocation(line: 244, column: 17, scope: !979, inlinedAt: !1034, atomGroup: 1, atomRank: 1)
!1037 = !DILocation(line: 245, column: 19, scope: !983, inlinedAt: !1034)
!1038 = !DILocation(line: 245, column: 44, scope: !983, inlinedAt: !1034, atomGroup: 3, atomRank: 2)
!1039 = !DILocation(line: 245, column: 19, scope: !983, inlinedAt: !1034, atomGroup: 3, atomRank: 1)
!1040 = !DILocation(line: 245, column: 66, scope: !983, inlinedAt: !1034)
!1041 = !DILocation(line: 245, column: 61, scope: !983, inlinedAt: !1034)
!1042 = !DILocation(line: 245, column: 99, scope: !983, inlinedAt: !1034)
!1043 = !DILocation(line: 245, scope: !983, inlinedAt: !1034)
!1044 = !DILocation(line: 245, column: 17, scope: !983, inlinedAt: !1034, atomGroup: 2, atomRank: 1)
!1045 = !DILocation(line: 246, column: 5, scope: !983, inlinedAt: !1034)
!1046 = !DILocation(line: 247, column: 12, scope: !977, inlinedAt: !1034, atomGroup: 4, atomRank: 2)
!1047 = !DILocation(line: 300, column: 26, scope: !1031, atomGroup: 13, atomRank: 2)
!1048 = !DILocation(line: 300, column: 43, scope: !1031, atomGroup: 13, atomRank: 1)
!1049 = !DILocation(line: 300, column: 47, scope: !1031)
!1050 = !DILocation(line: 300, column: 47, scope: !1031, atomGroup: 14, atomRank: 2)
!1051 = !DILocation(line: 300, column: 65, scope: !1031, atomGroup: 14, atomRank: 1)
!1052 = !DILocation(line: 305, column: 26, scope: !1053, atomGroup: 17, atomRank: 2)
!1053 = distinct !DILexicalBlock(scope: !1031, file: !21, line: 300, column: 100)
!1054 = !DILocation(line: 305, column: 26, scope: !1053, atomGroup: 17, atomRank: 1)
!1055 = !DILocation(line: 306, column: 13, scope: !1053)
!1056 = !DILocation(line: 307, column: 17, scope: !1057)
!1057 = distinct !DILexicalBlock(scope: !1058, file: !21, line: 307, column: 17)
!1058 = distinct !DILexicalBlock(scope: !1031, file: !21, line: 306, column: 20)
!1059 = !DILocation(line: 307, column: 17, scope: !1057, atomGroup: 18, atomRank: 2)
!1060 = !DILocation(line: 307, column: 33, scope: !1057, atomGroup: 18, atomRank: 1)
!1061 = !DILocation(line: 308, column: 17, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !1057, file: !21, line: 307, column: 53)
!1063 = !DILocation(line: 309, column: 13, scope: !1062)
!1064 = !DILocation(line: 310, column: 17, scope: !1065, atomGroup: 21, atomRank: 1)
!1065 = distinct !DILexicalBlock(scope: !1058, file: !21, line: 310, column: 17)
!1066 = !DILocation(line: 311, column: 17, scope: !1067)
!1067 = distinct !DILexicalBlock(scope: !1065, file: !21, line: 310, column: 24)
!1068 = !DILocation(line: 312, column: 13, scope: !1067)
!1069 = !DILocation(line: 314, column: 17, scope: !1070)
!1070 = distinct !DILexicalBlock(scope: !99, file: !21, line: 314, column: 17)
!1071 = !DILocation(line: 314, column: 17, scope: !1070, atomGroup: 22, atomRank: 2)
!1072 = !DILocation(line: 314, column: 33, scope: !1070, atomGroup: 22, atomRank: 1)
!1073 = !DILocation(line: 315, column: 17, scope: !1074)
!1074 = distinct !DILexicalBlock(scope: !1070, file: !21, line: 314, column: 53)
!1075 = !DILocation(line: 316, column: 13, scope: !1074)
!1076 = !DILocation(line: 321, column: 9, scope: !1077)
!1077 = distinct !DILexicalBlock(scope: !91, file: !21, line: 319, column: 5)
!1078 = !DILocation(line: 0, scope: !101)
!1079 = !DILocation(line: 327, column: 14, scope: !1080)
!1080 = distinct !DILexicalBlock(scope: !101, file: !21, line: 327, column: 14)
!1081 = !DILocation(line: 327, column: 21, scope: !1080, atomGroup: 26, atomRank: 2)
!1082 = !DILocation(line: 327, column: 21, scope: !1080, atomGroup: 26, atomRank: 1)
!1083 = !DILocation(line: 327, column: 32, scope: !1080)
!1084 = !DILocation(line: 327, column: 57, scope: !1080, atomGroup: 27, atomRank: 3)
!1085 = !DILocation(line: 327, column: 57, scope: !1080, atomGroup: 27, atomRank: 2)
!1086 = !DILocation(line: 327, column: 31, scope: !1080, atomGroup: 27, atomRank: 1)
!1087 = !DILocation(line: 327, column: 24, scope: !1080)
!1088 = !DILocation(line: 328, column: 14, scope: !1089)
!1089 = distinct !DILexicalBlock(scope: !101, file: !21, line: 328, column: 14)
!1090 = !DILocation(line: 328, column: 14, scope: !1089, atomGroup: 28, atomRank: 2)
!1091 = !DILocation(line: 328, column: 14, scope: !1089, atomGroup: 28, atomRank: 1)
!1092 = !DILocation(line: 328, column: 28, scope: !1089, atomGroup: 29, atomRank: 2)
!1093 = !DILocation(line: 328, column: 22, scope: !1089)
!1094 = !DILocation(line: 329, column: 11, scope: !101)
!1095 = !DILocation(line: 330, column: 14, scope: !1096)
!1096 = distinct !DILexicalBlock(scope: !101, file: !21, line: 330, column: 14)
!1097 = !DILocation(line: 330, column: 14, scope: !1096, atomGroup: 30, atomRank: 2)
!1098 = !DILocation(line: 330, column: 14, scope: !1096, atomGroup: 30, atomRank: 1)
!1099 = !DILocation(line: 330, column: 31, scope: !1100)
!1100 = distinct !DILexicalBlock(scope: !1096, file: !21, line: 330, column: 22)
!1101 = !DILocation(line: 330, column: 47, scope: !1100, atomGroup: 31, atomRank: 2)
!1102 = !DILocation(line: 330, column: 59, scope: !1100)
!1103 = !DILocation(line: 330, column: 59, scope: !1100, atomGroup: 32, atomRank: 2)
!1104 = !DILocation(line: 330, column: 59, scope: !1100, atomGroup: 32, atomRank: 1)
!1105 = !DILocation(line: 330, column: 80, scope: !1106)
!1106 = distinct !DILexicalBlock(scope: !1100, file: !21, line: 330, column: 72)
!1107 = !DILocation(line: 330, column: 79, scope: !1106, atomGroup: 33, atomRank: 2)
!1108 = !DILocation(line: 330, column: 79, scope: !1106, atomGroup: 33, atomRank: 1)
!1109 = !DILocation(line: 330, column: 89, scope: !1106, atomGroup: 34, atomRank: 1)
!1110 = !DILocation(line: 330, column: 85, scope: !1106)
!1111 = !DILocation(line: 331, column: 15, scope: !1112)
!1112 = distinct !DILexicalBlock(scope: !1100, file: !21, line: 331, column: 15)
!1113 = !DILocation(line: 331, column: 15, scope: !1112, atomGroup: 35, atomRank: 2)
!1114 = !DILocation(line: 331, column: 15, scope: !1112, atomGroup: 35, atomRank: 1)
!1115 = !DILocation(line: 331, column: 24, scope: !1112, atomGroup: 36, atomRank: 2)
!1116 = !DILocation(line: 331, column: 24, scope: !1112, atomGroup: 36, atomRank: 1)
!1117 = !DILocation(line: 331, column: 40, scope: !1118)
!1118 = distinct !DILexicalBlock(scope: !1112, file: !21, line: 331, column: 30)
!1119 = !DILocation(line: 331, column: 158, scope: !1118)
!1120 = !DILocation(line: 331, column: 164, scope: !1118)
!1121 = !DILocation(line: 331, column: 163, scope: !1118)
!1122 = !DILocation(line: 331, column: 171, scope: !1118)
!1123 = !DILocation(line: 331, column: 199, scope: !1118)
!1124 = !DILocation(line: 331, column: 203, scope: !1118)
!1125 = !DILocation(line: 331, column: 31, scope: !1118)
!1126 = !DILocation(line: 331, column: 226, scope: !1118, atomGroup: 37, atomRank: 1)
!1127 = !DILocation(line: 331, column: 239, scope: !1118, atomGroup: 39, atomRank: 1)
!1128 = !DILocation(line: 331, column: 234, scope: !1118, atomGroup: 38, atomRank: 1)
!1129 = !DILocation(line: 331, column: 242, scope: !1118)
!1130 = !DILocation(line: 338, column: 14, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1132, file: !21, line: 338, column: 13)
!1132 = distinct !DILexicalBlock(scope: !91, file: !21, line: 334, column: 5)
!1133 = !DILocation(line: 338, column: 13, scope: !1131, atomGroup: 40, atomRank: 1)
!1134 = !DILocation(line: 339, column: 19, scope: !1135, atomGroup: 41, atomRank: 1)
!1135 = distinct !DILexicalBlock(scope: !1131, file: !21, line: 338, column: 21)
!1136 = !DILocation(line: 340, column: 21, scope: !1135)
!1137 = !DILocation(line: 340, column: 45, scope: !1135, atomGroup: 43, atomRank: 2)
!1138 = !DILocation(line: 340, column: 21, scope: !1135, atomGroup: 43, atomRank: 1)
!1139 = !DILocation(line: 340, column: 68, scope: !1135)
!1140 = !DILocation(line: 340, column: 62, scope: !1135)
!1141 = !DILocation(line: 340, column: 21, scope: !1135, atomGroup: 42, atomRank: 2)
!1142 = !DILocation(line: 340, column: 19, scope: !1135, atomGroup: 42, atomRank: 1)
!1143 = !DILocation(line: 341, column: 9, scope: !1135)
!1144 = !DILocation(line: 342, column: 13, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1132, file: !21, line: 342, column: 13)
!1146 = !DILocation(line: 342, column: 19, scope: !1145, atomGroup: 44, atomRank: 2)
!1147 = !DILocation(line: 342, column: 19, scope: !1145, atomGroup: 44, atomRank: 1)
!1148 = !DILocation(line: 343, column: 13, scope: !1149)
!1149 = distinct !DILexicalBlock(scope: !1145, file: !21, line: 342, column: 35)
!1150 = !DILocation(line: 344, column: 20, scope: !1149)
!1151 = !DILocation(line: 344, column: 13, scope: !1149)
!1152 = !DILocation(line: 345, column: 9, scope: !1149)
!1153 = !DILocation(line: 347, column: 5, scope: !91)
!1154 = !DILocation(line: 348, column: 17, scope: !91)
!1155 = !DILocation(line: 348, column: 17, scope: !91, atomGroup: 45, atomRank: 2)
!1156 = !DILocation(line: 348, column: 17, scope: !91, atomGroup: 45, atomRank: 1)
!1157 = !DILocation(line: 351, column: 14, scope: !1158)
!1158 = distinct !DILexicalBlock(scope: !1159, file: !21, line: 351, column: 13)
!1159 = distinct !DILexicalBlock(scope: !91, file: !21, line: 349, column: 5)
!1160 = !DILocation(line: 351, column: 14, scope: !1158, atomGroup: 46, atomRank: 2)
!1161 = !DILocation(line: 351, column: 13, scope: !1158, atomGroup: 46, atomRank: 1)
!1162 = !DILocation(line: 352, column: 28, scope: !1163)
!1163 = distinct !DILexicalBlock(scope: !1158, file: !21, line: 351, column: 26)
!1164 = !DILocation(line: 352, column: 28, scope: !1163, atomGroup: 47, atomRank: 2)
!1165 = !DILocation(line: 352, column: 28, scope: !1163, atomGroup: 47, atomRank: 1)
!1166 = !DILocation(line: 353, column: 9, scope: !1163)
!1167 = !DILocation(line: 357, column: 9, scope: !1168)
!1168 = distinct !DILexicalBlock(scope: !91, file: !21, line: 355, column: 5)
!1169 = !DILocation(line: 362, column: 9, scope: !1170)
!1170 = distinct !DILexicalBlock(scope: !91, file: !21, line: 359, column: 5)
!1171 = !DILocation(line: 363, column: 23, scope: !1170)
!1172 = !DILocation(line: 363, column: 9, scope: !1170)
!1173 = !DILocation(line: 365, column: 16, scope: !91)
!1174 = !DILocation(line: 365, column: 5, scope: !91)
!1175 = !DILocation(line: 366, column: 9, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !91, file: !21, line: 366, column: 9)
!1177 = !DILocation(line: 366, column: 23, scope: !1176, atomGroup: 48, atomRank: 2)
!1178 = !DILocation(line: 366, column: 23, scope: !1176, atomGroup: 48, atomRank: 1)
!1179 = !DILocation(line: 367, column: 9, scope: !1180)
!1180 = distinct !DILexicalBlock(scope: !1176, file: !21, line: 366, column: 39)
!1181 = !DILocation(line: 368, column: 5, scope: !1180)
!1182 = !DILocation(line: 369, column: 1, scope: !91, atomGroup: 49, atomRank: 1)
!1183 = !DISubprogram(name: "Port_SessionPoll", scope: !21, file: !21, line: 274, type: !92, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1184 = !DISubprogram(name: "Port_LobbyAuto", scope: !21, file: !21, line: 279, type: !92, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1185 = !DISubprogram(name: "Port_NetWarp", scope: !21, file: !21, line: 284, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1186 = !DISubprogram(name: "Port_NetResim", scope: !21, file: !21, line: 287, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1187 = !DISubprogram(name: "GsGpu_Enabled", scope: !21, file: !21, line: 69, type: !166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1188 = !DISubprogram(name: "GsGpu_InterpPump", scope: !21, file: !21, line: 295, type: !505, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1189 = distinct !DIAssignID()
!1190 = distinct !DIAssignID()
!1191 = distinct !DIAssignID()
!1192 = !DILocation(line: 0, scope: !769, inlinedAt: !1193)
!1193 = distinct !DILocation(line: 162, column: 28, scope: !570)
!1194 = !DILocation(line: 73, column: 5, scope: !769, inlinedAt: !1193)
!1195 = !DILocation(line: 74, column: 5, scope: !769, inlinedAt: !1193)
!1196 = !DILocation(line: 75, column: 35, scope: !769, inlinedAt: !1193)
!1197 = !DILocation(line: 75, column: 42, scope: !769, inlinedAt: !1193)
!1198 = !DILocation(line: 75, column: 83, scope: !769, inlinedAt: !1193)
!1199 = !DILocation(line: 75, column: 60, scope: !769, inlinedAt: !1193)
!1200 = !DILocation(line: 75, column: 58, scope: !769, inlinedAt: !1193, atomGroup: 2, atomRank: 2)
!1201 = !DILocation(line: 171, column: 24, scope: !1202, atomGroup: 6, atomRank: 1)
!1202 = distinct !DILexicalBlock(scope: !570, file: !21, line: 171, column: 9)
!1203 = !DILocation(line: 76, column: 1, scope: !769, inlinedAt: !1193)
!1204 = !DILocation(line: 0, scope: !570)
!1205 = !DILocation(line: 164, column: 9, scope: !1206)
!1206 = distinct !DILexicalBlock(scope: !570, file: !21, line: 164, column: 9)
!1207 = !DILocation(line: 164, column: 26, scope: !1206, atomGroup: 2, atomRank: 2)
!1208 = !DILocation(line: 171, column: 9, scope: !1202)
!1209 = !DILocation(line: 164, column: 26, scope: !1206, atomGroup: 2, atomRank: 1)
!1210 = !DILocation(line: 165, column: 23, scope: !1211, atomGroup: 3, atomRank: 2)
!1211 = distinct !DILexicalBlock(scope: !1212, file: !21, line: 165, column: 13)
!1212 = distinct !DILexicalBlock(scope: !1206, file: !21, line: 164, column: 32)
!1213 = !DILocation(line: 165, column: 23, scope: !1211, atomGroup: 3, atomRank: 1)
!1214 = !DILocation(line: 166, column: 26, scope: !1215)
!1215 = distinct !DILexicalBlock(scope: !1211, file: !21, line: 165, column: 29)
!1216 = !DILocation(line: 166, column: 23, scope: !1215, atomGroup: 4, atomRank: 2)
!1217 = !DILocation(line: 166, column: 23, scope: !1215, atomGroup: 4, atomRank: 1)
!1218 = !DILocation(line: 167, column: 9, scope: !1215)
!1219 = !DILocation(line: 168, column: 26, scope: !1212, atomGroup: 5, atomRank: 1)
!1220 = !DILocation(line: 169, column: 5, scope: !1212)
!1221 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1222)
!1222 = distinct !DILocation(line: 178, column: 67, scope: !1223)
!1223 = distinct !DILexicalBlock(scope: !1202, file: !21, line: 171, column: 75)
!1224 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1222, atomGroup: 2, atomRank: 2)
!1225 = !DILocation(line: 129, column: 30, scope: !861, inlinedAt: !1222, atomGroup: 2, atomRank: 1)
!1226 = !DILocation(line: 129, column: 33, scope: !861, inlinedAt: !1222)
!1227 = !DILocation(line: 129, column: 33, scope: !861, inlinedAt: !1222, atomGroup: 3, atomRank: 2)
!1228 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1222, atomGroup: 3, atomRank: 1)
!1229 = !DILocation(line: 129, column: 52, scope: !861, inlinedAt: !1222)
!1230 = !DILocation(line: 115, column: 9, scope: !821, inlinedAt: !1231)
!1231 = distinct !DILocation(line: 129, column: 75, scope: !861, inlinedAt: !1222)
!1232 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !1231, atomGroup: 1, atomRank: 2)
!1233 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !1231, atomGroup: 1, atomRank: 1)
!1234 = !DILocation(line: 116, column: 17, scope: !820, inlinedAt: !1231, atomGroup: 2, atomRank: 2)
!1235 = !DILocation(line: 0, scope: !820, inlinedAt: !1231)
!1236 = !DILocation(line: 117, column: 25, scope: !820, inlinedAt: !1231, atomGroup: 4, atomRank: 1)
!1237 = !DILocation(line: 117, column: 23, scope: !820, inlinedAt: !1231, atomGroup: 3, atomRank: 1)
!1238 = !DILocation(line: 118, column: 5, scope: !820, inlinedAt: !1231)
!1239 = !DILocation(line: 119, column: 12, scope: !817, inlinedAt: !1231, atomGroup: 6, atomRank: 2)
!1240 = !DILocation(line: 129, column: 92, scope: !861, inlinedAt: !1222)
!1241 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1222, atomGroup: 1, atomRank: 2)
!1242 = !DILocation(line: 178, column: 47, scope: !1223)
!1243 = !DILocation(line: 178, column: 45, scope: !1223)
!1244 = !DILocation(line: 178, column: 19, scope: !1223)
!1245 = !DILocation(line: 178, column: 19, scope: !1223, atomGroup: 10, atomRank: 2)
!1246 = !DILocation(line: 178, column: 19, scope: !1223, atomGroup: 10, atomRank: 1)
!1247 = !DILocation(line: 179, column: 18, scope: !1223)
!1248 = !DILocation(line: 179, column: 18, scope: !1223, atomGroup: 11, atomRank: 2)
!1249 = !DILocation(line: 179, column: 18, scope: !1223, atomGroup: 11, atomRank: 1)
!1250 = !DILocation(line: 180, column: 5, scope: !1223)
!1251 = !DILocation(line: 180, column: 30, scope: !1252, atomGroup: 12, atomRank: 1)
!1252 = distinct !DILexicalBlock(scope: !1202, file: !21, line: 180, column: 16)
!1253 = !DILocation(line: 185, column: 14, scope: !1254)
!1254 = distinct !DILexicalBlock(scope: !1255, file: !21, line: 185, column: 13)
!1255 = distinct !DILexicalBlock(scope: !1252, file: !21, line: 180, column: 63)
!1256 = !DILocation(line: 185, column: 13, scope: !1254, atomGroup: 14, atomRank: 1)
!1257 = !DILocation(line: 186, column: 19, scope: !1258, atomGroup: 15, atomRank: 1)
!1258 = distinct !DILexicalBlock(scope: !1254, file: !21, line: 185, column: 21)
!1259 = !DILocation(line: 187, column: 13, scope: !1258)
!1260 = !DILocation(line: 189, column: 13, scope: !1261)
!1261 = distinct !DILexicalBlock(scope: !1255, file: !21, line: 189, column: 13)
!1262 = !DILocation(line: 189, column: 23, scope: !1261)
!1263 = !DILocation(line: 188, column: 9, scope: !1258)
!1264 = !DILocation(line: 189, column: 27, scope: !1261, atomGroup: 16, atomRank: 2)
!1265 = !DILocation(line: 189, column: 27, scope: !1261, atomGroup: 16, atomRank: 1)
!1266 = !DILocation(line: 190, column: 42, scope: !1267)
!1267 = distinct !DILexicalBlock(scope: !1261, file: !21, line: 189, column: 41)
!1268 = !DILocation(line: 190, column: 56, scope: !1267)
!1269 = !DILocation(line: 190, column: 19, scope: !1267)
!1270 = !DILocation(line: 190, column: 13, scope: !1267)
!1271 = !DILocation(line: 191, column: 9, scope: !1267)
!1272 = !DILocation(line: 0, scope: !769, inlinedAt: !1273)
!1273 = distinct !DILocation(line: 192, column: 16, scope: !1255)
!1274 = !DILocation(line: 73, column: 5, scope: !769, inlinedAt: !1273)
!1275 = !DILocation(line: 74, column: 5, scope: !769, inlinedAt: !1273)
!1276 = !DILocation(line: 75, column: 35, scope: !769, inlinedAt: !1273)
!1277 = !DILocation(line: 75, column: 42, scope: !769, inlinedAt: !1273)
!1278 = !DILocation(line: 75, column: 83, scope: !769, inlinedAt: !1273)
!1279 = !DILocation(line: 75, column: 60, scope: !769, inlinedAt: !1273)
!1280 = !DILocation(line: 75, column: 58, scope: !769, inlinedAt: !1273, atomGroup: 50, atomRank: 2)
!1281 = !DILocation(line: 76, column: 1, scope: !769, inlinedAt: !1273)
!1282 = !DILocation(line: 192, column: 27, scope: !1255)
!1283 = !DILocation(line: 192, column: 25, scope: !1255, atomGroup: 51, atomRank: 1)
!1284 = !DILocation(line: 192, column: 9, scope: !1255, atomGroup: 52, atomRank: 1)
!1285 = !DILocation(line: 193, column: 13, scope: !1286)
!1286 = distinct !DILexicalBlock(scope: !1255, file: !21, line: 192, column: 38)
!1287 = !DILocation(line: 75, column: 58, scope: !769, inlinedAt: !1273, atomGroup: 2, atomRank: 2)
!1288 = !DILocation(line: 192, column: 25, scope: !1255, atomGroup: 17, atomRank: 1)
!1289 = !DILocation(line: 192, column: 9, scope: !1255, atomGroup: 18, atomRank: 1)
!1290 = distinct !{!1290, !1291, !1292}
!1291 = !DILocation(line: 192, column: 9, scope: !1255)
!1292 = !DILocation(line: 194, column: 9, scope: !1255)
!1293 = !DILocation(line: 0, scope: !769, inlinedAt: !1294)
!1294 = distinct !DILocation(line: 200, column: 17, scope: !1255)
!1295 = !DILocation(line: 73, column: 5, scope: !769, inlinedAt: !1294)
!1296 = !DILocation(line: 74, column: 5, scope: !769, inlinedAt: !1294)
!1297 = !DILocation(line: 75, column: 35, scope: !769, inlinedAt: !1294)
!1298 = !DILocation(line: 75, column: 42, scope: !769, inlinedAt: !1294)
!1299 = !DILocation(line: 75, column: 83, scope: !769, inlinedAt: !1294)
!1300 = !DILocation(line: 75, column: 60, scope: !769, inlinedAt: !1294)
!1301 = !DILocation(line: 75, column: 58, scope: !769, inlinedAt: !1294, atomGroup: 2, atomRank: 2)
!1302 = !DILocation(line: 76, column: 1, scope: !769, inlinedAt: !1294)
!1303 = !DILocation(line: 201, column: 31, scope: !1255)
!1304 = !DILocation(line: 201, column: 22, scope: !1255)
!1305 = !DILocation(line: 201, column: 22, scope: !1255, atomGroup: 20, atomRank: 2)
!1306 = !DILocation(line: 201, column: 22, scope: !1255, atomGroup: 20, atomRank: 1)
!1307 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 202, column: 67, scope: !1255)
!1309 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1308, atomGroup: 2, atomRank: 2)
!1310 = !DILocation(line: 129, column: 30, scope: !861, inlinedAt: !1308, atomGroup: 2, atomRank: 1)
!1311 = !DILocation(line: 129, column: 33, scope: !861, inlinedAt: !1308)
!1312 = !DILocation(line: 129, column: 33, scope: !861, inlinedAt: !1308, atomGroup: 3, atomRank: 2)
!1313 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1308, atomGroup: 3, atomRank: 1)
!1314 = !DILocation(line: 129, column: 52, scope: !861, inlinedAt: !1308)
!1315 = !DILocation(line: 115, column: 9, scope: !821, inlinedAt: !1316)
!1316 = distinct !DILocation(line: 129, column: 75, scope: !861, inlinedAt: !1308)
!1317 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !1316, atomGroup: 1, atomRank: 2)
!1318 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !1316, atomGroup: 1, atomRank: 1)
!1319 = !DILocation(line: 116, column: 17, scope: !820, inlinedAt: !1316, atomGroup: 2, atomRank: 2)
!1320 = !DILocation(line: 0, scope: !820, inlinedAt: !1316)
!1321 = !DILocation(line: 117, column: 25, scope: !820, inlinedAt: !1316, atomGroup: 4, atomRank: 1)
!1322 = !DILocation(line: 117, column: 23, scope: !820, inlinedAt: !1316, atomGroup: 3, atomRank: 1)
!1323 = !DILocation(line: 118, column: 5, scope: !820, inlinedAt: !1316)
!1324 = !DILocation(line: 119, column: 12, scope: !817, inlinedAt: !1316, atomGroup: 6, atomRank: 2)
!1325 = !DILocation(line: 129, column: 92, scope: !861, inlinedAt: !1308)
!1326 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1308, atomGroup: 1, atomRank: 2)
!1327 = !DILocation(line: 202, column: 47, scope: !1255)
!1328 = !DILocation(line: 202, column: 45, scope: !1255)
!1329 = !DILocation(line: 202, column: 19, scope: !1255)
!1330 = !DILocation(line: 202, column: 19, scope: !1255, atomGroup: 21, atomRank: 2)
!1331 = !DILocation(line: 202, column: 19, scope: !1255, atomGroup: 21, atomRank: 1)
!1332 = !DILocation(line: 203, column: 5, scope: !1255)
!1333 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1334)
!1334 = distinct !DILocation(line: 205, column: 70, scope: !1335)
!1335 = distinct !DILexicalBlock(scope: !1252, file: !21, line: 203, column: 12)
!1336 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1334, atomGroup: 2, atomRank: 2)
!1337 = !DILocation(line: 129, column: 30, scope: !861, inlinedAt: !1334, atomGroup: 2, atomRank: 1)
!1338 = !DILocation(line: 129, column: 33, scope: !861, inlinedAt: !1334)
!1339 = !DILocation(line: 129, column: 33, scope: !861, inlinedAt: !1334, atomGroup: 3, atomRank: 2)
!1340 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1334, atomGroup: 3, atomRank: 1)
!1341 = !DILocation(line: 129, column: 52, scope: !861, inlinedAt: !1334)
!1342 = !DILocation(line: 115, column: 9, scope: !821, inlinedAt: !1343)
!1343 = distinct !DILocation(line: 129, column: 75, scope: !861, inlinedAt: !1334)
!1344 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !1343, atomGroup: 1, atomRank: 2)
!1345 = !DILocation(line: 115, column: 23, scope: !821, inlinedAt: !1343, atomGroup: 1, atomRank: 1)
!1346 = !DILocation(line: 116, column: 17, scope: !820, inlinedAt: !1343, atomGroup: 2, atomRank: 2)
!1347 = !DILocation(line: 0, scope: !820, inlinedAt: !1343)
!1348 = !DILocation(line: 117, column: 25, scope: !820, inlinedAt: !1343, atomGroup: 4, atomRank: 1)
!1349 = !DILocation(line: 117, column: 23, scope: !820, inlinedAt: !1343, atomGroup: 3, atomRank: 1)
!1350 = !DILocation(line: 118, column: 5, scope: !820, inlinedAt: !1343)
!1351 = !DILocation(line: 119, column: 12, scope: !817, inlinedAt: !1343, atomGroup: 6, atomRank: 2)
!1352 = !DILocation(line: 129, column: 92, scope: !861, inlinedAt: !1334)
!1353 = !DILocation(line: 129, column: 12, scope: !861, inlinedAt: !1334, atomGroup: 1, atomRank: 2)
!1354 = !DILocation(line: 205, column: 50, scope: !1335)
!1355 = !DILocation(line: 205, column: 48, scope: !1335)
!1356 = !DILocation(line: 205, column: 23, scope: !1335, atomGroup: 23, atomRank: 2)
!1357 = !DILocation(line: 205, column: 19, scope: !1335, atomGroup: 23, atomRank: 1)
!1358 = !DILocation(line: 206, column: 19, scope: !1335)
!1359 = !DILocation(line: 206, column: 19, scope: !1335, atomGroup: 24, atomRank: 2)
!1360 = !DILocation(line: 206, column: 19, scope: !1335, atomGroup: 24, atomRank: 1)
!1361 = !DILocation(line: 0, scope: !1202)
!1362 = !DILocation(line: 209, column: 9, scope: !586)
!1363 = !DILocation(line: 209, column: 19, scope: !586, atomGroup: 25, atomRank: 2)
!1364 = !DILocation(line: 209, column: 19, scope: !586, atomGroup: 25, atomRank: 1)
!1365 = !DILocation(line: 210, column: 38, scope: !585, atomGroup: 26, atomRank: 2)
!1366 = !DILocation(line: 0, scope: !585)
!1367 = !DILocation(line: 211, column: 17, scope: !1368)
!1368 = distinct !DILexicalBlock(scope: !585, file: !21, line: 211, column: 13)
!1369 = !DILocation(line: 211, column: 15, scope: !1368, atomGroup: 27, atomRank: 2)
!1370 = !DILocation(line: 211, column: 15, scope: !1368, atomGroup: 27, atomRank: 1)
!1371 = !DILocation(line: 211, column: 38, scope: !1372, atomGroup: 28, atomRank: 1)
!1372 = distinct !DILexicalBlock(scope: !1368, file: !21, line: 211, column: 27)
!1373 = !DILocation(line: 211, column: 43, scope: !1372)
!1374 = !DILocation(line: 212, column: 17, scope: !1375)
!1375 = distinct !DILexicalBlock(scope: !585, file: !21, line: 212, column: 13)
!1376 = !DILocation(line: 212, column: 15, scope: !1375, atomGroup: 29, atomRank: 2)
!1377 = !DILocation(line: 212, column: 15, scope: !1375, atomGroup: 29, atomRank: 1)
!1378 = !DILocation(line: 212, column: 38, scope: !1379, atomGroup: 30, atomRank: 1)
!1379 = distinct !DILexicalBlock(scope: !1375, file: !21, line: 212, column: 27)
!1380 = !DILocation(line: 212, column: 43, scope: !1379)
!1381 = !DILocation(line: 213, column: 29, scope: !1382, atomGroup: 31, atomRank: 1)
!1382 = distinct !DILexicalBlock(scope: !585, file: !21, line: 213, column: 13)
!1383 = !DILocation(line: 213, column: 59, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1382, file: !21, line: 213, column: 49)
!1385 = !DILocation(line: 213, column: 59, scope: !1384, atomGroup: 33, atomRank: 2)
!1386 = !DILocation(line: 213, column: 59, scope: !1384, atomGroup: 33, atomRank: 1)
!1387 = !DILocation(line: 213, column: 63, scope: !1384)
!1388 = !DILocation(line: 215, column: 15, scope: !570, atomGroup: 34, atomRank: 1)
!1389 = !DILocation(line: 216, column: 9, scope: !1390)
!1390 = distinct !DILexicalBlock(scope: !570, file: !21, line: 216, column: 9)
!1391 = !DILocation(line: 216, column: 9, scope: !1390, atomGroup: 35, atomRank: 2)
!1392 = !DILocation(line: 216, column: 9, scope: !1390, atomGroup: 35, atomRank: 1)
!1393 = !DILocation(line: 216, column: 22, scope: !1390, atomGroup: 36, atomRank: 2)
!1394 = !DILocation(line: 216, column: 22, scope: !1390, atomGroup: 36, atomRank: 1)
!1395 = !DILocation(line: 217, column: 13, scope: !1396)
!1396 = distinct !DILexicalBlock(scope: !1397, file: !21, line: 217, column: 13)
!1397 = distinct !DILexicalBlock(scope: !1390, file: !21, line: 216, column: 29)
!1398 = !DILocation(line: 217, column: 38, scope: !1396, atomGroup: 37, atomRank: 2)
!1399 = !DILocation(line: 217, column: 38, scope: !1396, atomGroup: 37, atomRank: 1)
!1400 = !DILocation(line: 219, column: 22, scope: !1401)
!1401 = distinct !DILexicalBlock(scope: !1396, file: !21, line: 217, column: 54)
!1402 = !DILocation(line: 220, column: 32, scope: !1401)
!1403 = !DILocation(line: 220, column: 41, scope: !1401)
!1404 = !DILocation(line: 220, column: 21, scope: !1401)
!1405 = !DILocation(line: 220, column: 76, scope: !1401)
!1406 = !DILocation(line: 220, column: 87, scope: !1401)
!1407 = !DILocation(line: 220, column: 56, scope: !1401)
!1408 = !DILocation(line: 220, column: 106, scope: !1401)
!1409 = !DILocation(line: 220, column: 115, scope: !1401)
!1410 = !DILocation(line: 220, column: 95, scope: !1401)
!1411 = !DILocation(line: 221, column: 41, scope: !1401)
!1412 = !DILocation(line: 221, column: 52, scope: !1401)
!1413 = !DILocation(line: 221, column: 21, scope: !1401)
!1414 = !DILocation(line: 221, column: 60, scope: !1401)
!1415 = !DILocation(line: 221, column: 71, scope: !1401)
!1416 = !DILocation(line: 219, column: 13, scope: !1401)
!1417 = !DILocation(line: 222, column: 9, scope: !1401)
!1418 = !DILocation(line: 223, column: 56, scope: !1397, atomGroup: 41, atomRank: 1)
!1419 = !DILocation(line: 223, column: 43, scope: !1397, atomGroup: 40, atomRank: 1)
!1420 = !DILocation(line: 223, column: 31, scope: !1397, atomGroup: 39, atomRank: 1)
!1421 = !DILocation(line: 223, column: 20, scope: !1397, atomGroup: 38, atomRank: 1)
!1422 = !DILocation(line: 224, column: 18, scope: !1397, atomGroup: 42, atomRank: 1)
!1423 = !DILocation(line: 225, column: 18, scope: !1397, atomGroup: 43, atomRank: 1)
!1424 = !DILocation(line: 226, column: 5, scope: !1397)
!1425 = !DILocation(line: 227, column: 1, scope: !570, atomGroup: 44, atomRank: 1)
!1426 = !DISubprogram(name: "PortA11y_GameTick", scope: !21, file: !21, line: 320, type: !92, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1427 = !DISubprogram(name: "SDL_GetTicksNS", scope: !21, file: !21, line: 326, type: !1428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1428 = !DISubroutineType(types: !1429)
!1429 = !{!103}
!1430 = !DISubprogram(name: "PortPanels_GameTick", scope: !21, file: !21, line: 324, type: !92, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1431 = !DISubprogram(name: "fopen", scope: !125, file: !125, line: 654, type: !1432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1432 = !DISubroutineType(types: !1433)
!1433 = !{!123, !1434, !1434}
!1434 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !182)
!1435 = !DISubprogram(name: "fwrite", scope: !125, file: !125, line: 705, type: !1436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1436 = !DISubroutineType(types: !1437)
!1437 = !{!5, !1438, !5, !5, !1441}
!1438 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1439)
!1439 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1440, size: 64)
!1440 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1441 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !123)
!1442 = !DISubprogram(name: "fflush", scope: !125, file: !125, line: 642, type: !1443, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1443 = !DISubroutineType(types: !1444)
!1444 = !{!18, !123}
!1445 = !DISubprogram(name: "Port_NetBeginTick", scope: !21, file: !21, line: 356, type: !1446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1446 = !DISubroutineType(types: !1447)
!1447 = !{null, !10}
!1448 = !DISubprogram(name: "Port_AdxTick", scope: !21, file: !21, line: 361, type: !92, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1449 = !DISubprogram(name: "Port_SyncTest", scope: !21, file: !21, line: 360, type: !1446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1450 = !DISubprogram(name: "Port_Trace", scope: !21, file: !21, line: 65, type: !1446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1451 = distinct !DISubprogram(name: "sceGsSyncV", scope: !21, file: !21, line: 370, type: !166, scopeLine: 370, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1452 = !DILocation(line: 370, column: 20, scope: !1451)
!1453 = !DILocation(line: 370, column: 35, scope: !1451, atomGroup: 1, atomRank: 1)
!1454 = distinct !DISubprogram(name: "sceDbcInit", scope: !21, file: !21, line: 373, type: !166, scopeLine: 373, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1455 = !DILocation(line: 373, column: 20, scope: !1454, atomGroup: 1, atomRank: 1)
!1456 = distinct !DISubprogram(name: "scePad2Init", scope: !21, file: !21, line: 374, type: !166, scopeLine: 374, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1457 = !DILocation(line: 374, column: 21, scope: !1456, atomGroup: 1, atomRank: 1)
!1458 = distinct !DISubprogram(name: "scePad2CreateSocket", scope: !21, file: !21, line: 376, type: !166, scopeLine: 376, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1459 = !DILocation(line: 376, column: 47, scope: !1458, atomGroup: 1, atomRank: 2)
!1460 = !DILocation(line: 376, column: 47, scope: !1458, atomGroup: 2, atomRank: 2)
!1461 = !DILocation(line: 376, column: 47, scope: !1458, atomGroup: 2, atomRank: 1)
!1462 = !DILocation(line: 376, column: 29, scope: !1458, atomGroup: 1, atomRank: 1)
!1463 = distinct !DISubprogram(name: "scePad2GetState", scope: !21, file: !21, line: 377, type: !166, scopeLine: 377, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1464 = !DILocation(line: 377, column: 25, scope: !1463, atomGroup: 1, atomRank: 1)
!1465 = distinct !DISubprogram(name: "scePad2GetButtonProfile", scope: !21, file: !21, line: 379, type: !624, scopeLine: 379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1466, keyInstructions: true)
!1466 = !{!1467, !1468}
!1467 = !DILocalVariable(name: "socket", arg: 1, scope: !1465, file: !21, line: 379, type: !18)
!1468 = !DILocalVariable(name: "profile", arg: 2, scope: !1465, file: !21, line: 379, type: !16)
!1469 = !DILocation(line: 0, scope: !1465)
!1470 = !DILocation(line: 381, column: 16, scope: !1465, atomGroup: 1, atomRank: 1)
!1471 = !DILocation(line: 381, column: 24, scope: !1465)
!1472 = !DILocation(line: 381, column: 35, scope: !1465, atomGroup: 2, atomRank: 1)
!1473 = !DILocation(line: 381, column: 43, scope: !1465)
!1474 = !DILocation(line: 381, column: 54, scope: !1465, atomGroup: 3, atomRank: 1)
!1475 = !DILocation(line: 381, column: 62, scope: !1465)
!1476 = !DILocation(line: 381, column: 73, scope: !1465, atomGroup: 4, atomRank: 1)
!1477 = !DILocation(line: 382, column: 5, scope: !1465, atomGroup: 5, atomRank: 1)
!1478 = distinct !DISubprogram(name: "Port_PadPlayPos", scope: !21, file: !21, line: 399, type: !1479, scopeLine: 399, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1479 = !DISubroutineType(types: !1480)
!1480 = !{!581}
!1481 = !DILocation(line: 399, column: 37, scope: !1478)
!1482 = !DILocation(line: 399, column: 46, scope: !1478, atomGroup: 2, atomRank: 2)
!1483 = !DILocation(line: 399, column: 37, scope: !1478, atomGroup: 2, atomRank: 1)
!1484 = !DILocation(line: 399, column: 63, scope: !1478)
!1485 = !DILocation(line: 399, column: 37, scope: !1478, atomGroup: 1, atomRank: 2)
!1486 = !DILocation(line: 399, column: 30, scope: !1478, atomGroup: 1, atomRank: 1)
!1487 = !DISubprogram(name: "ftell", scope: !125, file: !125, line: 664, type: !1488, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1488 = !DISubroutineType(types: !1489)
!1489 = !{!581, !123}
!1490 = distinct !DISubprogram(name: "Port_PadPlaySeek", scope: !21, file: !21, line: 401, type: !1491, scopeLine: 401, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1493, keyInstructions: true)
!1491 = !DISubroutineType(types: !1492)
!1492 = !{null, !581}
!1493 = !{!1494}
!1494 = !DILocalVariable(name: "pos", arg: 1, scope: !1490, file: !21, line: 401, type: !581)
!1495 = !DILocation(line: 0, scope: !1490)
!1496 = !DILocation(line: 401, column: 39, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1490, file: !21, line: 401, column: 39)
!1498 = !DILocation(line: 401, column: 48, scope: !1497, atomGroup: 1, atomRank: 2)
!1499 = !DILocation(line: 401, column: 48, scope: !1497, atomGroup: 1, atomRank: 1)
!1500 = !DILocation(line: 401, column: 82, scope: !1501, atomGroup: 2, atomRank: 1)
!1501 = distinct !DILexicalBlock(scope: !1497, file: !21, line: 401, column: 64)
!1502 = !DILocation(line: 401, column: 66, scope: !1501)
!1503 = !DILocation(line: 401, column: 106, scope: !1501)
!1504 = !DILocation(line: 401, column: 108, scope: !1490, atomGroup: 3, atomRank: 1)
!1505 = !DISubprogram(name: "fseek", scope: !125, file: !125, line: 663, type: !1506, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = !DISubroutineType(types: !1507)
!1507 = !{!18, !123, !581, !18}
!1508 = distinct !DISubprogram(name: "scePad2Read", scope: !21, file: !21, line: 408, type: !624, scopeLine: 408, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1509, keyInstructions: true)
!1509 = !{!1510, !1511, !1512}
!1510 = !DILocalVariable(name: "socket", arg: 1, scope: !1508, file: !21, line: 408, type: !18)
!1511 = !DILocalVariable(name: "data", arg: 2, scope: !1508, file: !21, line: 408, type: !16)
!1512 = !DILocalVariable(name: "n", scope: !1508, file: !21, line: 411, type: !18)
!1513 = !DILocation(line: 0, scope: !1508)
!1514 = !DILocation(line: 413, column: 16, scope: !1515, atomGroup: 1, atomRank: 2)
!1515 = distinct !DILexicalBlock(scope: !1508, file: !21, line: 413, column: 9)
!1516 = !DILocation(line: 413, column: 16, scope: !1515, atomGroup: 1, atomRank: 1)
!1517 = !DILocation(line: 259, column: 9, scope: !1518, inlinedAt: !1520)
!1518 = distinct !DILexicalBlock(scope: !1519, file: !21, line: 259, column: 9)
!1519 = distinct !DISubprogram(name: "late_wait", scope: !21, file: !21, line: 257, type: !92, scopeLine: 257, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1520 = distinct !DILocation(line: 414, column: 9, scope: !1521)
!1521 = distinct !DILexicalBlock(scope: !1515, file: !21, line: 413, column: 22)
!1522 = !DILocation(line: 259, column: 19, scope: !1518, inlinedAt: !1520, atomGroup: 1, atomRank: 2)
!1523 = !DILocation(line: 259, column: 19, scope: !1518, inlinedAt: !1520, atomGroup: 1, atomRank: 1)
!1524 = !DILocation(line: 262, column: 22, scope: !1519, inlinedAt: !1520, atomGroup: 53, atomRank: 1)
!1525 = !DILocation(line: 262, column: 5, scope: !1519, inlinedAt: !1520, atomGroup: 54, atomRank: 1)
!1526 = !DILocation(line: 263, column: 18, scope: !1527, inlinedAt: !1520, atomGroup: 5, atomRank: 2)
!1527 = distinct !DILexicalBlock(scope: !1519, file: !21, line: 262, column: 27)
!1528 = !DILocation(line: 263, column: 18, scope: !1527, inlinedAt: !1520, atomGroup: 5, atomRank: 1)
!1529 = !DILocation(line: 264, column: 9, scope: !1527, inlinedAt: !1520)
!1530 = !DILocation(line: 262, column: 12, scope: !1519, inlinedAt: !1520)
!1531 = !DILocation(line: 262, column: 22, scope: !1519, inlinedAt: !1520, atomGroup: 3, atomRank: 1)
!1532 = !DILocation(line: 262, column: 5, scope: !1519, inlinedAt: !1520, atomGroup: 4, atomRank: 1)
!1533 = distinct !{!1533, !1534, !1535}
!1534 = !DILocation(line: 262, column: 5, scope: !1519, inlinedAt: !1520)
!1535 = !DILocation(line: 265, column: 5, scope: !1519, inlinedAt: !1520)
!1536 = !DILocation(line: 266, column: 5, scope: !1519, inlinedAt: !1520)
!1537 = !DILocation(line: 267, column: 9, scope: !1538, inlinedAt: !1520)
!1538 = distinct !DILexicalBlock(scope: !1519, file: !21, line: 267, column: 9)
!1539 = !DILocation(line: 267, column: 9, scope: !1538, inlinedAt: !1520, atomGroup: 6, atomRank: 2)
!1540 = !DILocation(line: 267, column: 9, scope: !1538, inlinedAt: !1520, atomGroup: 6, atomRank: 1)
!1541 = !DILocation(line: 268, column: 9, scope: !1542, inlinedAt: !1520)
!1542 = distinct !DILexicalBlock(scope: !1538, file: !21, line: 267, column: 26)
!1543 = !DILocation(line: 269, column: 5, scope: !1542, inlinedAt: !1520)
!1544 = !DILocation(line: 415, column: 9, scope: !1521)
!1545 = !DILocation(line: 416, column: 5, scope: !1521)
!1546 = !DILocation(line: 417, column: 9, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1508, file: !21, line: 417, column: 9)
!1548 = !DILocation(line: 417, column: 9, scope: !1547, atomGroup: 2, atomRank: 2)
!1549 = !DILocation(line: 417, column: 9, scope: !1547, atomGroup: 2, atomRank: 1)
!1550 = !DILocation(line: 418, column: 9, scope: !1551)
!1551 = distinct !DILexicalBlock(scope: !1547, file: !21, line: 417, column: 27)
!1552 = !DILocation(line: 420, column: 5, scope: !1551)
!1553 = !DILocation(line: 0, scope: !623, inlinedAt: !1554)
!1554 = distinct !DILocation(line: 422, column: 13, scope: !1555)
!1555 = distinct !DILexicalBlock(scope: !1547, file: !21, line: 420, column: 12)
!1556 = !DILocation(line: 434, column: 10, scope: !1557, inlinedAt: !1554)
!1557 = distinct !DILexicalBlock(scope: !623, file: !21, line: 434, column: 9)
!1558 = !DILocation(line: 434, column: 9, scope: !1557, inlinedAt: !1554, atomGroup: 1, atomRank: 1)
!1559 = !DILocation(line: 435, column: 24, scope: !1560, inlinedAt: !1554, atomGroup: 2, atomRank: 1)
!1560 = distinct !DILexicalBlock(scope: !1557, file: !21, line: 434, column: 26)
!1561 = !DILocation(line: 436, column: 13, scope: !1562, inlinedAt: !1554)
!1562 = distinct !DILexicalBlock(scope: !1560, file: !21, line: 436, column: 13)
!1563 = !DILocation(line: 436, column: 36, scope: !1562, inlinedAt: !1554, atomGroup: 3, atomRank: 2)
!1564 = !DILocation(line: 436, column: 36, scope: !1562, inlinedAt: !1554, atomGroup: 3, atomRank: 1)
!1565 = !DILocation(line: 437, column: 30, scope: !1566, inlinedAt: !1554)
!1566 = distinct !DILexicalBlock(scope: !1562, file: !21, line: 436, column: 52)
!1567 = !DILocation(line: 437, column: 24, scope: !1566, inlinedAt: !1554, atomGroup: 4, atomRank: 2)
!1568 = !DILocation(line: 437, column: 22, scope: !1566, inlinedAt: !1554, atomGroup: 4, atomRank: 1)
!1569 = !DILocation(line: 438, column: 9, scope: !1566, inlinedAt: !1554)
!1570 = !DILocation(line: 438, column: 20, scope: !1571, inlinedAt: !1554)
!1571 = distinct !DILexicalBlock(scope: !1562, file: !21, line: 438, column: 20)
!1572 = !DILocation(line: 438, column: 42, scope: !1571, inlinedAt: !1554, atomGroup: 5, atomRank: 2)
!1573 = !DILocation(line: 438, column: 42, scope: !1571, inlinedAt: !1554, atomGroup: 5, atomRank: 1)
!1574 = !DILocation(line: 439, column: 29, scope: !1575, inlinedAt: !1554)
!1575 = distinct !DILexicalBlock(scope: !1571, file: !21, line: 438, column: 58)
!1576 = !DILocation(line: 439, column: 23, scope: !1575, inlinedAt: !1554, atomGroup: 6, atomRank: 2)
!1577 = !DILocation(line: 439, column: 21, scope: !1575, inlinedAt: !1554, atomGroup: 6, atomRank: 1)
!1578 = !DILocation(line: 440, column: 9, scope: !1575, inlinedAt: !1554)
!1579 = !DILocation(line: 442, column: 9, scope: !1580, inlinedAt: !1554)
!1580 = distinct !DILexicalBlock(scope: !623, file: !21, line: 442, column: 9)
!1581 = !DILocation(line: 442, column: 18, scope: !1580, inlinedAt: !1554, atomGroup: 7, atomRank: 2)
!1582 = !DILocation(line: 442, column: 18, scope: !1580, inlinedAt: !1554, atomGroup: 7, atomRank: 1)
!1583 = !DILocation(line: 448, column: 9, scope: !1584, inlinedAt: !1554)
!1584 = distinct !DILexicalBlock(scope: !1580, file: !21, line: 442, column: 34)
!1585 = !DILocation(line: 449, column: 32, scope: !1586, inlinedAt: !1554)
!1586 = distinct !DILexicalBlock(scope: !1584, file: !21, line: 449, column: 13)
!1587 = !DILocation(line: 449, column: 13, scope: !1586, inlinedAt: !1554)
!1588 = !DILocation(line: 449, column: 42, scope: !1586, inlinedAt: !1554, atomGroup: 8, atomRank: 2)
!1589 = !DILocation(line: 449, column: 42, scope: !1586, inlinedAt: !1554, atomGroup: 8, atomRank: 1)
!1590 = !DILocation(line: 452, column: 14, scope: !1591, inlinedAt: !1554)
!1591 = distinct !DILexicalBlock(scope: !1584, file: !21, line: 452, column: 13)
!1592 = !DILocation(line: 452, column: 13, scope: !1591, inlinedAt: !1554, atomGroup: 10, atomRank: 1)
!1593 = !DILocation(line: 453, column: 18, scope: !1594, inlinedAt: !1554, atomGroup: 11, atomRank: 1)
!1594 = distinct !DILexicalBlock(scope: !1591, file: !21, line: 452, column: 20)
!1595 = !DILocation(line: 454, column: 22, scope: !1594, inlinedAt: !1554)
!1596 = !DILocation(line: 454, column: 13, scope: !1594, inlinedAt: !1554)
!1597 = !DILocation(line: 455, column: 9, scope: !1594, inlinedAt: !1554)
!1598 = !DILocation(line: 456, column: 16, scope: !1599, inlinedAt: !1554)
!1599 = distinct !DILexicalBlock(scope: !1580, file: !21, line: 456, column: 16)
!1600 = !DILocation(line: 456, column: 16, scope: !1599, inlinedAt: !1554, atomGroup: 12, atomRank: 2)
!1601 = !DILocation(line: 456, column: 16, scope: !1599, inlinedAt: !1554, atomGroup: 12, atomRank: 1)
!1602 = !DILocation(line: 457, column: 13, scope: !1603, inlinedAt: !1554)
!1603 = distinct !DILexicalBlock(scope: !1604, file: !21, line: 457, column: 13)
!1604 = distinct !DILexicalBlock(scope: !1599, file: !21, line: 456, column: 44)
!1605 = !DILocation(line: 457, column: 21, scope: !1603, inlinedAt: !1554, atomGroup: 13, atomRank: 2)
!1606 = !DILocation(line: 457, column: 21, scope: !1603, inlinedAt: !1554, atomGroup: 13, atomRank: 1)
!1607 = !DILocation(line: 463, column: 13, scope: !623, inlinedAt: !1554, atomGroup: 15, atomRank: 1)
!1608 = !DILocation(line: 463, column: 21, scope: !623, inlinedAt: !1554)
!1609 = !DILocation(line: 463, column: 29, scope: !623, inlinedAt: !1554, atomGroup: 16, atomRank: 1)
!1610 = !DILocation(line: 464, column: 31, scope: !1611, inlinedAt: !1554)
!1611 = distinct !DILexicalBlock(scope: !1612, file: !21, line: 464, column: 29)
!1612 = distinct !DILexicalBlock(scope: !1613, file: !21, line: 464, column: 5)
!1613 = distinct !DILexicalBlock(scope: !623, file: !21, line: 464, column: 5)
!1614 = !DILocation(line: 464, column: 39, scope: !1611, inlinedAt: !1554, atomGroup: 20, atomRank: 1)
!1615 = !DILocation(line: 464, column: 39, scope: !1611, inlinedAt: !1554, atomGroup: 59, atomRank: 1)
!1616 = !DILocation(line: 464, column: 39, scope: !1611, inlinedAt: !1554, atomGroup: 63, atomRank: 1)
!1617 = !DILocation(line: 464, column: 39, scope: !1611, inlinedAt: !1554, atomGroup: 67, atomRank: 1)
!1618 = !DILocation(line: 465, column: 32, scope: !1619, inlinedAt: !1554)
!1619 = distinct !DILexicalBlock(scope: !1620, file: !21, line: 465, column: 30)
!1620 = distinct !DILexicalBlock(scope: !1621, file: !21, line: 465, column: 5)
!1621 = distinct !DILexicalBlock(scope: !623, file: !21, line: 465, column: 5)
!1622 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 26, atomRank: 1)
!1623 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 71, atomRank: 1)
!1624 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 75, atomRank: 1)
!1625 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 79, atomRank: 1)
!1626 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 83, atomRank: 1)
!1627 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 87, atomRank: 1)
!1628 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 91, atomRank: 1)
!1629 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 95, atomRank: 1)
!1630 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 99, atomRank: 1)
!1631 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 103, atomRank: 1)
!1632 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 107, atomRank: 1)
!1633 = !DILocation(line: 465, column: 40, scope: !1619, inlinedAt: !1554, atomGroup: 111, atomRank: 1)
!1634 = !DILocation(line: 466, column: 9, scope: !1635, inlinedAt: !1554)
!1635 = distinct !DILexicalBlock(scope: !623, file: !21, line: 466, column: 9)
!1636 = !DILocation(line: 466, column: 17, scope: !1635, inlinedAt: !1554, atomGroup: 29, atomRank: 2)
!1637 = !DILocation(line: 466, column: 17, scope: !1635, inlinedAt: !1554, atomGroup: 29, atomRank: 1)
!1638 = !DILocation(line: 471, column: 1, scope: !623, inlinedAt: !1554, atomGroup: 31, atomRank: 1)
!1639 = !DILocation(line: 423, column: 9, scope: !1555)
!1640 = !DILocation(line: 425, column: 21, scope: !1641, atomGroup: 5, atomRank: 1)
!1641 = distinct !DILexicalBlock(scope: !1508, file: !21, line: 425, column: 9)
!1642 = !DILocation(line: 426, column: 16, scope: !1643)
!1643 = distinct !DILexicalBlock(scope: !1641, file: !21, line: 425, column: 36)
!1644 = !DILocation(line: 426, column: 9, scope: !1643)
!1645 = !DILocation(line: 427, column: 5, scope: !1643)
!1646 = !DILocation(line: 428, column: 5, scope: !1508, atomGroup: 8, atomRank: 1)
!1647 = !DISubprogram(name: "Port_NetInput", scope: !21, file: !21, line: 410, type: !1648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1648 = !DISubroutineType(types: !1649)
!1649 = !{null, !18, !16}
!1650 = !DISubprogram(name: "Port_ModesPad", scope: !21, file: !21, line: 421, type: !55, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1651 = !DISubprogram(name: "memcpy", scope: !1652, file: !1652, line: 50, type: !1653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1652 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!1653 = !DISubroutineType(types: !1654)
!1654 = !{!17, !1655, !1438, !5}
!1655 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !17)
!1656 = distinct !DISubprogram(name: "sceVibGetProfile", scope: !21, file: !21, line: 472, type: !166, scopeLine: 472, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1657 = !DILocation(line: 472, column: 26, scope: !1656, atomGroup: 1, atomRank: 1)
!1658 = distinct !DISubprogram(name: "sceVibSetActParam", scope: !21, file: !21, line: 476, type: !1659, scopeLine: 476, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1661, keyInstructions: true)
!1659 = !DISubroutineType(types: !1660)
!1660 = !{!18, !18, !18, !16, !18, !16}
!1661 = !{!1662, !1663, !1664, !1665, !1666}
!1662 = !DILocalVariable(name: "socket", arg: 1, scope: !1658, file: !21, line: 476, type: !18)
!1663 = !DILocalVariable(name: "profileSize", arg: 2, scope: !1658, file: !21, line: 476, type: !18)
!1664 = !DILocalVariable(name: "profile", arg: 3, scope: !1658, file: !21, line: 476, type: !16)
!1665 = !DILocalVariable(name: "dataSize", arg: 4, scope: !1658, file: !21, line: 476, type: !18)
!1666 = !DILocalVariable(name: "data", arg: 5, scope: !1658, file: !21, line: 476, type: !16)
!1667 = !DILocation(line: 0, scope: !1658)
!1668 = !DILocation(line: 479, column: 18, scope: !1669, atomGroup: 1, atomRank: 2)
!1669 = distinct !DILexicalBlock(scope: !1658, file: !21, line: 479, column: 9)
!1670 = !DILocation(line: 479, column: 23, scope: !1669, atomGroup: 1, atomRank: 1)
!1671 = !DILocation(line: 480, column: 33, scope: !1672)
!1672 = distinct !DILexicalBlock(scope: !1669, file: !21, line: 479, column: 47)
!1673 = !DILocation(line: 480, column: 41, scope: !1672)
!1674 = !DILocation(line: 480, column: 54, scope: !1672)
!1675 = !DILocation(line: 480, column: 9, scope: !1672)
!1676 = !DILocation(line: 481, column: 5, scope: !1672)
!1677 = !DILocation(line: 482, column: 5, scope: !1658, atomGroup: 3, atomRank: 1)
!1678 = !DISubprogram(name: "Port_PadVibrate", scope: !21, file: !21, line: 477, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1679 = distinct !DIAssignID()
!1680 = !DILocation(line: 0, scope: !170)
!1681 = distinct !DIAssignID()
!1682 = distinct !DIAssignID()
!1683 = distinct !DIAssignID()
!1684 = distinct !DIAssignID()
!1685 = !DILocation(line: 0, scope: !176)
!1686 = distinct !DIAssignID()
!1687 = distinct !DIAssignID()
!1688 = !DILocation(line: 503, column: 9, scope: !171)
!1689 = !DILocation(line: 503, column: 22, scope: !171, atomGroup: 1, atomRank: 2)
!1690 = !DILocation(line: 503, column: 22, scope: !171, atomGroup: 1, atomRank: 1)
!1691 = !DILocation(line: 504, column: 9, scope: !170)
!1692 = !DILocation(line: 504, column: 13, scope: !170, atomGroup: 2, atomRank: 1)
!1693 = distinct !DIAssignID()
!1694 = !DILocation(line: 504, column: 20, scope: !170, atomGroup: 3, atomRank: 1)
!1695 = distinct !DIAssignID()
!1696 = !DILocation(line: 504, column: 27, scope: !170, atomGroup: 4, atomRank: 1)
!1697 = distinct !DIAssignID()
!1698 = !DILocation(line: 504, column: 34, scope: !170, atomGroup: 5, atomRank: 1)
!1699 = distinct !DIAssignID()
!1700 = !DILocation(line: 505, column: 24, scope: !170, atomGroup: 6, atomRank: 2)
!1701 = !DILocation(line: 505, column: 22, scope: !170, atomGroup: 6, atomRank: 1)
!1702 = !DILocation(line: 506, column: 13, scope: !1703)
!1703 = distinct !DILexicalBlock(scope: !170, file: !21, line: 506, column: 13)
!1704 = !DILocation(line: 506, column: 32, scope: !1703, atomGroup: 7, atomRank: 2)
!1705 = !DILocation(line: 506, column: 47, scope: !1703, atomGroup: 7, atomRank: 1)
!1706 = !DILocation(line: 506, column: 55, scope: !1703)
!1707 = !DILocation(line: 506, column: 50, scope: !1703)
!1708 = !DILocation(line: 506, column: 75, scope: !1703, atomGroup: 8, atomRank: 2)
!1709 = !DILocation(line: 506, column: 47, scope: !1703, atomGroup: 8, atomRank: 1)
!1710 = !DILocation(line: 508, column: 20, scope: !1711)
!1711 = distinct !DILexicalBlock(scope: !1703, file: !21, line: 508, column: 20)
!1712 = !DILocation(line: 508, column: 41, scope: !1711, atomGroup: 10, atomRank: 2)
!1713 = !DILocation(line: 508, column: 56, scope: !1711, atomGroup: 10, atomRank: 1)
!1714 = !DILocation(line: 508, column: 66, scope: !1711)
!1715 = !DILocation(line: 508, column: 59, scope: !1711)
!1716 = !DILocation(line: 508, column: 105, scope: !1711, atomGroup: 11, atomRank: 2)
!1717 = !DILocation(line: 508, column: 110, scope: !1711, atomGroup: 11, atomRank: 1)
!1718 = !DILocation(line: 509, column: 30, scope: !1719)
!1719 = distinct !DILexicalBlock(scope: !1711, file: !21, line: 508, column: 129)
!1720 = !DILocation(line: 509, column: 37, scope: !1719, atomGroup: 14, atomRank: 2)
!1721 = !DILocation(line: 509, column: 26, scope: !1719, atomGroup: 14, atomRank: 1)
!1722 = !DILocation(line: 510, column: 9, scope: !1719)
!1723 = !DILocation(line: 510, column: 20, scope: !1724)
!1724 = distinct !DILexicalBlock(scope: !1711, file: !21, line: 510, column: 20)
!1725 = !DILocation(line: 510, column: 39, scope: !1724, atomGroup: 15, atomRank: 2)
!1726 = !DILocation(line: 510, column: 39, scope: !1724, atomGroup: 15, atomRank: 1)
!1727 = !DILocation(line: 512, column: 20, scope: !1728)
!1728 = distinct !DILexicalBlock(scope: !1724, file: !21, line: 512, column: 20)
!1729 = !DILocation(line: 512, column: 41, scope: !1728, atomGroup: 17, atomRank: 2)
!1730 = !DILocation(line: 512, column: 56, scope: !1728, atomGroup: 17, atomRank: 1)
!1731 = !DILocation(line: 512, column: 66, scope: !1728)
!1732 = !DILocation(line: 512, column: 59, scope: !1728)
!1733 = !DILocation(line: 512, column: 105, scope: !1728, atomGroup: 18, atomRank: 2)
!1734 = !DILocation(line: 512, column: 110, scope: !1728, atomGroup: 18, atomRank: 1)
!1735 = !DILocation(line: 512, column: 122, scope: !1728)
!1736 = !DILocation(line: 512, column: 124, scope: !1728)
!1737 = !DILocation(line: 512, column: 132, scope: !1728)
!1738 = !DILocation(line: 512, column: 128, scope: !1728, atomGroup: 20, atomRank: 2)
!1739 = !DILocation(line: 512, column: 119, scope: !1728, atomGroup: 20, atomRank: 1)
!1740 = !DILocation(line: 513, column: 30, scope: !1741)
!1741 = distinct !DILexicalBlock(scope: !1728, file: !21, line: 512, column: 137)
!1742 = !DILocation(line: 513, column: 37, scope: !1741, atomGroup: 21, atomRank: 2)
!1743 = !DILocation(line: 513, column: 26, scope: !1741, atomGroup: 21, atomRank: 1)
!1744 = !DILocation(line: 514, column: 9, scope: !1741)
!1745 = !DILocation(line: 515, column: 13, scope: !1746)
!1746 = distinct !DILexicalBlock(scope: !170, file: !21, line: 515, column: 13)
!1747 = !DILocation(line: 515, column: 26, scope: !1746, atomGroup: 22, atomRank: 2)
!1748 = !DILocation(line: 515, column: 26, scope: !1746, atomGroup: 22, atomRank: 1)
!1749 = !DILocation(line: 516, column: 26, scope: !1750, atomGroup: 24, atomRank: 2)
!1750 = distinct !DILexicalBlock(scope: !170, file: !21, line: 516, column: 13)
!1751 = !DILocation(line: 516, column: 26, scope: !1750, atomGroup: 24, atomRank: 1)
!1752 = !DILocation(line: 517, column: 5, scope: !171)
!1753 = !DILocation(line: 517, column: 5, scope: !170)
!1754 = !DILocation(line: 523, column: 13, scope: !177)
!1755 = !DILocation(line: 523, column: 16, scope: !177, atomGroup: 26, atomRank: 2)
!1756 = !DILocation(line: 523, column: 16, scope: !177, atomGroup: 26, atomRank: 1)
!1757 = !DILocation(line: 524, column: 13, scope: !176)
!1758 = !DILocation(line: 524, column: 17, scope: !176, atomGroup: 27, atomRank: 1)
!1759 = distinct !DIAssignID()
!1760 = !DILocation(line: 524, column: 24, scope: !176, atomGroup: 28, atomRank: 1)
!1761 = distinct !DIAssignID()
!1762 = !DILocation(line: 524, column: 31, scope: !176, atomGroup: 29, atomRank: 1)
!1763 = distinct !DIAssignID()
!1764 = !DILocation(line: 525, column: 29, scope: !176, atomGroup: 30, atomRank: 2)
!1765 = !DILocation(line: 526, column: 16, scope: !176, atomGroup: 31, atomRank: 1)
!1766 = !DILocation(line: 527, column: 19, scope: !1767, atomGroup: 32, atomRank: 2)
!1767 = distinct !DILexicalBlock(scope: !176, file: !21, line: 527, column: 17)
!1768 = !DILocation(line: 527, column: 34, scope: !1767, atomGroup: 32, atomRank: 1)
!1769 = !DILocation(line: 527, column: 37, scope: !1767)
!1770 = !DILocation(line: 527, column: 71, scope: !1767, atomGroup: 33, atomRank: 2)
!1771 = !DILocation(line: 527, column: 76, scope: !1767, atomGroup: 33, atomRank: 1)
!1772 = !DILocation(line: 532, column: 13, scope: !1773)
!1773 = distinct !DILexicalBlock(scope: !178, file: !21, line: 532, column: 13)
!1774 = !DILocation(line: 528, column: 22, scope: !1775, atomGroup: 36, atomRank: 2)
!1775 = distinct !DILexicalBlock(scope: !1767, file: !21, line: 527, column: 95)
!1776 = !DILocation(line: 528, column: 20, scope: !1775, atomGroup: 36, atomRank: 1)
!1777 = !DILocation(line: 529, column: 24, scope: !1775)
!1778 = !DILocation(line: 529, column: 31, scope: !1775, atomGroup: 37, atomRank: 2)
!1779 = !DILocation(line: 529, column: 20, scope: !1775, atomGroup: 37, atomRank: 1)
!1780 = !DILocation(line: 530, column: 13, scope: !1775)
!1781 = !DILocation(line: 531, column: 9, scope: !177)
!1782 = !DILocation(line: 531, column: 9, scope: !176)
!1783 = !DILocation(line: 532, column: 16, scope: !1773, atomGroup: 38, atomRank: 2)
!1784 = !DILocation(line: 532, column: 21, scope: !1773, atomGroup: 38, atomRank: 1)
!1785 = !DILocation(line: 533, column: 20, scope: !1786)
!1786 = distinct !DILexicalBlock(scope: !1773, file: !21, line: 532, column: 45)
!1787 = !DILocation(line: 533, column: 20, scope: !1786, atomGroup: 41, atomRank: 1)
!1788 = !DILocation(line: 533, column: 13, scope: !1786, atomGroup: 40, atomRank: 1)
!1789 = !DILocation(line: 536, column: 12, scope: !165, atomGroup: 43, atomRank: 2)
!1790 = !DILocation(line: 536, column: 5, scope: !165, atomGroup: 43, atomRank: 1)
!1791 = !DILocation(line: 0, scope: !165)
!1792 = !DILocation(line: 537, column: 1, scope: !165, atomGroup: 44, atomRank: 1)
!1793 = distinct !DISubprogram(name: "sscanf", scope: !125, file: !125, line: 276, type: !1794, scopeLine: 277, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1796, keyInstructions: true)
!1794 = !DISubroutineType(types: !1795)
!1795 = !{!18, !182, !182, null}
!1796 = !{!1797, !1798, !1799, !1800}
!1797 = !DILocalVariable(name: "__source", arg: 1, scope: !1793, file: !125, line: 276, type: !182)
!1798 = !DILocalVariable(name: "__format", arg: 2, scope: !1793, file: !125, line: 276, type: !182)
!1799 = !DILocalVariable(name: "__retval", scope: !1793, file: !125, line: 278, type: !18)
!1800 = !DILocalVariable(name: "__local_argv", scope: !1793, file: !125, line: 279, type: !940)
!1801 = distinct !DIAssignID()
!1802 = !DILocation(line: 0, scope: !1793)
!1803 = !DILocation(line: 279, column: 3, scope: !1793)
!1804 = !DILocation(line: 279, column: 35, scope: !1793)
!1805 = !DILocation(line: 280, column: 51, scope: !1793)
!1806 = !DILocation(line: 280, column: 14, scope: !1793, atomGroup: 1, atomRank: 2)
!1807 = !DILocation(line: 281, column: 3, scope: !1793)
!1808 = !DILocation(line: 283, column: 1, scope: !1793)
!1809 = !DILocation(line: 282, column: 3, scope: !1793, atomGroup: 3, atomRank: 1)
!1810 = distinct !DISubprogram(name: "Port_SetAspectMilli", scope: !21, file: !21, line: 539, type: !55, scopeLine: 539, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1811, keyInstructions: true)
!1811 = !{!1812}
!1812 = !DILocalVariable(name: "milli", arg: 1, scope: !1810, file: !21, line: 539, type: !18)
!1813 = !DILocation(line: 0, scope: !1810)
!1814 = !DILocation(line: 540, column: 20, scope: !1810, atomGroup: 2, atomRank: 1)
!1815 = !DILocation(line: 540, column: 18, scope: !1810, atomGroup: 1, atomRank: 1)
!1816 = !DILocation(line: 541, column: 1, scope: !1810, atomGroup: 4, atomRank: 1)
!1817 = !DILocation(line: 545, column: 9, scope: !1818)
!1818 = distinct !DILexicalBlock(scope: !192, file: !21, line: 545, column: 9)
!1819 = !DILocation(line: 545, column: 12, scope: !1818, atomGroup: 1, atomRank: 2)
!1820 = !DILocation(line: 545, column: 12, scope: !1818, atomGroup: 1, atomRank: 1)
!1821 = !DILocation(line: 546, column: 14, scope: !1822)
!1822 = distinct !DILexicalBlock(scope: !1818, file: !21, line: 545, column: 19)
!1823 = !DILocation(line: 546, column: 34, scope: !1822, atomGroup: 3, atomRank: 2)
!1824 = !DILocation(line: 546, column: 14, scope: !1822, atomGroup: 3, atomRank: 1)
!1825 = !DILocation(line: 546, column: 56, scope: !1822)
!1826 = !DILocation(line: 546, column: 51, scope: !1822)
!1827 = !DILocation(line: 547, column: 16, scope: !1828, atomGroup: 4, atomRank: 2)
!1828 = distinct !DILexicalBlock(scope: !1822, file: !21, line: 547, column: 13)
!1829 = !DILocation(line: 547, column: 16, scope: !1828)
!1830 = !DILocation(line: 547, column: 16, scope: !1828, atomGroup: 4, atomRank: 1)
!1831 = !DILocation(line: 547, scope: !1828, atomGroup: 4, atomRank: 1)
!1832 = !DILocation(line: 548, column: 5, scope: !1822)
!1833 = !DILocation(line: 549, column: 12, scope: !192, atomGroup: 6, atomRank: 2)
!1834 = !DILocation(line: 549, column: 5, scope: !192, atomGroup: 6, atomRank: 1)
!1835 = !DILocation(line: 0, scope: !202)
!1836 = !DILocation(line: 565, column: 9, scope: !1837)
!1837 = distinct !DILexicalBlock(scope: !202, file: !21, line: 565, column: 9)
!1838 = !DILocation(line: 565, column: 31, scope: !1837, atomGroup: 1, atomRank: 2)
!1839 = !DILocation(line: 565, column: 46, scope: !1837, atomGroup: 1, atomRank: 1)
!1840 = !DILocation(line: 565, column: 54, scope: !1837)
!1841 = !DILocation(line: 565, column: 54, scope: !1837, atomGroup: 2, atomRank: 2)
!1842 = !DILocation(line: 565, column: 54, scope: !1837, atomGroup: 2, atomRank: 1)
!1843 = !DILocation(line: 565, column: 57, scope: !1837, atomGroup: 3, atomRank: 2)
!1844 = !DILocation(line: 565, column: 46, scope: !1837, atomGroup: 3, atomRank: 1)
!1845 = !DILocation(line: 566, column: 18, scope: !1846)
!1846 = distinct !DILexicalBlock(scope: !1837, file: !21, line: 565, column: 63)
!1847 = !DILocation(line: 566, column: 9, scope: !1846)
!1848 = !DILocation(line: 567, column: 5, scope: !1846)
!1849 = !DILocation(line: 568, column: 1, scope: !202, atomGroup: 4, atomRank: 1)
!1850 = distinct !DISubprogram(name: "Port_GroundTrace", scope: !21, file: !21, line: 570, type: !1851, scopeLine: 570, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1853, keyInstructions: true)
!1851 = !DISubroutineType(types: !1852)
!1852 = !{null, !182, !18, !18, !18, !18}
!1853 = !{!1854, !1855, !1856, !1857, !1858}
!1854 = !DILocalVariable(name: "stage", arg: 1, scope: !1850, file: !21, line: 570, type: !182)
!1855 = !DILocalVariable(name: "a", arg: 2, scope: !1850, file: !21, line: 570, type: !18)
!1856 = !DILocalVariable(name: "b", arg: 3, scope: !1850, file: !21, line: 570, type: !18)
!1857 = !DILocalVariable(name: "c", arg: 4, scope: !1850, file: !21, line: 570, type: !18)
!1858 = !DILocalVariable(name: "d", arg: 5, scope: !1850, file: !21, line: 570, type: !18)
!1859 = !DILocation(line: 0, scope: !1850)
!1860 = !DILocation(line: 570, column: 74, scope: !1850)
!1861 = !DILocation(line: 570, column: 65, scope: !1850)
!1862 = !DILocation(line: 570, column: 147, scope: !1850, atomGroup: 1, atomRank: 1)
!1863 = distinct !DISubprogram(name: "Port_Dbg3", scope: !21, file: !21, line: 571, type: !1851, scopeLine: 571, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1864, keyInstructions: true)
!1864 = !{!1865, !1866, !1867, !1868, !1869}
!1865 = !DILocalVariable(name: "what", arg: 1, scope: !1863, file: !21, line: 571, type: !182)
!1866 = !DILocalVariable(name: "a", arg: 2, scope: !1863, file: !21, line: 571, type: !18)
!1867 = !DILocalVariable(name: "b", arg: 3, scope: !1863, file: !21, line: 571, type: !18)
!1868 = !DILocalVariable(name: "c", arg: 4, scope: !1863, file: !21, line: 571, type: !18)
!1869 = !DILocalVariable(name: "d", arg: 5, scope: !1863, file: !21, line: 571, type: !18)
!1870 = !DILocation(line: 0, scope: !1863)
!1871 = !DILocation(line: 572, column: 9, scope: !1872)
!1872 = distinct !DILexicalBlock(scope: !1863, file: !21, line: 572, column: 9)
!1873 = !DILocation(line: 572, column: 31, scope: !1872, atomGroup: 1, atomRank: 2)
!1874 = !DILocation(line: 572, column: 31, scope: !1872, atomGroup: 1, atomRank: 1)
!1875 = !DILocation(line: 573, column: 18, scope: !1876)
!1876 = distinct !DILexicalBlock(scope: !1872, file: !21, line: 572, column: 47)
!1877 = !DILocation(line: 573, column: 9, scope: !1876)
!1878 = !DILocation(line: 574, column: 5, scope: !1876)
!1879 = !DILocation(line: 575, column: 1, scope: !1863, atomGroup: 2, atomRank: 1)
!1880 = distinct !DISubprogram(name: "Port_PoolFull", scope: !21, file: !21, line: 578, type: !356, scopeLine: 578, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1881, keyInstructions: true)
!1881 = !{!1882, !1883, !1884}
!1882 = !DILocalVariable(name: "slot", arg: 1, scope: !1880, file: !21, line: 578, type: !18)
!1883 = !DILocalVariable(name: "size", arg: 2, scope: !1880, file: !21, line: 578, type: !18)
!1884 = !DILocalVariable(name: "used", arg: 3, scope: !1880, file: !21, line: 578, type: !18)
!1885 = !DILocation(line: 0, scope: !1880)
!1886 = !DILocation(line: 579, column: 14, scope: !1880)
!1887 = !DILocation(line: 579, column: 5, scope: !1880)
!1888 = !DILocation(line: 580, column: 1, scope: !1880, atomGroup: 1, atomRank: 1)
!1889 = distinct !DISubprogram(name: "Port_VramFull", scope: !21, file: !21, line: 583, type: !356, scopeLine: 583, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1890, keyInstructions: true)
!1890 = !{!1891, !1892, !1893}
!1891 = !DILocalVariable(name: "what", arg: 1, scope: !1889, file: !21, line: 583, type: !18)
!1892 = !DILocalVariable(name: "asked", arg: 2, scope: !1889, file: !21, line: 583, type: !18)
!1893 = !DILocalVariable(name: "room", arg: 3, scope: !1889, file: !21, line: 583, type: !18)
!1894 = !DILocation(line: 0, scope: !1889)
!1895 = !DILocation(line: 584, column: 14, scope: !1889)
!1896 = !DILocation(line: 584, column: 109, scope: !1889)
!1897 = !DILocation(line: 584, column: 104, scope: !1889)
!1898 = !DILocation(line: 584, column: 5, scope: !1889)
!1899 = !DILocation(line: 585, column: 1, scope: !1889, atomGroup: 1, atomRank: 1)
!1900 = !DILocation(line: 0, scope: !245)
!1901 = !DILocation(line: 589, column: 9, scope: !1902)
!1902 = distinct !DILexicalBlock(scope: !245, file: !21, line: 589, column: 9)
!1903 = !DILocation(line: 589, column: 12, scope: !1902, atomGroup: 2, atomRank: 2)
!1904 = !DILocation(line: 589, column: 12, scope: !1902, atomGroup: 2, atomRank: 1)
!1905 = !DILocation(line: 589, column: 24, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1902, file: !21, line: 589, column: 17)
!1907 = !DILocation(line: 589, column: 46, scope: !1906, atomGroup: 3, atomRank: 3)
!1908 = !DILocation(line: 589, column: 46, scope: !1906, atomGroup: 3, atomRank: 2)
!1909 = !DILocation(line: 589, column: 22, scope: !1906, atomGroup: 3, atomRank: 1)
!1910 = !DILocation(line: 589, column: 62, scope: !1906)
!1911 = !DILocation(line: 590, column: 10, scope: !1912)
!1912 = distinct !DILexicalBlock(scope: !245, file: !21, line: 590, column: 9)
!1913 = !DILocation(line: 590, column: 10, scope: !1912, atomGroup: 4, atomRank: 2)
!1914 = !DILocation(line: 590, column: 13, scope: !1912, atomGroup: 4, atomRank: 1)
!1915 = !DILocation(line: 591, column: 42, scope: !1916, atomGroup: 7, atomRank: 4)
!1916 = distinct !DILexicalBlock(scope: !245, file: !21, line: 591, column: 5)
!1917 = !DILocation(line: 591, column: 31, scope: !1916, atomGroup: 7, atomRank: 3)
!1918 = !DILocation(line: 591, column: 14, scope: !1916, atomGroup: 7, atomRank: 2)
!1919 = !DILocation(line: 591, column: 10, scope: !1916)
!1920 = !DILocation(line: 591, scope: !1916, atomGroup: 7, atomRank: 1)
!1921 = !DILocation(line: 591, column: 59, scope: !1922, atomGroup: 8, atomRank: 2)
!1922 = distinct !DILexicalBlock(scope: !1916, file: !21, line: 591, column: 5)
!1923 = !DILocation(line: 591, column: 74, scope: !1922, atomGroup: 8, atomRank: 1)
!1924 = !DILocation(line: 591, column: 77, scope: !1922)
!1925 = !DILocation(line: 591, column: 93, scope: !1922)
!1926 = !DILocation(line: 591, column: 90, scope: !1922)
!1927 = !DILocation(line: 591, column: 5, scope: !1916, atomGroup: 9, atomRank: 1)
!1928 = !DILocation(line: 592, column: 16, scope: !1929)
!1929 = distinct !DILexicalBlock(scope: !1930, file: !21, line: 592, column: 13)
!1930 = distinct !DILexicalBlock(scope: !1922, file: !21, line: 591, column: 150)
!1931 = !DILocation(line: 592, column: 70, scope: !1929)
!1932 = !DILocation(line: 592, column: 22, scope: !1929, atomGroup: 10, atomRank: 2)
!1933 = !DILocation(line: 592, column: 22, scope: !1929, atomGroup: 10, atomRank: 1)
!1934 = !DILocation(line: 593, column: 16, scope: !1935)
!1935 = distinct !DILexicalBlock(scope: !1930, file: !21, line: 593, column: 13)
!1936 = !DILocation(line: 593, column: 21, scope: !1935, atomGroup: 12, atomRank: 2)
!1937 = !DILocation(line: 593, column: 28, scope: !1935, atomGroup: 12, atomRank: 1)
!1938 = !DILocation(line: 593, column: 46, scope: !1935)
!1939 = !DILocation(line: 593, column: 44, scope: !1935)
!1940 = !DILocation(line: 593, column: 65, scope: !1935, atomGroup: 13, atomRank: 2)
!1941 = !DILocation(line: 593, column: 79, scope: !1935, atomGroup: 13, atomRank: 1)
!1942 = !DILocation(line: 593, column: 82, scope: !1935)
!1943 = !DILocation(line: 593, column: 120, scope: !1935, atomGroup: 14, atomRank: 2)
!1944 = !DILocation(line: 593, column: 79, scope: !1935, atomGroup: 14, atomRank: 1)
!1945 = !DILocation(line: 597, column: 10, scope: !245, atomGroup: 22, atomRank: 1)
!1946 = !DILocation(line: 598, column: 14, scope: !245)
!1947 = !DILocation(line: 598, column: 5, scope: !245)
!1948 = !DILocation(line: 599, column: 14, scope: !1949, atomGroup: 23, atomRank: 2)
!1949 = distinct !DILexicalBlock(scope: !245, file: !21, line: 599, column: 9)
!1950 = !DILocation(line: 0, scope: !1949)
!1951 = !DILocation(line: 599, column: 14, scope: !1949, atomGroup: 23, atomRank: 1)
!1952 = !DILocation(line: 600, column: 116, scope: !1953)
!1953 = distinct !DILexicalBlock(scope: !1949, file: !21, line: 599, column: 30)
!1954 = !DILocation(line: 600, column: 128, scope: !1953)
!1955 = !DILocation(line: 600, column: 144, scope: !1953)
!1956 = !DILocation(line: 600, column: 156, scope: !1953)
!1957 = !DILocation(line: 600, column: 9, scope: !1953)
!1958 = !DILocation(line: 601, column: 5, scope: !1953)
!1959 = !DILocation(line: 602, column: 9, scope: !1960)
!1960 = distinct !DILexicalBlock(scope: !1949, file: !21, line: 601, column: 12)
!1961 = !DILocation(line: 605, column: 1, scope: !245, atomGroup: 25, atomRank: 1)
!1962 = distinct !DISubprogram(name: "Port_TestHp", scope: !21, file: !21, line: 606, type: !276, scopeLine: 606, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1963, keyInstructions: true)
!1963 = !{!1964, !1965, !1966}
!1964 = !DILocalVariable(name: "i", arg: 1, scope: !1962, file: !21, line: 606, type: !18)
!1965 = !DILocalVariable(name: "p", scope: !1962, file: !21, line: 607, type: !182)
!1966 = !DILocalVariable(name: "v", scope: !1962, file: !21, line: 608, type: !18)
!1967 = !DILocation(line: 0, scope: !1962)
!1968 = !DILocation(line: 607, column: 21, scope: !1962, atomGroup: 1, atomRank: 2)
!1969 = !DILocation(line: 609, column: 14, scope: !1970, atomGroup: 121, atomRank: 2)
!1970 = distinct !DILexicalBlock(scope: !1971, file: !21, line: 609, column: 5)
!1971 = distinct !DILexicalBlock(scope: !1962, file: !21, line: 609, column: 5)
!1972 = !DILocation(line: 609, column: 29, scope: !1970, atomGroup: 121, atomRank: 1)
!1973 = !DILocation(line: 609, column: 5, scope: !1971, atomGroup: 122, atomRank: 1)
!1974 = !DILocation(line: 610, column: 13, scope: !1975, atomGroup: 5, atomRank: 2)
!1975 = distinct !DILexicalBlock(scope: !1970, file: !21, line: 609, column: 45)
!1976 = !DILocation(line: 611, column: 13, scope: !1975, atomGroup: 6, atomRank: 2)
!1977 = !DILocation(line: 612, column: 15, scope: !1975, atomGroup: 8, atomRank: 2)
!1978 = !DILocation(line: 612, column: 13, scope: !1975, atomGroup: 8, atomRank: 1)
!1979 = !DILocation(line: 609, column: 41, scope: !1970, atomGroup: 12, atomRank: 2)
!1980 = !DILocation(line: 609, column: 29, scope: !1970, atomGroup: 3, atomRank: 1)
!1981 = !DILocation(line: 609, column: 5, scope: !1971, atomGroup: 4, atomRank: 1)
!1982 = distinct !{!1982, !1983, !1984}
!1983 = !DILocation(line: 609, column: 5, scope: !1971)
!1984 = !DILocation(line: 614, column: 5, scope: !1971)
!1985 = !DILocation(line: 615, column: 5, scope: !1962, atomGroup: 15, atomRank: 1)
!1986 = !DISubprogram(name: "strchr", scope: !1652, file: !1652, line: 68, type: !1987, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1987 = !DISubroutineType(types: !1988)
!1988 = !{!34, !182, !18}
!1989 = distinct !DISubprogram(name: "Port_HeapFree", scope: !21, file: !21, line: 619, type: !1990, scopeLine: 619, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1992, keyInstructions: true)
!1990 = !DISubroutineType(types: !1991)
!1991 = !{!18, !336}
!1992 = !{!1993, !1994, !1995, !1996, !1997}
!1993 = !DILocalVariable(name: "largest", arg: 1, scope: !1989, file: !21, line: 619, type: !336)
!1994 = !DILocalVariable(name: "b", scope: !1989, file: !21, line: 620, type: !19)
!1995 = !DILocalVariable(name: "h", scope: !1989, file: !21, line: 621, type: !18)
!1996 = !DILocalVariable(name: "total", scope: !1989, file: !21, line: 621, type: !18)
!1997 = !DILocalVariable(name: "big", scope: !1989, file: !21, line: 621, type: !18)
!1998 = !DILocation(line: 0, scope: !1989)
!1999 = !DILocation(line: 623, column: 13, scope: !2000)
!2000 = distinct !DILexicalBlock(scope: !2001, file: !21, line: 623, column: 13)
!2001 = distinct !DILexicalBlock(scope: !2002, file: !21, line: 622, column: 29)
!2002 = distinct !DILexicalBlock(scope: !2003, file: !21, line: 622, column: 5)
!2003 = distinct !DILexicalBlock(scope: !1989, file: !21, line: 622, column: 5)
!2004 = !DILocation(line: 623, column: 27, scope: !2000, atomGroup: 6, atomRank: 2)
!2005 = !DILocation(line: 623, column: 27, scope: !2000, atomGroup: 6, atomRank: 1)
!2006 = !DILocation(line: 624, column: 74, scope: !2007, atomGroup: 123, atomRank: 1)
!2007 = distinct !DILexicalBlock(scope: !2008, file: !21, line: 624, column: 9)
!2008 = distinct !DILexicalBlock(scope: !2001, file: !21, line: 624, column: 9)
!2009 = !DILocation(line: 624, column: 9, scope: !2008, atomGroup: 124, atomRank: 1)
!2010 = !DILocation(line: 624, column: 35, scope: !2008, atomGroup: 8, atomRank: 3)
!2011 = !DILocation(line: 624, column: 18, scope: !2008, atomGroup: 8, atomRank: 2)
!2012 = !DILocation(line: 625, column: 20, scope: !2013)
!2013 = distinct !DILexicalBlock(scope: !2014, file: !21, line: 625, column: 17)
!2014 = distinct !DILexicalBlock(scope: !2007, file: !21, line: 624, column: 134)
!2015 = !DILocation(line: 625, column: 26, scope: !2013, atomGroup: 11, atomRank: 2)
!2016 = !DILocation(line: 625, column: 80, scope: !2013, atomGroup: 11, atomRank: 1)
!2017 = !DILocation(line: 625, column: 86, scope: !2013)
!2018 = !DILocation(line: 625, column: 91, scope: !2013, atomGroup: 12, atomRank: 2)
!2019 = !DILocation(line: 625, column: 80, scope: !2013, atomGroup: 12, atomRank: 1)
!2020 = !DILocation(line: 626, column: 21, scope: !2021)
!2021 = distinct !DILexicalBlock(scope: !2014, file: !21, line: 626, column: 17)
!2022 = !DILocation(line: 626, column: 18, scope: !2021, atomGroup: 14, atomRank: 2)
!2023 = !DILocation(line: 626, column: 17, scope: !2021, atomGroup: 14, atomRank: 1)
!2024 = !DILocation(line: 624, column: 122, scope: !2007)
!2025 = !DILocation(line: 624, column: 122, scope: !2007, atomGroup: 18, atomRank: 2)
!2026 = !DILocation(line: 624, column: 61, scope: !2007)
!2027 = !DILocation(line: 624, column: 74, scope: !2007, atomGroup: 9, atomRank: 1)
!2028 = !DILocation(line: 624, column: 9, scope: !2008, atomGroup: 10, atomRank: 1)
!2029 = distinct !{!2029, !2030, !2031}
!2030 = !DILocation(line: 624, column: 9, scope: !2008)
!2031 = !DILocation(line: 630, column: 9, scope: !2008)
!2032 = !DILocation(line: 621, column: 12, scope: !1989, atomGroup: 1, atomRank: 1)
!2033 = !DILocation(line: 621, column: 23, scope: !1989, atomGroup: 2, atomRank: 1)
!2034 = !DILocation(line: 623, column: 27, scope: !2000, atomGroup: 127, atomRank: 2)
!2035 = !DILocation(line: 623, column: 27, scope: !2000, atomGroup: 127, atomRank: 1)
!2036 = !DILocation(line: 624, column: 74, scope: !2007, atomGroup: 128, atomRank: 1)
!2037 = !DILocation(line: 624, column: 9, scope: !2008, atomGroup: 129, atomRank: 1)
!2038 = !DILocation(line: 624, column: 35, scope: !2008, atomGroup: 130, atomRank: 3)
!2039 = !DILocation(line: 624, column: 18, scope: !2008, atomGroup: 130, atomRank: 2)
!2040 = !DILocation(line: 624, column: 9, scope: !2008, atomGroup: 131, atomRank: 1)
!2041 = !DILocation(line: 625, column: 26, scope: !2013, atomGroup: 132, atomRank: 2)
!2042 = !DILocation(line: 625, column: 80, scope: !2013, atomGroup: 132, atomRank: 1)
!2043 = !DILocation(line: 625, column: 91, scope: !2013, atomGroup: 133, atomRank: 2)
!2044 = !DILocation(line: 625, column: 80, scope: !2013, atomGroup: 133, atomRank: 1)
!2045 = !DILocation(line: 626, column: 18, scope: !2021, atomGroup: 134, atomRank: 2)
!2046 = !DILocation(line: 626, column: 17, scope: !2021, atomGroup: 134, atomRank: 1)
!2047 = !DILocation(line: 624, column: 122, scope: !2007, atomGroup: 135, atomRank: 2)
!2048 = !DILocation(line: 624, column: 74, scope: !2007, atomGroup: 136, atomRank: 1)
!2049 = !DILocation(line: 624, column: 9, scope: !2008, atomGroup: 137, atomRank: 1)
!2050 = !DILocation(line: 621, column: 12, scope: !1989, atomGroup: 139, atomRank: 1)
!2051 = !DILocation(line: 621, column: 23, scope: !1989, atomGroup: 140, atomRank: 1)
!2052 = !DILocation(line: 632, column: 17, scope: !2053, atomGroup: 22, atomRank: 2)
!2053 = distinct !DILexicalBlock(scope: !1989, file: !21, line: 632, column: 9)
!2054 = !DILocation(line: 632, column: 17, scope: !2053, atomGroup: 22, atomRank: 1)
!2055 = !DILocation(line: 632, column: 44, scope: !2056, atomGroup: 23, atomRank: 1)
!2056 = distinct !DILexicalBlock(scope: !2053, file: !21, line: 632, column: 33)
!2057 = !DILocation(line: 632, column: 51, scope: !2056)
!2058 = !DILocation(line: 633, column: 5, scope: !1989, atomGroup: 25, atomRank: 1)
!2059 = distinct !DISubprogram(name: "Port_ThirdTransformDue", scope: !21, file: !21, line: 655, type: !276, scopeLine: 655, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2060, keyInstructions: true)
!2060 = !{!2061, !2062}
!2061 = !DILocalVariable(name: "frame", arg: 1, scope: !2059, file: !21, line: 655, type: !18)
!2062 = !DILocalVariable(name: "at", scope: !2059, file: !21, line: 656, type: !18)
!2063 = !DILocation(line: 0, scope: !2059)
!2064 = !DILocation(line: 0, scope: !640, inlinedAt: !2065)
!2065 = distinct !DILocation(line: 656, column: 14, scope: !2059)
!2066 = !DILocation(line: 643, column: 15, scope: !640, inlinedAt: !2065, atomGroup: 1, atomRank: 2)
!2067 = !DILocation(line: 644, column: 12, scope: !2068, inlinedAt: !2065, atomGroup: 2, atomRank: 2)
!2068 = distinct !DILexicalBlock(scope: !640, file: !21, line: 644, column: 9)
!2069 = !DILocation(line: 644, column: 18, scope: !2068, inlinedAt: !2065, atomGroup: 2, atomRank: 1)
!2070 = !DILocation(line: 645, column: 29, scope: !2071, inlinedAt: !2065, atomGroup: 5, atomRank: 2)
!2071 = distinct !DILexicalBlock(scope: !2072, file: !21, line: 645, column: 23)
!2072 = distinct !DILexicalBlock(scope: !2073, file: !21, line: 645, column: 13)
!2073 = distinct !DILexicalBlock(scope: !2068, file: !21, line: 644, column: 27)
!2074 = !DILocation(line: 645, column: 27, scope: !2071, inlinedAt: !2065, atomGroup: 5, atomRank: 1)
!2075 = !DILocation(line: 646, column: 16, scope: !2073, inlinedAt: !2065, atomGroup: 7, atomRank: 2)
!2076 = !DILocation(line: 646, column: 31, scope: !2073, inlinedAt: !2065, atomGroup: 7, atomRank: 1)
!2077 = !DILocation(line: 646, column: 12, scope: !2073, inlinedAt: !2065, atomGroup: 144, atomRank: 1)
!2078 = !DILocation(line: 647, column: 15, scope: !2079, inlinedAt: !2065, atomGroup: 145, atomRank: 1)
!2079 = distinct !DILexicalBlock(scope: !2073, file: !21, line: 647, column: 13)
!2080 = !DILocation(line: 646, column: 34, scope: !2073, inlinedAt: !2065)
!2081 = !DILocation(line: 646, column: 37, scope: !2073, inlinedAt: !2065, atomGroup: 8, atomRank: 2)
!2082 = !DILocation(line: 646, column: 14, scope: !2073, inlinedAt: !2065, atomGroup: 8, atomRank: 1)
!2083 = !DILocation(line: 646, column: 12, scope: !2073, inlinedAt: !2065, atomGroup: 146, atomRank: 1)
!2084 = !DILocation(line: 647, column: 15, scope: !2079, inlinedAt: !2065, atomGroup: 147, atomRank: 1)
!2085 = !DILocation(line: 646, column: 44, scope: !2073, inlinedAt: !2065)
!2086 = !DILocation(line: 647, column: 13, scope: !2079, inlinedAt: !2065)
!2087 = !DILocation(line: 646, column: 12, scope: !2073, inlinedAt: !2065, atomGroup: 6, atomRank: 1)
!2088 = !DILocation(line: 647, column: 15, scope: !2079, inlinedAt: !2065, atomGroup: 9, atomRank: 2)
!2089 = !DILocation(line: 647, column: 15, scope: !2079, inlinedAt: !2065, atomGroup: 9, atomRank: 1)
!2090 = !DILocation(line: 648, column: 17, scope: !2091, inlinedAt: !2065, atomGroup: 10, atomRank: 2)
!2091 = distinct !DILexicalBlock(scope: !2079, file: !21, line: 647, column: 31)
!2092 = !DILocation(line: 649, column: 19, scope: !2091, inlinedAt: !2065, atomGroup: 12, atomRank: 2)
!2093 = !DILocation(line: 649, column: 17, scope: !2091, inlinedAt: !2065, atomGroup: 12, atomRank: 1)
!2094 = !DILocation(line: 649, column: 15, scope: !2091, inlinedAt: !2065, atomGroup: 11, atomRank: 1)
!2095 = !DILocation(line: 650, column: 9, scope: !2091, inlinedAt: !2065)
!2096 = !DILocation(line: 653, column: 12, scope: !640, inlinedAt: !2065, atomGroup: 16, atomRank: 1)
!2097 = !DILocation(line: 657, column: 15, scope: !2059, atomGroup: 3, atomRank: 2)
!2098 = !DILocation(line: 657, column: 20, scope: !2059, atomGroup: 3, atomRank: 1)
!2099 = !DILocation(line: 657, column: 20, scope: !2059, atomGroup: 4, atomRank: 2)
!2100 = !DILocation(line: 657, column: 5, scope: !2059, atomGroup: 4, atomRank: 1)
!2101 = distinct !DISubprogram(name: "Port_ThirdTransformTaken", scope: !21, file: !21, line: 659, type: !356, scopeLine: 659, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2102, keyInstructions: true)
!2102 = !{!2103, !2104, !2105}
!2103 = !DILocalVariable(name: "frame", arg: 1, scope: !2101, file: !21, line: 659, type: !18)
!2104 = !DILocalVariable(name: "index", arg: 2, scope: !2101, file: !21, line: 659, type: !18)
!2105 = !DILocalVariable(name: "chara", arg: 3, scope: !2101, file: !21, line: 659, type: !18)
!2106 = !DILocation(line: 0, scope: !2101)
!2107 = !DILocation(line: 0, scope: !640, inlinedAt: !2108)
!2108 = distinct !DILocation(line: 661, column: 5, scope: !2101)
!2109 = !DILocation(line: 643, column: 15, scope: !640, inlinedAt: !2108, atomGroup: 1, atomRank: 2)
!2110 = !DILocation(line: 644, column: 12, scope: !2068, inlinedAt: !2108, atomGroup: 2, atomRank: 2)
!2111 = !DILocation(line: 645, column: 16, scope: !2072, inlinedAt: !2108, atomGroup: 4, atomRank: 1)
!2112 = !DILocation(line: 645, column: 29, scope: !2071, inlinedAt: !2108, atomGroup: 5, atomRank: 2)
!2113 = !DILocation(line: 645, column: 27, scope: !2071, inlinedAt: !2108, atomGroup: 5, atomRank: 1)
!2114 = !DILocation(line: 645, column: 60, scope: !2071, inlinedAt: !2108)
!2115 = !DILocation(line: 646, column: 14, scope: !2073, inlinedAt: !2108)
!2116 = !DILocation(line: 646, column: 16, scope: !2073, inlinedAt: !2108, atomGroup: 7, atomRank: 2)
!2117 = !DILocation(line: 646, column: 31, scope: !2073, inlinedAt: !2108, atomGroup: 7, atomRank: 1)
!2118 = !DILocation(line: 646, column: 12, scope: !2073, inlinedAt: !2108, atomGroup: 144, atomRank: 1)
!2119 = !DILocation(line: 647, column: 15, scope: !2079, inlinedAt: !2108, atomGroup: 145, atomRank: 1)
!2120 = !DILocation(line: 646, column: 34, scope: !2073, inlinedAt: !2108)
!2121 = !DILocation(line: 646, column: 37, scope: !2073, inlinedAt: !2108, atomGroup: 8, atomRank: 2)
!2122 = !DILocation(line: 646, column: 14, scope: !2073, inlinedAt: !2108, atomGroup: 8, atomRank: 1)
!2123 = !DILocation(line: 646, column: 12, scope: !2073, inlinedAt: !2108, atomGroup: 146, atomRank: 1)
!2124 = !DILocation(line: 647, column: 15, scope: !2079, inlinedAt: !2108, atomGroup: 147, atomRank: 1)
!2125 = !DILocation(line: 646, column: 44, scope: !2073, inlinedAt: !2108)
!2126 = !DILocation(line: 647, column: 13, scope: !2079, inlinedAt: !2108)
!2127 = !DILocation(line: 646, column: 12, scope: !2073, inlinedAt: !2108, atomGroup: 6, atomRank: 1)
!2128 = !DILocation(line: 647, column: 15, scope: !2079, inlinedAt: !2108, atomGroup: 9, atomRank: 2)
!2129 = !DILocation(line: 647, column: 15, scope: !2079, inlinedAt: !2108, atomGroup: 9, atomRank: 1)
!2130 = !DILocation(line: 648, column: 17, scope: !2091, inlinedAt: !2108, atomGroup: 10, atomRank: 2)
!2131 = !DILocation(line: 649, column: 19, scope: !2091, inlinedAt: !2108, atomGroup: 12, atomRank: 2)
!2132 = !DILocation(line: 649, column: 17, scope: !2091, inlinedAt: !2108, atomGroup: 12, atomRank: 1)
!2133 = !DILocation(line: 649, column: 15, scope: !2091, inlinedAt: !2108, atomGroup: 11, atomRank: 1)
!2134 = !DILocation(line: 650, column: 9, scope: !2091, inlinedAt: !2108)
!2135 = !DILocation(line: 662, column: 14, scope: !2101)
!2136 = !DILocation(line: 662, column: 154, scope: !2101)
!2137 = !DILocation(line: 662, column: 5, scope: !2101)
!2138 = !DILocation(line: 663, column: 1, scope: !2101, atomGroup: 1, atomRank: 1)
!2139 = !DILocation(line: 0, scope: !275)
!2140 = !DILocation(line: 668, column: 9, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !275, file: !21, line: 668, column: 9)
!2142 = !DILocation(line: 668, column: 12, scope: !2141, atomGroup: 1, atomRank: 2)
!2143 = !DILocation(line: 668, column: 12, scope: !2141, atomGroup: 1, atomRank: 1)
!2144 = !DILocation(line: 668, column: 26, scope: !2145)
!2145 = distinct !DILexicalBlock(scope: !2141, file: !21, line: 668, column: 19)
!2146 = !DILocation(line: 668, column: 54, scope: !2145, atomGroup: 3, atomRank: 2)
!2147 = !DILocation(line: 668, column: 26, scope: !2145, atomGroup: 3, atomRank: 1)
!2148 = !DILocation(line: 668, column: 76, scope: !2145)
!2149 = !DILocation(line: 668, column: 71, scope: !2145)
!2150 = !DILocation(line: 668, column: 26, scope: !2145, atomGroup: 2, atomRank: 2)
!2151 = !DILocation(line: 668, column: 24, scope: !2145, atomGroup: 2, atomRank: 1)
!2152 = !DILocation(line: 668, column: 111, scope: !2145)
!2153 = !DILocation(line: 669, column: 9, scope: !2154)
!2154 = distinct !DILexicalBlock(scope: !275, file: !21, line: 669, column: 9)
!2155 = !DILocation(line: 669, column: 12, scope: !2154, atomGroup: 4, atomRank: 2)
!2156 = !DILocation(line: 669, column: 16, scope: !2154, atomGroup: 4, atomRank: 1)
!2157 = !DILocation(line: 670, column: 8, scope: !275, atomGroup: 7, atomRank: 1)
!2158 = !DILocation(line: 671, column: 14, scope: !275)
!2159 = !DILocation(line: 671, column: 139, scope: !275)
!2160 = !DILocation(line: 671, column: 5, scope: !275)
!2161 = !DILocation(line: 672, column: 5, scope: !275, atomGroup: 8, atomRank: 1)
!2162 = !DILocation(line: 673, column: 1, scope: !275, atomGroup: 9, atomRank: 1)
!2163 = !DILocation(line: 677, column: 9, scope: !2164)
!2164 = distinct !DILexicalBlock(scope: !292, file: !21, line: 677, column: 9)
!2165 = !DILocation(line: 677, column: 12, scope: !2164, atomGroup: 1, atomRank: 2)
!2166 = !DILocation(line: 677, column: 12, scope: !2164, atomGroup: 1, atomRank: 1)
!2167 = !DILocation(line: 677, column: 24, scope: !2168)
!2168 = distinct !DILexicalBlock(scope: !2164, file: !21, line: 677, column: 17)
!2169 = !DILocation(line: 677, column: 47, scope: !2168, atomGroup: 3, atomRank: 2)
!2170 = !DILocation(line: 677, column: 62, scope: !2168, atomGroup: 3, atomRank: 1)
!2171 = !DILocation(line: 677, column: 70, scope: !2168)
!2172 = !DILocation(line: 677, column: 65, scope: !2168)
!2173 = !DILocation(line: 677, column: 94, scope: !2168)
!2174 = !DILocation(line: 677, column: 62, scope: !2168, atomGroup: 2, atomRank: 2)
!2175 = !DILocation(line: 0, scope: !2168)
!2176 = !DILocation(line: 677, column: 22, scope: !2168, atomGroup: 2, atomRank: 1)
!2177 = !DILocation(line: 677, column: 100, scope: !2168)
!2178 = !DILocation(line: 678, column: 12, scope: !292, atomGroup: 4, atomRank: 2)
!2179 = !DILocation(line: 678, column: 5, scope: !292, atomGroup: 4, atomRank: 1)
!2180 = !DILocation(line: 684, column: 9, scope: !2181)
!2181 = distinct !DILexicalBlock(scope: !297, file: !21, line: 684, column: 9)
!2182 = !DILocation(line: 684, column: 11, scope: !2181, atomGroup: 1, atomRank: 2)
!2183 = !DILocation(line: 684, column: 11, scope: !2181, atomGroup: 1, atomRank: 1)
!2184 = !DILocation(line: 685, column: 13, scope: !2185)
!2185 = distinct !DILexicalBlock(scope: !2181, file: !21, line: 684, column: 16)
!2186 = !DILocation(line: 685, column: 36, scope: !2185, atomGroup: 3, atomRank: 2)
!2187 = !DILocation(line: 685, column: 13, scope: !2185, atomGroup: 3, atomRank: 1)
!2188 = !DILocation(line: 685, column: 58, scope: !2185)
!2189 = !DILocation(line: 685, column: 53, scope: !2185)
!2190 = !DILocation(line: 685, column: 13, scope: !2185, atomGroup: 2, atomRank: 2)
!2191 = !DILocation(line: 686, column: 19, scope: !2192, atomGroup: 4, atomRank: 1)
!2192 = distinct !DILexicalBlock(scope: !2185, file: !21, line: 686, column: 13)
!2193 = !DILocation(line: 686, scope: !2192, atomGroup: 4, atomRank: 1)
!2194 = !DILocation(line: 688, column: 12, scope: !297, atomGroup: 7, atomRank: 2)
!2195 = !DILocation(line: 688, column: 5, scope: !297, atomGroup: 7, atomRank: 1)
!2196 = distinct !DISubprogram(name: "Port_ThirdAi", scope: !21, file: !21, line: 690, type: !166, scopeLine: 690, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2197 = !DILocation(line: 691, column: 14, scope: !2196)
!2198 = !DILocation(line: 691, column: 37, scope: !2196, atomGroup: 2, atomRank: 2)
!2199 = !DILocation(line: 691, column: 52, scope: !2196, atomGroup: 2, atomRank: 1)
!2200 = !DILocation(line: 691, column: 60, scope: !2196)
!2201 = !DILocation(line: 691, column: 55, scope: !2196)
!2202 = !DILocation(line: 691, column: 84, scope: !2196)
!2203 = !DILocation(line: 691, column: 12, scope: !2196, atomGroup: 1, atomRank: 2)
!2204 = !DILocation(line: 0, scope: !2196)
!2205 = !DILocation(line: 691, column: 5, scope: !2196, atomGroup: 1, atomRank: 1)
!2206 = distinct !DISubprogram(name: "Port_IsWide", scope: !21, file: !21, line: 693, type: !166, scopeLine: 693, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2207 = !DILocation(line: 694, column: 12, scope: !2206)
!2208 = !DILocation(line: 694, column: 31, scope: !2206, atomGroup: 1, atomRank: 3)
!2209 = !DILocation(line: 694, column: 31, scope: !2206, atomGroup: 1, atomRank: 2)
!2210 = !DILocation(line: 694, column: 5, scope: !2206, atomGroup: 1, atomRank: 1)
!2211 = distinct !DISubprogram(name: "Port_WideFactor", scope: !21, file: !21, line: 700, type: !2212, scopeLine: 700, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2212 = !DISubroutineType(types: !2213)
!2213 = !{!36}
!2214 = !DILocation(line: 694, column: 12, scope: !2206, inlinedAt: !2215)
!2215 = distinct !DILocation(line: 701, column: 12, scope: !2211)
!2216 = !DILocation(line: 694, column: 31, scope: !2206, inlinedAt: !2215, atomGroup: 1, atomRank: 3)
!2217 = !DILocation(line: 701, column: 26, scope: !2211, atomGroup: 2, atomRank: 1)
!2218 = !DILocation(line: 701, column: 53, scope: !2211)
!2219 = !DILocation(line: 701, column: 46, scope: !2211)
!2220 = !DILocation(line: 701, column: 72, scope: !2211)
!2221 = !DILocation(line: 701, column: 88, scope: !2211)
!2222 = !DILocation(line: 701, column: 12, scope: !2211)
!2223 = !DILocation(line: 701, column: 12, scope: !2211, atomGroup: 1, atomRank: 2)
!2224 = !DILocation(line: 701, column: 5, scope: !2211, atomGroup: 1, atomRank: 1)
!2225 = distinct !DISubprogram(name: "Port_Menus43", scope: !21, file: !21, line: 708, type: !166, scopeLine: 708, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2226 = !DILocation(line: 709, column: 9, scope: !2227)
!2227 = distinct !DILexicalBlock(scope: !2225, file: !21, line: 709, column: 9)
!2228 = !DILocation(line: 709, column: 18, scope: !2227, atomGroup: 1, atomRank: 2)
!2229 = !DILocation(line: 709, column: 18, scope: !2227, atomGroup: 1, atomRank: 1)
!2230 = !DILocation(line: 710, column: 20, scope: !2231)
!2231 = distinct !DILexicalBlock(scope: !2227, file: !21, line: 709, column: 23)
!2232 = !DILocation(line: 710, column: 48, scope: !2231, atomGroup: 2, atomRank: 3)
!2233 = !DILocation(line: 710, column: 48, scope: !2231, atomGroup: 2, atomRank: 2)
!2234 = !DILocation(line: 710, column: 18, scope: !2231, atomGroup: 2, atomRank: 1)
!2235 = !DILocation(line: 711, column: 5, scope: !2231)
!2236 = !DILocation(line: 712, column: 12, scope: !2225, atomGroup: 3, atomRank: 2)
!2237 = !DILocation(line: 712, column: 5, scope: !2225, atomGroup: 3, atomRank: 1)
!2238 = distinct !DISubprogram(name: "Port_Menus43Set", scope: !21, file: !21, line: 714, type: !55, scopeLine: 714, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2239, keyInstructions: true)
!2239 = !{!2240}
!2240 = !DILocalVariable(name: "on", arg: 1, scope: !2238, file: !21, line: 714, type: !18)
!2241 = !DILocation(line: 0, scope: !2238)
!2242 = !DILocation(line: 715, column: 19, scope: !2238, atomGroup: 1, atomRank: 3)
!2243 = !DILocation(line: 715, column: 19, scope: !2238, atomGroup: 1, atomRank: 2)
!2244 = !DILocation(line: 715, column: 14, scope: !2238, atomGroup: 1, atomRank: 1)
!2245 = !DILocation(line: 716, column: 1, scope: !2238, atomGroup: 2, atomRank: 1)
!2246 = distinct !DISubprogram(name: "Port_PageAspectMilli", scope: !21, file: !21, line: 717, type: !166, scopeLine: 717, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2247 = !DILocation(line: 718, column: 12, scope: !2246)
!2248 = !DILocation(line: 718, column: 12, scope: !2246, atomGroup: 2, atomRank: 2)
!2249 = !DILocation(line: 718, column: 26, scope: !2246, atomGroup: 2, atomRank: 1)
!2250 = !DILocation(line: 709, column: 9, scope: !2227, inlinedAt: !2251)
!2251 = distinct !DILocation(line: 718, column: 29, scope: !2246)
!2252 = !DILocation(line: 709, column: 18, scope: !2227, inlinedAt: !2251, atomGroup: 1, atomRank: 2)
!2253 = !DILocation(line: 709, column: 18, scope: !2227, inlinedAt: !2251, atomGroup: 1, atomRank: 1)
!2254 = !DILocation(line: 710, column: 20, scope: !2231, inlinedAt: !2251)
!2255 = !DILocation(line: 710, column: 48, scope: !2231, inlinedAt: !2251, atomGroup: 2, atomRank: 3)
!2256 = !DILocation(line: 710, column: 48, scope: !2231, inlinedAt: !2251, atomGroup: 2, atomRank: 2)
!2257 = !DILocation(line: 710, column: 18, scope: !2231, inlinedAt: !2251, atomGroup: 2, atomRank: 1)
!2258 = !DILocation(line: 711, column: 5, scope: !2231, inlinedAt: !2251)
!2259 = !DILocation(line: 712, column: 12, scope: !2225, inlinedAt: !2251, atomGroup: 3, atomRank: 2)
!2260 = !DILocation(line: 718, column: 29, scope: !2246, atomGroup: 3, atomRank: 2)
!2261 = !DILocation(line: 718, column: 12, scope: !2246, atomGroup: 3, atomRank: 1)
!2262 = !DILocation(line: 718, column: 53, scope: !2246)
!2263 = !DILocation(line: 718, column: 12, scope: !2246, atomGroup: 1, atomRank: 2)
!2264 = !DILocation(line: 718, column: 5, scope: !2246, atomGroup: 1, atomRank: 1)
!2265 = !DILocation(line: 0, scope: !306)
!2266 = !DILocation(line: 733, column: 9, scope: !2267)
!2267 = distinct !DILexicalBlock(scope: !306, file: !21, line: 733, column: 9)
!2268 = !DILocation(line: 733, column: 12, scope: !2267, atomGroup: 1, atomRank: 2)
!2269 = !DILocation(line: 733, column: 12, scope: !2267, atomGroup: 1, atomRank: 1)
!2270 = !DILocation(line: 733, column: 24, scope: !2271)
!2271 = distinct !DILexicalBlock(scope: !2267, file: !21, line: 733, column: 17)
!2272 = !DILocation(line: 733, column: 53, scope: !2271, atomGroup: 2, atomRank: 3)
!2273 = !DILocation(line: 733, column: 53, scope: !2271, atomGroup: 2, atomRank: 2)
!2274 = !DILocation(line: 733, column: 22, scope: !2271, atomGroup: 2, atomRank: 1)
!2275 = !DILocation(line: 733, column: 69, scope: !2271)
!2276 = !DILocation(line: 734, column: 10, scope: !2277)
!2277 = distinct !DILexicalBlock(scope: !306, file: !21, line: 734, column: 9)
!2278 = !DILocation(line: 734, column: 10, scope: !2277, atomGroup: 3, atomRank: 2)
!2279 = !DILocation(line: 734, column: 9, scope: !2277, atomGroup: 3, atomRank: 1)
!2280 = !DILocation(line: 735, column: 16, scope: !2281, atomGroup: 5, atomRank: 2)
!2281 = distinct !DILexicalBlock(scope: !306, file: !21, line: 735, column: 9)
!2282 = !DILocation(line: 0, scope: !2281)
!2283 = !DILocation(line: 735, column: 16, scope: !2281, atomGroup: 5, atomRank: 1)
!2284 = !DILocation(line: 736, column: 9, scope: !2285)
!2285 = distinct !DILexicalBlock(scope: !2281, file: !21, line: 735, column: 22)
!2286 = !DILocation(line: 737, column: 5, scope: !2285)
!2287 = !DILocation(line: 738, column: 9, scope: !2288)
!2288 = distinct !DILexicalBlock(scope: !2281, file: !21, line: 737, column: 12)
!2289 = !DILocation(line: 740, column: 1, scope: !306, atomGroup: 6, atomRank: 1)
!2290 = distinct !DISubprogram(name: "Port_ForceClashDone", scope: !21, file: !21, line: 742, type: !92, scopeLine: 742, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2291 = !DILocation(line: 743, column: 23, scope: !2290, atomGroup: 1, atomRank: 2)
!2292 = !DILocation(line: 743, column: 21, scope: !2290, atomGroup: 1, atomRank: 1)
!2293 = !DILocation(line: 744, column: 1, scope: !2290, atomGroup: 2, atomRank: 1)
!2294 = !DILocation(line: 0, scope: !333)
!2295 = !DILocation(line: 747, column: 9, scope: !342)
!2296 = !DILocation(line: 747, column: 15, scope: !342, atomGroup: 1, atomRank: 2)
!2297 = !DILocation(line: 747, column: 15, scope: !342, atomGroup: 1, atomRank: 1)
!2298 = !DILocation(line: 748, column: 25, scope: !341, atomGroup: 2, atomRank: 2)
!2299 = !DILocation(line: 0, scope: !341)
!2300 = !DILocation(line: 749, column: 15, scope: !341, atomGroup: 3, atomRank: 1)
!2301 = !DILocation(line: 750, column: 15, scope: !2302, atomGroup: 4, atomRank: 2)
!2302 = distinct !DILexicalBlock(scope: !341, file: !21, line: 750, column: 13)
!2303 = !DILocation(line: 750, column: 30, scope: !2302, atomGroup: 4, atomRank: 1)
!2304 = !DILocation(line: 750, column: 33, scope: !2302)
!2305 = !DILocation(line: 750, column: 83, scope: !2302, atomGroup: 5, atomRank: 2)
!2306 = !DILocation(line: 750, column: 30, scope: !2302, atomGroup: 5, atomRank: 1)
!2307 = !DILocation(line: 750, column: 96, scope: !2308, atomGroup: 6, atomRank: 1)
!2308 = distinct !DILexicalBlock(scope: !2302, file: !21, line: 750, column: 88)
!2309 = !DILocation(line: 750, column: 101, scope: !2308)
!2310 = !DILocation(line: 751, column: 13, scope: !2311)
!2311 = distinct !DILexicalBlock(scope: !341, file: !21, line: 751, column: 13)
!2312 = !DILocation(line: 751, column: 19, scope: !2311, atomGroup: 7, atomRank: 2)
!2313 = !DILocation(line: 751, column: 19, scope: !2311, atomGroup: 7, atomRank: 1)
!2314 = !DILocation(line: 751, column: 32, scope: !2315, atomGroup: 8, atomRank: 1)
!2315 = distinct !DILexicalBlock(scope: !2311, file: !21, line: 751, column: 24)
!2316 = !DILocation(line: 753, column: 15, scope: !2317, atomGroup: 149, atomRank: 1)
!2317 = distinct !DILexicalBlock(scope: !333, file: !21, line: 753, column: 9)
!2318 = !DILocation(line: 753, column: 9, scope: !2317)
!2319 = !DILocation(line: 753, column: 15, scope: !2317, atomGroup: 9, atomRank: 2)
!2320 = !DILocation(line: 753, column: 15, scope: !2317, atomGroup: 9, atomRank: 1)
!2321 = !DILocation(line: 754, column: 21, scope: !333)
!2322 = !DILocation(line: 754, column: 21, scope: !333, atomGroup: 11, atomRank: 2)
!2323 = !DILocation(line: 754, column: 21, scope: !333, atomGroup: 11, atomRank: 1)
!2324 = !DILocation(line: 755, column: 28, scope: !2325)
!2325 = distinct !DILexicalBlock(scope: !333, file: !21, line: 755, column: 9)
!2326 = !DILocation(line: 755, column: 44, scope: !2325)
!2327 = !DILocation(line: 755, column: 26, scope: !2325, atomGroup: 12, atomRank: 2)
!2328 = !DILocation(line: 755, column: 26, scope: !2325, atomGroup: 12, atomRank: 1)
!2329 = !DILocation(line: 756, column: 10, scope: !333, atomGroup: 14, atomRank: 2)
!2330 = !DILocation(line: 756, column: 8, scope: !333, atomGroup: 14, atomRank: 1)
!2331 = !DILocation(line: 757, column: 10, scope: !333, atomGroup: 15, atomRank: 2)
!2332 = !DILocation(line: 757, column: 8, scope: !333, atomGroup: 15, atomRank: 1)
!2333 = !DILocation(line: 758, column: 12, scope: !333)
!2334 = !DILocation(line: 758, column: 22, scope: !333, atomGroup: 17, atomRank: 1)
!2335 = !DILocation(line: 758, column: 5, scope: !333, atomGroup: 16, atomRank: 1)
!2336 = !DILocation(line: 759, column: 1, scope: !333, atomGroup: 19, atomRank: 1)
!2337 = !DILocation(line: 0, scope: !355)
!2338 = !DILocation(line: 766, column: 24, scope: !355)
!2339 = !DILocation(line: 766, column: 15, scope: !355)
!2340 = !DILocation(line: 766, column: 37, scope: !355)
!2341 = !DILocation(line: 766, column: 28, scope: !355, atomGroup: 1, atomRank: 2)
!2342 = !DILocation(line: 768, column: 9, scope: !365)
!2343 = !DILocation(line: 768, column: 12, scope: !365, atomGroup: 2, atomRank: 2)
!2344 = !DILocation(line: 768, column: 12, scope: !365, atomGroup: 2, atomRank: 1)
!2345 = !DILocation(line: 769, column: 25, scope: !364, atomGroup: 3, atomRank: 2)
!2346 = !DILocation(line: 0, scope: !364)
!2347 = !DILocation(line: 770, column: 16, scope: !364, atomGroup: 5, atomRank: 2)
!2348 = !DILocation(line: 770, column: 31, scope: !364, atomGroup: 5, atomRank: 1)
!2349 = !DILocation(line: 770, column: 34, scope: !364)
!2350 = !DILocation(line: 770, column: 39, scope: !364)
!2351 = !DILocation(line: 770, column: 31, scope: !364, atomGroup: 4, atomRank: 2)
!2352 = !DILocation(line: 770, column: 12, scope: !364, atomGroup: 4, atomRank: 1)
!2353 = !DILocation(line: 771, column: 5, scope: !364)
!2354 = !DILocation(line: 772, column: 10, scope: !2355)
!2355 = distinct !DILexicalBlock(scope: !355, file: !21, line: 772, column: 9)
!2356 = !DILocation(line: 772, column: 10, scope: !2355, atomGroup: 6, atomRank: 2)
!2357 = !DILocation(line: 772, column: 13, scope: !2355, atomGroup: 6, atomRank: 1)
!2358 = !DILocation(line: 772, column: 48, scope: !2355)
!2359 = !DILocation(line: 772, column: 62, scope: !2355, atomGroup: 9, atomRank: 2)
!2360 = !DILocation(line: 772, column: 45, scope: !2355, atomGroup: 9, atomRank: 1)
!2361 = !DILocation(line: 775, column: 19, scope: !355, atomGroup: 11, atomRank: 1)
!2362 = !DILocation(line: 776, column: 14, scope: !355)
!2363 = !DILocation(line: 777, column: 13, scope: !355)
!2364 = !DILocation(line: 776, column: 5, scope: !355)
!2365 = !DILocation(line: 778, column: 1, scope: !355)
!2366 = !DILocation(line: 778, column: 1, scope: !355, atomGroup: 12, atomRank: 1)
!2367 = !DILocation(line: 0, scope: !382)
!2368 = !DILocation(line: 785, column: 24, scope: !382)
!2369 = !DILocation(line: 785, column: 15, scope: !382)
!2370 = !DILocation(line: 785, column: 28, scope: !382, atomGroup: 1, atomRank: 2)
!2371 = !DILocation(line: 787, column: 9, scope: !390)
!2372 = !DILocation(line: 787, column: 12, scope: !390, atomGroup: 2, atomRank: 2)
!2373 = !DILocation(line: 787, column: 12, scope: !390, atomGroup: 2, atomRank: 1)
!2374 = !DILocation(line: 788, column: 25, scope: !389, atomGroup: 3, atomRank: 2)
!2375 = !DILocation(line: 0, scope: !389)
!2376 = !DILocation(line: 789, column: 16, scope: !389, atomGroup: 5, atomRank: 2)
!2377 = !DILocation(line: 789, column: 31, scope: !389, atomGroup: 5, atomRank: 1)
!2378 = !DILocation(line: 789, column: 34, scope: !389)
!2379 = !DILocation(line: 789, column: 39, scope: !389)
!2380 = !DILocation(line: 789, column: 31, scope: !389, atomGroup: 4, atomRank: 2)
!2381 = !DILocation(line: 789, column: 12, scope: !389, atomGroup: 4, atomRank: 1)
!2382 = !DILocation(line: 790, column: 5, scope: !389)
!2383 = !DILocation(line: 791, column: 10, scope: !2384)
!2384 = distinct !DILexicalBlock(scope: !382, file: !21, line: 791, column: 9)
!2385 = !DILocation(line: 791, column: 10, scope: !2384, atomGroup: 6, atomRank: 2)
!2386 = !DILocation(line: 791, column: 13, scope: !2384, atomGroup: 6, atomRank: 1)
!2387 = !DILocation(line: 794, column: 11, scope: !382)
!2388 = !DILocation(line: 794, column: 11, scope: !382, atomGroup: 10, atomRank: 2)
!2389 = !DILocation(line: 794, column: 11, scope: !382, atomGroup: 10, atomRank: 1)
!2390 = !DILocation(line: 795, column: 9, scope: !2391)
!2391 = distinct !DILexicalBlock(scope: !382, file: !21, line: 795, column: 9)
!2392 = !DILocation(line: 795, column: 23, scope: !2391, atomGroup: 11, atomRank: 2)
!2393 = !DILocation(line: 795, column: 23, scope: !2391, atomGroup: 11, atomRank: 1)
!2394 = !DILocation(line: 798, column: 19, scope: !382, atomGroup: 13, atomRank: 1)
!2395 = !DILocation(line: 799, column: 14, scope: !382)
!2396 = !DILocation(line: 800, column: 37, scope: !382)
!2397 = !DILocation(line: 799, column: 5, scope: !382)
!2398 = !DILocation(line: 801, column: 1, scope: !382)
!2399 = !DILocation(line: 801, column: 1, scope: !382, atomGroup: 14, atomRank: 1)
!2400 = !DILocation(line: 0, scope: !402)
!2401 = !DILocation(line: 808, column: 9, scope: !407)
!2402 = !DILocation(line: 808, column: 16, scope: !407, atomGroup: 1, atomRank: 2)
!2403 = !DILocation(line: 808, column: 16, scope: !407, atomGroup: 1, atomRank: 1)
!2404 = !DILocation(line: 809, column: 25, scope: !406, atomGroup: 2, atomRank: 2)
!2405 = !DILocation(line: 0, scope: !406)
!2406 = !DILocation(line: 810, column: 20, scope: !406, atomGroup: 4, atomRank: 2)
!2407 = !DILocation(line: 810, column: 18, scope: !406, atomGroup: 4, atomRank: 1)
!2408 = !DILocation(line: 810, column: 37, scope: !406)
!2409 = !DILocation(line: 810, column: 18, scope: !406)
!2410 = !DILocation(line: 810, column: 18, scope: !406, atomGroup: 3, atomRank: 2)
!2411 = !DILocation(line: 810, column: 16, scope: !406, atomGroup: 3, atomRank: 1)
!2412 = !DILocation(line: 811, column: 5, scope: !406)
!2413 = !DILocation(line: 812, column: 11, scope: !2414, atomGroup: 5, atomRank: 2)
!2414 = distinct !DILexicalBlock(scope: !402, file: !21, line: 812, column: 9)
!2415 = !DILocation(line: 812, column: 15, scope: !2414, atomGroup: 5, atomRank: 1)
!2416 = !DILocation(line: 813, column: 23, scope: !2417, atomGroup: 7, atomRank: 3)
!2417 = distinct !DILexicalBlock(scope: !2414, file: !21, line: 812, column: 31)
!2418 = !DILocation(line: 813, column: 9, scope: !2417, atomGroup: 7, atomRank: 1)
!2419 = !DILocation(line: 815, column: 11, scope: !2420, atomGroup: 8, atomRank: 2)
!2420 = distinct !DILexicalBlock(scope: !402, file: !21, line: 815, column: 9)
!2421 = !DILocation(line: 815, column: 11, scope: !2420, atomGroup: 8, atomRank: 1)
!2422 = !DILocation(line: 818, column: 12, scope: !402)
!2423 = !DILocation(line: 818, column: 12, scope: !402, atomGroup: 11, atomRank: 2)
!2424 = !DILocation(line: 818, column: 12, scope: !402, atomGroup: 11, atomRank: 1)
!2425 = !DILocation(line: 818, column: 21, scope: !402)
!2426 = !DILocation(line: 818, column: 30, scope: !402)
!2427 = !DILocation(line: 818, column: 5, scope: !402, atomGroup: 10, atomRank: 1)
!2428 = !DILocation(line: 819, column: 1, scope: !402, atomGroup: 12, atomRank: 1)
!2429 = !DILocation(line: 0, scope: !414)
!2430 = !DILocation(line: 825, column: 9, scope: !424)
!2431 = !DILocation(line: 825, column: 12, scope: !424, atomGroup: 1, atomRank: 2)
!2432 = !DILocation(line: 825, column: 12, scope: !424, atomGroup: 1, atomRank: 1)
!2433 = !DILocation(line: 826, column: 25, scope: !423, atomGroup: 2, atomRank: 2)
!2434 = !DILocation(line: 0, scope: !423)
!2435 = !DILocation(line: 827, column: 16, scope: !423, atomGroup: 4, atomRank: 2)
!2436 = !DILocation(line: 827, column: 31, scope: !423, atomGroup: 4, atomRank: 1)
!2437 = !DILocation(line: 827, column: 34, scope: !423)
!2438 = !DILocation(line: 827, column: 39, scope: !423)
!2439 = !DILocation(line: 827, column: 31, scope: !423, atomGroup: 3, atomRank: 2)
!2440 = !DILocation(line: 827, column: 12, scope: !423, atomGroup: 3, atomRank: 1)
!2441 = !DILocation(line: 828, column: 5, scope: !423)
!2442 = !DILocation(line: 829, column: 9, scope: !2443)
!2443 = distinct !DILexicalBlock(scope: !414, file: !21, line: 829, column: 9)
!2444 = !DILocation(line: 829, column: 9, scope: !2443, atomGroup: 5, atomRank: 2)
!2445 = !DILocation(line: 829, column: 9, scope: !2443, atomGroup: 5, atomRank: 1)
!2446 = !DILocation(line: 830, column: 18, scope: !2447)
!2447 = distinct !DILexicalBlock(scope: !2443, file: !21, line: 829, column: 13)
!2448 = !DILocation(line: 830, column: 9, scope: !2447)
!2449 = !DILocation(line: 831, column: 5, scope: !2447)
!2450 = !DILocation(line: 832, column: 1, scope: !414, atomGroup: 6, atomRank: 1)
!2451 = !DILocation(line: 0, scope: !432)
!2452 = !DILocation(line: 838, column: 9, scope: !440)
!2453 = !DILocation(line: 838, column: 12, scope: !440, atomGroup: 1, atomRank: 2)
!2454 = !DILocation(line: 838, column: 12, scope: !440, atomGroup: 1, atomRank: 1)
!2455 = !DILocation(line: 839, column: 25, scope: !439, atomGroup: 2, atomRank: 2)
!2456 = !DILocation(line: 0, scope: !439)
!2457 = !DILocation(line: 840, column: 16, scope: !439, atomGroup: 4, atomRank: 2)
!2458 = !DILocation(line: 840, column: 31, scope: !439, atomGroup: 4, atomRank: 1)
!2459 = !DILocation(line: 840, column: 34, scope: !439)
!2460 = !DILocation(line: 840, column: 39, scope: !439)
!2461 = !DILocation(line: 840, column: 31, scope: !439, atomGroup: 3, atomRank: 2)
!2462 = !DILocation(line: 840, column: 12, scope: !439, atomGroup: 3, atomRank: 1)
!2463 = !DILocation(line: 841, column: 5, scope: !439)
!2464 = !DILocation(line: 842, column: 9, scope: !2465)
!2465 = distinct !DILexicalBlock(scope: !432, file: !21, line: 842, column: 9)
!2466 = !DILocation(line: 842, column: 9, scope: !2465, atomGroup: 5, atomRank: 2)
!2467 = !DILocation(line: 842, column: 9, scope: !2465, atomGroup: 5, atomRank: 1)
!2468 = !DILocation(line: 843, column: 13, scope: !2469, atomGroup: 6, atomRank: 2)
!2469 = distinct !DILexicalBlock(scope: !2470, file: !21, line: 843, column: 13)
!2470 = distinct !DILexicalBlock(scope: !2465, file: !21, line: 842, column: 13)
!2471 = !DILocation(line: 0, scope: !2469)
!2472 = !DILocation(line: 843, column: 13, scope: !2469, atomGroup: 6, atomRank: 1)
!2473 = !DILocation(line: 844, column: 119, scope: !2474)
!2474 = distinct !DILexicalBlock(scope: !2469, file: !21, line: 843, column: 21)
!2475 = !DILocation(line: 844, column: 129, scope: !2474)
!2476 = !DILocation(line: 844, column: 13, scope: !2474)
!2477 = !DILocation(line: 845, column: 9, scope: !2474)
!2478 = !DILocation(line: 846, column: 13, scope: !2479)
!2479 = distinct !DILexicalBlock(scope: !2469, file: !21, line: 845, column: 16)
!2480 = !DILocation(line: 849, column: 1, scope: !432, atomGroup: 7, atomRank: 1)
!2481 = !DILocation(line: 0, scope: !453)
!2482 = !DILocation(line: 855, column: 9, scope: !2483)
!2483 = distinct !DILexicalBlock(scope: !453, file: !21, line: 855, column: 9)
!2484 = !DILocation(line: 855, column: 12, scope: !2483, atomGroup: 1, atomRank: 2)
!2485 = !DILocation(line: 855, column: 12, scope: !2483, atomGroup: 1, atomRank: 1)
!2486 = !DILocation(line: 855, column: 24, scope: !2487)
!2487 = distinct !DILexicalBlock(scope: !2483, file: !21, line: 855, column: 17)
!2488 = !DILocation(line: 855, column: 51, scope: !2487, atomGroup: 2, atomRank: 3)
!2489 = !DILocation(line: 855, column: 51, scope: !2487, atomGroup: 2, atomRank: 2)
!2490 = !DILocation(line: 855, column: 22, scope: !2487, atomGroup: 2, atomRank: 1)
!2491 = !DILocation(line: 855, column: 67, scope: !2487)
!2492 = !DILocation(line: 856, column: 9, scope: !2493)
!2493 = distinct !DILexicalBlock(scope: !453, file: !21, line: 856, column: 9)
!2494 = !DILocation(line: 856, column: 9, scope: !2493, atomGroup: 3, atomRank: 2)
!2495 = !DILocation(line: 856, column: 9, scope: !2493, atomGroup: 3, atomRank: 1)
!2496 = !DILocation(line: 857, column: 18, scope: !2497)
!2497 = distinct !DILexicalBlock(scope: !2493, file: !21, line: 856, column: 13)
!2498 = !DILocation(line: 857, column: 85, scope: !2497)
!2499 = !DILocation(line: 858, column: 21, scope: !2497, atomGroup: 4, atomRank: 2)
!2500 = !DILocation(line: 858, column: 17, scope: !2497, atomGroup: 4, atomRank: 1)
!2501 = !DILocation(line: 857, column: 9, scope: !2497)
!2502 = !DILocation(line: 859, column: 5, scope: !2497)
!2503 = !DILocation(line: 860, column: 1, scope: !453, atomGroup: 5, atomRank: 1)
!2504 = !DILocation(line: 0, scope: !476)
!2505 = !DILocation(line: 865, column: 9, scope: !2506)
!2506 = distinct !DILexicalBlock(scope: !476, file: !21, line: 865, column: 9)
!2507 = !DILocation(line: 865, column: 12, scope: !2506, atomGroup: 1, atomRank: 2)
!2508 = !DILocation(line: 865, column: 12, scope: !2506, atomGroup: 1, atomRank: 1)
!2509 = !DILocation(line: 865, column: 24, scope: !2510)
!2510 = distinct !DILexicalBlock(scope: !2506, file: !21, line: 865, column: 17)
!2511 = !DILocation(line: 865, column: 47, scope: !2510, atomGroup: 2, atomRank: 3)
!2512 = !DILocation(line: 865, column: 47, scope: !2510, atomGroup: 2, atomRank: 2)
!2513 = !DILocation(line: 865, column: 22, scope: !2510, atomGroup: 2, atomRank: 1)
!2514 = !DILocation(line: 865, column: 63, scope: !2510)
!2515 = !DILocation(line: 866, column: 9, scope: !2516)
!2516 = distinct !DILexicalBlock(scope: !476, file: !21, line: 866, column: 9)
!2517 = !DILocation(line: 866, column: 9, scope: !2516, atomGroup: 3, atomRank: 2)
!2518 = !DILocation(line: 866, column: 9, scope: !2516, atomGroup: 3, atomRank: 1)
!2519 = !DILocation(line: 867, column: 18, scope: !2520)
!2520 = distinct !DILexicalBlock(scope: !2516, file: !21, line: 866, column: 13)
!2521 = !DILocation(line: 867, column: 9, scope: !2520)
!2522 = !DILocation(line: 868, column: 5, scope: !2520)
!2523 = !DILocation(line: 869, column: 1, scope: !476, atomGroup: 4, atomRank: 1)
!2524 = distinct !DISubprogram(name: "Port_DmaOverflow", scope: !21, file: !21, line: 871, type: !2525, scopeLine: 871, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2527, keyInstructions: true)
!2525 = !DISubroutineType(types: !2526)
!2526 = !{null, !581, !581}
!2527 = !{!2528, !2529}
!2528 = !DILocalVariable(name: "used", arg: 1, scope: !2524, file: !21, line: 871, type: !581)
!2529 = !DILocalVariable(name: "size", arg: 2, scope: !2524, file: !21, line: 871, type: !581)
!2530 = !DILocation(line: 0, scope: !2524)
!2531 = !DILocation(line: 872, column: 14, scope: !2524)
!2532 = !DILocation(line: 872, column: 5, scope: !2524)
!2533 = !DILocation(line: 873, column: 5, scope: !2524)
!2534 = !DILocation(line: 0, scope: !492)
!2535 = !DILocation(line: 879, column: 9, scope: !2536)
!2536 = distinct !DILexicalBlock(scope: !492, file: !21, line: 879, column: 9)
!2537 = !DILocation(line: 879, column: 12, scope: !2536, atomGroup: 1, atomRank: 2)
!2538 = !DILocation(line: 879, column: 12, scope: !2536, atomGroup: 1, atomRank: 1)
!2539 = !DILocation(line: 879, column: 24, scope: !2540)
!2540 = distinct !DILexicalBlock(scope: !2536, file: !21, line: 879, column: 17)
!2541 = !DILocation(line: 879, column: 45, scope: !2540, atomGroup: 2, atomRank: 3)
!2542 = !DILocation(line: 879, column: 45, scope: !2540, atomGroup: 2, atomRank: 2)
!2543 = !DILocation(line: 879, column: 22, scope: !2540, atomGroup: 2, atomRank: 1)
!2544 = !DILocation(line: 879, column: 61, scope: !2540)
!2545 = !DILocation(line: 880, column: 10, scope: !2546)
!2546 = distinct !DILexicalBlock(scope: !492, file: !21, line: 880, column: 9)
!2547 = !DILocation(line: 880, column: 10, scope: !2546, atomGroup: 3, atomRank: 2)
!2548 = !DILocation(line: 880, column: 13, scope: !2546, atomGroup: 3, atomRank: 1)
!2549 = !DILocation(line: 881, column: 9, scope: !2550)
!2550 = distinct !DILexicalBlock(scope: !492, file: !21, line: 881, column: 9)
!2551 = !DILocation(line: 881, column: 19, scope: !2550)
!2552 = !DILocation(line: 881, column: 19, scope: !2550, atomGroup: 7, atomRank: 2)
!2553 = !DILocation(line: 881, column: 19, scope: !2550, atomGroup: 7, atomRank: 1)
!2554 = !DILocation(line: 881, column: 22, scope: !2550)
!2555 = !DILocation(line: 881, column: 28, scope: !2550, atomGroup: 8, atomRank: 2)
!2556 = !DILocation(line: 881, column: 28, scope: !2550, atomGroup: 8, atomRank: 1)
!2557 = !DILocation(line: 882, column: 18, scope: !2558)
!2558 = distinct !DILexicalBlock(scope: !2550, file: !21, line: 881, column: 34)
!2559 = !DILocation(line: 882, column: 138, scope: !2558)
!2560 = !DILocation(line: 882, column: 9, scope: !2558)
!2561 = !DILocation(line: 883, column: 5, scope: !2558)
!2562 = !DILocation(line: 884, column: 1, scope: !492, atomGroup: 9, atomRank: 1)
!2563 = !DILocation(line: 0, scope: !504)
!2564 = !DILocation(line: 888, column: 9, scope: !2565)
!2565 = distinct !DILexicalBlock(scope: !504, file: !21, line: 888, column: 9)
!2566 = !DILocation(line: 888, column: 12, scope: !2565, atomGroup: 1, atomRank: 2)
!2567 = !DILocation(line: 888, column: 12, scope: !2565, atomGroup: 1, atomRank: 1)
!2568 = !DILocation(line: 888, column: 24, scope: !2569)
!2569 = distinct !DILexicalBlock(scope: !2565, file: !21, line: 888, column: 17)
!2570 = !DILocation(line: 888, column: 51, scope: !2569, atomGroup: 2, atomRank: 3)
!2571 = !DILocation(line: 888, column: 51, scope: !2569, atomGroup: 2, atomRank: 2)
!2572 = !DILocation(line: 888, column: 22, scope: !2569, atomGroup: 2, atomRank: 1)
!2573 = !DILocation(line: 888, column: 67, scope: !2569)
!2574 = !DILocation(line: 889, column: 10, scope: !2575)
!2575 = distinct !DILexicalBlock(scope: !504, file: !21, line: 889, column: 9)
!2576 = !DILocation(line: 889, column: 10, scope: !2575, atomGroup: 3, atomRank: 2)
!2577 = !DILocation(line: 889, column: 9, scope: !2575, atomGroup: 3, atomRank: 1)
!2578 = !DILocation(line: 890, column: 10, scope: !504)
!2579 = !DILocation(line: 890, column: 10, scope: !504, atomGroup: 5, atomRank: 2)
!2580 = !DILocation(line: 890, column: 10, scope: !504, atomGroup: 5, atomRank: 1)
!2581 = !DILocation(line: 891, column: 14, scope: !2582, atomGroup: 6, atomRank: 2)
!2582 = distinct !DILexicalBlock(scope: !504, file: !21, line: 891, column: 9)
!2583 = !DILocation(line: 891, column: 14, scope: !2582, atomGroup: 6, atomRank: 1)
!2584 = !DILocation(line: 892, column: 18, scope: !2585)
!2585 = distinct !DILexicalBlock(scope: !2582, file: !21, line: 891, column: 20)
!2586 = !DILocation(line: 892, column: 96, scope: !2585)
!2587 = !DILocation(line: 892, column: 9, scope: !2585)
!2588 = !DILocation(line: 893, column: 5, scope: !2585)
!2589 = !DILocation(line: 894, column: 1, scope: !504, atomGroup: 7, atomRank: 1)
!2590 = !DILocation(line: 0, scope: !518)
!2591 = !DILocation(line: 898, column: 9, scope: !2592)
!2592 = distinct !DILexicalBlock(scope: !518, file: !21, line: 898, column: 9)
!2593 = !DILocation(line: 898, column: 12, scope: !2592, atomGroup: 1, atomRank: 2)
!2594 = !DILocation(line: 898, column: 12, scope: !2592, atomGroup: 1, atomRank: 1)
!2595 = !DILocation(line: 898, column: 24, scope: !2596)
!2596 = distinct !DILexicalBlock(scope: !2592, file: !21, line: 898, column: 17)
!2597 = !DILocation(line: 898, column: 49, scope: !2596, atomGroup: 2, atomRank: 3)
!2598 = !DILocation(line: 898, column: 49, scope: !2596, atomGroup: 2, atomRank: 2)
!2599 = !DILocation(line: 898, column: 22, scope: !2596, atomGroup: 2, atomRank: 1)
!2600 = !DILocation(line: 898, column: 65, scope: !2596)
!2601 = !DILocation(line: 899, column: 10, scope: !2602)
!2602 = distinct !DILexicalBlock(scope: !518, file: !21, line: 899, column: 9)
!2603 = !DILocation(line: 899, column: 10, scope: !2602, atomGroup: 3, atomRank: 2)
!2604 = !DILocation(line: 899, column: 9, scope: !2602, atomGroup: 3, atomRank: 1)
!2605 = !DILocation(line: 900, column: 11, scope: !2606, atomGroup: 5, atomRank: 2)
!2606 = distinct !DILexicalBlock(scope: !518, file: !21, line: 900, column: 9)
!2607 = !DILocation(line: 901, column: 9, scope: !2608)
!2608 = distinct !DILexicalBlock(scope: !518, file: !21, line: 901, column: 9)
!2609 = !DILocation(line: 900, column: 11, scope: !2606, atomGroup: 5, atomRank: 1)
!2610 = !DILocation(line: 900, column: 24, scope: !2611, atomGroup: 6, atomRank: 2)
!2611 = distinct !DILexicalBlock(scope: !2606, file: !21, line: 900, column: 17)
!2612 = !DILocation(line: 900, column: 24, scope: !2611, atomGroup: 6, atomRank: 1)
!2613 = !DILocation(line: 900, column: 28, scope: !2611)
!2614 = !DILocation(line: 901, column: 15, scope: !2608)
!2615 = !DILocation(line: 901, column: 21, scope: !2608, atomGroup: 7, atomRank: 2)
!2616 = !DILocation(line: 901, column: 21, scope: !2608, atomGroup: 7, atomRank: 1)
!2617 = !DILocation(line: 902, column: 18, scope: !2618)
!2618 = distinct !DILexicalBlock(scope: !2608, file: !21, line: 901, column: 27)
!2619 = !DILocation(line: 902, column: 104, scope: !2618)
!2620 = !DILocation(line: 902, column: 136, scope: !2618)
!2621 = !DILocation(line: 902, column: 9, scope: !2618)
!2622 = !DILocation(line: 903, column: 5, scope: !2618)
!2623 = !DILocation(line: 904, column: 1, scope: !518, atomGroup: 8, atomRank: 1)
!2624 = !DISubprogram(name: "clock_gettime", scope: !2625, file: !2625, line: 88, type: !2626, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2625 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/pthread_time.h", directory: "")
!2626 = !DISubroutineType(types: !2627)
!2627 = !{!18, !2628, !2629}
!2628 = !DIDerivedType(tag: DW_TAG_typedef, name: "clockid_t", file: !2625, line: 49, baseType: !18)
!2629 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !573, size: 64)
!2630 = !DISubprogram(name: "__mingw_vfprintf", scope: !125, file: !125, line: 179, type: !2631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2631 = !DISubroutineType(types: !2632)
!2632 = !{!18, !1441, !1434, !2633}
!2633 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !2634, line: 31, baseType: !2635)
!2634 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!2635 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !2634, line: 24, baseType: !940)
!2636 = !DISubprogram(name: "timeBeginPeriod", scope: !2637, file: !2637, line: 1368, type: !2638, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2637 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/mmsystem.h", directory: "")
!2638 = !DISubroutineType(types: !2639)
!2639 = !{!2640, !2641}
!2640 = !DIDerivedType(tag: DW_TAG_typedef, name: "MMRESULT", file: !2637, line: 29, baseType: !2641)
!2641 = !DIDerivedType(tag: DW_TAG_typedef, name: "UINT", file: !38, line: 159, baseType: !10)
!2642 = !DISubprogram(name: "Sleep", scope: !2643, file: !2643, line: 127, type: !2644, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2643 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/synchapi.h", directory: "")
!2644 = !DISubroutineType(types: !2645)
!2645 = !{null, !37}
!2646 = !DISubprogram(name: "PortInput_Fresh", scope: !21, file: !21, line: 258, type: !92, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2647 = !DISubprogram(name: "Port_StateTouch", scope: !21, file: !21, line: 19, type: !2648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2648 = !DISubroutineType(types: !2649)
!2649 = !{null, !17, !39}
!2650 = !DISubprogram(name: "fread", scope: !125, file: !125, line: 659, type: !2651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2651 = !DISubroutineType(types: !2652)
!2652 = !{!5, !1655, !5, !5, !1441}
!2653 = !DISubprogram(name: "Port_PadRead", scope: !21, file: !21, line: 386, type: !624, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2654 = !DISubprogram(name: "__mingw_vsscanf", scope: !125, file: !125, line: 147, type: !2655, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2655 = !DISubroutineType(types: !2656)
!2656 = !{!18, !1434, !1434, !2633}

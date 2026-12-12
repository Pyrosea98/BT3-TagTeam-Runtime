; ModuleID = '/tmp/bt3/src/menu/menu_p_b.c'
source_filename = "/tmp/bt3/src/menu/menu_p_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.ColorFade = type { i32, i8, i8, i8, i8, i32, i32 }
%struct.PSaveMission = type { i8, i8, [3 x i8], [3 x i8], i32 }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.UbScoreLine = type { i32, i32, i32 }
%struct.MTextBox = type { [140 x i8] }
%struct.UltimateResultView = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [3 x i32], i32, [8 x i32], [8 x i32], [4 x i32], [4 x i32], [96 x i8], [112 x i8], [3 x [96 x i8]] }

@gMisResult = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4
@gMenuArc3 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_17go\00", align 1, !dbg !125
@.str.1 = private unnamed_addr constant [18 x i8] c"mc_guide_17go_eye\00", align 1, !dbg !132
@.str.2 = private unnamed_addr constant [20 x i8] c"mc_guide_17go_mouth\00", align 1, !dbg !137
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_window_plate01\00", align 1, !dbg !140
@.str.4 = private unnamed_addr constant [18 x i8] c"mc_window_text1_0\00", align 1, !dbg !142
@.str.5 = private unnamed_addr constant [14 x i8] c"mc_win_text02\00", align 1, !dbg !144
@.str.6 = private unnamed_addr constant [14 x i8] c"mc_win_text03\00", align 1, !dbg !146
@.str.7 = private unnamed_addr constant [20 x i8] c"mc_yajirusi_icon_up\00", align 1, !dbg !148
@.str.8 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_down\00", align 1, !dbg !150
@.str.9 = private unnamed_addr constant [19 x i8] c"mc_point_plate%02d\00", align 1, !dbg !155
@.str.10 = private unnamed_addr constant [20 x i8] c"mc_percent_suji%02d\00", align 1, !dbg !160
@.str.11 = private unnamed_addr constant [15 x i8] c"mc_pt_suji%02d\00", align 1, !dbg !162
@.str.12 = private unnamed_addr constant [19 x i8] c"mc_bonus_plate%02d\00", align 1, !dbg !167
@.str.13 = private unnamed_addr constant [18 x i8] c"mc_bonus_karisize\00", align 1, !dbg !169
@.str.14 = private unnamed_addr constant [18 x i8] c"mc_point_suji%02d\00", align 1, !dbg !171
@.str.15 = private unnamed_addr constant [14 x i8] c"mc_bonus_text\00", align 1, !dbg !173
@.str.16 = private unnamed_addr constant [14 x i8] c"mc_pt_percent\00", align 1, !dbg !175
@.str.17 = private unnamed_addr constant [17 x i8] c"mc_time_suji%02d\00", align 1, !dbg !177
@.str.18 = private unnamed_addr constant [15 x i8] c"mc_bonus_title\00", align 1, !dbg !182
@.str.19 = private unnamed_addr constant [14 x i8] c"mc_win_text04\00", align 1, !dbg !184
@.str.20 = private unnamed_addr constant [19 x i8] c"mc_henkan_suji%02d\00", align 1, !dbg !186
@.str.21 = private unnamed_addr constant [15 x i8] c"mc_time_text03\00", align 1, !dbg !188
@.str.22 = private unnamed_addr constant [19 x i8] c"mc_zpoint_suji%02d\00", align 1, !dbg !190
@.str.23 = private unnamed_addr constant [15 x i8] c"mc_time_text02\00", align 1, !dbg !192
@.str.24 = private unnamed_addr constant [18 x i8] c"mc_score_suji%02d\00", align 1, !dbg !194
@.str.25 = private unnamed_addr constant [18 x i8] c"mc_rankmoji_anime\00", align 1, !dbg !196
@.str.26 = private unnamed_addr constant [18 x i8] c"mc_newrecord_text\00", align 1, !dbg !198
@.str.27 = private unnamed_addr constant [10 x i8] c"mc_hanabi\00", align 1, !dbg !200
@.str.28 = private unnamed_addr constant [14 x i8] c"mc_text_kari0\00", align 1, !dbg !205
@.str.29 = private unnamed_addr constant [17 x i8] c"mc_item_get_text\00", align 1, !dbg !207
@.str.30 = private unnamed_addr constant [16 x i8] c"mc_item_plate00\00", align 1, !dbg !209
@.str.31 = private unnamed_addr constant [14 x i8] c"mc_text_kari1\00", align 1, !dbg !214
@.str.32 = private unnamed_addr constant [18 x i8] c"mc_item_text_kari\00", align 1, !dbg !216
@.str.33 = private unnamed_addr constant [14 x i8] c"fl_itemget_in\00", align 1, !dbg !218
@.str.34 = private unnamed_addr constant [12 x i8] c"mc_win_text\00", align 1, !dbg !220
@.str.35 = private unnamed_addr constant [9 x i8] c"fl_start\00", align 1, !dbg !223
@.str.36 = private unnamed_addr constant [13 x i8] c"mc_lose_text\00", align 1, !dbg !228
@.str.37 = private unnamed_addr constant [13 x i8] c"fl_zpoint_in\00", align 1, !dbg !233
@.str.38 = private unnamed_addr constant [15 x i8] c"mc_clear_anime\00", align 1, !dbg !235
@.str.39 = private unnamed_addr constant [18 x i8] c"fl_battlebonus_in\00", align 1, !dbg !237
@.str.40 = private unnamed_addr constant [22 x i8] c"fl_battlebonus_out_in\00", align 1, !dbg !239
@.str.41 = private unnamed_addr constant [18 x i8] c"fl_hyouka_rank_in\00", align 1, !dbg !241
@.str.42 = private unnamed_addr constant [11 x i8] c"fl_rank_in\00", align 1, !dbg !243
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.43 = private unnamed_addr constant [18 x i8] c"fl_hyouka_menu_in\00", align 1, !dbg !248
@.str.44 = private unnamed_addr constant [20 x i8] c"fl_battle_cansel_in\00", align 1, !dbg !250
@.str.45 = private unnamed_addr constant [22 x i8] c"fl_battlebonus_cancel\00", align 1, !dbg !252
@.str.46 = private unnamed_addr constant [17 x i8] c"fl_hyouka_cansel\00", align 1, !dbg !254
@.str.47 = private unnamed_addr constant [25 x i8] c"fl_hyoukakarazpoint_trig\00", align 1, !dbg !256
@.str.48 = private unnamed_addr constant [15 x i8] c"fl_zpoint_trig\00", align 1, !dbg !261
@.str.49 = private unnamed_addr constant [14 x i8] c"fl_zpoint_out\00", align 1, !dbg !263
@.str.50 = private unnamed_addr constant [15 x i8] c"fl_itemget_out\00", align 1, !dbg !265
@gColorFade = external local_unnamed_addr global %struct.ColorFade, align 4
@ultimate_publish_result.phases = internal unnamed_addr constant [7 x i32] [i32 0, i32 1, i32 2, i32 3, i32 5, i32 4, i32 10], align 16, !dbg !267

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @MisResult_MarkCleared(i32 noundef %0, ptr noundef captures(none) initializes((0, 4)) %1) local_unnamed_addr #0 !dbg !445 {
    #dbg_value(i32 %0, !450, !DIExpression(), !454)
    #dbg_value(ptr %1, !451, !DIExpression(), !454)
    #dbg_value(i32 0, !452, !DIExpression(), !454)
  store i32 0, ptr %1, align 4, !dbg !455
    #dbg_value(i32 0, !453, !DIExpression(), !454)
    #dbg_value(i32 0, !452, !DIExpression(), !454)
  br label %3, !dbg !456

3:                                                ; preds = %2, %20
  %4 = phi i32 [ 0, %2 ], [ %21, %20 ]
  %5 = phi i32 [ 0, %2 ], [ %23, %20 ]
  %6 = phi i32 [ 0, %2 ], [ %22, %20 ]
    #dbg_value(i32 %5, !453, !DIExpression(), !454)
    #dbg_value(i32 %6, !452, !DIExpression(), !454)
  %7 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !457
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 652, !dbg !461
  %9 = getelementptr inbounds nuw %struct.PSaveMission, ptr addrspace(271) %8, i32 %5, !dbg !462
  %10 = load i8, ptr addrspace(271) %9, align 4, !dbg !463
  %11 = icmp eq i8 %10, 0, !dbg !464
  br i1 %11, label %12, label %16, !dbg !465

12:                                               ; preds = %3
  %13 = icmp eq i32 %0, %5, !dbg !466
  br i1 %13, label %14, label %20, !dbg !468

14:                                               ; preds = %12
    #dbg_value(i32 1, !452, !DIExpression(), !454)
  store i8 1, ptr addrspace(271) %9, align 4, !dbg !469
  %15 = load i32, ptr %1, align 4, !dbg !471
  br label %16, !dbg !472

16:                                               ; preds = %3, %14
  %17 = phi i32 [ %15, %14 ], [ %4, %3 ]
  %18 = phi i32 [ 1, %14 ], [ %6, %3 ]
  %19 = add nsw i32 %17, 1, !dbg !473
  store i32 %19, ptr %1, align 4, !dbg !473
  br label %20, !dbg !474

20:                                               ; preds = %16, %12
  %21 = phi i32 [ %4, %12 ], [ %19, %16 ]
  %22 = phi i32 [ %6, %12 ], [ %18, %16 ], !dbg !454
    #dbg_value(i32 %22, !452, !DIExpression(), !454)
  %23 = add nuw nsw i32 %5, 1, !dbg !474
    #dbg_value(i32 %23, !453, !DIExpression(), !454)
  %24 = icmp eq i32 %23, 100, !dbg !475
  br i1 %24, label %25, label %3, !dbg !476, !llvm.loop !477

25:                                               ; preds = %20
  %26 = icmp eq i32 %21, 100, !dbg !480
  %27 = icmp ne i32 %22, 0
  %28 = select i1 %26, i1 %27, i1 false, !dbg !482
  br i1 %28, label %29, label %34, !dbg !482

29:                                               ; preds = %25
  %30 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !483
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 520, !dbg !485
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !486
  %33 = or i32 %32, 4, !dbg !487
  store i32 %33, ptr addrspace(271) %31, align 4, !dbg !488
  br label %34, !dbg !489

34:                                               ; preds = %29, %25
  ret i32 %22, !dbg !490
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisResult_ClipScissorOn() #2 !dbg !491 {
  tail call void @Sprite_SetScissor(i32 noundef 132, i32 noundef 476, i32 noundef 90, i32 noundef 416) #5, !dbg !492
  ret void, !dbg !493
}

; Function Attrs: noimplicitfloat
declare !dbg !494 dso_local void @Sprite_SetScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisResult_ClipScissorOff() #2 !dbg !497 {
  tail call void @Sprite_SetScissor(i32 noundef 0, i32 noundef 511, i32 noundef 0, i32 noundef 447) #5, !dbg !498
  ret void, !dbg !499
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisResult_Init(i32 noundef %0) local_unnamed_addr #2 !dbg !500 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !508
    #dbg_assign(i1 poison, !505, !DIExpression(), !508, ptr %2, !DIExpression(), !509)
    #dbg_value(i32 %0, !504, !DIExpression(), !509)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !510
    #dbg_assign(ptr addrspace(271) null, !505, !DIExpression(), !511, ptr %2, !DIExpression(), !509)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 2080, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !512
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !513
  store ptr addrspace(271) %4, ptr @gMisResult, align 4, !dbg !514
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 2080) #5, !dbg !515
  %6 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !516
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !517
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !517
  %9 = and i32 %8, -4, !dbg !518
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !519
  %11 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !520
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !521
  %12 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !522
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !523
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !522
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #5, !dbg !524
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !525
  %17 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !526
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !527
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !528
  %19 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !529
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !530
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !530
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !531
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !531
  %24 = and i32 %23, -4, !dbg !532
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !533
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !534, !DIAssignID !535
    #dbg_assign(ptr addrspace(271) %25, !505, !DIExpression(), !535, ptr %2, !DIExpression(), !509)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !536
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #5, !dbg !537
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !538
  %28 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !539
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1052, !dbg !540
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !541
  %30 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !542
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !543
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !543
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !544
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !544
  %35 = and i32 %34, -4, !dbg !545
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !546
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !547, !DIAssignID !548
    #dbg_assign(ptr addrspace(271) %36, !505, !DIExpression(), !548, ptr %2, !DIExpression(), !509)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !549
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #5, !dbg !550
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !551
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !552
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !552
  %41 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !553
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1212, !dbg !553
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !554
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !555
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !556
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !556
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !557
  %47 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !558
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1216, !dbg !558
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !559
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !560
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !561
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !561
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 192, !dbg !562
  %53 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !563
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1220, !dbg !563
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !564
  %55 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !565
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !566
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !566
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !567
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !567
  %60 = and i32 %59, -4, !dbg !568
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 %60, !dbg !569
  store ptr addrspace(271) %61, ptr %2, align 4, !dbg !570, !DIAssignID !571
    #dbg_assign(ptr addrspace(271) %61, !505, !DIExpression(), !571, ptr %2, !DIExpression(), !509)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !572
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %62, ptr noundef %62) #5, !dbg !573
  %63 = load ptr addrspace(271), ptr %2, align 4, !dbg !574
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !575
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !575
  %66 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !576
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 1056, !dbg !577
  store ptr addrspace(271) %65, ptr addrspace(271) %67, align 4, !dbg !578
  %68 = load ptr addrspace(271), ptr %2, align 4, !dbg !579
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !580
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !580
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 192, !dbg !581
  %72 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !582
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1060, !dbg !582
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !583
  %74 = load ptr addrspace(271), ptr %2, align 4, !dbg !584
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !585
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !585
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 384, !dbg !586
  %78 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !587
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 1176, !dbg !587
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !588
  %80 = load ptr addrspace(271), ptr %2, align 4, !dbg !589
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !590
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !590
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 448, !dbg !591
  %84 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !592
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1140, !dbg !592
  store ptr addrspace(271) %83, ptr addrspace(271) %85, align 4, !dbg !593
  %86 = load ptr addrspace(271), ptr %2, align 4, !dbg !594
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !595
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !595
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 512, !dbg !596
  %90 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !597
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 1128, !dbg !597
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !598
  %92 = load ptr addrspace(271), ptr %2, align 4, !dbg !599
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !600
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !600
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 576, !dbg !601
  %96 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !602
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 1096, !dbg !602
  store ptr addrspace(271) %95, ptr addrspace(271) %97, align 4, !dbg !603
  %98 = load ptr addrspace(271), ptr %2, align 4, !dbg !604
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !605
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !605
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 640, !dbg !606
  %102 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !607
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 1092, !dbg !607
  store ptr addrspace(271) %101, ptr addrspace(271) %103, align 4, !dbg !608
  %104 = load ptr addrspace(271), ptr %2, align 4, !dbg !609
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !610
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !610
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 768, !dbg !611
  %108 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !612
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 1208, !dbg !612
  store ptr addrspace(271) %107, ptr addrspace(271) %109, align 4, !dbg !613
  %110 = load ptr addrspace(271), ptr %2, align 4, !dbg !614
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 16, !dbg !615
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !615
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 832, !dbg !616
  %114 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !617
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 1196, !dbg !617
  store ptr addrspace(271) %113, ptr addrspace(271) %115, align 4, !dbg !618
  %116 = load ptr addrspace(271), ptr %2, align 4, !dbg !619
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !620
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !620
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 896, !dbg !621
  %120 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !622
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 1200, !dbg !622
  store ptr addrspace(271) %119, ptr addrspace(271) %121, align 4, !dbg !623
  %122 = load ptr addrspace(271), ptr %2, align 4, !dbg !624
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !625
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !625
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 960, !dbg !626
  %126 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !627
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 1188, !dbg !627
  store ptr addrspace(271) %125, ptr addrspace(271) %127, align 4, !dbg !628
  %128 = load ptr addrspace(271), ptr %2, align 4, !dbg !629
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !630
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !630
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1024, !dbg !631
  %132 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !632
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 1184, !dbg !632
  store ptr addrspace(271) %131, ptr addrspace(271) %133, align 4, !dbg !633
  %134 = load ptr addrspace(271), ptr %2, align 4, !dbg !634
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !635
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !635
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1088, !dbg !636
  %138 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !637
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 1192, !dbg !637
  store ptr addrspace(271) %137, ptr addrspace(271) %139, align 4, !dbg !638
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !639
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 16, !dbg !640
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !640
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 1152, !dbg !641
  %144 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !642
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 1148, !dbg !642
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !643
  %146 = load ptr addrspace(271), ptr %2, align 4, !dbg !644
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !645
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !645
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 1216, !dbg !646
  %150 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !647
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 1124, !dbg !647
  store ptr addrspace(271) %149, ptr addrspace(271) %151, align 4, !dbg !648
  %152 = load ptr addrspace(271), ptr %2, align 4, !dbg !649
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 16, !dbg !650
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !650
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1280, !dbg !651
  %156 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !652
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 1160, !dbg !652
  store ptr addrspace(271) %155, ptr addrspace(271) %157, align 4, !dbg !653
  %158 = load ptr addrspace(271), ptr %2, align 4, !dbg !654
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 16, !dbg !655
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !655
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1344, !dbg !656
  %162 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !657
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 1164, !dbg !657
  store ptr addrspace(271) %161, ptr addrspace(271) %163, align 4, !dbg !658
  %164 = load ptr addrspace(271), ptr %2, align 4, !dbg !659
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 16, !dbg !660
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !660
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 1408, !dbg !661
  %168 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !662
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 1136, !dbg !662
  store ptr addrspace(271) %167, ptr addrspace(271) %169, align 4, !dbg !663
  %170 = load ptr addrspace(271), ptr %2, align 4, !dbg !664
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 16, !dbg !665
  %172 = load ptr addrspace(271), ptr addrspace(271) %171, align 4, !dbg !665
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 1472, !dbg !666
  %174 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !667
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 1172, !dbg !667
  store ptr addrspace(271) %173, ptr addrspace(271) %175, align 4, !dbg !668
  %176 = load ptr addrspace(271), ptr %2, align 4, !dbg !669
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 16, !dbg !670
  %178 = load ptr addrspace(271), ptr addrspace(271) %177, align 4, !dbg !670
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 1600, !dbg !671
  %180 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !672
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 1120, !dbg !672
  store ptr addrspace(271) %179, ptr addrspace(271) %181, align 4, !dbg !673
  %182 = load ptr addrspace(271), ptr %2, align 4, !dbg !674
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 16, !dbg !675
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !675
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 1664, !dbg !676
  %186 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !677
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 1152, !dbg !677
  store ptr addrspace(271) %185, ptr addrspace(271) %187, align 4, !dbg !678
  %188 = load ptr addrspace(271), ptr %2, align 4, !dbg !679
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 16, !dbg !680
  %190 = load ptr addrspace(271), ptr addrspace(271) %189, align 4, !dbg !680
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1728, !dbg !681
  %192 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !682
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 1068, !dbg !682
  store ptr addrspace(271) %191, ptr addrspace(271) %193, align 4, !dbg !683
  %194 = load ptr addrspace(271), ptr %2, align 4, !dbg !684
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 16, !dbg !685
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !685
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1792, !dbg !686
  %198 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !687
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 1064, !dbg !687
  store ptr addrspace(271) %197, ptr addrspace(271) %199, align 4, !dbg !688
  %200 = load ptr addrspace(271), ptr %2, align 4, !dbg !689
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 16, !dbg !690
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !690
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 1856, !dbg !691
  %204 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !692
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 1132, !dbg !692
  store ptr addrspace(271) %203, ptr addrspace(271) %205, align 4, !dbg !693
  %206 = load ptr addrspace(271), ptr %2, align 4, !dbg !694
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 16, !dbg !695
  %208 = load ptr addrspace(271), ptr addrspace(271) %207, align 4, !dbg !695
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 1920, !dbg !696
  %210 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !697
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 1168, !dbg !697
  store ptr addrspace(271) %209, ptr addrspace(271) %211, align 4, !dbg !698
  %212 = load ptr addrspace(271), ptr %2, align 4, !dbg !699
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 16, !dbg !700
  %214 = load ptr addrspace(271), ptr addrspace(271) %213, align 4, !dbg !700
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 1984, !dbg !701
  %216 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !702
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 1072, !dbg !702
  store ptr addrspace(271) %215, ptr addrspace(271) %217, align 4, !dbg !703
  %218 = load ptr addrspace(271), ptr %2, align 4, !dbg !704
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !705
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !705
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 2048, !dbg !706
  %222 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !707
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 1076, !dbg !707
  store ptr addrspace(271) %221, ptr addrspace(271) %223, align 4, !dbg !708
  %224 = load ptr addrspace(271), ptr %2, align 4, !dbg !709
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 16, !dbg !710
  %226 = load ptr addrspace(271), ptr addrspace(271) %225, align 4, !dbg !710
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 2112, !dbg !711
  %228 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !712
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 1100, !dbg !712
  store ptr addrspace(271) %227, ptr addrspace(271) %229, align 4, !dbg !713
  %230 = load ptr addrspace(271), ptr %2, align 4, !dbg !714
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 16, !dbg !715
  %232 = load ptr addrspace(271), ptr addrspace(271) %231, align 4, !dbg !715
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 2176, !dbg !716
  %234 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !717
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 1116, !dbg !717
  store ptr addrspace(271) %233, ptr addrspace(271) %235, align 4, !dbg !718
  %236 = load ptr addrspace(271), ptr %2, align 4, !dbg !719
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 16, !dbg !720
  %238 = load ptr addrspace(271), ptr addrspace(271) %237, align 4, !dbg !720
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 2240, !dbg !721
  %240 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !722
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 1112, !dbg !722
  store ptr addrspace(271) %239, ptr addrspace(271) %241, align 4, !dbg !723
  %242 = load ptr addrspace(271), ptr %2, align 4, !dbg !724
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 16, !dbg !725
  %244 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !725
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 2304, !dbg !726
  %246 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !727
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 1080, !dbg !727
  store ptr addrspace(271) %245, ptr addrspace(271) %247, align 4, !dbg !728
  %248 = load ptr addrspace(271), ptr %2, align 4, !dbg !729
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 16, !dbg !730
  %250 = load ptr addrspace(271), ptr addrspace(271) %249, align 4, !dbg !730
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 2368, !dbg !731
  %252 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !732
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 1088, !dbg !732
  store ptr addrspace(271) %251, ptr addrspace(271) %253, align 4, !dbg !733
  %254 = load ptr addrspace(271), ptr %2, align 4, !dbg !734
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 16, !dbg !735
  %256 = load ptr addrspace(271), ptr addrspace(271) %255, align 4, !dbg !735
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 2432, !dbg !736
  %258 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !737
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 1084, !dbg !737
  store ptr addrspace(271) %257, ptr addrspace(271) %259, align 4, !dbg !738
  %260 = load ptr addrspace(271), ptr %2, align 4, !dbg !739
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 16, !dbg !740
  %262 = load ptr addrspace(271), ptr addrspace(271) %261, align 4, !dbg !740
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 2496, !dbg !741
  %264 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !742
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 1156, !dbg !742
  store ptr addrspace(271) %263, ptr addrspace(271) %265, align 4, !dbg !743
  %266 = load ptr addrspace(271), ptr %2, align 4, !dbg !744
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 16, !dbg !745
  %268 = load ptr addrspace(271), ptr addrspace(271) %267, align 4, !dbg !745
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 2752, !dbg !746
  %270 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !747
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 1180, !dbg !747
  store ptr addrspace(271) %269, ptr addrspace(271) %271, align 4, !dbg !748
  %272 = load ptr addrspace(271), ptr %2, align 4, !dbg !749
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 16, !dbg !750
  %274 = load ptr addrspace(271), ptr addrspace(271) %273, align 4, !dbg !750
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 2816, !dbg !751
  %276 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !752
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 1236, !dbg !752
  store ptr addrspace(271) %275, ptr addrspace(271) %277, align 4, !dbg !753
  %278 = load ptr addrspace(271), ptr %2, align 4, !dbg !754
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 16, !dbg !755
  %280 = load ptr addrspace(271), ptr addrspace(271) %279, align 4, !dbg !755
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 2880, !dbg !756
  %282 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !757
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 1224, !dbg !757
  store ptr addrspace(271) %281, ptr addrspace(271) %283, align 4, !dbg !758
  %284 = load ptr addrspace(271), ptr %2, align 4, !dbg !759
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 16, !dbg !760
  %286 = load ptr addrspace(271), ptr addrspace(271) %285, align 4, !dbg !760
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 2944, !dbg !761
  %288 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !762
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 1228, !dbg !762
  store ptr addrspace(271) %287, ptr addrspace(271) %289, align 4, !dbg !763
  %290 = load ptr addrspace(271), ptr %2, align 4, !dbg !764
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 16, !dbg !765
  %292 = load ptr addrspace(271), ptr addrspace(271) %291, align 4, !dbg !765
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 3008, !dbg !766
  %294 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !767
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 1232, !dbg !767
  store ptr addrspace(271) %293, ptr addrspace(271) %295, align 4, !dbg !768
  %296 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !769
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 1104, !dbg !769
  store ptr addrspace(271) null, ptr addrspace(271) %297, align 4, !dbg !770
  %298 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !771
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 1108, !dbg !771
  store ptr addrspace(271) null, ptr addrspace(271) %299, align 4, !dbg !772
  %300 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !773
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 1144, !dbg !773
  store ptr addrspace(271) null, ptr addrspace(271) %301, align 4, !dbg !774
  %302 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !775
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 1204, !dbg !775
  store ptr addrspace(271) null, ptr addrspace(271) %303, align 4, !dbg !776
  %304 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !777
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %304, i32 1240, !dbg !777
  store ptr addrspace(271) null, ptr addrspace(271) %305, align 4, !dbg !778
  %306 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !779
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 1008, !dbg !780
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !781
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 4, !dbg !782
  %310 = load ptr addrspace(271), ptr addrspace(271) %309, align 4, !dbg !782
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 4, !dbg !783
  %312 = load i32, ptr addrspace(271) %311, align 4, !dbg !783
  %313 = and i32 %312, -4, !dbg !784
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 %313, !dbg !785
  %315 = addrspacecast ptr addrspace(271) %314 to ptr, !dbg !786
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 1056, !dbg !787
  %317 = addrspacecast ptr addrspace(271) %316 to ptr, !dbg !788
  call void @Flash_Create(ptr noundef %308, ptr noundef %315, ptr noundef %317) #5, !dbg !789
  %318 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !790
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 1008, !dbg !791
  %320 = addrspacecast ptr addrspace(271) %319 to ptr, !dbg !792
  call void @Flash_Play(ptr noundef %320, i32 noundef 1) #5, !dbg !793
  %321 = call i32 @Rand_Libc() #5, !dbg !794
  %322 = srem i32 %321, 32, !dbg !795
  %323 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !796
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 1340, !dbg !797
  store i32 %322, ptr addrspace(271) %324, align 4, !dbg !798
  %325 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !799
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 4, !dbg !800
  %327 = load ptr addrspace(271), ptr addrspace(271) %326, align 4, !dbg !800
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 32, !dbg !801
  %329 = load i32, ptr addrspace(271) %328, align 4, !dbg !801
  %330 = and i32 %329, -4, !dbg !802
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 %330, !dbg !803
  store ptr addrspace(271) %331, ptr %2, align 4, !dbg !804, !DIAssignID !805
    #dbg_assign(ptr addrspace(271) %331, !505, !DIExpression(), !805, ptr %2, !DIExpression(), !509)
  %332 = addrspacecast ptr addrspace(271) %331 to ptr, !dbg !806
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %332, ptr noundef %332) #5, !dbg !807
  %333 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !808
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 4, !dbg !809
  %335 = load ptr addrspace(271), ptr addrspace(271) %334, align 4, !dbg !809
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 36, !dbg !810
  %337 = load i32, ptr addrspace(271) %336, align 4, !dbg !810
  %338 = and i32 %337, -4, !dbg !811
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 %338, !dbg !812
  %340 = addrspacecast ptr addrspace(271) %339 to ptr, !dbg !813
  %341 = load ptr addrspace(271), ptr %2, align 4, !dbg !814
  %342 = addrspacecast ptr addrspace(271) %341 to ptr, !dbg !814
  call void @IconWin_Init(ptr noundef %340, ptr noundef %342) #5, !dbg !815
  call void @IconWin_Open() #5, !dbg !816
  call void @IconWin_SetIcon(i32 noundef 1) #5, !dbg !817
  %343 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !818
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 4, !dbg !819
  %345 = load ptr addrspace(271), ptr addrspace(271) %344, align 4, !dbg !819
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 48, !dbg !820
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !820
  %348 = and i32 %347, -4, !dbg !821
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 %348, !dbg !822
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 12, !dbg !823
  store ptr addrspace(271) %349, ptr addrspace(271) %350, align 4, !dbg !824
  %351 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !825
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 4, !dbg !826
  %353 = load ptr addrspace(271), ptr addrspace(271) %352, align 4, !dbg !826
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 44, !dbg !827
  %355 = load i32, ptr addrspace(271) %354, align 4, !dbg !827
  %356 = and i32 %355, -4, !dbg !828
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 %356, !dbg !829
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 16, !dbg !830
  store ptr addrspace(271) %357, ptr addrspace(271) %358, align 4, !dbg !831
  %359 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !832
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 4, !dbg !833
  %361 = load ptr addrspace(271), ptr addrspace(271) %360, align 4, !dbg !833
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 56, !dbg !834
  %363 = load i32, ptr addrspace(271) %362, align 4, !dbg !834
  %364 = and i32 %363, -4, !dbg !835
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 %364, !dbg !836
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 20, !dbg !837
  store ptr addrspace(271) %365, ptr addrspace(271) %366, align 4, !dbg !838
    #dbg_value(i32 0, !506, !DIExpression(), !509)
    #dbg_value(i32 0, !506, !DIExpression(), !509)
  %367 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !839
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 24, !dbg !842
  %369 = addrspacecast ptr addrspace(271) %368 to ptr, !dbg !843
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 12, !dbg !844
  %371 = load ptr addrspace(271), ptr addrspace(271) %370, align 4, !dbg !844
  %372 = addrspacecast ptr addrspace(271) %371 to ptr, !dbg !845
  call void @TextBox_Init(ptr noundef %369, ptr noundef %372, i32 noundef 0) #5, !dbg !846
  %373 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !847
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 24, !dbg !847
  %375 = addrspacecast ptr addrspace(271) %374 to ptr, !dbg !847
  call void @TextBox_SetUnk50(ptr noundef %375, i32 noundef 0) #5, !dbg !847
    #dbg_value(i32 1, !506, !DIExpression(), !509)
  %376 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !839
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 164, !dbg !839
  %378 = addrspacecast ptr addrspace(271) %377 to ptr, !dbg !843
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 12, !dbg !844
  %380 = load ptr addrspace(271), ptr addrspace(271) %379, align 4, !dbg !844
  %381 = addrspacecast ptr addrspace(271) %380 to ptr, !dbg !845
  call void @TextBox_Init(ptr noundef %378, ptr noundef %381, i32 noundef 0) #5, !dbg !846
  %382 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !847
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %382, i32 164, !dbg !847
  %384 = addrspacecast ptr addrspace(271) %383 to ptr, !dbg !847
  call void @TextBox_SetUnk50(ptr noundef %384, i32 noundef 0) #5, !dbg !847
    #dbg_value(i32 2, !506, !DIExpression(), !509)
  %385 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !839
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 304, !dbg !839
  %387 = addrspacecast ptr addrspace(271) %386 to ptr, !dbg !843
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 12, !dbg !844
  %389 = load ptr addrspace(271), ptr addrspace(271) %388, align 4, !dbg !844
  %390 = addrspacecast ptr addrspace(271) %389 to ptr, !dbg !845
  call void @TextBox_Init(ptr noundef %387, ptr noundef %390, i32 noundef 0) #5, !dbg !846
  %391 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !847
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 304, !dbg !847
  %393 = addrspacecast ptr addrspace(271) %392 to ptr, !dbg !847
  call void @TextBox_SetUnk50(ptr noundef %393, i32 noundef 0) #5, !dbg !847
    #dbg_value(i32 3, !506, !DIExpression(), !509)
  %394 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !839
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 444, !dbg !839
  %396 = addrspacecast ptr addrspace(271) %395 to ptr, !dbg !843
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 12, !dbg !844
  %398 = load ptr addrspace(271), ptr addrspace(271) %397, align 4, !dbg !844
  %399 = addrspacecast ptr addrspace(271) %398 to ptr, !dbg !845
  call void @TextBox_Init(ptr noundef %396, ptr noundef %399, i32 noundef 0) #5, !dbg !846
  %400 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !847
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %400, i32 444, !dbg !847
  %402 = addrspacecast ptr addrspace(271) %401 to ptr, !dbg !847
  call void @TextBox_SetUnk50(ptr noundef %402, i32 noundef 0) #5, !dbg !847
    #dbg_value(i32 4, !506, !DIExpression(), !509)
  %403 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !839
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 584, !dbg !839
  %405 = addrspacecast ptr addrspace(271) %404 to ptr, !dbg !843
  %406 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 12, !dbg !844
  %407 = load ptr addrspace(271), ptr addrspace(271) %406, align 4, !dbg !844
  %408 = addrspacecast ptr addrspace(271) %407 to ptr, !dbg !845
  call void @TextBox_Init(ptr noundef %405, ptr noundef %408, i32 noundef 0) #5, !dbg !846
  %409 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !847
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %409, i32 584, !dbg !847
  %411 = addrspacecast ptr addrspace(271) %410 to ptr, !dbg !847
  call void @TextBox_SetUnk50(ptr noundef %411, i32 noundef 1) #5, !dbg !847
    #dbg_value(i32 5, !506, !DIExpression(), !509)
  %412 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !839
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %412, i32 724, !dbg !839
  %414 = addrspacecast ptr addrspace(271) %413 to ptr, !dbg !843
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %412, i32 12, !dbg !844
  %416 = load ptr addrspace(271), ptr addrspace(271) %415, align 4, !dbg !844
  %417 = addrspacecast ptr addrspace(271) %416 to ptr, !dbg !845
  call void @TextBox_Init(ptr noundef %414, ptr noundef %417, i32 noundef 0) #5, !dbg !846
  %418 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !847
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %418, i32 724, !dbg !847
  %420 = addrspacecast ptr addrspace(271) %419 to ptr, !dbg !847
  call void @TextBox_SetUnk50(ptr noundef %420, i32 noundef 1) #5, !dbg !847
    #dbg_value(i32 6, !506, !DIExpression(), !509)
  %421 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !849
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %421, i32 864, !dbg !850
  %423 = addrspacecast ptr addrspace(271) %422 to ptr, !dbg !851
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %421, i32 20, !dbg !852
  %425 = load ptr addrspace(271), ptr addrspace(271) %424, align 4, !dbg !852
  %426 = addrspacecast ptr addrspace(271) %425 to ptr, !dbg !853
  call void @TextBox_Init(ptr noundef %423, ptr noundef %426, i32 noundef 0) #5, !dbg !854
  %427 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !855
  %428 = getelementptr inbounds nuw i8, ptr addrspace(271) %427, i32 864, !dbg !856
  %429 = addrspacecast ptr addrspace(271) %428 to ptr, !dbg !857
  call void @TextBox_SetUnk50(ptr noundef %429, i32 noundef 0) #5, !dbg !858
  %430 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !859
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %430, i32 864, !dbg !860
  %432 = addrspacecast ptr addrspace(271) %431 to ptr, !dbg !861
  call void @TextBox_SetLineOffsets(ptr noundef %432, i32 noundef 12, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !862
  %433 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !863
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %433, i32 444, !dbg !863
  %435 = addrspacecast ptr addrspace(271) %434 to ptr, !dbg !864
  call void @TextBox_SetMaxWidth(ptr noundef %435, i32 noundef 235) #5, !dbg !865
  %436 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !866
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %436, i32 444, !dbg !866
  %438 = addrspacecast ptr addrspace(271) %437 to ptr, !dbg !867
  call void @TextBox_SetLineOffsets(ptr noundef %438, i32 noundef 0, i32 noundef -10, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !868
  %439 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !869
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 4, !dbg !870
  %441 = load ptr addrspace(271), ptr addrspace(271) %440, align 4, !dbg !870
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 52, !dbg !871
  %443 = load i32, ptr addrspace(271) %442, align 4, !dbg !871
  %444 = and i32 %443, -4, !dbg !872
  %445 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 %444, !dbg !873
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 1004, !dbg !874
  store ptr addrspace(271) %445, ptr addrspace(271) %446, align 4, !dbg !875
  %447 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !876
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 1332, !dbg !877
  store i32 -1, ptr addrspace(271) %448, align 4, !dbg !878
  %449 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !879
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %449, i32 1352, !dbg !880
  store i32 0, ptr addrspace(271) %450, align 4, !dbg !881
  %451 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !882
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 1304, !dbg !883
  store i32 15, ptr addrspace(271) %452, align 4, !dbg !884
  %453 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !885
  %454 = getelementptr inbounds nuw i8, ptr addrspace(271) %453, i32 1380, !dbg !886
  store i8 0, ptr addrspace(271) %454, align 4, !dbg !887
  %455 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !888
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %455, i32 2068, !dbg !889
  store i32 0, ptr addrspace(271) %456, align 4, !dbg !890
  %457 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !891
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 2072, !dbg !892
  store i32 0, ptr addrspace(271) %458, align 4, !dbg !893
  %459 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !894
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %459, i32 1328, !dbg !895
  store i32 0, ptr addrspace(271) %460, align 4, !dbg !896
  %461 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !897
  %462 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 1372, !dbg !898
  store i32 0, ptr addrspace(271) %462, align 4, !dbg !899
  %463 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !900
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %463, i32 1596, !dbg !901
  %465 = load i32, ptr addrspace(271) %464, align 4, !dbg !901
  %466 = mul nsw i32 %465, 5, !dbg !902
  %467 = getelementptr inbounds nuw i8, ptr addrspace(271) %463, i32 1600, !dbg !903
  %468 = load i32, ptr addrspace(271) %467, align 4, !dbg !903
  %469 = add nsw i32 %466, %468, !dbg !904
  %470 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !905
  %471 = getelementptr inbounds nuw i8, ptr addrspace(271) %470, i32 1384, !dbg !906
  store i32 %469, ptr addrspace(271) %471, align 4, !dbg !907
  %472 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !908
  %473 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 1388, !dbg !909
  %474 = addrspacecast ptr addrspace(271) %473 to ptr, !dbg !910
  %475 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 1348, !dbg !911
  %476 = addrspacecast ptr addrspace(271) %475 to ptr, !dbg !912
  %477 = call i32 @UbScore_Fill(i32 noundef 1, ptr noundef %474, ptr noundef %476) #5, !dbg !913
  %478 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !914
  %479 = getelementptr inbounds nuw i8, ptr addrspace(271) %478, i32 1356, !dbg !915
  store i32 %477, ptr addrspace(271) %479, align 4, !dbg !916
  %480 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !917
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %480, i32 1004, !dbg !918
  %482 = load ptr addrspace(271), ptr addrspace(271) %481, align 4, !dbg !918
  %483 = addrspacecast ptr addrspace(271) %482 to ptr, !dbg !917
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %480, i32 1388, !dbg !919
  %485 = addrspacecast ptr addrspace(271) %484 to ptr, !dbg !920
  call void @UbScore_CalcPoints(ptr noundef %483, ptr noundef %485) #5, !dbg !921
  %486 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !922
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %486, i32 1388, !dbg !923
  %488 = addrspacecast ptr addrspace(271) %487 to ptr, !dbg !924
  %489 = call i32 @UbScore_CalcRank(i32 noundef 1, ptr noundef %488) #5, !dbg !925
    #dbg_value(i32 %489, !507, !DIExpression(), !509)
  %490 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !926
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 1356, !dbg !928
  %492 = load i32, ptr addrspace(271) %491, align 4, !dbg !928
  %493 = icmp eq i32 %492, 0, !dbg !929
  br i1 %493, label %494, label %570, !dbg !930

494:                                              ; preds = %1
  %495 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 1384, !dbg !931
  %496 = load i32, ptr addrspace(271) %495, align 4, !dbg !931
  %497 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 1388, !dbg !933
  %498 = addrspacecast ptr addrspace(271) %497 to ptr, !dbg !934
  %499 = call i32 @UbScore_SaveMissionBest(i32 noundef %496, i32 noundef %489, ptr noundef %498) #5, !dbg !935
  %500 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !936
  %501 = getelementptr inbounds nuw i8, ptr addrspace(271) %500, i32 1364, !dbg !937
  store i32 %499, ptr addrspace(271) %501, align 4, !dbg !938
  %502 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !939
  %503 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 1384, !dbg !941
  %504 = load i32, ptr addrspace(271) %503, align 4, !dbg !941
  %505 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 1368, !dbg !942
  %506 = addrspacecast ptr addrspace(271) %505 to ptr, !dbg !943
    #dbg_value(i32 %504, !450, !DIExpression(), !944)
    #dbg_value(ptr %506, !451, !DIExpression(), !944)
    #dbg_value(i32 0, !452, !DIExpression(), !944)
  store i32 0, ptr %506, align 4, !dbg !946
    #dbg_value(i32 0, !453, !DIExpression(), !944)
  %507 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !947
  br label %508, !dbg !948

508:                                              ; preds = %526, %494
  %509 = phi ptr addrspace(271) [ %507, %494 ], [ %527, %526 ], !dbg !947
  %510 = phi i32 [ 0, %494 ], [ %528, %526 ]
  %511 = phi i32 [ 0, %494 ], [ %530, %526 ]
  %512 = phi i32 [ 0, %494 ], [ %529, %526 ]
    #dbg_value(i32 %511, !453, !DIExpression(), !944)
    #dbg_value(i32 %512, !452, !DIExpression(), !944)
  %513 = getelementptr inbounds nuw i8, ptr addrspace(271) %509, i32 652, !dbg !949
  %514 = getelementptr inbounds nuw %struct.PSaveMission, ptr addrspace(271) %513, i32 %511, !dbg !950
  %515 = load i8, ptr addrspace(271) %514, align 4, !dbg !951
  %516 = icmp eq i8 %515, 0, !dbg !952
  br i1 %516, label %517, label %521, !dbg !953

517:                                              ; preds = %508
  %518 = icmp eq i32 %504, %511, !dbg !954
  br i1 %518, label %519, label %526, !dbg !955

519:                                              ; preds = %517
    #dbg_value(i32 1, !452, !DIExpression(), !944)
  store i8 1, ptr addrspace(271) %514, align 4, !dbg !956
  %520 = load i32, ptr %506, align 4, !dbg !957
  br label %521, !dbg !958

521:                                              ; preds = %519, %508
  %522 = phi i32 [ %520, %519 ], [ %510, %508 ]
  %523 = phi i32 [ 1, %519 ], [ %512, %508 ]
  %524 = add nsw i32 %522, 1, !dbg !959
  store i32 %524, ptr %506, align 4, !dbg !959
  %525 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !947
  br label %526, !dbg !960

526:                                              ; preds = %521, %517
  %527 = phi ptr addrspace(271) [ %509, %517 ], [ %525, %521 ]
  %528 = phi i32 [ %510, %517 ], [ %524, %521 ]
  %529 = phi i32 [ %512, %517 ], [ %523, %521 ], !dbg !944
    #dbg_value(i32 %529, !452, !DIExpression(), !944)
  %530 = add nuw nsw i32 %511, 1, !dbg !960
    #dbg_value(i32 %530, !453, !DIExpression(), !944)
  %531 = icmp eq i32 %530, 100, !dbg !961
  br i1 %531, label %532, label %508, !dbg !962, !llvm.loop !963

532:                                              ; preds = %526
  %533 = icmp eq i32 %528, 100, !dbg !966
  %534 = icmp ne i32 %529, 0
  %535 = select i1 %533, i1 %534, i1 false, !dbg !967
  br i1 %535, label %536, label %540, !dbg !967

536:                                              ; preds = %532
  %537 = getelementptr inbounds nuw i8, ptr addrspace(271) %527, i32 520, !dbg !968
  %538 = load i32, ptr addrspace(271) %537, align 4, !dbg !969
  %539 = or i32 %538, 4, !dbg !970
  store i32 %539, ptr addrspace(271) %537, align 4, !dbg !971
  br label %542, !dbg !972

540:                                              ; preds = %532
  %541 = icmp eq i32 %529, 0, !dbg !973
  br i1 %541, label %570, label %542, !dbg !974

542:                                              ; preds = %536, %540
  %543 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !975
  %544 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 1368, !dbg !978
  %545 = load i32, ptr addrspace(271) %544, align 4, !dbg !978
  switch i32 %545, label %570 [
    i32 30, label %546
    i32 50, label %552
    i32 100, label %560
  ], !dbg !979

546:                                              ; preds = %542
  %547 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 1372, !dbg !980
  store i32 1, ptr addrspace(271) %547, align 4, !dbg !982
  %548 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !983
  %549 = getelementptr inbounds nuw i8, ptr addrspace(271) %548, i32 520, !dbg !984
  %550 = load i32, ptr addrspace(271) %549, align 4, !dbg !985
  %551 = or i32 %550, 1, !dbg !986
  store i32 %551, ptr addrspace(271) %549, align 4, !dbg !987
  br label %570, !dbg !988

552:                                              ; preds = %542
  %553 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 1372, !dbg !989
  store i32 2, ptr addrspace(271) %553, align 4, !dbg !992
  %554 = call i32 @UbScore_GetRewardItem(i32 noundef 1) #5, !dbg !993
  %555 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !994
  %556 = getelementptr inbounds nuw i8, ptr addrspace(271) %555, i32 1376, !dbg !995
  store i32 %554, ptr addrspace(271) %556, align 4, !dbg !996
  %557 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !997
  %558 = getelementptr inbounds nuw i8, ptr addrspace(271) %557, i32 1376, !dbg !998
  %559 = load i32, ptr addrspace(271) %558, align 4, !dbg !998
  call void @Save_AddItem(i32 noundef %559) #5, !dbg !999
  br label %570, !dbg !1000

560:                                              ; preds = %542
  %561 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 1360, !dbg !1001
  store i32 1, ptr addrspace(271) %561, align 4, !dbg !1004
  %562 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1005
  %563 = getelementptr inbounds nuw i8, ptr addrspace(271) %562, i32 1372, !dbg !1006
  store i32 3, ptr addrspace(271) %563, align 4, !dbg !1007
  %564 = call i32 @UbScore_GetRewardItem(i32 noundef 2) #5, !dbg !1008
  %565 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1009
  %566 = getelementptr inbounds nuw i8, ptr addrspace(271) %565, i32 1376, !dbg !1010
  store i32 %564, ptr addrspace(271) %566, align 4, !dbg !1011
  %567 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1012
  %568 = getelementptr inbounds nuw i8, ptr addrspace(271) %567, i32 1376, !dbg !1013
  %569 = load i32, ptr addrspace(271) %568, align 4, !dbg !1013
  call void @Save_AddItem(i32 noundef %569) #5, !dbg !1014
  br label %570, !dbg !1015

570:                                              ; preds = %542, %540, %552, %560, %546, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1016
  ret void, !dbg !1017
}

; Function Attrs: noimplicitfloat
declare !dbg !1018 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1022 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1025 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1028 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1031 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1035 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1038 dso_local i32 @Rand_Libc() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1041 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1044 dso_local void @IconWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1045 dso_local void @IconWin_SetIcon(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1046 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1050 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1053 dso_local void @TextBox_SetLineOffsets(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1056 dso_local void @TextBox_SetMaxWidth(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1057 dso_local i32 @UbScore_Fill(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1061 dso_local void @UbScore_CalcPoints(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1065 dso_local i32 @UbScore_CalcRank(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1068 dso_local i32 @UbScore_SaveMissionBest(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1071 dso_local i32 @UbScore_GetRewardItem(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1074 dso_local void @Save_AddItem(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisResult_Term() local_unnamed_addr #2 !dbg !1075 {
  tail call void @IconWin_Term() #5, !dbg !1078
    #dbg_value(i32 0, !1077, !DIExpression(), !1079)
    #dbg_value(i32 poison, !1077, !DIExpression(), !1079)
  %1 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1080
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1008, !dbg !1083
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1084
  tail call void @Flash_Destroy(ptr noundef %3) #5, !dbg !1085
    #dbg_value(i32 poison, !1077, !DIExpression(), !1079)
  %4 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1086
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1088
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1088
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1089
  br i1 %7, label %13, label %8, !dbg !1090

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1091
  tail call void @Heap_Free(ptr noundef %9) #5, !dbg !1093
  %10 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1094
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1095
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !1096
  %12 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1097
  br label %13, !dbg !1099

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !1097
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1100
  br i1 %15, label %18, label %16, !dbg !1101

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1102
  tail call void @Heap_Free(ptr noundef %17) #5, !dbg !1104
  store ptr addrspace(271) null, ptr @gMisResult, align 4, !dbg !1105
  br label %18, !dbg !1106

18:                                               ; preds = %16, %13
  ret void, !dbg !1107
}

; Function Attrs: noimplicitfloat
declare !dbg !1108 dso_local void @IconWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1109 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1112 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisResult_Draw() local_unnamed_addr #2 !dbg !1115 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1140
    #dbg_assign(i1 poison, !1117, !DIExpression(), !1140, ptr %1, !DIExpression(), !1141)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !1142
    #dbg_assign(i1 poison, !1123, !DIExpression(), !1142, ptr %2, !DIExpression(), !1141)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1143
    #dbg_assign(i1 poison, !1132, !DIExpression(), !1143, ptr %3, !DIExpression(), !1141)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !1144
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1145
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1146
  %4 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1147
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1052, !dbg !1148
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1148
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1147
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #5, !dbg !1149
  %8 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1150
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1008, !dbg !1151
    #dbg_value(ptr addrspace(271) %9, !1136, !DIExpression(), !1141)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1152
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull %1) #5, !dbg !1153
  %11 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1154
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1340, !dbg !1155
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1156
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %13, i32 noundef 0) #5, !dbg !1157
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #5, !dbg !1158
  %14 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1159
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1344, !dbg !1160
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1161
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %16, i32 noundef 0) #5, !dbg !1162
  %17 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1163
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1596, !dbg !1164
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1164
  %20 = mul nsw i32 %19, 5, !dbg !1165
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1600, !dbg !1166
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1166
    #dbg_value(i32 poison, !1139, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #5, !dbg !1167
  %23 = add i32 %22, 216, !dbg !1168
  %24 = add i32 %23, %20, !dbg !1169
  %25 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1170
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 444, !dbg !1170
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1171
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %24, ptr noundef %27) #5, !dbg !1172
  store i32 0, ptr %2, align 4, !dbg !1173, !DIAssignID !1174
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1174, ptr %2, !DIExpression(), !1141)
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1175
  store i32 64, ptr %28, align 4, !dbg !1176, !DIAssignID !1177
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1177, ptr %28, !DIExpression(), !1141)
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1178
  store i32 512, ptr %29, align 4, !dbg !1179, !DIAssignID !1180
    #dbg_assign(i32 512, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1180, ptr %29, !DIExpression(), !1141)
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1181
  store i32 128, ptr %30, align 4, !dbg !1182, !DIAssignID !1183
    #dbg_assign(i32 128, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1183, ptr %30, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #5, !dbg !1184
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1185
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #5, !dbg !1186
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1187
  store i32 0, ptr %2, align 4, !dbg !1188, !DIAssignID !1189
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1189, ptr %2, !DIExpression(), !1141)
  store i32 32, ptr %28, align 4, !dbg !1190, !DIAssignID !1191
    #dbg_assign(i32 32, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1191, ptr %28, !DIExpression(), !1141)
  store i32 32, ptr %29, align 4, !dbg !1192, !DIAssignID !1193
    #dbg_assign(i32 32, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1193, ptr %29, !DIExpression(), !1141)
  store i32 64, ptr %30, align 4, !dbg !1194, !DIAssignID !1195
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1195, ptr %30, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #5, !dbg !1196
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1197
  %31 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1198
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1352, !dbg !1200
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1200
  %34 = icmp ne i32 %33, 0, !dbg !1201
  %35 = zext i1 %34 to i32
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %35) #5, !dbg !1202
  store i32 32, ptr %2, align 4, !dbg !1203, !DIAssignID !1204
    #dbg_assign(i32 32, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1204, ptr %2, !DIExpression(), !1141)
  store i32 32, ptr %28, align 4, !dbg !1205, !DIAssignID !1206
    #dbg_assign(i32 32, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1206, ptr %28, !DIExpression(), !1141)
  store i32 64, ptr %29, align 4, !dbg !1207, !DIAssignID !1208
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1208, ptr %29, !DIExpression(), !1141)
  store i32 64, ptr %30, align 4, !dbg !1209, !DIAssignID !1210
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1210, ptr %30, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #5, !dbg !1211
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1212
  %36 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1213
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2044, !dbg !1215
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1215
  %39 = icmp eq i32 %38, 0, !dbg !1216
  br i1 %39, label %46, label %40, !dbg !1217

40:                                               ; preds = %0
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1352, !dbg !1218
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1218
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1348, !dbg !1219
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1219
  %45 = icmp slt i32 %42, %44, !dbg !1220
  br i1 %45, label %47, label %46, !dbg !1221

46:                                               ; preds = %40, %0
  br label %47

47:                                               ; preds = %40, %46
  %48 = phi i32 [ 0, %46 ], [ 1, %40 ]
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %48) #5, !dbg !1222
    #dbg_value(i32 0, !1138, !DIExpression(), !1141)
  %49 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1223
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 2040, !dbg !1225
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1225
  %52 = icmp sgt i32 %51, 0, !dbg !1226
  br i1 %52, label %53, label %70, !dbg !1227

53:                                               ; preds = %47, %53
  %54 = phi i32 [ %55, %53 ], [ 0, %47 ]
    #dbg_value(i32 %54, !1138, !DIExpression(), !1141)
  %55 = add nuw nsw i32 %54, 1, !dbg !1228
  %56 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef %55) #5, !dbg !1230
  %57 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1231
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1404, !dbg !1232
  %59 = getelementptr inbounds nuw %struct.UbScoreLine, ptr addrspace(271) %58, i32 %54, !dbg !1231
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1233
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.10, i32 noundef 0, i32 noundef 5, i32 noundef %60, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #5, !dbg !1234
  %61 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1235
  %62 = getelementptr inbounds nuw %struct.UbScoreLine, ptr addrspace(271) %61, i32 %54, !dbg !1235
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 1412, !dbg !1236
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1236
  %65 = mul nsw i32 %64, 100, !dbg !1237
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 0, i32 noundef 6, i32 noundef %65, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #5, !dbg !1238
    #dbg_value(i32 %55, !1138, !DIExpression(), !1141)
  %66 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1223
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 2040, !dbg !1225
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1225
  %69 = icmp slt i32 %55, %68, !dbg !1239
  br i1 %69, label %53, label %70, !dbg !1240, !llvm.loop !1241

70:                                               ; preds = %53, %47
  br label %71, !dbg !1244

71:                                               ; preds = %70, %106
  %72 = phi i32 [ %73, %106 ], [ 0, %70 ]
    #dbg_value(i32 %72, !1138, !DIExpression(), !1141)
  %73 = add nuw nsw i32 %72, 1, !dbg !1245
  %74 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.12, i32 noundef %73) #5, !dbg !1248
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1249
  %75 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1250
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 1352, !dbg !1252
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1252
  %78 = mul nsw i32 %77, 3, !dbg !1253
  %79 = add nuw nsw i32 %72, -3, !dbg !1254
  %80 = add i32 %79, %78, !dbg !1255
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 2044, !dbg !1256
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1256
  %83 = icmp slt i32 %80, %82, !dbg !1257
  br i1 %83, label %85, label %84, !dbg !1258

84:                                               ; preds = %71
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1259
  br label %106, !dbg !1261

85:                                               ; preds = %71
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 1) #5, !dbg !1262
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #5, !dbg !1264
  %86 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1265
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 1452, !dbg !1266
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 2028, !dbg !1267
  %89 = getelementptr inbounds nuw i32, ptr addrspace(271) %88, i32 %72, !dbg !1268
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1268
  %91 = getelementptr inbounds %struct.UbScoreLine, ptr addrspace(271) %87, i32 %90, !dbg !1265
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !1269
  %93 = add nsw i32 %92, 32, !dbg !1270
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 24, !dbg !1271
  %95 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %94, i32 %72, !dbg !1272
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !1273
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %93, ptr noundef %96) #5, !dbg !1274
  %97 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.12, i32 noundef %73) #5, !dbg !1275
  %98 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1276
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 2028, !dbg !1277
  %100 = getelementptr inbounds nuw i32, ptr addrspace(271) %99, i32 %72, !dbg !1278
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1278
  %102 = getelementptr %struct.UbScoreLine, ptr addrspace(271) %98, i32 %101, !dbg !1276
  %103 = getelementptr i8, ptr addrspace(271) %102, i32 1460, !dbg !1279
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !1279
  %105 = mul nsw i32 %104, 100, !dbg !1280
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 0, i32 noundef 5, i32 noundef %105, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #5, !dbg !1281
  br label %106

106:                                              ; preds = %84, %85
    #dbg_value(i32 %73, !1138, !DIExpression(), !1141)
  %107 = icmp eq i32 %73, 3, !dbg !1282
  br i1 %107, label %108, label %71, !dbg !1283, !llvm.loop !1284

108:                                              ; preds = %106
    #dbg_value(i32 1, !1138, !DIExpression(), !1141)
  store i32 0, ptr %2, align 4, !dbg !1286, !DIAssignID !1289
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1289, ptr %2, !DIExpression(), !1141)
  store i32 32, ptr %28, align 4, !dbg !1290, !DIAssignID !1291
    #dbg_assign(i32 32, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1291, ptr %28, !DIExpression(), !1141)
  store i32 256, ptr %29, align 4, !dbg !1292, !DIAssignID !1293
    #dbg_assign(i32 256, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1293, ptr %29, !DIExpression(), !1141)
  store i32 64, ptr %30, align 4, !dbg !1294, !DIAssignID !1295
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1295, ptr %30, !DIExpression(), !1141)
  %109 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 2) #5, !dbg !1296
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1297
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1298
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1299
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1300
    #dbg_value(i32 2, !1138, !DIExpression(), !1141)
  store i32 0, ptr %2, align 4, !dbg !1301, !DIAssignID !1289
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1289, ptr %2, !DIExpression(), !1141)
  store i32 64, ptr %28, align 4, !dbg !1302, !DIAssignID !1291
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1291, ptr %28, !DIExpression(), !1141)
  store i32 256, ptr %29, align 4, !dbg !1303, !DIAssignID !1293
    #dbg_assign(i32 256, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1293, ptr %29, !DIExpression(), !1141)
  store i32 96, ptr %30, align 4, !dbg !1304, !DIAssignID !1295
    #dbg_assign(i32 96, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1295, ptr %30, !DIExpression(), !1141)
  %110 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 3) #5, !dbg !1296
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1297
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1298
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1299
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1300
    #dbg_value(i32 3, !1138, !DIExpression(), !1141)
  store i32 0, ptr %2, align 4, !dbg !1305, !DIAssignID !1289
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1289, ptr %2, !DIExpression(), !1141)
  store i32 96, ptr %28, align 4, !dbg !1306, !DIAssignID !1291
    #dbg_assign(i32 96, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1291, ptr %28, !DIExpression(), !1141)
  store i32 256, ptr %29, align 4, !dbg !1307, !DIAssignID !1293
    #dbg_assign(i32 256, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1293, ptr %29, !DIExpression(), !1141)
  store i32 128, ptr %30, align 4, !dbg !1308, !DIAssignID !1295
    #dbg_assign(i32 128, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1295, ptr %30, !DIExpression(), !1141)
  %111 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 4) #5, !dbg !1296
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1297
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1298
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1299
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1300
    #dbg_value(i32 4, !1138, !DIExpression(), !1141)
  %112 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1309
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 2052, !dbg !1310
  %114 = load i16, ptr addrspace(271) %113, align 4, !dbg !1310
  %115 = sext i16 %114 to i32, !dbg !1309
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 4, i32 noundef 2, i32 noundef %115, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1311
  %116 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1312
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 2054, !dbg !1313
  %118 = load i16, ptr addrspace(271) %117, align 2, !dbg !1313
  %119 = sext i16 %118 to i32, !dbg !1312
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 2, i32 noundef 2, i32 noundef %119, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1314
  %120 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1315
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 2056, !dbg !1316
  %122 = load i16, ptr addrspace(271) %121, align 4, !dbg !1316
  %123 = sext i16 %122 to i32, !dbg !1315
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 0, i32 noundef 2, i32 noundef %123, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1317
  store i32 0, ptr %2, align 4, !dbg !1318, !DIAssignID !1319
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1319, ptr %2, !DIExpression(), !1141)
  store i32 128, ptr %28, align 4, !dbg !1320, !DIAssignID !1321
    #dbg_assign(i32 128, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1321, ptr %28, !DIExpression(), !1141)
  store i32 256, ptr %29, align 4, !dbg !1322, !DIAssignID !1323
    #dbg_assign(i32 256, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1323, ptr %29, !DIExpression(), !1141)
  store i32 160, ptr %30, align 4, !dbg !1324, !DIAssignID !1325
    #dbg_assign(i32 160, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1325, ptr %30, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.18, ptr noundef nonnull %1) #5, !dbg !1326
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1327
  store i32 0, ptr %2, align 4, !dbg !1328, !DIAssignID !1329
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1329, ptr %2, !DIExpression(), !1141)
  store i32 128, ptr %28, align 4, !dbg !1330, !DIAssignID !1331
    #dbg_assign(i32 128, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1331, ptr %28, !DIExpression(), !1141)
  store i32 512, ptr %29, align 4, !dbg !1332, !DIAssignID !1333
    #dbg_assign(i32 512, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1333, ptr %29, !DIExpression(), !1141)
  store i32 192, ptr %30, align 4, !dbg !1334, !DIAssignID !1335
    #dbg_assign(i32 192, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1335, ptr %30, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.19, ptr noundef nonnull %1) #5, !dbg !1336
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1337
  %124 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1338
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1396, !dbg !1339
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !1339
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.20, i32 noundef 0, i32 noundef 6, i32 noundef %126, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1340
  store i32 0, ptr %2, align 4, !dbg !1341, !DIAssignID !1342
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1342, ptr %2, !DIExpression(), !1141)
  store i32 64, ptr %28, align 4, !dbg !1343, !DIAssignID !1344
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1344, ptr %28, !DIExpression(), !1141)
  store i32 256, ptr %29, align 4, !dbg !1345, !DIAssignID !1346
    #dbg_assign(i32 256, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1346, ptr %29, !DIExpression(), !1141)
  store i32 96, ptr %30, align 4, !dbg !1347, !DIAssignID !1348
    #dbg_assign(i32 96, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1348, ptr %30, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.21, ptr noundef nonnull %1) #5, !dbg !1349
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1350
  %127 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1351
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 12328, !dbg !1352
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1352
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.22, i32 noundef 0, i32 noundef 9, i32 noundef %129, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1353
  store i32 0, ptr %2, align 4, !dbg !1354, !DIAssignID !1355
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1355, ptr %2, !DIExpression(), !1141)
  store i32 32, ptr %28, align 4, !dbg !1356, !DIAssignID !1357
    #dbg_assign(i32 32, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1357, ptr %28, !DIExpression(), !1141)
  store i32 256, ptr %29, align 4, !dbg !1358, !DIAssignID !1359
    #dbg_assign(i32 256, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1359, ptr %29, !DIExpression(), !1141)
  store i32 64, ptr %30, align 4, !dbg !1360, !DIAssignID !1361
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1361, ptr %30, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #5, !dbg !1362
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1363
  %130 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1364
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1388, !dbg !1365
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !1366
  %133 = mul nsw i32 %132, 100, !dbg !1367
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.24, i32 noundef 0, i32 noundef 9, i32 noundef %133, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1368
  %134 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1369
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 2064, !dbg !1370
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !1370
  %137 = shl i32 %136, 6, !dbg !1371
  store i32 %137, ptr %2, align 4, !dbg !1372, !DIAssignID !1373
    #dbg_assign(i32 %137, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1373, ptr %2, !DIExpression(), !1141)
  store i32 0, ptr %28, align 4, !dbg !1374, !DIAssignID !1375
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1375, ptr %28, !DIExpression(), !1141)
  %138 = add nsw i32 %137, 64, !dbg !1376
  store i32 %138, ptr %29, align 4, !dbg !1377, !DIAssignID !1378
    #dbg_assign(i32 %138, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1378, ptr %29, !DIExpression(), !1141)
  store i32 64, ptr %30, align 4, !dbg !1379, !DIAssignID !1380
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1380, ptr %30, !DIExpression(), !1141)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.25, ptr noundef nonnull %1) #5, !dbg !1381
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1382
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.26, ptr noundef nonnull %1) #5, !dbg !1383
  %139 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1384
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 1364, !dbg !1386
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1386
  %142 = icmp eq i32 %141, 0, !dbg !1387
  br i1 %142, label %144, label %143, !dbg !1388

143:                                              ; preds = %108
  store i32 0, ptr %2, align 4, !dbg !1389, !DIAssignID !1391
    #dbg_assign(i32 0, !1123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1391, ptr %2, !DIExpression(), !1141)
  store i32 64, ptr %28, align 4, !dbg !1392, !DIAssignID !1393
    #dbg_assign(i32 64, !1123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1393, ptr %28, !DIExpression(), !1141)
  store i32 256, ptr %29, align 4, !dbg !1394, !DIAssignID !1395
    #dbg_assign(i32 256, !1123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1395, ptr %29, !DIExpression(), !1141)
  store i32 128, ptr %30, align 4, !dbg !1396, !DIAssignID !1397
    #dbg_assign(i32 128, !1123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1397, ptr %30, !DIExpression(), !1141)
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1398
  br label %144, !dbg !1399

144:                                              ; preds = %108, %143
  %145 = phi i32 [ 1, %143 ], [ 0, %108 ]
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %145) #5, !dbg !1400
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.27, ptr noundef nonnull %1) #5, !dbg !1401
  call void @Flash_ClipSetCallbackA(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull @MisResult_ClipScissorOn, ptr noundef null) #5, !dbg !1402
  call void @Flash_ClipSetCallbackB(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull @MisResult_ClipScissorOff, ptr noundef null) #5, !dbg !1403
  %146 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1404
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 1372, !dbg !1406
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !1406
  %149 = icmp eq i32 %148, 0, !dbg !1407
  br i1 %149, label %172, label %150, !dbg !1408

150:                                              ; preds = %144
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.28, ptr noundef nonnull %1) #5, !dbg !1409
  %151 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1411
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1372, !dbg !1412
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1412
  %154 = add nsw i32 %153, 15, !dbg !1413
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 584, !dbg !1414
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !1415
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %154, ptr noundef %156) #5, !dbg !1416
  %157 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1417
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 1372, !dbg !1418
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1419
  switch i32 %159, label %172 [
    i32 1, label %160
    i32 2, label %163
    i32 3, label %163
  ], !dbg !1420

160:                                              ; preds = %150
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.29, ptr noundef nonnull %1) #5, !dbg !1421
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1423
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.30, ptr noundef nonnull %1) #5, !dbg !1424
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1425
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.31, ptr noundef nonnull %1) #5, !dbg !1426
  %161 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1427
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 724, !dbg !1427
  br label %168, !dbg !1428

163:                                              ; preds = %150, %150
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.30, ptr noundef nonnull @.str.32, ptr noundef nonnull %1) #5, !dbg !1429
  %164 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1430
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 1376, !dbg !1431
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !1431
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 864, !dbg !1432
  br label %168, !dbg !1433

168:                                              ; preds = %160, %163
  %169 = phi ptr addrspace(271) [ %167, %163 ], [ %162, %160 ]
  %170 = phi i32 [ %166, %163 ], [ 19, %160 ]
  %171 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !1434
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %170, ptr noundef %171) #5, !dbg !1434
  br label %172, !dbg !1435

172:                                              ; preds = %168, %144, %150
    #dbg_value(i32 poison, !1138, !DIExpression(), !1141)
  %173 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1435
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 1008, !dbg !1438
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !1439
  call void @Flash_Draw(ptr noundef %175) #5, !dbg !1440
  call void @IconWin_Draw() #5, !dbg !1441
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1442
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1442
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !1442
  ret void, !dbg !1443
}

; Function Attrs: noimplicitfloat
declare !dbg !1444 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1447 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1452 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1455 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1456 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1459 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1463 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1466 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1471 dso_local void @Num_DrawChild(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1474 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1477 dso_local void @Flash_ClipSetCallbackA(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1480 dso_local void @Flash_ClipSetCallbackB(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1481 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1482 dso_local void @IconWin_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisResult_Update() local_unnamed_addr #2 !dbg !1483 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1488
    #dbg_assign(i1 poison, !1485, !DIExpression(), !1488, ptr %1, !DIExpression(), !1489)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !1490
  %2 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1491
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1008, !dbg !1492
    #dbg_value(ptr addrspace(271) %3, !1486, !DIExpression(), !1489)
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1493
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1495
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1495
  %7 = and i32 %6, 256, !dbg !1496
  %8 = icmp eq i32 %7, 0, !dbg !1497
  br i1 %8, label %9, label %144, !dbg !1498

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1304, !dbg !1499
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1499
  %12 = icmp sgt i32 %11, 0, !dbg !1501
  br i1 %12, label %13, label %16, !dbg !1502

13:                                               ; preds = %9
  %14 = add nsw i32 %11, -1, !dbg !1503
  store i32 %14, ptr addrspace(271) %10, align 4, !dbg !1505
  %15 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1506
  br label %16, !dbg !1509

16:                                               ; preds = %9, %13
  %17 = phi ptr addrspace(271) [ %2, %9 ], [ %15, %13 ], !dbg !1506
    #dbg_value(i32 0, !1487, !DIExpression(), !1489)
    #dbg_value(i32 poison, !1487, !DIExpression(), !1489)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1008, !dbg !1510
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1511
  tail call void @Flash_Advance(ptr noundef %19) #5, !dbg !1512
    #dbg_value(i32 poison, !1487, !DIExpression(), !1489)
  %20 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1513
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1020, !dbg !1515
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1515
  %23 = and i32 %22, 1, !dbg !1516
  %24 = icmp eq i32 %23, 0, !dbg !1517
  br i1 %24, label %34, label %25, !dbg !1518

25:                                               ; preds = %16
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1316, !dbg !1519
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1519
  %28 = icmp eq i32 %27, 0, !dbg !1522
  br i1 %28, label %29, label %34, !dbg !1523

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 2076, !dbg !1524
  store i32 1, ptr addrspace(271) %30, align 4, !dbg !1526
  %31 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1527
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1020
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1529
  br label %34, !dbg !1530

34:                                               ; preds = %25, %29, %16
  %35 = phi i32 [ %22, %25 ], [ %33, %29 ], [ %22, %16 ], !dbg !1529
  %36 = phi ptr addrspace(271) [ %20, %25 ], [ %31, %29 ], [ %20, %16 ], !dbg !1527
  %37 = and i32 %35, 2, !dbg !1531
  %38 = icmp eq i32 %37, 0, !dbg !1532
  br i1 %38, label %50, label %39, !dbg !1533

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1316, !dbg !1534
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1534
  %42 = icmp eq i32 %41, 4, !dbg !1537
  br i1 %42, label %43, label %50, !dbg !1538

43:                                               ; preds = %39
  %44 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1539
  tail call void @Flash_GotoLabel(ptr noundef %44, ptr noundef nonnull @.str.33, i32 noundef 1) #5, !dbg !1541
  %45 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1542
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1316, !dbg !1543
  store i32 5, ptr addrspace(271) %46, align 4, !dbg !1544
  %47 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1545
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1020
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1547
  br label %50, !dbg !1548

50:                                               ; preds = %39, %43, %34
  %51 = phi i32 [ %35, %39 ], [ %49, %43 ], [ %35, %34 ], !dbg !1547
  %52 = phi ptr addrspace(271) [ %36, %39 ], [ %47, %43 ], [ %36, %34 ], !dbg !1545
  %53 = and i32 %51, 4, !dbg !1549
  %54 = icmp eq i32 %53, 0, !dbg !1550
  br i1 %54, label %71, label %55, !dbg !1551

55:                                               ; preds = %50
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 1316, !dbg !1552
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1552
  %58 = icmp eq i32 %57, 1, !dbg !1555
  br i1 %58, label %59, label %62, !dbg !1556

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 2068, !dbg !1557
  store i32 1, ptr addrspace(271) %60, align 4, !dbg !1559
  %61 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1560
  br label %62, !dbg !1561

62:                                               ; preds = %59, %55
  %63 = phi ptr addrspace(271) [ %61, %59 ], [ %52, %55 ], !dbg !1560
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1388, !dbg !1562
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !1563
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1352, !dbg !1564
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1564
  tail call void @UbScore_SetPage(ptr noundef %65, i32 noundef %67) #5, !dbg !1565
  %68 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1566
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 1020
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1568
  br label %71, !dbg !1569

71:                                               ; preds = %62, %50
  %72 = phi i32 [ %70, %62 ], [ %51, %50 ], !dbg !1568
  %73 = phi ptr addrspace(271) [ %68, %62 ], [ %52, %50 ], !dbg !1566
  %74 = and i32 %72, 8, !dbg !1570
  %75 = icmp eq i32 %74, 0, !dbg !1571
  br i1 %75, label %102, label %76, !dbg !1572

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 1316, !dbg !1573
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !1575
  switch i32 %78, label %102 [
    i32 0, label %79
    i32 3, label %95
    i32 4, label %97
    i32 5, label %99
  ], !dbg !1576

79:                                               ; preds = %76
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 1356, !dbg !1577
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1577
  %82 = icmp eq i32 %81, 0, !dbg !1580
  %83 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1581
  br i1 %82, label %84, label %92, !dbg !1582

84:                                               ; preds = %79
  call void @Flash_FindLabel(ptr noundef %83, ptr noundef null, ptr noundef nonnull @.str.34, ptr noundef nonnull %1) #5, !dbg !1583
  call void @Flash_ClipGotoLabel(ptr noundef %83, ptr noundef nonnull %1, ptr noundef nonnull @.str.35) #5, !dbg !1585
  %85 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1586
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 1360, !dbg !1588
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !1588
  %88 = icmp eq i32 %87, 0, !dbg !1589
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 1320, !dbg !1590
  br i1 %88, label %91, label %90, !dbg !1591

90:                                               ; preds = %84
  store i32 11, ptr addrspace(271) %89, align 4, !dbg !1592
  br label %102, !dbg !1594

91:                                               ; preds = %84
  store i32 1, ptr addrspace(271) %89, align 4, !dbg !1595
  br label %102

92:                                               ; preds = %79
  call void @Flash_FindLabel(ptr noundef %83, ptr noundef null, ptr noundef nonnull @.str.36, ptr noundef nonnull %1) #5, !dbg !1597
  call void @Flash_ClipGotoLabel(ptr noundef %83, ptr noundef nonnull %1, ptr noundef nonnull @.str.35) #5, !dbg !1599
  %93 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1600
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 1320, !dbg !1601
  store i32 6, ptr addrspace(271) %94, align 4, !dbg !1602
  br label %102

95:                                               ; preds = %76
  %96 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1603
  tail call void @Flash_GotoLabel(ptr noundef %96, ptr noundef nonnull @.str.37, i32 noundef 1) #5, !dbg !1604
  br label %102, !dbg !1605

97:                                               ; preds = %76
  %98 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1606
  call void @Flash_FindLabel(ptr noundef %98, ptr noundef null, ptr noundef nonnull @.str.38, ptr noundef nonnull %1) #5, !dbg !1607
  call void @Flash_ClipGotoLabel(ptr noundef %98, ptr noundef nonnull %1, ptr noundef nonnull @.str.35) #5, !dbg !1608
  call void @Flash_FindLabel(ptr noundef %98, ptr noundef null, ptr noundef nonnull @.str.27, ptr noundef nonnull %1) #5, !dbg !1609
  call void @Flash_ClipGotoLabel(ptr noundef %98, ptr noundef nonnull %1, ptr noundef nonnull @.str.35) #5, !dbg !1610
  br label %102, !dbg !1611

99:                                               ; preds = %76
  %100 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1612
  tail call void @Flash_GotoLabel(ptr noundef %100, ptr noundef nonnull @.str.33, i32 noundef 1) #5, !dbg !1613
  %101 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 6) #5, !dbg !1614
  br label %102, !dbg !1615

102:                                              ; preds = %95, %97, %99, %76, %90, %91, %92, %71
  %103 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1616
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1380, !dbg !1618
  %105 = load i8, ptr addrspace(271) %104, align 4, !dbg !1618
  %106 = icmp eq i8 %105, 0, !dbg !1619
  br i1 %106, label %144, label %107, !dbg !1620

107:                                              ; preds = %102
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1304, !dbg !1621
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1621
  %110 = icmp eq i32 %109, 0, !dbg !1624
  br i1 %110, label %111, label %144, !dbg !1625

111:                                              ; preds = %107
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1352, !dbg !1626
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1626
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1348, !dbg !1629
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !1629
  %116 = icmp slt i32 %113, %115, !dbg !1630
  %117 = icmp eq i32 %113, 0, !dbg !1631
  %118 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1632
  br i1 %116, label %119, label %125, !dbg !1633

119:                                              ; preds = %111
  %120 = select i1 %117, ptr @.str.39, ptr @.str.40
  call void @Flash_GotoLabel(ptr noundef %118, ptr noundef nonnull %120, i32 noundef 1) #5, !dbg !1634
  %121 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1637
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 1352, !dbg !1638
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !1639
  %124 = add nsw i32 %123, 1, !dbg !1640
  store i32 %124, ptr addrspace(271) %122, align 4, !dbg !1641
  br label %141, !dbg !1642

125:                                              ; preds = %111
  %126 = select i1 %117, ptr @.str.41, ptr @.str.42
  call void @Flash_GotoLabel(ptr noundef %118, ptr noundef nonnull %126, i32 noundef 1) #5, !dbg !1643
  %127 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 19) #5, !dbg !1646
  %128 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1647
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 2064, !dbg !1649
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !1649
  %131 = icmp eq i32 %130, 4, !dbg !1650
  br i1 %131, label %132, label %134, !dbg !1651

132:                                              ; preds = %125
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 1320, !dbg !1652
  store i32 16, ptr addrspace(271) %133, align 4, !dbg !1654
  br label %141, !dbg !1655

134:                                              ; preds = %125
  %135 = call i32 @Rand_Range(i32 noundef 2) #5, !dbg !1656
  %136 = icmp eq i32 %135, 0, !dbg !1658
  %137 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1659
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 1320, !dbg !1659
  br i1 %136, label %140, label %139, !dbg !1660

139:                                              ; preds = %134
  store i32 17, ptr addrspace(271) %138, align 4, !dbg !1661
  br label %141, !dbg !1663

140:                                              ; preds = %134
  store i32 18, ptr addrspace(271) %138, align 4, !dbg !1664
  br label %141

141:                                              ; preds = %132, %140, %139, %119
  %142 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1666
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 1380, !dbg !1667
  store i8 0, ptr addrspace(271) %143, align 4, !dbg !1668
  br label %144, !dbg !1669

144:                                              ; preds = %102, %141, %107, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !1670
  ret void, !dbg !1671
}

; Function Attrs: noimplicitfloat
declare !dbg !1672 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1673 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1676 dso_local void @UbScore_SetPage(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1679 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1682 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisResult_UpdateVoice() local_unnamed_addr #2 !dbg !1685 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1686
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1688
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1688
  %4 = and i32 %3, 256, !dbg !1689
  %5 = icmp eq i32 %4, 0, !dbg !1690
  br i1 %5, label %6, label %92, !dbg !1691

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1692
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1328, !dbg !1694
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1694
  %10 = icmp eq i32 %9, 0, !dbg !1695
  br i1 %10, label %11, label %37, !dbg !1696

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1320, !dbg !1697
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1697
  %14 = icmp eq i32 %13, 0, !dbg !1700
  br i1 %14, label %92, label %15, !dbg !1701

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1332, !dbg !1702
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1702
  %18 = icmp eq i32 %17, -1, !dbg !1704
  br i1 %18, label %39, label %19, !dbg !1705

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1706
  %21 = icmp eq i32 %20, 5, !dbg !1707
  %22 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1708
  br i1 %21, label %39, label %23, !dbg !1709

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1320, !dbg !1710
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1710
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1324, !dbg !1711
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1711
  %28 = icmp eq i32 %25, %27, !dbg !1712
  br i1 %28, label %29, label %39, !dbg !1713

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1714
  %31 = and i32 %30, 512, !dbg !1717
  %32 = icmp eq i32 %31, 0, !dbg !1718
  br i1 %32, label %92, label %33, !dbg !1719

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1720
  tail call void @Voice_StopWithLip() #5, !dbg !1722
  %35 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1723
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1328, !dbg !1724
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !1725
  br label %92, !dbg !1726

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1727
  %38 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1708
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !1708
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1320, !dbg !1729
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1730
  switch i32 %42, label %72 [
    i32 1, label %43
    i32 6, label %49
    i32 16, label %55
    i32 17, label %57
    i32 18, label %59
    i32 19, label %61
    i32 11, label %63
    i32 2, label %69
    i32 7, label %69
    i32 12, label %69
  ], !dbg !1731

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1332, !dbg !1732
  store i32 56, ptr addrspace(271) %44, align 4, !dbg !1734
  %45 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1735
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1320, !dbg !1736
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1737
  %48 = add nsw i32 %47, 1, !dbg !1738
  store i32 %48, ptr addrspace(271) %46, align 4, !dbg !1739
  br label %72, !dbg !1740

49:                                               ; preds = %39
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1332, !dbg !1741
  store i32 57, ptr addrspace(271) %50, align 4, !dbg !1742
  %51 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1743
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 1320, !dbg !1744
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1745
  %54 = add nsw i32 %53, 1, !dbg !1746
  store i32 %54, ptr addrspace(271) %52, align 4, !dbg !1747
  br label %72, !dbg !1748

55:                                               ; preds = %39
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1332, !dbg !1749
  store i32 58, ptr addrspace(271) %56, align 4, !dbg !1750
  br label %72, !dbg !1751

57:                                               ; preds = %39
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1332, !dbg !1752
  store i32 59, ptr addrspace(271) %58, align 4, !dbg !1753
  br label %72, !dbg !1754

59:                                               ; preds = %39
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1332, !dbg !1755
  store i32 60, ptr addrspace(271) %60, align 4, !dbg !1756
  br label %72, !dbg !1757

61:                                               ; preds = %39
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1332, !dbg !1758
  store i32 61, ptr addrspace(271) %62, align 4, !dbg !1759
  br label %72, !dbg !1760

63:                                               ; preds = %39
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1332, !dbg !1761
  store i32 62, ptr addrspace(271) %64, align 4, !dbg !1762
  %65 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1763
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 1320, !dbg !1764
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1765
  %68 = add nsw i32 %67, 1, !dbg !1766
  store i32 %68, ptr addrspace(271) %66, align 4, !dbg !1767
  br label %72, !dbg !1768

69:                                               ; preds = %39, %39, %39
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !1769
  %70 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1770
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 1332, !dbg !1771
  store i32 -1, ptr addrspace(271) %71, align 4, !dbg !1772
  br label %72, !dbg !1773

72:                                               ; preds = %39, %69, %63, %61, %59, %57, %55, %49, %43
  %73 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1774
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 1320, !dbg !1776
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1776
  %76 = icmp sgt i32 %75, 15, !dbg !1777
  br i1 %76, label %77, label %79, !dbg !1778

77:                                               ; preds = %72
  store i32 0, ptr addrspace(271) %74, align 4, !dbg !1779
  %78 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1781
  br label %79, !dbg !1783

79:                                               ; preds = %77, %72
  %80 = phi ptr addrspace(271) [ %78, %77 ], [ %73, %72 ], !dbg !1781
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1332, !dbg !1784
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1784
  %83 = icmp eq i32 %82, -1, !dbg !1785
  br i1 %83, label %92, label %84, !dbg !1786

84:                                               ; preds = %79
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !1787
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !1787
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1789
  tail call void @Voice_PlayWithSubtitle(ptr noundef %87, i32 noundef 34661, i32 noundef %82) #5, !dbg !1790
  %88 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1791
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1320, !dbg !1792
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1793
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1324, !dbg !1794
  store i32 %90, ptr addrspace(271) %91, align 4, !dbg !1795
  br label %92, !dbg !1796

92:                                               ; preds = %29, %33, %11, %0, %84, %79
  ret void, !dbg !1797
}

; Function Attrs: noimplicitfloat
declare !dbg !1798 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1799 dso_local void @Voice_StopWithLip() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1800 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisResult_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #2 !dbg !1803 {
    #dbg_value(ptr %0, !1807, !DIExpression(), !1831)
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1832
  %3 = and i32 %2, 8, !dbg !1833
    #dbg_value(i32 %3, !1808, !DIExpression(), !1831)
  %4 = and i32 %2, 4, !dbg !1834
    #dbg_value(i32 %4, !1809, !DIExpression(), !1831)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1835
  %6 = and i32 %5, 512, !dbg !1836
    #dbg_value(i32 %6, !1810, !DIExpression(), !1831)
  %7 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1837
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1316, !dbg !1839
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1839
  %10 = icmp eq i32 %9, 0, !dbg !1840
  br i1 %10, label %11, label %39, !dbg !1841

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2076, !dbg !1842
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1842
  %14 = icmp eq i32 %13, 0, !dbg !1843
  br i1 %14, label %39, label %15, !dbg !1844

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1356, !dbg !1845
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1845
  %18 = icmp eq i32 %17, 2, !dbg !1848
  br i1 %18, label %19, label %29, !dbg !1849

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1244, !dbg !1850
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1852
  %22 = or i32 %21, 1, !dbg !1853
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !1854
  %23 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1855
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1244, !dbg !1856
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1857
  %26 = or i32 %25, 2, !dbg !1858
  store i32 %26, ptr addrspace(271) %24, align 4, !dbg !1859
  %27 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1860
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1304, !dbg !1861
  store i32 15, ptr addrspace(271) %28, align 4, !dbg !1862
  br label %32, !dbg !1863

29:                                               ; preds = %15
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1008, !dbg !1864
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1866
  tail call void @Flash_GotoLabel(ptr noundef %31, ptr noundef nonnull @.str.43, i32 noundef 1) #5, !dbg !1867
  br label %32

32:                                               ; preds = %29, %19
  %33 = phi i32 [ 1, %29 ], [ 6, %19 ]
  %34 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1868
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 1316, !dbg !1868
  store i32 %33, ptr addrspace(271) %35, align 4, !dbg !1868
  %36 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1869
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2076, !dbg !1870
  store i32 0, ptr addrspace(271) %37, align 4, !dbg !1871
  %38 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1872
  br label %39, !dbg !1874

39:                                               ; preds = %32, %11, %1
  %40 = phi ptr addrspace(271) [ %38, %32 ], [ %7, %11 ], [ %7, %1 ], !dbg !1872
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1016, !dbg !1875
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1875
  %43 = and i32 %42, 2, !dbg !1876
  %44 = icmp eq i32 %43, 0, !dbg !1877
  br i1 %44, label %450, label %45, !dbg !1878

45:                                               ; preds = %39
  %46 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1879
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !1881
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1881
  %49 = and i32 %48, 256, !dbg !1882
  %50 = icmp eq i32 %49, 0, !dbg !1883
  br i1 %50, label %51, label %450, !dbg !1884

51:                                               ; preds = %45
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1244, !dbg !1885
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1885
  %54 = and i32 %53, 4, !dbg !1887
  %55 = icmp eq i32 %54, 0, !dbg !1888
  br i1 %55, label %56, label %59, !dbg !1889

56:                                               ; preds = %51
  %57 = or disjoint i32 %53, 4, !dbg !1890
  store i32 %57, ptr addrspace(271) %52, align 4, !dbg !1892
  %58 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1893
  br label %59, !dbg !1894

59:                                               ; preds = %56, %51
  %60 = phi ptr addrspace(271) [ %58, %56 ], [ %40, %51 ], !dbg !1893
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1316, !dbg !1895
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1896
  switch i32 %62, label %450 [
    i32 1, label %63
    i32 2, label %219
    i32 3, label %268
    i32 4, label %428
    i32 5, label %432
  ], !dbg !1897

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2068, !dbg !1898
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1898
  %66 = icmp eq i32 %65, 0, !dbg !1899
  br i1 %66, label %112, label %67, !dbg !1900

67:                                               ; preds = %63
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1352, !dbg !1901
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1901
  %70 = icmp ne i32 %69, 0, !dbg !1902
  %71 = zext i1 %70 to i32, !dbg !1903
    #dbg_value(i32 %71, !1811, !DIExpression(), !1904)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1388, !dbg !1905
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1906
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2072, !dbg !1907
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1907
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2040, !dbg !1908
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1908
  %78 = select i1 %70, i32 %77, i32 0, !dbg !1909
  %79 = sub nsw i32 %75, %78, !dbg !1910
  %80 = tail call i32 @UbScore_CountLine(ptr noundef %73, i32 noundef %71, i32 noundef %79, i32 noundef 15) #5, !dbg !1911
  %81 = icmp eq i32 %80, 0, !dbg !1912
  %82 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1913
  br i1 %81, label %112, label %83, !dbg !1915

83:                                               ; preds = %67
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 2072, !dbg !1916
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1917
  %86 = add nsw i32 %85, 1, !dbg !1918
  store i32 %86, ptr addrspace(271) %84, align 4, !dbg !1919
  %87 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1920
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 2072, !dbg !1920
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !1920
  br i1 %70, label %90, label %96, !dbg !1921

90:                                               ; preds = %83
    #dbg_value(i32 3, !1815, !DIExpression(), !1922)
  %91 = srem i32 %89, 3, !dbg !1923
  %92 = icmp eq i32 %91, 0, !dbg !1925
  br i1 %92, label %107, label %93

93:                                               ; preds = %90
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 2040
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1926
  br label %101

96:                                               ; preds = %83
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 2040, !dbg !1927
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1927
  %99 = srem i32 %89, %98, !dbg !1930
  %100 = icmp eq i32 %99, 0, !dbg !1931
  br i1 %100, label %107, label %101, !dbg !1932

101:                                              ; preds = %93, %96
  %102 = phi i32 [ %95, %93 ], [ %98, %96 ], !dbg !1926
    #dbg_label(!1820, !1933)
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 2044, !dbg !1934
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !1934
  %105 = add nsw i32 %102, %104, !dbg !1935
  %106 = icmp eq i32 %89, %105, !dbg !1936
  br i1 %106, label %107, label %112, !dbg !1937

107:                                              ; preds = %90, %101, %96
    #dbg_label(!1821, !1938)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 2068, !dbg !1939
  store i32 0, ptr addrspace(271) %108, align 4, !dbg !1940
  %109 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1941
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 1380, !dbg !1942
  store i8 1, ptr addrspace(271) %110, align 4, !dbg !1943
  %111 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1913
  br label %112, !dbg !1944

112:                                              ; preds = %67, %107, %101, %63
  %113 = phi ptr addrspace(271) [ %82, %67 ], [ %111, %107 ], [ %87, %101 ], [ %60, %63 ], !dbg !1913
  %114 = icmp eq i32 %6, 0, !dbg !1945
  br i1 %114, label %168, label %115, !dbg !1946

115:                                              ; preds = %112
    #dbg_value(i32 0, !1824, !DIExpression(), !1947)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 2044, !dbg !1948
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1948
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 2040, !dbg !1949
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1949
  %120 = add nsw i32 %119, %117, !dbg !1950
  %121 = icmp sgt i32 %120, 0, !dbg !1951
  br i1 %121, label %122, label %144, !dbg !1952

122:                                              ; preds = %115, %135
  %123 = phi i32 [ %141, %135 ], [ %119, %115 ]
  %124 = phi i32 [ %136, %135 ], [ 0, %115 ]
    #dbg_value(i32 %124, !1824, !DIExpression(), !1947)
    #dbg_value(i32 0, !1827, !DIExpression(), !1953)
    #dbg_value(i32 0, !1830, !DIExpression(), !1953)
  %125 = icmp sge i32 %124, %123, !dbg !1954
  %126 = select i1 %125, i32 %123, i32 0, !dbg !1956
  %127 = sub nsw i32 %124, %126, !dbg !1956
  %128 = zext i1 %125 to i32, !dbg !1956
    #dbg_value(i32 %128, !1830, !DIExpression(), !1953)
    #dbg_value(i32 %127, !1827, !DIExpression(), !1953)
  br label %129, !dbg !1957

129:                                              ; preds = %129, %122
  %130 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1958
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1388, !dbg !1959
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !1960
  %133 = tail call i32 @UbScore_CountLine(ptr noundef %132, i32 noundef %128, i32 noundef %127, i32 noundef 9999) #5, !dbg !1961
  %134 = icmp eq i32 %133, 0, !dbg !1962
  br i1 %134, label %129, label %135, !dbg !1963

135:                                              ; preds = %129
  %136 = add nuw nsw i32 %124, 1, !dbg !1964
    #dbg_value(i32 %136, !1824, !DIExpression(), !1947)
  %137 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1965
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 2044, !dbg !1948
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !1948
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 2040, !dbg !1949
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1949
  %142 = add nsw i32 %141, %139, !dbg !1950
  %143 = icmp slt i32 %136, %142, !dbg !1966
  br i1 %143, label %122, label %144, !dbg !1967, !llvm.loop !1968

144:                                              ; preds = %135, %115
  %145 = phi ptr addrspace(271) [ %113, %115 ], [ %137, %135 ], !dbg !1965
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 1380, !dbg !1971
  store i8 1, ptr addrspace(271) %146, align 4, !dbg !1972
  %147 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1973
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 1348, !dbg !1974
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1975
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 1352, !dbg !1976
  store i32 %149, ptr addrspace(271) %150, align 4, !dbg !1977
  %151 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1978
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 2044, !dbg !1979
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1979
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 2040, !dbg !1980
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !1980
  %156 = add nsw i32 %155, %153, !dbg !1981
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 2072, !dbg !1982
  store i32 %156, ptr addrspace(271) %157, align 4, !dbg !1983
  %158 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1984
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 1348, !dbg !1985
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !1986
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 1352, !dbg !1987
  store i32 %160, ptr addrspace(271) %161, align 4, !dbg !1988
  %162 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1989
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 1388, !dbg !1990
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !1991
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 1352, !dbg !1992
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !1992
  tail call void @UbScore_SetPage(ptr noundef %164, i32 noundef %166) #5, !dbg !1993
  %167 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !1913
  br label %168, !dbg !1994

168:                                              ; preds = %144, %112
  %169 = phi ptr addrspace(271) [ %167, %144 ], [ %113, %112 ], !dbg !1913
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 1380, !dbg !1995
  %171 = load i8, ptr addrspace(271) %170, align 4, !dbg !1995
  %172 = icmp eq i8 %171, 0, !dbg !1996
  br i1 %172, label %207, label %173, !dbg !1997

173:                                              ; preds = %168
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 1352, !dbg !1998
  %175 = load i32, ptr addrspace(271) %174, align 4, !dbg !1998
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 1348, !dbg !2001
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !2001
  %178 = icmp slt i32 %175, %177, !dbg !2002
  %179 = icmp eq i32 %175, 0, !dbg !2003
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 1008, !dbg !2004
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !2004
  br i1 %178, label %182, label %188, !dbg !2005

182:                                              ; preds = %173
  %183 = select i1 %179, ptr @.str.39, ptr @.str.40
  tail call void @Flash_GotoLabel(ptr noundef %181, ptr noundef nonnull %183, i32 noundef 1) #5, !dbg !2006
  %184 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2009
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 1352, !dbg !2010
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !2011
  %187 = add nsw i32 %186, 1, !dbg !2012
  store i32 %187, ptr addrspace(271) %185, align 4, !dbg !2013
  br label %203, !dbg !2014

188:                                              ; preds = %173
  %189 = select i1 %179, ptr @.str.41, ptr @.str.42
  tail call void @Flash_GotoLabel(ptr noundef %181, ptr noundef nonnull %189, i32 noundef 1) #5, !dbg !2015
  %190 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2018
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 2064, !dbg !2020
  %192 = load i32, ptr addrspace(271) %191, align 4, !dbg !2020
  %193 = icmp eq i32 %192, 4, !dbg !2021
  br i1 %193, label %194, label %196, !dbg !2022

194:                                              ; preds = %188
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1320, !dbg !2023
  store i32 16, ptr addrspace(271) %195, align 4, !dbg !2025
  br label %203, !dbg !2026

196:                                              ; preds = %188
  %197 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !2027
  %198 = icmp eq i32 %197, 0, !dbg !2029
  %199 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2030
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 1320, !dbg !2030
  br i1 %198, label %202, label %201, !dbg !2031

201:                                              ; preds = %196
  store i32 17, ptr addrspace(271) %200, align 4, !dbg !2032
  br label %203, !dbg !2034

202:                                              ; preds = %196
  store i32 18, ptr addrspace(271) %200, align 4, !dbg !2035
  br label %203

203:                                              ; preds = %194, %202, %201, %182
  %204 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2037
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 1380, !dbg !2038
  store i8 0, ptr addrspace(271) %205, align 4, !dbg !2039
  %206 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2040
  br label %207, !dbg !2042

207:                                              ; preds = %203, %168
  %208 = phi ptr addrspace(271) [ %206, %203 ], [ %169, %168 ], !dbg !2040
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 2072, !dbg !2043
  %210 = load i32, ptr addrspace(271) %209, align 4, !dbg !2043
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 2044, !dbg !2044
  %212 = load i32, ptr addrspace(271) %211, align 4, !dbg !2044
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 2040, !dbg !2045
  %214 = load i32, ptr addrspace(271) %213, align 4, !dbg !2045
  %215 = add nsw i32 %214, %212, !dbg !2046
  %216 = icmp eq i32 %210, %215, !dbg !2047
  br i1 %216, label %217, label %450, !dbg !2048

217:                                              ; preds = %207
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 1316, !dbg !2049
  store i32 2, ptr addrspace(271) %218, align 4, !dbg !2051
  br label %450, !dbg !2052

219:                                              ; preds = %59
  %220 = icmp eq i32 %3, 0, !dbg !2053
  br i1 %220, label %235, label %221, !dbg !2055

221:                                              ; preds = %219
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1352, !dbg !2056
  %223 = load i32, ptr addrspace(271) %222, align 4, !dbg !2056
  %224 = icmp sgt i32 %223, 0, !dbg !2059
  br i1 %224, label %225, label %450, !dbg !2060

225:                                              ; preds = %221
  %226 = add nsw i32 %223, -1, !dbg !2061
  store i32 %226, ptr addrspace(271) %222, align 4, !dbg !2063
  %227 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2064
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 1352, !dbg !2066
  %229 = load i32, ptr addrspace(271) %228, align 4, !dbg !2066
  %230 = icmp eq i32 %229, 0, !dbg !2067
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 1008, !dbg !2068
  %232 = addrspacecast ptr addrspace(271) %231 to ptr, !dbg !2068
  %233 = select i1 %230, ptr @.str.45, ptr @.str.44
  tail call void @Flash_GotoLabel(ptr noundef %232, ptr noundef nonnull %233, i32 noundef 1) #5, !dbg !2068
  %234 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !2069
  br label %450, !dbg !2070

235:                                              ; preds = %219
  %236 = icmp eq i32 %4, 0, !dbg !2071
  br i1 %236, label %253, label %237, !dbg !2073

237:                                              ; preds = %235
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1352, !dbg !2074
  %239 = load i32, ptr addrspace(271) %238, align 4, !dbg !2074
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1348, !dbg !2077
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !2077
  %242 = icmp slt i32 %239, %241, !dbg !2078
  br i1 %242, label %243, label %450, !dbg !2079

243:                                              ; preds = %237
  %244 = add nsw i32 %239, 1, !dbg !2080
  store i32 %244, ptr addrspace(271) %238, align 4, !dbg !2082
  %245 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2083
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 1352, !dbg !2085
  %247 = load i32, ptr addrspace(271) %246, align 4, !dbg !2085
  %248 = icmp eq i32 %247, 0, !dbg !2086
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 1008, !dbg !2087
  %250 = addrspacecast ptr addrspace(271) %249 to ptr, !dbg !2087
  %251 = select i1 %248, ptr @.str.46, ptr @.str.44
  tail call void @Flash_GotoLabel(ptr noundef %250, ptr noundef nonnull %251, i32 noundef 1) #5, !dbg !2087
  %252 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !2088
  br label %450, !dbg !2089

253:                                              ; preds = %235
  %254 = icmp eq i32 %6, 0, !dbg !2090
  br i1 %254, label %450, label %255, !dbg !2092

255:                                              ; preds = %253
  store i32 3, ptr addrspace(271) %61, align 4, !dbg !2093
  %256 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2095
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 2072, !dbg !2096
  store i32 0, ptr addrspace(271) %257, align 4, !dbg !2097
  %258 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2098
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 1304, !dbg !2099
  store i32 60, ptr addrspace(271) %259, align 4, !dbg !2100
  %260 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2101
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 1352, !dbg !2103
  %262 = load i32, ptr addrspace(271) %261, align 4, !dbg !2103
  %263 = icmp eq i32 %262, 0, !dbg !2104
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 1008, !dbg !2105
  %265 = addrspacecast ptr addrspace(271) %264 to ptr, !dbg !2105
  %266 = select i1 %263, ptr @.str.47, ptr @.str.48
  tail call void @Flash_GotoLabel(ptr noundef %265, ptr noundef nonnull %266, i32 noundef 1) #5, !dbg !2105
  %267 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !2106
  br label %450, !dbg !2107

268:                                              ; preds = %59
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2072, !dbg !2108
  %270 = load i32, ptr addrspace(271) %269, align 4, !dbg !2109
  switch i32 %270, label %373 [
    i32 0, label %271
    i32 1, label %285
    i32 2, label %304
    i32 3, label %312
    i32 4, label %334
  ], !dbg !2110

271:                                              ; preds = %268
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1304, !dbg !2111
  %273 = load i32, ptr addrspace(271) %272, align 4, !dbg !2111
  %274 = icmp eq i32 %273, 0, !dbg !2114
  br i1 %274, label %275, label %373, !dbg !2115

275:                                              ; preds = %271
  store i32 1, ptr addrspace(271) %269, align 4, !dbg !2116
  %276 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2118
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 1008, !dbg !2119
  %278 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !2120
  tail call void @UbScore_PlateGoto(ptr noundef %278, i32 noundef 0, i32 noundef 1) #5, !dbg !2121
  %279 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2122
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 1388, !dbg !2123
  %281 = load i32, ptr addrspace(271) %280, align 4, !dbg !2124
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 1392, !dbg !2125
  store i32 %281, ptr addrspace(271) %282, align 4, !dbg !2126
  %283 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2127
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 1320, !dbg !2128
  store i32 19, ptr addrspace(271) %284, align 4, !dbg !2129
  br label %373, !dbg !2130

285:                                              ; preds = %268
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1388, !dbg !2131
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !2133
  %288 = tail call i32 @UbScore_ConvertStep(ptr noundef %287, i32 noundef 64) #5, !dbg !2134
  %289 = icmp eq i32 %288, 0, !dbg !2135
  br i1 %289, label %373, label %290, !dbg !2136

290:                                              ; preds = %285
  %291 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2137
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 2072, !dbg !2139
  %293 = load i32, ptr addrspace(271) %292, align 4, !dbg !2140
  %294 = add nsw i32 %293, 1, !dbg !2141
  store i32 %294, ptr addrspace(271) %292, align 4, !dbg !2142
  %295 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2143
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 1304, !dbg !2144
  store i32 15, ptr addrspace(271) %296, align 4, !dbg !2145
  %297 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2146
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 1008, !dbg !2147
  %299 = addrspacecast ptr addrspace(271) %298 to ptr, !dbg !2148
  tail call void @UbScore_PlateGoto(ptr noundef %299, i32 noundef 0, i32 noundef 0) #5, !dbg !2149
  %300 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2150
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 1392, !dbg !2151
  %302 = load i32, ptr addrspace(271) %301, align 4, !dbg !2152
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 1396, !dbg !2153
  store i32 %302, ptr addrspace(271) %303, align 4, !dbg !2154
  br label %373, !dbg !2155

304:                                              ; preds = %268
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1304, !dbg !2156
  %306 = load i32, ptr addrspace(271) %305, align 4, !dbg !2156
  %307 = icmp eq i32 %306, 0, !dbg !2158
  br i1 %307, label %308, label %373, !dbg !2159

308:                                              ; preds = %304
  store i32 3, ptr addrspace(271) %269, align 4, !dbg !2160
  %309 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2162
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 1008, !dbg !2163
  %311 = addrspacecast ptr addrspace(271) %310 to ptr, !dbg !2164
  tail call void @UbScore_PlateGoto(ptr noundef %311, i32 noundef 1, i32 noundef 1) #5, !dbg !2165
  br label %373, !dbg !2166

312:                                              ; preds = %268
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1396, !dbg !2167
  %314 = addrspacecast ptr addrspace(271) %313 to ptr, !dbg !2169
  %315 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2170
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 12328, !dbg !2171
  %317 = addrspacecast ptr addrspace(271) %316 to ptr, !dbg !2172
  %318 = tail call i32 @UbScore_Transfer(ptr noundef %314, ptr noundef %317, i32 noundef 64, float noundef 1.000000e+00) #5, !dbg !2173
  %319 = icmp eq i32 %318, 0, !dbg !2174
  br i1 %319, label %328, label %320, !dbg !2175

320:                                              ; preds = %312
  %321 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2176
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 2072, !dbg !2178
  %323 = load i32, ptr addrspace(271) %322, align 4, !dbg !2179
  %324 = add nsw i32 %323, 1, !dbg !2180
  store i32 %324, ptr addrspace(271) %322, align 4, !dbg !2181
  %325 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2182
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 1008, !dbg !2183
  %327 = addrspacecast ptr addrspace(271) %326 to ptr, !dbg !2184
  tail call void @UbScore_PlateGoto(ptr noundef %327, i32 noundef 1, i32 noundef 0) #5, !dbg !2185
  br label %328, !dbg !2186

328:                                              ; preds = %320, %312
  %329 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2187
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 12328, !dbg !2189
  %331 = load i32, ptr addrspace(271) %330, align 4, !dbg !2189
  %332 = icmp sgt i32 %331, 999999999, !dbg !2190
  br i1 %332, label %333, label %373, !dbg !2191

333:                                              ; preds = %328
  store i32 999999999, ptr addrspace(271) %330, align 4, !dbg !2192
  br label %373, !dbg !2194

334:                                              ; preds = %268
  %335 = icmp eq i32 %6, 0, !dbg !2195
  br i1 %335, label %373, label %336, !dbg !2197

336:                                              ; preds = %334
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1008, !dbg !2198
  %338 = addrspacecast ptr addrspace(271) %337 to ptr, !dbg !2200
  tail call void @Flash_GotoLabel(ptr noundef %338, ptr noundef nonnull @.str.49, i32 noundef 1) #5, !dbg !2201
  %339 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2202
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 1360, !dbg !2204
  %341 = load i32, ptr addrspace(271) %340, align 4, !dbg !2204
  %342 = icmp eq i32 %341, 0, !dbg !2205
  br i1 %342, label %345, label %343, !dbg !2206

343:                                              ; preds = %336
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 1316, !dbg !2207
  store i32 4, ptr addrspace(271) %344, align 4, !dbg !2209
  br label %371, !dbg !2210

345:                                              ; preds = %336
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 1372, !dbg !2211
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !2211
  %348 = icmp eq i32 %347, 0, !dbg !2213
  br i1 %348, label %359, label %349, !dbg !2214

349:                                              ; preds = %345
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 1316, !dbg !2215
  store i32 5, ptr addrspace(271) %350, align 4, !dbg !2217
  %351 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2218
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 1372, !dbg !2220
  %353 = load i32, ptr addrspace(271) %352, align 4, !dbg !2220
  %354 = icmp eq i32 %353, 1, !dbg !2221
  br i1 %354, label %355, label %357, !dbg !2222

355:                                              ; preds = %349
  %356 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 7) #5, !dbg !2223
  br label %371, !dbg !2225

357:                                              ; preds = %349
  %358 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 6) #5, !dbg !2226
  br label %371

359:                                              ; preds = %345
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 1244, !dbg !2228
  %361 = load i32, ptr addrspace(271) %360, align 4, !dbg !2230
  %362 = or i32 %361, 1, !dbg !2231
  store i32 %362, ptr addrspace(271) %360, align 4, !dbg !2232
  %363 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2233
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 1244, !dbg !2234
  %365 = load i32, ptr addrspace(271) %364, align 4, !dbg !2235
  %366 = or i32 %365, 2, !dbg !2236
  store i32 %366, ptr addrspace(271) %364, align 4, !dbg !2237
  %367 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2238
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 1304, !dbg !2239
  store i32 15, ptr addrspace(271) %368, align 4, !dbg !2240
  %369 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2241
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 1316, !dbg !2242
  store i32 6, ptr addrspace(271) %370, align 4, !dbg !2243
  br label %371

371:                                              ; preds = %359, %357, %355, %343
  %372 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !2244
  br label %373, !dbg !2245

373:                                              ; preds = %334, %371, %328, %333, %304, %308, %285, %290, %271, %275, %268
  %374 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2246
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %374, i32 2072, !dbg !2248
  %376 = load i32, ptr addrspace(271) %375, align 4, !dbg !2248
  %377 = icmp sgt i32 %376, 0, !dbg !2249
  br i1 %377, label %378, label %450, !dbg !2250

378:                                              ; preds = %373
  %379 = icmp samesign ult i32 %376, 4, !dbg !2251
  %380 = icmp ne i32 %6, 0
  %381 = select i1 %379, i1 %380, i1 false, !dbg !2252
  br i1 %381, label %382, label %450, !dbg !2252

382:                                              ; preds = %378
  %383 = icmp eq i32 %376, 1, !dbg !2253
  br i1 %383, label %384, label %404, !dbg !2256

384:                                              ; preds = %382, %384
  %385 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2257
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 1388, !dbg !2259
  %387 = addrspacecast ptr addrspace(271) %386 to ptr, !dbg !2260
  %388 = tail call i32 @UbScore_ConvertStep(ptr noundef %387, i32 noundef 999999999) #5, !dbg !2261
  %389 = icmp eq i32 %388, 0, !dbg !2262
  br i1 %389, label %384, label %390, !dbg !2263

390:                                              ; preds = %384
  %391 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2264
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 1392, !dbg !2265
  %393 = load i32, ptr addrspace(271) %392, align 4, !dbg !2266
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 1396, !dbg !2267
  store i32 %393, ptr addrspace(271) %394, align 4, !dbg !2268
  br label %395, !dbg !2269

395:                                              ; preds = %395, %390
  %396 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2270
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %396, i32 1396, !dbg !2271
  %398 = addrspacecast ptr addrspace(271) %397 to ptr, !dbg !2272
  %399 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2273
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 12328, !dbg !2274
  %401 = addrspacecast ptr addrspace(271) %400 to ptr, !dbg !2275
  %402 = tail call i32 @UbScore_Transfer(ptr noundef %398, ptr noundef %401, i32 noundef 999999999, float noundef 1.000000e+00) #5, !dbg !2276
  %403 = icmp eq i32 %402, 0, !dbg !2277
  br i1 %403, label %395, label %413, !dbg !2278

404:                                              ; preds = %382, %404
  %405 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2279
  %406 = getelementptr inbounds nuw i8, ptr addrspace(271) %405, i32 1396, !dbg !2282
  %407 = addrspacecast ptr addrspace(271) %406 to ptr, !dbg !2283
  %408 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2284
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 12328, !dbg !2285
  %410 = addrspacecast ptr addrspace(271) %409 to ptr, !dbg !2286
  %411 = tail call i32 @UbScore_Transfer(ptr noundef %407, ptr noundef %410, i32 noundef 999999999, float noundef 1.000000e+00) #5, !dbg !2287
  %412 = icmp eq i32 %411, 0, !dbg !2288
  br i1 %412, label %404, label %413, !dbg !2289

413:                                              ; preds = %404, %395
  %414 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2290
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 12328, !dbg !2292
  %416 = load i32, ptr addrspace(271) %415, align 4, !dbg !2292
  %417 = icmp sgt i32 %416, 999999999, !dbg !2293
  br i1 %417, label %418, label %419, !dbg !2294

418:                                              ; preds = %413
  store i32 999999999, ptr addrspace(271) %415, align 4, !dbg !2295
  br label %419, !dbg !2297

419:                                              ; preds = %418, %413
  %420 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2298
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %420, i32 1008, !dbg !2299
  %422 = addrspacecast ptr addrspace(271) %421 to ptr, !dbg !2300
  tail call void @UbScore_PlateGoto(ptr noundef %422, i32 noundef 0, i32 noundef 0) #5, !dbg !2301
  %423 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2302
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %423, i32 1008, !dbg !2303
  %425 = addrspacecast ptr addrspace(271) %424 to ptr, !dbg !2304
  tail call void @UbScore_PlateGoto(ptr noundef %425, i32 noundef 1, i32 noundef 0) #5, !dbg !2305
  %426 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2306
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %426, i32 2072, !dbg !2307
  store i32 4, ptr addrspace(271) %427, align 4, !dbg !2308
  br label %450, !dbg !2309

428:                                              ; preds = %59
  %429 = icmp eq i32 %6, 0, !dbg !2310
  br i1 %429, label %450, label %430, !dbg !2312

430:                                              ; preds = %428
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !2313
  store i32 0, ptr %0, align 4, !dbg !2315
  %431 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !2316
  br label %450, !dbg !2317

432:                                              ; preds = %59
  %433 = icmp eq i32 %6, 0, !dbg !2318
  br i1 %433, label %450, label %434, !dbg !2320

434:                                              ; preds = %432
  %435 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1008, !dbg !2321
  %436 = addrspacecast ptr addrspace(271) %435 to ptr, !dbg !2323
  tail call void @Flash_GotoLabel(ptr noundef %436, ptr noundef nonnull @.str.50, i32 noundef 1) #5, !dbg !2324
  %437 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2325
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %437, i32 1244, !dbg !2326
  %439 = load i32, ptr addrspace(271) %438, align 4, !dbg !2327
  %440 = or i32 %439, 1, !dbg !2328
  store i32 %440, ptr addrspace(271) %438, align 4, !dbg !2329
  %441 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2330
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 1244, !dbg !2331
  %443 = load i32, ptr addrspace(271) %442, align 4, !dbg !2332
  %444 = or i32 %443, 2, !dbg !2333
  store i32 %444, ptr addrspace(271) %442, align 4, !dbg !2334
  %445 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2335
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %445, i32 1304, !dbg !2336
  store i32 15, ptr addrspace(271) %446, align 4, !dbg !2337
  %447 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2338
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 1316, !dbg !2339
  store i32 6, ptr addrspace(271) %448, align 4, !dbg !2340
  %449 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !2341
  br label %450, !dbg !2342

450:                                              ; preds = %59, %217, %207, %243, %237, %255, %253, %221, %225, %419, %378, %373, %430, %428, %434, %432, %45, %39
  ret void, !dbg !2343
}

; Function Attrs: noimplicitfloat
declare !dbg !2344 dso_local i32 @UbScore_CountLine(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2347 dso_local void @UbScore_PlateGoto(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2350 dso_local i32 @UbScore_ConvertStep(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2353 dso_local i32 @UbScore_Transfer(ptr noundef, ptr noundef, i32 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2358 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @MisResult_Run(i32 noundef %0) local_unnamed_addr #2 !dbg !2359 {
  %2 = alloca %struct.UltimateResultView, align 4, !DIAssignID !2363
  %3 = alloca i32, align 4, !DIAssignID !2364
    #dbg_assign(i1 poison, !2362, !DIExpression(), !2364, ptr %3, !DIExpression(), !2365)
    #dbg_value(i32 %0, !2361, !DIExpression(), !2365)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2366
  store i32 1, ptr %3, align 4, !dbg !2367, !DIAssignID !2368
    #dbg_assign(i32 1, !2362, !DIExpression(), !2368, ptr %3, !DIExpression(), !2365)
  tail call void @MisResult_Init(i32 noundef %0) #7, !dbg !2369
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !2370
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 52
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 56
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 60
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 64
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 168
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 264
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 376
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 152
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 472
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 156
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 568
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 160
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 136
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 72
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 68
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 104
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 140
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 156
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 144
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 160
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 148
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 164
  br label %37, !dbg !2371

37:                                               ; preds = %403, %1
  call void @Gfx_BeginFrame() #5, !dbg !2372
  call void @Pad_Update() #5, !dbg !2374
  call void @Snd_Update() #5, !dbg !2375
  call void @ColorFade_Update() #5, !dbg !2376
  call void @MisResult_Update() #7, !dbg !2377
  call void @MisResult_UpdateVoice() #7, !dbg !2378
  call void @MisResult_Draw() #7, !dbg !2379
  call void @ColorFade_Draw() #5, !dbg !2380
    #dbg_assign(i1 poison, !273, !DIExpression(), !2363, ptr %2, !DIExpression(), !2381)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !2383
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(656) %4, i8 0, i64 656, i1 false), !dbg !2384, !DIAssignID !2385
    #dbg_assign(i8 0, !273, !DIExpression(), !2385, ptr %2, !DIExpression(), !2381)
    #dbg_assign(i8 0, !273, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2386, ptr poison, !DIExpression(), !2381)
  %38 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2387
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1316, !dbg !2388
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !2388
  %41 = sext i32 %40 to i64, !dbg !2389
  %42 = getelementptr inbounds i32, ptr @ultimate_publish_result.phases, i64 %41, !dbg !2389
  %43 = load i32, ptr %42, align 4, !dbg !2390
  store i32 %43, ptr %2, align 4, !dbg !2391, !DIAssignID !2392
    #dbg_assign(i32 %43, !273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2392, ptr %2, !DIExpression(), !2381)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1356, !dbg !2393
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2394
  store i32 %45, ptr %5, align 4, !dbg !2395, !DIAssignID !2396
    #dbg_assign(i32 %45, !273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2396, ptr %5, !DIExpression(), !2381)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1352, !dbg !2397
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !2398
  store i32 %47, ptr %6, align 4, !dbg !2399, !DIAssignID !2400
    #dbg_assign(i32 %47, !273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2400, ptr %6, !DIExpression(), !2381)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1348, !dbg !2401
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !2402
  store i32 %49, ptr %7, align 4, !dbg !2403, !DIAssignID !2404
    #dbg_assign(i32 %49, !273, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2404, ptr %7, !DIExpression(), !2381)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 2064, !dbg !2405
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !2406
  store i32 %51, ptr %8, align 4, !dbg !2407, !DIAssignID !2408
    #dbg_assign(i32 %51, !273, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2408, ptr %8, !DIExpression(), !2381)
  switch i32 %43, label %64 [
    i32 0, label %65
    i32 1, label %52
  ], !dbg !2409

52:                                               ; preds = %37
  %53 = icmp slt i32 %47, %49, !dbg !2410
  br i1 %53, label %65, label %54, !dbg !2411

54:                                               ; preds = %52
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 2072, !dbg !2412
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2412
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 2040, !dbg !2413
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !2413
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 2044, !dbg !2414
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !2414
  %61 = add nsw i32 %60, %58, !dbg !2415
  %62 = icmp sgt i32 %56, %61, !dbg !2416
  %63 = zext i1 %62 to i32, !dbg !2417
  br label %65

64:                                               ; preds = %37
  br label %65, !dbg !2418

65:                                               ; preds = %64, %54, %52, %37
  %66 = phi i32 [ %43, %37 ], [ %63, %54 ], [ 0, %52 ], [ 1, %64 ], !dbg !2381
  store i32 %66, ptr %9, align 4, !dbg !2419, !DIAssignID !2420
    #dbg_assign(i32 %66, !273, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2420, ptr %9, !DIExpression(), !2381)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1364, !dbg !2421
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !2422
  store i32 %68, ptr %10, align 4, !dbg !2423, !DIAssignID !2424
    #dbg_assign(i32 %68, !273, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2424, ptr %10, !DIExpression(), !2381)
    #dbg_assign(i32 0, !273, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2425, ptr %2, !DIExpression(DW_OP_plus_uconst, 48), !2381)
  store i32 0, ptr %11, align 4, !dbg !2426, !DIAssignID !2427
    #dbg_assign(i32 0, !273, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2427, ptr %11, !DIExpression(), !2381)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1388, !dbg !2428
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !2429
  %71 = mul nsw i32 %70, 100, !dbg !2430
  store i32 %71, ptr %12, align 4, !dbg !2431, !DIAssignID !2432
    #dbg_assign(i32 %71, !273, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2432, ptr %12, !DIExpression(), !2381)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1396, !dbg !2433
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !2434
  store i32 %73, ptr %13, align 4, !dbg !2435, !DIAssignID !2436
    #dbg_assign(i32 %73, !273, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2436, ptr %13, !DIExpression(), !2381)
  %74 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2437
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 12328, !dbg !2438
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !2439
  store i32 %76, ptr %14, align 4, !dbg !2440, !DIAssignID !2441
    #dbg_assign(i32 %76, !273, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2441, ptr %14, !DIExpression(), !2381)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 2052, !dbg !2442
  %78 = load i16, ptr addrspace(271) %77, align 4, !dbg !2443
  %79 = sext i16 %78 to i32, !dbg !2444
  store i32 %79, ptr %15, align 4, !dbg !2445, !DIAssignID !2446
    #dbg_assign(i32 %79, !273, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2446, ptr %15, !DIExpression(), !2381)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 2054, !dbg !2447
  %81 = load i16, ptr addrspace(271) %80, align 2, !dbg !2448
  %82 = sext i16 %81 to i32, !dbg !2449
  store i32 %82, ptr %16, align 4, !dbg !2450, !DIAssignID !2451
    #dbg_assign(i32 %82, !273, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2451, ptr %16, !DIExpression(), !2381)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 2056, !dbg !2452
  %84 = load i16, ptr addrspace(271) %83, align 4, !dbg !2453
  %85 = sext i16 %84 to i32, !dbg !2454
  store i32 %85, ptr %17, align 4, !dbg !2455, !DIAssignID !2456
    #dbg_assign(i32 %85, !273, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2456, ptr %17, !DIExpression(), !2381)
  %86 = call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !2457
  %87 = icmp eq i32 %86, 5, !dbg !2459
  %88 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2460
  br i1 %87, label %93, label %89, !dbg !2461

89:                                               ; preds = %65
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1332, !dbg !2462
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !2462
  %92 = add nsw i32 %91, 1, !dbg !2463
  store i32 %92, ptr %4, align 4, !dbg !2464, !DIAssignID !2465
    #dbg_assign(i32 %92, !273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2465, ptr %4, !DIExpression(), !2381)
  br label %93, !dbg !2466

93:                                               ; preds = %89, %65
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 12, !dbg !2467
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !2467
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !2460
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1384, !dbg !2468
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !2468
    #dbg_value(ptr %18, !2469, !DIExpression(), !2480)
    #dbg_value(i32 96, !2475, !DIExpression(), !2480)
    #dbg_value(ptr %96, !2476, !DIExpression(), !2480)
    #dbg_value(i32 %98, !2477, !DIExpression(DW_OP_plus_uconst, 216, DW_OP_stack_value), !2480)
    #dbg_value(ptr %96, !2478, !DIExpression(), !2480)
  %99 = icmp eq ptr %96, null, !dbg !2482
  %100 = icmp slt i32 %98, -216
  %101 = or i1 %99, %100, !dbg !2484
  br i1 %101, label %120, label %102, !dbg !2484

102:                                              ; preds = %93
    #dbg_value(i32 %98, !2477, !DIExpression(DW_OP_plus_uconst, 216, DW_OP_stack_value), !2480)
  %103 = add nsw i32 %98, 217, !dbg !2485
  %104 = getelementptr inbounds nuw i8, ptr %96, i64 4, !dbg !2486
  %105 = load i32, ptr %104, align 4, !dbg !2486
  %106 = lshr i32 %105, 2, !dbg !2487
  %107 = icmp samesign ult i32 %103, %106, !dbg !2488
  br i1 %107, label %108, label %120, !dbg !2489

108:                                              ; preds = %102
  %109 = zext nneg i32 %103 to i64, !dbg !2490
  %110 = getelementptr inbounds nuw i32, ptr %96, i64 %109, !dbg !2490
  %111 = load i32, ptr %110, align 4, !dbg !2490
  %112 = and i32 %111, -4, !dbg !2491
  %113 = zext i32 %112 to i64, !dbg !2492
  %114 = getelementptr inbounds nuw i8, ptr %96, i64 %113, !dbg !2493
    #dbg_value(ptr %114, !2479, !DIExpression(), !2480)
  %115 = load i16, ptr %114, align 2, !dbg !2494
  %116 = icmp eq i16 %115, -257, !dbg !2496
  br i1 %116, label %117, label %120, !dbg !2497

117:                                              ; preds = %108
  %118 = call i32 @PortA11y_Utf8(ptr noundef nonnull %18, i32 noundef 96, ptr noundef nonnull %114) #5, !dbg !2498
  %119 = load i32, ptr %2, align 4, !dbg !2499
  br label %120, !dbg !2498

120:                                              ; preds = %117, %108, %102, %93
  %121 = phi i32 [ %43, %93 ], [ %43, %102 ], [ %43, %108 ], [ %119, %117 ], !dbg !2499
  %122 = icmp eq i32 %121, 4, !dbg !2501
  br i1 %122, label %123, label %174, !dbg !2502

123:                                              ; preds = %120
  %124 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2503
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1372, !dbg !2506
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !2506
  %127 = icmp eq i32 %126, 1, !dbg !2507
  br i1 %127, label %128, label %145, !dbg !2508

128:                                              ; preds = %123
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 12, !dbg !2509
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !2509
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !2510
    #dbg_value(ptr %19, !2469, !DIExpression(), !2511)
    #dbg_value(i32 112, !2475, !DIExpression(), !2511)
    #dbg_value(ptr %131, !2476, !DIExpression(), !2511)
    #dbg_value(i32 19, !2477, !DIExpression(), !2511)
    #dbg_value(ptr %131, !2478, !DIExpression(), !2511)
  %132 = icmp eq ptr %131, null, !dbg !2513
  br i1 %132, label %174, label %133, !dbg !2514

133:                                              ; preds = %128
  %134 = getelementptr inbounds nuw i8, ptr %131, i64 4, !dbg !2515
  %135 = load i32, ptr %134, align 4, !dbg !2515
  %136 = icmp ugt i32 %135, 83, !dbg !2516
  br i1 %136, label %137, label %174, !dbg !2517

137:                                              ; preds = %133
  %138 = getelementptr inbounds nuw i8, ptr %131, i64 80, !dbg !2518
  %139 = load i32, ptr %138, align 4, !dbg !2518
  %140 = and i32 %139, -4, !dbg !2519
  %141 = zext i32 %140 to i64, !dbg !2520
  %142 = getelementptr inbounds nuw i8, ptr %131, i64 %141, !dbg !2521
    #dbg_value(ptr %142, !2479, !DIExpression(), !2511)
  %143 = load i16, ptr %142, align 2, !dbg !2522
  %144 = icmp eq i16 %143, -257, !dbg !2523
  br i1 %144, label %171, label %174, !dbg !2524

145:                                              ; preds = %123
  %146 = icmp sgt i32 %126, 1, !dbg !2525
  br i1 %146, label %147, label %174, !dbg !2527

147:                                              ; preds = %145
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 20, !dbg !2528
  %149 = load ptr addrspace(271), ptr addrspace(271) %148, align 4, !dbg !2528
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !2529
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1376, !dbg !2530
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !2530
    #dbg_value(ptr %19, !2469, !DIExpression(), !2531)
    #dbg_value(i32 112, !2475, !DIExpression(), !2531)
    #dbg_value(ptr %150, !2476, !DIExpression(), !2531)
    #dbg_value(i32 %152, !2477, !DIExpression(), !2531)
    #dbg_value(ptr %150, !2478, !DIExpression(), !2531)
  %153 = icmp eq ptr %150, null, !dbg !2533
  %154 = icmp slt i32 %152, 0
  %155 = or i1 %153, %154, !dbg !2534
  br i1 %155, label %174, label %156, !dbg !2534

156:                                              ; preds = %147
  %157 = add nuw nsw i32 %152, 1, !dbg !2535
  %158 = getelementptr inbounds nuw i8, ptr %150, i64 4, !dbg !2536
  %159 = load i32, ptr %158, align 4, !dbg !2536
  %160 = lshr i32 %159, 2, !dbg !2537
  %161 = icmp samesign ult i32 %157, %160, !dbg !2538
  br i1 %161, label %162, label %174, !dbg !2539

162:                                              ; preds = %156
  %163 = zext nneg i32 %157 to i64, !dbg !2540
  %164 = getelementptr inbounds nuw i32, ptr %150, i64 %163, !dbg !2540
  %165 = load i32, ptr %164, align 4, !dbg !2540
  %166 = and i32 %165, -4, !dbg !2541
  %167 = zext i32 %166 to i64, !dbg !2542
  %168 = getelementptr inbounds nuw i8, ptr %150, i64 %167, !dbg !2543
    #dbg_value(ptr %168, !2479, !DIExpression(), !2531)
  %169 = load i16, ptr %168, align 2, !dbg !2544
  %170 = icmp eq i16 %169, -257, !dbg !2545
  br i1 %170, label %171, label %174, !dbg !2546

171:                                              ; preds = %162, %137
  %172 = phi ptr [ %142, %137 ], [ %168, %162 ]
  %173 = call i32 @PortA11y_Utf8(ptr noundef nonnull %19, i32 noundef 112, ptr noundef nonnull %172) #5, !dbg !2547
  br label %174, !dbg !2549

174:                                              ; preds = %171, %162, %156, %147, %145, %137, %133, %128, %120
  %175 = load i32, ptr %6, align 4, !dbg !2549
  %176 = icmp eq i32 %175, 0, !dbg !2550
  br i1 %176, label %184, label %177, !dbg !2551

177:                                              ; preds = %174
    #dbg_value(i64 0, !313, !DIExpression(), !2381)
  %178 = mul i32 %175, 3, !dbg !2552
  %179 = add i32 %178, -3, !dbg !2553
  %180 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2554
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 2044, !dbg !2555
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !2555
  %183 = icmp slt i32 %179, %182, !dbg !2556
  br i1 %183, label %216, label %340, !dbg !2557

184:                                              ; preds = %174
  %185 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2558
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 2040, !dbg !2560
  %187 = load i32, ptr addrspace(271) %186, align 4, !dbg !2561
  store i32 %187, ptr %22, align 4, !dbg !2562, !DIAssignID !2563
    #dbg_assign(i32 %187, !273, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2563, ptr %22, !DIExpression(), !2381)
    #dbg_value(i32 0, !313, !DIExpression(), !2381)
  %188 = icmp sgt i32 %187, 0, !dbg !2564
  br i1 %188, label %189, label %340, !dbg !2566

189:                                              ; preds = %184
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1404
    #dbg_value(i64 0, !313, !DIExpression(), !2381)
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !2567
  store i32 %191, ptr %27, align 4, !dbg !2569
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1412, !dbg !2570
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !2570
  %194 = mul nsw i32 %193, 100, !dbg !2571
  store i32 %194, ptr %21, align 4, !dbg !2572
    #dbg_value(i64 1, !313, !DIExpression(), !2381)
  %195 = icmp eq i32 %187, 1, !dbg !2573
  br i1 %195, label %340, label %196, !dbg !2574, !llvm.loop !2575

196:                                              ; preds = %189
    #dbg_value(i64 1, !313, !DIExpression(), !2381)
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1416, !dbg !2578
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !2579
  store i32 %198, ptr %31, align 4, !dbg !2580
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1424, !dbg !2570
  %200 = load i32, ptr addrspace(271) %199, align 4, !dbg !2570
  %201 = mul nsw i32 %200, 100, !dbg !2581
  store i32 %201, ptr %32, align 4, !dbg !2582
    #dbg_value(i64 2, !313, !DIExpression(), !2381)
  %202 = icmp eq i32 %187, 2, !dbg !2583
  br i1 %202, label %340, label %203, !dbg !2584, !llvm.loop !2575

203:                                              ; preds = %196
    #dbg_value(i64 2, !313, !DIExpression(), !2381)
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1428, !dbg !2578
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !2585
  store i32 %205, ptr %33, align 4, !dbg !2586
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1436, !dbg !2570
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !2570
  %208 = mul nsw i32 %207, 100, !dbg !2587
  store i32 %208, ptr %34, align 4, !dbg !2588
    #dbg_value(i64 3, !313, !DIExpression(), !2381)
  %209 = icmp eq i32 %187, 3, !dbg !2589
  br i1 %209, label %340, label %210, !dbg !2590, !llvm.loop !2575

210:                                              ; preds = %203
    #dbg_value(i64 3, !313, !DIExpression(), !2381)
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1440, !dbg !2578
  %212 = load i32, ptr addrspace(271) %211, align 4, !dbg !2591
  store i32 %212, ptr %35, align 4, !dbg !2592
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1448, !dbg !2570
  %214 = load i32, ptr addrspace(271) %213, align 4, !dbg !2570
  %215 = mul nsw i32 %214, 100, !dbg !2593
  store i32 %215, ptr %36, align 4, !dbg !2594
    #dbg_value(i64 4, !313, !DIExpression(), !2381)
  br label %340, !dbg !2595

216:                                              ; preds = %177
    #dbg_value(i32 %179, !314, !DIExpression(), !2596)
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 12, !dbg !2597
  %218 = load ptr addrspace(271), ptr addrspace(271) %217, align 4, !dbg !2597
  %219 = addrspacecast ptr addrspace(271) %218 to ptr, !dbg !2598
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 1452, !dbg !2599
  %221 = getelementptr inbounds %struct.UbScoreLine, ptr addrspace(271) %220, i32 %179, !dbg !2600
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !2601
    #dbg_value(ptr %20, !2469, !DIExpression(), !2602)
    #dbg_value(i32 96, !2475, !DIExpression(), !2602)
    #dbg_value(ptr %219, !2476, !DIExpression(), !2602)
    #dbg_value(i32 %222, !2477, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2602)
    #dbg_value(ptr %219, !2478, !DIExpression(), !2602)
  %223 = icmp eq ptr %219, null, !dbg !2604
  %224 = icmp slt i32 %222, -32
  %225 = or i1 %223, %224, !dbg !2605
  br i1 %225, label %246, label %226, !dbg !2605

226:                                              ; preds = %216
    #dbg_value(i32 %222, !2477, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2602)
  %227 = add nsw i32 %222, 33, !dbg !2606
  %228 = getelementptr inbounds nuw i8, ptr %219, i64 4, !dbg !2607
  %229 = load i32, ptr %228, align 4, !dbg !2607
  %230 = lshr i32 %229, 2, !dbg !2608
  %231 = icmp samesign ult i32 %227, %230, !dbg !2609
  br i1 %231, label %232, label %246, !dbg !2610

232:                                              ; preds = %226
  %233 = zext nneg i32 %227 to i64, !dbg !2611
  %234 = getelementptr inbounds nuw i32, ptr %219, i64 %233, !dbg !2611
  %235 = load i32, ptr %234, align 4, !dbg !2611
  %236 = and i32 %235, -4, !dbg !2612
  %237 = zext i32 %236 to i64, !dbg !2613
  %238 = getelementptr inbounds nuw i8, ptr %219, i64 %237, !dbg !2614
    #dbg_value(ptr %238, !2479, !DIExpression(), !2602)
  %239 = load i16, ptr %238, align 2, !dbg !2615
  %240 = icmp eq i16 %239, -257, !dbg !2616
  br i1 %240, label %241, label %246, !dbg !2617

241:                                              ; preds = %232
  %242 = call i32 @PortA11y_Utf8(ptr noundef nonnull %20, i32 noundef 96, ptr noundef nonnull %238) #5, !dbg !2618
  %243 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2619
  %244 = load i32, ptr %6, align 4, !dbg !2620
  %245 = mul i32 %244, 3, !dbg !2552
  br label %246, !dbg !2618

246:                                              ; preds = %241, %232, %226, %216
  %247 = phi i32 [ %178, %216 ], [ %178, %226 ], [ %178, %232 ], [ %245, %241 ], !dbg !2552
  %248 = phi ptr addrspace(271) [ %180, %216 ], [ %180, %226 ], [ %180, %232 ], [ %243, %241 ], !dbg !2554
  %249 = getelementptr %struct.UbScoreLine, ptr addrspace(271) %248, i32 %179, !dbg !2619
  %250 = getelementptr i8, ptr addrspace(271) %249, i32 1460, !dbg !2621
  %251 = load i32, ptr addrspace(271) %250, align 4, !dbg !2621
  %252 = mul nsw i32 %251, 100, !dbg !2622
  store i32 %252, ptr %21, align 4, !dbg !2623
  %253 = load i32, ptr %22, align 4, !dbg !2624
  %254 = add nsw i32 %253, 1, !dbg !2625
  store i32 %254, ptr %22, align 4, !dbg !2626, !DIAssignID !2627
    #dbg_assign(i32 %254, !273, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2627, ptr %22, !DIExpression(), !2381)
    #dbg_value(i64 1, !313, !DIExpression(), !2381)
  %255 = add i32 %247, -2, !dbg !2553
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 2044, !dbg !2555
  %257 = load i32, ptr addrspace(271) %256, align 4, !dbg !2555
  %258 = icmp slt i32 %255, %257, !dbg !2556
  br i1 %258, label %259, label %340, !dbg !2628

259:                                              ; preds = %246
    #dbg_value(i32 %255, !314, !DIExpression(), !2596)
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 12, !dbg !2597
  %261 = load ptr addrspace(271), ptr addrspace(271) %260, align 4, !dbg !2597
  %262 = addrspacecast ptr addrspace(271) %261 to ptr, !dbg !2598
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 1452, !dbg !2599
  %264 = getelementptr inbounds %struct.UbScoreLine, ptr addrspace(271) %263, i32 %255, !dbg !2600
  %265 = load i32, ptr addrspace(271) %264, align 4, !dbg !2601
    #dbg_value(ptr %23, !2469, !DIExpression(), !2602)
    #dbg_value(i32 96, !2475, !DIExpression(), !2602)
    #dbg_value(ptr %262, !2476, !DIExpression(), !2602)
    #dbg_value(i32 %265, !2477, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2602)
    #dbg_value(ptr %262, !2478, !DIExpression(), !2602)
  %266 = icmp eq ptr %262, null, !dbg !2629
  %267 = icmp slt i32 %265, -32
  %268 = or i1 %266, %267, !dbg !2630
  br i1 %268, label %290, label %269, !dbg !2630

269:                                              ; preds = %259
    #dbg_value(i32 %265, !2477, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2602)
  %270 = add nsw i32 %265, 33, !dbg !2606
  %271 = getelementptr inbounds nuw i8, ptr %262, i64 4, !dbg !2607
  %272 = load i32, ptr %271, align 4, !dbg !2607
  %273 = lshr i32 %272, 2, !dbg !2608
  %274 = icmp samesign ult i32 %270, %273, !dbg !2631
  br i1 %274, label %275, label %290, !dbg !2632

275:                                              ; preds = %269
  %276 = zext nneg i32 %270 to i64, !dbg !2611
  %277 = getelementptr inbounds nuw i32, ptr %262, i64 %276, !dbg !2611
  %278 = load i32, ptr %277, align 4, !dbg !2611
  %279 = and i32 %278, -4, !dbg !2612
  %280 = zext i32 %279 to i64, !dbg !2613
  %281 = getelementptr inbounds nuw i8, ptr %262, i64 %280, !dbg !2633
    #dbg_value(ptr %281, !2479, !DIExpression(), !2602)
  %282 = load i16, ptr %281, align 2, !dbg !2615
  %283 = icmp eq i16 %282, -257, !dbg !2634
  br i1 %283, label %284, label %290, !dbg !2635

284:                                              ; preds = %275
  %285 = call i32 @PortA11y_Utf8(ptr noundef nonnull %23, i32 noundef 96, ptr noundef nonnull %281) #5, !dbg !2618
  %286 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2619
  %287 = load i32, ptr %22, align 4, !dbg !2624
  %288 = load i32, ptr %6, align 4, !dbg !2620
  %289 = mul i32 %288, 3, !dbg !2552
  br label %290, !dbg !2618

290:                                              ; preds = %284, %275, %269, %259
  %291 = phi i32 [ %289, %284 ], [ %247, %275 ], [ %247, %269 ], [ %247, %259 ], !dbg !2552
  %292 = phi i32 [ %287, %284 ], [ %254, %275 ], [ %254, %269 ], [ %254, %259 ], !dbg !2624
  %293 = phi ptr addrspace(271) [ %286, %284 ], [ %248, %275 ], [ %248, %269 ], [ %248, %259 ], !dbg !2554
  %294 = getelementptr %struct.UbScoreLine, ptr addrspace(271) %293, i32 %255, !dbg !2619
  %295 = getelementptr i8, ptr addrspace(271) %294, i32 1460, !dbg !2621
  %296 = load i32, ptr addrspace(271) %295, align 4, !dbg !2621
  %297 = mul nsw i32 %296, 100, !dbg !2636
  store i32 %297, ptr %24, align 4, !dbg !2637
  %298 = add nsw i32 %292, 1, !dbg !2638
  store i32 %298, ptr %22, align 4, !dbg !2639, !DIAssignID !2627
    #dbg_assign(i32 %298, !273, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2627, ptr %22, !DIExpression(), !2381)
    #dbg_value(i64 2, !313, !DIExpression(), !2381)
  %299 = add i32 %291, -1, !dbg !2553
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 2044, !dbg !2555
  %301 = load i32, ptr addrspace(271) %300, align 4, !dbg !2555
  %302 = icmp slt i32 %299, %301, !dbg !2556
  br i1 %302, label %303, label %340, !dbg !2640

303:                                              ; preds = %290
    #dbg_value(i32 %299, !314, !DIExpression(), !2596)
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 12, !dbg !2597
  %305 = load ptr addrspace(271), ptr addrspace(271) %304, align 4, !dbg !2597
  %306 = addrspacecast ptr addrspace(271) %305 to ptr, !dbg !2598
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 1452, !dbg !2599
  %308 = getelementptr inbounds %struct.UbScoreLine, ptr addrspace(271) %307, i32 %299, !dbg !2600
  %309 = load i32, ptr addrspace(271) %308, align 4, !dbg !2601
    #dbg_value(ptr %25, !2469, !DIExpression(), !2602)
    #dbg_value(i32 96, !2475, !DIExpression(), !2602)
    #dbg_value(ptr %306, !2476, !DIExpression(), !2602)
    #dbg_value(i32 %309, !2477, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2602)
    #dbg_value(ptr %306, !2478, !DIExpression(), !2602)
  %310 = icmp eq ptr %306, null, !dbg !2641
  %311 = icmp slt i32 %309, -32
  %312 = or i1 %310, %311, !dbg !2642
  br i1 %312, label %332, label %313, !dbg !2642

313:                                              ; preds = %303
    #dbg_value(i32 %309, !2477, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2602)
  %314 = add nsw i32 %309, 33, !dbg !2606
  %315 = getelementptr inbounds nuw i8, ptr %306, i64 4, !dbg !2607
  %316 = load i32, ptr %315, align 4, !dbg !2607
  %317 = lshr i32 %316, 2, !dbg !2608
  %318 = icmp samesign ult i32 %314, %317, !dbg !2643
  br i1 %318, label %319, label %332, !dbg !2644

319:                                              ; preds = %313
  %320 = zext nneg i32 %314 to i64, !dbg !2611
  %321 = getelementptr inbounds nuw i32, ptr %306, i64 %320, !dbg !2611
  %322 = load i32, ptr %321, align 4, !dbg !2611
  %323 = and i32 %322, -4, !dbg !2612
  %324 = zext i32 %323 to i64, !dbg !2613
  %325 = getelementptr inbounds nuw i8, ptr %306, i64 %324, !dbg !2645
    #dbg_value(ptr %325, !2479, !DIExpression(), !2602)
  %326 = load i16, ptr %325, align 2, !dbg !2615
  %327 = icmp eq i16 %326, -257, !dbg !2646
  br i1 %327, label %328, label %332, !dbg !2647

328:                                              ; preds = %319
  %329 = call i32 @PortA11y_Utf8(ptr noundef nonnull %25, i32 noundef 96, ptr noundef nonnull %325) #5, !dbg !2618
  %330 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2619
  %331 = load i32, ptr %22, align 4, !dbg !2624
  br label %332, !dbg !2618

332:                                              ; preds = %328, %319, %313, %303
  %333 = phi i32 [ %331, %328 ], [ %298, %319 ], [ %298, %313 ], [ %298, %303 ], !dbg !2624
  %334 = phi ptr addrspace(271) [ %330, %328 ], [ %293, %319 ], [ %293, %313 ], [ %293, %303 ], !dbg !2619
  %335 = getelementptr %struct.UbScoreLine, ptr addrspace(271) %334, i32 %299, !dbg !2619
  %336 = getelementptr i8, ptr addrspace(271) %335, i32 1460, !dbg !2621
  %337 = load i32, ptr addrspace(271) %336, align 4, !dbg !2621
  %338 = mul nsw i32 %337, 100, !dbg !2648
  store i32 %338, ptr %26, align 4, !dbg !2649
  %339 = add nsw i32 %333, 1, !dbg !2650
  store i32 %339, ptr %22, align 4, !dbg !2651, !DIAssignID !2627
    #dbg_assign(i32 %339, !273, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2627, ptr %22, !DIExpression(), !2381)
    #dbg_value(i64 3, !313, !DIExpression(), !2381)
  br label %340, !dbg !2652

340:                                              ; preds = %189, %196, %203, %210, %332, %290, %246, %184, %177
    #dbg_value(ptr %2, !2653, !DIExpression(), !2664)
  %341 = load i32, ptr %5, align 4, !dbg !2666
  %342 = icmp eq i32 %341, 2, !dbg !2668
  br i1 %342, label %367, label %343, !dbg !2669

343:                                              ; preds = %340
    #dbg_value(i32 0, !2660, !DIExpression(), !2664)
  %344 = call i32 @BattleSide_GetMemberCount(i32 noundef 1) #5, !dbg !2670
  %345 = icmp sgt i32 %344, 0, !dbg !2671
  br i1 %345, label %346, label %367, !dbg !2672

346:                                              ; preds = %343, %361
  %347 = phi i32 [ %362, %361 ], [ 0, %343 ]
    #dbg_value(i32 %347, !2660, !DIExpression(), !2664)
  %348 = call i32 @BattleSide_GetMemberChara(i32 noundef 1, i32 noundef %347) #5, !dbg !2673
    #dbg_value(i32 %348, !2661, !DIExpression(), !2674)
  %349 = icmp sgt i32 %348, -1, !dbg !2675
  %350 = icmp ne i32 %348, 255
  %351 = and i1 %349, %350, !dbg !2677
  br i1 %351, label %352, label %361, !dbg !2677

352:                                              ; preds = %346
  %353 = load i32, ptr %29, align 4, !dbg !2678
  %354 = sext i32 %353 to i64, !dbg !2680
  %355 = getelementptr inbounds i32, ptr %28, i64 %354, !dbg !2680
  store i32 %348, ptr %355, align 4, !dbg !2681
  %356 = call i32 @BattleSide_GetMemberCostume(i32 noundef 1, i32 noundef %347) #5, !dbg !2682
  %357 = load i32, ptr %29, align 4, !dbg !2683
  %358 = add nsw i32 %357, 1, !dbg !2684
  store i32 %358, ptr %29, align 4, !dbg !2685, !DIAssignID !2686
    #dbg_assign(i32 %358, !273, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2686, ptr %29, !DIExpression(), !2381)
  %359 = sext i32 %357 to i64, !dbg !2687
  %360 = getelementptr inbounds i32, ptr %30, i64 %359, !dbg !2687
  store i32 %356, ptr %360, align 4, !dbg !2688
  br label %361, !dbg !2689

361:                                              ; preds = %352, %346
  %362 = add nuw nsw i32 %347, 1, !dbg !2690
    #dbg_value(i32 %362, !2660, !DIExpression(), !2664)
  %363 = call i32 @BattleSide_GetMemberCount(i32 noundef 1) #5, !dbg !2670
  %364 = icmp slt i32 %362, %363, !dbg !2691
  %365 = icmp samesign ult i32 %347, 4, !dbg !2692
  %366 = select i1 %364, i1 %365, i1 false, !dbg !2692
  br i1 %366, label %346, label %367, !dbg !2693, !llvm.loop !2694

367:                                              ; preds = %361, %340, %343
  call void @Port_UltimateResult(ptr noundef nonnull %2) #5, !dbg !2697
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !2698
  %368 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 7), align 1, !dbg !2699
  %369 = zext i8 %368 to i32, !dbg !2700
  call void @Port_UltimateDeckPublish(i32 noundef 1, i32 noundef %369) #5, !dbg !2701
  call void @Gfx_EndFrame(i32 noundef 1) #5, !dbg !2702
  call void @Dma_Flush() #5, !dbg !2703
  call void @File_Stub264D90() #5, !dbg !2704
  %370 = call i32 @ColorFade_IsInDone() #5, !dbg !2705
  %371 = icmp eq i32 %370, 0, !dbg !2707
  br i1 %371, label %385, label %372, !dbg !2708

372:                                              ; preds = %367
  %373 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2709
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 1244, !dbg !2712
  %375 = load i32, ptr addrspace(271) %374, align 4, !dbg !2712
  %376 = and i32 %375, 8, !dbg !2713
  %377 = icmp eq i32 %376, 0, !dbg !2714
  br i1 %377, label %378, label %385, !dbg !2715

378:                                              ; preds = %372
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 1016, !dbg !2716
  %380 = load i32, ptr addrspace(271) %379, align 4, !dbg !2716
  %381 = and i32 %380, 2, !dbg !2717
  %382 = icmp eq i32 %381, 0, !dbg !2718
  br i1 %382, label %385, label %383, !dbg !2719

383:                                              ; preds = %378
  %384 = or disjoint i32 %375, 8, !dbg !2720
  store i32 %384, ptr addrspace(271) %374, align 4, !dbg !2722
  br label %385, !dbg !2723

385:                                              ; preds = %372, %378, %383, %367
  %386 = call i32 @ColorFade_IsFadingOut() #5, !dbg !2724
  %387 = icmp eq i32 %386, 0, !dbg !2726
  br i1 %387, label %389, label %388, !dbg !2727

388:                                              ; preds = %385
  call void @Bgm_FadeOutStep() #5, !dbg !2728
  call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !2730
  br label %403, !dbg !2731

389:                                              ; preds = %385
  %390 = call i32 @ColorFade_IsOutDone() #5, !dbg !2732
  %391 = icmp eq i32 %390, 0, !dbg !2734
  br i1 %391, label %392, label %409, !dbg !2735

392:                                              ; preds = %389
  %393 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2736
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %393, i32 1244, !dbg !2738
  %395 = load i32, ptr addrspace(271) %394, align 4, !dbg !2738
  %396 = and i32 %395, 2, !dbg !2739
  %397 = icmp eq i32 %396, 0, !dbg !2740
  br i1 %397, label %404, label %398, !dbg !2741

398:                                              ; preds = %392
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %393, i32 1304, !dbg !2742
  %400 = load i32, ptr addrspace(271) %399, align 4, !dbg !2742
  %401 = icmp eq i32 %400, 0, !dbg !2745
  br i1 %401, label %402, label %403, !dbg !2746

402:                                              ; preds = %398
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !2747
  br label %403, !dbg !2749

403:                                              ; preds = %402, %398, %408, %404, %388
  br label %37, !dbg !2372

404:                                              ; preds = %392
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %393, i32 1320, !dbg !2750
  %406 = load i32, ptr addrspace(271) %405, align 4, !dbg !2750
  %407 = icmp eq i32 %406, 0, !dbg !2752
  br i1 %407, label %408, label %403, !dbg !2753

408:                                              ; preds = %404
  call void @MisResult_Input(ptr noundef nonnull %3) #7, !dbg !2754
  br label %403, !dbg !2756

409:                                              ; preds = %389
  call void @Port_UltimateDeckPublish(i32 noundef 0, i32 noundef 0) #5, !dbg !2757
  call void @Port_UltimateResult(ptr noundef null) #5, !dbg !2758
  call void @IconWin_Term() #5, !dbg !2759
    #dbg_value(i32 poison, !1077, !DIExpression(), !2761)
  %410 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2762
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 1008, !dbg !2763
  %412 = addrspacecast ptr addrspace(271) %411 to ptr, !dbg !2764
  call void @Flash_Destroy(ptr noundef %412) #5, !dbg !2765
  %413 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2766
  %414 = getelementptr inbounds nuw i8, ptr addrspace(271) %413, i32 4, !dbg !2767
  %415 = load ptr addrspace(271), ptr addrspace(271) %414, align 4, !dbg !2767
  %416 = icmp eq ptr addrspace(271) %415, null, !dbg !2768
  br i1 %416, label %422, label %417, !dbg !2769

417:                                              ; preds = %409
  %418 = addrspacecast ptr addrspace(271) %415 to ptr, !dbg !2770
  call void @Heap_Free(ptr noundef %418) #5, !dbg !2771
  %419 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2772
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 4, !dbg !2773
  store ptr addrspace(271) null, ptr addrspace(271) %420, align 4, !dbg !2774
  %421 = load ptr addrspace(271), ptr @gMisResult, align 4, !dbg !2775
  br label %422, !dbg !2776

422:                                              ; preds = %417, %409
  %423 = phi ptr addrspace(271) [ %421, %417 ], [ %413, %409 ], !dbg !2775
  %424 = icmp eq ptr addrspace(271) %423, null, !dbg !2777
  br i1 %424, label %427, label %425, !dbg !2778

425:                                              ; preds = %422
  %426 = addrspacecast ptr addrspace(271) %423 to ptr, !dbg !2779
  call void @Heap_Free(ptr noundef %426) #5, !dbg !2780
  store ptr addrspace(271) null, ptr @gMisResult, align 4, !dbg !2781
  br label %427, !dbg !2782

427:                                              ; preds = %422, %425
  call void @Dma_ResetBuffers() #5, !dbg !2783
  %428 = load i32, ptr %3, align 4, !dbg !2784
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2785
  ret i32 %428, !dbg !2786
}

; Function Attrs: noimplicitfloat
declare !dbg !2787 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2788 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2789 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2791 dso_local void @Snd_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2792 dso_local void @ColorFade_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2793 dso_local void @ColorFade_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2794 dso_local void @Port_UltimateDeckPublish(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2797 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2798 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2799 dso_local void @File_Stub264D90() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2800 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2801 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2802 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2803 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2804 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2805 dso_local void @Port_UltimateResult(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2810 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !2811 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2814 dso_local i32 @BattleSide_GetMemberCount(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2815 dso_local i32 @BattleSide_GetMemberChara(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2818 dso_local i32 @BattleSide_GetMemberCostume(i32 noundef, i32 noundef) local_unnamed_addr #3

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!437, !438, !439, !440, !441, !442, !443}
!llvm.ident = !{!444}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gMisResult", scope: !2, file: !127, line: 10, type: !323, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !30, globals: !124, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_p_b.c", directory: "/tmp/bt3")
!4 = !{!5, !17}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "UltimateDeckScreen", file: !6, line: 4, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "port/include/ultimate_deck.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14, !15, !16}
!9 = !DIEnumerator(name: "ULTIMATE_DECK_NONE", value: 0)
!10 = !DIEnumerator(name: "ULTIMATE_MISSION", value: 1)
!11 = !DIEnumerator(name: "ULTIMATE_SURVIVAL", value: 2)
!12 = !DIEnumerator(name: "ULTIMATE_SIM", value: 3)
!13 = !DIEnumerator(name: "ULTIMATE_DISC_RANK_RESULT", value: 4)
!14 = !DIEnumerator(name: "ULTIMATE_DISC_COURSE_RESULT", value: 5)
!15 = !DIEnumerator(name: "ULTIMATE_DISC_RANK", value: 6)
!16 = !DIEnumerator(name: "ULTIMATE_DISC_COURSES", value: 7)
!17 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "UltimateResultPhase", file: !6, line: 26, baseType: !7, size: 32, elements: !18)
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29}
!19 = !DIEnumerator(name: "ULTIMATE_INTRO", value: 0)
!20 = !DIEnumerator(name: "ULTIMATE_COUNT", value: 1)
!21 = !DIEnumerator(name: "ULTIMATE_PAGES", value: 2)
!22 = !DIEnumerator(name: "ULTIMATE_PAY", value: 3)
!23 = !DIEnumerator(name: "ULTIMATE_REWARD", value: 4)
!24 = !DIEnumerator(name: "ULTIMATE_COMPLETE", value: 5)
!25 = !DIEnumerator(name: "ULTIMATE_CONTINUE", value: 6)
!26 = !DIEnumerator(name: "ULTIMATE_GAME_OVER", value: 7)
!27 = !DIEnumerator(name: "ULTIMATE_TRAIN", value: 8)
!28 = !DIEnumerator(name: "ULTIMATE_CLEAR", value: 9)
!29 = !DIEnumerator(name: "ULTIMATE_LEAVE", value: 10)
!30 = !{!31, !78, !80, !81, !91, !98, !115, !118, !7, !119, !123}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "PSave", file: !33, line: 104, baseType: !34)
!33 = !DIFile(filename: "include/menu/menu_p.h", directory: "/tmp/bt3")
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PSave", file: !33, line: 97, size: 98656, elements: !35)
!35 = !{!36, !43, !46, !50, !73, !77}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !34, file: !33, line: 98, baseType: !37, size: 4160)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 4160, elements: !41)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !39, line: 14, baseType: !40)
!39 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!40 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!41 = !{!42}
!42 = !DISubrange(count: 520)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "ubFlags", scope: !34, file: !33, line: 99, baseType: !44, size: 32, offset: 4160)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !39, line: 17, baseType: !45)
!45 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !34, file: !33, line: 100, baseType: !47, size: 928, offset: 4192)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 928, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 116)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "ub", scope: !34, file: !33, line: 101, baseType: !51, size: 9696, offset: 5120)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "PSaveUb", file: !33, line: 95, baseType: !52)
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PSaveUb", file: !33, line: 92, size: 9696, elements: !53)
!53 = !{!54, !58}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !52, file: !33, line: 93, baseType: !55, size: 96)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 96, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 12)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "mission", scope: !52, file: !33, line: 94, baseType: !59, size: 9600, offset: 96)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 9600, elements: !71)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "PSaveMission", file: !33, line: 84, baseType: !61)
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PSaveMission", file: !33, line: 78, size: 96, elements: !62)
!62 = !{!63, !64, !65, !69, !70}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !61, file: !33, line: 79, baseType: !38, size: 8)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !61, file: !33, line: 80, baseType: !38, size: 8, offset: 8)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !61, file: !33, line: 81, baseType: !66, size: 24, offset: 16)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 24, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 3)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !61, file: !33, line: 82, baseType: !66, size: 24, offset: 40)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "best", scope: !61, file: !33, line: 83, baseType: !44, size: 32, offset: 64)
!71 = !{!72}
!72 = !DISubrange(count: 100)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "unk73C", scope: !34, file: !33, line: 102, baseType: !74, size: 83808, offset: 14816)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 83808, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 10476)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !34, file: !33, line: 103, baseType: !44, size: 32, offset: 98624)
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 32)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !39, line: 18, baseType: !7)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !82, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !83, line: 50, baseType: !84)
!83 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!84 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !83, line: 47, size: 160, elements: !85)
!85 = !{!86, !90}
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !84, file: !83, line: 48, baseType: !87, size: 128)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 128, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 4)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !84, file: !83, line: 49, baseType: !80, size: 32, offset: 128)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbScorePrice", file: !33, line: 163, baseType: !93)
!93 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbScorePrice", file: !33, line: 159, size: 192, elements: !94)
!94 = !{!95, !96, !97}
!95 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !93, file: !33, line: 160, baseType: !87, size: 128)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !93, file: !33, line: 161, baseType: !44, size: 32, offset: 128)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !93, file: !33, line: 162, baseType: !44, size: 32, offset: 160)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "PProgress", file: !33, line: 127, baseType: !100)
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PProgress", file: !33, line: 119, size: 12832, elements: !101)
!101 = !{!102, !106, !107, !108, !112, !113, !114}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !100, file: !33, line: 120, baseType: !103, size: 160)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 160, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 20)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !100, file: !33, line: 121, baseType: !44, size: 32, offset: 160)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !100, file: !33, line: 122, baseType: !44, size: 32, offset: 192)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !100, file: !33, line: 123, baseType: !109, size: 12512, offset: 224)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 12512, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 1564)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "ubCursor", scope: !100, file: !33, line: 124, baseType: !44, size: 32, offset: 12736)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "misRank", scope: !100, file: !33, line: 125, baseType: !44, size: 32, offset: 12768)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "misRow", scope: !100, file: !33, line: 126, baseType: !44, size: 32, offset: 12800)
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !116, size: 32)
!116 = !DISubroutineType(types: !117)
!117 = !{!44, !79, !44}
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 64)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 64)
!120 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !121)
!121 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !39, line: 16, baseType: !122)
!122 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!124 = !{!0, !125, !132, !137, !140, !142, !144, !146, !148, !150, !155, !160, !162, !167, !169, !171, !173, !175, !177, !182, !184, !186, !188, !190, !192, !194, !196, !198, !200, !205, !207, !209, !214, !216, !218, !220, !223, !228, !233, !235, !237, !239, !241, !243, !248, !250, !252, !254, !256, !261, !263, !265, !267}
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !127, line: 208, type: !128, isLocal: true, isDefinition: true)
!127 = !DIFile(filename: "src/menu/menu_p_b.c", directory: "/tmp/bt3")
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 112, elements: !130)
!129 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!130 = !{!131}
!131 = !DISubrange(count: 14)
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(scope: null, file: !127, line: 208, type: !134, isLocal: true, isDefinition: true)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 144, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 18)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(scope: null, file: !127, line: 210, type: !139, isLocal: true, isDefinition: true)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 160, elements: !104)
!140 = !DIGlobalVariableExpression(var: !141, expr: !DIExpression())
!141 = distinct !DIGlobalVariable(scope: null, file: !127, line: 214, type: !134, isLocal: true, isDefinition: true)
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(scope: null, file: !127, line: 214, type: !134, isLocal: true, isDefinition: true)
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(scope: null, file: !127, line: 220, type: !128, isLocal: true, isDefinition: true)
!146 = !DIGlobalVariableExpression(var: !147, expr: !DIExpression())
!147 = distinct !DIGlobalVariable(scope: null, file: !127, line: 221, type: !128, isLocal: true, isDefinition: true)
!148 = !DIGlobalVariableExpression(var: !149, expr: !DIExpression())
!149 = distinct !DIGlobalVariable(scope: null, file: !127, line: 227, type: !139, isLocal: true, isDefinition: true)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !127, line: 237, type: !152, isLocal: true, isDefinition: true)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 176, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 22)
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(scope: null, file: !127, line: 245, type: !157, isLocal: true, isDefinition: true)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 152, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 19)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(scope: null, file: !127, line: 246, type: !139, isLocal: true, isDefinition: true)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(scope: null, file: !127, line: 247, type: !164, isLocal: true, isDefinition: true)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 120, elements: !165)
!165 = !{!166}
!166 = !DISubrange(count: 15)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(scope: null, file: !127, line: 251, type: !157, isLocal: true, isDefinition: true)
!169 = !DIGlobalVariableExpression(var: !170, expr: !DIExpression())
!170 = distinct !DIGlobalVariable(scope: null, file: !127, line: 257, type: !134, isLocal: true, isDefinition: true)
!171 = !DIGlobalVariableExpression(var: !172, expr: !DIExpression())
!172 = distinct !DIGlobalVariable(scope: null, file: !127, line: 260, type: !134, isLocal: true, isDefinition: true)
!173 = !DIGlobalVariableExpression(var: !174, expr: !DIExpression())
!174 = distinct !DIGlobalVariable(scope: null, file: !127, line: 271, type: !128, isLocal: true, isDefinition: true)
!175 = !DIGlobalVariableExpression(var: !176, expr: !DIExpression())
!176 = distinct !DIGlobalVariable(scope: null, file: !127, line: 272, type: !128, isLocal: true, isDefinition: true)
!177 = !DIGlobalVariableExpression(var: !178, expr: !DIExpression())
!178 = distinct !DIGlobalVariable(scope: null, file: !127, line: 275, type: !179, isLocal: true, isDefinition: true)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 136, elements: !180)
!180 = !{!181}
!181 = !DISubrange(count: 17)
!182 = !DIGlobalVariableExpression(var: !183, expr: !DIExpression())
!183 = distinct !DIGlobalVariable(scope: null, file: !127, line: 282, type: !164, isLocal: true, isDefinition: true)
!184 = !DIGlobalVariableExpression(var: !185, expr: !DIExpression())
!185 = distinct !DIGlobalVariable(scope: null, file: !127, line: 287, type: !128, isLocal: true, isDefinition: true)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !127, line: 288, type: !157, isLocal: true, isDefinition: true)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !127, line: 293, type: !164, isLocal: true, isDefinition: true)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(scope: null, file: !127, line: 294, type: !157, isLocal: true, isDefinition: true)
!192 = !DIGlobalVariableExpression(var: !193, expr: !DIExpression())
!193 = distinct !DIGlobalVariable(scope: null, file: !127, line: 299, type: !164, isLocal: true, isDefinition: true)
!194 = !DIGlobalVariableExpression(var: !195, expr: !DIExpression())
!195 = distinct !DIGlobalVariable(scope: null, file: !127, line: 300, type: !134, isLocal: true, isDefinition: true)
!196 = !DIGlobalVariableExpression(var: !197, expr: !DIExpression())
!197 = distinct !DIGlobalVariable(scope: null, file: !127, line: 306, type: !134, isLocal: true, isDefinition: true)
!198 = !DIGlobalVariableExpression(var: !199, expr: !DIExpression())
!199 = distinct !DIGlobalVariable(scope: null, file: !127, line: 307, type: !134, isLocal: true, isDefinition: true)
!200 = !DIGlobalVariableExpression(var: !201, expr: !DIExpression())
!201 = distinct !DIGlobalVariable(scope: null, file: !127, line: 318, type: !202, isLocal: true, isDefinition: true)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 80, elements: !203)
!203 = !{!204}
!204 = !DISubrange(count: 10)
!205 = !DIGlobalVariableExpression(var: !206, expr: !DIExpression())
!206 = distinct !DIGlobalVariable(scope: null, file: !127, line: 322, type: !128, isLocal: true, isDefinition: true)
!207 = !DIGlobalVariableExpression(var: !208, expr: !DIExpression())
!208 = distinct !DIGlobalVariable(scope: null, file: !127, line: 326, type: !179, isLocal: true, isDefinition: true)
!209 = !DIGlobalVariableExpression(var: !210, expr: !DIExpression())
!210 = distinct !DIGlobalVariable(scope: null, file: !127, line: 328, type: !211, isLocal: true, isDefinition: true)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 128, elements: !212)
!212 = !{!213}
!213 = !DISubrange(count: 16)
!214 = !DIGlobalVariableExpression(var: !215, expr: !DIExpression())
!215 = distinct !DIGlobalVariable(scope: null, file: !127, line: 330, type: !128, isLocal: true, isDefinition: true)
!216 = !DIGlobalVariableExpression(var: !217, expr: !DIExpression())
!217 = distinct !DIGlobalVariable(scope: null, file: !127, line: 335, type: !134, isLocal: true, isDefinition: true)
!218 = !DIGlobalVariableExpression(var: !219, expr: !DIExpression())
!219 = distinct !DIGlobalVariable(scope: null, file: !127, line: 394, type: !128, isLocal: true, isDefinition: true)
!220 = !DIGlobalVariableExpression(var: !221, expr: !DIExpression())
!221 = distinct !DIGlobalVariable(scope: null, file: !127, line: 408, type: !222, isLocal: true, isDefinition: true)
!222 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 96, elements: !56)
!223 = !DIGlobalVariableExpression(var: !224, expr: !DIExpression())
!224 = distinct !DIGlobalVariable(scope: null, file: !127, line: 409, type: !225, isLocal: true, isDefinition: true)
!225 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 72, elements: !226)
!226 = !{!227}
!227 = !DISubrange(count: 9)
!228 = !DIGlobalVariableExpression(var: !229, expr: !DIExpression())
!229 = distinct !DIGlobalVariable(scope: null, file: !127, line: 416, type: !230, isLocal: true, isDefinition: true)
!230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 104, elements: !231)
!231 = !{!232}
!232 = !DISubrange(count: 13)
!233 = !DIGlobalVariableExpression(var: !234, expr: !DIExpression())
!234 = distinct !DIGlobalVariable(scope: null, file: !127, line: 422, type: !230, isLocal: true, isDefinition: true)
!235 = !DIGlobalVariableExpression(var: !236, expr: !DIExpression())
!236 = distinct !DIGlobalVariable(scope: null, file: !127, line: 425, type: !164, isLocal: true, isDefinition: true)
!237 = !DIGlobalVariableExpression(var: !238, expr: !DIExpression())
!238 = distinct !DIGlobalVariable(scope: null, file: !127, line: 438, type: !134, isLocal: true, isDefinition: true)
!239 = !DIGlobalVariableExpression(var: !240, expr: !DIExpression())
!240 = distinct !DIGlobalVariable(scope: null, file: !127, line: 438, type: !152, isLocal: true, isDefinition: true)
!241 = !DIGlobalVariableExpression(var: !242, expr: !DIExpression())
!242 = distinct !DIGlobalVariable(scope: null, file: !127, line: 438, type: !134, isLocal: true, isDefinition: true)
!243 = !DIGlobalVariableExpression(var: !244, expr: !DIExpression())
!244 = distinct !DIGlobalVariable(scope: null, file: !127, line: 438, type: !245, isLocal: true, isDefinition: true)
!245 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 88, elements: !246)
!246 = !{!247}
!247 = !DISubrange(count: 11)
!248 = !DIGlobalVariableExpression(var: !249, expr: !DIExpression())
!249 = distinct !DIGlobalVariable(scope: null, file: !127, line: 526, type: !134, isLocal: true, isDefinition: true)
!250 = !DIGlobalVariableExpression(var: !251, expr: !DIExpression())
!251 = distinct !DIGlobalVariable(scope: null, file: !127, line: 609, type: !139, isLocal: true, isDefinition: true)
!252 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression())
!253 = distinct !DIGlobalVariable(scope: null, file: !127, line: 611, type: !152, isLocal: true, isDefinition: true)
!254 = !DIGlobalVariableExpression(var: !255, expr: !DIExpression())
!255 = distinct !DIGlobalVariable(scope: null, file: !127, line: 619, type: !179, isLocal: true, isDefinition: true)
!256 = !DIGlobalVariableExpression(var: !257, expr: !DIExpression())
!257 = distinct !DIGlobalVariable(scope: null, file: !127, line: 630, type: !258, isLocal: true, isDefinition: true)
!258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 200, elements: !259)
!259 = !{!260}
!260 = !DISubrange(count: 25)
!261 = !DIGlobalVariableExpression(var: !262, expr: !DIExpression())
!262 = distinct !DIGlobalVariable(scope: null, file: !127, line: 632, type: !164, isLocal: true, isDefinition: true)
!263 = !DIGlobalVariableExpression(var: !264, expr: !DIExpression())
!264 = distinct !DIGlobalVariable(scope: null, file: !127, line: 672, type: !128, isLocal: true, isDefinition: true)
!265 = !DIGlobalVariableExpression(var: !266, expr: !DIExpression())
!266 = distinct !DIGlobalVariable(scope: null, file: !127, line: 718, type: !164, isLocal: true, isDefinition: true)
!267 = !DIGlobalVariableExpression(var: !268, expr: !DIExpression())
!268 = distinct !DIGlobalVariable(name: "phases", scope: !269, file: !127, line: 731, type: !319, isLocal: true, isDefinition: true)
!269 = distinct !DISubprogram(name: "ultimate_publish_result", scope: !127, file: !127, line: 730, type: !270, scopeLine: 730, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !272, keyInstructions: true)
!270 = !DISubroutineType(types: !271)
!271 = !{null}
!272 = !{!273, !313, !314}
!273 = !DILocalVariable(name: "v", scope: !269, file: !127, line: 732, type: !274)
!274 = !DIDerivedType(tag: DW_TAG_typedef, name: "UltimateResultView", file: !6, line: 37, baseType: !275)
!275 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UltimateResultView", file: !6, line: 32, size: 5312, elements: !276)
!276 = !{!277, !278, !279, !280, !281, !282, !283, !284, !285, !286, !287, !288, !289, !290, !291, !293, !294, !298, !299, !301, !302, !306, !310}
!277 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !275, file: !6, line: 33, baseType: !45, size: 32)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "outcome", scope: !275, file: !6, line: 33, baseType: !45, size: 32, offset: 32)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !275, file: !6, line: 33, baseType: !45, size: 32, offset: 64)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !275, file: !6, line: 33, baseType: !45, size: 32, offset: 96)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !275, file: !6, line: 33, baseType: !45, size: 32, offset: 128)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !275, file: !6, line: 33, baseType: !45, size: 32, offset: 160)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !275, file: !6, line: 33, baseType: !45, size: 32, offset: 192)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "rankVisible", scope: !275, file: !6, line: 33, baseType: !45, size: 32, offset: 224)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "record", scope: !275, file: !6, line: 33, baseType: !45, size: 32, offset: 256)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !275, file: !6, line: 34, baseType: !45, size: 32, offset: 288)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "convert", scope: !275, file: !6, line: 34, baseType: !45, size: 32, offset: 320)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !275, file: !6, line: 34, baseType: !45, size: 32, offset: 352)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "choice", scope: !275, file: !6, line: 34, baseType: !45, size: 32, offset: 384)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "place", scope: !275, file: !6, line: 34, baseType: !45, size: 32, offset: 416)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !275, file: !6, line: 34, baseType: !292, size: 96, offset: 448)
!292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 96, elements: !67)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "foeCount", scope: !275, file: !6, line: 34, baseType: !45, size: 32, offset: 544)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "foes", scope: !275, file: !6, line: 34, baseType: !295, size: 256, offset: 576)
!295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 256, elements: !296)
!296 = !{!297}
!297 = !DISubrange(count: 8)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !275, file: !6, line: 34, baseType: !295, size: 256, offset: 832)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !275, file: !6, line: 35, baseType: !300, size: 128, offset: 1088)
!300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 128, elements: !88)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !275, file: !6, line: 35, baseType: !300, size: 128, offset: 1216)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "title", scope: !275, file: !6, line: 36, baseType: !303, size: 768, offset: 1344)
!303 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 768, elements: !304)
!304 = !{!305}
!305 = !DISubrange(count: 96)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !275, file: !6, line: 36, baseType: !307, size: 896, offset: 2112)
!307 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 896, elements: !308)
!308 = !{!309}
!309 = !DISubrange(count: 112)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !275, file: !6, line: 36, baseType: !311, size: 2304, offset: 3008)
!311 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 2304, elements: !312)
!312 = !{!68, !305}
!313 = !DILocalVariable(name: "i", scope: !269, file: !127, line: 733, type: !44)
!314 = !DILocalVariable(name: "index", scope: !315, file: !127, line: 762, type: !44)
!315 = distinct !DILexicalBlock(scope: !316, file: !127, line: 760, column: 88)
!316 = distinct !DILexicalBlock(scope: !317, file: !127, line: 760, column: 9)
!317 = distinct !DILexicalBlock(scope: !318, file: !127, line: 759, column: 12)
!318 = distinct !DILexicalBlock(scope: !269, file: !127, line: 753, column: 9)
!319 = !DICompositeType(tag: DW_TAG_array_type, baseType: !320, size: 224, elements: !321)
!320 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !45)
!321 = !{!322}
!322 = !DISubrange(count: 7)
!323 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !324, size: 32)
!324 = !DIDerivedType(tag: DW_TAG_typedef, name: "MisResult", file: !33, line: 281, baseType: !325)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MisResult", file: !33, line: 241, size: 16640, elements: !326)
!326 = !{!327, !328, !329, !330, !332, !333, !334, !345, !346, !347, !362, !363, !367, !368, !372, !373, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !394, !395, !396, !434, !435, !436}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !325, file: !33, line: 242, baseType: !78, size: 32)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !325, file: !33, line: 243, baseType: !78, size: 32, offset: 32)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !325, file: !33, line: 244, baseType: !44, size: 32, offset: 64)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !325, file: !33, line: 245, baseType: !331, size: 32, offset: 96)
!331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !325, file: !33, line: 246, baseType: !331, size: 32, offset: 128)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "itemText", scope: !325, file: !33, line: 247, baseType: !331, size: 32, offset: 160)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !325, file: !33, line: 248, baseType: !335, size: 6720, offset: 192)
!335 = !DICompositeType(tag: DW_TAG_array_type, baseType: !336, size: 6720, elements: !343)
!336 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !83, line: 270, baseType: !337)
!337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !83, line: 268, size: 1120, elements: !338)
!338 = !{!339}
!339 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !337, file: !83, line: 269, baseType: !340, size: 1120)
!340 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 1120, elements: !341)
!341 = !{!342}
!342 = !DISubrange(count: 140)
!343 = !{!344}
!344 = !DISubrange(count: 6)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "itemBox", scope: !325, file: !33, line: 249, baseType: !336, size: 1120, offset: 6912)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "price", scope: !325, file: !33, line: 250, baseType: !91, size: 32, offset: 8032)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !325, file: !33, line: 251, baseType: !348, size: 352, offset: 8064)
!348 = !DICompositeType(tag: DW_TAG_array_type, baseType: !349, size: 352, elements: !360)
!349 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !83, line: 27, baseType: !350)
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !83, line: 20, size: 352, elements: !351)
!351 = !{!352, !353, !355, !356, !357, !358}
!352 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !350, file: !83, line: 21, baseType: !80, size: 32)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !350, file: !83, line: 22, baseType: !354, size: 32, offset: 32)
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !331, size: 32)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !350, file: !83, line: 23, baseType: !79, size: 32, offset: 64)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !350, file: !83, line: 24, baseType: !79, size: 32, offset: 96)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !350, file: !83, line: 25, baseType: !79, size: 32, offset: 128)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !350, file: !83, line: 26, baseType: !359, size: 192, offset: 160)
!359 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 192, elements: !343)
!360 = !{!361}
!361 = !DISubrange(count: 1)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !325, file: !33, line: 252, baseType: !331, size: 32, offset: 8416)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !325, file: !33, line: 253, baseType: !364, size: 1504, offset: 8448)
!364 = !DICompositeType(tag: DW_TAG_array_type, baseType: !80, size: 1504, elements: !365)
!365 = !{!366}
!366 = !DISubrange(count: 47)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !325, file: !33, line: 254, baseType: !44, size: 32, offset: 9952)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "unk4E0", scope: !325, file: !33, line: 255, baseType: !369, size: 448, offset: 9984)
!369 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 448, elements: !370)
!370 = !{!371}
!371 = !DISubrange(count: 56)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !325, file: !33, line: 256, baseType: !44, size: 32, offset: 10432)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "unk51C", scope: !325, file: !33, line: 257, baseType: !374, size: 64, offset: 10464)
!374 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 64, elements: !375)
!375 = !{!376}
!376 = !DISubrange(count: 2)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !325, file: !33, line: 258, baseType: !44, size: 32, offset: 10528)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "voiceReq", scope: !325, file: !33, line: 259, baseType: !44, size: 32, offset: 10560)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLast", scope: !325, file: !33, line: 260, baseType: !44, size: 32, offset: 10592)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "voiceSkip", scope: !325, file: !33, line: 261, baseType: !44, size: 32, offset: 10624)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !325, file: !33, line: 262, baseType: !44, size: 32, offset: 10656)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "unk538", scope: !325, file: !33, line: 263, baseType: !44, size: 32, offset: 10688)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !325, file: !33, line: 264, baseType: !44, size: 32, offset: 10720)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !325, file: !33, line: 265, baseType: !44, size: 32, offset: 10752)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !325, file: !33, line: 266, baseType: !44, size: 32, offset: 10784)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !325, file: !33, line: 267, baseType: !44, size: 32, offset: 10816)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "outcome", scope: !325, file: !33, line: 268, baseType: !44, size: 32, offset: 10848)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "complete", scope: !325, file: !33, line: 269, baseType: !44, size: 32, offset: 10880)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "newRecord", scope: !325, file: !33, line: 270, baseType: !44, size: 32, offset: 10912)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !325, file: !33, line: 271, baseType: !44, size: 32, offset: 10944)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !325, file: !33, line: 272, baseType: !44, size: 32, offset: 10976)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "rewardItem", scope: !325, file: !33, line: 273, baseType: !44, size: 32, offset: 11008)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "pageDone", scope: !325, file: !33, line: 274, baseType: !38, size: 8, offset: 11040)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "unk565", scope: !325, file: !33, line: 275, baseType: !66, size: 24, offset: 11048)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "mission", scope: !325, file: !33, line: 276, baseType: !44, size: 32, offset: 11072)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !325, file: !33, line: 277, baseType: !397, size: 5440, offset: 11104)
!397 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbScore", file: !33, line: 156, baseType: !398)
!398 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbScore", file: !33, line: 144, size: 5440, elements: !399)
!399 = !{!400, !401, !402, !403, !404, !412, !416, !418, !419, !420, !433}
!400 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !398, file: !33, line: 145, baseType: !44, size: 32)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "saved", scope: !398, file: !33, line: 146, baseType: !44, size: 32, offset: 32)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "convert", scope: !398, file: !33, line: 147, baseType: !44, size: 32, offset: 64)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !398, file: !33, line: 148, baseType: !44, size: 32, offset: 96)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !398, file: !33, line: 149, baseType: !405, size: 384, offset: 128)
!405 = !DICompositeType(tag: DW_TAG_array_type, baseType: !406, size: 384, elements: !88)
!406 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbScoreLine", file: !33, line: 138, baseType: !407)
!407 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbScoreLine", file: !33, line: 134, size: 96, elements: !408)
!408 = !{!409, !410, !411}
!409 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !407, file: !33, line: 135, baseType: !44, size: 32)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "remain", scope: !407, file: !33, line: 136, baseType: !44, size: 32, offset: 32)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !407, file: !33, line: 137, baseType: !44, size: 32, offset: 64)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !398, file: !33, line: 150, baseType: !413, size: 4608, offset: 512)
!413 = !DICompositeType(tag: DW_TAG_array_type, baseType: !406, size: 4608, elements: !414)
!414 = !{!415}
!415 = !DISubrange(count: 48)
!416 = !DIDerivedType(tag: DW_TAG_member, name: "shown", scope: !398, file: !33, line: 151, baseType: !417, size: 96, offset: 5120)
!417 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 96, elements: !67)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "lineCount", scope: !398, file: !33, line: 152, baseType: !44, size: 32, offset: 5216)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "bonusCount", scope: !398, file: !33, line: 153, baseType: !44, size: 32, offset: 5248)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !398, file: !33, line: 154, baseType: !421, size: 128, offset: 5280)
!421 = !DIDerivedType(tag: DW_TAG_typedef, name: "PClock", file: !33, line: 59, baseType: !422)
!422 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PClock", file: !33, line: 51, size: 128, elements: !423)
!423 = !{!424, !425, !428, !429, !430, !431, !432}
!424 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !422, file: !33, line: 52, baseType: !79, size: 32)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !422, file: !33, line: 53, baseType: !426, size: 16, offset: 32)
!426 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !39, line: 15, baseType: !427)
!427 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !422, file: !33, line: 54, baseType: !426, size: 16, offset: 48)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !422, file: !33, line: 55, baseType: !426, size: 16, offset: 64)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !422, file: !33, line: 56, baseType: !426, size: 16, offset: 80)
!431 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !422, file: !33, line: 57, baseType: !426, size: 16, offset: 96)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !422, file: !33, line: 58, baseType: !426, size: 16, offset: 112)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !398, file: !33, line: 155, baseType: !44, size: 32, offset: 5408)
!434 = !DIDerivedType(tag: DW_TAG_member, name: "counting", scope: !325, file: !33, line: 278, baseType: !44, size: 32, offset: 16544)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !325, file: !33, line: 279, baseType: !44, size: 32, offset: 16576)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "started", scope: !325, file: !33, line: 280, baseType: !44, size: 32, offset: 16608)
!437 = !{i32 7, !"Dwarf Version", i32 4}
!438 = !{i32 2, !"Debug Info Version", i32 3}
!439 = !{i32 1, !"wchar_size", i32 2}
!440 = !{i32 8, !"PIC Level", i32 2}
!441 = !{i32 7, !"uwtable", i32 2}
!442 = !{i32 1, !"MaxTLSAlign", i32 65536}
!443 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!444 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!445 = distinct !DISubprogram(name: "MisResult_MarkCleared", scope: !127, file: !127, line: 33, type: !446, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !449, keyInstructions: true)
!446 = !DISubroutineType(types: !447)
!447 = !{!44, !44, !448}
!448 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!449 = !{!450, !451, !452, !453}
!450 = !DILocalVariable(name: "mission", arg: 1, scope: !445, file: !127, line: 33, type: !44)
!451 = !DILocalVariable(name: "count", arg: 2, scope: !445, file: !127, line: 33, type: !448)
!452 = !DILocalVariable(name: "isNew", scope: !445, file: !127, line: 34, type: !44)
!453 = !DILocalVariable(name: "i", scope: !445, file: !127, line: 35, type: !44)
!454 = !DILocation(line: 0, scope: !445)
!455 = !DILocation(line: 37, column: 12, scope: !445, atomGroup: 2, atomRank: 1)
!456 = !DILocation(line: 38, column: 5, scope: !445, atomGroup: 138, atomRank: 1)
!457 = !DILocation(line: 39, column: 39, scope: !458)
!458 = distinct !DILexicalBlock(scope: !459, file: !127, line: 39, column: 13)
!459 = distinct !DILexicalBlock(scope: !460, file: !127, line: 38, column: 31)
!460 = distinct !DILexicalBlock(scope: !445, file: !127, line: 38, column: 5)
!461 = !DILocation(line: 39, column: 54, scope: !458)
!462 = !DILocation(line: 39, column: 13, scope: !458)
!463 = !DILocation(line: 39, column: 65, scope: !458)
!464 = !DILocation(line: 39, column: 73, scope: !458, atomGroup: 6, atomRank: 2)
!465 = !DILocation(line: 39, column: 73, scope: !458, atomGroup: 6, atomRank: 1)
!466 = !DILocation(line: 41, column: 28, scope: !467, atomGroup: 8, atomRank: 2)
!467 = distinct !DILexicalBlock(scope: !458, file: !127, line: 41, column: 20)
!468 = !DILocation(line: 41, column: 28, scope: !467, atomGroup: 8, atomRank: 1)
!469 = !DILocation(line: 43, column: 73, scope: !470, atomGroup: 10, atomRank: 1)
!470 = distinct !DILexicalBlock(scope: !467, file: !127, line: 41, column: 34)
!471 = !DILocation(line: 44, column: 21, scope: !470)
!472 = !DILocation(line: 45, column: 9, scope: !470)
!473 = !DILocation(line: 0, scope: !458)
!474 = !DILocation(line: 38, column: 27, scope: !460, atomGroup: 12, atomRank: 2)
!475 = !DILocation(line: 38, column: 19, scope: !460, atomGroup: 4, atomRank: 1)
!476 = !DILocation(line: 38, column: 5, scope: !445, atomGroup: 5, atomRank: 1)
!477 = distinct !{!477, !478, !479}
!478 = !DILocation(line: 38, column: 5, scope: !445)
!479 = !DILocation(line: 46, column: 5, scope: !445)
!480 = !DILocation(line: 47, column: 16, scope: !481, atomGroup: 14, atomRank: 2)
!481 = distinct !DILexicalBlock(scope: !445, file: !127, line: 47, column: 9)
!482 = !DILocation(line: 47, column: 23, scope: !481, atomGroup: 14, atomRank: 1)
!483 = !DILocation(line: 48, column: 35, scope: !484)
!484 = distinct !DILexicalBlock(scope: !481, file: !127, line: 47, column: 33)
!485 = !DILocation(line: 48, column: 47, scope: !484)
!486 = !DILocation(line: 48, column: 55, scope: !484)
!487 = !DILocation(line: 48, column: 55, scope: !484, atomGroup: 16, atomRank: 2)
!488 = !DILocation(line: 48, column: 55, scope: !484, atomGroup: 16, atomRank: 1)
!489 = !DILocation(line: 49, column: 5, scope: !484)
!490 = !DILocation(line: 50, column: 5, scope: !445, atomGroup: 18, atomRank: 1)
!491 = distinct !DISubprogram(name: "MisResult_ClipScissorOn", scope: !127, file: !127, line: 54, type: !270, scopeLine: 54, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!492 = !DILocation(line: 55, column: 5, scope: !491)
!493 = !DILocation(line: 56, column: 1, scope: !491, atomGroup: 1, atomRank: 1)
!494 = !DISubprogram(name: "Sprite_SetScissor", scope: !33, file: !33, line: 23, type: !495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!495 = !DISubroutineType(types: !496)
!496 = !{null, !44, !44, !44, !44}
!497 = distinct !DISubprogram(name: "MisResult_ClipScissorOff", scope: !127, file: !127, line: 58, type: !270, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!498 = !DILocation(line: 59, column: 5, scope: !497)
!499 = !DILocation(line: 60, column: 1, scope: !497, atomGroup: 1, atomRank: 1)
!500 = distinct !DISubprogram(name: "MisResult_Init", scope: !127, file: !127, line: 63, type: !501, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !503, keyInstructions: true)
!501 = !DISubroutineType(types: !502)
!502 = !{null, !44}
!503 = !{!504, !505, !506, !507}
!504 = !DILocalVariable(name: "section", arg: 1, scope: !500, file: !127, line: 63, type: !44)
!505 = !DILocalVariable(name: "res", scope: !500, file: !127, line: 64, type: !81)
!506 = !DILocalVariable(name: "i", scope: !500, file: !127, line: 65, type: !44)
!507 = !DILocalVariable(name: "total", scope: !500, file: !127, line: 66, type: !44)
!508 = distinct !DIAssignID()
!509 = !DILocation(line: 0, scope: !500)
!510 = !DILocation(line: 64, column: 5, scope: !500)
!511 = distinct !DIAssignID()
!512 = !DILocation(line: 68, column: 18, scope: !500, atomGroup: 2, atomRank: 3)
!513 = !DILocation(line: 68, column: 18, scope: !500, atomGroup: 2, atomRank: 2)
!514 = !DILocation(line: 68, column: 16, scope: !500, atomGroup: 2, atomRank: 1)
!515 = !DILocation(line: 69, column: 5, scope: !500)
!516 = !DILocation(line: 70, column: 71, scope: !500)
!517 = !DILocation(line: 70, column: 86, scope: !500)
!518 = !DILocation(line: 70, column: 138, scope: !500)
!519 = !DILocation(line: 70, column: 82, scope: !500, atomGroup: 3, atomRank: 2)
!520 = !DILocation(line: 70, column: 5, scope: !500)
!521 = !DILocation(line: 70, column: 22, scope: !500, atomGroup: 3, atomRank: 1)
!522 = !DILocation(line: 71, column: 37, scope: !500)
!523 = !DILocation(line: 71, column: 49, scope: !500)
!524 = !DILocation(line: 71, column: 23, scope: !500, atomGroup: 4, atomRank: 3)
!525 = !DILocation(line: 71, column: 23, scope: !500, atomGroup: 4, atomRank: 2)
!526 = !DILocation(line: 71, column: 5, scope: !500)
!527 = !DILocation(line: 71, column: 17, scope: !500)
!528 = !DILocation(line: 71, column: 21, scope: !500, atomGroup: 4, atomRank: 1)
!529 = !DILocation(line: 72, column: 62, scope: !500)
!530 = !DILocation(line: 72, column: 74, scope: !500)
!531 = !DILocation(line: 72, column: 83, scope: !500)
!532 = !DILocation(line: 72, column: 135, scope: !500)
!533 = !DILocation(line: 72, column: 79, scope: !500, atomGroup: 5, atomRank: 2)
!534 = !DILocation(line: 72, column: 9, scope: !500, atomGroup: 5, atomRank: 1)
!535 = distinct !DIAssignID()
!536 = !DILocation(line: 72, column: 169, scope: !500)
!537 = !DILocation(line: 72, column: 143, scope: !500)
!538 = !DILocation(line: 73, column: 22, scope: !500, atomGroup: 6, atomRank: 2)
!539 = !DILocation(line: 73, column: 5, scope: !500)
!540 = !DILocation(line: 73, column: 17, scope: !500)
!541 = !DILocation(line: 73, column: 20, scope: !500, atomGroup: 6, atomRank: 1)
!542 = !DILocation(line: 74, column: 62, scope: !500)
!543 = !DILocation(line: 74, column: 74, scope: !500)
!544 = !DILocation(line: 74, column: 83, scope: !500)
!545 = !DILocation(line: 74, column: 135, scope: !500)
!546 = !DILocation(line: 74, column: 79, scope: !500, atomGroup: 7, atomRank: 2)
!547 = !DILocation(line: 74, column: 9, scope: !500, atomGroup: 7, atomRank: 1)
!548 = distinct !DIAssignID()
!549 = !DILocation(line: 74, column: 169, scope: !500)
!550 = !DILocation(line: 74, column: 143, scope: !500)
!551 = !DILocation(line: 75, column: 29, scope: !500)
!552 = !DILocation(line: 75, column: 35, scope: !500)
!553 = !DILocation(line: 75, column: 5, scope: !500)
!554 = !DILocation(line: 75, column: 25, scope: !500, atomGroup: 8, atomRank: 1)
!555 = !DILocation(line: 76, column: 29, scope: !500)
!556 = !DILocation(line: 76, column: 35, scope: !500)
!557 = !DILocation(line: 76, column: 39, scope: !500, atomGroup: 9, atomRank: 2)
!558 = !DILocation(line: 76, column: 5, scope: !500)
!559 = !DILocation(line: 76, column: 25, scope: !500, atomGroup: 9, atomRank: 1)
!560 = !DILocation(line: 77, column: 29, scope: !500)
!561 = !DILocation(line: 77, column: 35, scope: !500)
!562 = !DILocation(line: 77, column: 39, scope: !500, atomGroup: 10, atomRank: 2)
!563 = !DILocation(line: 77, column: 5, scope: !500)
!564 = !DILocation(line: 77, column: 25, scope: !500, atomGroup: 10, atomRank: 1)
!565 = !DILocation(line: 78, column: 62, scope: !500)
!566 = !DILocation(line: 78, column: 74, scope: !500)
!567 = !DILocation(line: 78, column: 83, scope: !500)
!568 = !DILocation(line: 78, column: 135, scope: !500)
!569 = !DILocation(line: 78, column: 79, scope: !500, atomGroup: 11, atomRank: 2)
!570 = !DILocation(line: 78, column: 9, scope: !500, atomGroup: 11, atomRank: 1)
!571 = distinct !DIAssignID()
!572 = !DILocation(line: 78, column: 169, scope: !500)
!573 = !DILocation(line: 78, column: 143, scope: !500)
!574 = !DILocation(line: 79, column: 28, scope: !500)
!575 = !DILocation(line: 79, column: 34, scope: !500)
!576 = !DILocation(line: 79, column: 5, scope: !500)
!577 = !DILocation(line: 79, column: 17, scope: !500)
!578 = !DILocation(line: 79, column: 24, scope: !500, atomGroup: 12, atomRank: 1)
!579 = !DILocation(line: 80, column: 28, scope: !500)
!580 = !DILocation(line: 80, column: 34, scope: !500)
!581 = !DILocation(line: 80, column: 38, scope: !500, atomGroup: 13, atomRank: 2)
!582 = !DILocation(line: 80, column: 5, scope: !500)
!583 = !DILocation(line: 80, column: 24, scope: !500, atomGroup: 13, atomRank: 1)
!584 = !DILocation(line: 81, column: 29, scope: !500)
!585 = !DILocation(line: 81, column: 35, scope: !500)
!586 = !DILocation(line: 81, column: 39, scope: !500, atomGroup: 14, atomRank: 2)
!587 = !DILocation(line: 81, column: 5, scope: !500)
!588 = !DILocation(line: 81, column: 25, scope: !500, atomGroup: 14, atomRank: 1)
!589 = !DILocation(line: 82, column: 29, scope: !500)
!590 = !DILocation(line: 82, column: 35, scope: !500)
!591 = !DILocation(line: 82, column: 39, scope: !500, atomGroup: 15, atomRank: 2)
!592 = !DILocation(line: 82, column: 5, scope: !500)
!593 = !DILocation(line: 82, column: 25, scope: !500, atomGroup: 15, atomRank: 1)
!594 = !DILocation(line: 83, column: 29, scope: !500)
!595 = !DILocation(line: 83, column: 35, scope: !500)
!596 = !DILocation(line: 83, column: 39, scope: !500, atomGroup: 16, atomRank: 2)
!597 = !DILocation(line: 83, column: 5, scope: !500)
!598 = !DILocation(line: 83, column: 25, scope: !500, atomGroup: 16, atomRank: 1)
!599 = !DILocation(line: 84, column: 29, scope: !500)
!600 = !DILocation(line: 84, column: 35, scope: !500)
!601 = !DILocation(line: 84, column: 39, scope: !500, atomGroup: 17, atomRank: 2)
!602 = !DILocation(line: 84, column: 5, scope: !500)
!603 = !DILocation(line: 84, column: 25, scope: !500, atomGroup: 17, atomRank: 1)
!604 = !DILocation(line: 85, column: 28, scope: !500)
!605 = !DILocation(line: 85, column: 34, scope: !500)
!606 = !DILocation(line: 85, column: 38, scope: !500, atomGroup: 18, atomRank: 2)
!607 = !DILocation(line: 85, column: 5, scope: !500)
!608 = !DILocation(line: 85, column: 24, scope: !500, atomGroup: 18, atomRank: 1)
!609 = !DILocation(line: 86, column: 29, scope: !500)
!610 = !DILocation(line: 86, column: 35, scope: !500)
!611 = !DILocation(line: 86, column: 39, scope: !500, atomGroup: 19, atomRank: 2)
!612 = !DILocation(line: 86, column: 5, scope: !500)
!613 = !DILocation(line: 86, column: 25, scope: !500, atomGroup: 19, atomRank: 1)
!614 = !DILocation(line: 87, column: 29, scope: !500)
!615 = !DILocation(line: 87, column: 35, scope: !500)
!616 = !DILocation(line: 87, column: 39, scope: !500, atomGroup: 20, atomRank: 2)
!617 = !DILocation(line: 87, column: 5, scope: !500)
!618 = !DILocation(line: 87, column: 25, scope: !500, atomGroup: 20, atomRank: 1)
!619 = !DILocation(line: 88, column: 29, scope: !500)
!620 = !DILocation(line: 88, column: 35, scope: !500)
!621 = !DILocation(line: 88, column: 39, scope: !500, atomGroup: 21, atomRank: 2)
!622 = !DILocation(line: 88, column: 5, scope: !500)
!623 = !DILocation(line: 88, column: 25, scope: !500, atomGroup: 21, atomRank: 1)
!624 = !DILocation(line: 89, column: 29, scope: !500)
!625 = !DILocation(line: 89, column: 35, scope: !500)
!626 = !DILocation(line: 89, column: 39, scope: !500, atomGroup: 22, atomRank: 2)
!627 = !DILocation(line: 89, column: 5, scope: !500)
!628 = !DILocation(line: 89, column: 25, scope: !500, atomGroup: 22, atomRank: 1)
!629 = !DILocation(line: 90, column: 29, scope: !500)
!630 = !DILocation(line: 90, column: 35, scope: !500)
!631 = !DILocation(line: 90, column: 39, scope: !500, atomGroup: 23, atomRank: 2)
!632 = !DILocation(line: 90, column: 5, scope: !500)
!633 = !DILocation(line: 90, column: 25, scope: !500, atomGroup: 23, atomRank: 1)
!634 = !DILocation(line: 91, column: 29, scope: !500)
!635 = !DILocation(line: 91, column: 35, scope: !500)
!636 = !DILocation(line: 91, column: 39, scope: !500, atomGroup: 24, atomRank: 2)
!637 = !DILocation(line: 91, column: 5, scope: !500)
!638 = !DILocation(line: 91, column: 25, scope: !500, atomGroup: 24, atomRank: 1)
!639 = !DILocation(line: 92, column: 29, scope: !500)
!640 = !DILocation(line: 92, column: 35, scope: !500)
!641 = !DILocation(line: 92, column: 39, scope: !500, atomGroup: 25, atomRank: 2)
!642 = !DILocation(line: 92, column: 5, scope: !500)
!643 = !DILocation(line: 92, column: 25, scope: !500, atomGroup: 25, atomRank: 1)
!644 = !DILocation(line: 93, column: 29, scope: !500)
!645 = !DILocation(line: 93, column: 35, scope: !500)
!646 = !DILocation(line: 93, column: 39, scope: !500, atomGroup: 26, atomRank: 2)
!647 = !DILocation(line: 93, column: 5, scope: !500)
!648 = !DILocation(line: 93, column: 25, scope: !500, atomGroup: 26, atomRank: 1)
!649 = !DILocation(line: 94, column: 29, scope: !500)
!650 = !DILocation(line: 94, column: 35, scope: !500)
!651 = !DILocation(line: 94, column: 39, scope: !500, atomGroup: 27, atomRank: 2)
!652 = !DILocation(line: 94, column: 5, scope: !500)
!653 = !DILocation(line: 94, column: 25, scope: !500, atomGroup: 27, atomRank: 1)
!654 = !DILocation(line: 95, column: 29, scope: !500)
!655 = !DILocation(line: 95, column: 35, scope: !500)
!656 = !DILocation(line: 95, column: 39, scope: !500, atomGroup: 28, atomRank: 2)
!657 = !DILocation(line: 95, column: 5, scope: !500)
!658 = !DILocation(line: 95, column: 25, scope: !500, atomGroup: 28, atomRank: 1)
!659 = !DILocation(line: 96, column: 29, scope: !500)
!660 = !DILocation(line: 96, column: 35, scope: !500)
!661 = !DILocation(line: 96, column: 39, scope: !500, atomGroup: 29, atomRank: 2)
!662 = !DILocation(line: 96, column: 5, scope: !500)
!663 = !DILocation(line: 96, column: 25, scope: !500, atomGroup: 29, atomRank: 1)
!664 = !DILocation(line: 97, column: 29, scope: !500)
!665 = !DILocation(line: 97, column: 35, scope: !500)
!666 = !DILocation(line: 97, column: 39, scope: !500, atomGroup: 30, atomRank: 2)
!667 = !DILocation(line: 97, column: 5, scope: !500)
!668 = !DILocation(line: 97, column: 25, scope: !500, atomGroup: 30, atomRank: 1)
!669 = !DILocation(line: 98, column: 29, scope: !500)
!670 = !DILocation(line: 98, column: 35, scope: !500)
!671 = !DILocation(line: 98, column: 39, scope: !500, atomGroup: 31, atomRank: 2)
!672 = !DILocation(line: 98, column: 5, scope: !500)
!673 = !DILocation(line: 98, column: 25, scope: !500, atomGroup: 31, atomRank: 1)
!674 = !DILocation(line: 99, column: 29, scope: !500)
!675 = !DILocation(line: 99, column: 35, scope: !500)
!676 = !DILocation(line: 99, column: 39, scope: !500, atomGroup: 32, atomRank: 2)
!677 = !DILocation(line: 99, column: 5, scope: !500)
!678 = !DILocation(line: 99, column: 25, scope: !500, atomGroup: 32, atomRank: 1)
!679 = !DILocation(line: 100, column: 28, scope: !500)
!680 = !DILocation(line: 100, column: 34, scope: !500)
!681 = !DILocation(line: 100, column: 38, scope: !500, atomGroup: 33, atomRank: 2)
!682 = !DILocation(line: 100, column: 5, scope: !500)
!683 = !DILocation(line: 100, column: 24, scope: !500, atomGroup: 33, atomRank: 1)
!684 = !DILocation(line: 101, column: 28, scope: !500)
!685 = !DILocation(line: 101, column: 34, scope: !500)
!686 = !DILocation(line: 101, column: 38, scope: !500, atomGroup: 34, atomRank: 2)
!687 = !DILocation(line: 101, column: 5, scope: !500)
!688 = !DILocation(line: 101, column: 24, scope: !500, atomGroup: 34, atomRank: 1)
!689 = !DILocation(line: 102, column: 29, scope: !500)
!690 = !DILocation(line: 102, column: 35, scope: !500)
!691 = !DILocation(line: 102, column: 39, scope: !500, atomGroup: 35, atomRank: 2)
!692 = !DILocation(line: 102, column: 5, scope: !500)
!693 = !DILocation(line: 102, column: 25, scope: !500, atomGroup: 35, atomRank: 1)
!694 = !DILocation(line: 103, column: 29, scope: !500)
!695 = !DILocation(line: 103, column: 35, scope: !500)
!696 = !DILocation(line: 103, column: 39, scope: !500, atomGroup: 36, atomRank: 2)
!697 = !DILocation(line: 103, column: 5, scope: !500)
!698 = !DILocation(line: 103, column: 25, scope: !500, atomGroup: 36, atomRank: 1)
!699 = !DILocation(line: 104, column: 28, scope: !500)
!700 = !DILocation(line: 104, column: 34, scope: !500)
!701 = !DILocation(line: 104, column: 38, scope: !500, atomGroup: 37, atomRank: 2)
!702 = !DILocation(line: 104, column: 5, scope: !500)
!703 = !DILocation(line: 104, column: 24, scope: !500, atomGroup: 37, atomRank: 1)
!704 = !DILocation(line: 105, column: 28, scope: !500)
!705 = !DILocation(line: 105, column: 34, scope: !500)
!706 = !DILocation(line: 105, column: 38, scope: !500, atomGroup: 38, atomRank: 2)
!707 = !DILocation(line: 105, column: 5, scope: !500)
!708 = !DILocation(line: 105, column: 24, scope: !500, atomGroup: 38, atomRank: 1)
!709 = !DILocation(line: 106, column: 29, scope: !500)
!710 = !DILocation(line: 106, column: 35, scope: !500)
!711 = !DILocation(line: 106, column: 39, scope: !500, atomGroup: 39, atomRank: 2)
!712 = !DILocation(line: 106, column: 5, scope: !500)
!713 = !DILocation(line: 106, column: 25, scope: !500, atomGroup: 39, atomRank: 1)
!714 = !DILocation(line: 107, column: 29, scope: !500)
!715 = !DILocation(line: 107, column: 35, scope: !500)
!716 = !DILocation(line: 107, column: 39, scope: !500, atomGroup: 40, atomRank: 2)
!717 = !DILocation(line: 107, column: 5, scope: !500)
!718 = !DILocation(line: 107, column: 25, scope: !500, atomGroup: 40, atomRank: 1)
!719 = !DILocation(line: 108, column: 29, scope: !500)
!720 = !DILocation(line: 108, column: 35, scope: !500)
!721 = !DILocation(line: 108, column: 39, scope: !500, atomGroup: 41, atomRank: 2)
!722 = !DILocation(line: 108, column: 5, scope: !500)
!723 = !DILocation(line: 108, column: 25, scope: !500, atomGroup: 41, atomRank: 1)
!724 = !DILocation(line: 109, column: 28, scope: !500)
!725 = !DILocation(line: 109, column: 34, scope: !500)
!726 = !DILocation(line: 109, column: 38, scope: !500, atomGroup: 42, atomRank: 2)
!727 = !DILocation(line: 109, column: 5, scope: !500)
!728 = !DILocation(line: 109, column: 24, scope: !500, atomGroup: 42, atomRank: 1)
!729 = !DILocation(line: 110, column: 28, scope: !500)
!730 = !DILocation(line: 110, column: 34, scope: !500)
!731 = !DILocation(line: 110, column: 38, scope: !500, atomGroup: 43, atomRank: 2)
!732 = !DILocation(line: 110, column: 5, scope: !500)
!733 = !DILocation(line: 110, column: 24, scope: !500, atomGroup: 43, atomRank: 1)
!734 = !DILocation(line: 111, column: 28, scope: !500)
!735 = !DILocation(line: 111, column: 34, scope: !500)
!736 = !DILocation(line: 111, column: 38, scope: !500, atomGroup: 44, atomRank: 2)
!737 = !DILocation(line: 111, column: 5, scope: !500)
!738 = !DILocation(line: 111, column: 24, scope: !500, atomGroup: 44, atomRank: 1)
!739 = !DILocation(line: 112, column: 29, scope: !500)
!740 = !DILocation(line: 112, column: 35, scope: !500)
!741 = !DILocation(line: 112, column: 39, scope: !500, atomGroup: 45, atomRank: 2)
!742 = !DILocation(line: 112, column: 5, scope: !500)
!743 = !DILocation(line: 112, column: 25, scope: !500, atomGroup: 45, atomRank: 1)
!744 = !DILocation(line: 113, column: 29, scope: !500)
!745 = !DILocation(line: 113, column: 35, scope: !500)
!746 = !DILocation(line: 113, column: 39, scope: !500, atomGroup: 46, atomRank: 2)
!747 = !DILocation(line: 113, column: 5, scope: !500)
!748 = !DILocation(line: 113, column: 25, scope: !500, atomGroup: 46, atomRank: 1)
!749 = !DILocation(line: 114, column: 29, scope: !500)
!750 = !DILocation(line: 114, column: 35, scope: !500)
!751 = !DILocation(line: 114, column: 39, scope: !500, atomGroup: 47, atomRank: 2)
!752 = !DILocation(line: 114, column: 5, scope: !500)
!753 = !DILocation(line: 114, column: 25, scope: !500, atomGroup: 47, atomRank: 1)
!754 = !DILocation(line: 115, column: 29, scope: !500)
!755 = !DILocation(line: 115, column: 35, scope: !500)
!756 = !DILocation(line: 115, column: 39, scope: !500, atomGroup: 48, atomRank: 2)
!757 = !DILocation(line: 115, column: 5, scope: !500)
!758 = !DILocation(line: 115, column: 25, scope: !500, atomGroup: 48, atomRank: 1)
!759 = !DILocation(line: 116, column: 29, scope: !500)
!760 = !DILocation(line: 116, column: 35, scope: !500)
!761 = !DILocation(line: 116, column: 39, scope: !500, atomGroup: 49, atomRank: 2)
!762 = !DILocation(line: 116, column: 5, scope: !500)
!763 = !DILocation(line: 116, column: 25, scope: !500, atomGroup: 49, atomRank: 1)
!764 = !DILocation(line: 117, column: 29, scope: !500)
!765 = !DILocation(line: 117, column: 35, scope: !500)
!766 = !DILocation(line: 117, column: 39, scope: !500, atomGroup: 50, atomRank: 2)
!767 = !DILocation(line: 117, column: 5, scope: !500)
!768 = !DILocation(line: 117, column: 25, scope: !500, atomGroup: 50, atomRank: 1)
!769 = !DILocation(line: 118, column: 5, scope: !500)
!770 = !DILocation(line: 118, column: 25, scope: !500, atomGroup: 51, atomRank: 1)
!771 = !DILocation(line: 119, column: 5, scope: !500)
!772 = !DILocation(line: 119, column: 25, scope: !500, atomGroup: 52, atomRank: 1)
!773 = !DILocation(line: 120, column: 5, scope: !500)
!774 = !DILocation(line: 120, column: 25, scope: !500, atomGroup: 53, atomRank: 1)
!775 = !DILocation(line: 121, column: 5, scope: !500)
!776 = !DILocation(line: 121, column: 25, scope: !500, atomGroup: 54, atomRank: 1)
!777 = !DILocation(line: 122, column: 5, scope: !500)
!778 = !DILocation(line: 122, column: 25, scope: !500, atomGroup: 55, atomRank: 1)
!779 = !DILocation(line: 123, column: 19, scope: !500)
!780 = !DILocation(line: 123, column: 31, scope: !500)
!781 = !DILocation(line: 123, column: 18, scope: !500)
!782 = !DILocation(line: 123, column: 77, scope: !500)
!783 = !DILocation(line: 123, column: 86, scope: !500)
!784 = !DILocation(line: 123, column: 138, scope: !500)
!785 = !DILocation(line: 123, column: 82, scope: !500)
!786 = !DILocation(line: 123, column: 41, scope: !500)
!787 = !DILocation(line: 123, column: 158, scope: !500)
!788 = !DILocation(line: 123, column: 146, scope: !500)
!789 = !DILocation(line: 123, column: 5, scope: !500)
!790 = !DILocation(line: 124, column: 17, scope: !500)
!791 = !DILocation(line: 124, column: 29, scope: !500)
!792 = !DILocation(line: 124, column: 16, scope: !500)
!793 = !DILocation(line: 124, column: 5, scope: !500)
!794 = !DILocation(line: 125, column: 25, scope: !500)
!795 = !DILocation(line: 125, column: 37, scope: !500, atomGroup: 56, atomRank: 2)
!796 = !DILocation(line: 125, column: 5, scope: !500)
!797 = !DILocation(line: 125, column: 17, scope: !500)
!798 = !DILocation(line: 125, column: 23, scope: !500, atomGroup: 56, atomRank: 1)
!799 = !DILocation(line: 126, column: 62, scope: !500)
!800 = !DILocation(line: 126, column: 74, scope: !500)
!801 = !DILocation(line: 126, column: 83, scope: !500)
!802 = !DILocation(line: 126, column: 135, scope: !500)
!803 = !DILocation(line: 126, column: 79, scope: !500, atomGroup: 57, atomRank: 2)
!804 = !DILocation(line: 126, column: 9, scope: !500, atomGroup: 57, atomRank: 1)
!805 = distinct !DIAssignID()
!806 = !DILocation(line: 126, column: 169, scope: !500)
!807 = !DILocation(line: 126, column: 143, scope: !500)
!808 = !DILocation(line: 127, column: 42, scope: !500)
!809 = !DILocation(line: 127, column: 54, scope: !500)
!810 = !DILocation(line: 127, column: 63, scope: !500)
!811 = !DILocation(line: 127, column: 115, scope: !500)
!812 = !DILocation(line: 127, column: 59, scope: !500)
!813 = !DILocation(line: 127, column: 18, scope: !500)
!814 = !DILocation(line: 127, column: 123, scope: !500)
!815 = !DILocation(line: 127, column: 5, scope: !500)
!816 = !DILocation(line: 128, column: 5, scope: !500)
!817 = !DILocation(line: 129, column: 5, scope: !500)
!818 = !DILocation(line: 130, column: 48, scope: !500)
!819 = !DILocation(line: 130, column: 60, scope: !500)
!820 = !DILocation(line: 130, column: 69, scope: !500)
!821 = !DILocation(line: 130, column: 122, scope: !500)
!822 = !DILocation(line: 130, column: 65, scope: !500, atomGroup: 58, atomRank: 2)
!823 = !DILocation(line: 130, column: 17, scope: !500)
!824 = !DILocation(line: 130, column: 22, scope: !500, atomGroup: 58, atomRank: 1)
!825 = !DILocation(line: 131, column: 53, scope: !500)
!826 = !DILocation(line: 131, column: 65, scope: !500)
!827 = !DILocation(line: 131, column: 74, scope: !500)
!828 = !DILocation(line: 131, column: 127, scope: !500)
!829 = !DILocation(line: 131, column: 70, scope: !500, atomGroup: 59, atomRank: 2)
!830 = !DILocation(line: 131, column: 17, scope: !500)
!831 = !DILocation(line: 131, column: 27, scope: !500, atomGroup: 59, atomRank: 1)
!832 = !DILocation(line: 132, column: 52, scope: !500)
!833 = !DILocation(line: 132, column: 64, scope: !500)
!834 = !DILocation(line: 132, column: 73, scope: !500)
!835 = !DILocation(line: 132, column: 126, scope: !500)
!836 = !DILocation(line: 132, column: 69, scope: !500, atomGroup: 60, atomRank: 2)
!837 = !DILocation(line: 132, column: 17, scope: !500)
!838 = !DILocation(line: 132, column: 26, scope: !500, atomGroup: 60, atomRank: 1)
!839 = !DILocation(line: 134, column: 23, scope: !840)
!840 = distinct !DILexicalBlock(scope: !841, file: !127, line: 133, column: 29)
!841 = distinct !DILexicalBlock(scope: !500, file: !127, line: 133, column: 5)
!842 = !DILocation(line: 134, column: 35, scope: !840)
!843 = !DILocation(line: 134, column: 22, scope: !840)
!844 = !DILocation(line: 134, column: 55, scope: !840)
!845 = !DILocation(line: 134, column: 43, scope: !840)
!846 = !DILocation(line: 134, column: 9, scope: !840)
!847 = !DILocation(line: 0, scope: !848)
!848 = distinct !DILexicalBlock(scope: !840, file: !127, line: 135, column: 13)
!849 = !DILocation(line: 141, column: 19, scope: !500)
!850 = !DILocation(line: 141, column: 31, scope: !500)
!851 = !DILocation(line: 141, column: 18, scope: !500)
!852 = !DILocation(line: 141, column: 52, scope: !500)
!853 = !DILocation(line: 141, column: 40, scope: !500)
!854 = !DILocation(line: 141, column: 5, scope: !500)
!855 = !DILocation(line: 142, column: 23, scope: !500)
!856 = !DILocation(line: 142, column: 35, scope: !500)
!857 = !DILocation(line: 142, column: 22, scope: !500)
!858 = !DILocation(line: 142, column: 5, scope: !500)
!859 = !DILocation(line: 143, column: 29, scope: !500)
!860 = !DILocation(line: 143, column: 41, scope: !500)
!861 = !DILocation(line: 143, column: 28, scope: !500)
!862 = !DILocation(line: 143, column: 5, scope: !500)
!863 = !DILocation(line: 144, column: 26, scope: !500)
!864 = !DILocation(line: 144, column: 25, scope: !500)
!865 = !DILocation(line: 144, column: 5, scope: !500)
!866 = !DILocation(line: 145, column: 29, scope: !500)
!867 = !DILocation(line: 145, column: 28, scope: !500)
!868 = !DILocation(line: 145, column: 5, scope: !500)
!869 = !DILocation(line: 146, column: 81, scope: !500)
!870 = !DILocation(line: 146, column: 93, scope: !500)
!871 = !DILocation(line: 146, column: 102, scope: !500)
!872 = !DILocation(line: 146, column: 155, scope: !500)
!873 = !DILocation(line: 146, column: 98, scope: !500, atomGroup: 68, atomRank: 2)
!874 = !DILocation(line: 146, column: 17, scope: !500)
!875 = !DILocation(line: 146, column: 23, scope: !500, atomGroup: 68, atomRank: 1)
!876 = !DILocation(line: 147, column: 5, scope: !500)
!877 = !DILocation(line: 147, column: 17, scope: !500)
!878 = !DILocation(line: 147, column: 27, scope: !500, atomGroup: 69, atomRank: 1)
!879 = !DILocation(line: 148, column: 5, scope: !500)
!880 = !DILocation(line: 148, column: 17, scope: !500)
!881 = !DILocation(line: 148, column: 22, scope: !500, atomGroup: 70, atomRank: 1)
!882 = !DILocation(line: 149, column: 5, scope: !500)
!883 = !DILocation(line: 149, column: 17, scope: !500)
!884 = !DILocation(line: 149, column: 23, scope: !500, atomGroup: 71, atomRank: 1)
!885 = !DILocation(line: 150, column: 5, scope: !500)
!886 = !DILocation(line: 150, column: 17, scope: !500)
!887 = !DILocation(line: 150, column: 26, scope: !500, atomGroup: 72, atomRank: 1)
!888 = !DILocation(line: 151, column: 5, scope: !500)
!889 = !DILocation(line: 151, column: 17, scope: !500)
!890 = !DILocation(line: 151, column: 26, scope: !500, atomGroup: 73, atomRank: 1)
!891 = !DILocation(line: 152, column: 5, scope: !500)
!892 = !DILocation(line: 152, column: 17, scope: !500)
!893 = !DILocation(line: 152, column: 22, scope: !500, atomGroup: 74, atomRank: 1)
!894 = !DILocation(line: 153, column: 5, scope: !500)
!895 = !DILocation(line: 153, column: 17, scope: !500)
!896 = !DILocation(line: 153, column: 27, scope: !500, atomGroup: 75, atomRank: 1)
!897 = !DILocation(line: 154, column: 5, scope: !500)
!898 = !DILocation(line: 154, column: 17, scope: !500)
!899 = !DILocation(line: 154, column: 24, scope: !500, atomGroup: 76, atomRank: 1)
!900 = !DILocation(line: 155, column: 57, scope: !500)
!901 = !DILocation(line: 155, column: 69, scope: !500)
!902 = !DILocation(line: 155, column: 77, scope: !500)
!903 = !DILocation(line: 155, column: 125, scope: !500)
!904 = !DILocation(line: 155, column: 81, scope: !500, atomGroup: 77, atomRank: 2)
!905 = !DILocation(line: 155, column: 5, scope: !500)
!906 = !DILocation(line: 155, column: 17, scope: !500)
!907 = !DILocation(line: 155, column: 25, scope: !500, atomGroup: 77, atomRank: 1)
!908 = !DILocation(line: 156, column: 44, scope: !500)
!909 = !DILocation(line: 156, column: 56, scope: !500)
!910 = !DILocation(line: 156, column: 43, scope: !500)
!911 = !DILocation(line: 156, column: 76, scope: !500)
!912 = !DILocation(line: 156, column: 63, scope: !500)
!913 = !DILocation(line: 156, column: 27, scope: !500, atomGroup: 78, atomRank: 2)
!914 = !DILocation(line: 156, column: 5, scope: !500)
!915 = !DILocation(line: 156, column: 17, scope: !500)
!916 = !DILocation(line: 156, column: 25, scope: !500, atomGroup: 78, atomRank: 1)
!917 = !DILocation(line: 157, column: 24, scope: !500)
!918 = !DILocation(line: 157, column: 36, scope: !500)
!919 = !DILocation(line: 157, column: 56, scope: !500)
!920 = !DILocation(line: 157, column: 43, scope: !500)
!921 = !DILocation(line: 157, column: 5, scope: !500)
!922 = !DILocation(line: 158, column: 34, scope: !500)
!923 = !DILocation(line: 158, column: 46, scope: !500)
!924 = !DILocation(line: 158, column: 33, scope: !500)
!925 = !DILocation(line: 158, column: 13, scope: !500, atomGroup: 79, atomRank: 2)
!926 = !DILocation(line: 159, column: 9, scope: !927)
!927 = distinct !DILexicalBlock(scope: !500, file: !127, line: 159, column: 9)
!928 = !DILocation(line: 159, column: 21, scope: !927)
!929 = !DILocation(line: 159, column: 29, scope: !927, atomGroup: 80, atomRank: 2)
!930 = !DILocation(line: 159, column: 29, scope: !927, atomGroup: 80, atomRank: 1)
!931 = !DILocation(line: 160, column: 69, scope: !932)
!932 = distinct !DILexicalBlock(scope: !927, file: !127, line: 159, column: 35)
!933 = !DILocation(line: 160, column: 98, scope: !932)
!934 = !DILocation(line: 160, column: 85, scope: !932)
!935 = !DILocation(line: 160, column: 33, scope: !932, atomGroup: 81, atomRank: 2)
!936 = !DILocation(line: 160, column: 9, scope: !932)
!937 = !DILocation(line: 160, column: 21, scope: !932)
!938 = !DILocation(line: 160, column: 31, scope: !932, atomGroup: 81, atomRank: 1)
!939 = !DILocation(line: 161, column: 35, scope: !940)
!940 = distinct !DILexicalBlock(scope: !932, file: !127, line: 161, column: 13)
!941 = !DILocation(line: 161, column: 47, scope: !940)
!942 = !DILocation(line: 161, column: 69, scope: !940)
!943 = !DILocation(line: 161, column: 56, scope: !940)
!944 = !DILocation(line: 0, scope: !445, inlinedAt: !945)
!945 = distinct !DILocation(line: 161, column: 13, scope: !940)
!946 = !DILocation(line: 37, column: 12, scope: !445, inlinedAt: !945, atomGroup: 2, atomRank: 1)
!947 = !DILocation(line: 39, column: 39, scope: !458, inlinedAt: !945)
!948 = !DILocation(line: 38, column: 5, scope: !445, inlinedAt: !945, atomGroup: 138, atomRank: 1)
!949 = !DILocation(line: 39, column: 54, scope: !458, inlinedAt: !945)
!950 = !DILocation(line: 39, column: 13, scope: !458, inlinedAt: !945)
!951 = !DILocation(line: 39, column: 65, scope: !458, inlinedAt: !945)
!952 = !DILocation(line: 39, column: 73, scope: !458, inlinedAt: !945, atomGroup: 6, atomRank: 2)
!953 = !DILocation(line: 39, column: 73, scope: !458, inlinedAt: !945, atomGroup: 6, atomRank: 1)
!954 = !DILocation(line: 41, column: 28, scope: !467, inlinedAt: !945, atomGroup: 8, atomRank: 2)
!955 = !DILocation(line: 41, column: 28, scope: !467, inlinedAt: !945, atomGroup: 8, atomRank: 1)
!956 = !DILocation(line: 43, column: 73, scope: !470, inlinedAt: !945, atomGroup: 10, atomRank: 1)
!957 = !DILocation(line: 44, column: 21, scope: !470, inlinedAt: !945)
!958 = !DILocation(line: 45, column: 9, scope: !470, inlinedAt: !945)
!959 = !DILocation(line: 0, scope: !458, inlinedAt: !945)
!960 = !DILocation(line: 38, column: 27, scope: !460, inlinedAt: !945, atomGroup: 12, atomRank: 2)
!961 = !DILocation(line: 38, column: 19, scope: !460, inlinedAt: !945, atomGroup: 4, atomRank: 1)
!962 = !DILocation(line: 38, column: 5, scope: !445, inlinedAt: !945, atomGroup: 5, atomRank: 1)
!963 = distinct !{!963, !964, !965}
!964 = !DILocation(line: 38, column: 5, scope: !445, inlinedAt: !945)
!965 = !DILocation(line: 46, column: 5, scope: !445, inlinedAt: !945)
!966 = !DILocation(line: 47, column: 16, scope: !481, inlinedAt: !945, atomGroup: 14, atomRank: 2)
!967 = !DILocation(line: 47, column: 23, scope: !481, inlinedAt: !945, atomGroup: 14, atomRank: 1)
!968 = !DILocation(line: 48, column: 47, scope: !484, inlinedAt: !945)
!969 = !DILocation(line: 48, column: 55, scope: !484, inlinedAt: !945)
!970 = !DILocation(line: 48, column: 55, scope: !484, inlinedAt: !945, atomGroup: 16, atomRank: 2)
!971 = !DILocation(line: 48, column: 55, scope: !484, inlinedAt: !945, atomGroup: 16, atomRank: 1)
!972 = !DILocation(line: 161, column: 13, scope: !940, atomGroup: 139, atomRank: 1)
!973 = !DILocation(line: 161, column: 13, scope: !940, atomGroup: 82, atomRank: 2)
!974 = !DILocation(line: 161, column: 13, scope: !940, atomGroup: 82, atomRank: 1)
!975 = !DILocation(line: 162, column: 17, scope: !976)
!976 = distinct !DILexicalBlock(scope: !977, file: !127, line: 162, column: 17)
!977 = distinct !DILexicalBlock(scope: !940, file: !127, line: 161, column: 79)
!978 = !DILocation(line: 162, column: 29, scope: !976)
!979 = !DILocation(line: 162, column: 37, scope: !976, atomGroup: 83, atomRank: 1)
!980 = !DILocation(line: 163, column: 29, scope: !981)
!981 = distinct !DILexicalBlock(scope: !976, file: !127, line: 162, column: 44)
!982 = !DILocation(line: 163, column: 36, scope: !981, atomGroup: 84, atomRank: 1)
!983 = !DILocation(line: 164, column: 43, scope: !981)
!984 = !DILocation(line: 164, column: 55, scope: !981)
!985 = !DILocation(line: 164, column: 63, scope: !981)
!986 = !DILocation(line: 164, column: 63, scope: !981, atomGroup: 85, atomRank: 2)
!987 = !DILocation(line: 164, column: 63, scope: !981, atomGroup: 85, atomRank: 1)
!988 = !DILocation(line: 165, column: 13, scope: !981)
!989 = !DILocation(line: 166, column: 29, scope: !990)
!990 = distinct !DILexicalBlock(scope: !991, file: !127, line: 165, column: 51)
!991 = distinct !DILexicalBlock(scope: !976, file: !127, line: 165, column: 24)
!992 = !DILocation(line: 166, column: 36, scope: !990, atomGroup: 87, atomRank: 1)
!993 = !DILocation(line: 167, column: 42, scope: !990, atomGroup: 88, atomRank: 2)
!994 = !DILocation(line: 167, column: 17, scope: !990)
!995 = !DILocation(line: 167, column: 29, scope: !990)
!996 = !DILocation(line: 167, column: 40, scope: !990, atomGroup: 88, atomRank: 1)
!997 = !DILocation(line: 168, column: 30, scope: !990)
!998 = !DILocation(line: 168, column: 42, scope: !990)
!999 = !DILocation(line: 168, column: 17, scope: !990)
!1000 = !DILocation(line: 169, column: 13, scope: !990)
!1001 = !DILocation(line: 170, column: 29, scope: !1002)
!1002 = distinct !DILexicalBlock(scope: !1003, file: !127, line: 169, column: 52)
!1003 = distinct !DILexicalBlock(scope: !991, file: !127, line: 169, column: 24)
!1004 = !DILocation(line: 170, column: 38, scope: !1002, atomGroup: 90, atomRank: 1)
!1005 = !DILocation(line: 171, column: 17, scope: !1002)
!1006 = !DILocation(line: 171, column: 29, scope: !1002)
!1007 = !DILocation(line: 171, column: 36, scope: !1002, atomGroup: 91, atomRank: 1)
!1008 = !DILocation(line: 172, column: 42, scope: !1002, atomGroup: 92, atomRank: 2)
!1009 = !DILocation(line: 172, column: 17, scope: !1002)
!1010 = !DILocation(line: 172, column: 29, scope: !1002)
!1011 = !DILocation(line: 172, column: 40, scope: !1002, atomGroup: 92, atomRank: 1)
!1012 = !DILocation(line: 173, column: 30, scope: !1002)
!1013 = !DILocation(line: 173, column: 42, scope: !1002)
!1014 = !DILocation(line: 173, column: 17, scope: !1002)
!1015 = !DILocation(line: 174, column: 13, scope: !1002)
!1016 = !DILocation(line: 177, column: 1, scope: !500)
!1017 = !DILocation(line: 177, column: 1, scope: !500, atomGroup: 93, atomRank: 1)
!1018 = !DISubprogram(name: "Heap_Alloc", scope: !83, file: !83, line: 90, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1019 = !DISubroutineType(types: !1020)
!1020 = !{!1021, !44, !79, !44, !44}
!1021 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1022 = !DISubprogram(name: "memset", scope: !83, file: !83, line: 88, type: !1023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1023 = !DISubroutineType(types: !1024)
!1024 = !{!1021, !1021, !44, !79}
!1025 = !DISubprogram(name: "Sprite_Unpack", scope: !83, file: !83, line: 92, type: !1026, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1026 = !DISubroutineType(types: !1027)
!1027 = !{!1021, !1021, !1021, !448}
!1028 = !DISubprogram(name: "Res_RelocateOffsets", scope: !83, file: !83, line: 94, type: !1029, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1029 = !DISubroutineType(types: !1030)
!1030 = !{null, !1021, !1021, !1021}
!1031 = !DISubprogram(name: "Flash_Create", scope: !83, file: !83, line: 99, type: !1032, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1032 = !DISubroutineType(types: !1033)
!1033 = !{null, !1034, !1021, !1021}
!1034 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 64)
!1035 = !DISubprogram(name: "Flash_Play", scope: !83, file: !83, line: 103, type: !1036, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1036 = !DISubroutineType(types: !1037)
!1037 = !{null, !1034, !44}
!1038 = !DISubprogram(name: "Rand_Libc", scope: !33, file: !33, line: 36, type: !1039, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1039 = !DISubroutineType(types: !1040)
!1040 = !{!44}
!1041 = !DISubprogram(name: "IconWin_Init", scope: !83, file: !83, line: 121, type: !1042, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1042 = !DISubroutineType(types: !1043)
!1043 = !{null, !1021, !1021}
!1044 = !DISubprogram(name: "IconWin_Open", scope: !83, file: !83, line: 122, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1045 = !DISubprogram(name: "IconWin_SetIcon", scope: !33, file: !33, line: 34, type: !501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1046 = !DISubprogram(name: "TextBox_Init", scope: !33, file: !33, line: 26, type: !1047, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1047 = !DISubroutineType(types: !1048)
!1048 = !{null, !1049, !1021, !79}
!1049 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !336, size: 64)
!1050 = !DISubprogram(name: "TextBox_SetUnk50", scope: !33, file: !33, line: 27, type: !1051, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1051 = !DISubroutineType(types: !1052)
!1052 = !{null, !1049, !44}
!1053 = !DISubprogram(name: "TextBox_SetLineOffsets", scope: !33, file: !33, line: 29, type: !1054, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1054 = !DISubroutineType(types: !1055)
!1055 = !{null, !1049, !44, !44, !44, !44, !44}
!1056 = !DISubprogram(name: "TextBox_SetMaxWidth", scope: !33, file: !33, line: 28, type: !1051, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1057 = !DISubprogram(name: "UbScore_Fill", scope: !33, file: !33, line: 165, type: !1058, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1058 = !DISubroutineType(types: !1059)
!1059 = !{!44, !44, !1060, !448}
!1060 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !397, size: 64)
!1061 = !DISubprogram(name: "UbScore_CalcPoints", scope: !33, file: !33, line: 166, type: !1062, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1062 = !DISubroutineType(types: !1063)
!1063 = !{null, !1064, !1060}
!1064 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 64)
!1065 = !DISubprogram(name: "UbScore_CalcRank", scope: !33, file: !33, line: 167, type: !1066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1066 = !DISubroutineType(types: !1067)
!1067 = !{!44, !44, !1060}
!1068 = !DISubprogram(name: "UbScore_SaveMissionBest", scope: !33, file: !33, line: 175, type: !1069, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1069 = !DISubroutineType(types: !1070)
!1070 = !{!44, !44, !44, !1060}
!1071 = !DISubprogram(name: "UbScore_GetRewardItem", scope: !33, file: !33, line: 178, type: !1072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1072 = !DISubroutineType(types: !1073)
!1073 = !{!44, !44}
!1074 = !DISubprogram(name: "Save_AddItem", scope: !33, file: !33, line: 37, type: !501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1075 = distinct !DISubprogram(name: "MisResult_Term", scope: !127, file: !127, line: 180, type: !270, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1076, keyInstructions: true)
!1076 = !{!1077}
!1077 = !DILocalVariable(name: "i", scope: !1075, file: !127, line: 181, type: !44)
!1078 = !DILocation(line: 183, column: 5, scope: !1075)
!1079 = !DILocation(line: 0, scope: !1075)
!1080 = !DILocation(line: 185, column: 24, scope: !1081)
!1081 = distinct !DILexicalBlock(scope: !1082, file: !127, line: 184, column: 29)
!1082 = distinct !DILexicalBlock(scope: !1075, file: !127, line: 184, column: 5)
!1083 = !DILocation(line: 185, column: 36, scope: !1081)
!1084 = !DILocation(line: 185, column: 23, scope: !1081)
!1085 = !DILocation(line: 185, column: 9, scope: !1081)
!1086 = !DILocation(line: 187, column: 9, scope: !1087)
!1087 = distinct !DILexicalBlock(scope: !1075, file: !127, line: 187, column: 9)
!1088 = !DILocation(line: 187, column: 21, scope: !1087)
!1089 = !DILocation(line: 187, column: 25, scope: !1087, atomGroup: 6, atomRank: 2)
!1090 = !DILocation(line: 187, column: 25, scope: !1087, atomGroup: 6, atomRank: 1)
!1091 = !DILocation(line: 188, column: 19, scope: !1092)
!1092 = distinct !DILexicalBlock(scope: !1087, file: !127, line: 187, column: 31)
!1093 = !DILocation(line: 188, column: 9, scope: !1092)
!1094 = !DILocation(line: 189, column: 9, scope: !1092)
!1095 = !DILocation(line: 189, column: 21, scope: !1092)
!1096 = !DILocation(line: 189, column: 25, scope: !1092, atomGroup: 7, atomRank: 1)
!1097 = !DILocation(line: 191, column: 9, scope: !1098)
!1098 = distinct !DILexicalBlock(scope: !1075, file: !127, line: 191, column: 9)
!1099 = !DILocation(line: 190, column: 5, scope: !1092)
!1100 = !DILocation(line: 191, column: 20, scope: !1098, atomGroup: 8, atomRank: 2)
!1101 = !DILocation(line: 191, column: 20, scope: !1098, atomGroup: 8, atomRank: 1)
!1102 = !DILocation(line: 192, column: 19, scope: !1103)
!1103 = distinct !DILexicalBlock(scope: !1098, file: !127, line: 191, column: 26)
!1104 = !DILocation(line: 192, column: 9, scope: !1103)
!1105 = !DILocation(line: 193, column: 20, scope: !1103, atomGroup: 9, atomRank: 1)
!1106 = !DILocation(line: 194, column: 5, scope: !1103)
!1107 = !DILocation(line: 195, column: 1, scope: !1075, atomGroup: 10, atomRank: 1)
!1108 = !DISubprogram(name: "IconWin_Term", scope: !83, file: !83, line: 125, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1109 = !DISubprogram(name: "Flash_Destroy", scope: !83, file: !83, line: 100, type: !1110, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1110 = !DISubroutineType(types: !1111)
!1111 = !{null, !1034}
!1112 = !DISubprogram(name: "Heap_Free", scope: !83, file: !83, line: 91, type: !1113, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1113 = !DISubroutineType(types: !1114)
!1114 = !{null, !1021}
!1115 = distinct !DISubprogram(name: "MisResult_Draw", scope: !127, file: !127, line: 198, type: !270, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1116, keyInstructions: true)
!1116 = !{!1117, !1123, !1132, !1136, !1138, !1139}
!1117 = !DILocalVariable(name: "ref", scope: !1115, file: !127, line: 199, type: !1118)
!1118 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !83, line: 35, baseType: !1119)
!1119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !83, line: 32, size: 64, elements: !1120)
!1120 = !{!1121, !1122}
!1121 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1119, file: !83, line: 33, baseType: !44, size: 32)
!1122 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !1119, file: !83, line: 34, baseType: !44, size: 32, offset: 32)
!1123 = !DILocalVariable(name: "uv", scope: !1115, file: !127, line: 200, type: !1124)
!1124 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !83, line: 44, baseType: !1125)
!1125 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !83, line: 38, size: 160, elements: !1126)
!1126 = !{!1127, !1128, !1129, !1130, !1131}
!1127 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !1125, file: !83, line: 39, baseType: !44, size: 32)
!1128 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !1125, file: !83, line: 40, baseType: !44, size: 32, offset: 32)
!1129 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !1125, file: !83, line: 41, baseType: !44, size: 32, offset: 64)
!1130 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !1125, file: !83, line: 42, baseType: !44, size: 32, offset: 96)
!1131 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1125, file: !83, line: 43, baseType: !44, size: 32, offset: 128)
!1132 = !DILocalVariable(name: "name", scope: !1115, file: !127, line: 201, type: !1133)
!1133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 512, elements: !1134)
!1134 = !{!1135}
!1135 = !DISubrange(count: 64)
!1136 = !DILocalVariable(name: "flash", scope: !1115, file: !127, line: 202, type: !1137)
!1137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 32)
!1138 = !DILocalVariable(name: "i", scope: !1115, file: !127, line: 203, type: !44)
!1139 = !DILocalVariable(name: "mission", scope: !1115, file: !127, line: 204, type: !44)
!1140 = distinct !DIAssignID()
!1141 = !DILocation(line: 0, scope: !1115)
!1142 = distinct !DIAssignID()
!1143 = distinct !DIAssignID()
!1144 = !DILocation(line: 199, column: 5, scope: !1115)
!1145 = !DILocation(line: 200, column: 5, scope: !1115)
!1146 = !DILocation(line: 201, column: 5, scope: !1115)
!1147 = !DILocation(line: 206, column: 24, scope: !1115)
!1148 = !DILocation(line: 206, column: 36, scope: !1115)
!1149 = !DILocation(line: 206, column: 5, scope: !1115)
!1150 = !DILocation(line: 207, column: 14, scope: !1115)
!1151 = !DILocation(line: 207, column: 26, scope: !1115)
!1152 = !DILocation(line: 208, column: 21, scope: !1115)
!1153 = !DILocation(line: 208, column: 5, scope: !1115)
!1154 = !DILocation(line: 209, column: 35, scope: !1115)
!1155 = !DILocation(line: 209, column: 47, scope: !1115)
!1156 = !DILocation(line: 209, column: 34, scope: !1115)
!1157 = !DILocation(line: 209, column: 5, scope: !1115)
!1158 = !DILocation(line: 210, column: 5, scope: !1115)
!1159 = !DILocation(line: 211, column: 34, scope: !1115)
!1160 = !DILocation(line: 211, column: 46, scope: !1115)
!1161 = !DILocation(line: 211, column: 33, scope: !1115)
!1162 = !DILocation(line: 211, column: 5, scope: !1115)
!1163 = !DILocation(line: 213, column: 45, scope: !1115)
!1164 = !DILocation(line: 213, column: 57, scope: !1115)
!1165 = !DILocation(line: 213, column: 65, scope: !1115)
!1166 = !DILocation(line: 213, column: 113, scope: !1115)
!1167 = !DILocation(line: 214, column: 5, scope: !1115)
!1168 = !DILocation(line: 213, column: 69, scope: !1115, atomGroup: 2, atomRank: 2)
!1169 = !DILocation(line: 215, column: 51, scope: !1115)
!1170 = !DILocation(line: 215, column: 60, scope: !1115)
!1171 = !DILocation(line: 215, column: 59, scope: !1115)
!1172 = !DILocation(line: 215, column: 5, scope: !1115)
!1173 = !DILocation(line: 216, column: 11, scope: !1115, atomGroup: 3, atomRank: 1)
!1174 = distinct !DIAssignID()
!1175 = !DILocation(line: 217, column: 8, scope: !1115)
!1176 = !DILocation(line: 217, column: 11, scope: !1115, atomGroup: 4, atomRank: 1)
!1177 = distinct !DIAssignID()
!1178 = !DILocation(line: 218, column: 8, scope: !1115)
!1179 = !DILocation(line: 218, column: 11, scope: !1115, atomGroup: 5, atomRank: 1)
!1180 = distinct !DIAssignID()
!1181 = !DILocation(line: 219, column: 8, scope: !1115)
!1182 = !DILocation(line: 219, column: 11, scope: !1115, atomGroup: 6, atomRank: 1)
!1183 = distinct !DIAssignID()
!1184 = !DILocation(line: 220, column: 5, scope: !1115)
!1185 = !DILocation(line: 220, column: 55, scope: !1115)
!1186 = !DILocation(line: 221, column: 5, scope: !1115)
!1187 = !DILocation(line: 221, column: 55, scope: !1115)
!1188 = !DILocation(line: 223, column: 11, scope: !1115, atomGroup: 7, atomRank: 1)
!1189 = distinct !DIAssignID()
!1190 = !DILocation(line: 224, column: 11, scope: !1115, atomGroup: 8, atomRank: 1)
!1191 = distinct !DIAssignID()
!1192 = !DILocation(line: 225, column: 11, scope: !1115, atomGroup: 9, atomRank: 1)
!1193 = distinct !DIAssignID()
!1194 = !DILocation(line: 226, column: 11, scope: !1115, atomGroup: 10, atomRank: 1)
!1195 = distinct !DIAssignID()
!1196 = !DILocation(line: 227, column: 5, scope: !1115)
!1197 = !DILocation(line: 227, column: 61, scope: !1115)
!1198 = !DILocation(line: 228, column: 9, scope: !1199)
!1199 = distinct !DILexicalBlock(scope: !1115, file: !127, line: 228, column: 9)
!1200 = !DILocation(line: 228, column: 21, scope: !1199)
!1201 = !DILocation(line: 228, column: 26, scope: !1199, atomGroup: 11, atomRank: 2)
!1202 = !DILocation(line: 0, scope: !1199)
!1203 = !DILocation(line: 233, column: 11, scope: !1115, atomGroup: 12, atomRank: 1)
!1204 = distinct !DIAssignID()
!1205 = !DILocation(line: 234, column: 11, scope: !1115, atomGroup: 13, atomRank: 1)
!1206 = distinct !DIAssignID()
!1207 = !DILocation(line: 235, column: 11, scope: !1115, atomGroup: 14, atomRank: 1)
!1208 = distinct !DIAssignID()
!1209 = !DILocation(line: 236, column: 11, scope: !1115, atomGroup: 15, atomRank: 1)
!1210 = distinct !DIAssignID()
!1211 = !DILocation(line: 237, column: 5, scope: !1115)
!1212 = !DILocation(line: 237, column: 63, scope: !1115)
!1213 = !DILocation(line: 238, column: 9, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !1115, file: !127, line: 238, column: 9)
!1215 = !DILocation(line: 238, column: 27, scope: !1214)
!1216 = !DILocation(line: 238, column: 38, scope: !1214, atomGroup: 16, atomRank: 2)
!1217 = !DILocation(line: 238, column: 43, scope: !1214, atomGroup: 16, atomRank: 1)
!1218 = !DILocation(line: 238, column: 58, scope: !1214)
!1219 = !DILocation(line: 238, column: 77, scope: !1214)
!1220 = !DILocation(line: 238, column: 63, scope: !1214, atomGroup: 17, atomRank: 2)
!1221 = !DILocation(line: 238, column: 43, scope: !1214, atomGroup: 17, atomRank: 1)
!1222 = !DILocation(line: 0, scope: !1214)
!1223 = !DILocation(line: 244, column: 21, scope: !1224)
!1224 = distinct !DILexicalBlock(scope: !1115, file: !127, line: 244, column: 5)
!1225 = !DILocation(line: 244, column: 39, scope: !1224)
!1226 = !DILocation(line: 244, column: 19, scope: !1224, atomGroup: 143, atomRank: 1)
!1227 = !DILocation(line: 244, column: 5, scope: !1115, atomGroup: 144, atomRank: 1)
!1228 = !DILocation(line: 245, column: 47, scope: !1229)
!1229 = distinct !DILexicalBlock(scope: !1224, file: !127, line: 244, column: 55)
!1230 = !DILocation(line: 245, column: 9, scope: !1229)
!1231 = !DILocation(line: 246, column: 65, scope: !1229)
!1232 = !DILocation(line: 246, column: 83, scope: !1229)
!1233 = !DILocation(line: 246, column: 91, scope: !1229)
!1234 = !DILocation(line: 246, column: 9, scope: !1229)
!1235 = !DILocation(line: 247, column: 60, scope: !1229)
!1236 = !DILocation(line: 247, column: 86, scope: !1229)
!1237 = !DILocation(line: 247, column: 93, scope: !1229)
!1238 = !DILocation(line: 247, column: 9, scope: !1229)
!1239 = !DILocation(line: 244, column: 19, scope: !1224, atomGroup: 19, atomRank: 1)
!1240 = !DILocation(line: 244, column: 5, scope: !1115, atomGroup: 20, atomRank: 1)
!1241 = distinct !{!1241, !1242, !1243}
!1242 = !DILocation(line: 244, column: 5, scope: !1115)
!1243 = !DILocation(line: 248, column: 5, scope: !1115)
!1244 = !DILocation(line: 250, column: 5, scope: !1115)
!1245 = !DILocation(line: 251, column: 47, scope: !1246)
!1246 = distinct !DILexicalBlock(scope: !1247, file: !127, line: 250, column: 29)
!1247 = distinct !DILexicalBlock(scope: !1115, file: !127, line: 250, column: 5)
!1248 = !DILocation(line: 251, column: 9, scope: !1246)
!1249 = !DILocation(line: 252, column: 9, scope: !1246)
!1250 = !DILocation(line: 253, column: 13, scope: !1251)
!1251 = distinct !DILexicalBlock(scope: !1246, file: !127, line: 253, column: 13)
!1252 = !DILocation(line: 253, column: 25, scope: !1251)
!1253 = !DILocation(line: 253, column: 30, scope: !1251)
!1254 = !DILocation(line: 253, column: 34, scope: !1251)
!1255 = !DILocation(line: 253, column: 38, scope: !1251)
!1256 = !DILocation(line: 253, column: 63, scope: !1251)
!1257 = !DILocation(line: 253, column: 42, scope: !1251, atomGroup: 26, atomRank: 2)
!1258 = !DILocation(line: 253, column: 42, scope: !1251, atomGroup: 26, atomRank: 1)
!1259 = !DILocation(line: 254, column: 13, scope: !1260)
!1260 = distinct !DILexicalBlock(scope: !1251, file: !127, line: 253, column: 75)
!1261 = !DILocation(line: 255, column: 9, scope: !1260)
!1262 = !DILocation(line: 256, column: 13, scope: !1263)
!1263 = distinct !DILexicalBlock(scope: !1251, file: !127, line: 255, column: 16)
!1264 = !DILocation(line: 257, column: 13, scope: !1263)
!1265 = !DILocation(line: 258, column: 51, scope: !1263)
!1266 = !DILocation(line: 258, column: 69, scope: !1263)
!1267 = !DILocation(line: 258, column: 93, scope: !1263)
!1268 = !DILocation(line: 258, column: 75, scope: !1263)
!1269 = !DILocation(line: 258, column: 103, scope: !1263)
!1270 = !DILocation(line: 258, column: 109, scope: !1263)
!1271 = !DILocation(line: 258, column: 130, scope: !1263)
!1272 = !DILocation(line: 258, column: 118, scope: !1263)
!1273 = !DILocation(line: 258, column: 117, scope: !1263)
!1274 = !DILocation(line: 258, column: 13, scope: !1263)
!1275 = !DILocation(line: 259, column: 13, scope: !1263)
!1276 = !DILocation(line: 260, column: 67, scope: !1263)
!1277 = !DILocation(line: 260, column: 109, scope: !1263)
!1278 = !DILocation(line: 260, column: 91, scope: !1263)
!1279 = !DILocation(line: 260, column: 119, scope: !1263)
!1280 = !DILocation(line: 260, column: 126, scope: !1263)
!1281 = !DILocation(line: 260, column: 13, scope: !1263)
!1282 = !DILocation(line: 250, column: 19, scope: !1247, atomGroup: 24, atomRank: 1)
!1283 = !DILocation(line: 250, column: 5, scope: !1115, atomGroup: 25, atomRank: 1)
!1284 = distinct !{!1284, !1244, !1285}
!1285 = !DILocation(line: 263, column: 5, scope: !1115)
!1286 = !DILocation(line: 266, column: 15, scope: !1287, atomGroup: 32, atomRank: 1)
!1287 = distinct !DILexicalBlock(scope: !1288, file: !127, line: 265, column: 29)
!1288 = distinct !DILexicalBlock(scope: !1115, file: !127, line: 265, column: 5)
!1289 = distinct !DIAssignID()
!1290 = !DILocation(line: 267, column: 15, scope: !1287, atomGroup: 33, atomRank: 1)
!1291 = distinct !DIAssignID()
!1292 = !DILocation(line: 268, column: 15, scope: !1287, atomGroup: 34, atomRank: 1)
!1293 = distinct !DIAssignID()
!1294 = !DILocation(line: 269, column: 15, scope: !1287, atomGroup: 35, atomRank: 1)
!1295 = distinct !DIAssignID()
!1296 = !DILocation(line: 270, column: 9, scope: !1287)
!1297 = !DILocation(line: 271, column: 9, scope: !1287)
!1298 = !DILocation(line: 271, column: 62, scope: !1287)
!1299 = !DILocation(line: 272, column: 9, scope: !1287)
!1300 = !DILocation(line: 273, column: 9, scope: !1287)
!1301 = !DILocation(line: 266, column: 15, scope: !1287, atomGroup: 150, atomRank: 1)
!1302 = !DILocation(line: 267, column: 15, scope: !1287, atomGroup: 151, atomRank: 1)
!1303 = !DILocation(line: 268, column: 15, scope: !1287, atomGroup: 152, atomRank: 1)
!1304 = !DILocation(line: 269, column: 15, scope: !1287, atomGroup: 153, atomRank: 1)
!1305 = !DILocation(line: 266, column: 15, scope: !1287, atomGroup: 156, atomRank: 1)
!1306 = !DILocation(line: 267, column: 15, scope: !1287, atomGroup: 157, atomRank: 1)
!1307 = !DILocation(line: 268, column: 15, scope: !1287, atomGroup: 158, atomRank: 1)
!1308 = !DILocation(line: 269, column: 15, scope: !1287, atomGroup: 159, atomRank: 1)
!1309 = !DILocation(line: 275, column: 47, scope: !1115)
!1310 = !DILocation(line: 275, column: 71, scope: !1115)
!1311 = !DILocation(line: 275, column: 5, scope: !1115)
!1312 = !DILocation(line: 276, column: 47, scope: !1115)
!1313 = !DILocation(line: 276, column: 71, scope: !1115)
!1314 = !DILocation(line: 276, column: 5, scope: !1115)
!1315 = !DILocation(line: 277, column: 47, scope: !1115)
!1316 = !DILocation(line: 277, column: 71, scope: !1115)
!1317 = !DILocation(line: 277, column: 5, scope: !1115)
!1318 = !DILocation(line: 278, column: 11, scope: !1115, atomGroup: 38, atomRank: 1)
!1319 = distinct !DIAssignID()
!1320 = !DILocation(line: 279, column: 11, scope: !1115, atomGroup: 39, atomRank: 1)
!1321 = distinct !DIAssignID()
!1322 = !DILocation(line: 280, column: 11, scope: !1115, atomGroup: 40, atomRank: 1)
!1323 = distinct !DIAssignID()
!1324 = !DILocation(line: 281, column: 11, scope: !1115, atomGroup: 41, atomRank: 1)
!1325 = distinct !DIAssignID()
!1326 = !DILocation(line: 282, column: 5, scope: !1115)
!1327 = !DILocation(line: 282, column: 56, scope: !1115)
!1328 = !DILocation(line: 283, column: 11, scope: !1115, atomGroup: 42, atomRank: 1)
!1329 = distinct !DIAssignID()
!1330 = !DILocation(line: 284, column: 11, scope: !1115, atomGroup: 43, atomRank: 1)
!1331 = distinct !DIAssignID()
!1332 = !DILocation(line: 285, column: 11, scope: !1115, atomGroup: 44, atomRank: 1)
!1333 = distinct !DIAssignID()
!1334 = !DILocation(line: 286, column: 11, scope: !1115, atomGroup: 45, atomRank: 1)
!1335 = distinct !DIAssignID()
!1336 = !DILocation(line: 287, column: 5, scope: !1115)
!1337 = !DILocation(line: 287, column: 55, scope: !1115)
!1338 = !DILocation(line: 288, column: 49, scope: !1115)
!1339 = !DILocation(line: 288, column: 67, scope: !1115)
!1340 = !DILocation(line: 288, column: 5, scope: !1115)
!1341 = !DILocation(line: 289, column: 11, scope: !1115, atomGroup: 46, atomRank: 1)
!1342 = distinct !DIAssignID()
!1343 = !DILocation(line: 290, column: 11, scope: !1115, atomGroup: 47, atomRank: 1)
!1344 = distinct !DIAssignID()
!1345 = !DILocation(line: 291, column: 11, scope: !1115, atomGroup: 48, atomRank: 1)
!1346 = distinct !DIAssignID()
!1347 = !DILocation(line: 292, column: 11, scope: !1115, atomGroup: 49, atomRank: 1)
!1348 = distinct !DIAssignID()
!1349 = !DILocation(line: 293, column: 5, scope: !1115)
!1350 = !DILocation(line: 293, column: 56, scope: !1115)
!1351 = !DILocation(line: 294, column: 75, scope: !1115)
!1352 = !DILocation(line: 294, column: 87, scope: !1115)
!1353 = !DILocation(line: 294, column: 5, scope: !1115)
!1354 = !DILocation(line: 295, column: 11, scope: !1115, atomGroup: 50, atomRank: 1)
!1355 = distinct !DIAssignID()
!1356 = !DILocation(line: 296, column: 11, scope: !1115, atomGroup: 51, atomRank: 1)
!1357 = distinct !DIAssignID()
!1358 = !DILocation(line: 297, column: 11, scope: !1115, atomGroup: 52, atomRank: 1)
!1359 = distinct !DIAssignID()
!1360 = !DILocation(line: 298, column: 11, scope: !1115, atomGroup: 53, atomRank: 1)
!1361 = distinct !DIAssignID()
!1362 = !DILocation(line: 299, column: 5, scope: !1115)
!1363 = !DILocation(line: 299, column: 56, scope: !1115)
!1364 = !DILocation(line: 300, column: 48, scope: !1115)
!1365 = !DILocation(line: 300, column: 60, scope: !1115)
!1366 = !DILocation(line: 300, column: 66, scope: !1115)
!1367 = !DILocation(line: 300, column: 72, scope: !1115)
!1368 = !DILocation(line: 300, column: 5, scope: !1115)
!1369 = !DILocation(line: 302, column: 13, scope: !1115)
!1370 = !DILocation(line: 302, column: 31, scope: !1115)
!1371 = !DILocation(line: 302, column: 36, scope: !1115, atomGroup: 54, atomRank: 2)
!1372 = !DILocation(line: 302, column: 11, scope: !1115, atomGroup: 54, atomRank: 1)
!1373 = distinct !DIAssignID()
!1374 = !DILocation(line: 303, column: 11, scope: !1115, atomGroup: 55, atomRank: 1)
!1375 = distinct !DIAssignID()
!1376 = !DILocation(line: 304, column: 19, scope: !1115, atomGroup: 56, atomRank: 2)
!1377 = !DILocation(line: 304, column: 11, scope: !1115, atomGroup: 56, atomRank: 1)
!1378 = distinct !DIAssignID()
!1379 = !DILocation(line: 305, column: 11, scope: !1115, atomGroup: 57, atomRank: 1)
!1380 = distinct !DIAssignID()
!1381 = !DILocation(line: 306, column: 5, scope: !1115)
!1382 = !DILocation(line: 306, column: 59, scope: !1115)
!1383 = !DILocation(line: 307, column: 5, scope: !1115)
!1384 = !DILocation(line: 308, column: 9, scope: !1385)
!1385 = distinct !DILexicalBlock(scope: !1115, file: !127, line: 308, column: 9)
!1386 = !DILocation(line: 308, column: 21, scope: !1385)
!1387 = !DILocation(line: 308, column: 9, scope: !1385, atomGroup: 58, atomRank: 2)
!1388 = !DILocation(line: 308, column: 9, scope: !1385, atomGroup: 58, atomRank: 1)
!1389 = !DILocation(line: 309, column: 15, scope: !1390, atomGroup: 59, atomRank: 1)
!1390 = distinct !DILexicalBlock(scope: !1385, file: !127, line: 308, column: 32)
!1391 = distinct !DIAssignID()
!1392 = !DILocation(line: 310, column: 15, scope: !1390, atomGroup: 60, atomRank: 1)
!1393 = distinct !DIAssignID()
!1394 = !DILocation(line: 311, column: 15, scope: !1390, atomGroup: 61, atomRank: 1)
!1395 = distinct !DIAssignID()
!1396 = !DILocation(line: 312, column: 15, scope: !1390, atomGroup: 62, atomRank: 1)
!1397 = distinct !DIAssignID()
!1398 = !DILocation(line: 313, column: 9, scope: !1390)
!1399 = !DILocation(line: 315, column: 5, scope: !1390)
!1400 = !DILocation(line: 0, scope: !1385)
!1401 = !DILocation(line: 318, column: 5, scope: !1115)
!1402 = !DILocation(line: 319, column: 5, scope: !1115)
!1403 = !DILocation(line: 320, column: 5, scope: !1115)
!1404 = !DILocation(line: 321, column: 9, scope: !1405)
!1405 = distinct !DILexicalBlock(scope: !1115, file: !127, line: 321, column: 9)
!1406 = !DILocation(line: 321, column: 21, scope: !1405)
!1407 = !DILocation(line: 321, column: 28, scope: !1405, atomGroup: 63, atomRank: 2)
!1408 = !DILocation(line: 321, column: 28, scope: !1405, atomGroup: 63, atomRank: 1)
!1409 = !DILocation(line: 322, column: 9, scope: !1410)
!1410 = distinct !DILexicalBlock(scope: !1405, file: !127, line: 321, column: 34)
!1411 = !DILocation(line: 323, column: 47, scope: !1410)
!1412 = !DILocation(line: 323, column: 59, scope: !1410)
!1413 = !DILocation(line: 323, column: 66, scope: !1410)
!1414 = !DILocation(line: 323, column: 74, scope: !1410)
!1415 = !DILocation(line: 323, column: 73, scope: !1410)
!1416 = !DILocation(line: 323, column: 9, scope: !1410)
!1417 = !DILocation(line: 324, column: 17, scope: !1410)
!1418 = !DILocation(line: 324, column: 29, scope: !1410)
!1419 = !DILocation(line: 324, column: 29, scope: !1410, atomGroup: 64, atomRank: 2)
!1420 = !DILocation(line: 324, column: 9, scope: !1410, atomGroup: 64, atomRank: 1)
!1421 = !DILocation(line: 326, column: 13, scope: !1422)
!1422 = distinct !DILexicalBlock(scope: !1410, file: !127, line: 324, column: 37)
!1423 = !DILocation(line: 327, column: 13, scope: !1422)
!1424 = !DILocation(line: 328, column: 13, scope: !1422)
!1425 = !DILocation(line: 329, column: 13, scope: !1422)
!1426 = !DILocation(line: 330, column: 13, scope: !1422)
!1427 = !DILocation(line: 331, column: 58, scope: !1422)
!1428 = !DILocation(line: 332, column: 13, scope: !1422, atomGroup: 65, atomRank: 1)
!1429 = !DILocation(line: 335, column: 13, scope: !1422)
!1430 = !DILocation(line: 336, column: 51, scope: !1422)
!1431 = !DILocation(line: 336, column: 63, scope: !1422)
!1432 = !DILocation(line: 336, column: 88, scope: !1422)
!1433 = !DILocation(line: 337, column: 13, scope: !1422, atomGroup: 66, atomRank: 1)
!1434 = !DILocation(line: 0, scope: !1422)
!1435 = !DILocation(line: 341, column: 21, scope: !1436)
!1436 = distinct !DILexicalBlock(scope: !1437, file: !127, line: 340, column: 29)
!1437 = distinct !DILexicalBlock(scope: !1115, file: !127, line: 340, column: 5)
!1438 = !DILocation(line: 341, column: 33, scope: !1436)
!1439 = !DILocation(line: 341, column: 20, scope: !1436)
!1440 = !DILocation(line: 341, column: 9, scope: !1436)
!1441 = !DILocation(line: 343, column: 5, scope: !1115)
!1442 = !DILocation(line: 344, column: 1, scope: !1115)
!1443 = !DILocation(line: 344, column: 1, scope: !1115, atomGroup: 72, atomRank: 1)
!1444 = !DISubprogram(name: "Sprite_DrawPicture", scope: !83, file: !83, line: 93, type: !1445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1445 = !DISubroutineType(types: !1446)
!1446 = !{null, !1021, !44, !44, !44}
!1447 = !DISubprogram(name: "Flash_FindLabel", scope: !83, file: !83, line: 105, type: !1448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1448 = !DISubroutineType(types: !1449)
!1449 = !{null, !1034, !1450, !1450, !1451}
!1450 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 64)
!1451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1118, size: 64)
!1452 = !DISubprogram(name: "FlashAnim_Blink", scope: !83, file: !83, line: 110, type: !1453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1453 = !DISubroutineType(types: !1454)
!1454 = !{null, !1034, !1451, !448, !44}
!1455 = !DISubprogram(name: "FlashAnim_Talk", scope: !83, file: !83, line: 111, type: !1453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1456 = !DISubprogram(name: "TextBox_AttachLine", scope: !33, file: !33, line: 30, type: !1457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1457 = !DISubroutineType(types: !1458)
!1458 = !{null, !1034, !1451, !44, !44, !44, !1049}
!1459 = !DISubprogram(name: "Flash_ClipSetUv", scope: !83, file: !83, line: 108, type: !1460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1460 = !DISubroutineType(types: !1461)
!1461 = !{null, !1034, !1451, !1462}
!1462 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1124, size: 64)
!1463 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !83, file: !83, line: 107, type: !1464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1464 = !DISubroutineType(types: !1465)
!1465 = !{null, !1034, !1451, !44, !44}
!1466 = !DISubprogram(name: "sprintf", scope: !83, file: !83, line: 87, type: !1467, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1467 = !DISubroutineType(types: !1468)
!1468 = !{!44, !1450, !1469, null}
!1469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1470, size: 64)
!1470 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !129)
!1471 = !DISubprogram(name: "Num_DrawChild", scope: !33, file: !33, line: 32, type: !1472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1472 = !DISubroutineType(types: !1473)
!1473 = !{null, !1034, !1450, !1450, !44, !44, !44, !44, !44, !44, !44}
!1474 = !DISubprogram(name: "Num_Draw", scope: !33, file: !33, line: 31, type: !1475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1475 = !DISubroutineType(types: !1476)
!1476 = !{null, !1034, !1450, !44, !44, !44, !44, !44, !44}
!1477 = !DISubprogram(name: "Flash_ClipSetCallbackA", scope: !33, file: !33, line: 24, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1478 = !DISubroutineType(types: !1479)
!1479 = !{null, !1034, !1451, !1021, !1021}
!1480 = !DISubprogram(name: "Flash_ClipSetCallbackB", scope: !33, file: !33, line: 25, type: !1478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1481 = !DISubprogram(name: "Flash_Draw", scope: !83, file: !83, line: 102, type: !1110, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1482 = !DISubprogram(name: "IconWin_Draw", scope: !83, file: !83, line: 124, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1483 = distinct !DISubprogram(name: "MisResult_Update", scope: !127, file: !127, line: 373, type: !270, scopeLine: 373, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1484, keyInstructions: true)
!1484 = !{!1485, !1486, !1487}
!1485 = !DILocalVariable(name: "ref", scope: !1483, file: !127, line: 374, type: !1118)
!1486 = !DILocalVariable(name: "flash", scope: !1483, file: !127, line: 375, type: !1137)
!1487 = !DILocalVariable(name: "i", scope: !1483, file: !127, line: 376, type: !44)
!1488 = distinct !DIAssignID()
!1489 = !DILocation(line: 0, scope: !1483)
!1490 = !DILocation(line: 374, column: 5, scope: !1483)
!1491 = !DILocation(line: 375, column: 38, scope: !1483)
!1492 = !DILocation(line: 375, column: 50, scope: !1483)
!1493 = !DILocation(line: 378, column: 9, scope: !1494)
!1494 = distinct !DILexicalBlock(scope: !1483, file: !127, line: 378, column: 9)
!1495 = !DILocation(line: 378, column: 20, scope: !1494)
!1496 = !DILocation(line: 378, column: 26, scope: !1494)
!1497 = !DILocation(line: 378, column: 26, scope: !1494, atomGroup: 2, atomRank: 2)
!1498 = !DILocation(line: 378, column: 26, scope: !1494, atomGroup: 2, atomRank: 1)
!1499 = !DILocation(line: 381, column: 21, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1483, file: !127, line: 381, column: 9)
!1501 = !DILocation(line: 381, column: 27, scope: !1500, atomGroup: 4, atomRank: 2)
!1502 = !DILocation(line: 381, column: 27, scope: !1500, atomGroup: 4, atomRank: 1)
!1503 = !DILocation(line: 382, column: 26, scope: !1504, atomGroup: 5, atomRank: 2)
!1504 = distinct !DILexicalBlock(scope: !1500, file: !127, line: 381, column: 32)
!1505 = !DILocation(line: 382, column: 26, scope: !1504, atomGroup: 5, atomRank: 1)
!1506 = !DILocation(line: 385, column: 24, scope: !1507)
!1507 = distinct !DILexicalBlock(scope: !1508, file: !127, line: 384, column: 29)
!1508 = distinct !DILexicalBlock(scope: !1483, file: !127, line: 384, column: 5)
!1509 = !DILocation(line: 383, column: 5, scope: !1504)
!1510 = !DILocation(line: 385, column: 36, scope: !1507)
!1511 = !DILocation(line: 385, column: 23, scope: !1507)
!1512 = !DILocation(line: 385, column: 9, scope: !1507)
!1513 = !DILocation(line: 387, column: 9, scope: !1514)
!1514 = distinct !DILexicalBlock(scope: !1483, file: !127, line: 387, column: 9)
!1515 = !DILocation(line: 387, column: 30, scope: !1514)
!1516 = !DILocation(line: 387, column: 35, scope: !1514)
!1517 = !DILocation(line: 387, column: 35, scope: !1514, atomGroup: 11, atomRank: 2)
!1518 = !DILocation(line: 387, column: 35, scope: !1514, atomGroup: 11, atomRank: 1)
!1519 = !DILocation(line: 388, column: 25, scope: !1520)
!1520 = distinct !DILexicalBlock(scope: !1521, file: !127, line: 388, column: 13)
!1521 = distinct !DILexicalBlock(scope: !1514, file: !127, line: 387, column: 40)
!1522 = !DILocation(line: 388, column: 31, scope: !1520, atomGroup: 12, atomRank: 2)
!1523 = !DILocation(line: 388, column: 31, scope: !1520, atomGroup: 12, atomRank: 1)
!1524 = !DILocation(line: 389, column: 25, scope: !1525)
!1525 = distinct !DILexicalBlock(scope: !1520, file: !127, line: 388, column: 37)
!1526 = !DILocation(line: 389, column: 33, scope: !1525, atomGroup: 13, atomRank: 1)
!1527 = !DILocation(line: 392, column: 9, scope: !1528)
!1528 = distinct !DILexicalBlock(scope: !1483, file: !127, line: 392, column: 9)
!1529 = !DILocation(line: 392, column: 30, scope: !1528)
!1530 = !DILocation(line: 390, column: 9, scope: !1525)
!1531 = !DILocation(line: 392, column: 35, scope: !1528)
!1532 = !DILocation(line: 392, column: 35, scope: !1528, atomGroup: 14, atomRank: 2)
!1533 = !DILocation(line: 392, column: 35, scope: !1528, atomGroup: 14, atomRank: 1)
!1534 = !DILocation(line: 393, column: 25, scope: !1535)
!1535 = distinct !DILexicalBlock(scope: !1536, file: !127, line: 393, column: 13)
!1536 = distinct !DILexicalBlock(scope: !1528, file: !127, line: 392, column: 40)
!1537 = !DILocation(line: 393, column: 31, scope: !1535, atomGroup: 15, atomRank: 2)
!1538 = !DILocation(line: 393, column: 31, scope: !1535, atomGroup: 15, atomRank: 1)
!1539 = !DILocation(line: 394, column: 29, scope: !1540)
!1540 = distinct !DILexicalBlock(scope: !1535, file: !127, line: 393, column: 37)
!1541 = !DILocation(line: 394, column: 13, scope: !1540)
!1542 = !DILocation(line: 395, column: 13, scope: !1540)
!1543 = !DILocation(line: 395, column: 25, scope: !1540)
!1544 = !DILocation(line: 395, column: 31, scope: !1540, atomGroup: 16, atomRank: 1)
!1545 = !DILocation(line: 398, column: 9, scope: !1546)
!1546 = distinct !DILexicalBlock(scope: !1483, file: !127, line: 398, column: 9)
!1547 = !DILocation(line: 398, column: 30, scope: !1546)
!1548 = !DILocation(line: 396, column: 9, scope: !1540)
!1549 = !DILocation(line: 398, column: 35, scope: !1546)
!1550 = !DILocation(line: 398, column: 35, scope: !1546, atomGroup: 17, atomRank: 2)
!1551 = !DILocation(line: 398, column: 35, scope: !1546, atomGroup: 17, atomRank: 1)
!1552 = !DILocation(line: 399, column: 25, scope: !1553)
!1553 = distinct !DILexicalBlock(scope: !1554, file: !127, line: 399, column: 13)
!1554 = distinct !DILexicalBlock(scope: !1546, file: !127, line: 398, column: 40)
!1555 = !DILocation(line: 399, column: 31, scope: !1553, atomGroup: 18, atomRank: 2)
!1556 = !DILocation(line: 399, column: 31, scope: !1553, atomGroup: 18, atomRank: 1)
!1557 = !DILocation(line: 400, column: 25, scope: !1558)
!1558 = distinct !DILexicalBlock(scope: !1553, file: !127, line: 399, column: 37)
!1559 = !DILocation(line: 400, column: 34, scope: !1558, atomGroup: 19, atomRank: 1)
!1560 = !DILocation(line: 402, column: 26, scope: !1554)
!1561 = !DILocation(line: 401, column: 9, scope: !1558)
!1562 = !DILocation(line: 402, column: 38, scope: !1554)
!1563 = !DILocation(line: 402, column: 25, scope: !1554)
!1564 = !DILocation(line: 402, column: 57, scope: !1554)
!1565 = !DILocation(line: 402, column: 9, scope: !1554)
!1566 = !DILocation(line: 404, column: 9, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !1483, file: !127, line: 404, column: 9)
!1568 = !DILocation(line: 404, column: 30, scope: !1567)
!1569 = !DILocation(line: 403, column: 5, scope: !1554)
!1570 = !DILocation(line: 404, column: 35, scope: !1567)
!1571 = !DILocation(line: 404, column: 35, scope: !1567, atomGroup: 20, atomRank: 2)
!1572 = !DILocation(line: 404, column: 35, scope: !1567, atomGroup: 20, atomRank: 1)
!1573 = !DILocation(line: 405, column: 29, scope: !1574)
!1574 = distinct !DILexicalBlock(scope: !1567, file: !127, line: 404, column: 40)
!1575 = !DILocation(line: 405, column: 29, scope: !1574, atomGroup: 21, atomRank: 2)
!1576 = !DILocation(line: 405, column: 9, scope: !1574, atomGroup: 21, atomRank: 1)
!1577 = !DILocation(line: 407, column: 29, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1579, file: !127, line: 407, column: 17)
!1579 = distinct !DILexicalBlock(scope: !1574, file: !127, line: 405, column: 36)
!1580 = !DILocation(line: 407, column: 37, scope: !1578, atomGroup: 22, atomRank: 2)
!1581 = !DILocation(line: 0, scope: !1578)
!1582 = !DILocation(line: 407, column: 37, scope: !1578, atomGroup: 22, atomRank: 1)
!1583 = !DILocation(line: 408, column: 17, scope: !1584)
!1584 = distinct !DILexicalBlock(scope: !1578, file: !127, line: 407, column: 43)
!1585 = !DILocation(line: 409, column: 17, scope: !1584)
!1586 = !DILocation(line: 410, column: 21, scope: !1587)
!1587 = distinct !DILexicalBlock(scope: !1584, file: !127, line: 410, column: 21)
!1588 = !DILocation(line: 410, column: 33, scope: !1587)
!1589 = !DILocation(line: 410, column: 21, scope: !1587, atomGroup: 23, atomRank: 2)
!1590 = !DILocation(line: 0, scope: !1587)
!1591 = !DILocation(line: 410, column: 21, scope: !1587, atomGroup: 23, atomRank: 1)
!1592 = !DILocation(line: 411, column: 42, scope: !1593, atomGroup: 24, atomRank: 1)
!1593 = distinct !DILexicalBlock(scope: !1587, file: !127, line: 410, column: 43)
!1594 = !DILocation(line: 412, column: 17, scope: !1593)
!1595 = !DILocation(line: 413, column: 42, scope: !1596, atomGroup: 25, atomRank: 1)
!1596 = distinct !DILexicalBlock(scope: !1587, file: !127, line: 412, column: 24)
!1597 = !DILocation(line: 416, column: 17, scope: !1598)
!1598 = distinct !DILexicalBlock(scope: !1578, file: !127, line: 415, column: 20)
!1599 = !DILocation(line: 417, column: 17, scope: !1598)
!1600 = !DILocation(line: 418, column: 17, scope: !1598)
!1601 = !DILocation(line: 418, column: 29, scope: !1598)
!1602 = !DILocation(line: 418, column: 38, scope: !1598, atomGroup: 26, atomRank: 1)
!1603 = !DILocation(line: 422, column: 29, scope: !1579)
!1604 = !DILocation(line: 422, column: 13, scope: !1579)
!1605 = !DILocation(line: 423, column: 13, scope: !1579, atomGroup: 28, atomRank: 1)
!1606 = !DILocation(line: 425, column: 29, scope: !1579)
!1607 = !DILocation(line: 425, column: 13, scope: !1579)
!1608 = !DILocation(line: 426, column: 13, scope: !1579)
!1609 = !DILocation(line: 427, column: 13, scope: !1579)
!1610 = !DILocation(line: 428, column: 13, scope: !1579)
!1611 = !DILocation(line: 429, column: 13, scope: !1579, atomGroup: 29, atomRank: 1)
!1612 = !DILocation(line: 431, column: 29, scope: !1579)
!1613 = !DILocation(line: 431, column: 13, scope: !1579)
!1614 = !DILocation(line: 432, column: 13, scope: !1579)
!1615 = !DILocation(line: 433, column: 13, scope: !1579, atomGroup: 30, atomRank: 1)
!1616 = !DILocation(line: 436, column: 9, scope: !1617)
!1617 = distinct !DILexicalBlock(scope: !1483, file: !127, line: 436, column: 9)
!1618 = !DILocation(line: 436, column: 21, scope: !1617)
!1619 = !DILocation(line: 436, column: 9, scope: !1617, atomGroup: 31, atomRank: 2)
!1620 = !DILocation(line: 436, column: 9, scope: !1617, atomGroup: 31, atomRank: 1)
!1621 = !DILocation(line: 437, column: 25, scope: !1622)
!1622 = distinct !DILexicalBlock(scope: !1623, file: !127, line: 437, column: 13)
!1623 = distinct !DILexicalBlock(scope: !1617, file: !127, line: 436, column: 31)
!1624 = !DILocation(line: 437, column: 31, scope: !1622, atomGroup: 32, atomRank: 2)
!1625 = !DILocation(line: 437, column: 31, scope: !1622, atomGroup: 32, atomRank: 1)
!1626 = !DILocation(line: 438, column: 29, scope: !1627)
!1627 = distinct !DILexicalBlock(scope: !1628, file: !127, line: 438, column: 17)
!1628 = distinct !DILexicalBlock(scope: !1622, file: !127, line: 437, column: 37)
!1629 = !DILocation(line: 438, column: 48, scope: !1627)
!1630 = !DILocation(line: 438, column: 34, scope: !1627, atomGroup: 33, atomRank: 2)
!1631 = !DILocation(line: 438, scope: !1627, atomGroup: 34, atomRank: 2)
!1632 = !DILocation(line: 438, scope: !1627)
!1633 = !DILocation(line: 438, column: 34, scope: !1627, atomGroup: 33, atomRank: 1)
!1634 = !DILocation(line: 438, scope: !1635)
!1635 = distinct !DILexicalBlock(scope: !1636, file: !127, line: 438, column: 61)
!1636 = distinct !DILexicalBlock(scope: !1627, file: !127, line: 438, column: 55)
!1637 = !DILocation(line: 438, column: 197, scope: !1636)
!1638 = !DILocation(line: 438, column: 209, scope: !1636)
!1639 = !DILocation(line: 438, column: 213, scope: !1636)
!1640 = !DILocation(line: 438, column: 213, scope: !1636, atomGroup: 35, atomRank: 2)
!1641 = !DILocation(line: 438, column: 213, scope: !1636, atomGroup: 35, atomRank: 1)
!1642 = !DILocation(line: 438, column: 217, scope: !1636)
!1643 = !DILocation(line: 438, scope: !1644)
!1644 = distinct !DILexicalBlock(scope: !1645, file: !127, line: 438, column: 230)
!1645 = distinct !DILexicalBlock(scope: !1627, file: !127, line: 438, column: 224)
!1646 = !DILocation(line: 438, column: 355, scope: !1645)
!1647 = !DILocation(line: 438, column: 487, scope: !1648)
!1648 = distinct !DILexicalBlock(scope: !1645, file: !127, line: 438, column: 487)
!1649 = !DILocation(line: 438, column: 505, scope: !1648)
!1650 = !DILocation(line: 438, column: 510, scope: !1648, atomGroup: 37, atomRank: 2)
!1651 = !DILocation(line: 438, column: 510, scope: !1648, atomGroup: 37, atomRank: 1)
!1652 = !DILocation(line: 438, column: 530, scope: !1653)
!1653 = distinct !DILexicalBlock(scope: !1648, file: !127, line: 438, column: 516)
!1654 = !DILocation(line: 438, column: 539, scope: !1653, atomGroup: 38, atomRank: 1)
!1655 = !DILocation(line: 438, column: 545, scope: !1653)
!1656 = !DILocation(line: 438, column: 556, scope: !1657)
!1657 = distinct !DILexicalBlock(scope: !1648, file: !127, line: 438, column: 556)
!1658 = !DILocation(line: 438, column: 570, scope: !1657, atomGroup: 39, atomRank: 2)
!1659 = !DILocation(line: 438, scope: !1657)
!1660 = !DILocation(line: 438, column: 570, scope: !1657, atomGroup: 39, atomRank: 1)
!1661 = !DILocation(line: 438, column: 599, scope: !1662, atomGroup: 40, atomRank: 1)
!1662 = distinct !DILexicalBlock(scope: !1657, file: !127, line: 438, column: 576)
!1663 = !DILocation(line: 438, column: 605, scope: !1662)
!1664 = !DILocation(line: 438, column: 635, scope: !1665, atomGroup: 41, atomRank: 1)
!1665 = distinct !DILexicalBlock(scope: !1657, file: !127, line: 438, column: 612)
!1666 = !DILocation(line: 438, column: 645, scope: !1628)
!1667 = !DILocation(line: 438, column: 657, scope: !1628)
!1668 = !DILocation(line: 438, column: 666, scope: !1628, atomGroup: 42, atomRank: 1)
!1669 = !DILocation(line: 439, column: 9, scope: !1628)
!1670 = !DILocation(line: 441, column: 1, scope: !1483)
!1671 = !DILocation(line: 441, column: 1, scope: !1483, atomGroup: 43, atomRank: 1)
!1672 = !DISubprogram(name: "Flash_Advance", scope: !83, file: !83, line: 101, type: !1110, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1673 = !DISubprogram(name: "Flash_GotoLabel", scope: !83, file: !83, line: 104, type: !1674, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1674 = !DISubroutineType(types: !1675)
!1675 = !{null, !1034, !1450, !44}
!1676 = !DISubprogram(name: "UbScore_SetPage", scope: !33, file: !33, line: 172, type: !1677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1677 = !DISubroutineType(types: !1678)
!1678 = !{null, !1060, !44}
!1679 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !83, file: !83, line: 106, type: !1680, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1680 = !DISubroutineType(types: !1681)
!1681 = !{null, !1034, !1451, !1450}
!1682 = !DISubprogram(name: "Rand_Range", scope: !83, file: !83, line: 98, type: !1683, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1683 = !DISubroutineType(types: !1684)
!1684 = !{!79, !79}
!1685 = distinct !DISubprogram(name: "MisResult_UpdateVoice", scope: !127, file: !127, line: 447, type: !270, scopeLine: 447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1686 = !DILocation(line: 448, column: 9, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1685, file: !127, line: 448, column: 9)
!1688 = !DILocation(line: 448, column: 20, scope: !1687)
!1689 = !DILocation(line: 448, column: 26, scope: !1687)
!1690 = !DILocation(line: 448, column: 26, scope: !1687, atomGroup: 1, atomRank: 2)
!1691 = !DILocation(line: 448, column: 26, scope: !1687, atomGroup: 1, atomRank: 1)
!1692 = !DILocation(line: 451, column: 9, scope: !1693)
!1693 = distinct !DILexicalBlock(scope: !1685, file: !127, line: 451, column: 9)
!1694 = !DILocation(line: 451, column: 21, scope: !1693)
!1695 = !DILocation(line: 451, column: 31, scope: !1693, atomGroup: 3, atomRank: 2)
!1696 = !DILocation(line: 451, column: 31, scope: !1693, atomGroup: 3, atomRank: 1)
!1697 = !DILocation(line: 452, column: 25, scope: !1698)
!1698 = distinct !DILexicalBlock(scope: !1699, file: !127, line: 452, column: 13)
!1699 = distinct !DILexicalBlock(scope: !1693, file: !127, line: 451, column: 37)
!1700 = !DILocation(line: 452, column: 34, scope: !1698, atomGroup: 4, atomRank: 2)
!1701 = !DILocation(line: 452, column: 34, scope: !1698, atomGroup: 4, atomRank: 1)
!1702 = !DILocation(line: 455, column: 25, scope: !1703)
!1703 = distinct !DILexicalBlock(scope: !1699, file: !127, line: 455, column: 13)
!1704 = !DILocation(line: 455, column: 35, scope: !1703, atomGroup: 6, atomRank: 2)
!1705 = !DILocation(line: 455, column: 41, scope: !1703, atomGroup: 6, atomRank: 1)
!1706 = !DILocation(line: 455, column: 44, scope: !1703)
!1707 = !DILocation(line: 455, column: 61, scope: !1703, atomGroup: 7, atomRank: 2)
!1708 = !DILocation(line: 466, column: 13, scope: !1685)
!1709 = !DILocation(line: 455, column: 66, scope: !1703, atomGroup: 7, atomRank: 1)
!1710 = !DILocation(line: 455, column: 81, scope: !1703)
!1711 = !DILocation(line: 455, column: 105, scope: !1703)
!1712 = !DILocation(line: 455, column: 90, scope: !1703, atomGroup: 8, atomRank: 2)
!1713 = !DILocation(line: 455, column: 66, scope: !1703, atomGroup: 8, atomRank: 1)
!1714 = !DILocation(line: 456, column: 25, scope: !1715)
!1715 = distinct !DILexicalBlock(scope: !1716, file: !127, line: 456, column: 17)
!1716 = distinct !DILexicalBlock(scope: !1703, file: !127, line: 455, column: 116)
!1717 = !DILocation(line: 456, column: 37, scope: !1715)
!1718 = !DILocation(line: 456, column: 37, scope: !1715, atomGroup: 9, atomRank: 2)
!1719 = !DILocation(line: 456, column: 37, scope: !1715, atomGroup: 9, atomRank: 1)
!1720 = !DILocation(line: 457, column: 17, scope: !1721)
!1721 = distinct !DILexicalBlock(scope: !1715, file: !127, line: 456, column: 51)
!1722 = !DILocation(line: 458, column: 17, scope: !1721)
!1723 = !DILocation(line: 459, column: 17, scope: !1721)
!1724 = !DILocation(line: 459, column: 29, scope: !1721)
!1725 = !DILocation(line: 459, column: 39, scope: !1721, atomGroup: 10, atomRank: 1)
!1726 = !DILocation(line: 460, column: 13, scope: !1721)
!1727 = !DILocation(line: 464, column: 31, scope: !1728, atomGroup: 12, atomRank: 1)
!1728 = distinct !DILexicalBlock(scope: !1693, file: !127, line: 463, column: 12)
!1729 = !DILocation(line: 466, column: 25, scope: !1685)
!1730 = !DILocation(line: 466, column: 25, scope: !1685, atomGroup: 13, atomRank: 2)
!1731 = !DILocation(line: 466, column: 5, scope: !1685, atomGroup: 13, atomRank: 1)
!1732 = !DILocation(line: 468, column: 21, scope: !1733)
!1733 = distinct !DILexicalBlock(scope: !1685, file: !127, line: 466, column: 35)
!1734 = !DILocation(line: 468, column: 31, scope: !1733, atomGroup: 14, atomRank: 1)
!1735 = !DILocation(line: 469, column: 9, scope: !1733)
!1736 = !DILocation(line: 469, column: 21, scope: !1733)
!1737 = !DILocation(line: 469, column: 29, scope: !1733)
!1738 = !DILocation(line: 469, column: 29, scope: !1733, atomGroup: 15, atomRank: 2)
!1739 = !DILocation(line: 469, column: 29, scope: !1733, atomGroup: 15, atomRank: 1)
!1740 = !DILocation(line: 470, column: 9, scope: !1733, atomGroup: 16, atomRank: 1)
!1741 = !DILocation(line: 472, column: 21, scope: !1733)
!1742 = !DILocation(line: 472, column: 31, scope: !1733, atomGroup: 17, atomRank: 1)
!1743 = !DILocation(line: 473, column: 9, scope: !1733)
!1744 = !DILocation(line: 473, column: 21, scope: !1733)
!1745 = !DILocation(line: 473, column: 29, scope: !1733)
!1746 = !DILocation(line: 473, column: 29, scope: !1733, atomGroup: 18, atomRank: 2)
!1747 = !DILocation(line: 473, column: 29, scope: !1733, atomGroup: 18, atomRank: 1)
!1748 = !DILocation(line: 474, column: 9, scope: !1733, atomGroup: 19, atomRank: 1)
!1749 = !DILocation(line: 476, column: 21, scope: !1733)
!1750 = !DILocation(line: 476, column: 31, scope: !1733, atomGroup: 20, atomRank: 1)
!1751 = !DILocation(line: 477, column: 9, scope: !1733, atomGroup: 21, atomRank: 1)
!1752 = !DILocation(line: 479, column: 21, scope: !1733)
!1753 = !DILocation(line: 479, column: 31, scope: !1733, atomGroup: 22, atomRank: 1)
!1754 = !DILocation(line: 480, column: 9, scope: !1733, atomGroup: 23, atomRank: 1)
!1755 = !DILocation(line: 482, column: 21, scope: !1733)
!1756 = !DILocation(line: 482, column: 31, scope: !1733, atomGroup: 24, atomRank: 1)
!1757 = !DILocation(line: 483, column: 9, scope: !1733, atomGroup: 25, atomRank: 1)
!1758 = !DILocation(line: 485, column: 21, scope: !1733)
!1759 = !DILocation(line: 485, column: 31, scope: !1733, atomGroup: 26, atomRank: 1)
!1760 = !DILocation(line: 486, column: 9, scope: !1733, atomGroup: 27, atomRank: 1)
!1761 = !DILocation(line: 488, column: 21, scope: !1733)
!1762 = !DILocation(line: 488, column: 31, scope: !1733, atomGroup: 28, atomRank: 1)
!1763 = !DILocation(line: 489, column: 9, scope: !1733)
!1764 = !DILocation(line: 489, column: 21, scope: !1733)
!1765 = !DILocation(line: 489, column: 29, scope: !1733)
!1766 = !DILocation(line: 489, column: 29, scope: !1733, atomGroup: 29, atomRank: 2)
!1767 = !DILocation(line: 489, column: 29, scope: !1733, atomGroup: 29, atomRank: 1)
!1768 = !DILocation(line: 490, column: 9, scope: !1733, atomGroup: 30, atomRank: 1)
!1769 = !DILocation(line: 494, column: 30, scope: !1733, atomGroup: 31, atomRank: 1)
!1770 = !DILocation(line: 495, column: 9, scope: !1733)
!1771 = !DILocation(line: 495, column: 21, scope: !1733)
!1772 = !DILocation(line: 495, column: 31, scope: !1733, atomGroup: 32, atomRank: 1)
!1773 = !DILocation(line: 496, column: 9, scope: !1733, atomGroup: 33, atomRank: 1)
!1774 = !DILocation(line: 498, column: 9, scope: !1775)
!1775 = distinct !DILexicalBlock(scope: !1685, file: !127, line: 498, column: 9)
!1776 = !DILocation(line: 498, column: 21, scope: !1775)
!1777 = !DILocation(line: 498, column: 30, scope: !1775, atomGroup: 34, atomRank: 2)
!1778 = !DILocation(line: 498, column: 30, scope: !1775, atomGroup: 34, atomRank: 1)
!1779 = !DILocation(line: 499, column: 30, scope: !1780, atomGroup: 35, atomRank: 1)
!1780 = distinct !DILexicalBlock(scope: !1775, file: !127, line: 498, column: 37)
!1781 = !DILocation(line: 501, column: 9, scope: !1782)
!1782 = distinct !DILexicalBlock(scope: !1685, file: !127, line: 501, column: 9)
!1783 = !DILocation(line: 500, column: 5, scope: !1780)
!1784 = !DILocation(line: 501, column: 21, scope: !1782)
!1785 = !DILocation(line: 501, column: 31, scope: !1782, atomGroup: 36, atomRank: 2)
!1786 = !DILocation(line: 501, column: 31, scope: !1782, atomGroup: 36, atomRank: 1)
!1787 = !DILocation(line: 502, column: 44, scope: !1788)
!1788 = distinct !DILexicalBlock(scope: !1782, file: !127, line: 501, column: 38)
!1789 = !DILocation(line: 502, column: 32, scope: !1788)
!1790 = !DILocation(line: 502, column: 9, scope: !1788)
!1791 = !DILocation(line: 503, column: 33, scope: !1788)
!1792 = !DILocation(line: 503, column: 45, scope: !1788)
!1793 = !DILocation(line: 503, column: 45, scope: !1788, atomGroup: 37, atomRank: 2)
!1794 = !DILocation(line: 503, column: 21, scope: !1788)
!1795 = !DILocation(line: 503, column: 31, scope: !1788, atomGroup: 37, atomRank: 1)
!1796 = !DILocation(line: 504, column: 5, scope: !1788)
!1797 = !DILocation(line: 505, column: 1, scope: !1685, atomGroup: 38, atomRank: 1)
!1798 = !DISubprogram(name: "Voice_GetStat", scope: !83, file: !83, line: 126, type: !1072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1799 = !DISubprogram(name: "Voice_StopWithLip", scope: !33, file: !33, line: 35, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1800 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !83, file: !83, line: 127, type: !1801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1801 = !DISubroutineType(types: !1802)
!1802 = !{null, !1021, !44, !44}
!1803 = distinct !DISubprogram(name: "MisResult_Input", scope: !127, file: !127, line: 516, type: !1804, scopeLine: 516, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1806, keyInstructions: true)
!1804 = !DISubroutineType(types: !1805)
!1805 = !{null, !448}
!1806 = !{!1807, !1808, !1809, !1810, !1811, !1815, !1820, !1821, !1824, !1827, !1830}
!1807 = !DILocalVariable(name: "result", arg: 1, scope: !1803, file: !127, line: 516, type: !448)
!1808 = !DILocalVariable(name: "up", scope: !1803, file: !127, line: 517, type: !44)
!1809 = !DILocalVariable(name: "down", scope: !1803, file: !127, line: 518, type: !44)
!1810 = !DILocalVariable(name: "confirm", scope: !1803, file: !127, line: 519, type: !44)
!1811 = !DILocalVariable(name: "isBonus", scope: !1812, file: !127, line: 543, type: !44)
!1812 = distinct !DILexicalBlock(scope: !1813, file: !127, line: 542, column: 35)
!1813 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 542, column: 13)
!1814 = distinct !DILexicalBlock(scope: !1803, file: !127, line: 540, column: 32)
!1815 = !DILocalVariable(name: "n", scope: !1816, file: !127, line: 554, type: !44)
!1816 = distinct !DILexicalBlock(scope: !1817, file: !127, line: 553, column: 30)
!1817 = distinct !DILexicalBlock(scope: !1818, file: !127, line: 553, column: 21)
!1818 = distinct !DILexicalBlock(scope: !1819, file: !127, line: 545, column: 127)
!1819 = distinct !DILexicalBlock(scope: !1812, file: !127, line: 545, column: 17)
!1820 = !DILabel(scope: !1818, name: "check", file: !127, line: 565, column: 13)
!1821 = !DILabel(scope: !1822, name: "done", file: !127, line: 567, column: 17)
!1822 = distinct !DILexicalBlock(scope: !1823, file: !127, line: 566, column: 101)
!1823 = distinct !DILexicalBlock(scope: !1818, file: !127, line: 566, column: 21)
!1824 = !DILocalVariable(name: "i", scope: !1825, file: !127, line: 575, type: !44)
!1825 = distinct !DILexicalBlock(scope: !1826, file: !127, line: 573, column: 22)
!1826 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 573, column: 13)
!1827 = !DILocalVariable(name: "index", scope: !1828, file: !127, line: 578, type: !44)
!1828 = distinct !DILexicalBlock(scope: !1829, file: !127, line: 577, column: 94)
!1829 = distinct !DILexicalBlock(scope: !1825, file: !127, line: 577, column: 13)
!1830 = !DILocalVariable(name: "isBonus", scope: !1828, file: !127, line: 579, type: !44)
!1831 = !DILocation(line: 0, scope: !1803)
!1832 = !DILocation(line: 517, column: 22, scope: !1803)
!1833 = !DILocation(line: 517, column: 33, scope: !1803, atomGroup: 1, atomRank: 2)
!1834 = !DILocation(line: 518, column: 35, scope: !1803, atomGroup: 2, atomRank: 2)
!1835 = !DILocation(line: 519, column: 27, scope: !1803)
!1836 = !DILocation(line: 519, column: 39, scope: !1803, atomGroup: 3, atomRank: 2)
!1837 = !DILocation(line: 521, column: 9, scope: !1838)
!1838 = distinct !DILexicalBlock(scope: !1803, file: !127, line: 521, column: 9)
!1839 = !DILocation(line: 521, column: 21, scope: !1838)
!1840 = !DILocation(line: 521, column: 27, scope: !1838, atomGroup: 4, atomRank: 2)
!1841 = !DILocation(line: 521, column: 32, scope: !1838, atomGroup: 4, atomRank: 1)
!1842 = !DILocation(line: 521, column: 47, scope: !1838)
!1843 = !DILocation(line: 521, column: 35, scope: !1838, atomGroup: 5, atomRank: 2)
!1844 = !DILocation(line: 521, column: 32, scope: !1838, atomGroup: 5, atomRank: 1)
!1845 = !DILocation(line: 522, column: 25, scope: !1846)
!1846 = distinct !DILexicalBlock(scope: !1847, file: !127, line: 522, column: 13)
!1847 = distinct !DILexicalBlock(scope: !1838, file: !127, line: 521, column: 56)
!1848 = !DILocation(line: 522, column: 33, scope: !1846, atomGroup: 6, atomRank: 2)
!1849 = !DILocation(line: 522, column: 33, scope: !1846, atomGroup: 6, atomRank: 1)
!1850 = !DILocation(line: 524, column: 25, scope: !1851)
!1851 = distinct !DILexicalBlock(scope: !1846, file: !127, line: 522, column: 39)
!1852 = !DILocation(line: 524, column: 31, scope: !1851)
!1853 = !DILocation(line: 524, column: 31, scope: !1851, atomGroup: 7, atomRank: 2)
!1854 = !DILocation(line: 524, column: 31, scope: !1851, atomGroup: 7, atomRank: 1)
!1855 = !DILocation(line: 524, column: 37, scope: !1851)
!1856 = !DILocation(line: 524, column: 49, scope: !1851)
!1857 = !DILocation(line: 524, column: 55, scope: !1851)
!1858 = !DILocation(line: 524, column: 55, scope: !1851, atomGroup: 8, atomRank: 2)
!1859 = !DILocation(line: 524, column: 55, scope: !1851, atomGroup: 8, atomRank: 1)
!1860 = !DILocation(line: 524, column: 61, scope: !1851)
!1861 = !DILocation(line: 524, column: 73, scope: !1851)
!1862 = !DILocation(line: 524, column: 79, scope: !1851, atomGroup: 9, atomRank: 1)
!1863 = !DILocation(line: 525, column: 9, scope: !1851)
!1864 = !DILocation(line: 526, column: 42, scope: !1865)
!1865 = distinct !DILexicalBlock(scope: !1846, file: !127, line: 525, column: 16)
!1866 = !DILocation(line: 526, column: 29, scope: !1865)
!1867 = !DILocation(line: 526, column: 13, scope: !1865)
!1868 = !DILocation(line: 0, scope: !1846)
!1869 = !DILocation(line: 529, column: 9, scope: !1847)
!1870 = !DILocation(line: 529, column: 21, scope: !1847)
!1871 = !DILocation(line: 529, column: 29, scope: !1847, atomGroup: 12, atomRank: 1)
!1872 = !DILocation(line: 531, column: 11, scope: !1873)
!1873 = distinct !DILexicalBlock(scope: !1803, file: !127, line: 531, column: 9)
!1874 = !DILocation(line: 530, column: 5, scope: !1847)
!1875 = !DILocation(line: 531, column: 32, scope: !1873)
!1876 = !DILocation(line: 531, column: 38, scope: !1873)
!1877 = !DILocation(line: 531, column: 38, scope: !1873, atomGroup: 13, atomRank: 2)
!1878 = !DILocation(line: 531, column: 9, scope: !1873, atomGroup: 13, atomRank: 1)
!1879 = !DILocation(line: 534, column: 9, scope: !1880)
!1880 = distinct !DILexicalBlock(scope: !1803, file: !127, line: 534, column: 9)
!1881 = !DILocation(line: 534, column: 20, scope: !1880)
!1882 = !DILocation(line: 534, column: 26, scope: !1880)
!1883 = !DILocation(line: 534, column: 26, scope: !1880, atomGroup: 15, atomRank: 2)
!1884 = !DILocation(line: 534, column: 26, scope: !1880, atomGroup: 15, atomRank: 1)
!1885 = !DILocation(line: 537, column: 23, scope: !1886)
!1886 = distinct !DILexicalBlock(scope: !1803, file: !127, line: 537, column: 9)
!1887 = !DILocation(line: 537, column: 29, scope: !1886)
!1888 = !DILocation(line: 537, column: 29, scope: !1886, atomGroup: 17, atomRank: 2)
!1889 = !DILocation(line: 537, column: 9, scope: !1886, atomGroup: 17, atomRank: 1)
!1890 = !DILocation(line: 538, column: 27, scope: !1891, atomGroup: 18, atomRank: 2)
!1891 = distinct !DILexicalBlock(scope: !1886, file: !127, line: 537, column: 35)
!1892 = !DILocation(line: 538, column: 27, scope: !1891, atomGroup: 18, atomRank: 1)
!1893 = !DILocation(line: 540, column: 13, scope: !1803)
!1894 = !DILocation(line: 539, column: 5, scope: !1891)
!1895 = !DILocation(line: 540, column: 25, scope: !1803)
!1896 = !DILocation(line: 540, column: 25, scope: !1803, atomGroup: 19, atomRank: 2)
!1897 = !DILocation(line: 540, column: 5, scope: !1803, atomGroup: 19, atomRank: 1)
!1898 = !DILocation(line: 542, column: 25, scope: !1813)
!1899 = !DILocation(line: 542, column: 13, scope: !1813, atomGroup: 20, atomRank: 2)
!1900 = !DILocation(line: 542, column: 13, scope: !1813, atomGroup: 20, atomRank: 1)
!1901 = !DILocation(line: 543, column: 39, scope: !1812)
!1902 = !DILocation(line: 543, column: 44, scope: !1812, atomGroup: 21, atomRank: 3)
!1903 = !DILocation(line: 543, column: 44, scope: !1812, atomGroup: 21, atomRank: 2)
!1904 = !DILocation(line: 0, scope: !1812)
!1905 = !DILocation(line: 545, column: 48, scope: !1819)
!1906 = !DILocation(line: 545, column: 35, scope: !1819)
!1907 = !DILocation(line: 545, column: 76, scope: !1819)
!1908 = !DILocation(line: 545, column: 111, scope: !1819)
!1909 = !DILocation(line: 545, column: 91, scope: !1819)
!1910 = !DILocation(line: 545, column: 81, scope: !1819)
!1911 = !DILocation(line: 545, column: 17, scope: !1819)
!1912 = !DILocation(line: 545, column: 17, scope: !1819, atomGroup: 22, atomRank: 2)
!1913 = !DILocation(line: 597, column: 13, scope: !1914)
!1914 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 597, column: 13)
!1915 = !DILocation(line: 545, column: 17, scope: !1819, atomGroup: 22, atomRank: 1)
!1916 = !DILocation(line: 546, column: 29, scope: !1818)
!1917 = !DILocation(line: 546, column: 33, scope: !1818)
!1918 = !DILocation(line: 546, column: 33, scope: !1818, atomGroup: 23, atomRank: 2)
!1919 = !DILocation(line: 546, column: 33, scope: !1818, atomGroup: 23, atomRank: 1)
!1920 = !DILocation(line: 0, scope: !1817)
!1921 = !DILocation(line: 553, column: 21, scope: !1817, atomGroup: 24, atomRank: 1)
!1922 = !DILocation(line: 0, scope: !1816)
!1923 = !DILocation(line: 556, column: 42, scope: !1924)
!1924 = distinct !DILexicalBlock(scope: !1816, file: !127, line: 556, column: 25)
!1925 = !DILocation(line: 556, column: 46, scope: !1924, atomGroup: 26, atomRank: 2)
!1926 = !DILocation(line: 566, column: 90, scope: !1823)
!1927 = !DILocation(line: 560, column: 62, scope: !1928)
!1928 = distinct !DILexicalBlock(scope: !1929, file: !127, line: 560, column: 25)
!1929 = distinct !DILexicalBlock(scope: !1817, file: !127, line: 559, column: 24)
!1930 = !DILocation(line: 560, column: 42, scope: !1928)
!1931 = !DILocation(line: 560, column: 72, scope: !1928, atomGroup: 28, atomRank: 2)
!1932 = !DILocation(line: 560, column: 72, scope: !1928, atomGroup: 28, atomRank: 1)
!1933 = !DILocation(line: 565, column: 13, scope: !1818)
!1934 = !DILocation(line: 566, column: 59, scope: !1823)
!1935 = !DILocation(line: 566, column: 70, scope: !1823)
!1936 = !DILocation(line: 566, column: 38, scope: !1823, atomGroup: 31, atomRank: 2)
!1937 = !DILocation(line: 566, column: 38, scope: !1823, atomGroup: 31, atomRank: 1)
!1938 = !DILocation(line: 567, column: 17, scope: !1822)
!1939 = !DILocation(line: 568, column: 33, scope: !1822)
!1940 = !DILocation(line: 568, column: 42, scope: !1822, atomGroup: 32, atomRank: 1)
!1941 = !DILocation(line: 569, column: 21, scope: !1822)
!1942 = !DILocation(line: 569, column: 33, scope: !1822)
!1943 = !DILocation(line: 569, column: 42, scope: !1822, atomGroup: 33, atomRank: 1)
!1944 = !DILocation(line: 570, column: 17, scope: !1822)
!1945 = !DILocation(line: 573, column: 13, scope: !1826, atomGroup: 34, atomRank: 2)
!1946 = !DILocation(line: 573, column: 13, scope: !1826, atomGroup: 34, atomRank: 1)
!1947 = !DILocation(line: 0, scope: !1825)
!1948 = !DILocation(line: 577, column: 47, scope: !1829)
!1949 = !DILocation(line: 577, column: 78, scope: !1829)
!1950 = !DILocation(line: 577, column: 58, scope: !1829)
!1951 = !DILocation(line: 577, column: 27, scope: !1829, atomGroup: 163, atomRank: 1)
!1952 = !DILocation(line: 577, column: 13, scope: !1825, atomGroup: 164, atomRank: 1)
!1953 = !DILocation(line: 0, scope: !1828)
!1954 = !DILocation(line: 581, column: 23, scope: !1955, atomGroup: 40, atomRank: 2)
!1955 = distinct !DILexicalBlock(scope: !1828, file: !127, line: 581, column: 21)
!1956 = !DILocation(line: 581, column: 23, scope: !1955, atomGroup: 40, atomRank: 1)
!1957 = !DILocation(line: 588, column: 17, scope: !1828)
!1958 = !DILocation(line: 588, column: 44, scope: !1828)
!1959 = !DILocation(line: 588, column: 56, scope: !1828)
!1960 = !DILocation(line: 588, column: 43, scope: !1828)
!1961 = !DILocation(line: 588, column: 25, scope: !1828)
!1962 = !DILocation(line: 588, column: 24, scope: !1828)
!1963 = !DILocation(line: 588, column: 17, scope: !1828, atomGroup: 46, atomRank: 1)
!1964 = !DILocation(line: 577, column: 90, scope: !1829, atomGroup: 47, atomRank: 2)
!1965 = !DILocation(line: 577, column: 29, scope: !1829)
!1966 = !DILocation(line: 577, column: 27, scope: !1829, atomGroup: 36, atomRank: 1)
!1967 = !DILocation(line: 577, column: 13, scope: !1825, atomGroup: 37, atomRank: 1)
!1968 = distinct !{!1968, !1969, !1970}
!1969 = !DILocation(line: 577, column: 13, scope: !1825)
!1970 = !DILocation(line: 590, column: 13, scope: !1825)
!1971 = !DILocation(line: 591, column: 25, scope: !1825)
!1972 = !DILocation(line: 591, column: 34, scope: !1825, atomGroup: 49, atomRank: 1)
!1973 = !DILocation(line: 592, column: 32, scope: !1825)
!1974 = !DILocation(line: 592, column: 44, scope: !1825)
!1975 = !DILocation(line: 592, column: 44, scope: !1825, atomGroup: 50, atomRank: 2)
!1976 = !DILocation(line: 592, column: 25, scope: !1825)
!1977 = !DILocation(line: 592, column: 30, scope: !1825, atomGroup: 50, atomRank: 1)
!1978 = !DILocation(line: 593, column: 32, scope: !1825)
!1979 = !DILocation(line: 593, column: 50, scope: !1825)
!1980 = !DILocation(line: 593, column: 81, scope: !1825)
!1981 = !DILocation(line: 593, column: 61, scope: !1825, atomGroup: 51, atomRank: 2)
!1982 = !DILocation(line: 593, column: 25, scope: !1825)
!1983 = !DILocation(line: 593, column: 30, scope: !1825, atomGroup: 51, atomRank: 1)
!1984 = !DILocation(line: 594, column: 32, scope: !1825)
!1985 = !DILocation(line: 594, column: 44, scope: !1825)
!1986 = !DILocation(line: 594, column: 44, scope: !1825, atomGroup: 52, atomRank: 2)
!1987 = !DILocation(line: 594, column: 25, scope: !1825)
!1988 = !DILocation(line: 594, column: 30, scope: !1825, atomGroup: 52, atomRank: 1)
!1989 = !DILocation(line: 595, column: 30, scope: !1825)
!1990 = !DILocation(line: 595, column: 42, scope: !1825)
!1991 = !DILocation(line: 595, column: 29, scope: !1825)
!1992 = !DILocation(line: 595, column: 61, scope: !1825)
!1993 = !DILocation(line: 595, column: 13, scope: !1825)
!1994 = !DILocation(line: 596, column: 9, scope: !1825)
!1995 = !DILocation(line: 597, column: 25, scope: !1914)
!1996 = !DILocation(line: 597, column: 13, scope: !1914, atomGroup: 53, atomRank: 2)
!1997 = !DILocation(line: 597, column: 13, scope: !1914, atomGroup: 53, atomRank: 1)
!1998 = !DILocation(line: 598, column: 29, scope: !1999)
!1999 = distinct !DILexicalBlock(scope: !2000, file: !127, line: 598, column: 17)
!2000 = distinct !DILexicalBlock(scope: !1914, file: !127, line: 597, column: 35)
!2001 = !DILocation(line: 598, column: 48, scope: !1999)
!2002 = !DILocation(line: 598, column: 34, scope: !1999, atomGroup: 54, atomRank: 2)
!2003 = !DILocation(line: 598, scope: !1999, atomGroup: 55, atomRank: 2)
!2004 = !DILocation(line: 598, scope: !1999)
!2005 = !DILocation(line: 598, column: 34, scope: !1999, atomGroup: 54, atomRank: 1)
!2006 = !DILocation(line: 598, scope: !2007)
!2007 = distinct !DILexicalBlock(scope: !2008, file: !127, line: 598, column: 61)
!2008 = distinct !DILexicalBlock(scope: !1999, file: !127, line: 598, column: 55)
!2009 = !DILocation(line: 598, column: 229, scope: !2008)
!2010 = !DILocation(line: 598, column: 241, scope: !2008)
!2011 = !DILocation(line: 598, column: 245, scope: !2008)
!2012 = !DILocation(line: 598, column: 245, scope: !2008, atomGroup: 56, atomRank: 2)
!2013 = !DILocation(line: 598, column: 245, scope: !2008, atomGroup: 56, atomRank: 1)
!2014 = !DILocation(line: 598, column: 249, scope: !2008)
!2015 = !DILocation(line: 598, scope: !2016)
!2016 = distinct !DILexicalBlock(scope: !2017, file: !127, line: 598, column: 262)
!2017 = distinct !DILexicalBlock(scope: !1999, file: !127, line: 598, column: 256)
!2018 = !DILocation(line: 598, column: 432, scope: !2019)
!2019 = distinct !DILexicalBlock(scope: !2017, file: !127, line: 598, column: 432)
!2020 = !DILocation(line: 598, column: 450, scope: !2019)
!2021 = !DILocation(line: 598, column: 455, scope: !2019, atomGroup: 58, atomRank: 2)
!2022 = !DILocation(line: 598, column: 455, scope: !2019, atomGroup: 58, atomRank: 1)
!2023 = !DILocation(line: 598, column: 475, scope: !2024)
!2024 = distinct !DILexicalBlock(scope: !2019, file: !127, line: 598, column: 461)
!2025 = !DILocation(line: 598, column: 484, scope: !2024, atomGroup: 59, atomRank: 1)
!2026 = !DILocation(line: 598, column: 490, scope: !2024)
!2027 = !DILocation(line: 598, column: 501, scope: !2028)
!2028 = distinct !DILexicalBlock(scope: !2019, file: !127, line: 598, column: 501)
!2029 = !DILocation(line: 598, column: 515, scope: !2028, atomGroup: 60, atomRank: 2)
!2030 = !DILocation(line: 598, scope: !2028)
!2031 = !DILocation(line: 598, column: 515, scope: !2028, atomGroup: 60, atomRank: 1)
!2032 = !DILocation(line: 598, column: 544, scope: !2033, atomGroup: 61, atomRank: 1)
!2033 = distinct !DILexicalBlock(scope: !2028, file: !127, line: 598, column: 521)
!2034 = !DILocation(line: 598, column: 550, scope: !2033)
!2035 = !DILocation(line: 598, column: 580, scope: !2036, atomGroup: 62, atomRank: 1)
!2036 = distinct !DILexicalBlock(scope: !2028, file: !127, line: 598, column: 557)
!2037 = !DILocation(line: 598, column: 590, scope: !2000)
!2038 = !DILocation(line: 598, column: 602, scope: !2000)
!2039 = !DILocation(line: 598, column: 611, scope: !2000, atomGroup: 63, atomRank: 1)
!2040 = !DILocation(line: 600, column: 13, scope: !2041)
!2041 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 600, column: 13)
!2042 = !DILocation(line: 599, column: 9, scope: !2000)
!2043 = !DILocation(line: 600, column: 25, scope: !2041)
!2044 = !DILocation(line: 600, column: 51, scope: !2041)
!2045 = !DILocation(line: 600, column: 82, scope: !2041)
!2046 = !DILocation(line: 600, column: 62, scope: !2041)
!2047 = !DILocation(line: 600, column: 30, scope: !2041, atomGroup: 64, atomRank: 2)
!2048 = !DILocation(line: 600, column: 30, scope: !2041, atomGroup: 64, atomRank: 1)
!2049 = !DILocation(line: 601, column: 25, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2041, file: !127, line: 600, column: 93)
!2051 = !DILocation(line: 601, column: 31, scope: !2050, atomGroup: 65, atomRank: 1)
!2052 = !DILocation(line: 602, column: 9, scope: !2050)
!2053 = !DILocation(line: 605, column: 13, scope: !2054, atomGroup: 67, atomRank: 2)
!2054 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 605, column: 13)
!2055 = !DILocation(line: 605, column: 13, scope: !2054, atomGroup: 67, atomRank: 1)
!2056 = !DILocation(line: 606, column: 29, scope: !2057)
!2057 = distinct !DILexicalBlock(scope: !2058, file: !127, line: 606, column: 17)
!2058 = distinct !DILexicalBlock(scope: !2054, file: !127, line: 605, column: 17)
!2059 = !DILocation(line: 606, column: 34, scope: !2057, atomGroup: 68, atomRank: 2)
!2060 = !DILocation(line: 606, column: 34, scope: !2057, atomGroup: 68, atomRank: 1)
!2061 = !DILocation(line: 607, column: 33, scope: !2062, atomGroup: 69, atomRank: 2)
!2062 = distinct !DILexicalBlock(scope: !2057, file: !127, line: 606, column: 39)
!2063 = !DILocation(line: 607, column: 33, scope: !2062, atomGroup: 69, atomRank: 1)
!2064 = !DILocation(line: 608, column: 21, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !2062, file: !127, line: 608, column: 21)
!2066 = !DILocation(line: 608, column: 33, scope: !2065)
!2067 = !DILocation(line: 608, column: 38, scope: !2065, atomGroup: 70, atomRank: 2)
!2068 = !DILocation(line: 0, scope: !2065)
!2069 = !DILocation(line: 613, column: 17, scope: !2062)
!2070 = !DILocation(line: 614, column: 13, scope: !2062)
!2071 = !DILocation(line: 615, column: 20, scope: !2072, atomGroup: 71, atomRank: 2)
!2072 = distinct !DILexicalBlock(scope: !2054, file: !127, line: 615, column: 20)
!2073 = !DILocation(line: 615, column: 20, scope: !2072, atomGroup: 71, atomRank: 1)
!2074 = !DILocation(line: 616, column: 29, scope: !2075)
!2075 = distinct !DILexicalBlock(scope: !2076, file: !127, line: 616, column: 17)
!2076 = distinct !DILexicalBlock(scope: !2072, file: !127, line: 615, column: 26)
!2077 = !DILocation(line: 616, column: 48, scope: !2075)
!2078 = !DILocation(line: 616, column: 34, scope: !2075, atomGroup: 72, atomRank: 2)
!2079 = !DILocation(line: 616, column: 34, scope: !2075, atomGroup: 72, atomRank: 1)
!2080 = !DILocation(line: 617, column: 33, scope: !2081, atomGroup: 73, atomRank: 2)
!2081 = distinct !DILexicalBlock(scope: !2075, file: !127, line: 616, column: 55)
!2082 = !DILocation(line: 617, column: 33, scope: !2081, atomGroup: 73, atomRank: 1)
!2083 = !DILocation(line: 618, column: 21, scope: !2084)
!2084 = distinct !DILexicalBlock(scope: !2081, file: !127, line: 618, column: 21)
!2085 = !DILocation(line: 618, column: 33, scope: !2084)
!2086 = !DILocation(line: 618, column: 38, scope: !2084, atomGroup: 74, atomRank: 2)
!2087 = !DILocation(line: 0, scope: !2084)
!2088 = !DILocation(line: 623, column: 17, scope: !2081)
!2089 = !DILocation(line: 624, column: 13, scope: !2081)
!2090 = !DILocation(line: 625, column: 20, scope: !2091, atomGroup: 75, atomRank: 2)
!2091 = distinct !DILexicalBlock(scope: !2072, file: !127, line: 625, column: 20)
!2092 = !DILocation(line: 625, column: 20, scope: !2091, atomGroup: 75, atomRank: 1)
!2093 = !DILocation(line: 626, column: 31, scope: !2094, atomGroup: 76, atomRank: 1)
!2094 = distinct !DILexicalBlock(scope: !2091, file: !127, line: 625, column: 29)
!2095 = !DILocation(line: 627, column: 13, scope: !2094)
!2096 = !DILocation(line: 627, column: 25, scope: !2094)
!2097 = !DILocation(line: 627, column: 30, scope: !2094, atomGroup: 77, atomRank: 1)
!2098 = !DILocation(line: 628, column: 13, scope: !2094)
!2099 = !DILocation(line: 628, column: 25, scope: !2094)
!2100 = !DILocation(line: 628, column: 31, scope: !2094, atomGroup: 78, atomRank: 1)
!2101 = !DILocation(line: 629, column: 17, scope: !2102)
!2102 = distinct !DILexicalBlock(scope: !2094, file: !127, line: 629, column: 17)
!2103 = !DILocation(line: 629, column: 29, scope: !2102)
!2104 = !DILocation(line: 629, column: 34, scope: !2102, atomGroup: 79, atomRank: 2)
!2105 = !DILocation(line: 0, scope: !2102)
!2106 = !DILocation(line: 634, column: 13, scope: !2094)
!2107 = !DILocation(line: 635, column: 9, scope: !2094)
!2108 = !DILocation(line: 638, column: 29, scope: !1814)
!2109 = !DILocation(line: 638, column: 29, scope: !1814, atomGroup: 81, atomRank: 2)
!2110 = !DILocation(line: 638, column: 9, scope: !1814, atomGroup: 81, atomRank: 1)
!2111 = !DILocation(line: 640, column: 29, scope: !2112)
!2112 = distinct !DILexicalBlock(scope: !2113, file: !127, line: 640, column: 17)
!2113 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 638, column: 35)
!2114 = !DILocation(line: 640, column: 35, scope: !2112, atomGroup: 82, atomRank: 2)
!2115 = !DILocation(line: 640, column: 35, scope: !2112, atomGroup: 82, atomRank: 1)
!2116 = !DILocation(line: 641, column: 33, scope: !2117, atomGroup: 83, atomRank: 1)
!2117 = distinct !DILexicalBlock(scope: !2112, file: !127, line: 640, column: 41)
!2118 = !DILocation(line: 642, column: 36, scope: !2117)
!2119 = !DILocation(line: 642, column: 48, scope: !2117)
!2120 = !DILocation(line: 642, column: 35, scope: !2117)
!2121 = !DILocation(line: 642, column: 17, scope: !2117)
!2122 = !DILocation(line: 643, column: 43, scope: !2117)
!2123 = !DILocation(line: 643, column: 55, scope: !2117)
!2124 = !DILocation(line: 643, column: 61, scope: !2117, atomGroup: 84, atomRank: 2)
!2125 = !DILocation(line: 643, column: 35, scope: !2117)
!2126 = !DILocation(line: 643, column: 41, scope: !2117, atomGroup: 84, atomRank: 1)
!2127 = !DILocation(line: 644, column: 17, scope: !2117)
!2128 = !DILocation(line: 644, column: 29, scope: !2117)
!2129 = !DILocation(line: 644, column: 38, scope: !2117, atomGroup: 85, atomRank: 1)
!2130 = !DILocation(line: 645, column: 13, scope: !2117)
!2131 = !DILocation(line: 648, column: 50, scope: !2132)
!2132 = distinct !DILexicalBlock(scope: !2113, file: !127, line: 648, column: 17)
!2133 = !DILocation(line: 648, column: 37, scope: !2132)
!2134 = !DILocation(line: 648, column: 17, scope: !2132)
!2135 = !DILocation(line: 648, column: 17, scope: !2132, atomGroup: 87, atomRank: 2)
!2136 = !DILocation(line: 648, column: 17, scope: !2132, atomGroup: 87, atomRank: 1)
!2137 = !DILocation(line: 649, column: 17, scope: !2138)
!2138 = distinct !DILexicalBlock(scope: !2132, file: !127, line: 648, column: 64)
!2139 = !DILocation(line: 649, column: 29, scope: !2138)
!2140 = !DILocation(line: 649, column: 33, scope: !2138)
!2141 = !DILocation(line: 649, column: 33, scope: !2138, atomGroup: 88, atomRank: 2)
!2142 = !DILocation(line: 649, column: 33, scope: !2138, atomGroup: 88, atomRank: 1)
!2143 = !DILocation(line: 650, column: 17, scope: !2138)
!2144 = !DILocation(line: 650, column: 29, scope: !2138)
!2145 = !DILocation(line: 650, column: 35, scope: !2138, atomGroup: 89, atomRank: 1)
!2146 = !DILocation(line: 651, column: 36, scope: !2138)
!2147 = !DILocation(line: 651, column: 48, scope: !2138)
!2148 = !DILocation(line: 651, column: 35, scope: !2138)
!2149 = !DILocation(line: 651, column: 17, scope: !2138)
!2150 = !DILocation(line: 652, column: 45, scope: !2138)
!2151 = !DILocation(line: 652, column: 63, scope: !2138)
!2152 = !DILocation(line: 652, column: 63, scope: !2138, atomGroup: 90, atomRank: 2)
!2153 = !DILocation(line: 652, column: 35, scope: !2138)
!2154 = !DILocation(line: 652, column: 43, scope: !2138, atomGroup: 90, atomRank: 1)
!2155 = !DILocation(line: 653, column: 13, scope: !2138)
!2156 = !DILocation(line: 656, column: 29, scope: !2157)
!2157 = distinct !DILexicalBlock(scope: !2113, file: !127, line: 656, column: 17)
!2158 = !DILocation(line: 656, column: 35, scope: !2157, atomGroup: 92, atomRank: 2)
!2159 = !DILocation(line: 656, column: 35, scope: !2157, atomGroup: 92, atomRank: 1)
!2160 = !DILocation(line: 657, column: 33, scope: !2161, atomGroup: 93, atomRank: 1)
!2161 = distinct !DILexicalBlock(scope: !2157, file: !127, line: 656, column: 41)
!2162 = !DILocation(line: 658, column: 36, scope: !2161)
!2163 = !DILocation(line: 658, column: 48, scope: !2161)
!2164 = !DILocation(line: 658, column: 35, scope: !2161)
!2165 = !DILocation(line: 658, column: 17, scope: !2161)
!2166 = !DILocation(line: 659, column: 13, scope: !2161)
!2167 = !DILocation(line: 662, column: 53, scope: !2168)
!2168 = distinct !DILexicalBlock(scope: !2113, file: !127, line: 662, column: 17)
!2169 = !DILocation(line: 662, column: 34, scope: !2168)
!2170 = !DILocation(line: 662, column: 89, scope: !2168)
!2171 = !DILocation(line: 662, column: 101, scope: !2168)
!2172 = !DILocation(line: 662, column: 62, scope: !2168)
!2173 = !DILocation(line: 662, column: 17, scope: !2168)
!2174 = !DILocation(line: 662, column: 17, scope: !2168, atomGroup: 95, atomRank: 2)
!2175 = !DILocation(line: 662, column: 17, scope: !2168, atomGroup: 95, atomRank: 1)
!2176 = !DILocation(line: 663, column: 17, scope: !2177)
!2177 = distinct !DILexicalBlock(scope: !2168, file: !127, line: 662, column: 130)
!2178 = !DILocation(line: 663, column: 29, scope: !2177)
!2179 = !DILocation(line: 663, column: 33, scope: !2177)
!2180 = !DILocation(line: 663, column: 33, scope: !2177, atomGroup: 96, atomRank: 2)
!2181 = !DILocation(line: 663, column: 33, scope: !2177, atomGroup: 96, atomRank: 1)
!2182 = !DILocation(line: 664, column: 36, scope: !2177)
!2183 = !DILocation(line: 664, column: 48, scope: !2177)
!2184 = !DILocation(line: 664, column: 35, scope: !2177)
!2185 = !DILocation(line: 664, column: 17, scope: !2177)
!2186 = !DILocation(line: 665, column: 13, scope: !2177)
!2187 = !DILocation(line: 666, column: 43, scope: !2188)
!2188 = distinct !DILexicalBlock(scope: !2113, file: !127, line: 666, column: 17)
!2189 = !DILocation(line: 666, column: 55, scope: !2188)
!2190 = !DILocation(line: 666, column: 61, scope: !2188, atomGroup: 97, atomRank: 2)
!2191 = !DILocation(line: 666, column: 61, scope: !2188, atomGroup: 97, atomRank: 1)
!2192 = !DILocation(line: 667, column: 61, scope: !2193, atomGroup: 98, atomRank: 1)
!2193 = distinct !DILexicalBlock(scope: !2188, file: !127, line: 666, column: 74)
!2194 = !DILocation(line: 668, column: 13, scope: !2193)
!2195 = !DILocation(line: 671, column: 17, scope: !2196, atomGroup: 100, atomRank: 2)
!2196 = distinct !DILexicalBlock(scope: !2113, file: !127, line: 671, column: 17)
!2197 = !DILocation(line: 671, column: 17, scope: !2196, atomGroup: 100, atomRank: 1)
!2198 = !DILocation(line: 672, column: 46, scope: !2199)
!2199 = distinct !DILexicalBlock(scope: !2196, file: !127, line: 671, column: 26)
!2200 = !DILocation(line: 672, column: 33, scope: !2199)
!2201 = !DILocation(line: 672, column: 17, scope: !2199)
!2202 = !DILocation(line: 673, column: 21, scope: !2203)
!2203 = distinct !DILexicalBlock(scope: !2199, file: !127, line: 673, column: 21)
!2204 = !DILocation(line: 673, column: 33, scope: !2203)
!2205 = !DILocation(line: 673, column: 21, scope: !2203, atomGroup: 101, atomRank: 2)
!2206 = !DILocation(line: 673, column: 21, scope: !2203, atomGroup: 101, atomRank: 1)
!2207 = !DILocation(line: 674, column: 33, scope: !2208)
!2208 = distinct !DILexicalBlock(scope: !2203, file: !127, line: 673, column: 43)
!2209 = !DILocation(line: 674, column: 39, scope: !2208, atomGroup: 102, atomRank: 1)
!2210 = !DILocation(line: 675, column: 17, scope: !2208)
!2211 = !DILocation(line: 675, column: 40, scope: !2212)
!2212 = distinct !DILexicalBlock(scope: !2203, file: !127, line: 675, column: 28)
!2213 = !DILocation(line: 675, column: 47, scope: !2212, atomGroup: 103, atomRank: 2)
!2214 = !DILocation(line: 675, column: 47, scope: !2212, atomGroup: 103, atomRank: 1)
!2215 = !DILocation(line: 676, column: 33, scope: !2216)
!2216 = distinct !DILexicalBlock(scope: !2212, file: !127, line: 675, column: 53)
!2217 = !DILocation(line: 676, column: 39, scope: !2216, atomGroup: 104, atomRank: 1)
!2218 = !DILocation(line: 677, column: 25, scope: !2219)
!2219 = distinct !DILexicalBlock(scope: !2216, file: !127, line: 677, column: 25)
!2220 = !DILocation(line: 677, column: 37, scope: !2219)
!2221 = !DILocation(line: 677, column: 44, scope: !2219, atomGroup: 105, atomRank: 2)
!2222 = !DILocation(line: 677, column: 44, scope: !2219, atomGroup: 105, atomRank: 1)
!2223 = !DILocation(line: 678, column: 25, scope: !2224)
!2224 = distinct !DILexicalBlock(scope: !2219, file: !127, line: 677, column: 50)
!2225 = !DILocation(line: 679, column: 21, scope: !2224)
!2226 = !DILocation(line: 680, column: 25, scope: !2227)
!2227 = distinct !DILexicalBlock(scope: !2219, file: !127, line: 679, column: 28)
!2228 = !DILocation(line: 683, column: 33, scope: !2229)
!2229 = distinct !DILexicalBlock(scope: !2212, file: !127, line: 682, column: 24)
!2230 = !DILocation(line: 683, column: 39, scope: !2229)
!2231 = !DILocation(line: 683, column: 39, scope: !2229, atomGroup: 106, atomRank: 2)
!2232 = !DILocation(line: 683, column: 39, scope: !2229, atomGroup: 106, atomRank: 1)
!2233 = !DILocation(line: 683, column: 45, scope: !2229)
!2234 = !DILocation(line: 683, column: 57, scope: !2229)
!2235 = !DILocation(line: 683, column: 63, scope: !2229)
!2236 = !DILocation(line: 683, column: 63, scope: !2229, atomGroup: 107, atomRank: 2)
!2237 = !DILocation(line: 683, column: 63, scope: !2229, atomGroup: 107, atomRank: 1)
!2238 = !DILocation(line: 683, column: 69, scope: !2229)
!2239 = !DILocation(line: 683, column: 81, scope: !2229)
!2240 = !DILocation(line: 683, column: 87, scope: !2229, atomGroup: 108, atomRank: 1)
!2241 = !DILocation(line: 683, column: 93, scope: !2229)
!2242 = !DILocation(line: 683, column: 105, scope: !2229)
!2243 = !DILocation(line: 683, column: 111, scope: !2229, atomGroup: 109, atomRank: 1)
!2244 = !DILocation(line: 685, column: 17, scope: !2199)
!2245 = !DILocation(line: 686, column: 13, scope: !2199)
!2246 = !DILocation(line: 689, column: 13, scope: !2247)
!2247 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 689, column: 13)
!2248 = !DILocation(line: 689, column: 25, scope: !2247)
!2249 = !DILocation(line: 689, column: 30, scope: !2247, atomGroup: 111, atomRank: 2)
!2250 = !DILocation(line: 689, column: 35, scope: !2247, atomGroup: 111, atomRank: 1)
!2251 = !DILocation(line: 689, column: 55, scope: !2247, atomGroup: 112, atomRank: 2)
!2252 = !DILocation(line: 689, column: 60, scope: !2247, atomGroup: 112, atomRank: 1)
!2253 = !DILocation(line: 691, column: 34, scope: !2254, atomGroup: 114, atomRank: 2)
!2254 = distinct !DILexicalBlock(scope: !2255, file: !127, line: 691, column: 17)
!2255 = distinct !DILexicalBlock(scope: !2247, file: !127, line: 689, column: 72)
!2256 = !DILocation(line: 691, column: 34, scope: !2254, atomGroup: 114, atomRank: 1)
!2257 = !DILocation(line: 692, column: 46, scope: !2258)
!2258 = distinct !DILexicalBlock(scope: !2254, file: !127, line: 691, column: 39)
!2259 = !DILocation(line: 692, column: 58, scope: !2258)
!2260 = !DILocation(line: 692, column: 45, scope: !2258)
!2261 = !DILocation(line: 692, column: 25, scope: !2258)
!2262 = !DILocation(line: 692, column: 24, scope: !2258)
!2263 = !DILocation(line: 692, column: 17, scope: !2258, atomGroup: 116, atomRank: 1)
!2264 = !DILocation(line: 694, column: 45, scope: !2258)
!2265 = !DILocation(line: 694, column: 63, scope: !2258)
!2266 = !DILocation(line: 694, column: 63, scope: !2258, atomGroup: 117, atomRank: 2)
!2267 = !DILocation(line: 694, column: 35, scope: !2258)
!2268 = !DILocation(line: 694, column: 43, scope: !2258, atomGroup: 117, atomRank: 1)
!2269 = !DILocation(line: 695, column: 17, scope: !2258)
!2270 = !DILocation(line: 695, column: 43, scope: !2258)
!2271 = !DILocation(line: 695, column: 61, scope: !2258)
!2272 = !DILocation(line: 695, column: 42, scope: !2258)
!2273 = !DILocation(line: 695, column: 97, scope: !2258)
!2274 = !DILocation(line: 695, column: 109, scope: !2258)
!2275 = !DILocation(line: 695, column: 70, scope: !2258)
!2276 = !DILocation(line: 695, column: 25, scope: !2258)
!2277 = !DILocation(line: 695, column: 24, scope: !2258)
!2278 = !DILocation(line: 695, column: 17, scope: !2258, atomGroup: 119, atomRank: 1)
!2279 = !DILocation(line: 698, column: 43, scope: !2280)
!2280 = distinct !DILexicalBlock(scope: !2281, file: !127, line: 697, column: 46)
!2281 = distinct !DILexicalBlock(scope: !2254, file: !127, line: 697, column: 24)
!2282 = !DILocation(line: 698, column: 61, scope: !2280)
!2283 = !DILocation(line: 698, column: 42, scope: !2280)
!2284 = !DILocation(line: 698, column: 97, scope: !2280)
!2285 = !DILocation(line: 698, column: 109, scope: !2280)
!2286 = !DILocation(line: 698, column: 70, scope: !2280)
!2287 = !DILocation(line: 698, column: 25, scope: !2280)
!2288 = !DILocation(line: 698, column: 24, scope: !2280)
!2289 = !DILocation(line: 698, column: 17, scope: !2280, atomGroup: 122, atomRank: 1)
!2290 = !DILocation(line: 701, column: 43, scope: !2291)
!2291 = distinct !DILexicalBlock(scope: !2255, file: !127, line: 701, column: 17)
!2292 = !DILocation(line: 701, column: 55, scope: !2291)
!2293 = !DILocation(line: 701, column: 61, scope: !2291, atomGroup: 123, atomRank: 2)
!2294 = !DILocation(line: 701, column: 61, scope: !2291, atomGroup: 123, atomRank: 1)
!2295 = !DILocation(line: 702, column: 61, scope: !2296, atomGroup: 124, atomRank: 1)
!2296 = distinct !DILexicalBlock(scope: !2291, file: !127, line: 701, column: 74)
!2297 = !DILocation(line: 703, column: 13, scope: !2296)
!2298 = !DILocation(line: 704, column: 32, scope: !2255)
!2299 = !DILocation(line: 704, column: 44, scope: !2255)
!2300 = !DILocation(line: 704, column: 31, scope: !2255)
!2301 = !DILocation(line: 704, column: 13, scope: !2255)
!2302 = !DILocation(line: 705, column: 32, scope: !2255)
!2303 = !DILocation(line: 705, column: 44, scope: !2255)
!2304 = !DILocation(line: 705, column: 31, scope: !2255)
!2305 = !DILocation(line: 705, column: 13, scope: !2255)
!2306 = !DILocation(line: 706, column: 13, scope: !2255)
!2307 = !DILocation(line: 706, column: 25, scope: !2255)
!2308 = !DILocation(line: 706, column: 30, scope: !2255, atomGroup: 125, atomRank: 1)
!2309 = !DILocation(line: 707, column: 9, scope: !2255)
!2310 = !DILocation(line: 710, column: 13, scope: !2311, atomGroup: 127, atomRank: 2)
!2311 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 710, column: 13)
!2312 = !DILocation(line: 710, column: 13, scope: !2311, atomGroup: 127, atomRank: 1)
!2313 = !DILocation(line: 711, column: 13, scope: !2314)
!2314 = distinct !DILexicalBlock(scope: !2311, file: !127, line: 710, column: 22)
!2315 = !DILocation(line: 712, column: 21, scope: !2314, atomGroup: 128, atomRank: 1)
!2316 = !DILocation(line: 713, column: 13, scope: !2314)
!2317 = !DILocation(line: 714, column: 9, scope: !2314)
!2318 = !DILocation(line: 717, column: 13, scope: !2319, atomGroup: 130, atomRank: 2)
!2319 = distinct !DILexicalBlock(scope: !1814, file: !127, line: 717, column: 13)
!2320 = !DILocation(line: 717, column: 13, scope: !2319, atomGroup: 130, atomRank: 1)
!2321 = !DILocation(line: 718, column: 42, scope: !2322)
!2322 = distinct !DILexicalBlock(scope: !2319, file: !127, line: 717, column: 22)
!2323 = !DILocation(line: 718, column: 29, scope: !2322)
!2324 = !DILocation(line: 718, column: 13, scope: !2322)
!2325 = !DILocation(line: 719, column: 13, scope: !2322)
!2326 = !DILocation(line: 719, column: 25, scope: !2322)
!2327 = !DILocation(line: 719, column: 31, scope: !2322)
!2328 = !DILocation(line: 719, column: 31, scope: !2322, atomGroup: 131, atomRank: 2)
!2329 = !DILocation(line: 719, column: 31, scope: !2322, atomGroup: 131, atomRank: 1)
!2330 = !DILocation(line: 719, column: 37, scope: !2322)
!2331 = !DILocation(line: 719, column: 49, scope: !2322)
!2332 = !DILocation(line: 719, column: 55, scope: !2322)
!2333 = !DILocation(line: 719, column: 55, scope: !2322, atomGroup: 132, atomRank: 2)
!2334 = !DILocation(line: 719, column: 55, scope: !2322, atomGroup: 132, atomRank: 1)
!2335 = !DILocation(line: 719, column: 61, scope: !2322)
!2336 = !DILocation(line: 719, column: 73, scope: !2322)
!2337 = !DILocation(line: 719, column: 79, scope: !2322, atomGroup: 133, atomRank: 1)
!2338 = !DILocation(line: 719, column: 85, scope: !2322)
!2339 = !DILocation(line: 719, column: 97, scope: !2322)
!2340 = !DILocation(line: 719, column: 103, scope: !2322, atomGroup: 134, atomRank: 1)
!2341 = !DILocation(line: 720, column: 13, scope: !2322)
!2342 = !DILocation(line: 721, column: 9, scope: !2322)
!2343 = !DILocation(line: 726, column: 1, scope: !1803, atomGroup: 136, atomRank: 1)
!2344 = !DISubprogram(name: "UbScore_CountLine", scope: !33, file: !33, line: 169, type: !2345, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2345 = !DISubroutineType(types: !2346)
!2346 = !{!44, !1060, !44, !44, !44}
!2347 = !DISubprogram(name: "UbScore_PlateGoto", scope: !33, file: !33, line: 173, type: !2348, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2348 = !DISubroutineType(types: !2349)
!2349 = !{null, !1034, !44, !44}
!2350 = !DISubprogram(name: "UbScore_ConvertStep", scope: !33, file: !33, line: 171, type: !2351, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2351 = !DISubroutineType(types: !2352)
!2352 = !{!44, !1060, !44}
!2353 = !DISubprogram(name: "UbScore_Transfer", scope: !33, file: !33, line: 168, type: !2354, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2354 = !DISubroutineType(types: !2355)
!2355 = !{!44, !448, !448, !44, !2356}
!2356 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !39, line: 21, baseType: !2357)
!2357 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!2358 = !DISubprogram(name: "ColorFade_StartOut", scope: !83, file: !83, line: 140, type: !495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2359 = distinct !DISubprogram(name: "MisResult_Run", scope: !127, file: !127, line: 774, type: !1072, scopeLine: 774, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2360, keyInstructions: true)
!2360 = !{!2361, !2362}
!2361 = !DILocalVariable(name: "section", arg: 1, scope: !2359, file: !127, line: 774, type: !44)
!2362 = !DILocalVariable(name: "result", scope: !2359, file: !127, line: 775, type: !44)
!2363 = distinct !DIAssignID()
!2364 = distinct !DIAssignID()
!2365 = !DILocation(line: 0, scope: !2359)
!2366 = !DILocation(line: 775, column: 5, scope: !2359)
!2367 = !DILocation(line: 775, column: 9, scope: !2359, atomGroup: 1, atomRank: 1)
!2368 = distinct !DIAssignID()
!2369 = !DILocation(line: 777, column: 5, scope: !2359)
!2370 = !DILocation(line: 778, column: 5, scope: !2359)
!2371 = !DILocation(line: 779, column: 5, scope: !2359)
!2372 = !DILocation(line: 780, column: 9, scope: !2373)
!2373 = distinct !DILexicalBlock(scope: !2359, file: !127, line: 779, column: 15)
!2374 = !DILocation(line: 781, column: 9, scope: !2373)
!2375 = !DILocation(line: 782, column: 9, scope: !2373)
!2376 = !DILocation(line: 783, column: 9, scope: !2373)
!2377 = !DILocation(line: 784, column: 9, scope: !2373)
!2378 = !DILocation(line: 785, column: 9, scope: !2373)
!2379 = !DILocation(line: 786, column: 9, scope: !2373)
!2380 = !DILocation(line: 787, column: 9, scope: !2373)
!2381 = !DILocation(line: 0, scope: !269, inlinedAt: !2382)
!2382 = distinct !DILocation(line: 789, column: 9, scope: !2373)
!2383 = !DILocation(line: 732, column: 5, scope: !269, inlinedAt: !2382)
!2384 = !DILocation(line: 732, column: 24, scope: !269, inlinedAt: !2382, atomGroup: 1, atomRank: 1)
!2385 = distinct !DIAssignID()
!2386 = distinct !DIAssignID()
!2387 = !DILocation(line: 734, column: 22, scope: !269, inlinedAt: !2382)
!2388 = !DILocation(line: 734, column: 34, scope: !269, inlinedAt: !2382)
!2389 = !DILocation(line: 734, column: 15, scope: !269, inlinedAt: !2382)
!2390 = !DILocation(line: 734, column: 15, scope: !269, inlinedAt: !2382, atomGroup: 2, atomRank: 2)
!2391 = !DILocation(line: 734, column: 13, scope: !269, inlinedAt: !2382, atomGroup: 2, atomRank: 1)
!2392 = distinct !DIAssignID()
!2393 = !DILocation(line: 735, column: 29, scope: !269, inlinedAt: !2382)
!2394 = !DILocation(line: 735, column: 29, scope: !269, inlinedAt: !2382, atomGroup: 3, atomRank: 2)
!2395 = !DILocation(line: 735, column: 15, scope: !269, inlinedAt: !2382, atomGroup: 3, atomRank: 1)
!2396 = distinct !DIAssignID()
!2397 = !DILocation(line: 736, column: 26, scope: !269, inlinedAt: !2382)
!2398 = !DILocation(line: 736, column: 26, scope: !269, inlinedAt: !2382, atomGroup: 4, atomRank: 2)
!2399 = !DILocation(line: 736, column: 12, scope: !269, inlinedAt: !2382, atomGroup: 4, atomRank: 1)
!2400 = distinct !DIAssignID()
!2401 = !DILocation(line: 737, column: 27, scope: !269, inlinedAt: !2382)
!2402 = !DILocation(line: 737, column: 27, scope: !269, inlinedAt: !2382, atomGroup: 5, atomRank: 2)
!2403 = !DILocation(line: 737, column: 13, scope: !269, inlinedAt: !2382, atomGroup: 5, atomRank: 1)
!2404 = distinct !DIAssignID()
!2405 = !DILocation(line: 738, column: 32, scope: !269, inlinedAt: !2382)
!2406 = !DILocation(line: 738, column: 32, scope: !269, inlinedAt: !2382, atomGroup: 6, atomRank: 2)
!2407 = !DILocation(line: 738, column: 12, scope: !269, inlinedAt: !2382, atomGroup: 6, atomRank: 1)
!2408 = distinct !DIAssignID()
!2409 = !DILocation(line: 739, column: 47, scope: !269, inlinedAt: !2382, atomGroup: 8, atomRank: 1)
!2410 = !DILocation(line: 739, column: 98, scope: !269, inlinedAt: !2382, atomGroup: 10, atomRank: 2)
!2411 = !DILocation(line: 739, column: 119, scope: !269, inlinedAt: !2382, atomGroup: 10, atomRank: 1)
!2412 = !DILocation(line: 739, column: 134, scope: !269, inlinedAt: !2382)
!2413 = !DILocation(line: 739, column: 159, scope: !269, inlinedAt: !2382)
!2414 = !DILocation(line: 739, column: 189, scope: !269, inlinedAt: !2382)
!2415 = !DILocation(line: 739, column: 169, scope: !269, inlinedAt: !2382)
!2416 = !DILocation(line: 739, column: 139, scope: !269, inlinedAt: !2382)
!2417 = !DILocation(line: 739, column: 47, scope: !269, inlinedAt: !2382, atomGroup: 7, atomRank: 2)
!2418 = !DILocation(line: 739, column: 7, scope: !269, inlinedAt: !2382)
!2419 = !DILocation(line: 739, column: 19, scope: !269, inlinedAt: !2382, atomGroup: 7, atomRank: 1)
!2420 = distinct !DIAssignID()
!2421 = !DILocation(line: 740, column: 28, scope: !269, inlinedAt: !2382)
!2422 = !DILocation(line: 740, column: 28, scope: !269, inlinedAt: !2382, atomGroup: 11, atomRank: 2)
!2423 = !DILocation(line: 740, column: 14, scope: !269, inlinedAt: !2382, atomGroup: 11, atomRank: 1)
!2424 = distinct !DIAssignID()
!2425 = distinct !DIAssignID()
!2426 = !DILocation(line: 742, column: 13, scope: !269, inlinedAt: !2382, atomGroup: 13, atomRank: 1)
!2427 = distinct !DIAssignID()
!2428 = !DILocation(line: 743, column: 27, scope: !269, inlinedAt: !2382)
!2429 = !DILocation(line: 743, column: 33, scope: !269, inlinedAt: !2382)
!2430 = !DILocation(line: 743, column: 39, scope: !269, inlinedAt: !2382, atomGroup: 14, atomRank: 2)
!2431 = !DILocation(line: 743, column: 13, scope: !269, inlinedAt: !2382, atomGroup: 14, atomRank: 1)
!2432 = distinct !DIAssignID()
!2433 = !DILocation(line: 744, column: 35, scope: !269, inlinedAt: !2382)
!2434 = !DILocation(line: 744, column: 35, scope: !269, inlinedAt: !2382, atomGroup: 15, atomRank: 2)
!2435 = !DILocation(line: 744, column: 15, scope: !269, inlinedAt: !2382, atomGroup: 15, atomRank: 1)
!2436 = distinct !DIAssignID()
!2437 = !DILocation(line: 745, column: 41, scope: !269, inlinedAt: !2382)
!2438 = !DILocation(line: 745, column: 53, scope: !269, inlinedAt: !2382)
!2439 = !DILocation(line: 745, column: 53, scope: !269, inlinedAt: !2382, atomGroup: 16, atomRank: 2)
!2440 = !DILocation(line: 745, column: 13, scope: !269, inlinedAt: !2382, atomGroup: 16, atomRank: 1)
!2441 = distinct !DIAssignID()
!2442 = !DILocation(line: 746, column: 41, scope: !269, inlinedAt: !2382)
!2443 = !DILocation(line: 746, column: 41, scope: !269, inlinedAt: !2382, atomGroup: 17, atomRank: 3)
!2444 = !DILocation(line: 746, column: 17, scope: !269, inlinedAt: !2382, atomGroup: 17, atomRank: 2)
!2445 = !DILocation(line: 746, column: 15, scope: !269, inlinedAt: !2382, atomGroup: 17, atomRank: 1)
!2446 = distinct !DIAssignID()
!2447 = !DILocation(line: 746, column: 84, scope: !269, inlinedAt: !2382)
!2448 = !DILocation(line: 746, column: 84, scope: !269, inlinedAt: !2382, atomGroup: 18, atomRank: 3)
!2449 = !DILocation(line: 746, column: 60, scope: !269, inlinedAt: !2382, atomGroup: 18, atomRank: 2)
!2450 = !DILocation(line: 746, column: 58, scope: !269, inlinedAt: !2382, atomGroup: 18, atomRank: 1)
!2451 = distinct !DIAssignID()
!2452 = !DILocation(line: 746, column: 129, scope: !269, inlinedAt: !2382)
!2453 = !DILocation(line: 746, column: 129, scope: !269, inlinedAt: !2382, atomGroup: 19, atomRank: 3)
!2454 = !DILocation(line: 746, column: 105, scope: !269, inlinedAt: !2382, atomGroup: 19, atomRank: 2)
!2455 = !DILocation(line: 746, column: 103, scope: !269, inlinedAt: !2382, atomGroup: 19, atomRank: 1)
!2456 = distinct !DIAssignID()
!2457 = !DILocation(line: 747, column: 9, scope: !2458, inlinedAt: !2382)
!2458 = distinct !DILexicalBlock(scope: !269, file: !127, line: 747, column: 9)
!2459 = !DILocation(line: 747, column: 26, scope: !2458, inlinedAt: !2382, atomGroup: 20, atomRank: 2)
!2460 = !DILocation(line: 748, column: 46, scope: !269, inlinedAt: !2382)
!2461 = !DILocation(line: 747, column: 26, scope: !2458, inlinedAt: !2382, atomGroup: 20, atomRank: 1)
!2462 = !DILocation(line: 747, column: 59, scope: !2458, inlinedAt: !2382)
!2463 = !DILocation(line: 747, column: 45, scope: !2458, inlinedAt: !2382, atomGroup: 21, atomRank: 2)
!2464 = !DILocation(line: 747, column: 41, scope: !2458, inlinedAt: !2382, atomGroup: 21, atomRank: 1)
!2465 = distinct !DIAssignID()
!2466 = !DILocation(line: 747, column: 32, scope: !2458, inlinedAt: !2382)
!2467 = !DILocation(line: 748, column: 58, scope: !269, inlinedAt: !2382)
!2468 = !DILocation(line: 748, column: 83, scope: !269, inlinedAt: !2382)
!2469 = !DILocalVariable(name: "out", arg: 1, scope: !2470, file: !2471, line: 3, type: !1450)
!2470 = distinct !DISubprogram(name: "mission100_line", scope: !2471, file: !2471, line: 3, type: !2472, scopeLine: 3, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2474, keyInstructions: true)
!2471 = !DIFile(filename: "port/include/ultimate_text.inc", directory: "/tmp/bt3")
!2472 = !DISubroutineType(types: !2473)
!2473 = !{null, !1450, !45, !1021, !45}
!2474 = !{!2469, !2475, !2476, !2477, !2478, !2479}
!2475 = !DILocalVariable(name: "capacity", arg: 2, scope: !2470, file: !2471, line: 3, type: !45)
!2476 = !DILocalVariable(name: "table", arg: 3, scope: !2470, file: !2471, line: 3, type: !1021)
!2477 = !DILocalVariable(name: "line", arg: 4, scope: !2470, file: !2471, line: 3, type: !45)
!2478 = !DILocalVariable(name: "entries", scope: !2470, file: !2471, line: 4, type: !118)
!2479 = !DILocalVariable(name: "source", scope: !2470, file: !2471, line: 6, type: !119)
!2480 = !DILocation(line: 0, scope: !2470, inlinedAt: !2481)
!2481 = distinct !DILocation(line: 748, column: 5, scope: !269, inlinedAt: !2382)
!2482 = !DILocation(line: 5, column: 9, scope: !2483, inlinedAt: !2481, atomGroup: 2, atomRank: 2)
!2483 = distinct !DILexicalBlock(scope: !2470, file: !2471, line: 5, column: 8)
!2484 = !DILocation(line: 5, column: 14, scope: !2483, inlinedAt: !2481, atomGroup: 2, atomRank: 1)
!2485 = !DILocation(line: 5, column: 39, scope: !2483, inlinedAt: !2481)
!2486 = !DILocation(line: 5, column: 44, scope: !2483, inlinedAt: !2481)
!2487 = !DILocation(line: 5, column: 54, scope: !2483, inlinedAt: !2481)
!2488 = !DILocation(line: 5, column: 42, scope: !2483, inlinedAt: !2481, atomGroup: 4, atomRank: 2)
!2489 = !DILocation(line: 5, column: 22, scope: !2483, inlinedAt: !2481, atomGroup: 4, atomRank: 1)
!2490 = !DILocation(line: 6, column: 56, scope: !2470, inlinedAt: !2481)
!2491 = !DILocation(line: 6, column: 89, scope: !2470, inlinedAt: !2481)
!2492 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2481)
!2493 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2481, atomGroup: 6, atomRank: 2)
!2494 = !DILocation(line: 7, column: 8, scope: !2495, inlinedAt: !2481)
!2495 = distinct !DILexicalBlock(scope: !2470, file: !2471, line: 7, column: 8)
!2496 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2481, atomGroup: 7, atomRank: 2)
!2497 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2481, atomGroup: 7, atomRank: 1)
!2498 = !DILocation(line: 7, column: 24, scope: !2495, inlinedAt: !2481)
!2499 = !DILocation(line: 749, column: 11, scope: !2500, inlinedAt: !2382)
!2500 = distinct !DILexicalBlock(scope: !269, file: !127, line: 749, column: 9)
!2501 = !DILocation(line: 749, column: 17, scope: !2500, inlinedAt: !2382, atomGroup: 22, atomRank: 2)
!2502 = !DILocation(line: 749, column: 17, scope: !2500, inlinedAt: !2382, atomGroup: 22, atomRank: 1)
!2503 = !DILocation(line: 750, column: 13, scope: !2504, inlinedAt: !2382)
!2504 = distinct !DILexicalBlock(scope: !2505, file: !127, line: 750, column: 13)
!2505 = distinct !DILexicalBlock(scope: !2500, file: !127, line: 749, column: 37)
!2506 = !DILocation(line: 750, column: 25, scope: !2504, inlinedAt: !2382)
!2507 = !DILocation(line: 750, column: 32, scope: !2504, inlinedAt: !2382, atomGroup: 23, atomRank: 2)
!2508 = !DILocation(line: 750, column: 32, scope: !2504, inlinedAt: !2382, atomGroup: 23, atomRank: 1)
!2509 = !DILocation(line: 750, column: 93, scope: !2504, inlinedAt: !2382)
!2510 = !DILocation(line: 750, column: 81, scope: !2504, inlinedAt: !2382)
!2511 = !DILocation(line: 0, scope: !2470, inlinedAt: !2512)
!2512 = distinct !DILocation(line: 750, column: 38, scope: !2504, inlinedAt: !2382)
!2513 = !DILocation(line: 5, column: 9, scope: !2483, inlinedAt: !2512, atomGroup: 2, atomRank: 2)
!2514 = !DILocation(line: 5, column: 14, scope: !2483, inlinedAt: !2512, atomGroup: 2, atomRank: 1)
!2515 = !DILocation(line: 5, column: 44, scope: !2483, inlinedAt: !2512)
!2516 = !DILocation(line: 5, column: 42, scope: !2483, inlinedAt: !2512, atomGroup: 4, atomRank: 2)
!2517 = !DILocation(line: 5, column: 22, scope: !2483, inlinedAt: !2512, atomGroup: 4, atomRank: 1)
!2518 = !DILocation(line: 6, column: 56, scope: !2470, inlinedAt: !2512)
!2519 = !DILocation(line: 6, column: 89, scope: !2470, inlinedAt: !2512)
!2520 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2512)
!2521 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2512, atomGroup: 6, atomRank: 2)
!2522 = !DILocation(line: 7, column: 8, scope: !2495, inlinedAt: !2512)
!2523 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2512, atomGroup: 7, atomRank: 2)
!2524 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2512, atomGroup: 7, atomRank: 1)
!2525 = !DILocation(line: 751, column: 37, scope: !2526, inlinedAt: !2382, atomGroup: 24, atomRank: 2)
!2526 = distinct !DILexicalBlock(scope: !2504, file: !127, line: 751, column: 18)
!2527 = !DILocation(line: 751, column: 37, scope: !2526, inlinedAt: !2382, atomGroup: 24, atomRank: 1)
!2528 = !DILocation(line: 751, column: 98, scope: !2526, inlinedAt: !2382)
!2529 = !DILocation(line: 751, column: 86, scope: !2526, inlinedAt: !2382)
!2530 = !DILocation(line: 751, column: 120, scope: !2526, inlinedAt: !2382)
!2531 = !DILocation(line: 0, scope: !2470, inlinedAt: !2532)
!2532 = distinct !DILocation(line: 751, column: 43, scope: !2526, inlinedAt: !2382)
!2533 = !DILocation(line: 5, column: 9, scope: !2483, inlinedAt: !2532, atomGroup: 2, atomRank: 2)
!2534 = !DILocation(line: 5, column: 14, scope: !2483, inlinedAt: !2532, atomGroup: 2, atomRank: 1)
!2535 = !DILocation(line: 5, column: 39, scope: !2483, inlinedAt: !2532)
!2536 = !DILocation(line: 5, column: 44, scope: !2483, inlinedAt: !2532)
!2537 = !DILocation(line: 5, column: 54, scope: !2483, inlinedAt: !2532)
!2538 = !DILocation(line: 5, column: 42, scope: !2483, inlinedAt: !2532, atomGroup: 4, atomRank: 2)
!2539 = !DILocation(line: 5, column: 22, scope: !2483, inlinedAt: !2532, atomGroup: 4, atomRank: 1)
!2540 = !DILocation(line: 6, column: 56, scope: !2470, inlinedAt: !2532)
!2541 = !DILocation(line: 6, column: 89, scope: !2470, inlinedAt: !2532)
!2542 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2532)
!2543 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2532, atomGroup: 6, atomRank: 2)
!2544 = !DILocation(line: 7, column: 8, scope: !2495, inlinedAt: !2532)
!2545 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2532, atomGroup: 7, atomRank: 2)
!2546 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2532, atomGroup: 7, atomRank: 1)
!2547 = !DILocation(line: 7, column: 24, scope: !2495, inlinedAt: !2548)
!2548 = !DILocation(line: 0, scope: !2504, inlinedAt: !2382)
!2549 = !DILocation(line: 753, column: 11, scope: !318, inlinedAt: !2382)
!2550 = !DILocation(line: 753, column: 16, scope: !318, inlinedAt: !2382, atomGroup: 25, atomRank: 2)
!2551 = !DILocation(line: 753, column: 16, scope: !318, inlinedAt: !2382, atomGroup: 25, atomRank: 1)
!2552 = !DILocation(line: 760, column: 43, scope: !316, inlinedAt: !2382)
!2553 = !DILocation(line: 760, column: 47, scope: !316, inlinedAt: !2382)
!2554 = !DILocation(line: 760, column: 53, scope: !316, inlinedAt: !2382)
!2555 = !DILocation(line: 760, column: 71, scope: !316, inlinedAt: !2382)
!2556 = !DILocation(line: 760, column: 51, scope: !316, inlinedAt: !2382)
!2557 = !DILocation(line: 760, column: 9, scope: !317, inlinedAt: !2382, atomGroup: 36, atomRank: 1)
!2558 = !DILocation(line: 754, column: 19, scope: !2559, inlinedAt: !2382)
!2559 = distinct !DILexicalBlock(scope: !318, file: !127, line: 753, column: 22)
!2560 = !DILocation(line: 754, column: 37, scope: !2559, inlinedAt: !2382)
!2561 = !DILocation(line: 754, column: 37, scope: !2559, inlinedAt: !2382, atomGroup: 26, atomRank: 2)
!2562 = !DILocation(line: 754, column: 17, scope: !2559, inlinedAt: !2382, atomGroup: 26, atomRank: 1)
!2563 = distinct !DIAssignID()
!2564 = !DILocation(line: 755, column: 33, scope: !2565, inlinedAt: !2382, atomGroup: 168, atomRank: 1)
!2565 = distinct !DILexicalBlock(scope: !2559, file: !127, line: 755, column: 9)
!2566 = !DILocation(line: 755, column: 9, scope: !2559, inlinedAt: !2382, atomGroup: 169, atomRank: 1)
!2567 = !DILocation(line: 756, column: 52, scope: !2568, inlinedAt: !2382, atomGroup: 30, atomRank: 2)
!2568 = distinct !DILexicalBlock(scope: !2565, file: !127, line: 755, column: 48)
!2569 = !DILocation(line: 756, column: 24, scope: !2568, inlinedAt: !2382, atomGroup: 30, atomRank: 1)
!2570 = !DILocation(line: 757, column: 53, scope: !2568, inlinedAt: !2382)
!2571 = !DILocation(line: 757, column: 60, scope: !2568, inlinedAt: !2382, atomGroup: 31, atomRank: 2)
!2572 = !DILocation(line: 757, column: 25, scope: !2568, inlinedAt: !2382, atomGroup: 31, atomRank: 1)
!2573 = !DILocation(line: 755, column: 33, scope: !2565, inlinedAt: !2382, atomGroup: 28, atomRank: 1)
!2574 = !DILocation(line: 755, column: 9, scope: !2559, inlinedAt: !2382, atomGroup: 29, atomRank: 1)
!2575 = distinct !{!2575, !2576, !2577}
!2576 = !DILocation(line: 755, column: 9, scope: !2559, inlinedAt: !2382)
!2577 = !DILocation(line: 758, column: 9, scope: !2559, inlinedAt: !2382)
!2578 = !DILocation(line: 756, column: 26, scope: !2568, inlinedAt: !2382)
!2579 = !DILocation(line: 756, column: 52, scope: !2568, inlinedAt: !2382, atomGroup: 208, atomRank: 2)
!2580 = !DILocation(line: 756, column: 24, scope: !2568, inlinedAt: !2382, atomGroup: 208, atomRank: 1)
!2581 = !DILocation(line: 757, column: 60, scope: !2568, inlinedAt: !2382, atomGroup: 209, atomRank: 2)
!2582 = !DILocation(line: 757, column: 25, scope: !2568, inlinedAt: !2382, atomGroup: 209, atomRank: 1)
!2583 = !DILocation(line: 755, column: 33, scope: !2565, inlinedAt: !2382, atomGroup: 211, atomRank: 1)
!2584 = !DILocation(line: 755, column: 9, scope: !2559, inlinedAt: !2382, atomGroup: 212, atomRank: 1)
!2585 = !DILocation(line: 756, column: 52, scope: !2568, inlinedAt: !2382, atomGroup: 213, atomRank: 2)
!2586 = !DILocation(line: 756, column: 24, scope: !2568, inlinedAt: !2382, atomGroup: 213, atomRank: 1)
!2587 = !DILocation(line: 757, column: 60, scope: !2568, inlinedAt: !2382, atomGroup: 214, atomRank: 2)
!2588 = !DILocation(line: 757, column: 25, scope: !2568, inlinedAt: !2382, atomGroup: 214, atomRank: 1)
!2589 = !DILocation(line: 755, column: 33, scope: !2565, inlinedAt: !2382, atomGroup: 216, atomRank: 1)
!2590 = !DILocation(line: 755, column: 9, scope: !2559, inlinedAt: !2382, atomGroup: 217, atomRank: 1)
!2591 = !DILocation(line: 756, column: 52, scope: !2568, inlinedAt: !2382, atomGroup: 218, atomRank: 2)
!2592 = !DILocation(line: 756, column: 24, scope: !2568, inlinedAt: !2382, atomGroup: 218, atomRank: 1)
!2593 = !DILocation(line: 757, column: 60, scope: !2568, inlinedAt: !2382, atomGroup: 219, atomRank: 2)
!2594 = !DILocation(line: 757, column: 25, scope: !2568, inlinedAt: !2382, atomGroup: 219, atomRank: 1)
!2595 = !DILocation(line: 755, column: 9, scope: !2559, inlinedAt: !2382, atomGroup: 222, atomRank: 1)
!2596 = !DILocation(line: 0, scope: !315, inlinedAt: !2382)
!2597 = !DILocation(line: 763, column: 72, scope: !315, inlinedAt: !2382)
!2598 = !DILocation(line: 763, column: 60, scope: !315, inlinedAt: !2382)
!2599 = !DILocation(line: 763, column: 96, scope: !315, inlinedAt: !2382)
!2600 = !DILocation(line: 763, column: 78, scope: !315, inlinedAt: !2382)
!2601 = !DILocation(line: 763, column: 109, scope: !315, inlinedAt: !2382)
!2602 = !DILocation(line: 0, scope: !2470, inlinedAt: !2603)
!2603 = distinct !DILocation(line: 763, column: 13, scope: !315, inlinedAt: !2382)
!2604 = !DILocation(line: 5, column: 9, scope: !2483, inlinedAt: !2603, atomGroup: 2, atomRank: 2)
!2605 = !DILocation(line: 5, column: 14, scope: !2483, inlinedAt: !2603, atomGroup: 2, atomRank: 1)
!2606 = !DILocation(line: 5, column: 39, scope: !2483, inlinedAt: !2603)
!2607 = !DILocation(line: 5, column: 44, scope: !2483, inlinedAt: !2603)
!2608 = !DILocation(line: 5, column: 54, scope: !2483, inlinedAt: !2603)
!2609 = !DILocation(line: 5, column: 42, scope: !2483, inlinedAt: !2603, atomGroup: 4, atomRank: 2)
!2610 = !DILocation(line: 5, column: 22, scope: !2483, inlinedAt: !2603, atomGroup: 4, atomRank: 1)
!2611 = !DILocation(line: 6, column: 56, scope: !2470, inlinedAt: !2603)
!2612 = !DILocation(line: 6, column: 89, scope: !2470, inlinedAt: !2603)
!2613 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2603)
!2614 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2603, atomGroup: 6, atomRank: 2)
!2615 = !DILocation(line: 7, column: 8, scope: !2495, inlinedAt: !2603)
!2616 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2603, atomGroup: 7, atomRank: 2)
!2617 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2603, atomGroup: 7, atomRank: 1)
!2618 = !DILocation(line: 7, column: 24, scope: !2495, inlinedAt: !2603)
!2619 = !DILocation(line: 764, column: 27, scope: !315, inlinedAt: !2382)
!2620 = !DILocation(line: 760, column: 33, scope: !316, inlinedAt: !2382)
!2621 = !DILocation(line: 764, column: 58, scope: !315, inlinedAt: !2382)
!2622 = !DILocation(line: 764, column: 65, scope: !315, inlinedAt: !2382, atomGroup: 38, atomRank: 2)
!2623 = !DILocation(line: 764, column: 25, scope: !315, inlinedAt: !2382, atomGroup: 38, atomRank: 1)
!2624 = !DILocation(line: 765, column: 13, scope: !315, inlinedAt: !2382)
!2625 = !DILocation(line: 765, column: 13, scope: !315, inlinedAt: !2382, atomGroup: 39, atomRank: 2)
!2626 = !DILocation(line: 765, column: 13, scope: !315, inlinedAt: !2382, atomGroup: 39, atomRank: 1)
!2627 = distinct !DIAssignID()
!2628 = !DILocation(line: 760, column: 9, scope: !317, inlinedAt: !2382, atomGroup: 170, atomRank: 1)
!2629 = !DILocation(line: 5, column: 9, scope: !2483, inlinedAt: !2603, atomGroup: 171, atomRank: 2)
!2630 = !DILocation(line: 5, column: 14, scope: !2483, inlinedAt: !2603, atomGroup: 171, atomRank: 1)
!2631 = !DILocation(line: 5, column: 42, scope: !2483, inlinedAt: !2603, atomGroup: 172, atomRank: 2)
!2632 = !DILocation(line: 5, column: 22, scope: !2483, inlinedAt: !2603, atomGroup: 172, atomRank: 1)
!2633 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2603, atomGroup: 173, atomRank: 2)
!2634 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2603, atomGroup: 174, atomRank: 2)
!2635 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2603, atomGroup: 174, atomRank: 1)
!2636 = !DILocation(line: 764, column: 65, scope: !315, inlinedAt: !2382, atomGroup: 175, atomRank: 2)
!2637 = !DILocation(line: 764, column: 25, scope: !315, inlinedAt: !2382, atomGroup: 175, atomRank: 1)
!2638 = !DILocation(line: 765, column: 13, scope: !315, inlinedAt: !2382, atomGroup: 176, atomRank: 2)
!2639 = !DILocation(line: 765, column: 13, scope: !315, inlinedAt: !2382, atomGroup: 176, atomRank: 1)
!2640 = !DILocation(line: 760, column: 9, scope: !317, inlinedAt: !2382, atomGroup: 179, atomRank: 1)
!2641 = !DILocation(line: 5, column: 9, scope: !2483, inlinedAt: !2603, atomGroup: 180, atomRank: 2)
!2642 = !DILocation(line: 5, column: 14, scope: !2483, inlinedAt: !2603, atomGroup: 180, atomRank: 1)
!2643 = !DILocation(line: 5, column: 42, scope: !2483, inlinedAt: !2603, atomGroup: 181, atomRank: 2)
!2644 = !DILocation(line: 5, column: 22, scope: !2483, inlinedAt: !2603, atomGroup: 181, atomRank: 1)
!2645 = !DILocation(line: 6, column: 52, scope: !2470, inlinedAt: !2603, atomGroup: 182, atomRank: 2)
!2646 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2603, atomGroup: 183, atomRank: 2)
!2647 = !DILocation(line: 7, column: 15, scope: !2495, inlinedAt: !2603, atomGroup: 183, atomRank: 1)
!2648 = !DILocation(line: 764, column: 65, scope: !315, inlinedAt: !2382, atomGroup: 184, atomRank: 2)
!2649 = !DILocation(line: 764, column: 25, scope: !315, inlinedAt: !2382, atomGroup: 184, atomRank: 1)
!2650 = !DILocation(line: 765, column: 13, scope: !315, inlinedAt: !2382, atomGroup: 185, atomRank: 2)
!2651 = !DILocation(line: 765, column: 13, scope: !315, inlinedAt: !2382, atomGroup: 185, atomRank: 1)
!2652 = !DILocation(line: 760, column: 27, scope: !316, inlinedAt: !2382, atomGroup: 187, atomRank: 1)
!2653 = !DILocalVariable(name: "v", arg: 1, scope: !2654, file: !2655, line: 7, type: !2658)
!2654 = distinct !DISubprogram(name: "ultimate_result_opponents", scope: !2655, file: !2655, line: 7, type: !2656, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2659, keyInstructions: true)
!2655 = !DIFile(filename: "port/include/ultimate_result_publish.inc", directory: "/tmp/bt3")
!2656 = !DISubroutineType(types: !2657)
!2657 = !{null, !2658}
!2658 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !274, size: 64)
!2659 = !{!2653, !2660, !2661}
!2660 = !DILocalVariable(name: "i", scope: !2654, file: !2655, line: 8, type: !44)
!2661 = !DILocalVariable(name: "chara", scope: !2662, file: !2655, line: 12, type: !44)
!2662 = distinct !DILexicalBlock(scope: !2663, file: !2655, line: 11, column: 65)
!2663 = distinct !DILexicalBlock(scope: !2654, file: !2655, line: 11, column: 5)
!2664 = !DILocation(line: 0, scope: !2654, inlinedAt: !2665)
!2665 = distinct !DILocation(line: 768, column: 5, scope: !269, inlinedAt: !2382)
!2666 = !DILocation(line: 9, column: 12, scope: !2667, inlinedAt: !2665)
!2667 = distinct !DILexicalBlock(scope: !2654, file: !2655, line: 9, column: 9)
!2668 = !DILocation(line: 9, column: 20, scope: !2667, inlinedAt: !2665, atomGroup: 1, atomRank: 2)
!2669 = !DILocation(line: 9, column: 20, scope: !2667, inlinedAt: !2665, atomGroup: 1, atomRank: 1)
!2670 = !DILocation(line: 11, column: 21, scope: !2663, inlinedAt: !2665)
!2671 = !DILocation(line: 11, column: 19, scope: !2663, inlinedAt: !2665, atomGroup: 165, atomRank: 2)
!2672 = !DILocation(line: 11, column: 5, scope: !2654, inlinedAt: !2665, atomGroup: 166, atomRank: 1)
!2673 = !DILocation(line: 12, column: 21, scope: !2662, inlinedAt: !2665, atomGroup: 6, atomRank: 2)
!2674 = !DILocation(line: 0, scope: !2662, inlinedAt: !2665)
!2675 = !DILocation(line: 13, column: 19, scope: !2676, inlinedAt: !2665, atomGroup: 7, atomRank: 2)
!2676 = distinct !DILexicalBlock(scope: !2662, file: !2655, line: 13, column: 13)
!2677 = !DILocation(line: 13, column: 24, scope: !2676, inlinedAt: !2665, atomGroup: 7, atomRank: 1)
!2678 = !DILocation(line: 14, column: 24, scope: !2679, inlinedAt: !2665)
!2679 = distinct !DILexicalBlock(scope: !2676, file: !2655, line: 13, column: 41)
!2680 = !DILocation(line: 14, column: 13, scope: !2679, inlinedAt: !2665)
!2681 = !DILocation(line: 14, column: 34, scope: !2679, inlinedAt: !2665, atomGroup: 9, atomRank: 1)
!2682 = !DILocation(line: 15, column: 42, scope: !2679, inlinedAt: !2665, atomGroup: 10, atomRank: 2)
!2683 = !DILocation(line: 15, column: 36, scope: !2679, inlinedAt: !2665)
!2684 = !DILocation(line: 15, column: 36, scope: !2679, inlinedAt: !2665, atomGroup: 11, atomRank: 2)
!2685 = !DILocation(line: 15, column: 36, scope: !2679, inlinedAt: !2665, atomGroup: 11, atomRank: 1)
!2686 = distinct !DIAssignID()
!2687 = !DILocation(line: 15, column: 13, scope: !2679, inlinedAt: !2665)
!2688 = !DILocation(line: 15, column: 40, scope: !2679, inlinedAt: !2665, atomGroup: 10, atomRank: 1)
!2689 = !DILocation(line: 16, column: 9, scope: !2679, inlinedAt: !2665)
!2690 = !DILocation(line: 11, column: 60, scope: !2663, inlinedAt: !2665, atomGroup: 12, atomRank: 2)
!2691 = !DILocation(line: 11, column: 19, scope: !2663, inlinedAt: !2665, atomGroup: 4, atomRank: 2)
!2692 = !DILocation(line: 11, column: 50, scope: !2663, inlinedAt: !2665, atomGroup: 4, atomRank: 1)
!2693 = !DILocation(line: 11, column: 5, scope: !2654, inlinedAt: !2665, atomGroup: 5, atomRank: 1)
!2694 = distinct !{!2694, !2695, !2696}
!2695 = !DILocation(line: 11, column: 5, scope: !2654, inlinedAt: !2665)
!2696 = !DILocation(line: 17, column: 5, scope: !2654, inlinedAt: !2665)
!2697 = !DILocation(line: 769, column: 5, scope: !269, inlinedAt: !2382)
!2698 = !DILocation(line: 770, column: 1, scope: !269, inlinedAt: !2382)
!2699 = !DILocation(line: 790, column: 63, scope: !2373)
!2700 = !DILocation(line: 790, column: 52, scope: !2373)
!2701 = !DILocation(line: 790, column: 9, scope: !2373)
!2702 = !DILocation(line: 792, column: 9, scope: !2373)
!2703 = !DILocation(line: 793, column: 9, scope: !2373)
!2704 = !DILocation(line: 794, column: 9, scope: !2373)
!2705 = !DILocation(line: 795, column: 13, scope: !2706)
!2706 = distinct !DILexicalBlock(scope: !2373, file: !127, line: 795, column: 13)
!2707 = !DILocation(line: 795, column: 13, scope: !2706, atomGroup: 2, atomRank: 2)
!2708 = !DILocation(line: 795, column: 13, scope: !2706, atomGroup: 2, atomRank: 1)
!2709 = !DILocation(line: 796, column: 19, scope: !2710)
!2710 = distinct !DILexicalBlock(scope: !2711, file: !127, line: 796, column: 17)
!2711 = distinct !DILexicalBlock(scope: !2706, file: !127, line: 795, column: 35)
!2712 = !DILocation(line: 796, column: 31, scope: !2710)
!2713 = !DILocation(line: 796, column: 37, scope: !2710)
!2714 = !DILocation(line: 796, column: 37, scope: !2710, atomGroup: 3, atomRank: 2)
!2715 = !DILocation(line: 796, column: 42, scope: !2710, atomGroup: 3, atomRank: 1)
!2716 = !DILocation(line: 796, column: 67, scope: !2710)
!2717 = !DILocation(line: 796, column: 73, scope: !2710)
!2718 = !DILocation(line: 796, column: 73, scope: !2710, atomGroup: 4, atomRank: 2)
!2719 = !DILocation(line: 796, column: 42, scope: !2710, atomGroup: 4, atomRank: 1)
!2720 = !DILocation(line: 797, column: 35, scope: !2721, atomGroup: 5, atomRank: 2)
!2721 = distinct !DILexicalBlock(scope: !2710, file: !127, line: 796, column: 79)
!2722 = !DILocation(line: 797, column: 35, scope: !2721, atomGroup: 5, atomRank: 1)
!2723 = !DILocation(line: 798, column: 13, scope: !2721)
!2724 = !DILocation(line: 800, column: 13, scope: !2725)
!2725 = distinct !DILexicalBlock(scope: !2373, file: !127, line: 800, column: 13)
!2726 = !DILocation(line: 800, column: 13, scope: !2725, atomGroup: 6, atomRank: 2)
!2727 = !DILocation(line: 800, column: 13, scope: !2725, atomGroup: 6, atomRank: 1)
!2728 = !DILocation(line: 801, column: 13, scope: !2729)
!2729 = distinct !DILexicalBlock(scope: !2725, file: !127, line: 800, column: 38)
!2730 = !DILocation(line: 802, column: 13, scope: !2729)
!2731 = !DILocation(line: 803, column: 13, scope: !2729, atomGroup: 7, atomRank: 1)
!2732 = !DILocation(line: 805, column: 13, scope: !2733)
!2733 = distinct !DILexicalBlock(scope: !2373, file: !127, line: 805, column: 13)
!2734 = !DILocation(line: 805, column: 13, scope: !2733, atomGroup: 8, atomRank: 2)
!2735 = !DILocation(line: 805, column: 13, scope: !2733, atomGroup: 8, atomRank: 1)
!2736 = !DILocation(line: 808, column: 13, scope: !2737)
!2737 = distinct !DILexicalBlock(scope: !2373, file: !127, line: 808, column: 13)
!2738 = !DILocation(line: 808, column: 25, scope: !2737)
!2739 = !DILocation(line: 808, column: 31, scope: !2737)
!2740 = !DILocation(line: 808, column: 31, scope: !2737, atomGroup: 10, atomRank: 2)
!2741 = !DILocation(line: 808, column: 31, scope: !2737, atomGroup: 10, atomRank: 1)
!2742 = !DILocation(line: 809, column: 29, scope: !2743)
!2743 = distinct !DILexicalBlock(scope: !2744, file: !127, line: 809, column: 17)
!2744 = distinct !DILexicalBlock(scope: !2737, file: !127, line: 808, column: 36)
!2745 = !DILocation(line: 809, column: 35, scope: !2743, atomGroup: 11, atomRank: 2)
!2746 = !DILocation(line: 809, column: 35, scope: !2743, atomGroup: 11, atomRank: 1)
!2747 = !DILocation(line: 810, column: 17, scope: !2748)
!2748 = distinct !DILexicalBlock(scope: !2743, file: !127, line: 809, column: 41)
!2749 = !DILocation(line: 811, column: 13, scope: !2748)
!2750 = !DILocation(line: 812, column: 32, scope: !2751)
!2751 = distinct !DILexicalBlock(scope: !2737, file: !127, line: 812, column: 20)
!2752 = !DILocation(line: 812, column: 41, scope: !2751, atomGroup: 12, atomRank: 2)
!2753 = !DILocation(line: 812, column: 41, scope: !2751, atomGroup: 12, atomRank: 1)
!2754 = !DILocation(line: 813, column: 13, scope: !2755)
!2755 = distinct !DILexicalBlock(scope: !2751, file: !127, line: 812, column: 47)
!2756 = !DILocation(line: 814, column: 9, scope: !2755)
!2757 = !DILocation(line: 817, column: 5, scope: !2359)
!2758 = !DILocation(line: 818, column: 5, scope: !2359)
!2759 = !DILocation(line: 183, column: 5, scope: !1075, inlinedAt: !2760)
!2760 = distinct !DILocation(line: 820, column: 5, scope: !2359)
!2761 = !DILocation(line: 0, scope: !1075, inlinedAt: !2760)
!2762 = !DILocation(line: 185, column: 24, scope: !1081, inlinedAt: !2760)
!2763 = !DILocation(line: 185, column: 36, scope: !1081, inlinedAt: !2760)
!2764 = !DILocation(line: 185, column: 23, scope: !1081, inlinedAt: !2760)
!2765 = !DILocation(line: 185, column: 9, scope: !1081, inlinedAt: !2760)
!2766 = !DILocation(line: 187, column: 9, scope: !1087, inlinedAt: !2760)
!2767 = !DILocation(line: 187, column: 21, scope: !1087, inlinedAt: !2760)
!2768 = !DILocation(line: 187, column: 25, scope: !1087, inlinedAt: !2760, atomGroup: 6, atomRank: 2)
!2769 = !DILocation(line: 187, column: 25, scope: !1087, inlinedAt: !2760, atomGroup: 6, atomRank: 1)
!2770 = !DILocation(line: 188, column: 19, scope: !1092, inlinedAt: !2760)
!2771 = !DILocation(line: 188, column: 9, scope: !1092, inlinedAt: !2760)
!2772 = !DILocation(line: 189, column: 9, scope: !1092, inlinedAt: !2760)
!2773 = !DILocation(line: 189, column: 21, scope: !1092, inlinedAt: !2760)
!2774 = !DILocation(line: 189, column: 25, scope: !1092, inlinedAt: !2760, atomGroup: 7, atomRank: 1)
!2775 = !DILocation(line: 191, column: 9, scope: !1098, inlinedAt: !2760)
!2776 = !DILocation(line: 190, column: 5, scope: !1092, inlinedAt: !2760)
!2777 = !DILocation(line: 191, column: 20, scope: !1098, inlinedAt: !2760, atomGroup: 8, atomRank: 2)
!2778 = !DILocation(line: 191, column: 20, scope: !1098, inlinedAt: !2760, atomGroup: 8, atomRank: 1)
!2779 = !DILocation(line: 192, column: 19, scope: !1103, inlinedAt: !2760)
!2780 = !DILocation(line: 192, column: 9, scope: !1103, inlinedAt: !2760)
!2781 = !DILocation(line: 193, column: 20, scope: !1103, inlinedAt: !2760, atomGroup: 9, atomRank: 1)
!2782 = !DILocation(line: 194, column: 5, scope: !1103, inlinedAt: !2760)
!2783 = !DILocation(line: 821, column: 5, scope: !2359)
!2784 = !DILocation(line: 822, column: 12, scope: !2359, atomGroup: 14, atomRank: 2)
!2785 = !DILocation(line: 823, column: 1, scope: !2359)
!2786 = !DILocation(line: 822, column: 5, scope: !2359, atomGroup: 14, atomRank: 1)
!2787 = !DISubprogram(name: "ColorFade_StartIn", scope: !83, file: !83, line: 139, type: !495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2788 = !DISubprogram(name: "Gfx_BeginFrame", scope: !83, file: !83, line: 133, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2789 = !DISubprogram(name: "Pad_Update", scope: !2790, file: !2790, line: 145, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2790 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!2791 = !DISubprogram(name: "Snd_Update", scope: !83, file: !83, line: 131, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2792 = !DISubprogram(name: "ColorFade_Update", scope: !83, file: !83, line: 141, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2793 = !DISubprogram(name: "ColorFade_Draw", scope: !83, file: !83, line: 142, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2794 = !DISubprogram(name: "Port_UltimateDeckPublish", scope: !6, file: !6, line: 50, type: !2795, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2795 = !DISubroutineType(types: !2796)
!2796 = !{null, !5, !45}
!2797 = !DISubprogram(name: "Gfx_EndFrame", scope: !83, file: !83, line: 134, type: !501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2798 = !DISubprogram(name: "Dma_Flush", scope: !83, file: !83, line: 135, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2799 = !DISubprogram(name: "File_Stub264D90", scope: !83, file: !83, line: 137, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2800 = !DISubprogram(name: "ColorFade_IsInDone", scope: !83, file: !83, line: 143, type: !1039, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2801 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !83, file: !83, line: 145, type: !1039, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2802 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !83, file: !83, line: 129, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2803 = !DISubprogram(name: "Voice_FadeOutStep", scope: !83, file: !83, line: 128, type: !501, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2804 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !83, file: !83, line: 144, type: !1039, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2805 = !DISubprogram(name: "Port_UltimateResult", scope: !6, file: !6, line: 48, type: !2806, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2806 = !DISubroutineType(types: !2807)
!2807 = !{null, !2808}
!2808 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2809, size: 64)
!2809 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !274)
!2810 = !DISubprogram(name: "Dma_ResetBuffers", scope: !83, file: !83, line: 136, type: !270, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2811 = !DISubprogram(name: "PortA11y_Utf8", scope: !2471, file: !2471, line: 2, type: !2812, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2812 = !DISubroutineType(types: !2813)
!2813 = !{!45, !1450, !45, !119}
!2814 = !DISubprogram(name: "BattleSide_GetMemberCount", scope: !2655, file: !2655, line: 3, type: !1072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2815 = !DISubprogram(name: "BattleSide_GetMemberChara", scope: !2655, file: !2655, line: 4, type: !2816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2816 = !DISubroutineType(types: !2817)
!2817 = !{!44, !44, !44}
!2818 = !DISubprogram(name: "BattleSide_GetMemberCostume", scope: !2655, file: !2655, line: 5, type: !2816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

; ModuleID = '/tmp/bt3/src/menu/menu_n_d.c'
source_filename = "/tmp/bt3/src/menu/menu_n_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.ColorFade = type { i32, i8, i8, i8, i8, i32, i32 }
%struct.UoCourseRec = type { i8, i8, [3 x i8], [3 x i8], i32 }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.UoScoreRow = type { i32, i32, i32 }
%struct.MTextBox = type { [140 x i8] }
%struct.UltimateResultView = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [3 x i32], i32, [8 x i32], [8 x i32], [4 x i32], [4 x i32], [96 x i8], [112 x i8], [3 x [96 x i8]] }

@gUbResult = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4
@gMenuArc3 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_17go\00", align 1, !dbg !106
@.str.1 = private unnamed_addr constant [18 x i8] c"mc_guide_17go_eye\00", align 1, !dbg !113
@.str.2 = private unnamed_addr constant [20 x i8] c"mc_guide_17go_mouth\00", align 1, !dbg !118
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_window_plate01\00", align 1, !dbg !123
@.str.4 = private unnamed_addr constant [18 x i8] c"mc_window_text1_0\00", align 1, !dbg !125
@.str.5 = private unnamed_addr constant [14 x i8] c"mc_win_text02\00", align 1, !dbg !127
@.str.6 = private unnamed_addr constant [14 x i8] c"mc_win_text03\00", align 1, !dbg !129
@.str.7 = private unnamed_addr constant [20 x i8] c"mc_yajirusi_icon_up\00", align 1, !dbg !131
@.str.8 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_down\00", align 1, !dbg !133
@.str.9 = private unnamed_addr constant [19 x i8] c"mc_point_plate%02d\00", align 1, !dbg !138
@.str.10 = private unnamed_addr constant [20 x i8] c"mc_percent_suji%02d\00", align 1, !dbg !143
@.str.11 = private unnamed_addr constant [15 x i8] c"mc_pt_suji%02d\00", align 1, !dbg !145
@.str.12 = private unnamed_addr constant [19 x i8] c"mc_bonus_plate%02d\00", align 1, !dbg !150
@.str.13 = private unnamed_addr constant [18 x i8] c"mc_bonus_karisize\00", align 1, !dbg !152
@.str.14 = private unnamed_addr constant [18 x i8] c"mc_point_suji%02d\00", align 1, !dbg !154
@.str.15 = private unnamed_addr constant [14 x i8] c"mc_bonus_text\00", align 1, !dbg !156
@.str.16 = private unnamed_addr constant [14 x i8] c"mc_pt_percent\00", align 1, !dbg !158
@.str.17 = private unnamed_addr constant [17 x i8] c"mc_time_suji%02d\00", align 1, !dbg !160
@.str.18 = private unnamed_addr constant [15 x i8] c"mc_bonus_title\00", align 1, !dbg !165
@.str.19 = private unnamed_addr constant [14 x i8] c"mc_win_text04\00", align 1, !dbg !167
@.str.20 = private unnamed_addr constant [19 x i8] c"mc_henkan_suji%02d\00", align 1, !dbg !169
@.str.21 = private unnamed_addr constant [15 x i8] c"mc_time_text03\00", align 1, !dbg !171
@.str.22 = private unnamed_addr constant [19 x i8] c"mc_zpoint_suji%02d\00", align 1, !dbg !173
@.str.23 = private unnamed_addr constant [15 x i8] c"mc_time_text02\00", align 1, !dbg !175
@.str.24 = private unnamed_addr constant [18 x i8] c"mc_score_suji%02d\00", align 1, !dbg !177
@.str.25 = private unnamed_addr constant [18 x i8] c"mc_rankmoji_anime\00", align 1, !dbg !179
@.str.26 = private unnamed_addr constant [18 x i8] c"mc_newrecord_text\00", align 1, !dbg !181
@.str.27 = private unnamed_addr constant [16 x i8] c"mc_item_plate00\00", align 1, !dbg !183
@.str.28 = private unnamed_addr constant [18 x i8] c"mc_item_text_kari\00", align 1, !dbg !188
@.str.29 = private unnamed_addr constant [12 x i8] c"mc_win_text\00", align 1, !dbg !190
@.str.30 = private unnamed_addr constant [9 x i8] c"fl_start\00", align 1, !dbg !195
@.str.31 = private unnamed_addr constant [13 x i8] c"mc_lose_text\00", align 1, !dbg !200
@.str.32 = private unnamed_addr constant [13 x i8] c"fl_zpoint_in\00", align 1, !dbg !205
@.str.33 = private unnamed_addr constant [14 x i8] c"fl_itemget_in\00", align 1, !dbg !207
@.str.34 = private unnamed_addr constant [18 x i8] c"fl_battlebonus_in\00", align 1, !dbg !209
@.str.35 = private unnamed_addr constant [22 x i8] c"fl_battlebonus_out_in\00", align 1, !dbg !211
@.str.36 = private unnamed_addr constant [18 x i8] c"fl_hyouka_rank_in\00", align 1, !dbg !213
@.str.37 = private unnamed_addr constant [11 x i8] c"fl_rank_in\00", align 1, !dbg !215
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.38 = private unnamed_addr constant [18 x i8] c"fl_hyouka_menu_in\00", align 1, !dbg !220
@.str.39 = private unnamed_addr constant [20 x i8] c"fl_battle_cansel_in\00", align 1, !dbg !222
@.str.40 = private unnamed_addr constant [22 x i8] c"fl_battlebonus_cancel\00", align 1, !dbg !224
@.str.41 = private unnamed_addr constant [17 x i8] c"fl_hyouka_cansel\00", align 1, !dbg !226
@.str.42 = private unnamed_addr constant [25 x i8] c"fl_hyoukakarazpoint_trig\00", align 1, !dbg !228
@.str.43 = private unnamed_addr constant [15 x i8] c"fl_zpoint_trig\00", align 1, !dbg !233
@.str.44 = private unnamed_addr constant [14 x i8] c"fl_zpoint_out\00", align 1, !dbg !235
@.str.45 = private unnamed_addr constant [15 x i8] c"fl_itemget_out\00", align 1, !dbg !237
@gColorFade = external local_unnamed_addr global %struct.ColorFade, align 4
@ultimate_publish_result.phases = internal unnamed_addr constant [6 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 10], align 16, !dbg !239

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @UbResult_MarkCourseCleared(i32 noundef %0) local_unnamed_addr #0 !dbg !410 {
    #dbg_value(i32 %0, !414, !DIExpression(), !417)
    #dbg_value(i32 0, !415, !DIExpression(), !417)
  %2 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !418
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1920, !dbg !419
  %4 = getelementptr inbounds %struct.UoCourseRec, ptr addrspace(271) %3, i32 %0, !dbg !418
  store i8 1, ptr addrspace(271) %4, align 4, !dbg !420
    #dbg_value(i32 0, !416, !DIExpression(), !417)
  %5 = load ptr addrspace(271), ptr @gSaveData, align 4
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1920
    #dbg_value(i32 0, !416, !DIExpression(), !417)
    #dbg_value(i32 0, !415, !DIExpression(), !417)
    #dbg_value(i32 0, !416, !DIExpression(), !417)
    #dbg_value(i32 0, !415, !DIExpression(), !417)
  %7 = load i8, ptr addrspace(271) %6, align 4, !dbg !421
  %8 = icmp ne i8 %7, 0, !dbg !425
  %9 = zext i1 %8 to i32, !dbg !426
    #dbg_value(i32 %9, !415, !DIExpression(), !417)
    #dbg_value(i32 1, !416, !DIExpression(), !417)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1932, !dbg !427
  %11 = load i8, ptr addrspace(271) %10, align 4, !dbg !421
  %12 = icmp ne i8 %11, 0, !dbg !428
  %13 = zext i1 %12 to i32, !dbg !429
  %14 = add nuw nsw i32 %9, %13, !dbg !429
    #dbg_value(i32 %14, !415, !DIExpression(), !417)
    #dbg_value(i32 2, !416, !DIExpression(), !417)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1944, !dbg !427
  %16 = load i8, ptr addrspace(271) %15, align 4, !dbg !421
  %17 = icmp ne i8 %16, 0, !dbg !430
  %18 = zext i1 %17 to i32, !dbg !431
  %19 = add nuw nsw i32 %14, %18, !dbg !431
    #dbg_value(i32 %19, !415, !DIExpression(), !417)
    #dbg_value(i32 3, !416, !DIExpression(), !417)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1956, !dbg !427
  %21 = load i8, ptr addrspace(271) %20, align 4, !dbg !421
  %22 = icmp ne i8 %21, 0, !dbg !432
  %23 = zext i1 %22 to i32, !dbg !433
  %24 = add nuw nsw i32 %19, %23, !dbg !433
    #dbg_value(i32 %24, !415, !DIExpression(), !417)
    #dbg_value(i32 4, !416, !DIExpression(), !417)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1968, !dbg !427
  %26 = load i8, ptr addrspace(271) %25, align 4, !dbg !421
  %27 = icmp ne i8 %26, 0, !dbg !434
  %28 = zext i1 %27 to i32, !dbg !435
  %29 = add nuw nsw i32 %24, %28, !dbg !435
    #dbg_value(i32 %29, !415, !DIExpression(), !417)
    #dbg_value(i32 5, !416, !DIExpression(), !417)
  %30 = icmp eq i32 %29, 5, !dbg !436
  br i1 %30, label %31, label %38, !dbg !438

31:                                               ; preds = %1
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 520, !dbg !439
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !439
  %34 = and i32 %33, 16, !dbg !440
  %35 = icmp eq i32 %34, 0, !dbg !441
  br i1 %35, label %36, label %38, !dbg !442

36:                                               ; preds = %31
  %37 = or disjoint i32 %33, 16, !dbg !443
  store i32 %37, ptr addrspace(271) %32, align 4, !dbg !445
  br label %38, !dbg !446

38:                                               ; preds = %1, %31, %36
  %39 = phi i32 [ 1, %36 ], [ 0, %31 ], [ 0, %1 ], !dbg !417
  ret i32 %39, !dbg !447
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbResult_Init(i32 noundef %0) local_unnamed_addr #2 !dbg !448 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !456
    #dbg_assign(i1 poison, !453, !DIExpression(), !456, ptr %2, !DIExpression(), !457)
    #dbg_value(i32 %0, !452, !DIExpression(), !457)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !458
    #dbg_assign(ptr addrspace(271) null, !453, !DIExpression(), !459, ptr %2, !DIExpression(), !457)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 1924, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !460
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !461
  store ptr addrspace(271) %4, ptr @gUbResult, align 4, !dbg !462
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 1924) #6, !dbg !463
  %6 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !464
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !465
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !465
  %9 = and i32 %8, -4, !dbg !466
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !467
  %11 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !468
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !469
  %12 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !470
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !471
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !470
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #6, !dbg !472
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !473
  %17 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !474
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !475
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !476
  %19 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !477
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !478
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !478
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !479
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !479
  %24 = and i32 %23, -4, !dbg !480
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !481
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !482, !DIAssignID !483
    #dbg_assign(ptr addrspace(271) %25, !453, !DIExpression(), !483, ptr %2, !DIExpression(), !457)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !484
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #6, !dbg !485
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !486
  %28 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !487
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 912, !dbg !488
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !489
  %30 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !490
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !491
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !491
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !492
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !492
  %35 = and i32 %34, -4, !dbg !493
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !494
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !495, !DIAssignID !496
    #dbg_assign(ptr addrspace(271) %36, !453, !DIExpression(), !496, ptr %2, !DIExpression(), !457)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !497
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #6, !dbg !498
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !499
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !500
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !500
  %41 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !501
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1072, !dbg !501
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !502
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !503
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !504
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !504
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !505
  %47 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !506
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1076, !dbg !506
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !507
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !508
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !509
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !509
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 192, !dbg !510
  %53 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !511
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1080, !dbg !511
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !512
  %55 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !513
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !514
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !514
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !515
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !515
  %60 = and i32 %59, -4, !dbg !516
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 %60, !dbg !517
  store ptr addrspace(271) %61, ptr %2, align 4, !dbg !518, !DIAssignID !519
    #dbg_assign(ptr addrspace(271) %61, !453, !DIExpression(), !519, ptr %2, !DIExpression(), !457)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !520
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %62, ptr noundef %62) #6, !dbg !521
  %63 = load ptr addrspace(271), ptr %2, align 4, !dbg !522
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !523
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !523
  %66 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !524
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 916, !dbg !525
  store ptr addrspace(271) %65, ptr addrspace(271) %67, align 4, !dbg !526
  %68 = load ptr addrspace(271), ptr %2, align 4, !dbg !527
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !528
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !528
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 192, !dbg !529
  %72 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !530
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 920, !dbg !530
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !531
  %74 = load ptr addrspace(271), ptr %2, align 4, !dbg !532
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !533
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !533
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 384, !dbg !534
  %78 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !535
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 1036, !dbg !535
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !536
  %80 = load ptr addrspace(271), ptr %2, align 4, !dbg !537
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !538
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !538
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 448, !dbg !539
  %84 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !540
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1000, !dbg !540
  store ptr addrspace(271) %83, ptr addrspace(271) %85, align 4, !dbg !541
  %86 = load ptr addrspace(271), ptr %2, align 4, !dbg !542
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !543
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !543
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 512, !dbg !544
  %90 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !545
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 988, !dbg !545
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !546
  %92 = load ptr addrspace(271), ptr %2, align 4, !dbg !547
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !548
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !548
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 576, !dbg !549
  %96 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !550
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 956, !dbg !550
  store ptr addrspace(271) %95, ptr addrspace(271) %97, align 4, !dbg !551
  %98 = load ptr addrspace(271), ptr %2, align 4, !dbg !552
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !553
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !553
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 640, !dbg !554
  %102 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !555
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 952, !dbg !555
  store ptr addrspace(271) %101, ptr addrspace(271) %103, align 4, !dbg !556
  %104 = load ptr addrspace(271), ptr %2, align 4, !dbg !557
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !558
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !558
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 768, !dbg !559
  %108 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !560
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 1068, !dbg !560
  store ptr addrspace(271) %107, ptr addrspace(271) %109, align 4, !dbg !561
  %110 = load ptr addrspace(271), ptr %2, align 4, !dbg !562
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 16, !dbg !563
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !563
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 832, !dbg !564
  %114 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !565
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 1056, !dbg !565
  store ptr addrspace(271) %113, ptr addrspace(271) %115, align 4, !dbg !566
  %116 = load ptr addrspace(271), ptr %2, align 4, !dbg !567
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !568
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !568
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 896, !dbg !569
  %120 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !570
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 1060, !dbg !570
  store ptr addrspace(271) %119, ptr addrspace(271) %121, align 4, !dbg !571
  %122 = load ptr addrspace(271), ptr %2, align 4, !dbg !572
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !573
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !573
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 960, !dbg !574
  %126 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !575
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 1048, !dbg !575
  store ptr addrspace(271) %125, ptr addrspace(271) %127, align 4, !dbg !576
  %128 = load ptr addrspace(271), ptr %2, align 4, !dbg !577
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !578
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !578
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1024, !dbg !579
  %132 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !580
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 1044, !dbg !580
  store ptr addrspace(271) %131, ptr addrspace(271) %133, align 4, !dbg !581
  %134 = load ptr addrspace(271), ptr %2, align 4, !dbg !582
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !583
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !583
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1088, !dbg !584
  %138 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !585
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 1052, !dbg !585
  store ptr addrspace(271) %137, ptr addrspace(271) %139, align 4, !dbg !586
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !587
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 16, !dbg !588
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !588
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 1152, !dbg !589
  %144 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !590
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 1008, !dbg !590
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !591
  %146 = load ptr addrspace(271), ptr %2, align 4, !dbg !592
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !593
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !593
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 1216, !dbg !594
  %150 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !595
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 984, !dbg !595
  store ptr addrspace(271) %149, ptr addrspace(271) %151, align 4, !dbg !596
  %152 = load ptr addrspace(271), ptr %2, align 4, !dbg !597
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 16, !dbg !598
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !598
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1280, !dbg !599
  %156 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !600
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 1020, !dbg !600
  store ptr addrspace(271) %155, ptr addrspace(271) %157, align 4, !dbg !601
  %158 = load ptr addrspace(271), ptr %2, align 4, !dbg !602
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 16, !dbg !603
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !603
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1344, !dbg !604
  %162 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !605
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 1024, !dbg !605
  store ptr addrspace(271) %161, ptr addrspace(271) %163, align 4, !dbg !606
  %164 = load ptr addrspace(271), ptr %2, align 4, !dbg !607
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 16, !dbg !608
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !608
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 1408, !dbg !609
  %168 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !610
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 996, !dbg !610
  store ptr addrspace(271) %167, ptr addrspace(271) %169, align 4, !dbg !611
  %170 = load ptr addrspace(271), ptr %2, align 4, !dbg !612
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 16, !dbg !613
  %172 = load ptr addrspace(271), ptr addrspace(271) %171, align 4, !dbg !613
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 1472, !dbg !614
  %174 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !615
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 1032, !dbg !615
  store ptr addrspace(271) %173, ptr addrspace(271) %175, align 4, !dbg !616
  %176 = load ptr addrspace(271), ptr %2, align 4, !dbg !617
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 16, !dbg !618
  %178 = load ptr addrspace(271), ptr addrspace(271) %177, align 4, !dbg !618
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 1600, !dbg !619
  %180 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !620
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 980, !dbg !620
  store ptr addrspace(271) %179, ptr addrspace(271) %181, align 4, !dbg !621
  %182 = load ptr addrspace(271), ptr %2, align 4, !dbg !622
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 16, !dbg !623
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !623
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 1664, !dbg !624
  %186 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !625
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 1012, !dbg !625
  store ptr addrspace(271) %185, ptr addrspace(271) %187, align 4, !dbg !626
  %188 = load ptr addrspace(271), ptr %2, align 4, !dbg !627
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 16, !dbg !628
  %190 = load ptr addrspace(271), ptr addrspace(271) %189, align 4, !dbg !628
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1728, !dbg !629
  %192 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !630
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 928, !dbg !630
  store ptr addrspace(271) %191, ptr addrspace(271) %193, align 4, !dbg !631
  %194 = load ptr addrspace(271), ptr %2, align 4, !dbg !632
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 16, !dbg !633
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !633
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1792, !dbg !634
  %198 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !635
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 924, !dbg !635
  store ptr addrspace(271) %197, ptr addrspace(271) %199, align 4, !dbg !636
  %200 = load ptr addrspace(271), ptr %2, align 4, !dbg !637
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 16, !dbg !638
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !638
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 1856, !dbg !639
  %204 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !640
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 992, !dbg !640
  store ptr addrspace(271) %203, ptr addrspace(271) %205, align 4, !dbg !641
  %206 = load ptr addrspace(271), ptr %2, align 4, !dbg !642
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 16, !dbg !643
  %208 = load ptr addrspace(271), ptr addrspace(271) %207, align 4, !dbg !643
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 1920, !dbg !644
  %210 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !645
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 1028, !dbg !645
  store ptr addrspace(271) %209, ptr addrspace(271) %211, align 4, !dbg !646
  %212 = load ptr addrspace(271), ptr %2, align 4, !dbg !647
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 16, !dbg !648
  %214 = load ptr addrspace(271), ptr addrspace(271) %213, align 4, !dbg !648
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 1984, !dbg !649
  %216 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !650
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 932, !dbg !650
  store ptr addrspace(271) %215, ptr addrspace(271) %217, align 4, !dbg !651
  %218 = load ptr addrspace(271), ptr %2, align 4, !dbg !652
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !653
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !653
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 2048, !dbg !654
  %222 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !655
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 936, !dbg !655
  store ptr addrspace(271) %221, ptr addrspace(271) %223, align 4, !dbg !656
  %224 = load ptr addrspace(271), ptr %2, align 4, !dbg !657
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 16, !dbg !658
  %226 = load ptr addrspace(271), ptr addrspace(271) %225, align 4, !dbg !658
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 2112, !dbg !659
  %228 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !660
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 960, !dbg !660
  store ptr addrspace(271) %227, ptr addrspace(271) %229, align 4, !dbg !661
  %230 = load ptr addrspace(271), ptr %2, align 4, !dbg !662
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 16, !dbg !663
  %232 = load ptr addrspace(271), ptr addrspace(271) %231, align 4, !dbg !663
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 2176, !dbg !664
  %234 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !665
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 976, !dbg !665
  store ptr addrspace(271) %233, ptr addrspace(271) %235, align 4, !dbg !666
  %236 = load ptr addrspace(271), ptr %2, align 4, !dbg !667
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 16, !dbg !668
  %238 = load ptr addrspace(271), ptr addrspace(271) %237, align 4, !dbg !668
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 2240, !dbg !669
  %240 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !670
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 972, !dbg !670
  store ptr addrspace(271) %239, ptr addrspace(271) %241, align 4, !dbg !671
  %242 = load ptr addrspace(271), ptr %2, align 4, !dbg !672
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 16, !dbg !673
  %244 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !673
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 2304, !dbg !674
  %246 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !675
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 940, !dbg !675
  store ptr addrspace(271) %245, ptr addrspace(271) %247, align 4, !dbg !676
  %248 = load ptr addrspace(271), ptr %2, align 4, !dbg !677
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 16, !dbg !678
  %250 = load ptr addrspace(271), ptr addrspace(271) %249, align 4, !dbg !678
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 2368, !dbg !679
  %252 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !680
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 948, !dbg !680
  store ptr addrspace(271) %251, ptr addrspace(271) %253, align 4, !dbg !681
  %254 = load ptr addrspace(271), ptr %2, align 4, !dbg !682
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 16, !dbg !683
  %256 = load ptr addrspace(271), ptr addrspace(271) %255, align 4, !dbg !683
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 2432, !dbg !684
  %258 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !685
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 944, !dbg !685
  store ptr addrspace(271) %257, ptr addrspace(271) %259, align 4, !dbg !686
  %260 = load ptr addrspace(271), ptr %2, align 4, !dbg !687
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 16, !dbg !688
  %262 = load ptr addrspace(271), ptr addrspace(271) %261, align 4, !dbg !688
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 2496, !dbg !689
  %264 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !690
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 1016, !dbg !690
  store ptr addrspace(271) %263, ptr addrspace(271) %265, align 4, !dbg !691
  %266 = load ptr addrspace(271), ptr %2, align 4, !dbg !692
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 16, !dbg !693
  %268 = load ptr addrspace(271), ptr addrspace(271) %267, align 4, !dbg !693
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 2752, !dbg !694
  %270 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !695
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 1040, !dbg !695
  store ptr addrspace(271) %269, ptr addrspace(271) %271, align 4, !dbg !696
  %272 = load ptr addrspace(271), ptr %2, align 4, !dbg !697
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 16, !dbg !698
  %274 = load ptr addrspace(271), ptr addrspace(271) %273, align 4, !dbg !698
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 2816, !dbg !699
  %276 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !700
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 1096, !dbg !700
  store ptr addrspace(271) %275, ptr addrspace(271) %277, align 4, !dbg !701
  %278 = load ptr addrspace(271), ptr %2, align 4, !dbg !702
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 16, !dbg !703
  %280 = load ptr addrspace(271), ptr addrspace(271) %279, align 4, !dbg !703
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 2880, !dbg !704
  %282 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !705
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 1084, !dbg !705
  store ptr addrspace(271) %281, ptr addrspace(271) %283, align 4, !dbg !706
  %284 = load ptr addrspace(271), ptr %2, align 4, !dbg !707
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 16, !dbg !708
  %286 = load ptr addrspace(271), ptr addrspace(271) %285, align 4, !dbg !708
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 2944, !dbg !709
  %288 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !710
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 1088, !dbg !710
  store ptr addrspace(271) %287, ptr addrspace(271) %289, align 4, !dbg !711
  %290 = load ptr addrspace(271), ptr %2, align 4, !dbg !712
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 16, !dbg !713
  %292 = load ptr addrspace(271), ptr addrspace(271) %291, align 4, !dbg !713
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 3008, !dbg !714
  %294 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !715
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 1092, !dbg !715
  store ptr addrspace(271) %293, ptr addrspace(271) %295, align 4, !dbg !716
  %296 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !717
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 964, !dbg !717
  store ptr addrspace(271) null, ptr addrspace(271) %297, align 4, !dbg !718
  %298 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !719
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 968, !dbg !719
  store ptr addrspace(271) null, ptr addrspace(271) %299, align 4, !dbg !720
  %300 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !721
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 1004, !dbg !721
  store ptr addrspace(271) null, ptr addrspace(271) %301, align 4, !dbg !722
  %302 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !723
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 1064, !dbg !723
  store ptr addrspace(271) null, ptr addrspace(271) %303, align 4, !dbg !724
  %304 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !725
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %304, i32 1100, !dbg !725
  store ptr addrspace(271) null, ptr addrspace(271) %305, align 4, !dbg !726
  %306 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !727
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 868, !dbg !728
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !729
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 4, !dbg !730
  %310 = load ptr addrspace(271), ptr addrspace(271) %309, align 4, !dbg !730
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 4, !dbg !731
  %312 = load i32, ptr addrspace(271) %311, align 4, !dbg !731
  %313 = and i32 %312, -4, !dbg !732
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 %313, !dbg !733
  %315 = addrspacecast ptr addrspace(271) %314 to ptr, !dbg !734
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 916, !dbg !735
  %317 = addrspacecast ptr addrspace(271) %316 to ptr, !dbg !736
  call void @Flash_Create(ptr noundef %308, ptr noundef %315, ptr noundef %317) #6, !dbg !737
  %318 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !738
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 868, !dbg !739
  %320 = addrspacecast ptr addrspace(271) %319 to ptr, !dbg !740
  call void @Flash_Play(ptr noundef %320, i32 noundef 1) #6, !dbg !741
  %321 = call i32 @Rand_Libc() #6, !dbg !742
  %322 = srem i32 %321, 32, !dbg !743
  %323 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !744
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 1192, !dbg !745
  store i32 %322, ptr addrspace(271) %324, align 4, !dbg !746
  %325 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !747
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 4, !dbg !748
  %327 = load ptr addrspace(271), ptr addrspace(271) %326, align 4, !dbg !748
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 32, !dbg !749
  %329 = load i32, ptr addrspace(271) %328, align 4, !dbg !749
  %330 = and i32 %329, -4, !dbg !750
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 %330, !dbg !751
  store ptr addrspace(271) %331, ptr %2, align 4, !dbg !752, !DIAssignID !753
    #dbg_assign(ptr addrspace(271) %331, !453, !DIExpression(), !753, ptr %2, !DIExpression(), !457)
  %332 = addrspacecast ptr addrspace(271) %331 to ptr, !dbg !754
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %332, ptr noundef %332) #6, !dbg !755
  %333 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !756
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 4, !dbg !757
  %335 = load ptr addrspace(271), ptr addrspace(271) %334, align 4, !dbg !757
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 36, !dbg !758
  %337 = load i32, ptr addrspace(271) %336, align 4, !dbg !758
  %338 = and i32 %337, -4, !dbg !759
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 %338, !dbg !760
  %340 = addrspacecast ptr addrspace(271) %339 to ptr, !dbg !761
  %341 = load ptr addrspace(271), ptr %2, align 4, !dbg !762
  %342 = addrspacecast ptr addrspace(271) %341 to ptr, !dbg !762
  call void @IconWin_Init(ptr noundef %340, ptr noundef %342) #6, !dbg !763
  call void @IconWin_Open() #6, !dbg !764
  %343 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !765
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 4, !dbg !766
  %345 = load ptr addrspace(271), ptr addrspace(271) %344, align 4, !dbg !766
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 48, !dbg !767
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !767
  %348 = and i32 %347, -4, !dbg !768
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 %348, !dbg !769
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 12, !dbg !770
  store ptr addrspace(271) %349, ptr addrspace(271) %350, align 4, !dbg !771
  %351 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !772
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 4, !dbg !773
  %353 = load ptr addrspace(271), ptr addrspace(271) %352, align 4, !dbg !773
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 44, !dbg !774
  %355 = load i32, ptr addrspace(271) %354, align 4, !dbg !774
  %356 = and i32 %355, -4, !dbg !775
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 %356, !dbg !776
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 16, !dbg !777
  store ptr addrspace(271) %357, ptr addrspace(271) %358, align 4, !dbg !778
  %359 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !779
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 4, !dbg !780
  %361 = load ptr addrspace(271), ptr addrspace(271) %360, align 4, !dbg !780
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 56, !dbg !781
  %363 = load i32, ptr addrspace(271) %362, align 4, !dbg !781
  %364 = and i32 %363, -4, !dbg !782
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 %364, !dbg !783
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 20, !dbg !784
  store ptr addrspace(271) %365, ptr addrspace(271) %366, align 4, !dbg !785
    #dbg_value(i32 0, !454, !DIExpression(), !457)
    #dbg_value(i32 0, !454, !DIExpression(), !457)
  %367 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !786
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 24, !dbg !789
  %369 = addrspacecast ptr addrspace(271) %368 to ptr, !dbg !790
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 12, !dbg !791
  %371 = load ptr addrspace(271), ptr addrspace(271) %370, align 4, !dbg !791
  %372 = addrspacecast ptr addrspace(271) %371 to ptr, !dbg !792
  call void @TextBox_Init(ptr noundef %369, ptr noundef %372, i32 noundef 0) #6, !dbg !793
  %373 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !794
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 24, !dbg !795
  %375 = addrspacecast ptr addrspace(271) %374 to ptr, !dbg !796
  call void @TextBox_SetUnk50(ptr noundef %375, i32 noundef 0) #6, !dbg !797
    #dbg_value(i32 1, !454, !DIExpression(), !457)
  %376 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !786
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 164, !dbg !786
  %378 = addrspacecast ptr addrspace(271) %377 to ptr, !dbg !790
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 12, !dbg !791
  %380 = load ptr addrspace(271), ptr addrspace(271) %379, align 4, !dbg !791
  %381 = addrspacecast ptr addrspace(271) %380 to ptr, !dbg !792
  call void @TextBox_Init(ptr noundef %378, ptr noundef %381, i32 noundef 0) #6, !dbg !793
  %382 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !794
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %382, i32 164, !dbg !794
  %384 = addrspacecast ptr addrspace(271) %383 to ptr, !dbg !796
  call void @TextBox_SetUnk50(ptr noundef %384, i32 noundef 0) #6, !dbg !797
    #dbg_value(i32 2, !454, !DIExpression(), !457)
  %385 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !786
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 304, !dbg !786
  %387 = addrspacecast ptr addrspace(271) %386 to ptr, !dbg !790
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 12, !dbg !791
  %389 = load ptr addrspace(271), ptr addrspace(271) %388, align 4, !dbg !791
  %390 = addrspacecast ptr addrspace(271) %389 to ptr, !dbg !792
  call void @TextBox_Init(ptr noundef %387, ptr noundef %390, i32 noundef 0) #6, !dbg !793
  %391 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !794
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 304, !dbg !794
  %393 = addrspacecast ptr addrspace(271) %392 to ptr, !dbg !796
  call void @TextBox_SetUnk50(ptr noundef %393, i32 noundef 0) #6, !dbg !797
    #dbg_value(i32 3, !454, !DIExpression(), !457)
  %394 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !786
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 444, !dbg !786
  %396 = addrspacecast ptr addrspace(271) %395 to ptr, !dbg !790
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 12, !dbg !791
  %398 = load ptr addrspace(271), ptr addrspace(271) %397, align 4, !dbg !791
  %399 = addrspacecast ptr addrspace(271) %398 to ptr, !dbg !792
  call void @TextBox_Init(ptr noundef %396, ptr noundef %399, i32 noundef 0) #6, !dbg !793
  %400 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !794
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %400, i32 444, !dbg !794
  %402 = addrspacecast ptr addrspace(271) %401 to ptr, !dbg !796
  call void @TextBox_SetUnk50(ptr noundef %402, i32 noundef 0) #6, !dbg !797
    #dbg_value(i32 4, !454, !DIExpression(), !457)
  %403 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !798
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 584, !dbg !799
  %405 = addrspacecast ptr addrspace(271) %404 to ptr, !dbg !800
  %406 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 20, !dbg !801
  %407 = load ptr addrspace(271), ptr addrspace(271) %406, align 4, !dbg !801
  %408 = addrspacecast ptr addrspace(271) %407 to ptr, !dbg !802
  call void @TextBox_Init(ptr noundef %405, ptr noundef %408, i32 noundef 0) #6, !dbg !803
  %409 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !804
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %409, i32 584, !dbg !805
  %411 = addrspacecast ptr addrspace(271) %410 to ptr, !dbg !806
  call void @TextBox_SetUnk50(ptr noundef %411, i32 noundef 0) #6, !dbg !807
  %412 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !808
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %412, i32 584, !dbg !809
  %414 = addrspacecast ptr addrspace(271) %413 to ptr, !dbg !810
  call void @TextBox_SetLineOffsets(ptr noundef %414, i32 noundef 12, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #6, !dbg !811
  %415 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !812
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %415, i32 4, !dbg !813
  %417 = load ptr addrspace(271), ptr addrspace(271) %416, align 4, !dbg !813
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %417, i32 52, !dbg !814
  %419 = load i32, ptr addrspace(271) %418, align 4, !dbg !814
  %420 = and i32 %419, -4, !dbg !815
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %417, i32 %420, !dbg !816
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %415, i32 864, !dbg !817
  store ptr addrspace(271) %421, ptr addrspace(271) %422, align 4, !dbg !818
  %423 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !819
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %423, i32 1184, !dbg !820
  store i32 -1, ptr addrspace(271) %424, align 4, !dbg !821
  %425 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !822
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %425, i32 1204, !dbg !823
  store i32 0, ptr addrspace(271) %426, align 4, !dbg !824
  %427 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !825
  %428 = getelementptr inbounds nuw i8, ptr addrspace(271) %427, i32 1156, !dbg !826
  store i32 15, ptr addrspace(271) %428, align 4, !dbg !827
  %429 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !828
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %429, i32 1220, !dbg !829
  store i8 0, ptr addrspace(271) %430, align 4, !dbg !830
  %431 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !831
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 1912, !dbg !832
  store i32 0, ptr addrspace(271) %432, align 4, !dbg !833
  %433 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !834
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %433, i32 1916, !dbg !835
  store i32 0, ptr addrspace(271) %434, align 4, !dbg !836
  %435 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !837
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 1216, !dbg !838
  store i32 0, ptr addrspace(271) %436, align 4, !dbg !839
  %437 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !840
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %437, i32 1180, !dbg !841
  store i32 0, ptr addrspace(271) %438, align 4, !dbg !842
  %439 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !843
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 1600, !dbg !844
  %441 = load i32, ptr addrspace(271) %440, align 4, !dbg !845
  %442 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !846
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %442, i32 1224, !dbg !847
  store i32 %441, ptr addrspace(271) %443, align 4, !dbg !848
  %444 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !849
  %445 = getelementptr inbounds nuw i8, ptr addrspace(271) %444, i32 1232, !dbg !850
  %446 = addrspacecast ptr addrspace(271) %445 to ptr, !dbg !851
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %444, i32 1200, !dbg !852
  %448 = addrspacecast ptr addrspace(271) %447 to ptr, !dbg !853
  %449 = call i32 @UbScore_Fill(i32 noundef 3, ptr noundef %446, ptr noundef %448) #6, !dbg !854
  %450 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !855
  %451 = getelementptr inbounds nuw i8, ptr addrspace(271) %450, i32 1208, !dbg !856
  store i32 %449, ptr addrspace(271) %451, align 4, !dbg !857
  %452 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !858
  %453 = getelementptr inbounds nuw i8, ptr addrspace(271) %452, i32 864, !dbg !859
  %454 = load ptr addrspace(271), ptr addrspace(271) %453, align 4, !dbg !859
  %455 = addrspacecast ptr addrspace(271) %454 to ptr, !dbg !858
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %452, i32 1232, !dbg !860
  %457 = addrspacecast ptr addrspace(271) %456 to ptr, !dbg !861
  call void @UbScore_CalcPoints(ptr noundef %455, ptr noundef %457) #6, !dbg !862
  %458 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !863
  %459 = getelementptr inbounds nuw i8, ptr addrspace(271) %458, i32 1232, !dbg !864
  %460 = addrspacecast ptr addrspace(271) %459 to ptr, !dbg !865
  %461 = call i32 @UbScore_CalcRank(i32 noundef 3, ptr noundef %460) #6, !dbg !866
    #dbg_value(i32 %461, !455, !DIExpression(), !457)
  %462 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !867
  %463 = getelementptr inbounds nuw i8, ptr addrspace(271) %462, i32 1224, !dbg !869
  %464 = load i32, ptr addrspace(271) %463, align 4, !dbg !869
  %465 = icmp eq i32 %464, 1, !dbg !870
  br i1 %465, label %466, label %525, !dbg !871

466:                                              ; preds = %1
  %467 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !872
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %467, i32 1672, !dbg !874
  %469 = load i32, ptr addrspace(271) %468, align 4, !dbg !875
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %462, i32 1228, !dbg !876
  store i32 %469, ptr addrspace(271) %470, align 4, !dbg !877
  call void @IconWin_SetIcon(i32 noundef 4) #6, !dbg !878
  %471 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !879
  %472 = getelementptr inbounds nuw i8, ptr addrspace(271) %471, i32 1208, !dbg !881
  %473 = load i32, ptr addrspace(271) %472, align 4, !dbg !881
  %474 = icmp eq i32 %473, 0, !dbg !882
  br i1 %474, label %475, label %544, !dbg !883

475:                                              ; preds = %466
  %476 = getelementptr inbounds nuw i8, ptr addrspace(271) %471, i32 1228, !dbg !884
  %477 = load i32, ptr addrspace(271) %476, align 4, !dbg !884
  %478 = getelementptr inbounds nuw i8, ptr addrspace(271) %471, i32 1232, !dbg !886
  %479 = addrspacecast ptr addrspace(271) %478 to ptr, !dbg !887
  %480 = call i32 @UbScore_SaveBestC(i32 noundef %477, i32 noundef %461, ptr noundef %479) #6, !dbg !888
  %481 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !889
  %482 = getelementptr inbounds nuw i8, ptr addrspace(271) %481, i32 1212, !dbg !890
  store i32 %480, ptr addrspace(271) %482, align 4, !dbg !891
  %483 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !892
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %483, i32 1228, !dbg !894
  %485 = load i32, ptr addrspace(271) %484, align 4, !dbg !894
    #dbg_value(i32 %485, !414, !DIExpression(), !895)
    #dbg_value(i32 0, !415, !DIExpression(), !895)
  %486 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !897
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %486, i32 1920, !dbg !898
  %488 = getelementptr inbounds %struct.UoCourseRec, ptr addrspace(271) %487, i32 %485, !dbg !897
  store i8 1, ptr addrspace(271) %488, align 4, !dbg !899
    #dbg_value(i32 0, !416, !DIExpression(), !895)
  %489 = load ptr addrspace(271), ptr @gSaveData, align 4
  %490 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 1920
  %491 = load i8, ptr addrspace(271) %490, align 4, !dbg !900
  %492 = icmp ne i8 %491, 0, !dbg !901
  %493 = zext i1 %492 to i32, !dbg !902
    #dbg_value(i32 %493, !415, !DIExpression(), !895)
    #dbg_value(i32 1, !416, !DIExpression(), !895)
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 1932, !dbg !903
  %495 = load i8, ptr addrspace(271) %494, align 4, !dbg !900
  %496 = icmp ne i8 %495, 0, !dbg !904
  %497 = zext i1 %496 to i32, !dbg !905
  %498 = add nuw nsw i32 %497, %493, !dbg !905
    #dbg_value(i32 %498, !415, !DIExpression(), !895)
    #dbg_value(i32 2, !416, !DIExpression(), !895)
  %499 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 1944, !dbg !903
  %500 = load i8, ptr addrspace(271) %499, align 4, !dbg !900
  %501 = icmp ne i8 %500, 0, !dbg !906
  %502 = zext i1 %501 to i32, !dbg !907
  %503 = add nuw nsw i32 %498, %502, !dbg !907
    #dbg_value(i32 %503, !415, !DIExpression(), !895)
    #dbg_value(i32 3, !416, !DIExpression(), !895)
  %504 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 1956, !dbg !903
  %505 = load i8, ptr addrspace(271) %504, align 4, !dbg !900
  %506 = icmp ne i8 %505, 0, !dbg !908
  %507 = zext i1 %506 to i32, !dbg !909
  %508 = add nuw nsw i32 %503, %507, !dbg !909
    #dbg_value(i32 %508, !415, !DIExpression(), !895)
    #dbg_value(i32 4, !416, !DIExpression(), !895)
  %509 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 1968, !dbg !903
  %510 = load i8, ptr addrspace(271) %509, align 4, !dbg !900
  %511 = icmp ne i8 %510, 0, !dbg !910
  %512 = zext i1 %511 to i32, !dbg !911
  %513 = add nuw nsw i32 %508, %512, !dbg !911
    #dbg_value(i32 %513, !415, !DIExpression(), !895)
    #dbg_value(i32 5, !416, !DIExpression(), !895)
  %514 = icmp eq i32 %513, 5, !dbg !912
  br i1 %514, label %515, label %544, !dbg !913

515:                                              ; preds = %475
  %516 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 520, !dbg !914
  %517 = load i32, ptr addrspace(271) %516, align 4, !dbg !914
  %518 = and i32 %517, 16, !dbg !915
  %519 = icmp eq i32 %518, 0, !dbg !916
  br i1 %519, label %520, label %544, !dbg !917

520:                                              ; preds = %515
  %521 = or disjoint i32 %517, 16, !dbg !918
  store i32 %521, ptr addrspace(271) %516, align 4, !dbg !919
  %522 = call i32 @UbScore_GetRewardItem(i32 noundef 5) #6, !dbg !920
  call void @Save_AddItem(i32 noundef %522) #6, !dbg !922
  %523 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !923
  %524 = getelementptr inbounds nuw i8, ptr addrspace(271) %523, i32 1216, !dbg !924
  store i32 1, ptr addrspace(271) %524, align 4, !dbg !925
  br label %544, !dbg !926

525:                                              ; preds = %1
  call void @IconWin_SetIcon(i32 noundef 3) #6, !dbg !927
  %526 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !929
  %527 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 1208, !dbg !931
  %528 = load i32, ptr addrspace(271) %527, align 4, !dbg !931
  %529 = icmp eq i32 %528, 0, !dbg !932
  br i1 %529, label %530, label %544, !dbg !933

530:                                              ; preds = %525
  %531 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !934
  %532 = getelementptr inbounds nuw i8, ptr addrspace(271) %531, i32 1916, !dbg !935
  %533 = load i32, ptr addrspace(271) %532, align 4, !dbg !935
  %534 = icmp eq i32 %533, 1, !dbg !936
  br i1 %534, label %535, label %544, !dbg !937

535:                                              ; preds = %530
  %536 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !938
  %537 = getelementptr inbounds nuw i8, ptr addrspace(271) %536, i32 1668, !dbg !939
  %538 = load i32, ptr addrspace(271) %537, align 4, !dbg !939
  %539 = and i32 %538, 8, !dbg !940
  %540 = icmp eq i32 %539, 0, !dbg !941
  br i1 %540, label %544, label %541, !dbg !942

541:                                              ; preds = %535
  %542 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 1216, !dbg !943
  store i32 1, ptr addrspace(271) %542, align 4, !dbg !945
  %543 = call i32 @UbScore_GetRewardItem(i32 noundef 4) #6, !dbg !946
  call void @Save_AddItem(i32 noundef %543) #6, !dbg !947
  br label %544, !dbg !948

544:                                              ; preds = %475, %515, %525, %530, %535, %541, %466, %520
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !949
  ret void, !dbg !950
}

; Function Attrs: noimplicitfloat
declare !dbg !951 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !955 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !958 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !962 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !965 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !969 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !972 dso_local i32 @Rand_Libc() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !975 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !978 dso_local void @IconWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !979 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !983 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !986 dso_local void @TextBox_SetLineOffsets(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !989 dso_local i32 @UbScore_Fill(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !993 dso_local void @UbScore_CalcPoints(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !996 dso_local i32 @UbScore_CalcRank(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !999 dso_local void @IconWin_SetIcon(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1000 dso_local i32 @UbScore_SaveBestC(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1003 dso_local void @Save_AddItem(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1004 dso_local i32 @UbScore_GetRewardItem(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbResult_Term() local_unnamed_addr #2 !dbg !1005 {
  tail call void @IconWin_Term() #6, !dbg !1008
    #dbg_value(i32 0, !1007, !DIExpression(), !1009)
    #dbg_value(i32 poison, !1007, !DIExpression(), !1009)
  %1 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1010
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 868, !dbg !1013
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1014
  tail call void @Flash_Destroy(ptr noundef %3) #6, !dbg !1015
    #dbg_value(i32 poison, !1007, !DIExpression(), !1009)
  %4 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1016
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1018
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1018
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1019
  br i1 %7, label %13, label %8, !dbg !1020

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1021
  tail call void @Heap_Free(ptr noundef %9) #6, !dbg !1023
  %10 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1024
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1025
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !1026
  %12 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1027
  br label %13, !dbg !1029

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !1027
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1030
  br i1 %15, label %18, label %16, !dbg !1031

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1032
  tail call void @Heap_Free(ptr noundef %17) #6, !dbg !1034
  store ptr addrspace(271) null, ptr @gUbResult, align 4, !dbg !1035
  br label %18, !dbg !1036

18:                                               ; preds = %16, %13
  ret void, !dbg !1037
}

; Function Attrs: noimplicitfloat
declare !dbg !1038 dso_local void @IconWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1039 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1042 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbResult_Draw() local_unnamed_addr #2 !dbg !1045 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1070
    #dbg_assign(i1 poison, !1047, !DIExpression(), !1070, ptr %1, !DIExpression(), !1071)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !1072
    #dbg_assign(i1 poison, !1053, !DIExpression(), !1072, ptr %2, !DIExpression(), !1071)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1073
    #dbg_assign(i1 poison, !1062, !DIExpression(), !1073, ptr %3, !DIExpression(), !1071)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !1074
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1075
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1076
  %4 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1077
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 912, !dbg !1078
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1078
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1077
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #6, !dbg !1079
  %8 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1080
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 868, !dbg !1081
    #dbg_value(ptr addrspace(271) %9, !1066, !DIExpression(), !1071)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1082
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull %1) #6, !dbg !1083
  %11 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1084
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1192, !dbg !1085
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1086
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %13, i32 noundef 0) #6, !dbg !1087
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #6, !dbg !1088
  %14 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1089
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1196, !dbg !1090
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1091
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %16, i32 noundef 0) #6, !dbg !1092
  %17 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1093
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1208, !dbg !1095
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1095
  %20 = icmp eq i32 %19, 0, !dbg !1096
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #6, !dbg !1097
  %21 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1097
  br i1 %20, label %22, label %33, !dbg !1098

22:                                               ; preds = %0
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1224, !dbg !1099
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1099
  %25 = icmp eq i32 %24, 0, !dbg !1102
  br i1 %25, label %26, label %32, !dbg !1103

26:                                               ; preds = %22
  %27 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1104
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1668, !dbg !1105
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1105
  %30 = and i32 %29, 8, !dbg !1106
  %31 = icmp eq i32 %30, 0, !dbg !1107
  br i1 %31, label %32, label %33, !dbg !1108

32:                                               ; preds = %26, %22
  br label %33

33:                                               ; preds = %0, %26, %32
  %34 = phi i32 [ 320, %26 ], [ 321, %32 ], [ 322, %0 ]
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 444, !dbg !1097
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1097
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %34, ptr noundef %36) #6, !dbg !1097
  store i32 0, ptr %2, align 4, !dbg !1109, !DIAssignID !1110
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1110, ptr %2, !DIExpression(), !1071)
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1111
  store i32 64, ptr %37, align 4, !dbg !1112, !DIAssignID !1113
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1113, ptr %37, !DIExpression(), !1071)
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1114
  store i32 512, ptr %38, align 4, !dbg !1115, !DIAssignID !1116
    #dbg_assign(i32 512, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1116, ptr %38, !DIExpression(), !1071)
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1117
  store i32 128, ptr %39, align 4, !dbg !1118, !DIAssignID !1119
    #dbg_assign(i32 128, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1119, ptr %39, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #6, !dbg !1120
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1121
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #6, !dbg !1122
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1123
  store i32 0, ptr %2, align 4, !dbg !1124, !DIAssignID !1125
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1125, ptr %2, !DIExpression(), !1071)
  store i32 32, ptr %37, align 4, !dbg !1126, !DIAssignID !1127
    #dbg_assign(i32 32, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1127, ptr %37, !DIExpression(), !1071)
  store i32 32, ptr %38, align 4, !dbg !1128, !DIAssignID !1129
    #dbg_assign(i32 32, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1129, ptr %38, !DIExpression(), !1071)
  store i32 64, ptr %39, align 4, !dbg !1130, !DIAssignID !1131
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1131, ptr %39, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #6, !dbg !1132
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1133
  %40 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1134
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1204, !dbg !1136
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1136
  %43 = icmp ne i32 %42, 0, !dbg !1137
  %44 = zext i1 %43 to i32
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %44) #6, !dbg !1138
  store i32 32, ptr %2, align 4, !dbg !1139, !DIAssignID !1140
    #dbg_assign(i32 32, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1140, ptr %2, !DIExpression(), !1071)
  store i32 32, ptr %37, align 4, !dbg !1141, !DIAssignID !1142
    #dbg_assign(i32 32, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1142, ptr %37, !DIExpression(), !1071)
  store i32 64, ptr %38, align 4, !dbg !1143, !DIAssignID !1144
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1144, ptr %38, !DIExpression(), !1071)
  store i32 64, ptr %39, align 4, !dbg !1145, !DIAssignID !1146
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1146, ptr %39, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #6, !dbg !1147
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1148
  %45 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1149
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1888, !dbg !1151
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1151
  %48 = icmp eq i32 %47, 0, !dbg !1152
  br i1 %48, label %55, label %49, !dbg !1153

49:                                               ; preds = %33
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1204, !dbg !1154
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1154
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1200, !dbg !1155
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1155
  %54 = icmp slt i32 %51, %53, !dbg !1156
  br i1 %54, label %56, label %55, !dbg !1157

55:                                               ; preds = %49, %33
  br label %56

56:                                               ; preds = %49, %55
  %57 = phi i32 [ 0, %55 ], [ 1, %49 ]
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %57) #6, !dbg !1158
    #dbg_value(i32 0, !1068, !DIExpression(), !1071)
  %58 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1159
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1884, !dbg !1161
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1161
  %61 = icmp sgt i32 %60, 0, !dbg !1162
  br i1 %61, label %62, label %79, !dbg !1163

62:                                               ; preds = %56, %62
  %63 = phi i32 [ %64, %62 ], [ 0, %56 ]
    #dbg_value(i32 %63, !1068, !DIExpression(), !1071)
  %64 = add nuw nsw i32 %63, 1, !dbg !1164
  %65 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef %64) #6, !dbg !1166
  %66 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1167
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 1248, !dbg !1168
  %68 = getelementptr inbounds nuw %struct.UoScoreRow, ptr addrspace(271) %67, i32 %63, !dbg !1167
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1169
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.10, i32 noundef 0, i32 noundef 5, i32 noundef %69, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #6, !dbg !1170
  %70 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1171
  %71 = getelementptr inbounds nuw %struct.UoScoreRow, ptr addrspace(271) %70, i32 %63, !dbg !1171
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 1256, !dbg !1172
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1172
  %74 = mul nsw i32 %73, 100, !dbg !1173
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 0, i32 noundef 6, i32 noundef %74, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #6, !dbg !1174
    #dbg_value(i32 %64, !1068, !DIExpression(), !1071)
  %75 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1159
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 1884, !dbg !1161
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1161
  %78 = icmp slt i32 %64, %77, !dbg !1175
  br i1 %78, label %62, label %79, !dbg !1176, !llvm.loop !1177

79:                                               ; preds = %62, %56
  br label %80, !dbg !1180

80:                                               ; preds = %79, %115
  %81 = phi i32 [ %82, %115 ], [ 0, %79 ]
    #dbg_value(i32 %81, !1068, !DIExpression(), !1071)
  %82 = add nuw nsw i32 %81, 1, !dbg !1181
  %83 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.12, i32 noundef %82) #6, !dbg !1184
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1185
  %84 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1186
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1204, !dbg !1188
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1188
  %87 = mul nsw i32 %86, 3, !dbg !1189
  %88 = add nuw nsw i32 %81, -3, !dbg !1190
  %89 = add i32 %88, %87, !dbg !1191
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1888, !dbg !1192
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1192
  %92 = icmp slt i32 %89, %91, !dbg !1193
  br i1 %92, label %94, label %93, !dbg !1194

93:                                               ; preds = %80
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !1195
  br label %115, !dbg !1197

94:                                               ; preds = %80
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 1) #6, !dbg !1198
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #6, !dbg !1200
  %95 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1201
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 1296, !dbg !1202
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 1872, !dbg !1203
  %98 = getelementptr inbounds nuw i32, ptr addrspace(271) %97, i32 %81, !dbg !1204
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1204
  %100 = getelementptr inbounds %struct.UoScoreRow, ptr addrspace(271) %96, i32 %99, !dbg !1201
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1205
  %102 = add nsw i32 %101, 32, !dbg !1206
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 24, !dbg !1207
  %104 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %103, i32 %81, !dbg !1208
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1209
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %102, ptr noundef %105) #6, !dbg !1210
  %106 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.12, i32 noundef %82) #6, !dbg !1211
  %107 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1212
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 1872, !dbg !1213
  %109 = getelementptr inbounds nuw i32, ptr addrspace(271) %108, i32 %81, !dbg !1214
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1214
  %111 = getelementptr %struct.UoScoreRow, ptr addrspace(271) %107, i32 %110, !dbg !1212
  %112 = getelementptr i8, ptr addrspace(271) %111, i32 1304, !dbg !1215
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1215
  %114 = mul nsw i32 %113, 100, !dbg !1216
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 0, i32 noundef 5, i32 noundef %114, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #6, !dbg !1217
  br label %115

115:                                              ; preds = %93, %94
    #dbg_value(i32 %82, !1068, !DIExpression(), !1071)
  %116 = icmp eq i32 %82, 3, !dbg !1218
  br i1 %116, label %117, label %80, !dbg !1219, !llvm.loop !1220

117:                                              ; preds = %115
    #dbg_value(i32 1, !1068, !DIExpression(), !1071)
  store i32 0, ptr %2, align 4, !dbg !1222, !DIAssignID !1225
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1225, ptr %2, !DIExpression(), !1071)
  store i32 32, ptr %37, align 4, !dbg !1226, !DIAssignID !1227
    #dbg_assign(i32 32, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1227, ptr %37, !DIExpression(), !1071)
  store i32 256, ptr %38, align 4, !dbg !1228, !DIAssignID !1229
    #dbg_assign(i32 256, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1229, ptr %38, !DIExpression(), !1071)
  store i32 64, ptr %39, align 4, !dbg !1230, !DIAssignID !1231
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1231, ptr %39, !DIExpression(), !1071)
  %118 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 2) #6, !dbg !1232
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #6, !dbg !1233
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1234
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #6, !dbg !1235
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !1236
    #dbg_value(i32 2, !1068, !DIExpression(), !1071)
  store i32 0, ptr %2, align 4, !dbg !1237, !DIAssignID !1225
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1225, ptr %2, !DIExpression(), !1071)
  store i32 64, ptr %37, align 4, !dbg !1238, !DIAssignID !1227
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1227, ptr %37, !DIExpression(), !1071)
  store i32 256, ptr %38, align 4, !dbg !1239, !DIAssignID !1229
    #dbg_assign(i32 256, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1229, ptr %38, !DIExpression(), !1071)
  store i32 96, ptr %39, align 4, !dbg !1240, !DIAssignID !1231
    #dbg_assign(i32 96, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1231, ptr %39, !DIExpression(), !1071)
  %119 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 3) #6, !dbg !1232
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #6, !dbg !1233
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1234
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #6, !dbg !1235
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !1236
    #dbg_value(i32 3, !1068, !DIExpression(), !1071)
  store i32 0, ptr %2, align 4, !dbg !1241, !DIAssignID !1225
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1225, ptr %2, !DIExpression(), !1071)
  store i32 96, ptr %37, align 4, !dbg !1242, !DIAssignID !1227
    #dbg_assign(i32 96, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1227, ptr %37, !DIExpression(), !1071)
  store i32 256, ptr %38, align 4, !dbg !1243, !DIAssignID !1229
    #dbg_assign(i32 256, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1229, ptr %38, !DIExpression(), !1071)
  store i32 128, ptr %39, align 4, !dbg !1244, !DIAssignID !1231
    #dbg_assign(i32 128, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1231, ptr %39, !DIExpression(), !1071)
  %120 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 4) #6, !dbg !1232
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #6, !dbg !1233
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1234
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #6, !dbg !1235
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !1236
    #dbg_value(i32 4, !1068, !DIExpression(), !1071)
  %121 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1245
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 1896, !dbg !1246
  %123 = load i16, ptr addrspace(271) %122, align 4, !dbg !1245
  %124 = sext i16 %123 to i32, !dbg !1245
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 4, i32 noundef 2, i32 noundef %124, i32 noundef 32, i32 noundef 32, i32 noundef 1) #6, !dbg !1247
  %125 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1248
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 1898, !dbg !1248
  %127 = load i16, ptr addrspace(271) %126, align 2, !dbg !1248
  %128 = sext i16 %127 to i32, !dbg !1248
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 2, i32 noundef 2, i32 noundef %128, i32 noundef 32, i32 noundef 32, i32 noundef 1) #6, !dbg !1249
  %129 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1250
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 1900, !dbg !1250
  %131 = load i16, ptr addrspace(271) %130, align 4, !dbg !1250
  %132 = sext i16 %131 to i32, !dbg !1250
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 0, i32 noundef 2, i32 noundef %132, i32 noundef 32, i32 noundef 32, i32 noundef 1) #6, !dbg !1251
  store i32 0, ptr %2, align 4, !dbg !1252, !DIAssignID !1253
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1253, ptr %2, !DIExpression(), !1071)
  store i32 128, ptr %37, align 4, !dbg !1254, !DIAssignID !1255
    #dbg_assign(i32 128, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1255, ptr %37, !DIExpression(), !1071)
  store i32 256, ptr %38, align 4, !dbg !1256, !DIAssignID !1257
    #dbg_assign(i32 256, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1257, ptr %38, !DIExpression(), !1071)
  store i32 160, ptr %39, align 4, !dbg !1258, !DIAssignID !1259
    #dbg_assign(i32 160, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1259, ptr %39, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.18, ptr noundef nonnull %1) #6, !dbg !1260
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1261
  store i32 0, ptr %2, align 4, !dbg !1262, !DIAssignID !1263
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1263, ptr %2, !DIExpression(), !1071)
  store i32 128, ptr %37, align 4, !dbg !1264, !DIAssignID !1265
    #dbg_assign(i32 128, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1265, ptr %37, !DIExpression(), !1071)
  store i32 512, ptr %38, align 4, !dbg !1266, !DIAssignID !1267
    #dbg_assign(i32 512, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1267, ptr %38, !DIExpression(), !1071)
  store i32 192, ptr %39, align 4, !dbg !1268, !DIAssignID !1269
    #dbg_assign(i32 192, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1269, ptr %39, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.19, ptr noundef nonnull %1) #6, !dbg !1270
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1271
  %133 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1272
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 1240, !dbg !1273
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !1273
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.20, i32 noundef 0, i32 noundef 6, i32 noundef %135, i32 noundef 32, i32 noundef 32, i32 noundef 0) #6, !dbg !1274
  store i32 0, ptr %2, align 4, !dbg !1275, !DIAssignID !1276
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1276, ptr %2, !DIExpression(), !1071)
  store i32 64, ptr %37, align 4, !dbg !1277, !DIAssignID !1278
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1278, ptr %37, !DIExpression(), !1071)
  store i32 256, ptr %38, align 4, !dbg !1279, !DIAssignID !1280
    #dbg_assign(i32 256, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1280, ptr %38, !DIExpression(), !1071)
  store i32 96, ptr %39, align 4, !dbg !1281, !DIAssignID !1282
    #dbg_assign(i32 96, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1282, ptr %39, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.21, ptr noundef nonnull %1) #6, !dbg !1283
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1284
  %136 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1285
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 12328, !dbg !1286
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !1286
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.22, i32 noundef 0, i32 noundef 9, i32 noundef %138, i32 noundef 32, i32 noundef 32, i32 noundef 0) #6, !dbg !1287
  store i32 0, ptr %2, align 4, !dbg !1288, !DIAssignID !1289
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1289, ptr %2, !DIExpression(), !1071)
  store i32 32, ptr %37, align 4, !dbg !1290, !DIAssignID !1291
    #dbg_assign(i32 32, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1291, ptr %37, !DIExpression(), !1071)
  store i32 256, ptr %38, align 4, !dbg !1292, !DIAssignID !1293
    #dbg_assign(i32 256, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1293, ptr %38, !DIExpression(), !1071)
  store i32 64, ptr %39, align 4, !dbg !1294, !DIAssignID !1295
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1295, ptr %39, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #6, !dbg !1296
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1297
  %139 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1298
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 1232, !dbg !1299
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1300
  %142 = mul nsw i32 %141, 100, !dbg !1301
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.24, i32 noundef 0, i32 noundef 9, i32 noundef %142, i32 noundef 32, i32 noundef 32, i32 noundef 0) #6, !dbg !1302
  %143 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1303
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 1908, !dbg !1304
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1304
  %146 = shl nsw i32 %145, 6, !dbg !1305
  store i32 %146, ptr %2, align 4, !dbg !1306, !DIAssignID !1307
    #dbg_assign(i32 %146, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1307, ptr %2, !DIExpression(), !1071)
  store i32 0, ptr %37, align 4, !dbg !1308, !DIAssignID !1309
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1309, ptr %37, !DIExpression(), !1071)
  %147 = add nsw i32 %146, 64, !dbg !1310
  store i32 %147, ptr %38, align 4, !dbg !1311, !DIAssignID !1312
    #dbg_assign(i32 %147, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1312, ptr %38, !DIExpression(), !1071)
  store i32 64, ptr %39, align 4, !dbg !1313, !DIAssignID !1314
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1314, ptr %39, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.25, ptr noundef nonnull %1) #6, !dbg !1315
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1316
  %148 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1317
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 1224, !dbg !1319
  %150 = load i32, ptr addrspace(271) %149, align 4, !dbg !1319
  %151 = icmp eq i32 %150, 0, !dbg !1320
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.26, ptr noundef nonnull %1) #6, !dbg !1321
  br i1 %151, label %158, label %152, !dbg !1322

152:                                              ; preds = %117
  %153 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1323
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 1212, !dbg !1326
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !1326
  %156 = icmp eq i32 %155, 0, !dbg !1327
  br i1 %156, label %158, label %157, !dbg !1328

157:                                              ; preds = %152
  store i32 0, ptr %2, align 4, !dbg !1329, !DIAssignID !1331
    #dbg_assign(i32 0, !1053, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1331, ptr %2, !DIExpression(), !1071)
  store i32 64, ptr %37, align 4, !dbg !1332, !DIAssignID !1333
    #dbg_assign(i32 64, !1053, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1333, ptr %37, !DIExpression(), !1071)
  store i32 256, ptr %38, align 4, !dbg !1334, !DIAssignID !1335
    #dbg_assign(i32 256, !1053, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1335, ptr %38, !DIExpression(), !1071)
  store i32 128, ptr %39, align 4, !dbg !1336, !DIAssignID !1337
    #dbg_assign(i32 128, !1053, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1337, ptr %39, !DIExpression(), !1071)
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1338
  br label %158, !dbg !1339

158:                                              ; preds = %152, %117, %157
  %159 = phi i32 [ 1, %157 ], [ 0, %117 ], [ 0, %152 ]
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %159) #6, !dbg !1321
  %160 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1340
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1216, !dbg !1342
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !1342
  %163 = icmp eq i32 %162, 0, !dbg !1343
  br i1 %163, label %174, label %164, !dbg !1344

164:                                              ; preds = %158
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1224, !dbg !1345
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !1345
  %167 = icmp eq i32 %166, 0, !dbg !1348
    #dbg_value(i32 %169, !1069, !DIExpression(), !1071)
    #dbg_value(i32 %169, !1069, !DIExpression(), !1071)
  %168 = select i1 %167, i32 4, i32 5
  %169 = call i32 @UbScore_GetRewardItem(i32 noundef %168) #6, !dbg !1349
    #dbg_value(i32 %169, !1069, !DIExpression(), !1071)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.27, ptr noundef nonnull @.str.28, ptr noundef nonnull %1) #6, !dbg !1350
  %170 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1351
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 584, !dbg !1352
  %172 = addrspacecast ptr addrspace(271) %171 to ptr, !dbg !1353
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %169, ptr noundef %172) #6, !dbg !1354
  %173 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1355
  br label %174, !dbg !1356

174:                                              ; preds = %164, %158
  %175 = phi ptr addrspace(271) [ %173, %164 ], [ %160, %158 ], !dbg !1355
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 868, !dbg !1357
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !1358
  call void @Flash_Draw(ptr noundef %177) #6, !dbg !1359
  call void @IconWin_Draw() #6, !dbg !1360
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1361
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1361
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !1361
  ret void, !dbg !1362
}

; Function Attrs: noimplicitfloat
declare !dbg !1363 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1366 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1370 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1373 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1374 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1377 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1381 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1384 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1389 dso_local void @Num_DrawChild(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1392 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1395 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1396 dso_local void @IconWin_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbResult_Update() local_unnamed_addr #2 !dbg !1397 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1403
    #dbg_assign(i1 poison, !1399, !DIExpression(), !1403, ptr %1, !DIExpression(), !1404)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !1405
  %2 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1406
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 868, !dbg !1407
    #dbg_value(ptr addrspace(271) %3, !1400, !DIExpression(), !1404)
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1408
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1410
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1410
  %7 = and i32 %6, 256, !dbg !1411
  %8 = icmp eq i32 %7, 0, !dbg !1412
  br i1 %8, label %9, label %127, !dbg !1413

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1156, !dbg !1414
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1414
  %12 = icmp sgt i32 %11, 0, !dbg !1416
  br i1 %12, label %13, label %16, !dbg !1417

13:                                               ; preds = %9
  %14 = add nsw i32 %11, -1, !dbg !1418
  store i32 %14, ptr addrspace(271) %10, align 4, !dbg !1420
  %15 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1421
  br label %16, !dbg !1422

16:                                               ; preds = %13, %9
  %17 = phi ptr addrspace(271) [ %15, %13 ], [ %2, %9 ], !dbg !1421
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 868, !dbg !1423
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1424
  tail call void @Flash_Advance(ptr noundef %19) #6, !dbg !1425
  %20 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1426
    #dbg_value(ptr addrspace(271) %20, !1401, !DIExpression(), !1427)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 880, !dbg !1428
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1428
  %23 = and i32 %22, 1, !dbg !1430
  %24 = icmp eq i32 %23, 0, !dbg !1431
  br i1 %24, label %34, label %25, !dbg !1432

25:                                               ; preds = %16
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1168, !dbg !1433
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1433
  %28 = icmp eq i32 %27, 0, !dbg !1436
  br i1 %28, label %29, label %34, !dbg !1437

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1920, !dbg !1438
  store i32 1, ptr addrspace(271) %30, align 4, !dbg !1440
  %31 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1441
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 880
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1442
  br label %34, !dbg !1444

34:                                               ; preds = %25, %29, %16
  %35 = phi i32 [ %22, %25 ], [ %33, %29 ], [ %22, %16 ], !dbg !1442
  %36 = phi ptr addrspace(271) [ %20, %25 ], [ %31, %29 ], [ %20, %16 ], !dbg !1441
    #dbg_value(ptr addrspace(271) %36, !1401, !DIExpression(), !1427)
  %37 = and i32 %35, 4, !dbg !1445
  %38 = icmp eq i32 %37, 0, !dbg !1446
  br i1 %38, label %55, label %39, !dbg !1447

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1168, !dbg !1448
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1448
  %42 = icmp eq i32 %41, 1, !dbg !1451
  br i1 %42, label %43, label %46, !dbg !1452

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1912, !dbg !1453
  store i32 1, ptr addrspace(271) %44, align 4, !dbg !1455
  %45 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1456
    #dbg_value(ptr addrspace(271) %45, !1401, !DIExpression(), !1427)
  br label %46, !dbg !1457

46:                                               ; preds = %43, %39
  %47 = phi ptr addrspace(271) [ %45, %43 ], [ %36, %39 ], !dbg !1427
    #dbg_value(ptr addrspace(271) %47, !1401, !DIExpression(), !1427)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1232, !dbg !1458
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1459
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1204, !dbg !1460
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1460
  tail call void @UbScore_SetPage(ptr noundef %49, i32 noundef %51) #6, !dbg !1461
  %52 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1462
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 880
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1464
  br label %55, !dbg !1465

55:                                               ; preds = %46, %34
  %56 = phi i32 [ %54, %46 ], [ %35, %34 ], !dbg !1464
  %57 = phi ptr addrspace(271) [ %52, %46 ], [ %36, %34 ], !dbg !1462
  %58 = and i32 %56, 8, !dbg !1466
  %59 = icmp eq i32 %58, 0, !dbg !1467
  br i1 %59, label %79, label %60, !dbg !1468

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1168, !dbg !1469
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1471
  switch i32 %62, label %79 [
    i32 0, label %63
    i32 3, label %74
    i32 4, label %76
  ], !dbg !1472

63:                                               ; preds = %60
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1208, !dbg !1473
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1473
  %66 = icmp eq i32 %65, 0, !dbg !1476
  %67 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1477
  br i1 %66, label %68, label %71, !dbg !1478

68:                                               ; preds = %63
  call void @Flash_FindLabel(ptr noundef %67, ptr noundef null, ptr noundef nonnull @.str.29, ptr noundef nonnull %1) #6, !dbg !1479
  call void @Flash_ClipGotoLabel(ptr noundef %67, ptr noundef nonnull %1, ptr noundef nonnull @.str.30) #6, !dbg !1481
  %69 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1482
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1172, !dbg !1483
  store i32 1, ptr addrspace(271) %70, align 4, !dbg !1484
  br label %79, !dbg !1485

71:                                               ; preds = %63
  call void @Flash_FindLabel(ptr noundef %67, ptr noundef null, ptr noundef nonnull @.str.31, ptr noundef nonnull %1) #6, !dbg !1486
  call void @Flash_ClipGotoLabel(ptr noundef %67, ptr noundef nonnull %1, ptr noundef nonnull @.str.30) #6, !dbg !1488
  %72 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1489
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1172, !dbg !1490
  store i32 6, ptr addrspace(271) %73, align 4, !dbg !1491
  br label %79

74:                                               ; preds = %60
  %75 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1492
  tail call void @Flash_GotoLabel(ptr noundef %75, ptr noundef nonnull @.str.32, i32 noundef 1) #6, !dbg !1493
  br label %79, !dbg !1494

76:                                               ; preds = %60
  %77 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1495
  tail call void @Flash_GotoLabel(ptr noundef %77, ptr noundef nonnull @.str.33, i32 noundef 1) #6, !dbg !1496
  %78 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 6) #6, !dbg !1497
  br label %79, !dbg !1498

79:                                               ; preds = %74, %76, %60, %71, %68, %55
  %80 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1499
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1220, !dbg !1501
  %82 = load i8, ptr addrspace(271) %81, align 4, !dbg !1501
  %83 = icmp eq i8 %82, 0, !dbg !1502
  br i1 %83, label %127, label %84, !dbg !1503

84:                                               ; preds = %79
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1156, !dbg !1504
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1504
  %87 = icmp eq i32 %86, 0, !dbg !1507
  br i1 %87, label %88, label %127, !dbg !1508

88:                                               ; preds = %84
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1204, !dbg !1509
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1509
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 1200, !dbg !1512
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !1512
  %93 = icmp slt i32 %90, %92, !dbg !1513
  %94 = icmp eq i32 %90, 0, !dbg !1514
  %95 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1514
  br i1 %93, label %96, label %102, !dbg !1515

96:                                               ; preds = %88
  %97 = select i1 %94, ptr @.str.34, ptr @.str.35
  call void @Flash_GotoLabel(ptr noundef %95, ptr noundef nonnull %97, i32 noundef 1) #6, !dbg !1516
  %98 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1519
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 1204, !dbg !1520
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !1521
  %101 = add nsw i32 %100, 1, !dbg !1522
  store i32 %101, ptr addrspace(271) %99, align 4, !dbg !1523
  br label %124, !dbg !1524

102:                                              ; preds = %88
  %103 = select i1 %94, ptr @.str.36, ptr @.str.37
  call void @Flash_GotoLabel(ptr noundef %95, ptr noundef nonnull %103, i32 noundef 1) #6, !dbg !1525
  %104 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 19) #6, !dbg !1528
  %105 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1529
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 1216, !dbg !1531
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !1531
  %108 = icmp eq i32 %107, 0, !dbg !1532
  br i1 %108, label %111, label %109, !dbg !1533

109:                                              ; preds = %102
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 1172, !dbg !1534
  store i32 15, ptr addrspace(271) %110, align 4, !dbg !1536
  br label %124, !dbg !1537

111:                                              ; preds = %102
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 1908, !dbg !1538
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1538
  %114 = icmp eq i32 %113, 4, !dbg !1540
  br i1 %114, label %115, label %117, !dbg !1541

115:                                              ; preds = %111
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 1172, !dbg !1542
  store i32 11, ptr addrspace(271) %116, align 4, !dbg !1544
  br label %124, !dbg !1545

117:                                              ; preds = %111
  %118 = call i32 @Rand_Range(i32 noundef 2) #6, !dbg !1546
  %119 = icmp eq i32 %118, 0, !dbg !1548
  %120 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1549
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 1172, !dbg !1549
  br i1 %119, label %123, label %122, !dbg !1550

122:                                              ; preds = %117
  store i32 12, ptr addrspace(271) %121, align 4, !dbg !1551
  br label %124, !dbg !1553

123:                                              ; preds = %117
  store i32 13, ptr addrspace(271) %121, align 4, !dbg !1554
  br label %124

124:                                              ; preds = %109, %122, %123, %115, %96
  %125 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1556
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 1220, !dbg !1557
  store i8 0, ptr addrspace(271) %126, align 4, !dbg !1558
  br label %127, !dbg !1559

127:                                              ; preds = %79, %124, %84, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !1560
  ret void, !dbg !1561
}

; Function Attrs: noimplicitfloat
declare !dbg !1562 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1563 dso_local void @UbScore_SetPage(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1566 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1569 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1572 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1575 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbResult_UpdateTalk() local_unnamed_addr #2 !dbg !1578 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1579
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1581
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1581
  %4 = and i32 %3, 256, !dbg !1582
  %5 = icmp eq i32 %4, 0, !dbg !1583
  br i1 %5, label %6, label %88, !dbg !1584

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1585
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1180, !dbg !1587
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1587
  %10 = icmp eq i32 %9, 0, !dbg !1588
  br i1 %10, label %11, label %37, !dbg !1589

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1172, !dbg !1590
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1590
  %14 = icmp eq i32 %13, 0, !dbg !1593
  br i1 %14, label %88, label %15, !dbg !1594

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1184, !dbg !1595
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1595
  %18 = icmp eq i32 %17, -1, !dbg !1597
  br i1 %18, label %39, label %19, !dbg !1598

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !1599
  %21 = icmp eq i32 %20, 5, !dbg !1600
  %22 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1601
  br i1 %21, label %39, label %23, !dbg !1602

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1172, !dbg !1603
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1603
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1176, !dbg !1604
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1604
  %28 = icmp eq i32 %25, %27, !dbg !1605
  br i1 %28, label %29, label %39, !dbg !1606

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1607
  %31 = and i32 %30, 512, !dbg !1610
  %32 = icmp eq i32 %31, 0, !dbg !1611
  br i1 %32, label %88, label %33, !dbg !1612

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1613
  %35 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1615
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1180, !dbg !1616
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !1617
  br label %88, !dbg !1618

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1619
  %38 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1601
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !1601
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1172, !dbg !1621
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1622
  switch i32 %42, label %68 [
    i32 1, label %43
    i32 6, label %49
    i32 2, label %55
    i32 7, label %55
    i32 11, label %58
    i32 12, label %60
    i32 13, label %62
    i32 14, label %64
    i32 15, label %66
  ], !dbg !1623

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1184, !dbg !1624
  store i32 56, ptr addrspace(271) %44, align 4, !dbg !1626
  %45 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1627
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1172, !dbg !1628
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1629
  %48 = add nsw i32 %47, 1, !dbg !1630
  store i32 %48, ptr addrspace(271) %46, align 4, !dbg !1631
  br label %68, !dbg !1632

49:                                               ; preds = %39
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1184, !dbg !1633
  store i32 57, ptr addrspace(271) %50, align 4, !dbg !1634
  %51 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1635
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 1172, !dbg !1636
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1637
  %54 = add nsw i32 %53, 1, !dbg !1638
  store i32 %54, ptr addrspace(271) %52, align 4, !dbg !1639
  br label %68, !dbg !1640

55:                                               ; preds = %39, %39
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !1641
  %56 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1642
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1184, !dbg !1643
  store i32 -1, ptr addrspace(271) %57, align 4, !dbg !1644
  br label %68, !dbg !1645

58:                                               ; preds = %39
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1184, !dbg !1646
  store i32 58, ptr addrspace(271) %59, align 4, !dbg !1647
  br label %68, !dbg !1648

60:                                               ; preds = %39
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1184, !dbg !1649
  store i32 59, ptr addrspace(271) %61, align 4, !dbg !1650
  br label %68, !dbg !1651

62:                                               ; preds = %39
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1184, !dbg !1652
  store i32 60, ptr addrspace(271) %63, align 4, !dbg !1653
  br label %68, !dbg !1654

64:                                               ; preds = %39
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1184, !dbg !1655
  store i32 61, ptr addrspace(271) %65, align 4, !dbg !1656
  br label %68, !dbg !1657

66:                                               ; preds = %39
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1184, !dbg !1658
  store i32 81, ptr addrspace(271) %67, align 4, !dbg !1659
  br label %68, !dbg !1660

68:                                               ; preds = %39, %66, %64, %62, %60, %58, %55, %49, %43
  %69 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1661
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1172, !dbg !1663
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !1663
  %72 = icmp sgt i32 %71, 10, !dbg !1664
  br i1 %72, label %73, label %75, !dbg !1665

73:                                               ; preds = %68
  store i32 0, ptr addrspace(271) %70, align 4, !dbg !1666
  %74 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1668
  br label %75, !dbg !1670

75:                                               ; preds = %73, %68
  %76 = phi ptr addrspace(271) [ %74, %73 ], [ %69, %68 ], !dbg !1668
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 1184, !dbg !1671
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !1671
  %79 = icmp eq i32 %78, -1, !dbg !1672
  br i1 %79, label %88, label %80, !dbg !1673

80:                                               ; preds = %75
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 16, !dbg !1674
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !1674
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !1676
  tail call void @Voice_PlayWithSubtitle(ptr noundef %83, i32 noundef 34661, i32 noundef %78) #6, !dbg !1677
  %84 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1678
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1172, !dbg !1679
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1680
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1176, !dbg !1681
  store i32 %86, ptr addrspace(271) %87, align 4, !dbg !1682
  br label %88, !dbg !1683

88:                                               ; preds = %29, %33, %11, %0, %80, %75
  ret void, !dbg !1684
}

; Function Attrs: noimplicitfloat
declare !dbg !1685 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1686 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbResult_Input(ptr readnone captures(none) %0) local_unnamed_addr #2 !dbg !1689 {
    #dbg_value(ptr poison, !1693, !DIExpression(), !1700)
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1701
  %3 = and i32 %2, 8, !dbg !1702
    #dbg_value(i32 %3, !1694, !DIExpression(), !1700)
  %4 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1703
  %5 = and i32 %4, 512, !dbg !1704
    #dbg_value(i32 %5, !1695, !DIExpression(), !1700)
  %6 = and i32 %2, 4, !dbg !1705
    #dbg_value(i32 %6, !1696, !DIExpression(), !1700)
  %7 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1706
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1168, !dbg !1708
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1708
  %10 = icmp eq i32 %9, 0, !dbg !1709
  br i1 %10, label %11, label %39, !dbg !1710

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1920, !dbg !1711
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1711
  %14 = icmp eq i32 %13, 0, !dbg !1712
  br i1 %14, label %39, label %15, !dbg !1713

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1208, !dbg !1714
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1714
  %18 = icmp eq i32 %17, 2, !dbg !1717
  br i1 %18, label %19, label %29, !dbg !1718

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1104, !dbg !1719
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1721
  %22 = or i32 %21, 1, !dbg !1722
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !1723
  %23 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1724
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1104, !dbg !1725
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1726
  %26 = or i32 %25, 2, !dbg !1727
  store i32 %26, ptr addrspace(271) %24, align 4, !dbg !1728
  %27 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1729
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1156, !dbg !1730
  store i32 15, ptr addrspace(271) %28, align 4, !dbg !1731
  br label %32, !dbg !1732

29:                                               ; preds = %15
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 868, !dbg !1733
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1735
  tail call void @Flash_GotoLabel(ptr noundef %31, ptr noundef nonnull @.str.38, i32 noundef 1) #6, !dbg !1736
  br label %32

32:                                               ; preds = %29, %19
  %33 = phi i32 [ 1, %29 ], [ 5, %19 ]
  %34 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1737
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 1168, !dbg !1737
  store i32 %33, ptr addrspace(271) %35, align 4, !dbg !1737
  %36 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1738
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1920, !dbg !1739
  store i32 0, ptr addrspace(271) %37, align 4, !dbg !1740
  %38 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1741
  br label %39, !dbg !1743

39:                                               ; preds = %32, %11, %1
  %40 = phi ptr addrspace(271) [ %38, %32 ], [ %7, %11 ], [ %7, %1 ], !dbg !1741
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 876, !dbg !1744
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1744
  %43 = and i32 %42, 2, !dbg !1745
  %44 = icmp eq i32 %43, 0, !dbg !1746
  br i1 %44, label %420, label %45, !dbg !1747

45:                                               ; preds = %39
  %46 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1748
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !1750
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1750
  %49 = and i32 %48, 256, !dbg !1751
  %50 = icmp eq i32 %49, 0, !dbg !1752
  br i1 %50, label %51, label %420, !dbg !1753

51:                                               ; preds = %45
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1104, !dbg !1754
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1754
  %54 = and i32 %53, 4, !dbg !1756
  %55 = icmp eq i32 %54, 0, !dbg !1757
  br i1 %55, label %56, label %59, !dbg !1758

56:                                               ; preds = %51
  %57 = or disjoint i32 %53, 4, !dbg !1759
  store i32 %57, ptr addrspace(271) %52, align 4, !dbg !1761
  %58 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1762
  br label %59, !dbg !1763

59:                                               ; preds = %56, %51
  %60 = phi ptr addrspace(271) [ %58, %56 ], [ %40, %51 ], !dbg !1762
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1168, !dbg !1764
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1765
  switch i32 %62, label %420 [
    i32 1, label %63
    i32 2, label %207
    i32 3, label %256
    i32 4, label %402
  ], !dbg !1766

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1912, !dbg !1767
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1767
  %66 = icmp eq i32 %65, 0, !dbg !1770
  br i1 %66, label %112, label %67, !dbg !1771

67:                                               ; preds = %63
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1204, !dbg !1772
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1772
  %70 = icmp ne i32 %69, 0, !dbg !1774
  %71 = zext i1 %70 to i32, !dbg !1775
    #dbg_value(i32 %71, !1698, !DIExpression(), !1700)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1232, !dbg !1776
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1778
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1916, !dbg !1779
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1779
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1884, !dbg !1780
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1780
  %78 = select i1 %70, i32 %77, i32 0, !dbg !1781
  %79 = sub nsw i32 %75, %78, !dbg !1782
  %80 = tail call i32 @UbScore_CountLine(ptr noundef %73, i32 noundef %71, i32 noundef %79, i32 noundef 15) #6, !dbg !1783
  %81 = icmp eq i32 %80, 0, !dbg !1784
  %82 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1785
  br i1 %81, label %112, label %83, !dbg !1787

83:                                               ; preds = %67
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 1916, !dbg !1788
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1790
  %86 = add nsw i32 %85, 1, !dbg !1791
  store i32 %86, ptr addrspace(271) %84, align 4, !dbg !1792
  %87 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1793
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 1916, !dbg !1793
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !1793
  br i1 %70, label %90, label %96, !dbg !1795

90:                                               ; preds = %83
  %91 = srem i32 %89, 3, !dbg !1796
  %92 = icmp eq i32 %91, 0, !dbg !1797
  br i1 %92, label %107, label %93, !dbg !1798

93:                                               ; preds = %90
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 1884
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1799
  br label %101, !dbg !1798

96:                                               ; preds = %83
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 1884, !dbg !1800
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1800
  %99 = srem i32 %89, %98, !dbg !1801
  %100 = icmp eq i32 %99, 0, !dbg !1802
  br i1 %100, label %107, label %101, !dbg !1803

101:                                              ; preds = %93, %96
  %102 = phi i32 [ %95, %93 ], [ %98, %96 ], !dbg !1799
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 1888, !dbg !1804
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !1804
  %105 = add nsw i32 %102, %104, !dbg !1805
  %106 = icmp eq i32 %89, %105, !dbg !1806
  br i1 %106, label %107, label %112, !dbg !1807

107:                                              ; preds = %101, %96, %90
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 1912, !dbg !1808
  store i32 0, ptr addrspace(271) %108, align 4, !dbg !1810
  %109 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1811
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 1220, !dbg !1812
  store i8 1, ptr addrspace(271) %110, align 4, !dbg !1813
  %111 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1785
  br label %112, !dbg !1814

112:                                              ; preds = %67, %107, %101, %63
  %113 = phi ptr addrspace(271) [ %82, %67 ], [ %111, %107 ], [ %87, %101 ], [ %60, %63 ], !dbg !1785
  %114 = icmp eq i32 %5, 0, !dbg !1815
  br i1 %114, label %168, label %115, !dbg !1817

115:                                              ; preds = %112
    #dbg_value(i32 0, !1697, !DIExpression(), !1700)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1888, !dbg !1818
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1818
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1884, !dbg !1821
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1821
  %120 = add nsw i32 %119, %117, !dbg !1822
  %121 = icmp sgt i32 %120, 0, !dbg !1823
  br i1 %121, label %122, label %144, !dbg !1824

122:                                              ; preds = %115, %135
  %123 = phi i32 [ %141, %135 ], [ %119, %115 ]
  %124 = phi i32 [ %136, %135 ], [ 0, %115 ]
    #dbg_value(i32 %124, !1697, !DIExpression(), !1700)
    #dbg_value(i32 0, !1698, !DIExpression(), !1700)
    #dbg_value(i32 0, !1699, !DIExpression(), !1700)
  %125 = icmp sge i32 %124, %123, !dbg !1825
  %126 = select i1 %125, i32 %123, i32 0, !dbg !1828
  %127 = sub nsw i32 %124, %126, !dbg !1828
  %128 = zext i1 %125 to i32, !dbg !1828
    #dbg_value(i32 %128, !1699, !DIExpression(), !1700)
    #dbg_value(i32 %127, !1698, !DIExpression(), !1700)
  br label %129, !dbg !1829

129:                                              ; preds = %129, %122
  %130 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1830
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1232, !dbg !1831
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !1832
  %133 = tail call i32 @UbScore_CountLine(ptr noundef %132, i32 noundef %128, i32 noundef %127, i32 noundef 9999) #6, !dbg !1833
  %134 = icmp eq i32 %133, 0, !dbg !1834
  br i1 %134, label %129, label %135, !dbg !1835

135:                                              ; preds = %129
  %136 = add nuw nsw i32 %124, 1, !dbg !1836
    #dbg_value(i32 %136, !1697, !DIExpression(), !1700)
  %137 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1837
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 1888, !dbg !1818
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !1818
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 1884, !dbg !1821
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1821
  %142 = add nsw i32 %141, %139, !dbg !1822
  %143 = icmp slt i32 %136, %142, !dbg !1838
  br i1 %143, label %122, label %144, !dbg !1839, !llvm.loop !1840

144:                                              ; preds = %135, %115
  %145 = phi ptr addrspace(271) [ %113, %115 ], [ %137, %135 ], !dbg !1837
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 1220, !dbg !1843
  store i8 1, ptr addrspace(271) %146, align 4, !dbg !1844
  %147 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1845
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 1200, !dbg !1846
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1847
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 1204, !dbg !1848
  store i32 %149, ptr addrspace(271) %150, align 4, !dbg !1849
  %151 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1850
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1888, !dbg !1851
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1851
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1884, !dbg !1852
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !1852
  %156 = add nsw i32 %155, %153, !dbg !1853
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1916, !dbg !1854
  store i32 %156, ptr addrspace(271) %157, align 4, !dbg !1855
  %158 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1856
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 1200, !dbg !1857
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !1858
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 1204, !dbg !1859
  store i32 %160, ptr addrspace(271) %161, align 4, !dbg !1860
  %162 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1861
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 1232, !dbg !1862
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !1863
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 1204, !dbg !1864
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !1864
  tail call void @UbScore_SetPage(ptr noundef %164, i32 noundef %166) #6, !dbg !1865
  %167 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1785
  br label %168, !dbg !1866

168:                                              ; preds = %144, %112
  %169 = phi ptr addrspace(271) [ %167, %144 ], [ %113, %112 ], !dbg !1785
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 1220, !dbg !1867
  %171 = load i8, ptr addrspace(271) %170, align 4, !dbg !1867
  %172 = icmp eq i8 %171, 0, !dbg !1868
  br i1 %172, label %195, label %173, !dbg !1869

173:                                              ; preds = %168
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 1204, !dbg !1870
  %175 = load i32, ptr addrspace(271) %174, align 4, !dbg !1870
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 1200, !dbg !1873
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !1873
  %178 = icmp slt i32 %175, %177, !dbg !1874
  %179 = icmp eq i32 %175, 0, !dbg !1875
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 868, !dbg !1875
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !1875
  br i1 %178, label %182, label %188, !dbg !1876

182:                                              ; preds = %173
  %183 = select i1 %179, ptr @.str.34, ptr @.str.35
  tail call void @Flash_GotoLabel(ptr noundef %181, ptr noundef nonnull %183, i32 noundef 1) #6, !dbg !1877
  %184 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1880
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 1204, !dbg !1881
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !1882
  %187 = add nsw i32 %186, 1, !dbg !1883
  store i32 %187, ptr addrspace(271) %185, align 4, !dbg !1884
  br label %191, !dbg !1885

188:                                              ; preds = %173
  br i1 %179, label %189, label %190, !dbg !1886

189:                                              ; preds = %188
  tail call void @Flash_GotoLabel(ptr noundef %181, ptr noundef nonnull @.str.36, i32 noundef 1) #6, !dbg !1889
  br label %191, !dbg !1891

190:                                              ; preds = %188
  tail call void @Flash_GotoLabel(ptr noundef %181, ptr noundef nonnull @.str.37, i32 noundef 1) #6, !dbg !1892
  br label %191

191:                                              ; preds = %189, %190, %182
  %192 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1894
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 1220, !dbg !1895
  store i8 0, ptr addrspace(271) %193, align 4, !dbg !1896
  %194 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1897
  br label %195, !dbg !1899

195:                                              ; preds = %191, %168
  %196 = phi ptr addrspace(271) [ %194, %191 ], [ %169, %168 ], !dbg !1897
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1916, !dbg !1900
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !1900
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1888, !dbg !1901
  %200 = load i32, ptr addrspace(271) %199, align 4, !dbg !1901
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1884, !dbg !1902
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1902
  %203 = add nsw i32 %202, %200, !dbg !1903
  %204 = icmp eq i32 %198, %203, !dbg !1904
  br i1 %204, label %205, label %420, !dbg !1905

205:                                              ; preds = %195
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1168, !dbg !1906
  store i32 2, ptr addrspace(271) %206, align 4, !dbg !1908
  br label %420, !dbg !1909

207:                                              ; preds = %59
  %208 = icmp eq i32 %3, 0, !dbg !1910
  br i1 %208, label %223, label %209, !dbg !1912

209:                                              ; preds = %207
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1204, !dbg !1913
  %211 = load i32, ptr addrspace(271) %210, align 4, !dbg !1913
  %212 = icmp sgt i32 %211, 0, !dbg !1916
  br i1 %212, label %213, label %420, !dbg !1917

213:                                              ; preds = %209
  %214 = add nsw i32 %211, -1, !dbg !1918
  store i32 %214, ptr addrspace(271) %210, align 4, !dbg !1920
  %215 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1921
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 1204, !dbg !1923
  %217 = load i32, ptr addrspace(271) %216, align 4, !dbg !1923
  %218 = icmp eq i32 %217, 0, !dbg !1924
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 868, !dbg !1925
  %220 = addrspacecast ptr addrspace(271) %219 to ptr, !dbg !1925
  %221 = select i1 %218, ptr @.str.40, ptr @.str.39
  tail call void @Flash_GotoLabel(ptr noundef %220, ptr noundef nonnull %221, i32 noundef 1) #6, !dbg !1925
  %222 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1926
  br label %420, !dbg !1927

223:                                              ; preds = %207
  %224 = icmp eq i32 %6, 0, !dbg !1928
  br i1 %224, label %241, label %225, !dbg !1930

225:                                              ; preds = %223
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1204, !dbg !1931
  %227 = load i32, ptr addrspace(271) %226, align 4, !dbg !1931
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1200, !dbg !1934
  %229 = load i32, ptr addrspace(271) %228, align 4, !dbg !1934
  %230 = icmp slt i32 %227, %229, !dbg !1935
  br i1 %230, label %231, label %420, !dbg !1936

231:                                              ; preds = %225
  %232 = add nsw i32 %227, 1, !dbg !1937
  store i32 %232, ptr addrspace(271) %226, align 4, !dbg !1939
  %233 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1940
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 1204, !dbg !1942
  %235 = load i32, ptr addrspace(271) %234, align 4, !dbg !1942
  %236 = icmp eq i32 %235, 0, !dbg !1943
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 868, !dbg !1944
  %238 = addrspacecast ptr addrspace(271) %237 to ptr, !dbg !1944
  %239 = select i1 %236, ptr @.str.41, ptr @.str.39
  tail call void @Flash_GotoLabel(ptr noundef %238, ptr noundef nonnull %239, i32 noundef 1) #6, !dbg !1944
  %240 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1945
  br label %420, !dbg !1946

241:                                              ; preds = %223
  %242 = icmp eq i32 %5, 0, !dbg !1947
  br i1 %242, label %420, label %243, !dbg !1949

243:                                              ; preds = %241
  store i32 3, ptr addrspace(271) %61, align 4, !dbg !1950
  %244 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1952
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 1916, !dbg !1953
  store i32 0, ptr addrspace(271) %245, align 4, !dbg !1954
  %246 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1955
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 1156, !dbg !1956
  store i32 60, ptr addrspace(271) %247, align 4, !dbg !1957
  %248 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1958
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 1204, !dbg !1960
  %250 = load i32, ptr addrspace(271) %249, align 4, !dbg !1960
  %251 = icmp eq i32 %250, 0, !dbg !1961
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 868, !dbg !1962
  %253 = addrspacecast ptr addrspace(271) %252 to ptr, !dbg !1962
  %254 = select i1 %251, ptr @.str.42, ptr @.str.43
  tail call void @Flash_GotoLabel(ptr noundef %253, ptr noundef nonnull %254, i32 noundef 1) #6, !dbg !1962
  %255 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1963
  br label %420, !dbg !1964

256:                                              ; preds = %59
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1916, !dbg !1965
  %258 = load i32, ptr addrspace(271) %257, align 4, !dbg !1966
  switch i32 %258, label %347 [
    i32 0, label %259
    i32 1, label %273
    i32 2, label %292
    i32 3, label %300
    i32 4, label %322
  ], !dbg !1967

259:                                              ; preds = %256
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1156, !dbg !1968
  %261 = load i32, ptr addrspace(271) %260, align 4, !dbg !1968
  %262 = icmp eq i32 %261, 0, !dbg !1971
  br i1 %262, label %263, label %347, !dbg !1972

263:                                              ; preds = %259
  store i32 1, ptr addrspace(271) %257, align 4, !dbg !1973
  %264 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1975
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 868, !dbg !1976
  %266 = addrspacecast ptr addrspace(271) %265 to ptr, !dbg !1977
  tail call void @UbScore_PlateGoto(ptr noundef %266, i32 noundef 0, i32 noundef 1) #6, !dbg !1978
  %267 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1979
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 1232, !dbg !1980
  %269 = load i32, ptr addrspace(271) %268, align 4, !dbg !1981
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 1236, !dbg !1982
  store i32 %269, ptr addrspace(271) %270, align 4, !dbg !1983
  %271 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1984
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 1172, !dbg !1985
  store i32 14, ptr addrspace(271) %272, align 4, !dbg !1986
  br label %347, !dbg !1987

273:                                              ; preds = %256
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1232, !dbg !1988
  %275 = addrspacecast ptr addrspace(271) %274 to ptr, !dbg !1990
  %276 = tail call i32 @UbScore_ConvertStep(ptr noundef %275, i32 noundef 64) #6, !dbg !1991
  %277 = icmp eq i32 %276, 0, !dbg !1992
  br i1 %277, label %347, label %278, !dbg !1993

278:                                              ; preds = %273
  %279 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !1994
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 1916, !dbg !1996
  %281 = load i32, ptr addrspace(271) %280, align 4, !dbg !1997
  %282 = add nsw i32 %281, 1, !dbg !1998
  store i32 %282, ptr addrspace(271) %280, align 4, !dbg !1999
  %283 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2000
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 1156, !dbg !2001
  store i32 15, ptr addrspace(271) %284, align 4, !dbg !2002
  %285 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2003
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 868, !dbg !2004
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !2005
  tail call void @UbScore_PlateGoto(ptr noundef %287, i32 noundef 0, i32 noundef 0) #6, !dbg !2006
  %288 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2007
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 1236, !dbg !2008
  %290 = load i32, ptr addrspace(271) %289, align 4, !dbg !2009
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 1240, !dbg !2010
  store i32 %290, ptr addrspace(271) %291, align 4, !dbg !2011
  br label %347, !dbg !2012

292:                                              ; preds = %256
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1156, !dbg !2013
  %294 = load i32, ptr addrspace(271) %293, align 4, !dbg !2013
  %295 = icmp eq i32 %294, 0, !dbg !2015
  br i1 %295, label %296, label %347, !dbg !2016

296:                                              ; preds = %292
  store i32 3, ptr addrspace(271) %257, align 4, !dbg !2017
  %297 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2019
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 868, !dbg !2020
  %299 = addrspacecast ptr addrspace(271) %298 to ptr, !dbg !2021
  tail call void @UbScore_PlateGoto(ptr noundef %299, i32 noundef 1, i32 noundef 1) #6, !dbg !2022
  br label %347, !dbg !2023

300:                                              ; preds = %256
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1240, !dbg !2024
  %302 = addrspacecast ptr addrspace(271) %301 to ptr, !dbg !2026
  %303 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2027
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 12328, !dbg !2028
  %305 = addrspacecast ptr addrspace(271) %304 to ptr, !dbg !2029
  %306 = tail call i32 @UbScore_Transfer(ptr noundef %302, ptr noundef %305, i32 noundef 64, float noundef 1.000000e+00) #6, !dbg !2030
  %307 = icmp eq i32 %306, 0, !dbg !2031
  br i1 %307, label %316, label %308, !dbg !2032

308:                                              ; preds = %300
  %309 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2033
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 1916, !dbg !2035
  %311 = load i32, ptr addrspace(271) %310, align 4, !dbg !2036
  %312 = add nsw i32 %311, 1, !dbg !2037
  store i32 %312, ptr addrspace(271) %310, align 4, !dbg !2038
  %313 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2039
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 868, !dbg !2040
  %315 = addrspacecast ptr addrspace(271) %314 to ptr, !dbg !2041
  tail call void @UbScore_PlateGoto(ptr noundef %315, i32 noundef 1, i32 noundef 0) #6, !dbg !2042
  br label %316, !dbg !2043

316:                                              ; preds = %308, %300
  %317 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2044
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 12328, !dbg !2046
  %319 = load i32, ptr addrspace(271) %318, align 4, !dbg !2046
  %320 = icmp sgt i32 %319, 999999999, !dbg !2047
  br i1 %320, label %321, label %347, !dbg !2048

321:                                              ; preds = %316
  store i32 999999999, ptr addrspace(271) %318, align 4, !dbg !2049
  br label %347, !dbg !2051

322:                                              ; preds = %256
  %323 = icmp eq i32 %5, 0, !dbg !2052
  br i1 %323, label %347, label %324, !dbg !2054

324:                                              ; preds = %322
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 868, !dbg !2055
  %326 = addrspacecast ptr addrspace(271) %325 to ptr, !dbg !2057
  tail call void @Flash_GotoLabel(ptr noundef %326, ptr noundef nonnull @.str.44, i32 noundef 1) #6, !dbg !2058
  %327 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2059
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 1216, !dbg !2061
  %329 = load i32, ptr addrspace(271) %328, align 4, !dbg !2061
  %330 = icmp eq i32 %329, 0, !dbg !2062
  br i1 %330, label %331, label %342, !dbg !2063

331:                                              ; preds = %324
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 1104, !dbg !2064
  %333 = load i32, ptr addrspace(271) %332, align 4, !dbg !2066
  %334 = or i32 %333, 1, !dbg !2067
  store i32 %334, ptr addrspace(271) %332, align 4, !dbg !2068
  %335 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2069
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 1104, !dbg !2070
  %337 = load i32, ptr addrspace(271) %336, align 4, !dbg !2071
  %338 = or i32 %337, 2, !dbg !2072
  store i32 %338, ptr addrspace(271) %336, align 4, !dbg !2073
  %339 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2074
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 1156, !dbg !2075
  store i32 15, ptr addrspace(271) %340, align 4, !dbg !2076
  %341 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2077
  br label %342

342:                                              ; preds = %324, %331
  %343 = phi ptr addrspace(271) [ %341, %331 ], [ %327, %324 ]
  %344 = phi i32 [ 5, %331 ], [ 4, %324 ]
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 1168, !dbg !2078
  store i32 %344, ptr addrspace(271) %345, align 4, !dbg !2078
  %346 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !2079
  br label %347, !dbg !2080

347:                                              ; preds = %322, %342, %316, %321, %292, %296, %273, %278, %259, %263, %256
  %348 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2081
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %348, i32 1916, !dbg !2083
  %350 = load i32, ptr addrspace(271) %349, align 4, !dbg !2083
  %351 = icmp sgt i32 %350, 0, !dbg !2084
  br i1 %351, label %352, label %420, !dbg !2085

352:                                              ; preds = %347
  %353 = icmp samesign ult i32 %350, 4, !dbg !2086
  %354 = icmp ne i32 %5, 0
  %355 = select i1 %353, i1 %354, i1 false, !dbg !2087
  br i1 %355, label %356, label %420, !dbg !2087

356:                                              ; preds = %352
  %357 = icmp eq i32 %350, 1, !dbg !2088
  br i1 %357, label %358, label %378, !dbg !2093

358:                                              ; preds = %356, %358
  %359 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2094
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 1232, !dbg !2096
  %361 = addrspacecast ptr addrspace(271) %360 to ptr, !dbg !2097
  %362 = tail call i32 @UbScore_ConvertStep(ptr noundef %361, i32 noundef 999999999) #6, !dbg !2098
  %363 = icmp eq i32 %362, 0, !dbg !2099
  br i1 %363, label %358, label %364, !dbg !2100

364:                                              ; preds = %358
  %365 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2101
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 1236, !dbg !2102
  %367 = load i32, ptr addrspace(271) %366, align 4, !dbg !2103
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 1240, !dbg !2104
  store i32 %367, ptr addrspace(271) %368, align 4, !dbg !2105
  br label %369, !dbg !2106

369:                                              ; preds = %369, %364
  %370 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2107
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 1240, !dbg !2108
  %372 = addrspacecast ptr addrspace(271) %371 to ptr, !dbg !2109
  %373 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2110
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 12328, !dbg !2111
  %375 = addrspacecast ptr addrspace(271) %374 to ptr, !dbg !2112
  %376 = tail call i32 @UbScore_Transfer(ptr noundef %372, ptr noundef %375, i32 noundef 999999999, float noundef 1.000000e+00) #6, !dbg !2113
  %377 = icmp eq i32 %376, 0, !dbg !2114
  br i1 %377, label %369, label %387, !dbg !2115

378:                                              ; preds = %356, %378
  %379 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2116
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %379, i32 1240, !dbg !2119
  %381 = addrspacecast ptr addrspace(271) %380 to ptr, !dbg !2120
  %382 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2121
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %382, i32 12328, !dbg !2122
  %384 = addrspacecast ptr addrspace(271) %383 to ptr, !dbg !2123
  %385 = tail call i32 @UbScore_Transfer(ptr noundef %381, ptr noundef %384, i32 noundef 999999999, float noundef 1.000000e+00) #6, !dbg !2124
  %386 = icmp eq i32 %385, 0, !dbg !2125
  br i1 %386, label %378, label %387, !dbg !2126

387:                                              ; preds = %378, %369
  %388 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2127
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %388, i32 12328, !dbg !2129
  %390 = load i32, ptr addrspace(271) %389, align 4, !dbg !2129
  %391 = icmp sgt i32 %390, 999999999, !dbg !2130
  br i1 %391, label %392, label %393, !dbg !2131

392:                                              ; preds = %387
  store i32 999999999, ptr addrspace(271) %389, align 4, !dbg !2132
  br label %393, !dbg !2134

393:                                              ; preds = %392, %387
  %394 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2135
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 868, !dbg !2136
  %396 = addrspacecast ptr addrspace(271) %395 to ptr, !dbg !2137
  tail call void @UbScore_PlateGoto(ptr noundef %396, i32 noundef 0, i32 noundef 0) #6, !dbg !2138
  %397 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2139
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %397, i32 868, !dbg !2140
  %399 = addrspacecast ptr addrspace(271) %398 to ptr, !dbg !2141
  tail call void @UbScore_PlateGoto(ptr noundef %399, i32 noundef 1, i32 noundef 0) #6, !dbg !2142
  %400 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2143
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %400, i32 1916, !dbg !2144
  store i32 4, ptr addrspace(271) %401, align 4, !dbg !2145
  br label %420, !dbg !2146

402:                                              ; preds = %59
  %403 = icmp eq i32 %5, 0, !dbg !2147
  br i1 %403, label %420, label %404, !dbg !2149

404:                                              ; preds = %402
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 868, !dbg !2150
  %406 = addrspacecast ptr addrspace(271) %405 to ptr, !dbg !2152
  tail call void @Flash_GotoLabel(ptr noundef %406, ptr noundef nonnull @.str.45, i32 noundef 1) #6, !dbg !2153
  %407 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2154
  %408 = getelementptr inbounds nuw i8, ptr addrspace(271) %407, i32 1104, !dbg !2155
  %409 = load i32, ptr addrspace(271) %408, align 4, !dbg !2156
  %410 = or i32 %409, 1, !dbg !2157
  store i32 %410, ptr addrspace(271) %408, align 4, !dbg !2158
  %411 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2159
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %411, i32 1104, !dbg !2160
  %413 = load i32, ptr addrspace(271) %412, align 4, !dbg !2161
  %414 = or i32 %413, 2, !dbg !2162
  store i32 %414, ptr addrspace(271) %412, align 4, !dbg !2163
  %415 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2164
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %415, i32 1156, !dbg !2165
  store i32 15, ptr addrspace(271) %416, align 4, !dbg !2166
  %417 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2167
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %417, i32 1168, !dbg !2168
  store i32 5, ptr addrspace(271) %418, align 4, !dbg !2169
  %419 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !2170
  br label %420, !dbg !2171

420:                                              ; preds = %59, %205, %195, %231, %225, %243, %241, %209, %213, %393, %352, %347, %404, %402, %45, %39
  ret void, !dbg !2172
}

; Function Attrs: noimplicitfloat
declare !dbg !2173 dso_local i32 @UbScore_CountLine(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2176 dso_local void @UbScore_PlateGoto(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2179 dso_local i32 @UbScore_ConvertStep(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2182 dso_local i32 @UbScore_Transfer(ptr noundef, ptr noundef, i32 noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @UbResult_Run(i32 noundef %0) local_unnamed_addr #2 !dbg !2187 {
  %2 = alloca %struct.UltimateResultView, align 4, !DIAssignID !2191
    #dbg_assign(i1 poison, !2190, !DIExpression(), !2192, ptr poison, !DIExpression(), !2193)
    #dbg_value(i32 %0, !2189, !DIExpression(), !2193)
    #dbg_assign(i32 1, !2190, !DIExpression(), !2194, ptr poison, !DIExpression(), !2193)
  tail call void @UbResult_Init(i32 noundef %0) #7, !dbg !2195
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !2196
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 52
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 56
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 60
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 64
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 264
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 376
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 152
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 472
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 156
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 568
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 160
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 136
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 72
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 68
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 104
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 140
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 156
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 144
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 160
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 148
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 164
  br label %35, !dbg !2197

35:                                               ; preds = %372, %1
  call void @Gfx_BeginFrame() #6, !dbg !2198
  call void @Pad_Update() #6, !dbg !2200
  call void @Snd_Update() #6, !dbg !2201
  call void @ColorFade_Update() #6, !dbg !2202
  call void @UbResult_Update() #7, !dbg !2203
  call void @UbResult_UpdateTalk() #7, !dbg !2204
  call void @UbResult_Draw() #7, !dbg !2205
  call void @ColorFade_Draw() #6, !dbg !2206
    #dbg_assign(i1 poison, !245, !DIExpression(), !2191, ptr %2, !DIExpression(), !2207)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !2209
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(656) %3, i8 0, i64 656, i1 false), !dbg !2210, !DIAssignID !2211
    #dbg_assign(i8 0, !245, !DIExpression(), !2211, ptr %2, !DIExpression(), !2207)
    #dbg_assign(i8 0, !245, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2212, ptr poison, !DIExpression(), !2207)
  %36 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2213
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1168, !dbg !2214
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !2214
  %39 = sext i32 %38 to i64, !dbg !2215
  %40 = getelementptr inbounds i32, ptr @ultimate_publish_result.phases, i64 %39, !dbg !2215
  %41 = load i32, ptr %40, align 4, !dbg !2216
  store i32 %41, ptr %2, align 4, !dbg !2217, !DIAssignID !2218
    #dbg_assign(i32 %41, !245, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2218, ptr %2, !DIExpression(), !2207)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1208, !dbg !2219
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2220
  store i32 %43, ptr %4, align 4, !dbg !2221, !DIAssignID !2222
    #dbg_assign(i32 %43, !245, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2222, ptr %4, !DIExpression(), !2207)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1204, !dbg !2223
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2224
  store i32 %45, ptr %5, align 4, !dbg !2225, !DIAssignID !2226
    #dbg_assign(i32 %45, !245, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2226, ptr %5, !DIExpression(), !2207)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1200, !dbg !2227
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !2228
  store i32 %47, ptr %6, align 4, !dbg !2229, !DIAssignID !2230
    #dbg_assign(i32 %47, !245, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2230, ptr %6, !DIExpression(), !2207)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1908, !dbg !2231
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !2232
  store i32 %49, ptr %7, align 4, !dbg !2233, !DIAssignID !2234
    #dbg_assign(i32 %49, !245, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2234, ptr %7, !DIExpression(), !2207)
  switch i32 %41, label %57 [
    i32 0, label %58
    i32 1, label %50
  ], !dbg !2235

50:                                               ; preds = %35
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1220, !dbg !2236
  %52 = load i8, ptr addrspace(271) %51, align 4, !dbg !2236
  %53 = icmp eq i8 %52, 0, !dbg !2237
  br i1 %53, label %58, label %54, !dbg !2238

54:                                               ; preds = %50
  %55 = icmp sge i32 %45, %47, !dbg !2239
  %56 = zext i1 %55 to i32, !dbg !2240
  br label %58

57:                                               ; preds = %35
  br label %58, !dbg !2241

58:                                               ; preds = %57, %54, %50, %35
  %59 = phi i32 [ %41, %35 ], [ %56, %54 ], [ 0, %50 ], [ 1, %57 ], !dbg !2207
  store i32 %59, ptr %8, align 4, !dbg !2242, !DIAssignID !2243
    #dbg_assign(i32 %59, !245, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2243, ptr %8, !DIExpression(), !2207)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1212, !dbg !2244
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !2245
  store i32 %61, ptr %9, align 4, !dbg !2246, !DIAssignID !2247
    #dbg_assign(i32 %61, !245, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2247, ptr %9, !DIExpression(), !2207)
    #dbg_assign(i32 0, !245, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2248, ptr %2, !DIExpression(DW_OP_plus_uconst, 48), !2207)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1224, !dbg !2249
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !2249
  %64 = icmp eq i32 %63, 0, !dbg !2250
  %65 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2251
  br i1 %64, label %66, label %70, !dbg !2252

66:                                               ; preds = %58
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 1916, !dbg !2253
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !2253
  %69 = add nsw i32 %68, 1, !dbg !2254
  br label %70, !dbg !2255

70:                                               ; preds = %66, %58
  %71 = phi i32 [ %69, %66 ], [ 0, %58 ], !dbg !2256
  store i32 %71, ptr %10, align 4, !dbg !2257, !DIAssignID !2258
    #dbg_assign(i32 %71, !245, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2258, ptr %10, !DIExpression(), !2207)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1232, !dbg !2259
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !2260
  %74 = mul nsw i32 %73, 100, !dbg !2261
  store i32 %74, ptr %11, align 4, !dbg !2262, !DIAssignID !2263
    #dbg_assign(i32 %74, !245, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2263, ptr %11, !DIExpression(), !2207)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1240, !dbg !2264
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !2265
  store i32 %76, ptr %12, align 4, !dbg !2266, !DIAssignID !2267
    #dbg_assign(i32 %76, !245, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2267, ptr %12, !DIExpression(), !2207)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 12328, !dbg !2268
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !2269
  store i32 %78, ptr %13, align 4, !dbg !2270, !DIAssignID !2271
    #dbg_assign(i32 %78, !245, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2271, ptr %13, !DIExpression(), !2207)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1896, !dbg !2272
  %80 = load i16, ptr addrspace(271) %79, align 4, !dbg !2273
  %81 = sext i16 %80 to i32, !dbg !2274
  store i32 %81, ptr %14, align 4, !dbg !2275, !DIAssignID !2276
    #dbg_assign(i32 %81, !245, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2276, ptr %14, !DIExpression(), !2207)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1898, !dbg !2277
  %83 = load i16, ptr addrspace(271) %82, align 2, !dbg !2278
  %84 = sext i16 %83 to i32, !dbg !2279
  store i32 %84, ptr %15, align 4, !dbg !2280, !DIAssignID !2281
    #dbg_assign(i32 %84, !245, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2281, ptr %15, !DIExpression(), !2207)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1900, !dbg !2282
  %86 = load i16, ptr addrspace(271) %85, align 4, !dbg !2283
  %87 = sext i16 %86 to i32, !dbg !2284
  store i32 %87, ptr %16, align 4, !dbg !2285, !DIAssignID !2286
    #dbg_assign(i32 %87, !245, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2286, ptr %16, !DIExpression(), !2207)
  %88 = call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !2287
  %89 = icmp eq i32 %88, 5, !dbg !2289
  br i1 %89, label %95, label %90, !dbg !2290

90:                                               ; preds = %70
  %91 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2291
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 1184, !dbg !2292
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !2292
  %94 = add nsw i32 %93, 1, !dbg !2293
  store i32 %94, ptr %3, align 4, !dbg !2294, !DIAssignID !2295
    #dbg_assign(i32 %94, !245, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2295, ptr %3, !DIExpression(), !2207)
  br label %95, !dbg !2296

95:                                               ; preds = %90, %70
  %96 = icmp eq i32 %38, 4, !dbg !2297
  br i1 %96, label %97, label %129, !dbg !2298

97:                                               ; preds = %95
  %98 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2299
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 1224, !dbg !2300
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !2300
  %101 = icmp eq i32 %100, 0, !dbg !2299
  %102 = select i1 %101, i32 4, i32 5, !dbg !2299
  %103 = call i32 @UbScore_GetRewardItem(i32 noundef %102) #6, !dbg !2301
    #dbg_value(i32 %103, !284, !DIExpression(), !2302)
  %104 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2303
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 20, !dbg !2304
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !2305
    #dbg_value(ptr addrspace(271) %106, !288, !DIExpression(), !2302)
    #dbg_value(i64 112, !290, !DIExpression(), !2302)
    #dbg_value(ptr %17, !292, !DIExpression(), !2302)
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !2306
    #dbg_value(ptr %17, !2307, !DIExpression(), !2318)
    #dbg_value(i32 112, !2313, !DIExpression(), !2318)
    #dbg_value(ptr %107, !2314, !DIExpression(), !2318)
    #dbg_value(i32 %103, !2315, !DIExpression(), !2318)
    #dbg_value(ptr %107, !2316, !DIExpression(), !2318)
  %108 = icmp eq ptr %107, null, !dbg !2320
  %109 = icmp slt i32 %103, 0
  %110 = or i1 %109, %108, !dbg !2322
  br i1 %110, label %129, label %111, !dbg !2322

111:                                              ; preds = %97
  %112 = add nuw nsw i32 %103, 1, !dbg !2323
  %113 = getelementptr inbounds nuw i8, ptr %107, i64 4, !dbg !2324
  %114 = load i32, ptr %113, align 4, !dbg !2324
  %115 = lshr i32 %114, 2, !dbg !2325
  %116 = icmp samesign ult i32 %112, %115, !dbg !2326
  br i1 %116, label %117, label %129, !dbg !2327

117:                                              ; preds = %111
  %118 = zext nneg i32 %112 to i64, !dbg !2328
  %119 = getelementptr inbounds nuw i32, ptr %107, i64 %118, !dbg !2328
  %120 = load i32, ptr %119, align 4, !dbg !2328
  %121 = and i32 %120, -4, !dbg !2329
  %122 = zext i32 %121 to i64, !dbg !2330
  %123 = getelementptr inbounds nuw i8, ptr %107, i64 %122, !dbg !2331
    #dbg_value(ptr %123, !2317, !DIExpression(), !2318)
  %124 = load i16, ptr %123, align 2, !dbg !2332
  %125 = icmp eq i16 %124, -257, !dbg !2334
  br i1 %125, label %126, label %129, !dbg !2335

126:                                              ; preds = %117
  %127 = call i32 @PortA11y_Utf8(ptr noundef nonnull %17, i32 noundef 112, ptr noundef nonnull %123) #6, !dbg !2336
  %128 = load i32, ptr %5, align 4, !dbg !2337
  br label %129, !dbg !2336

129:                                              ; preds = %126, %117, %111, %97, %95
  %130 = phi i32 [ %128, %126 ], [ %45, %117 ], [ %45, %111 ], [ %45, %97 ], [ %45, %95 ], !dbg !2337
  %131 = icmp eq i32 %130, 0, !dbg !2338
  br i1 %131, label %139, label %132, !dbg !2339

132:                                              ; preds = %129
    #dbg_value(i64 0, !283, !DIExpression(), !2207)
  %133 = mul i32 %130, 3, !dbg !2340
  %134 = add i32 %133, -3, !dbg !2341
  %135 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2342
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 1888, !dbg !2343
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !2343
  %138 = icmp slt i32 %134, %137, !dbg !2344
  br i1 %138, label %171, label %295, !dbg !2345

139:                                              ; preds = %129
  %140 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2346
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1884, !dbg !2348
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !2349
  store i32 %142, ptr %20, align 4, !dbg !2350, !DIAssignID !2351
    #dbg_assign(i32 %142, !245, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2351, ptr %20, !DIExpression(), !2207)
    #dbg_value(i32 0, !283, !DIExpression(), !2207)
  %143 = icmp sgt i32 %142, 0, !dbg !2352
  br i1 %143, label %144, label %295, !dbg !2354

144:                                              ; preds = %139
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1248
    #dbg_value(i64 0, !283, !DIExpression(), !2207)
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !2355
  store i32 %146, ptr %25, align 4, !dbg !2357
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1256, !dbg !2358
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !2358
  %149 = mul nsw i32 %148, 100, !dbg !2359
  store i32 %149, ptr %19, align 4, !dbg !2360
    #dbg_value(i64 1, !283, !DIExpression(), !2207)
  %150 = icmp eq i32 %142, 1, !dbg !2361
  br i1 %150, label %295, label %151, !dbg !2362, !llvm.loop !2363

151:                                              ; preds = %144
    #dbg_value(i64 1, !283, !DIExpression(), !2207)
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1260, !dbg !2366
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !2367
  store i32 %153, ptr %29, align 4, !dbg !2368
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1268, !dbg !2358
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !2358
  %156 = mul nsw i32 %155, 100, !dbg !2369
  store i32 %156, ptr %30, align 4, !dbg !2370
    #dbg_value(i64 2, !283, !DIExpression(), !2207)
  %157 = icmp eq i32 %142, 2, !dbg !2371
  br i1 %157, label %295, label %158, !dbg !2372, !llvm.loop !2363

158:                                              ; preds = %151
    #dbg_value(i64 2, !283, !DIExpression(), !2207)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1272, !dbg !2366
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !2373
  store i32 %160, ptr %31, align 4, !dbg !2374
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1280, !dbg !2358
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !2358
  %163 = mul nsw i32 %162, 100, !dbg !2375
  store i32 %163, ptr %32, align 4, !dbg !2376
    #dbg_value(i64 3, !283, !DIExpression(), !2207)
  %164 = icmp eq i32 %142, 3, !dbg !2377
  br i1 %164, label %295, label %165, !dbg !2378, !llvm.loop !2363

165:                                              ; preds = %158
    #dbg_value(i64 3, !283, !DIExpression(), !2207)
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1284, !dbg !2366
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !2379
  store i32 %167, ptr %33, align 4, !dbg !2380
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 1292, !dbg !2358
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !2358
  %170 = mul nsw i32 %169, 100, !dbg !2381
  store i32 %170, ptr %34, align 4, !dbg !2382
    #dbg_value(i64 4, !283, !DIExpression(), !2207)
  br label %295, !dbg !2383

171:                                              ; preds = %132
    #dbg_value(i32 %134, !294, !DIExpression(), !2384)
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 12, !dbg !2385
  %173 = load ptr addrspace(271), ptr addrspace(271) %172, align 4, !dbg !2385
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !2386
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 1296, !dbg !2387
  %176 = getelementptr inbounds %struct.UoScoreRow, ptr addrspace(271) %175, i32 %134, !dbg !2388
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !2389
    #dbg_value(ptr %18, !2307, !DIExpression(), !2390)
    #dbg_value(i32 96, !2313, !DIExpression(), !2390)
    #dbg_value(ptr %174, !2314, !DIExpression(), !2390)
    #dbg_value(i32 %177, !2315, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2390)
    #dbg_value(ptr %174, !2316, !DIExpression(), !2390)
  %178 = icmp eq ptr %174, null, !dbg !2392
  %179 = icmp slt i32 %177, -32
  %180 = or i1 %178, %179, !dbg !2393
  br i1 %180, label %201, label %181, !dbg !2393

181:                                              ; preds = %171
    #dbg_value(i32 %177, !2315, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2390)
  %182 = add nsw i32 %177, 33, !dbg !2394
  %183 = getelementptr inbounds nuw i8, ptr %174, i64 4, !dbg !2395
  %184 = load i32, ptr %183, align 4, !dbg !2395
  %185 = lshr i32 %184, 2, !dbg !2396
  %186 = icmp samesign ult i32 %182, %185, !dbg !2397
  br i1 %186, label %187, label %201, !dbg !2398

187:                                              ; preds = %181
  %188 = zext nneg i32 %182 to i64, !dbg !2399
  %189 = getelementptr inbounds nuw i32, ptr %174, i64 %188, !dbg !2399
  %190 = load i32, ptr %189, align 4, !dbg !2399
  %191 = and i32 %190, -4, !dbg !2400
  %192 = zext i32 %191 to i64, !dbg !2401
  %193 = getelementptr inbounds nuw i8, ptr %174, i64 %192, !dbg !2402
    #dbg_value(ptr %193, !2317, !DIExpression(), !2390)
  %194 = load i16, ptr %193, align 2, !dbg !2403
  %195 = icmp eq i16 %194, -257, !dbg !2404
  br i1 %195, label %196, label %201, !dbg !2405

196:                                              ; preds = %187
  %197 = call i32 @PortA11y_Utf8(ptr noundef nonnull %18, i32 noundef 96, ptr noundef nonnull %193) #6, !dbg !2406
  %198 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2407
  %199 = load i32, ptr %5, align 4, !dbg !2408
  %200 = mul i32 %199, 3, !dbg !2340
  br label %201, !dbg !2406

201:                                              ; preds = %196, %187, %181, %171
  %202 = phi i32 [ %133, %171 ], [ %133, %181 ], [ %133, %187 ], [ %200, %196 ], !dbg !2340
  %203 = phi ptr addrspace(271) [ %135, %171 ], [ %135, %181 ], [ %135, %187 ], [ %198, %196 ], !dbg !2342
  %204 = getelementptr %struct.UoScoreRow, ptr addrspace(271) %203, i32 %134, !dbg !2407
  %205 = getelementptr i8, ptr addrspace(271) %204, i32 1304, !dbg !2409
  %206 = load i32, ptr addrspace(271) %205, align 4, !dbg !2409
  %207 = mul nsw i32 %206, 100, !dbg !2410
  store i32 %207, ptr %19, align 4, !dbg !2411
  %208 = load i32, ptr %20, align 4, !dbg !2412
  %209 = add nsw i32 %208, 1, !dbg !2413
  store i32 %209, ptr %20, align 4, !dbg !2414, !DIAssignID !2415
    #dbg_assign(i32 %209, !245, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2415, ptr %20, !DIExpression(), !2207)
    #dbg_value(i64 1, !283, !DIExpression(), !2207)
  %210 = add i32 %202, -2, !dbg !2341
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 1888, !dbg !2343
  %212 = load i32, ptr addrspace(271) %211, align 4, !dbg !2343
  %213 = icmp slt i32 %210, %212, !dbg !2344
  br i1 %213, label %214, label %295, !dbg !2416

214:                                              ; preds = %201
    #dbg_value(i32 %210, !294, !DIExpression(), !2384)
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 12, !dbg !2385
  %216 = load ptr addrspace(271), ptr addrspace(271) %215, align 4, !dbg !2385
  %217 = addrspacecast ptr addrspace(271) %216 to ptr, !dbg !2386
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 1296, !dbg !2387
  %219 = getelementptr inbounds %struct.UoScoreRow, ptr addrspace(271) %218, i32 %210, !dbg !2388
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !2389
    #dbg_value(ptr %21, !2307, !DIExpression(), !2390)
    #dbg_value(i32 96, !2313, !DIExpression(), !2390)
    #dbg_value(ptr %217, !2314, !DIExpression(), !2390)
    #dbg_value(i32 %220, !2315, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2390)
    #dbg_value(ptr %217, !2316, !DIExpression(), !2390)
  %221 = icmp eq ptr %217, null, !dbg !2417
  %222 = icmp slt i32 %220, -32
  %223 = or i1 %221, %222, !dbg !2418
  br i1 %223, label %245, label %224, !dbg !2418

224:                                              ; preds = %214
    #dbg_value(i32 %220, !2315, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2390)
  %225 = add nsw i32 %220, 33, !dbg !2394
  %226 = getelementptr inbounds nuw i8, ptr %217, i64 4, !dbg !2395
  %227 = load i32, ptr %226, align 4, !dbg !2395
  %228 = lshr i32 %227, 2, !dbg !2396
  %229 = icmp samesign ult i32 %225, %228, !dbg !2419
  br i1 %229, label %230, label %245, !dbg !2420

230:                                              ; preds = %224
  %231 = zext nneg i32 %225 to i64, !dbg !2399
  %232 = getelementptr inbounds nuw i32, ptr %217, i64 %231, !dbg !2399
  %233 = load i32, ptr %232, align 4, !dbg !2399
  %234 = and i32 %233, -4, !dbg !2400
  %235 = zext i32 %234 to i64, !dbg !2401
  %236 = getelementptr inbounds nuw i8, ptr %217, i64 %235, !dbg !2421
    #dbg_value(ptr %236, !2317, !DIExpression(), !2390)
  %237 = load i16, ptr %236, align 2, !dbg !2403
  %238 = icmp eq i16 %237, -257, !dbg !2422
  br i1 %238, label %239, label %245, !dbg !2423

239:                                              ; preds = %230
  %240 = call i32 @PortA11y_Utf8(ptr noundef nonnull %21, i32 noundef 96, ptr noundef nonnull %236) #6, !dbg !2406
  %241 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2407
  %242 = load i32, ptr %20, align 4, !dbg !2412
  %243 = load i32, ptr %5, align 4, !dbg !2408
  %244 = mul i32 %243, 3, !dbg !2340
  br label %245, !dbg !2406

245:                                              ; preds = %239, %230, %224, %214
  %246 = phi i32 [ %244, %239 ], [ %202, %230 ], [ %202, %224 ], [ %202, %214 ], !dbg !2340
  %247 = phi i32 [ %242, %239 ], [ %209, %230 ], [ %209, %224 ], [ %209, %214 ], !dbg !2412
  %248 = phi ptr addrspace(271) [ %241, %239 ], [ %203, %230 ], [ %203, %224 ], [ %203, %214 ], !dbg !2342
  %249 = getelementptr %struct.UoScoreRow, ptr addrspace(271) %248, i32 %210, !dbg !2407
  %250 = getelementptr i8, ptr addrspace(271) %249, i32 1304, !dbg !2409
  %251 = load i32, ptr addrspace(271) %250, align 4, !dbg !2409
  %252 = mul nsw i32 %251, 100, !dbg !2424
  store i32 %252, ptr %22, align 4, !dbg !2425
  %253 = add nsw i32 %247, 1, !dbg !2426
  store i32 %253, ptr %20, align 4, !dbg !2427, !DIAssignID !2415
    #dbg_assign(i32 %253, !245, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2415, ptr %20, !DIExpression(), !2207)
    #dbg_value(i64 2, !283, !DIExpression(), !2207)
  %254 = add i32 %246, -1, !dbg !2341
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 1888, !dbg !2343
  %256 = load i32, ptr addrspace(271) %255, align 4, !dbg !2343
  %257 = icmp slt i32 %254, %256, !dbg !2344
  br i1 %257, label %258, label %295, !dbg !2428

258:                                              ; preds = %245
    #dbg_value(i32 %254, !294, !DIExpression(), !2384)
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 12, !dbg !2385
  %260 = load ptr addrspace(271), ptr addrspace(271) %259, align 4, !dbg !2385
  %261 = addrspacecast ptr addrspace(271) %260 to ptr, !dbg !2386
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 1296, !dbg !2387
  %263 = getelementptr inbounds %struct.UoScoreRow, ptr addrspace(271) %262, i32 %254, !dbg !2388
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !2389
    #dbg_value(ptr %23, !2307, !DIExpression(), !2390)
    #dbg_value(i32 96, !2313, !DIExpression(), !2390)
    #dbg_value(ptr %261, !2314, !DIExpression(), !2390)
    #dbg_value(i32 %264, !2315, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2390)
    #dbg_value(ptr %261, !2316, !DIExpression(), !2390)
  %265 = icmp eq ptr %261, null, !dbg !2429
  %266 = icmp slt i32 %264, -32
  %267 = or i1 %265, %266, !dbg !2430
  br i1 %267, label %287, label %268, !dbg !2430

268:                                              ; preds = %258
    #dbg_value(i32 %264, !2315, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2390)
  %269 = add nsw i32 %264, 33, !dbg !2394
  %270 = getelementptr inbounds nuw i8, ptr %261, i64 4, !dbg !2395
  %271 = load i32, ptr %270, align 4, !dbg !2395
  %272 = lshr i32 %271, 2, !dbg !2396
  %273 = icmp samesign ult i32 %269, %272, !dbg !2431
  br i1 %273, label %274, label %287, !dbg !2432

274:                                              ; preds = %268
  %275 = zext nneg i32 %269 to i64, !dbg !2399
  %276 = getelementptr inbounds nuw i32, ptr %261, i64 %275, !dbg !2399
  %277 = load i32, ptr %276, align 4, !dbg !2399
  %278 = and i32 %277, -4, !dbg !2400
  %279 = zext i32 %278 to i64, !dbg !2401
  %280 = getelementptr inbounds nuw i8, ptr %261, i64 %279, !dbg !2433
    #dbg_value(ptr %280, !2317, !DIExpression(), !2390)
  %281 = load i16, ptr %280, align 2, !dbg !2403
  %282 = icmp eq i16 %281, -257, !dbg !2434
  br i1 %282, label %283, label %287, !dbg !2435

283:                                              ; preds = %274
  %284 = call i32 @PortA11y_Utf8(ptr noundef nonnull %23, i32 noundef 96, ptr noundef nonnull %280) #6, !dbg !2406
  %285 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2407
  %286 = load i32, ptr %20, align 4, !dbg !2412
  br label %287, !dbg !2406

287:                                              ; preds = %283, %274, %268, %258
  %288 = phi i32 [ %286, %283 ], [ %253, %274 ], [ %253, %268 ], [ %253, %258 ], !dbg !2412
  %289 = phi ptr addrspace(271) [ %285, %283 ], [ %248, %274 ], [ %248, %268 ], [ %248, %258 ], !dbg !2407
  %290 = getelementptr %struct.UoScoreRow, ptr addrspace(271) %289, i32 %254, !dbg !2407
  %291 = getelementptr i8, ptr addrspace(271) %290, i32 1304, !dbg !2409
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !2409
  %293 = mul nsw i32 %292, 100, !dbg !2436
  store i32 %293, ptr %24, align 4, !dbg !2437
  %294 = add nsw i32 %288, 1, !dbg !2438
  store i32 %294, ptr %20, align 4, !dbg !2439, !DIAssignID !2415
    #dbg_assign(i32 %294, !245, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2415, ptr %20, !DIExpression(), !2207)
    #dbg_value(i64 3, !283, !DIExpression(), !2207)
  br label %295, !dbg !2440

295:                                              ; preds = %144, %151, %158, %165, %287, %245, %201, %139, %132
  %296 = phi ptr addrspace(271) [ %135, %132 ], [ %140, %139 ], [ %289, %287 ], [ %248, %245 ], [ %203, %201 ], [ %140, %165 ], [ %140, %158 ], [ %140, %151 ], [ %140, %144 ], !dbg !2441
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 1224, !dbg !2443
  %298 = load i32, ptr addrspace(271) %297, align 4, !dbg !2443
  %299 = icmp ne i32 %298, 0, !dbg !2444
  %300 = load i32, ptr %4, align 4
  %301 = icmp ne i32 %300, 2
  %302 = select i1 %299, i1 %301, i1 false, !dbg !2445
  br i1 %302, label %303, label %305, !dbg !2445

303:                                              ; preds = %295
  %304 = call i32 @Port_UltimatePoolRoster(ptr noundef nonnull %26, ptr noundef nonnull %28, i32 noundef 1) #6, !dbg !2446
  store i32 %304, ptr %27, align 4, !dbg !2447, !DIAssignID !2448
    #dbg_assign(i32 %304, !245, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2448, ptr %27, !DIExpression(), !2207)
  br label %331, !dbg !2449

305:                                              ; preds = %295
    #dbg_value(ptr %2, !2450, !DIExpression(), !2461)
  %306 = icmp eq i32 %300, 2, !dbg !2463
  br i1 %306, label %331, label %307, !dbg !2465

307:                                              ; preds = %305
    #dbg_value(i32 0, !2457, !DIExpression(), !2461)
  %308 = call i32 @BattleSide_GetMemberCount(i32 noundef 1) #6, !dbg !2466
  %309 = icmp sgt i32 %308, 0, !dbg !2467
  br i1 %309, label %310, label %331, !dbg !2468

310:                                              ; preds = %307, %325
  %311 = phi i32 [ %326, %325 ], [ 0, %307 ]
    #dbg_value(i32 %311, !2457, !DIExpression(), !2461)
  %312 = call i32 @BattleSide_GetMemberChara(i32 noundef 1, i32 noundef %311) #6, !dbg !2469
    #dbg_value(i32 %312, !2458, !DIExpression(), !2470)
  %313 = icmp sgt i32 %312, -1, !dbg !2471
  %314 = icmp ne i32 %312, 255
  %315 = and i1 %313, %314, !dbg !2473
  br i1 %315, label %316, label %325, !dbg !2473

316:                                              ; preds = %310
  %317 = load i32, ptr %27, align 4, !dbg !2474
  %318 = sext i32 %317 to i64, !dbg !2476
  %319 = getelementptr inbounds i32, ptr %26, i64 %318, !dbg !2476
  store i32 %312, ptr %319, align 4, !dbg !2477
  %320 = call i32 @BattleSide_GetMemberCostume(i32 noundef 1, i32 noundef %311) #6, !dbg !2478
  %321 = load i32, ptr %27, align 4, !dbg !2479
  %322 = add nsw i32 %321, 1, !dbg !2480
  store i32 %322, ptr %27, align 4, !dbg !2481, !DIAssignID !2482
    #dbg_assign(i32 %322, !245, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2482, ptr %27, !DIExpression(), !2207)
  %323 = sext i32 %321 to i64, !dbg !2483
  %324 = getelementptr inbounds i32, ptr %28, i64 %323, !dbg !2483
  store i32 %320, ptr %324, align 4, !dbg !2484
  br label %325, !dbg !2485

325:                                              ; preds = %316, %310
  %326 = add nuw nsw i32 %311, 1, !dbg !2486
    #dbg_value(i32 %326, !2457, !DIExpression(), !2461)
  %327 = call i32 @BattleSide_GetMemberCount(i32 noundef 1) #6, !dbg !2466
  %328 = icmp slt i32 %326, %327, !dbg !2487
  %329 = icmp samesign ult i32 %311, 4, !dbg !2488
  %330 = select i1 %328, i1 %329, i1 false, !dbg !2488
  br i1 %330, label %310, label %331, !dbg !2489, !llvm.loop !2490

331:                                              ; preds = %325, %303, %305, %307
  call void @Port_UltimateResult(ptr noundef nonnull %2) #6, !dbg !2493
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !2494
  %332 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2495
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %332, i32 1224, !dbg !2496
  %334 = load i32, ptr addrspace(271) %333, align 4, !dbg !2496
  %335 = icmp eq i32 %334, 0, !dbg !2497
  %336 = select i1 %335, i32 4, i32 5, !dbg !2495
  %337 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 7), align 1, !dbg !2498
  %338 = zext i8 %337 to i32, !dbg !2499
  call void @Port_UltimateDeckPublish(i32 noundef %336, i32 noundef %338) #6, !dbg !2500
  call void @Gfx_EndFrame(i32 noundef 1) #6, !dbg !2501
  call void @Dma_Flush() #6, !dbg !2502
  call void @File_Stub264D90() #6, !dbg !2503
  %339 = call i32 @ColorFade_IsInDone() #6, !dbg !2504
  %340 = icmp eq i32 %339, 0, !dbg !2506
  br i1 %340, label %354, label %341, !dbg !2507

341:                                              ; preds = %331
  %342 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2508
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %342, i32 1104, !dbg !2511
  %344 = load i32, ptr addrspace(271) %343, align 4, !dbg !2511
  %345 = and i32 %344, 8, !dbg !2512
  %346 = icmp eq i32 %345, 0, !dbg !2513
  br i1 %346, label %347, label %354, !dbg !2514

347:                                              ; preds = %341
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %342, i32 876, !dbg !2515
  %349 = load i32, ptr addrspace(271) %348, align 4, !dbg !2515
  %350 = and i32 %349, 2, !dbg !2516
  %351 = icmp eq i32 %350, 0, !dbg !2517
  br i1 %351, label %354, label %352, !dbg !2518

352:                                              ; preds = %347
  %353 = or disjoint i32 %344, 8, !dbg !2519
  store i32 %353, ptr addrspace(271) %343, align 4, !dbg !2521
  br label %354, !dbg !2522

354:                                              ; preds = %341, %347, %352, %331
  %355 = call i32 @ColorFade_IsFadingOut() #6, !dbg !2523
  %356 = icmp eq i32 %355, 0, !dbg !2525
  br i1 %356, label %358, label %357, !dbg !2526

357:                                              ; preds = %354
  call void @Bgm_FadeOutStep() #6, !dbg !2527
  call void @Voice_FadeOutStep(i32 noundef 0) #6, !dbg !2529
  br label %372, !dbg !2530

358:                                              ; preds = %354
  %359 = call i32 @ColorFade_IsOutDone() #6, !dbg !2531
  %360 = icmp eq i32 %359, 0, !dbg !2533
  br i1 %360, label %361, label %378, !dbg !2534

361:                                              ; preds = %358
  %362 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2535
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %362, i32 1104, !dbg !2537
  %364 = load i32, ptr addrspace(271) %363, align 4, !dbg !2537
  %365 = and i32 %364, 2, !dbg !2538
  %366 = icmp eq i32 %365, 0, !dbg !2539
  br i1 %366, label %373, label %367, !dbg !2540

367:                                              ; preds = %361
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %362, i32 1156, !dbg !2541
  %369 = load i32, ptr addrspace(271) %368, align 4, !dbg !2541
  %370 = icmp eq i32 %369, 0, !dbg !2544
  br i1 %370, label %371, label %372, !dbg !2545

371:                                              ; preds = %367
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !2546
  br label %372, !dbg !2548

372:                                              ; preds = %371, %367, %377, %373, %357
  br label %35, !dbg !2198

373:                                              ; preds = %361
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %362, i32 1172, !dbg !2549
  %375 = load i32, ptr addrspace(271) %374, align 4, !dbg !2549
  %376 = icmp eq i32 %375, 0, !dbg !2551
  br i1 %376, label %377, label %372, !dbg !2552

377:                                              ; preds = %373
  call void @UbResult_Input(ptr nonnull poison) #7, !dbg !2553
  br label %372, !dbg !2555

378:                                              ; preds = %358
  call void @Port_UltimateDeckPublish(i32 noundef 0, i32 noundef 0) #6, !dbg !2556
  call void @Port_UltimateResult(ptr noundef null) #6, !dbg !2557
  call void @IconWin_Term() #6, !dbg !2558
    #dbg_value(i32 poison, !1007, !DIExpression(), !2560)
  %379 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2561
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %379, i32 868, !dbg !2562
  %381 = addrspacecast ptr addrspace(271) %380 to ptr, !dbg !2563
  call void @Flash_Destroy(ptr noundef %381) #6, !dbg !2564
  %382 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2565
  %383 = getelementptr inbounds nuw i8, ptr addrspace(271) %382, i32 4, !dbg !2566
  %384 = load ptr addrspace(271), ptr addrspace(271) %383, align 4, !dbg !2566
  %385 = icmp eq ptr addrspace(271) %384, null, !dbg !2567
  br i1 %385, label %391, label %386, !dbg !2568

386:                                              ; preds = %378
  %387 = addrspacecast ptr addrspace(271) %384 to ptr, !dbg !2569
  call void @Heap_Free(ptr noundef %387) #6, !dbg !2570
  %388 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2571
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %388, i32 4, !dbg !2572
  store ptr addrspace(271) null, ptr addrspace(271) %389, align 4, !dbg !2573
  %390 = load ptr addrspace(271), ptr @gUbResult, align 4, !dbg !2574
  br label %391, !dbg !2575

391:                                              ; preds = %386, %378
  %392 = phi ptr addrspace(271) [ %390, %386 ], [ %382, %378 ], !dbg !2574
  %393 = icmp eq ptr addrspace(271) %392, null, !dbg !2576
  br i1 %393, label %396, label %394, !dbg !2577

394:                                              ; preds = %391
  %395 = addrspacecast ptr addrspace(271) %392 to ptr, !dbg !2578
  call void @Heap_Free(ptr noundef %395) #6, !dbg !2579
  store ptr addrspace(271) null, ptr @gUbResult, align 4, !dbg !2580
  br label %396, !dbg !2581

396:                                              ; preds = %391, %394
  call void @Dma_ResetBuffers() #6, !dbg !2582
  ret i32 1, !dbg !2583
}

; Function Attrs: noimplicitfloat
declare !dbg !2584 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2587 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2588 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2590 dso_local void @Snd_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2591 dso_local void @ColorFade_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2592 dso_local void @ColorFade_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2593 dso_local void @Port_UltimateDeckPublish(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2596 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2597 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2598 dso_local void @File_Stub264D90() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2599 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2600 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2601 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2602 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2603 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2604 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2605 dso_local void @Port_UltimateResult(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2610 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !2611 dso_local i32 @Port_UltimatePoolRoster(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2615 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2618 dso_local i32 @BattleSide_GetMemberCount(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2619 dso_local i32 @BattleSide_GetMemberChara(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2622 dso_local i32 @BattleSide_GetMemberCostume(i32 noundef, i32 noundef) local_unnamed_addr #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!402, !403, !404, !405, !406, !407, !408}
!llvm.ident = !{!409}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gUbResult", scope: !2, file: !108, line: 18, type: !301, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !30, globals: !105, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_n_d.c", directory: "/tmp/bt3")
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
!30 = !{!31, !34, !37, !49, !101, !7, !102, !104}
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !33, line: 18, baseType: !7)
!33 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !33, line: 14, baseType: !36)
!36 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !39, line: 50, baseType: !40)
!39 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !39, line: 47, size: 160, elements: !41)
!41 = !{!42, !48}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !40, file: !39, line: 48, baseType: !43, size: 128)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 128, elements: !46)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !33, line: 17, baseType: !45)
!45 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!46 = !{!47}
!47 = !DISubrange(count: 4)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !40, file: !39, line: 49, baseType: !34, size: 32, offset: 128)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoProgress", file: !51, line: 95, baseType: !52)
!51 = !DIFile(filename: "include/menu/menu_o.h", directory: "/tmp/bt3")
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoProgress", file: !51, line: 75, size: 13408, elements: !53)
!53 = !{!54, !55, !56, !60, !61, !62, !66, !85, !89, !90, !91, !92, !93, !97, !98, !99, !100}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !52, file: !51, line: 76, baseType: !44, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !52, file: !51, line: 77, baseType: !44, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !52, file: !51, line: 78, baseType: !57, size: 96, offset: 64)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 96, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 3)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !52, file: !51, line: 79, baseType: !44, size: 32, offset: 160)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !52, file: !51, line: 80, baseType: !44, size: 32, offset: 192)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !52, file: !51, line: 81, baseType: !63, size: 8480, offset: 224)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 8480, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 1060)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !52, file: !51, line: 82, baseType: !67, size: 1920, offset: 8704)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 1920, elements: !83)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoMember", file: !51, line: 73, baseType: !69)
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoMember", file: !51, line: 68, size: 384, elements: !70)
!70 = !{!71, !75, !76, !77}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !69, file: !51, line: 69, baseType: !72, size: 192)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 192, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 6)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !69, file: !51, line: 70, baseType: !44, size: 32, offset: 192)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !69, file: !51, line: 71, baseType: !44, size: 32, offset: 224)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !69, file: !51, line: 72, baseType: !78, size: 128, offset: 256)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 128, elements: !81)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !33, line: 16, baseType: !80)
!80 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!81 = !{!82}
!82 = !DISubrange(count: 8)
!83 = !{!84}
!84 = !DISubrange(count: 5)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk530", scope: !52, file: !51, line: 83, baseType: !86, size: 2144, offset: 10624)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 2144, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 268)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "missionPage", scope: !52, file: !51, line: 84, baseType: !44, size: 32, offset: 12768)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !52, file: !51, line: 85, baseType: !44, size: 32, offset: 12800)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "teamSize", scope: !52, file: !51, line: 87, baseType: !44, size: 32, offset: 12832)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !52, file: !51, line: 88, baseType: !44, size: 32, offset: 12864)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk64C", scope: !52, file: !51, line: 89, baseType: !94, size: 320, offset: 12896)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 320, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 40)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk674", scope: !52, file: !51, line: 90, baseType: !44, size: 32, offset: 13216)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk678", scope: !52, file: !51, line: 91, baseType: !57, size: 96, offset: 13248)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "discFlags", scope: !52, file: !51, line: 92, baseType: !44, size: 32, offset: 13344)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "course", scope: !52, file: !51, line: 94, baseType: !44, size: 32, offset: 13376)
!101 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 64)
!103 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !79)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!105 = !{!0, !106, !113, !118, !123, !125, !127, !129, !131, !133, !138, !143, !145, !150, !152, !154, !156, !158, !160, !165, !167, !169, !171, !173, !175, !177, !179, !181, !183, !188, !190, !195, !200, !205, !207, !209, !211, !213, !215, !220, !222, !224, !226, !228, !233, !235, !237, !239}
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !108, line: 188, type: !109, isLocal: true, isDefinition: true)
!108 = !DIFile(filename: "src/menu/menu_n_d.c", directory: "/tmp/bt3")
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 112, elements: !111)
!110 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!111 = !{!112}
!112 = !DISubrange(count: 14)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !108, line: 188, type: !115, isLocal: true, isDefinition: true)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 144, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 18)
!118 = !DIGlobalVariableExpression(var: !119, expr: !DIExpression())
!119 = distinct !DIGlobalVariable(scope: null, file: !108, line: 190, type: !120, isLocal: true, isDefinition: true)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 160, elements: !121)
!121 = !{!122}
!122 = !DISubrange(count: 20)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !108, line: 193, type: !115, isLocal: true, isDefinition: true)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !108, line: 193, type: !115, isLocal: true, isDefinition: true)
!127 = !DIGlobalVariableExpression(var: !128, expr: !DIExpression())
!128 = distinct !DIGlobalVariable(scope: null, file: !108, line: 207, type: !109, isLocal: true, isDefinition: true)
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(scope: null, file: !108, line: 209, type: !109, isLocal: true, isDefinition: true)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !108, line: 215, type: !120, isLocal: true, isDefinition: true)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(scope: null, file: !108, line: 226, type: !135, isLocal: true, isDefinition: true)
!135 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 176, elements: !136)
!136 = !{!137}
!137 = !DISubrange(count: 22)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(scope: null, file: !108, line: 234, type: !140, isLocal: true, isDefinition: true)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 152, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 19)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(scope: null, file: !108, line: 235, type: !120, isLocal: true, isDefinition: true)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !108, line: 236, type: !147, isLocal: true, isDefinition: true)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 120, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 15)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !108, line: 239, type: !140, isLocal: true, isDefinition: true)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !108, line: 245, type: !115, isLocal: true, isDefinition: true)
!154 = !DIGlobalVariableExpression(var: !155, expr: !DIExpression())
!155 = distinct !DIGlobalVariable(scope: null, file: !108, line: 249, type: !115, isLocal: true, isDefinition: true)
!156 = !DIGlobalVariableExpression(var: !157, expr: !DIExpression())
!157 = distinct !DIGlobalVariable(scope: null, file: !108, line: 259, type: !109, isLocal: true, isDefinition: true)
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(scope: null, file: !108, line: 261, type: !109, isLocal: true, isDefinition: true)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(scope: null, file: !108, line: 264, type: !162, isLocal: true, isDefinition: true)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 136, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 17)
!165 = !DIGlobalVariableExpression(var: !166, expr: !DIExpression())
!166 = distinct !DIGlobalVariable(scope: null, file: !108, line: 271, type: !147, isLocal: true, isDefinition: true)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(scope: null, file: !108, line: 277, type: !109, isLocal: true, isDefinition: true)
!169 = !DIGlobalVariableExpression(var: !170, expr: !DIExpression())
!170 = distinct !DIGlobalVariable(scope: null, file: !108, line: 279, type: !140, isLocal: true, isDefinition: true)
!171 = !DIGlobalVariableExpression(var: !172, expr: !DIExpression())
!172 = distinct !DIGlobalVariable(scope: null, file: !108, line: 284, type: !147, isLocal: true, isDefinition: true)
!173 = !DIGlobalVariableExpression(var: !174, expr: !DIExpression())
!174 = distinct !DIGlobalVariable(scope: null, file: !108, line: 286, type: !140, isLocal: true, isDefinition: true)
!175 = !DIGlobalVariableExpression(var: !176, expr: !DIExpression())
!176 = distinct !DIGlobalVariable(scope: null, file: !108, line: 291, type: !147, isLocal: true, isDefinition: true)
!177 = !DIGlobalVariableExpression(var: !178, expr: !DIExpression())
!178 = distinct !DIGlobalVariable(scope: null, file: !108, line: 293, type: !115, isLocal: true, isDefinition: true)
!179 = !DIGlobalVariableExpression(var: !180, expr: !DIExpression())
!180 = distinct !DIGlobalVariable(scope: null, file: !108, line: 298, type: !115, isLocal: true, isDefinition: true)
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(scope: null, file: !108, line: 301, type: !115, isLocal: true, isDefinition: true)
!183 = !DIGlobalVariableExpression(var: !184, expr: !DIExpression())
!184 = distinct !DIGlobalVariable(scope: null, file: !108, line: 322, type: !185, isLocal: true, isDefinition: true)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 128, elements: !186)
!186 = !{!187}
!187 = !DISubrange(count: 16)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !108, line: 322, type: !115, isLocal: true, isDefinition: true)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(scope: null, file: !108, line: 367, type: !192, isLocal: true, isDefinition: true)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 96, elements: !193)
!193 = !{!194}
!194 = !DISubrange(count: 12)
!195 = !DIGlobalVariableExpression(var: !196, expr: !DIExpression())
!196 = distinct !DIGlobalVariable(scope: null, file: !108, line: 368, type: !197, isLocal: true, isDefinition: true)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 72, elements: !198)
!198 = !{!199}
!199 = !DISubrange(count: 9)
!200 = !DIGlobalVariableExpression(var: !201, expr: !DIExpression())
!201 = distinct !DIGlobalVariable(scope: null, file: !108, line: 371, type: !202, isLocal: true, isDefinition: true)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 104, elements: !203)
!203 = !{!204}
!204 = !DISubrange(count: 13)
!205 = !DIGlobalVariableExpression(var: !206, expr: !DIExpression())
!206 = distinct !DIGlobalVariable(scope: null, file: !108, line: 377, type: !202, isLocal: true, isDefinition: true)
!207 = !DIGlobalVariableExpression(var: !208, expr: !DIExpression())
!208 = distinct !DIGlobalVariable(scope: null, file: !108, line: 380, type: !109, isLocal: true, isDefinition: true)
!209 = !DIGlobalVariableExpression(var: !210, expr: !DIExpression())
!210 = distinct !DIGlobalVariable(scope: null, file: !108, line: 389, type: !115, isLocal: true, isDefinition: true)
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(scope: null, file: !108, line: 391, type: !135, isLocal: true, isDefinition: true)
!213 = !DIGlobalVariableExpression(var: !214, expr: !DIExpression())
!214 = distinct !DIGlobalVariable(scope: null, file: !108, line: 396, type: !115, isLocal: true, isDefinition: true)
!215 = !DIGlobalVariableExpression(var: !216, expr: !DIExpression())
!216 = distinct !DIGlobalVariable(scope: null, file: !108, line: 398, type: !217, isLocal: true, isDefinition: true)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 88, elements: !218)
!218 = !{!219}
!219 = !DISubrange(count: 11)
!220 = !DIGlobalVariableExpression(var: !221, expr: !DIExpression())
!221 = distinct !DIGlobalVariable(scope: null, file: !108, line: 491, type: !115, isLocal: true, isDefinition: true)
!222 = !DIGlobalVariableExpression(var: !223, expr: !DIExpression())
!223 = distinct !DIGlobalVariable(scope: null, file: !108, line: 565, type: !120, isLocal: true, isDefinition: true)
!224 = !DIGlobalVariableExpression(var: !225, expr: !DIExpression())
!225 = distinct !DIGlobalVariable(scope: null, file: !108, line: 567, type: !135, isLocal: true, isDefinition: true)
!226 = !DIGlobalVariableExpression(var: !227, expr: !DIExpression())
!227 = distinct !DIGlobalVariable(scope: null, file: !108, line: 575, type: !162, isLocal: true, isDefinition: true)
!228 = !DIGlobalVariableExpression(var: !229, expr: !DIExpression())
!229 = distinct !DIGlobalVariable(scope: null, file: !108, line: 586, type: !230, isLocal: true, isDefinition: true)
!230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 200, elements: !231)
!231 = !{!232}
!232 = !DISubrange(count: 25)
!233 = !DIGlobalVariableExpression(var: !234, expr: !DIExpression())
!234 = distinct !DIGlobalVariable(scope: null, file: !108, line: 588, type: !147, isLocal: true, isDefinition: true)
!235 = !DIGlobalVariableExpression(var: !236, expr: !DIExpression())
!236 = distinct !DIGlobalVariable(scope: null, file: !108, line: 628, type: !109, isLocal: true, isDefinition: true)
!237 = !DIGlobalVariableExpression(var: !238, expr: !DIExpression())
!238 = distinct !DIGlobalVariable(scope: null, file: !108, line: 664, type: !147, isLocal: true, isDefinition: true)
!239 = !DIGlobalVariableExpression(var: !240, expr: !DIExpression())
!240 = distinct !DIGlobalVariable(name: "phases", scope: !241, file: !108, line: 680, type: !299, isLocal: true, isDefinition: true)
!241 = distinct !DISubprogram(name: "ultimate_publish_result", scope: !108, file: !108, line: 679, type: !242, scopeLine: 679, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !244, keyInstructions: true)
!242 = !DISubroutineType(types: !243)
!243 = !{null}
!244 = !{!245, !283, !284, !288, !290, !292, !294}
!245 = !DILocalVariable(name: "v", scope: !241, file: !108, line: 681, type: !246)
!246 = !DIDerivedType(tag: DW_TAG_typedef, name: "UltimateResultView", file: !6, line: 37, baseType: !247)
!247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UltimateResultView", file: !6, line: 32, size: 5312, elements: !248)
!248 = !{!249, !250, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !261, !262, !263, !265, !266, !268, !269, !271, !272, !276, !280}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !247, file: !6, line: 33, baseType: !45, size: 32)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "outcome", scope: !247, file: !6, line: 33, baseType: !45, size: 32, offset: 32)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !247, file: !6, line: 33, baseType: !45, size: 32, offset: 64)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !247, file: !6, line: 33, baseType: !45, size: 32, offset: 96)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !247, file: !6, line: 33, baseType: !45, size: 32, offset: 128)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !247, file: !6, line: 33, baseType: !45, size: 32, offset: 160)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !247, file: !6, line: 33, baseType: !45, size: 32, offset: 192)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "rankVisible", scope: !247, file: !6, line: 33, baseType: !45, size: 32, offset: 224)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "record", scope: !247, file: !6, line: 33, baseType: !45, size: 32, offset: 256)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !247, file: !6, line: 34, baseType: !45, size: 32, offset: 288)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "convert", scope: !247, file: !6, line: 34, baseType: !45, size: 32, offset: 320)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !247, file: !6, line: 34, baseType: !45, size: 32, offset: 352)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "choice", scope: !247, file: !6, line: 34, baseType: !45, size: 32, offset: 384)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "place", scope: !247, file: !6, line: 34, baseType: !45, size: 32, offset: 416)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !247, file: !6, line: 34, baseType: !264, size: 96, offset: 448)
!264 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 96, elements: !58)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "foeCount", scope: !247, file: !6, line: 34, baseType: !45, size: 32, offset: 544)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "foes", scope: !247, file: !6, line: 34, baseType: !267, size: 256, offset: 576)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 256, elements: !81)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !247, file: !6, line: 34, baseType: !267, size: 256, offset: 832)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !247, file: !6, line: 35, baseType: !270, size: 128, offset: 1088)
!270 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 128, elements: !46)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !247, file: !6, line: 35, baseType: !270, size: 128, offset: 1216)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "title", scope: !247, file: !6, line: 36, baseType: !273, size: 768, offset: 1344)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 768, elements: !274)
!274 = !{!275}
!275 = !DISubrange(count: 96)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !247, file: !6, line: 36, baseType: !277, size: 896, offset: 2112)
!277 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 896, elements: !278)
!278 = !{!279}
!279 = !DISubrange(count: 112)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !247, file: !6, line: 36, baseType: !281, size: 2304, offset: 3008)
!281 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 2304, elements: !282)
!282 = !{!59, !275}
!283 = !DILocalVariable(name: "i", scope: !241, file: !108, line: 682, type: !44)
!284 = !DILocalVariable(name: "__r2l1", scope: !285, file: !108, line: 698, type: !44)
!285 = distinct !DILexicalBlock(scope: !286, file: !108, line: 698, column: 10)
!286 = distinct !DILexicalBlock(scope: !287, file: !108, line: 697, column: 37)
!287 = distinct !DILexicalBlock(scope: !241, file: !108, line: 697, column: 9)
!288 = !DILocalVariable(name: "__r2l2", scope: !285, file: !108, line: 698, type: !289)
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!290 = !DILocalVariable(name: "__r2l3", scope: !285, file: !108, line: 698, type: !291)
!291 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!292 = !DILocalVariable(name: "__r2l4", scope: !285, file: !108, line: 698, type: !293)
!293 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 64)
!294 = !DILocalVariable(name: "index", scope: !295, file: !108, line: 709, type: !44)
!295 = distinct !DILexicalBlock(scope: !296, file: !108, line: 707, column: 87)
!296 = distinct !DILexicalBlock(scope: !297, file: !108, line: 707, column: 9)
!297 = distinct !DILexicalBlock(scope: !298, file: !108, line: 706, column: 12)
!298 = distinct !DILexicalBlock(scope: !241, file: !108, line: 700, column: 9)
!299 = !DICompositeType(tag: DW_TAG_array_type, baseType: !300, size: 192, elements: !73)
!300 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !45)
!301 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !302, size: 32)
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbResult", file: !51, line: 218, baseType: !303)
!303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbResult", file: !51, line: 179, size: 15392, elements: !304)
!304 = !{!305, !306, !307, !308, !309, !310, !311, !320, !321, !322, !323, !337, !338, !342, !343, !345, !346, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !363, !364, !366, !367, !368, !399, !400, !401}
!305 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !303, file: !51, line: 180, baseType: !31, size: 32)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !303, file: !51, line: 181, baseType: !31, size: 32, offset: 32)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !303, file: !51, line: 182, baseType: !44, size: 32, offset: 64)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !303, file: !51, line: 183, baseType: !289, size: 32, offset: 96)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !303, file: !51, line: 184, baseType: !289, size: 32, offset: 128)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "itemText", scope: !303, file: !51, line: 185, baseType: !289, size: 32, offset: 160)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !303, file: !51, line: 186, baseType: !312, size: 4480, offset: 192)
!312 = !DICompositeType(tag: DW_TAG_array_type, baseType: !313, size: 4480, elements: !46)
!313 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !39, line: 270, baseType: !314)
!314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !39, line: 268, size: 1120, elements: !315)
!315 = !{!316}
!316 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !314, file: !39, line: 269, baseType: !317, size: 1120)
!317 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 1120, elements: !318)
!318 = !{!319}
!319 = !DISubrange(count: 140)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "itemBox", scope: !303, file: !51, line: 187, baseType: !313, size: 1120, offset: 4672)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "unk2D4", scope: !303, file: !51, line: 188, baseType: !317, size: 1120, offset: 5792)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "bonusTbl", scope: !303, file: !51, line: 189, baseType: !289, size: 32, offset: 6912)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !303, file: !51, line: 190, baseType: !324, size: 352, offset: 6944)
!324 = !DICompositeType(tag: DW_TAG_array_type, baseType: !325, size: 352, elements: !335)
!325 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !39, line: 27, baseType: !326)
!326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !39, line: 20, size: 352, elements: !327)
!327 = !{!328, !329, !331, !332, !333, !334}
!328 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !326, file: !39, line: 21, baseType: !34, size: 32)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !326, file: !39, line: 22, baseType: !330, size: 32, offset: 32)
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !289, size: 32)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !326, file: !39, line: 23, baseType: !32, size: 32, offset: 64)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !326, file: !39, line: 24, baseType: !32, size: 32, offset: 96)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !326, file: !39, line: 25, baseType: !32, size: 32, offset: 128)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !326, file: !39, line: 26, baseType: !72, size: 192, offset: 160)
!335 = !{!336}
!336 = !DISubrange(count: 1)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !303, file: !51, line: 191, baseType: !289, size: 32, offset: 7296)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !303, file: !51, line: 192, baseType: !339, size: 1504, offset: 7328)
!339 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 1504, elements: !340)
!340 = !{!341}
!341 = !DISubrange(count: 47)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !303, file: !51, line: 193, baseType: !44, size: 32, offset: 8832)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "unk454", scope: !303, file: !51, line: 194, baseType: !344, size: 384, offset: 8864)
!344 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 384, elements: !193)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !303, file: !51, line: 195, baseType: !44, size: 32, offset: 9248)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "unk488", scope: !303, file: !51, line: 196, baseType: !347, size: 64, offset: 9280)
!347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 64, elements: !348)
!348 = !{!349}
!349 = !DISubrange(count: 2)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !303, file: !51, line: 197, baseType: !44, size: 32, offset: 9344)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "talkStep", scope: !303, file: !51, line: 198, baseType: !44, size: 32, offset: 9376)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "talkPrev", scope: !303, file: !51, line: 199, baseType: !44, size: 32, offset: 9408)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "skip", scope: !303, file: !51, line: 200, baseType: !44, size: 32, offset: 9440)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !303, file: !51, line: 201, baseType: !44, size: 32, offset: 9472)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A4", scope: !303, file: !51, line: 202, baseType: !44, size: 32, offset: 9504)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !303, file: !51, line: 203, baseType: !44, size: 32, offset: 9536)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !303, file: !51, line: 204, baseType: !44, size: 32, offset: 9568)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "pageCount", scope: !303, file: !51, line: 205, baseType: !44, size: 32, offset: 9600)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !303, file: !51, line: 206, baseType: !44, size: 32, offset: 9632)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "lose", scope: !303, file: !51, line: 207, baseType: !44, size: 32, offset: 9664)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "newRecord", scope: !303, file: !51, line: 208, baseType: !44, size: 32, offset: 9696)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "gotItem", scope: !303, file: !51, line: 209, baseType: !44, size: 32, offset: 9728)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "pageDone", scope: !303, file: !51, line: 210, baseType: !35, size: 8, offset: 9760)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C5", scope: !303, file: !51, line: 211, baseType: !365, size: 24, offset: 9768)
!365 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 24, elements: !58)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !303, file: !51, line: 212, baseType: !44, size: 32, offset: 9792)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "course", scope: !303, file: !51, line: 213, baseType: !44, size: 32, offset: 9824)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !303, file: !51, line: 214, baseType: !369, size: 5440, offset: 9856)
!369 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoScore", file: !51, line: 177, baseType: !370)
!370 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoScore", file: !51, line: 162, size: 5440, elements: !371)
!371 = !{!372, !373, !374, !375, !376, !384, !388, !389, !390, !391, !392, !396, !397, !398}
!372 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !370, file: !51, line: 163, baseType: !44, size: 32)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "shown", scope: !370, file: !51, line: 164, baseType: !44, size: 32, offset: 32)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !370, file: !51, line: 165, baseType: !44, size: 32, offset: 64)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !370, file: !51, line: 166, baseType: !44, size: 32, offset: 96)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !370, file: !51, line: 167, baseType: !377, size: 384, offset: 128)
!377 = !DICompositeType(tag: DW_TAG_array_type, baseType: !378, size: 384, elements: !46)
!378 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoScoreRow", file: !51, line: 160, baseType: !379)
!379 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoScoreRow", file: !51, line: 156, size: 96, elements: !380)
!380 = !{!381, !382, !383}
!381 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !379, file: !51, line: 157, baseType: !44, size: 32)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !379, file: !51, line: 158, baseType: !44, size: 32, offset: 32)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "pt", scope: !379, file: !51, line: 159, baseType: !44, size: 32, offset: 64)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !370, file: !51, line: 168, baseType: !385, size: 4608, offset: 512)
!385 = !DICompositeType(tag: DW_TAG_array_type, baseType: !378, size: 4608, elements: !386)
!386 = !{!387}
!387 = !DISubrange(count: 48)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !370, file: !51, line: 169, baseType: !57, size: 96, offset: 5120)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "baseCount", scope: !370, file: !51, line: 170, baseType: !44, size: 32, offset: 5216)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "bonusCount", scope: !370, file: !51, line: 171, baseType: !44, size: 32, offset: 5248)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "unk294", scope: !370, file: !51, line: 172, baseType: !44, size: 32, offset: 5280)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !370, file: !51, line: 173, baseType: !393, size: 48, offset: 5312)
!393 = !DICompositeType(tag: DW_TAG_array_type, baseType: !394, size: 48, elements: !58)
!394 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !33, line: 15, baseType: !395)
!395 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "unk29E", scope: !370, file: !51, line: 174, baseType: !394, size: 16, offset: 5360)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "unk2A0", scope: !370, file: !51, line: 175, baseType: !44, size: 32, offset: 5376)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !370, file: !51, line: 176, baseType: !44, size: 32, offset: 5408)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "counting", scope: !303, file: !51, line: 215, baseType: !44, size: 32, offset: 15296)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !303, file: !51, line: 216, baseType: !44, size: 32, offset: 15328)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "ready", scope: !303, file: !51, line: 217, baseType: !44, size: 32, offset: 15360)
!402 = !{i32 7, !"Dwarf Version", i32 4}
!403 = !{i32 2, !"Debug Info Version", i32 3}
!404 = !{i32 1, !"wchar_size", i32 2}
!405 = !{i32 8, !"PIC Level", i32 2}
!406 = !{i32 7, !"uwtable", i32 2}
!407 = !{i32 1, !"MaxTLSAlign", i32 65536}
!408 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!409 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!410 = distinct !DISubprogram(name: "UbResult_MarkCourseCleared", scope: !108, file: !108, line: 28, type: !411, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !413, keyInstructions: true)
!411 = !DISubroutineType(types: !412)
!412 = !{!44, !44}
!413 = !{!414, !415, !416}
!414 = !DILocalVariable(name: "course", arg: 1, scope: !410, file: !108, line: 28, type: !44)
!415 = !DILocalVariable(name: "count", scope: !410, file: !108, line: 29, type: !44)
!416 = !DILocalVariable(name: "i", scope: !410, file: !108, line: 30, type: !44)
!417 = !DILocation(line: 0, scope: !410)
!418 = !DILocation(line: 32, column: 5, scope: !410)
!419 = !DILocation(line: 32, column: 16, scope: !410)
!420 = !DILocation(line: 32, column: 39, scope: !410, atomGroup: 2, atomRank: 1)
!421 = !DILocation(line: 34, column: 34, scope: !422)
!422 = distinct !DILexicalBlock(scope: !423, file: !108, line: 34, column: 13)
!423 = distinct !DILexicalBlock(scope: !424, file: !108, line: 33, column: 29)
!424 = distinct !DILexicalBlock(scope: !410, file: !108, line: 33, column: 5)
!425 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 6, atomRank: 2)
!426 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 6, atomRank: 1)
!427 = !DILocation(line: 34, column: 13, scope: !422)
!428 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 125, atomRank: 2)
!429 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 125, atomRank: 1)
!430 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 129, atomRank: 2)
!431 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 129, atomRank: 1)
!432 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 133, atomRank: 2)
!433 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 133, atomRank: 1)
!434 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 137, atomRank: 2)
!435 = !DILocation(line: 34, column: 13, scope: !422, atomGroup: 137, atomRank: 1)
!436 = !DILocation(line: 38, column: 15, scope: !437, atomGroup: 10, atomRank: 2)
!437 = distinct !DILexicalBlock(scope: !410, file: !108, line: 38, column: 9)
!438 = !DILocation(line: 38, column: 20, scope: !437, atomGroup: 10, atomRank: 1)
!439 = !DILocation(line: 38, column: 36, scope: !437)
!440 = !DILocation(line: 38, column: 43, scope: !437)
!441 = !DILocation(line: 38, column: 43, scope: !437, atomGroup: 11, atomRank: 2)
!442 = !DILocation(line: 38, column: 20, scope: !437, atomGroup: 11, atomRank: 1)
!443 = !DILocation(line: 39, column: 27, scope: !444, atomGroup: 12, atomRank: 2)
!444 = distinct !DILexicalBlock(scope: !437, file: !108, line: 38, column: 52)
!445 = !DILocation(line: 39, column: 27, scope: !444, atomGroup: 12, atomRank: 1)
!446 = !DILocation(line: 40, column: 9, scope: !444, atomGroup: 13, atomRank: 1)
!447 = !DILocation(line: 43, column: 1, scope: !410, atomGroup: 15, atomRank: 1)
!448 = distinct !DISubprogram(name: "UbResult_Init", scope: !108, file: !108, line: 49, type: !449, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !451, keyInstructions: true)
!449 = !DISubroutineType(types: !450)
!450 = !{null, !44}
!451 = !{!452, !453, !454, !455}
!452 = !DILocalVariable(name: "section", arg: 1, scope: !448, file: !108, line: 49, type: !44)
!453 = !DILocalVariable(name: "res", scope: !448, file: !108, line: 50, type: !37)
!454 = !DILocalVariable(name: "i", scope: !448, file: !108, line: 51, type: !44)
!455 = !DILocalVariable(name: "rank", scope: !448, file: !108, line: 52, type: !44)
!456 = distinct !DIAssignID()
!457 = !DILocation(line: 0, scope: !448)
!458 = !DILocation(line: 50, column: 5, scope: !448)
!459 = distinct !DIAssignID()
!460 = !DILocation(line: 54, column: 17, scope: !448, atomGroup: 2, atomRank: 3)
!461 = !DILocation(line: 54, column: 17, scope: !448, atomGroup: 2, atomRank: 2)
!462 = !DILocation(line: 54, column: 15, scope: !448, atomGroup: 2, atomRank: 1)
!463 = !DILocation(line: 55, column: 5, scope: !448)
!464 = !DILocation(line: 56, column: 70, scope: !448)
!465 = !DILocation(line: 56, column: 85, scope: !448)
!466 = !DILocation(line: 56, column: 137, scope: !448)
!467 = !DILocation(line: 56, column: 81, scope: !448, atomGroup: 3, atomRank: 2)
!468 = !DILocation(line: 56, column: 5, scope: !448)
!469 = !DILocation(line: 56, column: 21, scope: !448, atomGroup: 3, atomRank: 1)
!470 = !DILocation(line: 57, column: 36, scope: !448)
!471 = !DILocation(line: 57, column: 47, scope: !448)
!472 = !DILocation(line: 57, column: 22, scope: !448, atomGroup: 4, atomRank: 3)
!473 = !DILocation(line: 57, column: 22, scope: !448, atomGroup: 4, atomRank: 2)
!474 = !DILocation(line: 57, column: 5, scope: !448)
!475 = !DILocation(line: 57, column: 16, scope: !448)
!476 = !DILocation(line: 57, column: 20, scope: !448, atomGroup: 4, atomRank: 1)
!477 = !DILocation(line: 58, column: 62, scope: !448)
!478 = !DILocation(line: 58, column: 73, scope: !448)
!479 = !DILocation(line: 58, column: 82, scope: !448)
!480 = !DILocation(line: 58, column: 133, scope: !448)
!481 = !DILocation(line: 58, column: 78, scope: !448, atomGroup: 5, atomRank: 2)
!482 = !DILocation(line: 58, column: 9, scope: !448, atomGroup: 5, atomRank: 1)
!483 = distinct !DIAssignID()
!484 = !DILocation(line: 58, column: 167, scope: !448)
!485 = !DILocation(line: 58, column: 141, scope: !448)
!486 = !DILocation(line: 59, column: 21, scope: !448, atomGroup: 6, atomRank: 2)
!487 = !DILocation(line: 59, column: 5, scope: !448)
!488 = !DILocation(line: 59, column: 16, scope: !448)
!489 = !DILocation(line: 59, column: 19, scope: !448, atomGroup: 6, atomRank: 1)
!490 = !DILocation(line: 60, column: 62, scope: !448)
!491 = !DILocation(line: 60, column: 73, scope: !448)
!492 = !DILocation(line: 60, column: 82, scope: !448)
!493 = !DILocation(line: 60, column: 133, scope: !448)
!494 = !DILocation(line: 60, column: 78, scope: !448, atomGroup: 7, atomRank: 2)
!495 = !DILocation(line: 60, column: 9, scope: !448, atomGroup: 7, atomRank: 1)
!496 = distinct !DIAssignID()
!497 = !DILocation(line: 60, column: 167, scope: !448)
!498 = !DILocation(line: 60, column: 141, scope: !448)
!499 = !DILocation(line: 61, column: 28, scope: !448)
!500 = !DILocation(line: 61, column: 34, scope: !448)
!501 = !DILocation(line: 61, column: 5, scope: !448)
!502 = !DILocation(line: 61, column: 24, scope: !448, atomGroup: 8, atomRank: 1)
!503 = !DILocation(line: 62, column: 28, scope: !448)
!504 = !DILocation(line: 62, column: 34, scope: !448)
!505 = !DILocation(line: 62, column: 38, scope: !448, atomGroup: 9, atomRank: 2)
!506 = !DILocation(line: 62, column: 5, scope: !448)
!507 = !DILocation(line: 62, column: 24, scope: !448, atomGroup: 9, atomRank: 1)
!508 = !DILocation(line: 63, column: 28, scope: !448)
!509 = !DILocation(line: 63, column: 34, scope: !448)
!510 = !DILocation(line: 63, column: 38, scope: !448, atomGroup: 10, atomRank: 2)
!511 = !DILocation(line: 63, column: 5, scope: !448)
!512 = !DILocation(line: 63, column: 24, scope: !448, atomGroup: 10, atomRank: 1)
!513 = !DILocation(line: 64, column: 62, scope: !448)
!514 = !DILocation(line: 64, column: 73, scope: !448)
!515 = !DILocation(line: 64, column: 82, scope: !448)
!516 = !DILocation(line: 64, column: 133, scope: !448)
!517 = !DILocation(line: 64, column: 78, scope: !448, atomGroup: 11, atomRank: 2)
!518 = !DILocation(line: 64, column: 9, scope: !448, atomGroup: 11, atomRank: 1)
!519 = distinct !DIAssignID()
!520 = !DILocation(line: 64, column: 167, scope: !448)
!521 = !DILocation(line: 64, column: 141, scope: !448)
!522 = !DILocation(line: 65, column: 27, scope: !448)
!523 = !DILocation(line: 65, column: 33, scope: !448)
!524 = !DILocation(line: 65, column: 5, scope: !448)
!525 = !DILocation(line: 65, column: 16, scope: !448)
!526 = !DILocation(line: 65, column: 23, scope: !448, atomGroup: 12, atomRank: 1)
!527 = !DILocation(line: 66, column: 27, scope: !448)
!528 = !DILocation(line: 66, column: 33, scope: !448)
!529 = !DILocation(line: 66, column: 37, scope: !448, atomGroup: 13, atomRank: 2)
!530 = !DILocation(line: 66, column: 5, scope: !448)
!531 = !DILocation(line: 66, column: 23, scope: !448, atomGroup: 13, atomRank: 1)
!532 = !DILocation(line: 67, column: 28, scope: !448)
!533 = !DILocation(line: 67, column: 34, scope: !448)
!534 = !DILocation(line: 67, column: 38, scope: !448, atomGroup: 14, atomRank: 2)
!535 = !DILocation(line: 67, column: 5, scope: !448)
!536 = !DILocation(line: 67, column: 24, scope: !448, atomGroup: 14, atomRank: 1)
!537 = !DILocation(line: 68, column: 28, scope: !448)
!538 = !DILocation(line: 68, column: 34, scope: !448)
!539 = !DILocation(line: 68, column: 38, scope: !448, atomGroup: 15, atomRank: 2)
!540 = !DILocation(line: 68, column: 5, scope: !448)
!541 = !DILocation(line: 68, column: 24, scope: !448, atomGroup: 15, atomRank: 1)
!542 = !DILocation(line: 69, column: 28, scope: !448)
!543 = !DILocation(line: 69, column: 34, scope: !448)
!544 = !DILocation(line: 69, column: 38, scope: !448, atomGroup: 16, atomRank: 2)
!545 = !DILocation(line: 69, column: 5, scope: !448)
!546 = !DILocation(line: 69, column: 24, scope: !448, atomGroup: 16, atomRank: 1)
!547 = !DILocation(line: 70, column: 28, scope: !448)
!548 = !DILocation(line: 70, column: 34, scope: !448)
!549 = !DILocation(line: 70, column: 38, scope: !448, atomGroup: 17, atomRank: 2)
!550 = !DILocation(line: 70, column: 5, scope: !448)
!551 = !DILocation(line: 70, column: 24, scope: !448, atomGroup: 17, atomRank: 1)
!552 = !DILocation(line: 71, column: 27, scope: !448)
!553 = !DILocation(line: 71, column: 33, scope: !448)
!554 = !DILocation(line: 71, column: 37, scope: !448, atomGroup: 18, atomRank: 2)
!555 = !DILocation(line: 71, column: 5, scope: !448)
!556 = !DILocation(line: 71, column: 23, scope: !448, atomGroup: 18, atomRank: 1)
!557 = !DILocation(line: 72, column: 28, scope: !448)
!558 = !DILocation(line: 72, column: 34, scope: !448)
!559 = !DILocation(line: 72, column: 38, scope: !448, atomGroup: 19, atomRank: 2)
!560 = !DILocation(line: 72, column: 5, scope: !448)
!561 = !DILocation(line: 72, column: 24, scope: !448, atomGroup: 19, atomRank: 1)
!562 = !DILocation(line: 73, column: 28, scope: !448)
!563 = !DILocation(line: 73, column: 34, scope: !448)
!564 = !DILocation(line: 73, column: 38, scope: !448, atomGroup: 20, atomRank: 2)
!565 = !DILocation(line: 73, column: 5, scope: !448)
!566 = !DILocation(line: 73, column: 24, scope: !448, atomGroup: 20, atomRank: 1)
!567 = !DILocation(line: 74, column: 28, scope: !448)
!568 = !DILocation(line: 74, column: 34, scope: !448)
!569 = !DILocation(line: 74, column: 38, scope: !448, atomGroup: 21, atomRank: 2)
!570 = !DILocation(line: 74, column: 5, scope: !448)
!571 = !DILocation(line: 74, column: 24, scope: !448, atomGroup: 21, atomRank: 1)
!572 = !DILocation(line: 75, column: 28, scope: !448)
!573 = !DILocation(line: 75, column: 34, scope: !448)
!574 = !DILocation(line: 75, column: 38, scope: !448, atomGroup: 22, atomRank: 2)
!575 = !DILocation(line: 75, column: 5, scope: !448)
!576 = !DILocation(line: 75, column: 24, scope: !448, atomGroup: 22, atomRank: 1)
!577 = !DILocation(line: 76, column: 28, scope: !448)
!578 = !DILocation(line: 76, column: 34, scope: !448)
!579 = !DILocation(line: 76, column: 38, scope: !448, atomGroup: 23, atomRank: 2)
!580 = !DILocation(line: 76, column: 5, scope: !448)
!581 = !DILocation(line: 76, column: 24, scope: !448, atomGroup: 23, atomRank: 1)
!582 = !DILocation(line: 77, column: 28, scope: !448)
!583 = !DILocation(line: 77, column: 34, scope: !448)
!584 = !DILocation(line: 77, column: 38, scope: !448, atomGroup: 24, atomRank: 2)
!585 = !DILocation(line: 77, column: 5, scope: !448)
!586 = !DILocation(line: 77, column: 24, scope: !448, atomGroup: 24, atomRank: 1)
!587 = !DILocation(line: 78, column: 28, scope: !448)
!588 = !DILocation(line: 78, column: 34, scope: !448)
!589 = !DILocation(line: 78, column: 38, scope: !448, atomGroup: 25, atomRank: 2)
!590 = !DILocation(line: 78, column: 5, scope: !448)
!591 = !DILocation(line: 78, column: 24, scope: !448, atomGroup: 25, atomRank: 1)
!592 = !DILocation(line: 79, column: 28, scope: !448)
!593 = !DILocation(line: 79, column: 34, scope: !448)
!594 = !DILocation(line: 79, column: 38, scope: !448, atomGroup: 26, atomRank: 2)
!595 = !DILocation(line: 79, column: 5, scope: !448)
!596 = !DILocation(line: 79, column: 24, scope: !448, atomGroup: 26, atomRank: 1)
!597 = !DILocation(line: 80, column: 28, scope: !448)
!598 = !DILocation(line: 80, column: 34, scope: !448)
!599 = !DILocation(line: 80, column: 38, scope: !448, atomGroup: 27, atomRank: 2)
!600 = !DILocation(line: 80, column: 5, scope: !448)
!601 = !DILocation(line: 80, column: 24, scope: !448, atomGroup: 27, atomRank: 1)
!602 = !DILocation(line: 81, column: 28, scope: !448)
!603 = !DILocation(line: 81, column: 34, scope: !448)
!604 = !DILocation(line: 81, column: 38, scope: !448, atomGroup: 28, atomRank: 2)
!605 = !DILocation(line: 81, column: 5, scope: !448)
!606 = !DILocation(line: 81, column: 24, scope: !448, atomGroup: 28, atomRank: 1)
!607 = !DILocation(line: 82, column: 28, scope: !448)
!608 = !DILocation(line: 82, column: 34, scope: !448)
!609 = !DILocation(line: 82, column: 38, scope: !448, atomGroup: 29, atomRank: 2)
!610 = !DILocation(line: 82, column: 5, scope: !448)
!611 = !DILocation(line: 82, column: 24, scope: !448, atomGroup: 29, atomRank: 1)
!612 = !DILocation(line: 83, column: 28, scope: !448)
!613 = !DILocation(line: 83, column: 34, scope: !448)
!614 = !DILocation(line: 83, column: 38, scope: !448, atomGroup: 30, atomRank: 2)
!615 = !DILocation(line: 83, column: 5, scope: !448)
!616 = !DILocation(line: 83, column: 24, scope: !448, atomGroup: 30, atomRank: 1)
!617 = !DILocation(line: 84, column: 28, scope: !448)
!618 = !DILocation(line: 84, column: 34, scope: !448)
!619 = !DILocation(line: 84, column: 38, scope: !448, atomGroup: 31, atomRank: 2)
!620 = !DILocation(line: 84, column: 5, scope: !448)
!621 = !DILocation(line: 84, column: 24, scope: !448, atomGroup: 31, atomRank: 1)
!622 = !DILocation(line: 85, column: 28, scope: !448)
!623 = !DILocation(line: 85, column: 34, scope: !448)
!624 = !DILocation(line: 85, column: 38, scope: !448, atomGroup: 32, atomRank: 2)
!625 = !DILocation(line: 85, column: 5, scope: !448)
!626 = !DILocation(line: 85, column: 24, scope: !448, atomGroup: 32, atomRank: 1)
!627 = !DILocation(line: 86, column: 27, scope: !448)
!628 = !DILocation(line: 86, column: 33, scope: !448)
!629 = !DILocation(line: 86, column: 37, scope: !448, atomGroup: 33, atomRank: 2)
!630 = !DILocation(line: 86, column: 5, scope: !448)
!631 = !DILocation(line: 86, column: 23, scope: !448, atomGroup: 33, atomRank: 1)
!632 = !DILocation(line: 87, column: 27, scope: !448)
!633 = !DILocation(line: 87, column: 33, scope: !448)
!634 = !DILocation(line: 87, column: 37, scope: !448, atomGroup: 34, atomRank: 2)
!635 = !DILocation(line: 87, column: 5, scope: !448)
!636 = !DILocation(line: 87, column: 23, scope: !448, atomGroup: 34, atomRank: 1)
!637 = !DILocation(line: 88, column: 28, scope: !448)
!638 = !DILocation(line: 88, column: 34, scope: !448)
!639 = !DILocation(line: 88, column: 38, scope: !448, atomGroup: 35, atomRank: 2)
!640 = !DILocation(line: 88, column: 5, scope: !448)
!641 = !DILocation(line: 88, column: 24, scope: !448, atomGroup: 35, atomRank: 1)
!642 = !DILocation(line: 89, column: 28, scope: !448)
!643 = !DILocation(line: 89, column: 34, scope: !448)
!644 = !DILocation(line: 89, column: 38, scope: !448, atomGroup: 36, atomRank: 2)
!645 = !DILocation(line: 89, column: 5, scope: !448)
!646 = !DILocation(line: 89, column: 24, scope: !448, atomGroup: 36, atomRank: 1)
!647 = !DILocation(line: 90, column: 27, scope: !448)
!648 = !DILocation(line: 90, column: 33, scope: !448)
!649 = !DILocation(line: 90, column: 37, scope: !448, atomGroup: 37, atomRank: 2)
!650 = !DILocation(line: 90, column: 5, scope: !448)
!651 = !DILocation(line: 90, column: 23, scope: !448, atomGroup: 37, atomRank: 1)
!652 = !DILocation(line: 91, column: 27, scope: !448)
!653 = !DILocation(line: 91, column: 33, scope: !448)
!654 = !DILocation(line: 91, column: 37, scope: !448, atomGroup: 38, atomRank: 2)
!655 = !DILocation(line: 91, column: 5, scope: !448)
!656 = !DILocation(line: 91, column: 23, scope: !448, atomGroup: 38, atomRank: 1)
!657 = !DILocation(line: 92, column: 28, scope: !448)
!658 = !DILocation(line: 92, column: 34, scope: !448)
!659 = !DILocation(line: 92, column: 38, scope: !448, atomGroup: 39, atomRank: 2)
!660 = !DILocation(line: 92, column: 5, scope: !448)
!661 = !DILocation(line: 92, column: 24, scope: !448, atomGroup: 39, atomRank: 1)
!662 = !DILocation(line: 93, column: 28, scope: !448)
!663 = !DILocation(line: 93, column: 34, scope: !448)
!664 = !DILocation(line: 93, column: 38, scope: !448, atomGroup: 40, atomRank: 2)
!665 = !DILocation(line: 93, column: 5, scope: !448)
!666 = !DILocation(line: 93, column: 24, scope: !448, atomGroup: 40, atomRank: 1)
!667 = !DILocation(line: 94, column: 28, scope: !448)
!668 = !DILocation(line: 94, column: 34, scope: !448)
!669 = !DILocation(line: 94, column: 38, scope: !448, atomGroup: 41, atomRank: 2)
!670 = !DILocation(line: 94, column: 5, scope: !448)
!671 = !DILocation(line: 94, column: 24, scope: !448, atomGroup: 41, atomRank: 1)
!672 = !DILocation(line: 95, column: 27, scope: !448)
!673 = !DILocation(line: 95, column: 33, scope: !448)
!674 = !DILocation(line: 95, column: 37, scope: !448, atomGroup: 42, atomRank: 2)
!675 = !DILocation(line: 95, column: 5, scope: !448)
!676 = !DILocation(line: 95, column: 23, scope: !448, atomGroup: 42, atomRank: 1)
!677 = !DILocation(line: 96, column: 27, scope: !448)
!678 = !DILocation(line: 96, column: 33, scope: !448)
!679 = !DILocation(line: 96, column: 37, scope: !448, atomGroup: 43, atomRank: 2)
!680 = !DILocation(line: 96, column: 5, scope: !448)
!681 = !DILocation(line: 96, column: 23, scope: !448, atomGroup: 43, atomRank: 1)
!682 = !DILocation(line: 97, column: 27, scope: !448)
!683 = !DILocation(line: 97, column: 33, scope: !448)
!684 = !DILocation(line: 97, column: 37, scope: !448, atomGroup: 44, atomRank: 2)
!685 = !DILocation(line: 97, column: 5, scope: !448)
!686 = !DILocation(line: 97, column: 23, scope: !448, atomGroup: 44, atomRank: 1)
!687 = !DILocation(line: 98, column: 28, scope: !448)
!688 = !DILocation(line: 98, column: 34, scope: !448)
!689 = !DILocation(line: 98, column: 38, scope: !448, atomGroup: 45, atomRank: 2)
!690 = !DILocation(line: 98, column: 5, scope: !448)
!691 = !DILocation(line: 98, column: 24, scope: !448, atomGroup: 45, atomRank: 1)
!692 = !DILocation(line: 99, column: 28, scope: !448)
!693 = !DILocation(line: 99, column: 34, scope: !448)
!694 = !DILocation(line: 99, column: 38, scope: !448, atomGroup: 46, atomRank: 2)
!695 = !DILocation(line: 99, column: 5, scope: !448)
!696 = !DILocation(line: 99, column: 24, scope: !448, atomGroup: 46, atomRank: 1)
!697 = !DILocation(line: 100, column: 28, scope: !448)
!698 = !DILocation(line: 100, column: 34, scope: !448)
!699 = !DILocation(line: 100, column: 38, scope: !448, atomGroup: 47, atomRank: 2)
!700 = !DILocation(line: 100, column: 5, scope: !448)
!701 = !DILocation(line: 100, column: 24, scope: !448, atomGroup: 47, atomRank: 1)
!702 = !DILocation(line: 101, column: 28, scope: !448)
!703 = !DILocation(line: 101, column: 34, scope: !448)
!704 = !DILocation(line: 101, column: 38, scope: !448, atomGroup: 48, atomRank: 2)
!705 = !DILocation(line: 101, column: 5, scope: !448)
!706 = !DILocation(line: 101, column: 24, scope: !448, atomGroup: 48, atomRank: 1)
!707 = !DILocation(line: 102, column: 28, scope: !448)
!708 = !DILocation(line: 102, column: 34, scope: !448)
!709 = !DILocation(line: 102, column: 38, scope: !448, atomGroup: 49, atomRank: 2)
!710 = !DILocation(line: 102, column: 5, scope: !448)
!711 = !DILocation(line: 102, column: 24, scope: !448, atomGroup: 49, atomRank: 1)
!712 = !DILocation(line: 103, column: 28, scope: !448)
!713 = !DILocation(line: 103, column: 34, scope: !448)
!714 = !DILocation(line: 103, column: 38, scope: !448, atomGroup: 50, atomRank: 2)
!715 = !DILocation(line: 103, column: 5, scope: !448)
!716 = !DILocation(line: 103, column: 24, scope: !448, atomGroup: 50, atomRank: 1)
!717 = !DILocation(line: 104, column: 5, scope: !448)
!718 = !DILocation(line: 104, column: 24, scope: !448, atomGroup: 51, atomRank: 1)
!719 = !DILocation(line: 105, column: 5, scope: !448)
!720 = !DILocation(line: 105, column: 24, scope: !448, atomGroup: 52, atomRank: 1)
!721 = !DILocation(line: 106, column: 5, scope: !448)
!722 = !DILocation(line: 106, column: 24, scope: !448, atomGroup: 53, atomRank: 1)
!723 = !DILocation(line: 107, column: 5, scope: !448)
!724 = !DILocation(line: 107, column: 24, scope: !448, atomGroup: 54, atomRank: 1)
!725 = !DILocation(line: 108, column: 5, scope: !448)
!726 = !DILocation(line: 108, column: 24, scope: !448, atomGroup: 55, atomRank: 1)
!727 = !DILocation(line: 109, column: 19, scope: !448)
!728 = !DILocation(line: 109, column: 30, scope: !448)
!729 = !DILocation(line: 109, column: 18, scope: !448)
!730 = !DILocation(line: 109, column: 75, scope: !448)
!731 = !DILocation(line: 109, column: 84, scope: !448)
!732 = !DILocation(line: 109, column: 135, scope: !448)
!733 = !DILocation(line: 109, column: 80, scope: !448)
!734 = !DILocation(line: 109, column: 40, scope: !448)
!735 = !DILocation(line: 109, column: 154, scope: !448)
!736 = !DILocation(line: 109, column: 143, scope: !448)
!737 = !DILocation(line: 109, column: 5, scope: !448)
!738 = !DILocation(line: 110, column: 17, scope: !448)
!739 = !DILocation(line: 110, column: 28, scope: !448)
!740 = !DILocation(line: 110, column: 16, scope: !448)
!741 = !DILocation(line: 110, column: 5, scope: !448)
!742 = !DILocation(line: 111, column: 24, scope: !448)
!743 = !DILocation(line: 111, column: 36, scope: !448, atomGroup: 56, atomRank: 2)
!744 = !DILocation(line: 111, column: 5, scope: !448)
!745 = !DILocation(line: 111, column: 16, scope: !448)
!746 = !DILocation(line: 111, column: 22, scope: !448, atomGroup: 56, atomRank: 1)
!747 = !DILocation(line: 112, column: 62, scope: !448)
!748 = !DILocation(line: 112, column: 73, scope: !448)
!749 = !DILocation(line: 112, column: 82, scope: !448)
!750 = !DILocation(line: 112, column: 133, scope: !448)
!751 = !DILocation(line: 112, column: 78, scope: !448, atomGroup: 57, atomRank: 2)
!752 = !DILocation(line: 112, column: 9, scope: !448, atomGroup: 57, atomRank: 1)
!753 = distinct !DIAssignID()
!754 = !DILocation(line: 112, column: 167, scope: !448)
!755 = !DILocation(line: 112, column: 141, scope: !448)
!756 = !DILocation(line: 113, column: 42, scope: !448)
!757 = !DILocation(line: 113, column: 53, scope: !448)
!758 = !DILocation(line: 113, column: 62, scope: !448)
!759 = !DILocation(line: 113, column: 113, scope: !448)
!760 = !DILocation(line: 113, column: 58, scope: !448)
!761 = !DILocation(line: 113, column: 18, scope: !448)
!762 = !DILocation(line: 113, column: 121, scope: !448)
!763 = !DILocation(line: 113, column: 5, scope: !448)
!764 = !DILocation(line: 114, column: 5, scope: !448)
!765 = !DILocation(line: 115, column: 47, scope: !448)
!766 = !DILocation(line: 115, column: 58, scope: !448)
!767 = !DILocation(line: 115, column: 67, scope: !448)
!768 = !DILocation(line: 115, column: 119, scope: !448)
!769 = !DILocation(line: 115, column: 63, scope: !448, atomGroup: 58, atomRank: 2)
!770 = !DILocation(line: 115, column: 16, scope: !448)
!771 = !DILocation(line: 115, column: 21, scope: !448, atomGroup: 58, atomRank: 1)
!772 = !DILocation(line: 116, column: 52, scope: !448)
!773 = !DILocation(line: 116, column: 63, scope: !448)
!774 = !DILocation(line: 116, column: 72, scope: !448)
!775 = !DILocation(line: 116, column: 124, scope: !448)
!776 = !DILocation(line: 116, column: 68, scope: !448, atomGroup: 59, atomRank: 2)
!777 = !DILocation(line: 116, column: 16, scope: !448)
!778 = !DILocation(line: 116, column: 26, scope: !448, atomGroup: 59, atomRank: 1)
!779 = !DILocation(line: 117, column: 51, scope: !448)
!780 = !DILocation(line: 117, column: 62, scope: !448)
!781 = !DILocation(line: 117, column: 71, scope: !448)
!782 = !DILocation(line: 117, column: 123, scope: !448)
!783 = !DILocation(line: 117, column: 67, scope: !448, atomGroup: 60, atomRank: 2)
!784 = !DILocation(line: 117, column: 16, scope: !448)
!785 = !DILocation(line: 117, column: 25, scope: !448, atomGroup: 60, atomRank: 1)
!786 = !DILocation(line: 119, column: 23, scope: !787)
!787 = distinct !DILexicalBlock(scope: !788, file: !108, line: 118, column: 29)
!788 = distinct !DILexicalBlock(scope: !448, file: !108, line: 118, column: 5)
!789 = !DILocation(line: 119, column: 34, scope: !787)
!790 = !DILocation(line: 119, column: 22, scope: !787)
!791 = !DILocation(line: 119, column: 53, scope: !787)
!792 = !DILocation(line: 119, column: 42, scope: !787)
!793 = !DILocation(line: 119, column: 9, scope: !787)
!794 = !DILocation(line: 120, column: 27, scope: !787)
!795 = !DILocation(line: 120, column: 38, scope: !787)
!796 = !DILocation(line: 120, column: 26, scope: !787)
!797 = !DILocation(line: 120, column: 9, scope: !787)
!798 = !DILocation(line: 122, column: 19, scope: !448)
!799 = !DILocation(line: 122, column: 30, scope: !448)
!800 = !DILocation(line: 122, column: 18, scope: !448)
!801 = !DILocation(line: 122, column: 50, scope: !448)
!802 = !DILocation(line: 122, column: 39, scope: !448)
!803 = !DILocation(line: 122, column: 5, scope: !448)
!804 = !DILocation(line: 123, column: 23, scope: !448)
!805 = !DILocation(line: 123, column: 34, scope: !448)
!806 = !DILocation(line: 123, column: 22, scope: !448)
!807 = !DILocation(line: 123, column: 5, scope: !448)
!808 = !DILocation(line: 124, column: 29, scope: !448)
!809 = !DILocation(line: 124, column: 40, scope: !448)
!810 = !DILocation(line: 124, column: 28, scope: !448)
!811 = !DILocation(line: 124, column: 5, scope: !448)
!812 = !DILocation(line: 125, column: 51, scope: !448)
!813 = !DILocation(line: 125, column: 62, scope: !448)
!814 = !DILocation(line: 125, column: 71, scope: !448)
!815 = !DILocation(line: 125, column: 123, scope: !448)
!816 = !DILocation(line: 125, column: 67, scope: !448, atomGroup: 66, atomRank: 2)
!817 = !DILocation(line: 125, column: 16, scope: !448)
!818 = !DILocation(line: 125, column: 25, scope: !448, atomGroup: 66, atomRank: 1)
!819 = !DILocation(line: 126, column: 5, scope: !448)
!820 = !DILocation(line: 126, column: 16, scope: !448)
!821 = !DILocation(line: 126, column: 26, scope: !448, atomGroup: 67, atomRank: 1)
!822 = !DILocation(line: 127, column: 5, scope: !448)
!823 = !DILocation(line: 127, column: 16, scope: !448)
!824 = !DILocation(line: 127, column: 21, scope: !448, atomGroup: 68, atomRank: 1)
!825 = !DILocation(line: 128, column: 5, scope: !448)
!826 = !DILocation(line: 128, column: 16, scope: !448)
!827 = !DILocation(line: 128, column: 22, scope: !448, atomGroup: 69, atomRank: 1)
!828 = !DILocation(line: 129, column: 5, scope: !448)
!829 = !DILocation(line: 129, column: 16, scope: !448)
!830 = !DILocation(line: 129, column: 25, scope: !448, atomGroup: 70, atomRank: 1)
!831 = !DILocation(line: 130, column: 5, scope: !448)
!832 = !DILocation(line: 130, column: 16, scope: !448)
!833 = !DILocation(line: 130, column: 25, scope: !448, atomGroup: 71, atomRank: 1)
!834 = !DILocation(line: 131, column: 5, scope: !448)
!835 = !DILocation(line: 131, column: 16, scope: !448)
!836 = !DILocation(line: 131, column: 22, scope: !448, atomGroup: 72, atomRank: 1)
!837 = !DILocation(line: 132, column: 5, scope: !448)
!838 = !DILocation(line: 132, column: 16, scope: !448)
!839 = !DILocation(line: 132, column: 24, scope: !448, atomGroup: 73, atomRank: 1)
!840 = !DILocation(line: 133, column: 5, scope: !448)
!841 = !DILocation(line: 133, column: 16, scope: !448)
!842 = !DILocation(line: 133, column: 21, scope: !448, atomGroup: 74, atomRank: 1)
!843 = !DILocation(line: 134, column: 54, scope: !448)
!844 = !DILocation(line: 134, column: 66, scope: !448)
!845 = !DILocation(line: 134, column: 66, scope: !448, atomGroup: 75, atomRank: 2)
!846 = !DILocation(line: 134, column: 5, scope: !448)
!847 = !DILocation(line: 134, column: 16, scope: !448)
!848 = !DILocation(line: 134, column: 21, scope: !448, atomGroup: 75, atomRank: 1)
!849 = !DILocation(line: 135, column: 40, scope: !448)
!850 = !DILocation(line: 135, column: 51, scope: !448)
!851 = !DILocation(line: 135, column: 39, scope: !448)
!852 = !DILocation(line: 135, column: 70, scope: !448)
!853 = !DILocation(line: 135, column: 58, scope: !448)
!854 = !DILocation(line: 135, column: 23, scope: !448, atomGroup: 76, atomRank: 2)
!855 = !DILocation(line: 135, column: 5, scope: !448)
!856 = !DILocation(line: 135, column: 16, scope: !448)
!857 = !DILocation(line: 135, column: 21, scope: !448, atomGroup: 76, atomRank: 1)
!858 = !DILocation(line: 136, column: 24, scope: !448)
!859 = !DILocation(line: 136, column: 35, scope: !448)
!860 = !DILocation(line: 136, column: 57, scope: !448)
!861 = !DILocation(line: 136, column: 45, scope: !448)
!862 = !DILocation(line: 136, column: 5, scope: !448)
!863 = !DILocation(line: 137, column: 33, scope: !448)
!864 = !DILocation(line: 137, column: 44, scope: !448)
!865 = !DILocation(line: 137, column: 32, scope: !448)
!866 = !DILocation(line: 137, column: 12, scope: !448, atomGroup: 77, atomRank: 2)
!867 = !DILocation(line: 138, column: 9, scope: !868)
!868 = distinct !DILexicalBlock(scope: !448, file: !108, line: 138, column: 9)
!869 = !DILocation(line: 138, column: 20, scope: !868)
!870 = !DILocation(line: 138, column: 25, scope: !868, atomGroup: 78, atomRank: 2)
!871 = !DILocation(line: 138, column: 25, scope: !868, atomGroup: 78, atomRank: 1)
!872 = !DILocation(line: 140, column: 60, scope: !873)
!873 = distinct !DILexicalBlock(scope: !868, file: !108, line: 138, column: 31)
!874 = !DILocation(line: 140, column: 72, scope: !873)
!875 = !DILocation(line: 140, column: 72, scope: !873, atomGroup: 79, atomRank: 2)
!876 = !DILocation(line: 140, column: 20, scope: !873)
!877 = !DILocation(line: 140, column: 27, scope: !873, atomGroup: 79, atomRank: 1)
!878 = !DILocation(line: 141, column: 9, scope: !873)
!879 = !DILocation(line: 142, column: 13, scope: !880)
!880 = distinct !DILexicalBlock(scope: !873, file: !108, line: 142, column: 13)
!881 = !DILocation(line: 142, column: 24, scope: !880)
!882 = !DILocation(line: 142, column: 29, scope: !880, atomGroup: 80, atomRank: 2)
!883 = !DILocation(line: 142, column: 29, scope: !880, atomGroup: 80, atomRank: 1)
!884 = !DILocation(line: 143, column: 65, scope: !885)
!885 = distinct !DILexicalBlock(scope: !880, file: !108, line: 142, column: 35)
!886 = !DILocation(line: 143, column: 91, scope: !885)
!887 = !DILocation(line: 143, column: 79, scope: !885)
!888 = !DILocation(line: 143, column: 36, scope: !885, atomGroup: 81, atomRank: 2)
!889 = !DILocation(line: 143, column: 13, scope: !885)
!890 = !DILocation(line: 143, column: 24, scope: !885)
!891 = !DILocation(line: 143, column: 34, scope: !885, atomGroup: 81, atomRank: 1)
!892 = !DILocation(line: 144, column: 44, scope: !893)
!893 = distinct !DILexicalBlock(scope: !885, file: !108, line: 144, column: 17)
!894 = !DILocation(line: 144, column: 55, scope: !893)
!895 = !DILocation(line: 0, scope: !410, inlinedAt: !896)
!896 = distinct !DILocation(line: 144, column: 17, scope: !893)
!897 = !DILocation(line: 32, column: 5, scope: !410, inlinedAt: !896)
!898 = !DILocation(line: 32, column: 16, scope: !410, inlinedAt: !896)
!899 = !DILocation(line: 32, column: 39, scope: !410, inlinedAt: !896, atomGroup: 2, atomRank: 1)
!900 = !DILocation(line: 34, column: 34, scope: !422, inlinedAt: !896)
!901 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 6, atomRank: 2)
!902 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 6, atomRank: 1)
!903 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896)
!904 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 125, atomRank: 2)
!905 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 125, atomRank: 1)
!906 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 129, atomRank: 2)
!907 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 129, atomRank: 1)
!908 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 133, atomRank: 2)
!909 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 133, atomRank: 1)
!910 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 137, atomRank: 2)
!911 = !DILocation(line: 34, column: 13, scope: !422, inlinedAt: !896, atomGroup: 137, atomRank: 1)
!912 = !DILocation(line: 38, column: 15, scope: !437, inlinedAt: !896, atomGroup: 10, atomRank: 2)
!913 = !DILocation(line: 38, column: 20, scope: !437, inlinedAt: !896, atomGroup: 10, atomRank: 1)
!914 = !DILocation(line: 38, column: 36, scope: !437, inlinedAt: !896)
!915 = !DILocation(line: 38, column: 43, scope: !437, inlinedAt: !896)
!916 = !DILocation(line: 38, column: 43, scope: !437, inlinedAt: !896, atomGroup: 11, atomRank: 2)
!917 = !DILocation(line: 38, column: 20, scope: !437, inlinedAt: !896, atomGroup: 11, atomRank: 1)
!918 = !DILocation(line: 39, column: 27, scope: !444, inlinedAt: !896, atomGroup: 12, atomRank: 2)
!919 = !DILocation(line: 39, column: 27, scope: !444, inlinedAt: !896, atomGroup: 12, atomRank: 1)
!920 = !DILocation(line: 145, column: 30, scope: !921)
!921 = distinct !DILexicalBlock(scope: !893, file: !108, line: 144, column: 64)
!922 = !DILocation(line: 145, column: 17, scope: !921)
!923 = !DILocation(line: 146, column: 17, scope: !921)
!924 = !DILocation(line: 146, column: 28, scope: !921)
!925 = !DILocation(line: 146, column: 36, scope: !921, atomGroup: 83, atomRank: 1)
!926 = !DILocation(line: 147, column: 13, scope: !921)
!927 = !DILocation(line: 151, column: 9, scope: !928)
!928 = distinct !DILexicalBlock(scope: !868, file: !108, line: 149, column: 12)
!929 = !DILocation(line: 152, column: 13, scope: !930)
!930 = distinct !DILexicalBlock(scope: !928, file: !108, line: 152, column: 13)
!931 = !DILocation(line: 152, column: 24, scope: !930)
!932 = !DILocation(line: 152, column: 29, scope: !930, atomGroup: 84, atomRank: 2)
!933 = !DILocation(line: 152, column: 34, scope: !930, atomGroup: 84, atomRank: 1)
!934 = !DILocation(line: 152, column: 37, scope: !930)
!935 = !DILocation(line: 152, column: 48, scope: !930)
!936 = !DILocation(line: 152, column: 53, scope: !930, atomGroup: 85, atomRank: 2)
!937 = !DILocation(line: 152, column: 58, scope: !930, atomGroup: 85, atomRank: 1)
!938 = !DILocation(line: 152, column: 93, scope: !930)
!939 = !DILocation(line: 152, column: 105, scope: !930)
!940 = !DILocation(line: 152, column: 115, scope: !930)
!941 = !DILocation(line: 152, column: 115, scope: !930, atomGroup: 86, atomRank: 2)
!942 = !DILocation(line: 152, column: 58, scope: !930, atomGroup: 86, atomRank: 1)
!943 = !DILocation(line: 153, column: 24, scope: !944)
!944 = distinct !DILexicalBlock(scope: !930, file: !108, line: 152, column: 121)
!945 = !DILocation(line: 153, column: 32, scope: !944, atomGroup: 87, atomRank: 1)
!946 = !DILocation(line: 154, column: 26, scope: !944)
!947 = !DILocation(line: 154, column: 13, scope: !944)
!948 = !DILocation(line: 155, column: 9, scope: !944)
!949 = !DILocation(line: 157, column: 1, scope: !448)
!950 = !DILocation(line: 157, column: 1, scope: !448, atomGroup: 88, atomRank: 1)
!951 = !DISubprogram(name: "Heap_Alloc", scope: !39, file: !39, line: 90, type: !952, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!952 = !DISubroutineType(types: !953)
!953 = !{!954, !44, !32, !44, !44}
!954 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!955 = !DISubprogram(name: "memset", scope: !39, file: !39, line: 88, type: !956, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!956 = !DISubroutineType(types: !957)
!957 = !{!954, !954, !44, !32}
!958 = !DISubprogram(name: "Sprite_Unpack", scope: !39, file: !39, line: 92, type: !959, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!959 = !DISubroutineType(types: !960)
!960 = !{!954, !954, !954, !961}
!961 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!962 = !DISubprogram(name: "Res_RelocateOffsets", scope: !39, file: !39, line: 94, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!963 = !DISubroutineType(types: !964)
!964 = !{null, !954, !954, !954}
!965 = !DISubprogram(name: "Flash_Create", scope: !39, file: !39, line: 99, type: !966, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!966 = !DISubroutineType(types: !967)
!967 = !{null, !968, !954, !954}
!968 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 64)
!969 = !DISubprogram(name: "Flash_Play", scope: !39, file: !39, line: 103, type: !970, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!970 = !DISubroutineType(types: !971)
!971 = !{null, !968, !44}
!972 = !DISubprogram(name: "Rand_Libc", scope: !51, file: !51, line: 25, type: !973, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!973 = !DISubroutineType(types: !974)
!974 = !{!44}
!975 = !DISubprogram(name: "IconWin_Init", scope: !39, file: !39, line: 121, type: !976, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!976 = !DISubroutineType(types: !977)
!977 = !{null, !954, !954}
!978 = !DISubprogram(name: "IconWin_Open", scope: !39, file: !39, line: 122, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!979 = !DISubprogram(name: "TextBox_Init", scope: !51, file: !51, line: 26, type: !980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!980 = !DISubroutineType(types: !981)
!981 = !{null, !982, !954, !32}
!982 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !313, size: 64)
!983 = !DISubprogram(name: "TextBox_SetUnk50", scope: !51, file: !51, line: 27, type: !984, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!984 = !DISubroutineType(types: !985)
!985 = !{null, !982, !44}
!986 = !DISubprogram(name: "TextBox_SetLineOffsets", scope: !51, file: !51, line: 29, type: !987, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!987 = !DISubroutineType(types: !988)
!988 = !{null, !982, !44, !44, !44, !44, !44}
!989 = !DISubprogram(name: "UbScore_Fill", scope: !51, file: !51, line: 241, type: !990, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!990 = !DISubroutineType(types: !991)
!991 = !{!44, !44, !992, !961}
!992 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !369, size: 64)
!993 = !DISubprogram(name: "UbScore_CalcPoints", scope: !51, file: !51, line: 242, type: !994, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!994 = !DISubroutineType(types: !995)
!995 = !{null, !954, !992}
!996 = !DISubprogram(name: "UbScore_CalcRank", scope: !51, file: !51, line: 243, type: !997, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!997 = !DISubroutineType(types: !998)
!998 = !{!44, !44, !992}
!999 = !DISubprogram(name: "IconWin_SetIcon", scope: !51, file: !51, line: 34, type: !449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1000 = !DISubprogram(name: "UbScore_SaveBestC", scope: !51, file: !51, line: 244, type: !1001, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1001 = !DISubroutineType(types: !1002)
!1002 = !{!44, !44, !44, !992}
!1003 = !DISubprogram(name: "Save_AddItem", scope: !51, file: !51, line: 35, type: !449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1004 = !DISubprogram(name: "UbScore_GetRewardItem", scope: !51, file: !51, line: 240, type: !411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1005 = distinct !DISubprogram(name: "UbResult_Term", scope: !108, file: !108, line: 160, type: !242, scopeLine: 160, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1006, keyInstructions: true)
!1006 = !{!1007}
!1007 = !DILocalVariable(name: "i", scope: !1005, file: !108, line: 161, type: !44)
!1008 = !DILocation(line: 163, column: 5, scope: !1005)
!1009 = !DILocation(line: 0, scope: !1005)
!1010 = !DILocation(line: 165, column: 24, scope: !1011)
!1011 = distinct !DILexicalBlock(scope: !1012, file: !108, line: 164, column: 29)
!1012 = distinct !DILexicalBlock(scope: !1005, file: !108, line: 164, column: 5)
!1013 = !DILocation(line: 165, column: 35, scope: !1011)
!1014 = !DILocation(line: 165, column: 23, scope: !1011)
!1015 = !DILocation(line: 165, column: 9, scope: !1011)
!1016 = !DILocation(line: 167, column: 9, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !1005, file: !108, line: 167, column: 9)
!1018 = !DILocation(line: 167, column: 20, scope: !1017)
!1019 = !DILocation(line: 167, column: 24, scope: !1017, atomGroup: 6, atomRank: 2)
!1020 = !DILocation(line: 167, column: 24, scope: !1017, atomGroup: 6, atomRank: 1)
!1021 = !DILocation(line: 168, column: 19, scope: !1022)
!1022 = distinct !DILexicalBlock(scope: !1017, file: !108, line: 167, column: 30)
!1023 = !DILocation(line: 168, column: 9, scope: !1022)
!1024 = !DILocation(line: 169, column: 9, scope: !1022)
!1025 = !DILocation(line: 169, column: 20, scope: !1022)
!1026 = !DILocation(line: 169, column: 24, scope: !1022, atomGroup: 7, atomRank: 1)
!1027 = !DILocation(line: 171, column: 9, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !1005, file: !108, line: 171, column: 9)
!1029 = !DILocation(line: 170, column: 5, scope: !1022)
!1030 = !DILocation(line: 171, column: 19, scope: !1028, atomGroup: 8, atomRank: 2)
!1031 = !DILocation(line: 171, column: 19, scope: !1028, atomGroup: 8, atomRank: 1)
!1032 = !DILocation(line: 172, column: 19, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1028, file: !108, line: 171, column: 25)
!1034 = !DILocation(line: 172, column: 9, scope: !1033)
!1035 = !DILocation(line: 173, column: 19, scope: !1033, atomGroup: 9, atomRank: 1)
!1036 = !DILocation(line: 174, column: 5, scope: !1033)
!1037 = !DILocation(line: 175, column: 1, scope: !1005, atomGroup: 10, atomRank: 1)
!1038 = !DISubprogram(name: "IconWin_Term", scope: !39, file: !39, line: 125, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1039 = !DISubprogram(name: "Flash_Destroy", scope: !39, file: !39, line: 100, type: !1040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1040 = !DISubroutineType(types: !1041)
!1041 = !{null, !968}
!1042 = !DISubprogram(name: "Heap_Free", scope: !39, file: !39, line: 91, type: !1043, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1043 = !DISubroutineType(types: !1044)
!1044 = !{null, !954}
!1045 = distinct !DISubprogram(name: "UbResult_Draw", scope: !108, file: !108, line: 178, type: !242, scopeLine: 178, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1046, keyInstructions: true)
!1046 = !{!1047, !1053, !1062, !1066, !1068, !1069}
!1047 = !DILocalVariable(name: "ref", scope: !1045, file: !108, line: 179, type: !1048)
!1048 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !39, line: 35, baseType: !1049)
!1049 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !39, line: 32, size: 64, elements: !1050)
!1050 = !{!1051, !1052}
!1051 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1049, file: !39, line: 33, baseType: !44, size: 32)
!1052 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !1049, file: !39, line: 34, baseType: !44, size: 32, offset: 32)
!1053 = !DILocalVariable(name: "uv", scope: !1045, file: !108, line: 180, type: !1054)
!1054 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !39, line: 44, baseType: !1055)
!1055 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !39, line: 38, size: 160, elements: !1056)
!1056 = !{!1057, !1058, !1059, !1060, !1061}
!1057 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !1055, file: !39, line: 39, baseType: !44, size: 32)
!1058 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !1055, file: !39, line: 40, baseType: !44, size: 32, offset: 32)
!1059 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !1055, file: !39, line: 41, baseType: !44, size: 32, offset: 64)
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !1055, file: !39, line: 42, baseType: !44, size: 32, offset: 96)
!1061 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1055, file: !39, line: 43, baseType: !44, size: 32, offset: 128)
!1062 = !DILocalVariable(name: "name", scope: !1045, file: !108, line: 181, type: !1063)
!1063 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 512, elements: !1064)
!1064 = !{!1065}
!1065 = !DISubrange(count: 64)
!1066 = !DILocalVariable(name: "flash", scope: !1045, file: !108, line: 182, type: !1067)
!1067 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 32)
!1068 = !DILocalVariable(name: "i", scope: !1045, file: !108, line: 183, type: !44)
!1069 = !DILocalVariable(name: "item", scope: !1045, file: !108, line: 184, type: !44)
!1070 = distinct !DIAssignID()
!1071 = !DILocation(line: 0, scope: !1045)
!1072 = distinct !DIAssignID()
!1073 = distinct !DIAssignID()
!1074 = !DILocation(line: 179, column: 5, scope: !1045)
!1075 = !DILocation(line: 180, column: 5, scope: !1045)
!1076 = !DILocation(line: 181, column: 5, scope: !1045)
!1077 = !DILocation(line: 186, column: 24, scope: !1045)
!1078 = !DILocation(line: 186, column: 35, scope: !1045)
!1079 = !DILocation(line: 186, column: 5, scope: !1045)
!1080 = !DILocation(line: 187, column: 14, scope: !1045)
!1081 = !DILocation(line: 187, column: 25, scope: !1045)
!1082 = !DILocation(line: 188, column: 21, scope: !1045)
!1083 = !DILocation(line: 188, column: 5, scope: !1045)
!1084 = !DILocation(line: 189, column: 35, scope: !1045)
!1085 = !DILocation(line: 189, column: 46, scope: !1045)
!1086 = !DILocation(line: 189, column: 34, scope: !1045)
!1087 = !DILocation(line: 189, column: 5, scope: !1045)
!1088 = !DILocation(line: 190, column: 5, scope: !1045)
!1089 = !DILocation(line: 191, column: 34, scope: !1045)
!1090 = !DILocation(line: 191, column: 45, scope: !1045)
!1091 = !DILocation(line: 191, column: 33, scope: !1045)
!1092 = !DILocation(line: 191, column: 5, scope: !1045)
!1093 = !DILocation(line: 192, column: 9, scope: !1094)
!1094 = distinct !DILexicalBlock(scope: !1045, file: !108, line: 192, column: 9)
!1095 = !DILocation(line: 192, column: 20, scope: !1094)
!1096 = !DILocation(line: 192, column: 25, scope: !1094, atomGroup: 2, atomRank: 2)
!1097 = !DILocation(line: 0, scope: !1094)
!1098 = !DILocation(line: 192, column: 25, scope: !1094, atomGroup: 2, atomRank: 1)
!1099 = !DILocation(line: 194, column: 24, scope: !1100)
!1100 = distinct !DILexicalBlock(scope: !1101, file: !108, line: 194, column: 13)
!1101 = distinct !DILexicalBlock(scope: !1094, file: !108, line: 192, column: 31)
!1102 = !DILocation(line: 194, column: 29, scope: !1100, atomGroup: 3, atomRank: 2)
!1103 = !DILocation(line: 194, column: 34, scope: !1100, atomGroup: 3, atomRank: 1)
!1104 = !DILocation(line: 194, column: 69, scope: !1100)
!1105 = !DILocation(line: 194, column: 81, scope: !1100)
!1106 = !DILocation(line: 194, column: 91, scope: !1100)
!1107 = !DILocation(line: 194, column: 91, scope: !1100, atomGroup: 4, atomRank: 2)
!1108 = !DILocation(line: 194, column: 34, scope: !1100, atomGroup: 4, atomRank: 1)
!1109 = !DILocation(line: 203, column: 11, scope: !1045, atomGroup: 5, atomRank: 1)
!1110 = distinct !DIAssignID()
!1111 = !DILocation(line: 204, column: 8, scope: !1045)
!1112 = !DILocation(line: 204, column: 11, scope: !1045, atomGroup: 6, atomRank: 1)
!1113 = distinct !DIAssignID()
!1114 = !DILocation(line: 205, column: 8, scope: !1045)
!1115 = !DILocation(line: 205, column: 11, scope: !1045, atomGroup: 7, atomRank: 1)
!1116 = distinct !DIAssignID()
!1117 = !DILocation(line: 206, column: 8, scope: !1045)
!1118 = !DILocation(line: 206, column: 11, scope: !1045, atomGroup: 8, atomRank: 1)
!1119 = distinct !DIAssignID()
!1120 = !DILocation(line: 207, column: 5, scope: !1045)
!1121 = !DILocation(line: 208, column: 5, scope: !1045)
!1122 = !DILocation(line: 209, column: 5, scope: !1045)
!1123 = !DILocation(line: 210, column: 5, scope: !1045)
!1124 = !DILocation(line: 211, column: 11, scope: !1045, atomGroup: 9, atomRank: 1)
!1125 = distinct !DIAssignID()
!1126 = !DILocation(line: 212, column: 11, scope: !1045, atomGroup: 10, atomRank: 1)
!1127 = distinct !DIAssignID()
!1128 = !DILocation(line: 213, column: 11, scope: !1045, atomGroup: 11, atomRank: 1)
!1129 = distinct !DIAssignID()
!1130 = !DILocation(line: 214, column: 11, scope: !1045, atomGroup: 12, atomRank: 1)
!1131 = distinct !DIAssignID()
!1132 = !DILocation(line: 215, column: 5, scope: !1045)
!1133 = !DILocation(line: 216, column: 5, scope: !1045)
!1134 = !DILocation(line: 217, column: 9, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !1045, file: !108, line: 217, column: 9)
!1136 = !DILocation(line: 217, column: 20, scope: !1135)
!1137 = !DILocation(line: 217, column: 25, scope: !1135, atomGroup: 13, atomRank: 2)
!1138 = !DILocation(line: 0, scope: !1135)
!1139 = !DILocation(line: 222, column: 11, scope: !1045, atomGroup: 14, atomRank: 1)
!1140 = distinct !DIAssignID()
!1141 = !DILocation(line: 223, column: 11, scope: !1045, atomGroup: 15, atomRank: 1)
!1142 = distinct !DIAssignID()
!1143 = !DILocation(line: 224, column: 11, scope: !1045, atomGroup: 16, atomRank: 1)
!1144 = distinct !DIAssignID()
!1145 = !DILocation(line: 225, column: 11, scope: !1045, atomGroup: 17, atomRank: 1)
!1146 = distinct !DIAssignID()
!1147 = !DILocation(line: 226, column: 5, scope: !1045)
!1148 = !DILocation(line: 227, column: 5, scope: !1045)
!1149 = !DILocation(line: 228, column: 9, scope: !1150)
!1150 = distinct !DILexicalBlock(scope: !1045, file: !108, line: 228, column: 9)
!1151 = !DILocation(line: 228, column: 26, scope: !1150)
!1152 = !DILocation(line: 228, column: 37, scope: !1150, atomGroup: 18, atomRank: 2)
!1153 = !DILocation(line: 228, column: 42, scope: !1150, atomGroup: 18, atomRank: 1)
!1154 = !DILocation(line: 228, column: 56, scope: !1150)
!1155 = !DILocation(line: 228, column: 74, scope: !1150)
!1156 = !DILocation(line: 228, column: 61, scope: !1150, atomGroup: 19, atomRank: 2)
!1157 = !DILocation(line: 228, column: 42, scope: !1150, atomGroup: 19, atomRank: 1)
!1158 = !DILocation(line: 0, scope: !1150)
!1159 = !DILocation(line: 233, column: 21, scope: !1160)
!1160 = distinct !DILexicalBlock(scope: !1045, file: !108, line: 233, column: 5)
!1161 = !DILocation(line: 233, column: 38, scope: !1160)
!1162 = !DILocation(line: 233, column: 19, scope: !1160, atomGroup: 154, atomRank: 1)
!1163 = !DILocation(line: 233, column: 5, scope: !1045, atomGroup: 155, atomRank: 1)
!1164 = !DILocation(line: 234, column: 47, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !1160, file: !108, line: 233, column: 54)
!1166 = !DILocation(line: 234, column: 9, scope: !1165)
!1167 = !DILocation(line: 235, column: 65, scope: !1165)
!1168 = !DILocation(line: 235, column: 82, scope: !1165)
!1169 = !DILocation(line: 235, column: 90, scope: !1165)
!1170 = !DILocation(line: 235, column: 9, scope: !1165)
!1171 = !DILocation(line: 236, column: 60, scope: !1165)
!1172 = !DILocation(line: 236, column: 85, scope: !1165)
!1173 = !DILocation(line: 236, column: 88, scope: !1165)
!1174 = !DILocation(line: 236, column: 9, scope: !1165)
!1175 = !DILocation(line: 233, column: 19, scope: !1160, atomGroup: 21, atomRank: 1)
!1176 = !DILocation(line: 233, column: 5, scope: !1045, atomGroup: 22, atomRank: 1)
!1177 = distinct !{!1177, !1178, !1179}
!1178 = !DILocation(line: 233, column: 5, scope: !1045)
!1179 = !DILocation(line: 237, column: 5, scope: !1045)
!1180 = !DILocation(line: 238, column: 5, scope: !1045)
!1181 = !DILocation(line: 239, column: 47, scope: !1182)
!1182 = distinct !DILexicalBlock(scope: !1183, file: !108, line: 238, column: 29)
!1183 = distinct !DILexicalBlock(scope: !1045, file: !108, line: 238, column: 5)
!1184 = !DILocation(line: 239, column: 9, scope: !1182)
!1185 = !DILocation(line: 240, column: 9, scope: !1182)
!1186 = !DILocation(line: 241, column: 13, scope: !1187)
!1187 = distinct !DILexicalBlock(scope: !1182, file: !108, line: 241, column: 13)
!1188 = !DILocation(line: 241, column: 24, scope: !1187)
!1189 = !DILocation(line: 241, column: 29, scope: !1187)
!1190 = !DILocation(line: 241, column: 33, scope: !1187)
!1191 = !DILocation(line: 241, column: 37, scope: !1187)
!1192 = !DILocation(line: 241, column: 61, scope: !1187)
!1193 = !DILocation(line: 241, column: 41, scope: !1187, atomGroup: 28, atomRank: 2)
!1194 = !DILocation(line: 241, column: 41, scope: !1187, atomGroup: 28, atomRank: 1)
!1195 = !DILocation(line: 242, column: 13, scope: !1196)
!1196 = distinct !DILexicalBlock(scope: !1187, file: !108, line: 241, column: 73)
!1197 = !DILocation(line: 243, column: 9, scope: !1196)
!1198 = !DILocation(line: 244, column: 13, scope: !1199)
!1199 = distinct !DILexicalBlock(scope: !1187, file: !108, line: 243, column: 16)
!1200 = !DILocation(line: 245, column: 13, scope: !1199)
!1201 = !DILocation(line: 246, column: 51, scope: !1199)
!1202 = !DILocation(line: 246, column: 68, scope: !1199)
!1203 = !DILocation(line: 246, column: 91, scope: !1199)
!1204 = !DILocation(line: 246, column: 74, scope: !1199)
!1205 = !DILocation(line: 246, column: 99, scope: !1199)
!1206 = !DILocation(line: 246, column: 105, scope: !1199)
!1207 = !DILocation(line: 247, column: 44, scope: !1199)
!1208 = !DILocation(line: 247, column: 33, scope: !1199)
!1209 = !DILocation(line: 247, column: 32, scope: !1199)
!1210 = !DILocation(line: 246, column: 13, scope: !1199)
!1211 = !DILocation(line: 248, column: 13, scope: !1199)
!1212 = !DILocation(line: 250, column: 27, scope: !1199)
!1213 = !DILocation(line: 250, column: 67, scope: !1199)
!1214 = !DILocation(line: 250, column: 50, scope: !1199)
!1215 = !DILocation(line: 250, column: 75, scope: !1199)
!1216 = !DILocation(line: 250, column: 78, scope: !1199)
!1217 = !DILocation(line: 249, column: 13, scope: !1199)
!1218 = !DILocation(line: 238, column: 19, scope: !1183, atomGroup: 26, atomRank: 1)
!1219 = !DILocation(line: 238, column: 5, scope: !1045, atomGroup: 27, atomRank: 1)
!1220 = distinct !{!1220, !1180, !1221}
!1221 = !DILocation(line: 252, column: 5, scope: !1045)
!1222 = !DILocation(line: 254, column: 15, scope: !1223, atomGroup: 34, atomRank: 1)
!1223 = distinct !DILexicalBlock(scope: !1224, file: !108, line: 253, column: 29)
!1224 = distinct !DILexicalBlock(scope: !1045, file: !108, line: 253, column: 5)
!1225 = distinct !DIAssignID()
!1226 = !DILocation(line: 255, column: 15, scope: !1223, atomGroup: 35, atomRank: 1)
!1227 = distinct !DIAssignID()
!1228 = !DILocation(line: 256, column: 15, scope: !1223, atomGroup: 36, atomRank: 1)
!1229 = distinct !DIAssignID()
!1230 = !DILocation(line: 257, column: 15, scope: !1223, atomGroup: 37, atomRank: 1)
!1231 = distinct !DIAssignID()
!1232 = !DILocation(line: 258, column: 9, scope: !1223)
!1233 = !DILocation(line: 259, column: 9, scope: !1223)
!1234 = !DILocation(line: 260, column: 9, scope: !1223)
!1235 = !DILocation(line: 261, column: 9, scope: !1223)
!1236 = !DILocation(line: 262, column: 9, scope: !1223)
!1237 = !DILocation(line: 254, column: 15, scope: !1223, atomGroup: 160, atomRank: 1)
!1238 = !DILocation(line: 255, column: 15, scope: !1223, atomGroup: 161, atomRank: 1)
!1239 = !DILocation(line: 256, column: 15, scope: !1223, atomGroup: 162, atomRank: 1)
!1240 = !DILocation(line: 257, column: 15, scope: !1223, atomGroup: 163, atomRank: 1)
!1241 = !DILocation(line: 254, column: 15, scope: !1223, atomGroup: 166, atomRank: 1)
!1242 = !DILocation(line: 255, column: 15, scope: !1223, atomGroup: 167, atomRank: 1)
!1243 = !DILocation(line: 256, column: 15, scope: !1223, atomGroup: 168, atomRank: 1)
!1244 = !DILocation(line: 257, column: 15, scope: !1223, atomGroup: 169, atomRank: 1)
!1245 = !DILocation(line: 264, column: 47, scope: !1045)
!1246 = !DILocation(line: 264, column: 64, scope: !1045)
!1247 = !DILocation(line: 264, column: 5, scope: !1045)
!1248 = !DILocation(line: 265, column: 47, scope: !1045)
!1249 = !DILocation(line: 265, column: 5, scope: !1045)
!1250 = !DILocation(line: 266, column: 47, scope: !1045)
!1251 = !DILocation(line: 266, column: 5, scope: !1045)
!1252 = !DILocation(line: 267, column: 11, scope: !1045, atomGroup: 40, atomRank: 1)
!1253 = distinct !DIAssignID()
!1254 = !DILocation(line: 268, column: 11, scope: !1045, atomGroup: 41, atomRank: 1)
!1255 = distinct !DIAssignID()
!1256 = !DILocation(line: 269, column: 11, scope: !1045, atomGroup: 42, atomRank: 1)
!1257 = distinct !DIAssignID()
!1258 = !DILocation(line: 270, column: 11, scope: !1045, atomGroup: 43, atomRank: 1)
!1259 = distinct !DIAssignID()
!1260 = !DILocation(line: 271, column: 5, scope: !1045)
!1261 = !DILocation(line: 272, column: 5, scope: !1045)
!1262 = !DILocation(line: 273, column: 11, scope: !1045, atomGroup: 44, atomRank: 1)
!1263 = distinct !DIAssignID()
!1264 = !DILocation(line: 274, column: 11, scope: !1045, atomGroup: 45, atomRank: 1)
!1265 = distinct !DIAssignID()
!1266 = !DILocation(line: 275, column: 11, scope: !1045, atomGroup: 46, atomRank: 1)
!1267 = distinct !DIAssignID()
!1268 = !DILocation(line: 276, column: 11, scope: !1045, atomGroup: 47, atomRank: 1)
!1269 = distinct !DIAssignID()
!1270 = !DILocation(line: 277, column: 5, scope: !1045)
!1271 = !DILocation(line: 278, column: 5, scope: !1045)
!1272 = !DILocation(line: 279, column: 49, scope: !1045)
!1273 = !DILocation(line: 279, column: 66, scope: !1045)
!1274 = !DILocation(line: 279, column: 5, scope: !1045)
!1275 = !DILocation(line: 280, column: 11, scope: !1045, atomGroup: 48, atomRank: 1)
!1276 = distinct !DIAssignID()
!1277 = !DILocation(line: 281, column: 11, scope: !1045, atomGroup: 49, atomRank: 1)
!1278 = distinct !DIAssignID()
!1279 = !DILocation(line: 282, column: 11, scope: !1045, atomGroup: 50, atomRank: 1)
!1280 = distinct !DIAssignID()
!1281 = !DILocation(line: 283, column: 11, scope: !1045, atomGroup: 51, atomRank: 1)
!1282 = distinct !DIAssignID()
!1283 = !DILocation(line: 284, column: 5, scope: !1045)
!1284 = !DILocation(line: 285, column: 5, scope: !1045)
!1285 = !DILocation(line: 286, column: 49, scope: !1045)
!1286 = !DILocation(line: 286, column: 60, scope: !1045)
!1287 = !DILocation(line: 286, column: 5, scope: !1045)
!1288 = !DILocation(line: 287, column: 11, scope: !1045, atomGroup: 52, atomRank: 1)
!1289 = distinct !DIAssignID()
!1290 = !DILocation(line: 288, column: 11, scope: !1045, atomGroup: 53, atomRank: 1)
!1291 = distinct !DIAssignID()
!1292 = !DILocation(line: 289, column: 11, scope: !1045, atomGroup: 54, atomRank: 1)
!1293 = distinct !DIAssignID()
!1294 = !DILocation(line: 290, column: 11, scope: !1045, atomGroup: 55, atomRank: 1)
!1295 = distinct !DIAssignID()
!1296 = !DILocation(line: 291, column: 5, scope: !1045)
!1297 = !DILocation(line: 292, column: 5, scope: !1045)
!1298 = !DILocation(line: 293, column: 48, scope: !1045)
!1299 = !DILocation(line: 293, column: 59, scope: !1045)
!1300 = !DILocation(line: 293, column: 65, scope: !1045)
!1301 = !DILocation(line: 293, column: 71, scope: !1045)
!1302 = !DILocation(line: 293, column: 5, scope: !1045)
!1303 = !DILocation(line: 294, column: 13, scope: !1045)
!1304 = !DILocation(line: 294, column: 30, scope: !1045)
!1305 = !DILocation(line: 294, column: 35, scope: !1045, atomGroup: 56, atomRank: 2)
!1306 = !DILocation(line: 294, column: 11, scope: !1045, atomGroup: 56, atomRank: 1)
!1307 = distinct !DIAssignID()
!1308 = !DILocation(line: 295, column: 11, scope: !1045, atomGroup: 57, atomRank: 1)
!1309 = distinct !DIAssignID()
!1310 = !DILocation(line: 296, column: 19, scope: !1045, atomGroup: 58, atomRank: 2)
!1311 = !DILocation(line: 296, column: 11, scope: !1045, atomGroup: 58, atomRank: 1)
!1312 = distinct !DIAssignID()
!1313 = !DILocation(line: 297, column: 11, scope: !1045, atomGroup: 59, atomRank: 1)
!1314 = distinct !DIAssignID()
!1315 = !DILocation(line: 298, column: 5, scope: !1045)
!1316 = !DILocation(line: 299, column: 5, scope: !1045)
!1317 = !DILocation(line: 300, column: 9, scope: !1318)
!1318 = distinct !DILexicalBlock(scope: !1045, file: !108, line: 300, column: 9)
!1319 = !DILocation(line: 300, column: 20, scope: !1318)
!1320 = !DILocation(line: 300, column: 25, scope: !1318, atomGroup: 60, atomRank: 2)
!1321 = !DILocation(line: 0, scope: !1318)
!1322 = !DILocation(line: 300, column: 25, scope: !1318, atomGroup: 60, atomRank: 1)
!1323 = !DILocation(line: 305, column: 13, scope: !1324)
!1324 = distinct !DILexicalBlock(scope: !1325, file: !108, line: 305, column: 13)
!1325 = distinct !DILexicalBlock(scope: !1318, file: !108, line: 303, column: 12)
!1326 = !DILocation(line: 305, column: 24, scope: !1324)
!1327 = !DILocation(line: 305, column: 13, scope: !1324, atomGroup: 61, atomRank: 2)
!1328 = !DILocation(line: 305, column: 13, scope: !1324, atomGroup: 61, atomRank: 1)
!1329 = !DILocation(line: 306, column: 19, scope: !1330, atomGroup: 62, atomRank: 1)
!1330 = distinct !DILexicalBlock(scope: !1324, file: !108, line: 305, column: 35)
!1331 = distinct !DIAssignID()
!1332 = !DILocation(line: 307, column: 19, scope: !1330, atomGroup: 63, atomRank: 1)
!1333 = distinct !DIAssignID()
!1334 = !DILocation(line: 308, column: 19, scope: !1330, atomGroup: 64, atomRank: 1)
!1335 = distinct !DIAssignID()
!1336 = !DILocation(line: 309, column: 19, scope: !1330, atomGroup: 65, atomRank: 1)
!1337 = distinct !DIAssignID()
!1338 = !DILocation(line: 310, column: 13, scope: !1330)
!1339 = !DILocation(line: 312, column: 9, scope: !1330)
!1340 = !DILocation(line: 316, column: 9, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1045, file: !108, line: 316, column: 9)
!1342 = !DILocation(line: 316, column: 20, scope: !1341)
!1343 = !DILocation(line: 316, column: 9, scope: !1341, atomGroup: 66, atomRank: 2)
!1344 = !DILocation(line: 316, column: 9, scope: !1341, atomGroup: 66, atomRank: 1)
!1345 = !DILocation(line: 317, column: 24, scope: !1346)
!1346 = distinct !DILexicalBlock(scope: !1347, file: !108, line: 317, column: 13)
!1347 = distinct !DILexicalBlock(scope: !1341, file: !108, line: 316, column: 29)
!1348 = !DILocation(line: 317, column: 29, scope: !1346, atomGroup: 67, atomRank: 2)
!1349 = !DILocation(line: 0, scope: !1346)
!1350 = !DILocation(line: 322, column: 9, scope: !1347)
!1351 = !DILocation(line: 323, column: 54, scope: !1347)
!1352 = !DILocation(line: 323, column: 65, scope: !1347)
!1353 = !DILocation(line: 323, column: 53, scope: !1347)
!1354 = !DILocation(line: 323, column: 9, scope: !1347)
!1355 = !DILocation(line: 325, column: 17, scope: !1045)
!1356 = !DILocation(line: 324, column: 5, scope: !1347)
!1357 = !DILocation(line: 325, column: 28, scope: !1045)
!1358 = !DILocation(line: 325, column: 16, scope: !1045)
!1359 = !DILocation(line: 325, column: 5, scope: !1045)
!1360 = !DILocation(line: 326, column: 5, scope: !1045)
!1361 = !DILocation(line: 327, column: 1, scope: !1045)
!1362 = !DILocation(line: 327, column: 1, scope: !1045, atomGroup: 70, atomRank: 1)
!1363 = !DISubprogram(name: "Sprite_DrawPicture", scope: !39, file: !39, line: 93, type: !1364, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1364 = !DISubroutineType(types: !1365)
!1365 = !{null, !954, !44, !44, !44}
!1366 = !DISubprogram(name: "Flash_FindLabel", scope: !39, file: !39, line: 105, type: !1367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1367 = !DISubroutineType(types: !1368)
!1368 = !{null, !968, !293, !293, !1369}
!1369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1048, size: 64)
!1370 = !DISubprogram(name: "FlashAnim_Blink", scope: !39, file: !39, line: 110, type: !1371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1371 = !DISubroutineType(types: !1372)
!1372 = !{null, !968, !1369, !961, !44}
!1373 = !DISubprogram(name: "FlashAnim_Talk", scope: !39, file: !39, line: 111, type: !1371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1374 = !DISubprogram(name: "TextBox_AttachLine", scope: !51, file: !51, line: 30, type: !1375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1375 = !DISubroutineType(types: !1376)
!1376 = !{null, !968, !1369, !44, !44, !44, !982}
!1377 = !DISubprogram(name: "Flash_ClipSetUv", scope: !39, file: !39, line: 108, type: !1378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1378 = !DISubroutineType(types: !1379)
!1379 = !{null, !968, !1369, !1380}
!1380 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1054, size: 64)
!1381 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !39, file: !39, line: 107, type: !1382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1382 = !DISubroutineType(types: !1383)
!1383 = !{null, !968, !1369, !44, !44}
!1384 = !DISubprogram(name: "sprintf", scope: !39, file: !39, line: 87, type: !1385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1385 = !DISubroutineType(types: !1386)
!1386 = !{!44, !293, !1387, null}
!1387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1388, size: 64)
!1388 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !110)
!1389 = !DISubprogram(name: "Num_DrawChild", scope: !51, file: !51, line: 32, type: !1390, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1390 = !DISubroutineType(types: !1391)
!1391 = !{null, !968, !293, !293, !44, !44, !44, !44, !44, !44, !44}
!1392 = !DISubprogram(name: "Num_Draw", scope: !51, file: !51, line: 31, type: !1393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1393 = !DISubroutineType(types: !1394)
!1394 = !{null, !968, !293, !44, !44, !44, !44, !44, !44}
!1395 = !DISubprogram(name: "Flash_Draw", scope: !39, file: !39, line: 102, type: !1040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1396 = !DISubprogram(name: "IconWin_Draw", scope: !39, file: !39, line: 124, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1397 = distinct !DISubprogram(name: "UbResult_Update", scope: !108, file: !108, line: 330, type: !242, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1398, keyInstructions: true)
!1398 = !{!1399, !1400, !1401}
!1399 = !DILocalVariable(name: "ref", scope: !1397, file: !108, line: 331, type: !1048)
!1400 = !DILocalVariable(name: "flash", scope: !1397, file: !108, line: 332, type: !1067)
!1401 = !DILocalVariable(name: "w", scope: !1402, file: !108, line: 346, type: !301)
!1402 = distinct !DILexicalBlock(scope: !1397, file: !108, line: 345, column: 5)
!1403 = distinct !DIAssignID()
!1404 = !DILocation(line: 0, scope: !1397)
!1405 = !DILocation(line: 331, column: 5, scope: !1397)
!1406 = !DILocation(line: 332, column: 38, scope: !1397)
!1407 = !DILocation(line: 332, column: 49, scope: !1397)
!1408 = !DILocation(line: 334, column: 40, scope: !1409)
!1409 = distinct !DILexicalBlock(scope: !1397, file: !108, line: 334, column: 9)
!1410 = !DILocation(line: 334, column: 52, scope: !1409)
!1411 = !DILocation(line: 334, column: 58, scope: !1409)
!1412 = !DILocation(line: 334, column: 58, scope: !1409, atomGroup: 2, atomRank: 2)
!1413 = !DILocation(line: 334, column: 58, scope: !1409, atomGroup: 2, atomRank: 1)
!1414 = !DILocation(line: 337, column: 20, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1397, file: !108, line: 337, column: 9)
!1416 = !DILocation(line: 337, column: 26, scope: !1415, atomGroup: 4, atomRank: 2)
!1417 = !DILocation(line: 337, column: 26, scope: !1415, atomGroup: 4, atomRank: 1)
!1418 = !DILocation(line: 338, column: 25, scope: !1419, atomGroup: 5, atomRank: 2)
!1419 = distinct !DILexicalBlock(scope: !1415, file: !108, line: 337, column: 31)
!1420 = !DILocation(line: 338, column: 25, scope: !1419, atomGroup: 5, atomRank: 1)
!1421 = !DILocation(line: 340, column: 20, scope: !1397)
!1422 = !DILocation(line: 339, column: 5, scope: !1419)
!1423 = !DILocation(line: 340, column: 31, scope: !1397)
!1424 = !DILocation(line: 340, column: 19, scope: !1397)
!1425 = !DILocation(line: 340, column: 5, scope: !1397)
!1426 = !DILocation(line: 348, column: 13, scope: !1402, atomGroup: 6, atomRank: 2)
!1427 = !DILocation(line: 0, scope: !1402)
!1428 = !DILocation(line: 349, column: 25, scope: !1429)
!1429 = distinct !DILexicalBlock(scope: !1402, file: !108, line: 349, column: 13)
!1430 = !DILocation(line: 349, column: 30, scope: !1429)
!1431 = !DILocation(line: 349, column: 30, scope: !1429, atomGroup: 7, atomRank: 2)
!1432 = !DILocation(line: 349, column: 30, scope: !1429, atomGroup: 7, atomRank: 1)
!1433 = !DILocation(line: 350, column: 20, scope: !1434)
!1434 = distinct !DILexicalBlock(scope: !1435, file: !108, line: 350, column: 17)
!1435 = distinct !DILexicalBlock(scope: !1429, file: !108, line: 349, column: 35)
!1436 = !DILocation(line: 350, column: 25, scope: !1434, atomGroup: 8, atomRank: 2)
!1437 = !DILocation(line: 350, column: 25, scope: !1434, atomGroup: 8, atomRank: 1)
!1438 = !DILocation(line: 351, column: 20, scope: !1439)
!1439 = distinct !DILexicalBlock(scope: !1434, file: !108, line: 350, column: 31)
!1440 = !DILocation(line: 351, column: 26, scope: !1439, atomGroup: 9, atomRank: 1)
!1441 = !DILocation(line: 354, column: 13, scope: !1402, atomGroup: 10, atomRank: 2)
!1442 = !DILocation(line: 355, column: 25, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1402, file: !108, line: 355, column: 13)
!1444 = !DILocation(line: 352, column: 13, scope: !1439)
!1445 = !DILocation(line: 355, column: 30, scope: !1443)
!1446 = !DILocation(line: 355, column: 30, scope: !1443, atomGroup: 11, atomRank: 2)
!1447 = !DILocation(line: 355, column: 30, scope: !1443, atomGroup: 11, atomRank: 1)
!1448 = !DILocation(line: 356, column: 20, scope: !1449)
!1449 = distinct !DILexicalBlock(scope: !1450, file: !108, line: 356, column: 17)
!1450 = distinct !DILexicalBlock(scope: !1443, file: !108, line: 355, column: 35)
!1451 = !DILocation(line: 356, column: 25, scope: !1449, atomGroup: 12, atomRank: 2)
!1452 = !DILocation(line: 356, column: 25, scope: !1449, atomGroup: 12, atomRank: 1)
!1453 = !DILocation(line: 357, column: 20, scope: !1454)
!1454 = distinct !DILexicalBlock(scope: !1449, file: !108, line: 356, column: 31)
!1455 = !DILocation(line: 357, column: 29, scope: !1454, atomGroup: 13, atomRank: 1)
!1456 = !DILocation(line: 358, column: 21, scope: !1454, atomGroup: 14, atomRank: 2)
!1457 = !DILocation(line: 359, column: 13, scope: !1454)
!1458 = !DILocation(line: 360, column: 33, scope: !1450)
!1459 = !DILocation(line: 360, column: 29, scope: !1450)
!1460 = !DILocation(line: 360, column: 43, scope: !1450)
!1461 = !DILocation(line: 360, column: 13, scope: !1450)
!1462 = !DILocation(line: 363, column: 9, scope: !1463)
!1463 = distinct !DILexicalBlock(scope: !1397, file: !108, line: 363, column: 9)
!1464 = !DILocation(line: 363, column: 29, scope: !1463)
!1465 = !DILocation(line: 361, column: 9, scope: !1450)
!1466 = !DILocation(line: 363, column: 34, scope: !1463)
!1467 = !DILocation(line: 363, column: 34, scope: !1463, atomGroup: 15, atomRank: 2)
!1468 = !DILocation(line: 363, column: 34, scope: !1463, atomGroup: 15, atomRank: 1)
!1469 = !DILocation(line: 364, column: 28, scope: !1470)
!1470 = distinct !DILexicalBlock(scope: !1463, file: !108, line: 363, column: 39)
!1471 = !DILocation(line: 364, column: 28, scope: !1470, atomGroup: 16, atomRank: 2)
!1472 = !DILocation(line: 364, column: 9, scope: !1470, atomGroup: 16, atomRank: 1)
!1473 = !DILocation(line: 366, column: 28, scope: !1474)
!1474 = distinct !DILexicalBlock(scope: !1475, file: !108, line: 366, column: 17)
!1475 = distinct !DILexicalBlock(scope: !1470, file: !108, line: 364, column: 34)
!1476 = !DILocation(line: 366, column: 33, scope: !1474, atomGroup: 17, atomRank: 2)
!1477 = !DILocation(line: 0, scope: !1474)
!1478 = !DILocation(line: 366, column: 33, scope: !1474, atomGroup: 17, atomRank: 1)
!1479 = !DILocation(line: 367, column: 17, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1474, file: !108, line: 366, column: 39)
!1481 = !DILocation(line: 368, column: 17, scope: !1480)
!1482 = !DILocation(line: 369, column: 17, scope: !1480)
!1483 = !DILocation(line: 369, column: 28, scope: !1480)
!1484 = !DILocation(line: 369, column: 37, scope: !1480, atomGroup: 18, atomRank: 1)
!1485 = !DILocation(line: 370, column: 13, scope: !1480)
!1486 = !DILocation(line: 371, column: 17, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1474, file: !108, line: 370, column: 20)
!1488 = !DILocation(line: 372, column: 17, scope: !1487)
!1489 = !DILocation(line: 373, column: 17, scope: !1487)
!1490 = !DILocation(line: 373, column: 28, scope: !1487)
!1491 = !DILocation(line: 373, column: 37, scope: !1487, atomGroup: 19, atomRank: 1)
!1492 = !DILocation(line: 377, column: 29, scope: !1475)
!1493 = !DILocation(line: 377, column: 13, scope: !1475)
!1494 = !DILocation(line: 378, column: 13, scope: !1475, atomGroup: 21, atomRank: 1)
!1495 = !DILocation(line: 380, column: 29, scope: !1475)
!1496 = !DILocation(line: 380, column: 13, scope: !1475)
!1497 = !DILocation(line: 381, column: 13, scope: !1475)
!1498 = !DILocation(line: 382, column: 13, scope: !1475, atomGroup: 22, atomRank: 1)
!1499 = !DILocation(line: 385, column: 9, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1397, file: !108, line: 385, column: 9)
!1501 = !DILocation(line: 385, column: 20, scope: !1500)
!1502 = !DILocation(line: 385, column: 9, scope: !1500, atomGroup: 23, atomRank: 2)
!1503 = !DILocation(line: 385, column: 9, scope: !1500, atomGroup: 23, atomRank: 1)
!1504 = !DILocation(line: 386, column: 24, scope: !1505)
!1505 = distinct !DILexicalBlock(scope: !1506, file: !108, line: 386, column: 13)
!1506 = distinct !DILexicalBlock(scope: !1500, file: !108, line: 385, column: 30)
!1507 = !DILocation(line: 386, column: 30, scope: !1505, atomGroup: 24, atomRank: 2)
!1508 = !DILocation(line: 386, column: 30, scope: !1505, atomGroup: 24, atomRank: 1)
!1509 = !DILocation(line: 387, column: 28, scope: !1510)
!1510 = distinct !DILexicalBlock(scope: !1511, file: !108, line: 387, column: 17)
!1511 = distinct !DILexicalBlock(scope: !1505, file: !108, line: 386, column: 36)
!1512 = !DILocation(line: 387, column: 46, scope: !1510)
!1513 = !DILocation(line: 387, column: 33, scope: !1510, atomGroup: 25, atomRank: 2)
!1514 = !DILocation(line: 0, scope: !1510)
!1515 = !DILocation(line: 387, column: 33, scope: !1510, atomGroup: 25, atomRank: 1)
!1516 = !DILocation(line: 0, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1518, file: !108, line: 388, column: 21)
!1518 = distinct !DILexicalBlock(scope: !1510, file: !108, line: 387, column: 57)
!1519 = !DILocation(line: 393, column: 17, scope: !1518)
!1520 = !DILocation(line: 393, column: 28, scope: !1518)
!1521 = !DILocation(line: 393, column: 32, scope: !1518)
!1522 = !DILocation(line: 393, column: 32, scope: !1518, atomGroup: 27, atomRank: 2)
!1523 = !DILocation(line: 393, column: 32, scope: !1518, atomGroup: 27, atomRank: 1)
!1524 = !DILocation(line: 394, column: 13, scope: !1518)
!1525 = !DILocation(line: 0, scope: !1526)
!1526 = distinct !DILexicalBlock(scope: !1527, file: !108, line: 395, column: 21)
!1527 = distinct !DILexicalBlock(scope: !1510, file: !108, line: 394, column: 20)
!1528 = !DILocation(line: 400, column: 17, scope: !1527)
!1529 = !DILocation(line: 401, column: 21, scope: !1530)
!1530 = distinct !DILexicalBlock(scope: !1527, file: !108, line: 401, column: 21)
!1531 = !DILocation(line: 401, column: 32, scope: !1530)
!1532 = !DILocation(line: 401, column: 21, scope: !1530, atomGroup: 29, atomRank: 2)
!1533 = !DILocation(line: 401, column: 21, scope: !1530, atomGroup: 29, atomRank: 1)
!1534 = !DILocation(line: 402, column: 32, scope: !1535)
!1535 = distinct !DILexicalBlock(scope: !1530, file: !108, line: 401, column: 41)
!1536 = !DILocation(line: 402, column: 41, scope: !1535, atomGroup: 30, atomRank: 1)
!1537 = !DILocation(line: 403, column: 17, scope: !1535)
!1538 = !DILocation(line: 403, column: 45, scope: !1539)
!1539 = distinct !DILexicalBlock(scope: !1530, file: !108, line: 403, column: 28)
!1540 = !DILocation(line: 403, column: 50, scope: !1539, atomGroup: 31, atomRank: 2)
!1541 = !DILocation(line: 403, column: 50, scope: !1539, atomGroup: 31, atomRank: 1)
!1542 = !DILocation(line: 404, column: 32, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1539, file: !108, line: 403, column: 56)
!1544 = !DILocation(line: 404, column: 41, scope: !1543, atomGroup: 32, atomRank: 1)
!1545 = !DILocation(line: 405, column: 17, scope: !1543)
!1546 = !DILocation(line: 405, column: 28, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1539, file: !108, line: 405, column: 28)
!1548 = !DILocation(line: 405, column: 28, scope: !1547, atomGroup: 33, atomRank: 2)
!1549 = !DILocation(line: 0, scope: !1547)
!1550 = !DILocation(line: 405, column: 28, scope: !1547, atomGroup: 33, atomRank: 1)
!1551 = !DILocation(line: 406, column: 41, scope: !1552, atomGroup: 34, atomRank: 1)
!1552 = distinct !DILexicalBlock(scope: !1547, file: !108, line: 405, column: 43)
!1553 = !DILocation(line: 407, column: 17, scope: !1552)
!1554 = !DILocation(line: 408, column: 41, scope: !1555, atomGroup: 35, atomRank: 1)
!1555 = distinct !DILexicalBlock(scope: !1547, file: !108, line: 407, column: 24)
!1556 = !DILocation(line: 411, column: 13, scope: !1511)
!1557 = !DILocation(line: 411, column: 24, scope: !1511)
!1558 = !DILocation(line: 411, column: 33, scope: !1511, atomGroup: 36, atomRank: 1)
!1559 = !DILocation(line: 412, column: 9, scope: !1511)
!1560 = !DILocation(line: 414, column: 1, scope: !1397)
!1561 = !DILocation(line: 414, column: 1, scope: !1397, atomGroup: 37, atomRank: 1)
!1562 = !DISubprogram(name: "Flash_Advance", scope: !39, file: !39, line: 101, type: !1040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1563 = !DISubprogram(name: "UbScore_SetPage", scope: !51, file: !51, line: 238, type: !1564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1564 = !DISubroutineType(types: !1565)
!1565 = !{null, !992, !44}
!1566 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !39, file: !39, line: 106, type: !1567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1567 = !DISubroutineType(types: !1568)
!1568 = !{null, !968, !1369, !293}
!1569 = !DISubprogram(name: "Flash_GotoLabel", scope: !39, file: !39, line: 104, type: !1570, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1570 = !DISubroutineType(types: !1571)
!1571 = !{null, !968, !293, !44}
!1572 = !DISubprogram(name: "Snd_PlaySe", scope: !39, file: !39, line: 130, type: !1573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1573 = !DISubroutineType(types: !1574)
!1574 = !{!44, !32, !44}
!1575 = !DISubprogram(name: "Rand_Range", scope: !39, file: !39, line: 98, type: !1576, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1576 = !DISubroutineType(types: !1577)
!1577 = !{!32, !32}
!1578 = distinct !DISubprogram(name: "UbResult_UpdateTalk", scope: !108, file: !108, line: 417, type: !242, scopeLine: 417, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1579 = !DILocation(line: 418, column: 40, scope: !1580)
!1580 = distinct !DILexicalBlock(scope: !1578, file: !108, line: 418, column: 9)
!1581 = !DILocation(line: 418, column: 52, scope: !1580)
!1582 = !DILocation(line: 418, column: 58, scope: !1580)
!1583 = !DILocation(line: 418, column: 58, scope: !1580, atomGroup: 1, atomRank: 2)
!1584 = !DILocation(line: 418, column: 58, scope: !1580, atomGroup: 1, atomRank: 1)
!1585 = !DILocation(line: 421, column: 9, scope: !1586)
!1586 = distinct !DILexicalBlock(scope: !1578, file: !108, line: 421, column: 9)
!1587 = !DILocation(line: 421, column: 20, scope: !1586)
!1588 = !DILocation(line: 421, column: 25, scope: !1586, atomGroup: 3, atomRank: 2)
!1589 = !DILocation(line: 421, column: 25, scope: !1586, atomGroup: 3, atomRank: 1)
!1590 = !DILocation(line: 422, column: 24, scope: !1591)
!1591 = distinct !DILexicalBlock(scope: !1592, file: !108, line: 422, column: 13)
!1592 = distinct !DILexicalBlock(scope: !1586, file: !108, line: 421, column: 31)
!1593 = !DILocation(line: 422, column: 33, scope: !1591, atomGroup: 4, atomRank: 2)
!1594 = !DILocation(line: 422, column: 33, scope: !1591, atomGroup: 4, atomRank: 1)
!1595 = !DILocation(line: 425, column: 24, scope: !1596)
!1596 = distinct !DILexicalBlock(scope: !1592, file: !108, line: 425, column: 13)
!1597 = !DILocation(line: 425, column: 34, scope: !1596, atomGroup: 6, atomRank: 2)
!1598 = !DILocation(line: 425, column: 40, scope: !1596, atomGroup: 6, atomRank: 1)
!1599 = !DILocation(line: 425, column: 43, scope: !1596)
!1600 = !DILocation(line: 425, column: 60, scope: !1596, atomGroup: 7, atomRank: 2)
!1601 = !DILocation(line: 436, column: 13, scope: !1578)
!1602 = !DILocation(line: 425, column: 65, scope: !1596, atomGroup: 7, atomRank: 1)
!1603 = !DILocation(line: 426, column: 24, scope: !1596)
!1604 = !DILocation(line: 426, column: 47, scope: !1596)
!1605 = !DILocation(line: 426, column: 33, scope: !1596, atomGroup: 8, atomRank: 2)
!1606 = !DILocation(line: 425, column: 65, scope: !1596, atomGroup: 8, atomRank: 1)
!1607 = !DILocation(line: 427, column: 25, scope: !1608)
!1608 = distinct !DILexicalBlock(scope: !1609, file: !108, line: 427, column: 17)
!1609 = distinct !DILexicalBlock(scope: !1596, file: !108, line: 426, column: 57)
!1610 = !DILocation(line: 427, column: 37, scope: !1608)
!1611 = !DILocation(line: 427, column: 37, scope: !1608, atomGroup: 9, atomRank: 2)
!1612 = !DILocation(line: 427, column: 37, scope: !1608, atomGroup: 9, atomRank: 1)
!1613 = !DILocation(line: 428, column: 17, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1608, file: !108, line: 427, column: 46)
!1615 = !DILocation(line: 429, column: 17, scope: !1614)
!1616 = !DILocation(line: 429, column: 28, scope: !1614)
!1617 = !DILocation(line: 429, column: 33, scope: !1614, atomGroup: 10, atomRank: 1)
!1618 = !DILocation(line: 430, column: 13, scope: !1614)
!1619 = !DILocation(line: 434, column: 25, scope: !1620, atomGroup: 12, atomRank: 1)
!1620 = distinct !DILexicalBlock(scope: !1586, file: !108, line: 433, column: 12)
!1621 = !DILocation(line: 436, column: 24, scope: !1578)
!1622 = !DILocation(line: 436, column: 24, scope: !1578, atomGroup: 13, atomRank: 2)
!1623 = !DILocation(line: 436, column: 5, scope: !1578, atomGroup: 13, atomRank: 1)
!1624 = !DILocation(line: 438, column: 20, scope: !1625)
!1625 = distinct !DILexicalBlock(scope: !1578, file: !108, line: 436, column: 34)
!1626 = !DILocation(line: 438, column: 30, scope: !1625, atomGroup: 14, atomRank: 1)
!1627 = !DILocation(line: 439, column: 9, scope: !1625)
!1628 = !DILocation(line: 439, column: 20, scope: !1625)
!1629 = !DILocation(line: 439, column: 28, scope: !1625)
!1630 = !DILocation(line: 439, column: 28, scope: !1625, atomGroup: 15, atomRank: 2)
!1631 = !DILocation(line: 439, column: 28, scope: !1625, atomGroup: 15, atomRank: 1)
!1632 = !DILocation(line: 440, column: 9, scope: !1625, atomGroup: 16, atomRank: 1)
!1633 = !DILocation(line: 442, column: 20, scope: !1625)
!1634 = !DILocation(line: 442, column: 30, scope: !1625, atomGroup: 17, atomRank: 1)
!1635 = !DILocation(line: 443, column: 9, scope: !1625)
!1636 = !DILocation(line: 443, column: 20, scope: !1625)
!1637 = !DILocation(line: 443, column: 28, scope: !1625)
!1638 = !DILocation(line: 443, column: 28, scope: !1625, atomGroup: 18, atomRank: 2)
!1639 = !DILocation(line: 443, column: 28, scope: !1625, atomGroup: 18, atomRank: 1)
!1640 = !DILocation(line: 444, column: 9, scope: !1625, atomGroup: 19, atomRank: 1)
!1641 = !DILocation(line: 447, column: 29, scope: !1625, atomGroup: 20, atomRank: 1)
!1642 = !DILocation(line: 448, column: 9, scope: !1625)
!1643 = !DILocation(line: 448, column: 20, scope: !1625)
!1644 = !DILocation(line: 448, column: 30, scope: !1625, atomGroup: 21, atomRank: 1)
!1645 = !DILocation(line: 449, column: 9, scope: !1625, atomGroup: 22, atomRank: 1)
!1646 = !DILocation(line: 451, column: 20, scope: !1625)
!1647 = !DILocation(line: 451, column: 30, scope: !1625, atomGroup: 23, atomRank: 1)
!1648 = !DILocation(line: 452, column: 9, scope: !1625, atomGroup: 24, atomRank: 1)
!1649 = !DILocation(line: 454, column: 20, scope: !1625)
!1650 = !DILocation(line: 454, column: 30, scope: !1625, atomGroup: 25, atomRank: 1)
!1651 = !DILocation(line: 455, column: 9, scope: !1625, atomGroup: 26, atomRank: 1)
!1652 = !DILocation(line: 457, column: 20, scope: !1625)
!1653 = !DILocation(line: 457, column: 30, scope: !1625, atomGroup: 27, atomRank: 1)
!1654 = !DILocation(line: 458, column: 9, scope: !1625, atomGroup: 28, atomRank: 1)
!1655 = !DILocation(line: 460, column: 20, scope: !1625)
!1656 = !DILocation(line: 460, column: 30, scope: !1625, atomGroup: 29, atomRank: 1)
!1657 = !DILocation(line: 461, column: 9, scope: !1625, atomGroup: 30, atomRank: 1)
!1658 = !DILocation(line: 463, column: 20, scope: !1625)
!1659 = !DILocation(line: 463, column: 30, scope: !1625, atomGroup: 31, atomRank: 1)
!1660 = !DILocation(line: 464, column: 9, scope: !1625, atomGroup: 32, atomRank: 1)
!1661 = !DILocation(line: 466, column: 9, scope: !1662)
!1662 = distinct !DILexicalBlock(scope: !1578, file: !108, line: 466, column: 9)
!1663 = !DILocation(line: 466, column: 20, scope: !1662)
!1664 = !DILocation(line: 466, column: 29, scope: !1662, atomGroup: 33, atomRank: 2)
!1665 = !DILocation(line: 466, column: 29, scope: !1662, atomGroup: 33, atomRank: 1)
!1666 = !DILocation(line: 467, column: 29, scope: !1667, atomGroup: 34, atomRank: 1)
!1667 = distinct !DILexicalBlock(scope: !1662, file: !108, line: 466, column: 35)
!1668 = !DILocation(line: 469, column: 9, scope: !1669)
!1669 = distinct !DILexicalBlock(scope: !1578, file: !108, line: 469, column: 9)
!1670 = !DILocation(line: 468, column: 5, scope: !1667)
!1671 = !DILocation(line: 469, column: 20, scope: !1669)
!1672 = !DILocation(line: 469, column: 30, scope: !1669, atomGroup: 35, atomRank: 2)
!1673 = !DILocation(line: 469, column: 30, scope: !1669, atomGroup: 35, atomRank: 1)
!1674 = !DILocation(line: 470, column: 43, scope: !1675)
!1675 = distinct !DILexicalBlock(scope: !1669, file: !108, line: 469, column: 37)
!1676 = !DILocation(line: 470, column: 32, scope: !1675)
!1677 = !DILocation(line: 470, column: 9, scope: !1675)
!1678 = !DILocation(line: 471, column: 31, scope: !1675)
!1679 = !DILocation(line: 471, column: 42, scope: !1675)
!1680 = !DILocation(line: 471, column: 42, scope: !1675, atomGroup: 36, atomRank: 2)
!1681 = !DILocation(line: 471, column: 20, scope: !1675)
!1682 = !DILocation(line: 471, column: 29, scope: !1675, atomGroup: 36, atomRank: 1)
!1683 = !DILocation(line: 472, column: 5, scope: !1675)
!1684 = !DILocation(line: 473, column: 1, scope: !1578, atomGroup: 37, atomRank: 1)
!1685 = !DISubprogram(name: "Voice_GetStat", scope: !39, file: !39, line: 126, type: !411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1686 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !39, file: !39, line: 127, type: !1687, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1687 = !DISubroutineType(types: !1688)
!1688 = !{null, !954, !44, !44}
!1689 = distinct !DISubprogram(name: "UbResult_Input", scope: !108, file: !108, line: 476, type: !1690, scopeLine: 476, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1692, keyInstructions: true)
!1690 = !DISubroutineType(types: !1691)
!1691 = !{null, !961}
!1692 = !{!1693, !1694, !1695, !1696, !1697, !1698, !1699}
!1693 = !DILocalVariable(name: "result", arg: 1, scope: !1689, file: !108, line: 476, type: !961)
!1694 = !DILocalVariable(name: "up", scope: !1689, file: !108, line: 477, type: !44)
!1695 = !DILocalVariable(name: "ok", scope: !1689, file: !108, line: 478, type: !44)
!1696 = !DILocalVariable(name: "down", scope: !1689, file: !108, line: 479, type: !44)
!1697 = !DILocalVariable(name: "i", scope: !1689, file: !108, line: 480, type: !44)
!1698 = !DILocalVariable(name: "row", scope: !1689, file: !108, line: 481, type: !44)
!1699 = !DILocalVariable(name: "bonus", scope: !1689, file: !108, line: 482, type: !44)
!1700 = !DILocation(line: 0, scope: !1689)
!1701 = !DILocation(line: 477, column: 22, scope: !1689)
!1702 = !DILocation(line: 477, column: 33, scope: !1689, atomGroup: 1, atomRank: 2)
!1703 = !DILocation(line: 478, column: 22, scope: !1689)
!1704 = !DILocation(line: 478, column: 34, scope: !1689, atomGroup: 2, atomRank: 2)
!1705 = !DILocation(line: 479, column: 35, scope: !1689, atomGroup: 3, atomRank: 2)
!1706 = !DILocation(line: 484, column: 9, scope: !1707)
!1707 = distinct !DILexicalBlock(scope: !1689, file: !108, line: 484, column: 9)
!1708 = !DILocation(line: 484, column: 20, scope: !1707)
!1709 = !DILocation(line: 484, column: 25, scope: !1707, atomGroup: 4, atomRank: 2)
!1710 = !DILocation(line: 484, column: 30, scope: !1707, atomGroup: 4, atomRank: 1)
!1711 = !DILocation(line: 484, column: 44, scope: !1707)
!1712 = !DILocation(line: 484, column: 33, scope: !1707, atomGroup: 5, atomRank: 2)
!1713 = !DILocation(line: 484, column: 30, scope: !1707, atomGroup: 5, atomRank: 1)
!1714 = !DILocation(line: 485, column: 24, scope: !1715)
!1715 = distinct !DILexicalBlock(scope: !1716, file: !108, line: 485, column: 13)
!1716 = distinct !DILexicalBlock(scope: !1707, file: !108, line: 484, column: 51)
!1717 = !DILocation(line: 485, column: 29, scope: !1715, atomGroup: 6, atomRank: 2)
!1718 = !DILocation(line: 485, column: 29, scope: !1715, atomGroup: 6, atomRank: 1)
!1719 = !DILocation(line: 486, column: 24, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1715, file: !108, line: 485, column: 35)
!1721 = !DILocation(line: 486, column: 30, scope: !1720)
!1722 = !DILocation(line: 486, column: 30, scope: !1720, atomGroup: 7, atomRank: 2)
!1723 = !DILocation(line: 486, column: 30, scope: !1720, atomGroup: 7, atomRank: 1)
!1724 = !DILocation(line: 487, column: 13, scope: !1720)
!1725 = !DILocation(line: 487, column: 24, scope: !1720)
!1726 = !DILocation(line: 487, column: 30, scope: !1720)
!1727 = !DILocation(line: 487, column: 30, scope: !1720, atomGroup: 8, atomRank: 2)
!1728 = !DILocation(line: 487, column: 30, scope: !1720, atomGroup: 8, atomRank: 1)
!1729 = !DILocation(line: 488, column: 13, scope: !1720)
!1730 = !DILocation(line: 488, column: 24, scope: !1720)
!1731 = !DILocation(line: 488, column: 30, scope: !1720, atomGroup: 9, atomRank: 1)
!1732 = !DILocation(line: 490, column: 9, scope: !1720)
!1733 = !DILocation(line: 491, column: 41, scope: !1734)
!1734 = distinct !DILexicalBlock(scope: !1715, file: !108, line: 490, column: 16)
!1735 = !DILocation(line: 491, column: 29, scope: !1734)
!1736 = !DILocation(line: 491, column: 13, scope: !1734)
!1737 = !DILocation(line: 0, scope: !1715)
!1738 = !DILocation(line: 494, column: 9, scope: !1716)
!1739 = !DILocation(line: 494, column: 20, scope: !1716)
!1740 = !DILocation(line: 494, column: 26, scope: !1716, atomGroup: 12, atomRank: 1)
!1741 = !DILocation(line: 496, column: 11, scope: !1742)
!1742 = distinct !DILexicalBlock(scope: !1689, file: !108, line: 496, column: 9)
!1743 = !DILocation(line: 495, column: 5, scope: !1716)
!1744 = !DILocation(line: 496, column: 31, scope: !1742)
!1745 = !DILocation(line: 496, column: 37, scope: !1742)
!1746 = !DILocation(line: 496, column: 37, scope: !1742, atomGroup: 13, atomRank: 2)
!1747 = !DILocation(line: 496, column: 9, scope: !1742, atomGroup: 13, atomRank: 1)
!1748 = !DILocation(line: 499, column: 40, scope: !1749)
!1749 = distinct !DILexicalBlock(scope: !1689, file: !108, line: 499, column: 9)
!1750 = !DILocation(line: 499, column: 52, scope: !1749)
!1751 = !DILocation(line: 499, column: 58, scope: !1749)
!1752 = !DILocation(line: 499, column: 58, scope: !1749, atomGroup: 15, atomRank: 2)
!1753 = !DILocation(line: 499, column: 58, scope: !1749, atomGroup: 15, atomRank: 1)
!1754 = !DILocation(line: 502, column: 22, scope: !1755)
!1755 = distinct !DILexicalBlock(scope: !1689, file: !108, line: 502, column: 9)
!1756 = !DILocation(line: 502, column: 28, scope: !1755)
!1757 = !DILocation(line: 502, column: 28, scope: !1755, atomGroup: 17, atomRank: 2)
!1758 = !DILocation(line: 502, column: 9, scope: !1755, atomGroup: 17, atomRank: 1)
!1759 = !DILocation(line: 503, column: 26, scope: !1760, atomGroup: 18, atomRank: 2)
!1760 = distinct !DILexicalBlock(scope: !1755, file: !108, line: 502, column: 34)
!1761 = !DILocation(line: 503, column: 26, scope: !1760, atomGroup: 18, atomRank: 1)
!1762 = !DILocation(line: 505, column: 13, scope: !1689)
!1763 = !DILocation(line: 504, column: 5, scope: !1760)
!1764 = !DILocation(line: 505, column: 24, scope: !1689)
!1765 = !DILocation(line: 505, column: 24, scope: !1689, atomGroup: 19, atomRank: 2)
!1766 = !DILocation(line: 505, column: 5, scope: !1689, atomGroup: 19, atomRank: 1)
!1767 = !DILocation(line: 507, column: 24, scope: !1768)
!1768 = distinct !DILexicalBlock(scope: !1769, file: !108, line: 507, column: 13)
!1769 = distinct !DILexicalBlock(scope: !1689, file: !108, line: 505, column: 30)
!1770 = !DILocation(line: 507, column: 13, scope: !1768, atomGroup: 20, atomRank: 2)
!1771 = !DILocation(line: 507, column: 13, scope: !1768, atomGroup: 20, atomRank: 1)
!1772 = !DILocation(line: 508, column: 30, scope: !1773)
!1773 = distinct !DILexicalBlock(scope: !1768, file: !108, line: 507, column: 34)
!1774 = !DILocation(line: 508, column: 35, scope: !1773, atomGroup: 21, atomRank: 3)
!1775 = !DILocation(line: 508, column: 35, scope: !1773, atomGroup: 21, atomRank: 2)
!1776 = !DILocation(line: 509, column: 47, scope: !1777)
!1777 = distinct !DILexicalBlock(scope: !1773, file: !108, line: 509, column: 17)
!1778 = !DILocation(line: 509, column: 35, scope: !1777)
!1779 = !DILocation(line: 509, column: 70, scope: !1777)
!1780 = !DILocation(line: 509, column: 101, scope: !1777)
!1781 = !DILocation(line: 509, column: 82, scope: !1777)
!1782 = !DILocation(line: 509, column: 76, scope: !1777)
!1783 = !DILocation(line: 509, column: 17, scope: !1777)
!1784 = !DILocation(line: 509, column: 17, scope: !1777, atomGroup: 22, atomRank: 2)
!1785 = !DILocation(line: 539, column: 13, scope: !1786)
!1786 = distinct !DILexicalBlock(scope: !1769, file: !108, line: 539, column: 13)
!1787 = !DILocation(line: 509, column: 17, scope: !1777, atomGroup: 22, atomRank: 1)
!1788 = !DILocation(line: 510, column: 28, scope: !1789)
!1789 = distinct !DILexicalBlock(scope: !1777, file: !108, line: 509, column: 117)
!1790 = !DILocation(line: 510, column: 33, scope: !1789)
!1791 = !DILocation(line: 510, column: 33, scope: !1789, atomGroup: 23, atomRank: 2)
!1792 = !DILocation(line: 510, column: 33, scope: !1789, atomGroup: 23, atomRank: 1)
!1793 = !DILocation(line: 511, scope: !1794)
!1794 = distinct !DILexicalBlock(scope: !1789, file: !108, line: 511, column: 21)
!1795 = !DILocation(line: 511, column: 26, scope: !1794, atomGroup: 24, atomRank: 1)
!1796 = !DILocation(line: 511, column: 46, scope: !1794)
!1797 = !DILocation(line: 511, column: 50, scope: !1794, atomGroup: 25, atomRank: 2)
!1798 = !DILocation(line: 511, column: 56, scope: !1794, atomGroup: 25, atomRank: 1)
!1799 = !DILocation(line: 512, column: 88, scope: !1794)
!1800 = !DILocation(line: 511, column: 104, scope: !1794)
!1801 = !DILocation(line: 511, column: 85, scope: !1794)
!1802 = !DILocation(line: 511, column: 114, scope: !1794, atomGroup: 27, atomRank: 2)
!1803 = !DILocation(line: 511, column: 120, scope: !1794, atomGroup: 27, atomRank: 1)
!1804 = !DILocation(line: 512, column: 58, scope: !1794)
!1805 = !DILocation(line: 512, column: 69, scope: !1794)
!1806 = !DILocation(line: 512, column: 38, scope: !1794, atomGroup: 28, atomRank: 2)
!1807 = !DILocation(line: 511, column: 120, scope: !1794, atomGroup: 28, atomRank: 1)
!1808 = !DILocation(line: 513, column: 32, scope: !1809)
!1809 = distinct !DILexicalBlock(scope: !1794, file: !108, line: 512, column: 99)
!1810 = !DILocation(line: 513, column: 41, scope: !1809, atomGroup: 29, atomRank: 1)
!1811 = !DILocation(line: 514, column: 21, scope: !1809)
!1812 = !DILocation(line: 514, column: 32, scope: !1809)
!1813 = !DILocation(line: 514, column: 41, scope: !1809, atomGroup: 30, atomRank: 1)
!1814 = !DILocation(line: 515, column: 17, scope: !1809)
!1815 = !DILocation(line: 518, column: 13, scope: !1816, atomGroup: 31, atomRank: 2)
!1816 = distinct !DILexicalBlock(scope: !1769, file: !108, line: 518, column: 13)
!1817 = !DILocation(line: 518, column: 13, scope: !1816, atomGroup: 31, atomRank: 1)
!1818 = !DILocation(line: 519, column: 46, scope: !1819)
!1819 = distinct !DILexicalBlock(scope: !1820, file: !108, line: 519, column: 13)
!1820 = distinct !DILexicalBlock(scope: !1816, file: !108, line: 518, column: 17)
!1821 = !DILocation(line: 519, column: 76, scope: !1819)
!1822 = !DILocation(line: 519, column: 57, scope: !1819)
!1823 = !DILocation(line: 519, column: 27, scope: !1819, atomGroup: 172, atomRank: 1)
!1824 = !DILocation(line: 519, column: 13, scope: !1820, atomGroup: 173, atomRank: 1)
!1825 = !DILocation(line: 523, column: 23, scope: !1826, atomGroup: 37, atomRank: 2)
!1826 = distinct !DILexicalBlock(scope: !1827, file: !108, line: 523, column: 21)
!1827 = distinct !DILexicalBlock(scope: !1819, file: !108, line: 519, column: 92)
!1828 = !DILocation(line: 523, column: 23, scope: !1826, atomGroup: 37, atomRank: 1)
!1829 = !DILocation(line: 530, column: 17, scope: !1827)
!1830 = !DILocation(line: 530, column: 44, scope: !1827)
!1831 = !DILocation(line: 530, column: 55, scope: !1827)
!1832 = !DILocation(line: 530, column: 43, scope: !1827)
!1833 = !DILocation(line: 530, column: 25, scope: !1827)
!1834 = !DILocation(line: 530, column: 24, scope: !1827)
!1835 = !DILocation(line: 530, column: 17, scope: !1827, atomGroup: 43, atomRank: 1)
!1836 = !DILocation(line: 519, column: 88, scope: !1819, atomGroup: 44, atomRank: 2)
!1837 = !DILocation(line: 519, column: 29, scope: !1819)
!1838 = !DILocation(line: 519, column: 27, scope: !1819, atomGroup: 33, atomRank: 1)
!1839 = !DILocation(line: 519, column: 13, scope: !1820, atomGroup: 34, atomRank: 1)
!1840 = distinct !{!1840, !1841, !1842}
!1841 = !DILocation(line: 519, column: 13, scope: !1820)
!1842 = !DILocation(line: 532, column: 13, scope: !1820)
!1843 = !DILocation(line: 533, column: 24, scope: !1820)
!1844 = !DILocation(line: 533, column: 33, scope: !1820, atomGroup: 46, atomRank: 1)
!1845 = !DILocation(line: 534, column: 31, scope: !1820)
!1846 = !DILocation(line: 534, column: 42, scope: !1820)
!1847 = !DILocation(line: 534, column: 42, scope: !1820, atomGroup: 47, atomRank: 2)
!1848 = !DILocation(line: 534, column: 24, scope: !1820)
!1849 = !DILocation(line: 534, column: 29, scope: !1820, atomGroup: 47, atomRank: 1)
!1850 = !DILocation(line: 535, column: 32, scope: !1820)
!1851 = !DILocation(line: 535, column: 49, scope: !1820)
!1852 = !DILocation(line: 535, column: 79, scope: !1820)
!1853 = !DILocation(line: 535, column: 60, scope: !1820, atomGroup: 48, atomRank: 2)
!1854 = !DILocation(line: 535, column: 24, scope: !1820)
!1855 = !DILocation(line: 535, column: 30, scope: !1820, atomGroup: 48, atomRank: 1)
!1856 = !DILocation(line: 536, column: 31, scope: !1820)
!1857 = !DILocation(line: 536, column: 42, scope: !1820)
!1858 = !DILocation(line: 536, column: 42, scope: !1820, atomGroup: 49, atomRank: 2)
!1859 = !DILocation(line: 536, column: 24, scope: !1820)
!1860 = !DILocation(line: 536, column: 29, scope: !1820, atomGroup: 49, atomRank: 1)
!1861 = !DILocation(line: 537, column: 30, scope: !1820)
!1862 = !DILocation(line: 537, column: 41, scope: !1820)
!1863 = !DILocation(line: 537, column: 29, scope: !1820)
!1864 = !DILocation(line: 537, column: 59, scope: !1820)
!1865 = !DILocation(line: 537, column: 13, scope: !1820)
!1866 = !DILocation(line: 538, column: 9, scope: !1820)
!1867 = !DILocation(line: 539, column: 24, scope: !1786)
!1868 = !DILocation(line: 539, column: 13, scope: !1786, atomGroup: 50, atomRank: 2)
!1869 = !DILocation(line: 539, column: 13, scope: !1786, atomGroup: 50, atomRank: 1)
!1870 = !DILocation(line: 540, column: 28, scope: !1871)
!1871 = distinct !DILexicalBlock(scope: !1872, file: !108, line: 540, column: 17)
!1872 = distinct !DILexicalBlock(scope: !1786, file: !108, line: 539, column: 34)
!1873 = !DILocation(line: 540, column: 46, scope: !1871)
!1874 = !DILocation(line: 540, column: 33, scope: !1871, atomGroup: 51, atomRank: 2)
!1875 = !DILocation(line: 0, scope: !1871)
!1876 = !DILocation(line: 540, column: 33, scope: !1871, atomGroup: 51, atomRank: 1)
!1877 = !DILocation(line: 0, scope: !1878)
!1878 = distinct !DILexicalBlock(scope: !1879, file: !108, line: 541, column: 21)
!1879 = distinct !DILexicalBlock(scope: !1871, file: !108, line: 540, column: 57)
!1880 = !DILocation(line: 546, column: 17, scope: !1879)
!1881 = !DILocation(line: 546, column: 28, scope: !1879)
!1882 = !DILocation(line: 546, column: 32, scope: !1879)
!1883 = !DILocation(line: 546, column: 32, scope: !1879, atomGroup: 53, atomRank: 2)
!1884 = !DILocation(line: 546, column: 32, scope: !1879, atomGroup: 53, atomRank: 1)
!1885 = !DILocation(line: 547, column: 13, scope: !1879)
!1886 = !DILocation(line: 548, column: 37, scope: !1887, atomGroup: 54, atomRank: 1)
!1887 = distinct !DILexicalBlock(scope: !1888, file: !108, line: 548, column: 21)
!1888 = distinct !DILexicalBlock(scope: !1871, file: !108, line: 547, column: 20)
!1889 = !DILocation(line: 549, column: 21, scope: !1890)
!1890 = distinct !DILexicalBlock(scope: !1887, file: !108, line: 548, column: 43)
!1891 = !DILocation(line: 550, column: 17, scope: !1890)
!1892 = !DILocation(line: 551, column: 21, scope: !1893)
!1893 = distinct !DILexicalBlock(scope: !1887, file: !108, line: 550, column: 24)
!1894 = !DILocation(line: 554, column: 13, scope: !1872)
!1895 = !DILocation(line: 554, column: 24, scope: !1872)
!1896 = !DILocation(line: 554, column: 33, scope: !1872, atomGroup: 55, atomRank: 1)
!1897 = !DILocation(line: 556, column: 13, scope: !1898)
!1898 = distinct !DILexicalBlock(scope: !1769, file: !108, line: 556, column: 13)
!1899 = !DILocation(line: 555, column: 9, scope: !1872)
!1900 = !DILocation(line: 556, column: 24, scope: !1898)
!1901 = !DILocation(line: 556, column: 50, scope: !1898)
!1902 = !DILocation(line: 556, column: 80, scope: !1898)
!1903 = !DILocation(line: 556, column: 61, scope: !1898)
!1904 = !DILocation(line: 556, column: 30, scope: !1898, atomGroup: 56, atomRank: 2)
!1905 = !DILocation(line: 556, column: 30, scope: !1898, atomGroup: 56, atomRank: 1)
!1906 = !DILocation(line: 557, column: 24, scope: !1907)
!1907 = distinct !DILexicalBlock(scope: !1898, file: !108, line: 556, column: 91)
!1908 = !DILocation(line: 557, column: 29, scope: !1907, atomGroup: 57, atomRank: 1)
!1909 = !DILocation(line: 558, column: 9, scope: !1907)
!1910 = !DILocation(line: 561, column: 13, scope: !1911, atomGroup: 59, atomRank: 2)
!1911 = distinct !DILexicalBlock(scope: !1769, file: !108, line: 561, column: 13)
!1912 = !DILocation(line: 561, column: 13, scope: !1911, atomGroup: 59, atomRank: 1)
!1913 = !DILocation(line: 562, column: 28, scope: !1914)
!1914 = distinct !DILexicalBlock(scope: !1915, file: !108, line: 562, column: 17)
!1915 = distinct !DILexicalBlock(scope: !1911, file: !108, line: 561, column: 17)
!1916 = !DILocation(line: 562, column: 33, scope: !1914, atomGroup: 60, atomRank: 2)
!1917 = !DILocation(line: 562, column: 33, scope: !1914, atomGroup: 60, atomRank: 1)
!1918 = !DILocation(line: 563, column: 32, scope: !1919, atomGroup: 61, atomRank: 2)
!1919 = distinct !DILexicalBlock(scope: !1914, file: !108, line: 562, column: 38)
!1920 = !DILocation(line: 563, column: 32, scope: !1919, atomGroup: 61, atomRank: 1)
!1921 = !DILocation(line: 564, column: 21, scope: !1922)
!1922 = distinct !DILexicalBlock(scope: !1919, file: !108, line: 564, column: 21)
!1923 = !DILocation(line: 564, column: 32, scope: !1922)
!1924 = !DILocation(line: 564, column: 37, scope: !1922, atomGroup: 62, atomRank: 2)
!1925 = !DILocation(line: 0, scope: !1922)
!1926 = !DILocation(line: 569, column: 17, scope: !1919)
!1927 = !DILocation(line: 570, column: 13, scope: !1919)
!1928 = !DILocation(line: 571, column: 20, scope: !1929, atomGroup: 63, atomRank: 2)
!1929 = distinct !DILexicalBlock(scope: !1911, file: !108, line: 571, column: 20)
!1930 = !DILocation(line: 571, column: 20, scope: !1929, atomGroup: 63, atomRank: 1)
!1931 = !DILocation(line: 572, column: 28, scope: !1932)
!1932 = distinct !DILexicalBlock(scope: !1933, file: !108, line: 572, column: 17)
!1933 = distinct !DILexicalBlock(scope: !1929, file: !108, line: 571, column: 26)
!1934 = !DILocation(line: 572, column: 46, scope: !1932)
!1935 = !DILocation(line: 572, column: 33, scope: !1932, atomGroup: 64, atomRank: 2)
!1936 = !DILocation(line: 572, column: 33, scope: !1932, atomGroup: 64, atomRank: 1)
!1937 = !DILocation(line: 573, column: 32, scope: !1938, atomGroup: 65, atomRank: 2)
!1938 = distinct !DILexicalBlock(scope: !1932, file: !108, line: 572, column: 57)
!1939 = !DILocation(line: 573, column: 32, scope: !1938, atomGroup: 65, atomRank: 1)
!1940 = !DILocation(line: 574, column: 21, scope: !1941)
!1941 = distinct !DILexicalBlock(scope: !1938, file: !108, line: 574, column: 21)
!1942 = !DILocation(line: 574, column: 32, scope: !1941)
!1943 = !DILocation(line: 574, column: 37, scope: !1941, atomGroup: 66, atomRank: 2)
!1944 = !DILocation(line: 0, scope: !1941)
!1945 = !DILocation(line: 579, column: 17, scope: !1938)
!1946 = !DILocation(line: 580, column: 13, scope: !1938)
!1947 = !DILocation(line: 581, column: 20, scope: !1948, atomGroup: 67, atomRank: 2)
!1948 = distinct !DILexicalBlock(scope: !1929, file: !108, line: 581, column: 20)
!1949 = !DILocation(line: 581, column: 20, scope: !1948, atomGroup: 67, atomRank: 1)
!1950 = !DILocation(line: 582, column: 29, scope: !1951, atomGroup: 68, atomRank: 1)
!1951 = distinct !DILexicalBlock(scope: !1948, file: !108, line: 581, column: 24)
!1952 = !DILocation(line: 583, column: 13, scope: !1951)
!1953 = !DILocation(line: 583, column: 24, scope: !1951)
!1954 = !DILocation(line: 583, column: 30, scope: !1951, atomGroup: 69, atomRank: 1)
!1955 = !DILocation(line: 584, column: 13, scope: !1951)
!1956 = !DILocation(line: 584, column: 24, scope: !1951)
!1957 = !DILocation(line: 584, column: 30, scope: !1951, atomGroup: 70, atomRank: 1)
!1958 = !DILocation(line: 585, column: 17, scope: !1959)
!1959 = distinct !DILexicalBlock(scope: !1951, file: !108, line: 585, column: 17)
!1960 = !DILocation(line: 585, column: 28, scope: !1959)
!1961 = !DILocation(line: 585, column: 33, scope: !1959, atomGroup: 71, atomRank: 2)
!1962 = !DILocation(line: 0, scope: !1959)
!1963 = !DILocation(line: 590, column: 13, scope: !1951)
!1964 = !DILocation(line: 591, column: 9, scope: !1951)
!1965 = !DILocation(line: 594, column: 28, scope: !1769)
!1966 = !DILocation(line: 594, column: 28, scope: !1769, atomGroup: 73, atomRank: 2)
!1967 = !DILocation(line: 594, column: 9, scope: !1769, atomGroup: 73, atomRank: 1)
!1968 = !DILocation(line: 596, column: 28, scope: !1969)
!1969 = distinct !DILexicalBlock(scope: !1970, file: !108, line: 596, column: 17)
!1970 = distinct !DILexicalBlock(scope: !1769, file: !108, line: 594, column: 35)
!1971 = !DILocation(line: 596, column: 34, scope: !1969, atomGroup: 74, atomRank: 2)
!1972 = !DILocation(line: 596, column: 34, scope: !1969, atomGroup: 74, atomRank: 1)
!1973 = !DILocation(line: 597, column: 33, scope: !1974, atomGroup: 75, atomRank: 1)
!1974 = distinct !DILexicalBlock(scope: !1969, file: !108, line: 596, column: 40)
!1975 = !DILocation(line: 598, column: 36, scope: !1974)
!1976 = !DILocation(line: 598, column: 47, scope: !1974)
!1977 = !DILocation(line: 598, column: 35, scope: !1974)
!1978 = !DILocation(line: 598, column: 17, scope: !1974)
!1979 = !DILocation(line: 599, column: 42, scope: !1974)
!1980 = !DILocation(line: 599, column: 53, scope: !1974)
!1981 = !DILocation(line: 599, column: 59, scope: !1974, atomGroup: 76, atomRank: 2)
!1982 = !DILocation(line: 599, column: 34, scope: !1974)
!1983 = !DILocation(line: 599, column: 40, scope: !1974, atomGroup: 76, atomRank: 1)
!1984 = !DILocation(line: 600, column: 17, scope: !1974)
!1985 = !DILocation(line: 600, column: 28, scope: !1974)
!1986 = !DILocation(line: 600, column: 37, scope: !1974, atomGroup: 77, atomRank: 1)
!1987 = !DILocation(line: 601, column: 13, scope: !1974)
!1988 = !DILocation(line: 604, column: 49, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1970, file: !108, line: 604, column: 17)
!1990 = !DILocation(line: 604, column: 37, scope: !1989)
!1991 = !DILocation(line: 604, column: 17, scope: !1989)
!1992 = !DILocation(line: 604, column: 17, scope: !1989, atomGroup: 79, atomRank: 2)
!1993 = !DILocation(line: 604, column: 17, scope: !1989, atomGroup: 79, atomRank: 1)
!1994 = !DILocation(line: 605, column: 17, scope: !1995)
!1995 = distinct !DILexicalBlock(scope: !1989, file: !108, line: 604, column: 63)
!1996 = !DILocation(line: 605, column: 28, scope: !1995)
!1997 = !DILocation(line: 605, column: 33, scope: !1995)
!1998 = !DILocation(line: 605, column: 33, scope: !1995, atomGroup: 80, atomRank: 2)
!1999 = !DILocation(line: 605, column: 33, scope: !1995, atomGroup: 80, atomRank: 1)
!2000 = !DILocation(line: 606, column: 17, scope: !1995)
!2001 = !DILocation(line: 606, column: 28, scope: !1995)
!2002 = !DILocation(line: 606, column: 34, scope: !1995, atomGroup: 81, atomRank: 1)
!2003 = !DILocation(line: 607, column: 36, scope: !1995)
!2004 = !DILocation(line: 607, column: 47, scope: !1995)
!2005 = !DILocation(line: 607, column: 35, scope: !1995)
!2006 = !DILocation(line: 607, column: 17, scope: !1995)
!2007 = !DILocation(line: 608, column: 43, scope: !1995)
!2008 = !DILocation(line: 608, column: 60, scope: !1995)
!2009 = !DILocation(line: 608, column: 60, scope: !1995, atomGroup: 82, atomRank: 2)
!2010 = !DILocation(line: 608, column: 34, scope: !1995)
!2011 = !DILocation(line: 608, column: 41, scope: !1995, atomGroup: 82, atomRank: 1)
!2012 = !DILocation(line: 609, column: 13, scope: !1995)
!2013 = !DILocation(line: 612, column: 28, scope: !2014)
!2014 = distinct !DILexicalBlock(scope: !1970, file: !108, line: 612, column: 17)
!2015 = !DILocation(line: 612, column: 34, scope: !2014, atomGroup: 84, atomRank: 2)
!2016 = !DILocation(line: 612, column: 34, scope: !2014, atomGroup: 84, atomRank: 1)
!2017 = !DILocation(line: 613, column: 33, scope: !2018, atomGroup: 85, atomRank: 1)
!2018 = distinct !DILexicalBlock(scope: !2014, file: !108, line: 612, column: 40)
!2019 = !DILocation(line: 614, column: 36, scope: !2018)
!2020 = !DILocation(line: 614, column: 47, scope: !2018)
!2021 = !DILocation(line: 614, column: 35, scope: !2018)
!2022 = !DILocation(line: 614, column: 17, scope: !2018)
!2023 = !DILocation(line: 615, column: 13, scope: !2018)
!2024 = !DILocation(line: 618, column: 52, scope: !2025)
!2025 = distinct !DILexicalBlock(scope: !1970, file: !108, line: 618, column: 17)
!2026 = !DILocation(line: 618, column: 34, scope: !2025)
!2027 = !DILocation(line: 618, column: 61, scope: !2025)
!2028 = !DILocation(line: 618, column: 72, scope: !2025)
!2029 = !DILocation(line: 618, column: 60, scope: !2025)
!2030 = !DILocation(line: 618, column: 17, scope: !2025)
!2031 = !DILocation(line: 618, column: 17, scope: !2025, atomGroup: 87, atomRank: 2)
!2032 = !DILocation(line: 618, column: 17, scope: !2025, atomGroup: 87, atomRank: 1)
!2033 = !DILocation(line: 619, column: 17, scope: !2034)
!2034 = distinct !DILexicalBlock(scope: !2025, file: !108, line: 618, column: 101)
!2035 = !DILocation(line: 619, column: 28, scope: !2034)
!2036 = !DILocation(line: 619, column: 33, scope: !2034)
!2037 = !DILocation(line: 619, column: 33, scope: !2034, atomGroup: 88, atomRank: 2)
!2038 = !DILocation(line: 619, column: 33, scope: !2034, atomGroup: 88, atomRank: 1)
!2039 = !DILocation(line: 620, column: 36, scope: !2034)
!2040 = !DILocation(line: 620, column: 47, scope: !2034)
!2041 = !DILocation(line: 620, column: 35, scope: !2034)
!2042 = !DILocation(line: 620, column: 17, scope: !2034)
!2043 = !DILocation(line: 621, column: 13, scope: !2034)
!2044 = !DILocation(line: 622, column: 17, scope: !2045)
!2045 = distinct !DILexicalBlock(scope: !1970, file: !108, line: 622, column: 17)
!2046 = !DILocation(line: 622, column: 28, scope: !2045)
!2047 = !DILocation(line: 622, column: 34, scope: !2045, atomGroup: 89, atomRank: 2)
!2048 = !DILocation(line: 622, column: 34, scope: !2045, atomGroup: 89, atomRank: 1)
!2049 = !DILocation(line: 623, column: 34, scope: !2050, atomGroup: 90, atomRank: 1)
!2050 = distinct !DILexicalBlock(scope: !2045, file: !108, line: 622, column: 47)
!2051 = !DILocation(line: 624, column: 13, scope: !2050)
!2052 = !DILocation(line: 627, column: 17, scope: !2053, atomGroup: 92, atomRank: 2)
!2053 = distinct !DILexicalBlock(scope: !1970, file: !108, line: 627, column: 17)
!2054 = !DILocation(line: 627, column: 17, scope: !2053, atomGroup: 92, atomRank: 1)
!2055 = !DILocation(line: 628, column: 45, scope: !2056)
!2056 = distinct !DILexicalBlock(scope: !2053, file: !108, line: 627, column: 21)
!2057 = !DILocation(line: 628, column: 33, scope: !2056)
!2058 = !DILocation(line: 628, column: 17, scope: !2056)
!2059 = !DILocation(line: 629, column: 21, scope: !2060)
!2060 = distinct !DILexicalBlock(scope: !2056, file: !108, line: 629, column: 21)
!2061 = !DILocation(line: 629, column: 32, scope: !2060)
!2062 = !DILocation(line: 629, column: 21, scope: !2060, atomGroup: 93, atomRank: 2)
!2063 = !DILocation(line: 629, column: 21, scope: !2060, atomGroup: 93, atomRank: 1)
!2064 = !DILocation(line: 632, column: 32, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !2060, file: !108, line: 631, column: 24)
!2066 = !DILocation(line: 632, column: 38, scope: !2065)
!2067 = !DILocation(line: 632, column: 38, scope: !2065, atomGroup: 95, atomRank: 2)
!2068 = !DILocation(line: 632, column: 38, scope: !2065, atomGroup: 95, atomRank: 1)
!2069 = !DILocation(line: 633, column: 21, scope: !2065)
!2070 = !DILocation(line: 633, column: 32, scope: !2065)
!2071 = !DILocation(line: 633, column: 38, scope: !2065)
!2072 = !DILocation(line: 633, column: 38, scope: !2065, atomGroup: 96, atomRank: 2)
!2073 = !DILocation(line: 633, column: 38, scope: !2065, atomGroup: 96, atomRank: 1)
!2074 = !DILocation(line: 634, column: 21, scope: !2065)
!2075 = !DILocation(line: 634, column: 32, scope: !2065)
!2076 = !DILocation(line: 634, column: 38, scope: !2065, atomGroup: 97, atomRank: 1)
!2077 = !DILocation(line: 635, column: 21, scope: !2065)
!2078 = !DILocation(line: 0, scope: !2060)
!2079 = !DILocation(line: 637, column: 17, scope: !2056)
!2080 = !DILocation(line: 638, column: 13, scope: !2056)
!2081 = !DILocation(line: 641, column: 13, scope: !2082)
!2082 = distinct !DILexicalBlock(scope: !1769, file: !108, line: 641, column: 13)
!2083 = !DILocation(line: 641, column: 24, scope: !2082)
!2084 = !DILocation(line: 641, column: 30, scope: !2082, atomGroup: 100, atomRank: 2)
!2085 = !DILocation(line: 641, column: 35, scope: !2082, atomGroup: 100, atomRank: 1)
!2086 = !DILocation(line: 641, column: 55, scope: !2082, atomGroup: 101, atomRank: 2)
!2087 = !DILocation(line: 641, column: 35, scope: !2082, atomGroup: 101, atomRank: 1)
!2088 = !DILocation(line: 643, column: 38, scope: !2089, atomGroup: 103, atomRank: 2)
!2089 = distinct !DILexicalBlock(scope: !2090, file: !108, line: 643, column: 21)
!2090 = distinct !DILexicalBlock(scope: !2091, file: !108, line: 642, column: 21)
!2091 = distinct !DILexicalBlock(scope: !2092, file: !108, line: 642, column: 17)
!2092 = distinct !DILexicalBlock(scope: !2082, file: !108, line: 641, column: 61)
!2093 = !DILocation(line: 643, column: 38, scope: !2089, atomGroup: 103, atomRank: 1)
!2094 = !DILocation(line: 644, column: 50, scope: !2095)
!2095 = distinct !DILexicalBlock(scope: !2089, file: !108, line: 643, column: 43)
!2096 = !DILocation(line: 644, column: 61, scope: !2095)
!2097 = !DILocation(line: 644, column: 49, scope: !2095)
!2098 = !DILocation(line: 644, column: 29, scope: !2095)
!2099 = !DILocation(line: 644, column: 28, scope: !2095)
!2100 = !DILocation(line: 644, column: 21, scope: !2095, atomGroup: 105, atomRank: 1)
!2101 = !DILocation(line: 646, column: 47, scope: !2095)
!2102 = !DILocation(line: 646, column: 64, scope: !2095)
!2103 = !DILocation(line: 646, column: 64, scope: !2095, atomGroup: 106, atomRank: 2)
!2104 = !DILocation(line: 646, column: 38, scope: !2095)
!2105 = !DILocation(line: 646, column: 45, scope: !2095, atomGroup: 106, atomRank: 1)
!2106 = !DILocation(line: 647, column: 21, scope: !2095)
!2107 = !DILocation(line: 647, column: 47, scope: !2095)
!2108 = !DILocation(line: 647, column: 64, scope: !2095)
!2109 = !DILocation(line: 647, column: 46, scope: !2095)
!2110 = !DILocation(line: 647, column: 73, scope: !2095)
!2111 = !DILocation(line: 647, column: 84, scope: !2095)
!2112 = !DILocation(line: 647, column: 72, scope: !2095)
!2113 = !DILocation(line: 647, column: 29, scope: !2095)
!2114 = !DILocation(line: 647, column: 28, scope: !2095)
!2115 = !DILocation(line: 647, column: 21, scope: !2095, atomGroup: 108, atomRank: 1)
!2116 = !DILocation(line: 650, column: 47, scope: !2117)
!2117 = distinct !DILexicalBlock(scope: !2118, file: !108, line: 649, column: 50)
!2118 = distinct !DILexicalBlock(scope: !2089, file: !108, line: 649, column: 28)
!2119 = !DILocation(line: 650, column: 64, scope: !2117)
!2120 = !DILocation(line: 650, column: 46, scope: !2117)
!2121 = !DILocation(line: 650, column: 73, scope: !2117)
!2122 = !DILocation(line: 650, column: 84, scope: !2117)
!2123 = !DILocation(line: 650, column: 72, scope: !2117)
!2124 = !DILocation(line: 650, column: 29, scope: !2117)
!2125 = !DILocation(line: 650, column: 28, scope: !2117)
!2126 = !DILocation(line: 650, column: 21, scope: !2117, atomGroup: 111, atomRank: 1)
!2127 = !DILocation(line: 653, column: 21, scope: !2128)
!2128 = distinct !DILexicalBlock(scope: !2090, file: !108, line: 653, column: 21)
!2129 = !DILocation(line: 653, column: 32, scope: !2128)
!2130 = !DILocation(line: 653, column: 38, scope: !2128, atomGroup: 112, atomRank: 2)
!2131 = !DILocation(line: 653, column: 38, scope: !2128, atomGroup: 112, atomRank: 1)
!2132 = !DILocation(line: 654, column: 38, scope: !2133, atomGroup: 113, atomRank: 1)
!2133 = distinct !DILexicalBlock(scope: !2128, file: !108, line: 653, column: 51)
!2134 = !DILocation(line: 655, column: 17, scope: !2133)
!2135 = !DILocation(line: 656, column: 36, scope: !2090)
!2136 = !DILocation(line: 656, column: 47, scope: !2090)
!2137 = !DILocation(line: 656, column: 35, scope: !2090)
!2138 = !DILocation(line: 656, column: 17, scope: !2090)
!2139 = !DILocation(line: 657, column: 36, scope: !2090)
!2140 = !DILocation(line: 657, column: 47, scope: !2090)
!2141 = !DILocation(line: 657, column: 35, scope: !2090)
!2142 = !DILocation(line: 657, column: 17, scope: !2090)
!2143 = !DILocation(line: 658, column: 17, scope: !2090)
!2144 = !DILocation(line: 658, column: 28, scope: !2090)
!2145 = !DILocation(line: 658, column: 34, scope: !2090, atomGroup: 114, atomRank: 1)
!2146 = !DILocation(line: 659, column: 13, scope: !2090)
!2147 = !DILocation(line: 663, column: 13, scope: !2148, atomGroup: 116, atomRank: 2)
!2148 = distinct !DILexicalBlock(scope: !1769, file: !108, line: 663, column: 13)
!2149 = !DILocation(line: 663, column: 13, scope: !2148, atomGroup: 116, atomRank: 1)
!2150 = !DILocation(line: 664, column: 41, scope: !2151)
!2151 = distinct !DILexicalBlock(scope: !2148, file: !108, line: 663, column: 17)
!2152 = !DILocation(line: 664, column: 29, scope: !2151)
!2153 = !DILocation(line: 664, column: 13, scope: !2151)
!2154 = !DILocation(line: 665, column: 13, scope: !2151)
!2155 = !DILocation(line: 665, column: 24, scope: !2151)
!2156 = !DILocation(line: 665, column: 30, scope: !2151)
!2157 = !DILocation(line: 665, column: 30, scope: !2151, atomGroup: 117, atomRank: 2)
!2158 = !DILocation(line: 665, column: 30, scope: !2151, atomGroup: 117, atomRank: 1)
!2159 = !DILocation(line: 666, column: 13, scope: !2151)
!2160 = !DILocation(line: 666, column: 24, scope: !2151)
!2161 = !DILocation(line: 666, column: 30, scope: !2151)
!2162 = !DILocation(line: 666, column: 30, scope: !2151, atomGroup: 118, atomRank: 2)
!2163 = !DILocation(line: 666, column: 30, scope: !2151, atomGroup: 118, atomRank: 1)
!2164 = !DILocation(line: 667, column: 13, scope: !2151)
!2165 = !DILocation(line: 667, column: 24, scope: !2151)
!2166 = !DILocation(line: 667, column: 30, scope: !2151, atomGroup: 119, atomRank: 1)
!2167 = !DILocation(line: 668, column: 13, scope: !2151)
!2168 = !DILocation(line: 668, column: 24, scope: !2151)
!2169 = !DILocation(line: 668, column: 29, scope: !2151, atomGroup: 120, atomRank: 1)
!2170 = !DILocation(line: 669, column: 13, scope: !2151)
!2171 = !DILocation(line: 670, column: 9, scope: !2151)
!2172 = !DILocation(line: 675, column: 1, scope: !1689, atomGroup: 122, atomRank: 1)
!2173 = !DISubprogram(name: "UbScore_CountLine", scope: !51, file: !51, line: 236, type: !2174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2174 = !DISubroutineType(types: !2175)
!2175 = !{!44, !992, !44, !44, !44}
!2176 = !DISubprogram(name: "UbScore_PlateGoto", scope: !51, file: !51, line: 239, type: !2177, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2177 = !DISubroutineType(types: !2178)
!2178 = !{null, !968, !44, !44}
!2179 = !DISubprogram(name: "UbScore_ConvertStep", scope: !51, file: !51, line: 237, type: !2180, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2180 = !DISubroutineType(types: !2181)
!2181 = !{!44, !992, !44}
!2182 = !DISubprogram(name: "UbScore_Transfer", scope: !51, file: !51, line: 235, type: !2183, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2183 = !DISubroutineType(types: !2184)
!2184 = !{!44, !961, !961, !44, !2185}
!2185 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !33, line: 21, baseType: !2186)
!2186 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!2187 = distinct !DISubprogram(name: "UbResult_Run", scope: !108, file: !108, line: 724, type: !411, scopeLine: 724, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2188, keyInstructions: true)
!2188 = !{!2189, !2190}
!2189 = !DILocalVariable(name: "section", arg: 1, scope: !2187, file: !108, line: 724, type: !44)
!2190 = !DILocalVariable(name: "result", scope: !2187, file: !108, line: 725, type: !44)
!2191 = distinct !DIAssignID()
!2192 = distinct !DIAssignID()
!2193 = !DILocation(line: 0, scope: !2187)
!2194 = distinct !DIAssignID()
!2195 = !DILocation(line: 727, column: 5, scope: !2187)
!2196 = !DILocation(line: 728, column: 5, scope: !2187)
!2197 = !DILocation(line: 729, column: 5, scope: !2187)
!2198 = !DILocation(line: 730, column: 9, scope: !2199)
!2199 = distinct !DILexicalBlock(scope: !2187, file: !108, line: 729, column: 15)
!2200 = !DILocation(line: 731, column: 9, scope: !2199)
!2201 = !DILocation(line: 732, column: 9, scope: !2199)
!2202 = !DILocation(line: 733, column: 9, scope: !2199)
!2203 = !DILocation(line: 734, column: 9, scope: !2199)
!2204 = !DILocation(line: 735, column: 9, scope: !2199)
!2205 = !DILocation(line: 736, column: 9, scope: !2199)
!2206 = !DILocation(line: 737, column: 9, scope: !2199)
!2207 = !DILocation(line: 0, scope: !241, inlinedAt: !2208)
!2208 = distinct !DILocation(line: 739, column: 9, scope: !2199)
!2209 = !DILocation(line: 681, column: 5, scope: !241, inlinedAt: !2208)
!2210 = !DILocation(line: 681, column: 24, scope: !241, inlinedAt: !2208, atomGroup: 1, atomRank: 1)
!2211 = distinct !DIAssignID()
!2212 = distinct !DIAssignID()
!2213 = !DILocation(line: 683, column: 22, scope: !241, inlinedAt: !2208)
!2214 = !DILocation(line: 683, column: 33, scope: !241, inlinedAt: !2208)
!2215 = !DILocation(line: 683, column: 15, scope: !241, inlinedAt: !2208)
!2216 = !DILocation(line: 683, column: 15, scope: !241, inlinedAt: !2208, atomGroup: 2, atomRank: 2)
!2217 = !DILocation(line: 683, column: 13, scope: !241, inlinedAt: !2208, atomGroup: 2, atomRank: 1)
!2218 = distinct !DIAssignID()
!2219 = !DILocation(line: 684, column: 28, scope: !241, inlinedAt: !2208)
!2220 = !DILocation(line: 684, column: 28, scope: !241, inlinedAt: !2208, atomGroup: 3, atomRank: 2)
!2221 = !DILocation(line: 684, column: 15, scope: !241, inlinedAt: !2208, atomGroup: 3, atomRank: 1)
!2222 = distinct !DIAssignID()
!2223 = !DILocation(line: 685, column: 25, scope: !241, inlinedAt: !2208)
!2224 = !DILocation(line: 685, column: 25, scope: !241, inlinedAt: !2208, atomGroup: 4, atomRank: 2)
!2225 = !DILocation(line: 685, column: 12, scope: !241, inlinedAt: !2208, atomGroup: 4, atomRank: 1)
!2226 = distinct !DIAssignID()
!2227 = !DILocation(line: 686, column: 26, scope: !241, inlinedAt: !2208)
!2228 = !DILocation(line: 686, column: 26, scope: !241, inlinedAt: !2208, atomGroup: 5, atomRank: 2)
!2229 = !DILocation(line: 686, column: 13, scope: !241, inlinedAt: !2208, atomGroup: 5, atomRank: 1)
!2230 = distinct !DIAssignID()
!2231 = !DILocation(line: 687, column: 31, scope: !241, inlinedAt: !2208)
!2232 = !DILocation(line: 687, column: 31, scope: !241, inlinedAt: !2208, atomGroup: 6, atomRank: 2)
!2233 = !DILocation(line: 687, column: 12, scope: !241, inlinedAt: !2208, atomGroup: 6, atomRank: 1)
!2234 = distinct !DIAssignID()
!2235 = !DILocation(line: 688, column: 47, scope: !241, inlinedAt: !2208, atomGroup: 8, atomRank: 1)
!2236 = !DILocation(line: 688, column: 92, scope: !241, inlinedAt: !2208)
!2237 = !DILocation(line: 688, column: 101, scope: !241, inlinedAt: !2208, atomGroup: 10, atomRank: 2)
!2238 = !DILocation(line: 688, column: 106, scope: !241, inlinedAt: !2208, atomGroup: 10, atomRank: 1)
!2239 = !DILocation(line: 688, column: 125, scope: !241, inlinedAt: !2208)
!2240 = !DILocation(line: 688, column: 47, scope: !241, inlinedAt: !2208, atomGroup: 7, atomRank: 2)
!2241 = !DILocation(line: 688, column: 7, scope: !241, inlinedAt: !2208)
!2242 = !DILocation(line: 688, column: 19, scope: !241, inlinedAt: !2208, atomGroup: 7, atomRank: 1)
!2243 = distinct !DIAssignID()
!2244 = !DILocation(line: 689, column: 27, scope: !241, inlinedAt: !2208)
!2245 = !DILocation(line: 689, column: 27, scope: !241, inlinedAt: !2208, atomGroup: 11, atomRank: 2)
!2246 = !DILocation(line: 689, column: 14, scope: !241, inlinedAt: !2208, atomGroup: 11, atomRank: 1)
!2247 = distinct !DIAssignID()
!2248 = distinct !DIAssignID()
!2249 = !DILocation(line: 691, column: 27, scope: !241, inlinedAt: !2208)
!2250 = !DILocation(line: 691, column: 32, scope: !241, inlinedAt: !2208, atomGroup: 14, atomRank: 2)
!2251 = !DILocation(line: 694, column: 15, scope: !241, inlinedAt: !2208)
!2252 = !DILocation(line: 691, column: 16, scope: !241, inlinedAt: !2208, atomGroup: 14, atomRank: 1)
!2253 = !DILocation(line: 691, column: 50, scope: !241, inlinedAt: !2208)
!2254 = !DILocation(line: 691, column: 55, scope: !241, inlinedAt: !2208)
!2255 = !DILocation(line: 691, column: 16, scope: !241, inlinedAt: !2208)
!2256 = !DILocation(line: 691, column: 16, scope: !241, inlinedAt: !2208, atomGroup: 13, atomRank: 2)
!2257 = !DILocation(line: 691, column: 13, scope: !241, inlinedAt: !2208, atomGroup: 13, atomRank: 1)
!2258 = distinct !DIAssignID()
!2259 = !DILocation(line: 692, column: 26, scope: !241, inlinedAt: !2208)
!2260 = !DILocation(line: 692, column: 32, scope: !241, inlinedAt: !2208)
!2261 = !DILocation(line: 692, column: 38, scope: !241, inlinedAt: !2208, atomGroup: 15, atomRank: 2)
!2262 = !DILocation(line: 692, column: 13, scope: !241, inlinedAt: !2208, atomGroup: 15, atomRank: 1)
!2263 = distinct !DIAssignID()
!2264 = !DILocation(line: 693, column: 34, scope: !241, inlinedAt: !2208)
!2265 = !DILocation(line: 693, column: 34, scope: !241, inlinedAt: !2208, atomGroup: 16, atomRank: 2)
!2266 = !DILocation(line: 693, column: 15, scope: !241, inlinedAt: !2208, atomGroup: 16, atomRank: 1)
!2267 = distinct !DIAssignID()
!2268 = !DILocation(line: 694, column: 26, scope: !241, inlinedAt: !2208)
!2269 = !DILocation(line: 694, column: 26, scope: !241, inlinedAt: !2208, atomGroup: 17, atomRank: 2)
!2270 = !DILocation(line: 694, column: 13, scope: !241, inlinedAt: !2208, atomGroup: 17, atomRank: 1)
!2271 = distinct !DIAssignID()
!2272 = !DILocation(line: 695, column: 34, scope: !241, inlinedAt: !2208)
!2273 = !DILocation(line: 695, column: 17, scope: !241, inlinedAt: !2208, atomGroup: 18, atomRank: 3)
!2274 = !DILocation(line: 695, column: 17, scope: !241, inlinedAt: !2208, atomGroup: 18, atomRank: 2)
!2275 = !DILocation(line: 695, column: 15, scope: !241, inlinedAt: !2208, atomGroup: 18, atomRank: 1)
!2276 = distinct !DIAssignID()
!2277 = !DILocation(line: 695, column: 55, scope: !241, inlinedAt: !2208)
!2278 = !DILocation(line: 695, column: 55, scope: !241, inlinedAt: !2208, atomGroup: 19, atomRank: 3)
!2279 = !DILocation(line: 695, column: 55, scope: !241, inlinedAt: !2208, atomGroup: 19, atomRank: 2)
!2280 = !DILocation(line: 695, column: 53, scope: !241, inlinedAt: !2208, atomGroup: 19, atomRank: 1)
!2281 = distinct !DIAssignID()
!2282 = !DILocation(line: 695, column: 93, scope: !241, inlinedAt: !2208)
!2283 = !DILocation(line: 695, column: 93, scope: !241, inlinedAt: !2208, atomGroup: 20, atomRank: 3)
!2284 = !DILocation(line: 695, column: 93, scope: !241, inlinedAt: !2208, atomGroup: 20, atomRank: 2)
!2285 = !DILocation(line: 695, column: 91, scope: !241, inlinedAt: !2208, atomGroup: 20, atomRank: 1)
!2286 = distinct !DIAssignID()
!2287 = !DILocation(line: 696, column: 9, scope: !2288, inlinedAt: !2208)
!2288 = distinct !DILexicalBlock(scope: !241, file: !108, line: 696, column: 9)
!2289 = !DILocation(line: 696, column: 26, scope: !2288, inlinedAt: !2208, atomGroup: 21, atomRank: 2)
!2290 = !DILocation(line: 696, column: 26, scope: !2288, inlinedAt: !2208, atomGroup: 21, atomRank: 1)
!2291 = !DILocation(line: 696, column: 47, scope: !2288, inlinedAt: !2208)
!2292 = !DILocation(line: 696, column: 58, scope: !2288, inlinedAt: !2208)
!2293 = !DILocation(line: 696, column: 45, scope: !2288, inlinedAt: !2208, atomGroup: 22, atomRank: 2)
!2294 = !DILocation(line: 696, column: 41, scope: !2288, inlinedAt: !2208, atomGroup: 22, atomRank: 1)
!2295 = distinct !DIAssignID()
!2296 = !DILocation(line: 696, column: 32, scope: !2288, inlinedAt: !2208)
!2297 = !DILocation(line: 697, column: 17, scope: !287, inlinedAt: !2208, atomGroup: 23, atomRank: 2)
!2298 = !DILocation(line: 697, column: 17, scope: !287, inlinedAt: !2208, atomGroup: 23, atomRank: 1)
!2299 = !DILocation(line: 698, column: 56, scope: !285, inlinedAt: !2208)
!2300 = !DILocation(line: 698, column: 67, scope: !285, inlinedAt: !2208)
!2301 = !DILocation(line: 698, column: 34, scope: !285, inlinedAt: !2208, atomGroup: 24, atomRank: 2)
!2302 = !DILocation(line: 0, scope: !285, inlinedAt: !2208)
!2303 = !DILocation(line: 698, column: 105, scope: !285, inlinedAt: !2208)
!2304 = !DILocation(line: 698, column: 116, scope: !285, inlinedAt: !2208)
!2305 = !DILocation(line: 698, column: 116, scope: !285, inlinedAt: !2208, atomGroup: 25, atomRank: 2)
!2306 = !DILocation(line: 698, column: 232, scope: !285, inlinedAt: !2208)
!2307 = !DILocalVariable(name: "out", arg: 1, scope: !2308, file: !2309, line: 3, type: !293)
!2308 = distinct !DISubprogram(name: "mission100_line", scope: !2309, file: !2309, line: 3, type: !2310, scopeLine: 3, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2312, keyInstructions: true)
!2309 = !DIFile(filename: "port/include/ultimate_text.inc", directory: "/tmp/bt3")
!2310 = !DISubroutineType(types: !2311)
!2311 = !{null, !293, !45, !954, !45}
!2312 = !{!2307, !2313, !2314, !2315, !2316, !2317}
!2313 = !DILocalVariable(name: "capacity", arg: 2, scope: !2308, file: !2309, line: 3, type: !45)
!2314 = !DILocalVariable(name: "table", arg: 3, scope: !2308, file: !2309, line: 3, type: !954)
!2315 = !DILocalVariable(name: "line", arg: 4, scope: !2308, file: !2309, line: 3, type: !45)
!2316 = !DILocalVariable(name: "entries", scope: !2308, file: !2309, line: 4, type: !101)
!2317 = !DILocalVariable(name: "source", scope: !2308, file: !2309, line: 6, type: !102)
!2318 = !DILocation(line: 0, scope: !2308, inlinedAt: !2319)
!2319 = distinct !DILocation(line: 698, column: 200, scope: !285, inlinedAt: !2208)
!2320 = !DILocation(line: 5, column: 9, scope: !2321, inlinedAt: !2319, atomGroup: 2, atomRank: 2)
!2321 = distinct !DILexicalBlock(scope: !2308, file: !2309, line: 5, column: 8)
!2322 = !DILocation(line: 5, column: 14, scope: !2321, inlinedAt: !2319, atomGroup: 2, atomRank: 1)
!2323 = !DILocation(line: 5, column: 39, scope: !2321, inlinedAt: !2319)
!2324 = !DILocation(line: 5, column: 44, scope: !2321, inlinedAt: !2319)
!2325 = !DILocation(line: 5, column: 54, scope: !2321, inlinedAt: !2319)
!2326 = !DILocation(line: 5, column: 42, scope: !2321, inlinedAt: !2319, atomGroup: 4, atomRank: 2)
!2327 = !DILocation(line: 5, column: 22, scope: !2321, inlinedAt: !2319, atomGroup: 4, atomRank: 1)
!2328 = !DILocation(line: 6, column: 56, scope: !2308, inlinedAt: !2319)
!2329 = !DILocation(line: 6, column: 89, scope: !2308, inlinedAt: !2319)
!2330 = !DILocation(line: 6, column: 52, scope: !2308, inlinedAt: !2319)
!2331 = !DILocation(line: 6, column: 52, scope: !2308, inlinedAt: !2319, atomGroup: 6, atomRank: 2)
!2332 = !DILocation(line: 7, column: 8, scope: !2333, inlinedAt: !2319)
!2333 = distinct !DILexicalBlock(scope: !2308, file: !2309, line: 7, column: 8)
!2334 = !DILocation(line: 7, column: 15, scope: !2333, inlinedAt: !2319, atomGroup: 7, atomRank: 2)
!2335 = !DILocation(line: 7, column: 15, scope: !2333, inlinedAt: !2319, atomGroup: 7, atomRank: 1)
!2336 = !DILocation(line: 7, column: 24, scope: !2333, inlinedAt: !2319)
!2337 = !DILocation(line: 700, column: 11, scope: !298, inlinedAt: !2208)
!2338 = !DILocation(line: 700, column: 16, scope: !298, inlinedAt: !2208, atomGroup: 28, atomRank: 2)
!2339 = !DILocation(line: 700, column: 16, scope: !298, inlinedAt: !2208, atomGroup: 28, atomRank: 1)
!2340 = !DILocation(line: 707, column: 43, scope: !296, inlinedAt: !2208)
!2341 = !DILocation(line: 707, column: 47, scope: !296, inlinedAt: !2208)
!2342 = !DILocation(line: 707, column: 53, scope: !296, inlinedAt: !2208)
!2343 = !DILocation(line: 707, column: 70, scope: !296, inlinedAt: !2208)
!2344 = !DILocation(line: 707, column: 51, scope: !296, inlinedAt: !2208)
!2345 = !DILocation(line: 707, column: 9, scope: !297, inlinedAt: !2208, atomGroup: 39, atomRank: 1)
!2346 = !DILocation(line: 701, column: 19, scope: !2347, inlinedAt: !2208)
!2347 = distinct !DILexicalBlock(scope: !298, file: !108, line: 700, column: 22)
!2348 = !DILocation(line: 701, column: 36, scope: !2347, inlinedAt: !2208)
!2349 = !DILocation(line: 701, column: 36, scope: !2347, inlinedAt: !2208, atomGroup: 29, atomRank: 2)
!2350 = !DILocation(line: 701, column: 17, scope: !2347, inlinedAt: !2208, atomGroup: 29, atomRank: 1)
!2351 = distinct !DIAssignID()
!2352 = !DILocation(line: 702, column: 33, scope: !2353, inlinedAt: !2208, atomGroup: 177, atomRank: 1)
!2353 = distinct !DILexicalBlock(scope: !2347, file: !108, line: 702, column: 9)
!2354 = !DILocation(line: 702, column: 9, scope: !2347, inlinedAt: !2208, atomGroup: 178, atomRank: 1)
!2355 = !DILocation(line: 703, column: 51, scope: !2356, inlinedAt: !2208, atomGroup: 33, atomRank: 2)
!2356 = distinct !DILexicalBlock(scope: !2353, file: !108, line: 702, column: 48)
!2357 = !DILocation(line: 703, column: 24, scope: !2356, inlinedAt: !2208, atomGroup: 33, atomRank: 1)
!2358 = !DILocation(line: 704, column: 52, scope: !2356, inlinedAt: !2208)
!2359 = !DILocation(line: 704, column: 55, scope: !2356, inlinedAt: !2208, atomGroup: 34, atomRank: 2)
!2360 = !DILocation(line: 704, column: 25, scope: !2356, inlinedAt: !2208, atomGroup: 34, atomRank: 1)
!2361 = !DILocation(line: 702, column: 33, scope: !2353, inlinedAt: !2208, atomGroup: 31, atomRank: 1)
!2362 = !DILocation(line: 702, column: 9, scope: !2347, inlinedAt: !2208, atomGroup: 32, atomRank: 1)
!2363 = distinct !{!2363, !2364, !2365}
!2364 = !DILocation(line: 702, column: 9, scope: !2347, inlinedAt: !2208)
!2365 = !DILocation(line: 705, column: 9, scope: !2347, inlinedAt: !2208)
!2366 = !DILocation(line: 703, column: 26, scope: !2356, inlinedAt: !2208)
!2367 = !DILocation(line: 703, column: 51, scope: !2356, inlinedAt: !2208, atomGroup: 197, atomRank: 2)
!2368 = !DILocation(line: 703, column: 24, scope: !2356, inlinedAt: !2208, atomGroup: 197, atomRank: 1)
!2369 = !DILocation(line: 704, column: 55, scope: !2356, inlinedAt: !2208, atomGroup: 198, atomRank: 2)
!2370 = !DILocation(line: 704, column: 25, scope: !2356, inlinedAt: !2208, atomGroup: 198, atomRank: 1)
!2371 = !DILocation(line: 702, column: 33, scope: !2353, inlinedAt: !2208, atomGroup: 200, atomRank: 1)
!2372 = !DILocation(line: 702, column: 9, scope: !2347, inlinedAt: !2208, atomGroup: 201, atomRank: 1)
!2373 = !DILocation(line: 703, column: 51, scope: !2356, inlinedAt: !2208, atomGroup: 202, atomRank: 2)
!2374 = !DILocation(line: 703, column: 24, scope: !2356, inlinedAt: !2208, atomGroup: 202, atomRank: 1)
!2375 = !DILocation(line: 704, column: 55, scope: !2356, inlinedAt: !2208, atomGroup: 203, atomRank: 2)
!2376 = !DILocation(line: 704, column: 25, scope: !2356, inlinedAt: !2208, atomGroup: 203, atomRank: 1)
!2377 = !DILocation(line: 702, column: 33, scope: !2353, inlinedAt: !2208, atomGroup: 205, atomRank: 1)
!2378 = !DILocation(line: 702, column: 9, scope: !2347, inlinedAt: !2208, atomGroup: 206, atomRank: 1)
!2379 = !DILocation(line: 703, column: 51, scope: !2356, inlinedAt: !2208, atomGroup: 207, atomRank: 2)
!2380 = !DILocation(line: 703, column: 24, scope: !2356, inlinedAt: !2208, atomGroup: 207, atomRank: 1)
!2381 = !DILocation(line: 704, column: 55, scope: !2356, inlinedAt: !2208, atomGroup: 208, atomRank: 2)
!2382 = !DILocation(line: 704, column: 25, scope: !2356, inlinedAt: !2208, atomGroup: 208, atomRank: 1)
!2383 = !DILocation(line: 702, column: 9, scope: !2347, inlinedAt: !2208, atomGroup: 211, atomRank: 1)
!2384 = !DILocation(line: 0, scope: !295, inlinedAt: !2208)
!2385 = !DILocation(line: 710, column: 71, scope: !295, inlinedAt: !2208)
!2386 = !DILocation(line: 710, column: 60, scope: !295, inlinedAt: !2208)
!2387 = !DILocation(line: 710, column: 94, scope: !295, inlinedAt: !2208)
!2388 = !DILocation(line: 710, column: 77, scope: !295, inlinedAt: !2208)
!2389 = !DILocation(line: 710, column: 107, scope: !295, inlinedAt: !2208)
!2390 = !DILocation(line: 0, scope: !2308, inlinedAt: !2391)
!2391 = distinct !DILocation(line: 710, column: 13, scope: !295, inlinedAt: !2208)
!2392 = !DILocation(line: 5, column: 9, scope: !2321, inlinedAt: !2391, atomGroup: 2, atomRank: 2)
!2393 = !DILocation(line: 5, column: 14, scope: !2321, inlinedAt: !2391, atomGroup: 2, atomRank: 1)
!2394 = !DILocation(line: 5, column: 39, scope: !2321, inlinedAt: !2391)
!2395 = !DILocation(line: 5, column: 44, scope: !2321, inlinedAt: !2391)
!2396 = !DILocation(line: 5, column: 54, scope: !2321, inlinedAt: !2391)
!2397 = !DILocation(line: 5, column: 42, scope: !2321, inlinedAt: !2391, atomGroup: 4, atomRank: 2)
!2398 = !DILocation(line: 5, column: 22, scope: !2321, inlinedAt: !2391, atomGroup: 4, atomRank: 1)
!2399 = !DILocation(line: 6, column: 56, scope: !2308, inlinedAt: !2391)
!2400 = !DILocation(line: 6, column: 89, scope: !2308, inlinedAt: !2391)
!2401 = !DILocation(line: 6, column: 52, scope: !2308, inlinedAt: !2391)
!2402 = !DILocation(line: 6, column: 52, scope: !2308, inlinedAt: !2391, atomGroup: 6, atomRank: 2)
!2403 = !DILocation(line: 7, column: 8, scope: !2333, inlinedAt: !2391)
!2404 = !DILocation(line: 7, column: 15, scope: !2333, inlinedAt: !2391, atomGroup: 7, atomRank: 2)
!2405 = !DILocation(line: 7, column: 15, scope: !2333, inlinedAt: !2391, atomGroup: 7, atomRank: 1)
!2406 = !DILocation(line: 7, column: 24, scope: !2333, inlinedAt: !2391)
!2407 = !DILocation(line: 711, column: 27, scope: !295, inlinedAt: !2208)
!2408 = !DILocation(line: 707, column: 33, scope: !296, inlinedAt: !2208)
!2409 = !DILocation(line: 711, column: 57, scope: !295, inlinedAt: !2208)
!2410 = !DILocation(line: 711, column: 60, scope: !295, inlinedAt: !2208, atomGroup: 41, atomRank: 2)
!2411 = !DILocation(line: 711, column: 25, scope: !295, inlinedAt: !2208, atomGroup: 41, atomRank: 1)
!2412 = !DILocation(line: 712, column: 13, scope: !295, inlinedAt: !2208)
!2413 = !DILocation(line: 712, column: 13, scope: !295, inlinedAt: !2208, atomGroup: 42, atomRank: 2)
!2414 = !DILocation(line: 712, column: 13, scope: !295, inlinedAt: !2208, atomGroup: 42, atomRank: 1)
!2415 = distinct !DIAssignID()
!2416 = !DILocation(line: 707, column: 9, scope: !297, inlinedAt: !2208, atomGroup: 179, atomRank: 1)
!2417 = !DILocation(line: 5, column: 9, scope: !2321, inlinedAt: !2391, atomGroup: 180, atomRank: 2)
!2418 = !DILocation(line: 5, column: 14, scope: !2321, inlinedAt: !2391, atomGroup: 180, atomRank: 1)
!2419 = !DILocation(line: 5, column: 42, scope: !2321, inlinedAt: !2391, atomGroup: 181, atomRank: 2)
!2420 = !DILocation(line: 5, column: 22, scope: !2321, inlinedAt: !2391, atomGroup: 181, atomRank: 1)
!2421 = !DILocation(line: 6, column: 52, scope: !2308, inlinedAt: !2391, atomGroup: 182, atomRank: 2)
!2422 = !DILocation(line: 7, column: 15, scope: !2333, inlinedAt: !2391, atomGroup: 183, atomRank: 2)
!2423 = !DILocation(line: 7, column: 15, scope: !2333, inlinedAt: !2391, atomGroup: 183, atomRank: 1)
!2424 = !DILocation(line: 711, column: 60, scope: !295, inlinedAt: !2208, atomGroup: 184, atomRank: 2)
!2425 = !DILocation(line: 711, column: 25, scope: !295, inlinedAt: !2208, atomGroup: 184, atomRank: 1)
!2426 = !DILocation(line: 712, column: 13, scope: !295, inlinedAt: !2208, atomGroup: 185, atomRank: 2)
!2427 = !DILocation(line: 712, column: 13, scope: !295, inlinedAt: !2208, atomGroup: 185, atomRank: 1)
!2428 = !DILocation(line: 707, column: 9, scope: !297, inlinedAt: !2208, atomGroup: 188, atomRank: 1)
!2429 = !DILocation(line: 5, column: 9, scope: !2321, inlinedAt: !2391, atomGroup: 189, atomRank: 2)
!2430 = !DILocation(line: 5, column: 14, scope: !2321, inlinedAt: !2391, atomGroup: 189, atomRank: 1)
!2431 = !DILocation(line: 5, column: 42, scope: !2321, inlinedAt: !2391, atomGroup: 190, atomRank: 2)
!2432 = !DILocation(line: 5, column: 22, scope: !2321, inlinedAt: !2391, atomGroup: 190, atomRank: 1)
!2433 = !DILocation(line: 6, column: 52, scope: !2308, inlinedAt: !2391, atomGroup: 191, atomRank: 2)
!2434 = !DILocation(line: 7, column: 15, scope: !2333, inlinedAt: !2391, atomGroup: 192, atomRank: 2)
!2435 = !DILocation(line: 7, column: 15, scope: !2333, inlinedAt: !2391, atomGroup: 192, atomRank: 1)
!2436 = !DILocation(line: 711, column: 60, scope: !295, inlinedAt: !2208, atomGroup: 193, atomRank: 2)
!2437 = !DILocation(line: 711, column: 25, scope: !295, inlinedAt: !2208, atomGroup: 193, atomRank: 1)
!2438 = !DILocation(line: 712, column: 13, scope: !295, inlinedAt: !2208, atomGroup: 194, atomRank: 2)
!2439 = !DILocation(line: 712, column: 13, scope: !295, inlinedAt: !2208, atomGroup: 194, atomRank: 1)
!2440 = !DILocation(line: 707, column: 27, scope: !296, inlinedAt: !2208, atomGroup: 196, atomRank: 1)
!2441 = !DILocation(line: 715, column: 9, scope: !2442, inlinedAt: !2208)
!2442 = distinct !DILexicalBlock(scope: !241, file: !108, line: 715, column: 9)
!2443 = !DILocation(line: 715, column: 20, scope: !2442, inlinedAt: !2208)
!2444 = !DILocation(line: 715, column: 9, scope: !2442, inlinedAt: !2208, atomGroup: 45, atomRank: 2)
!2445 = !DILocation(line: 715, column: 25, scope: !2442, inlinedAt: !2208, atomGroup: 45, atomRank: 1)
!2446 = !DILocation(line: 716, column: 22, scope: !2442, inlinedAt: !2208, atomGroup: 47, atomRank: 2)
!2447 = !DILocation(line: 716, column: 20, scope: !2442, inlinedAt: !2208, atomGroup: 47, atomRank: 1)
!2448 = distinct !DIAssignID()
!2449 = !DILocation(line: 716, column: 9, scope: !2442, inlinedAt: !2208)
!2450 = !DILocalVariable(name: "v", arg: 1, scope: !2451, file: !2452, line: 7, type: !2455)
!2451 = distinct !DISubprogram(name: "ultimate_result_opponents", scope: !2452, file: !2452, line: 7, type: !2453, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2456, keyInstructions: true)
!2452 = !DIFile(filename: "port/include/ultimate_result_publish.inc", directory: "/tmp/bt3")
!2453 = !DISubroutineType(types: !2454)
!2454 = !{null, !2455}
!2455 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !246, size: 64)
!2456 = !{!2450, !2457, !2458}
!2457 = !DILocalVariable(name: "i", scope: !2451, file: !2452, line: 8, type: !44)
!2458 = !DILocalVariable(name: "chara", scope: !2459, file: !2452, line: 12, type: !44)
!2459 = distinct !DILexicalBlock(scope: !2460, file: !2452, line: 11, column: 65)
!2460 = distinct !DILexicalBlock(scope: !2451, file: !2452, line: 11, column: 5)
!2461 = !DILocation(line: 0, scope: !2451, inlinedAt: !2462)
!2462 = distinct !DILocation(line: 718, column: 9, scope: !2442, inlinedAt: !2208)
!2463 = !DILocation(line: 9, column: 20, scope: !2464, inlinedAt: !2462, atomGroup: 1, atomRank: 2)
!2464 = distinct !DILexicalBlock(scope: !2451, file: !2452, line: 9, column: 9)
!2465 = !DILocation(line: 9, column: 20, scope: !2464, inlinedAt: !2462, atomGroup: 1, atomRank: 1)
!2466 = !DILocation(line: 11, column: 21, scope: !2460, inlinedAt: !2462)
!2467 = !DILocation(line: 11, column: 19, scope: !2460, inlinedAt: !2462, atomGroup: 174, atomRank: 2)
!2468 = !DILocation(line: 11, column: 5, scope: !2451, inlinedAt: !2462, atomGroup: 175, atomRank: 1)
!2469 = !DILocation(line: 12, column: 21, scope: !2459, inlinedAt: !2462, atomGroup: 6, atomRank: 2)
!2470 = !DILocation(line: 0, scope: !2459, inlinedAt: !2462)
!2471 = !DILocation(line: 13, column: 19, scope: !2472, inlinedAt: !2462, atomGroup: 7, atomRank: 2)
!2472 = distinct !DILexicalBlock(scope: !2459, file: !2452, line: 13, column: 13)
!2473 = !DILocation(line: 13, column: 24, scope: !2472, inlinedAt: !2462, atomGroup: 7, atomRank: 1)
!2474 = !DILocation(line: 14, column: 24, scope: !2475, inlinedAt: !2462)
!2475 = distinct !DILexicalBlock(scope: !2472, file: !2452, line: 13, column: 41)
!2476 = !DILocation(line: 14, column: 13, scope: !2475, inlinedAt: !2462)
!2477 = !DILocation(line: 14, column: 34, scope: !2475, inlinedAt: !2462, atomGroup: 9, atomRank: 1)
!2478 = !DILocation(line: 15, column: 42, scope: !2475, inlinedAt: !2462, atomGroup: 10, atomRank: 2)
!2479 = !DILocation(line: 15, column: 36, scope: !2475, inlinedAt: !2462)
!2480 = !DILocation(line: 15, column: 36, scope: !2475, inlinedAt: !2462, atomGroup: 11, atomRank: 2)
!2481 = !DILocation(line: 15, column: 36, scope: !2475, inlinedAt: !2462, atomGroup: 11, atomRank: 1)
!2482 = distinct !DIAssignID()
!2483 = !DILocation(line: 15, column: 13, scope: !2475, inlinedAt: !2462)
!2484 = !DILocation(line: 15, column: 40, scope: !2475, inlinedAt: !2462, atomGroup: 10, atomRank: 1)
!2485 = !DILocation(line: 16, column: 9, scope: !2475, inlinedAt: !2462)
!2486 = !DILocation(line: 11, column: 60, scope: !2460, inlinedAt: !2462, atomGroup: 12, atomRank: 2)
!2487 = !DILocation(line: 11, column: 19, scope: !2460, inlinedAt: !2462, atomGroup: 4, atomRank: 2)
!2488 = !DILocation(line: 11, column: 50, scope: !2460, inlinedAt: !2462, atomGroup: 4, atomRank: 1)
!2489 = !DILocation(line: 11, column: 5, scope: !2451, inlinedAt: !2462, atomGroup: 5, atomRank: 1)
!2490 = distinct !{!2490, !2491, !2492}
!2491 = !DILocation(line: 11, column: 5, scope: !2451, inlinedAt: !2462)
!2492 = !DILocation(line: 17, column: 5, scope: !2451, inlinedAt: !2462)
!2493 = !DILocation(line: 719, column: 5, scope: !241, inlinedAt: !2208)
!2494 = !DILocation(line: 720, column: 1, scope: !241, inlinedAt: !2208)
!2495 = !DILocation(line: 740, column: 34, scope: !2199)
!2496 = !DILocation(line: 740, column: 45, scope: !2199)
!2497 = !DILocation(line: 740, column: 50, scope: !2199)
!2498 = !DILocation(line: 740, column: 125, scope: !2199)
!2499 = !DILocation(line: 740, column: 114, scope: !2199)
!2500 = !DILocation(line: 740, column: 9, scope: !2199)
!2501 = !DILocation(line: 742, column: 9, scope: !2199)
!2502 = !DILocation(line: 743, column: 9, scope: !2199)
!2503 = !DILocation(line: 744, column: 9, scope: !2199)
!2504 = !DILocation(line: 745, column: 13, scope: !2505)
!2505 = distinct !DILexicalBlock(scope: !2199, file: !108, line: 745, column: 13)
!2506 = !DILocation(line: 745, column: 13, scope: !2505, atomGroup: 2, atomRank: 2)
!2507 = !DILocation(line: 745, column: 13, scope: !2505, atomGroup: 2, atomRank: 1)
!2508 = !DILocation(line: 746, column: 19, scope: !2509)
!2509 = distinct !DILexicalBlock(scope: !2510, file: !108, line: 746, column: 17)
!2510 = distinct !DILexicalBlock(scope: !2505, file: !108, line: 745, column: 35)
!2511 = !DILocation(line: 746, column: 30, scope: !2509)
!2512 = !DILocation(line: 746, column: 36, scope: !2509)
!2513 = !DILocation(line: 746, column: 36, scope: !2509, atomGroup: 3, atomRank: 2)
!2514 = !DILocation(line: 746, column: 41, scope: !2509, atomGroup: 3, atomRank: 1)
!2515 = !DILocation(line: 746, column: 65, scope: !2509)
!2516 = !DILocation(line: 746, column: 71, scope: !2509)
!2517 = !DILocation(line: 746, column: 71, scope: !2509, atomGroup: 4, atomRank: 2)
!2518 = !DILocation(line: 746, column: 41, scope: !2509, atomGroup: 4, atomRank: 1)
!2519 = !DILocation(line: 747, column: 34, scope: !2520, atomGroup: 5, atomRank: 2)
!2520 = distinct !DILexicalBlock(scope: !2509, file: !108, line: 746, column: 77)
!2521 = !DILocation(line: 747, column: 34, scope: !2520, atomGroup: 5, atomRank: 1)
!2522 = !DILocation(line: 748, column: 13, scope: !2520)
!2523 = !DILocation(line: 750, column: 13, scope: !2524)
!2524 = distinct !DILexicalBlock(scope: !2199, file: !108, line: 750, column: 13)
!2525 = !DILocation(line: 750, column: 13, scope: !2524, atomGroup: 6, atomRank: 2)
!2526 = !DILocation(line: 750, column: 13, scope: !2524, atomGroup: 6, atomRank: 1)
!2527 = !DILocation(line: 751, column: 13, scope: !2528)
!2528 = distinct !DILexicalBlock(scope: !2524, file: !108, line: 750, column: 38)
!2529 = !DILocation(line: 752, column: 13, scope: !2528)
!2530 = !DILocation(line: 753, column: 13, scope: !2528, atomGroup: 7, atomRank: 1)
!2531 = !DILocation(line: 755, column: 13, scope: !2532)
!2532 = distinct !DILexicalBlock(scope: !2199, file: !108, line: 755, column: 13)
!2533 = !DILocation(line: 755, column: 13, scope: !2532, atomGroup: 8, atomRank: 2)
!2534 = !DILocation(line: 755, column: 13, scope: !2532, atomGroup: 8, atomRank: 1)
!2535 = !DILocation(line: 758, column: 13, scope: !2536)
!2536 = distinct !DILexicalBlock(scope: !2199, file: !108, line: 758, column: 13)
!2537 = !DILocation(line: 758, column: 24, scope: !2536)
!2538 = !DILocation(line: 758, column: 30, scope: !2536)
!2539 = !DILocation(line: 758, column: 30, scope: !2536, atomGroup: 10, atomRank: 2)
!2540 = !DILocation(line: 758, column: 30, scope: !2536, atomGroup: 10, atomRank: 1)
!2541 = !DILocation(line: 759, column: 28, scope: !2542)
!2542 = distinct !DILexicalBlock(scope: !2543, file: !108, line: 759, column: 17)
!2543 = distinct !DILexicalBlock(scope: !2536, file: !108, line: 758, column: 35)
!2544 = !DILocation(line: 759, column: 34, scope: !2542, atomGroup: 11, atomRank: 2)
!2545 = !DILocation(line: 759, column: 34, scope: !2542, atomGroup: 11, atomRank: 1)
!2546 = !DILocation(line: 760, column: 17, scope: !2547)
!2547 = distinct !DILexicalBlock(scope: !2542, file: !108, line: 759, column: 40)
!2548 = !DILocation(line: 761, column: 13, scope: !2547)
!2549 = !DILocation(line: 762, column: 31, scope: !2550)
!2550 = distinct !DILexicalBlock(scope: !2536, file: !108, line: 762, column: 20)
!2551 = !DILocation(line: 762, column: 40, scope: !2550, atomGroup: 12, atomRank: 2)
!2552 = !DILocation(line: 762, column: 40, scope: !2550, atomGroup: 12, atomRank: 1)
!2553 = !DILocation(line: 763, column: 13, scope: !2554)
!2554 = distinct !DILexicalBlock(scope: !2550, file: !108, line: 762, column: 46)
!2555 = !DILocation(line: 764, column: 9, scope: !2554)
!2556 = !DILocation(line: 767, column: 5, scope: !2187)
!2557 = !DILocation(line: 768, column: 5, scope: !2187)
!2558 = !DILocation(line: 163, column: 5, scope: !1005, inlinedAt: !2559)
!2559 = distinct !DILocation(line: 770, column: 5, scope: !2187)
!2560 = !DILocation(line: 0, scope: !1005, inlinedAt: !2559)
!2561 = !DILocation(line: 165, column: 24, scope: !1011, inlinedAt: !2559)
!2562 = !DILocation(line: 165, column: 35, scope: !1011, inlinedAt: !2559)
!2563 = !DILocation(line: 165, column: 23, scope: !1011, inlinedAt: !2559)
!2564 = !DILocation(line: 165, column: 9, scope: !1011, inlinedAt: !2559)
!2565 = !DILocation(line: 167, column: 9, scope: !1017, inlinedAt: !2559)
!2566 = !DILocation(line: 167, column: 20, scope: !1017, inlinedAt: !2559)
!2567 = !DILocation(line: 167, column: 24, scope: !1017, inlinedAt: !2559, atomGroup: 6, atomRank: 2)
!2568 = !DILocation(line: 167, column: 24, scope: !1017, inlinedAt: !2559, atomGroup: 6, atomRank: 1)
!2569 = !DILocation(line: 168, column: 19, scope: !1022, inlinedAt: !2559)
!2570 = !DILocation(line: 168, column: 9, scope: !1022, inlinedAt: !2559)
!2571 = !DILocation(line: 169, column: 9, scope: !1022, inlinedAt: !2559)
!2572 = !DILocation(line: 169, column: 20, scope: !1022, inlinedAt: !2559)
!2573 = !DILocation(line: 169, column: 24, scope: !1022, inlinedAt: !2559, atomGroup: 7, atomRank: 1)
!2574 = !DILocation(line: 171, column: 9, scope: !1028, inlinedAt: !2559)
!2575 = !DILocation(line: 170, column: 5, scope: !1022, inlinedAt: !2559)
!2576 = !DILocation(line: 171, column: 19, scope: !1028, inlinedAt: !2559, atomGroup: 8, atomRank: 2)
!2577 = !DILocation(line: 171, column: 19, scope: !1028, inlinedAt: !2559, atomGroup: 8, atomRank: 1)
!2578 = !DILocation(line: 172, column: 19, scope: !1033, inlinedAt: !2559)
!2579 = !DILocation(line: 172, column: 9, scope: !1033, inlinedAt: !2559)
!2580 = !DILocation(line: 173, column: 19, scope: !1033, inlinedAt: !2559, atomGroup: 9, atomRank: 1)
!2581 = !DILocation(line: 174, column: 5, scope: !1033, inlinedAt: !2559)
!2582 = !DILocation(line: 771, column: 5, scope: !2187)
!2583 = !DILocation(line: 772, column: 5, scope: !2187, atomGroup: 14, atomRank: 1)
!2584 = !DISubprogram(name: "ColorFade_StartIn", scope: !39, file: !39, line: 139, type: !2585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2585 = !DISubroutineType(types: !2586)
!2586 = !{null, !44, !44, !44, !44}
!2587 = !DISubprogram(name: "Gfx_BeginFrame", scope: !39, file: !39, line: 133, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2588 = !DISubprogram(name: "Pad_Update", scope: !2589, file: !2589, line: 145, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2589 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!2590 = !DISubprogram(name: "Snd_Update", scope: !39, file: !39, line: 131, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2591 = !DISubprogram(name: "ColorFade_Update", scope: !39, file: !39, line: 141, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2592 = !DISubprogram(name: "ColorFade_Draw", scope: !39, file: !39, line: 142, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2593 = !DISubprogram(name: "Port_UltimateDeckPublish", scope: !6, file: !6, line: 50, type: !2594, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2594 = !DISubroutineType(types: !2595)
!2595 = !{null, !5, !45}
!2596 = !DISubprogram(name: "Gfx_EndFrame", scope: !39, file: !39, line: 134, type: !449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2597 = !DISubprogram(name: "Dma_Flush", scope: !39, file: !39, line: 135, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2598 = !DISubprogram(name: "File_Stub264D90", scope: !39, file: !39, line: 137, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2599 = !DISubprogram(name: "ColorFade_IsInDone", scope: !39, file: !39, line: 143, type: !973, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2600 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !39, file: !39, line: 145, type: !973, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2601 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !39, file: !39, line: 129, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2602 = !DISubprogram(name: "Voice_FadeOutStep", scope: !39, file: !39, line: 128, type: !449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2603 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !39, file: !39, line: 144, type: !973, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2604 = !DISubprogram(name: "ColorFade_StartOut", scope: !39, file: !39, line: 140, type: !2585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2605 = !DISubprogram(name: "Port_UltimateResult", scope: !6, file: !6, line: 48, type: !2606, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2606 = !DISubroutineType(types: !2607)
!2607 = !{null, !2608}
!2608 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2609, size: 64)
!2609 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !246)
!2610 = !DISubprogram(name: "Dma_ResetBuffers", scope: !39, file: !39, line: 136, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2611 = !DISubprogram(name: "Port_UltimatePoolRoster", scope: !6, file: !6, line: 46, type: !2612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2612 = !DISubroutineType(types: !2613)
!2613 = !{!45, !2614, !2614, !45}
!2614 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !45, size: 64)
!2615 = !DISubprogram(name: "PortA11y_Utf8", scope: !2309, file: !2309, line: 2, type: !2616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2616 = !DISubroutineType(types: !2617)
!2617 = !{!45, !293, !45, !102}
!2618 = !DISubprogram(name: "BattleSide_GetMemberCount", scope: !2452, file: !2452, line: 3, type: !411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2619 = !DISubprogram(name: "BattleSide_GetMemberChara", scope: !2452, file: !2452, line: 4, type: !2620, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2620 = !DISubroutineType(types: !2621)
!2621 = !{!44, !44, !44}
!2622 = !DISubprogram(name: "BattleSide_GetMemberCostume", scope: !2452, file: !2452, line: 5, type: !2620, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

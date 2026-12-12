; ModuleID = '/tmp/bt3/src/menu/menu_s_c.c'
source_filename = "/tmp/bt3/src/menu/menu_s_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.ColorFade = type { i32, i8, i8, i8, i8, i32, i32 }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.SScoreLine = type { i32, i32, i32 }
%struct.MTextBox = type { [140 x i8] }
%struct.UltimateResultView = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [3 x i32], i32, [8 x i32], [8 x i32], [4 x i32], [4 x i32], [96 x i8], [112 x i8], [3 x [96 x i8]] }

@gSurvResult = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMenuArc3 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@gSaveData = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_17go\00", align 1, !dbg !77
@.str.1 = private unnamed_addr constant [18 x i8] c"mc_guide_17go_eye\00", align 1, !dbg !84
@.str.2 = private unnamed_addr constant [20 x i8] c"mc_guide_17go_mouth\00", align 1, !dbg !89
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_window_plate01\00", align 1, !dbg !94
@.str.4 = private unnamed_addr constant [18 x i8] c"mc_window_text1_0\00", align 1, !dbg !96
@.str.5 = private unnamed_addr constant [14 x i8] c"mc_win_text02\00", align 1, !dbg !98
@.str.6 = private unnamed_addr constant [14 x i8] c"mc_win_text03\00", align 1, !dbg !100
@.str.7 = private unnamed_addr constant [20 x i8] c"mc_yajirusi_icon_up\00", align 1, !dbg !102
@.str.8 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_down\00", align 1, !dbg !104
@.str.9 = private unnamed_addr constant [19 x i8] c"mc_point_plate%02d\00", align 1, !dbg !109
@.str.10 = private unnamed_addr constant [20 x i8] c"mc_percent_suji%02d\00", align 1, !dbg !114
@.str.11 = private unnamed_addr constant [15 x i8] c"mc_pt_suji%02d\00", align 1, !dbg !116
@.str.12 = private unnamed_addr constant [19 x i8] c"mc_bonus_plate%02d\00", align 1, !dbg !121
@.str.13 = private unnamed_addr constant [18 x i8] c"mc_bonus_karisize\00", align 1, !dbg !123
@.str.14 = private unnamed_addr constant [18 x i8] c"mc_point_suji%02d\00", align 1, !dbg !125
@.str.15 = private unnamed_addr constant [14 x i8] c"mc_bonus_text\00", align 1, !dbg !127
@.str.16 = private unnamed_addr constant [14 x i8] c"mc_pt_percent\00", align 1, !dbg !129
@.str.17 = private unnamed_addr constant [17 x i8] c"mc_time_suji%02d\00", align 1, !dbg !131
@.str.18 = private unnamed_addr constant [15 x i8] c"mc_bonus_title\00", align 1, !dbg !136
@.str.19 = private unnamed_addr constant [14 x i8] c"mc_win_text04\00", align 1, !dbg !138
@.str.20 = private unnamed_addr constant [19 x i8] c"mc_henkan_suji%02d\00", align 1, !dbg !140
@.str.21 = private unnamed_addr constant [15 x i8] c"mc_time_text03\00", align 1, !dbg !142
@.str.22 = private unnamed_addr constant [19 x i8] c"mc_zpoint_suji%02d\00", align 1, !dbg !144
@.str.23 = private unnamed_addr constant [15 x i8] c"mc_time_text02\00", align 1, !dbg !146
@.str.24 = private unnamed_addr constant [18 x i8] c"mc_score_suji%02d\00", align 1, !dbg !148
@.str.25 = private unnamed_addr constant [18 x i8] c"mc_rankmoji_anime\00", align 1, !dbg !150
@.str.26 = private unnamed_addr constant [18 x i8] c"mc_newrecord_text\00", align 1, !dbg !152
@.str.27 = private unnamed_addr constant [16 x i8] c"mc_item_plate00\00", align 1, !dbg !154
@.str.28 = private unnamed_addr constant [18 x i8] c"mc_item_text_kari\00", align 1, !dbg !159
@.str.29 = private unnamed_addr constant [12 x i8] c"mc_win_text\00", align 1, !dbg !161
@.str.30 = private unnamed_addr constant [9 x i8] c"fl_start\00", align 1, !dbg !166
@.str.31 = private unnamed_addr constant [13 x i8] c"mc_lose_text\00", align 1, !dbg !171
@.str.32 = private unnamed_addr constant [13 x i8] c"fl_zpoint_in\00", align 1, !dbg !176
@.str.33 = private unnamed_addr constant [14 x i8] c"fl_itemget_in\00", align 1, !dbg !178
@.str.34 = private unnamed_addr constant [18 x i8] c"fl_battlebonus_in\00", align 1, !dbg !180
@.str.35 = private unnamed_addr constant [22 x i8] c"fl_battlebonus_out_in\00", align 1, !dbg !182
@.str.36 = private unnamed_addr constant [18 x i8] c"fl_hyouka_rank_in\00", align 1, !dbg !184
@.str.37 = private unnamed_addr constant [11 x i8] c"fl_rank_in\00", align 1, !dbg !186
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.38 = private unnamed_addr constant [18 x i8] c"fl_hyouka_menu_in\00", align 1, !dbg !191
@.str.39 = private unnamed_addr constant [20 x i8] c"fl_battle_cansel_in\00", align 1, !dbg !193
@.str.40 = private unnamed_addr constant [22 x i8] c"fl_battlebonus_cancel\00", align 1, !dbg !195
@.str.41 = private unnamed_addr constant [17 x i8] c"fl_hyouka_cansel\00", align 1, !dbg !197
@.str.42 = private unnamed_addr constant [25 x i8] c"fl_hyoukakarazpoint_trig\00", align 1, !dbg !199
@.str.43 = private unnamed_addr constant [15 x i8] c"fl_zpoint_trig\00", align 1, !dbg !204
@.str.44 = private unnamed_addr constant [14 x i8] c"fl_zpoint_out\00", align 1, !dbg !206
@.str.45 = private unnamed_addr constant [15 x i8] c"fl_itemget_out\00", align 1, !dbg !208
@gColorFade = external local_unnamed_addr global %struct.ColorFade, align 4
@ultimate_publish_result.phases = internal unnamed_addr constant [6 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 10], align 16, !dbg !210

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvResult_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !384 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !396
    #dbg_assign(i1 poison, !389, !DIExpression(), !396, ptr %2, !DIExpression(), !397)
    #dbg_value(i32 %0, !388, !DIExpression(), !397)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !398
    #dbg_assign(ptr addrspace(271) null, !389, !DIExpression(), !399, ptr %2, !DIExpression(), !397)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 2040, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !400
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !401
  store ptr addrspace(271) %4, ptr @gSurvResult, align 4, !dbg !402
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 2040) #5, !dbg !403
  %6 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !404
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !405
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !405
  %9 = and i32 %8, -4, !dbg !406
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !407
  %11 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !408
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !409
  %12 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !410
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !411
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !410
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #5, !dbg !412
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !413
  %17 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !414
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !415
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !416
  %19 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !417
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !418
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !418
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !419
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !419
  %24 = and i32 %23, -4, !dbg !420
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !421
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !422, !DIAssignID !423
    #dbg_assign(ptr addrspace(271) %25, !389, !DIExpression(), !423, ptr %2, !DIExpression(), !397)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !424
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #5, !dbg !425
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !426
  %28 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !427
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1052, !dbg !428
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !429
  %30 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !430
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !431
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !431
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !432
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !432
  %35 = and i32 %34, -4, !dbg !433
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !434
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !435, !DIAssignID !436
    #dbg_assign(ptr addrspace(271) %36, !389, !DIExpression(), !436, ptr %2, !DIExpression(), !397)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !437
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #5, !dbg !438
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !439
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !440
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !440
  %41 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !441
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1204, !dbg !441
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !442
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !443
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !444
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !444
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !445
  %47 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !446
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1208, !dbg !446
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !447
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !448
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !449
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !449
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 192, !dbg !450
  %53 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !451
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1212, !dbg !451
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !452
  %55 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !453
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !454
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !454
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !455
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !455
  %60 = and i32 %59, -4, !dbg !456
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 %60, !dbg !457
  store ptr addrspace(271) %61, ptr %2, align 4, !dbg !458, !DIAssignID !459
    #dbg_assign(ptr addrspace(271) %61, !389, !DIExpression(), !459, ptr %2, !DIExpression(), !397)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !460
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %62, ptr noundef %62) #5, !dbg !461
  %63 = load ptr addrspace(271), ptr %2, align 4, !dbg !462
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !463
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !463
  %66 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !464
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 1056, !dbg !465
  store ptr addrspace(271) %65, ptr addrspace(271) %67, align 4, !dbg !466
  %68 = load ptr addrspace(271), ptr %2, align 4, !dbg !467
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !468
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !468
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 192, !dbg !469
  %72 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !470
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1060, !dbg !470
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !471
  %74 = load ptr addrspace(271), ptr %2, align 4, !dbg !472
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !473
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !473
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 384, !dbg !474
  %78 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !475
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 1168, !dbg !475
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !476
  %80 = load ptr addrspace(271), ptr %2, align 4, !dbg !477
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !478
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !478
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 448, !dbg !479
  %84 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !480
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1132, !dbg !480
  store ptr addrspace(271) %83, ptr addrspace(271) %85, align 4, !dbg !481
  %86 = load ptr addrspace(271), ptr %2, align 4, !dbg !482
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !483
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !483
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 512, !dbg !484
  %90 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !485
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 1120, !dbg !485
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !486
  %92 = load ptr addrspace(271), ptr %2, align 4, !dbg !487
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !488
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !488
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 768, !dbg !489
  %96 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !490
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 1200, !dbg !490
  store ptr addrspace(271) %95, ptr addrspace(271) %97, align 4, !dbg !491
  %98 = load ptr addrspace(271), ptr %2, align 4, !dbg !492
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !493
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !493
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 832, !dbg !494
  %102 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !495
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 1188, !dbg !495
  store ptr addrspace(271) %101, ptr addrspace(271) %103, align 4, !dbg !496
  %104 = load ptr addrspace(271), ptr %2, align 4, !dbg !497
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !498
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !498
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 896, !dbg !499
  %108 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !500
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 1192, !dbg !500
  store ptr addrspace(271) %107, ptr addrspace(271) %109, align 4, !dbg !501
  %110 = load ptr addrspace(271), ptr %2, align 4, !dbg !502
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 16, !dbg !503
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !503
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 960, !dbg !504
  %114 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !505
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 1180, !dbg !505
  store ptr addrspace(271) %113, ptr addrspace(271) %115, align 4, !dbg !506
  %116 = load ptr addrspace(271), ptr %2, align 4, !dbg !507
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !508
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !508
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1024, !dbg !509
  %120 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !510
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 1176, !dbg !510
  store ptr addrspace(271) %119, ptr addrspace(271) %121, align 4, !dbg !511
  %122 = load ptr addrspace(271), ptr %2, align 4, !dbg !512
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !513
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !513
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1088, !dbg !514
  %126 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !515
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 1184, !dbg !515
  store ptr addrspace(271) %125, ptr addrspace(271) %127, align 4, !dbg !516
  %128 = load ptr addrspace(271), ptr %2, align 4, !dbg !517
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !518
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !518
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1152, !dbg !519
  %132 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !520
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 1140, !dbg !520
  store ptr addrspace(271) %131, ptr addrspace(271) %133, align 4, !dbg !521
  %134 = load ptr addrspace(271), ptr %2, align 4, !dbg !522
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !523
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !523
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1216, !dbg !524
  %138 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !525
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 1116, !dbg !525
  store ptr addrspace(271) %137, ptr addrspace(271) %139, align 4, !dbg !526
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !527
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 16, !dbg !528
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !528
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 1280, !dbg !529
  %144 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !530
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 1152, !dbg !530
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !531
  %146 = load ptr addrspace(271), ptr %2, align 4, !dbg !532
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !533
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !533
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 1344, !dbg !534
  %150 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !535
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 1156, !dbg !535
  store ptr addrspace(271) %149, ptr addrspace(271) %151, align 4, !dbg !536
  %152 = load ptr addrspace(271), ptr %2, align 4, !dbg !537
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 16, !dbg !538
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !538
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1408, !dbg !539
  %156 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !540
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 1128, !dbg !540
  store ptr addrspace(271) %155, ptr addrspace(271) %157, align 4, !dbg !541
  %158 = load ptr addrspace(271), ptr %2, align 4, !dbg !542
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 16, !dbg !543
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !543
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1472, !dbg !544
  %162 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !545
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 1164, !dbg !545
  store ptr addrspace(271) %161, ptr addrspace(271) %163, align 4, !dbg !546
  %164 = load ptr addrspace(271), ptr %2, align 4, !dbg !547
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 16, !dbg !548
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !548
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 1600, !dbg !549
  %168 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !550
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 1112, !dbg !550
  store ptr addrspace(271) %167, ptr addrspace(271) %169, align 4, !dbg !551
  %170 = load ptr addrspace(271), ptr %2, align 4, !dbg !552
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 16, !dbg !553
  %172 = load ptr addrspace(271), ptr addrspace(271) %171, align 4, !dbg !553
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 1664, !dbg !554
  %174 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !555
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 1144, !dbg !555
  store ptr addrspace(271) %173, ptr addrspace(271) %175, align 4, !dbg !556
  %176 = load ptr addrspace(271), ptr %2, align 4, !dbg !557
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 16, !dbg !558
  %178 = load ptr addrspace(271), ptr addrspace(271) %177, align 4, !dbg !558
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 1728, !dbg !559
  %180 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !560
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 1068, !dbg !560
  store ptr addrspace(271) %179, ptr addrspace(271) %181, align 4, !dbg !561
  %182 = load ptr addrspace(271), ptr %2, align 4, !dbg !562
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 16, !dbg !563
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !563
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 1792, !dbg !564
  %186 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !565
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 1064, !dbg !565
  store ptr addrspace(271) %185, ptr addrspace(271) %187, align 4, !dbg !566
  %188 = load ptr addrspace(271), ptr %2, align 4, !dbg !567
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 16, !dbg !568
  %190 = load ptr addrspace(271), ptr addrspace(271) %189, align 4, !dbg !568
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1856, !dbg !569
  %192 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !570
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 1124, !dbg !570
  store ptr addrspace(271) %191, ptr addrspace(271) %193, align 4, !dbg !571
  %194 = load ptr addrspace(271), ptr %2, align 4, !dbg !572
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 16, !dbg !573
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !573
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1920, !dbg !574
  %198 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !575
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 1160, !dbg !575
  store ptr addrspace(271) %197, ptr addrspace(271) %199, align 4, !dbg !576
  %200 = load ptr addrspace(271), ptr %2, align 4, !dbg !577
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 16, !dbg !578
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !578
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 1984, !dbg !579
  %204 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !580
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 1072, !dbg !580
  store ptr addrspace(271) %203, ptr addrspace(271) %205, align 4, !dbg !581
  %206 = load ptr addrspace(271), ptr %2, align 4, !dbg !582
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 16, !dbg !583
  %208 = load ptr addrspace(271), ptr addrspace(271) %207, align 4, !dbg !583
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 2048, !dbg !584
  %210 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !585
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 1076, !dbg !585
  store ptr addrspace(271) %209, ptr addrspace(271) %211, align 4, !dbg !586
  %212 = load ptr addrspace(271), ptr %2, align 4, !dbg !587
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 16, !dbg !588
  %214 = load ptr addrspace(271), ptr addrspace(271) %213, align 4, !dbg !588
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 2112, !dbg !589
  %216 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !590
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 1092, !dbg !590
  store ptr addrspace(271) %215, ptr addrspace(271) %217, align 4, !dbg !591
  %218 = load ptr addrspace(271), ptr %2, align 4, !dbg !592
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !593
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !593
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 2176, !dbg !594
  %222 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !595
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 1108, !dbg !595
  store ptr addrspace(271) %221, ptr addrspace(271) %223, align 4, !dbg !596
  %224 = load ptr addrspace(271), ptr %2, align 4, !dbg !597
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 16, !dbg !598
  %226 = load ptr addrspace(271), ptr addrspace(271) %225, align 4, !dbg !598
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 2240, !dbg !599
  %228 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !600
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 1104, !dbg !600
  store ptr addrspace(271) %227, ptr addrspace(271) %229, align 4, !dbg !601
  %230 = load ptr addrspace(271), ptr %2, align 4, !dbg !602
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 16, !dbg !603
  %232 = load ptr addrspace(271), ptr addrspace(271) %231, align 4, !dbg !603
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 2304, !dbg !604
  %234 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !605
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 1080, !dbg !605
  store ptr addrspace(271) %233, ptr addrspace(271) %235, align 4, !dbg !606
  %236 = load ptr addrspace(271), ptr %2, align 4, !dbg !607
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 16, !dbg !608
  %238 = load ptr addrspace(271), ptr addrspace(271) %237, align 4, !dbg !608
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 2368, !dbg !609
  %240 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !610
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 1088, !dbg !610
  store ptr addrspace(271) %239, ptr addrspace(271) %241, align 4, !dbg !611
  %242 = load ptr addrspace(271), ptr %2, align 4, !dbg !612
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 16, !dbg !613
  %244 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !613
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 2432, !dbg !614
  %246 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !615
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 1084, !dbg !615
  store ptr addrspace(271) %245, ptr addrspace(271) %247, align 4, !dbg !616
  %248 = load ptr addrspace(271), ptr %2, align 4, !dbg !617
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 16, !dbg !618
  %250 = load ptr addrspace(271), ptr addrspace(271) %249, align 4, !dbg !618
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 2496, !dbg !619
  %252 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !620
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 1148, !dbg !620
  store ptr addrspace(271) %251, ptr addrspace(271) %253, align 4, !dbg !621
  %254 = load ptr addrspace(271), ptr %2, align 4, !dbg !622
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 16, !dbg !623
  %256 = load ptr addrspace(271), ptr addrspace(271) %255, align 4, !dbg !623
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 2752, !dbg !624
  %258 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !625
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 1172, !dbg !625
  store ptr addrspace(271) %257, ptr addrspace(271) %259, align 4, !dbg !626
  %260 = load ptr addrspace(271), ptr %2, align 4, !dbg !627
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 16, !dbg !628
  %262 = load ptr addrspace(271), ptr addrspace(271) %261, align 4, !dbg !628
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 2880, !dbg !629
  %264 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !630
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 1216, !dbg !630
  store ptr addrspace(271) %263, ptr addrspace(271) %265, align 4, !dbg !631
  %266 = load ptr addrspace(271), ptr %2, align 4, !dbg !632
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 16, !dbg !633
  %268 = load ptr addrspace(271), ptr addrspace(271) %267, align 4, !dbg !633
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 2944, !dbg !634
  %270 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !635
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 1220, !dbg !635
  store ptr addrspace(271) %269, ptr addrspace(271) %271, align 4, !dbg !636
  %272 = load ptr addrspace(271), ptr %2, align 4, !dbg !637
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 16, !dbg !638
  %274 = load ptr addrspace(271), ptr addrspace(271) %273, align 4, !dbg !638
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 3008, !dbg !639
  %276 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !640
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 1224, !dbg !640
  store ptr addrspace(271) %275, ptr addrspace(271) %277, align 4, !dbg !641
  %278 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !642
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 1096, !dbg !642
  store ptr addrspace(271) null, ptr addrspace(271) %279, align 4, !dbg !643
  %280 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !644
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 1100, !dbg !644
  store ptr addrspace(271) null, ptr addrspace(271) %281, align 4, !dbg !645
  %282 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !646
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 1136, !dbg !646
  store ptr addrspace(271) null, ptr addrspace(271) %283, align 4, !dbg !647
  %284 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !648
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 1196, !dbg !648
  store ptr addrspace(271) null, ptr addrspace(271) %285, align 4, !dbg !649
  %286 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !650
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 1008, !dbg !651
  %288 = addrspacecast ptr addrspace(271) %287 to ptr, !dbg !652
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 4, !dbg !653
  %290 = load ptr addrspace(271), ptr addrspace(271) %289, align 4, !dbg !653
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 8, !dbg !654
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !654
  %293 = and i32 %292, -4, !dbg !655
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 %293, !dbg !656
  %295 = addrspacecast ptr addrspace(271) %294 to ptr, !dbg !657
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 1056, !dbg !658
  %297 = addrspacecast ptr addrspace(271) %296 to ptr, !dbg !659
  call void @Flash_Create(ptr noundef %288, ptr noundef %295, ptr noundef %297) #5, !dbg !660
  %298 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !661
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 1008, !dbg !662
  %300 = addrspacecast ptr addrspace(271) %299 to ptr, !dbg !663
  call void @Flash_Play(ptr noundef %300, i32 noundef 1) #5, !dbg !664
  %301 = call i32 @Rand_Libc() #5, !dbg !665
  %302 = srem i32 %301, 32, !dbg !666
  %303 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !667
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 1316, !dbg !668
  store i32 %302, ptr addrspace(271) %304, align 4, !dbg !669
  %305 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !670
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 4, !dbg !671
  %307 = load ptr addrspace(271), ptr addrspace(271) %306, align 4, !dbg !671
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 32, !dbg !672
  %309 = load i32, ptr addrspace(271) %308, align 4, !dbg !672
  %310 = and i32 %309, -4, !dbg !673
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 %310, !dbg !674
  store ptr addrspace(271) %311, ptr %2, align 4, !dbg !675, !DIAssignID !676
    #dbg_assign(ptr addrspace(271) %311, !389, !DIExpression(), !676, ptr %2, !DIExpression(), !397)
  %312 = addrspacecast ptr addrspace(271) %311 to ptr, !dbg !677
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %312, ptr noundef %312) #5, !dbg !678
  %313 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !679
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 4, !dbg !680
  %315 = load ptr addrspace(271), ptr addrspace(271) %314, align 4, !dbg !680
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 36, !dbg !681
  %317 = load i32, ptr addrspace(271) %316, align 4, !dbg !681
  %318 = and i32 %317, -4, !dbg !682
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 %318, !dbg !683
  %320 = addrspacecast ptr addrspace(271) %319 to ptr, !dbg !684
  %321 = load ptr addrspace(271), ptr %2, align 4, !dbg !685
  %322 = addrspacecast ptr addrspace(271) %321 to ptr, !dbg !685
  call void @IconWin_Init(ptr noundef %320, ptr noundef %322) #5, !dbg !686
  call void @IconWin_Open() #5, !dbg !687
  call void @IconWin_SetIcon(i32 noundef 2) #5, !dbg !688
  %323 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !689
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 4, !dbg !690
  %325 = load ptr addrspace(271), ptr addrspace(271) %324, align 4, !dbg !690
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 48, !dbg !691
  %327 = load i32, ptr addrspace(271) %326, align 4, !dbg !691
  %328 = and i32 %327, -4, !dbg !692
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 %328, !dbg !693
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 12, !dbg !694
  store ptr addrspace(271) %329, ptr addrspace(271) %330, align 4, !dbg !695
  %331 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !696
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 4, !dbg !697
  %333 = load ptr addrspace(271), ptr addrspace(271) %332, align 4, !dbg !697
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 44, !dbg !698
  %335 = load i32, ptr addrspace(271) %334, align 4, !dbg !698
  %336 = and i32 %335, -4, !dbg !699
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 %336, !dbg !700
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 16, !dbg !701
  store ptr addrspace(271) %337, ptr addrspace(271) %338, align 4, !dbg !702
  %339 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !703
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 4, !dbg !704
  %341 = load ptr addrspace(271), ptr addrspace(271) %340, align 4, !dbg !704
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 56, !dbg !705
  %343 = load i32, ptr addrspace(271) %342, align 4, !dbg !705
  %344 = and i32 %343, -4, !dbg !706
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 %344, !dbg !707
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 20, !dbg !708
  store ptr addrspace(271) %345, ptr addrspace(271) %346, align 4, !dbg !709
    #dbg_value(i32 0, !390, !DIExpression(), !397)
  %347 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !710
    #dbg_value(i32 0, !390, !DIExpression(), !397)
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 24, !dbg !713
  %349 = addrspacecast ptr addrspace(271) %348 to ptr, !dbg !714
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 12, !dbg !715
  %351 = load ptr addrspace(271), ptr addrspace(271) %350, align 4, !dbg !715
  %352 = addrspacecast ptr addrspace(271) %351 to ptr, !dbg !716
  call void @TextBox_Init(ptr noundef %349, ptr noundef %352, i32 noundef 0) #5, !dbg !717
  %353 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !718
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 24, !dbg !721
  %355 = addrspacecast ptr addrspace(271) %354 to ptr, !dbg !722
  call void @TextBox_SetUnk50(ptr noundef %355, i32 noundef 0) #5, !dbg !723
  %356 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !710
    #dbg_value(i32 1, !390, !DIExpression(), !397)
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 164, !dbg !710
  %358 = addrspacecast ptr addrspace(271) %357 to ptr, !dbg !714
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 12, !dbg !715
  %360 = load ptr addrspace(271), ptr addrspace(271) %359, align 4, !dbg !715
  %361 = addrspacecast ptr addrspace(271) %360 to ptr, !dbg !716
  call void @TextBox_Init(ptr noundef %358, ptr noundef %361, i32 noundef 0) #5, !dbg !717
  %362 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !718
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %362, i32 164, !dbg !718
  %364 = addrspacecast ptr addrspace(271) %363 to ptr, !dbg !722
  call void @TextBox_SetUnk50(ptr noundef %364, i32 noundef 0) #5, !dbg !723
  %365 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !710
    #dbg_value(i32 2, !390, !DIExpression(), !397)
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 304, !dbg !710
  %367 = addrspacecast ptr addrspace(271) %366 to ptr, !dbg !714
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 12, !dbg !715
  %369 = load ptr addrspace(271), ptr addrspace(271) %368, align 4, !dbg !715
  %370 = addrspacecast ptr addrspace(271) %369 to ptr, !dbg !716
  call void @TextBox_Init(ptr noundef %367, ptr noundef %370, i32 noundef 0) #5, !dbg !717
  %371 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !718
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %371, i32 304, !dbg !718
  %373 = addrspacecast ptr addrspace(271) %372 to ptr, !dbg !722
  call void @TextBox_SetUnk50(ptr noundef %373, i32 noundef 0) #5, !dbg !723
  %374 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !710
    #dbg_value(i32 3, !390, !DIExpression(), !397)
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %374, i32 444, !dbg !710
  %376 = addrspacecast ptr addrspace(271) %375 to ptr, !dbg !714
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %374, i32 12, !dbg !715
  %378 = load ptr addrspace(271), ptr addrspace(271) %377, align 4, !dbg !715
  %379 = addrspacecast ptr addrspace(271) %378 to ptr, !dbg !716
  call void @TextBox_Init(ptr noundef %376, ptr noundef %379, i32 noundef 0) #5, !dbg !717
  %380 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !718
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %380, i32 444, !dbg !718
  %382 = addrspacecast ptr addrspace(271) %381 to ptr, !dbg !722
  call void @TextBox_SetUnk50(ptr noundef %382, i32 noundef 0) #5, !dbg !723
  %383 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !710
    #dbg_value(i32 4, !390, !DIExpression(), !397)
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 584, !dbg !710
  %385 = addrspacecast ptr addrspace(271) %384 to ptr, !dbg !714
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 12, !dbg !715
  %387 = load ptr addrspace(271), ptr addrspace(271) %386, align 4, !dbg !715
  %388 = addrspacecast ptr addrspace(271) %387 to ptr, !dbg !716
  call void @TextBox_Init(ptr noundef %385, ptr noundef %388, i32 noundef 0) #5, !dbg !717
  %389 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !718
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %389, i32 584, !dbg !718
  %391 = addrspacecast ptr addrspace(271) %390 to ptr, !dbg !722
  call void @TextBox_SetUnk50(ptr noundef %391, i32 noundef 0) #5, !dbg !723
  %392 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !710
    #dbg_value(i32 5, !390, !DIExpression(), !397)
    #dbg_value(i32 5, !390, !DIExpression(), !397)
  %393 = getelementptr inbounds nuw i8, ptr addrspace(271) %392, i32 724, !dbg !710
  %394 = addrspacecast ptr addrspace(271) %393 to ptr, !dbg !714
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %392, i32 12, !dbg !715
  %396 = load ptr addrspace(271), ptr addrspace(271) %395, align 4, !dbg !715
  %397 = addrspacecast ptr addrspace(271) %396 to ptr, !dbg !716
  call void @TextBox_Init(ptr noundef %394, ptr noundef %397, i32 noundef 0) #5, !dbg !717
  %398 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !724
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %398, i32 724, !dbg !724
  %400 = addrspacecast ptr addrspace(271) %399 to ptr, !dbg !726
  call void @TextBox_SetUnk50(ptr noundef %400, i32 noundef 1) #5, !dbg !727
  %401 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !728
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %401, i32 20
  %403 = load ptr addrspace(271), ptr addrspace(271) %402, align 4, !dbg !729
    #dbg_value(i32 6, !390, !DIExpression(), !397)
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %401, i32 864, !dbg !730
  %405 = addrspacecast ptr addrspace(271) %404 to ptr, !dbg !731
  %406 = addrspacecast ptr addrspace(271) %403 to ptr, !dbg !732
  call void @TextBox_Init(ptr noundef %405, ptr noundef %406, i32 noundef 0) #5, !dbg !733
  %407 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !734
  %408 = getelementptr inbounds nuw i8, ptr addrspace(271) %407, i32 864, !dbg !735
  %409 = addrspacecast ptr addrspace(271) %408 to ptr, !dbg !736
  call void @TextBox_SetUnk50(ptr noundef %409, i32 noundef 0) #5, !dbg !737
  %410 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !738
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 864, !dbg !739
  %412 = addrspacecast ptr addrspace(271) %411 to ptr, !dbg !740
  call void @TextBox_SetLineOffsets(ptr noundef %412, i32 noundef 12, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !741
  %413 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !742
  %414 = getelementptr inbounds nuw i8, ptr addrspace(271) %413, i32 4, !dbg !743
  %415 = load ptr addrspace(271), ptr addrspace(271) %414, align 4, !dbg !743
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %415, i32 52, !dbg !744
  %417 = load i32, ptr addrspace(271) %416, align 4, !dbg !744
  %418 = and i32 %417, -4, !dbg !745
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %415, i32 %418, !dbg !746
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %413, i32 1004, !dbg !747
  store ptr addrspace(271) %419, ptr addrspace(271) %420, align 4, !dbg !748
  %421 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !749
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %421, i32 1308, !dbg !750
  store i32 -1, ptr addrspace(271) %422, align 4, !dbg !751
  %423 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !752
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %423, i32 1328, !dbg !753
  store i32 0, ptr addrspace(271) %424, align 4, !dbg !754
  %425 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !755
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %425, i32 1280, !dbg !756
  store i32 15, ptr addrspace(271) %426, align 4, !dbg !757
  %427 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !758
  %428 = getelementptr inbounds nuw i8, ptr addrspace(271) %427, i32 1344, !dbg !759
  store i8 0, ptr addrspace(271) %428, align 4, !dbg !760
  %429 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !761
  %430 = getelementptr inbounds nuw i8, ptr addrspace(271) %429, i32 2028, !dbg !762
  store i32 0, ptr addrspace(271) %430, align 4, !dbg !763
  %431 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !764
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 2032, !dbg !765
  store i32 0, ptr addrspace(271) %432, align 4, !dbg !766
  %433 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !767
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %433, i32 1340, !dbg !768
  store i32 0, ptr addrspace(271) %434, align 4, !dbg !769
  %435 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !770
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 1348, !dbg !771
  %437 = addrspacecast ptr addrspace(271) %436 to ptr, !dbg !772
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 1324, !dbg !773
  %439 = addrspacecast ptr addrspace(271) %438 to ptr, !dbg !774
  %440 = call i32 @UbScore_Fill(i32 noundef 2, ptr noundef %437, ptr noundef %439) #5, !dbg !775
  %441 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !776
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 1332, !dbg !777
  store i32 %440, ptr addrspace(271) %442, align 4, !dbg !778
  %443 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !779
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 1004, !dbg !780
  %445 = load ptr addrspace(271), ptr addrspace(271) %444, align 4, !dbg !780
  %446 = addrspacecast ptr addrspace(271) %445 to ptr, !dbg !779
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 1348, !dbg !781
  %448 = addrspacecast ptr addrspace(271) %447 to ptr, !dbg !782
  call void @UbScore_CalcPoints(ptr noundef %446, ptr noundef %448) #5, !dbg !783
  %449 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !784
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %449, i32 1348, !dbg !785
    #dbg_value(ptr addrspace(271) %450, !391, !DIExpression(), !786)
  %451 = addrspacecast ptr addrspace(271) %450 to ptr, !dbg !787
  %452 = call i32 @UbScore_CalcRank(i32 noundef 2, ptr noundef %451) #5, !dbg !788
    #dbg_value(i32 %452, !394, !DIExpression(), !786)
  %453 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !789
  %454 = getelementptr inbounds nuw i8, ptr addrspace(271) %453, i32 1600, !dbg !790
  %455 = load i32, ptr addrspace(271) %454, align 4, !dbg !791
    #dbg_value(i32 %455, !395, !DIExpression(), !786)
  %456 = call i32 @UbScore_SaveBestB(i32 noundef %455, i32 noundef %452, ptr noundef %451) #5, !dbg !792
  %457 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !793
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 1336, !dbg !794
  store i32 %456, ptr addrspace(271) %458, align 4, !dbg !795
  %459 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !796
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %459, i32 1400, !dbg !796
  %461 = load i32, ptr addrspace(271) %460, align 4, !dbg !798
  %462 = icmp sgt i32 %461, 9, !dbg !799
  br i1 %462, label %463, label %475, !dbg !800

463:                                              ; preds = %1
  %464 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !801
  %465 = getelementptr inbounds nuw i8, ptr addrspace(271) %464, i32 520, !dbg !802
  %466 = load i32, ptr addrspace(271) %465, align 4, !dbg !802
  %467 = and i32 %466, 8, !dbg !803
  %468 = icmp eq i32 %467, 0, !dbg !804
  br i1 %468, label %469, label %475, !dbg !805

469:                                              ; preds = %463
  %470 = or disjoint i32 %466, 8, !dbg !806
  store i32 %470, ptr addrspace(271) %465, align 4, !dbg !808
  %471 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !809
  %472 = getelementptr inbounds nuw i8, ptr addrspace(271) %471, i32 1340, !dbg !810
  store i32 1, ptr addrspace(271) %472, align 4, !dbg !811
  %473 = call i32 @UbScore_GetRewardItem(i32 noundef 3) #5, !dbg !812
  call void @Save_AddItem(i32 noundef %473) #5, !dbg !813
  %474 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !814
  br label %475, !dbg !815

475:                                              ; preds = %469, %463, %1
  %476 = phi ptr addrspace(271) [ %474, %469 ], [ %459, %463 ], [ %459, %1 ], !dbg !814
  %477 = getelementptr inbounds nuw i8, ptr addrspace(271) %476, i32 1304, !dbg !816
  store i32 0, ptr addrspace(271) %477, align 4, !dbg !817
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !818
  ret void, !dbg !819
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !820 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !824 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !827 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !831 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !834 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !838 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !841 dso_local i32 @Rand_Libc() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !844 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !847 dso_local void @IconWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !848 dso_local void @IconWin_SetIcon(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !849 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !853 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !856 dso_local void @TextBox_SetLineOffsets(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !859 dso_local i32 @UbScore_Fill(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !863 dso_local void @UbScore_CalcPoints(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !866 dso_local i32 @UbScore_CalcRank(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !869 dso_local i32 @UbScore_SaveBestB(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !872 dso_local void @Save_AddItem(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !873 dso_local i32 @UbScore_GetRewardItem(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvResult_Term() local_unnamed_addr #0 !dbg !876 {
  tail call void @IconWin_Term() #5, !dbg !879
    #dbg_value(i32 0, !878, !DIExpression(), !880)
    #dbg_value(i32 poison, !878, !DIExpression(), !880)
  %1 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !881
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1008, !dbg !884
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !885
  tail call void @Flash_Destroy(ptr noundef %3) #5, !dbg !886
    #dbg_value(i32 poison, !878, !DIExpression(), !880)
  %4 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !887
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !889
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !889
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !890
  br i1 %7, label %13, label %8, !dbg !891

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !892
  tail call void @Heap_Free(ptr noundef %9) #5, !dbg !894
  %10 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !895
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !896
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !897
  %12 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !898
  br label %13, !dbg !900

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !898
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !901
  br i1 %15, label %18, label %16, !dbg !902

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !903
  tail call void @Heap_Free(ptr noundef %17) #5, !dbg !905
  store ptr addrspace(271) null, ptr @gSurvResult, align 4, !dbg !906
  br label %18, !dbg !907

18:                                               ; preds = %16, %13
  ret void, !dbg !908
}

; Function Attrs: noimplicitfloat
declare !dbg !909 dso_local void @IconWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !910 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !913 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvResult_Draw() local_unnamed_addr #0 !dbg !916 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !943
    #dbg_assign(i1 poison, !918, !DIExpression(), !943, ptr %1, !DIExpression(), !944)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !945
    #dbg_assign(i1 poison, !924, !DIExpression(), !945, ptr %2, !DIExpression(), !944)
  %3 = alloca [64 x i8], align 16, !DIAssignID !946
    #dbg_assign(i1 poison, !933, !DIExpression(), !946, ptr %3, !DIExpression(), !944)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !947
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !948
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !949
  %4 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !950
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1052, !dbg !951
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !951
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !950
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #5, !dbg !952
  %8 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !953
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1008, !dbg !954
    #dbg_value(ptr addrspace(271) %9, !937, !DIExpression(), !944)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !955
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull %1) #5, !dbg !956
  %11 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !957
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1316, !dbg !958
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !959
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %13, i32 noundef 0) #5, !dbg !960
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #5, !dbg !961
  %14 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !962
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1320, !dbg !963
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !964
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %16, i32 noundef 0) #5, !dbg !965
  %17 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !966
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1332, !dbg !968
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !968
  %20 = icmp eq i32 %19, 0, !dbg !969
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #5, !dbg !970
  %21 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !970
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 444, !dbg !970
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !970
  %24 = select i1 %20, i32 321, i32 322
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %24, ptr noundef %23) #5, !dbg !970
  store i32 0, ptr %2, align 4, !dbg !971, !DIAssignID !972
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !972, ptr %2, !DIExpression(), !944)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !973
  store i32 64, ptr %25, align 4, !dbg !974, !DIAssignID !975
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !975, ptr %25, !DIExpression(), !944)
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !976
  store i32 512, ptr %26, align 4, !dbg !977, !DIAssignID !978
    #dbg_assign(i32 512, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !978, ptr %26, !DIExpression(), !944)
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !979
  store i32 128, ptr %27, align 4, !dbg !980, !DIAssignID !981
    #dbg_assign(i32 128, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !981, ptr %27, !DIExpression(), !944)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #5, !dbg !982
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !983
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #5, !dbg !984
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !985
  store i32 0, ptr %2, align 4, !dbg !986, !DIAssignID !987
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !987, ptr %2, !DIExpression(), !944)
  store i32 32, ptr %25, align 4, !dbg !988, !DIAssignID !989
    #dbg_assign(i32 32, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !989, ptr %25, !DIExpression(), !944)
  store i32 32, ptr %26, align 4, !dbg !990, !DIAssignID !991
    #dbg_assign(i32 32, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !991, ptr %26, !DIExpression(), !944)
  store i32 64, ptr %27, align 4, !dbg !992, !DIAssignID !993
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !993, ptr %27, !DIExpression(), !944)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #5, !dbg !994
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !995
  %28 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !996
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1328, !dbg !998
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !998
  %31 = icmp ne i32 %30, 0, !dbg !999
  %32 = zext i1 %31 to i32, !dbg !1000
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %32) #5, !dbg !1001
  store i32 32, ptr %2, align 4, !dbg !1002, !DIAssignID !1003
    #dbg_assign(i32 32, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1003, ptr %2, !DIExpression(), !944)
  store i32 32, ptr %25, align 4, !dbg !1004, !DIAssignID !1005
    #dbg_assign(i32 32, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1005, ptr %25, !DIExpression(), !944)
  store i32 64, ptr %26, align 4, !dbg !1006, !DIAssignID !1007
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1007, ptr %26, !DIExpression(), !944)
  store i32 64, ptr %27, align 4, !dbg !1008, !DIAssignID !1009
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1009, ptr %27, !DIExpression(), !944)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #5, !dbg !1010
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1011
  %33 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1012
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 2004, !dbg !1014
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1014
  %36 = icmp eq i32 %35, 0, !dbg !1015
  br i1 %36, label %43, label %37, !dbg !1016

37:                                               ; preds = %0
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1328, !dbg !1017
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1017
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1324, !dbg !1018
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1018
  %42 = icmp slt i32 %39, %41, !dbg !1019
  br i1 %42, label %44, label %43, !dbg !1020

43:                                               ; preds = %37, %0
  br label %44

44:                                               ; preds = %37, %43
  %45 = phi i32 [ 0, %43 ], [ 1, %37 ]
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %45) #5, !dbg !1021
    #dbg_value(i32 0, !939, !DIExpression(), !944)
  %46 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1022
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 2000, !dbg !1024
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1024
  %49 = icmp sgt i32 %48, 0, !dbg !1025
  br i1 %49, label %50, label %67, !dbg !1026

50:                                               ; preds = %44, %50
  %51 = phi i32 [ %52, %50 ], [ 0, %44 ]
    #dbg_value(i32 %51, !939, !DIExpression(), !944)
  %52 = add nuw nsw i32 %51, 1, !dbg !1027
  %53 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef %52) #5, !dbg !1029
  %54 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1030
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1364, !dbg !1031
  %56 = getelementptr inbounds nuw %struct.SScoreLine, ptr addrspace(271) %55, i32 %51, !dbg !1030
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1032
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.10, i32 noundef 0, i32 noundef 5, i32 noundef %57, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #5, !dbg !1033
  %58 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1034
  %59 = getelementptr inbounds nuw %struct.SScoreLine, ptr addrspace(271) %58, i32 %51, !dbg !1034
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 1372, !dbg !1035
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1035
  %62 = mul nsw i32 %61, 100, !dbg !1036
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 0, i32 noundef 6, i32 noundef %62, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #5, !dbg !1037
    #dbg_value(i32 %52, !939, !DIExpression(), !944)
  %63 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1022
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 2000, !dbg !1024
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1024
  %66 = icmp slt i32 %52, %65, !dbg !1038
  br i1 %66, label %50, label %67, !dbg !1039, !llvm.loop !1040

67:                                               ; preds = %50, %44
  br label %68, !dbg !1043

68:                                               ; preds = %67, %103
  %69 = phi i32 [ %70, %103 ], [ 0, %67 ]
    #dbg_value(i32 %69, !939, !DIExpression(), !944)
  %70 = add nuw nsw i32 %69, 1, !dbg !1044
  %71 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.12, i32 noundef %70) #5, !dbg !1047
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1048
  %72 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1049
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1328, !dbg !1051
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1051
  %75 = mul nsw i32 %74, 3, !dbg !1052
  %76 = add nuw nsw i32 %69, -3, !dbg !1053
  %77 = add i32 %76, %75, !dbg !1054
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 2004, !dbg !1055
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1055
  %80 = icmp slt i32 %77, %79, !dbg !1056
  br i1 %80, label %82, label %81, !dbg !1057

81:                                               ; preds = %68
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1058
  br label %103, !dbg !1060

82:                                               ; preds = %68
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 1) #5, !dbg !1061
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #5, !dbg !1063
  %83 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1064
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1412, !dbg !1065
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1988, !dbg !1066
  %86 = getelementptr inbounds nuw i32, ptr addrspace(271) %85, i32 %69, !dbg !1067
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !1067
  %88 = getelementptr inbounds %struct.SScoreLine, ptr addrspace(271) %84, i32 %87, !dbg !1064
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !1068
  %90 = add nsw i32 %89, 32, !dbg !1069
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 24, !dbg !1070
  %92 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %91, i32 %69, !dbg !1071
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !1072
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %90, ptr noundef %93) #5, !dbg !1073
  %94 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.12, i32 noundef %70) #5, !dbg !1074
  %95 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1075
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 1988, !dbg !1076
  %97 = getelementptr inbounds nuw i32, ptr addrspace(271) %96, i32 %69, !dbg !1077
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1077
  %99 = getelementptr %struct.SScoreLine, ptr addrspace(271) %95, i32 %98, !dbg !1075
  %100 = getelementptr i8, ptr addrspace(271) %99, i32 1420, !dbg !1078
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1078
  %102 = mul nsw i32 %101, 100, !dbg !1079
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 0, i32 noundef 5, i32 noundef %102, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #5, !dbg !1080
  br label %103

103:                                              ; preds = %81, %82
    #dbg_value(i32 %70, !939, !DIExpression(), !944)
  %104 = icmp eq i32 %70, 3, !dbg !1081
  br i1 %104, label %105, label %68, !dbg !1082, !llvm.loop !1083

105:                                              ; preds = %103
    #dbg_value(i32 1, !939, !DIExpression(), !944)
  store i32 0, ptr %2, align 4, !dbg !1085, !DIAssignID !1088
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1088, ptr %2, !DIExpression(), !944)
  store i32 32, ptr %25, align 4, !dbg !1089, !DIAssignID !1090
    #dbg_assign(i32 32, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1090, ptr %25, !DIExpression(), !944)
  store i32 256, ptr %26, align 4, !dbg !1091, !DIAssignID !1092
    #dbg_assign(i32 256, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1092, ptr %26, !DIExpression(), !944)
  store i32 64, ptr %27, align 4, !dbg !1093, !DIAssignID !1094
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1094, ptr %27, !DIExpression(), !944)
  %106 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 2) #5, !dbg !1095
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1096
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1097
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1098
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1099
    #dbg_value(i32 2, !939, !DIExpression(), !944)
  store i32 0, ptr %2, align 4, !dbg !1100, !DIAssignID !1088
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1088, ptr %2, !DIExpression(), !944)
  store i32 64, ptr %25, align 4, !dbg !1101, !DIAssignID !1090
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1090, ptr %25, !DIExpression(), !944)
  store i32 256, ptr %26, align 4, !dbg !1102, !DIAssignID !1092
    #dbg_assign(i32 256, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1092, ptr %26, !DIExpression(), !944)
  store i32 96, ptr %27, align 4, !dbg !1103, !DIAssignID !1094
    #dbg_assign(i32 96, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1094, ptr %27, !DIExpression(), !944)
  %107 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 3) #5, !dbg !1095
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1096
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1097
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1098
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1099
    #dbg_value(i32 3, !939, !DIExpression(), !944)
  store i32 0, ptr %2, align 4, !dbg !1104, !DIAssignID !1088
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1088, ptr %2, !DIExpression(), !944)
  store i32 96, ptr %25, align 4, !dbg !1105, !DIAssignID !1090
    #dbg_assign(i32 96, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1090, ptr %25, !DIExpression(), !944)
  store i32 256, ptr %26, align 4, !dbg !1106, !DIAssignID !1092
    #dbg_assign(i32 256, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1092, ptr %26, !DIExpression(), !944)
  store i32 128, ptr %27, align 4, !dbg !1107, !DIAssignID !1094
    #dbg_assign(i32 128, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1094, ptr %27, !DIExpression(), !944)
  %108 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 4) #5, !dbg !1095
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1096
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1097
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1098
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1099
    #dbg_value(i32 4, !939, !DIExpression(), !944)
  %109 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1108
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 2012, !dbg !1109
  %111 = load i16, ptr addrspace(271) %110, align 4, !dbg !1109
  %112 = sext i16 %111 to i32, !dbg !1108
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 4, i32 noundef 2, i32 noundef %112, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1110
  %113 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1111
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 2014, !dbg !1112
  %115 = load i16, ptr addrspace(271) %114, align 2, !dbg !1112
  %116 = sext i16 %115 to i32, !dbg !1111
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 2, i32 noundef 2, i32 noundef %116, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1113
  %117 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1114
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 2016, !dbg !1115
  %119 = load i16, ptr addrspace(271) %118, align 4, !dbg !1115
  %120 = sext i16 %119 to i32, !dbg !1114
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 0, i32 noundef 2, i32 noundef %120, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1116
  store i32 0, ptr %2, align 4, !dbg !1117, !DIAssignID !1118
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1118, ptr %2, !DIExpression(), !944)
  store i32 128, ptr %25, align 4, !dbg !1119, !DIAssignID !1120
    #dbg_assign(i32 128, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1120, ptr %25, !DIExpression(), !944)
  store i32 256, ptr %26, align 4, !dbg !1121, !DIAssignID !1122
    #dbg_assign(i32 256, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1122, ptr %26, !DIExpression(), !944)
  store i32 160, ptr %27, align 4, !dbg !1123, !DIAssignID !1124
    #dbg_assign(i32 160, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1124, ptr %27, !DIExpression(), !944)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.18, ptr noundef nonnull %1) #5, !dbg !1125
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1126
  store i32 0, ptr %2, align 4, !dbg !1127, !DIAssignID !1128
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1128, ptr %2, !DIExpression(), !944)
  store i32 128, ptr %25, align 4, !dbg !1129, !DIAssignID !1130
    #dbg_assign(i32 128, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1130, ptr %25, !DIExpression(), !944)
  store i32 512, ptr %26, align 4, !dbg !1131, !DIAssignID !1132
    #dbg_assign(i32 512, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1132, ptr %26, !DIExpression(), !944)
  store i32 192, ptr %27, align 4, !dbg !1133, !DIAssignID !1134
    #dbg_assign(i32 192, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1134, ptr %27, !DIExpression(), !944)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.19, ptr noundef nonnull %1) #5, !dbg !1135
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1136
  %121 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1137
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 1356, !dbg !1138
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !1138
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.20, i32 noundef 0, i32 noundef 6, i32 noundef %123, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1139
  store i32 0, ptr %2, align 4, !dbg !1140, !DIAssignID !1141
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1141, ptr %2, !DIExpression(), !944)
  store i32 64, ptr %25, align 4, !dbg !1142, !DIAssignID !1143
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1143, ptr %25, !DIExpression(), !944)
  store i32 256, ptr %26, align 4, !dbg !1144, !DIAssignID !1145
    #dbg_assign(i32 256, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1145, ptr %26, !DIExpression(), !944)
  store i32 96, ptr %27, align 4, !dbg !1146, !DIAssignID !1147
    #dbg_assign(i32 96, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1147, ptr %27, !DIExpression(), !944)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.21, ptr noundef nonnull %1) #5, !dbg !1148
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1149
  %124 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1150
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 12328, !dbg !1151
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !1151
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.22, i32 noundef 0, i32 noundef 9, i32 noundef %126, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1152
  store i32 0, ptr %2, align 4, !dbg !1153, !DIAssignID !1154
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1154, ptr %2, !DIExpression(), !944)
  store i32 32, ptr %25, align 4, !dbg !1155, !DIAssignID !1156
    #dbg_assign(i32 32, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1156, ptr %25, !DIExpression(), !944)
  store i32 256, ptr %26, align 4, !dbg !1157, !DIAssignID !1158
    #dbg_assign(i32 256, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1158, ptr %26, !DIExpression(), !944)
  store i32 64, ptr %27, align 4, !dbg !1159, !DIAssignID !1160
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1160, ptr %27, !DIExpression(), !944)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #5, !dbg !1161
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1162
  %127 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1163
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 1348, !dbg !1164
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1165
  %130 = mul nsw i32 %129, 100, !dbg !1166
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.24, i32 noundef 0, i32 noundef 9, i32 noundef %130, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1167
  %131 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1168
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 2024, !dbg !1169
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !1169
  %134 = shl nsw i32 %133, 6, !dbg !1170
  store i32 %134, ptr %2, align 4, !dbg !1171, !DIAssignID !1172
    #dbg_assign(i32 %134, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1172, ptr %2, !DIExpression(), !944)
  store i32 0, ptr %25, align 4, !dbg !1173, !DIAssignID !1174
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1174, ptr %25, !DIExpression(), !944)
  %135 = add nsw i32 %134, 64, !dbg !1175
  store i32 %135, ptr %26, align 4, !dbg !1176, !DIAssignID !1177
    #dbg_assign(i32 %135, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1177, ptr %26, !DIExpression(), !944)
  store i32 64, ptr %27, align 4, !dbg !1178, !DIAssignID !1179
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1179, ptr %27, !DIExpression(), !944)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.25, ptr noundef nonnull %1) #5, !dbg !1180
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1181
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.26, ptr noundef nonnull %1) #5, !dbg !1182
  %136 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1183
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1336, !dbg !1185
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !1185
  %139 = icmp eq i32 %138, 0, !dbg !1186
  br i1 %139, label %141, label %140, !dbg !1187

140:                                              ; preds = %105
  store i32 0, ptr %2, align 4, !dbg !1188, !DIAssignID !1190
    #dbg_assign(i32 0, !924, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1190, ptr %2, !DIExpression(), !944)
  store i32 64, ptr %25, align 4, !dbg !1191, !DIAssignID !1192
    #dbg_assign(i32 64, !924, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1192, ptr %25, !DIExpression(), !944)
  store i32 256, ptr %26, align 4, !dbg !1193, !DIAssignID !1194
    #dbg_assign(i32 256, !924, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1194, ptr %26, !DIExpression(), !944)
  store i32 128, ptr %27, align 4, !dbg !1195, !DIAssignID !1196
    #dbg_assign(i32 128, !924, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1196, ptr %27, !DIExpression(), !944)
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1197
  br label %141, !dbg !1198

141:                                              ; preds = %105, %140
  %142 = phi i32 [ 1, %140 ], [ 0, %105 ]
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %142) #5, !dbg !1199
  %143 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1200
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 1340, !dbg !1201
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1201
  %146 = icmp eq i32 %145, 0, !dbg !1202
  br i1 %146, label %153, label %147, !dbg !1203

147:                                              ; preds = %141
  %148 = call i32 @UbScore_GetRewardItem(i32 noundef 3) #5, !dbg !1204
    #dbg_value(i32 %148, !940, !DIExpression(), !1205)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.27, ptr noundef nonnull @.str.28, ptr noundef nonnull %1) #5, !dbg !1206
  %149 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1207
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 864, !dbg !1208
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !1209
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %148, ptr noundef %151) #5, !dbg !1210
  %152 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1211
  br label %153, !dbg !1214

153:                                              ; preds = %141, %147
  %154 = phi ptr addrspace(271) [ %143, %141 ], [ %152, %147 ], !dbg !1211
    #dbg_value(i32 poison, !939, !DIExpression(), !944)
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1008, !dbg !1215
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !1216
  call void @Flash_Draw(ptr noundef %156) #5, !dbg !1217
  call void @IconWin_Draw() #5, !dbg !1218
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1219
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1219
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !1219
  ret void, !dbg !1220
}

; Function Attrs: noimplicitfloat
declare !dbg !1221 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1224 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1228 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1231 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1232 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1235 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1239 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1242 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1247 dso_local void @Num_DrawChild(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1250 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1253 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1254 dso_local void @IconWin_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvResult_Update() local_unnamed_addr #0 !dbg !1255 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1260
    #dbg_assign(i1 poison, !1257, !DIExpression(), !1260, ptr %1, !DIExpression(), !1261)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !1262
  %2 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1263
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1008, !dbg !1264
    #dbg_value(ptr addrspace(271) %3, !1258, !DIExpression(), !1261)
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1265
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1267
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1267
  %7 = and i32 %6, 256, !dbg !1268
  %8 = icmp eq i32 %7, 0, !dbg !1269
  br i1 %8, label %9, label %120, !dbg !1270

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1280, !dbg !1271
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1271
  %12 = icmp sgt i32 %11, 0, !dbg !1273
  br i1 %12, label %13, label %16, !dbg !1274

13:                                               ; preds = %9
  %14 = add nsw i32 %11, -1, !dbg !1275
  store i32 %14, ptr addrspace(271) %10, align 4, !dbg !1277
  %15 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1278
  br label %16, !dbg !1281

16:                                               ; preds = %9, %13
  %17 = phi ptr addrspace(271) [ %2, %9 ], [ %15, %13 ], !dbg !1278
    #dbg_value(i32 0, !1259, !DIExpression(), !1261)
    #dbg_value(i32 poison, !1259, !DIExpression(), !1261)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1008, !dbg !1282
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1283
  tail call void @Flash_Advance(ptr noundef %19) #5, !dbg !1284
    #dbg_value(i32 poison, !1259, !DIExpression(), !1261)
  %20 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1285
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1020, !dbg !1287
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1287
  %23 = and i32 %22, 1, !dbg !1288
  %24 = icmp eq i32 %23, 0, !dbg !1289
  br i1 %24, label %34, label %25, !dbg !1290

25:                                               ; preds = %16
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1292, !dbg !1291
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1291
  %28 = icmp eq i32 %27, 0, !dbg !1294
  br i1 %28, label %29, label %34, !dbg !1295

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 2036, !dbg !1296
  store i32 1, ptr addrspace(271) %30, align 4, !dbg !1298
  %31 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1299
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1020
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1301
  br label %34, !dbg !1302

34:                                               ; preds = %25, %29, %16
  %35 = phi i32 [ %22, %25 ], [ %33, %29 ], [ %22, %16 ], !dbg !1301
  %36 = phi ptr addrspace(271) [ %20, %25 ], [ %31, %29 ], [ %20, %16 ], !dbg !1299
  %37 = and i32 %35, 4, !dbg !1303
  %38 = icmp eq i32 %37, 0, !dbg !1304
  br i1 %38, label %55, label %39, !dbg !1305

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1292, !dbg !1306
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1306
  %42 = icmp eq i32 %41, 1, !dbg !1309
  br i1 %42, label %43, label %46, !dbg !1310

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2028, !dbg !1311
  store i32 1, ptr addrspace(271) %44, align 4, !dbg !1313
  %45 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1314
  br label %46, !dbg !1315

46:                                               ; preds = %43, %39
  %47 = phi ptr addrspace(271) [ %45, %43 ], [ %36, %39 ], !dbg !1314
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1348, !dbg !1316
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1317
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1328, !dbg !1318
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1318
  tail call void @UbScore_SetPage(ptr noundef %49, i32 noundef %51) #5, !dbg !1319
  %52 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1320
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 1020
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1322
  br label %55, !dbg !1323

55:                                               ; preds = %46, %34
  %56 = phi i32 [ %54, %46 ], [ %35, %34 ], !dbg !1322
  %57 = phi ptr addrspace(271) [ %52, %46 ], [ %36, %34 ], !dbg !1320
  %58 = and i32 %56, 8, !dbg !1324
  %59 = icmp eq i32 %58, 0, !dbg !1325
  br i1 %59, label %78, label %60, !dbg !1326

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1292, !dbg !1327
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1329
  switch i32 %62, label %78 [
    i32 0, label %63
    i32 3, label %74
    i32 4, label %76
  ], !dbg !1330

63:                                               ; preds = %60
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1332, !dbg !1331
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1331
  %66 = icmp eq i32 %65, 0, !dbg !1334
  %67 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1335
  br i1 %66, label %68, label %71, !dbg !1336

68:                                               ; preds = %63
  call void @Flash_FindLabel(ptr noundef %67, ptr noundef null, ptr noundef nonnull @.str.29, ptr noundef nonnull %1) #5, !dbg !1337
  call void @Flash_ClipGotoLabel(ptr noundef %67, ptr noundef nonnull %1, ptr noundef nonnull @.str.30) #5, !dbg !1339
  %69 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1340
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1296, !dbg !1341
  store i32 1, ptr addrspace(271) %70, align 4, !dbg !1342
  br label %78, !dbg !1343

71:                                               ; preds = %63
  call void @Flash_FindLabel(ptr noundef %67, ptr noundef null, ptr noundef nonnull @.str.31, ptr noundef nonnull %1) #5, !dbg !1344
  call void @Flash_ClipGotoLabel(ptr noundef %67, ptr noundef nonnull %1, ptr noundef nonnull @.str.30) #5, !dbg !1346
  %72 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1347
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1296, !dbg !1348
  store i32 6, ptr addrspace(271) %73, align 4, !dbg !1349
  br label %78

74:                                               ; preds = %60
  %75 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1350
  tail call void @Flash_GotoLabel(ptr noundef %75, ptr noundef nonnull @.str.32, i32 noundef 1) #5, !dbg !1351
  br label %78, !dbg !1352

76:                                               ; preds = %60
  %77 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1353
  tail call void @Flash_GotoLabel(ptr noundef %77, ptr noundef nonnull @.str.33, i32 noundef 1) #5, !dbg !1354
  br label %78, !dbg !1355

78:                                               ; preds = %74, %76, %60, %71, %68, %55
  %79 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1356
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1344, !dbg !1358
  %81 = load i8, ptr addrspace(271) %80, align 4, !dbg !1358
  %82 = icmp eq i8 %81, 0, !dbg !1359
  br i1 %82, label %120, label %83, !dbg !1360

83:                                               ; preds = %78
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1280, !dbg !1361
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1361
  %86 = icmp eq i32 %85, 0, !dbg !1362
  br i1 %86, label %87, label %120, !dbg !1363

87:                                               ; preds = %83
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1328, !dbg !1364
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !1364
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1324, !dbg !1367
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1367
  %92 = icmp slt i32 %89, %91, !dbg !1368
  %93 = icmp eq i32 %89, 0, !dbg !1369
  %94 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1369
  br i1 %92, label %95, label %101, !dbg !1370

95:                                               ; preds = %87
  %96 = select i1 %93, ptr @.str.34, ptr @.str.35
  call void @Flash_GotoLabel(ptr noundef %94, ptr noundef nonnull %96, i32 noundef 1) #5, !dbg !1371
  %97 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1374
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 1328, !dbg !1375
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1376
  %100 = add nsw i32 %99, 1, !dbg !1377
  store i32 %100, ptr addrspace(271) %98, align 4, !dbg !1378
  br label %117, !dbg !1379

101:                                              ; preds = %87
  %102 = select i1 %93, ptr @.str.36, ptr @.str.37
  call void @Flash_GotoLabel(ptr noundef %94, ptr noundef nonnull %102, i32 noundef 1) #5, !dbg !1380
  %103 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 19) #5, !dbg !1383
  %104 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1384
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 2024, !dbg !1386
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1386
  %107 = icmp eq i32 %106, 4, !dbg !1387
  br i1 %107, label %108, label %110, !dbg !1388

108:                                              ; preds = %101
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 1296, !dbg !1389
  store i32 11, ptr addrspace(271) %109, align 4, !dbg !1391
  br label %117, !dbg !1392

110:                                              ; preds = %101
  %111 = call i32 @Rand_Range(i32 noundef 2) #5, !dbg !1393
  %112 = icmp eq i32 %111, 0, !dbg !1395
  %113 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1396
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1296, !dbg !1396
  br i1 %112, label %116, label %115, !dbg !1397

115:                                              ; preds = %110
  store i32 12, ptr addrspace(271) %114, align 4, !dbg !1398
  br label %117, !dbg !1400

116:                                              ; preds = %110
  store i32 13, ptr addrspace(271) %114, align 4, !dbg !1401
  br label %117

117:                                              ; preds = %108, %116, %115, %95
  %118 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1403
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1344, !dbg !1404
  store i8 0, ptr addrspace(271) %119, align 4, !dbg !1405
  br label %120, !dbg !1406

120:                                              ; preds = %78, %83, %117, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !1407
  ret void, !dbg !1408
}

; Function Attrs: noimplicitfloat
declare !dbg !1409 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1410 dso_local void @UbScore_SetPage(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1413 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1416 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1419 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1422 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvResult_UpdateVoice() local_unnamed_addr #0 !dbg !1425 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1426
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1428
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1428
  %4 = and i32 %3, 256, !dbg !1429
  %5 = icmp eq i32 %4, 0, !dbg !1430
  br i1 %5, label %6, label %91, !dbg !1431

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1432
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1304, !dbg !1434
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1434
  %10 = icmp eq i32 %9, 0, !dbg !1435
  br i1 %10, label %11, label %37, !dbg !1436

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1296, !dbg !1437
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1437
  %14 = icmp eq i32 %13, 0, !dbg !1440
  br i1 %14, label %91, label %15, !dbg !1441

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1308, !dbg !1442
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1442
  %18 = icmp eq i32 %17, -1, !dbg !1444
  br i1 %18, label %39, label %19, !dbg !1445

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1446
  %21 = icmp eq i32 %20, 5, !dbg !1447
  %22 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1448
  br i1 %21, label %39, label %23, !dbg !1449

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1296, !dbg !1450
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1450
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1300, !dbg !1451
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1451
  %28 = icmp eq i32 %25, %27, !dbg !1452
  br i1 %28, label %29, label %39, !dbg !1453

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1454
  %31 = and i32 %30, 512, !dbg !1457
  %32 = icmp eq i32 %31, 0, !dbg !1458
  br i1 %32, label %91, label %33, !dbg !1459

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1460
  %35 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1462
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1304, !dbg !1463
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !1464
  br label %91, !dbg !1465

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1466
  %38 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1448
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !1448
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1296, !dbg !1468
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1469
  switch i32 %42, label %71 [
    i32 1, label %43
    i32 2, label %49
    i32 6, label %52
    i32 7, label %58
    i32 11, label %61
    i32 12, label %63
    i32 13, label %65
    i32 14, label %67
    i32 15, label %69
  ], !dbg !1470

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1308, !dbg !1471
  store i32 56, ptr addrspace(271) %44, align 4, !dbg !1473
  %45 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1474
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1296, !dbg !1475
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1476
  %48 = add nsw i32 %47, 1, !dbg !1477
  store i32 %48, ptr addrspace(271) %46, align 4, !dbg !1478
  br label %71, !dbg !1479

49:                                               ; preds = %39
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !1480
  %50 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1481
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1308, !dbg !1482
  store i32 -1, ptr addrspace(271) %51, align 4, !dbg !1483
  br label %71, !dbg !1484

52:                                               ; preds = %39
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1308, !dbg !1485
  store i32 57, ptr addrspace(271) %53, align 4, !dbg !1486
  %54 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1487
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1296, !dbg !1488
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1489
  %57 = add nsw i32 %56, 1, !dbg !1490
  store i32 %57, ptr addrspace(271) %55, align 4, !dbg !1491
  br label %71, !dbg !1492

58:                                               ; preds = %39
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !1493
  %59 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1494
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 1308, !dbg !1495
  store i32 -1, ptr addrspace(271) %60, align 4, !dbg !1496
  br label %71, !dbg !1497

61:                                               ; preds = %39
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1308, !dbg !1498
  store i32 58, ptr addrspace(271) %62, align 4, !dbg !1499
  br label %71, !dbg !1500

63:                                               ; preds = %39
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1308, !dbg !1501
  store i32 59, ptr addrspace(271) %64, align 4, !dbg !1502
  br label %71, !dbg !1503

65:                                               ; preds = %39
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1308, !dbg !1504
  store i32 60, ptr addrspace(271) %66, align 4, !dbg !1505
  br label %71, !dbg !1506

67:                                               ; preds = %39
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1308, !dbg !1507
  store i32 61, ptr addrspace(271) %68, align 4, !dbg !1508
  br label %71, !dbg !1509

69:                                               ; preds = %39
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1308, !dbg !1510
  store i32 63, ptr addrspace(271) %70, align 4, !dbg !1511
  br label %71, !dbg !1512

71:                                               ; preds = %39, %69, %67, %65, %63, %61, %58, %52, %49, %43
  %72 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1513
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 1296, !dbg !1515
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1515
  %75 = icmp sgt i32 %74, 10, !dbg !1516
  br i1 %75, label %76, label %78, !dbg !1517

76:                                               ; preds = %71
  store i32 0, ptr addrspace(271) %73, align 4, !dbg !1518
  %77 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1520
  br label %78, !dbg !1522

78:                                               ; preds = %76, %71
  %79 = phi ptr addrspace(271) [ %77, %76 ], [ %72, %71 ], !dbg !1520
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1308, !dbg !1523
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1523
  %82 = icmp eq i32 %81, -1, !dbg !1524
  br i1 %82, label %91, label %83, !dbg !1525

83:                                               ; preds = %78
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !1526
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !1526
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !1527
  tail call void @Voice_PlayWithSubtitle(ptr noundef %86, i32 noundef 34661, i32 noundef %81) #5, !dbg !1528
  %87 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1529
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 1296, !dbg !1530
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !1531
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 1300, !dbg !1532
  store i32 %89, ptr addrspace(271) %90, align 4, !dbg !1533
  br label %91, !dbg !1534

91:                                               ; preds = %78, %29, %33, %11, %0, %83
  ret void, !dbg !1535
}

; Function Attrs: noimplicitfloat
declare !dbg !1536 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1537 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvResult_Input(ptr readnone captures(none) %0) local_unnamed_addr #0 !dbg !1540 {
    #dbg_value(ptr poison, !1544, !DIExpression(), !1560)
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1561
  %3 = and i32 %2, 8, !dbg !1562
    #dbg_value(i32 %3, !1545, !DIExpression(), !1560)
  %4 = and i32 %2, 4, !dbg !1563
    #dbg_value(i32 %4, !1546, !DIExpression(), !1560)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1564
  %6 = and i32 %5, 512, !dbg !1565
    #dbg_value(i32 %6, !1547, !DIExpression(), !1560)
  %7 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1566
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1292, !dbg !1568
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1568
  %10 = icmp eq i32 %9, 0, !dbg !1569
  br i1 %10, label %11, label %39, !dbg !1570

11:                                               ; preds = %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2036, !dbg !1571
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1571
  %14 = icmp eq i32 %13, 0, !dbg !1572
  br i1 %14, label %39, label %15, !dbg !1573

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1332, !dbg !1574
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1574
  %18 = icmp eq i32 %17, 2, !dbg !1577
  br i1 %18, label %19, label %29, !dbg !1578

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1228, !dbg !1579
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1581
  %22 = or i32 %21, 1, !dbg !1582
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !1583
  %23 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1584
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1228, !dbg !1585
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1586
  %26 = or i32 %25, 2, !dbg !1587
  store i32 %26, ptr addrspace(271) %24, align 4, !dbg !1588
  %27 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1589
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1280, !dbg !1590
  store i32 15, ptr addrspace(271) %28, align 4, !dbg !1591
  br label %32, !dbg !1592

29:                                               ; preds = %15
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1008, !dbg !1593
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1595
  tail call void @Flash_GotoLabel(ptr noundef %31, ptr noundef nonnull @.str.38, i32 noundef 1) #5, !dbg !1596
  br label %32

32:                                               ; preds = %29, %19
  %33 = phi i32 [ 1, %29 ], [ 5, %19 ]
  %34 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1597
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 1292, !dbg !1597
  store i32 %33, ptr addrspace(271) %35, align 4, !dbg !1597
  %36 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1598
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2036, !dbg !1599
  store i32 0, ptr addrspace(271) %37, align 4, !dbg !1600
  %38 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1601
  br label %39, !dbg !1603

39:                                               ; preds = %32, %11, %1
  %40 = phi ptr addrspace(271) [ %38, %32 ], [ %7, %11 ], [ %7, %1 ], !dbg !1601
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1016, !dbg !1604
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1604
  %43 = and i32 %42, 2, !dbg !1605
  %44 = icmp eq i32 %43, 0, !dbg !1606
  br i1 %44, label %444, label %45, !dbg !1607

45:                                               ; preds = %39
  %46 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1608
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !1610
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1610
  %49 = and i32 %48, 256, !dbg !1611
  %50 = icmp eq i32 %49, 0, !dbg !1612
  br i1 %50, label %51, label %444, !dbg !1613

51:                                               ; preds = %45
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1228, !dbg !1614
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1614
  %54 = and i32 %53, 4, !dbg !1616
  %55 = icmp eq i32 %54, 0, !dbg !1617
  br i1 %55, label %56, label %59, !dbg !1618

56:                                               ; preds = %51
  %57 = or disjoint i32 %53, 4, !dbg !1619
  store i32 %57, ptr addrspace(271) %52, align 4, !dbg !1621
  %58 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1622
  br label %59, !dbg !1623

59:                                               ; preds = %56, %51
  %60 = phi ptr addrspace(271) [ %58, %56 ], [ %40, %51 ], !dbg !1622
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1292, !dbg !1624
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1625
  switch i32 %62, label %444 [
    i32 1, label %63
    i32 2, label %231
    i32 3, label %280
    i32 4, label %426
  ], !dbg !1626

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2028, !dbg !1627
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1627
  %66 = icmp eq i32 %65, 0, !dbg !1628
  br i1 %66, label %118, label %67, !dbg !1629

67:                                               ; preds = %63
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1328, !dbg !1630
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1630
  %70 = icmp ne i32 %69, 0, !dbg !1631
  %71 = zext i1 %70 to i32, !dbg !1632
    #dbg_value(i32 %71, !1548, !DIExpression(), !1633)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2032, !dbg !1634
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1634
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1348, !dbg !1635
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2000, !dbg !1636
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1636
  %77 = select i1 %70, i32 %76, i32 0, !dbg !1637
  %78 = sub nsw i32 %73, %77, !dbg !1638
    #dbg_value(i32 %78, !1552, !DIExpression(), !1633)
  %79 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1639
  %80 = tail call i32 @UbScore_CountLine(ptr noundef %79, i32 noundef %71, i32 noundef %78, i32 noundef 15) #5, !dbg !1641
  %81 = icmp eq i32 %80, 0, !dbg !1642
  %82 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1643
  br i1 %81, label %118, label %83, !dbg !1645

83:                                               ; preds = %67
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 2032, !dbg !1646
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1648
  %86 = add nsw i32 %85, 1, !dbg !1649
  store i32 %86, ptr addrspace(271) %84, align 4, !dbg !1650
  br i1 %70, label %87, label %97, !dbg !1651

87:                                               ; preds = %83
  %88 = add nsw i32 %78, 1, !dbg !1653
  %89 = srem i32 %88, 3, !dbg !1654
  %90 = icmp eq i32 %89, 0, !dbg !1655
  %91 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1656
  br i1 %90, label %112, label %92, !dbg !1658

92:                                               ; preds = %87
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 2032
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !1659
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 2000
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1660
  br label %104, !dbg !1658

97:                                               ; preds = %83
  %98 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1661
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 2032, !dbg !1662
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !1662
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 2000, !dbg !1663
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !1663
  %103 = icmp eq i32 %100, %102, !dbg !1664
  br i1 %103, label %112, label %104, !dbg !1665

104:                                              ; preds = %92, %97
  %105 = phi i32 [ %96, %92 ], [ %102, %97 ], !dbg !1660
  %106 = phi i32 [ %94, %92 ], [ %100, %97 ], !dbg !1659
  %107 = phi ptr addrspace(271) [ %91, %92 ], [ %98, %97 ], !dbg !1666
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 2004, !dbg !1667
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1667
  %110 = add nsw i32 %105, %109, !dbg !1668
  %111 = icmp eq i32 %106, %110, !dbg !1669
  br i1 %111, label %112, label %118, !dbg !1670

112:                                              ; preds = %104, %97, %87
  %113 = phi ptr addrspace(271) [ %107, %104 ], [ %98, %97 ], [ %91, %87 ], !dbg !1656
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 2028, !dbg !1671
  store i32 0, ptr addrspace(271) %114, align 4, !dbg !1672
  %115 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1673
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1344, !dbg !1674
  store i8 1, ptr addrspace(271) %116, align 4, !dbg !1675
  %117 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1643
  br label %118, !dbg !1676

118:                                              ; preds = %67, %112, %104, %63
  %119 = phi ptr addrspace(271) [ %82, %67 ], [ %117, %112 ], [ %107, %104 ], [ %60, %63 ], !dbg !1643
  %120 = icmp eq i32 %6, 0, !dbg !1677
  br i1 %120, label %174, label %121, !dbg !1678

121:                                              ; preds = %118
    #dbg_value(i32 0, !1553, !DIExpression(), !1679)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 2004, !dbg !1680
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !1680
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 2000, !dbg !1681
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1681
  %126 = add nsw i32 %125, %123, !dbg !1682
  %127 = icmp sgt i32 %126, 0, !dbg !1683
  br i1 %127, label %128, label %150, !dbg !1684

128:                                              ; preds = %121, %141
  %129 = phi i32 [ %147, %141 ], [ %125, %121 ]
  %130 = phi i32 [ %142, %141 ], [ 0, %121 ]
    #dbg_value(i32 %130, !1553, !DIExpression(), !1679)
    #dbg_value(i32 0, !1556, !DIExpression(), !1685)
    #dbg_value(i32 0, !1559, !DIExpression(), !1685)
  %131 = icmp sge i32 %130, %129, !dbg !1686
  %132 = select i1 %131, i32 %129, i32 0, !dbg !1688
  %133 = sub nsw i32 %130, %132, !dbg !1688
  %134 = zext i1 %131 to i32, !dbg !1688
    #dbg_value(i32 %134, !1559, !DIExpression(), !1685)
    #dbg_value(i32 %133, !1556, !DIExpression(), !1685)
  br label %135, !dbg !1689

135:                                              ; preds = %135, %128
  %136 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1690
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1348, !dbg !1691
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !1692
  %139 = tail call i32 @UbScore_CountLine(ptr noundef %138, i32 noundef %134, i32 noundef %133, i32 noundef 9999) #5, !dbg !1693
  %140 = icmp eq i32 %139, 0, !dbg !1694
  br i1 %140, label %135, label %141, !dbg !1695

141:                                              ; preds = %135
  %142 = add nuw nsw i32 %130, 1, !dbg !1696
    #dbg_value(i32 %142, !1553, !DIExpression(), !1679)
  %143 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1697
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 2004, !dbg !1680
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1680
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 2000, !dbg !1681
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1681
  %148 = add nsw i32 %147, %145, !dbg !1682
  %149 = icmp slt i32 %142, %148, !dbg !1698
  br i1 %149, label %128, label %150, !dbg !1699, !llvm.loop !1700

150:                                              ; preds = %141, %121
  %151 = phi ptr addrspace(271) [ %119, %121 ], [ %143, %141 ], !dbg !1697
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1344, !dbg !1703
  store i8 1, ptr addrspace(271) %152, align 4, !dbg !1704
  %153 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1705
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 1324, !dbg !1706
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !1707
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 1328, !dbg !1708
  store i32 %155, ptr addrspace(271) %156, align 4, !dbg !1709
  %157 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1710
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 2004, !dbg !1711
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1711
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 2000, !dbg !1712
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !1712
  %162 = add nsw i32 %161, %159, !dbg !1713
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 2032, !dbg !1714
  store i32 %162, ptr addrspace(271) %163, align 4, !dbg !1715
  %164 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1716
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 1324, !dbg !1717
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !1718
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 1328, !dbg !1719
  store i32 %166, ptr addrspace(271) %167, align 4, !dbg !1720
  %168 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1721
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 1348, !dbg !1722
  %170 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !1723
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 1328, !dbg !1724
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !1724
  tail call void @UbScore_SetPage(ptr noundef %170, i32 noundef %172) #5, !dbg !1725
  %173 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1643
  br label %174, !dbg !1726

174:                                              ; preds = %150, %118
  %175 = phi ptr addrspace(271) [ %173, %150 ], [ %119, %118 ], !dbg !1643
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 1344, !dbg !1727
  %177 = load i8, ptr addrspace(271) %176, align 4, !dbg !1727
  %178 = icmp eq i8 %177, 0, !dbg !1728
  br i1 %178, label %219, label %179, !dbg !1729

179:                                              ; preds = %174
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 1328, !dbg !1730
  %181 = load i32, ptr addrspace(271) %180, align 4, !dbg !1730
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 1324, !dbg !1733
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !1733
  %184 = icmp slt i32 %181, %183, !dbg !1734
  %185 = icmp eq i32 %181, 0, !dbg !1735
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 1008, !dbg !1735
  %187 = addrspacecast ptr addrspace(271) %186 to ptr, !dbg !1735
  br i1 %184, label %188, label %194, !dbg !1736

188:                                              ; preds = %179
  %189 = select i1 %185, ptr @.str.34, ptr @.str.35
  tail call void @Flash_GotoLabel(ptr noundef %187, ptr noundef nonnull %189, i32 noundef 1) #5, !dbg !1737
  %190 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1740
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1328, !dbg !1741
  %192 = load i32, ptr addrspace(271) %191, align 4, !dbg !1742
  %193 = add nsw i32 %192, 1, !dbg !1743
  store i32 %193, ptr addrspace(271) %191, align 4, !dbg !1744
  br label %215, !dbg !1745

194:                                              ; preds = %179
  %195 = select i1 %185, ptr @.str.36, ptr @.str.37
  tail call void @Flash_GotoLabel(ptr noundef %187, ptr noundef nonnull %195, i32 noundef 1) #5, !dbg !1746
  %196 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1749
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1400, !dbg !1749
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !1751
  %199 = icmp sgt i32 %198, 49, !dbg !1752
  br i1 %199, label %200, label %202, !dbg !1753

200:                                              ; preds = %194
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1296, !dbg !1754
  store i32 15, ptr addrspace(271) %201, align 4, !dbg !1756
  br label %215, !dbg !1757

202:                                              ; preds = %194
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 2024, !dbg !1758
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !1758
  %205 = icmp eq i32 %204, 4, !dbg !1760
  br i1 %205, label %206, label %208, !dbg !1761

206:                                              ; preds = %202
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1296, !dbg !1762
  store i32 11, ptr addrspace(271) %207, align 4, !dbg !1764
  br label %215, !dbg !1765

208:                                              ; preds = %202
  %209 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !1766
  %210 = icmp eq i32 %209, 0, !dbg !1768
  %211 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1769
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 1296, !dbg !1769
  br i1 %210, label %214, label %213, !dbg !1770

213:                                              ; preds = %208
  store i32 12, ptr addrspace(271) %212, align 4, !dbg !1771
  br label %215, !dbg !1773

214:                                              ; preds = %208
  store i32 13, ptr addrspace(271) %212, align 4, !dbg !1774
  br label %215

215:                                              ; preds = %200, %213, %214, %206, %188
  %216 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1776
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 1344, !dbg !1777
  store i8 0, ptr addrspace(271) %217, align 4, !dbg !1778
  %218 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1779
  br label %219, !dbg !1781

219:                                              ; preds = %215, %174
  %220 = phi ptr addrspace(271) [ %218, %215 ], [ %175, %174 ], !dbg !1779
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 2032, !dbg !1782
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !1782
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 2004, !dbg !1783
  %224 = load i32, ptr addrspace(271) %223, align 4, !dbg !1783
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 2000, !dbg !1784
  %226 = load i32, ptr addrspace(271) %225, align 4, !dbg !1784
  %227 = add nsw i32 %226, %224, !dbg !1785
  %228 = icmp eq i32 %222, %227, !dbg !1786
  br i1 %228, label %229, label %444, !dbg !1787

229:                                              ; preds = %219
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 1292, !dbg !1788
  store i32 2, ptr addrspace(271) %230, align 4, !dbg !1790
  br label %444, !dbg !1791

231:                                              ; preds = %59
  %232 = icmp eq i32 %3, 0, !dbg !1792
  br i1 %232, label %247, label %233, !dbg !1794

233:                                              ; preds = %231
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1328, !dbg !1795
  %235 = load i32, ptr addrspace(271) %234, align 4, !dbg !1795
  %236 = icmp sgt i32 %235, 0, !dbg !1798
  br i1 %236, label %237, label %444, !dbg !1799

237:                                              ; preds = %233
  %238 = add nsw i32 %235, -1, !dbg !1800
  store i32 %238, ptr addrspace(271) %234, align 4, !dbg !1802
  %239 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1803
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 1328, !dbg !1805
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !1805
  %242 = icmp eq i32 %241, 0, !dbg !1806
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 1008, !dbg !1807
  %244 = addrspacecast ptr addrspace(271) %243 to ptr, !dbg !1807
  %245 = select i1 %242, ptr @.str.40, ptr @.str.39
  tail call void @Flash_GotoLabel(ptr noundef %244, ptr noundef nonnull %245, i32 noundef 1) #5, !dbg !1807
  %246 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1808
  br label %444, !dbg !1809

247:                                              ; preds = %231
  %248 = icmp eq i32 %4, 0, !dbg !1810
  br i1 %248, label %265, label %249, !dbg !1812

249:                                              ; preds = %247
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1328, !dbg !1813
  %251 = load i32, ptr addrspace(271) %250, align 4, !dbg !1813
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1324, !dbg !1816
  %253 = load i32, ptr addrspace(271) %252, align 4, !dbg !1816
  %254 = icmp slt i32 %251, %253, !dbg !1817
  br i1 %254, label %255, label %444, !dbg !1818

255:                                              ; preds = %249
  %256 = add nsw i32 %251, 1, !dbg !1819
  store i32 %256, ptr addrspace(271) %250, align 4, !dbg !1821
  %257 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1822
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 1328, !dbg !1824
  %259 = load i32, ptr addrspace(271) %258, align 4, !dbg !1824
  %260 = icmp eq i32 %259, 0, !dbg !1825
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 1008, !dbg !1826
  %262 = addrspacecast ptr addrspace(271) %261 to ptr, !dbg !1826
  %263 = select i1 %260, ptr @.str.41, ptr @.str.39
  tail call void @Flash_GotoLabel(ptr noundef %262, ptr noundef nonnull %263, i32 noundef 1) #5, !dbg !1826
  %264 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1827
  br label %444, !dbg !1828

265:                                              ; preds = %247
  %266 = icmp eq i32 %6, 0, !dbg !1829
  br i1 %266, label %444, label %267, !dbg !1831

267:                                              ; preds = %265
  store i32 3, ptr addrspace(271) %61, align 4, !dbg !1832
  %268 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1834
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 2032, !dbg !1835
  store i32 0, ptr addrspace(271) %269, align 4, !dbg !1836
  %270 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1837
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 1280, !dbg !1838
  store i32 60, ptr addrspace(271) %271, align 4, !dbg !1839
  %272 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1840
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 1328, !dbg !1842
  %274 = load i32, ptr addrspace(271) %273, align 4, !dbg !1842
  %275 = icmp eq i32 %274, 0, !dbg !1843
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 1008, !dbg !1844
  %277 = addrspacecast ptr addrspace(271) %276 to ptr, !dbg !1844
  %278 = select i1 %275, ptr @.str.42, ptr @.str.43
  tail call void @Flash_GotoLabel(ptr noundef %277, ptr noundef nonnull %278, i32 noundef 1) #5, !dbg !1844
  %279 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1845
  br label %444, !dbg !1846

280:                                              ; preds = %59
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 2032, !dbg !1847
  %282 = load i32, ptr addrspace(271) %281, align 4, !dbg !1848
  switch i32 %282, label %371 [
    i32 0, label %283
    i32 1, label %297
    i32 2, label %316
    i32 3, label %324
    i32 4, label %346
  ], !dbg !1849

283:                                              ; preds = %280
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1280, !dbg !1850
  %285 = load i32, ptr addrspace(271) %284, align 4, !dbg !1850
  %286 = icmp eq i32 %285, 0, !dbg !1853
  br i1 %286, label %287, label %371, !dbg !1854

287:                                              ; preds = %283
  store i32 1, ptr addrspace(271) %281, align 4, !dbg !1855
  %288 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1857
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 1008, !dbg !1858
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !1859
  tail call void @UbScore_PlateGoto(ptr noundef %290, i32 noundef 0, i32 noundef 1) #5, !dbg !1860
  %291 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1861
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 1348, !dbg !1862
  %293 = load i32, ptr addrspace(271) %292, align 4, !dbg !1863
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 1352, !dbg !1864
  store i32 %293, ptr addrspace(271) %294, align 4, !dbg !1865
  %295 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1866
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 1296, !dbg !1867
  store i32 14, ptr addrspace(271) %296, align 4, !dbg !1868
  br label %371, !dbg !1869

297:                                              ; preds = %280
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1348, !dbg !1870
  %299 = addrspacecast ptr addrspace(271) %298 to ptr, !dbg !1872
  %300 = tail call i32 @UbScore_ConvertStep(ptr noundef %299, i32 noundef 64) #5, !dbg !1873
  %301 = icmp eq i32 %300, 0, !dbg !1874
  br i1 %301, label %371, label %302, !dbg !1875

302:                                              ; preds = %297
  %303 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1876
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 2032, !dbg !1878
  %305 = load i32, ptr addrspace(271) %304, align 4, !dbg !1879
  %306 = add nsw i32 %305, 1, !dbg !1880
  store i32 %306, ptr addrspace(271) %304, align 4, !dbg !1881
  %307 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1882
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 1280, !dbg !1883
  store i32 15, ptr addrspace(271) %308, align 4, !dbg !1884
  %309 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1885
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 1008, !dbg !1886
  %311 = addrspacecast ptr addrspace(271) %310 to ptr, !dbg !1887
  tail call void @UbScore_PlateGoto(ptr noundef %311, i32 noundef 0, i32 noundef 0) #5, !dbg !1888
  %312 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1889
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 1352, !dbg !1890
  %314 = load i32, ptr addrspace(271) %313, align 4, !dbg !1891
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 1356, !dbg !1892
  store i32 %314, ptr addrspace(271) %315, align 4, !dbg !1893
  br label %371, !dbg !1894

316:                                              ; preds = %280
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1280, !dbg !1895
  %318 = load i32, ptr addrspace(271) %317, align 4, !dbg !1895
  %319 = icmp eq i32 %318, 0, !dbg !1897
  br i1 %319, label %320, label %371, !dbg !1898

320:                                              ; preds = %316
  store i32 3, ptr addrspace(271) %281, align 4, !dbg !1899
  %321 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1901
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 1008, !dbg !1902
  %323 = addrspacecast ptr addrspace(271) %322 to ptr, !dbg !1903
  tail call void @UbScore_PlateGoto(ptr noundef %323, i32 noundef 1, i32 noundef 1) #5, !dbg !1904
  br label %371, !dbg !1905

324:                                              ; preds = %280
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1356, !dbg !1906
  %326 = addrspacecast ptr addrspace(271) %325 to ptr, !dbg !1908
  %327 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1909
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 12328, !dbg !1910
  %329 = addrspacecast ptr addrspace(271) %328 to ptr, !dbg !1911
  %330 = tail call i32 @UbScore_Transfer(ptr noundef %326, ptr noundef %329, i32 noundef 64, float noundef 1.000000e+00) #5, !dbg !1912
  %331 = icmp eq i32 %330, 0, !dbg !1913
  br i1 %331, label %340, label %332, !dbg !1914

332:                                              ; preds = %324
  %333 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1915
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 2032, !dbg !1917
  %335 = load i32, ptr addrspace(271) %334, align 4, !dbg !1918
  %336 = add nsw i32 %335, 1, !dbg !1919
  store i32 %336, ptr addrspace(271) %334, align 4, !dbg !1920
  %337 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1921
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 1008, !dbg !1922
  %339 = addrspacecast ptr addrspace(271) %338 to ptr, !dbg !1923
  tail call void @UbScore_PlateGoto(ptr noundef %339, i32 noundef 1, i32 noundef 0) #5, !dbg !1924
  br label %340, !dbg !1925

340:                                              ; preds = %332, %324
  %341 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1926
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 12328, !dbg !1928
  %343 = load i32, ptr addrspace(271) %342, align 4, !dbg !1928
  %344 = icmp sgt i32 %343, 999999999, !dbg !1929
  br i1 %344, label %345, label %371, !dbg !1930

345:                                              ; preds = %340
  store i32 999999999, ptr addrspace(271) %342, align 4, !dbg !1931
  br label %371, !dbg !1933

346:                                              ; preds = %280
  %347 = icmp eq i32 %6, 0, !dbg !1934
  br i1 %347, label %371, label %348, !dbg !1936

348:                                              ; preds = %346
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1008, !dbg !1937
  %350 = addrspacecast ptr addrspace(271) %349 to ptr, !dbg !1939
  tail call void @Flash_GotoLabel(ptr noundef %350, ptr noundef nonnull @.str.44, i32 noundef 1) #5, !dbg !1940
  %351 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1941
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 1340, !dbg !1943
  %353 = load i32, ptr addrspace(271) %352, align 4, !dbg !1943
  %354 = icmp eq i32 %353, 0, !dbg !1944
  br i1 %354, label %358, label %355, !dbg !1945

355:                                              ; preds = %348
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 1292, !dbg !1946
  store i32 4, ptr addrspace(271) %356, align 4, !dbg !1948
  %357 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 6) #5, !dbg !1949
  br label %371, !dbg !1950

358:                                              ; preds = %348
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 1228, !dbg !1951
  %360 = load i32, ptr addrspace(271) %359, align 4, !dbg !1953
  %361 = or i32 %360, 1, !dbg !1954
  store i32 %361, ptr addrspace(271) %359, align 4, !dbg !1955
  %362 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1956
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %362, i32 1228, !dbg !1957
  %364 = load i32, ptr addrspace(271) %363, align 4, !dbg !1958
  %365 = or i32 %364, 2, !dbg !1959
  store i32 %365, ptr addrspace(271) %363, align 4, !dbg !1960
  %366 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1961
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %366, i32 1280, !dbg !1962
  store i32 15, ptr addrspace(271) %367, align 4, !dbg !1963
  %368 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1964
  %369 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1965
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 1292, !dbg !1966
  store i32 5, ptr addrspace(271) %370, align 4, !dbg !1967
  br label %371

371:                                              ; preds = %346, %358, %355, %340, %345, %316, %320, %297, %302, %283, %287, %280
  %372 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1968
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %372, i32 2032, !dbg !1970
  %374 = load i32, ptr addrspace(271) %373, align 4, !dbg !1970
  %375 = icmp sgt i32 %374, 0, !dbg !1971
  br i1 %375, label %376, label %444, !dbg !1972

376:                                              ; preds = %371
  %377 = icmp samesign ult i32 %374, 4, !dbg !1973
  %378 = icmp ne i32 %6, 0
  %379 = select i1 %377, i1 %378, i1 false, !dbg !1974
  br i1 %379, label %380, label %444, !dbg !1974

380:                                              ; preds = %376
  %381 = icmp eq i32 %374, 1, !dbg !1975
  br i1 %381, label %382, label %402, !dbg !1978

382:                                              ; preds = %380, %382
  %383 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1979
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 1348, !dbg !1981
  %385 = addrspacecast ptr addrspace(271) %384 to ptr, !dbg !1982
  %386 = tail call i32 @UbScore_ConvertStep(ptr noundef %385, i32 noundef 999999999) #5, !dbg !1983
  %387 = icmp eq i32 %386, 0, !dbg !1984
  br i1 %387, label %382, label %388, !dbg !1985

388:                                              ; preds = %382
  %389 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1986
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %389, i32 1352, !dbg !1987
  %391 = load i32, ptr addrspace(271) %390, align 4, !dbg !1988
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %389, i32 1356, !dbg !1989
  store i32 %391, ptr addrspace(271) %392, align 4, !dbg !1990
  br label %393, !dbg !1991

393:                                              ; preds = %393, %388
  %394 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !1992
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 1356, !dbg !1993
  %396 = addrspacecast ptr addrspace(271) %395 to ptr, !dbg !1994
  %397 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1995
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %397, i32 12328, !dbg !1996
  %399 = addrspacecast ptr addrspace(271) %398 to ptr, !dbg !1997
  %400 = tail call i32 @UbScore_Transfer(ptr noundef %396, ptr noundef %399, i32 noundef 999999999, float noundef 1.000000e+00) #5, !dbg !1998
  %401 = icmp eq i32 %400, 0, !dbg !1999
  br i1 %401, label %393, label %411, !dbg !2000

402:                                              ; preds = %380, %402
  %403 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2001
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 1356, !dbg !2004
  %405 = addrspacecast ptr addrspace(271) %404 to ptr, !dbg !2005
  %406 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2006
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %406, i32 12328, !dbg !2007
  %408 = addrspacecast ptr addrspace(271) %407 to ptr, !dbg !2008
  %409 = tail call i32 @UbScore_Transfer(ptr noundef %405, ptr noundef %408, i32 noundef 999999999, float noundef 1.000000e+00) #5, !dbg !2009
  %410 = icmp eq i32 %409, 0, !dbg !2010
  br i1 %410, label %402, label %411, !dbg !2011

411:                                              ; preds = %402, %393
  %412 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2012
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %412, i32 12328, !dbg !2014
  %414 = load i32, ptr addrspace(271) %413, align 4, !dbg !2014
  %415 = icmp sgt i32 %414, 999999999, !dbg !2015
  br i1 %415, label %416, label %417, !dbg !2016

416:                                              ; preds = %411
  store i32 999999999, ptr addrspace(271) %413, align 4, !dbg !2017
  br label %417, !dbg !2019

417:                                              ; preds = %416, %411
  %418 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2020
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %418, i32 1008, !dbg !2021
  %420 = addrspacecast ptr addrspace(271) %419 to ptr, !dbg !2022
  tail call void @UbScore_PlateGoto(ptr noundef %420, i32 noundef 0, i32 noundef 0) #5, !dbg !2023
  %421 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2024
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %421, i32 1008, !dbg !2025
  %423 = addrspacecast ptr addrspace(271) %422 to ptr, !dbg !2026
  tail call void @UbScore_PlateGoto(ptr noundef %423, i32 noundef 1, i32 noundef 0) #5, !dbg !2027
  %424 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2028
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %424, i32 2032, !dbg !2029
  store i32 4, ptr addrspace(271) %425, align 4, !dbg !2030
  br label %444, !dbg !2031

426:                                              ; preds = %59
  %427 = icmp eq i32 %6, 0, !dbg !2032
  br i1 %427, label %444, label %428, !dbg !2034

428:                                              ; preds = %426
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1008, !dbg !2035
  %430 = addrspacecast ptr addrspace(271) %429 to ptr, !dbg !2037
  tail call void @Flash_GotoLabel(ptr noundef %430, ptr noundef nonnull @.str.45, i32 noundef 1) #5, !dbg !2038
  %431 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2039
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 1228, !dbg !2040
  %433 = load i32, ptr addrspace(271) %432, align 4, !dbg !2041
  %434 = or i32 %433, 1, !dbg !2042
  store i32 %434, ptr addrspace(271) %432, align 4, !dbg !2043
  %435 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2044
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 1228, !dbg !2045
  %437 = load i32, ptr addrspace(271) %436, align 4, !dbg !2046
  %438 = or i32 %437, 2, !dbg !2047
  store i32 %438, ptr addrspace(271) %436, align 4, !dbg !2048
  %439 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2049
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 1280, !dbg !2050
  store i32 15, ptr addrspace(271) %440, align 4, !dbg !2051
  %441 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2052
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 1292, !dbg !2053
  store i32 5, ptr addrspace(271) %442, align 4, !dbg !2054
  %443 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !2055
  br label %444, !dbg !2056

444:                                              ; preds = %59, %229, %219, %255, %249, %267, %265, %233, %237, %417, %376, %371, %428, %426, %45, %39
  ret void, !dbg !2057
}

; Function Attrs: noimplicitfloat
declare !dbg !2058 dso_local i32 @UbScore_CountLine(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2061 dso_local void @UbScore_PlateGoto(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2064 dso_local i32 @UbScore_ConvertStep(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2067 dso_local i32 @UbScore_Transfer(ptr noundef, ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @SurvResult_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !2072 {
  %2 = alloca %struct.UltimateResultView, align 4, !DIAssignID !2076
    #dbg_assign(i1 poison, !2075, !DIExpression(), !2077, ptr poison, !DIExpression(), !2078)
    #dbg_value(i32 %0, !2074, !DIExpression(), !2078)
    #dbg_assign(i32 1, !2075, !DIExpression(), !2079, ptr poison, !DIExpression(), !2078)
  tail call void @SurvResult_Init(i32 noundef %0) #6, !dbg !2080
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !2081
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
  br label %35, !dbg !2082

35:                                               ; preds = %336, %1
  call void @Gfx_BeginFrame() #5, !dbg !2083
  call void @Pad_Update() #5, !dbg !2085
  call void @Snd_Update() #5, !dbg !2086
  call void @ColorFade_Update() #5, !dbg !2087
  call void @SurvResult_Update() #6, !dbg !2088
  call void @SurvResult_UpdateVoice() #6, !dbg !2089
  call void @SurvResult_Draw() #6, !dbg !2090
  call void @ColorFade_Draw() #5, !dbg !2091
    #dbg_assign(i1 poison, !216, !DIExpression(), !2076, ptr %2, !DIExpression(), !2092)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !2094
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(656) %3, i8 0, i64 656, i1 false), !dbg !2095, !DIAssignID !2096
    #dbg_assign(i8 0, !216, !DIExpression(), !2096, ptr %2, !DIExpression(), !2092)
    #dbg_assign(i8 0, !216, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !2097, ptr poison, !DIExpression(), !2092)
  %36 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2098
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1292, !dbg !2099
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !2099
  %39 = sext i32 %38 to i64, !dbg !2100
  %40 = getelementptr inbounds i32, ptr @ultimate_publish_result.phases, i64 %39, !dbg !2100
  %41 = load i32, ptr %40, align 4, !dbg !2101
  store i32 %41, ptr %2, align 4, !dbg !2102, !DIAssignID !2103
    #dbg_assign(i32 %41, !216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2103, ptr %2, !DIExpression(), !2092)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1332, !dbg !2104
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2105
  store i32 %43, ptr %4, align 4, !dbg !2106, !DIAssignID !2107
    #dbg_assign(i32 %43, !216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2107, ptr %4, !DIExpression(), !2092)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1328, !dbg !2108
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2109
  store i32 %45, ptr %5, align 4, !dbg !2110, !DIAssignID !2111
    #dbg_assign(i32 %45, !216, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2111, ptr %5, !DIExpression(), !2092)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1324, !dbg !2112
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !2113
  store i32 %47, ptr %6, align 4, !dbg !2114, !DIAssignID !2115
    #dbg_assign(i32 %47, !216, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2115, ptr %6, !DIExpression(), !2092)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2024, !dbg !2116
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !2117
  store i32 %49, ptr %7, align 4, !dbg !2118, !DIAssignID !2119
    #dbg_assign(i32 %49, !216, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2119, ptr %7, !DIExpression(), !2092)
  %50 = icmp ugt i32 %38, 1, !dbg !2120
  %51 = zext i1 %50 to i32, !dbg !2120
  store i32 %51, ptr %8, align 4, !dbg !2121, !DIAssignID !2122
    #dbg_assign(i32 %51, !216, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2122, ptr %8, !DIExpression(), !2092)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1336, !dbg !2123
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !2124
  store i32 %53, ptr %9, align 4, !dbg !2125, !DIAssignID !2126
    #dbg_assign(i32 %53, !216, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2126, ptr %9, !DIExpression(), !2092)
    #dbg_assign(i32 0, !216, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2127, ptr %2, !DIExpression(DW_OP_plus_uconst, 48), !2092)
  store i32 0, ptr %10, align 4, !dbg !2128, !DIAssignID !2129
    #dbg_assign(i32 0, !216, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2129, ptr %10, !DIExpression(), !2092)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1348, !dbg !2130
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !2131
  %56 = mul nsw i32 %55, 100, !dbg !2132
  store i32 %56, ptr %11, align 4, !dbg !2133, !DIAssignID !2134
    #dbg_assign(i32 %56, !216, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2134, ptr %11, !DIExpression(), !2092)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1356, !dbg !2135
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !2136
  store i32 %58, ptr %12, align 4, !dbg !2137, !DIAssignID !2138
    #dbg_assign(i32 %58, !216, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2138, ptr %12, !DIExpression(), !2092)
  %59 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2139
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 12328, !dbg !2140
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !2141
  store i32 %61, ptr %13, align 4, !dbg !2142, !DIAssignID !2143
    #dbg_assign(i32 %61, !216, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2143, ptr %13, !DIExpression(), !2092)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2012, !dbg !2144
  %63 = load i16, ptr addrspace(271) %62, align 4, !dbg !2145
  %64 = sext i16 %63 to i32, !dbg !2146
  store i32 %64, ptr %14, align 4, !dbg !2147, !DIAssignID !2148
    #dbg_assign(i32 %64, !216, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2148, ptr %14, !DIExpression(), !2092)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2014, !dbg !2149
  %66 = load i16, ptr addrspace(271) %65, align 2, !dbg !2150
  %67 = sext i16 %66 to i32, !dbg !2151
  store i32 %67, ptr %15, align 4, !dbg !2152, !DIAssignID !2153
    #dbg_assign(i32 %67, !216, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2153, ptr %15, !DIExpression(), !2092)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 2016, !dbg !2154
  %69 = load i16, ptr addrspace(271) %68, align 4, !dbg !2155
  %70 = sext i16 %69 to i32, !dbg !2156
  store i32 %70, ptr %16, align 4, !dbg !2157, !DIAssignID !2158
    #dbg_assign(i32 %70, !216, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2158, ptr %16, !DIExpression(), !2092)
  %71 = call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !2159
  %72 = icmp eq i32 %71, 5, !dbg !2161
  br i1 %72, label %78, label %73, !dbg !2162

73:                                               ; preds = %35
  %74 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2163
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1308, !dbg !2164
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !2164
  %77 = add nsw i32 %76, 1, !dbg !2165
  store i32 %77, ptr %3, align 4, !dbg !2166, !DIAssignID !2167
    #dbg_assign(i32 %77, !216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2167, ptr %3, !DIExpression(), !2092)
  br label %78, !dbg !2168

78:                                               ; preds = %73, %35
  %79 = icmp eq i32 %38, 4, !dbg !2169
  br i1 %79, label %80, label %107, !dbg !2170

80:                                               ; preds = %78
  %81 = call i32 @UbScore_GetRewardItem(i32 noundef 3) #5, !dbg !2171
    #dbg_value(i32 %81, !257, !DIExpression(), !2172)
  %82 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2173
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 20, !dbg !2174
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !2175
    #dbg_value(ptr addrspace(271) %84, !261, !DIExpression(), !2172)
    #dbg_value(i64 112, !262, !DIExpression(), !2172)
    #dbg_value(ptr %17, !264, !DIExpression(), !2172)
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !2176
    #dbg_value(ptr %17, !2177, !DIExpression(), !2188)
    #dbg_value(i32 112, !2183, !DIExpression(), !2188)
    #dbg_value(ptr %85, !2184, !DIExpression(), !2188)
    #dbg_value(i32 %81, !2185, !DIExpression(), !2188)
    #dbg_value(ptr %85, !2186, !DIExpression(), !2188)
  %86 = icmp eq ptr %85, null, !dbg !2190
  %87 = icmp slt i32 %81, 0
  %88 = or i1 %87, %86, !dbg !2192
  br i1 %88, label %107, label %89, !dbg !2192

89:                                               ; preds = %80
  %90 = add nuw nsw i32 %81, 1, !dbg !2193
  %91 = getelementptr inbounds nuw i8, ptr %85, i64 4, !dbg !2194
  %92 = load i32, ptr %91, align 4, !dbg !2194
  %93 = lshr i32 %92, 2, !dbg !2195
  %94 = icmp samesign ult i32 %90, %93, !dbg !2196
  br i1 %94, label %95, label %107, !dbg !2197

95:                                               ; preds = %89
  %96 = zext nneg i32 %90 to i64, !dbg !2198
  %97 = getelementptr inbounds nuw i32, ptr %85, i64 %96, !dbg !2198
  %98 = load i32, ptr %97, align 4, !dbg !2198
  %99 = and i32 %98, -4, !dbg !2199
  %100 = zext i32 %99 to i64, !dbg !2200
  %101 = getelementptr inbounds nuw i8, ptr %85, i64 %100, !dbg !2201
    #dbg_value(ptr %101, !2187, !DIExpression(), !2188)
  %102 = load i16, ptr %101, align 2, !dbg !2202
  %103 = icmp eq i16 %102, -257, !dbg !2204
  br i1 %103, label %104, label %107, !dbg !2205

104:                                              ; preds = %95
  %105 = call i32 @PortA11y_Utf8(ptr noundef nonnull %17, i32 noundef 112, ptr noundef nonnull %101) #5, !dbg !2206
  %106 = load i32, ptr %5, align 4, !dbg !2207
  br label %107, !dbg !2206

107:                                              ; preds = %104, %95, %89, %80, %78
  %108 = phi i32 [ %106, %104 ], [ %45, %95 ], [ %45, %89 ], [ %45, %80 ], [ %45, %78 ], !dbg !2207
  %109 = icmp eq i32 %108, 0, !dbg !2208
  br i1 %109, label %117, label %110, !dbg !2209

110:                                              ; preds = %107
    #dbg_value(i64 0, !256, !DIExpression(), !2092)
  %111 = mul i32 %108, 3, !dbg !2210
  %112 = add i32 %111, -3, !dbg !2211
  %113 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2212
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 2004, !dbg !2213
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !2213
  %116 = icmp slt i32 %112, %115, !dbg !2214
  br i1 %116, label %149, label %273, !dbg !2215

117:                                              ; preds = %107
  %118 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2216
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 2000, !dbg !2218
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !2219
  store i32 %120, ptr %20, align 4, !dbg !2220, !DIAssignID !2221
    #dbg_assign(i32 %120, !216, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2221, ptr %20, !DIExpression(), !2092)
    #dbg_value(i32 0, !256, !DIExpression(), !2092)
  %121 = icmp sgt i32 %120, 0, !dbg !2222
  br i1 %121, label %122, label %273, !dbg !2224

122:                                              ; preds = %117
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1364
    #dbg_value(i64 0, !256, !DIExpression(), !2092)
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !2225
  store i32 %124, ptr %25, align 4, !dbg !2227
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1372, !dbg !2228
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !2228
  %127 = mul nsw i32 %126, 100, !dbg !2229
  store i32 %127, ptr %19, align 4, !dbg !2230
    #dbg_value(i64 1, !256, !DIExpression(), !2092)
  %128 = icmp eq i32 %120, 1, !dbg !2231
  br i1 %128, label %273, label %129, !dbg !2232, !llvm.loop !2233

129:                                              ; preds = %122
    #dbg_value(i64 1, !256, !DIExpression(), !2092)
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1376, !dbg !2236
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !2237
  store i32 %131, ptr %29, align 4, !dbg !2238
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1384, !dbg !2228
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !2228
  %134 = mul nsw i32 %133, 100, !dbg !2239
  store i32 %134, ptr %30, align 4, !dbg !2240
    #dbg_value(i64 2, !256, !DIExpression(), !2092)
  %135 = icmp eq i32 %120, 2, !dbg !2241
  br i1 %135, label %273, label %136, !dbg !2242, !llvm.loop !2233

136:                                              ; preds = %129
    #dbg_value(i64 2, !256, !DIExpression(), !2092)
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1388, !dbg !2236
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !2243
  store i32 %138, ptr %31, align 4, !dbg !2244
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1396, !dbg !2228
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !2228
  %141 = mul nsw i32 %140, 100, !dbg !2245
  store i32 %141, ptr %32, align 4, !dbg !2246
    #dbg_value(i64 3, !256, !DIExpression(), !2092)
  %142 = icmp eq i32 %120, 3, !dbg !2247
  br i1 %142, label %273, label %143, !dbg !2248, !llvm.loop !2233

143:                                              ; preds = %136
    #dbg_value(i64 3, !256, !DIExpression(), !2092)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1400, !dbg !2236
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !2249
  store i32 %145, ptr %33, align 4, !dbg !2250
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1408, !dbg !2228
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !2228
  %148 = mul nsw i32 %147, 100, !dbg !2251
  store i32 %148, ptr %34, align 4, !dbg !2252
    #dbg_value(i64 4, !256, !DIExpression(), !2092)
  br label %273, !dbg !2253

149:                                              ; preds = %110
    #dbg_value(i32 %112, !266, !DIExpression(), !2254)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 12, !dbg !2255
  %151 = load ptr addrspace(271), ptr addrspace(271) %150, align 4, !dbg !2255
  %152 = addrspacecast ptr addrspace(271) %151 to ptr, !dbg !2256
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1412, !dbg !2257
  %154 = getelementptr inbounds %struct.SScoreLine, ptr addrspace(271) %153, i32 %112, !dbg !2258
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !2259
    #dbg_value(ptr %18, !2177, !DIExpression(), !2260)
    #dbg_value(i32 96, !2183, !DIExpression(), !2260)
    #dbg_value(ptr %152, !2184, !DIExpression(), !2260)
    #dbg_value(i32 %155, !2185, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2260)
    #dbg_value(ptr %152, !2186, !DIExpression(), !2260)
  %156 = icmp eq ptr %152, null, !dbg !2262
  %157 = icmp slt i32 %155, -32
  %158 = or i1 %156, %157, !dbg !2263
  br i1 %158, label %179, label %159, !dbg !2263

159:                                              ; preds = %149
    #dbg_value(i32 %155, !2185, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2260)
  %160 = add nsw i32 %155, 33, !dbg !2264
  %161 = getelementptr inbounds nuw i8, ptr %152, i64 4, !dbg !2265
  %162 = load i32, ptr %161, align 4, !dbg !2265
  %163 = lshr i32 %162, 2, !dbg !2266
  %164 = icmp samesign ult i32 %160, %163, !dbg !2267
  br i1 %164, label %165, label %179, !dbg !2268

165:                                              ; preds = %159
  %166 = zext nneg i32 %160 to i64, !dbg !2269
  %167 = getelementptr inbounds nuw i32, ptr %152, i64 %166, !dbg !2269
  %168 = load i32, ptr %167, align 4, !dbg !2269
  %169 = and i32 %168, -4, !dbg !2270
  %170 = zext i32 %169 to i64, !dbg !2271
  %171 = getelementptr inbounds nuw i8, ptr %152, i64 %170, !dbg !2272
    #dbg_value(ptr %171, !2187, !DIExpression(), !2260)
  %172 = load i16, ptr %171, align 2, !dbg !2273
  %173 = icmp eq i16 %172, -257, !dbg !2274
  br i1 %173, label %174, label %179, !dbg !2275

174:                                              ; preds = %165
  %175 = call i32 @PortA11y_Utf8(ptr noundef nonnull %18, i32 noundef 96, ptr noundef nonnull %171) #5, !dbg !2276
  %176 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2277
  %177 = load i32, ptr %5, align 4, !dbg !2278
  %178 = mul i32 %177, 3, !dbg !2210
  br label %179, !dbg !2276

179:                                              ; preds = %174, %165, %159, %149
  %180 = phi i32 [ %111, %149 ], [ %111, %159 ], [ %111, %165 ], [ %178, %174 ], !dbg !2210
  %181 = phi ptr addrspace(271) [ %113, %149 ], [ %113, %159 ], [ %113, %165 ], [ %176, %174 ], !dbg !2212
  %182 = getelementptr %struct.SScoreLine, ptr addrspace(271) %181, i32 %112, !dbg !2277
  %183 = getelementptr i8, ptr addrspace(271) %182, i32 1420, !dbg !2279
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !2279
  %185 = mul nsw i32 %184, 100, !dbg !2280
  store i32 %185, ptr %19, align 4, !dbg !2281
  %186 = load i32, ptr %20, align 4, !dbg !2282
  %187 = add nsw i32 %186, 1, !dbg !2283
  store i32 %187, ptr %20, align 4, !dbg !2284, !DIAssignID !2285
    #dbg_assign(i32 %187, !216, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2285, ptr %20, !DIExpression(), !2092)
    #dbg_value(i64 1, !256, !DIExpression(), !2092)
  %188 = add i32 %180, -2, !dbg !2211
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 2004, !dbg !2213
  %190 = load i32, ptr addrspace(271) %189, align 4, !dbg !2213
  %191 = icmp slt i32 %188, %190, !dbg !2214
  br i1 %191, label %192, label %273, !dbg !2286

192:                                              ; preds = %179
    #dbg_value(i32 %188, !266, !DIExpression(), !2254)
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 12, !dbg !2255
  %194 = load ptr addrspace(271), ptr addrspace(271) %193, align 4, !dbg !2255
  %195 = addrspacecast ptr addrspace(271) %194 to ptr, !dbg !2256
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 1412, !dbg !2257
  %197 = getelementptr inbounds %struct.SScoreLine, ptr addrspace(271) %196, i32 %188, !dbg !2258
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !2259
    #dbg_value(ptr %21, !2177, !DIExpression(), !2260)
    #dbg_value(i32 96, !2183, !DIExpression(), !2260)
    #dbg_value(ptr %195, !2184, !DIExpression(), !2260)
    #dbg_value(i32 %198, !2185, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2260)
    #dbg_value(ptr %195, !2186, !DIExpression(), !2260)
  %199 = icmp eq ptr %195, null, !dbg !2287
  %200 = icmp slt i32 %198, -32
  %201 = or i1 %199, %200, !dbg !2288
  br i1 %201, label %223, label %202, !dbg !2288

202:                                              ; preds = %192
    #dbg_value(i32 %198, !2185, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2260)
  %203 = add nsw i32 %198, 33, !dbg !2264
  %204 = getelementptr inbounds nuw i8, ptr %195, i64 4, !dbg !2265
  %205 = load i32, ptr %204, align 4, !dbg !2265
  %206 = lshr i32 %205, 2, !dbg !2266
  %207 = icmp samesign ult i32 %203, %206, !dbg !2289
  br i1 %207, label %208, label %223, !dbg !2290

208:                                              ; preds = %202
  %209 = zext nneg i32 %203 to i64, !dbg !2269
  %210 = getelementptr inbounds nuw i32, ptr %195, i64 %209, !dbg !2269
  %211 = load i32, ptr %210, align 4, !dbg !2269
  %212 = and i32 %211, -4, !dbg !2270
  %213 = zext i32 %212 to i64, !dbg !2271
  %214 = getelementptr inbounds nuw i8, ptr %195, i64 %213, !dbg !2291
    #dbg_value(ptr %214, !2187, !DIExpression(), !2260)
  %215 = load i16, ptr %214, align 2, !dbg !2273
  %216 = icmp eq i16 %215, -257, !dbg !2292
  br i1 %216, label %217, label %223, !dbg !2293

217:                                              ; preds = %208
  %218 = call i32 @PortA11y_Utf8(ptr noundef nonnull %21, i32 noundef 96, ptr noundef nonnull %214) #5, !dbg !2276
  %219 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2277
  %220 = load i32, ptr %20, align 4, !dbg !2282
  %221 = load i32, ptr %5, align 4, !dbg !2278
  %222 = mul i32 %221, 3, !dbg !2210
  br label %223, !dbg !2276

223:                                              ; preds = %217, %208, %202, %192
  %224 = phi i32 [ %222, %217 ], [ %180, %208 ], [ %180, %202 ], [ %180, %192 ], !dbg !2210
  %225 = phi i32 [ %220, %217 ], [ %187, %208 ], [ %187, %202 ], [ %187, %192 ], !dbg !2282
  %226 = phi ptr addrspace(271) [ %219, %217 ], [ %181, %208 ], [ %181, %202 ], [ %181, %192 ], !dbg !2212
  %227 = getelementptr %struct.SScoreLine, ptr addrspace(271) %226, i32 %188, !dbg !2277
  %228 = getelementptr i8, ptr addrspace(271) %227, i32 1420, !dbg !2279
  %229 = load i32, ptr addrspace(271) %228, align 4, !dbg !2279
  %230 = mul nsw i32 %229, 100, !dbg !2294
  store i32 %230, ptr %22, align 4, !dbg !2295
  %231 = add nsw i32 %225, 1, !dbg !2296
  store i32 %231, ptr %20, align 4, !dbg !2297, !DIAssignID !2285
    #dbg_assign(i32 %231, !216, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2285, ptr %20, !DIExpression(), !2092)
    #dbg_value(i64 2, !256, !DIExpression(), !2092)
  %232 = add i32 %224, -1, !dbg !2211
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 2004, !dbg !2213
  %234 = load i32, ptr addrspace(271) %233, align 4, !dbg !2213
  %235 = icmp slt i32 %232, %234, !dbg !2214
  br i1 %235, label %236, label %273, !dbg !2298

236:                                              ; preds = %223
    #dbg_value(i32 %232, !266, !DIExpression(), !2254)
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 12, !dbg !2255
  %238 = load ptr addrspace(271), ptr addrspace(271) %237, align 4, !dbg !2255
  %239 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !2256
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 1412, !dbg !2257
  %241 = getelementptr inbounds %struct.SScoreLine, ptr addrspace(271) %240, i32 %232, !dbg !2258
  %242 = load i32, ptr addrspace(271) %241, align 4, !dbg !2259
    #dbg_value(ptr %23, !2177, !DIExpression(), !2260)
    #dbg_value(i32 96, !2183, !DIExpression(), !2260)
    #dbg_value(ptr %239, !2184, !DIExpression(), !2260)
    #dbg_value(i32 %242, !2185, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2260)
    #dbg_value(ptr %239, !2186, !DIExpression(), !2260)
  %243 = icmp eq ptr %239, null, !dbg !2299
  %244 = icmp slt i32 %242, -32
  %245 = or i1 %243, %244, !dbg !2300
  br i1 %245, label %265, label %246, !dbg !2300

246:                                              ; preds = %236
    #dbg_value(i32 %242, !2185, !DIExpression(DW_OP_plus_uconst, 32, DW_OP_stack_value), !2260)
  %247 = add nsw i32 %242, 33, !dbg !2264
  %248 = getelementptr inbounds nuw i8, ptr %239, i64 4, !dbg !2265
  %249 = load i32, ptr %248, align 4, !dbg !2265
  %250 = lshr i32 %249, 2, !dbg !2266
  %251 = icmp samesign ult i32 %247, %250, !dbg !2301
  br i1 %251, label %252, label %265, !dbg !2302

252:                                              ; preds = %246
  %253 = zext nneg i32 %247 to i64, !dbg !2269
  %254 = getelementptr inbounds nuw i32, ptr %239, i64 %253, !dbg !2269
  %255 = load i32, ptr %254, align 4, !dbg !2269
  %256 = and i32 %255, -4, !dbg !2270
  %257 = zext i32 %256 to i64, !dbg !2271
  %258 = getelementptr inbounds nuw i8, ptr %239, i64 %257, !dbg !2303
    #dbg_value(ptr %258, !2187, !DIExpression(), !2260)
  %259 = load i16, ptr %258, align 2, !dbg !2273
  %260 = icmp eq i16 %259, -257, !dbg !2304
  br i1 %260, label %261, label %265, !dbg !2305

261:                                              ; preds = %252
  %262 = call i32 @PortA11y_Utf8(ptr noundef nonnull %23, i32 noundef 96, ptr noundef nonnull %258) #5, !dbg !2276
  %263 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2277
  %264 = load i32, ptr %20, align 4, !dbg !2282
  br label %265, !dbg !2276

265:                                              ; preds = %261, %252, %246, %236
  %266 = phi i32 [ %264, %261 ], [ %231, %252 ], [ %231, %246 ], [ %231, %236 ], !dbg !2282
  %267 = phi ptr addrspace(271) [ %263, %261 ], [ %226, %252 ], [ %226, %246 ], [ %226, %236 ], !dbg !2277
  %268 = getelementptr %struct.SScoreLine, ptr addrspace(271) %267, i32 %232, !dbg !2277
  %269 = getelementptr i8, ptr addrspace(271) %268, i32 1420, !dbg !2279
  %270 = load i32, ptr addrspace(271) %269, align 4, !dbg !2279
  %271 = mul nsw i32 %270, 100, !dbg !2306
  store i32 %271, ptr %24, align 4, !dbg !2307
  %272 = add nsw i32 %266, 1, !dbg !2308
  store i32 %272, ptr %20, align 4, !dbg !2309, !DIAssignID !2285
    #dbg_assign(i32 %272, !216, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2285, ptr %20, !DIExpression(), !2092)
    #dbg_value(i64 3, !256, !DIExpression(), !2092)
  br label %273, !dbg !2310

273:                                              ; preds = %122, %129, %136, %143, %265, %223, %179, %117, %110
    #dbg_value(ptr %2, !2311, !DIExpression(), !2322)
  %274 = load i32, ptr %4, align 4, !dbg !2324
  %275 = icmp eq i32 %274, 2, !dbg !2326
  br i1 %275, label %300, label %276, !dbg !2327

276:                                              ; preds = %273
    #dbg_value(i32 0, !2318, !DIExpression(), !2322)
  %277 = call i32 @BattleSide_GetMemberCount(i32 noundef 1) #5, !dbg !2328
  %278 = icmp sgt i32 %277, 0, !dbg !2329
  br i1 %278, label %279, label %300, !dbg !2330

279:                                              ; preds = %276, %294
  %280 = phi i32 [ %295, %294 ], [ 0, %276 ]
    #dbg_value(i32 %280, !2318, !DIExpression(), !2322)
  %281 = call i32 @BattleSide_GetMemberChara(i32 noundef 1, i32 noundef %280) #5, !dbg !2331
    #dbg_value(i32 %281, !2319, !DIExpression(), !2332)
  %282 = icmp sgt i32 %281, -1, !dbg !2333
  %283 = icmp ne i32 %281, 255
  %284 = and i1 %282, %283, !dbg !2335
  br i1 %284, label %285, label %294, !dbg !2335

285:                                              ; preds = %279
  %286 = load i32, ptr %27, align 4, !dbg !2336
  %287 = sext i32 %286 to i64, !dbg !2338
  %288 = getelementptr inbounds i32, ptr %26, i64 %287, !dbg !2338
  store i32 %281, ptr %288, align 4, !dbg !2339
  %289 = call i32 @BattleSide_GetMemberCostume(i32 noundef 1, i32 noundef %280) #5, !dbg !2340
  %290 = load i32, ptr %27, align 4, !dbg !2341
  %291 = add nsw i32 %290, 1, !dbg !2342
  store i32 %291, ptr %27, align 4, !dbg !2343, !DIAssignID !2344
    #dbg_assign(i32 %291, !216, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2344, ptr %27, !DIExpression(), !2092)
  %292 = sext i32 %290 to i64, !dbg !2345
  %293 = getelementptr inbounds i32, ptr %28, i64 %292, !dbg !2345
  store i32 %289, ptr %293, align 4, !dbg !2346
  br label %294, !dbg !2347

294:                                              ; preds = %285, %279
  %295 = add nuw nsw i32 %280, 1, !dbg !2348
    #dbg_value(i32 %295, !2318, !DIExpression(), !2322)
  %296 = call i32 @BattleSide_GetMemberCount(i32 noundef 1) #5, !dbg !2328
  %297 = icmp slt i32 %295, %296, !dbg !2349
  %298 = icmp samesign ult i32 %280, 4, !dbg !2350
  %299 = select i1 %297, i1 %298, i1 false, !dbg !2350
  br i1 %299, label %279, label %300, !dbg !2351, !llvm.loop !2352

300:                                              ; preds = %294, %273, %276
  call void @Port_UltimateResult(ptr noundef nonnull %2) #5, !dbg !2355
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !2356
  %301 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 7), align 1, !dbg !2357
  %302 = zext i8 %301 to i32, !dbg !2358
  call void @Port_UltimateDeckPublish(i32 noundef 2, i32 noundef %302) #5, !dbg !2359
  call void @Gfx_EndFrame(i32 noundef 1) #5, !dbg !2360
  call void @Dma_Flush() #5, !dbg !2361
  call void @File_Stub264D90() #5, !dbg !2362
  %303 = call i32 @ColorFade_IsInDone() #5, !dbg !2363
  %304 = icmp eq i32 %303, 0, !dbg !2365
  br i1 %304, label %318, label %305, !dbg !2366

305:                                              ; preds = %300
  %306 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2367
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 1228, !dbg !2370
  %308 = load i32, ptr addrspace(271) %307, align 4, !dbg !2370
  %309 = and i32 %308, 8, !dbg !2371
  %310 = icmp eq i32 %309, 0, !dbg !2372
  br i1 %310, label %311, label %318, !dbg !2373

311:                                              ; preds = %305
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 1016, !dbg !2374
  %313 = load i32, ptr addrspace(271) %312, align 4, !dbg !2374
  %314 = and i32 %313, 2, !dbg !2375
  %315 = icmp eq i32 %314, 0, !dbg !2376
  br i1 %315, label %318, label %316, !dbg !2377

316:                                              ; preds = %311
  %317 = or disjoint i32 %308, 8, !dbg !2378
  store i32 %317, ptr addrspace(271) %307, align 4, !dbg !2380
  br label %318, !dbg !2381

318:                                              ; preds = %305, %311, %316, %300
  %319 = call i32 @ColorFade_IsFadingOut() #5, !dbg !2382
  %320 = icmp eq i32 %319, 0, !dbg !2384
  br i1 %320, label %322, label %321, !dbg !2385

321:                                              ; preds = %318
  call void @Bgm_FadeOutStep() #5, !dbg !2386
  call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !2388
  br label %336, !dbg !2389

322:                                              ; preds = %318
  %323 = call i32 @ColorFade_IsOutDone() #5, !dbg !2390
  %324 = icmp eq i32 %323, 0, !dbg !2392
  br i1 %324, label %325, label %342, !dbg !2393

325:                                              ; preds = %322
  %326 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2394
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 1228, !dbg !2396
  %328 = load i32, ptr addrspace(271) %327, align 4, !dbg !2396
  %329 = and i32 %328, 2, !dbg !2397
  %330 = icmp eq i32 %329, 0, !dbg !2398
  br i1 %330, label %337, label %331, !dbg !2399

331:                                              ; preds = %325
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 1280, !dbg !2400
  %333 = load i32, ptr addrspace(271) %332, align 4, !dbg !2400
  %334 = icmp eq i32 %333, 0, !dbg !2403
  br i1 %334, label %335, label %336, !dbg !2404

335:                                              ; preds = %331
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !2405
  br label %336, !dbg !2407

336:                                              ; preds = %335, %331, %341, %337, %321
  br label %35, !dbg !2083

337:                                              ; preds = %325
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 1296, !dbg !2408
  %339 = load i32, ptr addrspace(271) %338, align 4, !dbg !2408
  %340 = icmp eq i32 %339, 0, !dbg !2410
  br i1 %340, label %341, label %336, !dbg !2411

341:                                              ; preds = %337
  call void @SurvResult_Input(ptr nonnull poison) #6, !dbg !2412
  br label %336, !dbg !2414

342:                                              ; preds = %322
  call void @Port_UltimateDeckPublish(i32 noundef 0, i32 noundef 0) #5, !dbg !2415
  call void @Port_UltimateResult(ptr noundef null) #5, !dbg !2416
  call void @IconWin_Term() #5, !dbg !2417
    #dbg_value(i32 poison, !878, !DIExpression(), !2419)
  %343 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2420
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 1008, !dbg !2421
  %345 = addrspacecast ptr addrspace(271) %344 to ptr, !dbg !2422
  call void @Flash_Destroy(ptr noundef %345) #5, !dbg !2423
  %346 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2424
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %346, i32 4, !dbg !2425
  %348 = load ptr addrspace(271), ptr addrspace(271) %347, align 4, !dbg !2425
  %349 = icmp eq ptr addrspace(271) %348, null, !dbg !2426
  br i1 %349, label %355, label %350, !dbg !2427

350:                                              ; preds = %342
  %351 = addrspacecast ptr addrspace(271) %348 to ptr, !dbg !2428
  call void @Heap_Free(ptr noundef %351) #5, !dbg !2429
  %352 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2430
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 4, !dbg !2431
  store ptr addrspace(271) null, ptr addrspace(271) %353, align 4, !dbg !2432
  %354 = load ptr addrspace(271), ptr @gSurvResult, align 4, !dbg !2433
  br label %355, !dbg !2434

355:                                              ; preds = %350, %342
  %356 = phi ptr addrspace(271) [ %354, %350 ], [ %346, %342 ], !dbg !2433
  %357 = icmp eq ptr addrspace(271) %356, null, !dbg !2435
  br i1 %357, label %360, label %358, !dbg !2436

358:                                              ; preds = %355
  %359 = addrspacecast ptr addrspace(271) %356 to ptr, !dbg !2437
  call void @Heap_Free(ptr noundef %359) #5, !dbg !2438
  store ptr addrspace(271) null, ptr @gSurvResult, align 4, !dbg !2439
  br label %360, !dbg !2440

360:                                              ; preds = %355, %358
  call void @Dma_ResetBuffers() #5, !dbg !2441
  ret i32 1, !dbg !2442
}

; Function Attrs: noimplicitfloat
declare !dbg !2443 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2446 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2447 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2449 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2450 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2451 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2452 dso_local void @Port_UltimateDeckPublish(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2455 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2456 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2457 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2458 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2459 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2460 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2461 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2462 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2463 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2464 dso_local void @Port_UltimateResult(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2469 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !2470 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2473 dso_local i32 @BattleSide_GetMemberCount(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2474 dso_local i32 @BattleSide_GetMemberChara(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2477 dso_local i32 @BattleSide_GetMemberCostume(i32 noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!376, !377, !378, !379, !380, !381, !382}
!llvm.ident = !{!383}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gSurvResult", scope: !2, file: !79, line: 10, type: !275, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !30, globals: !76, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_s_c.c", directory: "/tmp/bt3")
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
!30 = !{!31, !34, !37, !49, !70, !7, !71, !75}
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
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "SProgress", file: !51, line: 72, baseType: !52)
!51 = !DIFile(filename: "include/menu/menu_s.h", directory: "/tmp/bt3")
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SProgress", file: !51, line: 62, size: 12896, elements: !53)
!53 = !{!54, !55, !56, !61, !62, !63, !67, !68, !69}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !52, file: !51, line: 63, baseType: !44, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !52, file: !51, line: 64, baseType: !44, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !52, file: !51, line: 65, baseType: !57, size: 96, offset: 64)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !58, size: 96, elements: !59)
!58 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!59 = !{!60}
!60 = !DISubrange(count: 3)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !52, file: !51, line: 66, baseType: !44, size: 32, offset: 160)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !52, file: !51, line: 67, baseType: !44, size: 32, offset: 192)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !52, file: !51, line: 68, baseType: !64, size: 12576, offset: 224)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 12576, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 1572)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !52, file: !51, line: 69, baseType: !44, size: 32, offset: 12800)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "teamSize", scope: !52, file: !51, line: 70, baseType: !44, size: 32, offset: 12832)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !52, file: !51, line: 71, baseType: !44, size: 32, offset: 12864)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!72 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !73)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !33, line: 16, baseType: !74)
!74 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!76 = !{!0, !77, !84, !89, !94, !96, !98, !100, !102, !104, !109, !114, !116, !121, !123, !125, !127, !129, !131, !136, !138, !140, !142, !144, !146, !148, !150, !152, !154, !159, !161, !166, !171, !176, !178, !180, !182, !184, !186, !191, !193, !195, !197, !199, !204, !206, !208, !210}
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !79, line: 151, type: !80, isLocal: true, isDefinition: true)
!79 = !DIFile(filename: "src/menu/menu_s_c.c", directory: "/tmp/bt3")
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 112, elements: !82)
!81 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!82 = !{!83}
!83 = !DISubrange(count: 14)
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(scope: null, file: !79, line: 151, type: !86, isLocal: true, isDefinition: true)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 144, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 18)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(scope: null, file: !79, line: 153, type: !91, isLocal: true, isDefinition: true)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 160, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 20)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(scope: null, file: !79, line: 156, type: !86, isLocal: true, isDefinition: true)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !79, line: 156, type: !86, isLocal: true, isDefinition: true)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !79, line: 166, type: !80, isLocal: true, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !79, line: 168, type: !80, isLocal: true, isDefinition: true)
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !79, line: 174, type: !91, isLocal: true, isDefinition: true)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !79, line: 185, type: !106, isLocal: true, isDefinition: true)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 176, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 22)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !79, line: 193, type: !111, isLocal: true, isDefinition: true)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 152, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 19)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !79, line: 194, type: !91, isLocal: true, isDefinition: true)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !79, line: 195, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 120, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 15)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !79, line: 198, type: !111, isLocal: true, isDefinition: true)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !79, line: 204, type: !86, isLocal: true, isDefinition: true)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !79, line: 209, type: !86, isLocal: true, isDefinition: true)
!127 = !DIGlobalVariableExpression(var: !128, expr: !DIExpression())
!128 = distinct !DIGlobalVariable(scope: null, file: !79, line: 219, type: !80, isLocal: true, isDefinition: true)
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(scope: null, file: !79, line: 221, type: !80, isLocal: true, isDefinition: true)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !79, line: 224, type: !133, isLocal: true, isDefinition: true)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 136, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 17)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !79, line: 231, type: !118, isLocal: true, isDefinition: true)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(scope: null, file: !79, line: 237, type: !80, isLocal: true, isDefinition: true)
!140 = !DIGlobalVariableExpression(var: !141, expr: !DIExpression())
!141 = distinct !DIGlobalVariable(scope: null, file: !79, line: 239, type: !111, isLocal: true, isDefinition: true)
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(scope: null, file: !79, line: 244, type: !118, isLocal: true, isDefinition: true)
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(scope: null, file: !79, line: 246, type: !111, isLocal: true, isDefinition: true)
!146 = !DIGlobalVariableExpression(var: !147, expr: !DIExpression())
!147 = distinct !DIGlobalVariable(scope: null, file: !79, line: 251, type: !118, isLocal: true, isDefinition: true)
!148 = !DIGlobalVariableExpression(var: !149, expr: !DIExpression())
!149 = distinct !DIGlobalVariable(scope: null, file: !79, line: 253, type: !86, isLocal: true, isDefinition: true)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !79, line: 258, type: !86, isLocal: true, isDefinition: true)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !79, line: 260, type: !86, isLocal: true, isDefinition: true)
!154 = !DIGlobalVariableExpression(var: !155, expr: !DIExpression())
!155 = distinct !DIGlobalVariable(scope: null, file: !79, line: 274, type: !156, isLocal: true, isDefinition: true)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 128, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 16)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(scope: null, file: !79, line: 274, type: !86, isLocal: true, isDefinition: true)
!161 = !DIGlobalVariableExpression(var: !162, expr: !DIExpression())
!162 = distinct !DIGlobalVariable(scope: null, file: !79, line: 313, type: !163, isLocal: true, isDefinition: true)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 96, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 12)
!166 = !DIGlobalVariableExpression(var: !167, expr: !DIExpression())
!167 = distinct !DIGlobalVariable(scope: null, file: !79, line: 314, type: !168, isLocal: true, isDefinition: true)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 72, elements: !169)
!169 = !{!170}
!170 = !DISubrange(count: 9)
!171 = !DIGlobalVariableExpression(var: !172, expr: !DIExpression())
!172 = distinct !DIGlobalVariable(scope: null, file: !79, line: 317, type: !173, isLocal: true, isDefinition: true)
!173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 104, elements: !174)
!174 = !{!175}
!175 = !DISubrange(count: 13)
!176 = !DIGlobalVariableExpression(var: !177, expr: !DIExpression())
!177 = distinct !DIGlobalVariable(scope: null, file: !79, line: 323, type: !173, isLocal: true, isDefinition: true)
!178 = !DIGlobalVariableExpression(var: !179, expr: !DIExpression())
!179 = distinct !DIGlobalVariable(scope: null, file: !79, line: 326, type: !80, isLocal: true, isDefinition: true)
!180 = !DIGlobalVariableExpression(var: !181, expr: !DIExpression())
!181 = distinct !DIGlobalVariable(scope: null, file: !79, line: 333, type: !86, isLocal: true, isDefinition: true)
!182 = !DIGlobalVariableExpression(var: !183, expr: !DIExpression())
!183 = distinct !DIGlobalVariable(scope: null, file: !79, line: 335, type: !106, isLocal: true, isDefinition: true)
!184 = !DIGlobalVariableExpression(var: !185, expr: !DIExpression())
!185 = distinct !DIGlobalVariable(scope: null, file: !79, line: 340, type: !86, isLocal: true, isDefinition: true)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !79, line: 342, type: !188, isLocal: true, isDefinition: true)
!188 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 88, elements: !189)
!189 = !{!190}
!190 = !DISubrange(count: 11)
!191 = !DIGlobalVariableExpression(var: !192, expr: !DIExpression())
!192 = distinct !DIGlobalVariable(scope: null, file: !79, line: 436, type: !86, isLocal: true, isDefinition: true)
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(scope: null, file: !79, line: 523, type: !91, isLocal: true, isDefinition: true)
!195 = !DIGlobalVariableExpression(var: !196, expr: !DIExpression())
!196 = distinct !DIGlobalVariable(scope: null, file: !79, line: 525, type: !106, isLocal: true, isDefinition: true)
!197 = !DIGlobalVariableExpression(var: !198, expr: !DIExpression())
!198 = distinct !DIGlobalVariable(scope: null, file: !79, line: 533, type: !133, isLocal: true, isDefinition: true)
!199 = !DIGlobalVariableExpression(var: !200, expr: !DIExpression())
!200 = distinct !DIGlobalVariable(scope: null, file: !79, line: 544, type: !201, isLocal: true, isDefinition: true)
!201 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 200, elements: !202)
!202 = !{!203}
!203 = !DISubrange(count: 25)
!204 = !DIGlobalVariableExpression(var: !205, expr: !DIExpression())
!205 = distinct !DIGlobalVariable(scope: null, file: !79, line: 546, type: !118, isLocal: true, isDefinition: true)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !79, line: 586, type: !80, isLocal: true, isDefinition: true)
!208 = !DIGlobalVariableExpression(var: !209, expr: !DIExpression())
!209 = distinct !DIGlobalVariable(scope: null, file: !79, line: 621, type: !118, isLocal: true, isDefinition: true)
!210 = !DIGlobalVariableExpression(var: !211, expr: !DIExpression())
!211 = distinct !DIGlobalVariable(name: "phases", scope: !212, file: !79, line: 637, type: !271, isLocal: true, isDefinition: true)
!212 = distinct !DISubprogram(name: "ultimate_publish_result", scope: !79, file: !79, line: 636, type: !213, scopeLine: 636, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !215, keyInstructions: true)
!213 = !DISubroutineType(types: !214)
!214 = !{null}
!215 = !{!216, !256, !257, !261, !262, !264, !266}
!216 = !DILocalVariable(name: "v", scope: !212, file: !79, line: 638, type: !217)
!217 = !DIDerivedType(tag: DW_TAG_typedef, name: "UltimateResultView", file: !6, line: 37, baseType: !218)
!218 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UltimateResultView", file: !6, line: 32, size: 5312, elements: !219)
!219 = !{!220, !221, !222, !223, !224, !225, !226, !227, !228, !229, !230, !231, !232, !233, !234, !236, !237, !241, !242, !244, !245, !249, !253}
!220 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !218, file: !6, line: 33, baseType: !45, size: 32)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "outcome", scope: !218, file: !6, line: 33, baseType: !45, size: 32, offset: 32)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !218, file: !6, line: 33, baseType: !45, size: 32, offset: 64)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !218, file: !6, line: 33, baseType: !45, size: 32, offset: 96)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !218, file: !6, line: 33, baseType: !45, size: 32, offset: 128)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !218, file: !6, line: 33, baseType: !45, size: 32, offset: 160)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !218, file: !6, line: 33, baseType: !45, size: 32, offset: 192)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "rankVisible", scope: !218, file: !6, line: 33, baseType: !45, size: 32, offset: 224)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "record", scope: !218, file: !6, line: 33, baseType: !45, size: 32, offset: 256)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !218, file: !6, line: 34, baseType: !45, size: 32, offset: 288)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "convert", scope: !218, file: !6, line: 34, baseType: !45, size: 32, offset: 320)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !218, file: !6, line: 34, baseType: !45, size: 32, offset: 352)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "choice", scope: !218, file: !6, line: 34, baseType: !45, size: 32, offset: 384)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "place", scope: !218, file: !6, line: 34, baseType: !45, size: 32, offset: 416)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !218, file: !6, line: 34, baseType: !235, size: 96, offset: 448)
!235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 96, elements: !59)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "foeCount", scope: !218, file: !6, line: 34, baseType: !45, size: 32, offset: 544)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "foes", scope: !218, file: !6, line: 34, baseType: !238, size: 256, offset: 576)
!238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 256, elements: !239)
!239 = !{!240}
!240 = !DISubrange(count: 8)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !218, file: !6, line: 34, baseType: !238, size: 256, offset: 832)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !218, file: !6, line: 35, baseType: !243, size: 128, offset: 1088)
!243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !45, size: 128, elements: !46)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !218, file: !6, line: 35, baseType: !243, size: 128, offset: 1216)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "title", scope: !218, file: !6, line: 36, baseType: !246, size: 768, offset: 1344)
!246 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 768, elements: !247)
!247 = !{!248}
!248 = !DISubrange(count: 96)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !218, file: !6, line: 36, baseType: !250, size: 896, offset: 2112)
!250 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 896, elements: !251)
!251 = !{!252}
!252 = !DISubrange(count: 112)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !218, file: !6, line: 36, baseType: !254, size: 2304, offset: 3008)
!254 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 2304, elements: !255)
!255 = !{!60, !248}
!256 = !DILocalVariable(name: "i", scope: !212, file: !79, line: 639, type: !44)
!257 = !DILocalVariable(name: "__r2l4", scope: !258, file: !79, line: 655, type: !44)
!258 = distinct !DILexicalBlock(scope: !259, file: !79, line: 655, column: 10)
!259 = distinct !DILexicalBlock(scope: !260, file: !79, line: 654, column: 37)
!260 = distinct !DILexicalBlock(scope: !212, file: !79, line: 654, column: 9)
!261 = !DILocalVariable(name: "__r2l5", scope: !258, file: !79, line: 655, type: !58)
!262 = !DILocalVariable(name: "__r2l6", scope: !258, file: !79, line: 655, type: !263)
!263 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!264 = !DILocalVariable(name: "__r2l7", scope: !258, file: !79, line: 655, type: !265)
!265 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 64)
!266 = !DILocalVariable(name: "index", scope: !267, file: !79, line: 666, type: !44)
!267 = distinct !DILexicalBlock(scope: !268, file: !79, line: 664, column: 89)
!268 = distinct !DILexicalBlock(scope: !269, file: !79, line: 664, column: 9)
!269 = distinct !DILexicalBlock(scope: !270, file: !79, line: 663, column: 12)
!270 = distinct !DILexicalBlock(scope: !212, file: !79, line: 657, column: 9)
!271 = !DICompositeType(tag: DW_TAG_array_type, baseType: !272, size: 192, elements: !273)
!272 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !45)
!273 = !{!274}
!274 = !DISubrange(count: 6)
!275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 32)
!276 = !DIDerivedType(tag: DW_TAG_typedef, name: "SurvResult", file: !51, line: 258, baseType: !277)
!277 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SurvResult", file: !51, line: 222, size: 16320, elements: !278)
!278 = !{!279, !280, !281, !282, !283, !284, !285, !294, !295, !296, !311, !312, !316, !317, !319, !320, !324, !325, !326, !327, !328, !329, !330, !331, !332, !333, !334, !335, !336, !337, !338, !340, !373, !374, !375}
!279 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !277, file: !51, line: 223, baseType: !31, size: 32)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !277, file: !51, line: 224, baseType: !31, size: 32, offset: 32)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !277, file: !51, line: 225, baseType: !44, size: 32, offset: 64)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !277, file: !51, line: 226, baseType: !58, size: 32, offset: 96)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !277, file: !51, line: 227, baseType: !58, size: 32, offset: 128)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "itemText", scope: !277, file: !51, line: 228, baseType: !58, size: 32, offset: 160)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !277, file: !51, line: 229, baseType: !286, size: 6720, offset: 192)
!286 = !DICompositeType(tag: DW_TAG_array_type, baseType: !287, size: 6720, elements: !273)
!287 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !39, line: 270, baseType: !288)
!288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !39, line: 268, size: 1120, elements: !289)
!289 = !{!290}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !288, file: !39, line: 269, baseType: !291, size: 1120)
!291 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 1120, elements: !292)
!292 = !{!293}
!293 = !DISubrange(count: 140)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "itemBox", scope: !277, file: !51, line: 230, baseType: !287, size: 1120, offset: 6912)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "price", scope: !277, file: !51, line: 231, baseType: !58, size: 32, offset: 8032)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !277, file: !51, line: 232, baseType: !297, size: 352, offset: 8064)
!297 = !DICompositeType(tag: DW_TAG_array_type, baseType: !298, size: 352, elements: !309)
!298 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !39, line: 27, baseType: !299)
!299 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !39, line: 20, size: 352, elements: !300)
!300 = !{!301, !302, !304, !305, !306, !307}
!301 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !299, file: !39, line: 21, baseType: !34, size: 32)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !299, file: !39, line: 22, baseType: !303, size: 32, offset: 32)
!303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !299, file: !39, line: 23, baseType: !32, size: 32, offset: 64)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !299, file: !39, line: 24, baseType: !32, size: 32, offset: 96)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !299, file: !39, line: 25, baseType: !32, size: 32, offset: 128)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !299, file: !39, line: 26, baseType: !308, size: 192, offset: 160)
!308 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 192, elements: !273)
!309 = !{!310}
!310 = !DISubrange(count: 1)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !277, file: !51, line: 233, baseType: !58, size: 32, offset: 8416)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !277, file: !51, line: 234, baseType: !313, size: 1376, offset: 8448)
!313 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 1376, elements: !314)
!314 = !{!315}
!315 = !DISubrange(count: 43)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !277, file: !51, line: 235, baseType: !44, size: 32, offset: 9824)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "unk4D0", scope: !277, file: !51, line: 236, baseType: !318, size: 384, offset: 9856)
!318 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 384, elements: !164)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !277, file: !51, line: 237, baseType: !44, size: 32, offset: 10240)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "unk504", scope: !277, file: !51, line: 238, baseType: !321, size: 64, offset: 10272)
!321 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 64, elements: !322)
!322 = !{!323}
!323 = !DISubrange(count: 2)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !277, file: !51, line: 239, baseType: !44, size: 32, offset: 10336)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !277, file: !51, line: 240, baseType: !44, size: 32, offset: 10368)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "talkLast", scope: !277, file: !51, line: 241, baseType: !44, size: 32, offset: 10400)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "voiceSkip", scope: !277, file: !51, line: 242, baseType: !44, size: 32, offset: 10432)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !277, file: !51, line: 243, baseType: !44, size: 32, offset: 10464)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "unk520", scope: !277, file: !51, line: 244, baseType: !44, size: 32, offset: 10496)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !277, file: !51, line: 245, baseType: !44, size: 32, offset: 10528)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "mouth", scope: !277, file: !51, line: 246, baseType: !44, size: 32, offset: 10560)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !277, file: !51, line: 247, baseType: !44, size: 32, offset: 10592)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !277, file: !51, line: 248, baseType: !44, size: 32, offset: 10624)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "outcome", scope: !277, file: !51, line: 249, baseType: !44, size: 32, offset: 10656)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "newRecord", scope: !277, file: !51, line: 250, baseType: !44, size: 32, offset: 10688)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "gotItem", scope: !277, file: !51, line: 251, baseType: !44, size: 32, offset: 10720)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "pageDone", scope: !277, file: !51, line: 252, baseType: !35, size: 8, offset: 10752)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "unk541", scope: !277, file: !51, line: 253, baseType: !339, size: 24, offset: 10760)
!339 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 24, elements: !59)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !277, file: !51, line: 254, baseType: !341, size: 5440, offset: 10784)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "SScore", file: !51, line: 130, baseType: !342)
!342 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SScore", file: !51, line: 114, size: 5440, elements: !343)
!343 = !{!344, !345, !346, !347, !348, !356, !360, !362, !363, !364, !365, !368, !369, !370, !372}
!344 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !342, file: !51, line: 115, baseType: !44, size: 32)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !342, file: !51, line: 116, baseType: !44, size: 32, offset: 32)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "convert", scope: !342, file: !51, line: 117, baseType: !44, size: 32, offset: 64)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !342, file: !51, line: 118, baseType: !44, size: 32, offset: 96)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !342, file: !51, line: 119, baseType: !349, size: 384, offset: 128)
!349 = !DICompositeType(tag: DW_TAG_array_type, baseType: !350, size: 384, elements: !46)
!350 = !DIDerivedType(tag: DW_TAG_typedef, name: "SScoreLine", file: !51, line: 112, baseType: !351)
!351 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SScoreLine", file: !51, line: 108, size: 96, elements: !352)
!352 = !{!353, !354, !355}
!353 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !351, file: !51, line: 109, baseType: !44, size: 32)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "remain", scope: !351, file: !51, line: 110, baseType: !44, size: 32, offset: 32)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !351, file: !51, line: 111, baseType: !44, size: 32, offset: 64)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !342, file: !51, line: 120, baseType: !357, size: 4608, offset: 512)
!357 = !DICompositeType(tag: DW_TAG_array_type, baseType: !350, size: 4608, elements: !358)
!358 = !{!359}
!359 = !DISubrange(count: 48)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "shown", scope: !342, file: !51, line: 121, baseType: !361, size: 96, offset: 5120)
!361 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 96, elements: !59)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "lineCount", scope: !342, file: !51, line: 122, baseType: !44, size: 32, offset: 5216)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "bonusCount", scope: !342, file: !51, line: 123, baseType: !44, size: 32, offset: 5248)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !342, file: !51, line: 124, baseType: !32, size: 32, offset: 5280)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !342, file: !51, line: 125, baseType: !366, size: 16, offset: 5312)
!366 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !33, line: 15, baseType: !367)
!367 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !342, file: !51, line: 126, baseType: !366, size: 16, offset: 5328)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !342, file: !51, line: 127, baseType: !366, size: 16, offset: 5344)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "unk29E", scope: !342, file: !51, line: 128, baseType: !371, size: 48, offset: 5360)
!371 = !DICompositeType(tag: DW_TAG_array_type, baseType: !366, size: 48, elements: !59)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !342, file: !51, line: 129, baseType: !44, size: 32, offset: 5408)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "counting", scope: !277, file: !51, line: 255, baseType: !44, size: 32, offset: 16224)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !277, file: !51, line: 256, baseType: !44, size: 32, offset: 16256)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "started", scope: !277, file: !51, line: 257, baseType: !44, size: 32, offset: 16288)
!376 = !{i32 7, !"Dwarf Version", i32 4}
!377 = !{i32 2, !"Debug Info Version", i32 3}
!378 = !{i32 1, !"wchar_size", i32 2}
!379 = !{i32 8, !"PIC Level", i32 2}
!380 = !{i32 7, !"uwtable", i32 2}
!381 = !{i32 1, !"MaxTLSAlign", i32 65536}
!382 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!383 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!384 = distinct !DISubprogram(name: "SurvResult_Init", scope: !79, file: !79, line: 27, type: !385, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !387, keyInstructions: true)
!385 = !DISubroutineType(types: !386)
!386 = !{null, !44}
!387 = !{!388, !389, !390, !391, !394, !395}
!388 = !DILocalVariable(name: "section", arg: 1, scope: !384, file: !79, line: 27, type: !44)
!389 = !DILocalVariable(name: "res", scope: !384, file: !79, line: 28, type: !37)
!390 = !DILocalVariable(name: "i", scope: !384, file: !79, line: 29, type: !44)
!391 = !DILocalVariable(name: "__r2l1", scope: !392, file: !79, line: 114, type: !393)
!392 = distinct !DILexicalBlock(scope: !384, file: !79, line: 114, column: 10)
!393 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 32)
!394 = !DILocalVariable(name: "__r2l2", scope: !392, file: !79, line: 114, type: !44)
!395 = !DILocalVariable(name: "__r2l3", scope: !392, file: !79, line: 114, type: !44)
!396 = distinct !DIAssignID()
!397 = !DILocation(line: 0, scope: !384)
!398 = !DILocation(line: 28, column: 5, scope: !384)
!399 = distinct !DIAssignID()
!400 = !DILocation(line: 31, column: 19, scope: !384, atomGroup: 2, atomRank: 3)
!401 = !DILocation(line: 31, column: 19, scope: !384, atomGroup: 2, atomRank: 2)
!402 = !DILocation(line: 31, column: 17, scope: !384, atomGroup: 2, atomRank: 1)
!403 = !DILocation(line: 32, column: 5, scope: !384)
!404 = !DILocation(line: 33, column: 72, scope: !384)
!405 = !DILocation(line: 33, column: 87, scope: !384)
!406 = !DILocation(line: 33, column: 139, scope: !384)
!407 = !DILocation(line: 33, column: 83, scope: !384, atomGroup: 3, atomRank: 2)
!408 = !DILocation(line: 33, column: 5, scope: !384)
!409 = !DILocation(line: 33, column: 23, scope: !384, atomGroup: 3, atomRank: 1)
!410 = !DILocation(line: 34, column: 38, scope: !384)
!411 = !DILocation(line: 34, column: 51, scope: !384)
!412 = !DILocation(line: 34, column: 24, scope: !384, atomGroup: 4, atomRank: 3)
!413 = !DILocation(line: 34, column: 24, scope: !384, atomGroup: 4, atomRank: 2)
!414 = !DILocation(line: 34, column: 5, scope: !384)
!415 = !DILocation(line: 34, column: 18, scope: !384)
!416 = !DILocation(line: 34, column: 22, scope: !384, atomGroup: 4, atomRank: 1)
!417 = !DILocation(line: 35, column: 62, scope: !384)
!418 = !DILocation(line: 35, column: 75, scope: !384)
!419 = !DILocation(line: 35, column: 84, scope: !384)
!420 = !DILocation(line: 35, column: 137, scope: !384)
!421 = !DILocation(line: 35, column: 80, scope: !384, atomGroup: 5, atomRank: 2)
!422 = !DILocation(line: 35, column: 9, scope: !384, atomGroup: 5, atomRank: 1)
!423 = distinct !DIAssignID()
!424 = !DILocation(line: 35, column: 171, scope: !384)
!425 = !DILocation(line: 35, column: 145, scope: !384)
!426 = !DILocation(line: 36, column: 23, scope: !384, atomGroup: 6, atomRank: 2)
!427 = !DILocation(line: 36, column: 5, scope: !384)
!428 = !DILocation(line: 36, column: 18, scope: !384)
!429 = !DILocation(line: 36, column: 21, scope: !384, atomGroup: 6, atomRank: 1)
!430 = !DILocation(line: 37, column: 62, scope: !384)
!431 = !DILocation(line: 37, column: 75, scope: !384)
!432 = !DILocation(line: 37, column: 84, scope: !384)
!433 = !DILocation(line: 37, column: 137, scope: !384)
!434 = !DILocation(line: 37, column: 80, scope: !384, atomGroup: 7, atomRank: 2)
!435 = !DILocation(line: 37, column: 9, scope: !384, atomGroup: 7, atomRank: 1)
!436 = distinct !DIAssignID()
!437 = !DILocation(line: 37, column: 171, scope: !384)
!438 = !DILocation(line: 37, column: 145, scope: !384)
!439 = !DILocation(line: 38, column: 30, scope: !384)
!440 = !DILocation(line: 38, column: 36, scope: !384)
!441 = !DILocation(line: 38, column: 5, scope: !384)
!442 = !DILocation(line: 38, column: 26, scope: !384, atomGroup: 8, atomRank: 1)
!443 = !DILocation(line: 39, column: 30, scope: !384)
!444 = !DILocation(line: 39, column: 36, scope: !384)
!445 = !DILocation(line: 39, column: 40, scope: !384, atomGroup: 9, atomRank: 2)
!446 = !DILocation(line: 39, column: 5, scope: !384)
!447 = !DILocation(line: 39, column: 26, scope: !384, atomGroup: 9, atomRank: 1)
!448 = !DILocation(line: 40, column: 30, scope: !384)
!449 = !DILocation(line: 40, column: 36, scope: !384)
!450 = !DILocation(line: 40, column: 40, scope: !384, atomGroup: 10, atomRank: 2)
!451 = !DILocation(line: 40, column: 5, scope: !384)
!452 = !DILocation(line: 40, column: 26, scope: !384, atomGroup: 10, atomRank: 1)
!453 = !DILocation(line: 41, column: 62, scope: !384)
!454 = !DILocation(line: 41, column: 75, scope: !384)
!455 = !DILocation(line: 41, column: 84, scope: !384)
!456 = !DILocation(line: 41, column: 137, scope: !384)
!457 = !DILocation(line: 41, column: 80, scope: !384, atomGroup: 11, atomRank: 2)
!458 = !DILocation(line: 41, column: 9, scope: !384, atomGroup: 11, atomRank: 1)
!459 = distinct !DIAssignID()
!460 = !DILocation(line: 41, column: 171, scope: !384)
!461 = !DILocation(line: 41, column: 145, scope: !384)
!462 = !DILocation(line: 42, column: 29, scope: !384)
!463 = !DILocation(line: 42, column: 35, scope: !384)
!464 = !DILocation(line: 42, column: 5, scope: !384)
!465 = !DILocation(line: 42, column: 18, scope: !384)
!466 = !DILocation(line: 42, column: 25, scope: !384, atomGroup: 12, atomRank: 1)
!467 = !DILocation(line: 43, column: 29, scope: !384)
!468 = !DILocation(line: 43, column: 35, scope: !384)
!469 = !DILocation(line: 43, column: 39, scope: !384, atomGroup: 13, atomRank: 2)
!470 = !DILocation(line: 43, column: 5, scope: !384)
!471 = !DILocation(line: 43, column: 25, scope: !384, atomGroup: 13, atomRank: 1)
!472 = !DILocation(line: 44, column: 30, scope: !384)
!473 = !DILocation(line: 44, column: 36, scope: !384)
!474 = !DILocation(line: 44, column: 40, scope: !384, atomGroup: 14, atomRank: 2)
!475 = !DILocation(line: 44, column: 5, scope: !384)
!476 = !DILocation(line: 44, column: 26, scope: !384, atomGroup: 14, atomRank: 1)
!477 = !DILocation(line: 45, column: 30, scope: !384)
!478 = !DILocation(line: 45, column: 36, scope: !384)
!479 = !DILocation(line: 45, column: 40, scope: !384, atomGroup: 15, atomRank: 2)
!480 = !DILocation(line: 45, column: 5, scope: !384)
!481 = !DILocation(line: 45, column: 26, scope: !384, atomGroup: 15, atomRank: 1)
!482 = !DILocation(line: 46, column: 30, scope: !384)
!483 = !DILocation(line: 46, column: 36, scope: !384)
!484 = !DILocation(line: 46, column: 40, scope: !384, atomGroup: 16, atomRank: 2)
!485 = !DILocation(line: 46, column: 5, scope: !384)
!486 = !DILocation(line: 46, column: 26, scope: !384, atomGroup: 16, atomRank: 1)
!487 = !DILocation(line: 47, column: 30, scope: !384)
!488 = !DILocation(line: 47, column: 36, scope: !384)
!489 = !DILocation(line: 47, column: 40, scope: !384, atomGroup: 17, atomRank: 2)
!490 = !DILocation(line: 47, column: 5, scope: !384)
!491 = !DILocation(line: 47, column: 26, scope: !384, atomGroup: 17, atomRank: 1)
!492 = !DILocation(line: 48, column: 30, scope: !384)
!493 = !DILocation(line: 48, column: 36, scope: !384)
!494 = !DILocation(line: 48, column: 40, scope: !384, atomGroup: 18, atomRank: 2)
!495 = !DILocation(line: 48, column: 5, scope: !384)
!496 = !DILocation(line: 48, column: 26, scope: !384, atomGroup: 18, atomRank: 1)
!497 = !DILocation(line: 49, column: 30, scope: !384)
!498 = !DILocation(line: 49, column: 36, scope: !384)
!499 = !DILocation(line: 49, column: 40, scope: !384, atomGroup: 19, atomRank: 2)
!500 = !DILocation(line: 49, column: 5, scope: !384)
!501 = !DILocation(line: 49, column: 26, scope: !384, atomGroup: 19, atomRank: 1)
!502 = !DILocation(line: 50, column: 30, scope: !384)
!503 = !DILocation(line: 50, column: 36, scope: !384)
!504 = !DILocation(line: 50, column: 40, scope: !384, atomGroup: 20, atomRank: 2)
!505 = !DILocation(line: 50, column: 5, scope: !384)
!506 = !DILocation(line: 50, column: 26, scope: !384, atomGroup: 20, atomRank: 1)
!507 = !DILocation(line: 51, column: 30, scope: !384)
!508 = !DILocation(line: 51, column: 36, scope: !384)
!509 = !DILocation(line: 51, column: 40, scope: !384, atomGroup: 21, atomRank: 2)
!510 = !DILocation(line: 51, column: 5, scope: !384)
!511 = !DILocation(line: 51, column: 26, scope: !384, atomGroup: 21, atomRank: 1)
!512 = !DILocation(line: 52, column: 30, scope: !384)
!513 = !DILocation(line: 52, column: 36, scope: !384)
!514 = !DILocation(line: 52, column: 40, scope: !384, atomGroup: 22, atomRank: 2)
!515 = !DILocation(line: 52, column: 5, scope: !384)
!516 = !DILocation(line: 52, column: 26, scope: !384, atomGroup: 22, atomRank: 1)
!517 = !DILocation(line: 53, column: 30, scope: !384)
!518 = !DILocation(line: 53, column: 36, scope: !384)
!519 = !DILocation(line: 53, column: 40, scope: !384, atomGroup: 23, atomRank: 2)
!520 = !DILocation(line: 53, column: 5, scope: !384)
!521 = !DILocation(line: 53, column: 26, scope: !384, atomGroup: 23, atomRank: 1)
!522 = !DILocation(line: 54, column: 30, scope: !384)
!523 = !DILocation(line: 54, column: 36, scope: !384)
!524 = !DILocation(line: 54, column: 40, scope: !384, atomGroup: 24, atomRank: 2)
!525 = !DILocation(line: 54, column: 5, scope: !384)
!526 = !DILocation(line: 54, column: 26, scope: !384, atomGroup: 24, atomRank: 1)
!527 = !DILocation(line: 55, column: 30, scope: !384)
!528 = !DILocation(line: 55, column: 36, scope: !384)
!529 = !DILocation(line: 55, column: 40, scope: !384, atomGroup: 25, atomRank: 2)
!530 = !DILocation(line: 55, column: 5, scope: !384)
!531 = !DILocation(line: 55, column: 26, scope: !384, atomGroup: 25, atomRank: 1)
!532 = !DILocation(line: 56, column: 30, scope: !384)
!533 = !DILocation(line: 56, column: 36, scope: !384)
!534 = !DILocation(line: 56, column: 40, scope: !384, atomGroup: 26, atomRank: 2)
!535 = !DILocation(line: 56, column: 5, scope: !384)
!536 = !DILocation(line: 56, column: 26, scope: !384, atomGroup: 26, atomRank: 1)
!537 = !DILocation(line: 57, column: 30, scope: !384)
!538 = !DILocation(line: 57, column: 36, scope: !384)
!539 = !DILocation(line: 57, column: 40, scope: !384, atomGroup: 27, atomRank: 2)
!540 = !DILocation(line: 57, column: 5, scope: !384)
!541 = !DILocation(line: 57, column: 26, scope: !384, atomGroup: 27, atomRank: 1)
!542 = !DILocation(line: 58, column: 30, scope: !384)
!543 = !DILocation(line: 58, column: 36, scope: !384)
!544 = !DILocation(line: 58, column: 40, scope: !384, atomGroup: 28, atomRank: 2)
!545 = !DILocation(line: 58, column: 5, scope: !384)
!546 = !DILocation(line: 58, column: 26, scope: !384, atomGroup: 28, atomRank: 1)
!547 = !DILocation(line: 59, column: 30, scope: !384)
!548 = !DILocation(line: 59, column: 36, scope: !384)
!549 = !DILocation(line: 59, column: 40, scope: !384, atomGroup: 29, atomRank: 2)
!550 = !DILocation(line: 59, column: 5, scope: !384)
!551 = !DILocation(line: 59, column: 26, scope: !384, atomGroup: 29, atomRank: 1)
!552 = !DILocation(line: 60, column: 30, scope: !384)
!553 = !DILocation(line: 60, column: 36, scope: !384)
!554 = !DILocation(line: 60, column: 40, scope: !384, atomGroup: 30, atomRank: 2)
!555 = !DILocation(line: 60, column: 5, scope: !384)
!556 = !DILocation(line: 60, column: 26, scope: !384, atomGroup: 30, atomRank: 1)
!557 = !DILocation(line: 61, column: 29, scope: !384)
!558 = !DILocation(line: 61, column: 35, scope: !384)
!559 = !DILocation(line: 61, column: 39, scope: !384, atomGroup: 31, atomRank: 2)
!560 = !DILocation(line: 61, column: 5, scope: !384)
!561 = !DILocation(line: 61, column: 25, scope: !384, atomGroup: 31, atomRank: 1)
!562 = !DILocation(line: 62, column: 29, scope: !384)
!563 = !DILocation(line: 62, column: 35, scope: !384)
!564 = !DILocation(line: 62, column: 39, scope: !384, atomGroup: 32, atomRank: 2)
!565 = !DILocation(line: 62, column: 5, scope: !384)
!566 = !DILocation(line: 62, column: 25, scope: !384, atomGroup: 32, atomRank: 1)
!567 = !DILocation(line: 63, column: 30, scope: !384)
!568 = !DILocation(line: 63, column: 36, scope: !384)
!569 = !DILocation(line: 63, column: 40, scope: !384, atomGroup: 33, atomRank: 2)
!570 = !DILocation(line: 63, column: 5, scope: !384)
!571 = !DILocation(line: 63, column: 26, scope: !384, atomGroup: 33, atomRank: 1)
!572 = !DILocation(line: 64, column: 30, scope: !384)
!573 = !DILocation(line: 64, column: 36, scope: !384)
!574 = !DILocation(line: 64, column: 40, scope: !384, atomGroup: 34, atomRank: 2)
!575 = !DILocation(line: 64, column: 5, scope: !384)
!576 = !DILocation(line: 64, column: 26, scope: !384, atomGroup: 34, atomRank: 1)
!577 = !DILocation(line: 65, column: 29, scope: !384)
!578 = !DILocation(line: 65, column: 35, scope: !384)
!579 = !DILocation(line: 65, column: 39, scope: !384, atomGroup: 35, atomRank: 2)
!580 = !DILocation(line: 65, column: 5, scope: !384)
!581 = !DILocation(line: 65, column: 25, scope: !384, atomGroup: 35, atomRank: 1)
!582 = !DILocation(line: 66, column: 29, scope: !384)
!583 = !DILocation(line: 66, column: 35, scope: !384)
!584 = !DILocation(line: 66, column: 39, scope: !384, atomGroup: 36, atomRank: 2)
!585 = !DILocation(line: 66, column: 5, scope: !384)
!586 = !DILocation(line: 66, column: 25, scope: !384, atomGroup: 36, atomRank: 1)
!587 = !DILocation(line: 67, column: 29, scope: !384)
!588 = !DILocation(line: 67, column: 35, scope: !384)
!589 = !DILocation(line: 67, column: 39, scope: !384, atomGroup: 37, atomRank: 2)
!590 = !DILocation(line: 67, column: 5, scope: !384)
!591 = !DILocation(line: 67, column: 25, scope: !384, atomGroup: 37, atomRank: 1)
!592 = !DILocation(line: 68, column: 30, scope: !384)
!593 = !DILocation(line: 68, column: 36, scope: !384)
!594 = !DILocation(line: 68, column: 40, scope: !384, atomGroup: 38, atomRank: 2)
!595 = !DILocation(line: 68, column: 5, scope: !384)
!596 = !DILocation(line: 68, column: 26, scope: !384, atomGroup: 38, atomRank: 1)
!597 = !DILocation(line: 69, column: 30, scope: !384)
!598 = !DILocation(line: 69, column: 36, scope: !384)
!599 = !DILocation(line: 69, column: 40, scope: !384, atomGroup: 39, atomRank: 2)
!600 = !DILocation(line: 69, column: 5, scope: !384)
!601 = !DILocation(line: 69, column: 26, scope: !384, atomGroup: 39, atomRank: 1)
!602 = !DILocation(line: 70, column: 29, scope: !384)
!603 = !DILocation(line: 70, column: 35, scope: !384)
!604 = !DILocation(line: 70, column: 39, scope: !384, atomGroup: 40, atomRank: 2)
!605 = !DILocation(line: 70, column: 5, scope: !384)
!606 = !DILocation(line: 70, column: 25, scope: !384, atomGroup: 40, atomRank: 1)
!607 = !DILocation(line: 71, column: 29, scope: !384)
!608 = !DILocation(line: 71, column: 35, scope: !384)
!609 = !DILocation(line: 71, column: 39, scope: !384, atomGroup: 41, atomRank: 2)
!610 = !DILocation(line: 71, column: 5, scope: !384)
!611 = !DILocation(line: 71, column: 25, scope: !384, atomGroup: 41, atomRank: 1)
!612 = !DILocation(line: 72, column: 29, scope: !384)
!613 = !DILocation(line: 72, column: 35, scope: !384)
!614 = !DILocation(line: 72, column: 39, scope: !384, atomGroup: 42, atomRank: 2)
!615 = !DILocation(line: 72, column: 5, scope: !384)
!616 = !DILocation(line: 72, column: 25, scope: !384, atomGroup: 42, atomRank: 1)
!617 = !DILocation(line: 73, column: 30, scope: !384)
!618 = !DILocation(line: 73, column: 36, scope: !384)
!619 = !DILocation(line: 73, column: 40, scope: !384, atomGroup: 43, atomRank: 2)
!620 = !DILocation(line: 73, column: 5, scope: !384)
!621 = !DILocation(line: 73, column: 26, scope: !384, atomGroup: 43, atomRank: 1)
!622 = !DILocation(line: 74, column: 30, scope: !384)
!623 = !DILocation(line: 74, column: 36, scope: !384)
!624 = !DILocation(line: 74, column: 40, scope: !384, atomGroup: 44, atomRank: 2)
!625 = !DILocation(line: 74, column: 5, scope: !384)
!626 = !DILocation(line: 74, column: 26, scope: !384, atomGroup: 44, atomRank: 1)
!627 = !DILocation(line: 75, column: 30, scope: !384)
!628 = !DILocation(line: 75, column: 36, scope: !384)
!629 = !DILocation(line: 75, column: 40, scope: !384, atomGroup: 45, atomRank: 2)
!630 = !DILocation(line: 75, column: 5, scope: !384)
!631 = !DILocation(line: 75, column: 26, scope: !384, atomGroup: 45, atomRank: 1)
!632 = !DILocation(line: 76, column: 30, scope: !384)
!633 = !DILocation(line: 76, column: 36, scope: !384)
!634 = !DILocation(line: 76, column: 40, scope: !384, atomGroup: 46, atomRank: 2)
!635 = !DILocation(line: 76, column: 5, scope: !384)
!636 = !DILocation(line: 76, column: 26, scope: !384, atomGroup: 46, atomRank: 1)
!637 = !DILocation(line: 77, column: 30, scope: !384)
!638 = !DILocation(line: 77, column: 36, scope: !384)
!639 = !DILocation(line: 77, column: 40, scope: !384, atomGroup: 47, atomRank: 2)
!640 = !DILocation(line: 77, column: 5, scope: !384)
!641 = !DILocation(line: 77, column: 26, scope: !384, atomGroup: 47, atomRank: 1)
!642 = !DILocation(line: 78, column: 5, scope: !384)
!643 = !DILocation(line: 78, column: 26, scope: !384, atomGroup: 48, atomRank: 1)
!644 = !DILocation(line: 79, column: 5, scope: !384)
!645 = !DILocation(line: 79, column: 26, scope: !384, atomGroup: 49, atomRank: 1)
!646 = !DILocation(line: 80, column: 5, scope: !384)
!647 = !DILocation(line: 80, column: 26, scope: !384, atomGroup: 50, atomRank: 1)
!648 = !DILocation(line: 81, column: 5, scope: !384)
!649 = !DILocation(line: 81, column: 26, scope: !384, atomGroup: 51, atomRank: 1)
!650 = !DILocation(line: 82, column: 19, scope: !384)
!651 = !DILocation(line: 82, column: 32, scope: !384)
!652 = !DILocation(line: 82, column: 18, scope: !384)
!653 = !DILocation(line: 82, column: 79, scope: !384)
!654 = !DILocation(line: 82, column: 88, scope: !384)
!655 = !DILocation(line: 82, column: 141, scope: !384)
!656 = !DILocation(line: 82, column: 84, scope: !384)
!657 = !DILocation(line: 82, column: 42, scope: !384)
!658 = !DILocation(line: 82, column: 162, scope: !384)
!659 = !DILocation(line: 82, column: 149, scope: !384)
!660 = !DILocation(line: 82, column: 5, scope: !384)
!661 = !DILocation(line: 83, column: 17, scope: !384)
!662 = !DILocation(line: 83, column: 30, scope: !384)
!663 = !DILocation(line: 83, column: 16, scope: !384)
!664 = !DILocation(line: 83, column: 5, scope: !384)
!665 = !DILocation(line: 84, column: 26, scope: !384)
!666 = !DILocation(line: 84, column: 38, scope: !384, atomGroup: 52, atomRank: 2)
!667 = !DILocation(line: 84, column: 5, scope: !384)
!668 = !DILocation(line: 84, column: 18, scope: !384)
!669 = !DILocation(line: 84, column: 24, scope: !384, atomGroup: 52, atomRank: 1)
!670 = !DILocation(line: 85, column: 62, scope: !384)
!671 = !DILocation(line: 85, column: 75, scope: !384)
!672 = !DILocation(line: 85, column: 84, scope: !384)
!673 = !DILocation(line: 85, column: 137, scope: !384)
!674 = !DILocation(line: 85, column: 80, scope: !384, atomGroup: 53, atomRank: 2)
!675 = !DILocation(line: 85, column: 9, scope: !384, atomGroup: 53, atomRank: 1)
!676 = distinct !DIAssignID()
!677 = !DILocation(line: 85, column: 171, scope: !384)
!678 = !DILocation(line: 85, column: 145, scope: !384)
!679 = !DILocation(line: 86, column: 42, scope: !384)
!680 = !DILocation(line: 86, column: 55, scope: !384)
!681 = !DILocation(line: 86, column: 64, scope: !384)
!682 = !DILocation(line: 86, column: 117, scope: !384)
!683 = !DILocation(line: 86, column: 60, scope: !384)
!684 = !DILocation(line: 86, column: 18, scope: !384)
!685 = !DILocation(line: 86, column: 125, scope: !384)
!686 = !DILocation(line: 86, column: 5, scope: !384)
!687 = !DILocation(line: 87, column: 5, scope: !384)
!688 = !DILocation(line: 88, column: 5, scope: !384)
!689 = !DILocation(line: 89, column: 49, scope: !384)
!690 = !DILocation(line: 89, column: 62, scope: !384)
!691 = !DILocation(line: 89, column: 71, scope: !384)
!692 = !DILocation(line: 89, column: 125, scope: !384)
!693 = !DILocation(line: 89, column: 67, scope: !384, atomGroup: 54, atomRank: 2)
!694 = !DILocation(line: 89, column: 18, scope: !384)
!695 = !DILocation(line: 89, column: 23, scope: !384, atomGroup: 54, atomRank: 1)
!696 = !DILocation(line: 90, column: 54, scope: !384)
!697 = !DILocation(line: 90, column: 67, scope: !384)
!698 = !DILocation(line: 90, column: 76, scope: !384)
!699 = !DILocation(line: 90, column: 130, scope: !384)
!700 = !DILocation(line: 90, column: 72, scope: !384, atomGroup: 55, atomRank: 2)
!701 = !DILocation(line: 90, column: 18, scope: !384)
!702 = !DILocation(line: 90, column: 28, scope: !384, atomGroup: 55, atomRank: 1)
!703 = !DILocation(line: 91, column: 53, scope: !384)
!704 = !DILocation(line: 91, column: 66, scope: !384)
!705 = !DILocation(line: 91, column: 75, scope: !384)
!706 = !DILocation(line: 91, column: 129, scope: !384)
!707 = !DILocation(line: 91, column: 71, scope: !384, atomGroup: 56, atomRank: 2)
!708 = !DILocation(line: 91, column: 18, scope: !384)
!709 = !DILocation(line: 91, column: 27, scope: !384, atomGroup: 56, atomRank: 1)
!710 = !DILocation(line: 93, column: 23, scope: !711)
!711 = distinct !DILexicalBlock(scope: !712, file: !79, line: 92, column: 29)
!712 = distinct !DILexicalBlock(scope: !384, file: !79, line: 92, column: 5)
!713 = !DILocation(line: 93, column: 36, scope: !711)
!714 = !DILocation(line: 93, column: 22, scope: !711)
!715 = !DILocation(line: 93, column: 57, scope: !711)
!716 = !DILocation(line: 93, column: 44, scope: !711)
!717 = !DILocation(line: 93, column: 9, scope: !711)
!718 = !DILocation(line: 97, column: 31, scope: !719)
!719 = distinct !DILexicalBlock(scope: !720, file: !79, line: 96, column: 16)
!720 = distinct !DILexicalBlock(scope: !711, file: !79, line: 94, column: 13)
!721 = !DILocation(line: 97, column: 44, scope: !719)
!722 = !DILocation(line: 97, column: 30, scope: !719)
!723 = !DILocation(line: 97, column: 13, scope: !719)
!724 = !DILocation(line: 95, column: 31, scope: !725)
!725 = distinct !DILexicalBlock(scope: !720, file: !79, line: 94, column: 21)
!726 = !DILocation(line: 95, column: 30, scope: !725)
!727 = !DILocation(line: 95, column: 13, scope: !725)
!728 = !DILocation(line: 100, column: 19, scope: !384)
!729 = !DILocation(line: 100, column: 54, scope: !384)
!730 = !DILocation(line: 100, column: 32, scope: !384)
!731 = !DILocation(line: 100, column: 18, scope: !384)
!732 = !DILocation(line: 100, column: 41, scope: !384)
!733 = !DILocation(line: 100, column: 5, scope: !384)
!734 = !DILocation(line: 101, column: 23, scope: !384)
!735 = !DILocation(line: 101, column: 36, scope: !384)
!736 = !DILocation(line: 101, column: 22, scope: !384)
!737 = !DILocation(line: 101, column: 5, scope: !384)
!738 = !DILocation(line: 102, column: 29, scope: !384)
!739 = !DILocation(line: 102, column: 42, scope: !384)
!740 = !DILocation(line: 102, column: 28, scope: !384)
!741 = !DILocation(line: 102, column: 5, scope: !384)
!742 = !DILocation(line: 103, column: 50, scope: !384)
!743 = !DILocation(line: 103, column: 63, scope: !384)
!744 = !DILocation(line: 103, column: 72, scope: !384)
!745 = !DILocation(line: 103, column: 126, scope: !384)
!746 = !DILocation(line: 103, column: 68, scope: !384, atomGroup: 63, atomRank: 2)
!747 = !DILocation(line: 103, column: 18, scope: !384)
!748 = !DILocation(line: 103, column: 24, scope: !384, atomGroup: 63, atomRank: 1)
!749 = !DILocation(line: 104, column: 5, scope: !384)
!750 = !DILocation(line: 104, column: 18, scope: !384)
!751 = !DILocation(line: 104, column: 28, scope: !384, atomGroup: 64, atomRank: 1)
!752 = !DILocation(line: 105, column: 5, scope: !384)
!753 = !DILocation(line: 105, column: 18, scope: !384)
!754 = !DILocation(line: 105, column: 23, scope: !384, atomGroup: 65, atomRank: 1)
!755 = !DILocation(line: 106, column: 5, scope: !384)
!756 = !DILocation(line: 106, column: 18, scope: !384)
!757 = !DILocation(line: 106, column: 24, scope: !384, atomGroup: 66, atomRank: 1)
!758 = !DILocation(line: 107, column: 5, scope: !384)
!759 = !DILocation(line: 107, column: 18, scope: !384)
!760 = !DILocation(line: 107, column: 27, scope: !384, atomGroup: 67, atomRank: 1)
!761 = !DILocation(line: 108, column: 5, scope: !384)
!762 = !DILocation(line: 108, column: 18, scope: !384)
!763 = !DILocation(line: 108, column: 27, scope: !384, atomGroup: 68, atomRank: 1)
!764 = !DILocation(line: 109, column: 5, scope: !384)
!765 = !DILocation(line: 109, column: 18, scope: !384)
!766 = !DILocation(line: 109, column: 23, scope: !384, atomGroup: 69, atomRank: 1)
!767 = !DILocation(line: 110, column: 5, scope: !384)
!768 = !DILocation(line: 110, column: 18, scope: !384)
!769 = !DILocation(line: 110, column: 26, scope: !384, atomGroup: 70, atomRank: 1)
!770 = !DILocation(line: 111, column: 45, scope: !384)
!771 = !DILocation(line: 111, column: 58, scope: !384)
!772 = !DILocation(line: 111, column: 44, scope: !384)
!773 = !DILocation(line: 111, column: 79, scope: !384)
!774 = !DILocation(line: 111, column: 65, scope: !384)
!775 = !DILocation(line: 111, column: 28, scope: !384, atomGroup: 71, atomRank: 2)
!776 = !DILocation(line: 111, column: 5, scope: !384)
!777 = !DILocation(line: 111, column: 18, scope: !384)
!778 = !DILocation(line: 111, column: 26, scope: !384, atomGroup: 71, atomRank: 1)
!779 = !DILocation(line: 112, column: 24, scope: !384)
!780 = !DILocation(line: 112, column: 37, scope: !384)
!781 = !DILocation(line: 112, column: 58, scope: !384)
!782 = !DILocation(line: 112, column: 44, scope: !384)
!783 = !DILocation(line: 112, column: 5, scope: !384)
!784 = !DILocation(line: 114, column: 35, scope: !392)
!785 = !DILocation(line: 114, column: 48, scope: !392, atomGroup: 73, atomRank: 2)
!786 = !DILocation(line: 0, scope: !392)
!787 = !DILocation(line: 114, column: 98, scope: !392)
!788 = !DILocation(line: 114, column: 78, scope: !392, atomGroup: 74, atomRank: 2)
!789 = !DILocation(line: 114, column: 173, scope: !392)
!790 = !DILocation(line: 114, column: 185, scope: !392)
!791 = !DILocation(line: 114, column: 185, scope: !392, atomGroup: 75, atomRank: 2)
!792 = !DILocation(line: 114, column: 194, scope: !392, atomGroup: 72, atomRank: 2)
!793 = !DILocation(line: 113, column: 5, scope: !384)
!794 = !DILocation(line: 113, column: 18, scope: !384)
!795 = !DILocation(line: 113, column: 28, scope: !384, atomGroup: 72, atomRank: 1)
!796 = !DILocation(line: 115, column: 9, scope: !797)
!797 = distinct !DILexicalBlock(scope: !384, file: !79, line: 115, column: 9)
!798 = !DILocation(line: 115, column: 36, scope: !797)
!799 = !DILocation(line: 115, column: 42, scope: !797, atomGroup: 76, atomRank: 2)
!800 = !DILocation(line: 115, column: 48, scope: !797, atomGroup: 76, atomRank: 1)
!801 = !DILocation(line: 115, column: 53, scope: !797)
!802 = !DILocation(line: 115, column: 64, scope: !797)
!803 = !DILocation(line: 115, column: 72, scope: !797)
!804 = !DILocation(line: 115, column: 72, scope: !797, atomGroup: 77, atomRank: 2)
!805 = !DILocation(line: 115, column: 48, scope: !797, atomGroup: 77, atomRank: 1)
!806 = !DILocation(line: 116, column: 28, scope: !807, atomGroup: 78, atomRank: 2)
!807 = distinct !DILexicalBlock(scope: !797, file: !79, line: 115, column: 78)
!808 = !DILocation(line: 116, column: 28, scope: !807, atomGroup: 78, atomRank: 1)
!809 = !DILocation(line: 117, column: 9, scope: !807)
!810 = !DILocation(line: 117, column: 22, scope: !807)
!811 = !DILocation(line: 117, column: 30, scope: !807, atomGroup: 79, atomRank: 1)
!812 = !DILocation(line: 118, column: 22, scope: !807)
!813 = !DILocation(line: 118, column: 9, scope: !807)
!814 = !DILocation(line: 120, column: 5, scope: !384)
!815 = !DILocation(line: 119, column: 5, scope: !807)
!816 = !DILocation(line: 120, column: 18, scope: !384)
!817 = !DILocation(line: 120, column: 28, scope: !384, atomGroup: 80, atomRank: 1)
!818 = !DILocation(line: 121, column: 1, scope: !384)
!819 = !DILocation(line: 121, column: 1, scope: !384, atomGroup: 81, atomRank: 1)
!820 = !DISubprogram(name: "Heap_Alloc", scope: !39, file: !39, line: 90, type: !821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!821 = !DISubroutineType(types: !822)
!822 = !{!823, !44, !32, !44, !44}
!823 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!824 = !DISubprogram(name: "memset", scope: !39, file: !39, line: 88, type: !825, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!825 = !DISubroutineType(types: !826)
!826 = !{!823, !823, !44, !32}
!827 = !DISubprogram(name: "Sprite_Unpack", scope: !39, file: !39, line: 92, type: !828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!828 = !DISubroutineType(types: !829)
!829 = !{!823, !823, !823, !830}
!830 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!831 = !DISubprogram(name: "Res_RelocateOffsets", scope: !39, file: !39, line: 94, type: !832, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!832 = !DISubroutineType(types: !833)
!833 = !{null, !823, !823, !823}
!834 = !DISubprogram(name: "Flash_Create", scope: !39, file: !39, line: 99, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!835 = !DISubroutineType(types: !836)
!836 = !{null, !837, !823, !823}
!837 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !298, size: 64)
!838 = !DISubprogram(name: "Flash_Play", scope: !39, file: !39, line: 103, type: !839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!839 = !DISubroutineType(types: !840)
!840 = !{null, !837, !44}
!841 = !DISubprogram(name: "Rand_Libc", scope: !51, file: !51, line: 31, type: !842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!842 = !DISubroutineType(types: !843)
!843 = !{!44}
!844 = !DISubprogram(name: "IconWin_Init", scope: !39, file: !39, line: 121, type: !845, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!845 = !DISubroutineType(types: !846)
!846 = !{null, !823, !823}
!847 = !DISubprogram(name: "IconWin_Open", scope: !39, file: !39, line: 122, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!848 = !DISubprogram(name: "IconWin_SetIcon", scope: !51, file: !51, line: 39, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!849 = !DISubprogram(name: "TextBox_Init", scope: !51, file: !51, line: 32, type: !850, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!850 = !DISubroutineType(types: !851)
!851 = !{null, !852, !823, !32}
!852 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 64)
!853 = !DISubprogram(name: "TextBox_SetUnk50", scope: !51, file: !51, line: 33, type: !854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DISubroutineType(types: !855)
!855 = !{null, !852, !44}
!856 = !DISubprogram(name: "TextBox_SetLineOffsets", scope: !51, file: !51, line: 34, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = !DISubroutineType(types: !858)
!858 = !{null, !852, !44, !44, !44, !44, !44}
!859 = !DISubprogram(name: "UbScore_Fill", scope: !51, file: !51, line: 132, type: !860, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!860 = !DISubroutineType(types: !861)
!861 = !{!44, !44, !862, !830}
!862 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 64)
!863 = !DISubprogram(name: "UbScore_CalcPoints", scope: !51, file: !51, line: 133, type: !864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!864 = !DISubroutineType(types: !865)
!865 = !{null, !823, !862}
!866 = !DISubprogram(name: "UbScore_CalcRank", scope: !51, file: !51, line: 134, type: !867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!867 = !DISubroutineType(types: !868)
!868 = !{!44, !44, !862}
!869 = !DISubprogram(name: "UbScore_SaveBestB", scope: !51, file: !51, line: 140, type: !870, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!870 = !DISubroutineType(types: !871)
!871 = !{!44, !44, !44, !862}
!872 = !DISubprogram(name: "Save_AddItem", scope: !51, file: !51, line: 41, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!873 = !DISubprogram(name: "UbScore_GetRewardItem", scope: !51, file: !51, line: 141, type: !874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!874 = !DISubroutineType(types: !875)
!875 = !{!44, !44}
!876 = distinct !DISubprogram(name: "SurvResult_Term", scope: !79, file: !79, line: 124, type: !213, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !877, keyInstructions: true)
!877 = !{!878}
!878 = !DILocalVariable(name: "i", scope: !876, file: !79, line: 125, type: !44)
!879 = !DILocation(line: 127, column: 5, scope: !876)
!880 = !DILocation(line: 0, scope: !876)
!881 = !DILocation(line: 129, column: 24, scope: !882)
!882 = distinct !DILexicalBlock(scope: !883, file: !79, line: 128, column: 29)
!883 = distinct !DILexicalBlock(scope: !876, file: !79, line: 128, column: 5)
!884 = !DILocation(line: 129, column: 37, scope: !882)
!885 = !DILocation(line: 129, column: 23, scope: !882)
!886 = !DILocation(line: 129, column: 9, scope: !882)
!887 = !DILocation(line: 131, column: 9, scope: !888)
!888 = distinct !DILexicalBlock(scope: !876, file: !79, line: 131, column: 9)
!889 = !DILocation(line: 131, column: 22, scope: !888)
!890 = !DILocation(line: 131, column: 26, scope: !888, atomGroup: 6, atomRank: 2)
!891 = !DILocation(line: 131, column: 26, scope: !888, atomGroup: 6, atomRank: 1)
!892 = !DILocation(line: 132, column: 19, scope: !893)
!893 = distinct !DILexicalBlock(scope: !888, file: !79, line: 131, column: 32)
!894 = !DILocation(line: 132, column: 9, scope: !893)
!895 = !DILocation(line: 133, column: 9, scope: !893)
!896 = !DILocation(line: 133, column: 22, scope: !893)
!897 = !DILocation(line: 133, column: 26, scope: !893, atomGroup: 7, atomRank: 1)
!898 = !DILocation(line: 135, column: 9, scope: !899)
!899 = distinct !DILexicalBlock(scope: !876, file: !79, line: 135, column: 9)
!900 = !DILocation(line: 134, column: 5, scope: !893)
!901 = !DILocation(line: 135, column: 21, scope: !899, atomGroup: 8, atomRank: 2)
!902 = !DILocation(line: 135, column: 21, scope: !899, atomGroup: 8, atomRank: 1)
!903 = !DILocation(line: 136, column: 19, scope: !904)
!904 = distinct !DILexicalBlock(scope: !899, file: !79, line: 135, column: 27)
!905 = !DILocation(line: 136, column: 9, scope: !904)
!906 = !DILocation(line: 137, column: 21, scope: !904, atomGroup: 9, atomRank: 1)
!907 = !DILocation(line: 138, column: 5, scope: !904)
!908 = !DILocation(line: 139, column: 1, scope: !876, atomGroup: 10, atomRank: 1)
!909 = !DISubprogram(name: "IconWin_Term", scope: !39, file: !39, line: 125, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!910 = !DISubprogram(name: "Flash_Destroy", scope: !39, file: !39, line: 100, type: !911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!911 = !DISubroutineType(types: !912)
!912 = !{null, !837}
!913 = !DISubprogram(name: "Heap_Free", scope: !39, file: !39, line: 91, type: !914, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!914 = !DISubroutineType(types: !915)
!915 = !{null, !823}
!916 = distinct !DISubprogram(name: "SurvResult_Draw", scope: !79, file: !79, line: 142, type: !213, scopeLine: 142, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !917, keyInstructions: true)
!917 = !{!918, !924, !933, !937, !939, !940}
!918 = !DILocalVariable(name: "ref", scope: !916, file: !79, line: 143, type: !919)
!919 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !39, line: 35, baseType: !920)
!920 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !39, line: 32, size: 64, elements: !921)
!921 = !{!922, !923}
!922 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !920, file: !39, line: 33, baseType: !44, size: 32)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !920, file: !39, line: 34, baseType: !44, size: 32, offset: 32)
!924 = !DILocalVariable(name: "uv", scope: !916, file: !79, line: 144, type: !925)
!925 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !39, line: 44, baseType: !926)
!926 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !39, line: 38, size: 160, elements: !927)
!927 = !{!928, !929, !930, !931, !932}
!928 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !926, file: !39, line: 39, baseType: !44, size: 32)
!929 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !926, file: !39, line: 40, baseType: !44, size: 32, offset: 32)
!930 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !926, file: !39, line: 41, baseType: !44, size: 32, offset: 64)
!931 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !926, file: !39, line: 42, baseType: !44, size: 32, offset: 96)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !926, file: !39, line: 43, baseType: !44, size: 32, offset: 128)
!933 = !DILocalVariable(name: "name", scope: !916, file: !79, line: 145, type: !934)
!934 = !DICompositeType(tag: DW_TAG_array_type, baseType: !81, size: 512, elements: !935)
!935 = !{!936}
!936 = !DISubrange(count: 64)
!937 = !DILocalVariable(name: "flash", scope: !916, file: !79, line: 146, type: !938)
!938 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !298, size: 32)
!939 = !DILocalVariable(name: "i", scope: !916, file: !79, line: 147, type: !44)
!940 = !DILocalVariable(name: "item", scope: !941, file: !79, line: 272, type: !44)
!941 = distinct !DILexicalBlock(scope: !942, file: !79, line: 271, column: 31)
!942 = distinct !DILexicalBlock(scope: !916, file: !79, line: 271, column: 9)
!943 = distinct !DIAssignID()
!944 = !DILocation(line: 0, scope: !916)
!945 = distinct !DIAssignID()
!946 = distinct !DIAssignID()
!947 = !DILocation(line: 143, column: 5, scope: !916)
!948 = !DILocation(line: 144, column: 5, scope: !916)
!949 = !DILocation(line: 145, column: 5, scope: !916)
!950 = !DILocation(line: 149, column: 24, scope: !916)
!951 = !DILocation(line: 149, column: 37, scope: !916)
!952 = !DILocation(line: 149, column: 5, scope: !916)
!953 = !DILocation(line: 150, column: 14, scope: !916)
!954 = !DILocation(line: 150, column: 27, scope: !916)
!955 = !DILocation(line: 151, column: 21, scope: !916)
!956 = !DILocation(line: 151, column: 5, scope: !916)
!957 = !DILocation(line: 152, column: 35, scope: !916)
!958 = !DILocation(line: 152, column: 48, scope: !916)
!959 = !DILocation(line: 152, column: 34, scope: !916)
!960 = !DILocation(line: 152, column: 5, scope: !916)
!961 = !DILocation(line: 153, column: 5, scope: !916)
!962 = !DILocation(line: 154, column: 34, scope: !916)
!963 = !DILocation(line: 154, column: 47, scope: !916)
!964 = !DILocation(line: 154, column: 33, scope: !916)
!965 = !DILocation(line: 154, column: 5, scope: !916)
!966 = !DILocation(line: 155, column: 9, scope: !967)
!967 = distinct !DILexicalBlock(scope: !916, file: !79, line: 155, column: 9)
!968 = !DILocation(line: 155, column: 22, scope: !967)
!969 = !DILocation(line: 155, column: 30, scope: !967, atomGroup: 2, atomRank: 2)
!970 = !DILocation(line: 0, scope: !967)
!971 = !DILocation(line: 162, column: 11, scope: !916, atomGroup: 3, atomRank: 1)
!972 = distinct !DIAssignID()
!973 = !DILocation(line: 163, column: 8, scope: !916)
!974 = !DILocation(line: 163, column: 11, scope: !916, atomGroup: 4, atomRank: 1)
!975 = distinct !DIAssignID()
!976 = !DILocation(line: 164, column: 8, scope: !916)
!977 = !DILocation(line: 164, column: 11, scope: !916, atomGroup: 5, atomRank: 1)
!978 = distinct !DIAssignID()
!979 = !DILocation(line: 165, column: 8, scope: !916)
!980 = !DILocation(line: 165, column: 11, scope: !916, atomGroup: 6, atomRank: 1)
!981 = distinct !DIAssignID()
!982 = !DILocation(line: 166, column: 5, scope: !916)
!983 = !DILocation(line: 167, column: 5, scope: !916)
!984 = !DILocation(line: 168, column: 5, scope: !916)
!985 = !DILocation(line: 169, column: 5, scope: !916)
!986 = !DILocation(line: 170, column: 11, scope: !916, atomGroup: 7, atomRank: 1)
!987 = distinct !DIAssignID()
!988 = !DILocation(line: 171, column: 11, scope: !916, atomGroup: 8, atomRank: 1)
!989 = distinct !DIAssignID()
!990 = !DILocation(line: 172, column: 11, scope: !916, atomGroup: 9, atomRank: 1)
!991 = distinct !DIAssignID()
!992 = !DILocation(line: 173, column: 11, scope: !916, atomGroup: 10, atomRank: 1)
!993 = distinct !DIAssignID()
!994 = !DILocation(line: 174, column: 5, scope: !916)
!995 = !DILocation(line: 175, column: 5, scope: !916)
!996 = !DILocation(line: 176, column: 9, scope: !997)
!997 = distinct !DILexicalBlock(scope: !916, file: !79, line: 176, column: 9)
!998 = !DILocation(line: 176, column: 22, scope: !997)
!999 = !DILocation(line: 176, column: 27, scope: !997, atomGroup: 11, atomRank: 2)
!1000 = !DILocation(line: 176, column: 27, scope: !997, atomGroup: 11, atomRank: 1)
!1001 = !DILocation(line: 0, scope: !997)
!1002 = !DILocation(line: 181, column: 11, scope: !916, atomGroup: 12, atomRank: 1)
!1003 = distinct !DIAssignID()
!1004 = !DILocation(line: 182, column: 11, scope: !916, atomGroup: 13, atomRank: 1)
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 183, column: 11, scope: !916, atomGroup: 14, atomRank: 1)
!1007 = distinct !DIAssignID()
!1008 = !DILocation(line: 184, column: 11, scope: !916, atomGroup: 15, atomRank: 1)
!1009 = distinct !DIAssignID()
!1010 = !DILocation(line: 185, column: 5, scope: !916)
!1011 = !DILocation(line: 186, column: 5, scope: !916)
!1012 = !DILocation(line: 187, column: 9, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !916, file: !79, line: 187, column: 9)
!1014 = !DILocation(line: 187, column: 28, scope: !1013)
!1015 = !DILocation(line: 187, column: 39, scope: !1013, atomGroup: 16, atomRank: 2)
!1016 = !DILocation(line: 187, column: 44, scope: !1013, atomGroup: 16, atomRank: 1)
!1017 = !DILocation(line: 187, column: 60, scope: !1013)
!1018 = !DILocation(line: 187, column: 80, scope: !1013)
!1019 = !DILocation(line: 187, column: 65, scope: !1013, atomGroup: 17, atomRank: 2)
!1020 = !DILocation(line: 187, column: 44, scope: !1013, atomGroup: 17, atomRank: 1)
!1021 = !DILocation(line: 0, scope: !1013)
!1022 = !DILocation(line: 192, column: 21, scope: !1023)
!1023 = distinct !DILexicalBlock(scope: !916, file: !79, line: 192, column: 5)
!1024 = !DILocation(line: 192, column: 40, scope: !1023)
!1025 = !DILocation(line: 192, column: 19, scope: !1023, atomGroup: 138, atomRank: 1)
!1026 = !DILocation(line: 192, column: 5, scope: !916, atomGroup: 139, atomRank: 1)
!1027 = !DILocation(line: 193, column: 47, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !1023, file: !79, line: 192, column: 56)
!1029 = !DILocation(line: 193, column: 9, scope: !1028)
!1030 = !DILocation(line: 194, column: 65, scope: !1028)
!1031 = !DILocation(line: 194, column: 84, scope: !1028)
!1032 = !DILocation(line: 194, column: 92, scope: !1028)
!1033 = !DILocation(line: 194, column: 9, scope: !1028)
!1034 = !DILocation(line: 195, column: 60, scope: !1028)
!1035 = !DILocation(line: 195, column: 87, scope: !1028)
!1036 = !DILocation(line: 195, column: 94, scope: !1028)
!1037 = !DILocation(line: 195, column: 9, scope: !1028)
!1038 = !DILocation(line: 192, column: 19, scope: !1023, atomGroup: 19, atomRank: 1)
!1039 = !DILocation(line: 192, column: 5, scope: !916, atomGroup: 20, atomRank: 1)
!1040 = distinct !{!1040, !1041, !1042}
!1041 = !DILocation(line: 192, column: 5, scope: !916)
!1042 = !DILocation(line: 196, column: 5, scope: !916)
!1043 = !DILocation(line: 197, column: 5, scope: !916)
!1044 = !DILocation(line: 198, column: 47, scope: !1045)
!1045 = distinct !DILexicalBlock(scope: !1046, file: !79, line: 197, column: 29)
!1046 = distinct !DILexicalBlock(scope: !916, file: !79, line: 197, column: 5)
!1047 = !DILocation(line: 198, column: 9, scope: !1045)
!1048 = !DILocation(line: 199, column: 9, scope: !1045)
!1049 = !DILocation(line: 200, column: 13, scope: !1050)
!1050 = distinct !DILexicalBlock(scope: !1045, file: !79, line: 200, column: 13)
!1051 = !DILocation(line: 200, column: 26, scope: !1050)
!1052 = !DILocation(line: 200, column: 31, scope: !1050)
!1053 = !DILocation(line: 200, column: 35, scope: !1050)
!1054 = !DILocation(line: 200, column: 39, scope: !1050)
!1055 = !DILocation(line: 200, column: 65, scope: !1050)
!1056 = !DILocation(line: 200, column: 43, scope: !1050, atomGroup: 26, atomRank: 2)
!1057 = !DILocation(line: 200, column: 43, scope: !1050, atomGroup: 26, atomRank: 1)
!1058 = !DILocation(line: 201, column: 13, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !1050, file: !79, line: 200, column: 77)
!1060 = !DILocation(line: 202, column: 9, scope: !1059)
!1061 = !DILocation(line: 203, column: 13, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !1050, file: !79, line: 202, column: 16)
!1063 = !DILocation(line: 204, column: 13, scope: !1062)
!1064 = !DILocation(line: 206, column: 32, scope: !1062)
!1065 = !DILocation(line: 206, column: 51, scope: !1062)
!1066 = !DILocation(line: 206, column: 76, scope: !1062)
!1067 = !DILocation(line: 206, column: 57, scope: !1062)
!1068 = !DILocation(line: 206, column: 86, scope: !1062)
!1069 = !DILocation(line: 206, column: 92, scope: !1062)
!1070 = !DILocation(line: 207, column: 46, scope: !1062)
!1071 = !DILocation(line: 207, column: 33, scope: !1062)
!1072 = !DILocation(line: 207, column: 32, scope: !1062)
!1073 = !DILocation(line: 205, column: 13, scope: !1062)
!1074 = !DILocation(line: 208, column: 13, scope: !1062)
!1075 = !DILocation(line: 210, column: 27, scope: !1062)
!1076 = !DILocation(line: 210, column: 71, scope: !1062)
!1077 = !DILocation(line: 210, column: 52, scope: !1062)
!1078 = !DILocation(line: 210, column: 81, scope: !1062)
!1079 = !DILocation(line: 210, column: 88, scope: !1062)
!1080 = !DILocation(line: 209, column: 13, scope: !1062)
!1081 = !DILocation(line: 197, column: 19, scope: !1046, atomGroup: 24, atomRank: 1)
!1082 = !DILocation(line: 197, column: 5, scope: !916, atomGroup: 25, atomRank: 1)
!1083 = distinct !{!1083, !1043, !1084}
!1084 = !DILocation(line: 212, column: 5, scope: !916)
!1085 = !DILocation(line: 214, column: 15, scope: !1086, atomGroup: 32, atomRank: 1)
!1086 = distinct !DILexicalBlock(scope: !1087, file: !79, line: 213, column: 29)
!1087 = distinct !DILexicalBlock(scope: !916, file: !79, line: 213, column: 5)
!1088 = distinct !DIAssignID()
!1089 = !DILocation(line: 215, column: 15, scope: !1086, atomGroup: 33, atomRank: 1)
!1090 = distinct !DIAssignID()
!1091 = !DILocation(line: 216, column: 15, scope: !1086, atomGroup: 34, atomRank: 1)
!1092 = distinct !DIAssignID()
!1093 = !DILocation(line: 217, column: 15, scope: !1086, atomGroup: 35, atomRank: 1)
!1094 = distinct !DIAssignID()
!1095 = !DILocation(line: 218, column: 9, scope: !1086)
!1096 = !DILocation(line: 219, column: 9, scope: !1086)
!1097 = !DILocation(line: 220, column: 9, scope: !1086)
!1098 = !DILocation(line: 221, column: 9, scope: !1086)
!1099 = !DILocation(line: 222, column: 9, scope: !1086)
!1100 = !DILocation(line: 214, column: 15, scope: !1086, atomGroup: 145, atomRank: 1)
!1101 = !DILocation(line: 215, column: 15, scope: !1086, atomGroup: 146, atomRank: 1)
!1102 = !DILocation(line: 216, column: 15, scope: !1086, atomGroup: 147, atomRank: 1)
!1103 = !DILocation(line: 217, column: 15, scope: !1086, atomGroup: 148, atomRank: 1)
!1104 = !DILocation(line: 214, column: 15, scope: !1086, atomGroup: 151, atomRank: 1)
!1105 = !DILocation(line: 215, column: 15, scope: !1086, atomGroup: 152, atomRank: 1)
!1106 = !DILocation(line: 216, column: 15, scope: !1086, atomGroup: 153, atomRank: 1)
!1107 = !DILocation(line: 217, column: 15, scope: !1086, atomGroup: 154, atomRank: 1)
!1108 = !DILocation(line: 224, column: 47, scope: !916)
!1109 = !DILocation(line: 224, column: 66, scope: !916)
!1110 = !DILocation(line: 224, column: 5, scope: !916)
!1111 = !DILocation(line: 225, column: 47, scope: !916)
!1112 = !DILocation(line: 225, column: 66, scope: !916)
!1113 = !DILocation(line: 225, column: 5, scope: !916)
!1114 = !DILocation(line: 226, column: 47, scope: !916)
!1115 = !DILocation(line: 226, column: 66, scope: !916)
!1116 = !DILocation(line: 226, column: 5, scope: !916)
!1117 = !DILocation(line: 227, column: 11, scope: !916, atomGroup: 38, atomRank: 1)
!1118 = distinct !DIAssignID()
!1119 = !DILocation(line: 228, column: 11, scope: !916, atomGroup: 39, atomRank: 1)
!1120 = distinct !DIAssignID()
!1121 = !DILocation(line: 229, column: 11, scope: !916, atomGroup: 40, atomRank: 1)
!1122 = distinct !DIAssignID()
!1123 = !DILocation(line: 230, column: 11, scope: !916, atomGroup: 41, atomRank: 1)
!1124 = distinct !DIAssignID()
!1125 = !DILocation(line: 231, column: 5, scope: !916)
!1126 = !DILocation(line: 232, column: 5, scope: !916)
!1127 = !DILocation(line: 233, column: 11, scope: !916, atomGroup: 42, atomRank: 1)
!1128 = distinct !DIAssignID()
!1129 = !DILocation(line: 234, column: 11, scope: !916, atomGroup: 43, atomRank: 1)
!1130 = distinct !DIAssignID()
!1131 = !DILocation(line: 235, column: 11, scope: !916, atomGroup: 44, atomRank: 1)
!1132 = distinct !DIAssignID()
!1133 = !DILocation(line: 236, column: 11, scope: !916, atomGroup: 45, atomRank: 1)
!1134 = distinct !DIAssignID()
!1135 = !DILocation(line: 237, column: 5, scope: !916)
!1136 = !DILocation(line: 238, column: 5, scope: !916)
!1137 = !DILocation(line: 239, column: 49, scope: !916)
!1138 = !DILocation(line: 239, column: 68, scope: !916)
!1139 = !DILocation(line: 239, column: 5, scope: !916)
!1140 = !DILocation(line: 240, column: 11, scope: !916, atomGroup: 46, atomRank: 1)
!1141 = distinct !DIAssignID()
!1142 = !DILocation(line: 241, column: 11, scope: !916, atomGroup: 47, atomRank: 1)
!1143 = distinct !DIAssignID()
!1144 = !DILocation(line: 242, column: 11, scope: !916, atomGroup: 48, atomRank: 1)
!1145 = distinct !DIAssignID()
!1146 = !DILocation(line: 243, column: 11, scope: !916, atomGroup: 49, atomRank: 1)
!1147 = distinct !DIAssignID()
!1148 = !DILocation(line: 244, column: 5, scope: !916)
!1149 = !DILocation(line: 245, column: 5, scope: !916)
!1150 = !DILocation(line: 246, column: 49, scope: !916)
!1151 = !DILocation(line: 246, column: 60, scope: !916)
!1152 = !DILocation(line: 246, column: 5, scope: !916)
!1153 = !DILocation(line: 247, column: 11, scope: !916, atomGroup: 50, atomRank: 1)
!1154 = distinct !DIAssignID()
!1155 = !DILocation(line: 248, column: 11, scope: !916, atomGroup: 51, atomRank: 1)
!1156 = distinct !DIAssignID()
!1157 = !DILocation(line: 249, column: 11, scope: !916, atomGroup: 52, atomRank: 1)
!1158 = distinct !DIAssignID()
!1159 = !DILocation(line: 250, column: 11, scope: !916, atomGroup: 53, atomRank: 1)
!1160 = distinct !DIAssignID()
!1161 = !DILocation(line: 251, column: 5, scope: !916)
!1162 = !DILocation(line: 252, column: 5, scope: !916)
!1163 = !DILocation(line: 253, column: 48, scope: !916)
!1164 = !DILocation(line: 253, column: 61, scope: !916)
!1165 = !DILocation(line: 253, column: 67, scope: !916)
!1166 = !DILocation(line: 253, column: 73, scope: !916)
!1167 = !DILocation(line: 253, column: 5, scope: !916)
!1168 = !DILocation(line: 254, column: 13, scope: !916)
!1169 = !DILocation(line: 254, column: 32, scope: !916)
!1170 = !DILocation(line: 254, column: 37, scope: !916, atomGroup: 54, atomRank: 2)
!1171 = !DILocation(line: 254, column: 11, scope: !916, atomGroup: 54, atomRank: 1)
!1172 = distinct !DIAssignID()
!1173 = !DILocation(line: 255, column: 11, scope: !916, atomGroup: 55, atomRank: 1)
!1174 = distinct !DIAssignID()
!1175 = !DILocation(line: 256, column: 19, scope: !916, atomGroup: 56, atomRank: 2)
!1176 = !DILocation(line: 256, column: 11, scope: !916, atomGroup: 56, atomRank: 1)
!1177 = distinct !DIAssignID()
!1178 = !DILocation(line: 257, column: 11, scope: !916, atomGroup: 57, atomRank: 1)
!1179 = distinct !DIAssignID()
!1180 = !DILocation(line: 258, column: 5, scope: !916)
!1181 = !DILocation(line: 259, column: 5, scope: !916)
!1182 = !DILocation(line: 260, column: 5, scope: !916)
!1183 = !DILocation(line: 261, column: 9, scope: !1184)
!1184 = distinct !DILexicalBlock(scope: !916, file: !79, line: 261, column: 9)
!1185 = !DILocation(line: 261, column: 22, scope: !1184)
!1186 = !DILocation(line: 261, column: 9, scope: !1184, atomGroup: 58, atomRank: 2)
!1187 = !DILocation(line: 261, column: 9, scope: !1184, atomGroup: 58, atomRank: 1)
!1188 = !DILocation(line: 262, column: 15, scope: !1189, atomGroup: 59, atomRank: 1)
!1189 = distinct !DILexicalBlock(scope: !1184, file: !79, line: 261, column: 33)
!1190 = distinct !DIAssignID()
!1191 = !DILocation(line: 263, column: 15, scope: !1189, atomGroup: 60, atomRank: 1)
!1192 = distinct !DIAssignID()
!1193 = !DILocation(line: 264, column: 15, scope: !1189, atomGroup: 61, atomRank: 1)
!1194 = distinct !DIAssignID()
!1195 = !DILocation(line: 265, column: 15, scope: !1189, atomGroup: 62, atomRank: 1)
!1196 = distinct !DIAssignID()
!1197 = !DILocation(line: 266, column: 9, scope: !1189)
!1198 = !DILocation(line: 268, column: 5, scope: !1189)
!1199 = !DILocation(line: 0, scope: !1184)
!1200 = !DILocation(line: 271, column: 9, scope: !942)
!1201 = !DILocation(line: 271, column: 22, scope: !942)
!1202 = !DILocation(line: 271, column: 9, scope: !942, atomGroup: 63, atomRank: 2)
!1203 = !DILocation(line: 271, column: 9, scope: !942, atomGroup: 63, atomRank: 1)
!1204 = !DILocation(line: 272, column: 20, scope: !941, atomGroup: 64, atomRank: 2)
!1205 = !DILocation(line: 0, scope: !941)
!1206 = !DILocation(line: 274, column: 9, scope: !941)
!1207 = !DILocation(line: 275, column: 54, scope: !941)
!1208 = !DILocation(line: 275, column: 67, scope: !941)
!1209 = !DILocation(line: 275, column: 53, scope: !941)
!1210 = !DILocation(line: 275, column: 9, scope: !941)
!1211 = !DILocation(line: 278, column: 21, scope: !1212)
!1212 = distinct !DILexicalBlock(scope: !1213, file: !79, line: 277, column: 29)
!1213 = distinct !DILexicalBlock(scope: !916, file: !79, line: 277, column: 5)
!1214 = !DILocation(line: 276, column: 5, scope: !941)
!1215 = !DILocation(line: 278, column: 34, scope: !1212)
!1216 = !DILocation(line: 278, column: 20, scope: !1212)
!1217 = !DILocation(line: 278, column: 9, scope: !1212)
!1218 = !DILocation(line: 280, column: 5, scope: !916)
!1219 = !DILocation(line: 281, column: 1, scope: !916)
!1220 = !DILocation(line: 281, column: 1, scope: !916, atomGroup: 70, atomRank: 1)
!1221 = !DISubprogram(name: "Sprite_DrawPicture", scope: !39, file: !39, line: 93, type: !1222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1222 = !DISubroutineType(types: !1223)
!1223 = !{null, !823, !44, !44, !44}
!1224 = !DISubprogram(name: "Flash_FindLabel", scope: !39, file: !39, line: 105, type: !1225, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1225 = !DISubroutineType(types: !1226)
!1226 = !{null, !837, !265, !265, !1227}
!1227 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !919, size: 64)
!1228 = !DISubprogram(name: "FlashAnim_Blink", scope: !39, file: !39, line: 110, type: !1229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1229 = !DISubroutineType(types: !1230)
!1230 = !{null, !837, !1227, !830, !44}
!1231 = !DISubprogram(name: "FlashAnim_Talk", scope: !39, file: !39, line: 111, type: !1229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1232 = !DISubprogram(name: "TextBox_AttachLine", scope: !51, file: !51, line: 35, type: !1233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1233 = !DISubroutineType(types: !1234)
!1234 = !{null, !837, !1227, !44, !44, !44, !852}
!1235 = !DISubprogram(name: "Flash_ClipSetUv", scope: !39, file: !39, line: 108, type: !1236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1236 = !DISubroutineType(types: !1237)
!1237 = !{null, !837, !1227, !1238}
!1238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !925, size: 64)
!1239 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !39, file: !39, line: 107, type: !1240, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1240 = !DISubroutineType(types: !1241)
!1241 = !{null, !837, !1227, !44, !44}
!1242 = !DISubprogram(name: "sprintf", scope: !39, file: !39, line: 87, type: !1243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1243 = !DISubroutineType(types: !1244)
!1244 = !{!44, !265, !1245, null}
!1245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1246, size: 64)
!1246 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !81)
!1247 = !DISubprogram(name: "Num_DrawChild", scope: !51, file: !51, line: 37, type: !1248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1248 = !DISubroutineType(types: !1249)
!1249 = !{null, !837, !265, !265, !44, !44, !44, !44, !44, !44, !44}
!1250 = !DISubprogram(name: "Num_Draw", scope: !51, file: !51, line: 36, type: !1251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1251 = !DISubroutineType(types: !1252)
!1252 = !{null, !837, !265, !44, !44, !44, !44, !44, !44}
!1253 = !DISubprogram(name: "Flash_Draw", scope: !39, file: !39, line: 102, type: !911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1254 = !DISubprogram(name: "IconWin_Draw", scope: !39, file: !39, line: 124, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1255 = distinct !DISubprogram(name: "SurvResult_Update", scope: !79, file: !79, line: 284, type: !213, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1256, keyInstructions: true)
!1256 = !{!1257, !1258, !1259}
!1257 = !DILocalVariable(name: "ref", scope: !1255, file: !79, line: 285, type: !919)
!1258 = !DILocalVariable(name: "flash", scope: !1255, file: !79, line: 286, type: !938)
!1259 = !DILocalVariable(name: "i", scope: !1255, file: !79, line: 287, type: !44)
!1260 = distinct !DIAssignID()
!1261 = !DILocation(line: 0, scope: !1255)
!1262 = !DILocation(line: 285, column: 5, scope: !1255)
!1263 = !DILocation(line: 286, column: 38, scope: !1255)
!1264 = !DILocation(line: 286, column: 51, scope: !1255)
!1265 = !DILocation(line: 289, column: 9, scope: !1266)
!1266 = distinct !DILexicalBlock(scope: !1255, file: !79, line: 289, column: 9)
!1267 = !DILocation(line: 289, column: 20, scope: !1266)
!1268 = !DILocation(line: 289, column: 26, scope: !1266)
!1269 = !DILocation(line: 289, column: 26, scope: !1266, atomGroup: 2, atomRank: 2)
!1270 = !DILocation(line: 289, column: 26, scope: !1266, atomGroup: 2, atomRank: 1)
!1271 = !DILocation(line: 292, column: 22, scope: !1272)
!1272 = distinct !DILexicalBlock(scope: !1255, file: !79, line: 292, column: 9)
!1273 = !DILocation(line: 292, column: 28, scope: !1272, atomGroup: 4, atomRank: 2)
!1274 = !DILocation(line: 292, column: 28, scope: !1272, atomGroup: 4, atomRank: 1)
!1275 = !DILocation(line: 293, column: 27, scope: !1276, atomGroup: 5, atomRank: 2)
!1276 = distinct !DILexicalBlock(scope: !1272, file: !79, line: 292, column: 33)
!1277 = !DILocation(line: 293, column: 27, scope: !1276, atomGroup: 5, atomRank: 1)
!1278 = !DILocation(line: 296, column: 24, scope: !1279)
!1279 = distinct !DILexicalBlock(scope: !1280, file: !79, line: 295, column: 29)
!1280 = distinct !DILexicalBlock(scope: !1255, file: !79, line: 295, column: 5)
!1281 = !DILocation(line: 294, column: 5, scope: !1276)
!1282 = !DILocation(line: 296, column: 37, scope: !1279)
!1283 = !DILocation(line: 296, column: 23, scope: !1279)
!1284 = !DILocation(line: 296, column: 9, scope: !1279)
!1285 = !DILocation(line: 298, column: 9, scope: !1286)
!1286 = distinct !DILexicalBlock(scope: !1255, file: !79, line: 298, column: 9)
!1287 = !DILocation(line: 298, column: 31, scope: !1286)
!1288 = !DILocation(line: 298, column: 36, scope: !1286)
!1289 = !DILocation(line: 298, column: 36, scope: !1286, atomGroup: 11, atomRank: 2)
!1290 = !DILocation(line: 298, column: 36, scope: !1286, atomGroup: 11, atomRank: 1)
!1291 = !DILocation(line: 299, column: 26, scope: !1292)
!1292 = distinct !DILexicalBlock(scope: !1293, file: !79, line: 299, column: 13)
!1293 = distinct !DILexicalBlock(scope: !1286, file: !79, line: 298, column: 41)
!1294 = !DILocation(line: 299, column: 32, scope: !1292, atomGroup: 12, atomRank: 2)
!1295 = !DILocation(line: 299, column: 32, scope: !1292, atomGroup: 12, atomRank: 1)
!1296 = !DILocation(line: 300, column: 26, scope: !1297)
!1297 = distinct !DILexicalBlock(scope: !1292, file: !79, line: 299, column: 38)
!1298 = !DILocation(line: 300, column: 34, scope: !1297, atomGroup: 13, atomRank: 1)
!1299 = !DILocation(line: 303, column: 9, scope: !1300)
!1300 = distinct !DILexicalBlock(scope: !1255, file: !79, line: 303, column: 9)
!1301 = !DILocation(line: 303, column: 31, scope: !1300)
!1302 = !DILocation(line: 301, column: 9, scope: !1297)
!1303 = !DILocation(line: 303, column: 36, scope: !1300)
!1304 = !DILocation(line: 303, column: 36, scope: !1300, atomGroup: 14, atomRank: 2)
!1305 = !DILocation(line: 303, column: 36, scope: !1300, atomGroup: 14, atomRank: 1)
!1306 = !DILocation(line: 304, column: 26, scope: !1307)
!1307 = distinct !DILexicalBlock(scope: !1308, file: !79, line: 304, column: 13)
!1308 = distinct !DILexicalBlock(scope: !1300, file: !79, line: 303, column: 41)
!1309 = !DILocation(line: 304, column: 32, scope: !1307, atomGroup: 15, atomRank: 2)
!1310 = !DILocation(line: 304, column: 32, scope: !1307, atomGroup: 15, atomRank: 1)
!1311 = !DILocation(line: 305, column: 26, scope: !1312)
!1312 = distinct !DILexicalBlock(scope: !1307, file: !79, line: 304, column: 38)
!1313 = !DILocation(line: 305, column: 35, scope: !1312, atomGroup: 16, atomRank: 1)
!1314 = !DILocation(line: 307, column: 26, scope: !1308)
!1315 = !DILocation(line: 306, column: 9, scope: !1312)
!1316 = !DILocation(line: 307, column: 39, scope: !1308)
!1317 = !DILocation(line: 307, column: 25, scope: !1308)
!1318 = !DILocation(line: 307, column: 59, scope: !1308)
!1319 = !DILocation(line: 307, column: 9, scope: !1308)
!1320 = !DILocation(line: 309, column: 9, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1255, file: !79, line: 309, column: 9)
!1322 = !DILocation(line: 309, column: 31, scope: !1321)
!1323 = !DILocation(line: 308, column: 5, scope: !1308)
!1324 = !DILocation(line: 309, column: 36, scope: !1321)
!1325 = !DILocation(line: 309, column: 36, scope: !1321, atomGroup: 17, atomRank: 2)
!1326 = !DILocation(line: 309, column: 36, scope: !1321, atomGroup: 17, atomRank: 1)
!1327 = !DILocation(line: 310, column: 30, scope: !1328)
!1328 = distinct !DILexicalBlock(scope: !1321, file: !79, line: 309, column: 41)
!1329 = !DILocation(line: 310, column: 30, scope: !1328, atomGroup: 18, atomRank: 2)
!1330 = !DILocation(line: 310, column: 9, scope: !1328, atomGroup: 18, atomRank: 1)
!1331 = !DILocation(line: 312, column: 30, scope: !1332)
!1332 = distinct !DILexicalBlock(scope: !1333, file: !79, line: 312, column: 17)
!1333 = distinct !DILexicalBlock(scope: !1328, file: !79, line: 310, column: 37)
!1334 = !DILocation(line: 312, column: 38, scope: !1332, atomGroup: 19, atomRank: 2)
!1335 = !DILocation(line: 0, scope: !1332)
!1336 = !DILocation(line: 312, column: 38, scope: !1332, atomGroup: 19, atomRank: 1)
!1337 = !DILocation(line: 313, column: 17, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1332, file: !79, line: 312, column: 44)
!1339 = !DILocation(line: 314, column: 17, scope: !1338)
!1340 = !DILocation(line: 315, column: 17, scope: !1338)
!1341 = !DILocation(line: 315, column: 30, scope: !1338)
!1342 = !DILocation(line: 315, column: 35, scope: !1338, atomGroup: 20, atomRank: 1)
!1343 = !DILocation(line: 316, column: 13, scope: !1338)
!1344 = !DILocation(line: 317, column: 17, scope: !1345)
!1345 = distinct !DILexicalBlock(scope: !1332, file: !79, line: 316, column: 20)
!1346 = !DILocation(line: 318, column: 17, scope: !1345)
!1347 = !DILocation(line: 319, column: 17, scope: !1345)
!1348 = !DILocation(line: 319, column: 30, scope: !1345)
!1349 = !DILocation(line: 319, column: 35, scope: !1345, atomGroup: 21, atomRank: 1)
!1350 = !DILocation(line: 323, column: 29, scope: !1333)
!1351 = !DILocation(line: 323, column: 13, scope: !1333)
!1352 = !DILocation(line: 324, column: 13, scope: !1333, atomGroup: 23, atomRank: 1)
!1353 = !DILocation(line: 326, column: 29, scope: !1333)
!1354 = !DILocation(line: 326, column: 13, scope: !1333)
!1355 = !DILocation(line: 327, column: 13, scope: !1333, atomGroup: 24, atomRank: 1)
!1356 = !DILocation(line: 330, column: 9, scope: !1357)
!1357 = distinct !DILexicalBlock(scope: !1255, file: !79, line: 330, column: 9)
!1358 = !DILocation(line: 330, column: 22, scope: !1357)
!1359 = !DILocation(line: 330, column: 9, scope: !1357, atomGroup: 25, atomRank: 2)
!1360 = !DILocation(line: 330, column: 31, scope: !1357, atomGroup: 25, atomRank: 1)
!1361 = !DILocation(line: 330, column: 47, scope: !1357)
!1362 = !DILocation(line: 330, column: 53, scope: !1357, atomGroup: 26, atomRank: 2)
!1363 = !DILocation(line: 330, column: 31, scope: !1357, atomGroup: 26, atomRank: 1)
!1364 = !DILocation(line: 331, column: 26, scope: !1365)
!1365 = distinct !DILexicalBlock(scope: !1366, file: !79, line: 331, column: 13)
!1366 = distinct !DILexicalBlock(scope: !1357, file: !79, line: 330, column: 59)
!1367 = !DILocation(line: 331, column: 46, scope: !1365)
!1368 = !DILocation(line: 331, column: 31, scope: !1365, atomGroup: 27, atomRank: 2)
!1369 = !DILocation(line: 0, scope: !1365)
!1370 = !DILocation(line: 331, column: 31, scope: !1365, atomGroup: 27, atomRank: 1)
!1371 = !DILocation(line: 0, scope: !1372)
!1372 = distinct !DILexicalBlock(scope: !1373, file: !79, line: 332, column: 17)
!1373 = distinct !DILexicalBlock(scope: !1365, file: !79, line: 331, column: 53)
!1374 = !DILocation(line: 337, column: 13, scope: !1373)
!1375 = !DILocation(line: 337, column: 26, scope: !1373)
!1376 = !DILocation(line: 337, column: 30, scope: !1373)
!1377 = !DILocation(line: 337, column: 30, scope: !1373, atomGroup: 29, atomRank: 2)
!1378 = !DILocation(line: 337, column: 30, scope: !1373, atomGroup: 29, atomRank: 1)
!1379 = !DILocation(line: 338, column: 9, scope: !1373)
!1380 = !DILocation(line: 0, scope: !1381)
!1381 = distinct !DILexicalBlock(scope: !1382, file: !79, line: 339, column: 17)
!1382 = distinct !DILexicalBlock(scope: !1365, file: !79, line: 338, column: 16)
!1383 = !DILocation(line: 344, column: 13, scope: !1382)
!1384 = !DILocation(line: 345, column: 17, scope: !1385)
!1385 = distinct !DILexicalBlock(scope: !1382, file: !79, line: 345, column: 17)
!1386 = !DILocation(line: 345, column: 36, scope: !1385)
!1387 = !DILocation(line: 345, column: 41, scope: !1385, atomGroup: 31, atomRank: 2)
!1388 = !DILocation(line: 345, column: 41, scope: !1385, atomGroup: 31, atomRank: 1)
!1389 = !DILocation(line: 346, column: 30, scope: !1390)
!1390 = distinct !DILexicalBlock(scope: !1385, file: !79, line: 345, column: 47)
!1391 = !DILocation(line: 346, column: 35, scope: !1390, atomGroup: 32, atomRank: 1)
!1392 = !DILocation(line: 347, column: 13, scope: !1390)
!1393 = !DILocation(line: 347, column: 24, scope: !1394)
!1394 = distinct !DILexicalBlock(scope: !1385, file: !79, line: 347, column: 24)
!1395 = !DILocation(line: 347, column: 24, scope: !1394, atomGroup: 33, atomRank: 2)
!1396 = !DILocation(line: 0, scope: !1394)
!1397 = !DILocation(line: 347, column: 24, scope: !1394, atomGroup: 33, atomRank: 1)
!1398 = !DILocation(line: 348, column: 35, scope: !1399, atomGroup: 34, atomRank: 1)
!1399 = distinct !DILexicalBlock(scope: !1394, file: !79, line: 347, column: 39)
!1400 = !DILocation(line: 349, column: 13, scope: !1399)
!1401 = !DILocation(line: 350, column: 35, scope: !1402, atomGroup: 35, atomRank: 1)
!1402 = distinct !DILexicalBlock(scope: !1394, file: !79, line: 349, column: 20)
!1403 = !DILocation(line: 353, column: 9, scope: !1366)
!1404 = !DILocation(line: 353, column: 22, scope: !1366)
!1405 = !DILocation(line: 353, column: 31, scope: !1366, atomGroup: 36, atomRank: 1)
!1406 = !DILocation(line: 354, column: 5, scope: !1366)
!1407 = !DILocation(line: 355, column: 1, scope: !1255)
!1408 = !DILocation(line: 355, column: 1, scope: !1255, atomGroup: 37, atomRank: 1)
!1409 = !DISubprogram(name: "Flash_Advance", scope: !39, file: !39, line: 101, type: !911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1410 = !DISubprogram(name: "UbScore_SetPage", scope: !51, file: !51, line: 138, type: !1411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1411 = !DISubroutineType(types: !1412)
!1412 = !{null, !862, !44}
!1413 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !39, file: !39, line: 106, type: !1414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1414 = !DISubroutineType(types: !1415)
!1415 = !{null, !837, !1227, !265}
!1416 = !DISubprogram(name: "Flash_GotoLabel", scope: !39, file: !39, line: 104, type: !1417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1417 = !DISubroutineType(types: !1418)
!1418 = !{null, !837, !265, !44}
!1419 = !DISubprogram(name: "Snd_PlaySe", scope: !51, file: !51, line: 8, type: !1420, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1420 = !DISubroutineType(types: !1421)
!1421 = !{!44, !32, !44}
!1422 = !DISubprogram(name: "Rand_Range", scope: !39, file: !39, line: 98, type: !1423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1423 = !DISubroutineType(types: !1424)
!1424 = !{!32, !32}
!1425 = distinct !DISubprogram(name: "SurvResult_UpdateVoice", scope: !79, file: !79, line: 358, type: !213, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1426 = !DILocation(line: 359, column: 9, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1425, file: !79, line: 359, column: 9)
!1428 = !DILocation(line: 359, column: 20, scope: !1427)
!1429 = !DILocation(line: 359, column: 26, scope: !1427)
!1430 = !DILocation(line: 359, column: 26, scope: !1427, atomGroup: 1, atomRank: 2)
!1431 = !DILocation(line: 359, column: 26, scope: !1427, atomGroup: 1, atomRank: 1)
!1432 = !DILocation(line: 362, column: 9, scope: !1433)
!1433 = distinct !DILexicalBlock(scope: !1425, file: !79, line: 362, column: 9)
!1434 = !DILocation(line: 362, column: 22, scope: !1433)
!1435 = !DILocation(line: 362, column: 32, scope: !1433, atomGroup: 3, atomRank: 2)
!1436 = !DILocation(line: 362, column: 32, scope: !1433, atomGroup: 3, atomRank: 1)
!1437 = !DILocation(line: 363, column: 26, scope: !1438)
!1438 = distinct !DILexicalBlock(scope: !1439, file: !79, line: 363, column: 13)
!1439 = distinct !DILexicalBlock(scope: !1433, file: !79, line: 362, column: 38)
!1440 = !DILocation(line: 363, column: 31, scope: !1438, atomGroup: 4, atomRank: 2)
!1441 = !DILocation(line: 363, column: 31, scope: !1438, atomGroup: 4, atomRank: 1)
!1442 = !DILocation(line: 366, column: 26, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1439, file: !79, line: 366, column: 13)
!1444 = !DILocation(line: 366, column: 36, scope: !1443, atomGroup: 6, atomRank: 2)
!1445 = !DILocation(line: 366, column: 42, scope: !1443, atomGroup: 6, atomRank: 1)
!1446 = !DILocation(line: 366, column: 45, scope: !1443)
!1447 = !DILocation(line: 366, column: 62, scope: !1443, atomGroup: 7, atomRank: 2)
!1448 = !DILocation(line: 377, column: 13, scope: !1425)
!1449 = !DILocation(line: 366, column: 67, scope: !1443, atomGroup: 7, atomRank: 1)
!1450 = !DILocation(line: 367, column: 26, scope: !1443)
!1451 = !DILocation(line: 367, column: 47, scope: !1443)
!1452 = !DILocation(line: 367, column: 31, scope: !1443, atomGroup: 8, atomRank: 2)
!1453 = !DILocation(line: 366, column: 67, scope: !1443, atomGroup: 8, atomRank: 1)
!1454 = !DILocation(line: 368, column: 25, scope: !1455)
!1455 = distinct !DILexicalBlock(scope: !1456, file: !79, line: 368, column: 17)
!1456 = distinct !DILexicalBlock(scope: !1443, file: !79, line: 367, column: 57)
!1457 = !DILocation(line: 368, column: 37, scope: !1455)
!1458 = !DILocation(line: 368, column: 37, scope: !1455, atomGroup: 9, atomRank: 2)
!1459 = !DILocation(line: 368, column: 37, scope: !1455, atomGroup: 9, atomRank: 1)
!1460 = !DILocation(line: 369, column: 17, scope: !1461)
!1461 = distinct !DILexicalBlock(scope: !1455, file: !79, line: 368, column: 51)
!1462 = !DILocation(line: 370, column: 17, scope: !1461)
!1463 = !DILocation(line: 370, column: 30, scope: !1461)
!1464 = !DILocation(line: 370, column: 40, scope: !1461, atomGroup: 10, atomRank: 1)
!1465 = !DILocation(line: 371, column: 13, scope: !1461)
!1466 = !DILocation(line: 375, column: 32, scope: !1467, atomGroup: 12, atomRank: 1)
!1467 = distinct !DILexicalBlock(scope: !1433, file: !79, line: 374, column: 12)
!1468 = !DILocation(line: 377, column: 26, scope: !1425)
!1469 = !DILocation(line: 377, column: 26, scope: !1425, atomGroup: 13, atomRank: 2)
!1470 = !DILocation(line: 377, column: 5, scope: !1425, atomGroup: 13, atomRank: 1)
!1471 = !DILocation(line: 379, column: 22, scope: !1472)
!1472 = distinct !DILexicalBlock(scope: !1425, file: !79, line: 377, column: 32)
!1473 = !DILocation(line: 379, column: 32, scope: !1472, atomGroup: 14, atomRank: 1)
!1474 = !DILocation(line: 380, column: 9, scope: !1472)
!1475 = !DILocation(line: 380, column: 22, scope: !1472)
!1476 = !DILocation(line: 380, column: 26, scope: !1472)
!1477 = !DILocation(line: 380, column: 26, scope: !1472, atomGroup: 15, atomRank: 2)
!1478 = !DILocation(line: 380, column: 26, scope: !1472, atomGroup: 15, atomRank: 1)
!1479 = !DILocation(line: 381, column: 9, scope: !1472, atomGroup: 16, atomRank: 1)
!1480 = !DILocation(line: 383, column: 27, scope: !1472, atomGroup: 17, atomRank: 1)
!1481 = !DILocation(line: 384, column: 9, scope: !1472)
!1482 = !DILocation(line: 384, column: 22, scope: !1472)
!1483 = !DILocation(line: 384, column: 32, scope: !1472, atomGroup: 18, atomRank: 1)
!1484 = !DILocation(line: 385, column: 9, scope: !1472, atomGroup: 19, atomRank: 1)
!1485 = !DILocation(line: 387, column: 22, scope: !1472)
!1486 = !DILocation(line: 387, column: 32, scope: !1472, atomGroup: 20, atomRank: 1)
!1487 = !DILocation(line: 388, column: 9, scope: !1472)
!1488 = !DILocation(line: 388, column: 22, scope: !1472)
!1489 = !DILocation(line: 388, column: 26, scope: !1472)
!1490 = !DILocation(line: 388, column: 26, scope: !1472, atomGroup: 21, atomRank: 2)
!1491 = !DILocation(line: 388, column: 26, scope: !1472, atomGroup: 21, atomRank: 1)
!1492 = !DILocation(line: 389, column: 9, scope: !1472, atomGroup: 22, atomRank: 1)
!1493 = !DILocation(line: 391, column: 27, scope: !1472, atomGroup: 23, atomRank: 1)
!1494 = !DILocation(line: 392, column: 9, scope: !1472)
!1495 = !DILocation(line: 392, column: 22, scope: !1472)
!1496 = !DILocation(line: 392, column: 32, scope: !1472, atomGroup: 24, atomRank: 1)
!1497 = !DILocation(line: 393, column: 9, scope: !1472, atomGroup: 25, atomRank: 1)
!1498 = !DILocation(line: 395, column: 22, scope: !1472)
!1499 = !DILocation(line: 395, column: 32, scope: !1472, atomGroup: 26, atomRank: 1)
!1500 = !DILocation(line: 396, column: 9, scope: !1472, atomGroup: 27, atomRank: 1)
!1501 = !DILocation(line: 398, column: 22, scope: !1472)
!1502 = !DILocation(line: 398, column: 32, scope: !1472, atomGroup: 28, atomRank: 1)
!1503 = !DILocation(line: 399, column: 9, scope: !1472, atomGroup: 29, atomRank: 1)
!1504 = !DILocation(line: 401, column: 22, scope: !1472)
!1505 = !DILocation(line: 401, column: 32, scope: !1472, atomGroup: 30, atomRank: 1)
!1506 = !DILocation(line: 402, column: 9, scope: !1472, atomGroup: 31, atomRank: 1)
!1507 = !DILocation(line: 404, column: 22, scope: !1472)
!1508 = !DILocation(line: 404, column: 32, scope: !1472, atomGroup: 32, atomRank: 1)
!1509 = !DILocation(line: 405, column: 9, scope: !1472, atomGroup: 33, atomRank: 1)
!1510 = !DILocation(line: 407, column: 22, scope: !1472)
!1511 = !DILocation(line: 407, column: 32, scope: !1472, atomGroup: 34, atomRank: 1)
!1512 = !DILocation(line: 408, column: 9, scope: !1472, atomGroup: 35, atomRank: 1)
!1513 = !DILocation(line: 410, column: 9, scope: !1514)
!1514 = distinct !DILexicalBlock(scope: !1425, file: !79, line: 410, column: 9)
!1515 = !DILocation(line: 410, column: 22, scope: !1514)
!1516 = !DILocation(line: 410, column: 27, scope: !1514, atomGroup: 36, atomRank: 2)
!1517 = !DILocation(line: 410, column: 27, scope: !1514, atomGroup: 36, atomRank: 1)
!1518 = !DILocation(line: 411, column: 27, scope: !1519, atomGroup: 37, atomRank: 1)
!1519 = distinct !DILexicalBlock(scope: !1514, file: !79, line: 410, column: 34)
!1520 = !DILocation(line: 413, column: 9, scope: !1521)
!1521 = distinct !DILexicalBlock(scope: !1425, file: !79, line: 413, column: 9)
!1522 = !DILocation(line: 412, column: 5, scope: !1519)
!1523 = !DILocation(line: 413, column: 22, scope: !1521)
!1524 = !DILocation(line: 413, column: 32, scope: !1521, atomGroup: 38, atomRank: 2)
!1525 = !DILocation(line: 413, column: 32, scope: !1521, atomGroup: 38, atomRank: 1)
!1526 = !DILocation(line: 416, column: 41, scope: !1425)
!1527 = !DILocation(line: 416, column: 28, scope: !1425)
!1528 = !DILocation(line: 416, column: 5, scope: !1425)
!1529 = !DILocation(line: 417, column: 29, scope: !1425)
!1530 = !DILocation(line: 417, column: 42, scope: !1425)
!1531 = !DILocation(line: 417, column: 42, scope: !1425, atomGroup: 40, atomRank: 2)
!1532 = !DILocation(line: 417, column: 18, scope: !1425)
!1533 = !DILocation(line: 417, column: 27, scope: !1425, atomGroup: 40, atomRank: 1)
!1534 = !DILocation(line: 418, column: 1, scope: !1425)
!1535 = !DILocation(line: 418, column: 1, scope: !1425, atomGroup: 41, atomRank: 1)
!1536 = !DISubprogram(name: "Voice_GetStat", scope: !39, file: !39, line: 126, type: !874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1537 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !39, file: !39, line: 127, type: !1538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1538 = !DISubroutineType(types: !1539)
!1539 = !{null, !823, !44, !44}
!1540 = distinct !DISubprogram(name: "SurvResult_Input", scope: !79, file: !79, line: 424, type: !1541, scopeLine: 424, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1543, keyInstructions: true)
!1541 = !DISubroutineType(types: !1542)
!1542 = !{null, !830}
!1543 = !{!1544, !1545, !1546, !1547, !1548, !1552, !1553, !1556, !1559}
!1544 = !DILocalVariable(name: "result", arg: 1, scope: !1540, file: !79, line: 424, type: !830)
!1545 = !DILocalVariable(name: "up", scope: !1540, file: !79, line: 425, type: !44)
!1546 = !DILocalVariable(name: "down", scope: !1540, file: !79, line: 426, type: !44)
!1547 = !DILocalVariable(name: "confirm", scope: !1540, file: !79, line: 427, type: !44)
!1548 = !DILocalVariable(name: "isBonus", scope: !1549, file: !79, line: 453, type: !44)
!1549 = distinct !DILexicalBlock(scope: !1550, file: !79, line: 452, column: 36)
!1550 = distinct !DILexicalBlock(scope: !1551, file: !79, line: 452, column: 13)
!1551 = distinct !DILexicalBlock(scope: !1540, file: !79, line: 450, column: 33)
!1552 = !DILocalVariable(name: "idx", scope: !1549, file: !79, line: 454, type: !44)
!1553 = !DILocalVariable(name: "i", scope: !1554, file: !79, line: 466, type: !44)
!1554 = distinct !DILexicalBlock(scope: !1555, file: !79, line: 465, column: 22)
!1555 = distinct !DILexicalBlock(scope: !1551, file: !79, line: 465, column: 13)
!1556 = !DILocalVariable(name: "idx", scope: !1557, file: !79, line: 469, type: !44)
!1557 = distinct !DILexicalBlock(scope: !1558, file: !79, line: 468, column: 96)
!1558 = distinct !DILexicalBlock(scope: !1554, file: !79, line: 468, column: 13)
!1559 = !DILocalVariable(name: "isBonus", scope: !1557, file: !79, line: 470, type: !44)
!1560 = !DILocation(line: 0, scope: !1540)
!1561 = !DILocation(line: 425, column: 22, scope: !1540)
!1562 = !DILocation(line: 425, column: 33, scope: !1540, atomGroup: 1, atomRank: 2)
!1563 = !DILocation(line: 426, column: 35, scope: !1540, atomGroup: 2, atomRank: 2)
!1564 = !DILocation(line: 427, column: 27, scope: !1540)
!1565 = !DILocation(line: 427, column: 39, scope: !1540, atomGroup: 3, atomRank: 2)
!1566 = !DILocation(line: 429, column: 9, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !1540, file: !79, line: 429, column: 9)
!1568 = !DILocation(line: 429, column: 22, scope: !1567)
!1569 = !DILocation(line: 429, column: 28, scope: !1567, atomGroup: 4, atomRank: 2)
!1570 = !DILocation(line: 429, column: 33, scope: !1567, atomGroup: 4, atomRank: 1)
!1571 = !DILocation(line: 429, column: 49, scope: !1567)
!1572 = !DILocation(line: 429, column: 36, scope: !1567, atomGroup: 5, atomRank: 2)
!1573 = !DILocation(line: 429, column: 33, scope: !1567, atomGroup: 5, atomRank: 1)
!1574 = !DILocation(line: 430, column: 26, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1576, file: !79, line: 430, column: 13)
!1576 = distinct !DILexicalBlock(scope: !1567, file: !79, line: 429, column: 58)
!1577 = !DILocation(line: 430, column: 34, scope: !1575, atomGroup: 6, atomRank: 2)
!1578 = !DILocation(line: 430, column: 34, scope: !1575, atomGroup: 6, atomRank: 1)
!1579 = !DILocation(line: 431, column: 26, scope: !1580)
!1580 = distinct !DILexicalBlock(scope: !1575, file: !79, line: 430, column: 40)
!1581 = !DILocation(line: 431, column: 32, scope: !1580)
!1582 = !DILocation(line: 431, column: 32, scope: !1580, atomGroup: 7, atomRank: 2)
!1583 = !DILocation(line: 431, column: 32, scope: !1580, atomGroup: 7, atomRank: 1)
!1584 = !DILocation(line: 432, column: 13, scope: !1580)
!1585 = !DILocation(line: 432, column: 26, scope: !1580)
!1586 = !DILocation(line: 432, column: 32, scope: !1580)
!1587 = !DILocation(line: 432, column: 32, scope: !1580, atomGroup: 8, atomRank: 2)
!1588 = !DILocation(line: 432, column: 32, scope: !1580, atomGroup: 8, atomRank: 1)
!1589 = !DILocation(line: 433, column: 13, scope: !1580)
!1590 = !DILocation(line: 433, column: 26, scope: !1580)
!1591 = !DILocation(line: 433, column: 32, scope: !1580, atomGroup: 9, atomRank: 1)
!1592 = !DILocation(line: 435, column: 9, scope: !1580)
!1593 = !DILocation(line: 436, column: 43, scope: !1594)
!1594 = distinct !DILexicalBlock(scope: !1575, file: !79, line: 435, column: 16)
!1595 = !DILocation(line: 436, column: 29, scope: !1594)
!1596 = !DILocation(line: 436, column: 13, scope: !1594)
!1597 = !DILocation(line: 0, scope: !1575)
!1598 = !DILocation(line: 439, column: 9, scope: !1576)
!1599 = !DILocation(line: 439, column: 22, scope: !1576)
!1600 = !DILocation(line: 439, column: 30, scope: !1576, atomGroup: 12, atomRank: 1)
!1601 = !DILocation(line: 441, column: 11, scope: !1602)
!1602 = distinct !DILexicalBlock(scope: !1540, file: !79, line: 441, column: 9)
!1603 = !DILocation(line: 440, column: 5, scope: !1576)
!1604 = !DILocation(line: 441, column: 33, scope: !1602)
!1605 = !DILocation(line: 441, column: 39, scope: !1602)
!1606 = !DILocation(line: 441, column: 39, scope: !1602, atomGroup: 13, atomRank: 2)
!1607 = !DILocation(line: 441, column: 9, scope: !1602, atomGroup: 13, atomRank: 1)
!1608 = !DILocation(line: 444, column: 9, scope: !1609)
!1609 = distinct !DILexicalBlock(scope: !1540, file: !79, line: 444, column: 9)
!1610 = !DILocation(line: 444, column: 20, scope: !1609)
!1611 = !DILocation(line: 444, column: 26, scope: !1609)
!1612 = !DILocation(line: 444, column: 26, scope: !1609, atomGroup: 15, atomRank: 2)
!1613 = !DILocation(line: 444, column: 26, scope: !1609, atomGroup: 15, atomRank: 1)
!1614 = !DILocation(line: 447, column: 24, scope: !1615)
!1615 = distinct !DILexicalBlock(scope: !1540, file: !79, line: 447, column: 9)
!1616 = !DILocation(line: 447, column: 30, scope: !1615)
!1617 = !DILocation(line: 447, column: 30, scope: !1615, atomGroup: 17, atomRank: 2)
!1618 = !DILocation(line: 447, column: 9, scope: !1615, atomGroup: 17, atomRank: 1)
!1619 = !DILocation(line: 448, column: 28, scope: !1620, atomGroup: 18, atomRank: 2)
!1620 = distinct !DILexicalBlock(scope: !1615, file: !79, line: 447, column: 36)
!1621 = !DILocation(line: 448, column: 28, scope: !1620, atomGroup: 18, atomRank: 1)
!1622 = !DILocation(line: 450, column: 13, scope: !1540)
!1623 = !DILocation(line: 449, column: 5, scope: !1620)
!1624 = !DILocation(line: 450, column: 26, scope: !1540)
!1625 = !DILocation(line: 450, column: 26, scope: !1540, atomGroup: 19, atomRank: 2)
!1626 = !DILocation(line: 450, column: 5, scope: !1540, atomGroup: 19, atomRank: 1)
!1627 = !DILocation(line: 452, column: 26, scope: !1550)
!1628 = !DILocation(line: 452, column: 13, scope: !1550, atomGroup: 20, atomRank: 2)
!1629 = !DILocation(line: 452, column: 13, scope: !1550, atomGroup: 20, atomRank: 1)
!1630 = !DILocation(line: 453, column: 40, scope: !1549)
!1631 = !DILocation(line: 453, column: 45, scope: !1549, atomGroup: 21, atomRank: 3)
!1632 = !DILocation(line: 453, column: 45, scope: !1549, atomGroup: 21, atomRank: 2)
!1633 = !DILocation(line: 0, scope: !1549)
!1634 = !DILocation(line: 454, column: 36, scope: !1549)
!1635 = !DILocation(line: 454, column: 66, scope: !1549)
!1636 = !DILocation(line: 454, column: 72, scope: !1549)
!1637 = !DILocation(line: 454, column: 51, scope: !1549)
!1638 = !DILocation(line: 454, column: 41, scope: !1549, atomGroup: 22, atomRank: 2)
!1639 = !DILocation(line: 456, column: 35, scope: !1640)
!1640 = distinct !DILexicalBlock(scope: !1549, file: !79, line: 456, column: 17)
!1641 = !DILocation(line: 456, column: 17, scope: !1640)
!1642 = !DILocation(line: 456, column: 17, scope: !1640, atomGroup: 23, atomRank: 2)
!1643 = !DILocation(line: 488, column: 13, scope: !1644)
!1644 = distinct !DILexicalBlock(scope: !1551, file: !79, line: 488, column: 13)
!1645 = !DILocation(line: 456, column: 17, scope: !1640, atomGroup: 23, atomRank: 1)
!1646 = !DILocation(line: 457, column: 30, scope: !1647)
!1647 = distinct !DILexicalBlock(scope: !1640, file: !79, line: 456, column: 75)
!1648 = !DILocation(line: 457, column: 34, scope: !1647)
!1649 = !DILocation(line: 457, column: 34, scope: !1647, atomGroup: 24, atomRank: 2)
!1650 = !DILocation(line: 457, column: 34, scope: !1647, atomGroup: 24, atomRank: 1)
!1651 = !DILocation(line: 458, column: 30, scope: !1652, atomGroup: 25, atomRank: 1)
!1652 = distinct !DILexicalBlock(scope: !1647, file: !79, line: 458, column: 21)
!1653 = !DILocation(line: 458, column: 38, scope: !1652)
!1654 = !DILocation(line: 458, column: 43, scope: !1652)
!1655 = !DILocation(line: 458, column: 47, scope: !1652, atomGroup: 26, atomRank: 2)
!1656 = !DILocation(line: 460, column: 21, scope: !1657)
!1657 = distinct !DILexicalBlock(scope: !1652, file: !79, line: 459, column: 104)
!1658 = !DILocation(line: 458, column: 53, scope: !1652, atomGroup: 26, atomRank: 1)
!1659 = !DILocation(line: 459, column: 34, scope: !1652)
!1660 = !DILocation(line: 459, column: 93, scope: !1652)
!1661 = !DILocation(line: 458, column: 69, scope: !1652)
!1662 = !DILocation(line: 458, column: 82, scope: !1652)
!1663 = !DILocation(line: 458, column: 109, scope: !1652)
!1664 = !DILocation(line: 458, column: 87, scope: !1652, atomGroup: 28, atomRank: 2)
!1665 = !DILocation(line: 458, column: 120, scope: !1652, atomGroup: 28, atomRank: 1)
!1666 = !DILocation(line: 459, column: 21, scope: !1652)
!1667 = !DILocation(line: 459, column: 61, scope: !1652)
!1668 = !DILocation(line: 459, column: 72, scope: !1652)
!1669 = !DILocation(line: 459, column: 39, scope: !1652, atomGroup: 29, atomRank: 2)
!1670 = !DILocation(line: 458, column: 120, scope: !1652, atomGroup: 29, atomRank: 1)
!1671 = !DILocation(line: 460, column: 34, scope: !1657)
!1672 = !DILocation(line: 460, column: 43, scope: !1657, atomGroup: 30, atomRank: 1)
!1673 = !DILocation(line: 461, column: 21, scope: !1657)
!1674 = !DILocation(line: 461, column: 34, scope: !1657)
!1675 = !DILocation(line: 461, column: 43, scope: !1657, atomGroup: 31, atomRank: 1)
!1676 = !DILocation(line: 462, column: 17, scope: !1657)
!1677 = !DILocation(line: 465, column: 13, scope: !1555, atomGroup: 32, atomRank: 2)
!1678 = !DILocation(line: 465, column: 13, scope: !1555, atomGroup: 32, atomRank: 1)
!1679 = !DILocation(line: 0, scope: !1554)
!1680 = !DILocation(line: 468, column: 48, scope: !1558)
!1681 = !DILocation(line: 468, column: 80, scope: !1558)
!1682 = !DILocation(line: 468, column: 59, scope: !1558)
!1683 = !DILocation(line: 468, column: 27, scope: !1558, atomGroup: 158, atomRank: 1)
!1684 = !DILocation(line: 468, column: 13, scope: !1554, atomGroup: 159, atomRank: 1)
!1685 = !DILocation(line: 0, scope: !1557)
!1686 = !DILocation(line: 472, column: 23, scope: !1687, atomGroup: 38, atomRank: 2)
!1687 = distinct !DILexicalBlock(scope: !1557, file: !79, line: 472, column: 21)
!1688 = !DILocation(line: 472, column: 23, scope: !1687, atomGroup: 38, atomRank: 1)
!1689 = !DILocation(line: 479, column: 17, scope: !1557)
!1690 = !DILocation(line: 479, column: 44, scope: !1557)
!1691 = !DILocation(line: 479, column: 57, scope: !1557)
!1692 = !DILocation(line: 479, column: 43, scope: !1557)
!1693 = !DILocation(line: 479, column: 25, scope: !1557)
!1694 = !DILocation(line: 479, column: 24, scope: !1557)
!1695 = !DILocation(line: 479, column: 17, scope: !1557, atomGroup: 44, atomRank: 1)
!1696 = !DILocation(line: 468, column: 92, scope: !1558, atomGroup: 45, atomRank: 2)
!1697 = !DILocation(line: 468, column: 29, scope: !1558)
!1698 = !DILocation(line: 468, column: 27, scope: !1558, atomGroup: 34, atomRank: 1)
!1699 = !DILocation(line: 468, column: 13, scope: !1554, atomGroup: 35, atomRank: 1)
!1700 = distinct !{!1700, !1701, !1702}
!1701 = !DILocation(line: 468, column: 13, scope: !1554)
!1702 = !DILocation(line: 481, column: 13, scope: !1554)
!1703 = !DILocation(line: 482, column: 26, scope: !1554)
!1704 = !DILocation(line: 482, column: 35, scope: !1554, atomGroup: 47, atomRank: 1)
!1705 = !DILocation(line: 483, column: 33, scope: !1554)
!1706 = !DILocation(line: 483, column: 46, scope: !1554)
!1707 = !DILocation(line: 483, column: 46, scope: !1554, atomGroup: 48, atomRank: 2)
!1708 = !DILocation(line: 483, column: 26, scope: !1554)
!1709 = !DILocation(line: 483, column: 31, scope: !1554, atomGroup: 48, atomRank: 1)
!1710 = !DILocation(line: 484, column: 33, scope: !1554)
!1711 = !DILocation(line: 484, column: 52, scope: !1554)
!1712 = !DILocation(line: 484, column: 84, scope: !1554)
!1713 = !DILocation(line: 484, column: 63, scope: !1554, atomGroup: 49, atomRank: 2)
!1714 = !DILocation(line: 484, column: 26, scope: !1554)
!1715 = !DILocation(line: 484, column: 31, scope: !1554, atomGroup: 49, atomRank: 1)
!1716 = !DILocation(line: 485, column: 33, scope: !1554)
!1717 = !DILocation(line: 485, column: 46, scope: !1554)
!1718 = !DILocation(line: 485, column: 46, scope: !1554, atomGroup: 50, atomRank: 2)
!1719 = !DILocation(line: 485, column: 26, scope: !1554)
!1720 = !DILocation(line: 485, column: 31, scope: !1554, atomGroup: 50, atomRank: 1)
!1721 = !DILocation(line: 486, column: 30, scope: !1554)
!1722 = !DILocation(line: 486, column: 43, scope: !1554)
!1723 = !DILocation(line: 486, column: 29, scope: !1554)
!1724 = !DILocation(line: 486, column: 63, scope: !1554)
!1725 = !DILocation(line: 486, column: 13, scope: !1554)
!1726 = !DILocation(line: 487, column: 9, scope: !1554)
!1727 = !DILocation(line: 488, column: 26, scope: !1644)
!1728 = !DILocation(line: 488, column: 13, scope: !1644, atomGroup: 51, atomRank: 2)
!1729 = !DILocation(line: 488, column: 13, scope: !1644, atomGroup: 51, atomRank: 1)
!1730 = !DILocation(line: 489, column: 30, scope: !1731)
!1731 = distinct !DILexicalBlock(scope: !1732, file: !79, line: 489, column: 17)
!1732 = distinct !DILexicalBlock(scope: !1644, file: !79, line: 488, column: 36)
!1733 = !DILocation(line: 489, column: 50, scope: !1731)
!1734 = !DILocation(line: 489, column: 35, scope: !1731, atomGroup: 52, atomRank: 2)
!1735 = !DILocation(line: 0, scope: !1731)
!1736 = !DILocation(line: 489, column: 35, scope: !1731, atomGroup: 52, atomRank: 1)
!1737 = !DILocation(line: 0, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1739, file: !79, line: 490, column: 21)
!1739 = distinct !DILexicalBlock(scope: !1731, file: !79, line: 489, column: 57)
!1740 = !DILocation(line: 495, column: 17, scope: !1739)
!1741 = !DILocation(line: 495, column: 30, scope: !1739)
!1742 = !DILocation(line: 495, column: 34, scope: !1739)
!1743 = !DILocation(line: 495, column: 34, scope: !1739, atomGroup: 54, atomRank: 2)
!1744 = !DILocation(line: 495, column: 34, scope: !1739, atomGroup: 54, atomRank: 1)
!1745 = !DILocation(line: 496, column: 13, scope: !1739)
!1746 = !DILocation(line: 0, scope: !1747)
!1747 = distinct !DILexicalBlock(scope: !1748, file: !79, line: 497, column: 21)
!1748 = distinct !DILexicalBlock(scope: !1731, file: !79, line: 496, column: 20)
!1749 = !DILocation(line: 502, column: 21, scope: !1750)
!1750 = distinct !DILexicalBlock(scope: !1748, file: !79, line: 502, column: 21)
!1751 = !DILocation(line: 502, column: 48, scope: !1750)
!1752 = !DILocation(line: 502, column: 54, scope: !1750, atomGroup: 56, atomRank: 2)
!1753 = !DILocation(line: 502, column: 54, scope: !1750, atomGroup: 56, atomRank: 1)
!1754 = !DILocation(line: 503, column: 34, scope: !1755)
!1755 = distinct !DILexicalBlock(scope: !1750, file: !79, line: 502, column: 61)
!1756 = !DILocation(line: 503, column: 39, scope: !1755, atomGroup: 57, atomRank: 1)
!1757 = !DILocation(line: 504, column: 17, scope: !1755)
!1758 = !DILocation(line: 504, column: 47, scope: !1759)
!1759 = distinct !DILexicalBlock(scope: !1750, file: !79, line: 504, column: 28)
!1760 = !DILocation(line: 504, column: 52, scope: !1759, atomGroup: 58, atomRank: 2)
!1761 = !DILocation(line: 504, column: 52, scope: !1759, atomGroup: 58, atomRank: 1)
!1762 = !DILocation(line: 505, column: 34, scope: !1763)
!1763 = distinct !DILexicalBlock(scope: !1759, file: !79, line: 504, column: 58)
!1764 = !DILocation(line: 505, column: 39, scope: !1763, atomGroup: 59, atomRank: 1)
!1765 = !DILocation(line: 506, column: 17, scope: !1763)
!1766 = !DILocation(line: 506, column: 28, scope: !1767)
!1767 = distinct !DILexicalBlock(scope: !1759, file: !79, line: 506, column: 28)
!1768 = !DILocation(line: 506, column: 28, scope: !1767, atomGroup: 60, atomRank: 2)
!1769 = !DILocation(line: 0, scope: !1767)
!1770 = !DILocation(line: 506, column: 28, scope: !1767, atomGroup: 60, atomRank: 1)
!1771 = !DILocation(line: 507, column: 39, scope: !1772, atomGroup: 61, atomRank: 1)
!1772 = distinct !DILexicalBlock(scope: !1767, file: !79, line: 506, column: 43)
!1773 = !DILocation(line: 508, column: 17, scope: !1772)
!1774 = !DILocation(line: 509, column: 39, scope: !1775, atomGroup: 62, atomRank: 1)
!1775 = distinct !DILexicalBlock(scope: !1767, file: !79, line: 508, column: 24)
!1776 = !DILocation(line: 512, column: 13, scope: !1732)
!1777 = !DILocation(line: 512, column: 26, scope: !1732)
!1778 = !DILocation(line: 512, column: 35, scope: !1732, atomGroup: 63, atomRank: 1)
!1779 = !DILocation(line: 514, column: 13, scope: !1780)
!1780 = distinct !DILexicalBlock(scope: !1551, file: !79, line: 514, column: 13)
!1781 = !DILocation(line: 513, column: 9, scope: !1732)
!1782 = !DILocation(line: 514, column: 26, scope: !1780)
!1783 = !DILocation(line: 514, column: 53, scope: !1780)
!1784 = !DILocation(line: 514, column: 85, scope: !1780)
!1785 = !DILocation(line: 514, column: 64, scope: !1780)
!1786 = !DILocation(line: 514, column: 31, scope: !1780, atomGroup: 64, atomRank: 2)
!1787 = !DILocation(line: 514, column: 31, scope: !1780, atomGroup: 64, atomRank: 1)
!1788 = !DILocation(line: 515, column: 26, scope: !1789)
!1789 = distinct !DILexicalBlock(scope: !1780, file: !79, line: 514, column: 96)
!1790 = !DILocation(line: 515, column: 32, scope: !1789, atomGroup: 65, atomRank: 1)
!1791 = !DILocation(line: 516, column: 9, scope: !1789)
!1792 = !DILocation(line: 519, column: 13, scope: !1793, atomGroup: 67, atomRank: 2)
!1793 = distinct !DILexicalBlock(scope: !1551, file: !79, line: 519, column: 13)
!1794 = !DILocation(line: 519, column: 13, scope: !1793, atomGroup: 67, atomRank: 1)
!1795 = !DILocation(line: 520, column: 30, scope: !1796)
!1796 = distinct !DILexicalBlock(scope: !1797, file: !79, line: 520, column: 17)
!1797 = distinct !DILexicalBlock(scope: !1793, file: !79, line: 519, column: 17)
!1798 = !DILocation(line: 520, column: 35, scope: !1796, atomGroup: 68, atomRank: 2)
!1799 = !DILocation(line: 520, column: 35, scope: !1796, atomGroup: 68, atomRank: 1)
!1800 = !DILocation(line: 521, column: 34, scope: !1801, atomGroup: 69, atomRank: 2)
!1801 = distinct !DILexicalBlock(scope: !1796, file: !79, line: 520, column: 40)
!1802 = !DILocation(line: 521, column: 34, scope: !1801, atomGroup: 69, atomRank: 1)
!1803 = !DILocation(line: 522, column: 21, scope: !1804)
!1804 = distinct !DILexicalBlock(scope: !1801, file: !79, line: 522, column: 21)
!1805 = !DILocation(line: 522, column: 34, scope: !1804)
!1806 = !DILocation(line: 522, column: 39, scope: !1804, atomGroup: 70, atomRank: 2)
!1807 = !DILocation(line: 0, scope: !1804)
!1808 = !DILocation(line: 527, column: 17, scope: !1801)
!1809 = !DILocation(line: 528, column: 13, scope: !1801)
!1810 = !DILocation(line: 529, column: 20, scope: !1811, atomGroup: 71, atomRank: 2)
!1811 = distinct !DILexicalBlock(scope: !1793, file: !79, line: 529, column: 20)
!1812 = !DILocation(line: 529, column: 20, scope: !1811, atomGroup: 71, atomRank: 1)
!1813 = !DILocation(line: 530, column: 30, scope: !1814)
!1814 = distinct !DILexicalBlock(scope: !1815, file: !79, line: 530, column: 17)
!1815 = distinct !DILexicalBlock(scope: !1811, file: !79, line: 529, column: 26)
!1816 = !DILocation(line: 530, column: 50, scope: !1814)
!1817 = !DILocation(line: 530, column: 35, scope: !1814, atomGroup: 72, atomRank: 2)
!1818 = !DILocation(line: 530, column: 35, scope: !1814, atomGroup: 72, atomRank: 1)
!1819 = !DILocation(line: 531, column: 34, scope: !1820, atomGroup: 73, atomRank: 2)
!1820 = distinct !DILexicalBlock(scope: !1814, file: !79, line: 530, column: 57)
!1821 = !DILocation(line: 531, column: 34, scope: !1820, atomGroup: 73, atomRank: 1)
!1822 = !DILocation(line: 532, column: 21, scope: !1823)
!1823 = distinct !DILexicalBlock(scope: !1820, file: !79, line: 532, column: 21)
!1824 = !DILocation(line: 532, column: 34, scope: !1823)
!1825 = !DILocation(line: 532, column: 39, scope: !1823, atomGroup: 74, atomRank: 2)
!1826 = !DILocation(line: 0, scope: !1823)
!1827 = !DILocation(line: 537, column: 17, scope: !1820)
!1828 = !DILocation(line: 538, column: 13, scope: !1820)
!1829 = !DILocation(line: 539, column: 20, scope: !1830, atomGroup: 75, atomRank: 2)
!1830 = distinct !DILexicalBlock(scope: !1811, file: !79, line: 539, column: 20)
!1831 = !DILocation(line: 539, column: 20, scope: !1830, atomGroup: 75, atomRank: 1)
!1832 = !DILocation(line: 540, column: 32, scope: !1833, atomGroup: 76, atomRank: 1)
!1833 = distinct !DILexicalBlock(scope: !1830, file: !79, line: 539, column: 29)
!1834 = !DILocation(line: 541, column: 13, scope: !1833)
!1835 = !DILocation(line: 541, column: 26, scope: !1833)
!1836 = !DILocation(line: 541, column: 31, scope: !1833, atomGroup: 77, atomRank: 1)
!1837 = !DILocation(line: 542, column: 13, scope: !1833)
!1838 = !DILocation(line: 542, column: 26, scope: !1833)
!1839 = !DILocation(line: 542, column: 32, scope: !1833, atomGroup: 78, atomRank: 1)
!1840 = !DILocation(line: 543, column: 17, scope: !1841)
!1841 = distinct !DILexicalBlock(scope: !1833, file: !79, line: 543, column: 17)
!1842 = !DILocation(line: 543, column: 30, scope: !1841)
!1843 = !DILocation(line: 543, column: 35, scope: !1841, atomGroup: 79, atomRank: 2)
!1844 = !DILocation(line: 0, scope: !1841)
!1845 = !DILocation(line: 548, column: 13, scope: !1833)
!1846 = !DILocation(line: 549, column: 9, scope: !1833)
!1847 = !DILocation(line: 552, column: 30, scope: !1551)
!1848 = !DILocation(line: 552, column: 30, scope: !1551, atomGroup: 81, atomRank: 2)
!1849 = !DILocation(line: 552, column: 9, scope: !1551, atomGroup: 81, atomRank: 1)
!1850 = !DILocation(line: 554, column: 30, scope: !1851)
!1851 = distinct !DILexicalBlock(scope: !1852, file: !79, line: 554, column: 17)
!1852 = distinct !DILexicalBlock(scope: !1551, file: !79, line: 552, column: 36)
!1853 = !DILocation(line: 554, column: 36, scope: !1851, atomGroup: 82, atomRank: 2)
!1854 = !DILocation(line: 554, column: 36, scope: !1851, atomGroup: 82, atomRank: 1)
!1855 = !DILocation(line: 555, column: 34, scope: !1856, atomGroup: 83, atomRank: 1)
!1856 = distinct !DILexicalBlock(scope: !1851, file: !79, line: 554, column: 42)
!1857 = !DILocation(line: 556, column: 36, scope: !1856)
!1858 = !DILocation(line: 556, column: 49, scope: !1856)
!1859 = !DILocation(line: 556, column: 35, scope: !1856)
!1860 = !DILocation(line: 556, column: 17, scope: !1856)
!1861 = !DILocation(line: 557, column: 44, scope: !1856)
!1862 = !DILocation(line: 557, column: 57, scope: !1856)
!1863 = !DILocation(line: 557, column: 63, scope: !1856, atomGroup: 84, atomRank: 2)
!1864 = !DILocation(line: 557, column: 36, scope: !1856)
!1865 = !DILocation(line: 557, column: 42, scope: !1856, atomGroup: 84, atomRank: 1)
!1866 = !DILocation(line: 558, column: 17, scope: !1856)
!1867 = !DILocation(line: 558, column: 30, scope: !1856)
!1868 = !DILocation(line: 558, column: 35, scope: !1856, atomGroup: 85, atomRank: 1)
!1869 = !DILocation(line: 559, column: 13, scope: !1856)
!1870 = !DILocation(line: 562, column: 51, scope: !1871)
!1871 = distinct !DILexicalBlock(scope: !1852, file: !79, line: 562, column: 17)
!1872 = !DILocation(line: 562, column: 37, scope: !1871)
!1873 = !DILocation(line: 562, column: 17, scope: !1871)
!1874 = !DILocation(line: 562, column: 17, scope: !1871, atomGroup: 87, atomRank: 2)
!1875 = !DILocation(line: 562, column: 17, scope: !1871, atomGroup: 87, atomRank: 1)
!1876 = !DILocation(line: 563, column: 17, scope: !1877)
!1877 = distinct !DILexicalBlock(scope: !1871, file: !79, line: 562, column: 65)
!1878 = !DILocation(line: 563, column: 30, scope: !1877)
!1879 = !DILocation(line: 563, column: 34, scope: !1877)
!1880 = !DILocation(line: 563, column: 34, scope: !1877, atomGroup: 88, atomRank: 2)
!1881 = !DILocation(line: 563, column: 34, scope: !1877, atomGroup: 88, atomRank: 1)
!1882 = !DILocation(line: 564, column: 17, scope: !1877)
!1883 = !DILocation(line: 564, column: 30, scope: !1877)
!1884 = !DILocation(line: 564, column: 36, scope: !1877, atomGroup: 89, atomRank: 1)
!1885 = !DILocation(line: 565, column: 36, scope: !1877)
!1886 = !DILocation(line: 565, column: 49, scope: !1877)
!1887 = !DILocation(line: 565, column: 35, scope: !1877)
!1888 = !DILocation(line: 565, column: 17, scope: !1877)
!1889 = !DILocation(line: 566, column: 46, scope: !1877)
!1890 = !DILocation(line: 566, column: 65, scope: !1877)
!1891 = !DILocation(line: 566, column: 65, scope: !1877, atomGroup: 90, atomRank: 2)
!1892 = !DILocation(line: 566, column: 36, scope: !1877)
!1893 = !DILocation(line: 566, column: 44, scope: !1877, atomGroup: 90, atomRank: 1)
!1894 = !DILocation(line: 567, column: 13, scope: !1877)
!1895 = !DILocation(line: 570, column: 30, scope: !1896)
!1896 = distinct !DILexicalBlock(scope: !1852, file: !79, line: 570, column: 17)
!1897 = !DILocation(line: 570, column: 36, scope: !1896, atomGroup: 92, atomRank: 2)
!1898 = !DILocation(line: 570, column: 36, scope: !1896, atomGroup: 92, atomRank: 1)
!1899 = !DILocation(line: 571, column: 34, scope: !1900, atomGroup: 93, atomRank: 1)
!1900 = distinct !DILexicalBlock(scope: !1896, file: !79, line: 570, column: 42)
!1901 = !DILocation(line: 572, column: 36, scope: !1900)
!1902 = !DILocation(line: 572, column: 49, scope: !1900)
!1903 = !DILocation(line: 572, column: 35, scope: !1900)
!1904 = !DILocation(line: 572, column: 17, scope: !1900)
!1905 = !DILocation(line: 573, column: 13, scope: !1900)
!1906 = !DILocation(line: 576, column: 54, scope: !1907)
!1907 = distinct !DILexicalBlock(scope: !1852, file: !79, line: 576, column: 17)
!1908 = !DILocation(line: 576, column: 34, scope: !1907)
!1909 = !DILocation(line: 576, column: 64, scope: !1907)
!1910 = !DILocation(line: 576, column: 75, scope: !1907)
!1911 = !DILocation(line: 576, column: 63, scope: !1907)
!1912 = !DILocation(line: 576, column: 17, scope: !1907)
!1913 = !DILocation(line: 576, column: 17, scope: !1907, atomGroup: 95, atomRank: 2)
!1914 = !DILocation(line: 576, column: 17, scope: !1907, atomGroup: 95, atomRank: 1)
!1915 = !DILocation(line: 577, column: 17, scope: !1916)
!1916 = distinct !DILexicalBlock(scope: !1907, file: !79, line: 576, column: 104)
!1917 = !DILocation(line: 577, column: 30, scope: !1916)
!1918 = !DILocation(line: 577, column: 34, scope: !1916)
!1919 = !DILocation(line: 577, column: 34, scope: !1916, atomGroup: 96, atomRank: 2)
!1920 = !DILocation(line: 577, column: 34, scope: !1916, atomGroup: 96, atomRank: 1)
!1921 = !DILocation(line: 578, column: 36, scope: !1916)
!1922 = !DILocation(line: 578, column: 49, scope: !1916)
!1923 = !DILocation(line: 578, column: 35, scope: !1916)
!1924 = !DILocation(line: 578, column: 17, scope: !1916)
!1925 = !DILocation(line: 579, column: 13, scope: !1916)
!1926 = !DILocation(line: 580, column: 17, scope: !1927)
!1927 = distinct !DILexicalBlock(scope: !1852, file: !79, line: 580, column: 17)
!1928 = !DILocation(line: 580, column: 28, scope: !1927)
!1929 = !DILocation(line: 580, column: 34, scope: !1927, atomGroup: 97, atomRank: 2)
!1930 = !DILocation(line: 580, column: 34, scope: !1927, atomGroup: 97, atomRank: 1)
!1931 = !DILocation(line: 581, column: 34, scope: !1932, atomGroup: 98, atomRank: 1)
!1932 = distinct !DILexicalBlock(scope: !1927, file: !79, line: 580, column: 47)
!1933 = !DILocation(line: 582, column: 13, scope: !1932)
!1934 = !DILocation(line: 585, column: 17, scope: !1935, atomGroup: 100, atomRank: 2)
!1935 = distinct !DILexicalBlock(scope: !1852, file: !79, line: 585, column: 17)
!1936 = !DILocation(line: 585, column: 17, scope: !1935, atomGroup: 100, atomRank: 1)
!1937 = !DILocation(line: 586, column: 47, scope: !1938)
!1938 = distinct !DILexicalBlock(scope: !1935, file: !79, line: 585, column: 26)
!1939 = !DILocation(line: 586, column: 33, scope: !1938)
!1940 = !DILocation(line: 586, column: 17, scope: !1938)
!1941 = !DILocation(line: 587, column: 21, scope: !1942)
!1942 = distinct !DILexicalBlock(scope: !1938, file: !79, line: 587, column: 21)
!1943 = !DILocation(line: 587, column: 34, scope: !1942)
!1944 = !DILocation(line: 587, column: 21, scope: !1942, atomGroup: 101, atomRank: 2)
!1945 = !DILocation(line: 587, column: 21, scope: !1942, atomGroup: 101, atomRank: 1)
!1946 = !DILocation(line: 588, column: 34, scope: !1947)
!1947 = distinct !DILexicalBlock(scope: !1942, file: !79, line: 587, column: 43)
!1948 = !DILocation(line: 588, column: 40, scope: !1947, atomGroup: 102, atomRank: 1)
!1949 = !DILocation(line: 589, column: 21, scope: !1947)
!1950 = !DILocation(line: 590, column: 17, scope: !1947)
!1951 = !DILocation(line: 591, column: 34, scope: !1952)
!1952 = distinct !DILexicalBlock(scope: !1942, file: !79, line: 590, column: 24)
!1953 = !DILocation(line: 591, column: 40, scope: !1952)
!1954 = !DILocation(line: 591, column: 40, scope: !1952, atomGroup: 103, atomRank: 2)
!1955 = !DILocation(line: 591, column: 40, scope: !1952, atomGroup: 103, atomRank: 1)
!1956 = !DILocation(line: 592, column: 21, scope: !1952)
!1957 = !DILocation(line: 592, column: 34, scope: !1952)
!1958 = !DILocation(line: 592, column: 40, scope: !1952)
!1959 = !DILocation(line: 592, column: 40, scope: !1952, atomGroup: 104, atomRank: 2)
!1960 = !DILocation(line: 592, column: 40, scope: !1952, atomGroup: 104, atomRank: 1)
!1961 = !DILocation(line: 593, column: 21, scope: !1952)
!1962 = !DILocation(line: 593, column: 34, scope: !1952)
!1963 = !DILocation(line: 593, column: 40, scope: !1952, atomGroup: 105, atomRank: 1)
!1964 = !DILocation(line: 594, column: 21, scope: !1952)
!1965 = !DILocation(line: 595, column: 21, scope: !1952)
!1966 = !DILocation(line: 595, column: 34, scope: !1952)
!1967 = !DILocation(line: 595, column: 40, scope: !1952, atomGroup: 106, atomRank: 1)
!1968 = !DILocation(line: 600, column: 13, scope: !1969)
!1969 = distinct !DILexicalBlock(scope: !1551, file: !79, line: 600, column: 13)
!1970 = !DILocation(line: 600, column: 26, scope: !1969)
!1971 = !DILocation(line: 600, column: 31, scope: !1969, atomGroup: 108, atomRank: 2)
!1972 = !DILocation(line: 600, column: 36, scope: !1969, atomGroup: 108, atomRank: 1)
!1973 = !DILocation(line: 600, column: 57, scope: !1969, atomGroup: 109, atomRank: 2)
!1974 = !DILocation(line: 600, column: 62, scope: !1969, atomGroup: 109, atomRank: 1)
!1975 = !DILocation(line: 601, column: 35, scope: !1976, atomGroup: 111, atomRank: 2)
!1976 = distinct !DILexicalBlock(scope: !1977, file: !79, line: 601, column: 17)
!1977 = distinct !DILexicalBlock(scope: !1969, file: !79, line: 600, column: 74)
!1978 = !DILocation(line: 601, column: 35, scope: !1976, atomGroup: 111, atomRank: 1)
!1979 = !DILocation(line: 602, column: 46, scope: !1980)
!1980 = distinct !DILexicalBlock(scope: !1976, file: !79, line: 601, column: 40)
!1981 = !DILocation(line: 602, column: 59, scope: !1980)
!1982 = !DILocation(line: 602, column: 45, scope: !1980)
!1983 = !DILocation(line: 602, column: 25, scope: !1980)
!1984 = !DILocation(line: 602, column: 24, scope: !1980)
!1985 = !DILocation(line: 602, column: 17, scope: !1980, atomGroup: 113, atomRank: 1)
!1986 = !DILocation(line: 604, column: 46, scope: !1980)
!1987 = !DILocation(line: 604, column: 65, scope: !1980)
!1988 = !DILocation(line: 604, column: 65, scope: !1980, atomGroup: 114, atomRank: 2)
!1989 = !DILocation(line: 604, column: 36, scope: !1980)
!1990 = !DILocation(line: 604, column: 44, scope: !1980, atomGroup: 114, atomRank: 1)
!1991 = !DILocation(line: 605, column: 17, scope: !1980)
!1992 = !DILocation(line: 605, column: 43, scope: !1980)
!1993 = !DILocation(line: 605, column: 62, scope: !1980)
!1994 = !DILocation(line: 605, column: 42, scope: !1980)
!1995 = !DILocation(line: 605, column: 72, scope: !1980)
!1996 = !DILocation(line: 605, column: 83, scope: !1980)
!1997 = !DILocation(line: 605, column: 71, scope: !1980)
!1998 = !DILocation(line: 605, column: 25, scope: !1980)
!1999 = !DILocation(line: 605, column: 24, scope: !1980)
!2000 = !DILocation(line: 605, column: 17, scope: !1980, atomGroup: 116, atomRank: 1)
!2001 = !DILocation(line: 608, column: 43, scope: !2002)
!2002 = distinct !DILexicalBlock(scope: !2003, file: !79, line: 607, column: 47)
!2003 = distinct !DILexicalBlock(scope: !1976, file: !79, line: 607, column: 24)
!2004 = !DILocation(line: 608, column: 62, scope: !2002)
!2005 = !DILocation(line: 608, column: 42, scope: !2002)
!2006 = !DILocation(line: 608, column: 72, scope: !2002)
!2007 = !DILocation(line: 608, column: 83, scope: !2002)
!2008 = !DILocation(line: 608, column: 71, scope: !2002)
!2009 = !DILocation(line: 608, column: 25, scope: !2002)
!2010 = !DILocation(line: 608, column: 24, scope: !2002)
!2011 = !DILocation(line: 608, column: 17, scope: !2002, atomGroup: 119, atomRank: 1)
!2012 = !DILocation(line: 611, column: 17, scope: !2013)
!2013 = distinct !DILexicalBlock(scope: !1977, file: !79, line: 611, column: 17)
!2014 = !DILocation(line: 611, column: 28, scope: !2013)
!2015 = !DILocation(line: 611, column: 34, scope: !2013, atomGroup: 120, atomRank: 2)
!2016 = !DILocation(line: 611, column: 34, scope: !2013, atomGroup: 120, atomRank: 1)
!2017 = !DILocation(line: 612, column: 34, scope: !2018, atomGroup: 121, atomRank: 1)
!2018 = distinct !DILexicalBlock(scope: !2013, file: !79, line: 611, column: 47)
!2019 = !DILocation(line: 613, column: 13, scope: !2018)
!2020 = !DILocation(line: 614, column: 32, scope: !1977)
!2021 = !DILocation(line: 614, column: 45, scope: !1977)
!2022 = !DILocation(line: 614, column: 31, scope: !1977)
!2023 = !DILocation(line: 614, column: 13, scope: !1977)
!2024 = !DILocation(line: 615, column: 32, scope: !1977)
!2025 = !DILocation(line: 615, column: 45, scope: !1977)
!2026 = !DILocation(line: 615, column: 31, scope: !1977)
!2027 = !DILocation(line: 615, column: 13, scope: !1977)
!2028 = !DILocation(line: 616, column: 13, scope: !1977)
!2029 = !DILocation(line: 616, column: 26, scope: !1977)
!2030 = !DILocation(line: 616, column: 31, scope: !1977, atomGroup: 122, atomRank: 1)
!2031 = !DILocation(line: 617, column: 9, scope: !1977)
!2032 = !DILocation(line: 620, column: 13, scope: !2033, atomGroup: 124, atomRank: 2)
!2033 = distinct !DILexicalBlock(scope: !1551, file: !79, line: 620, column: 13)
!2034 = !DILocation(line: 620, column: 13, scope: !2033, atomGroup: 124, atomRank: 1)
!2035 = !DILocation(line: 621, column: 43, scope: !2036)
!2036 = distinct !DILexicalBlock(scope: !2033, file: !79, line: 620, column: 22)
!2037 = !DILocation(line: 621, column: 29, scope: !2036)
!2038 = !DILocation(line: 621, column: 13, scope: !2036)
!2039 = !DILocation(line: 622, column: 13, scope: !2036)
!2040 = !DILocation(line: 622, column: 26, scope: !2036)
!2041 = !DILocation(line: 622, column: 32, scope: !2036)
!2042 = !DILocation(line: 622, column: 32, scope: !2036, atomGroup: 125, atomRank: 2)
!2043 = !DILocation(line: 622, column: 32, scope: !2036, atomGroup: 125, atomRank: 1)
!2044 = !DILocation(line: 623, column: 13, scope: !2036)
!2045 = !DILocation(line: 623, column: 26, scope: !2036)
!2046 = !DILocation(line: 623, column: 32, scope: !2036)
!2047 = !DILocation(line: 623, column: 32, scope: !2036, atomGroup: 126, atomRank: 2)
!2048 = !DILocation(line: 623, column: 32, scope: !2036, atomGroup: 126, atomRank: 1)
!2049 = !DILocation(line: 624, column: 13, scope: !2036)
!2050 = !DILocation(line: 624, column: 26, scope: !2036)
!2051 = !DILocation(line: 624, column: 32, scope: !2036, atomGroup: 127, atomRank: 1)
!2052 = !DILocation(line: 625, column: 13, scope: !2036)
!2053 = !DILocation(line: 625, column: 26, scope: !2036)
!2054 = !DILocation(line: 625, column: 32, scope: !2036, atomGroup: 128, atomRank: 1)
!2055 = !DILocation(line: 626, column: 13, scope: !2036)
!2056 = !DILocation(line: 627, column: 9, scope: !2036)
!2057 = !DILocation(line: 632, column: 1, scope: !1540, atomGroup: 130, atomRank: 1)
!2058 = !DISubprogram(name: "UbScore_CountLine", scope: !51, file: !51, line: 136, type: !2059, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2059 = !DISubroutineType(types: !2060)
!2060 = !{!44, !862, !44, !44, !44}
!2061 = !DISubprogram(name: "UbScore_PlateGoto", scope: !51, file: !51, line: 139, type: !2062, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2062 = !DISubroutineType(types: !2063)
!2063 = !{null, !837, !44, !44}
!2064 = !DISubprogram(name: "UbScore_ConvertStep", scope: !51, file: !51, line: 137, type: !2065, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2065 = !DISubroutineType(types: !2066)
!2066 = !{!44, !862, !44}
!2067 = !DISubprogram(name: "UbScore_Transfer", scope: !51, file: !51, line: 135, type: !2068, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2068 = !DISubroutineType(types: !2069)
!2069 = !{!44, !830, !830, !44, !2070}
!2070 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !33, line: 21, baseType: !2071)
!2071 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!2072 = distinct !DISubprogram(name: "SurvResult_Run", scope: !79, file: !79, line: 678, type: !874, scopeLine: 678, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2073, keyInstructions: true)
!2073 = !{!2074, !2075}
!2074 = !DILocalVariable(name: "section", arg: 1, scope: !2072, file: !79, line: 678, type: !44)
!2075 = !DILocalVariable(name: "result", scope: !2072, file: !79, line: 679, type: !44)
!2076 = distinct !DIAssignID()
!2077 = distinct !DIAssignID()
!2078 = !DILocation(line: 0, scope: !2072)
!2079 = distinct !DIAssignID()
!2080 = !DILocation(line: 681, column: 5, scope: !2072)
!2081 = !DILocation(line: 682, column: 5, scope: !2072)
!2082 = !DILocation(line: 683, column: 5, scope: !2072)
!2083 = !DILocation(line: 684, column: 9, scope: !2084)
!2084 = distinct !DILexicalBlock(scope: !2072, file: !79, line: 683, column: 15)
!2085 = !DILocation(line: 685, column: 9, scope: !2084)
!2086 = !DILocation(line: 686, column: 9, scope: !2084)
!2087 = !DILocation(line: 687, column: 9, scope: !2084)
!2088 = !DILocation(line: 688, column: 9, scope: !2084)
!2089 = !DILocation(line: 689, column: 9, scope: !2084)
!2090 = !DILocation(line: 690, column: 9, scope: !2084)
!2091 = !DILocation(line: 691, column: 9, scope: !2084)
!2092 = !DILocation(line: 0, scope: !212, inlinedAt: !2093)
!2093 = distinct !DILocation(line: 693, column: 9, scope: !2084)
!2094 = !DILocation(line: 638, column: 5, scope: !212, inlinedAt: !2093)
!2095 = !DILocation(line: 638, column: 24, scope: !212, inlinedAt: !2093, atomGroup: 1, atomRank: 1)
!2096 = distinct !DIAssignID()
!2097 = distinct !DIAssignID()
!2098 = !DILocation(line: 640, column: 22, scope: !212, inlinedAt: !2093)
!2099 = !DILocation(line: 640, column: 35, scope: !212, inlinedAt: !2093)
!2100 = !DILocation(line: 640, column: 15, scope: !212, inlinedAt: !2093)
!2101 = !DILocation(line: 640, column: 15, scope: !212, inlinedAt: !2093, atomGroup: 2, atomRank: 2)
!2102 = !DILocation(line: 640, column: 13, scope: !212, inlinedAt: !2093, atomGroup: 2, atomRank: 1)
!2103 = distinct !DIAssignID()
!2104 = !DILocation(line: 641, column: 30, scope: !212, inlinedAt: !2093)
!2105 = !DILocation(line: 641, column: 30, scope: !212, inlinedAt: !2093, atomGroup: 3, atomRank: 2)
!2106 = !DILocation(line: 641, column: 15, scope: !212, inlinedAt: !2093, atomGroup: 3, atomRank: 1)
!2107 = distinct !DIAssignID()
!2108 = !DILocation(line: 642, column: 27, scope: !212, inlinedAt: !2093)
!2109 = !DILocation(line: 642, column: 27, scope: !212, inlinedAt: !2093, atomGroup: 4, atomRank: 2)
!2110 = !DILocation(line: 642, column: 12, scope: !212, inlinedAt: !2093, atomGroup: 4, atomRank: 1)
!2111 = distinct !DIAssignID()
!2112 = !DILocation(line: 643, column: 28, scope: !212, inlinedAt: !2093)
!2113 = !DILocation(line: 643, column: 28, scope: !212, inlinedAt: !2093, atomGroup: 5, atomRank: 2)
!2114 = !DILocation(line: 643, column: 13, scope: !212, inlinedAt: !2093, atomGroup: 5, atomRank: 1)
!2115 = distinct !DIAssignID()
!2116 = !DILocation(line: 644, column: 33, scope: !212, inlinedAt: !2093)
!2117 = !DILocation(line: 644, column: 33, scope: !212, inlinedAt: !2093, atomGroup: 6, atomRank: 2)
!2118 = !DILocation(line: 644, column: 12, scope: !212, inlinedAt: !2093, atomGroup: 6, atomRank: 1)
!2119 = distinct !DIAssignID()
!2120 = !DILocation(line: 645, column: 47, scope: !212, inlinedAt: !2093, atomGroup: 8, atomRank: 1)
!2121 = !DILocation(line: 645, column: 19, scope: !212, inlinedAt: !2093, atomGroup: 7, atomRank: 1)
!2122 = distinct !DIAssignID()
!2123 = !DILocation(line: 646, column: 29, scope: !212, inlinedAt: !2093)
!2124 = !DILocation(line: 646, column: 29, scope: !212, inlinedAt: !2093, atomGroup: 10, atomRank: 2)
!2125 = !DILocation(line: 646, column: 14, scope: !212, inlinedAt: !2093, atomGroup: 10, atomRank: 1)
!2126 = distinct !DIAssignID()
!2127 = distinct !DIAssignID()
!2128 = !DILocation(line: 648, column: 13, scope: !212, inlinedAt: !2093, atomGroup: 12, atomRank: 1)
!2129 = distinct !DIAssignID()
!2130 = !DILocation(line: 649, column: 28, scope: !212, inlinedAt: !2093)
!2131 = !DILocation(line: 649, column: 34, scope: !212, inlinedAt: !2093)
!2132 = !DILocation(line: 649, column: 40, scope: !212, inlinedAt: !2093, atomGroup: 13, atomRank: 2)
!2133 = !DILocation(line: 649, column: 13, scope: !212, inlinedAt: !2093, atomGroup: 13, atomRank: 1)
!2134 = distinct !DIAssignID()
!2135 = !DILocation(line: 650, column: 36, scope: !212, inlinedAt: !2093)
!2136 = !DILocation(line: 650, column: 36, scope: !212, inlinedAt: !2093, atomGroup: 14, atomRank: 2)
!2137 = !DILocation(line: 650, column: 15, scope: !212, inlinedAt: !2093, atomGroup: 14, atomRank: 1)
!2138 = distinct !DIAssignID()
!2139 = !DILocation(line: 651, column: 15, scope: !212, inlinedAt: !2093)
!2140 = !DILocation(line: 651, column: 26, scope: !212, inlinedAt: !2093)
!2141 = !DILocation(line: 651, column: 26, scope: !212, inlinedAt: !2093, atomGroup: 15, atomRank: 2)
!2142 = !DILocation(line: 651, column: 13, scope: !212, inlinedAt: !2093, atomGroup: 15, atomRank: 1)
!2143 = distinct !DIAssignID()
!2144 = !DILocation(line: 652, column: 36, scope: !212, inlinedAt: !2093)
!2145 = !DILocation(line: 652, column: 36, scope: !212, inlinedAt: !2093, atomGroup: 16, atomRank: 3)
!2146 = !DILocation(line: 652, column: 17, scope: !212, inlinedAt: !2093, atomGroup: 16, atomRank: 2)
!2147 = !DILocation(line: 652, column: 15, scope: !212, inlinedAt: !2093, atomGroup: 16, atomRank: 1)
!2148 = distinct !DIAssignID()
!2149 = !DILocation(line: 652, column: 74, scope: !212, inlinedAt: !2093)
!2150 = !DILocation(line: 652, column: 74, scope: !212, inlinedAt: !2093, atomGroup: 17, atomRank: 3)
!2151 = !DILocation(line: 652, column: 55, scope: !212, inlinedAt: !2093, atomGroup: 17, atomRank: 2)
!2152 = !DILocation(line: 652, column: 53, scope: !212, inlinedAt: !2093, atomGroup: 17, atomRank: 1)
!2153 = distinct !DIAssignID()
!2154 = !DILocation(line: 652, column: 114, scope: !212, inlinedAt: !2093)
!2155 = !DILocation(line: 652, column: 114, scope: !212, inlinedAt: !2093, atomGroup: 18, atomRank: 3)
!2156 = !DILocation(line: 652, column: 95, scope: !212, inlinedAt: !2093, atomGroup: 18, atomRank: 2)
!2157 = !DILocation(line: 652, column: 93, scope: !212, inlinedAt: !2093, atomGroup: 18, atomRank: 1)
!2158 = distinct !DIAssignID()
!2159 = !DILocation(line: 653, column: 9, scope: !2160, inlinedAt: !2093)
!2160 = distinct !DILexicalBlock(scope: !212, file: !79, line: 653, column: 9)
!2161 = !DILocation(line: 653, column: 26, scope: !2160, inlinedAt: !2093, atomGroup: 19, atomRank: 2)
!2162 = !DILocation(line: 653, column: 26, scope: !2160, inlinedAt: !2093, atomGroup: 19, atomRank: 1)
!2163 = !DILocation(line: 653, column: 47, scope: !2160, inlinedAt: !2093)
!2164 = !DILocation(line: 653, column: 60, scope: !2160, inlinedAt: !2093)
!2165 = !DILocation(line: 653, column: 45, scope: !2160, inlinedAt: !2093, atomGroup: 20, atomRank: 2)
!2166 = !DILocation(line: 653, column: 41, scope: !2160, inlinedAt: !2093, atomGroup: 20, atomRank: 1)
!2167 = distinct !DIAssignID()
!2168 = !DILocation(line: 653, column: 32, scope: !2160, inlinedAt: !2093)
!2169 = !DILocation(line: 654, column: 17, scope: !260, inlinedAt: !2093, atomGroup: 21, atomRank: 2)
!2170 = !DILocation(line: 654, column: 17, scope: !260, inlinedAt: !2093, atomGroup: 21, atomRank: 1)
!2171 = !DILocation(line: 655, column: 34, scope: !258, inlinedAt: !2093, atomGroup: 22, atomRank: 2)
!2172 = !DILocation(line: 0, scope: !258, inlinedAt: !2093)
!2173 = !DILocation(line: 655, column: 83, scope: !258, inlinedAt: !2093)
!2174 = !DILocation(line: 655, column: 96, scope: !258, inlinedAt: !2093)
!2175 = !DILocation(line: 655, column: 96, scope: !258, inlinedAt: !2093, atomGroup: 23, atomRank: 2)
!2176 = !DILocation(line: 655, column: 212, scope: !258, inlinedAt: !2093)
!2177 = !DILocalVariable(name: "out", arg: 1, scope: !2178, file: !2179, line: 3, type: !265)
!2178 = distinct !DISubprogram(name: "mission100_line", scope: !2179, file: !2179, line: 3, type: !2180, scopeLine: 3, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2182, keyInstructions: true)
!2179 = !DIFile(filename: "port/include/ultimate_text.inc", directory: "/tmp/bt3")
!2180 = !DISubroutineType(types: !2181)
!2181 = !{null, !265, !45, !823, !45}
!2182 = !{!2177, !2183, !2184, !2185, !2186, !2187}
!2183 = !DILocalVariable(name: "capacity", arg: 2, scope: !2178, file: !2179, line: 3, type: !45)
!2184 = !DILocalVariable(name: "table", arg: 3, scope: !2178, file: !2179, line: 3, type: !823)
!2185 = !DILocalVariable(name: "line", arg: 4, scope: !2178, file: !2179, line: 3, type: !45)
!2186 = !DILocalVariable(name: "entries", scope: !2178, file: !2179, line: 4, type: !70)
!2187 = !DILocalVariable(name: "source", scope: !2178, file: !2179, line: 6, type: !71)
!2188 = !DILocation(line: 0, scope: !2178, inlinedAt: !2189)
!2189 = distinct !DILocation(line: 655, column: 180, scope: !258, inlinedAt: !2093)
!2190 = !DILocation(line: 5, column: 9, scope: !2191, inlinedAt: !2189, atomGroup: 2, atomRank: 2)
!2191 = distinct !DILexicalBlock(scope: !2178, file: !2179, line: 5, column: 8)
!2192 = !DILocation(line: 5, column: 14, scope: !2191, inlinedAt: !2189, atomGroup: 2, atomRank: 1)
!2193 = !DILocation(line: 5, column: 39, scope: !2191, inlinedAt: !2189)
!2194 = !DILocation(line: 5, column: 44, scope: !2191, inlinedAt: !2189)
!2195 = !DILocation(line: 5, column: 54, scope: !2191, inlinedAt: !2189)
!2196 = !DILocation(line: 5, column: 42, scope: !2191, inlinedAt: !2189, atomGroup: 4, atomRank: 2)
!2197 = !DILocation(line: 5, column: 22, scope: !2191, inlinedAt: !2189, atomGroup: 4, atomRank: 1)
!2198 = !DILocation(line: 6, column: 56, scope: !2178, inlinedAt: !2189)
!2199 = !DILocation(line: 6, column: 89, scope: !2178, inlinedAt: !2189)
!2200 = !DILocation(line: 6, column: 52, scope: !2178, inlinedAt: !2189)
!2201 = !DILocation(line: 6, column: 52, scope: !2178, inlinedAt: !2189, atomGroup: 6, atomRank: 2)
!2202 = !DILocation(line: 7, column: 8, scope: !2203, inlinedAt: !2189)
!2203 = distinct !DILexicalBlock(scope: !2178, file: !2179, line: 7, column: 8)
!2204 = !DILocation(line: 7, column: 15, scope: !2203, inlinedAt: !2189, atomGroup: 7, atomRank: 2)
!2205 = !DILocation(line: 7, column: 15, scope: !2203, inlinedAt: !2189, atomGroup: 7, atomRank: 1)
!2206 = !DILocation(line: 7, column: 24, scope: !2203, inlinedAt: !2189)
!2207 = !DILocation(line: 657, column: 11, scope: !270, inlinedAt: !2093)
!2208 = !DILocation(line: 657, column: 16, scope: !270, inlinedAt: !2093, atomGroup: 26, atomRank: 2)
!2209 = !DILocation(line: 657, column: 16, scope: !270, inlinedAt: !2093, atomGroup: 26, atomRank: 1)
!2210 = !DILocation(line: 664, column: 43, scope: !268, inlinedAt: !2093)
!2211 = !DILocation(line: 664, column: 47, scope: !268, inlinedAt: !2093)
!2212 = !DILocation(line: 664, column: 53, scope: !268, inlinedAt: !2093)
!2213 = !DILocation(line: 664, column: 72, scope: !268, inlinedAt: !2093)
!2214 = !DILocation(line: 664, column: 51, scope: !268, inlinedAt: !2093)
!2215 = !DILocation(line: 664, column: 9, scope: !269, inlinedAt: !2093, atomGroup: 37, atomRank: 1)
!2216 = !DILocation(line: 658, column: 19, scope: !2217, inlinedAt: !2093)
!2217 = distinct !DILexicalBlock(scope: !270, file: !79, line: 657, column: 22)
!2218 = !DILocation(line: 658, column: 38, scope: !2217, inlinedAt: !2093)
!2219 = !DILocation(line: 658, column: 38, scope: !2217, inlinedAt: !2093, atomGroup: 27, atomRank: 2)
!2220 = !DILocation(line: 658, column: 17, scope: !2217, inlinedAt: !2093, atomGroup: 27, atomRank: 1)
!2221 = distinct !DIAssignID()
!2222 = !DILocation(line: 659, column: 33, scope: !2223, inlinedAt: !2093, atomGroup: 163, atomRank: 1)
!2223 = distinct !DILexicalBlock(scope: !2217, file: !79, line: 659, column: 9)
!2224 = !DILocation(line: 659, column: 9, scope: !2217, inlinedAt: !2093, atomGroup: 164, atomRank: 1)
!2225 = !DILocation(line: 660, column: 53, scope: !2226, inlinedAt: !2093, atomGroup: 31, atomRank: 2)
!2226 = distinct !DILexicalBlock(scope: !2223, file: !79, line: 659, column: 48)
!2227 = !DILocation(line: 660, column: 24, scope: !2226, inlinedAt: !2093, atomGroup: 31, atomRank: 1)
!2228 = !DILocation(line: 661, column: 54, scope: !2226, inlinedAt: !2093)
!2229 = !DILocation(line: 661, column: 61, scope: !2226, inlinedAt: !2093, atomGroup: 32, atomRank: 2)
!2230 = !DILocation(line: 661, column: 25, scope: !2226, inlinedAt: !2093, atomGroup: 32, atomRank: 1)
!2231 = !DILocation(line: 659, column: 33, scope: !2223, inlinedAt: !2093, atomGroup: 29, atomRank: 1)
!2232 = !DILocation(line: 659, column: 9, scope: !2217, inlinedAt: !2093, atomGroup: 30, atomRank: 1)
!2233 = distinct !{!2233, !2234, !2235}
!2234 = !DILocation(line: 659, column: 9, scope: !2217, inlinedAt: !2093)
!2235 = !DILocation(line: 662, column: 9, scope: !2217, inlinedAt: !2093)
!2236 = !DILocation(line: 660, column: 26, scope: !2226, inlinedAt: !2093)
!2237 = !DILocation(line: 660, column: 53, scope: !2226, inlinedAt: !2093, atomGroup: 195, atomRank: 2)
!2238 = !DILocation(line: 660, column: 24, scope: !2226, inlinedAt: !2093, atomGroup: 195, atomRank: 1)
!2239 = !DILocation(line: 661, column: 61, scope: !2226, inlinedAt: !2093, atomGroup: 196, atomRank: 2)
!2240 = !DILocation(line: 661, column: 25, scope: !2226, inlinedAt: !2093, atomGroup: 196, atomRank: 1)
!2241 = !DILocation(line: 659, column: 33, scope: !2223, inlinedAt: !2093, atomGroup: 198, atomRank: 1)
!2242 = !DILocation(line: 659, column: 9, scope: !2217, inlinedAt: !2093, atomGroup: 199, atomRank: 1)
!2243 = !DILocation(line: 660, column: 53, scope: !2226, inlinedAt: !2093, atomGroup: 200, atomRank: 2)
!2244 = !DILocation(line: 660, column: 24, scope: !2226, inlinedAt: !2093, atomGroup: 200, atomRank: 1)
!2245 = !DILocation(line: 661, column: 61, scope: !2226, inlinedAt: !2093, atomGroup: 201, atomRank: 2)
!2246 = !DILocation(line: 661, column: 25, scope: !2226, inlinedAt: !2093, atomGroup: 201, atomRank: 1)
!2247 = !DILocation(line: 659, column: 33, scope: !2223, inlinedAt: !2093, atomGroup: 203, atomRank: 1)
!2248 = !DILocation(line: 659, column: 9, scope: !2217, inlinedAt: !2093, atomGroup: 204, atomRank: 1)
!2249 = !DILocation(line: 660, column: 53, scope: !2226, inlinedAt: !2093, atomGroup: 205, atomRank: 2)
!2250 = !DILocation(line: 660, column: 24, scope: !2226, inlinedAt: !2093, atomGroup: 205, atomRank: 1)
!2251 = !DILocation(line: 661, column: 61, scope: !2226, inlinedAt: !2093, atomGroup: 206, atomRank: 2)
!2252 = !DILocation(line: 661, column: 25, scope: !2226, inlinedAt: !2093, atomGroup: 206, atomRank: 1)
!2253 = !DILocation(line: 659, column: 9, scope: !2217, inlinedAt: !2093, atomGroup: 209, atomRank: 1)
!2254 = !DILocation(line: 0, scope: !267, inlinedAt: !2093)
!2255 = !DILocation(line: 667, column: 73, scope: !267, inlinedAt: !2093)
!2256 = !DILocation(line: 667, column: 60, scope: !267, inlinedAt: !2093)
!2257 = !DILocation(line: 667, column: 98, scope: !267, inlinedAt: !2093)
!2258 = !DILocation(line: 667, column: 79, scope: !267, inlinedAt: !2093)
!2259 = !DILocation(line: 667, column: 111, scope: !267, inlinedAt: !2093)
!2260 = !DILocation(line: 0, scope: !2178, inlinedAt: !2261)
!2261 = distinct !DILocation(line: 667, column: 13, scope: !267, inlinedAt: !2093)
!2262 = !DILocation(line: 5, column: 9, scope: !2191, inlinedAt: !2261, atomGroup: 2, atomRank: 2)
!2263 = !DILocation(line: 5, column: 14, scope: !2191, inlinedAt: !2261, atomGroup: 2, atomRank: 1)
!2264 = !DILocation(line: 5, column: 39, scope: !2191, inlinedAt: !2261)
!2265 = !DILocation(line: 5, column: 44, scope: !2191, inlinedAt: !2261)
!2266 = !DILocation(line: 5, column: 54, scope: !2191, inlinedAt: !2261)
!2267 = !DILocation(line: 5, column: 42, scope: !2191, inlinedAt: !2261, atomGroup: 4, atomRank: 2)
!2268 = !DILocation(line: 5, column: 22, scope: !2191, inlinedAt: !2261, atomGroup: 4, atomRank: 1)
!2269 = !DILocation(line: 6, column: 56, scope: !2178, inlinedAt: !2261)
!2270 = !DILocation(line: 6, column: 89, scope: !2178, inlinedAt: !2261)
!2271 = !DILocation(line: 6, column: 52, scope: !2178, inlinedAt: !2261)
!2272 = !DILocation(line: 6, column: 52, scope: !2178, inlinedAt: !2261, atomGroup: 6, atomRank: 2)
!2273 = !DILocation(line: 7, column: 8, scope: !2203, inlinedAt: !2261)
!2274 = !DILocation(line: 7, column: 15, scope: !2203, inlinedAt: !2261, atomGroup: 7, atomRank: 2)
!2275 = !DILocation(line: 7, column: 15, scope: !2203, inlinedAt: !2261, atomGroup: 7, atomRank: 1)
!2276 = !DILocation(line: 7, column: 24, scope: !2203, inlinedAt: !2261)
!2277 = !DILocation(line: 668, column: 27, scope: !267, inlinedAt: !2093)
!2278 = !DILocation(line: 664, column: 33, scope: !268, inlinedAt: !2093)
!2279 = !DILocation(line: 668, column: 59, scope: !267, inlinedAt: !2093)
!2280 = !DILocation(line: 668, column: 66, scope: !267, inlinedAt: !2093, atomGroup: 39, atomRank: 2)
!2281 = !DILocation(line: 668, column: 25, scope: !267, inlinedAt: !2093, atomGroup: 39, atomRank: 1)
!2282 = !DILocation(line: 669, column: 13, scope: !267, inlinedAt: !2093)
!2283 = !DILocation(line: 669, column: 13, scope: !267, inlinedAt: !2093, atomGroup: 40, atomRank: 2)
!2284 = !DILocation(line: 669, column: 13, scope: !267, inlinedAt: !2093, atomGroup: 40, atomRank: 1)
!2285 = distinct !DIAssignID()
!2286 = !DILocation(line: 664, column: 9, scope: !269, inlinedAt: !2093, atomGroup: 165, atomRank: 1)
!2287 = !DILocation(line: 5, column: 9, scope: !2191, inlinedAt: !2261, atomGroup: 166, atomRank: 2)
!2288 = !DILocation(line: 5, column: 14, scope: !2191, inlinedAt: !2261, atomGroup: 166, atomRank: 1)
!2289 = !DILocation(line: 5, column: 42, scope: !2191, inlinedAt: !2261, atomGroup: 167, atomRank: 2)
!2290 = !DILocation(line: 5, column: 22, scope: !2191, inlinedAt: !2261, atomGroup: 167, atomRank: 1)
!2291 = !DILocation(line: 6, column: 52, scope: !2178, inlinedAt: !2261, atomGroup: 168, atomRank: 2)
!2292 = !DILocation(line: 7, column: 15, scope: !2203, inlinedAt: !2261, atomGroup: 169, atomRank: 2)
!2293 = !DILocation(line: 7, column: 15, scope: !2203, inlinedAt: !2261, atomGroup: 169, atomRank: 1)
!2294 = !DILocation(line: 668, column: 66, scope: !267, inlinedAt: !2093, atomGroup: 170, atomRank: 2)
!2295 = !DILocation(line: 668, column: 25, scope: !267, inlinedAt: !2093, atomGroup: 170, atomRank: 1)
!2296 = !DILocation(line: 669, column: 13, scope: !267, inlinedAt: !2093, atomGroup: 171, atomRank: 2)
!2297 = !DILocation(line: 669, column: 13, scope: !267, inlinedAt: !2093, atomGroup: 171, atomRank: 1)
!2298 = !DILocation(line: 664, column: 9, scope: !269, inlinedAt: !2093, atomGroup: 174, atomRank: 1)
!2299 = !DILocation(line: 5, column: 9, scope: !2191, inlinedAt: !2261, atomGroup: 175, atomRank: 2)
!2300 = !DILocation(line: 5, column: 14, scope: !2191, inlinedAt: !2261, atomGroup: 175, atomRank: 1)
!2301 = !DILocation(line: 5, column: 42, scope: !2191, inlinedAt: !2261, atomGroup: 176, atomRank: 2)
!2302 = !DILocation(line: 5, column: 22, scope: !2191, inlinedAt: !2261, atomGroup: 176, atomRank: 1)
!2303 = !DILocation(line: 6, column: 52, scope: !2178, inlinedAt: !2261, atomGroup: 177, atomRank: 2)
!2304 = !DILocation(line: 7, column: 15, scope: !2203, inlinedAt: !2261, atomGroup: 178, atomRank: 2)
!2305 = !DILocation(line: 7, column: 15, scope: !2203, inlinedAt: !2261, atomGroup: 178, atomRank: 1)
!2306 = !DILocation(line: 668, column: 66, scope: !267, inlinedAt: !2093, atomGroup: 179, atomRank: 2)
!2307 = !DILocation(line: 668, column: 25, scope: !267, inlinedAt: !2093, atomGroup: 179, atomRank: 1)
!2308 = !DILocation(line: 669, column: 13, scope: !267, inlinedAt: !2093, atomGroup: 180, atomRank: 2)
!2309 = !DILocation(line: 669, column: 13, scope: !267, inlinedAt: !2093, atomGroup: 180, atomRank: 1)
!2310 = !DILocation(line: 664, column: 27, scope: !268, inlinedAt: !2093, atomGroup: 182, atomRank: 1)
!2311 = !DILocalVariable(name: "v", arg: 1, scope: !2312, file: !2313, line: 7, type: !2316)
!2312 = distinct !DISubprogram(name: "ultimate_result_opponents", scope: !2313, file: !2313, line: 7, type: !2314, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2317, keyInstructions: true)
!2313 = !DIFile(filename: "port/include/ultimate_result_publish.inc", directory: "/tmp/bt3")
!2314 = !DISubroutineType(types: !2315)
!2315 = !{null, !2316}
!2316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !217, size: 64)
!2317 = !{!2311, !2318, !2319}
!2318 = !DILocalVariable(name: "i", scope: !2312, file: !2313, line: 8, type: !44)
!2319 = !DILocalVariable(name: "chara", scope: !2320, file: !2313, line: 12, type: !44)
!2320 = distinct !DILexicalBlock(scope: !2321, file: !2313, line: 11, column: 65)
!2321 = distinct !DILexicalBlock(scope: !2312, file: !2313, line: 11, column: 5)
!2322 = !DILocation(line: 0, scope: !2312, inlinedAt: !2323)
!2323 = distinct !DILocation(line: 672, column: 5, scope: !212, inlinedAt: !2093)
!2324 = !DILocation(line: 9, column: 12, scope: !2325, inlinedAt: !2323)
!2325 = distinct !DILexicalBlock(scope: !2312, file: !2313, line: 9, column: 9)
!2326 = !DILocation(line: 9, column: 20, scope: !2325, inlinedAt: !2323, atomGroup: 1, atomRank: 2)
!2327 = !DILocation(line: 9, column: 20, scope: !2325, inlinedAt: !2323, atomGroup: 1, atomRank: 1)
!2328 = !DILocation(line: 11, column: 21, scope: !2321, inlinedAt: !2323)
!2329 = !DILocation(line: 11, column: 19, scope: !2321, inlinedAt: !2323, atomGroup: 160, atomRank: 2)
!2330 = !DILocation(line: 11, column: 5, scope: !2312, inlinedAt: !2323, atomGroup: 161, atomRank: 1)
!2331 = !DILocation(line: 12, column: 21, scope: !2320, inlinedAt: !2323, atomGroup: 6, atomRank: 2)
!2332 = !DILocation(line: 0, scope: !2320, inlinedAt: !2323)
!2333 = !DILocation(line: 13, column: 19, scope: !2334, inlinedAt: !2323, atomGroup: 7, atomRank: 2)
!2334 = distinct !DILexicalBlock(scope: !2320, file: !2313, line: 13, column: 13)
!2335 = !DILocation(line: 13, column: 24, scope: !2334, inlinedAt: !2323, atomGroup: 7, atomRank: 1)
!2336 = !DILocation(line: 14, column: 24, scope: !2337, inlinedAt: !2323)
!2337 = distinct !DILexicalBlock(scope: !2334, file: !2313, line: 13, column: 41)
!2338 = !DILocation(line: 14, column: 13, scope: !2337, inlinedAt: !2323)
!2339 = !DILocation(line: 14, column: 34, scope: !2337, inlinedAt: !2323, atomGroup: 9, atomRank: 1)
!2340 = !DILocation(line: 15, column: 42, scope: !2337, inlinedAt: !2323, atomGroup: 10, atomRank: 2)
!2341 = !DILocation(line: 15, column: 36, scope: !2337, inlinedAt: !2323)
!2342 = !DILocation(line: 15, column: 36, scope: !2337, inlinedAt: !2323, atomGroup: 11, atomRank: 2)
!2343 = !DILocation(line: 15, column: 36, scope: !2337, inlinedAt: !2323, atomGroup: 11, atomRank: 1)
!2344 = distinct !DIAssignID()
!2345 = !DILocation(line: 15, column: 13, scope: !2337, inlinedAt: !2323)
!2346 = !DILocation(line: 15, column: 40, scope: !2337, inlinedAt: !2323, atomGroup: 10, atomRank: 1)
!2347 = !DILocation(line: 16, column: 9, scope: !2337, inlinedAt: !2323)
!2348 = !DILocation(line: 11, column: 60, scope: !2321, inlinedAt: !2323, atomGroup: 12, atomRank: 2)
!2349 = !DILocation(line: 11, column: 19, scope: !2321, inlinedAt: !2323, atomGroup: 4, atomRank: 2)
!2350 = !DILocation(line: 11, column: 50, scope: !2321, inlinedAt: !2323, atomGroup: 4, atomRank: 1)
!2351 = !DILocation(line: 11, column: 5, scope: !2312, inlinedAt: !2323, atomGroup: 5, atomRank: 1)
!2352 = distinct !{!2352, !2353, !2354}
!2353 = !DILocation(line: 11, column: 5, scope: !2312, inlinedAt: !2323)
!2354 = !DILocation(line: 17, column: 5, scope: !2312, inlinedAt: !2323)
!2355 = !DILocation(line: 673, column: 5, scope: !212, inlinedAt: !2093)
!2356 = !DILocation(line: 674, column: 1, scope: !212, inlinedAt: !2093)
!2357 = !DILocation(line: 694, column: 64, scope: !2084)
!2358 = !DILocation(line: 694, column: 53, scope: !2084)
!2359 = !DILocation(line: 694, column: 9, scope: !2084)
!2360 = !DILocation(line: 696, column: 9, scope: !2084)
!2361 = !DILocation(line: 697, column: 9, scope: !2084)
!2362 = !DILocation(line: 698, column: 9, scope: !2084)
!2363 = !DILocation(line: 699, column: 13, scope: !2364)
!2364 = distinct !DILexicalBlock(scope: !2084, file: !79, line: 699, column: 13)
!2365 = !DILocation(line: 699, column: 13, scope: !2364, atomGroup: 2, atomRank: 2)
!2366 = !DILocation(line: 699, column: 13, scope: !2364, atomGroup: 2, atomRank: 1)
!2367 = !DILocation(line: 700, column: 19, scope: !2368)
!2368 = distinct !DILexicalBlock(scope: !2369, file: !79, line: 700, column: 17)
!2369 = distinct !DILexicalBlock(scope: !2364, file: !79, line: 699, column: 35)
!2370 = !DILocation(line: 700, column: 32, scope: !2368)
!2371 = !DILocation(line: 700, column: 38, scope: !2368)
!2372 = !DILocation(line: 700, column: 38, scope: !2368, atomGroup: 3, atomRank: 2)
!2373 = !DILocation(line: 700, column: 43, scope: !2368, atomGroup: 3, atomRank: 1)
!2374 = !DILocation(line: 700, column: 69, scope: !2368)
!2375 = !DILocation(line: 700, column: 75, scope: !2368)
!2376 = !DILocation(line: 700, column: 75, scope: !2368, atomGroup: 4, atomRank: 2)
!2377 = !DILocation(line: 700, column: 43, scope: !2368, atomGroup: 4, atomRank: 1)
!2378 = !DILocation(line: 701, column: 36, scope: !2379, atomGroup: 5, atomRank: 2)
!2379 = distinct !DILexicalBlock(scope: !2368, file: !79, line: 700, column: 81)
!2380 = !DILocation(line: 701, column: 36, scope: !2379, atomGroup: 5, atomRank: 1)
!2381 = !DILocation(line: 702, column: 13, scope: !2379)
!2382 = !DILocation(line: 704, column: 13, scope: !2383)
!2383 = distinct !DILexicalBlock(scope: !2084, file: !79, line: 704, column: 13)
!2384 = !DILocation(line: 704, column: 13, scope: !2383, atomGroup: 6, atomRank: 2)
!2385 = !DILocation(line: 704, column: 13, scope: !2383, atomGroup: 6, atomRank: 1)
!2386 = !DILocation(line: 705, column: 13, scope: !2387)
!2387 = distinct !DILexicalBlock(scope: !2383, file: !79, line: 704, column: 38)
!2388 = !DILocation(line: 706, column: 13, scope: !2387)
!2389 = !DILocation(line: 707, column: 13, scope: !2387, atomGroup: 7, atomRank: 1)
!2390 = !DILocation(line: 709, column: 13, scope: !2391)
!2391 = distinct !DILexicalBlock(scope: !2084, file: !79, line: 709, column: 13)
!2392 = !DILocation(line: 709, column: 13, scope: !2391, atomGroup: 8, atomRank: 2)
!2393 = !DILocation(line: 709, column: 13, scope: !2391, atomGroup: 8, atomRank: 1)
!2394 = !DILocation(line: 712, column: 13, scope: !2395)
!2395 = distinct !DILexicalBlock(scope: !2084, file: !79, line: 712, column: 13)
!2396 = !DILocation(line: 712, column: 26, scope: !2395)
!2397 = !DILocation(line: 712, column: 32, scope: !2395)
!2398 = !DILocation(line: 712, column: 32, scope: !2395, atomGroup: 10, atomRank: 2)
!2399 = !DILocation(line: 712, column: 32, scope: !2395, atomGroup: 10, atomRank: 1)
!2400 = !DILocation(line: 713, column: 30, scope: !2401)
!2401 = distinct !DILexicalBlock(scope: !2402, file: !79, line: 713, column: 17)
!2402 = distinct !DILexicalBlock(scope: !2395, file: !79, line: 712, column: 37)
!2403 = !DILocation(line: 713, column: 36, scope: !2401, atomGroup: 11, atomRank: 2)
!2404 = !DILocation(line: 713, column: 36, scope: !2401, atomGroup: 11, atomRank: 1)
!2405 = !DILocation(line: 714, column: 17, scope: !2406)
!2406 = distinct !DILexicalBlock(scope: !2401, file: !79, line: 713, column: 42)
!2407 = !DILocation(line: 715, column: 13, scope: !2406)
!2408 = !DILocation(line: 716, column: 33, scope: !2409)
!2409 = distinct !DILexicalBlock(scope: !2395, file: !79, line: 716, column: 20)
!2410 = !DILocation(line: 716, column: 38, scope: !2409, atomGroup: 12, atomRank: 2)
!2411 = !DILocation(line: 716, column: 38, scope: !2409, atomGroup: 12, atomRank: 1)
!2412 = !DILocation(line: 717, column: 13, scope: !2413)
!2413 = distinct !DILexicalBlock(scope: !2409, file: !79, line: 716, column: 44)
!2414 = !DILocation(line: 718, column: 9, scope: !2413)
!2415 = !DILocation(line: 721, column: 5, scope: !2072)
!2416 = !DILocation(line: 722, column: 5, scope: !2072)
!2417 = !DILocation(line: 127, column: 5, scope: !876, inlinedAt: !2418)
!2418 = distinct !DILocation(line: 724, column: 5, scope: !2072)
!2419 = !DILocation(line: 0, scope: !876, inlinedAt: !2418)
!2420 = !DILocation(line: 129, column: 24, scope: !882, inlinedAt: !2418)
!2421 = !DILocation(line: 129, column: 37, scope: !882, inlinedAt: !2418)
!2422 = !DILocation(line: 129, column: 23, scope: !882, inlinedAt: !2418)
!2423 = !DILocation(line: 129, column: 9, scope: !882, inlinedAt: !2418)
!2424 = !DILocation(line: 131, column: 9, scope: !888, inlinedAt: !2418)
!2425 = !DILocation(line: 131, column: 22, scope: !888, inlinedAt: !2418)
!2426 = !DILocation(line: 131, column: 26, scope: !888, inlinedAt: !2418, atomGroup: 6, atomRank: 2)
!2427 = !DILocation(line: 131, column: 26, scope: !888, inlinedAt: !2418, atomGroup: 6, atomRank: 1)
!2428 = !DILocation(line: 132, column: 19, scope: !893, inlinedAt: !2418)
!2429 = !DILocation(line: 132, column: 9, scope: !893, inlinedAt: !2418)
!2430 = !DILocation(line: 133, column: 9, scope: !893, inlinedAt: !2418)
!2431 = !DILocation(line: 133, column: 22, scope: !893, inlinedAt: !2418)
!2432 = !DILocation(line: 133, column: 26, scope: !893, inlinedAt: !2418, atomGroup: 7, atomRank: 1)
!2433 = !DILocation(line: 135, column: 9, scope: !899, inlinedAt: !2418)
!2434 = !DILocation(line: 134, column: 5, scope: !893, inlinedAt: !2418)
!2435 = !DILocation(line: 135, column: 21, scope: !899, inlinedAt: !2418, atomGroup: 8, atomRank: 2)
!2436 = !DILocation(line: 135, column: 21, scope: !899, inlinedAt: !2418, atomGroup: 8, atomRank: 1)
!2437 = !DILocation(line: 136, column: 19, scope: !904, inlinedAt: !2418)
!2438 = !DILocation(line: 136, column: 9, scope: !904, inlinedAt: !2418)
!2439 = !DILocation(line: 137, column: 21, scope: !904, inlinedAt: !2418, atomGroup: 9, atomRank: 1)
!2440 = !DILocation(line: 138, column: 5, scope: !904, inlinedAt: !2418)
!2441 = !DILocation(line: 725, column: 5, scope: !2072)
!2442 = !DILocation(line: 726, column: 5, scope: !2072, atomGroup: 14, atomRank: 1)
!2443 = !DISubprogram(name: "ColorFade_StartIn", scope: !39, file: !39, line: 139, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2444 = !DISubroutineType(types: !2445)
!2445 = !{null, !44, !44, !44, !44}
!2446 = !DISubprogram(name: "Gfx_BeginFrame", scope: !39, file: !39, line: 133, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2447 = !DISubprogram(name: "Pad_Update", scope: !2448, file: !2448, line: 145, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2448 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!2449 = !DISubprogram(name: "Snd_Update", scope: !39, file: !39, line: 131, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2450 = !DISubprogram(name: "ColorFade_Update", scope: !39, file: !39, line: 141, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2451 = !DISubprogram(name: "ColorFade_Draw", scope: !39, file: !39, line: 142, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2452 = !DISubprogram(name: "Port_UltimateDeckPublish", scope: !6, file: !6, line: 50, type: !2453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2453 = !DISubroutineType(types: !2454)
!2454 = !{null, !5, !45}
!2455 = !DISubprogram(name: "Gfx_EndFrame", scope: !39, file: !39, line: 134, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2456 = !DISubprogram(name: "Dma_Flush", scope: !39, file: !39, line: 135, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2457 = !DISubprogram(name: "File_Stub264D90", scope: !39, file: !39, line: 137, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2458 = !DISubprogram(name: "ColorFade_IsInDone", scope: !39, file: !39, line: 143, type: !842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2459 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !39, file: !39, line: 145, type: !842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2460 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !39, file: !39, line: 129, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2461 = !DISubprogram(name: "Voice_FadeOutStep", scope: !39, file: !39, line: 128, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2462 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !39, file: !39, line: 144, type: !842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2463 = !DISubprogram(name: "ColorFade_StartOut", scope: !39, file: !39, line: 140, type: !2444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2464 = !DISubprogram(name: "Port_UltimateResult", scope: !6, file: !6, line: 48, type: !2465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2465 = !DISubroutineType(types: !2466)
!2466 = !{null, !2467}
!2467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2468, size: 64)
!2468 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !217)
!2469 = !DISubprogram(name: "Dma_ResetBuffers", scope: !39, file: !39, line: 136, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2470 = !DISubprogram(name: "PortA11y_Utf8", scope: !2179, file: !2179, line: 2, type: !2471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2471 = !DISubroutineType(types: !2472)
!2472 = !{!45, !265, !45, !71}
!2473 = !DISubprogram(name: "BattleSide_GetMemberCount", scope: !2313, file: !2313, line: 3, type: !874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2474 = !DISubprogram(name: "BattleSide_GetMemberChara", scope: !2313, file: !2313, line: 4, type: !2475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2475 = !DISubroutineType(types: !2476)
!2476 = !{!44, !44, !44}
!2477 = !DISubprogram(name: "BattleSide_GetMemberCostume", scope: !2313, file: !2313, line: 5, type: !2475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

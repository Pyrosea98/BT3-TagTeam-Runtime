; ModuleID = '/src/src/menu/menu_k_e.c'
source_filename = "/src/src/menu/menu_k_e.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.BrkEntrant = type { i16, i16, i32, i32, i32, i32, float, [8 x i16] }
%struct.TourMatch = type { i16, [2 x i16], i16, i16, i16, i16, i16 }
%struct.MTextBox = type { [140 x i8] }

@.str = private unnamed_addr constant [20 x i8] c"mc_menu_title_plate\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [21 x i8] c"mc_menu_title_text02\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [30 x i8] c"mc_victory_lose_result_text01\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [17 x i8] c"mc_victory_plate\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [21 x i8] c"mc_menu_victory_text\00", align 1, !dbg !22
@gProgress = external local_unnamed_addr global i32, align 4
@.str.5 = private unnamed_addr constant [19 x i8] c"mc_guide_tenkaichi\00", align 1, !dbg !24
@.str.6 = private unnamed_addr constant [25 x i8] c"mc_guide_tenkaichi_mouth\00", align 1, !dbg !29
@.str.7 = private unnamed_addr constant [20 x i8] c"mc_guide_satan_s_02\00", align 1, !dbg !34
@.str.8 = private unnamed_addr constant [20 x i8] c"mc_guide_satan_s_01\00", align 1, !dbg !36
@.str.9 = private unnamed_addr constant [24 x i8] c"mc_guide_satan_s_02_eye\00", align 1, !dbg !38
@.str.10 = private unnamed_addr constant [24 x i8] c"mc_guide_satan_s_01_eye\00", align 1, !dbg !43
@.str.11 = private unnamed_addr constant [26 x i8] c"mc_guide_satan_s_02_mouth\00", align 1, !dbg !45
@.str.12 = private unnamed_addr constant [26 x i8] c"mc_guide_satan_s_01_mouth\00", align 1, !dbg !50
@.str.13 = private unnamed_addr constant [17 x i8] c"mc_guide_seru_02\00", align 1, !dbg !52
@.str.14 = private unnamed_addr constant [17 x i8] c"mc_guide_seru_01\00", align 1, !dbg !54
@.str.15 = private unnamed_addr constant [21 x i8] c"mc_guide_ceru_02_eye\00", align 1, !dbg !56
@.str.16 = private unnamed_addr constant [21 x i8] c"mc_guide_ceru_01_eye\00", align 1, !dbg !58
@.str.17 = private unnamed_addr constant [23 x i8] c"mc_guide_ceru_02_mouth\00", align 1, !dbg !60
@.str.18 = private unnamed_addr constant [23 x i8] c"mc_guide_ceru_01_mouth\00", align 1, !dbg !65
@.str.19 = private unnamed_addr constant [15 x i8] c"mc_guide_anoyo\00", align 1, !dbg !67
@.str.20 = private unnamed_addr constant [21 x i8] c"mc_guide_anoyo_mouth\00", align 1, !dbg !72
@.str.21 = private unnamed_addr constant [15 x i8] c"mc_guide_puaru\00", align 1, !dbg !74
@.str.22 = private unnamed_addr constant [17 x i8] c"mc_guide_yamucha\00", align 1, !dbg !76
@.str.23 = private unnamed_addr constant [18 x i8] c"guide_puaru_eye02\00", align 1, !dbg !78
@.str.24 = private unnamed_addr constant [21 x i8] c"mc_guide_puaru_eye01\00", align 1, !dbg !83
@.str.25 = private unnamed_addr constant [21 x i8] c"mc_guide_yamucha_eye\00", align 1, !dbg !85
@.str.26 = private unnamed_addr constant [23 x i8] c"mc_guide_puaru_mouth02\00", align 1, !dbg !87
@.str.27 = private unnamed_addr constant [23 x i8] c"mc_guide_puaru_mouth01\00", align 1, !dbg !89
@.str.28 = private unnamed_addr constant [23 x i8] c"mc_guide_yamucha_mouth\00", align 1, !dbg !91
@.str.29 = private unnamed_addr constant [19 x i8] c"mc_scroll_yazirusi\00", align 1, !dbg !93
@.str.30 = private unnamed_addr constant [14 x i8] c"mc_yajirusi_l\00", align 1, !dbg !95
@.str.31 = private unnamed_addr constant [14 x i8] c"mc_yajirusi_r\00", align 1, !dbg !100
@.str.32 = private unnamed_addr constant [23 x i8] c"mc_tournament_frame_%d\00", align 1, !dbg !102
@.str.33 = private unnamed_addr constant [22 x i8] c"mc_tournament_chara%d\00", align 1, !dbg !104
@.str.34 = private unnamed_addr constant [22 x i8] c"mc_tournament_frame_1\00", align 1, !dbg !109
@.str.35 = private unnamed_addr constant [22 x i8] c"mc_tournament_frame_0\00", align 1, !dbg !111
@.str.36 = private unnamed_addr constant [15 x i8] c"mc_name_text_r\00", align 1, !dbg !113
@.str.37 = private unnamed_addr constant [15 x i8] c"mc_name_text_l\00", align 1, !dbg !115
@.str.38 = private unnamed_addr constant [15 x i8] c"mc_form_text_r\00", align 1, !dbg !117
@.str.39 = private unnamed_addr constant [15 x i8] c"mc_form_text_l\00", align 1, !dbg !119
@.str.40 = private unnamed_addr constant [15 x i8] c"mc_vs_number_r\00", align 1, !dbg !121
@.str.41 = private unnamed_addr constant [15 x i8] c"mc_vs_number_l\00", align 1, !dbg !123
@.str.42 = private unnamed_addr constant [23 x i8] c"mc_victory_or_defeat_r\00", align 1, !dbg !125
@.str.43 = private unnamed_addr constant [23 x i8] c"mc_victory_or_defeat_l\00", align 1, !dbg !127

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bracket_SetupDraw(ptr noundef %0) local_unnamed_addr #0 !dbg !215 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !394
    #dbg_assign(i1 poison, !341, !DIExpression(), !394, ptr %2, !DIExpression(), !395)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !396
    #dbg_assign(i1 poison, !347, !DIExpression(), !396, ptr %3, !DIExpression(), !395)
  %4 = alloca [64 x i8], align 16, !DIAssignID !397
    #dbg_assign(i1 poison, !356, !DIExpression(), !397, ptr %4, !DIExpression(), !395)
    #dbg_value(ptr %0, !340, !DIExpression(), !395)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !398
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !399
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #3, !dbg !400
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !401
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !402
    #dbg_value(ptr addrspace(271) poison, !360, !DIExpression(), !395)
  store i32 0, ptr %3, align 4, !dbg !403, !DIAssignID !404
    #dbg_assign(i32 0, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !404, ptr %3, !DIExpression(), !395)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 6724, !dbg !405
  %8 = load i32, ptr %7, align 4, !dbg !405
  %9 = shl nsw i32 %8, 5, !dbg !406
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !407
  store i32 %9, ptr %10, align 4, !dbg !408, !DIAssignID !409
    #dbg_assign(i32 %9, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !409, ptr %10, !DIExpression(), !395)
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !410
  store i32 256, ptr %11, align 4, !dbg !411, !DIAssignID !412
    #dbg_assign(i32 256, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !412, ptr %11, !DIExpression(), !395)
  %12 = add nsw i32 %9, 32, !dbg !413
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !414
  store i32 %12, ptr %13, align 4, !dbg !415, !DIAssignID !416
    #dbg_assign(i32 %12, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !416, ptr %13, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull %2) #4, !dbg !417
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !418
  store i32 128, ptr %10, align 4, !dbg !419, !DIAssignID !420
    #dbg_assign(i32 128, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !420, ptr %10, !DIExpression(), !395)
  store i32 512, ptr %11, align 4, !dbg !421, !DIAssignID !422
    #dbg_assign(i32 512, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !422, ptr %11, !DIExpression(), !395)
  store i32 0, ptr %3, align 4, !dbg !423, !DIAssignID !424
    #dbg_assign(i32 0, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !424, ptr %3, !DIExpression(), !395)
  store i32 256, ptr %13, align 4, !dbg !425, !DIAssignID !426
    #dbg_assign(i32 256, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !426, ptr %13, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #4, !dbg !427
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !428
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !429
  %15 = load i32, ptr %14, align 4, !dbg !429
  %16 = lshr i32 %15, 6, !dbg !430
  %17 = and i32 %16, 64, !dbg !430
  store i32 %17, ptr %10, align 4, !dbg !431, !DIAssignID !432
    #dbg_assign(i32 %17, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !432, ptr %10, !DIExpression(), !395)
  %18 = add nuw nsw i32 %17, 64, !dbg !433
  store i32 %18, ptr %13, align 4, !dbg !434, !DIAssignID !435
    #dbg_assign(i32 %18, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !435, ptr %13, !DIExpression(), !395)
  store i32 256, ptr %11, align 4, !dbg !436, !DIAssignID !437
    #dbg_assign(i32 256, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !437, ptr %11, !DIExpression(), !395)
  store i32 0, ptr %3, align 4, !dbg !438, !DIAssignID !439
    #dbg_assign(i32 0, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !439, ptr %3, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.4, ptr noundef nonnull %2) #4, !dbg !440
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !441
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !442
  %20 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !443
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 132, !dbg !444
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !445
  switch i32 %22, label %73 [
    i32 0, label %35
    i32 1, label %29
    i32 2, label %23
    i32 3, label %49
    i32 4, label %51
  ], !dbg !446

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 748
    #dbg_value(i32 0, !362, !DIExpression(), !395)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 6744
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 6752
  %27 = load i32, ptr %24, align 4, !dbg !447
  %28 = icmp eq i32 %27, 0, !dbg !448
  br i1 %28, label %43, label %45, !dbg !449

29:                                               ; preds = %1
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 748
    #dbg_value(i32 0, !362, !DIExpression(), !395)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 6744
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 6752
  %33 = load i32, ptr %30, align 4, !dbg !450
  %34 = icmp eq i32 %33, 0, !dbg !451
  br i1 %34, label %37, label %39, !dbg !452

35:                                               ; preds = %1
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.5, ptr noundef nonnull @.str.6, ptr noundef nonnull %2) #4, !dbg !453
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 6752, !dbg !454
  call void @FlashAnim_Talk(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %36, i32 noundef 0) #4, !dbg !455
  br label %73, !dbg !456

37:                                               ; preds = %29
    #dbg_value(ptr addrspace(271) poison, !363, !DIExpression(), !457)
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.10, ptr noundef nonnull %2) #4, !dbg !458
  call void @FlashAnim_Blink(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %31, i32 noundef 0) #4, !dbg !459
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.12, ptr noundef nonnull %2) #4, !dbg !460
  call void @FlashAnim_Talk(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %32, i32 noundef 0) #4, !dbg !461
  %38 = load i32, ptr %30, align 4, !dbg !450
  br label %39, !dbg !462

39:                                               ; preds = %29, %37
  %40 = phi i32 [ %33, %29 ], [ %38, %37 ], !dbg !450
    #dbg_value(i32 1, !362, !DIExpression(), !395)
  %41 = icmp eq i32 %40, 1, !dbg !463
  br i1 %41, label %42, label %73, !dbg !464

42:                                               ; preds = %39
    #dbg_value(ptr addrspace(271) poison, !363, !DIExpression(), !457)
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.7, ptr noundef nonnull @.str.9, ptr noundef nonnull %2) #4, !dbg !458
  call void @FlashAnim_Blink(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %31, i32 noundef 0) #4, !dbg !459
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.7, ptr noundef nonnull @.str.11, ptr noundef nonnull %2) #4, !dbg !460
  call void @FlashAnim_Talk(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %32, i32 noundef 0) #4, !dbg !461
  br label %73, !dbg !462

43:                                               ; preds = %23
    #dbg_value(ptr addrspace(271) poison, !370, !DIExpression(), !465)
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.14, ptr noundef nonnull @.str.16, ptr noundef nonnull %2) #4, !dbg !466
  call void @FlashAnim_Blink(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %25, i32 noundef 0) #4, !dbg !467
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.14, ptr noundef nonnull @.str.18, ptr noundef nonnull %2) #4, !dbg !468
  call void @FlashAnim_Talk(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %26, i32 noundef 0) #4, !dbg !469
  %44 = load i32, ptr %24, align 4, !dbg !447
  br label %45, !dbg !470

45:                                               ; preds = %23, %43
  %46 = phi i32 [ %27, %23 ], [ %44, %43 ], !dbg !447
    #dbg_value(i32 1, !362, !DIExpression(), !395)
  %47 = icmp eq i32 %46, 1, !dbg !471
  br i1 %47, label %48, label %73, !dbg !472

48:                                               ; preds = %45
    #dbg_value(ptr addrspace(271) poison, !370, !DIExpression(), !465)
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.13, ptr noundef nonnull @.str.15, ptr noundef nonnull %2) #4, !dbg !466
  call void @FlashAnim_Blink(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %25, i32 noundef 0) #4, !dbg !467
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.13, ptr noundef nonnull @.str.17, ptr noundef nonnull %2) #4, !dbg !468
  call void @FlashAnim_Talk(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %26, i32 noundef 0) #4, !dbg !469
  br label %73, !dbg !470

49:                                               ; preds = %1
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.19, ptr noundef nonnull @.str.20, ptr noundef nonnull %2) #4, !dbg !473
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 6752, !dbg !474
  call void @FlashAnim_Talk(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %50, i32 noundef 0) #4, !dbg !475
  br label %73, !dbg !476

51:                                               ; preds = %1
    #dbg_value(i32 0, !362, !DIExpression(), !395)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 748
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 752
    #dbg_value(i64 0, !362, !DIExpression(), !395)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 6744
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.22, ptr noundef nonnull @.str.25, ptr noundef nonnull %2) #4, !dbg !477
  call void @FlashAnim_Blink(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %54, i32 noundef 0) #4, !dbg !480
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.22, ptr noundef nonnull @.str.28, ptr noundef nonnull %2) #4, !dbg !481
  %55 = load i32, ptr %53, align 4, !dbg !482
  %56 = icmp eq i32 %55, 0, !dbg !484
  br i1 %56, label %57, label %59, !dbg !485

57:                                               ; preds = %51
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 6752
  call void @FlashAnim_Talk(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %58, i32 noundef 0) #4, !dbg !486
  br label %60, !dbg !488

59:                                               ; preds = %51
  call void @FlashAnim_ShowNext2(ptr noundef nonnull %19, ptr noundef nonnull %2, i32 noundef 0) #4, !dbg !489
  br label %60

60:                                               ; preds = %57, %59
    #dbg_value(i64 1, !362, !DIExpression(), !395)
  %61 = load i32, ptr %52, align 4, !dbg !491
  %62 = icmp eq i32 %61, 0, !dbg !492
  %63 = select i1 %62, ptr @.str.24, ptr @.str.23, !dbg !492
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.21, ptr noundef nonnull %63, ptr noundef nonnull %2) #4, !dbg !477
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 6748, !dbg !493
  call void @FlashAnim_Blink(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %64, i32 noundef 0) #4, !dbg !480
  %65 = load i32, ptr %52, align 4, !dbg !494
  %66 = icmp eq i32 %65, 0, !dbg !495
  %67 = select i1 %66, ptr @.str.27, ptr @.str.26, !dbg !495
  call void @Flash_FindLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.21, ptr noundef nonnull %67, ptr noundef nonnull %2) #4, !dbg !481
  %68 = load i32, ptr %53, align 4, !dbg !482
  %69 = icmp eq i32 %68, 1, !dbg !496
  br i1 %69, label %71, label %70, !dbg !497

70:                                               ; preds = %60
  call void @FlashAnim_ShowNext2(ptr noundef nonnull %19, ptr noundef nonnull %2, i32 noundef 0) #4, !dbg !489
  br label %73

71:                                               ; preds = %60
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 6756, !dbg !498
  call void @FlashAnim_Talk(ptr noundef nonnull %19, ptr noundef nonnull %2, ptr noundef nonnull %72, i32 noundef 0) #4, !dbg !486
  br label %73, !dbg !488

73:                                               ; preds = %70, %71, %45, %48, %39, %42, %1, %49, %35
    #dbg_value(ptr addrspace(271) poison, !360, !DIExpression(), !395)
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 6740, !dbg !499
  %75 = load float, ptr %74, align 4, !dbg !499
  %76 = fptosi float %75 to i32, !dbg !500
  call void @Flash_SetOffset(ptr noundef nonnull %5, i32 noundef %76, i32 noundef 0) #4, !dbg !501
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef null, ptr noundef nonnull @.str.29, ptr noundef nonnull %2) #4, !dbg !502
  %77 = load float, ptr %74, align 4, !dbg !503
  %78 = fptosi float %77 to i32, !dbg !504
  %79 = sub nsw i32 0, %78, !dbg !505
  call void @Flash_ClipSetOffset(ptr noundef nonnull %5, ptr noundef nonnull %2, i32 noundef %79, i32 noundef 0) #4, !dbg !506
    #dbg_value(i32 0, !362, !DIExpression(), !395)
  store i32 0, ptr %3, align 4, !dbg !507, !DIAssignID !510
    #dbg_assign(i32 0, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !510, ptr %3, !DIExpression(), !395)
  store i32 0, ptr %10, align 4, !dbg !511, !DIAssignID !512
    #dbg_assign(i32 0, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !512, ptr %10, !DIExpression(), !395)
  store i32 64, ptr %11, align 4, !dbg !513, !DIAssignID !514
    #dbg_assign(i32 64, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !514, ptr %11, !DIExpression(), !395)
  store i32 64, ptr %13, align 4, !dbg !515, !DIAssignID !516
    #dbg_assign(i32 64, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !516, ptr %13, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef nonnull @.str.29, ptr noundef nonnull @.str.31, ptr noundef nonnull %2) #4, !dbg !517
  call void @Flash_ClipSetUv(ptr noundef nonnull %5, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !518
  %80 = load i32, ptr %14, align 4, !dbg !519
  %81 = and i32 %80, 4, !dbg !521
  %82 = icmp eq i32 %81, 0, !dbg !522
  br i1 %82, label %88, label %83, !dbg !523

83:                                               ; preds = %73
  %84 = load float, ptr %74, align 4, !dbg !524
  %85 = fptosi float %84 to i32, !dbg !527
  %86 = icmp sgt i32 %85, -512, !dbg !528
  %87 = zext i1 %86 to i32
  br label %88

88:                                               ; preds = %73, %83
  %89 = phi i32 [ %87, %83 ], [ 0, %73 ]
  call void @Flash_ClipSetFlags(ptr noundef nonnull %5, ptr noundef nonnull %2, i32 noundef 2, i32 noundef %89) #4, !dbg !529
    #dbg_value(i32 1, !362, !DIExpression(), !395)
  store i32 64, ptr %3, align 4, !dbg !530, !DIAssignID !510
    #dbg_assign(i32 64, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !510, ptr %3, !DIExpression(), !395)
  store i32 0, ptr %10, align 4, !dbg !531, !DIAssignID !512
    #dbg_assign(i32 0, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !512, ptr %10, !DIExpression(), !395)
  store i32 128, ptr %11, align 4, !dbg !532, !DIAssignID !514
    #dbg_assign(i32 128, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !514, ptr %11, !DIExpression(), !395)
  store i32 64, ptr %13, align 4, !dbg !533, !DIAssignID !516
    #dbg_assign(i32 64, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !516, ptr %13, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef nonnull @.str.29, ptr noundef nonnull @.str.30, ptr noundef nonnull %2) #4, !dbg !517
  call void @Flash_ClipSetUv(ptr noundef nonnull %5, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !518
  %90 = load i32, ptr %14, align 4, !dbg !519
  %91 = and i32 %90, 4, !dbg !521
  %92 = icmp eq i32 %91, 0, !dbg !534
  br i1 %92, label %97, label %93, !dbg !535

93:                                               ; preds = %88
  %94 = load float, ptr %74, align 4, !dbg !524
  %95 = fptosi float %94 to i32, !dbg !527
  %96 = lshr i32 %95, 31
  br label %97

97:                                               ; preds = %88, %93
  %98 = phi i32 [ %96, %93 ], [ 0, %88 ]
  call void @Flash_ClipSetFlags(ptr noundef nonnull %5, ptr noundef nonnull %2, i32 noundef 2, i32 noundef %98) #4, !dbg !529
    #dbg_value(i32 0, !362, !DIExpression(), !395)
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 6760
  br label %100, !dbg !536

100:                                              ; preds = %97, %133
  %101 = phi i64 [ 0, %97 ], [ %134, %133 ]
    #dbg_value(i64 %101, !362, !DIExpression(), !395)
  %102 = trunc nuw nsw i64 %101 to i32, !dbg !537
  %103 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.32, i32 noundef %102) #4, !dbg !537
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %2) #4, !dbg !538
  %104 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %101, !dbg !539
  %105 = load i16, ptr %104, align 4, !dbg !541
  %106 = and i16 %105, 1, !dbg !542
  %107 = icmp eq i16 %106, 0, !dbg !543
  br i1 %107, label %117, label %108, !dbg !544

108:                                              ; preds = %100
  %109 = getelementptr inbounds nuw i8, ptr %104, i64 12, !dbg !545
  %110 = load i32, ptr %109, align 4, !dbg !545
  %111 = srem i32 %110, 4, !dbg !547
  %112 = shl nsw i32 %111, 6, !dbg !548
  store i32 %112, ptr %3, align 4, !dbg !549, !DIAssignID !550
    #dbg_assign(i32 %112, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !550, ptr %3, !DIExpression(), !395)
  %113 = sdiv i32 %110, 4, !dbg !551
  %114 = shl nsw i32 %113, 6, !dbg !552
  store i32 %114, ptr %10, align 4, !dbg !553, !DIAssignID !554
    #dbg_assign(i32 %114, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !554, ptr %10, !DIExpression(), !395)
  %115 = add nsw i32 %114, 64, !dbg !555
  store i32 %115, ptr %13, align 4, !dbg !556, !DIAssignID !557
    #dbg_assign(i32 %115, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !557, ptr %13, !DIExpression(), !395)
  %116 = add nsw i32 %112, 64, !dbg !558
  store i32 %116, ptr %11, align 4, !dbg !559, !DIAssignID !560
    #dbg_assign(i32 %116, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !560, ptr %11, !DIExpression(), !395)
  call void @Flash_ClipSetTex(ptr noundef nonnull %5, ptr noundef nonnull %2, i32 noundef 1) #4, !dbg !561
  call void @Flash_ClipSetUv(ptr noundef nonnull %5, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !562
  br label %117, !dbg !563

117:                                              ; preds = %108, %100
  %118 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.33, i32 noundef %102) #4, !dbg !564
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %2) #4, !dbg !565
  %119 = getelementptr inbounds nuw i8, ptr %104, i64 16, !dbg !566
  %120 = load i32, ptr %119, align 4, !dbg !566
  %121 = call i32 @Bracket_GetPosX(i32 noundef %120) #4, !dbg !567
    #dbg_value(i32 %121, !375, !DIExpression(), !568)
  %122 = load i32, ptr %119, align 4, !dbg !569
  %123 = call i32 @Bracket_GetPosY(i32 noundef %122) #4, !dbg !570
    #dbg_value(i32 %123, !378, !DIExpression(), !568)
  call void @Flash_ClipSetOffset(ptr noundef nonnull %5, ptr noundef nonnull %2, i32 noundef %121, i32 noundef %123) #4, !dbg !571
  %124 = load i16, ptr %104, align 4, !dbg !572
  %125 = and i16 %124, 8, !dbg !574
  %126 = icmp eq i16 %125, 0, !dbg !575
  br i1 %126, label %128, label %127, !dbg !576

127:                                              ; preds = %117
  call void @Flash_ClipSetFlags(ptr noundef nonnull %5, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 0) #4, !dbg !577
  br label %133, !dbg !579

128:                                              ; preds = %117
  call void @Flash_ClipSetFlags(ptr noundef nonnull %5, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 1) #4, !dbg !580
  %129 = load i16, ptr %104, align 4, !dbg !582
  %130 = and i16 %129, 2, !dbg !584
  %131 = icmp eq i16 %130, 0, !dbg !585
  br i1 %131, label %133, label %132, !dbg !586

132:                                              ; preds = %128
  call void @Flash_ClipSetColor(ptr noundef nonnull %5, ptr noundef nonnull %2, float noundef 0x3FE3333320000000) #4, !dbg !587
  br label %133, !dbg !589

133:                                              ; preds = %128, %132, %127
  %134 = add nuw nsw i64 %101, 1, !dbg !590
    #dbg_value(i64 %134, !362, !DIExpression(), !395)
  %135 = icmp eq i64 %134, 17, !dbg !591
  br i1 %135, label %136, label %100, !dbg !592, !llvm.loop !593

136:                                              ; preds = %133
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !596
    #dbg_value(ptr addrspace(271) poison, !360, !DIExpression(), !395)
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !597
  %139 = load i32, ptr %138, align 4, !dbg !597
  %140 = and i32 %139, 1, !dbg !598
  %141 = icmp eq i32 %140, 0, !dbg !599
  br i1 %141, label %210, label %142, !dbg !600

142:                                              ; preds = %136
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 6728
    #dbg_value(i64 0, !362, !DIExpression(), !395)
  %144 = load i32, ptr %143, align 4, !dbg !601
  %145 = sext i32 %144 to i64, !dbg !605
  %146 = getelementptr %struct.TourMatch, ptr %0, i64 %145, !dbg !605
  %147 = getelementptr i8, ptr %146, i64 7442, !dbg !606
  %148 = load i16, ptr %147, align 2, !dbg !607
  %149 = zext i16 %148 to i64, !dbg !608
  %150 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %149, !dbg !608
  %151 = load i16, ptr %150, align 4, !dbg !609
  %152 = and i16 %151, 1, !dbg !610
  %153 = icmp eq i16 %152, 0, !dbg !611
  br i1 %153, label %165, label %154, !dbg !612

154:                                              ; preds = %142
  %155 = getelementptr inbounds nuw i8, ptr %150, i64 12, !dbg !613
  %156 = load i32, ptr %155, align 4, !dbg !613
  %157 = srem i32 %156, 4, !dbg !615
  %158 = shl nsw i32 %157, 6, !dbg !616
  store i32 %158, ptr %3, align 4, !dbg !617, !DIAssignID !618
    #dbg_assign(i32 %158, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !618, ptr %3, !DIExpression(), !395)
  %159 = sdiv i32 %156, 4, !dbg !619
  %160 = shl nsw i32 %159, 6, !dbg !620
  store i32 %160, ptr %10, align 4, !dbg !621, !DIAssignID !622
    #dbg_assign(i32 %160, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !622, ptr %10, !DIExpression(), !395)
  %161 = add nsw i32 %160, 64, !dbg !623
  store i32 %161, ptr %13, align 4, !dbg !624, !DIAssignID !625
    #dbg_assign(i32 %161, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !625, ptr %13, !DIExpression(), !395)
  %162 = add nsw i32 %158, 64, !dbg !626
  store i32 %162, ptr %11, align 4, !dbg !627, !DIAssignID !628
    #dbg_assign(i32 %162, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !628, ptr %11, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %137, ptr noundef null, ptr noundef nonnull @.str.35, ptr noundef nonnull %2) #4, !dbg !629
  call void @Flash_ClipSetTex(ptr noundef nonnull %137, ptr noundef nonnull %2, i32 noundef 1) #4, !dbg !630
  call void @Flash_ClipSetUv(ptr noundef nonnull %137, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !631
  %163 = load i32, ptr %143, align 4, !dbg !601
  %164 = sext i32 %163 to i64, !dbg !605
  br label %165, !dbg !632

165:                                              ; preds = %142, %154
  %166 = phi i64 [ %145, %142 ], [ %164, %154 ], !dbg !605
    #dbg_value(i64 1, !362, !DIExpression(), !395)
  %167 = getelementptr %struct.TourMatch, ptr %0, i64 %166, !dbg !605
  %168 = getelementptr i8, ptr %167, i64 7444, !dbg !607
  %169 = load i16, ptr %168, align 2, !dbg !607
  %170 = zext i16 %169 to i64, !dbg !608
  %171 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %170, !dbg !608
  %172 = load i16, ptr %171, align 4, !dbg !609
  %173 = and i16 %172, 1, !dbg !610
  %174 = icmp eq i16 %173, 0, !dbg !633
  br i1 %174, label %186, label %175, !dbg !634

175:                                              ; preds = %165
  %176 = getelementptr inbounds nuw i8, ptr %171, i64 12, !dbg !613
  %177 = load i32, ptr %176, align 4, !dbg !613
  %178 = srem i32 %177, 4, !dbg !615
  %179 = shl nsw i32 %178, 6, !dbg !635
  store i32 %179, ptr %3, align 4, !dbg !636, !DIAssignID !618
    #dbg_assign(i32 %179, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !618, ptr %3, !DIExpression(), !395)
  %180 = sdiv i32 %177, 4, !dbg !619
  %181 = shl nsw i32 %180, 6, !dbg !637
  store i32 %181, ptr %10, align 4, !dbg !638, !DIAssignID !622
    #dbg_assign(i32 %181, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !622, ptr %10, !DIExpression(), !395)
  %182 = add nsw i32 %181, 64, !dbg !639
  store i32 %182, ptr %13, align 4, !dbg !640, !DIAssignID !625
    #dbg_assign(i32 %182, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !625, ptr %13, !DIExpression(), !395)
  %183 = add nsw i32 %179, 64, !dbg !641
  store i32 %183, ptr %11, align 4, !dbg !642, !DIAssignID !628
    #dbg_assign(i32 %183, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !628, ptr %11, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %137, ptr noundef null, ptr noundef nonnull @.str.34, ptr noundef nonnull %2) #4, !dbg !629
  call void @Flash_ClipSetTex(ptr noundef nonnull %137, ptr noundef nonnull %2, i32 noundef 1) #4, !dbg !630
  call void @Flash_ClipSetUv(ptr noundef nonnull %137, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !631
  %184 = load i32, ptr %143, align 4, !dbg !643
  %185 = sext i32 %184 to i64, !dbg !644
  br label %186, !dbg !632

186:                                              ; preds = %175, %165
  %187 = phi i64 [ %185, %175 ], [ %166, %165 ], !dbg !644
    #dbg_value(i64 2, !362, !DIExpression(), !395)
  %188 = getelementptr inbounds nuw i8, ptr %0, i64 7440, !dbg !645
  %189 = getelementptr inbounds %struct.TourMatch, ptr %188, i64 %187, !dbg !644
  %190 = getelementptr inbounds nuw i8, ptr %189, i64 2, !dbg !646
  %191 = load i16, ptr %190, align 2, !dbg !647
  %192 = zext i16 %191 to i64, !dbg !648
  %193 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %192, !dbg !648
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 16, !dbg !649
  %195 = load i32, ptr %194, align 4, !dbg !649
  %196 = call i32 @Bracket_GetPosX(i32 noundef %195) #4, !dbg !650
  %197 = load float, ptr %74, align 4, !dbg !651
  %198 = fptosi float %197 to i32, !dbg !652
  %199 = add nsw i32 %196, %198, !dbg !653
    #dbg_value(i32 %199, !379, !DIExpression(), !654)
  %200 = load i32, ptr %143, align 4, !dbg !655
  %201 = sext i32 %200 to i64, !dbg !656
  %202 = getelementptr inbounds %struct.TourMatch, ptr %188, i64 %201, !dbg !656
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 2, !dbg !657
  %204 = load i16, ptr %203, align 2, !dbg !658
  %205 = zext i16 %204 to i64, !dbg !659
  %206 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %205, !dbg !659
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 16, !dbg !660
  %208 = load i32, ptr %207, align 4, !dbg !660
  %209 = call i32 @Bracket_GetPosY(i32 noundef %208) #4, !dbg !661
    #dbg_value(i32 %209, !382, !DIExpression(), !654)
  call void @Flash_SetOffset(ptr noundef nonnull %137, i32 noundef %199, i32 noundef %209) #4, !dbg !662
  br label %210, !dbg !663

210:                                              ; preds = %186, %136
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !664
    #dbg_value(ptr addrspace(271) poison, !360, !DIExpression(), !395)
  %212 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !665
  %213 = load i32, ptr %212, align 4, !dbg !665
  %214 = and i32 %213, 1, !dbg !666
  %215 = icmp eq i32 %214, 0, !dbg !667
  br i1 %215, label %284, label %216, !dbg !668

216:                                              ; preds = %210
  %217 = getelementptr inbounds nuw i8, ptr %0, i64 6728
    #dbg_value(i64 0, !362, !DIExpression(), !395)
  %218 = load i32, ptr %217, align 4, !dbg !669
  %219 = sext i32 %218 to i64, !dbg !673
  %220 = getelementptr %struct.TourMatch, ptr %0, i64 %219, !dbg !673
  %221 = getelementptr i8, ptr %220, i64 7442, !dbg !674
  %222 = load i16, ptr %221, align 2, !dbg !675
  %223 = zext i16 %222 to i64, !dbg !676
  %224 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %223, !dbg !676
  %225 = load i16, ptr %224, align 4, !dbg !677
  %226 = and i16 %225, 1, !dbg !678
  %227 = icmp eq i16 %226, 0, !dbg !679
  br i1 %227, label %239, label %228, !dbg !680

228:                                              ; preds = %216
  %229 = getelementptr inbounds nuw i8, ptr %224, i64 12, !dbg !681
  %230 = load i32, ptr %229, align 4, !dbg !681
  %231 = srem i32 %230, 4, !dbg !683
  %232 = shl nsw i32 %231, 6, !dbg !684
  store i32 %232, ptr %3, align 4, !dbg !685, !DIAssignID !686
    #dbg_assign(i32 %232, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !686, ptr %3, !DIExpression(), !395)
  %233 = sdiv i32 %230, 4, !dbg !687
  %234 = shl nsw i32 %233, 6, !dbg !688
  store i32 %234, ptr %10, align 4, !dbg !689, !DIAssignID !690
    #dbg_assign(i32 %234, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !690, ptr %10, !DIExpression(), !395)
  %235 = add nsw i32 %234, 64, !dbg !691
  store i32 %235, ptr %13, align 4, !dbg !692, !DIAssignID !693
    #dbg_assign(i32 %235, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !693, ptr %13, !DIExpression(), !395)
  %236 = add nsw i32 %232, 64, !dbg !694
  store i32 %236, ptr %11, align 4, !dbg !695, !DIAssignID !696
    #dbg_assign(i32 %236, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !696, ptr %11, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %211, ptr noundef null, ptr noundef nonnull @.str.35, ptr noundef nonnull %2) #4, !dbg !697
  call void @Flash_ClipSetTex(ptr noundef nonnull %211, ptr noundef nonnull %2, i32 noundef 1) #4, !dbg !698
  call void @Flash_ClipSetUv(ptr noundef nonnull %211, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !699
  %237 = load i32, ptr %217, align 4, !dbg !669
  %238 = sext i32 %237 to i64, !dbg !673
  br label %239, !dbg !700

239:                                              ; preds = %216, %228
  %240 = phi i64 [ %219, %216 ], [ %238, %228 ], !dbg !673
    #dbg_value(i64 1, !362, !DIExpression(), !395)
  %241 = getelementptr %struct.TourMatch, ptr %0, i64 %240, !dbg !673
  %242 = getelementptr i8, ptr %241, i64 7444, !dbg !675
  %243 = load i16, ptr %242, align 2, !dbg !675
  %244 = zext i16 %243 to i64, !dbg !676
  %245 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %244, !dbg !676
  %246 = load i16, ptr %245, align 4, !dbg !677
  %247 = and i16 %246, 1, !dbg !678
  %248 = icmp eq i16 %247, 0, !dbg !701
  br i1 %248, label %260, label %249, !dbg !702

249:                                              ; preds = %239
  %250 = getelementptr inbounds nuw i8, ptr %245, i64 12, !dbg !681
  %251 = load i32, ptr %250, align 4, !dbg !681
  %252 = srem i32 %251, 4, !dbg !683
  %253 = shl nsw i32 %252, 6, !dbg !703
  store i32 %253, ptr %3, align 4, !dbg !704, !DIAssignID !686
    #dbg_assign(i32 %253, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !686, ptr %3, !DIExpression(), !395)
  %254 = sdiv i32 %251, 4, !dbg !687
  %255 = shl nsw i32 %254, 6, !dbg !705
  store i32 %255, ptr %10, align 4, !dbg !706, !DIAssignID !690
    #dbg_assign(i32 %255, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !690, ptr %10, !DIExpression(), !395)
  %256 = add nsw i32 %255, 64, !dbg !707
  store i32 %256, ptr %13, align 4, !dbg !708, !DIAssignID !693
    #dbg_assign(i32 %256, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !693, ptr %13, !DIExpression(), !395)
  %257 = add nsw i32 %253, 64, !dbg !709
  store i32 %257, ptr %11, align 4, !dbg !710, !DIAssignID !696
    #dbg_assign(i32 %257, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !696, ptr %11, !DIExpression(), !395)
  call void @Flash_FindLabel(ptr noundef nonnull %211, ptr noundef null, ptr noundef nonnull @.str.34, ptr noundef nonnull %2) #4, !dbg !697
  call void @Flash_ClipSetTex(ptr noundef nonnull %211, ptr noundef nonnull %2, i32 noundef 1) #4, !dbg !698
  call void @Flash_ClipSetUv(ptr noundef nonnull %211, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !699
  %258 = load i32, ptr %217, align 4, !dbg !711
  %259 = sext i32 %258 to i64, !dbg !712
  br label %260, !dbg !700

260:                                              ; preds = %249, %239
  %261 = phi i64 [ %259, %249 ], [ %240, %239 ], !dbg !712
    #dbg_value(i64 2, !362, !DIExpression(), !395)
  %262 = getelementptr inbounds nuw i8, ptr %0, i64 7440, !dbg !713
  %263 = getelementptr inbounds %struct.TourMatch, ptr %262, i64 %261, !dbg !712
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 2, !dbg !714
  %265 = load i16, ptr %264, align 2, !dbg !715
  %266 = zext i16 %265 to i64, !dbg !716
  %267 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %266, !dbg !716
  %268 = getelementptr inbounds nuw i8, ptr %267, i64 16, !dbg !717
  %269 = load i32, ptr %268, align 4, !dbg !717
  %270 = call i32 @Bracket_GetPosX(i32 noundef %269) #4, !dbg !718
  %271 = load float, ptr %74, align 4, !dbg !719
  %272 = fptosi float %271 to i32, !dbg !720
  %273 = add nsw i32 %270, %272, !dbg !721
    #dbg_value(i32 %273, !383, !DIExpression(), !722)
  %274 = load i32, ptr %217, align 4, !dbg !723
  %275 = sext i32 %274 to i64, !dbg !724
  %276 = getelementptr inbounds %struct.TourMatch, ptr %262, i64 %275, !dbg !724
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 2, !dbg !725
  %278 = load i16, ptr %277, align 2, !dbg !726
  %279 = zext i16 %278 to i64, !dbg !727
  %280 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %279, !dbg !727
  %281 = getelementptr inbounds nuw i8, ptr %280, i64 16, !dbg !728
  %282 = load i32, ptr %281, align 4, !dbg !728
  %283 = call i32 @Bracket_GetPosY(i32 noundef %282) #4, !dbg !729
    #dbg_value(i32 %283, !386, !DIExpression(), !722)
  call void @Flash_SetOffset(ptr noundef nonnull %211, i32 noundef %273, i32 noundef %283) #4, !dbg !730
  br label %284, !dbg !731

284:                                              ; preds = %260, %210
  %285 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !732
    #dbg_value(ptr addrspace(271) poison, !360, !DIExpression(), !395)
  %286 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !733
  %287 = load i32, ptr %286, align 4, !dbg !733
  %288 = and i32 %287, 1, !dbg !734
  %289 = icmp eq i32 %288, 0, !dbg !735
  br i1 %289, label %358, label %290, !dbg !736

290:                                              ; preds = %284
  %291 = getelementptr inbounds nuw i8, ptr %0, i64 7440
  %292 = getelementptr inbounds nuw i8, ptr %0, i64 6728
    #dbg_value(i32 0, !362, !DIExpression(), !395)
  %293 = getelementptr inbounds nuw i8, ptr %0, i64 7696
  %294 = getelementptr inbounds nuw i8, ptr %0, i64 7976
  %295 = getelementptr inbounds nuw i8, ptr %0, i64 740
  br label %296, !dbg !737

296:                                              ; preds = %290, %341
  %297 = phi i1 [ true, %290 ], [ false, %341 ]
  %298 = phi i64 [ 0, %290 ], [ 1, %341 ]
    #dbg_value(i64 %298, !362, !DIExpression(), !395)
  %299 = load i32, ptr %292, align 4, !dbg !738
  %300 = sext i32 %299 to i64, !dbg !739
  %301 = getelementptr inbounds %struct.TourMatch, ptr %291, i64 %300, !dbg !739
  %302 = getelementptr inbounds nuw i8, ptr %301, i64 2, !dbg !740
  %303 = getelementptr inbounds nuw i16, ptr %302, i64 %298, !dbg !741
  %304 = load i16, ptr %303, align 2, !dbg !741
  %305 = zext i16 %304 to i64, !dbg !742
  %306 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %305, !dbg !742
    #dbg_value(i32 poison, !387, !DIExpression(), !743)
    #dbg_value(i32 5, !392, !DIExpression(), !743)
  %307 = load i16, ptr %306, align 4, !dbg !744
  %308 = and i16 %307, 16, !dbg !746
  %309 = icmp eq i16 %308, 0, !dbg !747
  br i1 %309, label %310, label %315, !dbg !748

310:                                              ; preds = %296
  %311 = getelementptr inbounds nuw i8, ptr %306, i64 4, !dbg !749
  %312 = load i32, ptr %311, align 4, !dbg !750
    #dbg_value(i32 %312, !387, !DIExpression(), !743)
  switch i32 %312, label %315 [
    i32 22, label %313
    i32 23, label %313
    i32 58, label %314
    i32 59, label %314
  ], !dbg !751

313:                                              ; preds = %310, %310
    #dbg_value(i32 167, !387, !DIExpression(), !743)
  br label %315, !dbg !753

314:                                              ; preds = %310, %310
    #dbg_value(i32 165, !387, !DIExpression(), !743)
  br label %315, !dbg !755

315:                                              ; preds = %296, %313, %314, %310
  %316 = phi i32 [ 165, %314 ], [ %312, %310 ], [ 167, %313 ], [ 163, %296 ], !dbg !743
    #dbg_value(i32 %316, !387, !DIExpression(), !743)
  %317 = select i1 %297, ptr @.str.37, ptr @.str.36, !dbg !756
  call void @Flash_FindLabel(ptr noundef nonnull %285, ptr noundef null, ptr noundef nonnull %317, ptr noundef nonnull %2) #4, !dbg !757
  %318 = getelementptr inbounds nuw %struct.MTextBox, ptr %293, i64 %298, !dbg !758
  call void @TextBox_AttachLine(ptr noundef nonnull %285, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i32 noundef %316, ptr noundef nonnull %318) #4, !dbg !759
  %319 = select i1 %297, ptr @.str.39, ptr @.str.38, !dbg !760
  call void @Flash_FindLabel(ptr noundef nonnull %285, ptr noundef null, ptr noundef nonnull %319, ptr noundef nonnull %2) #4, !dbg !761
  %320 = getelementptr inbounds nuw %struct.MTextBox, ptr %294, i64 %298, !dbg !762
  call void @TextBox_AttachLine(ptr noundef nonnull %285, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i32 noundef %316, ptr noundef nonnull %320) #4, !dbg !763
  %321 = load i32, ptr %292, align 4, !dbg !764
  %322 = sext i32 %321 to i64, !dbg !766
  %323 = getelementptr inbounds %struct.TourMatch, ptr %291, i64 %322, !dbg !766
  %324 = getelementptr inbounds nuw i8, ptr %323, i64 2, !dbg !767
  %325 = getelementptr inbounds nuw i16, ptr %324, i64 %298, !dbg !768
  %326 = load i16, ptr %325, align 2, !dbg !768
  %327 = zext i16 %326 to i64, !dbg !769
  %328 = getelementptr inbounds nuw %struct.BrkEntrant, ptr %99, i64 %327, !dbg !769
  %329 = load i16, ptr %328, align 4, !dbg !770
  %330 = and i16 %329, 1, !dbg !771
  %331 = icmp eq i16 %330, 0, !dbg !772
  br i1 %331, label %341, label %332, !dbg !773

332:                                              ; preds = %315
  %333 = getelementptr inbounds nuw i8, ptr %328, i64 12, !dbg !774
  %334 = load i32, ptr %333, align 4, !dbg !774
  %335 = srem i32 %334, 5, !dbg !776
  %336 = mul nsw i32 %335, 96, !dbg !777
    #dbg_assign(i32 %336, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !778, ptr %3, !DIExpression(), !395)
  %337 = sdiv i32 %334, 5, !dbg !779
  %338 = shl nsw i32 %337, 6, !dbg !780
    #dbg_assign(i32 %338, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !781, ptr %10, !DIExpression(), !395)
  %339 = add nsw i32 %336, 96, !dbg !782
    #dbg_assign(i32 %339, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !783, ptr %11, !DIExpression(), !395)
  %340 = add nsw i32 %338, 64, !dbg !784
    #dbg_assign(i32 %340, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !785, ptr %13, !DIExpression(), !395)
  br label %341, !dbg !786

341:                                              ; preds = %315, %332
  %342 = phi i32 [ %336, %332 ], [ 288, %315 ], !dbg !787
  %343 = phi i32 [ %338, %332 ], [ 64, %315 ], !dbg !787
  %344 = phi i32 [ %339, %332 ], [ 384, %315 ], !dbg !787
  %345 = phi i32 [ %340, %332 ], [ 128, %315 ], !dbg !787
  store i32 %342, ptr %3, align 4, !dbg !787, !DIAssignID !778
  store i32 %343, ptr %10, align 4, !dbg !787, !DIAssignID !781
  store i32 %344, ptr %11, align 4, !dbg !787, !DIAssignID !783
  store i32 %345, ptr %13, align 4, !dbg !787, !DIAssignID !785
  %346 = select i1 %297, ptr @.str.41, ptr @.str.40, !dbg !788
  call void @Flash_FindLabel(ptr noundef nonnull %285, ptr noundef null, ptr noundef nonnull %346, ptr noundef nonnull %2) #4, !dbg !789
  call void @Flash_ClipSetUv(ptr noundef nonnull %285, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !790
  %347 = load i32, ptr %7, align 4, !dbg !791
  %348 = icmp eq i32 %347, 4, !dbg !793
  %349 = load i32, ptr %295, align 4, !dbg !794
  %350 = zext i32 %349 to i64, !dbg !794
  %351 = icmp eq i64 %298, %350, !dbg !794
  %352 = select i1 %351, i32 3, i32 2, !dbg !795
  %353 = zext i1 %351 to i32, !dbg !795
  %354 = select i1 %348, i32 %352, i32 %353, !dbg !795
    #dbg_value(i32 %354, !393, !DIExpression(), !743)
  store i32 256, ptr %11, align 4, !dbg !796, !DIAssignID !797
    #dbg_assign(i32 256, !347, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !797, ptr %11, !DIExpression(), !395)
  store i32 0, ptr %3, align 4, !dbg !798, !DIAssignID !799
    #dbg_assign(i32 0, !347, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !799, ptr %3, !DIExpression(), !395)
  %355 = shl nuw nsw i32 %354, 6, !dbg !800
  store i32 %355, ptr %10, align 4, !dbg !801, !DIAssignID !802
    #dbg_assign(i32 %355, !347, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !802, ptr %10, !DIExpression(), !395)
  %356 = add nuw nsw i32 %355, 64, !dbg !803
  store i32 %356, ptr %13, align 4, !dbg !804, !DIAssignID !805
    #dbg_assign(i32 %356, !347, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !805, ptr %13, !DIExpression(), !395)
  %357 = select i1 %297, ptr @.str.43, ptr @.str.42, !dbg !806
  call void @Flash_FindLabel(ptr noundef nonnull %285, ptr noundef null, ptr noundef nonnull %357, ptr noundef nonnull %2) #4, !dbg !807
  call void @Flash_ClipSetUv(ptr noundef nonnull %285, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !808
    #dbg_value(i64 %298, !362, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !395)
  br i1 %297, label %296, label %358, !dbg !809, !llvm.loop !810

358:                                              ; preds = %341, %284
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #3, !dbg !813
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !813
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !813
  ret void, !dbg !814
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !815 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !821 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !825 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !829 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !830 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !833 dso_local void @Flash_SetOffset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !836 dso_local void @Flash_ClipSetOffset(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !839 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !840 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !845 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !846 dso_local i32 @Bracket_GetPosX(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !849 dso_local i32 @Bracket_GetPosY(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local void @Flash_ClipSetColor(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !853 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!129}
!llvm.module.flags = !{!207, !208, !209, !210, !211, !212, !213}
!llvm.ident = !{!214}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 26, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/menu/menu_k_e.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 20)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 26, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 21)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 32, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 240, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 30)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 38, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 17)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 38, type: !9, isLocal: true, isDefinition: true)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 45, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 19)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 45, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 200, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 25)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !2, line: 51, type: !3, isLocal: true, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !2, line: 51, type: !3, isLocal: true, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !2, line: 53, type: !40, isLocal: true, isDefinition: true)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 24)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !2, line: 53, type: !40, isLocal: true, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !2, line: 55, type: !47, isLocal: true, isDefinition: true)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 26)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !2, line: 55, type: !47, isLocal: true, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !19, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !19, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !2, line: 65, type: !9, isLocal: true, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !2, line: 65, type: !9, isLocal: true, isDefinition: true)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !2, line: 67, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 23)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !2, line: 67, type: !62, isLocal: true, isDefinition: true)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !2, line: 73, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 15)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !2, line: 73, type: !9, isLocal: true, isDefinition: true)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !2, line: 78, type: !69, isLocal: true, isDefinition: true)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(scope: null, file: !2, line: 78, type: !19, isLocal: true, isDefinition: true)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(scope: null, file: !2, line: 79, type: !80, isLocal: true, isDefinition: true)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !81)
!81 = !{!82}
!82 = !DISubrange(count: 18)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(scope: null, file: !2, line: 79, type: !9, isLocal: true, isDefinition: true)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !2, line: 79, type: !9, isLocal: true, isDefinition: true)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 82, type: !62, isLocal: true, isDefinition: true)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(scope: null, file: !2, line: 82, type: !62, isLocal: true, isDefinition: true)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !2, line: 82, type: !62, isLocal: true, isDefinition: true)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(scope: null, file: !2, line: 96, type: !26, isLocal: true, isDefinition: true)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !2, line: 103, type: !97, isLocal: true, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 14)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !2, line: 103, type: !97, isLocal: true, isDefinition: true)
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !2, line: 119, type: !62, isLocal: true, isDefinition: true)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !2, line: 129, type: !106, isLocal: true, isDefinition: true)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 22)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !2, line: 156, type: !106, isLocal: true, isDefinition: true)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !2, line: 156, type: !106, isLocal: true, isDefinition: true)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !2, line: 209, type: !69, isLocal: true, isDefinition: true)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !2, line: 209, type: !69, isLocal: true, isDefinition: true)
!117 = !DIGlobalVariableExpression(var: !118, expr: !DIExpression())
!118 = distinct !DIGlobalVariable(scope: null, file: !2, line: 211, type: !69, isLocal: true, isDefinition: true)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !2, line: 211, type: !69, isLocal: true, isDefinition: true)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !2, line: 224, type: !69, isLocal: true, isDefinition: true)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !2, line: 224, type: !69, isLocal: true, isDefinition: true)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !2, line: 235, type: !62, isLocal: true, isDefinition: true)
!127 = !DIGlobalVariableExpression(var: !128, expr: !DIExpression())
!128 = distinct !DIGlobalVariable(scope: null, file: !2, line: 235, type: !62, isLocal: true, isDefinition: true)
!129 = distinct !DICompileUnit(language: DW_LANG_C89, file: !130, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !131, globals: !206, splitDebugInlining: false, nameTableKind: None)
!130 = !DIFile(filename: "/src/src/menu/menu_k_e.c", directory: "/src")
!131 = !{!132, !138}
!132 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 32)
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourProgress2", file: !134, line: 143, baseType: !135)
!134 = !DIFile(filename: "include/menu/menu_k.h", directory: "/src")
!135 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourProgress2", file: !134, line: 128, size: 8704, elements: !136)
!136 = !{!137, !141, !142, !147, !148, !149, !155, !156, !157, !158, !159, !160, !161, !185}
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !135, file: !134, line: 129, baseType: !138, size: 32)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !139, line: 17, baseType: !140)
!139 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!140 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !135, file: !134, line: 130, baseType: !138, size: 32, offset: 32)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !135, file: !134, line: 131, baseType: !143, size: 96, offset: 64)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 96, elements: !145)
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!145 = !{!146}
!146 = !DISubrange(count: 3)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !135, file: !134, line: 132, baseType: !138, size: 32, offset: 160)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !135, file: !134, line: 133, baseType: !138, size: 32, offset: 192)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !135, file: !134, line: 134, baseType: !150, size: 800, offset: 224)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !151, size: 800, elements: !153)
!151 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !139, line: 14, baseType: !152)
!152 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!153 = !{!154}
!154 = !DISubrange(count: 100)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !135, file: !134, line: 135, baseType: !138, size: 32, offset: 1024)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "tour", scope: !135, file: !134, line: 136, baseType: !138, size: 32, offset: 1056)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !135, file: !134, line: 137, baseType: !138, size: 32, offset: 1088)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "entryNum", scope: !135, file: !134, line: 138, baseType: !138, size: 32, offset: 1120)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !135, file: !134, line: 139, baseType: !138, size: 32, offset: 1152)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !135, file: !134, line: 140, baseType: !138, size: 32, offset: 1184)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "ents", scope: !135, file: !134, line: 141, baseType: !162, size: 5440, offset: 1216)
!162 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourEntrants", file: !134, line: 122, baseType: !163)
!163 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourEntrants", file: !134, line: 120, size: 5440, elements: !164)
!164 = !{!165}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !163, file: !134, line: 121, baseType: !166, size: 5440)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !167, size: 5440, elements: !20)
!167 = !DIDerivedType(tag: DW_TAG_typedef, name: "BrkEntrant", file: !134, line: 89, baseType: !168)
!168 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BrkEntrant", file: !134, line: 80, size: 320, elements: !169)
!169 = !{!170, !173, !174, !175, !176, !177, !178, !181}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !168, file: !134, line: 81, baseType: !171, size: 16)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !139, line: 16, baseType: !172)
!172 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !168, file: !134, line: 82, baseType: !171, size: 16, offset: 16)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !168, file: !134, line: 83, baseType: !138, size: 32, offset: 32)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !168, file: !134, line: 84, baseType: !138, size: 32, offset: 64)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !168, file: !134, line: 85, baseType: !138, size: 32, offset: 96)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !168, file: !134, line: 86, baseType: !138, size: 32, offset: 128)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !168, file: !134, line: 87, baseType: !179, size: 32, offset: 160)
!179 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !139, line: 21, baseType: !180)
!180 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !168, file: !134, line: 88, baseType: !182, size: 128, offset: 192)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !171, size: 128, elements: !183)
!183 = !{!184}
!184 = !DISubrange(count: 8)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "matches", scope: !135, file: !134, line: 142, baseType: !186, size: 2048, offset: 6656)
!186 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourMatches", file: !134, line: 126, baseType: !187)
!187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourMatches", file: !134, line: 124, size: 2048, elements: !188)
!188 = !{!189}
!189 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !187, file: !134, line: 125, baseType: !190, size: 2048)
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !191, size: 2048, elements: !204)
!191 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourMatch", file: !134, line: 109, baseType: !192)
!192 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourMatch", file: !134, line: 101, size: 128, elements: !193)
!193 = !{!194, !195, !199, !200, !201, !202, !203}
!194 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !192, file: !134, line: 102, baseType: !171, size: 16)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !192, file: !134, line: 103, baseType: !196, size: 32, offset: 16)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !171, size: 32, elements: !197)
!197 = !{!198}
!198 = !DISubrange(count: 2)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !192, file: !134, line: 104, baseType: !171, size: 16, offset: 48)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !192, file: !134, line: 105, baseType: !171, size: 16, offset: 64)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "vsAnim", scope: !192, file: !134, line: 106, baseType: !171, size: 16, offset: 80)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !192, file: !134, line: 107, baseType: !171, size: 16, offset: 96)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "winAnim", scope: !192, file: !134, line: 108, baseType: !171, size: 16, offset: 112)
!204 = !{!205}
!205 = !DISubrange(count: 16)
!206 = !{!0, !7, !12, !17, !22, !24, !29, !34, !36, !38, !43, !45, !50, !52, !54, !56, !58, !60, !65, !67, !72, !74, !76, !78, !83, !85, !87, !89, !91, !93, !95, !100, !102, !104, !109, !111, !113, !115, !117, !119, !121, !123, !125, !127}
!207 = !{i32 7, !"Dwarf Version", i32 4}
!208 = !{i32 2, !"Debug Info Version", i32 3}
!209 = !{i32 1, !"wchar_size", i32 2}
!210 = !{i32 8, !"PIC Level", i32 2}
!211 = !{i32 7, !"uwtable", i32 2}
!212 = !{i32 1, !"MaxTLSAlign", i32 65536}
!213 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!214 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!215 = distinct !DISubprogram(name: "Bracket_SetupDraw", scope: !2, file: !2, line: 13, type: !216, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !129, retainedNodes: !339, keyInstructions: true)
!216 = !DISubroutineType(types: !217)
!217 = !{null, !218}
!218 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !219, size: 64)
!219 = !DIDerivedType(tag: DW_TAG_typedef, name: "Bracket", file: !134, line: 228, baseType: !220)
!220 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Bracket", file: !134, line: 177, size: 66688, elements: !221)
!221 = !{!222, !223, !227, !229, !230, !231, !232, !233, !234, !235, !236, !253, !254, !265, !266, !268, !272, !276, !278, !279, !281, !282, !283, !284, !285, !286, !287, !288, !299, !300, !304, !305, !306, !307, !308, !309, !310, !311, !312, !313, !315, !316, !317, !318, !327, !328, !329, !330, !337, !338}
!222 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !220, file: !134, line: 178, baseType: !144, size: 32)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !220, file: !134, line: 179, baseType: !224, size: 32, offset: 32)
!224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !225, size: 32)
!225 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !139, line: 18, baseType: !226)
!226 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "imageFile", scope: !220, file: !134, line: 180, baseType: !228, size: 64, offset: 64)
!228 = !DICompositeType(tag: DW_TAG_array_type, baseType: !144, size: 64, elements: !197)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "imageRes", scope: !220, file: !134, line: 181, baseType: !228, size: 64, offset: 128)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "chips", scope: !220, file: !134, line: 182, baseType: !224, size: 32, offset: 192)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !220, file: !134, line: 183, baseType: !144, size: 32, offset: 224)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !220, file: !134, line: 184, baseType: !144, size: 32, offset: 256)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "nameText", scope: !220, file: !134, line: 185, baseType: !144, size: 32, offset: 288)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "formText", scope: !220, file: !134, line: 186, baseType: !144, size: 32, offset: 320)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !220, file: !134, line: 187, baseType: !144, size: 32, offset: 352)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !220, file: !134, line: 188, baseType: !237, size: 2112, offset: 384)
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !238, size: 2112, elements: !251)
!238 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !239, line: 27, baseType: !240)
!239 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !239, line: 20, size: 352, elements: !241)
!241 = !{!242, !244, !246, !247, !248, !249}
!242 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !240, file: !239, line: 21, baseType: !243, size: 32)
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 32)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !240, file: !239, line: 22, baseType: !245, size: 32, offset: 32)
!245 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 32)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !240, file: !239, line: 23, baseType: !225, size: 32, offset: 64)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !240, file: !239, line: 24, baseType: !225, size: 32, offset: 96)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !240, file: !239, line: 25, baseType: !225, size: 32, offset: 128)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !240, file: !239, line: 26, baseType: !250, size: 192, offset: 160)
!250 = !DICompositeType(tag: DW_TAG_array_type, baseType: !138, size: 192, elements: !251)
!251 = !{!252}
!252 = !DISubrange(count: 6)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !220, file: !134, line: 189, baseType: !138, size: 32, offset: 2496)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "guideTex", scope: !220, file: !134, line: 190, baseType: !255, size: 64, offset: 2528)
!255 = !DICompositeType(tag: DW_TAG_array_type, baseType: !256, size: 64, elements: !197)
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !257, size: 32)
!257 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !239, line: 50, baseType: !258)
!258 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !239, line: 47, size: 160, elements: !259)
!259 = !{!260, !264}
!260 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !258, file: !239, line: 48, baseType: !261, size: 128)
!261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !138, size: 128, elements: !262)
!262 = !{!263}
!263 = !DISubrange(count: 4)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !258, file: !239, line: 49, baseType: !243, size: 32, offset: 128)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !220, file: !134, line: 191, baseType: !138, size: 32, offset: 2592)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "texTree", scope: !220, file: !134, line: 192, baseType: !267, size: 832, offset: 2624)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !243, size: 832, elements: !48)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "texTitle", scope: !220, file: !134, line: 193, baseType: !269, size: 1216, offset: 3456)
!269 = !DICompositeType(tag: DW_TAG_array_type, baseType: !243, size: 1216, elements: !270)
!270 = !{!271}
!271 = !DISubrange(count: 38)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "texGuide", scope: !220, file: !134, line: 194, baseType: !273, size: 288, offset: 4672)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !243, size: 288, elements: !274)
!274 = !{!275}
!275 = !DISubrange(count: 9)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "texMoveA", scope: !220, file: !134, line: 195, baseType: !277, size: 192, offset: 4960)
!277 = !DICompositeType(tag: DW_TAG_array_type, baseType: !243, size: 192, elements: !251)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "texMoveB", scope: !220, file: !134, line: 196, baseType: !277, size: 192, offset: 5152)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "texVs", scope: !220, file: !134, line: 197, baseType: !280, size: 512, offset: 5344)
!280 = !DICompositeType(tag: DW_TAG_array_type, baseType: !243, size: 512, elements: !204)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !220, file: !134, line: 198, baseType: !138, size: 32, offset: 5856)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !220, file: !134, line: 199, baseType: !138, size: 32, offset: 5888)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "winSide", scope: !220, file: !134, line: 200, baseType: !138, size: 32, offset: 5920)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !220, file: !134, line: 201, baseType: !138, size: 32, offset: 5952)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !220, file: !134, line: 202, baseType: !138, size: 32, offset: 5984)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "talker", scope: !220, file: !134, line: 203, baseType: !138, size: 32, offset: 6016)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "gridCount", scope: !220, file: !134, line: 204, baseType: !138, size: 32, offset: 6048)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "grid", scope: !220, file: !134, line: 205, baseType: !289, size: 32, offset: 6080)
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 32)
!290 = !DIDerivedType(tag: DW_TAG_typedef, name: "BrkCell", file: !134, line: 61, baseType: !291)
!291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BrkCell", file: !134, line: 57, size: 288, elements: !292)
!292 = !{!293, !294, !295}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !291, file: !134, line: 58, baseType: !138, size: 32)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "formCount", scope: !291, file: !134, line: 59, baseType: !138, size: 32, offset: 32)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !291, file: !134, line: 60, baseType: !296, size: 224, offset: 64)
!296 = !DICompositeType(tag: DW_TAG_array_type, baseType: !138, size: 224, elements: !297)
!297 = !{!298}
!298 = !DISubrange(count: 7)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "gridOutCount", scope: !220, file: !134, line: 206, baseType: !138, size: 32, offset: 6112)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "gridBuf", scope: !220, file: !134, line: 207, baseType: !301, size: 47520, offset: 6144)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !290, size: 47520, elements: !302)
!302 = !{!303}
!303 = !DISubrange(count: 165)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !220, file: !134, line: 208, baseType: !138, size: 32, offset: 53664)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "started", scope: !220, file: !134, line: 209, baseType: !138, size: 32, offset: 53696)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !220, file: !134, line: 210, baseType: !138, size: 32, offset: 53728)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "loadState", scope: !220, file: !134, line: 211, baseType: !138, size: 32, offset: 53760)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !220, file: !134, line: 212, baseType: !138, size: 32, offset: 53792)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !220, file: !134, line: 213, baseType: !138, size: 32, offset: 53824)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "mcState", scope: !220, file: !134, line: 214, baseType: !138, size: 32, offset: 53856)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "scrollSpeed", scope: !220, file: !134, line: 215, baseType: !138, size: 32, offset: 53888)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !220, file: !134, line: 216, baseType: !179, size: 32, offset: 53920)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !220, file: !134, line: 217, baseType: !314, size: 64, offset: 53952)
!314 = !DICompositeType(tag: DW_TAG_array_type, baseType: !138, size: 64, elements: !197)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !220, file: !134, line: 218, baseType: !314, size: 64, offset: 54016)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "ents", scope: !220, file: !134, line: 219, baseType: !162, size: 5440, offset: 54080)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "matches", scope: !220, file: !134, line: 220, baseType: !186, size: 2048, offset: 59520)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "nameBox", scope: !220, file: !134, line: 221, baseType: !319, size: 2240, offset: 61568)
!319 = !DICompositeType(tag: DW_TAG_array_type, baseType: !320, size: 2240, elements: !197)
!320 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !239, line: 270, baseType: !321)
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !239, line: 268, size: 1120, elements: !322)
!322 = !{!323}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !321, file: !239, line: 269, baseType: !324, size: 1120)
!324 = !DICompositeType(tag: DW_TAG_array_type, baseType: !151, size: 1120, elements: !325)
!325 = !{!326}
!326 = !DISubrange(count: 140)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "formBox", scope: !220, file: !134, line: 222, baseType: !319, size: 2240, offset: 63808)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !220, file: !134, line: 223, baseType: !144, size: 32, offset: 66048)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "prize", scope: !220, file: !134, line: 224, baseType: !144, size: 32, offset: 66080)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !220, file: !134, line: 225, baseType: !331, size: 512, offset: 66112)
!331 = !DICompositeType(tag: DW_TAG_array_type, baseType: !332, size: 512, elements: !183)
!332 = !DIDerivedType(tag: DW_TAG_typedef, name: "BracketReward", file: !134, line: 175, baseType: !333)
!333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BracketReward", file: !134, line: 172, size: 64, elements: !334)
!334 = !{!335, !336}
!335 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !333, file: !134, line: 173, baseType: !138, size: 32)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !333, file: !134, line: 174, baseType: !138, size: 32, offset: 32)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "rewardCount", scope: !220, file: !134, line: 226, baseType: !138, size: 32, offset: 66624)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "rewardIdx", scope: !220, file: !134, line: 227, baseType: !138, size: 32, offset: 66656)
!339 = !{!340, !341, !347, !356, !360, !362, !363, !370, !375, !378, !379, !382, !383, !386, !387, !392, !393}
!340 = !DILocalVariable(name: "b", arg: 1, scope: !215, file: !2, line: 13, type: !218)
!341 = !DILocalVariable(name: "ref", scope: !215, file: !2, line: 14, type: !342)
!342 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !239, line: 35, baseType: !343)
!343 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !239, line: 32, size: 64, elements: !344)
!344 = !{!345, !346}
!345 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !343, file: !239, line: 33, baseType: !138, size: 32)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !343, file: !239, line: 34, baseType: !138, size: 32, offset: 32)
!347 = !DILocalVariable(name: "uv", scope: !215, file: !2, line: 15, type: !348)
!348 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !239, line: 44, baseType: !349)
!349 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !239, line: 38, size: 160, elements: !350)
!350 = !{!351, !352, !353, !354, !355}
!351 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !349, file: !239, line: 39, baseType: !138, size: 32)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !349, file: !239, line: 40, baseType: !138, size: 32, offset: 32)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !349, file: !239, line: 41, baseType: !138, size: 32, offset: 64)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !349, file: !239, line: 42, baseType: !138, size: 32, offset: 96)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !349, file: !239, line: 43, baseType: !138, size: 32, offset: 128)
!356 = !DILocalVariable(name: "name", scope: !215, file: !2, line: 16, type: !357)
!357 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 512, elements: !358)
!358 = !{!359}
!359 = !DISubrange(count: 64)
!360 = !DILocalVariable(name: "flash", scope: !215, file: !2, line: 17, type: !361)
!361 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !238, size: 32)
!362 = !DILocalVariable(name: "i", scope: !215, file: !2, line: 18, type: !138)
!363 = !DILocalVariable(name: "clip", scope: !364, file: !2, line: 51, type: !369)
!364 = distinct !DILexicalBlock(scope: !365, file: !2, line: 50, column: 31)
!365 = distinct !DILexicalBlock(scope: !366, file: !2, line: 50, column: 17)
!366 = distinct !DILexicalBlock(scope: !367, file: !2, line: 49, column: 33)
!367 = distinct !DILexicalBlock(scope: !368, file: !2, line: 49, column: 9)
!368 = distinct !DILexicalBlock(scope: !215, file: !2, line: 43, column: 65)
!369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!370 = !DILocalVariable(name: "clip", scope: !371, file: !2, line: 63, type: !369)
!371 = distinct !DILexicalBlock(scope: !372, file: !2, line: 62, column: 31)
!372 = distinct !DILexicalBlock(scope: !373, file: !2, line: 62, column: 17)
!373 = distinct !DILexicalBlock(scope: !374, file: !2, line: 61, column: 33)
!374 = distinct !DILexicalBlock(scope: !368, file: !2, line: 61, column: 9)
!375 = !DILocalVariable(name: "x", scope: !376, file: !2, line: 116, type: !138)
!376 = distinct !DILexicalBlock(scope: !377, file: !2, line: 115, column: 30)
!377 = distinct !DILexicalBlock(scope: !215, file: !2, line: 115, column: 5)
!378 = !DILocalVariable(name: "y", scope: !376, file: !2, line: 117, type: !138)
!379 = !DILocalVariable(name: "x", scope: !380, file: !2, line: 147, type: !138)
!380 = distinct !DILexicalBlock(scope: !381, file: !2, line: 146, column: 32)
!381 = distinct !DILexicalBlock(scope: !215, file: !2, line: 146, column: 9)
!382 = !DILocalVariable(name: "y", scope: !380, file: !2, line: 148, type: !138)
!383 = !DILocalVariable(name: "x", scope: !384, file: !2, line: 167, type: !138)
!384 = distinct !DILexicalBlock(scope: !385, file: !2, line: 166, column: 32)
!385 = distinct !DILexicalBlock(scope: !215, file: !2, line: 166, column: 9)
!386 = !DILocalVariable(name: "y", scope: !384, file: !2, line: 168, type: !138)
!387 = !DILocalVariable(name: "chara", scope: !388, file: !2, line: 190, type: !138)
!388 = distinct !DILexicalBlock(scope: !389, file: !2, line: 189, column: 33)
!389 = distinct !DILexicalBlock(scope: !390, file: !2, line: 189, column: 9)
!390 = distinct !DILexicalBlock(scope: !391, file: !2, line: 188, column: 32)
!391 = distinct !DILexicalBlock(scope: !215, file: !2, line: 188, column: 9)
!392 = !DILocalVariable(name: "cols", scope: !388, file: !2, line: 191, type: !138)
!393 = !DILocalVariable(name: "plate", scope: !388, file: !2, line: 192, type: !138)
!394 = distinct !DIAssignID()
!395 = !DILocation(line: 0, scope: !215)
!396 = distinct !DIAssignID()
!397 = distinct !DIAssignID()
!398 = !DILocation(line: 14, column: 5, scope: !215)
!399 = !DILocation(line: 15, column: 5, scope: !215)
!400 = !DILocation(line: 16, column: 5, scope: !215)
!401 = !DILocation(line: 21, column: 17, scope: !215)
!402 = !DILocation(line: 21, column: 14, scope: !215, atomGroup: 1, atomRank: 3)
!403 = !DILocation(line: 22, column: 11, scope: !215, atomGroup: 2, atomRank: 1)
!404 = distinct !DIAssignID()
!405 = !DILocation(line: 23, column: 16, scope: !215)
!406 = !DILocation(line: 23, column: 22, scope: !215, atomGroup: 3, atomRank: 2)
!407 = !DILocation(line: 23, column: 8, scope: !215)
!408 = !DILocation(line: 23, column: 11, scope: !215, atomGroup: 3, atomRank: 1)
!409 = distinct !DIAssignID()
!410 = !DILocation(line: 24, column: 8, scope: !215)
!411 = !DILocation(line: 24, column: 11, scope: !215, atomGroup: 4, atomRank: 1)
!412 = distinct !DIAssignID()
!413 = !DILocation(line: 25, column: 19, scope: !215, atomGroup: 5, atomRank: 2)
!414 = !DILocation(line: 25, column: 8, scope: !215)
!415 = !DILocation(line: 25, column: 11, scope: !215, atomGroup: 5, atomRank: 1)
!416 = distinct !DIAssignID()
!417 = !DILocation(line: 26, column: 5, scope: !215)
!418 = !DILocation(line: 27, column: 5, scope: !215)
!419 = !DILocation(line: 28, column: 11, scope: !215, atomGroup: 6, atomRank: 1)
!420 = distinct !DIAssignID()
!421 = !DILocation(line: 29, column: 11, scope: !215, atomGroup: 7, atomRank: 1)
!422 = distinct !DIAssignID()
!423 = !DILocation(line: 30, column: 11, scope: !215, atomGroup: 8, atomRank: 1)
!424 = distinct !DIAssignID()
!425 = !DILocation(line: 31, column: 11, scope: !215, atomGroup: 9, atomRank: 1)
!426 = distinct !DIAssignID()
!427 = !DILocation(line: 32, column: 5, scope: !215)
!428 = !DILocation(line: 33, column: 5, scope: !215)
!429 = !DILocation(line: 34, column: 17, scope: !215)
!430 = !DILocation(line: 34, column: 13, scope: !215, atomGroup: 10, atomRank: 2)
!431 = !DILocation(line: 34, column: 11, scope: !215, atomGroup: 10, atomRank: 1)
!432 = distinct !DIAssignID()
!433 = !DILocation(line: 35, column: 19, scope: !215, atomGroup: 11, atomRank: 2)
!434 = !DILocation(line: 35, column: 11, scope: !215, atomGroup: 11, atomRank: 1)
!435 = distinct !DIAssignID()
!436 = !DILocation(line: 36, column: 11, scope: !215, atomGroup: 12, atomRank: 1)
!437 = distinct !DIAssignID()
!438 = !DILocation(line: 37, column: 11, scope: !215, atomGroup: 13, atomRank: 1)
!439 = distinct !DIAssignID()
!440 = !DILocation(line: 38, column: 5, scope: !215)
!441 = !DILocation(line: 39, column: 5, scope: !215)
!442 = !DILocation(line: 42, column: 14, scope: !215, atomGroup: 14, atomRank: 3)
!443 = !DILocation(line: 43, column: 47, scope: !215)
!444 = !DILocation(line: 43, column: 59, scope: !215)
!445 = !DILocation(line: 43, column: 59, scope: !215, atomGroup: 15, atomRank: 2)
!446 = !DILocation(line: 43, column: 5, scope: !215, atomGroup: 15, atomRank: 1)
!447 = !DILocation(line: 62, column: 20, scope: !372)
!448 = !DILocation(line: 62, column: 25, scope: !372, atomGroup: 28, atomRank: 2)
!449 = !DILocation(line: 62, column: 25, scope: !372, atomGroup: 28, atomRank: 1)
!450 = !DILocation(line: 50, column: 20, scope: !365)
!451 = !DILocation(line: 50, column: 25, scope: !365, atomGroup: 20, atomRank: 2)
!452 = !DILocation(line: 50, column: 25, scope: !365, atomGroup: 20, atomRank: 1)
!453 = !DILocation(line: 45, column: 9, scope: !368)
!454 = !DILocation(line: 46, column: 41, scope: !368)
!455 = !DILocation(line: 46, column: 9, scope: !368)
!456 = !DILocation(line: 47, column: 9, scope: !368, atomGroup: 16, atomRank: 1)
!457 = !DILocation(line: 0, scope: !364)
!458 = !DILocation(line: 53, column: 17, scope: !364)
!459 = !DILocation(line: 54, column: 17, scope: !364)
!460 = !DILocation(line: 55, column: 17, scope: !364)
!461 = !DILocation(line: 56, column: 17, scope: !364)
!462 = !DILocation(line: 57, column: 13, scope: !364)
!463 = !DILocation(line: 50, column: 25, scope: !365, atomGroup: 160, atomRank: 2)
!464 = !DILocation(line: 50, column: 25, scope: !365, atomGroup: 160, atomRank: 1)
!465 = !DILocation(line: 0, scope: !371)
!466 = !DILocation(line: 65, column: 17, scope: !371)
!467 = !DILocation(line: 66, column: 17, scope: !371)
!468 = !DILocation(line: 67, column: 17, scope: !371)
!469 = !DILocation(line: 68, column: 17, scope: !371)
!470 = !DILocation(line: 69, column: 13, scope: !371)
!471 = !DILocation(line: 62, column: 25, scope: !372, atomGroup: 155, atomRank: 2)
!472 = !DILocation(line: 62, column: 25, scope: !372, atomGroup: 155, atomRank: 1)
!473 = !DILocation(line: 73, column: 9, scope: !368)
!474 = !DILocation(line: 74, column: 41, scope: !368)
!475 = !DILocation(line: 74, column: 9, scope: !368)
!476 = !DILocation(line: 75, column: 9, scope: !368, atomGroup: 33, atomRank: 1)
!477 = !DILocation(line: 78, column: 13, scope: !478)
!478 = distinct !DILexicalBlock(scope: !479, file: !2, line: 77, column: 33)
!479 = distinct !DILexicalBlock(scope: !368, file: !2, line: 77, column: 9)
!480 = !DILocation(line: 80, column: 13, scope: !478)
!481 = !DILocation(line: 81, column: 13, scope: !478)
!482 = !DILocation(line: 84, column: 20, scope: !483)
!483 = distinct !DILexicalBlock(scope: !478, file: !2, line: 84, column: 17)
!484 = !DILocation(line: 84, column: 27, scope: !483, atomGroup: 39, atomRank: 2)
!485 = !DILocation(line: 84, column: 27, scope: !483, atomGroup: 39, atomRank: 1)
!486 = !DILocation(line: 85, column: 17, scope: !487)
!487 = distinct !DILexicalBlock(scope: !483, file: !2, line: 84, column: 33)
!488 = !DILocation(line: 86, column: 13, scope: !487)
!489 = !DILocation(line: 87, column: 17, scope: !490)
!490 = distinct !DILexicalBlock(scope: !483, file: !2, line: 86, column: 20)
!491 = !DILocation(line: 79, column: 37, scope: !478)
!492 = !DILocation(line: 79, column: 34, scope: !478)
!493 = !DILocation(line: 80, column: 43, scope: !478)
!494 = !DILocation(line: 82, column: 37, scope: !478)
!495 = !DILocation(line: 82, column: 34, scope: !478)
!496 = !DILocation(line: 84, column: 27, scope: !483, atomGroup: 151, atomRank: 2)
!497 = !DILocation(line: 84, column: 27, scope: !483, atomGroup: 151, atomRank: 1)
!498 = !DILocation(line: 85, column: 46, scope: !487)
!499 = !DILocation(line: 95, column: 36, scope: !215)
!500 = !DILocation(line: 95, column: 28, scope: !215)
!501 = !DILocation(line: 95, column: 5, scope: !215)
!502 = !DILocation(line: 96, column: 5, scope: !215)
!503 = !DILocation(line: 97, column: 47, scope: !215)
!504 = !DILocation(line: 97, column: 39, scope: !215)
!505 = !DILocation(line: 97, column: 38, scope: !215)
!506 = !DILocation(line: 97, column: 5, scope: !215)
!507 = !DILocation(line: 99, column: 15, scope: !508, atomGroup: 47, atomRank: 1)
!508 = distinct !DILexicalBlock(scope: !509, file: !2, line: 98, column: 29)
!509 = distinct !DILexicalBlock(scope: !215, file: !2, line: 98, column: 5)
!510 = distinct !DIAssignID()
!511 = !DILocation(line: 100, column: 15, scope: !508, atomGroup: 48, atomRank: 1)
!512 = distinct !DIAssignID()
!513 = !DILocation(line: 101, column: 15, scope: !508, atomGroup: 49, atomRank: 1)
!514 = distinct !DIAssignID()
!515 = !DILocation(line: 102, column: 15, scope: !508, atomGroup: 50, atomRank: 1)
!516 = distinct !DIAssignID()
!517 = !DILocation(line: 103, column: 9, scope: !508)
!518 = !DILocation(line: 104, column: 9, scope: !508)
!519 = !DILocation(line: 105, column: 16, scope: !520)
!520 = distinct !DILexicalBlock(scope: !508, file: !2, line: 105, column: 13)
!521 = !DILocation(line: 105, column: 22, scope: !520)
!522 = !DILocation(line: 105, column: 22, scope: !520, atomGroup: 51, atomRank: 2)
!523 = !DILocation(line: 105, column: 22, scope: !520, atomGroup: 51, atomRank: 1)
!524 = !DILocation(line: 106, column: 26, scope: !525)
!525 = distinct !DILexicalBlock(scope: !526, file: !2, line: 106, column: 17)
!526 = distinct !DILexicalBlock(scope: !520, file: !2, line: 105, column: 27)
!527 = !DILocation(line: 106, column: 18, scope: !525)
!528 = !DILocation(line: 106, column: 33, scope: !525, atomGroup: 52, atomRank: 2)
!529 = !DILocation(line: 0, scope: !520)
!530 = !DILocation(line: 99, column: 15, scope: !508, atomGroup: 165, atomRank: 1)
!531 = !DILocation(line: 100, column: 15, scope: !508, atomGroup: 166, atomRank: 1)
!532 = !DILocation(line: 101, column: 15, scope: !508, atomGroup: 167, atomRank: 1)
!533 = !DILocation(line: 102, column: 15, scope: !508, atomGroup: 168, atomRank: 1)
!534 = !DILocation(line: 105, column: 22, scope: !520, atomGroup: 169, atomRank: 2)
!535 = !DILocation(line: 105, column: 22, scope: !520, atomGroup: 169, atomRank: 1)
!536 = !DILocation(line: 115, column: 5, scope: !215, atomGroup: 142, atomRank: 1)
!537 = !DILocation(line: 119, column: 9, scope: !376)
!538 = !DILocation(line: 120, column: 9, scope: !376)
!539 = !DILocation(line: 121, column: 14, scope: !540)
!540 = distinct !DILexicalBlock(scope: !376, file: !2, line: 121, column: 13)
!541 = !DILocation(line: 121, column: 28, scope: !540)
!542 = !DILocation(line: 121, column: 34, scope: !540)
!543 = !DILocation(line: 121, column: 34, scope: !540, atomGroup: 61, atomRank: 2)
!544 = !DILocation(line: 121, column: 34, scope: !540, atomGroup: 61, atomRank: 1)
!545 = !DILocation(line: 122, column: 37, scope: !546)
!546 = distinct !DILexicalBlock(scope: !540, file: !2, line: 121, column: 39)
!547 = !DILocation(line: 122, column: 44, scope: !546)
!548 = !DILocation(line: 122, column: 49, scope: !546, atomGroup: 62, atomRank: 2)
!549 = !DILocation(line: 122, column: 19, scope: !546, atomGroup: 62, atomRank: 1)
!550 = distinct !DIAssignID()
!551 = !DILocation(line: 123, column: 44, scope: !546)
!552 = !DILocation(line: 123, column: 49, scope: !546, atomGroup: 63, atomRank: 2)
!553 = !DILocation(line: 123, column: 19, scope: !546, atomGroup: 63, atomRank: 1)
!554 = distinct !DIAssignID()
!555 = !DILocation(line: 124, column: 27, scope: !546, atomGroup: 64, atomRank: 2)
!556 = !DILocation(line: 124, column: 19, scope: !546, atomGroup: 64, atomRank: 1)
!557 = distinct !DIAssignID()
!558 = !DILocation(line: 125, column: 27, scope: !546, atomGroup: 65, atomRank: 2)
!559 = !DILocation(line: 125, column: 19, scope: !546, atomGroup: 65, atomRank: 1)
!560 = distinct !DIAssignID()
!561 = !DILocation(line: 126, column: 13, scope: !546)
!562 = !DILocation(line: 127, column: 13, scope: !546)
!563 = !DILocation(line: 128, column: 9, scope: !546)
!564 = !DILocation(line: 129, column: 9, scope: !376)
!565 = !DILocation(line: 130, column: 9, scope: !376)
!566 = !DILocation(line: 131, column: 44, scope: !376)
!567 = !DILocation(line: 131, column: 13, scope: !376, atomGroup: 66, atomRank: 2)
!568 = !DILocation(line: 0, scope: !376)
!569 = !DILocation(line: 132, column: 44, scope: !376)
!570 = !DILocation(line: 132, column: 13, scope: !376, atomGroup: 67, atomRank: 2)
!571 = !DILocation(line: 133, column: 9, scope: !376)
!572 = !DILocation(line: 134, column: 28, scope: !573)
!573 = distinct !DILexicalBlock(scope: !376, file: !2, line: 134, column: 13)
!574 = !DILocation(line: 134, column: 34, scope: !573)
!575 = !DILocation(line: 134, column: 34, scope: !573, atomGroup: 68, atomRank: 2)
!576 = !DILocation(line: 134, column: 34, scope: !573, atomGroup: 68, atomRank: 1)
!577 = !DILocation(line: 135, column: 13, scope: !578)
!578 = distinct !DILexicalBlock(scope: !573, file: !2, line: 134, column: 39)
!579 = !DILocation(line: 136, column: 9, scope: !578)
!580 = !DILocation(line: 137, column: 13, scope: !581)
!581 = distinct !DILexicalBlock(scope: !573, file: !2, line: 136, column: 16)
!582 = !DILocation(line: 138, column: 32, scope: !583)
!583 = distinct !DILexicalBlock(scope: !581, file: !2, line: 138, column: 17)
!584 = !DILocation(line: 138, column: 38, scope: !583)
!585 = !DILocation(line: 138, column: 38, scope: !583, atomGroup: 69, atomRank: 2)
!586 = !DILocation(line: 138, column: 38, scope: !583, atomGroup: 69, atomRank: 1)
!587 = !DILocation(line: 139, column: 17, scope: !588)
!588 = distinct !DILexicalBlock(scope: !583, file: !2, line: 138, column: 43)
!589 = !DILocation(line: 140, column: 13, scope: !588)
!590 = !DILocation(line: 115, column: 26, scope: !377, atomGroup: 70, atomRank: 2)
!591 = !DILocation(line: 115, column: 19, scope: !377, atomGroup: 59, atomRank: 1)
!592 = !DILocation(line: 115, column: 5, scope: !215, atomGroup: 60, atomRank: 1)
!593 = distinct !{!593, !594, !595}
!594 = !DILocation(line: 115, column: 5, scope: !215)
!595 = !DILocation(line: 142, column: 5, scope: !215)
!596 = !DILocation(line: 145, column: 14, scope: !215, atomGroup: 72, atomRank: 3)
!597 = !DILocation(line: 146, column: 21, scope: !381)
!598 = !DILocation(line: 146, column: 27, scope: !381)
!599 = !DILocation(line: 146, column: 27, scope: !381, atomGroup: 73, atomRank: 2)
!600 = !DILocation(line: 146, column: 27, scope: !381, atomGroup: 73, atomRank: 1)
!601 = !DILocation(line: 151, column: 45, scope: !602)
!602 = distinct !DILexicalBlock(scope: !603, file: !2, line: 151, column: 17)
!603 = distinct !DILexicalBlock(scope: !604, file: !2, line: 150, column: 33)
!604 = distinct !DILexicalBlock(scope: !380, file: !2, line: 150, column: 9)
!605 = !DILocation(line: 151, column: 29, scope: !602)
!606 = !DILocation(line: 151, column: 53, scope: !602)
!607 = !DILocation(line: 151, column: 28, scope: !602)
!608 = !DILocation(line: 151, column: 18, scope: !602)
!609 = !DILocation(line: 151, column: 62, scope: !602)
!610 = !DILocation(line: 151, column: 68, scope: !602)
!611 = !DILocation(line: 151, column: 68, scope: !602, atomGroup: 77, atomRank: 2)
!612 = !DILocation(line: 151, column: 68, scope: !602, atomGroup: 77, atomRank: 1)
!613 = !DILocation(line: 152, column: 71, scope: !614)
!614 = distinct !DILexicalBlock(scope: !602, file: !2, line: 151, column: 73)
!615 = !DILocation(line: 152, column: 78, scope: !614)
!616 = !DILocation(line: 152, column: 83, scope: !614, atomGroup: 78, atomRank: 2)
!617 = !DILocation(line: 152, column: 23, scope: !614, atomGroup: 78, atomRank: 1)
!618 = distinct !DIAssignID()
!619 = !DILocation(line: 153, column: 78, scope: !614)
!620 = !DILocation(line: 153, column: 83, scope: !614, atomGroup: 79, atomRank: 2)
!621 = !DILocation(line: 153, column: 23, scope: !614, atomGroup: 79, atomRank: 1)
!622 = distinct !DIAssignID()
!623 = !DILocation(line: 154, column: 31, scope: !614, atomGroup: 80, atomRank: 2)
!624 = !DILocation(line: 154, column: 23, scope: !614, atomGroup: 80, atomRank: 1)
!625 = distinct !DIAssignID()
!626 = !DILocation(line: 155, column: 31, scope: !614, atomGroup: 81, atomRank: 2)
!627 = !DILocation(line: 155, column: 23, scope: !614, atomGroup: 81, atomRank: 1)
!628 = distinct !DIAssignID()
!629 = !DILocation(line: 156, column: 17, scope: !614)
!630 = !DILocation(line: 157, column: 17, scope: !614)
!631 = !DILocation(line: 158, column: 17, scope: !614)
!632 = !DILocation(line: 159, column: 13, scope: !614)
!633 = !DILocation(line: 151, column: 68, scope: !602, atomGroup: 174, atomRank: 2)
!634 = !DILocation(line: 151, column: 68, scope: !602, atomGroup: 174, atomRank: 1)
!635 = !DILocation(line: 152, column: 83, scope: !614, atomGroup: 175, atomRank: 2)
!636 = !DILocation(line: 152, column: 23, scope: !614, atomGroup: 175, atomRank: 1)
!637 = !DILocation(line: 153, column: 83, scope: !614, atomGroup: 176, atomRank: 2)
!638 = !DILocation(line: 153, column: 23, scope: !614, atomGroup: 176, atomRank: 1)
!639 = !DILocation(line: 154, column: 31, scope: !614, atomGroup: 177, atomRank: 2)
!640 = !DILocation(line: 154, column: 23, scope: !614, atomGroup: 177, atomRank: 1)
!641 = !DILocation(line: 155, column: 31, scope: !614, atomGroup: 178, atomRank: 2)
!642 = !DILocation(line: 155, column: 23, scope: !614, atomGroup: 178, atomRank: 1)
!643 = !DILocation(line: 161, column: 57, scope: !380)
!644 = !DILocation(line: 161, column: 41, scope: !380)
!645 = !DILocation(line: 161, column: 44, scope: !380)
!646 = !DILocation(line: 161, column: 65, scope: !380)
!647 = !DILocation(line: 161, column: 40, scope: !380)
!648 = !DILocation(line: 161, column: 30, scope: !380)
!649 = !DILocation(line: 161, column: 74, scope: !380)
!650 = !DILocation(line: 161, column: 13, scope: !380)
!651 = !DILocation(line: 161, column: 89, scope: !380)
!652 = !DILocation(line: 161, column: 81, scope: !380)
!653 = !DILocation(line: 161, column: 79, scope: !380, atomGroup: 84, atomRank: 2)
!654 = !DILocation(line: 0, scope: !380)
!655 = !DILocation(line: 162, column: 57, scope: !380)
!656 = !DILocation(line: 162, column: 41, scope: !380)
!657 = !DILocation(line: 162, column: 65, scope: !380)
!658 = !DILocation(line: 162, column: 40, scope: !380)
!659 = !DILocation(line: 162, column: 30, scope: !380)
!660 = !DILocation(line: 162, column: 74, scope: !380)
!661 = !DILocation(line: 162, column: 13, scope: !380, atomGroup: 85, atomRank: 2)
!662 = !DILocation(line: 163, column: 9, scope: !380)
!663 = !DILocation(line: 164, column: 5, scope: !380)
!664 = !DILocation(line: 165, column: 14, scope: !215, atomGroup: 86, atomRank: 3)
!665 = !DILocation(line: 166, column: 21, scope: !385)
!666 = !DILocation(line: 166, column: 27, scope: !385)
!667 = !DILocation(line: 166, column: 27, scope: !385, atomGroup: 87, atomRank: 2)
!668 = !DILocation(line: 166, column: 27, scope: !385, atomGroup: 87, atomRank: 1)
!669 = !DILocation(line: 171, column: 45, scope: !670)
!670 = distinct !DILexicalBlock(scope: !671, file: !2, line: 171, column: 17)
!671 = distinct !DILexicalBlock(scope: !672, file: !2, line: 170, column: 33)
!672 = distinct !DILexicalBlock(scope: !384, file: !2, line: 170, column: 9)
!673 = !DILocation(line: 171, column: 29, scope: !670)
!674 = !DILocation(line: 171, column: 53, scope: !670)
!675 = !DILocation(line: 171, column: 28, scope: !670)
!676 = !DILocation(line: 171, column: 18, scope: !670)
!677 = !DILocation(line: 171, column: 62, scope: !670)
!678 = !DILocation(line: 171, column: 68, scope: !670)
!679 = !DILocation(line: 171, column: 68, scope: !670, atomGroup: 91, atomRank: 2)
!680 = !DILocation(line: 171, column: 68, scope: !670, atomGroup: 91, atomRank: 1)
!681 = !DILocation(line: 172, column: 71, scope: !682)
!682 = distinct !DILexicalBlock(scope: !670, file: !2, line: 171, column: 73)
!683 = !DILocation(line: 172, column: 78, scope: !682)
!684 = !DILocation(line: 172, column: 83, scope: !682, atomGroup: 92, atomRank: 2)
!685 = !DILocation(line: 172, column: 23, scope: !682, atomGroup: 92, atomRank: 1)
!686 = distinct !DIAssignID()
!687 = !DILocation(line: 173, column: 78, scope: !682)
!688 = !DILocation(line: 173, column: 83, scope: !682, atomGroup: 93, atomRank: 2)
!689 = !DILocation(line: 173, column: 23, scope: !682, atomGroup: 93, atomRank: 1)
!690 = distinct !DIAssignID()
!691 = !DILocation(line: 174, column: 31, scope: !682, atomGroup: 94, atomRank: 2)
!692 = !DILocation(line: 174, column: 23, scope: !682, atomGroup: 94, atomRank: 1)
!693 = distinct !DIAssignID()
!694 = !DILocation(line: 175, column: 31, scope: !682, atomGroup: 95, atomRank: 2)
!695 = !DILocation(line: 175, column: 23, scope: !682, atomGroup: 95, atomRank: 1)
!696 = distinct !DIAssignID()
!697 = !DILocation(line: 176, column: 17, scope: !682)
!698 = !DILocation(line: 177, column: 17, scope: !682)
!699 = !DILocation(line: 178, column: 17, scope: !682)
!700 = !DILocation(line: 179, column: 13, scope: !682)
!701 = !DILocation(line: 171, column: 68, scope: !670, atomGroup: 182, atomRank: 2)
!702 = !DILocation(line: 171, column: 68, scope: !670, atomGroup: 182, atomRank: 1)
!703 = !DILocation(line: 172, column: 83, scope: !682, atomGroup: 183, atomRank: 2)
!704 = !DILocation(line: 172, column: 23, scope: !682, atomGroup: 183, atomRank: 1)
!705 = !DILocation(line: 173, column: 83, scope: !682, atomGroup: 184, atomRank: 2)
!706 = !DILocation(line: 173, column: 23, scope: !682, atomGroup: 184, atomRank: 1)
!707 = !DILocation(line: 174, column: 31, scope: !682, atomGroup: 185, atomRank: 2)
!708 = !DILocation(line: 174, column: 23, scope: !682, atomGroup: 185, atomRank: 1)
!709 = !DILocation(line: 175, column: 31, scope: !682, atomGroup: 186, atomRank: 2)
!710 = !DILocation(line: 175, column: 23, scope: !682, atomGroup: 186, atomRank: 1)
!711 = !DILocation(line: 181, column: 57, scope: !384)
!712 = !DILocation(line: 181, column: 41, scope: !384)
!713 = !DILocation(line: 181, column: 44, scope: !384)
!714 = !DILocation(line: 181, column: 65, scope: !384)
!715 = !DILocation(line: 181, column: 40, scope: !384)
!716 = !DILocation(line: 181, column: 30, scope: !384)
!717 = !DILocation(line: 181, column: 74, scope: !384)
!718 = !DILocation(line: 181, column: 13, scope: !384)
!719 = !DILocation(line: 181, column: 89, scope: !384)
!720 = !DILocation(line: 181, column: 81, scope: !384)
!721 = !DILocation(line: 181, column: 79, scope: !384, atomGroup: 98, atomRank: 2)
!722 = !DILocation(line: 0, scope: !384)
!723 = !DILocation(line: 182, column: 57, scope: !384)
!724 = !DILocation(line: 182, column: 41, scope: !384)
!725 = !DILocation(line: 182, column: 65, scope: !384)
!726 = !DILocation(line: 182, column: 40, scope: !384)
!727 = !DILocation(line: 182, column: 30, scope: !384)
!728 = !DILocation(line: 182, column: 74, scope: !384)
!729 = !DILocation(line: 182, column: 13, scope: !384, atomGroup: 99, atomRank: 2)
!730 = !DILocation(line: 183, column: 9, scope: !384)
!731 = !DILocation(line: 184, column: 5, scope: !384)
!732 = !DILocation(line: 187, column: 14, scope: !215, atomGroup: 100, atomRank: 3)
!733 = !DILocation(line: 188, column: 21, scope: !391)
!734 = !DILocation(line: 188, column: 27, scope: !391)
!735 = !DILocation(line: 188, column: 27, scope: !391, atomGroup: 101, atomRank: 2)
!736 = !DILocation(line: 188, column: 27, scope: !391, atomGroup: 101, atomRank: 1)
!737 = !DILocation(line: 189, column: 9, scope: !390, atomGroup: 148, atomRank: 1)
!738 = !DILocation(line: 190, column: 53, scope: !388)
!739 = !DILocation(line: 190, column: 37, scope: !388)
!740 = !DILocation(line: 190, column: 61, scope: !388)
!741 = !DILocation(line: 190, column: 36, scope: !388)
!742 = !DILocation(line: 190, column: 26, scope: !388)
!743 = !DILocation(line: 0, scope: !388)
!744 = !DILocation(line: 194, column: 62, scope: !745)
!745 = distinct !DILexicalBlock(scope: !388, file: !2, line: 194, column: 17)
!746 = !DILocation(line: 194, column: 68, scope: !745)
!747 = !DILocation(line: 194, column: 68, scope: !745, atomGroup: 107, atomRank: 2)
!748 = !DILocation(line: 194, column: 68, scope: !745, atomGroup: 107, atomRank: 1)
!749 = !DILocation(line: 190, column: 70, scope: !388)
!750 = !DILocation(line: 190, column: 70, scope: !388, atomGroup: 105, atomRank: 2)
!751 = !DILocation(line: 198, column: 17, scope: !752, atomGroup: 109, atomRank: 1)
!752 = distinct !DILexicalBlock(scope: !745, file: !2, line: 196, column: 20)
!753 = !DILocation(line: 202, column: 21, scope: !754, atomGroup: 111, atomRank: 1)
!754 = distinct !DILexicalBlock(scope: !752, file: !2, line: 198, column: 32)
!755 = !DILocation(line: 206, column: 21, scope: !754, atomGroup: 113, atomRank: 1)
!756 = !DILocation(line: 209, column: 39, scope: !388)
!757 = !DILocation(line: 209, column: 13, scope: !388)
!758 = !DILocation(line: 210, column: 59, scope: !388)
!759 = !DILocation(line: 210, column: 13, scope: !388)
!760 = !DILocation(line: 211, column: 39, scope: !388)
!761 = !DILocation(line: 211, column: 13, scope: !388)
!762 = !DILocation(line: 212, column: 59, scope: !388)
!763 = !DILocation(line: 212, column: 13, scope: !388)
!764 = !DILocation(line: 213, column: 45, scope: !765)
!765 = distinct !DILexicalBlock(scope: !388, file: !2, line: 213, column: 17)
!766 = !DILocation(line: 213, column: 29, scope: !765)
!767 = !DILocation(line: 213, column: 53, scope: !765)
!768 = !DILocation(line: 213, column: 28, scope: !765)
!769 = !DILocation(line: 213, column: 18, scope: !765)
!770 = !DILocation(line: 213, column: 62, scope: !765)
!771 = !DILocation(line: 213, column: 68, scope: !765)
!772 = !DILocation(line: 213, column: 68, scope: !765, atomGroup: 114, atomRank: 2)
!773 = !DILocation(line: 213, column: 68, scope: !765, atomGroup: 114, atomRank: 1)
!774 = !DILocation(line: 214, column: 71, scope: !775)
!775 = distinct !DILexicalBlock(scope: !765, file: !2, line: 213, column: 73)
!776 = !DILocation(line: 214, column: 78, scope: !775)
!777 = !DILocation(line: 214, column: 86, scope: !775, atomGroup: 115, atomRank: 2)
!778 = distinct !DIAssignID()
!779 = !DILocation(line: 215, column: 78, scope: !775)
!780 = !DILocation(line: 215, column: 86, scope: !775, atomGroup: 116, atomRank: 2)
!781 = distinct !DIAssignID()
!782 = !DILocation(line: 216, column: 31, scope: !775, atomGroup: 117, atomRank: 2)
!783 = distinct !DIAssignID()
!784 = !DILocation(line: 217, column: 31, scope: !775, atomGroup: 118, atomRank: 2)
!785 = distinct !DIAssignID()
!786 = !DILocation(line: 218, column: 13, scope: !775)
!787 = !DILocation(line: 0, scope: !765)
!788 = !DILocation(line: 224, column: 39, scope: !388)
!789 = !DILocation(line: 224, column: 13, scope: !388)
!790 = !DILocation(line: 225, column: 13, scope: !388)
!791 = !DILocation(line: 226, column: 20, scope: !792)
!792 = distinct !DILexicalBlock(scope: !388, file: !2, line: 226, column: 17)
!793 = !DILocation(line: 226, column: 26, scope: !792, atomGroup: 123, atomRank: 2)
!794 = !DILocation(line: 0, scope: !792)
!795 = !DILocation(line: 226, column: 26, scope: !792, atomGroup: 123, atomRank: 1)
!796 = !DILocation(line: 231, column: 19, scope: !388, atomGroup: 126, atomRank: 1)
!797 = distinct !DIAssignID()
!798 = !DILocation(line: 232, column: 19, scope: !388, atomGroup: 127, atomRank: 1)
!799 = distinct !DIAssignID()
!800 = !DILocation(line: 233, column: 27, scope: !388, atomGroup: 128, atomRank: 2)
!801 = !DILocation(line: 233, column: 19, scope: !388, atomGroup: 128, atomRank: 1)
!802 = distinct !DIAssignID()
!803 = !DILocation(line: 234, column: 27, scope: !388, atomGroup: 129, atomRank: 2)
!804 = !DILocation(line: 234, column: 19, scope: !388, atomGroup: 129, atomRank: 1)
!805 = distinct !DIAssignID()
!806 = !DILocation(line: 235, column: 39, scope: !388)
!807 = !DILocation(line: 235, column: 13, scope: !388)
!808 = !DILocation(line: 236, column: 13, scope: !388)
!809 = !DILocation(line: 189, column: 9, scope: !390, atomGroup: 104, atomRank: 1)
!810 = distinct !{!810, !811, !812}
!811 = !DILocation(line: 189, column: 9, scope: !390)
!812 = !DILocation(line: 237, column: 9, scope: !390)
!813 = !DILocation(line: 239, column: 1, scope: !215)
!814 = !DILocation(line: 239, column: 1, scope: !215, atomGroup: 132, atomRank: 1)
!815 = !DISubprogram(name: "Flash_FindLabel", scope: !239, file: !239, line: 105, type: !816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!816 = !DISubroutineType(types: !817)
!817 = !{null, !818, !819, !819, !820}
!818 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !238, size: 64)
!819 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!820 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !342, size: 64)
!821 = !DISubprogram(name: "Flash_ClipSetUv", scope: !239, file: !239, line: 108, type: !822, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!822 = !DISubroutineType(types: !823)
!823 = !{null, !818, !820, !824}
!824 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !348, size: 64)
!825 = !DISubprogram(name: "FlashAnim_Talk", scope: !239, file: !239, line: 111, type: !826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!826 = !DISubroutineType(types: !827)
!827 = !{null, !818, !820, !828, !138}
!828 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !138, size: 64)
!829 = !DISubprogram(name: "FlashAnim_Blink", scope: !239, file: !239, line: 110, type: !826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!830 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !239, file: !239, line: 112, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!831 = !DISubroutineType(types: !832)
!832 = !{null, !818, !820, !138}
!833 = !DISubprogram(name: "Flash_SetOffset", scope: !134, file: !134, line: 47, type: !834, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!834 = !DISubroutineType(types: !835)
!835 = !{null, !818, !138, !138}
!836 = !DISubprogram(name: "Flash_ClipSetOffset", scope: !134, file: !134, line: 30, type: !837, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!837 = !DISubroutineType(types: !838)
!838 = !{null, !818, !820, !138, !138}
!839 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !239, file: !239, line: 107, type: !837, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!840 = !DISubprogram(name: "sprintf", scope: !239, file: !239, line: 87, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!841 = !DISubroutineType(types: !842)
!842 = !{!138, !819, !843, null}
!843 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !844, size: 64)
!844 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!845 = !DISubprogram(name: "Flash_ClipSetTex", scope: !239, file: !239, line: 109, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!846 = !DISubprogram(name: "Bracket_GetPosX", scope: !134, file: !134, line: 254, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!847 = !DISubroutineType(types: !848)
!848 = !{!138, !138}
!849 = !DISubprogram(name: "Bracket_GetPosY", scope: !134, file: !134, line: 255, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!850 = !DISubprogram(name: "Flash_ClipSetColor", scope: !239, file: !239, line: 147, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubroutineType(types: !852)
!852 = !{null, !818, !820, !179}
!853 = !DISubprogram(name: "TextBox_AttachLine", scope: !134, file: !134, line: 31, type: !854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DISubroutineType(types: !855)
!855 = !{null, !818, !820, !138, !138, !138, !856}
!856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !320, size: 64)

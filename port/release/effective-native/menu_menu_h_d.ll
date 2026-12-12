; ModuleID = '/src/port/build/gen/src/src/menu/menu_h_d.c'
source_filename = "/src/port/build/gen/src/src/menu/menu_h_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MTextBox = type { [140 x i8] }
%struct.TrainLesson = type { i16, i8, i8, i32, i32, i8, i8, [2 x i8] }

@gTrain = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !88
@.str.1 = private unnamed_addr constant [19 x i8] c"mc_menu_plate_2_%d\00", align 1, !dbg !95
@.str.2 = private unnamed_addr constant [26 x i8] c"mc_icon_training_clear_in\00", align 1, !dbg !100
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_menu_plate_2_5\00", align 1, !dbg !105
@.str.4 = private unnamed_addr constant [23 x i8] c"mc_icon_training_clear\00", align 1, !dbg !110
@.str.5 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !115
@.str.6 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !120
@.str.7 = private unnamed_addr constant [18 x i8] c"mc_icon_wii_style\00", align 1, !dbg !122
@.str.8 = private unnamed_addr constant [14 x i8] c"mc_dammy_text\00", align 1, !dbg !124
@.str.9 = private unnamed_addr constant [13 x i8] c"mc_ss_speace\00", align 1, !dbg !129
@.str.10 = private unnamed_addr constant [12 x i8] c"mc_ss_dammy\00", align 1, !dbg !134
@.str.11 = private unnamed_addr constant [15 x i8] c"mc_yajirusi_up\00", align 1, !dbg !139
@.str.12 = private unnamed_addr constant [20 x i8] c"mc_yajirusi_icon_up\00", align 1, !dbg !143
@.str.13 = private unnamed_addr constant [17 x i8] c"mc_yajirusi_down\00", align 1, !dbg !148
@.str.14 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_down\00", align 1, !dbg !150
@.str.15 = private unnamed_addr constant [18 x i8] c"mc_yajirusi_right\00", align 1, !dbg !155
@.str.16 = private unnamed_addr constant [23 x i8] c"mc_yajirusi_icon_right\00", align 1, !dbg !157
@.str.17 = private unnamed_addr constant [13 x i8] c"mc_ss_next_2\00", align 1, !dbg !159
@.str.18 = private unnamed_addr constant [11 x i8] c"mc_ss_next\00", align 1, !dbg !161
@.str.19 = private unnamed_addr constant [17 x i8] c"fl_class_menu_up\00", align 1, !dbg !166
@.str.20 = private unnamed_addr constant [19 x i8] c"fl_class_menu_down\00", align 1, !dbg !168
@.str.21 = private unnamed_addr constant [15 x i8] c"mc_title_class\00", align 1, !dbg !170
@.str.22 = private unnamed_addr constant [12 x i8] c"mc_bg_cloud\00", align 1, !dbg !172
@__const.Train_DrawGuides.guide = private unnamed_addr constant [2 x [256 x i8]] [[256 x i8] c"mc_guide_saiyaman\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", [256 x i8] c"mc_guide_bidel\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00"], align 16
@__const.Train_DrawGuides.eye = private unnamed_addr constant [2 x [256 x i8]] [[256 x i8] zeroinitializer, [256 x i8] c"mc_guide_%c_bidel_eye\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00"], align 16
@__const.Train_DrawGuides.mouth = private unnamed_addr constant [2 x [256 x i8]] [[256 x i8] c"mc_guide_%c_saiyaman_mouth\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", [256 x i8] c"mc_guide_%c_bidel_mouth\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00"], align 16
@gMenuArc6 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@.str.43 = private unnamed_addr constant [12 x i8] c"fl_clear_in\00", align 1, !dbg !247
@.str.44 = private unnamed_addr constant [14 x i8] c"fl_clear_in_2\00", align 1, !dbg !249
@.str.45 = private unnamed_addr constant [8 x i8] c"fl_in_1\00", align 1, !dbg !251
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.46 = private unnamed_addr constant [12 x i8] c"fl_cancel_1\00", align 1, !dbg !256
@.str.47 = private unnamed_addr constant [12 x i8] c"fl_class_in\00", align 1, !dbg !258
@.str.48 = private unnamed_addr constant [17 x i8] c"fl_class_menu_in\00", align 1, !dbg !260
@.str.49 = private unnamed_addr constant [16 x i8] c"fl_class_cancel\00", align 1, !dbg !262
@.str.50 = private unnamed_addr constant [16 x i8] c"fl_class_menu_2\00", align 1, !dbg !264
@.str.51 = private unnamed_addr constant [18 x i8] c"fl_class_menu_out\00", align 1, !dbg !266
@.str.52 = private unnamed_addr constant [14 x i8] c"fl_ss_view_in\00", align 1, !dbg !268
@.str.53 = private unnamed_addr constant [11 x i8] c"fl_ss_view\00", align 1, !dbg !270
@.str.54 = private unnamed_addr constant [15 x i8] c"fl_ss_view_out\00", align 1, !dbg !272
@.str.55 = private unnamed_addr constant [14 x i8] c"fl_clear_in_1\00", align 1, !dbg !274
@.str.56 = private unnamed_addr constant [13 x i8] c"fl_clear_out\00", align 1, !dbg !276
@__const.Train_Leave.tbl = private unnamed_addr constant [8 x [3 x i32]] [[3 x i32] [i32 7, i32 -1, i32 137], [3 x i32] [i32 17, i32 15, i32 153], [3 x i32] [i32 21, i32 -1, i32 137], [3 x i32] [i32 22, i32 -1, i32 137], [3 x i32] [i32 25, i32 15, i32 153], [3 x i32] [i32 26, i32 -1, i32 137], [3 x i32] [i32 27, i32 15, i32 154], [3 x i32] [i32 28, i32 -1, i32 137]], align 16
@.str.57 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !278
@.str.58 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !280

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, -2147483647) i32 @Train_IsCleared(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !383 {
    #dbg_value(i32 %0, !387, !DIExpression(), !389)
    #dbg_value(i32 %1, !388, !DIExpression(), !389)
  %3 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !390
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3596, !dbg !391
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !392
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !392
  %7 = shl nuw i32 1, %1, !dbg !393
  %8 = and i32 %6, %7, !dbg !394
  ret i32 %8, !dbg !395
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Train_IsClassCleared(i32 noundef %0) local_unnamed_addr #1 !dbg !396 {
    #dbg_value(i32 %0, !400, !DIExpression(), !403)
  %2 = icmp ult i32 %0, 3, !dbg !404
  br i1 %2, label %3, label %23, !dbg !404

3:                                                ; preds = %1
  %4 = shl nuw nsw i32 %0, 2, !dbg !404
  %5 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !406
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %4, !dbg !406
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 7088, !dbg !406
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !406
    #dbg_value(i32 %8, !401, !DIExpression(), !403)
    #dbg_value(i32 0, !402, !DIExpression(), !403)
  %9 = icmp sgt i32 %8, 0, !dbg !407
  br i1 %9, label %10, label %23, !dbg !409

10:                                               ; preds = %3
  %11 = load ptr addrspace(271), ptr @gSaveData, align 4
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 3596
  %13 = getelementptr inbounds nuw i32, ptr addrspace(271) %12, i32 %0
  %14 = load i32, ptr addrspace(271) %13, align 4
  br label %18, !dbg !409

15:                                               ; preds = %18
  %16 = add nuw nsw i32 %19, 1, !dbg !410
    #dbg_value(i32 %16, !402, !DIExpression(), !403)
  %17 = icmp eq i32 %16, %8, !dbg !411
  br i1 %17, label %23, label %18, !dbg !412, !llvm.loop !413

18:                                               ; preds = %10, %15
  %19 = phi i32 [ 0, %10 ], [ %16, %15 ]
    #dbg_value(i32 %19, !402, !DIExpression(), !403)
    #dbg_value(i32 %0, !387, !DIExpression(), !416)
    #dbg_value(i32 %19, !388, !DIExpression(), !416)
  %20 = shl nuw i32 1, %19, !dbg !420
  %21 = and i32 %14, %20, !dbg !421
  %22 = icmp eq i32 %21, 0, !dbg !422
    #dbg_value(i32 %19, !402, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !403)
  br i1 %22, label %23, label %15, !dbg !423

23:                                               ; preds = %18, %15, %1, %3
  %24 = phi i32 [ 1, %3 ], [ 1, %1 ], [ 0, %18 ], [ 1, %15 ], !dbg !403
  ret i32 %24, !dbg !424
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Train_IsAllCleared() local_unnamed_addr #1 !dbg !425 {
    #dbg_value(i32 0, !400, !DIExpression(), !428)
  %1 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !431
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 7088, !dbg !431
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !431
    #dbg_value(i32 %3, !401, !DIExpression(), !428)
    #dbg_value(i32 0, !402, !DIExpression(), !428)
  %4 = icmp sgt i32 %3, 0, !dbg !432
  br i1 %4, label %5, label %17, !dbg !433

5:                                                ; preds = %0
  %6 = load ptr addrspace(271), ptr @gSaveData, align 4
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3596
  %8 = load i32, ptr addrspace(271) %7, align 4
  br label %12, !dbg !433

9:                                                ; preds = %12
  %10 = add nuw nsw i32 %13, 1, !dbg !434
    #dbg_value(i32 %10, !402, !DIExpression(), !428)
  %11 = icmp eq i32 %10, %3, !dbg !435
  br i1 %11, label %17, label %12, !dbg !436, !llvm.loop !437

12:                                               ; preds = %9, %5
  %13 = phi i32 [ 0, %5 ], [ %10, %9 ]
    #dbg_value(i32 %13, !402, !DIExpression(), !428)
    #dbg_value(i32 0, !387, !DIExpression(), !440)
    #dbg_value(i32 %13, !388, !DIExpression(), !440)
  %14 = shl nuw i32 1, %13, !dbg !442
  %15 = and i32 %14, %8, !dbg !443
  %16 = icmp eq i32 %15, 0, !dbg !444
    #dbg_value(i32 %13, !402, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !428)
  br i1 %16, label %49, label %9, !dbg !445

17:                                               ; preds = %9, %0
    #dbg_value(i32 1, !400, !DIExpression(), !446)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 7092, !dbg !448
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !448
    #dbg_value(i32 %19, !401, !DIExpression(), !446)
    #dbg_value(i32 0, !402, !DIExpression(), !446)
  %20 = icmp sgt i32 %19, 0, !dbg !449
  br i1 %20, label %21, label %33, !dbg !450

21:                                               ; preds = %17
  %22 = load ptr addrspace(271), ptr @gSaveData, align 4
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 3600
  %24 = load i32, ptr addrspace(271) %23, align 4
  br label %28, !dbg !450

25:                                               ; preds = %28
  %26 = add nuw nsw i32 %29, 1, !dbg !451
    #dbg_value(i32 %26, !402, !DIExpression(), !446)
  %27 = icmp eq i32 %26, %19, !dbg !452
  br i1 %27, label %33, label %28, !dbg !453, !llvm.loop !454

28:                                               ; preds = %25, %21
  %29 = phi i32 [ 0, %21 ], [ %26, %25 ]
    #dbg_value(i32 %29, !402, !DIExpression(), !446)
    #dbg_value(i32 1, !387, !DIExpression(), !457)
    #dbg_value(i32 %29, !388, !DIExpression(), !457)
  %30 = shl nuw i32 1, %29, !dbg !459
  %31 = and i32 %30, %24, !dbg !460
  %32 = icmp eq i32 %31, 0, !dbg !461
    #dbg_value(i32 %29, !402, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !446)
  br i1 %32, label %49, label %25, !dbg !462

33:                                               ; preds = %25, %17
    #dbg_value(i32 2, !400, !DIExpression(), !463)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 7096, !dbg !465
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !465
    #dbg_value(i32 %35, !401, !DIExpression(), !463)
    #dbg_value(i32 0, !402, !DIExpression(), !463)
  %36 = icmp sgt i32 %35, 0, !dbg !466
  br i1 %36, label %37, label %49, !dbg !467

37:                                               ; preds = %33
  %38 = load ptr addrspace(271), ptr @gSaveData, align 4
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 3604
  %40 = load i32, ptr addrspace(271) %39, align 4
  br label %44, !dbg !467

41:                                               ; preds = %44
  %42 = add nuw nsw i32 %45, 1, !dbg !468
    #dbg_value(i32 %42, !402, !DIExpression(), !463)
  %43 = icmp eq i32 %42, %35, !dbg !469
  br i1 %43, label %49, label %44, !dbg !470, !llvm.loop !471

44:                                               ; preds = %41, %37
  %45 = phi i32 [ 0, %37 ], [ %42, %41 ]
    #dbg_value(i32 %45, !402, !DIExpression(), !463)
    #dbg_value(i32 2, !387, !DIExpression(), !474)
    #dbg_value(i32 %45, !388, !DIExpression(), !474)
  %46 = shl nuw i32 1, %45, !dbg !476
  %47 = and i32 %46, %40, !dbg !477
  %48 = icmp eq i32 %47, 0, !dbg !478
    #dbg_value(i32 %45, !402, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !463)
  br i1 %48, label %49, label %41, !dbg !479

49:                                               ; preds = %12, %28, %41, %44, %33
  %50 = phi i32 [ 0, %44 ], [ 1, %33 ], [ 0, %28 ], [ 1, %41 ], [ 0, %12 ], !dbg !480
  ret i32 %50, !dbg !481
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Train_CopyCursor(ptr noundef writeonly captures(none) initializes((0, 20)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !482 {
    #dbg_value(ptr %0, !487, !DIExpression(), !490)
    #dbg_value(ptr %1, !488, !DIExpression(), !490)
    #dbg_value(i32 0, !489, !DIExpression(), !490)
    #dbg_value(i64 0, !489, !DIExpression(), !490)
  %3 = load i32, ptr %1, align 4, !dbg !491
  store i32 %3, ptr %0, align 4, !dbg !494
    #dbg_value(i64 1, !489, !DIExpression(), !490)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !495
  %5 = load i32, ptr %4, align 4, !dbg !496
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !497
  store i32 %5, ptr %6, align 4, !dbg !498
    #dbg_value(i64 2, !489, !DIExpression(), !490)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !495
  %8 = load i32, ptr %7, align 4, !dbg !499
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !497
  store i32 %8, ptr %9, align 4, !dbg !500
    #dbg_value(i64 3, !489, !DIExpression(), !490)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !495
  %11 = load i32, ptr %10, align 4, !dbg !501
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !497
  store i32 %11, ptr %12, align 4, !dbg !502
    #dbg_value(i64 4, !489, !DIExpression(), !490)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !495
  %14 = load i32, ptr %13, align 4, !dbg !503
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !497
  store i32 %14, ptr %15, align 4, !dbg !504
    #dbg_value(i64 5, !489, !DIExpression(), !490)
  ret void, !dbg !505
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_PlateGoto(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !506 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !512
    #dbg_assign(i1 poison, !513, !DIExpression(), !512, ptr %3, !DIExpression(), !533)
  %4 = alloca [256 x i8], align 16, !DIAssignID !535
    #dbg_value(i32 %0, !510, !DIExpression(), !536)
    #dbg_value(i32 %1, !511, !DIExpression(), !536)
    #dbg_assign(i1 poison, !522, !DIExpression(), !535, ptr %4, !DIExpression(), !533)
    #dbg_value(ptr @.str, !519, !DIExpression(), !533)
    #dbg_value(i32 %0, !520, !DIExpression(), !533)
    #dbg_value(i32 %1, !521, !DIExpression(), !533)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !537
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !538
  %5 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !539
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !540
    #dbg_value(ptr addrspace(271) %6, !526, !DIExpression(), !533)
  %7 = add nsw i32 %0, 1, !dbg !541
  %8 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str, i32 noundef %7) #13, !dbg !542
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !543
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #13, !dbg !544
  %10 = icmp eq i32 %1, 0, !dbg !545
  %11 = select i1 %10, ptr @.str.58, ptr @.str.57
  call void @Flash_ClipGotoLabel(ptr noundef %9, ptr noundef nonnull %3, ptr noundef nonnull %11) #13, !dbg !547
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !548
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !548
  ret void, !dbg !549
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_Plate2Goto(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !550 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !554
    #dbg_assign(i1 poison, !513, !DIExpression(), !554, ptr %3, !DIExpression(), !555)
  %4 = alloca [256 x i8], align 16, !DIAssignID !557
    #dbg_value(i32 %0, !552, !DIExpression(), !558)
    #dbg_value(i32 %1, !553, !DIExpression(), !558)
    #dbg_assign(i1 poison, !522, !DIExpression(), !557, ptr %4, !DIExpression(), !555)
    #dbg_value(ptr @.str.1, !519, !DIExpression(), !555)
    #dbg_value(i32 %0, !520, !DIExpression(), !555)
    #dbg_value(i32 %1, !521, !DIExpression(), !555)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !559
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !560
  %5 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !561
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !562
    #dbg_value(ptr addrspace(271) %6, !526, !DIExpression(), !555)
  %7 = add nsw i32 %0, 1, !dbg !563
  %8 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.1, i32 noundef %7) #13, !dbg !564
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !565
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #13, !dbg !566
  %10 = icmp eq i32 %1, 0, !dbg !567
  %11 = select i1 %10, ptr @.str.58, ptr @.str.57
  call void @Flash_ClipGotoLabel(ptr noundef %9, ptr noundef nonnull %3, ptr noundef nonnull %11) #13, !dbg !568
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !569
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !569
  ret void, !dbg !570
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_CursorGoto(i32 noundef %0) local_unnamed_addr #4 !dbg !571 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !576
    #dbg_assign(i1 poison, !513, !DIExpression(), !576, ptr %2, !DIExpression(), !577)
  %3 = alloca [256 x i8], align 16, !DIAssignID !581
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !582
    #dbg_assign(i1 poison, !513, !DIExpression(), !582, ptr %4, !DIExpression(), !583)
  %5 = alloca [256 x i8], align 16, !DIAssignID !586
    #dbg_value(i32 %0, !575, !DIExpression(), !587)
  %6 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !588
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1112, !dbg !589
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !590
  switch i32 %8, label %31 [
    i32 0, label %9
    i32 1, label %9
    i32 2, label %19
  ], !dbg !591

9:                                                ; preds = %1, %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1092, !dbg !592
  %11 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %8, !dbg !593
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !593
    #dbg_value(i32 %12, !510, !DIExpression(), !594)
    #dbg_value(i32 %0, !511, !DIExpression(), !594)
    #dbg_assign(i1 poison, !522, !DIExpression(), !586, ptr %5, !DIExpression(), !583)
    #dbg_value(ptr @.str, !519, !DIExpression(), !583)
    #dbg_value(i32 %12, !520, !DIExpression(), !583)
    #dbg_value(i32 %0, !521, !DIExpression(), !583)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !595
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !596
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !597
    #dbg_value(ptr addrspace(271) %13, !526, !DIExpression(), !583)
  %14 = add nsw i32 %12, 1, !dbg !598
  %15 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef %14) #13, !dbg !599
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !600
  call void @Flash_FindLabel(ptr noundef %16, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #13, !dbg !601
  %17 = icmp eq i32 %0, 0, !dbg !602
  %18 = select i1 %17, ptr @.str.58, ptr @.str.57
  call void @Flash_ClipGotoLabel(ptr noundef %16, ptr noundef nonnull %4, ptr noundef nonnull %18) #13, !dbg !603
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !604
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !604
  br label %31, !dbg !605

19:                                               ; preds = %1
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1100, !dbg !606
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1096, !dbg !607
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !607
  %23 = getelementptr inbounds i32, ptr addrspace(271) %20, i32 %22, !dbg !608
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !608
    #dbg_value(i32 %24, !552, !DIExpression(), !609)
    #dbg_value(i32 %0, !553, !DIExpression(), !609)
    #dbg_assign(i1 poison, !522, !DIExpression(), !581, ptr %3, !DIExpression(), !577)
    #dbg_value(ptr @.str.1, !519, !DIExpression(), !577)
    #dbg_value(i32 %24, !520, !DIExpression(), !577)
    #dbg_value(i32 %0, !521, !DIExpression(), !577)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !610
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !611
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !612
    #dbg_value(ptr addrspace(271) %25, !526, !DIExpression(), !577)
  %26 = add nsw i32 %24, 1, !dbg !613
  %27 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef %26) #13, !dbg !614
  %28 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !615
  call void @Flash_FindLabel(ptr noundef %28, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #13, !dbg !616
  %29 = icmp eq i32 %0, 0, !dbg !617
  %30 = select i1 %29, ptr @.str.58, ptr @.str.57
  call void @Flash_ClipGotoLabel(ptr noundef %28, ptr noundef nonnull %2, ptr noundef nonnull %30) #13, !dbg !618
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !619
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !619
  br label %31, !dbg !620

31:                                               ; preds = %1, %19, %9
  ret void, !dbg !621
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_DrawClearIcon() local_unnamed_addr #4 !dbg !622 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !628
    #dbg_assign(i1 poison, !626, !DIExpression(), !628, ptr %1, !DIExpression(), !629)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !630
  %2 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !631
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !632
    #dbg_value(ptr addrspace(271) %3, !627, !DIExpression(), !629)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1112, !dbg !633
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !633
  switch i32 %5, label %26 [
    i32 3, label %6
    i32 4, label %6
    i32 5, label %24
    i32 2, label %24
  ], !dbg !635

6:                                                ; preds = %0, %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1096, !dbg !636
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !636
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1120, !dbg !639
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !639
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1116, !dbg !640
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !640
  %13 = add nsw i32 %12, %10, !dbg !641
    #dbg_value(i32 %8, !387, !DIExpression(), !642)
    #dbg_value(i32 %13, !388, !DIExpression(), !642)
  %14 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !644
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 3596, !dbg !645
  %16 = getelementptr inbounds i32, ptr addrspace(271) %15, i32 %8, !dbg !646
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !646
  %18 = shl nuw i32 1, %13, !dbg !647
  %19 = and i32 %17, %18, !dbg !648
  %20 = icmp eq i32 %19, 0, !dbg !649
  %21 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !650
  call void @Flash_FindLabel(ptr noundef %21, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #13, !dbg !650
  call void @Flash_ClipSetFlags(ptr noundef %21, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #13, !dbg !650
  call void @Flash_FindLabel(ptr noundef %21, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #13, !dbg !650
  br i1 %20, label %23, label %22, !dbg !651

22:                                               ; preds = %6
  call void @Flash_ClipSetFlags(ptr noundef %21, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 1) #13, !dbg !652
  br label %26, !dbg !654

23:                                               ; preds = %6
  call void @Flash_ClipSetFlags(ptr noundef %21, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #13, !dbg !655
  br label %26

24:                                               ; preds = %0, %0
  %25 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !657
  call void @Flash_FindLabel(ptr noundef %25, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #13, !dbg !660
  call void @Flash_ClipSetFlags(ptr noundef %25, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 1) #13, !dbg !661
  call void @Flash_FindLabel(ptr noundef %25, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #13, !dbg !662
  call void @Flash_ClipSetFlags(ptr noundef %25, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #13, !dbg !663
  br label %26, !dbg !664

26:                                               ; preds = %0, %24, %22, %23
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !665
  ret void, !dbg !666
}

; Function Attrs: noimplicitfloat
declare !dbg !667 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !672 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_DrawPlates() local_unnamed_addr #4 !dbg !675 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !691
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !692
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !693
    #dbg_assign(i1 poison, !677, !DIExpression(), !693, ptr %3, !DIExpression(), !694)
  %4 = alloca [256 x i8], align 16, !DIAssignID !695
    #dbg_assign(i1 poison, !678, !DIExpression(), !695, ptr %4, !DIExpression(), !694)
  %5 = alloca %struct.MFlashUv, align 4, !DIAssignID !696
    #dbg_assign(i1 poison, !679, !DIExpression(), !696, ptr %5, !DIExpression(), !694)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !697
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !698
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !699
  %6 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !700
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !701
    #dbg_value(ptr addrspace(271) %7, !688, !DIExpression(), !694)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1112, !dbg !702
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !703
  %10 = icmp eq i32 %9, 1, !dbg !704
  %11 = select i1 %10, i32 2, i32 0, !dbg !704
    #dbg_value(i32 %11, !689, !DIExpression(), !694)
    #dbg_value(i32 0, !690, !DIExpression(), !694)
  %12 = addrspacecast ptr addrspace(271) %7 to ptr
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 12
  br label %16, !dbg !705

16:                                               ; preds = %0, %16
  %17 = phi i32 [ 0, %0 ], [ %18, %16 ]
    #dbg_value(i32 %17, !690, !DIExpression(), !694)
  %18 = add nuw nsw i32 %17, 1, !dbg !706
  %19 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str, i32 noundef %18) #13, !dbg !709
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %4, ptr noundef nonnull @.str.5, ptr noundef nonnull %3) #13, !dbg !710
  call void @Flash_ClipSetTex(ptr noundef %12, ptr noundef nonnull %3, i32 noundef %11) #13, !dbg !711
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %4, ptr noundef nonnull @.str.6, ptr noundef nonnull %3) #13, !dbg !712
  call void @Flash_ClipSetTex(ptr noundef %12, ptr noundef nonnull %3, i32 noundef %11) #13, !dbg !713
  store i32 0, ptr %5, align 4, !dbg !714, !DIAssignID !715
    #dbg_assign(i32 0, !679, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !715, ptr %5, !DIExpression(), !694)
  store i32 512, ptr %13, align 4, !dbg !716, !DIAssignID !717
    #dbg_assign(i32 512, !679, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !717, ptr %13, !DIExpression(), !694)
  %20 = shl nuw nsw i32 %17, 5, !dbg !718
  store i32 %20, ptr %14, align 4, !dbg !719, !DIAssignID !720
    #dbg_assign(i32 %20, !679, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !720, ptr %14, !DIExpression(), !694)
  %21 = add nuw nsw i32 %20, 32, !dbg !721
  store i32 %21, ptr %15, align 4, !dbg !722, !DIAssignID !723
    #dbg_assign(i32 %21, !679, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !723, ptr %15, !DIExpression(), !694)
    #dbg_assign(i1 poison, !724, !DIExpression(), !692, ptr %2, !DIExpression(), !734)
    #dbg_value(ptr %12, !730, !DIExpression(), !734)
    #dbg_value(ptr %4, !731, !DIExpression(), !734)
    #dbg_value(ptr @.str.5, !732, !DIExpression(), !734)
    #dbg_value(ptr %5, !733, !DIExpression(), !734)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !736
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %4, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #13, !dbg !737
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %2, ptr noundef nonnull %5) #13, !dbg !738
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !739
    #dbg_assign(i1 poison, !724, !DIExpression(), !691, ptr %1, !DIExpression(), !740)
    #dbg_value(ptr %12, !730, !DIExpression(), !740)
    #dbg_value(ptr %4, !731, !DIExpression(), !740)
    #dbg_value(ptr @.str.6, !732, !DIExpression(), !740)
    #dbg_value(ptr %5, !733, !DIExpression(), !740)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !742
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %4, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #13, !dbg !743
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %5) #13, !dbg !744
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !745
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %4, ptr noundef nonnull @.str.7, ptr noundef nonnull %3) #13, !dbg !746
  call void @Flash_ClipSetFlags(ptr noundef %12, ptr noundef nonnull %3, i32 noundef 2, i32 noundef 0) #13, !dbg !747
    #dbg_value(i32 %18, !690, !DIExpression(), !694)
  %22 = icmp eq i32 %18, 6, !dbg !748
  br i1 %22, label %23, label %16, !dbg !749, !llvm.loop !750

23:                                               ; preds = %16
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !753
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !753
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !753
  ret void, !dbg !754
}

; Function Attrs: noimplicitfloat
declare !dbg !755 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !760 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_DrawList() local_unnamed_addr #4 !dbg !763 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !771
    #dbg_assign(i1 poison, !765, !DIExpression(), !771, ptr %1, !DIExpression(), !772)
  %2 = alloca [256 x i8], align 16, !DIAssignID !773
    #dbg_assign(i1 poison, !766, !DIExpression(), !773, ptr %2, !DIExpression(), !772)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !774
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !775
  %3 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !776
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !777
    #dbg_value(ptr addrspace(271) %4, !767, !DIExpression(), !772)
    #dbg_value(i32 0, !768, !DIExpression(), !772)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr
  br label %6, !dbg !778

6:                                                ; preds = %0, %6
  %7 = phi i32 [ 0, %0 ], [ %8, %6 ]
    #dbg_value(i32 %7, !768, !DIExpression(), !772)
  %8 = add nuw nsw i32 %7, 1, !dbg !779
  %9 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.1, i32 noundef %8) #13, !dbg !782
  %10 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !783
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1116, !dbg !785
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !785
  %13 = add nsw i32 %12, %7, !dbg !788
    #dbg_value(i32 %13, !769, !DIExpression(), !772)
    #dbg_value(i32 %13, !769, !DIExpression(), !772)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 6548, !dbg !789
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1096, !dbg !790
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !790
  %17 = getelementptr inbounds [15 x i32], ptr addrspace(271) %14, i32 %16, !dbg !791
  %18 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %13, !dbg !791
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !792
    #dbg_value(i32 %19, !770, !DIExpression(), !772)
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef nonnull %2, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #13, !dbg !793
  %20 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !794
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 272, !dbg !795
  %22 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %21, i32 %7, !dbg !794
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !796
  call void @TextBox_AttachLine(ptr noundef %5, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %19, ptr noundef %23) #13, !dbg !797
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef nonnull %2, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #13, !dbg !798
  %24 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !799
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1096, !dbg !799
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !799
    #dbg_value(i32 %26, !387, !DIExpression(), !803)
    #dbg_value(i32 %13, !388, !DIExpression(), !803)
  %27 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !805
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 3596, !dbg !806
  %29 = getelementptr inbounds i32, ptr addrspace(271) %28, i32 %26, !dbg !807
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !807
  %31 = lshr i32 %30, %13
  %32 = and i32 %31, 1
  call void @Flash_ClipSetFlags(ptr noundef %5, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %32) #13, !dbg !808
    #dbg_value(i32 %8, !768, !DIExpression(), !772)
  %33 = icmp eq i32 %8, 3, !dbg !809
  br i1 %33, label %34, label %6, !dbg !810, !llvm.loop !811

34:                                               ; preds = %6
    #dbg_value(i32 4, !768, !DIExpression(), !772)
    #dbg_value(i32 %8, !768, !DIExpression(), !772)
  %35 = add nuw nsw i32 %7, 2, !dbg !779
  %36 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.1, i32 noundef %35) #13, !dbg !782
  %37 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !783
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1124, !dbg !815
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !817
    #dbg_value(i32 %39, !769, !DIExpression(), !772)
    #dbg_value(i32 %39, !769, !DIExpression(), !772)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 6548, !dbg !789
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1096, !dbg !790
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !790
  %43 = getelementptr inbounds [15 x i32], ptr addrspace(271) %40, i32 %42, !dbg !791
  %44 = getelementptr inbounds i32, ptr addrspace(271) %43, i32 %39, !dbg !791
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !818
    #dbg_value(i32 %45, !770, !DIExpression(), !772)
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef nonnull %2, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #13, !dbg !793
  %46 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !794
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 272, !dbg !795
  %48 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %47, i32 %8, !dbg !794
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !796
  call void @TextBox_AttachLine(ptr noundef %5, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %45, ptr noundef %49) #13, !dbg !797
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef nonnull %2, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #13, !dbg !798
  %50 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !799
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1096, !dbg !799
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !799
    #dbg_value(i32 %52, !387, !DIExpression(), !803)
    #dbg_value(i32 %39, !388, !DIExpression(), !803)
  %53 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !805
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 3596, !dbg !806
  %55 = getelementptr inbounds i32, ptr addrspace(271) %54, i32 %52, !dbg !807
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !807
  %57 = lshr i32 %56, %39
  %58 = and i32 %57, 1
  call void @Flash_ClipSetFlags(ptr noundef %5, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %58) #13, !dbg !808
    #dbg_value(i32 %35, !768, !DIExpression(), !772)
  %59 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.1, i32 noundef 5) #13, !dbg !782
    #dbg_value(i32 poison, !769, !DIExpression(), !772)
  %60 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !819
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1128, !dbg !821
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !822
    #dbg_value(i32 %62, !769, !DIExpression(), !772)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 6548, !dbg !789
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1096, !dbg !790
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !790
  %66 = getelementptr inbounds [15 x i32], ptr addrspace(271) %63, i32 %65, !dbg !791
  %67 = getelementptr inbounds i32, ptr addrspace(271) %66, i32 %62, !dbg !791
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !823
    #dbg_value(i32 %68, !770, !DIExpression(), !772)
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef nonnull %2, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #13, !dbg !793
  %69 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !794
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 832, !dbg !794
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !796
  call void @TextBox_AttachLine(ptr noundef %5, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %68, ptr noundef %71) #13, !dbg !797
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef nonnull %2, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #13, !dbg !798
    #dbg_value(i32 5, !768, !DIExpression(), !772)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !824
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !824
  ret void, !dbg !825
}

; Function Attrs: noimplicitfloat
declare !dbg !826 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_ScissorOn() #4 !dbg !831 {
  tail call void @Sprite_SetScissor(i32 noundef 0, i32 noundef 512, i32 noundef 79, i32 noundef 303) #13, !dbg !832
  ret void, !dbg !833
}

; Function Attrs: noimplicitfloat
declare !dbg !834 dso_local void @Sprite_SetScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_ScissorOff() #4 !dbg !837 {
  tail call void @Sprite_SetScissor(i32 noundef 0, i32 noundef 511, i32 noundef 0, i32 noundef 447) #13, !dbg !838
  ret void, !dbg !839
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_SetClip() local_unnamed_addr #4 !dbg !840 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !843
    #dbg_assign(i1 poison, !842, !DIExpression(), !843, ptr %1, !DIExpression(), !844)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !845
  %2 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !846
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !847
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !848
  call void @Flash_FindLabel(ptr noundef %4, ptr noundef null, ptr noundef nonnull @.str.9, ptr noundef nonnull %1) #13, !dbg !849
  %5 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !850
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !851
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !852
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 7120, !dbg !853
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !854
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 7124, !dbg !855
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !856
  call void @Flash_ClipGetPos(ptr noundef %7, ptr noundef nonnull %1, ptr noundef %9, ptr noundef %11) #13, !dbg !857
  %12 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !858
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 8, !dbg !859
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !860
  call void @Flash_ClipSetCallbackA(ptr noundef %14, ptr noundef nonnull %1, ptr noundef nonnull @Train_ScissorOn, ptr noundef null) #13, !dbg !861
  %15 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !862
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !863
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !864
  call void @Flash_ClipSetCallbackB(ptr noundef %17, ptr noundef nonnull %1, ptr noundef nonnull @Train_ScissorOff, ptr noundef null) #13, !dbg !865
  %18 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !866
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !867
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !868
  call void @Flash_FindLabel(ptr noundef %20, ptr noundef null, ptr noundef nonnull @.str.10, ptr noundef nonnull %1) #13, !dbg !869
  %21 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !870
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !871
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !872
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 7120, !dbg !873
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !874
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 7124, !dbg !875
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !876
  call void @Flash_ClipGetPos(ptr noundef %23, ptr noundef nonnull %1, ptr noundef %25, ptr noundef %27) #13, !dbg !877
  %28 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !878
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !879
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !880
  call void @Flash_ClipSetCallbackA(ptr noundef %30, ptr noundef nonnull %1, ptr noundef nonnull @Train_ScissorOn, ptr noundef null) #13, !dbg !881
  %31 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !882
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !883
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !884
  call void @Flash_ClipSetCallbackB(ptr noundef %33, ptr noundef nonnull %1, ptr noundef nonnull @Train_ScissorOff, ptr noundef null) #13, !dbg !885
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !886
  ret void, !dbg !887
}

; Function Attrs: noimplicitfloat
declare !dbg !888 dso_local void @Flash_ClipGetPos(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !891 dso_local void @Flash_ClipSetCallbackA(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !895 dso_local void @Flash_ClipSetCallbackB(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_HideArrow(i32 noundef %0) local_unnamed_addr #4 !dbg !896 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !902
    #dbg_assign(i1 poison, !899, !DIExpression(), !902, ptr %2, !DIExpression(), !903)
  %3 = alloca [256 x i8], align 16, !DIAssignID !904
    #dbg_assign(i1 poison, !900, !DIExpression(), !904, ptr %3, !DIExpression(), !903)
  %4 = alloca [256 x i8], align 16, !DIAssignID !905
    #dbg_assign(i1 poison, !901, !DIExpression(), !905, ptr %4, !DIExpression(), !903)
    #dbg_value(i32 %0, !898, !DIExpression(), !903)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !906
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !907
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !908
  %5 = icmp eq i32 %0, 0, !dbg !909
  %6 = select i1 %5, ptr @.str.13, ptr @.str.11
  %7 = select i1 %5, ptr @.str.14, ptr @.str.12
  %8 = call ptr @strcpy(ptr noundef nonnull %3, ptr noundef nonnull %6) #13, !dbg !911
  %9 = call ptr @strcpy(ptr noundef nonnull %4, ptr noundef nonnull %7) #13, !dbg !911
  %10 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !912
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !913
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !914
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %2) #13, !dbg !915
  %13 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !916
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !917
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !918
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 0) #13, !dbg !919
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !920
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !920
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !920
  ret void, !dbg !921
}

; Function Attrs: noimplicitfloat
declare !dbg !922 dso_local ptr @strcpy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_DrawArrows() local_unnamed_addr #4 !dbg !925 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !930
    #dbg_assign(i1 poison, !899, !DIExpression(), !930, ptr %1, !DIExpression(), !931)
  %2 = alloca [256 x i8], align 16, !DIAssignID !936
    #dbg_assign(i1 poison, !900, !DIExpression(), !936, ptr %2, !DIExpression(), !931)
  %3 = alloca [256 x i8], align 16, !DIAssignID !937
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !938
    #dbg_assign(i1 poison, !899, !DIExpression(), !938, ptr %4, !DIExpression(), !939)
  %5 = alloca [256 x i8], align 16, !DIAssignID !942
    #dbg_assign(i1 poison, !900, !DIExpression(), !942, ptr %5, !DIExpression(), !939)
  %6 = alloca [256 x i8], align 16, !DIAssignID !943
  %7 = alloca %struct.MFlashRef, align 4, !DIAssignID !944
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !945
  %9 = alloca %struct.MFlashRef, align 4, !DIAssignID !946
  %10 = alloca %struct.MFlashUv, align 4, !DIAssignID !947
    #dbg_assign(i1 poison, !927, !DIExpression(), !947, ptr %10, !DIExpression(), !948)
  %11 = alloca %struct.MFlashRef, align 4, !DIAssignID !949
    #dbg_assign(i1 poison, !928, !DIExpression(), !949, ptr %11, !DIExpression(), !950)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !951
  store i32 0, ptr %10, align 4, !dbg !952, !DIAssignID !953
    #dbg_assign(i32 0, !927, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !953, ptr %10, !DIExpression(), !948)
  %12 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !954
  store i32 32, ptr %12, align 4, !dbg !955, !DIAssignID !956
    #dbg_assign(i32 32, !927, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !956, ptr %12, !DIExpression(), !948)
  %13 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !957
  store i32 32, ptr %13, align 4, !dbg !958, !DIAssignID !959
    #dbg_assign(i32 32, !927, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !959, ptr %13, !DIExpression(), !948)
  %14 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !960
  store i32 64, ptr %14, align 4, !dbg !961, !DIAssignID !962
    #dbg_assign(i32 64, !927, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !962, ptr %14, !DIExpression(), !948)
  %15 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !963
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 8, !dbg !964
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !965
    #dbg_assign(i1 poison, !724, !DIExpression(), !946, ptr %9, !DIExpression(), !966)
    #dbg_value(ptr %17, !730, !DIExpression(), !966)
    #dbg_value(ptr @.str.11, !731, !DIExpression(), !966)
    #dbg_value(ptr @.str.12, !732, !DIExpression(), !966)
    #dbg_value(ptr %10, !733, !DIExpression(), !966)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !968
  call void @Flash_FindLabel(ptr noundef %17, ptr noundef nonnull @.str.11, ptr noundef nonnull @.str.12, ptr noundef nonnull %9) #13, !dbg !969
  call void @Flash_ClipSetUv(ptr noundef %17, ptr noundef nonnull %9, ptr noundef nonnull %10) #13, !dbg !970
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !971
  store i32 32, ptr %10, align 4, !dbg !972, !DIAssignID !973
    #dbg_assign(i32 32, !927, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !973, ptr %10, !DIExpression(), !948)
  store i32 64, ptr %12, align 4, !dbg !974, !DIAssignID !975
    #dbg_assign(i32 64, !927, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !975, ptr %12, !DIExpression(), !948)
  store i32 32, ptr %13, align 4, !dbg !976, !DIAssignID !977
    #dbg_assign(i32 32, !927, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !977, ptr %13, !DIExpression(), !948)
  store i32 64, ptr %14, align 4, !dbg !978, !DIAssignID !979
    #dbg_assign(i32 64, !927, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !979, ptr %14, !DIExpression(), !948)
  %18 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !980
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 8, !dbg !981
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !982
    #dbg_assign(i1 poison, !724, !DIExpression(), !945, ptr %8, !DIExpression(), !983)
    #dbg_value(ptr %20, !730, !DIExpression(), !983)
    #dbg_value(ptr @.str.13, !731, !DIExpression(), !983)
    #dbg_value(ptr @.str.14, !732, !DIExpression(), !983)
    #dbg_value(ptr %10, !733, !DIExpression(), !983)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !985
  call void @Flash_FindLabel(ptr noundef %20, ptr noundef nonnull @.str.13, ptr noundef nonnull @.str.14, ptr noundef nonnull %8) #13, !dbg !986
  call void @Flash_ClipSetUv(ptr noundef %20, ptr noundef nonnull %8, ptr noundef nonnull %10) #13, !dbg !987
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !988
  store i32 32, ptr %10, align 4, !dbg !989, !DIAssignID !990
    #dbg_assign(i32 32, !927, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !990, ptr %10, !DIExpression(), !948)
  store i32 64, ptr %12, align 4, !dbg !991, !DIAssignID !992
    #dbg_assign(i32 64, !927, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !992, ptr %12, !DIExpression(), !948)
  store i32 0, ptr %13, align 4, !dbg !993, !DIAssignID !994
    #dbg_assign(i32 0, !927, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !994, ptr %13, !DIExpression(), !948)
  store i32 32, ptr %14, align 4, !dbg !995, !DIAssignID !996
    #dbg_assign(i32 32, !927, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !996, ptr %14, !DIExpression(), !948)
  %21 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !997
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !998
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !999
    #dbg_assign(i1 poison, !724, !DIExpression(), !944, ptr %7, !DIExpression(), !1000)
    #dbg_value(ptr %23, !730, !DIExpression(), !1000)
    #dbg_value(ptr @.str.15, !731, !DIExpression(), !1000)
    #dbg_value(ptr @.str.16, !732, !DIExpression(), !1000)
    #dbg_value(ptr %10, !733, !DIExpression(), !1000)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1002
  call void @Flash_FindLabel(ptr noundef %23, ptr noundef nonnull @.str.15, ptr noundef nonnull @.str.16, ptr noundef nonnull %7) #13, !dbg !1003
  call void @Flash_ClipSetUv(ptr noundef %23, ptr noundef nonnull %7, ptr noundef nonnull %10) #13, !dbg !1004
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1005
  %24 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1006
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1116, !dbg !1007
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1007
  %27 = icmp eq i32 %26, 0, !dbg !1008
  br i1 %27, label %28, label %37, !dbg !1009

28:                                               ; preds = %0
    #dbg_assign(i1 poison, !901, !DIExpression(), !943, ptr %6, !DIExpression(), !939)
    #dbg_value(i32 1, !898, !DIExpression(), !939)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1010
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1011
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1012
  %29 = call ptr @strcpy(ptr noundef nonnull %5, ptr noundef nonnull @.str.11) #13, !dbg !1013
  %30 = call ptr @strcpy(ptr noundef nonnull %6, ptr noundef nonnull @.str.12) #13, !dbg !1013
  %31 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1014
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !1015
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1016
  call void @Flash_FindLabel(ptr noundef %33, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %4) #13, !dbg !1017
  %34 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1018
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !1019
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1020
  call void @Flash_ClipSetFlags(ptr noundef %36, ptr noundef nonnull %4, i32 noundef 2, i32 noundef 0) #13, !dbg !1021
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1022
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1022
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1022
  br label %54, !dbg !1023

37:                                               ; preds = %0
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 7088, !dbg !1024
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1096, !dbg !1025
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1025
  %41 = getelementptr inbounds i32, ptr addrspace(271) %38, i32 %40, !dbg !1026
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1026
  %43 = add nsw i32 %42, -3, !dbg !1027
  %44 = icmp eq i32 %26, %43, !dbg !1028
  br i1 %44, label %45, label %54, !dbg !1029

45:                                               ; preds = %37
    #dbg_assign(i1 poison, !901, !DIExpression(), !937, ptr %3, !DIExpression(), !931)
    #dbg_value(i32 0, !898, !DIExpression(), !931)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !1030
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1031
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1032
  %46 = call ptr @strcpy(ptr noundef nonnull %2, ptr noundef nonnull @.str.13) #13, !dbg !1033
  %47 = call ptr @strcpy(ptr noundef nonnull %3, ptr noundef nonnull @.str.14) #13, !dbg !1033
  %48 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1034
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 8, !dbg !1035
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1036
  call void @Flash_FindLabel(ptr noundef %50, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %1) #13, !dbg !1037
  %51 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1038
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 8, !dbg !1039
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1040
  call void @Flash_ClipSetFlags(ptr noundef %53, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #13, !dbg !1041
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1042
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !1042
  br label %54, !dbg !1043

54:                                               ; preds = %37, %45, %28
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #12, !dbg !1044
  %55 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1045
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8, !dbg !1046
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1047
  call void @Flash_FindLabel(ptr noundef %57, ptr noundef null, ptr noundef nonnull @.str.17, ptr noundef nonnull %11) #13, !dbg !1048
  %58 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1049
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1088, !dbg !1051
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1051
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 7128, !dbg !1052
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1052
  %63 = add nsw i32 %62, -1, !dbg !1053
  %64 = icmp slt i32 %60, %63, !dbg !1054
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 8, !dbg !1055
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !1055
  %67 = zext i1 %64 to i32
  call void @Flash_ClipSetFlags(ptr noundef %66, ptr noundef nonnull %11, i32 noundef 2, i32 noundef %67) #13, !dbg !1055
  %68 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1056
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 8, !dbg !1057
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !1058
  call void @Flash_FindLabel(ptr noundef %70, ptr noundef null, ptr noundef nonnull @.str.18, ptr noundef nonnull %11) #13, !dbg !1059
  %71 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1060
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 8, !dbg !1061
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1062
  call void @Flash_ClipSetFlags(ptr noundef %73, ptr noundef nonnull %11, i32 noundef 2, i32 noundef 0) #13, !dbg !1063
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #12, !dbg !1064
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !1065
  ret void, !dbg !1066
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Train_MoveRow(i32 noundef %0) local_unnamed_addr #4 !dbg !1067 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1074
    #dbg_assign(i1 poison, !513, !DIExpression(), !1074, ptr %2, !DIExpression(), !1075)
  %3 = alloca [256 x i8], align 16, !DIAssignID !1078
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1079
    #dbg_assign(i1 poison, !513, !DIExpression(), !1079, ptr %4, !DIExpression(), !1080)
  %5 = alloca [256 x i8], align 16, !DIAssignID !1083
  %6 = alloca [256 x i8], align 16, !DIAssignID !1084
    #dbg_assign(i1 poison, !1070, !DIExpression(), !1084, ptr %6, !DIExpression(), !1085)
    #dbg_value(i32 %0, !1069, !DIExpression(), !1085)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1086
  %7 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1087
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 7088, !dbg !1088
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1096, !dbg !1089
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1089
  %11 = getelementptr inbounds i32, ptr addrspace(271) %8, i32 %10, !dbg !1087
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1087
    #dbg_value(i32 %12, !1073, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1085)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1120, !dbg !1090
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1090
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1116, !dbg !1091
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1091
  %17 = add i32 %14, %0, !dbg !1092
  %18 = add i32 %17, %16, !dbg !1093
    #dbg_value(i32 %18, !1072, !DIExpression(), !1085)
    #dbg_value(ptr poison, !1094, !DIExpression(), !1101)
    #dbg_value(i32 0, !1099, !DIExpression(), !1101)
    #dbg_value(i32 %12, !1100, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1101)
  %19 = icmp sgt i32 %18, -1, !dbg !1104
  %20 = icmp slt i32 %18, %12, !dbg !1106
  %21 = and i1 %19, %20, !dbg !1107
  br i1 %21, label %22, label %112, !dbg !1108

22:                                               ; preds = %1
    #dbg_value(i32 %14, !552, !DIExpression(), !1109)
    #dbg_value(i32 0, !553, !DIExpression(), !1109)
    #dbg_assign(i1 poison, !522, !DIExpression(), !1083, ptr %5, !DIExpression(), !1080)
    #dbg_value(ptr @.str.1, !519, !DIExpression(), !1080)
    #dbg_value(i32 %14, !520, !DIExpression(), !1080)
    #dbg_value(i32 0, !521, !DIExpression(), !1080)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1110
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1111
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !1112
    #dbg_value(ptr addrspace(271) %23, !526, !DIExpression(), !1080)
  %24 = add nsw i32 %14, 1, !dbg !1113
  %25 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.1, i32 noundef %24) #13, !dbg !1114
  %26 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1115
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #13, !dbg !1116
  call void @Flash_ClipGotoLabel(ptr noundef %26, ptr noundef nonnull %4, ptr noundef nonnull @.str.58) #13, !dbg !1117
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1118
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1118
  %27 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1119
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1120, !dbg !1120
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1121
  %30 = add nsw i32 %29, %0, !dbg !1122
  store i32 %30, ptr addrspace(271) %28, align 4, !dbg !1123
  %31 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1124
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1120, !dbg !1126
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1127
    #dbg_value(ptr %33, !1128, !DIExpression(), !1133)
    #dbg_value(i32 0, !1131, !DIExpression(), !1133)
    #dbg_value(i32 2, !1132, !DIExpression(), !1133)
  %34 = load i32, ptr %33, align 4, !dbg !1135
  %35 = icmp slt i32 %34, 0, !dbg !1137
  br i1 %35, label %38, label %36, !dbg !1138

36:                                               ; preds = %22
  %37 = icmp samesign ugt i32 %34, 2, !dbg !1139
  br i1 %37, label %38, label %76, !dbg !1141

38:                                               ; preds = %36, %22
  %39 = phi i32 [ 0, %22 ], [ 2, %36 ]
  store i32 %39, ptr %33, align 4, !dbg !1133
  %40 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1142
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1116, !dbg !1144
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1145
  %43 = add nsw i32 %42, %0, !dbg !1146
  store i32 %43, ptr addrspace(271) %41, align 4, !dbg !1147
  %44 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1148
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1116, !dbg !1150
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1151
    #dbg_value(ptr %46, !1128, !DIExpression(), !1152)
    #dbg_value(i32 0, !1131, !DIExpression(), !1152)
    #dbg_value(i32 poison, !1132, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !1152)
  %47 = load i32, ptr %46, align 4, !dbg !1154
  %48 = icmp slt i32 %47, 0, !dbg !1155
  br i1 %48, label %57, label %49, !dbg !1156

49:                                               ; preds = %38
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 7088, !dbg !1157
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1096, !dbg !1158
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1158
  %53 = getelementptr inbounds i32, ptr addrspace(271) %50, i32 %52, !dbg !1159
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1159
    #dbg_value(i32 %54, !1132, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !1152)
  %55 = add nsw i32 %54, -3, !dbg !1160
    #dbg_value(i32 %55, !1132, !DIExpression(), !1152)
  %56 = icmp sgt i32 %47, %55, !dbg !1161
  br i1 %56, label %57, label %59, !dbg !1162

57:                                               ; preds = %38, %49
  %58 = phi i32 [ 0, %38 ], [ %55, %49 ]
  store i32 %58, ptr %46, align 4, !dbg !1152
  br label %76, !dbg !1163

59:                                               ; preds = %49
  switch i32 %0, label %76 [
    i32 1, label %60
    i32 -1, label %68
  ], !dbg !1164

60:                                               ; preds = %59
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !1166
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1168
  call void @Flash_GotoLabel(ptr noundef %62, ptr noundef nonnull @.str.19, i32 noundef 1) #13, !dbg !1169
  %63 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1170
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1116, !dbg !1171
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1171
  %66 = add nsw i32 %65, -1, !dbg !1172
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1124, !dbg !1173
  store i32 %66, ptr addrspace(271) %67, align 4, !dbg !1174
  br label %76, !dbg !1175

68:                                               ; preds = %59
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !1176
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !1177
  call void @Flash_GotoLabel(ptr noundef %70, ptr noundef nonnull @.str.20, i32 noundef 1) #13, !dbg !1178
  %71 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1179
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 1116, !dbg !1180
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1180
  %74 = add nsw i32 %73, 3, !dbg !1181
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 1124, !dbg !1182
  store i32 %74, ptr addrspace(271) %75, align 4, !dbg !1183
  br label %76, !dbg !1184

76:                                               ; preds = %36, %57, %59, %68, %60
  %77 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1185
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 1120, !dbg !1186
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1186
  %80 = add nsw i32 %79, 1, !dbg !1187
  %81 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.1, i32 noundef %80) #13, !dbg !1188
  %82 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1189
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 1120, !dbg !1190
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1190
    #dbg_value(i32 %84, !552, !DIExpression(), !1191)
    #dbg_value(i32 1, !553, !DIExpression(), !1191)
    #dbg_assign(i1 poison, !522, !DIExpression(), !1078, ptr %3, !DIExpression(), !1075)
    #dbg_value(ptr @.str.1, !519, !DIExpression(), !1075)
    #dbg_value(i32 %84, !520, !DIExpression(), !1075)
    #dbg_value(i32 1, !521, !DIExpression(), !1075)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1192
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1193
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 8, !dbg !1194
    #dbg_value(ptr addrspace(271) %85, !526, !DIExpression(), !1075)
  %86 = add nsw i32 %84, 1, !dbg !1195
  %87 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef %86) #13, !dbg !1196
  %88 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !1197
  call void @Flash_FindLabel(ptr noundef %88, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #13, !dbg !1198
  call void @Flash_ClipGotoLabel(ptr noundef %88, ptr noundef nonnull %2, ptr noundef nonnull @.str.57) #13, !dbg !1199
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1200
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1200
  %89 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #13, !dbg !1201
  %90 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1202
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 6728, !dbg !1203
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 1096, !dbg !1204
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1204
  %94 = getelementptr inbounds [15 x i32], ptr addrspace(271) %91, i32 %93, !dbg !1202
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 1120, !dbg !1205
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1205
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 1116, !dbg !1206
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1206
  %99 = getelementptr i32, ptr addrspace(271) %94, i32 %96, !dbg !1202
  %100 = getelementptr i32, ptr addrspace(271) %99, i32 %98, !dbg !1202
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1207
    #dbg_value(i32 %101, !1071, !DIExpression(), !1085)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 1112, !dbg !1208
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !1208
  %104 = icmp eq i32 %103, 0, !dbg !1210
  %105 = select i1 %104, i32 1048, i32 1052
  %106 = select i1 %104, i32 34749, i32 33400
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 %105, !dbg !1211
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !1211
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !1211
  call void @Voice_PlayWithSubtitle(ptr noundef %109, i32 noundef %106, i32 noundef %101) #13, !dbg !1211
  %110 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1212
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 1084, !dbg !1213
  store i32 %101, ptr addrspace(271) %111, align 4, !dbg !1214
  br label %112, !dbg !1215

112:                                              ; preds = %1, %76
  %113 = phi i32 [ 1, %76 ], [ 0, %1 ], !dbg !1085
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1216
  ret i32 %113, !dbg !1217
}

; Function Attrs: noimplicitfloat
declare !dbg !1218 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1221 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1224 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_NextRow() local_unnamed_addr #4 !dbg !1227 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1231
    #dbg_assign(i1 poison, !513, !DIExpression(), !1231, ptr %1, !DIExpression(), !1232)
  %2 = alloca [256 x i8], align 16, !DIAssignID !1235
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !1236
    #dbg_assign(i1 poison, !513, !DIExpression(), !1236, ptr %3, !DIExpression(), !1237)
  %4 = alloca [256 x i8], align 16, !DIAssignID !1240
  %5 = alloca [256 x i8], align 16, !DIAssignID !1241
    #dbg_assign(i1 poison, !1229, !DIExpression(), !1241, ptr %5, !DIExpression(), !1242)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1243
  %6 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1244
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1120, !dbg !1245
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1245
    #dbg_value(i32 %8, !552, !DIExpression(), !1246)
    #dbg_value(i32 0, !553, !DIExpression(), !1246)
    #dbg_assign(i1 poison, !522, !DIExpression(), !1240, ptr %4, !DIExpression(), !1237)
    #dbg_value(ptr @.str.1, !519, !DIExpression(), !1237)
    #dbg_value(i32 %8, !520, !DIExpression(), !1237)
    #dbg_value(i32 0, !521, !DIExpression(), !1237)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1247
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1248
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1249
    #dbg_value(ptr addrspace(271) %9, !526, !DIExpression(), !1237)
  %10 = add nsw i32 %8, 1, !dbg !1250
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.1, i32 noundef %10) #13, !dbg !1251
  %12 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1252
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #13, !dbg !1253
  call void @Flash_ClipGotoLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.58) #13, !dbg !1254
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1255
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1255
  %13 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1256
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1120, !dbg !1257
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1258
  %16 = add nsw i32 %15, 1, !dbg !1259
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !1260
  %17 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1261
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1120, !dbg !1263
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1264
    #dbg_value(ptr %19, !1128, !DIExpression(), !1265)
    #dbg_value(i32 0, !1131, !DIExpression(), !1265)
    #dbg_value(i32 2, !1132, !DIExpression(), !1265)
  %20 = load i32, ptr %19, align 4, !dbg !1267
  %21 = icmp slt i32 %20, 0, !dbg !1268
  br i1 %21, label %24, label %22, !dbg !1269

22:                                               ; preds = %0
  %23 = icmp samesign ugt i32 %20, 2, !dbg !1270
  br i1 %23, label %24, label %31, !dbg !1271

24:                                               ; preds = %22, %0
  %25 = phi i32 [ 0, %0 ], [ 2, %22 ]
  store i32 %25, ptr %19, align 4, !dbg !1265
  %26 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1272
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1116, !dbg !1274
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1275
  %29 = add nsw i32 %28, 1, !dbg !1276
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !1277
  %30 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1278
  br label %31, !dbg !1280

31:                                               ; preds = %22, %24
  %32 = phi ptr addrspace(271) [ %17, %22 ], [ %30, %24 ], !dbg !1278
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1116, !dbg !1281
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1282
    #dbg_value(ptr %34, !1128, !DIExpression(), !1283)
    #dbg_value(i32 0, !1131, !DIExpression(), !1283)
    #dbg_value(i32 poison, !1132, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !1283)
  %35 = load i32, ptr %34, align 4, !dbg !1285
  %36 = icmp slt i32 %35, 0, !dbg !1286
  br i1 %36, label %45, label %37, !dbg !1287

37:                                               ; preds = %31
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 7088, !dbg !1288
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1096, !dbg !1289
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1289
  %41 = getelementptr inbounds i32, ptr addrspace(271) %38, i32 %40, !dbg !1290
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1290
    #dbg_value(i32 %42, !1132, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !1283)
  %43 = add nsw i32 %42, -3, !dbg !1291
    #dbg_value(i32 %43, !1132, !DIExpression(), !1283)
  %44 = icmp sgt i32 %35, %43, !dbg !1292
  br i1 %44, label %45, label %47, !dbg !1293

45:                                               ; preds = %31, %37
  %46 = phi i32 [ 0, %31 ], [ %43, %37 ]
  store i32 %46, ptr %34, align 4, !dbg !1283
  br label %50, !dbg !1294

47:                                               ; preds = %37
  %48 = add nsw i32 %35, -1, !dbg !1295
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1124, !dbg !1297
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !1298
  br label %50, !dbg !1299

50:                                               ; preds = %45, %47
  %51 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1300
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 1120, !dbg !1301
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1301
  %54 = add nsw i32 %53, 1, !dbg !1302
  %55 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.1, i32 noundef %54) #13, !dbg !1303
  %56 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1304
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1120, !dbg !1305
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1305
    #dbg_value(i32 %58, !552, !DIExpression(), !1306)
    #dbg_value(i32 1, !553, !DIExpression(), !1306)
    #dbg_assign(i1 poison, !522, !DIExpression(), !1235, ptr %2, !DIExpression(), !1232)
    #dbg_value(ptr @.str.1, !519, !DIExpression(), !1232)
    #dbg_value(i32 %58, !520, !DIExpression(), !1232)
    #dbg_value(i32 1, !521, !DIExpression(), !1232)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !1307
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1308
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 8, !dbg !1309
    #dbg_value(ptr addrspace(271) %59, !526, !DIExpression(), !1232)
  %60 = add nsw i32 %58, 1, !dbg !1310
  %61 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.1, i32 noundef %60) #13, !dbg !1311
  %62 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !1312
  call void @Flash_FindLabel(ptr noundef %62, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #13, !dbg !1313
  call void @Flash_ClipGotoLabel(ptr noundef %62, ptr noundef nonnull %1, ptr noundef nonnull @.str.57) #13, !dbg !1314
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1315
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !1315
  %63 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1316
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 6728, !dbg !1317
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1096, !dbg !1318
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !1318
  %67 = getelementptr inbounds [15 x i32], ptr addrspace(271) %64, i32 %66, !dbg !1316
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1120, !dbg !1319
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1319
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1116, !dbg !1320
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !1320
  %72 = getelementptr i32, ptr addrspace(271) %67, i32 %69, !dbg !1316
  %73 = getelementptr i32, ptr addrspace(271) %72, i32 %71, !dbg !1316
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1321
    #dbg_value(i32 %74, !1230, !DIExpression(), !1242)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1112, !dbg !1322
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1322
  %77 = icmp eq i32 %76, 0, !dbg !1324
  %78 = select i1 %77, i32 1048, i32 1052
  %79 = select i1 %77, i32 34749, i32 33400
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 %78, !dbg !1325
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !1325
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1325
  call void @Voice_PlayWithSubtitle(ptr noundef %82, i32 noundef %79, i32 noundef %74) #13, !dbg !1325
  %83 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1326
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1084, !dbg !1327
  store i32 %74, ptr addrspace(271) %84, align 4, !dbg !1328
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1329
  ret void, !dbg !1330
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_MoveCursor(i32 noundef %0) local_unnamed_addr #4 !dbg !1331 {
    #dbg_value(i32 %0, !1333, !DIExpression(), !1336)
    #dbg_value(i32 0, !1334, !DIExpression(), !1336)
  %2 = icmp eq i32 %0, 1, !dbg !1337
  %3 = zext i1 %2 to i32, !dbg !1337
  %4 = icmp eq i32 %0, 0, !dbg !1337
  %5 = select i1 %4, i32 -1, i32 %3, !dbg !1337
    #dbg_value(i32 %5, !1334, !DIExpression(), !1336)
  %6 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1338
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1112, !dbg !1339
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1340
  switch i32 %8, label %83 [
    i32 0, label %9
    i32 1, label %45
    i32 2, label %81
  ], !dbg !1341

9:                                                ; preds = %1
  tail call void @Train_CursorGoto(i32 noundef 0) #14, !dbg !1342
  %10 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1344
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1092, !dbg !1345
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1112, !dbg !1346
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1346
  %14 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %13, !dbg !1344
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1347
  %16 = add nsw i32 %15, %5, !dbg !1348
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !1349
  %17 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1350
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1092, !dbg !1351
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1112, !dbg !1352
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1352
  %21 = getelementptr inbounds i32, ptr addrspace(271) %18, i32 %20, !dbg !1350
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1353
    #dbg_value(ptr %22, !1354, !DIExpression(), !1361)
    #dbg_value(i32 0, !1359, !DIExpression(), !1361)
    #dbg_value(i32 1, !1360, !DIExpression(), !1361)
  %23 = load i32, ptr %22, align 4, !dbg !1363
  %24 = icmp slt i32 %23, 0, !dbg !1365
  br i1 %24, label %27, label %25, !dbg !1366

25:                                               ; preds = %9
  %26 = icmp samesign ugt i32 %23, 1, !dbg !1367
  br i1 %26, label %27, label %29, !dbg !1369

27:                                               ; preds = %25, %9
  %28 = phi i32 [ 1, %9 ], [ 0, %25 ]
  store i32 %28, ptr %22, align 4, !dbg !1370
  br label %29, !dbg !1371

29:                                               ; preds = %25, %27
  tail call void @Train_CursorGoto(i32 noundef 1) #14, !dbg !1372
  %30 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #13, !dbg !1373
  %31 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1374
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1092, !dbg !1375
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1374
  %34 = add nsw i32 %33, 2, !dbg !1376
    #dbg_value(i32 %34, !1335, !DIExpression(), !1336)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1112, !dbg !1377
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1377
  %37 = icmp eq i32 %36, 0, !dbg !1379
  %38 = select i1 %37, i32 1048, i32 1052
  %39 = select i1 %37, i32 34749, i32 33400
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 %38, !dbg !1380
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !1380
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1380
  tail call void @Voice_PlayWithSubtitle(ptr noundef %42, i32 noundef %39, i32 noundef %34) #13, !dbg !1380
  %43 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1381
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1084, !dbg !1382
  store i32 %34, ptr addrspace(271) %44, align 4, !dbg !1383
  br label %83, !dbg !1384

45:                                               ; preds = %1
  tail call void @Train_CursorGoto(i32 noundef 0) #14, !dbg !1385
  %46 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1386
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1092, !dbg !1387
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1112, !dbg !1388
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1388
  %50 = getelementptr inbounds i32, ptr addrspace(271) %47, i32 %49, !dbg !1386
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1389
  %52 = add nsw i32 %51, %5, !dbg !1390
  store i32 %52, ptr addrspace(271) %50, align 4, !dbg !1391
  %53 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1392
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1092, !dbg !1393
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1112, !dbg !1394
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1394
  %57 = getelementptr inbounds i32, ptr addrspace(271) %54, i32 %56, !dbg !1392
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1395
    #dbg_value(ptr %58, !1354, !DIExpression(), !1396)
    #dbg_value(i32 0, !1359, !DIExpression(), !1396)
    #dbg_value(i32 2, !1360, !DIExpression(), !1396)
  %59 = load i32, ptr %58, align 4, !dbg !1398
  %60 = icmp slt i32 %59, 0, !dbg !1399
  br i1 %60, label %63, label %61, !dbg !1400

61:                                               ; preds = %45
  %62 = icmp samesign ugt i32 %59, 2, !dbg !1401
  br i1 %62, label %63, label %65, !dbg !1402

63:                                               ; preds = %61, %45
  %64 = phi i32 [ 2, %45 ], [ 0, %61 ]
  store i32 %64, ptr %58, align 4, !dbg !1403
  br label %65, !dbg !1404

65:                                               ; preds = %61, %63
  tail call void @Train_CursorGoto(i32 noundef 1) #14, !dbg !1405
  %66 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #13, !dbg !1406
  %67 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1407
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 1096, !dbg !1407
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1407
  %70 = add nsw i32 %69, 1, !dbg !1408
    #dbg_value(i32 %70, !1335, !DIExpression(), !1336)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 1112, !dbg !1409
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1409
  %73 = icmp eq i32 %72, 0, !dbg !1411
  %74 = select i1 %73, i32 1048, i32 1052
  %75 = select i1 %73, i32 34749, i32 33400
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 %74, !dbg !1412
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !1412
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1412
  tail call void @Voice_PlayWithSubtitle(ptr noundef %78, i32 noundef %75, i32 noundef %70) #13, !dbg !1412
  %79 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1413
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1084, !dbg !1414
  store i32 %70, ptr addrspace(271) %80, align 4, !dbg !1415
  br label %83, !dbg !1416

81:                                               ; preds = %1
  %82 = tail call i32 @Train_MoveRow(i32 noundef %5) #14, !dbg !1417
  br label %83, !dbg !1418

83:                                               ; preds = %1, %81, %65, %29
  ret void, !dbg !1419
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Train_RestoreScroll() local_unnamed_addr #6 !dbg !1420 {
  %1 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1424
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1116, !dbg !1425
    #dbg_value(ptr addrspace(271) %2, !1422, !DIExpression(), !1426)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1100, !dbg !1427
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1096, !dbg !1428
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1428
  %6 = getelementptr inbounds i32, ptr addrspace(271) %3, i32 %5, !dbg !1429
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1430
  store i32 %7, ptr addrspace(271) %2, align 4, !dbg !1431
  %8 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1432
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 7088, !dbg !1433
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1096, !dbg !1434
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1434
  %12 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %11, !dbg !1432
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1432
  %14 = add nsw i32 %13, -3, !dbg !1435
    #dbg_value(i32 %14, !1423, !DIExpression(), !1426)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1100, !dbg !1436
  %16 = getelementptr inbounds i32, ptr addrspace(271) %15, i32 %11, !dbg !1438
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1438
  %18 = icmp slt i32 %14, %17, !dbg !1439
  br i1 %18, label %19, label %31, !dbg !1440

19:                                               ; preds = %0
  store i32 %14, ptr addrspace(271) %2, align 4, !dbg !1441
  %20 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1443
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 7088, !dbg !1444
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1096, !dbg !1445
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1445
  %24 = getelementptr inbounds i32, ptr addrspace(271) %21, i32 %23, !dbg !1443
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1443
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1100, !dbg !1446
  %27 = getelementptr inbounds i32, ptr addrspace(271) %26, i32 %23, !dbg !1447
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1447
  %29 = sub i32 %28, %25, !dbg !1448
  %30 = add i32 %29, 3, !dbg !1448
  br label %31, !dbg !1449

31:                                               ; preds = %0, %19
  %32 = phi i32 [ %30, %19 ], [ 0, %0 ], !dbg !1450
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1120, !dbg !1450
  store i32 %32, ptr addrspace(271) %33, align 4, !dbg !1450
  ret void, !dbg !1451
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Train_SaveCursor() local_unnamed_addr #6 !dbg !1452 {
  %1 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1453
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1120, !dbg !1454
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1454
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1116, !dbg !1455
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1455
  %6 = add nsw i32 %5, %3, !dbg !1456
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1100, !dbg !1457
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1096, !dbg !1458
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1458
  %10 = getelementptr inbounds i32, ptr addrspace(271) %7, i32 %9, !dbg !1459
  store i32 %6, ptr addrspace(271) %10, align 4, !dbg !1460
  ret void, !dbg !1461
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Train_BuildLists(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #7 !dbg !1462 {
    #dbg_value(ptr %0, !1468, !DIExpression(), !1478)
    #dbg_value(ptr %1, !1469, !DIExpression(), !1478)
    #dbg_value(i32 0, !1470, !DIExpression(), !1478)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 5760
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 5400
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 5580
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 5940
  br label %9, !dbg !1479

9:                                                ; preds = %2, %129
  %10 = phi i64 [ 0, %2 ], [ %131, %129 ]
    #dbg_value(i64 %10, !1470, !DIExpression(), !1478)
    #dbg_value(ptr %0, !1480, !DIExpression(), !1488)
    #dbg_value(i64 %10, !1486, !DIExpression(), !1488)
    #dbg_value(ptr addrspace(271) null, !1487, !DIExpression(), !1488)
  %11 = trunc nuw nsw i64 %10 to i32, !dbg !1490
  %12 = load ptr addrspace(271), ptr %0, align 4, !dbg !1491
  switch i32 %11, label %17 [
    i32 0, label %18
    i32 1, label %13
    i32 2, label %15
  ], !dbg !1490

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 208, !dbg !1493
    #dbg_value(ptr addrspace(271) %14, !1487, !DIExpression(), !1488)
  br label %18, !dbg !1494

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 384, !dbg !1495
    #dbg_value(ptr addrspace(271) %16, !1487, !DIExpression(), !1488)
  br label %18, !dbg !1496

17:                                               ; preds = %9
  unreachable

18:                                               ; preds = %9, %13, %15
  %19 = phi ptr addrspace(271) [ %16, %15 ], [ %14, %13 ], [ %12, %9 ], !dbg !1488
    #dbg_value(ptr addrspace(271) %19, !1487, !DIExpression(), !1488)
    #dbg_value(ptr addrspace(271) %19, !1471, !DIExpression(), !1497)
    #dbg_value(i32 0, !1474, !DIExpression(), !1497)
  %20 = getelementptr inbounds nuw [15 x [30 x i32]], ptr %1, i64 %10
  %21 = getelementptr inbounds nuw [15 x i32], ptr %5, i64 %10
  %22 = getelementptr inbounds nuw [15 x i32], ptr %6, i64 %10
  %23 = getelementptr inbounds nuw [15 x i32], ptr %7, i64 %10
  br label %24, !dbg !1498

24:                                               ; preds = %122, %18
  %25 = phi ptr addrspace(271) [ %19, %18 ], [ %128, %122 ], !dbg !1499
  %26 = phi i32 [ 0, %18 ], [ %123, %122 ], !dbg !1497
    #dbg_value(i32 %26, !1474, !DIExpression(), !1497)
    #dbg_value(ptr addrspace(271) %25, !1471, !DIExpression(), !1497)
    #dbg_value(i32 0, !1475, !DIExpression(), !1500)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !1501
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1502
    #dbg_value(i32 %28, !1477, !DIExpression(), !1500)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 2
  %30 = load i8, ptr addrspace(271) %29, align 2, !dbg !1503
  %31 = zext i8 %30 to i32, !dbg !1505
  %32 = add nsw i32 %28, %31, !dbg !1506
  %33 = icmp ult i32 %28, %32, !dbg !1507
  br i1 %33, label %34, label %122, !dbg !1508

34:                                               ; preds = %24
  %35 = sext i32 %26 to i64
  %36 = getelementptr inbounds [30 x i32], ptr %20, i64 %35
  br label %37, !dbg !1508

37:                                               ; preds = %34, %102
  %38 = phi i32 [ %28, %34 ], [ %103, %102 ]
  %39 = phi i8 [ %30, %34 ], [ %104, %102 ]
  %40 = phi i32 [ %28, %34 ], [ %106, %102 ]
  %41 = phi i32 [ 0, %34 ], [ %105, %102 ]
    #dbg_value(i32 %40, !1477, !DIExpression(), !1500)
    #dbg_value(i32 %41, !1475, !DIExpression(), !1500)
    #dbg_value(ptr %0, !1509, !DIExpression(), !1517)
    #dbg_value(i32 %40, !1514, !DIExpression(), !1517)
    #dbg_value(i32 0, !1515, !DIExpression(), !1517)
    #dbg_value(i32 0, !1516, !DIExpression(), !1517)
  %42 = load i32, ptr %3, align 4
  %43 = icmp eq i32 %42, 0, !dbg !1521
  br i1 %43, label %96, label %44, !dbg !1523

44:                                               ; preds = %37
  %45 = load ptr addrspace(271), ptr %4, align 4
  %46 = and i32 %42, 3, !dbg !1524
  %47 = icmp ult i32 %42, 4, !dbg !1524
  br i1 %47, label %78, label %48, !dbg !1524

48:                                               ; preds = %44
  %49 = and i32 %42, -4, !dbg !1523
  br label %50, !dbg !1523

50:                                               ; preds = %50, %48
  %51 = phi i32 [ 0, %48 ], [ %73, %50 ]
  %52 = phi i32 [ 0, %48 ], [ %72, %50 ]
  %53 = phi i32 [ 0, %48 ], [ %74, %50 ]
    #dbg_value(i32 %51, !1516, !DIExpression(), !1517)
    #dbg_value(i32 %52, !1515, !DIExpression(), !1517)
  %54 = getelementptr inbounds nuw i32, ptr addrspace(271) %45, i32 %51, !dbg !1525
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1525
  %56 = icmp eq i32 %55, %40, !dbg !1528
    #dbg_value(i32 poison, !1515, !DIExpression(), !1517)
    #dbg_value(i32 %51, !1516, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1517)
  %57 = getelementptr inbounds nuw i32, ptr addrspace(271) %45, i32 %51, !dbg !1525
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !1525
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1525
  %60 = icmp eq i32 %59, %40, !dbg !1529
    #dbg_value(i32 poison, !1515, !DIExpression(), !1517)
    #dbg_value(i32 %51, !1516, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1517)
  %61 = getelementptr inbounds nuw i32, ptr addrspace(271) %45, i32 %51, !dbg !1525
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8, !dbg !1525
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1525
  %64 = icmp eq i32 %63, %40, !dbg !1530
    #dbg_value(i32 poison, !1515, !DIExpression(), !1517)
    #dbg_value(i32 %51, !1516, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1517)
  %65 = getelementptr inbounds nuw i32, ptr addrspace(271) %45, i32 %51, !dbg !1525
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 12, !dbg !1525
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1525
  %68 = icmp eq i32 %67, %40, !dbg !1531
  %69 = select i1 %68, i1 true, i1 %64, !dbg !1532
  %70 = select i1 %69, i1 true, i1 %60, !dbg !1532
  %71 = select i1 %70, i1 true, i1 %56, !dbg !1532
  %72 = select i1 %71, i32 1, i32 %52, !dbg !1532
    #dbg_value(i32 %72, !1515, !DIExpression(), !1517)
  %73 = add nuw i32 %51, 4, !dbg !1533
    #dbg_value(i32 %73, !1516, !DIExpression(), !1517)
  %74 = add i32 %53, 4, !dbg !1534
  %75 = icmp eq i32 %74, %49, !dbg !1534
  br i1 %75, label %76, label %50, !dbg !1534, !llvm.loop !1535

76:                                               ; preds = %50
  %77 = icmp eq i32 %46, 0, !dbg !1524
  br i1 %77, label %93, label %78, !dbg !1524

78:                                               ; preds = %76, %44
  %79 = phi i32 [ 0, %44 ], [ %73, %76 ]
  %80 = phi i32 [ 0, %44 ], [ %72, %76 ]
  %81 = icmp ne i32 %46, 0, !dbg !1537
  tail call void @llvm.assume(i1 %81), !dbg !1537
  br label %82, !dbg !1537

82:                                               ; preds = %82, %78
  %83 = phi i32 [ %79, %78 ], [ %90, %82 ]
  %84 = phi i32 [ %80, %78 ], [ %89, %82 ]
  %85 = phi i32 [ 0, %78 ], [ %91, %82 ]
    #dbg_value(i32 %83, !1516, !DIExpression(), !1517)
    #dbg_value(i32 %84, !1515, !DIExpression(), !1517)
  %86 = getelementptr inbounds nuw i32, ptr addrspace(271) %45, i32 %83, !dbg !1525
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !1525
  %88 = icmp eq i32 %87, %40, !dbg !1538
  %89 = select i1 %88, i32 1, i32 %84, !dbg !1539
    #dbg_value(i32 %89, !1515, !DIExpression(), !1517)
  %90 = add nuw i32 %83, 1, !dbg !1540
    #dbg_value(i32 %90, !1516, !DIExpression(), !1517)
  %91 = add i32 %85, 1, !dbg !1541
  %92 = icmp eq i32 %91, %46, !dbg !1541
  br i1 %92, label %93, label %82, !dbg !1541, !llvm.loop !1542

93:                                               ; preds = %82, %76
  %94 = phi i32 [ %72, %76 ], [ %89, %82 ], !dbg !1544
  %95 = icmp eq i32 %94, 0, !dbg !1545
  br i1 %95, label %96, label %102, !dbg !1546

96:                                               ; preds = %37, %93
  %97 = sext i32 %41 to i64, !dbg !1547
  %98 = getelementptr inbounds i32, ptr %36, i64 %97, !dbg !1547
  store i32 %40, ptr %98, align 4, !dbg !1549
  %99 = add nsw i32 %41, 1, !dbg !1550
    #dbg_value(i32 %99, !1475, !DIExpression(), !1500)
  %100 = load i8, ptr addrspace(271) %29, align 2, !dbg !1503
  %101 = load i32, ptr addrspace(271) %27, align 4, !dbg !1551
  br label %102, !dbg !1552

102:                                              ; preds = %93, %96
  %103 = phi i32 [ %38, %93 ], [ %101, %96 ], !dbg !1551
  %104 = phi i8 [ %39, %93 ], [ %100, %96 ], !dbg !1503
  %105 = phi i32 [ %41, %93 ], [ %99, %96 ], !dbg !1500
    #dbg_value(i32 %105, !1475, !DIExpression(), !1500)
  %106 = add nuw i32 %40, 1, !dbg !1553
    #dbg_value(i32 %106, !1477, !DIExpression(), !1500)
  %107 = zext i8 %104 to i32, !dbg !1505
  %108 = add nsw i32 %103, %107, !dbg !1506
  %109 = icmp ult i32 %106, %108, !dbg !1554
  br i1 %109, label %37, label %110, !dbg !1555, !llvm.loop !1556

110:                                              ; preds = %102
  %111 = icmp eq i32 %105, 0, !dbg !1559
  br i1 %111, label %122, label %112, !dbg !1561

112:                                              ; preds = %110
  %113 = sext i32 %26 to i64, !dbg !1562
  %114 = getelementptr inbounds i32, ptr %21, i64 %113, !dbg !1562
  store i32 %105, ptr %114, align 4, !dbg !1564
  %115 = load i16, ptr addrspace(271) %25, align 4, !dbg !1565
  %116 = zext i16 %115 to i32, !dbg !1566
  %117 = getelementptr inbounds i32, ptr %22, i64 %113, !dbg !1567
  store i32 %116, ptr %117, align 4, !dbg !1568
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !1569
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1570
  %120 = getelementptr inbounds i32, ptr %23, i64 %113, !dbg !1571
  store i32 %119, ptr %120, align 4, !dbg !1572
  %121 = add nsw i32 %26, 1, !dbg !1573
    #dbg_value(i32 %121, !1474, !DIExpression(), !1497)
  br label %122, !dbg !1574

122:                                              ; preds = %24, %112, %110
  %123 = phi i32 [ %121, %112 ], [ %26, %110 ], [ %26, %24 ], !dbg !1497
    #dbg_value(i32 %123, !1474, !DIExpression(), !1497)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 3, !dbg !1575
  %125 = load i8, ptr addrspace(271) %124, align 1, !dbg !1575
  %126 = and i8 %125, 4, !dbg !1577
  %127 = icmp eq i8 %126, 0, !dbg !1578
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !1579
    #dbg_value(ptr addrspace(271) poison, !1471, !DIExpression(), !1497)
  br i1 %127, label %24, label %129

129:                                              ; preds = %122
  %130 = getelementptr inbounds nuw i32, ptr %8, i64 %10, !dbg !1580
  store i32 %123, ptr %130, align 4, !dbg !1581
  %131 = add nuw nsw i64 %10, 1, !dbg !1582
    #dbg_value(i64 %131, !1470, !DIExpression(), !1478)
  %132 = icmp eq i64 %131, 3, !dbg !1583
  br i1 %132, label %133, label %9, !dbg !1584, !llvm.loop !1585

133:                                              ; preds = %129
  ret void, !dbg !1588
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_DrawTitle() local_unnamed_addr #4 !dbg !1589 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1593
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !1594
    #dbg_assign(i1 poison, !1591, !DIExpression(), !1594, ptr %2, !DIExpression(), !1595)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1596
  %3 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1597
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1598
    #dbg_value(ptr addrspace(271) %4, !1592, !DIExpression(), !1595)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1096, !dbg !1599
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1599
  %7 = shl nsw i32 %6, 6, !dbg !1600
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1601
  store i32 %7, ptr %8, align 4, !dbg !1602, !DIAssignID !1603
    #dbg_assign(i32 %7, !1591, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1603, ptr %8, !DIExpression(), !1595)
  %9 = add nsw i32 %7, 64, !dbg !1604
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1605
  store i32 %9, ptr %10, align 4, !dbg !1606, !DIAssignID !1607
    #dbg_assign(i32 %9, !1591, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1607, ptr %10, !DIExpression(), !1595)
  store i32 0, ptr %2, align 4, !dbg !1608, !DIAssignID !1609
    #dbg_assign(i32 0, !1591, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1609, ptr %2, !DIExpression(), !1595)
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1610
  store i32 256, ptr %11, align 4, !dbg !1611, !DIAssignID !1612
    #dbg_assign(i32 256, !1591, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1612, ptr %11, !DIExpression(), !1595)
  %12 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1613
    #dbg_assign(i1 poison, !724, !DIExpression(), !1593, ptr %1, !DIExpression(), !1614)
    #dbg_value(ptr %12, !730, !DIExpression(), !1614)
    #dbg_value(ptr null, !731, !DIExpression(), !1614)
    #dbg_value(ptr @.str.21, !732, !DIExpression(), !1614)
    #dbg_value(ptr %2, !733, !DIExpression(), !1614)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !1616
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull @.str.21, ptr noundef nonnull %1) #13, !dbg !1617
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1618
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !1619
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1620
  ret void, !dbg !1621
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_DrawIconWin() local_unnamed_addr #4 !dbg !1622 {
  %1 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1623
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1112, !dbg !1625
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1625
  %4 = icmp eq i32 %3, 1, !dbg !1626
  %5 = select i1 %4, i32 2, i32 0
  tail call void @IconWin_SetIcon(i32 noundef %5) #13, !dbg !1627
  tail call void @IconWin_Draw() #13, !dbg !1628
  ret void, !dbg !1629
}

; Function Attrs: noimplicitfloat
declare !dbg !1630 dso_local void @IconWin_SetIcon(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1631 dso_local void @IconWin_Draw() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_DrawBg() local_unnamed_addr #4 !dbg !1632 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1636
    #dbg_assign(i1 poison, !1634, !DIExpression(), !1636, ptr %1, !DIExpression(), !1637)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !1638
    #dbg_assign(i1 poison, !1635, !DIExpression(), !1638, ptr %2, !DIExpression(), !1637)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !1639
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1640
  store i32 0, ptr %2, align 4, !dbg !1641, !DIAssignID !1642
    #dbg_assign(i32 0, !1635, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1642, ptr %2, !DIExpression(), !1637)
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1643
  store i32 0, ptr %3, align 4, !dbg !1644, !DIAssignID !1645
    #dbg_assign(i32 0, !1635, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1645, ptr %3, !DIExpression(), !1637)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1646
  store i32 512, ptr %4, align 4, !dbg !1647, !DIAssignID !1648
    #dbg_assign(i32 512, !1635, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1648, ptr %4, !DIExpression(), !1637)
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1649
  store i32 128, ptr %5, align 4, !dbg !1650, !DIAssignID !1651
    #dbg_assign(i32 128, !1635, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1651, ptr %5, !DIExpression(), !1637)
  %6 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1652
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1653
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1654
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.22, ptr noundef nonnull %1) #13, !dbg !1655
  %9 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1656
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1657
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1658
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1060, !dbg !1659
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1660
  call void @FlashAnim_Scroll(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %13, ptr noundef null, float noundef 0x3FA845C880000000, float noundef 0.000000e+00) #13, !dbg !1661
  %14 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1662
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 52, !dbg !1663
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1663
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1662
  call void @Sprite_DrawPicture(ptr noundef %17, i32 noundef 0, i32 noundef 0, i32 noundef 128) #13, !dbg !1664
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1665
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !1665
  ret void, !dbg !1666
}

; Function Attrs: noimplicitfloat
declare !dbg !1667 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1671 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_DrawGuides() local_unnamed_addr #4 !dbg !1674 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1685
    #dbg_assign(i1 poison, !1676, !DIExpression(), !1685, ptr %1, !DIExpression(), !1686)
  %2 = alloca [2 x [256 x i8]], align 16, !DIAssignID !1687
    #dbg_assign(i1 poison, !1677, !DIExpression(), !1687, ptr %2, !DIExpression(), !1686)
  %3 = alloca [2 x [256 x i8]], align 16, !DIAssignID !1688
    #dbg_assign(i1 poison, !1680, !DIExpression(), !1688, ptr %3, !DIExpression(), !1686)
  %4 = alloca [2 x [256 x i8]], align 16, !DIAssignID !1689
    #dbg_assign(i1 poison, !1681, !DIExpression(), !1689, ptr %4, !DIExpression(), !1686)
  %5 = alloca [256 x i8], align 16, !DIAssignID !1690
    #dbg_assign(i1 poison, !1682, !DIExpression(), !1690, ptr %5, !DIExpression(), !1686)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !1691
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1692
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(512) %2, ptr noundef nonnull align 16 dereferenceable(512) @__const.Train_DrawGuides.guide, i64 512, i1 false), !dbg !1693, !DIAssignID !1694
    #dbg_assign(i1 poison, !1677, !DIExpression(), !1694, ptr %2, !DIExpression(), !1686)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !1695
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(512) %3, ptr noundef nonnull align 16 dereferenceable(512) @__const.Train_DrawGuides.eye, i64 512, i1 false), !dbg !1696, !DIAssignID !1697
    #dbg_assign(i1 poison, !1680, !DIExpression(), !1697, ptr %3, !DIExpression(), !1686)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1698
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(512) %4, ptr noundef nonnull align 16 dereferenceable(512) @__const.Train_DrawGuides.mouth, i64 512, i1 false), !dbg !1699, !DIAssignID !1700
    #dbg_assign(i1 poison, !1681, !DIExpression(), !1700, ptr %4, !DIExpression(), !1686)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1701
  %6 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1702
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1112, !dbg !1703
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1703
  %9 = icmp ne i32 %8, 0, !dbg !1704
  %10 = zext i1 %9 to i32, !dbg !1705
    #dbg_value(i32 %10, !1683, !DIExpression(), !1686)
    #dbg_value(i32 0, !1684, !DIExpression(), !1686)
  %11 = zext i1 %9 to i64, !dbg !1706
  %12 = select i1 %9, i64 256, i64 0
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 %12
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 256, !dbg !1706
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 256, !dbg !1706
  br label %16, !dbg !1706

16:                                               ; preds = %0, %84
  %17 = phi i1 [ true, %0 ], [ false, %84 ]
  %18 = phi ptr [ %3, %0 ], [ %14, %84 ]
  %19 = phi ptr [ %2, %0 ], [ %15, %84 ]
  %20 = phi i64 [ 0, %0 ], [ 1, %84 ]
    #dbg_value(i64 %20, !1684, !DIExpression(), !1686)
  %21 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1707
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1032, !dbg !1710
  %23 = trunc nuw nsw i64 %20 to i32, !dbg !1707
  %24 = getelementptr inbounds nuw i32, ptr addrspace(271) %22, i32 %23, !dbg !1707
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1707
  %26 = icmp eq i32 %25, 0, !dbg !1711
  %27 = select i1 %26, i32 98, i32 97, !dbg !1707
  %28 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull %18, i32 noundef %27) #13, !dbg !1712
  %29 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1713
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !1714
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1715
  call void @Flash_FindLabel(ptr noundef %31, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #13, !dbg !1716
  %32 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1717
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 8, !dbg !1718
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1719
  call void @Flash_ClipSetFlags(ptr noundef %34, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #13, !dbg !1720
  %35 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1721
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1032, !dbg !1722
  %37 = getelementptr inbounds nuw i32, ptr addrspace(271) %36, i32 %23, !dbg !1721
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1721
  %39 = add nsw i32 %38, 97, !dbg !1723
  %40 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull %18, i32 noundef %39) #13, !dbg !1724
  %41 = icmp eq i64 %20, %11, !dbg !1725
  br i1 %41, label %42, label %84, !dbg !1727

42:                                               ; preds = %16
  %43 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1728
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !1730
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !1731
  call void @Flash_FindLabel(ptr noundef %45, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #13, !dbg !1732
  %46 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1733
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8, !dbg !1734
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1735
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 256, !dbg !1736
  %50 = getelementptr inbounds nuw i32, ptr addrspace(271) %49, i32 %10, !dbg !1737
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1738
  call void @FlashAnim_Blink(ptr noundef %48, ptr noundef nonnull %1, ptr noundef %51, i32 noundef 0) #13, !dbg !1739
  %52 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1740
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 1032, !dbg !1741
  %54 = getelementptr inbounds nuw i32, ptr addrspace(271) %53, i32 %10, !dbg !1740
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1740
  %56 = icmp eq i32 %55, 0, !dbg !1742
  %57 = select i1 %56, i32 98, i32 97, !dbg !1740
  %58 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull %13, i32 noundef %57) #13, !dbg !1743
  %59 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1744
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 8, !dbg !1745
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1746
  call void @Flash_FindLabel(ptr noundef %61, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #13, !dbg !1747
  %62 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1748
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 8, !dbg !1749
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1750
  call void @Flash_ClipSetFlags(ptr noundef %64, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #13, !dbg !1751
  %65 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1752
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 1032, !dbg !1753
  %67 = getelementptr inbounds nuw i32, ptr addrspace(271) %66, i32 %10, !dbg !1752
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1752
  %69 = add nsw i32 %68, 97, !dbg !1754
  %70 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull %13, i32 noundef %69) #13, !dbg !1755
  %71 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1756
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 8, !dbg !1757
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1758
  call void @Flash_FindLabel(ptr noundef %73, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #13, !dbg !1759
  %74 = call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !1760
  %75 = icmp eq i32 %74, 3, !dbg !1762
  %76 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1763
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 8, !dbg !1763
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1763
  br i1 %75, label %79, label %83, !dbg !1764

79:                                               ; preds = %42
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 264, !dbg !1765
  %81 = getelementptr inbounds nuw i32, ptr addrspace(271) %80, i32 %10, !dbg !1767
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1768
  call void @FlashAnim_Talk(ptr noundef %78, ptr noundef nonnull %1, ptr noundef %82, i32 noundef 0) #13, !dbg !1769
  br label %84, !dbg !1770

83:                                               ; preds = %42
  call void @FlashAnim_ShowNext2(ptr noundef %78, ptr noundef nonnull %1, i32 noundef 0) #13, !dbg !1771
  br label %84

84:                                               ; preds = %79, %83, %16
  %85 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1773
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 8, !dbg !1774
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1775
  call void @Flash_FindLabel(ptr noundef %87, ptr noundef null, ptr noundef nonnull %19, ptr noundef nonnull %1) #13, !dbg !1776
  %88 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1777
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 8, !dbg !1778
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1779
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1032, !dbg !1780
  %92 = getelementptr inbounds nuw i32, ptr addrspace(271) %91, i32 %23, !dbg !1781
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1781
  call void @Flash_ClipSetTex(ptr noundef %90, ptr noundef nonnull %1, i32 noundef %93) #13, !dbg !1782
    #dbg_value(i64 %20, !1684, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1686)
  br i1 %17, label %16, label %94, !dbg !1783, !llvm.loop !1784

94:                                               ; preds = %84
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1787
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1787
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !1787
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1787
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !1787
  ret void, !dbg !1788
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #8

; Function Attrs: noimplicitfloat
declare !dbg !1789 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1792 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1793 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1794 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_Init(i32 noundef %0) local_unnamed_addr #4 !dbg !1795 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !1813
    #dbg_assign(i1 poison, !1798, !DIExpression(), !1813, ptr %2, !DIExpression(), !1814)
    #dbg_value(i32 %0, !1797, !DIExpression(), !1814)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1815
    #dbg_assign(ptr addrspace(271) null, !1798, !DIExpression(), !1816, ptr %2, !DIExpression(), !1814)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 7136, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !1817
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1818
  store ptr addrspace(271) %4, ptr @gTrain, align 4, !dbg !1819
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 7136) #13, !dbg !1820
  %6 = load ptr addrspace(271), ptr @gMenuArc6, align 4, !dbg !1821
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !1822
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1822
  %9 = and i32 %8, -4, !dbg !1823
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !1824
  %11 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1825
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !1826
  %12 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1827
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !1828
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1827
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #13, !dbg !1829
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1830
  %17 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1831
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !1832
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !1833
    #dbg_value(i32 2, !1834, !DIExpression(), !1840)
    #dbg_value(ptr poison, !1839, !DIExpression(), !1840)
  %19 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1842
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !1843
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1843
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !1844
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1844
  %24 = and i32 %23, -4, !dbg !1845
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !1846
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !1847
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !1848, !DIAssignID !1849
    #dbg_assign(ptr addrspace(271) %25, !1798, !DIExpression(), !1849, ptr %2, !DIExpression(), !1814)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #13, !dbg !1850
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !1851
  %28 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1852
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 52, !dbg !1853
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !1854
    #dbg_value(i32 7, !1834, !DIExpression(), !1855)
    #dbg_value(ptr poison, !1839, !DIExpression(), !1855)
  %30 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1857
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !1858
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1858
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !1859
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1859
  %35 = and i32 %34, -4, !dbg !1860
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !1861
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1862
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !1863, !DIAssignID !1864
    #dbg_assign(ptr addrspace(271) %36, !1798, !DIExpression(), !1864, ptr %2, !DIExpression(), !1814)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #13, !dbg !1865
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !1866
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !1867
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !1867
  %41 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1868
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 56, !dbg !1869
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !1870
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !1871
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !1872
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !1872
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !1873
  %47 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1874
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 76, !dbg !1874
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !1875
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !1876
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !1877
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !1877
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 128, !dbg !1878
  %53 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1879
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 80, !dbg !1879
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !1880
  %55 = load ptr addrspace(271), ptr %2, align 4, !dbg !1881
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !1882
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !1882
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 192, !dbg !1883
  %59 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1884
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 84, !dbg !1884
  store ptr addrspace(271) %58, ptr addrspace(271) %60, align 4, !dbg !1885
  %61 = load ptr addrspace(271), ptr %2, align 4, !dbg !1886
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !1887
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !1887
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 256, !dbg !1888
  %65 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1889
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 128, !dbg !1889
  store ptr addrspace(271) %64, ptr addrspace(271) %66, align 4, !dbg !1890
  %67 = load ptr addrspace(271), ptr %2, align 4, !dbg !1891
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 16, !dbg !1892
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !1892
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 320, !dbg !1893
  %71 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1894
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 132, !dbg !1894
  store ptr addrspace(271) %70, ptr addrspace(271) %72, align 4, !dbg !1895
  %73 = load ptr addrspace(271), ptr %2, align 4, !dbg !1896
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !1897
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !1897
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 384, !dbg !1898
  %77 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1899
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 140, !dbg !1899
  store ptr addrspace(271) %76, ptr addrspace(271) %78, align 4, !dbg !1900
  %79 = load ptr addrspace(271), ptr %2, align 4, !dbg !1901
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !1902
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !1902
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 448, !dbg !1903
  %83 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1904
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 144, !dbg !1904
  store ptr addrspace(271) %82, ptr addrspace(271) %84, align 4, !dbg !1905
  %85 = load ptr addrspace(271), ptr %2, align 4, !dbg !1906
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 16, !dbg !1907
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !1907
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 512, !dbg !1908
  %89 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1909
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 148, !dbg !1909
  store ptr addrspace(271) %88, ptr addrspace(271) %90, align 4, !dbg !1910
  %91 = load ptr addrspace(271), ptr %2, align 4, !dbg !1911
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 16, !dbg !1912
  %93 = load ptr addrspace(271), ptr addrspace(271) %92, align 4, !dbg !1912
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 576, !dbg !1913
  %95 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1914
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 152, !dbg !1914
  store ptr addrspace(271) %94, ptr addrspace(271) %96, align 4, !dbg !1915
  %97 = load ptr addrspace(271), ptr %2, align 4, !dbg !1916
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 16, !dbg !1917
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !1917
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 640, !dbg !1918
  %101 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1919
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 164, !dbg !1919
  store ptr addrspace(271) %100, ptr addrspace(271) %102, align 4, !dbg !1920
  %103 = load ptr addrspace(271), ptr %2, align 4, !dbg !1921
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 16, !dbg !1922
  %105 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !1922
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 704, !dbg !1923
  %107 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1924
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 168, !dbg !1924
  store ptr addrspace(271) %106, ptr addrspace(271) %108, align 4, !dbg !1925
  %109 = load ptr addrspace(271), ptr %2, align 4, !dbg !1926
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 16, !dbg !1927
  %111 = load ptr addrspace(271), ptr addrspace(271) %110, align 4, !dbg !1927
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 768, !dbg !1928
  %113 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1929
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 172, !dbg !1929
  store ptr addrspace(271) %112, ptr addrspace(271) %114, align 4, !dbg !1930
  %115 = load ptr addrspace(271), ptr %2, align 4, !dbg !1931
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 16, !dbg !1932
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !1932
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 832, !dbg !1933
  %119 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1934
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 176, !dbg !1934
  store ptr addrspace(271) %118, ptr addrspace(271) %120, align 4, !dbg !1935
  %121 = load ptr addrspace(271), ptr %2, align 4, !dbg !1936
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 16, !dbg !1937
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !1937
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 896, !dbg !1938
  %125 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1939
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 184, !dbg !1939
  store ptr addrspace(271) %124, ptr addrspace(271) %126, align 4, !dbg !1940
  %127 = load ptr addrspace(271), ptr %2, align 4, !dbg !1941
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 16, !dbg !1942
  %129 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !1942
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 960, !dbg !1943
  %131 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1944
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 188, !dbg !1944
  store ptr addrspace(271) %130, ptr addrspace(271) %132, align 4, !dbg !1945
    #dbg_value(i32 6, !1834, !DIExpression(), !1946)
    #dbg_value(ptr poison, !1839, !DIExpression(), !1946)
  %133 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1948
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 4, !dbg !1949
  %135 = load ptr addrspace(271), ptr addrspace(271) %134, align 4, !dbg !1949
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 24, !dbg !1950
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !1950
  %138 = and i32 %137, -4, !dbg !1951
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 %138, !dbg !1952
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !1953
  store ptr addrspace(271) %139, ptr %2, align 4, !dbg !1954, !DIAssignID !1955
    #dbg_assign(ptr addrspace(271) %139, !1798, !DIExpression(), !1955, ptr %2, !DIExpression(), !1814)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %140, ptr noundef %140) #13, !dbg !1956
  %141 = load ptr addrspace(271), ptr %2, align 4, !dbg !1957
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 16, !dbg !1958
  %143 = load ptr addrspace(271), ptr addrspace(271) %142, align 4, !dbg !1958
  %144 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1959
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 60, !dbg !1959
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !1960
  %146 = load ptr addrspace(271), ptr %2, align 4, !dbg !1961
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !1962
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !1962
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 64, !dbg !1963
  %150 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1964
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 64, !dbg !1964
  store ptr addrspace(271) %149, ptr addrspace(271) %151, align 4, !dbg !1965
  %152 = load ptr addrspace(271), ptr %2, align 4, !dbg !1966
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 16, !dbg !1967
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !1967
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 128, !dbg !1968
  %156 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1969
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 68, !dbg !1969
  store ptr addrspace(271) %155, ptr addrspace(271) %157, align 4, !dbg !1970
  %158 = load ptr addrspace(271), ptr %2, align 4, !dbg !1971
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 16, !dbg !1972
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !1972
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 192, !dbg !1973
  %162 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1974
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 72, !dbg !1974
  store ptr addrspace(271) %161, ptr addrspace(271) %163, align 4, !dbg !1975
    #dbg_value(i32 9, !1834, !DIExpression(), !1976)
    #dbg_value(ptr poison, !1839, !DIExpression(), !1976)
  %164 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1978
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 4, !dbg !1979
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !1979
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 36, !dbg !1980
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !1980
  %169 = and i32 %168, -4, !dbg !1981
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 %169, !dbg !1982
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !1983
  store ptr addrspace(271) %170, ptr %2, align 4, !dbg !1984, !DIAssignID !1985
    #dbg_assign(ptr addrspace(271) %170, !1798, !DIExpression(), !1985, ptr %2, !DIExpression(), !1814)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %171, ptr noundef %171) #13, !dbg !1986
  %172 = load ptr addrspace(271), ptr %2, align 4, !dbg !1987
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 16, !dbg !1988
  %174 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !1988
  %175 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1989
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 156, !dbg !1989
  store ptr addrspace(271) %174, ptr addrspace(271) %176, align 4, !dbg !1990
  %177 = load ptr addrspace(271), ptr %2, align 4, !dbg !1991
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !1992
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1992
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 256, !dbg !1993
  %181 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1994
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 160, !dbg !1994
  store ptr addrspace(271) %180, ptr addrspace(271) %182, align 4, !dbg !1995
    #dbg_value(i32 8, !1834, !DIExpression(), !1996)
    #dbg_value(ptr poison, !1839, !DIExpression(), !1996)
  %183 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !1998
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 4, !dbg !1999
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !1999
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 32, !dbg !2000
  %187 = load i32, ptr addrspace(271) %186, align 4, !dbg !2000
  %188 = and i32 %187, -4, !dbg !2001
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 %188, !dbg !2002
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !2003
  store ptr addrspace(271) %189, ptr %2, align 4, !dbg !2004, !DIAssignID !2005
    #dbg_assign(ptr addrspace(271) %189, !1798, !DIExpression(), !2005, ptr %2, !DIExpression(), !1814)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %190, ptr noundef %190) #13, !dbg !2006
  %191 = load ptr addrspace(271), ptr %2, align 4, !dbg !2007
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 16, !dbg !2008
  %193 = load ptr addrspace(271), ptr addrspace(271) %192, align 4, !dbg !2008
  %194 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2009
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 180, !dbg !2009
  store ptr addrspace(271) %193, ptr addrspace(271) %195, align 4, !dbg !2010
    #dbg_value(i32 4, !1834, !DIExpression(), !2011)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2011)
  %196 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2013
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 4, !dbg !2014
  %198 = load ptr addrspace(271), ptr addrspace(271) %197, align 4, !dbg !2014
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 16, !dbg !2015
  %200 = load i32, ptr addrspace(271) %199, align 4, !dbg !2015
  %201 = and i32 %200, -4, !dbg !2016
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 %201, !dbg !2017
  %203 = addrspacecast ptr addrspace(271) %202 to ptr, !dbg !2018
  store ptr addrspace(271) %202, ptr %2, align 4, !dbg !2019, !DIAssignID !2020
    #dbg_assign(ptr addrspace(271) %202, !1798, !DIExpression(), !2020, ptr %2, !DIExpression(), !1814)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %203, ptr noundef %203) #13, !dbg !2021
  %204 = load ptr addrspace(271), ptr %2, align 4, !dbg !2022
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 16, !dbg !2023
  %206 = load ptr addrspace(271), ptr addrspace(271) %205, align 4, !dbg !2023
  %207 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2024
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 96, !dbg !2024
  store ptr addrspace(271) %206, ptr addrspace(271) %208, align 4, !dbg !2025
  %209 = load ptr addrspace(271), ptr %2, align 4, !dbg !2026
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 16, !dbg !2027
  %211 = load ptr addrspace(271), ptr addrspace(271) %210, align 4, !dbg !2027
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 128, !dbg !2028
  %213 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2029
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 104, !dbg !2029
  store ptr addrspace(271) %212, ptr addrspace(271) %214, align 4, !dbg !2030
  %215 = load ptr addrspace(271), ptr %2, align 4, !dbg !2031
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 16, !dbg !2032
  %217 = load ptr addrspace(271), ptr addrspace(271) %216, align 4, !dbg !2032
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 256, !dbg !2033
  %219 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2034
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 100, !dbg !2034
  store ptr addrspace(271) %218, ptr addrspace(271) %220, align 4, !dbg !2035
    #dbg_value(i32 3, !1834, !DIExpression(), !2036)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2036)
  %221 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2038
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 4, !dbg !2039
  %223 = load ptr addrspace(271), ptr addrspace(271) %222, align 4, !dbg !2039
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 12, !dbg !2040
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !2040
  %226 = and i32 %225, -4, !dbg !2041
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 %226, !dbg !2042
  %228 = addrspacecast ptr addrspace(271) %227 to ptr, !dbg !2043
  store ptr addrspace(271) %227, ptr %2, align 4, !dbg !2044, !DIAssignID !2045
    #dbg_assign(ptr addrspace(271) %227, !1798, !DIExpression(), !2045, ptr %2, !DIExpression(), !1814)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %228, ptr noundef %228) #13, !dbg !2046
  %229 = load ptr addrspace(271), ptr %2, align 4, !dbg !2047
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 16, !dbg !2048
  %231 = load ptr addrspace(271), ptr addrspace(271) %230, align 4, !dbg !2048
  %232 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2049
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 108, !dbg !2049
  store ptr addrspace(271) %231, ptr addrspace(271) %233, align 4, !dbg !2050
  %234 = load ptr addrspace(271), ptr %2, align 4, !dbg !2051
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 16, !dbg !2052
  %236 = load ptr addrspace(271), ptr addrspace(271) %235, align 4, !dbg !2052
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 128, !dbg !2053
  %238 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2054
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 120, !dbg !2054
  store ptr addrspace(271) %237, ptr addrspace(271) %239, align 4, !dbg !2055
  %240 = load ptr addrspace(271), ptr %2, align 4, !dbg !2056
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 16, !dbg !2057
  %242 = load ptr addrspace(271), ptr addrspace(271) %241, align 4, !dbg !2057
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 256, !dbg !2058
  %244 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2059
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 112, !dbg !2059
  store ptr addrspace(271) %243, ptr addrspace(271) %245, align 4, !dbg !2060
  %246 = load ptr addrspace(271), ptr %2, align 4, !dbg !2061
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 16, !dbg !2062
  %248 = load ptr addrspace(271), ptr addrspace(271) %247, align 4, !dbg !2062
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 384, !dbg !2063
  %250 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2064
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 124, !dbg !2064
  store ptr addrspace(271) %249, ptr addrspace(271) %251, align 4, !dbg !2065
  %252 = load ptr addrspace(271), ptr %2, align 4, !dbg !2066
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 16, !dbg !2067
  %254 = load ptr addrspace(271), ptr addrspace(271) %253, align 4, !dbg !2067
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 512, !dbg !2068
  %256 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2069
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 116, !dbg !2069
  store ptr addrspace(271) %255, ptr addrspace(271) %257, align 4, !dbg !2070
  %258 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2071
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 136, !dbg !2071
  store ptr addrspace(271) null, ptr addrspace(271) %259, align 4, !dbg !2072
  %260 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2073
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 56, !dbg !2074
    #dbg_value(ptr addrspace(271) %261, !1800, !DIExpression(), !2075)
    #dbg_value(i32 1, !1834, !DIExpression(), !2076)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2076)
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 4, !dbg !2078
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !2078
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 4, !dbg !2079
  %265 = load i32, ptr addrspace(271) %264, align 4, !dbg !2079
  %266 = and i32 %265, -4, !dbg !2080
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 %266, !dbg !2081
  %268 = addrspacecast ptr addrspace(271) %267 to ptr, !dbg !2082
    #dbg_value(ptr %268, !1803, !DIExpression(), !2075)
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 8, !dbg !2083
    #dbg_value(ptr addrspace(271) %269, !1805, !DIExpression(), !2075)
  %270 = addrspacecast ptr addrspace(271) %269 to ptr, !dbg !2084
  %271 = addrspacecast ptr addrspace(271) %261 to ptr, !dbg !2085
  call void @Flash_Create(ptr noundef %270, ptr noundef %268, ptr noundef %271) #13, !dbg !2086
  %272 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2087
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 8, !dbg !2088
  %274 = addrspacecast ptr addrspace(271) %273 to ptr, !dbg !2089
  call void @Flash_Play(ptr noundef %274, i32 noundef 1) #13, !dbg !2090
    #dbg_value(i32 5, !1834, !DIExpression(), !2091)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2091)
  %275 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2093
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 4, !dbg !2094
  %277 = load ptr addrspace(271), ptr addrspace(271) %276, align 4, !dbg !2094
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 20, !dbg !2095
  %279 = load i32, ptr addrspace(271) %278, align 4, !dbg !2095
  %280 = and i32 %279, -4, !dbg !2096
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 %280, !dbg !2097
  %282 = addrspacecast ptr addrspace(271) %281 to ptr, !dbg !2098
  store ptr addrspace(271) %281, ptr %2, align 4, !dbg !2099, !DIAssignID !2100
    #dbg_assign(ptr addrspace(271) %281, !1798, !DIExpression(), !2100, ptr %2, !DIExpression(), !1814)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %282, ptr noundef %282) #13, !dbg !2101
  %283 = load ptr addrspace(271), ptr %2, align 4, !dbg !2102
    #dbg_value(ptr addrspace(271) %283, !1806, !DIExpression(), !2103)
    #dbg_value(i32 10, !1834, !DIExpression(), !2104)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2104)
  %284 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2106
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 4, !dbg !2107
  %286 = load ptr addrspace(271), ptr addrspace(271) %285, align 4, !dbg !2107
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 40, !dbg !2108
  %288 = load i32, ptr addrspace(271) %287, align 4, !dbg !2108
  %289 = and i32 %288, -4, !dbg !2109
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 %289, !dbg !2110
  %291 = addrspacecast ptr addrspace(271) %290 to ptr, !dbg !2111
    #dbg_value(ptr %291, !1808, !DIExpression(), !2103)
  %292 = addrspacecast ptr addrspace(271) %283 to ptr, !dbg !2112
  call void @IconWin_Init(ptr noundef %291, ptr noundef %292) #13, !dbg !2113
    #dbg_value(i32 14, !1834, !DIExpression(), !2114)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2114)
  %293 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2116
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 4, !dbg !2117
  %295 = load ptr addrspace(271), ptr addrspace(271) %294, align 4, !dbg !2117
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 56, !dbg !2118
  %297 = load i32, ptr addrspace(271) %296, align 4, !dbg !2118
  %298 = and i32 %297, -4, !dbg !2119
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 %298, !dbg !2120
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 1040, !dbg !2121
  store ptr addrspace(271) %299, ptr addrspace(271) %300, align 4, !dbg !2122
    #dbg_value(i32 15, !1834, !DIExpression(), !2123)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2123)
  %301 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2125
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 4, !dbg !2126
  %303 = load ptr addrspace(271), ptr addrspace(271) %302, align 4, !dbg !2126
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 60, !dbg !2127
  %305 = load i32, ptr addrspace(271) %304, align 4, !dbg !2127
  %306 = and i32 %305, -4, !dbg !2128
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 %306, !dbg !2129
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 1044, !dbg !2130
  store ptr addrspace(271) %307, ptr addrspace(271) %308, align 4, !dbg !2131
  %309 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2132
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 972, !dbg !2133
  %311 = ptrtoint ptr addrspace(271) %310 to i32, !dbg !2134
    #dbg_value(i32 %311, !1809, !DIExpression(), !2135)
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 1040, !dbg !2136
  %313 = load ptr addrspace(271), ptr addrspace(271) %312, align 4, !dbg !2137
    #dbg_value(ptr addrspace(271) %313, !1811, !DIExpression(), !2135)
    #dbg_value(i32 11, !1834, !DIExpression(), !2138)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2138)
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 4, !dbg !2140
  %315 = load ptr addrspace(271), ptr addrspace(271) %314, align 4, !dbg !2140
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 44, !dbg !2141
  %317 = load i32, ptr addrspace(271) %316, align 4, !dbg !2141
  %318 = and i32 %317, -4, !dbg !2142
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 %318, !dbg !2143
  %320 = addrspacecast ptr addrspace(271) %319 to ptr, !dbg !2144
    #dbg_value(ptr %320, !1812, !DIExpression(), !2135)
  %321 = addrspacecast ptr addrspace(271) %313 to ptr, !dbg !2145
  call void @MsgWin_Init(ptr noundef %320, ptr noundef %321, i32 noundef 0, i32 noundef %311) #13, !dbg !2146
    #dbg_value(i32 12, !1834, !DIExpression(), !2147)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2147)
  %322 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2149
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %322, i32 4, !dbg !2150
  %324 = load ptr addrspace(271), ptr addrspace(271) %323, align 4, !dbg !2150
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %324, i32 48, !dbg !2151
  %326 = load i32, ptr addrspace(271) %325, align 4, !dbg !2151
  %327 = and i32 %326, -4, !dbg !2152
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %324, i32 %327, !dbg !2153
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %322, i32 1048, !dbg !2154
  store ptr addrspace(271) %328, ptr addrspace(271) %329, align 4, !dbg !2155
    #dbg_value(i32 13, !1834, !DIExpression(), !2156)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2156)
  %330 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2158
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 4, !dbg !2159
  %332 = load ptr addrspace(271), ptr addrspace(271) %331, align 4, !dbg !2159
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %332, i32 52, !dbg !2160
  %334 = load i32, ptr addrspace(271) %333, align 4, !dbg !2160
  %335 = and i32 %334, -4, !dbg !2161
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %332, i32 %335, !dbg !2162
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 1052, !dbg !2163
  store ptr addrspace(271) %336, ptr addrspace(271) %337, align 4, !dbg !2164
    #dbg_value(i32 16, !1834, !DIExpression(), !2165)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2165)
  %338 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2167
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %338, i32 4, !dbg !2168
  %340 = load ptr addrspace(271), ptr addrspace(271) %339, align 4, !dbg !2168
  %341 = getelementptr inbounds nuw i8, ptr addrspace(271) %340, i32 64, !dbg !2169
  %342 = load i32, ptr addrspace(271) %341, align 4, !dbg !2169
  %343 = and i32 %342, -4, !dbg !2170
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %340, i32 %343, !dbg !2171
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %338, i32 1056, !dbg !2172
  store ptr addrspace(271) %344, ptr addrspace(271) %345, align 4, !dbg !2173
    #dbg_value(i32 0, !1799, !DIExpression(), !1814)
  br label %346, !dbg !2174

346:                                              ; preds = %1, %346
  %347 = phi i32 [ 0, %1 ], [ %367, %346 ]
    #dbg_value(i32 %347, !1799, !DIExpression(), !1814)
  %348 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2175
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %348, i32 272, !dbg !2178
  %350 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %349, i32 %347, !dbg !2175
  %351 = addrspacecast ptr addrspace(271) %350 to ptr, !dbg !2179
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %348, i32 1056, !dbg !2180
  %353 = load ptr addrspace(271), ptr addrspace(271) %352, align 4, !dbg !2180
  %354 = addrspacecast ptr addrspace(271) %353 to ptr, !dbg !2181
  call void @TextBox_Init(ptr noundef %351, ptr noundef %354, i32 noundef 2) #13, !dbg !2182
  %355 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2183
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 272, !dbg !2184
  %357 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %356, i32 %347, !dbg !2183
  %358 = addrspacecast ptr addrspace(271) %357 to ptr, !dbg !2185
  call void @TextBox_SetLineOffsets(ptr noundef %358, i32 noundef 9, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #13, !dbg !2186
  %359 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2187
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 272, !dbg !2188
  %361 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %360, i32 %347, !dbg !2187
  %362 = addrspacecast ptr addrspace(271) %361 to ptr, !dbg !2189
  call void @TextBox_SetMaxSize(ptr noundef %362, i32 noundef 256, i32 noundef 64) #13, !dbg !2190
  %363 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2191
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 272, !dbg !2192
  %365 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %364, i32 %347, !dbg !2191
  %366 = addrspacecast ptr addrspace(271) %365 to ptr, !dbg !2193
  call void @TextBox_SetUnkC(ptr noundef %366, i32 noundef 10, i32 noundef 4) #13, !dbg !2194
  %367 = add nuw nsw i32 %347, 1, !dbg !2195
    #dbg_value(i32 %367, !1799, !DIExpression(), !1814)
  %368 = icmp eq i32 %367, 5, !dbg !2196
  br i1 %368, label %369, label %346, !dbg !2197, !llvm.loop !2198

369:                                              ; preds = %346
    #dbg_value(i32 17, !1834, !DIExpression(), !2201)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2201)
  %370 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2203
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 4, !dbg !2204
  %372 = load ptr addrspace(271), ptr addrspace(271) %371, align 4, !dbg !2204
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %372, i32 68, !dbg !2205
  %374 = load i32, ptr addrspace(271) %373, align 4, !dbg !2205
  %375 = and i32 %374, -4, !dbg !2206
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %372, i32 %375, !dbg !2207
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 1076, !dbg !2208
  store ptr addrspace(271) %376, ptr addrspace(271) %377, align 4, !dbg !2209
    #dbg_value(i32 22, !1834, !DIExpression(), !2210)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2210)
  %378 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2212
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %378, i32 4, !dbg !2213
  %380 = load ptr addrspace(271), ptr addrspace(271) %379, align 4, !dbg !2213
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %380, i32 88, !dbg !2214
  %382 = load i32, ptr addrspace(271) %381, align 4, !dbg !2214
  %383 = and i32 %382, -4, !dbg !2215
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %380, i32 %383, !dbg !2216
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %378, i32 7100, !dbg !2217
  store ptr addrspace(271) %384, ptr addrspace(271) %385, align 4, !dbg !2218
    #dbg_value(i32 24, !1834, !DIExpression(), !2219)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2219)
  %386 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2221
  %387 = getelementptr inbounds nuw i8, ptr addrspace(271) %386, i32 4, !dbg !2222
  %388 = load ptr addrspace(271), ptr addrspace(271) %387, align 4, !dbg !2222
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %388, i32 96, !dbg !2223
  %390 = load i32, ptr addrspace(271) %389, align 4, !dbg !2223
  %391 = and i32 %390, -4, !dbg !2224
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %388, i32 %391, !dbg !2225
  %393 = addrspacecast ptr addrspace(271) %392 to ptr, !dbg !2226
  %394 = getelementptr inbounds nuw i8, ptr %393, i64 16, !dbg !2227
  %395 = addrspacecast ptr %394 to ptr addrspace(271), !dbg !2228
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %386, i32 7104, !dbg !2229
  store ptr addrspace(271) %395, ptr addrspace(271) %396, align 4, !dbg !2230
    #dbg_value(i32 24, !1834, !DIExpression(), !2231)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2231)
  %397 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2233
  %398 = getelementptr inbounds nuw i8, ptr addrspace(271) %397, i32 4, !dbg !2234
  %399 = load ptr addrspace(271), ptr addrspace(271) %398, align 4, !dbg !2234
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 96, !dbg !2235
  %401 = load i32, ptr addrspace(271) %400, align 4, !dbg !2235
  %402 = and i32 %401, -4, !dbg !2236
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 %402, !dbg !2237
  %404 = load i32, ptr addrspace(271) %403, align 4, !dbg !2238
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %397, i32 7108, !dbg !2239
  store i32 %404, ptr addrspace(271) %405, align 4, !dbg !2240
    #dbg_value(i32 26, !1834, !DIExpression(), !2241)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2241)
  %406 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2243
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %406, i32 4, !dbg !2244
  %408 = load ptr addrspace(271), ptr addrspace(271) %407, align 4, !dbg !2244
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 104, !dbg !2245
  %410 = load i32, ptr addrspace(271) %409, align 4, !dbg !2245
  %411 = and i32 %410, -4, !dbg !2246
  %412 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 %411, !dbg !2247
  %413 = addrspacecast ptr addrspace(271) %412 to ptr, !dbg !2248
  %414 = getelementptr inbounds nuw i8, ptr %413, i64 16, !dbg !2249
  %415 = addrspacecast ptr %414 to ptr addrspace(271), !dbg !2250
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %406, i32 7112, !dbg !2251
  store ptr addrspace(271) %415, ptr addrspace(271) %416, align 4, !dbg !2252
    #dbg_value(i32 26, !1834, !DIExpression(), !2253)
    #dbg_value(ptr poison, !1839, !DIExpression(), !2253)
  %417 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2255
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %417, i32 4, !dbg !2256
  %419 = load ptr addrspace(271), ptr addrspace(271) %418, align 4, !dbg !2256
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 104, !dbg !2257
  %421 = load i32, ptr addrspace(271) %420, align 4, !dbg !2257
  %422 = and i32 %421, -4, !dbg !2258
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 %422, !dbg !2259
  %424 = load i32, ptr addrspace(271) %423, align 4, !dbg !2260
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %417, i32 7116, !dbg !2261
  store i32 %424, ptr addrspace(271) %425, align 4, !dbg !2262
  %426 = call ptr @Heap_Alloc(i32 noundef 57344, i32 noundef 64, i32 noundef 0, i32 noundef 2) #13, !dbg !2263
  %427 = addrspacecast ptr %426 to ptr addrspace(271), !dbg !2264
  %428 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2265
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 1064, !dbg !2266
  store ptr addrspace(271) %427, ptr addrspace(271) %429, align 4, !dbg !2267
  %430 = call ptr @Heap_Alloc(i32 noundef 67584, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !2268
  %431 = addrspacecast ptr %430 to ptr addrspace(271), !dbg !2269
  %432 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2270
  %433 = getelementptr inbounds nuw i8, ptr addrspace(271) %432, i32 1068, !dbg !2271
  store ptr addrspace(271) %431, ptr addrspace(271) %433, align 4, !dbg !2272
  %434 = call ptr @Heap_Alloc(i32 noundef 67584, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !2273
  %435 = addrspacecast ptr %434 to ptr addrspace(271), !dbg !2274
  %436 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2275
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %436, i32 1072, !dbg !2276
  store ptr addrspace(271) %435, ptr addrspace(271) %437, align 4, !dbg !2277
    #dbg_value(i32 0, !1799, !DIExpression(), !1814)
    #dbg_value(i32 0, !1799, !DIExpression(), !1814)
  %438 = call i32 @Rand_Range(i32 noundef 32) #13, !dbg !2278
  %439 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2281
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 256, !dbg !2282
  store i32 %438, ptr addrspace(271) %440, align 4, !dbg !2283
    #dbg_value(i32 1, !1799, !DIExpression(), !1814)
  %441 = call i32 @Rand_Range(i32 noundef 32) #13, !dbg !2284
  %442 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2281
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %442, i32 260, !dbg !2281
  store i32 %441, ptr addrspace(271) %443, align 4, !dbg !2285
    #dbg_value(i32 2, !1799, !DIExpression(), !1814)
  %444 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2286
  %445 = getelementptr inbounds nuw i8, ptr addrspace(271) %444, i32 1132, !dbg !2287
  store i32 30, ptr addrspace(271) %445, align 4, !dbg !2288
  %446 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2289
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %446, i32 1084, !dbg !2290
  store i32 -1, ptr addrspace(271) %447, align 4, !dbg !2291
  %448 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2292
  %449 = getelementptr inbounds nuw i8, ptr addrspace(271) %448, i32 7100, !dbg !2293
  %450 = addrspacecast ptr addrspace(271) %449 to ptr, !dbg !2294
  %451 = getelementptr inbounds nuw i8, ptr addrspace(271) %448, i32 1148, !dbg !2295
  %452 = addrspacecast ptr addrspace(271) %451 to ptr, !dbg !2296
  call void @Train_BuildLists(ptr noundef %450, ptr noundef %452) #14, !dbg !2297
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2298
  ret void, !dbg !2299
}

; Function Attrs: noimplicitfloat
declare !dbg !2300 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2303 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2306 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2309 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2312 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2315 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2318 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2321 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2324 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2327 dso_local void @TextBox_SetLineOffsets(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2330 dso_local void @TextBox_SetMaxSize(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2333 dso_local void @TextBox_SetUnkC(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2334 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_Term() local_unnamed_addr #4 !dbg !2337 {
    #dbg_value(i32 0, !2339, !DIExpression(), !2340)
    #dbg_value(i32 poison, !2339, !DIExpression(), !2340)
  %1 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2341
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !2344
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !2345
  tail call void @Flash_Destroy(ptr noundef %3) #13, !dbg !2346
    #dbg_value(i32 poison, !2339, !DIExpression(), !2340)
  %4 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2347
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1064, !dbg !2349
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2349
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2350
  br i1 %7, label %13, label %8, !dbg !2351

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2352
  tail call void @Heap_Free(ptr noundef %9) #13, !dbg !2354
  %10 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2355
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1064, !dbg !2356
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !2357
  %12 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2358
  br label %13, !dbg !2360

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !2358
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1068, !dbg !2361
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !2361
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !2362
  br i1 %17, label %23, label %18, !dbg !2363

18:                                               ; preds = %13
  %19 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2364
  tail call void @Heap_Free(ptr noundef %19) #13, !dbg !2366
  %20 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2367
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1068, !dbg !2368
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !2369
  %22 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2370
  br label %23, !dbg !2372

23:                                               ; preds = %18, %13
  %24 = phi ptr addrspace(271) [ %22, %18 ], [ %14, %13 ], !dbg !2370
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1072, !dbg !2373
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !2373
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !2374
  br i1 %27, label %32, label %28, !dbg !2375

28:                                               ; preds = %23
  %29 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2376
  tail call void @Heap_Free(ptr noundef %29) #13, !dbg !2378
  %30 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2379
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1072, !dbg !2380
  store ptr addrspace(271) null, ptr addrspace(271) %31, align 4, !dbg !2381
  br label %32, !dbg !2382

32:                                               ; preds = %28, %23
  tail call void @MsgWin_Term() #13, !dbg !2383
  tail call void @IconWin_Term() #13, !dbg !2384
  %33 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2385
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !2387
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !2387
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !2388
  br i1 %36, label %42, label %37, !dbg !2389

37:                                               ; preds = %32
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2390
  tail call void @Heap_Free(ptr noundef %38) #13, !dbg !2392
  %39 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2393
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !2394
  store ptr addrspace(271) null, ptr addrspace(271) %40, align 4, !dbg !2395
  %41 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2396
  br label %42, !dbg !2398

42:                                               ; preds = %37, %32
  %43 = phi ptr addrspace(271) [ %41, %37 ], [ %33, %32 ], !dbg !2396
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !2399
  br i1 %44, label %47, label %45, !dbg !2400

45:                                               ; preds = %42
  %46 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !2401
  tail call void @Heap_Free(ptr noundef %46) #13, !dbg !2403
  store ptr addrspace(271) null, ptr @gTrain, align 4, !dbg !2404
  br label %47, !dbg !2405

47:                                               ; preds = %45, %42
  ret void, !dbg !2406
}

; Function Attrs: noimplicitfloat
declare !dbg !2407 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2410 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2413 dso_local void @MsgWin_Term() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2414 dso_local void @IconWin_Term() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_Update() local_unnamed_addr #4 !dbg !2415 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !2418
    #dbg_assign(i1 poison, !513, !DIExpression(), !2418, ptr %1, !DIExpression(), !2419)
  %2 = alloca [256 x i8], align 16, !DIAssignID !2424
    #dbg_value(i32 0, !2417, !DIExpression(), !2425)
    #dbg_value(i32 poison, !2417, !DIExpression(), !2425)
  %3 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2426
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !2429
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2430
  tail call void @Flash_Advance(ptr noundef %5) #13, !dbg !2431
    #dbg_value(i32 poison, !2417, !DIExpression(), !2425)
  %6 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2432
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1144, !dbg !2433
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2433
  %9 = and i32 %8, 32, !dbg !2434
  %10 = icmp eq i32 %9, 0, !dbg !2435
  br i1 %10, label %11, label %197, !dbg !2436

11:                                               ; preds = %0
  %12 = or disjoint i32 %8, 32, !dbg !2437
  store i32 %12, ptr addrspace(271) %7, align 4, !dbg !2438
    #dbg_value(i32 4, !552, !DIExpression(), !2439)
    #dbg_value(i32 1, !553, !DIExpression(), !2439)
    #dbg_assign(i1 poison, !522, !DIExpression(), !2424, ptr %2, !DIExpression(), !2419)
    #dbg_value(ptr @.str.1, !519, !DIExpression(), !2419)
    #dbg_value(i32 4, !520, !DIExpression(), !2419)
    #dbg_value(i32 1, !521, !DIExpression(), !2419)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !2440
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2441
  %13 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2442
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !2443
    #dbg_value(ptr addrspace(271) %14, !526, !DIExpression(), !2419)
  %15 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.1, i32 noundef 5) #13, !dbg !2444
  %16 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2445
  call void @Flash_FindLabel(ptr noundef %16, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #13, !dbg !2446
  call void @Flash_ClipGotoLabel(ptr noundef %16, ptr noundef nonnull %1, ptr noundef nonnull @.str.57) #13, !dbg !2447
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2448
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !2448
  %17 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2449
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2004, !dbg !2451
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2451
  %20 = and i32 %19, 4, !dbg !2452
  %21 = icmp eq i32 %20, 0, !dbg !2453
  br i1 %21, label %90, label %22, !dbg !2454

22:                                               ; preds = %11
  %23 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2455
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1092, !dbg !2457
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2455
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2012, !dbg !2458
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2459
    #dbg_value(ptr %25, !487, !DIExpression(), !2460)
    #dbg_value(ptr %27, !488, !DIExpression(), !2460)
    #dbg_value(i32 0, !489, !DIExpression(), !2460)
    #dbg_value(i64 0, !489, !DIExpression(), !2460)
  %28 = load i32, ptr %27, align 4, !dbg !2462
  store i32 %28, ptr %25, align 4, !dbg !2463
    #dbg_value(i64 1, !489, !DIExpression(), !2460)
  %29 = getelementptr inbounds nuw i8, ptr %27, i64 4, !dbg !2464
  %30 = load i32, ptr %29, align 4, !dbg !2465
  %31 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !2466
  store i32 %30, ptr %31, align 4, !dbg !2467
    #dbg_value(i64 2, !489, !DIExpression(), !2460)
  %32 = getelementptr inbounds nuw i8, ptr %27, i64 8, !dbg !2464
  %33 = load i32, ptr %32, align 4, !dbg !2468
  %34 = getelementptr inbounds nuw i8, ptr %25, i64 8, !dbg !2466
  store i32 %33, ptr %34, align 4, !dbg !2469
    #dbg_value(i64 3, !489, !DIExpression(), !2460)
  %35 = getelementptr inbounds nuw i8, ptr %27, i64 12, !dbg !2464
  %36 = load i32, ptr %35, align 4, !dbg !2470
  %37 = getelementptr inbounds nuw i8, ptr %25, i64 12, !dbg !2466
  store i32 %36, ptr %37, align 4, !dbg !2471
    #dbg_value(i64 4, !489, !DIExpression(), !2460)
  %38 = getelementptr inbounds nuw i8, ptr %27, i64 16, !dbg !2464
  %39 = load i32, ptr %38, align 4, !dbg !2472
  %40 = getelementptr inbounds nuw i8, ptr %25, i64 16, !dbg !2466
  store i32 %39, ptr %40, align 4, !dbg !2473
    #dbg_value(i64 5, !489, !DIExpression(), !2460)
  %41 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2474
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1116, !dbg !2476
    #dbg_value(ptr addrspace(271) %42, !1422, !DIExpression(), !2477)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1100, !dbg !2478
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1096, !dbg !2479
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2479
  %46 = getelementptr inbounds i32, ptr addrspace(271) %43, i32 %45, !dbg !2480
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !2481
  store i32 %47, ptr addrspace(271) %42, align 4, !dbg !2482
  %48 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2483
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 7088, !dbg !2484
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1096, !dbg !2485
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !2485
  %52 = getelementptr inbounds i32, ptr addrspace(271) %49, i32 %51, !dbg !2483
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !2483
  %54 = add nsw i32 %53, -3, !dbg !2486
    #dbg_value(i32 %54, !1423, !DIExpression(), !2477)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1100, !dbg !2487
  %56 = getelementptr inbounds i32, ptr addrspace(271) %55, i32 %51, !dbg !2488
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !2488
  %58 = icmp slt i32 %54, %57, !dbg !2489
  br i1 %58, label %59, label %71, !dbg !2490

59:                                               ; preds = %22
  store i32 %54, ptr addrspace(271) %42, align 4, !dbg !2491
  %60 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2492
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 7088, !dbg !2493
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1096, !dbg !2494
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !2494
  %64 = getelementptr inbounds i32, ptr addrspace(271) %61, i32 %63, !dbg !2492
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !2492
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1100, !dbg !2495
  %67 = getelementptr inbounds i32, ptr addrspace(271) %66, i32 %63, !dbg !2496
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !2496
  %69 = sub i32 %68, %65, !dbg !2497
  %70 = add i32 %69, 3, !dbg !2497
  br label %71, !dbg !2498

71:                                               ; preds = %22, %59
  %72 = phi i32 [ %70, %59 ], [ 0, %22 ], !dbg !2499
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1120, !dbg !2499
  store i32 %72, ptr addrspace(271) %73, align 4, !dbg !2499
  %74 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2500
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1044, !dbg !2500
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !2500
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !2500
  call void @MsgWin_SetText(ptr noundef %77) #13, !dbg !2501
  %78 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2502
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 8, !dbg !2503
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !2504
  call void @Flash_GotoLabel(ptr noundef %80, ptr noundef nonnull @.str.43, i32 noundef 1) #13, !dbg !2505
  %81 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2506
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 1112, !dbg !2507
  store i32 5, ptr addrspace(271) %82, align 4, !dbg !2508
  %83 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2509
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1120, !dbg !2510
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !2510
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1116, !dbg !2511
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !2511
  %88 = add nsw i32 %87, %85, !dbg !2512
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1128, !dbg !2513
  store i32 %88, ptr addrspace(271) %89, align 4, !dbg !2514
  call void @MsgWin_Open() #13, !dbg !2515
  br label %274, !dbg !2516

90:                                               ; preds = %11
  %91 = and i32 %19, 8, !dbg !2517
  %92 = icmp eq i32 %91, 0, !dbg !2519
  br i1 %92, label %187, label %93, !dbg !2520

93:                                               ; preds = %90
  %94 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2521
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1092, !dbg !2523
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !2521
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 2012, !dbg !2524
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !2525
    #dbg_value(ptr %96, !487, !DIExpression(), !2526)
    #dbg_value(ptr %98, !488, !DIExpression(), !2526)
    #dbg_value(i32 0, !489, !DIExpression(), !2526)
    #dbg_value(i64 0, !489, !DIExpression(), !2526)
  %99 = load i32, ptr %98, align 4, !dbg !2528
  store i32 %99, ptr %96, align 4, !dbg !2529
    #dbg_value(i64 1, !489, !DIExpression(), !2526)
  %100 = getelementptr inbounds nuw i8, ptr %98, i64 4, !dbg !2530
  %101 = load i32, ptr %100, align 4, !dbg !2531
  %102 = getelementptr inbounds nuw i8, ptr %96, i64 4, !dbg !2532
  store i32 %101, ptr %102, align 4, !dbg !2533
    #dbg_value(i64 2, !489, !DIExpression(), !2526)
  %103 = getelementptr inbounds nuw i8, ptr %98, i64 8, !dbg !2530
  %104 = load i32, ptr %103, align 4, !dbg !2534
  %105 = getelementptr inbounds nuw i8, ptr %96, i64 8, !dbg !2532
  store i32 %104, ptr %105, align 4, !dbg !2535
    #dbg_value(i64 3, !489, !DIExpression(), !2526)
  %106 = getelementptr inbounds nuw i8, ptr %98, i64 12, !dbg !2530
  %107 = load i32, ptr %106, align 4, !dbg !2536
  %108 = getelementptr inbounds nuw i8, ptr %96, i64 12, !dbg !2532
  store i32 %107, ptr %108, align 4, !dbg !2537
    #dbg_value(i64 4, !489, !DIExpression(), !2526)
  %109 = getelementptr inbounds nuw i8, ptr %98, i64 16, !dbg !2530
  %110 = load i32, ptr %109, align 4, !dbg !2538
  %111 = getelementptr inbounds nuw i8, ptr %96, i64 16, !dbg !2532
  store i32 %110, ptr %111, align 4, !dbg !2539
    #dbg_value(i64 5, !489, !DIExpression(), !2526)
  %112 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2540
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 1116, !dbg !2542
    #dbg_value(ptr addrspace(271) %113, !1422, !DIExpression(), !2543)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 1100, !dbg !2544
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 1096, !dbg !2545
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !2545
  %117 = getelementptr inbounds i32, ptr addrspace(271) %114, i32 %116, !dbg !2546
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !2547
  store i32 %118, ptr addrspace(271) %113, align 4, !dbg !2548
  %119 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2549
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 7088, !dbg !2550
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 1096, !dbg !2551
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !2551
  %123 = getelementptr inbounds i32, ptr addrspace(271) %120, i32 %122, !dbg !2549
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !2549
  %125 = add nsw i32 %124, -3, !dbg !2552
    #dbg_value(i32 %125, !1423, !DIExpression(), !2543)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 1100, !dbg !2553
  %127 = getelementptr inbounds i32, ptr addrspace(271) %126, i32 %122, !dbg !2554
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !2554
  %129 = icmp slt i32 %125, %128, !dbg !2555
  br i1 %129, label %130, label %142, !dbg !2556

130:                                              ; preds = %93
  store i32 %125, ptr addrspace(271) %113, align 4, !dbg !2557
  %131 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2558
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 7088, !dbg !2559
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 1096, !dbg !2560
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !2560
  %135 = getelementptr inbounds i32, ptr addrspace(271) %132, i32 %134, !dbg !2558
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !2558
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 1100, !dbg !2561
  %138 = getelementptr inbounds i32, ptr addrspace(271) %137, i32 %134, !dbg !2562
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !2562
  %140 = sub i32 %139, %136, !dbg !2563
  %141 = add i32 %140, 3, !dbg !2563
  br label %142, !dbg !2564

142:                                              ; preds = %93, %130
  %143 = phi i32 [ %141, %130 ], [ 0, %93 ], !dbg !2565
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 1120, !dbg !2565
  store i32 %143, ptr addrspace(271) %144, align 4, !dbg !2565
  %145 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2566
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 1044, !dbg !2566
  %147 = load ptr addrspace(271), ptr addrspace(271) %146, align 4, !dbg !2566
  %148 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !2566
  call void @MsgWin_SetText(ptr noundef %148) #13, !dbg !2567
  %149 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2568
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 8, !dbg !2569
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !2570
  call void @Flash_GotoLabel(ptr noundef %151, ptr noundef nonnull @.str.44, i32 noundef 1) #13, !dbg !2571
  %152 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2572
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 1112, !dbg !2573
  store i32 2, ptr addrspace(271) %153, align 4, !dbg !2574
  %154 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2575
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1116, !dbg !2577
    #dbg_value(ptr addrspace(271) %155, !1422, !DIExpression(), !2578)
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1100, !dbg !2579
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1096, !dbg !2580
  %158 = load i32, ptr addrspace(271) %157, align 4, !dbg !2580
  %159 = getelementptr inbounds i32, ptr addrspace(271) %156, i32 %158, !dbg !2581
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !2582
  store i32 %160, ptr addrspace(271) %155, align 4, !dbg !2583
  %161 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2584
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 7088, !dbg !2585
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 1096, !dbg !2586
  %164 = load i32, ptr addrspace(271) %163, align 4, !dbg !2586
  %165 = getelementptr inbounds i32, ptr addrspace(271) %162, i32 %164, !dbg !2584
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !2584
  %167 = add nsw i32 %166, -3, !dbg !2587
    #dbg_value(i32 %167, !1423, !DIExpression(), !2578)
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 1100, !dbg !2588
  %169 = getelementptr inbounds i32, ptr addrspace(271) %168, i32 %164, !dbg !2589
  %170 = load i32, ptr addrspace(271) %169, align 4, !dbg !2589
  %171 = icmp slt i32 %167, %170, !dbg !2590
  br i1 %171, label %172, label %184, !dbg !2591

172:                                              ; preds = %142
  store i32 %167, ptr addrspace(271) %155, align 4, !dbg !2592
  %173 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2593
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 7088, !dbg !2594
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 1096, !dbg !2595
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !2595
  %177 = getelementptr inbounds i32, ptr addrspace(271) %174, i32 %176, !dbg !2593
  %178 = load i32, ptr addrspace(271) %177, align 4, !dbg !2593
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 1100, !dbg !2596
  %180 = getelementptr inbounds i32, ptr addrspace(271) %179, i32 %176, !dbg !2597
  %181 = load i32, ptr addrspace(271) %180, align 4, !dbg !2597
  %182 = sub i32 %181, %178, !dbg !2598
  %183 = add i32 %182, 3, !dbg !2598
  br label %184, !dbg !2599

184:                                              ; preds = %142, %172
  %185 = phi i32 [ %183, %172 ], [ 0, %142 ], !dbg !2600
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1120, !dbg !2600
  store i32 %185, ptr addrspace(271) %186, align 4, !dbg !2600
  call void @Train_NextRow() #14, !dbg !2601
  call void @MsgWin_Open() #13, !dbg !2602
  br label %274, !dbg !2603

187:                                              ; preds = %90
  call void @MsgWin_Open() #13, !dbg !2604
  call void @IconWin_Open() #13, !dbg !2606
  %188 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2607
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 8, !dbg !2608
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !2609
  call void @Flash_GotoLabel(ptr noundef %190, ptr noundef nonnull @.str.45, i32 noundef 1) #13, !dbg !2610
  %191 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2611
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 1040, !dbg !2612
  %193 = load ptr addrspace(271), ptr addrspace(271) %192, align 4, !dbg !2611
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !2611
  call void @MsgWin_SetText(ptr noundef %194) #13, !dbg !2613
  %195 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2614
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 1112, !dbg !2615
  store i32 0, ptr addrspace(271) %196, align 4, !dbg !2616
  br label %274

197:                                              ; preds = %0
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !2617
  %199 = load i32, ptr addrspace(271) %198, align 4, !dbg !2617
  %200 = and i32 %199, 2, !dbg !2619
  %201 = icmp ne i32 %200, 0, !dbg !2620
  %202 = and i32 %8, 64
  %203 = icmp eq i32 %202, 0
  %204 = and i1 %203, %201, !dbg !2621
  br i1 %204, label %205, label %274, !dbg !2621

205:                                              ; preds = %197
  %206 = or disjoint i32 %8, 64, !dbg !2622
  store i32 %206, ptr addrspace(271) %7, align 4, !dbg !2626
  %207 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2627
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 2004, !dbg !2629
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !2629
  %210 = and i32 %209, 16, !dbg !2630
  %211 = icmp eq i32 %210, 0, !dbg !2631
  br i1 %211, label %227, label %212, !dbg !2632

212:                                              ; preds = %205
  %213 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2633
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 1092, !dbg !2635
  %215 = load i32, ptr addrspace(271) %214, align 4, !dbg !2633
  %216 = add nsw i32 %215, 2, !dbg !2636
    #dbg_value(i32 %216, !2637, !DIExpression(), !2640)
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 1112, !dbg !2642
  %218 = load i32, ptr addrspace(271) %217, align 4, !dbg !2642
  %219 = icmp eq i32 %218, 0, !dbg !2644
  %220 = select i1 %219, i32 1048, i32 1052
  %221 = select i1 %219, i32 34749, i32 33400
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 %220, !dbg !2645
  %223 = load ptr addrspace(271), ptr addrspace(271) %222, align 4, !dbg !2645
  %224 = addrspacecast ptr addrspace(271) %223 to ptr, !dbg !2645
  tail call void @Voice_PlayWithSubtitle(ptr noundef %224, i32 noundef %221, i32 noundef %216) #13, !dbg !2645
  %225 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2646
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 1084, !dbg !2647
  store i32 %216, ptr addrspace(271) %226, align 4, !dbg !2648
  tail call void @Train_CursorGoto(i32 noundef 1) #14, !dbg !2649
  br label %271, !dbg !2650

227:                                              ; preds = %205
  %228 = and i32 %209, 8, !dbg !2651
  %229 = icmp eq i32 %228, 0, !dbg !2653
  br i1 %229, label %253, label %230, !dbg !2654

230:                                              ; preds = %227
  %231 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2655
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 6728, !dbg !2657
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 1096, !dbg !2658
  %234 = load i32, ptr addrspace(271) %233, align 4, !dbg !2658
  %235 = getelementptr inbounds [15 x i32], ptr addrspace(271) %232, i32 %234, !dbg !2655
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 1120, !dbg !2659
  %237 = load i32, ptr addrspace(271) %236, align 4, !dbg !2659
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 1116, !dbg !2660
  %239 = load i32, ptr addrspace(271) %238, align 4, !dbg !2660
  %240 = getelementptr i32, ptr addrspace(271) %235, i32 %237, !dbg !2655
  %241 = getelementptr i32, ptr addrspace(271) %240, i32 %239, !dbg !2655
  %242 = load i32, ptr addrspace(271) %241, align 4, !dbg !2655
    #dbg_value(i32 %242, !2637, !DIExpression(), !2661)
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 1112, !dbg !2663
  %244 = load i32, ptr addrspace(271) %243, align 4, !dbg !2663
  %245 = icmp eq i32 %244, 0, !dbg !2664
  %246 = select i1 %245, i32 1048, i32 1052
  %247 = select i1 %245, i32 34749, i32 33400
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 %246, !dbg !2665
  %249 = load ptr addrspace(271), ptr addrspace(271) %248, align 4, !dbg !2665
  %250 = addrspacecast ptr addrspace(271) %249 to ptr, !dbg !2665
  tail call void @Voice_PlayWithSubtitle(ptr noundef %250, i32 noundef %247, i32 noundef %242) #13, !dbg !2665
  %251 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2666
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 1084, !dbg !2667
  store i32 %242, ptr addrspace(271) %252, align 4, !dbg !2668
  br label %271, !dbg !2669

253:                                              ; preds = %227
  %254 = and i32 %209, 4, !dbg !2670
  %255 = icmp eq i32 %254, 0, !dbg !2672
  %256 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2673
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 1112, !dbg !2675
  %258 = load i32, ptr addrspace(271) %257, align 4, !dbg !2675
  %259 = icmp eq i32 %258, 0, !dbg !2676
  %260 = select i1 %259, i32 1048, i32 1052
  %261 = select i1 %259, i32 34749, i32 33400
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 %260, !dbg !2677
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !2677
  %264 = addrspacecast ptr addrspace(271) %263 to ptr, !dbg !2677
  br i1 %255, label %268, label %265, !dbg !2678

265:                                              ; preds = %253
    #dbg_value(i32 57, !2637, !DIExpression(), !2679)
  tail call void @Voice_PlayWithSubtitle(ptr noundef %264, i32 noundef %261, i32 noundef 57) #13, !dbg !2682
  %266 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2683
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 1084, !dbg !2684
  store i32 57, ptr addrspace(271) %267, align 4, !dbg !2685
  br label %271, !dbg !2686

268:                                              ; preds = %253
    #dbg_value(i32 0, !2637, !DIExpression(), !2687)
  tail call void @Voice_PlayWithSubtitle(ptr noundef %264, i32 noundef %261, i32 noundef 0) #13, !dbg !2690
  %269 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2691
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 1084, !dbg !2692
  store i32 0, ptr addrspace(271) %270, align 4, !dbg !2693
  tail call void @Train_CursorGoto(i32 noundef 1) #14, !dbg !2694
  br label %271

271:                                              ; preds = %230, %268, %265, %212
  %272 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2695
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 2004, !dbg !2696
  store i32 0, ptr addrspace(271) %273, align 4, !dbg !2697
  br label %274, !dbg !2698

274:                                              ; preds = %197, %271, %71, %187, %184
  ret void, !dbg !2699
}

; Function Attrs: noimplicitfloat
declare !dbg !2700 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2701 dso_local void @MsgWin_SetText(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2702 dso_local void @MsgWin_Open() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2703 dso_local void @IconWin_Open() local_unnamed_addr #5

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc void @Train_Say(i32 noundef %0) unnamed_addr #9 !dbg !2638 {
    #dbg_value(i32 %0, !2637, !DIExpression(), !2704)
  %2 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2705
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1112, !dbg !2706
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !2706
  %5 = icmp eq i32 %4, 0, !dbg !2707
  %6 = select i1 %5, i32 1048, i32 1052
  %7 = select i1 %5, i32 34749, i32 33400
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 %6, !dbg !2708
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2708
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2708
  tail call void @Voice_PlayWithSubtitle(ptr noundef %10, i32 noundef %7, i32 noundef %0) #13, !dbg !2708
  %11 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2709
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1084, !dbg !2710
  store i32 %0, ptr addrspace(271) %12, align 4, !dbg !2711
  ret void, !dbg !2712
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_Draw() local_unnamed_addr #4 !dbg !2713 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !2717
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !2718
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !2719
    #dbg_assign(i1 poison, !1634, !DIExpression(), !2719, ptr %3, !DIExpression(), !2720)
  %4 = alloca %struct.MFlashUv, align 4, !DIAssignID !2722
  %5 = alloca %struct.MFlashRef, align 4, !DIAssignID !2723
    #dbg_assign(i1 poison, !2715, !DIExpression(), !2723, ptr %5, !DIExpression(), !2724)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2725
    #dbg_value(i32 0, !2716, !DIExpression(), !2724)
  %6 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2726
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !2727
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2728
  call void @Flash_FindLabel(ptr noundef %8, ptr noundef null, ptr noundef nonnull @.str.9, ptr noundef nonnull %5) #13, !dbg !2729
  %9 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2730
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !2731
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2732
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1140, !dbg !2733
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !2733
  call void @Flash_ClipSetAlpha(ptr noundef %11, ptr noundef nonnull %5, float noundef %13) #13, !dbg !2734
  call void @Train_DrawPlates() #14, !dbg !2735
  call void @Train_DrawArrows() #14, !dbg !2736
  call void @Train_DrawList() #14, !dbg !2737
  call void @Train_DrawClearIcon() #14, !dbg !2738
  %14 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2739
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1144, !dbg !2741
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2741
  %17 = and i32 %16, 8, !dbg !2742
  %18 = icmp eq i32 %17, 0, !dbg !2743
  br i1 %18, label %19, label %20, !dbg !2744

19:                                               ; preds = %0
  call void @Train_SetClip() #14, !dbg !2745
  br label %20, !dbg !2747

20:                                               ; preds = %19, %0
  call void @Train_DrawGuides() #14, !dbg !2748
    #dbg_assign(i1 poison, !1635, !DIExpression(), !2722, ptr %4, !DIExpression(), !2720)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !2749
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2750
  store i32 0, ptr %4, align 4, !dbg !2751, !DIAssignID !2752
    #dbg_assign(i32 0, !1635, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2752, ptr %4, !DIExpression(), !2720)
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2753
  store i32 0, ptr %21, align 4, !dbg !2754, !DIAssignID !2755
    #dbg_assign(i32 0, !1635, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2755, ptr %21, !DIExpression(), !2720)
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2756
  store i32 512, ptr %22, align 4, !dbg !2757, !DIAssignID !2758
    #dbg_assign(i32 512, !1635, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2758, ptr %22, !DIExpression(), !2720)
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2759
  store i32 128, ptr %23, align 4, !dbg !2760, !DIAssignID !2761
    #dbg_assign(i32 128, !1635, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2761, ptr %23, !DIExpression(), !2720)
  %24 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2762
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 8, !dbg !2763
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !2764
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull @.str.22, ptr noundef nonnull %3) #13, !dbg !2765
  %27 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2766
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !2767
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !2768
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1060, !dbg !2769
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !2770
  call void @FlashAnim_Scroll(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef %31, ptr noundef null, float noundef 0x3FA845C880000000, float noundef 0.000000e+00) #13, !dbg !2771
  %32 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2772
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 52, !dbg !2773
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !2773
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !2772
  call void @Sprite_DrawPicture(ptr noundef %35, i32 noundef 0, i32 noundef 0, i32 noundef 128) #13, !dbg !2774
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2775
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !2775
    #dbg_assign(i1 poison, !1591, !DIExpression(), !2718, ptr %2, !DIExpression(), !2776)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !2778
  %36 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2779
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 8, !dbg !2780
    #dbg_value(ptr addrspace(271) %37, !1592, !DIExpression(), !2776)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1096, !dbg !2781
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2781
  %40 = shl nsw i32 %39, 6, !dbg !2782
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2783
  store i32 %40, ptr %41, align 4, !dbg !2784, !DIAssignID !2785
    #dbg_assign(i32 %40, !1591, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2785, ptr %41, !DIExpression(), !2776)
  %42 = add nsw i32 %40, 64, !dbg !2786
  %43 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !2787
  store i32 %42, ptr %43, align 4, !dbg !2788, !DIAssignID !2789
    #dbg_assign(i32 %42, !1591, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2789, ptr %43, !DIExpression(), !2776)
  store i32 0, ptr %2, align 4, !dbg !2790, !DIAssignID !2791
    #dbg_assign(i32 0, !1591, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2791, ptr %2, !DIExpression(), !2776)
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !2792
  store i32 256, ptr %44, align 4, !dbg !2793, !DIAssignID !2794
    #dbg_assign(i32 256, !1591, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2794, ptr %44, !DIExpression(), !2776)
  %45 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !2795
    #dbg_assign(i1 poison, !724, !DIExpression(), !2717, ptr %1, !DIExpression(), !2796)
    #dbg_value(ptr %45, !730, !DIExpression(), !2796)
    #dbg_value(ptr null, !731, !DIExpression(), !2796)
    #dbg_value(ptr @.str.21, !732, !DIExpression(), !2796)
    #dbg_value(ptr %2, !733, !DIExpression(), !2796)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !2798
  call void @Flash_FindLabel(ptr noundef %45, ptr noundef null, ptr noundef nonnull @.str.21, ptr noundef nonnull %1) #13, !dbg !2799
  call void @Flash_ClipSetUv(ptr noundef %45, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !2800
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !2801
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !2802
    #dbg_value(i32 poison, !2716, !DIExpression(), !2724)
  %46 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2803
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 8, !dbg !2806
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !2807
  call void @Flash_Draw(ptr noundef %48) #13, !dbg !2808
    #dbg_value(i32 poison, !2716, !DIExpression(), !2724)
  %49 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2809
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 1112, !dbg !2811
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !2811
  %52 = icmp eq i32 %51, 1, !dbg !2812
  %53 = select i1 %52, i32 2, i32 0
  call void @IconWin_SetIcon(i32 noundef %53) #13, !dbg !2813
  call void @IconWin_Draw() #13, !dbg !2814
  %54 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2815
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1084, !dbg !2816
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2816
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %56) #13, !dbg !2817
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2818
  ret void, !dbg !2819
}

; Function Attrs: noimplicitfloat
declare !dbg !2820 dso_local void @Flash_ClipSetAlpha(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2823 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2824 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Train_CheckLeave() local_unnamed_addr #4 !dbg !2827 {
  %1 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2828
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1144, !dbg !2830
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2830
  %4 = and i32 %3, 8, !dbg !2831
  %5 = icmp eq i32 %4, 0, !dbg !2832
  br i1 %5, label %49, label %6, !dbg !2833

6:                                                ; preds = %0
  %7 = and i32 %3, 16, !dbg !2834
  %8 = icmp eq i32 %7, 0, !dbg !2837
  br i1 %8, label %9, label %34, !dbg !2838

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1084, !dbg !2839
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !2839
  %12 = icmp eq i32 %11, 6, !dbg !2842
  br i1 %12, label %13, label %29, !dbg !2843

13:                                               ; preds = %9
  %14 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !2844
  %15 = icmp ne i32 %14, 5, !dbg !2846
  %16 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2847
  %17 = and i32 %16, 1536
  %18 = icmp eq i32 %17, 0
  %19 = select i1 %15, i1 %18, i1 false, !dbg !2850
  br i1 %19, label %34, label %20, !dbg !2850

20:                                               ; preds = %13
  %21 = and i32 %16, 512, !dbg !2851
  %22 = icmp eq i32 %21, 0, !dbg !2852
  br i1 %22, label %23, label %26, !dbg !2853

23:                                               ; preds = %20
  %24 = and i32 %16, 1024, !dbg !2854
  %25 = icmp eq i32 %24, 0, !dbg !2856
  br i1 %25, label %29, label %26, !dbg !2857

26:                                               ; preds = %23, %20
  %27 = phi i32 [ 1, %20 ], [ 2, %23 ]
  %28 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef %27) #13, !dbg !2858
  br label %29, !dbg !2859

29:                                               ; preds = %23, %26, %9
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #13, !dbg !2860
  %30 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2860
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1144, !dbg !2860
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !2860
  %33 = or i32 %32, 16, !dbg !2860
  store i32 %33, ptr addrspace(271) %31, align 4, !dbg !2860
  br label %34, !dbg !2861

34:                                               ; preds = %29, %13, %6
  %35 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2861
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1144, !dbg !2863
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !2863
  %38 = and i32 %37, 16, !dbg !2864
  %39 = icmp eq i32 %38, 0, !dbg !2865
  br i1 %39, label %49, label %40, !dbg !2866

40:                                               ; preds = %34
  %41 = tail call i32 @ColorFade_IsFadingOut() #13, !dbg !2867
  %42 = icmp eq i32 %41, 0, !dbg !2870
  br i1 %42, label %49, label %43, !dbg !2871

43:                                               ; preds = %40
  tail call void @Voice_FadeOutStep(i32 noundef 0) #13, !dbg !2872
  %44 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2874
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1080, !dbg !2876
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !2876
  %47 = icmp eq i32 %46, 0, !dbg !2877
  br i1 %47, label %48, label %49, !dbg !2878

48:                                               ; preds = %43
  tail call void @Bgm_FadeOutStep() #13, !dbg !2879
  br label %49, !dbg !2881

49:                                               ; preds = %0, %48, %43, %34, %40
  %50 = phi i32 [ 1, %40 ], [ 0, %34 ], [ 0, %43 ], [ 0, %48 ], [ 0, %0 ], !dbg !2882
  ret i32 %50, !dbg !2883
}

; Function Attrs: noimplicitfloat
declare !dbg !2884 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2885 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2886 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2887 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_Input() local_unnamed_addr #4 !dbg !2888 {
  %1 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2897
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !2899
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2899
  %4 = and i32 %3, 2, !dbg !2900
  %5 = icmp eq i32 %4, 0, !dbg !2901
  br i1 %5, label %760, label %6, !dbg !2902

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1144, !dbg !2903
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2903
  %9 = and i32 %8, 8, !dbg !2905
  %10 = icmp eq i32 %9, 0, !dbg !2906
  br i1 %10, label %11, label %760, !dbg !2907

11:                                               ; preds = %6
  %12 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2908
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !2910
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2910
  %15 = and i32 %14, 256, !dbg !2911
  %16 = icmp eq i32 %15, 0, !dbg !2912
  br i1 %16, label %17, label %760, !dbg !2913

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1112, !dbg !2914
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2915
  switch i32 %19, label %680 [
    i32 0, label %20
    i32 1, label %120
    i32 2, label %173
    i32 3, label %255
    i32 4, label %358
    i32 5, label %559
  ], !dbg !2916

20:                                               ; preds = %17
  %21 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !2917
  %22 = icmp eq i32 %21, 5, !dbg !2919
  br i1 %22, label %23, label %28, !dbg !2920

23:                                               ; preds = %20
  %24 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2921
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1084, !dbg !2922
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2922
  %27 = icmp eq i32 %26, 0, !dbg !2923
  br i1 %27, label %40, label %28, !dbg !2924

28:                                               ; preds = %23, %20
  %29 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !2925
  %30 = icmp eq i32 %29, 5, !dbg !2927
  br i1 %30, label %31, label %42, !dbg !2928

31:                                               ; preds = %28
  %32 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2929
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1084, !dbg !2930
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2930
  %35 = icmp eq i32 %34, 1, !dbg !2931
  br i1 %35, label %36, label %42, !dbg !2932

36:                                               ; preds = %31
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1092, !dbg !2933
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !2935
  %39 = add nsw i32 %38, 2, !dbg !2936
  br label %40, !dbg !2937

40:                                               ; preds = %23, %36
  %41 = phi i32 [ %39, %36 ], [ 1, %23 ]
  tail call fastcc void @Train_Say(i32 noundef %41) #14, !dbg !2938
  br label %42, !dbg !2939

42:                                               ; preds = %40, %28, %31
  %43 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2939
  %44 = and i32 %43, 8, !dbg !2941
  %45 = icmp eq i32 %44, 0, !dbg !2942
  br i1 %45, label %47, label %46, !dbg !2943

46:                                               ; preds = %42
  tail call void @Train_MoveCursor(i32 noundef 0) #14, !dbg !2944
  br label %680, !dbg !2946

47:                                               ; preds = %42
  %48 = and i32 %43, 4, !dbg !2947
  %49 = icmp eq i32 %48, 0, !dbg !2949
  br i1 %49, label %51, label %50, !dbg !2950

50:                                               ; preds = %47
  tail call void @Train_MoveCursor(i32 noundef 1) #14, !dbg !2951
  br label %680, !dbg !2953

51:                                               ; preds = %47
  %52 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2954
  %53 = and i32 %52, 512, !dbg !2956
  %54 = icmp eq i32 %53, 0, !dbg !2957
  br i1 %54, label %106, label %55, !dbg !2958

55:                                               ; preds = %51
  %56 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2959
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1092, !dbg !2961
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1112, !dbg !2962
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !2962
  %60 = getelementptr inbounds i32, ptr addrspace(271) %57, i32 %59, !dbg !2959
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !2963
  switch i32 %61, label %104 [
    i32 0, label %62
    i32 1, label %94
  ], !dbg !2964

62:                                               ; preds = %55
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1080, !dbg !2965
  store i32 45, ptr addrspace(271) %63, align 4, !dbg !2967
  %64 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2968
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1144, !dbg !2969
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !2970
  %67 = or i32 %66, 8, !dbg !2971
  store i32 %67, ptr addrspace(271) %65, align 4, !dbg !2972
  %68 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2973
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 2012, !dbg !2974
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !2975
  %71 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2976
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 1092, !dbg !2977
  %73 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !2976
    #dbg_value(ptr %70, !487, !DIExpression(), !2978)
    #dbg_value(ptr %73, !488, !DIExpression(), !2978)
    #dbg_value(i64 0, !489, !DIExpression(), !2978)
  %74 = load i32, ptr %73, align 4, !dbg !2980
  store i32 %74, ptr %70, align 4, !dbg !2981
    #dbg_value(i64 1, !489, !DIExpression(), !2978)
  %75 = getelementptr inbounds nuw i8, ptr %73, i64 4, !dbg !2982
  %76 = load i32, ptr %75, align 4, !dbg !2983
  %77 = getelementptr inbounds nuw i8, ptr %70, i64 4, !dbg !2984
  store i32 %76, ptr %77, align 4, !dbg !2985
    #dbg_value(i64 2, !489, !DIExpression(), !2978)
  %78 = getelementptr inbounds nuw i8, ptr %73, i64 8, !dbg !2982
  %79 = load i32, ptr %78, align 4, !dbg !2986
  %80 = getelementptr inbounds nuw i8, ptr %70, i64 8, !dbg !2984
  store i32 %79, ptr %80, align 4, !dbg !2987
    #dbg_value(i64 3, !489, !DIExpression(), !2978)
  %81 = getelementptr inbounds nuw i8, ptr %73, i64 12, !dbg !2982
  %82 = load i32, ptr %81, align 4, !dbg !2988
  %83 = getelementptr inbounds nuw i8, ptr %70, i64 12, !dbg !2984
  store i32 %82, ptr %83, align 4, !dbg !2989
    #dbg_value(i64 4, !489, !DIExpression(), !2978)
  %84 = getelementptr inbounds nuw i8, ptr %73, i64 16, !dbg !2982
  %85 = load i32, ptr %84, align 4, !dbg !2990
  %86 = getelementptr inbounds nuw i8, ptr %70, i64 16, !dbg !2984
  store i32 %85, ptr %86, align 4, !dbg !2991
    #dbg_value(i64 5, !489, !DIExpression(), !2978)
  %87 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !2992
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 8, !dbg !2993
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !2994
  tail call void @Flash_GotoLabel(ptr noundef %89, ptr noundef nonnull @.str.46, i32 noundef 1) #13, !dbg !2995
  %90 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2996
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 2004, !dbg !2997
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !2998
  %93 = or i32 %92, 16, !dbg !2999
  store i32 %93, ptr addrspace(271) %91, align 4, !dbg !3000
  br label %104, !dbg !3001

94:                                               ; preds = %55
  tail call void @Train_CursorGoto(i32 noundef 0) #14, !dbg !3002
  %95 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3003
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 1112, !dbg !3004
  store i32 1, ptr addrspace(271) %96, align 4, !dbg !3005
  %97 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3006
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 8, !dbg !3007
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !3008
  tail call void @Flash_GotoLabel(ptr noundef %99, ptr noundef nonnull @.str.47, i32 noundef 1) #13, !dbg !3009
  tail call void @Train_CursorGoto(i32 noundef 1) #14, !dbg !3010
  tail call fastcc void @Train_Say(i32 noundef 0) #14, !dbg !3011
  %100 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3012
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 1044, !dbg !3012
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !3012
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !3012
  tail call void @MsgWin_SetText(ptr noundef %103) #13, !dbg !3013
  br label %104, !dbg !3014

104:                                              ; preds = %55, %94, %62
  %105 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #13, !dbg !3015
  br label %680, !dbg !3016

106:                                              ; preds = %51
  %107 = and i32 %52, 1024, !dbg !3017
  %108 = icmp eq i32 %107, 0, !dbg !3019
  br i1 %108, label %680, label %109, !dbg !3020

109:                                              ; preds = %106
  %110 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3021
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 8, !dbg !3023
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !3024
  tail call void @Flash_GotoLabel(ptr noundef %112, ptr noundef nonnull @.str.46, i32 noundef 1) #13, !dbg !3025
  %113 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3026
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1144, !dbg !3027
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !3028
  %116 = or i32 %115, 8, !dbg !3029
  store i32 %116, ptr addrspace(271) %114, align 4, !dbg !3030
  %117 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3031
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 1080, !dbg !3032
  store i32 0, ptr addrspace(271) %118, align 4, !dbg !3033
  %119 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #13, !dbg !3034
  tail call fastcc void @Train_Say(i32 noundef 6) #14, !dbg !3035
  br label %680, !dbg !3036

120:                                              ; preds = %17
  %121 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3037
  %122 = icmp eq i32 %121, 5, !dbg !3039
  br i1 %122, label %123, label %132, !dbg !3040

123:                                              ; preds = %120
  %124 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3041
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1084, !dbg !3042
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !3042
  %127 = icmp eq i32 %126, 0, !dbg !3043
  br i1 %127, label %128, label %132, !dbg !3044

128:                                              ; preds = %123
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1096, !dbg !3045
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !3045
  %131 = add nsw i32 %130, 1, !dbg !3047
  tail call fastcc void @Train_Say(i32 noundef %131) #14, !dbg !3048
  br label %132, !dbg !3049

132:                                              ; preds = %128, %123, %120
  %133 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !3050
  %134 = and i32 %133, 8, !dbg !3052
  %135 = icmp eq i32 %134, 0, !dbg !3053
  br i1 %135, label %137, label %136, !dbg !3054

136:                                              ; preds = %132
  tail call void @Train_MoveCursor(i32 noundef 0) #14, !dbg !3055
  br label %680, !dbg !3057

137:                                              ; preds = %132
  %138 = and i32 %133, 4, !dbg !3058
  %139 = icmp eq i32 %138, 0, !dbg !3060
  br i1 %139, label %141, label %140, !dbg !3061

140:                                              ; preds = %137
  tail call void @Train_MoveCursor(i32 noundef 1) #14, !dbg !3062
  br label %680, !dbg !3064

141:                                              ; preds = %137
  %142 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3065
  %143 = and i32 %142, 512, !dbg !3067
  %144 = icmp eq i32 %143, 0, !dbg !3068
  br i1 %144, label %155, label %145, !dbg !3069

145:                                              ; preds = %141
  tail call void @Train_CursorGoto(i32 noundef 0) #14, !dbg !3070
  tail call void @Train_RestoreScroll() #14, !dbg !3072
  %146 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3073
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 1112, !dbg !3074
  store i32 2, ptr addrspace(271) %147, align 4, !dbg !3075
  %148 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3076
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 8, !dbg !3077
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !3078
  tail call void @Flash_GotoLabel(ptr noundef %150, ptr noundef nonnull @.str.48, i32 noundef 1) #13, !dbg !3079
  tail call void @IconWin_Close() #13, !dbg !3080
  %151 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3081
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1120, !dbg !3082
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !3082
  tail call void @Train_Plate2Goto(i32 noundef %153, i32 noundef 1) #14, !dbg !3083
  tail call fastcc void @Train_Say(i32 noundef 9) #14, !dbg !3084
  %154 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #13, !dbg !3085
  br label %680, !dbg !3086

155:                                              ; preds = %141
  %156 = and i32 %142, 1024, !dbg !3087
  %157 = icmp eq i32 %156, 0, !dbg !3089
  br i1 %157, label %680, label %158, !dbg !3090

158:                                              ; preds = %155
  tail call void @Train_CursorGoto(i32 noundef 0) #14, !dbg !3091
  %159 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3093
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 1112, !dbg !3094
  store i32 0, ptr addrspace(271) %160, align 4, !dbg !3095
  %161 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3096
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 8, !dbg !3097
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !3098
  tail call void @Flash_GotoLabel(ptr noundef %163, ptr noundef nonnull @.str.49, i32 noundef 1) #13, !dbg !3099
  tail call void @Train_CursorGoto(i32 noundef 1) #14, !dbg !3100
  %164 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3101
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 1092, !dbg !3102
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !3101
  %167 = add nsw i32 %166, 2, !dbg !3103
  tail call fastcc void @Train_Say(i32 noundef %167) #14, !dbg !3104
  %168 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3105
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 1040, !dbg !3106
  %170 = load ptr addrspace(271), ptr addrspace(271) %169, align 4, !dbg !3105
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !3105
  tail call void @MsgWin_SetText(ptr noundef %171) #13, !dbg !3107
  %172 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #13, !dbg !3108
  br label %680, !dbg !3109

173:                                              ; preds = %17
  %174 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3110
  %175 = icmp eq i32 %174, 5, !dbg !3112
  br i1 %175, label %176, label %193, !dbg !3113

176:                                              ; preds = %173
  %177 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3114
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1084, !dbg !3115
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !3115
  %180 = icmp eq i32 %179, 9, !dbg !3116
  br i1 %180, label %181, label %193, !dbg !3117

181:                                              ; preds = %176
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 6728, !dbg !3118
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1096, !dbg !3120
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !3120
  %185 = getelementptr inbounds [15 x i32], ptr addrspace(271) %182, i32 %184, !dbg !3121
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1120, !dbg !3122
  %187 = load i32, ptr addrspace(271) %186, align 4, !dbg !3122
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1116, !dbg !3123
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !3123
  %190 = getelementptr i32, ptr addrspace(271) %185, i32 %187, !dbg !3121
  %191 = getelementptr i32, ptr addrspace(271) %190, i32 %189, !dbg !3121
  %192 = load i32, ptr addrspace(271) %191, align 4, !dbg !3121
  tail call fastcc void @Train_Say(i32 noundef %192) #14, !dbg !3124
  br label %193, !dbg !3125

193:                                              ; preds = %181, %176, %173
  %194 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !3126
  %195 = and i32 %194, 8, !dbg !3128
  %196 = icmp eq i32 %195, 0, !dbg !3129
  br i1 %196, label %198, label %197, !dbg !3130

197:                                              ; preds = %193
  tail call void @Train_MoveCursor(i32 noundef 0) #14, !dbg !3131
  br label %227, !dbg !3133

198:                                              ; preds = %193
  %199 = and i32 %194, 4, !dbg !3134
  %200 = icmp eq i32 %199, 0, !dbg !3136
  br i1 %200, label %202, label %201, !dbg !3137

201:                                              ; preds = %198
  tail call void @Train_MoveCursor(i32 noundef 1) #14, !dbg !3138
  br label %227, !dbg !3140

202:                                              ; preds = %198
  %203 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3141
  %204 = and i32 %203, 512, !dbg !3143
  %205 = icmp eq i32 %204, 0, !dbg !3144
  br i1 %205, label %227, label %206, !dbg !3145

206:                                              ; preds = %202
  %207 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3146
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 1120, !dbg !3148
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !3148
  tail call void @Train_Plate2Goto(i32 noundef %209, i32 noundef 0) #14, !dbg !3149
  %210 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3150
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 1112, !dbg !3151
  store i32 3, ptr addrspace(271) %211, align 4, !dbg !3152
  %212 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3153
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 8, !dbg !3154
  %214 = addrspacecast ptr addrspace(271) %213 to ptr, !dbg !3155
  tail call void @Flash_GotoLabel(ptr noundef %214, ptr noundef nonnull @.str.50, i32 noundef 1) #13, !dbg !3156
  %215 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #13, !dbg !3157
  %216 = tail call i32 @Rand_Range(i32 noundef 4) #13, !dbg !3158
  %217 = add i32 %216, 53, !dbg !3159
  tail call fastcc void @Train_Say(i32 noundef %217) #14, !dbg !3160
  %218 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3161
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 1036, !dbg !3161
  store i32 1, ptr addrspace(271) %219, align 4, !dbg !3162
  %220 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3163
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 1120, !dbg !3164
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !3164
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 1116, !dbg !3165
  %224 = load i32, ptr addrspace(271) %223, align 4, !dbg !3165
  %225 = add nsw i32 %224, %222, !dbg !3166
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 1128, !dbg !3167
  store i32 %225, ptr addrspace(271) %226, align 4, !dbg !3168
  br label %227, !dbg !3169

227:                                              ; preds = %201, %206, %202, %197
  %228 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3170
  %229 = and i32 %228, 1024, !dbg !3172
  %230 = icmp eq i32 %229, 0, !dbg !3173
  br i1 %230, label %680, label %231, !dbg !3174

231:                                              ; preds = %227
  %232 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3175
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 1120, !dbg !3177
  %234 = load i32, ptr addrspace(271) %233, align 4, !dbg !3177
  tail call void @Train_Plate2Goto(i32 noundef %234, i32 noundef 0) #14, !dbg !3178
  %235 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3179
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 1112, !dbg !3180
  store i32 1, ptr addrspace(271) %236, align 4, !dbg !3181
  %237 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3182
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 8, !dbg !3183
  %239 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !3184
  tail call void @Flash_GotoLabel(ptr noundef %239, ptr noundef nonnull @.str.51, i32 noundef 1) #13, !dbg !3185
  tail call void @Train_CursorGoto(i32 noundef 1) #14, !dbg !3186
  %240 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3187
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 1120, !dbg !3189
  %242 = load i32, ptr addrspace(271) %241, align 4, !dbg !3189
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 1116, !dbg !3190
  %244 = load i32, ptr addrspace(271) %243, align 4, !dbg !3190
  %245 = add nsw i32 %244, %242, !dbg !3191
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 1100, !dbg !3192
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 1096, !dbg !3193
  %248 = load i32, ptr addrspace(271) %247, align 4, !dbg !3193
  %249 = getelementptr inbounds i32, ptr addrspace(271) %246, i32 %248, !dbg !3194
  store i32 %245, ptr addrspace(271) %249, align 4, !dbg !3195
  tail call void @IconWin_Open() #13, !dbg !3196
  %250 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #13, !dbg !3197
  %251 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3198
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 1096, !dbg !3198
  %253 = load i32, ptr addrspace(271) %252, align 4, !dbg !3198
  %254 = add nsw i32 %253, 1, !dbg !3199
  tail call fastcc void @Train_Say(i32 noundef %254) #14, !dbg !3200
  br label %680, !dbg !3201

255:                                              ; preds = %17
  %256 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3202
  %257 = and i32 %256, 512, !dbg !3204
  %258 = icmp eq i32 %257, 0, !dbg !3205
  br i1 %258, label %259, label %264, !dbg !3206

259:                                              ; preds = %255
  %260 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3207
  %261 = icmp eq i32 %260, 5, !dbg !3208
  br i1 %261, label %262, label %269, !dbg !3209

262:                                              ; preds = %259
  %263 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3210
  br label %264, !dbg !3209

264:                                              ; preds = %262, %255
  %265 = phi ptr addrspace(271) [ %263, %262 ], [ %1, %255 ], !dbg !3210
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 1084, !dbg !3211
  %267 = load i32, ptr addrspace(271) %266, align 4, !dbg !3211
  %268 = icmp eq i32 %267, 53, !dbg !3212
  br i1 %268, label %305, label %269, !dbg !3213

269:                                              ; preds = %264, %259
  %270 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3214
  %271 = and i32 %270, 512, !dbg !3215
  %272 = icmp eq i32 %271, 0, !dbg !3216
  br i1 %272, label %273, label %276, !dbg !3217

273:                                              ; preds = %269
  %274 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3218
  %275 = icmp eq i32 %274, 5, !dbg !3219
  br i1 %275, label %276, label %281, !dbg !3220

276:                                              ; preds = %273, %269
  %277 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3221
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 1084, !dbg !3222
  %279 = load i32, ptr addrspace(271) %278, align 4, !dbg !3222
  %280 = icmp eq i32 %279, 54, !dbg !3223
  br i1 %280, label %305, label %281, !dbg !3224

281:                                              ; preds = %276, %273
  %282 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3225
  %283 = and i32 %282, 512, !dbg !3226
  %284 = icmp eq i32 %283, 0, !dbg !3227
  br i1 %284, label %285, label %288, !dbg !3228

285:                                              ; preds = %281
  %286 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3229
  %287 = icmp eq i32 %286, 5, !dbg !3230
  br i1 %287, label %288, label %293, !dbg !3231

288:                                              ; preds = %285, %281
  %289 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3232
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 1084, !dbg !3233
  %291 = load i32, ptr addrspace(271) %290, align 4, !dbg !3233
  %292 = icmp eq i32 %291, 55, !dbg !3234
  br i1 %292, label %305, label %293, !dbg !3235

293:                                              ; preds = %288, %285
  %294 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3236
  %295 = and i32 %294, 512, !dbg !3237
  %296 = icmp eq i32 %295, 0, !dbg !3238
  br i1 %296, label %297, label %300, !dbg !3239

297:                                              ; preds = %293
  %298 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3240
  %299 = icmp eq i32 %298, 5, !dbg !3241
  br i1 %299, label %300, label %680, !dbg !3242

300:                                              ; preds = %297, %293
  %301 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3243
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 1084, !dbg !3244
  %303 = load i32, ptr addrspace(271) %302, align 4, !dbg !3244
  %304 = icmp eq i32 %303, 56, !dbg !3245
  br i1 %304, label %305, label %680, !dbg !3246

305:                                              ; preds = %300, %288, %276, %264
  %306 = phi ptr addrspace(271) [ %301, %300 ], [ %289, %288 ], [ %277, %276 ], [ %265, %264 ]
  %307 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3247
  %308 = and i32 %307, 512, !dbg !3250
  %309 = icmp eq i32 %308, 0, !dbg !3251
  br i1 %309, label %313, label %310, !dbg !3252

310:                                              ; preds = %305
  %311 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #13, !dbg !3253
  %312 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3255
  br label %313, !dbg !3256

313:                                              ; preds = %310, %305
  %314 = phi ptr addrspace(271) [ %312, %310 ], [ %306, %305 ], !dbg !3255
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %314, i32 1112, !dbg !3257
  store i32 4, ptr addrspace(271) %315, align 4, !dbg !3258
  %316 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3259
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 8, !dbg !3260
  %318 = addrspacecast ptr addrspace(271) %317 to ptr, !dbg !3261
  tail call void @Flash_GotoLabel(ptr noundef %318, ptr noundef nonnull @.str.52, i32 noundef 1) #13, !dbg !3262
  %319 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3263
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %319, i32 1088, !dbg !3264
  store i32 0, ptr addrspace(271) %320, align 4, !dbg !3265
  tail call void @MsgWin_SetBoxParam(i32 noundef 0, i32 noundef 5) #13, !dbg !3266
  tail call void @FontIcon_SetPadType(i32 noundef 0) #13, !dbg !3267
  %321 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3268
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 1076, !dbg !3269
  %323 = load ptr addrspace(271), ptr addrspace(271) %322, align 4, !dbg !3269
  %324 = addrspacecast ptr addrspace(271) %323 to ptr, !dbg !3268
  tail call void @MsgWin_SetText(ptr noundef %324) #13, !dbg !3270
  %325 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3271
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 1148, !dbg !3272
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 1096, !dbg !3273
  %328 = load i32, ptr addrspace(271) %327, align 4, !dbg !3273
  %329 = getelementptr inbounds [15 x [30 x i32]], ptr addrspace(271) %326, i32 %328, !dbg !3271
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 1120, !dbg !3274
  %331 = load i32, ptr addrspace(271) %330, align 4, !dbg !3274
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 1116, !dbg !3275
  %333 = load i32, ptr addrspace(271) %332, align 4, !dbg !3275
  %334 = getelementptr [30 x i32], ptr addrspace(271) %329, i32 %331, !dbg !3271
  %335 = getelementptr [30 x i32], ptr addrspace(271) %334, i32 %333, !dbg !3271
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 1088, !dbg !3276
  %337 = load i32, ptr addrspace(271) %336, align 4, !dbg !3276
  %338 = getelementptr inbounds i32, ptr addrspace(271) %335, i32 %337, !dbg !3271
  %339 = load i32, ptr addrspace(271) %338, align 4, !dbg !3277
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %325, i32 1084, !dbg !3278
  store i32 %339, ptr addrspace(271) %340, align 4, !dbg !3279
  %341 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3280
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 6908, !dbg !3281
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 1096, !dbg !3282
  %344 = load i32, ptr addrspace(271) %343, align 4, !dbg !3282
  %345 = getelementptr inbounds [15 x i32], ptr addrspace(271) %342, i32 %344, !dbg !3280
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 1120, !dbg !3283
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !3283
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 1116, !dbg !3284
  %349 = load i32, ptr addrspace(271) %348, align 4, !dbg !3284
  %350 = getelementptr i32, ptr addrspace(271) %345, i32 %347, !dbg !3280
  %351 = getelementptr i32, ptr addrspace(271) %350, i32 %349, !dbg !3280
  %352 = load i32, ptr addrspace(271) %351, align 4, !dbg !3285
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 7128, !dbg !3286
  store i32 %352, ptr addrspace(271) %353, align 4, !dbg !3287
  tail call void @FontIcon_ResetAnim() #13, !dbg !3288
  %354 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3289
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %354, i32 1144, !dbg !3290
  %356 = load i32, ptr addrspace(271) %355, align 4, !dbg !3291
  %357 = or i32 %356, 1, !dbg !3292
  store i32 %357, ptr addrspace(271) %355, align 4, !dbg !3293
  br label %680, !dbg !3294

358:                                              ; preds = %17
  %359 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3295
  %360 = and i32 %359, 512, !dbg !3296
  %361 = icmp eq i32 %360, 0, !dbg !3297
  br i1 %361, label %529, label %362, !dbg !3298

362:                                              ; preds = %358
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1088, !dbg !3299
  %364 = load i32, ptr addrspace(271) %363, align 4, !dbg !3300
  %365 = add nsw i32 %364, 1, !dbg !3301
  store i32 %365, ptr addrspace(271) %363, align 4, !dbg !3302
  %366 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3303
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %366, i32 1036, !dbg !3303
  store i32 0, ptr addrspace(271) %367, align 4, !dbg !3304
  %368 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3305
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 1088, !dbg !3306
  %370 = load i32, ptr addrspace(271) %369, align 4, !dbg !3306
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 7128, !dbg !3307
  %372 = load i32, ptr addrspace(271) %371, align 4, !dbg !3307
  %373 = icmp slt i32 %370, %372, !dbg !3308
  br i1 %373, label %374, label %414, !dbg !3309

374:                                              ; preds = %362
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 1148, !dbg !3310
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 1096, !dbg !3312
  %377 = load i32, ptr addrspace(271) %376, align 4, !dbg !3312
  %378 = getelementptr inbounds [15 x [30 x i32]], ptr addrspace(271) %375, i32 %377, !dbg !3313
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 1120, !dbg !3314
  %380 = load i32, ptr addrspace(271) %379, align 4, !dbg !3314
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 1116, !dbg !3315
  %382 = load i32, ptr addrspace(271) %381, align 4, !dbg !3315
  %383 = getelementptr [30 x i32], ptr addrspace(271) %378, i32 %380, !dbg !3313
  %384 = getelementptr [30 x i32], ptr addrspace(271) %383, i32 %382, !dbg !3313
  %385 = getelementptr inbounds i32, ptr addrspace(271) %384, i32 %370, !dbg !3313
  %386 = load i32, ptr addrspace(271) %385, align 4, !dbg !3316
  %387 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 1084, !dbg !3317
  store i32 %386, ptr addrspace(271) %387, align 4, !dbg !3318
    #dbg_value(i32 0, !3319, !DIExpression(), !3322)
  %388 = load ptr addrspace(271), ptr @gTrain, align 4
  %389 = getelementptr inbounds nuw i8, ptr addrspace(271) %388, i32 7116
  %390 = load i32, ptr addrspace(271) %389, align 4
  %391 = icmp eq i32 %390, 0, !dbg !3325
  br i1 %391, label %405, label %392, !dbg !3327

392:                                              ; preds = %374
  %393 = getelementptr inbounds nuw i8, ptr addrspace(271) %388, i32 1084
  %394 = load i32, ptr addrspace(271) %393, align 4
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %388, i32 7112
  %396 = load ptr addrspace(271), ptr addrspace(271) %395, align 4
  br label %400, !dbg !3327

397:                                              ; preds = %400
  %398 = add nuw i32 %401, 1, !dbg !3328
    #dbg_value(i32 %398, !3319, !DIExpression(), !3322)
  %399 = icmp eq i32 %398, %390, !dbg !3329
  br i1 %399, label %405, label %400, !dbg !3330, !llvm.loop !3331

400:                                              ; preds = %397, %392
  %401 = phi i32 [ 0, %392 ], [ %398, %397 ]
    #dbg_value(i32 %401, !3319, !DIExpression(), !3322)
  %402 = getelementptr inbounds nuw i32, ptr addrspace(271) %396, i32 %401, !dbg !3334
  %403 = load i32, ptr addrspace(271) %402, align 4, !dbg !3334
  %404 = icmp eq i32 %394, %403, !dbg !3337
    #dbg_value(i32 %401, !3319, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3322)
  br i1 %404, label %412, label %397, !dbg !3338

405:                                              ; preds = %397, %374
  %406 = getelementptr inbounds nuw i8, ptr addrspace(271) %388, i32 1144, !dbg !3339
  %407 = load i32, ptr addrspace(271) %406, align 4, !dbg !3341
  %408 = or i32 %407, 1, !dbg !3342
  store i32 %408, ptr addrspace(271) %406, align 4, !dbg !3343
  %409 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3344
  %410 = getelementptr inbounds nuw i8, ptr addrspace(271) %409, i32 8, !dbg !3345
  %411 = addrspacecast ptr addrspace(271) %410 to ptr, !dbg !3346
  tail call void @Flash_GotoLabel(ptr noundef %411, ptr noundef nonnull @.str.53, i32 noundef 1) #13, !dbg !3347
  br label %412, !dbg !3348

412:                                              ; preds = %400, %405
  tail call void @FontIcon_ResetAnim() #13, !dbg !3349
  %413 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 41) #13, !dbg !3350
  br label %680, !dbg !3351

414:                                              ; preds = %362
  %415 = tail call fastcc ptr @Train_FindLesson() #14, !dbg !3352
  %416 = getelementptr inbounds nuw i8, ptr %415, i64 3, !dbg !3353
  %417 = load i8, ptr %416, align 1, !dbg !3354
    #dbg_value(i8 %417, !2891, !DIExpression(), !3355)
  %418 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #13, !dbg !3356
  %419 = and i8 %417, 3, !dbg !3357
  %420 = icmp eq i8 %419, 0, !dbg !3357
  %421 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3359
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %421, i32 1084, !dbg !3359
  br i1 %420, label %488, label %423, !dbg !3357

423:                                              ; preds = %414
  %424 = load i32, ptr addrspace(271) %422, align 4, !dbg !3360
  %425 = icmp eq i32 %424, 40, !dbg !3361
  br i1 %425, label %426, label %483, !dbg !3362

426:                                              ; preds = %423
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %421, i32 1080, !dbg !3363
  store i32 1, ptr addrspace(271) %427, align 4, !dbg !3365
  %428 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3366
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 1120, !dbg !3368
  %430 = load i32, ptr addrspace(271) %429, align 4, !dbg !3368
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 1116, !dbg !3369
  %432 = load i32, ptr addrspace(271) %431, align 4, !dbg !3369
  %433 = add nsw i32 %432, %430, !dbg !3370
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 1100, !dbg !3371
  %435 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 1096, !dbg !3372
  %436 = load i32, ptr addrspace(271) %435, align 4, !dbg !3372
  %437 = getelementptr inbounds i32, ptr addrspace(271) %434, i32 %436, !dbg !3373
  store i32 %433, ptr addrspace(271) %437, align 4, !dbg !3374
  %438 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !3375
  %439 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 2012, !dbg !3376
  %440 = addrspacecast ptr addrspace(271) %439 to ptr, !dbg !3377
  %441 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3378
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 1092, !dbg !3379
  %443 = addrspacecast ptr addrspace(271) %442 to ptr, !dbg !3378
    #dbg_value(ptr %440, !487, !DIExpression(), !3380)
    #dbg_value(ptr %443, !488, !DIExpression(), !3380)
    #dbg_value(i64 0, !489, !DIExpression(), !3380)
  %444 = load i32, ptr %443, align 4, !dbg !3382
  store i32 %444, ptr %440, align 4, !dbg !3383
    #dbg_value(i64 1, !489, !DIExpression(), !3380)
  %445 = getelementptr inbounds nuw i8, ptr %443, i64 4, !dbg !3384
  %446 = load i32, ptr %445, align 4, !dbg !3385
  %447 = getelementptr inbounds nuw i8, ptr %440, i64 4, !dbg !3386
  store i32 %446, ptr %447, align 4, !dbg !3387
    #dbg_value(i64 2, !489, !DIExpression(), !3380)
  %448 = getelementptr inbounds nuw i8, ptr %443, i64 8, !dbg !3384
  %449 = load i32, ptr %448, align 4, !dbg !3388
  %450 = getelementptr inbounds nuw i8, ptr %440, i64 8, !dbg !3386
  store i32 %449, ptr %450, align 4, !dbg !3389
    #dbg_value(i64 3, !489, !DIExpression(), !3380)
  %451 = getelementptr inbounds nuw i8, ptr %443, i64 12, !dbg !3384
  %452 = load i32, ptr %451, align 4, !dbg !3390
  %453 = getelementptr inbounds nuw i8, ptr %440, i64 12, !dbg !3386
  store i32 %452, ptr %453, align 4, !dbg !3391
    #dbg_value(i64 4, !489, !DIExpression(), !3380)
  %454 = getelementptr inbounds nuw i8, ptr %443, i64 16, !dbg !3384
  %455 = load i32, ptr %454, align 4, !dbg !3392
  %456 = getelementptr inbounds nuw i8, ptr %440, i64 16, !dbg !3386
  store i32 %455, ptr %456, align 4, !dbg !3393
    #dbg_value(i64 5, !489, !DIExpression(), !3380)
  %457 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3394
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 1144, !dbg !3395
  %459 = load i32, ptr addrspace(271) %458, align 4, !dbg !3396
  %460 = or i32 %459, 8, !dbg !3397
  store i32 %460, ptr addrspace(271) %458, align 4, !dbg !3398
  %461 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3399
  %462 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 1096, !dbg !3399
  %463 = load i32, ptr addrspace(271) %462, align 4, !dbg !3399
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 1120, !dbg !3401
  %465 = load i32, ptr addrspace(271) %464, align 4, !dbg !3401
  %466 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 1116, !dbg !3402
  %467 = load i32, ptr addrspace(271) %466, align 4, !dbg !3402
  %468 = add nsw i32 %467, %465, !dbg !3403
    #dbg_value(i32 %463, !387, !DIExpression(), !3404)
    #dbg_value(i32 %468, !388, !DIExpression(), !3404)
  %469 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3406
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 3596, !dbg !3407
  %471 = getelementptr inbounds i32, ptr addrspace(271) %470, i32 %463, !dbg !3408
  %472 = load i32, ptr addrspace(271) %471, align 4, !dbg !3408
  %473 = shl nuw i32 1, %468, !dbg !3409
  %474 = and i32 %472, %473, !dbg !3410
  %475 = icmp eq i32 %474, 0, !dbg !3411
  %476 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !3412
  %477 = getelementptr inbounds nuw i8, ptr addrspace(271) %476, i32 2004, !dbg !3412
  %478 = load i32, ptr addrspace(271) %477, align 4, !dbg !3412
  br i1 %475, label %481, label %479, !dbg !3413

479:                                              ; preds = %426
  %480 = or i32 %478, 8, !dbg !3414
  store i32 %480, ptr addrspace(271) %477, align 4, !dbg !3416
  br label %680, !dbg !3417

481:                                              ; preds = %426
  %482 = or i32 %478, 4, !dbg !3418
  store i32 %482, ptr addrspace(271) %477, align 4, !dbg !3420
  br label %680

483:                                              ; preds = %423
  store i32 40, ptr addrspace(271) %422, align 4, !dbg !3421
  %484 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3424
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %484, i32 1056, !dbg !3425
  %486 = load ptr addrspace(271), ptr addrspace(271) %485, align 4, !dbg !3425
  %487 = addrspacecast ptr addrspace(271) %486 to ptr, !dbg !3424
  tail call void @MsgWin_SetText(ptr noundef %487) #13, !dbg !3426
  br label %680, !dbg !3427

488:                                              ; preds = %414
  store i32 -1, ptr addrspace(271) %422, align 4, !dbg !3428
  tail call void @MsgWin_SetBoxParam(i32 noundef 0, i32 noundef 0) #13, !dbg !3430
  %489 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3431
  %490 = getelementptr inbounds nuw i8, ptr addrspace(271) %489, i32 1044, !dbg !3431
  %491 = load ptr addrspace(271), ptr addrspace(271) %490, align 4, !dbg !3431
  %492 = addrspacecast ptr addrspace(271) %491 to ptr, !dbg !3431
  tail call void @MsgWin_SetText(ptr noundef %492) #13, !dbg !3432
  %493 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3433
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %493, i32 1096, !dbg !3433
  %495 = load i32, ptr addrspace(271) %494, align 4, !dbg !3433
  %496 = getelementptr inbounds nuw i8, ptr addrspace(271) %493, i32 1120, !dbg !3435
  %497 = load i32, ptr addrspace(271) %496, align 4, !dbg !3435
  %498 = getelementptr inbounds nuw i8, ptr addrspace(271) %493, i32 1116, !dbg !3436
  %499 = load i32, ptr addrspace(271) %498, align 4, !dbg !3436
  %500 = add nsw i32 %499, %497, !dbg !3437
    #dbg_value(i32 %495, !387, !DIExpression(), !3438)
    #dbg_value(i32 %500, !388, !DIExpression(), !3438)
  %501 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3440
  %502 = getelementptr inbounds nuw i8, ptr addrspace(271) %501, i32 3596, !dbg !3441
  %503 = getelementptr inbounds i32, ptr addrspace(271) %502, i32 %495, !dbg !3442
  %504 = load i32, ptr addrspace(271) %503, align 4, !dbg !3442
  %505 = shl nuw i32 1, %500, !dbg !3443
  %506 = and i32 %504, %505, !dbg !3444
  %507 = icmp eq i32 %506, 0, !dbg !3445
  %508 = getelementptr inbounds nuw i8, ptr addrspace(271) %493, i32 1112, !dbg !3446
  br i1 %507, label %525, label %509, !dbg !3447

509:                                              ; preds = %488
  store i32 2, ptr addrspace(271) %508, align 4, !dbg !3448
  %510 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3450
  %511 = getelementptr inbounds nuw i8, ptr addrspace(271) %510, i32 8, !dbg !3451
  %512 = addrspacecast ptr addrspace(271) %511 to ptr, !dbg !3452
  tail call void @Flash_GotoLabel(ptr noundef %512, ptr noundef nonnull @.str.54, i32 noundef 1) #13, !dbg !3453
  tail call void @Train_NextRow() #14, !dbg !3454
  %513 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3455
  %514 = getelementptr inbounds nuw i8, ptr addrspace(271) %513, i32 6728, !dbg !3456
  %515 = getelementptr inbounds nuw i8, ptr addrspace(271) %513, i32 1096, !dbg !3457
  %516 = load i32, ptr addrspace(271) %515, align 4, !dbg !3457
  %517 = getelementptr inbounds [15 x i32], ptr addrspace(271) %514, i32 %516, !dbg !3455
  %518 = getelementptr inbounds nuw i8, ptr addrspace(271) %513, i32 1120, !dbg !3458
  %519 = load i32, ptr addrspace(271) %518, align 4, !dbg !3458
  %520 = getelementptr inbounds nuw i8, ptr addrspace(271) %513, i32 1116, !dbg !3459
  %521 = load i32, ptr addrspace(271) %520, align 4, !dbg !3459
  %522 = getelementptr i32, ptr addrspace(271) %517, i32 %519, !dbg !3455
  %523 = getelementptr i32, ptr addrspace(271) %522, i32 %521, !dbg !3455
  %524 = load i32, ptr addrspace(271) %523, align 4, !dbg !3455
  tail call fastcc void @Train_Say(i32 noundef %524) #14, !dbg !3460
  br label %680, !dbg !3461

525:                                              ; preds = %488
  store i32 5, ptr addrspace(271) %508, align 4, !dbg !3462
  %526 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3464
  %527 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 8, !dbg !3465
  %528 = addrspacecast ptr addrspace(271) %527 to ptr, !dbg !3466
  tail call void @Flash_GotoLabel(ptr noundef %528, ptr noundef nonnull @.str.55, i32 noundef 1) #13, !dbg !3467
  tail call fastcc void @Train_Say(i32 noundef 57) #14, !dbg !3468
  br label %680

529:                                              ; preds = %358
  %530 = and i32 %359, 1024, !dbg !3469
  %531 = icmp eq i32 %530, 0, !dbg !3471
  br i1 %531, label %680, label %532, !dbg !3472

532:                                              ; preds = %529
  %533 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1036, !dbg !3473
  store i32 0, ptr addrspace(271) %533, align 4, !dbg !3475
  %534 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3476
  %535 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 1112, !dbg !3477
  store i32 2, ptr addrspace(271) %535, align 4, !dbg !3478
  %536 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3479
  %537 = getelementptr inbounds nuw i8, ptr addrspace(271) %536, i32 8, !dbg !3480
  %538 = addrspacecast ptr addrspace(271) %537 to ptr, !dbg !3481
  tail call void @Flash_GotoLabel(ptr noundef %538, ptr noundef nonnull @.str.54, i32 noundef 1) #13, !dbg !3482
  %539 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3483
  %540 = getelementptr inbounds nuw i8, ptr addrspace(271) %539, i32 1120, !dbg !3484
  %541 = load i32, ptr addrspace(271) %540, align 4, !dbg !3484
  tail call void @Train_Plate2Goto(i32 noundef %541, i32 noundef 1) #14, !dbg !3485
  %542 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #13, !dbg !3486
  tail call void @MsgWin_SetBoxParam(i32 noundef 0, i32 noundef 0) #13, !dbg !3487
  %543 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3488
  %544 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 1044, !dbg !3488
  %545 = load ptr addrspace(271), ptr addrspace(271) %544, align 4, !dbg !3488
  %546 = addrspacecast ptr addrspace(271) %545 to ptr, !dbg !3488
  tail call void @MsgWin_SetText(ptr noundef %546) #13, !dbg !3489
  %547 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3490
  %548 = getelementptr inbounds nuw i8, ptr addrspace(271) %547, i32 6728, !dbg !3491
  %549 = getelementptr inbounds nuw i8, ptr addrspace(271) %547, i32 1096, !dbg !3492
  %550 = load i32, ptr addrspace(271) %549, align 4, !dbg !3492
  %551 = getelementptr inbounds [15 x i32], ptr addrspace(271) %548, i32 %550, !dbg !3490
  %552 = getelementptr inbounds nuw i8, ptr addrspace(271) %547, i32 1120, !dbg !3493
  %553 = load i32, ptr addrspace(271) %552, align 4, !dbg !3493
  %554 = getelementptr inbounds nuw i8, ptr addrspace(271) %547, i32 1116, !dbg !3494
  %555 = load i32, ptr addrspace(271) %554, align 4, !dbg !3494
  %556 = getelementptr i32, ptr addrspace(271) %551, i32 %553, !dbg !3490
  %557 = getelementptr i32, ptr addrspace(271) %556, i32 %555, !dbg !3490
  %558 = load i32, ptr addrspace(271) %557, align 4, !dbg !3490
  tail call fastcc void @Train_Say(i32 noundef %558) #14, !dbg !3495
  br label %680, !dbg !3496

559:                                              ; preds = %17
  %560 = and i32 %8, 512, !dbg !3497
  %561 = icmp eq i32 %560, 0, !dbg !3499
  br i1 %561, label %562, label %580, !dbg !3500

562:                                              ; preds = %559
  %563 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1120, !dbg !3501
  %564 = load i32, ptr addrspace(271) %563, align 4, !dbg !3501
  %565 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1116, !dbg !3503
  %566 = load i32, ptr addrspace(271) %565, align 4, !dbg !3503
  %567 = add nsw i32 %566, %564, !dbg !3504
  %568 = shl nuw i32 1, %567, !dbg !3505
  %569 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3506
  %570 = getelementptr inbounds nuw i8, ptr addrspace(271) %569, i32 3596, !dbg !3507
  %571 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1096, !dbg !3508
  %572 = load i32, ptr addrspace(271) %571, align 4, !dbg !3508
  %573 = getelementptr inbounds i32, ptr addrspace(271) %570, i32 %572, !dbg !3509
  %574 = load i32, ptr addrspace(271) %573, align 4, !dbg !3510
  %575 = or i32 %574, %568, !dbg !3511
  store i32 %575, ptr addrspace(271) %573, align 4, !dbg !3512
  %576 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3513
  %577 = getelementptr inbounds nuw i8, ptr addrspace(271) %576, i32 1144, !dbg !3514
  %578 = load i32, ptr addrspace(271) %577, align 4, !dbg !3515
  %579 = or i32 %578, 512, !dbg !3516
  store i32 %579, ptr addrspace(271) %577, align 4, !dbg !3517
  br label %580, !dbg !3518

580:                                              ; preds = %562, %559
    #dbg_value(i32 0, !2890, !DIExpression(), !3519)
  %581 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3520
  %582 = and i32 %581, 512, !dbg !3522
  %583 = icmp eq i32 %582, 0, !dbg !3523
  br i1 %583, label %584, label %587, !dbg !3524

584:                                              ; preds = %580
  %585 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3525
  %586 = icmp eq i32 %585, 5, !dbg !3526
  br i1 %586, label %587, label %599, !dbg !3527

587:                                              ; preds = %584, %580
  %588 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3528
  %589 = getelementptr inbounds nuw i8, ptr addrspace(271) %588, i32 1084, !dbg !3529
  %590 = load i32, ptr addrspace(271) %589, align 4, !dbg !3529
  %591 = icmp eq i32 %590, 57, !dbg !3530
  br i1 %591, label %592, label %599, !dbg !3531

592:                                              ; preds = %587
  %593 = getelementptr inbounds nuw i8, ptr addrspace(271) %588, i32 1096, !dbg !3532
  %594 = load i32, ptr addrspace(271) %593, align 4, !dbg !3532
  %595 = tail call i32 @Train_IsClassCleared(i32 noundef %594) #14, !dbg !3535
  %596 = icmp eq i32 %595, 0, !dbg !3536
  br i1 %596, label %646, label %597, !dbg !3537

597:                                              ; preds = %592
  %598 = add nsw i32 %594, 58, !dbg !3538
  tail call fastcc void @Train_Say(i32 noundef %598) #14, !dbg !3540
  br label %646, !dbg !3541

599:                                              ; preds = %587, %584
  %600 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3542
  %601 = and i32 %600, 512, !dbg !3544
  %602 = icmp eq i32 %601, 0, !dbg !3545
  br i1 %602, label %603, label %606, !dbg !3546

603:                                              ; preds = %599
  %604 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3547
  %605 = icmp eq i32 %604, 5, !dbg !3548
  br i1 %605, label %606, label %618, !dbg !3549

606:                                              ; preds = %603, %599
  %607 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3550
  %608 = getelementptr inbounds nuw i8, ptr addrspace(271) %607, i32 1084, !dbg !3551
  %609 = load i32, ptr addrspace(271) %608, align 4, !dbg !3551
  %610 = getelementptr inbounds nuw i8, ptr addrspace(271) %607, i32 1096, !dbg !3552
  %611 = load i32, ptr addrspace(271) %610, align 4, !dbg !3552
  %612 = add nsw i32 %611, 58, !dbg !3553
  %613 = icmp eq i32 %609, %612, !dbg !3554
  br i1 %613, label %614, label %618, !dbg !3555

614:                                              ; preds = %606
  %615 = tail call i32 @Train_IsAllCleared() #14, !dbg !3556
  %616 = icmp eq i32 %615, 0, !dbg !3559
  br i1 %616, label %646, label %617, !dbg !3560

617:                                              ; preds = %614
  tail call fastcc void @Train_Say(i32 noundef 61) #14, !dbg !3561
  br label %646, !dbg !3563

618:                                              ; preds = %606, %603
  %619 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3564
  %620 = and i32 %619, 512, !dbg !3566
  %621 = icmp eq i32 %620, 0, !dbg !3567
  br i1 %621, label %622, label %625, !dbg !3568

622:                                              ; preds = %618
  %623 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3569
  %624 = icmp eq i32 %623, 5, !dbg !3570
  br i1 %624, label %625, label %634, !dbg !3571

625:                                              ; preds = %622, %618
  %626 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3572
  %627 = getelementptr inbounds nuw i8, ptr addrspace(271) %626, i32 1084, !dbg !3573
  %628 = load i32, ptr addrspace(271) %627, align 4, !dbg !3573
  %629 = icmp eq i32 %628, 61, !dbg !3574
  br i1 %629, label %630, label %634, !dbg !3575

630:                                              ; preds = %625
  %631 = tail call i32 @Train_IsAllCleared() #14, !dbg !3576
  %632 = icmp eq i32 %631, 0, !dbg !3579
  br i1 %632, label %646, label %633, !dbg !3580

633:                                              ; preds = %630
  tail call fastcc void @Train_Say(i32 noundef 62) #14, !dbg !3581
  br label %646, !dbg !3583

634:                                              ; preds = %625, %622
  %635 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3584
  %636 = and i32 %635, 512, !dbg !3586
  %637 = icmp eq i32 %636, 0, !dbg !3587
  br i1 %637, label %638, label %641, !dbg !3588

638:                                              ; preds = %634
  %639 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3589
  %640 = icmp eq i32 %639, 5, !dbg !3590
  br i1 %640, label %641, label %646, !dbg !3591

641:                                              ; preds = %638, %634
  %642 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3592
  %643 = getelementptr inbounds nuw i8, ptr addrspace(271) %642, i32 1084, !dbg !3593
  %644 = load i32, ptr addrspace(271) %643, align 4, !dbg !3593
  %645 = icmp ne i32 %644, 62, !dbg !3594
  br label %646, !dbg !3595

646:                                              ; preds = %641, %630, %614, %592, %617, %638, %633, %597
  %647 = phi i1 [ true, %597 ], [ true, %638 ], [ true, %617 ], [ false, %592 ], [ true, %633 ], [ false, %614 ], [ false, %630 ], [ %645, %641 ], !dbg !3596
    #dbg_value(i32 poison, !2890, !DIExpression(), !3519)
  %648 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3597
  %649 = and i32 %648, 512, !dbg !3599
  %650 = icmp eq i32 %649, 0, !dbg !3600
  br i1 %650, label %653, label %651, !dbg !3601

651:                                              ; preds = %646
  %652 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #13, !dbg !3602
  br label %653, !dbg !3604

653:                                              ; preds = %651, %646
  br i1 %647, label %680, label %654, !dbg !3605

654:                                              ; preds = %653
  %655 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3607
  %656 = getelementptr inbounds nuw i8, ptr addrspace(271) %655, i32 1112, !dbg !3609
  store i32 2, ptr addrspace(271) %656, align 4, !dbg !3610
  %657 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3611
  %658 = getelementptr inbounds nuw i8, ptr addrspace(271) %657, i32 8, !dbg !3612
  %659 = addrspacecast ptr addrspace(271) %658 to ptr, !dbg !3613
  tail call void @Flash_GotoLabel(ptr noundef %659, ptr noundef nonnull @.str.56, i32 noundef 1) #13, !dbg !3614
  %660 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3615
  %661 = getelementptr inbounds nuw i8, ptr addrspace(271) %660, i32 1144, !dbg !3617
  %662 = load i32, ptr addrspace(271) %661, align 4, !dbg !3617
  %663 = and i32 %662, 512, !dbg !3618
  %664 = icmp eq i32 %663, 0, !dbg !3619
  br i1 %664, label %667, label %665, !dbg !3620

665:                                              ; preds = %654
  %666 = and i32 %662, -513, !dbg !3621
  store i32 %666, ptr addrspace(271) %661, align 4, !dbg !3623
  br label %667, !dbg !3624

667:                                              ; preds = %665, %654
  tail call void @Train_NextRow() #14, !dbg !3625
  %668 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3626
  %669 = getelementptr inbounds nuw i8, ptr addrspace(271) %668, i32 6728, !dbg !3627
  %670 = getelementptr inbounds nuw i8, ptr addrspace(271) %668, i32 1096, !dbg !3628
  %671 = load i32, ptr addrspace(271) %670, align 4, !dbg !3628
  %672 = getelementptr inbounds [15 x i32], ptr addrspace(271) %669, i32 %671, !dbg !3626
  %673 = getelementptr inbounds nuw i8, ptr addrspace(271) %668, i32 1120, !dbg !3629
  %674 = load i32, ptr addrspace(271) %673, align 4, !dbg !3629
  %675 = getelementptr inbounds nuw i8, ptr addrspace(271) %668, i32 1116, !dbg !3630
  %676 = load i32, ptr addrspace(271) %675, align 4, !dbg !3630
  %677 = getelementptr i32, ptr addrspace(271) %672, i32 %674, !dbg !3626
  %678 = getelementptr i32, ptr addrspace(271) %677, i32 %676, !dbg !3626
  %679 = load i32, ptr addrspace(271) %678, align 4, !dbg !3626
  tail call fastcc void @Train_Say(i32 noundef %679) #14, !dbg !3631
  br label %680, !dbg !3632

680:                                              ; preds = %481, %479, %509, %525, %483, %653, %667, %412, %532, %529, %297, %300, %313, %227, %231, %136, %145, %158, %155, %140, %46, %104, %109, %106, %50, %17
  %681 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !3633
  %682 = icmp ne i32 %681, 0, !dbg !3635
  %683 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16
  %684 = icmp ne i32 %683, 0
  %685 = select i1 %682, i1 true, i1 %684, !dbg !3636
  %686 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3637
  br i1 %685, label %687, label %690, !dbg !3636

687:                                              ; preds = %680
  %688 = getelementptr inbounds nuw i8, ptr addrspace(271) %686, i32 1136, !dbg !3639
  store i32 0, ptr addrspace(271) %688, align 4, !dbg !3641
  %689 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3637
  br label %690, !dbg !3642

690:                                              ; preds = %680, %687
  %691 = phi ptr addrspace(271) [ %686, %680 ], [ %689, %687 ], !dbg !3637
  %692 = getelementptr inbounds nuw i8, ptr addrspace(271) %691, i32 1136, !dbg !3643
  %693 = load i32, ptr addrspace(271) %692, align 4, !dbg !3643
  %694 = icmp sgt i32 %693, 3600, !dbg !3644
  br i1 %694, label %695, label %729, !dbg !3645

695:                                              ; preds = %690
  store i32 0, ptr addrspace(271) %692, align 4, !dbg !3646
  %696 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3648
  %697 = getelementptr inbounds nuw i8, ptr addrspace(271) %696, i32 1144, !dbg !3649
  %698 = load i32, ptr addrspace(271) %697, align 4, !dbg !3650
  %699 = or i32 %698, 128, !dbg !3651
  store i32 %699, ptr addrspace(271) %697, align 4, !dbg !3652
  %700 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3653
  %701 = getelementptr inbounds nuw i8, ptr addrspace(271) %700, i32 1112, !dbg !3655
  %702 = load i32, ptr addrspace(271) %701, align 4, !dbg !3655
  %703 = icmp eq i32 %702, 0, !dbg !3656
  br i1 %703, label %704, label %724, !dbg !3657

704:                                              ; preds = %695
  %705 = tail call i32 @Rand_Range(i32 noundef 2) #13, !dbg !3658
  %706 = add i32 %705, 4, !dbg !3660
    #dbg_value(i32 %706, !2637, !DIExpression(), !3661)
  %707 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3663
  %708 = getelementptr inbounds nuw i8, ptr addrspace(271) %707, i32 1112, !dbg !3664
  %709 = load i32, ptr addrspace(271) %708, align 4, !dbg !3664
  %710 = icmp eq i32 %709, 0, !dbg !3665
  %711 = select i1 %710, i32 1048, i32 1052
  %712 = select i1 %710, i32 34749, i32 33400
  %713 = getelementptr inbounds nuw i8, ptr addrspace(271) %707, i32 %711, !dbg !3666
  %714 = load ptr addrspace(271), ptr addrspace(271) %713, align 4, !dbg !3666
  %715 = addrspacecast ptr addrspace(271) %714 to ptr, !dbg !3666
  tail call void @Voice_PlayWithSubtitle(ptr noundef %715, i32 noundef %712, i32 noundef %706) #13, !dbg !3666
  %716 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3667
  %717 = getelementptr inbounds nuw i8, ptr addrspace(271) %716, i32 1084, !dbg !3668
  store i32 %706, ptr addrspace(271) %717, align 4, !dbg !3669
  %718 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3670
  %719 = getelementptr inbounds nuw i8, ptr addrspace(271) %718, i32 1032, !dbg !3672
  %720 = load i32, ptr addrspace(271) %719, align 4, !dbg !3670
  %721 = icmp eq i32 %720, 0, !dbg !3673
  br i1 %721, label %723, label %722, !dbg !3674

722:                                              ; preds = %704
  store i32 0, ptr addrspace(271) %719, align 4, !dbg !3675
  br label %731, !dbg !3677

723:                                              ; preds = %704
  store i32 1, ptr addrspace(271) %719, align 4, !dbg !3678
  br label %731

724:                                              ; preds = %695
  %725 = icmp slt i32 %702, 3, !dbg !3680
  br i1 %725, label %726, label %731, !dbg !3682

726:                                              ; preds = %724
  %727 = tail call i32 @Rand_Range(i32 noundef 2) #13, !dbg !3683
  %728 = add i32 %727, 4, !dbg !3685
  tail call fastcc void @Train_Say(i32 noundef %728) #14, !dbg !3686
  br label %731, !dbg !3687

729:                                              ; preds = %690
  %730 = add nsw i32 %693, 1, !dbg !3688
  store i32 %730, ptr addrspace(271) %692, align 4, !dbg !3690
  br label %731

731:                                              ; preds = %723, %722, %726, %724, %729
  %732 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3691
  %733 = getelementptr inbounds nuw i8, ptr addrspace(271) %732, i32 1144, !dbg !3693
  %734 = load i32, ptr addrspace(271) %733, align 4, !dbg !3693
  %735 = and i32 %734, 128, !dbg !3694
  %736 = icmp eq i32 %735, 0, !dbg !3695
  br i1 %736, label %760, label %737, !dbg !3696

737:                                              ; preds = %731
  %738 = getelementptr inbounds nuw i8, ptr addrspace(271) %732, i32 1112, !dbg !3697
  %739 = load i32, ptr addrspace(271) %738, align 4, !dbg !3697
  %740 = icmp eq i32 %739, 0, !dbg !3700
  br i1 %740, label %741, label %760, !dbg !3701

741:                                              ; preds = %737
  %742 = tail call i32 @Voice_GetStat(i32 noundef 0) #13, !dbg !3702
  %743 = icmp eq i32 %742, 5, !dbg !3705
  br i1 %743, label %744, label %760, !dbg !3706

744:                                              ; preds = %741
  %745 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3707
  %746 = getelementptr inbounds nuw i8, ptr addrspace(271) %745, i32 1084, !dbg !3710
  %747 = load i32, ptr addrspace(271) %746, align 4, !dbg !3710
  %748 = tail call i32 @Rand_Range(i32 noundef 2) #13, !dbg !3711
  %749 = add i32 %748, 4, !dbg !3712
  %750 = icmp eq i32 %747, %749, !dbg !3713
  br i1 %750, label %751, label %760, !dbg !3714

751:                                              ; preds = %744
  %752 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 40) #13, !dbg !3715
  %753 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3717
  %754 = getelementptr inbounds nuw i8, ptr addrspace(271) %753, i32 1144, !dbg !3719
  %755 = load i32, ptr addrspace(271) %754, align 4, !dbg !3719
  %756 = and i32 %755, 128, !dbg !3720
  %757 = icmp eq i32 %756, 0, !dbg !3721
  br i1 %757, label %760, label %758, !dbg !3722

758:                                              ; preds = %751
  %759 = and i32 %755, -129, !dbg !3723
  store i32 %759, ptr addrspace(271) %754, align 4, !dbg !3725
  br label %760, !dbg !3726

760:                                              ; preds = %731, %741, %751, %758, %744, %737, %11, %6, %0
  ret void, !dbg !3727
}

; Function Attrs: noimplicitfloat
declare !dbg !3728 dso_local void @IconWin_Close() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3729 dso_local void @MsgWin_SetBoxParam(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3730 dso_local void @FontIcon_SetPadType(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3731 dso_local void @FontIcon_ResetAnim() local_unnamed_addr #5

; Function Attrs: inlinehint nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal fastcc ptr @Train_FindLesson() unnamed_addr #10 !dbg !3732 {
    #dbg_value(ptr addrspace(271) null, !3736, !DIExpression(), !3739)
    #dbg_value(i32 0, !3737, !DIExpression(), !3739)
  %1 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3740
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1096, !dbg !3740
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !3741
  switch i32 %3, label %38 [
    i32 0, label %4
    i32 1, label %7
    i32 2, label %11
  ], !dbg !3742

4:                                                ; preds = %0
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 7100, !dbg !3743
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3745
    #dbg_value(ptr addrspace(271) %6, !3736, !DIExpression(), !3739)
    #dbg_value(i32 13, !3737, !DIExpression(), !3739)
  br label %15, !dbg !3746

7:                                                ; preds = %0
    #dbg_value(i32 11, !3737, !DIExpression(), !3739)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 7100, !dbg !3747
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3748
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 208, !dbg !3749
    #dbg_value(ptr addrspace(271) %10, !3736, !DIExpression(), !3739)
  br label %15, !dbg !3750

11:                                               ; preds = %0
    #dbg_value(i32 14, !3737, !DIExpression(), !3739)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 7100, !dbg !3751
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3752
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 384, !dbg !3753
    #dbg_value(ptr addrspace(271) %14, !3736, !DIExpression(), !3739)
  br label %15, !dbg !3754

15:                                               ; preds = %4, %7, %11
  %16 = phi ptr addrspace(271) [ %14, %11 ], [ %10, %7 ], [ %6, %4 ]
  %17 = phi i32 [ 14, %11 ], [ 11, %7 ], [ 13, %4 ]
    #dbg_value(i32 %17, !3737, !DIExpression(), !3739)
    #dbg_value(ptr addrspace(271) %16, !3736, !DIExpression(), !3739)
    #dbg_value(i32 0, !3738, !DIExpression(), !3739)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 6548
  %19 = getelementptr inbounds [15 x i32], ptr addrspace(271) %18, i32 %3
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1120
  %21 = load i32, ptr addrspace(271) %20, align 4
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1116
  %23 = load i32, ptr addrspace(271) %22, align 4
  %24 = getelementptr i32, ptr addrspace(271) %19, i32 %21
  %25 = getelementptr i32, ptr addrspace(271) %24, i32 %23
  %26 = load i32, ptr addrspace(271) %25, align 4
  br label %30, !dbg !3755

27:                                               ; preds = %30
  %28 = add nuw nsw i32 %31, 1, !dbg !3756
    #dbg_value(i32 %28, !3738, !DIExpression(), !3739)
  %29 = icmp eq i32 %28, %17, !dbg !3758
  br i1 %29, label %38, label %30, !dbg !3759, !llvm.loop !3760

30:                                               ; preds = %15, %27
  %31 = phi i32 [ 0, %15 ], [ %28, %27 ]
    #dbg_value(i32 %31, !3738, !DIExpression(), !3739)
  %32 = getelementptr inbounds nuw %struct.TrainLesson, ptr addrspace(271) %16, i32 %31, !dbg !3763
  %33 = load i16, ptr addrspace(271) %32, align 4, !dbg !3766
  %34 = zext i16 %33 to i32, !dbg !3763
  %35 = icmp eq i32 %26, %34, !dbg !3767
    #dbg_value(i32 %31, !3738, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3739)
  br i1 %35, label %36, label %27, !dbg !3768

36:                                               ; preds = %30
  %37 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !3769
  br label %38, !dbg !3771

38:                                               ; preds = %27, %0, %36
  %39 = phi ptr [ %37, %36 ], [ null, %0 ], [ null, %27 ], !dbg !3739
  ret ptr %39, !dbg !3772
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_UpdateImage() local_unnamed_addr #4 !dbg !3773 {
  %1 = alloca ptr addrspace(271), align 4, !DIAssignID !3776
    #dbg_assign(i1 poison, !3775, !DIExpression(), !3776, ptr %1, !DIExpression(), !3777)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !3778
  %2 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3779
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1144, !dbg !3781
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !3781
  %5 = and i32 %4, 1, !dbg !3782
  %6 = icmp eq i32 %5, 0, !dbg !3783
  br i1 %6, label %35, label %7, !dbg !3784

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1140, !dbg !3785
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !3787
  %9 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3788
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1144, !dbg !3790
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !3790
  %12 = and i32 %11, 1, !dbg !3791
  %13 = icmp eq i32 %12, 0, !dbg !3792
  br i1 %13, label %19, label %14, !dbg !3793

14:                                               ; preds = %7
  %15 = and i32 %11, -2, !dbg !3794
  store i32 %15, ptr addrspace(271) %10, align 4, !dbg !3796
  %16 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3797
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1144
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !3798
  br label %19, !dbg !3799

19:                                               ; preds = %14, %7
  %20 = phi i32 [ %18, %14 ], [ %11, %7 ], !dbg !3798
  %21 = phi ptr addrspace(271) [ %16, %14 ], [ %9, %7 ], !dbg !3797
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1144, !dbg !3800
  %23 = or i32 %20, 2, !dbg !3801
  store i32 %23, ptr addrspace(271) %22, align 4, !dbg !3802
  tail call void @File_CancelRequests() #13, !dbg !3803
  %24 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3804
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1084, !dbg !3805
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3805
  %27 = add nsw i32 %26, 1026, !dbg !3806
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1064, !dbg !3807
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !3807
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !3808
  %31 = tail call ptr @File_Request(i32 noundef %27, ptr noundef %30, i32 noundef 57344) #13, !dbg !3809
  %32 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3810
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1144
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !3812
  br label %35, !dbg !3813

35:                                               ; preds = %19, %0
  %36 = phi i32 [ %34, %19 ], [ %4, %0 ], !dbg !3812
  %37 = phi ptr addrspace(271) [ %32, %19 ], [ %2, %0 ], !dbg !3810
  %38 = and i32 %36, 2, !dbg !3814
  %39 = icmp eq i32 %38, 0, !dbg !3815
  br i1 %39, label %70, label %40, !dbg !3816

40:                                               ; preds = %35
  %41 = tail call i32 @File_UpdateRequests() #13, !dbg !3817
  %42 = icmp eq i32 %41, 0, !dbg !3820
  br i1 %42, label %79, label %43, !dbg !3821

43:                                               ; preds = %40
    #dbg_assign(ptr addrspace(271) null, !3775, !DIExpression(), !3822, ptr %1, !DIExpression(), !3777)
  %44 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3823
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1144, !dbg !3826
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !3826
  %47 = and i32 %46, 2, !dbg !3827
  %48 = icmp eq i32 %47, 0, !dbg !3828
  br i1 %48, label %52, label %49, !dbg !3829

49:                                               ; preds = %43
  %50 = and i32 %46, -3, !dbg !3830
  store i32 %50, ptr addrspace(271) %45, align 4, !dbg !3832
  %51 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3833
  br label %52, !dbg !3834

52:                                               ; preds = %49, %43
  %53 = phi ptr addrspace(271) [ %51, %49 ], [ %44, %43 ], !dbg !3833
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1064, !dbg !3835
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !3835
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !3833
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1068, !dbg !3836
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !3836
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !3837
  %60 = tail call ptr @Sprite_Unpack(ptr noundef %56, ptr noundef %59, ptr noundef null) #13, !dbg !3838
  %61 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3839
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 1068, !dbg !3840
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !3841
  store ptr addrspace(271) %63, ptr %1, align 4, !dbg !3842, !DIAssignID !3843
    #dbg_assign(ptr addrspace(271) %63, !3775, !DIExpression(), !3843, ptr %1, !DIExpression(), !3777)
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !3844
  call void @Res_RelocateOffsets(ptr noundef nonnull %1, ptr noundef %64, ptr noundef %64) #13, !dbg !3845
  %65 = load ptr addrspace(271), ptr %1, align 4, !dbg !3846
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !3847
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !3847
  %68 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3848
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 92, !dbg !3848
  store ptr addrspace(271) %67, ptr addrspace(271) %69, align 4, !dbg !3849
  br label %79, !dbg !3850

70:                                               ; preds = %35
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1140, !dbg !3851
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !3853
  %73 = fadd float %72, 0x3FA9999980000000, !dbg !3854
  store float %73, ptr addrspace(271) %71, align 4, !dbg !3855
  %74 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3856
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1140, !dbg !3858
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !3858
  %77 = fcmp ogt float %76, 1.000000e+00, !dbg !3859
  br i1 %77, label %78, label %79, !dbg !3860

78:                                               ; preds = %70
  store float 1.000000e+00, ptr addrspace(271) %75, align 4, !dbg !3861
  br label %79, !dbg !3863

79:                                               ; preds = %70, %78, %40, %52
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !3864
  ret void, !dbg !3865
}

; Function Attrs: noimplicitfloat
declare !dbg !3866 dso_local void @File_CancelRequests() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3867 dso_local ptr @File_Request(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3870 dso_local i32 @File_UpdateRequests() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Train_Leave() local_unnamed_addr #4 !dbg !3871 {
  %1 = alloca [8 x i16], align 16, !DIAssignID !3903
    #dbg_assign(i1 poison, !3881, !DIExpression(), !3903, ptr %1, !DIExpression(), !3904)
  %2 = alloca [8 x i32], align 16, !DIAssignID !3905
    #dbg_assign(i1 poison, !3883, !DIExpression(), !3905, ptr %2, !DIExpression(), !3904)
  %3 = alloca [4 x i32], align 16, !DIAssignID !3906
    #dbg_assign(i1 poison, !3885, !DIExpression(), !3906, ptr %3, !DIExpression(), !3904)
  %4 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !3907
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1080, !dbg !3909
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !3909
  %7 = icmp eq i32 %6, 1, !dbg !3910
  br i1 %7, label %8, label %159, !dbg !3911

8:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) null, !3736, !DIExpression(), !3912)
    #dbg_value(i32 0, !3737, !DIExpression(), !3912)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1096, !dbg !3914
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !3915
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 7100, !dbg !3916
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !3916
  switch i32 %10, label %47 [
    i32 0, label %17
    i32 1, label %13
    i32 2, label %15
  ], !dbg !3917

13:                                               ; preds = %8
    #dbg_value(i32 11, !3737, !DIExpression(), !3912)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 208, !dbg !3918
    #dbg_value(ptr addrspace(271) %14, !3736, !DIExpression(), !3912)
  br label %17, !dbg !3919

15:                                               ; preds = %8
    #dbg_value(i32 14, !3737, !DIExpression(), !3912)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 384, !dbg !3920
    #dbg_value(ptr addrspace(271) %16, !3736, !DIExpression(), !3912)
  br label %17, !dbg !3921

17:                                               ; preds = %8, %15, %13
  %18 = phi ptr addrspace(271) [ %16, %15 ], [ %14, %13 ], [ %12, %8 ]
  %19 = phi i32 [ 14, %15 ], [ 11, %13 ], [ 13, %8 ]
    #dbg_value(i32 %19, !3737, !DIExpression(), !3912)
    #dbg_value(ptr addrspace(271) %18, !3736, !DIExpression(), !3912)
    #dbg_value(i32 0, !3738, !DIExpression(), !3912)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 6548
  %21 = getelementptr inbounds [15 x i32], ptr addrspace(271) %20, i32 %10
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1120
  %23 = load i32, ptr addrspace(271) %22, align 4
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1116
  %25 = load i32, ptr addrspace(271) %24, align 4
  %26 = getelementptr i32, ptr addrspace(271) %21, i32 %23
  %27 = getelementptr i32, ptr addrspace(271) %26, i32 %25
  %28 = load i32, ptr addrspace(271) %27, align 4
  %29 = load i16, ptr addrspace(271) %18, align 4, !dbg !3922
  %30 = zext i16 %29 to i32, !dbg !3923
  %31 = icmp eq i32 %28, %30, !dbg !3924
  br i1 %31, label %40, label %32, !dbg !3925

32:                                               ; preds = %17, %32
  %33 = phi i32 [ %34, %32 ], [ 0, %17 ]
    #dbg_value(i32 %33, !3738, !DIExpression(), !3912)
  %34 = add nuw nsw i32 %33, 1, !dbg !3926
    #dbg_value(i32 %34, !3738, !DIExpression(), !3912)
  %35 = icmp ne i32 %34, %19, !dbg !3927
  tail call void @llvm.assume(i1 %35), !dbg !3928
  %36 = getelementptr inbounds nuw %struct.TrainLesson, ptr addrspace(271) %18, i32 %34, !dbg !3923
  %37 = load i16, ptr addrspace(271) %36, align 4, !dbg !3922
  %38 = zext i16 %37 to i32, !dbg !3923
  %39 = icmp eq i32 %28, %38, !dbg !3929
    #dbg_value(i32 %34, !3738, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3912)
  br i1 %39, label %40, label %32, !dbg !3930

40:                                               ; preds = %32, %17
  %41 = phi ptr addrspace(271) [ %18, %17 ], [ %36, %32 ], !dbg !3923
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !3931
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 3, !dbg !3932
  %44 = load i8, ptr %43, align 1, !dbg !3933
    #dbg_value(i8 %44, !3873, !DIExpression(), !3934)
  %45 = and i8 %44, 2, !dbg !3935
  %46 = icmp eq i8 %45, 0, !dbg !3936
  br i1 %46, label %103, label %48, !dbg !3937

47:                                               ; preds = %8
  unreachable, !dbg !3917

48:                                               ; preds = %40
    #dbg_assign(i1 poison, !3875, !DIExpression(), !3938, ptr @__const.Train_Leave.tbl, !DIExpression(), !3904)
    #dbg_value(ptr addrspace(271) null, !3736, !DIExpression(), !3939)
    #dbg_value(i32 0, !3737, !DIExpression(), !3939)
  switch i32 %10, label %65 [
    i32 0, label %53
    i32 1, label %49
    i32 2, label %51
  ], !dbg !3941

49:                                               ; preds = %48
    #dbg_value(i32 11, !3737, !DIExpression(), !3939)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 208, !dbg !3942
    #dbg_value(ptr addrspace(271) %50, !3736, !DIExpression(), !3939)
  br label %53, !dbg !3943

51:                                               ; preds = %48
    #dbg_value(i32 14, !3737, !DIExpression(), !3939)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 384, !dbg !3944
    #dbg_value(ptr addrspace(271) %52, !3736, !DIExpression(), !3939)
  br label %53, !dbg !3945

53:                                               ; preds = %48, %51, %49
  %54 = phi ptr addrspace(271) [ %52, %51 ], [ %50, %49 ], [ %12, %48 ]
  %55 = phi i32 [ 14, %51 ], [ 11, %49 ], [ 13, %48 ]
    #dbg_value(i32 %55, !3737, !DIExpression(), !3939)
    #dbg_value(ptr addrspace(271) %54, !3736, !DIExpression(), !3939)
    #dbg_value(i32 0, !3738, !DIExpression(), !3939)
  br label %59, !dbg !3946

56:                                               ; preds = %59
  %57 = add nuw nsw i32 %60, 1, !dbg !3947
    #dbg_value(i32 %57, !3738, !DIExpression(), !3939)
  %58 = icmp eq i32 %57, %55, !dbg !3948
  br i1 %58, label %66, label %59, !dbg !3949, !llvm.loop !3950

59:                                               ; preds = %56, %53
  %60 = phi i32 [ 0, %53 ], [ %57, %56 ]
    #dbg_value(i32 %60, !3738, !DIExpression(), !3939)
  %61 = getelementptr inbounds nuw %struct.TrainLesson, ptr addrspace(271) %54, i32 %60, !dbg !3953
  %62 = load i16, ptr addrspace(271) %61, align 4, !dbg !3954
  %63 = zext i16 %62 to i32, !dbg !3953
  %64 = icmp eq i32 %28, %63, !dbg !3955
    #dbg_value(i32 %60, !3738, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3939)
  br i1 %64, label %66, label %56, !dbg !3956

65:                                               ; preds = %48
  unreachable

66:                                               ; preds = %56, %59
  %67 = phi ptr addrspace(271) [ %61, %59 ], [ addrspacecast (ptr null to ptr addrspace(271)), %56 ], !dbg !3939
    #dbg_value(ptr addrspace(271) %67, !3880, !DIExpression(), !3904)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !3957
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !3958
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !3959
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 13, !dbg !3960
  %69 = load i8, ptr addrspace(271) %68, align 1, !dbg !3961
  %70 = zext i8 %69 to i32, !dbg !3962
    #dbg_value(i32 %70, !3886, !DIExpression(), !3904)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 12, !dbg !3963
  %72 = load i8, ptr addrspace(271) %71, align 4, !dbg !3964
  %73 = zext i8 %72 to i32, !dbg !3965
    #dbg_value(i32 %73, !3887, !DIExpression(), !3904)
    #dbg_value(i32 0, !3874, !DIExpression(), !3934)
  %74 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 16) #13, !dbg !3966
  call void @Battle_ClearWork() #13, !dbg !3967
    #dbg_value(i32 -999, !3888, !DIExpression(), !3904)
  %75 = load i16, ptr addrspace(271) %67, align 4
    #dbg_value(i64 0, !3874, !DIExpression(), !3934)
    #dbg_value(i64 0, !3874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3934)
  switch i16 %75, label %91 [
    i16 7, label %83
    i16 17, label %76
    i16 21, label %77
    i16 22, label %78
    i16 25, label %79
    i16 26, label %80
    i16 27, label %81
    i16 28, label %82
  ], !dbg !3968

76:                                               ; preds = %66
  br label %83, !dbg !3972

77:                                               ; preds = %66
  br label %83, !dbg !3972

78:                                               ; preds = %66
  br label %83, !dbg !3972

79:                                               ; preds = %66
  br label %83, !dbg !3972

80:                                               ; preds = %66
  br label %83, !dbg !3972

81:                                               ; preds = %66
  br label %83, !dbg !3972

82:                                               ; preds = %66
  br label %83, !dbg !3972

83:                                               ; preds = %66, %82, %81, %80, %79, %78, %77, %76
  %84 = phi ptr [ @__const.Train_Leave.tbl, %66 ], [ getelementptr inbounds nuw (i8, ptr @__const.Train_Leave.tbl, i64 72), %81 ], [ getelementptr inbounds nuw (i8, ptr @__const.Train_Leave.tbl, i64 12), %76 ], [ getelementptr inbounds nuw (i8, ptr @__const.Train_Leave.tbl, i64 24), %77 ], [ getelementptr inbounds nuw (i8, ptr @__const.Train_Leave.tbl, i64 36), %78 ], [ getelementptr inbounds nuw (i8, ptr @__const.Train_Leave.tbl, i64 48), %79 ], [ getelementptr inbounds nuw (i8, ptr @__const.Train_Leave.tbl, i64 60), %80 ], [ getelementptr inbounds nuw (i8, ptr @__const.Train_Leave.tbl, i64 84), %82 ], !dbg !3974
  %85 = getelementptr inbounds nuw i8, ptr %84, i64 4, !dbg !3972
  %86 = load i32, ptr %85, align 4, !dbg !3975
    #dbg_value(i32 %86, !3888, !DIExpression(), !3904)
  %87 = getelementptr inbounds nuw i8, ptr %84, i64 8, !dbg !3976
  %88 = load i32, ptr %87, align 4, !dbg !3977
  %89 = trunc i32 %88 to i16, !dbg !3978
  %90 = getelementptr inbounds nuw i8, ptr %1, i64 14, !dbg !3979
  store i16 %89, ptr %90, align 2, !dbg !3980, !DIAssignID !3981
    #dbg_assign(i16 %89, !3881, !DIExpression(DW_OP_LLVM_fragment, 112, 16), !3981, ptr %90, !DIExpression(), !3904)
  call void @ItemSet_GetStats(ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef nonnull %3, i32 noundef 114) #13, !dbg !3982
  br label %91, !dbg !3985

91:                                               ; preds = %66, %83
  %92 = phi i32 [ %86, %83 ], [ -999, %66 ]
  call void @BattleSetup_SetRule(i32 noundef 0, i32 noundef 5, i32 noundef %70, i32 noundef 0, i32 noundef 7, i32 noundef %73, i32 noundef 0) #13, !dbg !3986
  call void @BattleSetup_SetSide(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #13, !dbg !3987
  call void @BattleSetup_SetSide(i32 noundef 1, i32 noundef 2, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #13, !dbg !3988
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 14, !dbg !3989
    #dbg_value(i32 0, !3874, !DIExpression(), !3934)
    #dbg_value(ptr addrspace(271) %93, !3889, !DIExpression(), !3990)
    #dbg_value(ptr %1, !3891, !DIExpression(), !3991)
    #dbg_value(float 1.000000e+02, !3896, !DIExpression(), !3991)
    #dbg_value(i32 %92, !3897, !DIExpression(), !3991)
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 15, !dbg !3992
    #dbg_value(ptr addrspace(271) %94, !3889, !DIExpression(), !3990)
  %95 = load i8, ptr addrspace(271) %93, align 1, !dbg !3993
    #dbg_value(i8 %95, !3898, !DIExpression(), !3991)
    #dbg_value(i32 0, !3899, !DIExpression(), !3991)
  %96 = zext i8 %95 to i32, !dbg !3994
  call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef 0, i32 noundef %96, i32 noundef 0, i32 noundef 0, i32 noundef %92, float noundef 1.000000e+02, ptr noundef nonnull %1) #13, !dbg !3995
    #dbg_value(i32 1, !3874, !DIExpression(), !3934)
    #dbg_value(ptr addrspace(271) %94, !3889, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3990)
  %97 = load i8, ptr addrspace(271) %94, align 1, !dbg !3996
    #dbg_value(i8 %97, !3898, !DIExpression(), !3991)
    #dbg_value(i32 1, !3899, !DIExpression(), !3991)
  %98 = zext i8 %97 to i32, !dbg !3994
  call void @BattleSetup_SetMember(i32 noundef 1, i32 noundef 0, i32 noundef %98, i32 noundef 0, i32 noundef 0, i32 noundef %92, float noundef 1.000000e+02, ptr noundef nonnull %1) #13, !dbg !3995
    #dbg_value(i32 2, !3874, !DIExpression(), !3934)
  call void @BattleSetup_Finish() #13, !dbg !3997
  %99 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !3998
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 2004, !dbg !3999
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !4000
  %102 = or i32 %101, 2, !dbg !4001
  store i32 %102, ptr addrspace(271) %100, align 4, !dbg !4002
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !4003
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !4003
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !4003
  br label %103, !dbg !4004

103:                                              ; preds = %91, %40
  %104 = and i8 %44, 1, !dbg !4005
  %105 = icmp eq i8 %104, 0, !dbg !4006
  br i1 %105, label %159, label %106, !dbg !4007

106:                                              ; preds = %103
    #dbg_value(ptr addrspace(271) null, !4008, !DIExpression(), !4013)
    #dbg_value(i32 0, !4011, !DIExpression(), !4013)
  %107 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !4015
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 1096, !dbg !4015
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !4016
  switch i32 %109, label %142 [
    i32 0, label %110
    i32 1, label %113
    i32 2, label %117
  ], !dbg !4017

110:                                              ; preds = %106
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 7100, !dbg !4018
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !4020
    #dbg_value(ptr addrspace(271) %112, !4008, !DIExpression(), !4013)
    #dbg_value(i32 13, !4011, !DIExpression(), !4013)
  br label %121, !dbg !4021

113:                                              ; preds = %106
    #dbg_value(i32 11, !4011, !DIExpression(), !4013)
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 7100, !dbg !4022
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !4023
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 208, !dbg !4024
    #dbg_value(ptr addrspace(271) %116, !4008, !DIExpression(), !4013)
  br label %121, !dbg !4025

117:                                              ; preds = %106
    #dbg_value(i32 14, !4011, !DIExpression(), !4013)
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 7100, !dbg !4026
  %119 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !4027
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 384, !dbg !4028
    #dbg_value(ptr addrspace(271) %120, !4008, !DIExpression(), !4013)
  br label %121, !dbg !4029

121:                                              ; preds = %117, %113, %110
  %122 = phi ptr addrspace(271) [ %120, %117 ], [ %116, %113 ], [ %112, %110 ]
  %123 = phi i32 [ 14, %117 ], [ 11, %113 ], [ 13, %110 ]
    #dbg_value(i32 %123, !4011, !DIExpression(), !4013)
    #dbg_value(ptr addrspace(271) %122, !4008, !DIExpression(), !4013)
    #dbg_value(i32 0, !4012, !DIExpression(), !4013)
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 6548
  %125 = getelementptr inbounds [15 x i32], ptr addrspace(271) %124, i32 %109
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 1120
  %127 = load i32, ptr addrspace(271) %126, align 4
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 1116
  %129 = load i32, ptr addrspace(271) %128, align 4
  %130 = getelementptr i32, ptr addrspace(271) %125, i32 %127
  %131 = getelementptr i32, ptr addrspace(271) %130, i32 %129
  %132 = load i32, ptr addrspace(271) %131, align 4
  br label %133, !dbg !4030

133:                                              ; preds = %139, %121
  %134 = phi i32 [ 0, %121 ], [ %140, %139 ]
    #dbg_value(i32 %134, !4012, !DIExpression(), !4013)
  %135 = getelementptr inbounds nuw %struct.TrainLesson, ptr addrspace(271) %122, i32 %134, !dbg !4031
  %136 = load i16, ptr addrspace(271) %135, align 4, !dbg !4035
  %137 = zext i16 %136 to i32, !dbg !4031
  %138 = icmp eq i32 %132, %137, !dbg !4036
  br i1 %138, label %142, label %139, !dbg !4037

139:                                              ; preds = %133
  %140 = add nuw nsw i32 %134, 1, !dbg !4038
    #dbg_value(i32 %140, !4012, !DIExpression(), !4013)
  %141 = icmp eq i32 %140, %123, !dbg !4039
  br i1 %141, label %142, label %133, !dbg !4040, !llvm.loop !4041

142:                                              ; preds = %133, %139, %106
  %143 = phi i32 [ 0, %106 ], [ %123, %139 ], [ %134, %133 ], !dbg !4044
    #dbg_value(i32 %143, !3900, !DIExpression(), !4045)
  switch i32 %109, label %152 [
    i32 0, label %148
    i32 1, label %144
    i32 2, label %146
  ], !dbg !4046

144:                                              ; preds = %142
  %145 = add nsw i32 %143, 13, !dbg !4047
  br label %148, !dbg !4049

146:                                              ; preds = %142
  %147 = add nsw i32 %143, 24, !dbg !4050
  br label %148, !dbg !4051

148:                                              ; preds = %142, %144, %146
  %149 = phi i32 [ %147, %146 ], [ %145, %144 ], [ %143, %142 ]
  %150 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !4052
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 2036, !dbg !4052
  store i32 %149, ptr addrspace(271) %151, align 4, !dbg !4052
  br label %152, !dbg !4053

152:                                              ; preds = %148, %142
  %153 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !4053
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 2040, !dbg !4054
  store i32 0, ptr addrspace(271) %154, align 4, !dbg !4055
  %155 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !4056
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 2004, !dbg !4057
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !4058
  %158 = or i32 %157, 1, !dbg !4059
  store i32 %158, ptr addrspace(271) %156, align 4, !dbg !4060
  br label %159, !dbg !4061

159:                                              ; preds = %103, %152, %0
  ret void, !dbg !4062
}

; Function Attrs: noimplicitfloat
declare !dbg !4063 dso_local void @Battle_ClearWork() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4064 dso_local void @ItemSet_GetStats(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4067 dso_local void @BattleSetup_SetRule(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4070 dso_local void @BattleSetup_SetSide(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4073 dso_local void @BattleSetup_SetMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4076 dso_local void @BattleSetup_Finish() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Train_Run(i32 noundef %0) local_unnamed_addr #4 !dbg !4077 {
    #dbg_value(i32 %0, !4079, !DIExpression(), !4081)
  tail call void @Train_Init(i32 noundef %0) #14, !dbg !4082
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #13, !dbg !4083
  tail call void @Gfx_BeginFrame() #13, !dbg !4084
  tail call void @Pad_Update() #13, !dbg !4086
  tail call void @ColorFade_Update() #13, !dbg !4087
  tail call void @Snd_Update() #13, !dbg !4088
  tail call void @Train_Update() #14, !dbg !4089
  tail call void @Train_Draw() #14, !dbg !4090
  tail call void @ColorFade_Draw() #13, !dbg !4091
  tail call void @Gfx_EndFrame(i32 noundef 1) #13, !dbg !4092
  tail call void @Dma_Flush() #13, !dbg !4093
  tail call void @File_Stub264D90() #13, !dbg !4094
  %2 = tail call i32 @Train_CheckLeave() #14, !dbg !4095
  %3 = icmp eq i32 %2, 0, !dbg !4097
  br i1 %3, label %4, label %7, !dbg !4098

4:                                                ; preds = %1, %4
  tail call void @Train_Input() #14, !dbg !4099
  tail call void @Train_UpdateImage() #14, !dbg !4100
  tail call void @Gfx_BeginFrame() #13, !dbg !4084
  tail call void @Pad_Update() #13, !dbg !4086
  tail call void @ColorFade_Update() #13, !dbg !4087
  tail call void @Snd_Update() #13, !dbg !4088
  tail call void @Train_Update() #14, !dbg !4089
  tail call void @Train_Draw() #14, !dbg !4090
  tail call void @ColorFade_Draw() #13, !dbg !4091
  tail call void @Gfx_EndFrame(i32 noundef 1) #13, !dbg !4092
  tail call void @Dma_Flush() #13, !dbg !4093
  tail call void @File_Stub264D90() #13, !dbg !4094
  %5 = tail call i32 @Train_CheckLeave() #14, !dbg !4095
  %6 = icmp eq i32 %5, 0, !dbg !4101
  br i1 %6, label %4, label %7, !dbg !4102, !llvm.loop !4103

7:                                                ; preds = %4, %1
  %8 = load ptr addrspace(271), ptr @gTrain, align 4, !dbg !4106
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1080, !dbg !4107
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !4108
    #dbg_value(i32 %10, !4080, !DIExpression(), !4081)
  tail call void @Train_Leave() #14, !dbg !4109
  tail call void @Train_Term() #14, !dbg !4110
  tail call void @Dma_ResetBuffers() #13, !dbg !4111
  ret i32 %10, !dbg !4112
}

; Function Attrs: noimplicitfloat
declare !dbg !4113 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4114 dso_local void @Gfx_BeginFrame() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4115 dso_local void @Pad_Update() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4117 dso_local void @ColorFade_Update() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4118 dso_local void @Snd_Update() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4119 dso_local void @ColorFade_Draw() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4120 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4121 dso_local void @Dma_Flush() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4122 dso_local void @File_Stub264D90() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4123 dso_local void @Dma_ResetBuffers() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4124 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4127 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #11

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { inlinehint nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #12 = { nounwind }
attributes #13 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!375, !376, !377, !378, !379, !380, !381}
!llvm.ident = !{!382}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gTrain", scope: !2, file: !90, line: 6, type: !282, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !87, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/build/gen/src/src/menu/menu_h_d.c", directory: "/src")
!4 = !{!5, !23, !26, !27, !19, !37, !54, !55, !70, !12}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "MSaveTrain", file: !7, line: 195, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_i.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MSaveTrain", file: !7, line: 192, size: 28864, elements: !9)
!9 = !{!10, !17}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 193, baseType: !11, size: 28768)
!11 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 28768, elements: !15)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !13, line: 14, baseType: !14)
!13 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!14 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!15 = !{!16}
!16 = !DISubrange(count: 3596)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "trainClear", scope: !8, file: !7, line: 194, baseType: !18, size: 96, offset: 28768)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !21)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !13, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !{!22}
!22 = !DISubrange(count: 3)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !13, line: 18, baseType: !25)
!25 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !29, line: 50, baseType: !30)
!29 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !29, line: 47, size: 160, elements: !31)
!31 = !{!32, !36}
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !30, file: !29, line: 48, baseType: !33, size: 128)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 4)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !30, file: !29, line: 49, baseType: !26, size: 32, offset: 128)
!37 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "TrainLesson", file: !7, line: 71, baseType: !39)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TrainLesson", file: !7, line: 62, size: 128, elements: !40)
!40 = !{!41, !44, !45, !46, !47, !48, !49, !50}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !39, file: !7, line: 63, baseType: !42, size: 16)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !13, line: 16, baseType: !43)
!43 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "pageNum", scope: !39, file: !7, line: 64, baseType: !12, size: 8, offset: 16)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !39, file: !7, line: 65, baseType: !12, size: 8, offset: 24)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "firstPage", scope: !39, file: !7, line: 66, baseType: !19, size: 32, offset: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "voice", scope: !39, file: !7, line: 67, baseType: !19, size: 32, offset: 64)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !39, file: !7, line: 68, baseType: !12, size: 8, offset: 96)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !39, file: !7, line: 69, baseType: !12, size: 8, offset: 104)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !39, file: !7, line: 70, baseType: !51, size: 16, offset: 112)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 16, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 2)
!54 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "TrainLists", file: !7, line: 97, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TrainLists", file: !7, line: 91, size: 47616, elements: !58)
!58 = !{!59, !64, !67, !68, !69}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !57, file: !7, line: 92, baseType: !60, size: 43200)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 43200, elements: !61)
!61 = !{!22, !62, !63}
!62 = !DISubrange(count: 15)
!63 = !DISubrange(count: 30)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "nameLine", scope: !57, file: !7, line: 93, baseType: !65, size: 1440, offset: 43200)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1440, elements: !66)
!66 = !{!22, !62}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "voiceTbl", scope: !57, file: !7, line: 94, baseType: !65, size: 1440, offset: 44640)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "pageCount", scope: !57, file: !7, line: 95, baseType: !65, size: 1440, offset: 46080)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !57, file: !7, line: 96, baseType: !18, size: 96, offset: 47520)
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "MenuProgressTrain", file: !7, line: 181, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MenuProgressTrain", file: !7, line: 173, size: 16352, elements: !73)
!73 = !{!74, !78, !79, !80, !84, !85, !86}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !72, file: !7, line: 174, baseType: !75, size: 16032)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 16032, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 2004)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !72, file: !7, line: 175, baseType: !19, size: 32, offset: 16032)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk7D8", scope: !72, file: !7, line: 176, baseType: !19, size: 32, offset: 16064)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !72, file: !7, line: 177, baseType: !81, size: 160, offset: 16096)
!81 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 160, elements: !82)
!82 = !{!83}
!83 = !DISubrange(count: 5)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk7F0", scope: !72, file: !7, line: 178, baseType: !19, size: 32, offset: 16256)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "tutorial", scope: !72, file: !7, line: 179, baseType: !19, size: 32, offset: 16288)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk7F8", scope: !72, file: !7, line: 180, baseType: !19, size: 32, offset: 16320)
!87 = !{!0, !88, !95, !100, !105, !110, !115, !120, !122, !124, !129, !134, !139, !143, !148, !150, !155, !157, !159, !161, !166, !168, !170, !172, !174, !179, !184, !189, !194, !199, !201, !206, !211, !216, !218, !223, !225, !227, !229, !231, !236, !238, !240, !242, !247, !249, !251, !256, !258, !260, !262, !264, !266, !268, !270, !272, !274, !276, !278, !280}
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !90, line: 76, type: !91, isLocal: true, isDefinition: true)
!90 = !DIFile(filename: "port/build/gen/src/src/menu/menu_h_d.c", directory: "/src")
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 136, elements: !93)
!92 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!93 = !{!94}
!94 = !DISubrange(count: 17)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !90, line: 81, type: !97, isLocal: true, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 152, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 19)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !90, line: 108, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 208, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 26)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !90, line: 110, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 144, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 18)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !90, line: 110, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 184, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 23)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !90, line: 156, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 128, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 16)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !90, line: 158, type: !91, isLocal: true, isDefinition: true)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !90, line: 166, type: !107, isLocal: true, isDefinition: true)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !90, line: 190, type: !126, isLocal: true, isDefinition: true)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 112, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 14)
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(scope: null, file: !90, line: 217, type: !131, isLocal: true, isDefinition: true)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 104, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 13)
!134 = !DIGlobalVariableExpression(var: !135, expr: !DIExpression())
!135 = distinct !DIGlobalVariable(scope: null, file: !90, line: 221, type: !136, isLocal: true, isDefinition: true)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 96, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 12)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !90, line: 234, type: !141, isLocal: true, isDefinition: true)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 120, elements: !142)
!142 = !{!62}
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(scope: null, file: !90, line: 235, type: !145, isLocal: true, isDefinition: true)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 160, elements: !146)
!146 = !{!147}
!147 = !DISubrange(count: 20)
!148 = !DIGlobalVariableExpression(var: !149, expr: !DIExpression())
!149 = distinct !DIGlobalVariable(scope: null, file: !90, line: 237, type: !91, isLocal: true, isDefinition: true)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !90, line: 238, type: !152, isLocal: true, isDefinition: true)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 176, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 22)
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(scope: null, file: !90, line: 262, type: !107, isLocal: true, isDefinition: true)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !90, line: 262, type: !112, isLocal: true, isDefinition: true)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(scope: null, file: !90, line: 271, type: !131, isLocal: true, isDefinition: true)
!161 = !DIGlobalVariableExpression(var: !162, expr: !DIExpression())
!162 = distinct !DIGlobalVariable(scope: null, file: !90, line: 277, type: !163, isLocal: true, isDefinition: true)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 88, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 11)
!166 = !DIGlobalVariableExpression(var: !167, expr: !DIExpression())
!167 = distinct !DIGlobalVariable(scope: null, file: !90, line: 343, type: !91, isLocal: true, isDefinition: true)
!168 = !DIGlobalVariableExpression(var: !169, expr: !DIExpression())
!169 = distinct !DIGlobalVariable(scope: null, file: !90, line: 347, type: !97, isLocal: true, isDefinition: true)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !90, line: 566, type: !141, isLocal: true, isDefinition: true)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !90, line: 588, type: !136, isLocal: true, isDefinition: true)
!174 = !DIGlobalVariableExpression(var: !175, expr: !DIExpression())
!175 = distinct !DIGlobalVariable(scope: null, file: !90, line: 651, type: !176, isLocal: true, isDefinition: true)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 264, elements: !177)
!177 = !{!178}
!178 = !DISubrange(count: 33)
!179 = !DIGlobalVariableExpression(var: !180, expr: !DIExpression())
!180 = distinct !DIGlobalVariable(scope: null, file: !90, line: 653, type: !181, isLocal: true, isDefinition: true)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 328, elements: !182)
!182 = !{!183}
!183 = !DISubrange(count: 41)
!184 = !DIGlobalVariableExpression(var: !185, expr: !DIExpression())
!185 = distinct !DIGlobalVariable(scope: null, file: !90, line: 670, type: !186, isLocal: true, isDefinition: true)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 400, elements: !187)
!187 = !{!188}
!188 = !DISubrange(count: 50)
!189 = !DIGlobalVariableExpression(var: !190, expr: !DIExpression())
!190 = distinct !DIGlobalVariable(scope: null, file: !90, line: 675, type: !191, isLocal: true, isDefinition: true)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 360, elements: !192)
!192 = !{!193}
!193 = !DISubrange(count: 45)
!194 = !DIGlobalVariableExpression(var: !195, expr: !DIExpression())
!195 = distinct !DIGlobalVariable(scope: null, file: !90, line: 678, type: !196, isLocal: true, isDefinition: true)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 408, elements: !197)
!197 = !{!198}
!198 = !DISubrange(count: 51)
!199 = !DIGlobalVariableExpression(var: !200, expr: !DIExpression())
!200 = distinct !DIGlobalVariable(scope: null, file: !90, line: 680, type: !191, isLocal: true, isDefinition: true)
!201 = !DIGlobalVariableExpression(var: !202, expr: !DIExpression())
!202 = distinct !DIGlobalVariable(scope: null, file: !90, line: 684, type: !203, isLocal: true, isDefinition: true)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 336, elements: !204)
!204 = !{!205}
!205 = !DISubrange(count: 42)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !90, line: 691, type: !208, isLocal: true, isDefinition: true)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 384, elements: !209)
!209 = !{!210}
!210 = !DISubrange(count: 48)
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(scope: null, file: !90, line: 693, type: !213, isLocal: true, isDefinition: true)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 312, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 39)
!216 = !DIGlobalVariableExpression(var: !217, expr: !DIExpression())
!217 = distinct !DIGlobalVariable(scope: null, file: !90, line: 694, type: !181, isLocal: true, isDefinition: true)
!218 = !DIGlobalVariableExpression(var: !219, expr: !DIExpression())
!219 = distinct !DIGlobalVariable(scope: null, file: !90, line: 695, type: !220, isLocal: true, isDefinition: true)
!220 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 296, elements: !221)
!221 = !{!222}
!222 = !DISubrange(count: 37)
!223 = !DIGlobalVariableExpression(var: !224, expr: !DIExpression())
!224 = distinct !DIGlobalVariable(scope: null, file: !90, line: 696, type: !220, isLocal: true, isDefinition: true)
!225 = !DIGlobalVariableExpression(var: !226, expr: !DIExpression())
!226 = distinct !DIGlobalVariable(scope: null, file: !90, line: 697, type: !181, isLocal: true, isDefinition: true)
!227 = !DIGlobalVariableExpression(var: !228, expr: !DIExpression())
!228 = distinct !DIGlobalVariable(scope: null, file: !90, line: 698, type: !203, isLocal: true, isDefinition: true)
!229 = !DIGlobalVariableExpression(var: !230, expr: !DIExpression())
!230 = distinct !DIGlobalVariable(scope: null, file: !90, line: 699, type: !203, isLocal: true, isDefinition: true)
!231 = !DIGlobalVariableExpression(var: !232, expr: !DIExpression())
!232 = distinct !DIGlobalVariable(scope: null, file: !90, line: 700, type: !233, isLocal: true, isDefinition: true)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 352, elements: !234)
!234 = !{!235}
!235 = !DISubrange(count: 44)
!236 = !DIGlobalVariableExpression(var: !237, expr: !DIExpression())
!237 = distinct !DIGlobalVariable(scope: null, file: !90, line: 707, type: !186, isLocal: true, isDefinition: true)
!238 = !DIGlobalVariableExpression(var: !239, expr: !DIExpression())
!239 = distinct !DIGlobalVariable(scope: null, file: !90, line: 708, type: !208, isLocal: true, isDefinition: true)
!240 = !DIGlobalVariableExpression(var: !241, expr: !DIExpression())
!241 = distinct !DIGlobalVariable(scope: null, file: !90, line: 709, type: !203, isLocal: true, isDefinition: true)
!242 = !DIGlobalVariableExpression(var: !243, expr: !DIExpression())
!243 = distinct !DIGlobalVariable(scope: null, file: !90, line: 711, type: !244, isLocal: true, isDefinition: true)
!244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 376, elements: !245)
!245 = !{!246}
!246 = !DISubrange(count: 47)
!247 = !DIGlobalVariableExpression(var: !248, expr: !DIExpression())
!248 = distinct !DIGlobalVariable(scope: null, file: !90, line: 773, type: !136, isLocal: true, isDefinition: true)
!249 = !DIGlobalVariableExpression(var: !250, expr: !DIExpression())
!250 = distinct !DIGlobalVariable(scope: null, file: !90, line: 781, type: !126, isLocal: true, isDefinition: true)
!251 = !DIGlobalVariableExpression(var: !252, expr: !DIExpression())
!252 = distinct !DIGlobalVariable(scope: null, file: !90, line: 789, type: !253, isLocal: true, isDefinition: true)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 64, elements: !254)
!254 = !{!255}
!255 = !DISubrange(count: 8)
!256 = !DIGlobalVariableExpression(var: !257, expr: !DIExpression())
!257 = distinct !DIGlobalVariable(scope: null, file: !90, line: 972, type: !136, isLocal: true, isDefinition: true)
!258 = !DIGlobalVariableExpression(var: !259, expr: !DIExpression())
!259 = distinct !DIGlobalVariable(scope: null, file: !90, line: 978, type: !136, isLocal: true, isDefinition: true)
!260 = !DIGlobalVariableExpression(var: !261, expr: !DIExpression())
!261 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1005, type: !91, isLocal: true, isDefinition: true)
!262 = !DIGlobalVariableExpression(var: !263, expr: !DIExpression())
!263 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1013, type: !117, isLocal: true, isDefinition: true)
!264 = !DIGlobalVariableExpression(var: !265, expr: !DIExpression())
!265 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1031, type: !117, isLocal: true, isDefinition: true)
!266 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression())
!267 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1040, type: !107, isLocal: true, isDefinition: true)
!268 = !DIGlobalVariableExpression(var: !269, expr: !DIExpression())
!269 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1054, type: !126, isLocal: true, isDefinition: true)
!270 = !DIGlobalVariableExpression(var: !271, expr: !DIExpression())
!271 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1073, type: !163, isLocal: true, isDefinition: true)
!272 = !DIGlobalVariableExpression(var: !273, expr: !DIExpression())
!273 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1100, type: !141, isLocal: true, isDefinition: true)
!274 = !DIGlobalVariableExpression(var: !275, expr: !DIExpression())
!275 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1105, type: !126, isLocal: true, isDefinition: true)
!276 = !DIGlobalVariableExpression(var: !277, expr: !DIExpression())
!277 = distinct !DIGlobalVariable(scope: null, file: !90, line: 1153, type: !131, isLocal: true, isDefinition: true)
!278 = !DIGlobalVariableExpression(var: !279, expr: !DIExpression())
!279 = distinct !DIGlobalVariable(scope: null, file: !90, line: 68, type: !136, isLocal: true, isDefinition: true)
!280 = !DIGlobalVariableExpression(var: !281, expr: !DIExpression())
!281 = distinct !DIGlobalVariable(scope: null, file: !90, line: 70, type: !131, isLocal: true, isDefinition: true)
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !283, size: 32)
!283 = !DIDerivedType(tag: DW_TAG_typedef, name: "Train", file: !7, line: 150, baseType: !284)
!284 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Train", file: !7, line: 107, size: 57088, elements: !285)
!285 = !{!286, !287, !288, !306, !307, !309, !317, !326, !330, !331, !333, !334, !335, !336, !339, !340, !341, !342, !343, !344, !345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362, !371, !372, !373, !374}
!286 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !284, file: !7, line: 108, baseType: !23, size: 32)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !284, file: !7, line: 109, baseType: !23, size: 32, offset: 32)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !284, file: !7, line: 110, baseType: !289, size: 352, offset: 64)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !290, size: 352, elements: !304)
!290 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !29, line: 27, baseType: !291)
!291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !29, line: 20, size: 352, elements: !292)
!292 = !{!293, !294, !297, !298, !299, !300}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !291, file: !29, line: 21, baseType: !26, size: 32)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !291, file: !29, line: 22, baseType: !295, size: 32, offset: 32)
!295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !296, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !291, file: !29, line: 23, baseType: !24, size: 32, offset: 64)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !291, file: !29, line: 24, baseType: !24, size: 32, offset: 96)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !291, file: !29, line: 25, baseType: !24, size: 32, offset: 128)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !291, file: !29, line: 26, baseType: !301, size: 192, offset: 160)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !302)
!302 = !{!303}
!303 = !DISubrange(count: 6)
!304 = !{!305}
!305 = !DISubrange(count: 1)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !284, file: !7, line: 111, baseType: !296, size: 32, offset: 416)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !284, file: !7, line: 112, baseType: !308, size: 1536, offset: 448)
!308 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 1536, elements: !209)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "guide", scope: !284, file: !7, line: 113, baseType: !310, size: 192, offset: 1984)
!310 = !DIDerivedType(tag: DW_TAG_typedef, name: "TrainGuide", file: !7, line: 105, baseType: !311)
!311 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TrainGuide", file: !7, line: 101, size: 192, elements: !312)
!312 = !{!313, !315, !316}
!313 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !311, file: !7, line: 102, baseType: !314, size: 64)
!314 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !52)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !311, file: !7, line: 103, baseType: !314, size: 64, offset: 64)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !311, file: !7, line: 104, baseType: !314, size: 64, offset: 128)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !284, file: !7, line: 114, baseType: !318, size: 5600, offset: 2176)
!318 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 5600, elements: !82)
!319 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !29, line: 270, baseType: !320)
!320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !29, line: 268, size: 1120, elements: !321)
!321 = !{!322}
!322 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !320, file: !29, line: 269, baseType: !323, size: 1120)
!323 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 1120, elements: !324)
!324 = !{!325}
!325 = !DISubrange(count: 140)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "unk3CC", scope: !284, file: !7, line: 115, baseType: !327, size: 480, offset: 7776)
!327 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 480, elements: !328)
!328 = !{!329}
!329 = !DISubrange(count: 60)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !284, file: !7, line: 116, baseType: !314, size: 64, offset: 8256)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !284, file: !7, line: 117, baseType: !332, size: 64, offset: 8320)
!332 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 64, elements: !52)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "subtitlesA", scope: !284, file: !7, line: 118, baseType: !296, size: 32, offset: 8384)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "subtitlesB", scope: !284, file: !7, line: 119, baseType: !296, size: 32, offset: 8416)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !284, file: !7, line: 120, baseType: !296, size: 32, offset: 8448)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "cloud", scope: !284, file: !7, line: 121, baseType: !337, size: 32, offset: 8480)
!337 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !13, line: 21, baseType: !338)
!338 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "imageFile", scope: !284, file: !7, line: 122, baseType: !296, size: 32, offset: 8512)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "imageRes", scope: !284, file: !7, line: 123, baseType: !27, size: 32, offset: 8544)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "unk430", scope: !284, file: !7, line: 124, baseType: !296, size: 32, offset: 8576)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "pageText", scope: !284, file: !7, line: 125, baseType: !296, size: 32, offset: 8608)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !284, file: !7, line: 126, baseType: !19, size: 32, offset: 8640)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !284, file: !7, line: 127, baseType: !19, size: 32, offset: 8672)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !284, file: !7, line: 128, baseType: !19, size: 32, offset: 8704)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "sel", scope: !284, file: !7, line: 129, baseType: !314, size: 64, offset: 8736)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "saved", scope: !284, file: !7, line: 130, baseType: !18, size: 96, offset: 8800)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !284, file: !7, line: 131, baseType: !19, size: 32, offset: 8896)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !284, file: !7, line: 132, baseType: !19, size: 32, offset: 8928)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !284, file: !7, line: 133, baseType: !19, size: 32, offset: 8960)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "extra", scope: !284, file: !7, line: 134, baseType: !19, size: 32, offset: 8992)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "extra2", scope: !284, file: !7, line: 135, baseType: !19, size: 32, offset: 9024)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "unk46C", scope: !284, file: !7, line: 136, baseType: !19, size: 32, offset: 9056)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !284, file: !7, line: 137, baseType: !19, size: 32, offset: 9088)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "imageAlpha", scope: !284, file: !7, line: 138, baseType: !337, size: 32, offset: 9120)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !284, file: !7, line: 139, baseType: !19, size: 32, offset: 9152)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !284, file: !7, line: 140, baseType: !60, size: 43200, offset: 9184)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "nameLine", scope: !284, file: !7, line: 141, baseType: !65, size: 1440, offset: 52384)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "voiceTbl", scope: !284, file: !7, line: 142, baseType: !65, size: 1440, offset: 53824)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "pageCount", scope: !284, file: !7, line: 143, baseType: !65, size: 1440, offset: 55264)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !284, file: !7, line: 144, baseType: !18, size: 96, offset: 56704)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "tbl", scope: !284, file: !7, line: 145, baseType: !363, size: 160, offset: 56800)
!363 = !DIDerivedType(tag: DW_TAG_typedef, name: "TrainTbl", file: !7, line: 88, baseType: !364)
!364 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TrainTbl", file: !7, line: 82, size: 160, elements: !365)
!365 = !{!366, !367, !368, !369, !370}
!366 = !DIDerivedType(tag: DW_TAG_member, name: "lessons", scope: !364, file: !7, line: 83, baseType: !37, size: 32)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "skip", scope: !364, file: !7, line: 84, baseType: !54, size: 32, offset: 32)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "skipNum", scope: !364, file: !7, line: 85, baseType: !24, size: 32, offset: 64)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "noImage", scope: !364, file: !7, line: 86, baseType: !54, size: 32, offset: 96)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "noImageNum", scope: !364, file: !7, line: 87, baseType: !24, size: 32, offset: 128)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "clipX", scope: !284, file: !7, line: 146, baseType: !19, size: 32, offset: 56960)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "clipY", scope: !284, file: !7, line: 147, baseType: !19, size: 32, offset: 56992)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "pageNum", scope: !284, file: !7, line: 148, baseType: !19, size: 32, offset: 57024)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "unk1BDC", scope: !284, file: !7, line: 149, baseType: !19, size: 32, offset: 57056)
!375 = !{i32 7, !"Dwarf Version", i32 4}
!376 = !{i32 2, !"Debug Info Version", i32 3}
!377 = !{i32 1, !"wchar_size", i32 2}
!378 = !{i32 8, !"PIC Level", i32 2}
!379 = !{i32 7, !"uwtable", i32 2}
!380 = !{i32 1, !"MaxTLSAlign", i32 65536}
!381 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!382 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!383 = distinct !DISubprogram(name: "Train_IsCleared", scope: !90, file: !90, line: 16, type: !384, scopeLine: 16, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !386, keyInstructions: true)
!384 = !DISubroutineType(types: !385)
!385 = !{!19, !19, !19}
!386 = !{!387, !388}
!387 = !DILocalVariable(name: "class", arg: 1, scope: !383, file: !90, line: 16, type: !19)
!388 = !DILocalVariable(name: "lesson", arg: 2, scope: !383, file: !90, line: 16, type: !19)
!389 = !DILocation(line: 0, scope: !383)
!390 = !DILocation(line: 17, column: 43, scope: !383)
!391 = !DILocation(line: 17, column: 55, scope: !383)
!392 = !DILocation(line: 17, column: 12, scope: !383)
!393 = !DILocation(line: 17, column: 78, scope: !383)
!394 = !DILocation(line: 17, column: 73, scope: !383, atomGroup: 1, atomRank: 2)
!395 = !DILocation(line: 17, column: 5, scope: !383, atomGroup: 1, atomRank: 1)
!396 = distinct !DISubprogram(name: "Train_IsClassCleared", scope: !90, file: !90, line: 21, type: !397, scopeLine: 21, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !399, keyInstructions: true)
!397 = !DISubroutineType(types: !398)
!398 = !{!19, !19}
!399 = !{!400, !401, !402}
!400 = !DILocalVariable(name: "class", arg: 1, scope: !396, file: !90, line: 21, type: !19)
!401 = !DILocalVariable(name: "n", scope: !396, file: !90, line: 22, type: !19)
!402 = !DILocalVariable(name: "i", scope: !396, file: !90, line: 23, type: !19)
!403 = !DILocation(line: 0, scope: !396)
!404 = !DILocation(line: 25, column: 15, scope: !405, atomGroup: 1, atomRank: 1)
!405 = distinct !DILexicalBlock(scope: !396, file: !90, line: 25, column: 9)
!406 = !DILocation(line: 0, scope: !405)
!407 = !DILocation(line: 34, column: 19, scope: !408, atomGroup: 140, atomRank: 1)
!408 = distinct !DILexicalBlock(scope: !396, file: !90, line: 34, column: 5)
!409 = !DILocation(line: 34, column: 5, scope: !396, atomGroup: 141, atomRank: 1)
!410 = !DILocation(line: 34, column: 25, scope: !408, atomGroup: 13, atomRank: 2)
!411 = !DILocation(line: 34, column: 19, scope: !408, atomGroup: 9, atomRank: 1)
!412 = !DILocation(line: 34, column: 5, scope: !396, atomGroup: 10, atomRank: 1)
!413 = distinct !{!413, !414, !415}
!414 = !DILocation(line: 34, column: 5, scope: !396)
!415 = !DILocation(line: 38, column: 5, scope: !396)
!416 = !DILocation(line: 0, scope: !383, inlinedAt: !417)
!417 = distinct !DILocation(line: 35, column: 14, scope: !418)
!418 = distinct !DILexicalBlock(scope: !419, file: !90, line: 35, column: 13)
!419 = distinct !DILexicalBlock(scope: !408, file: !90, line: 34, column: 29)
!420 = !DILocation(line: 17, column: 78, scope: !383, inlinedAt: !417)
!421 = !DILocation(line: 17, column: 73, scope: !383, inlinedAt: !417, atomGroup: 1, atomRank: 2)
!422 = !DILocation(line: 35, column: 14, scope: !418, atomGroup: 11, atomRank: 2)
!423 = !DILocation(line: 35, column: 13, scope: !418, atomGroup: 11, atomRank: 1)
!424 = !DILocation(line: 40, column: 1, scope: !396, atomGroup: 16, atomRank: 1)
!425 = distinct !DISubprogram(name: "Train_IsAllCleared", scope: !90, file: !90, line: 43, type: !426, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!426 = !DISubroutineType(types: !427)
!427 = !{!19}
!428 = !DILocation(line: 0, scope: !396, inlinedAt: !429)
!429 = distinct !DILocation(line: 44, column: 9, scope: !430)
!430 = distinct !DILexicalBlock(scope: !425, file: !90, line: 44, column: 9)
!431 = !DILocation(line: 0, scope: !405, inlinedAt: !429)
!432 = !DILocation(line: 34, column: 19, scope: !408, inlinedAt: !429, atomGroup: 140, atomRank: 1)
!433 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !429, atomGroup: 141, atomRank: 1)
!434 = !DILocation(line: 34, column: 25, scope: !408, inlinedAt: !429, atomGroup: 13, atomRank: 2)
!435 = !DILocation(line: 34, column: 19, scope: !408, inlinedAt: !429, atomGroup: 9, atomRank: 1)
!436 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !429, atomGroup: 10, atomRank: 1)
!437 = distinct !{!437, !438, !439}
!438 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !429)
!439 = !DILocation(line: 38, column: 5, scope: !396, inlinedAt: !429)
!440 = !DILocation(line: 0, scope: !383, inlinedAt: !441)
!441 = distinct !DILocation(line: 35, column: 14, scope: !418, inlinedAt: !429)
!442 = !DILocation(line: 17, column: 78, scope: !383, inlinedAt: !441)
!443 = !DILocation(line: 17, column: 73, scope: !383, inlinedAt: !441, atomGroup: 1, atomRank: 2)
!444 = !DILocation(line: 35, column: 14, scope: !418, inlinedAt: !429, atomGroup: 11, atomRank: 2)
!445 = !DILocation(line: 35, column: 13, scope: !418, inlinedAt: !429, atomGroup: 11, atomRank: 1)
!446 = !DILocation(line: 0, scope: !396, inlinedAt: !447)
!447 = distinct !DILocation(line: 44, column: 36, scope: !430)
!448 = !DILocation(line: 0, scope: !405, inlinedAt: !447)
!449 = !DILocation(line: 34, column: 19, scope: !408, inlinedAt: !447, atomGroup: 140, atomRank: 1)
!450 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !447, atomGroup: 141, atomRank: 1)
!451 = !DILocation(line: 34, column: 25, scope: !408, inlinedAt: !447, atomGroup: 13, atomRank: 2)
!452 = !DILocation(line: 34, column: 19, scope: !408, inlinedAt: !447, atomGroup: 9, atomRank: 1)
!453 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !447, atomGroup: 10, atomRank: 1)
!454 = distinct !{!454, !455, !456}
!455 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !447)
!456 = !DILocation(line: 38, column: 5, scope: !396, inlinedAt: !447)
!457 = !DILocation(line: 0, scope: !383, inlinedAt: !458)
!458 = distinct !DILocation(line: 35, column: 14, scope: !418, inlinedAt: !447)
!459 = !DILocation(line: 17, column: 78, scope: !383, inlinedAt: !458)
!460 = !DILocation(line: 17, column: 73, scope: !383, inlinedAt: !458, atomGroup: 1, atomRank: 2)
!461 = !DILocation(line: 35, column: 14, scope: !418, inlinedAt: !447, atomGroup: 11, atomRank: 2)
!462 = !DILocation(line: 35, column: 13, scope: !418, inlinedAt: !447, atomGroup: 11, atomRank: 1)
!463 = !DILocation(line: 0, scope: !396, inlinedAt: !464)
!464 = distinct !DILocation(line: 44, column: 63, scope: !430)
!465 = !DILocation(line: 0, scope: !405, inlinedAt: !464)
!466 = !DILocation(line: 34, column: 19, scope: !408, inlinedAt: !464, atomGroup: 140, atomRank: 1)
!467 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !464, atomGroup: 141, atomRank: 1)
!468 = !DILocation(line: 34, column: 25, scope: !408, inlinedAt: !464, atomGroup: 13, atomRank: 2)
!469 = !DILocation(line: 34, column: 19, scope: !408, inlinedAt: !464, atomGroup: 9, atomRank: 1)
!470 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !464, atomGroup: 10, atomRank: 1)
!471 = distinct !{!471, !472, !473}
!472 = !DILocation(line: 34, column: 5, scope: !396, inlinedAt: !464)
!473 = !DILocation(line: 38, column: 5, scope: !396, inlinedAt: !464)
!474 = !DILocation(line: 0, scope: !383, inlinedAt: !475)
!475 = distinct !DILocation(line: 35, column: 14, scope: !418, inlinedAt: !464)
!476 = !DILocation(line: 17, column: 78, scope: !383, inlinedAt: !475)
!477 = !DILocation(line: 17, column: 73, scope: !383, inlinedAt: !475, atomGroup: 1, atomRank: 2)
!478 = !DILocation(line: 35, column: 14, scope: !418, inlinedAt: !464, atomGroup: 11, atomRank: 2)
!479 = !DILocation(line: 35, column: 13, scope: !418, inlinedAt: !464, atomGroup: 11, atomRank: 1)
!480 = !DILocation(line: 0, scope: !425)
!481 = !DILocation(line: 48, column: 1, scope: !425, atomGroup: 6, atomRank: 1)
!482 = distinct !DISubprogram(name: "Train_CopyCursor", scope: !90, file: !90, line: 51, type: !483, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !486, keyInstructions: true)
!483 = !DISubroutineType(types: !484)
!484 = !{null, !485, !485}
!485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!486 = !{!487, !488, !489}
!487 = !DILocalVariable(name: "dst", arg: 1, scope: !482, file: !90, line: 51, type: !485)
!488 = !DILocalVariable(name: "src", arg: 2, scope: !482, file: !90, line: 51, type: !485)
!489 = !DILocalVariable(name: "i", scope: !482, file: !90, line: 52, type: !19)
!490 = !DILocation(line: 0, scope: !482)
!491 = !DILocation(line: 55, column: 18, scope: !492, atomGroup: 4, atomRank: 2)
!492 = distinct !DILexicalBlock(scope: !493, file: !90, line: 54, column: 29)
!493 = distinct !DILexicalBlock(scope: !482, file: !90, line: 54, column: 5)
!494 = !DILocation(line: 55, column: 16, scope: !492, atomGroup: 4, atomRank: 1)
!495 = !DILocation(line: 55, column: 18, scope: !492)
!496 = !DILocation(line: 55, column: 18, scope: !492, atomGroup: 148, atomRank: 2)
!497 = !DILocation(line: 55, column: 9, scope: !492)
!498 = !DILocation(line: 55, column: 16, scope: !492, atomGroup: 148, atomRank: 1)
!499 = !DILocation(line: 55, column: 18, scope: !492, atomGroup: 152, atomRank: 2)
!500 = !DILocation(line: 55, column: 16, scope: !492, atomGroup: 152, atomRank: 1)
!501 = !DILocation(line: 55, column: 18, scope: !492, atomGroup: 156, atomRank: 2)
!502 = !DILocation(line: 55, column: 16, scope: !492, atomGroup: 156, atomRank: 1)
!503 = !DILocation(line: 55, column: 18, scope: !492, atomGroup: 160, atomRank: 2)
!504 = !DILocation(line: 55, column: 16, scope: !492, atomGroup: 160, atomRank: 1)
!505 = !DILocation(line: 57, column: 1, scope: !482, atomGroup: 7, atomRank: 1)
!506 = distinct !DISubprogram(name: "Train_PlateGoto", scope: !90, file: !90, line: 75, type: !507, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !509, keyInstructions: true)
!507 = !DISubroutineType(types: !508)
!508 = !{null, !19, !19}
!509 = !{!510, !511}
!510 = !DILocalVariable(name: "plate", arg: 1, scope: !506, file: !90, line: 75, type: !19)
!511 = !DILocalVariable(name: "on", arg: 2, scope: !506, file: !90, line: 75, type: !19)
!512 = distinct !DIAssignID()
!513 = !DILocalVariable(name: "ref", scope: !514, file: !90, line: 61, type: !528)
!514 = distinct !DISubprogram(name: "Train_ClipGoto", scope: !90, file: !90, line: 60, type: !515, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !518, keyInstructions: true)
!515 = !DISubroutineType(types: !516)
!516 = !{null, !517, !19, !19}
!517 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 64)
!518 = !{!519, !520, !521, !513, !522, !526}
!519 = !DILocalVariable(name: "fmt", arg: 1, scope: !514, file: !90, line: 60, type: !517)
!520 = !DILocalVariable(name: "n", arg: 2, scope: !514, file: !90, line: 60, type: !19)
!521 = !DILocalVariable(name: "on", arg: 3, scope: !514, file: !90, line: 60, type: !19)
!522 = !DILocalVariable(name: "name", scope: !514, file: !90, line: 62, type: !523)
!523 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 2048, elements: !524)
!524 = !{!525}
!525 = !DISubrange(count: 256)
!526 = !DILocalVariable(name: "flash", scope: !514, file: !90, line: 63, type: !527)
!527 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 32)
!528 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !29, line: 35, baseType: !529)
!529 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !29, line: 32, size: 64, elements: !530)
!530 = !{!531, !532}
!531 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !529, file: !29, line: 33, baseType: !19, size: 32)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !529, file: !29, line: 34, baseType: !19, size: 32, offset: 32)
!533 = !DILocation(line: 0, scope: !514, inlinedAt: !534)
!534 = distinct !DILocation(line: 76, column: 5, scope: !506)
!535 = distinct !DIAssignID()
!536 = !DILocation(line: 0, scope: !506)
!537 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !534)
!538 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !534)
!539 = !DILocation(line: 63, column: 38, scope: !514, inlinedAt: !534)
!540 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !534)
!541 = !DILocation(line: 65, column: 26, scope: !514, inlinedAt: !534)
!542 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !534)
!543 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !534)
!544 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !534)
!545 = !DILocation(line: 67, column: 9, scope: !546, inlinedAt: !534, atomGroup: 2, atomRank: 2)
!546 = distinct !DILexicalBlock(scope: !514, file: !90, line: 67, column: 9)
!547 = !DILocation(line: 0, scope: !546, inlinedAt: !534)
!548 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !534)
!549 = !DILocation(line: 77, column: 1, scope: !506, atomGroup: 1, atomRank: 1)
!550 = distinct !DISubprogram(name: "Train_Plate2Goto", scope: !90, file: !90, line: 80, type: !507, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !551, keyInstructions: true)
!551 = !{!552, !553}
!552 = !DILocalVariable(name: "plate", arg: 1, scope: !550, file: !90, line: 80, type: !19)
!553 = !DILocalVariable(name: "on", arg: 2, scope: !550, file: !90, line: 80, type: !19)
!554 = distinct !DIAssignID()
!555 = !DILocation(line: 0, scope: !514, inlinedAt: !556)
!556 = distinct !DILocation(line: 81, column: 5, scope: !550)
!557 = distinct !DIAssignID()
!558 = !DILocation(line: 0, scope: !550)
!559 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !556)
!560 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !556)
!561 = !DILocation(line: 63, column: 38, scope: !514, inlinedAt: !556)
!562 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !556)
!563 = !DILocation(line: 65, column: 26, scope: !514, inlinedAt: !556)
!564 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !556)
!565 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !556)
!566 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !556)
!567 = !DILocation(line: 67, column: 9, scope: !546, inlinedAt: !556, atomGroup: 2, atomRank: 2)
!568 = !DILocation(line: 0, scope: !546, inlinedAt: !556)
!569 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !556)
!570 = !DILocation(line: 82, column: 1, scope: !550, atomGroup: 1, atomRank: 1)
!571 = distinct !DISubprogram(name: "Train_CursorGoto", scope: !90, file: !90, line: 85, type: !572, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !574, keyInstructions: true)
!572 = !DISubroutineType(types: !573)
!573 = !{null, !19}
!574 = !{!575}
!575 = !DILocalVariable(name: "on", arg: 1, scope: !571, file: !90, line: 85, type: !19)
!576 = distinct !DIAssignID()
!577 = !DILocation(line: 0, scope: !514, inlinedAt: !578)
!578 = distinct !DILocation(line: 81, column: 5, scope: !550, inlinedAt: !579)
!579 = distinct !DILocation(line: 92, column: 9, scope: !580)
!580 = distinct !DILexicalBlock(scope: !571, file: !90, line: 86, column: 28)
!581 = distinct !DIAssignID()
!582 = distinct !DIAssignID()
!583 = !DILocation(line: 0, scope: !514, inlinedAt: !584)
!584 = distinct !DILocation(line: 76, column: 5, scope: !506, inlinedAt: !585)
!585 = distinct !DILocation(line: 89, column: 9, scope: !580)
!586 = distinct !DIAssignID()
!587 = !DILocation(line: 0, scope: !571)
!588 = !DILocation(line: 86, column: 13, scope: !571)
!589 = !DILocation(line: 86, column: 21, scope: !571)
!590 = !DILocation(line: 86, column: 21, scope: !571, atomGroup: 1, atomRank: 2)
!591 = !DILocation(line: 86, column: 5, scope: !571, atomGroup: 1, atomRank: 1)
!592 = !DILocation(line: 89, column: 33, scope: !580)
!593 = !DILocation(line: 89, column: 25, scope: !580)
!594 = !DILocation(line: 0, scope: !506, inlinedAt: !585)
!595 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !584)
!596 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !584)
!597 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !584)
!598 = !DILocation(line: 65, column: 26, scope: !514, inlinedAt: !584)
!599 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !584)
!600 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !584)
!601 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !584)
!602 = !DILocation(line: 67, column: 9, scope: !546, inlinedAt: !584, atomGroup: 2, atomRank: 2)
!603 = !DILocation(line: 0, scope: !546, inlinedAt: !584)
!604 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !584)
!605 = !DILocation(line: 90, column: 9, scope: !580, atomGroup: 2, atomRank: 1)
!606 = !DILocation(line: 92, column: 34, scope: !580)
!607 = !DILocation(line: 92, column: 40, scope: !580)
!608 = !DILocation(line: 92, column: 26, scope: !580)
!609 = !DILocation(line: 0, scope: !550, inlinedAt: !579)
!610 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !578)
!611 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !578)
!612 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !578)
!613 = !DILocation(line: 65, column: 26, scope: !514, inlinedAt: !578)
!614 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !578)
!615 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !578)
!616 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !578)
!617 = !DILocation(line: 67, column: 9, scope: !546, inlinedAt: !578, atomGroup: 2, atomRank: 2)
!618 = !DILocation(line: 0, scope: !546, inlinedAt: !578)
!619 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !578)
!620 = !DILocation(line: 93, column: 9, scope: !580, atomGroup: 3, atomRank: 1)
!621 = !DILocation(line: 99, column: 1, scope: !571, atomGroup: 5, atomRank: 1)
!622 = distinct !DISubprogram(name: "Train_DrawClearIcon", scope: !90, file: !90, line: 102, type: !623, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !625, keyInstructions: true)
!623 = !DISubroutineType(types: !624)
!624 = !{null}
!625 = !{!626, !627}
!626 = !DILocalVariable(name: "ref", scope: !622, file: !90, line: 103, type: !528)
!627 = !DILocalVariable(name: "flash", scope: !622, file: !90, line: 104, type: !527)
!628 = distinct !DIAssignID()
!629 = !DILocation(line: 0, scope: !622)
!630 = !DILocation(line: 103, column: 5, scope: !622)
!631 = !DILocation(line: 104, column: 38, scope: !622)
!632 = !DILocation(line: 104, column: 46, scope: !622)
!633 = !DILocation(line: 106, column: 17, scope: !634)
!634 = distinct !DILexicalBlock(scope: !622, file: !90, line: 106, column: 9)
!635 = !DILocation(line: 106, column: 28, scope: !634, atomGroup: 2, atomRank: 1)
!636 = !DILocation(line: 107, column: 29, scope: !637)
!637 = distinct !DILexicalBlock(scope: !638, file: !90, line: 107, column: 13)
!638 = distinct !DILexicalBlock(scope: !634, file: !90, line: 106, column: 51)
!639 = !DILocation(line: 107, column: 53, scope: !637)
!640 = !DILocation(line: 107, column: 67, scope: !637)
!641 = !DILocation(line: 107, column: 57, scope: !637)
!642 = !DILocation(line: 0, scope: !383, inlinedAt: !643)
!643 = distinct !DILocation(line: 107, column: 13, scope: !637)
!644 = !DILocation(line: 17, column: 43, scope: !383, inlinedAt: !643)
!645 = !DILocation(line: 17, column: 55, scope: !383, inlinedAt: !643)
!646 = !DILocation(line: 17, column: 12, scope: !383, inlinedAt: !643)
!647 = !DILocation(line: 17, column: 78, scope: !383, inlinedAt: !643)
!648 = !DILocation(line: 17, column: 73, scope: !383, inlinedAt: !643, atomGroup: 1, atomRank: 2)
!649 = !DILocation(line: 107, column: 13, scope: !637, atomGroup: 4, atomRank: 2)
!650 = !DILocation(line: 0, scope: !637)
!651 = !DILocation(line: 107, column: 13, scope: !637, atomGroup: 4, atomRank: 1)
!652 = !DILocation(line: 111, column: 13, scope: !653)
!653 = distinct !DILexicalBlock(scope: !637, file: !90, line: 107, column: 73)
!654 = !DILocation(line: 112, column: 9, scope: !653)
!655 = !DILocation(line: 116, column: 13, scope: !656)
!656 = distinct !DILexicalBlock(scope: !637, file: !90, line: 112, column: 16)
!657 = !DILocation(line: 119, column: 25, scope: !658)
!658 = distinct !DILexicalBlock(scope: !659, file: !90, line: 118, column: 58)
!659 = distinct !DILexicalBlock(scope: !634, file: !90, line: 118, column: 16)
!660 = !DILocation(line: 119, column: 9, scope: !658)
!661 = !DILocation(line: 120, column: 9, scope: !658)
!662 = !DILocation(line: 121, column: 9, scope: !658)
!663 = !DILocation(line: 122, column: 9, scope: !658)
!664 = !DILocation(line: 123, column: 5, scope: !658)
!665 = !DILocation(line: 124, column: 1, scope: !622)
!666 = !DILocation(line: 124, column: 1, scope: !622, atomGroup: 7, atomRank: 1)
!667 = !DISubprogram(name: "Flash_FindLabel", scope: !29, file: !29, line: 105, type: !668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!668 = !DISubroutineType(types: !669)
!669 = !{null, !670, !517, !517, !671}
!670 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !290, size: 64)
!671 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !528, size: 64)
!672 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !29, file: !29, line: 107, type: !673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!673 = !DISubroutineType(types: !674)
!674 = !{null, !670, !671, !19, !19}
!675 = distinct !DISubprogram(name: "Train_DrawPlates", scope: !90, file: !90, line: 135, type: !623, scopeLine: 135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !676, keyInstructions: true)
!676 = !{!677, !678, !679, !688, !689, !690}
!677 = !DILocalVariable(name: "ref", scope: !675, file: !90, line: 136, type: !528)
!678 = !DILocalVariable(name: "name", scope: !675, file: !90, line: 137, type: !523)
!679 = !DILocalVariable(name: "uv", scope: !675, file: !90, line: 138, type: !680)
!680 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !29, line: 44, baseType: !681)
!681 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !29, line: 38, size: 160, elements: !682)
!682 = !{!683, !684, !685, !686, !687}
!683 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !681, file: !29, line: 39, baseType: !19, size: 32)
!684 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !681, file: !29, line: 40, baseType: !19, size: 32, offset: 32)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !681, file: !29, line: 41, baseType: !19, size: 32, offset: 64)
!686 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !681, file: !29, line: 42, baseType: !19, size: 32, offset: 96)
!687 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !681, file: !29, line: 43, baseType: !19, size: 32, offset: 128)
!688 = !DILocalVariable(name: "flash", scope: !675, file: !90, line: 139, type: !527)
!689 = !DILocalVariable(name: "tex", scope: !675, file: !90, line: 140, type: !19)
!690 = !DILocalVariable(name: "i", scope: !675, file: !90, line: 141, type: !19)
!691 = distinct !DIAssignID()
!692 = distinct !DIAssignID()
!693 = distinct !DIAssignID()
!694 = !DILocation(line: 0, scope: !675)
!695 = distinct !DIAssignID()
!696 = distinct !DIAssignID()
!697 = !DILocation(line: 136, column: 5, scope: !675)
!698 = !DILocation(line: 137, column: 5, scope: !675)
!699 = !DILocation(line: 138, column: 5, scope: !675)
!700 = !DILocation(line: 139, column: 38, scope: !675)
!701 = !DILocation(line: 139, column: 46, scope: !675)
!702 = !DILocation(line: 143, column: 21, scope: !675)
!703 = !DILocation(line: 143, column: 21, scope: !675, atomGroup: 2, atomRank: 2)
!704 = !DILocation(line: 143, column: 5, scope: !675, atomGroup: 2, atomRank: 1)
!705 = !DILocation(line: 154, column: 5, scope: !675, atomGroup: 165, atomRank: 1)
!706 = !DILocation(line: 155, column: 45, scope: !707)
!707 = distinct !DILexicalBlock(scope: !708, file: !90, line: 154, column: 29)
!708 = distinct !DILexicalBlock(scope: !675, file: !90, line: 154, column: 5)
!709 = !DILocation(line: 155, column: 9, scope: !707)
!710 = !DILocation(line: 156, column: 9, scope: !707)
!711 = !DILocation(line: 157, column: 9, scope: !707)
!712 = !DILocation(line: 158, column: 9, scope: !707)
!713 = !DILocation(line: 159, column: 9, scope: !707)
!714 = !DILocation(line: 160, column: 15, scope: !707, atomGroup: 12, atomRank: 1)
!715 = distinct !DIAssignID()
!716 = !DILocation(line: 161, column: 15, scope: !707, atomGroup: 13, atomRank: 1)
!717 = distinct !DIAssignID()
!718 = !DILocation(line: 162, column: 19, scope: !707, atomGroup: 14, atomRank: 2)
!719 = !DILocation(line: 162, column: 15, scope: !707, atomGroup: 14, atomRank: 1)
!720 = distinct !DIAssignID()
!721 = !DILocation(line: 163, column: 26, scope: !707, atomGroup: 15, atomRank: 2)
!722 = !DILocation(line: 163, column: 15, scope: !707, atomGroup: 15, atomRank: 1)
!723 = distinct !DIAssignID()
!724 = !DILocalVariable(name: "ref", scope: !725, file: !90, line: 128, type: !528)
!725 = distinct !DISubprogram(name: "Train_SetUv", scope: !90, file: !90, line: 127, type: !726, scopeLine: 127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !729, keyInstructions: true)
!726 = !DISubroutineType(types: !727)
!727 = !{null, !670, !517, !517, !728}
!728 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !680, size: 64)
!729 = !{!730, !731, !732, !733, !724}
!730 = !DILocalVariable(name: "flash", arg: 1, scope: !725, file: !90, line: 127, type: !670)
!731 = !DILocalVariable(name: "parent", arg: 2, scope: !725, file: !90, line: 127, type: !517)
!732 = !DILocalVariable(name: "name", arg: 3, scope: !725, file: !90, line: 127, type: !517)
!733 = !DILocalVariable(name: "uv", arg: 4, scope: !725, file: !90, line: 127, type: !728)
!734 = !DILocation(line: 0, scope: !725, inlinedAt: !735)
!735 = distinct !DILocation(line: 164, column: 9, scope: !707)
!736 = !DILocation(line: 128, column: 5, scope: !725, inlinedAt: !735)
!737 = !DILocation(line: 130, column: 5, scope: !725, inlinedAt: !735)
!738 = !DILocation(line: 131, column: 5, scope: !725, inlinedAt: !735)
!739 = !DILocation(line: 132, column: 1, scope: !725, inlinedAt: !735)
!740 = !DILocation(line: 0, scope: !725, inlinedAt: !741)
!741 = distinct !DILocation(line: 165, column: 9, scope: !707)
!742 = !DILocation(line: 128, column: 5, scope: !725, inlinedAt: !741)
!743 = !DILocation(line: 130, column: 5, scope: !725, inlinedAt: !741)
!744 = !DILocation(line: 131, column: 5, scope: !725, inlinedAt: !741)
!745 = !DILocation(line: 132, column: 1, scope: !725, inlinedAt: !741)
!746 = !DILocation(line: 166, column: 9, scope: !707)
!747 = !DILocation(line: 167, column: 9, scope: !707)
!748 = !DILocation(line: 154, column: 19, scope: !708, atomGroup: 10, atomRank: 1)
!749 = !DILocation(line: 154, column: 5, scope: !675, atomGroup: 11, atomRank: 1)
!750 = distinct !{!750, !751, !752}
!751 = !DILocation(line: 154, column: 5, scope: !675)
!752 = !DILocation(line: 168, column: 5, scope: !675)
!753 = !DILocation(line: 169, column: 1, scope: !675)
!754 = !DILocation(line: 169, column: 1, scope: !675, atomGroup: 18, atomRank: 1)
!755 = !DISubprogram(name: "sprintf", scope: !29, file: !29, line: 87, type: !756, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!756 = !DISubroutineType(types: !757)
!757 = !{!19, !517, !758, null}
!758 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !759, size: 64)
!759 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !92)
!760 = !DISubprogram(name: "Flash_ClipSetTex", scope: !29, file: !29, line: 109, type: !761, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!761 = !DISubroutineType(types: !762)
!762 = !{null, !670, !671, !19}
!763 = distinct !DISubprogram(name: "Train_DrawList", scope: !90, file: !90, line: 172, type: !623, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !764, keyInstructions: true)
!764 = !{!765, !766, !767, !768, !769, !770}
!765 = !DILocalVariable(name: "ref", scope: !763, file: !90, line: 173, type: !528)
!766 = !DILocalVariable(name: "name", scope: !763, file: !90, line: 174, type: !523)
!767 = !DILocalVariable(name: "flash", scope: !763, file: !90, line: 175, type: !527)
!768 = !DILocalVariable(name: "i", scope: !763, file: !90, line: 176, type: !19)
!769 = !DILocalVariable(name: "lesson", scope: !763, file: !90, line: 177, type: !19)
!770 = !DILocalVariable(name: "line", scope: !763, file: !90, line: 178, type: !19)
!771 = distinct !DIAssignID()
!772 = !DILocation(line: 0, scope: !763)
!773 = distinct !DIAssignID()
!774 = !DILocation(line: 173, column: 5, scope: !763)
!775 = !DILocation(line: 174, column: 5, scope: !763)
!776 = !DILocation(line: 175, column: 38, scope: !763)
!777 = !DILocation(line: 175, column: 46, scope: !763)
!778 = !DILocation(line: 180, column: 5, scope: !763, atomGroup: 167, atomRank: 1)
!779 = !DILocation(line: 181, column: 47, scope: !780)
!780 = distinct !DILexicalBlock(scope: !781, file: !90, line: 180, column: 29)
!781 = distinct !DILexicalBlock(scope: !763, file: !90, line: 180, column: 5)
!782 = !DILocation(line: 181, column: 9, scope: !780)
!783 = !DILocation(line: 0, scope: !784)
!784 = distinct !DILexicalBlock(scope: !780, file: !90, line: 182, column: 13)
!785 = !DILocation(line: 187, column: 30, scope: !786)
!786 = distinct !DILexicalBlock(scope: !787, file: !90, line: 186, column: 16)
!787 = distinct !DILexicalBlock(scope: !784, file: !90, line: 184, column: 20)
!788 = !DILocation(line: 187, column: 34, scope: !786, atomGroup: 9, atomRank: 2)
!789 = !DILocation(line: 189, column: 24, scope: !780)
!790 = !DILocation(line: 189, column: 33, scope: !780)
!791 = !DILocation(line: 189, column: 16, scope: !780)
!792 = !DILocation(line: 189, column: 16, scope: !780, atomGroup: 10, atomRank: 2)
!793 = !DILocation(line: 190, column: 9, scope: !780)
!794 = !DILocation(line: 191, column: 54, scope: !780)
!795 = !DILocation(line: 191, column: 62, scope: !780)
!796 = !DILocation(line: 191, column: 53, scope: !780)
!797 = !DILocation(line: 191, column: 9, scope: !780)
!798 = !DILocation(line: 192, column: 9, scope: !780)
!799 = !DILocation(line: 194, column: 33, scope: !800)
!800 = distinct !DILexicalBlock(scope: !801, file: !90, line: 194, column: 17)
!801 = distinct !DILexicalBlock(scope: !802, file: !90, line: 193, column: 21)
!802 = distinct !DILexicalBlock(scope: !780, file: !90, line: 193, column: 13)
!803 = !DILocation(line: 0, scope: !383, inlinedAt: !804)
!804 = distinct !DILocation(line: 194, column: 17, scope: !800)
!805 = !DILocation(line: 17, column: 43, scope: !383, inlinedAt: !804)
!806 = !DILocation(line: 17, column: 55, scope: !383, inlinedAt: !804)
!807 = !DILocation(line: 17, column: 12, scope: !383, inlinedAt: !804)
!808 = !DILocation(line: 0, scope: !800)
!809 = !DILocation(line: 180, column: 19, scope: !781, atomGroup: 3, atomRank: 1)
!810 = !DILocation(line: 180, column: 5, scope: !763, atomGroup: 4, atomRank: 1)
!811 = distinct !{!811, !812, !813, !814}
!812 = !DILocation(line: 180, column: 5, scope: !763)
!813 = !DILocation(line: 200, column: 5, scope: !763)
!814 = !{!"llvm.loop.peeled.count", i32 2}
!815 = !DILocation(line: 183, column: 30, scope: !816)
!816 = distinct !DILexicalBlock(scope: !784, file: !90, line: 182, column: 21)
!817 = !DILocation(line: 183, column: 30, scope: !816, atomGroup: 246, atomRank: 2)
!818 = !DILocation(line: 189, column: 16, scope: !780, atomGroup: 247, atomRank: 2)
!819 = !DILocation(line: 185, column: 22, scope: !820)
!820 = distinct !DILexicalBlock(scope: !787, file: !90, line: 184, column: 28)
!821 = !DILocation(line: 185, column: 30, scope: !820)
!822 = !DILocation(line: 185, column: 30, scope: !820, atomGroup: 169, atomRank: 2)
!823 = !DILocation(line: 189, column: 16, scope: !780, atomGroup: 172, atomRank: 2)
!824 = !DILocation(line: 201, column: 1, scope: !763)
!825 = !DILocation(line: 201, column: 1, scope: !763, atomGroup: 15, atomRank: 1)
!826 = !DISubprogram(name: "TextBox_AttachLine", scope: !827, file: !827, line: 36, type: !828, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!827 = !DIFile(filename: "include/menu/menu_h.h", directory: "/src")
!828 = !DISubroutineType(types: !829)
!829 = !{null, !670, !671, !19, !19, !19, !830}
!830 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !319, size: 64)
!831 = distinct !DISubprogram(name: "Train_ScissorOn", scope: !90, file: !90, line: 204, type: !623, scopeLine: 204, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!832 = !DILocation(line: 205, column: 5, scope: !831)
!833 = !DILocation(line: 206, column: 1, scope: !831, atomGroup: 1, atomRank: 1)
!834 = !DISubprogram(name: "Sprite_SetScissor", scope: !827, file: !827, line: 26, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!835 = !DISubroutineType(types: !836)
!836 = !{null, !19, !19, !19, !19}
!837 = distinct !DISubprogram(name: "Train_ScissorOff", scope: !90, file: !90, line: 209, type: !623, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!838 = !DILocation(line: 210, column: 5, scope: !837)
!839 = !DILocation(line: 211, column: 1, scope: !837, atomGroup: 1, atomRank: 1)
!840 = distinct !DISubprogram(name: "Train_SetClip", scope: !90, file: !90, line: 214, type: !623, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !841, keyInstructions: true)
!841 = !{!842}
!842 = !DILocalVariable(name: "ref", scope: !840, file: !90, line: 215, type: !528)
!843 = distinct !DIAssignID()
!844 = !DILocation(line: 0, scope: !840)
!845 = !DILocation(line: 215, column: 5, scope: !840)
!846 = !DILocation(line: 217, column: 22, scope: !840)
!847 = !DILocation(line: 217, column: 30, scope: !840)
!848 = !DILocation(line: 217, column: 21, scope: !840)
!849 = !DILocation(line: 217, column: 5, scope: !840)
!850 = !DILocation(line: 218, column: 23, scope: !840)
!851 = !DILocation(line: 218, column: 31, scope: !840)
!852 = !DILocation(line: 218, column: 22, scope: !840)
!853 = !DILocation(line: 218, column: 56, scope: !840)
!854 = !DILocation(line: 218, column: 47, scope: !840)
!855 = !DILocation(line: 218, column: 72, scope: !840)
!856 = !DILocation(line: 218, column: 63, scope: !840)
!857 = !DILocation(line: 218, column: 5, scope: !840)
!858 = !DILocation(line: 219, column: 29, scope: !840)
!859 = !DILocation(line: 219, column: 37, scope: !840)
!860 = !DILocation(line: 219, column: 28, scope: !840)
!861 = !DILocation(line: 219, column: 5, scope: !840)
!862 = !DILocation(line: 220, column: 29, scope: !840)
!863 = !DILocation(line: 220, column: 37, scope: !840)
!864 = !DILocation(line: 220, column: 28, scope: !840)
!865 = !DILocation(line: 220, column: 5, scope: !840)
!866 = !DILocation(line: 221, column: 22, scope: !840)
!867 = !DILocation(line: 221, column: 30, scope: !840)
!868 = !DILocation(line: 221, column: 21, scope: !840)
!869 = !DILocation(line: 221, column: 5, scope: !840)
!870 = !DILocation(line: 222, column: 23, scope: !840)
!871 = !DILocation(line: 222, column: 31, scope: !840)
!872 = !DILocation(line: 222, column: 22, scope: !840)
!873 = !DILocation(line: 222, column: 56, scope: !840)
!874 = !DILocation(line: 222, column: 47, scope: !840)
!875 = !DILocation(line: 222, column: 72, scope: !840)
!876 = !DILocation(line: 222, column: 63, scope: !840)
!877 = !DILocation(line: 222, column: 5, scope: !840)
!878 = !DILocation(line: 223, column: 29, scope: !840)
!879 = !DILocation(line: 223, column: 37, scope: !840)
!880 = !DILocation(line: 223, column: 28, scope: !840)
!881 = !DILocation(line: 223, column: 5, scope: !840)
!882 = !DILocation(line: 224, column: 29, scope: !840)
!883 = !DILocation(line: 224, column: 37, scope: !840)
!884 = !DILocation(line: 224, column: 28, scope: !840)
!885 = !DILocation(line: 224, column: 5, scope: !840)
!886 = !DILocation(line: 225, column: 1, scope: !840)
!887 = !DILocation(line: 225, column: 1, scope: !840, atomGroup: 1, atomRank: 1)
!888 = !DISubprogram(name: "Flash_ClipGetPos", scope: !827, file: !827, line: 32, type: !889, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!889 = !DISubroutineType(types: !890)
!890 = !{null, !670, !671, !485, !485}
!891 = !DISubprogram(name: "Flash_ClipSetCallbackA", scope: !827, file: !827, line: 28, type: !892, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!892 = !DISubroutineType(types: !893)
!893 = !{null, !670, !671, !894, !894}
!894 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!895 = !DISubprogram(name: "Flash_ClipSetCallbackB", scope: !827, file: !827, line: 29, type: !892, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!896 = distinct !DISubprogram(name: "Train_HideArrow", scope: !90, file: !90, line: 228, type: !572, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !897, keyInstructions: true)
!897 = !{!898, !899, !900, !901}
!898 = !DILocalVariable(name: "up", arg: 1, scope: !896, file: !90, line: 228, type: !19)
!899 = !DILocalVariable(name: "ref", scope: !896, file: !90, line: 229, type: !528)
!900 = !DILocalVariable(name: "parent", scope: !896, file: !90, line: 230, type: !523)
!901 = !DILocalVariable(name: "name", scope: !896, file: !90, line: 231, type: !523)
!902 = distinct !DIAssignID()
!903 = !DILocation(line: 0, scope: !896)
!904 = distinct !DIAssignID()
!905 = distinct !DIAssignID()
!906 = !DILocation(line: 229, column: 5, scope: !896)
!907 = !DILocation(line: 230, column: 5, scope: !896)
!908 = !DILocation(line: 231, column: 5, scope: !896)
!909 = !DILocation(line: 233, column: 9, scope: !910, atomGroup: 1, atomRank: 2)
!910 = distinct !DILexicalBlock(scope: !896, file: !90, line: 233, column: 9)
!911 = !DILocation(line: 0, scope: !910)
!912 = !DILocation(line: 240, column: 22, scope: !896)
!913 = !DILocation(line: 240, column: 30, scope: !896)
!914 = !DILocation(line: 240, column: 21, scope: !896)
!915 = !DILocation(line: 240, column: 5, scope: !896)
!916 = !DILocation(line: 241, column: 25, scope: !896)
!917 = !DILocation(line: 241, column: 33, scope: !896)
!918 = !DILocation(line: 241, column: 24, scope: !896)
!919 = !DILocation(line: 241, column: 5, scope: !896)
!920 = !DILocation(line: 242, column: 1, scope: !896)
!921 = !DILocation(line: 242, column: 1, scope: !896, atomGroup: 2, atomRank: 1)
!922 = !DISubprogram(name: "strcpy", scope: !827, file: !827, line: 24, type: !923, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!923 = !DISubroutineType(types: !924)
!924 = !{!517, !517, !758}
!925 = distinct !DISubprogram(name: "Train_DrawArrows", scope: !90, file: !90, line: 245, type: !623, scopeLine: 245, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !926, keyInstructions: true)
!926 = !{!927, !928}
!927 = !DILocalVariable(name: "uv", scope: !925, file: !90, line: 246, type: !680)
!928 = !DILocalVariable(name: "ref", scope: !929, file: !90, line: 269, type: !528)
!929 = distinct !DILexicalBlock(scope: !925, file: !90, line: 268, column: 5)
!930 = distinct !DIAssignID()
!931 = !DILocation(line: 0, scope: !896, inlinedAt: !932)
!932 = distinct !DILocation(line: 266, column: 9, scope: !933)
!933 = distinct !DILexicalBlock(scope: !934, file: !90, line: 265, column: 66)
!934 = distinct !DILexicalBlock(scope: !935, file: !90, line: 265, column: 16)
!935 = distinct !DILexicalBlock(scope: !925, file: !90, line: 263, column: 9)
!936 = distinct !DIAssignID()
!937 = distinct !DIAssignID()
!938 = distinct !DIAssignID()
!939 = !DILocation(line: 0, scope: !896, inlinedAt: !940)
!940 = distinct !DILocation(line: 264, column: 9, scope: !941)
!941 = distinct !DILexicalBlock(scope: !935, file: !90, line: 263, column: 27)
!942 = distinct !DIAssignID()
!943 = distinct !DIAssignID()
!944 = distinct !DIAssignID()
!945 = distinct !DIAssignID()
!946 = distinct !DIAssignID()
!947 = distinct !DIAssignID()
!948 = !DILocation(line: 0, scope: !925)
!949 = distinct !DIAssignID()
!950 = !DILocation(line: 0, scope: !929)
!951 = !DILocation(line: 246, column: 5, scope: !925)
!952 = !DILocation(line: 248, column: 11, scope: !925, atomGroup: 1, atomRank: 1)
!953 = distinct !DIAssignID()
!954 = !DILocation(line: 249, column: 8, scope: !925)
!955 = !DILocation(line: 249, column: 11, scope: !925, atomGroup: 2, atomRank: 1)
!956 = distinct !DIAssignID()
!957 = !DILocation(line: 250, column: 8, scope: !925)
!958 = !DILocation(line: 250, column: 11, scope: !925, atomGroup: 3, atomRank: 1)
!959 = distinct !DIAssignID()
!960 = !DILocation(line: 251, column: 8, scope: !925)
!961 = !DILocation(line: 251, column: 11, scope: !925, atomGroup: 4, atomRank: 1)
!962 = distinct !DIAssignID()
!963 = !DILocation(line: 252, column: 18, scope: !925)
!964 = !DILocation(line: 252, column: 26, scope: !925)
!965 = !DILocation(line: 252, column: 17, scope: !925)
!966 = !DILocation(line: 0, scope: !725, inlinedAt: !967)
!967 = distinct !DILocation(line: 252, column: 5, scope: !925)
!968 = !DILocation(line: 128, column: 5, scope: !725, inlinedAt: !967)
!969 = !DILocation(line: 130, column: 5, scope: !725, inlinedAt: !967)
!970 = !DILocation(line: 131, column: 5, scope: !725, inlinedAt: !967)
!971 = !DILocation(line: 132, column: 1, scope: !725, inlinedAt: !967)
!972 = !DILocation(line: 253, column: 11, scope: !925, atomGroup: 5, atomRank: 1)
!973 = distinct !DIAssignID()
!974 = !DILocation(line: 254, column: 11, scope: !925, atomGroup: 6, atomRank: 1)
!975 = distinct !DIAssignID()
!976 = !DILocation(line: 255, column: 11, scope: !925, atomGroup: 7, atomRank: 1)
!977 = distinct !DIAssignID()
!978 = !DILocation(line: 256, column: 11, scope: !925, atomGroup: 8, atomRank: 1)
!979 = distinct !DIAssignID()
!980 = !DILocation(line: 257, column: 18, scope: !925)
!981 = !DILocation(line: 257, column: 26, scope: !925)
!982 = !DILocation(line: 257, column: 17, scope: !925)
!983 = !DILocation(line: 0, scope: !725, inlinedAt: !984)
!984 = distinct !DILocation(line: 257, column: 5, scope: !925)
!985 = !DILocation(line: 128, column: 5, scope: !725, inlinedAt: !984)
!986 = !DILocation(line: 130, column: 5, scope: !725, inlinedAt: !984)
!987 = !DILocation(line: 131, column: 5, scope: !725, inlinedAt: !984)
!988 = !DILocation(line: 132, column: 1, scope: !725, inlinedAt: !984)
!989 = !DILocation(line: 258, column: 11, scope: !925, atomGroup: 9, atomRank: 1)
!990 = distinct !DIAssignID()
!991 = !DILocation(line: 259, column: 11, scope: !925, atomGroup: 10, atomRank: 1)
!992 = distinct !DIAssignID()
!993 = !DILocation(line: 260, column: 11, scope: !925, atomGroup: 11, atomRank: 1)
!994 = distinct !DIAssignID()
!995 = !DILocation(line: 261, column: 11, scope: !925, atomGroup: 12, atomRank: 1)
!996 = distinct !DIAssignID()
!997 = !DILocation(line: 262, column: 18, scope: !925)
!998 = !DILocation(line: 262, column: 26, scope: !925)
!999 = !DILocation(line: 262, column: 17, scope: !925)
!1000 = !DILocation(line: 0, scope: !725, inlinedAt: !1001)
!1001 = distinct !DILocation(line: 262, column: 5, scope: !925)
!1002 = !DILocation(line: 128, column: 5, scope: !725, inlinedAt: !1001)
!1003 = !DILocation(line: 130, column: 5, scope: !725, inlinedAt: !1001)
!1004 = !DILocation(line: 131, column: 5, scope: !725, inlinedAt: !1001)
!1005 = !DILocation(line: 132, column: 1, scope: !725, inlinedAt: !1001)
!1006 = !DILocation(line: 263, column: 9, scope: !935)
!1007 = !DILocation(line: 263, column: 17, scope: !935)
!1008 = !DILocation(line: 263, column: 21, scope: !935, atomGroup: 13, atomRank: 2)
!1009 = !DILocation(line: 263, column: 21, scope: !935, atomGroup: 13, atomRank: 1)
!1010 = !DILocation(line: 229, column: 5, scope: !896, inlinedAt: !940)
!1011 = !DILocation(line: 230, column: 5, scope: !896, inlinedAt: !940)
!1012 = !DILocation(line: 231, column: 5, scope: !896, inlinedAt: !940)
!1013 = !DILocation(line: 0, scope: !910, inlinedAt: !940)
!1014 = !DILocation(line: 240, column: 22, scope: !896, inlinedAt: !940)
!1015 = !DILocation(line: 240, column: 30, scope: !896, inlinedAt: !940)
!1016 = !DILocation(line: 240, column: 21, scope: !896, inlinedAt: !940)
!1017 = !DILocation(line: 240, column: 5, scope: !896, inlinedAt: !940)
!1018 = !DILocation(line: 241, column: 25, scope: !896, inlinedAt: !940)
!1019 = !DILocation(line: 241, column: 33, scope: !896, inlinedAt: !940)
!1020 = !DILocation(line: 241, column: 24, scope: !896, inlinedAt: !940)
!1021 = !DILocation(line: 241, column: 5, scope: !896, inlinedAt: !940)
!1022 = !DILocation(line: 242, column: 1, scope: !896, inlinedAt: !940)
!1023 = !DILocation(line: 265, column: 5, scope: !941)
!1024 = !DILocation(line: 265, column: 39, scope: !934)
!1025 = !DILocation(line: 265, column: 45, scope: !934)
!1026 = !DILocation(line: 265, column: 31, scope: !934)
!1027 = !DILocation(line: 265, column: 61, scope: !934)
!1028 = !DILocation(line: 265, column: 28, scope: !934, atomGroup: 14, atomRank: 2)
!1029 = !DILocation(line: 265, column: 28, scope: !934, atomGroup: 14, atomRank: 1)
!1030 = !DILocation(line: 229, column: 5, scope: !896, inlinedAt: !932)
!1031 = !DILocation(line: 230, column: 5, scope: !896, inlinedAt: !932)
!1032 = !DILocation(line: 231, column: 5, scope: !896, inlinedAt: !932)
!1033 = !DILocation(line: 0, scope: !910, inlinedAt: !932)
!1034 = !DILocation(line: 240, column: 22, scope: !896, inlinedAt: !932)
!1035 = !DILocation(line: 240, column: 30, scope: !896, inlinedAt: !932)
!1036 = !DILocation(line: 240, column: 21, scope: !896, inlinedAt: !932)
!1037 = !DILocation(line: 240, column: 5, scope: !896, inlinedAt: !932)
!1038 = !DILocation(line: 241, column: 25, scope: !896, inlinedAt: !932)
!1039 = !DILocation(line: 241, column: 33, scope: !896, inlinedAt: !932)
!1040 = !DILocation(line: 241, column: 24, scope: !896, inlinedAt: !932)
!1041 = !DILocation(line: 241, column: 5, scope: !896, inlinedAt: !932)
!1042 = !DILocation(line: 242, column: 1, scope: !896, inlinedAt: !932)
!1043 = !DILocation(line: 267, column: 5, scope: !933)
!1044 = !DILocation(line: 269, column: 9, scope: !929)
!1045 = !DILocation(line: 271, column: 26, scope: !929)
!1046 = !DILocation(line: 271, column: 34, scope: !929)
!1047 = !DILocation(line: 271, column: 25, scope: !929)
!1048 = !DILocation(line: 271, column: 9, scope: !929)
!1049 = !DILocation(line: 272, column: 13, scope: !1050)
!1050 = distinct !DILexicalBlock(scope: !929, file: !90, line: 272, column: 13)
!1051 = !DILocation(line: 272, column: 21, scope: !1050)
!1052 = !DILocation(line: 272, column: 37, scope: !1050)
!1053 = !DILocation(line: 272, column: 45, scope: !1050)
!1054 = !DILocation(line: 272, column: 26, scope: !1050, atomGroup: 15, atomRank: 2)
!1055 = !DILocation(line: 0, scope: !1050)
!1056 = !DILocation(line: 277, column: 26, scope: !929)
!1057 = !DILocation(line: 277, column: 34, scope: !929)
!1058 = !DILocation(line: 277, column: 25, scope: !929)
!1059 = !DILocation(line: 277, column: 9, scope: !929)
!1060 = !DILocation(line: 278, column: 29, scope: !929)
!1061 = !DILocation(line: 278, column: 37, scope: !929)
!1062 = !DILocation(line: 278, column: 28, scope: !929)
!1063 = !DILocation(line: 278, column: 9, scope: !929)
!1064 = !DILocation(line: 279, column: 5, scope: !925)
!1065 = !DILocation(line: 280, column: 1, scope: !925)
!1066 = !DILocation(line: 280, column: 1, scope: !925, atomGroup: 16, atomRank: 1)
!1067 = distinct !DISubprogram(name: "Train_MoveRow", scope: !90, file: !90, line: 325, type: !397, scopeLine: 325, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1068, keyInstructions: true)
!1068 = !{!1069, !1070, !1071, !1072, !1073}
!1069 = !DILocalVariable(name: "dir", arg: 1, scope: !1067, file: !90, line: 325, type: !19)
!1070 = !DILocalVariable(name: "name", scope: !1067, file: !90, line: 326, type: !523)
!1071 = !DILocalVariable(name: "line", scope: !1067, file: !90, line: 327, type: !19)
!1072 = !DILocalVariable(name: "lesson", scope: !1067, file: !90, line: 328, type: !19)
!1073 = !DILocalVariable(name: "hi", scope: !1067, file: !90, line: 329, type: !19)
!1074 = distinct !DIAssignID()
!1075 = !DILocation(line: 0, scope: !514, inlinedAt: !1076)
!1076 = distinct !DILocation(line: 81, column: 5, scope: !550, inlinedAt: !1077)
!1077 = distinct !DILocation(line: 354, column: 5, scope: !1067)
!1078 = distinct !DIAssignID()
!1079 = distinct !DIAssignID()
!1080 = !DILocation(line: 0, scope: !514, inlinedAt: !1081)
!1081 = distinct !DILocation(line: 81, column: 5, scope: !550, inlinedAt: !1082)
!1082 = distinct !DILocation(line: 336, column: 5, scope: !1067)
!1083 = distinct !DIAssignID()
!1084 = distinct !DIAssignID()
!1085 = !DILocation(line: 0, scope: !1067)
!1086 = !DILocation(line: 326, column: 5, scope: !1067)
!1087 = !DILocation(line: 331, column: 10, scope: !1067)
!1088 = !DILocation(line: 331, column: 18, scope: !1067)
!1089 = !DILocation(line: 331, column: 24, scope: !1067)
!1090 = !DILocation(line: 332, column: 22, scope: !1067)
!1091 = !DILocation(line: 332, column: 36, scope: !1067)
!1092 = !DILocation(line: 332, column: 26, scope: !1067)
!1093 = !DILocation(line: 332, column: 40, scope: !1067, atomGroup: 2, atomRank: 2)
!1094 = !DILocalVariable(name: "v", arg: 1, scope: !1095, file: !90, line: 296, type: !485)
!1095 = distinct !DISubprogram(name: "Train_IsOutside", scope: !90, file: !90, line: 296, type: !1096, scopeLine: 296, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1098, keyInstructions: true)
!1096 = !DISubroutineType(types: !1097)
!1097 = !{!19, !485, !19, !19}
!1098 = !{!1094, !1099, !1100}
!1099 = !DILocalVariable(name: "lo", arg: 2, scope: !1095, file: !90, line: 296, type: !19)
!1100 = !DILocalVariable(name: "hi", arg: 3, scope: !1095, file: !90, line: 296, type: !19)
!1101 = !DILocation(line: 0, scope: !1095, inlinedAt: !1102)
!1102 = distinct !DILocation(line: 333, column: 9, scope: !1103)
!1103 = distinct !DILexicalBlock(scope: !1067, file: !90, line: 333, column: 9)
!1104 = !DILocation(line: 297, column: 12, scope: !1105, inlinedAt: !1102, atomGroup: 1, atomRank: 2)
!1105 = distinct !DILexicalBlock(scope: !1095, file: !90, line: 297, column: 9)
!1106 = !DILocation(line: 297, column: 12, scope: !1105, inlinedAt: !1102, atomGroup: 1, atomRank: 1)
!1107 = !DILocation(line: 333, column: 9, scope: !1103, atomGroup: 3, atomRank: 2)
!1108 = !DILocation(line: 333, column: 9, scope: !1103, atomGroup: 3, atomRank: 1)
!1109 = !DILocation(line: 0, scope: !550, inlinedAt: !1082)
!1110 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !1081)
!1111 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !1081)
!1112 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !1081)
!1113 = !DILocation(line: 65, column: 26, scope: !514, inlinedAt: !1081)
!1114 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !1081)
!1115 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !1081)
!1116 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !1081)
!1117 = !DILocation(line: 0, scope: !546, inlinedAt: !1081)
!1118 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !1081)
!1119 = !DILocation(line: 337, column: 5, scope: !1067)
!1120 = !DILocation(line: 337, column: 13, scope: !1067)
!1121 = !DILocation(line: 337, column: 17, scope: !1067)
!1122 = !DILocation(line: 337, column: 17, scope: !1067, atomGroup: 5, atomRank: 2)
!1123 = !DILocation(line: 337, column: 17, scope: !1067, atomGroup: 5, atomRank: 1)
!1124 = !DILocation(line: 338, column: 22, scope: !1125)
!1125 = distinct !DILexicalBlock(scope: !1067, file: !90, line: 338, column: 9)
!1126 = !DILocation(line: 338, column: 30, scope: !1125)
!1127 = !DILocation(line: 338, column: 21, scope: !1125)
!1128 = !DILocalVariable(name: "v", arg: 1, scope: !1129, file: !90, line: 283, type: !485)
!1129 = distinct !DISubprogram(name: "Train_Clamp", scope: !90, file: !90, line: 283, type: !1096, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1130, keyInstructions: true)
!1130 = !{!1128, !1131, !1132}
!1131 = !DILocalVariable(name: "lo", arg: 2, scope: !1129, file: !90, line: 283, type: !19)
!1132 = !DILocalVariable(name: "hi", arg: 3, scope: !1129, file: !90, line: 283, type: !19)
!1133 = !DILocation(line: 0, scope: !1129, inlinedAt: !1134)
!1134 = distinct !DILocation(line: 338, column: 9, scope: !1125)
!1135 = !DILocation(line: 284, column: 9, scope: !1136, inlinedAt: !1134)
!1136 = distinct !DILexicalBlock(scope: !1129, file: !90, line: 284, column: 9)
!1137 = !DILocation(line: 284, column: 12, scope: !1136, inlinedAt: !1134, atomGroup: 1, atomRank: 2)
!1138 = !DILocation(line: 284, column: 12, scope: !1136, inlinedAt: !1134, atomGroup: 1, atomRank: 1)
!1139 = !DILocation(line: 288, column: 12, scope: !1140, inlinedAt: !1134, atomGroup: 4, atomRank: 2)
!1140 = distinct !DILexicalBlock(scope: !1129, file: !90, line: 288, column: 9)
!1141 = !DILocation(line: 288, column: 12, scope: !1140, inlinedAt: !1134, atomGroup: 4, atomRank: 1)
!1142 = !DILocation(line: 339, column: 9, scope: !1143)
!1143 = distinct !DILexicalBlock(scope: !1125, file: !90, line: 338, column: 46)
!1144 = !DILocation(line: 339, column: 17, scope: !1143)
!1145 = !DILocation(line: 339, column: 21, scope: !1143)
!1146 = !DILocation(line: 339, column: 21, scope: !1143, atomGroup: 7, atomRank: 2)
!1147 = !DILocation(line: 339, column: 21, scope: !1143, atomGroup: 7, atomRank: 1)
!1148 = !DILocation(line: 340, column: 27, scope: !1149)
!1149 = distinct !DILexicalBlock(scope: !1143, file: !90, line: 340, column: 13)
!1150 = !DILocation(line: 340, column: 35, scope: !1149)
!1151 = !DILocation(line: 340, column: 26, scope: !1149)
!1152 = !DILocation(line: 0, scope: !1129, inlinedAt: !1153)
!1153 = distinct !DILocation(line: 340, column: 14, scope: !1149)
!1154 = !DILocation(line: 284, column: 9, scope: !1136, inlinedAt: !1153)
!1155 = !DILocation(line: 284, column: 12, scope: !1136, inlinedAt: !1153, atomGroup: 1, atomRank: 2)
!1156 = !DILocation(line: 284, column: 12, scope: !1136, inlinedAt: !1153, atomGroup: 1, atomRank: 1)
!1157 = !DILocation(line: 340, column: 51, scope: !1149)
!1158 = !DILocation(line: 340, column: 57, scope: !1149)
!1159 = !DILocation(line: 340, column: 43, scope: !1149)
!1160 = !DILocation(line: 340, column: 73, scope: !1149)
!1161 = !DILocation(line: 288, column: 12, scope: !1140, inlinedAt: !1153, atomGroup: 4, atomRank: 2)
!1162 = !DILocation(line: 288, column: 12, scope: !1140, inlinedAt: !1153, atomGroup: 4, atomRank: 1)
!1163 = !DILocation(line: 340, column: 13, scope: !1149, atomGroup: 8, atomRank: 1)
!1164 = !DILocation(line: 341, column: 13, scope: !1165, atomGroup: 9, atomRank: 1)
!1165 = distinct !DILexicalBlock(scope: !1149, file: !90, line: 340, column: 79)
!1166 = !DILocation(line: 343, column: 42, scope: !1167)
!1167 = distinct !DILexicalBlock(scope: !1165, file: !90, line: 341, column: 26)
!1168 = !DILocation(line: 343, column: 33, scope: !1167)
!1169 = !DILocation(line: 343, column: 17, scope: !1167)
!1170 = !DILocation(line: 344, column: 33, scope: !1167)
!1171 = !DILocation(line: 344, column: 41, scope: !1167)
!1172 = !DILocation(line: 344, column: 45, scope: !1167, atomGroup: 10, atomRank: 2)
!1173 = !DILocation(line: 344, column: 25, scope: !1167)
!1174 = !DILocation(line: 344, column: 31, scope: !1167, atomGroup: 10, atomRank: 1)
!1175 = !DILocation(line: 345, column: 17, scope: !1167, atomGroup: 11, atomRank: 1)
!1176 = !DILocation(line: 347, column: 42, scope: !1167)
!1177 = !DILocation(line: 347, column: 33, scope: !1167)
!1178 = !DILocation(line: 347, column: 17, scope: !1167)
!1179 = !DILocation(line: 348, column: 33, scope: !1167)
!1180 = !DILocation(line: 348, column: 41, scope: !1167)
!1181 = !DILocation(line: 348, column: 45, scope: !1167, atomGroup: 12, atomRank: 2)
!1182 = !DILocation(line: 348, column: 25, scope: !1167)
!1183 = !DILocation(line: 348, column: 31, scope: !1167, atomGroup: 12, atomRank: 1)
!1184 = !DILocation(line: 349, column: 17, scope: !1167, atomGroup: 13, atomRank: 1)
!1185 = !DILocation(line: 353, column: 41, scope: !1067)
!1186 = !DILocation(line: 353, column: 49, scope: !1067)
!1187 = !DILocation(line: 353, column: 53, scope: !1067)
!1188 = !DILocation(line: 353, column: 5, scope: !1067)
!1189 = !DILocation(line: 354, column: 22, scope: !1067)
!1190 = !DILocation(line: 354, column: 30, scope: !1067)
!1191 = !DILocation(line: 0, scope: !550, inlinedAt: !1077)
!1192 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !1076)
!1193 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !1076)
!1194 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !1076)
!1195 = !DILocation(line: 65, column: 26, scope: !514, inlinedAt: !1076)
!1196 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !1076)
!1197 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !1076)
!1198 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !1076)
!1199 = !DILocation(line: 0, scope: !546, inlinedAt: !1076)
!1200 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !1076)
!1201 = !DILocation(line: 355, column: 5, scope: !1067)
!1202 = !DILocation(line: 356, column: 12, scope: !1067)
!1203 = !DILocation(line: 356, column: 20, scope: !1067)
!1204 = !DILocation(line: 356, column: 29, scope: !1067)
!1205 = !DILocation(line: 356, column: 53, scope: !1067)
!1206 = !DILocation(line: 356, column: 67, scope: !1067)
!1207 = !DILocation(line: 356, column: 12, scope: !1067, atomGroup: 14, atomRank: 2)
!1208 = !DILocation(line: 357, column: 17, scope: !1209)
!1209 = distinct !DILexicalBlock(scope: !1067, file: !90, line: 357, column: 9)
!1210 = !DILocation(line: 357, column: 23, scope: !1209, atomGroup: 15, atomRank: 2)
!1211 = !DILocation(line: 357, scope: !1209)
!1212 = !DILocation(line: 357, column: 158, scope: !1067)
!1213 = !DILocation(line: 357, column: 166, scope: !1067)
!1214 = !DILocation(line: 357, column: 176, scope: !1067, atomGroup: 16, atomRank: 1)
!1215 = !DILocation(line: 358, column: 5, scope: !1067, atomGroup: 17, atomRank: 1)
!1216 = !DILocation(line: 359, column: 1, scope: !1067)
!1217 = !DILocation(line: 359, column: 1, scope: !1067, atomGroup: 18, atomRank: 1)
!1218 = !DISubprogram(name: "Flash_GotoLabel", scope: !29, file: !29, line: 104, type: !1219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1219 = !DISubroutineType(types: !1220)
!1220 = !{null, !670, !517, !19}
!1221 = !DISubprogram(name: "Snd_PlaySe", scope: !827, file: !827, line: 9, type: !1222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1222 = !DISubroutineType(types: !1223)
!1223 = !{!19, !24, !19}
!1224 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !29, file: !29, line: 127, type: !1225, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1225 = !DISubroutineType(types: !1226)
!1226 = !{null, !894, !19, !19}
!1227 = distinct !DISubprogram(name: "Train_NextRow", scope: !90, file: !90, line: 362, type: !623, scopeLine: 362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1228, keyInstructions: true)
!1228 = !{!1229, !1230}
!1229 = !DILocalVariable(name: "name", scope: !1227, file: !90, line: 363, type: !523)
!1230 = !DILocalVariable(name: "line", scope: !1227, file: !90, line: 364, type: !19)
!1231 = distinct !DIAssignID()
!1232 = !DILocation(line: 0, scope: !514, inlinedAt: !1233)
!1233 = distinct !DILocation(line: 81, column: 5, scope: !550, inlinedAt: !1234)
!1234 = distinct !DILocation(line: 375, column: 5, scope: !1227)
!1235 = distinct !DIAssignID()
!1236 = distinct !DIAssignID()
!1237 = !DILocation(line: 0, scope: !514, inlinedAt: !1238)
!1238 = distinct !DILocation(line: 81, column: 5, scope: !550, inlinedAt: !1239)
!1239 = distinct !DILocation(line: 366, column: 5, scope: !1227)
!1240 = distinct !DIAssignID()
!1241 = distinct !DIAssignID()
!1242 = !DILocation(line: 0, scope: !1227)
!1243 = !DILocation(line: 363, column: 5, scope: !1227)
!1244 = !DILocation(line: 366, column: 22, scope: !1227)
!1245 = !DILocation(line: 366, column: 30, scope: !1227)
!1246 = !DILocation(line: 0, scope: !550, inlinedAt: !1239)
!1247 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !1238)
!1248 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !1238)
!1249 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !1238)
!1250 = !DILocation(line: 65, column: 26, scope: !514, inlinedAt: !1238)
!1251 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !1238)
!1252 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !1238)
!1253 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !1238)
!1254 = !DILocation(line: 0, scope: !546, inlinedAt: !1238)
!1255 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !1238)
!1256 = !DILocation(line: 367, column: 5, scope: !1227)
!1257 = !DILocation(line: 367, column: 13, scope: !1227)
!1258 = !DILocation(line: 367, column: 16, scope: !1227)
!1259 = !DILocation(line: 367, column: 16, scope: !1227, atomGroup: 1, atomRank: 2)
!1260 = !DILocation(line: 367, column: 16, scope: !1227, atomGroup: 1, atomRank: 1)
!1261 = !DILocation(line: 368, column: 22, scope: !1262)
!1262 = distinct !DILexicalBlock(scope: !1227, file: !90, line: 368, column: 9)
!1263 = !DILocation(line: 368, column: 30, scope: !1262)
!1264 = !DILocation(line: 368, column: 21, scope: !1262)
!1265 = !DILocation(line: 0, scope: !1129, inlinedAt: !1266)
!1266 = distinct !DILocation(line: 368, column: 9, scope: !1262)
!1267 = !DILocation(line: 284, column: 9, scope: !1136, inlinedAt: !1266)
!1268 = !DILocation(line: 284, column: 12, scope: !1136, inlinedAt: !1266, atomGroup: 1, atomRank: 2)
!1269 = !DILocation(line: 284, column: 12, scope: !1136, inlinedAt: !1266, atomGroup: 1, atomRank: 1)
!1270 = !DILocation(line: 288, column: 12, scope: !1140, inlinedAt: !1266, atomGroup: 4, atomRank: 2)
!1271 = !DILocation(line: 288, column: 12, scope: !1140, inlinedAt: !1266, atomGroup: 4, atomRank: 1)
!1272 = !DILocation(line: 369, column: 9, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1262, file: !90, line: 368, column: 46)
!1274 = !DILocation(line: 369, column: 17, scope: !1273)
!1275 = !DILocation(line: 369, column: 20, scope: !1273)
!1276 = !DILocation(line: 369, column: 20, scope: !1273, atomGroup: 3, atomRank: 2)
!1277 = !DILocation(line: 369, column: 20, scope: !1273, atomGroup: 3, atomRank: 1)
!1278 = !DILocation(line: 371, column: 23, scope: !1279)
!1279 = distinct !DILexicalBlock(scope: !1227, file: !90, line: 371, column: 9)
!1280 = !DILocation(line: 370, column: 5, scope: !1273)
!1281 = !DILocation(line: 371, column: 31, scope: !1279)
!1282 = !DILocation(line: 371, column: 22, scope: !1279)
!1283 = !DILocation(line: 0, scope: !1129, inlinedAt: !1284)
!1284 = distinct !DILocation(line: 371, column: 10, scope: !1279)
!1285 = !DILocation(line: 284, column: 9, scope: !1136, inlinedAt: !1284)
!1286 = !DILocation(line: 284, column: 12, scope: !1136, inlinedAt: !1284, atomGroup: 1, atomRank: 2)
!1287 = !DILocation(line: 284, column: 12, scope: !1136, inlinedAt: !1284, atomGroup: 1, atomRank: 1)
!1288 = !DILocation(line: 371, column: 47, scope: !1279)
!1289 = !DILocation(line: 371, column: 53, scope: !1279)
!1290 = !DILocation(line: 371, column: 39, scope: !1279)
!1291 = !DILocation(line: 371, column: 69, scope: !1279)
!1292 = !DILocation(line: 288, column: 12, scope: !1140, inlinedAt: !1284, atomGroup: 4, atomRank: 2)
!1293 = !DILocation(line: 288, column: 12, scope: !1140, inlinedAt: !1284, atomGroup: 4, atomRank: 1)
!1294 = !DILocation(line: 371, column: 9, scope: !1279, atomGroup: 4, atomRank: 1)
!1295 = !DILocation(line: 372, column: 37, scope: !1296, atomGroup: 5, atomRank: 2)
!1296 = distinct !DILexicalBlock(scope: !1279, file: !90, line: 371, column: 75)
!1297 = !DILocation(line: 372, column: 17, scope: !1296)
!1298 = !DILocation(line: 372, column: 23, scope: !1296, atomGroup: 5, atomRank: 1)
!1299 = !DILocation(line: 373, column: 5, scope: !1296)
!1300 = !DILocation(line: 374, column: 41, scope: !1227)
!1301 = !DILocation(line: 374, column: 49, scope: !1227)
!1302 = !DILocation(line: 374, column: 53, scope: !1227)
!1303 = !DILocation(line: 374, column: 5, scope: !1227)
!1304 = !DILocation(line: 375, column: 22, scope: !1227)
!1305 = !DILocation(line: 375, column: 30, scope: !1227)
!1306 = !DILocation(line: 0, scope: !550, inlinedAt: !1234)
!1307 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !1233)
!1308 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !1233)
!1309 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !1233)
!1310 = !DILocation(line: 65, column: 26, scope: !514, inlinedAt: !1233)
!1311 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !1233)
!1312 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !1233)
!1313 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !1233)
!1314 = !DILocation(line: 0, scope: !546, inlinedAt: !1233)
!1315 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !1233)
!1316 = !DILocation(line: 376, column: 12, scope: !1227)
!1317 = !DILocation(line: 376, column: 20, scope: !1227)
!1318 = !DILocation(line: 376, column: 29, scope: !1227)
!1319 = !DILocation(line: 376, column: 53, scope: !1227)
!1320 = !DILocation(line: 376, column: 67, scope: !1227)
!1321 = !DILocation(line: 376, column: 12, scope: !1227, atomGroup: 6, atomRank: 2)
!1322 = !DILocation(line: 377, column: 17, scope: !1323)
!1323 = distinct !DILexicalBlock(scope: !1227, file: !90, line: 377, column: 9)
!1324 = !DILocation(line: 377, column: 23, scope: !1323, atomGroup: 7, atomRank: 2)
!1325 = !DILocation(line: 377, scope: !1323)
!1326 = !DILocation(line: 377, column: 158, scope: !1227)
!1327 = !DILocation(line: 377, column: 166, scope: !1227)
!1328 = !DILocation(line: 377, column: 176, scope: !1227, atomGroup: 8, atomRank: 1)
!1329 = !DILocation(line: 378, column: 1, scope: !1227)
!1330 = !DILocation(line: 378, column: 1, scope: !1227, atomGroup: 9, atomRank: 1)
!1331 = distinct !DISubprogram(name: "Train_MoveCursor", scope: !90, file: !90, line: 381, type: !572, scopeLine: 381, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1332, keyInstructions: true)
!1332 = !{!1333, !1334, !1335}
!1333 = !DILocalVariable(name: "dir", arg: 1, scope: !1331, file: !90, line: 381, type: !19)
!1334 = !DILocalVariable(name: "d", scope: !1331, file: !90, line: 382, type: !19)
!1335 = !DILocalVariable(name: "line", scope: !1331, file: !90, line: 383, type: !19)
!1336 = !DILocation(line: 0, scope: !1331)
!1337 = !DILocation(line: 385, column: 5, scope: !1331, atomGroup: 2, atomRank: 1)
!1338 = !DILocation(line: 393, column: 13, scope: !1331)
!1339 = !DILocation(line: 393, column: 21, scope: !1331)
!1340 = !DILocation(line: 393, column: 21, scope: !1331, atomGroup: 7, atomRank: 2)
!1341 = !DILocation(line: 393, column: 5, scope: !1331, atomGroup: 7, atomRank: 1)
!1342 = !DILocation(line: 395, column: 9, scope: !1343)
!1343 = distinct !DILexicalBlock(scope: !1331, file: !90, line: 393, column: 28)
!1344 = !DILocation(line: 396, column: 9, scope: !1343)
!1345 = !DILocation(line: 396, column: 17, scope: !1343)
!1346 = !DILocation(line: 396, column: 29, scope: !1343)
!1347 = !DILocation(line: 396, column: 36, scope: !1343)
!1348 = !DILocation(line: 396, column: 36, scope: !1343, atomGroup: 8, atomRank: 2)
!1349 = !DILocation(line: 396, column: 36, scope: !1343, atomGroup: 8, atomRank: 1)
!1350 = !DILocation(line: 397, column: 21, scope: !1343)
!1351 = !DILocation(line: 397, column: 29, scope: !1343)
!1352 = !DILocation(line: 397, column: 41, scope: !1343)
!1353 = !DILocation(line: 397, column: 20, scope: !1343)
!1354 = !DILocalVariable(name: "v", arg: 1, scope: !1355, file: !90, line: 307, type: !485)
!1355 = distinct !DISubprogram(name: "Train_Wrap", scope: !90, file: !90, line: 307, type: !1356, scopeLine: 307, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1358, keyInstructions: true)
!1356 = !DISubroutineType(types: !1357)
!1357 = !{null, !485, !19, !19}
!1358 = !{!1354, !1359, !1360}
!1359 = !DILocalVariable(name: "lo", arg: 2, scope: !1355, file: !90, line: 307, type: !19)
!1360 = !DILocalVariable(name: "hi", arg: 3, scope: !1355, file: !90, line: 307, type: !19)
!1361 = !DILocation(line: 0, scope: !1355, inlinedAt: !1362)
!1362 = distinct !DILocation(line: 397, column: 9, scope: !1343)
!1363 = !DILocation(line: 308, column: 9, scope: !1364, inlinedAt: !1362)
!1364 = distinct !DILexicalBlock(scope: !1355, file: !90, line: 308, column: 9)
!1365 = !DILocation(line: 308, column: 12, scope: !1364, inlinedAt: !1362, atomGroup: 1, atomRank: 2)
!1366 = !DILocation(line: 308, column: 12, scope: !1364, inlinedAt: !1362, atomGroup: 1, atomRank: 1)
!1367 = !DILocation(line: 310, column: 19, scope: !1368, inlinedAt: !1362, atomGroup: 3, atomRank: 2)
!1368 = distinct !DILexicalBlock(scope: !1364, file: !90, line: 310, column: 16)
!1369 = !DILocation(line: 310, column: 19, scope: !1368, inlinedAt: !1362, atomGroup: 3, atomRank: 1)
!1370 = !DILocation(line: 0, scope: !1364, inlinedAt: !1362)
!1371 = !DILocation(line: 313, column: 1, scope: !1355, inlinedAt: !1362, atomGroup: 5, atomRank: 1)
!1372 = !DILocation(line: 398, column: 9, scope: !1343)
!1373 = !DILocation(line: 399, column: 9, scope: !1343)
!1374 = !DILocation(line: 400, column: 16, scope: !1343)
!1375 = !DILocation(line: 400, column: 24, scope: !1343)
!1376 = !DILocation(line: 400, column: 31, scope: !1343, atomGroup: 9, atomRank: 2)
!1377 = !DILocation(line: 401, column: 21, scope: !1378)
!1378 = distinct !DILexicalBlock(scope: !1343, file: !90, line: 401, column: 13)
!1379 = !DILocation(line: 401, column: 27, scope: !1378, atomGroup: 10, atomRank: 2)
!1380 = !DILocation(line: 401, scope: !1378)
!1381 = !DILocation(line: 401, column: 162, scope: !1343)
!1382 = !DILocation(line: 401, column: 170, scope: !1343)
!1383 = !DILocation(line: 401, column: 180, scope: !1343, atomGroup: 11, atomRank: 1)
!1384 = !DILocation(line: 402, column: 9, scope: !1343, atomGroup: 12, atomRank: 1)
!1385 = !DILocation(line: 404, column: 9, scope: !1343)
!1386 = !DILocation(line: 405, column: 9, scope: !1343)
!1387 = !DILocation(line: 405, column: 17, scope: !1343)
!1388 = !DILocation(line: 405, column: 29, scope: !1343)
!1389 = !DILocation(line: 405, column: 36, scope: !1343)
!1390 = !DILocation(line: 405, column: 36, scope: !1343, atomGroup: 13, atomRank: 2)
!1391 = !DILocation(line: 405, column: 36, scope: !1343, atomGroup: 13, atomRank: 1)
!1392 = !DILocation(line: 406, column: 21, scope: !1343)
!1393 = !DILocation(line: 406, column: 29, scope: !1343)
!1394 = !DILocation(line: 406, column: 41, scope: !1343)
!1395 = !DILocation(line: 406, column: 20, scope: !1343)
!1396 = !DILocation(line: 0, scope: !1355, inlinedAt: !1397)
!1397 = distinct !DILocation(line: 406, column: 9, scope: !1343)
!1398 = !DILocation(line: 308, column: 9, scope: !1364, inlinedAt: !1397)
!1399 = !DILocation(line: 308, column: 12, scope: !1364, inlinedAt: !1397, atomGroup: 1, atomRank: 2)
!1400 = !DILocation(line: 308, column: 12, scope: !1364, inlinedAt: !1397, atomGroup: 1, atomRank: 1)
!1401 = !DILocation(line: 310, column: 19, scope: !1368, inlinedAt: !1397, atomGroup: 3, atomRank: 2)
!1402 = !DILocation(line: 310, column: 19, scope: !1368, inlinedAt: !1397, atomGroup: 3, atomRank: 1)
!1403 = !DILocation(line: 0, scope: !1364, inlinedAt: !1397)
!1404 = !DILocation(line: 313, column: 1, scope: !1355, inlinedAt: !1397, atomGroup: 5, atomRank: 1)
!1405 = !DILocation(line: 407, column: 9, scope: !1343)
!1406 = !DILocation(line: 408, column: 9, scope: !1343)
!1407 = !DILocation(line: 409, column: 16, scope: !1343)
!1408 = !DILocation(line: 409, column: 31, scope: !1343, atomGroup: 14, atomRank: 2)
!1409 = !DILocation(line: 410, column: 21, scope: !1410)
!1410 = distinct !DILexicalBlock(scope: !1343, file: !90, line: 410, column: 13)
!1411 = !DILocation(line: 410, column: 27, scope: !1410, atomGroup: 15, atomRank: 2)
!1412 = !DILocation(line: 410, scope: !1410)
!1413 = !DILocation(line: 410, column: 162, scope: !1343)
!1414 = !DILocation(line: 410, column: 170, scope: !1343)
!1415 = !DILocation(line: 410, column: 180, scope: !1343, atomGroup: 16, atomRank: 1)
!1416 = !DILocation(line: 411, column: 9, scope: !1343, atomGroup: 17, atomRank: 1)
!1417 = !DILocation(line: 413, column: 9, scope: !1343)
!1418 = !DILocation(line: 414, column: 9, scope: !1343, atomGroup: 18, atomRank: 1)
!1419 = !DILocation(line: 420, column: 1, scope: !1331, atomGroup: 20, atomRank: 1)
!1420 = distinct !DISubprogram(name: "Train_RestoreScroll", scope: !90, file: !90, line: 448, type: !623, scopeLine: 448, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1421, keyInstructions: true)
!1421 = !{!1422, !1423}
!1422 = !DILocalVariable(name: "scroll", scope: !1420, file: !90, line: 449, type: !54)
!1423 = !DILocalVariable(name: "top", scope: !1420, file: !90, line: 450, type: !19)
!1424 = !DILocation(line: 449, column: 36, scope: !1420)
!1425 = !DILocation(line: 449, column: 44, scope: !1420, atomGroup: 1, atomRank: 2)
!1426 = !DILocation(line: 0, scope: !1420)
!1427 = !DILocation(line: 452, column: 25, scope: !1420)
!1428 = !DILocation(line: 452, column: 31, scope: !1420)
!1429 = !DILocation(line: 452, column: 17, scope: !1420)
!1430 = !DILocation(line: 452, column: 17, scope: !1420, atomGroup: 2, atomRank: 2)
!1431 = !DILocation(line: 452, column: 15, scope: !1420, atomGroup: 2, atomRank: 1)
!1432 = !DILocation(line: 453, column: 11, scope: !1420)
!1433 = !DILocation(line: 453, column: 19, scope: !1420)
!1434 = !DILocation(line: 453, column: 25, scope: !1420)
!1435 = !DILocation(line: 453, column: 41, scope: !1420, atomGroup: 3, atomRank: 2)
!1436 = !DILocation(line: 454, column: 23, scope: !1437)
!1437 = distinct !DILexicalBlock(scope: !1420, file: !90, line: 454, column: 9)
!1438 = !DILocation(line: 454, column: 15, scope: !1437)
!1439 = !DILocation(line: 454, column: 13, scope: !1437, atomGroup: 4, atomRank: 2)
!1440 = !DILocation(line: 454, column: 13, scope: !1437, atomGroup: 4, atomRank: 1)
!1441 = !DILocation(line: 455, column: 19, scope: !1442, atomGroup: 5, atomRank: 1)
!1442 = distinct !DILexicalBlock(scope: !1437, file: !90, line: 454, column: 46)
!1443 = !DILocation(line: 456, column: 26, scope: !1442)
!1444 = !DILocation(line: 456, column: 34, scope: !1442)
!1445 = !DILocation(line: 456, column: 40, scope: !1442)
!1446 = !DILocation(line: 456, column: 66, scope: !1442)
!1447 = !DILocation(line: 456, column: 58, scope: !1442)
!1448 = !DILocation(line: 456, column: 23, scope: !1442, atomGroup: 6, atomRank: 2)
!1449 = !DILocation(line: 457, column: 5, scope: !1442)
!1450 = !DILocation(line: 0, scope: !1437)
!1451 = !DILocation(line: 460, column: 1, scope: !1420, atomGroup: 8, atomRank: 1)
!1452 = distinct !DISubprogram(name: "Train_SaveCursor", scope: !90, file: !90, line: 463, type: !623, scopeLine: 463, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1453 = !DILocation(line: 464, column: 37, scope: !1452)
!1454 = !DILocation(line: 464, column: 45, scope: !1452)
!1455 = !DILocation(line: 464, column: 59, scope: !1452)
!1456 = !DILocation(line: 464, column: 49, scope: !1452, atomGroup: 1, atomRank: 2)
!1457 = !DILocation(line: 464, column: 13, scope: !1452)
!1458 = !DILocation(line: 464, column: 19, scope: !1452)
!1459 = !DILocation(line: 464, column: 5, scope: !1452)
!1460 = !DILocation(line: 464, column: 35, scope: !1452, atomGroup: 1, atomRank: 1)
!1461 = !DILocation(line: 465, column: 1, scope: !1452, atomGroup: 2, atomRank: 1)
!1462 = distinct !DISubprogram(name: "Train_BuildLists", scope: !90, file: !90, line: 523, type: !1463, scopeLine: 523, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1467, keyInstructions: true)
!1463 = !DISubroutineType(types: !1464)
!1464 = !{null, !1465, !1466}
!1465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !363, size: 64)
!1466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 64)
!1467 = !{!1468, !1469, !1470, !1471, !1474, !1475, !1477}
!1468 = !DILocalVariable(name: "tbl", arg: 1, scope: !1462, file: !90, line: 523, type: !1465)
!1469 = !DILocalVariable(name: "out", arg: 2, scope: !1462, file: !90, line: 523, type: !1466)
!1470 = !DILocalVariable(name: "class", scope: !1462, file: !90, line: 524, type: !19)
!1471 = !DILocalVariable(name: "p", scope: !1472, file: !90, line: 527, type: !37)
!1472 = distinct !DILexicalBlock(scope: !1473, file: !90, line: 526, column: 41)
!1473 = distinct !DILexicalBlock(scope: !1462, file: !90, line: 526, column: 5)
!1474 = !DILocalVariable(name: "count", scope: !1472, file: !90, line: 528, type: !19)
!1475 = !DILocalVariable(name: "n", scope: !1476, file: !90, line: 531, type: !19)
!1476 = distinct !DILexicalBlock(scope: !1472, file: !90, line: 530, column: 19)
!1477 = !DILocalVariable(name: "page", scope: !1476, file: !90, line: 532, type: !24)
!1478 = !DILocation(line: 0, scope: !1462)
!1479 = !DILocation(line: 526, column: 5, scope: !1462, atomGroup: 188, atomRank: 1)
!1480 = !DILocalVariable(name: "tbl", arg: 1, scope: !1481, file: !90, line: 492, type: !1465)
!1481 = distinct !DISubprogram(name: "Train_ClassLessons", scope: !90, file: !90, line: 492, type: !1482, scopeLine: 492, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1485, keyInstructions: true)
!1482 = !DISubroutineType(types: !1483)
!1483 = !{!1484, !1465, !19}
!1484 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!1485 = !{!1480, !1486, !1487}
!1486 = !DILocalVariable(name: "class", arg: 2, scope: !1481, file: !90, line: 492, type: !19)
!1487 = !DILocalVariable(name: "p", scope: !1481, file: !90, line: 493, type: !37)
!1488 = !DILocation(line: 0, scope: !1481, inlinedAt: !1489)
!1489 = distinct !DILocation(line: 527, column: 42, scope: !1472)
!1490 = !DILocation(line: 495, column: 5, scope: !1481, inlinedAt: !1489, atomGroup: 2, atomRank: 1)
!1491 = !DILocation(line: 0, scope: !1492, inlinedAt: !1489)
!1492 = distinct !DILexicalBlock(scope: !1481, file: !90, line: 495, column: 20)
!1493 = !DILocation(line: 500, column: 26, scope: !1492, inlinedAt: !1489, atomGroup: 5, atomRank: 2)
!1494 = !DILocation(line: 501, column: 9, scope: !1492, inlinedAt: !1489, atomGroup: 6, atomRank: 1)
!1495 = !DILocation(line: 503, column: 31, scope: !1492, inlinedAt: !1489, atomGroup: 7, atomRank: 2)
!1496 = !DILocation(line: 504, column: 9, scope: !1492, inlinedAt: !1489, atomGroup: 8, atomRank: 1)
!1497 = !DILocation(line: 0, scope: !1472)
!1498 = !DILocation(line: 530, column: 9, scope: !1472)
!1499 = !DILocation(line: 527, column: 38, scope: !1472, atomGroup: 4, atomRank: 1)
!1500 = !DILocation(line: 0, scope: !1476)
!1501 = !DILocation(line: 534, column: 28, scope: !1476)
!1502 = !DILocation(line: 534, column: 28, scope: !1476, atomGroup: 7, atomRank: 2)
!1503 = !DILocation(line: 534, column: 49, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1476, file: !90, line: 534, column: 13)
!1505 = !DILocation(line: 534, column: 46, scope: !1504)
!1506 = !DILocation(line: 534, column: 57, scope: !1504)
!1507 = !DILocation(line: 534, column: 44, scope: !1504, atomGroup: 185, atomRank: 1)
!1508 = !DILocation(line: 534, column: 13, scope: !1476, atomGroup: 186, atomRank: 1)
!1509 = !DILocalVariable(name: "tbl", arg: 1, scope: !1510, file: !90, line: 510, type: !1465)
!1510 = distinct !DISubprogram(name: "Train_IsSkipped", scope: !90, file: !90, line: 510, type: !1511, scopeLine: 510, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1513, keyInstructions: true)
!1511 = !DISubroutineType(types: !1512)
!1512 = !{!19, !1465, !24}
!1513 = !{!1509, !1514, !1515, !1516}
!1514 = !DILocalVariable(name: "page", arg: 2, scope: !1510, file: !90, line: 510, type: !24)
!1515 = !DILocalVariable(name: "found", scope: !1510, file: !90, line: 511, type: !19)
!1516 = !DILocalVariable(name: "i", scope: !1510, file: !90, line: 512, type: !24)
!1517 = !DILocation(line: 0, scope: !1510, inlinedAt: !1518)
!1518 = distinct !DILocation(line: 535, column: 22, scope: !1519)
!1519 = distinct !DILexicalBlock(scope: !1520, file: !90, line: 535, column: 21)
!1520 = distinct !DILexicalBlock(scope: !1504, file: !90, line: 534, column: 81)
!1521 = !DILocation(line: 514, column: 19, scope: !1522, inlinedAt: !1518, atomGroup: 182, atomRank: 1)
!1522 = distinct !DILexicalBlock(scope: !1510, file: !90, line: 514, column: 5)
!1523 = !DILocation(line: 514, column: 5, scope: !1510, inlinedAt: !1518, atomGroup: 183, atomRank: 1)
!1524 = !DILocation(line: 514, column: 5, scope: !1510, inlinedAt: !1518)
!1525 = !DILocation(line: 515, column: 13, scope: !1526, inlinedAt: !1518)
!1526 = distinct !DILexicalBlock(scope: !1527, file: !90, line: 515, column: 13)
!1527 = distinct !DILexicalBlock(scope: !1522, file: !90, line: 514, column: 40)
!1528 = !DILocation(line: 515, column: 26, scope: !1526, inlinedAt: !1518, atomGroup: 5, atomRank: 2)
!1529 = !DILocation(line: 515, column: 26, scope: !1526, inlinedAt: !1518, atomGroup: 254, atomRank: 2)
!1530 = !DILocation(line: 515, column: 26, scope: !1526, inlinedAt: !1518, atomGroup: 258, atomRank: 2)
!1531 = !DILocation(line: 515, column: 26, scope: !1526, inlinedAt: !1518, atomGroup: 262, atomRank: 2)
!1532 = !DILocation(line: 515, column: 26, scope: !1526, inlinedAt: !1518, atomGroup: 262, atomRank: 1)
!1533 = !DILocation(line: 514, column: 36, scope: !1522, inlinedAt: !1518, atomGroup: 263, atomRank: 2)
!1534 = !DILocation(line: 514, column: 5, scope: !1510, inlinedAt: !1518, atomGroup: 265, atomRank: 1)
!1535 = distinct !{!1535, !1524, !1536}
!1536 = !DILocation(line: 518, column: 5, scope: !1510, inlinedAt: !1518)
!1537 = !DILocation(line: 514, column: 5, scope: !1510, inlinedAt: !1518, atomGroup: 4, atomRank: 1)
!1538 = !DILocation(line: 515, column: 26, scope: !1526, inlinedAt: !1518, atomGroup: 250, atomRank: 2)
!1539 = !DILocation(line: 515, column: 26, scope: !1526, inlinedAt: !1518, atomGroup: 250, atomRank: 1)
!1540 = !DILocation(line: 514, column: 36, scope: !1522, inlinedAt: !1518, atomGroup: 251, atomRank: 2)
!1541 = !DILocation(line: 514, column: 5, scope: !1510, inlinedAt: !1518, atomGroup: 253, atomRank: 1)
!1542 = distinct !{!1542, !1543}
!1543 = !{!"llvm.loop.unroll.disable"}
!1544 = !DILocation(line: 515, column: 26, scope: !1526, inlinedAt: !1518, atomGroup: 5, atomRank: 1)
!1545 = !DILocation(line: 535, column: 22, scope: !1519, atomGroup: 10, atomRank: 2)
!1546 = !DILocation(line: 535, column: 21, scope: !1519, atomGroup: 10, atomRank: 1)
!1547 = !DILocation(line: 536, column: 21, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1519, file: !90, line: 535, column: 50)
!1549 = !DILocation(line: 536, column: 49, scope: !1548, atomGroup: 11, atomRank: 1)
!1550 = !DILocation(line: 537, column: 22, scope: !1548, atomGroup: 12, atomRank: 2)
!1551 = !DILocation(line: 534, column: 62, scope: !1504)
!1552 = !DILocation(line: 538, column: 17, scope: !1548)
!1553 = !DILocation(line: 534, column: 77, scope: !1504, atomGroup: 13, atomRank: 2)
!1554 = !DILocation(line: 534, column: 44, scope: !1504, atomGroup: 8, atomRank: 1)
!1555 = !DILocation(line: 534, column: 13, scope: !1476, atomGroup: 9, atomRank: 1)
!1556 = distinct !{!1556, !1557, !1558}
!1557 = !DILocation(line: 534, column: 13, scope: !1476)
!1558 = !DILocation(line: 539, column: 13, scope: !1476)
!1559 = !DILocation(line: 540, column: 19, scope: !1560, atomGroup: 15, atomRank: 2)
!1560 = distinct !DILexicalBlock(scope: !1476, file: !90, line: 540, column: 17)
!1561 = !DILocation(line: 540, column: 19, scope: !1560, atomGroup: 15, atomRank: 1)
!1562 = !DILocation(line: 541, column: 17, scope: !1563)
!1563 = distinct !DILexicalBlock(scope: !1560, file: !90, line: 540, column: 25)
!1564 = !DILocation(line: 541, column: 46, scope: !1563, atomGroup: 16, atomRank: 1)
!1565 = !DILocation(line: 542, column: 50, scope: !1563, atomGroup: 17, atomRank: 3)
!1566 = !DILocation(line: 542, column: 47, scope: !1563, atomGroup: 17, atomRank: 2)
!1567 = !DILocation(line: 542, column: 17, scope: !1563)
!1568 = !DILocation(line: 542, column: 45, scope: !1563, atomGroup: 17, atomRank: 1)
!1569 = !DILocation(line: 543, column: 50, scope: !1563)
!1570 = !DILocation(line: 543, column: 50, scope: !1563, atomGroup: 18, atomRank: 2)
!1571 = !DILocation(line: 543, column: 17, scope: !1563)
!1572 = !DILocation(line: 543, column: 45, scope: !1563, atomGroup: 18, atomRank: 1)
!1573 = !DILocation(line: 544, column: 22, scope: !1563, atomGroup: 19, atomRank: 2)
!1574 = !DILocation(line: 545, column: 13, scope: !1563)
!1575 = !DILocation(line: 546, column: 20, scope: !1576)
!1576 = distinct !DILexicalBlock(scope: !1476, file: !90, line: 546, column: 17)
!1577 = !DILocation(line: 546, column: 26, scope: !1576)
!1578 = !DILocation(line: 546, column: 26, scope: !1576, atomGroup: 20, atomRank: 2)
!1579 = !DILocation(line: 546, column: 26, scope: !1576, atomGroup: 20, atomRank: 1)
!1580 = !DILocation(line: 551, column: 9, scope: !1472)
!1581 = !DILocation(line: 551, column: 27, scope: !1472, atomGroup: 23, atomRank: 1)
!1582 = !DILocation(line: 526, column: 37, scope: !1473, atomGroup: 24, atomRank: 2)
!1583 = !DILocation(line: 526, column: 27, scope: !1473, atomGroup: 2, atomRank: 1)
!1584 = !DILocation(line: 526, column: 5, scope: !1462, atomGroup: 3, atomRank: 1)
!1585 = distinct !{!1585, !1586, !1587}
!1586 = !DILocation(line: 526, column: 5, scope: !1462)
!1587 = !DILocation(line: 552, column: 5, scope: !1462)
!1588 = !DILocation(line: 553, column: 1, scope: !1462, atomGroup: 26, atomRank: 1)
!1589 = distinct !DISubprogram(name: "Train_DrawTitle", scope: !90, file: !90, line: 558, type: !623, scopeLine: 558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1590, keyInstructions: true)
!1590 = !{!1591, !1592}
!1591 = !DILocalVariable(name: "uv", scope: !1589, file: !90, line: 559, type: !680)
!1592 = !DILocalVariable(name: "flash", scope: !1589, file: !90, line: 560, type: !527)
!1593 = distinct !DIAssignID()
!1594 = distinct !DIAssignID()
!1595 = !DILocation(line: 0, scope: !1589)
!1596 = !DILocation(line: 559, column: 5, scope: !1589)
!1597 = !DILocation(line: 560, column: 38, scope: !1589)
!1598 = !DILocation(line: 560, column: 46, scope: !1589)
!1599 = !DILocation(line: 562, column: 13, scope: !1589)
!1600 = !DILocation(line: 562, column: 28, scope: !1589, atomGroup: 2, atomRank: 2)
!1601 = !DILocation(line: 562, column: 8, scope: !1589)
!1602 = !DILocation(line: 562, column: 11, scope: !1589, atomGroup: 2, atomRank: 1)
!1603 = distinct !DIAssignID()
!1604 = !DILocation(line: 563, column: 19, scope: !1589, atomGroup: 3, atomRank: 2)
!1605 = !DILocation(line: 563, column: 8, scope: !1589)
!1606 = !DILocation(line: 563, column: 11, scope: !1589, atomGroup: 3, atomRank: 1)
!1607 = distinct !DIAssignID()
!1608 = !DILocation(line: 564, column: 11, scope: !1589, atomGroup: 4, atomRank: 1)
!1609 = distinct !DIAssignID()
!1610 = !DILocation(line: 565, column: 8, scope: !1589)
!1611 = !DILocation(line: 565, column: 11, scope: !1589, atomGroup: 5, atomRank: 1)
!1612 = distinct !DIAssignID()
!1613 = !DILocation(line: 566, column: 17, scope: !1589)
!1614 = !DILocation(line: 0, scope: !725, inlinedAt: !1615)
!1615 = distinct !DILocation(line: 566, column: 5, scope: !1589)
!1616 = !DILocation(line: 128, column: 5, scope: !725, inlinedAt: !1615)
!1617 = !DILocation(line: 130, column: 5, scope: !725, inlinedAt: !1615)
!1618 = !DILocation(line: 131, column: 5, scope: !725, inlinedAt: !1615)
!1619 = !DILocation(line: 132, column: 1, scope: !725, inlinedAt: !1615)
!1620 = !DILocation(line: 567, column: 1, scope: !1589)
!1621 = !DILocation(line: 567, column: 1, scope: !1589, atomGroup: 6, atomRank: 1)
!1622 = distinct !DISubprogram(name: "Train_DrawIconWin", scope: !90, file: !90, line: 570, type: !623, scopeLine: 570, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1623 = !DILocation(line: 571, column: 9, scope: !1624)
!1624 = distinct !DILexicalBlock(scope: !1622, file: !90, line: 571, column: 9)
!1625 = !DILocation(line: 571, column: 17, scope: !1624)
!1626 = !DILocation(line: 571, column: 23, scope: !1624, atomGroup: 1, atomRank: 2)
!1627 = !DILocation(line: 0, scope: !1624)
!1628 = !DILocation(line: 576, column: 5, scope: !1622)
!1629 = !DILocation(line: 577, column: 1, scope: !1622, atomGroup: 2, atomRank: 1)
!1630 = !DISubprogram(name: "IconWin_SetIcon", scope: !7, file: !7, line: 22, type: !572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1631 = !DISubprogram(name: "IconWin_Draw", scope: !29, file: !29, line: 124, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1632 = distinct !DISubprogram(name: "Train_DrawBg", scope: !90, file: !90, line: 580, type: !623, scopeLine: 580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1633, keyInstructions: true)
!1633 = !{!1634, !1635}
!1634 = !DILocalVariable(name: "ref", scope: !1632, file: !90, line: 581, type: !528)
!1635 = !DILocalVariable(name: "uv", scope: !1632, file: !90, line: 582, type: !680)
!1636 = distinct !DIAssignID()
!1637 = !DILocation(line: 0, scope: !1632)
!1638 = distinct !DIAssignID()
!1639 = !DILocation(line: 581, column: 5, scope: !1632)
!1640 = !DILocation(line: 582, column: 5, scope: !1632)
!1641 = !DILocation(line: 584, column: 11, scope: !1632, atomGroup: 1, atomRank: 1)
!1642 = distinct !DIAssignID()
!1643 = !DILocation(line: 585, column: 8, scope: !1632)
!1644 = !DILocation(line: 585, column: 11, scope: !1632, atomGroup: 2, atomRank: 1)
!1645 = distinct !DIAssignID()
!1646 = !DILocation(line: 586, column: 8, scope: !1632)
!1647 = !DILocation(line: 586, column: 11, scope: !1632, atomGroup: 3, atomRank: 1)
!1648 = distinct !DIAssignID()
!1649 = !DILocation(line: 587, column: 8, scope: !1632)
!1650 = !DILocation(line: 587, column: 11, scope: !1632, atomGroup: 4, atomRank: 1)
!1651 = distinct !DIAssignID()
!1652 = !DILocation(line: 588, column: 22, scope: !1632)
!1653 = !DILocation(line: 588, column: 30, scope: !1632)
!1654 = !DILocation(line: 588, column: 21, scope: !1632)
!1655 = !DILocation(line: 588, column: 5, scope: !1632)
!1656 = !DILocation(line: 589, column: 23, scope: !1632)
!1657 = !DILocation(line: 589, column: 31, scope: !1632)
!1658 = !DILocation(line: 589, column: 22, scope: !1632)
!1659 = !DILocation(line: 589, column: 61, scope: !1632)
!1660 = !DILocation(line: 589, column: 52, scope: !1632)
!1661 = !DILocation(line: 589, column: 5, scope: !1632)
!1662 = !DILocation(line: 590, column: 24, scope: !1632)
!1663 = !DILocation(line: 590, column: 32, scope: !1632)
!1664 = !DILocation(line: 590, column: 5, scope: !1632)
!1665 = !DILocation(line: 591, column: 1, scope: !1632)
!1666 = !DILocation(line: 591, column: 1, scope: !1632, atomGroup: 5, atomRank: 1)
!1667 = !DISubprogram(name: "FlashAnim_Scroll", scope: !29, file: !29, line: 115, type: !1668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1668 = !DISubroutineType(types: !1669)
!1669 = !{null, !670, !671, !728, !1670, !1670, !337, !337}
!1670 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !337, size: 64)
!1671 = !DISubprogram(name: "Sprite_DrawPicture", scope: !29, file: !29, line: 93, type: !1672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1672 = !DISubroutineType(types: !1673)
!1673 = !{null, !894, !19, !19, !19}
!1674 = distinct !DISubprogram(name: "Train_DrawGuides", scope: !90, file: !90, line: 594, type: !623, scopeLine: 594, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1675, keyInstructions: true)
!1675 = !{!1676, !1677, !1680, !1681, !1682, !1683, !1684}
!1676 = !DILocalVariable(name: "ref", scope: !1674, file: !90, line: 595, type: !528)
!1677 = !DILocalVariable(name: "guide", scope: !1674, file: !90, line: 596, type: !1678)
!1678 = !DICompositeType(tag: DW_TAG_array_type, baseType: !92, size: 4096, elements: !1679)
!1679 = !{!53, !525}
!1680 = !DILocalVariable(name: "eye", scope: !1674, file: !90, line: 597, type: !1678)
!1681 = !DILocalVariable(name: "mouth", scope: !1674, file: !90, line: 598, type: !1678)
!1682 = !DILocalVariable(name: "name", scope: !1674, file: !90, line: 599, type: !523)
!1683 = !DILocalVariable(name: "who", scope: !1674, file: !90, line: 600, type: !19)
!1684 = !DILocalVariable(name: "i", scope: !1674, file: !90, line: 601, type: !19)
!1685 = distinct !DIAssignID()
!1686 = !DILocation(line: 0, scope: !1674)
!1687 = distinct !DIAssignID()
!1688 = distinct !DIAssignID()
!1689 = distinct !DIAssignID()
!1690 = distinct !DIAssignID()
!1691 = !DILocation(line: 595, column: 5, scope: !1674)
!1692 = !DILocation(line: 596, column: 5, scope: !1674)
!1693 = !DILocation(line: 596, column: 10, scope: !1674, atomGroup: 1, atomRank: 1)
!1694 = distinct !DIAssignID()
!1695 = !DILocation(line: 597, column: 5, scope: !1674)
!1696 = !DILocation(line: 597, column: 10, scope: !1674, atomGroup: 2, atomRank: 1)
!1697 = distinct !DIAssignID()
!1698 = !DILocation(line: 598, column: 5, scope: !1674)
!1699 = !DILocation(line: 598, column: 10, scope: !1674, atomGroup: 3, atomRank: 1)
!1700 = distinct !DIAssignID()
!1701 = !DILocation(line: 599, column: 5, scope: !1674)
!1702 = !DILocation(line: 603, column: 11, scope: !1674)
!1703 = !DILocation(line: 603, column: 19, scope: !1674)
!1704 = !DILocation(line: 603, column: 25, scope: !1674, atomGroup: 4, atomRank: 3)
!1705 = !DILocation(line: 603, column: 25, scope: !1674, atomGroup: 4, atomRank: 2)
!1706 = !DILocation(line: 604, column: 5, scope: !1674, atomGroup: 192, atomRank: 1)
!1707 = !DILocation(line: 605, column: 31, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1709, file: !90, line: 604, column: 29)
!1709 = distinct !DILexicalBlock(scope: !1674, file: !90, line: 604, column: 5)
!1710 = !DILocation(line: 605, column: 39, scope: !1708)
!1711 = !DILocation(line: 605, column: 47, scope: !1708)
!1712 = !DILocation(line: 605, column: 9, scope: !1708)
!1713 = !DILocation(line: 606, column: 26, scope: !1708)
!1714 = !DILocation(line: 606, column: 34, scope: !1708)
!1715 = !DILocation(line: 606, column: 25, scope: !1708)
!1716 = !DILocation(line: 606, column: 9, scope: !1708)
!1717 = !DILocation(line: 607, column: 29, scope: !1708)
!1718 = !DILocation(line: 607, column: 37, scope: !1708)
!1719 = !DILocation(line: 607, column: 28, scope: !1708)
!1720 = !DILocation(line: 607, column: 9, scope: !1708)
!1721 = !DILocation(line: 608, column: 31, scope: !1708)
!1722 = !DILocation(line: 608, column: 39, scope: !1708)
!1723 = !DILocation(line: 608, column: 47, scope: !1708)
!1724 = !DILocation(line: 608, column: 9, scope: !1708)
!1725 = !DILocation(line: 609, column: 17, scope: !1726, atomGroup: 8, atomRank: 2)
!1726 = distinct !DILexicalBlock(scope: !1708, file: !90, line: 609, column: 13)
!1727 = !DILocation(line: 609, column: 17, scope: !1726, atomGroup: 8, atomRank: 1)
!1728 = !DILocation(line: 610, column: 30, scope: !1729)
!1729 = distinct !DILexicalBlock(scope: !1726, file: !90, line: 609, column: 23)
!1730 = !DILocation(line: 610, column: 38, scope: !1729)
!1731 = !DILocation(line: 610, column: 29, scope: !1729)
!1732 = !DILocation(line: 610, column: 13, scope: !1729)
!1733 = !DILocation(line: 611, column: 30, scope: !1729)
!1734 = !DILocation(line: 611, column: 38, scope: !1729)
!1735 = !DILocation(line: 611, column: 29, scope: !1729)
!1736 = !DILocation(line: 611, column: 69, scope: !1729)
!1737 = !DILocation(line: 611, column: 55, scope: !1729)
!1738 = !DILocation(line: 611, column: 54, scope: !1729)
!1739 = !DILocation(line: 611, column: 13, scope: !1729)
!1740 = !DILocation(line: 612, column: 37, scope: !1729)
!1741 = !DILocation(line: 612, column: 45, scope: !1729)
!1742 = !DILocation(line: 612, column: 53, scope: !1729)
!1743 = !DILocation(line: 612, column: 13, scope: !1729)
!1744 = !DILocation(line: 613, column: 30, scope: !1729)
!1745 = !DILocation(line: 613, column: 38, scope: !1729)
!1746 = !DILocation(line: 613, column: 29, scope: !1729)
!1747 = !DILocation(line: 613, column: 13, scope: !1729)
!1748 = !DILocation(line: 614, column: 33, scope: !1729)
!1749 = !DILocation(line: 614, column: 41, scope: !1729)
!1750 = !DILocation(line: 614, column: 32, scope: !1729)
!1751 = !DILocation(line: 614, column: 13, scope: !1729)
!1752 = !DILocation(line: 615, column: 37, scope: !1729)
!1753 = !DILocation(line: 615, column: 45, scope: !1729)
!1754 = !DILocation(line: 615, column: 53, scope: !1729)
!1755 = !DILocation(line: 615, column: 13, scope: !1729)
!1756 = !DILocation(line: 616, column: 30, scope: !1729)
!1757 = !DILocation(line: 616, column: 38, scope: !1729)
!1758 = !DILocation(line: 616, column: 29, scope: !1729)
!1759 = !DILocation(line: 616, column: 13, scope: !1729)
!1760 = !DILocation(line: 617, column: 17, scope: !1761)
!1761 = distinct !DILexicalBlock(scope: !1729, file: !90, line: 617, column: 17)
!1762 = !DILocation(line: 617, column: 34, scope: !1761, atomGroup: 9, atomRank: 2)
!1763 = !DILocation(line: 0, scope: !1761)
!1764 = !DILocation(line: 617, column: 34, scope: !1761, atomGroup: 9, atomRank: 1)
!1765 = !DILocation(line: 618, column: 72, scope: !1766)
!1766 = distinct !DILexicalBlock(scope: !1761, file: !90, line: 617, column: 40)
!1767 = !DILocation(line: 618, column: 58, scope: !1766)
!1768 = !DILocation(line: 618, column: 57, scope: !1766)
!1769 = !DILocation(line: 618, column: 17, scope: !1766)
!1770 = !DILocation(line: 619, column: 13, scope: !1766)
!1771 = !DILocation(line: 620, column: 17, scope: !1772)
!1772 = distinct !DILexicalBlock(scope: !1761, file: !90, line: 619, column: 20)
!1773 = !DILocation(line: 623, column: 26, scope: !1708)
!1774 = !DILocation(line: 623, column: 34, scope: !1708)
!1775 = !DILocation(line: 623, column: 25, scope: !1708)
!1776 = !DILocation(line: 623, column: 9, scope: !1708)
!1777 = !DILocation(line: 624, column: 27, scope: !1708)
!1778 = !DILocation(line: 624, column: 35, scope: !1708)
!1779 = !DILocation(line: 624, column: 26, scope: !1708)
!1780 = !DILocation(line: 624, column: 59, scope: !1708)
!1781 = !DILocation(line: 624, column: 51, scope: !1708)
!1782 = !DILocation(line: 624, column: 9, scope: !1708)
!1783 = !DILocation(line: 604, column: 5, scope: !1674, atomGroup: 7, atomRank: 1)
!1784 = distinct !{!1784, !1785, !1786}
!1785 = !DILocation(line: 604, column: 5, scope: !1674)
!1786 = !DILocation(line: 625, column: 5, scope: !1674)
!1787 = !DILocation(line: 626, column: 1, scope: !1674)
!1788 = !DILocation(line: 626, column: 1, scope: !1674, atomGroup: 12, atomRank: 1)
!1789 = !DISubprogram(name: "FlashAnim_Blink", scope: !29, file: !29, line: 110, type: !1790, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1790 = !DISubroutineType(types: !1791)
!1791 = !{null, !670, !671, !485, !19}
!1792 = !DISubprogram(name: "Voice_GetStat", scope: !29, file: !29, line: 126, type: !397, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1793 = !DISubprogram(name: "FlashAnim_Talk", scope: !29, file: !29, line: 111, type: !1790, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1794 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !29, file: !29, line: 112, type: !761, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1795 = distinct !DISubprogram(name: "Train_Init", scope: !90, file: !90, line: 643, type: !572, scopeLine: 643, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1796, keyInstructions: true)
!1796 = !{!1797, !1798, !1799, !1800, !1803, !1805, !1806, !1808, !1809, !1811, !1812}
!1797 = !DILocalVariable(name: "section", arg: 1, scope: !1795, file: !90, line: 643, type: !19)
!1798 = !DILocalVariable(name: "res", scope: !1795, file: !90, line: 644, type: !27)
!1799 = !DILocalVariable(name: "i", scope: !1795, file: !90, line: 645, type: !19)
!1800 = !DILocalVariable(name: "__r2l1", scope: !1801, file: !90, line: 691, type: !1802)
!1801 = distinct !DILexicalBlock(scope: !1795, file: !90, line: 691, column: 6)
!1802 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!1803 = !DILocalVariable(name: "__r2l2", scope: !1801, file: !90, line: 691, type: !1804)
!1804 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!1805 = !DILocalVariable(name: "__r2l3", scope: !1801, file: !90, line: 691, type: !527)
!1806 = !DILocalVariable(name: "__r2l4", scope: !1807, file: !90, line: 694, type: !27)
!1807 = distinct !DILexicalBlock(scope: !1795, file: !90, line: 694, column: 6)
!1808 = !DILocalVariable(name: "__r2l5", scope: !1807, file: !90, line: 694, type: !1804)
!1809 = !DILocalVariable(name: "__r2l6", scope: !1810, file: !90, line: 697, type: !19)
!1810 = distinct !DILexicalBlock(scope: !1795, file: !90, line: 697, column: 6)
!1811 = !DILocalVariable(name: "__r2l7", scope: !1810, file: !90, line: 697, type: !296)
!1812 = !DILocalVariable(name: "__r2l8", scope: !1810, file: !90, line: 697, type: !1804)
!1813 = distinct !DIAssignID()
!1814 = !DILocation(line: 0, scope: !1795)
!1815 = !DILocation(line: 644, column: 5, scope: !1795)
!1816 = distinct !DIAssignID()
!1817 = !DILocation(line: 647, column: 14, scope: !1795, atomGroup: 2, atomRank: 3)
!1818 = !DILocation(line: 647, column: 14, scope: !1795, atomGroup: 2, atomRank: 2)
!1819 = !DILocation(line: 647, column: 12, scope: !1795, atomGroup: 2, atomRank: 1)
!1820 = !DILocation(line: 648, column: 5, scope: !1795)
!1821 = !DILocation(line: 649, column: 67, scope: !1795)
!1822 = !DILocation(line: 649, column: 82, scope: !1795)
!1823 = !DILocation(line: 649, column: 134, scope: !1795)
!1824 = !DILocation(line: 649, column: 78, scope: !1795, atomGroup: 3, atomRank: 2)
!1825 = !DILocation(line: 649, column: 5, scope: !1795)
!1826 = !DILocation(line: 649, column: 18, scope: !1795, atomGroup: 3, atomRank: 1)
!1827 = !DILocation(line: 650, column: 33, scope: !1795)
!1828 = !DILocation(line: 650, column: 41, scope: !1795)
!1829 = !DILocation(line: 650, column: 19, scope: !1795, atomGroup: 4, atomRank: 3)
!1830 = !DILocation(line: 650, column: 19, scope: !1795, atomGroup: 4, atomRank: 2)
!1831 = !DILocation(line: 650, column: 5, scope: !1795)
!1832 = !DILocation(line: 650, column: 13, scope: !1795)
!1833 = !DILocation(line: 650, column: 17, scope: !1795, atomGroup: 4, atomRank: 1)
!1834 = !DILocalVariable(name: "n", arg: 1, scope: !1835, file: !90, line: 632, type: !19)
!1835 = distinct !DISubprogram(name: "Train_Section", scope: !90, file: !90, line: 632, type: !1836, scopeLine: 632, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1838, keyInstructions: true)
!1836 = !DISubroutineType(types: !1837)
!1837 = !{!1804, !19, !758}
!1838 = !{!1834, !1839}
!1839 = !DILocalVariable(name: "host", arg: 2, scope: !1835, file: !90, line: 632, type: !758)
!1840 = !DILocation(line: 0, scope: !1835, inlinedAt: !1841)
!1841 = distinct !DILocation(line: 651, column: 38, scope: !1795)
!1842 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !1841)
!1843 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !1841)
!1844 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !1841)
!1845 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !1841)
!1846 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !1841, atomGroup: 1, atomRank: 3)
!1847 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !1841, atomGroup: 1, atomRank: 2)
!1848 = !DILocation(line: 651, column: 9, scope: !1795, atomGroup: 5, atomRank: 1)
!1849 = distinct !DIAssignID()
!1850 = !DILocation(line: 651, column: 95, scope: !1795)
!1851 = !DILocation(line: 652, column: 18, scope: !1795, atomGroup: 6, atomRank: 2)
!1852 = !DILocation(line: 652, column: 5, scope: !1795)
!1853 = !DILocation(line: 652, column: 13, scope: !1795)
!1854 = !DILocation(line: 652, column: 16, scope: !1795, atomGroup: 6, atomRank: 1)
!1855 = !DILocation(line: 0, scope: !1835, inlinedAt: !1856)
!1856 = distinct !DILocation(line: 653, column: 38, scope: !1795)
!1857 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !1856)
!1858 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !1856)
!1859 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !1856)
!1860 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !1856)
!1861 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !1856, atomGroup: 1, atomRank: 3)
!1862 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !1856, atomGroup: 1, atomRank: 2)
!1863 = !DILocation(line: 653, column: 9, scope: !1795, atomGroup: 7, atomRank: 1)
!1864 = distinct !DIAssignID()
!1865 = !DILocation(line: 653, column: 103, scope: !1795)
!1866 = !DILocation(line: 654, column: 24, scope: !1795)
!1867 = !DILocation(line: 654, column: 30, scope: !1795)
!1868 = !DILocation(line: 654, column: 5, scope: !1795)
!1869 = !DILocation(line: 654, column: 13, scope: !1795)
!1870 = !DILocation(line: 654, column: 20, scope: !1795, atomGroup: 8, atomRank: 1)
!1871 = !DILocation(line: 655, column: 24, scope: !1795)
!1872 = !DILocation(line: 655, column: 30, scope: !1795)
!1873 = !DILocation(line: 655, column: 34, scope: !1795, atomGroup: 9, atomRank: 2)
!1874 = !DILocation(line: 655, column: 5, scope: !1795)
!1875 = !DILocation(line: 655, column: 20, scope: !1795, atomGroup: 9, atomRank: 1)
!1876 = !DILocation(line: 656, column: 24, scope: !1795)
!1877 = !DILocation(line: 656, column: 30, scope: !1795)
!1878 = !DILocation(line: 656, column: 34, scope: !1795, atomGroup: 10, atomRank: 2)
!1879 = !DILocation(line: 656, column: 5, scope: !1795)
!1880 = !DILocation(line: 656, column: 20, scope: !1795, atomGroup: 10, atomRank: 1)
!1881 = !DILocation(line: 657, column: 24, scope: !1795)
!1882 = !DILocation(line: 657, column: 30, scope: !1795)
!1883 = !DILocation(line: 657, column: 34, scope: !1795, atomGroup: 11, atomRank: 2)
!1884 = !DILocation(line: 657, column: 5, scope: !1795)
!1885 = !DILocation(line: 657, column: 20, scope: !1795, atomGroup: 11, atomRank: 1)
!1886 = !DILocation(line: 658, column: 25, scope: !1795)
!1887 = !DILocation(line: 658, column: 31, scope: !1795)
!1888 = !DILocation(line: 658, column: 35, scope: !1795, atomGroup: 12, atomRank: 2)
!1889 = !DILocation(line: 658, column: 5, scope: !1795)
!1890 = !DILocation(line: 658, column: 21, scope: !1795, atomGroup: 12, atomRank: 1)
!1891 = !DILocation(line: 659, column: 25, scope: !1795)
!1892 = !DILocation(line: 659, column: 31, scope: !1795)
!1893 = !DILocation(line: 659, column: 35, scope: !1795, atomGroup: 13, atomRank: 2)
!1894 = !DILocation(line: 659, column: 5, scope: !1795)
!1895 = !DILocation(line: 659, column: 21, scope: !1795, atomGroup: 13, atomRank: 1)
!1896 = !DILocation(line: 660, column: 25, scope: !1795)
!1897 = !DILocation(line: 660, column: 31, scope: !1795)
!1898 = !DILocation(line: 660, column: 35, scope: !1795, atomGroup: 14, atomRank: 2)
!1899 = !DILocation(line: 660, column: 5, scope: !1795)
!1900 = !DILocation(line: 660, column: 21, scope: !1795, atomGroup: 14, atomRank: 1)
!1901 = !DILocation(line: 661, column: 25, scope: !1795)
!1902 = !DILocation(line: 661, column: 31, scope: !1795)
!1903 = !DILocation(line: 661, column: 35, scope: !1795, atomGroup: 15, atomRank: 2)
!1904 = !DILocation(line: 661, column: 5, scope: !1795)
!1905 = !DILocation(line: 661, column: 21, scope: !1795, atomGroup: 15, atomRank: 1)
!1906 = !DILocation(line: 662, column: 25, scope: !1795)
!1907 = !DILocation(line: 662, column: 31, scope: !1795)
!1908 = !DILocation(line: 662, column: 35, scope: !1795, atomGroup: 16, atomRank: 2)
!1909 = !DILocation(line: 662, column: 5, scope: !1795)
!1910 = !DILocation(line: 662, column: 21, scope: !1795, atomGroup: 16, atomRank: 1)
!1911 = !DILocation(line: 663, column: 25, scope: !1795)
!1912 = !DILocation(line: 663, column: 31, scope: !1795)
!1913 = !DILocation(line: 663, column: 35, scope: !1795, atomGroup: 17, atomRank: 2)
!1914 = !DILocation(line: 663, column: 5, scope: !1795)
!1915 = !DILocation(line: 663, column: 21, scope: !1795, atomGroup: 17, atomRank: 1)
!1916 = !DILocation(line: 664, column: 25, scope: !1795)
!1917 = !DILocation(line: 664, column: 31, scope: !1795)
!1918 = !DILocation(line: 664, column: 35, scope: !1795, atomGroup: 18, atomRank: 2)
!1919 = !DILocation(line: 664, column: 5, scope: !1795)
!1920 = !DILocation(line: 664, column: 21, scope: !1795, atomGroup: 18, atomRank: 1)
!1921 = !DILocation(line: 665, column: 25, scope: !1795)
!1922 = !DILocation(line: 665, column: 31, scope: !1795)
!1923 = !DILocation(line: 665, column: 35, scope: !1795, atomGroup: 19, atomRank: 2)
!1924 = !DILocation(line: 665, column: 5, scope: !1795)
!1925 = !DILocation(line: 665, column: 21, scope: !1795, atomGroup: 19, atomRank: 1)
!1926 = !DILocation(line: 666, column: 25, scope: !1795)
!1927 = !DILocation(line: 666, column: 31, scope: !1795)
!1928 = !DILocation(line: 666, column: 35, scope: !1795, atomGroup: 20, atomRank: 2)
!1929 = !DILocation(line: 666, column: 5, scope: !1795)
!1930 = !DILocation(line: 666, column: 21, scope: !1795, atomGroup: 20, atomRank: 1)
!1931 = !DILocation(line: 667, column: 25, scope: !1795)
!1932 = !DILocation(line: 667, column: 31, scope: !1795)
!1933 = !DILocation(line: 667, column: 35, scope: !1795, atomGroup: 21, atomRank: 2)
!1934 = !DILocation(line: 667, column: 5, scope: !1795)
!1935 = !DILocation(line: 667, column: 21, scope: !1795, atomGroup: 21, atomRank: 1)
!1936 = !DILocation(line: 668, column: 25, scope: !1795)
!1937 = !DILocation(line: 668, column: 31, scope: !1795)
!1938 = !DILocation(line: 668, column: 35, scope: !1795, atomGroup: 22, atomRank: 2)
!1939 = !DILocation(line: 668, column: 5, scope: !1795)
!1940 = !DILocation(line: 668, column: 21, scope: !1795, atomGroup: 22, atomRank: 1)
!1941 = !DILocation(line: 669, column: 25, scope: !1795)
!1942 = !DILocation(line: 669, column: 31, scope: !1795)
!1943 = !DILocation(line: 669, column: 35, scope: !1795, atomGroup: 23, atomRank: 2)
!1944 = !DILocation(line: 669, column: 5, scope: !1795)
!1945 = !DILocation(line: 669, column: 21, scope: !1795, atomGroup: 23, atomRank: 1)
!1946 = !DILocation(line: 0, scope: !1835, inlinedAt: !1947)
!1947 = distinct !DILocation(line: 670, column: 38, scope: !1795)
!1948 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !1947)
!1949 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !1947)
!1950 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !1947)
!1951 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !1947)
!1952 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !1947, atomGroup: 1, atomRank: 3)
!1953 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !1947, atomGroup: 1, atomRank: 2)
!1954 = !DILocation(line: 670, column: 9, scope: !1795, atomGroup: 24, atomRank: 1)
!1955 = distinct !DIAssignID()
!1956 = !DILocation(line: 670, column: 112, scope: !1795)
!1957 = !DILocation(line: 671, column: 24, scope: !1795)
!1958 = !DILocation(line: 671, column: 30, scope: !1795)
!1959 = !DILocation(line: 671, column: 5, scope: !1795)
!1960 = !DILocation(line: 671, column: 20, scope: !1795, atomGroup: 25, atomRank: 1)
!1961 = !DILocation(line: 672, column: 24, scope: !1795)
!1962 = !DILocation(line: 672, column: 30, scope: !1795)
!1963 = !DILocation(line: 672, column: 34, scope: !1795, atomGroup: 26, atomRank: 2)
!1964 = !DILocation(line: 672, column: 5, scope: !1795)
!1965 = !DILocation(line: 672, column: 20, scope: !1795, atomGroup: 26, atomRank: 1)
!1966 = !DILocation(line: 673, column: 24, scope: !1795)
!1967 = !DILocation(line: 673, column: 30, scope: !1795)
!1968 = !DILocation(line: 673, column: 34, scope: !1795, atomGroup: 27, atomRank: 2)
!1969 = !DILocation(line: 673, column: 5, scope: !1795)
!1970 = !DILocation(line: 673, column: 20, scope: !1795, atomGroup: 27, atomRank: 1)
!1971 = !DILocation(line: 674, column: 24, scope: !1795)
!1972 = !DILocation(line: 674, column: 30, scope: !1795)
!1973 = !DILocation(line: 674, column: 34, scope: !1795, atomGroup: 28, atomRank: 2)
!1974 = !DILocation(line: 674, column: 5, scope: !1795)
!1975 = !DILocation(line: 674, column: 20, scope: !1795, atomGroup: 28, atomRank: 1)
!1976 = !DILocation(line: 0, scope: !1835, inlinedAt: !1977)
!1977 = distinct !DILocation(line: 675, column: 38, scope: !1795)
!1978 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !1977)
!1979 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !1977)
!1980 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !1977)
!1981 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !1977)
!1982 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !1977, atomGroup: 1, atomRank: 3)
!1983 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !1977, atomGroup: 1, atomRank: 2)
!1984 = !DILocation(line: 675, column: 9, scope: !1795, atomGroup: 29, atomRank: 1)
!1985 = distinct !DIAssignID()
!1986 = !DILocation(line: 675, column: 107, scope: !1795)
!1987 = !DILocation(line: 676, column: 25, scope: !1795)
!1988 = !DILocation(line: 676, column: 31, scope: !1795)
!1989 = !DILocation(line: 676, column: 5, scope: !1795)
!1990 = !DILocation(line: 676, column: 21, scope: !1795, atomGroup: 30, atomRank: 1)
!1991 = !DILocation(line: 677, column: 25, scope: !1795)
!1992 = !DILocation(line: 677, column: 31, scope: !1795)
!1993 = !DILocation(line: 677, column: 35, scope: !1795, atomGroup: 31, atomRank: 2)
!1994 = !DILocation(line: 677, column: 5, scope: !1795)
!1995 = !DILocation(line: 677, column: 21, scope: !1795, atomGroup: 31, atomRank: 1)
!1996 = !DILocation(line: 0, scope: !1835, inlinedAt: !1997)
!1997 = distinct !DILocation(line: 678, column: 38, scope: !1795)
!1998 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !1997)
!1999 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !1997)
!2000 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !1997)
!2001 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !1997)
!2002 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !1997, atomGroup: 1, atomRank: 3)
!2003 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !1997, atomGroup: 1, atomRank: 2)
!2004 = !DILocation(line: 678, column: 9, scope: !1795, atomGroup: 32, atomRank: 1)
!2005 = distinct !DIAssignID()
!2006 = !DILocation(line: 678, column: 113, scope: !1795)
!2007 = !DILocation(line: 679, column: 25, scope: !1795)
!2008 = !DILocation(line: 679, column: 31, scope: !1795)
!2009 = !DILocation(line: 679, column: 5, scope: !1795)
!2010 = !DILocation(line: 679, column: 21, scope: !1795, atomGroup: 33, atomRank: 1)
!2011 = !DILocation(line: 0, scope: !1835, inlinedAt: !2012)
!2012 = distinct !DILocation(line: 680, column: 38, scope: !1795)
!2013 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2012)
!2014 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2012)
!2015 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2012)
!2016 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2012)
!2017 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2012, atomGroup: 1, atomRank: 3)
!2018 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !2012, atomGroup: 1, atomRank: 2)
!2019 = !DILocation(line: 680, column: 9, scope: !1795, atomGroup: 34, atomRank: 1)
!2020 = distinct !DIAssignID()
!2021 = !DILocation(line: 680, column: 107, scope: !1795)
!2022 = !DILocation(line: 681, column: 25, scope: !1795)
!2023 = !DILocation(line: 681, column: 31, scope: !1795)
!2024 = !DILocation(line: 681, column: 5, scope: !1795)
!2025 = !DILocation(line: 681, column: 21, scope: !1795, atomGroup: 35, atomRank: 1)
!2026 = !DILocation(line: 682, column: 25, scope: !1795)
!2027 = !DILocation(line: 682, column: 31, scope: !1795)
!2028 = !DILocation(line: 682, column: 35, scope: !1795, atomGroup: 36, atomRank: 2)
!2029 = !DILocation(line: 682, column: 5, scope: !1795)
!2030 = !DILocation(line: 682, column: 21, scope: !1795, atomGroup: 36, atomRank: 1)
!2031 = !DILocation(line: 683, column: 25, scope: !1795)
!2032 = !DILocation(line: 683, column: 31, scope: !1795)
!2033 = !DILocation(line: 683, column: 35, scope: !1795, atomGroup: 37, atomRank: 2)
!2034 = !DILocation(line: 683, column: 5, scope: !1795)
!2035 = !DILocation(line: 683, column: 21, scope: !1795, atomGroup: 37, atomRank: 1)
!2036 = !DILocation(line: 0, scope: !1835, inlinedAt: !2037)
!2037 = distinct !DILocation(line: 684, column: 38, scope: !1795)
!2038 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2037)
!2039 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2037)
!2040 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2037)
!2041 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2037)
!2042 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2037, atomGroup: 1, atomRank: 3)
!2043 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !2037, atomGroup: 1, atomRank: 2)
!2044 = !DILocation(line: 684, column: 9, scope: !1795, atomGroup: 38, atomRank: 1)
!2045 = distinct !DIAssignID()
!2046 = !DILocation(line: 684, column: 104, scope: !1795)
!2047 = !DILocation(line: 685, column: 25, scope: !1795)
!2048 = !DILocation(line: 685, column: 31, scope: !1795)
!2049 = !DILocation(line: 685, column: 5, scope: !1795)
!2050 = !DILocation(line: 685, column: 21, scope: !1795, atomGroup: 39, atomRank: 1)
!2051 = !DILocation(line: 686, column: 25, scope: !1795)
!2052 = !DILocation(line: 686, column: 31, scope: !1795)
!2053 = !DILocation(line: 686, column: 35, scope: !1795, atomGroup: 40, atomRank: 2)
!2054 = !DILocation(line: 686, column: 5, scope: !1795)
!2055 = !DILocation(line: 686, column: 21, scope: !1795, atomGroup: 40, atomRank: 1)
!2056 = !DILocation(line: 687, column: 25, scope: !1795)
!2057 = !DILocation(line: 687, column: 31, scope: !1795)
!2058 = !DILocation(line: 687, column: 35, scope: !1795, atomGroup: 41, atomRank: 2)
!2059 = !DILocation(line: 687, column: 5, scope: !1795)
!2060 = !DILocation(line: 687, column: 21, scope: !1795, atomGroup: 41, atomRank: 1)
!2061 = !DILocation(line: 688, column: 25, scope: !1795)
!2062 = !DILocation(line: 688, column: 31, scope: !1795)
!2063 = !DILocation(line: 688, column: 35, scope: !1795, atomGroup: 42, atomRank: 2)
!2064 = !DILocation(line: 688, column: 5, scope: !1795)
!2065 = !DILocation(line: 688, column: 21, scope: !1795, atomGroup: 42, atomRank: 1)
!2066 = !DILocation(line: 689, column: 25, scope: !1795)
!2067 = !DILocation(line: 689, column: 31, scope: !1795)
!2068 = !DILocation(line: 689, column: 35, scope: !1795, atomGroup: 43, atomRank: 2)
!2069 = !DILocation(line: 689, column: 5, scope: !1795)
!2070 = !DILocation(line: 689, column: 21, scope: !1795, atomGroup: 43, atomRank: 1)
!2071 = !DILocation(line: 690, column: 5, scope: !1795)
!2072 = !DILocation(line: 690, column: 21, scope: !1795, atomGroup: 44, atomRank: 1)
!2073 = !DILocation(line: 691, column: 30, scope: !1801)
!2074 = !DILocation(line: 691, column: 38, scope: !1801)
!2075 = !DILocation(line: 0, scope: !1801)
!2076 = !DILocation(line: 0, scope: !1835, inlinedAt: !2077)
!2077 = distinct !DILocation(line: 691, column: 66, scope: !1801)
!2078 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2077)
!2079 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2077)
!2080 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2077)
!2081 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2077, atomGroup: 1, atomRank: 3)
!2082 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !2077, atomGroup: 1, atomRank: 2)
!2083 = !DILocation(line: 691, column: 170, scope: !1801)
!2084 = !DILocation(line: 691, column: 194, scope: !1801)
!2085 = !DILocation(line: 691, column: 210, scope: !1801)
!2086 = !DILocation(line: 691, column: 181, scope: !1801)
!2087 = !DILocation(line: 692, column: 17, scope: !1795)
!2088 = !DILocation(line: 692, column: 25, scope: !1795)
!2089 = !DILocation(line: 692, column: 16, scope: !1795)
!2090 = !DILocation(line: 692, column: 5, scope: !1795)
!2091 = !DILocation(line: 0, scope: !1835, inlinedAt: !2092)
!2092 = distinct !DILocation(line: 693, column: 38, scope: !1795)
!2093 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2092)
!2094 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2092)
!2095 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2092)
!2096 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2092)
!2097 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2092, atomGroup: 1, atomRank: 3)
!2098 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !2092, atomGroup: 1, atomRank: 2)
!2099 = !DILocation(line: 693, column: 9, scope: !1795, atomGroup: 48, atomRank: 1)
!2100 = distinct !DIAssignID()
!2101 = !DILocation(line: 693, column: 101, scope: !1795)
!2102 = !DILocation(line: 694, column: 30, scope: !1807, atomGroup: 49, atomRank: 2)
!2103 = !DILocation(line: 0, scope: !1807)
!2104 = !DILocation(line: 0, scope: !1835, inlinedAt: !2105)
!2105 = distinct !DILocation(line: 694, column: 58, scope: !1807)
!2106 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2105)
!2107 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2105)
!2108 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2105)
!2109 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2105)
!2110 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2105, atomGroup: 1, atomRank: 3)
!2111 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !2105, atomGroup: 1, atomRank: 2)
!2112 = !DILocation(line: 694, column: 146, scope: !1807)
!2113 = !DILocation(line: 694, column: 125, scope: !1807)
!2114 = !DILocation(line: 0, scope: !1835, inlinedAt: !2115)
!2115 = distinct !DILocation(line: 695, column: 26, scope: !1795)
!2116 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2115)
!2117 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2115)
!2118 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2115)
!2119 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2115)
!2120 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2115, atomGroup: 1, atomRank: 3)
!2121 = !DILocation(line: 695, column: 13, scope: !1795)
!2122 = !DILocation(line: 695, column: 24, scope: !1795, atomGroup: 51, atomRank: 1)
!2123 = !DILocation(line: 0, scope: !1835, inlinedAt: !2124)
!2124 = distinct !DILocation(line: 696, column: 26, scope: !1795)
!2125 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2124)
!2126 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2124)
!2127 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2124)
!2128 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2124)
!2129 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2124, atomGroup: 1, atomRank: 3)
!2130 = !DILocation(line: 696, column: 5, scope: !1795)
!2131 = !DILocation(line: 696, column: 24, scope: !1795, atomGroup: 52, atomRank: 1)
!2132 = !DILocation(line: 697, column: 35, scope: !1810)
!2133 = !DILocation(line: 697, column: 43, scope: !1810)
!2134 = !DILocation(line: 697, column: 30, scope: !1810, atomGroup: 53, atomRank: 2)
!2135 = !DILocation(line: 0, scope: !1810)
!2136 = !DILocation(line: 697, column: 82, scope: !1810)
!2137 = !DILocation(line: 697, column: 74, scope: !1810, atomGroup: 54, atomRank: 2)
!2138 = !DILocation(line: 0, scope: !1835, inlinedAt: !2139)
!2139 = distinct !DILocation(line: 697, column: 117, scope: !1810)
!2140 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2139)
!2141 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2139)
!2142 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2139)
!2143 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2139, atomGroup: 1, atomRank: 3)
!2144 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !2139, atomGroup: 1, atomRank: 2)
!2145 = !DILocation(line: 697, column: 204, scope: !1810)
!2146 = !DILocation(line: 697, column: 184, scope: !1810)
!2147 = !DILocation(line: 0, scope: !1835, inlinedAt: !2148)
!2148 = distinct !DILocation(line: 698, column: 26, scope: !1795)
!2149 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2148)
!2150 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2148)
!2151 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2148)
!2152 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2148)
!2153 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2148, atomGroup: 1, atomRank: 3)
!2154 = !DILocation(line: 698, column: 13, scope: !1795)
!2155 = !DILocation(line: 698, column: 24, scope: !1795, atomGroup: 56, atomRank: 1)
!2156 = !DILocation(line: 0, scope: !1835, inlinedAt: !2157)
!2157 = distinct !DILocation(line: 699, column: 26, scope: !1795)
!2158 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2157)
!2159 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2157)
!2160 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2157)
!2161 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2157)
!2162 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2157, atomGroup: 1, atomRank: 3)
!2163 = !DILocation(line: 699, column: 13, scope: !1795)
!2164 = !DILocation(line: 699, column: 24, scope: !1795, atomGroup: 57, atomRank: 1)
!2165 = !DILocation(line: 0, scope: !1835, inlinedAt: !2166)
!2166 = distinct !DILocation(line: 700, column: 20, scope: !1795)
!2167 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2166)
!2168 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2166)
!2169 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2166)
!2170 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2166)
!2171 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2166, atomGroup: 1, atomRank: 3)
!2172 = !DILocation(line: 700, column: 13, scope: !1795)
!2173 = !DILocation(line: 700, column: 18, scope: !1795, atomGroup: 58, atomRank: 1)
!2174 = !DILocation(line: 701, column: 5, scope: !1795, atomGroup: 194, atomRank: 1)
!2175 = !DILocation(line: 702, column: 23, scope: !2176)
!2176 = distinct !DILexicalBlock(scope: !2177, file: !90, line: 701, column: 29)
!2177 = distinct !DILexicalBlock(scope: !1795, file: !90, line: 701, column: 5)
!2178 = !DILocation(line: 702, column: 31, scope: !2176)
!2179 = !DILocation(line: 702, column: 22, scope: !2176)
!2180 = !DILocation(line: 702, column: 47, scope: !2176)
!2181 = !DILocation(line: 702, column: 39, scope: !2176)
!2182 = !DILocation(line: 702, column: 9, scope: !2176)
!2183 = !DILocation(line: 703, column: 33, scope: !2176)
!2184 = !DILocation(line: 703, column: 41, scope: !2176)
!2185 = !DILocation(line: 703, column: 32, scope: !2176)
!2186 = !DILocation(line: 703, column: 9, scope: !2176)
!2187 = !DILocation(line: 704, column: 29, scope: !2176)
!2188 = !DILocation(line: 704, column: 37, scope: !2176)
!2189 = !DILocation(line: 704, column: 28, scope: !2176)
!2190 = !DILocation(line: 704, column: 9, scope: !2176)
!2191 = !DILocation(line: 705, column: 26, scope: !2176)
!2192 = !DILocation(line: 705, column: 34, scope: !2176)
!2193 = !DILocation(line: 705, column: 25, scope: !2176)
!2194 = !DILocation(line: 705, column: 9, scope: !2176)
!2195 = !DILocation(line: 701, column: 25, scope: !2177, atomGroup: 62, atomRank: 2)
!2196 = !DILocation(line: 701, column: 19, scope: !2177, atomGroup: 60, atomRank: 1)
!2197 = !DILocation(line: 701, column: 5, scope: !1795, atomGroup: 61, atomRank: 1)
!2198 = distinct !{!2198, !2199, !2200}
!2199 = !DILocation(line: 701, column: 5, scope: !1795)
!2200 = !DILocation(line: 706, column: 5, scope: !1795)
!2201 = !DILocation(line: 0, scope: !1835, inlinedAt: !2202)
!2202 = distinct !DILocation(line: 707, column: 24, scope: !1795)
!2203 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2202)
!2204 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2202)
!2205 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2202)
!2206 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2202)
!2207 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2202, atomGroup: 1, atomRank: 3)
!2208 = !DILocation(line: 707, column: 13, scope: !1795)
!2209 = !DILocation(line: 707, column: 22, scope: !1795, atomGroup: 64, atomRank: 1)
!2210 = !DILocation(line: 0, scope: !1835, inlinedAt: !2211)
!2211 = distinct !DILocation(line: 708, column: 58, scope: !1795)
!2212 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2211)
!2213 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2211)
!2214 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2211)
!2215 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2211)
!2216 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2211, atomGroup: 1, atomRank: 3)
!2217 = !DILocation(line: 708, column: 13, scope: !1795)
!2218 = !DILocation(line: 708, column: 25, scope: !1795, atomGroup: 65, atomRank: 1)
!2219 = !DILocation(line: 0, scope: !1835, inlinedAt: !2220)
!2220 = distinct !DILocation(line: 709, column: 48, scope: !1795)
!2221 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2220)
!2222 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2220)
!2223 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2220)
!2224 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2220)
!2225 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2220, atomGroup: 1, atomRank: 3)
!2226 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !2220, atomGroup: 1, atomRank: 2)
!2227 = !DILocation(line: 709, column: 114, scope: !1795, atomGroup: 66, atomRank: 3)
!2228 = !DILocation(line: 709, column: 24, scope: !1795, atomGroup: 66, atomRank: 2)
!2229 = !DILocation(line: 709, column: 17, scope: !1795)
!2230 = !DILocation(line: 709, column: 22, scope: !1795, atomGroup: 66, atomRank: 1)
!2231 = !DILocation(line: 0, scope: !1835, inlinedAt: !2232)
!2232 = distinct !DILocation(line: 710, column: 51, scope: !1795)
!2233 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2232)
!2234 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2232)
!2235 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2232)
!2236 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2232)
!2237 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2232, atomGroup: 1, atomRank: 3)
!2238 = !DILocation(line: 710, column: 27, scope: !1795, atomGroup: 67, atomRank: 2)
!2239 = !DILocation(line: 710, column: 17, scope: !1795)
!2240 = !DILocation(line: 710, column: 25, scope: !1795, atomGroup: 67, atomRank: 1)
!2241 = !DILocation(line: 0, scope: !1835, inlinedAt: !2242)
!2242 = distinct !DILocation(line: 711, column: 51, scope: !1795)
!2243 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2242)
!2244 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2242)
!2245 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2242)
!2246 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2242)
!2247 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2242, atomGroup: 1, atomRank: 3)
!2248 = !DILocation(line: 633, column: 12, scope: !1835, inlinedAt: !2242, atomGroup: 1, atomRank: 2)
!2249 = !DILocation(line: 711, column: 122, scope: !1795, atomGroup: 68, atomRank: 3)
!2250 = !DILocation(line: 711, column: 27, scope: !1795, atomGroup: 68, atomRank: 2)
!2251 = !DILocation(line: 711, column: 17, scope: !1795)
!2252 = !DILocation(line: 711, column: 25, scope: !1795, atomGroup: 68, atomRank: 1)
!2253 = !DILocation(line: 0, scope: !1835, inlinedAt: !2254)
!2254 = distinct !DILocation(line: 712, column: 54, scope: !1795)
!2255 = !DILocation(line: 633, column: 36, scope: !1835, inlinedAt: !2254)
!2256 = !DILocation(line: 633, column: 44, scope: !1835, inlinedAt: !2254)
!2257 = !DILocation(line: 633, column: 53, scope: !1835, inlinedAt: !2254)
!2258 = !DILocation(line: 633, column: 101, scope: !1835, inlinedAt: !2254)
!2259 = !DILocation(line: 633, column: 49, scope: !1835, inlinedAt: !2254, atomGroup: 1, atomRank: 3)
!2260 = !DILocation(line: 712, column: 30, scope: !1795, atomGroup: 69, atomRank: 2)
!2261 = !DILocation(line: 712, column: 17, scope: !1795)
!2262 = !DILocation(line: 712, column: 28, scope: !1795, atomGroup: 69, atomRank: 1)
!2263 = !DILocation(line: 713, column: 25, scope: !1795, atomGroup: 70, atomRank: 3)
!2264 = !DILocation(line: 713, column: 25, scope: !1795, atomGroup: 70, atomRank: 2)
!2265 = !DILocation(line: 713, column: 5, scope: !1795)
!2266 = !DILocation(line: 713, column: 13, scope: !1795)
!2267 = !DILocation(line: 713, column: 23, scope: !1795, atomGroup: 70, atomRank: 1)
!2268 = !DILocation(line: 714, column: 24, scope: !1795, atomGroup: 71, atomRank: 3)
!2269 = !DILocation(line: 714, column: 24, scope: !1795, atomGroup: 71, atomRank: 2)
!2270 = !DILocation(line: 714, column: 5, scope: !1795)
!2271 = !DILocation(line: 714, column: 13, scope: !1795)
!2272 = !DILocation(line: 714, column: 22, scope: !1795, atomGroup: 71, atomRank: 1)
!2273 = !DILocation(line: 715, column: 22, scope: !1795, atomGroup: 72, atomRank: 3)
!2274 = !DILocation(line: 715, column: 22, scope: !1795, atomGroup: 72, atomRank: 2)
!2275 = !DILocation(line: 715, column: 5, scope: !1795)
!2276 = !DILocation(line: 715, column: 13, scope: !1795)
!2277 = !DILocation(line: 715, column: 20, scope: !1795, atomGroup: 72, atomRank: 1)
!2278 = !DILocation(line: 717, column: 34, scope: !2279, atomGroup: 76, atomRank: 2)
!2279 = distinct !DILexicalBlock(scope: !2280, file: !90, line: 716, column: 29)
!2280 = distinct !DILexicalBlock(scope: !1795, file: !90, line: 716, column: 5)
!2281 = !DILocation(line: 717, column: 9, scope: !2279)
!2282 = !DILocation(line: 717, column: 23, scope: !2279)
!2283 = !DILocation(line: 717, column: 32, scope: !2279, atomGroup: 76, atomRank: 1)
!2284 = !DILocation(line: 717, column: 34, scope: !2279, atomGroup: 197, atomRank: 2)
!2285 = !DILocation(line: 717, column: 32, scope: !2279, atomGroup: 197, atomRank: 1)
!2286 = !DILocation(line: 719, column: 5, scope: !1795)
!2287 = !DILocation(line: 719, column: 13, scope: !1795)
!2288 = !DILocation(line: 719, column: 20, scope: !1795, atomGroup: 79, atomRank: 1)
!2289 = !DILocation(line: 720, column: 5, scope: !1795)
!2290 = !DILocation(line: 720, column: 13, scope: !1795)
!2291 = !DILocation(line: 720, column: 23, scope: !1795, atomGroup: 80, atomRank: 1)
!2292 = !DILocation(line: 721, column: 23, scope: !1795)
!2293 = !DILocation(line: 721, column: 31, scope: !1795)
!2294 = !DILocation(line: 721, column: 22, scope: !1795)
!2295 = !DILocation(line: 721, column: 74, scope: !1795)
!2296 = !DILocation(line: 721, column: 36, scope: !1795)
!2297 = !DILocation(line: 721, column: 5, scope: !1795)
!2298 = !DILocation(line: 722, column: 1, scope: !1795)
!2299 = !DILocation(line: 722, column: 1, scope: !1795, atomGroup: 81, atomRank: 1)
!2300 = !DISubprogram(name: "Heap_Alloc", scope: !29, file: !29, line: 90, type: !2301, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2301 = !DISubroutineType(types: !2302)
!2302 = !{!894, !19, !24, !19, !19}
!2303 = !DISubprogram(name: "memset", scope: !29, file: !29, line: 88, type: !2304, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2304 = !DISubroutineType(types: !2305)
!2305 = !{!894, !894, !19, !24}
!2306 = !DISubprogram(name: "Sprite_Unpack", scope: !29, file: !29, line: 92, type: !2307, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2307 = !DISubroutineType(types: !2308)
!2308 = !{!894, !894, !894, !485}
!2309 = !DISubprogram(name: "Res_RelocateOffsets", scope: !29, file: !29, line: 94, type: !2310, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2310 = !DISubroutineType(types: !2311)
!2311 = !{null, !894, !894, !894}
!2312 = !DISubprogram(name: "Flash_Create", scope: !29, file: !29, line: 99, type: !2313, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2313 = !DISubroutineType(types: !2314)
!2314 = !{null, !670, !894, !894}
!2315 = !DISubprogram(name: "Flash_Play", scope: !29, file: !29, line: 103, type: !2316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2316 = !DISubroutineType(types: !2317)
!2317 = !{null, !670, !19}
!2318 = !DISubprogram(name: "IconWin_Init", scope: !29, file: !29, line: 121, type: !2319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2319 = !DISubroutineType(types: !2320)
!2320 = !{null, !894, !894}
!2321 = !DISubprogram(name: "MsgWin_Init", scope: !29, file: !29, line: 116, type: !2322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2322 = !DISubroutineType(types: !2323)
!2323 = !{null, !894, !894, !19, !19}
!2324 = !DISubprogram(name: "TextBox_Init", scope: !7, file: !7, line: 23, type: !2325, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2325 = !DISubroutineType(types: !2326)
!2326 = !{null, !830, !894, !24}
!2327 = !DISubprogram(name: "TextBox_SetLineOffsets", scope: !7, file: !7, line: 27, type: !2328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2328 = !DISubroutineType(types: !2329)
!2329 = !{null, !830, !19, !19, !19, !19, !19}
!2330 = !DISubprogram(name: "TextBox_SetMaxSize", scope: !7, file: !7, line: 26, type: !2331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2331 = !DISubroutineType(types: !2332)
!2332 = !{null, !830, !19, !19}
!2333 = !DISubprogram(name: "TextBox_SetUnkC", scope: !7, file: !7, line: 25, type: !2331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2334 = !DISubprogram(name: "Rand_Range", scope: !29, file: !29, line: 98, type: !2335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2335 = !DISubroutineType(types: !2336)
!2336 = !{!24, !24}
!2337 = distinct !DISubprogram(name: "Train_Term", scope: !90, file: !90, line: 725, type: !623, scopeLine: 725, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2338, keyInstructions: true)
!2338 = !{!2339}
!2339 = !DILocalVariable(name: "i", scope: !2337, file: !90, line: 726, type: !19)
!2340 = !DILocation(line: 0, scope: !2337)
!2341 = !DILocation(line: 729, column: 24, scope: !2342)
!2342 = distinct !DILexicalBlock(scope: !2343, file: !90, line: 728, column: 29)
!2343 = distinct !DILexicalBlock(scope: !2337, file: !90, line: 728, column: 5)
!2344 = !DILocation(line: 729, column: 32, scope: !2342)
!2345 = !DILocation(line: 729, column: 23, scope: !2342)
!2346 = !DILocation(line: 729, column: 9, scope: !2342)
!2347 = !DILocation(line: 731, column: 9, scope: !2348)
!2348 = distinct !DILexicalBlock(scope: !2337, file: !90, line: 731, column: 9)
!2349 = !DILocation(line: 731, column: 17, scope: !2348)
!2350 = !DILocation(line: 731, column: 27, scope: !2348, atomGroup: 6, atomRank: 2)
!2351 = !DILocation(line: 731, column: 27, scope: !2348, atomGroup: 6, atomRank: 1)
!2352 = !DILocation(line: 732, column: 19, scope: !2353)
!2353 = distinct !DILexicalBlock(scope: !2348, file: !90, line: 731, column: 33)
!2354 = !DILocation(line: 732, column: 9, scope: !2353)
!2355 = !DILocation(line: 733, column: 9, scope: !2353)
!2356 = !DILocation(line: 733, column: 17, scope: !2353)
!2357 = !DILocation(line: 733, column: 27, scope: !2353, atomGroup: 7, atomRank: 1)
!2358 = !DILocation(line: 735, column: 9, scope: !2359)
!2359 = distinct !DILexicalBlock(scope: !2337, file: !90, line: 735, column: 9)
!2360 = !DILocation(line: 734, column: 5, scope: !2353)
!2361 = !DILocation(line: 735, column: 17, scope: !2359)
!2362 = !DILocation(line: 735, column: 26, scope: !2359, atomGroup: 8, atomRank: 2)
!2363 = !DILocation(line: 735, column: 26, scope: !2359, atomGroup: 8, atomRank: 1)
!2364 = !DILocation(line: 736, column: 19, scope: !2365)
!2365 = distinct !DILexicalBlock(scope: !2359, file: !90, line: 735, column: 32)
!2366 = !DILocation(line: 736, column: 9, scope: !2365)
!2367 = !DILocation(line: 737, column: 9, scope: !2365)
!2368 = !DILocation(line: 737, column: 17, scope: !2365)
!2369 = !DILocation(line: 737, column: 26, scope: !2365, atomGroup: 9, atomRank: 1)
!2370 = !DILocation(line: 739, column: 9, scope: !2371)
!2371 = distinct !DILexicalBlock(scope: !2337, file: !90, line: 739, column: 9)
!2372 = !DILocation(line: 738, column: 5, scope: !2365)
!2373 = !DILocation(line: 739, column: 17, scope: !2371)
!2374 = !DILocation(line: 739, column: 24, scope: !2371, atomGroup: 10, atomRank: 2)
!2375 = !DILocation(line: 739, column: 24, scope: !2371, atomGroup: 10, atomRank: 1)
!2376 = !DILocation(line: 740, column: 19, scope: !2377)
!2377 = distinct !DILexicalBlock(scope: !2371, file: !90, line: 739, column: 30)
!2378 = !DILocation(line: 740, column: 9, scope: !2377)
!2379 = !DILocation(line: 741, column: 9, scope: !2377)
!2380 = !DILocation(line: 741, column: 17, scope: !2377)
!2381 = !DILocation(line: 741, column: 24, scope: !2377, atomGroup: 11, atomRank: 1)
!2382 = !DILocation(line: 742, column: 5, scope: !2377)
!2383 = !DILocation(line: 743, column: 5, scope: !2337)
!2384 = !DILocation(line: 744, column: 5, scope: !2337)
!2385 = !DILocation(line: 745, column: 9, scope: !2386)
!2386 = distinct !DILexicalBlock(scope: !2337, file: !90, line: 745, column: 9)
!2387 = !DILocation(line: 745, column: 17, scope: !2386)
!2388 = !DILocation(line: 745, column: 21, scope: !2386, atomGroup: 12, atomRank: 2)
!2389 = !DILocation(line: 745, column: 21, scope: !2386, atomGroup: 12, atomRank: 1)
!2390 = !DILocation(line: 746, column: 19, scope: !2391)
!2391 = distinct !DILexicalBlock(scope: !2386, file: !90, line: 745, column: 27)
!2392 = !DILocation(line: 746, column: 9, scope: !2391)
!2393 = !DILocation(line: 747, column: 9, scope: !2391)
!2394 = !DILocation(line: 747, column: 17, scope: !2391)
!2395 = !DILocation(line: 747, column: 21, scope: !2391, atomGroup: 13, atomRank: 1)
!2396 = !DILocation(line: 749, column: 9, scope: !2397)
!2397 = distinct !DILexicalBlock(scope: !2337, file: !90, line: 749, column: 9)
!2398 = !DILocation(line: 748, column: 5, scope: !2391)
!2399 = !DILocation(line: 749, column: 16, scope: !2397, atomGroup: 14, atomRank: 2)
!2400 = !DILocation(line: 749, column: 16, scope: !2397, atomGroup: 14, atomRank: 1)
!2401 = !DILocation(line: 750, column: 19, scope: !2402)
!2402 = distinct !DILexicalBlock(scope: !2397, file: !90, line: 749, column: 22)
!2403 = !DILocation(line: 750, column: 9, scope: !2402)
!2404 = !DILocation(line: 751, column: 16, scope: !2402, atomGroup: 15, atomRank: 1)
!2405 = !DILocation(line: 752, column: 5, scope: !2402)
!2406 = !DILocation(line: 753, column: 1, scope: !2337, atomGroup: 16, atomRank: 1)
!2407 = !DISubprogram(name: "Flash_Destroy", scope: !29, file: !29, line: 100, type: !2408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2408 = !DISubroutineType(types: !2409)
!2409 = !{null, !670}
!2410 = !DISubprogram(name: "Heap_Free", scope: !29, file: !29, line: 91, type: !2411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2411 = !DISubroutineType(types: !2412)
!2412 = !{null, !894}
!2413 = !DISubprogram(name: "MsgWin_Term", scope: !29, file: !29, line: 117, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2414 = !DISubprogram(name: "IconWin_Term", scope: !29, file: !29, line: 125, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2415 = distinct !DISubprogram(name: "Train_Update", scope: !90, file: !90, line: 760, type: !623, scopeLine: 760, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2416, keyInstructions: true)
!2416 = !{!2417}
!2417 = !DILocalVariable(name: "i", scope: !2415, file: !90, line: 761, type: !19)
!2418 = distinct !DIAssignID()
!2419 = !DILocation(line: 0, scope: !514, inlinedAt: !2420)
!2420 = distinct !DILocation(line: 81, column: 5, scope: !550, inlinedAt: !2421)
!2421 = distinct !DILocation(line: 768, column: 9, scope: !2422)
!2422 = distinct !DILexicalBlock(scope: !2423, file: !90, line: 766, column: 34)
!2423 = distinct !DILexicalBlock(scope: !2415, file: !90, line: 766, column: 9)
!2424 = distinct !DIAssignID()
!2425 = !DILocation(line: 0, scope: !2415)
!2426 = !DILocation(line: 764, column: 24, scope: !2427)
!2427 = distinct !DILexicalBlock(scope: !2428, file: !90, line: 763, column: 29)
!2428 = distinct !DILexicalBlock(scope: !2415, file: !90, line: 763, column: 5)
!2429 = !DILocation(line: 764, column: 32, scope: !2427)
!2430 = !DILocation(line: 764, column: 23, scope: !2427)
!2431 = !DILocation(line: 764, column: 9, scope: !2427)
!2432 = !DILocation(line: 766, column: 11, scope: !2423)
!2433 = !DILocation(line: 766, column: 19, scope: !2423)
!2434 = !DILocation(line: 766, column: 25, scope: !2423)
!2435 = !DILocation(line: 766, column: 25, scope: !2423, atomGroup: 6, atomRank: 2)
!2436 = !DILocation(line: 766, column: 9, scope: !2423, atomGroup: 6, atomRank: 1)
!2437 = !DILocation(line: 767, column: 23, scope: !2422, atomGroup: 7, atomRank: 2)
!2438 = !DILocation(line: 767, column: 23, scope: !2422, atomGroup: 7, atomRank: 1)
!2439 = !DILocation(line: 0, scope: !550, inlinedAt: !2421)
!2440 = !DILocation(line: 61, column: 5, scope: !514, inlinedAt: !2420)
!2441 = !DILocation(line: 62, column: 5, scope: !514, inlinedAt: !2420)
!2442 = !DILocation(line: 63, column: 38, scope: !514, inlinedAt: !2420)
!2443 = !DILocation(line: 63, column: 46, scope: !514, inlinedAt: !2420)
!2444 = !DILocation(line: 65, column: 5, scope: !514, inlinedAt: !2420)
!2445 = !DILocation(line: 66, column: 21, scope: !514, inlinedAt: !2420)
!2446 = !DILocation(line: 66, column: 5, scope: !514, inlinedAt: !2420)
!2447 = !DILocation(line: 0, scope: !546, inlinedAt: !2420)
!2448 = !DILocation(line: 72, column: 1, scope: !514, inlinedAt: !2420)
!2449 = !DILocation(line: 769, column: 51, scope: !2450)
!2450 = distinct !DILexicalBlock(scope: !2422, file: !90, line: 769, column: 13)
!2451 = !DILocation(line: 769, column: 63, scope: !2450)
!2452 = !DILocation(line: 769, column: 69, scope: !2450)
!2453 = !DILocation(line: 769, column: 69, scope: !2450, atomGroup: 8, atomRank: 2)
!2454 = !DILocation(line: 769, column: 69, scope: !2450, atomGroup: 8, atomRank: 1)
!2455 = !DILocation(line: 770, column: 30, scope: !2456)
!2456 = distinct !DILexicalBlock(scope: !2450, file: !90, line: 769, column: 74)
!2457 = !DILocation(line: 770, column: 38, scope: !2456)
!2458 = !DILocation(line: 770, column: 93, scope: !2456)
!2459 = !DILocation(line: 770, column: 43, scope: !2456)
!2460 = !DILocation(line: 0, scope: !482, inlinedAt: !2461)
!2461 = distinct !DILocation(line: 770, column: 13, scope: !2456)
!2462 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2461, atomGroup: 4, atomRank: 2)
!2463 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2461, atomGroup: 4, atomRank: 1)
!2464 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2461)
!2465 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2461, atomGroup: 148, atomRank: 2)
!2466 = !DILocation(line: 55, column: 9, scope: !492, inlinedAt: !2461)
!2467 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2461, atomGroup: 148, atomRank: 1)
!2468 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2461, atomGroup: 152, atomRank: 2)
!2469 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2461, atomGroup: 152, atomRank: 1)
!2470 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2461, atomGroup: 156, atomRank: 2)
!2471 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2461, atomGroup: 156, atomRank: 1)
!2472 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2461, atomGroup: 160, atomRank: 2)
!2473 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2461, atomGroup: 160, atomRank: 1)
!2474 = !DILocation(line: 449, column: 36, scope: !1420, inlinedAt: !2475)
!2475 = distinct !DILocation(line: 771, column: 13, scope: !2456)
!2476 = !DILocation(line: 449, column: 44, scope: !1420, inlinedAt: !2475, atomGroup: 1, atomRank: 2)
!2477 = !DILocation(line: 0, scope: !1420, inlinedAt: !2475)
!2478 = !DILocation(line: 452, column: 25, scope: !1420, inlinedAt: !2475)
!2479 = !DILocation(line: 452, column: 31, scope: !1420, inlinedAt: !2475)
!2480 = !DILocation(line: 452, column: 17, scope: !1420, inlinedAt: !2475)
!2481 = !DILocation(line: 452, column: 17, scope: !1420, inlinedAt: !2475, atomGroup: 2, atomRank: 2)
!2482 = !DILocation(line: 452, column: 15, scope: !1420, inlinedAt: !2475, atomGroup: 2, atomRank: 1)
!2483 = !DILocation(line: 453, column: 11, scope: !1420, inlinedAt: !2475)
!2484 = !DILocation(line: 453, column: 19, scope: !1420, inlinedAt: !2475)
!2485 = !DILocation(line: 453, column: 25, scope: !1420, inlinedAt: !2475)
!2486 = !DILocation(line: 453, column: 41, scope: !1420, inlinedAt: !2475, atomGroup: 3, atomRank: 2)
!2487 = !DILocation(line: 454, column: 23, scope: !1437, inlinedAt: !2475)
!2488 = !DILocation(line: 454, column: 15, scope: !1437, inlinedAt: !2475)
!2489 = !DILocation(line: 454, column: 13, scope: !1437, inlinedAt: !2475, atomGroup: 4, atomRank: 2)
!2490 = !DILocation(line: 454, column: 13, scope: !1437, inlinedAt: !2475, atomGroup: 4, atomRank: 1)
!2491 = !DILocation(line: 455, column: 19, scope: !1442, inlinedAt: !2475, atomGroup: 5, atomRank: 1)
!2492 = !DILocation(line: 456, column: 26, scope: !1442, inlinedAt: !2475)
!2493 = !DILocation(line: 456, column: 34, scope: !1442, inlinedAt: !2475)
!2494 = !DILocation(line: 456, column: 40, scope: !1442, inlinedAt: !2475)
!2495 = !DILocation(line: 456, column: 66, scope: !1442, inlinedAt: !2475)
!2496 = !DILocation(line: 456, column: 58, scope: !1442, inlinedAt: !2475)
!2497 = !DILocation(line: 456, column: 23, scope: !1442, inlinedAt: !2475, atomGroup: 6, atomRank: 2)
!2498 = !DILocation(line: 457, column: 5, scope: !1442, inlinedAt: !2475)
!2499 = !DILocation(line: 0, scope: !1437, inlinedAt: !2475)
!2500 = !DILocation(line: 772, column: 28, scope: !2456)
!2501 = !DILocation(line: 772, column: 13, scope: !2456)
!2502 = !DILocation(line: 773, column: 30, scope: !2456)
!2503 = !DILocation(line: 773, column: 38, scope: !2456)
!2504 = !DILocation(line: 773, column: 29, scope: !2456)
!2505 = !DILocation(line: 773, column: 13, scope: !2456)
!2506 = !DILocation(line: 774, column: 13, scope: !2456)
!2507 = !DILocation(line: 774, column: 21, scope: !2456)
!2508 = !DILocation(line: 774, column: 27, scope: !2456, atomGroup: 9, atomRank: 1)
!2509 = !DILocation(line: 775, column: 31, scope: !2456)
!2510 = !DILocation(line: 775, column: 39, scope: !2456)
!2511 = !DILocation(line: 775, column: 53, scope: !2456)
!2512 = !DILocation(line: 775, column: 43, scope: !2456, atomGroup: 10, atomRank: 2)
!2513 = !DILocation(line: 775, column: 21, scope: !2456)
!2514 = !DILocation(line: 775, column: 28, scope: !2456, atomGroup: 10, atomRank: 1)
!2515 = !DILocation(line: 776, column: 13, scope: !2456)
!2516 = !DILocation(line: 777, column: 9, scope: !2456)
!2517 = !DILocation(line: 777, column: 76, scope: !2518)
!2518 = distinct !DILexicalBlock(scope: !2450, file: !90, line: 777, column: 20)
!2519 = !DILocation(line: 777, column: 76, scope: !2518, atomGroup: 11, atomRank: 2)
!2520 = !DILocation(line: 777, column: 76, scope: !2518, atomGroup: 11, atomRank: 1)
!2521 = !DILocation(line: 778, column: 30, scope: !2522)
!2522 = distinct !DILexicalBlock(scope: !2518, file: !90, line: 777, column: 81)
!2523 = !DILocation(line: 778, column: 38, scope: !2522)
!2524 = !DILocation(line: 778, column: 93, scope: !2522)
!2525 = !DILocation(line: 778, column: 43, scope: !2522)
!2526 = !DILocation(line: 0, scope: !482, inlinedAt: !2527)
!2527 = distinct !DILocation(line: 778, column: 13, scope: !2522)
!2528 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2527, atomGroup: 4, atomRank: 2)
!2529 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2527, atomGroup: 4, atomRank: 1)
!2530 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2527)
!2531 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2527, atomGroup: 148, atomRank: 2)
!2532 = !DILocation(line: 55, column: 9, scope: !492, inlinedAt: !2527)
!2533 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2527, atomGroup: 148, atomRank: 1)
!2534 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2527, atomGroup: 152, atomRank: 2)
!2535 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2527, atomGroup: 152, atomRank: 1)
!2536 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2527, atomGroup: 156, atomRank: 2)
!2537 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2527, atomGroup: 156, atomRank: 1)
!2538 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2527, atomGroup: 160, atomRank: 2)
!2539 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2527, atomGroup: 160, atomRank: 1)
!2540 = !DILocation(line: 449, column: 36, scope: !1420, inlinedAt: !2541)
!2541 = distinct !DILocation(line: 779, column: 13, scope: !2522)
!2542 = !DILocation(line: 449, column: 44, scope: !1420, inlinedAt: !2541, atomGroup: 1, atomRank: 2)
!2543 = !DILocation(line: 0, scope: !1420, inlinedAt: !2541)
!2544 = !DILocation(line: 452, column: 25, scope: !1420, inlinedAt: !2541)
!2545 = !DILocation(line: 452, column: 31, scope: !1420, inlinedAt: !2541)
!2546 = !DILocation(line: 452, column: 17, scope: !1420, inlinedAt: !2541)
!2547 = !DILocation(line: 452, column: 17, scope: !1420, inlinedAt: !2541, atomGroup: 2, atomRank: 2)
!2548 = !DILocation(line: 452, column: 15, scope: !1420, inlinedAt: !2541, atomGroup: 2, atomRank: 1)
!2549 = !DILocation(line: 453, column: 11, scope: !1420, inlinedAt: !2541)
!2550 = !DILocation(line: 453, column: 19, scope: !1420, inlinedAt: !2541)
!2551 = !DILocation(line: 453, column: 25, scope: !1420, inlinedAt: !2541)
!2552 = !DILocation(line: 453, column: 41, scope: !1420, inlinedAt: !2541, atomGroup: 3, atomRank: 2)
!2553 = !DILocation(line: 454, column: 23, scope: !1437, inlinedAt: !2541)
!2554 = !DILocation(line: 454, column: 15, scope: !1437, inlinedAt: !2541)
!2555 = !DILocation(line: 454, column: 13, scope: !1437, inlinedAt: !2541, atomGroup: 4, atomRank: 2)
!2556 = !DILocation(line: 454, column: 13, scope: !1437, inlinedAt: !2541, atomGroup: 4, atomRank: 1)
!2557 = !DILocation(line: 455, column: 19, scope: !1442, inlinedAt: !2541, atomGroup: 5, atomRank: 1)
!2558 = !DILocation(line: 456, column: 26, scope: !1442, inlinedAt: !2541)
!2559 = !DILocation(line: 456, column: 34, scope: !1442, inlinedAt: !2541)
!2560 = !DILocation(line: 456, column: 40, scope: !1442, inlinedAt: !2541)
!2561 = !DILocation(line: 456, column: 66, scope: !1442, inlinedAt: !2541)
!2562 = !DILocation(line: 456, column: 58, scope: !1442, inlinedAt: !2541)
!2563 = !DILocation(line: 456, column: 23, scope: !1442, inlinedAt: !2541, atomGroup: 6, atomRank: 2)
!2564 = !DILocation(line: 457, column: 5, scope: !1442, inlinedAt: !2541)
!2565 = !DILocation(line: 0, scope: !1437, inlinedAt: !2541)
!2566 = !DILocation(line: 780, column: 28, scope: !2522)
!2567 = !DILocation(line: 780, column: 13, scope: !2522)
!2568 = !DILocation(line: 781, column: 30, scope: !2522)
!2569 = !DILocation(line: 781, column: 38, scope: !2522)
!2570 = !DILocation(line: 781, column: 29, scope: !2522)
!2571 = !DILocation(line: 781, column: 13, scope: !2522)
!2572 = !DILocation(line: 782, column: 13, scope: !2522)
!2573 = !DILocation(line: 782, column: 21, scope: !2522)
!2574 = !DILocation(line: 782, column: 27, scope: !2522, atomGroup: 12, atomRank: 1)
!2575 = !DILocation(line: 449, column: 36, scope: !1420, inlinedAt: !2576)
!2576 = distinct !DILocation(line: 783, column: 13, scope: !2522)
!2577 = !DILocation(line: 449, column: 44, scope: !1420, inlinedAt: !2576, atomGroup: 1, atomRank: 2)
!2578 = !DILocation(line: 0, scope: !1420, inlinedAt: !2576)
!2579 = !DILocation(line: 452, column: 25, scope: !1420, inlinedAt: !2576)
!2580 = !DILocation(line: 452, column: 31, scope: !1420, inlinedAt: !2576)
!2581 = !DILocation(line: 452, column: 17, scope: !1420, inlinedAt: !2576)
!2582 = !DILocation(line: 452, column: 17, scope: !1420, inlinedAt: !2576, atomGroup: 2, atomRank: 2)
!2583 = !DILocation(line: 452, column: 15, scope: !1420, inlinedAt: !2576, atomGroup: 2, atomRank: 1)
!2584 = !DILocation(line: 453, column: 11, scope: !1420, inlinedAt: !2576)
!2585 = !DILocation(line: 453, column: 19, scope: !1420, inlinedAt: !2576)
!2586 = !DILocation(line: 453, column: 25, scope: !1420, inlinedAt: !2576)
!2587 = !DILocation(line: 453, column: 41, scope: !1420, inlinedAt: !2576, atomGroup: 3, atomRank: 2)
!2588 = !DILocation(line: 454, column: 23, scope: !1437, inlinedAt: !2576)
!2589 = !DILocation(line: 454, column: 15, scope: !1437, inlinedAt: !2576)
!2590 = !DILocation(line: 454, column: 13, scope: !1437, inlinedAt: !2576, atomGroup: 4, atomRank: 2)
!2591 = !DILocation(line: 454, column: 13, scope: !1437, inlinedAt: !2576, atomGroup: 4, atomRank: 1)
!2592 = !DILocation(line: 455, column: 19, scope: !1442, inlinedAt: !2576, atomGroup: 5, atomRank: 1)
!2593 = !DILocation(line: 456, column: 26, scope: !1442, inlinedAt: !2576)
!2594 = !DILocation(line: 456, column: 34, scope: !1442, inlinedAt: !2576)
!2595 = !DILocation(line: 456, column: 40, scope: !1442, inlinedAt: !2576)
!2596 = !DILocation(line: 456, column: 66, scope: !1442, inlinedAt: !2576)
!2597 = !DILocation(line: 456, column: 58, scope: !1442, inlinedAt: !2576)
!2598 = !DILocation(line: 456, column: 23, scope: !1442, inlinedAt: !2576, atomGroup: 6, atomRank: 2)
!2599 = !DILocation(line: 457, column: 5, scope: !1442, inlinedAt: !2576)
!2600 = !DILocation(line: 0, scope: !1437, inlinedAt: !2576)
!2601 = !DILocation(line: 784, column: 13, scope: !2522)
!2602 = !DILocation(line: 785, column: 13, scope: !2522)
!2603 = !DILocation(line: 786, column: 9, scope: !2522)
!2604 = !DILocation(line: 787, column: 13, scope: !2605)
!2605 = distinct !DILexicalBlock(scope: !2518, file: !90, line: 786, column: 16)
!2606 = !DILocation(line: 788, column: 13, scope: !2605)
!2607 = !DILocation(line: 789, column: 30, scope: !2605)
!2608 = !DILocation(line: 789, column: 38, scope: !2605)
!2609 = !DILocation(line: 789, column: 29, scope: !2605)
!2610 = !DILocation(line: 789, column: 13, scope: !2605)
!2611 = !DILocation(line: 790, column: 28, scope: !2605)
!2612 = !DILocation(line: 790, column: 36, scope: !2605)
!2613 = !DILocation(line: 790, column: 13, scope: !2605)
!2614 = !DILocation(line: 791, column: 13, scope: !2605)
!2615 = !DILocation(line: 791, column: 21, scope: !2605)
!2616 = !DILocation(line: 791, column: 27, scope: !2605, atomGroup: 13, atomRank: 1)
!2617 = !DILocation(line: 793, column: 33, scope: !2618)
!2618 = distinct !DILexicalBlock(scope: !2423, file: !90, line: 793, column: 16)
!2619 = !DILocation(line: 793, column: 39, scope: !2618)
!2620 = !DILocation(line: 793, column: 39, scope: !2618, atomGroup: 14, atomRank: 2)
!2621 = !DILocation(line: 793, column: 39, scope: !2618, atomGroup: 14, atomRank: 1)
!2622 = !DILocation(line: 795, column: 27, scope: !2623, atomGroup: 16, atomRank: 2)
!2623 = distinct !DILexicalBlock(scope: !2624, file: !90, line: 794, column: 38)
!2624 = distinct !DILexicalBlock(scope: !2625, file: !90, line: 794, column: 13)
!2625 = distinct !DILexicalBlock(scope: !2618, file: !90, line: 793, column: 44)
!2626 = !DILocation(line: 795, column: 27, scope: !2623, atomGroup: 16, atomRank: 1)
!2627 = !DILocation(line: 796, column: 55, scope: !2628)
!2628 = distinct !DILexicalBlock(scope: !2623, file: !90, line: 796, column: 17)
!2629 = !DILocation(line: 796, column: 67, scope: !2628)
!2630 = !DILocation(line: 796, column: 73, scope: !2628)
!2631 = !DILocation(line: 796, column: 73, scope: !2628, atomGroup: 17, atomRank: 2)
!2632 = !DILocation(line: 796, column: 73, scope: !2628, atomGroup: 17, atomRank: 1)
!2633 = !DILocation(line: 797, column: 27, scope: !2634)
!2634 = distinct !DILexicalBlock(scope: !2628, file: !90, line: 796, column: 81)
!2635 = !DILocation(line: 797, column: 35, scope: !2634)
!2636 = !DILocation(line: 797, column: 42, scope: !2634)
!2637 = !DILocalVariable(name: "line", arg: 1, scope: !2638, file: !90, line: 435, type: !19)
!2638 = distinct !DISubprogram(name: "Train_Say", scope: !90, file: !90, line: 435, type: !572, scopeLine: 435, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2639, keyInstructions: true)
!2639 = !{!2637}
!2640 = !DILocation(line: 0, scope: !2638, inlinedAt: !2641)
!2641 = distinct !DILocation(line: 797, column: 17, scope: !2634)
!2642 = !DILocation(line: 436, column: 17, scope: !2643, inlinedAt: !2641)
!2643 = distinct !DILexicalBlock(scope: !2638, file: !90, line: 436, column: 9)
!2644 = !DILocation(line: 436, column: 23, scope: !2643, inlinedAt: !2641, atomGroup: 1, atomRank: 2)
!2645 = !DILocation(line: 0, scope: !2643, inlinedAt: !2641)
!2646 = !DILocation(line: 441, column: 5, scope: !2638, inlinedAt: !2641)
!2647 = !DILocation(line: 441, column: 13, scope: !2638, inlinedAt: !2641)
!2648 = !DILocation(line: 441, column: 23, scope: !2638, inlinedAt: !2641, atomGroup: 2, atomRank: 1)
!2649 = !DILocation(line: 798, column: 17, scope: !2634)
!2650 = !DILocation(line: 799, column: 13, scope: !2634)
!2651 = !DILocation(line: 799, column: 80, scope: !2652)
!2652 = distinct !DILexicalBlock(scope: !2628, file: !90, line: 799, column: 24)
!2653 = !DILocation(line: 799, column: 80, scope: !2652, atomGroup: 18, atomRank: 2)
!2654 = !DILocation(line: 799, column: 80, scope: !2652, atomGroup: 18, atomRank: 1)
!2655 = !DILocation(line: 800, column: 27, scope: !2656)
!2656 = distinct !DILexicalBlock(scope: !2652, file: !90, line: 799, column: 85)
!2657 = !DILocation(line: 800, column: 35, scope: !2656)
!2658 = !DILocation(line: 800, column: 44, scope: !2656)
!2659 = !DILocation(line: 800, column: 69, scope: !2656)
!2660 = !DILocation(line: 800, column: 83, scope: !2656)
!2661 = !DILocation(line: 0, scope: !2638, inlinedAt: !2662)
!2662 = distinct !DILocation(line: 800, column: 17, scope: !2656)
!2663 = !DILocation(line: 436, column: 17, scope: !2643, inlinedAt: !2662)
!2664 = !DILocation(line: 436, column: 23, scope: !2643, inlinedAt: !2662, atomGroup: 1, atomRank: 2)
!2665 = !DILocation(line: 0, scope: !2643, inlinedAt: !2662)
!2666 = !DILocation(line: 441, column: 5, scope: !2638, inlinedAt: !2662)
!2667 = !DILocation(line: 441, column: 13, scope: !2638, inlinedAt: !2662)
!2668 = !DILocation(line: 441, column: 23, scope: !2638, inlinedAt: !2662, atomGroup: 2, atomRank: 1)
!2669 = !DILocation(line: 801, column: 13, scope: !2656)
!2670 = !DILocation(line: 801, column: 80, scope: !2671)
!2671 = distinct !DILexicalBlock(scope: !2652, file: !90, line: 801, column: 24)
!2672 = !DILocation(line: 801, column: 80, scope: !2671, atomGroup: 19, atomRank: 2)
!2673 = !DILocation(line: 436, column: 9, scope: !2643, inlinedAt: !2674)
!2674 = !DILocation(line: 0, scope: !2671)
!2675 = !DILocation(line: 436, column: 17, scope: !2643, inlinedAt: !2674)
!2676 = !DILocation(line: 436, column: 23, scope: !2643, inlinedAt: !2674, atomGroup: 203, atomRank: 1)
!2677 = !DILocation(line: 0, scope: !2643, inlinedAt: !2674)
!2678 = !DILocation(line: 801, column: 80, scope: !2671, atomGroup: 19, atomRank: 1)
!2679 = !DILocation(line: 0, scope: !2638, inlinedAt: !2680)
!2680 = distinct !DILocation(line: 802, column: 17, scope: !2681)
!2681 = distinct !DILexicalBlock(scope: !2671, file: !90, line: 801, column: 85)
!2682 = !DILocation(line: 0, scope: !2643, inlinedAt: !2680)
!2683 = !DILocation(line: 441, column: 5, scope: !2638, inlinedAt: !2680)
!2684 = !DILocation(line: 441, column: 13, scope: !2638, inlinedAt: !2680)
!2685 = !DILocation(line: 441, column: 23, scope: !2638, inlinedAt: !2680, atomGroup: 2, atomRank: 1)
!2686 = !DILocation(line: 803, column: 13, scope: !2681)
!2687 = !DILocation(line: 0, scope: !2638, inlinedAt: !2688)
!2688 = distinct !DILocation(line: 804, column: 17, scope: !2689)
!2689 = distinct !DILexicalBlock(scope: !2671, file: !90, line: 803, column: 20)
!2690 = !DILocation(line: 0, scope: !2643, inlinedAt: !2688)
!2691 = !DILocation(line: 441, column: 5, scope: !2638, inlinedAt: !2688)
!2692 = !DILocation(line: 441, column: 13, scope: !2638, inlinedAt: !2688)
!2693 = !DILocation(line: 441, column: 23, scope: !2638, inlinedAt: !2688, atomGroup: 2, atomRank: 1)
!2694 = !DILocation(line: 805, column: 17, scope: !2689)
!2695 = !DILocation(line: 807, column: 51, scope: !2623)
!2696 = !DILocation(line: 807, column: 63, scope: !2623)
!2697 = !DILocation(line: 807, column: 69, scope: !2623, atomGroup: 20, atomRank: 1)
!2698 = !DILocation(line: 808, column: 9, scope: !2623)
!2699 = !DILocation(line: 810, column: 1, scope: !2415, atomGroup: 21, atomRank: 1)
!2700 = !DISubprogram(name: "Flash_Advance", scope: !29, file: !29, line: 101, type: !2408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2701 = !DISubprogram(name: "MsgWin_SetText", scope: !7, file: !7, line: 20, type: !2411, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2702 = !DISubprogram(name: "MsgWin_Open", scope: !29, file: !29, line: 119, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2703 = !DISubprogram(name: "IconWin_Open", scope: !29, file: !29, line: 122, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2704 = !DILocation(line: 0, scope: !2638)
!2705 = !DILocation(line: 436, column: 9, scope: !2643)
!2706 = !DILocation(line: 436, column: 17, scope: !2643)
!2707 = !DILocation(line: 436, column: 23, scope: !2643, atomGroup: 1, atomRank: 2)
!2708 = !DILocation(line: 0, scope: !2643)
!2709 = !DILocation(line: 441, column: 5, scope: !2638)
!2710 = !DILocation(line: 441, column: 13, scope: !2638)
!2711 = !DILocation(line: 441, column: 23, scope: !2638, atomGroup: 2, atomRank: 1)
!2712 = !DILocation(line: 442, column: 1, scope: !2638, atomGroup: 3, atomRank: 1)
!2713 = distinct !DISubprogram(name: "Train_Draw", scope: !90, file: !90, line: 813, type: !623, scopeLine: 813, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2714, keyInstructions: true)
!2714 = !{!2715, !2716}
!2715 = !DILocalVariable(name: "ref", scope: !2713, file: !90, line: 814, type: !528)
!2716 = !DILocalVariable(name: "i", scope: !2713, file: !90, line: 815, type: !19)
!2717 = distinct !DIAssignID()
!2718 = distinct !DIAssignID()
!2719 = distinct !DIAssignID()
!2720 = !DILocation(line: 0, scope: !1632, inlinedAt: !2721)
!2721 = distinct !DILocation(line: 827, column: 5, scope: !2713)
!2722 = distinct !DIAssignID()
!2723 = distinct !DIAssignID()
!2724 = !DILocation(line: 0, scope: !2713)
!2725 = !DILocation(line: 814, column: 5, scope: !2713)
!2726 = !DILocation(line: 817, column: 22, scope: !2713)
!2727 = !DILocation(line: 817, column: 30, scope: !2713)
!2728 = !DILocation(line: 817, column: 21, scope: !2713)
!2729 = !DILocation(line: 817, column: 5, scope: !2713)
!2730 = !DILocation(line: 818, column: 25, scope: !2713)
!2731 = !DILocation(line: 818, column: 33, scope: !2713)
!2732 = !DILocation(line: 818, column: 24, scope: !2713)
!2733 = !DILocation(line: 818, column: 57, scope: !2713)
!2734 = !DILocation(line: 818, column: 5, scope: !2713)
!2735 = !DILocation(line: 819, column: 5, scope: !2713)
!2736 = !DILocation(line: 820, column: 5, scope: !2713)
!2737 = !DILocation(line: 821, column: 5, scope: !2713)
!2738 = !DILocation(line: 822, column: 5, scope: !2713)
!2739 = !DILocation(line: 823, column: 11, scope: !2740)
!2740 = distinct !DILexicalBlock(scope: !2713, file: !90, line: 823, column: 9)
!2741 = !DILocation(line: 823, column: 19, scope: !2740)
!2742 = !DILocation(line: 823, column: 25, scope: !2740)
!2743 = !DILocation(line: 823, column: 25, scope: !2740, atomGroup: 2, atomRank: 2)
!2744 = !DILocation(line: 823, column: 9, scope: !2740, atomGroup: 2, atomRank: 1)
!2745 = !DILocation(line: 824, column: 9, scope: !2746)
!2746 = distinct !DILexicalBlock(scope: !2740, file: !90, line: 823, column: 31)
!2747 = !DILocation(line: 825, column: 5, scope: !2746)
!2748 = !DILocation(line: 826, column: 5, scope: !2713)
!2749 = !DILocation(line: 581, column: 5, scope: !1632, inlinedAt: !2721)
!2750 = !DILocation(line: 582, column: 5, scope: !1632, inlinedAt: !2721)
!2751 = !DILocation(line: 584, column: 11, scope: !1632, inlinedAt: !2721, atomGroup: 1, atomRank: 1)
!2752 = distinct !DIAssignID()
!2753 = !DILocation(line: 585, column: 8, scope: !1632, inlinedAt: !2721)
!2754 = !DILocation(line: 585, column: 11, scope: !1632, inlinedAt: !2721, atomGroup: 2, atomRank: 1)
!2755 = distinct !DIAssignID()
!2756 = !DILocation(line: 586, column: 8, scope: !1632, inlinedAt: !2721)
!2757 = !DILocation(line: 586, column: 11, scope: !1632, inlinedAt: !2721, atomGroup: 3, atomRank: 1)
!2758 = distinct !DIAssignID()
!2759 = !DILocation(line: 587, column: 8, scope: !1632, inlinedAt: !2721)
!2760 = !DILocation(line: 587, column: 11, scope: !1632, inlinedAt: !2721, atomGroup: 4, atomRank: 1)
!2761 = distinct !DIAssignID()
!2762 = !DILocation(line: 588, column: 22, scope: !1632, inlinedAt: !2721)
!2763 = !DILocation(line: 588, column: 30, scope: !1632, inlinedAt: !2721)
!2764 = !DILocation(line: 588, column: 21, scope: !1632, inlinedAt: !2721)
!2765 = !DILocation(line: 588, column: 5, scope: !1632, inlinedAt: !2721)
!2766 = !DILocation(line: 589, column: 23, scope: !1632, inlinedAt: !2721)
!2767 = !DILocation(line: 589, column: 31, scope: !1632, inlinedAt: !2721)
!2768 = !DILocation(line: 589, column: 22, scope: !1632, inlinedAt: !2721)
!2769 = !DILocation(line: 589, column: 61, scope: !1632, inlinedAt: !2721)
!2770 = !DILocation(line: 589, column: 52, scope: !1632, inlinedAt: !2721)
!2771 = !DILocation(line: 589, column: 5, scope: !1632, inlinedAt: !2721)
!2772 = !DILocation(line: 590, column: 24, scope: !1632, inlinedAt: !2721)
!2773 = !DILocation(line: 590, column: 32, scope: !1632, inlinedAt: !2721)
!2774 = !DILocation(line: 590, column: 5, scope: !1632, inlinedAt: !2721)
!2775 = !DILocation(line: 591, column: 1, scope: !1632, inlinedAt: !2721)
!2776 = !DILocation(line: 0, scope: !1589, inlinedAt: !2777)
!2777 = distinct !DILocation(line: 828, column: 5, scope: !2713)
!2778 = !DILocation(line: 559, column: 5, scope: !1589, inlinedAt: !2777)
!2779 = !DILocation(line: 560, column: 38, scope: !1589, inlinedAt: !2777)
!2780 = !DILocation(line: 560, column: 46, scope: !1589, inlinedAt: !2777)
!2781 = !DILocation(line: 562, column: 13, scope: !1589, inlinedAt: !2777)
!2782 = !DILocation(line: 562, column: 28, scope: !1589, inlinedAt: !2777, atomGroup: 2, atomRank: 2)
!2783 = !DILocation(line: 562, column: 8, scope: !1589, inlinedAt: !2777)
!2784 = !DILocation(line: 562, column: 11, scope: !1589, inlinedAt: !2777, atomGroup: 2, atomRank: 1)
!2785 = distinct !DIAssignID()
!2786 = !DILocation(line: 563, column: 19, scope: !1589, inlinedAt: !2777, atomGroup: 3, atomRank: 2)
!2787 = !DILocation(line: 563, column: 8, scope: !1589, inlinedAt: !2777)
!2788 = !DILocation(line: 563, column: 11, scope: !1589, inlinedAt: !2777, atomGroup: 3, atomRank: 1)
!2789 = distinct !DIAssignID()
!2790 = !DILocation(line: 564, column: 11, scope: !1589, inlinedAt: !2777, atomGroup: 4, atomRank: 1)
!2791 = distinct !DIAssignID()
!2792 = !DILocation(line: 565, column: 8, scope: !1589, inlinedAt: !2777)
!2793 = !DILocation(line: 565, column: 11, scope: !1589, inlinedAt: !2777, atomGroup: 5, atomRank: 1)
!2794 = distinct !DIAssignID()
!2795 = !DILocation(line: 566, column: 17, scope: !1589, inlinedAt: !2777)
!2796 = !DILocation(line: 0, scope: !725, inlinedAt: !2797)
!2797 = distinct !DILocation(line: 566, column: 5, scope: !1589, inlinedAt: !2777)
!2798 = !DILocation(line: 128, column: 5, scope: !725, inlinedAt: !2797)
!2799 = !DILocation(line: 130, column: 5, scope: !725, inlinedAt: !2797)
!2800 = !DILocation(line: 131, column: 5, scope: !725, inlinedAt: !2797)
!2801 = !DILocation(line: 132, column: 1, scope: !725, inlinedAt: !2797)
!2802 = !DILocation(line: 567, column: 1, scope: !1589, inlinedAt: !2777)
!2803 = !DILocation(line: 830, column: 21, scope: !2804)
!2804 = distinct !DILexicalBlock(scope: !2805, file: !90, line: 829, column: 24)
!2805 = distinct !DILexicalBlock(scope: !2713, file: !90, line: 829, column: 5)
!2806 = !DILocation(line: 830, column: 29, scope: !2804)
!2807 = !DILocation(line: 830, column: 20, scope: !2804)
!2808 = !DILocation(line: 830, column: 9, scope: !2804)
!2809 = !DILocation(line: 571, column: 9, scope: !1624, inlinedAt: !2810)
!2810 = distinct !DILocation(line: 832, column: 5, scope: !2713)
!2811 = !DILocation(line: 571, column: 17, scope: !1624, inlinedAt: !2810)
!2812 = !DILocation(line: 571, column: 23, scope: !1624, inlinedAt: !2810, atomGroup: 1, atomRank: 2)
!2813 = !DILocation(line: 0, scope: !1624, inlinedAt: !2810)
!2814 = !DILocation(line: 576, column: 5, scope: !1622, inlinedAt: !2810)
!2815 = !DILocation(line: 833, column: 23, scope: !2713)
!2816 = !DILocation(line: 833, column: 31, scope: !2713)
!2817 = !DILocation(line: 833, column: 5, scope: !2713)
!2818 = !DILocation(line: 834, column: 1, scope: !2713)
!2819 = !DILocation(line: 834, column: 1, scope: !2713, atomGroup: 7, atomRank: 1)
!2820 = !DISubprogram(name: "Flash_ClipSetAlpha", scope: !29, file: !29, line: 146, type: !2821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2821 = !DISubroutineType(types: !2822)
!2822 = !{null, !670, !671, !337}
!2823 = !DISubprogram(name: "Flash_Draw", scope: !29, file: !29, line: 102, type: !2408, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2824 = !DISubprogram(name: "MsgWin_Draw", scope: !29, file: !29, line: 118, type: !2825, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2825 = !DISubroutineType(types: !2826)
!2826 = !{null, !19, !19, !19}
!2827 = distinct !DISubprogram(name: "Train_CheckLeave", scope: !90, file: !90, line: 840, type: !426, scopeLine: 840, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2828 = !DILocation(line: 841, column: 9, scope: !2829)
!2829 = distinct !DILexicalBlock(scope: !2827, file: !90, line: 841, column: 9)
!2830 = !DILocation(line: 841, column: 17, scope: !2829)
!2831 = !DILocation(line: 841, column: 23, scope: !2829)
!2832 = !DILocation(line: 841, column: 23, scope: !2829, atomGroup: 1, atomRank: 2)
!2833 = !DILocation(line: 841, column: 23, scope: !2829, atomGroup: 1, atomRank: 1)
!2834 = !DILocation(line: 842, column: 29, scope: !2835)
!2835 = distinct !DILexicalBlock(scope: !2836, file: !90, line: 842, column: 13)
!2836 = distinct !DILexicalBlock(scope: !2829, file: !90, line: 841, column: 28)
!2837 = !DILocation(line: 842, column: 29, scope: !2835, atomGroup: 2, atomRank: 2)
!2838 = !DILocation(line: 842, column: 13, scope: !2835, atomGroup: 2, atomRank: 1)
!2839 = !DILocation(line: 843, column: 25, scope: !2840)
!2840 = distinct !DILexicalBlock(scope: !2841, file: !90, line: 843, column: 17)
!2841 = distinct !DILexicalBlock(scope: !2835, file: !90, line: 842, column: 38)
!2842 = !DILocation(line: 843, column: 35, scope: !2840, atomGroup: 3, atomRank: 2)
!2843 = !DILocation(line: 843, column: 35, scope: !2840, atomGroup: 3, atomRank: 1)
!2844 = !DILocation(line: 846, column: 24, scope: !2845)
!2845 = distinct !DILexicalBlock(scope: !2840, file: !90, line: 846, column: 24)
!2846 = !DILocation(line: 846, column: 41, scope: !2845, atomGroup: 5, atomRank: 2)
!2847 = !DILocation(line: 848, column: 29, scope: !2848)
!2848 = distinct !DILexicalBlock(scope: !2849, file: !90, line: 848, column: 21)
!2849 = distinct !DILexicalBlock(scope: !2845, file: !90, line: 847, column: 60)
!2850 = !DILocation(line: 846, column: 46, scope: !2845, atomGroup: 5, atomRank: 1)
!2851 = !DILocation(line: 848, column: 41, scope: !2848)
!2852 = !DILocation(line: 848, column: 41, scope: !2848, atomGroup: 8, atomRank: 2)
!2853 = !DILocation(line: 848, column: 41, scope: !2848, atomGroup: 8, atomRank: 1)
!2854 = !DILocation(line: 850, column: 48, scope: !2855)
!2855 = distinct !DILexicalBlock(scope: !2848, file: !90, line: 850, column: 28)
!2856 = !DILocation(line: 850, column: 48, scope: !2855, atomGroup: 9, atomRank: 2)
!2857 = !DILocation(line: 850, column: 48, scope: !2855, atomGroup: 9, atomRank: 1)
!2858 = !DILocation(line: 0, scope: !2848)
!2859 = !DILocation(line: 853, column: 17, scope: !2849)
!2860 = !DILocation(line: 0, scope: !2840)
!2861 = !DILocation(line: 857, column: 13, scope: !2862)
!2862 = distinct !DILexicalBlock(scope: !2836, file: !90, line: 857, column: 13)
!2863 = !DILocation(line: 857, column: 21, scope: !2862)
!2864 = !DILocation(line: 857, column: 27, scope: !2862)
!2865 = !DILocation(line: 857, column: 27, scope: !2862, atomGroup: 11, atomRank: 2)
!2866 = !DILocation(line: 857, column: 27, scope: !2862, atomGroup: 11, atomRank: 1)
!2867 = !DILocation(line: 858, column: 17, scope: !2868)
!2868 = distinct !DILexicalBlock(scope: !2869, file: !90, line: 858, column: 17)
!2869 = distinct !DILexicalBlock(scope: !2862, file: !90, line: 857, column: 35)
!2870 = !DILocation(line: 858, column: 17, scope: !2868, atomGroup: 12, atomRank: 2)
!2871 = !DILocation(line: 858, column: 17, scope: !2868, atomGroup: 12, atomRank: 1)
!2872 = !DILocation(line: 859, column: 17, scope: !2873)
!2873 = distinct !DILexicalBlock(scope: !2868, file: !90, line: 858, column: 42)
!2874 = !DILocation(line: 860, column: 21, scope: !2875)
!2875 = distinct !DILexicalBlock(scope: !2873, file: !90, line: 860, column: 21)
!2876 = !DILocation(line: 860, column: 29, scope: !2875)
!2877 = !DILocation(line: 860, column: 36, scope: !2875, atomGroup: 13, atomRank: 2)
!2878 = !DILocation(line: 860, column: 36, scope: !2875, atomGroup: 13, atomRank: 1)
!2879 = !DILocation(line: 861, column: 21, scope: !2880)
!2880 = distinct !DILexicalBlock(scope: !2875, file: !90, line: 860, column: 42)
!2881 = !DILocation(line: 862, column: 17, scope: !2880)
!2882 = !DILocation(line: 0, scope: !2827)
!2883 = !DILocation(line: 869, column: 1, scope: !2827, atomGroup: 16, atomRank: 1)
!2884 = !DISubprogram(name: "ColorFade_StartOut", scope: !29, file: !29, line: 140, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2885 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !29, file: !29, line: 145, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2886 = !DISubprogram(name: "Voice_FadeOutStep", scope: !29, file: !29, line: 128, type: !572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2887 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !29, file: !29, line: 129, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2888 = distinct !DISubprogram(name: "Train_Input", scope: !90, file: !90, line: 943, type: !623, scopeLine: 943, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2889, keyInstructions: true)
!2889 = !{!2890, !2891}
!2890 = !DILocalVariable(name: "done", scope: !2888, file: !90, line: 944, type: !19)
!2891 = !DILocalVariable(name: "flags", scope: !2892, file: !90, line: 1078, type: !12)
!2892 = distinct !DILexicalBlock(scope: !2893, file: !90, line: 1077, column: 20)
!2893 = distinct !DILexicalBlock(scope: !2894, file: !90, line: 1069, column: 17)
!2894 = distinct !DILexicalBlock(scope: !2895, file: !90, line: 1066, column: 47)
!2895 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1066, column: 13)
!2896 = distinct !DILexicalBlock(scope: !2888, file: !90, line: 955, column: 28)
!2897 = !DILocation(line: 946, column: 11, scope: !2898)
!2898 = distinct !DILexicalBlock(scope: !2888, file: !90, line: 946, column: 9)
!2899 = !DILocation(line: 946, column: 28, scope: !2898)
!2900 = !DILocation(line: 946, column: 34, scope: !2898)
!2901 = !DILocation(line: 946, column: 34, scope: !2898, atomGroup: 1, atomRank: 2)
!2902 = !DILocation(line: 946, column: 9, scope: !2898, atomGroup: 1, atomRank: 1)
!2903 = !DILocation(line: 949, column: 17, scope: !2904)
!2904 = distinct !DILexicalBlock(scope: !2888, file: !90, line: 949, column: 9)
!2905 = !DILocation(line: 949, column: 23, scope: !2904)
!2906 = !DILocation(line: 949, column: 23, scope: !2904, atomGroup: 3, atomRank: 2)
!2907 = !DILocation(line: 949, column: 23, scope: !2904, atomGroup: 3, atomRank: 1)
!2908 = !DILocation(line: 952, column: 9, scope: !2909)
!2909 = distinct !DILexicalBlock(scope: !2888, file: !90, line: 952, column: 9)
!2910 = !DILocation(line: 952, column: 20, scope: !2909)
!2911 = !DILocation(line: 952, column: 26, scope: !2909)
!2912 = !DILocation(line: 952, column: 26, scope: !2909, atomGroup: 5, atomRank: 2)
!2913 = !DILocation(line: 952, column: 26, scope: !2909, atomGroup: 5, atomRank: 1)
!2914 = !DILocation(line: 955, column: 21, scope: !2888)
!2915 = !DILocation(line: 955, column: 21, scope: !2888, atomGroup: 7, atomRank: 2)
!2916 = !DILocation(line: 955, column: 5, scope: !2888, atomGroup: 7, atomRank: 1)
!2917 = !DILocation(line: 957, column: 13, scope: !2918)
!2918 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 957, column: 13)
!2919 = !DILocation(line: 957, column: 30, scope: !2918, atomGroup: 8, atomRank: 2)
!2920 = !DILocation(line: 957, column: 35, scope: !2918, atomGroup: 8, atomRank: 1)
!2921 = !DILocation(line: 957, column: 38, scope: !2918)
!2922 = !DILocation(line: 957, column: 46, scope: !2918)
!2923 = !DILocation(line: 957, column: 56, scope: !2918, atomGroup: 9, atomRank: 2)
!2924 = !DILocation(line: 957, column: 35, scope: !2918, atomGroup: 9, atomRank: 1)
!2925 = !DILocation(line: 959, column: 20, scope: !2926)
!2926 = distinct !DILexicalBlock(scope: !2918, file: !90, line: 959, column: 20)
!2927 = !DILocation(line: 959, column: 37, scope: !2926, atomGroup: 10, atomRank: 2)
!2928 = !DILocation(line: 959, column: 42, scope: !2926, atomGroup: 10, atomRank: 1)
!2929 = !DILocation(line: 959, column: 45, scope: !2926)
!2930 = !DILocation(line: 959, column: 53, scope: !2926)
!2931 = !DILocation(line: 959, column: 63, scope: !2926, atomGroup: 11, atomRank: 2)
!2932 = !DILocation(line: 959, column: 42, scope: !2926, atomGroup: 11, atomRank: 1)
!2933 = !DILocation(line: 960, column: 31, scope: !2934)
!2934 = distinct !DILexicalBlock(scope: !2926, file: !90, line: 959, column: 69)
!2935 = !DILocation(line: 960, column: 23, scope: !2934)
!2936 = !DILocation(line: 960, column: 38, scope: !2934)
!2937 = !DILocation(line: 961, column: 9, scope: !2934)
!2938 = !DILocation(line: 0, scope: !2918)
!2939 = !DILocation(line: 962, column: 21, scope: !2940)
!2940 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 962, column: 13)
!2941 = !DILocation(line: 962, column: 32, scope: !2940)
!2942 = !DILocation(line: 962, column: 32, scope: !2940, atomGroup: 12, atomRank: 2)
!2943 = !DILocation(line: 962, column: 32, scope: !2940, atomGroup: 12, atomRank: 1)
!2944 = !DILocation(line: 963, column: 13, scope: !2945)
!2945 = distinct !DILexicalBlock(scope: !2940, file: !90, line: 962, column: 46)
!2946 = !DILocation(line: 964, column: 9, scope: !2945)
!2947 = !DILocation(line: 964, column: 39, scope: !2948)
!2948 = distinct !DILexicalBlock(scope: !2940, file: !90, line: 964, column: 20)
!2949 = !DILocation(line: 964, column: 39, scope: !2948, atomGroup: 13, atomRank: 2)
!2950 = !DILocation(line: 964, column: 39, scope: !2948, atomGroup: 13, atomRank: 1)
!2951 = !DILocation(line: 965, column: 13, scope: !2952)
!2952 = distinct !DILexicalBlock(scope: !2948, file: !90, line: 964, column: 53)
!2953 = !DILocation(line: 966, column: 9, scope: !2952)
!2954 = !DILocation(line: 966, column: 28, scope: !2955)
!2955 = distinct !DILexicalBlock(scope: !2948, file: !90, line: 966, column: 20)
!2956 = !DILocation(line: 966, column: 40, scope: !2955)
!2957 = !DILocation(line: 966, column: 40, scope: !2955, atomGroup: 14, atomRank: 2)
!2958 = !DILocation(line: 966, column: 40, scope: !2955, atomGroup: 14, atomRank: 1)
!2959 = !DILocation(line: 967, column: 21, scope: !2960)
!2960 = distinct !DILexicalBlock(scope: !2955, file: !90, line: 966, column: 54)
!2961 = !DILocation(line: 967, column: 29, scope: !2960)
!2962 = !DILocation(line: 967, column: 41, scope: !2960)
!2963 = !DILocation(line: 967, column: 21, scope: !2960, atomGroup: 15, atomRank: 2)
!2964 = !DILocation(line: 967, column: 13, scope: !2960, atomGroup: 15, atomRank: 1)
!2965 = !DILocation(line: 969, column: 25, scope: !2966)
!2966 = distinct !DILexicalBlock(scope: !2960, file: !90, line: 967, column: 49)
!2967 = !DILocation(line: 969, column: 32, scope: !2966, atomGroup: 16, atomRank: 1)
!2968 = !DILocation(line: 970, column: 17, scope: !2966)
!2969 = !DILocation(line: 970, column: 25, scope: !2966)
!2970 = !DILocation(line: 970, column: 31, scope: !2966)
!2971 = !DILocation(line: 970, column: 31, scope: !2966, atomGroup: 17, atomRank: 2)
!2972 = !DILocation(line: 970, column: 31, scope: !2966, atomGroup: 17, atomRank: 1)
!2973 = !DILocation(line: 971, column: 72, scope: !2966)
!2974 = !DILocation(line: 971, column: 84, scope: !2966)
!2975 = !DILocation(line: 971, column: 34, scope: !2966)
!2976 = !DILocation(line: 971, column: 92, scope: !2966)
!2977 = !DILocation(line: 971, column: 100, scope: !2966)
!2978 = !DILocation(line: 0, scope: !482, inlinedAt: !2979)
!2979 = distinct !DILocation(line: 971, column: 17, scope: !2966)
!2980 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2979, atomGroup: 4, atomRank: 2)
!2981 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2979, atomGroup: 4, atomRank: 1)
!2982 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2979)
!2983 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2979, atomGroup: 148, atomRank: 2)
!2984 = !DILocation(line: 55, column: 9, scope: !492, inlinedAt: !2979)
!2985 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2979, atomGroup: 148, atomRank: 1)
!2986 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2979, atomGroup: 152, atomRank: 2)
!2987 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2979, atomGroup: 152, atomRank: 1)
!2988 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2979, atomGroup: 156, atomRank: 2)
!2989 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2979, atomGroup: 156, atomRank: 1)
!2990 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !2979, atomGroup: 160, atomRank: 2)
!2991 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !2979, atomGroup: 160, atomRank: 1)
!2992 = !DILocation(line: 972, column: 34, scope: !2966)
!2993 = !DILocation(line: 972, column: 42, scope: !2966)
!2994 = !DILocation(line: 972, column: 33, scope: !2966)
!2995 = !DILocation(line: 972, column: 17, scope: !2966)
!2996 = !DILocation(line: 973, column: 55, scope: !2966)
!2997 = !DILocation(line: 973, column: 67, scope: !2966)
!2998 = !DILocation(line: 973, column: 73, scope: !2966)
!2999 = !DILocation(line: 973, column: 73, scope: !2966, atomGroup: 18, atomRank: 2)
!3000 = !DILocation(line: 973, column: 73, scope: !2966, atomGroup: 18, atomRank: 1)
!3001 = !DILocation(line: 974, column: 17, scope: !2966, atomGroup: 19, atomRank: 1)
!3002 = !DILocation(line: 976, column: 17, scope: !2966)
!3003 = !DILocation(line: 977, column: 17, scope: !2966)
!3004 = !DILocation(line: 977, column: 25, scope: !2966)
!3005 = !DILocation(line: 977, column: 31, scope: !2966, atomGroup: 20, atomRank: 1)
!3006 = !DILocation(line: 978, column: 34, scope: !2966)
!3007 = !DILocation(line: 978, column: 42, scope: !2966)
!3008 = !DILocation(line: 978, column: 33, scope: !2966)
!3009 = !DILocation(line: 978, column: 17, scope: !2966)
!3010 = !DILocation(line: 979, column: 17, scope: !2966)
!3011 = !DILocation(line: 980, column: 17, scope: !2966)
!3012 = !DILocation(line: 981, column: 32, scope: !2966)
!3013 = !DILocation(line: 981, column: 17, scope: !2966)
!3014 = !DILocation(line: 982, column: 17, scope: !2966, atomGroup: 21, atomRank: 1)
!3015 = !DILocation(line: 984, column: 13, scope: !2960)
!3016 = !DILocation(line: 985, column: 9, scope: !2960)
!3017 = !DILocation(line: 985, column: 40, scope: !3018)
!3018 = distinct !DILexicalBlock(scope: !2955, file: !90, line: 985, column: 20)
!3019 = !DILocation(line: 985, column: 40, scope: !3018, atomGroup: 22, atomRank: 2)
!3020 = !DILocation(line: 985, column: 40, scope: !3018, atomGroup: 22, atomRank: 1)
!3021 = !DILocation(line: 986, column: 30, scope: !3022)
!3022 = distinct !DILexicalBlock(scope: !3018, file: !90, line: 985, column: 54)
!3023 = !DILocation(line: 986, column: 38, scope: !3022)
!3024 = !DILocation(line: 986, column: 29, scope: !3022)
!3025 = !DILocation(line: 986, column: 13, scope: !3022)
!3026 = !DILocation(line: 987, column: 13, scope: !3022)
!3027 = !DILocation(line: 987, column: 21, scope: !3022)
!3028 = !DILocation(line: 987, column: 27, scope: !3022)
!3029 = !DILocation(line: 987, column: 27, scope: !3022, atomGroup: 23, atomRank: 2)
!3030 = !DILocation(line: 987, column: 27, scope: !3022, atomGroup: 23, atomRank: 1)
!3031 = !DILocation(line: 988, column: 13, scope: !3022)
!3032 = !DILocation(line: 988, column: 21, scope: !3022)
!3033 = !DILocation(line: 988, column: 28, scope: !3022, atomGroup: 24, atomRank: 1)
!3034 = !DILocation(line: 989, column: 13, scope: !3022)
!3035 = !DILocation(line: 990, column: 13, scope: !3022)
!3036 = !DILocation(line: 991, column: 9, scope: !3022)
!3037 = !DILocation(line: 994, column: 13, scope: !3038)
!3038 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 994, column: 13)
!3039 = !DILocation(line: 994, column: 30, scope: !3038, atomGroup: 26, atomRank: 2)
!3040 = !DILocation(line: 994, column: 35, scope: !3038, atomGroup: 26, atomRank: 1)
!3041 = !DILocation(line: 994, column: 38, scope: !3038)
!3042 = !DILocation(line: 994, column: 46, scope: !3038)
!3043 = !DILocation(line: 994, column: 56, scope: !3038, atomGroup: 27, atomRank: 2)
!3044 = !DILocation(line: 994, column: 35, scope: !3038, atomGroup: 27, atomRank: 1)
!3045 = !DILocation(line: 995, column: 23, scope: !3046)
!3046 = distinct !DILexicalBlock(scope: !3038, file: !90, line: 994, column: 62)
!3047 = !DILocation(line: 995, column: 38, scope: !3046)
!3048 = !DILocation(line: 995, column: 13, scope: !3046)
!3049 = !DILocation(line: 996, column: 9, scope: !3046)
!3050 = !DILocation(line: 997, column: 21, scope: !3051)
!3051 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 997, column: 13)
!3052 = !DILocation(line: 997, column: 32, scope: !3051)
!3053 = !DILocation(line: 997, column: 32, scope: !3051, atomGroup: 28, atomRank: 2)
!3054 = !DILocation(line: 997, column: 32, scope: !3051, atomGroup: 28, atomRank: 1)
!3055 = !DILocation(line: 998, column: 13, scope: !3056)
!3056 = distinct !DILexicalBlock(scope: !3051, file: !90, line: 997, column: 46)
!3057 = !DILocation(line: 999, column: 9, scope: !3056)
!3058 = !DILocation(line: 999, column: 39, scope: !3059)
!3059 = distinct !DILexicalBlock(scope: !3051, file: !90, line: 999, column: 20)
!3060 = !DILocation(line: 999, column: 39, scope: !3059, atomGroup: 29, atomRank: 2)
!3061 = !DILocation(line: 999, column: 39, scope: !3059, atomGroup: 29, atomRank: 1)
!3062 = !DILocation(line: 1000, column: 13, scope: !3063)
!3063 = distinct !DILexicalBlock(scope: !3059, file: !90, line: 999, column: 53)
!3064 = !DILocation(line: 1001, column: 9, scope: !3063)
!3065 = !DILocation(line: 1001, column: 28, scope: !3066)
!3066 = distinct !DILexicalBlock(scope: !3059, file: !90, line: 1001, column: 20)
!3067 = !DILocation(line: 1001, column: 40, scope: !3066)
!3068 = !DILocation(line: 1001, column: 40, scope: !3066, atomGroup: 30, atomRank: 2)
!3069 = !DILocation(line: 1001, column: 40, scope: !3066, atomGroup: 30, atomRank: 1)
!3070 = !DILocation(line: 1002, column: 13, scope: !3071)
!3071 = distinct !DILexicalBlock(scope: !3066, file: !90, line: 1001, column: 54)
!3072 = !DILocation(line: 1003, column: 13, scope: !3071)
!3073 = !DILocation(line: 1004, column: 13, scope: !3071)
!3074 = !DILocation(line: 1004, column: 21, scope: !3071)
!3075 = !DILocation(line: 1004, column: 27, scope: !3071, atomGroup: 31, atomRank: 1)
!3076 = !DILocation(line: 1005, column: 30, scope: !3071)
!3077 = !DILocation(line: 1005, column: 38, scope: !3071)
!3078 = !DILocation(line: 1005, column: 29, scope: !3071)
!3079 = !DILocation(line: 1005, column: 13, scope: !3071)
!3080 = !DILocation(line: 1006, column: 13, scope: !3071)
!3081 = !DILocation(line: 1007, column: 30, scope: !3071)
!3082 = !DILocation(line: 1007, column: 38, scope: !3071)
!3083 = !DILocation(line: 1007, column: 13, scope: !3071)
!3084 = !DILocation(line: 1008, column: 13, scope: !3071)
!3085 = !DILocation(line: 1009, column: 13, scope: !3071)
!3086 = !DILocation(line: 1010, column: 9, scope: !3071)
!3087 = !DILocation(line: 1010, column: 40, scope: !3088)
!3088 = distinct !DILexicalBlock(scope: !3066, file: !90, line: 1010, column: 20)
!3089 = !DILocation(line: 1010, column: 40, scope: !3088, atomGroup: 32, atomRank: 2)
!3090 = !DILocation(line: 1010, column: 40, scope: !3088, atomGroup: 32, atomRank: 1)
!3091 = !DILocation(line: 1011, column: 13, scope: !3092)
!3092 = distinct !DILexicalBlock(scope: !3088, file: !90, line: 1010, column: 54)
!3093 = !DILocation(line: 1012, column: 13, scope: !3092)
!3094 = !DILocation(line: 1012, column: 21, scope: !3092)
!3095 = !DILocation(line: 1012, column: 27, scope: !3092, atomGroup: 33, atomRank: 1)
!3096 = !DILocation(line: 1013, column: 30, scope: !3092)
!3097 = !DILocation(line: 1013, column: 38, scope: !3092)
!3098 = !DILocation(line: 1013, column: 29, scope: !3092)
!3099 = !DILocation(line: 1013, column: 13, scope: !3092)
!3100 = !DILocation(line: 1014, column: 13, scope: !3092)
!3101 = !DILocation(line: 1015, column: 23, scope: !3092)
!3102 = !DILocation(line: 1015, column: 31, scope: !3092)
!3103 = !DILocation(line: 1015, column: 38, scope: !3092)
!3104 = !DILocation(line: 1015, column: 13, scope: !3092)
!3105 = !DILocation(line: 1016, column: 28, scope: !3092)
!3106 = !DILocation(line: 1016, column: 36, scope: !3092)
!3107 = !DILocation(line: 1016, column: 13, scope: !3092)
!3108 = !DILocation(line: 1017, column: 13, scope: !3092)
!3109 = !DILocation(line: 1018, column: 9, scope: !3092)
!3110 = !DILocation(line: 1021, column: 13, scope: !3111)
!3111 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1021, column: 13)
!3112 = !DILocation(line: 1021, column: 30, scope: !3111, atomGroup: 35, atomRank: 2)
!3113 = !DILocation(line: 1021, column: 35, scope: !3111, atomGroup: 35, atomRank: 1)
!3114 = !DILocation(line: 1021, column: 38, scope: !3111)
!3115 = !DILocation(line: 1021, column: 46, scope: !3111)
!3116 = !DILocation(line: 1021, column: 56, scope: !3111, atomGroup: 36, atomRank: 2)
!3117 = !DILocation(line: 1021, column: 35, scope: !3111, atomGroup: 36, atomRank: 1)
!3118 = !DILocation(line: 1022, column: 31, scope: !3119)
!3119 = distinct !DILexicalBlock(scope: !3111, file: !90, line: 1021, column: 62)
!3120 = !DILocation(line: 1022, column: 40, scope: !3119)
!3121 = !DILocation(line: 1022, column: 23, scope: !3119)
!3122 = !DILocation(line: 1022, column: 65, scope: !3119)
!3123 = !DILocation(line: 1022, column: 79, scope: !3119)
!3124 = !DILocation(line: 1022, column: 13, scope: !3119)
!3125 = !DILocation(line: 1023, column: 9, scope: !3119)
!3126 = !DILocation(line: 1024, column: 21, scope: !3127)
!3127 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1024, column: 13)
!3128 = !DILocation(line: 1024, column: 32, scope: !3127)
!3129 = !DILocation(line: 1024, column: 32, scope: !3127, atomGroup: 37, atomRank: 2)
!3130 = !DILocation(line: 1024, column: 32, scope: !3127, atomGroup: 37, atomRank: 1)
!3131 = !DILocation(line: 1025, column: 13, scope: !3132)
!3132 = distinct !DILexicalBlock(scope: !3127, file: !90, line: 1024, column: 46)
!3133 = !DILocation(line: 1026, column: 9, scope: !3132)
!3134 = !DILocation(line: 1026, column: 39, scope: !3135)
!3135 = distinct !DILexicalBlock(scope: !3127, file: !90, line: 1026, column: 20)
!3136 = !DILocation(line: 1026, column: 39, scope: !3135, atomGroup: 38, atomRank: 2)
!3137 = !DILocation(line: 1026, column: 39, scope: !3135, atomGroup: 38, atomRank: 1)
!3138 = !DILocation(line: 1027, column: 13, scope: !3139)
!3139 = distinct !DILexicalBlock(scope: !3135, file: !90, line: 1026, column: 53)
!3140 = !DILocation(line: 1028, column: 9, scope: !3139)
!3141 = !DILocation(line: 1028, column: 28, scope: !3142)
!3142 = distinct !DILexicalBlock(scope: !3135, file: !90, line: 1028, column: 20)
!3143 = !DILocation(line: 1028, column: 40, scope: !3142)
!3144 = !DILocation(line: 1028, column: 40, scope: !3142, atomGroup: 39, atomRank: 2)
!3145 = !DILocation(line: 1028, column: 40, scope: !3142, atomGroup: 39, atomRank: 1)
!3146 = !DILocation(line: 1029, column: 30, scope: !3147)
!3147 = distinct !DILexicalBlock(scope: !3142, file: !90, line: 1028, column: 54)
!3148 = !DILocation(line: 1029, column: 38, scope: !3147)
!3149 = !DILocation(line: 1029, column: 13, scope: !3147)
!3150 = !DILocation(line: 1030, column: 13, scope: !3147)
!3151 = !DILocation(line: 1030, column: 21, scope: !3147)
!3152 = !DILocation(line: 1030, column: 27, scope: !3147, atomGroup: 40, atomRank: 1)
!3153 = !DILocation(line: 1031, column: 30, scope: !3147)
!3154 = !DILocation(line: 1031, column: 38, scope: !3147)
!3155 = !DILocation(line: 1031, column: 29, scope: !3147)
!3156 = !DILocation(line: 1031, column: 13, scope: !3147)
!3157 = !DILocation(line: 1032, column: 13, scope: !3147)
!3158 = !DILocation(line: 1033, column: 23, scope: !3147)
!3159 = !DILocation(line: 1033, column: 37, scope: !3147)
!3160 = !DILocation(line: 1033, column: 13, scope: !3147)
!3161 = !DILocation(line: 1034, column: 13, scope: !3147)
!3162 = !DILocation(line: 1034, column: 29, scope: !3147, atomGroup: 41, atomRank: 1)
!3163 = !DILocation(line: 1035, column: 31, scope: !3147)
!3164 = !DILocation(line: 1035, column: 39, scope: !3147)
!3165 = !DILocation(line: 1035, column: 53, scope: !3147)
!3166 = !DILocation(line: 1035, column: 43, scope: !3147, atomGroup: 42, atomRank: 2)
!3167 = !DILocation(line: 1035, column: 21, scope: !3147)
!3168 = !DILocation(line: 1035, column: 28, scope: !3147, atomGroup: 42, atomRank: 1)
!3169 = !DILocation(line: 1036, column: 9, scope: !3147)
!3170 = !DILocation(line: 1037, column: 21, scope: !3171)
!3171 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1037, column: 13)
!3172 = !DILocation(line: 1037, column: 33, scope: !3171)
!3173 = !DILocation(line: 1037, column: 33, scope: !3171, atomGroup: 43, atomRank: 2)
!3174 = !DILocation(line: 1037, column: 33, scope: !3171, atomGroup: 43, atomRank: 1)
!3175 = !DILocation(line: 1038, column: 30, scope: !3176)
!3176 = distinct !DILexicalBlock(scope: !3171, file: !90, line: 1037, column: 47)
!3177 = !DILocation(line: 1038, column: 38, scope: !3176)
!3178 = !DILocation(line: 1038, column: 13, scope: !3176)
!3179 = !DILocation(line: 1039, column: 13, scope: !3176)
!3180 = !DILocation(line: 1039, column: 21, scope: !3176)
!3181 = !DILocation(line: 1039, column: 27, scope: !3176, atomGroup: 44, atomRank: 1)
!3182 = !DILocation(line: 1040, column: 30, scope: !3176)
!3183 = !DILocation(line: 1040, column: 38, scope: !3176)
!3184 = !DILocation(line: 1040, column: 29, scope: !3176)
!3185 = !DILocation(line: 1040, column: 13, scope: !3176)
!3186 = !DILocation(line: 1041, column: 13, scope: !3176)
!3187 = !DILocation(line: 464, column: 37, scope: !1452, inlinedAt: !3188)
!3188 = distinct !DILocation(line: 1042, column: 13, scope: !3176)
!3189 = !DILocation(line: 464, column: 45, scope: !1452, inlinedAt: !3188)
!3190 = !DILocation(line: 464, column: 59, scope: !1452, inlinedAt: !3188)
!3191 = !DILocation(line: 464, column: 49, scope: !1452, inlinedAt: !3188, atomGroup: 1, atomRank: 2)
!3192 = !DILocation(line: 464, column: 13, scope: !1452, inlinedAt: !3188)
!3193 = !DILocation(line: 464, column: 19, scope: !1452, inlinedAt: !3188)
!3194 = !DILocation(line: 464, column: 5, scope: !1452, inlinedAt: !3188)
!3195 = !DILocation(line: 464, column: 35, scope: !1452, inlinedAt: !3188, atomGroup: 1, atomRank: 1)
!3196 = !DILocation(line: 1043, column: 13, scope: !3176)
!3197 = !DILocation(line: 1044, column: 13, scope: !3176)
!3198 = !DILocation(line: 1045, column: 23, scope: !3176)
!3199 = !DILocation(line: 1045, column: 38, scope: !3176)
!3200 = !DILocation(line: 1045, column: 13, scope: !3176)
!3201 = !DILocation(line: 1046, column: 9, scope: !3176)
!3202 = !DILocation(line: 1049, column: 24, scope: !3203)
!3203 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1049, column: 13)
!3204 = !DILocation(line: 1049, column: 36, scope: !3203)
!3205 = !DILocation(line: 1049, column: 36, scope: !3203, atomGroup: 46, atomRank: 2)
!3206 = !DILocation(line: 1049, column: 50, scope: !3203, atomGroup: 46, atomRank: 1)
!3207 = !DILocation(line: 1049, column: 53, scope: !3203)
!3208 = !DILocation(line: 1049, column: 70, scope: !3203, atomGroup: 47, atomRank: 2)
!3209 = !DILocation(line: 1049, column: 76, scope: !3203, atomGroup: 47, atomRank: 1)
!3210 = !DILocation(line: 1049, column: 79, scope: !3203)
!3211 = !DILocation(line: 1049, column: 87, scope: !3203)
!3212 = !DILocation(line: 1049, column: 97, scope: !3203, atomGroup: 48, atomRank: 2)
!3213 = !DILocation(line: 1049, column: 108, scope: !3203, atomGroup: 48, atomRank: 1)
!3214 = !DILocation(line: 1049, column: 122, scope: !3203)
!3215 = !DILocation(line: 1049, column: 134, scope: !3203)
!3216 = !DILocation(line: 1049, column: 134, scope: !3203, atomGroup: 49, atomRank: 2)
!3217 = !DILocation(line: 1049, column: 148, scope: !3203, atomGroup: 49, atomRank: 1)
!3218 = !DILocation(line: 1049, column: 151, scope: !3203)
!3219 = !DILocation(line: 1049, column: 168, scope: !3203, atomGroup: 50, atomRank: 2)
!3220 = !DILocation(line: 1049, column: 174, scope: !3203, atomGroup: 50, atomRank: 1)
!3221 = !DILocation(line: 1049, column: 177, scope: !3203)
!3222 = !DILocation(line: 1049, column: 185, scope: !3203)
!3223 = !DILocation(line: 1049, column: 195, scope: !3203, atomGroup: 51, atomRank: 2)
!3224 = !DILocation(line: 1049, column: 206, scope: !3203, atomGroup: 51, atomRank: 1)
!3225 = !DILocation(line: 1049, column: 220, scope: !3203)
!3226 = !DILocation(line: 1049, column: 232, scope: !3203)
!3227 = !DILocation(line: 1049, column: 232, scope: !3203, atomGroup: 52, atomRank: 2)
!3228 = !DILocation(line: 1049, column: 246, scope: !3203, atomGroup: 52, atomRank: 1)
!3229 = !DILocation(line: 1049, column: 249, scope: !3203)
!3230 = !DILocation(line: 1049, column: 266, scope: !3203, atomGroup: 53, atomRank: 2)
!3231 = !DILocation(line: 1049, column: 272, scope: !3203, atomGroup: 53, atomRank: 1)
!3232 = !DILocation(line: 1049, column: 275, scope: !3203)
!3233 = !DILocation(line: 1049, column: 283, scope: !3203)
!3234 = !DILocation(line: 1049, column: 293, scope: !3203, atomGroup: 54, atomRank: 2)
!3235 = !DILocation(line: 1049, column: 304, scope: !3203, atomGroup: 54, atomRank: 1)
!3236 = !DILocation(line: 1049, column: 318, scope: !3203)
!3237 = !DILocation(line: 1049, column: 330, scope: !3203)
!3238 = !DILocation(line: 1049, column: 330, scope: !3203, atomGroup: 55, atomRank: 2)
!3239 = !DILocation(line: 1049, column: 344, scope: !3203, atomGroup: 55, atomRank: 1)
!3240 = !DILocation(line: 1049, column: 347, scope: !3203)
!3241 = !DILocation(line: 1049, column: 364, scope: !3203, atomGroup: 56, atomRank: 2)
!3242 = !DILocation(line: 1049, column: 370, scope: !3203, atomGroup: 56, atomRank: 1)
!3243 = !DILocation(line: 1049, column: 373, scope: !3203)
!3244 = !DILocation(line: 1049, column: 381, scope: !3203)
!3245 = !DILocation(line: 1049, column: 391, scope: !3203, atomGroup: 57, atomRank: 2)
!3246 = !DILocation(line: 1049, column: 304, scope: !3203, atomGroup: 57, atomRank: 1)
!3247 = !DILocation(line: 1050, column: 25, scope: !3248)
!3248 = distinct !DILexicalBlock(scope: !3249, file: !90, line: 1050, column: 17)
!3249 = distinct !DILexicalBlock(scope: !3203, file: !90, line: 1049, column: 403)
!3250 = !DILocation(line: 1050, column: 37, scope: !3248)
!3251 = !DILocation(line: 1050, column: 37, scope: !3248, atomGroup: 58, atomRank: 2)
!3252 = !DILocation(line: 1050, column: 37, scope: !3248, atomGroup: 58, atomRank: 1)
!3253 = !DILocation(line: 1051, column: 17, scope: !3254)
!3254 = distinct !DILexicalBlock(scope: !3248, file: !90, line: 1050, column: 51)
!3255 = !DILocation(line: 1053, column: 13, scope: !3249)
!3256 = !DILocation(line: 1052, column: 13, scope: !3254)
!3257 = !DILocation(line: 1053, column: 21, scope: !3249)
!3258 = !DILocation(line: 1053, column: 27, scope: !3249, atomGroup: 59, atomRank: 1)
!3259 = !DILocation(line: 1054, column: 30, scope: !3249)
!3260 = !DILocation(line: 1054, column: 38, scope: !3249)
!3261 = !DILocation(line: 1054, column: 29, scope: !3249)
!3262 = !DILocation(line: 1054, column: 13, scope: !3249)
!3263 = !DILocation(line: 1055, column: 13, scope: !3249)
!3264 = !DILocation(line: 1055, column: 21, scope: !3249)
!3265 = !DILocation(line: 1055, column: 26, scope: !3249, atomGroup: 60, atomRank: 1)
!3266 = !DILocation(line: 1056, column: 13, scope: !3249)
!3267 = !DILocation(line: 1057, column: 13, scope: !3249)
!3268 = !DILocation(line: 1058, column: 28, scope: !3249)
!3269 = !DILocation(line: 1058, column: 36, scope: !3249)
!3270 = !DILocation(line: 1058, column: 13, scope: !3249)
!3271 = !DILocation(line: 1059, column: 33, scope: !3249)
!3272 = !DILocation(line: 1059, column: 41, scope: !3249)
!3273 = !DILocation(line: 1059, column: 47, scope: !3249)
!3274 = !DILocation(line: 1059, column: 72, scope: !3249)
!3275 = !DILocation(line: 1059, column: 86, scope: !3249)
!3276 = !DILocation(line: 1059, column: 100, scope: !3249)
!3277 = !DILocation(line: 1059, column: 33, scope: !3249, atomGroup: 61, atomRank: 2)
!3278 = !DILocation(line: 1059, column: 21, scope: !3249)
!3279 = !DILocation(line: 1059, column: 31, scope: !3249, atomGroup: 61, atomRank: 1)
!3280 = !DILocation(line: 1060, column: 31, scope: !3249)
!3281 = !DILocation(line: 1060, column: 39, scope: !3249)
!3282 = !DILocation(line: 1060, column: 49, scope: !3249)
!3283 = !DILocation(line: 1060, column: 74, scope: !3249)
!3284 = !DILocation(line: 1060, column: 88, scope: !3249)
!3285 = !DILocation(line: 1060, column: 31, scope: !3249, atomGroup: 62, atomRank: 2)
!3286 = !DILocation(line: 1060, column: 21, scope: !3249)
!3287 = !DILocation(line: 1060, column: 29, scope: !3249, atomGroup: 62, atomRank: 1)
!3288 = !DILocation(line: 1061, column: 13, scope: !3249)
!3289 = !DILocation(line: 1062, column: 13, scope: !3249)
!3290 = !DILocation(line: 1062, column: 21, scope: !3249)
!3291 = !DILocation(line: 1062, column: 27, scope: !3249)
!3292 = !DILocation(line: 1062, column: 27, scope: !3249, atomGroup: 63, atomRank: 2)
!3293 = !DILocation(line: 1062, column: 27, scope: !3249, atomGroup: 63, atomRank: 1)
!3294 = !DILocation(line: 1063, column: 9, scope: !3249)
!3295 = !DILocation(line: 1066, column: 21, scope: !2895)
!3296 = !DILocation(line: 1066, column: 33, scope: !2895)
!3297 = !DILocation(line: 1066, column: 33, scope: !2895, atomGroup: 65, atomRank: 2)
!3298 = !DILocation(line: 1066, column: 33, scope: !2895, atomGroup: 65, atomRank: 1)
!3299 = !DILocation(line: 1067, column: 21, scope: !2894)
!3300 = !DILocation(line: 1067, column: 25, scope: !2894)
!3301 = !DILocation(line: 1067, column: 25, scope: !2894, atomGroup: 66, atomRank: 2)
!3302 = !DILocation(line: 1067, column: 25, scope: !2894, atomGroup: 66, atomRank: 1)
!3303 = !DILocation(line: 1068, column: 13, scope: !2894)
!3304 = !DILocation(line: 1068, column: 29, scope: !2894, atomGroup: 67, atomRank: 1)
!3305 = !DILocation(line: 1069, column: 17, scope: !2893)
!3306 = !DILocation(line: 1069, column: 25, scope: !2893)
!3307 = !DILocation(line: 1069, column: 40, scope: !2893)
!3308 = !DILocation(line: 1069, column: 30, scope: !2893, atomGroup: 68, atomRank: 2)
!3309 = !DILocation(line: 1069, column: 30, scope: !2893, atomGroup: 68, atomRank: 1)
!3310 = !DILocation(line: 1070, column: 45, scope: !3311)
!3311 = distinct !DILexicalBlock(scope: !2893, file: !90, line: 1069, column: 49)
!3312 = !DILocation(line: 1070, column: 51, scope: !3311)
!3313 = !DILocation(line: 1070, column: 37, scope: !3311)
!3314 = !DILocation(line: 1070, column: 76, scope: !3311)
!3315 = !DILocation(line: 1070, column: 90, scope: !3311)
!3316 = !DILocation(line: 1070, column: 37, scope: !3311, atomGroup: 69, atomRank: 2)
!3317 = !DILocation(line: 1070, column: 25, scope: !3311)
!3318 = !DILocation(line: 1070, column: 35, scope: !3311, atomGroup: 69, atomRank: 1)
!3319 = !DILocalVariable(name: "i", scope: !3320, file: !90, line: 929, type: !24)
!3320 = distinct !DISubprogram(name: "Train_PageHasImage", scope: !90, file: !90, line: 928, type: !426, scopeLine: 928, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3321, keyInstructions: true)
!3321 = !{!3319}
!3322 = !DILocation(line: 0, scope: !3320, inlinedAt: !3323)
!3323 = distinct !DILocation(line: 1071, column: 21, scope: !3324)
!3324 = distinct !DILexicalBlock(scope: !3311, file: !90, line: 1071, column: 21)
!3325 = !DILocation(line: 931, column: 19, scope: !3326, inlinedAt: !3323, atomGroup: 205, atomRank: 1)
!3326 = distinct !DILexicalBlock(scope: !3320, file: !90, line: 931, column: 5)
!3327 = !DILocation(line: 931, column: 5, scope: !3320, inlinedAt: !3323, atomGroup: 206, atomRank: 1)
!3328 = !DILocation(line: 931, column: 46, scope: !3326, inlinedAt: !3323, atomGroup: 6, atomRank: 2)
!3329 = !DILocation(line: 931, column: 19, scope: !3326, inlinedAt: !3323, atomGroup: 2, atomRank: 1)
!3330 = !DILocation(line: 931, column: 5, scope: !3320, inlinedAt: !3323, atomGroup: 3, atomRank: 1)
!3331 = distinct !{!3331, !3332, !3333}
!3332 = !DILocation(line: 931, column: 5, scope: !3320, inlinedAt: !3323)
!3333 = !DILocation(line: 935, column: 5, scope: !3320, inlinedAt: !3323)
!3334 = !DILocation(line: 932, column: 34, scope: !3335, inlinedAt: !3323)
!3335 = distinct !DILexicalBlock(scope: !3336, file: !90, line: 932, column: 13)
!3336 = distinct !DILexicalBlock(scope: !3326, file: !90, line: 931, column: 50)
!3337 = !DILocation(line: 932, column: 31, scope: !3335, inlinedAt: !3323, atomGroup: 4, atomRank: 2)
!3338 = !DILocation(line: 932, column: 31, scope: !3335, inlinedAt: !3323, atomGroup: 4, atomRank: 1)
!3339 = !DILocation(line: 1072, column: 29, scope: !3340)
!3340 = distinct !DILexicalBlock(scope: !3324, file: !90, line: 1071, column: 43)
!3341 = !DILocation(line: 1072, column: 35, scope: !3340)
!3342 = !DILocation(line: 1072, column: 35, scope: !3340, atomGroup: 71, atomRank: 2)
!3343 = !DILocation(line: 1072, column: 35, scope: !3340, atomGroup: 71, atomRank: 1)
!3344 = !DILocation(line: 1073, column: 38, scope: !3340)
!3345 = !DILocation(line: 1073, column: 46, scope: !3340)
!3346 = !DILocation(line: 1073, column: 37, scope: !3340)
!3347 = !DILocation(line: 1073, column: 21, scope: !3340)
!3348 = !DILocation(line: 1074, column: 17, scope: !3340)
!3349 = !DILocation(line: 1075, column: 17, scope: !3311)
!3350 = !DILocation(line: 1076, column: 17, scope: !3311)
!3351 = !DILocation(line: 1077, column: 13, scope: !3311)
!3352 = !DILocation(line: 1078, column: 28, scope: !2892)
!3353 = !DILocation(line: 1078, column: 48, scope: !2892)
!3354 = !DILocation(line: 1078, column: 48, scope: !2892, atomGroup: 72, atomRank: 2)
!3355 = !DILocation(line: 0, scope: !2892)
!3356 = !DILocation(line: 1080, column: 17, scope: !2892)
!3357 = !DILocation(line: 1081, column: 42, scope: !3358, atomGroup: 73, atomRank: 1)
!3358 = distinct !DILexicalBlock(scope: !2892, file: !90, line: 1081, column: 21)
!3359 = !DILocation(line: 0, scope: !3358)
!3360 = !DILocation(line: 1081, column: 69, scope: !3358)
!3361 = !DILocation(line: 1081, column: 79, scope: !3358, atomGroup: 75, atomRank: 2)
!3362 = !DILocation(line: 1081, column: 58, scope: !3358, atomGroup: 75, atomRank: 1)
!3363 = !DILocation(line: 1082, column: 29, scope: !3364)
!3364 = distinct !DILexicalBlock(scope: !3358, file: !90, line: 1081, column: 88)
!3365 = !DILocation(line: 1082, column: 36, scope: !3364, atomGroup: 76, atomRank: 1)
!3366 = !DILocation(line: 464, column: 37, scope: !1452, inlinedAt: !3367)
!3367 = distinct !DILocation(line: 1083, column: 21, scope: !3364)
!3368 = !DILocation(line: 464, column: 45, scope: !1452, inlinedAt: !3367)
!3369 = !DILocation(line: 464, column: 59, scope: !1452, inlinedAt: !3367)
!3370 = !DILocation(line: 464, column: 49, scope: !1452, inlinedAt: !3367, atomGroup: 1, atomRank: 2)
!3371 = !DILocation(line: 464, column: 13, scope: !1452, inlinedAt: !3367)
!3372 = !DILocation(line: 464, column: 19, scope: !1452, inlinedAt: !3367)
!3373 = !DILocation(line: 464, column: 5, scope: !1452, inlinedAt: !3367)
!3374 = !DILocation(line: 464, column: 35, scope: !1452, inlinedAt: !3367, atomGroup: 1, atomRank: 1)
!3375 = !DILocation(line: 1084, column: 76, scope: !3364)
!3376 = !DILocation(line: 1084, column: 88, scope: !3364)
!3377 = !DILocation(line: 1084, column: 38, scope: !3364)
!3378 = !DILocation(line: 1084, column: 96, scope: !3364)
!3379 = !DILocation(line: 1084, column: 104, scope: !3364)
!3380 = !DILocation(line: 0, scope: !482, inlinedAt: !3381)
!3381 = distinct !DILocation(line: 1084, column: 21, scope: !3364)
!3382 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !3381, atomGroup: 4, atomRank: 2)
!3383 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !3381, atomGroup: 4, atomRank: 1)
!3384 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !3381)
!3385 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !3381, atomGroup: 148, atomRank: 2)
!3386 = !DILocation(line: 55, column: 9, scope: !492, inlinedAt: !3381)
!3387 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !3381, atomGroup: 148, atomRank: 1)
!3388 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !3381, atomGroup: 152, atomRank: 2)
!3389 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !3381, atomGroup: 152, atomRank: 1)
!3390 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !3381, atomGroup: 156, atomRank: 2)
!3391 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !3381, atomGroup: 156, atomRank: 1)
!3392 = !DILocation(line: 55, column: 18, scope: !492, inlinedAt: !3381, atomGroup: 160, atomRank: 2)
!3393 = !DILocation(line: 55, column: 16, scope: !492, inlinedAt: !3381, atomGroup: 160, atomRank: 1)
!3394 = !DILocation(line: 1085, column: 21, scope: !3364)
!3395 = !DILocation(line: 1085, column: 29, scope: !3364)
!3396 = !DILocation(line: 1085, column: 35, scope: !3364)
!3397 = !DILocation(line: 1085, column: 35, scope: !3364, atomGroup: 77, atomRank: 2)
!3398 = !DILocation(line: 1085, column: 35, scope: !3364, atomGroup: 77, atomRank: 1)
!3399 = !DILocation(line: 1086, column: 41, scope: !3400)
!3400 = distinct !DILexicalBlock(scope: !3364, file: !90, line: 1086, column: 25)
!3401 = !DILocation(line: 1086, column: 66, scope: !3400)
!3402 = !DILocation(line: 1086, column: 80, scope: !3400)
!3403 = !DILocation(line: 1086, column: 70, scope: !3400)
!3404 = !DILocation(line: 0, scope: !383, inlinedAt: !3405)
!3405 = distinct !DILocation(line: 1086, column: 25, scope: !3400)
!3406 = !DILocation(line: 17, column: 43, scope: !383, inlinedAt: !3405)
!3407 = !DILocation(line: 17, column: 55, scope: !383, inlinedAt: !3405)
!3408 = !DILocation(line: 17, column: 12, scope: !383, inlinedAt: !3405)
!3409 = !DILocation(line: 17, column: 78, scope: !383, inlinedAt: !3405)
!3410 = !DILocation(line: 17, column: 73, scope: !383, inlinedAt: !3405, atomGroup: 1, atomRank: 2)
!3411 = !DILocation(line: 1086, column: 25, scope: !3400, atomGroup: 78, atomRank: 2)
!3412 = !DILocation(line: 0, scope: !3400)
!3413 = !DILocation(line: 1086, column: 25, scope: !3400, atomGroup: 78, atomRank: 1)
!3414 = !DILocation(line: 1087, column: 81, scope: !3415, atomGroup: 79, atomRank: 2)
!3415 = distinct !DILexicalBlock(scope: !3400, file: !90, line: 1086, column: 87)
!3416 = !DILocation(line: 1087, column: 81, scope: !3415, atomGroup: 79, atomRank: 1)
!3417 = !DILocation(line: 1088, column: 21, scope: !3415)
!3418 = !DILocation(line: 1089, column: 81, scope: !3419, atomGroup: 80, atomRank: 2)
!3419 = distinct !DILexicalBlock(scope: !3400, file: !90, line: 1088, column: 28)
!3420 = !DILocation(line: 1089, column: 81, scope: !3419, atomGroup: 80, atomRank: 1)
!3421 = !DILocation(line: 1092, column: 39, scope: !3422, atomGroup: 83, atomRank: 1)
!3422 = distinct !DILexicalBlock(scope: !3423, file: !90, line: 1091, column: 64)
!3423 = distinct !DILexicalBlock(scope: !3358, file: !90, line: 1091, column: 28)
!3424 = !DILocation(line: 1093, column: 36, scope: !3422)
!3425 = !DILocation(line: 1093, column: 44, scope: !3422)
!3426 = !DILocation(line: 1093, column: 21, scope: !3422)
!3427 = !DILocation(line: 1094, column: 17, scope: !3422)
!3428 = !DILocation(line: 1095, column: 39, scope: !3429, atomGroup: 84, atomRank: 1)
!3429 = distinct !DILexicalBlock(scope: !3423, file: !90, line: 1094, column: 24)
!3430 = !DILocation(line: 1096, column: 21, scope: !3429)
!3431 = !DILocation(line: 1097, column: 36, scope: !3429)
!3432 = !DILocation(line: 1097, column: 21, scope: !3429)
!3433 = !DILocation(line: 1098, column: 41, scope: !3434)
!3434 = distinct !DILexicalBlock(scope: !3429, file: !90, line: 1098, column: 25)
!3435 = !DILocation(line: 1098, column: 66, scope: !3434)
!3436 = !DILocation(line: 1098, column: 80, scope: !3434)
!3437 = !DILocation(line: 1098, column: 70, scope: !3434)
!3438 = !DILocation(line: 0, scope: !383, inlinedAt: !3439)
!3439 = distinct !DILocation(line: 1098, column: 25, scope: !3434)
!3440 = !DILocation(line: 17, column: 43, scope: !383, inlinedAt: !3439)
!3441 = !DILocation(line: 17, column: 55, scope: !383, inlinedAt: !3439)
!3442 = !DILocation(line: 17, column: 12, scope: !383, inlinedAt: !3439)
!3443 = !DILocation(line: 17, column: 78, scope: !383, inlinedAt: !3439)
!3444 = !DILocation(line: 17, column: 73, scope: !383, inlinedAt: !3439, atomGroup: 1, atomRank: 2)
!3445 = !DILocation(line: 1098, column: 25, scope: !3434, atomGroup: 85, atomRank: 2)
!3446 = !DILocation(line: 0, scope: !3434)
!3447 = !DILocation(line: 1098, column: 25, scope: !3434, atomGroup: 85, atomRank: 1)
!3448 = !DILocation(line: 1099, column: 39, scope: !3449, atomGroup: 86, atomRank: 1)
!3449 = distinct !DILexicalBlock(scope: !3434, file: !90, line: 1098, column: 87)
!3450 = !DILocation(line: 1100, column: 42, scope: !3449)
!3451 = !DILocation(line: 1100, column: 50, scope: !3449)
!3452 = !DILocation(line: 1100, column: 41, scope: !3449)
!3453 = !DILocation(line: 1100, column: 25, scope: !3449)
!3454 = !DILocation(line: 1101, column: 25, scope: !3449)
!3455 = !DILocation(line: 1102, column: 35, scope: !3449)
!3456 = !DILocation(line: 1102, column: 43, scope: !3449)
!3457 = !DILocation(line: 1102, column: 52, scope: !3449)
!3458 = !DILocation(line: 1102, column: 77, scope: !3449)
!3459 = !DILocation(line: 1102, column: 91, scope: !3449)
!3460 = !DILocation(line: 1102, column: 25, scope: !3449)
!3461 = !DILocation(line: 1103, column: 21, scope: !3449)
!3462 = !DILocation(line: 1104, column: 39, scope: !3463, atomGroup: 87, atomRank: 1)
!3463 = distinct !DILexicalBlock(scope: !3434, file: !90, line: 1103, column: 28)
!3464 = !DILocation(line: 1105, column: 42, scope: !3463)
!3465 = !DILocation(line: 1105, column: 50, scope: !3463)
!3466 = !DILocation(line: 1105, column: 41, scope: !3463)
!3467 = !DILocation(line: 1105, column: 25, scope: !3463)
!3468 = !DILocation(line: 1106, column: 25, scope: !3463)
!3469 = !DILocation(line: 1110, column: 40, scope: !3470)
!3470 = distinct !DILexicalBlock(scope: !2895, file: !90, line: 1110, column: 20)
!3471 = !DILocation(line: 1110, column: 40, scope: !3470, atomGroup: 88, atomRank: 2)
!3472 = !DILocation(line: 1110, column: 40, scope: !3470, atomGroup: 88, atomRank: 1)
!3473 = !DILocation(line: 1111, column: 13, scope: !3474)
!3474 = distinct !DILexicalBlock(scope: !3470, file: !90, line: 1110, column: 54)
!3475 = !DILocation(line: 1111, column: 29, scope: !3474, atomGroup: 89, atomRank: 1)
!3476 = !DILocation(line: 1112, column: 13, scope: !3474)
!3477 = !DILocation(line: 1112, column: 21, scope: !3474)
!3478 = !DILocation(line: 1112, column: 27, scope: !3474, atomGroup: 90, atomRank: 1)
!3479 = !DILocation(line: 1113, column: 30, scope: !3474)
!3480 = !DILocation(line: 1113, column: 38, scope: !3474)
!3481 = !DILocation(line: 1113, column: 29, scope: !3474)
!3482 = !DILocation(line: 1113, column: 13, scope: !3474)
!3483 = !DILocation(line: 1114, column: 30, scope: !3474)
!3484 = !DILocation(line: 1114, column: 38, scope: !3474)
!3485 = !DILocation(line: 1114, column: 13, scope: !3474)
!3486 = !DILocation(line: 1115, column: 13, scope: !3474)
!3487 = !DILocation(line: 1116, column: 13, scope: !3474)
!3488 = !DILocation(line: 1117, column: 28, scope: !3474)
!3489 = !DILocation(line: 1117, column: 13, scope: !3474)
!3490 = !DILocation(line: 1118, column: 23, scope: !3474)
!3491 = !DILocation(line: 1118, column: 31, scope: !3474)
!3492 = !DILocation(line: 1118, column: 40, scope: !3474)
!3493 = !DILocation(line: 1118, column: 65, scope: !3474)
!3494 = !DILocation(line: 1118, column: 79, scope: !3474)
!3495 = !DILocation(line: 1118, column: 13, scope: !3474)
!3496 = !DILocation(line: 1119, column: 9, scope: !3474)
!3497 = !DILocation(line: 1122, column: 29, scope: !3498)
!3498 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1122, column: 13)
!3499 = !DILocation(line: 1122, column: 29, scope: !3498, atomGroup: 92, atomRank: 2)
!3500 = !DILocation(line: 1122, column: 13, scope: !3498, atomGroup: 92, atomRank: 1)
!3501 = !DILocation(line: 1123, column: 100, scope: !3502)
!3502 = distinct !DILexicalBlock(scope: !3498, file: !90, line: 1122, column: 39)
!3503 = !DILocation(line: 1123, column: 114, scope: !3502)
!3504 = !DILocation(line: 1123, column: 104, scope: !3502)
!3505 = !DILocation(line: 1123, column: 88, scope: !3502)
!3506 = !DILocation(line: 1123, column: 44, scope: !3502)
!3507 = !DILocation(line: 1123, column: 56, scope: !3502)
!3508 = !DILocation(line: 1123, column: 67, scope: !3502)
!3509 = !DILocation(line: 1123, column: 13, scope: !3502)
!3510 = !DILocation(line: 1123, column: 83, scope: !3502)
!3511 = !DILocation(line: 1123, column: 83, scope: !3502, atomGroup: 93, atomRank: 2)
!3512 = !DILocation(line: 1123, column: 83, scope: !3502, atomGroup: 93, atomRank: 1)
!3513 = !DILocation(line: 1124, column: 13, scope: !3502)
!3514 = !DILocation(line: 1124, column: 21, scope: !3502)
!3515 = !DILocation(line: 1124, column: 27, scope: !3502)
!3516 = !DILocation(line: 1124, column: 27, scope: !3502, atomGroup: 94, atomRank: 2)
!3517 = !DILocation(line: 1124, column: 27, scope: !3502, atomGroup: 94, atomRank: 1)
!3518 = !DILocation(line: 1125, column: 9, scope: !3502)
!3519 = !DILocation(line: 0, scope: !2888)
!3520 = !DILocation(line: 1127, column: 24, scope: !3521)
!3521 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1127, column: 13)
!3522 = !DILocation(line: 1127, column: 36, scope: !3521)
!3523 = !DILocation(line: 1127, column: 36, scope: !3521, atomGroup: 96, atomRank: 2)
!3524 = !DILocation(line: 1127, column: 50, scope: !3521, atomGroup: 96, atomRank: 1)
!3525 = !DILocation(line: 1127, column: 53, scope: !3521)
!3526 = !DILocation(line: 1127, column: 70, scope: !3521, atomGroup: 97, atomRank: 2)
!3527 = !DILocation(line: 1127, column: 76, scope: !3521, atomGroup: 97, atomRank: 1)
!3528 = !DILocation(line: 1127, column: 79, scope: !3521)
!3529 = !DILocation(line: 1127, column: 87, scope: !3521)
!3530 = !DILocation(line: 1127, column: 97, scope: !3521, atomGroup: 98, atomRank: 2)
!3531 = !DILocation(line: 1127, column: 13, scope: !3521, atomGroup: 98, atomRank: 1)
!3532 = !DILocation(line: 1128, column: 38, scope: !3533)
!3533 = distinct !DILexicalBlock(scope: !3534, file: !90, line: 1128, column: 17)
!3534 = distinct !DILexicalBlock(scope: !3521, file: !90, line: 1127, column: 109)
!3535 = !DILocation(line: 1128, column: 17, scope: !3533)
!3536 = !DILocation(line: 1128, column: 17, scope: !3533, atomGroup: 99, atomRank: 2)
!3537 = !DILocation(line: 1128, column: 17, scope: !3533, atomGroup: 99, atomRank: 1)
!3538 = !DILocation(line: 1129, column: 42, scope: !3539)
!3539 = distinct !DILexicalBlock(scope: !3533, file: !90, line: 1128, column: 55)
!3540 = !DILocation(line: 1129, column: 17, scope: !3539)
!3541 = !DILocation(line: 1130, column: 13, scope: !3539)
!3542 = !DILocation(line: 1133, column: 31, scope: !3543)
!3543 = distinct !DILexicalBlock(scope: !3521, file: !90, line: 1133, column: 20)
!3544 = !DILocation(line: 1133, column: 43, scope: !3543)
!3545 = !DILocation(line: 1133, column: 43, scope: !3543, atomGroup: 101, atomRank: 2)
!3546 = !DILocation(line: 1133, column: 57, scope: !3543, atomGroup: 101, atomRank: 1)
!3547 = !DILocation(line: 1133, column: 60, scope: !3543)
!3548 = !DILocation(line: 1133, column: 77, scope: !3543, atomGroup: 102, atomRank: 2)
!3549 = !DILocation(line: 1133, column: 83, scope: !3543, atomGroup: 102, atomRank: 1)
!3550 = !DILocation(line: 1133, column: 86, scope: !3543)
!3551 = !DILocation(line: 1133, column: 94, scope: !3543)
!3552 = !DILocation(line: 1133, column: 108, scope: !3543)
!3553 = !DILocation(line: 1133, column: 123, scope: !3543)
!3554 = !DILocation(line: 1133, column: 104, scope: !3543, atomGroup: 103, atomRank: 2)
!3555 = !DILocation(line: 1133, column: 20, scope: !3543, atomGroup: 103, atomRank: 1)
!3556 = !DILocation(line: 1134, column: 17, scope: !3557)
!3557 = distinct !DILexicalBlock(scope: !3558, file: !90, line: 1134, column: 17)
!3558 = distinct !DILexicalBlock(scope: !3543, file: !90, line: 1133, column: 133)
!3559 = !DILocation(line: 1134, column: 17, scope: !3557, atomGroup: 104, atomRank: 2)
!3560 = !DILocation(line: 1134, column: 17, scope: !3557, atomGroup: 104, atomRank: 1)
!3561 = !DILocation(line: 1135, column: 17, scope: !3562)
!3562 = distinct !DILexicalBlock(scope: !3557, file: !90, line: 1134, column: 39)
!3563 = !DILocation(line: 1136, column: 13, scope: !3562)
!3564 = !DILocation(line: 1139, column: 31, scope: !3565)
!3565 = distinct !DILexicalBlock(scope: !3543, file: !90, line: 1139, column: 20)
!3566 = !DILocation(line: 1139, column: 43, scope: !3565)
!3567 = !DILocation(line: 1139, column: 43, scope: !3565, atomGroup: 106, atomRank: 2)
!3568 = !DILocation(line: 1139, column: 57, scope: !3565, atomGroup: 106, atomRank: 1)
!3569 = !DILocation(line: 1139, column: 60, scope: !3565)
!3570 = !DILocation(line: 1139, column: 77, scope: !3565, atomGroup: 107, atomRank: 2)
!3571 = !DILocation(line: 1139, column: 83, scope: !3565, atomGroup: 107, atomRank: 1)
!3572 = !DILocation(line: 1139, column: 86, scope: !3565)
!3573 = !DILocation(line: 1139, column: 94, scope: !3565)
!3574 = !DILocation(line: 1139, column: 104, scope: !3565, atomGroup: 108, atomRank: 2)
!3575 = !DILocation(line: 1139, column: 20, scope: !3565, atomGroup: 108, atomRank: 1)
!3576 = !DILocation(line: 1140, column: 17, scope: !3577)
!3577 = distinct !DILexicalBlock(scope: !3578, file: !90, line: 1140, column: 17)
!3578 = distinct !DILexicalBlock(scope: !3565, file: !90, line: 1139, column: 116)
!3579 = !DILocation(line: 1140, column: 17, scope: !3577, atomGroup: 109, atomRank: 2)
!3580 = !DILocation(line: 1140, column: 17, scope: !3577, atomGroup: 109, atomRank: 1)
!3581 = !DILocation(line: 1141, column: 17, scope: !3582)
!3582 = distinct !DILexicalBlock(scope: !3577, file: !90, line: 1140, column: 39)
!3583 = !DILocation(line: 1142, column: 13, scope: !3582)
!3584 = !DILocation(line: 1145, column: 31, scope: !3585)
!3585 = distinct !DILexicalBlock(scope: !3565, file: !90, line: 1145, column: 20)
!3586 = !DILocation(line: 1145, column: 43, scope: !3585)
!3587 = !DILocation(line: 1145, column: 43, scope: !3585, atomGroup: 111, atomRank: 2)
!3588 = !DILocation(line: 1145, column: 57, scope: !3585, atomGroup: 111, atomRank: 1)
!3589 = !DILocation(line: 1145, column: 60, scope: !3585)
!3590 = !DILocation(line: 1145, column: 77, scope: !3585, atomGroup: 112, atomRank: 2)
!3591 = !DILocation(line: 1145, column: 83, scope: !3585, atomGroup: 112, atomRank: 1)
!3592 = !DILocation(line: 1145, column: 86, scope: !3585)
!3593 = !DILocation(line: 1145, column: 94, scope: !3585)
!3594 = !DILocation(line: 1145, column: 104, scope: !3585, atomGroup: 113, atomRank: 2)
!3595 = !DILocation(line: 1145, column: 20, scope: !3585, atomGroup: 113, atomRank: 1)
!3596 = !DILocation(line: 0, scope: !2896)
!3597 = !DILocation(line: 1148, column: 21, scope: !3598)
!3598 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1148, column: 13)
!3599 = !DILocation(line: 1148, column: 33, scope: !3598)
!3600 = !DILocation(line: 1148, column: 33, scope: !3598, atomGroup: 115, atomRank: 2)
!3601 = !DILocation(line: 1148, column: 33, scope: !3598, atomGroup: 115, atomRank: 1)
!3602 = !DILocation(line: 1149, column: 13, scope: !3603)
!3603 = distinct !DILexicalBlock(scope: !3598, file: !90, line: 1148, column: 47)
!3604 = !DILocation(line: 1150, column: 9, scope: !3603)
!3605 = !DILocation(line: 1151, column: 13, scope: !3606, atomGroup: 116, atomRank: 1)
!3606 = distinct !DILexicalBlock(scope: !2896, file: !90, line: 1151, column: 13)
!3607 = !DILocation(line: 1152, column: 13, scope: !3608)
!3608 = distinct !DILexicalBlock(scope: !3606, file: !90, line: 1151, column: 19)
!3609 = !DILocation(line: 1152, column: 21, scope: !3608)
!3610 = !DILocation(line: 1152, column: 27, scope: !3608, atomGroup: 117, atomRank: 1)
!3611 = !DILocation(line: 1153, column: 30, scope: !3608)
!3612 = !DILocation(line: 1153, column: 38, scope: !3608)
!3613 = !DILocation(line: 1153, column: 29, scope: !3608)
!3614 = !DILocation(line: 1153, column: 13, scope: !3608)
!3615 = !DILocation(line: 1154, column: 17, scope: !3616)
!3616 = distinct !DILexicalBlock(scope: !3608, file: !90, line: 1154, column: 17)
!3617 = !DILocation(line: 1154, column: 25, scope: !3616)
!3618 = !DILocation(line: 1154, column: 31, scope: !3616)
!3619 = !DILocation(line: 1154, column: 31, scope: !3616, atomGroup: 118, atomRank: 2)
!3620 = !DILocation(line: 1154, column: 31, scope: !3616, atomGroup: 118, atomRank: 1)
!3621 = !DILocation(line: 1155, column: 31, scope: !3622, atomGroup: 119, atomRank: 2)
!3622 = distinct !DILexicalBlock(scope: !3616, file: !90, line: 1154, column: 40)
!3623 = !DILocation(line: 1155, column: 31, scope: !3622, atomGroup: 119, atomRank: 1)
!3624 = !DILocation(line: 1156, column: 13, scope: !3622)
!3625 = !DILocation(line: 1157, column: 13, scope: !3608)
!3626 = !DILocation(line: 1158, column: 23, scope: !3608)
!3627 = !DILocation(line: 1158, column: 31, scope: !3608)
!3628 = !DILocation(line: 1158, column: 40, scope: !3608)
!3629 = !DILocation(line: 1158, column: 65, scope: !3608)
!3630 = !DILocation(line: 1158, column: 79, scope: !3608)
!3631 = !DILocation(line: 1158, column: 13, scope: !3608)
!3632 = !DILocation(line: 1159, column: 9, scope: !3608)
!3633 = !DILocation(line: 1162, column: 17, scope: !3634)
!3634 = distinct !DILexicalBlock(scope: !2888, file: !90, line: 1162, column: 9)
!3635 = !DILocation(line: 1162, column: 29, scope: !3634, atomGroup: 121, atomRank: 2)
!3636 = !DILocation(line: 1162, column: 34, scope: !3634, atomGroup: 121, atomRank: 1)
!3637 = !DILocation(line: 1165, column: 9, scope: !3638)
!3638 = distinct !DILexicalBlock(scope: !2888, file: !90, line: 1165, column: 9)
!3639 = !DILocation(line: 1163, column: 17, scope: !3640)
!3640 = distinct !DILexicalBlock(scope: !3634, file: !90, line: 1162, column: 62)
!3641 = !DILocation(line: 1163, column: 22, scope: !3640, atomGroup: 123, atomRank: 1)
!3642 = !DILocation(line: 1164, column: 5, scope: !3640)
!3643 = !DILocation(line: 1165, column: 17, scope: !3638)
!3644 = !DILocation(line: 1165, column: 22, scope: !3638, atomGroup: 124, atomRank: 2)
!3645 = !DILocation(line: 1165, column: 22, scope: !3638, atomGroup: 124, atomRank: 1)
!3646 = !DILocation(line: 1166, column: 22, scope: !3647, atomGroup: 125, atomRank: 1)
!3647 = distinct !DILexicalBlock(scope: !3638, file: !90, line: 1165, column: 31)
!3648 = !DILocation(line: 1167, column: 9, scope: !3647)
!3649 = !DILocation(line: 1167, column: 17, scope: !3647)
!3650 = !DILocation(line: 1167, column: 23, scope: !3647)
!3651 = !DILocation(line: 1167, column: 23, scope: !3647, atomGroup: 126, atomRank: 2)
!3652 = !DILocation(line: 1167, column: 23, scope: !3647, atomGroup: 126, atomRank: 1)
!3653 = !DILocation(line: 1168, column: 13, scope: !3654)
!3654 = distinct !DILexicalBlock(scope: !3647, file: !90, line: 1168, column: 13)
!3655 = !DILocation(line: 1168, column: 21, scope: !3654)
!3656 = !DILocation(line: 1168, column: 27, scope: !3654, atomGroup: 127, atomRank: 2)
!3657 = !DILocation(line: 1168, column: 27, scope: !3654, atomGroup: 127, atomRank: 1)
!3658 = !DILocation(line: 1169, column: 23, scope: !3659)
!3659 = distinct !DILexicalBlock(scope: !3654, file: !90, line: 1168, column: 33)
!3660 = !DILocation(line: 1169, column: 37, scope: !3659)
!3661 = !DILocation(line: 0, scope: !2638, inlinedAt: !3662)
!3662 = distinct !DILocation(line: 1169, column: 13, scope: !3659)
!3663 = !DILocation(line: 436, column: 9, scope: !2643, inlinedAt: !3662)
!3664 = !DILocation(line: 436, column: 17, scope: !2643, inlinedAt: !3662)
!3665 = !DILocation(line: 436, column: 23, scope: !2643, inlinedAt: !3662, atomGroup: 1, atomRank: 2)
!3666 = !DILocation(line: 0, scope: !2643, inlinedAt: !3662)
!3667 = !DILocation(line: 441, column: 5, scope: !2638, inlinedAt: !3662)
!3668 = !DILocation(line: 441, column: 13, scope: !2638, inlinedAt: !3662)
!3669 = !DILocation(line: 441, column: 23, scope: !2638, inlinedAt: !3662, atomGroup: 2, atomRank: 1)
!3670 = !DILocation(line: 1170, column: 17, scope: !3671)
!3671 = distinct !DILexicalBlock(scope: !3659, file: !90, line: 1170, column: 17)
!3672 = !DILocation(line: 1170, column: 25, scope: !3671)
!3673 = !DILocation(line: 1170, column: 33, scope: !3671, atomGroup: 128, atomRank: 2)
!3674 = !DILocation(line: 1170, column: 33, scope: !3671, atomGroup: 128, atomRank: 1)
!3675 = !DILocation(line: 1171, column: 33, scope: !3676, atomGroup: 129, atomRank: 1)
!3676 = distinct !DILexicalBlock(scope: !3671, file: !90, line: 1170, column: 39)
!3677 = !DILocation(line: 1172, column: 13, scope: !3676)
!3678 = !DILocation(line: 1173, column: 33, scope: !3679, atomGroup: 130, atomRank: 1)
!3679 = distinct !DILexicalBlock(scope: !3671, file: !90, line: 1172, column: 20)
!3680 = !DILocation(line: 1175, column: 34, scope: !3681, atomGroup: 131, atomRank: 2)
!3681 = distinct !DILexicalBlock(scope: !3654, file: !90, line: 1175, column: 20)
!3682 = !DILocation(line: 1175, column: 34, scope: !3681, atomGroup: 131, atomRank: 1)
!3683 = !DILocation(line: 1176, column: 23, scope: !3684)
!3684 = distinct !DILexicalBlock(scope: !3681, file: !90, line: 1175, column: 39)
!3685 = !DILocation(line: 1176, column: 37, scope: !3684)
!3686 = !DILocation(line: 1176, column: 13, scope: !3684)
!3687 = !DILocation(line: 1177, column: 9, scope: !3684)
!3688 = !DILocation(line: 1179, column: 21, scope: !3689, atomGroup: 132, atomRank: 2)
!3689 = distinct !DILexicalBlock(scope: !3638, file: !90, line: 1178, column: 12)
!3690 = !DILocation(line: 1179, column: 21, scope: !3689, atomGroup: 132, atomRank: 1)
!3691 = !DILocation(line: 1181, column: 9, scope: !3692)
!3692 = distinct !DILexicalBlock(scope: !2888, file: !90, line: 1181, column: 9)
!3693 = !DILocation(line: 1181, column: 17, scope: !3692)
!3694 = !DILocation(line: 1181, column: 23, scope: !3692)
!3695 = !DILocation(line: 1181, column: 23, scope: !3692, atomGroup: 133, atomRank: 2)
!3696 = !DILocation(line: 1181, column: 23, scope: !3692, atomGroup: 133, atomRank: 1)
!3697 = !DILocation(line: 1182, column: 21, scope: !3698)
!3698 = distinct !DILexicalBlock(scope: !3699, file: !90, line: 1182, column: 13)
!3699 = distinct !DILexicalBlock(scope: !3692, file: !90, line: 1181, column: 31)
!3700 = !DILocation(line: 1182, column: 27, scope: !3698, atomGroup: 134, atomRank: 2)
!3701 = !DILocation(line: 1182, column: 27, scope: !3698, atomGroup: 134, atomRank: 1)
!3702 = !DILocation(line: 1183, column: 17, scope: !3703)
!3703 = distinct !DILexicalBlock(scope: !3704, file: !90, line: 1183, column: 17)
!3704 = distinct !DILexicalBlock(scope: !3698, file: !90, line: 1182, column: 33)
!3705 = !DILocation(line: 1183, column: 34, scope: !3703, atomGroup: 135, atomRank: 2)
!3706 = !DILocation(line: 1183, column: 34, scope: !3703, atomGroup: 135, atomRank: 1)
!3707 = !DILocation(line: 1185, column: 21, scope: !3708)
!3708 = distinct !DILexicalBlock(scope: !3709, file: !90, line: 1185, column: 21)
!3709 = distinct !DILexicalBlock(scope: !3703, file: !90, line: 1183, column: 40)
!3710 = !DILocation(line: 1185, column: 29, scope: !3708)
!3711 = !DILocation(line: 1185, column: 42, scope: !3708)
!3712 = !DILocation(line: 1185, column: 56, scope: !3708)
!3713 = !DILocation(line: 1185, column: 39, scope: !3708, atomGroup: 136, atomRank: 2)
!3714 = !DILocation(line: 1185, column: 39, scope: !3708, atomGroup: 136, atomRank: 1)
!3715 = !DILocation(line: 1186, column: 21, scope: !3716)
!3716 = distinct !DILexicalBlock(scope: !3708, file: !90, line: 1185, column: 61)
!3717 = !DILocation(line: 1187, column: 25, scope: !3718)
!3718 = distinct !DILexicalBlock(scope: !3716, file: !90, line: 1187, column: 25)
!3719 = !DILocation(line: 1187, column: 33, scope: !3718)
!3720 = !DILocation(line: 1187, column: 39, scope: !3718)
!3721 = !DILocation(line: 1187, column: 39, scope: !3718, atomGroup: 137, atomRank: 2)
!3722 = !DILocation(line: 1187, column: 39, scope: !3718, atomGroup: 137, atomRank: 1)
!3723 = !DILocation(line: 1188, column: 39, scope: !3724, atomGroup: 138, atomRank: 2)
!3724 = distinct !DILexicalBlock(scope: !3718, file: !90, line: 1187, column: 47)
!3725 = !DILocation(line: 1188, column: 39, scope: !3724, atomGroup: 138, atomRank: 1)
!3726 = !DILocation(line: 1189, column: 21, scope: !3724)
!3727 = !DILocation(line: 1194, column: 1, scope: !2888, atomGroup: 139, atomRank: 1)
!3728 = !DISubprogram(name: "IconWin_Close", scope: !29, file: !29, line: 123, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3729 = !DISubprogram(name: "MsgWin_SetBoxParam", scope: !7, file: !7, line: 21, type: !507, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3730 = !DISubprogram(name: "FontIcon_SetPadType", scope: !7, file: !7, line: 28, type: !572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3731 = !DISubprogram(name: "FontIcon_ResetAnim", scope: !7, file: !7, line: 29, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3732 = distinct !DISubprogram(name: "Train_FindLesson", scope: !90, file: !90, line: 872, type: !3733, scopeLine: 872, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3735, keyInstructions: true)
!3733 = !DISubroutineType(types: !3734)
!3734 = !{!1484}
!3735 = !{!3736, !3737, !3738}
!3736 = !DILocalVariable(name: "p", scope: !3732, file: !90, line: 873, type: !37)
!3737 = !DILocalVariable(name: "num", scope: !3732, file: !90, line: 874, type: !19)
!3738 = !DILocalVariable(name: "i", scope: !3732, file: !90, line: 875, type: !19)
!3739 = !DILocation(line: 0, scope: !3732)
!3740 = !DILocation(line: 877, column: 13, scope: !3732)
!3741 = !DILocation(line: 877, column: 13, scope: !3732, atomGroup: 3, atomRank: 2)
!3742 = !DILocation(line: 877, column: 5, scope: !3732, atomGroup: 3, atomRank: 1)
!3743 = !DILocation(line: 879, column: 21, scope: !3744)
!3744 = distinct !DILexicalBlock(scope: !3732, file: !90, line: 877, column: 29)
!3745 = !DILocation(line: 879, column: 25, scope: !3744, atomGroup: 4, atomRank: 2)
!3746 = !DILocation(line: 881, column: 9, scope: !3744, atomGroup: 6, atomRank: 1)
!3747 = !DILocation(line: 884, column: 21, scope: !3744)
!3748 = !DILocation(line: 884, column: 25, scope: !3744)
!3749 = !DILocation(line: 884, column: 33, scope: !3744, atomGroup: 8, atomRank: 2)
!3750 = !DILocation(line: 885, column: 9, scope: !3744, atomGroup: 9, atomRank: 1)
!3751 = !DILocation(line: 888, column: 21, scope: !3744)
!3752 = !DILocation(line: 888, column: 25, scope: !3744)
!3753 = !DILocation(line: 888, column: 38, scope: !3744, atomGroup: 11, atomRank: 2)
!3754 = !DILocation(line: 889, column: 9, scope: !3744, atomGroup: 12, atomRank: 1)
!3755 = !DILocation(line: 891, column: 5, scope: !3732, atomGroup: 208, atomRank: 1)
!3756 = !DILocation(line: 891, column: 27, scope: !3757, atomGroup: 18, atomRank: 2)
!3757 = distinct !DILexicalBlock(scope: !3732, file: !90, line: 891, column: 5)
!3758 = !DILocation(line: 891, column: 19, scope: !3757, atomGroup: 14, atomRank: 1)
!3759 = !DILocation(line: 891, column: 5, scope: !3732, atomGroup: 15, atomRank: 1)
!3760 = distinct !{!3760, !3761, !3762}
!3761 = !DILocation(line: 891, column: 5, scope: !3732)
!3762 = !DILocation(line: 895, column: 5, scope: !3732)
!3763 = !DILocation(line: 892, column: 13, scope: !3764)
!3764 = distinct !DILexicalBlock(scope: !3765, file: !90, line: 892, column: 13)
!3765 = distinct !DILexicalBlock(scope: !3757, file: !90, line: 891, column: 31)
!3766 = !DILocation(line: 892, column: 18, scope: !3764)
!3767 = !DILocation(line: 892, column: 21, scope: !3764, atomGroup: 16, atomRank: 2)
!3768 = !DILocation(line: 892, column: 21, scope: !3764, atomGroup: 16, atomRank: 1)
!3769 = !DILocation(line: 893, column: 20, scope: !3770, atomGroup: 17, atomRank: 2)
!3770 = distinct !DILexicalBlock(scope: !3764, file: !90, line: 892, column: 87)
!3771 = !DILocation(line: 893, column: 13, scope: !3770, atomGroup: 17, atomRank: 1)
!3772 = !DILocation(line: 897, column: 1, scope: !3732, atomGroup: 21, atomRank: 1)
!3773 = distinct !DISubprogram(name: "Train_UpdateImage", scope: !90, file: !90, line: 1197, type: !623, scopeLine: 1197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3774, keyInstructions: true)
!3774 = !{!3775}
!3775 = !DILocalVariable(name: "res", scope: !3773, file: !90, line: 1198, type: !27)
!3776 = distinct !DIAssignID()
!3777 = !DILocation(line: 0, scope: !3773)
!3778 = !DILocation(line: 1198, column: 5, scope: !3773)
!3779 = !DILocation(line: 1200, column: 9, scope: !3780)
!3780 = distinct !DILexicalBlock(scope: !3773, file: !90, line: 1200, column: 9)
!3781 = !DILocation(line: 1200, column: 17, scope: !3780)
!3782 = !DILocation(line: 1200, column: 23, scope: !3780)
!3783 = !DILocation(line: 1200, column: 23, scope: !3780, atomGroup: 1, atomRank: 2)
!3784 = !DILocation(line: 1200, column: 23, scope: !3780, atomGroup: 1, atomRank: 1)
!3785 = !DILocation(line: 1201, column: 17, scope: !3786)
!3786 = distinct !DILexicalBlock(scope: !3780, file: !90, line: 1200, column: 28)
!3787 = !DILocation(line: 1201, column: 28, scope: !3786, atomGroup: 2, atomRank: 1)
!3788 = !DILocation(line: 1202, column: 13, scope: !3789)
!3789 = distinct !DILexicalBlock(scope: !3786, file: !90, line: 1202, column: 13)
!3790 = !DILocation(line: 1202, column: 21, scope: !3789)
!3791 = !DILocation(line: 1202, column: 27, scope: !3789)
!3792 = !DILocation(line: 1202, column: 27, scope: !3789, atomGroup: 3, atomRank: 2)
!3793 = !DILocation(line: 1202, column: 27, scope: !3789, atomGroup: 3, atomRank: 1)
!3794 = !DILocation(line: 1203, column: 27, scope: !3795, atomGroup: 4, atomRank: 2)
!3795 = distinct !DILexicalBlock(scope: !3789, file: !90, line: 1202, column: 32)
!3796 = !DILocation(line: 1203, column: 27, scope: !3795, atomGroup: 4, atomRank: 1)
!3797 = !DILocation(line: 1205, column: 9, scope: !3786)
!3798 = !DILocation(line: 1205, column: 23, scope: !3786)
!3799 = !DILocation(line: 1204, column: 9, scope: !3795)
!3800 = !DILocation(line: 1205, column: 17, scope: !3786)
!3801 = !DILocation(line: 1205, column: 23, scope: !3786, atomGroup: 5, atomRank: 2)
!3802 = !DILocation(line: 1205, column: 23, scope: !3786, atomGroup: 5, atomRank: 1)
!3803 = !DILocation(line: 1206, column: 9, scope: !3786)
!3804 = !DILocation(line: 1207, column: 22, scope: !3786)
!3805 = !DILocation(line: 1207, column: 30, scope: !3786)
!3806 = !DILocation(line: 1207, column: 40, scope: !3786)
!3807 = !DILocation(line: 1207, column: 57, scope: !3786)
!3808 = !DILocation(line: 1207, column: 49, scope: !3786)
!3809 = !DILocation(line: 1207, column: 9, scope: !3786)
!3810 = !DILocation(line: 1209, column: 9, scope: !3811)
!3811 = distinct !DILexicalBlock(scope: !3773, file: !90, line: 1209, column: 9)
!3812 = !DILocation(line: 1209, column: 17, scope: !3811)
!3813 = !DILocation(line: 1208, column: 5, scope: !3786)
!3814 = !DILocation(line: 1209, column: 23, scope: !3811)
!3815 = !DILocation(line: 1209, column: 23, scope: !3811, atomGroup: 6, atomRank: 2)
!3816 = !DILocation(line: 1209, column: 23, scope: !3811, atomGroup: 6, atomRank: 1)
!3817 = !DILocation(line: 1210, column: 13, scope: !3818)
!3818 = distinct !DILexicalBlock(scope: !3819, file: !90, line: 1210, column: 13)
!3819 = distinct !DILexicalBlock(scope: !3811, file: !90, line: 1209, column: 28)
!3820 = !DILocation(line: 1210, column: 13, scope: !3818, atomGroup: 7, atomRank: 2)
!3821 = !DILocation(line: 1210, column: 13, scope: !3818, atomGroup: 7, atomRank: 1)
!3822 = distinct !DIAssignID()
!3823 = !DILocation(line: 1212, column: 17, scope: !3824)
!3824 = distinct !DILexicalBlock(scope: !3825, file: !90, line: 1212, column: 17)
!3825 = distinct !DILexicalBlock(scope: !3818, file: !90, line: 1210, column: 36)
!3826 = !DILocation(line: 1212, column: 25, scope: !3824)
!3827 = !DILocation(line: 1212, column: 31, scope: !3824)
!3828 = !DILocation(line: 1212, column: 31, scope: !3824, atomGroup: 9, atomRank: 2)
!3829 = !DILocation(line: 1212, column: 31, scope: !3824, atomGroup: 9, atomRank: 1)
!3830 = !DILocation(line: 1213, column: 31, scope: !3831, atomGroup: 10, atomRank: 2)
!3831 = distinct !DILexicalBlock(scope: !3824, file: !90, line: 1212, column: 36)
!3832 = !DILocation(line: 1213, column: 31, scope: !3831, atomGroup: 10, atomRank: 1)
!3833 = !DILocation(line: 1215, column: 27, scope: !3825)
!3834 = !DILocation(line: 1214, column: 13, scope: !3831)
!3835 = !DILocation(line: 1215, column: 35, scope: !3825)
!3836 = !DILocation(line: 1215, column: 54, scope: !3825)
!3837 = !DILocation(line: 1215, column: 46, scope: !3825)
!3838 = !DILocation(line: 1215, column: 13, scope: !3825)
!3839 = !DILocation(line: 1216, column: 19, scope: !3825)
!3840 = !DILocation(line: 1216, column: 27, scope: !3825)
!3841 = !DILocation(line: 1216, column: 27, scope: !3825, atomGroup: 11, atomRank: 2)
!3842 = !DILocation(line: 1216, column: 17, scope: !3825, atomGroup: 11, atomRank: 1)
!3843 = distinct !DIAssignID()
!3844 = !DILocation(line: 1217, column: 39, scope: !3825)
!3845 = !DILocation(line: 1217, column: 13, scope: !3825)
!3846 = !DILocation(line: 1218, column: 32, scope: !3825)
!3847 = !DILocation(line: 1218, column: 38, scope: !3825)
!3848 = !DILocation(line: 1218, column: 13, scope: !3825)
!3849 = !DILocation(line: 1218, column: 28, scope: !3825, atomGroup: 12, atomRank: 1)
!3850 = !DILocation(line: 1219, column: 9, scope: !3825)
!3851 = !DILocation(line: 1221, column: 17, scope: !3852)
!3852 = distinct !DILexicalBlock(scope: !3811, file: !90, line: 1220, column: 12)
!3853 = !DILocation(line: 1221, column: 28, scope: !3852)
!3854 = !DILocation(line: 1221, column: 28, scope: !3852, atomGroup: 13, atomRank: 2)
!3855 = !DILocation(line: 1221, column: 28, scope: !3852, atomGroup: 13, atomRank: 1)
!3856 = !DILocation(line: 1222, column: 13, scope: !3857)
!3857 = distinct !DILexicalBlock(scope: !3852, file: !90, line: 1222, column: 13)
!3858 = !DILocation(line: 1222, column: 21, scope: !3857)
!3859 = !DILocation(line: 1222, column: 32, scope: !3857, atomGroup: 14, atomRank: 2)
!3860 = !DILocation(line: 1222, column: 32, scope: !3857, atomGroup: 14, atomRank: 1)
!3861 = !DILocation(line: 1223, column: 32, scope: !3862, atomGroup: 15, atomRank: 1)
!3862 = distinct !DILexicalBlock(scope: !3857, file: !90, line: 1222, column: 49)
!3863 = !DILocation(line: 1224, column: 9, scope: !3862)
!3864 = !DILocation(line: 1226, column: 1, scope: !3773)
!3865 = !DILocation(line: 1226, column: 1, scope: !3773, atomGroup: 16, atomRank: 1)
!3866 = !DISubprogram(name: "File_CancelRequests", scope: !29, file: !29, line: 166, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3867 = !DISubprogram(name: "File_Request", scope: !29, file: !29, line: 167, type: !3868, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3868 = !DISubroutineType(types: !3869)
!3869 = !{!894, !19, !894, !19}
!3870 = !DISubprogram(name: "File_UpdateRequests", scope: !29, file: !29, line: 168, type: !426, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3871 = distinct !DISubprogram(name: "Train_Leave", scope: !90, file: !90, line: 1237, type: !623, scopeLine: 1237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3872, keyInstructions: true)
!3872 = !{!3873, !3874, !3875, !3880, !3881, !3883, !3885, !3886, !3887, !3888, !3889, !3891, !3896, !3897, !3898, !3899, !3900}
!3873 = !DILocalVariable(name: "flags", scope: !3871, file: !90, line: 1238, type: !12)
!3874 = !DILocalVariable(name: "i", scope: !3871, file: !90, line: 1239, type: !19)
!3875 = !DILocalVariable(name: "tbl", scope: !3876, file: !90, line: 1246, type: !3878)
!3876 = distinct !DILexicalBlock(scope: !3877, file: !90, line: 1245, column: 20)
!3877 = distinct !DILexicalBlock(scope: !3871, file: !90, line: 1245, column: 9)
!3878 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 768, elements: !3879)
!3879 = !{!255, !22}
!3880 = !DILocalVariable(name: "rec", scope: !3876, file: !90, line: 1250, type: !37)
!3881 = !DILocalVariable(name: "items", scope: !3876, file: !90, line: 1251, type: !3882)
!3882 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 128, elements: !254)
!3883 = !DILocalVariable(name: "stats", scope: !3876, file: !90, line: 1252, type: !3884)
!3884 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 256, elements: !254)
!3885 = !DILocalVariable(name: "ability", scope: !3876, file: !90, line: 1253, type: !33)
!3886 = !DILocalVariable(name: "bgm", scope: !3876, file: !90, line: 1254, type: !19)
!3887 = !DILocalVariable(name: "stage", scope: !3876, file: !90, line: 1255, type: !19)
!3888 = !DILocalVariable(name: "cpuLevel", scope: !3876, file: !90, line: 1256, type: !19)
!3889 = !DILocalVariable(name: "chara", scope: !3890, file: !90, line: 1279, type: !26)
!3890 = distinct !DILexicalBlock(scope: !3876, file: !90, line: 1278, column: 9)
!3891 = !DILocalVariable(name: "__r2l9", scope: !3892, file: !90, line: 1282, type: !3895)
!3892 = distinct !DILexicalBlock(scope: !3893, file: !90, line: 1282, column: 18)
!3893 = distinct !DILexicalBlock(scope: !3894, file: !90, line: 1281, column: 37)
!3894 = distinct !DILexicalBlock(scope: !3890, file: !90, line: 1281, column: 13)
!3895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!3896 = !DILocalVariable(name: "__r2l10", scope: !3892, file: !90, line: 1282, type: !338)
!3897 = !DILocalVariable(name: "__r2l11", scope: !3892, file: !90, line: 1282, type: !19)
!3898 = !DILocalVariable(name: "__r2l12", scope: !3892, file: !90, line: 1282, type: !12)
!3899 = !DILocalVariable(name: "__r2l13", scope: !3892, file: !90, line: 1282, type: !19)
!3900 = !DILocalVariable(name: "index", scope: !3901, file: !90, line: 1289, type: !19)
!3901 = distinct !DILexicalBlock(scope: !3902, file: !90, line: 1288, column: 30)
!3902 = distinct !DILexicalBlock(scope: !3871, file: !90, line: 1288, column: 9)
!3903 = distinct !DIAssignID()
!3904 = !DILocation(line: 0, scope: !3876)
!3905 = distinct !DIAssignID()
!3906 = distinct !DIAssignID()
!3907 = !DILocation(line: 1241, column: 9, scope: !3908)
!3908 = distinct !DILexicalBlock(scope: !3871, file: !90, line: 1241, column: 9)
!3909 = !DILocation(line: 1241, column: 17, scope: !3908)
!3910 = !DILocation(line: 1241, column: 24, scope: !3908, atomGroup: 1, atomRank: 2)
!3911 = !DILocation(line: 1241, column: 24, scope: !3908, atomGroup: 1, atomRank: 1)
!3912 = !DILocation(line: 0, scope: !3732, inlinedAt: !3913)
!3913 = distinct !DILocation(line: 1244, column: 13, scope: !3871)
!3914 = !DILocation(line: 877, column: 13, scope: !3732, inlinedAt: !3913)
!3915 = !DILocation(line: 877, column: 13, scope: !3732, inlinedAt: !3913, atomGroup: 3, atomRank: 2)
!3916 = !DILocation(line: 0, scope: !3744, inlinedAt: !3913)
!3917 = !DILocation(line: 877, column: 5, scope: !3732, inlinedAt: !3913, atomGroup: 3, atomRank: 1)
!3918 = !DILocation(line: 884, column: 33, scope: !3744, inlinedAt: !3913, atomGroup: 8, atomRank: 2)
!3919 = !DILocation(line: 885, column: 9, scope: !3744, inlinedAt: !3913, atomGroup: 9, atomRank: 1)
!3920 = !DILocation(line: 888, column: 38, scope: !3744, inlinedAt: !3913, atomGroup: 11, atomRank: 2)
!3921 = !DILocation(line: 889, column: 9, scope: !3744, inlinedAt: !3913, atomGroup: 12, atomRank: 1)
!3922 = !DILocation(line: 892, column: 18, scope: !3764, inlinedAt: !3913)
!3923 = !DILocation(line: 892, column: 13, scope: !3764, inlinedAt: !3913)
!3924 = !DILocation(line: 892, column: 21, scope: !3764, inlinedAt: !3913, atomGroup: 213, atomRank: 2)
!3925 = !DILocation(line: 892, column: 21, scope: !3764, inlinedAt: !3913, atomGroup: 213, atomRank: 1)
!3926 = !DILocation(line: 891, column: 27, scope: !3757, inlinedAt: !3913, atomGroup: 18, atomRank: 2)
!3927 = !DILocation(line: 891, column: 19, scope: !3757, inlinedAt: !3913, atomGroup: 14, atomRank: 1)
!3928 = !DILocation(line: 891, column: 5, scope: !3732, inlinedAt: !3913, atomGroup: 15, atomRank: 1)
!3929 = !DILocation(line: 892, column: 21, scope: !3764, inlinedAt: !3913, atomGroup: 16, atomRank: 2)
!3930 = !DILocation(line: 892, column: 21, scope: !3764, inlinedAt: !3913, atomGroup: 16, atomRank: 1)
!3931 = !DILocation(line: 893, column: 20, scope: !3770, inlinedAt: !3913, atomGroup: 17, atomRank: 2)
!3932 = !DILocation(line: 1244, column: 33, scope: !3871)
!3933 = !DILocation(line: 1244, column: 33, scope: !3871, atomGroup: 3, atomRank: 2)
!3934 = !DILocation(line: 0, scope: !3871)
!3935 = !DILocation(line: 1245, column: 15, scope: !3877)
!3936 = !DILocation(line: 1245, column: 15, scope: !3877, atomGroup: 4, atomRank: 2)
!3937 = !DILocation(line: 1245, column: 15, scope: !3877, atomGroup: 4, atomRank: 1)
!3938 = distinct !DIAssignID()
!3939 = !DILocation(line: 0, scope: !3732, inlinedAt: !3940)
!3940 = distinct !DILocation(line: 1250, column: 44, scope: !3876)
!3941 = !DILocation(line: 877, column: 5, scope: !3732, inlinedAt: !3940, atomGroup: 3, atomRank: 1)
!3942 = !DILocation(line: 884, column: 33, scope: !3744, inlinedAt: !3940, atomGroup: 8, atomRank: 2)
!3943 = !DILocation(line: 885, column: 9, scope: !3744, inlinedAt: !3940, atomGroup: 9, atomRank: 1)
!3944 = !DILocation(line: 888, column: 38, scope: !3744, inlinedAt: !3940, atomGroup: 11, atomRank: 2)
!3945 = !DILocation(line: 889, column: 9, scope: !3744, inlinedAt: !3940, atomGroup: 12, atomRank: 1)
!3946 = !DILocation(line: 891, column: 5, scope: !3732, inlinedAt: !3940, atomGroup: 208, atomRank: 1)
!3947 = !DILocation(line: 891, column: 27, scope: !3757, inlinedAt: !3940, atomGroup: 18, atomRank: 2)
!3948 = !DILocation(line: 891, column: 19, scope: !3757, inlinedAt: !3940, atomGroup: 14, atomRank: 1)
!3949 = !DILocation(line: 891, column: 5, scope: !3732, inlinedAt: !3940, atomGroup: 15, atomRank: 1)
!3950 = distinct !{!3950, !3951, !3952}
!3951 = !DILocation(line: 891, column: 5, scope: !3732, inlinedAt: !3940)
!3952 = !DILocation(line: 895, column: 5, scope: !3732, inlinedAt: !3940)
!3953 = !DILocation(line: 892, column: 13, scope: !3764, inlinedAt: !3940)
!3954 = !DILocation(line: 892, column: 18, scope: !3764, inlinedAt: !3940)
!3955 = !DILocation(line: 892, column: 21, scope: !3764, inlinedAt: !3940, atomGroup: 16, atomRank: 2)
!3956 = !DILocation(line: 892, column: 21, scope: !3764, inlinedAt: !3940, atomGroup: 16, atomRank: 1)
!3957 = !DILocation(line: 1251, column: 9, scope: !3876)
!3958 = !DILocation(line: 1252, column: 9, scope: !3876)
!3959 = !DILocation(line: 1253, column: 9, scope: !3876)
!3960 = !DILocation(line: 1254, column: 24, scope: !3876)
!3961 = !DILocation(line: 1254, column: 24, scope: !3876, atomGroup: 7, atomRank: 3)
!3962 = !DILocation(line: 1254, column: 19, scope: !3876, atomGroup: 7, atomRank: 2)
!3963 = !DILocation(line: 1255, column: 26, scope: !3876)
!3964 = !DILocation(line: 1255, column: 26, scope: !3876, atomGroup: 8, atomRank: 3)
!3965 = !DILocation(line: 1255, column: 21, scope: !3876, atomGroup: 8, atomRank: 2)
!3966 = !DILocation(line: 1259, column: 9, scope: !3876)
!3967 = !DILocation(line: 1260, column: 9, scope: !3876)
!3968 = !DILocation(line: 1266, column: 27, scope: !3969, atomGroup: 13, atomRank: 1)
!3969 = distinct !DILexicalBlock(scope: !3970, file: !90, line: 1266, column: 17)
!3970 = distinct !DILexicalBlock(scope: !3971, file: !90, line: 1262, column: 22)
!3971 = distinct !DILexicalBlock(scope: !3876, file: !90, line: 1262, column: 9)
!3972 = !DILocation(line: 1267, column: 28, scope: !3973)
!3973 = distinct !DILexicalBlock(scope: !3969, file: !90, line: 1266, column: 39)
!3974 = !DILocation(line: 1266, column: 17, scope: !3969)
!3975 = !DILocation(line: 1267, column: 28, scope: !3973, atomGroup: 14, atomRank: 2)
!3976 = !DILocation(line: 1268, column: 28, scope: !3973)
!3977 = !DILocation(line: 1268, column: 28, scope: !3973, atomGroup: 15, atomRank: 3)
!3978 = !DILocation(line: 1268, column: 28, scope: !3973, atomGroup: 15, atomRank: 2)
!3979 = !DILocation(line: 1268, column: 17, scope: !3973)
!3980 = !DILocation(line: 1268, column: 26, scope: !3973, atomGroup: 15, atomRank: 1)
!3981 = distinct !DIAssignID()
!3982 = !DILocation(line: 1273, column: 13, scope: !3983)
!3983 = distinct !DILexicalBlock(scope: !3984, file: !90, line: 1272, column: 31)
!3984 = distinct !DILexicalBlock(scope: !3876, file: !90, line: 1272, column: 13)
!3985 = !DILocation(line: 1274, column: 9, scope: !3983)
!3986 = !DILocation(line: 1275, column: 9, scope: !3876)
!3987 = !DILocation(line: 1276, column: 9, scope: !3876)
!3988 = !DILocation(line: 1277, column: 9, scope: !3876)
!3989 = !DILocation(line: 1279, column: 46, scope: !3890)
!3990 = !DILocation(line: 0, scope: !3890)
!3991 = !DILocation(line: 0, scope: !3892)
!3992 = !DILocation(line: 1282, column: 152, scope: !3892, atomGroup: 28, atomRank: 2)
!3993 = !DILocation(line: 1282, column: 146, scope: !3892, atomGroup: 27, atomRank: 2)
!3994 = !DILocation(line: 1282, column: 218, scope: !3892)
!3995 = !DILocation(line: 1282, column: 184, scope: !3892)
!3996 = !DILocation(line: 1282, column: 146, scope: !3892, atomGroup: 239, atomRank: 2)
!3997 = !DILocation(line: 1285, column: 9, scope: !3876)
!3998 = !DILocation(line: 1286, column: 47, scope: !3876)
!3999 = !DILocation(line: 1286, column: 59, scope: !3876)
!4000 = !DILocation(line: 1286, column: 65, scope: !3876)
!4001 = !DILocation(line: 1286, column: 65, scope: !3876, atomGroup: 32, atomRank: 2)
!4002 = !DILocation(line: 1286, column: 65, scope: !3876, atomGroup: 32, atomRank: 1)
!4003 = !DILocation(line: 1287, column: 5, scope: !3877)
!4004 = !DILocation(line: 1287, column: 5, scope: !3876)
!4005 = !DILocation(line: 1288, column: 23, scope: !3902)
!4006 = !DILocation(line: 1288, column: 10, scope: !3902, atomGroup: 33, atomRank: 2)
!4007 = !DILocation(line: 1288, column: 9, scope: !3902, atomGroup: 33, atomRank: 1)
!4008 = !DILocalVariable(name: "p", scope: !4009, file: !90, line: 901, type: !37)
!4009 = distinct !DISubprogram(name: "Train_FindLessonIndex", scope: !90, file: !90, line: 900, type: !426, scopeLine: 900, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4010, keyInstructions: true)
!4010 = !{!4008, !4011, !4012}
!4011 = !DILocalVariable(name: "num", scope: !4009, file: !90, line: 902, type: !19)
!4012 = !DILocalVariable(name: "i", scope: !4009, file: !90, line: 903, type: !19)
!4013 = !DILocation(line: 0, scope: !4009, inlinedAt: !4014)
!4014 = distinct !DILocation(line: 1289, column: 21, scope: !3901)
!4015 = !DILocation(line: 905, column: 13, scope: !4009, inlinedAt: !4014)
!4016 = !DILocation(line: 905, column: 13, scope: !4009, inlinedAt: !4014, atomGroup: 3, atomRank: 2)
!4017 = !DILocation(line: 905, column: 5, scope: !4009, inlinedAt: !4014, atomGroup: 3, atomRank: 1)
!4018 = !DILocation(line: 907, column: 21, scope: !4019, inlinedAt: !4014)
!4019 = distinct !DILexicalBlock(scope: !4009, file: !90, line: 905, column: 29)
!4020 = !DILocation(line: 907, column: 25, scope: !4019, inlinedAt: !4014, atomGroup: 4, atomRank: 2)
!4021 = !DILocation(line: 909, column: 9, scope: !4019, inlinedAt: !4014, atomGroup: 6, atomRank: 1)
!4022 = !DILocation(line: 912, column: 21, scope: !4019, inlinedAt: !4014)
!4023 = !DILocation(line: 912, column: 25, scope: !4019, inlinedAt: !4014)
!4024 = !DILocation(line: 912, column: 33, scope: !4019, inlinedAt: !4014, atomGroup: 8, atomRank: 2)
!4025 = !DILocation(line: 913, column: 9, scope: !4019, inlinedAt: !4014, atomGroup: 9, atomRank: 1)
!4026 = !DILocation(line: 916, column: 21, scope: !4019, inlinedAt: !4014)
!4027 = !DILocation(line: 916, column: 25, scope: !4019, inlinedAt: !4014)
!4028 = !DILocation(line: 916, column: 38, scope: !4019, inlinedAt: !4014, atomGroup: 11, atomRank: 2)
!4029 = !DILocation(line: 917, column: 9, scope: !4019, inlinedAt: !4014, atomGroup: 12, atomRank: 1)
!4030 = !DILocation(line: 919, column: 5, scope: !4009, inlinedAt: !4014, atomGroup: 211, atomRank: 1)
!4031 = !DILocation(line: 920, column: 13, scope: !4032, inlinedAt: !4014)
!4032 = distinct !DILexicalBlock(scope: !4033, file: !90, line: 920, column: 13)
!4033 = distinct !DILexicalBlock(scope: !4034, file: !90, line: 919, column: 31)
!4034 = distinct !DILexicalBlock(scope: !4009, file: !90, line: 919, column: 5)
!4035 = !DILocation(line: 920, column: 18, scope: !4032, inlinedAt: !4014)
!4036 = !DILocation(line: 920, column: 21, scope: !4032, inlinedAt: !4014, atomGroup: 16, atomRank: 2)
!4037 = !DILocation(line: 920, column: 21, scope: !4032, inlinedAt: !4014, atomGroup: 16, atomRank: 1)
!4038 = !DILocation(line: 919, column: 27, scope: !4034, inlinedAt: !4014, atomGroup: 18, atomRank: 2)
!4039 = !DILocation(line: 919, column: 19, scope: !4034, inlinedAt: !4014, atomGroup: 14, atomRank: 1)
!4040 = !DILocation(line: 919, column: 5, scope: !4009, inlinedAt: !4014, atomGroup: 15, atomRank: 1)
!4041 = distinct !{!4041, !4042, !4043}
!4042 = !DILocation(line: 919, column: 5, scope: !4009, inlinedAt: !4014)
!4043 = !DILocation(line: 923, column: 5, scope: !4009, inlinedAt: !4014)
!4044 = !DILocation(line: 919, scope: !4009, inlinedAt: !4014, atomGroup: 13, atomRank: 1)
!4045 = !DILocation(line: 0, scope: !3901)
!4046 = !DILocation(line: 1291, column: 9, scope: !3901, atomGroup: 35, atomRank: 1)
!4047 = !DILocation(line: 1296, column: 80, scope: !4048, atomGroup: 38, atomRank: 2)
!4048 = distinct !DILexicalBlock(scope: !3901, file: !90, line: 1291, column: 33)
!4049 = !DILocation(line: 1297, column: 13, scope: !4048, atomGroup: 39, atomRank: 1)
!4050 = !DILocation(line: 1299, column: 85, scope: !4048, atomGroup: 40, atomRank: 2)
!4051 = !DILocation(line: 1300, column: 13, scope: !4048, atomGroup: 41, atomRank: 1)
!4052 = !DILocation(line: 0, scope: !4048)
!4053 = !DILocation(line: 1302, column: 47, scope: !3901)
!4054 = !DILocation(line: 1302, column: 59, scope: !3901)
!4055 = !DILocation(line: 1302, column: 66, scope: !3901, atomGroup: 42, atomRank: 1)
!4056 = !DILocation(line: 1303, column: 47, scope: !3901)
!4057 = !DILocation(line: 1303, column: 59, scope: !3901)
!4058 = !DILocation(line: 1303, column: 65, scope: !3901)
!4059 = !DILocation(line: 1303, column: 65, scope: !3901, atomGroup: 43, atomRank: 2)
!4060 = !DILocation(line: 1303, column: 65, scope: !3901, atomGroup: 43, atomRank: 1)
!4061 = !DILocation(line: 1304, column: 5, scope: !3901)
!4062 = !DILocation(line: 1305, column: 1, scope: !3871, atomGroup: 44, atomRank: 1)
!4063 = !DISubprogram(name: "Battle_ClearWork", scope: !7, file: !7, line: 30, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4064 = !DISubprogram(name: "ItemSet_GetStats", scope: !7, file: !7, line: 44, type: !4065, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4065 = !DISubroutineType(types: !4066)
!4066 = !{null, !3895, !485, !485, !19}
!4067 = !DISubprogram(name: "BattleSetup_SetRule", scope: !7, file: !7, line: 45, type: !4068, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4068 = !DISubroutineType(types: !4069)
!4069 = !{null, !19, !19, !19, !19, !19, !19, !19}
!4070 = !DISubprogram(name: "BattleSetup_SetSide", scope: !7, file: !7, line: 46, type: !4071, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4071 = !DISubroutineType(types: !4072)
!4072 = !{null, !19, !19, !19, !19, !19, !19, !19, !894}
!4073 = !DISubprogram(name: "BattleSetup_SetMember", scope: !7, file: !7, line: 48, type: !4074, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4074 = !DISubroutineType(types: !4075)
!4075 = !{null, !19, !19, !19, !19, !19, !19, !337, !3895}
!4076 = !DISubprogram(name: "BattleSetup_Finish", scope: !7, file: !7, line: 50, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4077 = distinct !DISubprogram(name: "Train_Run", scope: !90, file: !90, line: 1308, type: !397, scopeLine: 1308, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4078, keyInstructions: true)
!4078 = !{!4079, !4080}
!4079 = !DILocalVariable(name: "section", arg: 1, scope: !4077, file: !90, line: 1308, type: !19)
!4080 = !DILocalVariable(name: "result", scope: !4077, file: !90, line: 1309, type: !19)
!4081 = !DILocation(line: 0, scope: !4077)
!4082 = !DILocation(line: 1311, column: 5, scope: !4077)
!4083 = !DILocation(line: 1312, column: 5, scope: !4077)
!4084 = !DILocation(line: 1314, column: 9, scope: !4085)
!4085 = distinct !DILexicalBlock(scope: !4077, file: !90, line: 1313, column: 15)
!4086 = !DILocation(line: 1315, column: 9, scope: !4085)
!4087 = !DILocation(line: 1316, column: 9, scope: !4085)
!4088 = !DILocation(line: 1317, column: 9, scope: !4085)
!4089 = !DILocation(line: 1318, column: 9, scope: !4085)
!4090 = !DILocation(line: 1319, column: 9, scope: !4085)
!4091 = !DILocation(line: 1320, column: 9, scope: !4085)
!4092 = !DILocation(line: 1321, column: 9, scope: !4085)
!4093 = !DILocation(line: 1322, column: 9, scope: !4085)
!4094 = !DILocation(line: 1323, column: 9, scope: !4085)
!4095 = !DILocation(line: 1324, column: 13, scope: !4096)
!4096 = distinct !DILexicalBlock(scope: !4085, file: !90, line: 1324, column: 13)
!4097 = !DILocation(line: 1324, column: 13, scope: !4096, atomGroup: 243, atomRank: 2)
!4098 = !DILocation(line: 1324, column: 13, scope: !4096, atomGroup: 243, atomRank: 1)
!4099 = !DILocation(line: 1327, column: 9, scope: !4085)
!4100 = !DILocation(line: 1328, column: 9, scope: !4085)
!4101 = !DILocation(line: 1324, column: 13, scope: !4096, atomGroup: 1, atomRank: 2)
!4102 = !DILocation(line: 1324, column: 13, scope: !4096, atomGroup: 1, atomRank: 1)
!4103 = distinct !{!4103, !4104, !4105}
!4104 = !DILocation(line: 1313, column: 5, scope: !4077)
!4105 = !DILocation(line: 1329, column: 5, scope: !4077)
!4106 = !DILocation(line: 1330, column: 14, scope: !4077)
!4107 = !DILocation(line: 1330, column: 22, scope: !4077)
!4108 = !DILocation(line: 1330, column: 22, scope: !4077, atomGroup: 3, atomRank: 2)
!4109 = !DILocation(line: 1331, column: 5, scope: !4077)
!4110 = !DILocation(line: 1332, column: 5, scope: !4077)
!4111 = !DILocation(line: 1333, column: 5, scope: !4077)
!4112 = !DILocation(line: 1334, column: 5, scope: !4077, atomGroup: 5, atomRank: 1)
!4113 = !DISubprogram(name: "ColorFade_StartIn", scope: !29, file: !29, line: 139, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4114 = !DISubprogram(name: "Gfx_BeginFrame", scope: !29, file: !29, line: 133, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4115 = !DISubprogram(name: "Pad_Update", scope: !4116, file: !4116, line: 145, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4116 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!4117 = !DISubprogram(name: "ColorFade_Update", scope: !29, file: !29, line: 141, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4118 = !DISubprogram(name: "Snd_Update", scope: !29, file: !29, line: 131, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4119 = !DISubprogram(name: "ColorFade_Draw", scope: !29, file: !29, line: 142, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4120 = !DISubprogram(name: "Gfx_EndFrame", scope: !29, file: !29, line: 134, type: !572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4121 = !DISubprogram(name: "Dma_Flush", scope: !29, file: !29, line: 135, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4122 = !DISubprogram(name: "File_Stub264D90", scope: !29, file: !29, line: 137, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4123 = !DISubprogram(name: "Dma_ResetBuffers", scope: !29, file: !29, line: 136, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4124 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !29, file: !29, line: 106, type: !4125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4125 = !DISubroutineType(types: !4126)
!4126 = !{null, !670, !671, !517}
!4127 = !DISubprogram(name: "Flash_ClipSetUv", scope: !29, file: !29, line: 108, type: !4128, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4128 = !DISubroutineType(types: !4129)
!4129 = !{null, !670, !671, !728}

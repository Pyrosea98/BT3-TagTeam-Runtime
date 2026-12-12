; ModuleID = '/src/src/menu/menu_y_b.c'
source_filename = "/src/src/menu/menu_y_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.ZSaveRec = type { [8 x i16], i32, i16, i16, i32 }
%struct.MTextBox = type { [140 x i8] }
%struct.ZChrEntry = type { [8 x i8], i16, [50 x i8] }
%struct.ZItemEntry = type { i8, [2 x i8], i8, [36 x i8] }
%struct.DcList = type { i32, i32, i32, i32, i32, %struct.DcView, [60 x i8], i32, i32, i32, i32, i32, i32, float, i32, i32, i32, i32, i32, %struct.DcChars, %struct.DcStatus, i32, i32, i32, i32, float }
%struct.DcView = type { [2 x %struct.MFlash], i32, [38 x i32], [17 x i32], i32, i32, [4 x %struct.MTextBox], [4 x %struct.MTextBox], %struct.MTextBox, %struct.MTextBox, %struct.MTextBox, %struct.MTextBox, [8 x %struct.MTextBox] }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }
%struct.DcChars = type { i32, i32, i32, [14 x %struct.ZSaveRec] }
%struct.DcStatus = type { [5 x i32], i32, i32, %struct.ZSaveRec }

@gSaveData = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [18 x i8] c"mc_guide_blma_eye\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [20 x i8] c"mc_guide_blma_mouth\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [13 x i8] c"mc_compane_3\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_menu_plate2_%d\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [15 x i8] c"mc_yajirusi_up\00", align 1, !dbg !19
@.str.5 = private unnamed_addr constant [20 x i8] c"mc_yajirusi_icon_up\00", align 1, !dbg !24
@.str.6 = private unnamed_addr constant [17 x i8] c"mc_yajirusi_down\00", align 1, !dbg !26
@.str.7 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_down\00", align 1, !dbg !31
@.str.8 = private unnamed_addr constant [20 x i8] c"mc_scroll_bar_point\00", align 1, !dbg !36
@.str.9 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !38
@.str.10 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !43
@.str.11 = private unnamed_addr constant [17 x i8] c"mc_menu_text1_on\00", align 1, !dbg !45
@.str.12 = private unnamed_addr constant [17 x i8] c"mc_menu_text2_on\00", align 1, !dbg !47
@gCommonRes = external local_unnamed_addr global i32, align 4
@.str.13 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !49
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.14 = private unnamed_addr constant [19 x i8] c"fl_chara_list_down\00", align 1, !dbg !54
@.str.15 = private unnamed_addr constant [17 x i8] c"fl_chara_list_up\00", align 1, !dbg !59
@.str.16 = private unnamed_addr constant [20 x i8] c"fl_chara_details_in\00", align 1, !dbg !61
@.str.17 = private unnamed_addr constant [21 x i8] c"fl_chara_list_cancel\00", align 1, !dbg !63
@.str.18 = private unnamed_addr constant [14 x i8] c"menu_plate_%d\00", align 1, !dbg !68
@.str.19 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !73
@.str.20 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !78
@.str.21 = private unnamed_addr constant [28 x i8] c"mc_status_ability_base%d_%d\00", align 1, !dbg !80
@.str.22 = private unnamed_addr constant [26 x i8] c"mc_status_ability_plus_%d\00", align 1, !dbg !85
@.str.23 = private unnamed_addr constant [19 x i8] c"mc_text_ability_%d\00", align 1, !dbg !90
@.str.24 = private unnamed_addr constant [27 x i8] c"mc_status_ability_minus_%d\00", align 1, !dbg !92
@.str.25 = private unnamed_addr constant [20 x i8] c"mc_status_attribute\00", align 1, !dbg !97
@.str.26 = private unnamed_addr constant [16 x i8] c"mc_name_plate_l\00", align 1, !dbg !99
@.str.27 = private unnamed_addr constant [14 x i8] c"ch_name_plate\00", align 1, !dbg !101
@.str.28 = private unnamed_addr constant [16 x i8] c"mc_form_plate_l\00", align 1, !dbg !103
@.str.29 = private unnamed_addr constant [14 x i8] c"ch_form_plate\00", align 1, !dbg !105
@.str.30 = private unnamed_addr constant [15 x i8] c"mc_name_text_l\00", align 1, !dbg !107
@.str.31 = private unnamed_addr constant [15 x i8] c"mc_form_text_l\00", align 1, !dbg !109
@.str.32 = private unnamed_addr constant [17 x i8] c"mc_list_plate_%d\00", align 1, !dbg !111
@.str.33 = private unnamed_addr constant [10 x i8] c"fl_evo_in\00", align 1, !dbg !113
@.str.34 = private unnamed_addr constant [21 x i8] c"fl_chara_details_out\00", align 1, !dbg !118
@.str.35 = private unnamed_addr constant [14 x i8] c"mc_dammy_text\00", align 1, !dbg !120
@.str.36 = private unnamed_addr constant [15 x i8] c"mc_icon_custom\00", align 1, !dbg !122
@.str.37 = private unnamed_addr constant [18 x i8] c"mc_icon_item_cost\00", align 1, !dbg !124
@.str.38 = private unnamed_addr constant [20 x i8] c"mc_icon_item_potara\00", align 1, !dbg !126
@.str.39 = private unnamed_addr constant [18 x i8] c"mc_list_plate_off\00", align 1, !dbg !128
@.str.40 = private unnamed_addr constant [17 x i8] c"mc_list_plate_on\00", align 1, !dbg !130
@.str.41 = private unnamed_addr constant [25 x i8] c"mc_ability_limit_big_num\00", align 1, !dbg !132
@.str.42 = private unnamed_addr constant [23 x i8] c"mc_ability_limit_s_num\00", align 1, !dbg !137
@.str.43 = private unnamed_addr constant [14 x i8] c"fl_evo_cansel\00", align 1, !dbg !142
@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc8 = external local_unnamed_addr global i32, align 4
@.str.66 = private unnamed_addr constant [17 x i8] c"fl_chara_list_in\00", align 1, !dbg !144
@.str.67 = private unnamed_addr constant [18 x i8] c"mc_single_chara_r\00", align 1, !dbg !146

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_InitBlink(ptr noundef writeonly captures(none) initializes((312, 316)) %0) local_unnamed_addr #0 !dbg !337 {
    #dbg_value(ptr %0, !383, !DIExpression(), !384)
  %2 = tail call i32 @Rand_Range(i32 noundef 32) #9, !dbg !385
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !386
  store i32 %2, ptr %3, align 4, !dbg !387
  ret void, !dbg !388
}

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DcChars_Load(ptr noundef writeonly captures(none) initializes((8, 404)) %0) local_unnamed_addr #2 !dbg !392 {
    #dbg_value(ptr %0, !404, !DIExpression(), !409)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !410
  store i32 -1, ptr %2, align 4, !dbg !411
    #dbg_value(i32 0, !405, !DIExpression(), !409)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12
    #dbg_value(i32 0, !405, !DIExpression(), !409)
    #dbg_value(i64 0, !405, !DIExpression(), !409)
    #dbg_value(i64 0, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !413
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11584, !dbg !414
  %p32fix.1 = addrspacecast ptr addrspace(271) %5 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %3, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.1, i64 28, i1 false), !dbg !415
    #dbg_value(i64 1, !405, !DIExpression(), !409)
    #dbg_value(i64 28, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !416
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11612, !dbg !414
  %p32fix.2 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %6, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.2, i64 28, i1 false), !dbg !417
    #dbg_value(i64 2, !405, !DIExpression(), !409)
    #dbg_value(i64 56, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !416
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11640, !dbg !414
  %p32fix.3 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %8, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.3, i64 28, i1 false), !dbg !418
    #dbg_value(i64 3, !405, !DIExpression(), !409)
    #dbg_value(i64 84, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !416
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11668, !dbg !414
  %p32fix.4 = addrspacecast ptr addrspace(271) %11 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %10, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.4, i64 28, i1 false), !dbg !419
    #dbg_value(i64 4, !405, !DIExpression(), !409)
    #dbg_value(i64 112, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !416
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11696, !dbg !414
  %p32fix.5 = addrspacecast ptr addrspace(271) %13 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %12, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.5, i64 28, i1 false), !dbg !420
    #dbg_value(i64 5, !405, !DIExpression(), !409)
    #dbg_value(i64 140, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !416
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11724, !dbg !414
  %p32fix.6 = addrspacecast ptr addrspace(271) %15 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %14, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.6, i64 28, i1 false), !dbg !421
    #dbg_value(i64 6, !405, !DIExpression(), !409)
    #dbg_value(i64 168, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !416
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11752, !dbg !414
  %p32fix.7 = addrspacecast ptr addrspace(271) %17 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %16, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.7, i64 28, i1 false), !dbg !422
    #dbg_value(i64 7, !405, !DIExpression(), !409)
    #dbg_value(i64 196, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !416
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11780, !dbg !414
  %p32fix.8 = addrspacecast ptr addrspace(271) %19 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %18, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.8, i64 28, i1 false), !dbg !423
    #dbg_value(i64 8, !405, !DIExpression(), !409)
    #dbg_value(i64 224, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !416
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11808, !dbg !414
  %p32fix.9 = addrspacecast ptr addrspace(271) %21 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %20, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.9, i64 28, i1 false), !dbg !424
    #dbg_value(i64 9, !405, !DIExpression(), !409)
    #dbg_value(i64 252, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !416
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11836, !dbg !414
  %p32fix.10 = addrspacecast ptr addrspace(271) %23 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %22, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.10, i64 28, i1 false), !dbg !425
    #dbg_value(i64 10, !405, !DIExpression(), !409)
    #dbg_value(i64 280, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !416
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11864, !dbg !414
  %p32fix.11 = addrspacecast ptr addrspace(271) %25 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %24, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.11, i64 28, i1 false), !dbg !426
    #dbg_value(i64 11, !405, !DIExpression(), !409)
    #dbg_value(i64 308, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !416
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11892, !dbg !414
  %p32fix.12 = addrspacecast ptr addrspace(271) %27 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %26, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.12, i64 28, i1 false), !dbg !427
    #dbg_value(i64 12, !405, !DIExpression(), !409)
    #dbg_value(i64 336, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 348, !dbg !416
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11920, !dbg !414
  %p32fix.13 = addrspacecast ptr addrspace(271) %29 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %28, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.13, i64 28, i1 false), !dbg !428
    #dbg_value(i64 13, !405, !DIExpression(), !409)
    #dbg_value(i64 364, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !412)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 376, !dbg !416
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 11948, !dbg !414
  %p32fix.14 = addrspacecast ptr addrspace(271) %31 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %30, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.14, i64 28, i1 false), !dbg !429
    #dbg_value(i64 14, !405, !DIExpression(), !409)
  ret void, !dbg !430
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcStatus_Calc(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !431 {
    #dbg_value(ptr %0, !447, !DIExpression(), !449)
    #dbg_value(ptr %1, !448, !DIExpression(), !449)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !450
  tail call void @ItemSet_GetBonus(ptr noundef nonnull %3, ptr noundef %1, ptr noundef %0) #9, !dbg !451
  ret void, !dbg !452
}

; Function Attrs: noimplicitfloat
declare !dbg !453 dso_local void @ItemSet_GetBonus(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_Reset(ptr noundef writeonly captures(none) initializes((332, 336), (3256, 3652), (3708, 3712)) %0) local_unnamed_addr #0 !dbg !458 {
    #dbg_value(ptr %0, !495, !DIExpression(), !496)
    #dbg_value(ptr %0, !383, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !497)
  %2 = tail call i32 @Rand_Range(i32 noundef 32) #9, !dbg !499
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 332, !dbg !500
  store i32 %2, ptr %3, align 4, !dbg !501
    #dbg_value(ptr %0, !404, !DIExpression(DW_OP_plus_uconst, 3248, DW_OP_stack_value), !502)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3256, !dbg !504
  store i32 -1, ptr %4, align 4, !dbg !505
    #dbg_value(i32 0, !405, !DIExpression(), !502)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3260
    #dbg_value(i32 0, !405, !DIExpression(), !502)
    #dbg_value(i64 0, !405, !DIExpression(), !502)
    #dbg_value(i64 0, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %6 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !507
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11584, !dbg !508
  %p32fix.15 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %5, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.15, i64 28, i1 false), !dbg !509
    #dbg_value(i64 1, !405, !DIExpression(), !502)
    #dbg_value(i64 28, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3288, !dbg !510
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11612, !dbg !508
  %p32fix.16 = addrspacecast ptr addrspace(271) %9 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %8, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.16, i64 28, i1 false), !dbg !511
    #dbg_value(i64 2, !405, !DIExpression(), !502)
    #dbg_value(i64 56, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3316, !dbg !510
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11640, !dbg !508
  %p32fix.17 = addrspacecast ptr addrspace(271) %11 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %10, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.17, i64 28, i1 false), !dbg !512
    #dbg_value(i64 3, !405, !DIExpression(), !502)
    #dbg_value(i64 84, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3344, !dbg !510
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11668, !dbg !508
  %p32fix.18 = addrspacecast ptr addrspace(271) %13 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %12, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.18, i64 28, i1 false), !dbg !513
    #dbg_value(i64 4, !405, !DIExpression(), !502)
    #dbg_value(i64 112, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3372, !dbg !510
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11696, !dbg !508
  %p32fix.19 = addrspacecast ptr addrspace(271) %15 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %14, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.19, i64 28, i1 false), !dbg !514
    #dbg_value(i64 5, !405, !DIExpression(), !502)
    #dbg_value(i64 140, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3400, !dbg !510
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11724, !dbg !508
  %p32fix.20 = addrspacecast ptr addrspace(271) %17 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %16, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.20, i64 28, i1 false), !dbg !515
    #dbg_value(i64 6, !405, !DIExpression(), !502)
    #dbg_value(i64 168, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3428, !dbg !510
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11752, !dbg !508
  %p32fix.21 = addrspacecast ptr addrspace(271) %19 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %18, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.21, i64 28, i1 false), !dbg !516
    #dbg_value(i64 7, !405, !DIExpression(), !502)
    #dbg_value(i64 196, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !510
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11780, !dbg !508
  %p32fix.22 = addrspacecast ptr addrspace(271) %21 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %20, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.22, i64 28, i1 false), !dbg !517
    #dbg_value(i64 8, !405, !DIExpression(), !502)
    #dbg_value(i64 224, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3484, !dbg !510
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11808, !dbg !508
  %p32fix.23 = addrspacecast ptr addrspace(271) %23 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %22, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.23, i64 28, i1 false), !dbg !518
    #dbg_value(i64 9, !405, !DIExpression(), !502)
    #dbg_value(i64 252, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 3512, !dbg !510
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11836, !dbg !508
  %p32fix.24 = addrspacecast ptr addrspace(271) %25 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %24, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.24, i64 28, i1 false), !dbg !519
    #dbg_value(i64 10, !405, !DIExpression(), !502)
    #dbg_value(i64 280, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3540, !dbg !510
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11864, !dbg !508
  %p32fix.25 = addrspacecast ptr addrspace(271) %27 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %26, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.25, i64 28, i1 false), !dbg !520
    #dbg_value(i64 11, !405, !DIExpression(), !502)
    #dbg_value(i64 308, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 3568, !dbg !510
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11892, !dbg !508
  %p32fix.26 = addrspacecast ptr addrspace(271) %29 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %28, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.26, i64 28, i1 false), !dbg !521
    #dbg_value(i64 12, !405, !DIExpression(), !502)
    #dbg_value(i64 336, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3596, !dbg !510
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11920, !dbg !508
  %p32fix.27 = addrspacecast ptr addrspace(271) %31 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %30, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.27, i64 28, i1 false), !dbg !522
    #dbg_value(i64 13, !405, !DIExpression(), !502)
    #dbg_value(i64 364, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !506)
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3624, !dbg !510
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 11948, !dbg !508
  %p32fix.28 = addrspacecast ptr addrspace(271) %33 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %32, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.28, i64 28, i1 false), !dbg !523
    #dbg_value(i64 14, !405, !DIExpression(), !502)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3708, !dbg !524
  store i32 30, ptr %34, align 4, !dbg !525
  ret void, !dbg !526
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_UpdateGuide(ptr noundef %0) local_unnamed_addr #0 !dbg !527 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !538
    #dbg_assign(i1 poison, !530, !DIExpression(), !538, ptr %2, !DIExpression(), !539)
    #dbg_value(ptr %0, !529, !DIExpression(), !539)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !540
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !541
    #dbg_value(ptr addrspace(271) poison, !536, !DIExpression(), !539)
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %2) #9, !dbg !542
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 332, !dbg !543
  call void @FlashAnim_Blink(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %4, i32 noundef 0) #9, !dbg !544
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str.1, ptr noundef nonnull %2) #9, !dbg !545
  %5 = call i32 @Voice_GetStat(i32 noundef 0) #9, !dbg !546
  %6 = icmp eq i32 %5, 5, !dbg !548
  br i1 %6, label %9, label %7, !dbg !549

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !550
  call void @FlashAnim_Talk(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %8, i32 noundef 0) #9, !dbg !552
  br label %10, !dbg !553

9:                                                ; preds = %1
  call void @FlashAnim_ShowNext2(ptr noundef nonnull %3, ptr noundef nonnull %2, i32 noundef 0) #9, !dbg !554
  br label %10

10:                                               ; preds = %9, %7
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !556
  ret void, !dbg !557
}

; Function Attrs: noimplicitfloat
declare !dbg !558 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !567 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !570 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !571 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_ScrollCloud(ptr noundef %0) local_unnamed_addr #0 !dbg !574 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !588
    #dbg_assign(i1 poison, !577, !DIExpression(), !588, ptr %2, !DIExpression(), !589)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !590
    #dbg_assign(i1 poison, !578, !DIExpression(), !590, ptr %3, !DIExpression(), !589)
    #dbg_value(ptr %0, !576, !DIExpression(), !589)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !591
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !592
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !593
    #dbg_value(ptr addrspace(271) poison, !587, !DIExpression(), !589)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !594
  store i32 0, ptr %5, align 4, !dbg !595, !DIAssignID !596
    #dbg_assign(i32 0, !578, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !596, ptr %5, !DIExpression(), !589)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !597
  store i32 64, ptr %6, align 4, !dbg !598, !DIAssignID !599
    #dbg_assign(i32 64, !578, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !599, ptr %6, !DIExpression(), !589)
  store i32 0, ptr %3, align 4, !dbg !600, !DIAssignID !601
    #dbg_assign(i32 0, !578, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !601, ptr %3, !DIExpression(), !589)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !602
  store i32 64, ptr %7, align 4, !dbg !603, !DIAssignID !604
    #dbg_assign(i32 64, !578, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !604, ptr %7, !DIExpression(), !589)
  call void @Flash_FindLabel(ptr noundef nonnull %4, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #9, !dbg !605
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3224, !dbg !606
  call void @FlashAnim_Scroll(ptr noundef nonnull %4, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %8, ptr noundef null, float noundef 0xBFC3813800000000, float noundef 0.000000e+00) #9, !dbg !607
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !608
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !608
  ret void, !dbg !609
}

; Function Attrs: noimplicitfloat
declare !dbg !610 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_SetListScissor() #0 !dbg !615 {
  tail call void @Sprite_SetScissor(i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !618
  ret void, !dbg !619
}

; Function Attrs: noimplicitfloat
declare !dbg !620 dso_local void @Sprite_SetScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_ResetScissor() #0 !dbg !623 {
  tail call void @Sprite_SetScissor(i32 noundef 0, i32 noundef 511, i32 noundef 0, i32 noundef 447) #9, !dbg !624
  ret void, !dbg !625
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_SetRowCallbacks(ptr noundef %0) local_unnamed_addr #0 !dbg !626 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !635
    #dbg_assign(i1 poison, !629, !DIExpression(), !635, ptr %2, !DIExpression(), !636)
  %3 = alloca [256 x i8], align 16, !DIAssignID !637
    #dbg_assign(i1 poison, !630, !DIExpression(), !637, ptr %3, !DIExpression(), !636)
    #dbg_value(ptr %0, !628, !DIExpression(), !636)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !638
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !639
    #dbg_value(i32 0, !634, !DIExpression(), !636)
    #dbg_value(i32 0, !634, !DIExpression(), !636)
  %4 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 1) #9, !dbg !640
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !643
  call void @Flash_ClipSetCallbackA(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @DcList_SetListScissor, ptr noundef null) #9, !dbg !644
  call void @Flash_ClipSetCallbackB(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @DcList_ResetScissor, ptr noundef null) #9, !dbg !645
    #dbg_value(i32 1, !634, !DIExpression(), !636)
  %5 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 2) #9, !dbg !640
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !643
  call void @Flash_ClipSetCallbackA(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @DcList_SetListScissor, ptr noundef null) #9, !dbg !644
  call void @Flash_ClipSetCallbackB(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @DcList_ResetScissor, ptr noundef null) #9, !dbg !645
    #dbg_value(i32 2, !634, !DIExpression(), !636)
  %6 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 3) #9, !dbg !640
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !643
  call void @Flash_ClipSetCallbackA(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @DcList_SetListScissor, ptr noundef null) #9, !dbg !644
  call void @Flash_ClipSetCallbackB(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @DcList_ResetScissor, ptr noundef null) #9, !dbg !645
    #dbg_value(i32 3, !634, !DIExpression(), !636)
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 4) #9, !dbg !640
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !643
  call void @Flash_ClipSetCallbackA(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @DcList_SetListScissor, ptr noundef null) #9, !dbg !644
  call void @Flash_ClipSetCallbackB(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull @DcList_ResetScissor, ptr noundef null) #9, !dbg !645
    #dbg_value(i32 4, !634, !DIExpression(), !636)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !646
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !646
  ret void, !dbg !647
}

; Function Attrs: noimplicitfloat
declare !dbg !648 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !653 dso_local void @Flash_ClipSetCallbackA(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !657 dso_local void @Flash_ClipSetCallbackB(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_HideArrow(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !658 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !667
    #dbg_assign(i1 poison, !664, !DIExpression(), !667, ptr %3, !DIExpression(), !668)
  %4 = alloca [256 x i8], align 16, !DIAssignID !669
    #dbg_assign(i1 poison, !665, !DIExpression(), !669, ptr %4, !DIExpression(), !668)
  %5 = alloca [256 x i8], align 16, !DIAssignID !670
    #dbg_assign(i1 poison, !666, !DIExpression(), !670, ptr %5, !DIExpression(), !668)
    #dbg_value(ptr %0, !662, !DIExpression(), !668)
    #dbg_value(i32 %1, !663, !DIExpression(), !668)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !671
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !672
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !673
  %6 = icmp eq i32 %1, 0, !dbg !674
  %7 = select i1 %6, ptr @.str.6, ptr @.str.4
  %8 = select i1 %6, ptr @.str.7, ptr @.str.5
  %9 = call ptr @strcpy(ptr noundef nonnull %4, ptr noundef nonnull %7) #9, !dbg !676
  %10 = call ptr @strcpy(ptr noundef nonnull %5, ptr noundef nonnull %8) #9, !dbg !676
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %3) #9, !dbg !677
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 2, i32 noundef 0) #9, !dbg !678
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !679
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !679
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !679
  ret void, !dbg !680
}

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local ptr @strcpy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !684 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_SetArrows(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !687 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !695
    #dbg_assign(i1 poison, !664, !DIExpression(), !695, ptr %3, !DIExpression(), !696)
  %4 = alloca [256 x i8], align 16, !DIAssignID !701
    #dbg_assign(i1 poison, !665, !DIExpression(), !701, ptr %4, !DIExpression(), !696)
  %5 = alloca [256 x i8], align 16, !DIAssignID !702
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !703
    #dbg_assign(i1 poison, !664, !DIExpression(), !703, ptr %6, !DIExpression(), !704)
  %7 = alloca [256 x i8], align 16, !DIAssignID !707
    #dbg_assign(i1 poison, !665, !DIExpression(), !707, ptr %7, !DIExpression(), !704)
  %8 = alloca [256 x i8], align 16, !DIAssignID !708
  %9 = alloca %struct.MFlashRef, align 4, !DIAssignID !709
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !710
  %11 = alloca %struct.MFlashUv, align 4, !DIAssignID !711
    #dbg_assign(i1 poison, !693, !DIExpression(), !711, ptr %11, !DIExpression(), !712)
    #dbg_value(ptr %0, !691, !DIExpression(), !712)
    #dbg_value(ptr %1, !692, !DIExpression(), !712)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !713
  store i32 0, ptr %11, align 4, !dbg !714, !DIAssignID !715
    #dbg_assign(i32 0, !693, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !715, ptr %11, !DIExpression(), !712)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !716
  store i32 32, ptr %12, align 4, !dbg !717, !DIAssignID !718
    #dbg_assign(i32 32, !693, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !718, ptr %12, !DIExpression(), !712)
  %13 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !719
  store i32 32, ptr %13, align 4, !dbg !720, !DIAssignID !721
    #dbg_assign(i32 32, !693, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !721, ptr %13, !DIExpression(), !712)
  %14 = getelementptr inbounds nuw i8, ptr %11, i64 12, !dbg !722
  store i32 64, ptr %14, align 4, !dbg !723, !DIAssignID !724
    #dbg_assign(i32 64, !693, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !724, ptr %14, !DIExpression(), !712)
    #dbg_assign(i1 poison, !725, !DIExpression(), !710, ptr %10, !DIExpression(), !734)
    #dbg_value(ptr %0, !730, !DIExpression(), !734)
    #dbg_value(ptr @.str.4, !731, !DIExpression(), !734)
    #dbg_value(ptr @.str.5, !732, !DIExpression(), !734)
    #dbg_value(ptr %11, !733, !DIExpression(), !734)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !736
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull @.str.4, ptr noundef nonnull @.str.5, ptr noundef nonnull %10) #9, !dbg !737
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %10, ptr noundef nonnull %11) #9, !dbg !738
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !739
  store i32 32, ptr %11, align 4, !dbg !740, !DIAssignID !741
    #dbg_assign(i32 32, !693, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !741, ptr %11, !DIExpression(), !712)
  store i32 64, ptr %12, align 4, !dbg !742, !DIAssignID !743
    #dbg_assign(i32 64, !693, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !743, ptr %12, !DIExpression(), !712)
  store i32 32, ptr %13, align 4, !dbg !744, !DIAssignID !745
    #dbg_assign(i32 32, !693, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !745, ptr %13, !DIExpression(), !712)
  store i32 64, ptr %14, align 4, !dbg !746, !DIAssignID !747
    #dbg_assign(i32 64, !693, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !747, ptr %14, !DIExpression(), !712)
    #dbg_assign(i1 poison, !725, !DIExpression(), !709, ptr %9, !DIExpression(), !748)
    #dbg_value(ptr %0, !730, !DIExpression(), !748)
    #dbg_value(ptr @.str.6, !731, !DIExpression(), !748)
    #dbg_value(ptr @.str.7, !732, !DIExpression(), !748)
    #dbg_value(ptr %11, !733, !DIExpression(), !748)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !750
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull @.str.6, ptr noundef nonnull @.str.7, ptr noundef nonnull %9) #9, !dbg !751
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %9, ptr noundef nonnull %11) #9, !dbg !752
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !753
  %15 = load i32, ptr %1, align 4, !dbg !754
    #dbg_value(i32 %15, !694, !DIExpression(), !712)
  switch i32 %15, label %22 [
    i32 0, label %16
    i32 11, label %19
  ], !dbg !755

16:                                               ; preds = %2
    #dbg_assign(i1 poison, !666, !DIExpression(), !708, ptr %8, !DIExpression(), !704)
    #dbg_value(ptr %0, !662, !DIExpression(), !704)
    #dbg_value(i32 1, !663, !DIExpression(), !704)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !756
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !757
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !758
  %17 = call ptr @strcpy(ptr noundef nonnull %7, ptr noundef nonnull @.str.4) #9, !dbg !759
  %18 = call ptr @strcpy(ptr noundef nonnull %8, ptr noundef nonnull @.str.5) #9, !dbg !759
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %7, ptr noundef nonnull %8, ptr noundef nonnull %6) #9, !dbg !760
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %6, i32 noundef 2, i32 noundef 0) #9, !dbg !761
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !762
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !762
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !762
  br label %22, !dbg !763

19:                                               ; preds = %2
    #dbg_assign(i1 poison, !666, !DIExpression(), !702, ptr %5, !DIExpression(), !696)
    #dbg_value(ptr %0, !662, !DIExpression(), !696)
    #dbg_value(i32 0, !663, !DIExpression(), !696)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !764
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !765
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !766
  %20 = call ptr @strcpy(ptr noundef nonnull %4, ptr noundef nonnull @.str.6) #9, !dbg !767
  %21 = call ptr @strcpy(ptr noundef nonnull %5, ptr noundef nonnull @.str.7) #9, !dbg !767
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %3) #9, !dbg !768
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 2, i32 noundef 0) #9, !dbg !769
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !770
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !770
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !770
  br label %22, !dbg !771

22:                                               ; preds = %2, %19, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !772
  ret void, !dbg !773
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_SetScrollBar(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !774 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !781
    #dbg_assign(i1 poison, !778, !DIExpression(), !781, ptr %3, !DIExpression(), !782)
    #dbg_value(ptr %0, !776, !DIExpression(), !782)
    #dbg_value(ptr %1, !777, !DIExpression(), !782)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !783
    #dbg_value(i32 14, !779, !DIExpression(), !782)
  %4 = load i32, ptr %1, align 4, !dbg !784
  %5 = mul nsw i32 %4, 181, !dbg !785
  %6 = sdiv i32 %5, 14, !dbg !786
    #dbg_value(i32 %6, !780, !DIExpression(), !782)
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %3) #9, !dbg !787
  call void @Flash_ClipSetScale(ptr noundef %0, ptr noundef nonnull %3, float noundef 1.000000e+00, float noundef 0x3FF367DCC0000000) #9, !dbg !788
  call void @Flash_ClipSetOffset(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 0, i32 noundef %6) #9, !dbg !789
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !790
  ret void, !dbg !791
}

; Function Attrs: noimplicitfloat
declare !dbg !792 dso_local void @Flash_ClipSetScale(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !795 dso_local void @Flash_ClipSetOffset(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_LightRow(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !796 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !805
    #dbg_assign(i1 poison, !803, !DIExpression(), !805, ptr %4, !DIExpression(), !806)
  %5 = alloca [256 x i8], align 16, !DIAssignID !807
    #dbg_assign(i1 poison, !804, !DIExpression(), !807, ptr %5, !DIExpression(), !806)
    #dbg_value(ptr %0, !800, !DIExpression(), !806)
    #dbg_value(ptr %1, !801, !DIExpression(), !806)
    #dbg_value(i32 %2, !802, !DIExpression(), !806)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !808
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !809
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !810
  %7 = load i32, ptr %6, align 4, !dbg !810
  %8 = add nsw i32 %7, 1, !dbg !811
  %9 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef %8) #9, !dbg !812
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #9, !dbg !813
  %10 = icmp eq i32 %2, 0, !dbg !814
  %11 = select i1 %10, ptr @.str.10, ptr @.str.9
  call void @Flash_ClipGotoLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull %11) #9, !dbg !816
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !817
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !817
  ret void, !dbg !818
}

; Function Attrs: noimplicitfloat
declare !dbg !819 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @DcChars_ClampTop(ptr noundef captures(none) %0) local_unnamed_addr #5 !dbg !822 {
    #dbg_value(ptr %0, !826, !DIExpression(), !827)
  %2 = load i32, ptr %0, align 4, !dbg !828
  %3 = icmp slt i32 %2, 0, !dbg !830
  br i1 %3, label %6, label %4, !dbg !831

4:                                                ; preds = %1
  %5 = icmp samesign ugt i32 %2, 11, !dbg !832
  br i1 %5, label %6, label %8, !dbg !834

6:                                                ; preds = %4, %1
  %7 = phi i32 [ 0, %1 ], [ 11, %4 ]
  store i32 %7, ptr %0, align 4, !dbg !827
  br label %8, !dbg !835

8:                                                ; preds = %6, %4
  %9 = phi i32 [ 1, %4 ], [ 0, %6 ], !dbg !827
  ret i32 %9, !dbg !835
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @DcChars_ClampRow(ptr noundef captures(none) %0) local_unnamed_addr #5 !dbg !836 {
    #dbg_value(ptr %0, !838, !DIExpression(), !839)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !840
  %3 = load i32, ptr %2, align 4, !dbg !840
  %4 = icmp slt i32 %3, 0, !dbg !842
  br i1 %4, label %7, label %5, !dbg !843

5:                                                ; preds = %1
  %6 = icmp samesign ugt i32 %3, 2, !dbg !844
  br i1 %6, label %7, label %9, !dbg !846

7:                                                ; preds = %5, %1
  %8 = phi i32 [ 0, %1 ], [ 2, %5 ]
  store i32 %8, ptr %2, align 4, !dbg !839
  br label %9, !dbg !847

9:                                                ; preds = %7, %5
  %10 = phi i32 [ 0, %5 ], [ 1, %7 ], !dbg !839
  ret i32 %10, !dbg !847
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_SetRows(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !848 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !856
    #dbg_assign(i1 poison, !852, !DIExpression(), !856, ptr %3, !DIExpression(), !857)
  %4 = alloca [256 x i8], align 16, !DIAssignID !858
    #dbg_assign(i1 poison, !853, !DIExpression(), !858, ptr %4, !DIExpression(), !857)
    #dbg_value(ptr %0, !850, !DIExpression(), !857)
    #dbg_value(ptr %1, !851, !DIExpression(), !857)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !859
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !860
    #dbg_value(i32 0, !854, !DIExpression(), !857)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 320
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 880
  br label %9, !dbg !861

9:                                                ; preds = %2, %29
  %10 = phi i64 [ 0, %2 ], [ %11, %29 ]
    #dbg_value(i64 %10, !854, !DIExpression(), !857)
  %11 = add nuw nsw i64 %10, 1, !dbg !862
  %12 = trunc nuw nsw i64 %11 to i32, !dbg !865
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.3, i32 noundef %12) #9, !dbg !865
  %14 = load i32, ptr %1, align 4, !dbg !866
  %15 = trunc nuw nsw i64 %10 to i32, !dbg !869
  %16 = add nsw i32 %14, %15, !dbg !869
    #dbg_value(i32 poison, !855, !DIExpression(), !857)
  %17 = sext i32 %16 to i64, !dbg !870
  %18 = getelementptr %struct.ZSaveRec, ptr %1, i64 %17, !dbg !870
  %19 = getelementptr i8, ptr %18, i64 36, !dbg !870
  %20 = load i32, ptr %19, align 4, !dbg !870
    #dbg_value(i32 %20, !855, !DIExpression(), !857)
  %21 = load i32, ptr %6, align 4, !dbg !871
  %22 = zext i32 %21 to i64, !dbg !873
  %23 = icmp eq i64 %10, %22, !dbg !873
  %24 = icmp eq i32 %20, -1, !dbg !874
  %25 = select i1 %23, float 1.000000e+00, float 5.000000e-01, !dbg !874
  br i1 %24, label %29, label %26, !dbg !874

26:                                               ; preds = %9
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull @.str.11, ptr noundef nonnull %3) #9, !dbg !875
  %27 = getelementptr inbounds nuw %struct.MTextBox, ptr %7, i64 %10, !dbg !876
  call void @TextBox_AttachLine(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 0, i32 noundef 0, i32 noundef %20, ptr noundef nonnull %27) #9, !dbg !877
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull @.str.12, ptr noundef nonnull %3) #9, !dbg !878
  %28 = getelementptr inbounds nuw %struct.MTextBox, ptr %8, i64 %10, !dbg !879
  call void @TextBox_AttachLine(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 0, i32 noundef 0, i32 noundef %20, ptr noundef nonnull %28) #9, !dbg !880
  br label %29, !dbg !881

29:                                               ; preds = %9, %26
  %30 = phi float [ 1.000000e+00, %26 ], [ %25, %9 ]
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #9, !dbg !882
  call void @Flash_ClipSetAlpha(ptr noundef %0, ptr noundef nonnull %3, float noundef %30) #9, !dbg !882
    #dbg_value(i64 %11, !854, !DIExpression(), !857)
  %31 = icmp eq i64 %11, 3, !dbg !883
  br i1 %31, label %32, label %9, !dbg !884, !llvm.loop !885

32:                                               ; preds = %29
    #dbg_value(i64 %11, !854, !DIExpression(), !857)
  %33 = trunc i64 %10 to i32, !dbg !865
  %34 = add i32 %33, 2, !dbg !865
  %35 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.3, i32 noundef %34) #9, !dbg !865
  %36 = load i32, ptr %5, align 4, !dbg !889
    #dbg_value(i32 poison, !855, !DIExpression(), !857)
  %37 = sext i32 %36 to i64, !dbg !870
  %38 = getelementptr %struct.ZSaveRec, ptr %1, i64 %37, !dbg !870
  %39 = getelementptr i8, ptr %38, i64 36, !dbg !870
  %40 = load i32, ptr %39, align 4, !dbg !870
    #dbg_value(i32 %40, !855, !DIExpression(), !857)
  %41 = load i32, ptr %6, align 4, !dbg !871
  %42 = zext i32 %41 to i64, !dbg !891
  %43 = icmp eq i64 %11, %42, !dbg !891
  %44 = icmp eq i32 %40, -1, !dbg !874
  %45 = select i1 %43, float 1.000000e+00, float 5.000000e-01, !dbg !874
  br i1 %44, label %49, label %46, !dbg !874

46:                                               ; preds = %32
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull @.str.11, ptr noundef nonnull %3) #9, !dbg !875
  %47 = getelementptr inbounds nuw %struct.MTextBox, ptr %7, i64 %11, !dbg !876
  call void @TextBox_AttachLine(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 0, i32 noundef 0, i32 noundef %40, ptr noundef nonnull %47) #9, !dbg !877
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull @.str.12, ptr noundef nonnull %3) #9, !dbg !878
  %48 = getelementptr inbounds nuw %struct.MTextBox, ptr %8, i64 %11, !dbg !879
  call void @TextBox_AttachLine(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 0, i32 noundef 0, i32 noundef %40, ptr noundef nonnull %48) #9, !dbg !880
  br label %49, !dbg !892

49:                                               ; preds = %46, %32
  %50 = phi float [ 1.000000e+00, %46 ], [ %45, %32 ]
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #9, !dbg !882
  call void @Flash_ClipSetAlpha(ptr noundef %0, ptr noundef nonnull %3, float noundef %50) #9, !dbg !882
    #dbg_value(i64 %10, !854, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !857)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !893
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !893
  ret void, !dbg !894
}

; Function Attrs: noimplicitfloat
declare !dbg !895 dso_local void @Flash_ClipSetAlpha(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !898 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @DcChars_GetCursor(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !902 {
    #dbg_value(ptr %0, !904, !DIExpression(), !905)
  %2 = load i32, ptr %0, align 4, !dbg !906
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !907
  %4 = load i32, ptr %3, align 4, !dbg !907
  %5 = add nsw i32 %4, %2, !dbg !908
  ret i32 %5, !dbg !909
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @DcChars_GetRec(ptr dead_on_unwind noalias writable writeonly sret(%struct.ZSaveRec) align 4 captures(none) initializes((0, 28)) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #5 !dbg !910 {
    #dbg_value(ptr %1, !914, !DIExpression(), !915)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !916
    #dbg_value(ptr %1, !904, !DIExpression(), !917)
  %4 = load i32, ptr %1, align 4, !dbg !919
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !920
  %6 = load i32, ptr %5, align 4, !dbg !920
  %7 = add nsw i32 %6, %4, !dbg !921
  %8 = sext i32 %7 to i64, !dbg !922
  %9 = getelementptr inbounds %struct.ZSaveRec, ptr %3, i64 %8, !dbg !922
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %0, ptr noundef nonnull align 4 dereferenceable(28) %9, i64 28, i1 false), !dbg !923
  ret void, !dbg !924
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_PickRec(ptr noundef %0) local_unnamed_addr #0 !dbg !925 {
    #dbg_value(ptr %0, !927, !DIExpression(), !931)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3652, !dbg !932
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !933
    #dbg_value(ptr addrspace(271) %3, !928, !DIExpression(), !931)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !934
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !935
    #dbg_value(ptr %5, !914, !DIExpression(), !936)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3260, !dbg !938
    #dbg_value(ptr %5, !904, !DIExpression(), !939)
  %7 = load i32, ptr %5, align 4, !dbg !941, !noalias !942
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !945
  %9 = load i32, ptr %8, align 4, !dbg !945, !noalias !942
  %10 = add nsw i32 %9, %7, !dbg !946
  %11 = sext i32 %10 to i64, !dbg !947
  %12 = getelementptr inbounds %struct.ZSaveRec, ptr %6, i64 %11, !dbg !947
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %4, ptr noundef nonnull align 4 dereferenceable(28) %12, i64 28, i1 false), !dbg !948
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3712, !dbg !949
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !949
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !950
    #dbg_value(ptr %2, !447, !DIExpression(), !951)
    #dbg_value(ptr %15, !448, !DIExpression(), !951)
  tail call void @ItemSet_GetBonus(ptr noundef nonnull %4, ptr noundef %15, ptr noundef nonnull %2) #9, !dbg !953
  %16 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !954
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !954
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !954
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !955
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !955
  %21 = and i32 %20, -4, !dbg !956
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 %21, !dbg !957
    #dbg_value(ptr addrspace(271) %22, !930, !DIExpression(), !931)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 52, !dbg !958
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !958
  %25 = getelementptr inbounds %struct.ZChrEntry, ptr addrspace(271) %22, i32 %24, !dbg !959
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !960
  %27 = load i16, ptr addrspace(271) %26, align 2, !dbg !960
  %28 = and i16 %27, 1, !dbg !961
  %29 = xor i16 %28, 1, !dbg !961
  %30 = zext nneg i16 %29 to i32, !dbg !961
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !962
  store i32 %30, ptr addrspace(271) %31, align 4, !dbg !963
  ret void, !dbg !964
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_RowOk(ptr noundef %0) local_unnamed_addr #0 !dbg !965 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !971
    #dbg_assign(i1 poison, !968, !DIExpression(), !971, ptr %2, !DIExpression(), !972)
  %3 = alloca [256 x i8], align 16, !DIAssignID !973
    #dbg_assign(i1 poison, !969, !DIExpression(), !973, ptr %3, !DIExpression(), !972)
    #dbg_value(ptr %0, !967, !DIExpression(), !972)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !974
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !975
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !976
  %5 = load i32, ptr %4, align 4, !dbg !976
  %6 = add nsw i32 %5, 1, !dbg !977
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %6) #9, !dbg !978
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !979
    #dbg_value(ptr addrspace(271) poison, !970, !DIExpression(), !972)
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !980
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %8, ptr noundef nonnull %2, ptr noundef nonnull @.str.13) #9, !dbg !981
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !982
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !982
  ret void, !dbg !983
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_DrawList(ptr noundef %0) local_unnamed_addr #0 !dbg !984 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !991
    #dbg_value(ptr %0, !986, !DIExpression(), !992)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !993
    #dbg_value(ptr addrspace(271) poison, !987, !DIExpression(), !992)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !994
    #dbg_value(ptr addrspace(271) poison, !989, !DIExpression(), !992)
  tail call void @DcView_SetRowCallbacks(ptr noundef nonnull %3) #11, !dbg !995
  tail call void @DcView_SetArrows(ptr noundef nonnull %3, ptr noundef nonnull %4) #11, !dbg !996
    #dbg_assign(i1 poison, !778, !DIExpression(), !991, ptr %2, !DIExpression(), !997)
    #dbg_value(ptr %3, !776, !DIExpression(), !997)
    #dbg_value(ptr %4, !777, !DIExpression(), !997)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !999
    #dbg_value(i32 14, !779, !DIExpression(), !997)
  %5 = load i32, ptr %4, align 4, !dbg !1000
  %6 = mul nsw i32 %5, 181, !dbg !1001
  %7 = sdiv i32 %6, 14, !dbg !1002
    #dbg_value(i32 %7, !780, !DIExpression(), !997)
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %2) #9, !dbg !1003
  call void @Flash_ClipSetScale(ptr noundef nonnull %3, ptr noundef nonnull %2, float noundef 1.000000e+00, float noundef 0x3FF367DCC0000000) #9, !dbg !1004
  call void @Flash_ClipSetOffset(ptr noundef nonnull %3, ptr noundef nonnull %2, i32 noundef 0, i32 noundef %7) #9, !dbg !1005
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1006
  call void @DcView_SetRows(ptr noundef nonnull %3, ptr noundef nonnull %4) #11, !dbg !1007
  ret void, !dbg !1008
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_InputList(ptr noundef %0) local_unnamed_addr #0 !dbg !1009 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1042
    #dbg_assign(i1 poison, !968, !DIExpression(), !1042, ptr %2, !DIExpression(), !1043)
  %3 = alloca [256 x i8], align 16, !DIAssignID !1045
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1046
    #dbg_assign(i1 poison, !1047, !DIExpression(), !1046, ptr %4, !DIExpression(), !1056)
  %5 = alloca [256 x i8], align 16, !DIAssignID !1058
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1059
    #dbg_assign(i1 poison, !1047, !DIExpression(), !1059, ptr %6, !DIExpression(), !1060)
  %7 = alloca [256 x i8], align 16, !DIAssignID !1062
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1063
    #dbg_assign(i1 poison, !968, !DIExpression(), !1063, ptr %8, !DIExpression(), !1064)
  %9 = alloca [256 x i8], align 16, !DIAssignID !1066
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1067
    #dbg_assign(i1 poison, !803, !DIExpression(), !1067, ptr %10, !DIExpression(), !1068)
  %11 = alloca [256 x i8], align 16, !DIAssignID !1070
  %12 = alloca %struct.MFlashRef, align 4, !DIAssignID !1071
    #dbg_assign(i1 poison, !803, !DIExpression(), !1071, ptr %12, !DIExpression(), !1072)
  %13 = alloca [256 x i8], align 16, !DIAssignID !1074
  %14 = alloca %struct.MFlashRef, align 4, !DIAssignID !1075
    #dbg_assign(i1 poison, !803, !DIExpression(), !1075, ptr %14, !DIExpression(), !1076)
  %15 = alloca [256 x i8], align 16, !DIAssignID !1078
  %16 = alloca %struct.MFlashRef, align 4, !DIAssignID !1079
    #dbg_assign(i1 poison, !803, !DIExpression(), !1079, ptr %16, !DIExpression(), !1080)
  %17 = alloca [256 x i8], align 16, !DIAssignID !1082
    #dbg_value(ptr %0, !1011, !DIExpression(), !1083)
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1084
  %19 = and i32 %18, 8, !dbg !1085
  %20 = icmp eq i32 %19, 0, !dbg !1086
  br i1 %20, label %57, label %21, !dbg !1087

21:                                               ; preds = %1
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !1088
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !1089
    #dbg_value(ptr addrspace(271) %23, !1013, !DIExpression(), !1090)
    #dbg_value(ptr %22, !904, !DIExpression(), !1091)
  %24 = load i32, ptr %22, align 4, !dbg !1093
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !1094
  %26 = load i32, ptr %25, align 4, !dbg !1094
  %27 = sub i32 0, %24, !dbg !1095
  %28 = icmp eq i32 %26, %27, !dbg !1095
  br i1 %28, label %57, label %29, !dbg !1096

29:                                               ; preds = %21
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1097
    #dbg_value(ptr addrspace(271) poison, !1016, !DIExpression(), !1098)
    #dbg_assign(i1 poison, !804, !DIExpression(), !1082, ptr %17, !DIExpression(), !1080)
    #dbg_value(ptr %30, !800, !DIExpression(), !1080)
    #dbg_value(ptr %22, !801, !DIExpression(), !1080)
    #dbg_value(i32 0, !802, !DIExpression(), !1080)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #10, !dbg !1099
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #10, !dbg !1100
  %31 = add nsw i32 %26, 1, !dbg !1101
  %32 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %17, ptr noundef nonnull @.str.3, i32 noundef %31) #9, !dbg !1102
  call void @Flash_FindLabel(ptr noundef nonnull %30, ptr noundef null, ptr noundef nonnull %17, ptr noundef nonnull %16) #9, !dbg !1103
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %30, ptr noundef nonnull %16, ptr noundef nonnull @.str.10) #9, !dbg !1104
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #10, !dbg !1105
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #10, !dbg !1105
  %33 = load i32, ptr %25, align 4, !dbg !1106
  %34 = add nsw i32 %33, -1, !dbg !1107
  store i32 %34, ptr %25, align 4, !dbg !1108
    #dbg_value(ptr %22, !838, !DIExpression(), !1109)
  %35 = icmp slt i32 %33, 1, !dbg !1112
  br i1 %35, label %38, label %36, !dbg !1113

36:                                               ; preds = %29
  %37 = icmp samesign ugt i32 %33, 3, !dbg !1114
  br i1 %37, label %38, label %52, !dbg !1115

38:                                               ; preds = %36, %29
  %39 = phi i32 [ 0, %29 ], [ 2, %36 ]
  store i32 %39, ptr %25, align 4, !dbg !1109
  %40 = load i32, ptr addrspace(271) %23, align 4, !dbg !1116
  %41 = add nsw i32 %40, -1, !dbg !1118
  store i32 %41, ptr addrspace(271) %23, align 4, !dbg !1119
    #dbg_value(ptr %22, !826, !DIExpression(), !1120)
  %42 = icmp slt i32 %40, 1, !dbg !1123
  br i1 %42, label %45, label %43, !dbg !1124

43:                                               ; preds = %38
  %44 = icmp samesign ugt i32 %40, 12, !dbg !1125
  br i1 %44, label %45, label %47, !dbg !1126

45:                                               ; preds = %38, %43
  %46 = phi i32 [ 0, %38 ], [ 11, %43 ]
  store i32 %46, ptr %22, align 4, !dbg !1120
  br label %52, !dbg !1127

47:                                               ; preds = %43
  call void @Flash_GotoLabel(ptr noundef nonnull %30, ptr noundef nonnull @.str.14, i32 noundef 1) #9, !dbg !1128
  %48 = load i32, ptr addrspace(271) %23, align 4, !dbg !1130
  %49 = add nsw i32 %48, 3, !dbg !1131
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 3256, !dbg !1132
  store i32 %49, ptr %50, align 4, !dbg !1133
  %51 = load i32, ptr %25, align 4, !dbg !1134
  br label %52, !dbg !1135

52:                                               ; preds = %36, %45, %47
  %53 = phi i32 [ %34, %36 ], [ %39, %45 ], [ %51, %47 ], !dbg !1134
    #dbg_assign(i1 poison, !804, !DIExpression(), !1078, ptr %15, !DIExpression(), !1076)
    #dbg_value(ptr %30, !800, !DIExpression(), !1076)
    #dbg_value(ptr %22, !801, !DIExpression(), !1076)
    #dbg_value(i32 1, !802, !DIExpression(), !1076)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !1136
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !1137
  %54 = add nsw i32 %53, 1, !dbg !1138
  %55 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %15, ptr noundef nonnull @.str.3, i32 noundef %54) #9, !dbg !1139
  call void @Flash_FindLabel(ptr noundef nonnull %30, ptr noundef null, ptr noundef nonnull %15, ptr noundef nonnull %14) #9, !dbg !1140
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %30, ptr noundef nonnull %14, ptr noundef nonnull @.str.9) #9, !dbg !1141
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !1142
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !1142
  %56 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #9, !dbg !1143
  br label %212

57:                                               ; preds = %21, %1
  %58 = and i32 %18, 4, !dbg !1144
  %59 = icmp eq i32 %58, 0, !dbg !1145
  br i1 %59, label %96, label %60, !dbg !1146

60:                                               ; preds = %57
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !1147
  %62 = addrspacecast ptr %61 to ptr addrspace(271), !dbg !1148
    #dbg_value(ptr addrspace(271) %62, !1019, !DIExpression(), !1149)
    #dbg_value(ptr %61, !904, !DIExpression(), !1150)
  %63 = load i32, ptr %61, align 4, !dbg !1152
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !1153
  %65 = load i32, ptr %64, align 4, !dbg !1153
  %66 = add nsw i32 %65, %63, !dbg !1154
  %67 = icmp eq i32 %66, 13, !dbg !1155
  br i1 %67, label %96, label %68, !dbg !1156

68:                                               ; preds = %60
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1157
    #dbg_value(ptr addrspace(271) poison, !1022, !DIExpression(), !1158)
    #dbg_assign(i1 poison, !804, !DIExpression(), !1074, ptr %13, !DIExpression(), !1072)
    #dbg_value(ptr %69, !800, !DIExpression(), !1072)
    #dbg_value(ptr %61, !801, !DIExpression(), !1072)
    #dbg_value(i32 0, !802, !DIExpression(), !1072)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !1159
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !1160
  %70 = add nsw i32 %65, 1, !dbg !1161
  %71 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.3, i32 noundef %70) #9, !dbg !1162
  call void @Flash_FindLabel(ptr noundef nonnull %69, ptr noundef null, ptr noundef nonnull %13, ptr noundef nonnull %12) #9, !dbg !1163
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %69, ptr noundef nonnull %12, ptr noundef nonnull @.str.10) #9, !dbg !1164
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1165
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1165
  %72 = load i32, ptr %64, align 4, !dbg !1166
  %73 = add nsw i32 %72, 1, !dbg !1167
  store i32 %73, ptr %64, align 4, !dbg !1168
    #dbg_value(ptr %61, !838, !DIExpression(), !1169)
  %74 = icmp slt i32 %72, -1, !dbg !1172
  br i1 %74, label %77, label %75, !dbg !1173

75:                                               ; preds = %68
  %76 = icmp sgt i32 %72, 1, !dbg !1174
  br i1 %76, label %77, label %91, !dbg !1175

77:                                               ; preds = %75, %68
  %78 = phi i32 [ 0, %68 ], [ 2, %75 ]
  store i32 %78, ptr %64, align 4, !dbg !1169
  %79 = load i32, ptr addrspace(271) %62, align 4, !dbg !1176
  %80 = add nsw i32 %79, 1, !dbg !1178
  store i32 %80, ptr addrspace(271) %62, align 4, !dbg !1179
    #dbg_value(ptr %61, !826, !DIExpression(), !1180)
  %81 = icmp slt i32 %79, -1, !dbg !1183
  br i1 %81, label %84, label %82, !dbg !1184

82:                                               ; preds = %77
  %83 = icmp sgt i32 %79, 10, !dbg !1185
  br i1 %83, label %84, label %86, !dbg !1186

84:                                               ; preds = %77, %82
  %85 = phi i32 [ 0, %77 ], [ 11, %82 ]
  store i32 %85, ptr %61, align 4, !dbg !1180
  br label %91, !dbg !1187

86:                                               ; preds = %82
  call void @Flash_GotoLabel(ptr noundef nonnull %69, ptr noundef nonnull @.str.15, i32 noundef 1) #9, !dbg !1188
  %87 = load i32, ptr addrspace(271) %62, align 4, !dbg !1190
  %88 = add nsw i32 %87, -1, !dbg !1191
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 3256, !dbg !1192
  store i32 %88, ptr %89, align 4, !dbg !1193
  %90 = load i32, ptr %64, align 4, !dbg !1194
  br label %91, !dbg !1195

91:                                               ; preds = %75, %84, %86
  %92 = phi i32 [ %73, %75 ], [ %78, %84 ], [ %90, %86 ], !dbg !1194
    #dbg_assign(i1 poison, !804, !DIExpression(), !1070, ptr %11, !DIExpression(), !1068)
    #dbg_value(ptr %69, !800, !DIExpression(), !1068)
    #dbg_value(ptr %61, !801, !DIExpression(), !1068)
    #dbg_value(i32 1, !802, !DIExpression(), !1068)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1196
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1197
  %93 = add nsw i32 %92, 1, !dbg !1198
  %94 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.3, i32 noundef %93) #9, !dbg !1199
  call void @Flash_FindLabel(ptr noundef nonnull %69, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #9, !dbg !1200
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %69, ptr noundef nonnull %10, ptr noundef nonnull @.str.9) #9, !dbg !1201
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1202
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1202
  %95 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #9, !dbg !1203
  br label %212

96:                                               ; preds = %60, %57
  %97 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1204
  %98 = and i32 %97, 512, !dbg !1205
  %99 = icmp eq i32 %98, 0, !dbg !1206
  br i1 %99, label %160, label %100, !dbg !1207

100:                                              ; preds = %96
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !1208
    #dbg_value(ptr %101, !914, !DIExpression(), !1209)
    #dbg_value(ptr %101, !904, !DIExpression(), !1211)
  %102 = load i32, ptr %101, align 4, !dbg !1213, !noalias !1214
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !1217
  %104 = load i32, ptr %103, align 4, !dbg !1217, !noalias !1214
  %105 = add nsw i32 %104, %102, !dbg !1218
  %106 = sext i32 %105 to i64, !dbg !1219
  %107 = getelementptr %struct.ZSaveRec, ptr %0, i64 %106, !dbg !1219
  %108 = getelementptr i8, ptr %107, i64 3284, !dbg !1220
  %109 = load i32, ptr %108, align 4, !dbg !1220
    #dbg_assign(i1 poison, !1012, !DIExpression(DW_OP_LLVM_fragment, 0, 192), !1221, ptr poison, !DIExpression(), !1083)
    #dbg_value(i32 %109, !1012, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1083)
  %110 = icmp sgt i32 %109, -1, !dbg !1222
  br i1 %110, label %111, label %153, !dbg !1223

111:                                              ; preds = %100
    #dbg_assign(i1 poison, !969, !DIExpression(), !1066, ptr %9, !DIExpression(), !1064)
    #dbg_value(ptr %0, !967, !DIExpression(), !1064)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1224
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1225
  %112 = add nsw i32 %104, 1, !dbg !1226
  %113 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.3, i32 noundef %112) #9, !dbg !1227
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1228
    #dbg_value(ptr addrspace(271) poison, !970, !DIExpression(), !1064)
  call void @Flash_FindLabel(ptr noundef nonnull %114, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #9, !dbg !1229
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %114, ptr noundef nonnull %8, ptr noundef nonnull @.str.13) #9, !dbg !1230
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1231
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1231
    #dbg_value(ptr addrspace(271) poison, !1025, !DIExpression(), !1232)
  call void @Flash_GotoLabel(ptr noundef nonnull %114, ptr noundef nonnull @.str.16, i32 noundef 1) #9, !dbg !1233
  call void @MsgWin_Close() #9, !dbg !1234
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !1235
  store i32 1, ptr %115, align 4, !dbg !1236
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 3240, !dbg !1237
  %117 = load i32, ptr %116, align 4, !dbg !1237
    #dbg_assign(i1 poison, !1055, !DIExpression(), !1062, ptr %7, !DIExpression(), !1060)
    #dbg_value(ptr %114, !1052, !DIExpression(), !1060)
    #dbg_value(i32 %117, !1053, !DIExpression(), !1060)
    #dbg_value(i32 0, !1054, !DIExpression(), !1060)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1238
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1239
  %118 = add nsw i32 %117, 1, !dbg !1240
  %119 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.18, i32 noundef %118) #9, !dbg !1241
  call void @Flash_FindLabel(ptr noundef nonnull %114, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #9, !dbg !1242
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %114, ptr noundef nonnull %6, ptr noundef nonnull @.str.10) #9, !dbg !1243
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1245
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1245
  store i32 0, ptr %116, align 4, !dbg !1246
    #dbg_assign(i1 poison, !1055, !DIExpression(), !1058, ptr %5, !DIExpression(), !1056)
    #dbg_value(ptr %114, !1052, !DIExpression(), !1056)
    #dbg_value(i32 0, !1053, !DIExpression(), !1056)
    #dbg_value(i32 1, !1054, !DIExpression(), !1056)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1247
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1248
  %120 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.18, i32 noundef 1) #9, !dbg !1249
  call void @Flash_FindLabel(ptr noundef nonnull %114, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #9, !dbg !1250
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %114, ptr noundef nonnull %4, ptr noundef nonnull @.str.9) #9, !dbg !1251
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1252
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1252
    #dbg_value(ptr %0, !927, !DIExpression(), !1253)
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 3652, !dbg !1255
  %122 = addrspacecast ptr %121 to ptr addrspace(271), !dbg !1256
    #dbg_value(ptr addrspace(271) %122, !928, !DIExpression(), !1253)
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !1257
    #dbg_value(ptr %101, !914, !DIExpression(), !1258)
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 3260, !dbg !1260
    #dbg_value(ptr %101, !904, !DIExpression(), !1261)
  %125 = load i32, ptr %101, align 4, !dbg !1263, !noalias !1264
  %126 = load i32, ptr %103, align 4, !dbg !1267, !noalias !1264
  %127 = add nsw i32 %126, %125, !dbg !1268
  %128 = sext i32 %127 to i64, !dbg !1269
  %129 = getelementptr inbounds %struct.ZSaveRec, ptr %124, i64 %128, !dbg !1269
  call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %123, ptr noundef nonnull align 4 dereferenceable(28) %129, i64 28, i1 false), !dbg !1270
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 3712, !dbg !1271
  %131 = load ptr addrspace(271), ptr %130, align 4, !dbg !1271
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !1272
    #dbg_value(ptr %121, !447, !DIExpression(), !1273)
    #dbg_value(ptr %132, !448, !DIExpression(), !1273)
  call void @ItemSet_GetBonus(ptr noundef nonnull %123, ptr noundef %132, ptr noundef nonnull %121) #9, !dbg !1275
  %133 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !1276
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 12, !dbg !1276
  %135 = load ptr addrspace(271), ptr addrspace(271) %134, align 4, !dbg !1276
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 4, !dbg !1277
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !1277
  %138 = and i32 %137, -4, !dbg !1278
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 %138, !dbg !1279
    #dbg_value(ptr addrspace(271) %139, !930, !DIExpression(), !1253)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 52, !dbg !1280
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1280
  %142 = getelementptr inbounds %struct.ZChrEntry, ptr addrspace(271) %139, i32 %141, !dbg !1281
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 8, !dbg !1282
  %144 = load i16, ptr addrspace(271) %143, align 2, !dbg !1282
  %145 = and i16 %144, 1, !dbg !1283
  %146 = xor i16 %145, 1, !dbg !1283
  %147 = zext nneg i16 %146 to i32, !dbg !1283
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 24, !dbg !1284
  store i32 %147, ptr addrspace(271) %148, align 4, !dbg !1285
  %149 = getelementptr inbounds nuw i8, ptr %0, i64 3716, !dbg !1286
  %150 = load i32, ptr %149, align 4, !dbg !1287
  %151 = or i32 %150, 1, !dbg !1288
  store i32 %151, ptr %149, align 4, !dbg !1289
  %152 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #9, !dbg !1290
  br label %155, !dbg !1291

153:                                              ; preds = %100
  %154 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 7) #9, !dbg !1292
  br label %155

155:                                              ; preds = %153, %111
    #dbg_assign(i1 poison, !969, !DIExpression(), !1045, ptr %3, !DIExpression(), !1043)
    #dbg_value(ptr %0, !967, !DIExpression(), !1043)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1294
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1295
  %156 = load i32, ptr %103, align 4, !dbg !1296
  %157 = add nsw i32 %156, 1, !dbg !1297
  %158 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %157) #9, !dbg !1298
  %159 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1299
    #dbg_value(ptr addrspace(271) poison, !970, !DIExpression(), !1043)
  call void @Flash_FindLabel(ptr noundef nonnull %159, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !1300
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %159, ptr noundef nonnull %2, ptr noundef nonnull @.str.13) #9, !dbg !1301
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1302
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1302
  br label %212, !dbg !1303

160:                                              ; preds = %96
  %161 = and i32 %97, 1024, !dbg !1304
  %162 = icmp eq i32 %161, 0, !dbg !1306
  br i1 %162, label %170, label %163, !dbg !1307

163:                                              ; preds = %160
  %164 = getelementptr inbounds nuw i8, ptr %0, i64 3228, !dbg !1308
  store i32 0, ptr %164, align 4, !dbg !1310
  %165 = getelementptr inbounds nuw i8, ptr %0, i64 3716, !dbg !1311
  %166 = load i32, ptr %165, align 4, !dbg !1312
  %167 = or i32 %166, 16, !dbg !1313
  store i32 %167, ptr %165, align 4, !dbg !1314
  %168 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1315
  tail call void @Flash_GotoLabel(ptr noundef nonnull %168, ptr noundef nonnull @.str.17, i32 noundef 1) #9, !dbg !1316
  tail call void @MsgWin_Close() #9, !dbg !1317
  %169 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #9, !dbg !1318
  br label %212, !dbg !1319

170:                                              ; preds = %160
  %171 = and i32 %97, 1, !dbg !1320
  %172 = icmp eq i32 %171, 0, !dbg !1321
  br i1 %172, label %191, label %173, !dbg !1322

173:                                              ; preds = %170
  %174 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !1323
  %175 = load i32, ptr %174, align 4, !dbg !1324
    #dbg_value(i32 %175, !1030, !DIExpression(), !1325)
  %176 = icmp slt i32 %175, 1, !dbg !1326
  br i1 %176, label %191, label %177, !dbg !1327

177:                                              ; preds = %173
  %178 = add nsw i32 %175, -3, !dbg !1328
  store i32 %178, ptr %174, align 4, !dbg !1329
  %179 = addrspacecast ptr %174 to ptr addrspace(271), !dbg !1330
    #dbg_value(ptr addrspace(271) %179, !1033, !DIExpression(), !1331)
    #dbg_value(ptr %174, !826, !DIExpression(), !1332)
  %180 = icmp samesign ult i32 %175, 3, !dbg !1334
  br i1 %180, label %183, label %181, !dbg !1335

181:                                              ; preds = %177
  %182 = icmp samesign ugt i32 %175, 14, !dbg !1336
  br i1 %182, label %183, label %185, !dbg !1337

183:                                              ; preds = %181, %177
  %184 = phi i32 [ 0, %177 ], [ 11, %181 ]
  store i32 %184, ptr %174, align 4, !dbg !1332
  br label %185, !dbg !1338

185:                                              ; preds = %181, %183
  %186 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1339
  tail call void @Flash_GotoLabel(ptr noundef nonnull %186, ptr noundef nonnull @.str.14, i32 noundef 1) #9, !dbg !1340
  %187 = load i32, ptr addrspace(271) %179, align 4, !dbg !1341
  %188 = add nsw i32 %187, 3, !dbg !1342
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 3256, !dbg !1343
  store i32 %188, ptr %189, align 4, !dbg !1344
  %190 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #9, !dbg !1345
  br label %212

191:                                              ; preds = %173, %170
  %192 = and i32 %97, 2, !dbg !1346
  %193 = icmp eq i32 %192, 0, !dbg !1347
  br i1 %193, label %212, label %194, !dbg !1348

194:                                              ; preds = %191
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !1349
  %196 = load i32, ptr %195, align 4, !dbg !1350
    #dbg_value(i32 %196, !1036, !DIExpression(), !1351)
  %197 = icmp eq i32 %196, 11, !dbg !1352
  br i1 %197, label %212, label %198, !dbg !1353

198:                                              ; preds = %194
  %199 = add nsw i32 %196, 3, !dbg !1354
  store i32 %199, ptr %195, align 4, !dbg !1355
  %200 = addrspacecast ptr %195 to ptr addrspace(271), !dbg !1356
    #dbg_value(ptr addrspace(271) %200, !1039, !DIExpression(), !1357)
    #dbg_value(ptr %195, !826, !DIExpression(), !1358)
  %201 = icmp slt i32 %196, -3, !dbg !1360
  br i1 %201, label %204, label %202, !dbg !1361

202:                                              ; preds = %198
  %203 = icmp sgt i32 %196, 8, !dbg !1362
  br i1 %203, label %204, label %206, !dbg !1363

204:                                              ; preds = %202, %198
  %205 = phi i32 [ 0, %198 ], [ 11, %202 ]
  store i32 %205, ptr %195, align 4, !dbg !1358
  br label %206, !dbg !1364

206:                                              ; preds = %202, %204
  %207 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1365
  tail call void @Flash_GotoLabel(ptr noundef nonnull %207, ptr noundef nonnull @.str.15, i32 noundef 1) #9, !dbg !1366
  %208 = load i32, ptr addrspace(271) %200, align 4, !dbg !1367
  %209 = add nsw i32 %208, -1, !dbg !1368
  %210 = getelementptr inbounds nuw i8, ptr %0, i64 3256, !dbg !1369
  store i32 %209, ptr %210, align 4, !dbg !1370
  %211 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #9, !dbg !1371
  br label %212, !dbg !1372

212:                                              ; preds = %91, %52, %185, %191, %206, %194, %163, %155
  ret void, !dbg !1373
}

; Function Attrs: noimplicitfloat
declare !dbg !1374 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1377 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1380 dso_local void @MsgWin_Close() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_LightMenu(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1048 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1381
    #dbg_assign(i1 poison, !1047, !DIExpression(), !1381, ptr %4, !DIExpression(), !1382)
  %5 = alloca [256 x i8], align 16, !DIAssignID !1383
    #dbg_assign(i1 poison, !1055, !DIExpression(), !1383, ptr %5, !DIExpression(), !1382)
    #dbg_value(ptr %0, !1052, !DIExpression(), !1382)
    #dbg_value(i32 %1, !1053, !DIExpression(), !1382)
    #dbg_value(i32 %2, !1054, !DIExpression(), !1382)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1384
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1385
  %6 = add nsw i32 %1, 1, !dbg !1386
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.18, i32 noundef %6) #9, !dbg !1387
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #9, !dbg !1388
  %8 = icmp eq i32 %2, 0, !dbg !1389
  %9 = select i1 %8, ptr @.str.10, ptr @.str.9
  call void @Flash_ClipGotoLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull %9) #9, !dbg !1390
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1391
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1391
  ret void, !dbg !1392
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_SetMenuText(ptr noundef %0) local_unnamed_addr #0 !dbg !1393 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1399
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !1400
  %4 = alloca %struct.MFlashUv, align 4, !DIAssignID !1401
    #dbg_assign(i1 poison, !1396, !DIExpression(), !1401, ptr %4, !DIExpression(), !1402)
  %5 = alloca [256 x i8], align 16, !DIAssignID !1403
    #dbg_assign(i1 poison, !1397, !DIExpression(), !1403, ptr %5, !DIExpression(), !1402)
    #dbg_value(ptr %0, !1395, !DIExpression(), !1402)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1404
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1405
    #dbg_value(i32 0, !1398, !DIExpression(), !1402)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 12
    #dbg_value(i32 0, !1398, !DIExpression(), !1402)
    #dbg_value(i32 0, !1398, !DIExpression(), !1402)
  store i32 0, ptr %4, align 4, !dbg !1406, !DIAssignID !1409
    #dbg_assign(i32 0, !1396, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1409, ptr %4, !DIExpression(), !1402)
  store i32 0, ptr %6, align 4, !dbg !1410, !DIAssignID !1411
    #dbg_assign(i32 0, !1396, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1411, ptr %6, !DIExpression(), !1402)
  store i32 256, ptr %7, align 4, !dbg !1412, !DIAssignID !1413
    #dbg_assign(i32 256, !1396, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1413, ptr %7, !DIExpression(), !1402)
  store i32 32, ptr %8, align 4, !dbg !1414, !DIAssignID !1415
    #dbg_assign(i32 32, !1396, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1415, ptr %8, !DIExpression(), !1402)
  %9 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.18, i32 noundef 1) #9, !dbg !1416
    #dbg_assign(i1 poison, !725, !DIExpression(), !1400, ptr %3, !DIExpression(), !1417)
    #dbg_value(ptr %0, !730, !DIExpression(), !1417)
    #dbg_value(ptr %5, !731, !DIExpression(), !1417)
    #dbg_value(ptr @.str.19, !732, !DIExpression(), !1417)
    #dbg_value(ptr %4, !733, !DIExpression(), !1417)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1419
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.19, ptr noundef nonnull %3) #9, !dbg !1420
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !1421
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1422
    #dbg_assign(i1 poison, !725, !DIExpression(), !1399, ptr %2, !DIExpression(), !1423)
    #dbg_value(ptr %0, !730, !DIExpression(), !1423)
    #dbg_value(ptr %5, !731, !DIExpression(), !1423)
    #dbg_value(ptr @.str.20, !732, !DIExpression(), !1423)
    #dbg_value(ptr %4, !733, !DIExpression(), !1423)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1425
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.20, ptr noundef nonnull %2) #9, !dbg !1426
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #9, !dbg !1427
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1428
    #dbg_value(i32 1, !1398, !DIExpression(), !1402)
  store i32 0, ptr %4, align 4, !dbg !1429, !DIAssignID !1409
    #dbg_assign(i32 0, !1396, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1409, ptr %4, !DIExpression(), !1402)
  store i32 32, ptr %6, align 4, !dbg !1430, !DIAssignID !1411
    #dbg_assign(i32 32, !1396, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1411, ptr %6, !DIExpression(), !1402)
  store i32 256, ptr %7, align 4, !dbg !1431, !DIAssignID !1413
    #dbg_assign(i32 256, !1396, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1413, ptr %7, !DIExpression(), !1402)
  store i32 64, ptr %8, align 4, !dbg !1432, !DIAssignID !1415
    #dbg_assign(i32 64, !1396, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1415, ptr %8, !DIExpression(), !1402)
  %10 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.18, i32 noundef 2) #9, !dbg !1416
    #dbg_assign(i1 poison, !725, !DIExpression(), !1400, ptr %3, !DIExpression(), !1417)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1419
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.19, ptr noundef nonnull %3) #9, !dbg !1420
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !1421
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1422
    #dbg_assign(i1 poison, !725, !DIExpression(), !1399, ptr %2, !DIExpression(), !1423)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1425
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.20, ptr noundef nonnull %2) #9, !dbg !1426
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #9, !dbg !1427
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1428
    #dbg_value(i32 2, !1398, !DIExpression(), !1402)
  store i32 0, ptr %4, align 4, !dbg !1433, !DIAssignID !1409
    #dbg_assign(i32 0, !1396, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1409, ptr %4, !DIExpression(), !1402)
  store i32 64, ptr %6, align 4, !dbg !1434, !DIAssignID !1411
    #dbg_assign(i32 64, !1396, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1411, ptr %6, !DIExpression(), !1402)
  store i32 256, ptr %7, align 4, !dbg !1435, !DIAssignID !1413
    #dbg_assign(i32 256, !1396, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1413, ptr %7, !DIExpression(), !1402)
  store i32 96, ptr %8, align 4, !dbg !1436, !DIAssignID !1415
    #dbg_assign(i32 96, !1396, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1415, ptr %8, !DIExpression(), !1402)
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.18, i32 noundef 3) #9, !dbg !1416
    #dbg_assign(i1 poison, !725, !DIExpression(), !1400, ptr %3, !DIExpression(), !1417)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1419
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.19, ptr noundef nonnull %3) #9, !dbg !1420
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !1421
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1422
    #dbg_assign(i1 poison, !725, !DIExpression(), !1399, ptr %2, !DIExpression(), !1423)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1425
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.20, ptr noundef nonnull %2) #9, !dbg !1426
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #9, !dbg !1427
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1428
    #dbg_value(i32 3, !1398, !DIExpression(), !1402)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1437
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1437
  ret void, !dbg !1438
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_SetStatus(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !1439 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !1454
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1455
  %5 = alloca %struct.MFlashRef, align 4, !DIAssignID !1456
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1457
  %7 = alloca %struct.MFlashRef, align 4, !DIAssignID !1458
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1459
  %9 = alloca %struct.MFlashRef, align 4, !DIAssignID !1460
  %10 = alloca %struct.MFlashUv, align 4, !DIAssignID !1461
    #dbg_assign(i1 poison, !1445, !DIExpression(), !1461, ptr %10, !DIExpression(), !1462)
  %11 = alloca [256 x i8], align 16, !DIAssignID !1463
    #dbg_assign(i1 poison, !1446, !DIExpression(), !1463, ptr %11, !DIExpression(), !1462)
  %12 = alloca [256 x i8], align 16, !DIAssignID !1464
    #dbg_assign(i1 poison, !1447, !DIExpression(), !1464, ptr %12, !DIExpression(), !1462)
  %13 = alloca [256 x i8], align 16, !DIAssignID !1465
    #dbg_assign(i1 poison, !1448, !DIExpression(), !1465, ptr %13, !DIExpression(), !1462)
  %14 = alloca %struct.MFlashRef, align 4, !DIAssignID !1466
    #dbg_assign(i1 poison, !1452, !DIExpression(), !1466, ptr %14, !DIExpression(), !1467)
    #dbg_value(ptr %0, !1443, !DIExpression(), !1462)
    #dbg_value(ptr %1, !1444, !DIExpression(), !1462)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1468
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1469
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !1470
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !1471
  %15 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.21, i32 noundef 2, i32 noundef 1) #9, !dbg !1472
  %16 = load i32, ptr %1, align 4, !dbg !1473
    #dbg_value(i32 %16, !1449, !DIExpression(), !1462)
  %17 = icmp slt i32 %16, 7, !dbg !1474
  br i1 %17, label %18, label %24, !dbg !1476

18:                                               ; preds = %2, %18
  %19 = phi i32 [ %22, %18 ], [ %16, %2 ]
    #dbg_value(i32 %19, !1449, !DIExpression(), !1462)
  %20 = add nsw i32 %19, 4, !dbg !1477
  %21 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.22, i32 noundef %20) #9, !dbg !1479
    #dbg_assign(i1 poison, !1480, !DIExpression(), !1460, ptr %9, !DIExpression(), !1489)
    #dbg_value(ptr %0, !1485, !DIExpression(), !1489)
    #dbg_value(ptr %11, !1486, !DIExpression(), !1489)
    #dbg_value(ptr %13, !1487, !DIExpression(), !1489)
    #dbg_value(i32 0, !1488, !DIExpression(), !1489)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1491
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %11, ptr noundef nonnull %13, ptr noundef nonnull %9) #9, !dbg !1492
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %9, i32 noundef 2, i32 noundef 0) #9, !dbg !1493
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1494
  %22 = add i32 %19, 1, !dbg !1495
    #dbg_value(i32 %22, !1449, !DIExpression(), !1462)
  %23 = icmp eq i32 %22, 7, !dbg !1496
  br i1 %23, label %24, label %18, !dbg !1497, !llvm.loop !1498

24:                                               ; preds = %18, %2
  %25 = phi i32 [ %16, %2 ], [ 7, %18 ], !dbg !1501
    #dbg_value(ptr %10, !1502, !DIExpression(), !1510)
    #dbg_value(i32 %25, !1507, !DIExpression(), !1510)
    #dbg_value(i32 128, !1508, !DIExpression(), !1510)
    #dbg_value(i32 20, !1509, !DIExpression(), !1510)
  store i32 0, ptr %10, align 4, !dbg !1512, !DIAssignID !1513
    #dbg_assign(i32 0, !1445, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1513, ptr %10, !DIExpression(), !1462)
  %26 = mul nuw nsw i32 %25, 20, !dbg !1514
  %27 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !1515
  store i32 %26, ptr %27, align 4, !dbg !1516, !DIAssignID !1517
    #dbg_assign(i32 %26, !1445, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1517, ptr %27, !DIExpression(), !1462)
  %28 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !1518
  store i32 128, ptr %28, align 4, !dbg !1519, !DIAssignID !1520
    #dbg_assign(i32 128, !1445, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1520, ptr %28, !DIExpression(), !1462)
  %29 = add nuw nsw i32 %26, 20, !dbg !1521
  %30 = getelementptr inbounds nuw i8, ptr %10, i64 12, !dbg !1522
  store i32 %29, ptr %30, align 4, !dbg !1523, !DIAssignID !1524
    #dbg_assign(i32 %29, !1445, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1524, ptr %30, !DIExpression(), !1462)
  %31 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.23, i32 noundef 1) #9, !dbg !1525
    #dbg_assign(i1 poison, !725, !DIExpression(), !1459, ptr %8, !DIExpression(), !1526)
    #dbg_value(ptr %0, !730, !DIExpression(), !1526)
    #dbg_value(ptr %11, !731, !DIExpression(), !1526)
    #dbg_value(ptr %13, !732, !DIExpression(), !1526)
    #dbg_value(ptr %10, !733, !DIExpression(), !1526)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1528
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %11, ptr noundef nonnull %13, ptr noundef nonnull %8) #9, !dbg !1529
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %8, ptr noundef nonnull %10) #9, !dbg !1530
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1531
    #dbg_value(i32 0, !1449, !DIExpression(), !1462)
  br label %32, !dbg !1532

32:                                               ; preds = %24, %58
  %33 = phi i64 [ 0, %24 ], [ %34, %58 ]
    #dbg_value(i64 %33, !1449, !DIExpression(), !1462)
  %34 = add nuw nsw i64 %33, 1, !dbg !1533
  %35 = getelementptr inbounds nuw i32, ptr %1, i64 %34, !dbg !1536
  %36 = load i32, ptr %35, align 4, !dbg !1537
    #dbg_value(i32 %36, !1451, !DIExpression(), !1462)
  %37 = trunc nuw nsw i64 %34 to i32, !dbg !1538
  %38 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %12, ptr noundef nonnull @.str.21, i32 noundef 1, i32 noundef %37) #9, !dbg !1538
    #dbg_value(i32 0, !1450, !DIExpression(), !1462)
  %39 = icmp slt i32 %36, 0
  %40 = icmp sgt i32 %36, 0
  br label %41, !dbg !1539

41:                                               ; preds = %32, %56
  %42 = phi i32 [ 0, %32 ], [ %43, %56 ]
    #dbg_value(i32 %42, !1450, !DIExpression(), !1462)
  %43 = add nuw nsw i32 %42, 1, !dbg !1540
  %44 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.24, i32 noundef %43) #9, !dbg !1543
    #dbg_assign(i1 poison, !1480, !DIExpression(), !1458, ptr %7, !DIExpression(), !1544)
    #dbg_value(ptr %0, !1485, !DIExpression(), !1544)
    #dbg_value(ptr %12, !1486, !DIExpression(), !1544)
    #dbg_value(ptr %13, !1487, !DIExpression(), !1544)
    #dbg_value(i32 0, !1488, !DIExpression(), !1544)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1546
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %12, ptr noundef nonnull %13, ptr noundef nonnull %7) #9, !dbg !1547
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %7, i32 noundef 2, i32 noundef 0) #9, !dbg !1548
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1549
  %45 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.22, i32 noundef %43) #9, !dbg !1550
    #dbg_assign(i1 poison, !1480, !DIExpression(), !1457, ptr %6, !DIExpression(), !1551)
    #dbg_value(ptr %0, !1485, !DIExpression(), !1551)
    #dbg_value(ptr %12, !1486, !DIExpression(), !1551)
    #dbg_value(ptr %13, !1487, !DIExpression(), !1551)
    #dbg_value(i32 0, !1488, !DIExpression(), !1551)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1553
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %12, ptr noundef nonnull %13, ptr noundef nonnull %6) #9, !dbg !1554
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %6, i32 noundef 2, i32 noundef 0) #9, !dbg !1555
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1556
  %46 = sub nsw i32 0, %42
  %47 = icmp slt i32 %36, %46
  %48 = select i1 %39, i1 %47, i1 false, !dbg !1557
  br i1 %48, label %49, label %51, !dbg !1557

49:                                               ; preds = %41
  %50 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.24, i32 noundef %43) #9, !dbg !1559
    #dbg_assign(i1 poison, !1480, !DIExpression(), !1456, ptr %5, !DIExpression(), !1561)
    #dbg_value(ptr %0, !1485, !DIExpression(), !1561)
    #dbg_value(ptr %12, !1486, !DIExpression(), !1561)
    #dbg_value(ptr %13, !1487, !DIExpression(), !1561)
    #dbg_value(i32 1, !1488, !DIExpression(), !1561)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1563
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %12, ptr noundef nonnull %13, ptr noundef nonnull %5) #9, !dbg !1564
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %5, i32 noundef 2, i32 noundef 1) #9, !dbg !1565
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1566
  br label %56, !dbg !1567

51:                                               ; preds = %41
  %52 = icmp slt i32 %42, %36
  %53 = and i1 %40, %52, !dbg !1568
  br i1 %53, label %54, label %56, !dbg !1568

54:                                               ; preds = %51
  %55 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.22, i32 noundef %43) #9, !dbg !1570
    #dbg_assign(i1 poison, !1480, !DIExpression(), !1455, ptr %4, !DIExpression(), !1572)
    #dbg_value(ptr %0, !1485, !DIExpression(), !1572)
    #dbg_value(ptr %12, !1486, !DIExpression(), !1572)
    #dbg_value(ptr %13, !1487, !DIExpression(), !1572)
    #dbg_value(i32 1, !1488, !DIExpression(), !1572)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1574
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %12, ptr noundef nonnull %13, ptr noundef nonnull %4) #9, !dbg !1575
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %4, i32 noundef 2, i32 noundef 1) #9, !dbg !1576
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1577
  br label %56, !dbg !1578

56:                                               ; preds = %49, %54, %51
    #dbg_value(i32 %43, !1450, !DIExpression(), !1462)
  %57 = icmp eq i32 %43, 4, !dbg !1579
  br i1 %57, label %58, label %41, !dbg !1580, !llvm.loop !1581

58:                                               ; preds = %56
    #dbg_value(ptr %10, !1502, !DIExpression(), !1584)
    #dbg_value(i64 %34, !1507, !DIExpression(), !1584)
    #dbg_value(i32 128, !1508, !DIExpression(), !1584)
    #dbg_value(i32 20, !1509, !DIExpression(), !1584)
  store i32 0, ptr %10, align 4, !dbg !1586, !DIAssignID !1587
    #dbg_assign(i32 0, !1445, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1587, ptr %10, !DIExpression(), !1462)
  %59 = mul nuw nsw i64 %34, 20, !dbg !1588
  %60 = trunc nuw nsw i64 %59 to i32, !dbg !1589
  store i32 %60, ptr %27, align 4, !dbg !1589, !DIAssignID !1590
    #dbg_assign(i64 %59, !1445, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1590, ptr %27, !DIExpression(), !1462)
  store i32 128, ptr %28, align 4, !dbg !1591, !DIAssignID !1592
    #dbg_assign(i32 128, !1445, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1592, ptr %28, !DIExpression(), !1462)
  %61 = trunc i64 %59 to i32, !dbg !1593
  %62 = add i32 %61, 20, !dbg !1593
  store i32 %62, ptr %30, align 4, !dbg !1593, !DIAssignID !1594
    #dbg_assign(i64 %59, !1445, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value, DW_OP_LLVM_fragment, 96, 32), !1594, ptr %30, !DIExpression(), !1462)
  %63 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.23, i32 noundef 1) #9, !dbg !1595
    #dbg_assign(i1 poison, !725, !DIExpression(), !1454, ptr %3, !DIExpression(), !1596)
    #dbg_value(ptr %0, !730, !DIExpression(), !1596)
    #dbg_value(ptr %12, !731, !DIExpression(), !1596)
    #dbg_value(ptr %13, !732, !DIExpression(), !1596)
    #dbg_value(ptr %10, !733, !DIExpression(), !1596)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1598
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %12, ptr noundef nonnull %13, ptr noundef nonnull %3) #9, !dbg !1599
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %10) #9, !dbg !1600
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1601
    #dbg_value(i64 %34, !1449, !DIExpression(), !1462)
  %64 = icmp eq i64 %34, 4, !dbg !1602
  br i1 %64, label %65, label %32, !dbg !1603, !llvm.loop !1604

65:                                               ; preds = %58
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !1607
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull @.str.25, ptr noundef nonnull %14) #9, !dbg !1608
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1609
  %67 = load i32, ptr %66, align 4, !dbg !1609
  call void @Flash_ClipSetTex(ptr noundef %0, ptr noundef nonnull %14, i32 noundef %67) #9, !dbg !1610
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !1611
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1612
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1612
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1612
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1612
  ret void, !dbg !1613
}

; Function Attrs: noimplicitfloat
declare !dbg !1614 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @DcList_WrapMenu(ptr noundef captures(none) %0) local_unnamed_addr #5 !dbg !1615 {
    #dbg_value(ptr %0, !1619, !DIExpression(), !1621)
    #dbg_value(i32 2, !1620, !DIExpression(), !1621)
  %2 = load i32, ptr %0, align 4, !dbg !1622
  %3 = icmp slt i32 %2, 0, !dbg !1624
  br i1 %3, label %6, label %4, !dbg !1625

4:                                                ; preds = %1
  %5 = icmp samesign ugt i32 %2, 2, !dbg !1626
  br i1 %5, label %6, label %8, !dbg !1628

6:                                                ; preds = %4, %1
  %7 = phi i32 [ 2, %1 ], [ 0, %4 ]
  store i32 %7, ptr %0, align 4, !dbg !1629
  br label %8, !dbg !1630

8:                                                ; preds = %6, %4
  ret void, !dbg !1630
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_HideNamePlates(ptr noundef %0) local_unnamed_addr #0 !dbg !1631 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1635
    #dbg_assign(i1 poison, !1634, !DIExpression(), !1635, ptr %2, !DIExpression(), !1636)
    #dbg_value(ptr %0, !1633, !DIExpression(), !1636)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1637
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull @.str.26, ptr noundef nonnull @.str.27, ptr noundef nonnull %2) #9, !dbg !1638
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 0) #9, !dbg !1639
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull @.str.28, ptr noundef nonnull @.str.29, ptr noundef nonnull %2) #9, !dbg !1640
  call void @Flash_ClipSetFlags(ptr noundef %0, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 0) #9, !dbg !1641
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1642
  ret void, !dbg !1643
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_SetNameText(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1644 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !1649
    #dbg_assign(i1 poison, !1648, !DIExpression(), !1649, ptr %3, !DIExpression(), !1650)
    #dbg_value(ptr %0, !1646, !DIExpression(), !1650)
    #dbg_value(i32 %1, !1647, !DIExpression(), !1650)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1651
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull @.str.30, ptr noundef nonnull %3) #9, !dbg !1652
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !1653
  call void @TextBox_AttachLine(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 0, i32 noundef 0, i32 noundef %1, ptr noundef nonnull %4) #9, !dbg !1654
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull @.str.31, ptr noundef nonnull %3) #9, !dbg !1655
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1580, !dbg !1656
  call void @TextBox_AttachLine(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 0, i32 noundef 0, i32 noundef %1, ptr noundef nonnull %5) #9, !dbg !1657
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1658
  ret void, !dbg !1659
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_MenuOk(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1660 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !1666
    #dbg_assign(i1 poison, !1664, !DIExpression(), !1666, ptr %3, !DIExpression(), !1667)
  %4 = alloca [256 x i8], align 16, !DIAssignID !1668
    #dbg_assign(i1 poison, !1665, !DIExpression(), !1668, ptr %4, !DIExpression(), !1667)
    #dbg_value(ptr %0, !1662, !DIExpression(), !1667)
    #dbg_value(i32 %1, !1663, !DIExpression(), !1667)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1669
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1670
  %5 = add nsw i32 %1, 1, !dbg !1671
  %6 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.18, i32 noundef %5) #9, !dbg !1672
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #9, !dbg !1673
  call void @Flash_ClipGotoLabel(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull @.str.13) #9, !dbg !1674
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1675
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1675
  ret void, !dbg !1676
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @DcRec_IsSlotEmpty(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !1677 {
    #dbg_value(ptr %0, !1681, !DIExpression(), !1684)
    #dbg_value(i32 %1, !1682, !DIExpression(), !1684)
    #dbg_value(i32 0, !1683, !DIExpression(), !1684)
  %3 = sext i32 %1 to i64, !dbg !1685
  %4 = getelementptr inbounds i16, ptr %0, i64 %3, !dbg !1686
    #dbg_value(ptr %4, !1681, !DIExpression(), !1684)
  %5 = load i16, ptr %4, align 2, !dbg !1687
  %6 = add i16 %5, -351, !dbg !1689
  %7 = icmp ult i16 %6, -350, !dbg !1689
  %8 = icmp ne i32 %1, 7, !dbg !1690
  %9 = and i1 %8, %7, !dbg !1690
  %10 = zext i1 %9 to i32, !dbg !1690
    #dbg_value(i32 %10, !1683, !DIExpression(), !1684)
  ret i32 %10, !dbg !1691
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcView_LightItem(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1692 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1700
    #dbg_assign(i1 poison, !1697, !DIExpression(), !1700, ptr %4, !DIExpression(), !1701)
  %5 = alloca [256 x i8], align 16, !DIAssignID !1702
    #dbg_assign(i1 poison, !1698, !DIExpression(), !1702, ptr %5, !DIExpression(), !1701)
    #dbg_value(ptr %0, !1694, !DIExpression(), !1701)
    #dbg_value(i32 %1, !1695, !DIExpression(), !1701)
    #dbg_value(i32 %2, !1696, !DIExpression(), !1701)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1703
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1704
  %6 = add nsw i32 %1, 1, !dbg !1705
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.32, i32 noundef %6) #9, !dbg !1706
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1707
    #dbg_value(ptr addrspace(271) poison, !1699, !DIExpression(), !1701)
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #9, !dbg !1708
  %9 = icmp eq i32 %2, 0, !dbg !1709
  %10 = select i1 %9, ptr @.str.10, ptr @.str.9
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %10) #9, !dbg !1711
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1712
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1712
  ret void, !dbg !1713
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_InputMenu(ptr noundef %0) local_unnamed_addr #0 !dbg !1714 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1731
    #dbg_assign(i1 poison, !1047, !DIExpression(), !1731, ptr %2, !DIExpression(), !1732)
  %3 = alloca [256 x i8], align 16, !DIAssignID !1734
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1735
    #dbg_assign(i1 poison, !1047, !DIExpression(), !1735, ptr %4, !DIExpression(), !1736)
  %5 = alloca [256 x i8], align 16, !DIAssignID !1738
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1739
    #dbg_assign(i1 poison, !1047, !DIExpression(), !1739, ptr %6, !DIExpression(), !1740)
  %7 = alloca [256 x i8], align 16, !DIAssignID !1742
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1743
    #dbg_assign(i1 poison, !1047, !DIExpression(), !1743, ptr %8, !DIExpression(), !1744)
  %9 = alloca [256 x i8], align 16, !DIAssignID !1746
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1747
    #dbg_assign(i1 poison, !1697, !DIExpression(), !1747, ptr %10, !DIExpression(), !1748)
  %11 = alloca [256 x i8], align 16, !DIAssignID !1751
  %12 = alloca %struct.MFlashRef, align 4, !DIAssignID !1752
    #dbg_assign(i1 poison, !1697, !DIExpression(), !1752, ptr %12, !DIExpression(), !1753)
  %13 = alloca [256 x i8], align 16, !DIAssignID !1755
  %14 = alloca %struct.MFlashRef, align 4, !DIAssignID !1756
    #dbg_assign(i1 poison, !1664, !DIExpression(), !1756, ptr %14, !DIExpression(), !1757)
  %15 = alloca [256 x i8], align 16, !DIAssignID !1759
  %16 = alloca %struct.ZSaveRec, align 4, !DIAssignID !1760
    #dbg_assign(i1 poison, !1717, !DIExpression(), !1760, ptr %16, !DIExpression(), !1761)
    #dbg_value(ptr %0, !1716, !DIExpression(), !1761)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #10, !dbg !1762
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1763
  %18 = and i32 %17, 512, !dbg !1764
  %19 = icmp eq i32 %18, 0, !dbg !1765
  br i1 %19, label %93, label %20, !dbg !1766

20:                                               ; preds = %1
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1767
    #dbg_value(ptr addrspace(271) poison, !1718, !DIExpression(), !1768)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3240, !dbg !1769
  %23 = load i32, ptr %22, align 4, !dbg !1769
    #dbg_assign(i1 poison, !1665, !DIExpression(), !1759, ptr %15, !DIExpression(), !1757)
    #dbg_value(ptr %21, !1662, !DIExpression(), !1757)
    #dbg_value(i32 %23, !1663, !DIExpression(), !1757)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !1770
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !1771
  %24 = add nsw i32 %23, 1, !dbg !1772
  %25 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %15, ptr noundef nonnull @.str.18, i32 noundef %24) #9, !dbg !1773
  call void @Flash_FindLabel(ptr noundef nonnull %21, ptr noundef null, ptr noundef nonnull %15, ptr noundef nonnull %14) #9, !dbg !1774
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %21, ptr noundef nonnull %14, ptr noundef nonnull @.str.13) #9, !dbg !1775
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !1776
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !1776
  %26 = load i32, ptr %22, align 4, !dbg !1777
  switch i32 %26, label %143 [
    i32 0, label %27
    i32 1, label %74
    i32 2, label %90
  ], !dbg !1778

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !1779
  store i32 2, ptr %28, align 4, !dbg !1780
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !1781
  call void @Flash_GotoLabel(ptr noundef nonnull %29, ptr noundef nonnull @.str.33, i32 noundef 1) #9, !dbg !1782
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !1783
  %31 = load i32, ptr %30, align 4, !dbg !1783
    #dbg_assign(i1 poison, !1698, !DIExpression(), !1755, ptr %13, !DIExpression(), !1753)
    #dbg_value(ptr %21, !1694, !DIExpression(), !1753)
    #dbg_value(i32 %31, !1695, !DIExpression(), !1753)
    #dbg_value(i32 0, !1696, !DIExpression(), !1753)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !1784
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !1785
  %32 = add nsw i32 %31, 1, !dbg !1786
  %33 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.32, i32 noundef %32) #9, !dbg !1787
    #dbg_value(ptr addrspace(271) poison, !1699, !DIExpression(), !1753)
  call void @Flash_FindLabel(ptr noundef nonnull %29, ptr noundef null, ptr noundef nonnull %13, ptr noundef nonnull %12) #9, !dbg !1788
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %29, ptr noundef nonnull %12, ptr noundef nonnull @.str.10) #9, !dbg !1789
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !1790
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !1790
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 3680
    #dbg_value(ptr %34, !1681, !DIExpression(), !1791)
    #dbg_value(i64 0, !1682, !DIExpression(), !1791)
    #dbg_value(i32 0, !1683, !DIExpression(), !1791)
    #dbg_value(ptr %34, !1681, !DIExpression(), !1791)
  %35 = load i16, ptr %34, align 2, !dbg !1793
  %36 = add i16 %35, -1, !dbg !1794
  %37 = icmp ult i16 %36, 350, !dbg !1794
    #dbg_value(i1 %37, !1683, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1791)
  br i1 %37, label %69, label %38, !dbg !1795, !llvm.loop !1796

38:                                               ; preds = %27
    #dbg_value(ptr %34, !1681, !DIExpression(), !1791)
    #dbg_value(i64 1, !1682, !DIExpression(), !1791)
    #dbg_value(i32 0, !1683, !DIExpression(), !1791)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3682, !dbg !1799
    #dbg_value(ptr %39, !1681, !DIExpression(), !1791)
  %40 = load i16, ptr %39, align 2, !dbg !1793
  %41 = add i16 %40, -1, !dbg !1800
  %42 = icmp ult i16 %41, 350, !dbg !1800
    #dbg_value(i1 %42, !1683, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1791)
  br i1 %42, label %69, label %43, !dbg !1801, !llvm.loop !1796

43:                                               ; preds = %38
    #dbg_value(ptr %34, !1681, !DIExpression(), !1791)
    #dbg_value(i64 2, !1682, !DIExpression(), !1791)
    #dbg_value(i32 0, !1683, !DIExpression(), !1791)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 3684, !dbg !1802
    #dbg_value(ptr %44, !1681, !DIExpression(), !1791)
  %45 = load i16, ptr %44, align 2, !dbg !1793
  %46 = add i16 %45, -1, !dbg !1803
  %47 = icmp ult i16 %46, 350, !dbg !1803
    #dbg_value(i1 %47, !1683, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1791)
  br i1 %47, label %69, label %48, !dbg !1804, !llvm.loop !1796

48:                                               ; preds = %43
    #dbg_value(ptr %34, !1681, !DIExpression(), !1791)
    #dbg_value(i64 3, !1682, !DIExpression(), !1791)
    #dbg_value(i32 0, !1683, !DIExpression(), !1791)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 3686, !dbg !1805
    #dbg_value(ptr %49, !1681, !DIExpression(), !1791)
  %50 = load i16, ptr %49, align 2, !dbg !1793
  %51 = add i16 %50, -1, !dbg !1806
  %52 = icmp ult i16 %51, 350, !dbg !1806
    #dbg_value(i1 %52, !1683, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1791)
  br i1 %52, label %69, label %53, !dbg !1807, !llvm.loop !1796

53:                                               ; preds = %48
    #dbg_value(ptr %34, !1681, !DIExpression(), !1791)
    #dbg_value(i64 4, !1682, !DIExpression(), !1791)
    #dbg_value(i32 0, !1683, !DIExpression(), !1791)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 3688, !dbg !1808
    #dbg_value(ptr %54, !1681, !DIExpression(), !1791)
  %55 = load i16, ptr %54, align 2, !dbg !1793
  %56 = add i16 %55, -1, !dbg !1809
  %57 = icmp ult i16 %56, 350, !dbg !1809
    #dbg_value(i1 %57, !1683, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1791)
  br i1 %57, label %69, label %58, !dbg !1810, !llvm.loop !1796

58:                                               ; preds = %53
    #dbg_value(ptr %34, !1681, !DIExpression(), !1791)
    #dbg_value(i64 5, !1682, !DIExpression(), !1791)
    #dbg_value(i32 0, !1683, !DIExpression(), !1791)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 3690, !dbg !1811
    #dbg_value(ptr %59, !1681, !DIExpression(), !1791)
  %60 = load i16, ptr %59, align 2, !dbg !1793
  %61 = add i16 %60, -1, !dbg !1812
  %62 = icmp ult i16 %61, 350, !dbg !1812
    #dbg_value(i1 %62, !1683, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1791)
  br i1 %62, label %69, label %63, !dbg !1813, !llvm.loop !1796

63:                                               ; preds = %58
    #dbg_value(ptr %34, !1681, !DIExpression(), !1791)
    #dbg_value(i64 6, !1682, !DIExpression(), !1791)
    #dbg_value(i32 0, !1683, !DIExpression(), !1791)
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3692, !dbg !1814
    #dbg_value(ptr %64, !1681, !DIExpression(), !1791)
  %65 = load i16, ptr %64, align 2, !dbg !1793
  %66 = add i16 %65, -1, !dbg !1815
  %67 = icmp ult i16 %66, 350, !dbg !1815
    #dbg_value(i1 %67, !1683, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1791)
  %68 = select i1 %67, i32 6, i32 7, !dbg !1816
  br label %69, !dbg !1816, !llvm.loop !1796

69:                                               ; preds = %63, %58, %53, %48, %43, %38, %27
  %70 = phi i32 [ 0, %27 ], [ 1, %38 ], [ 2, %43 ], [ 3, %48 ], [ 4, %53 ], [ 5, %58 ], [ %68, %63 ], !dbg !1817
  store i32 %70, ptr %30, align 4, !dbg !1817
    #dbg_assign(i1 poison, !1698, !DIExpression(), !1751, ptr %11, !DIExpression(), !1748)
    #dbg_value(ptr %21, !1694, !DIExpression(), !1748)
    #dbg_value(i32 %70, !1695, !DIExpression(), !1748)
    #dbg_value(i32 1, !1696, !DIExpression(), !1748)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1818
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1819
  %71 = add nuw nsw i32 %70, 1, !dbg !1820
  %72 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.32, i32 noundef %71) #9, !dbg !1821
    #dbg_value(ptr addrspace(271) poison, !1699, !DIExpression(), !1748)
  call void @Flash_FindLabel(ptr noundef nonnull %29, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #9, !dbg !1822
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %29, ptr noundef nonnull %10, ptr noundef nonnull @.str.9) #9, !dbg !1823
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1824
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1824
  %73 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #9, !dbg !1825
  br label %143, !dbg !1826

74:                                               ; preds = %20
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !1827
    #dbg_value(ptr %75, !914, !DIExpression(), !1828)
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 3260, !dbg !1830
    #dbg_value(ptr %75, !904, !DIExpression(), !1831)
  %77 = load i32, ptr %75, align 4, !dbg !1833, !noalias !1834
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !1837
  %79 = load i32, ptr %78, align 4, !dbg !1837, !noalias !1834
  %80 = add nsw i32 %79, %77, !dbg !1838
  %81 = sext i32 %80 to i64, !dbg !1839
  %82 = getelementptr inbounds %struct.ZSaveRec, ptr %76, i64 %81, !dbg !1839
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %16, ptr noundef nonnull readonly align 4 dereferenceable(28) %82, i64 28, i1 false), !dbg !1840
    #dbg_assign(i1 poison, !1717, !DIExpression(), !1841, ptr %16, !DIExpression(), !1761)
  %83 = getelementptr inbounds nuw i8, ptr %16, i64 24, !dbg !1842
  %84 = load i32, ptr %83, align 4, !dbg !1842
  %85 = getelementptr inbounds nuw i8, ptr %16, i64 20, !dbg !1843
  %86 = load i16, ptr %85, align 4, !dbg !1843
  %87 = zext i16 %86 to i32, !dbg !1844
  call void @PassWin_OpenEx(ptr noundef nonnull %16, i32 noundef %84, i32 noundef %87) #9, !dbg !1845
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !1846
  store i32 4, ptr %88, align 4, !dbg !1847
  %89 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #9, !dbg !1848
  br label %143, !dbg !1849

90:                                               ; preds = %20
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !1850
  store i32 5, ptr %91, align 4, !dbg !1851
  call void @Dialog_SetMsg(i32 noundef 2) #9, !dbg !1852
  call void @Dialog_Start(i32 noundef 0) #9, !dbg !1853
  call void @Dialog_SetCursor(i32 noundef 1) #9, !dbg !1854
  call void @Dialog_SetChoices(i32 noundef 1) #9, !dbg !1855
  %92 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #9, !dbg !1856
  br label %143, !dbg !1857

93:                                               ; preds = %1
  %94 = and i32 %17, 1024, !dbg !1858
  %95 = icmp eq i32 %94, 0, !dbg !1859
  br i1 %95, label %100, label %96, !dbg !1860

96:                                               ; preds = %93
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1861
  tail call void @Flash_GotoLabel(ptr noundef nonnull %97, ptr noundef nonnull @.str.34, i32 noundef 1) #9, !dbg !1863
  tail call void @MsgWin_Open() #9, !dbg !1864
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !1865
  store i32 0, ptr %98, align 4, !dbg !1866
  %99 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #9, !dbg !1867
  br label %143, !dbg !1868

100:                                              ; preds = %93
  %101 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1869
  %102 = and i32 %101, 8, !dbg !1870
  %103 = icmp eq i32 %102, 0, !dbg !1871
  br i1 %103, label %122, label %104, !dbg !1872

104:                                              ; preds = %100
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1873
    #dbg_value(ptr addrspace(271) poison, !1721, !DIExpression(), !1874)
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 3240, !dbg !1875
  %107 = load i32, ptr %106, align 4, !dbg !1875
    #dbg_assign(i1 poison, !1055, !DIExpression(), !1746, ptr %9, !DIExpression(), !1744)
    #dbg_value(ptr %105, !1052, !DIExpression(), !1744)
    #dbg_value(i32 %107, !1053, !DIExpression(), !1744)
    #dbg_value(i32 0, !1054, !DIExpression(), !1744)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1876
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1877
  %108 = add nsw i32 %107, 1, !dbg !1878
  %109 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.18, i32 noundef %108) #9, !dbg !1879
  call void @Flash_FindLabel(ptr noundef nonnull %105, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #9, !dbg !1880
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %105, ptr noundef nonnull %8, ptr noundef nonnull @.str.10) #9, !dbg !1881
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1882
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1882
  %110 = load i32, ptr %106, align 4, !dbg !1883
  %111 = add nsw i32 %110, -1, !dbg !1884
  store i32 %111, ptr %106, align 4, !dbg !1885
    #dbg_value(ptr addrspace(271) poison, !1725, !DIExpression(), !1874)
    #dbg_value(ptr %106, !1619, !DIExpression(), !1886)
    #dbg_value(i32 2, !1620, !DIExpression(), !1886)
  %112 = icmp slt i32 %110, 1, !dbg !1888
  br i1 %112, label %115, label %113, !dbg !1889

113:                                              ; preds = %104
  %114 = icmp samesign ugt i32 %110, 3, !dbg !1890
  br i1 %114, label %115, label %118, !dbg !1891

115:                                              ; preds = %113, %104
  %116 = phi i32 [ 2, %104 ], [ 0, %113 ]
  store i32 %116, ptr %106, align 4, !dbg !1892
  %117 = or disjoint i32 %116, 1, !dbg !1893
  br label %118, !dbg !1894

118:                                              ; preds = %113, %115
  %119 = phi i32 [ %110, %113 ], [ %117, %115 ], !dbg !1895
    #dbg_assign(i1 poison, !1055, !DIExpression(), !1742, ptr %7, !DIExpression(), !1740)
    #dbg_value(ptr %105, !1052, !DIExpression(), !1740)
    #dbg_value(i32 %119, !1053, !DIExpression(), !1740)
    #dbg_value(i32 1, !1054, !DIExpression(), !1740)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1896
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1897
  %120 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.18, i32 noundef %119) #9, !dbg !1898
  call void @Flash_FindLabel(ptr noundef nonnull %105, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #9, !dbg !1899
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %105, ptr noundef nonnull %6, ptr noundef nonnull @.str.9) #9, !dbg !1900
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1901
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1901
  %121 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #9, !dbg !1902
  br label %143, !dbg !1903

122:                                              ; preds = %100
  %123 = and i32 %101, 4, !dbg !1904
  %124 = icmp eq i32 %123, 0, !dbg !1905
  br i1 %124, label %143, label %125, !dbg !1906

125:                                              ; preds = %122
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1907
    #dbg_value(ptr addrspace(271) poison, !1727, !DIExpression(), !1908)
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 3240, !dbg !1909
  %128 = load i32, ptr %127, align 4, !dbg !1909
    #dbg_assign(i1 poison, !1055, !DIExpression(), !1738, ptr %5, !DIExpression(), !1736)
    #dbg_value(ptr %126, !1052, !DIExpression(), !1736)
    #dbg_value(i32 %128, !1053, !DIExpression(), !1736)
    #dbg_value(i32 0, !1054, !DIExpression(), !1736)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1910
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1911
  %129 = add nsw i32 %128, 1, !dbg !1912
  %130 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.18, i32 noundef %129) #9, !dbg !1913
  call void @Flash_FindLabel(ptr noundef nonnull %126, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #9, !dbg !1914
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %126, ptr noundef nonnull %4, ptr noundef nonnull @.str.10) #9, !dbg !1915
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1916
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1916
  %131 = load i32, ptr %127, align 4, !dbg !1917
  %132 = add nsw i32 %131, 1, !dbg !1918
  store i32 %132, ptr %127, align 4, !dbg !1919
    #dbg_value(ptr addrspace(271) poison, !1730, !DIExpression(), !1908)
    #dbg_value(ptr %127, !1619, !DIExpression(), !1920)
    #dbg_value(i32 2, !1620, !DIExpression(), !1920)
  %133 = icmp slt i32 %131, -1, !dbg !1922
  br i1 %133, label %136, label %134, !dbg !1923

134:                                              ; preds = %125
  %135 = icmp sgt i32 %131, 1, !dbg !1924
  br i1 %135, label %136, label %138, !dbg !1925

136:                                              ; preds = %134, %125
  %137 = phi i32 [ 2, %125 ], [ 0, %134 ]
  store i32 %137, ptr %127, align 4, !dbg !1926
  br label %138, !dbg !1927

138:                                              ; preds = %134, %136
  %139 = phi i32 [ %132, %134 ], [ %137, %136 ], !dbg !1928
    #dbg_assign(i1 poison, !1055, !DIExpression(), !1734, ptr %3, !DIExpression(), !1732)
    #dbg_value(ptr %126, !1052, !DIExpression(), !1732)
    #dbg_value(i32 %139, !1053, !DIExpression(), !1732)
    #dbg_value(i32 1, !1054, !DIExpression(), !1732)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1929
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1930
  %140 = add nuw nsw i32 %139, 1, !dbg !1931
  %141 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.18, i32 noundef %140) #9, !dbg !1932
  call void @Flash_FindLabel(ptr noundef nonnull %126, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !1933
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %126, ptr noundef nonnull %2, ptr noundef nonnull @.str.9) #9, !dbg !1934
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1935
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1935
  %142 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #9, !dbg !1936
  br label %143, !dbg !1937

143:                                              ; preds = %69, %74, %90, %20, %96, %122, %138, %118
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #10, !dbg !1938
  ret void, !dbg !1939
}

; Function Attrs: noimplicitfloat
declare !dbg !1940 dso_local void @PassWin_OpenEx(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1944 dso_local void @Dialog_SetMsg(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1947 dso_local void @Dialog_Start(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1948 dso_local void @Dialog_SetCursor(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1949 dso_local void @Dialog_SetChoices(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1950 dso_local void @MsgWin_Open() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @DcList_WrapItemCursor(ptr noundef captures(none) %0) local_unnamed_addr #5 !dbg !1951 {
    #dbg_value(ptr %0, !1953, !DIExpression(), !1955)
    #dbg_value(i32 7, !1954, !DIExpression(), !1955)
  %2 = load i32, ptr %0, align 4, !dbg !1956
  %3 = icmp slt i32 %2, 0, !dbg !1958
  br i1 %3, label %6, label %4, !dbg !1959

4:                                                ; preds = %1
  %5 = icmp samesign ugt i32 %2, 7, !dbg !1960
  br i1 %5, label %6, label %8, !dbg !1962

6:                                                ; preds = %4, %1
  %7 = phi i32 [ 7, %1 ], [ 0, %4 ]
  store i32 %7, ptr %0, align 4, !dbg !1963
  br label %8, !dbg !1964

8:                                                ; preds = %6, %4
  ret void, !dbg !1964
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @DcList_IsRowSkipped(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !1965 {
    #dbg_value(ptr %0, !1967, !DIExpression(), !1970)
    #dbg_value(i32 %1, !1968, !DIExpression(), !1970)
    #dbg_value(i32 0, !1969, !DIExpression(), !1970)
  %3 = sext i32 %1 to i64, !dbg !1971
  %4 = getelementptr inbounds i16, ptr %0, i64 %3, !dbg !1972
    #dbg_value(ptr %4, !1967, !DIExpression(), !1970)
  %5 = load i16, ptr %4, align 2, !dbg !1973
  %6 = add i16 %5, -351, !dbg !1975
  %7 = icmp ult i16 %6, -350, !dbg !1975
  %8 = icmp ne i32 %1, 7, !dbg !1976
  %9 = and i1 %8, %7, !dbg !1976
  %10 = zext i1 %9 to i32, !dbg !1976
    #dbg_value(i32 %10, !1969, !DIExpression(), !1970)
  ret i32 %10, !dbg !1977
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_DrawNames(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1978 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !1985
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1986
    #dbg_assign(i1 poison, !1982, !DIExpression(), !1986, ptr %4, !DIExpression(), !1987)
  %5 = alloca %struct.MFlashUv, align 4, !DIAssignID !1988
    #dbg_assign(i1 poison, !1983, !DIExpression(), !1988, ptr %5, !DIExpression(), !1987)
    #dbg_value(ptr %0, !1980, !DIExpression(), !1987)
    #dbg_value(i32 %1, !1981, !DIExpression(), !1987)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1989
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1990
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !1991
    #dbg_value(ptr addrspace(271) poison, !1984, !DIExpression(), !1987)
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef null, ptr noundef nonnull @.str.30, ptr noundef nonnull %4) #9, !dbg !1992
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 1720, !dbg !1993
  call void @TextBox_AttachLine(ptr noundef nonnull %6, ptr noundef nonnull %4, i32 noundef 0, i32 noundef 0, i32 noundef %1, ptr noundef nonnull %7) #9, !dbg !1994
  store i32 0, ptr %5, align 4, !dbg !1995, !DIAssignID !1996
    #dbg_assign(i32 0, !1983, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1996, ptr %5, !DIExpression(), !1987)
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1997
  store i32 0, ptr %8, align 4, !dbg !1998, !DIAssignID !1999
    #dbg_assign(i32 0, !1983, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1999, ptr %8, !DIExpression(), !1987)
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2000
  store i32 256, ptr %9, align 4, !dbg !2001, !DIAssignID !2002
    #dbg_assign(i32 256, !1983, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2002, ptr %9, !DIExpression(), !1987)
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2003
  store i32 32, ptr %10, align 4, !dbg !2004, !DIAssignID !2005
    #dbg_assign(i32 32, !1983, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2005, ptr %10, !DIExpression(), !1987)
    #dbg_assign(i1 poison, !2006, !DIExpression(), !1985, ptr %3, !DIExpression(), !2015)
    #dbg_value(ptr %6, !2011, !DIExpression(), !2015)
    #dbg_value(ptr null, !2012, !DIExpression(), !2015)
    #dbg_value(ptr @.str.26, !2013, !DIExpression(), !2015)
    #dbg_value(ptr %5, !2014, !DIExpression(), !2015)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2017
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef null, ptr noundef nonnull @.str.26, ptr noundef nonnull %3) #9, !dbg !2018
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %3, ptr noundef nonnull %5) #9, !dbg !2019
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2020
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef null, ptr noundef nonnull @.str.31, ptr noundef nonnull %4) #9, !dbg !2021
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 1860, !dbg !2022
  call void @TextBox_AttachLine(ptr noundef nonnull %6, ptr noundef nonnull %4, i32 noundef 0, i32 noundef 0, i32 noundef %1, ptr noundef nonnull %11) #9, !dbg !2023
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2024
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2024
  ret void, !dbg !2025
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_LightItemRow(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2026 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !2034
    #dbg_assign(i1 poison, !2031, !DIExpression(), !2034, ptr %4, !DIExpression(), !2035)
  %5 = alloca [256 x i8], align 16, !DIAssignID !2036
    #dbg_assign(i1 poison, !2032, !DIExpression(), !2036, ptr %5, !DIExpression(), !2035)
    #dbg_value(ptr %0, !2028, !DIExpression(), !2035)
    #dbg_value(i32 %1, !2029, !DIExpression(), !2035)
    #dbg_value(i32 %2, !2030, !DIExpression(), !2035)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2037
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2038
  %6 = add nsw i32 %1, 1, !dbg !2039
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.32, i32 noundef %6) #9, !dbg !2040
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2041
    #dbg_value(ptr addrspace(271) poison, !2033, !DIExpression(), !2035)
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #9, !dbg !2042
  %9 = icmp eq i32 %2, 0, !dbg !2043
  %10 = select i1 %9, ptr @.str.10, ptr @.str.9
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %10) #9, !dbg !2045
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2046
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2046
  ret void, !dbg !2047
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_DrawItems(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2048 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !2071
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !2072
  %5 = alloca %struct.MFlashRef, align 4, !DIAssignID !2073
    #dbg_assign(i1 poison, !2055, !DIExpression(), !2073, ptr %5, !DIExpression(), !2074)
  %6 = alloca %struct.MFlashUv, align 4, !DIAssignID !2075
    #dbg_assign(i1 poison, !2056, !DIExpression(), !2075, ptr %6, !DIExpression(), !2074)
  %7 = alloca [256 x i8], align 16, !DIAssignID !2076
    #dbg_assign(i1 poison, !2057, !DIExpression(), !2076, ptr %7, !DIExpression(), !2074)
    #dbg_value(ptr %0, !2052, !DIExpression(), !2074)
    #dbg_value(i32 %1, !2053, !DIExpression(), !2074)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2077
    #dbg_value(ptr addrspace(271) poison, !2054, !DIExpression(), !2074)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2078
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2079
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !2080
    #dbg_value(i32 0, !2058, !DIExpression(), !2074)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3680
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3712
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2020
  %12 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %14 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %15 = zext i32 %1 to i64, !dbg !2081
  br label %16, !dbg !2081

16:                                               ; preds = %2, %65
  %17 = phi i64 [ 0, %2 ], [ %26, %65 ]
    #dbg_value(i64 %17, !2058, !DIExpression(), !2074)
  %18 = getelementptr inbounds nuw i16, ptr %9, i64 %17, !dbg !2082
  %19 = load i16, ptr %18, align 2, !dbg !2083
    #dbg_value(i16 %19, !2059, !DIExpression(), !2084)
  %20 = load ptr addrspace(271), ptr %10, align 4, !dbg !2085
  %21 = zext i16 %19 to i32, !dbg !2086
  %22 = add nsw i32 %21, -1, !dbg !2087
  %23 = getelementptr inbounds %struct.ZItemEntry, ptr addrspace(271) %20, i32 %22, !dbg !2088
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 3, !dbg !2089
  %25 = load i8, ptr addrspace(271) %24, align 1, !dbg !2090
    #dbg_value(i8 %25, !2062, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2084)
  %26 = add nuw nsw i64 %17, 1, !dbg !2091
  %27 = trunc nuw nsw i64 %26 to i32, !dbg !2092
  %28 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.32, i32 noundef %27) #9, !dbg !2092
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.35, ptr noundef nonnull %5) #9, !dbg !2093
  %29 = icmp eq i16 %19, 0, !dbg !2094
  br i1 %29, label %56, label %30, !dbg !2096

30:                                               ; preds = %16
  %31 = getelementptr inbounds nuw %struct.MTextBox, ptr %11, i64 %17, !dbg !2097
  call void @TextBox_AttachLine(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef 0, i32 noundef 0, i32 noundef %22, ptr noundef nonnull %31) #9, !dbg !2099
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.36, ptr noundef nonnull %5) #9, !dbg !2100
  %32 = icmp eq i64 %17, %15, !dbg !2101
  %33 = zext i1 %32 to i32
  call void @Flash_ClipSetFlags(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef 2, i32 noundef %33) #9, !dbg !2103
  store i32 64, ptr %6, align 4, !dbg !2104, !DIAssignID !2105
    #dbg_assign(i32 64, !2056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2105, ptr %6, !DIExpression(), !2074)
  store i32 0, ptr %12, align 4, !dbg !2106, !DIAssignID !2107
    #dbg_assign(i32 0, !2056, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2107, ptr %12, !DIExpression(), !2074)
  store i32 128, ptr %13, align 4, !dbg !2108, !DIAssignID !2109
    #dbg_assign(i32 128, !2056, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2109, ptr %13, !DIExpression(), !2074)
  store i32 64, ptr %14, align 4, !dbg !2110, !DIAssignID !2111
    #dbg_assign(i32 64, !2056, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2111, ptr %14, !DIExpression(), !2074)
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.36, ptr noundef nonnull %5) #9, !dbg !2112
  call void @Flash_ClipSetUv(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !2113
  %34 = icmp eq i8 %25, 0, !dbg !2114
  br i1 %34, label %48, label %35, !dbg !2115

35:                                               ; preds = %30
  %36 = load ptr addrspace(271), ptr %10, align 4, !dbg !2116
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !2117
  %38 = call i32 @ItemTbl_GetClass(i32 noundef %22, ptr noundef %37) #9, !dbg !2118
    #dbg_value(i32 %38, !2063, !DIExpression(), !2119)
  %39 = load ptr addrspace(271), ptr %10, align 4, !dbg !2120
  %40 = getelementptr inbounds %struct.ZItemEntry, ptr addrspace(271) %39, i32 %22, !dbg !2121
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 3, !dbg !2122
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !2122
  %43 = zext i8 %42 to i32, !dbg !2121
    #dbg_value(i32 %43, !2069, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2119)
    #dbg_value(ptr %6, !2070, !DIExpression(), !2119)
    #dbg_value(ptr %6, !2123, !DIExpression(), !2132)
    #dbg_value(i32 %43, !2128, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2132)
    #dbg_value(i32 %38, !2129, !DIExpression(), !2132)
    #dbg_value(i32 32, !2130, !DIExpression(), !2132)
    #dbg_value(i32 42, !2131, !DIExpression(), !2132)
  %44 = shl nuw nsw i32 %43, 5, !dbg !2134
  %45 = add nsw i32 %44, -32, !dbg !2134
  store i32 %45, ptr %6, align 4, !dbg !2135, !DIAssignID !2136
    #dbg_assign(i32 %45, !2056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2136, ptr %6, !DIExpression(), !2074)
  %46 = mul nsw i32 %38, 42, !dbg !2137
  store i32 %46, ptr %12, align 4, !dbg !2138, !DIAssignID !2139
    #dbg_assign(i32 %46, !2056, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2139, ptr %12, !DIExpression(), !2074)
  store i32 %44, ptr %13, align 4, !dbg !2140, !DIAssignID !2141
    #dbg_assign(i32 %44, !2056, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2141, ptr %13, !DIExpression(), !2074)
  %47 = add nsw i32 %46, 42, !dbg !2142
  store i32 %47, ptr %14, align 4, !dbg !2143, !DIAssignID !2144
    #dbg_assign(i32 %47, !2056, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2144, ptr %14, !DIExpression(), !2074)
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2072, ptr %4, !DIExpression(), !2145)
    #dbg_value(ptr %8, !2011, !DIExpression(), !2145)
    #dbg_value(ptr %7, !2012, !DIExpression(), !2145)
    #dbg_value(ptr @.str.37, !2013, !DIExpression(), !2145)
    #dbg_value(ptr %6, !2014, !DIExpression(), !2145)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2147
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.37, ptr noundef nonnull %4) #9, !dbg !2148
  call void @Flash_ClipSetUv(ptr noundef nonnull %8, ptr noundef nonnull %4, ptr noundef nonnull %6) #9, !dbg !2149
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2150
  br label %48, !dbg !2151

48:                                               ; preds = %30, %35
  %49 = phi i32 [ 1, %35 ], [ 0, %30 ]
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.37, ptr noundef nonnull %5) #9, !dbg !2152
  call void @Flash_ClipSetFlags(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef 2, i32 noundef %49) #9, !dbg !2152
  %50 = load ptr addrspace(271), ptr %10, align 4, !dbg !2153
  %51 = getelementptr inbounds %struct.ZItemEntry, ptr addrspace(271) %50, i32 %22, !dbg !2154
  %52 = load i8, ptr addrspace(271) %51, align 1, !dbg !2155
  %53 = zext i8 %52 to i32, !dbg !2154
  %54 = shl nuw nsw i32 %53, 6, !dbg !2156
  store i32 %54, ptr %6, align 4, !dbg !2157, !DIAssignID !2158
    #dbg_assign(i32 %54, !2056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2158, ptr %6, !DIExpression(), !2074)
  store i32 0, ptr %12, align 4, !dbg !2159, !DIAssignID !2160
    #dbg_assign(i32 0, !2056, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2160, ptr %12, !DIExpression(), !2074)
  %55 = add nuw nsw i32 %54, 64, !dbg !2161
  store i32 %55, ptr %13, align 4, !dbg !2162, !DIAssignID !2163
    #dbg_assign(i32 %55, !2056, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2163, ptr %13, !DIExpression(), !2074)
  store i32 64, ptr %14, align 4, !dbg !2164, !DIAssignID !2165
    #dbg_assign(i32 64, !2056, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2165, ptr %14, !DIExpression(), !2074)
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2071, ptr %3, !DIExpression(), !2166)
    #dbg_value(ptr %8, !2011, !DIExpression(), !2166)
    #dbg_value(ptr %7, !2012, !DIExpression(), !2166)
    #dbg_value(ptr @.str.38, !2013, !DIExpression(), !2166)
    #dbg_value(ptr %6, !2014, !DIExpression(), !2166)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2168
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.38, ptr noundef nonnull %3) #9, !dbg !2169
  call void @Flash_ClipSetUv(ptr noundef nonnull %8, ptr noundef nonnull %3, ptr noundef nonnull %6) #9, !dbg !2170
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2171
  br label %59, !dbg !2172

56:                                               ; preds = %16
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.36, ptr noundef nonnull %5) #9, !dbg !2100
  %57 = icmp eq i64 %17, %15, !dbg !2173
  %58 = zext i1 %57 to i32
  call void @Flash_ClipSetFlags(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef 2, i32 noundef %58) #9, !dbg !2103
  store i32 64, ptr %6, align 4, !dbg !2174, !DIAssignID !2105
    #dbg_assign(i32 64, !2056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2105, ptr %6, !DIExpression(), !2074)
  store i32 0, ptr %12, align 4, !dbg !2175, !DIAssignID !2107
    #dbg_assign(i32 0, !2056, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2107, ptr %12, !DIExpression(), !2074)
  store i32 128, ptr %13, align 4, !dbg !2176, !DIAssignID !2109
    #dbg_assign(i32 128, !2056, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2109, ptr %13, !DIExpression(), !2074)
  store i32 64, ptr %14, align 4, !dbg !2177, !DIAssignID !2111
    #dbg_assign(i32 64, !2056, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2111, ptr %14, !DIExpression(), !2074)
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.36, ptr noundef nonnull %5) #9, !dbg !2112
  call void @Flash_ClipSetUv(ptr noundef nonnull %8, ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !2113
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.37, ptr noundef nonnull %5) #9, !dbg !2178
  call void @Flash_ClipSetFlags(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef 2, i32 noundef 0) #9, !dbg !2180
  br label %59

59:                                               ; preds = %56, %48
  %60 = phi i32 [ 0, %56 ], [ 1, %48 ]
  %61 = phi i32 [ 5, %56 ], [ 1, %48 ]
  %62 = phi i32 [ 3, %56 ], [ 0, %48 ]
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.38, ptr noundef nonnull %5) #9, !dbg !2181
  call void @Flash_ClipSetFlags(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef 2, i32 noundef %60) #9, !dbg !2181
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.39, ptr noundef nonnull %5) #9, !dbg !2181
  call void @Flash_ClipSetTex(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef %61) #9, !dbg !2181
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.40, ptr noundef nonnull %5) #9, !dbg !2181
  call void @Flash_ClipSetTex(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef %62) #9, !dbg !2181
  %63 = icmp eq i64 %17, 7, !dbg !2182
  br i1 %63, label %64, label %65, !dbg !2184

64:                                               ; preds = %59
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.39, ptr noundef nonnull %5) #9, !dbg !2185
  call void @Flash_ClipSetTex(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef 4) #9, !dbg !2187
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef nonnull @.str.40, ptr noundef nonnull %5) #9, !dbg !2188
  call void @Flash_ClipSetTex(ptr noundef nonnull %8, ptr noundef nonnull %5, i32 noundef 3) #9, !dbg !2189
    #dbg_value(i64 %26, !2058, !DIExpression(), !2074)
  br label %67, !dbg !2190

65:                                               ; preds = %59
    #dbg_value(i64 %26, !2058, !DIExpression(), !2074)
  %66 = icmp eq i64 %26, 8, !dbg !2191
  br i1 %66, label %67, label %16, !dbg !2190, !llvm.loop !2192

67:                                               ; preds = %65, %64
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !2195
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2195
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2195
  ret void, !dbg !2196
}

; Function Attrs: noimplicitfloat
declare !dbg !2197 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2200 dso_local i32 @ItemTbl_GetClass(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_DrawLimitNums(ptr noundef %0) local_unnamed_addr #0 !dbg !2203 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !2208
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !2209
  %4 = alloca %struct.MFlashUv, align 4, !DIAssignID !2210
    #dbg_assign(i1 poison, !2206, !DIExpression(), !2210, ptr %4, !DIExpression(), !2211)
    #dbg_value(ptr %0, !2205, !DIExpression(), !2211)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2212
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2213
    #dbg_value(ptr addrspace(271) poison, !2207, !DIExpression(), !2211)
    #dbg_value(ptr %4, !2123, !DIExpression(), !2214)
    #dbg_value(i32 2, !2128, !DIExpression(), !2214)
    #dbg_value(i32 2, !2129, !DIExpression(), !2214)
    #dbg_value(i32 64, !2130, !DIExpression(), !2214)
    #dbg_value(i32 64, !2131, !DIExpression(), !2214)
  store i32 128, ptr %4, align 4, !dbg !2216, !DIAssignID !2217
    #dbg_assign(i32 128, !2206, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2217, ptr %4, !DIExpression(), !2211)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2218
  store i32 128, ptr %6, align 4, !dbg !2219, !DIAssignID !2220
    #dbg_assign(i32 128, !2206, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2220, ptr %6, !DIExpression(), !2211)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2221
  store i32 192, ptr %7, align 4, !dbg !2222, !DIAssignID !2223
    #dbg_assign(i32 192, !2206, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2223, ptr %7, !DIExpression(), !2211)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2224
  store i32 192, ptr %8, align 4, !dbg !2225, !DIAssignID !2226
    #dbg_assign(i32 192, !2206, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2226, ptr %8, !DIExpression(), !2211)
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2209, ptr %3, !DIExpression(), !2227)
    #dbg_value(ptr %5, !2011, !DIExpression(), !2227)
    #dbg_value(ptr null, !2012, !DIExpression(), !2227)
    #dbg_value(ptr @.str.41, !2013, !DIExpression(), !2227)
    #dbg_value(ptr %4, !2014, !DIExpression(), !2227)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2229
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef null, ptr noundef nonnull @.str.41, ptr noundef nonnull %3) #9, !dbg !2230
  call void @Flash_ClipSetUv(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !2231
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2232
    #dbg_value(ptr %4, !2123, !DIExpression(), !2233)
    #dbg_value(i32 2, !2128, !DIExpression(), !2233)
    #dbg_value(i32 2, !2129, !DIExpression(), !2233)
    #dbg_value(i32 32, !2130, !DIExpression(), !2233)
    #dbg_value(i32 32, !2131, !DIExpression(), !2233)
  store i32 64, ptr %4, align 4, !dbg !2235, !DIAssignID !2236
    #dbg_assign(i32 64, !2206, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2236, ptr %4, !DIExpression(), !2211)
  store i32 64, ptr %6, align 4, !dbg !2237, !DIAssignID !2238
    #dbg_assign(i32 64, !2206, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2238, ptr %6, !DIExpression(), !2211)
  store i32 96, ptr %7, align 4, !dbg !2239, !DIAssignID !2240
    #dbg_assign(i32 96, !2206, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2240, ptr %7, !DIExpression(), !2211)
  store i32 96, ptr %8, align 4, !dbg !2241, !DIAssignID !2242
    #dbg_assign(i32 96, !2206, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2242, ptr %8, !DIExpression(), !2211)
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2208, ptr %2, !DIExpression(), !2243)
    #dbg_value(ptr %5, !2011, !DIExpression(), !2243)
    #dbg_value(ptr null, !2012, !DIExpression(), !2243)
    #dbg_value(ptr @.str.42, !2013, !DIExpression(), !2243)
    #dbg_value(ptr %4, !2014, !DIExpression(), !2243)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2245
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef null, ptr noundef nonnull @.str.42, ptr noundef nonnull %2) #9, !dbg !2246
  call void @Flash_ClipSetUv(ptr noundef nonnull %5, ptr noundef nonnull %2, ptr noundef nonnull %4) #9, !dbg !2247
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2248
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2249
  ret void, !dbg !2250
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i16 @DcList_GetCursorItem(ptr noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !2251 {
    #dbg_value(ptr %0, !2255, !DIExpression(), !2256)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !2257
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2258
  %4 = load i32, ptr %3, align 4, !dbg !2258
  %5 = sext i32 %4 to i64, !dbg !2259
  %6 = getelementptr inbounds i16, ptr %2, i64 %5, !dbg !2259
  %7 = load i16, ptr %6, align 2, !dbg !2260
  ret i16 %7, !dbg !2261
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_FlashItemRow(ptr noundef %0) local_unnamed_addr #0 !dbg !2262 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !2268
    #dbg_assign(i1 poison, !2265, !DIExpression(), !2268, ptr %2, !DIExpression(), !2269)
  %3 = alloca [256 x i8], align 16, !DIAssignID !2270
    #dbg_assign(i1 poison, !2266, !DIExpression(), !2270, ptr %3, !DIExpression(), !2269)
    #dbg_value(ptr %0, !2264, !DIExpression(), !2269)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2271
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2272
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2273
  %5 = load i32, ptr %4, align 4, !dbg !2273
  %6 = add nsw i32 %5, 1, !dbg !2274
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.32, i32 noundef %6) #9, !dbg !2275
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2276
    #dbg_value(ptr addrspace(271) poison, !2267, !DIExpression(), !2269)
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !2277
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %8, ptr noundef nonnull %2, ptr noundef nonnull @.str.13) #9, !dbg !2278
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2279
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2279
  ret void, !dbg !2280
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_DrawItemPage(ptr noundef %0) local_unnamed_addr #0 !dbg !2281 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !2284
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !2285
  %4 = alloca %struct.MFlashUv, align 4, !DIAssignID !2286
  %5 = alloca %struct.MFlashRef, align 4, !DIAssignID !2287
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !2288
    #dbg_assign(i1 poison, !1982, !DIExpression(), !2288, ptr %6, !DIExpression(), !2289)
  %7 = alloca %struct.MFlashUv, align 4, !DIAssignID !2291
    #dbg_value(ptr %0, !2283, !DIExpression(), !2292)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3704, !dbg !2293
  %9 = load i32, ptr %8, align 4, !dbg !2293
    #dbg_assign(i1 poison, !1983, !DIExpression(), !2291, ptr %7, !DIExpression(), !2289)
    #dbg_value(ptr %0, !1980, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !2289)
    #dbg_value(i32 %9, !1981, !DIExpression(), !2289)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2294
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !2295
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2296
    #dbg_value(ptr addrspace(271) poison, !1984, !DIExpression(), !2289)
  call void @Flash_FindLabel(ptr noundef nonnull %10, ptr noundef null, ptr noundef nonnull @.str.30, ptr noundef nonnull %6) #9, !dbg !2297
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 1740, !dbg !2298
  call void @TextBox_AttachLine(ptr noundef nonnull %10, ptr noundef nonnull %6, i32 noundef 0, i32 noundef 0, i32 noundef %9, ptr noundef nonnull %11) #9, !dbg !2299
  store i32 0, ptr %7, align 4, !dbg !2300, !DIAssignID !2301
    #dbg_assign(i32 0, !1983, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2301, ptr %7, !DIExpression(), !2289)
  %12 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2302
  store i32 0, ptr %12, align 4, !dbg !2303, !DIAssignID !2304
    #dbg_assign(i32 0, !1983, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2304, ptr %12, !DIExpression(), !2289)
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2305
  store i32 256, ptr %13, align 4, !dbg !2306, !DIAssignID !2307
    #dbg_assign(i32 256, !1983, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2307, ptr %13, !DIExpression(), !2289)
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !2308
  store i32 32, ptr %14, align 4, !dbg !2309, !DIAssignID !2310
    #dbg_assign(i32 32, !1983, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2310, ptr %14, !DIExpression(), !2289)
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2287, ptr %5, !DIExpression(), !2311)
    #dbg_value(ptr %10, !2011, !DIExpression(), !2311)
    #dbg_value(ptr null, !2012, !DIExpression(), !2311)
    #dbg_value(ptr @.str.26, !2013, !DIExpression(), !2311)
    #dbg_value(ptr %7, !2014, !DIExpression(), !2311)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2313
  call void @Flash_FindLabel(ptr noundef nonnull %10, ptr noundef null, ptr noundef nonnull @.str.26, ptr noundef nonnull %5) #9, !dbg !2314
  call void @Flash_ClipSetUv(ptr noundef nonnull %10, ptr noundef nonnull %5, ptr noundef nonnull %7) #9, !dbg !2315
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2316
  call void @Flash_FindLabel(ptr noundef nonnull %10, ptr noundef null, ptr noundef nonnull @.str.31, ptr noundef nonnull %6) #9, !dbg !2317
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 1880, !dbg !2318
  call void @TextBox_AttachLine(ptr noundef nonnull %10, ptr noundef nonnull %6, i32 noundef 0, i32 noundef 0, i32 noundef %9, ptr noundef nonnull %15) #9, !dbg !2319
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !2320
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2320
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2321
  %17 = load i32, ptr %16, align 4, !dbg !2321
  call void @DcList_DrawItems(ptr noundef %0, i32 noundef %17) #11, !dbg !2322
    #dbg_assign(i1 poison, !2206, !DIExpression(), !2286, ptr %4, !DIExpression(), !2323)
    #dbg_value(ptr %0, !2205, !DIExpression(), !2323)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2325
    #dbg_value(ptr addrspace(271) poison, !2207, !DIExpression(), !2323)
    #dbg_value(ptr %4, !2123, !DIExpression(), !2326)
    #dbg_value(i32 2, !2128, !DIExpression(), !2326)
    #dbg_value(i32 2, !2129, !DIExpression(), !2326)
    #dbg_value(i32 64, !2130, !DIExpression(), !2326)
    #dbg_value(i32 64, !2131, !DIExpression(), !2326)
  store i32 128, ptr %4, align 4, !dbg !2328, !DIAssignID !2329
    #dbg_assign(i32 128, !2206, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2329, ptr %4, !DIExpression(), !2323)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2330
  store i32 128, ptr %18, align 4, !dbg !2331, !DIAssignID !2332
    #dbg_assign(i32 128, !2206, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2332, ptr %18, !DIExpression(), !2323)
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2333
  store i32 192, ptr %19, align 4, !dbg !2334, !DIAssignID !2335
    #dbg_assign(i32 192, !2206, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2335, ptr %19, !DIExpression(), !2323)
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2336
  store i32 192, ptr %20, align 4, !dbg !2337, !DIAssignID !2338
    #dbg_assign(i32 192, !2206, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2338, ptr %20, !DIExpression(), !2323)
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2285, ptr %3, !DIExpression(), !2339)
    #dbg_value(ptr %10, !2011, !DIExpression(), !2339)
    #dbg_value(ptr null, !2012, !DIExpression(), !2339)
    #dbg_value(ptr @.str.41, !2013, !DIExpression(), !2339)
    #dbg_value(ptr %4, !2014, !DIExpression(), !2339)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2341
  call void @Flash_FindLabel(ptr noundef nonnull %10, ptr noundef null, ptr noundef nonnull @.str.41, ptr noundef nonnull %3) #9, !dbg !2342
  call void @Flash_ClipSetUv(ptr noundef nonnull %10, ptr noundef nonnull %3, ptr noundef nonnull %4) #9, !dbg !2343
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2344
    #dbg_value(ptr %4, !2123, !DIExpression(), !2345)
    #dbg_value(i32 2, !2128, !DIExpression(), !2345)
    #dbg_value(i32 2, !2129, !DIExpression(), !2345)
    #dbg_value(i32 32, !2130, !DIExpression(), !2345)
    #dbg_value(i32 32, !2131, !DIExpression(), !2345)
  store i32 64, ptr %4, align 4, !dbg !2347, !DIAssignID !2348
    #dbg_assign(i32 64, !2206, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2348, ptr %4, !DIExpression(), !2323)
  store i32 64, ptr %18, align 4, !dbg !2349, !DIAssignID !2350
    #dbg_assign(i32 64, !2206, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2350, ptr %18, !DIExpression(), !2323)
  store i32 96, ptr %19, align 4, !dbg !2351, !DIAssignID !2352
    #dbg_assign(i32 96, !2206, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2352, ptr %19, !DIExpression(), !2323)
  store i32 96, ptr %20, align 4, !dbg !2353, !DIAssignID !2354
    #dbg_assign(i32 96, !2206, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2354, ptr %20, !DIExpression(), !2323)
    #dbg_assign(i1 poison, !2006, !DIExpression(), !2284, ptr %2, !DIExpression(), !2355)
    #dbg_value(ptr %10, !2011, !DIExpression(), !2355)
    #dbg_value(ptr null, !2012, !DIExpression(), !2355)
    #dbg_value(ptr @.str.42, !2013, !DIExpression(), !2355)
    #dbg_value(ptr %4, !2014, !DIExpression(), !2355)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2357
  call void @Flash_FindLabel(ptr noundef nonnull %10, ptr noundef null, ptr noundef nonnull @.str.42, ptr noundef nonnull %2) #9, !dbg !2358
  call void @Flash_ClipSetUv(ptr noundef nonnull %10, ptr noundef nonnull %2, ptr noundef nonnull %4) #9, !dbg !2359
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2360
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2361
  ret void, !dbg !2362
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_InputItems(ptr noundef %0) local_unnamed_addr #0 !dbg !2363 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !2366
    #dbg_assign(i1 poison, !2031, !DIExpression(), !2366, ptr %2, !DIExpression(), !2367)
  %3 = alloca [256 x i8], align 16, !DIAssignID !2374
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !2375
    #dbg_assign(i1 poison, !2031, !DIExpression(), !2375, ptr %4, !DIExpression(), !2376)
  %5 = alloca [256 x i8], align 16, !DIAssignID !2378
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !2379
    #dbg_assign(i1 poison, !2031, !DIExpression(), !2379, ptr %6, !DIExpression(), !2380)
  %7 = alloca [256 x i8], align 16, !DIAssignID !2383
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !2384
    #dbg_assign(i1 poison, !2031, !DIExpression(), !2384, ptr %8, !DIExpression(), !2385)
  %9 = alloca [256 x i8], align 16, !DIAssignID !2387
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !2388
    #dbg_assign(i1 poison, !2031, !DIExpression(), !2388, ptr %10, !DIExpression(), !2389)
  %11 = alloca [256 x i8], align 16, !DIAssignID !2392
  %12 = alloca %struct.MFlashRef, align 4, !DIAssignID !2393
    #dbg_assign(i1 poison, !2031, !DIExpression(), !2393, ptr %12, !DIExpression(), !2394)
  %13 = alloca [256 x i8], align 16, !DIAssignID !2396
  %14 = alloca %struct.MFlashRef, align 4, !DIAssignID !2397
    #dbg_assign(i1 poison, !2265, !DIExpression(), !2397, ptr %14, !DIExpression(), !2398)
  %15 = alloca [256 x i8], align 16, !DIAssignID !2401
    #dbg_value(ptr %0, !2365, !DIExpression(), !2402)
  %16 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2403
  %17 = and i32 %16, 512, !dbg !2404
  %18 = icmp eq i32 %17, 0, !dbg !2405
  br i1 %18, label %33, label %19, !dbg !2406

19:                                               ; preds = %1
    #dbg_assign(i1 poison, !2266, !DIExpression(), !2401, ptr %15, !DIExpression(), !2398)
    #dbg_value(ptr %0, !2264, !DIExpression(), !2398)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !2407
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !2408
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2409
  %21 = load i32, ptr %20, align 4, !dbg !2409
  %22 = add nsw i32 %21, 1, !dbg !2410
  %23 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %15, ptr noundef nonnull @.str.32, i32 noundef %22) #9, !dbg !2411
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2412
    #dbg_value(ptr addrspace(271) poison, !2267, !DIExpression(), !2398)
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef null, ptr noundef nonnull %15, ptr noundef nonnull %14) #9, !dbg !2413
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %24, ptr noundef nonnull %14, ptr noundef nonnull @.str.13) #9, !dbg !2414
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !2415
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !2415
    #dbg_value(ptr %0, !2255, !DIExpression(), !2416)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !2419
  %26 = load i32, ptr %20, align 4, !dbg !2420
  %27 = sext i32 %26 to i64, !dbg !2421
  %28 = getelementptr inbounds i16, ptr %25, i64 %27, !dbg !2421
  %29 = load i16, ptr %28, align 2, !dbg !2422
  %30 = icmp eq i16 %29, 0, !dbg !2423
  br i1 %30, label %101, label %31, !dbg !2424

31:                                               ; preds = %19
  call void @ItemHelp_Open() #9, !dbg !2425
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !2427
  store i32 3, ptr %32, align 4, !dbg !2428
  br label %101, !dbg !2429

33:                                               ; preds = %1
  %34 = and i32 %16, 1024, !dbg !2430
  %35 = icmp eq i32 %34, 0, !dbg !2431
  br i1 %35, label %44, label %36, !dbg !2432

36:                                               ; preds = %33
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !2433
  store i32 1, ptr %37, align 4, !dbg !2434
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2435
  tail call void @Flash_GotoLabel(ptr noundef nonnull %38, ptr noundef nonnull @.str.43, i32 noundef 1) #9, !dbg !2436
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2437
  %40 = load i32, ptr %39, align 4, !dbg !2437
    #dbg_assign(i1 poison, !2032, !DIExpression(), !2396, ptr %13, !DIExpression(), !2394)
    #dbg_value(ptr %0, !2028, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !2394)
    #dbg_value(i32 %40, !2029, !DIExpression(), !2394)
    #dbg_value(i32 0, !2030, !DIExpression(), !2394)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !2438
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !2439
  %41 = add nsw i32 %40, 1, !dbg !2440
  %42 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.32, i32 noundef %41) #9, !dbg !2441
    #dbg_value(ptr addrspace(271) poison, !2033, !DIExpression(), !2394)
  call void @Flash_FindLabel(ptr noundef nonnull %38, ptr noundef null, ptr noundef nonnull %13, ptr noundef nonnull %12) #9, !dbg !2442
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %38, ptr noundef nonnull %12, ptr noundef nonnull @.str.10) #9, !dbg !2443
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !2444
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !2444
  store i32 0, ptr %39, align 4, !dbg !2445
    #dbg_assign(i1 poison, !2032, !DIExpression(), !2392, ptr %11, !DIExpression(), !2389)
    #dbg_value(ptr %0, !2028, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !2389)
    #dbg_value(i32 0, !2029, !DIExpression(), !2389)
    #dbg_value(i32 1, !2030, !DIExpression(), !2389)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !2446
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !2447
  %43 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.32, i32 noundef 1) #9, !dbg !2448
    #dbg_value(ptr addrspace(271) poison, !2033, !DIExpression(), !2389)
  call void @Flash_FindLabel(ptr noundef nonnull %38, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #9, !dbg !2449
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %38, ptr noundef nonnull %10, ptr noundef nonnull @.str.9) #9, !dbg !2450
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !2451
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !2451
  br label %101, !dbg !2452

44:                                               ; preds = %33
  %45 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2453
  %46 = and i32 %45, 8, !dbg !2454
  %47 = icmp eq i32 %46, 0, !dbg !2455
  br i1 %47, label %73, label %48, !dbg !2456

48:                                               ; preds = %44
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2457
  %50 = load i32, ptr %49, align 4, !dbg !2457
    #dbg_assign(i1 poison, !2032, !DIExpression(), !2387, ptr %9, !DIExpression(), !2385)
    #dbg_value(ptr %0, !2028, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !2385)
    #dbg_value(i32 %50, !2029, !DIExpression(), !2385)
    #dbg_value(i32 0, !2030, !DIExpression(), !2385)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !2458
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !2459
  %51 = add nsw i32 %50, 1, !dbg !2460
  %52 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.32, i32 noundef %51) #9, !dbg !2461
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2462
    #dbg_value(ptr addrspace(271) poison, !2033, !DIExpression(), !2385)
  call void @Flash_FindLabel(ptr noundef nonnull %53, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #9, !dbg !2463
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %53, ptr noundef nonnull %8, ptr noundef nonnull @.str.10) #9, !dbg !2464
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !2465
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !2465
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 3680
  %55 = load i32, ptr %49, align 4
  br label %56, !dbg !2466

56:                                               ; preds = %56, %48
  %57 = phi i32 [ %62, %56 ], [ %55, %48 ], !dbg !2467
  %58 = add nsw i32 %57, -1, !dbg !2469
    #dbg_value(ptr %49, !1953, !DIExpression(), !2470)
    #dbg_value(i32 7, !1954, !DIExpression(), !2470)
  %59 = icmp slt i32 %57, 1, !dbg !2472
  %60 = icmp samesign ugt i32 %57, 8, !dbg !2473
  %61 = select i1 %60, i32 0, i32 %58, !dbg !2473
  %62 = select i1 %59, i32 7, i32 %61, !dbg !2473
    #dbg_value(ptr %54, !1967, !DIExpression(), !2474)
    #dbg_value(i32 %62, !1968, !DIExpression(), !2474)
    #dbg_value(i32 0, !1969, !DIExpression(), !2474)
  %63 = zext nneg i32 %62 to i64, !dbg !2476
  %64 = getelementptr inbounds nuw i16, ptr %54, i64 %63, !dbg !2477
    #dbg_value(ptr %64, !1967, !DIExpression(), !2474)
  %65 = load i16, ptr %64, align 2, !dbg !2478
  %66 = add i16 %65, -1, !dbg !2479
  %67 = icmp ult i16 %66, 350, !dbg !2479
  %68 = icmp eq i32 %62, 7, !dbg !2480
  %69 = or i1 %68, %67, !dbg !2481
    #dbg_value(i1 %69, !1969, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2474)
  br i1 %69, label %70, label %56, !dbg !2482, !llvm.loop !2483

70:                                               ; preds = %56
  store i32 %62, ptr %49, align 4, !dbg !2485
    #dbg_assign(i1 poison, !2032, !DIExpression(), !2383, ptr %7, !DIExpression(), !2380)
    #dbg_value(ptr %0, !2028, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !2380)
    #dbg_value(i32 %62, !2029, !DIExpression(), !2380)
    #dbg_value(i32 1, !2030, !DIExpression(), !2380)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2486
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !2487
  %71 = add nuw nsw i32 %62, 1, !dbg !2488
  %72 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.32, i32 noundef %71) #9, !dbg !2489
    #dbg_value(ptr addrspace(271) poison, !2033, !DIExpression(), !2380)
  call void @Flash_FindLabel(ptr noundef nonnull %53, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #9, !dbg !2490
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %53, ptr noundef nonnull %6, ptr noundef nonnull @.str.9) #9, !dbg !2491
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !2492
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2492
  br label %101, !dbg !2493

73:                                               ; preds = %44
  %74 = and i32 %45, 4, !dbg !2494
  %75 = icmp eq i32 %74, 0, !dbg !2495
  br i1 %75, label %104, label %76, !dbg !2496

76:                                               ; preds = %73
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2497
  %78 = load i32, ptr %77, align 4, !dbg !2497
    #dbg_assign(i1 poison, !2032, !DIExpression(), !2378, ptr %5, !DIExpression(), !2376)
    #dbg_value(ptr %0, !2028, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !2376)
    #dbg_value(i32 %78, !2029, !DIExpression(), !2376)
    #dbg_value(i32 0, !2030, !DIExpression(), !2376)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2498
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2499
  %79 = add nsw i32 %78, 1, !dbg !2500
  %80 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.32, i32 noundef %79) #9, !dbg !2501
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2502
    #dbg_value(ptr addrspace(271) poison, !2033, !DIExpression(), !2376)
  call void @Flash_FindLabel(ptr noundef nonnull %81, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #9, !dbg !2503
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %81, ptr noundef nonnull %4, ptr noundef nonnull @.str.10) #9, !dbg !2504
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2505
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2505
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 3680
  %83 = load i32, ptr %77, align 4
  br label %84, !dbg !2506

84:                                               ; preds = %84, %76
  %85 = phi i32 [ %90, %84 ], [ %83, %76 ], !dbg !2507
  %86 = add nsw i32 %85, 1, !dbg !2509
    #dbg_value(ptr %77, !1953, !DIExpression(), !2510)
    #dbg_value(i32 7, !1954, !DIExpression(), !2510)
  %87 = icmp slt i32 %85, -1, !dbg !2512
  %88 = icmp sgt i32 %85, 6, !dbg !2513
  %89 = select i1 %88, i32 0, i32 %86, !dbg !2513
  %90 = select i1 %87, i32 7, i32 %89, !dbg !2513
    #dbg_value(ptr %82, !1967, !DIExpression(), !2514)
    #dbg_value(i32 %90, !1968, !DIExpression(), !2514)
    #dbg_value(i32 0, !1969, !DIExpression(), !2514)
  %91 = zext nneg i32 %90 to i64, !dbg !2516
  %92 = getelementptr inbounds nuw i16, ptr %82, i64 %91, !dbg !2517
    #dbg_value(ptr %92, !1967, !DIExpression(), !2514)
  %93 = load i16, ptr %92, align 2, !dbg !2518
  %94 = add i16 %93, -1, !dbg !2519
  %95 = icmp ult i16 %94, 350, !dbg !2519
  %96 = icmp eq i32 %90, 7, !dbg !2520
  %97 = or i1 %96, %95, !dbg !2521
    #dbg_value(i1 %97, !1969, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2514)
  br i1 %97, label %98, label %84, !dbg !2522, !llvm.loop !2523

98:                                               ; preds = %84
  store i32 %90, ptr %77, align 4, !dbg !2525
    #dbg_assign(i1 poison, !2032, !DIExpression(), !2374, ptr %3, !DIExpression(), !2367)
    #dbg_value(ptr %0, !2028, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !2367)
    #dbg_value(i32 %90, !2029, !DIExpression(), !2367)
    #dbg_value(i32 1, !2030, !DIExpression(), !2367)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2526
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2527
  %99 = add nuw nsw i32 %90, 1, !dbg !2528
  %100 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.32, i32 noundef %99) #9, !dbg !2529
    #dbg_value(ptr addrspace(271) poison, !2033, !DIExpression(), !2367)
  call void @Flash_FindLabel(ptr noundef nonnull %81, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !2530
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %81, ptr noundef nonnull %2, ptr noundef nonnull @.str.9) #9, !dbg !2531
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2532
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2532
  br label %101, !dbg !2533

101:                                              ; preds = %19, %31, %70, %98, %36
  %102 = phi i32 [ 2, %36 ], [ 0, %98 ], [ 0, %70 ], [ 1, %31 ], [ 7, %19 ]
  %103 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef %102) #9, !dbg !2534
  br label %104, !dbg !2535

104:                                              ; preds = %101, %73
  ret void, !dbg !2535
}

; Function Attrs: noimplicitfloat
declare !dbg !2536 dso_local void @ItemHelp_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_DrawItemHelp(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2537 {
    #dbg_value(ptr %0, !2539, !DIExpression(), !2541)
    #dbg_value(ptr %0, !2255, !DIExpression(), !2542)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !2544
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2545
  %4 = load i32, ptr %3, align 4, !dbg !2545
  %5 = sext i32 %4 to i64, !dbg !2546
  %6 = getelementptr inbounds i16, ptr %2, i64 %5, !dbg !2546
  %7 = load i16, ptr %6, align 2, !dbg !2547
    #dbg_value(i16 %7, !2540, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !2541)
  %8 = tail call i16 @llvm.umax.i16(i16 %7, i16 1), !dbg !2548
  %9 = zext i16 %8 to i32, !dbg !2548
  %10 = add nsw i32 %9, -1, !dbg !2548
    #dbg_value(i32 %10, !2540, !DIExpression(), !2541)
  tail call void @ItemHelp_Draw(i32 noundef %10) #9, !dbg !2550
  ret void, !dbg !2551
}

; Function Attrs: noimplicitfloat
declare !dbg !2552 dso_local void @ItemHelp_Draw(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_InputItemHelp(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2553 {
    #dbg_value(ptr %0, !2555, !DIExpression(), !2556)
    #dbg_value(ptr %0, !2255, !DIExpression(), !2557)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !2560
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !2561
  %4 = load i32, ptr %3, align 4, !dbg !2561
  %5 = sext i32 %4 to i64, !dbg !2562
  %6 = getelementptr inbounds i16, ptr %2, i64 %5, !dbg !2562
  %7 = load i16, ptr %6, align 2, !dbg !2563
  %8 = icmp eq i16 %7, 0, !dbg !2564
  br i1 %8, label %20, label %9, !dbg !2565

9:                                                ; preds = %1
  %10 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2566
  %11 = and i32 %10, 512, !dbg !2569
  %12 = icmp eq i32 %11, 0, !dbg !2570
  br i1 %12, label %13, label %16, !dbg !2571

13:                                               ; preds = %9
  %14 = and i32 %10, 1024, !dbg !2572
  %15 = icmp eq i32 %14, 0, !dbg !2574
  br i1 %15, label %20, label %16, !dbg !2575

16:                                               ; preds = %13, %9
  %17 = phi i32 [ 1, %9 ], [ 2, %13 ]
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !2576
  store i32 2, ptr %18, align 4, !dbg !2576
  tail call void @ItemHelp_Close() #9, !dbg !2576
  %19 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef %17) #9, !dbg !2576
  br label %20, !dbg !2577

20:                                               ; preds = %16, %13, %1
  ret void, !dbg !2577
}

; Function Attrs: noimplicitfloat
declare !dbg !2578 dso_local void @ItemHelp_Close() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_DrawPassword(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !2579 {
    #dbg_value(ptr %0, !2581, !DIExpression(), !2582)
  tail call void @PassWin_Draw() #9, !dbg !2583
  ret void, !dbg !2584
}

; Function Attrs: noimplicitfloat
declare !dbg !2585 dso_local void @PassWin_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_InputPassword(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !2586 {
    #dbg_value(ptr %0, !2588, !DIExpression(), !2589)
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2590
  %3 = and i32 %2, 1536, !dbg !2592
  %4 = icmp eq i32 %3, 0, !dbg !2592
  br i1 %4, label %8, label %5, !dbg !2592

5:                                                ; preds = %1
  tail call void @PassWin_Close() #9, !dbg !2593
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !2595
  store i32 1, ptr %6, align 4, !dbg !2596
  %7 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #9, !dbg !2597
  br label %8, !dbg !2598

8:                                                ; preds = %1, %5
  ret void, !dbg !2599
}

; Function Attrs: noimplicitfloat
declare !dbg !2600 dso_local void @PassWin_Close() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DcList_DeleteRec(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !2601 {
    #dbg_value(ptr %0, !2603, !DIExpression(), !2605)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !2606
    #dbg_value(ptr %2, !904, !DIExpression(), !2607)
  %3 = load i32, ptr %2, align 4, !dbg !2609
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !2610
  %5 = load i32, ptr %4, align 4, !dbg !2610
  %6 = add nsw i32 %5, %3, !dbg !2611
    #dbg_value(i32 %6, !2604, !DIExpression(), !2605)
    #dbg_value(ptr %2, !904, !DIExpression(), !2612)
  %7 = sext i32 %6 to i64, !dbg !2614
  %8 = getelementptr %struct.ZSaveRec, ptr %0, i64 %7, !dbg !2614
  %9 = getelementptr i8, ptr %8, i64 3284, !dbg !2615
  store i32 -1, ptr %9, align 4, !dbg !2616
  %10 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2617
  %11 = getelementptr %struct.ZSaveRec, ptr addrspace(271) %10, i32 %6, !dbg !2618
  %12 = getelementptr i8, ptr addrspace(271) %11, i32 11608, !dbg !2619
  store i32 -1, ptr addrspace(271) %12, align 4, !dbg !2620
  %13 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2621
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !2622
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2623
  %16 = or i32 %15, 1, !dbg !2624
  store i32 %16, ptr addrspace(271) %14, align 4, !dbg !2625
  ret void, !dbg !2626
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_DrawDialog(ptr noundef readnone captures(none) %0) local_unnamed_addr #0 !dbg !2627 {
    #dbg_value(ptr %0, !2629, !DIExpression(), !2630)
  tail call void @Dialog_Draw(i32 noundef 0) #9, !dbg !2631
  ret void, !dbg !2632
}

; Function Attrs: noimplicitfloat
declare !dbg !2633 dso_local void @Dialog_Draw(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_InputDialog(ptr noundef %0) local_unnamed_addr #0 !dbg !2634 {
    #dbg_value(ptr %0, !2636, !DIExpression(), !2638)
  %2 = tail call i32 @Dialog_IsClosed() #9, !dbg !2639
  %3 = icmp eq i32 %2, 0, !dbg !2641
  br i1 %3, label %15, label %4, !dbg !2642

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3720, !dbg !2643
  %6 = load i32, ptr %5, align 4, !dbg !2645
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !2646
  store i32 %6, ptr %7, align 4, !dbg !2647
  %8 = icmp eq i32 %6, 6, !dbg !2648
  br i1 %8, label %9, label %15, !dbg !2650

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2651
  tail call void @Flash_GotoLabel(ptr noundef nonnull %10, ptr noundef nonnull @.str.34, i32 noundef 1) #9, !dbg !2653
    #dbg_value(ptr %0, !2654, !DIExpression(), !2658)
    #dbg_value(i32 27, !2657, !DIExpression(), !2658)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3208, !dbg !2660
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !2660
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2661
  tail call void @Voice_PlayWithSubtitle(ptr noundef %13, i32 noundef 33688, i32 noundef 27) #9, !dbg !2662
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3232, !dbg !2663
  store i32 27, ptr %14, align 4, !dbg !2664
  tail call void @MsgWin_Open() #9, !dbg !2665
  br label %15, !dbg !2666

15:                                               ; preds = %4, %9, %1
  %16 = tail call i32 @Dialog_Input(i32 noundef 0) #9, !dbg !2667
    #dbg_value(i32 %16, !2637, !DIExpression(), !2638)
  switch i32 %16, label %36 [
    i32 1, label %17
    i32 -2, label %33
  ], !dbg !2668

17:                                               ; preds = %15
    #dbg_value(ptr %0, !2603, !DIExpression(), !2670)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !2673
    #dbg_value(ptr %18, !904, !DIExpression(), !2674)
  %19 = load i32, ptr %18, align 4, !dbg !2676
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !2677
  %21 = load i32, ptr %20, align 4, !dbg !2677
  %22 = add nsw i32 %21, %19, !dbg !2678
    #dbg_value(i32 %22, !2604, !DIExpression(), !2670)
    #dbg_value(ptr %18, !904, !DIExpression(), !2679)
  %23 = sext i32 %22 to i64, !dbg !2681
  %24 = getelementptr %struct.ZSaveRec, ptr %0, i64 %23, !dbg !2681
  %25 = getelementptr i8, ptr %24, i64 3284, !dbg !2682
  store i32 -1, ptr %25, align 4, !dbg !2683
  %26 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2684
  %27 = getelementptr %struct.ZSaveRec, ptr addrspace(271) %26, i32 %22, !dbg !2685
  %28 = getelementptr i8, ptr addrspace(271) %27, i32 11608, !dbg !2686
  store i32 -1, ptr addrspace(271) %28, align 4, !dbg !2687
  %29 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2688
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20, !dbg !2689
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !2690
  %32 = or i32 %31, 1, !dbg !2691
  store i32 %32, ptr addrspace(271) %30, align 4, !dbg !2692
  br label %33, !dbg !2693

33:                                               ; preds = %15, %17
  %34 = phi i32 [ 6, %17 ], [ 1, %15 ]
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 3720, !dbg !2694
  store i32 %34, ptr %35, align 4, !dbg !2694
  tail call void @Dialog_Start(i32 noundef 1) #9, !dbg !2694
  tail call void @Dialog_SetChoices(i32 noundef 0) #9, !dbg !2694
  br label %36, !dbg !2695

36:                                               ; preds = %33, %15
  ret void, !dbg !2695
}

; Function Attrs: noimplicitfloat
declare !dbg !2696 dso_local i32 @Dialog_IsClosed() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2699 dso_local i32 @Dialog_Input(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_InputDeleted(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2700 {
    #dbg_value(ptr %0, !2702, !DIExpression(), !2703)
  %2 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2704
  %3 = and i32 %2, 512, !dbg !2706
  %4 = icmp eq i32 %3, 0, !dbg !2707
  br i1 %4, label %7, label %5, !dbg !2708

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !2709
  store i32 0, ptr %6, align 4, !dbg !2711
  br label %15, !dbg !2712

7:                                                ; preds = %1
  %8 = tail call i32 @Voice_GetStat(i32 noundef 0) #9, !dbg !2714
  %9 = icmp eq i32 %8, 5, !dbg !2715
  br i1 %9, label %10, label %22, !dbg !2716

10:                                               ; preds = %7
  %11 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2717
  %12 = and i32 %11, 512, !dbg !2718
  %13 = icmp eq i32 %12, 0, !dbg !2719
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !2709
  store i32 0, ptr %14, align 4, !dbg !2720
  br i1 %13, label %17, label %15, !dbg !2712

15:                                               ; preds = %5, %10
  %16 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #9, !dbg !2721
  br label %17, !dbg !2723

17:                                               ; preds = %15, %10
    #dbg_value(ptr %0, !2654, !DIExpression(), !2724)
    #dbg_value(i32 26, !2657, !DIExpression(), !2724)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3208, !dbg !2726
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !2726
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2727
  tail call void @Voice_PlayWithSubtitle(ptr noundef %20, i32 noundef 33688, i32 noundef 26) #9, !dbg !2728
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 3232, !dbg !2729
  store i32 26, ptr %21, align 4, !dbg !2730
  br label %22, !dbg !2731

22:                                               ; preds = %17, %7
  ret void, !dbg !2732
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_UpdateFace(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !2733 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !2738
    #dbg_assign(i1 poison, !2736, !DIExpression(), !2738, ptr %2, !DIExpression(), !2739)
    #dbg_value(ptr %0, !2735, !DIExpression(), !2739)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2740
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3716, !dbg !2741
  %4 = load i32, ptr %3, align 4, !dbg !2741
  %5 = and i32 %4, 1, !dbg !2743
  %6 = icmp eq i32 %5, 0, !dbg !2744
  br i1 %6, label %32, label %7, !dbg !2745

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !2746
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !2748
    #dbg_value(ptr %9, !914, !DIExpression(), !2749)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3260, !dbg !2751
    #dbg_value(ptr %9, !904, !DIExpression(), !2752)
  %11 = load i32, ptr %9, align 4, !dbg !2754, !noalias !2755
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !2758
  %13 = load i32, ptr %12, align 4, !dbg !2758, !noalias !2755
  %14 = add nsw i32 %13, %11, !dbg !2759
  %15 = sext i32 %14 to i64, !dbg !2760
  %16 = getelementptr inbounds %struct.ZSaveRec, ptr %10, i64 %15, !dbg !2760
  tail call void @llvm.memmove.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %8, ptr noundef nonnull align 4 dereferenceable(28) %16, i64 28, i1 false), !dbg !2761
    #dbg_value(ptr %0, !2762, !DIExpression(), !2768)
    #dbg_value(ptr %0, !2767, !DIExpression(DW_OP_plus_uconst, 3652, DW_OP_stack_value), !2768)
  tail call void @File_CancelRequests() #9, !dbg !2770
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 3704, !dbg !2771
  %18 = load i32, ptr %17, align 4, !dbg !2771
  %19 = add nsw i32 %18, 761, !dbg !2772
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2773
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !2773
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2774
  %23 = tail call ptr @File_Request(i32 noundef %19, ptr noundef %22, i32 noundef 92160) #9, !dbg !2775
  %24 = load i32, ptr %3, align 4, !dbg !2776
    #dbg_value(i32 %24, !2737, !DIExpression(), !2739)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 3724, !dbg !2777
  store float 0.000000e+00, ptr %25, align 4, !dbg !2778
  %26 = and i32 %24, -3, !dbg !2779
  %27 = xor i32 %26, 3, !dbg !2779
  store i32 %27, ptr %3, align 4, !dbg !2780
  %28 = and i32 %24, 64, !dbg !2781
  %29 = icmp eq i32 %28, 0, !dbg !2783
  br i1 %29, label %57, label %30, !dbg !2784

30:                                               ; preds = %7
  %31 = xor i32 %26, 67, !dbg !2785
  store i32 %31, ptr %3, align 4, !dbg !2787
  br label %57, !dbg !2788

32:                                               ; preds = %1
  %33 = and i32 %4, 2, !dbg !2789
  %34 = icmp eq i32 %33, 0, !dbg !2791
  br i1 %34, label %57, label %35, !dbg !2792

35:                                               ; preds = %32
  %36 = tail call i32 @File_UpdateRequests() #9, !dbg !2793
  %37 = icmp eq i32 %36, 0, !dbg !2796
  br i1 %37, label %38, label %40, !dbg !2797

38:                                               ; preds = %35
  %39 = load i32, ptr %3, align 4, !dbg !2798
  br label %57, !dbg !2797

40:                                               ; preds = %35
    #dbg_assign(ptr addrspace(271) null, !2736, !DIExpression(), !2800, ptr %2, !DIExpression(), !2739)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2801
  %42 = load ptr addrspace(271), ptr %41, align 4, !dbg !2801
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !2803
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2804
  %45 = load ptr addrspace(271), ptr %44, align 4, !dbg !2804
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2805
  %47 = tail call ptr @Sprite_Unpack(ptr noundef %43, ptr noundef %46, ptr noundef null) #9, !dbg !2806
  %48 = load ptr addrspace(271), ptr %44, align 4, !dbg !2807
  store ptr addrspace(271) %48, ptr %2, align 4, !dbg !2808, !DIAssignID !2809
    #dbg_assign(ptr addrspace(271) %48, !2736, !DIExpression(), !2809, ptr %2, !DIExpression(), !2739)
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2810
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %49, ptr noundef %49) #9, !dbg !2811
  %50 = load ptr addrspace(271), ptr %2, align 4, !dbg !2812
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !2813
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !2814
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !2815
  store ptr addrspace(271) %52, ptr %53, align 4, !dbg !2816
  %54 = load i32, ptr %3, align 4, !dbg !2817
  %55 = and i32 %54, -65, !dbg !2818
  %56 = xor i32 %55, 66, !dbg !2818
  store i32 %56, ptr %3, align 4, !dbg !2819
  br label %57, !dbg !2820

57:                                               ; preds = %38, %32, %40, %7, %30
  %58 = phi i32 [ %39, %38 ], [ %4, %32 ], [ %56, %40 ], [ %27, %7 ], [ %31, %30 ], !dbg !2798
  %59 = and i32 %58, 64, !dbg !2821
  %60 = icmp eq i32 %59, 0, !dbg !2822
  br i1 %60, label %67, label %61, !dbg !2823

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 3724, !dbg !2824
  %63 = load float, ptr %62, align 4, !dbg !2824
  %64 = fcmp olt float %63, 1.000000e+00, !dbg !2827
  br i1 %64, label %65, label %67, !dbg !2828

65:                                               ; preds = %61
  %66 = fadd float %63, 0x3FA9999980000000, !dbg !2829
  store float %66, ptr %62, align 4, !dbg !2831
  br label %67, !dbg !2832

67:                                               ; preds = %61, %65, %57
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2833
  ret void, !dbg !2834
}

; Function Attrs: noimplicitfloat
declare !dbg !2835 dso_local i32 @File_UpdateRequests() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2836 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2839 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !2842 {
    #dbg_value(ptr %0, !2844, !DIExpression(), !2846)
    #dbg_value(i32 0, !2845, !DIExpression(), !2846)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20
    #dbg_value(i32 0, !2845, !DIExpression(), !2846)
    #dbg_value(i64 0, !2845, !DIExpression(), !2846)
  tail call void @Flash_Advance(ptr noundef nonnull %2) #9, !dbg !2847
    #dbg_value(i64 1, !2845, !DIExpression(), !2846)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2850
  tail call void @Flash_Advance(ptr noundef nonnull %3) #9, !dbg !2847
    #dbg_value(i64 2, !2845, !DIExpression(), !2846)
  ret void, !dbg !2851
}

; Function Attrs: noimplicitfloat
declare !dbg !2852 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_Init(ptr noundef initializes((0, 16), (108, 264)) %0) local_unnamed_addr #0 !dbg !2855 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !2881
    #dbg_assign(i1 poison, !2858, !DIExpression(), !2881, ptr %2, !DIExpression(), !2882)
    #dbg_value(ptr %0, !2857, !DIExpression(), !2882)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2883
    #dbg_assign(ptr addrspace(271) null, !2858, !DIExpression(), !2884, ptr %2, !DIExpression(), !2882)
  %3 = load ptr addrspace(271), ptr @gMenuArc8, align 4, !dbg !2885
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2886
  %5 = load i32, ptr %4, align 4, !dbg !2886
  %6 = getelementptr inbounds i32, ptr addrspace(271) %3, i32 %5, !dbg !2887
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2887
  %8 = and i32 %7, -4, !dbg !2888
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %8, !dbg !2889
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !2890
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2891
  %11 = tail call ptr @Sprite_Unpack(ptr noundef %10, ptr noundef null, ptr noundef null) #9, !dbg !2892
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2893
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2894
  store ptr addrspace(271) %12, ptr %13, align 4, !dbg !2895
  %14 = tail call ptr @Heap_Alloc(i32 noundef 92160, i32 noundef 64, i32 noundef 0, i32 noundef 2) #9, !dbg !2896
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !2897
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2898
  store ptr addrspace(271) %15, ptr %16, align 4, !dbg !2899
  %17 = tail call ptr @Heap_Alloc(i32 noundef 133120, i32 noundef 32, i32 noundef 0, i32 noundef 2) #9, !dbg !2900
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !2901
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2902
  store ptr addrspace(271) %18, ptr %19, align 4, !dbg !2903
    #dbg_value(ptr %0, !2904, !DIExpression(), !2911)
    #dbg_value(i32 1, !2909, !DIExpression(), !2911)
    #dbg_value(ptr poison, !2910, !DIExpression(), !2911)
  %20 = load ptr addrspace(271), ptr %13, align 4, !dbg !2913
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !2914
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2914
  %23 = and i32 %22, -4, !dbg !2915
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 %23, !dbg !2916
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !2917
  store ptr addrspace(271) %24, ptr %2, align 4, !dbg !2918, !DIAssignID !2919
    #dbg_assign(ptr addrspace(271) %24, !2858, !DIExpression(), !2919, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %25, ptr noundef %25) #9, !dbg !2920
  %26 = load ptr addrspace(271), ptr %2, align 4, !dbg !2921
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2922
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !2923
  store ptr addrspace(271) %26, ptr %28, align 4, !dbg !2924
  %29 = load ptr addrspace(271), ptr %16, align 4, !dbg !2925
    #dbg_value(ptr addrspace(271) %29, !2861, !DIExpression(), !2926)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !2927
    #dbg_value(ptr %30, !904, !DIExpression(), !2928)
  %31 = load i32, ptr %30, align 4, !dbg !2930
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !2931
  %33 = load i32, ptr %32, align 4, !dbg !2931
  %34 = add i32 %31, 761, !dbg !2932
  %35 = add i32 %34, %33, !dbg !2933
    #dbg_value(i32 %35, !2863, !DIExpression(), !2926)
  %36 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !2934
  %37 = call ptr @File_LoadSync(i32 noundef %35, ptr noundef %36, i32 noundef 92160) #9, !dbg !2935
  %38 = load ptr addrspace(271), ptr %16, align 4, !dbg !2936
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !2937
  %40 = load ptr addrspace(271), ptr %19, align 4, !dbg !2938
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !2939
  %42 = call ptr @Sprite_Unpack(ptr noundef %39, ptr noundef %41, ptr noundef null) #9, !dbg !2940
    #dbg_value(ptr %0, !2904, !DIExpression(), !2941)
    #dbg_value(i32 19, !2909, !DIExpression(), !2941)
    #dbg_value(ptr poison, !2910, !DIExpression(), !2941)
  %43 = load ptr addrspace(271), ptr %13, align 4, !dbg !2943
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 76, !dbg !2944
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2944
  %46 = and i32 %45, -4, !dbg !2945
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 %46, !dbg !2946
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !2947
  store ptr addrspace(271) %47, ptr %2, align 4, !dbg !2948, !DIAssignID !2949
    #dbg_assign(ptr addrspace(271) %47, !2858, !DIExpression(), !2949, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %48, ptr noundef %48) #9, !dbg !2950
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !2951
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !2952
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2952
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !2953
  store ptr addrspace(271) %51, ptr %52, align 4, !dbg !2954
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 64, !dbg !2955
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !2956
  store ptr addrspace(271) %53, ptr %54, align 4, !dbg !2957
  %55 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2958
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 128, !dbg !2959
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !2960
  store ptr addrspace(271) %56, ptr %57, align 4, !dbg !2961
  %58 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2962
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 192, !dbg !2963
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !2964
  store ptr addrspace(271) %59, ptr %60, align 4, !dbg !2965
  %61 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2966
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 256, !dbg !2967
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !2968
  store ptr addrspace(271) %62, ptr %63, align 4, !dbg !2969
  %64 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2970
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 320, !dbg !2971
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !2972
  store ptr addrspace(271) %65, ptr %66, align 4, !dbg !2973
  %67 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !2974
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 384, !dbg !2975
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !2976
  store ptr addrspace(271) %68, ptr %69, align 4, !dbg !2977
    #dbg_value(ptr %0, !2904, !DIExpression(), !2978)
    #dbg_value(i32 20, !2909, !DIExpression(), !2978)
    #dbg_value(ptr poison, !2910, !DIExpression(), !2978)
  %70 = load ptr addrspace(271), ptr %13, align 4, !dbg !2980
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 80, !dbg !2981
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !2981
  %73 = and i32 %72, -4, !dbg !2982
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 %73, !dbg !2983
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !2984
  store ptr addrspace(271) %74, ptr %2, align 4, !dbg !2985, !DIAssignID !2986
    #dbg_assign(ptr addrspace(271) %74, !2858, !DIExpression(), !2986, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %75, ptr noundef %75) #9, !dbg !2987
  %76 = load ptr addrspace(271), ptr %2, align 4, !dbg !2988
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 16, !dbg !2989
  %78 = load ptr addrspace(271), ptr addrspace(271) %77, align 4, !dbg !2989
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !2990
  store ptr addrspace(271) %78, ptr %79, align 4, !dbg !2991
    #dbg_value(ptr %0, !2904, !DIExpression(), !2992)
    #dbg_value(i32 3, !2909, !DIExpression(), !2992)
    #dbg_value(ptr poison, !2910, !DIExpression(), !2992)
  %80 = load ptr addrspace(271), ptr %13, align 4, !dbg !2994
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 12, !dbg !2995
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !2995
  %83 = and i32 %82, -4, !dbg !2996
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 %83, !dbg !2997
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !2998
  store ptr addrspace(271) %84, ptr %2, align 4, !dbg !2999, !DIAssignID !3000
    #dbg_assign(ptr addrspace(271) %84, !2858, !DIExpression(), !3000, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %85, ptr noundef %85) #9, !dbg !3001
  %86 = load ptr addrspace(271), ptr %2, align 4, !dbg !3002
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !3003
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3003
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !3004
  store ptr addrspace(271) %88, ptr %89, align 4, !dbg !3005
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 64, !dbg !3006
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !3007
  store ptr addrspace(271) %90, ptr %91, align 4, !dbg !3008
  %92 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3009
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 128, !dbg !3010
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !3011
  store ptr addrspace(271) %93, ptr %94, align 4, !dbg !3012
  %95 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3013
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 192, !dbg !3014
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !3015
  store ptr addrspace(271) %96, ptr %97, align 4, !dbg !3016
  %98 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3017
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 256, !dbg !3018
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !3019
  store ptr addrspace(271) %99, ptr %100, align 4, !dbg !3020
  %101 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3021
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 320, !dbg !3022
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !3023
  store ptr addrspace(271) %102, ptr %103, align 4, !dbg !3024
  %104 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3025
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 384, !dbg !3026
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !3027
  store ptr addrspace(271) %105, ptr %106, align 4, !dbg !3028
  %107 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3029
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 448, !dbg !3030
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !3031
  store ptr addrspace(271) %108, ptr %109, align 4, !dbg !3032
  %110 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3033
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 512, !dbg !3034
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !3035
  store ptr addrspace(271) %111, ptr %112, align 4, !dbg !3036
  %113 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3037
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 576, !dbg !3038
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !3039
  store ptr addrspace(271) %114, ptr %115, align 4, !dbg !3040
  %116 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3041
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 640, !dbg !3042
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !3043
  store ptr addrspace(271) %117, ptr %118, align 4, !dbg !3044
  %119 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3045
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 704, !dbg !3046
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !3047
  store ptr addrspace(271) %120, ptr %121, align 4, !dbg !3048
  %122 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3049
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 768, !dbg !3050
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !3051
  store ptr addrspace(271) %123, ptr %124, align 4, !dbg !3052
  %125 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3053
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 832, !dbg !3054
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !3055
  store ptr addrspace(271) %126, ptr %127, align 4, !dbg !3056
  %128 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3057
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 896, !dbg !3058
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !3059
  store ptr addrspace(271) %129, ptr %130, align 4, !dbg !3060
  %131 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3061
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 960, !dbg !3062
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !3063
  store ptr addrspace(271) %132, ptr %133, align 4, !dbg !3064
  %134 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !3065
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 1024, !dbg !3066
  %136 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !3067
  store ptr addrspace(271) %135, ptr %136, align 4, !dbg !3068
    #dbg_value(ptr %0, !2904, !DIExpression(), !3069)
    #dbg_value(i32 4, !2909, !DIExpression(), !3069)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3069)
  %137 = load ptr addrspace(271), ptr %13, align 4, !dbg !3071
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 16, !dbg !3072
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !3072
  %140 = and i32 %139, -4, !dbg !3073
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 %140, !dbg !3074
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !3075
  store ptr addrspace(271) %141, ptr %2, align 4, !dbg !3076, !DIAssignID !3077
    #dbg_assign(ptr addrspace(271) %141, !2858, !DIExpression(), !3077, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %142, ptr noundef %142) #9, !dbg !3078
  %143 = load ptr addrspace(271), ptr %2, align 4, !dbg !3079
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 16, !dbg !3080
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !3080
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !3081
  store ptr addrspace(271) %145, ptr %146, align 4, !dbg !3082
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 64, !dbg !3083
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !3084
  store ptr addrspace(271) %147, ptr %148, align 4, !dbg !3085
  %149 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !3086
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 128, !dbg !3087
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !3088
  store ptr addrspace(271) %150, ptr %151, align 4, !dbg !3089
  %152 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !3090
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 192, !dbg !3091
  %154 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !3092
  store ptr addrspace(271) %153, ptr %154, align 4, !dbg !3093
  %155 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !3094
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 256, !dbg !3095
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !3096
  store ptr addrspace(271) %156, ptr %157, align 4, !dbg !3097
    #dbg_value(ptr %0, !2904, !DIExpression(), !3098)
    #dbg_value(i32 2, !2909, !DIExpression(), !3098)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3098)
  %158 = load ptr addrspace(271), ptr %13, align 4, !dbg !3100
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 8, !dbg !3101
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !3101
  %161 = and i32 %160, -4, !dbg !3102
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 %161, !dbg !3103
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !3104
  store ptr addrspace(271) %162, ptr %2, align 4, !dbg !3105, !DIAssignID !3106
    #dbg_assign(ptr addrspace(271) %162, !2858, !DIExpression(), !3106, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %163, ptr noundef %163) #9, !dbg !3107
  %164 = load ptr addrspace(271), ptr %2, align 4, !dbg !3108
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 16, !dbg !3109
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !3109
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !3110
  store ptr addrspace(271) %166, ptr %167, align 4, !dbg !3111
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 64, !dbg !3112
  %169 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !3113
  store ptr addrspace(271) %168, ptr %169, align 4, !dbg !3114
  %170 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !3115
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 192, !dbg !3116
  %172 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !3117
  store ptr addrspace(271) %171, ptr %172, align 4, !dbg !3118
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !3119
  store ptr addrspace(271) null, ptr %173, align 4, !dbg !3120
  %174 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !3121
  store ptr addrspace(271) null, ptr %174, align 4, !dbg !3122
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !3123
  store ptr addrspace(271) null, ptr %175, align 4, !dbg !3124
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !3125
  store ptr addrspace(271) null, ptr %176, align 4, !dbg !3126
  %177 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !3127
  store ptr addrspace(271) null, ptr %177, align 4, !dbg !3128
    #dbg_value(ptr %52, !2864, !DIExpression(), !3129)
    #dbg_value(ptr %0, !2904, !DIExpression(), !3130)
    #dbg_value(i32 5, !2909, !DIExpression(), !3130)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3130)
  %178 = load ptr addrspace(271), ptr %13, align 4, !dbg !3132
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 20, !dbg !3133
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !3133
  %181 = and i32 %180, -4, !dbg !3134
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 %181, !dbg !3135
  %183 = addrspacecast ptr addrspace(271) %182 to ptr, !dbg !3136
    #dbg_value(ptr %183, !2867, !DIExpression(), !3129)
    #dbg_value(ptr %27, !2869, !DIExpression(), !3129)
  call void @Flash_Create(ptr noundef nonnull %27, ptr noundef %183, ptr noundef nonnull %52) #9, !dbg !3137
  call void @Flash_Play(ptr noundef nonnull %27, i32 noundef 1) #9, !dbg !3138
    #dbg_value(ptr %0, !2904, !DIExpression(), !3139)
    #dbg_value(i32 7, !2909, !DIExpression(), !3139)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3139)
  %184 = load ptr addrspace(271), ptr %13, align 4, !dbg !3141
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 28, !dbg !3142
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !3142
  %187 = and i32 %186, -4, !dbg !3143
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 %187, !dbg !3144
  %189 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !3145
  store ptr addrspace(271) %188, ptr %2, align 4, !dbg !3146, !DIAssignID !3147
    #dbg_assign(ptr addrspace(271) %188, !2858, !DIExpression(), !3147, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %189, ptr noundef %189) #9, !dbg !3148
  %190 = load ptr addrspace(271), ptr %2, align 4, !dbg !3149
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 16, !dbg !3150
  %192 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3150
  %193 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !3151
  store ptr addrspace(271) %192, ptr %193, align 4, !dbg !3152
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 64, !dbg !3153
  %195 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !3154
  store ptr addrspace(271) %194, ptr %195, align 4, !dbg !3155
  %196 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3156
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 128, !dbg !3157
  %198 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !3158
  store ptr addrspace(271) %197, ptr %198, align 4, !dbg !3159
  %199 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3160
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 192, !dbg !3161
  %201 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !3162
  store ptr addrspace(271) %200, ptr %201, align 4, !dbg !3163
  %202 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3164
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 256, !dbg !3165
  %204 = getelementptr inbounds nuw i8, ptr %0, i64 284, !dbg !3166
  store ptr addrspace(271) %203, ptr %204, align 4, !dbg !3167
  %205 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3168
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 320, !dbg !3169
  %207 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !3170
  store ptr addrspace(271) %206, ptr %207, align 4, !dbg !3171
  %208 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3172
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 384, !dbg !3173
  %210 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !3174
  store ptr addrspace(271) %209, ptr %210, align 4, !dbg !3175
  %211 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3176
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 448, !dbg !3177
  %213 = getelementptr inbounds nuw i8, ptr %0, i64 308, !dbg !3178
  store ptr addrspace(271) %212, ptr %213, align 4, !dbg !3179
  %214 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3180
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 512, !dbg !3181
  %216 = getelementptr inbounds nuw i8, ptr %0, i64 312, !dbg !3182
  store ptr addrspace(271) %215, ptr %216, align 4, !dbg !3183
  %217 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3184
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 576, !dbg !3185
  %219 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !3186
  store ptr addrspace(271) %218, ptr %219, align 4, !dbg !3187
  %220 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !3188
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 640, !dbg !3189
  %222 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !3190
  store ptr addrspace(271) %221, ptr %222, align 4, !dbg !3191
    #dbg_value(ptr %0, !2904, !DIExpression(), !3192)
    #dbg_value(i32 8, !2909, !DIExpression(), !3192)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3192)
  %223 = load ptr addrspace(271), ptr %13, align 4, !dbg !3194
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 32, !dbg !3195
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !3195
  %226 = and i32 %225, -4, !dbg !3196
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 %226, !dbg !3197
  %228 = addrspacecast ptr addrspace(271) %227 to ptr, !dbg !3198
  store ptr addrspace(271) %227, ptr %2, align 4, !dbg !3199, !DIAssignID !3200
    #dbg_assign(ptr addrspace(271) %227, !2858, !DIExpression(), !3200, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %228, ptr noundef %228) #9, !dbg !3201
  %229 = load ptr addrspace(271), ptr %2, align 4, !dbg !3202
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 16, !dbg !3203
  %231 = load ptr addrspace(271), ptr addrspace(271) %230, align 4, !dbg !3203
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !3204
  store ptr addrspace(271) %231, ptr %232, align 4, !dbg !3205
    #dbg_value(ptr %0, !2904, !DIExpression(), !3206)
    #dbg_value(i32 6, !2909, !DIExpression(), !3206)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3206)
  %233 = load ptr addrspace(271), ptr %13, align 4, !dbg !3208
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 24, !dbg !3209
  %235 = load i32, ptr addrspace(271) %234, align 4, !dbg !3209
  %236 = and i32 %235, -4, !dbg !3210
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 %236, !dbg !3211
  %238 = addrspacecast ptr addrspace(271) %237 to ptr, !dbg !3212
  store ptr addrspace(271) %237, ptr %2, align 4, !dbg !3213, !DIAssignID !3214
    #dbg_assign(ptr addrspace(271) %237, !2858, !DIExpression(), !3214, ptr %2, !DIExpression(), !2882)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %238, ptr noundef %238) #9, !dbg !3215
  %239 = load ptr addrspace(271), ptr %2, align 4, !dbg !3216
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 16, !dbg !3217
  %241 = load ptr addrspace(271), ptr addrspace(271) %240, align 4, !dbg !3217
  %242 = getelementptr inbounds nuw i8, ptr %0, i64 292, !dbg !3218
  store ptr addrspace(271) %241, ptr %242, align 4, !dbg !3219
  %243 = getelementptr inbounds nuw i8, ptr %0, i64 296, !dbg !3220
  store ptr addrspace(271) %241, ptr %243, align 4, !dbg !3221
  %244 = getelementptr inbounds nuw i8, ptr %0, i64 300, !dbg !3222
  store ptr addrspace(271) null, ptr %244, align 4, !dbg !3223
  %245 = getelementptr inbounds nuw i8, ptr %0, i64 324, !dbg !3224
  store ptr addrspace(271) null, ptr %245, align 4, !dbg !3225
  %246 = getelementptr inbounds nuw i8, ptr %0, i64 328, !dbg !3226
  store ptr addrspace(271) null, ptr %246, align 4, !dbg !3227
    #dbg_value(ptr %193, !2870, !DIExpression(), !3228)
    #dbg_value(ptr %0, !2904, !DIExpression(), !3229)
    #dbg_value(i32 9, !2909, !DIExpression(), !3229)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3229)
  %247 = load ptr addrspace(271), ptr %13, align 4, !dbg !3231
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 36, !dbg !3232
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !3232
  %250 = and i32 %249, -4, !dbg !3233
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 %250, !dbg !3234
  %252 = addrspacecast ptr addrspace(271) %251 to ptr, !dbg !3235
    #dbg_value(ptr %252, !2872, !DIExpression(), !3228)
  %253 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3236
    #dbg_value(ptr %253, !2873, !DIExpression(), !3228)
  call void @Flash_Create(ptr noundef nonnull %253, ptr noundef %252, ptr noundef nonnull %193) #9, !dbg !3237
  call void @Flash_Play(ptr noundef nonnull %253, i32 noundef 1) #9, !dbg !3238
    #dbg_value(ptr %0, !2904, !DIExpression(), !3239)
    #dbg_value(i32 17, !2909, !DIExpression(), !3239)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3239)
  %254 = load ptr addrspace(271), ptr %13, align 4, !dbg !3241
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 68, !dbg !3242
  %256 = load i32, ptr addrspace(271) %255, align 4, !dbg !3242
  %257 = and i32 %256, -4, !dbg !3243
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 %257, !dbg !3244
  %259 = getelementptr inbounds nuw i8, ptr %0, i64 3212, !dbg !3245
  store ptr addrspace(271) %258, ptr %259, align 4, !dbg !3246
    #dbg_value(ptr %0, !2904, !DIExpression(), !3247)
    #dbg_value(i32 18, !2909, !DIExpression(), !3247)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3247)
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 72, !dbg !3249
  %261 = load i32, ptr addrspace(271) %260, align 4, !dbg !3249
  %262 = and i32 %261, -4, !dbg !3250
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 %262, !dbg !3251
  %264 = getelementptr inbounds nuw i8, ptr %0, i64 3216, !dbg !3252
  store ptr addrspace(271) %263, ptr %264, align 4, !dbg !3253
    #dbg_value(i32 0, !2859, !DIExpression(), !2882)
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 340
    #dbg_value(i32 0, !2859, !DIExpression(), !2882)
  %266 = getelementptr inbounds nuw i8, ptr %0, i64 900
    #dbg_value(i64 0, !2859, !DIExpression(), !2882)
  %267 = addrspacecast ptr addrspace(271) %258 to ptr, !dbg !3254
  call void @TextBox_Init(ptr noundef nonnull %265, ptr noundef %267, i32 noundef 2) #9, !dbg !3257
  call void @TextBox_SetRect(ptr noundef nonnull %265, i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !3258
  call void @TextBox_SetUnk80(ptr noundef nonnull %265, i32 noundef 1) #9, !dbg !3259
  %268 = load ptr addrspace(271), ptr %264, align 4, !dbg !3260
  %269 = addrspacecast ptr addrspace(271) %268 to ptr, !dbg !3261
  call void @TextBox_Init(ptr noundef nonnull %266, ptr noundef %269, i32 noundef 4) #9, !dbg !3262
  call void @TextBox_SetRect(ptr noundef nonnull %266, i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !3263
  call void @TextBox_SetUnk80(ptr noundef nonnull %266, i32 noundef 1) #9, !dbg !3264
    #dbg_value(i64 1, !2859, !DIExpression(), !2882)
  %270 = getelementptr inbounds nuw i8, ptr %0, i64 480, !dbg !3265
  %271 = load ptr addrspace(271), ptr %259, align 4, !dbg !3266
  %272 = addrspacecast ptr addrspace(271) %271 to ptr, !dbg !3254
  call void @TextBox_Init(ptr noundef nonnull %270, ptr noundef %272, i32 noundef 2) #9, !dbg !3257
  call void @TextBox_SetRect(ptr noundef nonnull %270, i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !3258
  call void @TextBox_SetUnk80(ptr noundef nonnull %270, i32 noundef 1) #9, !dbg !3259
  %273 = getelementptr inbounds nuw i8, ptr %0, i64 1040, !dbg !3267
  %274 = load ptr addrspace(271), ptr %264, align 4, !dbg !3260
  %275 = addrspacecast ptr addrspace(271) %274 to ptr, !dbg !3261
  call void @TextBox_Init(ptr noundef nonnull %273, ptr noundef %275, i32 noundef 4) #9, !dbg !3262
  call void @TextBox_SetRect(ptr noundef nonnull %273, i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !3263
  call void @TextBox_SetUnk80(ptr noundef nonnull %273, i32 noundef 1) #9, !dbg !3264
    #dbg_value(i64 2, !2859, !DIExpression(), !2882)
  %276 = getelementptr inbounds nuw i8, ptr %0, i64 620, !dbg !3265
  %277 = load ptr addrspace(271), ptr %259, align 4, !dbg !3266
  %278 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !3254
  call void @TextBox_Init(ptr noundef nonnull %276, ptr noundef %278, i32 noundef 2) #9, !dbg !3257
  call void @TextBox_SetRect(ptr noundef nonnull %276, i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !3258
  call void @TextBox_SetUnk80(ptr noundef nonnull %276, i32 noundef 1) #9, !dbg !3259
  %279 = getelementptr inbounds nuw i8, ptr %0, i64 1180, !dbg !3267
  %280 = load ptr addrspace(271), ptr %264, align 4, !dbg !3260
  %281 = addrspacecast ptr addrspace(271) %280 to ptr, !dbg !3261
  call void @TextBox_Init(ptr noundef nonnull %279, ptr noundef %281, i32 noundef 4) #9, !dbg !3262
  call void @TextBox_SetRect(ptr noundef nonnull %279, i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !3263
  call void @TextBox_SetUnk80(ptr noundef nonnull %279, i32 noundef 1) #9, !dbg !3264
    #dbg_value(i64 3, !2859, !DIExpression(), !2882)
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 760, !dbg !3265
  %283 = load ptr addrspace(271), ptr %259, align 4, !dbg !3266
  %284 = addrspacecast ptr addrspace(271) %283 to ptr, !dbg !3254
  call void @TextBox_Init(ptr noundef nonnull %282, ptr noundef %284, i32 noundef 2) #9, !dbg !3257
  call void @TextBox_SetRect(ptr noundef nonnull %282, i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !3258
  call void @TextBox_SetUnk80(ptr noundef nonnull %282, i32 noundef 1) #9, !dbg !3259
  %285 = getelementptr inbounds nuw i8, ptr %0, i64 1320, !dbg !3267
  %286 = load ptr addrspace(271), ptr %264, align 4, !dbg !3260
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !3261
  call void @TextBox_Init(ptr noundef nonnull %285, ptr noundef %287, i32 noundef 4) #9, !dbg !3262
  call void @TextBox_SetRect(ptr noundef nonnull %285, i32 noundef 175, i32 noundef 511, i32 noundef 106, i32 noundef 313) #9, !dbg !3263
  call void @TextBox_SetUnk80(ptr noundef nonnull %285, i32 noundef 1) #9, !dbg !3264
    #dbg_value(i64 4, !2859, !DIExpression(), !2882)
  %288 = getelementptr inbounds nuw i8, ptr %0, i64 1460, !dbg !3268
  %289 = load ptr addrspace(271), ptr %259, align 4, !dbg !3269
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !3270
  call void @TextBox_Init(ptr noundef nonnull %288, ptr noundef %290, i32 noundef 1) #9, !dbg !3271
  call void @TextBox_SetUnk80(ptr noundef nonnull %288, i32 noundef 1) #9, !dbg !3272
  %291 = getelementptr inbounds nuw i8, ptr %0, i64 1600, !dbg !3273
  %292 = load ptr addrspace(271), ptr %264, align 4, !dbg !3274
  %293 = addrspacecast ptr addrspace(271) %292 to ptr, !dbg !3275
  call void @TextBox_Init(ptr noundef nonnull %291, ptr noundef %293, i32 noundef 3) #9, !dbg !3276
  call void @TextBox_SetUnk80(ptr noundef nonnull %291, i32 noundef 1) #9, !dbg !3277
  %294 = getelementptr inbounds nuw i8, ptr %0, i64 1740, !dbg !3278
  %295 = load ptr addrspace(271), ptr %259, align 4, !dbg !3279
  %296 = addrspacecast ptr addrspace(271) %295 to ptr, !dbg !3280
  call void @TextBox_Init(ptr noundef nonnull %294, ptr noundef %296, i32 noundef 1) #9, !dbg !3281
  call void @TextBox_SetUnk80(ptr noundef nonnull %294, i32 noundef 1) #9, !dbg !3282
  %297 = getelementptr inbounds nuw i8, ptr %0, i64 1880, !dbg !3283
  %298 = load ptr addrspace(271), ptr %264, align 4, !dbg !3284
  %299 = addrspacecast ptr addrspace(271) %298 to ptr, !dbg !3285
  call void @TextBox_Init(ptr noundef nonnull %297, ptr noundef %299, i32 noundef 3) #9, !dbg !3286
  call void @TextBox_SetUnk80(ptr noundef nonnull %297, i32 noundef 1) #9, !dbg !3287
    #dbg_value(ptr %0, !2904, !DIExpression(), !3288)
    #dbg_value(i32 21, !2909, !DIExpression(), !3288)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3288)
  %300 = load ptr addrspace(271), ptr %13, align 4, !dbg !3290
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 84, !dbg !3291
  %302 = load i32, ptr addrspace(271) %301, align 4, !dbg !3291
  %303 = and i32 %302, -4, !dbg !3292
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 %303, !dbg !3293
  %305 = getelementptr inbounds nuw i8, ptr %0, i64 3220, !dbg !3294
  store ptr addrspace(271) %304, ptr %305, align 4, !dbg !3295
    #dbg_value(i32 0, !2860, !DIExpression(), !2882)
  %306 = getelementptr inbounds nuw i8, ptr %0, i64 2020
    #dbg_value(i64 0, !2860, !DIExpression(), !2882)
  %307 = addrspacecast ptr addrspace(271) %304 to ptr, !dbg !3296
  call void @TextBox_Init(ptr noundef nonnull %306, ptr noundef %307, i32 noundef 2) #9, !dbg !3299
  call void @TextBox_SetUnk80(ptr noundef nonnull %306, i32 noundef 1) #9, !dbg !3300
    #dbg_value(i64 1, !2860, !DIExpression(), !2882)
  %308 = getelementptr inbounds nuw i8, ptr %0, i64 2160, !dbg !3301
  %309 = load ptr addrspace(271), ptr %305, align 4, !dbg !3302
  %310 = addrspacecast ptr addrspace(271) %309 to ptr, !dbg !3296
  call void @TextBox_Init(ptr noundef nonnull %308, ptr noundef %310, i32 noundef 2) #9, !dbg !3299
  call void @TextBox_SetUnk80(ptr noundef nonnull %308, i32 noundef 1) #9, !dbg !3300
    #dbg_value(i64 2, !2860, !DIExpression(), !2882)
  %311 = getelementptr inbounds nuw i8, ptr %0, i64 2300, !dbg !3301
  %312 = load ptr addrspace(271), ptr %305, align 4, !dbg !3302
  %313 = addrspacecast ptr addrspace(271) %312 to ptr, !dbg !3296
  call void @TextBox_Init(ptr noundef nonnull %311, ptr noundef %313, i32 noundef 2) #9, !dbg !3299
  call void @TextBox_SetUnk80(ptr noundef nonnull %311, i32 noundef 1) #9, !dbg !3300
    #dbg_value(i64 3, !2860, !DIExpression(), !2882)
  %314 = getelementptr inbounds nuw i8, ptr %0, i64 2440, !dbg !3301
  %315 = load ptr addrspace(271), ptr %305, align 4, !dbg !3302
  %316 = addrspacecast ptr addrspace(271) %315 to ptr, !dbg !3296
  call void @TextBox_Init(ptr noundef nonnull %314, ptr noundef %316, i32 noundef 2) #9, !dbg !3299
  call void @TextBox_SetUnk80(ptr noundef nonnull %314, i32 noundef 1) #9, !dbg !3300
    #dbg_value(i64 4, !2860, !DIExpression(), !2882)
  %317 = getelementptr inbounds nuw i8, ptr %0, i64 2580, !dbg !3301
  %318 = load ptr addrspace(271), ptr %305, align 4, !dbg !3302
  %319 = addrspacecast ptr addrspace(271) %318 to ptr, !dbg !3296
  call void @TextBox_Init(ptr noundef nonnull %317, ptr noundef %319, i32 noundef 2) #9, !dbg !3299
  call void @TextBox_SetUnk80(ptr noundef nonnull %317, i32 noundef 1) #9, !dbg !3300
    #dbg_value(i64 5, !2860, !DIExpression(), !2882)
  %320 = getelementptr inbounds nuw i8, ptr %0, i64 2720, !dbg !3301
  %321 = load ptr addrspace(271), ptr %305, align 4, !dbg !3302
  %322 = addrspacecast ptr addrspace(271) %321 to ptr, !dbg !3296
  call void @TextBox_Init(ptr noundef nonnull %320, ptr noundef %322, i32 noundef 2) #9, !dbg !3299
  call void @TextBox_SetUnk80(ptr noundef nonnull %320, i32 noundef 1) #9, !dbg !3300
    #dbg_value(i64 6, !2860, !DIExpression(), !2882)
  %323 = getelementptr inbounds nuw i8, ptr %0, i64 2860, !dbg !3301
  %324 = load ptr addrspace(271), ptr %305, align 4, !dbg !3302
  %325 = addrspacecast ptr addrspace(271) %324 to ptr, !dbg !3296
  call void @TextBox_Init(ptr noundef nonnull %323, ptr noundef %325, i32 noundef 2) #9, !dbg !3299
  call void @TextBox_SetUnk80(ptr noundef nonnull %323, i32 noundef 1) #9, !dbg !3300
    #dbg_value(i64 7, !2860, !DIExpression(), !2882)
  %326 = getelementptr inbounds nuw i8, ptr %0, i64 3000, !dbg !3301
  %327 = load ptr addrspace(271), ptr %305, align 4, !dbg !3302
  %328 = addrspacecast ptr addrspace(271) %327 to ptr, !dbg !3296
  call void @TextBox_Init(ptr noundef nonnull %326, ptr noundef %328, i32 noundef 2) #9, !dbg !3299
  call void @TextBox_SetUnk80(ptr noundef nonnull %326, i32 noundef 1) #9, !dbg !3300
    #dbg_value(i64 8, !2860, !DIExpression(), !2882)
    #dbg_value(ptr %0, !2904, !DIExpression(), !3303)
    #dbg_value(i32 13, !2909, !DIExpression(), !3303)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3303)
  %329 = load ptr addrspace(271), ptr %13, align 4, !dbg !3305
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 52, !dbg !3306
  %331 = load i32, ptr addrspace(271) %330, align 4, !dbg !3306
  %332 = and i32 %331, -4, !dbg !3307
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 %332, !dbg !3308
  %334 = addrspacecast ptr addrspace(271) %333 to ptr, !dbg !3309
  %335 = getelementptr inbounds nuw i8, ptr %0, i64 3200, !dbg !3310
  store ptr addrspace(271) %333, ptr %335, align 4, !dbg !3311
  %336 = getelementptr inbounds nuw i8, ptr %0, i64 3140, !dbg !3312
  %337 = ptrtoint ptr %336 to i64, !dbg !3313
  %338 = trunc i64 %337 to i32, !dbg !3313
    #dbg_value(i32 %338, !2874, !DIExpression(), !3314)
    #dbg_value(ptr addrspace(271) %333, !2876, !DIExpression(), !3314)
    #dbg_value(ptr %0, !2904, !DIExpression(), !3315)
    #dbg_value(i32 11, !2909, !DIExpression(), !3315)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3315)
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 44, !dbg !3317
  %340 = load i32, ptr addrspace(271) %339, align 4, !dbg !3317
  %341 = and i32 %340, -4, !dbg !3318
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 %341, !dbg !3319
  %343 = addrspacecast ptr addrspace(271) %342 to ptr, !dbg !3320
    #dbg_value(ptr %343, !2877, !DIExpression(), !3314)
  call void @MsgWin_Init(ptr noundef %343, ptr noundef %334, i32 noundef 0, i32 noundef %338) #9, !dbg !3321
  call void @MsgWin_Open() #9, !dbg !3322
  %344 = getelementptr inbounds nuw i8, ptr %0, i64 3232, !dbg !3323
  store i32 -1, ptr %344, align 4, !dbg !3324
    #dbg_value(ptr %0, !2904, !DIExpression(), !3325)
    #dbg_value(i32 22, !2909, !DIExpression(), !3325)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3325)
  %345 = load ptr addrspace(271), ptr %13, align 4, !dbg !3327
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 88, !dbg !3328
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !3328
  %348 = and i32 %347, -4, !dbg !3329
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 %348, !dbg !3330
  %350 = addrspacecast ptr addrspace(271) %349 to ptr, !dbg !3331
  %351 = getelementptr inbounds nuw i8, ptr %0, i64 3204, !dbg !3332
  store ptr addrspace(271) %349, ptr %351, align 4, !dbg !3333
    #dbg_value(ptr addrspace(271) %349, !2878, !DIExpression(), !3334)
    #dbg_value(ptr %0, !2904, !DIExpression(), !3335)
    #dbg_value(i32 12, !2909, !DIExpression(), !3335)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3335)
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 48, !dbg !3337
  %353 = load i32, ptr addrspace(271) %352, align 4, !dbg !3337
  %354 = and i32 %353, -4, !dbg !3338
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 %354, !dbg !3339
  %356 = addrspacecast ptr addrspace(271) %355 to ptr, !dbg !3340
    #dbg_value(ptr %356, !2880, !DIExpression(), !3334)
  call void @Dialog_Init(ptr noundef %356, ptr noundef %350, i32 noundef 0) #9, !dbg !3341
    #dbg_value(ptr %0, !2904, !DIExpression(), !3342)
    #dbg_value(i32 10, !2909, !DIExpression(), !3342)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3342)
  %357 = load ptr addrspace(271), ptr %13, align 4, !dbg !3344
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 40, !dbg !3345
  %359 = load i32, ptr addrspace(271) %358, align 4, !dbg !3345
  %360 = and i32 %359, -4, !dbg !3346
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 %360, !dbg !3347
  %362 = addrspacecast ptr addrspace(271) %361 to ptr, !dbg !3348
  call void @PassWin_Init(ptr noundef %362) #9, !dbg !3349
    #dbg_value(ptr %0, !2904, !DIExpression(), !3350)
    #dbg_value(i32 16, !2909, !DIExpression(), !3350)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3350)
  %363 = load ptr addrspace(271), ptr %13, align 4, !dbg !3352
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 64, !dbg !3353
  %365 = load i32, ptr addrspace(271) %364, align 4, !dbg !3353
  %366 = and i32 %365, -4, !dbg !3354
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 %366, !dbg !3355
  %368 = addrspacecast ptr addrspace(271) %367 to ptr, !dbg !3356
  call void @ItemHelp_Init(ptr noundef %368) #9, !dbg !3357
    #dbg_value(ptr %0, !2904, !DIExpression(), !3358)
    #dbg_value(i32 15, !2909, !DIExpression(), !3358)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3358)
  %369 = load ptr addrspace(271), ptr %13, align 4, !dbg !3360
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 60, !dbg !3361
  %371 = load i32, ptr addrspace(271) %370, align 4, !dbg !3361
  %372 = and i32 %371, -4, !dbg !3362
  %373 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 %372, !dbg !3363
  %374 = getelementptr inbounds nuw i8, ptr %0, i64 3712, !dbg !3364
  store ptr addrspace(271) %373, ptr %374, align 4, !dbg !3365
    #dbg_value(ptr %0, !2904, !DIExpression(), !3366)
    #dbg_value(i32 14, !2909, !DIExpression(), !3366)
    #dbg_value(ptr poison, !2910, !DIExpression(), !3366)
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 56, !dbg !3368
  %376 = load i32, ptr addrspace(271) %375, align 4, !dbg !3368
  %377 = and i32 %376, -4, !dbg !3369
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 %377, !dbg !3370
  %379 = getelementptr inbounds nuw i8, ptr %0, i64 3208, !dbg !3371
  store ptr addrspace(271) %378, ptr %379, align 4, !dbg !3372
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3373
  ret void, !dbg !3374
}

; Function Attrs: noimplicitfloat
declare !dbg !3375 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3378 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3381 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3384 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3387 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3390 dso_local void @TextBox_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3393 dso_local void @TextBox_SetUnk80(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3396 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3399 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3402 dso_local void @PassWin_Init(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3405 dso_local void @ItemHelp_Init(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_Draw(ptr noundef %0) local_unnamed_addr #0 !dbg !3406 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !3411
    #dbg_assign(i1 poison, !577, !DIExpression(), !3411, ptr %2, !DIExpression(), !3412)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !3414
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !3415
  %5 = alloca %struct.MFlashRef, align 4, !DIAssignID !3416
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !3417
  %7 = alloca %struct.MFlashRef, align 4, !DIAssignID !3418
    #dbg_assign(i1 poison, !2031, !DIExpression(), !3418, ptr %7, !DIExpression(), !3419)
  %8 = alloca [256 x i8], align 16, !DIAssignID !3425
  %9 = alloca %struct.MFlashRef, align 4, !DIAssignID !3426
    #dbg_assign(i1 poison, !1047, !DIExpression(), !3426, ptr %9, !DIExpression(), !3427)
  %10 = alloca [256 x i8], align 16, !DIAssignID !3429
  %11 = alloca %struct.MFlashRef, align 4, !DIAssignID !3430
    #dbg_assign(i1 poison, !803, !DIExpression(), !3430, ptr %11, !DIExpression(), !3431)
  %12 = alloca [256 x i8], align 16, !DIAssignID !3433
  %13 = alloca %struct.MFlashRef, align 4, !DIAssignID !3434
    #dbg_assign(i1 poison, !3409, !DIExpression(), !3434, ptr %13, !DIExpression(), !3435)
    #dbg_value(ptr %0, !3408, !DIExpression(), !3435)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !3436
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3716, !dbg !3437
  %15 = load i32, ptr %14, align 4, !dbg !3437
  %16 = and i32 %15, 4, !dbg !3439
  %17 = icmp eq i32 %16, 0, !dbg !3440
  br i1 %17, label %18, label %22, !dbg !3441

18:                                               ; preds = %1
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3442
  tail call void @Flash_GotoLabel(ptr noundef nonnull %19, ptr noundef nonnull @.str.66, i32 noundef 1) #9, !dbg !3444
  %20 = load i32, ptr %14, align 4, !dbg !3445
  %21 = or i32 %20, 4, !dbg !3446
  store i32 %21, ptr %14, align 4, !dbg !3447
  br label %22, !dbg !3448

22:                                               ; preds = %18, %1
  %23 = phi i32 [ %21, %18 ], [ %15, %1 ], !dbg !3449
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3450
    #dbg_value(ptr addrspace(271) poison, !3410, !DIExpression(), !3435)
  %25 = and i32 %23, 8, !dbg !3451
  %26 = icmp eq i32 %25, 0, !dbg !3452
  br i1 %26, label %27, label %52, !dbg !3453

27:                                               ; preds = %22
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3454
  %29 = load i32, ptr %28, align 4, !dbg !3454
  %30 = and i32 %29, 2, !dbg !3455
  %31 = icmp eq i32 %30, 0, !dbg !3456
  br i1 %31, label %52, label %32, !dbg !3457

32:                                               ; preds = %27
    #dbg_assign(i1 poison, !804, !DIExpression(), !3433, ptr %12, !DIExpression(), !3431)
    #dbg_value(ptr %24, !800, !DIExpression(), !3431)
    #dbg_value(ptr %0, !801, !DIExpression(DW_OP_plus_uconst, 3248, DW_OP_stack_value), !3431)
    #dbg_value(i32 1, !802, !DIExpression(), !3431)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !3458
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !3459
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 3252, !dbg !3460
  %34 = load i32, ptr %33, align 4, !dbg !3460
  %35 = add nsw i32 %34, 1, !dbg !3461
  %36 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %12, ptr noundef nonnull @.str.3, i32 noundef %35) #9, !dbg !3462
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef null, ptr noundef nonnull %12, ptr noundef nonnull %11) #9, !dbg !3463
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %24, ptr noundef nonnull %11, ptr noundef nonnull @.str.9) #9, !dbg !3464
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !3465
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !3465
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 3240, !dbg !3466
  %38 = load i32, ptr %37, align 4, !dbg !3466
    #dbg_assign(i1 poison, !1055, !DIExpression(), !3429, ptr %10, !DIExpression(), !3427)
    #dbg_value(ptr %24, !1052, !DIExpression(), !3427)
    #dbg_value(i32 %38, !1053, !DIExpression(), !3427)
    #dbg_value(i32 1, !1054, !DIExpression(), !3427)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !3467
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !3468
  %39 = add nsw i32 %38, 1, !dbg !3469
  %40 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %10, ptr noundef nonnull @.str.18, i32 noundef %39) #9, !dbg !3470
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef null, ptr noundef nonnull %10, ptr noundef nonnull %9) #9, !dbg !3471
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %24, ptr noundef nonnull %9, ptr noundef nonnull @.str.9) #9, !dbg !3472
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !3473
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !3473
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !3474
  %42 = load i32, ptr %41, align 4, !dbg !3474
    #dbg_assign(i1 poison, !2032, !DIExpression(), !3425, ptr %8, !DIExpression(), !3419)
    #dbg_value(ptr %24, !2028, !DIExpression(), !3419)
    #dbg_value(i32 %42, !2029, !DIExpression(), !3419)
    #dbg_value(i32 1, !2030, !DIExpression(), !3419)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !3475
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !3476
  %43 = add nsw i32 %42, 1, !dbg !3477
  %44 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %8, ptr noundef nonnull @.str.32, i32 noundef %43) #9, !dbg !3478
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3479
    #dbg_value(ptr addrspace(271) poison, !2033, !DIExpression(), !3419)
  call void @Flash_FindLabel(ptr noundef nonnull %45, ptr noundef null, ptr noundef nonnull %8, ptr noundef nonnull %7) #9, !dbg !3480
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %45, ptr noundef nonnull %7, ptr noundef nonnull @.str.9) #9, !dbg !3481
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !3482
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !3482
    #dbg_value(ptr %0, !2654, !DIExpression(), !3483)
    #dbg_value(i32 26, !2657, !DIExpression(), !3483)
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 3208, !dbg !3485
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !3485
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !3486
  call void @Voice_PlayWithSubtitle(ptr noundef %48, i32 noundef 33688, i32 noundef 26) #9, !dbg !3487
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 3232, !dbg !3488
  store i32 26, ptr %49, align 4, !dbg !3489
  %50 = load i32, ptr %14, align 4, !dbg !3490
  %51 = or i32 %50, 8, !dbg !3491
  store i32 %51, ptr %14, align 4, !dbg !3492
  br label %52, !dbg !3493

52:                                               ; preds = %27, %32, %22
    #dbg_value(ptr %0, !986, !DIExpression(), !3494)
    #dbg_value(ptr addrspace(271) poison, !987, !DIExpression(), !3494)
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 3248, !dbg !3496
    #dbg_value(ptr addrspace(271) poison, !989, !DIExpression(), !3494)
  call void @DcView_SetRowCallbacks(ptr noundef nonnull %24) #11, !dbg !3497
  call void @DcView_SetArrows(ptr noundef nonnull %24, ptr noundef nonnull %53) #11, !dbg !3498
    #dbg_assign(i1 poison, !778, !DIExpression(), !3417, ptr %6, !DIExpression(), !3499)
    #dbg_value(ptr %24, !776, !DIExpression(), !3499)
    #dbg_value(ptr %53, !777, !DIExpression(), !3499)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !3501
    #dbg_value(i32 14, !779, !DIExpression(), !3499)
  %54 = load i32, ptr %53, align 4, !dbg !3502
  %55 = mul nsw i32 %54, 181, !dbg !3503
  %56 = sdiv i32 %55, 14, !dbg !3504
    #dbg_value(i32 %56, !780, !DIExpression(), !3499)
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %6) #9, !dbg !3505
  call void @Flash_ClipSetScale(ptr noundef nonnull %24, ptr noundef nonnull %6, float noundef 1.000000e+00, float noundef 0x3FF367DCC0000000) #9, !dbg !3506
  call void @Flash_ClipSetOffset(ptr noundef nonnull %24, ptr noundef nonnull %6, i32 noundef 0, i32 noundef %56) #9, !dbg !3507
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !3508
  call void @DcView_SetRows(ptr noundef nonnull %24, ptr noundef nonnull %53) #11, !dbg !3509
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef null, ptr noundef nonnull @.str.67, ptr noundef nonnull %13) #9, !dbg !3510
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 3724, !dbg !3511
  %58 = load float, ptr %57, align 4, !dbg !3511
  call void @Flash_ClipSetAlpha(ptr noundef nonnull %24, ptr noundef nonnull %13, float noundef %58) #9, !dbg !3512
    #dbg_assign(i1 poison, !1634, !DIExpression(), !3416, ptr %5, !DIExpression(), !3513)
    #dbg_value(ptr %24, !1633, !DIExpression(), !3513)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !3515
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef nonnull @.str.26, ptr noundef nonnull @.str.27, ptr noundef nonnull %5) #9, !dbg !3516
  call void @Flash_ClipSetFlags(ptr noundef nonnull %24, ptr noundef nonnull %5, i32 noundef 2, i32 noundef 0) #9, !dbg !3517
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef nonnull @.str.28, ptr noundef nonnull @.str.29, ptr noundef nonnull %5) #9, !dbg !3518
  call void @Flash_ClipSetFlags(ptr noundef nonnull %24, ptr noundef nonnull %5, i32 noundef 2, i32 noundef 0) #9, !dbg !3519
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !3520
  call void @DcView_SetMenuText(ptr noundef nonnull %24) #11, !dbg !3521
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 3652, !dbg !3522
  call void @DcView_SetStatus(ptr noundef nonnull %24, ptr noundef nonnull %59) #11, !dbg !3523
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 3704, !dbg !3524
  %61 = load i32, ptr %60, align 4, !dbg !3524
    #dbg_assign(i1 poison, !1648, !DIExpression(), !3415, ptr %4, !DIExpression(), !3525)
    #dbg_value(ptr %24, !1646, !DIExpression(), !3525)
    #dbg_value(i32 %61, !1647, !DIExpression(), !3525)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !3527
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef null, ptr noundef nonnull @.str.30, ptr noundef nonnull %4) #9, !dbg !3528
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 1460, !dbg !3529
  call void @TextBox_AttachLine(ptr noundef nonnull %24, ptr noundef nonnull %4, i32 noundef 0, i32 noundef 0, i32 noundef %61, ptr noundef nonnull %62) #9, !dbg !3530
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef null, ptr noundef nonnull @.str.31, ptr noundef nonnull %4) #9, !dbg !3531
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 1600, !dbg !3532
  call void @TextBox_AttachLine(ptr noundef nonnull %24, ptr noundef nonnull %4, i32 noundef 0, i32 noundef 0, i32 noundef %61, ptr noundef nonnull %63) #9, !dbg !3533
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !3534
  call void @DcList_DrawItemPage(ptr noundef nonnull %0) #11, !dbg !3535
  call void @DcList_UpdateGuide(ptr noundef nonnull %0) #11, !dbg !3536
    #dbg_assign(i1 poison, !578, !DIExpression(), !3414, ptr %3, !DIExpression(), !3412)
    #dbg_value(ptr %0, !576, !DIExpression(), !3412)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3537
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3538
    #dbg_value(ptr addrspace(271) poison, !587, !DIExpression(), !3412)
  %64 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3539
  store i32 0, ptr %64, align 4, !dbg !3540, !DIAssignID !3541
    #dbg_assign(i32 0, !578, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3541, ptr %64, !DIExpression(), !3412)
  %65 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !3542
  store i32 64, ptr %65, align 4, !dbg !3543, !DIAssignID !3544
    #dbg_assign(i32 64, !578, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3544, ptr %65, !DIExpression(), !3412)
  store i32 0, ptr %3, align 4, !dbg !3545, !DIAssignID !3546
    #dbg_assign(i32 0, !578, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3546, ptr %3, !DIExpression(), !3412)
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3547
  store i32 64, ptr %66, align 4, !dbg !3548, !DIAssignID !3549
    #dbg_assign(i32 64, !578, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3549, ptr %66, !DIExpression(), !3412)
  call void @Flash_FindLabel(ptr noundef nonnull %24, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #9, !dbg !3550
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 3224, !dbg !3551
  call void @FlashAnim_Scroll(ptr noundef nonnull %24, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %67, ptr noundef null, float noundef 0xBFC3813800000000, float noundef 0.000000e+00) #9, !dbg !3552
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3553
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3553
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !3554
  %69 = load ptr addrspace(271), ptr %68, align 4, !dbg !3554
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !3555
  call void @Sprite_DrawPicture(ptr noundef %70, i32 noundef 0, i32 noundef 0, i32 noundef 128) #9, !dbg !3556
  call void @Flash_Draw(ptr noundef nonnull %24) #9, !dbg !3557
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 3232, !dbg !3558
  %72 = load i32, ptr %71, align 4, !dbg !3558
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %72) #9, !dbg !3559
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3560
  call void @Flash_Draw(ptr noundef nonnull %73) #9, !dbg !3561
    #dbg_value(ptr %0, !2629, !DIExpression(), !3562)
  call void @Dialog_Draw(i32 noundef 0) #9, !dbg !3564
    #dbg_value(ptr %0, !2581, !DIExpression(), !3565)
  call void @PassWin_Draw() #9, !dbg !3567
    #dbg_value(ptr %0, !2539, !DIExpression(), !3568)
    #dbg_value(ptr %0, !2255, !DIExpression(), !3570)
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 3680, !dbg !3572
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 3244, !dbg !3573
  %76 = load i32, ptr %75, align 4, !dbg !3573
  %77 = sext i32 %76 to i64, !dbg !3574
  %78 = getelementptr inbounds i16, ptr %74, i64 %77, !dbg !3574
  %79 = load i16, ptr %78, align 2, !dbg !3575
    #dbg_value(i16 %79, !2540, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3568)
  %80 = call i16 @llvm.umax.i16(i16 %79, i16 1), !dbg !3576
  %81 = zext i16 %80 to i32, !dbg !3576
  %82 = add nsw i32 %81, -1, !dbg !3576
    #dbg_value(i32 %82, !2540, !DIExpression(), !3568)
  call void @ItemHelp_Draw(i32 noundef %82) #9, !dbg !3577
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !3578
  ret void, !dbg !3579
}

; Function Attrs: noimplicitfloat
declare !dbg !3580 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3583 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3584 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_Term(ptr noundef %0) local_unnamed_addr #0 !dbg !3587 {
    #dbg_value(ptr %0, !3589, !DIExpression(), !3591)
    #dbg_value(i32 0, !3590, !DIExpression(), !3591)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 20
    #dbg_value(i32 0, !3590, !DIExpression(), !3591)
    #dbg_value(i64 0, !3590, !DIExpression(), !3591)
  tail call void @Flash_Destroy(ptr noundef nonnull %2) #9, !dbg !3592
    #dbg_value(i64 1, !3590, !DIExpression(), !3591)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3595
  tail call void @Flash_Destroy(ptr noundef nonnull %3) #9, !dbg !3592
    #dbg_value(i64 2, !3590, !DIExpression(), !3591)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3596
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3596
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !3598
  br i1 %6, label %9, label %7, !dbg !3599

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3600
  tail call void @Heap_Free(ptr noundef %8) #9, !dbg !3602
  store ptr addrspace(271) null, ptr %4, align 4, !dbg !3603
  br label %9, !dbg !3604

9:                                                ; preds = %7, %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3605
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !3605
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !3607
  br i1 %12, label %15, label %13, !dbg !3608

13:                                               ; preds = %9
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3609
  tail call void @Heap_Free(ptr noundef %14) #9, !dbg !3611
  store ptr addrspace(271) null, ptr %10, align 4, !dbg !3612
  br label %15, !dbg !3613

15:                                               ; preds = %13, %9
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3614
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !3614
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !3616
  br i1 %18, label %21, label %19, !dbg !3617

19:                                               ; preds = %15
  %20 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3618
  tail call void @Heap_Free(ptr noundef %20) #9, !dbg !3620
  store ptr addrspace(271) null, ptr %16, align 4, !dbg !3621
  br label %21, !dbg !3622

21:                                               ; preds = %19, %15
  tail call void @PassWin_Term() #9, !dbg !3623
  tail call void @Dialog_Term() #9, !dbg !3624
  tail call void @MsgWin_Term() #9, !dbg !3625
  tail call void @ItemHelp_Term() #9, !dbg !3626
  ret void, !dbg !3627
}

; Function Attrs: noimplicitfloat
declare !dbg !3628 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3629 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3630 dso_local void @PassWin_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3631 dso_local void @Dialog_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3632 dso_local void @MsgWin_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3633 dso_local void @ItemHelp_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcList_Input(ptr noundef %0) local_unnamed_addr #0 !dbg !3634 {
    #dbg_value(ptr %0, !3636, !DIExpression(), !3637)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3638
  %3 = load i32, ptr %2, align 4, !dbg !3638
  %4 = and i32 %3, 2, !dbg !3640
  %5 = icmp eq i32 %4, 0, !dbg !3641
  br i1 %5, label %27, label %6, !dbg !3642

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3716, !dbg !3643
  %8 = load i32, ptr %7, align 4, !dbg !3643
  %9 = and i32 %8, 16, !dbg !3645
  %10 = icmp eq i32 %9, 0, !dbg !3646
  br i1 %10, label %11, label %27, !dbg !3647

11:                                               ; preds = %6
  %12 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !3648
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !3650
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !3650
  %15 = and i32 %14, 256, !dbg !3651
  %16 = icmp eq i32 %15, 0, !dbg !3652
  br i1 %16, label %17, label %27, !dbg !3653

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3236, !dbg !3654
  %19 = load i32, ptr %18, align 4, !dbg !3655
  switch i32 %19, label %27 [
    i32 0, label %20
    i32 1, label %21
    i32 2, label %22
    i32 3, label %23
    i32 4, label %24
    i32 5, label %25
    i32 6, label %26
  ], !dbg !3656

20:                                               ; preds = %17
  tail call void @DcList_InputList(ptr noundef nonnull %0) #11, !dbg !3657
  br label %27, !dbg !3659

21:                                               ; preds = %17
  tail call void @DcList_InputMenu(ptr noundef nonnull %0) #11, !dbg !3660
  br label %27, !dbg !3661

22:                                               ; preds = %17
  tail call void @DcList_InputItems(ptr noundef nonnull %0) #11, !dbg !3662
  br label %27, !dbg !3663

23:                                               ; preds = %17
  tail call void @DcList_InputItemHelp(ptr noundef nonnull %0) #11, !dbg !3664
  br label %27, !dbg !3665

24:                                               ; preds = %17
  tail call void @DcList_InputPassword(ptr noundef nonnull %0) #11, !dbg !3666
  br label %27, !dbg !3667

25:                                               ; preds = %17
  tail call void @DcList_InputDialog(ptr noundef nonnull %0) #11, !dbg !3668
  br label %27, !dbg !3669

26:                                               ; preds = %17
  tail call void @DcList_InputDeleted(ptr noundef nonnull %0) #11, !dbg !3670
  br label %27, !dbg !3671

27:                                               ; preds = %11, %6, %1, %17, %26, %25, %24, %23, %22, %21, %20
  ret void, !dbg !3672
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @DcList_CheckLeave(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !3673 {
    #dbg_value(ptr %0, !3677, !DIExpression(), !3678)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3716, !dbg !3679
  %3 = load i32, ptr %2, align 4, !dbg !3679
  %4 = and i32 %3, 16, !dbg !3681
  %5 = icmp eq i32 %4, 0, !dbg !3682
  br i1 %5, label %16, label %6, !dbg !3683

6:                                                ; preds = %1
  %7 = and i32 %3, 32, !dbg !3684
  %8 = icmp eq i32 %7, 0, !dbg !3687
  br i1 %8, label %9, label %12, !dbg !3688

9:                                                ; preds = %6
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #9, !dbg !3689
  %10 = load i32, ptr %2, align 4, !dbg !3691
  %11 = or i32 %10, 32, !dbg !3692
  store i32 %11, ptr %2, align 4, !dbg !3693
  br label %12, !dbg !3694

12:                                               ; preds = %9, %6
  %13 = tail call i32 @ColorFade_IsFadingOut() #9, !dbg !3695
  %14 = icmp eq i32 %13, 0, !dbg !3697
  br i1 %14, label %16, label %15, !dbg !3698

15:                                               ; preds = %12
  tail call void @Voice_FadeOutStep(i32 noundef 0) #9, !dbg !3699
  tail call void @Bgm_FadeOutStep() #9, !dbg !3701
  br label %16, !dbg !3702

16:                                               ; preds = %1, %15, %12
  %17 = phi i32 [ 1, %12 ], [ 0, %15 ], [ 0, %1 ], !dbg !3678
  ret i32 %17, !dbg !3703
}

; Function Attrs: noimplicitfloat
declare !dbg !3704 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3705 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3706 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3707 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @DcList_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !3708 {
  %2 = alloca %struct.DcList, align 4, !DIAssignID !3712
    #dbg_assign(i1 poison, !3711, !DIExpression(), !3712, ptr %2, !DIExpression(), !3713)
    #dbg_value(i32 %0, !3710, !DIExpression(), !3713)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3714
  %3 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 3728) #9, !dbg !3715
    #dbg_value(ptr %2, !495, !DIExpression(), !3716)
    #dbg_value(ptr %2, !383, !DIExpression(DW_OP_plus_uconst, 20, DW_OP_stack_value), !3718)
  %4 = call i32 @Rand_Range(i32 noundef 32) #9, !dbg !3720
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 332, !dbg !3721
  store i32 %4, ptr %5, align 4, !dbg !3722, !DIAssignID !3723
    #dbg_assign(i32 %4, !3711, !DIExpression(DW_OP_LLVM_fragment, 2656, 32), !3723, ptr %5, !DIExpression(), !3713)
    #dbg_value(ptr %2, !404, !DIExpression(DW_OP_plus_uconst, 3248, DW_OP_stack_value), !3724)
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 3256, !dbg !3726
  store i32 -1, ptr %6, align 4, !dbg !3727, !DIAssignID !3728
    #dbg_assign(i32 -1, !3711, !DIExpression(DW_OP_LLVM_fragment, 26048, 32), !3728, ptr %6, !DIExpression(), !3713)
    #dbg_value(i32 0, !405, !DIExpression(), !3724)
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 3260
    #dbg_value(i64 0, !405, !DIExpression(), !3724)
    #dbg_value(i64 0, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %8 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !3730
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11584, !dbg !3731
  %p32fix.29 = addrspacecast ptr addrspace(271) %9 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %7, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.29, i64 28, i1 false), !dbg !3732, !DIAssignID !3733
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 26080, 224), !3733, ptr %7, !DIExpression(), !3713)
    #dbg_value(i64 1, !405, !DIExpression(), !3724)
    #dbg_value(i64 28, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 3288, !dbg !3734
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11612, !dbg !3731
  %p32fix.30 = addrspacecast ptr addrspace(271) %11 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %10, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.30, i64 28, i1 false), !dbg !3735, !DIAssignID !3736
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 26304, 224), !3736, ptr %10, !DIExpression(), !3713)
    #dbg_value(i64 2, !405, !DIExpression(), !3724)
    #dbg_value(i64 56, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 3316, !dbg !3734
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11640, !dbg !3731
  %p32fix.31 = addrspacecast ptr addrspace(271) %13 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %12, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.31, i64 28, i1 false), !dbg !3737, !DIAssignID !3738
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 26528, 224), !3738, ptr %12, !DIExpression(), !3713)
    #dbg_value(i64 3, !405, !DIExpression(), !3724)
    #dbg_value(i64 84, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 3344, !dbg !3734
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11668, !dbg !3731
  %p32fix.32 = addrspacecast ptr addrspace(271) %15 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %14, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.32, i64 28, i1 false), !dbg !3739, !DIAssignID !3740
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 26752, 224), !3740, ptr %14, !DIExpression(), !3713)
    #dbg_value(i64 4, !405, !DIExpression(), !3724)
    #dbg_value(i64 112, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 3372, !dbg !3734
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11696, !dbg !3731
  %p32fix.33 = addrspacecast ptr addrspace(271) %17 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %16, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.33, i64 28, i1 false), !dbg !3741, !DIAssignID !3742
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 26976, 224), !3742, ptr %16, !DIExpression(), !3713)
    #dbg_value(i64 5, !405, !DIExpression(), !3724)
    #dbg_value(i64 140, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 3400, !dbg !3734
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11724, !dbg !3731
  %p32fix.34 = addrspacecast ptr addrspace(271) %19 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %18, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.34, i64 28, i1 false), !dbg !3743, !DIAssignID !3744
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 27200, 224), !3744, ptr %18, !DIExpression(), !3713)
    #dbg_value(i64 6, !405, !DIExpression(), !3724)
    #dbg_value(i64 168, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 3428, !dbg !3734
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11752, !dbg !3731
  %p32fix.35 = addrspacecast ptr addrspace(271) %21 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %20, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.35, i64 28, i1 false), !dbg !3745, !DIAssignID !3746
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 27424, 224), !3746, ptr %20, !DIExpression(), !3713)
    #dbg_value(i64 7, !405, !DIExpression(), !3724)
    #dbg_value(i64 196, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 3456, !dbg !3734
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11780, !dbg !3731
  %p32fix.36 = addrspacecast ptr addrspace(271) %23 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %22, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.36, i64 28, i1 false), !dbg !3747, !DIAssignID !3748
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 27648, 224), !3748, ptr %22, !DIExpression(), !3713)
    #dbg_value(i64 8, !405, !DIExpression(), !3724)
    #dbg_value(i64 224, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 3484, !dbg !3734
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11808, !dbg !3731
  %p32fix.37 = addrspacecast ptr addrspace(271) %25 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %24, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.37, i64 28, i1 false), !dbg !3749, !DIAssignID !3750
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 27872, 224), !3750, ptr %24, !DIExpression(), !3713)
    #dbg_value(i64 9, !405, !DIExpression(), !3724)
    #dbg_value(i64 252, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 3512, !dbg !3734
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11836, !dbg !3731
  %p32fix.38 = addrspacecast ptr addrspace(271) %27 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %26, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.38, i64 28, i1 false), !dbg !3751, !DIAssignID !3752
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 28096, 224), !3752, ptr %26, !DIExpression(), !3713)
    #dbg_value(i64 10, !405, !DIExpression(), !3724)
    #dbg_value(i64 280, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 3540, !dbg !3734
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11864, !dbg !3731
  %p32fix.39 = addrspacecast ptr addrspace(271) %29 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %28, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.39, i64 28, i1 false), !dbg !3753, !DIAssignID !3754
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 28320, 224), !3754, ptr %28, !DIExpression(), !3713)
    #dbg_value(i64 11, !405, !DIExpression(), !3724)
    #dbg_value(i64 308, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 3568, !dbg !3734
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11892, !dbg !3731
  %p32fix.40 = addrspacecast ptr addrspace(271) %31 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %30, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.40, i64 28, i1 false), !dbg !3755, !DIAssignID !3756
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 28544, 224), !3756, ptr %30, !DIExpression(), !3713)
    #dbg_value(i64 12, !405, !DIExpression(), !3724)
    #dbg_value(i64 336, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 3596, !dbg !3734
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11920, !dbg !3731
  %p32fix.41 = addrspacecast ptr addrspace(271) %33 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %32, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.41, i64 28, i1 false), !dbg !3757, !DIAssignID !3758
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 28768, 224), !3758, ptr %32, !DIExpression(), !3713)
    #dbg_value(i64 13, !405, !DIExpression(), !3724)
    #dbg_value(i64 364, !406, !DIExpression(DW_OP_plus_uconst, 11584, DW_OP_stack_value), !3729)
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 3624, !dbg !3734
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 11948, !dbg !3731
  %p32fix.42 = addrspacecast ptr addrspace(271) %35 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %34, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.42, i64 28, i1 false), !dbg !3759, !DIAssignID !3760
    #dbg_assign(i1 poison, !3711, !DIExpression(DW_OP_LLVM_fragment, 28992, 224), !3760, ptr %34, !DIExpression(), !3713)
    #dbg_value(i64 14, !405, !DIExpression(), !3724)
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 3708, !dbg !3761
  store i32 30, ptr %36, align 4, !dbg !3762, !DIAssignID !3763
    #dbg_assign(i32 30, !3711, !DIExpression(DW_OP_LLVM_fragment, 29664, 32), !3763, ptr %36, !DIExpression(), !3713)
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3764
  store i32 %0, ptr %37, align 4, !dbg !3765, !DIAssignID !3766
    #dbg_assign(i32 %0, !3711, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !3766, ptr %37, !DIExpression(), !3713)
  call void @DcList_Init(ptr noundef nonnull %2) #11, !dbg !3767
  call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #9, !dbg !3768
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 64
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 3716
  br label %41, !dbg !3769

41:                                               ; preds = %55, %1
  call void @Gfx_BeginFrame() #9, !dbg !3770
  call void @Pad_Update() #9, !dbg !3772
  call void @ColorFade_Update() #9, !dbg !3773
  call void @Snd_Update() #9, !dbg !3774
    #dbg_value(ptr %2, !2844, !DIExpression(), !3775)
    #dbg_value(i32 0, !2845, !DIExpression(), !3775)
    #dbg_value(i64 0, !2845, !DIExpression(), !3775)
  call void @Flash_Advance(ptr noundef nonnull %38) #9, !dbg !3777
    #dbg_value(i64 1, !2845, !DIExpression(), !3775)
  call void @Flash_Advance(ptr noundef nonnull %39) #9, !dbg !3777
    #dbg_value(i64 2, !2845, !DIExpression(), !3775)
  call void @DcList_Draw(ptr noundef nonnull %2) #11, !dbg !3778
  call void @ColorFade_Draw() #9, !dbg !3779
  call void @Gfx_EndFrame(i32 noundef 1) #9, !dbg !3780
  call void @Dma_Flush() #9, !dbg !3781
  call void @File_Stub264D90() #9, !dbg !3782
    #dbg_value(ptr %2, !3677, !DIExpression(), !3783)
  %42 = load i32, ptr %40, align 4, !dbg !3786
  %43 = and i32 %42, 16, !dbg !3787
  %44 = icmp eq i32 %43, 0, !dbg !3788
  br i1 %44, label %55, label %45, !dbg !3789

45:                                               ; preds = %41
  %46 = and i32 %42, 32, !dbg !3790
  %47 = icmp eq i32 %46, 0, !dbg !3791
  br i1 %47, label %48, label %51, !dbg !3792

48:                                               ; preds = %45
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #9, !dbg !3793
  %49 = load i32, ptr %40, align 4, !dbg !3794
  %50 = or i32 %49, 32, !dbg !3795
  store i32 %50, ptr %40, align 4, !dbg !3796, !DIAssignID !3797
    #dbg_assign(i32 %50, !3711, !DIExpression(DW_OP_LLVM_fragment, 29728, 32), !3797, ptr %40, !DIExpression(), !3713)
  br label %51, !dbg !3798

51:                                               ; preds = %48, %45
  %52 = call i32 @ColorFade_IsFadingOut() #9, !dbg !3799
  %53 = icmp eq i32 %52, 0, !dbg !3800
  br i1 %53, label %56, label %54, !dbg !3801

54:                                               ; preds = %51
  call void @Voice_FadeOutStep(i32 noundef 0) #9, !dbg !3802
  call void @Bgm_FadeOutStep() #9, !dbg !3803
  br label %55, !dbg !3804

55:                                               ; preds = %54, %41
  call void @DcList_Input(ptr noundef nonnull %2) #11, !dbg !3805
  call void @DcList_UpdateFace(ptr noundef nonnull %2) #11, !dbg !3806
  br label %41, !dbg !3769, !llvm.loop !3807

56:                                               ; preds = %51
  call void @DcList_Term(ptr noundef nonnull %2) #11, !dbg !3809
  call void @Dma_ResetBuffers() #9, !dbg !3810
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 3228, !dbg !3811
  %58 = load i32, ptr %57, align 4, !dbg !3812
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3813
  ret i32 %58, !dbg !3814
}

; Function Attrs: noimplicitfloat
declare !dbg !3815 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3818 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3819 dso_local void @Gfx_BeginFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3820 dso_local void @Pad_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3822 dso_local void @ColorFade_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3823 dso_local void @Snd_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3824 dso_local void @ColorFade_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3825 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3826 dso_local void @Dma_Flush() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3827 dso_local void @File_Stub264D90() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3828 dso_local void @Dma_ResetBuffers() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3829 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3832 dso_local void @File_CancelRequests() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3833 dso_local ptr @File_Request(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr writeonly captures(none), ptr readonly captures(none), i64, i1 immarg) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i16 @llvm.umax.i16(i16, i16) #8

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!148}
!llvm.module.flags = !{!329, !330, !331, !332, !333, !334, !335}
!llvm.ident = !{!336}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 84, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/menu/menu_y_b.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 18)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 86, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 20)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 104, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 13)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 125, type: !3, isLocal: true, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 139, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 15)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 140, type: !9, isLocal: true, isDefinition: true)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !2, line: 142, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 17)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !2, line: 143, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 22)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !2, line: 178, type: !9, isLocal: true, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !2, line: 191, type: !40, isLocal: true, isDefinition: true)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 12)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !2, line: 193, type: !14, isLocal: true, isDefinition: true)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !2, line: 248, type: !28, isLocal: true, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !2, line: 250, type: !28, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !2, line: 287, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 6)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !2, line: 316, type: !56, isLocal: true, isDefinition: true)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 19)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !2, line: 336, type: !28, isLocal: true, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !2, line: 352, type: !9, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !2, line: 370, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 21)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !2, line: 417, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 14)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(scope: null, file: !2, line: 418, type: !75, isLocal: true, isDefinition: true)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 16)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(scope: null, file: !2, line: 419, type: !28, isLocal: true, isDefinition: true)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !2, line: 433, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 224, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 28)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !2, line: 435, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 26)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !2, line: 439, type: !56, isLocal: true, isDefinition: true)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(scope: null, file: !2, line: 445, type: !94, isLocal: true, isDefinition: true)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 216, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 27)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(scope: null, file: !2, line: 464, type: !9, isLocal: true, isDefinition: true)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !2, line: 498, type: !75, isLocal: true, isDefinition: true)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !2, line: 498, type: !70, isLocal: true, isDefinition: true)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !2, line: 500, type: !75, isLocal: true, isDefinition: true)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !2, line: 500, type: !70, isLocal: true, isDefinition: true)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(scope: null, file: !2, line: 508, type: !21, isLocal: true, isDefinition: true)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !2, line: 510, type: !21, isLocal: true, isDefinition: true)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !2, line: 553, type: !28, isLocal: true, isDefinition: true)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !2, line: 574, type: !115, isLocal: true, isDefinition: true)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 10)
!118 = !DIGlobalVariableExpression(var: !119, expr: !DIExpression())
!119 = distinct !DIGlobalVariable(scope: null, file: !2, line: 599, type: !65, isLocal: true, isDefinition: true)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !2, line: 718, type: !70, isLocal: true, isDefinition: true)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !2, line: 722, type: !21, isLocal: true, isDefinition: true)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !2, line: 737, type: !3, isLocal: true, isDefinition: true)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !2, line: 748, type: !9, isLocal: true, isDefinition: true)
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(scope: null, file: !2, line: 751, type: !3, isLocal: true, isDefinition: true)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !2, line: 753, type: !28, isLocal: true, isDefinition: true)
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(scope: null, file: !2, line: 780, type: !134, isLocal: true, isDefinition: true)
!134 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 200, elements: !135)
!135 = !{!136}
!136 = !DISubrange(count: 25)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(scope: null, file: !2, line: 782, type: !139, isLocal: true, isDefinition: true)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !140)
!140 = !{!141}
!141 = !DISubrange(count: 23)
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(scope: null, file: !2, line: 822, type: !70, isLocal: true, isDefinition: true)
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1123, type: !28, isLocal: true, isDefinition: true)
!146 = !DIGlobalVariableExpression(var: !147, expr: !DIExpression())
!147 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1137, type: !3, isLocal: true, isDefinition: true)
!148 = distinct !DICompileUnit(language: DW_LANG_C89, file: !149, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !150, globals: !245, splitDebugInlining: false, nameTableKind: None)
!149 = !DIFile(filename: "/src/src/menu/menu_y_b.c", directory: "/src")
!150 = !{!151, !169, !172, !183, !158, !186, !201, !221, !164, !231}
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 32)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZSaveRec", file: !153, line: 87, baseType: !154)
!153 = !DIFile(filename: "include/menu/menu_z.h", directory: "/src")
!154 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZSaveRec", file: !153, line: 81, size: 224, elements: !155)
!155 = !{!156, !163, !166, !167, !168}
!156 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !154, file: !153, line: 82, baseType: !157, size: 128)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !158, size: 128, elements: !161)
!158 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !159, line: 16, baseType: !160)
!159 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!160 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!161 = !{!162}
!162 = !DISubrange(count: 8)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !154, file: !153, line: 83, baseType: !164, size: 32, offset: 128)
!164 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !159, line: 17, baseType: !165)
!165 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !154, file: !153, line: 84, baseType: !158, size: 16, offset: 160)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !154, file: !153, line: 85, baseType: !158, size: 16, offset: 176)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !154, file: !153, line: 86, baseType: !164, size: 32, offset: 192)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 32)
!170 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !159, line: 14, baseType: !171)
!171 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!172 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !173, size: 32)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZChrEntry", file: !153, line: 326, baseType: !174)
!174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZChrEntry", file: !153, line: 322, size: 480, elements: !175)
!175 = !{!176, !178, !179}
!176 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !174, file: !153, line: 323, baseType: !177, size: 64)
!177 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 64, elements: !161)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !174, file: !153, line: 324, baseType: !158, size: 16, offset: 64)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unkA", scope: !174, file: !153, line: 325, baseType: !180, size: 400, offset: 80)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 400, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 50)
!183 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 32)
!184 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !159, line: 18, baseType: !185)
!185 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZSave", file: !153, line: 121, baseType: !188)
!188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZSave", file: !153, line: 116, size: 95808, elements: !189)
!189 = !{!190, !194, !195, !199}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !188, file: !153, line: 117, baseType: !191, size: 36928)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 36928, elements: !192)
!192 = !{!193}
!193 = !DISubrange(count: 4616)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "dcFlags", scope: !188, file: !153, line: 118, baseType: !164, size: 32, offset: 36928)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unk120C", scope: !188, file: !153, line: 119, baseType: !196, size: 55712, offset: 36960)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 55712, elements: !197)
!197 = !{!198}
!198 = !DISubrange(count: 6964)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !188, file: !153, line: 120, baseType: !200, size: 3136, offset: 92672)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !152, size: 3136, elements: !71)
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !202, size: 32)
!202 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZProgress", file: !153, line: 110, baseType: !203)
!203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZProgress", file: !153, line: 100, size: 13536, elements: !204)
!204 = !{!205, !206, !207, !212, !213, !214, !218, !219, !220}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !203, file: !153, line: 101, baseType: !164, size: 32)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !203, file: !153, line: 102, baseType: !164, size: 32, offset: 32)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !203, file: !153, line: 103, baseType: !208, size: 96, offset: 64)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !209, size: 96, elements: !210)
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!210 = !{!211}
!211 = !DISubrange(count: 3)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !203, file: !153, line: 104, baseType: !164, size: 32, offset: 160)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !203, file: !153, line: 105, baseType: !164, size: 32, offset: 192)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !203, file: !153, line: 106, baseType: !215, size: 13216, offset: 224)
!215 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 13216, elements: !216)
!216 = !{!217}
!217 = !DISubrange(count: 1652)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "dcVisits", scope: !203, file: !153, line: 107, baseType: !164, size: 32, offset: 13440)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "dcCursor", scope: !203, file: !153, line: 108, baseType: !164, size: 32, offset: 13472)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "unk698", scope: !203, file: !153, line: 109, baseType: !164, size: 32, offset: 13504)
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 32)
!222 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !223, line: 50, baseType: !224)
!223 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !223, line: 47, size: 160, elements: !225)
!225 = !{!226, !230}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !224, file: !223, line: 48, baseType: !227, size: 128)
!227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !164, size: 128, elements: !228)
!228 = !{!229}
!229 = !DISubrange(count: 4)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !224, file: !223, line: 49, baseType: !169, size: 32, offset: 128)
!231 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !232, size: 32)
!232 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZItemEntry", file: !153, line: 76, baseType: !233)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZItemEntry", file: !153, line: 71, size: 320, elements: !234)
!234 = !{!235, !236, !240, !241}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !233, file: !153, line: 72, baseType: !170, size: 8)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !233, file: !153, line: 73, baseType: !237, size: 16, offset: 8)
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 16, elements: !238)
!238 = !{!239}
!239 = !DISubrange(count: 2)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !233, file: !153, line: 74, baseType: !170, size: 8, offset: 24)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !233, file: !153, line: 75, baseType: !242, size: 288, offset: 32)
!242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 288, elements: !243)
!243 = !{!244}
!244 = !DISubrange(count: 36)
!245 = !{!0, !7, !12, !17, !19, !24, !26, !31, !36, !38, !43, !45, !47, !49, !54, !59, !61, !63, !68, !73, !78, !80, !85, !90, !92, !97, !99, !101, !103, !105, !107, !109, !111, !113, !118, !120, !122, !124, !126, !128, !130, !132, !137, !142, !246, !251, !256, !261, !266, !271, !276, !278, !283, !288, !293, !298, !300, !302, !304, !309, !311, !313, !318, !320, !322, !324, !144, !146}
!246 = !DIGlobalVariableExpression(var: !247, expr: !DIExpression())
!247 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1005, type: !248, isLocal: true, isDefinition: true)
!248 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 440, elements: !249)
!249 = !{!250}
!250 = !DISubrange(count: 55)
!251 = !DIGlobalVariableExpression(var: !252, expr: !DIExpression())
!252 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1009, type: !253, isLocal: true, isDefinition: true)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 416, elements: !254)
!254 = !{!255}
!255 = !DISubrange(count: 52)
!256 = !DIGlobalVariableExpression(var: !257, expr: !DIExpression())
!257 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1017, type: !258, isLocal: true, isDefinition: true)
!258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 448, elements: !259)
!259 = !{!260}
!260 = !DISubrange(count: 56)
!261 = !DIGlobalVariableExpression(var: !262, expr: !DIExpression())
!262 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1019, type: !263, isLocal: true, isDefinition: true)
!263 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 480, elements: !264)
!264 = !{!265}
!265 = !DISubrange(count: 60)
!266 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression())
!267 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1037, type: !268, isLocal: true, isDefinition: true)
!268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 512, elements: !269)
!269 = !{!270}
!270 = !DISubrange(count: 64)
!271 = !DIGlobalVariableExpression(var: !272, expr: !DIExpression())
!272 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1043, type: !273, isLocal: true, isDefinition: true)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 456, elements: !274)
!274 = !{!275}
!275 = !DISubrange(count: 57)
!276 = !DIGlobalVariableExpression(var: !277, expr: !DIExpression())
!277 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1052, type: !258, isLocal: true, isDefinition: true)
!278 = !DIGlobalVariableExpression(var: !279, expr: !DIExpression())
!279 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1054, type: !280, isLocal: true, isDefinition: true)
!280 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 504, elements: !281)
!281 = !{!282}
!282 = !DISubrange(count: 63)
!283 = !DIGlobalVariableExpression(var: !284, expr: !DIExpression())
!284 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1066, type: !285, isLocal: true, isDefinition: true)
!285 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 536, elements: !286)
!286 = !{!287}
!287 = !DISubrange(count: 67)
!288 = !DIGlobalVariableExpression(var: !289, expr: !DIExpression())
!289 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1068, type: !290, isLocal: true, isDefinition: true)
!290 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 552, elements: !291)
!291 = !{!292}
!292 = !DISubrange(count: 69)
!293 = !DIGlobalVariableExpression(var: !294, expr: !DIExpression())
!294 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1074, type: !295, isLocal: true, isDefinition: true)
!295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 472, elements: !296)
!296 = !{!297}
!297 = !DISubrange(count: 59)
!298 = !DIGlobalVariableExpression(var: !299, expr: !DIExpression())
!299 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1076, type: !248, isLocal: true, isDefinition: true)
!300 = !DIGlobalVariableExpression(var: !301, expr: !DIExpression())
!301 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1077, type: !248, isLocal: true, isDefinition: true)
!302 = !DIGlobalVariableExpression(var: !303, expr: !DIExpression())
!303 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1094, type: !263, isLocal: true, isDefinition: true)
!304 = !DIGlobalVariableExpression(var: !305, expr: !DIExpression())
!305 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1099, type: !306, isLocal: true, isDefinition: true)
!306 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 408, elements: !307)
!307 = !{!308}
!308 = !DISubrange(count: 51)
!309 = !DIGlobalVariableExpression(var: !310, expr: !DIExpression())
!310 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1100, type: !248, isLocal: true, isDefinition: true)
!311 = !DIGlobalVariableExpression(var: !312, expr: !DIExpression())
!312 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1103, type: !263, isLocal: true, isDefinition: true)
!313 = !DIGlobalVariableExpression(var: !314, expr: !DIExpression())
!314 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1104, type: !315, isLocal: true, isDefinition: true)
!315 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 488, elements: !316)
!316 = !{!317}
!317 = !DISubrange(count: 61)
!318 = !DIGlobalVariableExpression(var: !319, expr: !DIExpression())
!319 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1105, type: !280, isLocal: true, isDefinition: true)
!320 = !DIGlobalVariableExpression(var: !321, expr: !DIExpression())
!321 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1106, type: !263, isLocal: true, isDefinition: true)
!322 = !DIGlobalVariableExpression(var: !323, expr: !DIExpression())
!323 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1107, type: !273, isLocal: true, isDefinition: true)
!324 = !DIGlobalVariableExpression(var: !325, expr: !DIExpression())
!325 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1108, type: !326, isLocal: true, isDefinition: true)
!326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 432, elements: !327)
!327 = !{!328}
!328 = !DISubrange(count: 54)
!329 = !{i32 7, !"Dwarf Version", i32 4}
!330 = !{i32 2, !"Debug Info Version", i32 3}
!331 = !{i32 1, !"wchar_size", i32 2}
!332 = !{i32 8, !"PIC Level", i32 2}
!333 = !{i32 7, !"uwtable", i32 2}
!334 = !{i32 1, !"MaxTLSAlign", i32 65536}
!335 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!336 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!337 = distinct !DISubprogram(name: "DcView_InitBlink", scope: !2, file: !2, line: 50, type: !338, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !382, keyInstructions: true)
!338 = !DISubroutineType(types: !339)
!339 = !{null, !340}
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 64)
!341 = !DIDerivedType(tag: DW_TAG_typedef, name: "DcView", file: !153, line: 167, baseType: !342)
!342 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DcView", file: !153, line: 152, size: 24960, elements: !343)
!343 = !{!344, !357, !358, !362, !364, !365, !366, !375, !376, !377, !378, !379, !380}
!344 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !342, file: !153, line: 153, baseType: !345, size: 704)
!345 = !DICompositeType(tag: DW_TAG_array_type, baseType: !346, size: 704, elements: !238)
!346 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !223, line: 27, baseType: !347)
!347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !223, line: 20, size: 352, elements: !348)
!348 = !{!349, !350, !352, !353, !354, !355}
!349 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !347, file: !223, line: 21, baseType: !169, size: 32)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !347, file: !223, line: 22, baseType: !351, size: 32, offset: 32)
!351 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !209, size: 32)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !347, file: !223, line: 23, baseType: !184, size: 32, offset: 64)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !347, file: !223, line: 24, baseType: !184, size: 32, offset: 96)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !347, file: !223, line: 25, baseType: !184, size: 32, offset: 128)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !347, file: !223, line: 26, baseType: !356, size: 192, offset: 160)
!356 = !DICompositeType(tag: DW_TAG_array_type, baseType: !164, size: 192, elements: !52)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !342, file: !153, line: 155, baseType: !221, size: 32, offset: 704)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !342, file: !153, line: 156, baseType: !359, size: 1216, offset: 736)
!359 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 1216, elements: !360)
!360 = !{!361}
!361 = !DISubrange(count: 38)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "tex1", scope: !342, file: !153, line: 157, baseType: !363, size: 544, offset: 1952)
!363 = !DICompositeType(tag: DW_TAG_array_type, baseType: !169, size: 544, elements: !29)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !342, file: !153, line: 158, baseType: !164, size: 32, offset: 2496)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !342, file: !153, line: 159, baseType: !164, size: 32, offset: 2528)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "nameBox", scope: !342, file: !153, line: 160, baseType: !367, size: 4480, offset: 2560)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !368, size: 4480, elements: !228)
!368 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !223, line: 270, baseType: !369)
!369 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !223, line: 268, size: 1120, elements: !370)
!370 = !{!371}
!371 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !369, file: !223, line: 269, baseType: !372, size: 1120)
!372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 1120, elements: !373)
!373 = !{!374}
!374 = !DISubrange(count: 140)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "formBox", scope: !342, file: !153, line: 161, baseType: !367, size: 4480, offset: 7040)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "nameBoxB", scope: !342, file: !153, line: 162, baseType: !368, size: 1120, offset: 11520)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "formBoxB", scope: !342, file: !153, line: 163, baseType: !368, size: 1120, offset: 12640)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "nameBoxL", scope: !342, file: !153, line: 164, baseType: !368, size: 1120, offset: 13760)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "formBoxL", scope: !342, file: !153, line: 165, baseType: !368, size: 1120, offset: 14880)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "itemBox", scope: !342, file: !153, line: 166, baseType: !381, size: 8960, offset: 16000)
!381 = !DICompositeType(tag: DW_TAG_array_type, baseType: !368, size: 8960, elements: !161)
!382 = !{!383}
!383 = !DILocalVariable(name: "v", arg: 1, scope: !337, file: !2, line: 50, type: !340)
!384 = !DILocation(line: 0, scope: !337)
!385 = !DILocation(line: 51, column: 16, scope: !337, atomGroup: 1, atomRank: 2)
!386 = !DILocation(line: 51, column: 8, scope: !337)
!387 = !DILocation(line: 51, column: 14, scope: !337, atomGroup: 1, atomRank: 1)
!388 = !DILocation(line: 52, column: 1, scope: !337, atomGroup: 2, atomRank: 1)
!389 = !DISubprogram(name: "Rand_Range", scope: !223, file: !223, line: 98, type: !390, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = !DISubroutineType(types: !391)
!391 = !{!184, !184}
!392 = distinct !DISubprogram(name: "DcChars_Load", scope: !2, file: !2, line: 55, type: !393, scopeLine: 55, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !403, keyInstructions: true)
!393 = !DISubroutineType(types: !394)
!394 = !{null, !395}
!395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !396, size: 64)
!396 = !DIDerivedType(tag: DW_TAG_typedef, name: "DcChars", file: !153, line: 138, baseType: !397)
!397 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DcChars", file: !153, line: 133, size: 3232, elements: !398)
!398 = !{!399, !400, !401, !402}
!399 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !397, file: !153, line: 134, baseType: !164, size: 32)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !397, file: !153, line: 135, baseType: !164, size: 32, offset: 32)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "extra", scope: !397, file: !153, line: 136, baseType: !164, size: 32, offset: 64)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !397, file: !153, line: 137, baseType: !200, size: 3136, offset: 96)
!403 = !{!404, !405, !406}
!404 = !DILocalVariable(name: "c", arg: 1, scope: !392, file: !2, line: 55, type: !395)
!405 = !DILocalVariable(name: "i", scope: !392, file: !2, line: 56, type: !164)
!406 = !DILocalVariable(name: "off", scope: !407, file: !2, line: 61, type: !164)
!407 = distinct !DILexicalBlock(scope: !408, file: !2, line: 59, column: 30)
!408 = distinct !DILexicalBlock(scope: !392, file: !2, line: 59, column: 5)
!409 = !DILocation(line: 0, scope: !392)
!410 = !DILocation(line: 58, column: 8, scope: !392)
!411 = !DILocation(line: 58, column: 14, scope: !392, atomGroup: 1, atomRank: 1)
!412 = !DILocation(line: 0, scope: !407)
!413 = !DILocation(line: 63, column: 73, scope: !407)
!414 = !DILocation(line: 63, column: 21, scope: !407)
!415 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 6, atomRank: 1)
!416 = !DILocation(line: 63, column: 9, scope: !407)
!417 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 105, atomRank: 1)
!418 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 109, atomRank: 1)
!419 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 113, atomRank: 1)
!420 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 117, atomRank: 1)
!421 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 121, atomRank: 1)
!422 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 125, atomRank: 1)
!423 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 129, atomRank: 1)
!424 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 133, atomRank: 1)
!425 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 137, atomRank: 1)
!426 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 141, atomRank: 1)
!427 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 145, atomRank: 1)
!428 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 149, atomRank: 1)
!429 = !DILocation(line: 63, column: 21, scope: !407, atomGroup: 153, atomRank: 1)
!430 = !DILocation(line: 65, column: 1, scope: !392, atomGroup: 9, atomRank: 1)
!431 = distinct !DISubprogram(name: "DcStatus_Calc", scope: !2, file: !2, line: 68, type: !432, scopeLine: 68, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !446, keyInstructions: true)
!432 = !DISubroutineType(types: !433)
!433 = !{null, !434, !445}
!434 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !435, size: 64)
!435 = !DIDerivedType(tag: DW_TAG_typedef, name: "DcStatus", file: !153, line: 149, baseType: !436)
!436 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DcStatus", file: !153, line: 144, size: 448, elements: !437)
!437 = !{!438, !442, !443, !444}
!438 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !436, file: !153, line: 145, baseType: !439, size: 160)
!439 = !DICompositeType(tag: DW_TAG_array_type, baseType: !164, size: 160, elements: !440)
!440 = !{!441}
!441 = !DISubrange(count: 5)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !436, file: !153, line: 146, baseType: !164, size: 32, offset: 160)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !436, file: !153, line: 147, baseType: !164, size: 32, offset: 192)
!444 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !436, file: !153, line: 148, baseType: !152, size: 224, offset: 224)
!445 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !232, size: 64)
!446 = !{!447, !448}
!447 = !DILocalVariable(name: "s", arg: 1, scope: !431, file: !2, line: 68, type: !434)
!448 = !DILocalVariable(name: "table", arg: 2, scope: !431, file: !2, line: 68, type: !445)
!449 = !DILocation(line: 0, scope: !431)
!450 = !DILocation(line: 69, column: 25, scope: !431)
!451 = !DILocation(line: 69, column: 5, scope: !431)
!452 = !DILocation(line: 70, column: 1, scope: !431, atomGroup: 1, atomRank: 1)
!453 = !DISubprogram(name: "ItemSet_GetBonus", scope: !153, file: !153, line: 97, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!454 = !DISubroutineType(types: !455)
!455 = !{null, !456, !445, !457}
!456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 64)
!457 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !164, size: 64)
!458 = distinct !DISubprogram(name: "DcList_Reset", scope: !2, file: !2, line: 73, type: !459, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !494, keyInstructions: true)
!459 = !DISubroutineType(types: !460)
!460 = !{null, !461}
!461 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !462, size: 64)
!462 = !DIDerivedType(tag: DW_TAG_typedef, name: "DcList", file: !153, line: 196, baseType: !463)
!463 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DcList", file: !153, line: 169, size: 29824, elements: !464)
!464 = !{!465, !466, !467, !468, !469, !470, !471, !473, !474, !475, !476, !477, !478, !479, !482, !483, !484, !485, !486, !487, !488, !489, !490, !491, !492, !493}
!465 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !463, file: !153, line: 170, baseType: !209, size: 32)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !463, file: !153, line: 171, baseType: !183, size: 32, offset: 32)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "faceFile", scope: !463, file: !153, line: 172, baseType: !209, size: 32, offset: 64)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "faceRes", scope: !463, file: !153, line: 173, baseType: !221, size: 32, offset: 96)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "section", scope: !463, file: !153, line: 174, baseType: !164, size: 32, offset: 128)
!470 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !463, file: !153, line: 175, baseType: !341, size: 24960, offset: 160)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "unkC44", scope: !463, file: !153, line: 176, baseType: !472, size: 480, offset: 25120)
!472 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 480, elements: !264)
!473 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !463, file: !153, line: 177, baseType: !209, size: 32, offset: 25600)
!474 = !DIDerivedType(tag: DW_TAG_member, name: "dialogMsg", scope: !463, file: !153, line: 178, baseType: !209, size: 32, offset: 25632)
!475 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !463, file: !153, line: 179, baseType: !209, size: 32, offset: 25664)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "nameText", scope: !463, file: !153, line: 180, baseType: !209, size: 32, offset: 25696)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "formText", scope: !463, file: !153, line: 181, baseType: !209, size: 32, offset: 25728)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "itemText", scope: !463, file: !153, line: 182, baseType: !209, size: 32, offset: 25760)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "cloudX", scope: !463, file: !153, line: 183, baseType: !480, size: 32, offset: 25792)
!480 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !159, line: 21, baseType: !481)
!481 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !463, file: !153, line: 184, baseType: !164, size: 32, offset: 25824)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !463, file: !153, line: 185, baseType: !164, size: 32, offset: 25856)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !463, file: !153, line: 186, baseType: !164, size: 32, offset: 25888)
!485 = !DIDerivedType(tag: DW_TAG_member, name: "menuCursor", scope: !463, file: !153, line: 187, baseType: !164, size: 32, offset: 25920)
!486 = !DIDerivedType(tag: DW_TAG_member, name: "itemCursor", scope: !463, file: !153, line: 188, baseType: !164, size: 32, offset: 25952)
!487 = !DIDerivedType(tag: DW_TAG_member, name: "chars", scope: !463, file: !153, line: 189, baseType: !396, size: 3232, offset: 25984)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !463, file: !153, line: 190, baseType: !435, size: 448, offset: 29216)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "unkE7C", scope: !463, file: !153, line: 191, baseType: !164, size: 32, offset: 29664)
!490 = !DIDerivedType(tag: DW_TAG_member, name: "itemTbl", scope: !463, file: !153, line: 192, baseType: !231, size: 32, offset: 29696)
!491 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !463, file: !153, line: 193, baseType: !164, size: 32, offset: 29728)
!492 = !DIDerivedType(tag: DW_TAG_member, name: "nextState", scope: !463, file: !153, line: 194, baseType: !164, size: 32, offset: 29760)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "faceAlpha", scope: !463, file: !153, line: 195, baseType: !480, size: 32, offset: 29792)
!494 = !{!495}
!495 = !DILocalVariable(name: "d", arg: 1, scope: !458, file: !2, line: 73, type: !461)
!496 = !DILocation(line: 0, scope: !458)
!497 = !DILocation(line: 0, scope: !337, inlinedAt: !498)
!498 = distinct !DILocation(line: 74, column: 5, scope: !458)
!499 = !DILocation(line: 51, column: 16, scope: !337, inlinedAt: !498, atomGroup: 1, atomRank: 2)
!500 = !DILocation(line: 51, column: 8, scope: !337, inlinedAt: !498)
!501 = !DILocation(line: 51, column: 14, scope: !337, inlinedAt: !498, atomGroup: 1, atomRank: 1)
!502 = !DILocation(line: 0, scope: !392, inlinedAt: !503)
!503 = distinct !DILocation(line: 75, column: 5, scope: !458)
!504 = !DILocation(line: 58, column: 8, scope: !392, inlinedAt: !503)
!505 = !DILocation(line: 58, column: 14, scope: !392, inlinedAt: !503, atomGroup: 1, atomRank: 1)
!506 = !DILocation(line: 0, scope: !407, inlinedAt: !503)
!507 = !DILocation(line: 63, column: 73, scope: !407, inlinedAt: !503)
!508 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503)
!509 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 6, atomRank: 1)
!510 = !DILocation(line: 63, column: 9, scope: !407, inlinedAt: !503)
!511 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 105, atomRank: 1)
!512 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 109, atomRank: 1)
!513 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 113, atomRank: 1)
!514 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 117, atomRank: 1)
!515 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 121, atomRank: 1)
!516 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 125, atomRank: 1)
!517 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 129, atomRank: 1)
!518 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 133, atomRank: 1)
!519 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 137, atomRank: 1)
!520 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 141, atomRank: 1)
!521 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 145, atomRank: 1)
!522 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 149, atomRank: 1)
!523 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !503, atomGroup: 153, atomRank: 1)
!524 = !DILocation(line: 76, column: 8, scope: !458)
!525 = !DILocation(line: 76, column: 15, scope: !458, atomGroup: 1, atomRank: 1)
!526 = !DILocation(line: 77, column: 1, scope: !458, atomGroup: 2, atomRank: 1)
!527 = distinct !DISubprogram(name: "DcList_UpdateGuide", scope: !2, file: !2, line: 80, type: !459, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !528, keyInstructions: true)
!528 = !{!529, !530, !536}
!529 = !DILocalVariable(name: "d", arg: 1, scope: !527, file: !2, line: 80, type: !461)
!530 = !DILocalVariable(name: "ref", scope: !527, file: !2, line: 81, type: !531)
!531 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !223, line: 35, baseType: !532)
!532 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !223, line: 32, size: 64, elements: !533)
!533 = !{!534, !535}
!534 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !532, file: !223, line: 33, baseType: !164, size: 32)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !532, file: !223, line: 34, baseType: !164, size: 32, offset: 32)
!536 = !DILocalVariable(name: "flash", scope: !527, file: !2, line: 82, type: !537)
!537 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 32)
!538 = distinct !DIAssignID()
!539 = !DILocation(line: 0, scope: !527)
!540 = !DILocation(line: 81, column: 5, scope: !527)
!541 = !DILocation(line: 82, column: 40, scope: !527)
!542 = !DILocation(line: 84, column: 5, scope: !527)
!543 = !DILocation(line: 85, column: 43, scope: !527)
!544 = !DILocation(line: 85, column: 5, scope: !527)
!545 = !DILocation(line: 86, column: 5, scope: !527)
!546 = !DILocation(line: 87, column: 9, scope: !547)
!547 = distinct !DILexicalBlock(scope: !527, file: !2, line: 87, column: 9)
!548 = !DILocation(line: 87, column: 26, scope: !547, atomGroup: 2, atomRank: 2)
!549 = !DILocation(line: 87, column: 26, scope: !547, atomGroup: 2, atomRank: 1)
!550 = !DILocation(line: 88, column: 46, scope: !551)
!551 = distinct !DILexicalBlock(scope: !547, file: !2, line: 87, column: 32)
!552 = !DILocation(line: 88, column: 9, scope: !551)
!553 = !DILocation(line: 89, column: 5, scope: !551)
!554 = !DILocation(line: 90, column: 9, scope: !555)
!555 = distinct !DILexicalBlock(scope: !547, file: !2, line: 89, column: 12)
!556 = !DILocation(line: 92, column: 1, scope: !527)
!557 = !DILocation(line: 92, column: 1, scope: !527, atomGroup: 3, atomRank: 1)
!558 = !DISubprogram(name: "Flash_FindLabel", scope: !223, file: !223, line: 105, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!559 = !DISubroutineType(types: !560)
!560 = !{null, !561, !562, !562, !563}
!561 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 64)
!562 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!563 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !531, size: 64)
!564 = !DISubprogram(name: "FlashAnim_Blink", scope: !223, file: !223, line: 110, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !561, !563, !457, !164}
!567 = !DISubprogram(name: "Voice_GetStat", scope: !223, file: !223, line: 126, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!568 = !DISubroutineType(types: !569)
!569 = !{!164, !164}
!570 = !DISubprogram(name: "FlashAnim_Talk", scope: !223, file: !223, line: 111, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!571 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !223, file: !223, line: 112, type: !572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!572 = !DISubroutineType(types: !573)
!573 = !{null, !561, !563, !164}
!574 = distinct !DISubprogram(name: "DcList_ScrollCloud", scope: !2, file: !2, line: 95, type: !459, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !575, keyInstructions: true)
!575 = !{!576, !577, !578, !587}
!576 = !DILocalVariable(name: "d", arg: 1, scope: !574, file: !2, line: 95, type: !461)
!577 = !DILocalVariable(name: "ref", scope: !574, file: !2, line: 96, type: !531)
!578 = !DILocalVariable(name: "uv", scope: !574, file: !2, line: 97, type: !579)
!579 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !223, line: 44, baseType: !580)
!580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !223, line: 38, size: 160, elements: !581)
!581 = !{!582, !583, !584, !585, !586}
!582 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !580, file: !223, line: 39, baseType: !164, size: 32)
!583 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !580, file: !223, line: 40, baseType: !164, size: 32, offset: 32)
!584 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !580, file: !223, line: 41, baseType: !164, size: 32, offset: 64)
!585 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !580, file: !223, line: 42, baseType: !164, size: 32, offset: 96)
!586 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !580, file: !223, line: 43, baseType: !164, size: 32, offset: 128)
!587 = !DILocalVariable(name: "flash", scope: !574, file: !2, line: 98, type: !537)
!588 = distinct !DIAssignID()
!589 = !DILocation(line: 0, scope: !574)
!590 = distinct !DIAssignID()
!591 = !DILocation(line: 96, column: 5, scope: !574)
!592 = !DILocation(line: 97, column: 5, scope: !574)
!593 = !DILocation(line: 98, column: 40, scope: !574)
!594 = !DILocation(line: 100, column: 8, scope: !574)
!595 = !DILocation(line: 100, column: 11, scope: !574, atomGroup: 2, atomRank: 1)
!596 = distinct !DIAssignID()
!597 = !DILocation(line: 101, column: 8, scope: !574)
!598 = !DILocation(line: 101, column: 11, scope: !574, atomGroup: 3, atomRank: 1)
!599 = distinct !DIAssignID()
!600 = !DILocation(line: 102, column: 11, scope: !574, atomGroup: 4, atomRank: 1)
!601 = distinct !DIAssignID()
!602 = !DILocation(line: 103, column: 8, scope: !574)
!603 = !DILocation(line: 103, column: 11, scope: !574, atomGroup: 5, atomRank: 1)
!604 = distinct !DIAssignID()
!605 = !DILocation(line: 104, column: 5, scope: !574)
!606 = !DILocation(line: 105, column: 44, scope: !574)
!607 = !DILocation(line: 105, column: 5, scope: !574)
!608 = !DILocation(line: 106, column: 1, scope: !574)
!609 = !DILocation(line: 106, column: 1, scope: !574, atomGroup: 6, atomRank: 1)
!610 = !DISubprogram(name: "FlashAnim_Scroll", scope: !223, file: !223, line: 115, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!611 = !DISubroutineType(types: !612)
!612 = !{null, !561, !563, !613, !614, !614, !480, !480}
!613 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !579, size: 64)
!614 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !480, size: 64)
!615 = distinct !DISubprogram(name: "DcList_SetListScissor", scope: !2, file: !2, line: 109, type: !616, scopeLine: 109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, keyInstructions: true)
!616 = !DISubroutineType(types: !617)
!617 = !{null}
!618 = !DILocation(line: 110, column: 5, scope: !615)
!619 = !DILocation(line: 111, column: 1, scope: !615, atomGroup: 1, atomRank: 1)
!620 = !DISubprogram(name: "Sprite_SetScissor", scope: !153, file: !153, line: 32, type: !621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!621 = !DISubroutineType(types: !622)
!622 = !{null, !164, !164, !164, !164}
!623 = distinct !DISubprogram(name: "DcList_ResetScissor", scope: !2, file: !2, line: 114, type: !616, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, keyInstructions: true)
!624 = !DILocation(line: 115, column: 5, scope: !623)
!625 = !DILocation(line: 116, column: 1, scope: !623, atomGroup: 1, atomRank: 1)
!626 = distinct !DISubprogram(name: "DcView_SetRowCallbacks", scope: !2, file: !2, line: 119, type: !338, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !627, keyInstructions: true)
!627 = !{!628, !629, !630, !634}
!628 = !DILocalVariable(name: "v", arg: 1, scope: !626, file: !2, line: 119, type: !340)
!629 = !DILocalVariable(name: "ref", scope: !626, file: !2, line: 120, type: !531)
!630 = !DILocalVariable(name: "name", scope: !626, file: !2, line: 121, type: !631)
!631 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2048, elements: !632)
!632 = !{!633}
!633 = !DISubrange(count: 256)
!634 = !DILocalVariable(name: "i", scope: !626, file: !2, line: 122, type: !164)
!635 = distinct !DIAssignID()
!636 = !DILocation(line: 0, scope: !626)
!637 = distinct !DIAssignID()
!638 = !DILocation(line: 120, column: 5, scope: !626)
!639 = !DILocation(line: 121, column: 5, scope: !626)
!640 = !DILocation(line: 125, column: 9, scope: !641)
!641 = distinct !DILexicalBlock(scope: !642, file: !2, line: 124, column: 29)
!642 = distinct !DILexicalBlock(scope: !626, file: !2, line: 124, column: 5)
!643 = !DILocation(line: 126, column: 9, scope: !641)
!644 = !DILocation(line: 127, column: 9, scope: !641)
!645 = !DILocation(line: 128, column: 9, scope: !641)
!646 = !DILocation(line: 130, column: 1, scope: !626)
!647 = !DILocation(line: 130, column: 1, scope: !626, atomGroup: 6, atomRank: 1)
!648 = !DISubprogram(name: "sprintf", scope: !223, file: !223, line: 87, type: !649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!649 = !DISubroutineType(types: !650)
!650 = !{!164, !562, !651, null}
!651 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !652, size: 64)
!652 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!653 = !DISubprogram(name: "Flash_ClipSetCallbackA", scope: !153, file: !153, line: 33, type: !654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!654 = !DISubroutineType(types: !655)
!655 = !{null, !561, !563, !656, !656}
!656 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!657 = !DISubprogram(name: "Flash_ClipSetCallbackB", scope: !153, file: !153, line: 34, type: !654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!658 = distinct !DISubprogram(name: "DcView_HideArrow", scope: !2, file: !2, line: 133, type: !659, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !661, keyInstructions: true)
!659 = !DISubroutineType(types: !660)
!660 = !{null, !340, !164}
!661 = !{!662, !663, !664, !665, !666}
!662 = !DILocalVariable(name: "v", arg: 1, scope: !658, file: !2, line: 133, type: !340)
!663 = !DILocalVariable(name: "up", arg: 2, scope: !658, file: !2, line: 133, type: !164)
!664 = !DILocalVariable(name: "ref", scope: !658, file: !2, line: 134, type: !531)
!665 = !DILocalVariable(name: "parent", scope: !658, file: !2, line: 135, type: !631)
!666 = !DILocalVariable(name: "name", scope: !658, file: !2, line: 136, type: !631)
!667 = distinct !DIAssignID()
!668 = !DILocation(line: 0, scope: !658)
!669 = distinct !DIAssignID()
!670 = distinct !DIAssignID()
!671 = !DILocation(line: 134, column: 5, scope: !658)
!672 = !DILocation(line: 135, column: 5, scope: !658)
!673 = !DILocation(line: 136, column: 5, scope: !658)
!674 = !DILocation(line: 138, column: 9, scope: !675, atomGroup: 1, atomRank: 2)
!675 = distinct !DILexicalBlock(scope: !658, file: !2, line: 138, column: 9)
!676 = !DILocation(line: 0, scope: !675)
!677 = !DILocation(line: 145, column: 5, scope: !658)
!678 = !DILocation(line: 146, column: 5, scope: !658)
!679 = !DILocation(line: 147, column: 1, scope: !658)
!680 = !DILocation(line: 147, column: 1, scope: !658, atomGroup: 2, atomRank: 1)
!681 = !DISubprogram(name: "strcpy", scope: !153, file: !153, line: 31, type: !682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubroutineType(types: !683)
!683 = !{!562, !562, !651}
!684 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !223, file: !223, line: 107, type: !685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!685 = !DISubroutineType(types: !686)
!686 = !{null, !561, !563, !164, !164}
!687 = distinct !DISubprogram(name: "DcView_SetArrows", scope: !2, file: !2, line: 150, type: !688, scopeLine: 150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !690, keyInstructions: true)
!688 = !DISubroutineType(types: !689)
!689 = !{null, !340, !395}
!690 = !{!691, !692, !693, !694}
!691 = !DILocalVariable(name: "v", arg: 1, scope: !687, file: !2, line: 150, type: !340)
!692 = !DILocalVariable(name: "c", arg: 2, scope: !687, file: !2, line: 150, type: !395)
!693 = !DILocalVariable(name: "uv", scope: !687, file: !2, line: 151, type: !579)
!694 = !DILocalVariable(name: "top", scope: !687, file: !2, line: 152, type: !164)
!695 = distinct !DIAssignID()
!696 = !DILocation(line: 0, scope: !658, inlinedAt: !697)
!697 = distinct !DILocation(line: 168, column: 9, scope: !698)
!698 = distinct !DILexicalBlock(scope: !699, file: !2, line: 167, column: 27)
!699 = distinct !DILexicalBlock(scope: !700, file: !2, line: 167, column: 16)
!700 = distinct !DILexicalBlock(scope: !687, file: !2, line: 165, column: 9)
!701 = distinct !DIAssignID()
!702 = distinct !DIAssignID()
!703 = distinct !DIAssignID()
!704 = !DILocation(line: 0, scope: !658, inlinedAt: !705)
!705 = distinct !DILocation(line: 166, column: 9, scope: !706)
!706 = distinct !DILexicalBlock(scope: !700, file: !2, line: 165, column: 19)
!707 = distinct !DIAssignID()
!708 = distinct !DIAssignID()
!709 = distinct !DIAssignID()
!710 = distinct !DIAssignID()
!711 = distinct !DIAssignID()
!712 = !DILocation(line: 0, scope: !687)
!713 = !DILocation(line: 151, column: 5, scope: !687)
!714 = !DILocation(line: 154, column: 11, scope: !687, atomGroup: 1, atomRank: 1)
!715 = distinct !DIAssignID()
!716 = !DILocation(line: 155, column: 8, scope: !687)
!717 = !DILocation(line: 155, column: 11, scope: !687, atomGroup: 2, atomRank: 1)
!718 = distinct !DIAssignID()
!719 = !DILocation(line: 156, column: 8, scope: !687)
!720 = !DILocation(line: 156, column: 11, scope: !687, atomGroup: 3, atomRank: 1)
!721 = distinct !DIAssignID()
!722 = !DILocation(line: 157, column: 8, scope: !687)
!723 = !DILocation(line: 157, column: 11, scope: !687, atomGroup: 4, atomRank: 1)
!724 = distinct !DIAssignID()
!725 = !DILocalVariable(name: "ref", scope: !726, file: !2, line: 27, type: !531)
!726 = distinct !DISubprogram(name: "DcView_SetChildUv", scope: !2, file: !2, line: 26, type: !727, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !729, keyInstructions: true)
!727 = !DISubroutineType(types: !728)
!728 = !{null, !340, !562, !562, !613}
!729 = !{!730, !731, !732, !733, !725}
!730 = !DILocalVariable(name: "v", arg: 1, scope: !726, file: !2, line: 26, type: !340)
!731 = !DILocalVariable(name: "parent", arg: 2, scope: !726, file: !2, line: 26, type: !562)
!732 = !DILocalVariable(name: "name", arg: 3, scope: !726, file: !2, line: 26, type: !562)
!733 = !DILocalVariable(name: "uv", arg: 4, scope: !726, file: !2, line: 26, type: !613)
!734 = !DILocation(line: 0, scope: !726, inlinedAt: !735)
!735 = distinct !DILocation(line: 158, column: 5, scope: !687)
!736 = !DILocation(line: 27, column: 5, scope: !726, inlinedAt: !735)
!737 = !DILocation(line: 29, column: 5, scope: !726, inlinedAt: !735)
!738 = !DILocation(line: 30, column: 5, scope: !726, inlinedAt: !735)
!739 = !DILocation(line: 31, column: 1, scope: !726, inlinedAt: !735)
!740 = !DILocation(line: 159, column: 11, scope: !687, atomGroup: 5, atomRank: 1)
!741 = distinct !DIAssignID()
!742 = !DILocation(line: 160, column: 11, scope: !687, atomGroup: 6, atomRank: 1)
!743 = distinct !DIAssignID()
!744 = !DILocation(line: 161, column: 11, scope: !687, atomGroup: 7, atomRank: 1)
!745 = distinct !DIAssignID()
!746 = !DILocation(line: 162, column: 11, scope: !687, atomGroup: 8, atomRank: 1)
!747 = distinct !DIAssignID()
!748 = !DILocation(line: 0, scope: !726, inlinedAt: !749)
!749 = distinct !DILocation(line: 163, column: 5, scope: !687)
!750 = !DILocation(line: 27, column: 5, scope: !726, inlinedAt: !749)
!751 = !DILocation(line: 29, column: 5, scope: !726, inlinedAt: !749)
!752 = !DILocation(line: 30, column: 5, scope: !726, inlinedAt: !749)
!753 = !DILocation(line: 31, column: 1, scope: !726, inlinedAt: !749)
!754 = !DILocation(line: 164, column: 14, scope: !687, atomGroup: 9, atomRank: 2)
!755 = !DILocation(line: 165, column: 13, scope: !700, atomGroup: 10, atomRank: 1)
!756 = !DILocation(line: 134, column: 5, scope: !658, inlinedAt: !705)
!757 = !DILocation(line: 135, column: 5, scope: !658, inlinedAt: !705)
!758 = !DILocation(line: 136, column: 5, scope: !658, inlinedAt: !705)
!759 = !DILocation(line: 0, scope: !675, inlinedAt: !705)
!760 = !DILocation(line: 145, column: 5, scope: !658, inlinedAt: !705)
!761 = !DILocation(line: 146, column: 5, scope: !658, inlinedAt: !705)
!762 = !DILocation(line: 147, column: 1, scope: !658, inlinedAt: !705)
!763 = !DILocation(line: 167, column: 5, scope: !706)
!764 = !DILocation(line: 134, column: 5, scope: !658, inlinedAt: !697)
!765 = !DILocation(line: 135, column: 5, scope: !658, inlinedAt: !697)
!766 = !DILocation(line: 136, column: 5, scope: !658, inlinedAt: !697)
!767 = !DILocation(line: 0, scope: !675, inlinedAt: !697)
!768 = !DILocation(line: 145, column: 5, scope: !658, inlinedAt: !697)
!769 = !DILocation(line: 146, column: 5, scope: !658, inlinedAt: !697)
!770 = !DILocation(line: 147, column: 1, scope: !658, inlinedAt: !697)
!771 = !DILocation(line: 169, column: 5, scope: !698)
!772 = !DILocation(line: 170, column: 1, scope: !687)
!773 = !DILocation(line: 170, column: 1, scope: !687, atomGroup: 12, atomRank: 1)
!774 = distinct !DISubprogram(name: "DcView_SetScrollBar", scope: !2, file: !2, line: 173, type: !688, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !775, keyInstructions: true)
!775 = !{!776, !777, !778, !779, !780}
!776 = !DILocalVariable(name: "v", arg: 1, scope: !774, file: !2, line: 173, type: !340)
!777 = !DILocalVariable(name: "c", arg: 2, scope: !774, file: !2, line: 173, type: !395)
!778 = !DILocalVariable(name: "ref", scope: !774, file: !2, line: 174, type: !531)
!779 = !DILocalVariable(name: "n", scope: !774, file: !2, line: 175, type: !164)
!780 = !DILocalVariable(name: "y", scope: !774, file: !2, line: 176, type: !164)
!781 = distinct !DIAssignID()
!782 = !DILocation(line: 0, scope: !774)
!783 = !DILocation(line: 174, column: 5, scope: !774)
!784 = !DILocation(line: 176, column: 16, scope: !774)
!785 = !DILocation(line: 176, column: 20, scope: !774)
!786 = !DILocation(line: 176, column: 27, scope: !774, atomGroup: 2, atomRank: 2)
!787 = !DILocation(line: 178, column: 5, scope: !774)
!788 = !DILocation(line: 179, column: 5, scope: !774)
!789 = !DILocation(line: 180, column: 5, scope: !774)
!790 = !DILocation(line: 181, column: 1, scope: !774)
!791 = !DILocation(line: 181, column: 1, scope: !774, atomGroup: 3, atomRank: 1)
!792 = !DISubprogram(name: "Flash_ClipSetScale", scope: !153, file: !153, line: 35, type: !793, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!793 = !DISubroutineType(types: !794)
!794 = !{null, !561, !563, !480, !480}
!795 = !DISubprogram(name: "Flash_ClipSetOffset", scope: !153, file: !153, line: 37, type: !685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!796 = distinct !DISubprogram(name: "DcView_LightRow", scope: !2, file: !2, line: 184, type: !797, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !799, keyInstructions: true)
!797 = !DISubroutineType(types: !798)
!798 = !{null, !340, !395, !164}
!799 = !{!800, !801, !802, !803, !804}
!800 = !DILocalVariable(name: "v", arg: 1, scope: !796, file: !2, line: 184, type: !340)
!801 = !DILocalVariable(name: "c", arg: 2, scope: !796, file: !2, line: 184, type: !395)
!802 = !DILocalVariable(name: "on", arg: 3, scope: !796, file: !2, line: 184, type: !164)
!803 = !DILocalVariable(name: "ref", scope: !796, file: !2, line: 185, type: !531)
!804 = !DILocalVariable(name: "name", scope: !796, file: !2, line: 186, type: !631)
!805 = distinct !DIAssignID()
!806 = !DILocation(line: 0, scope: !796)
!807 = distinct !DIAssignID()
!808 = !DILocation(line: 185, column: 5, scope: !796)
!809 = !DILocation(line: 186, column: 5, scope: !796)
!810 = !DILocation(line: 188, column: 43, scope: !796)
!811 = !DILocation(line: 188, column: 47, scope: !796)
!812 = !DILocation(line: 188, column: 5, scope: !796)
!813 = !DILocation(line: 189, column: 5, scope: !796)
!814 = !DILocation(line: 190, column: 9, scope: !815, atomGroup: 1, atomRank: 2)
!815 = distinct !DILexicalBlock(scope: !796, file: !2, line: 190, column: 9)
!816 = !DILocation(line: 0, scope: !815)
!817 = !DILocation(line: 195, column: 1, scope: !796)
!818 = !DILocation(line: 195, column: 1, scope: !796, atomGroup: 2, atomRank: 1)
!819 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !223, file: !223, line: 106, type: !820, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!820 = !DISubroutineType(types: !821)
!821 = !{null, !561, !563, !562}
!822 = distinct !DISubprogram(name: "DcChars_ClampTop", scope: !2, file: !2, line: 198, type: !823, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !825, keyInstructions: true)
!823 = !DISubroutineType(types: !824)
!824 = !{!164, !395}
!825 = !{!826}
!826 = !DILocalVariable(name: "c", arg: 1, scope: !822, file: !2, line: 198, type: !395)
!827 = !DILocation(line: 0, scope: !822)
!828 = !DILocation(line: 199, column: 12, scope: !829)
!829 = distinct !DILexicalBlock(scope: !822, file: !2, line: 199, column: 9)
!830 = !DILocation(line: 199, column: 16, scope: !829, atomGroup: 1, atomRank: 2)
!831 = !DILocation(line: 199, column: 16, scope: !829, atomGroup: 1, atomRank: 1)
!832 = !DILocation(line: 203, column: 16, scope: !833, atomGroup: 4, atomRank: 2)
!833 = distinct !DILexicalBlock(scope: !822, file: !2, line: 203, column: 9)
!834 = !DILocation(line: 203, column: 16, scope: !833, atomGroup: 4, atomRank: 1)
!835 = !DILocation(line: 208, column: 1, scope: !822, atomGroup: 8, atomRank: 1)
!836 = distinct !DISubprogram(name: "DcChars_ClampRow", scope: !2, file: !2, line: 211, type: !823, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !837, keyInstructions: true)
!837 = !{!838}
!838 = !DILocalVariable(name: "c", arg: 1, scope: !836, file: !2, line: 211, type: !395)
!839 = !DILocation(line: 0, scope: !836)
!840 = !DILocation(line: 212, column: 12, scope: !841)
!841 = distinct !DILexicalBlock(scope: !836, file: !2, line: 212, column: 9)
!842 = !DILocation(line: 212, column: 16, scope: !841, atomGroup: 1, atomRank: 2)
!843 = !DILocation(line: 212, column: 16, scope: !841, atomGroup: 1, atomRank: 1)
!844 = !DILocation(line: 216, column: 16, scope: !845, atomGroup: 4, atomRank: 2)
!845 = distinct !DILexicalBlock(scope: !836, file: !2, line: 216, column: 9)
!846 = !DILocation(line: 216, column: 16, scope: !845, atomGroup: 4, atomRank: 1)
!847 = !DILocation(line: 221, column: 1, scope: !836, atomGroup: 8, atomRank: 1)
!848 = distinct !DISubprogram(name: "DcView_SetRows", scope: !2, file: !2, line: 224, type: !688, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !849, keyInstructions: true)
!849 = !{!850, !851, !852, !853, !854, !855}
!850 = !DILocalVariable(name: "v", arg: 1, scope: !848, file: !2, line: 224, type: !340)
!851 = !DILocalVariable(name: "c", arg: 2, scope: !848, file: !2, line: 224, type: !395)
!852 = !DILocalVariable(name: "ref", scope: !848, file: !2, line: 225, type: !531)
!853 = !DILocalVariable(name: "name", scope: !848, file: !2, line: 226, type: !631)
!854 = !DILocalVariable(name: "i", scope: !848, file: !2, line: 227, type: !164)
!855 = !DILocalVariable(name: "chara", scope: !848, file: !2, line: 228, type: !164)
!856 = distinct !DIAssignID()
!857 = !DILocation(line: 0, scope: !848)
!858 = distinct !DIAssignID()
!859 = !DILocation(line: 225, column: 5, scope: !848)
!860 = !DILocation(line: 226, column: 5, scope: !848)
!861 = !DILocation(line: 230, column: 5, scope: !848, atomGroup: 166, atomRank: 1)
!862 = !DILocation(line: 231, column: 46, scope: !863)
!863 = distinct !DILexicalBlock(scope: !864, file: !2, line: 230, column: 29)
!864 = distinct !DILexicalBlock(scope: !848, file: !2, line: 230, column: 5)
!865 = !DILocation(line: 231, column: 9, scope: !863)
!866 = !DILocation(line: 233, column: 35, scope: !867)
!867 = distinct !DILexicalBlock(scope: !868, file: !2, line: 232, column: 21)
!868 = distinct !DILexicalBlock(scope: !863, file: !2, line: 232, column: 13)
!869 = !DILocation(line: 233, column: 30, scope: !867)
!870 = !DILocation(line: 0, scope: !868)
!871 = !DILocation(line: 237, column: 21, scope: !872)
!872 = distinct !DILexicalBlock(scope: !863, file: !2, line: 237, column: 13)
!873 = !DILocation(line: 237, column: 15, scope: !872, atomGroup: 7, atomRank: 2)
!874 = !DILocation(line: 0, scope: !872)
!875 = !DILocation(line: 248, column: 9, scope: !863)
!876 = !DILocation(line: 249, column: 58, scope: !863)
!877 = !DILocation(line: 249, column: 9, scope: !863)
!878 = !DILocation(line: 250, column: 9, scope: !863)
!879 = !DILocation(line: 251, column: 58, scope: !863)
!880 = !DILocation(line: 251, column: 9, scope: !863)
!881 = !DILocation(line: 254, column: 5, scope: !863, atomGroup: 13, atomRank: 1)
!882 = !DILocation(line: 0, scope: !863)
!883 = !DILocation(line: 230, column: 19, scope: !864, atomGroup: 2, atomRank: 1)
!884 = !DILocation(line: 230, column: 5, scope: !848, atomGroup: 3, atomRank: 1)
!885 = distinct !{!885, !886, !887, !888}
!886 = !DILocation(line: 230, column: 5, scope: !848)
!887 = !DILocation(line: 254, column: 5, scope: !848)
!888 = !{!"llvm.loop.peeled.count", i32 1}
!889 = !DILocation(line: 235, column: 31, scope: !890)
!890 = distinct !DILexicalBlock(scope: !868, file: !2, line: 234, column: 16)
!891 = !DILocation(line: 237, column: 15, scope: !872, atomGroup: 246, atomRank: 2)
!892 = !DILocation(line: 254, column: 5, scope: !863, atomGroup: 247, atomRank: 1)
!893 = !DILocation(line: 255, column: 1, scope: !848)
!894 = !DILocation(line: 255, column: 1, scope: !848, atomGroup: 14, atomRank: 1)
!895 = !DISubprogram(name: "Flash_ClipSetAlpha", scope: !223, file: !223, line: 146, type: !896, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!896 = !DISubroutineType(types: !897)
!897 = !{null, !561, !563, !480}
!898 = !DISubprogram(name: "TextBox_AttachLine", scope: !153, file: !153, line: 42, type: !899, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!899 = !DISubroutineType(types: !900)
!900 = !{null, !561, !563, !164, !164, !164, !901}
!901 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !368, size: 64)
!902 = distinct !DISubprogram(name: "DcChars_GetCursor", scope: !2, file: !2, line: 258, type: !823, scopeLine: 258, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !903, keyInstructions: true)
!903 = !{!904}
!904 = !DILocalVariable(name: "c", arg: 1, scope: !902, file: !2, line: 258, type: !395)
!905 = !DILocation(line: 0, scope: !902)
!906 = !DILocation(line: 259, column: 15, scope: !902)
!907 = !DILocation(line: 259, column: 24, scope: !902)
!908 = !DILocation(line: 259, column: 19, scope: !902, atomGroup: 1, atomRank: 2)
!909 = !DILocation(line: 259, column: 5, scope: !902, atomGroup: 1, atomRank: 1)
!910 = distinct !DISubprogram(name: "DcChars_GetRec", scope: !2, file: !2, line: 263, type: !911, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !913, keyInstructions: true)
!911 = !DISubroutineType(types: !912)
!912 = !{!152, !395}
!913 = !{!914}
!914 = !DILocalVariable(name: "c", arg: 1, scope: !910, file: !2, line: 263, type: !395)
!915 = !DILocation(line: 0, scope: !910)
!916 = !DILocation(line: 264, column: 15, scope: !910)
!917 = !DILocation(line: 0, scope: !902, inlinedAt: !918)
!918 = distinct !DILocation(line: 264, column: 19, scope: !910)
!919 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !918)
!920 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !918)
!921 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !918, atomGroup: 1, atomRank: 2)
!922 = !DILocation(line: 264, column: 12, scope: !910)
!923 = !DILocation(line: 264, column: 12, scope: !910, atomGroup: 1, atomRank: 1)
!924 = !DILocation(line: 264, column: 5, scope: !910, atomGroup: 1, atomRank: 1)
!925 = distinct !DISubprogram(name: "DcList_PickRec", scope: !2, file: !2, line: 268, type: !459, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !926, keyInstructions: true)
!926 = !{!927, !928, !930}
!927 = !DILocalVariable(name: "d", arg: 1, scope: !925, file: !2, line: 268, type: !461)
!928 = !DILocalVariable(name: "s", scope: !925, file: !2, line: 269, type: !929)
!929 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !435, size: 32)
!930 = !DILocalVariable(name: "tbl", scope: !925, file: !2, line: 270, type: !172)
!931 = !DILocation(line: 0, scope: !925)
!932 = !DILocation(line: 269, column: 39, scope: !925, atomGroup: 1, atomRank: 3)
!933 = !DILocation(line: 269, column: 35, scope: !925, atomGroup: 1, atomRank: 2)
!934 = !DILocation(line: 272, column: 15, scope: !925)
!935 = !DILocation(line: 272, column: 40, scope: !925)
!936 = !DILocation(line: 0, scope: !910, inlinedAt: !937)
!937 = distinct !DILocation(line: 272, column: 21, scope: !925)
!938 = !DILocation(line: 264, column: 15, scope: !910, inlinedAt: !937)
!939 = !DILocation(line: 0, scope: !902, inlinedAt: !940)
!940 = distinct !DILocation(line: 264, column: 19, scope: !910, inlinedAt: !937)
!941 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !940)
!942 = !{!943}
!943 = distinct !{!943, !944, !"DcChars_GetRec: argument 0"}
!944 = distinct !{!944, !"DcChars_GetRec"}
!945 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !940)
!946 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !940, atomGroup: 1, atomRank: 2)
!947 = !DILocation(line: 264, column: 12, scope: !910, inlinedAt: !937)
!948 = !DILocation(line: 272, column: 21, scope: !925, atomGroup: 2, atomRank: 1)
!949 = !DILocation(line: 273, column: 25, scope: !925)
!950 = !DILocation(line: 273, column: 22, scope: !925)
!951 = !DILocation(line: 0, scope: !431, inlinedAt: !952)
!952 = distinct !DILocation(line: 273, column: 5, scope: !925)
!953 = !DILocation(line: 69, column: 5, scope: !431, inlinedAt: !952)
!954 = !DILocation(line: 274, column: 64, scope: !925)
!955 = !DILocation(line: 274, column: 89, scope: !925)
!956 = !DILocation(line: 274, column: 145, scope: !925)
!957 = !DILocation(line: 274, column: 85, scope: !925, atomGroup: 3, atomRank: 2)
!958 = !DILocation(line: 275, column: 27, scope: !925)
!959 = !DILocation(line: 275, column: 16, scope: !925)
!960 = !DILocation(line: 275, column: 34, scope: !925)
!961 = !DILocation(line: 275, column: 45, scope: !925, atomGroup: 4, atomRank: 2)
!962 = !DILocation(line: 275, column: 8, scope: !925)
!963 = !DILocation(line: 275, column: 13, scope: !925, atomGroup: 4, atomRank: 1)
!964 = !DILocation(line: 276, column: 1, scope: !925, atomGroup: 5, atomRank: 1)
!965 = distinct !DISubprogram(name: "DcList_RowOk", scope: !2, file: !2, line: 279, type: !459, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !966, keyInstructions: true)
!966 = !{!967, !968, !969, !970}
!967 = !DILocalVariable(name: "d", arg: 1, scope: !965, file: !2, line: 279, type: !461)
!968 = !DILocalVariable(name: "ref", scope: !965, file: !2, line: 280, type: !531)
!969 = !DILocalVariable(name: "name", scope: !965, file: !2, line: 281, type: !631)
!970 = !DILocalVariable(name: "flash", scope: !965, file: !2, line: 282, type: !537)
!971 = distinct !DIAssignID()
!972 = !DILocation(line: 0, scope: !965)
!973 = distinct !DIAssignID()
!974 = !DILocation(line: 280, column: 5, scope: !965)
!975 = !DILocation(line: 281, column: 5, scope: !965)
!976 = !DILocation(line: 284, column: 49, scope: !965)
!977 = !DILocation(line: 284, column: 53, scope: !965)
!978 = !DILocation(line: 284, column: 5, scope: !965)
!979 = !DILocation(line: 285, column: 16, scope: !965)
!980 = !DILocation(line: 286, column: 5, scope: !965)
!981 = !DILocation(line: 287, column: 5, scope: !965)
!982 = !DILocation(line: 288, column: 1, scope: !965)
!983 = !DILocation(line: 288, column: 1, scope: !965, atomGroup: 2, atomRank: 1)
!984 = distinct !DISubprogram(name: "DcList_DrawList", scope: !2, file: !2, line: 291, type: !459, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !985, keyInstructions: true)
!985 = !{!986, !987, !989}
!986 = !DILocalVariable(name: "d", arg: 1, scope: !984, file: !2, line: 291, type: !461)
!987 = !DILocalVariable(name: "v", scope: !984, file: !2, line: 292, type: !988)
!988 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 32)
!989 = !DILocalVariable(name: "c", scope: !984, file: !2, line: 293, type: !990)
!990 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !396, size: 32)
!991 = distinct !DIAssignID()
!992 = !DILocation(line: 0, scope: !984)
!993 = !DILocation(line: 292, column: 37, scope: !984, atomGroup: 1, atomRank: 3)
!994 = !DILocation(line: 293, column: 38, scope: !984, atomGroup: 2, atomRank: 3)
!995 = !DILocation(line: 295, column: 5, scope: !984)
!996 = !DILocation(line: 296, column: 5, scope: !984)
!997 = !DILocation(line: 0, scope: !774, inlinedAt: !998)
!998 = distinct !DILocation(line: 297, column: 5, scope: !984)
!999 = !DILocation(line: 174, column: 5, scope: !774, inlinedAt: !998)
!1000 = !DILocation(line: 176, column: 16, scope: !774, inlinedAt: !998)
!1001 = !DILocation(line: 176, column: 20, scope: !774, inlinedAt: !998)
!1002 = !DILocation(line: 176, column: 27, scope: !774, inlinedAt: !998, atomGroup: 2, atomRank: 2)
!1003 = !DILocation(line: 178, column: 5, scope: !774, inlinedAt: !998)
!1004 = !DILocation(line: 179, column: 5, scope: !774, inlinedAt: !998)
!1005 = !DILocation(line: 180, column: 5, scope: !774, inlinedAt: !998)
!1006 = !DILocation(line: 181, column: 1, scope: !774, inlinedAt: !998)
!1007 = !DILocation(line: 298, column: 5, scope: !984)
!1008 = !DILocation(line: 299, column: 1, scope: !984, atomGroup: 3, atomRank: 1)
!1009 = distinct !DISubprogram(name: "DcList_InputList", scope: !2, file: !2, line: 302, type: !459, scopeLine: 302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1010, keyInstructions: true)
!1010 = !{!1011, !1012, !1013, !1016, !1019, !1022, !1025, !1030, !1033, !1036, !1039}
!1011 = !DILocalVariable(name: "d", arg: 1, scope: !1009, file: !2, line: 302, type: !461)
!1012 = !DILocalVariable(name: "rec", scope: !1009, file: !2, line: 303, type: !152)
!1013 = !DILocalVariable(name: "c", scope: !1014, file: !2, line: 306, type: !990)
!1014 = distinct !DILexicalBlock(scope: !1015, file: !2, line: 305, column: 33)
!1015 = distinct !DILexicalBlock(scope: !1009, file: !2, line: 305, column: 9)
!1016 = !DILocalVariable(name: "v", scope: !1017, file: !2, line: 309, type: !988)
!1017 = distinct !DILexicalBlock(scope: !1018, file: !2, line: 308, column: 40)
!1018 = distinct !DILexicalBlock(scope: !1014, file: !2, line: 308, column: 13)
!1019 = !DILocalVariable(name: "c", scope: !1020, file: !2, line: 326, type: !990)
!1020 = distinct !DILexicalBlock(scope: !1021, file: !2, line: 325, column: 33)
!1021 = distinct !DILexicalBlock(scope: !1009, file: !2, line: 325, column: 9)
!1022 = !DILocalVariable(name: "v", scope: !1023, file: !2, line: 329, type: !988)
!1023 = distinct !DILexicalBlock(scope: !1024, file: !2, line: 328, column: 45)
!1024 = distinct !DILexicalBlock(scope: !1020, file: !2, line: 328, column: 13)
!1025 = !DILocalVariable(name: "v", scope: !1026, file: !2, line: 348, type: !988)
!1026 = distinct !DILexicalBlock(scope: !1027, file: !2, line: 347, column: 29)
!1027 = distinct !DILexicalBlock(scope: !1028, file: !2, line: 347, column: 13)
!1028 = distinct !DILexicalBlock(scope: !1029, file: !2, line: 345, column: 38)
!1029 = distinct !DILexicalBlock(scope: !1009, file: !2, line: 345, column: 9)
!1030 = !DILocalVariable(name: "top", scope: !1031, file: !2, line: 376, type: !164)
!1031 = distinct !DILexicalBlock(scope: !1032, file: !2, line: 375, column: 34)
!1032 = distinct !DILexicalBlock(scope: !1009, file: !2, line: 375, column: 9)
!1033 = !DILocalVariable(name: "c", scope: !1034, file: !2, line: 379, type: !990)
!1034 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 378, column: 27)
!1035 = distinct !DILexicalBlock(scope: !1031, file: !2, line: 378, column: 13)
!1036 = !DILocalVariable(name: "top", scope: !1037, file: !2, line: 391, type: !164)
!1037 = distinct !DILexicalBlock(scope: !1038, file: !2, line: 390, column: 34)
!1038 = distinct !DILexicalBlock(scope: !1009, file: !2, line: 390, column: 9)
!1039 = !DILocalVariable(name: "c", scope: !1040, file: !2, line: 394, type: !990)
!1040 = distinct !DILexicalBlock(scope: !1041, file: !2, line: 393, column: 24)
!1041 = distinct !DILexicalBlock(scope: !1037, file: !2, line: 393, column: 13)
!1042 = distinct !DIAssignID()
!1043 = !DILocation(line: 0, scope: !965, inlinedAt: !1044)
!1044 = distinct !DILocation(line: 364, column: 9, scope: !1028)
!1045 = distinct !DIAssignID()
!1046 = distinct !DIAssignID()
!1047 = !DILocalVariable(name: "ref", scope: !1048, file: !2, line: 471, type: !531)
!1048 = distinct !DISubprogram(name: "DcView_LightMenu", scope: !2, file: !2, line: 470, type: !1049, scopeLine: 470, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1051, keyInstructions: true)
!1049 = !DISubroutineType(types: !1050)
!1050 = !{null, !340, !164, !164}
!1051 = !{!1052, !1053, !1054, !1047, !1055}
!1052 = !DILocalVariable(name: "v", arg: 1, scope: !1048, file: !2, line: 470, type: !340)
!1053 = !DILocalVariable(name: "item", arg: 2, scope: !1048, file: !2, line: 470, type: !164)
!1054 = !DILocalVariable(name: "on", arg: 3, scope: !1048, file: !2, line: 470, type: !164)
!1055 = !DILocalVariable(name: "name", scope: !1048, file: !2, line: 472, type: !631)
!1056 = !DILocation(line: 0, scope: !1048, inlinedAt: !1057)
!1057 = distinct !DILocation(line: 357, column: 13, scope: !1026)
!1058 = distinct !DIAssignID()
!1059 = distinct !DIAssignID()
!1060 = !DILocation(line: 0, scope: !1048, inlinedAt: !1061)
!1061 = distinct !DILocation(line: 355, column: 13, scope: !1026)
!1062 = distinct !DIAssignID()
!1063 = distinct !DIAssignID()
!1064 = !DILocation(line: 0, scope: !965, inlinedAt: !1065)
!1065 = distinct !DILocation(line: 350, column: 13, scope: !1026)
!1066 = distinct !DIAssignID()
!1067 = distinct !DIAssignID()
!1068 = !DILocation(line: 0, scope: !796, inlinedAt: !1069)
!1069 = distinct !DILocation(line: 340, column: 13, scope: !1023)
!1070 = distinct !DIAssignID()
!1071 = distinct !DIAssignID()
!1072 = !DILocation(line: 0, scope: !796, inlinedAt: !1073)
!1073 = distinct !DILocation(line: 331, column: 13, scope: !1023)
!1074 = distinct !DIAssignID()
!1075 = distinct !DIAssignID()
!1076 = !DILocation(line: 0, scope: !796, inlinedAt: !1077)
!1077 = distinct !DILocation(line: 320, column: 13, scope: !1017)
!1078 = distinct !DIAssignID()
!1079 = distinct !DIAssignID()
!1080 = !DILocation(line: 0, scope: !796, inlinedAt: !1081)
!1081 = distinct !DILocation(line: 311, column: 13, scope: !1017)
!1082 = distinct !DIAssignID()
!1083 = !DILocation(line: 0, scope: !1009)
!1084 = !DILocation(line: 305, column: 17, scope: !1015)
!1085 = !DILocation(line: 305, column: 28, scope: !1015)
!1086 = !DILocation(line: 305, column: 28, scope: !1015, atomGroup: 1, atomRank: 2)
!1087 = !DILocation(line: 305, column: 28, scope: !1015, atomGroup: 1, atomRank: 1)
!1088 = !DILocation(line: 306, column: 42, scope: !1014, atomGroup: 2, atomRank: 3)
!1089 = !DILocation(line: 306, column: 38, scope: !1014, atomGroup: 2, atomRank: 2)
!1090 = !DILocation(line: 0, scope: !1014)
!1091 = !DILocation(line: 0, scope: !902, inlinedAt: !1092)
!1092 = distinct !DILocation(line: 308, column: 13, scope: !1018)
!1093 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !1092)
!1094 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !1092)
!1095 = !DILocation(line: 308, column: 34, scope: !1018, atomGroup: 3, atomRank: 2)
!1096 = !DILocation(line: 308, column: 34, scope: !1018, atomGroup: 3, atomRank: 1)
!1097 = !DILocation(line: 309, column: 45, scope: !1017, atomGroup: 4, atomRank: 3)
!1098 = !DILocation(line: 0, scope: !1017)
!1099 = !DILocation(line: 185, column: 5, scope: !796, inlinedAt: !1081)
!1100 = !DILocation(line: 186, column: 5, scope: !796, inlinedAt: !1081)
!1101 = !DILocation(line: 188, column: 47, scope: !796, inlinedAt: !1081)
!1102 = !DILocation(line: 188, column: 5, scope: !796, inlinedAt: !1081)
!1103 = !DILocation(line: 189, column: 5, scope: !796, inlinedAt: !1081)
!1104 = !DILocation(line: 0, scope: !815, inlinedAt: !1081)
!1105 = !DILocation(line: 195, column: 1, scope: !796, inlinedAt: !1081)
!1106 = !DILocation(line: 312, column: 25, scope: !1017)
!1107 = !DILocation(line: 312, column: 25, scope: !1017, atomGroup: 5, atomRank: 2)
!1108 = !DILocation(line: 312, column: 25, scope: !1017, atomGroup: 5, atomRank: 1)
!1109 = !DILocation(line: 0, scope: !836, inlinedAt: !1110)
!1110 = distinct !DILocation(line: 313, column: 17, scope: !1111)
!1111 = distinct !DILexicalBlock(scope: !1017, file: !2, line: 313, column: 17)
!1112 = !DILocation(line: 212, column: 16, scope: !841, inlinedAt: !1110, atomGroup: 1, atomRank: 2)
!1113 = !DILocation(line: 212, column: 16, scope: !841, inlinedAt: !1110, atomGroup: 1, atomRank: 1)
!1114 = !DILocation(line: 216, column: 16, scope: !845, inlinedAt: !1110, atomGroup: 4, atomRank: 2)
!1115 = !DILocation(line: 216, column: 16, scope: !845, inlinedAt: !1110, atomGroup: 4, atomRank: 1)
!1116 = !DILocation(line: 314, column: 23, scope: !1117)
!1117 = distinct !DILexicalBlock(scope: !1111, file: !2, line: 313, column: 38)
!1118 = !DILocation(line: 314, column: 23, scope: !1117, atomGroup: 7, atomRank: 2)
!1119 = !DILocation(line: 314, column: 23, scope: !1117, atomGroup: 7, atomRank: 1)
!1120 = !DILocation(line: 0, scope: !822, inlinedAt: !1121)
!1121 = distinct !DILocation(line: 315, column: 21, scope: !1122)
!1122 = distinct !DILexicalBlock(scope: !1117, file: !2, line: 315, column: 21)
!1123 = !DILocation(line: 199, column: 16, scope: !829, inlinedAt: !1121, atomGroup: 1, atomRank: 2)
!1124 = !DILocation(line: 199, column: 16, scope: !829, inlinedAt: !1121, atomGroup: 1, atomRank: 1)
!1125 = !DILocation(line: 203, column: 16, scope: !833, inlinedAt: !1121, atomGroup: 4, atomRank: 2)
!1126 = !DILocation(line: 203, column: 16, scope: !833, inlinedAt: !1121, atomGroup: 4, atomRank: 1)
!1127 = !DILocation(line: 315, column: 21, scope: !1122, atomGroup: 168, atomRank: 1)
!1128 = !DILocation(line: 316, column: 21, scope: !1129)
!1129 = distinct !DILexicalBlock(scope: !1122, file: !2, line: 315, column: 42)
!1130 = !DILocation(line: 317, column: 41, scope: !1129)
!1131 = !DILocation(line: 317, column: 45, scope: !1129, atomGroup: 9, atomRank: 2)
!1132 = !DILocation(line: 317, column: 30, scope: !1129)
!1133 = !DILocation(line: 317, column: 36, scope: !1129, atomGroup: 9, atomRank: 1)
!1134 = !DILocation(line: 188, column: 43, scope: !796, inlinedAt: !1077)
!1135 = !DILocation(line: 318, column: 17, scope: !1129)
!1136 = !DILocation(line: 185, column: 5, scope: !796, inlinedAt: !1077)
!1137 = !DILocation(line: 186, column: 5, scope: !796, inlinedAt: !1077)
!1138 = !DILocation(line: 188, column: 47, scope: !796, inlinedAt: !1077)
!1139 = !DILocation(line: 188, column: 5, scope: !796, inlinedAt: !1077)
!1140 = !DILocation(line: 189, column: 5, scope: !796, inlinedAt: !1077)
!1141 = !DILocation(line: 0, scope: !815, inlinedAt: !1077)
!1142 = !DILocation(line: 195, column: 1, scope: !796, inlinedAt: !1077)
!1143 = !DILocation(line: 321, column: 13, scope: !1017)
!1144 = !DILocation(line: 325, column: 28, scope: !1021)
!1145 = !DILocation(line: 325, column: 28, scope: !1021, atomGroup: 11, atomRank: 2)
!1146 = !DILocation(line: 325, column: 28, scope: !1021, atomGroup: 11, atomRank: 1)
!1147 = !DILocation(line: 326, column: 42, scope: !1020, atomGroup: 12, atomRank: 3)
!1148 = !DILocation(line: 326, column: 38, scope: !1020, atomGroup: 12, atomRank: 2)
!1149 = !DILocation(line: 0, scope: !1020)
!1150 = !DILocation(line: 0, scope: !902, inlinedAt: !1151)
!1151 = distinct !DILocation(line: 328, column: 13, scope: !1024)
!1152 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !1151)
!1153 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !1151)
!1154 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !1151, atomGroup: 1, atomRank: 2)
!1155 = !DILocation(line: 328, column: 34, scope: !1024, atomGroup: 13, atomRank: 2)
!1156 = !DILocation(line: 328, column: 34, scope: !1024, atomGroup: 13, atomRank: 1)
!1157 = !DILocation(line: 329, column: 45, scope: !1023, atomGroup: 14, atomRank: 3)
!1158 = !DILocation(line: 0, scope: !1023)
!1159 = !DILocation(line: 185, column: 5, scope: !796, inlinedAt: !1073)
!1160 = !DILocation(line: 186, column: 5, scope: !796, inlinedAt: !1073)
!1161 = !DILocation(line: 188, column: 47, scope: !796, inlinedAt: !1073)
!1162 = !DILocation(line: 188, column: 5, scope: !796, inlinedAt: !1073)
!1163 = !DILocation(line: 189, column: 5, scope: !796, inlinedAt: !1073)
!1164 = !DILocation(line: 0, scope: !815, inlinedAt: !1073)
!1165 = !DILocation(line: 195, column: 1, scope: !796, inlinedAt: !1073)
!1166 = !DILocation(line: 332, column: 25, scope: !1023)
!1167 = !DILocation(line: 332, column: 25, scope: !1023, atomGroup: 15, atomRank: 2)
!1168 = !DILocation(line: 332, column: 25, scope: !1023, atomGroup: 15, atomRank: 1)
!1169 = !DILocation(line: 0, scope: !836, inlinedAt: !1170)
!1170 = distinct !DILocation(line: 333, column: 17, scope: !1171)
!1171 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 333, column: 17)
!1172 = !DILocation(line: 212, column: 16, scope: !841, inlinedAt: !1170, atomGroup: 1, atomRank: 2)
!1173 = !DILocation(line: 212, column: 16, scope: !841, inlinedAt: !1170, atomGroup: 1, atomRank: 1)
!1174 = !DILocation(line: 216, column: 16, scope: !845, inlinedAt: !1170, atomGroup: 4, atomRank: 2)
!1175 = !DILocation(line: 216, column: 16, scope: !845, inlinedAt: !1170, atomGroup: 4, atomRank: 1)
!1176 = !DILocation(line: 334, column: 23, scope: !1177)
!1177 = distinct !DILexicalBlock(scope: !1171, file: !2, line: 333, column: 38)
!1178 = !DILocation(line: 334, column: 23, scope: !1177, atomGroup: 17, atomRank: 2)
!1179 = !DILocation(line: 334, column: 23, scope: !1177, atomGroup: 17, atomRank: 1)
!1180 = !DILocation(line: 0, scope: !822, inlinedAt: !1181)
!1181 = distinct !DILocation(line: 335, column: 21, scope: !1182)
!1182 = distinct !DILexicalBlock(scope: !1177, file: !2, line: 335, column: 21)
!1183 = !DILocation(line: 199, column: 16, scope: !829, inlinedAt: !1181, atomGroup: 1, atomRank: 2)
!1184 = !DILocation(line: 199, column: 16, scope: !829, inlinedAt: !1181, atomGroup: 1, atomRank: 1)
!1185 = !DILocation(line: 203, column: 16, scope: !833, inlinedAt: !1181, atomGroup: 4, atomRank: 2)
!1186 = !DILocation(line: 203, column: 16, scope: !833, inlinedAt: !1181, atomGroup: 4, atomRank: 1)
!1187 = !DILocation(line: 335, column: 21, scope: !1182, atomGroup: 170, atomRank: 1)
!1188 = !DILocation(line: 336, column: 21, scope: !1189)
!1189 = distinct !DILexicalBlock(scope: !1182, file: !2, line: 335, column: 42)
!1190 = !DILocation(line: 337, column: 41, scope: !1189)
!1191 = !DILocation(line: 337, column: 45, scope: !1189, atomGroup: 19, atomRank: 2)
!1192 = !DILocation(line: 337, column: 30, scope: !1189)
!1193 = !DILocation(line: 337, column: 36, scope: !1189, atomGroup: 19, atomRank: 1)
!1194 = !DILocation(line: 188, column: 43, scope: !796, inlinedAt: !1069)
!1195 = !DILocation(line: 338, column: 17, scope: !1189)
!1196 = !DILocation(line: 185, column: 5, scope: !796, inlinedAt: !1069)
!1197 = !DILocation(line: 186, column: 5, scope: !796, inlinedAt: !1069)
!1198 = !DILocation(line: 188, column: 47, scope: !796, inlinedAt: !1069)
!1199 = !DILocation(line: 188, column: 5, scope: !796, inlinedAt: !1069)
!1200 = !DILocation(line: 189, column: 5, scope: !796, inlinedAt: !1069)
!1201 = !DILocation(line: 0, scope: !815, inlinedAt: !1069)
!1202 = !DILocation(line: 195, column: 1, scope: !796, inlinedAt: !1069)
!1203 = !DILocation(line: 341, column: 13, scope: !1023)
!1204 = !DILocation(line: 345, column: 17, scope: !1029)
!1205 = !DILocation(line: 345, column: 29, scope: !1029)
!1206 = !DILocation(line: 345, column: 29, scope: !1029, atomGroup: 21, atomRank: 2)
!1207 = !DILocation(line: 345, column: 29, scope: !1029, atomGroup: 21, atomRank: 1)
!1208 = !DILocation(line: 346, column: 34, scope: !1028)
!1209 = !DILocation(line: 0, scope: !910, inlinedAt: !1210)
!1210 = distinct !DILocation(line: 346, column: 15, scope: !1028)
!1211 = !DILocation(line: 0, scope: !902, inlinedAt: !1212)
!1212 = distinct !DILocation(line: 264, column: 19, scope: !910, inlinedAt: !1210)
!1213 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !1212)
!1214 = !{!1215}
!1215 = distinct !{!1215, !1216, !"DcChars_GetRec: argument 0"}
!1216 = distinct !{!1216, !"DcChars_GetRec"}
!1217 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !1212)
!1218 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !1212, atomGroup: 1, atomRank: 2)
!1219 = !DILocation(line: 264, column: 12, scope: !910, inlinedAt: !1210)
!1220 = !DILocation(line: 264, column: 12, scope: !910, inlinedAt: !1210, atomGroup: 1, atomRank: 1)
!1221 = distinct !DIAssignID()
!1222 = !DILocation(line: 347, column: 23, scope: !1027, atomGroup: 23, atomRank: 2)
!1223 = !DILocation(line: 347, column: 23, scope: !1027, atomGroup: 23, atomRank: 1)
!1224 = !DILocation(line: 280, column: 5, scope: !965, inlinedAt: !1065)
!1225 = !DILocation(line: 281, column: 5, scope: !965, inlinedAt: !1065)
!1226 = !DILocation(line: 284, column: 53, scope: !965, inlinedAt: !1065)
!1227 = !DILocation(line: 284, column: 5, scope: !965, inlinedAt: !1065)
!1228 = !DILocation(line: 285, column: 16, scope: !965, inlinedAt: !1065)
!1229 = !DILocation(line: 286, column: 5, scope: !965, inlinedAt: !1065)
!1230 = !DILocation(line: 287, column: 5, scope: !965, inlinedAt: !1065)
!1231 = !DILocation(line: 288, column: 1, scope: !965, inlinedAt: !1065)
!1232 = !DILocation(line: 0, scope: !1026)
!1233 = !DILocation(line: 352, column: 13, scope: !1026)
!1234 = !DILocation(line: 353, column: 13, scope: !1026)
!1235 = !DILocation(line: 354, column: 16, scope: !1026)
!1236 = !DILocation(line: 354, column: 22, scope: !1026, atomGroup: 25, atomRank: 1)
!1237 = !DILocation(line: 355, column: 36, scope: !1026)
!1238 = !DILocation(line: 471, column: 5, scope: !1048, inlinedAt: !1061)
!1239 = !DILocation(line: 472, column: 5, scope: !1048, inlinedAt: !1061)
!1240 = !DILocation(line: 474, column: 41, scope: !1048, inlinedAt: !1061)
!1241 = !DILocation(line: 474, column: 5, scope: !1048, inlinedAt: !1061)
!1242 = !DILocation(line: 475, column: 5, scope: !1048, inlinedAt: !1061)
!1243 = !DILocation(line: 0, scope: !1244, inlinedAt: !1061)
!1244 = distinct !DILexicalBlock(scope: !1048, file: !2, line: 476, column: 9)
!1245 = !DILocation(line: 481, column: 1, scope: !1048, inlinedAt: !1061)
!1246 = !DILocation(line: 356, column: 27, scope: !1026, atomGroup: 26, atomRank: 1)
!1247 = !DILocation(line: 471, column: 5, scope: !1048, inlinedAt: !1057)
!1248 = !DILocation(line: 472, column: 5, scope: !1048, inlinedAt: !1057)
!1249 = !DILocation(line: 474, column: 5, scope: !1048, inlinedAt: !1057)
!1250 = !DILocation(line: 475, column: 5, scope: !1048, inlinedAt: !1057)
!1251 = !DILocation(line: 0, scope: !1244, inlinedAt: !1057)
!1252 = !DILocation(line: 481, column: 1, scope: !1048, inlinedAt: !1057)
!1253 = !DILocation(line: 0, scope: !925, inlinedAt: !1254)
!1254 = distinct !DILocation(line: 358, column: 13, scope: !1026)
!1255 = !DILocation(line: 269, column: 39, scope: !925, inlinedAt: !1254, atomGroup: 1, atomRank: 3)
!1256 = !DILocation(line: 269, column: 35, scope: !925, inlinedAt: !1254, atomGroup: 1, atomRank: 2)
!1257 = !DILocation(line: 272, column: 15, scope: !925, inlinedAt: !1254)
!1258 = !DILocation(line: 0, scope: !910, inlinedAt: !1259)
!1259 = distinct !DILocation(line: 272, column: 21, scope: !925, inlinedAt: !1254)
!1260 = !DILocation(line: 264, column: 15, scope: !910, inlinedAt: !1259)
!1261 = !DILocation(line: 0, scope: !902, inlinedAt: !1262)
!1262 = distinct !DILocation(line: 264, column: 19, scope: !910, inlinedAt: !1259)
!1263 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !1262)
!1264 = !{!1265}
!1265 = distinct !{!1265, !1266, !"DcChars_GetRec: argument 0"}
!1266 = distinct !{!1266, !"DcChars_GetRec"}
!1267 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !1262)
!1268 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !1262, atomGroup: 1, atomRank: 2)
!1269 = !DILocation(line: 264, column: 12, scope: !910, inlinedAt: !1259)
!1270 = !DILocation(line: 272, column: 21, scope: !925, inlinedAt: !1254, atomGroup: 2, atomRank: 1)
!1271 = !DILocation(line: 273, column: 25, scope: !925, inlinedAt: !1254)
!1272 = !DILocation(line: 273, column: 22, scope: !925, inlinedAt: !1254)
!1273 = !DILocation(line: 0, scope: !431, inlinedAt: !1274)
!1274 = distinct !DILocation(line: 273, column: 5, scope: !925, inlinedAt: !1254)
!1275 = !DILocation(line: 69, column: 5, scope: !431, inlinedAt: !1274)
!1276 = !DILocation(line: 274, column: 64, scope: !925, inlinedAt: !1254)
!1277 = !DILocation(line: 274, column: 89, scope: !925, inlinedAt: !1254)
!1278 = !DILocation(line: 274, column: 145, scope: !925, inlinedAt: !1254)
!1279 = !DILocation(line: 274, column: 85, scope: !925, inlinedAt: !1254, atomGroup: 3, atomRank: 2)
!1280 = !DILocation(line: 275, column: 27, scope: !925, inlinedAt: !1254)
!1281 = !DILocation(line: 275, column: 16, scope: !925, inlinedAt: !1254)
!1282 = !DILocation(line: 275, column: 34, scope: !925, inlinedAt: !1254)
!1283 = !DILocation(line: 275, column: 45, scope: !925, inlinedAt: !1254, atomGroup: 4, atomRank: 2)
!1284 = !DILocation(line: 275, column: 8, scope: !925, inlinedAt: !1254)
!1285 = !DILocation(line: 275, column: 13, scope: !925, inlinedAt: !1254, atomGroup: 4, atomRank: 1)
!1286 = !DILocation(line: 359, column: 16, scope: !1026)
!1287 = !DILocation(line: 359, column: 22, scope: !1026)
!1288 = !DILocation(line: 359, column: 22, scope: !1026, atomGroup: 27, atomRank: 2)
!1289 = !DILocation(line: 359, column: 22, scope: !1026, atomGroup: 27, atomRank: 1)
!1290 = !DILocation(line: 360, column: 13, scope: !1026)
!1291 = !DILocation(line: 361, column: 9, scope: !1026)
!1292 = !DILocation(line: 362, column: 13, scope: !1293)
!1293 = distinct !DILexicalBlock(scope: !1027, file: !2, line: 361, column: 16)
!1294 = !DILocation(line: 280, column: 5, scope: !965, inlinedAt: !1044)
!1295 = !DILocation(line: 281, column: 5, scope: !965, inlinedAt: !1044)
!1296 = !DILocation(line: 284, column: 49, scope: !965, inlinedAt: !1044)
!1297 = !DILocation(line: 284, column: 53, scope: !965, inlinedAt: !1044)
!1298 = !DILocation(line: 284, column: 5, scope: !965, inlinedAt: !1044)
!1299 = !DILocation(line: 285, column: 16, scope: !965, inlinedAt: !1044)
!1300 = !DILocation(line: 286, column: 5, scope: !965, inlinedAt: !1044)
!1301 = !DILocation(line: 287, column: 5, scope: !965, inlinedAt: !1044)
!1302 = !DILocation(line: 288, column: 1, scope: !965, inlinedAt: !1044)
!1303 = !DILocation(line: 365, column: 9, scope: !1028, atomGroup: 28, atomRank: 1)
!1304 = !DILocation(line: 367, column: 29, scope: !1305)
!1305 = distinct !DILexicalBlock(scope: !1009, file: !2, line: 367, column: 9)
!1306 = !DILocation(line: 367, column: 29, scope: !1305, atomGroup: 29, atomRank: 2)
!1307 = !DILocation(line: 367, column: 29, scope: !1305, atomGroup: 29, atomRank: 1)
!1308 = !DILocation(line: 368, column: 12, scope: !1309)
!1309 = distinct !DILexicalBlock(scope: !1305, file: !2, line: 367, column: 38)
!1310 = !DILocation(line: 368, column: 19, scope: !1309, atomGroup: 30, atomRank: 1)
!1311 = !DILocation(line: 369, column: 12, scope: !1309)
!1312 = !DILocation(line: 369, column: 18, scope: !1309)
!1313 = !DILocation(line: 369, column: 18, scope: !1309, atomGroup: 31, atomRank: 2)
!1314 = !DILocation(line: 369, column: 18, scope: !1309, atomGroup: 31, atomRank: 1)
!1315 = !DILocation(line: 370, column: 28, scope: !1309)
!1316 = !DILocation(line: 370, column: 9, scope: !1309)
!1317 = !DILocation(line: 371, column: 9, scope: !1309)
!1318 = !DILocation(line: 372, column: 9, scope: !1309)
!1319 = !DILocation(line: 373, column: 9, scope: !1309, atomGroup: 32, atomRank: 1)
!1320 = !DILocation(line: 375, column: 29, scope: !1032)
!1321 = !DILocation(line: 375, column: 29, scope: !1032, atomGroup: 33, atomRank: 2)
!1322 = !DILocation(line: 375, column: 29, scope: !1032, atomGroup: 33, atomRank: 1)
!1323 = !DILocation(line: 376, column: 22, scope: !1031)
!1324 = !DILocation(line: 376, column: 28, scope: !1031, atomGroup: 34, atomRank: 2)
!1325 = !DILocation(line: 0, scope: !1031)
!1326 = !DILocation(line: 378, column: 21, scope: !1035, atomGroup: 35, atomRank: 2)
!1327 = !DILocation(line: 378, column: 21, scope: !1035, atomGroup: 35, atomRank: 1)
!1328 = !DILocation(line: 381, column: 32, scope: !1034, atomGroup: 36, atomRank: 2)
!1329 = !DILocation(line: 381, column: 26, scope: !1034, atomGroup: 36, atomRank: 1)
!1330 = !DILocation(line: 382, column: 17, scope: !1034, atomGroup: 37, atomRank: 2)
!1331 = !DILocation(line: 0, scope: !1034)
!1332 = !DILocation(line: 0, scope: !822, inlinedAt: !1333)
!1333 = distinct !DILocation(line: 383, column: 13, scope: !1034)
!1334 = !DILocation(line: 199, column: 16, scope: !829, inlinedAt: !1333, atomGroup: 1, atomRank: 2)
!1335 = !DILocation(line: 199, column: 16, scope: !829, inlinedAt: !1333, atomGroup: 1, atomRank: 1)
!1336 = !DILocation(line: 203, column: 16, scope: !833, inlinedAt: !1333, atomGroup: 4, atomRank: 2)
!1337 = !DILocation(line: 203, column: 16, scope: !833, inlinedAt: !1333, atomGroup: 4, atomRank: 1)
!1338 = !DILocation(line: 208, column: 1, scope: !822, inlinedAt: !1333, atomGroup: 8, atomRank: 1)
!1339 = !DILocation(line: 384, column: 32, scope: !1034)
!1340 = !DILocation(line: 384, column: 13, scope: !1034)
!1341 = !DILocation(line: 385, column: 33, scope: !1034)
!1342 = !DILocation(line: 385, column: 37, scope: !1034, atomGroup: 38, atomRank: 2)
!1343 = !DILocation(line: 385, column: 22, scope: !1034)
!1344 = !DILocation(line: 385, column: 28, scope: !1034, atomGroup: 38, atomRank: 1)
!1345 = !DILocation(line: 386, column: 13, scope: !1034)
!1346 = !DILocation(line: 390, column: 29, scope: !1038)
!1347 = !DILocation(line: 390, column: 29, scope: !1038, atomGroup: 40, atomRank: 2)
!1348 = !DILocation(line: 390, column: 29, scope: !1038, atomGroup: 40, atomRank: 1)
!1349 = !DILocation(line: 391, column: 22, scope: !1037)
!1350 = !DILocation(line: 391, column: 28, scope: !1037, atomGroup: 41, atomRank: 2)
!1351 = !DILocation(line: 0, scope: !1037)
!1352 = !DILocation(line: 393, column: 17, scope: !1041, atomGroup: 42, atomRank: 2)
!1353 = !DILocation(line: 393, column: 17, scope: !1041, atomGroup: 42, atomRank: 1)
!1354 = !DILocation(line: 396, column: 32, scope: !1040, atomGroup: 43, atomRank: 2)
!1355 = !DILocation(line: 396, column: 26, scope: !1040, atomGroup: 43, atomRank: 1)
!1356 = !DILocation(line: 397, column: 17, scope: !1040, atomGroup: 44, atomRank: 2)
!1357 = !DILocation(line: 0, scope: !1040)
!1358 = !DILocation(line: 0, scope: !822, inlinedAt: !1359)
!1359 = distinct !DILocation(line: 398, column: 13, scope: !1040)
!1360 = !DILocation(line: 199, column: 16, scope: !829, inlinedAt: !1359, atomGroup: 1, atomRank: 2)
!1361 = !DILocation(line: 199, column: 16, scope: !829, inlinedAt: !1359, atomGroup: 1, atomRank: 1)
!1362 = !DILocation(line: 203, column: 16, scope: !833, inlinedAt: !1359, atomGroup: 4, atomRank: 2)
!1363 = !DILocation(line: 203, column: 16, scope: !833, inlinedAt: !1359, atomGroup: 4, atomRank: 1)
!1364 = !DILocation(line: 208, column: 1, scope: !822, inlinedAt: !1359, atomGroup: 8, atomRank: 1)
!1365 = !DILocation(line: 399, column: 32, scope: !1040)
!1366 = !DILocation(line: 399, column: 13, scope: !1040)
!1367 = !DILocation(line: 400, column: 33, scope: !1040)
!1368 = !DILocation(line: 400, column: 37, scope: !1040, atomGroup: 45, atomRank: 2)
!1369 = !DILocation(line: 400, column: 22, scope: !1040)
!1370 = !DILocation(line: 400, column: 28, scope: !1040, atomGroup: 45, atomRank: 1)
!1371 = !DILocation(line: 401, column: 13, scope: !1040)
!1372 = !DILocation(line: 402, column: 9, scope: !1040)
!1373 = !DILocation(line: 404, column: 1, scope: !1009, atomGroup: 46, atomRank: 1)
!1374 = !DISubprogram(name: "Flash_GotoLabel", scope: !223, file: !223, line: 104, type: !1375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1375 = !DISubroutineType(types: !1376)
!1376 = !{null, !561, !562, !164}
!1377 = !DISubprogram(name: "Snd_PlaySe", scope: !153, file: !153, line: 11, type: !1378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1378 = !DISubroutineType(types: !1379)
!1379 = !{!164, !184, !164}
!1380 = !DISubprogram(name: "MsgWin_Close", scope: !223, file: !223, line: 120, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1381 = distinct !DIAssignID()
!1382 = !DILocation(line: 0, scope: !1048)
!1383 = distinct !DIAssignID()
!1384 = !DILocation(line: 471, column: 5, scope: !1048)
!1385 = !DILocation(line: 472, column: 5, scope: !1048)
!1386 = !DILocation(line: 474, column: 41, scope: !1048)
!1387 = !DILocation(line: 474, column: 5, scope: !1048)
!1388 = !DILocation(line: 475, column: 5, scope: !1048)
!1389 = !DILocation(line: 476, column: 9, scope: !1244, atomGroup: 1, atomRank: 2)
!1390 = !DILocation(line: 0, scope: !1244)
!1391 = !DILocation(line: 481, column: 1, scope: !1048)
!1392 = !DILocation(line: 481, column: 1, scope: !1048, atomGroup: 2, atomRank: 1)
!1393 = distinct !DISubprogram(name: "DcView_SetMenuText", scope: !2, file: !2, line: 407, type: !338, scopeLine: 407, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1394, keyInstructions: true)
!1394 = !{!1395, !1396, !1397, !1398}
!1395 = !DILocalVariable(name: "v", arg: 1, scope: !1393, file: !2, line: 407, type: !340)
!1396 = !DILocalVariable(name: "uv", scope: !1393, file: !2, line: 408, type: !579)
!1397 = !DILocalVariable(name: "name", scope: !1393, file: !2, line: 409, type: !631)
!1398 = !DILocalVariable(name: "i", scope: !1393, file: !2, line: 410, type: !164)
!1399 = distinct !DIAssignID()
!1400 = distinct !DIAssignID()
!1401 = distinct !DIAssignID()
!1402 = !DILocation(line: 0, scope: !1393)
!1403 = distinct !DIAssignID()
!1404 = !DILocation(line: 408, column: 5, scope: !1393)
!1405 = !DILocation(line: 409, column: 5, scope: !1393)
!1406 = !DILocation(line: 413, column: 15, scope: !1407, atomGroup: 4, atomRank: 1)
!1407 = distinct !DILexicalBlock(scope: !1408, file: !2, line: 412, column: 29)
!1408 = distinct !DILexicalBlock(scope: !1393, file: !2, line: 412, column: 5)
!1409 = distinct !DIAssignID()
!1410 = !DILocation(line: 414, column: 15, scope: !1407, atomGroup: 5, atomRank: 1)
!1411 = distinct !DIAssignID()
!1412 = !DILocation(line: 415, column: 15, scope: !1407, atomGroup: 6, atomRank: 1)
!1413 = distinct !DIAssignID()
!1414 = !DILocation(line: 416, column: 15, scope: !1407, atomGroup: 7, atomRank: 1)
!1415 = distinct !DIAssignID()
!1416 = !DILocation(line: 417, column: 9, scope: !1407)
!1417 = !DILocation(line: 0, scope: !726, inlinedAt: !1418)
!1418 = distinct !DILocation(line: 418, column: 9, scope: !1407)
!1419 = !DILocation(line: 27, column: 5, scope: !726, inlinedAt: !1418)
!1420 = !DILocation(line: 29, column: 5, scope: !726, inlinedAt: !1418)
!1421 = !DILocation(line: 30, column: 5, scope: !726, inlinedAt: !1418)
!1422 = !DILocation(line: 31, column: 1, scope: !726, inlinedAt: !1418)
!1423 = !DILocation(line: 0, scope: !726, inlinedAt: !1424)
!1424 = distinct !DILocation(line: 419, column: 9, scope: !1407)
!1425 = !DILocation(line: 27, column: 5, scope: !726, inlinedAt: !1424)
!1426 = !DILocation(line: 29, column: 5, scope: !726, inlinedAt: !1424)
!1427 = !DILocation(line: 30, column: 5, scope: !726, inlinedAt: !1424)
!1428 = !DILocation(line: 31, column: 1, scope: !726, inlinedAt: !1424)
!1429 = !DILocation(line: 413, column: 15, scope: !1407, atomGroup: 173, atomRank: 1)
!1430 = !DILocation(line: 414, column: 15, scope: !1407, atomGroup: 174, atomRank: 1)
!1431 = !DILocation(line: 415, column: 15, scope: !1407, atomGroup: 175, atomRank: 1)
!1432 = !DILocation(line: 416, column: 15, scope: !1407, atomGroup: 176, atomRank: 1)
!1433 = !DILocation(line: 413, column: 15, scope: !1407, atomGroup: 179, atomRank: 1)
!1434 = !DILocation(line: 414, column: 15, scope: !1407, atomGroup: 180, atomRank: 1)
!1435 = !DILocation(line: 415, column: 15, scope: !1407, atomGroup: 181, atomRank: 1)
!1436 = !DILocation(line: 416, column: 15, scope: !1407, atomGroup: 182, atomRank: 1)
!1437 = !DILocation(line: 421, column: 1, scope: !1393)
!1438 = !DILocation(line: 421, column: 1, scope: !1393, atomGroup: 10, atomRank: 1)
!1439 = distinct !DISubprogram(name: "DcView_SetStatus", scope: !2, file: !2, line: 424, type: !1440, scopeLine: 424, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1442, keyInstructions: true)
!1440 = !DISubroutineType(types: !1441)
!1441 = !{null, !340, !434}
!1442 = !{!1443, !1444, !1445, !1446, !1447, !1448, !1449, !1450, !1451, !1452}
!1443 = !DILocalVariable(name: "v", arg: 1, scope: !1439, file: !2, line: 424, type: !340)
!1444 = !DILocalVariable(name: "s", arg: 2, scope: !1439, file: !2, line: 424, type: !434)
!1445 = !DILocalVariable(name: "uv", scope: !1439, file: !2, line: 425, type: !579)
!1446 = !DILocalVariable(name: "slots", scope: !1439, file: !2, line: 426, type: !631)
!1447 = !DILocalVariable(name: "base", scope: !1439, file: !2, line: 427, type: !631)
!1448 = !DILocalVariable(name: "name", scope: !1439, file: !2, line: 428, type: !631)
!1449 = !DILocalVariable(name: "i", scope: !1439, file: !2, line: 429, type: !164)
!1450 = !DILocalVariable(name: "k", scope: !1439, file: !2, line: 430, type: !164)
!1451 = !DILocalVariable(name: "val", scope: !1439, file: !2, line: 431, type: !164)
!1452 = !DILocalVariable(name: "ref", scope: !1453, file: !2, line: 462, type: !531)
!1453 = distinct !DILexicalBlock(scope: !1439, file: !2, line: 461, column: 5)
!1454 = distinct !DIAssignID()
!1455 = distinct !DIAssignID()
!1456 = distinct !DIAssignID()
!1457 = distinct !DIAssignID()
!1458 = distinct !DIAssignID()
!1459 = distinct !DIAssignID()
!1460 = distinct !DIAssignID()
!1461 = distinct !DIAssignID()
!1462 = !DILocation(line: 0, scope: !1439)
!1463 = distinct !DIAssignID()
!1464 = distinct !DIAssignID()
!1465 = distinct !DIAssignID()
!1466 = distinct !DIAssignID()
!1467 = !DILocation(line: 0, scope: !1453)
!1468 = !DILocation(line: 425, column: 5, scope: !1439)
!1469 = !DILocation(line: 426, column: 5, scope: !1439)
!1470 = !DILocation(line: 427, column: 5, scope: !1439)
!1471 = !DILocation(line: 428, column: 5, scope: !1439)
!1472 = !DILocation(line: 433, column: 5, scope: !1439)
!1473 = !DILocation(line: 434, column: 14, scope: !1439, atomGroup: 1, atomRank: 2)
!1474 = !DILocation(line: 434, column: 29, scope: !1475, atomGroup: 185, atomRank: 1)
!1475 = distinct !DILexicalBlock(scope: !1439, file: !2, line: 434, column: 5)
!1476 = !DILocation(line: 434, column: 5, scope: !1439, atomGroup: 186, atomRank: 1)
!1477 = !DILocation(line: 435, column: 54, scope: !1478)
!1478 = distinct !DILexicalBlock(scope: !1475, file: !2, line: 434, column: 39)
!1479 = !DILocation(line: 435, column: 9, scope: !1478)
!1480 = !DILocalVariable(name: "ref", scope: !1481, file: !2, line: 35, type: !531)
!1481 = distinct !DISubprogram(name: "DcView_ShowChild", scope: !2, file: !2, line: 34, type: !1482, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1484, keyInstructions: true)
!1482 = !DISubroutineType(types: !1483)
!1483 = !{null, !340, !562, !562, !164}
!1484 = !{!1485, !1486, !1487, !1488, !1480}
!1485 = !DILocalVariable(name: "v", arg: 1, scope: !1481, file: !2, line: 34, type: !340)
!1486 = !DILocalVariable(name: "parent", arg: 2, scope: !1481, file: !2, line: 34, type: !562)
!1487 = !DILocalVariable(name: "name", arg: 3, scope: !1481, file: !2, line: 34, type: !562)
!1488 = !DILocalVariable(name: "on", arg: 4, scope: !1481, file: !2, line: 34, type: !164)
!1489 = !DILocation(line: 0, scope: !1481, inlinedAt: !1490)
!1490 = distinct !DILocation(line: 436, column: 9, scope: !1478)
!1491 = !DILocation(line: 35, column: 5, scope: !1481, inlinedAt: !1490)
!1492 = !DILocation(line: 37, column: 5, scope: !1481, inlinedAt: !1490)
!1493 = !DILocation(line: 38, column: 5, scope: !1481, inlinedAt: !1490)
!1494 = !DILocation(line: 39, column: 1, scope: !1481, inlinedAt: !1490)
!1495 = !DILocation(line: 434, column: 35, scope: !1475, atomGroup: 4, atomRank: 2)
!1496 = !DILocation(line: 434, column: 29, scope: !1475, atomGroup: 2, atomRank: 1)
!1497 = !DILocation(line: 434, column: 5, scope: !1439, atomGroup: 3, atomRank: 1)
!1498 = distinct !{!1498, !1499, !1500}
!1499 = !DILocation(line: 434, column: 5, scope: !1439)
!1500 = !DILocation(line: 437, column: 5, scope: !1439)
!1501 = !DILocation(line: 434, scope: !1439, atomGroup: 1, atomRank: 1)
!1502 = !DILocalVariable(name: "uv", arg: 1, scope: !1503, file: !2, line: 42, type: !613)
!1503 = distinct !DISubprogram(name: "DcUv_SetRow", scope: !2, file: !2, line: 42, type: !1504, scopeLine: 42, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1506, keyInstructions: true)
!1504 = !DISubroutineType(types: !1505)
!1505 = !{null, !613, !164, !164, !164}
!1506 = !{!1502, !1507, !1508, !1509}
!1507 = !DILocalVariable(name: "row", arg: 2, scope: !1503, file: !2, line: 42, type: !164)
!1508 = !DILocalVariable(name: "w", arg: 3, scope: !1503, file: !2, line: 42, type: !164)
!1509 = !DILocalVariable(name: "h", arg: 4, scope: !1503, file: !2, line: 42, type: !164)
!1510 = !DILocation(line: 0, scope: !1503, inlinedAt: !1511)
!1511 = distinct !DILocation(line: 438, column: 5, scope: !1439)
!1512 = !DILocation(line: 43, column: 12, scope: !1503, inlinedAt: !1511, atomGroup: 1, atomRank: 1)
!1513 = distinct !DIAssignID()
!1514 = !DILocation(line: 44, column: 18, scope: !1503, inlinedAt: !1511, atomGroup: 2, atomRank: 2)
!1515 = !DILocation(line: 44, column: 9, scope: !1503, inlinedAt: !1511)
!1516 = !DILocation(line: 44, column: 12, scope: !1503, inlinedAt: !1511, atomGroup: 2, atomRank: 1)
!1517 = distinct !DIAssignID()
!1518 = !DILocation(line: 45, column: 9, scope: !1503, inlinedAt: !1511)
!1519 = !DILocation(line: 45, column: 12, scope: !1503, inlinedAt: !1511, atomGroup: 3, atomRank: 1)
!1520 = distinct !DIAssignID()
!1521 = !DILocation(line: 46, column: 22, scope: !1503, inlinedAt: !1511, atomGroup: 4, atomRank: 2)
!1522 = !DILocation(line: 46, column: 9, scope: !1503, inlinedAt: !1511)
!1523 = !DILocation(line: 46, column: 12, scope: !1503, inlinedAt: !1511, atomGroup: 4, atomRank: 1)
!1524 = distinct !DIAssignID()
!1525 = !DILocation(line: 439, column: 5, scope: !1439)
!1526 = !DILocation(line: 0, scope: !726, inlinedAt: !1527)
!1527 = distinct !DILocation(line: 440, column: 5, scope: !1439)
!1528 = !DILocation(line: 27, column: 5, scope: !726, inlinedAt: !1527)
!1529 = !DILocation(line: 29, column: 5, scope: !726, inlinedAt: !1527)
!1530 = !DILocation(line: 30, column: 5, scope: !726, inlinedAt: !1527)
!1531 = !DILocation(line: 31, column: 1, scope: !726, inlinedAt: !1527)
!1532 = !DILocation(line: 441, column: 5, scope: !1439, atomGroup: 190, atomRank: 1)
!1533 = !DILocation(line: 442, column: 26, scope: !1534)
!1534 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 441, column: 29)
!1535 = distinct !DILexicalBlock(scope: !1439, file: !2, line: 441, column: 5)
!1536 = !DILocation(line: 442, column: 15, scope: !1534)
!1537 = !DILocation(line: 442, column: 15, scope: !1534, atomGroup: 9, atomRank: 2)
!1538 = !DILocation(line: 443, column: 9, scope: !1534)
!1539 = !DILocation(line: 444, column: 9, scope: !1534, atomGroup: 188, atomRank: 1)
!1540 = !DILocation(line: 445, column: 59, scope: !1541)
!1541 = distinct !DILexicalBlock(scope: !1542, file: !2, line: 444, column: 33)
!1542 = distinct !DILexicalBlock(scope: !1534, file: !2, line: 444, column: 9)
!1543 = !DILocation(line: 445, column: 13, scope: !1541)
!1544 = !DILocation(line: 0, scope: !1481, inlinedAt: !1545)
!1545 = distinct !DILocation(line: 446, column: 13, scope: !1541)
!1546 = !DILocation(line: 35, column: 5, scope: !1481, inlinedAt: !1545)
!1547 = !DILocation(line: 37, column: 5, scope: !1481, inlinedAt: !1545)
!1548 = !DILocation(line: 38, column: 5, scope: !1481, inlinedAt: !1545)
!1549 = !DILocation(line: 39, column: 1, scope: !1481, inlinedAt: !1545)
!1550 = !DILocation(line: 447, column: 13, scope: !1541)
!1551 = !DILocation(line: 0, scope: !1481, inlinedAt: !1552)
!1552 = distinct !DILocation(line: 448, column: 13, scope: !1541)
!1553 = !DILocation(line: 35, column: 5, scope: !1481, inlinedAt: !1552)
!1554 = !DILocation(line: 37, column: 5, scope: !1481, inlinedAt: !1552)
!1555 = !DILocation(line: 38, column: 5, scope: !1481, inlinedAt: !1552)
!1556 = !DILocation(line: 39, column: 1, scope: !1481, inlinedAt: !1552)
!1557 = !DILocation(line: 449, column: 25, scope: !1558, atomGroup: 13, atomRank: 1)
!1558 = distinct !DILexicalBlock(scope: !1541, file: !2, line: 449, column: 17)
!1559 = !DILocation(line: 450, column: 17, scope: !1560)
!1560 = distinct !DILexicalBlock(scope: !1558, file: !2, line: 449, column: 49)
!1561 = !DILocation(line: 0, scope: !1481, inlinedAt: !1562)
!1562 = distinct !DILocation(line: 451, column: 17, scope: !1560)
!1563 = !DILocation(line: 35, column: 5, scope: !1481, inlinedAt: !1562)
!1564 = !DILocation(line: 37, column: 5, scope: !1481, inlinedAt: !1562)
!1565 = !DILocation(line: 38, column: 5, scope: !1481, inlinedAt: !1562)
!1566 = !DILocation(line: 39, column: 1, scope: !1481, inlinedAt: !1562)
!1567 = !DILocation(line: 452, column: 13, scope: !1560)
!1568 = !DILocation(line: 452, column: 32, scope: !1569, atomGroup: 16, atomRank: 1)
!1569 = distinct !DILexicalBlock(scope: !1558, file: !2, line: 452, column: 24)
!1570 = !DILocation(line: 453, column: 17, scope: !1571)
!1571 = distinct !DILexicalBlock(scope: !1569, file: !2, line: 452, column: 54)
!1572 = !DILocation(line: 0, scope: !1481, inlinedAt: !1573)
!1573 = distinct !DILocation(line: 454, column: 17, scope: !1571)
!1574 = !DILocation(line: 35, column: 5, scope: !1481, inlinedAt: !1573)
!1575 = !DILocation(line: 37, column: 5, scope: !1481, inlinedAt: !1573)
!1576 = !DILocation(line: 38, column: 5, scope: !1481, inlinedAt: !1573)
!1577 = !DILocation(line: 39, column: 1, scope: !1481, inlinedAt: !1573)
!1578 = !DILocation(line: 455, column: 13, scope: !1571)
!1579 = !DILocation(line: 444, column: 23, scope: !1542, atomGroup: 11, atomRank: 1)
!1580 = !DILocation(line: 444, column: 9, scope: !1534, atomGroup: 12, atomRank: 1)
!1581 = distinct !{!1581, !1582, !1583}
!1582 = !DILocation(line: 444, column: 9, scope: !1534)
!1583 = !DILocation(line: 456, column: 9, scope: !1534)
!1584 = !DILocation(line: 0, scope: !1503, inlinedAt: !1585)
!1585 = distinct !DILocation(line: 457, column: 9, scope: !1534)
!1586 = !DILocation(line: 43, column: 12, scope: !1503, inlinedAt: !1585, atomGroup: 1, atomRank: 1)
!1587 = distinct !DIAssignID()
!1588 = !DILocation(line: 44, column: 18, scope: !1503, inlinedAt: !1585, atomGroup: 2, atomRank: 2)
!1589 = !DILocation(line: 44, column: 12, scope: !1503, inlinedAt: !1585, atomGroup: 2, atomRank: 1)
!1590 = distinct !DIAssignID()
!1591 = !DILocation(line: 45, column: 12, scope: !1503, inlinedAt: !1585, atomGroup: 3, atomRank: 1)
!1592 = distinct !DIAssignID()
!1593 = !DILocation(line: 46, column: 12, scope: !1503, inlinedAt: !1585, atomGroup: 4, atomRank: 1)
!1594 = distinct !DIAssignID()
!1595 = !DILocation(line: 458, column: 9, scope: !1534)
!1596 = !DILocation(line: 0, scope: !726, inlinedAt: !1597)
!1597 = distinct !DILocation(line: 459, column: 9, scope: !1534)
!1598 = !DILocation(line: 27, column: 5, scope: !726, inlinedAt: !1597)
!1599 = !DILocation(line: 29, column: 5, scope: !726, inlinedAt: !1597)
!1600 = !DILocation(line: 30, column: 5, scope: !726, inlinedAt: !1597)
!1601 = !DILocation(line: 31, column: 1, scope: !726, inlinedAt: !1597)
!1602 = !DILocation(line: 441, column: 19, scope: !1535, atomGroup: 7, atomRank: 1)
!1603 = !DILocation(line: 441, column: 5, scope: !1439, atomGroup: 8, atomRank: 1)
!1604 = distinct !{!1604, !1605, !1606}
!1605 = !DILocation(line: 441, column: 5, scope: !1439)
!1606 = !DILocation(line: 460, column: 5, scope: !1439)
!1607 = !DILocation(line: 462, column: 9, scope: !1453)
!1608 = !DILocation(line: 464, column: 9, scope: !1453)
!1609 = !DILocation(line: 465, column: 45, scope: !1453)
!1610 = !DILocation(line: 465, column: 9, scope: !1453)
!1611 = !DILocation(line: 466, column: 5, scope: !1439)
!1612 = !DILocation(line: 467, column: 1, scope: !1439)
!1613 = !DILocation(line: 467, column: 1, scope: !1439, atomGroup: 23, atomRank: 1)
!1614 = !DISubprogram(name: "Flash_ClipSetTex", scope: !223, file: !223, line: 109, type: !572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1615 = distinct !DISubprogram(name: "DcList_WrapMenu", scope: !2, file: !2, line: 484, type: !1616, scopeLine: 484, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1618, keyInstructions: true)
!1616 = !DISubroutineType(types: !1617)
!1617 = !{null, !457}
!1618 = !{!1619, !1620}
!1619 = !DILocalVariable(name: "cursor", arg: 1, scope: !1615, file: !2, line: 484, type: !457)
!1620 = !DILocalVariable(name: "max", scope: !1615, file: !2, line: 485, type: !164)
!1621 = !DILocation(line: 0, scope: !1615)
!1622 = !DILocation(line: 487, column: 9, scope: !1623)
!1623 = distinct !DILexicalBlock(scope: !1615, file: !2, line: 487, column: 9)
!1624 = !DILocation(line: 487, column: 17, scope: !1623, atomGroup: 2, atomRank: 2)
!1625 = !DILocation(line: 487, column: 17, scope: !1623, atomGroup: 2, atomRank: 1)
!1626 = !DILocation(line: 489, column: 24, scope: !1627, atomGroup: 4, atomRank: 2)
!1627 = distinct !DILexicalBlock(scope: !1623, file: !2, line: 489, column: 16)
!1628 = !DILocation(line: 489, column: 24, scope: !1627, atomGroup: 4, atomRank: 1)
!1629 = !DILocation(line: 0, scope: !1623)
!1630 = !DILocation(line: 492, column: 1, scope: !1615, atomGroup: 6, atomRank: 1)
!1631 = distinct !DISubprogram(name: "DcView_HideNamePlates", scope: !2, file: !2, line: 495, type: !338, scopeLine: 495, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1632, keyInstructions: true)
!1632 = !{!1633, !1634}
!1633 = !DILocalVariable(name: "v", arg: 1, scope: !1631, file: !2, line: 495, type: !340)
!1634 = !DILocalVariable(name: "ref", scope: !1631, file: !2, line: 496, type: !531)
!1635 = distinct !DIAssignID()
!1636 = !DILocation(line: 0, scope: !1631)
!1637 = !DILocation(line: 496, column: 5, scope: !1631)
!1638 = !DILocation(line: 498, column: 5, scope: !1631)
!1639 = !DILocation(line: 499, column: 5, scope: !1631)
!1640 = !DILocation(line: 500, column: 5, scope: !1631)
!1641 = !DILocation(line: 501, column: 5, scope: !1631)
!1642 = !DILocation(line: 502, column: 1, scope: !1631)
!1643 = !DILocation(line: 502, column: 1, scope: !1631, atomGroup: 1, atomRank: 1)
!1644 = distinct !DISubprogram(name: "DcView_SetNameText", scope: !2, file: !2, line: 505, type: !659, scopeLine: 505, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1645, keyInstructions: true)
!1645 = !{!1646, !1647, !1648}
!1646 = !DILocalVariable(name: "v", arg: 1, scope: !1644, file: !2, line: 505, type: !340)
!1647 = !DILocalVariable(name: "line", arg: 2, scope: !1644, file: !2, line: 505, type: !164)
!1648 = !DILocalVariable(name: "ref", scope: !1644, file: !2, line: 506, type: !531)
!1649 = distinct !DIAssignID()
!1650 = !DILocation(line: 0, scope: !1644)
!1651 = !DILocation(line: 506, column: 5, scope: !1644)
!1652 = !DILocation(line: 508, column: 5, scope: !1644)
!1653 = !DILocation(line: 509, column: 56, scope: !1644)
!1654 = !DILocation(line: 509, column: 5, scope: !1644)
!1655 = !DILocation(line: 510, column: 5, scope: !1644)
!1656 = !DILocation(line: 511, column: 56, scope: !1644)
!1657 = !DILocation(line: 511, column: 5, scope: !1644)
!1658 = !DILocation(line: 512, column: 1, scope: !1644)
!1659 = !DILocation(line: 512, column: 1, scope: !1644, atomGroup: 1, atomRank: 1)
!1660 = distinct !DISubprogram(name: "DcView_MenuOk", scope: !2, file: !2, line: 527, type: !659, scopeLine: 527, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1661, keyInstructions: true)
!1661 = !{!1662, !1663, !1664, !1665}
!1662 = !DILocalVariable(name: "v", arg: 1, scope: !1660, file: !2, line: 527, type: !340)
!1663 = !DILocalVariable(name: "item", arg: 2, scope: !1660, file: !2, line: 527, type: !164)
!1664 = !DILocalVariable(name: "ref", scope: !1660, file: !2, line: 528, type: !531)
!1665 = !DILocalVariable(name: "name", scope: !1660, file: !2, line: 529, type: !631)
!1666 = distinct !DIAssignID()
!1667 = !DILocation(line: 0, scope: !1660)
!1668 = distinct !DIAssignID()
!1669 = !DILocation(line: 528, column: 5, scope: !1660)
!1670 = !DILocation(line: 529, column: 5, scope: !1660)
!1671 = !DILocation(line: 531, column: 41, scope: !1660)
!1672 = !DILocation(line: 531, column: 5, scope: !1660)
!1673 = !DILocation(line: 532, column: 5, scope: !1660)
!1674 = !DILocation(line: 533, column: 5, scope: !1660)
!1675 = !DILocation(line: 534, column: 1, scope: !1660)
!1676 = !DILocation(line: 534, column: 1, scope: !1660, atomGroup: 1, atomRank: 1)
!1677 = distinct !DISubprogram(name: "DcRec_IsSlotEmpty", scope: !2, file: !2, line: 537, type: !1678, scopeLine: 537, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1680, keyInstructions: true)
!1678 = !DISubroutineType(types: !1679)
!1679 = !{!164, !456, !164}
!1680 = !{!1681, !1682, !1683}
!1681 = !DILocalVariable(name: "items", arg: 1, scope: !1677, file: !2, line: 537, type: !456)
!1682 = !DILocalVariable(name: "slot", arg: 2, scope: !1677, file: !2, line: 537, type: !164)
!1683 = !DILocalVariable(name: "empty", scope: !1677, file: !2, line: 538, type: !164)
!1684 = !DILocation(line: 0, scope: !1677)
!1685 = !DILocation(line: 540, column: 11, scope: !1677)
!1686 = !DILocation(line: 540, column: 11, scope: !1677, atomGroup: 2, atomRank: 2)
!1687 = !DILocation(line: 541, column: 15, scope: !1688)
!1688 = distinct !DILexicalBlock(scope: !1677, file: !2, line: 541, column: 9)
!1689 = !DILocation(line: 541, column: 27, scope: !1688, atomGroup: 3, atomRank: 2)
!1690 = !DILocation(line: 541, column: 27, scope: !1688, atomGroup: 3, atomRank: 1)
!1691 = !DILocation(line: 544, column: 5, scope: !1677, atomGroup: 6, atomRank: 1)
!1692 = distinct !DISubprogram(name: "DcView_LightItem", scope: !2, file: !2, line: 548, type: !1049, scopeLine: 548, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1693, keyInstructions: true)
!1693 = !{!1694, !1695, !1696, !1697, !1698, !1699}
!1694 = !DILocalVariable(name: "v", arg: 1, scope: !1692, file: !2, line: 548, type: !340)
!1695 = !DILocalVariable(name: "row", arg: 2, scope: !1692, file: !2, line: 548, type: !164)
!1696 = !DILocalVariable(name: "on", arg: 3, scope: !1692, file: !2, line: 548, type: !164)
!1697 = !DILocalVariable(name: "ref", scope: !1692, file: !2, line: 549, type: !531)
!1698 = !DILocalVariable(name: "name", scope: !1692, file: !2, line: 550, type: !631)
!1699 = !DILocalVariable(name: "flash", scope: !1692, file: !2, line: 551, type: !537)
!1700 = distinct !DIAssignID()
!1701 = !DILocation(line: 0, scope: !1692)
!1702 = distinct !DIAssignID()
!1703 = !DILocation(line: 549, column: 5, scope: !1692)
!1704 = !DILocation(line: 550, column: 5, scope: !1692)
!1705 = !DILocation(line: 553, column: 43, scope: !1692)
!1706 = !DILocation(line: 553, column: 5, scope: !1692)
!1707 = !DILocation(line: 554, column: 14, scope: !1692, atomGroup: 1, atomRank: 3)
!1708 = !DILocation(line: 555, column: 5, scope: !1692)
!1709 = !DILocation(line: 556, column: 9, scope: !1710, atomGroup: 2, atomRank: 2)
!1710 = distinct !DILexicalBlock(scope: !1692, file: !2, line: 556, column: 9)
!1711 = !DILocation(line: 0, scope: !1710)
!1712 = !DILocation(line: 561, column: 1, scope: !1692)
!1713 = !DILocation(line: 561, column: 1, scope: !1692, atomGroup: 3, atomRank: 1)
!1714 = distinct !DISubprogram(name: "DcList_InputMenu", scope: !2, file: !2, line: 564, type: !459, scopeLine: 564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1715, keyInstructions: true)
!1715 = !{!1716, !1717, !1718, !1721, !1725, !1727, !1730}
!1716 = !DILocalVariable(name: "d", arg: 1, scope: !1714, file: !2, line: 564, type: !461)
!1717 = !DILocalVariable(name: "rec", scope: !1714, file: !2, line: 565, type: !152)
!1718 = !DILocalVariable(name: "v", scope: !1719, file: !2, line: 568, type: !988)
!1719 = distinct !DILexicalBlock(scope: !1720, file: !2, line: 567, column: 38)
!1720 = distinct !DILexicalBlock(scope: !1714, file: !2, line: 567, column: 9)
!1721 = !DILocalVariable(name: "v", scope: !1722, file: !2, line: 604, type: !988)
!1722 = distinct !DILexicalBlock(scope: !1723, file: !2, line: 603, column: 40)
!1723 = distinct !DILexicalBlock(scope: !1724, file: !2, line: 603, column: 16)
!1724 = distinct !DILexicalBlock(scope: !1720, file: !2, line: 598, column: 16)
!1725 = !DILocalVariable(name: "cursor", scope: !1722, file: !2, line: 605, type: !1726)
!1726 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !164, size: 32)
!1727 = !DILocalVariable(name: "v", scope: !1728, file: !2, line: 614, type: !988)
!1728 = distinct !DILexicalBlock(scope: !1729, file: !2, line: 613, column: 40)
!1729 = distinct !DILexicalBlock(scope: !1723, file: !2, line: 613, column: 16)
!1730 = !DILocalVariable(name: "cursor", scope: !1728, file: !2, line: 615, type: !1726)
!1731 = distinct !DIAssignID()
!1732 = !DILocation(line: 0, scope: !1048, inlinedAt: !1733)
!1733 = distinct !DILocation(line: 621, column: 9, scope: !1728)
!1734 = distinct !DIAssignID()
!1735 = distinct !DIAssignID()
!1736 = !DILocation(line: 0, scope: !1048, inlinedAt: !1737)
!1737 = distinct !DILocation(line: 617, column: 9, scope: !1728)
!1738 = distinct !DIAssignID()
!1739 = distinct !DIAssignID()
!1740 = !DILocation(line: 0, scope: !1048, inlinedAt: !1741)
!1741 = distinct !DILocation(line: 611, column: 9, scope: !1722)
!1742 = distinct !DIAssignID()
!1743 = distinct !DIAssignID()
!1744 = !DILocation(line: 0, scope: !1048, inlinedAt: !1745)
!1745 = distinct !DILocation(line: 607, column: 9, scope: !1722)
!1746 = distinct !DIAssignID()
!1747 = distinct !DIAssignID()
!1748 = !DILocation(line: 0, scope: !1692, inlinedAt: !1749)
!1749 = distinct !DILocation(line: 580, column: 17, scope: !1750)
!1750 = distinct !DILexicalBlock(scope: !1719, file: !2, line: 571, column: 32)
!1751 = distinct !DIAssignID()
!1752 = distinct !DIAssignID()
!1753 = !DILocation(line: 0, scope: !1692, inlinedAt: !1754)
!1754 = distinct !DILocation(line: 575, column: 17, scope: !1750)
!1755 = distinct !DIAssignID()
!1756 = distinct !DIAssignID()
!1757 = !DILocation(line: 0, scope: !1660, inlinedAt: !1758)
!1758 = distinct !DILocation(line: 570, column: 9, scope: !1719)
!1759 = distinct !DIAssignID()
!1760 = distinct !DIAssignID()
!1761 = !DILocation(line: 0, scope: !1714)
!1762 = !DILocation(line: 565, column: 5, scope: !1714)
!1763 = !DILocation(line: 567, column: 17, scope: !1720)
!1764 = !DILocation(line: 567, column: 29, scope: !1720)
!1765 = !DILocation(line: 567, column: 29, scope: !1720, atomGroup: 1, atomRank: 2)
!1766 = !DILocation(line: 567, column: 29, scope: !1720, atomGroup: 1, atomRank: 1)
!1767 = !DILocation(line: 568, column: 41, scope: !1719, atomGroup: 2, atomRank: 3)
!1768 = !DILocation(line: 0, scope: !1719)
!1769 = !DILocation(line: 570, column: 29, scope: !1719)
!1770 = !DILocation(line: 528, column: 5, scope: !1660, inlinedAt: !1758)
!1771 = !DILocation(line: 529, column: 5, scope: !1660, inlinedAt: !1758)
!1772 = !DILocation(line: 531, column: 41, scope: !1660, inlinedAt: !1758)
!1773 = !DILocation(line: 531, column: 5, scope: !1660, inlinedAt: !1758)
!1774 = !DILocation(line: 532, column: 5, scope: !1660, inlinedAt: !1758)
!1775 = !DILocation(line: 533, column: 5, scope: !1660, inlinedAt: !1758)
!1776 = !DILocation(line: 534, column: 1, scope: !1660, inlinedAt: !1758)
!1777 = !DILocation(line: 571, column: 20, scope: !1719, atomGroup: 3, atomRank: 2)
!1778 = !DILocation(line: 571, column: 9, scope: !1719, atomGroup: 3, atomRank: 1)
!1779 = !DILocation(line: 573, column: 20, scope: !1750)
!1780 = !DILocation(line: 573, column: 26, scope: !1750, atomGroup: 4, atomRank: 1)
!1781 = !DILocation(line: 574, column: 34, scope: !1750)
!1782 = !DILocation(line: 574, column: 17, scope: !1750)
!1783 = !DILocation(line: 575, column: 40, scope: !1750)
!1784 = !DILocation(line: 549, column: 5, scope: !1692, inlinedAt: !1754)
!1785 = !DILocation(line: 550, column: 5, scope: !1692, inlinedAt: !1754)
!1786 = !DILocation(line: 553, column: 43, scope: !1692, inlinedAt: !1754)
!1787 = !DILocation(line: 553, column: 5, scope: !1692, inlinedAt: !1754)
!1788 = !DILocation(line: 555, column: 5, scope: !1692, inlinedAt: !1754)
!1789 = !DILocation(line: 0, scope: !1710, inlinedAt: !1754)
!1790 = !DILocation(line: 561, column: 1, scope: !1692, inlinedAt: !1754)
!1791 = !DILocation(line: 0, scope: !1677, inlinedAt: !1792)
!1792 = distinct !DILocation(line: 577, column: 24, scope: !1750)
!1793 = !DILocation(line: 541, column: 15, scope: !1688, inlinedAt: !1792)
!1794 = !DILocation(line: 541, column: 27, scope: !1688, inlinedAt: !1792, atomGroup: 3, atomRank: 2)
!1795 = !DILocation(line: 577, column: 17, scope: !1750, atomGroup: 7, atomRank: 1)
!1796 = distinct !{!1796, !1797, !1798}
!1797 = !DILocation(line: 577, column: 17, scope: !1750)
!1798 = !DILocation(line: 579, column: 17, scope: !1750)
!1799 = !DILocation(line: 540, column: 11, scope: !1677, inlinedAt: !1792, atomGroup: 250, atomRank: 2)
!1800 = !DILocation(line: 541, column: 27, scope: !1688, inlinedAt: !1792, atomGroup: 251, atomRank: 2)
!1801 = !DILocation(line: 577, column: 17, scope: !1750, atomGroup: 254, atomRank: 1)
!1802 = !DILocation(line: 540, column: 11, scope: !1677, inlinedAt: !1792, atomGroup: 255, atomRank: 2)
!1803 = !DILocation(line: 541, column: 27, scope: !1688, inlinedAt: !1792, atomGroup: 256, atomRank: 2)
!1804 = !DILocation(line: 577, column: 17, scope: !1750, atomGroup: 259, atomRank: 1)
!1805 = !DILocation(line: 540, column: 11, scope: !1677, inlinedAt: !1792, atomGroup: 260, atomRank: 2)
!1806 = !DILocation(line: 541, column: 27, scope: !1688, inlinedAt: !1792, atomGroup: 261, atomRank: 2)
!1807 = !DILocation(line: 577, column: 17, scope: !1750, atomGroup: 264, atomRank: 1)
!1808 = !DILocation(line: 540, column: 11, scope: !1677, inlinedAt: !1792, atomGroup: 265, atomRank: 2)
!1809 = !DILocation(line: 541, column: 27, scope: !1688, inlinedAt: !1792, atomGroup: 266, atomRank: 2)
!1810 = !DILocation(line: 577, column: 17, scope: !1750, atomGroup: 269, atomRank: 1)
!1811 = !DILocation(line: 540, column: 11, scope: !1677, inlinedAt: !1792, atomGroup: 270, atomRank: 2)
!1812 = !DILocation(line: 541, column: 27, scope: !1688, inlinedAt: !1792, atomGroup: 271, atomRank: 2)
!1813 = !DILocation(line: 577, column: 17, scope: !1750, atomGroup: 274, atomRank: 1)
!1814 = !DILocation(line: 540, column: 11, scope: !1677, inlinedAt: !1792, atomGroup: 275, atomRank: 2)
!1815 = !DILocation(line: 541, column: 27, scope: !1688, inlinedAt: !1792, atomGroup: 276, atomRank: 2)
!1816 = !DILocation(line: 577, column: 17, scope: !1750, atomGroup: 279, atomRank: 1)
!1817 = !DILocation(line: 0, scope: !1750)
!1818 = !DILocation(line: 549, column: 5, scope: !1692, inlinedAt: !1749)
!1819 = !DILocation(line: 550, column: 5, scope: !1692, inlinedAt: !1749)
!1820 = !DILocation(line: 553, column: 43, scope: !1692, inlinedAt: !1749)
!1821 = !DILocation(line: 553, column: 5, scope: !1692, inlinedAt: !1749)
!1822 = !DILocation(line: 555, column: 5, scope: !1692, inlinedAt: !1749)
!1823 = !DILocation(line: 0, scope: !1710, inlinedAt: !1749)
!1824 = !DILocation(line: 561, column: 1, scope: !1692, inlinedAt: !1749)
!1825 = !DILocation(line: 581, column: 17, scope: !1750)
!1826 = !DILocation(line: 582, column: 17, scope: !1750, atomGroup: 9, atomRank: 1)
!1827 = !DILocation(line: 584, column: 42, scope: !1750)
!1828 = !DILocation(line: 0, scope: !910, inlinedAt: !1829)
!1829 = distinct !DILocation(line: 584, column: 23, scope: !1750)
!1830 = !DILocation(line: 264, column: 15, scope: !910, inlinedAt: !1829)
!1831 = !DILocation(line: 0, scope: !902, inlinedAt: !1832)
!1832 = distinct !DILocation(line: 264, column: 19, scope: !910, inlinedAt: !1829)
!1833 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !1832)
!1834 = !{!1835}
!1835 = distinct !{!1835, !1836, !"DcChars_GetRec: argument 0"}
!1836 = distinct !{!1836, !"DcChars_GetRec"}
!1837 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !1832)
!1838 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !1832, atomGroup: 1, atomRank: 2)
!1839 = !DILocation(line: 264, column: 12, scope: !910, inlinedAt: !1829)
!1840 = !DILocation(line: 264, column: 12, scope: !910, inlinedAt: !1829, atomGroup: 1, atomRank: 1)
!1841 = distinct !DIAssignID()
!1842 = !DILocation(line: 585, column: 42, scope: !1750)
!1843 = !DILocation(line: 585, column: 53, scope: !1750)
!1844 = !DILocation(line: 585, column: 49, scope: !1750)
!1845 = !DILocation(line: 585, column: 17, scope: !1750)
!1846 = !DILocation(line: 586, column: 20, scope: !1750)
!1847 = !DILocation(line: 586, column: 26, scope: !1750, atomGroup: 11, atomRank: 1)
!1848 = !DILocation(line: 587, column: 17, scope: !1750)
!1849 = !DILocation(line: 588, column: 17, scope: !1750, atomGroup: 12, atomRank: 1)
!1850 = !DILocation(line: 590, column: 20, scope: !1750)
!1851 = !DILocation(line: 590, column: 26, scope: !1750, atomGroup: 13, atomRank: 1)
!1852 = !DILocation(line: 591, column: 17, scope: !1750)
!1853 = !DILocation(line: 592, column: 17, scope: !1750)
!1854 = !DILocation(line: 593, column: 17, scope: !1750)
!1855 = !DILocation(line: 594, column: 17, scope: !1750)
!1856 = !DILocation(line: 595, column: 17, scope: !1750)
!1857 = !DILocation(line: 596, column: 17, scope: !1750, atomGroup: 14, atomRank: 1)
!1858 = !DILocation(line: 598, column: 36, scope: !1724)
!1859 = !DILocation(line: 598, column: 36, scope: !1724, atomGroup: 15, atomRank: 2)
!1860 = !DILocation(line: 598, column: 36, scope: !1724, atomGroup: 15, atomRank: 1)
!1861 = !DILocation(line: 599, column: 28, scope: !1862)
!1862 = distinct !DILexicalBlock(scope: !1724, file: !2, line: 598, column: 45)
!1863 = !DILocation(line: 599, column: 9, scope: !1862)
!1864 = !DILocation(line: 600, column: 9, scope: !1862)
!1865 = !DILocation(line: 601, column: 12, scope: !1862)
!1866 = !DILocation(line: 601, column: 18, scope: !1862, atomGroup: 16, atomRank: 1)
!1867 = !DILocation(line: 602, column: 9, scope: !1862)
!1868 = !DILocation(line: 603, column: 5, scope: !1862)
!1869 = !DILocation(line: 603, column: 24, scope: !1723)
!1870 = !DILocation(line: 603, column: 35, scope: !1723)
!1871 = !DILocation(line: 603, column: 35, scope: !1723, atomGroup: 17, atomRank: 2)
!1872 = !DILocation(line: 603, column: 35, scope: !1723, atomGroup: 17, atomRank: 1)
!1873 = !DILocation(line: 604, column: 41, scope: !1722, atomGroup: 18, atomRank: 3)
!1874 = !DILocation(line: 0, scope: !1722)
!1875 = !DILocation(line: 607, column: 32, scope: !1722)
!1876 = !DILocation(line: 471, column: 5, scope: !1048, inlinedAt: !1745)
!1877 = !DILocation(line: 472, column: 5, scope: !1048, inlinedAt: !1745)
!1878 = !DILocation(line: 474, column: 41, scope: !1048, inlinedAt: !1745)
!1879 = !DILocation(line: 474, column: 5, scope: !1048, inlinedAt: !1745)
!1880 = !DILocation(line: 475, column: 5, scope: !1048, inlinedAt: !1745)
!1881 = !DILocation(line: 0, scope: !1244, inlinedAt: !1745)
!1882 = !DILocation(line: 481, column: 1, scope: !1048, inlinedAt: !1745)
!1883 = !DILocation(line: 608, column: 22, scope: !1722)
!1884 = !DILocation(line: 608, column: 22, scope: !1722, atomGroup: 19, atomRank: 2)
!1885 = !DILocation(line: 608, column: 22, scope: !1722, atomGroup: 19, atomRank: 1)
!1886 = !DILocation(line: 0, scope: !1615, inlinedAt: !1887)
!1887 = distinct !DILocation(line: 610, column: 9, scope: !1722)
!1888 = !DILocation(line: 487, column: 17, scope: !1623, inlinedAt: !1887, atomGroup: 2, atomRank: 2)
!1889 = !DILocation(line: 487, column: 17, scope: !1623, inlinedAt: !1887, atomGroup: 2, atomRank: 1)
!1890 = !DILocation(line: 489, column: 24, scope: !1627, inlinedAt: !1887, atomGroup: 4, atomRank: 2)
!1891 = !DILocation(line: 489, column: 24, scope: !1627, inlinedAt: !1887, atomGroup: 4, atomRank: 1)
!1892 = !DILocation(line: 0, scope: !1623, inlinedAt: !1887)
!1893 = !DILocation(line: 474, column: 41, scope: !1048, inlinedAt: !1741)
!1894 = !DILocation(line: 492, column: 1, scope: !1615, inlinedAt: !1887, atomGroup: 6, atomRank: 1)
!1895 = !DILocation(line: 611, column: 29, scope: !1722)
!1896 = !DILocation(line: 471, column: 5, scope: !1048, inlinedAt: !1741)
!1897 = !DILocation(line: 472, column: 5, scope: !1048, inlinedAt: !1741)
!1898 = !DILocation(line: 474, column: 5, scope: !1048, inlinedAt: !1741)
!1899 = !DILocation(line: 475, column: 5, scope: !1048, inlinedAt: !1741)
!1900 = !DILocation(line: 0, scope: !1244, inlinedAt: !1741)
!1901 = !DILocation(line: 481, column: 1, scope: !1048, inlinedAt: !1741)
!1902 = !DILocation(line: 612, column: 9, scope: !1722)
!1903 = !DILocation(line: 613, column: 5, scope: !1722)
!1904 = !DILocation(line: 613, column: 35, scope: !1729)
!1905 = !DILocation(line: 613, column: 35, scope: !1729, atomGroup: 21, atomRank: 2)
!1906 = !DILocation(line: 613, column: 35, scope: !1729, atomGroup: 21, atomRank: 1)
!1907 = !DILocation(line: 614, column: 41, scope: !1728, atomGroup: 22, atomRank: 3)
!1908 = !DILocation(line: 0, scope: !1728)
!1909 = !DILocation(line: 617, column: 32, scope: !1728)
!1910 = !DILocation(line: 471, column: 5, scope: !1048, inlinedAt: !1737)
!1911 = !DILocation(line: 472, column: 5, scope: !1048, inlinedAt: !1737)
!1912 = !DILocation(line: 474, column: 41, scope: !1048, inlinedAt: !1737)
!1913 = !DILocation(line: 474, column: 5, scope: !1048, inlinedAt: !1737)
!1914 = !DILocation(line: 475, column: 5, scope: !1048, inlinedAt: !1737)
!1915 = !DILocation(line: 0, scope: !1244, inlinedAt: !1737)
!1916 = !DILocation(line: 481, column: 1, scope: !1048, inlinedAt: !1737)
!1917 = !DILocation(line: 618, column: 22, scope: !1728)
!1918 = !DILocation(line: 618, column: 22, scope: !1728, atomGroup: 23, atomRank: 2)
!1919 = !DILocation(line: 618, column: 22, scope: !1728, atomGroup: 23, atomRank: 1)
!1920 = !DILocation(line: 0, scope: !1615, inlinedAt: !1921)
!1921 = distinct !DILocation(line: 620, column: 9, scope: !1728)
!1922 = !DILocation(line: 487, column: 17, scope: !1623, inlinedAt: !1921, atomGroup: 2, atomRank: 2)
!1923 = !DILocation(line: 487, column: 17, scope: !1623, inlinedAt: !1921, atomGroup: 2, atomRank: 1)
!1924 = !DILocation(line: 489, column: 24, scope: !1627, inlinedAt: !1921, atomGroup: 4, atomRank: 2)
!1925 = !DILocation(line: 489, column: 24, scope: !1627, inlinedAt: !1921, atomGroup: 4, atomRank: 1)
!1926 = !DILocation(line: 0, scope: !1623, inlinedAt: !1921)
!1927 = !DILocation(line: 492, column: 1, scope: !1615, inlinedAt: !1921, atomGroup: 6, atomRank: 1)
!1928 = !DILocation(line: 621, column: 29, scope: !1728)
!1929 = !DILocation(line: 471, column: 5, scope: !1048, inlinedAt: !1733)
!1930 = !DILocation(line: 472, column: 5, scope: !1048, inlinedAt: !1733)
!1931 = !DILocation(line: 474, column: 41, scope: !1048, inlinedAt: !1733)
!1932 = !DILocation(line: 474, column: 5, scope: !1048, inlinedAt: !1733)
!1933 = !DILocation(line: 475, column: 5, scope: !1048, inlinedAt: !1733)
!1934 = !DILocation(line: 0, scope: !1244, inlinedAt: !1733)
!1935 = !DILocation(line: 481, column: 1, scope: !1048, inlinedAt: !1733)
!1936 = !DILocation(line: 622, column: 9, scope: !1728)
!1937 = !DILocation(line: 623, column: 5, scope: !1728)
!1938 = !DILocation(line: 624, column: 1, scope: !1714)
!1939 = !DILocation(line: 624, column: 1, scope: !1714, atomGroup: 25, atomRank: 1)
!1940 = !DISubprogram(name: "PassWin_OpenEx", scope: !153, file: !153, line: 395, type: !1941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1941 = !DISubroutineType(types: !1942)
!1942 = !{null, !1943, !164, !164}
!1943 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!1944 = !DISubprogram(name: "Dialog_SetMsg", scope: !153, file: !153, line: 49, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1945 = !DISubroutineType(types: !1946)
!1946 = !{null, !164}
!1947 = !DISubprogram(name: "Dialog_Start", scope: !153, file: !153, line: 46, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1948 = !DISubprogram(name: "Dialog_SetCursor", scope: !153, file: !153, line: 48, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1949 = !DISubprogram(name: "Dialog_SetChoices", scope: !153, file: !153, line: 47, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1950 = !DISubprogram(name: "MsgWin_Open", scope: !223, file: !223, line: 119, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1951 = distinct !DISubprogram(name: "DcList_WrapItemCursor", scope: !2, file: !2, line: 651, type: !1616, scopeLine: 651, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1952, keyInstructions: true)
!1952 = !{!1953, !1954}
!1953 = !DILocalVariable(name: "cursor", arg: 1, scope: !1951, file: !2, line: 651, type: !457)
!1954 = !DILocalVariable(name: "max", scope: !1951, file: !2, line: 652, type: !164)
!1955 = !DILocation(line: 0, scope: !1951)
!1956 = !DILocation(line: 654, column: 9, scope: !1957)
!1957 = distinct !DILexicalBlock(scope: !1951, file: !2, line: 654, column: 9)
!1958 = !DILocation(line: 654, column: 17, scope: !1957, atomGroup: 2, atomRank: 2)
!1959 = !DILocation(line: 654, column: 17, scope: !1957, atomGroup: 2, atomRank: 1)
!1960 = !DILocation(line: 656, column: 24, scope: !1961, atomGroup: 4, atomRank: 2)
!1961 = distinct !DILexicalBlock(scope: !1957, file: !2, line: 656, column: 16)
!1962 = !DILocation(line: 656, column: 24, scope: !1961, atomGroup: 4, atomRank: 1)
!1963 = !DILocation(line: 0, scope: !1957)
!1964 = !DILocation(line: 659, column: 1, scope: !1951, atomGroup: 6, atomRank: 1)
!1965 = distinct !DISubprogram(name: "DcList_IsRowSkipped", scope: !2, file: !2, line: 662, type: !1678, scopeLine: 662, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1966, keyInstructions: true)
!1966 = !{!1967, !1968, !1969}
!1967 = !DILocalVariable(name: "items", arg: 1, scope: !1965, file: !2, line: 662, type: !456)
!1968 = !DILocalVariable(name: "row", arg: 2, scope: !1965, file: !2, line: 662, type: !164)
!1969 = !DILocalVariable(name: "ret", scope: !1965, file: !2, line: 663, type: !164)
!1970 = !DILocation(line: 0, scope: !1965)
!1971 = !DILocation(line: 665, column: 11, scope: !1965)
!1972 = !DILocation(line: 665, column: 11, scope: !1965, atomGroup: 2, atomRank: 2)
!1973 = !DILocation(line: 666, column: 15, scope: !1974)
!1974 = distinct !DILexicalBlock(scope: !1965, file: !2, line: 666, column: 9)
!1975 = !DILocation(line: 666, column: 27, scope: !1974, atomGroup: 3, atomRank: 2)
!1976 = !DILocation(line: 666, column: 27, scope: !1974, atomGroup: 3, atomRank: 1)
!1977 = !DILocation(line: 669, column: 5, scope: !1965, atomGroup: 6, atomRank: 1)
!1978 = distinct !DISubprogram(name: "DcList_DrawNames", scope: !2, file: !2, line: 673, type: !659, scopeLine: 673, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !1979, keyInstructions: true)
!1979 = !{!1980, !1981, !1982, !1983, !1984}
!1980 = !DILocalVariable(name: "view", arg: 1, scope: !1978, file: !2, line: 673, type: !340)
!1981 = !DILocalVariable(name: "chara", arg: 2, scope: !1978, file: !2, line: 673, type: !164)
!1982 = !DILocalVariable(name: "ref", scope: !1978, file: !2, line: 674, type: !531)
!1983 = !DILocalVariable(name: "uv", scope: !1978, file: !2, line: 675, type: !579)
!1984 = !DILocalVariable(name: "flash", scope: !1978, file: !2, line: 676, type: !537)
!1985 = distinct !DIAssignID()
!1986 = distinct !DIAssignID()
!1987 = !DILocation(line: 0, scope: !1978)
!1988 = distinct !DIAssignID()
!1989 = !DILocation(line: 674, column: 5, scope: !1978)
!1990 = !DILocation(line: 675, column: 5, scope: !1978)
!1991 = !DILocation(line: 676, column: 38, scope: !1978, atomGroup: 1, atomRank: 3)
!1992 = !DILocation(line: 678, column: 5, scope: !1978)
!1993 = !DILocation(line: 679, column: 57, scope: !1978)
!1994 = !DILocation(line: 679, column: 5, scope: !1978)
!1995 = !DILocation(line: 680, column: 11, scope: !1978, atomGroup: 2, atomRank: 1)
!1996 = distinct !DIAssignID()
!1997 = !DILocation(line: 681, column: 8, scope: !1978)
!1998 = !DILocation(line: 681, column: 11, scope: !1978, atomGroup: 3, atomRank: 1)
!1999 = distinct !DIAssignID()
!2000 = !DILocation(line: 682, column: 8, scope: !1978)
!2001 = !DILocation(line: 682, column: 11, scope: !1978, atomGroup: 4, atomRank: 1)
!2002 = distinct !DIAssignID()
!2003 = !DILocation(line: 683, column: 8, scope: !1978)
!2004 = !DILocation(line: 683, column: 11, scope: !1978, atomGroup: 5, atomRank: 1)
!2005 = distinct !DIAssignID()
!2006 = !DILocalVariable(name: "ref", scope: !2007, file: !2, line: 636, type: !531)
!2007 = distinct !DISubprogram(name: "DcList_SetUv", scope: !2, file: !2, line: 635, type: !2008, scopeLine: 635, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2010, keyInstructions: true)
!2008 = !DISubroutineType(types: !2009)
!2009 = !{null, !561, !562, !562, !613}
!2010 = !{!2011, !2012, !2013, !2014, !2006}
!2011 = !DILocalVariable(name: "flash", arg: 1, scope: !2007, file: !2, line: 635, type: !561)
!2012 = !DILocalVariable(name: "parent", arg: 2, scope: !2007, file: !2, line: 635, type: !562)
!2013 = !DILocalVariable(name: "name", arg: 3, scope: !2007, file: !2, line: 635, type: !562)
!2014 = !DILocalVariable(name: "uv", arg: 4, scope: !2007, file: !2, line: 635, type: !613)
!2015 = !DILocation(line: 0, scope: !2007, inlinedAt: !2016)
!2016 = distinct !DILocation(line: 684, column: 5, scope: !1978)
!2017 = !DILocation(line: 636, column: 5, scope: !2007, inlinedAt: !2016)
!2018 = !DILocation(line: 638, column: 5, scope: !2007, inlinedAt: !2016)
!2019 = !DILocation(line: 639, column: 5, scope: !2007, inlinedAt: !2016)
!2020 = !DILocation(line: 640, column: 1, scope: !2007, inlinedAt: !2016)
!2021 = !DILocation(line: 685, column: 5, scope: !1978)
!2022 = !DILocation(line: 686, column: 57, scope: !1978)
!2023 = !DILocation(line: 686, column: 5, scope: !1978)
!2024 = !DILocation(line: 687, column: 1, scope: !1978)
!2025 = !DILocation(line: 687, column: 1, scope: !1978, atomGroup: 6, atomRank: 1)
!2026 = distinct !DISubprogram(name: "DcList_LightItemRow", scope: !2, file: !2, line: 690, type: !1049, scopeLine: 690, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2027, keyInstructions: true)
!2027 = !{!2028, !2029, !2030, !2031, !2032, !2033}
!2028 = !DILocalVariable(name: "view", arg: 1, scope: !2026, file: !2, line: 690, type: !340)
!2029 = !DILocalVariable(name: "row", arg: 2, scope: !2026, file: !2, line: 690, type: !164)
!2030 = !DILocalVariable(name: "on", arg: 3, scope: !2026, file: !2, line: 690, type: !164)
!2031 = !DILocalVariable(name: "ref", scope: !2026, file: !2, line: 691, type: !531)
!2032 = !DILocalVariable(name: "name", scope: !2026, file: !2, line: 692, type: !631)
!2033 = !DILocalVariable(name: "flash", scope: !2026, file: !2, line: 693, type: !537)
!2034 = distinct !DIAssignID()
!2035 = !DILocation(line: 0, scope: !2026)
!2036 = distinct !DIAssignID()
!2037 = !DILocation(line: 691, column: 5, scope: !2026)
!2038 = !DILocation(line: 692, column: 5, scope: !2026)
!2039 = !DILocation(line: 695, column: 43, scope: !2026)
!2040 = !DILocation(line: 695, column: 5, scope: !2026)
!2041 = !DILocation(line: 696, column: 14, scope: !2026, atomGroup: 1, atomRank: 3)
!2042 = !DILocation(line: 697, column: 5, scope: !2026)
!2043 = !DILocation(line: 698, column: 9, scope: !2044, atomGroup: 2, atomRank: 2)
!2044 = distinct !DILexicalBlock(scope: !2026, file: !2, line: 698, column: 9)
!2045 = !DILocation(line: 0, scope: !2044)
!2046 = !DILocation(line: 703, column: 1, scope: !2026)
!2047 = !DILocation(line: 703, column: 1, scope: !2026, atomGroup: 3, atomRank: 1)
!2048 = distinct !DISubprogram(name: "DcList_DrawItems", scope: !2, file: !2, line: 706, type: !2049, scopeLine: 706, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2051, keyInstructions: true)
!2049 = !DISubroutineType(types: !2050)
!2050 = !{null, !461, !164}
!2051 = !{!2052, !2053, !2054, !2055, !2056, !2057, !2058, !2059, !2062, !2063, !2069, !2070}
!2052 = !DILocalVariable(name: "list", arg: 1, scope: !2048, file: !2, line: 706, type: !461)
!2053 = !DILocalVariable(name: "cursor", arg: 2, scope: !2048, file: !2, line: 706, type: !164)
!2054 = !DILocalVariable(name: "flash", scope: !2048, file: !2, line: 707, type: !537)
!2055 = !DILocalVariable(name: "ref", scope: !2048, file: !2, line: 708, type: !531)
!2056 = !DILocalVariable(name: "uv", scope: !2048, file: !2, line: 709, type: !579)
!2057 = !DILocalVariable(name: "name", scope: !2048, file: !2, line: 710, type: !631)
!2058 = !DILocalVariable(name: "i", scope: !2048, file: !2, line: 711, type: !164)
!2059 = !DILocalVariable(name: "item", scope: !2060, file: !2, line: 714, type: !158)
!2060 = distinct !DILexicalBlock(scope: !2061, file: !2, line: 713, column: 29)
!2061 = distinct !DILexicalBlock(scope: !2048, file: !2, line: 713, column: 5)
!2062 = !DILocalVariable(name: "slots", scope: !2060, file: !2, line: 715, type: !164)
!2063 = !DILocalVariable(name: "__r2l1", scope: !2064, file: !2, line: 736, type: !164)
!2064 = distinct !DILexicalBlock(scope: !2065, file: !2, line: 736, column: 18)
!2065 = distinct !DILexicalBlock(scope: !2066, file: !2, line: 735, column: 29)
!2066 = distinct !DILexicalBlock(scope: !2067, file: !2, line: 735, column: 17)
!2067 = distinct !DILexicalBlock(scope: !2068, file: !2, line: 734, column: 24)
!2068 = distinct !DILexicalBlock(scope: !2060, file: !2, line: 734, column: 13)
!2069 = !DILocalVariable(name: "__r2l2", scope: !2064, file: !2, line: 736, type: !165)
!2070 = !DILocalVariable(name: "__r2l3", scope: !2064, file: !2, line: 736, type: !613)
!2071 = distinct !DIAssignID()
!2072 = distinct !DIAssignID()
!2073 = distinct !DIAssignID()
!2074 = !DILocation(line: 0, scope: !2048)
!2075 = distinct !DIAssignID()
!2076 = distinct !DIAssignID()
!2077 = !DILocation(line: 707, column: 38, scope: !2048, atomGroup: 1, atomRank: 3)
!2078 = !DILocation(line: 708, column: 5, scope: !2048)
!2079 = !DILocation(line: 709, column: 5, scope: !2048)
!2080 = !DILocation(line: 710, column: 5, scope: !2048)
!2081 = !DILocation(line: 713, column: 5, scope: !2048, atomGroup: 192, atomRank: 1)
!2082 = !DILocation(line: 714, column: 20, scope: !2060)
!2083 = !DILocation(line: 714, column: 20, scope: !2060, atomGroup: 5, atomRank: 2)
!2084 = !DILocation(line: 0, scope: !2060)
!2085 = !DILocation(line: 715, column: 27, scope: !2060)
!2086 = !DILocation(line: 715, column: 35, scope: !2060)
!2087 = !DILocation(line: 715, column: 40, scope: !2060)
!2088 = !DILocation(line: 715, column: 21, scope: !2060)
!2089 = !DILocation(line: 715, column: 45, scope: !2060)
!2090 = !DILocation(line: 715, column: 45, scope: !2060, atomGroup: 6, atomRank: 3)
!2091 = !DILocation(line: 717, column: 45, scope: !2060)
!2092 = !DILocation(line: 717, column: 9, scope: !2060)
!2093 = !DILocation(line: 718, column: 9, scope: !2060)
!2094 = !DILocation(line: 719, column: 18, scope: !2095, atomGroup: 7, atomRank: 2)
!2095 = distinct !DILexicalBlock(scope: !2060, file: !2, line: 719, column: 13)
!2096 = !DILocation(line: 719, column: 18, scope: !2095, atomGroup: 7, atomRank: 1)
!2097 = !DILocation(line: 720, column: 62, scope: !2098)
!2098 = distinct !DILexicalBlock(scope: !2095, file: !2, line: 719, column: 24)
!2099 = !DILocation(line: 720, column: 13, scope: !2098)
!2100 = !DILocation(line: 722, column: 9, scope: !2060)
!2101 = !DILocation(line: 723, column: 15, scope: !2102, atomGroup: 8, atomRank: 2)
!2102 = distinct !DILexicalBlock(scope: !2060, file: !2, line: 723, column: 13)
!2103 = !DILocation(line: 0, scope: !2102)
!2104 = !DILocation(line: 728, column: 15, scope: !2060, atomGroup: 9, atomRank: 1)
!2105 = distinct !DIAssignID()
!2106 = !DILocation(line: 729, column: 15, scope: !2060, atomGroup: 10, atomRank: 1)
!2107 = distinct !DIAssignID()
!2108 = !DILocation(line: 730, column: 15, scope: !2060, atomGroup: 11, atomRank: 1)
!2109 = distinct !DIAssignID()
!2110 = !DILocation(line: 731, column: 15, scope: !2060, atomGroup: 12, atomRank: 1)
!2111 = distinct !DIAssignID()
!2112 = !DILocation(line: 732, column: 9, scope: !2060)
!2113 = !DILocation(line: 733, column: 9, scope: !2060)
!2114 = !DILocation(line: 735, column: 23, scope: !2066, atomGroup: 14, atomRank: 2)
!2115 = !DILocation(line: 735, column: 23, scope: !2066, atomGroup: 14, atomRank: 1)
!2116 = !DILocation(line: 736, column: 75, scope: !2064)
!2117 = !DILocation(line: 736, column: 69, scope: !2064)
!2118 = !DILocation(line: 736, column: 42, scope: !2064, atomGroup: 15, atomRank: 2)
!2119 = !DILocation(line: 0, scope: !2064)
!2120 = !DILocation(line: 736, column: 114, scope: !2064)
!2121 = !DILocation(line: 736, column: 108, scope: !2064)
!2122 = !DILocation(line: 736, column: 132, scope: !2064)
!2123 = !DILocalVariable(name: "uv", arg: 1, scope: !2124, file: !2, line: 643, type: !613)
!2124 = distinct !DISubprogram(name: "DcList_SetCell", scope: !2, file: !2, line: 643, type: !2125, scopeLine: 643, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2127, keyInstructions: true)
!2125 = !DISubroutineType(types: !2126)
!2126 = !{null, !613, !164, !164, !164, !164}
!2127 = !{!2123, !2128, !2129, !2130, !2131}
!2128 = !DILocalVariable(name: "col", arg: 2, scope: !2124, file: !2, line: 643, type: !164)
!2129 = !DILocalVariable(name: "row", arg: 3, scope: !2124, file: !2, line: 643, type: !164)
!2130 = !DILocalVariable(name: "w", arg: 4, scope: !2124, file: !2, line: 643, type: !164)
!2131 = !DILocalVariable(name: "h", arg: 5, scope: !2124, file: !2, line: 643, type: !164)
!2132 = !DILocation(line: 0, scope: !2124, inlinedAt: !2133)
!2133 = distinct !DILocation(line: 736, column: 172, scope: !2064)
!2134 = !DILocation(line: 644, column: 18, scope: !2124, inlinedAt: !2133, atomGroup: 1, atomRank: 2)
!2135 = !DILocation(line: 644, column: 12, scope: !2124, inlinedAt: !2133, atomGroup: 1, atomRank: 1)
!2136 = distinct !DIAssignID()
!2137 = !DILocation(line: 645, column: 18, scope: !2124, inlinedAt: !2133, atomGroup: 2, atomRank: 2)
!2138 = !DILocation(line: 645, column: 12, scope: !2124, inlinedAt: !2133, atomGroup: 2, atomRank: 1)
!2139 = distinct !DIAssignID()
!2140 = !DILocation(line: 646, column: 12, scope: !2124, inlinedAt: !2133, atomGroup: 3, atomRank: 1)
!2141 = distinct !DIAssignID()
!2142 = !DILocation(line: 647, column: 21, scope: !2124, inlinedAt: !2133, atomGroup: 4, atomRank: 2)
!2143 = !DILocation(line: 647, column: 12, scope: !2124, inlinedAt: !2133, atomGroup: 4, atomRank: 1)
!2144 = distinct !DIAssignID()
!2145 = !DILocation(line: 0, scope: !2007, inlinedAt: !2146)
!2146 = distinct !DILocation(line: 737, column: 17, scope: !2065)
!2147 = !DILocation(line: 636, column: 5, scope: !2007, inlinedAt: !2146)
!2148 = !DILocation(line: 638, column: 5, scope: !2007, inlinedAt: !2146)
!2149 = !DILocation(line: 639, column: 5, scope: !2007, inlinedAt: !2146)
!2150 = !DILocation(line: 640, column: 1, scope: !2007, inlinedAt: !2146)
!2151 = !DILocation(line: 740, column: 13, scope: !2065)
!2152 = !DILocation(line: 0, scope: !2066)
!2153 = !DILocation(line: 744, column: 27, scope: !2067)
!2154 = !DILocation(line: 744, column: 21, scope: !2067)
!2155 = !DILocation(line: 744, column: 45, scope: !2067)
!2156 = !DILocation(line: 744, column: 50, scope: !2067, atomGroup: 18, atomRank: 2)
!2157 = !DILocation(line: 744, column: 19, scope: !2067, atomGroup: 18, atomRank: 1)
!2158 = distinct !DIAssignID()
!2159 = !DILocation(line: 745, column: 19, scope: !2067, atomGroup: 19, atomRank: 1)
!2160 = distinct !DIAssignID()
!2161 = !DILocation(line: 746, column: 27, scope: !2067, atomGroup: 20, atomRank: 2)
!2162 = !DILocation(line: 746, column: 19, scope: !2067, atomGroup: 20, atomRank: 1)
!2163 = distinct !DIAssignID()
!2164 = !DILocation(line: 747, column: 19, scope: !2067, atomGroup: 21, atomRank: 1)
!2165 = distinct !DIAssignID()
!2166 = !DILocation(line: 0, scope: !2007, inlinedAt: !2167)
!2167 = distinct !DILocation(line: 748, column: 13, scope: !2067)
!2168 = !DILocation(line: 636, column: 5, scope: !2007, inlinedAt: !2167)
!2169 = !DILocation(line: 638, column: 5, scope: !2007, inlinedAt: !2167)
!2170 = !DILocation(line: 639, column: 5, scope: !2007, inlinedAt: !2167)
!2171 = !DILocation(line: 640, column: 1, scope: !2007, inlinedAt: !2167)
!2172 = !DILocation(line: 755, column: 9, scope: !2067)
!2173 = !DILocation(line: 723, column: 15, scope: !2102, atomGroup: 194, atomRank: 2)
!2174 = !DILocation(line: 728, column: 15, scope: !2060, atomGroup: 195, atomRank: 1)
!2175 = !DILocation(line: 729, column: 15, scope: !2060, atomGroup: 196, atomRank: 1)
!2176 = !DILocation(line: 730, column: 15, scope: !2060, atomGroup: 197, atomRank: 1)
!2177 = !DILocation(line: 731, column: 15, scope: !2060, atomGroup: 198, atomRank: 1)
!2178 = !DILocation(line: 756, column: 13, scope: !2179)
!2179 = distinct !DILexicalBlock(scope: !2068, file: !2, line: 755, column: 16)
!2180 = !DILocation(line: 757, column: 13, scope: !2179)
!2181 = !DILocation(line: 0, scope: !2068)
!2182 = !DILocation(line: 765, column: 15, scope: !2183, atomGroup: 22, atomRank: 2)
!2183 = distinct !DILexicalBlock(scope: !2060, file: !2, line: 765, column: 13)
!2184 = !DILocation(line: 765, column: 15, scope: !2183, atomGroup: 22, atomRank: 1)
!2185 = !DILocation(line: 766, column: 13, scope: !2186)
!2186 = distinct !DILexicalBlock(scope: !2183, file: !2, line: 765, column: 25)
!2187 = !DILocation(line: 767, column: 13, scope: !2186)
!2188 = !DILocation(line: 768, column: 13, scope: !2186)
!2189 = !DILocation(line: 769, column: 13, scope: !2186)
!2190 = !DILocation(line: 713, column: 5, scope: !2048, atomGroup: 4, atomRank: 1)
!2191 = !DILocation(line: 713, column: 19, scope: !2061, atomGroup: 3, atomRank: 1)
!2192 = distinct !{!2192, !2193, !2194}
!2193 = !DILocation(line: 713, column: 5, scope: !2048)
!2194 = !DILocation(line: 771, column: 5, scope: !2048)
!2195 = !DILocation(line: 772, column: 1, scope: !2048)
!2196 = !DILocation(line: 772, column: 1, scope: !2048, atomGroup: 25, atomRank: 1)
!2197 = !DISubprogram(name: "Flash_ClipSetUv", scope: !223, file: !223, line: 108, type: !2198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2198 = !DISubroutineType(types: !2199)
!2199 = !{null, !561, !563, !613}
!2200 = !DISubprogram(name: "ItemTbl_GetClass", scope: !153, file: !153, line: 78, type: !2201, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2201 = !DISubroutineType(types: !2202)
!2202 = !{!164, !164, !445}
!2203 = distinct !DISubprogram(name: "DcList_DrawLimitNums", scope: !2, file: !2, line: 775, type: !459, scopeLine: 775, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2204, keyInstructions: true)
!2204 = !{!2205, !2206, !2207}
!2205 = !DILocalVariable(name: "list", arg: 1, scope: !2203, file: !2, line: 775, type: !461)
!2206 = !DILocalVariable(name: "uv", scope: !2203, file: !2, line: 776, type: !579)
!2207 = !DILocalVariable(name: "flash", scope: !2203, file: !2, line: 777, type: !537)
!2208 = distinct !DIAssignID()
!2209 = distinct !DIAssignID()
!2210 = distinct !DIAssignID()
!2211 = !DILocation(line: 0, scope: !2203)
!2212 = !DILocation(line: 776, column: 5, scope: !2203)
!2213 = !DILocation(line: 777, column: 38, scope: !2203, atomGroup: 1, atomRank: 3)
!2214 = !DILocation(line: 0, scope: !2124, inlinedAt: !2215)
!2215 = distinct !DILocation(line: 779, column: 5, scope: !2203)
!2216 = !DILocation(line: 644, column: 12, scope: !2124, inlinedAt: !2215, atomGroup: 1, atomRank: 1)
!2217 = distinct !DIAssignID()
!2218 = !DILocation(line: 645, column: 9, scope: !2124, inlinedAt: !2215)
!2219 = !DILocation(line: 645, column: 12, scope: !2124, inlinedAt: !2215, atomGroup: 2, atomRank: 1)
!2220 = distinct !DIAssignID()
!2221 = !DILocation(line: 646, column: 9, scope: !2124, inlinedAt: !2215)
!2222 = !DILocation(line: 646, column: 12, scope: !2124, inlinedAt: !2215, atomGroup: 3, atomRank: 1)
!2223 = distinct !DIAssignID()
!2224 = !DILocation(line: 647, column: 9, scope: !2124, inlinedAt: !2215)
!2225 = !DILocation(line: 647, column: 12, scope: !2124, inlinedAt: !2215, atomGroup: 4, atomRank: 1)
!2226 = distinct !DIAssignID()
!2227 = !DILocation(line: 0, scope: !2007, inlinedAt: !2228)
!2228 = distinct !DILocation(line: 780, column: 5, scope: !2203)
!2229 = !DILocation(line: 636, column: 5, scope: !2007, inlinedAt: !2228)
!2230 = !DILocation(line: 638, column: 5, scope: !2007, inlinedAt: !2228)
!2231 = !DILocation(line: 639, column: 5, scope: !2007, inlinedAt: !2228)
!2232 = !DILocation(line: 640, column: 1, scope: !2007, inlinedAt: !2228)
!2233 = !DILocation(line: 0, scope: !2124, inlinedAt: !2234)
!2234 = distinct !DILocation(line: 781, column: 5, scope: !2203)
!2235 = !DILocation(line: 644, column: 12, scope: !2124, inlinedAt: !2234, atomGroup: 1, atomRank: 1)
!2236 = distinct !DIAssignID()
!2237 = !DILocation(line: 645, column: 12, scope: !2124, inlinedAt: !2234, atomGroup: 2, atomRank: 1)
!2238 = distinct !DIAssignID()
!2239 = !DILocation(line: 646, column: 12, scope: !2124, inlinedAt: !2234, atomGroup: 3, atomRank: 1)
!2240 = distinct !DIAssignID()
!2241 = !DILocation(line: 647, column: 12, scope: !2124, inlinedAt: !2234, atomGroup: 4, atomRank: 1)
!2242 = distinct !DIAssignID()
!2243 = !DILocation(line: 0, scope: !2007, inlinedAt: !2244)
!2244 = distinct !DILocation(line: 782, column: 5, scope: !2203)
!2245 = !DILocation(line: 636, column: 5, scope: !2007, inlinedAt: !2244)
!2246 = !DILocation(line: 638, column: 5, scope: !2007, inlinedAt: !2244)
!2247 = !DILocation(line: 639, column: 5, scope: !2007, inlinedAt: !2244)
!2248 = !DILocation(line: 640, column: 1, scope: !2007, inlinedAt: !2244)
!2249 = !DILocation(line: 783, column: 1, scope: !2203)
!2250 = !DILocation(line: 783, column: 1, scope: !2203, atomGroup: 2, atomRank: 1)
!2251 = distinct !DISubprogram(name: "DcList_GetCursorItem", scope: !2, file: !2, line: 786, type: !2252, scopeLine: 786, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2254, keyInstructions: true)
!2252 = !DISubroutineType(types: !2253)
!2253 = !{!158, !461}
!2254 = !{!2255}
!2255 = !DILocalVariable(name: "list", arg: 1, scope: !2251, file: !2, line: 786, type: !461)
!2256 = !DILocation(line: 0, scope: !2251)
!2257 = !DILocation(line: 787, column: 25, scope: !2251)
!2258 = !DILocation(line: 787, column: 40, scope: !2251)
!2259 = !DILocation(line: 787, column: 12, scope: !2251)
!2260 = !DILocation(line: 787, column: 12, scope: !2251, atomGroup: 1, atomRank: 2)
!2261 = !DILocation(line: 787, column: 5, scope: !2251, atomGroup: 1, atomRank: 1)
!2262 = distinct !DISubprogram(name: "DcList_FlashItemRow", scope: !2, file: !2, line: 791, type: !459, scopeLine: 791, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2263, keyInstructions: true)
!2263 = !{!2264, !2265, !2266, !2267}
!2264 = !DILocalVariable(name: "list", arg: 1, scope: !2262, file: !2, line: 791, type: !461)
!2265 = !DILocalVariable(name: "ref", scope: !2262, file: !2, line: 792, type: !531)
!2266 = !DILocalVariable(name: "name", scope: !2262, file: !2, line: 793, type: !631)
!2267 = !DILocalVariable(name: "flash", scope: !2262, file: !2, line: 794, type: !537)
!2268 = distinct !DIAssignID()
!2269 = !DILocation(line: 0, scope: !2262)
!2270 = distinct !DIAssignID()
!2271 = !DILocation(line: 792, column: 5, scope: !2262)
!2272 = !DILocation(line: 793, column: 5, scope: !2262)
!2273 = !DILocation(line: 796, column: 45, scope: !2262)
!2274 = !DILocation(line: 796, column: 56, scope: !2262)
!2275 = !DILocation(line: 796, column: 5, scope: !2262)
!2276 = !DILocation(line: 797, column: 14, scope: !2262, atomGroup: 1, atomRank: 3)
!2277 = !DILocation(line: 798, column: 5, scope: !2262)
!2278 = !DILocation(line: 799, column: 5, scope: !2262)
!2279 = !DILocation(line: 800, column: 1, scope: !2262)
!2280 = !DILocation(line: 800, column: 1, scope: !2262, atomGroup: 2, atomRank: 1)
!2281 = distinct !DISubprogram(name: "DcList_DrawItemPage", scope: !2, file: !2, line: 803, type: !459, scopeLine: 803, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2282, keyInstructions: true)
!2282 = !{!2283}
!2283 = !DILocalVariable(name: "list", arg: 1, scope: !2281, file: !2, line: 803, type: !461)
!2284 = distinct !DIAssignID()
!2285 = distinct !DIAssignID()
!2286 = distinct !DIAssignID()
!2287 = distinct !DIAssignID()
!2288 = distinct !DIAssignID()
!2289 = !DILocation(line: 0, scope: !1978, inlinedAt: !2290)
!2290 = distinct !DILocation(line: 804, column: 5, scope: !2281)
!2291 = distinct !DIAssignID()
!2292 = !DILocation(line: 0, scope: !2281)
!2293 = !DILocation(line: 804, column: 52, scope: !2281)
!2294 = !DILocation(line: 674, column: 5, scope: !1978, inlinedAt: !2290)
!2295 = !DILocation(line: 675, column: 5, scope: !1978, inlinedAt: !2290)
!2296 = !DILocation(line: 676, column: 38, scope: !1978, inlinedAt: !2290, atomGroup: 1, atomRank: 3)
!2297 = !DILocation(line: 678, column: 5, scope: !1978, inlinedAt: !2290)
!2298 = !DILocation(line: 679, column: 57, scope: !1978, inlinedAt: !2290)
!2299 = !DILocation(line: 679, column: 5, scope: !1978, inlinedAt: !2290)
!2300 = !DILocation(line: 680, column: 11, scope: !1978, inlinedAt: !2290, atomGroup: 2, atomRank: 1)
!2301 = distinct !DIAssignID()
!2302 = !DILocation(line: 681, column: 8, scope: !1978, inlinedAt: !2290)
!2303 = !DILocation(line: 681, column: 11, scope: !1978, inlinedAt: !2290, atomGroup: 3, atomRank: 1)
!2304 = distinct !DIAssignID()
!2305 = !DILocation(line: 682, column: 8, scope: !1978, inlinedAt: !2290)
!2306 = !DILocation(line: 682, column: 11, scope: !1978, inlinedAt: !2290, atomGroup: 4, atomRank: 1)
!2307 = distinct !DIAssignID()
!2308 = !DILocation(line: 683, column: 8, scope: !1978, inlinedAt: !2290)
!2309 = !DILocation(line: 683, column: 11, scope: !1978, inlinedAt: !2290, atomGroup: 5, atomRank: 1)
!2310 = distinct !DIAssignID()
!2311 = !DILocation(line: 0, scope: !2007, inlinedAt: !2312)
!2312 = distinct !DILocation(line: 684, column: 5, scope: !1978, inlinedAt: !2290)
!2313 = !DILocation(line: 636, column: 5, scope: !2007, inlinedAt: !2312)
!2314 = !DILocation(line: 638, column: 5, scope: !2007, inlinedAt: !2312)
!2315 = !DILocation(line: 639, column: 5, scope: !2007, inlinedAt: !2312)
!2316 = !DILocation(line: 640, column: 1, scope: !2007, inlinedAt: !2312)
!2317 = !DILocation(line: 685, column: 5, scope: !1978, inlinedAt: !2290)
!2318 = !DILocation(line: 686, column: 57, scope: !1978, inlinedAt: !2290)
!2319 = !DILocation(line: 686, column: 5, scope: !1978, inlinedAt: !2290)
!2320 = !DILocation(line: 687, column: 1, scope: !1978, inlinedAt: !2290)
!2321 = !DILocation(line: 805, column: 34, scope: !2281)
!2322 = !DILocation(line: 805, column: 5, scope: !2281)
!2323 = !DILocation(line: 0, scope: !2203, inlinedAt: !2324)
!2324 = distinct !DILocation(line: 806, column: 5, scope: !2281)
!2325 = !DILocation(line: 776, column: 5, scope: !2203, inlinedAt: !2324)
!2326 = !DILocation(line: 0, scope: !2124, inlinedAt: !2327)
!2327 = distinct !DILocation(line: 779, column: 5, scope: !2203, inlinedAt: !2324)
!2328 = !DILocation(line: 644, column: 12, scope: !2124, inlinedAt: !2327, atomGroup: 1, atomRank: 1)
!2329 = distinct !DIAssignID()
!2330 = !DILocation(line: 645, column: 9, scope: !2124, inlinedAt: !2327)
!2331 = !DILocation(line: 645, column: 12, scope: !2124, inlinedAt: !2327, atomGroup: 2, atomRank: 1)
!2332 = distinct !DIAssignID()
!2333 = !DILocation(line: 646, column: 9, scope: !2124, inlinedAt: !2327)
!2334 = !DILocation(line: 646, column: 12, scope: !2124, inlinedAt: !2327, atomGroup: 3, atomRank: 1)
!2335 = distinct !DIAssignID()
!2336 = !DILocation(line: 647, column: 9, scope: !2124, inlinedAt: !2327)
!2337 = !DILocation(line: 647, column: 12, scope: !2124, inlinedAt: !2327, atomGroup: 4, atomRank: 1)
!2338 = distinct !DIAssignID()
!2339 = !DILocation(line: 0, scope: !2007, inlinedAt: !2340)
!2340 = distinct !DILocation(line: 780, column: 5, scope: !2203, inlinedAt: !2324)
!2341 = !DILocation(line: 636, column: 5, scope: !2007, inlinedAt: !2340)
!2342 = !DILocation(line: 638, column: 5, scope: !2007, inlinedAt: !2340)
!2343 = !DILocation(line: 639, column: 5, scope: !2007, inlinedAt: !2340)
!2344 = !DILocation(line: 640, column: 1, scope: !2007, inlinedAt: !2340)
!2345 = !DILocation(line: 0, scope: !2124, inlinedAt: !2346)
!2346 = distinct !DILocation(line: 781, column: 5, scope: !2203, inlinedAt: !2324)
!2347 = !DILocation(line: 644, column: 12, scope: !2124, inlinedAt: !2346, atomGroup: 1, atomRank: 1)
!2348 = distinct !DIAssignID()
!2349 = !DILocation(line: 645, column: 12, scope: !2124, inlinedAt: !2346, atomGroup: 2, atomRank: 1)
!2350 = distinct !DIAssignID()
!2351 = !DILocation(line: 646, column: 12, scope: !2124, inlinedAt: !2346, atomGroup: 3, atomRank: 1)
!2352 = distinct !DIAssignID()
!2353 = !DILocation(line: 647, column: 12, scope: !2124, inlinedAt: !2346, atomGroup: 4, atomRank: 1)
!2354 = distinct !DIAssignID()
!2355 = !DILocation(line: 0, scope: !2007, inlinedAt: !2356)
!2356 = distinct !DILocation(line: 782, column: 5, scope: !2203, inlinedAt: !2324)
!2357 = !DILocation(line: 636, column: 5, scope: !2007, inlinedAt: !2356)
!2358 = !DILocation(line: 638, column: 5, scope: !2007, inlinedAt: !2356)
!2359 = !DILocation(line: 639, column: 5, scope: !2007, inlinedAt: !2356)
!2360 = !DILocation(line: 640, column: 1, scope: !2007, inlinedAt: !2356)
!2361 = !DILocation(line: 783, column: 1, scope: !2203, inlinedAt: !2324)
!2362 = !DILocation(line: 807, column: 1, scope: !2281, atomGroup: 1, atomRank: 1)
!2363 = distinct !DISubprogram(name: "DcList_InputItems", scope: !2, file: !2, line: 810, type: !459, scopeLine: 810, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2364, keyInstructions: true)
!2364 = !{!2365}
!2365 = !DILocalVariable(name: "list", arg: 1, scope: !2363, file: !2, line: 810, type: !461)
!2366 = distinct !DIAssignID()
!2367 = !DILocation(line: 0, scope: !2026, inlinedAt: !2368)
!2368 = distinct !DILocation(line: 841, column: 9, scope: !2369)
!2369 = distinct !DILexicalBlock(scope: !2370, file: !2, line: 835, column: 40)
!2370 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 835, column: 16)
!2371 = distinct !DILexicalBlock(scope: !2372, file: !2, line: 827, column: 16)
!2372 = distinct !DILexicalBlock(scope: !2373, file: !2, line: 820, column: 16)
!2373 = distinct !DILexicalBlock(scope: !2363, file: !2, line: 811, column: 9)
!2374 = distinct !DIAssignID()
!2375 = distinct !DIAssignID()
!2376 = !DILocation(line: 0, scope: !2026, inlinedAt: !2377)
!2377 = distinct !DILocation(line: 836, column: 9, scope: !2369)
!2378 = distinct !DIAssignID()
!2379 = distinct !DIAssignID()
!2380 = !DILocation(line: 0, scope: !2026, inlinedAt: !2381)
!2381 = distinct !DILocation(line: 833, column: 9, scope: !2382)
!2382 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 827, column: 40)
!2383 = distinct !DIAssignID()
!2384 = distinct !DIAssignID()
!2385 = !DILocation(line: 0, scope: !2026, inlinedAt: !2386)
!2386 = distinct !DILocation(line: 828, column: 9, scope: !2382)
!2387 = distinct !DIAssignID()
!2388 = distinct !DIAssignID()
!2389 = !DILocation(line: 0, scope: !2026, inlinedAt: !2390)
!2390 = distinct !DILocation(line: 825, column: 9, scope: !2391)
!2391 = distinct !DILexicalBlock(scope: !2372, file: !2, line: 820, column: 45)
!2392 = distinct !DIAssignID()
!2393 = distinct !DIAssignID()
!2394 = !DILocation(line: 0, scope: !2026, inlinedAt: !2395)
!2395 = distinct !DILocation(line: 823, column: 9, scope: !2391)
!2396 = distinct !DIAssignID()
!2397 = distinct !DIAssignID()
!2398 = !DILocation(line: 0, scope: !2262, inlinedAt: !2399)
!2399 = distinct !DILocation(line: 812, column: 9, scope: !2400)
!2400 = distinct !DILexicalBlock(scope: !2373, file: !2, line: 811, column: 38)
!2401 = distinct !DIAssignID()
!2402 = !DILocation(line: 0, scope: !2363)
!2403 = !DILocation(line: 811, column: 17, scope: !2373)
!2404 = !DILocation(line: 811, column: 29, scope: !2373)
!2405 = !DILocation(line: 811, column: 29, scope: !2373, atomGroup: 1, atomRank: 2)
!2406 = !DILocation(line: 811, column: 29, scope: !2373, atomGroup: 1, atomRank: 1)
!2407 = !DILocation(line: 792, column: 5, scope: !2262, inlinedAt: !2399)
!2408 = !DILocation(line: 793, column: 5, scope: !2262, inlinedAt: !2399)
!2409 = !DILocation(line: 796, column: 45, scope: !2262, inlinedAt: !2399)
!2410 = !DILocation(line: 796, column: 56, scope: !2262, inlinedAt: !2399)
!2411 = !DILocation(line: 796, column: 5, scope: !2262, inlinedAt: !2399)
!2412 = !DILocation(line: 797, column: 14, scope: !2262, inlinedAt: !2399, atomGroup: 1, atomRank: 3)
!2413 = !DILocation(line: 798, column: 5, scope: !2262, inlinedAt: !2399)
!2414 = !DILocation(line: 799, column: 5, scope: !2262, inlinedAt: !2399)
!2415 = !DILocation(line: 800, column: 1, scope: !2262, inlinedAt: !2399)
!2416 = !DILocation(line: 0, scope: !2251, inlinedAt: !2417)
!2417 = distinct !DILocation(line: 813, column: 13, scope: !2418)
!2418 = distinct !DILexicalBlock(scope: !2400, file: !2, line: 813, column: 13)
!2419 = !DILocation(line: 787, column: 25, scope: !2251, inlinedAt: !2417)
!2420 = !DILocation(line: 787, column: 40, scope: !2251, inlinedAt: !2417)
!2421 = !DILocation(line: 787, column: 12, scope: !2251, inlinedAt: !2417)
!2422 = !DILocation(line: 787, column: 12, scope: !2251, inlinedAt: !2417, atomGroup: 1, atomRank: 2)
!2423 = !DILocation(line: 813, column: 40, scope: !2418, atomGroup: 2, atomRank: 2)
!2424 = !DILocation(line: 813, column: 40, scope: !2418, atomGroup: 2, atomRank: 1)
!2425 = !DILocation(line: 814, column: 13, scope: !2426)
!2426 = distinct !DILexicalBlock(scope: !2418, file: !2, line: 813, column: 46)
!2427 = !DILocation(line: 815, column: 19, scope: !2426)
!2428 = !DILocation(line: 815, column: 25, scope: !2426, atomGroup: 3, atomRank: 1)
!2429 = !DILocation(line: 817, column: 9, scope: !2426)
!2430 = !DILocation(line: 820, column: 36, scope: !2372)
!2431 = !DILocation(line: 820, column: 36, scope: !2372, atomGroup: 4, atomRank: 2)
!2432 = !DILocation(line: 820, column: 36, scope: !2372, atomGroup: 4, atomRank: 1)
!2433 = !DILocation(line: 821, column: 15, scope: !2391)
!2434 = !DILocation(line: 821, column: 21, scope: !2391, atomGroup: 5, atomRank: 1)
!2435 = !DILocation(line: 822, column: 26, scope: !2391)
!2436 = !DILocation(line: 822, column: 9, scope: !2391)
!2437 = !DILocation(line: 823, column: 48, scope: !2391)
!2438 = !DILocation(line: 691, column: 5, scope: !2026, inlinedAt: !2395)
!2439 = !DILocation(line: 692, column: 5, scope: !2026, inlinedAt: !2395)
!2440 = !DILocation(line: 695, column: 43, scope: !2026, inlinedAt: !2395)
!2441 = !DILocation(line: 695, column: 5, scope: !2026, inlinedAt: !2395)
!2442 = !DILocation(line: 697, column: 5, scope: !2026, inlinedAt: !2395)
!2443 = !DILocation(line: 0, scope: !2044, inlinedAt: !2395)
!2444 = !DILocation(line: 703, column: 1, scope: !2026, inlinedAt: !2395)
!2445 = !DILocation(line: 824, column: 26, scope: !2391, atomGroup: 6, atomRank: 1)
!2446 = !DILocation(line: 691, column: 5, scope: !2026, inlinedAt: !2390)
!2447 = !DILocation(line: 692, column: 5, scope: !2026, inlinedAt: !2390)
!2448 = !DILocation(line: 695, column: 5, scope: !2026, inlinedAt: !2390)
!2449 = !DILocation(line: 697, column: 5, scope: !2026, inlinedAt: !2390)
!2450 = !DILocation(line: 0, scope: !2044, inlinedAt: !2390)
!2451 = !DILocation(line: 703, column: 1, scope: !2026, inlinedAt: !2390)
!2452 = !DILocation(line: 827, column: 5, scope: !2391)
!2453 = !DILocation(line: 827, column: 24, scope: !2371)
!2454 = !DILocation(line: 827, column: 35, scope: !2371)
!2455 = !DILocation(line: 827, column: 35, scope: !2371, atomGroup: 7, atomRank: 2)
!2456 = !DILocation(line: 827, column: 35, scope: !2371, atomGroup: 7, atomRank: 1)
!2457 = !DILocation(line: 828, column: 48, scope: !2382)
!2458 = !DILocation(line: 691, column: 5, scope: !2026, inlinedAt: !2386)
!2459 = !DILocation(line: 692, column: 5, scope: !2026, inlinedAt: !2386)
!2460 = !DILocation(line: 695, column: 43, scope: !2026, inlinedAt: !2386)
!2461 = !DILocation(line: 695, column: 5, scope: !2026, inlinedAt: !2386)
!2462 = !DILocation(line: 696, column: 14, scope: !2026, inlinedAt: !2386, atomGroup: 1, atomRank: 3)
!2463 = !DILocation(line: 697, column: 5, scope: !2026, inlinedAt: !2386)
!2464 = !DILocation(line: 0, scope: !2044, inlinedAt: !2386)
!2465 = !DILocation(line: 703, column: 1, scope: !2026, inlinedAt: !2386)
!2466 = !DILocation(line: 829, column: 9, scope: !2382)
!2467 = !DILocation(line: 830, column: 29, scope: !2468)
!2468 = distinct !DILexicalBlock(scope: !2382, file: !2, line: 829, column: 12)
!2469 = !DILocation(line: 830, column: 29, scope: !2468, atomGroup: 8, atomRank: 2)
!2470 = !DILocation(line: 0, scope: !1951, inlinedAt: !2471)
!2471 = distinct !DILocation(line: 831, column: 13, scope: !2468)
!2472 = !DILocation(line: 654, column: 17, scope: !1957, inlinedAt: !2471, atomGroup: 2, atomRank: 2)
!2473 = !DILocation(line: 654, column: 17, scope: !1957, inlinedAt: !2471, atomGroup: 2, atomRank: 1)
!2474 = !DILocation(line: 0, scope: !1965, inlinedAt: !2475)
!2475 = distinct !DILocation(line: 832, column: 18, scope: !2382)
!2476 = !DILocation(line: 665, column: 11, scope: !1965, inlinedAt: !2475)
!2477 = !DILocation(line: 665, column: 11, scope: !1965, inlinedAt: !2475, atomGroup: 2, atomRank: 2)
!2478 = !DILocation(line: 666, column: 15, scope: !1974, inlinedAt: !2475)
!2479 = !DILocation(line: 666, column: 27, scope: !1974, inlinedAt: !2475, atomGroup: 3, atomRank: 2)
!2480 = !DILocation(line: 666, column: 27, scope: !1974, inlinedAt: !2475, atomGroup: 3, atomRank: 1)
!2481 = !DILocation(line: 832, column: 9, scope: !2468, atomGroup: 9, atomRank: 1)
!2482 = !DILocation(line: 832, column: 9, scope: !2468, atomGroup: 10, atomRank: 1)
!2483 = distinct !{!2483, !2466, !2484}
!2484 = !DILocation(line: 832, column: 78, scope: !2382)
!2485 = !DILocation(line: 0, scope: !2468)
!2486 = !DILocation(line: 691, column: 5, scope: !2026, inlinedAt: !2381)
!2487 = !DILocation(line: 692, column: 5, scope: !2026, inlinedAt: !2381)
!2488 = !DILocation(line: 695, column: 43, scope: !2026, inlinedAt: !2381)
!2489 = !DILocation(line: 695, column: 5, scope: !2026, inlinedAt: !2381)
!2490 = !DILocation(line: 697, column: 5, scope: !2026, inlinedAt: !2381)
!2491 = !DILocation(line: 0, scope: !2044, inlinedAt: !2381)
!2492 = !DILocation(line: 703, column: 1, scope: !2026, inlinedAt: !2381)
!2493 = !DILocation(line: 835, column: 5, scope: !2382)
!2494 = !DILocation(line: 835, column: 35, scope: !2370)
!2495 = !DILocation(line: 835, column: 35, scope: !2370, atomGroup: 11, atomRank: 2)
!2496 = !DILocation(line: 835, column: 35, scope: !2370, atomGroup: 11, atomRank: 1)
!2497 = !DILocation(line: 836, column: 48, scope: !2369)
!2498 = !DILocation(line: 691, column: 5, scope: !2026, inlinedAt: !2377)
!2499 = !DILocation(line: 692, column: 5, scope: !2026, inlinedAt: !2377)
!2500 = !DILocation(line: 695, column: 43, scope: !2026, inlinedAt: !2377)
!2501 = !DILocation(line: 695, column: 5, scope: !2026, inlinedAt: !2377)
!2502 = !DILocation(line: 696, column: 14, scope: !2026, inlinedAt: !2377, atomGroup: 1, atomRank: 3)
!2503 = !DILocation(line: 697, column: 5, scope: !2026, inlinedAt: !2377)
!2504 = !DILocation(line: 0, scope: !2044, inlinedAt: !2377)
!2505 = !DILocation(line: 703, column: 1, scope: !2026, inlinedAt: !2377)
!2506 = !DILocation(line: 837, column: 9, scope: !2369)
!2507 = !DILocation(line: 838, column: 29, scope: !2508)
!2508 = distinct !DILexicalBlock(scope: !2369, file: !2, line: 837, column: 12)
!2509 = !DILocation(line: 838, column: 29, scope: !2508, atomGroup: 12, atomRank: 2)
!2510 = !DILocation(line: 0, scope: !1951, inlinedAt: !2511)
!2511 = distinct !DILocation(line: 839, column: 13, scope: !2508)
!2512 = !DILocation(line: 654, column: 17, scope: !1957, inlinedAt: !2511, atomGroup: 2, atomRank: 2)
!2513 = !DILocation(line: 654, column: 17, scope: !1957, inlinedAt: !2511, atomGroup: 2, atomRank: 1)
!2514 = !DILocation(line: 0, scope: !1965, inlinedAt: !2515)
!2515 = distinct !DILocation(line: 840, column: 18, scope: !2369)
!2516 = !DILocation(line: 665, column: 11, scope: !1965, inlinedAt: !2515)
!2517 = !DILocation(line: 665, column: 11, scope: !1965, inlinedAt: !2515, atomGroup: 2, atomRank: 2)
!2518 = !DILocation(line: 666, column: 15, scope: !1974, inlinedAt: !2515)
!2519 = !DILocation(line: 666, column: 27, scope: !1974, inlinedAt: !2515, atomGroup: 3, atomRank: 2)
!2520 = !DILocation(line: 666, column: 27, scope: !1974, inlinedAt: !2515, atomGroup: 3, atomRank: 1)
!2521 = !DILocation(line: 840, column: 9, scope: !2508, atomGroup: 13, atomRank: 1)
!2522 = !DILocation(line: 840, column: 9, scope: !2508, atomGroup: 14, atomRank: 1)
!2523 = distinct !{!2523, !2506, !2524}
!2524 = !DILocation(line: 840, column: 78, scope: !2369)
!2525 = !DILocation(line: 0, scope: !2508)
!2526 = !DILocation(line: 691, column: 5, scope: !2026, inlinedAt: !2368)
!2527 = !DILocation(line: 692, column: 5, scope: !2026, inlinedAt: !2368)
!2528 = !DILocation(line: 695, column: 43, scope: !2026, inlinedAt: !2368)
!2529 = !DILocation(line: 695, column: 5, scope: !2026, inlinedAt: !2368)
!2530 = !DILocation(line: 697, column: 5, scope: !2026, inlinedAt: !2368)
!2531 = !DILocation(line: 0, scope: !2044, inlinedAt: !2368)
!2532 = !DILocation(line: 703, column: 1, scope: !2026, inlinedAt: !2368)
!2533 = !DILocation(line: 843, column: 5, scope: !2369)
!2534 = !DILocation(line: 0, scope: !2373)
!2535 = !DILocation(line: 844, column: 1, scope: !2363, atomGroup: 15, atomRank: 1)
!2536 = !DISubprogram(name: "ItemHelp_Open", scope: !153, file: !153, line: 433, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2537 = distinct !DISubprogram(name: "DcList_DrawItemHelp", scope: !2, file: !2, line: 847, type: !459, scopeLine: 847, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2538, keyInstructions: true)
!2538 = !{!2539, !2540}
!2539 = !DILocalVariable(name: "list", arg: 1, scope: !2537, file: !2, line: 847, type: !461)
!2540 = !DILocalVariable(name: "item", scope: !2537, file: !2, line: 848, type: !164)
!2541 = !DILocation(line: 0, scope: !2537)
!2542 = !DILocation(line: 0, scope: !2251, inlinedAt: !2543)
!2543 = distinct !DILocation(line: 848, column: 16, scope: !2537)
!2544 = !DILocation(line: 787, column: 25, scope: !2251, inlinedAt: !2543)
!2545 = !DILocation(line: 787, column: 40, scope: !2251, inlinedAt: !2543)
!2546 = !DILocation(line: 787, column: 12, scope: !2251, inlinedAt: !2543)
!2547 = !DILocation(line: 787, column: 12, scope: !2251, inlinedAt: !2543, atomGroup: 1, atomRank: 2)
!2548 = !DILocation(line: 850, column: 14, scope: !2549, atomGroup: 2, atomRank: 1)
!2549 = distinct !DILexicalBlock(scope: !2537, file: !2, line: 850, column: 9)
!2550 = !DILocation(line: 853, column: 5, scope: !2537)
!2551 = !DILocation(line: 854, column: 1, scope: !2537, atomGroup: 4, atomRank: 1)
!2552 = !DISubprogram(name: "ItemHelp_Draw", scope: !153, file: !153, line: 432, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2553 = distinct !DISubprogram(name: "DcList_InputItemHelp", scope: !2, file: !2, line: 857, type: !459, scopeLine: 857, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2554, keyInstructions: true)
!2554 = !{!2555}
!2555 = !DILocalVariable(name: "list", arg: 1, scope: !2553, file: !2, line: 857, type: !461)
!2556 = !DILocation(line: 0, scope: !2553)
!2557 = !DILocation(line: 0, scope: !2251, inlinedAt: !2558)
!2558 = distinct !DILocation(line: 858, column: 9, scope: !2559)
!2559 = distinct !DILexicalBlock(scope: !2553, file: !2, line: 858, column: 9)
!2560 = !DILocation(line: 787, column: 25, scope: !2251, inlinedAt: !2558)
!2561 = !DILocation(line: 787, column: 40, scope: !2251, inlinedAt: !2558)
!2562 = !DILocation(line: 787, column: 12, scope: !2251, inlinedAt: !2558)
!2563 = !DILocation(line: 787, column: 12, scope: !2251, inlinedAt: !2558, atomGroup: 1, atomRank: 2)
!2564 = !DILocation(line: 858, column: 36, scope: !2559, atomGroup: 1, atomRank: 2)
!2565 = !DILocation(line: 858, column: 36, scope: !2559, atomGroup: 1, atomRank: 1)
!2566 = !DILocation(line: 859, column: 21, scope: !2567)
!2567 = distinct !DILexicalBlock(scope: !2568, file: !2, line: 859, column: 13)
!2568 = distinct !DILexicalBlock(scope: !2559, file: !2, line: 858, column: 42)
!2569 = !DILocation(line: 859, column: 33, scope: !2567)
!2570 = !DILocation(line: 859, column: 33, scope: !2567, atomGroup: 2, atomRank: 2)
!2571 = !DILocation(line: 859, column: 33, scope: !2567, atomGroup: 2, atomRank: 1)
!2572 = !DILocation(line: 863, column: 40, scope: !2573)
!2573 = distinct !DILexicalBlock(scope: !2567, file: !2, line: 863, column: 20)
!2574 = !DILocation(line: 863, column: 40, scope: !2573, atomGroup: 4, atomRank: 2)
!2575 = !DILocation(line: 863, column: 40, scope: !2573, atomGroup: 4, atomRank: 1)
!2576 = !DILocation(line: 0, scope: !2567)
!2577 = !DILocation(line: 869, column: 1, scope: !2553, atomGroup: 6, atomRank: 1)
!2578 = !DISubprogram(name: "ItemHelp_Close", scope: !153, file: !153, line: 434, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2579 = distinct !DISubprogram(name: "DcList_DrawPassword", scope: !2, file: !2, line: 872, type: !459, scopeLine: 872, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2580, keyInstructions: true)
!2580 = !{!2581}
!2581 = !DILocalVariable(name: "list", arg: 1, scope: !2579, file: !2, line: 872, type: !461)
!2582 = !DILocation(line: 0, scope: !2579)
!2583 = !DILocation(line: 873, column: 5, scope: !2579)
!2584 = !DILocation(line: 874, column: 1, scope: !2579, atomGroup: 1, atomRank: 1)
!2585 = !DISubprogram(name: "PassWin_Draw", scope: !153, file: !153, line: 440, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2586 = distinct !DISubprogram(name: "DcList_InputPassword", scope: !2, file: !2, line: 877, type: !459, scopeLine: 877, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2587, keyInstructions: true)
!2587 = !{!2588}
!2588 = !DILocalVariable(name: "list", arg: 1, scope: !2586, file: !2, line: 877, type: !461)
!2589 = !DILocation(line: 0, scope: !2586)
!2590 = !DILocation(line: 878, column: 18, scope: !2591)
!2591 = distinct !DILexicalBlock(scope: !2586, file: !2, line: 878, column: 9)
!2592 = !DILocation(line: 878, column: 39, scope: !2591, atomGroup: 1, atomRank: 1)
!2593 = !DILocation(line: 879, column: 9, scope: !2594)
!2594 = distinct !DILexicalBlock(scope: !2591, file: !2, line: 878, column: 73)
!2595 = !DILocation(line: 880, column: 15, scope: !2594)
!2596 = !DILocation(line: 880, column: 21, scope: !2594, atomGroup: 3, atomRank: 1)
!2597 = !DILocation(line: 881, column: 9, scope: !2594)
!2598 = !DILocation(line: 882, column: 5, scope: !2594)
!2599 = !DILocation(line: 883, column: 1, scope: !2586, atomGroup: 4, atomRank: 1)
!2600 = !DISubprogram(name: "PassWin_Close", scope: !153, file: !153, line: 441, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2601 = distinct !DISubprogram(name: "DcList_DeleteRec", scope: !2, file: !2, line: 886, type: !459, scopeLine: 886, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2602, keyInstructions: true)
!2602 = !{!2603, !2604}
!2603 = !DILocalVariable(name: "list", arg: 1, scope: !2601, file: !2, line: 886, type: !461)
!2604 = !DILocalVariable(name: "idx", scope: !2601, file: !2, line: 887, type: !164)
!2605 = !DILocation(line: 0, scope: !2601)
!2606 = !DILocation(line: 887, column: 40, scope: !2601)
!2607 = !DILocation(line: 0, scope: !902, inlinedAt: !2608)
!2608 = distinct !DILocation(line: 887, column: 15, scope: !2601)
!2609 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !2608)
!2610 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !2608)
!2611 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !2608, atomGroup: 1, atomRank: 2)
!2612 = !DILocation(line: 0, scope: !902, inlinedAt: !2613)
!2613 = distinct !DILocation(line: 889, column: 76, scope: !2601)
!2614 = !DILocation(line: 889, column: 60, scope: !2601)
!2615 = !DILocation(line: 889, column: 109, scope: !2601)
!2616 = !DILocation(line: 889, column: 115, scope: !2601, atomGroup: 3, atomRank: 1)
!2617 = !DILocation(line: 889, column: 31, scope: !2601)
!2618 = !DILocation(line: 889, column: 5, scope: !2601)
!2619 = !DILocation(line: 889, column: 52, scope: !2601)
!2620 = !DILocation(line: 889, column: 58, scope: !2601, atomGroup: 2, atomRank: 1)
!2621 = !DILocation(line: 890, column: 35, scope: !2601)
!2622 = !DILocation(line: 890, column: 47, scope: !2601)
!2623 = !DILocation(line: 890, column: 53, scope: !2601)
!2624 = !DILocation(line: 890, column: 53, scope: !2601, atomGroup: 4, atomRank: 2)
!2625 = !DILocation(line: 890, column: 53, scope: !2601, atomGroup: 4, atomRank: 1)
!2626 = !DILocation(line: 891, column: 1, scope: !2601, atomGroup: 5, atomRank: 1)
!2627 = distinct !DISubprogram(name: "DcList_DrawDialog", scope: !2, file: !2, line: 894, type: !459, scopeLine: 894, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2628, keyInstructions: true)
!2628 = !{!2629}
!2629 = !DILocalVariable(name: "list", arg: 1, scope: !2627, file: !2, line: 894, type: !461)
!2630 = !DILocation(line: 0, scope: !2627)
!2631 = !DILocation(line: 895, column: 5, scope: !2627)
!2632 = !DILocation(line: 896, column: 1, scope: !2627, atomGroup: 1, atomRank: 1)
!2633 = !DISubprogram(name: "Dialog_Draw", scope: !153, file: !153, line: 45, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2634 = distinct !DISubprogram(name: "DcList_InputDialog", scope: !2, file: !2, line: 899, type: !459, scopeLine: 899, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2635, keyInstructions: true)
!2635 = !{!2636, !2637}
!2636 = !DILocalVariable(name: "list", arg: 1, scope: !2634, file: !2, line: 899, type: !461)
!2637 = !DILocalVariable(name: "result", scope: !2634, file: !2, line: 900, type: !164)
!2638 = !DILocation(line: 0, scope: !2634)
!2639 = !DILocation(line: 902, column: 9, scope: !2640)
!2640 = distinct !DILexicalBlock(scope: !2634, file: !2, line: 902, column: 9)
!2641 = !DILocation(line: 902, column: 9, scope: !2640, atomGroup: 1, atomRank: 2)
!2642 = !DILocation(line: 902, column: 9, scope: !2640, atomGroup: 1, atomRank: 1)
!2643 = !DILocation(line: 903, column: 29, scope: !2644)
!2644 = distinct !DILexicalBlock(scope: !2640, file: !2, line: 902, column: 28)
!2645 = !DILocation(line: 903, column: 29, scope: !2644, atomGroup: 2, atomRank: 2)
!2646 = !DILocation(line: 903, column: 15, scope: !2644)
!2647 = !DILocation(line: 903, column: 21, scope: !2644, atomGroup: 2, atomRank: 1)
!2648 = !DILocation(line: 904, column: 25, scope: !2649, atomGroup: 3, atomRank: 2)
!2649 = distinct !DILexicalBlock(scope: !2644, file: !2, line: 904, column: 13)
!2650 = !DILocation(line: 904, column: 25, scope: !2649, atomGroup: 3, atomRank: 1)
!2651 = !DILocation(line: 905, column: 36, scope: !2652)
!2652 = distinct !DILexicalBlock(scope: !2649, file: !2, line: 904, column: 31)
!2653 = !DILocation(line: 905, column: 13, scope: !2652)
!2654 = !DILocalVariable(name: "list", arg: 1, scope: !2655, file: !2, line: 629, type: !461)
!2655 = distinct !DISubprogram(name: "DcList_Say", scope: !2, file: !2, line: 629, type: !2049, scopeLine: 629, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2656, keyInstructions: true)
!2656 = !{!2654, !2657}
!2657 = !DILocalVariable(name: "line", arg: 2, scope: !2655, file: !2, line: 629, type: !164)
!2658 = !DILocation(line: 0, scope: !2655, inlinedAt: !2659)
!2659 = distinct !DILocation(line: 906, column: 13, scope: !2652)
!2660 = !DILocation(line: 630, column: 34, scope: !2655, inlinedAt: !2659)
!2661 = !DILocation(line: 630, column: 28, scope: !2655, inlinedAt: !2659)
!2662 = !DILocation(line: 630, column: 5, scope: !2655, inlinedAt: !2659)
!2663 = !DILocation(line: 631, column: 11, scope: !2655, inlinedAt: !2659)
!2664 = !DILocation(line: 631, column: 21, scope: !2655, inlinedAt: !2659, atomGroup: 1, atomRank: 1)
!2665 = !DILocation(line: 907, column: 13, scope: !2652)
!2666 = !DILocation(line: 908, column: 9, scope: !2652)
!2667 = !DILocation(line: 910, column: 14, scope: !2634, atomGroup: 4, atomRank: 2)
!2668 = !DILocation(line: 911, column: 16, scope: !2669, atomGroup: 5, atomRank: 1)
!2669 = distinct !DILexicalBlock(scope: !2634, file: !2, line: 911, column: 9)
!2670 = !DILocation(line: 0, scope: !2601, inlinedAt: !2671)
!2671 = distinct !DILocation(line: 912, column: 9, scope: !2672)
!2672 = distinct !DILexicalBlock(scope: !2669, file: !2, line: 911, column: 22)
!2673 = !DILocation(line: 887, column: 40, scope: !2601, inlinedAt: !2671)
!2674 = !DILocation(line: 0, scope: !902, inlinedAt: !2675)
!2675 = distinct !DILocation(line: 887, column: 15, scope: !2601, inlinedAt: !2671)
!2676 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !2675)
!2677 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !2675)
!2678 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !2675, atomGroup: 1, atomRank: 2)
!2679 = !DILocation(line: 0, scope: !902, inlinedAt: !2680)
!2680 = distinct !DILocation(line: 889, column: 76, scope: !2601, inlinedAt: !2671)
!2681 = !DILocation(line: 889, column: 60, scope: !2601, inlinedAt: !2671)
!2682 = !DILocation(line: 889, column: 109, scope: !2601, inlinedAt: !2671)
!2683 = !DILocation(line: 889, column: 115, scope: !2601, inlinedAt: !2671, atomGroup: 3, atomRank: 1)
!2684 = !DILocation(line: 889, column: 31, scope: !2601, inlinedAt: !2671)
!2685 = !DILocation(line: 889, column: 5, scope: !2601, inlinedAt: !2671)
!2686 = !DILocation(line: 889, column: 52, scope: !2601, inlinedAt: !2671)
!2687 = !DILocation(line: 889, column: 58, scope: !2601, inlinedAt: !2671, atomGroup: 2, atomRank: 1)
!2688 = !DILocation(line: 890, column: 35, scope: !2601, inlinedAt: !2671)
!2689 = !DILocation(line: 890, column: 47, scope: !2601, inlinedAt: !2671)
!2690 = !DILocation(line: 890, column: 53, scope: !2601, inlinedAt: !2671)
!2691 = !DILocation(line: 890, column: 53, scope: !2601, inlinedAt: !2671, atomGroup: 4, atomRank: 2)
!2692 = !DILocation(line: 890, column: 53, scope: !2601, inlinedAt: !2671, atomGroup: 4, atomRank: 1)
!2693 = !DILocation(line: 916, column: 5, scope: !2672)
!2694 = !DILocation(line: 0, scope: !2669)
!2695 = !DILocation(line: 921, column: 1, scope: !2634, atomGroup: 9, atomRank: 1)
!2696 = !DISubprogram(name: "Dialog_IsClosed", scope: !153, file: !153, line: 44, type: !2697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2697 = !DISubroutineType(types: !2698)
!2698 = !{!164}
!2699 = !DISubprogram(name: "Dialog_Input", scope: !153, file: !153, line: 43, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2700 = distinct !DISubprogram(name: "DcList_InputDeleted", scope: !2, file: !2, line: 924, type: !459, scopeLine: 924, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2701, keyInstructions: true)
!2701 = !{!2702}
!2702 = !DILocalVariable(name: "list", arg: 1, scope: !2700, file: !2, line: 924, type: !461)
!2703 = !DILocation(line: 0, scope: !2700)
!2704 = !DILocation(line: 925, column: 18, scope: !2705)
!2705 = distinct !DILexicalBlock(scope: !2700, file: !2, line: 925, column: 9)
!2706 = !DILocation(line: 925, column: 30, scope: !2705)
!2707 = !DILocation(line: 925, column: 30, scope: !2705, atomGroup: 1, atomRank: 2)
!2708 = !DILocation(line: 925, column: 39, scope: !2705, atomGroup: 1, atomRank: 1)
!2709 = !DILocation(line: 926, column: 15, scope: !2710)
!2710 = distinct !DILexicalBlock(scope: !2705, file: !2, line: 925, column: 65)
!2711 = !DILocation(line: 926, column: 21, scope: !2710, atomGroup: 199, atomRank: 1)
!2712 = !DILocation(line: 927, column: 33, scope: !2713, atomGroup: 4, atomRank: 1)
!2713 = distinct !DILexicalBlock(scope: !2710, file: !2, line: 927, column: 13)
!2714 = !DILocation(line: 925, column: 42, scope: !2705)
!2715 = !DILocation(line: 925, column: 59, scope: !2705, atomGroup: 2, atomRank: 2)
!2716 = !DILocation(line: 925, column: 39, scope: !2705, atomGroup: 2, atomRank: 1)
!2717 = !DILocation(line: 927, column: 21, scope: !2713)
!2718 = !DILocation(line: 927, column: 33, scope: !2713)
!2719 = !DILocation(line: 927, column: 33, scope: !2713, atomGroup: 4, atomRank: 2)
!2720 = !DILocation(line: 926, column: 21, scope: !2710, atomGroup: 3, atomRank: 1)
!2721 = !DILocation(line: 928, column: 13, scope: !2722)
!2722 = distinct !DILexicalBlock(scope: !2713, file: !2, line: 927, column: 42)
!2723 = !DILocation(line: 929, column: 9, scope: !2722)
!2724 = !DILocation(line: 0, scope: !2655, inlinedAt: !2725)
!2725 = distinct !DILocation(line: 930, column: 9, scope: !2710)
!2726 = !DILocation(line: 630, column: 34, scope: !2655, inlinedAt: !2725)
!2727 = !DILocation(line: 630, column: 28, scope: !2655, inlinedAt: !2725)
!2728 = !DILocation(line: 630, column: 5, scope: !2655, inlinedAt: !2725)
!2729 = !DILocation(line: 631, column: 11, scope: !2655, inlinedAt: !2725)
!2730 = !DILocation(line: 631, column: 21, scope: !2655, inlinedAt: !2725, atomGroup: 1, atomRank: 1)
!2731 = !DILocation(line: 931, column: 5, scope: !2710)
!2732 = !DILocation(line: 932, column: 1, scope: !2700, atomGroup: 5, atomRank: 1)
!2733 = distinct !DISubprogram(name: "DcList_UpdateFace", scope: !2, file: !2, line: 941, type: !459, scopeLine: 941, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2734, keyInstructions: true)
!2734 = !{!2735, !2736, !2737}
!2735 = !DILocalVariable(name: "list", arg: 1, scope: !2733, file: !2, line: 941, type: !461)
!2736 = !DILocalVariable(name: "res", scope: !2733, file: !2, line: 942, type: !221)
!2737 = !DILocalVariable(name: "flags", scope: !2733, file: !2, line: 943, type: !164)
!2738 = distinct !DIAssignID()
!2739 = !DILocation(line: 0, scope: !2733)
!2740 = !DILocation(line: 942, column: 5, scope: !2733)
!2741 = !DILocation(line: 945, column: 15, scope: !2742)
!2742 = distinct !DILexicalBlock(scope: !2733, file: !2, line: 945, column: 9)
!2743 = !DILocation(line: 945, column: 21, scope: !2742)
!2744 = !DILocation(line: 945, column: 21, scope: !2742, atomGroup: 1, atomRank: 2)
!2745 = !DILocation(line: 945, column: 21, scope: !2742, atomGroup: 1, atomRank: 1)
!2746 = !DILocation(line: 946, column: 22, scope: !2747)
!2747 = distinct !DILexicalBlock(scope: !2742, file: !2, line: 945, column: 26)
!2748 = !DILocation(line: 946, column: 50, scope: !2747)
!2749 = !DILocation(line: 0, scope: !910, inlinedAt: !2750)
!2750 = distinct !DILocation(line: 946, column: 28, scope: !2747)
!2751 = !DILocation(line: 264, column: 15, scope: !910, inlinedAt: !2750)
!2752 = !DILocation(line: 0, scope: !902, inlinedAt: !2753)
!2753 = distinct !DILocation(line: 264, column: 19, scope: !910, inlinedAt: !2750)
!2754 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !2753)
!2755 = !{!2756}
!2756 = distinct !{!2756, !2757, !"DcChars_GetRec: argument 0"}
!2757 = distinct !{!2757, !"DcChars_GetRec"}
!2758 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !2753)
!2759 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !2753, atomGroup: 1, atomRank: 2)
!2760 = !DILocation(line: 264, column: 12, scope: !910, inlinedAt: !2750)
!2761 = !DILocation(line: 946, column: 28, scope: !2747, atomGroup: 2, atomRank: 1)
!2762 = !DILocalVariable(name: "list", arg: 1, scope: !2763, file: !2, line: 935, type: !461)
!2763 = distinct !DISubprogram(name: "DcList_RequestFace", scope: !2, file: !2, line: 935, type: !2764, scopeLine: 935, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2766, keyInstructions: true)
!2764 = !DISubroutineType(types: !2765)
!2765 = !{null, !461, !434}
!2766 = !{!2762, !2767}
!2767 = !DILocalVariable(name: "status", arg: 2, scope: !2763, file: !2, line: 935, type: !434)
!2768 = !DILocation(line: 0, scope: !2763, inlinedAt: !2769)
!2769 = distinct !DILocation(line: 947, column: 9, scope: !2747)
!2770 = !DILocation(line: 936, column: 5, scope: !2763, inlinedAt: !2769)
!2771 = !DILocation(line: 937, column: 30, scope: !2763, inlinedAt: !2769)
!2772 = !DILocation(line: 937, column: 36, scope: !2763, inlinedAt: !2769)
!2773 = !DILocation(line: 937, column: 51, scope: !2763, inlinedAt: !2769)
!2774 = !DILocation(line: 937, column: 45, scope: !2763, inlinedAt: !2769)
!2775 = !DILocation(line: 937, column: 5, scope: !2763, inlinedAt: !2769)
!2776 = !DILocation(line: 948, column: 23, scope: !2747, atomGroup: 3, atomRank: 2)
!2777 = !DILocation(line: 949, column: 15, scope: !2747)
!2778 = !DILocation(line: 949, column: 25, scope: !2747, atomGroup: 4, atomRank: 1)
!2779 = !DILocation(line: 950, column: 35, scope: !2747, atomGroup: 5, atomRank: 2)
!2780 = !DILocation(line: 950, column: 21, scope: !2747, atomGroup: 5, atomRank: 1)
!2781 = !DILocation(line: 951, column: 25, scope: !2782)
!2782 = distinct !DILexicalBlock(scope: !2747, file: !2, line: 951, column: 13)
!2783 = !DILocation(line: 951, column: 25, scope: !2782, atomGroup: 6, atomRank: 2)
!2784 = !DILocation(line: 951, column: 25, scope: !2782, atomGroup: 6, atomRank: 1)
!2785 = !DILocation(line: 952, column: 25, scope: !2786, atomGroup: 7, atomRank: 2)
!2786 = distinct !DILexicalBlock(scope: !2782, file: !2, line: 951, column: 33)
!2787 = !DILocation(line: 952, column: 25, scope: !2786, atomGroup: 7, atomRank: 1)
!2788 = !DILocation(line: 953, column: 9, scope: !2786)
!2789 = !DILocation(line: 954, column: 28, scope: !2790)
!2790 = distinct !DILexicalBlock(scope: !2742, file: !2, line: 954, column: 16)
!2791 = !DILocation(line: 954, column: 28, scope: !2790, atomGroup: 8, atomRank: 2)
!2792 = !DILocation(line: 954, column: 28, scope: !2790, atomGroup: 8, atomRank: 1)
!2793 = !DILocation(line: 955, column: 13, scope: !2794)
!2794 = distinct !DILexicalBlock(scope: !2795, file: !2, line: 955, column: 13)
!2795 = distinct !DILexicalBlock(scope: !2790, file: !2, line: 954, column: 33)
!2796 = !DILocation(line: 955, column: 13, scope: !2794, atomGroup: 9, atomRank: 2)
!2797 = !DILocation(line: 955, column: 13, scope: !2794, atomGroup: 9, atomRank: 1)
!2798 = !DILocation(line: 964, column: 15, scope: !2799)
!2799 = distinct !DILexicalBlock(scope: !2733, file: !2, line: 964, column: 9)
!2800 = distinct !DIAssignID()
!2801 = !DILocation(line: 957, column: 33, scope: !2802)
!2802 = distinct !DILexicalBlock(scope: !2794, file: !2, line: 955, column: 36)
!2803 = !DILocation(line: 957, column: 27, scope: !2802)
!2804 = !DILocation(line: 957, column: 49, scope: !2802)
!2805 = !DILocation(line: 957, column: 43, scope: !2802)
!2806 = !DILocation(line: 957, column: 13, scope: !2802)
!2807 = !DILocation(line: 958, column: 25, scope: !2802, atomGroup: 11, atomRank: 2)
!2808 = !DILocation(line: 958, column: 17, scope: !2802, atomGroup: 11, atomRank: 1)
!2809 = distinct !DIAssignID()
!2810 = !DILocation(line: 959, column: 39, scope: !2802)
!2811 = !DILocation(line: 959, column: 13, scope: !2802)
!2812 = !DILocation(line: 960, column: 34, scope: !2802)
!2813 = !DILocation(line: 960, column: 39, scope: !2802)
!2814 = !DILocation(line: 960, column: 39, scope: !2802, atomGroup: 12, atomRank: 2)
!2815 = !DILocation(line: 960, column: 13, scope: !2802)
!2816 = !DILocation(line: 960, column: 32, scope: !2802, atomGroup: 12, atomRank: 1)
!2817 = !DILocation(line: 961, column: 34, scope: !2802)
!2818 = !DILocation(line: 961, column: 45, scope: !2802, atomGroup: 13, atomRank: 2)
!2819 = !DILocation(line: 961, column: 25, scope: !2802, atomGroup: 13, atomRank: 1)
!2820 = !DILocation(line: 962, column: 9, scope: !2802)
!2821 = !DILocation(line: 964, column: 21, scope: !2799)
!2822 = !DILocation(line: 964, column: 21, scope: !2799, atomGroup: 14, atomRank: 2)
!2823 = !DILocation(line: 964, column: 21, scope: !2799, atomGroup: 14, atomRank: 1)
!2824 = !DILocation(line: 965, column: 19, scope: !2825)
!2825 = distinct !DILexicalBlock(scope: !2826, file: !2, line: 965, column: 13)
!2826 = distinct !DILexicalBlock(scope: !2799, file: !2, line: 964, column: 29)
!2827 = !DILocation(line: 965, column: 29, scope: !2825, atomGroup: 15, atomRank: 2)
!2828 = !DILocation(line: 965, column: 29, scope: !2825, atomGroup: 15, atomRank: 1)
!2829 = !DILocation(line: 966, column: 29, scope: !2830, atomGroup: 16, atomRank: 2)
!2830 = distinct !DILexicalBlock(scope: !2825, file: !2, line: 965, column: 46)
!2831 = !DILocation(line: 966, column: 29, scope: !2830, atomGroup: 16, atomRank: 1)
!2832 = !DILocation(line: 967, column: 9, scope: !2830)
!2833 = !DILocation(line: 969, column: 1, scope: !2733)
!2834 = !DILocation(line: 969, column: 1, scope: !2733, atomGroup: 17, atomRank: 1)
!2835 = !DISubprogram(name: "File_UpdateRequests", scope: !223, file: !223, line: 168, type: !2697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2836 = !DISubprogram(name: "Sprite_Unpack", scope: !223, file: !223, line: 92, type: !2837, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2837 = !DISubroutineType(types: !2838)
!2838 = !{!656, !656, !656, !457}
!2839 = !DISubprogram(name: "Res_RelocateOffsets", scope: !223, file: !223, line: 94, type: !2840, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2840 = !DISubroutineType(types: !2841)
!2841 = !{null, !656, !656, !656}
!2842 = distinct !DISubprogram(name: "DcList_Update", scope: !2, file: !2, line: 972, type: !459, scopeLine: 972, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2843, keyInstructions: true)
!2843 = !{!2844, !2845}
!2844 = !DILocalVariable(name: "list", arg: 1, scope: !2842, file: !2, line: 972, type: !461)
!2845 = !DILocalVariable(name: "i", scope: !2842, file: !2, line: 973, type: !164)
!2846 = !DILocation(line: 0, scope: !2842)
!2847 = !DILocation(line: 976, column: 9, scope: !2848)
!2848 = distinct !DILexicalBlock(scope: !2849, file: !2, line: 975, column: 29)
!2849 = distinct !DILexicalBlock(scope: !2842, file: !2, line: 975, column: 5)
!2850 = !DILocation(line: 976, column: 24, scope: !2848)
!2851 = !DILocation(line: 978, column: 1, scope: !2842, atomGroup: 6, atomRank: 1)
!2852 = !DISubprogram(name: "Flash_Advance", scope: !223, file: !223, line: 101, type: !2853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2853 = !DISubroutineType(types: !2854)
!2854 = !{null, !561}
!2855 = distinct !DISubprogram(name: "DcList_Init", scope: !2, file: !2, line: 996, type: !459, scopeLine: 996, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2856, keyInstructions: true)
!2856 = !{!2857, !2858, !2859, !2860, !2861, !2863, !2864, !2867, !2869, !2870, !2872, !2873, !2874, !2876, !2877, !2878, !2880}
!2857 = !DILocalVariable(name: "list", arg: 1, scope: !2855, file: !2, line: 996, type: !461)
!2858 = !DILocalVariable(name: "res", scope: !2855, file: !2, line: 997, type: !221)
!2859 = !DILocalVariable(name: "i", scope: !2855, file: !2, line: 998, type: !164)
!2860 = !DILocalVariable(name: "j", scope: !2855, file: !2, line: 999, type: !164)
!2861 = !DILocalVariable(name: "__r2l4", scope: !2862, file: !2, line: 1007, type: !209)
!2862 = distinct !DILexicalBlock(scope: !2855, file: !2, line: 1007, column: 6)
!2863 = !DILocalVariable(name: "__r2l5", scope: !2862, file: !2, line: 1007, type: !165)
!2864 = !DILocalVariable(name: "__r2l6", scope: !2865, file: !2, line: 1052, type: !2866)
!2865 = distinct !DILexicalBlock(scope: !2855, file: !2, line: 1052, column: 6)
!2866 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !169, size: 64)
!2867 = !DILocalVariable(name: "__r2l7", scope: !2865, file: !2, line: 1052, type: !2868)
!2868 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!2869 = !DILocalVariable(name: "__r2l8", scope: !2865, file: !2, line: 1052, type: !561)
!2870 = !DILocalVariable(name: "__r2l9", scope: !2871, file: !2, line: 1074, type: !2866)
!2871 = distinct !DILexicalBlock(scope: !2855, file: !2, line: 1074, column: 6)
!2872 = !DILocalVariable(name: "__r2l10", scope: !2871, file: !2, line: 1074, type: !2868)
!2873 = !DILocalVariable(name: "__r2l11", scope: !2871, file: !2, line: 1074, type: !561)
!2874 = !DILocalVariable(name: "__r2l12", scope: !2875, file: !2, line: 1100, type: !164)
!2875 = distinct !DILexicalBlock(scope: !2855, file: !2, line: 1100, column: 6)
!2876 = !DILocalVariable(name: "__r2l13", scope: !2875, file: !2, line: 1100, type: !209)
!2877 = !DILocalVariable(name: "__r2l14", scope: !2875, file: !2, line: 1100, type: !2868)
!2878 = !DILocalVariable(name: "__r2l15", scope: !2879, file: !2, line: 1104, type: !209)
!2879 = distinct !DILexicalBlock(scope: !2855, file: !2, line: 1104, column: 6)
!2880 = !DILocalVariable(name: "__r2l16", scope: !2879, file: !2, line: 1104, type: !2868)
!2881 = distinct !DIAssignID()
!2882 = !DILocation(line: 0, scope: !2855)
!2883 = !DILocation(line: 997, column: 5, scope: !2855)
!2884 = distinct !DIAssignID()
!2885 = !DILocation(line: 1001, column: 42, scope: !2855)
!2886 = !DILocation(line: 1001, column: 100, scope: !2855)
!2887 = !DILocation(line: 1001, column: 57, scope: !2855)
!2888 = !DILocation(line: 1001, column: 115, scope: !2855)
!2889 = !DILocation(line: 1001, column: 53, scope: !2855, atomGroup: 2, atomRank: 2)
!2890 = !DILocation(line: 1001, column: 16, scope: !2855, atomGroup: 2, atomRank: 1)
!2891 = !DILocation(line: 1002, column: 31, scope: !2855)
!2892 = !DILocation(line: 1002, column: 17, scope: !2855, atomGroup: 3, atomRank: 3)
!2893 = !DILocation(line: 1002, column: 17, scope: !2855, atomGroup: 3, atomRank: 2)
!2894 = !DILocation(line: 1002, column: 11, scope: !2855)
!2895 = !DILocation(line: 1002, column: 15, scope: !2855, atomGroup: 3, atomRank: 1)
!2896 = !DILocation(line: 1003, column: 22, scope: !2855, atomGroup: 4, atomRank: 3)
!2897 = !DILocation(line: 1003, column: 22, scope: !2855, atomGroup: 4, atomRank: 2)
!2898 = !DILocation(line: 1003, column: 11, scope: !2855)
!2899 = !DILocation(line: 1003, column: 20, scope: !2855, atomGroup: 4, atomRank: 1)
!2900 = !DILocation(line: 1004, column: 21, scope: !2855, atomGroup: 5, atomRank: 3)
!2901 = !DILocation(line: 1004, column: 21, scope: !2855, atomGroup: 5, atomRank: 2)
!2902 = !DILocation(line: 1004, column: 11, scope: !2855)
!2903 = !DILocation(line: 1004, column: 19, scope: !2855, atomGroup: 5, atomRank: 1)
!2904 = !DILocalVariable(name: "list", arg: 1, scope: !2905, file: !2, line: 985, type: !461)
!2905 = distinct !DISubprogram(name: "DcList_Section", scope: !2, file: !2, line: 985, type: !2906, scopeLine: 985, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !2908, keyInstructions: true)
!2906 = !DISubroutineType(types: !2907)
!2907 = !{!2868, !461, !164, !651}
!2908 = !{!2904, !2909, !2910}
!2909 = !DILocalVariable(name: "n", arg: 2, scope: !2905, file: !2, line: 985, type: !164)
!2910 = !DILocalVariable(name: "host", arg: 3, scope: !2905, file: !2, line: 985, type: !651)
!2911 = !DILocation(line: 0, scope: !2905, inlinedAt: !2912)
!2912 = distinct !DILocation(line: 1005, column: 38, scope: !2855)
!2913 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !2912)
!2914 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !2912)
!2915 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !2912)
!2916 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !2912, atomGroup: 1, atomRank: 3)
!2917 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !2912, atomGroup: 1, atomRank: 2)
!2918 = !DILocation(line: 1005, column: 9, scope: !2855, atomGroup: 6, atomRank: 1)
!2919 = distinct !DIAssignID()
!2920 = !DILocation(line: 1005, column: 124, scope: !2855)
!2921 = !DILocation(line: 1006, column: 21, scope: !2855, atomGroup: 7, atomRank: 2)
!2922 = !DILocation(line: 1006, column: 11, scope: !2855)
!2923 = !DILocation(line: 1006, column: 16, scope: !2855)
!2924 = !DILocation(line: 1006, column: 19, scope: !2855, atomGroup: 7, atomRank: 1)
!2925 = !DILocation(line: 1007, column: 36, scope: !2862, atomGroup: 8, atomRank: 2)
!2926 = !DILocation(line: 0, scope: !2862)
!2927 = !DILocation(line: 1007, column: 94, scope: !2862)
!2928 = !DILocation(line: 0, scope: !902, inlinedAt: !2929)
!2929 = distinct !DILocation(line: 1007, column: 69, scope: !2862)
!2930 = !DILocation(line: 259, column: 15, scope: !902, inlinedAt: !2929)
!2931 = !DILocation(line: 259, column: 24, scope: !902, inlinedAt: !2929)
!2932 = !DILocation(line: 259, column: 19, scope: !902, inlinedAt: !2929, atomGroup: 1, atomRank: 2)
!2933 = !DILocation(line: 1007, column: 101, scope: !2862, atomGroup: 9, atomRank: 2)
!2934 = !DILocation(line: 1007, column: 133, scope: !2862)
!2935 = !DILocation(line: 1007, column: 111, scope: !2862)
!2936 = !DILocation(line: 1008, column: 25, scope: !2855)
!2937 = !DILocation(line: 1008, column: 19, scope: !2855)
!2938 = !DILocation(line: 1008, column: 41, scope: !2855)
!2939 = !DILocation(line: 1008, column: 35, scope: !2855)
!2940 = !DILocation(line: 1008, column: 5, scope: !2855)
!2941 = !DILocation(line: 0, scope: !2905, inlinedAt: !2942)
!2942 = distinct !DILocation(line: 1009, column: 38, scope: !2855)
!2943 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !2942)
!2944 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !2942)
!2945 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !2942)
!2946 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !2942, atomGroup: 1, atomRank: 3)
!2947 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !2942, atomGroup: 1, atomRank: 2)
!2948 = !DILocation(line: 1009, column: 9, scope: !2855, atomGroup: 10, atomRank: 1)
!2949 = distinct !DIAssignID()
!2950 = !DILocation(line: 1009, column: 122, scope: !2855)
!2951 = !DILocation(line: 1010, column: 28, scope: !2855)
!2952 = !DILocation(line: 1010, column: 34, scope: !2855)
!2953 = !DILocation(line: 1010, column: 16, scope: !2855)
!2954 = !DILocation(line: 1010, column: 24, scope: !2855, atomGroup: 11, atomRank: 1)
!2955 = !DILocation(line: 1011, column: 38, scope: !2855, atomGroup: 12, atomRank: 2)
!2956 = !DILocation(line: 1011, column: 5, scope: !2855)
!2957 = !DILocation(line: 1011, column: 24, scope: !2855, atomGroup: 12, atomRank: 1)
!2958 = !DILocation(line: 1012, column: 34, scope: !2855)
!2959 = !DILocation(line: 1012, column: 38, scope: !2855, atomGroup: 13, atomRank: 2)
!2960 = !DILocation(line: 1012, column: 5, scope: !2855)
!2961 = !DILocation(line: 1012, column: 24, scope: !2855, atomGroup: 13, atomRank: 1)
!2962 = !DILocation(line: 1013, column: 34, scope: !2855)
!2963 = !DILocation(line: 1013, column: 38, scope: !2855, atomGroup: 14, atomRank: 2)
!2964 = !DILocation(line: 1013, column: 5, scope: !2855)
!2965 = !DILocation(line: 1013, column: 24, scope: !2855, atomGroup: 14, atomRank: 1)
!2966 = !DILocation(line: 1014, column: 34, scope: !2855)
!2967 = !DILocation(line: 1014, column: 38, scope: !2855, atomGroup: 15, atomRank: 2)
!2968 = !DILocation(line: 1014, column: 5, scope: !2855)
!2969 = !DILocation(line: 1014, column: 24, scope: !2855, atomGroup: 15, atomRank: 1)
!2970 = !DILocation(line: 1015, column: 34, scope: !2855)
!2971 = !DILocation(line: 1015, column: 38, scope: !2855, atomGroup: 16, atomRank: 2)
!2972 = !DILocation(line: 1015, column: 5, scope: !2855)
!2973 = !DILocation(line: 1015, column: 24, scope: !2855, atomGroup: 16, atomRank: 1)
!2974 = !DILocation(line: 1016, column: 34, scope: !2855)
!2975 = !DILocation(line: 1016, column: 38, scope: !2855, atomGroup: 17, atomRank: 2)
!2976 = !DILocation(line: 1016, column: 5, scope: !2855)
!2977 = !DILocation(line: 1016, column: 24, scope: !2855, atomGroup: 17, atomRank: 1)
!2978 = !DILocation(line: 0, scope: !2905, inlinedAt: !2979)
!2979 = distinct !DILocation(line: 1017, column: 38, scope: !2855)
!2980 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !2979)
!2981 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !2979)
!2982 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !2979)
!2983 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !2979, atomGroup: 1, atomRank: 3)
!2984 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !2979, atomGroup: 1, atomRank: 2)
!2985 = !DILocation(line: 1017, column: 9, scope: !2855, atomGroup: 18, atomRank: 1)
!2986 = distinct !DIAssignID()
!2987 = !DILocation(line: 1017, column: 126, scope: !2855)
!2988 = !DILocation(line: 1018, column: 29, scope: !2855)
!2989 = !DILocation(line: 1018, column: 35, scope: !2855)
!2990 = !DILocation(line: 1018, column: 5, scope: !2855)
!2991 = !DILocation(line: 1018, column: 25, scope: !2855, atomGroup: 19, atomRank: 1)
!2992 = !DILocation(line: 0, scope: !2905, inlinedAt: !2993)
!2993 = distinct !DILocation(line: 1019, column: 38, scope: !2855)
!2994 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !2993)
!2995 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !2993)
!2996 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !2993)
!2997 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !2993, atomGroup: 1, atomRank: 3)
!2998 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !2993, atomGroup: 1, atomRank: 2)
!2999 = !DILocation(line: 1019, column: 9, scope: !2855, atomGroup: 20, atomRank: 1)
!3000 = distinct !DIAssignID()
!3001 = !DILocation(line: 1019, column: 129, scope: !2855)
!3002 = !DILocation(line: 1020, column: 28, scope: !2855)
!3003 = !DILocation(line: 1020, column: 34, scope: !2855)
!3004 = !DILocation(line: 1020, column: 5, scope: !2855)
!3005 = !DILocation(line: 1020, column: 24, scope: !2855, atomGroup: 21, atomRank: 1)
!3006 = !DILocation(line: 1021, column: 38, scope: !2855, atomGroup: 22, atomRank: 2)
!3007 = !DILocation(line: 1021, column: 5, scope: !2855)
!3008 = !DILocation(line: 1021, column: 24, scope: !2855, atomGroup: 22, atomRank: 1)
!3009 = !DILocation(line: 1022, column: 35, scope: !2855)
!3010 = !DILocation(line: 1022, column: 39, scope: !2855, atomGroup: 23, atomRank: 2)
!3011 = !DILocation(line: 1022, column: 5, scope: !2855)
!3012 = !DILocation(line: 1022, column: 25, scope: !2855, atomGroup: 23, atomRank: 1)
!3013 = !DILocation(line: 1023, column: 35, scope: !2855)
!3014 = !DILocation(line: 1023, column: 39, scope: !2855, atomGroup: 24, atomRank: 2)
!3015 = !DILocation(line: 1023, column: 5, scope: !2855)
!3016 = !DILocation(line: 1023, column: 25, scope: !2855, atomGroup: 24, atomRank: 1)
!3017 = !DILocation(line: 1024, column: 35, scope: !2855)
!3018 = !DILocation(line: 1024, column: 39, scope: !2855, atomGroup: 25, atomRank: 2)
!3019 = !DILocation(line: 1024, column: 5, scope: !2855)
!3020 = !DILocation(line: 1024, column: 25, scope: !2855, atomGroup: 25, atomRank: 1)
!3021 = !DILocation(line: 1025, column: 35, scope: !2855)
!3022 = !DILocation(line: 1025, column: 39, scope: !2855, atomGroup: 26, atomRank: 2)
!3023 = !DILocation(line: 1025, column: 5, scope: !2855)
!3024 = !DILocation(line: 1025, column: 25, scope: !2855, atomGroup: 26, atomRank: 1)
!3025 = !DILocation(line: 1026, column: 35, scope: !2855)
!3026 = !DILocation(line: 1026, column: 39, scope: !2855, atomGroup: 27, atomRank: 2)
!3027 = !DILocation(line: 1026, column: 5, scope: !2855)
!3028 = !DILocation(line: 1026, column: 25, scope: !2855, atomGroup: 27, atomRank: 1)
!3029 = !DILocation(line: 1027, column: 35, scope: !2855)
!3030 = !DILocation(line: 1027, column: 39, scope: !2855, atomGroup: 28, atomRank: 2)
!3031 = !DILocation(line: 1027, column: 5, scope: !2855)
!3032 = !DILocation(line: 1027, column: 25, scope: !2855, atomGroup: 28, atomRank: 1)
!3033 = !DILocation(line: 1028, column: 35, scope: !2855)
!3034 = !DILocation(line: 1028, column: 39, scope: !2855, atomGroup: 29, atomRank: 2)
!3035 = !DILocation(line: 1028, column: 5, scope: !2855)
!3036 = !DILocation(line: 1028, column: 25, scope: !2855, atomGroup: 29, atomRank: 1)
!3037 = !DILocation(line: 1029, column: 35, scope: !2855)
!3038 = !DILocation(line: 1029, column: 39, scope: !2855, atomGroup: 30, atomRank: 2)
!3039 = !DILocation(line: 1029, column: 5, scope: !2855)
!3040 = !DILocation(line: 1029, column: 25, scope: !2855, atomGroup: 30, atomRank: 1)
!3041 = !DILocation(line: 1030, column: 35, scope: !2855)
!3042 = !DILocation(line: 1030, column: 39, scope: !2855, atomGroup: 31, atomRank: 2)
!3043 = !DILocation(line: 1030, column: 5, scope: !2855)
!3044 = !DILocation(line: 1030, column: 25, scope: !2855, atomGroup: 31, atomRank: 1)
!3045 = !DILocation(line: 1031, column: 35, scope: !2855)
!3046 = !DILocation(line: 1031, column: 39, scope: !2855, atomGroup: 32, atomRank: 2)
!3047 = !DILocation(line: 1031, column: 5, scope: !2855)
!3048 = !DILocation(line: 1031, column: 25, scope: !2855, atomGroup: 32, atomRank: 1)
!3049 = !DILocation(line: 1032, column: 35, scope: !2855)
!3050 = !DILocation(line: 1032, column: 39, scope: !2855, atomGroup: 33, atomRank: 2)
!3051 = !DILocation(line: 1032, column: 5, scope: !2855)
!3052 = !DILocation(line: 1032, column: 25, scope: !2855, atomGroup: 33, atomRank: 1)
!3053 = !DILocation(line: 1033, column: 35, scope: !2855)
!3054 = !DILocation(line: 1033, column: 39, scope: !2855, atomGroup: 34, atomRank: 2)
!3055 = !DILocation(line: 1033, column: 5, scope: !2855)
!3056 = !DILocation(line: 1033, column: 25, scope: !2855, atomGroup: 34, atomRank: 1)
!3057 = !DILocation(line: 1034, column: 35, scope: !2855)
!3058 = !DILocation(line: 1034, column: 39, scope: !2855, atomGroup: 35, atomRank: 2)
!3059 = !DILocation(line: 1034, column: 5, scope: !2855)
!3060 = !DILocation(line: 1034, column: 25, scope: !2855, atomGroup: 35, atomRank: 1)
!3061 = !DILocation(line: 1035, column: 35, scope: !2855)
!3062 = !DILocation(line: 1035, column: 39, scope: !2855, atomGroup: 36, atomRank: 2)
!3063 = !DILocation(line: 1035, column: 5, scope: !2855)
!3064 = !DILocation(line: 1035, column: 25, scope: !2855, atomGroup: 36, atomRank: 1)
!3065 = !DILocation(line: 1036, column: 35, scope: !2855)
!3066 = !DILocation(line: 1036, column: 39, scope: !2855, atomGroup: 37, atomRank: 2)
!3067 = !DILocation(line: 1036, column: 5, scope: !2855)
!3068 = !DILocation(line: 1036, column: 25, scope: !2855, atomGroup: 37, atomRank: 1)
!3069 = !DILocation(line: 0, scope: !2905, inlinedAt: !3070)
!3070 = distinct !DILocation(line: 1037, column: 38, scope: !2855)
!3071 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3070)
!3072 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3070)
!3073 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3070)
!3074 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3070, atomGroup: 1, atomRank: 3)
!3075 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3070, atomGroup: 1, atomRank: 2)
!3076 = !DILocation(line: 1037, column: 9, scope: !2855, atomGroup: 38, atomRank: 1)
!3077 = distinct !DIAssignID()
!3078 = !DILocation(line: 1037, column: 133, scope: !2855)
!3079 = !DILocation(line: 1038, column: 29, scope: !2855)
!3080 = !DILocation(line: 1038, column: 35, scope: !2855)
!3081 = !DILocation(line: 1038, column: 5, scope: !2855)
!3082 = !DILocation(line: 1038, column: 25, scope: !2855, atomGroup: 39, atomRank: 1)
!3083 = !DILocation(line: 1039, column: 39, scope: !2855, atomGroup: 40, atomRank: 2)
!3084 = !DILocation(line: 1039, column: 5, scope: !2855)
!3085 = !DILocation(line: 1039, column: 25, scope: !2855, atomGroup: 40, atomRank: 1)
!3086 = !DILocation(line: 1040, column: 35, scope: !2855)
!3087 = !DILocation(line: 1040, column: 39, scope: !2855, atomGroup: 41, atomRank: 2)
!3088 = !DILocation(line: 1040, column: 5, scope: !2855)
!3089 = !DILocation(line: 1040, column: 25, scope: !2855, atomGroup: 41, atomRank: 1)
!3090 = !DILocation(line: 1041, column: 35, scope: !2855)
!3091 = !DILocation(line: 1041, column: 39, scope: !2855, atomGroup: 42, atomRank: 2)
!3092 = !DILocation(line: 1041, column: 5, scope: !2855)
!3093 = !DILocation(line: 1041, column: 25, scope: !2855, atomGroup: 42, atomRank: 1)
!3094 = !DILocation(line: 1042, column: 35, scope: !2855)
!3095 = !DILocation(line: 1042, column: 39, scope: !2855, atomGroup: 43, atomRank: 2)
!3096 = !DILocation(line: 1042, column: 5, scope: !2855)
!3097 = !DILocation(line: 1042, column: 25, scope: !2855, atomGroup: 43, atomRank: 1)
!3098 = !DILocation(line: 0, scope: !2905, inlinedAt: !3099)
!3099 = distinct !DILocation(line: 1043, column: 38, scope: !2855)
!3100 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3099)
!3101 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3099)
!3102 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3099)
!3103 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3099, atomGroup: 1, atomRank: 3)
!3104 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3099, atomGroup: 1, atomRank: 2)
!3105 = !DILocation(line: 1043, column: 9, scope: !2855, atomGroup: 44, atomRank: 1)
!3106 = distinct !DIAssignID()
!3107 = !DILocation(line: 1043, column: 126, scope: !2855)
!3108 = !DILocation(line: 1044, column: 29, scope: !2855)
!3109 = !DILocation(line: 1044, column: 35, scope: !2855)
!3110 = !DILocation(line: 1044, column: 5, scope: !2855)
!3111 = !DILocation(line: 1044, column: 25, scope: !2855, atomGroup: 45, atomRank: 1)
!3112 = !DILocation(line: 1045, column: 39, scope: !2855, atomGroup: 46, atomRank: 2)
!3113 = !DILocation(line: 1045, column: 5, scope: !2855)
!3114 = !DILocation(line: 1045, column: 25, scope: !2855, atomGroup: 46, atomRank: 1)
!3115 = !DILocation(line: 1046, column: 35, scope: !2855)
!3116 = !DILocation(line: 1046, column: 39, scope: !2855, atomGroup: 47, atomRank: 2)
!3117 = !DILocation(line: 1046, column: 5, scope: !2855)
!3118 = !DILocation(line: 1046, column: 25, scope: !2855, atomGroup: 47, atomRank: 1)
!3119 = !DILocation(line: 1047, column: 5, scope: !2855)
!3120 = !DILocation(line: 1047, column: 24, scope: !2855, atomGroup: 48, atomRank: 1)
!3121 = !DILocation(line: 1048, column: 5, scope: !2855)
!3122 = !DILocation(line: 1048, column: 25, scope: !2855, atomGroup: 49, atomRank: 1)
!3123 = !DILocation(line: 1049, column: 5, scope: !2855)
!3124 = !DILocation(line: 1049, column: 25, scope: !2855, atomGroup: 50, atomRank: 1)
!3125 = !DILocation(line: 1050, column: 5, scope: !2855)
!3126 = !DILocation(line: 1050, column: 25, scope: !2855, atomGroup: 51, atomRank: 1)
!3127 = !DILocation(line: 1051, column: 5, scope: !2855)
!3128 = !DILocation(line: 1051, column: 25, scope: !2855, atomGroup: 52, atomRank: 1)
!3129 = !DILocation(line: 0, scope: !2865)
!3130 = !DILocation(line: 0, scope: !2905, inlinedAt: !3131)
!3131 = distinct !DILocation(line: 1052, column: 70, scope: !2865)
!3132 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3131)
!3133 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3131)
!3134 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3131)
!3135 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3131, atomGroup: 1, atomRank: 3)
!3136 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3131, atomGroup: 1, atomRank: 2)
!3137 = !DILocation(line: 1052, column: 203, scope: !2865)
!3138 = !DILocation(line: 1053, column: 5, scope: !2855)
!3139 = !DILocation(line: 0, scope: !2905, inlinedAt: !3140)
!3140 = distinct !DILocation(line: 1054, column: 38, scope: !2855)
!3141 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3140)
!3142 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3140)
!3143 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3140)
!3144 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3140, atomGroup: 1, atomRank: 3)
!3145 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3140, atomGroup: 1, atomRank: 2)
!3146 = !DILocation(line: 1054, column: 9, scope: !2855, atomGroup: 56, atomRank: 1)
!3147 = distinct !DIAssignID()
!3148 = !DILocation(line: 1054, column: 132, scope: !2855)
!3149 = !DILocation(line: 1055, column: 28, scope: !2855)
!3150 = !DILocation(line: 1055, column: 34, scope: !2855)
!3151 = !DILocation(line: 1055, column: 16, scope: !2855)
!3152 = !DILocation(line: 1055, column: 24, scope: !2855, atomGroup: 57, atomRank: 1)
!3153 = !DILocation(line: 1056, column: 38, scope: !2855, atomGroup: 58, atomRank: 2)
!3154 = !DILocation(line: 1056, column: 5, scope: !2855)
!3155 = !DILocation(line: 1056, column: 24, scope: !2855, atomGroup: 58, atomRank: 1)
!3156 = !DILocation(line: 1057, column: 34, scope: !2855)
!3157 = !DILocation(line: 1057, column: 38, scope: !2855, atomGroup: 59, atomRank: 2)
!3158 = !DILocation(line: 1057, column: 5, scope: !2855)
!3159 = !DILocation(line: 1057, column: 24, scope: !2855, atomGroup: 59, atomRank: 1)
!3160 = !DILocation(line: 1058, column: 34, scope: !2855)
!3161 = !DILocation(line: 1058, column: 38, scope: !2855, atomGroup: 60, atomRank: 2)
!3162 = !DILocation(line: 1058, column: 5, scope: !2855)
!3163 = !DILocation(line: 1058, column: 24, scope: !2855, atomGroup: 60, atomRank: 1)
!3164 = !DILocation(line: 1059, column: 34, scope: !2855)
!3165 = !DILocation(line: 1059, column: 38, scope: !2855, atomGroup: 61, atomRank: 2)
!3166 = !DILocation(line: 1059, column: 5, scope: !2855)
!3167 = !DILocation(line: 1059, column: 24, scope: !2855, atomGroup: 61, atomRank: 1)
!3168 = !DILocation(line: 1060, column: 34, scope: !2855)
!3169 = !DILocation(line: 1060, column: 38, scope: !2855, atomGroup: 62, atomRank: 2)
!3170 = !DILocation(line: 1060, column: 5, scope: !2855)
!3171 = !DILocation(line: 1060, column: 24, scope: !2855, atomGroup: 62, atomRank: 1)
!3172 = !DILocation(line: 1061, column: 35, scope: !2855)
!3173 = !DILocation(line: 1061, column: 39, scope: !2855, atomGroup: 63, atomRank: 2)
!3174 = !DILocation(line: 1061, column: 5, scope: !2855)
!3175 = !DILocation(line: 1061, column: 25, scope: !2855, atomGroup: 63, atomRank: 1)
!3176 = !DILocation(line: 1062, column: 35, scope: !2855)
!3177 = !DILocation(line: 1062, column: 39, scope: !2855, atomGroup: 64, atomRank: 2)
!3178 = !DILocation(line: 1062, column: 5, scope: !2855)
!3179 = !DILocation(line: 1062, column: 25, scope: !2855, atomGroup: 64, atomRank: 1)
!3180 = !DILocation(line: 1063, column: 35, scope: !2855)
!3181 = !DILocation(line: 1063, column: 39, scope: !2855, atomGroup: 65, atomRank: 2)
!3182 = !DILocation(line: 1063, column: 5, scope: !2855)
!3183 = !DILocation(line: 1063, column: 25, scope: !2855, atomGroup: 65, atomRank: 1)
!3184 = !DILocation(line: 1064, column: 35, scope: !2855)
!3185 = !DILocation(line: 1064, column: 39, scope: !2855, atomGroup: 66, atomRank: 2)
!3186 = !DILocation(line: 1064, column: 5, scope: !2855)
!3187 = !DILocation(line: 1064, column: 25, scope: !2855, atomGroup: 66, atomRank: 1)
!3188 = !DILocation(line: 1065, column: 35, scope: !2855)
!3189 = !DILocation(line: 1065, column: 39, scope: !2855, atomGroup: 67, atomRank: 2)
!3190 = !DILocation(line: 1065, column: 5, scope: !2855)
!3191 = !DILocation(line: 1065, column: 25, scope: !2855, atomGroup: 67, atomRank: 1)
!3192 = !DILocation(line: 0, scope: !2905, inlinedAt: !3193)
!3193 = distinct !DILocation(line: 1066, column: 38, scope: !2855)
!3194 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3193)
!3195 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3193)
!3196 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3193)
!3197 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3193, atomGroup: 1, atomRank: 3)
!3198 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3193, atomGroup: 1, atomRank: 2)
!3199 = !DILocation(line: 1066, column: 9, scope: !2855, atomGroup: 68, atomRank: 1)
!3200 = distinct !DIAssignID()
!3201 = !DILocation(line: 1066, column: 136, scope: !2855)
!3202 = !DILocation(line: 1067, column: 28, scope: !2855)
!3203 = !DILocation(line: 1067, column: 34, scope: !2855)
!3204 = !DILocation(line: 1067, column: 5, scope: !2855)
!3205 = !DILocation(line: 1067, column: 24, scope: !2855, atomGroup: 69, atomRank: 1)
!3206 = !DILocation(line: 0, scope: !2905, inlinedAt: !3207)
!3207 = distinct !DILocation(line: 1068, column: 38, scope: !2855)
!3208 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3207)
!3209 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3207)
!3210 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3207)
!3211 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3207, atomGroup: 1, atomRank: 3)
!3212 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3207, atomGroup: 1, atomRank: 2)
!3213 = !DILocation(line: 1068, column: 9, scope: !2855, atomGroup: 70, atomRank: 1)
!3214 = distinct !DIAssignID()
!3215 = !DILocation(line: 1068, column: 138, scope: !2855)
!3216 = !DILocation(line: 1069, column: 28, scope: !2855)
!3217 = !DILocation(line: 1069, column: 34, scope: !2855)
!3218 = !DILocation(line: 1069, column: 5, scope: !2855)
!3219 = !DILocation(line: 1069, column: 24, scope: !2855, atomGroup: 71, atomRank: 1)
!3220 = !DILocation(line: 1070, column: 5, scope: !2855)
!3221 = !DILocation(line: 1070, column: 24, scope: !2855, atomGroup: 72, atomRank: 1)
!3222 = !DILocation(line: 1071, column: 5, scope: !2855)
!3223 = !DILocation(line: 1071, column: 24, scope: !2855, atomGroup: 73, atomRank: 1)
!3224 = !DILocation(line: 1072, column: 5, scope: !2855)
!3225 = !DILocation(line: 1072, column: 25, scope: !2855, atomGroup: 74, atomRank: 1)
!3226 = !DILocation(line: 1073, column: 5, scope: !2855)
!3227 = !DILocation(line: 1073, column: 25, scope: !2855, atomGroup: 75, atomRank: 1)
!3228 = !DILocation(line: 0, scope: !2871)
!3229 = !DILocation(line: 0, scope: !2905, inlinedAt: !3230)
!3230 = distinct !DILocation(line: 1074, column: 71, scope: !2871)
!3231 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3230)
!3232 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3230)
!3233 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3230)
!3234 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3230, atomGroup: 1, atomRank: 3)
!3235 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3230, atomGroup: 1, atomRank: 2)
!3236 = !DILocation(line: 1074, column: 186, scope: !2871, atomGroup: 78, atomRank: 2)
!3237 = !DILocation(line: 1074, column: 208, scope: !2871)
!3238 = !DILocation(line: 1075, column: 5, scope: !2855)
!3239 = !DILocation(line: 0, scope: !2905, inlinedAt: !3240)
!3240 = distinct !DILocation(line: 1076, column: 22, scope: !2855)
!3241 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3240)
!3242 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3240)
!3243 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3240)
!3244 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3240, atomGroup: 1, atomRank: 3)
!3245 = !DILocation(line: 1076, column: 11, scope: !2855)
!3246 = !DILocation(line: 1076, column: 20, scope: !2855, atomGroup: 79, atomRank: 1)
!3247 = !DILocation(line: 0, scope: !2905, inlinedAt: !3248)
!3248 = distinct !DILocation(line: 1077, column: 22, scope: !2855)
!3249 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3248)
!3250 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3248)
!3251 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3248, atomGroup: 1, atomRank: 3)
!3252 = !DILocation(line: 1077, column: 11, scope: !2855)
!3253 = !DILocation(line: 1077, column: 20, scope: !2855, atomGroup: 80, atomRank: 1)
!3254 = !DILocation(line: 1079, column: 46, scope: !3255)
!3255 = distinct !DILexicalBlock(scope: !3256, file: !2, line: 1078, column: 29)
!3256 = distinct !DILexicalBlock(scope: !2855, file: !2, line: 1078, column: 5)
!3257 = !DILocation(line: 1079, column: 9, scope: !3255)
!3258 = !DILocation(line: 1080, column: 9, scope: !3255)
!3259 = !DILocation(line: 1081, column: 9, scope: !3255)
!3260 = !DILocation(line: 1082, column: 52, scope: !3255)
!3261 = !DILocation(line: 1082, column: 46, scope: !3255)
!3262 = !DILocation(line: 1082, column: 9, scope: !3255)
!3263 = !DILocation(line: 1083, column: 9, scope: !3255)
!3264 = !DILocation(line: 1084, column: 9, scope: !3255)
!3265 = !DILocation(line: 1079, column: 23, scope: !3255)
!3266 = !DILocation(line: 1079, column: 52, scope: !3255)
!3267 = !DILocation(line: 1082, column: 23, scope: !3255)
!3268 = !DILocation(line: 1086, column: 30, scope: !2855)
!3269 = !DILocation(line: 1086, column: 46, scope: !2855)
!3270 = !DILocation(line: 1086, column: 40, scope: !2855)
!3271 = !DILocation(line: 1086, column: 5, scope: !2855)
!3272 = !DILocation(line: 1087, column: 5, scope: !2855)
!3273 = !DILocation(line: 1088, column: 30, scope: !2855)
!3274 = !DILocation(line: 1088, column: 46, scope: !2855)
!3275 = !DILocation(line: 1088, column: 40, scope: !2855)
!3276 = !DILocation(line: 1088, column: 5, scope: !2855)
!3277 = !DILocation(line: 1089, column: 5, scope: !2855)
!3278 = !DILocation(line: 1090, column: 30, scope: !2855)
!3279 = !DILocation(line: 1090, column: 46, scope: !2855)
!3280 = !DILocation(line: 1090, column: 40, scope: !2855)
!3281 = !DILocation(line: 1090, column: 5, scope: !2855)
!3282 = !DILocation(line: 1091, column: 5, scope: !2855)
!3283 = !DILocation(line: 1092, column: 30, scope: !2855)
!3284 = !DILocation(line: 1092, column: 46, scope: !2855)
!3285 = !DILocation(line: 1092, column: 40, scope: !2855)
!3286 = !DILocation(line: 1092, column: 5, scope: !2855)
!3287 = !DILocation(line: 1093, column: 5, scope: !2855)
!3288 = !DILocation(line: 0, scope: !2905, inlinedAt: !3289)
!3289 = distinct !DILocation(line: 1094, column: 22, scope: !2855)
!3290 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3289)
!3291 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3289)
!3292 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3289)
!3293 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3289, atomGroup: 1, atomRank: 3)
!3294 = !DILocation(line: 1094, column: 11, scope: !2855)
!3295 = !DILocation(line: 1094, column: 20, scope: !2855, atomGroup: 86, atomRank: 1)
!3296 = !DILocation(line: 1096, column: 46, scope: !3297)
!3297 = distinct !DILexicalBlock(scope: !3298, file: !2, line: 1095, column: 29)
!3298 = distinct !DILexicalBlock(scope: !2855, file: !2, line: 1095, column: 5)
!3299 = !DILocation(line: 1096, column: 9, scope: !3297)
!3300 = !DILocation(line: 1097, column: 9, scope: !3297)
!3301 = !DILocation(line: 1096, column: 23, scope: !3297)
!3302 = !DILocation(line: 1096, column: 52, scope: !3297)
!3303 = !DILocation(line: 0, scope: !2905, inlinedAt: !3304)
!3304 = distinct !DILocation(line: 1099, column: 21, scope: !2855)
!3305 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3304)
!3306 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3304)
!3307 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3304)
!3308 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3304, atomGroup: 1, atomRank: 3)
!3309 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3304, atomGroup: 1, atomRank: 2)
!3310 = !DILocation(line: 1099, column: 11, scope: !2855)
!3311 = !DILocation(line: 1099, column: 19, scope: !2855, atomGroup: 92, atomRank: 1)
!3312 = !DILocation(line: 1100, column: 42, scope: !2875)
!3313 = !DILocation(line: 1100, column: 31, scope: !2875, atomGroup: 93, atomRank: 2)
!3314 = !DILocation(line: 0, scope: !2875)
!3315 = !DILocation(line: 0, scope: !2905, inlinedAt: !3316)
!3316 = distinct !DILocation(line: 1100, column: 113, scope: !2875)
!3317 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3316)
!3318 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3316)
!3319 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3316, atomGroup: 1, atomRank: 3)
!3320 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3316, atomGroup: 1, atomRank: 2)
!3321 = !DILocation(line: 1100, column: 201, scope: !2875)
!3322 = !DILocation(line: 1101, column: 5, scope: !2855)
!3323 = !DILocation(line: 1102, column: 11, scope: !2855)
!3324 = !DILocation(line: 1102, column: 21, scope: !2855, atomGroup: 96, atomRank: 1)
!3325 = !DILocation(line: 0, scope: !2905, inlinedAt: !3326)
!3326 = distinct !DILocation(line: 1103, column: 23, scope: !2855)
!3327 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3326)
!3328 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3326)
!3329 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3326)
!3330 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3326, atomGroup: 1, atomRank: 3)
!3331 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3326, atomGroup: 1, atomRank: 2)
!3332 = !DILocation(line: 1103, column: 11, scope: !2855)
!3333 = !DILocation(line: 1103, column: 21, scope: !2855, atomGroup: 97, atomRank: 1)
!3334 = !DILocation(line: 0, scope: !2879)
!3335 = !DILocation(line: 0, scope: !2905, inlinedAt: !3336)
!3336 = distinct !DILocation(line: 1104, column: 72, scope: !2879)
!3337 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3336)
!3338 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3336)
!3339 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3336, atomGroup: 1, atomRank: 3)
!3340 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3336, atomGroup: 1, atomRank: 2)
!3341 = !DILocation(line: 1104, column: 166, scope: !2879)
!3342 = !DILocation(line: 0, scope: !2905, inlinedAt: !3343)
!3343 = distinct !DILocation(line: 1105, column: 18, scope: !2855)
!3344 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3343)
!3345 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3343)
!3346 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3343)
!3347 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3343, atomGroup: 1, atomRank: 3)
!3348 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3343, atomGroup: 1, atomRank: 2)
!3349 = !DILocation(line: 1105, column: 5, scope: !2855)
!3350 = !DILocation(line: 0, scope: !2905, inlinedAt: !3351)
!3351 = distinct !DILocation(line: 1106, column: 19, scope: !2855)
!3352 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3351)
!3353 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3351)
!3354 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3351)
!3355 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3351, atomGroup: 1, atomRank: 3)
!3356 = !DILocation(line: 986, column: 12, scope: !2905, inlinedAt: !3351, atomGroup: 1, atomRank: 2)
!3357 = !DILocation(line: 1106, column: 5, scope: !2855)
!3358 = !DILocation(line: 0, scope: !2905, inlinedAt: !3359)
!3359 = distinct !DILocation(line: 1107, column: 51, scope: !2855)
!3360 = !DILocation(line: 986, column: 42, scope: !2905, inlinedAt: !3359)
!3361 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3359)
!3362 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3359)
!3363 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3359, atomGroup: 1, atomRank: 3)
!3364 = !DILocation(line: 1107, column: 11, scope: !2855)
!3365 = !DILocation(line: 1107, column: 19, scope: !2855, atomGroup: 100, atomRank: 1)
!3366 = !DILocation(line: 0, scope: !2905, inlinedAt: !3367)
!3367 = distinct !DILocation(line: 1108, column: 23, scope: !2855)
!3368 = !DILocation(line: 986, column: 51, scope: !2905, inlinedAt: !3367)
!3369 = !DILocation(line: 986, column: 97, scope: !2905, inlinedAt: !3367)
!3370 = !DILocation(line: 986, column: 47, scope: !2905, inlinedAt: !3367, atomGroup: 1, atomRank: 3)
!3371 = !DILocation(line: 1108, column: 11, scope: !2855)
!3372 = !DILocation(line: 1108, column: 21, scope: !2855, atomGroup: 101, atomRank: 1)
!3373 = !DILocation(line: 1109, column: 1, scope: !2855)
!3374 = !DILocation(line: 1109, column: 1, scope: !2855, atomGroup: 102, atomRank: 1)
!3375 = !DISubprogram(name: "Heap_Alloc", scope: !223, file: !223, line: 90, type: !3376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3376 = !DISubroutineType(types: !3377)
!3377 = !{!656, !164, !184, !164, !164}
!3378 = !DISubprogram(name: "File_LoadSync", scope: !223, file: !223, line: 89, type: !3379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3379 = !DISubroutineType(types: !3380)
!3380 = !{!656, !164, !656, !164}
!3381 = !DISubprogram(name: "Flash_Create", scope: !223, file: !223, line: 99, type: !3382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3382 = !DISubroutineType(types: !3383)
!3383 = !{null, !561, !656, !656}
!3384 = !DISubprogram(name: "Flash_Play", scope: !223, file: !223, line: 103, type: !3385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3385 = !DISubroutineType(types: !3386)
!3386 = !{null, !561, !164}
!3387 = !DISubprogram(name: "TextBox_Init", scope: !153, file: !153, line: 39, type: !3388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3388 = !DISubroutineType(types: !3389)
!3389 = !{null, !901, !656, !184}
!3390 = !DISubprogram(name: "TextBox_SetRect", scope: !153, file: !153, line: 41, type: !3391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3391 = !DISubroutineType(types: !3392)
!3392 = !{null, !901, !164, !164, !164, !164}
!3393 = !DISubprogram(name: "TextBox_SetUnk80", scope: !153, file: !153, line: 40, type: !3394, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3394 = !DISubroutineType(types: !3395)
!3395 = !{null, !901, !164}
!3396 = !DISubprogram(name: "MsgWin_Init", scope: !223, file: !223, line: 116, type: !3397, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3397 = !DISubroutineType(types: !3398)
!3398 = !{null, !656, !656, !164, !164}
!3399 = !DISubprogram(name: "Dialog_Init", scope: !223, file: !223, line: 148, type: !3400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3400 = !DISubroutineType(types: !3401)
!3401 = !{null, !656, !656, !164}
!3402 = !DISubprogram(name: "PassWin_Init", scope: !153, file: !153, line: 438, type: !3403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3403 = !DISubroutineType(types: !3404)
!3404 = !{null, !656}
!3405 = !DISubprogram(name: "ItemHelp_Init", scope: !153, file: !153, line: 430, type: !3403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3406 = distinct !DISubprogram(name: "DcList_Draw", scope: !2, file: !2, line: 1118, type: !459, scopeLine: 1118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !3407, keyInstructions: true)
!3407 = !{!3408, !3409, !3410}
!3408 = !DILocalVariable(name: "list", arg: 1, scope: !3406, file: !2, line: 1118, type: !461)
!3409 = !DILocalVariable(name: "ref", scope: !3406, file: !2, line: 1119, type: !531)
!3410 = !DILocalVariable(name: "view", scope: !3406, file: !2, line: 1120, type: !988)
!3411 = distinct !DIAssignID()
!3412 = !DILocation(line: 0, scope: !574, inlinedAt: !3413)
!3413 = distinct !DILocation(line: 1145, column: 5, scope: !3406)
!3414 = distinct !DIAssignID()
!3415 = distinct !DIAssignID()
!3416 = distinct !DIAssignID()
!3417 = distinct !DIAssignID()
!3418 = distinct !DIAssignID()
!3419 = !DILocation(line: 0, scope: !2026, inlinedAt: !3420)
!3420 = distinct !DILocation(line: 1131, column: 13, scope: !3421)
!3421 = distinct !DILexicalBlock(scope: !3422, file: !2, line: 1128, column: 44)
!3422 = distinct !DILexicalBlock(scope: !3423, file: !2, line: 1128, column: 13)
!3423 = distinct !DILexicalBlock(scope: !3424, file: !2, line: 1127, column: 29)
!3424 = distinct !DILexicalBlock(scope: !3406, file: !2, line: 1127, column: 9)
!3425 = distinct !DIAssignID()
!3426 = distinct !DIAssignID()
!3427 = !DILocation(line: 0, scope: !1048, inlinedAt: !3428)
!3428 = distinct !DILocation(line: 1130, column: 13, scope: !3421)
!3429 = distinct !DIAssignID()
!3430 = distinct !DIAssignID()
!3431 = !DILocation(line: 0, scope: !796, inlinedAt: !3432)
!3432 = distinct !DILocation(line: 1129, column: 13, scope: !3421)
!3433 = distinct !DIAssignID()
!3434 = distinct !DIAssignID()
!3435 = !DILocation(line: 0, scope: !3406)
!3436 = !DILocation(line: 1119, column: 5, scope: !3406)
!3437 = !DILocation(line: 1122, column: 17, scope: !3438)
!3438 = distinct !DILexicalBlock(scope: !3406, file: !2, line: 1122, column: 9)
!3439 = !DILocation(line: 1122, column: 23, scope: !3438)
!3440 = !DILocation(line: 1122, column: 23, scope: !3438, atomGroup: 1, atomRank: 2)
!3441 = !DILocation(line: 1122, column: 9, scope: !3438, atomGroup: 1, atomRank: 1)
!3442 = !DILocation(line: 1123, column: 32, scope: !3443)
!3443 = distinct !DILexicalBlock(scope: !3438, file: !2, line: 1122, column: 29)
!3444 = !DILocation(line: 1123, column: 9, scope: !3443)
!3445 = !DILocation(line: 1124, column: 21, scope: !3443)
!3446 = !DILocation(line: 1124, column: 21, scope: !3443, atomGroup: 2, atomRank: 2)
!3447 = !DILocation(line: 1124, column: 21, scope: !3443, atomGroup: 2, atomRank: 1)
!3448 = !DILocation(line: 1125, column: 5, scope: !3443)
!3449 = !DILocation(line: 1127, column: 17, scope: !3424)
!3450 = !DILocation(line: 1126, column: 19, scope: !3406, atomGroup: 3, atomRank: 3)
!3451 = !DILocation(line: 1127, column: 23, scope: !3424)
!3452 = !DILocation(line: 1127, column: 23, scope: !3424, atomGroup: 4, atomRank: 2)
!3453 = !DILocation(line: 1127, column: 9, scope: !3424, atomGroup: 4, atomRank: 1)
!3454 = !DILocation(line: 1128, column: 33, scope: !3422)
!3455 = !DILocation(line: 1128, column: 39, scope: !3422)
!3456 = !DILocation(line: 1128, column: 39, scope: !3422, atomGroup: 5, atomRank: 2)
!3457 = !DILocation(line: 1128, column: 39, scope: !3422, atomGroup: 5, atomRank: 1)
!3458 = !DILocation(line: 185, column: 5, scope: !796, inlinedAt: !3432)
!3459 = !DILocation(line: 186, column: 5, scope: !796, inlinedAt: !3432)
!3460 = !DILocation(line: 188, column: 43, scope: !796, inlinedAt: !3432)
!3461 = !DILocation(line: 188, column: 47, scope: !796, inlinedAt: !3432)
!3462 = !DILocation(line: 188, column: 5, scope: !796, inlinedAt: !3432)
!3463 = !DILocation(line: 189, column: 5, scope: !796, inlinedAt: !3432)
!3464 = !DILocation(line: 0, scope: !815, inlinedAt: !3432)
!3465 = !DILocation(line: 195, column: 1, scope: !796, inlinedAt: !3432)
!3466 = !DILocation(line: 1130, column: 42, scope: !3421)
!3467 = !DILocation(line: 471, column: 5, scope: !1048, inlinedAt: !3428)
!3468 = !DILocation(line: 472, column: 5, scope: !1048, inlinedAt: !3428)
!3469 = !DILocation(line: 474, column: 41, scope: !1048, inlinedAt: !3428)
!3470 = !DILocation(line: 474, column: 5, scope: !1048, inlinedAt: !3428)
!3471 = !DILocation(line: 475, column: 5, scope: !1048, inlinedAt: !3428)
!3472 = !DILocation(line: 0, scope: !1244, inlinedAt: !3428)
!3473 = !DILocation(line: 481, column: 1, scope: !1048, inlinedAt: !3428)
!3474 = !DILocation(line: 1131, column: 45, scope: !3421)
!3475 = !DILocation(line: 691, column: 5, scope: !2026, inlinedAt: !3420)
!3476 = !DILocation(line: 692, column: 5, scope: !2026, inlinedAt: !3420)
!3477 = !DILocation(line: 695, column: 43, scope: !2026, inlinedAt: !3420)
!3478 = !DILocation(line: 695, column: 5, scope: !2026, inlinedAt: !3420)
!3479 = !DILocation(line: 696, column: 14, scope: !2026, inlinedAt: !3420, atomGroup: 1, atomRank: 3)
!3480 = !DILocation(line: 697, column: 5, scope: !2026, inlinedAt: !3420)
!3481 = !DILocation(line: 0, scope: !2044, inlinedAt: !3420)
!3482 = !DILocation(line: 703, column: 1, scope: !2026, inlinedAt: !3420)
!3483 = !DILocation(line: 0, scope: !2655, inlinedAt: !3484)
!3484 = distinct !DILocation(line: 1132, column: 13, scope: !3421)
!3485 = !DILocation(line: 630, column: 34, scope: !2655, inlinedAt: !3484)
!3486 = !DILocation(line: 630, column: 28, scope: !2655, inlinedAt: !3484)
!3487 = !DILocation(line: 630, column: 5, scope: !2655, inlinedAt: !3484)
!3488 = !DILocation(line: 631, column: 11, scope: !2655, inlinedAt: !3484)
!3489 = !DILocation(line: 631, column: 21, scope: !2655, inlinedAt: !3484, atomGroup: 1, atomRank: 1)
!3490 = !DILocation(line: 1133, column: 25, scope: !3421)
!3491 = !DILocation(line: 1133, column: 25, scope: !3421, atomGroup: 6, atomRank: 2)
!3492 = !DILocation(line: 1133, column: 25, scope: !3421, atomGroup: 6, atomRank: 1)
!3493 = !DILocation(line: 1134, column: 9, scope: !3421)
!3494 = !DILocation(line: 0, scope: !984, inlinedAt: !3495)
!3495 = distinct !DILocation(line: 1136, column: 5, scope: !3406)
!3496 = !DILocation(line: 293, column: 38, scope: !984, inlinedAt: !3495, atomGroup: 2, atomRank: 3)
!3497 = !DILocation(line: 295, column: 5, scope: !984, inlinedAt: !3495)
!3498 = !DILocation(line: 296, column: 5, scope: !984, inlinedAt: !3495)
!3499 = !DILocation(line: 0, scope: !774, inlinedAt: !3500)
!3500 = distinct !DILocation(line: 297, column: 5, scope: !984, inlinedAt: !3495)
!3501 = !DILocation(line: 174, column: 5, scope: !774, inlinedAt: !3500)
!3502 = !DILocation(line: 176, column: 16, scope: !774, inlinedAt: !3500)
!3503 = !DILocation(line: 176, column: 20, scope: !774, inlinedAt: !3500)
!3504 = !DILocation(line: 176, column: 27, scope: !774, inlinedAt: !3500, atomGroup: 2, atomRank: 2)
!3505 = !DILocation(line: 178, column: 5, scope: !774, inlinedAt: !3500)
!3506 = !DILocation(line: 179, column: 5, scope: !774, inlinedAt: !3500)
!3507 = !DILocation(line: 180, column: 5, scope: !774, inlinedAt: !3500)
!3508 = !DILocation(line: 181, column: 1, scope: !774, inlinedAt: !3500)
!3509 = !DILocation(line: 298, column: 5, scope: !984, inlinedAt: !3495)
!3510 = !DILocation(line: 1137, column: 5, scope: !3406)
!3511 = !DILocation(line: 1138, column: 53, scope: !3406)
!3512 = !DILocation(line: 1138, column: 5, scope: !3406)
!3513 = !DILocation(line: 0, scope: !1631, inlinedAt: !3514)
!3514 = distinct !DILocation(line: 1139, column: 5, scope: !3406)
!3515 = !DILocation(line: 496, column: 5, scope: !1631, inlinedAt: !3514)
!3516 = !DILocation(line: 498, column: 5, scope: !1631, inlinedAt: !3514)
!3517 = !DILocation(line: 499, column: 5, scope: !1631, inlinedAt: !3514)
!3518 = !DILocation(line: 500, column: 5, scope: !1631, inlinedAt: !3514)
!3519 = !DILocation(line: 501, column: 5, scope: !1631, inlinedAt: !3514)
!3520 = !DILocation(line: 502, column: 1, scope: !1631, inlinedAt: !3514)
!3521 = !DILocation(line: 1140, column: 5, scope: !3406)
!3522 = !DILocation(line: 1141, column: 35, scope: !3406)
!3523 = !DILocation(line: 1141, column: 5, scope: !3406)
!3524 = !DILocation(line: 1142, column: 47, scope: !3406)
!3525 = !DILocation(line: 0, scope: !1644, inlinedAt: !3526)
!3526 = distinct !DILocation(line: 1142, column: 5, scope: !3406)
!3527 = !DILocation(line: 506, column: 5, scope: !1644, inlinedAt: !3526)
!3528 = !DILocation(line: 508, column: 5, scope: !1644, inlinedAt: !3526)
!3529 = !DILocation(line: 509, column: 56, scope: !1644, inlinedAt: !3526)
!3530 = !DILocation(line: 509, column: 5, scope: !1644, inlinedAt: !3526)
!3531 = !DILocation(line: 510, column: 5, scope: !1644, inlinedAt: !3526)
!3532 = !DILocation(line: 511, column: 56, scope: !1644, inlinedAt: !3526)
!3533 = !DILocation(line: 511, column: 5, scope: !1644, inlinedAt: !3526)
!3534 = !DILocation(line: 512, column: 1, scope: !1644, inlinedAt: !3526)
!3535 = !DILocation(line: 1143, column: 5, scope: !3406)
!3536 = !DILocation(line: 1144, column: 5, scope: !3406)
!3537 = !DILocation(line: 96, column: 5, scope: !574, inlinedAt: !3413)
!3538 = !DILocation(line: 97, column: 5, scope: !574, inlinedAt: !3413)
!3539 = !DILocation(line: 100, column: 8, scope: !574, inlinedAt: !3413)
!3540 = !DILocation(line: 100, column: 11, scope: !574, inlinedAt: !3413, atomGroup: 2, atomRank: 1)
!3541 = distinct !DIAssignID()
!3542 = !DILocation(line: 101, column: 8, scope: !574, inlinedAt: !3413)
!3543 = !DILocation(line: 101, column: 11, scope: !574, inlinedAt: !3413, atomGroup: 3, atomRank: 1)
!3544 = distinct !DIAssignID()
!3545 = !DILocation(line: 102, column: 11, scope: !574, inlinedAt: !3413, atomGroup: 4, atomRank: 1)
!3546 = distinct !DIAssignID()
!3547 = !DILocation(line: 103, column: 8, scope: !574, inlinedAt: !3413)
!3548 = !DILocation(line: 103, column: 11, scope: !574, inlinedAt: !3413, atomGroup: 5, atomRank: 1)
!3549 = distinct !DIAssignID()
!3550 = !DILocation(line: 104, column: 5, scope: !574, inlinedAt: !3413)
!3551 = !DILocation(line: 105, column: 44, scope: !574, inlinedAt: !3413)
!3552 = !DILocation(line: 105, column: 5, scope: !574, inlinedAt: !3413)
!3553 = !DILocation(line: 106, column: 1, scope: !574, inlinedAt: !3413)
!3554 = !DILocation(line: 1146, column: 35, scope: !3406)
!3555 = !DILocation(line: 1146, column: 24, scope: !3406)
!3556 = !DILocation(line: 1146, column: 5, scope: !3406)
!3557 = !DILocation(line: 1147, column: 5, scope: !3406)
!3558 = !DILocation(line: 1148, column: 29, scope: !3406)
!3559 = !DILocation(line: 1148, column: 5, scope: !3406)
!3560 = !DILocation(line: 1149, column: 17, scope: !3406)
!3561 = !DILocation(line: 1149, column: 5, scope: !3406)
!3562 = !DILocation(line: 0, scope: !2627, inlinedAt: !3563)
!3563 = distinct !DILocation(line: 1150, column: 5, scope: !3406)
!3564 = !DILocation(line: 895, column: 5, scope: !2627, inlinedAt: !3563)
!3565 = !DILocation(line: 0, scope: !2579, inlinedAt: !3566)
!3566 = distinct !DILocation(line: 1151, column: 5, scope: !3406)
!3567 = !DILocation(line: 873, column: 5, scope: !2579, inlinedAt: !3566)
!3568 = !DILocation(line: 0, scope: !2537, inlinedAt: !3569)
!3569 = distinct !DILocation(line: 1152, column: 5, scope: !3406)
!3570 = !DILocation(line: 0, scope: !2251, inlinedAt: !3571)
!3571 = distinct !DILocation(line: 848, column: 16, scope: !2537, inlinedAt: !3569)
!3572 = !DILocation(line: 787, column: 25, scope: !2251, inlinedAt: !3571)
!3573 = !DILocation(line: 787, column: 40, scope: !2251, inlinedAt: !3571)
!3574 = !DILocation(line: 787, column: 12, scope: !2251, inlinedAt: !3571)
!3575 = !DILocation(line: 787, column: 12, scope: !2251, inlinedAt: !3571, atomGroup: 1, atomRank: 2)
!3576 = !DILocation(line: 850, column: 14, scope: !2549, inlinedAt: !3569, atomGroup: 2, atomRank: 1)
!3577 = !DILocation(line: 853, column: 5, scope: !2537, inlinedAt: !3569)
!3578 = !DILocation(line: 1153, column: 1, scope: !3406)
!3579 = !DILocation(line: 1153, column: 1, scope: !3406, atomGroup: 7, atomRank: 1)
!3580 = !DISubprogram(name: "Sprite_DrawPicture", scope: !223, file: !223, line: 93, type: !3581, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3581 = !DISubroutineType(types: !3582)
!3582 = !{null, !656, !164, !164, !164}
!3583 = !DISubprogram(name: "Flash_Draw", scope: !223, file: !223, line: 102, type: !2853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3584 = !DISubprogram(name: "MsgWin_Draw", scope: !223, file: !223, line: 118, type: !3585, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3585 = !DISubroutineType(types: !3586)
!3586 = !{null, !164, !164, !164}
!3587 = distinct !DISubprogram(name: "DcList_Term", scope: !2, file: !2, line: 1156, type: !459, scopeLine: 1156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !3588, keyInstructions: true)
!3588 = !{!3589, !3590}
!3589 = !DILocalVariable(name: "list", arg: 1, scope: !3587, file: !2, line: 1156, type: !461)
!3590 = !DILocalVariable(name: "i", scope: !3587, file: !2, line: 1157, type: !164)
!3591 = !DILocation(line: 0, scope: !3587)
!3592 = !DILocation(line: 1160, column: 9, scope: !3593)
!3593 = distinct !DILexicalBlock(scope: !3594, file: !2, line: 1159, column: 29)
!3594 = distinct !DILexicalBlock(scope: !3587, file: !2, line: 1159, column: 5)
!3595 = !DILocation(line: 1160, column: 24, scope: !3593)
!3596 = !DILocation(line: 1162, column: 15, scope: !3597)
!3597 = distinct !DILexicalBlock(scope: !3587, file: !2, line: 1162, column: 9)
!3598 = !DILocation(line: 1162, column: 19, scope: !3597, atomGroup: 6, atomRank: 2)
!3599 = !DILocation(line: 1162, column: 19, scope: !3597, atomGroup: 6, atomRank: 1)
!3600 = !DILocation(line: 1163, column: 19, scope: !3601)
!3601 = distinct !DILexicalBlock(scope: !3597, file: !2, line: 1162, column: 25)
!3602 = !DILocation(line: 1163, column: 9, scope: !3601)
!3603 = !DILocation(line: 1164, column: 19, scope: !3601, atomGroup: 7, atomRank: 1)
!3604 = !DILocation(line: 1165, column: 5, scope: !3601)
!3605 = !DILocation(line: 1166, column: 15, scope: !3606)
!3606 = distinct !DILexicalBlock(scope: !3587, file: !2, line: 1166, column: 9)
!3607 = !DILocation(line: 1166, column: 23, scope: !3606, atomGroup: 8, atomRank: 2)
!3608 = !DILocation(line: 1166, column: 23, scope: !3606, atomGroup: 8, atomRank: 1)
!3609 = !DILocation(line: 1167, column: 19, scope: !3610)
!3610 = distinct !DILexicalBlock(scope: !3606, file: !2, line: 1166, column: 29)
!3611 = !DILocation(line: 1167, column: 9, scope: !3610)
!3612 = !DILocation(line: 1168, column: 23, scope: !3610, atomGroup: 9, atomRank: 1)
!3613 = !DILocation(line: 1169, column: 5, scope: !3610)
!3614 = !DILocation(line: 1170, column: 15, scope: !3615)
!3615 = distinct !DILexicalBlock(scope: !3587, file: !2, line: 1170, column: 9)
!3616 = !DILocation(line: 1170, column: 24, scope: !3615, atomGroup: 10, atomRank: 2)
!3617 = !DILocation(line: 1170, column: 24, scope: !3615, atomGroup: 10, atomRank: 1)
!3618 = !DILocation(line: 1171, column: 19, scope: !3619)
!3619 = distinct !DILexicalBlock(scope: !3615, file: !2, line: 1170, column: 30)
!3620 = !DILocation(line: 1171, column: 9, scope: !3619)
!3621 = !DILocation(line: 1172, column: 24, scope: !3619, atomGroup: 11, atomRank: 1)
!3622 = !DILocation(line: 1173, column: 5, scope: !3619)
!3623 = !DILocation(line: 1174, column: 5, scope: !3587)
!3624 = !DILocation(line: 1175, column: 5, scope: !3587)
!3625 = !DILocation(line: 1176, column: 5, scope: !3587)
!3626 = !DILocation(line: 1177, column: 5, scope: !3587)
!3627 = !DILocation(line: 1178, column: 1, scope: !3587, atomGroup: 12, atomRank: 1)
!3628 = !DISubprogram(name: "Flash_Destroy", scope: !223, file: !223, line: 100, type: !2853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3629 = !DISubprogram(name: "Heap_Free", scope: !223, file: !223, line: 91, type: !3403, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3630 = !DISubprogram(name: "PassWin_Term", scope: !153, file: !153, line: 439, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3631 = !DISubprogram(name: "Dialog_Term", scope: !223, file: !223, line: 149, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3632 = !DISubprogram(name: "MsgWin_Term", scope: !223, file: !223, line: 117, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3633 = !DISubprogram(name: "ItemHelp_Term", scope: !153, file: !153, line: 431, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3634 = distinct !DISubprogram(name: "DcList_Input", scope: !2, file: !2, line: 1181, type: !459, scopeLine: 1181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !3635, keyInstructions: true)
!3635 = !{!3636}
!3636 = !DILocalVariable(name: "list", arg: 1, scope: !3634, file: !2, line: 1181, type: !461)
!3637 = !DILocation(line: 0, scope: !3634)
!3638 = !DILocation(line: 1182, column: 31, scope: !3639)
!3639 = distinct !DILexicalBlock(scope: !3634, file: !2, line: 1182, column: 9)
!3640 = !DILocation(line: 1182, column: 37, scope: !3639)
!3641 = !DILocation(line: 1182, column: 37, scope: !3639, atomGroup: 1, atomRank: 2)
!3642 = !DILocation(line: 1182, column: 9, scope: !3639, atomGroup: 1, atomRank: 1)
!3643 = !DILocation(line: 1185, column: 15, scope: !3644)
!3644 = distinct !DILexicalBlock(scope: !3634, file: !2, line: 1185, column: 9)
!3645 = !DILocation(line: 1185, column: 21, scope: !3644)
!3646 = !DILocation(line: 1185, column: 21, scope: !3644, atomGroup: 3, atomRank: 2)
!3647 = !DILocation(line: 1185, column: 21, scope: !3644, atomGroup: 3, atomRank: 1)
!3648 = !DILocation(line: 1188, column: 9, scope: !3649)
!3649 = distinct !DILexicalBlock(scope: !3634, file: !2, line: 1188, column: 9)
!3650 = !DILocation(line: 1188, column: 20, scope: !3649)
!3651 = !DILocation(line: 1188, column: 26, scope: !3649)
!3652 = !DILocation(line: 1188, column: 26, scope: !3649, atomGroup: 5, atomRank: 2)
!3653 = !DILocation(line: 1188, column: 26, scope: !3649, atomGroup: 5, atomRank: 1)
!3654 = !DILocation(line: 1191, column: 19, scope: !3634)
!3655 = !DILocation(line: 1191, column: 19, scope: !3634, atomGroup: 7, atomRank: 2)
!3656 = !DILocation(line: 1191, column: 5, scope: !3634, atomGroup: 7, atomRank: 1)
!3657 = !DILocation(line: 1193, column: 9, scope: !3658)
!3658 = distinct !DILexicalBlock(scope: !3634, file: !2, line: 1191, column: 26)
!3659 = !DILocation(line: 1194, column: 9, scope: !3658, atomGroup: 8, atomRank: 1)
!3660 = !DILocation(line: 1196, column: 9, scope: !3658)
!3661 = !DILocation(line: 1197, column: 9, scope: !3658, atomGroup: 9, atomRank: 1)
!3662 = !DILocation(line: 1199, column: 9, scope: !3658)
!3663 = !DILocation(line: 1200, column: 9, scope: !3658, atomGroup: 10, atomRank: 1)
!3664 = !DILocation(line: 1202, column: 9, scope: !3658)
!3665 = !DILocation(line: 1203, column: 9, scope: !3658, atomGroup: 11, atomRank: 1)
!3666 = !DILocation(line: 1205, column: 9, scope: !3658)
!3667 = !DILocation(line: 1206, column: 9, scope: !3658, atomGroup: 12, atomRank: 1)
!3668 = !DILocation(line: 1208, column: 9, scope: !3658)
!3669 = !DILocation(line: 1209, column: 9, scope: !3658, atomGroup: 13, atomRank: 1)
!3670 = !DILocation(line: 1211, column: 9, scope: !3658)
!3671 = !DILocation(line: 1212, column: 9, scope: !3658, atomGroup: 14, atomRank: 1)
!3672 = !DILocation(line: 1214, column: 1, scope: !3634, atomGroup: 15, atomRank: 1)
!3673 = distinct !DISubprogram(name: "DcList_CheckLeave", scope: !2, file: !2, line: 1217, type: !3674, scopeLine: 1217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !3676, keyInstructions: true)
!3674 = !DISubroutineType(types: !3675)
!3675 = !{!164, !461}
!3676 = !{!3677}
!3677 = !DILocalVariable(name: "list", arg: 1, scope: !3673, file: !2, line: 1217, type: !461)
!3678 = !DILocation(line: 0, scope: !3673)
!3679 = !DILocation(line: 1218, column: 15, scope: !3680)
!3680 = distinct !DILexicalBlock(scope: !3673, file: !2, line: 1218, column: 9)
!3681 = !DILocation(line: 1218, column: 21, scope: !3680)
!3682 = !DILocation(line: 1218, column: 21, scope: !3680, atomGroup: 1, atomRank: 2)
!3683 = !DILocation(line: 1218, column: 21, scope: !3680, atomGroup: 1, atomRank: 1)
!3684 = !DILocation(line: 1219, column: 27, scope: !3685)
!3685 = distinct !DILexicalBlock(scope: !3686, file: !2, line: 1219, column: 13)
!3686 = distinct !DILexicalBlock(scope: !3680, file: !2, line: 1218, column: 29)
!3687 = !DILocation(line: 1219, column: 27, scope: !3685, atomGroup: 2, atomRank: 2)
!3688 = !DILocation(line: 1219, column: 13, scope: !3685, atomGroup: 2, atomRank: 1)
!3689 = !DILocation(line: 1220, column: 13, scope: !3690)
!3690 = distinct !DILexicalBlock(scope: !3685, file: !2, line: 1219, column: 36)
!3691 = !DILocation(line: 1221, column: 25, scope: !3690)
!3692 = !DILocation(line: 1221, column: 25, scope: !3690, atomGroup: 3, atomRank: 2)
!3693 = !DILocation(line: 1221, column: 25, scope: !3690, atomGroup: 3, atomRank: 1)
!3694 = !DILocation(line: 1222, column: 9, scope: !3690)
!3695 = !DILocation(line: 1223, column: 13, scope: !3696)
!3696 = distinct !DILexicalBlock(scope: !3686, file: !2, line: 1223, column: 13)
!3697 = !DILocation(line: 1223, column: 13, scope: !3696, atomGroup: 4, atomRank: 2)
!3698 = !DILocation(line: 1223, column: 13, scope: !3696, atomGroup: 4, atomRank: 1)
!3699 = !DILocation(line: 1224, column: 13, scope: !3700)
!3700 = distinct !DILexicalBlock(scope: !3696, file: !2, line: 1223, column: 38)
!3701 = !DILocation(line: 1225, column: 13, scope: !3700)
!3702 = !DILocation(line: 1229, column: 5, scope: !3686)
!3703 = !DILocation(line: 1231, column: 1, scope: !3673, atomGroup: 7, atomRank: 1)
!3704 = !DISubprogram(name: "ColorFade_StartOut", scope: !223, file: !223, line: 140, type: !621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3705 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !223, file: !223, line: 145, type: !2697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3706 = !DISubprogram(name: "Voice_FadeOutStep", scope: !223, file: !223, line: 128, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3707 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !223, file: !223, line: 129, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3708 = distinct !DISubprogram(name: "DcList_Run", scope: !2, file: !2, line: 1234, type: !568, scopeLine: 1234, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !148, retainedNodes: !3709, keyInstructions: true)
!3709 = !{!3710, !3711}
!3710 = !DILocalVariable(name: "section", arg: 1, scope: !3708, file: !2, line: 1234, type: !164)
!3711 = !DILocalVariable(name: "list", scope: !3708, file: !2, line: 1235, type: !462)
!3712 = distinct !DIAssignID()
!3713 = !DILocation(line: 0, scope: !3708)
!3714 = !DILocation(line: 1235, column: 5, scope: !3708)
!3715 = !DILocation(line: 1237, column: 5, scope: !3708)
!3716 = !DILocation(line: 0, scope: !458, inlinedAt: !3717)
!3717 = distinct !DILocation(line: 1238, column: 5, scope: !3708)
!3718 = !DILocation(line: 0, scope: !337, inlinedAt: !3719)
!3719 = distinct !DILocation(line: 74, column: 5, scope: !458, inlinedAt: !3717)
!3720 = !DILocation(line: 51, column: 16, scope: !337, inlinedAt: !3719, atomGroup: 1, atomRank: 2)
!3721 = !DILocation(line: 51, column: 8, scope: !337, inlinedAt: !3719)
!3722 = !DILocation(line: 51, column: 14, scope: !337, inlinedAt: !3719, atomGroup: 1, atomRank: 1)
!3723 = distinct !DIAssignID()
!3724 = !DILocation(line: 0, scope: !392, inlinedAt: !3725)
!3725 = distinct !DILocation(line: 75, column: 5, scope: !458, inlinedAt: !3717)
!3726 = !DILocation(line: 58, column: 8, scope: !392, inlinedAt: !3725)
!3727 = !DILocation(line: 58, column: 14, scope: !392, inlinedAt: !3725, atomGroup: 1, atomRank: 1)
!3728 = distinct !DIAssignID()
!3729 = !DILocation(line: 0, scope: !407, inlinedAt: !3725)
!3730 = !DILocation(line: 63, column: 73, scope: !407, inlinedAt: !3725)
!3731 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725)
!3732 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 6, atomRank: 1)
!3733 = distinct !DIAssignID()
!3734 = !DILocation(line: 63, column: 9, scope: !407, inlinedAt: !3725)
!3735 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 105, atomRank: 1)
!3736 = distinct !DIAssignID()
!3737 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 109, atomRank: 1)
!3738 = distinct !DIAssignID()
!3739 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 113, atomRank: 1)
!3740 = distinct !DIAssignID()
!3741 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 117, atomRank: 1)
!3742 = distinct !DIAssignID()
!3743 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 121, atomRank: 1)
!3744 = distinct !DIAssignID()
!3745 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 125, atomRank: 1)
!3746 = distinct !DIAssignID()
!3747 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 129, atomRank: 1)
!3748 = distinct !DIAssignID()
!3749 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 133, atomRank: 1)
!3750 = distinct !DIAssignID()
!3751 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 137, atomRank: 1)
!3752 = distinct !DIAssignID()
!3753 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 141, atomRank: 1)
!3754 = distinct !DIAssignID()
!3755 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 145, atomRank: 1)
!3756 = distinct !DIAssignID()
!3757 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 149, atomRank: 1)
!3758 = distinct !DIAssignID()
!3759 = !DILocation(line: 63, column: 21, scope: !407, inlinedAt: !3725, atomGroup: 153, atomRank: 1)
!3760 = distinct !DIAssignID()
!3761 = !DILocation(line: 76, column: 8, scope: !458, inlinedAt: !3717)
!3762 = !DILocation(line: 76, column: 15, scope: !458, inlinedAt: !3717, atomGroup: 1, atomRank: 1)
!3763 = distinct !DIAssignID()
!3764 = !DILocation(line: 1239, column: 10, scope: !3708)
!3765 = !DILocation(line: 1239, column: 18, scope: !3708, atomGroup: 1, atomRank: 1)
!3766 = distinct !DIAssignID()
!3767 = !DILocation(line: 1240, column: 5, scope: !3708)
!3768 = !DILocation(line: 1241, column: 5, scope: !3708)
!3769 = !DILocation(line: 1242, column: 5, scope: !3708)
!3770 = !DILocation(line: 1243, column: 9, scope: !3771)
!3771 = distinct !DILexicalBlock(scope: !3708, file: !2, line: 1242, column: 15)
!3772 = !DILocation(line: 1244, column: 9, scope: !3771)
!3773 = !DILocation(line: 1245, column: 9, scope: !3771)
!3774 = !DILocation(line: 1246, column: 9, scope: !3771)
!3775 = !DILocation(line: 0, scope: !2842, inlinedAt: !3776)
!3776 = distinct !DILocation(line: 1247, column: 9, scope: !3771)
!3777 = !DILocation(line: 976, column: 9, scope: !2848, inlinedAt: !3776)
!3778 = !DILocation(line: 1248, column: 9, scope: !3771)
!3779 = !DILocation(line: 1249, column: 9, scope: !3771)
!3780 = !DILocation(line: 1250, column: 9, scope: !3771)
!3781 = !DILocation(line: 1251, column: 9, scope: !3771)
!3782 = !DILocation(line: 1252, column: 9, scope: !3771)
!3783 = !DILocation(line: 0, scope: !3673, inlinedAt: !3784)
!3784 = distinct !DILocation(line: 1253, column: 13, scope: !3785)
!3785 = distinct !DILexicalBlock(scope: !3771, file: !2, line: 1253, column: 13)
!3786 = !DILocation(line: 1218, column: 15, scope: !3680, inlinedAt: !3784)
!3787 = !DILocation(line: 1218, column: 21, scope: !3680, inlinedAt: !3784)
!3788 = !DILocation(line: 1218, column: 21, scope: !3680, inlinedAt: !3784, atomGroup: 1, atomRank: 2)
!3789 = !DILocation(line: 1218, column: 21, scope: !3680, inlinedAt: !3784, atomGroup: 1, atomRank: 1)
!3790 = !DILocation(line: 1219, column: 27, scope: !3685, inlinedAt: !3784)
!3791 = !DILocation(line: 1219, column: 27, scope: !3685, inlinedAt: !3784, atomGroup: 2, atomRank: 2)
!3792 = !DILocation(line: 1219, column: 13, scope: !3685, inlinedAt: !3784, atomGroup: 2, atomRank: 1)
!3793 = !DILocation(line: 1220, column: 13, scope: !3690, inlinedAt: !3784)
!3794 = !DILocation(line: 1221, column: 25, scope: !3690, inlinedAt: !3784)
!3795 = !DILocation(line: 1221, column: 25, scope: !3690, inlinedAt: !3784, atomGroup: 3, atomRank: 2)
!3796 = !DILocation(line: 1221, column: 25, scope: !3690, inlinedAt: !3784, atomGroup: 3, atomRank: 1)
!3797 = distinct !DIAssignID()
!3798 = !DILocation(line: 1222, column: 9, scope: !3690, inlinedAt: !3784)
!3799 = !DILocation(line: 1223, column: 13, scope: !3696, inlinedAt: !3784)
!3800 = !DILocation(line: 1223, column: 13, scope: !3696, inlinedAt: !3784, atomGroup: 4, atomRank: 2)
!3801 = !DILocation(line: 1223, column: 13, scope: !3696, inlinedAt: !3784, atomGroup: 4, atomRank: 1)
!3802 = !DILocation(line: 1224, column: 13, scope: !3700, inlinedAt: !3784)
!3803 = !DILocation(line: 1225, column: 13, scope: !3700, inlinedAt: !3784)
!3804 = !DILocation(line: 1229, column: 5, scope: !3686, inlinedAt: !3784)
!3805 = !DILocation(line: 1256, column: 9, scope: !3771)
!3806 = !DILocation(line: 1257, column: 9, scope: !3771)
!3807 = distinct !{!3807, !3769, !3808}
!3808 = !DILocation(line: 1258, column: 5, scope: !3708)
!3809 = !DILocation(line: 1259, column: 5, scope: !3708)
!3810 = !DILocation(line: 1260, column: 5, scope: !3708)
!3811 = !DILocation(line: 1261, column: 17, scope: !3708)
!3812 = !DILocation(line: 1261, column: 17, scope: !3708, atomGroup: 5, atomRank: 2)
!3813 = !DILocation(line: 1262, column: 1, scope: !3708)
!3814 = !DILocation(line: 1261, column: 5, scope: !3708, atomGroup: 5, atomRank: 1)
!3815 = !DISubprogram(name: "memset", scope: !223, file: !223, line: 88, type: !3816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3816 = !DISubroutineType(types: !3817)
!3817 = !{!656, !656, !164, !184}
!3818 = !DISubprogram(name: "ColorFade_StartIn", scope: !223, file: !223, line: 139, type: !621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3819 = !DISubprogram(name: "Gfx_BeginFrame", scope: !223, file: !223, line: 133, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3820 = !DISubprogram(name: "Pad_Update", scope: !3821, file: !3821, line: 145, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3821 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!3822 = !DISubprogram(name: "ColorFade_Update", scope: !223, file: !223, line: 141, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3823 = !DISubprogram(name: "Snd_Update", scope: !223, file: !223, line: 131, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3824 = !DISubprogram(name: "ColorFade_Draw", scope: !223, file: !223, line: 142, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3825 = !DISubprogram(name: "Gfx_EndFrame", scope: !223, file: !223, line: 134, type: !1945, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3826 = !DISubprogram(name: "Dma_Flush", scope: !223, file: !223, line: 135, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3827 = !DISubprogram(name: "File_Stub264D90", scope: !223, file: !223, line: 137, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3828 = !DISubprogram(name: "Dma_ResetBuffers", scope: !223, file: !223, line: 136, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3829 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !223, file: !223, line: 127, type: !3830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3830 = !DISubroutineType(types: !3831)
!3831 = !{null, !656, !164, !164}
!3832 = !DISubprogram(name: "File_CancelRequests", scope: !223, file: !223, line: 166, type: !616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3833 = !DISubprogram(name: "File_Request", scope: !223, file: !223, line: 167, type: !3379, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

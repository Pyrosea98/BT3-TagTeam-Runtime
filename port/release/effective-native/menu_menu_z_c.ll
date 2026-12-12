; ModuleID = '/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c'
source_filename = "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }

@.str = private unnamed_addr constant [18 x i8] c"mc_guide_blma_eye\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [20 x i8] c"mc_guide_blma_mouth\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [13 x i8] c"mc_compane_3\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !22
@.str.5 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !27
@gSaveData = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc8 = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.18 = private unnamed_addr constant [7 x i8] c"fl_out\00", align 1, !dbg !29
@.str.19 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !34
@.str.20 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !39
@.str.21 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !41
@.str.22 = private unnamed_addr constant [11 x i8] c"fl_on_loop\00", align 1, !dbg !46
@.str.23 = private unnamed_addr constant [12 x i8] c"bulma_codes\00", align 1, !dbg !51
@.str.25 = private unnamed_addr constant [12 x i8] c"bulma_rules\00", align 1, !dbg !54
@refCombinations = internal unnamed_addr constant [4 x i32] [i32 ptrtoint (ptr @.str.26 to i32), i32 ptrtoint (ptr @.str.27 to i32), i32 ptrtoint (ptr @.str.28 to i32), i32 ptrtoint (ptr @.str.29 to i32)], align 16, !dbg !56
@.str.26 = private unnamed_addr constant [11 x i8] c"0011232345\00", align 1, !dbg !204
@.str.27 = private unnamed_addr constant [11 x i8] c"3300221154\00", align 1, !dbg !206
@.str.28 = private unnamed_addr constant [11 x i8] c"0043231157\00", align 1, !dbg !208
@.str.29 = private unnamed_addr constant [11 x i8] c"6372617354\00", align 1, !dbg !210
@switch.table.DcMenu_UpdateVoice.30 = private unnamed_addr constant [3 x i32] [i32 11, i32 22, i32 15], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @DcMenu_Wrap(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !223 {
    #dbg_value(i32 %0, !227, !DIExpression(), !230)
    #dbg_value(i32 %1, !228, !DIExpression(), !230)
    #dbg_value(i32 %2, !229, !DIExpression(), !230)
  %4 = icmp slt i32 %0, %1, !dbg !231
  %5 = icmp sgt i32 %0, %2, !dbg !233
  %6 = select i1 %5, i32 %1, i32 %0, !dbg !233
  %7 = select i1 %4, i32 %2, i32 %6, !dbg !233
    #dbg_value(i32 %7, !227, !DIExpression(), !230)
  ret i32 %7, !dbg !234
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_AnimGuide(ptr noundef %0) local_unnamed_addr #1 !dbg !235 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !290
    #dbg_assign(i1 poison, !282, !DIExpression(), !290, ptr %2, !DIExpression(), !291)
    #dbg_value(ptr %0, !281, !DIExpression(), !291)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !292
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !293
    #dbg_value(ptr addrspace(271) poison, !288, !DIExpression(), !291)
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %2) #7, !dbg !294
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !295
  call void @FlashAnim_Blink(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %4, i32 noundef 0) #7, !dbg !296
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str.1, ptr noundef nonnull %2) #7, !dbg !297
  %5 = call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !298
  %6 = icmp eq i32 %5, 5, !dbg !300
  br i1 %6, label %12, label %7, !dbg !301

7:                                                ; preds = %1
  %8 = call i32 @DcSave_IsStarted() #7, !dbg !302
  %9 = icmp eq i32 %8, 0, !dbg !303
  br i1 %9, label %10, label %12, !dbg !304

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !305
  call void @FlashAnim_Talk(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %11, i32 noundef 0) #7, !dbg !307
  br label %13, !dbg !308

12:                                               ; preds = %7, %1
  call void @FlashAnim_ShowNext2(ptr noundef nonnull %3, ptr noundef nonnull %2, i32 noundef 0) #7, !dbg !309
  br label %13

13:                                               ; preds = %12, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !311
  ret void, !dbg !312
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !313 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !319 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !323 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !326 dso_local i32 @DcSave_IsStarted() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !329 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !330 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_AnimBg(ptr noundef %0) local_unnamed_addr #1 !dbg !333 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !347
    #dbg_assign(i1 poison, !336, !DIExpression(), !347, ptr %2, !DIExpression(), !348)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !349
    #dbg_assign(i1 poison, !337, !DIExpression(), !349, ptr %3, !DIExpression(), !348)
    #dbg_value(ptr %0, !335, !DIExpression(), !348)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !350
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !351
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !352
    #dbg_value(ptr addrspace(271) poison, !346, !DIExpression(), !348)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !353
  store i32 0, ptr %5, align 4, !dbg !354, !DIAssignID !355
    #dbg_assign(i32 0, !337, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !355, ptr %5, !DIExpression(), !348)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !356
  store i32 64, ptr %6, align 4, !dbg !357, !DIAssignID !358
    #dbg_assign(i32 64, !337, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !358, ptr %6, !DIExpression(), !348)
  store i32 0, ptr %3, align 4, !dbg !359, !DIAssignID !360
    #dbg_assign(i32 0, !337, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !360, ptr %3, !DIExpression(), !348)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !361
  store i32 64, ptr %7, align 4, !dbg !362, !DIAssignID !363
    #dbg_assign(i32 64, !337, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !363, ptr %7, !DIExpression(), !348)
  call void @Flash_FindLabel(ptr noundef nonnull %4, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #7, !dbg !364
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !365
  call void @FlashAnim_Scroll(ptr noundef nonnull %4, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %8, ptr noundef null, float noundef 0xBFC3813800000000, float noundef 0.000000e+00) #7, !dbg !366
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !367
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !367
  ret void, !dbg !368
}

; Function Attrs: noimplicitfloat
declare !dbg !369 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_DrawPlates(ptr noundef %0) local_unnamed_addr #1 !dbg !374 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !385
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !386
  %4 = alloca %struct.MFlashUv, align 4, !DIAssignID !387
    #dbg_assign(i1 poison, !379, !DIExpression(), !387, ptr %4, !DIExpression(), !388)
  %5 = alloca [256 x i8], align 16, !DIAssignID !389
    #dbg_assign(i1 poison, !380, !DIExpression(), !389, ptr %5, !DIExpression(), !388)
    #dbg_value(ptr %0, !378, !DIExpression(), !388)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !390
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !391
    #dbg_value(i32 0, !384, !DIExpression(), !388)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 12
  store i32 0, ptr %4, align 4, !dbg !392, !DIAssignID !398
    #dbg_assign(i32 0, !379, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !398, ptr %4, !DIExpression(), !388)
  store i32 512, ptr %6, align 4, !dbg !399, !DIAssignID !400
    #dbg_assign(i32 512, !379, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !400, ptr %6, !DIExpression(), !388)
  store i32 0, ptr %7, align 4, !dbg !401, !DIAssignID !402
    #dbg_assign(i32 0, !379, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !402, ptr %7, !DIExpression(), !388)
  store i32 32, ptr %8, align 4, !dbg !403, !DIAssignID !404
    #dbg_assign(i32 32, !379, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !404, ptr %8, !DIExpression(), !388)
  %9 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef 1) #7, !dbg !405
    #dbg_assign(i1 poison, !406, !DIExpression(), !386, ptr %3, !DIExpression(), !415)
    #dbg_value(ptr %0, !411, !DIExpression(), !415)
    #dbg_value(ptr %5, !412, !DIExpression(), !415)
    #dbg_value(ptr @.str.4, !413, !DIExpression(), !415)
    #dbg_value(ptr %4, !414, !DIExpression(), !415)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !417
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.4, ptr noundef nonnull %3) #7, !dbg !418
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #7, !dbg !419
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !420
    #dbg_assign(i1 poison, !406, !DIExpression(), !385, ptr %2, !DIExpression(), !421)
    #dbg_value(ptr %0, !411, !DIExpression(), !421)
    #dbg_value(ptr %5, !412, !DIExpression(), !421)
    #dbg_value(ptr @.str.5, !413, !DIExpression(), !421)
    #dbg_value(ptr %4, !414, !DIExpression(), !421)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !423
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #7, !dbg !424
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #7, !dbg !425
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !426
    #dbg_value(i32 1, !384, !DIExpression(), !388)
  store i32 0, ptr %4, align 4, !dbg !427, !DIAssignID !429
    #dbg_assign(i32 0, !379, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !429, ptr %4, !DIExpression(), !388)
  store i32 512, ptr %6, align 4, !dbg !430, !DIAssignID !431
    #dbg_assign(i32 512, !379, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !431, ptr %6, !DIExpression(), !388)
  store i32 64, ptr %7, align 4, !dbg !432, !DIAssignID !433
    #dbg_assign(i32 64, !379, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !433, ptr %7, !DIExpression(), !388)
  store i32 96, ptr %8, align 4, !dbg !434, !DIAssignID !435
    #dbg_assign(i32 96, !379, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !435, ptr %8, !DIExpression(), !388)
  %10 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef 2) #7, !dbg !405
    #dbg_assign(i1 poison, !406, !DIExpression(), !386, ptr %3, !DIExpression(), !415)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !417
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.4, ptr noundef nonnull %3) #7, !dbg !418
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #7, !dbg !419
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !420
    #dbg_assign(i1 poison, !406, !DIExpression(), !385, ptr %2, !DIExpression(), !421)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !423
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #7, !dbg !424
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #7, !dbg !425
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !426
    #dbg_value(i32 2, !384, !DIExpression(), !388)
  store i32 0, ptr %4, align 4, !dbg !436, !DIAssignID !438
    #dbg_assign(i32 0, !379, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !438, ptr %4, !DIExpression(), !388)
  store i32 512, ptr %6, align 4, !dbg !439, !DIAssignID !440
    #dbg_assign(i32 512, !379, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !440, ptr %6, !DIExpression(), !388)
  store i32 32, ptr %7, align 4, !dbg !441, !DIAssignID !442
    #dbg_assign(i32 32, !379, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !442, ptr %7, !DIExpression(), !388)
  store i32 64, ptr %8, align 4, !dbg !443, !DIAssignID !444
    #dbg_assign(i32 64, !379, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !444, ptr %8, !DIExpression(), !388)
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef 3) #7, !dbg !405
    #dbg_assign(i1 poison, !406, !DIExpression(), !386, ptr %3, !DIExpression(), !415)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !417
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.4, ptr noundef nonnull %3) #7, !dbg !418
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %3, ptr noundef nonnull %4) #7, !dbg !419
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !420
    #dbg_assign(i1 poison, !406, !DIExpression(), !385, ptr %2, !DIExpression(), !421)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !423
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef nonnull %5, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #7, !dbg !424
  call void @Flash_ClipSetUv(ptr noundef %0, ptr noundef nonnull %2, ptr noundef nonnull %4) #7, !dbg !425
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !426
    #dbg_value(i32 3, !384, !DIExpression(), !388)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !445
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !445
  ret void, !dbg !446
}

; Function Attrs: noimplicitfloat
declare !dbg !447 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_LightPlate(ptr noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !451 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !459
  %4 = alloca [256 x i8], align 16, !DIAssignID !460
    #dbg_assign(i1 poison, !457, !DIExpression(), !460, ptr %4, !DIExpression(), !461)
    #dbg_value(ptr %0, !455, !DIExpression(), !461)
    #dbg_value(i32 %1, !456, !DIExpression(), !461)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !462
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !463
    #dbg_value(ptr addrspace(271) poison, !458, !DIExpression(), !461)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !464
  %7 = load i32, ptr %6, align 4, !dbg !464
    #dbg_value(i32 %7, !227, !DIExpression(), !465)
    #dbg_value(i32 0, !228, !DIExpression(), !465)
    #dbg_value(i32 2, !229, !DIExpression(), !465)
  %8 = icmp slt i32 %7, 0, !dbg !467
  %9 = icmp sgt i32 %7, 2, !dbg !468
  %10 = select i1 %9, i32 0, i32 %7, !dbg !468
  %11 = select i1 %8, i32 2, i32 %10, !dbg !468
    #dbg_value(i32 %11, !227, !DIExpression(), !465)
  store i32 %11, ptr %6, align 4, !dbg !469
  %12 = add nsw i32 %11, 1, !dbg !470
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.3, i32 noundef %12) #7, !dbg !471
    #dbg_assign(i1 poison, !472, !DIExpression(), !459, ptr %3, !DIExpression(), !480)
    #dbg_value(ptr %5, !477, !DIExpression(), !480)
    #dbg_value(ptr %4, !478, !DIExpression(), !480)
    #dbg_value(i32 %1, !479, !DIExpression(), !480)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !482
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #7, !dbg !483
  %14 = icmp eq i32 %1, 0, !dbg !484
  %15 = select i1 %14, ptr @.str.20, ptr @.str.19
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %15) #7, !dbg !486
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !487
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !488
  ret void, !dbg !489
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_ResetBlink(ptr noundef writeonly captures(none) initializes((112, 116)) %0) local_unnamed_addr #1 !dbg !490 {
    #dbg_value(ptr %0, !495, !DIExpression(), !496)
  %2 = tail call i32 @Rand_Range(i32 noundef 32) #7, !dbg !497
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !498
  store i32 %2, ptr %3, align 4, !dbg !499
  ret void, !dbg !500
}

; Function Attrs: noimplicitfloat
declare !dbg !501 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_Start(ptr noundef writeonly captures(none) initializes((120, 124), (200, 204), (208, 220)) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !504 {
    #dbg_value(ptr %0, !506, !DIExpression(), !508)
    #dbg_value(i32 %1, !507, !DIExpression(), !508)
    #dbg_value(ptr %0, !495, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !509)
  %3 = tail call i32 @Rand_Range(i32 noundef 32) #7, !dbg !511
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !512
  store i32 %3, ptr %4, align 4, !dbg !513
  %5 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !514
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4616, !dbg !516
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !516
  %8 = and i32 %7, 1, !dbg !517
  %9 = icmp eq i32 %8, 0, !dbg !518
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !519
  br i1 %9, label %11, label %14, !dbg !520

11:                                               ; preds = %2
  store i32 0, ptr %10, align 4, !dbg !521
  %12 = load i32, ptr addrspace(271) %6, align 4, !dbg !523
  %13 = or i32 %12, 1, !dbg !524
  store i32 %13, ptr addrspace(271) %6, align 4, !dbg !525
  br label %15, !dbg !526

14:                                               ; preds = %2
  store i32 5, ptr %10, align 4, !dbg !527
  br label %15

15:                                               ; preds = %14, %11
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !529
  store i32 %1, ptr %16, align 4, !dbg !530
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !531
  store i32 30, ptr %17, align 4, !dbg !532
  %18 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !533
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1684, !dbg !534
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !535
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !536
  store i32 %20, ptr %21, align 4, !dbg !537
  switch i32 %20, label %29 [
    i32 -1, label %22
    i32 0, label %23
    i32 1, label %25
    i32 2, label %27
  ], !dbg !538

22:                                               ; preds = %15
  store i32 0, ptr %21, align 4, !dbg !539
  br label %29, !dbg !541

23:                                               ; preds = %15
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !542
  store i32 11, ptr %24, align 4, !dbg !543
  br label %29, !dbg !544

25:                                               ; preds = %15
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !545
  store i32 22, ptr %26, align 4, !dbg !546
  br label %29, !dbg !547

27:                                               ; preds = %15
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !548
  store i32 15, ptr %28, align 4, !dbg !549
  br label %29, !dbg !550

29:                                               ; preds = %15, %27, %25, %23, %22
  ret void, !dbg !551
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_Update(ptr noundef %0) local_unnamed_addr #1 !dbg !552 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !555
  %3 = alloca [256 x i8], align 16, !DIAssignID !556
    #dbg_value(ptr %0, !554, !DIExpression(), !557)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !558
  tail call void @Flash_Advance(ptr noundef nonnull %4) #7, !dbg !559
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !560
  %6 = load i32, ptr %5, align 4, !dbg !560
  %7 = and i32 %6, 4, !dbg !562
  %8 = icmp eq i32 %7, 0, !dbg !563
  br i1 %8, label %9, label %39, !dbg !564

9:                                                ; preds = %1
  %10 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !565
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 1680, !dbg !567
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !567
    #dbg_value(ptr %0, !506, !DIExpression(), !568)
    #dbg_value(i32 %12, !507, !DIExpression(), !568)
    #dbg_value(ptr %0, !495, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !570)
  %13 = tail call i32 @Rand_Range(i32 noundef 32) #7, !dbg !572
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !573
  store i32 %13, ptr %14, align 4, !dbg !574
  %15 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !575
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4616, !dbg !576
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !576
  %18 = and i32 %17, 1, !dbg !577
  %19 = icmp eq i32 %18, 0, !dbg !578
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !579
  br i1 %19, label %21, label %24, !dbg !580

21:                                               ; preds = %9
  store i32 0, ptr %20, align 4, !dbg !581
  %22 = load i32, ptr addrspace(271) %16, align 4, !dbg !582
  %23 = or i32 %22, 1, !dbg !583
  store i32 %23, ptr addrspace(271) %16, align 4, !dbg !584
  br label %25, !dbg !585

24:                                               ; preds = %9
  store i32 5, ptr %20, align 4, !dbg !586
  br label %25

25:                                               ; preds = %24, %21
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !587
  store i32 %12, ptr %26, align 4, !dbg !588
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !589
  store i32 30, ptr %27, align 4, !dbg !590
  %28 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !591
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 1684, !dbg !592
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !593
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !594
  store i32 %30, ptr %31, align 4, !dbg !595
  switch i32 %30, label %36 [
    i32 -1, label %32
    i32 0, label %33
    i32 1, label %34
    i32 2, label %35
  ], !dbg !596

32:                                               ; preds = %25
  store i32 0, ptr %31, align 4, !dbg !597
  br label %36, !dbg !598

33:                                               ; preds = %25
  store i32 11, ptr %20, align 4, !dbg !599
  br label %36, !dbg !600

34:                                               ; preds = %25
  store i32 22, ptr %20, align 4, !dbg !601
  br label %36, !dbg !602

35:                                               ; preds = %25
  store i32 15, ptr %20, align 4, !dbg !603
  br label %36, !dbg !604

36:                                               ; preds = %25, %32, %33, %34, %35
  %37 = load i32, ptr %5, align 4, !dbg !605
  %38 = or i32 %37, 4, !dbg !606
  store i32 %38, ptr %5, align 4, !dbg !607
  br label %39, !dbg !608

39:                                               ; preds = %36, %1
  %40 = phi i32 [ %38, %36 ], [ %6, %1 ], !dbg !609
  %41 = and i32 %40, 8, !dbg !611
  %42 = icmp eq i32 %41, 0, !dbg !612
  br i1 %42, label %43, label %64, !dbg !613

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !614
  %45 = load i32, ptr %44, align 4, !dbg !614
  %46 = and i32 %45, 2, !dbg !617
  %47 = icmp eq i32 %46, 0, !dbg !618
  br i1 %47, label %64, label %48, !dbg !619

48:                                               ; preds = %43
    #dbg_assign(i1 poison, !457, !DIExpression(), !556, ptr %3, !DIExpression(), !620)
    #dbg_value(ptr %0, !455, !DIExpression(), !620)
    #dbg_value(i32 1, !456, !DIExpression(), !620)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !623
    #dbg_value(ptr addrspace(271) poison, !458, !DIExpression(), !620)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !624
  %50 = load i32, ptr %49, align 4, !dbg !624
    #dbg_value(i32 %50, !227, !DIExpression(), !625)
    #dbg_value(i32 0, !228, !DIExpression(), !625)
    #dbg_value(i32 2, !229, !DIExpression(), !625)
  %51 = icmp slt i32 %50, 0, !dbg !627
  %52 = icmp sgt i32 %50, 2, !dbg !628
  %53 = select i1 %52, i32 0, i32 %50, !dbg !628
  %54 = select i1 %51, i32 2, i32 %53, !dbg !628
    #dbg_value(i32 %54, !227, !DIExpression(), !625)
  store i32 %54, ptr %49, align 4, !dbg !629
  %55 = add nsw i32 %54, 1, !dbg !630
  %56 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %55) #7, !dbg !631
    #dbg_assign(i1 poison, !472, !DIExpression(), !555, ptr %2, !DIExpression(), !632)
    #dbg_value(ptr %4, !477, !DIExpression(), !632)
    #dbg_value(ptr %3, !478, !DIExpression(), !632)
    #dbg_value(i32 1, !479, !DIExpression(), !632)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !634
  call void @Flash_FindLabel(ptr noundef nonnull %4, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #7, !dbg !635
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %4, ptr noundef nonnull %2, ptr noundef nonnull @.str.19) #7, !dbg !636
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !637
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !638
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !639
  %58 = load i32, ptr %57, align 4, !dbg !639
    #dbg_value(ptr %0, !640, !DIExpression(), !644)
    #dbg_value(i32 %58, !643, !DIExpression(), !644)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !646
  %60 = load ptr addrspace(271), ptr %59, align 4, !dbg !646
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !647
  call void @Voice_PlayWithSubtitle(ptr noundef %61, i32 noundef 33688, i32 noundef %58) #7, !dbg !648
  store i32 %58, ptr %57, align 4, !dbg !649
  %62 = load i32, ptr %5, align 4, !dbg !650
  %63 = or i32 %62, 8, !dbg !651
  store i32 %63, ptr %5, align 4, !dbg !652
  br label %64, !dbg !653

64:                                               ; preds = %43, %48, %39
  %65 = phi i32 [ %40, %43 ], [ %63, %48 ], [ %40, %39 ], !dbg !654
  %66 = and i32 %65, 16, !dbg !656
  %67 = icmp eq i32 %66, 0, !dbg !657
  br i1 %67, label %68, label %73, !dbg !658

68:                                               ; preds = %64
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !659
  %70 = load i32, ptr %69, align 4, !dbg !659
  switch i32 %70, label %73 [
    i32 11, label %71
    i32 15, label %71
    i32 22, label %71
  ], !dbg !662

71:                                               ; preds = %68, %68, %68
  %72 = or disjoint i32 %65, 16, !dbg !663
  store i32 %72, ptr %5, align 4, !dbg !665
  br label %73, !dbg !666

73:                                               ; preds = %68, %71, %64
  ret void, !dbg !667
}

; Function Attrs: noimplicitfloat
declare !dbg !668 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_Init(ptr noundef initializes((0, 8), (52, 120)) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !669 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !687
    #dbg_assign(i1 poison, !673, !DIExpression(), !687, ptr %3, !DIExpression(), !688)
    #dbg_value(ptr %0, !671, !DIExpression(), !688)
    #dbg_value(i32 %1, !672, !DIExpression(), !688)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !689
    #dbg_assign(ptr addrspace(271) null, !673, !DIExpression(), !690, ptr %3, !DIExpression(), !688)
  %4 = load ptr addrspace(271), ptr @gMenuArc8, align 4, !dbg !691
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %1, !dbg !692
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !692
  %7 = and i32 %6, -4, !dbg !693
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 %7, !dbg !694
  store ptr addrspace(271) %8, ptr %0, align 4, !dbg !695
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !696
  %10 = tail call ptr @Sprite_Unpack(ptr noundef %9, ptr noundef null, ptr noundef null) #7, !dbg !697
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !698
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !699
  store ptr addrspace(271) %11, ptr %12, align 4, !dbg !700
    #dbg_value(ptr %0, !701, !DIExpression(), !708)
    #dbg_value(i32 6, !706, !DIExpression(), !708)
    #dbg_value(ptr poison, !707, !DIExpression(), !708)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !710
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !710
  %15 = and i32 %14, -4, !dbg !711
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 %15, !dbg !712
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !713
  store ptr addrspace(271) %16, ptr %3, align 4, !dbg !714, !DIAssignID !715
    #dbg_assign(ptr addrspace(271) %16, !673, !DIExpression(), !715, ptr %3, !DIExpression(), !688)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %17, ptr noundef %17) #7, !dbg !716
  %18 = load ptr addrspace(271), ptr %3, align 4, !dbg !717
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !718
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !719
  store ptr addrspace(271) %18, ptr %20, align 4, !dbg !720
    #dbg_value(ptr %0, !701, !DIExpression(), !721)
    #dbg_value(i32 11, !706, !DIExpression(), !721)
    #dbg_value(ptr poison, !707, !DIExpression(), !721)
  %21 = load ptr addrspace(271), ptr %12, align 4, !dbg !723
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !724
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !724
  %24 = and i32 %23, -4, !dbg !725
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !726
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !727
  store ptr addrspace(271) %25, ptr %3, align 4, !dbg !728, !DIAssignID !729
    #dbg_assign(ptr addrspace(271) %25, !673, !DIExpression(), !729, ptr %3, !DIExpression(), !688)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %26, ptr noundef %26) #7, !dbg !730
  %27 = load ptr addrspace(271), ptr %3, align 4, !dbg !731
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !732
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !732
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !733
  store ptr addrspace(271) %29, ptr %30, align 4, !dbg !734
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 64, !dbg !735
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !736
  store ptr addrspace(271) %31, ptr %32, align 4, !dbg !737
  %33 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !738
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 128, !dbg !739
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !740
  store ptr addrspace(271) %34, ptr %35, align 4, !dbg !741
  %36 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !742
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 192, !dbg !743
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !744
  store ptr addrspace(271) %37, ptr %38, align 4, !dbg !745
  %39 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !746
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 256, !dbg !747
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !748
  store ptr addrspace(271) %40, ptr %41, align 4, !dbg !749
  %42 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !750
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 320, !dbg !751
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !752
  store ptr addrspace(271) %43, ptr %44, align 4, !dbg !753
  %45 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !754
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 384, !dbg !755
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !756
  store ptr addrspace(271) %46, ptr %47, align 4, !dbg !757
    #dbg_value(ptr %0, !701, !DIExpression(), !758)
    #dbg_value(i32 7, !706, !DIExpression(), !758)
    #dbg_value(ptr poison, !707, !DIExpression(), !758)
  %48 = load ptr addrspace(271), ptr %12, align 4, !dbg !760
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 28, !dbg !761
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !761
  %51 = and i32 %50, -4, !dbg !762
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 %51, !dbg !763
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !764
  store ptr addrspace(271) %52, ptr %3, align 4, !dbg !765, !DIAssignID !766
    #dbg_assign(ptr addrspace(271) %52, !673, !DIExpression(), !766, ptr %3, !DIExpression(), !688)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %53, ptr noundef %53) #7, !dbg !767
  %54 = load ptr addrspace(271), ptr %3, align 4, !dbg !768
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 16, !dbg !769
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !769
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !770
  store ptr addrspace(271) %56, ptr %57, align 4, !dbg !771
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 64, !dbg !772
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !773
  store ptr addrspace(271) %58, ptr %59, align 4, !dbg !774
  %60 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !775
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 192, !dbg !776
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !777
  store ptr addrspace(271) %61, ptr %62, align 4, !dbg !778
    #dbg_value(ptr %0, !701, !DIExpression(), !779)
    #dbg_value(i32 10, !706, !DIExpression(), !779)
    #dbg_value(ptr poison, !707, !DIExpression(), !779)
  %63 = load ptr addrspace(271), ptr %12, align 4, !dbg !781
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 40, !dbg !782
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !782
  %66 = and i32 %65, -4, !dbg !783
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 %66, !dbg !784
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !785
  store ptr addrspace(271) %67, ptr %3, align 4, !dbg !786, !DIAssignID !787
    #dbg_assign(ptr addrspace(271) %67, !673, !DIExpression(), !787, ptr %3, !DIExpression(), !688)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %68, ptr noundef %68) #7, !dbg !788
  %69 = load ptr addrspace(271), ptr %3, align 4, !dbg !789
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !790
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !790
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !791
  store ptr addrspace(271) %71, ptr %72, align 4, !dbg !792
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 64, !dbg !793
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !794
  store ptr addrspace(271) %73, ptr %74, align 4, !dbg !795
  %75 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !796
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 128, !dbg !797
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !798
  store ptr addrspace(271) %76, ptr %77, align 4, !dbg !799
  %78 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !800
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 192, !dbg !801
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !802
  store ptr addrspace(271) %79, ptr %80, align 4, !dbg !803
    #dbg_value(ptr %0, !701, !DIExpression(), !804)
    #dbg_value(i32 8, !706, !DIExpression(), !804)
    #dbg_value(ptr poison, !707, !DIExpression(), !804)
  %81 = load ptr addrspace(271), ptr %12, align 4, !dbg !806
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 32, !dbg !807
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !807
  %84 = and i32 %83, -4, !dbg !808
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 %84, !dbg !809
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !810
  store ptr addrspace(271) %85, ptr %3, align 4, !dbg !811, !DIAssignID !812
    #dbg_assign(ptr addrspace(271) %85, !673, !DIExpression(), !812, ptr %3, !DIExpression(), !688)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %86, ptr noundef %86) #7, !dbg !813
  %87 = load ptr addrspace(271), ptr %3, align 4, !dbg !814
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 16, !dbg !815
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !815
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !816
  store ptr addrspace(271) %89, ptr %90, align 4, !dbg !817
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 64, !dbg !818
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !819
  store ptr addrspace(271) %91, ptr %92, align 4, !dbg !820
    #dbg_value(ptr %30, !674, !DIExpression(), !821)
    #dbg_value(ptr %0, !701, !DIExpression(), !822)
    #dbg_value(i32 5, !706, !DIExpression(), !822)
    #dbg_value(ptr poison, !707, !DIExpression(), !822)
  %93 = load ptr addrspace(271), ptr %12, align 4, !dbg !824
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 20, !dbg !825
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !825
  %96 = and i32 %95, -4, !dbg !826
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 %96, !dbg !827
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !828
    #dbg_value(ptr %98, !677, !DIExpression(), !821)
    #dbg_value(ptr %19, !679, !DIExpression(), !821)
  call void @Flash_Create(ptr noundef nonnull %19, ptr noundef %98, ptr noundef nonnull %30) #7, !dbg !829
  call void @Flash_Play(ptr noundef nonnull %19, i32 noundef 1) #7, !dbg !830
    #dbg_value(ptr %0, !701, !DIExpression(), !831)
    #dbg_value(i32 1, !706, !DIExpression(), !831)
    #dbg_value(ptr poison, !707, !DIExpression(), !831)
  %99 = load ptr addrspace(271), ptr %12, align 4, !dbg !833
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 4, !dbg !834
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !834
  %102 = and i32 %101, -4, !dbg !835
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 %102, !dbg !836
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !837
  store ptr addrspace(271) %103, ptr %104, align 4, !dbg !838
    #dbg_value(ptr %0, !701, !DIExpression(), !839)
    #dbg_value(i32 9, !706, !DIExpression(), !839)
    #dbg_value(ptr poison, !707, !DIExpression(), !839)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 36, !dbg !841
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !841
  %107 = and i32 %106, -4, !dbg !842
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 %107, !dbg !843
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !844
  store ptr addrspace(271) %108, ptr %3, align 4, !dbg !845, !DIAssignID !846
    #dbg_assign(ptr addrspace(271) %108, !673, !DIExpression(), !846, ptr %3, !DIExpression(), !688)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %109, ptr noundef %109) #7, !dbg !847
  %110 = load ptr addrspace(271), ptr %3, align 4, !dbg !848
    #dbg_value(ptr addrspace(271) %110, !680, !DIExpression(), !849)
    #dbg_value(ptr %0, !701, !DIExpression(), !850)
    #dbg_value(i32 3, !706, !DIExpression(), !850)
    #dbg_value(ptr poison, !707, !DIExpression(), !850)
  %111 = load ptr addrspace(271), ptr %12, align 4, !dbg !852
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 12, !dbg !853
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !853
  %114 = and i32 %113, -4, !dbg !854
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 %114, !dbg !855
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !856
    #dbg_value(ptr %116, !682, !DIExpression(), !849)
  %117 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !857
  call void @IconWin_Init(ptr noundef %116, ptr noundef %117) #7, !dbg !858
  call void @IconWin_Open() #7, !dbg !859
    #dbg_value(ptr %0, !701, !DIExpression(), !860)
    #dbg_value(i32 4, !706, !DIExpression(), !860)
    #dbg_value(ptr poison, !707, !DIExpression(), !860)
  %118 = load ptr addrspace(271), ptr %12, align 4, !dbg !862
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 16, !dbg !863
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !863
  %121 = and i32 %120, -4, !dbg !864
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 %121, !dbg !865
  %123 = addrspacecast ptr addrspace(271) %122 to ptr, !dbg !866
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !867
  store ptr addrspace(271) %122, ptr %124, align 4, !dbg !868
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !869
  %126 = ptrtoint ptr %125 to i64, !dbg !870
  %127 = trunc i64 %126 to i32, !dbg !870
    #dbg_value(i32 %127, !683, !DIExpression(), !871)
    #dbg_value(ptr addrspace(271) %122, !685, !DIExpression(), !871)
    #dbg_value(ptr %0, !701, !DIExpression(), !872)
    #dbg_value(i32 2, !706, !DIExpression(), !872)
    #dbg_value(ptr poison, !707, !DIExpression(), !872)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 8, !dbg !874
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !874
  %130 = and i32 %129, -4, !dbg !875
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 %130, !dbg !876
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !877
    #dbg_value(ptr %132, !686, !DIExpression(), !871)
  call void @MsgWin_Init(ptr noundef %132, ptr noundef %123, i32 noundef 0, i32 noundef %127) #7, !dbg !878
  call void @MsgWin_Open() #7, !dbg !879
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !880
  store i32 -1, ptr %133, align 4, !dbg !881
    #dbg_value(ptr %0, !701, !DIExpression(), !882)
    #dbg_value(i32 12, !706, !DIExpression(), !882)
    #dbg_value(ptr poison, !707, !DIExpression(), !882)
  %134 = load ptr addrspace(271), ptr %12, align 4, !dbg !884
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 48, !dbg !885
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !885
  %137 = and i32 %136, -4, !dbg !886
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 %137, !dbg !887
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !888
  call void @DcSave_Init(ptr noundef %139) #7, !dbg !889
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !890
  ret void, !dbg !891
}

; Function Attrs: noimplicitfloat
declare !dbg !892 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !896 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !899 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !902 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !905 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !908 dso_local void @IconWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !911 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !914 dso_local void @MsgWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !915 dso_local void @DcSave_Init(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_Term(ptr noundef %0) local_unnamed_addr #1 !dbg !918 {
    #dbg_value(ptr %0, !920, !DIExpression(), !921)
  tail call void @MsgWin_Term() #7, !dbg !922
  tail call void @IconWin_Term() #7, !dbg !923
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !924
  tail call void @Flash_Destroy(ptr noundef nonnull %2) #7, !dbg !925
  tail call void @DcSave_Term() #7, !dbg !926
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !927
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !927
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !929
  br i1 %5, label %8, label %6, !dbg !930

6:                                                ; preds = %1
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !931
  tail call void @Heap_Free(ptr noundef %7) #7, !dbg !933
  store ptr addrspace(271) null, ptr %3, align 4, !dbg !934
  br label %8, !dbg !935

8:                                                ; preds = %6, %1
  ret void, !dbg !936
}

; Function Attrs: noimplicitfloat
declare !dbg !937 dso_local void @MsgWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !938 dso_local void @IconWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !939 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !940 dso_local void @DcSave_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !941 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_Draw(ptr noundef %0) local_unnamed_addr #1 !dbg !942 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !946
    #dbg_assign(i1 poison, !336, !DIExpression(), !946, ptr %2, !DIExpression(), !947)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !949
    #dbg_value(ptr %0, !944, !DIExpression(), !950)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !951
    #dbg_value(ptr addrspace(271) poison, !945, !DIExpression(), !950)
  tail call void @DcMenu_AnimGuide(ptr noundef %0) #8, !dbg !952
    #dbg_assign(i1 poison, !337, !DIExpression(), !949, ptr %3, !DIExpression(), !947)
    #dbg_value(ptr %0, !335, !DIExpression(), !947)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !953
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !954
    #dbg_value(ptr addrspace(271) poison, !346, !DIExpression(), !947)
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !955
  store i32 0, ptr %5, align 4, !dbg !956, !DIAssignID !957
    #dbg_assign(i32 0, !337, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !957, ptr %5, !DIExpression(), !947)
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !958
  store i32 64, ptr %6, align 4, !dbg !959, !DIAssignID !960
    #dbg_assign(i32 64, !337, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !960, ptr %6, !DIExpression(), !947)
  store i32 0, ptr %3, align 4, !dbg !961, !DIAssignID !962
    #dbg_assign(i32 0, !337, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !962, ptr %3, !DIExpression(), !947)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !963
  store i32 64, ptr %7, align 4, !dbg !964, !DIAssignID !965
    #dbg_assign(i32 64, !337, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !965, ptr %7, !DIExpression(), !947)
  call void @Flash_FindLabel(ptr noundef nonnull %4, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #7, !dbg !966
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !967
  call void @FlashAnim_Scroll(ptr noundef nonnull %4, ptr noundef nonnull %2, ptr noundef nonnull %3, ptr noundef nonnull %8, ptr noundef null, float noundef 0xBFC3813800000000, float noundef 0.000000e+00) #7, !dbg !968
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !969
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !969
  call void @DcMenu_DrawPlates(ptr noundef nonnull %4) #8, !dbg !970
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !971
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !971
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !972
  call void @Sprite_DrawPicture(ptr noundef %11, i32 noundef 0, i32 noundef 0, i32 noundef 128) #7, !dbg !973
  call void @IconWin_Draw() #7, !dbg !974
  call void @Flash_Draw(ptr noundef nonnull %4) #7, !dbg !975
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !976
  %13 = load i32, ptr %12, align 4, !dbg !976
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %13) #7, !dbg !977
  call void @DcSave_Update() #7, !dbg !978
  ret void, !dbg !979
}

; Function Attrs: noimplicitfloat
declare !dbg !980 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !983 dso_local void @IconWin_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !984 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !985 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !988 dso_local void @DcSave_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_UpdateVoice(ptr noundef captures(none) %0) local_unnamed_addr #1 !dbg !989 {
    #dbg_value(ptr %0, !991, !DIExpression(), !998)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !999
  %3 = load i32, ptr %2, align 4, !dbg !1000
  switch i32 %3, label %170 [
    i32 0, label %4
    i32 1, label %14
    i32 2, label %24
    i32 3, label %34
    i32 4, label %44
    i32 5, label %54
    i32 6, label %73
    i32 7, label %83
    i32 8, label %93
    i32 9, label %103
    i32 10, label %113
    i32 11, label %127
    i32 22, label %139
    i32 15, label %133
  ], !dbg !1001

4:                                                ; preds = %1
  %5 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1002
  %6 = icmp eq i32 %5, 5, !dbg !1006
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1007
  %8 = and i32 %7, 512, !dbg !1010
  %9 = icmp eq i32 %8, 0, !dbg !1010
  br i1 %6, label %11, label %10, !dbg !1011

10:                                               ; preds = %4
  br i1 %9, label %170, label %12, !dbg !1012

11:                                               ; preds = %4
  br i1 %9, label %164, label %12, !dbg !1013

12:                                               ; preds = %10, %11
  %13 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1014
  br label %164, !dbg !1016

14:                                               ; preds = %1
  %15 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1017
  %16 = icmp eq i32 %15, 5, !dbg !1020
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1021
  %18 = and i32 %17, 512, !dbg !1024
  %19 = icmp eq i32 %18, 0, !dbg !1024
  br i1 %16, label %21, label %20, !dbg !1025

20:                                               ; preds = %14
  br i1 %19, label %170, label %22, !dbg !1026

21:                                               ; preds = %14
  br i1 %19, label %164, label %22, !dbg !1027

22:                                               ; preds = %20, %21
  %23 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1028
  br label %164, !dbg !1030

24:                                               ; preds = %1
  %25 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1031
  %26 = icmp eq i32 %25, 5, !dbg !1034
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1035
  %28 = and i32 %27, 512, !dbg !1038
  %29 = icmp eq i32 %28, 0, !dbg !1038
  br i1 %26, label %31, label %30, !dbg !1039

30:                                               ; preds = %24
  br i1 %29, label %170, label %32, !dbg !1040

31:                                               ; preds = %24
  br i1 %29, label %164, label %32, !dbg !1041

32:                                               ; preds = %30, %31
  %33 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1042
  br label %164, !dbg !1044

34:                                               ; preds = %1
  %35 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1045
  %36 = icmp eq i32 %35, 5, !dbg !1048
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1049
  %38 = and i32 %37, 512, !dbg !1052
  %39 = icmp eq i32 %38, 0, !dbg !1052
  br i1 %36, label %41, label %40, !dbg !1053

40:                                               ; preds = %34
  br i1 %39, label %170, label %42, !dbg !1054

41:                                               ; preds = %34
  br i1 %39, label %164, label %42, !dbg !1055

42:                                               ; preds = %40, %41
  %43 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1056
  br label %164, !dbg !1058

44:                                               ; preds = %1
  %45 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1059
  %46 = icmp eq i32 %45, 5, !dbg !1062
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1063
  %48 = and i32 %47, 512, !dbg !1066
  %49 = icmp eq i32 %48, 0, !dbg !1066
  br i1 %46, label %51, label %50, !dbg !1067

50:                                               ; preds = %44
  br i1 %49, label %170, label %52, !dbg !1068

51:                                               ; preds = %44
  br i1 %49, label %164, label %52, !dbg !1069

52:                                               ; preds = %50, %51
  %53 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1070
  br label %164, !dbg !1072

54:                                               ; preds = %1
  %55 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1073
  %56 = icmp eq i32 %55, 5, !dbg !1075
  %57 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1076
  %58 = and i32 %57, 512, !dbg !1078
  %59 = icmp eq i32 %58, 0, !dbg !1078
  br i1 %56, label %61, label %60, !dbg !1079

60:                                               ; preds = %54
  br i1 %59, label %170, label %62, !dbg !1080

61:                                               ; preds = %54
  br i1 %59, label %64, label %62, !dbg !1081

62:                                               ; preds = %60, %61
  %63 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1082
  br label %64, !dbg !1084

64:                                               ; preds = %62, %61
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1085
  %66 = load i32, ptr %65, align 4, !dbg !1085
  %67 = icmp slt i32 %66, 6, !dbg !1086
  br i1 %67, label %164, label %68, !dbg !1087

68:                                               ; preds = %64
    #dbg_value(i32 %66, !992, !DIExpression(DW_OP_constu, 5, DW_OP_minus, DW_OP_stack_value), !1088)
  %69 = tail call i32 @llvm.umin.i32(i32 %66, i32 8), !dbg !1089
    #dbg_value(i32 %69, !992, !DIExpression(DW_OP_constu, 5, DW_OP_minus, DW_OP_stack_value), !1088)
  %70 = add nsw i32 %69, -4, !dbg !1091
  %71 = tail call i32 @Rand_Range(i32 noundef %70) #7, !dbg !1092
    #dbg_value(i32 %71, !992, !DIExpression(), !1088)
  %72 = icmp ult i32 %71, 4, !dbg !1093
  br i1 %72, label %145, label %170, !dbg !1093

73:                                               ; preds = %1
  %74 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1094
  %75 = icmp eq i32 %74, 5, !dbg !1097
  %76 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1098
  %77 = and i32 %76, 512, !dbg !1101
  %78 = icmp eq i32 %77, 0, !dbg !1101
  br i1 %75, label %80, label %79, !dbg !1102

79:                                               ; preds = %73
  br i1 %78, label %170, label %81, !dbg !1103

80:                                               ; preds = %73
  br i1 %78, label %164, label %81, !dbg !1104

81:                                               ; preds = %79, %80
  %82 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1105
  br label %164, !dbg !1107

83:                                               ; preds = %1
  %84 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1108
  %85 = icmp eq i32 %84, 5, !dbg !1111
  %86 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1112
  %87 = and i32 %86, 512, !dbg !1115
  %88 = icmp eq i32 %87, 0, !dbg !1115
  br i1 %85, label %90, label %89, !dbg !1116

89:                                               ; preds = %83
  br i1 %88, label %170, label %91, !dbg !1117

90:                                               ; preds = %83
  br i1 %88, label %164, label %91, !dbg !1118

91:                                               ; preds = %89, %90
  %92 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1119
  br label %164, !dbg !1121

93:                                               ; preds = %1
  %94 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1122
  %95 = icmp eq i32 %94, 5, !dbg !1125
  %96 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1126
  %97 = and i32 %96, 512, !dbg !1129
  %98 = icmp eq i32 %97, 0, !dbg !1129
  br i1 %95, label %100, label %99, !dbg !1130

99:                                               ; preds = %93
  br i1 %98, label %170, label %101, !dbg !1131

100:                                              ; preds = %93
  br i1 %98, label %164, label %101, !dbg !1132

101:                                              ; preds = %99, %100
  %102 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1133
  br label %164, !dbg !1135

103:                                              ; preds = %1
  %104 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1136
  %105 = icmp eq i32 %104, 5, !dbg !1139
  %106 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1140
  %107 = and i32 %106, 512, !dbg !1143
  %108 = icmp eq i32 %107, 0, !dbg !1143
  br i1 %105, label %110, label %109, !dbg !1144

109:                                              ; preds = %103
  br i1 %108, label %170, label %111, !dbg !1145

110:                                              ; preds = %103
  br i1 %108, label %164, label %111, !dbg !1146

111:                                              ; preds = %109, %110
  %112 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1147
  br label %164, !dbg !1149

113:                                              ; preds = %1
  %114 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1150
  %115 = icmp eq i32 %114, 5, !dbg !1153
  %116 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1154
  %117 = and i32 %116, 512, !dbg !1157
  %118 = icmp eq i32 %117, 0, !dbg !1157
  br i1 %115, label %120, label %119, !dbg !1158

119:                                              ; preds = %113
  br i1 %118, label %170, label %121, !dbg !1159

120:                                              ; preds = %113
  br i1 %118, label %123, label %121, !dbg !1160

121:                                              ; preds = %119, %120
  %122 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1161
  br label %123, !dbg !1163

123:                                              ; preds = %121, %120
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1164
  %125 = load i32, ptr %124, align 4, !dbg !1164
  %126 = icmp ult i32 %125, 3, !dbg !1166
  br i1 %126, label %157, label %170, !dbg !1166

127:                                              ; preds = %1
  %128 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1167
  %129 = icmp eq i32 %128, 5, !dbg !1170
  br i1 %129, label %130, label %170, !dbg !1171

130:                                              ; preds = %127
  %131 = tail call i32 @Rand_Range(i32 noundef 3) #7, !dbg !1172
  %132 = icmp ult i32 %131, 3, !dbg !1174
  br i1 %132, label %148, label %170, !dbg !1174

133:                                              ; preds = %1
  %134 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1175
  %135 = icmp eq i32 %134, 5, !dbg !1178
  br i1 %135, label %136, label %170, !dbg !1179

136:                                              ; preds = %133
  %137 = tail call i32 @Rand_Range(i32 noundef 3) #7, !dbg !1180
  %138 = icmp ult i32 %137, 3, !dbg !1182
  br i1 %138, label %151, label %170, !dbg !1182

139:                                              ; preds = %1
  %140 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1183
  %141 = icmp eq i32 %140, 5, !dbg !1186
  br i1 %141, label %142, label %170, !dbg !1187

142:                                              ; preds = %139
  %143 = tail call i32 @Rand_Range(i32 noundef 3) #7, !dbg !1188
  %144 = icmp ult i32 %143, 3, !dbg !1190
  br i1 %144, label %154, label %170, !dbg !1190

145:                                              ; preds = %68
  %146 = add nuw nsw i32 %71, 6, !dbg !1093
  %147 = add nuw nsw i32 %71, 6, !dbg !1093
  br label %164, !dbg !1093

148:                                              ; preds = %130
  %149 = or disjoint i32 %131, 12, !dbg !1174
  %150 = or disjoint i32 %131, 12, !dbg !1174
  br label %164, !dbg !1174

151:                                              ; preds = %136
  %152 = or disjoint i32 %137, 16, !dbg !1182
  %153 = or disjoint i32 %137, 16, !dbg !1182
  br label %164, !dbg !1182

154:                                              ; preds = %142
  %155 = add nuw nsw i32 %143, 23, !dbg !1190
  %156 = add nuw nsw i32 %143, 23, !dbg !1190
  br label %164, !dbg !1190

157:                                              ; preds = %123
  %158 = zext nneg i32 %125 to i64, !dbg !1166
  %159 = getelementptr inbounds nuw i32, ptr @switch.table.DcMenu_UpdateVoice.30, i64 %158, !dbg !1166
  %160 = load i32, ptr %159, align 4, !dbg !1166
  %161 = zext nneg i32 %125 to i64, !dbg !1166
  %162 = getelementptr inbounds nuw i32, ptr @switch.table.DcMenu_UpdateVoice.30, i64 %161, !dbg !1166
  %163 = load i32, ptr %162, align 4, !dbg !1166
  br label %164, !dbg !1166

164:                                              ; preds = %157, %154, %151, %148, %110, %111, %100, %101, %90, %91, %80, %81, %145, %64, %51, %52, %41, %42, %31, %32, %21, %22, %11, %12
  %165 = phi i32 [ %146, %145 ], [ 6, %64 ], [ 10, %52 ], [ 4, %42 ], [ 2, %22 ], [ 10, %81 ], [ %155, %154 ], [ 10, %91 ], [ 10, %101 ], [ %152, %151 ], [ 10, %111 ], [ %160, %157 ], [ %149, %148 ], [ 1, %12 ], [ 1, %11 ], [ 10, %110 ], [ 10, %100 ], [ 10, %90 ], [ 10, %80 ], [ 3, %32 ], [ 10, %51 ], [ 4, %41 ], [ 3, %31 ], [ 2, %21 ]
  %166 = phi i32 [ %147, %145 ], [ 6, %64 ], [ 10, %52 ], [ 4, %42 ], [ 2, %22 ], [ 10, %81 ], [ %156, %154 ], [ 10, %91 ], [ 10, %101 ], [ %153, %151 ], [ 10, %111 ], [ %163, %157 ], [ %150, %148 ], [ 1, %12 ], [ 1, %11 ], [ 10, %110 ], [ 10, %100 ], [ 10, %90 ], [ 10, %80 ], [ 3, %32 ], [ 10, %51 ], [ 4, %41 ], [ 3, %31 ], [ 2, %21 ]
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1191
  %168 = load ptr addrspace(271), ptr %167, align 4, !dbg !1191
  %169 = addrspacecast ptr addrspace(271) %168 to ptr, !dbg !1193
  tail call void @Voice_PlayWithSubtitle(ptr noundef %169, i32 noundef 33688, i32 noundef %165) #7, !dbg !1194
  store i32 %166, ptr %2, align 4, !dbg !1195
  br label %170, !dbg !1196

170:                                              ; preds = %123, %142, %136, %130, %68, %164, %139, %133, %127, %119, %109, %99, %89, %79, %60, %50, %40, %30, %20, %10, %1
  ret void, !dbg !1196
}

; Function Attrs: noimplicitfloat
declare !dbg !1197 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DcMenu_Input(ptr noundef %0) local_unnamed_addr #1 !dbg !1200 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1203
  %3 = alloca [256 x i8], align 16, !DIAssignID !1204
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1205
  %5 = alloca [256 x i8], align 16, !DIAssignID !1206
    #dbg_value(ptr %0, !1202, !DIExpression(), !1207)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1208
  %7 = load i32, ptr %6, align 4, !dbg !1208
  %8 = and i32 %7, 2, !dbg !1210
  %9 = icmp eq i32 %8, 0, !dbg !1211
  br i1 %9, label %94, label %10, !dbg !1212

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1213
  %12 = load i32, ptr %11, align 4, !dbg !1213
  %13 = and i32 %12, 1, !dbg !1215
  %14 = icmp eq i32 %13, 0, !dbg !1216
  br i1 %14, label %15, label %94, !dbg !1217

15:                                               ; preds = %10
  %16 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1218
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 20, !dbg !1220
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1220
  %19 = and i32 %18, 256, !dbg !1221
  %20 = icmp eq i32 %19, 0, !dbg !1222
  br i1 %20, label %21, label %94, !dbg !1223

21:                                               ; preds = %15
  %22 = tail call i32 @DcSave_GetState() #7, !dbg !1224
  %23 = icmp eq i32 %22, 0, !dbg !1226
  br i1 %23, label %24, label %94, !dbg !1227

24:                                               ; preds = %21
  %25 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1228
  %26 = and i32 %25, 8, !dbg !1230
  %27 = icmp eq i32 %26, 0, !dbg !1231
  br i1 %27, label %56, label %28, !dbg !1232

28:                                               ; preds = %24
    #dbg_assign(i1 poison, !457, !DIExpression(), !1206, ptr %5, !DIExpression(), !1233)
    #dbg_value(ptr %0, !455, !DIExpression(), !1233)
    #dbg_value(i32 0, !456, !DIExpression(), !1233)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1236
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1237
    #dbg_value(ptr addrspace(271) poison, !458, !DIExpression(), !1233)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1238
  %31 = load i32, ptr %30, align 4, !dbg !1238
    #dbg_value(i32 %31, !227, !DIExpression(), !1239)
    #dbg_value(i32 0, !228, !DIExpression(), !1239)
    #dbg_value(i32 2, !229, !DIExpression(), !1239)
  %32 = icmp slt i32 %31, 0, !dbg !1241
  %33 = icmp sgt i32 %31, 2, !dbg !1242
  %34 = select i1 %33, i32 0, i32 %31, !dbg !1242
  %35 = select i1 %32, i32 2, i32 %34, !dbg !1242
    #dbg_value(i32 %35, !227, !DIExpression(), !1239)
  store i32 %35, ptr %30, align 4, !dbg !1243
  %36 = add nsw i32 %35, 1, !dbg !1244
  %37 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef %36) #7, !dbg !1245
    #dbg_assign(i1 poison, !472, !DIExpression(), !1205, ptr %4, !DIExpression(), !1246)
    #dbg_value(ptr %29, !477, !DIExpression(), !1246)
    #dbg_value(ptr %5, !478, !DIExpression(), !1246)
    #dbg_value(i32 0, !479, !DIExpression(), !1246)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1248
  call void @Flash_FindLabel(ptr noundef nonnull %29, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #7, !dbg !1249
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %29, ptr noundef nonnull %4, ptr noundef nonnull @.str.20) #7, !dbg !1250
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1251
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1252
  %38 = load i32, ptr %30, align 4, !dbg !1253
  %39 = add nsw i32 %38, -1, !dbg !1254
    #dbg_assign(i1 poison, !457, !DIExpression(), !1204, ptr %3, !DIExpression(), !1255)
    #dbg_value(ptr %0, !455, !DIExpression(), !1255)
    #dbg_value(i32 1, !456, !DIExpression(), !1255)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1257
    #dbg_value(ptr addrspace(271) poison, !458, !DIExpression(), !1255)
    #dbg_value(i32 %39, !227, !DIExpression(), !1258)
    #dbg_value(i32 0, !228, !DIExpression(), !1258)
    #dbg_value(i32 2, !229, !DIExpression(), !1258)
  %40 = icmp slt i32 %38, 1, !dbg !1260
  %41 = icmp sgt i32 %38, 3, !dbg !1261
  %42 = select i1 %41, i32 0, i32 %39, !dbg !1261
  %43 = select i1 %40, i32 2, i32 %42, !dbg !1261
    #dbg_value(i32 %43, !227, !DIExpression(), !1258)
  store i32 %43, ptr %30, align 4, !dbg !1262
  %44 = add nsw i32 %43, 1, !dbg !1263
  %45 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %44) #7, !dbg !1264
    #dbg_assign(i1 poison, !472, !DIExpression(), !1203, ptr %2, !DIExpression(), !1265)
    #dbg_value(ptr %29, !477, !DIExpression(), !1265)
    #dbg_value(ptr %3, !478, !DIExpression(), !1265)
    #dbg_value(i32 1, !479, !DIExpression(), !1265)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1267
  call void @Flash_FindLabel(ptr noundef nonnull %29, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #7, !dbg !1268
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %29, ptr noundef nonnull %2, ptr noundef nonnull @.str.19) #7, !dbg !1269
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1270
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1271
    #dbg_value(ptr %0, !1272, !DIExpression(), !1275)
  %46 = load i32, ptr %30, align 4, !dbg !1277
    #dbg_value(ptr %0, !640, !DIExpression(), !1279)
    #dbg_value(ptr %0, !640, !DIExpression(), !1283)
    #dbg_value(ptr %0, !640, !DIExpression(), !1286)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1289
  %48 = load ptr addrspace(271), ptr %47, align 4, !dbg !1289
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1291
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1292
  %51 = icmp eq i32 %46, 1, !dbg !1293
  %52 = select i1 %51, i32 22, i32 15, !dbg !1293
  %53 = icmp eq i32 %46, 0, !dbg !1293
  %54 = select i1 %53, i32 11, i32 %52, !dbg !1293
  call void @Voice_PlayWithSubtitle(ptr noundef %49, i32 noundef 33688, i32 noundef %54) #7, !dbg !1294
  store i32 %54, ptr %50, align 4, !dbg !1295
  %55 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #7, !dbg !1296
  br label %93, !dbg !1297

56:                                               ; preds = %24
  %57 = and i32 %25, 4, !dbg !1298
  %58 = icmp eq i32 %57, 0, !dbg !1300
  br i1 %58, label %64, label %59, !dbg !1301

59:                                               ; preds = %56
  tail call void @DcMenu_LightPlate(ptr noundef nonnull %0, i32 noundef 0) #8, !dbg !1302
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1304
  %61 = load i32, ptr %60, align 4, !dbg !1305
  %62 = add nsw i32 %61, 1, !dbg !1306
  store i32 %62, ptr %60, align 4, !dbg !1307
  tail call void @DcMenu_LightPlate(ptr noundef nonnull %0, i32 noundef 1) #8, !dbg !1308
  tail call fastcc void @DcMenu_SayPlate(ptr noundef nonnull %0) #8, !dbg !1309
  %63 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #7, !dbg !1310
  br label %93, !dbg !1311

64:                                               ; preds = %56
  %65 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1312
  %66 = and i32 %65, 512, !dbg !1314
  %67 = icmp eq i32 %66, 0, !dbg !1315
  br i1 %67, label %79, label %68, !dbg !1316

68:                                               ; preds = %64
  tail call fastcc void @DcMenu_FlashPlate(ptr noundef nonnull %0) #8, !dbg !1317
  %69 = load i32, ptr %11, align 4, !dbg !1319
  %70 = or i32 %69, 1, !dbg !1320
  store i32 %70, ptr %11, align 4, !dbg !1321
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1322
  %72 = load i32, ptr %71, align 4, !dbg !1322
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !1324
  %74 = icmp eq i32 %72, 1, !dbg !1325
  %75 = select i1 %74, i32 55, i32 56, !dbg !1325
  %76 = icmp eq i32 %72, 0, !dbg !1325
  %77 = select i1 %76, i32 54, i32 %75, !dbg !1325
  store i32 %77, ptr %73, align 4, !dbg !1324
  %78 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1326
  tail call void @MsgWin_Close() #7, !dbg !1327
  br label %93, !dbg !1328

79:                                               ; preds = %64
  %80 = and i32 %65, 1024, !dbg !1329
  %81 = icmp eq i32 %80, 0, !dbg !1331
  br i1 %81, label %93, label %82, !dbg !1332

82:                                               ; preds = %79
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !1333
  store i32 0, ptr %83, align 4, !dbg !1335
  %84 = load i32, ptr %11, align 4, !dbg !1336
  %85 = or i32 %84, 1, !dbg !1337
  store i32 %85, ptr %11, align 4, !dbg !1338
  %86 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #7, !dbg !1339
  %87 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1340
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 20, !dbg !1342
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !1342
  %90 = and i32 %89, 1, !dbg !1343
  %91 = icmp eq i32 %90, 0, !dbg !1344
  br i1 %91, label %93, label %92, !dbg !1345

92:                                               ; preds = %82
  tail call void @DcSave_Start() #7, !dbg !1346
  br label %93, !dbg !1348

93:                                               ; preds = %59, %79, %92, %82, %68, %28
  call void @DcMenu_UpdateVoice(ptr noundef nonnull %0) #8, !dbg !1349
  br label %94, !dbg !1350

94:                                               ; preds = %21, %15, %10, %1, %93
  ret void, !dbg !1351
}

; Function Attrs: noimplicitfloat
declare !dbg !1352 dso_local i32 @DcSave_GetState() local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc void @DcMenu_SayPlate(ptr noundef captures(none) initializes((208, 212)) %0) unnamed_addr #4 !dbg !1273 {
    #dbg_value(ptr %0, !1272, !DIExpression(), !1353)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1354
  %3 = load i32, ptr %2, align 4, !dbg !1354
    #dbg_value(ptr %0, !640, !DIExpression(), !1355)
    #dbg_value(ptr %0, !640, !DIExpression(), !1357)
    #dbg_value(ptr %0, !640, !DIExpression(), !1359)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !1361
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !1361
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !1363
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !1364
  %8 = icmp eq i32 %3, 1, !dbg !1365
  %9 = select i1 %8, i32 22, i32 15, !dbg !1365
  %10 = icmp eq i32 %3, 0, !dbg !1365
  %11 = select i1 %10, i32 11, i32 %9, !dbg !1365
  tail call void @Voice_PlayWithSubtitle(ptr noundef %6, i32 noundef 33688, i32 noundef %11) #7, !dbg !1366
  store i32 %11, ptr %7, align 4, !dbg !1367
  ret void, !dbg !1368
}

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc void @DcMenu_FlashPlate(ptr noundef %0) unnamed_addr #4 !dbg !1369 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1375
    #dbg_assign(i1 poison, !1372, !DIExpression(), !1375, ptr %2, !DIExpression(), !1376)
  %3 = alloca [256 x i8], align 16, !DIAssignID !1377
    #dbg_assign(i1 poison, !1373, !DIExpression(), !1377, ptr %3, !DIExpression(), !1376)
    #dbg_value(ptr %0, !1371, !DIExpression(), !1376)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1378
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1379
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1380
  %5 = load i32, ptr %4, align 4, !dbg !1380
  %6 = add nsw i32 %5, 1, !dbg !1381
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %6) #7, !dbg !1382
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1383
    #dbg_value(ptr addrspace(271) poison, !1374, !DIExpression(), !1376)
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #7, !dbg !1384
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %8, ptr noundef nonnull %2, ptr noundef nonnull @.str.21) #7, !dbg !1385
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %8, ptr noundef nonnull %2, ptr noundef nonnull @.str.22) #7, !dbg !1386
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1387
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1387
  ret void, !dbg !1388
}

; Function Attrs: noimplicitfloat
declare !dbg !1389 dso_local void @MsgWin_Close() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1390 dso_local void @DcSave_Start() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @DcMenu_CheckLeave(ptr noundef %0) local_unnamed_addr #1 !dbg !1391 {
    #dbg_value(ptr %0, !1395, !DIExpression(), !1396)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1397
  %3 = load i32, ptr %2, align 4, !dbg !1397
  %4 = and i32 %3, 1, !dbg !1399
  %5 = icmp eq i32 %4, 0, !dbg !1400
  br i1 %5, label %33, label %6, !dbg !1401

6:                                                ; preds = %1
  %7 = and i32 %3, 2, !dbg !1402
  %8 = icmp eq i32 %7, 0, !dbg !1405
  br i1 %8, label %9, label %21, !dbg !1406

9:                                                ; preds = %6
  %10 = tail call i32 @DcSave_IsDone() #7, !dbg !1407
  %11 = icmp eq i32 %10, 0, !dbg !1410
  br i1 %11, label %21, label %12, !dbg !1411

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !1412
  %14 = load i32, ptr %13, align 4, !dbg !1412
  %15 = icmp eq i32 %14, 0, !dbg !1415
  br i1 %15, label %16, label %17, !dbg !1416

16:                                               ; preds = %12
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !1417
  br label %17, !dbg !1419

17:                                               ; preds = %16, %12
  %18 = load i32, ptr %2, align 4, !dbg !1420
  %19 = or i32 %18, 2, !dbg !1421
  store i32 %19, ptr %2, align 4, !dbg !1422
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1423
  tail call void @Flash_GotoLabel(ptr noundef nonnull %20, ptr noundef nonnull @.str.18, i32 noundef 1) #7, !dbg !1424
  tail call void @IconWin_Close() #7, !dbg !1425
  tail call void @MsgWin_Close() #7, !dbg !1426
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !1427
  br label %21, !dbg !1428

21:                                               ; preds = %9, %17, %6
  %22 = tail call i32 @DcSave_IsStarted() #7, !dbg !1429
  %23 = icmp eq i32 %22, 0, !dbg !1431
  br i1 %23, label %25, label %24, !dbg !1432

24:                                               ; preds = %21
  tail call void @Voice_FadeOutStep(i32 noundef 0) #7, !dbg !1433
  br label %25, !dbg !1435

25:                                               ; preds = %24, %21
  %26 = load i32, ptr %2, align 4, !dbg !1436
  %27 = and i32 %26, 2, !dbg !1438
  %28 = icmp eq i32 %27, 0, !dbg !1439
  br i1 %28, label %33, label %29, !dbg !1440

29:                                               ; preds = %25
  %30 = tail call i32 @ColorFade_IsFadingOut() #7, !dbg !1441
  %31 = icmp eq i32 %30, 0, !dbg !1444
  br i1 %31, label %33, label %32, !dbg !1445

32:                                               ; preds = %29
  tail call void @Voice_FadeOutStep(i32 noundef 0) #7, !dbg !1446
  tail call void @Bgm_FadeOutStep() #7, !dbg !1448
  br label %33, !dbg !1449

33:                                               ; preds = %1, %32, %25, %29
  %34 = phi i32 [ 0, %25 ], [ 1, %29 ], [ 0, %32 ], [ 0, %1 ], !dbg !1396
  ret i32 %34, !dbg !1450
}

; Function Attrs: noimplicitfloat
declare !dbg !1451 dso_local i32 @DcSave_IsDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1452 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1455 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1456 dso_local void @IconWin_Close() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1457 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1460 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1461 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 57) i32 @DcMenu_Run(i32 noundef %0) local_unnamed_addr #1 !dbg !1462 {
    #dbg_value(i32 %0, !1464, !DIExpression(), !1465)
    #dbg_value(ptr poison, !701, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1466)
    #dbg_value(ptr poison, !701, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1466)
    #dbg_value(ptr poison, !1500, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1515)
    #dbg_value(ptr poison, !1500, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1515)
    #dbg_value(ptr poison, !1524, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1543)
    #dbg_value(ptr poison, !1524, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1543)
    #dbg_value(i32 %0, !1470, !DIExpression(), !1544)
    #dbg_value(ptr addrspace(271) null, !1471, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1544)
    #dbg_value(ptr addrspace(271) null, !1471, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1544)
    #dbg_assign(i8 0, !1471, !DIExpression(DW_OP_LLVM_fragment, 64, 1728), !1545, ptr poison, !DIExpression(), !1544)
  %2 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1546
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1684, !dbg !1547
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1548
    #dbg_value(i32 %4, !1472, !DIExpression(), !1544)
    #dbg_value(i32 -1, !1473, !DIExpression(), !1544)
    #dbg_value(i32 0, !1474, !DIExpression(), !1544)
    #dbg_value(i32 0, !1475, !DIExpression(), !1544)
  %5 = icmp ugt i32 %4, 1, !dbg !1549
  %6 = select i1 %5, i32 0, i32 %4, !dbg !1549
    #dbg_value(i32 %6, !1472, !DIExpression(), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1544)
  %7 = tail call i32 @Port_WishCodeMask() #7, !dbg !1551
    #dbg_value(i32 %7, !1476, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1544)
  %8 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.23, i32 noundef 0) #7, !dbg !1552
  %9 = and i32 %8, 15, !dbg !1553
    #dbg_value(i32 %9, !1476, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1544)
  %10 = load ptr addrspace(271), ptr @gMenuArc8, align 4, !dbg !1554
  %11 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %0, !dbg !1555
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1555
  %13 = and i32 %12, -4, !dbg !1556
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 %13, !dbg !1557
    #dbg_value(ptr addrspace(271) %14, !1471, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1544)
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1558
  %16 = tail call ptr @Sprite_Unpack(ptr noundef %15, ptr noundef null, ptr noundef null) #7, !dbg !1559
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1560
    #dbg_value(ptr addrspace(271) %17, !1471, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1544)
    #dbg_value(ptr undef, !701, !DIExpression(), !1466)
    #dbg_value(i32 12, !706, !DIExpression(), !1466)
    #dbg_value(ptr poison, !707, !DIExpression(), !1466)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !1561
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1561
  %20 = and i32 %19, -4, !dbg !1562
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %20, !dbg !1563
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1564
  tail call void @DcSave_Init(ptr noundef %22) #7, !dbg !1565
  tail call void @Port_RefBegin() #7, !dbg !1566
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 12) #7, !dbg !1567
  %23 = icmp eq i32 %7, 0
  %24 = select i1 %23, i32 2, i32 3
  br label %25, !dbg !1568

25:                                               ; preds = %332, %1
  %26 = phi i32 [ 0, %1 ], [ %333, %332 ]
  %27 = phi i32 [ 0, %1 ], [ %334, %332 ]
  %28 = phi i32 [ %9, %1 ], [ %335, %332 ]
  %29 = phi i32 [ 0, %1 ], [ %336, %332 ]
  %30 = phi i32 [ 0, %1 ], [ %337, %332 ]
  %31 = phi i32 [ 0, %1 ], [ %338, %332 ]
  %32 = phi i32 [ 0, %1 ], [ %339, %332 ]
  %33 = phi i32 [ 0, %1 ], [ %340, %332 ]
  %34 = phi i32 [ 0, %1 ], [ %92, %332 ]
  %35 = phi i32 [ 0, %1 ], [ %61, %332 ]
  %36 = phi i32 [ %6, %1 ], [ %47, %332 ]
  br label %37, !dbg !1568

37:                                               ; preds = %355, %25
  %38 = phi i32 [ %26, %25 ], [ 1, %355 ]
  %39 = phi i32 [ %27, %25 ], [ 0, %355 ]
  %40 = phi i32 [ %34, %25 ], [ %92, %355 ]
  %41 = phi i32 [ %35, %25 ], [ %61, %355 ]
  %42 = phi i32 [ %36, %25 ], [ 0, %355 ]
  br label %43, !dbg !1568

43:                                               ; preds = %37, %365
  %44 = phi i32 [ %38, %37 ], [ 0, %365 ]
  %45 = phi i32 [ %40, %37 ], [ %92, %365 ]
  %46 = phi i32 [ %41, %37 ], [ %61, %365 ]
  %47 = phi i32 [ %42, %37 ], [ %366, %365 ]
  %48 = icmp eq i32 %47, 0
  br label %49, !dbg !1568

49:                                               ; preds = %361, %43
  %50 = phi i32 [ %44, %43 ], [ 0, %361 ]
  %51 = phi i32 [ %45, %43 ], [ %92, %361 ]
  %52 = phi i32 [ %46, %43 ], [ %61, %361 ]
  %53 = phi i1 [ true, %43 ], [ %362, %361 ]
  %54 = phi i1 [ false, %43 ], [ %363, %361 ]
  %55 = phi i32 [ -1, %43 ], [ %364, %361 ]
  %56 = icmp eq i32 %50, 3
  br label %57, !dbg !1568

57:                                               ; preds = %94, %49
  %58 = phi i32 [ %51, %49 ], [ %92, %94 ]
  %59 = phi i32 [ %52, %49 ], [ %61, %94 ]
  br label %60, !dbg !1569

60:                                               ; preds = %89, %57
  %61 = phi i32 [ %59, %57 ], [ %90, %89 ], !dbg !1570
    #dbg_value(i32 %33, !1476, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1544)
    #dbg_value(i32 %32, !1476, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1544)
    #dbg_value(i32 %31, !1476, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1544)
    #dbg_value(i32 %30, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
    #dbg_value(i32 %29, !1476, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1544)
    #dbg_value(i32 %28, !1476, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1544)
    #dbg_value(i32 %39, !1476, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1544)
    #dbg_value(i32 %50, !1476, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1544)
    #dbg_value(i32 %47, !1472, !DIExpression(), !1544)
    #dbg_value(i32 %55, !1473, !DIExpression(), !1544)
    #dbg_value(i32 %61, !1474, !DIExpression(), !1544)
    #dbg_value(i32 %58, !1475, !DIExpression(), !1544)
  tail call void @Gfx_BeginFrame() #7, !dbg !1571
  tail call void @Pad_Update() #7, !dbg !1572
  tail call void @ColorFade_Update() #7, !dbg !1573
  tail call void @Snd_Update() #7, !dbg !1574
  tail call void @Port_RefSpeaking(i32 noundef %50, i32 noundef %39, i32 noundef %30) #7, !dbg !1575
  tail call void @Port_RefDraw() #7, !dbg !1576
  br i1 %56, label %62, label %73, !dbg !1569

62:                                               ; preds = %60
  %63 = tail call i32 @Port_GameSpeed() #7, !dbg !1577
    #dbg_value(i32 %63, !1582, !DIExpression(), !1584)
  %64 = icmp eq i32 %63, 75, !dbg !1585
  %65 = zext i1 %64 to i32, !dbg !1585
  %66 = icmp eq i32 %63, 150, !dbg !1586
  %67 = select i1 %66, i32 2, i32 0, !dbg !1587
  %68 = or disjoint i32 %67, %65, !dbg !1588
  %69 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.25, i32 noundef 0) #7, !dbg !1589
  %70 = shl i32 %69, 2, !dbg !1590
  %71 = and i32 %70, 12, !dbg !1590
  %72 = or disjoint i32 %68, %71, !dbg !1591
  br label %73, !dbg !1592

73:                                               ; preds = %62, %60
  %74 = phi i32 [ %72, %62 ], [ %7, %60 ], !dbg !1593
    #dbg_value(i32 %74, !1489, !DIExpression(), !1594)
    #dbg_value(i32 %30, !1493, !DIExpression(), !1594)
    #dbg_value(i32 %29, !1494, !DIExpression(), !1594)
    #dbg_value(i32 %33, !1495, !DIExpression(), !1594)
    #dbg_value(i32 %28, !1496, !DIExpression(), !1594)
    #dbg_value(i32 %39, !1497, !DIExpression(), !1594)
    #dbg_value(i32 %50, !1498, !DIExpression(), !1594)
  tail call void @Port_RefCodeView(i32 noundef %50, i32 noundef %39, i32 noundef %28, i32 noundef %33, i32 noundef %29, i32 noundef %30, i32 noundef %74) #7, !dbg !1595
  %75 = tail call i32 @DcSave_IsStarted() #7, !dbg !1596
  %76 = icmp ne i32 %75, 0, !dbg !1597
  %77 = icmp ne i32 %61, 0
  %78 = select i1 %76, i1 true, i1 %77, !dbg !1598
  %79 = select i1 %78, i32 -1, i32 %47, !dbg !1598
  tail call void @Port_RefPanel(i32 noundef %79) #7, !dbg !1599
  tail call void @DcSave_Update() #7, !dbg !1600
  tail call void @ColorFade_Draw() #7, !dbg !1601
  tail call void @Gfx_EndFrame(i32 noundef 1) #7, !dbg !1602
  tail call void @Dma_Flush() #7, !dbg !1603
  tail call void @File_Stub264D90() #7, !dbg !1604
  br i1 %77, label %80, label %83, !dbg !1605

80:                                               ; preds = %73
  %81 = tail call i32 @ColorFade_IsFadingOut() #7, !dbg !1607
  %82 = icmp eq i32 %81, 0, !dbg !1608
  br i1 %82, label %368, label %88, !dbg !1609

83:                                               ; preds = %73
  br i1 %53, label %91, label %84, !dbg !1610

84:                                               ; preds = %83
  %85 = tail call i32 @DcSave_IsDone() #7, !dbg !1612
  %86 = icmp eq i32 %85, 0, !dbg !1613
  br i1 %86, label %89, label %87, !dbg !1614

87:                                               ; preds = %84
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 12) #7, !dbg !1615
    #dbg_value(i32 1, !1474, !DIExpression(), !1544)
  br label %89, !dbg !1617

88:                                               ; preds = %80
    #dbg_value(i32 %61, !1474, !DIExpression(), !1544)
  br i1 %54, label %89, label %91, !dbg !1618

89:                                               ; preds = %88, %87, %84
  %90 = phi i32 [ 1, %87 ], [ 1, %88 ], [ 0, %84 ]
  br label %60, !dbg !1571

91:                                               ; preds = %88, %83
  %92 = add nsw i32 %58, 1, !dbg !1620
    #dbg_value(i32 %92, !1475, !DIExpression(), !1544)
  %93 = icmp slt i32 %58, 11, !dbg !1621
  br i1 %93, label %94, label %95, !dbg !1622

94:                                               ; preds = %91, %95
  br label %57, !dbg !1569

95:                                               ; preds = %91
  %96 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1623
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 20, !dbg !1624
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1624
  %99 = and i32 %98, 256, !dbg !1625
  %100 = icmp eq i32 %99, 0, !dbg !1626
  br i1 %100, label %101, label %94, !dbg !1627

101:                                              ; preds = %95
  %102 = icmp eq i32 %50, 0, !dbg !1628
  %103 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1629
  br i1 %102, label %341, label %104, !dbg !1630

104:                                              ; preds = %101
  %105 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1631
    #dbg_value(ptr undef, !1524, !DIExpression(), !1543)
    #dbg_value(i32 %103, !1525, !DIExpression(), !1543)
    #dbg_value(i32 %105, !1526, !DIExpression(), !1543)
  %106 = and i32 %103, 1024, !dbg !1632
  %107 = icmp eq i32 %106, 0, !dbg !1634
  br i1 %107, label %120, label %108, !dbg !1635

108:                                              ; preds = %104
  switch i32 %50, label %111 [
    i32 1, label %115
    i32 2, label %109
  ], !dbg !1636

109:                                              ; preds = %108
  %110 = icmp eq i32 %31, 0, !dbg !1639
  br i1 %110, label %111, label %115, !dbg !1642

111:                                              ; preds = %109, %108
  %112 = icmp eq i32 %50, 4, !dbg !1643
  %113 = zext i1 %56 to i32, !dbg !1645
  %114 = select i1 %112, i32 2, i32 %113, !dbg !1645
    #dbg_value(i32 %114, !1476, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1544)
    #dbg_value(i32 1, !1476, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1544)
  br label %115

115:                                              ; preds = %111, %109, %108
  %116 = phi i32 [ 1, %111 ], [ 0, %108 ], [ 4, %109 ], !dbg !1646
  %117 = phi i32 [ %114, %111 ], [ %39, %108 ], [ %32, %109 ], !dbg !1544
  %118 = phi i32 [ %31, %111 ], [ %31, %108 ], [ 0, %109 ], !dbg !1544
    #dbg_value(i32 %118, !1476, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1544)
    #dbg_value(i32 %117, !1476, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1544)
    #dbg_value(i32 %116, !1476, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1544)
  %119 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #7, !dbg !1647
  br label %332, !dbg !1648

120:                                              ; preds = %104
  switch i32 %50, label %254 [
    i32 2, label %121
    i32 4, label %255
    i32 1, label %268
  ], !dbg !1649

121:                                              ; preds = %120
  %122 = icmp eq i32 %103, 0, !dbg !1650
  br i1 %122, label %332, label %123, !dbg !1651

123:                                              ; preds = %121
    #dbg_value(ptr undef, !1500, !DIExpression(), !1515)
    #dbg_value(i32 %103, !1506, !DIExpression(), !1515)
    #dbg_value(i32 -1, !1507, !DIExpression(), !1515)
    #dbg_value(i64 0, !1508, !DIExpression(), !1515)
  %124 = and i32 %103, 8, !dbg !1652
  %125 = icmp eq i32 %124, 0, !dbg !1656
    #dbg_value(i64 1, !1508, !DIExpression(), !1515)
  %126 = and i32 %103, 4, !dbg !1652
  %127 = icmp eq i32 %126, 0, !dbg !1657
  br i1 %125, label %128, label %129, !dbg !1658

128:                                              ; preds = %123
    #dbg_value(i32 -1, !1507, !DIExpression(), !1515)
  br i1 %127, label %134, label %130, !dbg !1659

129:                                              ; preds = %123
    #dbg_value(i32 0, !1507, !DIExpression(), !1515)
  br i1 %127, label %130, label %332, !dbg !1660

130:                                              ; preds = %129, %128
  %131 = phi i32 [ 0, %129 ], [ 1, %128 ], !dbg !1515
    #dbg_value(i32 %131, !1507, !DIExpression(), !1515)
    #dbg_value(i64 2, !1508, !DIExpression(), !1515)
  %132 = and i32 %103, 1, !dbg !1652
  %133 = icmp eq i32 %132, 0, !dbg !1661
  br i1 %133, label %137, label %332, !dbg !1662

134:                                              ; preds = %128
    #dbg_value(i32 -1, !1507, !DIExpression(), !1515)
    #dbg_value(i64 2, !1508, !DIExpression(), !1515)
  %135 = and i32 %103, 1, !dbg !1652
  %136 = icmp eq i32 %135, 0, !dbg !1663
  br i1 %136, label %141, label %137, !dbg !1664

137:                                              ; preds = %134, %130
  %138 = phi i32 [ %131, %130 ], [ 2, %134 ], !dbg !1515
    #dbg_value(i32 %138, !1507, !DIExpression(), !1515)
    #dbg_value(i64 3, !1508, !DIExpression(), !1515)
  %139 = and i32 %103, 2, !dbg !1652
  %140 = icmp eq i32 %139, 0, !dbg !1665
  br i1 %140, label %144, label %332, !dbg !1666

141:                                              ; preds = %134
    #dbg_value(i32 -1, !1507, !DIExpression(), !1515)
    #dbg_value(i64 3, !1508, !DIExpression(), !1515)
  %142 = and i32 %103, 2, !dbg !1652
  %143 = icmp eq i32 %142, 0, !dbg !1667
  br i1 %143, label %148, label %144, !dbg !1668

144:                                              ; preds = %141, %137
  %145 = phi i32 [ %138, %137 ], [ 3, %141 ], !dbg !1515
    #dbg_value(i32 %145, !1507, !DIExpression(), !1515)
    #dbg_value(i64 4, !1508, !DIExpression(), !1515)
  %146 = and i32 %103, 2048, !dbg !1652
  %147 = icmp eq i32 %146, 0, !dbg !1669
  br i1 %147, label %151, label %332, !dbg !1670

148:                                              ; preds = %141
    #dbg_value(i32 -1, !1507, !DIExpression(), !1515)
    #dbg_value(i64 4, !1508, !DIExpression(), !1515)
  %149 = and i32 %103, 2048, !dbg !1652
  %150 = icmp eq i32 %149, 0, !dbg !1671
  br i1 %150, label %155, label %151, !dbg !1672

151:                                              ; preds = %148, %144
  %152 = phi i32 [ %145, %144 ], [ 4, %148 ], !dbg !1515
    #dbg_value(i32 %152, !1507, !DIExpression(), !1515)
    #dbg_value(i64 5, !1508, !DIExpression(), !1515)
  %153 = and i32 %103, 512, !dbg !1652
  %154 = icmp eq i32 %153, 0, !dbg !1673
  br i1 %154, label %158, label %332, !dbg !1674

155:                                              ; preds = %148
    #dbg_value(i32 -1, !1507, !DIExpression(), !1515)
    #dbg_value(i64 5, !1508, !DIExpression(), !1515)
  %156 = and i32 %103, 512, !dbg !1652
  %157 = icmp eq i32 %156, 0, !dbg !1675
  br i1 %157, label %162, label %158, !dbg !1676

158:                                              ; preds = %155, %151
  %159 = phi i32 [ %152, %151 ], [ 5, %155 ], !dbg !1515
    #dbg_value(i32 %159, !1507, !DIExpression(), !1515)
    #dbg_value(i64 6, !1508, !DIExpression(), !1515)
  %160 = and i32 %103, 16384, !dbg !1652
  %161 = icmp eq i32 %160, 0, !dbg !1677
  br i1 %161, label %165, label %332, !dbg !1678

162:                                              ; preds = %155
    #dbg_value(i32 -1, !1507, !DIExpression(), !1515)
    #dbg_value(i64 6, !1508, !DIExpression(), !1515)
  %163 = and i32 %103, 16384, !dbg !1652
  %164 = icmp eq i32 %163, 0, !dbg !1679
  br i1 %164, label %169, label %165, !dbg !1680

165:                                              ; preds = %162, %158
  %166 = phi i32 [ %159, %158 ], [ 6, %162 ], !dbg !1515
    #dbg_value(i32 %166, !1507, !DIExpression(), !1515)
    #dbg_value(i64 7, !1508, !DIExpression(), !1515)
  %167 = and i32 %103, 65536, !dbg !1652
  %168 = icmp eq i32 %167, 0, !dbg !1681
  br i1 %168, label %172, label %332, !dbg !1682

169:                                              ; preds = %162
    #dbg_value(i32 -1, !1507, !DIExpression(), !1515)
    #dbg_value(i64 7, !1508, !DIExpression(), !1515)
  %170 = and i32 %103, 65536, !dbg !1652
  %171 = icmp eq i32 %170, 0, !dbg !1683
  br i1 %171, label %332, label %172, !dbg !1684

172:                                              ; preds = %169, %165
  %173 = phi i32 [ 7, %169 ], [ %166, %165 ]
  %174 = icmp eq i32 %29, 10, !dbg !1685
  br i1 %174, label %332, label %175, !dbg !1687

175:                                              ; preds = %172
  %176 = shl i32 %33, 3, !dbg !1688
  %177 = or i32 %173, %176, !dbg !1689
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
    #dbg_value(i32 %177, !1476, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1544)
  %178 = add nsw i32 %29, 1, !dbg !1690
    #dbg_value(i32 %178, !1476, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1544)
  %179 = icmp slt i32 %29, 9, !dbg !1692
  br i1 %179, label %332, label %180, !dbg !1693

180:                                              ; preds = %175, %251
  %181 = phi i64 [ %252, %251 ], [ 0, %175 ]
    #dbg_value(i64 %181, !1509, !DIExpression(), !1515)
  %182 = getelementptr inbounds nuw ptr addrspace(271), ptr @refCombinations, i64 %181
  %183 = load ptr addrspace(271), ptr %182, align 4
    #dbg_value(i32 0, !1513, !DIExpression(), !1694)
    #dbg_value(i32 0, !1510, !DIExpression(), !1694)
  %184 = load i8, ptr addrspace(271) %183, align 1, !dbg !1695
  %185 = sext i8 %184 to i32, !dbg !1695
    #dbg_value(i32 %185, !1510, !DIExpression(DW_OP_constu, 48, DW_OP_minus, DW_OP_stack_value), !1694)
    #dbg_value(i32 1, !1513, !DIExpression(), !1694)
  %186 = shl nsw i32 %185, 3, !dbg !1697
  %187 = add nsw i32 %186, 8388224, !dbg !1697
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 1, !dbg !1695
  %189 = load i8, ptr addrspace(271) %188, align 1, !dbg !1695
  %190 = zext i8 %189 to i32, !dbg !1695
  %191 = add nuw nsw i32 %190, 8388560, !dbg !1698
  %192 = or i32 %191, %187, !dbg !1699
    #dbg_value(!DIArgList(i32 %190, i32 %186), !1510, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 536870864, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 67108480, DW_OP_or, DW_OP_stack_value), !1694)
    #dbg_value(i32 2, !1513, !DIExpression(), !1694)
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 2, !dbg !1695
  %194 = load i8, ptr addrspace(271) %193, align 1, !dbg !1695
  %195 = sext i8 %194 to i32, !dbg !1695
    #dbg_value(!DIArgList(i32 %195, i32 %190, i32 %187), !1510, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 536870864, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 8388560, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_constu, 3, DW_OP_shl, DW_OP_or, DW_OP_stack_value), !1694)
    #dbg_value(i32 3, !1513, !DIExpression(), !1694)
  %196 = shl nuw nsw i32 %192, 6, !dbg !1697
  %197 = shl nsw i32 %195, 3, !dbg !1697
  %198 = add nsw i32 %197, 1048192, !dbg !1697
  %199 = or i32 %196, %198, !dbg !1697
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 3, !dbg !1695
  %201 = load i8, ptr addrspace(271) %200, align 1, !dbg !1695
  %202 = sext i8 %201 to i32, !dbg !1695
  %203 = add nsw i32 %202, 16336, !dbg !1698
  %204 = or i32 %199, %203, !dbg !1700
    #dbg_value(!DIArgList(i32 %202, i32 %192, i32 %197), !1510, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 536870864, DW_OP_LLVM_arg, 1, DW_OP_constu, 6, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_plus_uconst, 67108480, DW_OP_or, DW_OP_or, DW_OP_stack_value), !1694)
    #dbg_value(i32 4, !1513, !DIExpression(), !1694)
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 4, !dbg !1695
  %206 = load i8, ptr addrspace(271) %205, align 1, !dbg !1695
  %207 = sext i8 %206 to i32, !dbg !1695
    #dbg_value(!DIArgList(i32 %207, i32 %202, i32 %196, i32 %198), !1510, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 536870864, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 1048528, DW_OP_LLVM_arg, 2, DW_OP_LLVM_arg, 3, DW_OP_or, DW_OP_or, DW_OP_constu, 3, DW_OP_shl, DW_OP_or, DW_OP_stack_value), !1694)
    #dbg_value(i32 5, !1513, !DIExpression(), !1694)
  %208 = shl nsw i32 %207, 3, !dbg !1697
  %209 = add nsw i32 %208, 1048192, !dbg !1697
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 5, !dbg !1695
  %211 = load i8, ptr addrspace(271) %210, align 1, !dbg !1695
  %212 = sext i8 %211 to i32, !dbg !1695
  %213 = add nsw i32 %212, 1048528, !dbg !1698
  %214 = or i32 %213, %209, !dbg !1697
    #dbg_value(!DIArgList(i32 %212, i32 %199, i32 %208, i32 %202), !1510, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 536870864, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 3, DW_OP_plus_uconst, 16336, DW_OP_or, DW_OP_constu, 6, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_plus_uconst, 67108480, DW_OP_or, DW_OP_or, DW_OP_stack_value), !1694)
    #dbg_value(i32 6, !1513, !DIExpression(), !1694)
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 6, !dbg !1695
  %216 = load i8, ptr addrspace(271) %215, align 1, !dbg !1695
  %217 = sext i8 %216 to i32, !dbg !1695
    #dbg_value(!DIArgList(i32 poison, i32 poison, i32 poison), !1510, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 536870864, DW_OP_LLVM_arg, 1, DW_OP_plus_uconst, 8388560, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_constu, 3, DW_OP_shl, DW_OP_or, DW_OP_stack_value), !1694)
    #dbg_value(i32 7, !1513, !DIExpression(), !1694)
  %218 = shl i32 %204, 12, !dbg !1697
  %219 = shl nsw i32 %217, 3, !dbg !1697
  %220 = add nsw i32 %219, 67108480, !dbg !1697
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 7, !dbg !1695
  %222 = load i8, ptr addrspace(271) %221, align 1, !dbg !1695
  %223 = sext i8 %222 to i32, !dbg !1695
  %224 = add nsw i32 %223, 67108816, !dbg !1698
  %225 = or i32 %220, %218, !dbg !1697
  %226 = or i32 %225, %224, !dbg !1697
    #dbg_value(!DIArgList(i32 %223, i32 %213, i32 %219, i32 %199, i32 %209, i32 %203), !1510, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 536870864, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 4, DW_OP_or, DW_OP_LLVM_arg, 3, DW_OP_LLVM_arg, 5, DW_OP_or, DW_OP_constu, 6, DW_OP_shl, DW_OP_or, DW_OP_constu, 6, DW_OP_shl, DW_OP_LLVM_arg, 2, DW_OP_plus_uconst, 67108480, DW_OP_or, DW_OP_or, DW_OP_stack_value), !1694)
    #dbg_value(i32 8, !1513, !DIExpression(), !1694)
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 8, !dbg !1695
  %228 = load i8, ptr addrspace(271) %227, align 1, !dbg !1695
  %229 = sext i8 %228 to i32, !dbg !1695
    #dbg_value(!DIArgList(i32 poison, i32 poison, i32 poison), !1510, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 536870864, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_or, DW_OP_constu, 3, DW_OP_shl, DW_OP_or, DW_OP_stack_value), !1694)
    #dbg_value(i32 9, !1513, !DIExpression(), !1694)
  %230 = shl i32 %214, 12, !dbg !1697
  %231 = shl i32 %226, 6, !dbg !1697
  %232 = shl nsw i32 %229, 3, !dbg !1697
  %233 = add nsw i32 %232, -384, !dbg !1697
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 9, !dbg !1695
  %235 = load i8, ptr addrspace(271) %234, align 1, !dbg !1695
  %236 = sext i8 %235 to i32, !dbg !1695
  %237 = add nsw i32 %236, -48, !dbg !1698
  %238 = or i32 %233, %230, !dbg !1697
  %239 = or i32 %238, %237, !dbg !1697
  %240 = or i32 %239, %231, !dbg !1701
    #dbg_value(i32 %240, !1510, !DIExpression(), !1694)
    #dbg_value(i32 10, !1513, !DIExpression(), !1694)
  %241 = icmp eq i32 %177, %240, !dbg !1702
  br i1 %241, label %242, label %251, !dbg !1704

242:                                              ; preds = %180
  %243 = trunc nuw nsw i64 %181 to i32, !dbg !1705
  %244 = shl nuw nsw i32 1, %243, !dbg !1706
  %245 = or i32 %244, %28, !dbg !1707
    #dbg_value(i32 %245, !1514, !DIExpression(), !1694)
  %246 = icmp eq i32 %245, %28, !dbg !1708
  %247 = select i1 %246, i32 2, i32 1, !dbg !1709
    #dbg_value(i32 %247, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.23, i32 noundef %245) #7, !dbg !1710
  %248 = tail call i32 @Port_SettingsFlush() #7, !dbg !1711
  %249 = icmp eq i32 %248, 0, !dbg !1713
  br i1 %249, label %250, label %332, !dbg !1714

250:                                              ; preds = %242
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.23, i32 noundef %28) #7, !dbg !1715
    #dbg_value(i32 4, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
  br label %332

251:                                              ; preds = %180
  %252 = add nuw nsw i64 %181, 1, !dbg !1717
    #dbg_value(i64 %252, !1509, !DIExpression(), !1515)
  %253 = icmp eq i64 %252, 4, !dbg !1718
  br i1 %253, label %332, label %180, !dbg !1719, !llvm.loop !1720

254:                                              ; preds = %120
  br label %255, !dbg !1723

255:                                              ; preds = %254, %120
  %256 = phi i32 [ %7, %120 ], [ %28, %254 ]
    #dbg_value(i32 %256, !1527, !DIExpression(), !1543)
  %257 = and i32 %256, 1, !dbg !1723
  %258 = lshr i32 %256, 1, !dbg !1724
  %259 = and i32 %258, 1, !dbg !1724
  %260 = add nuw nsw i32 %259, %257, !dbg !1725
  %261 = lshr i32 %256, 2, !dbg !1726
  %262 = and i32 %261, 1, !dbg !1726
  %263 = add nuw nsw i32 %260, %262, !dbg !1727
  %264 = lshr i32 %256, 3, !dbg !1728
  %265 = and i32 %264, 1, !dbg !1728
  %266 = add nuw nsw i32 %263, %265, !dbg !1729
    #dbg_value(i32 %266, !1528, !DIExpression(), !1543)
  %267 = icmp eq i32 %266, 0, !dbg !1730
  br i1 %267, label %332, label %268, !dbg !1732

268:                                              ; preds = %255, %120
  %269 = phi i32 [ %266, %255 ], [ %24, %120 ]
  %270 = and i32 %103, 512, !dbg !1733
  %271 = icmp eq i32 %270, 0, !dbg !1734
  br i1 %271, label %321, label %272, !dbg !1735

272:                                              ; preds = %268
  %273 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1736
  switch i32 %50, label %279 [
    i32 1, label %274
    i32 4, label %332
  ], !dbg !1737

274:                                              ; preds = %272
  %275 = icmp eq i32 %39, 2, !dbg !1738
  %276 = icmp eq i32 %39, 0, !dbg !1740
  %277 = select i1 %276, i32 2, i32 3, !dbg !1740
  %278 = select i1 %275, i32 4, i32 %277, !dbg !1740
    #dbg_value(i32 %278, !1476, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1544)
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1544)
  br label %332, !dbg !1741

279:                                              ; preds = %272
    #dbg_value(i32 %28, !1742, !DIExpression(), !1749)
    #dbg_value(i32 0, !1748, !DIExpression(), !1749)
    #dbg_value(i32 %39, !1747, !DIExpression(), !1749)
  %280 = and i32 %28, 1, !dbg !1751
  %281 = icmp eq i32 %280, 0, !dbg !1754
  br i1 %281, label %285, label %282, !dbg !1755

282:                                              ; preds = %279
  %283 = add nsw i32 %39, -1, !dbg !1756
    #dbg_value(i32 %283, !1747, !DIExpression(), !1749)
  %284 = icmp eq i32 %39, 0, !dbg !1757
  br i1 %284, label %313, label %285, !dbg !1758

285:                                              ; preds = %282, %279
  %286 = phi i32 [ %283, %282 ], [ %39, %279 ]
    #dbg_value(i32 %286, !1747, !DIExpression(), !1749)
    #dbg_value(i32 1, !1748, !DIExpression(), !1749)
  %287 = and i32 %28, 2, !dbg !1751
  %288 = icmp eq i32 %287, 0, !dbg !1759
  br i1 %288, label %292, label %289, !dbg !1760

289:                                              ; preds = %285
  %290 = add nsw i32 %286, -1, !dbg !1761
    #dbg_value(i32 %290, !1747, !DIExpression(), !1749)
  %291 = icmp eq i32 %286, 0, !dbg !1762
  br i1 %291, label %313, label %292, !dbg !1763

292:                                              ; preds = %289, %285
  %293 = phi i32 [ %290, %289 ], [ %286, %285 ]
    #dbg_value(i32 %293, !1747, !DIExpression(), !1749)
    #dbg_value(i32 2, !1748, !DIExpression(), !1749)
  %294 = and i32 %28, 4, !dbg !1751
  %295 = icmp eq i32 %294, 0, !dbg !1764
  br i1 %295, label %299, label %296, !dbg !1765

296:                                              ; preds = %292
  %297 = add nsw i32 %293, -1, !dbg !1766
    #dbg_value(i32 %297, !1747, !DIExpression(), !1749)
  %298 = icmp eq i32 %293, 0, !dbg !1767
  br i1 %298, label %305, label %299, !dbg !1768

299:                                              ; preds = %296, %292
  %300 = phi i32 [ %297, %296 ], [ %293, %292 ]
    #dbg_value(i32 %300, !1747, !DIExpression(), !1749)
    #dbg_value(i32 3, !1748, !DIExpression(), !1749)
  %301 = and i32 %28, 8, !dbg !1751
  %302 = icmp ne i32 %301, 0, !dbg !1769
    #dbg_value(i32 %300, !1747, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1749)
  %303 = icmp eq i32 %300, 0
  %304 = select i1 %302, i1 %303, i1 false, !dbg !1770
  br i1 %304, label %305, label %332, !dbg !1770

305:                                              ; preds = %299, %296
  %306 = phi i32 [ 0, %296 ], [ 1, %299 ]
    #dbg_value(i32 %306, !1529, !DIExpression(), !1771)
  %307 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.25, i32 noundef 0) #7, !dbg !1772
    #dbg_value(i32 %307, !1535, !DIExpression(), !1773)
  %308 = shl nuw nsw i32 1, %306, !dbg !1774
  %309 = xor i32 %307, %308, !dbg !1775
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.25, i32 noundef %309) #7, !dbg !1776
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
  %310 = tail call i32 @Port_SettingsFlush() #7, !dbg !1777
  %311 = icmp eq i32 %310, 0, !dbg !1779
  br i1 %311, label %312, label %332, !dbg !1780

312:                                              ; preds = %305
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.25, i32 noundef %307) #7, !dbg !1781
    #dbg_value(i32 4, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
  br label %332, !dbg !1783

313:                                              ; preds = %289, %282
  %314 = phi i32 [ 150, %289 ], [ 75, %282 ], !dbg !1784
  %315 = tail call i32 @Port_GameSpeed() #7, !dbg !1785
    #dbg_value(i32 %314, !1539, !DIExpression(), !1771)
  %316 = icmp eq i32 %315, %314, !dbg !1786
  %317 = select i1 %316, i32 100, i32 %314, !dbg !1787
  tail call void @Port_GameSpeedSet(i32 noundef %317) #7, !dbg !1788
  tail call void @Port_AudioRefresh() #7, !dbg !1789
    #dbg_value(i32 0, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
  %318 = tail call i32 @Port_SettingsFlush() #7, !dbg !1790
  %319 = icmp eq i32 %318, 0, !dbg !1792
  br i1 %319, label %320, label %332, !dbg !1793

320:                                              ; preds = %313
  tail call void @Port_GameSpeedSet(i32 noundef %315) #7, !dbg !1794
  tail call void @Port_AudioRefresh() #7, !dbg !1796
    #dbg_value(i32 4, !1476, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1544)
  br label %332, !dbg !1797

321:                                              ; preds = %268
  %322 = and i32 %105, 12, !dbg !1798
  %323 = icmp eq i32 %322, 0, !dbg !1800
  br i1 %323, label %332, label %324, !dbg !1801

324:                                              ; preds = %321
  %325 = and i32 %105, 8, !dbg !1802
  %326 = icmp eq i32 %325, 0, !dbg !1804
  %327 = add nsw i32 %269, -1, !dbg !1805
  %328 = select i1 %326, i32 1, i32 %327, !dbg !1805
  %329 = add nsw i32 %328, %39, !dbg !1806
  %330 = srem i32 %329, %269, !dbg !1807
    #dbg_value(i32 %330, !1476, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1544)
  %331 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #7, !dbg !1808
  br label %332, !dbg !1809

332:                                              ; preds = %242, %250, %251, %324, %321, %320, %313, %312, %305, %299, %274, %272, %255, %175, %172, %169, %165, %158, %151, %144, %137, %130, %129, %121, %115
  %333 = phi i32 [ %50, %321 ], [ %50, %324 ], [ %50, %312 ], [ %50, %305 ], [ %50, %299 ], [ %50, %320 ], [ %50, %313 ], [ %278, %274 ], [ 2, %172 ], [ %50, %255 ], [ 2, %121 ], [ 2, %169 ], [ %116, %115 ], [ 2, %175 ], [ 2, %272 ], [ 2, %165 ], [ 2, %158 ], [ 2, %151 ], [ 2, %144 ], [ 2, %137 ], [ 2, %130 ], [ 2, %129 ], [ 2, %251 ], [ 2, %250 ], [ 2, %242 ]
  %334 = phi i32 [ %39, %321 ], [ %330, %324 ], [ %39, %312 ], [ %39, %305 ], [ %39, %299 ], [ %39, %320 ], [ %39, %313 ], [ 0, %274 ], [ %39, %172 ], [ %39, %255 ], [ %39, %121 ], [ %39, %169 ], [ %117, %115 ], [ %39, %175 ], [ %39, %272 ], [ %39, %165 ], [ %39, %158 ], [ %39, %151 ], [ %39, %144 ], [ %39, %137 ], [ %39, %130 ], [ %39, %129 ], [ %39, %251 ], [ %39, %250 ], [ %39, %242 ]
  %335 = phi i32 [ %28, %321 ], [ %28, %324 ], [ %28, %312 ], [ %28, %305 ], [ %28, %299 ], [ %28, %320 ], [ %28, %313 ], [ %28, %274 ], [ %28, %172 ], [ %28, %255 ], [ %28, %121 ], [ %28, %169 ], [ %28, %115 ], [ %28, %175 ], [ %28, %272 ], [ %28, %165 ], [ %28, %158 ], [ %28, %151 ], [ %28, %144 ], [ %28, %137 ], [ %28, %130 ], [ %28, %129 ], [ %245, %242 ], [ %28, %250 ], [ %28, %251 ]
  %336 = phi i32 [ %29, %321 ], [ %29, %324 ], [ %29, %312 ], [ %29, %305 ], [ %29, %299 ], [ %29, %320 ], [ %29, %313 ], [ %29, %274 ], [ 1, %172 ], [ %29, %255 ], [ %29, %121 ], [ %29, %169 ], [ 0, %115 ], [ %178, %175 ], [ 0, %272 ], [ %29, %165 ], [ %29, %158 ], [ %29, %151 ], [ %29, %144 ], [ %29, %137 ], [ %29, %130 ], [ %29, %129 ], [ %178, %251 ], [ %178, %250 ], [ %178, %242 ]
  %337 = phi i32 [ %30, %321 ], [ %30, %324 ], [ 4, %312 ], [ 0, %305 ], [ %30, %299 ], [ 4, %320 ], [ 0, %313 ], [ %30, %274 ], [ 0, %172 ], [ %30, %255 ], [ %30, %121 ], [ %30, %169 ], [ 0, %115 ], [ 0, %175 ], [ 0, %272 ], [ %30, %165 ], [ %30, %158 ], [ %30, %151 ], [ %30, %144 ], [ %30, %137 ], [ %30, %130 ], [ %30, %129 ], [ %247, %242 ], [ 4, %250 ], [ 3, %251 ]
  %338 = phi i32 [ %31, %321 ], [ %31, %324 ], [ %31, %312 ], [ %31, %305 ], [ %31, %299 ], [ %31, %320 ], [ %31, %313 ], [ %31, %274 ], [ %31, %172 ], [ %31, %255 ], [ %31, %121 ], [ %31, %169 ], [ %118, %115 ], [ %31, %175 ], [ 1, %272 ], [ %31, %165 ], [ %31, %158 ], [ %31, %151 ], [ %31, %144 ], [ %31, %137 ], [ %31, %130 ], [ %31, %129 ], [ %31, %251 ], [ %31, %250 ], [ %31, %242 ]
  %339 = phi i32 [ %32, %321 ], [ %32, %324 ], [ %32, %312 ], [ %32, %305 ], [ %32, %299 ], [ %32, %320 ], [ %32, %313 ], [ %32, %274 ], [ %32, %172 ], [ %32, %255 ], [ %32, %121 ], [ %32, %169 ], [ %32, %115 ], [ %32, %175 ], [ %39, %272 ], [ %32, %165 ], [ %32, %158 ], [ %32, %151 ], [ %32, %144 ], [ %32, %137 ], [ %32, %130 ], [ %32, %129 ], [ %32, %251 ], [ %32, %250 ], [ %32, %242 ]
  %340 = phi i32 [ %33, %321 ], [ %33, %324 ], [ %33, %312 ], [ %33, %305 ], [ %33, %299 ], [ %33, %320 ], [ %33, %313 ], [ %33, %274 ], [ %173, %172 ], [ %33, %255 ], [ %33, %121 ], [ %33, %169 ], [ 0, %115 ], [ %177, %175 ], [ 0, %272 ], [ %33, %165 ], [ %33, %158 ], [ %33, %151 ], [ %33, %144 ], [ %33, %137 ], [ %33, %130 ], [ %33, %129 ], [ %177, %251 ], [ %177, %250 ], [ %177, %242 ]
  br label %25, !dbg !1568

341:                                              ; preds = %101
  %342 = and i32 %103, 1024, !dbg !1810
  %343 = icmp eq i32 %342, 0, !dbg !1812
  br i1 %343, label %352, label %344, !dbg !1813

344:                                              ; preds = %341
    #dbg_value(i32 0, !1473, !DIExpression(), !1544)
  %345 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #7, !dbg !1814
  %346 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1816
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %346, i32 20, !dbg !1818
  %348 = load i32, ptr addrspace(271) %347, align 4, !dbg !1818
  %349 = and i32 %348, 1, !dbg !1819
  %350 = icmp eq i32 %349, 0, !dbg !1820
  br i1 %350, label %361, label %351, !dbg !1821

351:                                              ; preds = %344
  tail call void @DcSave_Start() #7, !dbg !1822
  br label %361, !dbg !1822

352:                                              ; preds = %341
  %353 = and i32 %103, 512, !dbg !1823
  %354 = icmp eq i32 %353, 0, !dbg !1825
  br i1 %354, label %357, label %355, !dbg !1826

355:                                              ; preds = %352
  %356 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1827
  br i1 %48, label %37, label %361, !dbg !1829

357:                                              ; preds = %352
  %358 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1831
  %359 = and i32 %358, 12, !dbg !1833
  %360 = icmp eq i32 %359, 0, !dbg !1834
  br i1 %360, label %361, label %365, !dbg !1835

361:                                              ; preds = %357, %355, %351, %344
  %362 = phi i1 [ false, %344 ], [ true, %357 ], [ false, %355 ], [ false, %351 ]
  %363 = phi i1 [ true, %344 ], [ false, %357 ], [ true, %355 ], [ true, %351 ]
  %364 = phi i32 [ 0, %344 ], [ -1, %357 ], [ 56, %355 ], [ 0, %351 ]
  br label %49

365:                                              ; preds = %357
  %366 = sub nsw i32 1, %47, !dbg !1836
    #dbg_value(i32 %366, !1472, !DIExpression(), !1544)
  %367 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #7, !dbg !1838
  br label %43, !dbg !1839

368:                                              ; preds = %80
  tail call void @Port_RefPanel(i32 noundef -1) #7, !dbg !1840
  tail call void @Port_RefEnd() #7, !dbg !1841
  %369 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1842
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 1684, !dbg !1843
  store i32 %47, ptr addrspace(271) %370, align 4, !dbg !1844
  tail call void @DcSave_Term() #7, !dbg !1845
  tail call void @Heap_Free(ptr noundef %16) #7, !dbg !1846
  tail call void @Dma_ResetBuffers() #7, !dbg !1847
  ret i32 %55, !dbg !1848
}

; Function Attrs: noimplicitfloat
declare !dbg !1849 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1852 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1855 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1858 dso_local i32 @Port_WishCodeMask() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1859 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1862 dso_local void @Port_RefBegin() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1863 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1864 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1865 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1867 dso_local void @ColorFade_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1868 dso_local void @Snd_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1869 dso_local void @Port_RefSpeaking(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1872 dso_local void @Port_RefDraw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1873 dso_local void @Port_RefCodeView(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1876 dso_local void @Port_RefPanel(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1879 dso_local void @ColorFade_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1880 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1881 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1882 dso_local void @File_Stub264D90() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1883 dso_local void @Port_RefEnd() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1884 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1885 dso_local i32 @Port_GameSpeed() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1886 dso_local void @Port_SettingSave(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1889 dso_local i32 @Port_SettingsFlush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1890 dso_local void @Port_GameSpeedSet(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1891 dso_local void @Port_AudioRefresh() local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #5

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!58}
!llvm.module.flags = !{!215, !216, !217, !218, !219, !220, !221}
!llvm.ident = !{!222}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 45, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/menu/menu_z_c.c", directory: "/tmp/bt3-navegacion-bulma-20261207")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 144, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 18)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 47, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 20)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 65, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 13)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 93, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 17)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !2, line: 94, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 16)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !2, line: 95, type: !19, isLocal: true, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 509, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 7)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !2, line: 106, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 12)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(scope: null, file: !2, line: 108, type: !14, isLocal: true, isDefinition: true)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !2, line: 122, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 6)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !2, line: 123, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 11)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !53, line: 129, type: !36, isLocal: true, isDefinition: true)
!53 = !DIFile(filename: "src/menu/character_ref_menu.inc", directory: "/tmp/bt3-navegacion-bulma-20261207")
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !53, line: 59, type: !36, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "refCombinations", scope: !58, file: !53, line: 19, type: !212, isLocal: true, isDefinition: true)
!58 = distinct !DICompileUnit(language: DW_LANG_C89, file: !59, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !60, retainedTypes: !76, globals: !146, splitDebugInlining: false, nameTableKind: None)
!59 = !DIFile(filename: "/tmp/bt3-navegacion-bulma-20261207/src/menu/menu_z_c.c", directory: "/tmp/bt3-navegacion-bulma-20261207")
!60 = !{!61, !69}
!61 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !53, line: 11, baseType: !62, size: 32, elements: !63)
!62 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!63 = !{!64, !65, !66, !67, !68}
!64 = !DIEnumerator(name: "REF_ARCHIVE", value: 0)
!65 = !DIEnumerator(name: "REF_CHEATS", value: 1)
!66 = !DIEnumerator(name: "REF_ENTRY", value: 2)
!67 = !DIEnumerator(name: "REF_LIST", value: 3)
!68 = !DIEnumerator(name: "REF_DRAGON", value: 4)
!69 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !53, line: 12, baseType: !62, size: 32, elements: !70)
!70 = !{!71, !72, !73, !74, !75}
!71 = !DIEnumerator(name: "REF_NONE", value: 0)
!72 = !DIEnumerator(name: "REF_NEW", value: 1)
!73 = !DIEnumerator(name: "REF_KNOWN", value: 2)
!74 = !DIEnumerator(name: "REF_INVALID", value: 3)
!75 = !DIEnumerator(name: "REF_SAVE_FAILED", value: 4)
!76 = !{!77, !113, !133, !134, !136, !90, !62}
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZSave", file: !79, line: 121, baseType: !80)
!79 = !DIFile(filename: "include/menu/menu_z.h", directory: "/tmp/bt3-navegacion-bulma-20261207")
!80 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZSave", file: !79, line: 116, size: 95808, elements: !81)
!81 = !{!82, !89, !92, !96}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !80, file: !79, line: 117, baseType: !83, size: 36928)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 36928, elements: !87)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !85, line: 14, baseType: !86)
!85 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-navegacion-bulma-20261207")
!86 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!87 = !{!88}
!88 = !DISubrange(count: 4616)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "dcFlags", scope: !80, file: !79, line: 118, baseType: !90, size: 32, offset: 36928)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !85, line: 17, baseType: !91)
!91 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk120C", scope: !80, file: !79, line: 119, baseType: !93, size: 55712, offset: 36960)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 55712, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 6964)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !80, file: !79, line: 120, baseType: !97, size: 3136, offset: 92672)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 3136, elements: !111)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZSaveRec", file: !79, line: 87, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZSaveRec", file: !79, line: 81, size: 224, elements: !100)
!100 = !{!101, !107, !108, !109, !110}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !99, file: !79, line: 82, baseType: !102, size: 128)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 128, elements: !105)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !85, line: 16, baseType: !104)
!104 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!105 = !{!106}
!106 = !DISubrange(count: 8)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !99, file: !79, line: 83, baseType: !90, size: 32, offset: 128)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !99, file: !79, line: 84, baseType: !103, size: 16, offset: 160)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !99, file: !79, line: 85, baseType: !103, size: 16, offset: 176)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !99, file: !79, line: 86, baseType: !90, size: 32, offset: 192)
!111 = !{!112}
!112 = !DISubrange(count: 14)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 32)
!114 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZProgress", file: !79, line: 110, baseType: !115)
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZProgress", file: !79, line: 100, size: 13536, elements: !116)
!116 = !{!117, !118, !119, !124, !125, !126, !130, !131, !132}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !115, file: !79, line: 101, baseType: !90, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !115, file: !79, line: 102, baseType: !90, size: 32, offset: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !115, file: !79, line: 103, baseType: !120, size: 96, offset: 64)
!120 = !DICompositeType(tag: DW_TAG_array_type, baseType: !121, size: 96, elements: !122)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!122 = !{!123}
!123 = !DISubrange(count: 3)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !115, file: !79, line: 104, baseType: !90, size: 32, offset: 160)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !115, file: !79, line: 105, baseType: !90, size: 32, offset: 192)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !115, file: !79, line: 106, baseType: !127, size: 13216, offset: 224)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 13216, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 1652)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "dcVisits", scope: !115, file: !79, line: 107, baseType: !90, size: 32, offset: 13440)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "dcCursor", scope: !115, file: !79, line: 108, baseType: !90, size: 32, offset: 13472)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk698", scope: !115, file: !79, line: 109, baseType: !90, size: 32, offset: 13504)
!133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 32)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !85, line: 18, baseType: !62)
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !137, size: 32)
!137 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !138, line: 50, baseType: !139)
!138 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3-navegacion-bulma-20261207")
!139 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !138, line: 47, size: 160, elements: !140)
!140 = !{!141, !145}
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !139, file: !138, line: 48, baseType: !142, size: 128)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 128, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 4)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !139, file: !138, line: 49, baseType: !133, size: 32, offset: 128)
!146 = !{!0, !7, !12, !17, !22, !27, !147, !152, !157, !162, !167, !172, !174, !176, !181, !186, !188, !190, !29, !34, !39, !41, !46, !51, !195, !54, !200, !204, !206, !208, !210, !56}
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !2, line: 212, type: !149, isLocal: true, isDefinition: true)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 392, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 49)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !2, line: 214, type: !154, isLocal: true, isDefinition: true)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 376, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 47)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !2, line: 222, type: !159, isLocal: true, isDefinition: true)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 416, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 52)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(scope: null, file: !2, line: 226, type: !164, isLocal: true, isDefinition: true)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 368, elements: !165)
!165 = !{!166}
!166 = !DISubrange(count: 46)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(scope: null, file: !2, line: 231, type: !169, isLocal: true, isDefinition: true)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 432, elements: !170)
!170 = !{!171}
!171 = !DISubrange(count: 54)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !2, line: 234, type: !159, isLocal: true, isDefinition: true)
!174 = !DIGlobalVariableExpression(var: !175, expr: !DIExpression())
!175 = distinct !DIGlobalVariable(scope: null, file: !2, line: 236, type: !149, isLocal: true, isDefinition: true)
!176 = !DIGlobalVariableExpression(var: !177, expr: !DIExpression())
!177 = distinct !DIGlobalVariable(scope: null, file: !2, line: 237, type: !178, isLocal: true, isDefinition: true)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 440, elements: !179)
!179 = !{!180}
!180 = !DISubrange(count: 55)
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(scope: null, file: !2, line: 238, type: !183, isLocal: true, isDefinition: true)
!183 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 400, elements: !184)
!184 = !{!185}
!185 = !DISubrange(count: 50)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !2, line: 240, type: !164, isLocal: true, isDefinition: true)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !2, line: 241, type: !183, isLocal: true, isDefinition: true)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(scope: null, file: !2, line: 244, type: !192, isLocal: true, isDefinition: true)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 448, elements: !193)
!193 = !{!194}
!194 = !DISubrange(count: 56)
!195 = !DIGlobalVariableExpression(var: !196, expr: !DIExpression())
!196 = distinct !DIGlobalVariable(scope: null, file: !53, line: 132, type: !197, isLocal: true, isDefinition: true)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !198)
!198 = !{!199}
!199 = !DISubrange(count: 1)
!200 = !DIGlobalVariableExpression(var: !201, expr: !DIExpression())
!201 = distinct !DIGlobalVariable(name: "refButtons", scope: !58, file: !53, line: 20, type: !202, isLocal: true, isDefinition: true)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !203, size: 256, elements: !105)
!203 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !62)
!204 = !DIGlobalVariableExpression(var: !205, expr: !DIExpression())
!205 = distinct !DIGlobalVariable(scope: null, file: !53, line: 19, type: !48, isLocal: true, isDefinition: true)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !53, line: 19, type: !48, isLocal: true, isDefinition: true)
!208 = !DIGlobalVariableExpression(var: !209, expr: !DIExpression())
!209 = distinct !DIGlobalVariable(scope: null, file: !53, line: 19, type: !48, isLocal: true, isDefinition: true)
!210 = !DIGlobalVariableExpression(var: !211, expr: !DIExpression())
!211 = distinct !DIGlobalVariable(scope: null, file: !53, line: 19, type: !48, isLocal: true, isDefinition: true)
!212 = !DICompositeType(tag: DW_TAG_array_type, baseType: !213, size: 128, elements: !143)
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 32)
!214 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!215 = !{i32 7, !"Dwarf Version", i32 4}
!216 = !{i32 2, !"Debug Info Version", i32 3}
!217 = !{i32 1, !"wchar_size", i32 2}
!218 = !{i32 8, !"PIC Level", i32 2}
!219 = !{i32 7, !"uwtable", i32 2}
!220 = !{i32 1, !"MaxTLSAlign", i32 65536}
!221 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!222 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!223 = distinct !DISubprogram(name: "DcMenu_Wrap", scope: !2, file: !2, line: 31, type: !224, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !226, keyInstructions: true)
!224 = !DISubroutineType(types: !225)
!225 = !{!90, !90, !90, !90}
!226 = !{!227, !228, !229}
!227 = !DILocalVariable(name: "value", arg: 1, scope: !223, file: !2, line: 31, type: !90)
!228 = !DILocalVariable(name: "lo", arg: 2, scope: !223, file: !2, line: 31, type: !90)
!229 = !DILocalVariable(name: "hi", arg: 3, scope: !223, file: !2, line: 31, type: !90)
!230 = !DILocation(line: 0, scope: !223)
!231 = !DILocation(line: 32, column: 15, scope: !232, atomGroup: 1, atomRank: 2)
!232 = distinct !DILexicalBlock(scope: !223, file: !2, line: 32, column: 9)
!233 = !DILocation(line: 32, column: 15, scope: !232, atomGroup: 1, atomRank: 1)
!234 = !DILocation(line: 37, column: 5, scope: !223, atomGroup: 5, atomRank: 1)
!235 = distinct !DISubprogram(name: "DcMenu_AnimGuide", scope: !2, file: !2, line: 41, type: !236, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !280, keyInstructions: true)
!236 = !DISubroutineType(types: !237)
!237 = !{null, !238}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !239, size: 64)
!239 = !DIDerivedType(tag: DW_TAG_typedef, name: "DcMenu", file: !79, line: 245, baseType: !240)
!240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DcMenu", file: !79, line: 231, size: 1792, elements: !241)
!241 = !{!242, !243, !244, !265, !266, !267, !271, !274, !275, !276, !277, !278, !279}
!242 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !240, file: !79, line: 232, baseType: !121, size: 32)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !240, file: !79, line: 233, baseType: !134, size: 32, offset: 32)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !240, file: !79, line: 234, baseType: !245, size: 960, offset: 64)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "DcMenuView", file: !79, line: 229, baseType: !246)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DcMenuView", file: !79, line: 223, size: 960, elements: !247)
!247 = !{!248, !260, !261, !263, !264}
!248 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !246, file: !79, line: 224, baseType: !249, size: 352)
!249 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !138, line: 27, baseType: !250)
!250 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !138, line: 20, size: 352, elements: !251)
!251 = !{!252, !253, !255, !256, !257, !258}
!252 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !250, file: !138, line: 21, baseType: !133, size: 32)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !250, file: !138, line: 22, baseType: !254, size: 32, offset: 32)
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !121, size: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !250, file: !138, line: 23, baseType: !135, size: 32, offset: 64)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !250, file: !138, line: 24, baseType: !135, size: 32, offset: 96)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !250, file: !138, line: 25, baseType: !135, size: 32, offset: 128)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !250, file: !138, line: 26, baseType: !259, size: 192, offset: 160)
!259 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 192, elements: !44)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !246, file: !79, line: 225, baseType: !136, size: 32, offset: 352)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !246, file: !79, line: 226, baseType: !262, size: 512, offset: 384)
!262 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 512, elements: !25)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !246, file: !79, line: 227, baseType: !90, size: 32, offset: 896)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !246, file: !79, line: 228, baseType: !90, size: 32, offset: 928)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !240, file: !79, line: 235, baseType: !121, size: 32, offset: 1024)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !240, file: !79, line: 236, baseType: !121, size: 32, offset: 1056)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "unk88", scope: !240, file: !79, line: 237, baseType: !268, size: 480, offset: 1088)
!268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !84, size: 480, elements: !269)
!269 = !{!270}
!270 = !DISubrange(count: 60)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !240, file: !79, line: 238, baseType: !272, size: 32, offset: 1568)
!272 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !85, line: 21, baseType: !273)
!273 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !240, file: !79, line: 239, baseType: !90, size: 32, offset: 1600)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !240, file: !79, line: 240, baseType: !90, size: 32, offset: 1632)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !240, file: !79, line: 241, baseType: !90, size: 32, offset: 1664)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4", scope: !240, file: !79, line: 242, baseType: !90, size: 32, offset: 1696)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "visits", scope: !240, file: !79, line: 243, baseType: !90, size: 32, offset: 1728)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !240, file: !79, line: 244, baseType: !90, size: 32, offset: 1760)
!280 = !{!281, !282, !288}
!281 = !DILocalVariable(name: "menu", arg: 1, scope: !235, file: !2, line: 41, type: !238)
!282 = !DILocalVariable(name: "ref", scope: !235, file: !2, line: 42, type: !283)
!283 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !138, line: 35, baseType: !284)
!284 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !138, line: 32, size: 64, elements: !285)
!285 = !{!286, !287}
!286 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !284, file: !138, line: 33, baseType: !90, size: 32)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !284, file: !138, line: 34, baseType: !90, size: 32, offset: 32)
!288 = !DILocalVariable(name: "flash", scope: !235, file: !2, line: 43, type: !289)
!289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !249, size: 32)
!290 = distinct !DIAssignID()
!291 = !DILocation(line: 0, scope: !235)
!292 = !DILocation(line: 42, column: 5, scope: !235)
!293 = !DILocation(line: 43, column: 44, scope: !235)
!294 = !DILocation(line: 45, column: 5, scope: !235)
!295 = !DILocation(line: 46, column: 46, scope: !235)
!296 = !DILocation(line: 46, column: 5, scope: !235)
!297 = !DILocation(line: 47, column: 5, scope: !235)
!298 = !DILocation(line: 48, column: 9, scope: !299)
!299 = distinct !DILexicalBlock(scope: !235, file: !2, line: 48, column: 9)
!300 = !DILocation(line: 48, column: 26, scope: !299, atomGroup: 2, atomRank: 2)
!301 = !DILocation(line: 48, column: 31, scope: !299, atomGroup: 2, atomRank: 1)
!302 = !DILocation(line: 48, column: 35, scope: !299)
!303 = !DILocation(line: 48, column: 35, scope: !299, atomGroup: 3, atomRank: 2)
!304 = !DILocation(line: 48, column: 31, scope: !299, atomGroup: 3, atomRank: 1)
!305 = !DILocation(line: 49, column: 49, scope: !306)
!306 = distinct !DILexicalBlock(scope: !299, file: !2, line: 48, column: 55)
!307 = !DILocation(line: 49, column: 9, scope: !306)
!308 = !DILocation(line: 50, column: 5, scope: !306)
!309 = !DILocation(line: 51, column: 9, scope: !310)
!310 = distinct !DILexicalBlock(scope: !299, file: !2, line: 50, column: 12)
!311 = !DILocation(line: 53, column: 1, scope: !235)
!312 = !DILocation(line: 53, column: 1, scope: !235, atomGroup: 4, atomRank: 1)
!313 = !DISubprogram(name: "Flash_FindLabel", scope: !138, file: !138, line: 105, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!314 = !DISubroutineType(types: !315)
!315 = !{null, !316, !317, !317, !318}
!316 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !249, size: 64)
!317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !283, size: 64)
!319 = !DISubprogram(name: "FlashAnim_Blink", scope: !138, file: !138, line: 110, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!320 = !DISubroutineType(types: !321)
!321 = !{null, !316, !318, !322, !90}
!322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 64)
!323 = !DISubprogram(name: "Voice_GetStat", scope: !138, file: !138, line: 126, type: !324, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!324 = !DISubroutineType(types: !325)
!325 = !{!90, !90}
!326 = !DISubprogram(name: "DcSave_IsStarted", scope: !79, file: !79, line: 454, type: !327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!327 = !DISubroutineType(types: !328)
!328 = !{!90}
!329 = !DISubprogram(name: "FlashAnim_Talk", scope: !138, file: !138, line: 111, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!330 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !138, file: !138, line: 112, type: !331, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!331 = !DISubroutineType(types: !332)
!332 = !{null, !316, !318, !90}
!333 = distinct !DISubprogram(name: "DcMenu_AnimBg", scope: !2, file: !2, line: 56, type: !236, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !334, keyInstructions: true)
!334 = !{!335, !336, !337, !346}
!335 = !DILocalVariable(name: "menu", arg: 1, scope: !333, file: !2, line: 56, type: !238)
!336 = !DILocalVariable(name: "ref", scope: !333, file: !2, line: 57, type: !283)
!337 = !DILocalVariable(name: "uv", scope: !333, file: !2, line: 58, type: !338)
!338 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !138, line: 44, baseType: !339)
!339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !138, line: 38, size: 160, elements: !340)
!340 = !{!341, !342, !343, !344, !345}
!341 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !339, file: !138, line: 39, baseType: !90, size: 32)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !339, file: !138, line: 40, baseType: !90, size: 32, offset: 32)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !339, file: !138, line: 41, baseType: !90, size: 32, offset: 64)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !339, file: !138, line: 42, baseType: !90, size: 32, offset: 96)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !339, file: !138, line: 43, baseType: !90, size: 32, offset: 128)
!346 = !DILocalVariable(name: "flash", scope: !333, file: !2, line: 59, type: !289)
!347 = distinct !DIAssignID()
!348 = !DILocation(line: 0, scope: !333)
!349 = distinct !DIAssignID()
!350 = !DILocation(line: 57, column: 5, scope: !333)
!351 = !DILocation(line: 58, column: 5, scope: !333)
!352 = !DILocation(line: 59, column: 44, scope: !333)
!353 = !DILocation(line: 61, column: 8, scope: !333)
!354 = !DILocation(line: 61, column: 11, scope: !333, atomGroup: 2, atomRank: 1)
!355 = distinct !DIAssignID()
!356 = !DILocation(line: 62, column: 8, scope: !333)
!357 = !DILocation(line: 62, column: 11, scope: !333, atomGroup: 3, atomRank: 1)
!358 = distinct !DIAssignID()
!359 = !DILocation(line: 63, column: 11, scope: !333, atomGroup: 4, atomRank: 1)
!360 = distinct !DIAssignID()
!361 = !DILocation(line: 64, column: 8, scope: !333)
!362 = !DILocation(line: 64, column: 11, scope: !333, atomGroup: 5, atomRank: 1)
!363 = distinct !DIAssignID()
!364 = !DILocation(line: 65, column: 5, scope: !333)
!365 = !DILocation(line: 66, column: 47, scope: !333)
!366 = !DILocation(line: 66, column: 5, scope: !333)
!367 = !DILocation(line: 67, column: 1, scope: !333)
!368 = !DILocation(line: 67, column: 1, scope: !333, atomGroup: 6, atomRank: 1)
!369 = !DISubprogram(name: "FlashAnim_Scroll", scope: !138, file: !138, line: 115, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !316, !318, !372, !373, !373, !272, !272}
!372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 64)
!373 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !272, size: 64)
!374 = distinct !DISubprogram(name: "DcMenu_DrawPlates", scope: !2, file: !2, line: 71, type: !375, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !377, keyInstructions: true)
!375 = !DISubroutineType(types: !376)
!376 = !{null, !316}
!377 = !{!378, !379, !380, !384}
!378 = !DILocalVariable(name: "flash", arg: 1, scope: !374, file: !2, line: 71, type: !316)
!379 = !DILocalVariable(name: "uv", scope: !374, file: !2, line: 72, type: !338)
!380 = !DILocalVariable(name: "name", scope: !374, file: !2, line: 73, type: !381)
!381 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2048, elements: !382)
!382 = !{!383}
!383 = !DISubrange(count: 256)
!384 = !DILocalVariable(name: "i", scope: !374, file: !2, line: 74, type: !90)
!385 = distinct !DIAssignID()
!386 = distinct !DIAssignID()
!387 = distinct !DIAssignID()
!388 = !DILocation(line: 0, scope: !374)
!389 = distinct !DIAssignID()
!390 = !DILocation(line: 72, column: 5, scope: !374)
!391 = !DILocation(line: 73, column: 5, scope: !374)
!392 = !DILocation(line: 88, column: 19, scope: !393, atomGroup: 14, atomRank: 1)
!393 = distinct !DILexicalBlock(scope: !394, file: !2, line: 87, column: 16)
!394 = distinct !DILexicalBlock(scope: !395, file: !2, line: 82, column: 20)
!395 = distinct !DILexicalBlock(scope: !396, file: !2, line: 77, column: 13)
!396 = distinct !DILexicalBlock(scope: !397, file: !2, line: 76, column: 29)
!397 = distinct !DILexicalBlock(scope: !374, file: !2, line: 76, column: 5)
!398 = distinct !DIAssignID()
!399 = !DILocation(line: 89, column: 19, scope: !393, atomGroup: 15, atomRank: 1)
!400 = distinct !DIAssignID()
!401 = !DILocation(line: 90, column: 19, scope: !393, atomGroup: 16, atomRank: 1)
!402 = distinct !DIAssignID()
!403 = !DILocation(line: 91, column: 19, scope: !393, atomGroup: 17, atomRank: 1)
!404 = distinct !DIAssignID()
!405 = !DILocation(line: 93, column: 9, scope: !396)
!406 = !DILocalVariable(name: "ref", scope: !407, file: !2, line: 13, type: !283)
!407 = distinct !DISubprogram(name: "DcMenu_SetUv", scope: !2, file: !2, line: 12, type: !408, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !410, keyInstructions: true)
!408 = !DISubroutineType(types: !409)
!409 = !{null, !316, !317, !317, !372}
!410 = !{!411, !412, !413, !414, !406}
!411 = !DILocalVariable(name: "flash", arg: 1, scope: !407, file: !2, line: 12, type: !316)
!412 = !DILocalVariable(name: "parent", arg: 2, scope: !407, file: !2, line: 12, type: !317)
!413 = !DILocalVariable(name: "name", arg: 3, scope: !407, file: !2, line: 12, type: !317)
!414 = !DILocalVariable(name: "uv", arg: 4, scope: !407, file: !2, line: 12, type: !372)
!415 = !DILocation(line: 0, scope: !407, inlinedAt: !416)
!416 = distinct !DILocation(line: 94, column: 9, scope: !396)
!417 = !DILocation(line: 13, column: 5, scope: !407, inlinedAt: !416)
!418 = !DILocation(line: 15, column: 5, scope: !407, inlinedAt: !416)
!419 = !DILocation(line: 16, column: 5, scope: !407, inlinedAt: !416)
!420 = !DILocation(line: 17, column: 1, scope: !407, inlinedAt: !416)
!421 = !DILocation(line: 0, scope: !407, inlinedAt: !422)
!422 = distinct !DILocation(line: 95, column: 9, scope: !396)
!423 = !DILocation(line: 13, column: 5, scope: !407, inlinedAt: !422)
!424 = !DILocation(line: 15, column: 5, scope: !407, inlinedAt: !422)
!425 = !DILocation(line: 16, column: 5, scope: !407, inlinedAt: !422)
!426 = !DILocation(line: 17, column: 1, scope: !407, inlinedAt: !422)
!427 = !DILocation(line: 78, column: 19, scope: !428, atomGroup: 88, atomRank: 1)
!428 = distinct !DILexicalBlock(scope: !395, file: !2, line: 77, column: 21)
!429 = distinct !DIAssignID()
!430 = !DILocation(line: 79, column: 19, scope: !428, atomGroup: 89, atomRank: 1)
!431 = distinct !DIAssignID()
!432 = !DILocation(line: 80, column: 19, scope: !428, atomGroup: 90, atomRank: 1)
!433 = distinct !DIAssignID()
!434 = !DILocation(line: 81, column: 19, scope: !428, atomGroup: 91, atomRank: 1)
!435 = distinct !DIAssignID()
!436 = !DILocation(line: 83, column: 19, scope: !437, atomGroup: 99, atomRank: 1)
!437 = distinct !DILexicalBlock(scope: !394, file: !2, line: 82, column: 28)
!438 = distinct !DIAssignID()
!439 = !DILocation(line: 84, column: 19, scope: !437, atomGroup: 100, atomRank: 1)
!440 = distinct !DIAssignID()
!441 = !DILocation(line: 85, column: 19, scope: !437, atomGroup: 101, atomRank: 1)
!442 = distinct !DIAssignID()
!443 = !DILocation(line: 86, column: 19, scope: !437, atomGroup: 102, atomRank: 1)
!444 = distinct !DIAssignID()
!445 = !DILocation(line: 97, column: 1, scope: !374)
!446 = !DILocation(line: 97, column: 1, scope: !374, atomGroup: 20, atomRank: 1)
!447 = !DISubprogram(name: "sprintf", scope: !138, file: !138, line: 87, type: !448, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!448 = !DISubroutineType(types: !449)
!449 = !{!90, !317, !450, null}
!450 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 64)
!451 = distinct !DISubprogram(name: "DcMenu_LightPlate", scope: !2, file: !2, line: 127, type: !452, scopeLine: 127, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !454, keyInstructions: true)
!452 = !DISubroutineType(types: !453)
!453 = !{null, !238, !90}
!454 = !{!455, !456, !457, !458}
!455 = !DILocalVariable(name: "menu", arg: 1, scope: !451, file: !2, line: 127, type: !238)
!456 = !DILocalVariable(name: "on", arg: 2, scope: !451, file: !2, line: 127, type: !90)
!457 = !DILocalVariable(name: "name", scope: !451, file: !2, line: 128, type: !381)
!458 = !DILocalVariable(name: "flash", scope: !451, file: !2, line: 129, type: !289)
!459 = distinct !DIAssignID()
!460 = distinct !DIAssignID()
!461 = !DILocation(line: 0, scope: !451)
!462 = !DILocation(line: 128, column: 5, scope: !451)
!463 = !DILocation(line: 129, column: 44, scope: !451)
!464 = !DILocation(line: 131, column: 38, scope: !451)
!465 = !DILocation(line: 0, scope: !223, inlinedAt: !466)
!466 = distinct !DILocation(line: 131, column: 20, scope: !451)
!467 = !DILocation(line: 32, column: 15, scope: !232, inlinedAt: !466, atomGroup: 1, atomRank: 2)
!468 = !DILocation(line: 32, column: 15, scope: !232, inlinedAt: !466, atomGroup: 1, atomRank: 1)
!469 = !DILocation(line: 131, column: 18, scope: !451, atomGroup: 2, atomRank: 1)
!470 = !DILocation(line: 132, column: 52, scope: !451)
!471 = !DILocation(line: 132, column: 5, scope: !451)
!472 = !DILocalVariable(name: "ref", scope: !473, file: !2, line: 102, type: !283)
!473 = distinct !DISubprogram(name: "DcMenu_LightClip", scope: !2, file: !2, line: 101, type: !474, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !476, keyInstructions: true)
!474 = !DISubroutineType(types: !475)
!475 = !{null, !316, !317, !90}
!476 = !{!477, !478, !479, !472}
!477 = !DILocalVariable(name: "flash", arg: 1, scope: !473, file: !2, line: 101, type: !316)
!478 = !DILocalVariable(name: "name", arg: 2, scope: !473, file: !2, line: 101, type: !317)
!479 = !DILocalVariable(name: "on", arg: 3, scope: !473, file: !2, line: 101, type: !90)
!480 = !DILocation(line: 0, scope: !473, inlinedAt: !481)
!481 = distinct !DILocation(line: 133, column: 5, scope: !451)
!482 = !DILocation(line: 102, column: 5, scope: !473, inlinedAt: !481)
!483 = !DILocation(line: 104, column: 5, scope: !473, inlinedAt: !481)
!484 = !DILocation(line: 105, column: 9, scope: !485, inlinedAt: !481, atomGroup: 1, atomRank: 2)
!485 = distinct !DILexicalBlock(scope: !473, file: !2, line: 105, column: 9)
!486 = !DILocation(line: 0, scope: !485, inlinedAt: !481)
!487 = !DILocation(line: 110, column: 1, scope: !473, inlinedAt: !481)
!488 = !DILocation(line: 134, column: 1, scope: !451)
!489 = !DILocation(line: 134, column: 1, scope: !451, atomGroup: 3, atomRank: 1)
!490 = distinct !DISubprogram(name: "DcMenu_ResetBlink", scope: !2, file: !2, line: 137, type: !491, scopeLine: 137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !494, keyInstructions: true)
!491 = !DISubroutineType(types: !492)
!492 = !{null, !493}
!493 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !245, size: 64)
!494 = !{!495}
!495 = !DILocalVariable(name: "view", arg: 1, scope: !490, file: !2, line: 137, type: !493)
!496 = !DILocation(line: 0, scope: !490)
!497 = !DILocation(line: 138, column: 19, scope: !490, atomGroup: 1, atomRank: 2)
!498 = !DILocation(line: 138, column: 11, scope: !490)
!499 = !DILocation(line: 138, column: 17, scope: !490, atomGroup: 1, atomRank: 1)
!500 = !DILocation(line: 139, column: 1, scope: !490, atomGroup: 2, atomRank: 1)
!501 = !DISubprogram(name: "Rand_Range", scope: !138, file: !138, line: 98, type: !502, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!502 = !DISubroutineType(types: !503)
!503 = !{!135, !135}
!504 = distinct !DISubprogram(name: "DcMenu_Start", scope: !2, file: !2, line: 145, type: !452, scopeLine: 145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !505, keyInstructions: true)
!505 = !{!506, !507}
!506 = !DILocalVariable(name: "menu", arg: 1, scope: !504, file: !2, line: 145, type: !238)
!507 = !DILocalVariable(name: "visits", arg: 2, scope: !504, file: !2, line: 145, type: !90)
!508 = !DILocation(line: 0, scope: !504)
!509 = !DILocation(line: 0, scope: !490, inlinedAt: !510)
!510 = distinct !DILocation(line: 146, column: 5, scope: !504)
!511 = !DILocation(line: 138, column: 19, scope: !490, inlinedAt: !510, atomGroup: 1, atomRank: 2)
!512 = !DILocation(line: 138, column: 11, scope: !490, inlinedAt: !510)
!513 = !DILocation(line: 138, column: 17, scope: !490, inlinedAt: !510, atomGroup: 1, atomRank: 1)
!514 = !DILocation(line: 147, column: 37, scope: !515)
!515 = distinct !DILexicalBlock(scope: !504, file: !2, line: 147, column: 9)
!516 = !DILocation(line: 147, column: 49, scope: !515)
!517 = !DILocation(line: 147, column: 57, scope: !515)
!518 = !DILocation(line: 147, column: 57, scope: !515, atomGroup: 1, atomRank: 2)
!519 = !DILocation(line: 0, scope: !515)
!520 = !DILocation(line: 147, column: 9, scope: !515, atomGroup: 1, atomRank: 1)
!521 = !DILocation(line: 148, column: 25, scope: !522, atomGroup: 2, atomRank: 1)
!522 = distinct !DILexicalBlock(scope: !515, file: !2, line: 147, column: 63)
!523 = !DILocation(line: 149, column: 55, scope: !522)
!524 = !DILocation(line: 149, column: 55, scope: !522, atomGroup: 3, atomRank: 2)
!525 = !DILocation(line: 149, column: 55, scope: !522, atomGroup: 3, atomRank: 1)
!526 = !DILocation(line: 150, column: 5, scope: !522)
!527 = !DILocation(line: 151, column: 25, scope: !528, atomGroup: 4, atomRank: 1)
!528 = distinct !DILexicalBlock(scope: !515, file: !2, line: 150, column: 12)
!529 = !DILocation(line: 153, column: 11, scope: !504)
!530 = !DILocation(line: 153, column: 18, scope: !504, atomGroup: 5, atomRank: 1)
!531 = !DILocation(line: 154, column: 11, scope: !504)
!532 = !DILocation(line: 154, column: 17, scope: !504, atomGroup: 6, atomRank: 1)
!533 = !DILocation(line: 155, column: 50, scope: !504)
!534 = !DILocation(line: 155, column: 62, scope: !504)
!535 = !DILocation(line: 155, column: 62, scope: !504, atomGroup: 7, atomRank: 2)
!536 = !DILocation(line: 155, column: 11, scope: !504)
!537 = !DILocation(line: 155, column: 18, scope: !504, atomGroup: 7, atomRank: 1)
!538 = !DILocation(line: 156, column: 5, scope: !504, atomGroup: 8, atomRank: 1)
!539 = !DILocation(line: 158, column: 22, scope: !540, atomGroup: 9, atomRank: 1)
!540 = distinct !DILexicalBlock(scope: !504, file: !2, line: 156, column: 27)
!541 = !DILocation(line: 159, column: 9, scope: !540, atomGroup: 10, atomRank: 1)
!542 = !DILocation(line: 161, column: 15, scope: !540)
!543 = !DILocation(line: 161, column: 25, scope: !540, atomGroup: 11, atomRank: 1)
!544 = !DILocation(line: 162, column: 9, scope: !540, atomGroup: 12, atomRank: 1)
!545 = !DILocation(line: 164, column: 15, scope: !540)
!546 = !DILocation(line: 164, column: 25, scope: !540, atomGroup: 13, atomRank: 1)
!547 = !DILocation(line: 165, column: 9, scope: !540, atomGroup: 14, atomRank: 1)
!548 = !DILocation(line: 167, column: 15, scope: !540)
!549 = !DILocation(line: 167, column: 25, scope: !540, atomGroup: 15, atomRank: 1)
!550 = !DILocation(line: 168, column: 9, scope: !540, atomGroup: 16, atomRank: 1)
!551 = !DILocation(line: 170, column: 1, scope: !504, atomGroup: 17, atomRank: 1)
!552 = distinct !DISubprogram(name: "DcMenu_Update", scope: !2, file: !2, line: 173, type: !236, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !553, keyInstructions: true)
!553 = !{!554}
!554 = !DILocalVariable(name: "menu", arg: 1, scope: !552, file: !2, line: 173, type: !238)
!555 = distinct !DIAssignID()
!556 = distinct !DIAssignID()
!557 = !DILocation(line: 0, scope: !552)
!558 = !DILocation(line: 174, column: 26, scope: !552)
!559 = !DILocation(line: 174, column: 5, scope: !552)
!560 = !DILocation(line: 175, column: 17, scope: !561)
!561 = distinct !DILexicalBlock(scope: !552, file: !2, line: 175, column: 9)
!562 = !DILocation(line: 175, column: 23, scope: !561)
!563 = !DILocation(line: 175, column: 23, scope: !561, atomGroup: 1, atomRank: 2)
!564 = !DILocation(line: 175, column: 9, scope: !561, atomGroup: 1, atomRank: 1)
!565 = !DILocation(line: 176, column: 58, scope: !566)
!566 = distinct !DILexicalBlock(scope: !561, file: !2, line: 175, column: 29)
!567 = !DILocation(line: 176, column: 70, scope: !566)
!568 = !DILocation(line: 0, scope: !504, inlinedAt: !569)
!569 = distinct !DILocation(line: 176, column: 9, scope: !566)
!570 = !DILocation(line: 0, scope: !490, inlinedAt: !571)
!571 = distinct !DILocation(line: 146, column: 5, scope: !504, inlinedAt: !569)
!572 = !DILocation(line: 138, column: 19, scope: !490, inlinedAt: !571, atomGroup: 1, atomRank: 2)
!573 = !DILocation(line: 138, column: 11, scope: !490, inlinedAt: !571)
!574 = !DILocation(line: 138, column: 17, scope: !490, inlinedAt: !571, atomGroup: 1, atomRank: 1)
!575 = !DILocation(line: 147, column: 37, scope: !515, inlinedAt: !569)
!576 = !DILocation(line: 147, column: 49, scope: !515, inlinedAt: !569)
!577 = !DILocation(line: 147, column: 57, scope: !515, inlinedAt: !569)
!578 = !DILocation(line: 147, column: 57, scope: !515, inlinedAt: !569, atomGroup: 1, atomRank: 2)
!579 = !DILocation(line: 0, scope: !515, inlinedAt: !569)
!580 = !DILocation(line: 147, column: 9, scope: !515, inlinedAt: !569, atomGroup: 1, atomRank: 1)
!581 = !DILocation(line: 148, column: 25, scope: !522, inlinedAt: !569, atomGroup: 2, atomRank: 1)
!582 = !DILocation(line: 149, column: 55, scope: !522, inlinedAt: !569)
!583 = !DILocation(line: 149, column: 55, scope: !522, inlinedAt: !569, atomGroup: 3, atomRank: 2)
!584 = !DILocation(line: 149, column: 55, scope: !522, inlinedAt: !569, atomGroup: 3, atomRank: 1)
!585 = !DILocation(line: 150, column: 5, scope: !522, inlinedAt: !569)
!586 = !DILocation(line: 151, column: 25, scope: !528, inlinedAt: !569, atomGroup: 4, atomRank: 1)
!587 = !DILocation(line: 153, column: 11, scope: !504, inlinedAt: !569)
!588 = !DILocation(line: 153, column: 18, scope: !504, inlinedAt: !569, atomGroup: 5, atomRank: 1)
!589 = !DILocation(line: 154, column: 11, scope: !504, inlinedAt: !569)
!590 = !DILocation(line: 154, column: 17, scope: !504, inlinedAt: !569, atomGroup: 6, atomRank: 1)
!591 = !DILocation(line: 155, column: 50, scope: !504, inlinedAt: !569)
!592 = !DILocation(line: 155, column: 62, scope: !504, inlinedAt: !569)
!593 = !DILocation(line: 155, column: 62, scope: !504, inlinedAt: !569, atomGroup: 7, atomRank: 2)
!594 = !DILocation(line: 155, column: 11, scope: !504, inlinedAt: !569)
!595 = !DILocation(line: 155, column: 18, scope: !504, inlinedAt: !569, atomGroup: 7, atomRank: 1)
!596 = !DILocation(line: 156, column: 5, scope: !504, inlinedAt: !569, atomGroup: 8, atomRank: 1)
!597 = !DILocation(line: 158, column: 22, scope: !540, inlinedAt: !569, atomGroup: 9, atomRank: 1)
!598 = !DILocation(line: 159, column: 9, scope: !540, inlinedAt: !569, atomGroup: 10, atomRank: 1)
!599 = !DILocation(line: 161, column: 25, scope: !540, inlinedAt: !569, atomGroup: 11, atomRank: 1)
!600 = !DILocation(line: 162, column: 9, scope: !540, inlinedAt: !569, atomGroup: 12, atomRank: 1)
!601 = !DILocation(line: 164, column: 25, scope: !540, inlinedAt: !569, atomGroup: 13, atomRank: 1)
!602 = !DILocation(line: 165, column: 9, scope: !540, inlinedAt: !569, atomGroup: 14, atomRank: 1)
!603 = !DILocation(line: 167, column: 25, scope: !540, inlinedAt: !569, atomGroup: 15, atomRank: 1)
!604 = !DILocation(line: 168, column: 9, scope: !540, inlinedAt: !569, atomGroup: 16, atomRank: 1)
!605 = !DILocation(line: 177, column: 21, scope: !566)
!606 = !DILocation(line: 177, column: 21, scope: !566, atomGroup: 2, atomRank: 2)
!607 = !DILocation(line: 177, column: 21, scope: !566, atomGroup: 2, atomRank: 1)
!608 = !DILocation(line: 178, column: 5, scope: !566)
!609 = !DILocation(line: 179, column: 17, scope: !610)
!610 = distinct !DILexicalBlock(scope: !552, file: !2, line: 179, column: 9)
!611 = !DILocation(line: 179, column: 23, scope: !610)
!612 = !DILocation(line: 179, column: 23, scope: !610, atomGroup: 3, atomRank: 2)
!613 = !DILocation(line: 179, column: 9, scope: !610, atomGroup: 3, atomRank: 1)
!614 = !DILocation(line: 180, column: 30, scope: !615)
!615 = distinct !DILexicalBlock(scope: !616, file: !2, line: 180, column: 13)
!616 = distinct !DILexicalBlock(scope: !610, file: !2, line: 179, column: 29)
!617 = !DILocation(line: 180, column: 36, scope: !615)
!618 = !DILocation(line: 180, column: 36, scope: !615, atomGroup: 4, atomRank: 2)
!619 = !DILocation(line: 180, column: 36, scope: !615, atomGroup: 4, atomRank: 1)
!620 = !DILocation(line: 0, scope: !451, inlinedAt: !621)
!621 = distinct !DILocation(line: 181, column: 13, scope: !622)
!622 = distinct !DILexicalBlock(scope: !615, file: !2, line: 180, column: 41)
!623 = !DILocation(line: 128, column: 5, scope: !451, inlinedAt: !621)
!624 = !DILocation(line: 131, column: 38, scope: !451, inlinedAt: !621)
!625 = !DILocation(line: 0, scope: !223, inlinedAt: !626)
!626 = distinct !DILocation(line: 131, column: 20, scope: !451, inlinedAt: !621)
!627 = !DILocation(line: 32, column: 15, scope: !232, inlinedAt: !626, atomGroup: 1, atomRank: 2)
!628 = !DILocation(line: 32, column: 15, scope: !232, inlinedAt: !626, atomGroup: 1, atomRank: 1)
!629 = !DILocation(line: 131, column: 18, scope: !451, inlinedAt: !621, atomGroup: 2, atomRank: 1)
!630 = !DILocation(line: 132, column: 52, scope: !451, inlinedAt: !621)
!631 = !DILocation(line: 132, column: 5, scope: !451, inlinedAt: !621)
!632 = !DILocation(line: 0, scope: !473, inlinedAt: !633)
!633 = distinct !DILocation(line: 133, column: 5, scope: !451, inlinedAt: !621)
!634 = !DILocation(line: 102, column: 5, scope: !473, inlinedAt: !633)
!635 = !DILocation(line: 104, column: 5, scope: !473, inlinedAt: !633)
!636 = !DILocation(line: 0, scope: !485, inlinedAt: !633)
!637 = !DILocation(line: 110, column: 1, scope: !473, inlinedAt: !633)
!638 = !DILocation(line: 134, column: 1, scope: !451, inlinedAt: !621)
!639 = !DILocation(line: 182, column: 36, scope: !622)
!640 = !DILocalVariable(name: "menu", arg: 1, scope: !641, file: !2, line: 20, type: !238)
!641 = distinct !DISubprogram(name: "DcMenu_Say", scope: !2, file: !2, line: 20, type: !452, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !642, keyInstructions: true)
!642 = !{!640, !643}
!643 = !DILocalVariable(name: "line", arg: 2, scope: !641, file: !2, line: 20, type: !90)
!644 = !DILocation(line: 0, scope: !641, inlinedAt: !645)
!645 = distinct !DILocation(line: 182, column: 13, scope: !622)
!646 = !DILocation(line: 21, column: 34, scope: !641, inlinedAt: !645)
!647 = !DILocation(line: 21, column: 28, scope: !641, inlinedAt: !645)
!648 = !DILocation(line: 21, column: 5, scope: !641, inlinedAt: !645)
!649 = !DILocation(line: 22, column: 21, scope: !641, inlinedAt: !645, atomGroup: 1, atomRank: 1)
!650 = !DILocation(line: 183, column: 25, scope: !622)
!651 = !DILocation(line: 183, column: 25, scope: !622, atomGroup: 5, atomRank: 2)
!652 = !DILocation(line: 183, column: 25, scope: !622, atomGroup: 5, atomRank: 1)
!653 = !DILocation(line: 184, column: 9, scope: !622)
!654 = !DILocation(line: 186, column: 17, scope: !655)
!655 = distinct !DILexicalBlock(scope: !552, file: !2, line: 186, column: 9)
!656 = !DILocation(line: 186, column: 23, scope: !655)
!657 = !DILocation(line: 186, column: 23, scope: !655, atomGroup: 6, atomRank: 2)
!658 = !DILocation(line: 186, column: 9, scope: !655, atomGroup: 6, atomRank: 1)
!659 = !DILocation(line: 187, column: 19, scope: !660)
!660 = distinct !DILexicalBlock(scope: !661, file: !2, line: 187, column: 13)
!661 = distinct !DILexicalBlock(scope: !655, file: !2, line: 186, column: 32)
!662 = !DILocation(line: 187, column: 35, scope: !660, atomGroup: 7, atomRank: 1)
!663 = !DILocation(line: 189, column: 25, scope: !664, atomGroup: 10, atomRank: 2)
!664 = distinct !DILexicalBlock(scope: !660, file: !2, line: 188, column: 36)
!665 = !DILocation(line: 189, column: 25, scope: !664, atomGroup: 10, atomRank: 1)
!666 = !DILocation(line: 190, column: 9, scope: !664)
!667 = !DILocation(line: 192, column: 1, scope: !552, atomGroup: 11, atomRank: 1)
!668 = !DISubprogram(name: "Flash_Advance", scope: !138, file: !138, line: 101, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!669 = distinct !DISubprogram(name: "DcMenu_Init", scope: !2, file: !2, line: 207, type: !452, scopeLine: 207, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !670, keyInstructions: true)
!670 = !{!671, !672, !673, !674, !677, !679, !680, !682, !683, !685, !686}
!671 = !DILocalVariable(name: "menu", arg: 1, scope: !669, file: !2, line: 207, type: !238)
!672 = !DILocalVariable(name: "section", arg: 2, scope: !669, file: !2, line: 207, type: !90)
!673 = !DILocalVariable(name: "res", scope: !669, file: !2, line: 208, type: !136)
!674 = !DILocalVariable(name: "__r2l1", scope: !675, file: !2, line: 234, type: !676)
!675 = distinct !DILexicalBlock(scope: !669, file: !2, line: 234, column: 6)
!676 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 64)
!677 = !DILocalVariable(name: "__r2l2", scope: !675, file: !2, line: 234, type: !678)
!678 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 64)
!679 = !DILocalVariable(name: "__r2l3", scope: !675, file: !2, line: 234, type: !316)
!680 = !DILocalVariable(name: "__r2l4", scope: !681, file: !2, line: 238, type: !136)
!681 = distinct !DILexicalBlock(scope: !669, file: !2, line: 238, column: 6)
!682 = !DILocalVariable(name: "__r2l5", scope: !681, file: !2, line: 238, type: !678)
!683 = !DILocalVariable(name: "__r2l6", scope: !684, file: !2, line: 241, type: !90)
!684 = distinct !DILexicalBlock(scope: !669, file: !2, line: 241, column: 6)
!685 = !DILocalVariable(name: "__r2l7", scope: !684, file: !2, line: 241, type: !121)
!686 = !DILocalVariable(name: "__r2l8", scope: !684, file: !2, line: 241, type: !678)
!687 = distinct !DIAssignID()
!688 = !DILocation(line: 0, scope: !669)
!689 = !DILocation(line: 208, column: 5, scope: !669)
!690 = distinct !DIAssignID()
!691 = !DILocation(line: 210, column: 42, scope: !669)
!692 = !DILocation(line: 210, column: 57, scope: !669)
!693 = !DILocation(line: 210, column: 109, scope: !669)
!694 = !DILocation(line: 210, column: 53, scope: !669, atomGroup: 2, atomRank: 2)
!695 = !DILocation(line: 210, column: 16, scope: !669, atomGroup: 2, atomRank: 1)
!696 = !DILocation(line: 211, column: 31, scope: !669)
!697 = !DILocation(line: 211, column: 17, scope: !669, atomGroup: 3, atomRank: 3)
!698 = !DILocation(line: 211, column: 17, scope: !669, atomGroup: 3, atomRank: 2)
!699 = !DILocation(line: 211, column: 11, scope: !669)
!700 = !DILocation(line: 211, column: 15, scope: !669, atomGroup: 3, atomRank: 1)
!701 = !DILocalVariable(name: "menu", arg: 1, scope: !702, file: !2, line: 196, type: !238)
!702 = distinct !DISubprogram(name: "DcMenu_Section", scope: !2, file: !2, line: 196, type: !703, scopeLine: 196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !705, keyInstructions: true)
!703 = !DISubroutineType(types: !704)
!704 = !{!678, !238, !90, !450}
!705 = !{!701, !706, !707}
!706 = !DILocalVariable(name: "n", arg: 2, scope: !702, file: !2, line: 196, type: !90)
!707 = !DILocalVariable(name: "host", arg: 3, scope: !702, file: !2, line: 196, type: !450)
!708 = !DILocation(line: 0, scope: !702, inlinedAt: !709)
!709 = distinct !DILocation(line: 212, column: 38, scope: !669)
!710 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !709)
!711 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !709)
!712 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !709, atomGroup: 1, atomRank: 3)
!713 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !709, atomGroup: 1, atomRank: 2)
!714 = !DILocation(line: 212, column: 9, scope: !669, atomGroup: 4, atomRank: 1)
!715 = distinct !DIAssignID()
!716 = !DILocation(line: 212, column: 118, scope: !669)
!717 = !DILocation(line: 213, column: 21, scope: !669, atomGroup: 5, atomRank: 2)
!718 = !DILocation(line: 213, column: 11, scope: !669)
!719 = !DILocation(line: 213, column: 16, scope: !669)
!720 = !DILocation(line: 213, column: 19, scope: !669, atomGroup: 5, atomRank: 1)
!721 = !DILocation(line: 0, scope: !702, inlinedAt: !722)
!722 = distinct !DILocation(line: 214, column: 38, scope: !669)
!723 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !722)
!724 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !722)
!725 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !722)
!726 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !722, atomGroup: 1, atomRank: 3)
!727 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !722, atomGroup: 1, atomRank: 2)
!728 = !DILocation(line: 214, column: 9, scope: !669, atomGroup: 6, atomRank: 1)
!729 = distinct !DIAssignID()
!730 = !DILocation(line: 214, column: 117, scope: !669)
!731 = !DILocation(line: 215, column: 27, scope: !669)
!732 = !DILocation(line: 215, column: 33, scope: !669)
!733 = !DILocation(line: 215, column: 16, scope: !669)
!734 = !DILocation(line: 215, column: 23, scope: !669, atomGroup: 7, atomRank: 1)
!735 = !DILocation(line: 216, column: 37, scope: !669, atomGroup: 8, atomRank: 2)
!736 = !DILocation(line: 216, column: 5, scope: !669)
!737 = !DILocation(line: 216, column: 23, scope: !669, atomGroup: 8, atomRank: 1)
!738 = !DILocation(line: 217, column: 33, scope: !669)
!739 = !DILocation(line: 217, column: 37, scope: !669, atomGroup: 9, atomRank: 2)
!740 = !DILocation(line: 217, column: 5, scope: !669)
!741 = !DILocation(line: 217, column: 23, scope: !669, atomGroup: 9, atomRank: 1)
!742 = !DILocation(line: 218, column: 33, scope: !669)
!743 = !DILocation(line: 218, column: 37, scope: !669, atomGroup: 10, atomRank: 2)
!744 = !DILocation(line: 218, column: 5, scope: !669)
!745 = !DILocation(line: 218, column: 23, scope: !669, atomGroup: 10, atomRank: 1)
!746 = !DILocation(line: 219, column: 33, scope: !669)
!747 = !DILocation(line: 219, column: 37, scope: !669, atomGroup: 11, atomRank: 2)
!748 = !DILocation(line: 219, column: 5, scope: !669)
!749 = !DILocation(line: 219, column: 23, scope: !669, atomGroup: 11, atomRank: 1)
!750 = !DILocation(line: 220, column: 33, scope: !669)
!751 = !DILocation(line: 220, column: 37, scope: !669, atomGroup: 12, atomRank: 2)
!752 = !DILocation(line: 220, column: 5, scope: !669)
!753 = !DILocation(line: 220, column: 23, scope: !669, atomGroup: 12, atomRank: 1)
!754 = !DILocation(line: 221, column: 33, scope: !669)
!755 = !DILocation(line: 221, column: 37, scope: !669, atomGroup: 13, atomRank: 2)
!756 = !DILocation(line: 221, column: 5, scope: !669)
!757 = !DILocation(line: 221, column: 23, scope: !669, atomGroup: 13, atomRank: 1)
!758 = !DILocation(line: 0, scope: !702, inlinedAt: !759)
!759 = distinct !DILocation(line: 222, column: 38, scope: !669)
!760 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !759)
!761 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !759)
!762 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !759)
!763 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !759, atomGroup: 1, atomRank: 3)
!764 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !759, atomGroup: 1, atomRank: 2)
!765 = !DILocation(line: 222, column: 9, scope: !669, atomGroup: 14, atomRank: 1)
!766 = distinct !DIAssignID()
!767 = !DILocation(line: 222, column: 121, scope: !669)
!768 = !DILocation(line: 223, column: 27, scope: !669)
!769 = !DILocation(line: 223, column: 33, scope: !669)
!770 = !DILocation(line: 223, column: 5, scope: !669)
!771 = !DILocation(line: 223, column: 23, scope: !669, atomGroup: 15, atomRank: 1)
!772 = !DILocation(line: 224, column: 37, scope: !669, atomGroup: 16, atomRank: 2)
!773 = !DILocation(line: 224, column: 5, scope: !669)
!774 = !DILocation(line: 224, column: 23, scope: !669, atomGroup: 16, atomRank: 1)
!775 = !DILocation(line: 225, column: 33, scope: !669)
!776 = !DILocation(line: 225, column: 37, scope: !669, atomGroup: 17, atomRank: 2)
!777 = !DILocation(line: 225, column: 5, scope: !669)
!778 = !DILocation(line: 225, column: 23, scope: !669, atomGroup: 17, atomRank: 1)
!779 = !DILocation(line: 0, scope: !702, inlinedAt: !780)
!780 = distinct !DILocation(line: 226, column: 38, scope: !669)
!781 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !780)
!782 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !780)
!783 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !780)
!784 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !780, atomGroup: 1, atomRank: 3)
!785 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !780, atomGroup: 1, atomRank: 2)
!786 = !DILocation(line: 226, column: 9, scope: !669, atomGroup: 18, atomRank: 1)
!787 = distinct !DIAssignID()
!788 = !DILocation(line: 226, column: 116, scope: !669)
!789 = !DILocation(line: 227, column: 28, scope: !669)
!790 = !DILocation(line: 227, column: 34, scope: !669)
!791 = !DILocation(line: 227, column: 5, scope: !669)
!792 = !DILocation(line: 227, column: 24, scope: !669, atomGroup: 19, atomRank: 1)
!793 = !DILocation(line: 228, column: 38, scope: !669, atomGroup: 20, atomRank: 2)
!794 = !DILocation(line: 228, column: 5, scope: !669)
!795 = !DILocation(line: 228, column: 24, scope: !669, atomGroup: 20, atomRank: 1)
!796 = !DILocation(line: 229, column: 34, scope: !669)
!797 = !DILocation(line: 229, column: 38, scope: !669, atomGroup: 21, atomRank: 2)
!798 = !DILocation(line: 229, column: 5, scope: !669)
!799 = !DILocation(line: 229, column: 24, scope: !669, atomGroup: 21, atomRank: 1)
!800 = !DILocation(line: 230, column: 34, scope: !669)
!801 = !DILocation(line: 230, column: 38, scope: !669, atomGroup: 22, atomRank: 2)
!802 = !DILocation(line: 230, column: 5, scope: !669)
!803 = !DILocation(line: 230, column: 24, scope: !669, atomGroup: 22, atomRank: 1)
!804 = !DILocation(line: 0, scope: !702, inlinedAt: !805)
!805 = distinct !DILocation(line: 231, column: 38, scope: !669)
!806 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !805)
!807 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !805)
!808 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !805)
!809 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !805, atomGroup: 1, atomRank: 3)
!810 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !805, atomGroup: 1, atomRank: 2)
!811 = !DILocation(line: 231, column: 9, scope: !669, atomGroup: 23, atomRank: 1)
!812 = distinct !DIAssignID()
!813 = !DILocation(line: 231, column: 123, scope: !669)
!814 = !DILocation(line: 232, column: 28, scope: !669)
!815 = !DILocation(line: 232, column: 34, scope: !669)
!816 = !DILocation(line: 232, column: 5, scope: !669)
!817 = !DILocation(line: 232, column: 24, scope: !669, atomGroup: 24, atomRank: 1)
!818 = !DILocation(line: 233, column: 38, scope: !669, atomGroup: 25, atomRank: 2)
!819 = !DILocation(line: 233, column: 5, scope: !669)
!820 = !DILocation(line: 233, column: 24, scope: !669, atomGroup: 25, atomRank: 1)
!821 = !DILocation(line: 0, scope: !675)
!822 = !DILocation(line: 0, scope: !702, inlinedAt: !823)
!823 = distinct !DILocation(line: 234, column: 69, scope: !675)
!824 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !823)
!825 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !823)
!826 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !823)
!827 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !823, atomGroup: 1, atomRank: 3)
!828 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !823, atomGroup: 1, atomRank: 2)
!829 = !DILocation(line: 234, column: 195, scope: !675)
!830 = !DILocation(line: 235, column: 5, scope: !669)
!831 = !DILocation(line: 0, scope: !702, inlinedAt: !832)
!832 = distinct !DILocation(line: 236, column: 23, scope: !669)
!833 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !832)
!834 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !832)
!835 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !832)
!836 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !832, atomGroup: 1, atomRank: 3)
!837 = !DILocation(line: 236, column: 11, scope: !669)
!838 = !DILocation(line: 236, column: 21, scope: !669, atomGroup: 29, atomRank: 1)
!839 = !DILocation(line: 0, scope: !702, inlinedAt: !840)
!840 = distinct !DILocation(line: 237, column: 38, scope: !669)
!841 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !840)
!842 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !840)
!843 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !840, atomGroup: 1, atomRank: 3)
!844 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !840, atomGroup: 1, atomRank: 2)
!845 = !DILocation(line: 237, column: 9, scope: !669, atomGroup: 30, atomRank: 1)
!846 = distinct !DIAssignID()
!847 = !DILocation(line: 237, column: 124, scope: !669)
!848 = !DILocation(line: 238, column: 30, scope: !681, atomGroup: 31, atomRank: 2)
!849 = !DILocation(line: 0, scope: !681)
!850 = !DILocation(line: 0, scope: !702, inlinedAt: !851)
!851 = distinct !DILocation(line: 238, column: 58, scope: !681)
!852 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !851)
!853 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !851)
!854 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !851)
!855 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !851, atomGroup: 1, atomRank: 3)
!856 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !851, atomGroup: 1, atomRank: 2)
!857 = !DILocation(line: 238, column: 161, scope: !681)
!858 = !DILocation(line: 238, column: 140, scope: !681)
!859 = !DILocation(line: 239, column: 5, scope: !669)
!860 = !DILocation(line: 0, scope: !702, inlinedAt: !861)
!861 = distinct !DILocation(line: 240, column: 21, scope: !669)
!862 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !861)
!863 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !861)
!864 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !861)
!865 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !861, atomGroup: 1, atomRank: 3)
!866 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !861, atomGroup: 1, atomRank: 2)
!867 = !DILocation(line: 240, column: 11, scope: !669)
!868 = !DILocation(line: 240, column: 19, scope: !669, atomGroup: 33, atomRank: 1)
!869 = !DILocation(line: 241, column: 41, scope: !684)
!870 = !DILocation(line: 241, column: 30, scope: !684, atomGroup: 34, atomRank: 2)
!871 = !DILocation(line: 0, scope: !684)
!872 = !DILocation(line: 0, scope: !702, inlinedAt: !873)
!873 = distinct !DILocation(line: 241, column: 109, scope: !684)
!874 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !873)
!875 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !873)
!876 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !873, atomGroup: 1, atomRank: 3)
!877 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !873, atomGroup: 1, atomRank: 2)
!878 = !DILocation(line: 241, column: 191, scope: !684)
!879 = !DILocation(line: 242, column: 5, scope: !669)
!880 = !DILocation(line: 243, column: 11, scope: !669)
!881 = !DILocation(line: 243, column: 21, scope: !669, atomGroup: 37, atomRank: 1)
!882 = !DILocation(line: 0, scope: !702, inlinedAt: !883)
!883 = distinct !DILocation(line: 244, column: 17, scope: !669)
!884 = !DILocation(line: 197, column: 42, scope: !702, inlinedAt: !883)
!885 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !883)
!886 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !883)
!887 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !883, atomGroup: 1, atomRank: 3)
!888 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !883, atomGroup: 1, atomRank: 2)
!889 = !DILocation(line: 244, column: 5, scope: !669)
!890 = !DILocation(line: 245, column: 1, scope: !669)
!891 = !DILocation(line: 245, column: 1, scope: !669, atomGroup: 38, atomRank: 1)
!892 = !DISubprogram(name: "Sprite_Unpack", scope: !138, file: !138, line: 92, type: !893, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!893 = !DISubroutineType(types: !894)
!894 = !{!895, !895, !895, !322}
!895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!896 = !DISubprogram(name: "Res_RelocateOffsets", scope: !138, file: !138, line: 94, type: !897, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!897 = !DISubroutineType(types: !898)
!898 = !{null, !895, !895, !895}
!899 = !DISubprogram(name: "Flash_Create", scope: !138, file: !138, line: 99, type: !900, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!900 = !DISubroutineType(types: !901)
!901 = !{null, !316, !895, !895}
!902 = !DISubprogram(name: "Flash_Play", scope: !138, file: !138, line: 103, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!903 = !DISubroutineType(types: !904)
!904 = !{null, !316, !90}
!905 = !DISubprogram(name: "IconWin_Init", scope: !138, file: !138, line: 121, type: !906, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!906 = !DISubroutineType(types: !907)
!907 = !{null, !895, !895}
!908 = !DISubprogram(name: "IconWin_Open", scope: !138, file: !138, line: 122, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!909 = !DISubroutineType(types: !910)
!910 = !{null}
!911 = !DISubprogram(name: "MsgWin_Init", scope: !138, file: !138, line: 116, type: !912, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!912 = !DISubroutineType(types: !913)
!913 = !{null, !895, !895, !90, !90}
!914 = !DISubprogram(name: "MsgWin_Open", scope: !138, file: !138, line: 119, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!915 = !DISubprogram(name: "DcSave_Init", scope: !79, file: !79, line: 448, type: !916, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!916 = !DISubroutineType(types: !917)
!917 = !{null, !895}
!918 = distinct !DISubprogram(name: "DcMenu_Term", scope: !2, file: !2, line: 248, type: !236, scopeLine: 248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !919, keyInstructions: true)
!919 = !{!920}
!920 = !DILocalVariable(name: "menu", arg: 1, scope: !918, file: !2, line: 248, type: !238)
!921 = !DILocation(line: 0, scope: !918)
!922 = !DILocation(line: 249, column: 5, scope: !918)
!923 = !DILocation(line: 250, column: 5, scope: !918)
!924 = !DILocation(line: 251, column: 26, scope: !918)
!925 = !DILocation(line: 251, column: 5, scope: !918)
!926 = !DILocation(line: 252, column: 5, scope: !918)
!927 = !DILocation(line: 253, column: 15, scope: !928)
!928 = distinct !DILexicalBlock(scope: !918, file: !2, line: 253, column: 9)
!929 = !DILocation(line: 253, column: 19, scope: !928, atomGroup: 1, atomRank: 2)
!930 = !DILocation(line: 253, column: 19, scope: !928, atomGroup: 1, atomRank: 1)
!931 = !DILocation(line: 254, column: 19, scope: !932)
!932 = distinct !DILexicalBlock(scope: !928, file: !2, line: 253, column: 25)
!933 = !DILocation(line: 254, column: 9, scope: !932)
!934 = !DILocation(line: 255, column: 19, scope: !932, atomGroup: 2, atomRank: 1)
!935 = !DILocation(line: 256, column: 5, scope: !932)
!936 = !DILocation(line: 257, column: 1, scope: !918, atomGroup: 3, atomRank: 1)
!937 = !DISubprogram(name: "MsgWin_Term", scope: !138, file: !138, line: 117, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!938 = !DISubprogram(name: "IconWin_Term", scope: !138, file: !138, line: 125, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!939 = !DISubprogram(name: "Flash_Destroy", scope: !138, file: !138, line: 100, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!940 = !DISubprogram(name: "DcSave_Term", scope: !79, file: !79, line: 449, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!941 = !DISubprogram(name: "Heap_Free", scope: !138, file: !138, line: 91, type: !916, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!942 = distinct !DISubprogram(name: "DcMenu_Draw", scope: !2, file: !2, line: 260, type: !236, scopeLine: 260, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !943, keyInstructions: true)
!943 = !{!944, !945}
!944 = !DILocalVariable(name: "menu", arg: 1, scope: !942, file: !2, line: 260, type: !238)
!945 = !DILocalVariable(name: "flash", scope: !942, file: !2, line: 261, type: !289)
!946 = distinct !DIAssignID()
!947 = !DILocation(line: 0, scope: !333, inlinedAt: !948)
!948 = distinct !DILocation(line: 264, column: 5, scope: !942)
!949 = distinct !DIAssignID()
!950 = !DILocation(line: 0, scope: !942)
!951 = !DILocation(line: 261, column: 44, scope: !942)
!952 = !DILocation(line: 263, column: 5, scope: !942)
!953 = !DILocation(line: 57, column: 5, scope: !333, inlinedAt: !948)
!954 = !DILocation(line: 58, column: 5, scope: !333, inlinedAt: !948)
!955 = !DILocation(line: 61, column: 8, scope: !333, inlinedAt: !948)
!956 = !DILocation(line: 61, column: 11, scope: !333, inlinedAt: !948, atomGroup: 2, atomRank: 1)
!957 = distinct !DIAssignID()
!958 = !DILocation(line: 62, column: 8, scope: !333, inlinedAt: !948)
!959 = !DILocation(line: 62, column: 11, scope: !333, inlinedAt: !948, atomGroup: 3, atomRank: 1)
!960 = distinct !DIAssignID()
!961 = !DILocation(line: 63, column: 11, scope: !333, inlinedAt: !948, atomGroup: 4, atomRank: 1)
!962 = distinct !DIAssignID()
!963 = !DILocation(line: 64, column: 8, scope: !333, inlinedAt: !948)
!964 = !DILocation(line: 64, column: 11, scope: !333, inlinedAt: !948, atomGroup: 5, atomRank: 1)
!965 = distinct !DIAssignID()
!966 = !DILocation(line: 65, column: 5, scope: !333, inlinedAt: !948)
!967 = !DILocation(line: 66, column: 47, scope: !333, inlinedAt: !948)
!968 = !DILocation(line: 66, column: 5, scope: !333, inlinedAt: !948)
!969 = !DILocation(line: 67, column: 1, scope: !333, inlinedAt: !948)
!970 = !DILocation(line: 265, column: 5, scope: !942)
!971 = !DILocation(line: 266, column: 35, scope: !942)
!972 = !DILocation(line: 266, column: 24, scope: !942)
!973 = !DILocation(line: 266, column: 5, scope: !942)
!974 = !DILocation(line: 267, column: 5, scope: !942)
!975 = !DILocation(line: 268, column: 5, scope: !942)
!976 = !DILocation(line: 269, column: 29, scope: !942)
!977 = !DILocation(line: 269, column: 5, scope: !942)
!978 = !DILocation(line: 270, column: 5, scope: !942)
!979 = !DILocation(line: 271, column: 1, scope: !942, atomGroup: 2, atomRank: 1)
!980 = !DISubprogram(name: "Sprite_DrawPicture", scope: !138, file: !138, line: 93, type: !981, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!981 = !DISubroutineType(types: !982)
!982 = !{null, !895, !90, !90, !90}
!983 = !DISubprogram(name: "IconWin_Draw", scope: !138, file: !138, line: 124, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!984 = !DISubprogram(name: "Flash_Draw", scope: !138, file: !138, line: 102, type: !375, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!985 = !DISubprogram(name: "MsgWin_Draw", scope: !138, file: !138, line: 118, type: !986, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!986 = !DISubroutineType(types: !987)
!987 = !{null, !90, !90, !90}
!988 = !DISubprogram(name: "DcSave_Update", scope: !79, file: !79, line: 451, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!989 = distinct !DISubprogram(name: "DcMenu_UpdateVoice", scope: !2, file: !2, line: 280, type: !236, scopeLine: 280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !990, keyInstructions: true)
!990 = !{!991, !992}
!991 = !DILocalVariable(name: "menu", arg: 1, scope: !989, file: !2, line: 280, type: !238)
!992 = !DILocalVariable(name: "n", scope: !993, file: !2, line: 318, type: !90)
!993 = distinct !DILexicalBlock(scope: !994, file: !2, line: 317, column: 20)
!994 = distinct !DILexicalBlock(scope: !995, file: !2, line: 315, column: 17)
!995 = distinct !DILexicalBlock(scope: !996, file: !2, line: 313, column: 69)
!996 = distinct !DILexicalBlock(scope: !997, file: !2, line: 313, column: 13)
!997 = distinct !DILexicalBlock(scope: !989, file: !2, line: 281, column: 30)
!998 = !DILocation(line: 0, scope: !989)
!999 = !DILocation(line: 281, column: 19, scope: !989)
!1000 = !DILocation(line: 281, column: 19, scope: !989, atomGroup: 1, atomRank: 2)
!1001 = !DILocation(line: 281, column: 5, scope: !989, atomGroup: 1, atomRank: 1)
!1002 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1004)
!1003 = distinct !DISubprogram(name: "DcMenu_VoiceEnded", scope: !2, file: !2, line: 26, type: !327, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, keyInstructions: true)
!1004 = distinct !DILocation(line: 283, column: 14, scope: !1005)
!1005 = distinct !DILexicalBlock(scope: !997, file: !2, line: 283, column: 13)
!1006 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1004, atomGroup: 1, atomRank: 3)
!1007 = !DILocation(line: 284, column: 25, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !1009, file: !2, line: 284, column: 17)
!1009 = distinct !DILexicalBlock(scope: !1005, file: !2, line: 283, column: 69)
!1010 = !DILocation(line: 0, scope: !1005)
!1011 = !DILocation(line: 283, column: 34, scope: !1005, atomGroup: 2, atomRank: 1)
!1012 = !DILocation(line: 283, column: 13, scope: !1005, atomGroup: 3, atomRank: 1)
!1013 = !DILocation(line: 284, column: 37, scope: !1008, atomGroup: 4, atomRank: 1)
!1014 = !DILocation(line: 284, column: 48, scope: !1015)
!1015 = distinct !DILexicalBlock(scope: !1008, file: !2, line: 284, column: 46)
!1016 = !DILocation(line: 284, column: 66, scope: !1015)
!1017 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1018)
!1018 = distinct !DILocation(line: 289, column: 14, scope: !1019)
!1019 = distinct !DILexicalBlock(scope: !997, file: !2, line: 289, column: 13)
!1020 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1018, atomGroup: 1, atomRank: 3)
!1021 = !DILocation(line: 290, column: 25, scope: !1022)
!1022 = distinct !DILexicalBlock(scope: !1023, file: !2, line: 290, column: 17)
!1023 = distinct !DILexicalBlock(scope: !1019, file: !2, line: 289, column: 69)
!1024 = !DILocation(line: 0, scope: !1019)
!1025 = !DILocation(line: 289, column: 34, scope: !1019, atomGroup: 6, atomRank: 1)
!1026 = !DILocation(line: 289, column: 13, scope: !1019, atomGroup: 7, atomRank: 1)
!1027 = !DILocation(line: 290, column: 37, scope: !1022, atomGroup: 8, atomRank: 1)
!1028 = !DILocation(line: 290, column: 48, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 290, column: 46)
!1030 = !DILocation(line: 290, column: 66, scope: !1029)
!1031 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 295, column: 14, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !997, file: !2, line: 295, column: 13)
!1034 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1032, atomGroup: 1, atomRank: 3)
!1035 = !DILocation(line: 296, column: 25, scope: !1036)
!1036 = distinct !DILexicalBlock(scope: !1037, file: !2, line: 296, column: 17)
!1037 = distinct !DILexicalBlock(scope: !1033, file: !2, line: 295, column: 69)
!1038 = !DILocation(line: 0, scope: !1033)
!1039 = !DILocation(line: 295, column: 34, scope: !1033, atomGroup: 10, atomRank: 1)
!1040 = !DILocation(line: 295, column: 13, scope: !1033, atomGroup: 11, atomRank: 1)
!1041 = !DILocation(line: 296, column: 37, scope: !1036, atomGroup: 12, atomRank: 1)
!1042 = !DILocation(line: 296, column: 48, scope: !1043)
!1043 = distinct !DILexicalBlock(scope: !1036, file: !2, line: 296, column: 46)
!1044 = !DILocation(line: 296, column: 66, scope: !1043)
!1045 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1046)
!1046 = distinct !DILocation(line: 301, column: 14, scope: !1047)
!1047 = distinct !DILexicalBlock(scope: !997, file: !2, line: 301, column: 13)
!1048 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1046, atomGroup: 1, atomRank: 3)
!1049 = !DILocation(line: 302, column: 25, scope: !1050)
!1050 = distinct !DILexicalBlock(scope: !1051, file: !2, line: 302, column: 17)
!1051 = distinct !DILexicalBlock(scope: !1047, file: !2, line: 301, column: 69)
!1052 = !DILocation(line: 0, scope: !1047)
!1053 = !DILocation(line: 301, column: 34, scope: !1047, atomGroup: 14, atomRank: 1)
!1054 = !DILocation(line: 301, column: 13, scope: !1047, atomGroup: 15, atomRank: 1)
!1055 = !DILocation(line: 302, column: 37, scope: !1050, atomGroup: 16, atomRank: 1)
!1056 = !DILocation(line: 302, column: 48, scope: !1057)
!1057 = distinct !DILexicalBlock(scope: !1050, file: !2, line: 302, column: 46)
!1058 = !DILocation(line: 302, column: 66, scope: !1057)
!1059 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1060)
!1060 = distinct !DILocation(line: 307, column: 14, scope: !1061)
!1061 = distinct !DILexicalBlock(scope: !997, file: !2, line: 307, column: 13)
!1062 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1060, atomGroup: 1, atomRank: 3)
!1063 = !DILocation(line: 308, column: 25, scope: !1064)
!1064 = distinct !DILexicalBlock(scope: !1065, file: !2, line: 308, column: 17)
!1065 = distinct !DILexicalBlock(scope: !1061, file: !2, line: 307, column: 69)
!1066 = !DILocation(line: 0, scope: !1061)
!1067 = !DILocation(line: 307, column: 34, scope: !1061, atomGroup: 18, atomRank: 1)
!1068 = !DILocation(line: 307, column: 13, scope: !1061, atomGroup: 19, atomRank: 1)
!1069 = !DILocation(line: 308, column: 37, scope: !1064, atomGroup: 20, atomRank: 1)
!1070 = !DILocation(line: 308, column: 48, scope: !1071)
!1071 = distinct !DILexicalBlock(scope: !1064, file: !2, line: 308, column: 46)
!1072 = !DILocation(line: 308, column: 66, scope: !1071)
!1073 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1074)
!1074 = distinct !DILocation(line: 313, column: 14, scope: !996)
!1075 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1074, atomGroup: 1, atomRank: 3)
!1076 = !DILocation(line: 314, column: 25, scope: !1077)
!1077 = distinct !DILexicalBlock(scope: !995, file: !2, line: 314, column: 17)
!1078 = !DILocation(line: 0, scope: !996)
!1079 = !DILocation(line: 313, column: 34, scope: !996, atomGroup: 22, atomRank: 1)
!1080 = !DILocation(line: 313, column: 13, scope: !996, atomGroup: 23, atomRank: 1)
!1081 = !DILocation(line: 314, column: 37, scope: !1077, atomGroup: 24, atomRank: 1)
!1082 = !DILocation(line: 314, column: 48, scope: !1083)
!1083 = distinct !DILexicalBlock(scope: !1077, file: !2, line: 314, column: 46)
!1084 = !DILocation(line: 314, column: 66, scope: !1083)
!1085 = !DILocation(line: 315, column: 23, scope: !994)
!1086 = !DILocation(line: 315, column: 30, scope: !994, atomGroup: 25, atomRank: 2)
!1087 = !DILocation(line: 315, column: 30, scope: !994, atomGroup: 25, atomRank: 1)
!1088 = !DILocation(line: 0, scope: !993)
!1089 = !DILocation(line: 320, column: 23, scope: !1090, atomGroup: 27, atomRank: 1)
!1090 = distinct !DILexicalBlock(scope: !993, file: !2, line: 320, column: 21)
!1091 = !DILocation(line: 323, column: 34, scope: !993)
!1092 = !DILocation(line: 323, column: 21, scope: !993, atomGroup: 29, atomRank: 2)
!1093 = !DILocation(line: 324, column: 17, scope: !993, atomGroup: 30, atomRank: 1)
!1094 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1095)
!1095 = distinct !DILocation(line: 342, column: 14, scope: !1096)
!1096 = distinct !DILexicalBlock(scope: !997, file: !2, line: 342, column: 13)
!1097 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1095, atomGroup: 1, atomRank: 3)
!1098 = !DILocation(line: 343, column: 25, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1100, file: !2, line: 343, column: 17)
!1100 = distinct !DILexicalBlock(scope: !1096, file: !2, line: 342, column: 69)
!1101 = !DILocation(line: 0, scope: !1096)
!1102 = !DILocation(line: 342, column: 34, scope: !1096, atomGroup: 36, atomRank: 1)
!1103 = !DILocation(line: 342, column: 13, scope: !1096, atomGroup: 37, atomRank: 1)
!1104 = !DILocation(line: 343, column: 37, scope: !1099, atomGroup: 38, atomRank: 1)
!1105 = !DILocation(line: 343, column: 48, scope: !1106)
!1106 = distinct !DILexicalBlock(scope: !1099, file: !2, line: 343, column: 46)
!1107 = !DILocation(line: 343, column: 66, scope: !1106)
!1108 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1109)
!1109 = distinct !DILocation(line: 348, column: 14, scope: !1110)
!1110 = distinct !DILexicalBlock(scope: !997, file: !2, line: 348, column: 13)
!1111 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1109, atomGroup: 1, atomRank: 3)
!1112 = !DILocation(line: 349, column: 25, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !1114, file: !2, line: 349, column: 17)
!1114 = distinct !DILexicalBlock(scope: !1110, file: !2, line: 348, column: 69)
!1115 = !DILocation(line: 0, scope: !1110)
!1116 = !DILocation(line: 348, column: 34, scope: !1110, atomGroup: 40, atomRank: 1)
!1117 = !DILocation(line: 348, column: 13, scope: !1110, atomGroup: 41, atomRank: 1)
!1118 = !DILocation(line: 349, column: 37, scope: !1113, atomGroup: 42, atomRank: 1)
!1119 = !DILocation(line: 349, column: 48, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1113, file: !2, line: 349, column: 46)
!1121 = !DILocation(line: 349, column: 66, scope: !1120)
!1122 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1123)
!1123 = distinct !DILocation(line: 354, column: 14, scope: !1124)
!1124 = distinct !DILexicalBlock(scope: !997, file: !2, line: 354, column: 13)
!1125 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1123, atomGroup: 1, atomRank: 3)
!1126 = !DILocation(line: 355, column: 25, scope: !1127)
!1127 = distinct !DILexicalBlock(scope: !1128, file: !2, line: 355, column: 17)
!1128 = distinct !DILexicalBlock(scope: !1124, file: !2, line: 354, column: 69)
!1129 = !DILocation(line: 0, scope: !1124)
!1130 = !DILocation(line: 354, column: 34, scope: !1124, atomGroup: 44, atomRank: 1)
!1131 = !DILocation(line: 354, column: 13, scope: !1124, atomGroup: 45, atomRank: 1)
!1132 = !DILocation(line: 355, column: 37, scope: !1127, atomGroup: 46, atomRank: 1)
!1133 = !DILocation(line: 355, column: 48, scope: !1134)
!1134 = distinct !DILexicalBlock(scope: !1127, file: !2, line: 355, column: 46)
!1135 = !DILocation(line: 355, column: 66, scope: !1134)
!1136 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1137)
!1137 = distinct !DILocation(line: 360, column: 14, scope: !1138)
!1138 = distinct !DILexicalBlock(scope: !997, file: !2, line: 360, column: 13)
!1139 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1137, atomGroup: 1, atomRank: 3)
!1140 = !DILocation(line: 361, column: 25, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1142, file: !2, line: 361, column: 17)
!1142 = distinct !DILexicalBlock(scope: !1138, file: !2, line: 360, column: 69)
!1143 = !DILocation(line: 0, scope: !1138)
!1144 = !DILocation(line: 360, column: 34, scope: !1138, atomGroup: 48, atomRank: 1)
!1145 = !DILocation(line: 360, column: 13, scope: !1138, atomGroup: 49, atomRank: 1)
!1146 = !DILocation(line: 361, column: 37, scope: !1141, atomGroup: 50, atomRank: 1)
!1147 = !DILocation(line: 361, column: 48, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1141, file: !2, line: 361, column: 46)
!1149 = !DILocation(line: 361, column: 66, scope: !1148)
!1150 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1151)
!1151 = distinct !DILocation(line: 366, column: 14, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !997, file: !2, line: 366, column: 13)
!1153 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1151, atomGroup: 1, atomRank: 3)
!1154 = !DILocation(line: 367, column: 25, scope: !1155)
!1155 = distinct !DILexicalBlock(scope: !1156, file: !2, line: 367, column: 17)
!1156 = distinct !DILexicalBlock(scope: !1152, file: !2, line: 366, column: 69)
!1157 = !DILocation(line: 0, scope: !1152)
!1158 = !DILocation(line: 366, column: 34, scope: !1152, atomGroup: 52, atomRank: 1)
!1159 = !DILocation(line: 366, column: 13, scope: !1152, atomGroup: 53, atomRank: 1)
!1160 = !DILocation(line: 367, column: 37, scope: !1155, atomGroup: 54, atomRank: 1)
!1161 = !DILocation(line: 367, column: 48, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !1155, file: !2, line: 367, column: 46)
!1163 = !DILocation(line: 367, column: 66, scope: !1162)
!1164 = !DILocation(line: 368, column: 23, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !1156, file: !2, line: 368, column: 17)
!1166 = !DILocation(line: 368, column: 30, scope: !1165, atomGroup: 55, atomRank: 1)
!1167 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1168)
!1168 = distinct !DILocation(line: 378, column: 13, scope: !1169)
!1169 = distinct !DILexicalBlock(scope: !997, file: !2, line: 378, column: 13)
!1170 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1168, atomGroup: 1, atomRank: 3)
!1171 = !DILocation(line: 378, column: 13, scope: !1169, atomGroup: 59, atomRank: 1)
!1172 = !DILocation(line: 379, column: 26, scope: !1173, atomGroup: 60, atomRank: 2)
!1173 = distinct !DILexicalBlock(scope: !1169, file: !2, line: 378, column: 34)
!1174 = !DILocation(line: 379, column: 13, scope: !1173, atomGroup: 60, atomRank: 1)
!1175 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1176)
!1176 = distinct !DILocation(line: 397, column: 13, scope: !1177)
!1177 = distinct !DILexicalBlock(scope: !997, file: !2, line: 397, column: 13)
!1178 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1176, atomGroup: 1, atomRank: 3)
!1179 = !DILocation(line: 397, column: 13, scope: !1177, atomGroup: 66, atomRank: 1)
!1180 = !DILocation(line: 398, column: 26, scope: !1181, atomGroup: 67, atomRank: 2)
!1181 = distinct !DILexicalBlock(scope: !1177, file: !2, line: 397, column: 34)
!1182 = !DILocation(line: 398, column: 13, scope: !1181, atomGroup: 67, atomRank: 1)
!1183 = !DILocation(line: 27, column: 12, scope: !1003, inlinedAt: !1184)
!1184 = distinct !DILocation(line: 419, column: 13, scope: !1185)
!1185 = distinct !DILexicalBlock(scope: !997, file: !2, line: 419, column: 13)
!1186 = !DILocation(line: 27, column: 29, scope: !1003, inlinedAt: !1184, atomGroup: 1, atomRank: 3)
!1187 = !DILocation(line: 419, column: 13, scope: !1185, atomGroup: 73, atomRank: 1)
!1188 = !DILocation(line: 420, column: 26, scope: !1189, atomGroup: 74, atomRank: 2)
!1189 = distinct !DILexicalBlock(scope: !1185, file: !2, line: 419, column: 34)
!1190 = !DILocation(line: 420, column: 13, scope: !1189, atomGroup: 74, atomRank: 1)
!1191 = !DILocation(line: 21, column: 34, scope: !641, inlinedAt: !1192)
!1192 = !DILocation(line: 0, scope: !997)
!1193 = !DILocation(line: 21, column: 28, scope: !641, inlinedAt: !1192)
!1194 = !DILocation(line: 21, column: 5, scope: !641, inlinedAt: !1192)
!1195 = !DILocation(line: 22, column: 21, scope: !641, inlinedAt: !1192, atomGroup: 137, atomRank: 1)
!1196 = !DILocation(line: 438, column: 1, scope: !989, atomGroup: 80, atomRank: 1)
!1197 = !DISubprogram(name: "Snd_PlaySe", scope: !79, file: !79, line: 11, type: !1198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1198 = !DISubroutineType(types: !1199)
!1199 = !{!90, !135, !90}
!1200 = distinct !DISubprogram(name: "DcMenu_Input", scope: !2, file: !2, line: 452, type: !236, scopeLine: 452, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1201, keyInstructions: true)
!1201 = !{!1202}
!1202 = !DILocalVariable(name: "menu", arg: 1, scope: !1200, file: !2, line: 452, type: !238)
!1203 = distinct !DIAssignID()
!1204 = distinct !DIAssignID()
!1205 = distinct !DIAssignID()
!1206 = distinct !DIAssignID()
!1207 = !DILocation(line: 0, scope: !1200)
!1208 = !DILocation(line: 453, column: 28, scope: !1209)
!1209 = distinct !DILexicalBlock(scope: !1200, file: !2, line: 453, column: 9)
!1210 = !DILocation(line: 453, column: 34, scope: !1209)
!1211 = !DILocation(line: 453, column: 34, scope: !1209, atomGroup: 1, atomRank: 2)
!1212 = !DILocation(line: 453, column: 9, scope: !1209, atomGroup: 1, atomRank: 1)
!1213 = !DILocation(line: 456, column: 15, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !1200, file: !2, line: 456, column: 9)
!1215 = !DILocation(line: 456, column: 21, scope: !1214)
!1216 = !DILocation(line: 456, column: 21, scope: !1214, atomGroup: 3, atomRank: 2)
!1217 = !DILocation(line: 456, column: 21, scope: !1214, atomGroup: 3, atomRank: 1)
!1218 = !DILocation(line: 459, column: 9, scope: !1219)
!1219 = distinct !DILexicalBlock(scope: !1200, file: !2, line: 459, column: 9)
!1220 = !DILocation(line: 459, column: 20, scope: !1219)
!1221 = !DILocation(line: 459, column: 26, scope: !1219)
!1222 = !DILocation(line: 459, column: 26, scope: !1219, atomGroup: 5, atomRank: 2)
!1223 = !DILocation(line: 459, column: 26, scope: !1219, atomGroup: 5, atomRank: 1)
!1224 = !DILocation(line: 462, column: 9, scope: !1225)
!1225 = distinct !DILexicalBlock(scope: !1200, file: !2, line: 462, column: 9)
!1226 = !DILocation(line: 462, column: 9, scope: !1225, atomGroup: 7, atomRank: 2)
!1227 = !DILocation(line: 462, column: 9, scope: !1225, atomGroup: 7, atomRank: 1)
!1228 = !DILocation(line: 465, column: 17, scope: !1229)
!1229 = distinct !DILexicalBlock(scope: !1200, file: !2, line: 465, column: 9)
!1230 = !DILocation(line: 465, column: 28, scope: !1229)
!1231 = !DILocation(line: 465, column: 28, scope: !1229, atomGroup: 9, atomRank: 2)
!1232 = !DILocation(line: 465, column: 28, scope: !1229, atomGroup: 9, atomRank: 1)
!1233 = !DILocation(line: 0, scope: !451, inlinedAt: !1234)
!1234 = distinct !DILocation(line: 466, column: 9, scope: !1235)
!1235 = distinct !DILexicalBlock(scope: !1229, file: !2, line: 465, column: 33)
!1236 = !DILocation(line: 128, column: 5, scope: !451, inlinedAt: !1234)
!1237 = !DILocation(line: 129, column: 44, scope: !451, inlinedAt: !1234)
!1238 = !DILocation(line: 131, column: 38, scope: !451, inlinedAt: !1234)
!1239 = !DILocation(line: 0, scope: !223, inlinedAt: !1240)
!1240 = distinct !DILocation(line: 131, column: 20, scope: !451, inlinedAt: !1234)
!1241 = !DILocation(line: 32, column: 15, scope: !232, inlinedAt: !1240, atomGroup: 1, atomRank: 2)
!1242 = !DILocation(line: 32, column: 15, scope: !232, inlinedAt: !1240, atomGroup: 1, atomRank: 1)
!1243 = !DILocation(line: 131, column: 18, scope: !451, inlinedAt: !1234, atomGroup: 2, atomRank: 1)
!1244 = !DILocation(line: 132, column: 52, scope: !451, inlinedAt: !1234)
!1245 = !DILocation(line: 132, column: 5, scope: !451, inlinedAt: !1234)
!1246 = !DILocation(line: 0, scope: !473, inlinedAt: !1247)
!1247 = distinct !DILocation(line: 133, column: 5, scope: !451, inlinedAt: !1234)
!1248 = !DILocation(line: 102, column: 5, scope: !473, inlinedAt: !1247)
!1249 = !DILocation(line: 104, column: 5, scope: !473, inlinedAt: !1247)
!1250 = !DILocation(line: 0, scope: !485, inlinedAt: !1247)
!1251 = !DILocation(line: 110, column: 1, scope: !473, inlinedAt: !1247)
!1252 = !DILocation(line: 134, column: 1, scope: !451, inlinedAt: !1234)
!1253 = !DILocation(line: 467, column: 21, scope: !1235)
!1254 = !DILocation(line: 467, column: 21, scope: !1235, atomGroup: 10, atomRank: 2)
!1255 = !DILocation(line: 0, scope: !451, inlinedAt: !1256)
!1256 = distinct !DILocation(line: 468, column: 9, scope: !1235)
!1257 = !DILocation(line: 128, column: 5, scope: !451, inlinedAt: !1256)
!1258 = !DILocation(line: 0, scope: !223, inlinedAt: !1259)
!1259 = distinct !DILocation(line: 131, column: 20, scope: !451, inlinedAt: !1256)
!1260 = !DILocation(line: 32, column: 15, scope: !232, inlinedAt: !1259, atomGroup: 1, atomRank: 2)
!1261 = !DILocation(line: 32, column: 15, scope: !232, inlinedAt: !1259, atomGroup: 1, atomRank: 1)
!1262 = !DILocation(line: 131, column: 18, scope: !451, inlinedAt: !1256, atomGroup: 2, atomRank: 1)
!1263 = !DILocation(line: 132, column: 52, scope: !451, inlinedAt: !1256)
!1264 = !DILocation(line: 132, column: 5, scope: !451, inlinedAt: !1256)
!1265 = !DILocation(line: 0, scope: !473, inlinedAt: !1266)
!1266 = distinct !DILocation(line: 133, column: 5, scope: !451, inlinedAt: !1256)
!1267 = !DILocation(line: 102, column: 5, scope: !473, inlinedAt: !1266)
!1268 = !DILocation(line: 104, column: 5, scope: !473, inlinedAt: !1266)
!1269 = !DILocation(line: 0, scope: !485, inlinedAt: !1266)
!1270 = !DILocation(line: 110, column: 1, scope: !473, inlinedAt: !1266)
!1271 = !DILocation(line: 134, column: 1, scope: !451, inlinedAt: !1256)
!1272 = !DILocalVariable(name: "menu", arg: 1, scope: !1273, file: !2, line: 441, type: !238)
!1273 = distinct !DISubprogram(name: "DcMenu_SayPlate", scope: !2, file: !2, line: 441, type: !236, scopeLine: 441, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1274, keyInstructions: true)
!1274 = !{!1272}
!1275 = !DILocation(line: 0, scope: !1273, inlinedAt: !1276)
!1276 = distinct !DILocation(line: 469, column: 9, scope: !1235)
!1277 = !DILocation(line: 442, column: 15, scope: !1278, inlinedAt: !1276)
!1278 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 442, column: 9)
!1279 = !DILocation(line: 0, scope: !641, inlinedAt: !1280)
!1280 = distinct !DILocation(line: 447, column: 9, scope: !1281, inlinedAt: !1276)
!1281 = distinct !DILexicalBlock(scope: !1282, file: !2, line: 446, column: 12)
!1282 = distinct !DILexicalBlock(scope: !1278, file: !2, line: 444, column: 16)
!1283 = !DILocation(line: 0, scope: !641, inlinedAt: !1284)
!1284 = distinct !DILocation(line: 443, column: 9, scope: !1285, inlinedAt: !1276)
!1285 = distinct !DILexicalBlock(scope: !1278, file: !2, line: 442, column: 28)
!1286 = !DILocation(line: 0, scope: !641, inlinedAt: !1287)
!1287 = distinct !DILocation(line: 445, column: 9, scope: !1288, inlinedAt: !1276)
!1288 = distinct !DILexicalBlock(scope: !1282, file: !2, line: 444, column: 35)
!1289 = !DILocation(line: 21, column: 34, scope: !641, inlinedAt: !1290)
!1290 = distinct !DILocation(line: 0, scope: !1278, inlinedAt: !1276)
!1291 = !DILocation(line: 21, column: 28, scope: !641, inlinedAt: !1290)
!1292 = !DILocation(line: 22, column: 11, scope: !641, inlinedAt: !1290)
!1293 = !DILocation(line: 442, column: 22, scope: !1278, inlinedAt: !1276, atomGroup: 1, atomRank: 1)
!1294 = !DILocation(line: 21, column: 5, scope: !641, inlinedAt: !1290)
!1295 = !DILocation(line: 22, column: 21, scope: !641, inlinedAt: !1290, atomGroup: 139, atomRank: 1)
!1296 = !DILocation(line: 470, column: 9, scope: !1235)
!1297 = !DILocation(line: 471, column: 5, scope: !1235)
!1298 = !DILocation(line: 471, column: 35, scope: !1299)
!1299 = distinct !DILexicalBlock(scope: !1229, file: !2, line: 471, column: 16)
!1300 = !DILocation(line: 471, column: 35, scope: !1299, atomGroup: 11, atomRank: 2)
!1301 = !DILocation(line: 471, column: 35, scope: !1299, atomGroup: 11, atomRank: 1)
!1302 = !DILocation(line: 472, column: 9, scope: !1303)
!1303 = distinct !DILexicalBlock(scope: !1299, file: !2, line: 471, column: 40)
!1304 = !DILocation(line: 473, column: 15, scope: !1303)
!1305 = !DILocation(line: 473, column: 21, scope: !1303)
!1306 = !DILocation(line: 473, column: 21, scope: !1303, atomGroup: 12, atomRank: 2)
!1307 = !DILocation(line: 473, column: 21, scope: !1303, atomGroup: 12, atomRank: 1)
!1308 = !DILocation(line: 474, column: 9, scope: !1303)
!1309 = !DILocation(line: 475, column: 9, scope: !1303)
!1310 = !DILocation(line: 476, column: 9, scope: !1303)
!1311 = !DILocation(line: 477, column: 5, scope: !1303)
!1312 = !DILocation(line: 477, column: 24, scope: !1313)
!1313 = distinct !DILexicalBlock(scope: !1299, file: !2, line: 477, column: 16)
!1314 = !DILocation(line: 477, column: 36, scope: !1313)
!1315 = !DILocation(line: 477, column: 36, scope: !1313, atomGroup: 13, atomRank: 2)
!1316 = !DILocation(line: 477, column: 36, scope: !1313, atomGroup: 13, atomRank: 1)
!1317 = !DILocation(line: 478, column: 9, scope: !1318)
!1318 = distinct !DILexicalBlock(scope: !1313, file: !2, line: 477, column: 45)
!1319 = !DILocation(line: 479, column: 21, scope: !1318)
!1320 = !DILocation(line: 479, column: 21, scope: !1318, atomGroup: 14, atomRank: 2)
!1321 = !DILocation(line: 479, column: 21, scope: !1318, atomGroup: 14, atomRank: 1)
!1322 = !DILocation(line: 480, column: 19, scope: !1323)
!1323 = distinct !DILexicalBlock(scope: !1318, file: !2, line: 480, column: 13)
!1324 = !DILocation(line: 0, scope: !1323)
!1325 = !DILocation(line: 480, column: 26, scope: !1323, atomGroup: 15, atomRank: 1)
!1326 = !DILocation(line: 487, column: 9, scope: !1318)
!1327 = !DILocation(line: 488, column: 9, scope: !1318)
!1328 = !DILocation(line: 489, column: 5, scope: !1318)
!1329 = !DILocation(line: 489, column: 36, scope: !1330)
!1330 = distinct !DILexicalBlock(scope: !1313, file: !2, line: 489, column: 16)
!1331 = !DILocation(line: 489, column: 36, scope: !1330, atomGroup: 20, atomRank: 2)
!1332 = !DILocation(line: 489, column: 36, scope: !1330, atomGroup: 20, atomRank: 1)
!1333 = !DILocation(line: 490, column: 15, scope: !1334)
!1334 = distinct !DILexicalBlock(scope: !1330, file: !2, line: 489, column: 45)
!1335 = !DILocation(line: 490, column: 22, scope: !1334, atomGroup: 21, atomRank: 1)
!1336 = !DILocation(line: 491, column: 21, scope: !1334)
!1337 = !DILocation(line: 491, column: 21, scope: !1334, atomGroup: 22, atomRank: 2)
!1338 = !DILocation(line: 491, column: 21, scope: !1334, atomGroup: 22, atomRank: 1)
!1339 = !DILocation(line: 492, column: 9, scope: !1334)
!1340 = !DILocation(line: 493, column: 13, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1334, file: !2, line: 493, column: 13)
!1342 = !DILocation(line: 493, column: 24, scope: !1341)
!1343 = !DILocation(line: 493, column: 30, scope: !1341)
!1344 = !DILocation(line: 493, column: 30, scope: !1341, atomGroup: 23, atomRank: 2)
!1345 = !DILocation(line: 493, column: 30, scope: !1341, atomGroup: 23, atomRank: 1)
!1346 = !DILocation(line: 494, column: 13, scope: !1347)
!1347 = distinct !DILexicalBlock(scope: !1341, file: !2, line: 493, column: 35)
!1348 = !DILocation(line: 495, column: 9, scope: !1347)
!1349 = !DILocation(line: 497, column: 5, scope: !1200)
!1350 = !DILocation(line: 498, column: 1, scope: !1200)
!1351 = !DILocation(line: 498, column: 1, scope: !1200, atomGroup: 24, atomRank: 1)
!1352 = !DISubprogram(name: "DcSave_GetState", scope: !79, file: !79, line: 452, type: !327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1353 = !DILocation(line: 0, scope: !1273)
!1354 = !DILocation(line: 442, column: 15, scope: !1278)
!1355 = !DILocation(line: 0, scope: !641, inlinedAt: !1356)
!1356 = distinct !DILocation(line: 447, column: 9, scope: !1281)
!1357 = !DILocation(line: 0, scope: !641, inlinedAt: !1358)
!1358 = distinct !DILocation(line: 443, column: 9, scope: !1285)
!1359 = !DILocation(line: 0, scope: !641, inlinedAt: !1360)
!1360 = distinct !DILocation(line: 445, column: 9, scope: !1288)
!1361 = !DILocation(line: 21, column: 34, scope: !641, inlinedAt: !1362)
!1362 = !DILocation(line: 0, scope: !1278)
!1363 = !DILocation(line: 21, column: 28, scope: !641, inlinedAt: !1362)
!1364 = !DILocation(line: 22, column: 11, scope: !641, inlinedAt: !1362)
!1365 = !DILocation(line: 442, column: 22, scope: !1278, atomGroup: 1, atomRank: 1)
!1366 = !DILocation(line: 21, column: 5, scope: !641, inlinedAt: !1362)
!1367 = !DILocation(line: 22, column: 21, scope: !641, inlinedAt: !1362, atomGroup: 139, atomRank: 1)
!1368 = !DILocation(line: 449, column: 1, scope: !1273, atomGroup: 3, atomRank: 1)
!1369 = distinct !DISubprogram(name: "DcMenu_FlashPlate", scope: !2, file: !2, line: 114, type: !236, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1370, keyInstructions: true)
!1370 = !{!1371, !1372, !1373, !1374}
!1371 = !DILocalVariable(name: "menu", arg: 1, scope: !1369, file: !2, line: 114, type: !238)
!1372 = !DILocalVariable(name: "ref", scope: !1369, file: !2, line: 115, type: !283)
!1373 = !DILocalVariable(name: "name", scope: !1369, file: !2, line: 116, type: !381)
!1374 = !DILocalVariable(name: "flash", scope: !1369, file: !2, line: 117, type: !289)
!1375 = distinct !DIAssignID()
!1376 = !DILocation(line: 0, scope: !1369)
!1377 = distinct !DIAssignID()
!1378 = !DILocation(line: 115, column: 5, scope: !1369)
!1379 = !DILocation(line: 116, column: 5, scope: !1369)
!1380 = !DILocation(line: 119, column: 45, scope: !1369)
!1381 = !DILocation(line: 119, column: 52, scope: !1369)
!1382 = !DILocation(line: 119, column: 5, scope: !1369)
!1383 = !DILocation(line: 120, column: 20, scope: !1369)
!1384 = !DILocation(line: 121, column: 5, scope: !1369)
!1385 = !DILocation(line: 122, column: 5, scope: !1369)
!1386 = !DILocation(line: 123, column: 5, scope: !1369)
!1387 = !DILocation(line: 124, column: 1, scope: !1369)
!1388 = !DILocation(line: 124, column: 1, scope: !1369, atomGroup: 2, atomRank: 1)
!1389 = !DISubprogram(name: "MsgWin_Close", scope: !138, file: !138, line: 120, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1390 = !DISubprogram(name: "DcSave_Start", scope: !79, file: !79, line: 450, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1391 = distinct !DISubprogram(name: "DcMenu_CheckLeave", scope: !2, file: !2, line: 501, type: !1392, scopeLine: 501, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1394, keyInstructions: true)
!1392 = !DISubroutineType(types: !1393)
!1393 = !{!90, !238}
!1394 = !{!1395}
!1395 = !DILocalVariable(name: "menu", arg: 1, scope: !1391, file: !2, line: 501, type: !238)
!1396 = !DILocation(line: 0, scope: !1391)
!1397 = !DILocation(line: 502, column: 15, scope: !1398)
!1398 = distinct !DILexicalBlock(scope: !1391, file: !2, line: 502, column: 9)
!1399 = !DILocation(line: 502, column: 21, scope: !1398)
!1400 = !DILocation(line: 502, column: 21, scope: !1398, atomGroup: 1, atomRank: 2)
!1401 = !DILocation(line: 502, column: 21, scope: !1398, atomGroup: 1, atomRank: 1)
!1402 = !DILocation(line: 503, column: 27, scope: !1403)
!1403 = distinct !DILexicalBlock(scope: !1404, file: !2, line: 503, column: 13)
!1404 = distinct !DILexicalBlock(scope: !1398, file: !2, line: 502, column: 26)
!1405 = !DILocation(line: 503, column: 27, scope: !1403, atomGroup: 2, atomRank: 2)
!1406 = !DILocation(line: 503, column: 13, scope: !1403, atomGroup: 2, atomRank: 1)
!1407 = !DILocation(line: 504, column: 17, scope: !1408)
!1408 = distinct !DILexicalBlock(scope: !1409, file: !2, line: 504, column: 17)
!1409 = distinct !DILexicalBlock(scope: !1403, file: !2, line: 503, column: 33)
!1410 = !DILocation(line: 504, column: 17, scope: !1408, atomGroup: 3, atomRank: 2)
!1411 = !DILocation(line: 504, column: 17, scope: !1408, atomGroup: 3, atomRank: 1)
!1412 = !DILocation(line: 505, column: 27, scope: !1413)
!1413 = distinct !DILexicalBlock(scope: !1414, file: !2, line: 505, column: 21)
!1414 = distinct !DILexicalBlock(scope: !1408, file: !2, line: 504, column: 34)
!1415 = !DILocation(line: 505, column: 34, scope: !1413, atomGroup: 4, atomRank: 2)
!1416 = !DILocation(line: 505, column: 34, scope: !1413, atomGroup: 4, atomRank: 1)
!1417 = !DILocation(line: 506, column: 21, scope: !1418)
!1418 = distinct !DILexicalBlock(scope: !1413, file: !2, line: 505, column: 40)
!1419 = !DILocation(line: 507, column: 17, scope: !1418)
!1420 = !DILocation(line: 508, column: 29, scope: !1414)
!1421 = !DILocation(line: 508, column: 29, scope: !1414, atomGroup: 5, atomRank: 2)
!1422 = !DILocation(line: 508, column: 29, scope: !1414, atomGroup: 5, atomRank: 1)
!1423 = !DILocation(line: 509, column: 40, scope: !1414)
!1424 = !DILocation(line: 509, column: 17, scope: !1414)
!1425 = !DILocation(line: 510, column: 17, scope: !1414)
!1426 = !DILocation(line: 511, column: 17, scope: !1414)
!1427 = !DILocation(line: 512, column: 17, scope: !1414)
!1428 = !DILocation(line: 513, column: 13, scope: !1414)
!1429 = !DILocation(line: 515, column: 13, scope: !1430)
!1430 = distinct !DILexicalBlock(scope: !1404, file: !2, line: 515, column: 13)
!1431 = !DILocation(line: 515, column: 13, scope: !1430, atomGroup: 6, atomRank: 2)
!1432 = !DILocation(line: 515, column: 13, scope: !1430, atomGroup: 6, atomRank: 1)
!1433 = !DILocation(line: 516, column: 13, scope: !1434)
!1434 = distinct !DILexicalBlock(scope: !1430, file: !2, line: 515, column: 33)
!1435 = !DILocation(line: 517, column: 9, scope: !1434)
!1436 = !DILocation(line: 518, column: 19, scope: !1437)
!1437 = distinct !DILexicalBlock(scope: !1404, file: !2, line: 518, column: 13)
!1438 = !DILocation(line: 518, column: 25, scope: !1437)
!1439 = !DILocation(line: 518, column: 25, scope: !1437, atomGroup: 7, atomRank: 2)
!1440 = !DILocation(line: 518, column: 25, scope: !1437, atomGroup: 7, atomRank: 1)
!1441 = !DILocation(line: 519, column: 17, scope: !1442)
!1442 = distinct !DILexicalBlock(scope: !1443, file: !2, line: 519, column: 17)
!1443 = distinct !DILexicalBlock(scope: !1437, file: !2, line: 518, column: 30)
!1444 = !DILocation(line: 519, column: 17, scope: !1442, atomGroup: 8, atomRank: 2)
!1445 = !DILocation(line: 519, column: 17, scope: !1442, atomGroup: 8, atomRank: 1)
!1446 = !DILocation(line: 520, column: 17, scope: !1447)
!1447 = distinct !DILexicalBlock(scope: !1442, file: !2, line: 519, column: 42)
!1448 = !DILocation(line: 521, column: 17, scope: !1447)
!1449 = !DILocation(line: 528, column: 5, scope: !1404)
!1450 = !DILocation(line: 530, column: 1, scope: !1391, atomGroup: 12, atomRank: 1)
!1451 = !DISubprogram(name: "DcSave_IsDone", scope: !79, file: !79, line: 453, type: !327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1452 = !DISubprogram(name: "ColorFade_StartOut", scope: !138, file: !138, line: 140, type: !1453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1453 = !DISubroutineType(types: !1454)
!1454 = !{null, !90, !90, !90, !90}
!1455 = !DISubprogram(name: "Flash_GotoLabel", scope: !138, file: !138, line: 104, type: !474, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1456 = !DISubprogram(name: "IconWin_Close", scope: !138, file: !138, line: 123, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1457 = !DISubprogram(name: "Voice_FadeOutStep", scope: !138, file: !138, line: 128, type: !1458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1458 = !DISubroutineType(types: !1459)
!1459 = !{null, !90}
!1460 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !138, file: !138, line: 145, type: !327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1461 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !138, file: !138, line: 129, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1462 = distinct !DISubprogram(name: "DcMenu_Run", scope: !2, file: !2, line: 535, type: !324, scopeLine: 535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1463, keyInstructions: true)
!1463 = !{!1464}
!1464 = !DILocalVariable(name: "section", arg: 1, scope: !1462, file: !2, line: 535, type: !90)
!1465 = !DILocation(line: 0, scope: !1462)
!1466 = !DILocation(line: 0, scope: !702, inlinedAt: !1467)
!1467 = distinct !DILocation(line: 132, column: 17, scope: !1468, inlinedAt: !1499)
!1468 = distinct !DISubprogram(name: "RefMenu_Run", scope: !53, file: !53, line: 122, type: !324, scopeLine: 122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1469, keyInstructions: true)
!1469 = !{!1470, !1471, !1472, !1473, !1474, !1475, !1476, !1489, !1493, !1494, !1495, !1496, !1497, !1498}
!1470 = !DILocalVariable(name: "section", arg: 1, scope: !1468, file: !53, line: 122, type: !90)
!1471 = !DILocalVariable(name: "menu", scope: !1468, file: !53, line: 123, type: !239)
!1472 = !DILocalVariable(name: "cursor", scope: !1468, file: !53, line: 124, type: !91)
!1473 = !DILocalVariable(name: "result", scope: !1468, file: !53, line: 125, type: !91)
!1474 = !DILocalVariable(name: "leaving", scope: !1468, file: !53, line: 125, type: !91)
!1475 = !DILocalVariable(name: "frames", scope: !1468, file: !53, line: 125, type: !91)
!1476 = !DILocalVariable(name: "codes", scope: !1468, file: !53, line: 127, type: !1477)
!1477 = !DIDerivedType(tag: DW_TAG_typedef, name: "RefCodes", file: !53, line: 16, baseType: !1478)
!1478 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !53, line: 13, size: 288, elements: !1479)
!1479 = !{!1480, !1481, !1482, !1483, !1484, !1485, !1486, !1487, !1488}
!1480 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1478, file: !53, line: 14, baseType: !91, size: 32)
!1481 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !1478, file: !53, line: 14, baseType: !91, size: 32, offset: 32)
!1482 = !DIDerivedType(tag: DW_TAG_member, name: "known", scope: !1478, file: !53, line: 14, baseType: !91, size: 32, offset: 64)
!1483 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1478, file: !53, line: 14, baseType: !91, size: 32, offset: 96)
!1484 = !DIDerivedType(tag: DW_TAG_member, name: "notice", scope: !1478, file: !53, line: 14, baseType: !91, size: 32, offset: 128)
!1485 = !DIDerivedType(tag: DW_TAG_member, name: "clues", scope: !1478, file: !53, line: 14, baseType: !91, size: 32, offset: 160)
!1486 = !DIDerivedType(tag: DW_TAG_member, name: "fromDragon", scope: !1478, file: !53, line: 14, baseType: !91, size: 32, offset: 192)
!1487 = !DIDerivedType(tag: DW_TAG_member, name: "clueRow", scope: !1478, file: !53, line: 14, baseType: !91, size: 32, offset: 224)
!1488 = !DIDerivedType(tag: DW_TAG_member, name: "sequence", scope: !1478, file: !53, line: 15, baseType: !62, size: 32, offset: 256)
!1489 = !DILocalVariable(name: "__r2l9", scope: !1490, file: !53, line: 143, type: !91)
!1490 = distinct !DILexicalBlock(scope: !1491, file: !53, line: 143, column: 10)
!1491 = distinct !DILexicalBlock(scope: !1492, file: !53, line: 135, column: 14)
!1492 = distinct !DILexicalBlock(scope: !1468, file: !53, line: 135, column: 5)
!1493 = !DILocalVariable(name: "__r2l10", scope: !1490, file: !53, line: 143, type: !91)
!1494 = !DILocalVariable(name: "__r2l11", scope: !1490, file: !53, line: 143, type: !91)
!1495 = !DILocalVariable(name: "__r2l12", scope: !1490, file: !53, line: 143, type: !62)
!1496 = !DILocalVariable(name: "__r2l13", scope: !1490, file: !53, line: 143, type: !91)
!1497 = !DILocalVariable(name: "__r2l14", scope: !1490, file: !53, line: 143, type: !91)
!1498 = !DILocalVariable(name: "__r2l15", scope: !1490, file: !53, line: 143, type: !91)
!1499 = distinct !DILocation(line: 537, column: 12, scope: !1462)
!1500 = !DILocalVariable(name: "s", arg: 1, scope: !1501, file: !53, line: 28, type: !1504)
!1501 = distinct !DISubprogram(name: "refEnterButton", scope: !53, file: !53, line: 28, type: !1502, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1505, keyInstructions: true)
!1502 = !DISubroutineType(types: !1503)
!1503 = !{null, !1504, !62}
!1504 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1477, size: 64)
!1505 = !{!1500, !1506, !1507, !1508, !1509, !1510, !1513, !1514}
!1506 = !DILocalVariable(name: "pressed", arg: 2, scope: !1501, file: !53, line: 28, type: !62)
!1507 = !DILocalVariable(name: "key", scope: !1501, file: !53, line: 29, type: !91)
!1508 = !DILocalVariable(name: "button", scope: !1501, file: !53, line: 30, type: !91)
!1509 = !DILocalVariable(name: "i", scope: !1501, file: !53, line: 41, type: !91)
!1510 = !DILocalVariable(name: "expected", scope: !1511, file: !53, line: 42, type: !62)
!1511 = distinct !DILexicalBlock(scope: !1512, file: !53, line: 41, column: 33)
!1512 = distinct !DILexicalBlock(scope: !1501, file: !53, line: 41, column: 5)
!1513 = !DILocalVariable(name: "j", scope: !1511, file: !53, line: 43, type: !91)
!1514 = !DILocalVariable(name: "mask", scope: !1511, file: !53, line: 45, type: !91)
!1515 = !DILocation(line: 0, scope: !1501, inlinedAt: !1516)
!1516 = distinct !DILocation(line: 77, column: 20, scope: !1517, inlinedAt: !1540)
!1517 = distinct !DILexicalBlock(scope: !1518, file: !53, line: 77, column: 13)
!1518 = distinct !DILexicalBlock(scope: !1519, file: !53, line: 76, column: 31)
!1519 = distinct !DILexicalBlock(scope: !1520, file: !53, line: 76, column: 9)
!1520 = distinct !DISubprogram(name: "refCodesInput", scope: !53, file: !53, line: 61, type: !1521, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1523, keyInstructions: true)
!1521 = !DISubroutineType(types: !1522)
!1522 = !{null, !1504, !62, !62}
!1523 = !{!1524, !1525, !1526, !1527, !1528, !1529, !1535, !1538, !1539}
!1524 = !DILocalVariable(name: "s", arg: 1, scope: !1520, file: !53, line: 61, type: !1504)
!1525 = !DILocalVariable(name: "press", arg: 2, scope: !1520, file: !53, line: 61, type: !62)
!1526 = !DILocalVariable(name: "repeat", arg: 3, scope: !1520, file: !53, line: 61, type: !62)
!1527 = !DILocalVariable(name: "mask", scope: !1520, file: !53, line: 80, type: !91)
!1528 = !DILocalVariable(name: "rows", scope: !1520, file: !53, line: 81, type: !91)
!1529 = !DILocalVariable(name: "id", scope: !1530, file: !53, line: 92, type: !91)
!1530 = distinct !DILexicalBlock(scope: !1531, file: !53, line: 91, column: 16)
!1531 = distinct !DILexicalBlock(scope: !1532, file: !53, line: 88, column: 19)
!1532 = distinct !DILexicalBlock(scope: !1533, file: !53, line: 85, column: 13)
!1533 = distinct !DILexicalBlock(scope: !1534, file: !53, line: 83, column: 29)
!1534 = distinct !DILexicalBlock(scope: !1520, file: !53, line: 83, column: 9)
!1535 = !DILocalVariable(name: "oldRules", scope: !1536, file: !53, line: 95, type: !91)
!1536 = distinct !DILexicalBlock(scope: !1537, file: !53, line: 94, column: 24)
!1537 = distinct !DILexicalBlock(scope: !1530, file: !53, line: 94, column: 17)
!1538 = !DILocalVariable(name: "speed", scope: !1530, file: !53, line: 104, type: !91)
!1539 = !DILocalVariable(name: "target", scope: !1530, file: !53, line: 105, type: !91)
!1540 = distinct !DILocation(line: 157, column: 13, scope: !1541, inlinedAt: !1499)
!1541 = distinct !DILexicalBlock(scope: !1542, file: !53, line: 156, column: 25)
!1542 = distinct !DILexicalBlock(scope: !1491, file: !53, line: 156, column: 13)
!1543 = !DILocation(line: 0, scope: !1520, inlinedAt: !1540)
!1544 = !DILocation(line: 0, scope: !1468, inlinedAt: !1499)
!1545 = distinct !DIAssignID()
!1546 = !DILocation(line: 124, column: 48, scope: !1468, inlinedAt: !1499)
!1547 = !DILocation(line: 124, column: 60, scope: !1468, inlinedAt: !1499)
!1548 = !DILocation(line: 124, column: 60, scope: !1468, inlinedAt: !1499, atomGroup: 2, atomRank: 2)
!1549 = !DILocation(line: 126, column: 20, scope: !1550, inlinedAt: !1499, atomGroup: 6, atomRank: 1)
!1550 = distinct !DILexicalBlock(scope: !1468, file: !53, line: 126, column: 9)
!1551 = !DILocation(line: 128, column: 17, scope: !1468, inlinedAt: !1499, atomGroup: 10, atomRank: 2)
!1552 = !DILocation(line: 129, column: 19, scope: !1468, inlinedAt: !1499)
!1553 = !DILocation(line: 129, column: 50, scope: !1468, inlinedAt: !1499, atomGroup: 11, atomRank: 2)
!1554 = !DILocation(line: 130, column: 41, scope: !1468, inlinedAt: !1499)
!1555 = !DILocation(line: 130, column: 56, scope: !1468, inlinedAt: !1499)
!1556 = !DILocation(line: 130, column: 108, scope: !1468, inlinedAt: !1499)
!1557 = !DILocation(line: 130, column: 52, scope: !1468, inlinedAt: !1499, atomGroup: 12, atomRank: 2)
!1558 = !DILocation(line: 131, column: 30, scope: !1468, inlinedAt: !1499)
!1559 = !DILocation(line: 131, column: 16, scope: !1468, inlinedAt: !1499, atomGroup: 13, atomRank: 3)
!1560 = !DILocation(line: 131, column: 16, scope: !1468, inlinedAt: !1499, atomGroup: 13, atomRank: 2)
!1561 = !DILocation(line: 197, column: 51, scope: !702, inlinedAt: !1467)
!1562 = !DILocation(line: 197, column: 97, scope: !702, inlinedAt: !1467)
!1563 = !DILocation(line: 197, column: 47, scope: !702, inlinedAt: !1467, atomGroup: 1, atomRank: 3)
!1564 = !DILocation(line: 197, column: 12, scope: !702, inlinedAt: !1467, atomGroup: 1, atomRank: 2)
!1565 = !DILocation(line: 132, column: 5, scope: !1468, inlinedAt: !1499)
!1566 = !DILocation(line: 133, column: 5, scope: !1468, inlinedAt: !1499)
!1567 = !DILocation(line: 134, column: 5, scope: !1468, inlinedAt: !1499)
!1568 = !DILocation(line: 135, column: 5, scope: !1468, inlinedAt: !1499)
!1569 = !DILocation(line: 143, column: 34, scope: !1490, inlinedAt: !1499, atomGroup: 15, atomRank: 1)
!1570 = !DILocation(line: 125, column: 22, scope: !1468, inlinedAt: !1499, atomGroup: 4, atomRank: 1)
!1571 = !DILocation(line: 136, column: 9, scope: !1491, inlinedAt: !1499)
!1572 = !DILocation(line: 137, column: 9, scope: !1491, inlinedAt: !1499)
!1573 = !DILocation(line: 138, column: 9, scope: !1491, inlinedAt: !1499)
!1574 = !DILocation(line: 139, column: 9, scope: !1491, inlinedAt: !1499)
!1575 = !DILocation(line: 141, column: 9, scope: !1491, inlinedAt: !1499)
!1576 = !DILocation(line: 142, column: 9, scope: !1491, inlinedAt: !1499)
!1577 = !DILocation(line: 58, column: 17, scope: !1578, inlinedAt: !1583, atomGroup: 1, atomRank: 2)
!1578 = distinct !DISubprogram(name: "refActive", scope: !53, file: !53, line: 57, type: !1579, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1581, keyInstructions: true)
!1579 = !DISubroutineType(types: !1580)
!1580 = !{!91}
!1581 = !{!1582}
!1582 = !DILocalVariable(name: "speed", scope: !1578, file: !53, line: 58, type: !91)
!1583 = distinct !DILocation(line: 143, column: 59, scope: !1490, inlinedAt: !1499)
!1584 = !DILocation(line: 0, scope: !1578, inlinedAt: !1583)
!1585 = !DILocation(line: 59, column: 19, scope: !1578, inlinedAt: !1583)
!1586 = !DILocation(line: 59, column: 36, scope: !1578, inlinedAt: !1583)
!1587 = !DILocation(line: 59, column: 44, scope: !1578, inlinedAt: !1583)
!1588 = !DILocation(line: 59, column: 26, scope: !1578, inlinedAt: !1583)
!1589 = !DILocation(line: 59, column: 54, scope: !1578, inlinedAt: !1583)
!1590 = !DILocation(line: 59, column: 86, scope: !1578, inlinedAt: !1583)
!1591 = !DILocation(line: 59, column: 50, scope: !1578, inlinedAt: !1583, atomGroup: 3, atomRank: 2)
!1592 = !DILocation(line: 143, column: 34, scope: !1490, inlinedAt: !1499)
!1593 = !DILocation(line: 143, column: 34, scope: !1490, inlinedAt: !1499, atomGroup: 14, atomRank: 2)
!1594 = !DILocation(line: 0, scope: !1490, inlinedAt: !1499)
!1595 = !DILocation(line: 143, column: 310, scope: !1490, inlinedAt: !1499)
!1596 = !DILocation(line: 144, column: 23, scope: !1491, inlinedAt: !1499)
!1597 = !DILocation(line: 144, column: 23, scope: !1491, inlinedAt: !1499, atomGroup: 22, atomRank: 2)
!1598 = !DILocation(line: 144, column: 42, scope: !1491, inlinedAt: !1499, atomGroup: 22, atomRank: 1)
!1599 = !DILocation(line: 144, column: 9, scope: !1491, inlinedAt: !1499)
!1600 = !DILocation(line: 145, column: 9, scope: !1491, inlinedAt: !1499)
!1601 = !DILocation(line: 146, column: 9, scope: !1491, inlinedAt: !1499)
!1602 = !DILocation(line: 147, column: 9, scope: !1491, inlinedAt: !1499)
!1603 = !DILocation(line: 148, column: 9, scope: !1491, inlinedAt: !1499)
!1604 = !DILocation(line: 149, column: 9, scope: !1491, inlinedAt: !1499)
!1605 = !DILocation(line: 150, column: 21, scope: !1606, inlinedAt: !1499, atomGroup: 24, atomRank: 1)
!1606 = distinct !DILexicalBlock(scope: !1491, file: !53, line: 150, column: 13)
!1607 = !DILocation(line: 150, column: 25, scope: !1606, inlinedAt: !1499)
!1608 = !DILocation(line: 150, column: 25, scope: !1606, inlinedAt: !1499, atomGroup: 25, atomRank: 2)
!1609 = !DILocation(line: 150, column: 21, scope: !1606, inlinedAt: !1499, atomGroup: 25, atomRank: 1)
!1610 = !DILocation(line: 151, column: 25, scope: !1611, inlinedAt: !1499, atomGroup: 27, atomRank: 1)
!1611 = distinct !DILexicalBlock(scope: !1491, file: !53, line: 151, column: 13)
!1612 = !DILocation(line: 151, column: 40, scope: !1611, inlinedAt: !1499)
!1613 = !DILocation(line: 151, column: 40, scope: !1611, inlinedAt: !1499, atomGroup: 29, atomRank: 2)
!1614 = !DILocation(line: 151, column: 37, scope: !1611, inlinedAt: !1499, atomGroup: 29, atomRank: 1)
!1615 = !DILocation(line: 152, column: 13, scope: !1616, inlinedAt: !1499)
!1616 = distinct !DILexicalBlock(scope: !1611, file: !53, line: 151, column: 57)
!1617 = !DILocation(line: 154, column: 9, scope: !1616, inlinedAt: !1499)
!1618 = !DILocation(line: 155, column: 25, scope: !1619, inlinedAt: !1499, atomGroup: 31, atomRank: 1)
!1619 = distinct !DILexicalBlock(scope: !1491, file: !53, line: 155, column: 13)
!1620 = !DILocation(line: 155, column: 28, scope: !1619, inlinedAt: !1499, atomGroup: 32, atomRank: 2)
!1621 = !DILocation(line: 155, column: 37, scope: !1619, inlinedAt: !1499, atomGroup: 33, atomRank: 2)
!1622 = !DILocation(line: 155, column: 42, scope: !1619, inlinedAt: !1499, atomGroup: 33, atomRank: 1)
!1623 = !DILocation(line: 155, column: 46, scope: !1619, inlinedAt: !1499)
!1624 = !DILocation(line: 155, column: 57, scope: !1619, inlinedAt: !1499)
!1625 = !DILocation(line: 155, column: 63, scope: !1619, inlinedAt: !1499)
!1626 = !DILocation(line: 155, column: 63, scope: !1619, inlinedAt: !1499, atomGroup: 34, atomRank: 2)
!1627 = !DILocation(line: 155, column: 42, scope: !1619, inlinedAt: !1499, atomGroup: 34, atomRank: 1)
!1628 = !DILocation(line: 156, column: 13, scope: !1542, inlinedAt: !1499, atomGroup: 36, atomRank: 2)
!1629 = !DILocation(line: 0, scope: !1491, inlinedAt: !1499)
!1630 = !DILocation(line: 156, column: 13, scope: !1542, inlinedAt: !1499, atomGroup: 36, atomRank: 1)
!1631 = !DILocation(line: 157, column: 62, scope: !1541, inlinedAt: !1499)
!1632 = !DILocation(line: 62, column: 15, scope: !1633, inlinedAt: !1540)
!1633 = distinct !DILexicalBlock(scope: !1520, file: !53, line: 62, column: 9)
!1634 = !DILocation(line: 62, column: 15, scope: !1633, inlinedAt: !1540, atomGroup: 1, atomRank: 2)
!1635 = !DILocation(line: 62, column: 15, scope: !1633, inlinedAt: !1540, atomGroup: 1, atomRank: 1)
!1636 = !DILocation(line: 63, column: 21, scope: !1637, inlinedAt: !1540, atomGroup: 2, atomRank: 1)
!1637 = distinct !DILexicalBlock(scope: !1638, file: !53, line: 63, column: 13)
!1638 = distinct !DILexicalBlock(scope: !1633, file: !53, line: 62, column: 29)
!1639 = !DILocation(line: 65, column: 38, scope: !1640, inlinedAt: !1540, atomGroup: 5, atomRank: 2)
!1640 = distinct !DILexicalBlock(scope: !1641, file: !53, line: 65, column: 16)
!1641 = distinct !DILexicalBlock(scope: !1637, file: !53, line: 64, column: 14)
!1642 = !DILocation(line: 65, column: 35, scope: !1640, inlinedAt: !1540, atomGroup: 5, atomRank: 1)
!1643 = !DILocation(line: 68, column: 31, scope: !1644, inlinedAt: !1540, atomGroup: 10, atomRank: 2)
!1644 = distinct !DILexicalBlock(scope: !1640, file: !53, line: 67, column: 18)
!1645 = !DILocation(line: 68, column: 24, scope: !1644, inlinedAt: !1540, atomGroup: 10, atomRank: 1)
!1646 = !DILocation(line: 0, scope: !1637, inlinedAt: !1540)
!1647 = !DILocation(line: 73, column: 9, scope: !1638, inlinedAt: !1540)
!1648 = !DILocation(line: 74, column: 9, scope: !1638, inlinedAt: !1540, atomGroup: 15, atomRank: 1)
!1649 = !DILocation(line: 76, column: 17, scope: !1519, inlinedAt: !1540, atomGroup: 16, atomRank: 1)
!1650 = !DILocation(line: 77, column: 13, scope: !1517, inlinedAt: !1540, atomGroup: 17, atomRank: 2)
!1651 = !DILocation(line: 77, column: 13, scope: !1517, inlinedAt: !1540, atomGroup: 17, atomRank: 1)
!1652 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516)
!1653 = distinct !DILexicalBlock(scope: !1654, file: !53, line: 31, column: 13)
!1654 = distinct !DILexicalBlock(scope: !1655, file: !53, line: 30, column: 48)
!1655 = distinct !DILexicalBlock(scope: !1501, file: !53, line: 30, column: 5)
!1656 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 5, atomRank: 2)
!1657 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 146, atomRank: 2)
!1658 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 5, atomRank: 1)
!1659 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 146, atomRank: 1)
!1660 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 217, atomRank: 1)
!1661 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 151, atomRank: 2)
!1662 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 151, atomRank: 1)
!1663 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 218, atomRank: 2)
!1664 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 218, atomRank: 1)
!1665 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 156, atomRank: 2)
!1666 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 156, atomRank: 1)
!1667 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 220, atomRank: 2)
!1668 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 220, atomRank: 1)
!1669 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 161, atomRank: 2)
!1670 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 161, atomRank: 1)
!1671 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 222, atomRank: 2)
!1672 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 222, atomRank: 1)
!1673 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 166, atomRank: 2)
!1674 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 166, atomRank: 1)
!1675 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 224, atomRank: 2)
!1676 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 224, atomRank: 1)
!1677 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 171, atomRank: 2)
!1678 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 171, atomRank: 1)
!1679 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 226, atomRank: 2)
!1680 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 226, atomRank: 1)
!1681 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 176, atomRank: 2)
!1682 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 176, atomRank: 1)
!1683 = !DILocation(line: 31, column: 23, scope: !1653, inlinedAt: !1516, atomGroup: 228, atomRank: 2)
!1684 = !DILocation(line: 31, column: 13, scope: !1653, inlinedAt: !1516, atomGroup: 228, atomRank: 1)
!1685 = !DILocation(line: 36, column: 16, scope: !1686, inlinedAt: !1516, atomGroup: 14, atomRank: 2)
!1686 = distinct !DILexicalBlock(scope: !1501, file: !53, line: 36, column: 8)
!1687 = !DILocation(line: 36, column: 16, scope: !1686, inlinedAt: !1516, atomGroup: 14, atomRank: 1)
!1688 = !DILocation(line: 38, column: 32, scope: !1501, inlinedAt: !1516)
!1689 = !DILocation(line: 38, column: 38, scope: !1501, inlinedAt: !1516, atomGroup: 18, atomRank: 2)
!1690 = !DILocation(line: 39, column: 9, scope: !1691, inlinedAt: !1516, atomGroup: 19, atomRank: 2)
!1691 = distinct !DILexicalBlock(scope: !1501, file: !53, line: 39, column: 9)
!1692 = !DILocation(line: 39, column: 20, scope: !1691, inlinedAt: !1516, atomGroup: 20, atomRank: 2)
!1693 = !DILocation(line: 39, column: 20, scope: !1691, inlinedAt: !1516, atomGroup: 20, atomRank: 1)
!1694 = !DILocation(line: 0, scope: !1511, inlinedAt: !1516)
!1695 = !DILocation(line: 43, column: 68, scope: !1696, inlinedAt: !1516)
!1696 = distinct !DILexicalBlock(scope: !1511, file: !53, line: 43, column: 9)
!1697 = !DILocation(line: 43, column: 59, scope: !1696, inlinedAt: !1516)
!1698 = !DILocation(line: 43, column: 90, scope: !1696, inlinedAt: !1516)
!1699 = !DILocation(line: 43, column: 65, scope: !1696, inlinedAt: !1516, atomGroup: 181, atomRank: 2)
!1700 = !DILocation(line: 43, column: 65, scope: !1696, inlinedAt: !1516, atomGroup: 189, atomRank: 2)
!1701 = !DILocation(line: 43, column: 65, scope: !1696, inlinedAt: !1516, atomGroup: 213, atomRank: 2)
!1702 = !DILocation(line: 44, column: 25, scope: !1703, inlinedAt: !1516, atomGroup: 33, atomRank: 2)
!1703 = distinct !DILexicalBlock(scope: !1511, file: !53, line: 44, column: 13)
!1704 = !DILocation(line: 44, column: 25, scope: !1703, inlinedAt: !1516, atomGroup: 33, atomRank: 1)
!1705 = !DILocation(line: 45, column: 23, scope: !1511, inlinedAt: !1516)
!1706 = !DILocation(line: 45, column: 34, scope: !1511, inlinedAt: !1516)
!1707 = !DILocation(line: 45, column: 29, scope: !1511, inlinedAt: !1516, atomGroup: 35, atomRank: 2)
!1708 = !DILocation(line: 46, column: 26, scope: !1511, inlinedAt: !1516)
!1709 = !DILocation(line: 46, column: 21, scope: !1511, inlinedAt: !1516, atomGroup: 36, atomRank: 2)
!1710 = !DILocation(line: 47, column: 9, scope: !1511, inlinedAt: !1516)
!1711 = !DILocation(line: 48, column: 13, scope: !1712, inlinedAt: !1516)
!1712 = distinct !DILexicalBlock(scope: !1511, file: !53, line: 48, column: 13)
!1713 = !DILocation(line: 48, column: 13, scope: !1712, inlinedAt: !1516, atomGroup: 37, atomRank: 2)
!1714 = !DILocation(line: 48, column: 13, scope: !1712, inlinedAt: !1516, atomGroup: 37, atomRank: 1)
!1715 = !DILocation(line: 50, column: 13, scope: !1716, inlinedAt: !1516)
!1716 = distinct !DILexicalBlock(scope: !1712, file: !53, line: 49, column: 14)
!1717 = !DILocation(line: 41, column: 28, scope: !1512, inlinedAt: !1516, atomGroup: 41, atomRank: 2)
!1718 = !DILocation(line: 41, column: 23, scope: !1512, inlinedAt: !1516, atomGroup: 24, atomRank: 1)
!1719 = !DILocation(line: 41, column: 5, scope: !1501, inlinedAt: !1516, atomGroup: 25, atomRank: 1)
!1720 = distinct !{!1720, !1721, !1722}
!1721 = !DILocation(line: 41, column: 5, scope: !1501, inlinedAt: !1516)
!1722 = !DILocation(line: 54, column: 5, scope: !1501, inlinedAt: !1516)
!1723 = !DILocation(line: 81, column: 56, scope: !1520, inlinedAt: !1540)
!1724 = !DILocation(line: 81, column: 73, scope: !1520, inlinedAt: !1540)
!1725 = !DILocation(line: 81, column: 63, scope: !1520, inlinedAt: !1540)
!1726 = !DILocation(line: 81, column: 87, scope: !1520, inlinedAt: !1540)
!1727 = !DILocation(line: 81, column: 77, scope: !1520, inlinedAt: !1540)
!1728 = !DILocation(line: 81, column: 101, scope: !1520, inlinedAt: !1540)
!1729 = !DILocation(line: 81, column: 91, scope: !1520, inlinedAt: !1540)
!1730 = !DILocation(line: 82, column: 10, scope: !1731, inlinedAt: !1540, atomGroup: 23, atomRank: 2)
!1731 = distinct !DILexicalBlock(scope: !1520, file: !53, line: 82, column: 9)
!1732 = !DILocation(line: 82, column: 9, scope: !1731, inlinedAt: !1540, atomGroup: 23, atomRank: 1)
!1733 = !DILocation(line: 83, column: 15, scope: !1534, inlinedAt: !1540)
!1734 = !DILocation(line: 83, column: 15, scope: !1534, inlinedAt: !1540, atomGroup: 25, atomRank: 2)
!1735 = !DILocation(line: 83, column: 15, scope: !1534, inlinedAt: !1540, atomGroup: 25, atomRank: 1)
!1736 = !DILocation(line: 84, column: 9, scope: !1533, inlinedAt: !1540)
!1737 = !DILocation(line: 85, column: 21, scope: !1532, inlinedAt: !1540, atomGroup: 26, atomRank: 1)
!1738 = !DILocation(line: 86, column: 27, scope: !1739, inlinedAt: !1540, atomGroup: 28, atomRank: 2)
!1739 = distinct !DILexicalBlock(scope: !1532, file: !53, line: 85, column: 36)
!1740 = !DILocation(line: 86, column: 21, scope: !1739, inlinedAt: !1540, atomGroup: 28, atomRank: 1)
!1741 = !DILocation(line: 88, column: 9, scope: !1739, inlinedAt: !1540)
!1742 = !DILocalVariable(name: "known", arg: 1, scope: !1743, file: !53, line: 22, type: !91)
!1743 = distinct !DISubprogram(name: "refIndex", scope: !53, file: !53, line: 22, type: !1744, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !58, retainedNodes: !1746, keyInstructions: true)
!1744 = !DISubroutineType(types: !1745)
!1745 = !{!91, !91, !91}
!1746 = !{!1742, !1747, !1748}
!1747 = !DILocalVariable(name: "row", arg: 2, scope: !1743, file: !53, line: 22, type: !91)
!1748 = !DILocalVariable(name: "i", scope: !1743, file: !53, line: 23, type: !91)
!1749 = !DILocation(line: 0, scope: !1743, inlinedAt: !1750)
!1750 = distinct !DILocation(line: 92, column: 22, scope: !1530, inlinedAt: !1540)
!1751 = !DILocation(line: 24, column: 20, scope: !1752, inlinedAt: !1750)
!1752 = distinct !DILexicalBlock(scope: !1753, file: !53, line: 24, column: 13)
!1753 = distinct !DILexicalBlock(scope: !1743, file: !53, line: 23, column: 5)
!1754 = !DILocation(line: 24, column: 20, scope: !1752, inlinedAt: !1750, atomGroup: 4, atomRank: 2)
!1755 = !DILocation(line: 24, column: 32, scope: !1752, inlinedAt: !1750, atomGroup: 4, atomRank: 1)
!1756 = !DILocation(line: 24, column: 38, scope: !1752, inlinedAt: !1750, atomGroup: 5, atomRank: 2)
!1757 = !DILocation(line: 24, column: 41, scope: !1752, inlinedAt: !1750, atomGroup: 6, atomRank: 2)
!1758 = !DILocation(line: 24, column: 32, scope: !1752, inlinedAt: !1750, atomGroup: 6, atomRank: 1)
!1759 = !DILocation(line: 24, column: 20, scope: !1752, inlinedAt: !1750, atomGroup: 238, atomRank: 2)
!1760 = !DILocation(line: 24, column: 32, scope: !1752, inlinedAt: !1750, atomGroup: 238, atomRank: 1)
!1761 = !DILocation(line: 24, column: 38, scope: !1752, inlinedAt: !1750, atomGroup: 239, atomRank: 2)
!1762 = !DILocation(line: 24, column: 41, scope: !1752, inlinedAt: !1750, atomGroup: 240, atomRank: 2)
!1763 = !DILocation(line: 24, column: 32, scope: !1752, inlinedAt: !1750, atomGroup: 240, atomRank: 1)
!1764 = !DILocation(line: 24, column: 20, scope: !1752, inlinedAt: !1750, atomGroup: 244, atomRank: 2)
!1765 = !DILocation(line: 24, column: 32, scope: !1752, inlinedAt: !1750, atomGroup: 244, atomRank: 1)
!1766 = !DILocation(line: 24, column: 38, scope: !1752, inlinedAt: !1750, atomGroup: 245, atomRank: 2)
!1767 = !DILocation(line: 24, column: 41, scope: !1752, inlinedAt: !1750, atomGroup: 246, atomRank: 2)
!1768 = !DILocation(line: 24, column: 32, scope: !1752, inlinedAt: !1750, atomGroup: 246, atomRank: 1)
!1769 = !DILocation(line: 24, column: 20, scope: !1752, inlinedAt: !1750, atomGroup: 250, atomRank: 2)
!1770 = !DILocation(line: 24, column: 32, scope: !1752, inlinedAt: !1750, atomGroup: 250, atomRank: 1)
!1771 = !DILocation(line: 0, scope: !1530, inlinedAt: !1540)
!1772 = !DILocation(line: 95, column: 30, scope: !1536, inlinedAt: !1540, atomGroup: 41, atomRank: 2)
!1773 = !DILocation(line: 0, scope: !1536, inlinedAt: !1540)
!1774 = !DILocation(line: 96, column: 59, scope: !1536, inlinedAt: !1540)
!1775 = !DILocation(line: 96, column: 56, scope: !1536, inlinedAt: !1540)
!1776 = !DILocation(line: 96, column: 17, scope: !1536, inlinedAt: !1540)
!1777 = !DILocation(line: 98, column: 22, scope: !1778, inlinedAt: !1540)
!1778 = distinct !DILexicalBlock(scope: !1536, file: !53, line: 98, column: 21)
!1779 = !DILocation(line: 98, column: 22, scope: !1778, inlinedAt: !1540, atomGroup: 43, atomRank: 2)
!1780 = !DILocation(line: 98, column: 21, scope: !1778, inlinedAt: !1540, atomGroup: 43, atomRank: 1)
!1781 = !DILocation(line: 99, column: 21, scope: !1782, inlinedAt: !1540)
!1782 = distinct !DILexicalBlock(scope: !1778, file: !53, line: 98, column: 44)
!1783 = !DILocation(line: 101, column: 17, scope: !1782, inlinedAt: !1540)
!1784 = !DILocation(line: 105, column: 26, scope: !1530, inlinedAt: !1540, atomGroup: 47, atomRank: 2)
!1785 = !DILocation(line: 104, column: 25, scope: !1530, inlinedAt: !1540, atomGroup: 46, atomRank: 2)
!1786 = !DILocation(line: 106, column: 37, scope: !1530, inlinedAt: !1540, atomGroup: 48, atomRank: 2)
!1787 = !DILocation(line: 106, column: 31, scope: !1530, inlinedAt: !1540, atomGroup: 48, atomRank: 1)
!1788 = !DILocation(line: 106, column: 13, scope: !1530, inlinedAt: !1540)
!1789 = !DILocation(line: 107, column: 13, scope: !1530, inlinedAt: !1540)
!1790 = !DILocation(line: 109, column: 18, scope: !1791, inlinedAt: !1540)
!1791 = distinct !DILexicalBlock(scope: !1530, file: !53, line: 109, column: 17)
!1792 = !DILocation(line: 109, column: 18, scope: !1791, inlinedAt: !1540, atomGroup: 50, atomRank: 2)
!1793 = !DILocation(line: 109, column: 17, scope: !1791, inlinedAt: !1540, atomGroup: 50, atomRank: 1)
!1794 = !DILocation(line: 110, column: 17, scope: !1795, inlinedAt: !1540)
!1795 = distinct !DILexicalBlock(scope: !1791, file: !53, line: 109, column: 40)
!1796 = !DILocation(line: 111, column: 17, scope: !1795, inlinedAt: !1540)
!1797 = !DILocation(line: 113, column: 13, scope: !1795, inlinedAt: !1540)
!1798 = !DILocation(line: 115, column: 23, scope: !1799, inlinedAt: !1540)
!1799 = distinct !DILexicalBlock(scope: !1534, file: !53, line: 115, column: 16)
!1800 = !DILocation(line: 115, column: 23, scope: !1799, inlinedAt: !1540, atomGroup: 52, atomRank: 2)
!1801 = !DILocation(line: 115, column: 23, scope: !1799, inlinedAt: !1540, atomGroup: 52, atomRank: 1)
!1802 = !DILocation(line: 116, column: 37, scope: !1803, inlinedAt: !1540)
!1803 = distinct !DILexicalBlock(scope: !1799, file: !53, line: 115, column: 52)
!1804 = !DILocation(line: 116, column: 37, scope: !1803, inlinedAt: !1540, atomGroup: 54, atomRank: 2)
!1805 = !DILocation(line: 116, column: 29, scope: !1803, inlinedAt: !1540, atomGroup: 54, atomRank: 1)
!1806 = !DILocation(line: 116, column: 26, scope: !1803, inlinedAt: !1540)
!1807 = !DILocation(line: 116, column: 68, scope: !1803, inlinedAt: !1540, atomGroup: 53, atomRank: 2)
!1808 = !DILocation(line: 117, column: 9, scope: !1803, inlinedAt: !1540)
!1809 = !DILocation(line: 118, column: 5, scope: !1803, inlinedAt: !1540)
!1810 = !DILocation(line: 160, column: 33, scope: !1811, inlinedAt: !1499)
!1811 = distinct !DILexicalBlock(scope: !1491, file: !53, line: 160, column: 13)
!1812 = !DILocation(line: 160, column: 33, scope: !1811, inlinedAt: !1499, atomGroup: 38, atomRank: 2)
!1813 = !DILocation(line: 160, column: 33, scope: !1811, inlinedAt: !1499, atomGroup: 38, atomRank: 1)
!1814 = !DILocation(line: 162, column: 13, scope: !1815, inlinedAt: !1499)
!1815 = distinct !DILexicalBlock(scope: !1811, file: !53, line: 160, column: 42)
!1816 = !DILocation(line: 163, column: 17, scope: !1817, inlinedAt: !1499)
!1817 = distinct !DILexicalBlock(scope: !1815, file: !53, line: 163, column: 17)
!1818 = !DILocation(line: 163, column: 28, scope: !1817, inlinedAt: !1499)
!1819 = !DILocation(line: 163, column: 34, scope: !1817, inlinedAt: !1499)
!1820 = !DILocation(line: 163, column: 34, scope: !1817, inlinedAt: !1499, atomGroup: 40, atomRank: 2)
!1821 = !DILocation(line: 163, column: 34, scope: !1817, inlinedAt: !1499, atomGroup: 40, atomRank: 1)
!1822 = !DILocation(line: 163, column: 39, scope: !1817, inlinedAt: !1499)
!1823 = !DILocation(line: 164, column: 40, scope: !1824, inlinedAt: !1499)
!1824 = distinct !DILexicalBlock(scope: !1811, file: !53, line: 164, column: 20)
!1825 = !DILocation(line: 164, column: 40, scope: !1824, inlinedAt: !1499, atomGroup: 41, atomRank: 2)
!1826 = !DILocation(line: 164, column: 40, scope: !1824, inlinedAt: !1499, atomGroup: 41, atomRank: 1)
!1827 = !DILocation(line: 165, column: 13, scope: !1828, inlinedAt: !1499)
!1828 = distinct !DILexicalBlock(scope: !1824, file: !53, line: 164, column: 49)
!1829 = !DILocation(line: 166, column: 24, scope: !1830, inlinedAt: !1499, atomGroup: 42, atomRank: 1)
!1830 = distinct !DILexicalBlock(scope: !1828, file: !53, line: 166, column: 17)
!1831 = !DILocation(line: 168, column: 28, scope: !1832, inlinedAt: !1499)
!1832 = distinct !DILexicalBlock(scope: !1824, file: !53, line: 168, column: 20)
!1833 = !DILocation(line: 168, column: 39, scope: !1832, inlinedAt: !1499)
!1834 = !DILocation(line: 168, column: 39, scope: !1832, inlinedAt: !1499, atomGroup: 46, atomRank: 2)
!1835 = !DILocation(line: 168, column: 39, scope: !1832, inlinedAt: !1499, atomGroup: 46, atomRank: 1)
!1836 = !DILocation(line: 169, column: 24, scope: !1837, inlinedAt: !1499, atomGroup: 47, atomRank: 2)
!1837 = distinct !DILexicalBlock(scope: !1832, file: !53, line: 168, column: 50)
!1838 = !DILocation(line: 170, column: 13, scope: !1837, inlinedAt: !1499)
!1839 = !DILocation(line: 171, column: 9, scope: !1837, inlinedAt: !1499)
!1840 = !DILocation(line: 173, column: 5, scope: !1468, inlinedAt: !1499)
!1841 = !DILocation(line: 174, column: 5, scope: !1468, inlinedAt: !1499)
!1842 = !DILocation(line: 175, column: 35, scope: !1468, inlinedAt: !1499)
!1843 = !DILocation(line: 175, column: 47, scope: !1468, inlinedAt: !1499)
!1844 = !DILocation(line: 175, column: 56, scope: !1468, inlinedAt: !1499, atomGroup: 49, atomRank: 1)
!1845 = !DILocation(line: 176, column: 5, scope: !1468, inlinedAt: !1499)
!1846 = !DILocation(line: 177, column: 5, scope: !1468, inlinedAt: !1499)
!1847 = !DILocation(line: 178, column: 5, scope: !1468, inlinedAt: !1499)
!1848 = !DILocation(line: 537, column: 5, scope: !1462, atomGroup: 1, atomRank: 1)
!1849 = !DISubprogram(name: "Flash_ClipSetUv", scope: !138, file: !138, line: 108, type: !1850, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1850 = !DISubroutineType(types: !1851)
!1851 = !{null, !316, !318, !372}
!1852 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !138, file: !138, line: 106, type: !1853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1853 = !DISubroutineType(types: !1854)
!1854 = !{null, !316, !318, !317}
!1855 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !138, file: !138, line: 127, type: !1856, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1856 = !DISubroutineType(types: !1857)
!1857 = !{null, !895, !90, !90}
!1858 = !DISubprogram(name: "Port_WishCodeMask", scope: !53, file: !53, line: 10, type: !1579, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1859 = !DISubprogram(name: "Port_Setting", scope: !53, file: !53, line: 6, type: !1860, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1860 = !DISubroutineType(types: !1861)
!1861 = !{!91, !450, !91}
!1862 = !DISubprogram(name: "Port_RefBegin", scope: !53, file: !53, line: 2, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1863 = !DISubprogram(name: "ColorFade_StartIn", scope: !138, file: !138, line: 139, type: !1453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1864 = !DISubprogram(name: "Gfx_BeginFrame", scope: !138, file: !138, line: 133, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1865 = !DISubprogram(name: "Pad_Update", scope: !1866, file: !1866, line: 145, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1866 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3-navegacion-bulma-20261207")
!1867 = !DISubprogram(name: "ColorFade_Update", scope: !138, file: !138, line: 141, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1868 = !DISubprogram(name: "Snd_Update", scope: !138, file: !138, line: 131, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1869 = !DISubprogram(name: "Port_RefSpeaking", scope: !53, file: !53, line: 140, type: !1870, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1870 = !DISubroutineType(types: !1871)
!1871 = !{null, !91, !91, !91}
!1872 = !DISubprogram(name: "Port_RefDraw", scope: !53, file: !53, line: 2, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1873 = !DISubprogram(name: "Port_RefCodeView", scope: !53, file: !53, line: 8, type: !1874, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1874 = !DISubroutineType(types: !1875)
!1875 = !{null, !91, !91, !91, !62, !91, !91, !91}
!1876 = !DISubprogram(name: "Port_RefPanel", scope: !53, file: !53, line: 3, type: !1877, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1877 = !DISubroutineType(types: !1878)
!1878 = !{null, !91}
!1879 = !DISubprogram(name: "ColorFade_Draw", scope: !138, file: !138, line: 142, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1880 = !DISubprogram(name: "Gfx_EndFrame", scope: !138, file: !138, line: 134, type: !1458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1881 = !DISubprogram(name: "Dma_Flush", scope: !138, file: !138, line: 135, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1882 = !DISubprogram(name: "File_Stub264D90", scope: !138, file: !138, line: 137, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1883 = !DISubprogram(name: "Port_RefEnd", scope: !53, file: !53, line: 2, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1884 = !DISubprogram(name: "Dma_ResetBuffers", scope: !138, file: !138, line: 136, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1885 = !DISubprogram(name: "Port_GameSpeed", scope: !53, file: !53, line: 6, type: !1579, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1886 = !DISubprogram(name: "Port_SettingSave", scope: !53, file: !53, line: 7, type: !1887, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1887 = !DISubroutineType(types: !1888)
!1888 = !{null, !450, !91}
!1889 = !DISubprogram(name: "Port_SettingsFlush", scope: !53, file: !53, line: 6, type: !1579, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1890 = !DISubprogram(name: "Port_GameSpeedSet", scope: !53, file: !53, line: 7, type: !1877, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1891 = !DISubprogram(name: "Port_AudioRefresh", scope: !53, file: !53, line: 7, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

; ModuleID = '/src/src/menu/menu_w_c.c'
source_filename = "/src/src/menu/menu_w_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.EvoTop = type { i32, i32, [1 x %struct.MFlash], i32, [13 x i32], i32, i32, i32, i32, [60 x i8], i32, i32, i32, i32, i32, float }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }

@.str = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !12
@gMenuArc7 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@.str.14 = private unnamed_addr constant [14 x i8] c"mc_bg_cloud_1\00", align 1, !dbg !14
@.str.15 = private unnamed_addr constant [14 x i8] c"mc_bg_cloud_2\00", align 1, !dbg !19
@.str.16 = private unnamed_addr constant [20 x i8] c"mc_guide_cririn_eye\00", align 1, !dbg !21
@.str.17 = private unnamed_addr constant [22 x i8] c"mc_guide_cririn_mouth\00", align 1, !dbg !26
@.str.18 = private unnamed_addr constant [6 x i8] c"fl_in\00", align 1, !dbg !31
@.str.19 = private unnamed_addr constant [15 x i8] c"mc_bg_cloud_%d\00", align 1, !dbg !36
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.20 = private unnamed_addr constant [7 x i8] c"fl_out\00", align 1, !dbg !41
@.str.21 = private unnamed_addr constant [16 x i8] c"fl_evo_z_ets_in\00", align 1, !dbg !46
@.str.22 = private unnamed_addr constant [17 x i8] c"fl_evo_z_ets_out\00", align 1, !dbg !48
@.str.23 = private unnamed_addr constant [10 x i8] c"fl_cancel\00", align 1, !dbg !50
@sPortEvoCardResult = internal unnamed_addr global i32 0, align 4, !dbg !55
@.str.24 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !121
@.str.25 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !126
@.str.26 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !131

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_PlayVoice(ptr noundef captures(none) initializes((188, 192)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !141 {
    #dbg_value(ptr %0, !187, !DIExpression(), !189)
    #dbg_value(i32 %1, !188, !DIExpression(), !189)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !190
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !190
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !191
  tail call void @Voice_PlayWithSubtitle(ptr noundef %5, i32 noundef 34505, i32 noundef %1) #6, !dbg !192
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !193
  store i32 %1, ptr %6, align 4, !dbg !194
  ret void, !dbg !195
}

; Function Attrs: noimplicitfloat
declare !dbg !196 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @EvoTop_Wrap(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !200 {
    #dbg_value(i32 %0, !204, !DIExpression(), !207)
    #dbg_value(i32 %1, !205, !DIExpression(), !207)
    #dbg_value(i32 %2, !206, !DIExpression(), !207)
  %4 = icmp slt i32 %0, %1, !dbg !208
  %5 = icmp sgt i32 %0, %2, !dbg !210
  %6 = select i1 %5, i32 %1, i32 %0, !dbg !210
  %7 = select i1 %4, i32 %2, i32 %6, !dbg !210
    #dbg_value(i32 %7, !204, !DIExpression(), !207)
  ret i32 %7, !dbg !211
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_SetPlate(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !212 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !222
  %4 = alloca [256 x i8], align 16, !DIAssignID !223
    #dbg_assign(i1 poison, !216, !DIExpression(), !223, ptr %4, !DIExpression(), !224)
    #dbg_value(ptr %0, !214, !DIExpression(), !224)
    #dbg_value(i32 %1, !215, !DIExpression(), !224)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !225
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !226
    #dbg_value(ptr addrspace(271) poison, !220, !DIExpression(), !224)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !227
  %7 = load i32, ptr %6, align 4, !dbg !227
  %8 = add nsw i32 %7, 1, !dbg !228
  %9 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str, i32 noundef %8) #6, !dbg !229
    #dbg_assign(i1 poison, !230, !DIExpression(), !222, ptr %3, !DIExpression(), !245)
    #dbg_value(ptr %5, !237, !DIExpression(), !245)
    #dbg_value(ptr %4, !238, !DIExpression(), !245)
    #dbg_value(i32 %1, !239, !DIExpression(), !245)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !247
  call void @Flash_FindLabel(ptr noundef nonnull %5, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #6, !dbg !248
  %10 = icmp eq i32 %1, 0, !dbg !249
  %11 = select i1 %10, ptr @.str.25, ptr @.str.24
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %11) #6, !dbg !251
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !252
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !253
  ret void, !dbg !254
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !255 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_SetPlateText(ptr noundef %0) local_unnamed_addr #0 !dbg !260 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !277
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !278
  %4 = alloca %struct.MFlashUv, align 4, !DIAssignID !279
    #dbg_assign(i1 poison, !265, !DIExpression(), !279, ptr %4, !DIExpression(), !280)
  %5 = alloca [256 x i8], align 16, !DIAssignID !281
    #dbg_assign(i1 poison, !274, !DIExpression(), !281, ptr %5, !DIExpression(), !280)
    #dbg_value(ptr %0, !264, !DIExpression(), !280)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !282
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !283
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !284
    #dbg_value(ptr addrspace(271) poison, !275, !DIExpression(), !280)
    #dbg_value(i32 0, !276, !DIExpression(), !280)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 12
    #dbg_value(i32 0, !276, !DIExpression(), !280)
    #dbg_value(i32 0, !276, !DIExpression(), !280)
  store i32 0, ptr %4, align 4, !dbg !285, !DIAssignID !288
    #dbg_assign(i32 0, !265, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !288, ptr %4, !DIExpression(), !280)
  store i32 0, ptr %7, align 4, !dbg !289, !DIAssignID !290
    #dbg_assign(i32 0, !265, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !290, ptr %7, !DIExpression(), !280)
  store i32 512, ptr %8, align 4, !dbg !291, !DIAssignID !292
    #dbg_assign(i32 512, !265, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !292, ptr %8, !DIExpression(), !280)
  store i32 32, ptr %9, align 4, !dbg !293, !DIAssignID !294
    #dbg_assign(i32 32, !265, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !294, ptr %9, !DIExpression(), !280)
  %10 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 1) #6, !dbg !295
    #dbg_assign(i1 poison, !296, !DIExpression(), !278, ptr %3, !DIExpression(), !306)
    #dbg_value(ptr %6, !302, !DIExpression(), !306)
    #dbg_value(ptr %5, !303, !DIExpression(), !306)
    #dbg_value(ptr @.str.1, !304, !DIExpression(), !306)
    #dbg_value(ptr %4, !305, !DIExpression(), !306)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !308
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @.str.1, ptr noundef nonnull %3) #6, !dbg !309
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %3, ptr noundef nonnull %4) #6, !dbg !310
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !311
    #dbg_assign(i1 poison, !296, !DIExpression(), !277, ptr %2, !DIExpression(), !312)
    #dbg_value(ptr %6, !302, !DIExpression(), !312)
    #dbg_value(ptr %5, !303, !DIExpression(), !312)
    #dbg_value(ptr @.str.2, !304, !DIExpression(), !312)
    #dbg_value(ptr %4, !305, !DIExpression(), !312)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !314
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #6, !dbg !315
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %2, ptr noundef nonnull %4) #6, !dbg !316
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !317
    #dbg_value(i32 1, !276, !DIExpression(), !280)
  store i32 0, ptr %4, align 4, !dbg !318, !DIAssignID !288
    #dbg_assign(i32 0, !265, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !288, ptr %4, !DIExpression(), !280)
  store i32 32, ptr %7, align 4, !dbg !319, !DIAssignID !290
    #dbg_assign(i32 32, !265, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !290, ptr %7, !DIExpression(), !280)
  store i32 512, ptr %8, align 4, !dbg !320, !DIAssignID !292
    #dbg_assign(i32 512, !265, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !292, ptr %8, !DIExpression(), !280)
  store i32 64, ptr %9, align 4, !dbg !321, !DIAssignID !294
    #dbg_assign(i32 64, !265, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !294, ptr %9, !DIExpression(), !280)
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 2) #6, !dbg !295
    #dbg_assign(i1 poison, !296, !DIExpression(), !278, ptr %3, !DIExpression(), !306)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !308
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @.str.1, ptr noundef nonnull %3) #6, !dbg !309
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %3, ptr noundef nonnull %4) #6, !dbg !310
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !311
    #dbg_assign(i1 poison, !296, !DIExpression(), !277, ptr %2, !DIExpression(), !312)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !314
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #6, !dbg !315
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %2, ptr noundef nonnull %4) #6, !dbg !316
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !317
    #dbg_value(i32 2, !276, !DIExpression(), !280)
  store i32 0, ptr %4, align 4, !dbg !322, !DIAssignID !288
    #dbg_assign(i32 0, !265, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !288, ptr %4, !DIExpression(), !280)
  store i32 64, ptr %7, align 4, !dbg !323, !DIAssignID !290
    #dbg_assign(i32 64, !265, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !290, ptr %7, !DIExpression(), !280)
  store i32 512, ptr %8, align 4, !dbg !324, !DIAssignID !292
    #dbg_assign(i32 512, !265, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !292, ptr %8, !DIExpression(), !280)
  store i32 96, ptr %9, align 4, !dbg !325, !DIAssignID !294
    #dbg_assign(i32 96, !265, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !294, ptr %9, !DIExpression(), !280)
  %12 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 3) #6, !dbg !295
    #dbg_assign(i1 poison, !296, !DIExpression(), !278, ptr %3, !DIExpression(), !306)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !308
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @.str.1, ptr noundef nonnull %3) #6, !dbg !309
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %3, ptr noundef nonnull %4) #6, !dbg !310
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !311
    #dbg_assign(i1 poison, !296, !DIExpression(), !277, ptr %2, !DIExpression(), !312)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !314
  call void @Flash_FindLabel(ptr noundef nonnull %6, ptr noundef nonnull %5, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #6, !dbg !315
  call void @Flash_ClipSetUv(ptr noundef nonnull %6, ptr noundef nonnull %2, ptr noundef nonnull %4) #6, !dbg !316
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !317
    #dbg_value(i32 3, !276, !DIExpression(), !280)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !326
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !326
  ret void, !dbg !327
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_Advance(ptr noundef %0) local_unnamed_addr #0 !dbg !328 {
    #dbg_value(ptr %0, !330, !DIExpression(), !332)
    #dbg_value(i32 0, !331, !DIExpression(), !332)
    #dbg_value(i32 poison, !331, !DIExpression(), !332)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8
  tail call void @Flash_Advance(ptr noundef nonnull %2) #6, !dbg !333
    #dbg_value(i32 poison, !331, !DIExpression(), !332)
  ret void, !dbg !336
}

; Function Attrs: noimplicitfloat
declare !dbg !337 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_Init(ptr noundef initializes((0, 8), (52, 108), (120, 124)) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !340 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !359
    #dbg_assign(i1 poison, !344, !DIExpression(), !359, ptr %3, !DIExpression(), !360)
    #dbg_value(ptr %0, !342, !DIExpression(), !360)
    #dbg_value(i32 %1, !343, !DIExpression(), !360)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !361
    #dbg_assign(ptr addrspace(271) null, !344, !DIExpression(), !362, ptr %3, !DIExpression(), !360)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !363
    #dbg_value(ptr addrspace(271) poison, !345, !DIExpression(), !360)
  %5 = load ptr addrspace(271), ptr @gMenuArc7, align 4, !dbg !364
  %6 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %1, !dbg !365
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !365
  %8 = and i32 %7, -4, !dbg !366
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 %8, !dbg !367
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !368
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !369
  %11 = tail call ptr @Sprite_Unpack(ptr noundef %10, ptr noundef null, ptr noundef null) #6, !dbg !370
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !371
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !372
  store ptr addrspace(271) %12, ptr %13, align 4, !dbg !373
    #dbg_value(ptr %0, !374, !DIExpression(), !381)
    #dbg_value(i32 4, !379, !DIExpression(), !381)
    #dbg_value(ptr poison, !380, !DIExpression(), !381)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !383
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !383
  %16 = and i32 %15, -4, !dbg !384
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 %16, !dbg !385
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !386
  store ptr addrspace(271) %17, ptr %3, align 4, !dbg !387, !DIAssignID !388
    #dbg_assign(ptr addrspace(271) %17, !344, !DIExpression(), !388, ptr %3, !DIExpression(), !360)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %18, ptr noundef %18) #6, !dbg !389
  %19 = load ptr addrspace(271), ptr %3, align 4, !dbg !390
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !391
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !391
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !392
  store ptr addrspace(271) %21, ptr %22, align 4, !dbg !393
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 64, !dbg !394
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !395
  store ptr addrspace(271) %23, ptr %24, align 4, !dbg !396
  %25 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !397
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !398
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !399
  store ptr addrspace(271) %26, ptr %27, align 4, !dbg !400
  %28 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !401
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 192, !dbg !402
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !403
  store ptr addrspace(271) %29, ptr %30, align 4, !dbg !404
  %31 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !405
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 256, !dbg !406
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !407
  store ptr addrspace(271) %32, ptr %33, align 4, !dbg !408
  %34 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !409
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 320, !dbg !410
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !411
  store ptr addrspace(271) %35, ptr %36, align 4, !dbg !412
  %37 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !413
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 384, !dbg !414
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !415
  store ptr addrspace(271) %38, ptr %39, align 4, !dbg !416
  %40 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !417
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 448, !dbg !418
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !419
  store ptr addrspace(271) %41, ptr %42, align 4, !dbg !420
    #dbg_value(ptr %0, !374, !DIExpression(), !421)
    #dbg_value(i32 2, !379, !DIExpression(), !421)
    #dbg_value(ptr poison, !380, !DIExpression(), !421)
  %43 = load ptr addrspace(271), ptr %13, align 4, !dbg !423
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !424
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !424
  %46 = and i32 %45, -4, !dbg !425
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 %46, !dbg !426
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !427
  store ptr addrspace(271) %47, ptr %3, align 4, !dbg !428, !DIAssignID !429
    #dbg_assign(ptr addrspace(271) %47, !344, !DIExpression(), !429, ptr %3, !DIExpression(), !360)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %48, ptr noundef %48) #6, !dbg !430
  %49 = load ptr addrspace(271), ptr %3, align 4, !dbg !431
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !432
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !432
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !433
  store ptr addrspace(271) %51, ptr %52, align 4, !dbg !434
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 64, !dbg !435
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !436
  store ptr addrspace(271) %53, ptr %54, align 4, !dbg !437
  %55 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !438
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 192, !dbg !439
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !440
  store ptr addrspace(271) %56, ptr %57, align 4, !dbg !441
    #dbg_value(ptr %0, !374, !DIExpression(), !442)
    #dbg_value(i32 5, !379, !DIExpression(), !442)
    #dbg_value(ptr poison, !380, !DIExpression(), !442)
  %58 = load ptr addrspace(271), ptr %13, align 4, !dbg !444
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 20, !dbg !445
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !445
  %61 = and i32 %60, -4, !dbg !446
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 %61, !dbg !447
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !448
  store ptr addrspace(271) %62, ptr %3, align 4, !dbg !449, !DIAssignID !450
    #dbg_assign(ptr addrspace(271) %62, !344, !DIExpression(), !450, ptr %3, !DIExpression(), !360)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %63, ptr noundef %63) #6, !dbg !451
  %64 = load ptr addrspace(271), ptr %3, align 4, !dbg !452
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 16, !dbg !453
  %66 = load ptr addrspace(271), ptr addrspace(271) %65, align 4, !dbg !453
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !454
  store ptr addrspace(271) %66, ptr %67, align 4, !dbg !455
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 64, !dbg !456
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !457
  store ptr addrspace(271) %68, ptr %69, align 4, !dbg !458
    #dbg_value(ptr %0, !374, !DIExpression(), !459)
    #dbg_value(i32 1, !379, !DIExpression(), !459)
    #dbg_value(ptr poison, !380, !DIExpression(), !459)
  %70 = load ptr addrspace(271), ptr %13, align 4, !dbg !461
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 4, !dbg !462
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !462
  %73 = and i32 %72, -4, !dbg !463
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 %73, !dbg !464
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !465
  store ptr addrspace(271) %74, ptr %3, align 4, !dbg !466, !DIAssignID !467
    #dbg_assign(ptr addrspace(271) %74, !344, !DIExpression(), !467, ptr %3, !DIExpression(), !360)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %75, ptr noundef %75) #6, !dbg !468
  %76 = load ptr addrspace(271), ptr %3, align 4, !dbg !469
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !470
  store ptr addrspace(271) %76, ptr %77, align 4, !dbg !471
    #dbg_value(ptr %0, !374, !DIExpression(), !472)
    #dbg_value(i32 3, !379, !DIExpression(), !472)
    #dbg_value(ptr poison, !380, !DIExpression(), !472)
  %78 = load ptr addrspace(271), ptr %13, align 4, !dbg !474
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !475
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !475
  %81 = and i32 %80, -4, !dbg !476
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 %81, !dbg !477
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !478
  store ptr addrspace(271) %82, ptr %3, align 4, !dbg !479, !DIAssignID !480
    #dbg_assign(ptr addrspace(271) %82, !344, !DIExpression(), !480, ptr %3, !DIExpression(), !360)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %83, ptr noundef %83) #6, !dbg !481
  %84 = load ptr addrspace(271), ptr %3, align 4, !dbg !482
    #dbg_value(ptr addrspace(271) %84, !346, !DIExpression(), !483)
    #dbg_value(ptr %0, !374, !DIExpression(), !484)
    #dbg_value(i32 9, !379, !DIExpression(), !484)
    #dbg_value(ptr poison, !380, !DIExpression(), !484)
  %85 = load ptr addrspace(271), ptr %13, align 4, !dbg !486
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 36, !dbg !487
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !487
  %88 = and i32 %87, -4, !dbg !488
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 %88, !dbg !489
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !490
    #dbg_value(ptr %90, !348, !DIExpression(), !483)
  %91 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !491
  call void @IconWin_Init(ptr noundef %90, ptr noundef %91) #6, !dbg !492
  call void @IconWin_Open() #6, !dbg !493
    #dbg_value(ptr %0, !374, !DIExpression(), !494)
    #dbg_value(i32 7, !379, !DIExpression(), !494)
    #dbg_value(ptr poison, !380, !DIExpression(), !494)
  %92 = load ptr addrspace(271), ptr %13, align 4, !dbg !496
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 28, !dbg !497
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !497
  %95 = and i32 %94, -4, !dbg !498
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 %95, !dbg !499
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !500
  %98 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !501
  store ptr addrspace(271) %96, ptr %98, align 4, !dbg !502
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 124, !dbg !503
    #dbg_value(ptr %99, !350, !DIExpression(), !504)
    #dbg_value(ptr addrspace(271) %96, !352, !DIExpression(), !504)
    #dbg_value(ptr %0, !374, !DIExpression(), !505)
    #dbg_value(i32 8, !379, !DIExpression(), !505)
    #dbg_value(ptr poison, !380, !DIExpression(), !505)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 32, !dbg !507
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !507
  %102 = and i32 %101, -4, !dbg !508
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 %102, !dbg !509
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !510
    #dbg_value(ptr %104, !353, !DIExpression(), !504)
  call void @MsgWin_Init(ptr noundef %104, ptr noundef %97, i32 noundef 1, ptr noundef nonnull %99) #6, !dbg !511
  call void @MsgWin_Open() #6, !dbg !512
    #dbg_value(ptr %0, !374, !DIExpression(), !513)
    #dbg_value(i32 10, !379, !DIExpression(), !513)
    #dbg_value(ptr poison, !380, !DIExpression(), !513)
  %105 = load ptr addrspace(271), ptr %13, align 4, !dbg !515
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 40, !dbg !516
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !516
  %108 = and i32 %107, -4, !dbg !517
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 %108, !dbg !518
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !519
  store ptr addrspace(271) %109, ptr %110, align 4, !dbg !520
    #dbg_value(ptr %22, !354, !DIExpression(), !521)
    #dbg_value(ptr %0, !374, !DIExpression(), !522)
    #dbg_value(i32 6, !379, !DIExpression(), !522)
    #dbg_value(ptr poison, !380, !DIExpression(), !522)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 24, !dbg !524
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !524
  %113 = and i32 %112, -4, !dbg !525
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 %113, !dbg !526
  %115 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !527
    #dbg_value(ptr %115, !357, !DIExpression(), !521)
    #dbg_value(ptr addrspace(271) poison, !358, !DIExpression(), !521)
  call void @Flash_Create(ptr noundef nonnull %4, ptr noundef %115, ptr noundef nonnull %22) #6, !dbg !528
  call void @Flash_Play(ptr noundef nonnull %4, i32 noundef 1) #6, !dbg !529
    #dbg_value(ptr %0, !374, !DIExpression(), !530)
    #dbg_value(i32 11, !379, !DIExpression(), !530)
    #dbg_value(ptr poison, !380, !DIExpression(), !530)
  %116 = load ptr addrspace(271), ptr %13, align 4, !dbg !532
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 44, !dbg !533
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !533
  %119 = and i32 %118, -4, !dbg !534
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 %119, !dbg !535
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !536
  call void @DcSave_Init(ptr noundef %121) #6, !dbg !537
  %122 = call i32 @Rand_Range(i32 noundef 32) #6, !dbg !538
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !539
  store i32 %122, ptr %123, align 4, !dbg !540
  %124 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !541
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 2000, !dbg !542
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !543
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !544
  store i32 %126, ptr %127, align 4, !dbg !545
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !546
  store i32 -1, ptr %128, align 4, !dbg !547
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68576) #6, !dbg !548
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !549
  ret void, !dbg !550
}

; Function Attrs: noimplicitfloat
declare !dbg !551 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !555 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !558 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !561 dso_local void @IconWin_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !567 dso_local void @MsgWin_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !568 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !571 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !574 dso_local void @DcSave_Init(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !577 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !580 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_Term(ptr noundef %0) local_unnamed_addr #0 !dbg !583 {
    #dbg_value(ptr %0, !585, !DIExpression(), !586)
  tail call void @IconWin_Term() #6, !dbg !587
  tail call void @MsgWin_Term() #6, !dbg !588
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !589
  tail call void @Flash_Destroy(ptr noundef nonnull %2) #6, !dbg !590
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !591
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !591
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !593
  br i1 %5, label %8, label %6, !dbg !594

6:                                                ; preds = %1
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !595
  tail call void @Heap_Free(ptr noundef %7) #6, !dbg !597
  store ptr addrspace(271) null, ptr %3, align 4, !dbg !598
  br label %8, !dbg !599

8:                                                ; preds = %6, %1
  tail call void @DcSave_Term() #6, !dbg !600
  ret void, !dbg !601
}

; Function Attrs: noimplicitfloat
declare !dbg !602 dso_local void @IconWin_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !603 dso_local void @MsgWin_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !604 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !605 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local void @DcSave_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_ScissorCloud1() #0 !dbg !607 {
  tail call void @Sprite_SetScissor(i32 noundef 0, i32 noundef 256, i32 noundef 18, i32 noundef 274) #6, !dbg !608
  ret void, !dbg !609
}

; Function Attrs: noimplicitfloat
declare !dbg !610 dso_local void @Sprite_SetScissor(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_ScissorCloud2() #0 !dbg !613 {
  tail call void @Sprite_SetScissor(i32 noundef 384, i32 noundef 512, i32 noundef 18, i32 noundef 274) #6, !dbg !614
  ret void, !dbg !615
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_ScissorOff() #0 !dbg !616 {
  tail call void @Sprite_SetScissor(i32 noundef 0, i32 noundef 511, i32 noundef 0, i32 noundef 447) #6, !dbg !617
  ret void, !dbg !618
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_SetCloudClips(ptr noundef %0) local_unnamed_addr #0 !dbg !619 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !623
    #dbg_assign(i1 poison, !622, !DIExpression(), !623, ptr %2, !DIExpression(), !624)
    #dbg_value(ptr %0, !621, !DIExpression(), !624)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !625
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !626
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str.14, ptr noundef nonnull %2) #6, !dbg !627
  call void @Flash_ClipSetCallbackA(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull @EvoTop_ScissorCloud1, ptr noundef null) #6, !dbg !628
  call void @Flash_ClipSetCallbackB(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull @EvoTop_ScissorOff, ptr noundef null) #6, !dbg !629
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str.15, ptr noundef nonnull %2) #6, !dbg !630
  call void @Flash_ClipSetCallbackA(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull @EvoTop_ScissorCloud2, ptr noundef null) #6, !dbg !631
  call void @Flash_ClipSetCallbackB(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull @EvoTop_ScissorOff, ptr noundef null) #6, !dbg !632
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !633
  ret void, !dbg !634
}

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !639 dso_local void @Flash_ClipSetCallbackA(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !642 dso_local void @Flash_ClipSetCallbackB(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_UpdateFace(ptr noundef %0) local_unnamed_addr #0 !dbg !643 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !647
    #dbg_assign(i1 poison, !646, !DIExpression(), !647, ptr %2, !DIExpression(), !648)
    #dbg_value(ptr %0, !645, !DIExpression(), !648)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !649
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !650
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str.16, ptr noundef nonnull %2) #6, !dbg !651
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 108, !dbg !652
  call void @FlashAnim_Blink(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %4, i32 noundef 0) #6, !dbg !653
  call void @Flash_FindLabel(ptr noundef nonnull %3, ptr noundef null, ptr noundef nonnull @.str.17, ptr noundef nonnull %2) #6, !dbg !654
  %5 = call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !655
  %6 = icmp eq i32 %5, 5, !dbg !657
  br i1 %6, label %12, label %7, !dbg !658

7:                                                ; preds = %1
  %8 = call i32 @DcSave_IsStarted() #6, !dbg !659
  %9 = icmp eq i32 %8, 0, !dbg !660
  br i1 %9, label %10, label %12, !dbg !661

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !662
  call void @FlashAnim_Talk(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef nonnull %11, i32 noundef 0) #6, !dbg !664
  br label %13, !dbg !665

12:                                               ; preds = %7, %1
  call void @FlashAnim_ShowNext2(ptr noundef nonnull %3, ptr noundef nonnull %2, i32 noundef 0) #6, !dbg !666
  br label %13

13:                                               ; preds = %12, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !668
  ret void, !dbg !669
}

; Function Attrs: noimplicitfloat
declare !dbg !670 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !673 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !676 dso_local i32 @DcSave_IsStarted() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !679 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !680 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_Draw(ptr noundef %0) local_unnamed_addr #0 !dbg !683 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !691
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !692
  %4 = alloca [256 x i8], align 16, !DIAssignID !693
  %5 = alloca %struct.MFlashRef, align 4, !DIAssignID !694
    #dbg_assign(i1 poison, !686, !DIExpression(), !694, ptr %5, !DIExpression(), !695)
  %6 = alloca %struct.MFlashUv, align 4, !DIAssignID !696
    #dbg_assign(i1 poison, !687, !DIExpression(), !696, ptr %6, !DIExpression(), !695)
  %7 = alloca [256 x i8], align 16, !DIAssignID !697
    #dbg_assign(i1 poison, !688, !DIExpression(), !697, ptr %7, !DIExpression(), !695)
    #dbg_value(ptr %0, !685, !DIExpression(), !695)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !698
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !699
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #7, !dbg !700
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !701
  %9 = load i32, ptr %8, align 4, !dbg !701
  %10 = and i32 %9, 4, !dbg !703
  %11 = icmp eq i32 %10, 0, !dbg !704
  br i1 %11, label %12, label %16, !dbg !705

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !706
  tail call void @Flash_GotoLabel(ptr noundef nonnull %13, ptr noundef nonnull @.str.18, i32 noundef 1) #6, !dbg !708
  %14 = load i32, ptr %8, align 4, !dbg !709
  %15 = or i32 %14, 4, !dbg !710
  store i32 %15, ptr %8, align 4, !dbg !711
  br label %16, !dbg !712

16:                                               ; preds = %12, %1
  %17 = phi i32 [ %15, %12 ], [ %9, %1 ], !dbg !713
  %18 = and i32 %17, 8, !dbg !715
  %19 = icmp eq i32 %18, 0, !dbg !716
  br i1 %19, label %20, label %44, !dbg !717

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !718
  %22 = load i32, ptr %21, align 4, !dbg !718
  %23 = and i32 %22, 2, !dbg !721
  %24 = icmp eq i32 %23, 0, !dbg !722
  br i1 %24, label %44, label %25, !dbg !723

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !724
  %27 = load i32, ptr %26, align 4, !dbg !726
  switch i32 %27, label %37 [
    i32 -1, label %28
    i32 0, label %31
    i32 1, label %29
    i32 2, label %30
  ], !dbg !727

28:                                               ; preds = %25
  store i32 0, ptr %26, align 4, !dbg !728
    #dbg_value(ptr %0, !187, !DIExpression(), !730)
    #dbg_value(i32 0, !188, !DIExpression(), !730)
  br label %31, !dbg !732

29:                                               ; preds = %25
    #dbg_value(ptr %0, !187, !DIExpression(), !733)
    #dbg_value(i32 2, !188, !DIExpression(), !733)
  br label %31, !dbg !735

30:                                               ; preds = %25
    #dbg_value(ptr %0, !187, !DIExpression(), !736)
    #dbg_value(i32 3, !188, !DIExpression(), !736)
  br label %31, !dbg !738

31:                                               ; preds = %25, %28, %29, %30
  %32 = phi i32 [ 3, %30 ], [ 2, %29 ], [ 0, %28 ], [ 1, %25 ]
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !739
  %34 = load ptr addrspace(271), ptr %33, align 4, !dbg !739
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !741
  tail call void @Voice_PlayWithSubtitle(ptr noundef %35, i32 noundef 34505, i32 noundef %32) #6, !dbg !742
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !743
  store i32 %32, ptr %36, align 4, !dbg !744
  br label %37, !dbg !745

37:                                               ; preds = %31, %25
    #dbg_assign(i1 poison, !216, !DIExpression(), !693, ptr %4, !DIExpression(), !747)
    #dbg_value(ptr %0, !214, !DIExpression(), !747)
    #dbg_value(i32 1, !215, !DIExpression(), !747)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !745
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !748
    #dbg_value(ptr addrspace(271) poison, !220, !DIExpression(), !747)
  %39 = load i32, ptr %26, align 4, !dbg !749
  %40 = add nsw i32 %39, 1, !dbg !750
  %41 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str, i32 noundef %40) #6, !dbg !751
    #dbg_assign(i1 poison, !230, !DIExpression(), !692, ptr %3, !DIExpression(), !752)
    #dbg_value(ptr %38, !237, !DIExpression(), !752)
    #dbg_value(ptr %4, !238, !DIExpression(), !752)
    #dbg_value(i32 1, !239, !DIExpression(), !752)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !754
  call void @Flash_FindLabel(ptr noundef nonnull %38, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #6, !dbg !755
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %38, ptr noundef nonnull %3, ptr noundef nonnull @.str.24) #6, !dbg !756
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !757
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !758
  %42 = load i32, ptr %8, align 4, !dbg !759
  %43 = or i32 %42, 8, !dbg !760
  store i32 %43, ptr %8, align 4, !dbg !761
  br label %44, !dbg !762

44:                                               ; preds = %20, %37, %16
  call void @EvoTop_UpdateFace(ptr noundef nonnull %0) #8, !dbg !763
  call void @EvoTop_SetPlateText(ptr noundef nonnull %0) #8, !dbg !764
    #dbg_assign(i1 poison, !622, !DIExpression(), !691, ptr %2, !DIExpression(), !765)
    #dbg_value(ptr %0, !621, !DIExpression(), !765)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !767
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !768
  call void @Flash_FindLabel(ptr noundef nonnull %45, ptr noundef null, ptr noundef nonnull @.str.14, ptr noundef nonnull %2) #6, !dbg !769
  call void @Flash_ClipSetCallbackA(ptr noundef nonnull %45, ptr noundef nonnull %2, ptr noundef nonnull @EvoTop_ScissorCloud1, ptr noundef null) #6, !dbg !770
  call void @Flash_ClipSetCallbackB(ptr noundef nonnull %45, ptr noundef nonnull %2, ptr noundef nonnull @EvoTop_ScissorOff, ptr noundef null) #6, !dbg !771
  call void @Flash_FindLabel(ptr noundef nonnull %45, ptr noundef null, ptr noundef nonnull @.str.15, ptr noundef nonnull %2) #6, !dbg !772
  call void @Flash_ClipSetCallbackA(ptr noundef nonnull %45, ptr noundef nonnull %2, ptr noundef nonnull @EvoTop_ScissorCloud2, ptr noundef null) #6, !dbg !773
  call void @Flash_ClipSetCallbackB(ptr noundef nonnull %45, ptr noundef nonnull %2, ptr noundef nonnull @EvoTop_ScissorOff, ptr noundef null) #6, !dbg !774
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !775
    #dbg_value(ptr addrspace(271) poison, !690, !DIExpression(), !695)
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !776
  store i32 512, ptr %46, align 4, !dbg !777, !DIAssignID !778
    #dbg_assign(i32 512, !687, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !778, ptr %46, !DIExpression(), !695)
  %47 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !779
  store i32 256, ptr %47, align 4, !dbg !780, !DIAssignID !781
    #dbg_assign(i32 256, !687, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !781, ptr %47, !DIExpression(), !695)
  store i32 0, ptr %6, align 4, !dbg !782, !DIAssignID !783
    #dbg_assign(i32 0, !687, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !783, ptr %6, !DIExpression(), !695)
  %48 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !784
  store i32 0, ptr %48, align 4, !dbg !785, !DIAssignID !786
    #dbg_assign(i32 0, !687, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !786, ptr %48, !DIExpression(), !695)
    #dbg_value(i32 0, !689, !DIExpression(), !695)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 204
    #dbg_value(i32 0, !689, !DIExpression(), !695)
  %50 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.19, i32 noundef 1) #6, !dbg !787
  call void @Flash_FindLabel(ptr noundef nonnull %45, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %5) #6, !dbg !790
  call void @FlashAnim_Scroll(ptr noundef nonnull %45, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %49, ptr noundef null, float noundef 0x3FD2345660000000, float noundef 0.000000e+00) #6, !dbg !791
    #dbg_value(i32 1, !689, !DIExpression(), !695)
  %51 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.19, i32 noundef 2) #6, !dbg !787
  call void @Flash_FindLabel(ptr noundef nonnull %45, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %5) #6, !dbg !790
  call void @FlashAnim_Scroll(ptr noundef nonnull %45, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %49, ptr noundef null, float noundef 0x3FD2345660000000, float noundef 0.000000e+00) #6, !dbg !791
    #dbg_value(i32 2, !689, !DIExpression(), !695)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !792
  %53 = load ptr addrspace(271), ptr %52, align 4, !dbg !792
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !793
  call void @Sprite_DrawPicture(ptr noundef %54, i32 noundef 0, i32 noundef 0, i32 noundef 128) #6, !dbg !794
    #dbg_value(i32 poison, !689, !DIExpression(), !695)
  call void @Flash_Draw(ptr noundef nonnull %45) #6, !dbg !795
  call void @IconWin_Draw() #6, !dbg !798
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !799
  %56 = load i32, ptr %55, align 4, !dbg !799
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %56) #6, !dbg !800
  call void @DcSave_Update() #6, !dbg !801
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #7, !dbg !802
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !802
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !802
  ret void, !dbg !803
}

; Function Attrs: noimplicitfloat
declare !dbg !804 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !805 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !809 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !812 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !813 dso_local void @IconWin_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !814 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !817 dso_local void @DcSave_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EvoTop_Input(ptr noundef %0) local_unnamed_addr #0 !dbg !818 {
    #dbg_value(ptr %0, !820, !DIExpression(), !821)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !822
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !824
  %4 = load i32, ptr %3, align 4, !dbg !824
  %5 = and i32 %4, 2, !dbg !825
  %6 = icmp eq i32 %5, 0, !dbg !826
  br i1 %6, label %194, label %7, !dbg !827

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !828
  %9 = load i32, ptr %8, align 4, !dbg !828
  %10 = and i32 %9, 1, !dbg !830
  %11 = icmp eq i32 %10, 0, !dbg !831
  br i1 %11, label %12, label %194, !dbg !832

12:                                               ; preds = %7
  %13 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !833
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !835
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !835
  %16 = and i32 %15, 256, !dbg !836
  %17 = icmp eq i32 %16, 0, !dbg !837
  br i1 %17, label %18, label %194, !dbg !838

18:                                               ; preds = %12
  %19 = tail call i32 @DcSave_GetState() #6, !dbg !839
  %20 = icmp eq i32 %19, 0, !dbg !841
  br i1 %20, label %21, label %194, !dbg !842

21:                                               ; preds = %18
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !843
  %23 = icmp eq i32 %22, 0, !dbg !845
  br i1 %23, label %24, label %27, !dbg !846

24:                                               ; preds = %21
  %25 = tail call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !847
  %26 = icmp eq i32 %25, 5, !dbg !848
  br i1 %26, label %27, label %38, !dbg !849

27:                                               ; preds = %24, %21
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !850
  %29 = load i32, ptr %28, align 4, !dbg !850
  %30 = icmp eq i32 %29, 0, !dbg !851
  br i1 %30, label %31, label %38, !dbg !852

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !853
  %33 = load i32, ptr %32, align 4, !dbg !853
  %34 = add nsw i32 %33, 1, !dbg !855
    #dbg_value(ptr %0, !187, !DIExpression(), !856)
    #dbg_value(i32 %34, !188, !DIExpression(), !856)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !858
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !858
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !859
  tail call void @Voice_PlayWithSubtitle(ptr noundef %37, i32 noundef 34505, i32 noundef %34) #6, !dbg !860
  store i32 %34, ptr %28, align 4, !dbg !861
  br label %38, !dbg !862

38:                                               ; preds = %31, %27, %24
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !863
  %40 = icmp ne i32 %39, 0, !dbg !865
  %41 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4
  %42 = icmp ne i32 %41, 0
  %43 = select i1 %40, i1 true, i1 %42, !dbg !866
  br i1 %43, label %44, label %46, !dbg !866

44:                                               ; preds = %38
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !867
  store i32 0, ptr %45, align 4, !dbg !869
  br label %46, !dbg !870

46:                                               ; preds = %38, %44
  %47 = load i32, ptr %8, align 4, !dbg !871
  %48 = and i32 %47, 32, !dbg !873
  %49 = icmp eq i32 %48, 0, !dbg !874
  br i1 %49, label %50, label %129, !dbg !875

50:                                               ; preds = %46
  %51 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !876
  %52 = and i32 %51, 8, !dbg !879
  %53 = icmp eq i32 %52, 0, !dbg !880
  br i1 %53, label %69, label %54, !dbg !881

54:                                               ; preds = %50
  tail call void @EvoTop_SetPlate(ptr noundef nonnull %0, i32 noundef 0) #8, !dbg !882
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !884
  %56 = load i32, ptr %55, align 4, !dbg !885
  %57 = add nsw i32 %56, -1, !dbg !886
    #dbg_value(i32 %57, !204, !DIExpression(), !887)
    #dbg_value(i32 0, !205, !DIExpression(), !887)
    #dbg_value(i32 2, !206, !DIExpression(), !887)
  %58 = icmp slt i32 %56, 1, !dbg !889
  %59 = icmp sgt i32 %56, 3, !dbg !890
  %60 = select i1 %59, i32 0, i32 %57, !dbg !890
  %61 = select i1 %58, i32 2, i32 %60, !dbg !890
    #dbg_value(i32 %61, !204, !DIExpression(), !887)
  store i32 %61, ptr %55, align 4, !dbg !891
  tail call void @EvoTop_SetPlate(ptr noundef nonnull %0, i32 noundef 1) #8, !dbg !892
  %62 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !893
  %63 = load i32, ptr %55, align 4, !dbg !894
  %64 = add nsw i32 %63, 1, !dbg !895
    #dbg_value(ptr %0, !187, !DIExpression(), !896)
    #dbg_value(i32 %64, !188, !DIExpression(), !896)
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !898
  %66 = load ptr addrspace(271), ptr %65, align 4, !dbg !898
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !899
  tail call void @Voice_PlayWithSubtitle(ptr noundef %67, i32 noundef 34505, i32 noundef %64) #6, !dbg !900
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !901
  store i32 %64, ptr %68, align 4, !dbg !902
  br label %125, !dbg !903

69:                                               ; preds = %50
  %70 = and i32 %51, 4, !dbg !904
  %71 = icmp eq i32 %70, 0, !dbg !906
  br i1 %71, label %87, label %72, !dbg !907

72:                                               ; preds = %69
  tail call void @EvoTop_SetPlate(ptr noundef nonnull %0, i32 noundef 0) #8, !dbg !908
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !910
  %74 = load i32, ptr %73, align 4, !dbg !911
  %75 = add nsw i32 %74, 1, !dbg !912
    #dbg_value(i32 %75, !204, !DIExpression(), !913)
    #dbg_value(i32 0, !205, !DIExpression(), !913)
    #dbg_value(i32 2, !206, !DIExpression(), !913)
  %76 = icmp slt i32 %74, -1, !dbg !915
  %77 = icmp sgt i32 %74, 1, !dbg !916
  %78 = select i1 %77, i32 0, i32 %75, !dbg !916
  %79 = select i1 %76, i32 2, i32 %78, !dbg !916
    #dbg_value(i32 %79, !204, !DIExpression(), !913)
  store i32 %79, ptr %73, align 4, !dbg !917
  tail call void @EvoTop_SetPlate(ptr noundef nonnull %0, i32 noundef 1) #8, !dbg !918
  %80 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !919
  %81 = load i32, ptr %73, align 4, !dbg !920
  %82 = add nsw i32 %81, 1, !dbg !921
    #dbg_value(ptr %0, !187, !DIExpression(), !922)
    #dbg_value(i32 %82, !188, !DIExpression(), !922)
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !924
  %84 = load ptr addrspace(271), ptr %83, align 4, !dbg !924
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !925
  tail call void @Voice_PlayWithSubtitle(ptr noundef %85, i32 noundef 34505, i32 noundef %82) #6, !dbg !926
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !927
  store i32 %82, ptr %86, align 4, !dbg !928
  br label %125, !dbg !929

87:                                               ; preds = %69
  %88 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !930
  %89 = and i32 %88, 512, !dbg !932
  %90 = icmp eq i32 %89, 0, !dbg !933
  br i1 %90, label %112, label %91, !dbg !934

91:                                               ; preds = %87
  tail call fastcc void @EvoTop_PlateOk(ptr noundef nonnull %0) #8, !dbg !935
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !937
  %93 = load i32, ptr %92, align 4, !dbg !938
  switch i32 %93, label %110 [
    i32 0, label %94
    i32 1, label %97
    i32 2, label %100
  ], !dbg !939

94:                                               ; preds = %91
  tail call void @Flash_GotoLabel(ptr noundef nonnull %2, ptr noundef nonnull @.str.20, i32 noundef 1) #6, !dbg !940
  %95 = load i32, ptr %8, align 4, !dbg !942
  %96 = or i32 %95, 1, !dbg !943
  store i32 %96, ptr %8, align 4, !dbg !944
  br label %106, !dbg !945

97:                                               ; preds = %91
  tail call void @Flash_GotoLabel(ptr noundef nonnull %2, ptr noundef nonnull @.str.20, i32 noundef 1) #6, !dbg !946
  %98 = load i32, ptr %8, align 4, !dbg !947
  %99 = or i32 %98, 1, !dbg !948
  store i32 %99, ptr %8, align 4, !dbg !949
  br label %106, !dbg !950

100:                                              ; preds = %91
  tail call void @Flash_GotoLabel(ptr noundef nonnull %2, ptr noundef nonnull @.str.21, i32 noundef 1) #6, !dbg !951
  %101 = load i32, ptr %8, align 4, !dbg !952
  %102 = or i32 %101, 32, !dbg !953
  store i32 %102, ptr %8, align 4, !dbg !954
    #dbg_value(ptr %0, !187, !DIExpression(), !955)
    #dbg_value(i32 4, !188, !DIExpression(), !955)
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !957
  %104 = load ptr addrspace(271), ptr %103, align 4, !dbg !957
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !958
  tail call void @Voice_PlayWithSubtitle(ptr noundef %105, i32 noundef 34505, i32 noundef 4) #6, !dbg !959
  br label %106, !dbg !960

106:                                              ; preds = %94, %97, %100
  %107 = phi i64 [ 188, %100 ], [ 192, %97 ], [ 192, %94 ]
  %108 = phi i32 [ 4, %100 ], [ 2, %97 ], [ 1, %94 ]
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 %107, !dbg !961
  store i32 %108, ptr %109, align 4, !dbg !961
  br label %110, !dbg !962

110:                                              ; preds = %106, %91
  %111 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !962
  br label %125, !dbg !963

112:                                              ; preds = %87
  %113 = and i32 %88, 1024, !dbg !964
  %114 = icmp eq i32 %113, 0, !dbg !966
  br i1 %114, label %125, label %115, !dbg !967

115:                                              ; preds = %112
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !968
  store i32 0, ptr %116, align 4, !dbg !970
  %117 = or i32 %47, 1, !dbg !971
  store i32 %117, ptr %8, align 4, !dbg !972
  %118 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #6, !dbg !973
  %119 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !974
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 20, !dbg !976
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !976
  %122 = and i32 %121, 1, !dbg !977
  %123 = icmp eq i32 %122, 0, !dbg !978
  br i1 %123, label %125, label %124, !dbg !979

124:                                              ; preds = %115
  tail call void @DcSave_Start() #6, !dbg !980
  br label %125, !dbg !982

125:                                              ; preds = %72, %112, %124, %115, %110, %54
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !983
  %127 = load i32, ptr %126, align 4, !dbg !984
  %128 = add nsw i32 %127, 1, !dbg !985
  store i32 %128, ptr %126, align 4, !dbg !986
  br label %172, !dbg !987

129:                                              ; preds = %46
  %130 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !988
  %131 = and i32 %130, 512, !dbg !991
  %132 = icmp eq i32 %131, 0, !dbg !992
  br i1 %132, label %133, label %136, !dbg !993

133:                                              ; preds = %129
  %134 = tail call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !994
  %135 = icmp eq i32 %134, 5, !dbg !995
  br i1 %135, label %136, label %160, !dbg !996

136:                                              ; preds = %133, %129
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !997
  %138 = load i32, ptr %137, align 4, !dbg !997
  %139 = icmp eq i32 %138, 3, !dbg !1000
  br i1 %139, label %140, label %142, !dbg !1001

140:                                              ; preds = %136
  tail call fastcc void @EvoTop_PlateOk(ptr noundef nonnull %0) #8, !dbg !1002
  %141 = load i32, ptr %137, align 4, !dbg !1004
  br label %142, !dbg !1006

142:                                              ; preds = %140, %136
  %143 = phi i32 [ %141, %140 ], [ %138, %136 ], !dbg !1004
  %144 = icmp eq i32 %143, 16, !dbg !1007
  br i1 %144, label %145, label %148, !dbg !1008

145:                                              ; preds = %142
  %146 = load i32, ptr %8, align 4, !dbg !1009
  %147 = xor i32 %146, 32, !dbg !1011
  store i32 %147, ptr %8, align 4, !dbg !1012
  tail call void @Flash_GotoLabel(ptr noundef nonnull %2, ptr noundef nonnull @.str.22, i32 noundef 1) #6, !dbg !1013
    #dbg_value(ptr %0, !187, !DIExpression(), !1014)
    #dbg_value(i32 3, !188, !DIExpression(), !1014)
  br label %150, !dbg !1016

148:                                              ; preds = %142
  %149 = add nsw i32 %143, 1, !dbg !1017
  store i32 %149, ptr %137, align 4, !dbg !1019
    #dbg_value(ptr %0, !187, !DIExpression(), !1020)
    #dbg_value(i32 %149, !188, !DIExpression(), !1020)
  br label %150

150:                                              ; preds = %148, %145
  %151 = phi i32 [ %149, %148 ], [ 3, %145 ]
  %152 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !1022
  %153 = load ptr addrspace(271), ptr %152, align 4, !dbg !1022
  %154 = addrspacecast ptr addrspace(271) %153 to ptr, !dbg !1024
  tail call void @Voice_PlayWithSubtitle(ptr noundef %154, i32 noundef 34505, i32 noundef %151) #6, !dbg !1025
  store i32 %151, ptr %137, align 4, !dbg !1026
  %155 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1027
  %156 = and i32 %155, 512, !dbg !1029
  %157 = icmp eq i32 %156, 0, !dbg !1030
  br i1 %157, label %172, label %158, !dbg !1031

158:                                              ; preds = %150
  %159 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1032
  br label %172, !dbg !1034

160:                                              ; preds = %133
  %161 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1035
  %162 = and i32 %161, 1024, !dbg !1037
  %163 = icmp eq i32 %162, 0, !dbg !1038
  br i1 %163, label %172, label %164, !dbg !1039

164:                                              ; preds = %160
  %165 = load i32, ptr %8, align 4, !dbg !1040
  %166 = xor i32 %165, 32, !dbg !1042
  store i32 %166, ptr %8, align 4, !dbg !1043
    #dbg_value(ptr %0, !187, !DIExpression(), !1044)
    #dbg_value(i32 3, !188, !DIExpression(), !1044)
  %167 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !1046
  %168 = load ptr addrspace(271), ptr %167, align 4, !dbg !1046
  %169 = addrspacecast ptr addrspace(271) %168 to ptr, !dbg !1047
  tail call void @Voice_PlayWithSubtitle(ptr noundef %169, i32 noundef 34505, i32 noundef 3) #6, !dbg !1048
  %170 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !1049
  store i32 3, ptr %170, align 4, !dbg !1050
  tail call void @Flash_GotoLabel(ptr noundef nonnull %2, ptr noundef nonnull @.str.22, i32 noundef 1) #6, !dbg !1051
  %171 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #6, !dbg !1052
  br label %172, !dbg !1053

172:                                              ; preds = %158, %150, %164, %160, %125
  %173 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1054
  %174 = load i32, ptr %173, align 4, !dbg !1054
  %175 = icmp eq i32 %174, 3600, !dbg !1056
  br i1 %175, label %176, label %186, !dbg !1057

176:                                              ; preds = %172
  %177 = load i32, ptr %8, align 4, !dbg !1058
  %178 = and i32 %177, 32, !dbg !1061
  %179 = icmp eq i32 %178, 0, !dbg !1062
  br i1 %179, label %181, label %180, !dbg !1063

180:                                              ; preds = %176
  store i32 0, ptr %173, align 4, !dbg !1064
  br label %186, !dbg !1066

181:                                              ; preds = %176
    #dbg_value(ptr %0, !187, !DIExpression(), !1067)
    #dbg_value(i32 17, !188, !DIExpression(), !1067)
  %182 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !1070
  %183 = load ptr addrspace(271), ptr %182, align 4, !dbg !1070
  %184 = addrspacecast ptr addrspace(271) %183 to ptr, !dbg !1071
  tail call void @Voice_PlayWithSubtitle(ptr noundef %184, i32 noundef 34505, i32 noundef 17) #6, !dbg !1072
  %185 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !1073
  store i32 17, ptr %185, align 4, !dbg !1074
  br label %186

186:                                              ; preds = %180, %181, %172
  %187 = tail call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !1075
  %188 = icmp eq i32 %187, 5, !dbg !1077
  br i1 %188, label %189, label %194, !dbg !1078

189:                                              ; preds = %186
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !1079
  %191 = load i32, ptr %190, align 4, !dbg !1079
  %192 = icmp eq i32 %191, 17, !dbg !1082
  br i1 %192, label %193, label %194, !dbg !1083

193:                                              ; preds = %189
  store i32 0, ptr %173, align 4, !dbg !1084
  br label %194, !dbg !1086

194:                                              ; preds = %189, %193, %18, %12, %7, %1, %186
  ret void, !dbg !1087
}

; Function Attrs: noimplicitfloat
declare !dbg !1088 dso_local i32 @DcSave_GetState() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1089 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal fastcc void @EvoTop_PlateOk(ptr noundef %0) unnamed_addr #4 !dbg !1092 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1097
    #dbg_assign(i1 poison, !1095, !DIExpression(), !1097, ptr %2, !DIExpression(), !1098)
  %3 = alloca [256 x i8], align 16, !DIAssignID !1099
    #dbg_assign(i1 poison, !1096, !DIExpression(), !1099, ptr %3, !DIExpression(), !1098)
    #dbg_value(ptr %0, !1094, !DIExpression(), !1098)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !1100
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !1101
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !1102
  %5 = load i32, ptr %4, align 4, !dbg !1102
  %6 = add nsw i32 %5, 1, !dbg !1103
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef %6) #6, !dbg !1104
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1105
  call void @Flash_FindLabel(ptr noundef nonnull %8, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #6, !dbg !1106
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %8, ptr noundef nonnull %2, ptr noundef nonnull @.str.26) #6, !dbg !1107
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !1108
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1108
  ret void, !dbg !1109
}

; Function Attrs: noimplicitfloat
declare !dbg !1110 dso_local void @DcSave_Start() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EvoTop_Leave(ptr noundef %0) local_unnamed_addr #0 !dbg !1111 {
    #dbg_value(ptr %0, !1115, !DIExpression(), !1116)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !1117
  %3 = load i32, ptr %2, align 4, !dbg !1117
  %4 = and i32 %3, 1, !dbg !1119
  %5 = icmp eq i32 %4, 0, !dbg !1120
  br i1 %5, label %47, label %6, !dbg !1121

6:                                                ; preds = %1
  %7 = and i32 %3, 2, !dbg !1122
  %8 = icmp eq i32 %7, 0, !dbg !1125
  br i1 %8, label %9, label %21, !dbg !1126

9:                                                ; preds = %6
  %10 = tail call i32 @DcSave_IsDone() #6, !dbg !1127
  %11 = icmp eq i32 %10, 0, !dbg !1128
  br i1 %11, label %21, label %12, !dbg !1129

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1130
  %14 = load i32, ptr %13, align 4, !dbg !1130
  %15 = icmp eq i32 %14, 0, !dbg !1133
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1134
  %17 = select i1 %15, ptr @.str.23, ptr @.str.20
  tail call void @Flash_GotoLabel(ptr noundef nonnull %16, ptr noundef nonnull %17, i32 noundef 1) #6, !dbg !1134
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1135
  tail call void @MsgWin_Close() #6, !dbg !1136
  tail call void @IconWin_Close() #6, !dbg !1137
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1138
  store i32 30, ptr %18, align 4, !dbg !1139
  %19 = load i32, ptr %2, align 4, !dbg !1140
  %20 = or i32 %19, 2, !dbg !1141
  store i32 %20, ptr %2, align 4, !dbg !1142
  br label %21, !dbg !1143

21:                                               ; preds = %12, %9, %6
  %22 = tail call i32 @DcSave_IsStarted() #6, !dbg !1144
  %23 = icmp eq i32 %22, 0, !dbg !1146
  br i1 %23, label %25, label %24, !dbg !1147

24:                                               ; preds = %21
  tail call void @Voice_FadeOutStep(i32 noundef 0) #6, !dbg !1148
  br label %25, !dbg !1150

25:                                               ; preds = %24, %21
  %26 = load i32, ptr %2, align 4, !dbg !1151
  %27 = and i32 %26, 2, !dbg !1153
  %28 = icmp eq i32 %27, 0, !dbg !1154
  br i1 %28, label %47, label %29, !dbg !1155

29:                                               ; preds = %25
  %30 = tail call i32 @ColorFade_IsFadingOut() #6, !dbg !1156
  %31 = icmp eq i32 %30, 0, !dbg !1159
  br i1 %31, label %37, label %32, !dbg !1160

32:                                               ; preds = %29
  tail call void @Voice_FadeOutStep(i32 noundef 0) #6, !dbg !1161
  tail call void @StreamSe_FadeOutStep(i32 noundef 0) #6, !dbg !1163
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1164
  %34 = load i32, ptr %33, align 4, !dbg !1164
  %35 = icmp eq i32 %34, 0, !dbg !1166
  br i1 %35, label %36, label %37, !dbg !1167

36:                                               ; preds = %32
  tail call void @Bgm_FadeOutStep() #6, !dbg !1168
  br label %37, !dbg !1170

37:                                               ; preds = %32, %36, %29
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !1171
  %39 = load i32, ptr %38, align 4, !dbg !1173
  %40 = add nsw i32 %39, -1, !dbg !1174
  store i32 %40, ptr %38, align 4, !dbg !1175
  %41 = icmp eq i32 %40, 0, !dbg !1176
  br i1 %41, label %42, label %47, !dbg !1177

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !1178
  %44 = load i32, ptr %43, align 4, !dbg !1180
  %45 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1181
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 2000, !dbg !1182
  store i32 %44, ptr addrspace(271) %46, align 4, !dbg !1183
  br label %47, !dbg !1184

47:                                               ; preds = %1, %37, %25, %42
  %48 = phi i32 [ 1, %42 ], [ 0, %25 ], [ 0, %37 ], [ 0, %1 ], !dbg !1116
  ret i32 %48, !dbg !1185
}

; Function Attrs: noimplicitfloat
declare !dbg !1186 dso_local i32 @DcSave_IsDone() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1187 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1188 dso_local void @MsgWin_Close() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1189 dso_local void @IconWin_Close() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1190 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1193 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1194 dso_local void @StreamSe_FadeOutStep(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1195 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @EvoTop_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !1196 {
  %2 = alloca %struct.EvoTop, align 4, !DIAssignID !1200
    #dbg_assign(i1 poison, !1199, !DIExpression(), !1200, ptr %2, !DIExpression(), !1201)
    #dbg_value(i32 %0, !1198, !DIExpression(), !1201)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !1202
  %3 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 208) #6, !dbg !1203
  call void @EvoTop_Init(ptr noundef nonnull %2, i32 noundef %0) #8, !dbg !1204
  call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1205
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 8
  br label %5, !dbg !1206

5:                                                ; preds = %8, %1
  call void @Gfx_BeginFrame() #6, !dbg !1207
  call void @Pad_Update() #6, !dbg !1209
  call void @ColorFade_Update() #6, !dbg !1210
  call void @Snd_Update() #6, !dbg !1211
    #dbg_value(ptr %2, !330, !DIExpression(), !1212)
    #dbg_value(i32 0, !331, !DIExpression(), !1212)
    #dbg_value(i32 poison, !331, !DIExpression(), !1212)
  call void @Flash_Advance(ptr noundef nonnull %4) #6, !dbg !1214
    #dbg_value(i32 poison, !331, !DIExpression(), !1212)
  call void @EvoTop_Draw(ptr noundef nonnull %2) #8, !dbg !1215
  call void @ColorFade_Draw() #6, !dbg !1216
  call void @Gfx_EndFrame(i32 noundef 1) #6, !dbg !1217
  call void @Dma_Flush() #6, !dbg !1218
  call void @File_Stub264D90() #6, !dbg !1219
  %6 = call i32 @EvoTop_Leave(ptr noundef nonnull %2) #8, !dbg !1220
  %7 = icmp eq i32 %6, 0, !dbg !1222
  br i1 %7, label %8, label %9, !dbg !1223

8:                                                ; preds = %5
  call void @EvoTop_Input(ptr noundef nonnull %2) #8, !dbg !1224
  br label %5, !dbg !1206, !llvm.loop !1225

9:                                                ; preds = %5
    #dbg_value(ptr %2, !585, !DIExpression(), !1227)
  call void @IconWin_Term() #6, !dbg !1229
  call void @MsgWin_Term() #6, !dbg !1230
  call void @Flash_Destroy(ptr noundef nonnull %4) #6, !dbg !1231
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1232
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1232
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1233
  br i1 %12, label %15, label %13, !dbg !1234

13:                                               ; preds = %9
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1235
  call void @Heap_Free(ptr noundef %14) #6, !dbg !1236
  store ptr addrspace(271) null, ptr %10, align 4, !dbg !1237, !DIAssignID !1238
    #dbg_assign(ptr addrspace(271) null, !1199, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1238, ptr %10, !DIExpression(), !1201)
  br label %15, !dbg !1239

15:                                               ; preds = %9, %13
  call void @DcSave_Term() #6, !dbg !1240
  call void @Dma_ResetBuffers() #6, !dbg !1241
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 192, !dbg !1242
  %17 = load i32, ptr %16, align 4, !dbg !1243
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1244
  ret i32 %17, !dbg !1245
}

; Function Attrs: noimplicitfloat
declare !dbg !1246 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1249 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1250 dso_local void @Gfx_BeginFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1251 dso_local void @Pad_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1253 dso_local void @ColorFade_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1254 dso_local void @Snd_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1255 dso_local void @ColorFade_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1256 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1257 dso_local void @Dma_Flush() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1258 dso_local void @File_Stub264D90() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1259 dso_local void @Dma_ResetBuffers() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 2) i32 @Port_EvoSaveRun() local_unnamed_addr #0 !dbg !1260 {
  %1 = alloca %struct.EvoTop, align 4, !DIAssignID !1263
    #dbg_assign(i1 poison, !1262, !DIExpression(), !1263, ptr %1, !DIExpression(), !1264)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #7, !dbg !1265
  %2 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 208) #6, !dbg !1266
  call void @EvoTop_Init(ptr noundef nonnull %1, i32 noundef 1) #8, !dbg !1267
  store i32 -1, ptr @sPortEvoCardResult, align 4, !dbg !1268
  call void @McFlow_SetDoneCb(i32 noundef 0, ptr noundef nonnull @Port_EvoCardSaved, ptr noundef null) #6, !dbg !1269
  call void @McFlow_SetDoneCb(i32 noundef 1, ptr noundef nonnull @Port_EvoCardCancelled, ptr noundef null) #6, !dbg !1270
  %3 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1271
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1272
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1273
  %6 = or i32 %5, 1, !dbg !1274
  store i32 %6, ptr addrspace(271) %4, align 4, !dbg !1275
  call void @DcSave_Start() #6, !dbg !1276
  %7 = load i32, ptr @sPortEvoCardResult, align 4, !dbg !1277
  %8 = icmp slt i32 %7, 0, !dbg !1278
  br i1 %8, label %9, label %12, !dbg !1279

9:                                                ; preds = %0, %9
  call void @Gfx_BeginFrame() #6, !dbg !1280
  call void @Pad_Update() #6, !dbg !1282
  call void @Snd_Update() #6, !dbg !1283
  call void @ColorFade_Update() #6, !dbg !1284
  call void @DcSave_Update() #6, !dbg !1285
  call void @ColorFade_Draw() #6, !dbg !1286
  call void @Gfx_EndFrame(i32 noundef 1) #6, !dbg !1287
  call void @Dma_Flush() #6, !dbg !1288
  call void @File_Stub264D90() #6, !dbg !1289
  %10 = load i32, ptr @sPortEvoCardResult, align 4, !dbg !1277
  %11 = icmp slt i32 %10, 0, !dbg !1290
  br i1 %11, label %9, label %12, !dbg !1291, !llvm.loop !1292

12:                                               ; preds = %9, %0
    #dbg_value(ptr %1, !585, !DIExpression(), !1295)
  call void @IconWin_Term() #6, !dbg !1297
  call void @MsgWin_Term() #6, !dbg !1298
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1299
  call void @Flash_Destroy(ptr noundef nonnull %13) #6, !dbg !1300
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1301
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !1301
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !1302
  br i1 %16, label %19, label %17, !dbg !1303

17:                                               ; preds = %12
  %18 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1304
  call void @Heap_Free(ptr noundef %18) #6, !dbg !1305
  store ptr addrspace(271) null, ptr %14, align 4, !dbg !1306, !DIAssignID !1307
    #dbg_assign(ptr addrspace(271) null, !1262, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1307, ptr %14, !DIExpression(), !1264)
  br label %19, !dbg !1308

19:                                               ; preds = %12, %17
  call void @DcSave_Term() #6, !dbg !1309
  call void @Dma_ResetBuffers() #6, !dbg !1310
  %20 = load i32, ptr @sPortEvoCardResult, align 4, !dbg !1311
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #7, !dbg !1312
  ret i32 %20, !dbg !1313
}

; Function Attrs: noimplicitfloat
declare !dbg !1314 dso_local void @McFlow_SetDoneCb(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @Port_EvoCardSaved() #5 !dbg !1317 {
  store i32 1, ptr @sPortEvoCardResult, align 4, !dbg !1318
  ret void, !dbg !1319
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define internal void @Port_EvoCardCancelled() #5 !dbg !1320 {
  store i32 0, ptr @sPortEvoCardResult, align 4, !dbg !1321
  ret void, !dbg !1322
}

; Function Attrs: noimplicitfloat
declare !dbg !1323 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1326 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!57}
!llvm.module.flags = !{!133, !134, !135, !136, !137, !138, !139}
!llvm.ident = !{!140}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 62, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/menu/menu_w_c.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 17)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 87, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 16)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 88, type: !3, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !2, line: 205, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 14)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 208, type: !16, isLocal: true, isDefinition: true)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !2, line: 217, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 20)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !2, line: 219, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 22)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !2, line: 236, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 6)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !2, line: 269, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 15)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !2, line: 326, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 7)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !2, line: 336, type: !9, isLocal: true, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !2, line: 358, type: !3, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !2, line: 397, type: !52, isLocal: true, isDefinition: true)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 10)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "sPortEvoCardResult", scope: !57, file: !2, line: 459, type: !74, isLocal: true, isDefinition: true)
!57 = distinct !DICompileUnit(language: DW_LANG_C89, file: !58, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !59, globals: !80, splitDebugInlining: false, nameTableKind: None)
!58 = !DIFile(filename: "/src/src/menu/menu_w_c.c", directory: "/src")
!59 = !{!60, !64, !67, !79}
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !62, line: 18, baseType: !63)
!62 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!63 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !62, line: 14, baseType: !66)
!66 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !69, line: 50, baseType: !70)
!69 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !69, line: 47, size: 160, elements: !71)
!71 = !{!72, !78}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !70, file: !69, line: 48, baseType: !73, size: 128)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 128, elements: !76)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !62, line: 17, baseType: !75)
!75 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!76 = !{!77}
!77 = !DISubrange(count: 4)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !70, file: !69, line: 49, baseType: !64, size: 32, offset: 128)
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!80 = !{!0, !7, !12, !81, !86, !91, !96, !98, !103, !105, !110, !112, !114, !116, !14, !19, !21, !26, !31, !36, !41, !46, !48, !50, !55, !121, !126, !131}
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !2, line: 135, type: !83, isLocal: true, isDefinition: true)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 376, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 47)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !2, line: 144, type: !88, isLocal: true, isDefinition: true)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 400, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 50)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !2, line: 148, type: !93, isLocal: true, isDefinition: true)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 408, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 51)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !2, line: 151, type: !88, isLocal: true, isDefinition: true)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !2, line: 154, type: !100, isLocal: true, isDefinition: true)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 416, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 52)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !2, line: 155, type: !100, isLocal: true, isDefinition: true)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !2, line: 158, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 384, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 48)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !2, line: 159, type: !100, isLocal: true, isDefinition: true)
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(scope: null, file: !2, line: 162, type: !107, isLocal: true, isDefinition: true)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !2, line: 163, type: !107, isLocal: true, isDefinition: true)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !2, line: 166, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 464, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 58)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !2, line: 51, type: !123, isLocal: true, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 12)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !2, line: 53, type: !128, isLocal: true, isDefinition: true)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 13)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !2, line: 100, type: !33, isLocal: true, isDefinition: true)
!133 = !{i32 7, !"Dwarf Version", i32 4}
!134 = !{i32 2, !"Debug Info Version", i32 3}
!135 = !{i32 1, !"wchar_size", i32 2}
!136 = !{i32 8, !"PIC Level", i32 2}
!137 = !{i32 7, !"uwtable", i32 2}
!138 = !{i32 1, !"MaxTLSAlign", i32 65536}
!139 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!140 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!141 = distinct !DISubprogram(name: "EvoTop_PlayVoice", scope: !2, file: !2, line: 30, type: !142, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !186, keyInstructions: true)
!142 = !DISubroutineType(types: !143)
!143 = !{null, !144, !74}
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!145 = !DIDerivedType(tag: DW_TAG_typedef, name: "EvoTop", file: !146, line: 81, baseType: !147)
!146 = !DIFile(filename: "include/menu/menu_x.h", directory: "/src")
!147 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EvoTop", file: !146, line: 64, size: 1664, elements: !148)
!148 = !{!149, !150, !151, !167, !168, !170, !171, !172, !173, !174, !178, !179, !180, !181, !182, !183}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !147, file: !146, line: 65, baseType: !60, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !147, file: !146, line: 66, baseType: !60, size: 32, offset: 32)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !147, file: !146, line: 67, baseType: !152, size: 352, offset: 64)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !153, size: 352, elements: !165)
!153 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !69, line: 27, baseType: !154)
!154 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !69, line: 20, size: 352, elements: !155)
!155 = !{!156, !157, !160, !161, !162, !163}
!156 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !154, file: !69, line: 21, baseType: !64, size: 32)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !154, file: !69, line: 22, baseType: !158, size: 32, offset: 32)
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !154, file: !69, line: 23, baseType: !61, size: 32, offset: 64)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !154, file: !69, line: 24, baseType: !61, size: 32, offset: 96)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !154, file: !69, line: 25, baseType: !61, size: 32, offset: 128)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !154, file: !69, line: 26, baseType: !164, size: 192, offset: 160)
!164 = !DICompositeType(tag: DW_TAG_array_type, baseType: !74, size: 192, elements: !34)
!165 = !{!166}
!166 = !DISubrange(count: 1)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !147, file: !146, line: 68, baseType: !159, size: 32, offset: 416)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !147, file: !146, line: 69, baseType: !169, size: 416, offset: 448)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 416, elements: !129)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !147, file: !146, line: 70, baseType: !74, size: 32, offset: 864)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !147, file: !146, line: 71, baseType: !74, size: 32, offset: 896)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !147, file: !146, line: 72, baseType: !159, size: 32, offset: 928)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !147, file: !146, line: 73, baseType: !159, size: 32, offset: 960)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk7C", scope: !147, file: !146, line: 74, baseType: !175, size: 480, offset: 992)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 480, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 60)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !147, file: !146, line: 75, baseType: !74, size: 32, offset: 1472)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !147, file: !146, line: 76, baseType: !74, size: 32, offset: 1504)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !147, file: !146, line: 77, baseType: !74, size: 32, offset: 1536)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !147, file: !146, line: 78, baseType: !74, size: 32, offset: 1568)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !147, file: !146, line: 79, baseType: !74, size: 32, offset: 1600)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "cloud", scope: !147, file: !146, line: 80, baseType: !184, size: 32, offset: 1632)
!184 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !62, line: 21, baseType: !185)
!185 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!186 = !{!187, !188}
!187 = !DILocalVariable(name: "menu", arg: 1, scope: !141, file: !2, line: 30, type: !144)
!188 = !DILocalVariable(name: "line", arg: 2, scope: !141, file: !2, line: 30, type: !74)
!189 = !DILocation(line: 0, scope: !141)
!190 = !DILocation(line: 31, column: 34, scope: !141)
!191 = !DILocation(line: 31, column: 28, scope: !141)
!192 = !DILocation(line: 31, column: 5, scope: !141)
!193 = !DILocation(line: 32, column: 11, scope: !141)
!194 = !DILocation(line: 32, column: 21, scope: !141, atomGroup: 1, atomRank: 1)
!195 = !DILocation(line: 33, column: 1, scope: !141, atomGroup: 2, atomRank: 1)
!196 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !69, file: !69, line: 127, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!197 = !DISubroutineType(types: !198)
!198 = !{null, !199, !74, !74}
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!200 = distinct !DISubprogram(name: "EvoTop_Wrap", scope: !2, file: !2, line: 36, type: !201, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !203, keyInstructions: true)
!201 = !DISubroutineType(types: !202)
!202 = !{!74, !74, !74, !74}
!203 = !{!204, !205, !206}
!204 = !DILocalVariable(name: "value", arg: 1, scope: !200, file: !2, line: 36, type: !74)
!205 = !DILocalVariable(name: "min", arg: 2, scope: !200, file: !2, line: 36, type: !74)
!206 = !DILocalVariable(name: "max", arg: 3, scope: !200, file: !2, line: 36, type: !74)
!207 = !DILocation(line: 0, scope: !200)
!208 = !DILocation(line: 37, column: 15, scope: !209, atomGroup: 1, atomRank: 2)
!209 = distinct !DILexicalBlock(scope: !200, file: !2, line: 37, column: 9)
!210 = !DILocation(line: 37, column: 15, scope: !209, atomGroup: 1, atomRank: 1)
!211 = !DILocation(line: 42, column: 5, scope: !200, atomGroup: 5, atomRank: 1)
!212 = distinct !DISubprogram(name: "EvoTop_SetPlate", scope: !2, file: !2, line: 58, type: !142, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !213, keyInstructions: true)
!213 = !{!214, !215, !216, !220}
!214 = !DILocalVariable(name: "menu", arg: 1, scope: !212, file: !2, line: 58, type: !144)
!215 = !DILocalVariable(name: "on", arg: 2, scope: !212, file: !2, line: 58, type: !74)
!216 = !DILocalVariable(name: "name", scope: !212, file: !2, line: 59, type: !217)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2048, elements: !218)
!218 = !{!219}
!219 = !DISubrange(count: 256)
!220 = !DILocalVariable(name: "flash", scope: !212, file: !2, line: 60, type: !221)
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 32)
!222 = distinct !DIAssignID()
!223 = distinct !DIAssignID()
!224 = !DILocation(line: 0, scope: !212)
!225 = !DILocation(line: 59, column: 5, scope: !212)
!226 = !DILocation(line: 60, column: 44, scope: !212)
!227 = !DILocation(line: 62, column: 45, scope: !212)
!228 = !DILocation(line: 62, column: 52, scope: !212)
!229 = !DILocation(line: 62, column: 5, scope: !212)
!230 = !DILocalVariable(name: "ref", scope: !231, file: !2, line: 47, type: !240)
!231 = distinct !DISubprogram(name: "EvoTop_ClipOnOff", scope: !2, file: !2, line: 46, type: !232, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !236, keyInstructions: true)
!232 = !DISubroutineType(types: !233)
!233 = !{null, !234, !235, !74}
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !153, size: 64)
!235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!236 = !{!237, !238, !239, !230}
!237 = !DILocalVariable(name: "flash", arg: 1, scope: !231, file: !2, line: 46, type: !234)
!238 = !DILocalVariable(name: "name", arg: 2, scope: !231, file: !2, line: 46, type: !235)
!239 = !DILocalVariable(name: "on", arg: 3, scope: !231, file: !2, line: 46, type: !74)
!240 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !69, line: 35, baseType: !241)
!241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !69, line: 32, size: 64, elements: !242)
!242 = !{!243, !244}
!243 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !241, file: !69, line: 33, baseType: !74, size: 32)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !241, file: !69, line: 34, baseType: !74, size: 32, offset: 32)
!245 = !DILocation(line: 0, scope: !231, inlinedAt: !246)
!246 = distinct !DILocation(line: 63, column: 5, scope: !212)
!247 = !DILocation(line: 47, column: 5, scope: !231, inlinedAt: !246)
!248 = !DILocation(line: 49, column: 5, scope: !231, inlinedAt: !246)
!249 = !DILocation(line: 50, column: 9, scope: !250, inlinedAt: !246, atomGroup: 1, atomRank: 2)
!250 = distinct !DILexicalBlock(scope: !231, file: !2, line: 50, column: 9)
!251 = !DILocation(line: 0, scope: !250, inlinedAt: !246)
!252 = !DILocation(line: 55, column: 1, scope: !231, inlinedAt: !246)
!253 = !DILocation(line: 64, column: 1, scope: !212)
!254 = !DILocation(line: 64, column: 1, scope: !212, atomGroup: 2, atomRank: 1)
!255 = !DISubprogram(name: "sprintf", scope: !69, file: !69, line: 87, type: !256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!256 = !DISubroutineType(types: !257)
!257 = !{!74, !235, !258, null}
!258 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !259, size: 64)
!259 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!260 = distinct !DISubprogram(name: "EvoTop_SetPlateText", scope: !2, file: !2, line: 75, type: !261, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !263, keyInstructions: true)
!261 = !DISubroutineType(types: !262)
!262 = !{null, !144}
!263 = !{!264, !265, !274, !275, !276}
!264 = !DILocalVariable(name: "menu", arg: 1, scope: !260, file: !2, line: 75, type: !144)
!265 = !DILocalVariable(name: "uv", scope: !260, file: !2, line: 76, type: !266)
!266 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !69, line: 44, baseType: !267)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !69, line: 38, size: 160, elements: !268)
!268 = !{!269, !270, !271, !272, !273}
!269 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !267, file: !69, line: 39, baseType: !74, size: 32)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !267, file: !69, line: 40, baseType: !74, size: 32, offset: 32)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !267, file: !69, line: 41, baseType: !74, size: 32, offset: 64)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !267, file: !69, line: 42, baseType: !74, size: 32, offset: 96)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !267, file: !69, line: 43, baseType: !74, size: 32, offset: 128)
!274 = !DILocalVariable(name: "name", scope: !260, file: !2, line: 77, type: !217)
!275 = !DILocalVariable(name: "flash", scope: !260, file: !2, line: 78, type: !221)
!276 = !DILocalVariable(name: "i", scope: !260, file: !2, line: 79, type: !74)
!277 = distinct !DIAssignID()
!278 = distinct !DIAssignID()
!279 = distinct !DIAssignID()
!280 = !DILocation(line: 0, scope: !260)
!281 = distinct !DIAssignID()
!282 = !DILocation(line: 76, column: 5, scope: !260)
!283 = !DILocation(line: 77, column: 5, scope: !260)
!284 = !DILocation(line: 78, column: 44, scope: !260)
!285 = !DILocation(line: 82, column: 15, scope: !286, atomGroup: 5, atomRank: 1)
!286 = distinct !DILexicalBlock(scope: !287, file: !2, line: 81, column: 29)
!287 = distinct !DILexicalBlock(scope: !260, file: !2, line: 81, column: 5)
!288 = distinct !DIAssignID()
!289 = !DILocation(line: 83, column: 15, scope: !286, atomGroup: 6, atomRank: 1)
!290 = distinct !DIAssignID()
!291 = !DILocation(line: 84, column: 15, scope: !286, atomGroup: 7, atomRank: 1)
!292 = distinct !DIAssignID()
!293 = !DILocation(line: 85, column: 15, scope: !286, atomGroup: 8, atomRank: 1)
!294 = distinct !DIAssignID()
!295 = !DILocation(line: 86, column: 9, scope: !286)
!296 = !DILocalVariable(name: "ref", scope: !297, file: !2, line: 68, type: !240)
!297 = distinct !DISubprogram(name: "EvoTop_ClipSetUv", scope: !2, file: !2, line: 67, type: !298, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !301, keyInstructions: true)
!298 = !DISubroutineType(types: !299)
!299 = !{null, !234, !235, !235, !300}
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !266, size: 64)
!301 = !{!302, !303, !304, !305, !296}
!302 = !DILocalVariable(name: "flash", arg: 1, scope: !297, file: !2, line: 67, type: !234)
!303 = !DILocalVariable(name: "parent", arg: 2, scope: !297, file: !2, line: 67, type: !235)
!304 = !DILocalVariable(name: "name", arg: 3, scope: !297, file: !2, line: 67, type: !235)
!305 = !DILocalVariable(name: "uv", arg: 4, scope: !297, file: !2, line: 67, type: !300)
!306 = !DILocation(line: 0, scope: !297, inlinedAt: !307)
!307 = distinct !DILocation(line: 87, column: 9, scope: !286)
!308 = !DILocation(line: 68, column: 5, scope: !297, inlinedAt: !307)
!309 = !DILocation(line: 70, column: 5, scope: !297, inlinedAt: !307)
!310 = !DILocation(line: 71, column: 5, scope: !297, inlinedAt: !307)
!311 = !DILocation(line: 72, column: 1, scope: !297, inlinedAt: !307)
!312 = !DILocation(line: 0, scope: !297, inlinedAt: !313)
!313 = distinct !DILocation(line: 88, column: 9, scope: !286)
!314 = !DILocation(line: 68, column: 5, scope: !297, inlinedAt: !313)
!315 = !DILocation(line: 70, column: 5, scope: !297, inlinedAt: !313)
!316 = !DILocation(line: 71, column: 5, scope: !297, inlinedAt: !313)
!317 = !DILocation(line: 72, column: 1, scope: !297, inlinedAt: !313)
!318 = !DILocation(line: 82, column: 15, scope: !286, atomGroup: 55, atomRank: 1)
!319 = !DILocation(line: 83, column: 15, scope: !286, atomGroup: 56, atomRank: 1)
!320 = !DILocation(line: 84, column: 15, scope: !286, atomGroup: 57, atomRank: 1)
!321 = !DILocation(line: 85, column: 15, scope: !286, atomGroup: 58, atomRank: 1)
!322 = !DILocation(line: 82, column: 15, scope: !286, atomGroup: 61, atomRank: 1)
!323 = !DILocation(line: 83, column: 15, scope: !286, atomGroup: 62, atomRank: 1)
!324 = !DILocation(line: 84, column: 15, scope: !286, atomGroup: 63, atomRank: 1)
!325 = !DILocation(line: 85, column: 15, scope: !286, atomGroup: 64, atomRank: 1)
!326 = !DILocation(line: 90, column: 1, scope: !260)
!327 = !DILocation(line: 90, column: 1, scope: !260, atomGroup: 11, atomRank: 1)
!328 = distinct !DISubprogram(name: "EvoTop_Advance", scope: !2, file: !2, line: 104, type: !261, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !329, keyInstructions: true)
!329 = !{!330, !331}
!330 = !DILocalVariable(name: "menu", arg: 1, scope: !328, file: !2, line: 104, type: !144)
!331 = !DILocalVariable(name: "i", scope: !328, file: !2, line: 105, type: !74)
!332 = !DILocation(line: 0, scope: !328)
!333 = !DILocation(line: 108, column: 9, scope: !334)
!334 = distinct !DILexicalBlock(scope: !335, file: !2, line: 107, column: 29)
!335 = distinct !DILexicalBlock(scope: !328, file: !2, line: 107, column: 5)
!336 = !DILocation(line: 110, column: 1, scope: !328, atomGroup: 6, atomRank: 1)
!337 = !DISubprogram(name: "Flash_Advance", scope: !69, file: !69, line: 101, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DISubroutineType(types: !339)
!339 = !{null, !234}
!340 = distinct !DISubprogram(name: "EvoTop_Init", scope: !2, file: !2, line: 128, type: !142, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !341, keyInstructions: true)
!341 = !{!342, !343, !344, !345, !346, !348, !350, !352, !353, !354, !357, !358}
!342 = !DILocalVariable(name: "menu", arg: 1, scope: !340, file: !2, line: 128, type: !144)
!343 = !DILocalVariable(name: "section", arg: 2, scope: !340, file: !2, line: 128, type: !74)
!344 = !DILocalVariable(name: "res", scope: !340, file: !2, line: 129, type: !67)
!345 = !DILocalVariable(name: "flash", scope: !340, file: !2, line: 130, type: !221)
!346 = !DILocalVariable(name: "__r2l1", scope: !347, file: !2, line: 155, type: !67)
!347 = distinct !DILexicalBlock(scope: !340, file: !2, line: 155, column: 6)
!348 = !DILocalVariable(name: "__r2l2", scope: !347, file: !2, line: 155, type: !349)
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 64)
!350 = !DILocalVariable(name: "__r2l3", scope: !351, file: !2, line: 159, type: !349)
!351 = distinct !DILexicalBlock(scope: !340, file: !2, line: 159, column: 6)
!352 = !DILocalVariable(name: "__r2l4", scope: !351, file: !2, line: 159, type: !159)
!353 = !DILocalVariable(name: "__r2l5", scope: !351, file: !2, line: 159, type: !349)
!354 = !DILocalVariable(name: "__r2l6", scope: !355, file: !2, line: 163, type: !356)
!355 = distinct !DILexicalBlock(scope: !340, file: !2, line: 163, column: 6)
!356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!357 = !DILocalVariable(name: "__r2l7", scope: !355, file: !2, line: 163, type: !349)
!358 = !DILocalVariable(name: "__r2l8", scope: !355, file: !2, line: 163, type: !221)
!359 = distinct !DIAssignID()
!360 = !DILocation(line: 0, scope: !340)
!361 = !DILocation(line: 129, column: 5, scope: !340)
!362 = distinct !DIAssignID()
!363 = !DILocation(line: 130, column: 44, scope: !340)
!364 = !DILocation(line: 132, column: 65, scope: !340)
!365 = !DILocation(line: 132, column: 80, scope: !340)
!366 = !DILocation(line: 132, column: 132, scope: !340)
!367 = !DILocation(line: 132, column: 76, scope: !340, atomGroup: 3, atomRank: 2)
!368 = !DILocation(line: 132, column: 16, scope: !340, atomGroup: 3, atomRank: 1)
!369 = !DILocation(line: 133, column: 31, scope: !340)
!370 = !DILocation(line: 133, column: 17, scope: !340, atomGroup: 4, atomRank: 3)
!371 = !DILocation(line: 133, column: 17, scope: !340, atomGroup: 4, atomRank: 2)
!372 = !DILocation(line: 133, column: 11, scope: !340)
!373 = !DILocation(line: 133, column: 15, scope: !340, atomGroup: 4, atomRank: 1)
!374 = !DILocalVariable(name: "menu", arg: 1, scope: !375, file: !2, line: 117, type: !144)
!375 = distinct !DISubprogram(name: "EvoTop_Section", scope: !2, file: !2, line: 117, type: !376, scopeLine: 117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !378, keyInstructions: true)
!376 = !DISubroutineType(types: !377)
!377 = !{!349, !144, !74, !258}
!378 = !{!374, !379, !380}
!379 = !DILocalVariable(name: "n", arg: 2, scope: !375, file: !2, line: 117, type: !74)
!380 = !DILocalVariable(name: "host", arg: 3, scope: !375, file: !2, line: 117, type: !258)
!381 = !DILocation(line: 0, scope: !375, inlinedAt: !382)
!382 = distinct !DILocation(line: 135, column: 38, scope: !340)
!383 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !382)
!384 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !382)
!385 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !382, atomGroup: 1, atomRank: 3)
!386 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !382, atomGroup: 1, atomRank: 2)
!387 = !DILocation(line: 135, column: 9, scope: !340, atomGroup: 5, atomRank: 1)
!388 = distinct !DIAssignID()
!389 = !DILocation(line: 135, column: 116, scope: !340)
!390 = !DILocation(line: 136, column: 22, scope: !340)
!391 = !DILocation(line: 136, column: 28, scope: !340)
!392 = !DILocation(line: 136, column: 11, scope: !340)
!393 = !DILocation(line: 136, column: 18, scope: !340, atomGroup: 6, atomRank: 1)
!394 = !DILocation(line: 137, column: 32, scope: !340, atomGroup: 7, atomRank: 2)
!395 = !DILocation(line: 137, column: 5, scope: !340)
!396 = !DILocation(line: 137, column: 18, scope: !340, atomGroup: 7, atomRank: 1)
!397 = !DILocation(line: 138, column: 28, scope: !340)
!398 = !DILocation(line: 138, column: 32, scope: !340, atomGroup: 8, atomRank: 2)
!399 = !DILocation(line: 138, column: 5, scope: !340)
!400 = !DILocation(line: 138, column: 18, scope: !340, atomGroup: 8, atomRank: 1)
!401 = !DILocation(line: 139, column: 28, scope: !340)
!402 = !DILocation(line: 139, column: 32, scope: !340, atomGroup: 9, atomRank: 2)
!403 = !DILocation(line: 139, column: 5, scope: !340)
!404 = !DILocation(line: 139, column: 18, scope: !340, atomGroup: 9, atomRank: 1)
!405 = !DILocation(line: 140, column: 28, scope: !340)
!406 = !DILocation(line: 140, column: 32, scope: !340, atomGroup: 10, atomRank: 2)
!407 = !DILocation(line: 140, column: 5, scope: !340)
!408 = !DILocation(line: 140, column: 18, scope: !340, atomGroup: 10, atomRank: 1)
!409 = !DILocation(line: 141, column: 28, scope: !340)
!410 = !DILocation(line: 141, column: 32, scope: !340, atomGroup: 11, atomRank: 2)
!411 = !DILocation(line: 141, column: 5, scope: !340)
!412 = !DILocation(line: 141, column: 18, scope: !340, atomGroup: 11, atomRank: 1)
!413 = !DILocation(line: 142, column: 29, scope: !340)
!414 = !DILocation(line: 142, column: 33, scope: !340, atomGroup: 12, atomRank: 2)
!415 = !DILocation(line: 142, column: 5, scope: !340)
!416 = !DILocation(line: 142, column: 19, scope: !340, atomGroup: 12, atomRank: 1)
!417 = !DILocation(line: 143, column: 29, scope: !340)
!418 = !DILocation(line: 143, column: 33, scope: !340, atomGroup: 13, atomRank: 2)
!419 = !DILocation(line: 143, column: 5, scope: !340)
!420 = !DILocation(line: 143, column: 19, scope: !340, atomGroup: 13, atomRank: 1)
!421 = !DILocation(line: 0, scope: !375, inlinedAt: !422)
!422 = distinct !DILocation(line: 144, column: 38, scope: !340)
!423 = !DILocation(line: 118, column: 42, scope: !375, inlinedAt: !422)
!424 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !422)
!425 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !422)
!426 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !422, atomGroup: 1, atomRank: 3)
!427 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !422, atomGroup: 1, atomRank: 2)
!428 = !DILocation(line: 144, column: 9, scope: !340, atomGroup: 14, atomRank: 1)
!429 = distinct !DIAssignID()
!430 = !DILocation(line: 144, column: 119, scope: !340)
!431 = !DILocation(line: 145, column: 22, scope: !340)
!432 = !DILocation(line: 145, column: 28, scope: !340)
!433 = !DILocation(line: 145, column: 5, scope: !340)
!434 = !DILocation(line: 145, column: 18, scope: !340, atomGroup: 15, atomRank: 1)
!435 = !DILocation(line: 146, column: 32, scope: !340, atomGroup: 16, atomRank: 2)
!436 = !DILocation(line: 146, column: 5, scope: !340)
!437 = !DILocation(line: 146, column: 18, scope: !340, atomGroup: 16, atomRank: 1)
!438 = !DILocation(line: 147, column: 28, scope: !340)
!439 = !DILocation(line: 147, column: 32, scope: !340, atomGroup: 17, atomRank: 2)
!440 = !DILocation(line: 147, column: 5, scope: !340)
!441 = !DILocation(line: 147, column: 18, scope: !340, atomGroup: 17, atomRank: 1)
!442 = !DILocation(line: 0, scope: !375, inlinedAt: !443)
!443 = distinct !DILocation(line: 148, column: 38, scope: !340)
!444 = !DILocation(line: 118, column: 42, scope: !375, inlinedAt: !443)
!445 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !443)
!446 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !443)
!447 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !443, atomGroup: 1, atomRank: 3)
!448 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !443, atomGroup: 1, atomRank: 2)
!449 = !DILocation(line: 148, column: 9, scope: !340, atomGroup: 18, atomRank: 1)
!450 = distinct !DIAssignID()
!451 = !DILocation(line: 148, column: 120, scope: !340)
!452 = !DILocation(line: 149, column: 22, scope: !340)
!453 = !DILocation(line: 149, column: 28, scope: !340)
!454 = !DILocation(line: 149, column: 5, scope: !340)
!455 = !DILocation(line: 149, column: 18, scope: !340, atomGroup: 19, atomRank: 1)
!456 = !DILocation(line: 150, column: 33, scope: !340, atomGroup: 20, atomRank: 2)
!457 = !DILocation(line: 150, column: 5, scope: !340)
!458 = !DILocation(line: 150, column: 19, scope: !340, atomGroup: 20, atomRank: 1)
!459 = !DILocation(line: 0, scope: !375, inlinedAt: !460)
!460 = distinct !DILocation(line: 151, column: 38, scope: !340)
!461 = !DILocation(line: 118, column: 42, scope: !375, inlinedAt: !460)
!462 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !460)
!463 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !460)
!464 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !460, atomGroup: 1, atomRank: 3)
!465 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !460, atomGroup: 1, atomRank: 2)
!466 = !DILocation(line: 151, column: 9, scope: !340, atomGroup: 21, atomRank: 1)
!467 = distinct !DIAssignID()
!468 = !DILocation(line: 151, column: 119, scope: !340)
!469 = !DILocation(line: 152, column: 16, scope: !340, atomGroup: 22, atomRank: 2)
!470 = !DILocation(line: 152, column: 11, scope: !340)
!471 = !DILocation(line: 152, column: 14, scope: !340, atomGroup: 22, atomRank: 1)
!472 = !DILocation(line: 0, scope: !375, inlinedAt: !473)
!473 = distinct !DILocation(line: 154, column: 38, scope: !340)
!474 = !DILocation(line: 118, column: 42, scope: !375, inlinedAt: !473)
!475 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !473)
!476 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !473)
!477 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !473, atomGroup: 1, atomRank: 3)
!478 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !473, atomGroup: 1, atomRank: 2)
!479 = !DILocation(line: 154, column: 9, scope: !340, atomGroup: 23, atomRank: 1)
!480 = distinct !DIAssignID()
!481 = !DILocation(line: 154, column: 121, scope: !340)
!482 = !DILocation(line: 155, column: 30, scope: !347, atomGroup: 24, atomRank: 2)
!483 = !DILocation(line: 0, scope: !347)
!484 = !DILocation(line: 0, scope: !375, inlinedAt: !485)
!485 = distinct !DILocation(line: 155, column: 58, scope: !347)
!486 = !DILocation(line: 118, column: 42, scope: !375, inlinedAt: !485)
!487 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !485)
!488 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !485)
!489 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !485, atomGroup: 1, atomRank: 3)
!490 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !485, atomGroup: 1, atomRank: 2)
!491 = !DILocation(line: 155, column: 163, scope: !347)
!492 = !DILocation(line: 155, column: 142, scope: !347)
!493 = !DILocation(line: 156, column: 5, scope: !340)
!494 = !DILocation(line: 0, scope: !375, inlinedAt: !495)
!495 = distinct !DILocation(line: 158, column: 21, scope: !340)
!496 = !DILocation(line: 118, column: 42, scope: !375, inlinedAt: !495)
!497 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !495)
!498 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !495)
!499 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !495, atomGroup: 1, atomRank: 3)
!500 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !495, atomGroup: 1, atomRank: 2)
!501 = !DILocation(line: 158, column: 11, scope: !340)
!502 = !DILocation(line: 158, column: 19, scope: !340, atomGroup: 26, atomRank: 1)
!503 = !DILocation(line: 159, column: 36, scope: !351)
!504 = !DILocation(line: 0, scope: !351)
!505 = !DILocation(line: 0, scope: !375, inlinedAt: !506)
!506 = distinct !DILocation(line: 159, column: 104, scope: !351)
!507 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !506)
!508 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !506)
!509 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !506, atomGroup: 1, atomRank: 3)
!510 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !506, atomGroup: 1, atomRank: 2)
!511 = !DILocation(line: 159, column: 188, scope: !351)
!512 = !DILocation(line: 160, column: 5, scope: !340)
!513 = !DILocation(line: 0, scope: !375, inlinedAt: !514)
!514 = distinct !DILocation(line: 162, column: 23, scope: !340)
!515 = !DILocation(line: 118, column: 42, scope: !375, inlinedAt: !514)
!516 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !514)
!517 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !514)
!518 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !514, atomGroup: 1, atomRank: 3)
!519 = !DILocation(line: 162, column: 11, scope: !340)
!520 = !DILocation(line: 162, column: 21, scope: !340, atomGroup: 30, atomRank: 1)
!521 = !DILocation(line: 0, scope: !355)
!522 = !DILocation(line: 0, scope: !375, inlinedAt: !523)
!523 = distinct !DILocation(line: 163, column: 64, scope: !355)
!524 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !523)
!525 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !523)
!526 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !523, atomGroup: 1, atomRank: 3)
!527 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !523, atomGroup: 1, atomRank: 2)
!528 = !DILocation(line: 163, column: 174, scope: !355)
!529 = !DILocation(line: 164, column: 5, scope: !340)
!530 = !DILocation(line: 0, scope: !375, inlinedAt: !531)
!531 = distinct !DILocation(line: 166, column: 17, scope: !340)
!532 = !DILocation(line: 118, column: 42, scope: !375, inlinedAt: !531)
!533 = !DILocation(line: 118, column: 51, scope: !375, inlinedAt: !531)
!534 = !DILocation(line: 118, column: 97, scope: !375, inlinedAt: !531)
!535 = !DILocation(line: 118, column: 47, scope: !375, inlinedAt: !531, atomGroup: 1, atomRank: 3)
!536 = !DILocation(line: 118, column: 12, scope: !375, inlinedAt: !531, atomGroup: 1, atomRank: 2)
!537 = !DILocation(line: 166, column: 5, scope: !340)
!538 = !DILocation(line: 168, column: 19, scope: !340, atomGroup: 34, atomRank: 2)
!539 = !DILocation(line: 168, column: 11, scope: !340)
!540 = !DILocation(line: 168, column: 17, scope: !340, atomGroup: 34, atomRank: 1)
!541 = !DILocation(line: 169, column: 68, scope: !340)
!542 = !DILocation(line: 169, column: 21, scope: !340)
!543 = !DILocation(line: 169, column: 21, scope: !340, atomGroup: 35, atomRank: 2)
!544 = !DILocation(line: 169, column: 11, scope: !340)
!545 = !DILocation(line: 169, column: 18, scope: !340, atomGroup: 35, atomRank: 1)
!546 = !DILocation(line: 170, column: 11, scope: !340)
!547 = !DILocation(line: 170, column: 21, scope: !340, atomGroup: 36, atomRank: 1)
!548 = !DILocation(line: 171, column: 5, scope: !340)
!549 = !DILocation(line: 172, column: 1, scope: !340)
!550 = !DILocation(line: 172, column: 1, scope: !340, atomGroup: 37, atomRank: 1)
!551 = !DISubprogram(name: "Sprite_Unpack", scope: !69, file: !69, line: 92, type: !552, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!552 = !DISubroutineType(types: !553)
!553 = !{!199, !199, !199, !554}
!554 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!555 = !DISubprogram(name: "Res_RelocateOffsets", scope: !69, file: !69, line: 94, type: !556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!556 = !DISubroutineType(types: !557)
!557 = !{null, !199, !199, !199}
!558 = !DISubprogram(name: "IconWin_Init", scope: !69, file: !69, line: 121, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!559 = !DISubroutineType(types: !560)
!560 = !{null, !199, !199}
!561 = !DISubprogram(name: "IconWin_Open", scope: !69, file: !69, line: 122, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!562 = !DISubroutineType(types: !563)
!563 = !{null}
!564 = !DISubprogram(name: "MsgWin_Init4", linkageName: "MsgWin_Init", scope: !2, file: !2, line: 27, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !199, !199, !74, !199}
!567 = !DISubprogram(name: "MsgWin_Open", scope: !69, file: !69, line: 119, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!568 = !DISubprogram(name: "Flash_Create", scope: !69, file: !69, line: 99, type: !569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!569 = !DISubroutineType(types: !570)
!570 = !{null, !234, !199, !199}
!571 = !DISubprogram(name: "Flash_Play", scope: !69, file: !69, line: 103, type: !572, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!572 = !DISubroutineType(types: !573)
!573 = !{null, !234, !74}
!574 = !DISubprogram(name: "DcSave_Init", scope: !146, file: !146, line: 47, type: !575, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!575 = !DISubroutineType(types: !576)
!576 = !{null, !199}
!577 = !DISubprogram(name: "Rand_Range", scope: !69, file: !69, line: 98, type: !578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!578 = !DISubroutineType(types: !579)
!579 = !{!61, !61}
!580 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !69, file: !69, line: 165, type: !581, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!581 = !DISubroutineType(types: !582)
!582 = !{null, !74, !74}
!583 = distinct !DISubprogram(name: "EvoTop_Term", scope: !2, file: !2, line: 175, type: !261, scopeLine: 175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !584, keyInstructions: true)
!584 = !{!585}
!585 = !DILocalVariable(name: "m", arg: 1, scope: !583, file: !2, line: 175, type: !144)
!586 = !DILocation(line: 0, scope: !583)
!587 = !DILocation(line: 176, column: 5, scope: !583)
!588 = !DILocation(line: 177, column: 5, scope: !583)
!589 = !DILocation(line: 178, column: 23, scope: !583)
!590 = !DILocation(line: 178, column: 5, scope: !583)
!591 = !DILocation(line: 179, column: 12, scope: !592)
!592 = distinct !DILexicalBlock(scope: !583, file: !2, line: 179, column: 9)
!593 = !DILocation(line: 179, column: 16, scope: !592, atomGroup: 1, atomRank: 2)
!594 = !DILocation(line: 179, column: 16, scope: !592, atomGroup: 1, atomRank: 1)
!595 = !DILocation(line: 180, column: 19, scope: !596)
!596 = distinct !DILexicalBlock(scope: !592, file: !2, line: 179, column: 22)
!597 = !DILocation(line: 180, column: 9, scope: !596)
!598 = !DILocation(line: 181, column: 16, scope: !596, atomGroup: 2, atomRank: 1)
!599 = !DILocation(line: 182, column: 5, scope: !596)
!600 = !DILocation(line: 183, column: 5, scope: !583)
!601 = !DILocation(line: 184, column: 1, scope: !583, atomGroup: 3, atomRank: 1)
!602 = !DISubprogram(name: "IconWin_Term", scope: !69, file: !69, line: 125, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!603 = !DISubprogram(name: "MsgWin_Term", scope: !69, file: !69, line: 117, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!604 = !DISubprogram(name: "Flash_Destroy", scope: !69, file: !69, line: 100, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!605 = !DISubprogram(name: "Heap_Free", scope: !69, file: !69, line: 91, type: !575, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!606 = !DISubprogram(name: "DcSave_Term", scope: !146, file: !146, line: 48, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = distinct !DISubprogram(name: "EvoTop_ScissorCloud1", scope: !2, file: !2, line: 187, type: !562, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, keyInstructions: true)
!608 = !DILocation(line: 188, column: 5, scope: !607)
!609 = !DILocation(line: 189, column: 1, scope: !607, atomGroup: 1, atomRank: 1)
!610 = !DISubprogram(name: "Sprite_SetScissor", scope: !146, file: !146, line: 24, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!611 = !DISubroutineType(types: !612)
!612 = !{null, !74, !74, !74, !74}
!613 = distinct !DISubprogram(name: "EvoTop_ScissorCloud2", scope: !2, file: !2, line: 192, type: !562, scopeLine: 192, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, keyInstructions: true)
!614 = !DILocation(line: 193, column: 5, scope: !613)
!615 = !DILocation(line: 194, column: 1, scope: !613, atomGroup: 1, atomRank: 1)
!616 = distinct !DISubprogram(name: "EvoTop_ScissorOff", scope: !2, file: !2, line: 197, type: !562, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, keyInstructions: true)
!617 = !DILocation(line: 198, column: 5, scope: !616)
!618 = !DILocation(line: 199, column: 1, scope: !616, atomGroup: 1, atomRank: 1)
!619 = distinct !DISubprogram(name: "EvoTop_SetCloudClips", scope: !2, file: !2, line: 202, type: !261, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !620, keyInstructions: true)
!620 = !{!621, !622}
!621 = !DILocalVariable(name: "m", arg: 1, scope: !619, file: !2, line: 202, type: !144)
!622 = !DILocalVariable(name: "ref", scope: !619, file: !2, line: 203, type: !240)
!623 = distinct !DIAssignID()
!624 = !DILocation(line: 0, scope: !619)
!625 = !DILocation(line: 203, column: 5, scope: !619)
!626 = !DILocation(line: 205, column: 25, scope: !619)
!627 = !DILocation(line: 205, column: 5, scope: !619)
!628 = !DILocation(line: 206, column: 5, scope: !619)
!629 = !DILocation(line: 207, column: 5, scope: !619)
!630 = !DILocation(line: 208, column: 5, scope: !619)
!631 = !DILocation(line: 209, column: 5, scope: !619)
!632 = !DILocation(line: 210, column: 5, scope: !619)
!633 = !DILocation(line: 211, column: 1, scope: !619)
!634 = !DILocation(line: 211, column: 1, scope: !619, atomGroup: 1, atomRank: 1)
!635 = !DISubprogram(name: "Flash_FindLabel", scope: !69, file: !69, line: 105, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{null, !234, !235, !235, !638}
!638 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !240, size: 64)
!639 = !DISubprogram(name: "Flash_ClipSetCallbackA", scope: !146, file: !146, line: 25, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!640 = !DISubroutineType(types: !641)
!641 = !{null, !234, !638, !199, !199}
!642 = !DISubprogram(name: "Flash_ClipSetCallbackB", scope: !146, file: !146, line: 26, type: !640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!643 = distinct !DISubprogram(name: "EvoTop_UpdateFace", scope: !2, file: !2, line: 214, type: !261, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !644, keyInstructions: true)
!644 = !{!645, !646}
!645 = !DILocalVariable(name: "m", arg: 1, scope: !643, file: !2, line: 214, type: !144)
!646 = !DILocalVariable(name: "ref", scope: !643, file: !2, line: 215, type: !240)
!647 = distinct !DIAssignID()
!648 = !DILocation(line: 0, scope: !643)
!649 = !DILocation(line: 215, column: 5, scope: !643)
!650 = !DILocation(line: 217, column: 25, scope: !643)
!651 = !DILocation(line: 217, column: 5, scope: !643)
!652 = !DILocation(line: 218, column: 45, scope: !643)
!653 = !DILocation(line: 218, column: 5, scope: !643)
!654 = !DILocation(line: 219, column: 5, scope: !643)
!655 = !DILocation(line: 220, column: 9, scope: !656)
!656 = distinct !DILexicalBlock(scope: !643, file: !2, line: 220, column: 9)
!657 = !DILocation(line: 220, column: 26, scope: !656, atomGroup: 1, atomRank: 2)
!658 = !DILocation(line: 220, column: 31, scope: !656, atomGroup: 1, atomRank: 1)
!659 = !DILocation(line: 220, column: 35, scope: !656)
!660 = !DILocation(line: 220, column: 35, scope: !656, atomGroup: 2, atomRank: 2)
!661 = !DILocation(line: 220, column: 31, scope: !656, atomGroup: 2, atomRank: 1)
!662 = !DILocation(line: 221, column: 48, scope: !663)
!663 = distinct !DILexicalBlock(scope: !656, file: !2, line: 220, column: 55)
!664 = !DILocation(line: 221, column: 9, scope: !663)
!665 = !DILocation(line: 222, column: 5, scope: !663)
!666 = !DILocation(line: 223, column: 9, scope: !667)
!667 = distinct !DILexicalBlock(scope: !656, file: !2, line: 222, column: 12)
!668 = !DILocation(line: 225, column: 1, scope: !643)
!669 = !DILocation(line: 225, column: 1, scope: !643, atomGroup: 3, atomRank: 1)
!670 = !DISubprogram(name: "FlashAnim_Blink", scope: !69, file: !69, line: 110, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!671 = !DISubroutineType(types: !672)
!672 = !{null, !234, !638, !554, !74}
!673 = !DISubprogram(name: "Voice_GetStat", scope: !69, file: !69, line: 126, type: !674, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!674 = !DISubroutineType(types: !675)
!675 = !{!74, !74}
!676 = !DISubprogram(name: "DcSave_IsStarted", scope: !146, file: !146, line: 53, type: !677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!677 = !DISubroutineType(types: !678)
!678 = !{!74}
!679 = !DISubprogram(name: "FlashAnim_Talk", scope: !69, file: !69, line: 111, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!680 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !69, file: !69, line: 112, type: !681, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!681 = !DISubroutineType(types: !682)
!682 = !{null, !234, !638, !74}
!683 = distinct !DISubprogram(name: "EvoTop_Draw", scope: !2, file: !2, line: 228, type: !261, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !684, keyInstructions: true)
!684 = !{!685, !686, !687, !688, !689, !690}
!685 = !DILocalVariable(name: "m", arg: 1, scope: !683, file: !2, line: 228, type: !144)
!686 = !DILocalVariable(name: "ref", scope: !683, file: !2, line: 229, type: !240)
!687 = !DILocalVariable(name: "uv", scope: !683, file: !2, line: 230, type: !266)
!688 = !DILocalVariable(name: "name", scope: !683, file: !2, line: 231, type: !217)
!689 = !DILocalVariable(name: "i", scope: !683, file: !2, line: 232, type: !74)
!690 = !DILocalVariable(name: "flash", scope: !683, file: !2, line: 233, type: !221)
!691 = distinct !DIAssignID()
!692 = distinct !DIAssignID()
!693 = distinct !DIAssignID()
!694 = distinct !DIAssignID()
!695 = !DILocation(line: 0, scope: !683)
!696 = distinct !DIAssignID()
!697 = distinct !DIAssignID()
!698 = !DILocation(line: 229, column: 5, scope: !683)
!699 = !DILocation(line: 230, column: 5, scope: !683)
!700 = !DILocation(line: 231, column: 5, scope: !683)
!701 = !DILocation(line: 235, column: 14, scope: !702)
!702 = distinct !DILexicalBlock(scope: !683, file: !2, line: 235, column: 9)
!703 = !DILocation(line: 235, column: 20, scope: !702)
!704 = !DILocation(line: 235, column: 20, scope: !702, atomGroup: 1, atomRank: 2)
!705 = !DILocation(line: 235, column: 9, scope: !702, atomGroup: 1, atomRank: 1)
!706 = !DILocation(line: 236, column: 29, scope: !707)
!707 = distinct !DILexicalBlock(scope: !702, file: !2, line: 235, column: 26)
!708 = !DILocation(line: 236, column: 9, scope: !707)
!709 = !DILocation(line: 237, column: 18, scope: !707)
!710 = !DILocation(line: 237, column: 18, scope: !707, atomGroup: 2, atomRank: 2)
!711 = !DILocation(line: 237, column: 18, scope: !707, atomGroup: 2, atomRank: 1)
!712 = !DILocation(line: 238, column: 5, scope: !707)
!713 = !DILocation(line: 239, column: 14, scope: !714)
!714 = distinct !DILexicalBlock(scope: !683, file: !2, line: 239, column: 9)
!715 = !DILocation(line: 239, column: 20, scope: !714)
!716 = !DILocation(line: 239, column: 20, scope: !714, atomGroup: 3, atomRank: 2)
!717 = !DILocation(line: 239, column: 9, scope: !714, atomGroup: 3, atomRank: 1)
!718 = !DILocation(line: 240, column: 25, scope: !719)
!719 = distinct !DILexicalBlock(scope: !720, file: !2, line: 240, column: 13)
!720 = distinct !DILexicalBlock(scope: !714, file: !2, line: 239, column: 26)
!721 = !DILocation(line: 240, column: 31, scope: !719)
!722 = !DILocation(line: 240, column: 31, scope: !719, atomGroup: 4, atomRank: 2)
!723 = !DILocation(line: 240, column: 31, scope: !719, atomGroup: 4, atomRank: 1)
!724 = !DILocation(line: 241, column: 24, scope: !725)
!725 = distinct !DILexicalBlock(scope: !719, file: !2, line: 240, column: 36)
!726 = !DILocation(line: 241, column: 24, scope: !725, atomGroup: 5, atomRank: 2)
!727 = !DILocation(line: 241, column: 13, scope: !725, atomGroup: 5, atomRank: 1)
!728 = !DILocation(line: 243, column: 27, scope: !729, atomGroup: 6, atomRank: 1)
!729 = distinct !DILexicalBlock(scope: !725, file: !2, line: 241, column: 32)
!730 = !DILocation(line: 0, scope: !141, inlinedAt: !731)
!731 = distinct !DILocation(line: 244, column: 17, scope: !729)
!732 = !DILocation(line: 245, column: 17, scope: !729, atomGroup: 7, atomRank: 1)
!733 = !DILocation(line: 0, scope: !141, inlinedAt: !734)
!734 = distinct !DILocation(line: 250, column: 17, scope: !729)
!735 = !DILocation(line: 251, column: 17, scope: !729, atomGroup: 9, atomRank: 1)
!736 = !DILocation(line: 0, scope: !141, inlinedAt: !737)
!737 = distinct !DILocation(line: 253, column: 17, scope: !729)
!738 = !DILocation(line: 254, column: 17, scope: !729, atomGroup: 10, atomRank: 1)
!739 = !DILocation(line: 31, column: 34, scope: !141, inlinedAt: !740)
!740 = !DILocation(line: 0, scope: !729)
!741 = !DILocation(line: 31, column: 28, scope: !141, inlinedAt: !740)
!742 = !DILocation(line: 31, column: 5, scope: !141, inlinedAt: !740)
!743 = !DILocation(line: 32, column: 11, scope: !141, inlinedAt: !740)
!744 = !DILocation(line: 32, column: 21, scope: !141, inlinedAt: !740, atomGroup: 75, atomRank: 1)
!745 = !DILocation(line: 59, column: 5, scope: !212, inlinedAt: !746)
!746 = distinct !DILocation(line: 256, column: 13, scope: !725)
!747 = !DILocation(line: 0, scope: !212, inlinedAt: !746)
!748 = !DILocation(line: 60, column: 44, scope: !212, inlinedAt: !746)
!749 = !DILocation(line: 62, column: 45, scope: !212, inlinedAt: !746)
!750 = !DILocation(line: 62, column: 52, scope: !212, inlinedAt: !746)
!751 = !DILocation(line: 62, column: 5, scope: !212, inlinedAt: !746)
!752 = !DILocation(line: 0, scope: !231, inlinedAt: !753)
!753 = distinct !DILocation(line: 63, column: 5, scope: !212, inlinedAt: !746)
!754 = !DILocation(line: 47, column: 5, scope: !231, inlinedAt: !753)
!755 = !DILocation(line: 49, column: 5, scope: !231, inlinedAt: !753)
!756 = !DILocation(line: 0, scope: !250, inlinedAt: !753)
!757 = !DILocation(line: 55, column: 1, scope: !231, inlinedAt: !753)
!758 = !DILocation(line: 64, column: 1, scope: !212, inlinedAt: !746)
!759 = !DILocation(line: 257, column: 22, scope: !725)
!760 = !DILocation(line: 257, column: 22, scope: !725, atomGroup: 11, atomRank: 2)
!761 = !DILocation(line: 257, column: 22, scope: !725, atomGroup: 11, atomRank: 1)
!762 = !DILocation(line: 258, column: 9, scope: !725)
!763 = !DILocation(line: 260, column: 5, scope: !683)
!764 = !DILocation(line: 261, column: 5, scope: !683)
!765 = !DILocation(line: 0, scope: !619, inlinedAt: !766)
!766 = distinct !DILocation(line: 262, column: 5, scope: !683)
!767 = !DILocation(line: 203, column: 5, scope: !619, inlinedAt: !766)
!768 = !DILocation(line: 205, column: 25, scope: !619, inlinedAt: !766)
!769 = !DILocation(line: 205, column: 5, scope: !619, inlinedAt: !766)
!770 = !DILocation(line: 206, column: 5, scope: !619, inlinedAt: !766)
!771 = !DILocation(line: 207, column: 5, scope: !619, inlinedAt: !766)
!772 = !DILocation(line: 208, column: 5, scope: !619, inlinedAt: !766)
!773 = !DILocation(line: 209, column: 5, scope: !619, inlinedAt: !766)
!774 = !DILocation(line: 210, column: 5, scope: !619, inlinedAt: !766)
!775 = !DILocation(line: 211, column: 1, scope: !619, inlinedAt: !766)
!776 = !DILocation(line: 264, column: 8, scope: !683)
!777 = !DILocation(line: 264, column: 11, scope: !683, atomGroup: 13, atomRank: 1)
!778 = distinct !DIAssignID()
!779 = !DILocation(line: 265, column: 8, scope: !683)
!780 = !DILocation(line: 265, column: 11, scope: !683, atomGroup: 14, atomRank: 1)
!781 = distinct !DIAssignID()
!782 = !DILocation(line: 266, column: 11, scope: !683, atomGroup: 15, atomRank: 1)
!783 = distinct !DIAssignID()
!784 = !DILocation(line: 267, column: 8, scope: !683)
!785 = !DILocation(line: 267, column: 11, scope: !683, atomGroup: 16, atomRank: 1)
!786 = distinct !DIAssignID()
!787 = !DILocation(line: 269, column: 9, scope: !788)
!788 = distinct !DILexicalBlock(scope: !789, file: !2, line: 268, column: 29)
!789 = distinct !DILexicalBlock(scope: !683, file: !2, line: 268, column: 5)
!790 = !DILocation(line: 270, column: 9, scope: !788)
!791 = !DILocation(line: 271, column: 9, scope: !788)
!792 = !DILocation(line: 273, column: 27, scope: !683)
!793 = !DILocation(line: 273, column: 24, scope: !683)
!794 = !DILocation(line: 273, column: 5, scope: !683)
!795 = !DILocation(line: 275, column: 9, scope: !796)
!796 = distinct !DILexicalBlock(scope: !797, file: !2, line: 274, column: 29)
!797 = distinct !DILexicalBlock(scope: !683, file: !2, line: 274, column: 5)
!798 = !DILocation(line: 277, column: 5, scope: !683)
!799 = !DILocation(line: 278, column: 26, scope: !683)
!800 = !DILocation(line: 278, column: 5, scope: !683)
!801 = !DILocation(line: 279, column: 5, scope: !683)
!802 = !DILocation(line: 280, column: 1, scope: !683)
!803 = !DILocation(line: 280, column: 1, scope: !683, atomGroup: 27, atomRank: 1)
!804 = !DISubprogram(name: "Flash_GotoLabel", scope: !69, file: !69, line: 104, type: !232, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!805 = !DISubprogram(name: "FlashAnim_Scroll", scope: !69, file: !69, line: 115, type: !806, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!806 = !DISubroutineType(types: !807)
!807 = !{null, !234, !638, !300, !808, !808, !184, !184}
!808 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !184, size: 64)
!809 = !DISubprogram(name: "Sprite_DrawPicture", scope: !69, file: !69, line: 93, type: !810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!810 = !DISubroutineType(types: !811)
!811 = !{null, !199, !74, !74, !74}
!812 = !DISubprogram(name: "Flash_Draw", scope: !69, file: !69, line: 102, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!813 = !DISubprogram(name: "IconWin_Draw", scope: !69, file: !69, line: 124, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!814 = !DISubprogram(name: "MsgWin_Draw", scope: !69, file: !69, line: 118, type: !815, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!815 = !DISubroutineType(types: !816)
!816 = !{null, !74, !74, !74}
!817 = !DISubprogram(name: "DcSave_Update", scope: !146, file: !146, line: 50, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!818 = distinct !DISubprogram(name: "EvoTop_Input", scope: !2, file: !2, line: 288, type: !261, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !819, keyInstructions: true)
!819 = !{!820}
!820 = !DILocalVariable(name: "m", arg: 1, scope: !818, file: !2, line: 288, type: !144)
!821 = !DILocation(line: 0, scope: !818)
!822 = !DILocation(line: 289, column: 14, scope: !823)
!823 = distinct !DILexicalBlock(scope: !818, file: !2, line: 289, column: 9)
!824 = !DILocation(line: 289, column: 23, scope: !823)
!825 = !DILocation(line: 289, column: 29, scope: !823)
!826 = !DILocation(line: 289, column: 29, scope: !823, atomGroup: 1, atomRank: 2)
!827 = !DILocation(line: 289, column: 9, scope: !823, atomGroup: 1, atomRank: 1)
!828 = !DILocation(line: 292, column: 12, scope: !829)
!829 = distinct !DILexicalBlock(scope: !818, file: !2, line: 292, column: 9)
!830 = !DILocation(line: 292, column: 18, scope: !829)
!831 = !DILocation(line: 292, column: 18, scope: !829, atomGroup: 3, atomRank: 2)
!832 = !DILocation(line: 292, column: 18, scope: !829, atomGroup: 3, atomRank: 1)
!833 = !DILocation(line: 295, column: 9, scope: !834)
!834 = distinct !DILexicalBlock(scope: !818, file: !2, line: 295, column: 9)
!835 = !DILocation(line: 295, column: 20, scope: !834)
!836 = !DILocation(line: 295, column: 26, scope: !834)
!837 = !DILocation(line: 295, column: 26, scope: !834, atomGroup: 5, atomRank: 2)
!838 = !DILocation(line: 295, column: 26, scope: !834, atomGroup: 5, atomRank: 1)
!839 = !DILocation(line: 298, column: 9, scope: !840)
!840 = distinct !DILexicalBlock(scope: !818, file: !2, line: 298, column: 9)
!841 = !DILocation(line: 298, column: 9, scope: !840, atomGroup: 7, atomRank: 2)
!842 = !DILocation(line: 298, column: 9, scope: !840, atomGroup: 7, atomRank: 1)
!843 = !DILocation(line: 301, column: 18, scope: !844)
!844 = distinct !DILexicalBlock(scope: !818, file: !2, line: 301, column: 9)
!845 = !DILocation(line: 301, column: 10, scope: !844, atomGroup: 9, atomRank: 2)
!846 = !DILocation(line: 301, column: 30, scope: !844, atomGroup: 9, atomRank: 1)
!847 = !DILocation(line: 301, column: 33, scope: !844)
!848 = !DILocation(line: 301, column: 50, scope: !844, atomGroup: 10, atomRank: 2)
!849 = !DILocation(line: 301, column: 56, scope: !844, atomGroup: 10, atomRank: 1)
!850 = !DILocation(line: 301, column: 62, scope: !844)
!851 = !DILocation(line: 301, column: 72, scope: !844, atomGroup: 11, atomRank: 2)
!852 = !DILocation(line: 301, column: 56, scope: !844, atomGroup: 11, atomRank: 1)
!853 = !DILocation(line: 302, column: 32, scope: !854)
!854 = distinct !DILexicalBlock(scope: !844, file: !2, line: 301, column: 78)
!855 = !DILocation(line: 302, column: 39, scope: !854)
!856 = !DILocation(line: 0, scope: !141, inlinedAt: !857)
!857 = distinct !DILocation(line: 302, column: 9, scope: !854)
!858 = !DILocation(line: 31, column: 34, scope: !141, inlinedAt: !857)
!859 = !DILocation(line: 31, column: 28, scope: !141, inlinedAt: !857)
!860 = !DILocation(line: 31, column: 5, scope: !141, inlinedAt: !857)
!861 = !DILocation(line: 32, column: 21, scope: !141, inlinedAt: !857, atomGroup: 1, atomRank: 1)
!862 = !DILocation(line: 303, column: 5, scope: !854)
!863 = !DILocation(line: 304, column: 17, scope: !864)
!864 = distinct !DILexicalBlock(scope: !818, file: !2, line: 304, column: 9)
!865 = !DILocation(line: 304, column: 9, scope: !864, atomGroup: 12, atomRank: 2)
!866 = !DILocation(line: 304, column: 28, scope: !864, atomGroup: 12, atomRank: 1)
!867 = !DILocation(line: 305, column: 12, scope: !868)
!868 = distinct !DILexicalBlock(scope: !864, file: !2, line: 304, column: 52)
!869 = !DILocation(line: 305, column: 18, scope: !868, atomGroup: 14, atomRank: 1)
!870 = !DILocation(line: 306, column: 5, scope: !868)
!871 = !DILocation(line: 307, column: 14, scope: !872)
!872 = distinct !DILexicalBlock(scope: !818, file: !2, line: 307, column: 9)
!873 = !DILocation(line: 307, column: 20, scope: !872)
!874 = !DILocation(line: 307, column: 20, scope: !872, atomGroup: 15, atomRank: 2)
!875 = !DILocation(line: 307, column: 9, scope: !872, atomGroup: 15, atomRank: 1)
!876 = !DILocation(line: 308, column: 21, scope: !877)
!877 = distinct !DILexicalBlock(scope: !878, file: !2, line: 308, column: 13)
!878 = distinct !DILexicalBlock(scope: !872, file: !2, line: 307, column: 29)
!879 = !DILocation(line: 308, column: 32, scope: !877)
!880 = !DILocation(line: 308, column: 32, scope: !877, atomGroup: 16, atomRank: 2)
!881 = !DILocation(line: 308, column: 32, scope: !877, atomGroup: 16, atomRank: 1)
!882 = !DILocation(line: 309, column: 13, scope: !883)
!883 = distinct !DILexicalBlock(scope: !877, file: !2, line: 308, column: 37)
!884 = !DILocation(line: 310, column: 16, scope: !883)
!885 = !DILocation(line: 310, column: 22, scope: !883)
!886 = !DILocation(line: 310, column: 22, scope: !883, atomGroup: 17, atomRank: 2)
!887 = !DILocation(line: 0, scope: !200, inlinedAt: !888)
!888 = distinct !DILocation(line: 311, column: 25, scope: !883)
!889 = !DILocation(line: 37, column: 15, scope: !209, inlinedAt: !888, atomGroup: 1, atomRank: 2)
!890 = !DILocation(line: 37, column: 15, scope: !209, inlinedAt: !888, atomGroup: 1, atomRank: 1)
!891 = !DILocation(line: 311, column: 23, scope: !883, atomGroup: 18, atomRank: 1)
!892 = !DILocation(line: 312, column: 13, scope: !883)
!893 = !DILocation(line: 313, column: 13, scope: !883)
!894 = !DILocation(line: 314, column: 36, scope: !883)
!895 = !DILocation(line: 314, column: 43, scope: !883)
!896 = !DILocation(line: 0, scope: !141, inlinedAt: !897)
!897 = distinct !DILocation(line: 314, column: 13, scope: !883)
!898 = !DILocation(line: 31, column: 34, scope: !141, inlinedAt: !897)
!899 = !DILocation(line: 31, column: 28, scope: !141, inlinedAt: !897)
!900 = !DILocation(line: 31, column: 5, scope: !141, inlinedAt: !897)
!901 = !DILocation(line: 32, column: 11, scope: !141, inlinedAt: !897)
!902 = !DILocation(line: 32, column: 21, scope: !141, inlinedAt: !897, atomGroup: 1, atomRank: 1)
!903 = !DILocation(line: 315, column: 9, scope: !883)
!904 = !DILocation(line: 315, column: 39, scope: !905)
!905 = distinct !DILexicalBlock(scope: !877, file: !2, line: 315, column: 20)
!906 = !DILocation(line: 315, column: 39, scope: !905, atomGroup: 19, atomRank: 2)
!907 = !DILocation(line: 315, column: 39, scope: !905, atomGroup: 19, atomRank: 1)
!908 = !DILocation(line: 316, column: 13, scope: !909)
!909 = distinct !DILexicalBlock(scope: !905, file: !2, line: 315, column: 44)
!910 = !DILocation(line: 317, column: 16, scope: !909)
!911 = !DILocation(line: 317, column: 22, scope: !909)
!912 = !DILocation(line: 317, column: 22, scope: !909, atomGroup: 20, atomRank: 2)
!913 = !DILocation(line: 0, scope: !200, inlinedAt: !914)
!914 = distinct !DILocation(line: 318, column: 25, scope: !909)
!915 = !DILocation(line: 37, column: 15, scope: !209, inlinedAt: !914, atomGroup: 1, atomRank: 2)
!916 = !DILocation(line: 37, column: 15, scope: !209, inlinedAt: !914, atomGroup: 1, atomRank: 1)
!917 = !DILocation(line: 318, column: 23, scope: !909, atomGroup: 21, atomRank: 1)
!918 = !DILocation(line: 319, column: 13, scope: !909)
!919 = !DILocation(line: 320, column: 13, scope: !909)
!920 = !DILocation(line: 321, column: 36, scope: !909)
!921 = !DILocation(line: 321, column: 43, scope: !909)
!922 = !DILocation(line: 0, scope: !141, inlinedAt: !923)
!923 = distinct !DILocation(line: 321, column: 13, scope: !909)
!924 = !DILocation(line: 31, column: 34, scope: !141, inlinedAt: !923)
!925 = !DILocation(line: 31, column: 28, scope: !141, inlinedAt: !923)
!926 = !DILocation(line: 31, column: 5, scope: !141, inlinedAt: !923)
!927 = !DILocation(line: 32, column: 11, scope: !141, inlinedAt: !923)
!928 = !DILocation(line: 32, column: 21, scope: !141, inlinedAt: !923, atomGroup: 1, atomRank: 1)
!929 = !DILocation(line: 322, column: 9, scope: !909)
!930 = !DILocation(line: 322, column: 28, scope: !931)
!931 = distinct !DILexicalBlock(scope: !905, file: !2, line: 322, column: 20)
!932 = !DILocation(line: 322, column: 40, scope: !931)
!933 = !DILocation(line: 322, column: 40, scope: !931, atomGroup: 22, atomRank: 2)
!934 = !DILocation(line: 322, column: 40, scope: !931, atomGroup: 22, atomRank: 1)
!935 = !DILocation(line: 323, column: 13, scope: !936)
!936 = distinct !DILexicalBlock(scope: !931, file: !2, line: 322, column: 49)
!937 = !DILocation(line: 324, column: 24, scope: !936)
!938 = !DILocation(line: 324, column: 24, scope: !936, atomGroup: 23, atomRank: 2)
!939 = !DILocation(line: 324, column: 13, scope: !936, atomGroup: 23, atomRank: 1)
!940 = !DILocation(line: 326, column: 17, scope: !941)
!941 = distinct !DILexicalBlock(scope: !936, file: !2, line: 324, column: 32)
!942 = !DILocation(line: 327, column: 26, scope: !941)
!943 = !DILocation(line: 327, column: 26, scope: !941, atomGroup: 24, atomRank: 2)
!944 = !DILocation(line: 327, column: 26, scope: !941, atomGroup: 24, atomRank: 1)
!945 = !DILocation(line: 329, column: 17, scope: !941, atomGroup: 26, atomRank: 1)
!946 = !DILocation(line: 331, column: 17, scope: !941)
!947 = !DILocation(line: 332, column: 26, scope: !941)
!948 = !DILocation(line: 332, column: 26, scope: !941, atomGroup: 27, atomRank: 2)
!949 = !DILocation(line: 332, column: 26, scope: !941, atomGroup: 27, atomRank: 1)
!950 = !DILocation(line: 334, column: 17, scope: !941, atomGroup: 29, atomRank: 1)
!951 = !DILocation(line: 336, column: 17, scope: !941)
!952 = !DILocation(line: 337, column: 26, scope: !941)
!953 = !DILocation(line: 337, column: 26, scope: !941, atomGroup: 30, atomRank: 2)
!954 = !DILocation(line: 337, column: 26, scope: !941, atomGroup: 30, atomRank: 1)
!955 = !DILocation(line: 0, scope: !141, inlinedAt: !956)
!956 = distinct !DILocation(line: 338, column: 17, scope: !941)
!957 = !DILocation(line: 31, column: 34, scope: !141, inlinedAt: !956)
!958 = !DILocation(line: 31, column: 28, scope: !141, inlinedAt: !956)
!959 = !DILocation(line: 31, column: 5, scope: !141, inlinedAt: !956)
!960 = !DILocation(line: 339, column: 17, scope: !941, atomGroup: 31, atomRank: 1)
!961 = !DILocation(line: 0, scope: !941)
!962 = !DILocation(line: 341, column: 13, scope: !936)
!963 = !DILocation(line: 342, column: 9, scope: !936)
!964 = !DILocation(line: 342, column: 40, scope: !965)
!965 = distinct !DILexicalBlock(scope: !931, file: !2, line: 342, column: 20)
!966 = !DILocation(line: 342, column: 40, scope: !965, atomGroup: 32, atomRank: 2)
!967 = !DILocation(line: 342, column: 40, scope: !965, atomGroup: 32, atomRank: 1)
!968 = !DILocation(line: 343, column: 16, scope: !969)
!969 = distinct !DILexicalBlock(scope: !965, file: !2, line: 342, column: 49)
!970 = !DILocation(line: 343, column: 23, scope: !969, atomGroup: 33, atomRank: 1)
!971 = !DILocation(line: 344, column: 22, scope: !969, atomGroup: 34, atomRank: 2)
!972 = !DILocation(line: 344, column: 22, scope: !969, atomGroup: 34, atomRank: 1)
!973 = !DILocation(line: 345, column: 13, scope: !969)
!974 = !DILocation(line: 346, column: 17, scope: !975)
!975 = distinct !DILexicalBlock(scope: !969, file: !2, line: 346, column: 17)
!976 = !DILocation(line: 346, column: 28, scope: !975)
!977 = !DILocation(line: 346, column: 34, scope: !975)
!978 = !DILocation(line: 346, column: 34, scope: !975, atomGroup: 35, atomRank: 2)
!979 = !DILocation(line: 346, column: 34, scope: !975, atomGroup: 35, atomRank: 1)
!980 = !DILocation(line: 347, column: 17, scope: !981)
!981 = distinct !DILexicalBlock(scope: !975, file: !2, line: 346, column: 39)
!982 = !DILocation(line: 348, column: 13, scope: !981)
!983 = !DILocation(line: 350, column: 12, scope: !878)
!984 = !DILocation(line: 350, column: 17, scope: !878)
!985 = !DILocation(line: 350, column: 17, scope: !878, atomGroup: 36, atomRank: 2)
!986 = !DILocation(line: 350, column: 17, scope: !878, atomGroup: 36, atomRank: 1)
!987 = !DILocation(line: 351, column: 5, scope: !878)
!988 = !DILocation(line: 352, column: 22, scope: !989)
!989 = distinct !DILexicalBlock(scope: !990, file: !2, line: 352, column: 13)
!990 = distinct !DILexicalBlock(scope: !872, file: !2, line: 351, column: 12)
!991 = !DILocation(line: 352, column: 34, scope: !989)
!992 = !DILocation(line: 352, column: 34, scope: !989, atomGroup: 37, atomRank: 2)
!993 = !DILocation(line: 352, column: 43, scope: !989, atomGroup: 37, atomRank: 1)
!994 = !DILocation(line: 352, column: 46, scope: !989)
!995 = !DILocation(line: 352, column: 63, scope: !989, atomGroup: 38, atomRank: 2)
!996 = !DILocation(line: 352, column: 43, scope: !989, atomGroup: 38, atomRank: 1)
!997 = !DILocation(line: 353, column: 20, scope: !998)
!998 = distinct !DILexicalBlock(scope: !999, file: !2, line: 353, column: 17)
!999 = distinct !DILexicalBlock(scope: !989, file: !2, line: 352, column: 69)
!1000 = !DILocation(line: 353, column: 30, scope: !998, atomGroup: 39, atomRank: 2)
!1001 = !DILocation(line: 353, column: 30, scope: !998, atomGroup: 39, atomRank: 1)
!1002 = !DILocation(line: 354, column: 17, scope: !1003)
!1003 = distinct !DILexicalBlock(scope: !998, file: !2, line: 353, column: 36)
!1004 = !DILocation(line: 356, column: 20, scope: !1005)
!1005 = distinct !DILexicalBlock(scope: !999, file: !2, line: 356, column: 17)
!1006 = !DILocation(line: 355, column: 13, scope: !1003)
!1007 = !DILocation(line: 356, column: 30, scope: !1005, atomGroup: 40, atomRank: 2)
!1008 = !DILocation(line: 356, column: 30, scope: !1005, atomGroup: 40, atomRank: 1)
!1009 = !DILocation(line: 357, column: 26, scope: !1010)
!1010 = distinct !DILexicalBlock(scope: !1005, file: !2, line: 356, column: 39)
!1011 = !DILocation(line: 357, column: 26, scope: !1010, atomGroup: 41, atomRank: 2)
!1012 = !DILocation(line: 357, column: 26, scope: !1010, atomGroup: 41, atomRank: 1)
!1013 = !DILocation(line: 358, column: 17, scope: !1010)
!1014 = !DILocation(line: 0, scope: !141, inlinedAt: !1015)
!1015 = distinct !DILocation(line: 359, column: 17, scope: !1010)
!1016 = !DILocation(line: 360, column: 13, scope: !1010)
!1017 = !DILocation(line: 361, column: 29, scope: !1018, atomGroup: 42, atomRank: 2)
!1018 = distinct !DILexicalBlock(scope: !1005, file: !2, line: 360, column: 20)
!1019 = !DILocation(line: 361, column: 29, scope: !1018, atomGroup: 42, atomRank: 1)
!1020 = !DILocation(line: 0, scope: !141, inlinedAt: !1021)
!1021 = distinct !DILocation(line: 362, column: 17, scope: !1018)
!1022 = !DILocation(line: 31, column: 34, scope: !141, inlinedAt: !1023)
!1023 = !DILocation(line: 0, scope: !1005)
!1024 = !DILocation(line: 31, column: 28, scope: !141, inlinedAt: !1023)
!1025 = !DILocation(line: 31, column: 5, scope: !141, inlinedAt: !1023)
!1026 = !DILocation(line: 32, column: 21, scope: !141, inlinedAt: !1023, atomGroup: 76, atomRank: 1)
!1027 = !DILocation(line: 364, column: 25, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !999, file: !2, line: 364, column: 17)
!1029 = !DILocation(line: 364, column: 37, scope: !1028)
!1030 = !DILocation(line: 364, column: 37, scope: !1028, atomGroup: 43, atomRank: 2)
!1031 = !DILocation(line: 364, column: 37, scope: !1028, atomGroup: 43, atomRank: 1)
!1032 = !DILocation(line: 365, column: 17, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1028, file: !2, line: 364, column: 46)
!1034 = !DILocation(line: 366, column: 13, scope: !1033)
!1035 = !DILocation(line: 367, column: 28, scope: !1036)
!1036 = distinct !DILexicalBlock(scope: !989, file: !2, line: 367, column: 20)
!1037 = !DILocation(line: 367, column: 40, scope: !1036)
!1038 = !DILocation(line: 367, column: 40, scope: !1036, atomGroup: 44, atomRank: 2)
!1039 = !DILocation(line: 367, column: 40, scope: !1036, atomGroup: 44, atomRank: 1)
!1040 = !DILocation(line: 368, column: 22, scope: !1041)
!1041 = distinct !DILexicalBlock(scope: !1036, file: !2, line: 367, column: 49)
!1042 = !DILocation(line: 368, column: 22, scope: !1041, atomGroup: 45, atomRank: 2)
!1043 = !DILocation(line: 368, column: 22, scope: !1041, atomGroup: 45, atomRank: 1)
!1044 = !DILocation(line: 0, scope: !141, inlinedAt: !1045)
!1045 = distinct !DILocation(line: 369, column: 13, scope: !1041)
!1046 = !DILocation(line: 31, column: 34, scope: !141, inlinedAt: !1045)
!1047 = !DILocation(line: 31, column: 28, scope: !141, inlinedAt: !1045)
!1048 = !DILocation(line: 31, column: 5, scope: !141, inlinedAt: !1045)
!1049 = !DILocation(line: 32, column: 11, scope: !141, inlinedAt: !1045)
!1050 = !DILocation(line: 32, column: 21, scope: !141, inlinedAt: !1045, atomGroup: 1, atomRank: 1)
!1051 = !DILocation(line: 370, column: 13, scope: !1041)
!1052 = !DILocation(line: 371, column: 13, scope: !1041)
!1053 = !DILocation(line: 372, column: 9, scope: !1041)
!1054 = !DILocation(line: 374, column: 12, scope: !1055)
!1055 = distinct !DILexicalBlock(scope: !818, file: !2, line: 374, column: 9)
!1056 = !DILocation(line: 374, column: 18, scope: !1055, atomGroup: 46, atomRank: 2)
!1057 = !DILocation(line: 374, column: 18, scope: !1055, atomGroup: 46, atomRank: 1)
!1058 = !DILocation(line: 375, column: 16, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !1060, file: !2, line: 375, column: 13)
!1060 = distinct !DILexicalBlock(scope: !1055, file: !2, line: 374, column: 28)
!1061 = !DILocation(line: 375, column: 22, scope: !1059)
!1062 = !DILocation(line: 375, column: 22, scope: !1059, atomGroup: 47, atomRank: 2)
!1063 = !DILocation(line: 375, column: 22, scope: !1059, atomGroup: 47, atomRank: 1)
!1064 = !DILocation(line: 376, column: 22, scope: !1065, atomGroup: 48, atomRank: 1)
!1065 = distinct !DILexicalBlock(scope: !1059, file: !2, line: 375, column: 30)
!1066 = !DILocation(line: 377, column: 9, scope: !1065)
!1067 = !DILocation(line: 0, scope: !141, inlinedAt: !1068)
!1068 = distinct !DILocation(line: 378, column: 13, scope: !1069)
!1069 = distinct !DILexicalBlock(scope: !1059, file: !2, line: 377, column: 16)
!1070 = !DILocation(line: 31, column: 34, scope: !141, inlinedAt: !1068)
!1071 = !DILocation(line: 31, column: 28, scope: !141, inlinedAt: !1068)
!1072 = !DILocation(line: 31, column: 5, scope: !141, inlinedAt: !1068)
!1073 = !DILocation(line: 32, column: 11, scope: !141, inlinedAt: !1068)
!1074 = !DILocation(line: 32, column: 21, scope: !141, inlinedAt: !1068, atomGroup: 1, atomRank: 1)
!1075 = !DILocation(line: 381, column: 9, scope: !1076)
!1076 = distinct !DILexicalBlock(scope: !818, file: !2, line: 381, column: 9)
!1077 = !DILocation(line: 381, column: 26, scope: !1076, atomGroup: 49, atomRank: 2)
!1078 = !DILocation(line: 381, column: 26, scope: !1076, atomGroup: 49, atomRank: 1)
!1079 = !DILocation(line: 382, column: 16, scope: !1080)
!1080 = distinct !DILexicalBlock(scope: !1081, file: !2, line: 382, column: 13)
!1081 = distinct !DILexicalBlock(scope: !1076, file: !2, line: 381, column: 32)
!1082 = !DILocation(line: 382, column: 26, scope: !1080, atomGroup: 50, atomRank: 2)
!1083 = !DILocation(line: 382, column: 26, scope: !1080, atomGroup: 50, atomRank: 1)
!1084 = !DILocation(line: 383, column: 22, scope: !1085, atomGroup: 51, atomRank: 1)
!1085 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 382, column: 35)
!1086 = !DILocation(line: 384, column: 9, scope: !1085)
!1087 = !DILocation(line: 386, column: 1, scope: !818, atomGroup: 52, atomRank: 1)
!1088 = !DISubprogram(name: "DcSave_GetState", scope: !146, file: !146, line: 51, type: !677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1089 = !DISubprogram(name: "Snd_PlaySe", scope: !146, file: !146, line: 8, type: !1090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1090 = !DISubroutineType(types: !1091)
!1091 = !{!74, !61, !74}
!1092 = distinct !DISubprogram(name: "EvoTop_PlateOk", scope: !2, file: !2, line: 94, type: !261, scopeLine: 94, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !1093, keyInstructions: true)
!1093 = !{!1094, !1095, !1096}
!1094 = !DILocalVariable(name: "m", arg: 1, scope: !1092, file: !2, line: 94, type: !144)
!1095 = !DILocalVariable(name: "ref", scope: !1092, file: !2, line: 95, type: !240)
!1096 = !DILocalVariable(name: "name", scope: !1092, file: !2, line: 96, type: !217)
!1097 = distinct !DIAssignID()
!1098 = !DILocation(line: 0, scope: !1092)
!1099 = distinct !DIAssignID()
!1100 = !DILocation(line: 95, column: 5, scope: !1092)
!1101 = !DILocation(line: 96, column: 5, scope: !1092)
!1102 = !DILocation(line: 98, column: 42, scope: !1092)
!1103 = !DILocation(line: 98, column: 49, scope: !1092)
!1104 = !DILocation(line: 98, column: 5, scope: !1092)
!1105 = !DILocation(line: 99, column: 25, scope: !1092)
!1106 = !DILocation(line: 99, column: 5, scope: !1092)
!1107 = !DILocation(line: 100, column: 5, scope: !1092)
!1108 = !DILocation(line: 101, column: 1, scope: !1092)
!1109 = !DILocation(line: 101, column: 1, scope: !1092, atomGroup: 1, atomRank: 1)
!1110 = !DISubprogram(name: "DcSave_Start", scope: !146, file: !146, line: 49, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1111 = distinct !DISubprogram(name: "EvoTop_Leave", scope: !2, file: !2, line: 393, type: !1112, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !1114, keyInstructions: true)
!1112 = !DISubroutineType(types: !1113)
!1113 = !{!74, !144}
!1114 = !{!1115}
!1115 = !DILocalVariable(name: "m", arg: 1, scope: !1111, file: !2, line: 393, type: !144)
!1116 = !DILocation(line: 0, scope: !1111)
!1117 = !DILocation(line: 394, column: 12, scope: !1118)
!1118 = distinct !DILexicalBlock(scope: !1111, file: !2, line: 394, column: 9)
!1119 = !DILocation(line: 394, column: 18, scope: !1118)
!1120 = !DILocation(line: 394, column: 18, scope: !1118, atomGroup: 1, atomRank: 2)
!1121 = !DILocation(line: 394, column: 18, scope: !1118, atomGroup: 1, atomRank: 1)
!1122 = !DILocation(line: 395, column: 24, scope: !1123)
!1123 = distinct !DILexicalBlock(scope: !1124, file: !2, line: 395, column: 13)
!1124 = distinct !DILexicalBlock(scope: !1118, file: !2, line: 394, column: 23)
!1125 = !DILocation(line: 395, column: 24, scope: !1123, atomGroup: 2, atomRank: 2)
!1126 = !DILocation(line: 395, column: 29, scope: !1123, atomGroup: 2, atomRank: 1)
!1127 = !DILocation(line: 395, column: 32, scope: !1123)
!1128 = !DILocation(line: 395, column: 32, scope: !1123, atomGroup: 3, atomRank: 2)
!1129 = !DILocation(line: 395, column: 29, scope: !1123, atomGroup: 3, atomRank: 1)
!1130 = !DILocation(line: 396, column: 20, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1132, file: !2, line: 396, column: 17)
!1132 = distinct !DILexicalBlock(scope: !1123, file: !2, line: 395, column: 49)
!1133 = !DILocation(line: 396, column: 27, scope: !1131, atomGroup: 4, atomRank: 2)
!1134 = !DILocation(line: 0, scope: !1131)
!1135 = !DILocation(line: 401, column: 13, scope: !1132)
!1136 = !DILocation(line: 402, column: 13, scope: !1132)
!1137 = !DILocation(line: 403, column: 13, scope: !1132)
!1138 = !DILocation(line: 404, column: 16, scope: !1132)
!1139 = !DILocation(line: 404, column: 22, scope: !1132, atomGroup: 5, atomRank: 1)
!1140 = !DILocation(line: 405, column: 22, scope: !1132)
!1141 = !DILocation(line: 405, column: 22, scope: !1132, atomGroup: 6, atomRank: 2)
!1142 = !DILocation(line: 405, column: 22, scope: !1132, atomGroup: 6, atomRank: 1)
!1143 = !DILocation(line: 406, column: 9, scope: !1132)
!1144 = !DILocation(line: 407, column: 13, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1124, file: !2, line: 407, column: 13)
!1146 = !DILocation(line: 407, column: 13, scope: !1145, atomGroup: 7, atomRank: 2)
!1147 = !DILocation(line: 407, column: 13, scope: !1145, atomGroup: 7, atomRank: 1)
!1148 = !DILocation(line: 408, column: 13, scope: !1149)
!1149 = distinct !DILexicalBlock(scope: !1145, file: !2, line: 407, column: 33)
!1150 = !DILocation(line: 409, column: 9, scope: !1149)
!1151 = !DILocation(line: 410, column: 16, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !1124, file: !2, line: 410, column: 13)
!1153 = !DILocation(line: 410, column: 22, scope: !1152)
!1154 = !DILocation(line: 410, column: 22, scope: !1152, atomGroup: 8, atomRank: 2)
!1155 = !DILocation(line: 410, column: 22, scope: !1152, atomGroup: 8, atomRank: 1)
!1156 = !DILocation(line: 411, column: 17, scope: !1157)
!1157 = distinct !DILexicalBlock(scope: !1158, file: !2, line: 411, column: 17)
!1158 = distinct !DILexicalBlock(scope: !1152, file: !2, line: 410, column: 27)
!1159 = !DILocation(line: 411, column: 17, scope: !1157, atomGroup: 9, atomRank: 2)
!1160 = !DILocation(line: 411, column: 17, scope: !1157, atomGroup: 9, atomRank: 1)
!1161 = !DILocation(line: 412, column: 17, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !1157, file: !2, line: 411, column: 42)
!1163 = !DILocation(line: 413, column: 17, scope: !1162)
!1164 = !DILocation(line: 414, column: 24, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !1162, file: !2, line: 414, column: 21)
!1166 = !DILocation(line: 414, column: 31, scope: !1165, atomGroup: 10, atomRank: 2)
!1167 = !DILocation(line: 414, column: 31, scope: !1165, atomGroup: 10, atomRank: 1)
!1168 = !DILocation(line: 415, column: 21, scope: !1169)
!1169 = distinct !DILexicalBlock(scope: !1165, file: !2, line: 414, column: 37)
!1170 = !DILocation(line: 416, column: 17, scope: !1169)
!1171 = !DILocation(line: 418, column: 22, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1158, file: !2, line: 418, column: 17)
!1173 = !DILocation(line: 418, column: 17, scope: !1172)
!1174 = !DILocation(line: 418, column: 17, scope: !1172, atomGroup: 11, atomRank: 2)
!1175 = !DILocation(line: 418, column: 17, scope: !1172, atomGroup: 11, atomRank: 1)
!1176 = !DILocation(line: 418, column: 28, scope: !1172, atomGroup: 12, atomRank: 2)
!1177 = !DILocation(line: 418, column: 28, scope: !1172, atomGroup: 12, atomRank: 1)
!1178 = !DILocation(line: 419, column: 90, scope: !1179)
!1179 = distinct !DILexicalBlock(scope: !1172, file: !2, line: 418, column: 34)
!1180 = !DILocation(line: 419, column: 90, scope: !1179, atomGroup: 13, atomRank: 2)
!1181 = !DILocation(line: 419, column: 65, scope: !1179)
!1182 = !DILocation(line: 419, column: 18, scope: !1179)
!1183 = !DILocation(line: 419, column: 85, scope: !1179, atomGroup: 13, atomRank: 1)
!1184 = !DILocation(line: 420, column: 17, scope: !1179, atomGroup: 14, atomRank: 1)
!1185 = !DILocation(line: 427, column: 1, scope: !1111, atomGroup: 17, atomRank: 1)
!1186 = !DISubprogram(name: "DcSave_IsDone", scope: !146, file: !146, line: 52, type: !677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1187 = !DISubprogram(name: "ColorFade_StartOut", scope: !69, file: !69, line: 140, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1188 = !DISubprogram(name: "MsgWin_Close", scope: !69, file: !69, line: 120, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1189 = !DISubprogram(name: "IconWin_Close", scope: !69, file: !69, line: 123, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1190 = !DISubprogram(name: "Voice_FadeOutStep", scope: !69, file: !69, line: 128, type: !1191, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1191 = !DISubroutineType(types: !1192)
!1192 = !{null, !74}
!1193 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !69, file: !69, line: 145, type: !677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1194 = !DISubprogram(name: "StreamSe_FadeOutStep", scope: !146, file: !146, line: 27, type: !1191, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1195 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !69, file: !69, line: 129, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1196 = distinct !DISubprogram(name: "EvoTop_Run", scope: !2, file: !2, line: 430, type: !674, scopeLine: 430, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !1197, keyInstructions: true)
!1197 = !{!1198, !1199}
!1198 = !DILocalVariable(name: "section", arg: 1, scope: !1196, file: !2, line: 430, type: !74)
!1199 = !DILocalVariable(name: "m", scope: !1196, file: !2, line: 431, type: !145)
!1200 = distinct !DIAssignID()
!1201 = !DILocation(line: 0, scope: !1196)
!1202 = !DILocation(line: 431, column: 5, scope: !1196)
!1203 = !DILocation(line: 433, column: 5, scope: !1196)
!1204 = !DILocation(line: 434, column: 5, scope: !1196)
!1205 = !DILocation(line: 435, column: 5, scope: !1196)
!1206 = !DILocation(line: 436, column: 5, scope: !1196)
!1207 = !DILocation(line: 437, column: 9, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1196, file: !2, line: 436, column: 15)
!1209 = !DILocation(line: 438, column: 9, scope: !1208)
!1210 = !DILocation(line: 439, column: 9, scope: !1208)
!1211 = !DILocation(line: 440, column: 9, scope: !1208)
!1212 = !DILocation(line: 0, scope: !328, inlinedAt: !1213)
!1213 = distinct !DILocation(line: 441, column: 9, scope: !1208)
!1214 = !DILocation(line: 108, column: 9, scope: !334, inlinedAt: !1213)
!1215 = !DILocation(line: 442, column: 9, scope: !1208)
!1216 = !DILocation(line: 443, column: 9, scope: !1208)
!1217 = !DILocation(line: 444, column: 9, scope: !1208)
!1218 = !DILocation(line: 445, column: 9, scope: !1208)
!1219 = !DILocation(line: 446, column: 9, scope: !1208)
!1220 = !DILocation(line: 447, column: 13, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1208, file: !2, line: 447, column: 13)
!1222 = !DILocation(line: 447, column: 13, scope: !1221, atomGroup: 1, atomRank: 2)
!1223 = !DILocation(line: 447, column: 13, scope: !1221, atomGroup: 1, atomRank: 1)
!1224 = !DILocation(line: 450, column: 9, scope: !1208)
!1225 = distinct !{!1225, !1206, !1226}
!1226 = !DILocation(line: 451, column: 5, scope: !1196)
!1227 = !DILocation(line: 0, scope: !583, inlinedAt: !1228)
!1228 = distinct !DILocation(line: 452, column: 5, scope: !1196)
!1229 = !DILocation(line: 176, column: 5, scope: !583, inlinedAt: !1228)
!1230 = !DILocation(line: 177, column: 5, scope: !583, inlinedAt: !1228)
!1231 = !DILocation(line: 178, column: 5, scope: !583, inlinedAt: !1228)
!1232 = !DILocation(line: 179, column: 12, scope: !592, inlinedAt: !1228)
!1233 = !DILocation(line: 179, column: 16, scope: !592, inlinedAt: !1228, atomGroup: 1, atomRank: 2)
!1234 = !DILocation(line: 179, column: 16, scope: !592, inlinedAt: !1228, atomGroup: 1, atomRank: 1)
!1235 = !DILocation(line: 180, column: 19, scope: !596, inlinedAt: !1228)
!1236 = !DILocation(line: 180, column: 9, scope: !596, inlinedAt: !1228)
!1237 = !DILocation(line: 181, column: 16, scope: !596, inlinedAt: !1228, atomGroup: 2, atomRank: 1)
!1238 = distinct !DIAssignID()
!1239 = !DILocation(line: 182, column: 5, scope: !596, inlinedAt: !1228)
!1240 = !DILocation(line: 183, column: 5, scope: !583, inlinedAt: !1228)
!1241 = !DILocation(line: 453, column: 5, scope: !1196)
!1242 = !DILocation(line: 454, column: 14, scope: !1196)
!1243 = !DILocation(line: 454, column: 14, scope: !1196, atomGroup: 4, atomRank: 2)
!1244 = !DILocation(line: 455, column: 1, scope: !1196)
!1245 = !DILocation(line: 454, column: 5, scope: !1196, atomGroup: 4, atomRank: 1)
!1246 = !DISubprogram(name: "memset", scope: !69, file: !69, line: 88, type: !1247, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1247 = !DISubroutineType(types: !1248)
!1248 = !{!199, !199, !74, !61}
!1249 = !DISubprogram(name: "ColorFade_StartIn", scope: !69, file: !69, line: 139, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1250 = !DISubprogram(name: "Gfx_BeginFrame", scope: !69, file: !69, line: 133, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1251 = !DISubprogram(name: "Pad_Update", scope: !1252, file: !1252, line: 145, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1252 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!1253 = !DISubprogram(name: "ColorFade_Update", scope: !69, file: !69, line: 141, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1254 = !DISubprogram(name: "Snd_Update", scope: !69, file: !69, line: 131, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1255 = !DISubprogram(name: "ColorFade_Draw", scope: !69, file: !69, line: 142, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1256 = !DISubprogram(name: "Gfx_EndFrame", scope: !69, file: !69, line: 134, type: !1191, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1257 = !DISubprogram(name: "Dma_Flush", scope: !69, file: !69, line: 135, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1258 = !DISubprogram(name: "File_Stub264D90", scope: !69, file: !69, line: 137, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1259 = !DISubprogram(name: "Dma_ResetBuffers", scope: !69, file: !69, line: 136, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1260 = distinct !DISubprogram(name: "Port_EvoSaveRun", scope: !2, file: !2, line: 462, type: !677, scopeLine: 462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !57, retainedNodes: !1261, keyInstructions: true)
!1261 = !{!1262}
!1262 = !DILocalVariable(name: "m", scope: !1260, file: !2, line: 462, type: !145)
!1263 = distinct !DIAssignID()
!1264 = !DILocation(line: 0, scope: !1260)
!1265 = !DILocation(line: 462, column: 27, scope: !1260)
!1266 = !DILocation(line: 462, column: 36, scope: !1260)
!1267 = !DILocation(line: 462, column: 59, scope: !1260)
!1268 = !DILocation(line: 462, column: 95, scope: !1260, atomGroup: 1, atomRank: 1)
!1269 = !DILocation(line: 462, column: 99, scope: !1260)
!1270 = !DILocation(line: 462, column: 139, scope: !1260)
!1271 = !DILocation(line: 462, column: 183, scope: !1260)
!1272 = !DILocation(line: 462, column: 194, scope: !1260)
!1273 = !DILocation(line: 462, column: 199, scope: !1260)
!1274 = !DILocation(line: 462, column: 199, scope: !1260, atomGroup: 2, atomRank: 2)
!1275 = !DILocation(line: 462, column: 199, scope: !1260, atomGroup: 2, atomRank: 1)
!1276 = !DILocation(line: 462, column: 203, scope: !1260)
!1277 = !DILocation(line: 462, column: 224, scope: !1260)
!1278 = !DILocation(line: 462, column: 242, scope: !1260, atomGroup: 77, atomRank: 1)
!1279 = !DILocation(line: 462, column: 218, scope: !1260, atomGroup: 78, atomRank: 1)
!1280 = !DILocation(line: 462, column: 246, scope: !1281)
!1281 = distinct !DILexicalBlock(scope: !1260, file: !2, line: 462, column: 245)
!1282 = !DILocation(line: 462, column: 263, scope: !1281)
!1283 = !DILocation(line: 462, column: 276, scope: !1281)
!1284 = !DILocation(line: 462, column: 289, scope: !1281)
!1285 = !DILocation(line: 462, column: 308, scope: !1281)
!1286 = !DILocation(line: 462, column: 324, scope: !1281)
!1287 = !DILocation(line: 462, column: 341, scope: !1281)
!1288 = !DILocation(line: 462, column: 357, scope: !1281)
!1289 = !DILocation(line: 462, column: 369, scope: !1281)
!1290 = !DILocation(line: 462, column: 242, scope: !1260, atomGroup: 3, atomRank: 1)
!1291 = !DILocation(line: 462, column: 218, scope: !1260, atomGroup: 4, atomRank: 1)
!1292 = distinct !{!1292, !1293, !1294}
!1293 = !DILocation(line: 462, column: 218, scope: !1260)
!1294 = !DILocation(line: 462, column: 387, scope: !1260)
!1295 = !DILocation(line: 0, scope: !583, inlinedAt: !1296)
!1296 = distinct !DILocation(line: 462, column: 388, scope: !1260)
!1297 = !DILocation(line: 176, column: 5, scope: !583, inlinedAt: !1296)
!1298 = !DILocation(line: 177, column: 5, scope: !583, inlinedAt: !1296)
!1299 = !DILocation(line: 178, column: 23, scope: !583, inlinedAt: !1296)
!1300 = !DILocation(line: 178, column: 5, scope: !583, inlinedAt: !1296)
!1301 = !DILocation(line: 179, column: 12, scope: !592, inlinedAt: !1296)
!1302 = !DILocation(line: 179, column: 16, scope: !592, inlinedAt: !1296, atomGroup: 1, atomRank: 2)
!1303 = !DILocation(line: 179, column: 16, scope: !592, inlinedAt: !1296, atomGroup: 1, atomRank: 1)
!1304 = !DILocation(line: 180, column: 19, scope: !596, inlinedAt: !1296)
!1305 = !DILocation(line: 180, column: 9, scope: !596, inlinedAt: !1296)
!1306 = !DILocation(line: 181, column: 16, scope: !596, inlinedAt: !1296, atomGroup: 2, atomRank: 1)
!1307 = distinct !DIAssignID()
!1308 = !DILocation(line: 182, column: 5, scope: !596, inlinedAt: !1296)
!1309 = !DILocation(line: 183, column: 5, scope: !583, inlinedAt: !1296)
!1310 = !DILocation(line: 462, column: 404, scope: !1260)
!1311 = !DILocation(line: 462, column: 430, scope: !1260, atomGroup: 6, atomRank: 2)
!1312 = !DILocation(line: 462, column: 449, scope: !1260)
!1313 = !DILocation(line: 462, column: 423, scope: !1260, atomGroup: 6, atomRank: 1)
!1314 = !DISubprogram(name: "McFlow_SetDoneCb", scope: !69, file: !69, line: 154, type: !1315, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1315 = !DISubroutineType(types: !1316)
!1316 = !{null, !74, !199, !199}
!1317 = distinct !DISubprogram(name: "Port_EvoCardSaved", scope: !2, file: !2, line: 460, type: !562, scopeLine: 460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !57, keyInstructions: true)
!1318 = !DILocation(line: 460, column: 55, scope: !1317, atomGroup: 1, atomRank: 1)
!1319 = !DILocation(line: 460, column: 58, scope: !1317, atomGroup: 2, atomRank: 1)
!1320 = distinct !DISubprogram(name: "Port_EvoCardCancelled", scope: !2, file: !2, line: 461, type: !562, scopeLine: 461, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !57, keyInstructions: true)
!1321 = !DILocation(line: 461, column: 59, scope: !1320, atomGroup: 1, atomRank: 1)
!1322 = !DILocation(line: 461, column: 62, scope: !1320, atomGroup: 2, atomRank: 1)
!1323 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !69, file: !69, line: 106, type: !1324, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1324 = !DISubroutineType(types: !1325)
!1325 = !{null, !234, !638, !235}
!1326 = !DISubprogram(name: "Flash_ClipSetUv", scope: !69, file: !69, line: 108, type: !1327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1327 = !DISubroutineType(types: !1328)
!1328 = !{null, !234, !638, !300}

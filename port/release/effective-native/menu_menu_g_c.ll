; ModuleID = '/src/src/menu/menu_g_c.c'
source_filename = "/src/src/menu/menu_g_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }

@gDuelMenu = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [13 x i8] c"mc_set_%d_%d\00", align 1, !dbg !61
@.str.1 = private unnamed_addr constant [14 x i8] c"mc_set_%d_off\00", align 1, !dbg !67
@.str.2 = private unnamed_addr constant [13 x i8] c"mc_set_%d_on\00", align 1, !dbg !72
@.str.3 = private unnamed_addr constant [11 x i8] c"set_4_1p2p\00", align 1, !dbg !74
@.str.4 = private unnamed_addr constant [14 x i8] c"mc_set_%db_%d\00", align 1, !dbg !79
@.str.5 = private unnamed_addr constant [14 x i8] c"mc_set_%da_%d\00", align 1, !dbg !81
@.str.6 = private unnamed_addr constant [17 x i8] c"mc_set_onoff_off\00", align 1, !dbg !83
@.str.7 = private unnamed_addr constant [16 x i8] c"mc_set_onoff_on\00", align 1, !dbg !88
@gSaveData = external local_unnamed_addr global i32, align 4
@gMenuArc5 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@.str.8 = private unnamed_addr constant [15 x i8] c"mc_guide_nappa\00", align 1, !dbg !93
@.str.9 = private unnamed_addr constant [16 x i8] c"mc_guide_bejita\00", align 1, !dbg !98
@.str.10 = private unnamed_addr constant [19 x i8] c"mc_guide_nappa_eye\00", align 1, !dbg !100
@.str.11 = private unnamed_addr constant [20 x i8] c"mc_guide_bejita_eye\00", align 1, !dbg !105
@.str.12 = private unnamed_addr constant [21 x i8] c"mc_guide_nappa_mouth\00", align 1, !dbg !110
@.str.13 = private unnamed_addr constant [22 x i8] c"mc_guide_bejita_mouth\00", align 1, !dbg !115
@.str.14 = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !120
@.str.15 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !122
@.str.16 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !124
@.str.17 = private unnamed_addr constant [11 x i8] c"mc_mode_%d\00", align 1, !dbg !126
@.str.18 = private unnamed_addr constant [17 x i8] c"mc_mode_text_off\00", align 1, !dbg !128
@.str.19 = private unnamed_addr constant [16 x i8] c"mc_mode_text_on\00", align 1, !dbg !130
@.str.20 = private unnamed_addr constant [20 x i8] c"mc_menu_plate_anime\00", align 1, !dbg !132
@.str.21 = private unnamed_addr constant [9 x i8] c"mc_dp_%d\00", align 1, !dbg !134
@.str.22 = private unnamed_addr constant [16 x i8] c"mc_dp_value_off\00", align 1, !dbg !139
@.str.23 = private unnamed_addr constant [15 x i8] c"mc_dp_value_on\00", align 1, !dbg !141
@.str.24 = private unnamed_addr constant [22 x i8] c"mc_battle_set_text_%d\00", align 1, !dbg !143
@.str.25 = private unnamed_addr constant [23 x i8] c"mc_battle_set_text_off\00", align 1, !dbg !145
@.str.26 = private unnamed_addr constant [22 x i8] c"mc_battle_set_text_on\00", align 1, !dbg !150
@.str.27 = private unnamed_addr constant [10 x i8] c"mc_set_%d\00", align 1, !dbg !152
@.str.28 = private unnamed_addr constant [12 x i8] c"mc_set_%dbs\00", align 1, !dbg !157
@.str.29 = private unnamed_addr constant [12 x i8] c"mc_set_%das\00", align 1, !dbg !162
@.str.30 = private unnamed_addr constant [16 x i8] c"mc_set_%dbs_off\00", align 1, !dbg !164
@.str.31 = private unnamed_addr constant [16 x i8] c"mc_set_%das_off\00", align 1, !dbg !166
@.str.32 = private unnamed_addr constant [15 x i8] c"mc_set_%dbs_on\00", align 1, !dbg !168
@.str.33 = private unnamed_addr constant [15 x i8] c"mc_set_%das_on\00", align 1, !dbg !170
@.str.34 = private unnamed_addr constant [8 x i8] c"mc_kumo\00", align 1, !dbg !172
@.str.35 = private unnamed_addr constant [13 x i8] c"mc_kemuri_%d\00", align 1, !dbg !177
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.36 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !179
@.str.37 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !181
@.str.38 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !183
@.str.39 = private unnamed_addr constant [11 x i8] c"fl_mode_%d\00", align 1, !dbg !186
@.str.40 = private unnamed_addr constant [8 x i8] c"fl_exit\00", align 1, !dbg !188
@.str.41 = private unnamed_addr constant [9 x i8] c"fl_dp_%d\00", align 1, !dbg !190
@.str.42 = private unnamed_addr constant [18 x i8] c"fl_mode_%d_cansel\00", align 1, !dbg !192
@.str.43 = private unnamed_addr constant [16 x i8] c"fl_dp_%d_cansel\00", align 1, !dbg !197
@.str.44 = private unnamed_addr constant [9 x i8] c"fl_value\00", align 1, !dbg !199
@.str.45 = private unnamed_addr constant [16 x i8] c"fl_value_cansel\00", align 1, !dbg !201

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_Idle() local_unnamed_addr #0 !dbg !273 {
  %1 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !276
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 304, !dbg !277
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !278
  %4 = add nsw i32 %3, 1, !dbg !279
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !280
  %5 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !281
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 304, !dbg !283
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !283
  %8 = icmp eq i32 %7, 3600, !dbg !284
  br i1 %8, label %9, label %21, !dbg !285

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 332, !dbg !286
  store i32 1, ptr addrspace(271) %10, align 4, !dbg !288
  %11 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !289
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 300, !dbg !290
  store i32 8, ptr addrspace(271) %12, align 4, !dbg !291
  %13 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !292
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !293
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !293
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !292
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 300, !dbg !294
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !294
  tail call void @Voice_PlayWithSubtitle(ptr noundef %16, i32 noundef 34247, i32 noundef %18) #4, !dbg !295
  %19 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !296
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 304, !dbg !297
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !298
  br label %21, !dbg !299

21:                                               ; preds = %9, %0
  ret void, !dbg !300
}

; Function Attrs: noimplicitfloat
declare !dbg !301 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_ShowValues(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !305 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !335
    #dbg_assign(i1 poison, !311, !DIExpression(), !335, ptr %3, !DIExpression(), !336)
  %4 = alloca %struct.MFlashUv, align 4, !DIAssignID !337
    #dbg_assign(i1 poison, !317, !DIExpression(), !337, ptr %4, !DIExpression(), !336)
  %5 = alloca [64 x i8], align 16, !DIAssignID !338
    #dbg_assign(i1 poison, !326, !DIExpression(), !338, ptr %5, !DIExpression(), !336)
  %6 = alloca [64 x i8], align 16, !DIAssignID !339
    #dbg_assign(i1 poison, !330, !DIExpression(), !339, ptr %6, !DIExpression(), !336)
    #dbg_value(i32 %0, !309, !DIExpression(), !336)
    #dbg_value(i32 %1, !310, !DIExpression(), !336)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !340
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !341
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !342
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !343
  %7 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !344
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !345
    #dbg_value(ptr addrspace(271) %8, !331, !DIExpression(), !336)
  switch i32 %0, label %91 [
    i32 0, label %28
    i32 1, label %21
    i32 2, label %14
    i32 3, label %68
    i32 4, label %9
  ], !dbg !346

9:                                                ; preds = %2
    #dbg_value(i32 0, !333, !DIExpression(), !336)
  %10 = addrspacecast ptr addrspace(271) %8 to ptr
  %11 = and i32 %1, 255
  %12 = icmp eq i32 %1, 0
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 5, i32 noundef 1) #4, !dbg !347
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !351
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %11) #4, !dbg !352
  br i1 %12, label %89, label %84, !dbg !353

14:                                               ; preds = %2
    #dbg_value(i32 0, !333, !DIExpression(), !336)
  %15 = addrspacecast ptr addrspace(271) %8 to ptr
  %16 = and i32 %1, 255
  %17 = icmp eq i32 %1, 0
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %57, !dbg !355

21:                                               ; preds = %2
    #dbg_value(i32 0, !333, !DIExpression(), !336)
  %22 = addrspacecast ptr addrspace(271) %8 to ptr
  %23 = and i32 %1, 255
  %24 = icmp eq i32 %1, 0
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %46, !dbg !356

28:                                               ; preds = %2
    #dbg_value(i32 0, !333, !DIExpression(), !336)
  %29 = addrspacecast ptr addrspace(271) %8 to ptr
  %30 = and i32 %1, 255
  %31 = icmp eq i32 %1, 0
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %33 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %35, !dbg !357

35:                                               ; preds = %28, %44
  %36 = phi i32 [ 0, %28 ], [ %37, %44 ]
    #dbg_value(i32 %36, !333, !DIExpression(), !336)
  %37 = add nuw nsw i32 %36, 1, !dbg !358
  %38 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 1, i32 noundef %37) #4, !dbg !361
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !362
  call void @Flash_ClipSetFlags(ptr noundef %29, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %30) #4, !dbg !363
  br i1 %31, label %44, label %39, !dbg !364

39:                                               ; preds = %35
  %40 = shl nuw nsw i32 %36, 5, !dbg !366
  store i32 %40, ptr %32, align 4, !dbg !368, !DIAssignID !369
    #dbg_assign(i32 %40, !317, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !369, ptr %32, !DIExpression(), !336)
  %41 = add nuw nsw i32 %40, 32, !dbg !370
  store i32 %41, ptr %33, align 4, !dbg !371, !DIAssignID !372
    #dbg_assign(i32 %41, !317, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !372, ptr %33, !DIExpression(), !336)
  store i32 0, ptr %4, align 4, !dbg !373, !DIAssignID !374
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !374, ptr %4, !DIExpression(), !336)
  store i32 256, ptr %34, align 4, !dbg !375, !DIAssignID !376
    #dbg_assign(i32 256, !317, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !376, ptr %34, !DIExpression(), !336)
  %42 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.1, i32 noundef 1) #4, !dbg !377
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %3) #4, !dbg !378
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !379
  %43 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.2, i32 noundef 1) #4, !dbg !380
  call void @Flash_FindLabel(ptr noundef %29, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %3) #4, !dbg !381
  call void @Flash_ClipSetUv(ptr noundef %29, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !382
  br label %44, !dbg !383

44:                                               ; preds = %35, %39
    #dbg_value(i32 %37, !333, !DIExpression(), !336)
  %45 = icmp eq i32 %37, 5, !dbg !384
  br i1 %45, label %91, label %35, !dbg !385, !llvm.loop !386

46:                                               ; preds = %21, %55
  %47 = phi i32 [ 0, %21 ], [ %48, %55 ]
    #dbg_value(i32 %47, !333, !DIExpression(), !336)
  %48 = add nuw nsw i32 %47, 1, !dbg !389
  %49 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 2, i32 noundef %48) #4, !dbg !392
  call void @Flash_FindLabel(ptr noundef %22, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !393
  call void @Flash_ClipSetFlags(ptr noundef %22, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %23) #4, !dbg !394
  br i1 %24, label %55, label %50, !dbg !395

50:                                               ; preds = %46
  %51 = shl nuw nsw i32 %47, 5, !dbg !397
  store i32 %51, ptr %25, align 4, !dbg !399, !DIAssignID !400
    #dbg_assign(i32 %51, !317, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !400, ptr %25, !DIExpression(), !336)
  %52 = add nuw nsw i32 %51, 32, !dbg !401
  store i32 %52, ptr %26, align 4, !dbg !402, !DIAssignID !403
    #dbg_assign(i32 %52, !317, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !403, ptr %26, !DIExpression(), !336)
  store i32 0, ptr %4, align 4, !dbg !404, !DIAssignID !405
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !405, ptr %4, !DIExpression(), !336)
  store i32 256, ptr %27, align 4, !dbg !406, !DIAssignID !407
    #dbg_assign(i32 256, !317, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !407, ptr %27, !DIExpression(), !336)
  %53 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.1, i32 noundef 2) #4, !dbg !408
  call void @Flash_FindLabel(ptr noundef %22, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %3) #4, !dbg !409
  call void @Flash_ClipSetUv(ptr noundef %22, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !410
  %54 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.2, i32 noundef 2) #4, !dbg !411
  call void @Flash_FindLabel(ptr noundef %22, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %3) #4, !dbg !412
  call void @Flash_ClipSetUv(ptr noundef %22, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !413
  br label %55, !dbg !414

55:                                               ; preds = %46, %50
    #dbg_value(i32 %48, !333, !DIExpression(), !336)
  %56 = icmp eq i32 %48, 5, !dbg !415
  br i1 %56, label %91, label %46, !dbg !416, !llvm.loop !417

57:                                               ; preds = %14, %66
  %58 = phi i32 [ 0, %14 ], [ %59, %66 ]
    #dbg_value(i32 %58, !333, !DIExpression(), !336)
  %59 = add nuw nsw i32 %58, 1, !dbg !420
  %60 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 3, i32 noundef %59) #4, !dbg !423
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !424
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %16) #4, !dbg !425
  br i1 %17, label %66, label %61, !dbg !426

61:                                               ; preds = %57
  %62 = shl nuw nsw i32 %58, 5, !dbg !428
  store i32 %62, ptr %18, align 4, !dbg !430, !DIAssignID !431
    #dbg_assign(i32 %62, !317, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !431, ptr %18, !DIExpression(), !336)
  %63 = add nuw nsw i32 %62, 32, !dbg !432
  store i32 %63, ptr %19, align 4, !dbg !433, !DIAssignID !434
    #dbg_assign(i32 %63, !317, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !434, ptr %19, !DIExpression(), !336)
  store i32 0, ptr %4, align 4, !dbg !435, !DIAssignID !436
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !436, ptr %4, !DIExpression(), !336)
  store i32 256, ptr %20, align 4, !dbg !437, !DIAssignID !438
    #dbg_assign(i32 256, !317, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !438, ptr %20, !DIExpression(), !336)
  %64 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.1, i32 noundef 3) #4, !dbg !439
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %3) #4, !dbg !440
  call void @Flash_ClipSetUv(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !441
  %65 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.2, i32 noundef 3) #4, !dbg !442
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %3) #4, !dbg !443
  call void @Flash_ClipSetUv(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !444
  br label %66, !dbg !445

66:                                               ; preds = %57, %61
    #dbg_value(i32 %59, !333, !DIExpression(), !336)
  %67 = icmp eq i32 %59, 7, !dbg !446
  br i1 %67, label %91, label %57, !dbg !447, !llvm.loop !448

68:                                               ; preds = %2
  %69 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !451
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef null, ptr noundef nonnull @.str.3, ptr noundef nonnull %3) #4, !dbg !452
  %70 = and i32 %1, 255, !dbg !453
  call void @Flash_ClipSetFlags(ptr noundef %69, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %70) #4, !dbg !454
    #dbg_value(i32 0, !333, !DIExpression(), !336)
  %71 = icmp eq i32 %1, 0
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %75, !dbg !455

75:                                               ; preds = %68, %83
  %76 = phi i1 [ true, %68 ], [ false, %83 ]
    #dbg_value(i32 poison, !333, !DIExpression(), !336)
  %77 = select i1 %76, ptr @.str.5, ptr @.str.4
    #dbg_value(i32 0, !334, !DIExpression(), !336)
  %78 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull %77, i32 noundef 4, i32 noundef 1) #4, !dbg !456
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !461
  call void @Flash_ClipSetFlags(ptr noundef %69, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %70) #4, !dbg !462
  br i1 %71, label %81, label %79, !dbg !463

79:                                               ; preds = %75
  store i32 0, ptr %72, align 4, !dbg !465, !DIAssignID !467
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !467, ptr %72, !DIExpression(), !336)
  store i32 32, ptr %73, align 4, !dbg !468, !DIAssignID !469
    #dbg_assign(i32 32, !317, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !469, ptr %73, !DIExpression(), !336)
  store i32 0, ptr %4, align 4, !dbg !470, !DIAssignID !471
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !471, ptr %4, !DIExpression(), !336)
  store i32 256, ptr %74, align 4, !dbg !472, !DIAssignID !473
    #dbg_assign(i32 256, !317, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !473, ptr %74, !DIExpression(), !336)
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef nonnull %5, ptr noundef nonnull @.str.6, ptr noundef nonnull %3) #4, !dbg !474
  call void @Flash_ClipSetUv(ptr noundef %69, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !475
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef nonnull %5, ptr noundef nonnull @.str.7, ptr noundef nonnull %3) #4, !dbg !476
  call void @Flash_ClipSetUv(ptr noundef %69, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !477
    #dbg_value(i32 1, !334, !DIExpression(), !336)
  %80 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull %77, i32 noundef 4, i32 noundef 2) #4, !dbg !456
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !461
  call void @Flash_ClipSetFlags(ptr noundef %69, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %70) #4, !dbg !462
  store i32 32, ptr %72, align 4, !dbg !478, !DIAssignID !467
    #dbg_assign(i32 32, !317, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !467, ptr %72, !DIExpression(), !336)
  store i32 64, ptr %73, align 4, !dbg !479, !DIAssignID !469
    #dbg_assign(i32 64, !317, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !469, ptr %73, !DIExpression(), !336)
  store i32 0, ptr %4, align 4, !dbg !480, !DIAssignID !471
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !471, ptr %4, !DIExpression(), !336)
  store i32 256, ptr %74, align 4, !dbg !481, !DIAssignID !473
    #dbg_assign(i32 256, !317, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !473, ptr %74, !DIExpression(), !336)
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef nonnull %5, ptr noundef nonnull @.str.6, ptr noundef nonnull %3) #4, !dbg !474
  call void @Flash_ClipSetUv(ptr noundef %69, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !475
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef nonnull %5, ptr noundef nonnull @.str.7, ptr noundef nonnull %3) #4, !dbg !476
  call void @Flash_ClipSetUv(ptr noundef %69, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !477
  br label %83, !dbg !482

81:                                               ; preds = %75
    #dbg_value(i32 1, !334, !DIExpression(), !336)
  %82 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull %77, i32 noundef 4, i32 noundef 2) #4, !dbg !456
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !461
  call void @Flash_ClipSetFlags(ptr noundef %69, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %70) #4, !dbg !462
  br label %83, !dbg !483

83:                                               ; preds = %81, %79
    #dbg_value(i32 2, !334, !DIExpression(), !336)
    #dbg_value(i32 poison, !333, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !336)
  br i1 %76, label %75, label %91, !dbg !484, !llvm.loop !485

84:                                               ; preds = %9
  %85 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %86 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %87 = getelementptr inbounds nuw i8, ptr %4, i64 4
  store i32 0, ptr %87, align 4, !dbg !488, !DIAssignID !490
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !490, ptr %87, !DIExpression(), !336)
  store i32 32, ptr %86, align 4, !dbg !491, !DIAssignID !492
    #dbg_assign(i32 32, !317, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !492, ptr %86, !DIExpression(), !336)
  store i32 0, ptr %4, align 4, !dbg !493, !DIAssignID !494
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !494, ptr %4, !DIExpression(), !336)
  store i32 256, ptr %85, align 4, !dbg !495, !DIAssignID !496
    #dbg_assign(i32 256, !317, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !496, ptr %85, !DIExpression(), !336)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %5, ptr noundef nonnull @.str.6, ptr noundef nonnull %3) #4, !dbg !497
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !498
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %5, ptr noundef nonnull @.str.7, ptr noundef nonnull %3) #4, !dbg !499
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !500
    #dbg_value(i32 1, !333, !DIExpression(), !336)
  %88 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 5, i32 noundef 2) #4, !dbg !347
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !351
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %11) #4, !dbg !352
  store i32 32, ptr %87, align 4, !dbg !501, !DIAssignID !490
    #dbg_assign(i32 32, !317, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !490, ptr %87, !DIExpression(), !336)
  store i32 64, ptr %86, align 4, !dbg !502, !DIAssignID !492
    #dbg_assign(i32 64, !317, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !492, ptr %86, !DIExpression(), !336)
  store i32 0, ptr %4, align 4, !dbg !503, !DIAssignID !494
    #dbg_assign(i32 0, !317, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !494, ptr %4, !DIExpression(), !336)
  store i32 256, ptr %85, align 4, !dbg !504, !DIAssignID !496
    #dbg_assign(i32 256, !317, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !496, ptr %85, !DIExpression(), !336)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %5, ptr noundef nonnull @.str.6, ptr noundef nonnull %3) #4, !dbg !497
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !498
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %5, ptr noundef nonnull @.str.7, ptr noundef nonnull %3) #4, !dbg !499
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull %4) #4, !dbg !500
  br label %91, !dbg !505

89:                                               ; preds = %9
    #dbg_value(i32 1, !333, !DIExpression(), !336)
  %90 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef 5, i32 noundef 2) #4, !dbg !347
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %3) #4, !dbg !351
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %11) #4, !dbg !352
  br label %91, !dbg !506

91:                                               ; preds = %83, %66, %55, %44, %89, %84, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !507
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !507
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !507
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !507
  ret void, !dbg !508
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !509 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !515 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !520 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !523 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DuelMenu_SetupValue() local_unnamed_addr #3 !dbg !527 {
  %1 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !528
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 284, !dbg !528
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !529
  switch i32 %3, label %134 [
    i32 0, label %4
    i32 1, label %28
    i32 2, label %52
    i32 3, label %76
    i32 4, label %106
  ], !dbg !530

4:                                                ; preds = %0
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !531
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !533
  %6 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !534
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 324, !dbg !535
  store i32 5, ptr addrspace(271) %7, align 4, !dbg !536
  %8 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !537
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 312, !dbg !538
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !539
  %10 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !540
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3124, !dbg !541
  %12 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !542
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 308, !dbg !543
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !543
  %15 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %14, !dbg !540
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !544
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 316, !dbg !545
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !546
  %18 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !547
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 320, !dbg !547
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !548
  %20 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !549
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 264, !dbg !550
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !550
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 16, !dbg !551
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !551
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64, !dbg !552
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 256, !dbg !553
  store ptr addrspace(271) %25, ptr addrspace(271) %26, align 4, !dbg !554
  %27 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !555
  br label %130, !dbg !556

28:                                               ; preds = %0
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !557
  store i32 1, ptr addrspace(271) %29, align 4, !dbg !558
  %30 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !559
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 324, !dbg !560
  store i32 5, ptr addrspace(271) %31, align 4, !dbg !561
  %32 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !562
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 312, !dbg !563
  store i32 0, ptr addrspace(271) %33, align 4, !dbg !564
  %34 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !565
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 3124, !dbg !566
  %36 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !567
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 308, !dbg !568
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !568
  %39 = getelementptr inbounds i32, ptr addrspace(271) %35, i32 %38, !dbg !565
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !569
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 316, !dbg !570
  store i32 %40, ptr addrspace(271) %41, align 4, !dbg !571
  %42 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !572
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 320, !dbg !572
  store i32 0, ptr addrspace(271) %43, align 4, !dbg !573
  %44 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !574
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 264, !dbg !575
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !575
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !576
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !576
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 64, !dbg !577
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 256, !dbg !578
  store ptr addrspace(271) %49, ptr addrspace(271) %50, align 4, !dbg !579
  %51 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !580
  br label %130, !dbg !581

52:                                               ; preds = %0
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !582
  store i32 2, ptr addrspace(271) %53, align 4, !dbg !583
  %54 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !584
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 324, !dbg !585
  store i32 7, ptr addrspace(271) %55, align 4, !dbg !586
  %56 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !587
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 312, !dbg !588
  store i32 0, ptr addrspace(271) %57, align 4, !dbg !589
  %58 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !590
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 3124, !dbg !591
  %60 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !592
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 308, !dbg !593
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !593
  %63 = getelementptr inbounds i32, ptr addrspace(271) %59, i32 %62, !dbg !590
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !594
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 316, !dbg !595
  store i32 %64, ptr addrspace(271) %65, align 4, !dbg !596
  %66 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !597
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 320, !dbg !597
  store i32 0, ptr addrspace(271) %67, align 4, !dbg !598
  %68 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !599
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 264, !dbg !600
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !600
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 16, !dbg !601
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !601
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 64, !dbg !602
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 256, !dbg !603
  store ptr addrspace(271) %73, ptr addrspace(271) %74, align 4, !dbg !604
  %75 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !605
  br label %130, !dbg !606

76:                                               ; preds = %0
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !607
  store i32 3, ptr addrspace(271) %77, align 4, !dbg !608
  %78 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !609
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 324, !dbg !610
  store i32 2, ptr addrspace(271) %79, align 4, !dbg !611
  %80 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !612
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 312, !dbg !613
  store i32 0, ptr addrspace(271) %81, align 4, !dbg !614
  %82 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !615
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 3124, !dbg !616
  %84 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !617
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 308, !dbg !618
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !618
  %87 = getelementptr inbounds i32, ptr addrspace(271) %83, i32 %86, !dbg !615
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !619
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 316, !dbg !620
  store i32 %88, ptr addrspace(271) %89, align 4, !dbg !621
  %90 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !622
  %91 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !623
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 308, !dbg !624
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !624
  %94 = getelementptr i8, ptr addrspace(271) %90, i32 3128, !dbg !622
  %95 = getelementptr i32, ptr addrspace(271) %94, i32 %93, !dbg !622
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !625
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 320, !dbg !626
  store i32 %96, ptr addrspace(271) %97, align 4, !dbg !627
  %98 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !628
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 256, !dbg !628
  store ptr addrspace(271) null, ptr addrspace(271) %99, align 4, !dbg !629
  %100 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !630
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 264, !dbg !631
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !631
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !632
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !632
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 128, !dbg !633
  br label %130, !dbg !634

106:                                              ; preds = %0
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !635
  store i32 5, ptr addrspace(271) %107, align 4, !dbg !636
  %108 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !637
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 324, !dbg !638
  store i32 2, ptr addrspace(271) %109, align 4, !dbg !639
  %110 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !640
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 312, !dbg !641
  store i32 0, ptr addrspace(271) %111, align 4, !dbg !642
  %112 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !643
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 3124, !dbg !644
  %114 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !645
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 308, !dbg !646
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !646
  %117 = getelementptr inbounds i32, ptr addrspace(271) %113, i32 %116, !dbg !643
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !647
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 316, !dbg !648
  store i32 %118, ptr addrspace(271) %119, align 4, !dbg !649
  %120 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !650
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 320, !dbg !650
  store i32 0, ptr addrspace(271) %121, align 4, !dbg !651
  %122 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !652
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 256, !dbg !652
  store ptr addrspace(271) null, ptr addrspace(271) %123, align 4, !dbg !653
  %124 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !654
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 264, !dbg !655
  %126 = load ptr addrspace(271), ptr addrspace(271) %125, align 4, !dbg !655
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 16, !dbg !656
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !656
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 128, !dbg !657
  br label %130, !dbg !658

130:                                              ; preds = %4, %28, %52, %76, %106
  %131 = phi ptr addrspace(271) [ %124, %106 ], [ %100, %76 ], [ %75, %52 ], [ %51, %28 ], [ %27, %4 ]
  %132 = phi ptr addrspace(271) [ %129, %106 ], [ %105, %76 ], [ null, %52 ], [ null, %28 ], [ null, %4 ]
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 260, !dbg !659
  store ptr addrspace(271) %132, ptr addrspace(271) %133, align 4, !dbg !659
  br label %134, !dbg !660

134:                                              ; preds = %130, %0
  ret void, !dbg !660
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !661 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !668
    #dbg_assign(i1 poison, !666, !DIExpression(), !668, ptr %2, !DIExpression(), !669)
    #dbg_value(i32 %0, !665, !DIExpression(), !669)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !670
    #dbg_assign(ptr addrspace(271) null, !666, !DIExpression(), !671, ptr %2, !DIExpression(), !669)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 404, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !672
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !673
  store ptr addrspace(271) %4, ptr @gDuelMenu, align 4, !dbg !674
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 404) #4, !dbg !675
  %6 = load ptr addrspace(271), ptr @gMenuArc5, align 4, !dbg !676
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !677
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !677
  %9 = and i32 %8, -4, !dbg !678
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !679
  %11 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !680
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !681
  %12 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !682
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !683
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !682
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #4, !dbg !684
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !685
  %17 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !686
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !687
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !688
  %19 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !689
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !690
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !690
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !691
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !691
  %24 = and i32 %23, -4, !dbg !692
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !693
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !694, !DIAssignID !695
    #dbg_assign(ptr addrspace(271) %25, !666, !DIExpression(), !695, ptr %2, !DIExpression(), !669)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !696
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #4, !dbg !697
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !698
  %28 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !699
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 64, !dbg !700
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !701
  %30 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !702
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !703
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !703
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 8, !dbg !704
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !704
  %35 = and i32 %34, -4, !dbg !705
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !706
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !707, !DIAssignID !708
    #dbg_assign(ptr addrspace(271) %36, !666, !DIExpression(), !708, ptr %2, !DIExpression(), !669)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !709
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #4, !dbg !710
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !711
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !712
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !712
  %41 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !713
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 68, !dbg !714
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !715
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !716
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !717
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !717
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !718
  %47 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !719
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 72, !dbg !719
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !720
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !721
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !722
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !722
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 128, !dbg !723
  %53 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !724
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 100, !dbg !724
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !725
  %55 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !726
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !727
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !727
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 12, !dbg !728
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !728
  %60 = and i32 %59, -4, !dbg !729
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 %60, !dbg !730
  store ptr addrspace(271) %61, ptr %2, align 4, !dbg !731, !DIAssignID !732
    #dbg_assign(ptr addrspace(271) %61, !666, !DIExpression(), !732, ptr %2, !DIExpression(), !669)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !733
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %62, ptr noundef %62) #4, !dbg !734
  %63 = load ptr addrspace(271), ptr %2, align 4, !dbg !735
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !736
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !736
  %66 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !737
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 220, !dbg !737
  store ptr addrspace(271) %65, ptr addrspace(271) %67, align 4, !dbg !738
  %68 = load ptr addrspace(271), ptr %2, align 4, !dbg !739
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !740
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !740
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 64, !dbg !741
  %72 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !742
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 224, !dbg !742
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !743
  %74 = load ptr addrspace(271), ptr %2, align 4, !dbg !744
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !745
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !745
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 192, !dbg !746
  %78 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !747
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 228, !dbg !747
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !748
  %80 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !749
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !750
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !750
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 16, !dbg !751
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !751
  %85 = and i32 %84, -4, !dbg !752
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 %85, !dbg !753
  store ptr addrspace(271) %86, ptr %2, align 4, !dbg !754, !DIAssignID !755
    #dbg_assign(ptr addrspace(271) %86, !666, !DIExpression(), !755, ptr %2, !DIExpression(), !669)
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !756
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %87, ptr noundef %87) #4, !dbg !757
  %88 = load ptr addrspace(271), ptr %2, align 4, !dbg !758
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 16, !dbg !759
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !759
  %91 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !760
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 208, !dbg !760
  store ptr addrspace(271) %90, ptr addrspace(271) %92, align 4, !dbg !761
  %93 = load ptr addrspace(271), ptr %2, align 4, !dbg !762
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 16, !dbg !763
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !763
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 64, !dbg !764
  %97 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !765
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 212, !dbg !765
  store ptr addrspace(271) %96, ptr addrspace(271) %98, align 4, !dbg !766
  %99 = load ptr addrspace(271), ptr %2, align 4, !dbg !767
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 16, !dbg !768
  %101 = load ptr addrspace(271), ptr addrspace(271) %100, align 4, !dbg !768
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 192, !dbg !769
  %103 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !770
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 216, !dbg !770
  store ptr addrspace(271) %102, ptr addrspace(271) %104, align 4, !dbg !771
  %105 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !772
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 4, !dbg !773
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !773
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 20, !dbg !774
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !774
  %110 = and i32 %109, -4, !dbg !775
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 %110, !dbg !776
  store ptr addrspace(271) %111, ptr %2, align 4, !dbg !777, !DIAssignID !778
    #dbg_assign(ptr addrspace(271) %111, !666, !DIExpression(), !778, ptr %2, !DIExpression(), !669)
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !779
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %112, ptr noundef %112) #4, !dbg !780
  %113 = load ptr addrspace(271), ptr %2, align 4, !dbg !781
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 16, !dbg !782
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !782
  %116 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !783
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 76, !dbg !783
  store ptr addrspace(271) %115, ptr addrspace(271) %117, align 4, !dbg !784
  %118 = load ptr addrspace(271), ptr %2, align 4, !dbg !785
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 16, !dbg !786
  %120 = load ptr addrspace(271), ptr addrspace(271) %119, align 4, !dbg !786
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 64, !dbg !787
  %122 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !788
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 80, !dbg !788
  store ptr addrspace(271) %121, ptr addrspace(271) %123, align 4, !dbg !789
  %124 = load ptr addrspace(271), ptr %2, align 4, !dbg !790
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 16, !dbg !791
  %126 = load ptr addrspace(271), ptr addrspace(271) %125, align 4, !dbg !791
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 128, !dbg !792
  %128 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !793
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 84, !dbg !793
  store ptr addrspace(271) %127, ptr addrspace(271) %129, align 4, !dbg !794
  %130 = load ptr addrspace(271), ptr %2, align 4, !dbg !795
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 16, !dbg !796
  %132 = load ptr addrspace(271), ptr addrspace(271) %131, align 4, !dbg !796
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 192, !dbg !797
  %134 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !798
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 88, !dbg !798
  store ptr addrspace(271) %133, ptr addrspace(271) %135, align 4, !dbg !799
  %136 = load ptr addrspace(271), ptr %2, align 4, !dbg !800
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 16, !dbg !801
  %138 = load ptr addrspace(271), ptr addrspace(271) %137, align 4, !dbg !801
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 256, !dbg !802
  %140 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !803
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 92, !dbg !803
  store ptr addrspace(271) %139, ptr addrspace(271) %141, align 4, !dbg !804
  %142 = load ptr addrspace(271), ptr %2, align 4, !dbg !805
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 16, !dbg !806
  %144 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !806
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 320, !dbg !807
  %146 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !808
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 96, !dbg !808
  store ptr addrspace(271) %145, ptr addrspace(271) %147, align 4, !dbg !809
  %148 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !810
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 4, !dbg !811
  %150 = load ptr addrspace(271), ptr addrspace(271) %149, align 4, !dbg !811
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 24, !dbg !812
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !812
  %153 = and i32 %152, -4, !dbg !813
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 %153, !dbg !814
  store ptr addrspace(271) %154, ptr %2, align 4, !dbg !815, !DIAssignID !816
    #dbg_assign(ptr addrspace(271) %154, !666, !DIExpression(), !816, ptr %2, !DIExpression(), !669)
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !817
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %155, ptr noundef %155) #4, !dbg !818
  %156 = load ptr addrspace(271), ptr %2, align 4, !dbg !819
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 16, !dbg !820
  %158 = load ptr addrspace(271), ptr addrspace(271) %157, align 4, !dbg !820
  %159 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !821
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 116, !dbg !821
  store ptr addrspace(271) %158, ptr addrspace(271) %160, align 4, !dbg !822
  %161 = load ptr addrspace(271), ptr %2, align 4, !dbg !823
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 16, !dbg !824
  %163 = load ptr addrspace(271), ptr addrspace(271) %162, align 4, !dbg !824
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 64, !dbg !825
  %165 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !826
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 128, !dbg !826
  store ptr addrspace(271) %164, ptr addrspace(271) %166, align 4, !dbg !827
  %167 = load ptr addrspace(271), ptr %2, align 4, !dbg !828
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 16, !dbg !829
  %169 = load ptr addrspace(271), ptr addrspace(271) %168, align 4, !dbg !829
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 128, !dbg !830
  %171 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !831
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 124, !dbg !831
  store ptr addrspace(271) %170, ptr addrspace(271) %172, align 4, !dbg !832
  %173 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !833
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 4, !dbg !834
  %175 = load ptr addrspace(271), ptr addrspace(271) %174, align 4, !dbg !834
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 28, !dbg !835
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !835
  %178 = and i32 %177, -4, !dbg !836
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 %178, !dbg !837
  store ptr addrspace(271) %179, ptr %2, align 4, !dbg !838, !DIAssignID !839
    #dbg_assign(ptr addrspace(271) %179, !666, !DIExpression(), !839, ptr %2, !DIExpression(), !669)
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !840
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %180, ptr noundef %180) #4, !dbg !841
  %181 = load ptr addrspace(271), ptr %2, align 4, !dbg !842
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 16, !dbg !843
  %183 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !843
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 64, !dbg !844
  %185 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !845
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 108, !dbg !845
  store ptr addrspace(271) %184, ptr addrspace(271) %186, align 4, !dbg !846
  %187 = load ptr addrspace(271), ptr %2, align 4, !dbg !847
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 16, !dbg !848
  %189 = load ptr addrspace(271), ptr addrspace(271) %188, align 4, !dbg !848
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 128, !dbg !849
  %191 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !850
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 136, !dbg !850
  store ptr addrspace(271) %190, ptr addrspace(271) %192, align 4, !dbg !851
  %193 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !852
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 4, !dbg !853
  %195 = load ptr addrspace(271), ptr addrspace(271) %194, align 4, !dbg !853
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 32, !dbg !854
  %197 = load i32, ptr addrspace(271) %196, align 4, !dbg !854
  %198 = and i32 %197, -4, !dbg !855
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 %198, !dbg !856
  store ptr addrspace(271) %199, ptr %2, align 4, !dbg !857, !DIAssignID !858
    #dbg_assign(ptr addrspace(271) %199, !666, !DIExpression(), !858, ptr %2, !DIExpression(), !669)
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !859
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %200, ptr noundef %200) #4, !dbg !860
  %201 = load ptr addrspace(271), ptr %2, align 4, !dbg !861
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 16, !dbg !862
  %203 = load ptr addrspace(271), ptr addrspace(271) %202, align 4, !dbg !862
  %204 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !863
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 120, !dbg !863
  store ptr addrspace(271) %203, ptr addrspace(271) %205, align 4, !dbg !864
  %206 = load ptr addrspace(271), ptr %2, align 4, !dbg !865
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 16, !dbg !866
  %208 = load ptr addrspace(271), ptr addrspace(271) %207, align 4, !dbg !866
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 64, !dbg !867
  %210 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !868
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 132, !dbg !868
  store ptr addrspace(271) %209, ptr addrspace(271) %211, align 4, !dbg !869
  %212 = load ptr addrspace(271), ptr %2, align 4, !dbg !870
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 16, !dbg !871
  %214 = load ptr addrspace(271), ptr addrspace(271) %213, align 4, !dbg !871
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 128, !dbg !872
  %216 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !873
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 104, !dbg !873
  store ptr addrspace(271) %215, ptr addrspace(271) %217, align 4, !dbg !874
  %218 = load ptr addrspace(271), ptr %2, align 4, !dbg !875
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !876
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !876
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 192, !dbg !877
  %222 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !878
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 112, !dbg !878
  store ptr addrspace(271) %221, ptr addrspace(271) %223, align 4, !dbg !879
  %224 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !880
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 4, !dbg !881
  %226 = load ptr addrspace(271), ptr addrspace(271) %225, align 4, !dbg !881
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 36, !dbg !882
  %228 = load i32, ptr addrspace(271) %227, align 4, !dbg !882
  %229 = and i32 %228, -4, !dbg !883
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 %229, !dbg !884
  store ptr addrspace(271) %230, ptr %2, align 4, !dbg !885, !DIAssignID !886
    #dbg_assign(ptr addrspace(271) %230, !666, !DIExpression(), !886, ptr %2, !DIExpression(), !669)
  %231 = addrspacecast ptr addrspace(271) %230 to ptr, !dbg !887
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %231, ptr noundef %231) #4, !dbg !888
  %232 = load ptr addrspace(271), ptr %2, align 4, !dbg !889
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 16, !dbg !890
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !890
  %235 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !891
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 232, !dbg !891
  store ptr addrspace(271) %234, ptr addrspace(271) %236, align 4, !dbg !892
  %237 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !893
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 4, !dbg !894
  %239 = load ptr addrspace(271), ptr addrspace(271) %238, align 4, !dbg !894
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 40, !dbg !895
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !895
  %242 = and i32 %241, -4, !dbg !896
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 %242, !dbg !897
  store ptr addrspace(271) %243, ptr %2, align 4, !dbg !898, !DIAssignID !899
    #dbg_assign(ptr addrspace(271) %243, !666, !DIExpression(), !899, ptr %2, !DIExpression(), !669)
  %244 = addrspacecast ptr addrspace(271) %243 to ptr, !dbg !900
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %244, ptr noundef %244) #4, !dbg !901
  %245 = load ptr addrspace(271), ptr %2, align 4, !dbg !902
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 16, !dbg !903
  %247 = load ptr addrspace(271), ptr addrspace(271) %246, align 4, !dbg !903
  %248 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !904
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 236, !dbg !904
  store ptr addrspace(271) %247, ptr addrspace(271) %249, align 4, !dbg !905
  %250 = load ptr addrspace(271), ptr %2, align 4, !dbg !906
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 16, !dbg !907
  %252 = load ptr addrspace(271), ptr addrspace(271) %251, align 4, !dbg !907
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 64, !dbg !908
  %254 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !909
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 256, !dbg !909
  store ptr addrspace(271) %253, ptr addrspace(271) %255, align 4, !dbg !910
  %256 = load ptr addrspace(271), ptr %2, align 4, !dbg !911
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 16, !dbg !912
  %258 = load ptr addrspace(271), ptr addrspace(271) %257, align 4, !dbg !912
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 128, !dbg !913
  %260 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !914
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 260, !dbg !914
  store ptr addrspace(271) %259, ptr addrspace(271) %261, align 4, !dbg !915
  %262 = load ptr addrspace(271), ptr %2, align 4, !dbg !916
  %263 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !917
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 264, !dbg !918
  store ptr addrspace(271) %262, ptr addrspace(271) %264, align 4, !dbg !919
  %265 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !920
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 4, !dbg !921
  %267 = load ptr addrspace(271), ptr addrspace(271) %266, align 4, !dbg !921
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 44, !dbg !922
  %269 = load i32, ptr addrspace(271) %268, align 4, !dbg !922
  %270 = and i32 %269, -4, !dbg !923
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 %270, !dbg !924
  store ptr addrspace(271) %271, ptr %2, align 4, !dbg !925, !DIAssignID !926
    #dbg_assign(ptr addrspace(271) %271, !666, !DIExpression(), !926, ptr %2, !DIExpression(), !669)
  %272 = addrspacecast ptr addrspace(271) %271 to ptr, !dbg !927
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %272, ptr noundef %272) #4, !dbg !928
  %273 = load ptr addrspace(271), ptr %2, align 4, !dbg !929
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 16, !dbg !930
  %275 = load ptr addrspace(271), ptr addrspace(271) %274, align 4, !dbg !930
  %276 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !931
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 252, !dbg !931
  store ptr addrspace(271) %275, ptr addrspace(271) %277, align 4, !dbg !932
  %278 = load ptr addrspace(271), ptr %2, align 4, !dbg !933
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 16, !dbg !934
  %280 = load ptr addrspace(271), ptr addrspace(271) %279, align 4, !dbg !934
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 64, !dbg !935
  %282 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !936
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 248, !dbg !936
  store ptr addrspace(271) %281, ptr addrspace(271) %283, align 4, !dbg !937
  %284 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !938
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 4, !dbg !939
  %286 = load ptr addrspace(271), ptr addrspace(271) %285, align 4, !dbg !939
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 48, !dbg !940
  %288 = load i32, ptr addrspace(271) %287, align 4, !dbg !940
  %289 = and i32 %288, -4, !dbg !941
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 %289, !dbg !942
  store ptr addrspace(271) %290, ptr %2, align 4, !dbg !943, !DIAssignID !944
    #dbg_assign(ptr addrspace(271) %290, !666, !DIExpression(), !944, ptr %2, !DIExpression(), !669)
  %291 = addrspacecast ptr addrspace(271) %290 to ptr, !dbg !945
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %291, ptr noundef %291) #4, !dbg !946
  %292 = load ptr addrspace(271), ptr %2, align 4, !dbg !947
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 16, !dbg !948
  %294 = load ptr addrspace(271), ptr addrspace(271) %293, align 4, !dbg !948
  %295 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !949
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 240, !dbg !949
  store ptr addrspace(271) %294, ptr addrspace(271) %296, align 4, !dbg !950
  %297 = load ptr addrspace(271), ptr %2, align 4, !dbg !951
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 16, !dbg !952
  %299 = load ptr addrspace(271), ptr addrspace(271) %298, align 4, !dbg !952
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 64, !dbg !953
  %301 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !954
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 140, !dbg !954
  store ptr addrspace(271) %300, ptr addrspace(271) %302, align 4, !dbg !955
  %303 = load ptr addrspace(271), ptr %2, align 4, !dbg !956
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 16, !dbg !957
  %305 = load ptr addrspace(271), ptr addrspace(271) %304, align 4, !dbg !957
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 128, !dbg !958
  %307 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !959
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 144, !dbg !959
  store ptr addrspace(271) %306, ptr addrspace(271) %308, align 4, !dbg !960
  %309 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !961
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 4, !dbg !962
  %311 = load ptr addrspace(271), ptr addrspace(271) %310, align 4, !dbg !962
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 52, !dbg !963
  %313 = load i32, ptr addrspace(271) %312, align 4, !dbg !963
  %314 = and i32 %313, -4, !dbg !964
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 %314, !dbg !965
  store ptr addrspace(271) %315, ptr %2, align 4, !dbg !966, !DIAssignID !967
    #dbg_assign(ptr addrspace(271) %315, !666, !DIExpression(), !967, ptr %2, !DIExpression(), !669)
  %316 = addrspacecast ptr addrspace(271) %315 to ptr, !dbg !968
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %316, ptr noundef %316) #4, !dbg !969
  %317 = load ptr addrspace(271), ptr %2, align 4, !dbg !970
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %317, i32 16, !dbg !971
  %319 = load ptr addrspace(271), ptr addrspace(271) %318, align 4, !dbg !971
  %320 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !972
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %320, i32 148, !dbg !972
  store ptr addrspace(271) %319, ptr addrspace(271) %321, align 4, !dbg !973
  %322 = load ptr addrspace(271), ptr %2, align 4, !dbg !974
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %322, i32 16, !dbg !975
  %324 = load ptr addrspace(271), ptr addrspace(271) %323, align 4, !dbg !975
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %324, i32 64, !dbg !976
  %326 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !977
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 152, !dbg !977
  store ptr addrspace(271) %325, ptr addrspace(271) %327, align 4, !dbg !978
  %328 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !979
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 4, !dbg !980
  %330 = load ptr addrspace(271), ptr addrspace(271) %329, align 4, !dbg !980
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 56, !dbg !981
  %332 = load i32, ptr addrspace(271) %331, align 4, !dbg !981
  %333 = and i32 %332, -4, !dbg !982
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 %333, !dbg !983
  store ptr addrspace(271) %334, ptr %2, align 4, !dbg !984, !DIAssignID !985
    #dbg_assign(ptr addrspace(271) %334, !666, !DIExpression(), !985, ptr %2, !DIExpression(), !669)
  %335 = addrspacecast ptr addrspace(271) %334 to ptr, !dbg !986
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %335, ptr noundef %335) #4, !dbg !987
  %336 = load ptr addrspace(271), ptr %2, align 4, !dbg !988
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %336, i32 16, !dbg !989
  %338 = load ptr addrspace(271), ptr addrspace(271) %337, align 4, !dbg !989
  %339 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !990
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 204, !dbg !990
  store ptr addrspace(271) %338, ptr addrspace(271) %340, align 4, !dbg !991
  %341 = load ptr addrspace(271), ptr %2, align 4, !dbg !992
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 16, !dbg !993
  %343 = load ptr addrspace(271), ptr addrspace(271) %342, align 4, !dbg !993
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 64, !dbg !994
  %345 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !995
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 244, !dbg !995
  store ptr addrspace(271) %344, ptr addrspace(271) %346, align 4, !dbg !996
  %347 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !997
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 4, !dbg !998
  %349 = load ptr addrspace(271), ptr addrspace(271) %348, align 4, !dbg !998
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 60, !dbg !999
  %351 = load i32, ptr addrspace(271) %350, align 4, !dbg !999
  %352 = and i32 %351, -4, !dbg !1000
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 %352, !dbg !1001
  store ptr addrspace(271) %353, ptr %2, align 4, !dbg !1002, !DIAssignID !1003
    #dbg_assign(ptr addrspace(271) %353, !666, !DIExpression(), !1003, ptr %2, !DIExpression(), !669)
  %354 = addrspacecast ptr addrspace(271) %353 to ptr, !dbg !1004
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %354, ptr noundef %354) #4, !dbg !1005
  %355 = load ptr addrspace(271), ptr %2, align 4, !dbg !1006
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 16, !dbg !1007
  %357 = load ptr addrspace(271), ptr addrspace(271) %356, align 4, !dbg !1007
  %358 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1008
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %358, i32 156, !dbg !1008
  store ptr addrspace(271) %357, ptr addrspace(271) %359, align 4, !dbg !1009
  %360 = load ptr addrspace(271), ptr %2, align 4, !dbg !1010
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %360, i32 16, !dbg !1011
  %362 = load ptr addrspace(271), ptr addrspace(271) %361, align 4, !dbg !1011
  %363 = getelementptr inbounds nuw i8, ptr addrspace(271) %362, i32 64, !dbg !1012
  %364 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1013
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %364, i32 160, !dbg !1013
  store ptr addrspace(271) %363, ptr addrspace(271) %365, align 4, !dbg !1014
  %366 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1015
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %366, i32 4, !dbg !1016
  %368 = load ptr addrspace(271), ptr addrspace(271) %367, align 4, !dbg !1016
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 64, !dbg !1017
  %370 = load i32, ptr addrspace(271) %369, align 4, !dbg !1017
  %371 = and i32 %370, -4, !dbg !1018
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 %371, !dbg !1019
  store ptr addrspace(271) %372, ptr %2, align 4, !dbg !1020, !DIAssignID !1021
    #dbg_assign(ptr addrspace(271) %372, !666, !DIExpression(), !1021, ptr %2, !DIExpression(), !669)
  %373 = addrspacecast ptr addrspace(271) %372 to ptr, !dbg !1022
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %373, ptr noundef %373) #4, !dbg !1023
  %374 = load ptr addrspace(271), ptr %2, align 4, !dbg !1024
  %375 = getelementptr inbounds nuw i8, ptr addrspace(271) %374, i32 16, !dbg !1025
  %376 = load ptr addrspace(271), ptr addrspace(271) %375, align 4, !dbg !1025
  %377 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1026
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %377, i32 164, !dbg !1026
  store ptr addrspace(271) %376, ptr addrspace(271) %378, align 4, !dbg !1027
  %379 = load ptr addrspace(271), ptr %2, align 4, !dbg !1028
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %379, i32 16, !dbg !1029
  %381 = load ptr addrspace(271), ptr addrspace(271) %380, align 4, !dbg !1029
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %381, i32 64, !dbg !1030
  %383 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1031
  %384 = getelementptr inbounds nuw i8, ptr addrspace(271) %383, i32 168, !dbg !1031
  store ptr addrspace(271) %382, ptr addrspace(271) %384, align 4, !dbg !1032
  %385 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1033
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 4, !dbg !1034
  %387 = load ptr addrspace(271), ptr addrspace(271) %386, align 4, !dbg !1034
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 68, !dbg !1035
  %389 = load i32, ptr addrspace(271) %388, align 4, !dbg !1035
  %390 = and i32 %389, -4, !dbg !1036
  %391 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 %390, !dbg !1037
  store ptr addrspace(271) %391, ptr %2, align 4, !dbg !1038, !DIAssignID !1039
    #dbg_assign(ptr addrspace(271) %391, !666, !DIExpression(), !1039, ptr %2, !DIExpression(), !669)
  %392 = addrspacecast ptr addrspace(271) %391 to ptr, !dbg !1040
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %392, ptr noundef %392) #4, !dbg !1041
  %393 = load ptr addrspace(271), ptr %2, align 4, !dbg !1042
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %393, i32 16, !dbg !1043
  %395 = load ptr addrspace(271), ptr addrspace(271) %394, align 4, !dbg !1043
  %396 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1044
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %396, i32 196, !dbg !1044
  store ptr addrspace(271) %395, ptr addrspace(271) %397, align 4, !dbg !1045
  %398 = load ptr addrspace(271), ptr %2, align 4, !dbg !1046
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %398, i32 16, !dbg !1047
  %400 = load ptr addrspace(271), ptr addrspace(271) %399, align 4, !dbg !1047
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %400, i32 64, !dbg !1048
  %402 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1049
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %402, i32 200, !dbg !1049
  store ptr addrspace(271) %401, ptr addrspace(271) %403, align 4, !dbg !1050
  %404 = load ptr addrspace(271), ptr %2, align 4, !dbg !1051
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %404, i32 16, !dbg !1052
  %406 = load ptr addrspace(271), ptr addrspace(271) %405, align 4, !dbg !1052
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %406, i32 128, !dbg !1053
  %408 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1054
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 180, !dbg !1054
  store ptr addrspace(271) %407, ptr addrspace(271) %409, align 4, !dbg !1055
  %410 = load ptr addrspace(271), ptr %2, align 4, !dbg !1056
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 16, !dbg !1057
  %412 = load ptr addrspace(271), ptr addrspace(271) %411, align 4, !dbg !1057
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %412, i32 192, !dbg !1058
  %414 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1059
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 184, !dbg !1059
  store ptr addrspace(271) %413, ptr addrspace(271) %415, align 4, !dbg !1060
  %416 = load ptr addrspace(271), ptr %2, align 4, !dbg !1061
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %416, i32 16, !dbg !1062
  %418 = load ptr addrspace(271), ptr addrspace(271) %417, align 4, !dbg !1062
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %418, i32 256, !dbg !1063
  %420 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1064
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %420, i32 188, !dbg !1064
  store ptr addrspace(271) %419, ptr addrspace(271) %421, align 4, !dbg !1065
  %422 = load ptr addrspace(271), ptr %2, align 4, !dbg !1066
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %422, i32 16, !dbg !1067
  %424 = load ptr addrspace(271), ptr addrspace(271) %423, align 4, !dbg !1067
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %424, i32 320, !dbg !1068
  %426 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1069
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %426, i32 192, !dbg !1069
  store ptr addrspace(271) %425, ptr addrspace(271) %427, align 4, !dbg !1070
  %428 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1071
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 4, !dbg !1072
  %430 = load ptr addrspace(271), ptr addrspace(271) %429, align 4, !dbg !1072
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %430, i32 72, !dbg !1073
  %432 = load i32, ptr addrspace(271) %431, align 4, !dbg !1073
  %433 = and i32 %432, -4, !dbg !1074
  %434 = getelementptr inbounds nuw i8, ptr addrspace(271) %430, i32 %433, !dbg !1075
  store ptr addrspace(271) %434, ptr %2, align 4, !dbg !1076, !DIAssignID !1077
    #dbg_assign(ptr addrspace(271) %434, !666, !DIExpression(), !1077, ptr %2, !DIExpression(), !669)
  %435 = addrspacecast ptr addrspace(271) %434 to ptr, !dbg !1078
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %435, ptr noundef %435) #4, !dbg !1079
  %436 = load ptr addrspace(271), ptr %2, align 4, !dbg !1080
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %436, i32 16, !dbg !1081
  %438 = load ptr addrspace(271), ptr addrspace(271) %437, align 4, !dbg !1081
  %439 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1082
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 172, !dbg !1082
  store ptr addrspace(271) %438, ptr addrspace(271) %440, align 4, !dbg !1083
  %441 = load ptr addrspace(271), ptr %2, align 4, !dbg !1084
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 16, !dbg !1085
  %443 = load ptr addrspace(271), ptr addrspace(271) %442, align 4, !dbg !1085
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 64, !dbg !1086
  %445 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1087
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %445, i32 176, !dbg !1087
  store ptr addrspace(271) %444, ptr addrspace(271) %446, align 4, !dbg !1088
  %447 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1089
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 20, !dbg !1090
  %449 = addrspacecast ptr addrspace(271) %448 to ptr, !dbg !1091
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 4, !dbg !1092
  %451 = load ptr addrspace(271), ptr addrspace(271) %450, align 4, !dbg !1092
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 76, !dbg !1093
  %453 = load i32, ptr addrspace(271) %452, align 4, !dbg !1093
  %454 = and i32 %453, -4, !dbg !1094
  %455 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 %454, !dbg !1095
  %456 = addrspacecast ptr addrspace(271) %455 to ptr, !dbg !1096
  %457 = getelementptr inbounds nuw i8, ptr addrspace(271) %447, i32 68, !dbg !1097
  %458 = addrspacecast ptr addrspace(271) %457 to ptr, !dbg !1098
  call void @Flash_Create(ptr noundef %449, ptr noundef %456, ptr noundef %458) #4, !dbg !1099
  %459 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1100
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %459, i32 20, !dbg !1101
  %461 = addrspacecast ptr addrspace(271) %460 to ptr, !dbg !1102
  call void @Flash_Play(ptr noundef %461, i32 noundef 1) #4, !dbg !1103
  %462 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1104
  %463 = getelementptr inbounds nuw i8, ptr addrspace(271) %462, i32 4, !dbg !1105
  %464 = load ptr addrspace(271), ptr addrspace(271) %463, align 4, !dbg !1105
  %465 = getelementptr inbounds nuw i8, ptr addrspace(271) %464, i32 96, !dbg !1106
  %466 = load i32, ptr addrspace(271) %465, align 4, !dbg !1106
  %467 = and i32 %466, -4, !dbg !1107
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %464, i32 %467, !dbg !1108
  store ptr addrspace(271) %468, ptr %2, align 4, !dbg !1109, !DIAssignID !1110
    #dbg_assign(ptr addrspace(271) %468, !666, !DIExpression(), !1110, ptr %2, !DIExpression(), !669)
  %469 = addrspacecast ptr addrspace(271) %468 to ptr, !dbg !1111
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %469, ptr noundef %469) #4, !dbg !1112
  %470 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1113
  %471 = getelementptr inbounds nuw i8, ptr addrspace(271) %470, i32 4, !dbg !1114
  %472 = load ptr addrspace(271), ptr addrspace(271) %471, align 4, !dbg !1114
  %473 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 92, !dbg !1115
  %474 = load i32, ptr addrspace(271) %473, align 4, !dbg !1115
  %475 = and i32 %474, -4, !dbg !1116
  %476 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 %475, !dbg !1117
  %477 = addrspacecast ptr addrspace(271) %476 to ptr, !dbg !1118
  %478 = load ptr addrspace(271), ptr %2, align 4, !dbg !1119
  %479 = addrspacecast ptr addrspace(271) %478 to ptr, !dbg !1119
  call void @IconWin_Init(ptr noundef %477, ptr noundef %479) #4, !dbg !1120
  call void @IconWin_Open() #4, !dbg !1121
  %480 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1122
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %480, i32 4, !dbg !1123
  %482 = load ptr addrspace(271), ptr addrspace(271) %481, align 4, !dbg !1123
  %483 = getelementptr inbounds nuw i8, ptr addrspace(271) %482, i32 84, !dbg !1124
  %484 = load i32, ptr addrspace(271) %483, align 4, !dbg !1124
  %485 = and i32 %484, -4, !dbg !1125
  %486 = getelementptr inbounds nuw i8, ptr addrspace(271) %482, i32 %485, !dbg !1126
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %480, i32 8, !dbg !1127
  store ptr addrspace(271) %486, ptr addrspace(271) %487, align 4, !dbg !1128
  %488 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1129
  %489 = getelementptr inbounds nuw i8, ptr addrspace(271) %488, i32 4, !dbg !1130
  %490 = load ptr addrspace(271), ptr addrspace(271) %489, align 4, !dbg !1130
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 104, !dbg !1131
  %492 = load i32, ptr addrspace(271) %491, align 4, !dbg !1131
  %493 = and i32 %492, -4, !dbg !1132
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 %493, !dbg !1133
  %495 = getelementptr inbounds nuw i8, ptr addrspace(271) %488, i32 12, !dbg !1134
  store ptr addrspace(271) %494, ptr addrspace(271) %495, align 4, !dbg !1135
  %496 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1136
  %497 = getelementptr inbounds nuw i8, ptr addrspace(271) %496, i32 4, !dbg !1137
  %498 = load ptr addrspace(271), ptr addrspace(271) %497, align 4, !dbg !1137
  %499 = getelementptr inbounds nuw i8, ptr addrspace(271) %498, i32 88, !dbg !1138
  %500 = load i32, ptr addrspace(271) %499, align 4, !dbg !1138
  %501 = and i32 %500, -4, !dbg !1139
  %502 = getelementptr inbounds nuw i8, ptr addrspace(271) %498, i32 %501, !dbg !1140
  %503 = addrspacecast ptr addrspace(271) %502 to ptr, !dbg !1141
  %504 = getelementptr inbounds nuw i8, ptr addrspace(271) %496, i32 8, !dbg !1142
  %505 = load ptr addrspace(271), ptr addrspace(271) %504, align 4, !dbg !1142
  %506 = addrspacecast ptr addrspace(271) %505 to ptr, !dbg !1143
  call void @MsgWin_Init(ptr noundef %503, ptr noundef %506, i32 noundef 1, i32 noundef 0) #4, !dbg !1144
  call void @MsgWin_Open() #4, !dbg !1145
  %507 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1146
  %508 = getelementptr inbounds nuw i8, ptr addrspace(271) %507, i32 4, !dbg !1147
  %509 = load ptr addrspace(271), ptr addrspace(271) %508, align 4, !dbg !1147
  %510 = getelementptr inbounds nuw i8, ptr addrspace(271) %509, i32 108, !dbg !1148
  %511 = load i32, ptr addrspace(271) %510, align 4, !dbg !1148
  %512 = and i32 %511, -4, !dbg !1149
  %513 = getelementptr inbounds nuw i8, ptr addrspace(271) %509, i32 %512, !dbg !1150
  %514 = getelementptr inbounds nuw i8, ptr addrspace(271) %507, i32 16, !dbg !1151
  store ptr addrspace(271) %513, ptr addrspace(271) %514, align 4, !dbg !1152
  %515 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1153
  %516 = getelementptr inbounds nuw i8, ptr addrspace(271) %515, i32 4, !dbg !1154
  %517 = load ptr addrspace(271), ptr addrspace(271) %516, align 4, !dbg !1154
  %518 = getelementptr inbounds nuw i8, ptr addrspace(271) %517, i32 100, !dbg !1155
  %519 = load i32, ptr addrspace(271) %518, align 4, !dbg !1155
  %520 = and i32 %519, -4, !dbg !1156
  %521 = getelementptr inbounds nuw i8, ptr addrspace(271) %517, i32 %520, !dbg !1157
  %522 = addrspacecast ptr addrspace(271) %521 to ptr, !dbg !1158
  %523 = getelementptr inbounds nuw i8, ptr addrspace(271) %515, i32 16, !dbg !1159
  %524 = load ptr addrspace(271), ptr addrspace(271) %523, align 4, !dbg !1159
  %525 = addrspacecast ptr addrspace(271) %524 to ptr, !dbg !1160
  call void @Dialog_Init(ptr noundef %522, ptr noundef %525, i32 noundef 0) #4, !dbg !1161
  call void @Dialog_SetLayout(i32 noundef 0) #4, !dbg !1162
    #dbg_value(i32 0, !667, !DIExpression(), !669)
    #dbg_value(i32 0, !667, !DIExpression(), !669)
  %526 = call i32 @Rand_Range(i32 noundef 32) #4, !dbg !1163
  %527 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1166
  %528 = getelementptr inbounds nuw i8, ptr addrspace(271) %527, i32 336, !dbg !1167
  store i32 %526, ptr addrspace(271) %528, align 4, !dbg !1168
    #dbg_value(i32 1, !667, !DIExpression(), !669)
  %529 = call i32 @Rand_Range(i32 noundef 32) #4, !dbg !1169
  %530 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1166
  %531 = getelementptr inbounds nuw i8, ptr addrspace(271) %530, i32 340, !dbg !1166
  store i32 %529, ptr addrspace(271) %531, align 4, !dbg !1170
    #dbg_value(i32 2, !667, !DIExpression(), !669)
  %532 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1171
  %533 = getelementptr inbounds nuw i8, ptr addrspace(271) %532, i32 300, !dbg !1172
  store i32 -1, ptr addrspace(271) %533, align 4, !dbg !1173
  %534 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1174
  %535 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 1568, !dbg !1175
  %536 = load i32, ptr addrspace(271) %535, align 4, !dbg !1176
  %537 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1177
  %538 = getelementptr inbounds nuw i8, ptr addrspace(271) %537, i32 272, !dbg !1178
  store i32 %536, ptr addrspace(271) %538, align 4, !dbg !1179
  %539 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1180
  %540 = getelementptr inbounds nuw i8, ptr addrspace(271) %539, i32 1572, !dbg !1181
  %541 = load i32, ptr addrspace(271) %540, align 4, !dbg !1182
  %542 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1183
  %543 = getelementptr inbounds nuw i8, ptr addrspace(271) %542, i32 276, !dbg !1183
  store i32 %541, ptr addrspace(271) %543, align 4, !dbg !1184
  %544 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1185
  %545 = getelementptr inbounds nuw i8, ptr addrspace(271) %544, i32 1584, !dbg !1186
  %546 = load i32, ptr addrspace(271) %545, align 4, !dbg !1187
  %547 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1188
  %548 = getelementptr inbounds nuw i8, ptr addrspace(271) %547, i32 280, !dbg !1188
  store i32 %546, ptr addrspace(271) %548, align 4, !dbg !1189
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1190
  ret void, !dbg !1191
}

; Function Attrs: noimplicitfloat
declare !dbg !1192 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1195 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1198 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1202 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1205 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1208 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1211 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1214 dso_local void @IconWin_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1215 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1218 dso_local void @MsgWin_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1219 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1222 dso_local void @Dialog_SetLayout(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1223 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_Term() local_unnamed_addr #0 !dbg !1226 {
  tail call void @Dialog_Term() #4, !dbg !1229
  tail call void @MsgWin_Term() #4, !dbg !1230
  tail call void @IconWin_Term() #4, !dbg !1231
    #dbg_value(i32 0, !1228, !DIExpression(), !1232)
    #dbg_value(i32 poison, !1228, !DIExpression(), !1232)
  %1 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1233
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1236
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1237
  tail call void @Flash_Destroy(ptr noundef %3) #4, !dbg !1238
    #dbg_value(i32 poison, !1228, !DIExpression(), !1232)
  %4 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1239
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1241
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1241
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1242
  br i1 %7, label %13, label %8, !dbg !1243

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1244
  tail call void @Heap_Free(ptr noundef %9) #4, !dbg !1246
  %10 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1247
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1248
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !1249
  %12 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1250
  br label %13, !dbg !1252

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !1250
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1253
  br i1 %15, label %18, label %16, !dbg !1254

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1255
  tail call void @Heap_Free(ptr noundef %17) #4, !dbg !1257
  store ptr addrspace(271) null, ptr @gDuelMenu, align 4, !dbg !1258
  br label %18, !dbg !1259

18:                                               ; preds = %16, %13
  ret void, !dbg !1260
}

; Function Attrs: noimplicitfloat
declare !dbg !1261 dso_local void @Dialog_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1262 dso_local void @MsgWin_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1263 dso_local void @IconWin_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1264 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_Draw() local_unnamed_addr #0 !dbg !1270 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1283
    #dbg_assign(i1 poison, !1272, !DIExpression(), !1283, ptr %1, !DIExpression(), !1284)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !1285
    #dbg_assign(i1 poison, !1273, !DIExpression(), !1285, ptr %2, !DIExpression(), !1284)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1286
    #dbg_assign(i1 poison, !1274, !DIExpression(), !1286, ptr %3, !DIExpression(), !1284)
  %4 = alloca [64 x i8], align 16, !DIAssignID !1287
    #dbg_assign(i1 poison, !1275, !DIExpression(), !1287, ptr %4, !DIExpression(), !1284)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1288
    #dbg_assign(i1 poison, !1276, !DIExpression(), !1288, ptr %5, !DIExpression(), !1284)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !1289
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1290
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1291
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1292
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1293
  %6 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1294
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 64, !dbg !1295
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1295
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1294
  tail call void @Sprite_DrawPicture(ptr noundef %9, i32 noundef 0, i32 noundef 0, i32 noundef 128) #4, !dbg !1296
  %10 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1297
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1298
    #dbg_value(ptr addrspace(271) %11, !1280, !DIExpression(), !1284)
    #dbg_value(i32 0, !1277, !DIExpression(), !1284)
  %12 = addrspacecast ptr addrspace(271) %11 to ptr
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.11, ptr noundef nonnull %1) #4, !dbg !1299
  %13 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1302
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 336, !dbg !1303
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1304
  call void @FlashAnim_Blink(ptr noundef %12, ptr noundef nonnull %1, ptr noundef %15, i32 noundef 0) #4, !dbg !1305
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #4, !dbg !1306
  %16 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1307
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 332, !dbg !1309
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1309
  %19 = icmp eq i32 %18, 0, !dbg !1310
  br i1 %19, label %20, label %23, !dbg !1311

20:                                               ; preds = %0
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 344, !dbg !1312
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1314
  call void @FlashAnim_Talk(ptr noundef %12, ptr noundef nonnull %1, ptr noundef %22, i32 noundef 0) #4, !dbg !1315
  br label %24, !dbg !1316

23:                                               ; preds = %0
  call void @FlashAnim_ShowNext2(ptr noundef %12, ptr noundef nonnull %1, i32 noundef 0) #4, !dbg !1317
  br label %24

24:                                               ; preds = %20, %23
    #dbg_value(i32 1, !1277, !DIExpression(), !1284)
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.10, ptr noundef nonnull %1) #4, !dbg !1299
  %25 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1302
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 340, !dbg !1302
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1304
  call void @FlashAnim_Blink(ptr noundef %12, ptr noundef nonnull %1, ptr noundef %27, i32 noundef 0) #4, !dbg !1305
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #4, !dbg !1306
  %28 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1307
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 332, !dbg !1309
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1309
  %31 = icmp eq i32 %30, 1, !dbg !1319
  br i1 %31, label %33, label %32, !dbg !1320

32:                                               ; preds = %24
  call void @FlashAnim_ShowNext2(ptr noundef %12, ptr noundef nonnull %1, i32 noundef 0) #4, !dbg !1317
  br label %36

33:                                               ; preds = %24
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 348, !dbg !1321
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1314
  call void @FlashAnim_Talk(ptr noundef %12, ptr noundef nonnull %1, ptr noundef %35, i32 noundef 0) #4, !dbg !1315
  br label %36, !dbg !1316

36:                                               ; preds = %32, %33
    #dbg_value(i32 2, !1277, !DIExpression(), !1284)
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 8
    #dbg_value(i32 0, !1277, !DIExpression(), !1284)
  store i32 0, ptr %37, align 4, !dbg !1322, !DIAssignID !1325
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1325, ptr %37, !DIExpression(), !1284)
  store i32 32, ptr %38, align 4, !dbg !1326, !DIAssignID !1327
    #dbg_assign(i32 32, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1327, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1328, !DIAssignID !1329
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1329, ptr %2, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1330, !DIAssignID !1331
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1331, ptr %39, !DIExpression(), !1284)
  %40 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 1) #4, !dbg !1332
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #4, !dbg !1333
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1334
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #4, !dbg !1335
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1336
    #dbg_value(i32 1, !1277, !DIExpression(), !1284)
  store i32 32, ptr %37, align 4, !dbg !1322, !DIAssignID !1325
    #dbg_assign(i32 32, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1325, ptr %37, !DIExpression(), !1284)
  store i32 64, ptr %38, align 4, !dbg !1326, !DIAssignID !1327
    #dbg_assign(i32 64, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1327, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1328, !DIAssignID !1329
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1329, ptr %2, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1330, !DIAssignID !1331
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1331, ptr %39, !DIExpression(), !1284)
  %41 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 2) #4, !dbg !1332
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #4, !dbg !1337
  %42 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1340
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 268, !dbg !1341
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1341
  %45 = and i32 %44, 16, !dbg !1342
  %46 = icmp eq i32 %45, 0, !dbg !1343
  %47 = select i1 %46, float 1.000000e+00, float 0x3FD9999980000000, !dbg !1343
  call void @Flash_ClipSetColor(ptr noundef %12, ptr noundef nonnull %1, float noundef %47) #4, !dbg !1344
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #4, !dbg !1333
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1334
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #4, !dbg !1335
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1336
    #dbg_value(i32 2, !1277, !DIExpression(), !1284)
    #dbg_value(i32 2, !1277, !DIExpression(), !1284)
  store i32 64, ptr %37, align 4, !dbg !1345, !DIAssignID !1325
    #dbg_assign(i32 64, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1325, ptr %37, !DIExpression(), !1284)
  store i32 96, ptr %38, align 4, !dbg !1346, !DIAssignID !1327
    #dbg_assign(i32 96, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1327, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1347, !DIAssignID !1329
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1329, ptr %2, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1348, !DIAssignID !1331
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1331, ptr %39, !DIExpression(), !1284)
  %48 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 3) #4, !dbg !1332
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #4, !dbg !1333
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1334
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #4, !dbg !1335
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1336
    #dbg_value(i32 3, !1277, !DIExpression(), !1284)
    #dbg_value(i32 3, !1277, !DIExpression(), !1284)
  store i32 96, ptr %37, align 4, !dbg !1349, !DIAssignID !1325
    #dbg_assign(i32 96, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1325, ptr %37, !DIExpression(), !1284)
  store i32 128, ptr %38, align 4, !dbg !1350, !DIAssignID !1327
    #dbg_assign(i32 128, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1327, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1351, !DIAssignID !1329
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1329, ptr %2, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1352, !DIAssignID !1331
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1331, ptr %39, !DIExpression(), !1284)
  %49 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 4) #4, !dbg !1332
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #4, !dbg !1333
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1334
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #4, !dbg !1335
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1336
    #dbg_value(i32 4, !1277, !DIExpression(), !1284)
    #dbg_value(i32 0, !1277, !DIExpression(), !1284)
  store i32 0, ptr %37, align 4, !dbg !1353, !DIAssignID !1356
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1356, ptr %37, !DIExpression(), !1284)
  store i32 32, ptr %38, align 4, !dbg !1357, !DIAssignID !1358
    #dbg_assign(i32 32, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1358, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1359, !DIAssignID !1360
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1360, ptr %2, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1361, !DIAssignID !1362
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1362, ptr %39, !DIExpression(), !1284)
  %50 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.17, i32 noundef 1) #4, !dbg !1363
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.18, ptr noundef nonnull %1) #4, !dbg !1364
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1365
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.19, ptr noundef nonnull %1) #4, !dbg !1366
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1367
    #dbg_value(i32 1, !1277, !DIExpression(), !1284)
  store i32 32, ptr %37, align 4, !dbg !1368, !DIAssignID !1356
    #dbg_assign(i32 32, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1356, ptr %37, !DIExpression(), !1284)
  store i32 64, ptr %38, align 4, !dbg !1369, !DIAssignID !1358
    #dbg_assign(i32 64, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1358, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1370, !DIAssignID !1360
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1360, ptr %2, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1371, !DIAssignID !1362
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1362, ptr %39, !DIExpression(), !1284)
  %51 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.17, i32 noundef 2) #4, !dbg !1363
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.18, ptr noundef nonnull %1) #4, !dbg !1364
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1365
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.19, ptr noundef nonnull %1) #4, !dbg !1366
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1367
    #dbg_value(i32 2, !1277, !DIExpression(), !1284)
  store i32 64, ptr %37, align 4, !dbg !1372, !DIAssignID !1356
    #dbg_assign(i32 64, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1356, ptr %37, !DIExpression(), !1284)
  store i32 96, ptr %38, align 4, !dbg !1373, !DIAssignID !1358
    #dbg_assign(i32 96, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1358, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1374, !DIAssignID !1360
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1360, ptr %2, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1375, !DIAssignID !1362
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1362, ptr %39, !DIExpression(), !1284)
  %52 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.17, i32 noundef 3) #4, !dbg !1363
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.18, ptr noundef nonnull %1) #4, !dbg !1364
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1365
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.19, ptr noundef nonnull %1) #4, !dbg !1366
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1367
    #dbg_value(i32 3, !1277, !DIExpression(), !1284)
  store i32 16, ptr %38, align 4, !dbg !1376, !DIAssignID !1377
    #dbg_assign(i32 16, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1377, ptr %38, !DIExpression(), !1284)
  store i32 64, ptr %39, align 4, !dbg !1378, !DIAssignID !1379
    #dbg_assign(i32 64, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1379, ptr %39, !DIExpression(), !1284)
  store i32 0, ptr %37, align 4, !dbg !1380, !DIAssignID !1381
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1381, ptr %37, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1382, !DIAssignID !1383
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1383, ptr %2, !DIExpression(), !1284)
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull @.str.20, ptr noundef nonnull %1) #4, !dbg !1384
  %53 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1385
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 352, !dbg !1386
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1387
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 356, !dbg !1388
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1389
  call void @FlashAnim_Sheet(ptr noundef %12, ptr noundef nonnull %1, ptr noundef %55, ptr noundef %57, ptr noundef nonnull %2, i32 noundef 1, i32 noundef 4, i32 noundef 4) #4, !dbg !1390
    #dbg_value(i32 0, !1277, !DIExpression(), !1284)
  store i32 0, ptr %37, align 4, !dbg !1391, !DIAssignID !1394
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1394, ptr %37, !DIExpression(), !1284)
  store i32 32, ptr %38, align 4, !dbg !1395, !DIAssignID !1396
    #dbg_assign(i32 32, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1396, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1397, !DIAssignID !1398
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1398, ptr %2, !DIExpression(), !1284)
  store i32 256, ptr %39, align 4, !dbg !1399, !DIAssignID !1400
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1400, ptr %39, !DIExpression(), !1284)
  %58 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 1) #4, !dbg !1401
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.22, ptr noundef nonnull %1) #4, !dbg !1402
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1403
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #4, !dbg !1404
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1405
    #dbg_value(i32 1, !1277, !DIExpression(), !1284)
  store i32 32, ptr %37, align 4, !dbg !1406, !DIAssignID !1394
    #dbg_assign(i32 32, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1394, ptr %37, !DIExpression(), !1284)
  store i32 64, ptr %38, align 4, !dbg !1407, !DIAssignID !1396
    #dbg_assign(i32 64, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1396, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1408, !DIAssignID !1398
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1398, ptr %2, !DIExpression(), !1284)
  store i32 256, ptr %39, align 4, !dbg !1409, !DIAssignID !1400
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1400, ptr %39, !DIExpression(), !1284)
  %59 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 2) #4, !dbg !1401
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.22, ptr noundef nonnull %1) #4, !dbg !1402
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1403
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #4, !dbg !1404
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1405
    #dbg_value(i32 2, !1277, !DIExpression(), !1284)
  store i32 64, ptr %37, align 4, !dbg !1410, !DIAssignID !1394
    #dbg_assign(i32 64, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1394, ptr %37, !DIExpression(), !1284)
  store i32 96, ptr %38, align 4, !dbg !1411, !DIAssignID !1396
    #dbg_assign(i32 96, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1396, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1412, !DIAssignID !1398
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1398, ptr %2, !DIExpression(), !1284)
  store i32 256, ptr %39, align 4, !dbg !1413, !DIAssignID !1400
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1400, ptr %39, !DIExpression(), !1284)
  %60 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 3) #4, !dbg !1401
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.22, ptr noundef nonnull %1) #4, !dbg !1402
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1403
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.23, ptr noundef nonnull %1) #4, !dbg !1404
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1405
    #dbg_value(i32 3, !1277, !DIExpression(), !1284)
  br label %61, !dbg !1414

61:                                               ; preds = %36, %61
  %62 = phi i32 [ %65, %61 ], [ 0, %36 ]
    #dbg_value(i32 %62, !1277, !DIExpression(), !1284)
  %63 = shl nuw nsw i32 %62, 5, !dbg !1415
  store i32 %63, ptr %37, align 4, !dbg !1418, !DIAssignID !1419
    #dbg_assign(i32 %63, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1419, ptr %37, !DIExpression(), !1284)
  %64 = add nuw nsw i32 %63, 32, !dbg !1420
  store i32 %64, ptr %38, align 4, !dbg !1421, !DIAssignID !1422
    #dbg_assign(i32 %64, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1422, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1423, !DIAssignID !1424
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1424, ptr %2, !DIExpression(), !1284)
  store i32 256, ptr %39, align 4, !dbg !1425, !DIAssignID !1426
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1426, ptr %39, !DIExpression(), !1284)
  %65 = add nuw nsw i32 %62, 1, !dbg !1427
  %66 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.24, i32 noundef %65) #4, !dbg !1428
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.25, ptr noundef nonnull %1) #4, !dbg !1429
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1430
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.26, ptr noundef nonnull %1) #4, !dbg !1431
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1432
    #dbg_value(i32 %65, !1277, !DIExpression(), !1284)
  %67 = icmp eq i32 %65, 6, !dbg !1433
  br i1 %67, label %68, label %61, !dbg !1434, !llvm.loop !1435

68:                                               ; preds = %61, %98
  %69 = phi i32 [ %99, %98 ], [ 0, %61 ]
    #dbg_value(i32 %69, !1277, !DIExpression(), !1284)
  %70 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1437
  switch i32 %69, label %87 [
    i32 0, label %88
    i32 1, label %88
    i32 2, label %88
    i32 3, label %71
    i32 4, label %100
  ], !dbg !1441

71:                                               ; preds = %68
    #dbg_value(i32 0, !1278, !DIExpression(), !1284)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 3136, !dbg !1442
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1442
  %74 = shl nsw i32 %73, 5, !dbg !1445
  store i32 %74, ptr %37, align 4, !dbg !1446, !DIAssignID !1447
    #dbg_assign(i32 %74, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1447, ptr %37, !DIExpression(), !1284)
  %75 = add nsw i32 %74, 32, !dbg !1448
  store i32 %75, ptr %38, align 4, !dbg !1449, !DIAssignID !1450
    #dbg_assign(i32 %75, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1450, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1451, !DIAssignID !1452
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1452, ptr %2, !DIExpression(), !1284)
  store i32 128, ptr %39, align 4, !dbg !1453, !DIAssignID !1454
    #dbg_assign(i32 128, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1454, ptr %39, !DIExpression(), !1284)
  %76 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.29, i32 noundef 4) #4, !dbg !1455
  %77 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.31, i32 noundef 4) #4, !dbg !1456
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #4, !dbg !1457
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1458
  %78 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.33, i32 noundef 4) #4, !dbg !1459
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #4, !dbg !1460
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1461
    #dbg_value(i32 1, !1278, !DIExpression(), !1284)
  %79 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1462
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 3140, !dbg !1442
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1442
  %82 = shl nsw i32 %81, 5, !dbg !1463
  store i32 %82, ptr %37, align 4, !dbg !1464, !DIAssignID !1447
    #dbg_assign(i32 %82, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1447, ptr %37, !DIExpression(), !1284)
  %83 = add nsw i32 %82, 32, !dbg !1465
  store i32 %83, ptr %38, align 4, !dbg !1466, !DIAssignID !1450
    #dbg_assign(i32 %83, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1450, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1467, !DIAssignID !1452
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1452, ptr %2, !DIExpression(), !1284)
  store i32 128, ptr %39, align 4, !dbg !1468, !DIAssignID !1454
    #dbg_assign(i32 128, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1454, ptr %39, !DIExpression(), !1284)
  %84 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.28, i32 noundef 4) #4, !dbg !1455
  %85 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.30, i32 noundef 4) #4, !dbg !1456
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #4, !dbg !1457
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1458
  %86 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.32, i32 noundef 4) #4, !dbg !1459
    #dbg_value(i32 2, !1278, !DIExpression(), !1284)
  br label %98, !dbg !1469

87:                                               ; preds = %68
  unreachable

88:                                               ; preds = %68, %68, %68
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 3124, !dbg !1470
  %90 = getelementptr inbounds nuw i32, ptr addrspace(271) %89, i32 %69, !dbg !1471
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1471
  %92 = shl nsw i32 %91, 5, !dbg !1472
  store i32 %92, ptr %37, align 4, !dbg !1473, !DIAssignID !1474
    #dbg_assign(i32 %92, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1474, ptr %37, !DIExpression(), !1284)
  %93 = add nsw i32 %92, 32, !dbg !1475
  store i32 %93, ptr %38, align 4, !dbg !1476, !DIAssignID !1477
    #dbg_assign(i32 %93, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1477, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1478, !DIAssignID !1479
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1479, ptr %2, !DIExpression(), !1284)
  store i32 256, ptr %39, align 4, !dbg !1480, !DIAssignID !1481
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1481, ptr %39, !DIExpression(), !1284)
  %94 = add nuw nsw i32 %69, 1, !dbg !1482
  %95 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.27, i32 noundef %94) #4, !dbg !1483
  %96 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.1, i32 noundef %94) #4, !dbg !1484
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #4, !dbg !1485
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1486
  %97 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.2, i32 noundef %94) #4, !dbg !1487
  br label %98, !dbg !1488

98:                                               ; preds = %71, %88
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #4, !dbg !1437
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1437
  %99 = add nuw nsw i32 %69, 1, !dbg !1469
    #dbg_value(i32 %99, !1277, !DIExpression(), !1284)
    #dbg_value(i32 poison, !1279, !DIExpression(), !1284)
  br label %68, !dbg !1489

100:                                              ; preds = %68
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 3144, !dbg !1490
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !1490
  %103 = shl nsw i32 %102, 5, !dbg !1491
  store i32 %103, ptr %37, align 4, !dbg !1492, !DIAssignID !1493
    #dbg_assign(i32 %103, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1493, ptr %37, !DIExpression(), !1284)
  %104 = add nsw i32 %103, 32, !dbg !1494
  store i32 %104, ptr %38, align 4, !dbg !1495, !DIAssignID !1496
    #dbg_assign(i32 %104, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1496, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1497, !DIAssignID !1498
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1498, ptr %2, !DIExpression(), !1284)
  store i32 256, ptr %39, align 4, !dbg !1499, !DIAssignID !1500
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1500, ptr %39, !DIExpression(), !1284)
  %105 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.27, i32 noundef 5) #4, !dbg !1501
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #4, !dbg !1502
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1503
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef nonnull %3, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #4, !dbg !1504
  call void @Flash_ClipSetUv(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2) #4, !dbg !1505
    #dbg_value(i32 poison, !1279, !DIExpression(), !1284)
    #dbg_value(i32 0, !1277, !DIExpression(), !1284)
  %106 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1506
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 288, !dbg !1506
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !1506
  %109 = icmp eq i32 %108, 0, !dbg !1509
  %110 = zext i1 %109 to i32, !dbg !1509
  call void @DuelMenu_ShowValues(i32 noundef 0, i32 noundef %110) #6, !dbg !1510
    #dbg_value(i32 1, !1277, !DIExpression(), !1284)
  %111 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1506
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 288, !dbg !1506
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !1506
  %114 = icmp eq i32 %113, 1, !dbg !1509
  %115 = zext i1 %114 to i32, !dbg !1509
  call void @DuelMenu_ShowValues(i32 noundef 1, i32 noundef %115) #6, !dbg !1510
    #dbg_value(i32 2, !1277, !DIExpression(), !1284)
  %116 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1506
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 288, !dbg !1506
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !1506
  %119 = icmp eq i32 %118, 2, !dbg !1509
  %120 = zext i1 %119 to i32, !dbg !1509
  call void @DuelMenu_ShowValues(i32 noundef 2, i32 noundef %120) #6, !dbg !1510
    #dbg_value(i32 3, !1277, !DIExpression(), !1284)
  %121 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1506
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 288, !dbg !1506
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !1506
  %124 = icmp eq i32 %123, 3, !dbg !1509
  %125 = zext i1 %124 to i32, !dbg !1509
  call void @DuelMenu_ShowValues(i32 noundef 3, i32 noundef %125) #6, !dbg !1510
    #dbg_value(i32 4, !1277, !DIExpression(), !1284)
  %126 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1506
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 288, !dbg !1506
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !1506
  %129 = icmp eq i32 %128, 4, !dbg !1509
  %130 = zext i1 %129 to i32, !dbg !1509
  call void @DuelMenu_ShowValues(i32 noundef 4, i32 noundef %130) #6, !dbg !1510
    #dbg_value(i32 5, !1277, !DIExpression(), !1284)
  store i32 0, ptr %37, align 4, !dbg !1511, !DIAssignID !1512
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1512, ptr %37, !DIExpression(), !1284)
  store i32 256, ptr %38, align 4, !dbg !1513, !DIAssignID !1514
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1514, ptr %38, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1515, !DIAssignID !1516
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1516, ptr %2, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1517, !DIAssignID !1518
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1518, ptr %39, !DIExpression(), !1284)
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull @.str.34, ptr noundef nonnull %1) #4, !dbg !1519
  %131 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1520
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 384, !dbg !1521
  %133 = addrspacecast ptr addrspace(271) %132 to ptr, !dbg !1522
  call void @FlashAnim_Scroll(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %133, ptr noundef null, float noundef 0xBFD2345660000000, float noundef 0.000000e+00) #4, !dbg !1523
    #dbg_assign(i1 poison, !1281, !DIExpression(), !1524, ptr poison, !DIExpression(), !1525)
  store i32 256, ptr %38, align 4, !dbg !1526, !DIAssignID !1527
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1527, ptr %38, !DIExpression(), !1284)
  store i32 512, ptr %39, align 4, !dbg !1528, !DIAssignID !1529
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1529, ptr %39, !DIExpression(), !1284)
  store i32 0, ptr %37, align 4, !dbg !1530, !DIAssignID !1531
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1531, ptr %37, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1532, !DIAssignID !1533
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1533, ptr %2, !DIExpression(), !1284)
    #dbg_value(i64 0, !1277, !DIExpression(), !1284)
  %134 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.35, i32 noundef 1) #4, !dbg !1534
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #4, !dbg !1537
  %135 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1538
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 360, !dbg !1539
  %137 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !1540
  call void @FlashAnim_Scroll(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %137, ptr noundef null, float noundef 0xBFF3813800000000, float noundef 0.000000e+00) #4, !dbg !1541
    #dbg_value(i64 1, !1277, !DIExpression(), !1284)
  %138 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.35, i32 noundef 2) #4, !dbg !1534
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #4, !dbg !1537
  %139 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1538
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 364, !dbg !1538
  %141 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !1540
  call void @FlashAnim_Scroll(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %141, ptr noundef null, float noundef 0x3FF6C16C00000000, float noundef 0.000000e+00) #4, !dbg !1541
    #dbg_value(i64 2, !1277, !DIExpression(), !1284)
  store i32 512, ptr %38, align 4, !dbg !1542, !DIAssignID !1543
    #dbg_assign(i32 512, !1273, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1543, ptr %38, !DIExpression(), !1284)
  store i32 256, ptr %39, align 4, !dbg !1544, !DIAssignID !1545
    #dbg_assign(i32 256, !1273, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1545, ptr %39, !DIExpression(), !1284)
  store i32 0, ptr %37, align 4, !dbg !1546, !DIAssignID !1547
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1547, ptr %37, !DIExpression(), !1284)
  store i32 0, ptr %2, align 4, !dbg !1548, !DIAssignID !1549
    #dbg_assign(i32 0, !1273, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1549, ptr %2, !DIExpression(), !1284)
  %142 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.35, i32 noundef 3) #4, !dbg !1550
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #4, !dbg !1553
  %143 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1554
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 368, !dbg !1554
  %145 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !1555
  call void @FlashAnim_Scroll(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %145, float noundef 0.000000e+00, float noundef 0x3FF6C16C00000000) #4, !dbg !1556
    #dbg_value(i64 3, !1277, !DIExpression(), !1284)
  %146 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.35, i32 noundef 4) #4, !dbg !1550
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #4, !dbg !1553
  %147 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1554
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 372, !dbg !1554
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !1555
  call void @FlashAnim_Scroll(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %149, float noundef 0.000000e+00, float noundef 0x3FFB4E81A0000000) #4, !dbg !1556
    #dbg_value(i64 4, !1277, !DIExpression(), !1284)
  %150 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.35, i32 noundef 5) #4, !dbg !1550
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #4, !dbg !1553
  %151 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1554
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 376, !dbg !1554
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !1555
  call void @FlashAnim_Scroll(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %153, float noundef 0.000000e+00, float noundef 0x3FF6C16C00000000) #4, !dbg !1556
    #dbg_value(i64 5, !1277, !DIExpression(), !1284)
  %154 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.35, i32 noundef 6) #4, !dbg !1550
  call void @Flash_FindLabel(ptr noundef %12, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %1) #4, !dbg !1553
  %155 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1554
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 380, !dbg !1554
  %157 = addrspacecast ptr addrspace(271) %156 to ptr, !dbg !1555
  call void @FlashAnim_Scroll(ptr noundef %12, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %157, float noundef 0.000000e+00, float noundef 0x3FF6C16C00000000) #4, !dbg !1556
    #dbg_value(i32 poison, !1277, !DIExpression(), !1284)
  %158 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1557
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 20, !dbg !1560
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !1561
  call void @Flash_Draw(ptr noundef %160) #4, !dbg !1562
  call void @IconWin_Draw() #4, !dbg !1563
  %161 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1564
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 300, !dbg !1565
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !1565
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %163) #4, !dbg !1566
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1567
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1567
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1567
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1567
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !1567
  ret void, !dbg !1568
}

; Function Attrs: noimplicitfloat
declare !dbg !1569 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1572 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1575 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1576 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1579 dso_local void @Flash_ClipSetColor(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1582 dso_local void @FlashAnim_Sheet(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1585 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1589 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1590 dso_local void @IconWin_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1591 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_ClipGoto(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1594 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !1604
    #dbg_assign(i1 poison, !1600, !DIExpression(), !1604, ptr %3, !DIExpression(), !1605)
  %4 = alloca [64 x i8], align 16, !DIAssignID !1606
    #dbg_assign(i1 poison, !1601, !DIExpression(), !1606, ptr %4, !DIExpression(), !1605)
    #dbg_value(i32 %0, !1598, !DIExpression(), !1605)
    #dbg_value(ptr %1, !1599, !DIExpression(), !1605)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1607
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1608
  %5 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1609
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1610
    #dbg_value(ptr addrspace(271) %6, !1602, !DIExpression(), !1605)
  switch i32 %0, label %60 [
    i32 0, label %7
    i32 1, label %12
    i32 2, label %17
    i32 3, label %22
    i32 4, label %41
  ], !dbg !1611

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 272, !dbg !1612
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1614
  %10 = add nsw i32 %9, 1, !dbg !1615
  %11 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.14, i32 noundef %10) #4, !dbg !1616
  br label %60, !dbg !1617

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 276, !dbg !1618
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1618
  %15 = add nsw i32 %14, 1, !dbg !1619
  %16 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.17, i32 noundef %15) #4, !dbg !1620
  br label %60, !dbg !1621

17:                                               ; preds = %2
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 280, !dbg !1622
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1622
  %20 = add nsw i32 %19, 1, !dbg !1623
  %21 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.21, i32 noundef %20) #4, !dbg !1624
  br label %60, !dbg !1625

22:                                               ; preds = %2
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 284, !dbg !1626
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1626
  %25 = add nsw i32 %24, 1, !dbg !1627
  %26 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.24, i32 noundef %25) #4, !dbg !1628
  %27 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1629
  call void @Flash_FindLabel(ptr noundef %27, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #4, !dbg !1630
  call void @Flash_ClipGotoLabel(ptr noundef %27, ptr noundef nonnull %3, ptr noundef %1) #4, !dbg !1631
  %28 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1632
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 284, !dbg !1632
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1633
  switch i32 %30, label %38 [
    i32 3, label %31
    i32 5, label %62
  ], !dbg !1634

31:                                               ; preds = %22
    #dbg_value(i32 0, !1603, !DIExpression(), !1605)
  %32 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.29, i32 noundef 4) #4, !dbg !1635
  call void @Flash_FindLabel(ptr noundef %27, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #4, !dbg !1639
  call void @Flash_ClipGotoLabel(ptr noundef %27, ptr noundef nonnull %3, ptr noundef %1) #4, !dbg !1640
    #dbg_value(i32 1, !1603, !DIExpression(), !1605)
  %33 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1641
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 284, !dbg !1641
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1641
  %36 = add nsw i32 %35, 1, !dbg !1642
  %37 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.28, i32 noundef %36) #4, !dbg !1635
    #dbg_value(i32 2, !1603, !DIExpression(), !1605)
  br label %60, !dbg !1643

38:                                               ; preds = %22
  %39 = add nsw i32 %30, 1, !dbg !1644
  %40 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.27, i32 noundef %39) #4, !dbg !1645
  br label %60, !dbg !1646

41:                                               ; preds = %2
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 288, !dbg !1647
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1648
  switch i32 %43, label %54 [
    i32 3, label %44
    i32 5, label %60
  ], !dbg !1649

44:                                               ; preds = %41
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !1650
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1650
  %47 = icmp eq i32 %46, 0, !dbg !1652
  %48 = select i1 %47, ptr @.str.5, ptr @.str.4, !dbg !1652
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 316, !dbg !1653
  %50 = getelementptr inbounds i32, ptr addrspace(271) %49, i32 %46, !dbg !1654
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1654
  %52 = add nsw i32 %51, 1, !dbg !1655
  %53 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull %48, i32 noundef 4, i32 noundef %52) #4, !dbg !1656
  br label %60, !dbg !1657

54:                                               ; preds = %41
  %55 = add nsw i32 %43, 1, !dbg !1658
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 316, !dbg !1659
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1660
  %58 = add nsw i32 %57, 1, !dbg !1661
  %59 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str, i32 noundef %55, i32 noundef %58) #4, !dbg !1662
  br label %60, !dbg !1663

60:                                               ; preds = %7, %12, %17, %2, %54, %41, %44, %38, %31
  %61 = addrspacecast ptr addrspace(271) %6 to ptr
  call void @Flash_FindLabel(ptr noundef %61, ptr noundef null, ptr noundef nonnull %4, ptr noundef nonnull %3) #4, !dbg !1605
  call void @Flash_ClipGotoLabel(ptr noundef %61, ptr noundef nonnull %3, ptr noundef %1) #4, !dbg !1605
  br label %62, !dbg !1643

62:                                               ; preds = %60, %22
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1643
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1643
  ret void, !dbg !1664
}

; Function Attrs: noimplicitfloat
declare !dbg !1665 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_Update() local_unnamed_addr #0 !dbg !1668 {
  %1 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1671
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 268, !dbg !1673
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1673
  %4 = and i32 %3, 16, !dbg !1674
  %5 = icmp eq i32 %4, 0, !dbg !1675
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 832), align 16, !dbg !1676
  %7 = icmp eq i32 %6, 255, !dbg !1676
  br i1 %5, label %11, label %8, !dbg !1677

8:                                                ; preds = %0
  br i1 %7, label %16, label %9, !dbg !1678

9:                                                ; preds = %8
  %10 = and i32 %3, -17, !dbg !1681
  br label %14, !dbg !1683

11:                                               ; preds = %0
  br i1 %7, label %12, label %16, !dbg !1684

12:                                               ; preds = %11
  %13 = or disjoint i32 %3, 16, !dbg !1687
  br label %14, !dbg !1689

14:                                               ; preds = %9, %12
  %15 = phi i32 [ %13, %12 ], [ %10, %9 ]
  store i32 %15, ptr addrspace(271) %2, align 4, !dbg !1676
  br label %16, !dbg !1690

16:                                               ; preds = %14, %11, %8
  %17 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1690
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 268, !dbg !1692
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1692
  %20 = and i32 %19, 8, !dbg !1693
  %21 = icmp eq i32 %20, 0, !dbg !1694
  br i1 %21, label %44, label %22, !dbg !1695

22:                                               ; preds = %16
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 300, !dbg !1696
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1696
  %25 = icmp eq i32 %24, 0, !dbg !1697
  br i1 %25, label %26, label %44, !dbg !1698

26:                                               ; preds = %22
  %27 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !1699
  %28 = icmp eq i32 %27, 5, !dbg !1702
  %29 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1703
  br i1 %28, label %30, label %44, !dbg !1706

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 332, !dbg !1707
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !1709
  %32 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1710
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 272, !dbg !1711
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1710
  %35 = add nsw i32 %34, 1, !dbg !1712
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 300, !dbg !1713
  store i32 %35, ptr addrspace(271) %36, align 4, !dbg !1714
  %37 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1715
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !1716
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !1716
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !1715
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 300, !dbg !1717
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1717
  tail call void @Voice_PlayWithSubtitle(ptr noundef %40, i32 noundef 34247, i32 noundef %42) #4, !dbg !1718
  %43 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1703
  br label %44, !dbg !1719

44:                                               ; preds = %16, %22, %30, %26
  %45 = phi ptr addrspace(271) [ %17, %16 ], [ %17, %22 ], [ %43, %30 ], [ %29, %26 ], !dbg !1703
    #dbg_value(i32 0, !1670, !DIExpression(), !1720)
    #dbg_value(i32 poison, !1670, !DIExpression(), !1720)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 20, !dbg !1721
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1722
  tail call void @Flash_Advance(ptr noundef %47) #4, !dbg !1723
    #dbg_value(i32 poison, !1670, !DIExpression(), !1720)
  ret void, !dbg !1724
}

; Function Attrs: noimplicitfloat
declare !dbg !1725 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1728 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !1729 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1764
    #dbg_assign(i1 poison, !1600, !DIExpression(), !1764, ptr %2, !DIExpression(), !1765)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1769
  %4 = alloca [64 x i8], align 16, !DIAssignID !1770
    #dbg_assign(i1 poison, !1734, !DIExpression(), !1770, ptr %4, !DIExpression(), !1771)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1772
    #dbg_assign(i1 poison, !1742, !DIExpression(), !1772, ptr %5, !DIExpression(), !1773)
  %6 = alloca [64 x i8], align 16, !DIAssignID !1774
    #dbg_assign(i1 poison, !1744, !DIExpression(), !1774, ptr %6, !DIExpression(), !1775)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1776
    #dbg_assign(i1 poison, !1749, !DIExpression(), !1776, ptr %7, !DIExpression(), !1777)
  %8 = alloca [64 x i8], align 16, !DIAssignID !1778
    #dbg_assign(i1 poison, !1752, !DIExpression(), !1778, ptr %8, !DIExpression(), !1779)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1780
    #dbg_assign(i1 poison, !1758, !DIExpression(), !1780, ptr %9, !DIExpression(), !1781)
    #dbg_value(ptr %0, !1733, !DIExpression(), !1782)
  %10 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1783
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 28, !dbg !1785
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1785
  %13 = and i32 %12, 2, !dbg !1786
  %14 = icmp eq i32 %13, 0, !dbg !1787
  br i1 %14, label %851, label %15, !dbg !1788

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 268, !dbg !1789
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1789
  %18 = and i32 %17, 4, !dbg !1790
  %19 = icmp eq i32 %18, 0, !dbg !1791
  br i1 %19, label %20, label %32, !dbg !1792

20:                                               ; preds = %15
    #dbg_assign(i1 poison, !1601, !DIExpression(), !1769, ptr %3, !DIExpression(), !1765)
    #dbg_value(i32 0, !1598, !DIExpression(), !1765)
    #dbg_value(ptr @.str.36, !1599, !DIExpression(), !1765)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1793
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1794
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1795
    #dbg_value(ptr addrspace(271) %21, !1602, !DIExpression(), !1765)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 272, !dbg !1796
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1797
  %24 = add nsw i32 %23, 1, !dbg !1798
  %25 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef %24) #4, !dbg !1799
  %26 = addrspacecast ptr addrspace(271) %21 to ptr
  call void @Flash_FindLabel(ptr noundef %26, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #4, !dbg !1765
  call void @Flash_ClipGotoLabel(ptr noundef %26, ptr noundef nonnull %2, ptr noundef nonnull @.str.36) #4, !dbg !1765
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1800
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1800
  %27 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1801
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 268, !dbg !1802
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1803
  %30 = or i32 %29, 4, !dbg !1804
  store i32 %30, ptr addrspace(271) %28, align 4, !dbg !1805
  %31 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1806
  br label %32, !dbg !1807

32:                                               ; preds = %20, %15
  %33 = phi ptr addrspace(271) [ %31, %20 ], [ %10, %15 ], !dbg !1806
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 296, !dbg !1808
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1809
  switch i32 %35, label %851 [
    i32 0, label %36
    i32 1, label %238
    i32 2, label %404
    i32 3, label %509
    i32 4, label %676
  ], !dbg !1810

36:                                               ; preds = %32
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1811
  %38 = and i32 %37, 8, !dbg !1812
  %39 = icmp eq i32 %38, 0, !dbg !1813
  br i1 %39, label %94, label %40, !dbg !1814

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !1815
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !1817
  %42 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1818
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 296, !dbg !1819
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1819
  call void @DuelMenu_ClipGoto(i32 noundef %44, ptr noundef nonnull @.str.37) #6, !dbg !1820
  %45 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1821
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 272, !dbg !1822
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 296, !dbg !1823
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1823
  %49 = getelementptr inbounds i32, ptr addrspace(271) %46, i32 %48, !dbg !1821
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1824
  %51 = add nsw i32 %50, -1, !dbg !1825
  store i32 %51, ptr addrspace(271) %49, align 4, !dbg !1826
  %52 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1827
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 268, !dbg !1829
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1829
  %55 = and i32 %54, 16, !dbg !1830
  %56 = icmp eq i32 %55, 0, !dbg !1831
  br i1 %56, label %66, label %57, !dbg !1832

57:                                               ; preds = %40
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 272, !dbg !1833
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 296, !dbg !1836
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1836
  %61 = getelementptr inbounds i32, ptr addrspace(271) %58, i32 %60, !dbg !1837
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1837
  %63 = icmp eq i32 %62, 1, !dbg !1838
  br i1 %63, label %64, label %66, !dbg !1839

64:                                               ; preds = %57
  store i32 0, ptr addrspace(271) %61, align 4, !dbg !1840
  %65 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1842
  br label %66, !dbg !1844

66:                                               ; preds = %57, %64, %40
  %67 = phi ptr addrspace(271) [ %52, %57 ], [ %65, %64 ], [ %52, %40 ], !dbg !1842
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 272, !dbg !1845
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 296, !dbg !1846
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1846
  %71 = getelementptr inbounds i32, ptr addrspace(271) %68, i32 %70, !dbg !1842
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1842
  %73 = icmp slt i32 %72, 0, !dbg !1847
  br i1 %73, label %74, label %78, !dbg !1848

74:                                               ; preds = %66
  store i32 3, ptr addrspace(271) %71, align 4, !dbg !1849
  %75 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1851
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 296
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1852
  br label %78, !dbg !1853

78:                                               ; preds = %74, %66
  %79 = phi i32 [ %77, %74 ], [ %70, %66 ], !dbg !1852
  call void @DuelMenu_ClipGoto(i32 noundef %79, ptr noundef nonnull @.str.36) #6, !dbg !1854
  %80 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1855
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 332, !dbg !1856
  store i32 0, ptr addrspace(271) %81, align 4, !dbg !1857
  %82 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1858
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 272, !dbg !1859
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1858
  %85 = add nsw i32 %84, 1, !dbg !1860
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 300, !dbg !1861
  store i32 %85, ptr addrspace(271) %86, align 4, !dbg !1862
  %87 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1863
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 12, !dbg !1864
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !1864
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1863
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 300, !dbg !1865
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !1865
  call void @Voice_PlayWithSubtitle(ptr noundef %90, i32 noundef 34247, i32 noundef %92) #4, !dbg !1866
  %93 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !1867
  br label %851, !dbg !1868

94:                                               ; preds = %36
  %95 = and i32 %37, 4, !dbg !1869
  %96 = icmp eq i32 %95, 0, !dbg !1870
  br i1 %96, label %151, label %97, !dbg !1871

97:                                               ; preds = %94
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !1872
  store i32 0, ptr addrspace(271) %98, align 4, !dbg !1874
  %99 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1875
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 296, !dbg !1876
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1876
  call void @DuelMenu_ClipGoto(i32 noundef %101, ptr noundef nonnull @.str.37) #6, !dbg !1877
  %102 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1878
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 272, !dbg !1879
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 296, !dbg !1880
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1880
  %106 = getelementptr inbounds i32, ptr addrspace(271) %103, i32 %105, !dbg !1878
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !1881
  %108 = add nsw i32 %107, 1, !dbg !1882
  store i32 %108, ptr addrspace(271) %106, align 4, !dbg !1883
  %109 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1884
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 268, !dbg !1886
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !1886
  %112 = and i32 %111, 16, !dbg !1887
  %113 = icmp eq i32 %112, 0, !dbg !1888
  br i1 %113, label %123, label %114, !dbg !1889

114:                                              ; preds = %97
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 272, !dbg !1890
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 296, !dbg !1893
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1893
  %118 = getelementptr inbounds i32, ptr addrspace(271) %115, i32 %117, !dbg !1894
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1894
  %120 = icmp eq i32 %119, 1, !dbg !1895
  br i1 %120, label %121, label %123, !dbg !1896

121:                                              ; preds = %114
  store i32 2, ptr addrspace(271) %118, align 4, !dbg !1897
  %122 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1899
  br label %123, !dbg !1901

123:                                              ; preds = %114, %121, %97
  %124 = phi ptr addrspace(271) [ %109, %114 ], [ %122, %121 ], [ %109, %97 ], !dbg !1899
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 272, !dbg !1902
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 296, !dbg !1903
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !1903
  %128 = getelementptr inbounds i32, ptr addrspace(271) %125, i32 %127, !dbg !1899
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1899
  %130 = icmp sgt i32 %129, 3, !dbg !1904
  br i1 %130, label %131, label %135, !dbg !1905

131:                                              ; preds = %123
  store i32 0, ptr addrspace(271) %128, align 4, !dbg !1906
  %132 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1908
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 296
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !1909
  br label %135, !dbg !1910

135:                                              ; preds = %131, %123
  %136 = phi i32 [ %134, %131 ], [ %127, %123 ], !dbg !1909
  call void @DuelMenu_ClipGoto(i32 noundef %136, ptr noundef nonnull @.str.36) #6, !dbg !1911
  %137 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1912
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 332, !dbg !1913
  store i32 0, ptr addrspace(271) %138, align 4, !dbg !1914
  %139 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1915
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 272, !dbg !1916
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1915
  %142 = add nsw i32 %141, 1, !dbg !1917
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 300, !dbg !1918
  store i32 %142, ptr addrspace(271) %143, align 4, !dbg !1919
  %144 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1920
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 12, !dbg !1921
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 4, !dbg !1921
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !1920
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 300, !dbg !1922
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1922
  call void @Voice_PlayWithSubtitle(ptr noundef %147, i32 noundef 34247, i32 noundef %149) #4, !dbg !1923
  %150 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !1924
  br label %851, !dbg !1925

151:                                              ; preds = %94
  %152 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1926
  %153 = and i32 %152, 512, !dbg !1927
  %154 = icmp eq i32 %153, 0, !dbg !1928
  br i1 %154, label %228, label %155, !dbg !1929

155:                                              ; preds = %151
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !1930
  store i32 0, ptr addrspace(271) %156, align 4, !dbg !1931
  %157 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1932
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 272, !dbg !1933
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 296, !dbg !1934
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !1934
  %161 = getelementptr inbounds i32, ptr addrspace(271) %158, i32 %160, !dbg !1932
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !1935
  switch i32 %162, label %197 [
    i32 3, label %163
    i32 1, label %190
  ], !dbg !1936

163:                                              ; preds = %155
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1937
  call void @DuelMenu_ClipGoto(i32 noundef %160, ptr noundef nonnull @.str.38) #6, !dbg !1938
  %164 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1939
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 272, !dbg !1940
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 296, !dbg !1941
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !1941
  %168 = getelementptr inbounds i32, ptr addrspace(271) %165, i32 %167, !dbg !1939
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !1939
  %170 = add nsw i32 %169, 1, !dbg !1942
  %171 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.39, i32 noundef %170) #4, !dbg !1943
  %172 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1944
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 20, !dbg !1945
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !1946
  call void @Flash_GotoLabel(ptr noundef %174, ptr noundef nonnull %4, i32 noundef 1) #4, !dbg !1947
  %175 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1948
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 296, !dbg !1949
  store i32 3, ptr addrspace(271) %176, align 4, !dbg !1950
  call void @IconWin_Close() #4, !dbg !1951
  %177 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1952
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !1953
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1953
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !1952
  call void @MsgWin_SetText(ptr noundef %180) #4, !dbg !1954
  %181 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1955
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 284, !dbg !1955
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !1955
  %184 = add nsw i32 %183, 5, !dbg !1956
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 300, !dbg !1957
  store i32 %184, ptr addrspace(271) %185, align 4, !dbg !1958
  call void @Voice_StopWithLip() #4, !dbg !1959
  %186 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1960
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 296, !dbg !1961
  %188 = load i32, ptr addrspace(271) %187, align 4, !dbg !1961
  call void @DuelMenu_ClipGoto(i32 noundef %188, ptr noundef nonnull @.str.36) #6, !dbg !1962
  %189 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !1963
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1964
  br label %851

190:                                              ; preds = %155
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 268, !dbg !1965
  %192 = load i32, ptr addrspace(271) %191, align 4, !dbg !1965
  %193 = and i32 %192, 16, !dbg !1967
  %194 = icmp eq i32 %193, 0, !dbg !1968
  br i1 %194, label %197, label %195, !dbg !1969

195:                                              ; preds = %190
  %196 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 7) #4, !dbg !1970
  br label %851, !dbg !1972

197:                                              ; preds = %190, %155
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1973
  call void @DuelMenu_ClipGoto(i32 noundef %160, ptr noundef nonnull @.str.38) #6, !dbg !1974
  %198 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1975
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 272, !dbg !1976
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 296, !dbg !1977
  %201 = load i32, ptr addrspace(271) %200, align 4, !dbg !1977
  %202 = getelementptr inbounds i32, ptr addrspace(271) %199, i32 %201, !dbg !1975
  %203 = load i32, ptr addrspace(271) %202, align 4, !dbg !1975
  %204 = add nsw i32 %203, 1, !dbg !1978
  %205 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.39, i32 noundef %204) #4, !dbg !1979
  %206 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1980
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 20, !dbg !1981
  %208 = addrspacecast ptr addrspace(271) %207 to ptr, !dbg !1982
  call void @Flash_GotoLabel(ptr noundef %208, ptr noundef nonnull %5, i32 noundef 1) #4, !dbg !1983
  %209 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1984
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 296, !dbg !1985
  store i32 1, ptr addrspace(271) %210, align 4, !dbg !1986
  %211 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1987
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 332, !dbg !1988
  store i32 0, ptr addrspace(271) %212, align 4, !dbg !1989
  %213 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1990
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 276, !dbg !1990
  %215 = load i32, ptr addrspace(271) %214, align 4, !dbg !1990
  %216 = add nsw i32 %215, 5, !dbg !1991
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 300, !dbg !1992
  store i32 %216, ptr addrspace(271) %217, align 4, !dbg !1993
  %218 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1994
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 12, !dbg !1995
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !1995
  %221 = addrspacecast ptr addrspace(271) %220 to ptr, !dbg !1994
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 300, !dbg !1996
  %223 = load i32, ptr addrspace(271) %222, align 4, !dbg !1996
  call void @Voice_PlayWithSubtitle(ptr noundef %221, i32 noundef 34247, i32 noundef %223) #4, !dbg !1997
  %224 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !1998
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 296, !dbg !1999
  %226 = load i32, ptr addrspace(271) %225, align 4, !dbg !1999
  call void @DuelMenu_ClipGoto(i32 noundef %226, ptr noundef nonnull @.str.36) #6, !dbg !2000
  %227 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !2001
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !2002
  br label %851

228:                                              ; preds = %151
  %229 = and i32 %152, 1024, !dbg !2003
  %230 = icmp eq i32 %229, 0, !dbg !2005
  br i1 %230, label %237, label %231, !dbg !2006

231:                                              ; preds = %228
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2007
  store i32 0, ptr addrspace(271) %232, align 4, !dbg !2009
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !2010
  store i32 0, ptr %0, align 4, !dbg !2011
  %233 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2012
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 20, !dbg !2013
  %235 = addrspacecast ptr addrspace(271) %234 to ptr, !dbg !2014
  call void @Flash_GotoLabel(ptr noundef %235, ptr noundef nonnull @.str.40, i32 noundef 1) #4, !dbg !2015
  %236 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #4, !dbg !2016
  br label %851, !dbg !2017

237:                                              ; preds = %228
  call void @DuelMenu_Idle() #6, !dbg !2018
  br label %851

238:                                              ; preds = %32
  %239 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2020
  %240 = and i32 %239, 8, !dbg !2021
  %241 = icmp eq i32 %240, 0, !dbg !2022
  br i1 %241, label %281, label %242, !dbg !2023

242:                                              ; preds = %238
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2024
  store i32 0, ptr addrspace(271) %243, align 4, !dbg !2026
  %244 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2027
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 296, !dbg !2028
  %246 = load i32, ptr addrspace(271) %245, align 4, !dbg !2028
  call void @DuelMenu_ClipGoto(i32 noundef %246, ptr noundef nonnull @.str.37) #6, !dbg !2029
  %247 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2030
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 272, !dbg !2031
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 296, !dbg !2032
  %250 = load i32, ptr addrspace(271) %249, align 4, !dbg !2032
  %251 = getelementptr inbounds i32, ptr addrspace(271) %248, i32 %250, !dbg !2030
  %252 = load i32, ptr addrspace(271) %251, align 4, !dbg !2033
  %253 = add nsw i32 %252, -1, !dbg !2034
  store i32 %253, ptr addrspace(271) %251, align 4, !dbg !2035
  %254 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2036
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 272, !dbg !2038
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 296, !dbg !2039
  %257 = load i32, ptr addrspace(271) %256, align 4, !dbg !2039
  %258 = getelementptr inbounds i32, ptr addrspace(271) %255, i32 %257, !dbg !2036
  %259 = load i32, ptr addrspace(271) %258, align 4, !dbg !2036
  %260 = icmp slt i32 %259, 0, !dbg !2040
  br i1 %260, label %261, label %265, !dbg !2041

261:                                              ; preds = %242
  store i32 2, ptr addrspace(271) %258, align 4, !dbg !2042
  %262 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2044
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 296
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !2045
  br label %265, !dbg !2046

265:                                              ; preds = %261, %242
  %266 = phi i32 [ %264, %261 ], [ %257, %242 ], !dbg !2045
  call void @DuelMenu_ClipGoto(i32 noundef %266, ptr noundef nonnull @.str.36) #6, !dbg !2047
  %267 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2048
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 332, !dbg !2049
  store i32 0, ptr addrspace(271) %268, align 4, !dbg !2050
  %269 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2051
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 276, !dbg !2051
  %271 = load i32, ptr addrspace(271) %270, align 4, !dbg !2051
  %272 = add nsw i32 %271, 5, !dbg !2052
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 300, !dbg !2053
  store i32 %272, ptr addrspace(271) %273, align 4, !dbg !2054
  %274 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2055
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 12, !dbg !2056
  %276 = load ptr addrspace(271), ptr addrspace(271) %275, align 4, !dbg !2056
  %277 = addrspacecast ptr addrspace(271) %276 to ptr, !dbg !2055
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 300, !dbg !2057
  %279 = load i32, ptr addrspace(271) %278, align 4, !dbg !2057
  call void @Voice_PlayWithSubtitle(ptr noundef %277, i32 noundef 34247, i32 noundef %279) #4, !dbg !2058
  %280 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2059
  br label %851, !dbg !2060

281:                                              ; preds = %238
  %282 = and i32 %239, 4, !dbg !2061
  %283 = icmp eq i32 %282, 0, !dbg !2062
  br i1 %283, label %323, label %284, !dbg !2063

284:                                              ; preds = %281
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2064
  store i32 0, ptr addrspace(271) %285, align 4, !dbg !2066
  %286 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2067
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 296, !dbg !2068
  %288 = load i32, ptr addrspace(271) %287, align 4, !dbg !2068
  call void @DuelMenu_ClipGoto(i32 noundef %288, ptr noundef nonnull @.str.37) #6, !dbg !2069
  %289 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2070
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 272, !dbg !2071
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 296, !dbg !2072
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !2072
  %293 = getelementptr inbounds i32, ptr addrspace(271) %290, i32 %292, !dbg !2070
  %294 = load i32, ptr addrspace(271) %293, align 4, !dbg !2073
  %295 = add nsw i32 %294, 1, !dbg !2074
  store i32 %295, ptr addrspace(271) %293, align 4, !dbg !2075
  %296 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2076
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 272, !dbg !2078
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 296, !dbg !2079
  %299 = load i32, ptr addrspace(271) %298, align 4, !dbg !2079
  %300 = getelementptr inbounds i32, ptr addrspace(271) %297, i32 %299, !dbg !2076
  %301 = load i32, ptr addrspace(271) %300, align 4, !dbg !2076
  %302 = icmp sgt i32 %301, 2, !dbg !2080
  br i1 %302, label %303, label %307, !dbg !2081

303:                                              ; preds = %284
  store i32 0, ptr addrspace(271) %300, align 4, !dbg !2082
  %304 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2084
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %304, i32 296
  %306 = load i32, ptr addrspace(271) %305, align 4, !dbg !2085
  br label %307, !dbg !2086

307:                                              ; preds = %303, %284
  %308 = phi i32 [ %306, %303 ], [ %299, %284 ], !dbg !2085
  call void @DuelMenu_ClipGoto(i32 noundef %308, ptr noundef nonnull @.str.36) #6, !dbg !2087
  %309 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2088
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 332, !dbg !2089
  store i32 0, ptr addrspace(271) %310, align 4, !dbg !2090
  %311 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2091
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 276, !dbg !2091
  %313 = load i32, ptr addrspace(271) %312, align 4, !dbg !2091
  %314 = add nsw i32 %313, 5, !dbg !2092
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 300, !dbg !2093
  store i32 %314, ptr addrspace(271) %315, align 4, !dbg !2094
  %316 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2095
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 12, !dbg !2096
  %318 = load ptr addrspace(271), ptr addrspace(271) %317, align 4, !dbg !2096
  %319 = addrspacecast ptr addrspace(271) %318 to ptr, !dbg !2095
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 300, !dbg !2097
  %321 = load i32, ptr addrspace(271) %320, align 4, !dbg !2097
  call void @Voice_PlayWithSubtitle(ptr noundef %319, i32 noundef 34247, i32 noundef %321) #4, !dbg !2098
  %322 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2099
  br label %851, !dbg !2100

323:                                              ; preds = %281
  %324 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2101
  %325 = and i32 %324, 512, !dbg !2102
  %326 = icmp eq i32 %325, 0, !dbg !2103
  br i1 %326, label %365, label %327, !dbg !2104

327:                                              ; preds = %323
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !2105
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2106
  store i32 0, ptr addrspace(271) %328, align 4, !dbg !2107
  %329 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2108
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 272, !dbg !2110
  %331 = load i32, ptr addrspace(271) %330, align 4, !dbg !2108
  %332 = icmp eq i32 %331, 1, !dbg !2111
  br i1 %332, label %333, label %338, !dbg !2112

333:                                              ; preds = %327
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 268, !dbg !2113
  %335 = load i32, ptr addrspace(271) %334, align 4, !dbg !2113
  %336 = and i32 %335, 16, !dbg !2114
  %337 = icmp eq i32 %336, 0, !dbg !2115
  br i1 %337, label %338, label %362, !dbg !2116

338:                                              ; preds = %333, %327
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 296, !dbg !2117
  %340 = load i32, ptr addrspace(271) %339, align 4, !dbg !2117
  call void @DuelMenu_ClipGoto(i32 noundef %340, ptr noundef nonnull @.str.38) #6, !dbg !2118
  %341 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2119
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 272, !dbg !2121
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 296, !dbg !2122
  %344 = load i32, ptr addrspace(271) %343, align 4, !dbg !2122
  %345 = getelementptr inbounds i32, ptr addrspace(271) %342, i32 %344, !dbg !2119
  %346 = load i32, ptr addrspace(271) %345, align 4, !dbg !2119
  %347 = icmp eq i32 %346, 2, !dbg !2123
  br i1 %347, label %348, label %360, !dbg !2124

348:                                              ; preds = %338
  store i32 2, ptr addrspace(271) %343, align 4, !dbg !2125
  %349 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2127
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 296, !dbg !2128
  %351 = load i32, ptr addrspace(271) %350, align 4, !dbg !2128
  call void @DuelMenu_ClipGoto(i32 noundef %351, ptr noundef nonnull @.str.36) #6, !dbg !2129
  %352 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2130
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 272, !dbg !2131
  %354 = load i32, ptr addrspace(271) %353, align 4, !dbg !2130
  %355 = add nsw i32 %354, 1, !dbg !2132
  %356 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %6, ptr noundef nonnull @.str.41, i32 noundef %355) #4, !dbg !2133
  %357 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2134
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 20, !dbg !2135
  %359 = addrspacecast ptr addrspace(271) %358 to ptr, !dbg !2136
  call void @Flash_GotoLabel(ptr noundef %359, ptr noundef nonnull %6, i32 noundef 1) #4, !dbg !2137
  br label %362, !dbg !2138

360:                                              ; preds = %338
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 328, !dbg !2139
  store i32 1, ptr addrspace(271) %361, align 4, !dbg !2141
  br label %362

362:                                              ; preds = %348, %360, %333
  %363 = phi i32 [ 7, %333 ], [ 1, %360 ], [ 1, %348 ]
  %364 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef %363) #4, !dbg !1775
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !2142
  br label %851

365:                                              ; preds = %323
  %366 = and i32 %324, 1024, !dbg !2143
  %367 = icmp eq i32 %366, 0, !dbg !2144
  br i1 %367, label %403, label %368, !dbg !2145

368:                                              ; preds = %365
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !2146
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2147
  store i32 0, ptr addrspace(271) %369, align 4, !dbg !2148
  %370 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2149
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 296, !dbg !2150
  %372 = load i32, ptr addrspace(271) %371, align 4, !dbg !2150
  call void @DuelMenu_ClipGoto(i32 noundef %372, ptr noundef nonnull @.str.37) #6, !dbg !2151
  %373 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2152
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 296, !dbg !2153
  store i32 0, ptr addrspace(271) %374, align 4, !dbg !2154
  %375 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2155
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %375, i32 296, !dbg !2156
  %377 = load i32, ptr addrspace(271) %376, align 4, !dbg !2156
  call void @DuelMenu_ClipGoto(i32 noundef %377, ptr noundef nonnull @.str.36) #6, !dbg !2157
  %378 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2158
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %378, i32 272, !dbg !2159
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %378, i32 296, !dbg !2160
  %381 = load i32, ptr addrspace(271) %380, align 4, !dbg !2160
  %382 = getelementptr inbounds i32, ptr addrspace(271) %379, i32 %381, !dbg !2158
  %383 = load i32, ptr addrspace(271) %382, align 4, !dbg !2158
  %384 = add nsw i32 %383, 1, !dbg !2161
  %385 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.42, i32 noundef %384) #4, !dbg !2162
  %386 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2163
  %387 = getelementptr inbounds nuw i8, ptr addrspace(271) %386, i32 20, !dbg !2164
  %388 = addrspacecast ptr addrspace(271) %387 to ptr, !dbg !2165
  call void @Flash_GotoLabel(ptr noundef %388, ptr noundef nonnull %7, i32 noundef 1) #4, !dbg !2166
  %389 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2167
  %390 = getelementptr inbounds nuw i8, ptr addrspace(271) %389, i32 332, !dbg !2168
  store i32 0, ptr addrspace(271) %390, align 4, !dbg !2169
  %391 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2170
  %392 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 272, !dbg !2171
  %393 = load i32, ptr addrspace(271) %392, align 4, !dbg !2170
  %394 = add nsw i32 %393, 1, !dbg !2172
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %391, i32 300, !dbg !2173
  store i32 %394, ptr addrspace(271) %395, align 4, !dbg !2174
  %396 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2175
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %396, i32 12, !dbg !2176
  %398 = load ptr addrspace(271), ptr addrspace(271) %397, align 4, !dbg !2176
  %399 = addrspacecast ptr addrspace(271) %398 to ptr, !dbg !2175
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %396, i32 300, !dbg !2177
  %401 = load i32, ptr addrspace(271) %400, align 4, !dbg !2177
  call void @Voice_PlayWithSubtitle(ptr noundef %399, i32 noundef 34247, i32 noundef %401) #4, !dbg !2178
  %402 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #4, !dbg !2179
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !2180
  br label %851, !dbg !2181

403:                                              ; preds = %365
  call void @DuelMenu_Idle() #6, !dbg !2182
  br label %851

404:                                              ; preds = %32
  %405 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2184
  %406 = and i32 %405, 8, !dbg !2185
  %407 = icmp eq i32 %406, 0, !dbg !2186
  br i1 %407, label %434, label %408, !dbg !2187

408:                                              ; preds = %404
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2188
  store i32 0, ptr addrspace(271) %409, align 4, !dbg !2190
  %410 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2191
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 296, !dbg !2192
  %412 = load i32, ptr addrspace(271) %411, align 4, !dbg !2192
  call void @DuelMenu_ClipGoto(i32 noundef %412, ptr noundef nonnull @.str.37) #6, !dbg !2193
  %413 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2194
  %414 = getelementptr inbounds nuw i8, ptr addrspace(271) %413, i32 272, !dbg !2195
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %413, i32 296, !dbg !2196
  %416 = load i32, ptr addrspace(271) %415, align 4, !dbg !2196
  %417 = getelementptr inbounds i32, ptr addrspace(271) %414, i32 %416, !dbg !2194
  %418 = load i32, ptr addrspace(271) %417, align 4, !dbg !2197
  %419 = add nsw i32 %418, -1, !dbg !2198
  store i32 %419, ptr addrspace(271) %417, align 4, !dbg !2199
  %420 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2200
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %420, i32 272, !dbg !2202
  %422 = getelementptr inbounds nuw i8, ptr addrspace(271) %420, i32 296, !dbg !2203
  %423 = load i32, ptr addrspace(271) %422, align 4, !dbg !2203
  %424 = getelementptr inbounds i32, ptr addrspace(271) %421, i32 %423, !dbg !2200
  %425 = load i32, ptr addrspace(271) %424, align 4, !dbg !2200
  %426 = icmp slt i32 %425, 0, !dbg !2204
  br i1 %426, label %427, label %431, !dbg !2205

427:                                              ; preds = %408
  store i32 2, ptr addrspace(271) %424, align 4, !dbg !2206
  %428 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2208
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 296
  %430 = load i32, ptr addrspace(271) %429, align 4, !dbg !2209
  br label %431, !dbg !2210

431:                                              ; preds = %427, %408
  %432 = phi i32 [ %430, %427 ], [ %423, %408 ], !dbg !2209
  call void @DuelMenu_ClipGoto(i32 noundef %432, ptr noundef nonnull @.str.36) #6, !dbg !2211
  %433 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2212
  br label %851, !dbg !2213

434:                                              ; preds = %404
  %435 = and i32 %405, 4, !dbg !2214
  %436 = icmp eq i32 %435, 0, !dbg !2215
  br i1 %436, label %463, label %437, !dbg !2216

437:                                              ; preds = %434
  %438 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2217
  store i32 0, ptr addrspace(271) %438, align 4, !dbg !2219
  %439 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2220
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 296, !dbg !2221
  %441 = load i32, ptr addrspace(271) %440, align 4, !dbg !2221
  call void @DuelMenu_ClipGoto(i32 noundef %441, ptr noundef nonnull @.str.37) #6, !dbg !2222
  %442 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2223
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %442, i32 272, !dbg !2224
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %442, i32 296, !dbg !2225
  %445 = load i32, ptr addrspace(271) %444, align 4, !dbg !2225
  %446 = getelementptr inbounds i32, ptr addrspace(271) %443, i32 %445, !dbg !2223
  %447 = load i32, ptr addrspace(271) %446, align 4, !dbg !2226
  %448 = add nsw i32 %447, 1, !dbg !2227
  store i32 %448, ptr addrspace(271) %446, align 4, !dbg !2228
  %449 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2229
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %449, i32 272, !dbg !2231
  %451 = getelementptr inbounds nuw i8, ptr addrspace(271) %449, i32 296, !dbg !2232
  %452 = load i32, ptr addrspace(271) %451, align 4, !dbg !2232
  %453 = getelementptr inbounds i32, ptr addrspace(271) %450, i32 %452, !dbg !2229
  %454 = load i32, ptr addrspace(271) %453, align 4, !dbg !2229
  %455 = icmp sgt i32 %454, 2, !dbg !2233
  br i1 %455, label %456, label %460, !dbg !2234

456:                                              ; preds = %437
  store i32 0, ptr addrspace(271) %453, align 4, !dbg !2235
  %457 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2237
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 296
  %459 = load i32, ptr addrspace(271) %458, align 4, !dbg !2238
  br label %460, !dbg !2239

460:                                              ; preds = %456, %437
  %461 = phi i32 [ %459, %456 ], [ %452, %437 ], !dbg !2238
  call void @DuelMenu_ClipGoto(i32 noundef %461, ptr noundef nonnull @.str.36) #6, !dbg !2240
  %462 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2241
  br label %851, !dbg !2242

463:                                              ; preds = %434
  %464 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2243
  %465 = and i32 %464, 512, !dbg !2244
  %466 = icmp eq i32 %465, 0, !dbg !2245
  br i1 %466, label %486, label %467, !dbg !2246

467:                                              ; preds = %463
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2247
  store i32 0, ptr addrspace(271) %468, align 4, !dbg !2249
  %469 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2250
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 272, !dbg !2252
  %471 = load i32, ptr addrspace(271) %470, align 4, !dbg !2250
  %472 = icmp eq i32 %471, 1, !dbg !2253
  br i1 %472, label %473, label %480, !dbg !2254

473:                                              ; preds = %467
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 268, !dbg !2255
  %475 = load i32, ptr addrspace(271) %474, align 4, !dbg !2255
  %476 = and i32 %475, 16, !dbg !2256
  %477 = icmp eq i32 %476, 0, !dbg !2257
  br i1 %477, label %480, label %478, !dbg !2258

478:                                              ; preds = %473
  %479 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 7) #4, !dbg !2259
  br label %851, !dbg !2261

480:                                              ; preds = %473, %467
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 296, !dbg !2262
  %482 = load i32, ptr addrspace(271) %481, align 4, !dbg !2262
  call void @DuelMenu_ClipGoto(i32 noundef %482, ptr noundef nonnull @.str.38) #6, !dbg !2263
  %483 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2264
  %484 = getelementptr inbounds nuw i8, ptr addrspace(271) %483, i32 328, !dbg !2265
  store i32 1, ptr addrspace(271) %484, align 4, !dbg !2266
  %485 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !2267
  br label %851, !dbg !2268

486:                                              ; preds = %463
  %487 = and i32 %464, 1024, !dbg !2269
  %488 = icmp eq i32 %487, 0, !dbg !2270
  br i1 %488, label %508, label %489, !dbg !2271

489:                                              ; preds = %486
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !2272
  %490 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2273
  store i32 0, ptr addrspace(271) %490, align 4, !dbg !2274
  %491 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2275
  %492 = getelementptr inbounds nuw i8, ptr addrspace(271) %491, i32 296, !dbg !2276
  %493 = load i32, ptr addrspace(271) %492, align 4, !dbg !2276
  call void @DuelMenu_ClipGoto(i32 noundef %493, ptr noundef nonnull @.str.37) #6, !dbg !2277
  %494 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2278
  %495 = getelementptr inbounds nuw i8, ptr addrspace(271) %494, i32 296, !dbg !2279
  store i32 1, ptr addrspace(271) %495, align 4, !dbg !2280
  %496 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2281
  %497 = getelementptr inbounds nuw i8, ptr addrspace(271) %496, i32 296, !dbg !2282
  %498 = load i32, ptr addrspace(271) %497, align 4, !dbg !2282
  call void @DuelMenu_ClipGoto(i32 noundef %498, ptr noundef nonnull @.str.36) #6, !dbg !2283
  %499 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2284
  %500 = getelementptr inbounds nuw i8, ptr addrspace(271) %499, i32 272, !dbg !2285
  %501 = load i32, ptr addrspace(271) %500, align 4, !dbg !2284
  %502 = add nsw i32 %501, 1, !dbg !2286
  %503 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %8, ptr noundef nonnull @.str.43, i32 noundef %502) #4, !dbg !2287
  %504 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2288
  %505 = getelementptr inbounds nuw i8, ptr addrspace(271) %504, i32 20, !dbg !2289
  %506 = addrspacecast ptr addrspace(271) %505 to ptr, !dbg !2290
  call void @Flash_GotoLabel(ptr noundef %506, ptr noundef nonnull %8, i32 noundef 1) #4, !dbg !2291
  %507 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #4, !dbg !2292
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !2293
  br label %851, !dbg !2294

508:                                              ; preds = %486
  call void @DuelMenu_Idle() #6, !dbg !2295
  br label %851

509:                                              ; preds = %32
  %510 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2297
  %511 = and i32 %510, 8, !dbg !2298
  %512 = icmp eq i32 %511, 0, !dbg !2299
  br i1 %512, label %544, label %513, !dbg !2300

513:                                              ; preds = %509
  %514 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2301
  store i32 0, ptr addrspace(271) %514, align 4, !dbg !2303
  %515 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2304
  %516 = getelementptr inbounds nuw i8, ptr addrspace(271) %515, i32 296, !dbg !2305
  %517 = load i32, ptr addrspace(271) %516, align 4, !dbg !2305
  call void @DuelMenu_ClipGoto(i32 noundef %517, ptr noundef nonnull @.str.37) #6, !dbg !2306
  %518 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2307
  %519 = getelementptr inbounds nuw i8, ptr addrspace(271) %518, i32 272, !dbg !2308
  %520 = getelementptr inbounds nuw i8, ptr addrspace(271) %518, i32 296, !dbg !2309
  %521 = load i32, ptr addrspace(271) %520, align 4, !dbg !2309
  %522 = getelementptr inbounds i32, ptr addrspace(271) %519, i32 %521, !dbg !2307
  %523 = load i32, ptr addrspace(271) %522, align 4, !dbg !2310
  %524 = add nsw i32 %523, -1, !dbg !2311
  store i32 %524, ptr addrspace(271) %522, align 4, !dbg !2312
  %525 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2313
  %526 = getelementptr inbounds nuw i8, ptr addrspace(271) %525, i32 272, !dbg !2315
  %527 = getelementptr inbounds nuw i8, ptr addrspace(271) %525, i32 296, !dbg !2316
  %528 = load i32, ptr addrspace(271) %527, align 4, !dbg !2316
  %529 = getelementptr inbounds i32, ptr addrspace(271) %526, i32 %528, !dbg !2313
  %530 = load i32, ptr addrspace(271) %529, align 4, !dbg !2313
  %531 = icmp slt i32 %530, 0, !dbg !2317
  br i1 %531, label %532, label %536, !dbg !2318

532:                                              ; preds = %513
  store i32 5, ptr addrspace(271) %529, align 4, !dbg !2319
  %533 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2321
  %534 = getelementptr inbounds nuw i8, ptr addrspace(271) %533, i32 296
  %535 = load i32, ptr addrspace(271) %534, align 4, !dbg !2322
  br label %536, !dbg !2323

536:                                              ; preds = %532, %513
  %537 = phi i32 [ %535, %532 ], [ %528, %513 ], !dbg !2322
  call void @DuelMenu_ClipGoto(i32 noundef %537, ptr noundef nonnull @.str.36) #6, !dbg !2324
  %538 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2325
  %539 = getelementptr inbounds nuw i8, ptr addrspace(271) %538, i32 284, !dbg !2325
  %540 = load i32, ptr addrspace(271) %539, align 4, !dbg !2325
  %541 = add nsw i32 %540, 5, !dbg !2326
  %542 = getelementptr inbounds nuw i8, ptr addrspace(271) %538, i32 300, !dbg !2327
  store i32 %541, ptr addrspace(271) %542, align 4, !dbg !2328
  %543 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2329
  br label %851, !dbg !2330

544:                                              ; preds = %509
  %545 = and i32 %510, 4, !dbg !2331
  %546 = icmp eq i32 %545, 0, !dbg !2332
  br i1 %546, label %578, label %547, !dbg !2333

547:                                              ; preds = %544
  %548 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2334
  store i32 0, ptr addrspace(271) %548, align 4, !dbg !2336
  %549 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2337
  %550 = getelementptr inbounds nuw i8, ptr addrspace(271) %549, i32 296, !dbg !2338
  %551 = load i32, ptr addrspace(271) %550, align 4, !dbg !2338
  call void @DuelMenu_ClipGoto(i32 noundef %551, ptr noundef nonnull @.str.37) #6, !dbg !2339
  %552 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2340
  %553 = getelementptr inbounds nuw i8, ptr addrspace(271) %552, i32 272, !dbg !2341
  %554 = getelementptr inbounds nuw i8, ptr addrspace(271) %552, i32 296, !dbg !2342
  %555 = load i32, ptr addrspace(271) %554, align 4, !dbg !2342
  %556 = getelementptr inbounds i32, ptr addrspace(271) %553, i32 %555, !dbg !2340
  %557 = load i32, ptr addrspace(271) %556, align 4, !dbg !2343
  %558 = add nsw i32 %557, 1, !dbg !2344
  store i32 %558, ptr addrspace(271) %556, align 4, !dbg !2345
  %559 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2346
  %560 = getelementptr inbounds nuw i8, ptr addrspace(271) %559, i32 272, !dbg !2348
  %561 = getelementptr inbounds nuw i8, ptr addrspace(271) %559, i32 296, !dbg !2349
  %562 = load i32, ptr addrspace(271) %561, align 4, !dbg !2349
  %563 = getelementptr inbounds i32, ptr addrspace(271) %560, i32 %562, !dbg !2346
  %564 = load i32, ptr addrspace(271) %563, align 4, !dbg !2346
  %565 = icmp sgt i32 %564, 5, !dbg !2350
  br i1 %565, label %566, label %570, !dbg !2351

566:                                              ; preds = %547
  store i32 0, ptr addrspace(271) %563, align 4, !dbg !2352
  %567 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2354
  %568 = getelementptr inbounds nuw i8, ptr addrspace(271) %567, i32 296
  %569 = load i32, ptr addrspace(271) %568, align 4, !dbg !2355
  br label %570, !dbg !2356

570:                                              ; preds = %566, %547
  %571 = phi i32 [ %569, %566 ], [ %562, %547 ], !dbg !2355
  call void @DuelMenu_ClipGoto(i32 noundef %571, ptr noundef nonnull @.str.36) #6, !dbg !2357
  %572 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2358
  %573 = getelementptr inbounds nuw i8, ptr addrspace(271) %572, i32 284, !dbg !2358
  %574 = load i32, ptr addrspace(271) %573, align 4, !dbg !2358
  %575 = add nsw i32 %574, 5, !dbg !2359
  %576 = getelementptr inbounds nuw i8, ptr addrspace(271) %572, i32 300, !dbg !2360
  store i32 %575, ptr addrspace(271) %576, align 4, !dbg !2361
  %577 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2362
  br label %851, !dbg !2363

578:                                              ; preds = %544
  %579 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2364
  %580 = and i32 %579, 512, !dbg !2365
  %581 = icmp eq i32 %580, 0, !dbg !2366
  br i1 %581, label %634, label %582, !dbg !2367

582:                                              ; preds = %578
  %583 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2368
  store i32 0, ptr addrspace(271) %583, align 4, !dbg !2370
  %584 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2371
  %585 = getelementptr inbounds nuw i8, ptr addrspace(271) %584, i32 296, !dbg !2372
  %586 = load i32, ptr addrspace(271) %585, align 4, !dbg !2372
  call void @DuelMenu_ClipGoto(i32 noundef %586, ptr noundef nonnull @.str.38) #6, !dbg !2373
  %587 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2374
  %588 = getelementptr inbounds nuw i8, ptr addrspace(271) %587, i32 272, !dbg !2376
  %589 = getelementptr inbounds nuw i8, ptr addrspace(271) %587, i32 296, !dbg !2377
  %590 = load i32, ptr addrspace(271) %589, align 4, !dbg !2377
  %591 = getelementptr inbounds i32, ptr addrspace(271) %588, i32 %590, !dbg !2374
  %592 = load i32, ptr addrspace(271) %591, align 4, !dbg !2374
  %593 = icmp eq i32 %592, 5, !dbg !2378
  br i1 %593, label %594, label %596, !dbg !2379

594:                                              ; preds = %582
  %595 = getelementptr inbounds nuw i8, ptr addrspace(271) %587, i32 388, !dbg !2380
  store i32 1, ptr addrspace(271) %595, align 4, !dbg !2382
  br label %632, !dbg !2383

596:                                              ; preds = %582
  call void @DuelMenu_SetupValue() #6, !dbg !2384
  %597 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2386
  %598 = getelementptr inbounds nuw i8, ptr addrspace(271) %597, i32 296, !dbg !2387
  store i32 4, ptr addrspace(271) %598, align 4, !dbg !2388
  %599 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2389
  %600 = getelementptr inbounds nuw i8, ptr addrspace(271) %599, i32 272, !dbg !2390
  %601 = getelementptr inbounds nuw i8, ptr addrspace(271) %599, i32 284, !dbg !2389
  %602 = load i32, ptr addrspace(271) %601, align 4, !dbg !2391
  %603 = getelementptr inbounds nuw i8, ptr addrspace(271) %599, i32 296, !dbg !2392
  %604 = load i32, ptr addrspace(271) %603, align 4, !dbg !2392
  %605 = getelementptr inbounds i32, ptr addrspace(271) %600, i32 %604, !dbg !2393
  store i32 %602, ptr addrspace(271) %605, align 4, !dbg !2394
  %606 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2395
  %607 = getelementptr inbounds nuw i8, ptr addrspace(271) %606, i32 296, !dbg !2396
  %608 = load i32, ptr addrspace(271) %607, align 4, !dbg !2396
  call void @DuelMenu_ClipGoto(i32 noundef %608, ptr noundef nonnull @.str.36) #6, !dbg !2397
  %609 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2398
  %610 = getelementptr inbounds nuw i8, ptr addrspace(271) %609, i32 272, !dbg !2400
  %611 = getelementptr inbounds nuw i8, ptr addrspace(271) %609, i32 296, !dbg !2401
  %612 = load i32, ptr addrspace(271) %611, align 4, !dbg !2401
  %613 = getelementptr inbounds i32, ptr addrspace(271) %610, i32 %612, !dbg !2398
  %614 = load i32, ptr addrspace(271) %613, align 4, !dbg !2398
  %615 = icmp eq i32 %614, 3, !dbg !2402
  br i1 %615, label %616, label %628, !dbg !2403

616:                                              ; preds = %596
  %617 = getelementptr inbounds nuw i8, ptr addrspace(271) %609, i32 312, !dbg !2404
  %618 = load i32, ptr addrspace(271) %617, align 4, !dbg !2406
  %619 = xor i32 %618, 1, !dbg !2407
  store i32 %619, ptr addrspace(271) %617, align 4, !dbg !2408
  %620 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2409
  %621 = getelementptr inbounds nuw i8, ptr addrspace(271) %620, i32 296, !dbg !2410
  %622 = load i32, ptr addrspace(271) %621, align 4, !dbg !2410
  call void @DuelMenu_ClipGoto(i32 noundef %622, ptr noundef nonnull @.str.38) #6, !dbg !2411
  %623 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2412
  %624 = getelementptr inbounds nuw i8, ptr addrspace(271) %623, i32 312, !dbg !2413
  %625 = load i32, ptr addrspace(271) %624, align 4, !dbg !2414
  %626 = xor i32 %625, 1, !dbg !2415
  store i32 %626, ptr addrspace(271) %624, align 4, !dbg !2416
  %627 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2417
  br label %628, !dbg !2418

628:                                              ; preds = %616, %596
  %629 = phi ptr addrspace(271) [ %627, %616 ], [ %609, %596 ], !dbg !2417
  %630 = getelementptr inbounds nuw i8, ptr addrspace(271) %629, i32 20, !dbg !2419
  %631 = addrspacecast ptr addrspace(271) %630 to ptr, !dbg !2420
  call void @Flash_GotoLabel(ptr noundef %631, ptr noundef nonnull @.str.44, i32 noundef 1) #4, !dbg !2421
  br label %632

632:                                              ; preds = %628, %594
  %633 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !2422
  br label %851, !dbg !2423

634:                                              ; preds = %578
  %635 = and i32 %579, 1024, !dbg !2424
  %636 = icmp eq i32 %635, 0, !dbg !2425
  br i1 %636, label %851, label %637, !dbg !2426

637:                                              ; preds = %634
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !2427
  %638 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2428
  store i32 0, ptr addrspace(271) %638, align 4, !dbg !2429
  %639 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2430
  %640 = getelementptr inbounds nuw i8, ptr addrspace(271) %639, i32 296, !dbg !2431
  %641 = load i32, ptr addrspace(271) %640, align 4, !dbg !2431
  call void @DuelMenu_ClipGoto(i32 noundef %641, ptr noundef nonnull @.str.37) #6, !dbg !2432
  %642 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2433
  %643 = getelementptr inbounds nuw i8, ptr addrspace(271) %642, i32 296, !dbg !2434
  store i32 0, ptr addrspace(271) %643, align 4, !dbg !2435
  %644 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2436
  %645 = getelementptr inbounds nuw i8, ptr addrspace(271) %644, i32 296, !dbg !2437
  %646 = load i32, ptr addrspace(271) %645, align 4, !dbg !2437
  call void @DuelMenu_ClipGoto(i32 noundef %646, ptr noundef nonnull @.str.36) #6, !dbg !2438
  %647 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2439
  %648 = getelementptr inbounds nuw i8, ptr addrspace(271) %647, i32 272, !dbg !2440
  %649 = getelementptr inbounds nuw i8, ptr addrspace(271) %647, i32 296, !dbg !2441
  %650 = load i32, ptr addrspace(271) %649, align 4, !dbg !2441
  %651 = getelementptr inbounds i32, ptr addrspace(271) %648, i32 %650, !dbg !2439
  %652 = load i32, ptr addrspace(271) %651, align 4, !dbg !2439
  %653 = add nsw i32 %652, 1, !dbg !2442
  %654 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.42, i32 noundef %653) #4, !dbg !2443
  %655 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2444
  %656 = getelementptr inbounds nuw i8, ptr addrspace(271) %655, i32 20, !dbg !2445
  %657 = addrspacecast ptr addrspace(271) %656 to ptr, !dbg !2446
  call void @Flash_GotoLabel(ptr noundef %657, ptr noundef nonnull %9, i32 noundef 1) #4, !dbg !2447
  call void @IconWin_Open() #4, !dbg !2448
  %658 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2449
  %659 = getelementptr inbounds nuw i8, ptr addrspace(271) %658, i32 8, !dbg !2450
  %660 = load ptr addrspace(271), ptr addrspace(271) %659, align 4, !dbg !2450
  %661 = addrspacecast ptr addrspace(271) %660 to ptr, !dbg !2449
  call void @MsgWin_SetText(ptr noundef %661) #4, !dbg !2451
  %662 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2452
  %663 = getelementptr inbounds nuw i8, ptr addrspace(271) %662, i32 332, !dbg !2453
  store i32 0, ptr addrspace(271) %663, align 4, !dbg !2454
  %664 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2455
  %665 = getelementptr inbounds nuw i8, ptr addrspace(271) %664, i32 272, !dbg !2456
  %666 = load i32, ptr addrspace(271) %665, align 4, !dbg !2455
  %667 = add nsw i32 %666, 1, !dbg !2457
  %668 = getelementptr inbounds nuw i8, ptr addrspace(271) %664, i32 300, !dbg !2458
  store i32 %667, ptr addrspace(271) %668, align 4, !dbg !2459
  %669 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2460
  %670 = getelementptr inbounds nuw i8, ptr addrspace(271) %669, i32 12, !dbg !2461
  %671 = load ptr addrspace(271), ptr addrspace(271) %670, align 4, !dbg !2461
  %672 = addrspacecast ptr addrspace(271) %671 to ptr, !dbg !2460
  %673 = getelementptr inbounds nuw i8, ptr addrspace(271) %669, i32 300, !dbg !2462
  %674 = load i32, ptr addrspace(271) %673, align 4, !dbg !2462
  call void @Voice_PlayWithSubtitle(ptr noundef %672, i32 noundef 34247, i32 noundef %674) #4, !dbg !2463
  %675 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #4, !dbg !2464
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !2465
  br label %851, !dbg !2466

676:                                              ; preds = %32
  %677 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2467
  %678 = and i32 %677, 8, !dbg !2469
  %679 = icmp eq i32 %678, 0, !dbg !2470
  br i1 %679, label %709, label %680, !dbg !2471

680:                                              ; preds = %676
  %681 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2472
  store i32 0, ptr addrspace(271) %681, align 4, !dbg !2474
  %682 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2475
  %683 = getelementptr inbounds nuw i8, ptr addrspace(271) %682, i32 296, !dbg !2476
  %684 = load i32, ptr addrspace(271) %683, align 4, !dbg !2476
  call void @DuelMenu_ClipGoto(i32 noundef %684, ptr noundef nonnull @.str.37) #6, !dbg !2477
  %685 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2478
  %686 = getelementptr inbounds nuw i8, ptr addrspace(271) %685, i32 316, !dbg !2479
  %687 = getelementptr inbounds nuw i8, ptr addrspace(271) %685, i32 312, !dbg !2480
  %688 = load i32, ptr addrspace(271) %687, align 4, !dbg !2480
  %689 = getelementptr inbounds i32, ptr addrspace(271) %686, i32 %688, !dbg !2478
  %690 = load i32, ptr addrspace(271) %689, align 4, !dbg !2481
  %691 = add nsw i32 %690, -1, !dbg !2482
  store i32 %691, ptr addrspace(271) %689, align 4, !dbg !2483
  %692 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2484
  %693 = getelementptr inbounds nuw i8, ptr addrspace(271) %692, i32 316, !dbg !2486
  %694 = getelementptr inbounds nuw i8, ptr addrspace(271) %692, i32 312, !dbg !2487
  %695 = load i32, ptr addrspace(271) %694, align 4, !dbg !2487
  %696 = getelementptr inbounds i32, ptr addrspace(271) %693, i32 %695, !dbg !2484
  %697 = load i32, ptr addrspace(271) %696, align 4, !dbg !2484
  %698 = icmp slt i32 %697, 0, !dbg !2488
  br i1 %698, label %699, label %704, !dbg !2489

699:                                              ; preds = %680
  %700 = getelementptr inbounds nuw i8, ptr addrspace(271) %692, i32 324, !dbg !2490
  %701 = load i32, ptr addrspace(271) %700, align 4, !dbg !2490
  %702 = add nsw i32 %701, -1, !dbg !2492
  store i32 %702, ptr addrspace(271) %696, align 4, !dbg !2493
  %703 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2494
  br label %704, !dbg !2495

704:                                              ; preds = %699, %680
  %705 = phi ptr addrspace(271) [ %703, %699 ], [ %692, %680 ], !dbg !2494
  %706 = getelementptr inbounds nuw i8, ptr addrspace(271) %705, i32 296, !dbg !2496
  %707 = load i32, ptr addrspace(271) %706, align 4, !dbg !2496
  call void @DuelMenu_ClipGoto(i32 noundef %707, ptr noundef nonnull @.str.36) #6, !dbg !2497
  %708 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2498
  br label %851, !dbg !2499

709:                                              ; preds = %676
  %710 = and i32 %677, 4, !dbg !2500
  %711 = icmp eq i32 %710, 0, !dbg !2502
  br i1 %711, label %740, label %712, !dbg !2503

712:                                              ; preds = %709
  %713 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2504
  store i32 0, ptr addrspace(271) %713, align 4, !dbg !2506
  %714 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2507
  %715 = getelementptr inbounds nuw i8, ptr addrspace(271) %714, i32 296, !dbg !2508
  %716 = load i32, ptr addrspace(271) %715, align 4, !dbg !2508
  call void @DuelMenu_ClipGoto(i32 noundef %716, ptr noundef nonnull @.str.37) #6, !dbg !2509
  %717 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2510
  %718 = getelementptr inbounds nuw i8, ptr addrspace(271) %717, i32 316, !dbg !2511
  %719 = getelementptr inbounds nuw i8, ptr addrspace(271) %717, i32 312, !dbg !2512
  %720 = load i32, ptr addrspace(271) %719, align 4, !dbg !2512
  %721 = getelementptr inbounds i32, ptr addrspace(271) %718, i32 %720, !dbg !2510
  %722 = load i32, ptr addrspace(271) %721, align 4, !dbg !2513
  %723 = add nsw i32 %722, 1, !dbg !2514
  store i32 %723, ptr addrspace(271) %721, align 4, !dbg !2515
  %724 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2516
  %725 = getelementptr inbounds nuw i8, ptr addrspace(271) %724, i32 316, !dbg !2518
  %726 = getelementptr inbounds nuw i8, ptr addrspace(271) %724, i32 312, !dbg !2519
  %727 = load i32, ptr addrspace(271) %726, align 4, !dbg !2519
  %728 = getelementptr inbounds i32, ptr addrspace(271) %725, i32 %727, !dbg !2516
  %729 = load i32, ptr addrspace(271) %728, align 4, !dbg !2516
  %730 = getelementptr inbounds nuw i8, ptr addrspace(271) %724, i32 324, !dbg !2520
  %731 = load i32, ptr addrspace(271) %730, align 4, !dbg !2520
  %732 = icmp slt i32 %729, %731, !dbg !2521
  br i1 %732, label %735, label %733, !dbg !2522

733:                                              ; preds = %712
  store i32 0, ptr addrspace(271) %728, align 4, !dbg !2523
  %734 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2525
  br label %735, !dbg !2526

735:                                              ; preds = %733, %712
  %736 = phi ptr addrspace(271) [ %734, %733 ], [ %724, %712 ], !dbg !2525
  %737 = getelementptr inbounds nuw i8, ptr addrspace(271) %736, i32 296, !dbg !2527
  %738 = load i32, ptr addrspace(271) %737, align 4, !dbg !2527
  call void @DuelMenu_ClipGoto(i32 noundef %738, ptr noundef nonnull @.str.36) #6, !dbg !2528
  %739 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2529
  br label %851, !dbg !2530

740:                                              ; preds = %709
  %741 = and i32 %677, 3, !dbg !2531
  %742 = icmp eq i32 %741, 0, !dbg !2533
  br i1 %742, label %760, label %743, !dbg !2534

743:                                              ; preds = %740
  %744 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2535
  store i32 0, ptr addrspace(271) %744, align 4, !dbg !2537
  %745 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2538
  %746 = getelementptr inbounds nuw i8, ptr addrspace(271) %745, i32 284, !dbg !2538
  %747 = load i32, ptr addrspace(271) %746, align 4, !dbg !2538
  %748 = icmp eq i32 %747, 3, !dbg !2540
  br i1 %748, label %749, label %851, !dbg !2541

749:                                              ; preds = %743
  %750 = getelementptr inbounds nuw i8, ptr addrspace(271) %745, i32 296, !dbg !2542
  %751 = load i32, ptr addrspace(271) %750, align 4, !dbg !2542
  call void @DuelMenu_ClipGoto(i32 noundef %751, ptr noundef nonnull @.str.38) #6, !dbg !2544
  %752 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2545
  %753 = getelementptr inbounds nuw i8, ptr addrspace(271) %752, i32 312, !dbg !2546
  %754 = load i32, ptr addrspace(271) %753, align 4, !dbg !2547
  %755 = xor i32 %754, 1, !dbg !2548
  store i32 %755, ptr addrspace(271) %753, align 4, !dbg !2549
  %756 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2550
  %757 = getelementptr inbounds nuw i8, ptr addrspace(271) %756, i32 296, !dbg !2551
  %758 = load i32, ptr addrspace(271) %757, align 4, !dbg !2551
  call void @DuelMenu_ClipGoto(i32 noundef %758, ptr noundef nonnull @.str.36) #6, !dbg !2552
  %759 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #4, !dbg !2553
  br label %851, !dbg !2554

760:                                              ; preds = %740
  %761 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2555
  %762 = and i32 %761, 512, !dbg !2557
  %763 = icmp eq i32 %762, 0, !dbg !2558
  br i1 %763, label %814, label %764, !dbg !2559

764:                                              ; preds = %760
  %765 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2560
  store i32 0, ptr addrspace(271) %765, align 4, !dbg !2562
  %766 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2563
  %767 = getelementptr inbounds nuw i8, ptr addrspace(271) %766, i32 296, !dbg !2564
  %768 = load i32, ptr addrspace(271) %767, align 4, !dbg !2564
  call void @DuelMenu_ClipGoto(i32 noundef %768, ptr noundef nonnull @.str.37) #6, !dbg !2565
  %769 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2566
  %770 = getelementptr inbounds nuw i8, ptr addrspace(271) %769, i32 272, !dbg !2568
  %771 = getelementptr inbounds nuw i8, ptr addrspace(271) %769, i32 296, !dbg !2569
  %772 = load i32, ptr addrspace(271) %771, align 4, !dbg !2569
  %773 = getelementptr inbounds i32, ptr addrspace(271) %770, i32 %772, !dbg !2566
  %774 = load i32, ptr addrspace(271) %773, align 4, !dbg !2566
  %775 = icmp eq i32 %774, 3, !dbg !2570
  br i1 %775, label %776, label %796, !dbg !2571

776:                                              ; preds = %764
  %777 = getelementptr inbounds nuw i8, ptr addrspace(271) %769, i32 312, !dbg !2572
  %778 = load i32, ptr addrspace(271) %777, align 4, !dbg !2574
  %779 = xor i32 %778, 1, !dbg !2575
  store i32 %779, ptr addrspace(271) %777, align 4, !dbg !2576
  %780 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2577
  %781 = getelementptr inbounds nuw i8, ptr addrspace(271) %780, i32 296, !dbg !2578
  %782 = load i32, ptr addrspace(271) %781, align 4, !dbg !2578
  call void @DuelMenu_ClipGoto(i32 noundef %782, ptr noundef nonnull @.str.37) #6, !dbg !2579
  %783 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2580
  %784 = getelementptr inbounds nuw i8, ptr addrspace(271) %783, i32 312, !dbg !2581
  %785 = load i32, ptr addrspace(271) %784, align 4, !dbg !2582
  %786 = xor i32 %785, 1, !dbg !2583
  store i32 %786, ptr addrspace(271) %784, align 4, !dbg !2584
  %787 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2585
  %788 = getelementptr inbounds nuw i8, ptr addrspace(271) %787, i32 320, !dbg !2585
  %789 = load i32, ptr addrspace(271) %788, align 4, !dbg !2586
  %790 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2587
  %791 = getelementptr inbounds nuw i8, ptr addrspace(271) %787, i32 308, !dbg !2588
  %792 = load i32, ptr addrspace(271) %791, align 4, !dbg !2588
  %793 = getelementptr i8, ptr addrspace(271) %790, i32 3128, !dbg !2587
  %794 = getelementptr i32, ptr addrspace(271) %793, i32 %792, !dbg !2587
  store i32 %789, ptr addrspace(271) %794, align 4, !dbg !2589
  %795 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2590
  br label %796, !dbg !2591

796:                                              ; preds = %776, %764
  %797 = phi ptr addrspace(271) [ %795, %776 ], [ %769, %764 ], !dbg !2590
  %798 = getelementptr inbounds nuw i8, ptr addrspace(271) %797, i32 316, !dbg !2592
  %799 = load i32, ptr addrspace(271) %798, align 4, !dbg !2593
  %800 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2594
  %801 = getelementptr inbounds nuw i8, ptr addrspace(271) %800, i32 3124, !dbg !2595
  %802 = getelementptr inbounds nuw i8, ptr addrspace(271) %797, i32 308, !dbg !2596
  %803 = load i32, ptr addrspace(271) %802, align 4, !dbg !2596
  %804 = getelementptr inbounds i32, ptr addrspace(271) %801, i32 %803, !dbg !2594
  store i32 %799, ptr addrspace(271) %804, align 4, !dbg !2597
  %805 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2598
  %806 = getelementptr inbounds nuw i8, ptr addrspace(271) %805, i32 296, !dbg !2599
  store i32 3, ptr addrspace(271) %806, align 4, !dbg !2600
  %807 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2601
  %808 = getelementptr inbounds nuw i8, ptr addrspace(271) %807, i32 296, !dbg !2602
  %809 = load i32, ptr addrspace(271) %808, align 4, !dbg !2602
  call void @DuelMenu_ClipGoto(i32 noundef %809, ptr noundef nonnull @.str.36) #6, !dbg !2603
  %810 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2604
  %811 = getelementptr inbounds nuw i8, ptr addrspace(271) %810, i32 20, !dbg !2605
  %812 = addrspacecast ptr addrspace(271) %811 to ptr, !dbg !2606
  call void @Flash_GotoLabel(ptr noundef %812, ptr noundef nonnull @.str.45, i32 noundef 1) #4, !dbg !2607
  %813 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !2608
  br label %851, !dbg !2609

814:                                              ; preds = %760
  %815 = and i32 %761, 1024, !dbg !2610
  %816 = icmp eq i32 %815, 0, !dbg !2612
  br i1 %816, label %851, label %817, !dbg !2613

817:                                              ; preds = %814
  %818 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 304, !dbg !2614
  store i32 0, ptr addrspace(271) %818, align 4, !dbg !2616
  %819 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2617
  %820 = getelementptr inbounds nuw i8, ptr addrspace(271) %819, i32 296, !dbg !2618
  %821 = load i32, ptr addrspace(271) %820, align 4, !dbg !2618
  call void @DuelMenu_ClipGoto(i32 noundef %821, ptr noundef nonnull @.str.37) #6, !dbg !2619
  %822 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2620
  %823 = getelementptr inbounds nuw i8, ptr addrspace(271) %822, i32 272, !dbg !2622
  %824 = getelementptr inbounds nuw i8, ptr addrspace(271) %822, i32 296, !dbg !2623
  %825 = load i32, ptr addrspace(271) %824, align 4, !dbg !2623
  %826 = getelementptr inbounds i32, ptr addrspace(271) %823, i32 %825, !dbg !2620
  %827 = load i32, ptr addrspace(271) %826, align 4, !dbg !2620
  %828 = icmp eq i32 %827, 3, !dbg !2624
  br i1 %828, label %829, label %841, !dbg !2625

829:                                              ; preds = %817
  %830 = getelementptr inbounds nuw i8, ptr addrspace(271) %822, i32 312, !dbg !2626
  %831 = load i32, ptr addrspace(271) %830, align 4, !dbg !2628
  %832 = xor i32 %831, 1, !dbg !2629
  store i32 %832, ptr addrspace(271) %830, align 4, !dbg !2630
  %833 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2631
  %834 = getelementptr inbounds nuw i8, ptr addrspace(271) %833, i32 296, !dbg !2632
  %835 = load i32, ptr addrspace(271) %834, align 4, !dbg !2632
  call void @DuelMenu_ClipGoto(i32 noundef %835, ptr noundef nonnull @.str.37) #6, !dbg !2633
  %836 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2634
  %837 = getelementptr inbounds nuw i8, ptr addrspace(271) %836, i32 312, !dbg !2635
  %838 = load i32, ptr addrspace(271) %837, align 4, !dbg !2636
  %839 = xor i32 %838, 1, !dbg !2637
  store i32 %839, ptr addrspace(271) %837, align 4, !dbg !2638
  %840 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2639
  br label %841, !dbg !2640

841:                                              ; preds = %829, %817
  %842 = phi ptr addrspace(271) [ %840, %829 ], [ %822, %817 ], !dbg !2639
  %843 = getelementptr inbounds nuw i8, ptr addrspace(271) %842, i32 296, !dbg !2641
  store i32 3, ptr addrspace(271) %843, align 4, !dbg !2642
  %844 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2643
  %845 = getelementptr inbounds nuw i8, ptr addrspace(271) %844, i32 296, !dbg !2644
  %846 = load i32, ptr addrspace(271) %845, align 4, !dbg !2644
  call void @DuelMenu_ClipGoto(i32 noundef %846, ptr noundef nonnull @.str.36) #6, !dbg !2645
  %847 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2646
  %848 = getelementptr inbounds nuw i8, ptr addrspace(271) %847, i32 20, !dbg !2647
  %849 = addrspacecast ptr addrspace(271) %848 to ptr, !dbg !2648
  call void @Flash_GotoLabel(ptr noundef %849, ptr noundef nonnull @.str.45, i32 noundef 1) #4, !dbg !2649
  %850 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #4, !dbg !2650
  br label %851, !dbg !2651

851:                                              ; preds = %362, %704, %749, %743, %814, %841, %796, %735, %536, %632, %637, %634, %570, %431, %480, %508, %489, %460, %265, %403, %368, %307, %78, %197, %195, %163, %237, %231, %135, %1, %32, %478
  ret void, !dbg !2652
}

; Function Attrs: noimplicitfloat
declare !dbg !2653 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2656 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2659 dso_local void @IconWin_Close() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2660 dso_local void @MsgWin_SetText(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2661 dso_local void @Voice_StopWithLip() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2662 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_UpdateStart() local_unnamed_addr #0 !dbg !2665 {
  %1 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2666
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 328, !dbg !2668
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2668
  switch i32 %3, label %58 [
    i32 3, label %46
    i32 1, label %4
    i32 2, label %28
  ], !dbg !2669

4:                                                ; preds = %0
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 296, !dbg !2670
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2672
  switch i32 %6, label %23 [
    i32 1, label %7
    i32 2, label %11
  ], !dbg !2673

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 276, !dbg !2674
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2676
  switch i32 %9, label %23 [
    i32 0, label %11
    i32 1, label %10
  ], !dbg !2677

10:                                               ; preds = %7
  br label %11, !dbg !2678

11:                                               ; preds = %4, %7, %10
  %12 = phi i32 [ %9, %7 ], [ %9, %10 ], [ 0, %4 ]
  %13 = phi i32 [ 9, %7 ], [ 10, %10 ], [ 11, %4 ]
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 332, !dbg !2680
  store i32 %12, ptr addrspace(271) %14, align 4, !dbg !2680
  %15 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2680
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 300, !dbg !2680
  store i32 %13, ptr addrspace(271) %16, align 4, !dbg !2680
  %17 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2680
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !2680
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !2680
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2680
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 300, !dbg !2680
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2680
  tail call void @Voice_PlayWithSubtitle(ptr noundef %20, i32 noundef 34247, i32 noundef %22) #4, !dbg !2680
  br label %23, !dbg !2681

23:                                               ; preds = %11, %7, %4
  %24 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2681
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 328, !dbg !2682
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2683
  %27 = add nsw i32 %26, 1, !dbg !2684
  store i32 %27, ptr addrspace(271) %25, align 4, !dbg !2685
  br label %58, !dbg !2686

28:                                               ; preds = %0
  %29 = tail call i32 @Voice_GetStat(i32 noundef 0) #4, !dbg !2687
  %30 = icmp eq i32 %29, 5, !dbg !2689
  br i1 %30, label %31, label %36, !dbg !2690

31:                                               ; preds = %28
  %32 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2691
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 328, !dbg !2693
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2694
  %35 = add nsw i32 %34, 1, !dbg !2695
  store i32 %35, ptr addrspace(271) %33, align 4, !dbg !2696
  br label %58, !dbg !2697

36:                                               ; preds = %28
  %37 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2698
  %38 = and i32 %37, 512, !dbg !2700
  %39 = icmp eq i32 %38, 0, !dbg !2701
  br i1 %39, label %58, label %40, !dbg !2702

40:                                               ; preds = %36
  %41 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2703
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 328, !dbg !2705
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2706
  %44 = add nsw i32 %43, 1, !dbg !2707
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !2708
  %45 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #4, !dbg !2709
  br label %58, !dbg !2710

46:                                               ; preds = %0
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 268, !dbg !2711
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !2712
  %49 = or i32 %48, 1, !dbg !2713
  store i32 %49, ptr addrspace(271) %47, align 4, !dbg !2714
  %50 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2715
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 268, !dbg !2716
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !2717
  %53 = or i32 %52, 2, !dbg !2718
  store i32 %53, ptr addrspace(271) %51, align 4, !dbg !2719
  %54 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2720
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 292, !dbg !2721
  store i32 15, ptr addrspace(271) %55, align 4, !dbg !2722
  %56 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2723
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 328, !dbg !2724
  store i32 0, ptr addrspace(271) %57, align 4, !dbg !2725
  br label %58, !dbg !2726

58:                                               ; preds = %0, %31, %40, %36, %46, %23
  ret void, !dbg !2727
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DuelMenu_UpdateReset() local_unnamed_addr #0 !dbg !2728 {
  %1 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2732
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 388, !dbg !2733
    #dbg_value(ptr addrspace(271) %2, !2730, !DIExpression(), !2734)
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2735
  switch i32 %3, label %34 [
    i32 0, label %37
    i32 1, label %4
    i32 2, label %6
    i32 3, label %24
    i32 4, label %29
  ], !dbg !2737

4:                                                ; preds = %0
  store i32 2, ptr addrspace(271) %2, align 4, !dbg !2738
  tail call void @Dialog_SetLayout(i32 noundef 0) #4, !dbg !2740
  tail call void @Dialog_Start(i32 noundef 0) #4, !dbg !2741
  tail call void @Dialog_SetCursor(i32 noundef 1) #4, !dbg !2742
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 392, !dbg !2743
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !2744
  br label %6, !dbg !2745

6:                                                ; preds = %0, %4
  tail call void @Dialog_SetChoices(i32 noundef 1) #4, !dbg !2746
  tail call void @Dialog_Start(i32 noundef 0) #4, !dbg !2747
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 400, !dbg !2748
  store i32 1, ptr addrspace(271) %7, align 4, !dbg !2749
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 392, !dbg !2750
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2750
  %10 = icmp sgt i32 %9, 0, !dbg !2752
  br i1 %10, label %11, label %17, !dbg !2753

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 396, !dbg !2754
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2756
  %14 = add nsw i32 %13, -1, !dbg !2757
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !2758
  %15 = icmp slt i32 %13, 1, !dbg !2759
  br i1 %15, label %16, label %34, !dbg !2761

16:                                               ; preds = %11
  tail call void @Save_ResetRules() #4, !dbg !2762
  store i32 120, ptr addrspace(271) %12, align 4, !dbg !2764
  store i32 3, ptr addrspace(271) %2, align 4, !dbg !2765
  br label %34, !dbg !2766

17:                                               ; preds = %6
  %18 = icmp slt i32 %9, 0, !dbg !2767
  br i1 %18, label %19, label %21, !dbg !2769

19:                                               ; preds = %17
  tail call void @Dialog_SetCursor(i32 noundef 1) #4, !dbg !2770
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 396, !dbg !2772
  store i32 120, ptr addrspace(271) %20, align 4, !dbg !2773
  store i32 3, ptr addrspace(271) %2, align 4, !dbg !2774
  br label %34, !dbg !2775

21:                                               ; preds = %17
  %22 = tail call i32 @Dialog_Input(i32 noundef 1) #4, !dbg !2776
  store i32 %22, ptr addrspace(271) %8, align 4, !dbg !2778
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 396, !dbg !2779
  store i32 12, ptr addrspace(271) %23, align 4, !dbg !2780
  br label %34

24:                                               ; preds = %0
  tail call void @Dialog_SetChoices(i32 noundef 0) #4, !dbg !2781
  %25 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2782
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 296, !dbg !2783
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !2783
  tail call void @DuelMenu_ClipGoto(i32 noundef %27, ptr noundef nonnull @.str.36) #6, !dbg !2784
  tail call void @Dialog_Start(i32 noundef 1) #4, !dbg !2785
  %28 = tail call i32 @Dialog_Input(i32 noundef 0) #4, !dbg !2786
  store i32 4, ptr addrspace(271) %2, align 4, !dbg !2787
  br label %34, !dbg !2788

29:                                               ; preds = %0
  %30 = tail call i32 @Dialog_Input(i32 noundef 0) #4, !dbg !2789
  %31 = tail call i32 @Dialog_IsClosed() #4, !dbg !2790
  %32 = icmp eq i32 %31, 0, !dbg !2792
  br i1 %32, label %34, label %33, !dbg !2793

33:                                               ; preds = %29
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !2794
  br label %34, !dbg !2796

34:                                               ; preds = %0, %29, %33, %16, %11, %21, %19, %24
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 400, !dbg !2797
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2797
  tail call void @Dialog_SetMsg(i32 noundef %36) #4, !dbg !2798
  tail call void @Dialog_Draw(i32 noundef 1) #4, !dbg !2799
  br label %37, !dbg !2800

37:                                               ; preds = %0, %34
  ret void, !dbg !2801
}

; Function Attrs: noimplicitfloat
declare !dbg !2802 dso_local void @Dialog_Start(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2803 dso_local void @Dialog_SetCursor(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2804 dso_local void @Dialog_SetChoices(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2805 dso_local void @Save_ResetRules() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2807 dso_local i32 @Dialog_Input(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2808 dso_local i32 @Dialog_IsClosed() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2811 dso_local void @Dialog_SetMsg(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2812 dso_local void @Dialog_Draw(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @DuelMenu_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !2813 {
  %2 = alloca i32, align 4, !DIAssignID !2817
    #dbg_assign(i1 poison, !2816, !DIExpression(), !2817, ptr %2, !DIExpression(), !2818)
    #dbg_value(i32 %0, !2815, !DIExpression(), !2818)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !2819
  store i32 1, ptr %2, align 4, !dbg !2820, !DIAssignID !2821
    #dbg_assign(i32 1, !2816, !DIExpression(), !2821, ptr %2, !DIExpression(), !2818)
  tail call void @DuelMenu_Init(i32 noundef %0) #6, !dbg !2822
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !2823
  br label %3, !dbg !2824

3:                                                ; preds = %76, %1
  tail call void @Gfx_BeginFrame() #4, !dbg !2825
  tail call void @Pad_Update() #4, !dbg !2827
  tail call void @Snd_Update() #4, !dbg !2828
  tail call void @ColorFade_Update() #4, !dbg !2829
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2830
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !2832
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2832
  %7 = and i32 %6, 256, !dbg !2833
  %8 = icmp eq i32 %7, 0, !dbg !2834
  br i1 %8, label %9, label %10, !dbg !2835

9:                                                ; preds = %3
  tail call void @DuelMenu_Update() #6, !dbg !2836
  tail call void @DuelMenu_UpdateStart() #6, !dbg !2838
  br label %10, !dbg !2839

10:                                               ; preds = %9, %3
  tail call void @DuelMenu_Draw() #6, !dbg !2840
  tail call void @DuelMenu_UpdateReset() #6, !dbg !2841
  tail call void @ColorFade_Draw() #4, !dbg !2842
  tail call void @Gfx_EndFrame(i32 noundef 1) #4, !dbg !2843
  tail call void @Dma_Flush() #4, !dbg !2844
  tail call void @File_Stub264D90() #4, !dbg !2845
  %11 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2846
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !2848
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2848
  %14 = and i32 %13, 256, !dbg !2849
  %15 = icmp eq i32 %14, 0, !dbg !2850
  br i1 %15, label %16, label %76, !dbg !2851

16:                                               ; preds = %10
  %17 = tail call i32 @ColorFade_IsInDone() #4, !dbg !2852
  %18 = icmp eq i32 %17, 0, !dbg !2854
  br i1 %18, label %42, label %19, !dbg !2855

19:                                               ; preds = %16
  %20 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2856
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 268, !dbg !2859
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2859
  %23 = and i32 %22, 8, !dbg !2860
  %24 = icmp eq i32 %23, 0, !dbg !2861
  br i1 %24, label %25, label %42, !dbg !2862

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 28, !dbg !2863
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !2863
  %28 = and i32 %27, 2, !dbg !2864
  %29 = icmp eq i32 %28, 0, !dbg !2865
  br i1 %29, label %42, label %30, !dbg !2866

30:                                               ; preds = %25
  %31 = or disjoint i32 %22, 8, !dbg !2867
  store i32 %31, ptr addrspace(271) %21, align 4, !dbg !2869
  %32 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2870
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 332, !dbg !2871
  store i32 0, ptr addrspace(271) %33, align 4, !dbg !2872
  %34 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2873
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 300, !dbg !2874
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !2875
  %36 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2876
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 12, !dbg !2877
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !2877
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !2876
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 300, !dbg !2878
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !2878
  tail call void @Voice_PlayWithSubtitle(ptr noundef %39, i32 noundef 34247, i32 noundef %41) #4, !dbg !2879
  br label %42, !dbg !2880

42:                                               ; preds = %19, %25, %30, %16
  %43 = tail call i32 @ColorFade_IsFadingOut() #4, !dbg !2881
  %44 = icmp eq i32 %43, 0, !dbg !2883
  br i1 %44, label %46, label %45, !dbg !2884

45:                                               ; preds = %42
  tail call void @Voice_FadeOutStep(i32 noundef 0) #4, !dbg !2885
  tail call void @Bgm_FadeOutStep() #4, !dbg !2887
  br label %76, !dbg !2888

46:                                               ; preds = %42
  %47 = tail call i32 @ColorFade_IsOutDone() #4, !dbg !2889
  %48 = icmp eq i32 %47, 0, !dbg !2891
  br i1 %48, label %49, label %86, !dbg !2892

49:                                               ; preds = %46
  %50 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2893
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 268, !dbg !2895
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !2895
  %53 = and i32 %52, 2, !dbg !2896
  %54 = icmp eq i32 %53, 0, !dbg !2897
  br i1 %54, label %77, label %55, !dbg !2898

55:                                               ; preds = %49
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 292, !dbg !2899
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !2902
  %58 = add nsw i32 %57, -1, !dbg !2903
  store i32 %58, ptr addrspace(271) %56, align 4, !dbg !2904
  %59 = icmp eq i32 %57, 0, !dbg !2905
  br i1 %59, label %60, label %76, !dbg !2906

60:                                               ; preds = %55
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #4, !dbg !2907
  %61 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2909
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 272, !dbg !2910
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !2911
  %64 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2912
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1568, !dbg !2913
  store i32 %63, ptr addrspace(271) %65, align 4, !dbg !2914
  %66 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2915
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 276, !dbg !2915
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !2916
  %69 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2917
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1572, !dbg !2918
  store i32 %68, ptr addrspace(271) %70, align 4, !dbg !2919
  %71 = load ptr addrspace(271), ptr @gDuelMenu, align 4, !dbg !2920
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 280, !dbg !2920
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !2921
  %74 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2922
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 1584, !dbg !2923
  store i32 %73, ptr addrspace(271) %75, align 4, !dbg !2924
  br label %76, !dbg !2925

76:                                               ; preds = %60, %55, %85, %81, %77, %45, %10
  br label %3, !dbg !2825

77:                                               ; preds = %49
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 328, !dbg !2926
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !2926
  %80 = icmp eq i32 %79, 0, !dbg !2928
  br i1 %80, label %81, label %76, !dbg !2929

81:                                               ; preds = %77
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 388, !dbg !2930
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !2931
  %84 = icmp eq i32 %83, 0, !dbg !2932
  br i1 %84, label %85, label %76, !dbg !2933

85:                                               ; preds = %81
  call void @DuelMenu_Input(ptr noundef nonnull %2) #6, !dbg !2934
  br label %76, !dbg !2936

86:                                               ; preds = %46
  tail call void @DuelMenu_Term() #6, !dbg !2937
  tail call void @Dma_ResetBuffers() #4, !dbg !2938
  %87 = load i32, ptr %2, align 4, !dbg !2939
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !2940
  ret i32 %87, !dbg !2941
}

; Function Attrs: noimplicitfloat
declare !dbg !2942 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2943 dso_local void @Gfx_BeginFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2944 dso_local void @Pad_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2946 dso_local void @Snd_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2947 dso_local void @ColorFade_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2948 dso_local void @ColorFade_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2949 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2950 dso_local void @Dma_Flush() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2951 dso_local void @File_Stub264D90() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2952 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2953 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2954 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2955 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2956 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2957 dso_local void @Dma_ResetBuffers() local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!265, !266, !267, !268, !269, !270, !271}
!llvm.ident = !{!272}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gDuelMenu", scope: !2, file: !42, line: 6, type: !203, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !60, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_g_c.c", directory: "/src")
!4 = !{!5, !8, !11, !12, !24, !40}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !10)
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !14, line: 50, baseType: !15)
!14 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !14, line: 47, size: 160, elements: !16)
!16 = !{!17, !23}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !15, file: !14, line: 48, baseType: !18, size: 128)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !21)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !{!22}
!22 = !DISubrange(count: 4)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !15, file: !14, line: 49, baseType: !11, size: 32, offset: 128)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "DuelProgress", file: !26, line: 97, baseType: !27)
!26 = !DIFile(filename: "include/menu/menu_g.h", directory: "/src")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DuelProgress", file: !26, line: 91, size: 12704, elements: !28)
!28 = !{!29, !33, !34, !35, !39}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !27, file: !26, line: 92, baseType: !30, size: 12544)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 12544, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 1568)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "versus", scope: !27, file: !26, line: 93, baseType: !19, size: 32, offset: 12544)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "battleType", scope: !27, file: !26, line: 94, baseType: !19, size: 32, offset: 12576)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk628", scope: !27, file: !26, line: 95, baseType: !36, size: 64, offset: 12608)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 2)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "dpLimit", scope: !27, file: !26, line: 96, baseType: !19, size: 32, offset: 12672)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "DuelSave", file: !42, line: 315, baseType: !43)
!42 = !DIFile(filename: "src/menu/menu_g_c.c", directory: "/src")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DuelSave", file: !42, line: 308, size: 25216, elements: !44)
!44 = !{!45, !49}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !43, file: !42, line: 309, baseType: !46, size: 24896)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 24896, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 3112)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !43, file: !42, line: 314, baseType: !50, size: 320, offset: 24896)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !43, file: !42, line: 310, size: 320, elements: !51)
!51 = !{!52, !55, !56}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "stageBits", scope: !50, file: !42, line: 311, baseType: !53, size: 64)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !54)
!54 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "bgmBits", scope: !50, file: !42, line: 312, baseType: !9, size: 32, offset: 64)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !50, file: !42, line: 313, baseType: !57, size: 192, offset: 96)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 6)
!60 = !{!0, !61, !67, !72, !74, !79, !81, !83, !88, !93, !98, !100, !105, !110, !115, !120, !122, !124, !126, !128, !130, !132, !134, !139, !141, !143, !145, !150, !152, !157, !162, !164, !166, !168, !170, !172, !177, !179, !181, !183, !186, !188, !190, !192, !197, !199, !201}
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !42, line: 50, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 104, elements: !65)
!64 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!65 = !{!66}
!66 = !DISubrange(count: 13)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !42, line: 55, type: !69, isLocal: true, isDefinition: true)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 112, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 14)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(scope: null, file: !42, line: 58, type: !63, isLocal: true, isDefinition: true)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !42, line: 97, type: !76, isLocal: true, isDefinition: true)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 88, elements: !77)
!77 = !{!78}
!78 = !DISubrange(count: 11)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(scope: null, file: !42, line: 101, type: !69, isLocal: true, isDefinition: true)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !42, line: 101, type: !69, isLocal: true, isDefinition: true)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(scope: null, file: !42, line: 106, type: !85, isLocal: true, isDefinition: true)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 136, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 17)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !42, line: 108, type: !90, isLocal: true, isDefinition: true)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 128, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 16)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(scope: null, file: !42, line: 349, type: !95, isLocal: true, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 120, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 15)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !42, line: 349, type: !90, isLocal: true, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !42, line: 349, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 152, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 19)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !42, line: 349, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 160, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 20)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !42, line: 351, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 168, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 21)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !42, line: 351, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 176, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 22)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !42, line: 361, type: !85, isLocal: true, isDefinition: true)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !42, line: 366, type: !85, isLocal: true, isDefinition: true)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !42, line: 367, type: !90, isLocal: true, isDefinition: true)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !42, line: 371, type: !76, isLocal: true, isDefinition: true)
!128 = !DIGlobalVariableExpression(var: !129, expr: !DIExpression())
!129 = distinct !DIGlobalVariable(scope: null, file: !42, line: 372, type: !85, isLocal: true, isDefinition: true)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !42, line: 373, type: !90, isLocal: true, isDefinition: true)
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(scope: null, file: !42, line: 379, type: !107, isLocal: true, isDefinition: true)
!134 = !DIGlobalVariableExpression(var: !135, expr: !DIExpression())
!135 = distinct !DIGlobalVariable(scope: null, file: !42, line: 383, type: !136, isLocal: true, isDefinition: true)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 72, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 9)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !42, line: 384, type: !90, isLocal: true, isDefinition: true)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(scope: null, file: !42, line: 385, type: !95, isLocal: true, isDefinition: true)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(scope: null, file: !42, line: 389, type: !117, isLocal: true, isDefinition: true)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !42, line: 390, type: !147, isLocal: true, isDefinition: true)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 184, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 23)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !42, line: 391, type: !117, isLocal: true, isDefinition: true)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !42, line: 416, type: !154, isLocal: true, isDefinition: true)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 80, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 10)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !42, line: 431, type: !159, isLocal: true, isDefinition: true)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 96, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 12)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(scope: null, file: !42, line: 431, type: !159, isLocal: true, isDefinition: true)
!164 = !DIGlobalVariableExpression(var: !165, expr: !DIExpression())
!165 = distinct !DIGlobalVariable(scope: null, file: !42, line: 432, type: !90, isLocal: true, isDefinition: true)
!166 = !DIGlobalVariableExpression(var: !167, expr: !DIExpression())
!167 = distinct !DIGlobalVariable(scope: null, file: !42, line: 432, type: !90, isLocal: true, isDefinition: true)
!168 = !DIGlobalVariableExpression(var: !169, expr: !DIExpression())
!169 = distinct !DIGlobalVariable(scope: null, file: !42, line: 434, type: !95, isLocal: true, isDefinition: true)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !42, line: 434, type: !95, isLocal: true, isDefinition: true)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !42, line: 447, type: !174, isLocal: true, isDefinition: true)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 64, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 8)
!177 = !DIGlobalVariableExpression(var: !178, expr: !DIExpression())
!178 = distinct !DIGlobalVariable(scope: null, file: !42, line: 457, type: !63, isLocal: true, isDefinition: true)
!179 = !DIGlobalVariableExpression(var: !180, expr: !DIExpression())
!180 = distinct !DIGlobalVariable(scope: null, file: !42, line: 567, type: !159, isLocal: true, isDefinition: true)
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(scope: null, file: !42, line: 574, type: !63, isLocal: true, isDefinition: true)
!183 = !DIGlobalVariableExpression(var: !184, expr: !DIExpression())
!184 = distinct !DIGlobalVariable(scope: null, file: !42, line: 608, type: !185, isLocal: true, isDefinition: true)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 48, elements: !58)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !42, line: 609, type: !76, isLocal: true, isDefinition: true)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !42, line: 642, type: !174, isLocal: true, isDefinition: true)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(scope: null, file: !42, line: 681, type: !136, isLocal: true, isDefinition: true)
!192 = !DIGlobalVariableExpression(var: !193, expr: !DIExpression())
!193 = distinct !DIGlobalVariable(scope: null, file: !42, line: 694, type: !194, isLocal: true, isDefinition: true)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 144, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 18)
!197 = !DIGlobalVariableExpression(var: !198, expr: !DIExpression())
!198 = distinct !DIGlobalVariable(scope: null, file: !42, line: 737, type: !90, isLocal: true, isDefinition: true)
!199 = !DIGlobalVariableExpression(var: !200, expr: !DIExpression())
!200 = distinct !DIGlobalVariable(scope: null, file: !42, line: 780, type: !136, isLocal: true, isDefinition: true)
!201 = !DIGlobalVariableExpression(var: !202, expr: !DIExpression())
!202 = distinct !DIGlobalVariable(scope: null, file: !42, line: 837, type: !90, isLocal: true, isDefinition: true)
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !204, size: 32)
!204 = !DIDerivedType(tag: DW_TAG_typedef, name: "DuelMenu", file: !26, line: 145, baseType: !205)
!205 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DuelMenu", file: !26, line: 116, size: 3232, elements: !206)
!206 = !{!207, !208, !209, !211, !212, !213, !227, !228, !232, !233, !234, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !250, !251, !252, !256, !257}
!207 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !205, file: !26, line: 117, baseType: !8, size: 32)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !205, file: !26, line: 118, baseType: !8, size: 32, offset: 32)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !205, file: !26, line: 119, baseType: !210, size: 32, offset: 64)
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !205, file: !26, line: 120, baseType: !210, size: 32, offset: 96)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "setText", scope: !205, file: !26, line: 121, baseType: !210, size: 32, offset: 128)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !205, file: !26, line: 122, baseType: !214, size: 352, offset: 160)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !215, size: 352, elements: !225)
!215 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !14, line: 27, baseType: !216)
!216 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !14, line: 20, size: 352, elements: !217)
!217 = !{!218, !219, !221, !222, !223, !224}
!218 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !216, file: !14, line: 21, baseType: !11, size: 32)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !216, file: !14, line: 22, baseType: !220, size: 32, offset: 32)
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 32)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !216, file: !14, line: 23, baseType: !9, size: 32, offset: 64)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !216, file: !14, line: 24, baseType: !9, size: 32, offset: 96)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !216, file: !14, line: 25, baseType: !9, size: 32, offset: 128)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !216, file: !14, line: 26, baseType: !57, size: 192, offset: 160)
!225 = !{!226}
!226 = !DISubrange(count: 1)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !205, file: !26, line: 123, baseType: !210, size: 32, offset: 512)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !205, file: !26, line: 124, baseType: !229, size: 1568, offset: 544)
!229 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 1568, elements: !230)
!230 = !{!231}
!231 = !DISubrange(count: 49)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "setRes", scope: !205, file: !26, line: 125, baseType: !12, size: 32, offset: 2112)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !205, file: !26, line: 126, baseType: !19, size: 32, offset: 2144)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "sel", scope: !205, file: !26, line: 127, baseType: !235, size: 160, offset: 2176)
!235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 160, elements: !236)
!236 = !{!237}
!237 = !DISubrange(count: 5)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !205, file: !26, line: 128, baseType: !19, size: 32, offset: 2336)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !205, file: !26, line: 129, baseType: !19, size: 32, offset: 2368)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !205, file: !26, line: 130, baseType: !19, size: 32, offset: 2400)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !205, file: !26, line: 131, baseType: !19, size: 32, offset: 2432)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !205, file: !26, line: 132, baseType: !19, size: 32, offset: 2464)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "column", scope: !205, file: !26, line: 133, baseType: !19, size: 32, offset: 2496)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !205, file: !26, line: 134, baseType: !36, size: 64, offset: 2528)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "valueCount", scope: !205, file: !26, line: 135, baseType: !19, size: 32, offset: 2592)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "startState", scope: !205, file: !26, line: 136, baseType: !19, size: 32, offset: 2624)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "talker", scope: !205, file: !26, line: 137, baseType: !19, size: 32, offset: 2656)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !205, file: !26, line: 138, baseType: !36, size: 64, offset: 2688)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !205, file: !26, line: 139, baseType: !36, size: 64, offset: 2752)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "iconTimer", scope: !205, file: !26, line: 140, baseType: !19, size: 32, offset: 2816)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "iconFrame", scope: !205, file: !26, line: 141, baseType: !19, size: 32, offset: 2848)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "smoke", scope: !205, file: !26, line: 142, baseType: !253, size: 192, offset: 2880)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !254, size: 192, elements: !58)
!254 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !255)
!255 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "cloud", scope: !205, file: !26, line: 143, baseType: !254, size: 32, offset: 3072)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "reset", scope: !205, file: !26, line: 144, baseType: !258, size: 128, offset: 3104)
!258 = !DIDerivedType(tag: DW_TAG_typedef, name: "DuelReset", file: !26, line: 114, baseType: !259)
!259 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DuelReset", file: !26, line: 109, size: 128, elements: !260)
!260 = !{!261, !262, !263, !264}
!261 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !259, file: !26, line: 110, baseType: !19, size: 32)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "answer", scope: !259, file: !26, line: 111, baseType: !19, size: 32, offset: 32)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !259, file: !26, line: 112, baseType: !19, size: 32, offset: 64)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "msg", scope: !259, file: !26, line: 113, baseType: !19, size: 32, offset: 96)
!265 = !{i32 7, !"Dwarf Version", i32 4}
!266 = !{i32 2, !"Debug Info Version", i32 3}
!267 = !{i32 1, !"wchar_size", i32 2}
!268 = !{i32 8, !"PIC Level", i32 2}
!269 = !{i32 7, !"uwtable", i32 2}
!270 = !{i32 1, !"MaxTLSAlign", i32 65536}
!271 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!272 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!273 = distinct !DISubprogram(name: "DuelMenu_Idle", scope: !42, file: !42, line: 23, type: !274, scopeLine: 23, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!274 = !DISubroutineType(types: !275)
!275 = !{null}
!276 = !DILocation(line: 24, column: 5, scope: !273)
!277 = !DILocation(line: 24, column: 16, scope: !273)
!278 = !DILocation(line: 24, column: 20, scope: !273)
!279 = !DILocation(line: 24, column: 20, scope: !273, atomGroup: 1, atomRank: 2)
!280 = !DILocation(line: 24, column: 20, scope: !273, atomGroup: 1, atomRank: 1)
!281 = !DILocation(line: 25, column: 9, scope: !282)
!282 = distinct !DILexicalBlock(scope: !273, file: !42, line: 25, column: 9)
!283 = !DILocation(line: 25, column: 20, scope: !282)
!284 = !DILocation(line: 25, column: 25, scope: !282, atomGroup: 2, atomRank: 2)
!285 = !DILocation(line: 25, column: 25, scope: !282, atomGroup: 2, atomRank: 1)
!286 = !DILocation(line: 26, column: 20, scope: !287)
!287 = distinct !DILexicalBlock(scope: !282, file: !42, line: 25, column: 35)
!288 = !DILocation(line: 26, column: 27, scope: !287, atomGroup: 3, atomRank: 1)
!289 = !DILocation(line: 26, column: 32, scope: !287)
!290 = !DILocation(line: 26, column: 43, scope: !287)
!291 = !DILocation(line: 26, column: 53, scope: !287, atomGroup: 4, atomRank: 1)
!292 = !DILocation(line: 26, column: 81, scope: !287)
!293 = !DILocation(line: 26, column: 92, scope: !287)
!294 = !DILocation(line: 26, column: 122, scope: !287)
!295 = !DILocation(line: 26, column: 58, scope: !287)
!296 = !DILocation(line: 27, column: 9, scope: !287)
!297 = !DILocation(line: 27, column: 20, scope: !287)
!298 = !DILocation(line: 27, column: 25, scope: !287, atomGroup: 5, atomRank: 1)
!299 = !DILocation(line: 28, column: 5, scope: !287)
!300 = !DILocation(line: 29, column: 1, scope: !273, atomGroup: 6, atomRank: 1)
!301 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !14, file: !14, line: 127, type: !302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!302 = !DISubroutineType(types: !303)
!303 = !{null, !304, !19, !19}
!304 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!305 = distinct !DISubprogram(name: "DuelMenu_ShowValues", scope: !42, file: !42, line: 38, type: !306, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !308, keyInstructions: true)
!306 = !DISubroutineType(types: !307)
!307 = !{null, !19, !19}
!308 = !{!309, !310, !311, !317, !326, !330, !331, !333, !334}
!309 = !DILocalVariable(name: "item", arg: 1, scope: !305, file: !42, line: 38, type: !19)
!310 = !DILocalVariable(name: "show", arg: 2, scope: !305, file: !42, line: 38, type: !19)
!311 = !DILocalVariable(name: "ref", scope: !305, file: !42, line: 39, type: !312)
!312 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !14, line: 35, baseType: !313)
!313 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !14, line: 32, size: 64, elements: !314)
!314 = !{!315, !316}
!315 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !313, file: !14, line: 33, baseType: !19, size: 32)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !313, file: !14, line: 34, baseType: !19, size: 32, offset: 32)
!317 = !DILocalVariable(name: "uv", scope: !305, file: !42, line: 40, type: !318)
!318 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !14, line: 44, baseType: !319)
!319 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !14, line: 38, size: 160, elements: !320)
!320 = !{!321, !322, !323, !324, !325}
!321 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !319, file: !14, line: 39, baseType: !19, size: 32)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !319, file: !14, line: 40, baseType: !19, size: 32, offset: 32)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !319, file: !14, line: 41, baseType: !19, size: 32, offset: 64)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !319, file: !14, line: 42, baseType: !19, size: 32, offset: 96)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !319, file: !14, line: 43, baseType: !19, size: 32, offset: 128)
!326 = !DILocalVariable(name: "name", scope: !305, file: !42, line: 41, type: !327)
!327 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 512, elements: !328)
!328 = !{!329}
!329 = !DISubrange(count: 64)
!330 = !DILocalVariable(name: "sub", scope: !305, file: !42, line: 42, type: !327)
!331 = !DILocalVariable(name: "flash", scope: !305, file: !42, line: 43, type: !332)
!332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !215, size: 32)
!333 = !DILocalVariable(name: "i", scope: !305, file: !42, line: 44, type: !19)
!334 = !DILocalVariable(name: "j", scope: !305, file: !42, line: 45, type: !19)
!335 = distinct !DIAssignID()
!336 = !DILocation(line: 0, scope: !305)
!337 = distinct !DIAssignID()
!338 = distinct !DIAssignID()
!339 = distinct !DIAssignID()
!340 = !DILocation(line: 39, column: 5, scope: !305)
!341 = !DILocation(line: 40, column: 5, scope: !305)
!342 = !DILocation(line: 41, column: 5, scope: !305)
!343 = !DILocation(line: 42, column: 5, scope: !305)
!344 = !DILocation(line: 43, column: 38, scope: !305)
!345 = !DILocation(line: 43, column: 49, scope: !305)
!346 = !DILocation(line: 47, column: 5, scope: !305, atomGroup: 2, atomRank: 1)
!347 = !DILocation(line: 116, column: 13, scope: !348)
!348 = distinct !DILexicalBlock(scope: !349, file: !42, line: 115, column: 33)
!349 = distinct !DILexicalBlock(scope: !350, file: !42, line: 115, column: 9)
!350 = distinct !DILexicalBlock(scope: !305, file: !42, line: 47, column: 19)
!351 = !DILocation(line: 117, column: 13, scope: !348)
!352 = !DILocation(line: 118, column: 13, scope: !348)
!353 = !DILocation(line: 119, column: 17, scope: !354, atomGroup: 55, atomRank: 1)
!354 = distinct !DILexicalBlock(scope: !348, file: !42, line: 119, column: 17)
!355 = !DILocation(line: 81, column: 9, scope: !350, atomGroup: 154, atomRank: 1)
!356 = !DILocation(line: 65, column: 9, scope: !350, atomGroup: 156, atomRank: 1)
!357 = !DILocation(line: 49, column: 9, scope: !350, atomGroup: 158, atomRank: 1)
!358 = !DILocation(line: 50, column: 55, scope: !359)
!359 = distinct !DILexicalBlock(scope: !360, file: !42, line: 49, column: 33)
!360 = distinct !DILexicalBlock(scope: !350, file: !42, line: 49, column: 9)
!361 = !DILocation(line: 50, column: 13, scope: !359)
!362 = !DILocation(line: 51, column: 13, scope: !359)
!363 = !DILocation(line: 52, column: 13, scope: !359)
!364 = !DILocation(line: 53, column: 17, scope: !365, atomGroup: 6, atomRank: 1)
!365 = distinct !DILexicalBlock(scope: !359, file: !42, line: 53, column: 17)
!366 = !DILocation(line: 54, column: 29, scope: !367, atomGroup: 7, atomRank: 2)
!367 = distinct !DILexicalBlock(scope: !365, file: !42, line: 53, column: 23)
!368 = !DILocation(line: 54, column: 23, scope: !367, atomGroup: 7, atomRank: 1)
!369 = distinct !DIAssignID()
!370 = !DILocation(line: 54, column: 51, scope: !367, atomGroup: 8, atomRank: 2)
!371 = !DILocation(line: 54, column: 43, scope: !367, atomGroup: 8, atomRank: 1)
!372 = distinct !DIAssignID()
!373 = !DILocation(line: 54, column: 65, scope: !367, atomGroup: 9, atomRank: 1)
!374 = distinct !DIAssignID()
!375 = !DILocation(line: 54, column: 76, scope: !367, atomGroup: 10, atomRank: 1)
!376 = distinct !DIAssignID()
!377 = !DILocation(line: 55, column: 17, scope: !367)
!378 = !DILocation(line: 56, column: 17, scope: !367)
!379 = !DILocation(line: 57, column: 17, scope: !367)
!380 = !DILocation(line: 58, column: 17, scope: !367)
!381 = !DILocation(line: 59, column: 17, scope: !367)
!382 = !DILocation(line: 60, column: 17, scope: !367)
!383 = !DILocation(line: 61, column: 13, scope: !367)
!384 = !DILocation(line: 49, column: 23, scope: !360, atomGroup: 4, atomRank: 1)
!385 = !DILocation(line: 49, column: 9, scope: !350, atomGroup: 5, atomRank: 1)
!386 = distinct !{!386, !387, !388}
!387 = !DILocation(line: 49, column: 9, scope: !350)
!388 = !DILocation(line: 62, column: 9, scope: !350)
!389 = !DILocation(line: 66, column: 55, scope: !390)
!390 = distinct !DILexicalBlock(scope: !391, file: !42, line: 65, column: 33)
!391 = distinct !DILexicalBlock(scope: !350, file: !42, line: 65, column: 9)
!392 = !DILocation(line: 66, column: 13, scope: !390)
!393 = !DILocation(line: 67, column: 13, scope: !390)
!394 = !DILocation(line: 68, column: 13, scope: !390)
!395 = !DILocation(line: 69, column: 17, scope: !396, atomGroup: 17, atomRank: 1)
!396 = distinct !DILexicalBlock(scope: !390, file: !42, line: 69, column: 17)
!397 = !DILocation(line: 70, column: 29, scope: !398, atomGroup: 18, atomRank: 2)
!398 = distinct !DILexicalBlock(scope: !396, file: !42, line: 69, column: 23)
!399 = !DILocation(line: 70, column: 23, scope: !398, atomGroup: 18, atomRank: 1)
!400 = distinct !DIAssignID()
!401 = !DILocation(line: 70, column: 51, scope: !398, atomGroup: 19, atomRank: 2)
!402 = !DILocation(line: 70, column: 43, scope: !398, atomGroup: 19, atomRank: 1)
!403 = distinct !DIAssignID()
!404 = !DILocation(line: 70, column: 65, scope: !398, atomGroup: 20, atomRank: 1)
!405 = distinct !DIAssignID()
!406 = !DILocation(line: 70, column: 76, scope: !398, atomGroup: 21, atomRank: 1)
!407 = distinct !DIAssignID()
!408 = !DILocation(line: 71, column: 17, scope: !398)
!409 = !DILocation(line: 72, column: 17, scope: !398)
!410 = !DILocation(line: 73, column: 17, scope: !398)
!411 = !DILocation(line: 74, column: 17, scope: !398)
!412 = !DILocation(line: 75, column: 17, scope: !398)
!413 = !DILocation(line: 76, column: 17, scope: !398)
!414 = !DILocation(line: 77, column: 13, scope: !398)
!415 = !DILocation(line: 65, column: 23, scope: !391, atomGroup: 15, atomRank: 1)
!416 = !DILocation(line: 65, column: 9, scope: !350, atomGroup: 16, atomRank: 1)
!417 = distinct !{!417, !418, !419}
!418 = !DILocation(line: 65, column: 9, scope: !350)
!419 = !DILocation(line: 78, column: 9, scope: !350)
!420 = !DILocation(line: 82, column: 55, scope: !421)
!421 = distinct !DILexicalBlock(scope: !422, file: !42, line: 81, column: 33)
!422 = distinct !DILexicalBlock(scope: !350, file: !42, line: 81, column: 9)
!423 = !DILocation(line: 82, column: 13, scope: !421)
!424 = !DILocation(line: 83, column: 13, scope: !421)
!425 = !DILocation(line: 84, column: 13, scope: !421)
!426 = !DILocation(line: 85, column: 17, scope: !427, atomGroup: 28, atomRank: 1)
!427 = distinct !DILexicalBlock(scope: !421, file: !42, line: 85, column: 17)
!428 = !DILocation(line: 86, column: 29, scope: !429, atomGroup: 29, atomRank: 2)
!429 = distinct !DILexicalBlock(scope: !427, file: !42, line: 85, column: 23)
!430 = !DILocation(line: 86, column: 23, scope: !429, atomGroup: 29, atomRank: 1)
!431 = distinct !DIAssignID()
!432 = !DILocation(line: 86, column: 51, scope: !429, atomGroup: 30, atomRank: 2)
!433 = !DILocation(line: 86, column: 43, scope: !429, atomGroup: 30, atomRank: 1)
!434 = distinct !DIAssignID()
!435 = !DILocation(line: 86, column: 65, scope: !429, atomGroup: 31, atomRank: 1)
!436 = distinct !DIAssignID()
!437 = !DILocation(line: 86, column: 76, scope: !429, atomGroup: 32, atomRank: 1)
!438 = distinct !DIAssignID()
!439 = !DILocation(line: 87, column: 17, scope: !429)
!440 = !DILocation(line: 88, column: 17, scope: !429)
!441 = !DILocation(line: 89, column: 17, scope: !429)
!442 = !DILocation(line: 90, column: 17, scope: !429)
!443 = !DILocation(line: 91, column: 17, scope: !429)
!444 = !DILocation(line: 92, column: 17, scope: !429)
!445 = !DILocation(line: 93, column: 13, scope: !429)
!446 = !DILocation(line: 81, column: 23, scope: !422, atomGroup: 26, atomRank: 1)
!447 = !DILocation(line: 81, column: 9, scope: !350, atomGroup: 27, atomRank: 1)
!448 = distinct !{!448, !449, !450}
!449 = !DILocation(line: 81, column: 9, scope: !350)
!450 = !DILocation(line: 94, column: 9, scope: !350)
!451 = !DILocation(line: 97, column: 25, scope: !350)
!452 = !DILocation(line: 97, column: 9, scope: !350)
!453 = !DILocation(line: 98, column: 44, scope: !350)
!454 = !DILocation(line: 98, column: 9, scope: !350)
!455 = !DILocation(line: 99, column: 9, scope: !350, atomGroup: 152, atomRank: 1)
!456 = !DILocation(line: 101, column: 17, scope: !457)
!457 = distinct !DILexicalBlock(scope: !458, file: !42, line: 100, column: 37)
!458 = distinct !DILexicalBlock(scope: !459, file: !42, line: 100, column: 13)
!459 = distinct !DILexicalBlock(scope: !460, file: !42, line: 99, column: 33)
!460 = distinct !DILexicalBlock(scope: !350, file: !42, line: 99, column: 9)
!461 = !DILocation(line: 102, column: 17, scope: !457)
!462 = !DILocation(line: 103, column: 17, scope: !457)
!463 = !DILocation(line: 104, column: 21, scope: !464, atomGroup: 42, atomRank: 1)
!464 = distinct !DILexicalBlock(scope: !457, file: !42, line: 104, column: 21)
!465 = !DILocation(line: 105, column: 27, scope: !466, atomGroup: 43, atomRank: 1)
!466 = distinct !DILexicalBlock(scope: !464, file: !42, line: 104, column: 27)
!467 = distinct !DIAssignID()
!468 = !DILocation(line: 105, column: 47, scope: !466, atomGroup: 44, atomRank: 1)
!469 = distinct !DIAssignID()
!470 = !DILocation(line: 105, column: 69, scope: !466, atomGroup: 45, atomRank: 1)
!471 = distinct !DIAssignID()
!472 = !DILocation(line: 105, column: 80, scope: !466, atomGroup: 46, atomRank: 1)
!473 = distinct !DIAssignID()
!474 = !DILocation(line: 106, column: 21, scope: !466)
!475 = !DILocation(line: 107, column: 21, scope: !466)
!476 = !DILocation(line: 108, column: 21, scope: !466)
!477 = !DILocation(line: 109, column: 21, scope: !466)
!478 = !DILocation(line: 105, column: 27, scope: !466, atomGroup: 167, atomRank: 1)
!479 = !DILocation(line: 105, column: 47, scope: !466, atomGroup: 168, atomRank: 1)
!480 = !DILocation(line: 105, column: 69, scope: !466, atomGroup: 169, atomRank: 1)
!481 = !DILocation(line: 105, column: 80, scope: !466, atomGroup: 170, atomRank: 1)
!482 = !DILocation(line: 110, column: 17, scope: !466)
!483 = !DILocation(line: 104, column: 21, scope: !464, atomGroup: 166, atomRank: 1)
!484 = !DILocation(line: 99, column: 9, scope: !350, atomGroup: 38, atomRank: 1)
!485 = distinct !{!485, !486, !487}
!486 = !DILocation(line: 99, column: 9, scope: !350)
!487 = !DILocation(line: 112, column: 9, scope: !350)
!488 = !DILocation(line: 120, column: 23, scope: !489, atomGroup: 56, atomRank: 1)
!489 = distinct !DILexicalBlock(scope: !354, file: !42, line: 119, column: 23)
!490 = distinct !DIAssignID()
!491 = !DILocation(line: 120, column: 43, scope: !489, atomGroup: 57, atomRank: 1)
!492 = distinct !DIAssignID()
!493 = !DILocation(line: 120, column: 65, scope: !489, atomGroup: 58, atomRank: 1)
!494 = distinct !DIAssignID()
!495 = !DILocation(line: 120, column: 76, scope: !489, atomGroup: 59, atomRank: 1)
!496 = distinct !DIAssignID()
!497 = !DILocation(line: 121, column: 17, scope: !489)
!498 = !DILocation(line: 122, column: 17, scope: !489)
!499 = !DILocation(line: 123, column: 17, scope: !489)
!500 = !DILocation(line: 124, column: 17, scope: !489)
!501 = !DILocation(line: 120, column: 23, scope: !489, atomGroup: 160, atomRank: 1)
!502 = !DILocation(line: 120, column: 43, scope: !489, atomGroup: 161, atomRank: 1)
!503 = !DILocation(line: 120, column: 65, scope: !489, atomGroup: 162, atomRank: 1)
!504 = !DILocation(line: 120, column: 76, scope: !489, atomGroup: 163, atomRank: 1)
!505 = !DILocation(line: 125, column: 13, scope: !489)
!506 = !DILocation(line: 119, column: 17, scope: !354, atomGroup: 159, atomRank: 1)
!507 = !DILocation(line: 129, column: 1, scope: !305)
!508 = !DILocation(line: 129, column: 1, scope: !305, atomGroup: 63, atomRank: 1)
!509 = !DISubprogram(name: "sprintf", scope: !14, file: !14, line: 87, type: !510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!510 = !DISubroutineType(types: !511)
!511 = !{!19, !512, !513, null}
!512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!513 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !514, size: 64)
!514 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !64)
!515 = !DISubprogram(name: "Flash_FindLabel", scope: !14, file: !14, line: 105, type: !516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!516 = !DISubroutineType(types: !517)
!517 = !{null, !518, !512, !512, !519}
!518 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !215, size: 64)
!519 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !312, size: 64)
!520 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !14, file: !14, line: 107, type: !521, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!521 = !DISubroutineType(types: !522)
!522 = !{null, !518, !519, !19, !19}
!523 = !DISubprogram(name: "Flash_ClipSetUv", scope: !14, file: !14, line: 108, type: !524, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!524 = !DISubroutineType(types: !525)
!525 = !{null, !518, !519, !526}
!526 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !318, size: 64)
!527 = distinct !DISubprogram(name: "DuelMenu_SetupValue", scope: !42, file: !42, line: 132, type: !274, scopeLine: 132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!528 = !DILocation(line: 133, column: 13, scope: !527)
!529 = !DILocation(line: 133, column: 13, scope: !527, atomGroup: 1, atomRank: 2)
!530 = !DILocation(line: 133, column: 5, scope: !527, atomGroup: 1, atomRank: 1)
!531 = !DILocation(line: 135, column: 20, scope: !532)
!532 = distinct !DILexicalBlock(scope: !527, file: !42, line: 133, column: 32)
!533 = !DILocation(line: 135, column: 25, scope: !532, atomGroup: 2, atomRank: 1)
!534 = !DILocation(line: 136, column: 9, scope: !532)
!535 = !DILocation(line: 136, column: 20, scope: !532)
!536 = !DILocation(line: 136, column: 31, scope: !532, atomGroup: 3, atomRank: 1)
!537 = !DILocation(line: 137, column: 9, scope: !532)
!538 = !DILocation(line: 137, column: 20, scope: !532)
!539 = !DILocation(line: 137, column: 27, scope: !532, atomGroup: 4, atomRank: 1)
!540 = !DILocation(line: 138, column: 31, scope: !532)
!541 = !DILocation(line: 138, column: 42, scope: !532)
!542 = !DILocation(line: 138, column: 47, scope: !532)
!543 = !DILocation(line: 138, column: 58, scope: !532)
!544 = !DILocation(line: 138, column: 31, scope: !532, atomGroup: 5, atomRank: 2)
!545 = !DILocation(line: 138, column: 20, scope: !532)
!546 = !DILocation(line: 138, column: 29, scope: !532, atomGroup: 5, atomRank: 1)
!547 = !DILocation(line: 139, column: 9, scope: !532)
!548 = !DILocation(line: 139, column: 29, scope: !532, atomGroup: 6, atomRank: 1)
!549 = !DILocation(line: 140, column: 32, scope: !532)
!550 = !DILocation(line: 140, column: 43, scope: !532)
!551 = !DILocation(line: 140, column: 52, scope: !532)
!552 = !DILocation(line: 140, column: 56, scope: !532, atomGroup: 7, atomRank: 2)
!553 = !DILocation(line: 140, column: 9, scope: !532)
!554 = !DILocation(line: 140, column: 28, scope: !532, atomGroup: 7, atomRank: 1)
!555 = !DILocation(line: 141, column: 9, scope: !532)
!556 = !DILocation(line: 142, column: 9, scope: !532, atomGroup: 9, atomRank: 1)
!557 = !DILocation(line: 144, column: 20, scope: !532)
!558 = !DILocation(line: 144, column: 25, scope: !532, atomGroup: 10, atomRank: 1)
!559 = !DILocation(line: 145, column: 9, scope: !532)
!560 = !DILocation(line: 145, column: 20, scope: !532)
!561 = !DILocation(line: 145, column: 31, scope: !532, atomGroup: 11, atomRank: 1)
!562 = !DILocation(line: 146, column: 9, scope: !532)
!563 = !DILocation(line: 146, column: 20, scope: !532)
!564 = !DILocation(line: 146, column: 27, scope: !532, atomGroup: 12, atomRank: 1)
!565 = !DILocation(line: 147, column: 31, scope: !532)
!566 = !DILocation(line: 147, column: 42, scope: !532)
!567 = !DILocation(line: 147, column: 47, scope: !532)
!568 = !DILocation(line: 147, column: 58, scope: !532)
!569 = !DILocation(line: 147, column: 31, scope: !532, atomGroup: 13, atomRank: 2)
!570 = !DILocation(line: 147, column: 20, scope: !532)
!571 = !DILocation(line: 147, column: 29, scope: !532, atomGroup: 13, atomRank: 1)
!572 = !DILocation(line: 148, column: 9, scope: !532)
!573 = !DILocation(line: 148, column: 29, scope: !532, atomGroup: 14, atomRank: 1)
!574 = !DILocation(line: 149, column: 32, scope: !532)
!575 = !DILocation(line: 149, column: 43, scope: !532)
!576 = !DILocation(line: 149, column: 52, scope: !532)
!577 = !DILocation(line: 149, column: 56, scope: !532, atomGroup: 15, atomRank: 2)
!578 = !DILocation(line: 149, column: 9, scope: !532)
!579 = !DILocation(line: 149, column: 28, scope: !532, atomGroup: 15, atomRank: 1)
!580 = !DILocation(line: 150, column: 9, scope: !532)
!581 = !DILocation(line: 151, column: 9, scope: !532, atomGroup: 17, atomRank: 1)
!582 = !DILocation(line: 153, column: 20, scope: !532)
!583 = !DILocation(line: 153, column: 25, scope: !532, atomGroup: 18, atomRank: 1)
!584 = !DILocation(line: 154, column: 9, scope: !532)
!585 = !DILocation(line: 154, column: 20, scope: !532)
!586 = !DILocation(line: 154, column: 31, scope: !532, atomGroup: 19, atomRank: 1)
!587 = !DILocation(line: 155, column: 9, scope: !532)
!588 = !DILocation(line: 155, column: 20, scope: !532)
!589 = !DILocation(line: 155, column: 27, scope: !532, atomGroup: 20, atomRank: 1)
!590 = !DILocation(line: 156, column: 31, scope: !532)
!591 = !DILocation(line: 156, column: 42, scope: !532)
!592 = !DILocation(line: 156, column: 47, scope: !532)
!593 = !DILocation(line: 156, column: 58, scope: !532)
!594 = !DILocation(line: 156, column: 31, scope: !532, atomGroup: 21, atomRank: 2)
!595 = !DILocation(line: 156, column: 20, scope: !532)
!596 = !DILocation(line: 156, column: 29, scope: !532, atomGroup: 21, atomRank: 1)
!597 = !DILocation(line: 157, column: 9, scope: !532)
!598 = !DILocation(line: 157, column: 29, scope: !532, atomGroup: 22, atomRank: 1)
!599 = !DILocation(line: 158, column: 32, scope: !532)
!600 = !DILocation(line: 158, column: 43, scope: !532)
!601 = !DILocation(line: 158, column: 52, scope: !532)
!602 = !DILocation(line: 158, column: 56, scope: !532, atomGroup: 23, atomRank: 2)
!603 = !DILocation(line: 158, column: 9, scope: !532)
!604 = !DILocation(line: 158, column: 28, scope: !532, atomGroup: 23, atomRank: 1)
!605 = !DILocation(line: 159, column: 9, scope: !532)
!606 = !DILocation(line: 160, column: 9, scope: !532, atomGroup: 25, atomRank: 1)
!607 = !DILocation(line: 162, column: 20, scope: !532)
!608 = !DILocation(line: 162, column: 25, scope: !532, atomGroup: 26, atomRank: 1)
!609 = !DILocation(line: 163, column: 9, scope: !532)
!610 = !DILocation(line: 163, column: 20, scope: !532)
!611 = !DILocation(line: 163, column: 31, scope: !532, atomGroup: 27, atomRank: 1)
!612 = !DILocation(line: 164, column: 9, scope: !532)
!613 = !DILocation(line: 164, column: 20, scope: !532)
!614 = !DILocation(line: 164, column: 27, scope: !532, atomGroup: 28, atomRank: 1)
!615 = !DILocation(line: 165, column: 31, scope: !532)
!616 = !DILocation(line: 165, column: 42, scope: !532)
!617 = !DILocation(line: 165, column: 47, scope: !532)
!618 = !DILocation(line: 165, column: 58, scope: !532)
!619 = !DILocation(line: 165, column: 31, scope: !532, atomGroup: 29, atomRank: 2)
!620 = !DILocation(line: 165, column: 20, scope: !532)
!621 = !DILocation(line: 165, column: 29, scope: !532, atomGroup: 29, atomRank: 1)
!622 = !DILocation(line: 166, column: 31, scope: !532)
!623 = !DILocation(line: 166, column: 47, scope: !532)
!624 = !DILocation(line: 166, column: 58, scope: !532)
!625 = !DILocation(line: 166, column: 31, scope: !532, atomGroup: 30, atomRank: 2)
!626 = !DILocation(line: 166, column: 9, scope: !532)
!627 = !DILocation(line: 166, column: 29, scope: !532, atomGroup: 30, atomRank: 1)
!628 = !DILocation(line: 167, column: 9, scope: !532)
!629 = !DILocation(line: 167, column: 28, scope: !532, atomGroup: 31, atomRank: 1)
!630 = !DILocation(line: 168, column: 32, scope: !532)
!631 = !DILocation(line: 168, column: 43, scope: !532)
!632 = !DILocation(line: 168, column: 52, scope: !532)
!633 = !DILocation(line: 168, column: 56, scope: !532, atomGroup: 32, atomRank: 2)
!634 = !DILocation(line: 169, column: 9, scope: !532, atomGroup: 33, atomRank: 1)
!635 = !DILocation(line: 171, column: 20, scope: !532)
!636 = !DILocation(line: 171, column: 25, scope: !532, atomGroup: 34, atomRank: 1)
!637 = !DILocation(line: 172, column: 9, scope: !532)
!638 = !DILocation(line: 172, column: 20, scope: !532)
!639 = !DILocation(line: 172, column: 31, scope: !532, atomGroup: 35, atomRank: 1)
!640 = !DILocation(line: 173, column: 9, scope: !532)
!641 = !DILocation(line: 173, column: 20, scope: !532)
!642 = !DILocation(line: 173, column: 27, scope: !532, atomGroup: 36, atomRank: 1)
!643 = !DILocation(line: 174, column: 31, scope: !532)
!644 = !DILocation(line: 174, column: 42, scope: !532)
!645 = !DILocation(line: 174, column: 47, scope: !532)
!646 = !DILocation(line: 174, column: 58, scope: !532)
!647 = !DILocation(line: 174, column: 31, scope: !532, atomGroup: 37, atomRank: 2)
!648 = !DILocation(line: 174, column: 20, scope: !532)
!649 = !DILocation(line: 174, column: 29, scope: !532, atomGroup: 37, atomRank: 1)
!650 = !DILocation(line: 175, column: 9, scope: !532)
!651 = !DILocation(line: 175, column: 29, scope: !532, atomGroup: 38, atomRank: 1)
!652 = !DILocation(line: 176, column: 9, scope: !532)
!653 = !DILocation(line: 176, column: 28, scope: !532, atomGroup: 39, atomRank: 1)
!654 = !DILocation(line: 177, column: 32, scope: !532)
!655 = !DILocation(line: 177, column: 43, scope: !532)
!656 = !DILocation(line: 177, column: 52, scope: !532)
!657 = !DILocation(line: 177, column: 56, scope: !532, atomGroup: 40, atomRank: 2)
!658 = !DILocation(line: 178, column: 9, scope: !532, atomGroup: 41, atomRank: 1)
!659 = !DILocation(line: 0, scope: !532)
!660 = !DILocation(line: 180, column: 1, scope: !527, atomGroup: 42, atomRank: 1)
!661 = distinct !DISubprogram(name: "DuelMenu_Init", scope: !42, file: !42, line: 188, type: !662, scopeLine: 188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !664, keyInstructions: true)
!662 = !DISubroutineType(types: !663)
!663 = !{null, !19}
!664 = !{!665, !666, !667}
!665 = !DILocalVariable(name: "section", arg: 1, scope: !661, file: !42, line: 188, type: !19)
!666 = !DILocalVariable(name: "res", scope: !661, file: !42, line: 189, type: !12)
!667 = !DILocalVariable(name: "i", scope: !661, file: !42, line: 190, type: !19)
!668 = distinct !DIAssignID()
!669 = !DILocation(line: 0, scope: !661)
!670 = !DILocation(line: 189, column: 5, scope: !661)
!671 = distinct !DIAssignID()
!672 = !DILocation(line: 192, column: 17, scope: !661, atomGroup: 2, atomRank: 3)
!673 = !DILocation(line: 192, column: 17, scope: !661, atomGroup: 2, atomRank: 2)
!674 = !DILocation(line: 192, column: 15, scope: !661, atomGroup: 2, atomRank: 1)
!675 = !DILocation(line: 193, column: 5, scope: !661)
!676 = !DILocation(line: 194, column: 70, scope: !661)
!677 = !DILocation(line: 194, column: 85, scope: !661)
!678 = !DILocation(line: 194, column: 137, scope: !661)
!679 = !DILocation(line: 194, column: 81, scope: !661, atomGroup: 3, atomRank: 2)
!680 = !DILocation(line: 194, column: 5, scope: !661)
!681 = !DILocation(line: 194, column: 21, scope: !661, atomGroup: 3, atomRank: 1)
!682 = !DILocation(line: 195, column: 36, scope: !661)
!683 = !DILocation(line: 195, column: 47, scope: !661)
!684 = !DILocation(line: 195, column: 22, scope: !661, atomGroup: 4, atomRank: 3)
!685 = !DILocation(line: 195, column: 22, scope: !661, atomGroup: 4, atomRank: 2)
!686 = !DILocation(line: 195, column: 5, scope: !661)
!687 = !DILocation(line: 195, column: 16, scope: !661)
!688 = !DILocation(line: 195, column: 20, scope: !661, atomGroup: 4, atomRank: 1)
!689 = !DILocation(line: 196, column: 62, scope: !661)
!690 = !DILocation(line: 196, column: 73, scope: !661)
!691 = !DILocation(line: 196, column: 82, scope: !661)
!692 = !DILocation(line: 196, column: 133, scope: !661)
!693 = !DILocation(line: 196, column: 78, scope: !661, atomGroup: 5, atomRank: 2)
!694 = !DILocation(line: 196, column: 9, scope: !661, atomGroup: 5, atomRank: 1)
!695 = distinct !DIAssignID()
!696 = !DILocation(line: 196, column: 167, scope: !661)
!697 = !DILocation(line: 196, column: 141, scope: !661)
!698 = !DILocation(line: 197, column: 21, scope: !661, atomGroup: 6, atomRank: 2)
!699 = !DILocation(line: 197, column: 5, scope: !661)
!700 = !DILocation(line: 197, column: 16, scope: !661)
!701 = !DILocation(line: 197, column: 19, scope: !661, atomGroup: 6, atomRank: 1)
!702 = !DILocation(line: 198, column: 62, scope: !661)
!703 = !DILocation(line: 198, column: 73, scope: !661)
!704 = !DILocation(line: 198, column: 82, scope: !661)
!705 = !DILocation(line: 198, column: 133, scope: !661)
!706 = !DILocation(line: 198, column: 78, scope: !661, atomGroup: 7, atomRank: 2)
!707 = !DILocation(line: 198, column: 9, scope: !661, atomGroup: 7, atomRank: 1)
!708 = distinct !DIAssignID()
!709 = !DILocation(line: 198, column: 167, scope: !661)
!710 = !DILocation(line: 198, column: 141, scope: !661)
!711 = !DILocation(line: 199, column: 27, scope: !661)
!712 = !DILocation(line: 199, column: 33, scope: !661)
!713 = !DILocation(line: 199, column: 5, scope: !661)
!714 = !DILocation(line: 199, column: 16, scope: !661)
!715 = !DILocation(line: 199, column: 23, scope: !661, atomGroup: 8, atomRank: 1)
!716 = !DILocation(line: 200, column: 27, scope: !661)
!717 = !DILocation(line: 200, column: 33, scope: !661)
!718 = !DILocation(line: 200, column: 37, scope: !661, atomGroup: 9, atomRank: 2)
!719 = !DILocation(line: 200, column: 5, scope: !661)
!720 = !DILocation(line: 200, column: 23, scope: !661, atomGroup: 9, atomRank: 1)
!721 = !DILocation(line: 201, column: 27, scope: !661)
!722 = !DILocation(line: 201, column: 33, scope: !661)
!723 = !DILocation(line: 201, column: 37, scope: !661, atomGroup: 10, atomRank: 2)
!724 = !DILocation(line: 201, column: 5, scope: !661)
!725 = !DILocation(line: 201, column: 23, scope: !661, atomGroup: 10, atomRank: 1)
!726 = !DILocation(line: 202, column: 62, scope: !661)
!727 = !DILocation(line: 202, column: 73, scope: !661)
!728 = !DILocation(line: 202, column: 82, scope: !661)
!729 = !DILocation(line: 202, column: 133, scope: !661)
!730 = !DILocation(line: 202, column: 78, scope: !661, atomGroup: 11, atomRank: 2)
!731 = !DILocation(line: 202, column: 9, scope: !661, atomGroup: 11, atomRank: 1)
!732 = distinct !DIAssignID()
!733 = !DILocation(line: 202, column: 167, scope: !661)
!734 = !DILocation(line: 202, column: 141, scope: !661)
!735 = !DILocation(line: 203, column: 28, scope: !661)
!736 = !DILocation(line: 203, column: 34, scope: !661)
!737 = !DILocation(line: 203, column: 5, scope: !661)
!738 = !DILocation(line: 203, column: 24, scope: !661, atomGroup: 12, atomRank: 1)
!739 = !DILocation(line: 204, column: 28, scope: !661)
!740 = !DILocation(line: 204, column: 34, scope: !661)
!741 = !DILocation(line: 204, column: 38, scope: !661, atomGroup: 13, atomRank: 2)
!742 = !DILocation(line: 204, column: 5, scope: !661)
!743 = !DILocation(line: 204, column: 24, scope: !661, atomGroup: 13, atomRank: 1)
!744 = !DILocation(line: 205, column: 28, scope: !661)
!745 = !DILocation(line: 205, column: 34, scope: !661)
!746 = !DILocation(line: 205, column: 38, scope: !661, atomGroup: 14, atomRank: 2)
!747 = !DILocation(line: 205, column: 5, scope: !661)
!748 = !DILocation(line: 205, column: 24, scope: !661, atomGroup: 14, atomRank: 1)
!749 = !DILocation(line: 206, column: 62, scope: !661)
!750 = !DILocation(line: 206, column: 73, scope: !661)
!751 = !DILocation(line: 206, column: 82, scope: !661)
!752 = !DILocation(line: 206, column: 133, scope: !661)
!753 = !DILocation(line: 206, column: 78, scope: !661, atomGroup: 15, atomRank: 2)
!754 = !DILocation(line: 206, column: 9, scope: !661, atomGroup: 15, atomRank: 1)
!755 = distinct !DIAssignID()
!756 = !DILocation(line: 206, column: 167, scope: !661)
!757 = !DILocation(line: 206, column: 141, scope: !661)
!758 = !DILocation(line: 207, column: 28, scope: !661)
!759 = !DILocation(line: 207, column: 34, scope: !661)
!760 = !DILocation(line: 207, column: 5, scope: !661)
!761 = !DILocation(line: 207, column: 24, scope: !661, atomGroup: 16, atomRank: 1)
!762 = !DILocation(line: 208, column: 28, scope: !661)
!763 = !DILocation(line: 208, column: 34, scope: !661)
!764 = !DILocation(line: 208, column: 38, scope: !661, atomGroup: 17, atomRank: 2)
!765 = !DILocation(line: 208, column: 5, scope: !661)
!766 = !DILocation(line: 208, column: 24, scope: !661, atomGroup: 17, atomRank: 1)
!767 = !DILocation(line: 209, column: 28, scope: !661)
!768 = !DILocation(line: 209, column: 34, scope: !661)
!769 = !DILocation(line: 209, column: 38, scope: !661, atomGroup: 18, atomRank: 2)
!770 = !DILocation(line: 209, column: 5, scope: !661)
!771 = !DILocation(line: 209, column: 24, scope: !661, atomGroup: 18, atomRank: 1)
!772 = !DILocation(line: 210, column: 62, scope: !661)
!773 = !DILocation(line: 210, column: 73, scope: !661)
!774 = !DILocation(line: 210, column: 82, scope: !661)
!775 = !DILocation(line: 210, column: 133, scope: !661)
!776 = !DILocation(line: 210, column: 78, scope: !661, atomGroup: 19, atomRank: 2)
!777 = !DILocation(line: 210, column: 9, scope: !661, atomGroup: 19, atomRank: 1)
!778 = distinct !DIAssignID()
!779 = !DILocation(line: 210, column: 167, scope: !661)
!780 = !DILocation(line: 210, column: 141, scope: !661)
!781 = !DILocation(line: 211, column: 27, scope: !661)
!782 = !DILocation(line: 211, column: 33, scope: !661)
!783 = !DILocation(line: 211, column: 5, scope: !661)
!784 = !DILocation(line: 211, column: 23, scope: !661, atomGroup: 20, atomRank: 1)
!785 = !DILocation(line: 212, column: 27, scope: !661)
!786 = !DILocation(line: 212, column: 33, scope: !661)
!787 = !DILocation(line: 212, column: 37, scope: !661, atomGroup: 21, atomRank: 2)
!788 = !DILocation(line: 212, column: 5, scope: !661)
!789 = !DILocation(line: 212, column: 23, scope: !661, atomGroup: 21, atomRank: 1)
!790 = !DILocation(line: 213, column: 27, scope: !661)
!791 = !DILocation(line: 213, column: 33, scope: !661)
!792 = !DILocation(line: 213, column: 37, scope: !661, atomGroup: 22, atomRank: 2)
!793 = !DILocation(line: 213, column: 5, scope: !661)
!794 = !DILocation(line: 213, column: 23, scope: !661, atomGroup: 22, atomRank: 1)
!795 = !DILocation(line: 214, column: 27, scope: !661)
!796 = !DILocation(line: 214, column: 33, scope: !661)
!797 = !DILocation(line: 214, column: 37, scope: !661, atomGroup: 23, atomRank: 2)
!798 = !DILocation(line: 214, column: 5, scope: !661)
!799 = !DILocation(line: 214, column: 23, scope: !661, atomGroup: 23, atomRank: 1)
!800 = !DILocation(line: 215, column: 27, scope: !661)
!801 = !DILocation(line: 215, column: 33, scope: !661)
!802 = !DILocation(line: 215, column: 37, scope: !661, atomGroup: 24, atomRank: 2)
!803 = !DILocation(line: 215, column: 5, scope: !661)
!804 = !DILocation(line: 215, column: 23, scope: !661, atomGroup: 24, atomRank: 1)
!805 = !DILocation(line: 216, column: 27, scope: !661)
!806 = !DILocation(line: 216, column: 33, scope: !661)
!807 = !DILocation(line: 216, column: 37, scope: !661, atomGroup: 25, atomRank: 2)
!808 = !DILocation(line: 216, column: 5, scope: !661)
!809 = !DILocation(line: 216, column: 23, scope: !661, atomGroup: 25, atomRank: 1)
!810 = !DILocation(line: 217, column: 62, scope: !661)
!811 = !DILocation(line: 217, column: 73, scope: !661)
!812 = !DILocation(line: 217, column: 82, scope: !661)
!813 = !DILocation(line: 217, column: 133, scope: !661)
!814 = !DILocation(line: 217, column: 78, scope: !661, atomGroup: 26, atomRank: 2)
!815 = !DILocation(line: 217, column: 9, scope: !661, atomGroup: 26, atomRank: 1)
!816 = distinct !DIAssignID()
!817 = !DILocation(line: 217, column: 167, scope: !661)
!818 = !DILocation(line: 217, column: 141, scope: !661)
!819 = !DILocation(line: 218, column: 28, scope: !661)
!820 = !DILocation(line: 218, column: 34, scope: !661)
!821 = !DILocation(line: 218, column: 5, scope: !661)
!822 = !DILocation(line: 218, column: 24, scope: !661, atomGroup: 27, atomRank: 1)
!823 = !DILocation(line: 219, column: 28, scope: !661)
!824 = !DILocation(line: 219, column: 34, scope: !661)
!825 = !DILocation(line: 219, column: 38, scope: !661, atomGroup: 28, atomRank: 2)
!826 = !DILocation(line: 219, column: 5, scope: !661)
!827 = !DILocation(line: 219, column: 24, scope: !661, atomGroup: 28, atomRank: 1)
!828 = !DILocation(line: 220, column: 28, scope: !661)
!829 = !DILocation(line: 220, column: 34, scope: !661)
!830 = !DILocation(line: 220, column: 38, scope: !661, atomGroup: 29, atomRank: 2)
!831 = !DILocation(line: 220, column: 5, scope: !661)
!832 = !DILocation(line: 220, column: 24, scope: !661, atomGroup: 29, atomRank: 1)
!833 = !DILocation(line: 221, column: 62, scope: !661)
!834 = !DILocation(line: 221, column: 73, scope: !661)
!835 = !DILocation(line: 221, column: 82, scope: !661)
!836 = !DILocation(line: 221, column: 133, scope: !661)
!837 = !DILocation(line: 221, column: 78, scope: !661, atomGroup: 30, atomRank: 2)
!838 = !DILocation(line: 221, column: 9, scope: !661, atomGroup: 30, atomRank: 1)
!839 = distinct !DIAssignID()
!840 = !DILocation(line: 221, column: 167, scope: !661)
!841 = !DILocation(line: 221, column: 141, scope: !661)
!842 = !DILocation(line: 222, column: 28, scope: !661)
!843 = !DILocation(line: 222, column: 34, scope: !661)
!844 = !DILocation(line: 222, column: 38, scope: !661, atomGroup: 31, atomRank: 2)
!845 = !DILocation(line: 222, column: 5, scope: !661)
!846 = !DILocation(line: 222, column: 24, scope: !661, atomGroup: 31, atomRank: 1)
!847 = !DILocation(line: 223, column: 28, scope: !661)
!848 = !DILocation(line: 223, column: 34, scope: !661)
!849 = !DILocation(line: 223, column: 38, scope: !661, atomGroup: 32, atomRank: 2)
!850 = !DILocation(line: 223, column: 5, scope: !661)
!851 = !DILocation(line: 223, column: 24, scope: !661, atomGroup: 32, atomRank: 1)
!852 = !DILocation(line: 224, column: 62, scope: !661)
!853 = !DILocation(line: 224, column: 73, scope: !661)
!854 = !DILocation(line: 224, column: 82, scope: !661)
!855 = !DILocation(line: 224, column: 133, scope: !661)
!856 = !DILocation(line: 224, column: 78, scope: !661, atomGroup: 33, atomRank: 2)
!857 = !DILocation(line: 224, column: 9, scope: !661, atomGroup: 33, atomRank: 1)
!858 = distinct !DIAssignID()
!859 = !DILocation(line: 224, column: 167, scope: !661)
!860 = !DILocation(line: 224, column: 141, scope: !661)
!861 = !DILocation(line: 225, column: 28, scope: !661)
!862 = !DILocation(line: 225, column: 34, scope: !661)
!863 = !DILocation(line: 225, column: 5, scope: !661)
!864 = !DILocation(line: 225, column: 24, scope: !661, atomGroup: 34, atomRank: 1)
!865 = !DILocation(line: 226, column: 28, scope: !661)
!866 = !DILocation(line: 226, column: 34, scope: !661)
!867 = !DILocation(line: 226, column: 38, scope: !661, atomGroup: 35, atomRank: 2)
!868 = !DILocation(line: 226, column: 5, scope: !661)
!869 = !DILocation(line: 226, column: 24, scope: !661, atomGroup: 35, atomRank: 1)
!870 = !DILocation(line: 227, column: 27, scope: !661)
!871 = !DILocation(line: 227, column: 33, scope: !661)
!872 = !DILocation(line: 227, column: 37, scope: !661, atomGroup: 36, atomRank: 2)
!873 = !DILocation(line: 227, column: 5, scope: !661)
!874 = !DILocation(line: 227, column: 23, scope: !661, atomGroup: 36, atomRank: 1)
!875 = !DILocation(line: 228, column: 28, scope: !661)
!876 = !DILocation(line: 228, column: 34, scope: !661)
!877 = !DILocation(line: 228, column: 38, scope: !661, atomGroup: 37, atomRank: 2)
!878 = !DILocation(line: 228, column: 5, scope: !661)
!879 = !DILocation(line: 228, column: 24, scope: !661, atomGroup: 37, atomRank: 1)
!880 = !DILocation(line: 229, column: 62, scope: !661)
!881 = !DILocation(line: 229, column: 73, scope: !661)
!882 = !DILocation(line: 229, column: 82, scope: !661)
!883 = !DILocation(line: 229, column: 133, scope: !661)
!884 = !DILocation(line: 229, column: 78, scope: !661, atomGroup: 38, atomRank: 2)
!885 = !DILocation(line: 229, column: 9, scope: !661, atomGroup: 38, atomRank: 1)
!886 = distinct !DIAssignID()
!887 = !DILocation(line: 229, column: 167, scope: !661)
!888 = !DILocation(line: 229, column: 141, scope: !661)
!889 = !DILocation(line: 230, column: 28, scope: !661)
!890 = !DILocation(line: 230, column: 34, scope: !661)
!891 = !DILocation(line: 230, column: 5, scope: !661)
!892 = !DILocation(line: 230, column: 24, scope: !661, atomGroup: 39, atomRank: 1)
!893 = !DILocation(line: 231, column: 62, scope: !661)
!894 = !DILocation(line: 231, column: 73, scope: !661)
!895 = !DILocation(line: 231, column: 82, scope: !661)
!896 = !DILocation(line: 231, column: 134, scope: !661)
!897 = !DILocation(line: 231, column: 78, scope: !661, atomGroup: 40, atomRank: 2)
!898 = !DILocation(line: 231, column: 9, scope: !661, atomGroup: 40, atomRank: 1)
!899 = distinct !DIAssignID()
!900 = !DILocation(line: 231, column: 168, scope: !661)
!901 = !DILocation(line: 231, column: 142, scope: !661)
!902 = !DILocation(line: 232, column: 28, scope: !661)
!903 = !DILocation(line: 232, column: 34, scope: !661)
!904 = !DILocation(line: 232, column: 5, scope: !661)
!905 = !DILocation(line: 232, column: 24, scope: !661, atomGroup: 41, atomRank: 1)
!906 = !DILocation(line: 233, column: 28, scope: !661)
!907 = !DILocation(line: 233, column: 34, scope: !661)
!908 = !DILocation(line: 233, column: 38, scope: !661, atomGroup: 42, atomRank: 2)
!909 = !DILocation(line: 233, column: 5, scope: !661)
!910 = !DILocation(line: 233, column: 24, scope: !661, atomGroup: 42, atomRank: 1)
!911 = !DILocation(line: 234, column: 28, scope: !661)
!912 = !DILocation(line: 234, column: 34, scope: !661)
!913 = !DILocation(line: 234, column: 38, scope: !661, atomGroup: 43, atomRank: 2)
!914 = !DILocation(line: 234, column: 5, scope: !661)
!915 = !DILocation(line: 234, column: 24, scope: !661, atomGroup: 43, atomRank: 1)
!916 = !DILocation(line: 235, column: 25, scope: !661, atomGroup: 44, atomRank: 2)
!917 = !DILocation(line: 235, column: 5, scope: !661)
!918 = !DILocation(line: 235, column: 16, scope: !661)
!919 = !DILocation(line: 235, column: 23, scope: !661, atomGroup: 44, atomRank: 1)
!920 = !DILocation(line: 236, column: 62, scope: !661)
!921 = !DILocation(line: 236, column: 73, scope: !661)
!922 = !DILocation(line: 236, column: 82, scope: !661)
!923 = !DILocation(line: 236, column: 134, scope: !661)
!924 = !DILocation(line: 236, column: 78, scope: !661, atomGroup: 45, atomRank: 2)
!925 = !DILocation(line: 236, column: 9, scope: !661, atomGroup: 45, atomRank: 1)
!926 = distinct !DIAssignID()
!927 = !DILocation(line: 236, column: 168, scope: !661)
!928 = !DILocation(line: 236, column: 142, scope: !661)
!929 = !DILocation(line: 237, column: 28, scope: !661)
!930 = !DILocation(line: 237, column: 34, scope: !661)
!931 = !DILocation(line: 237, column: 5, scope: !661)
!932 = !DILocation(line: 237, column: 24, scope: !661, atomGroup: 46, atomRank: 1)
!933 = !DILocation(line: 238, column: 28, scope: !661)
!934 = !DILocation(line: 238, column: 34, scope: !661)
!935 = !DILocation(line: 238, column: 38, scope: !661, atomGroup: 47, atomRank: 2)
!936 = !DILocation(line: 238, column: 5, scope: !661)
!937 = !DILocation(line: 238, column: 24, scope: !661, atomGroup: 47, atomRank: 1)
!938 = !DILocation(line: 239, column: 62, scope: !661)
!939 = !DILocation(line: 239, column: 73, scope: !661)
!940 = !DILocation(line: 239, column: 82, scope: !661)
!941 = !DILocation(line: 239, column: 134, scope: !661)
!942 = !DILocation(line: 239, column: 78, scope: !661, atomGroup: 48, atomRank: 2)
!943 = !DILocation(line: 239, column: 9, scope: !661, atomGroup: 48, atomRank: 1)
!944 = distinct !DIAssignID()
!945 = !DILocation(line: 239, column: 168, scope: !661)
!946 = !DILocation(line: 239, column: 142, scope: !661)
!947 = !DILocation(line: 240, column: 28, scope: !661)
!948 = !DILocation(line: 240, column: 34, scope: !661)
!949 = !DILocation(line: 240, column: 5, scope: !661)
!950 = !DILocation(line: 240, column: 24, scope: !661, atomGroup: 49, atomRank: 1)
!951 = !DILocation(line: 241, column: 28, scope: !661)
!952 = !DILocation(line: 241, column: 34, scope: !661)
!953 = !DILocation(line: 241, column: 38, scope: !661, atomGroup: 50, atomRank: 2)
!954 = !DILocation(line: 241, column: 5, scope: !661)
!955 = !DILocation(line: 241, column: 24, scope: !661, atomGroup: 50, atomRank: 1)
!956 = !DILocation(line: 242, column: 28, scope: !661)
!957 = !DILocation(line: 242, column: 34, scope: !661)
!958 = !DILocation(line: 242, column: 38, scope: !661, atomGroup: 51, atomRank: 2)
!959 = !DILocation(line: 242, column: 5, scope: !661)
!960 = !DILocation(line: 242, column: 24, scope: !661, atomGroup: 51, atomRank: 1)
!961 = !DILocation(line: 243, column: 62, scope: !661)
!962 = !DILocation(line: 243, column: 73, scope: !661)
!963 = !DILocation(line: 243, column: 82, scope: !661)
!964 = !DILocation(line: 243, column: 134, scope: !661)
!965 = !DILocation(line: 243, column: 78, scope: !661, atomGroup: 52, atomRank: 2)
!966 = !DILocation(line: 243, column: 9, scope: !661, atomGroup: 52, atomRank: 1)
!967 = distinct !DIAssignID()
!968 = !DILocation(line: 243, column: 168, scope: !661)
!969 = !DILocation(line: 243, column: 142, scope: !661)
!970 = !DILocation(line: 244, column: 28, scope: !661)
!971 = !DILocation(line: 244, column: 34, scope: !661)
!972 = !DILocation(line: 244, column: 5, scope: !661)
!973 = !DILocation(line: 244, column: 24, scope: !661, atomGroup: 53, atomRank: 1)
!974 = !DILocation(line: 245, column: 28, scope: !661)
!975 = !DILocation(line: 245, column: 34, scope: !661)
!976 = !DILocation(line: 245, column: 38, scope: !661, atomGroup: 54, atomRank: 2)
!977 = !DILocation(line: 245, column: 5, scope: !661)
!978 = !DILocation(line: 245, column: 24, scope: !661, atomGroup: 54, atomRank: 1)
!979 = !DILocation(line: 246, column: 62, scope: !661)
!980 = !DILocation(line: 246, column: 73, scope: !661)
!981 = !DILocation(line: 246, column: 82, scope: !661)
!982 = !DILocation(line: 246, column: 134, scope: !661)
!983 = !DILocation(line: 246, column: 78, scope: !661, atomGroup: 55, atomRank: 2)
!984 = !DILocation(line: 246, column: 9, scope: !661, atomGroup: 55, atomRank: 1)
!985 = distinct !DIAssignID()
!986 = !DILocation(line: 246, column: 168, scope: !661)
!987 = !DILocation(line: 246, column: 142, scope: !661)
!988 = !DILocation(line: 247, column: 28, scope: !661)
!989 = !DILocation(line: 247, column: 34, scope: !661)
!990 = !DILocation(line: 247, column: 5, scope: !661)
!991 = !DILocation(line: 247, column: 24, scope: !661, atomGroup: 56, atomRank: 1)
!992 = !DILocation(line: 248, column: 28, scope: !661)
!993 = !DILocation(line: 248, column: 34, scope: !661)
!994 = !DILocation(line: 248, column: 38, scope: !661, atomGroup: 57, atomRank: 2)
!995 = !DILocation(line: 248, column: 5, scope: !661)
!996 = !DILocation(line: 248, column: 24, scope: !661, atomGroup: 57, atomRank: 1)
!997 = !DILocation(line: 249, column: 62, scope: !661)
!998 = !DILocation(line: 249, column: 73, scope: !661)
!999 = !DILocation(line: 249, column: 82, scope: !661)
!1000 = !DILocation(line: 249, column: 134, scope: !661)
!1001 = !DILocation(line: 249, column: 78, scope: !661, atomGroup: 58, atomRank: 2)
!1002 = !DILocation(line: 249, column: 9, scope: !661, atomGroup: 58, atomRank: 1)
!1003 = distinct !DIAssignID()
!1004 = !DILocation(line: 249, column: 168, scope: !661)
!1005 = !DILocation(line: 249, column: 142, scope: !661)
!1006 = !DILocation(line: 250, column: 28, scope: !661)
!1007 = !DILocation(line: 250, column: 34, scope: !661)
!1008 = !DILocation(line: 250, column: 5, scope: !661)
!1009 = !DILocation(line: 250, column: 24, scope: !661, atomGroup: 59, atomRank: 1)
!1010 = !DILocation(line: 251, column: 28, scope: !661)
!1011 = !DILocation(line: 251, column: 34, scope: !661)
!1012 = !DILocation(line: 251, column: 38, scope: !661, atomGroup: 60, atomRank: 2)
!1013 = !DILocation(line: 251, column: 5, scope: !661)
!1014 = !DILocation(line: 251, column: 24, scope: !661, atomGroup: 60, atomRank: 1)
!1015 = !DILocation(line: 252, column: 62, scope: !661)
!1016 = !DILocation(line: 252, column: 73, scope: !661)
!1017 = !DILocation(line: 252, column: 82, scope: !661)
!1018 = !DILocation(line: 252, column: 134, scope: !661)
!1019 = !DILocation(line: 252, column: 78, scope: !661, atomGroup: 61, atomRank: 2)
!1020 = !DILocation(line: 252, column: 9, scope: !661, atomGroup: 61, atomRank: 1)
!1021 = distinct !DIAssignID()
!1022 = !DILocation(line: 252, column: 168, scope: !661)
!1023 = !DILocation(line: 252, column: 142, scope: !661)
!1024 = !DILocation(line: 253, column: 28, scope: !661)
!1025 = !DILocation(line: 253, column: 34, scope: !661)
!1026 = !DILocation(line: 253, column: 5, scope: !661)
!1027 = !DILocation(line: 253, column: 24, scope: !661, atomGroup: 62, atomRank: 1)
!1028 = !DILocation(line: 254, column: 28, scope: !661)
!1029 = !DILocation(line: 254, column: 34, scope: !661)
!1030 = !DILocation(line: 254, column: 38, scope: !661, atomGroup: 63, atomRank: 2)
!1031 = !DILocation(line: 254, column: 5, scope: !661)
!1032 = !DILocation(line: 254, column: 24, scope: !661, atomGroup: 63, atomRank: 1)
!1033 = !DILocation(line: 255, column: 62, scope: !661)
!1034 = !DILocation(line: 255, column: 73, scope: !661)
!1035 = !DILocation(line: 255, column: 82, scope: !661)
!1036 = !DILocation(line: 255, column: 134, scope: !661)
!1037 = !DILocation(line: 255, column: 78, scope: !661, atomGroup: 64, atomRank: 2)
!1038 = !DILocation(line: 255, column: 9, scope: !661, atomGroup: 64, atomRank: 1)
!1039 = distinct !DIAssignID()
!1040 = !DILocation(line: 255, column: 168, scope: !661)
!1041 = !DILocation(line: 255, column: 142, scope: !661)
!1042 = !DILocation(line: 256, column: 28, scope: !661)
!1043 = !DILocation(line: 256, column: 34, scope: !661)
!1044 = !DILocation(line: 256, column: 5, scope: !661)
!1045 = !DILocation(line: 256, column: 24, scope: !661, atomGroup: 65, atomRank: 1)
!1046 = !DILocation(line: 257, column: 28, scope: !661)
!1047 = !DILocation(line: 257, column: 34, scope: !661)
!1048 = !DILocation(line: 257, column: 38, scope: !661, atomGroup: 66, atomRank: 2)
!1049 = !DILocation(line: 257, column: 5, scope: !661)
!1050 = !DILocation(line: 257, column: 24, scope: !661, atomGroup: 66, atomRank: 1)
!1051 = !DILocation(line: 258, column: 28, scope: !661)
!1052 = !DILocation(line: 258, column: 34, scope: !661)
!1053 = !DILocation(line: 258, column: 38, scope: !661, atomGroup: 67, atomRank: 2)
!1054 = !DILocation(line: 258, column: 5, scope: !661)
!1055 = !DILocation(line: 258, column: 24, scope: !661, atomGroup: 67, atomRank: 1)
!1056 = !DILocation(line: 259, column: 28, scope: !661)
!1057 = !DILocation(line: 259, column: 34, scope: !661)
!1058 = !DILocation(line: 259, column: 38, scope: !661, atomGroup: 68, atomRank: 2)
!1059 = !DILocation(line: 259, column: 5, scope: !661)
!1060 = !DILocation(line: 259, column: 24, scope: !661, atomGroup: 68, atomRank: 1)
!1061 = !DILocation(line: 260, column: 28, scope: !661)
!1062 = !DILocation(line: 260, column: 34, scope: !661)
!1063 = !DILocation(line: 260, column: 38, scope: !661, atomGroup: 69, atomRank: 2)
!1064 = !DILocation(line: 260, column: 5, scope: !661)
!1065 = !DILocation(line: 260, column: 24, scope: !661, atomGroup: 69, atomRank: 1)
!1066 = !DILocation(line: 261, column: 28, scope: !661)
!1067 = !DILocation(line: 261, column: 34, scope: !661)
!1068 = !DILocation(line: 261, column: 38, scope: !661, atomGroup: 70, atomRank: 2)
!1069 = !DILocation(line: 261, column: 5, scope: !661)
!1070 = !DILocation(line: 261, column: 24, scope: !661, atomGroup: 70, atomRank: 1)
!1071 = !DILocation(line: 262, column: 62, scope: !661)
!1072 = !DILocation(line: 262, column: 73, scope: !661)
!1073 = !DILocation(line: 262, column: 82, scope: !661)
!1074 = !DILocation(line: 262, column: 134, scope: !661)
!1075 = !DILocation(line: 262, column: 78, scope: !661, atomGroup: 71, atomRank: 2)
!1076 = !DILocation(line: 262, column: 9, scope: !661, atomGroup: 71, atomRank: 1)
!1077 = distinct !DIAssignID()
!1078 = !DILocation(line: 262, column: 168, scope: !661)
!1079 = !DILocation(line: 262, column: 142, scope: !661)
!1080 = !DILocation(line: 263, column: 28, scope: !661)
!1081 = !DILocation(line: 263, column: 34, scope: !661)
!1082 = !DILocation(line: 263, column: 5, scope: !661)
!1083 = !DILocation(line: 263, column: 24, scope: !661, atomGroup: 72, atomRank: 1)
!1084 = !DILocation(line: 264, column: 28, scope: !661)
!1085 = !DILocation(line: 264, column: 34, scope: !661)
!1086 = !DILocation(line: 264, column: 38, scope: !661, atomGroup: 73, atomRank: 2)
!1087 = !DILocation(line: 264, column: 5, scope: !661)
!1088 = !DILocation(line: 264, column: 24, scope: !661, atomGroup: 73, atomRank: 1)
!1089 = !DILocation(line: 265, column: 19, scope: !661)
!1090 = !DILocation(line: 265, column: 30, scope: !661)
!1091 = !DILocation(line: 265, column: 18, scope: !661)
!1092 = !DILocation(line: 265, column: 75, scope: !661)
!1093 = !DILocation(line: 265, column: 84, scope: !661)
!1094 = !DILocation(line: 265, column: 136, scope: !661)
!1095 = !DILocation(line: 265, column: 80, scope: !661)
!1096 = !DILocation(line: 265, column: 40, scope: !661)
!1097 = !DILocation(line: 265, column: 155, scope: !661)
!1098 = !DILocation(line: 265, column: 144, scope: !661)
!1099 = !DILocation(line: 265, column: 5, scope: !661)
!1100 = !DILocation(line: 266, column: 17, scope: !661)
!1101 = !DILocation(line: 266, column: 28, scope: !661)
!1102 = !DILocation(line: 266, column: 16, scope: !661)
!1103 = !DILocation(line: 266, column: 5, scope: !661)
!1104 = !DILocation(line: 267, column: 62, scope: !661)
!1105 = !DILocation(line: 267, column: 73, scope: !661)
!1106 = !DILocation(line: 267, column: 82, scope: !661)
!1107 = !DILocation(line: 267, column: 134, scope: !661)
!1108 = !DILocation(line: 267, column: 78, scope: !661, atomGroup: 74, atomRank: 2)
!1109 = !DILocation(line: 267, column: 9, scope: !661, atomGroup: 74, atomRank: 1)
!1110 = distinct !DIAssignID()
!1111 = !DILocation(line: 267, column: 168, scope: !661)
!1112 = !DILocation(line: 267, column: 142, scope: !661)
!1113 = !DILocation(line: 268, column: 42, scope: !661)
!1114 = !DILocation(line: 268, column: 53, scope: !661)
!1115 = !DILocation(line: 268, column: 62, scope: !661)
!1116 = !DILocation(line: 268, column: 114, scope: !661)
!1117 = !DILocation(line: 268, column: 58, scope: !661)
!1118 = !DILocation(line: 268, column: 18, scope: !661)
!1119 = !DILocation(line: 268, column: 122, scope: !661)
!1120 = !DILocation(line: 268, column: 5, scope: !661)
!1121 = !DILocation(line: 269, column: 5, scope: !661)
!1122 = !DILocation(line: 270, column: 50, scope: !661)
!1123 = !DILocation(line: 270, column: 61, scope: !661)
!1124 = !DILocation(line: 270, column: 70, scope: !661)
!1125 = !DILocation(line: 270, column: 122, scope: !661)
!1126 = !DILocation(line: 270, column: 66, scope: !661, atomGroup: 75, atomRank: 2)
!1127 = !DILocation(line: 270, column: 16, scope: !661)
!1128 = !DILocation(line: 270, column: 24, scope: !661, atomGroup: 75, atomRank: 1)
!1129 = !DILocation(line: 271, column: 52, scope: !661)
!1130 = !DILocation(line: 271, column: 63, scope: !661)
!1131 = !DILocation(line: 271, column: 72, scope: !661)
!1132 = !DILocation(line: 271, column: 124, scope: !661)
!1133 = !DILocation(line: 271, column: 68, scope: !661, atomGroup: 76, atomRank: 2)
!1134 = !DILocation(line: 271, column: 16, scope: !661)
!1135 = !DILocation(line: 271, column: 26, scope: !661, atomGroup: 76, atomRank: 1)
!1136 = !DILocation(line: 272, column: 41, scope: !661)
!1137 = !DILocation(line: 272, column: 52, scope: !661)
!1138 = !DILocation(line: 272, column: 61, scope: !661)
!1139 = !DILocation(line: 272, column: 113, scope: !661)
!1140 = !DILocation(line: 272, column: 57, scope: !661)
!1141 = !DILocation(line: 272, column: 17, scope: !661)
!1142 = !DILocation(line: 272, column: 132, scope: !661)
!1143 = !DILocation(line: 272, column: 121, scope: !661)
!1144 = !DILocation(line: 272, column: 5, scope: !661)
!1145 = !DILocation(line: 273, column: 5, scope: !661)
!1146 = !DILocation(line: 274, column: 50, scope: !661)
!1147 = !DILocation(line: 274, column: 61, scope: !661)
!1148 = !DILocation(line: 274, column: 70, scope: !661)
!1149 = !DILocation(line: 274, column: 122, scope: !661)
!1150 = !DILocation(line: 274, column: 66, scope: !661, atomGroup: 77, atomRank: 2)
!1151 = !DILocation(line: 274, column: 16, scope: !661)
!1152 = !DILocation(line: 274, column: 24, scope: !661, atomGroup: 77, atomRank: 1)
!1153 = !DILocation(line: 275, column: 41, scope: !661)
!1154 = !DILocation(line: 275, column: 52, scope: !661)
!1155 = !DILocation(line: 275, column: 61, scope: !661)
!1156 = !DILocation(line: 275, column: 113, scope: !661)
!1157 = !DILocation(line: 275, column: 57, scope: !661)
!1158 = !DILocation(line: 275, column: 17, scope: !661)
!1159 = !DILocation(line: 275, column: 132, scope: !661)
!1160 = !DILocation(line: 275, column: 121, scope: !661)
!1161 = !DILocation(line: 275, column: 5, scope: !661)
!1162 = !DILocation(line: 276, column: 5, scope: !661)
!1163 = !DILocation(line: 278, column: 31, scope: !1164, atomGroup: 81, atomRank: 2)
!1164 = distinct !DILexicalBlock(scope: !1165, file: !42, line: 277, column: 29)
!1165 = distinct !DILexicalBlock(scope: !661, file: !42, line: 277, column: 5)
!1166 = !DILocation(line: 278, column: 9, scope: !1164)
!1167 = !DILocation(line: 278, column: 20, scope: !1164)
!1168 = !DILocation(line: 278, column: 29, scope: !1164, atomGroup: 81, atomRank: 1)
!1169 = !DILocation(line: 278, column: 31, scope: !1164, atomGroup: 175, atomRank: 2)
!1170 = !DILocation(line: 278, column: 29, scope: !1164, atomGroup: 175, atomRank: 1)
!1171 = !DILocation(line: 280, column: 5, scope: !661)
!1172 = !DILocation(line: 280, column: 16, scope: !661)
!1173 = !DILocation(line: 280, column: 26, scope: !661, atomGroup: 84, atomRank: 1)
!1174 = !DILocation(line: 281, column: 58, scope: !661)
!1175 = !DILocation(line: 281, column: 70, scope: !661)
!1176 = !DILocation(line: 281, column: 70, scope: !661, atomGroup: 85, atomRank: 2)
!1177 = !DILocation(line: 281, column: 5, scope: !661)
!1178 = !DILocation(line: 281, column: 16, scope: !661)
!1179 = !DILocation(line: 281, column: 23, scope: !661, atomGroup: 85, atomRank: 1)
!1180 = !DILocation(line: 282, column: 58, scope: !661)
!1181 = !DILocation(line: 282, column: 70, scope: !661)
!1182 = !DILocation(line: 282, column: 70, scope: !661, atomGroup: 86, atomRank: 2)
!1183 = !DILocation(line: 282, column: 5, scope: !661)
!1184 = !DILocation(line: 282, column: 23, scope: !661, atomGroup: 86, atomRank: 1)
!1185 = !DILocation(line: 283, column: 58, scope: !661)
!1186 = !DILocation(line: 283, column: 70, scope: !661)
!1187 = !DILocation(line: 283, column: 70, scope: !661, atomGroup: 87, atomRank: 2)
!1188 = !DILocation(line: 283, column: 5, scope: !661)
!1189 = !DILocation(line: 283, column: 23, scope: !661, atomGroup: 87, atomRank: 1)
!1190 = !DILocation(line: 284, column: 1, scope: !661)
!1191 = !DILocation(line: 284, column: 1, scope: !661, atomGroup: 88, atomRank: 1)
!1192 = !DISubprogram(name: "Heap_Alloc", scope: !14, file: !14, line: 90, type: !1193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1193 = !DISubroutineType(types: !1194)
!1194 = !{!304, !19, !9, !19, !19}
!1195 = !DISubprogram(name: "memset", scope: !14, file: !14, line: 88, type: !1196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1196 = !DISubroutineType(types: !1197)
!1197 = !{!304, !304, !19, !9}
!1198 = !DISubprogram(name: "Sprite_Unpack", scope: !14, file: !14, line: 92, type: !1199, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1199 = !DISubroutineType(types: !1200)
!1200 = !{!304, !304, !304, !1201}
!1201 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!1202 = !DISubprogram(name: "Res_RelocateOffsets", scope: !14, file: !14, line: 94, type: !1203, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1203 = !DISubroutineType(types: !1204)
!1204 = !{null, !304, !304, !304}
!1205 = !DISubprogram(name: "Flash_Create", scope: !14, file: !14, line: 99, type: !1206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1206 = !DISubroutineType(types: !1207)
!1207 = !{null, !518, !304, !304}
!1208 = !DISubprogram(name: "Flash_Play", scope: !14, file: !14, line: 103, type: !1209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1209 = !DISubroutineType(types: !1210)
!1210 = !{null, !518, !19}
!1211 = !DISubprogram(name: "IconWin_Init", scope: !14, file: !14, line: 121, type: !1212, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1212 = !DISubroutineType(types: !1213)
!1213 = !{null, !304, !304}
!1214 = !DISubprogram(name: "IconWin_Open", scope: !14, file: !14, line: 122, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1215 = !DISubprogram(name: "MsgWin_Init", scope: !14, file: !14, line: 116, type: !1216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1216 = !DISubroutineType(types: !1217)
!1217 = !{null, !304, !304, !19, !19}
!1218 = !DISubprogram(name: "MsgWin_Open", scope: !14, file: !14, line: 119, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1219 = !DISubprogram(name: "Dialog_Init", scope: !14, file: !14, line: 148, type: !1220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1220 = !DISubroutineType(types: !1221)
!1221 = !{null, !304, !304, !19}
!1222 = !DISubprogram(name: "Dialog_SetLayout", scope: !26, file: !26, line: 25, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1223 = !DISubprogram(name: "Rand_Range", scope: !14, file: !14, line: 98, type: !1224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1224 = !DISubroutineType(types: !1225)
!1225 = !{!9, !9}
!1226 = distinct !DISubprogram(name: "DuelMenu_Term", scope: !42, file: !42, line: 287, type: !274, scopeLine: 287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1227, keyInstructions: true)
!1227 = !{!1228}
!1228 = !DILocalVariable(name: "i", scope: !1226, file: !42, line: 288, type: !19)
!1229 = !DILocation(line: 290, column: 5, scope: !1226)
!1230 = !DILocation(line: 291, column: 5, scope: !1226)
!1231 = !DILocation(line: 292, column: 5, scope: !1226)
!1232 = !DILocation(line: 0, scope: !1226)
!1233 = !DILocation(line: 294, column: 24, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !1235, file: !42, line: 293, column: 29)
!1235 = distinct !DILexicalBlock(scope: !1226, file: !42, line: 293, column: 5)
!1236 = !DILocation(line: 294, column: 35, scope: !1234)
!1237 = !DILocation(line: 294, column: 23, scope: !1234)
!1238 = !DILocation(line: 294, column: 9, scope: !1234)
!1239 = !DILocation(line: 296, column: 9, scope: !1240)
!1240 = distinct !DILexicalBlock(scope: !1226, file: !42, line: 296, column: 9)
!1241 = !DILocation(line: 296, column: 20, scope: !1240)
!1242 = !DILocation(line: 296, column: 24, scope: !1240, atomGroup: 6, atomRank: 2)
!1243 = !DILocation(line: 296, column: 24, scope: !1240, atomGroup: 6, atomRank: 1)
!1244 = !DILocation(line: 297, column: 19, scope: !1245)
!1245 = distinct !DILexicalBlock(scope: !1240, file: !42, line: 296, column: 30)
!1246 = !DILocation(line: 297, column: 9, scope: !1245)
!1247 = !DILocation(line: 298, column: 9, scope: !1245)
!1248 = !DILocation(line: 298, column: 20, scope: !1245)
!1249 = !DILocation(line: 298, column: 24, scope: !1245, atomGroup: 7, atomRank: 1)
!1250 = !DILocation(line: 300, column: 9, scope: !1251)
!1251 = distinct !DILexicalBlock(scope: !1226, file: !42, line: 300, column: 9)
!1252 = !DILocation(line: 299, column: 5, scope: !1245)
!1253 = !DILocation(line: 300, column: 19, scope: !1251, atomGroup: 8, atomRank: 2)
!1254 = !DILocation(line: 300, column: 19, scope: !1251, atomGroup: 8, atomRank: 1)
!1255 = !DILocation(line: 301, column: 19, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1251, file: !42, line: 300, column: 25)
!1257 = !DILocation(line: 301, column: 9, scope: !1256)
!1258 = !DILocation(line: 302, column: 19, scope: !1256, atomGroup: 9, atomRank: 1)
!1259 = !DILocation(line: 303, column: 5, scope: !1256)
!1260 = !DILocation(line: 304, column: 1, scope: !1226, atomGroup: 10, atomRank: 1)
!1261 = !DISubprogram(name: "Dialog_Term", scope: !14, file: !14, line: 149, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1262 = !DISubprogram(name: "MsgWin_Term", scope: !14, file: !14, line: 117, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1263 = !DISubprogram(name: "IconWin_Term", scope: !14, file: !14, line: 125, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1264 = !DISubprogram(name: "Flash_Destroy", scope: !14, file: !14, line: 100, type: !1265, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1265 = !DISubroutineType(types: !1266)
!1266 = !{null, !518}
!1267 = !DISubprogram(name: "Heap_Free", scope: !14, file: !14, line: 91, type: !1268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubroutineType(types: !1269)
!1269 = !{null, !304}
!1270 = distinct !DISubprogram(name: "DuelMenu_Draw", scope: !42, file: !42, line: 335, type: !274, scopeLine: 335, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1271, keyInstructions: true)
!1271 = !{!1272, !1273, !1274, !1275, !1276, !1277, !1278, !1279, !1280, !1281}
!1272 = !DILocalVariable(name: "ref", scope: !1270, file: !42, line: 336, type: !312)
!1273 = !DILocalVariable(name: "uv", scope: !1270, file: !42, line: 337, type: !318)
!1274 = !DILocalVariable(name: "name", scope: !1270, file: !42, line: 338, type: !327)
!1275 = !DILocalVariable(name: "sub", scope: !1270, file: !42, line: 339, type: !327)
!1276 = !DILocalVariable(name: "smoke", scope: !1270, file: !42, line: 340, type: !327)
!1277 = !DILocalVariable(name: "i", scope: !1270, file: !42, line: 341, type: !19)
!1278 = !DILocalVariable(name: "j", scope: !1270, file: !42, line: 342, type: !19)
!1279 = !DILocalVariable(name: "rule", scope: !1270, file: !42, line: 343, type: !19)
!1280 = !DILocalVariable(name: "flash", scope: !1270, file: !42, line: 344, type: !332)
!1281 = !DILocalVariable(name: "speed", scope: !1282, file: !42, line: 450, type: !253)
!1282 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 449, column: 5)
!1283 = distinct !DIAssignID()
!1284 = !DILocation(line: 0, scope: !1270)
!1285 = distinct !DIAssignID()
!1286 = distinct !DIAssignID()
!1287 = distinct !DIAssignID()
!1288 = distinct !DIAssignID()
!1289 = !DILocation(line: 336, column: 5, scope: !1270)
!1290 = !DILocation(line: 337, column: 5, scope: !1270)
!1291 = !DILocation(line: 338, column: 5, scope: !1270)
!1292 = !DILocation(line: 339, column: 5, scope: !1270)
!1293 = !DILocation(line: 340, column: 5, scope: !1270)
!1294 = !DILocation(line: 346, column: 24, scope: !1270)
!1295 = !DILocation(line: 346, column: 35, scope: !1270)
!1296 = !DILocation(line: 346, column: 5, scope: !1270)
!1297 = !DILocation(line: 347, column: 14, scope: !1270)
!1298 = !DILocation(line: 347, column: 25, scope: !1270)
!1299 = !DILocation(line: 349, column: 9, scope: !1300)
!1300 = distinct !DILexicalBlock(scope: !1301, file: !42, line: 348, column: 29)
!1301 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 348, column: 5)
!1302 = !DILocation(line: 350, column: 39, scope: !1300)
!1303 = !DILocation(line: 350, column: 50, scope: !1300)
!1304 = !DILocation(line: 350, column: 38, scope: !1300)
!1305 = !DILocation(line: 350, column: 9, scope: !1300)
!1306 = !DILocation(line: 351, column: 9, scope: !1300)
!1307 = !DILocation(line: 352, column: 13, scope: !1308)
!1308 = distinct !DILexicalBlock(scope: !1300, file: !42, line: 352, column: 13)
!1309 = !DILocation(line: 352, column: 24, scope: !1308)
!1310 = !DILocation(line: 352, column: 31, scope: !1308, atomGroup: 5, atomRank: 2)
!1311 = !DILocation(line: 352, column: 31, scope: !1308, atomGroup: 5, atomRank: 1)
!1312 = !DILocation(line: 353, column: 53, scope: !1313)
!1313 = distinct !DILexicalBlock(scope: !1308, file: !42, line: 352, column: 37)
!1314 = !DILocation(line: 353, column: 41, scope: !1313)
!1315 = !DILocation(line: 353, column: 13, scope: !1313)
!1316 = !DILocation(line: 354, column: 9, scope: !1313)
!1317 = !DILocation(line: 355, column: 13, scope: !1318)
!1318 = distinct !DILexicalBlock(scope: !1308, file: !42, line: 354, column: 16)
!1319 = !DILocation(line: 352, column: 31, scope: !1308, atomGroup: 201, atomRank: 2)
!1320 = !DILocation(line: 352, column: 31, scope: !1308, atomGroup: 201, atomRank: 1)
!1321 = !DILocation(line: 353, column: 42, scope: !1313)
!1322 = !DILocation(line: 360, column: 15, scope: !1323, atomGroup: 205, atomRank: 1)
!1323 = distinct !DILexicalBlock(scope: !1324, file: !42, line: 359, column: 29)
!1324 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 359, column: 5)
!1325 = distinct !DIAssignID()
!1326 = !DILocation(line: 360, column: 35, scope: !1323, atomGroup: 206, atomRank: 1)
!1327 = distinct !DIAssignID()
!1328 = !DILocation(line: 360, column: 57, scope: !1323, atomGroup: 207, atomRank: 1)
!1329 = distinct !DIAssignID()
!1330 = !DILocation(line: 360, column: 68, scope: !1323, atomGroup: 208, atomRank: 1)
!1331 = distinct !DIAssignID()
!1332 = !DILocation(line: 361, column: 9, scope: !1323)
!1333 = !DILocation(line: 366, column: 9, scope: !1323)
!1334 = !DILocation(line: 366, column: 65, scope: !1323)
!1335 = !DILocation(line: 367, column: 9, scope: !1323)
!1336 = !DILocation(line: 367, column: 64, scope: !1323)
!1337 = !DILocation(line: 363, column: 13, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1339, file: !42, line: 362, column: 21)
!1339 = distinct !DILexicalBlock(scope: !1323, file: !42, line: 362, column: 13)
!1340 = !DILocation(line: 364, column: 46, scope: !1338)
!1341 = !DILocation(line: 364, column: 57, scope: !1338)
!1342 = !DILocation(line: 364, column: 63, scope: !1338)
!1343 = !DILocation(line: 364, column: 45, scope: !1338)
!1344 = !DILocation(line: 364, column: 13, scope: !1338)
!1345 = !DILocation(line: 360, column: 15, scope: !1323, atomGroup: 12, atomRank: 1)
!1346 = !DILocation(line: 360, column: 35, scope: !1323, atomGroup: 13, atomRank: 1)
!1347 = !DILocation(line: 360, column: 57, scope: !1323, atomGroup: 14, atomRank: 1)
!1348 = !DILocation(line: 360, column: 68, scope: !1323, atomGroup: 15, atomRank: 1)
!1349 = !DILocation(line: 360, column: 15, scope: !1323, atomGroup: 271, atomRank: 1)
!1350 = !DILocation(line: 360, column: 35, scope: !1323, atomGroup: 272, atomRank: 1)
!1351 = !DILocation(line: 360, column: 57, scope: !1323, atomGroup: 273, atomRank: 1)
!1352 = !DILocation(line: 360, column: 68, scope: !1323, atomGroup: 274, atomRank: 1)
!1353 = !DILocation(line: 370, column: 15, scope: !1354, atomGroup: 22, atomRank: 1)
!1354 = distinct !DILexicalBlock(scope: !1355, file: !42, line: 369, column: 29)
!1355 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 369, column: 5)
!1356 = distinct !DIAssignID()
!1357 = !DILocation(line: 370, column: 35, scope: !1354, atomGroup: 23, atomRank: 1)
!1358 = distinct !DIAssignID()
!1359 = !DILocation(line: 370, column: 57, scope: !1354, atomGroup: 24, atomRank: 1)
!1360 = distinct !DIAssignID()
!1361 = !DILocation(line: 370, column: 68, scope: !1354, atomGroup: 25, atomRank: 1)
!1362 = distinct !DIAssignID()
!1363 = !DILocation(line: 371, column: 9, scope: !1354)
!1364 = !DILocation(line: 372, column: 9, scope: !1354)
!1365 = !DILocation(line: 372, column: 65, scope: !1354)
!1366 = !DILocation(line: 373, column: 9, scope: !1354)
!1367 = !DILocation(line: 373, column: 64, scope: !1354)
!1368 = !DILocation(line: 370, column: 15, scope: !1354, atomGroup: 212, atomRank: 1)
!1369 = !DILocation(line: 370, column: 35, scope: !1354, atomGroup: 213, atomRank: 1)
!1370 = !DILocation(line: 370, column: 57, scope: !1354, atomGroup: 214, atomRank: 1)
!1371 = !DILocation(line: 370, column: 68, scope: !1354, atomGroup: 215, atomRank: 1)
!1372 = !DILocation(line: 370, column: 15, scope: !1354, atomGroup: 218, atomRank: 1)
!1373 = !DILocation(line: 370, column: 35, scope: !1354, atomGroup: 219, atomRank: 1)
!1374 = !DILocation(line: 370, column: 57, scope: !1354, atomGroup: 220, atomRank: 1)
!1375 = !DILocation(line: 370, column: 68, scope: !1354, atomGroup: 221, atomRank: 1)
!1376 = !DILocation(line: 375, column: 11, scope: !1270, atomGroup: 28, atomRank: 1)
!1377 = distinct !DIAssignID()
!1378 = !DILocation(line: 376, column: 11, scope: !1270, atomGroup: 29, atomRank: 1)
!1379 = distinct !DIAssignID()
!1380 = !DILocation(line: 377, column: 11, scope: !1270, atomGroup: 30, atomRank: 1)
!1381 = distinct !DIAssignID()
!1382 = !DILocation(line: 378, column: 11, scope: !1270, atomGroup: 31, atomRank: 1)
!1383 = distinct !DIAssignID()
!1384 = !DILocation(line: 379, column: 5, scope: !1270)
!1385 = !DILocation(line: 380, column: 35, scope: !1270)
!1386 = !DILocation(line: 380, column: 46, scope: !1270)
!1387 = !DILocation(line: 380, column: 34, scope: !1270)
!1388 = !DILocation(line: 380, column: 69, scope: !1270)
!1389 = !DILocation(line: 380, column: 57, scope: !1270)
!1390 = !DILocation(line: 380, column: 5, scope: !1270)
!1391 = !DILocation(line: 382, column: 15, scope: !1392, atomGroup: 35, atomRank: 1)
!1392 = distinct !DILexicalBlock(scope: !1393, file: !42, line: 381, column: 29)
!1393 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 381, column: 5)
!1394 = distinct !DIAssignID()
!1395 = !DILocation(line: 382, column: 35, scope: !1392, atomGroup: 36, atomRank: 1)
!1396 = distinct !DIAssignID()
!1397 = !DILocation(line: 382, column: 57, scope: !1392, atomGroup: 37, atomRank: 1)
!1398 = distinct !DIAssignID()
!1399 = !DILocation(line: 382, column: 68, scope: !1392, atomGroup: 38, atomRank: 1)
!1400 = distinct !DIAssignID()
!1401 = !DILocation(line: 383, column: 9, scope: !1392)
!1402 = !DILocation(line: 384, column: 9, scope: !1392)
!1403 = !DILocation(line: 384, column: 64, scope: !1392)
!1404 = !DILocation(line: 385, column: 9, scope: !1392)
!1405 = !DILocation(line: 385, column: 63, scope: !1392)
!1406 = !DILocation(line: 382, column: 15, scope: !1392, atomGroup: 224, atomRank: 1)
!1407 = !DILocation(line: 382, column: 35, scope: !1392, atomGroup: 225, atomRank: 1)
!1408 = !DILocation(line: 382, column: 57, scope: !1392, atomGroup: 226, atomRank: 1)
!1409 = !DILocation(line: 382, column: 68, scope: !1392, atomGroup: 227, atomRank: 1)
!1410 = !DILocation(line: 382, column: 15, scope: !1392, atomGroup: 230, atomRank: 1)
!1411 = !DILocation(line: 382, column: 35, scope: !1392, atomGroup: 231, atomRank: 1)
!1412 = !DILocation(line: 382, column: 57, scope: !1392, atomGroup: 232, atomRank: 1)
!1413 = !DILocation(line: 382, column: 68, scope: !1392, atomGroup: 233, atomRank: 1)
!1414 = !DILocation(line: 387, column: 5, scope: !1270)
!1415 = !DILocation(line: 388, column: 21, scope: !1416, atomGroup: 44, atomRank: 2)
!1416 = distinct !DILexicalBlock(scope: !1417, file: !42, line: 387, column: 29)
!1417 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 387, column: 5)
!1418 = !DILocation(line: 388, column: 15, scope: !1416, atomGroup: 44, atomRank: 1)
!1419 = distinct !DIAssignID()
!1420 = !DILocation(line: 388, column: 43, scope: !1416, atomGroup: 45, atomRank: 2)
!1421 = !DILocation(line: 388, column: 35, scope: !1416, atomGroup: 45, atomRank: 1)
!1422 = distinct !DIAssignID()
!1423 = !DILocation(line: 388, column: 57, scope: !1416, atomGroup: 46, atomRank: 1)
!1424 = distinct !DIAssignID()
!1425 = !DILocation(line: 388, column: 68, scope: !1416, atomGroup: 47, atomRank: 1)
!1426 = distinct !DIAssignID()
!1427 = !DILocation(line: 389, column: 50, scope: !1416)
!1428 = !DILocation(line: 389, column: 9, scope: !1416)
!1429 = !DILocation(line: 390, column: 9, scope: !1416)
!1430 = !DILocation(line: 390, column: 71, scope: !1416)
!1431 = !DILocation(line: 391, column: 9, scope: !1416)
!1432 = !DILocation(line: 391, column: 70, scope: !1416)
!1433 = !DILocation(line: 387, column: 19, scope: !1417, atomGroup: 42, atomRank: 1)
!1434 = !DILocation(line: 387, column: 5, scope: !1270, atomGroup: 43, atomRank: 1)
!1435 = distinct !{!1435, !1414, !1436}
!1436 = !DILocation(line: 392, column: 5, scope: !1270)
!1437 = !DILocation(line: 0, scope: !1438)
!1438 = distinct !DILexicalBlock(scope: !1439, file: !42, line: 411, column: 20)
!1439 = distinct !DILexicalBlock(scope: !1440, file: !42, line: 393, column: 29)
!1440 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 393, column: 5)
!1441 = !DILocation(line: 394, column: 9, scope: !1439, atomGroup: 53, atomRank: 1)
!1442 = !DILocation(line: 430, column: 26, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1444, file: !42, line: 429, column: 37)
!1444 = distinct !DILexicalBlock(scope: !1438, file: !42, line: 429, column: 13)
!1445 = !DILocation(line: 430, column: 85, scope: !1443, atomGroup: 78, atomRank: 2)
!1446 = !DILocation(line: 430, column: 23, scope: !1443, atomGroup: 78, atomRank: 1)
!1447 = distinct !DIAssignID()
!1448 = !DILocation(line: 430, column: 107, scope: !1443, atomGroup: 79, atomRank: 2)
!1449 = !DILocation(line: 430, column: 99, scope: !1443, atomGroup: 79, atomRank: 1)
!1450 = distinct !DIAssignID()
!1451 = !DILocation(line: 430, column: 121, scope: !1443, atomGroup: 80, atomRank: 1)
!1452 = distinct !DIAssignID()
!1453 = !DILocation(line: 430, column: 132, scope: !1443, atomGroup: 81, atomRank: 1)
!1454 = distinct !DIAssignID()
!1455 = !DILocation(line: 431, column: 17, scope: !1443)
!1456 = !DILocation(line: 432, column: 17, scope: !1443)
!1457 = !DILocation(line: 433, column: 17, scope: !1443)
!1458 = !DILocation(line: 433, column: 58, scope: !1443)
!1459 = !DILocation(line: 434, column: 17, scope: !1443)
!1460 = !DILocation(line: 435, column: 17, scope: !1443)
!1461 = !DILocation(line: 435, column: 58, scope: !1443)
!1462 = !DILocation(line: 430, column: 55, scope: !1443)
!1463 = !DILocation(line: 430, column: 85, scope: !1443, atomGroup: 236, atomRank: 2)
!1464 = !DILocation(line: 430, column: 23, scope: !1443, atomGroup: 236, atomRank: 1)
!1465 = !DILocation(line: 430, column: 107, scope: !1443, atomGroup: 237, atomRank: 2)
!1466 = !DILocation(line: 430, column: 99, scope: !1443, atomGroup: 237, atomRank: 1)
!1467 = !DILocation(line: 430, column: 121, scope: !1443, atomGroup: 238, atomRank: 1)
!1468 = !DILocation(line: 430, column: 132, scope: !1443, atomGroup: 239, atomRank: 1)
!1469 = !DILocation(line: 393, column: 25, scope: !1440, atomGroup: 85, atomRank: 2)
!1470 = !DILocation(line: 415, column: 33, scope: !1438)
!1471 = !DILocation(line: 415, column: 22, scope: !1438)
!1472 = !DILocation(line: 415, column: 45, scope: !1438, atomGroup: 65, atomRank: 2)
!1473 = !DILocation(line: 415, column: 19, scope: !1438, atomGroup: 65, atomRank: 1)
!1474 = distinct !DIAssignID()
!1475 = !DILocation(line: 415, column: 67, scope: !1438, atomGroup: 66, atomRank: 2)
!1476 = !DILocation(line: 415, column: 59, scope: !1438, atomGroup: 66, atomRank: 1)
!1477 = distinct !DIAssignID()
!1478 = !DILocation(line: 415, column: 81, scope: !1438, atomGroup: 67, atomRank: 1)
!1479 = distinct !DIAssignID()
!1480 = !DILocation(line: 415, column: 92, scope: !1438, atomGroup: 68, atomRank: 1)
!1481 = distinct !DIAssignID()
!1482 = !DILocation(line: 416, column: 42, scope: !1438)
!1483 = !DILocation(line: 416, column: 13, scope: !1438)
!1484 = !DILocation(line: 417, column: 13, scope: !1438)
!1485 = !DILocation(line: 418, column: 13, scope: !1438)
!1486 = !DILocation(line: 418, column: 54, scope: !1438)
!1487 = !DILocation(line: 419, column: 13, scope: !1438)
!1488 = !DILocation(line: 421, column: 13, scope: !1438, atomGroup: 69, atomRank: 1)
!1489 = !DILocation(line: 393, column: 5, scope: !1270, atomGroup: 52, atomRank: 1)
!1490 = !DILocation(line: 423, column: 22, scope: !1438)
!1491 = !DILocation(line: 423, column: 45, scope: !1438, atomGroup: 70, atomRank: 2)
!1492 = !DILocation(line: 423, column: 19, scope: !1438, atomGroup: 70, atomRank: 1)
!1493 = distinct !DIAssignID()
!1494 = !DILocation(line: 423, column: 67, scope: !1438, atomGroup: 71, atomRank: 2)
!1495 = !DILocation(line: 423, column: 59, scope: !1438, atomGroup: 71, atomRank: 1)
!1496 = distinct !DIAssignID()
!1497 = !DILocation(line: 423, column: 81, scope: !1438, atomGroup: 72, atomRank: 1)
!1498 = distinct !DIAssignID()
!1499 = !DILocation(line: 423, column: 92, scope: !1438, atomGroup: 73, atomRank: 1)
!1500 = distinct !DIAssignID()
!1501 = !DILocation(line: 424, column: 13, scope: !1438)
!1502 = !DILocation(line: 425, column: 13, scope: !1438)
!1503 = !DILocation(line: 425, column: 69, scope: !1438)
!1504 = !DILocation(line: 426, column: 13, scope: !1438)
!1505 = !DILocation(line: 426, column: 68, scope: !1438)
!1506 = !DILocation(line: 441, column: 37, scope: !1507)
!1507 = distinct !DILexicalBlock(scope: !1508, file: !42, line: 440, column: 29)
!1508 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 440, column: 5)
!1509 = !DILocation(line: 441, column: 34, scope: !1507)
!1510 = !DILocation(line: 441, column: 9, scope: !1507)
!1511 = !DILocation(line: 443, column: 11, scope: !1270, atomGroup: 92, atomRank: 1)
!1512 = distinct !DIAssignID()
!1513 = !DILocation(line: 444, column: 11, scope: !1270, atomGroup: 93, atomRank: 1)
!1514 = distinct !DIAssignID()
!1515 = !DILocation(line: 445, column: 11, scope: !1270, atomGroup: 94, atomRank: 1)
!1516 = distinct !DIAssignID()
!1517 = !DILocation(line: 446, column: 11, scope: !1270, atomGroup: 95, atomRank: 1)
!1518 = distinct !DIAssignID()
!1519 = !DILocation(line: 447, column: 5, scope: !1270)
!1520 = !DILocation(line: 448, column: 41, scope: !1270)
!1521 = !DILocation(line: 448, column: 52, scope: !1270)
!1522 = !DILocation(line: 448, column: 40, scope: !1270)
!1523 = !DILocation(line: 448, column: 5, scope: !1270)
!1524 = distinct !DIAssignID()
!1525 = !DILocation(line: 0, scope: !1282)
!1526 = !DILocation(line: 452, column: 15, scope: !1282, atomGroup: 97, atomRank: 1)
!1527 = distinct !DIAssignID()
!1528 = !DILocation(line: 453, column: 15, scope: !1282, atomGroup: 98, atomRank: 1)
!1529 = distinct !DIAssignID()
!1530 = !DILocation(line: 454, column: 15, scope: !1282, atomGroup: 99, atomRank: 1)
!1531 = distinct !DIAssignID()
!1532 = !DILocation(line: 455, column: 15, scope: !1282, atomGroup: 100, atomRank: 1)
!1533 = distinct !DIAssignID()
!1534 = !DILocation(line: 457, column: 13, scope: !1535)
!1535 = distinct !DILexicalBlock(scope: !1536, file: !42, line: 456, column: 33)
!1536 = distinct !DILexicalBlock(scope: !1282, file: !42, line: 456, column: 9)
!1537 = !DILocation(line: 458, column: 13, scope: !1535)
!1538 = !DILocation(line: 459, column: 49, scope: !1535)
!1539 = !DILocation(line: 459, column: 60, scope: !1535)
!1540 = !DILocation(line: 459, column: 48, scope: !1535)
!1541 = !DILocation(line: 459, column: 13, scope: !1535)
!1542 = !DILocation(line: 461, column: 15, scope: !1282, atomGroup: 106, atomRank: 1)
!1543 = distinct !DIAssignID()
!1544 = !DILocation(line: 462, column: 15, scope: !1282, atomGroup: 107, atomRank: 1)
!1545 = distinct !DIAssignID()
!1546 = !DILocation(line: 463, column: 15, scope: !1282, atomGroup: 108, atomRank: 1)
!1547 = distinct !DIAssignID()
!1548 = !DILocation(line: 464, column: 15, scope: !1282, atomGroup: 109, atomRank: 1)
!1549 = distinct !DIAssignID()
!1550 = !DILocation(line: 466, column: 13, scope: !1551)
!1551 = distinct !DILexicalBlock(scope: !1552, file: !42, line: 465, column: 33)
!1552 = distinct !DILexicalBlock(scope: !1282, file: !42, line: 465, column: 9)
!1553 = !DILocation(line: 467, column: 13, scope: !1551)
!1554 = !DILocation(line: 468, column: 52, scope: !1551)
!1555 = !DILocation(line: 468, column: 51, scope: !1551)
!1556 = !DILocation(line: 468, column: 13, scope: !1551)
!1557 = !DILocation(line: 472, column: 21, scope: !1558)
!1558 = distinct !DILexicalBlock(scope: !1559, file: !42, line: 471, column: 29)
!1559 = distinct !DILexicalBlock(scope: !1270, file: !42, line: 471, column: 5)
!1560 = !DILocation(line: 472, column: 32, scope: !1558)
!1561 = !DILocation(line: 472, column: 20, scope: !1558)
!1562 = !DILocation(line: 472, column: 9, scope: !1558)
!1563 = !DILocation(line: 474, column: 5, scope: !1270)
!1564 = !DILocation(line: 475, column: 23, scope: !1270)
!1565 = !DILocation(line: 475, column: 34, scope: !1270)
!1566 = !DILocation(line: 475, column: 5, scope: !1270)
!1567 = !DILocation(line: 476, column: 1, scope: !1270)
!1568 = !DILocation(line: 476, column: 1, scope: !1270, atomGroup: 120, atomRank: 1)
!1569 = !DISubprogram(name: "Sprite_DrawPicture", scope: !14, file: !14, line: 93, type: !1570, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1570 = !DISubroutineType(types: !1571)
!1571 = !{null, !304, !19, !19, !19}
!1572 = !DISubprogram(name: "FlashAnim_Blink", scope: !14, file: !14, line: 110, type: !1573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1573 = !DISubroutineType(types: !1574)
!1574 = !{null, !518, !519, !1201, !19}
!1575 = !DISubprogram(name: "FlashAnim_Talk", scope: !14, file: !14, line: 111, type: !1573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1576 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !14, file: !14, line: 112, type: !1577, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1577 = !DISubroutineType(types: !1578)
!1578 = !{null, !518, !519, !19}
!1579 = !DISubprogram(name: "Flash_ClipSetColor", scope: !14, file: !14, line: 147, type: !1580, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1580 = !DISubroutineType(types: !1581)
!1581 = !{null, !518, !519, !254}
!1582 = !DISubprogram(name: "FlashAnim_Sheet", scope: !14, file: !14, line: 113, type: !1583, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1583 = !DISubroutineType(types: !1584)
!1584 = !{null, !518, !519, !1201, !1201, !526, !19, !19, !19}
!1585 = !DISubprogram(name: "FlashAnim_Scroll", scope: !14, file: !14, line: 115, type: !1586, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1586 = !DISubroutineType(types: !1587)
!1587 = !{null, !518, !519, !526, !1588, !1588, !254, !254}
!1588 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !254, size: 64)
!1589 = !DISubprogram(name: "Flash_Draw", scope: !14, file: !14, line: 102, type: !1265, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1590 = !DISubprogram(name: "IconWin_Draw", scope: !14, file: !14, line: 124, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1591 = !DISubprogram(name: "MsgWin_Draw", scope: !14, file: !14, line: 118, type: !1592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1592 = !DISubroutineType(types: !1593)
!1593 = !{null, !19, !19, !19}
!1594 = distinct !DISubprogram(name: "DuelMenu_ClipGoto", scope: !42, file: !42, line: 479, type: !1595, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1597, keyInstructions: true)
!1595 = !DISubroutineType(types: !1596)
!1596 = !{null, !19, !512}
!1597 = !{!1598, !1599, !1600, !1601, !1602, !1603}
!1598 = !DILocalVariable(name: "level", arg: 1, scope: !1594, file: !42, line: 479, type: !19)
!1599 = !DILocalVariable(name: "label", arg: 2, scope: !1594, file: !42, line: 479, type: !512)
!1600 = !DILocalVariable(name: "ref", scope: !1594, file: !42, line: 480, type: !312)
!1601 = !DILocalVariable(name: "name", scope: !1594, file: !42, line: 481, type: !327)
!1602 = !DILocalVariable(name: "flash", scope: !1594, file: !42, line: 482, type: !332)
!1603 = !DILocalVariable(name: "i", scope: !1594, file: !42, line: 483, type: !19)
!1604 = distinct !DIAssignID()
!1605 = !DILocation(line: 0, scope: !1594)
!1606 = distinct !DIAssignID()
!1607 = !DILocation(line: 480, column: 5, scope: !1594)
!1608 = !DILocation(line: 481, column: 5, scope: !1594)
!1609 = !DILocation(line: 482, column: 38, scope: !1594)
!1610 = !DILocation(line: 482, column: 49, scope: !1594)
!1611 = !DILocation(line: 485, column: 5, scope: !1594, atomGroup: 2, atomRank: 1)
!1612 = !DILocation(line: 487, column: 54, scope: !1613)
!1613 = distinct !DILexicalBlock(scope: !1594, file: !42, line: 485, column: 20)
!1614 = !DILocation(line: 487, column: 43, scope: !1613)
!1615 = !DILocation(line: 487, column: 65, scope: !1613)
!1616 = !DILocation(line: 487, column: 9, scope: !1613)
!1617 = !DILocation(line: 488, column: 9, scope: !1613, atomGroup: 3, atomRank: 1)
!1618 = !DILocation(line: 490, column: 37, scope: !1613)
!1619 = !DILocation(line: 490, column: 59, scope: !1613)
!1620 = !DILocation(line: 490, column: 9, scope: !1613)
!1621 = !DILocation(line: 491, column: 9, scope: !1613, atomGroup: 4, atomRank: 1)
!1622 = !DILocation(line: 493, column: 35, scope: !1613)
!1623 = !DILocation(line: 493, column: 57, scope: !1613)
!1624 = !DILocation(line: 493, column: 9, scope: !1613)
!1625 = !DILocation(line: 494, column: 9, scope: !1613, atomGroup: 5, atomRank: 1)
!1626 = !DILocation(line: 496, column: 48, scope: !1613)
!1627 = !DILocation(line: 496, column: 70, scope: !1613)
!1628 = !DILocation(line: 496, column: 9, scope: !1613)
!1629 = !DILocation(line: 497, column: 25, scope: !1613)
!1630 = !DILocation(line: 497, column: 9, scope: !1613)
!1631 = !DILocation(line: 498, column: 9, scope: !1613)
!1632 = !DILocation(line: 499, column: 17, scope: !1613)
!1633 = !DILocation(line: 499, column: 17, scope: !1613, atomGroup: 6, atomRank: 2)
!1634 = !DILocation(line: 499, column: 9, scope: !1613, atomGroup: 6, atomRank: 1)
!1635 = !DILocation(line: 502, column: 17, scope: !1636)
!1636 = distinct !DILexicalBlock(scope: !1637, file: !42, line: 501, column: 37)
!1637 = distinct !DILexicalBlock(scope: !1638, file: !42, line: 501, column: 13)
!1638 = distinct !DILexicalBlock(scope: !1613, file: !42, line: 499, column: 40)
!1639 = !DILocation(line: 503, column: 17, scope: !1636)
!1640 = !DILocation(line: 504, column: 17, scope: !1636)
!1641 = !DILocation(line: 502, column: 66, scope: !1636)
!1642 = !DILocation(line: 502, column: 88, scope: !1636)
!1643 = !DILocation(line: 532, column: 1, scope: !1594)
!1644 = !DILocation(line: 510, column: 62, scope: !1638)
!1645 = !DILocation(line: 510, column: 13, scope: !1638)
!1646 = !DILocation(line: 513, column: 13, scope: !1638, atomGroup: 13, atomRank: 1)
!1647 = !DILocation(line: 517, column: 17, scope: !1613)
!1648 = !DILocation(line: 517, column: 17, scope: !1613, atomGroup: 15, atomRank: 2)
!1649 = !DILocation(line: 517, column: 9, scope: !1613, atomGroup: 15, atomRank: 1)
!1650 = !DILocation(line: 519, column: 38, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1613, file: !42, line: 517, column: 40)
!1652 = !DILocation(line: 519, column: 27, scope: !1651)
!1653 = !DILocation(line: 520, column: 32, scope: !1651)
!1654 = !DILocation(line: 520, column: 21, scope: !1651)
!1655 = !DILocation(line: 520, column: 57, scope: !1651)
!1656 = !DILocation(line: 519, column: 13, scope: !1651)
!1657 = !DILocation(line: 521, column: 13, scope: !1651, atomGroup: 16, atomRank: 1)
!1658 = !DILocation(line: 525, column: 65, scope: !1651)
!1659 = !DILocation(line: 525, column: 81, scope: !1651)
!1660 = !DILocation(line: 525, column: 70, scope: !1651)
!1661 = !DILocation(line: 525, column: 90, scope: !1651)
!1662 = !DILocation(line: 525, column: 13, scope: !1651)
!1663 = !DILocation(line: 526, column: 13, scope: !1651, atomGroup: 17, atomRank: 1)
!1664 = !DILocation(line: 532, column: 1, scope: !1594, atomGroup: 19, atomRank: 1)
!1665 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !14, file: !14, line: 106, type: !1666, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1666 = !DISubroutineType(types: !1667)
!1667 = !{null, !518, !519, !512}
!1668 = distinct !DISubprogram(name: "DuelMenu_Update", scope: !42, file: !42, line: 536, type: !274, scopeLine: 536, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1669, keyInstructions: true)
!1669 = !{!1670}
!1670 = !DILocalVariable(name: "i", scope: !1668, file: !42, line: 537, type: !19)
!1671 = !DILocation(line: 539, column: 9, scope: !1672)
!1672 = distinct !DILexicalBlock(scope: !1668, file: !42, line: 539, column: 9)
!1673 = !DILocation(line: 539, column: 20, scope: !1672)
!1674 = !DILocation(line: 539, column: 26, scope: !1672)
!1675 = !DILocation(line: 539, column: 26, scope: !1672, atomGroup: 1, atomRank: 2)
!1676 = !DILocation(line: 0, scope: !1672)
!1677 = !DILocation(line: 539, column: 26, scope: !1672, atomGroup: 1, atomRank: 1)
!1678 = !DILocation(line: 540, column: 28, scope: !1679, atomGroup: 2, atomRank: 1)
!1679 = distinct !DILexicalBlock(scope: !1680, file: !42, line: 540, column: 13)
!1680 = distinct !DILexicalBlock(scope: !1672, file: !42, line: 539, column: 34)
!1681 = !DILocation(line: 541, column: 30, scope: !1682, atomGroup: 3, atomRank: 2)
!1682 = distinct !DILexicalBlock(scope: !1679, file: !42, line: 540, column: 37)
!1683 = !DILocation(line: 542, column: 9, scope: !1682)
!1684 = !DILocation(line: 544, column: 28, scope: !1685, atomGroup: 4, atomRank: 1)
!1685 = distinct !DILexicalBlock(scope: !1686, file: !42, line: 544, column: 13)
!1686 = distinct !DILexicalBlock(scope: !1672, file: !42, line: 543, column: 12)
!1687 = !DILocation(line: 545, column: 30, scope: !1688, atomGroup: 5, atomRank: 2)
!1688 = distinct !DILexicalBlock(scope: !1685, file: !42, line: 544, column: 37)
!1689 = !DILocation(line: 546, column: 9, scope: !1688)
!1690 = !DILocation(line: 548, column: 10, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1668, file: !42, line: 548, column: 9)
!1692 = !DILocation(line: 548, column: 21, scope: !1691)
!1693 = !DILocation(line: 548, column: 27, scope: !1691)
!1694 = !DILocation(line: 548, column: 27, scope: !1691, atomGroup: 6, atomRank: 2)
!1695 = !DILocation(line: 548, column: 32, scope: !1691, atomGroup: 6, atomRank: 1)
!1696 = !DILocation(line: 548, column: 46, scope: !1691)
!1697 = !DILocation(line: 548, column: 56, scope: !1691, atomGroup: 7, atomRank: 2)
!1698 = !DILocation(line: 548, column: 32, scope: !1691, atomGroup: 7, atomRank: 1)
!1699 = !DILocation(line: 549, column: 13, scope: !1700)
!1700 = distinct !DILexicalBlock(scope: !1701, file: !42, line: 549, column: 13)
!1701 = distinct !DILexicalBlock(scope: !1691, file: !42, line: 548, column: 62)
!1702 = !DILocation(line: 549, column: 30, scope: !1700, atomGroup: 8, atomRank: 2)
!1703 = !DILocation(line: 554, column: 24, scope: !1704)
!1704 = distinct !DILexicalBlock(scope: !1705, file: !42, line: 553, column: 29)
!1705 = distinct !DILexicalBlock(scope: !1668, file: !42, line: 553, column: 5)
!1706 = !DILocation(line: 549, column: 30, scope: !1700, atomGroup: 8, atomRank: 1)
!1707 = !DILocation(line: 550, column: 24, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1700, file: !42, line: 549, column: 36)
!1709 = !DILocation(line: 550, column: 31, scope: !1708, atomGroup: 9, atomRank: 1)
!1710 = !DILocation(line: 550, column: 59, scope: !1708)
!1711 = !DILocation(line: 550, column: 70, scope: !1708)
!1712 = !DILocation(line: 550, column: 77, scope: !1708, atomGroup: 10, atomRank: 2)
!1713 = !DILocation(line: 550, column: 47, scope: !1708)
!1714 = !DILocation(line: 550, column: 57, scope: !1708, atomGroup: 10, atomRank: 1)
!1715 = !DILocation(line: 550, column: 105, scope: !1708)
!1716 = !DILocation(line: 550, column: 116, scope: !1708)
!1717 = !DILocation(line: 550, column: 146, scope: !1708)
!1718 = !DILocation(line: 550, column: 82, scope: !1708)
!1719 = !DILocation(line: 551, column: 9, scope: !1708)
!1720 = !DILocation(line: 0, scope: !1668)
!1721 = !DILocation(line: 554, column: 35, scope: !1704)
!1722 = !DILocation(line: 554, column: 23, scope: !1704)
!1723 = !DILocation(line: 554, column: 9, scope: !1704)
!1724 = !DILocation(line: 556, column: 1, scope: !1668, atomGroup: 16, atomRank: 1)
!1725 = !DISubprogram(name: "Voice_GetStat", scope: !14, file: !14, line: 126, type: !1726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1726 = !DISubroutineType(types: !1727)
!1727 = !{!19, !19}
!1728 = !DISubprogram(name: "Flash_Advance", scope: !14, file: !14, line: 101, type: !1265, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1729 = distinct !DISubprogram(name: "DuelMenu_Input", scope: !42, file: !42, line: 562, type: !1730, scopeLine: 562, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1732, keyInstructions: true)
!1730 = !DISubroutineType(types: !1731)
!1731 = !{null, !1201}
!1732 = !{!1733, !1734, !1742, !1744, !1749, !1752, !1758}
!1733 = !DILocalVariable(name: "result", arg: 1, scope: !1729, file: !42, line: 562, type: !1201)
!1734 = !DILocalVariable(name: "name", scope: !1735, file: !42, line: 606, type: !327)
!1735 = distinct !DILexicalBlock(scope: !1736, file: !42, line: 605, column: 21)
!1736 = distinct !DILexicalBlock(scope: !1737, file: !42, line: 604, column: 55)
!1737 = distinct !DILexicalBlock(scope: !1738, file: !42, line: 602, column: 54)
!1738 = distinct !DILexicalBlock(scope: !1739, file: !42, line: 602, column: 20)
!1739 = distinct !DILexicalBlock(scope: !1740, file: !42, line: 587, column: 20)
!1740 = distinct !DILexicalBlock(scope: !1741, file: !42, line: 572, column: 13)
!1741 = distinct !DILexicalBlock(scope: !1729, file: !42, line: 570, column: 31)
!1742 = !DILocalVariable(name: "name", scope: !1743, file: !42, line: 626, type: !327)
!1743 = distinct !DILexicalBlock(scope: !1736, file: !42, line: 625, column: 22)
!1744 = !DILocalVariable(name: "name", scope: !1745, file: !42, line: 670, type: !327)
!1745 = distinct !DILexicalBlock(scope: !1746, file: !42, line: 669, column: 54)
!1746 = distinct !DILexicalBlock(scope: !1747, file: !42, line: 669, column: 20)
!1747 = distinct !DILexicalBlock(scope: !1748, file: !42, line: 659, column: 20)
!1748 = distinct !DILexicalBlock(scope: !1741, file: !42, line: 649, column: 13)
!1749 = !DILocalVariable(name: "name", scope: !1750, file: !42, line: 688, type: !327)
!1750 = distinct !DILexicalBlock(scope: !1751, file: !42, line: 687, column: 54)
!1751 = distinct !DILexicalBlock(scope: !1746, file: !42, line: 687, column: 20)
!1752 = !DILocalVariable(name: "name", scope: !1753, file: !42, line: 731, type: !327)
!1753 = distinct !DILexicalBlock(scope: !1754, file: !42, line: 730, column: 54)
!1754 = distinct !DILexicalBlock(scope: !1755, file: !42, line: 730, column: 20)
!1755 = distinct !DILexicalBlock(scope: !1756, file: !42, line: 721, column: 20)
!1756 = distinct !DILexicalBlock(scope: !1757, file: !42, line: 712, column: 20)
!1757 = distinct !DILexicalBlock(scope: !1741, file: !42, line: 703, column: 13)
!1758 = !DILocalVariable(name: "name", scope: !1759, file: !42, line: 784, type: !327)
!1759 = distinct !DILexicalBlock(scope: !1760, file: !42, line: 783, column: 54)
!1760 = distinct !DILexicalBlock(scope: !1761, file: !42, line: 783, column: 20)
!1761 = distinct !DILexicalBlock(scope: !1762, file: !42, line: 765, column: 20)
!1762 = distinct !DILexicalBlock(scope: !1763, file: !42, line: 755, column: 20)
!1763 = distinct !DILexicalBlock(scope: !1741, file: !42, line: 745, column: 13)
!1764 = distinct !DIAssignID()
!1765 = !DILocation(line: 0, scope: !1594, inlinedAt: !1766)
!1766 = distinct !DILocation(line: 567, column: 9, scope: !1767)
!1767 = distinct !DILexicalBlock(scope: !1768, file: !42, line: 566, column: 34)
!1768 = distinct !DILexicalBlock(scope: !1729, file: !42, line: 566, column: 9)
!1769 = distinct !DIAssignID()
!1770 = distinct !DIAssignID()
!1771 = !DILocation(line: 0, scope: !1735)
!1772 = distinct !DIAssignID()
!1773 = !DILocation(line: 0, scope: !1743)
!1774 = distinct !DIAssignID()
!1775 = !DILocation(line: 0, scope: !1745)
!1776 = distinct !DIAssignID()
!1777 = !DILocation(line: 0, scope: !1750)
!1778 = distinct !DIAssignID()
!1779 = !DILocation(line: 0, scope: !1753)
!1780 = distinct !DIAssignID()
!1781 = !DILocation(line: 0, scope: !1759)
!1782 = !DILocation(line: 0, scope: !1729)
!1783 = !DILocation(line: 563, column: 11, scope: !1784)
!1784 = distinct !DILexicalBlock(scope: !1729, file: !42, line: 563, column: 9)
!1785 = !DILocation(line: 563, column: 31, scope: !1784)
!1786 = !DILocation(line: 563, column: 37, scope: !1784)
!1787 = !DILocation(line: 563, column: 37, scope: !1784, atomGroup: 1, atomRank: 2)
!1788 = !DILocation(line: 563, column: 9, scope: !1784, atomGroup: 1, atomRank: 1)
!1789 = !DILocation(line: 566, column: 22, scope: !1768)
!1790 = !DILocation(line: 566, column: 28, scope: !1768)
!1791 = !DILocation(line: 566, column: 28, scope: !1768, atomGroup: 3, atomRank: 2)
!1792 = !DILocation(line: 566, column: 9, scope: !1768, atomGroup: 3, atomRank: 1)
!1793 = !DILocation(line: 480, column: 5, scope: !1594, inlinedAt: !1766)
!1794 = !DILocation(line: 481, column: 5, scope: !1594, inlinedAt: !1766)
!1795 = !DILocation(line: 482, column: 49, scope: !1594, inlinedAt: !1766)
!1796 = !DILocation(line: 487, column: 54, scope: !1613, inlinedAt: !1766)
!1797 = !DILocation(line: 487, column: 43, scope: !1613, inlinedAt: !1766)
!1798 = !DILocation(line: 487, column: 65, scope: !1613, inlinedAt: !1766)
!1799 = !DILocation(line: 487, column: 9, scope: !1613, inlinedAt: !1766)
!1800 = !DILocation(line: 532, column: 1, scope: !1594, inlinedAt: !1766)
!1801 = !DILocation(line: 568, column: 9, scope: !1767)
!1802 = !DILocation(line: 568, column: 20, scope: !1767)
!1803 = !DILocation(line: 568, column: 26, scope: !1767)
!1804 = !DILocation(line: 568, column: 26, scope: !1767, atomGroup: 4, atomRank: 2)
!1805 = !DILocation(line: 568, column: 26, scope: !1767, atomGroup: 4, atomRank: 1)
!1806 = !DILocation(line: 570, column: 13, scope: !1729)
!1807 = !DILocation(line: 569, column: 5, scope: !1767)
!1808 = !DILocation(line: 570, column: 24, scope: !1729)
!1809 = !DILocation(line: 570, column: 24, scope: !1729, atomGroup: 5, atomRank: 2)
!1810 = !DILocation(line: 570, column: 5, scope: !1729, atomGroup: 5, atomRank: 1)
!1811 = !DILocation(line: 572, column: 21, scope: !1740)
!1812 = !DILocation(line: 572, column: 32, scope: !1740)
!1813 = !DILocation(line: 572, column: 32, scope: !1740, atomGroup: 6, atomRank: 2)
!1814 = !DILocation(line: 572, column: 32, scope: !1740, atomGroup: 6, atomRank: 1)
!1815 = !DILocation(line: 573, column: 24, scope: !1816)
!1816 = distinct !DILexicalBlock(scope: !1740, file: !42, line: 572, column: 46)
!1817 = !DILocation(line: 573, column: 29, scope: !1816, atomGroup: 7, atomRank: 1)
!1818 = !DILocation(line: 574, column: 31, scope: !1816)
!1819 = !DILocation(line: 574, column: 42, scope: !1816)
!1820 = !DILocation(line: 574, column: 13, scope: !1816)
!1821 = !DILocation(line: 575, column: 13, scope: !1816)
!1822 = !DILocation(line: 575, column: 24, scope: !1816)
!1823 = !DILocation(line: 575, column: 39, scope: !1816)
!1824 = !DILocation(line: 575, column: 45, scope: !1816)
!1825 = !DILocation(line: 575, column: 45, scope: !1816, atomGroup: 8, atomRank: 2)
!1826 = !DILocation(line: 575, column: 45, scope: !1816, atomGroup: 8, atomRank: 1)
!1827 = !DILocation(line: 576, column: 17, scope: !1828)
!1828 = distinct !DILexicalBlock(scope: !1816, file: !42, line: 576, column: 17)
!1829 = !DILocation(line: 576, column: 28, scope: !1828)
!1830 = !DILocation(line: 576, column: 34, scope: !1828)
!1831 = !DILocation(line: 576, column: 34, scope: !1828, atomGroup: 9, atomRank: 2)
!1832 = !DILocation(line: 576, column: 34, scope: !1828, atomGroup: 9, atomRank: 1)
!1833 = !DILocation(line: 577, column: 32, scope: !1834)
!1834 = distinct !DILexicalBlock(scope: !1835, file: !42, line: 577, column: 21)
!1835 = distinct !DILexicalBlock(scope: !1828, file: !42, line: 576, column: 42)
!1836 = !DILocation(line: 577, column: 47, scope: !1834)
!1837 = !DILocation(line: 577, column: 21, scope: !1834)
!1838 = !DILocation(line: 577, column: 54, scope: !1834, atomGroup: 10, atomRank: 2)
!1839 = !DILocation(line: 577, column: 54, scope: !1834, atomGroup: 10, atomRank: 1)
!1840 = !DILocation(line: 578, column: 54, scope: !1841, atomGroup: 11, atomRank: 1)
!1841 = distinct !DILexicalBlock(scope: !1834, file: !42, line: 577, column: 60)
!1842 = !DILocation(line: 581, column: 17, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1816, file: !42, line: 581, column: 17)
!1844 = !DILocation(line: 579, column: 17, scope: !1841)
!1845 = !DILocation(line: 581, column: 28, scope: !1843)
!1846 = !DILocation(line: 581, column: 43, scope: !1843)
!1847 = !DILocation(line: 581, column: 50, scope: !1843, atomGroup: 12, atomRank: 2)
!1848 = !DILocation(line: 581, column: 50, scope: !1843, atomGroup: 12, atomRank: 1)
!1849 = !DILocation(line: 582, column: 50, scope: !1850, atomGroup: 13, atomRank: 1)
!1850 = distinct !DILexicalBlock(scope: !1843, file: !42, line: 581, column: 55)
!1851 = !DILocation(line: 584, column: 31, scope: !1816)
!1852 = !DILocation(line: 584, column: 42, scope: !1816)
!1853 = !DILocation(line: 583, column: 13, scope: !1850)
!1854 = !DILocation(line: 584, column: 13, scope: !1816)
!1855 = !DILocation(line: 585, column: 13, scope: !1816)
!1856 = !DILocation(line: 585, column: 24, scope: !1816)
!1857 = !DILocation(line: 585, column: 31, scope: !1816, atomGroup: 14, atomRank: 1)
!1858 = !DILocation(line: 585, column: 59, scope: !1816)
!1859 = !DILocation(line: 585, column: 70, scope: !1816)
!1860 = !DILocation(line: 585, column: 77, scope: !1816, atomGroup: 15, atomRank: 2)
!1861 = !DILocation(line: 585, column: 47, scope: !1816)
!1862 = !DILocation(line: 585, column: 57, scope: !1816, atomGroup: 15, atomRank: 1)
!1863 = !DILocation(line: 585, column: 105, scope: !1816)
!1864 = !DILocation(line: 585, column: 116, scope: !1816)
!1865 = !DILocation(line: 585, column: 146, scope: !1816)
!1866 = !DILocation(line: 585, column: 82, scope: !1816)
!1867 = !DILocation(line: 586, column: 13, scope: !1816)
!1868 = !DILocation(line: 587, column: 9, scope: !1816)
!1869 = !DILocation(line: 587, column: 39, scope: !1739)
!1870 = !DILocation(line: 587, column: 39, scope: !1739, atomGroup: 16, atomRank: 2)
!1871 = !DILocation(line: 587, column: 39, scope: !1739, atomGroup: 16, atomRank: 1)
!1872 = !DILocation(line: 588, column: 24, scope: !1873)
!1873 = distinct !DILexicalBlock(scope: !1739, file: !42, line: 587, column: 53)
!1874 = !DILocation(line: 588, column: 29, scope: !1873, atomGroup: 17, atomRank: 1)
!1875 = !DILocation(line: 589, column: 31, scope: !1873)
!1876 = !DILocation(line: 589, column: 42, scope: !1873)
!1877 = !DILocation(line: 589, column: 13, scope: !1873)
!1878 = !DILocation(line: 590, column: 13, scope: !1873)
!1879 = !DILocation(line: 590, column: 24, scope: !1873)
!1880 = !DILocation(line: 590, column: 39, scope: !1873)
!1881 = !DILocation(line: 590, column: 45, scope: !1873)
!1882 = !DILocation(line: 590, column: 45, scope: !1873, atomGroup: 18, atomRank: 2)
!1883 = !DILocation(line: 590, column: 45, scope: !1873, atomGroup: 18, atomRank: 1)
!1884 = !DILocation(line: 591, column: 17, scope: !1885)
!1885 = distinct !DILexicalBlock(scope: !1873, file: !42, line: 591, column: 17)
!1886 = !DILocation(line: 591, column: 28, scope: !1885)
!1887 = !DILocation(line: 591, column: 34, scope: !1885)
!1888 = !DILocation(line: 591, column: 34, scope: !1885, atomGroup: 19, atomRank: 2)
!1889 = !DILocation(line: 591, column: 34, scope: !1885, atomGroup: 19, atomRank: 1)
!1890 = !DILocation(line: 592, column: 32, scope: !1891)
!1891 = distinct !DILexicalBlock(scope: !1892, file: !42, line: 592, column: 21)
!1892 = distinct !DILexicalBlock(scope: !1885, file: !42, line: 591, column: 42)
!1893 = !DILocation(line: 592, column: 47, scope: !1891)
!1894 = !DILocation(line: 592, column: 21, scope: !1891)
!1895 = !DILocation(line: 592, column: 54, scope: !1891, atomGroup: 20, atomRank: 2)
!1896 = !DILocation(line: 592, column: 54, scope: !1891, atomGroup: 20, atomRank: 1)
!1897 = !DILocation(line: 593, column: 54, scope: !1898, atomGroup: 21, atomRank: 1)
!1898 = distinct !DILexicalBlock(scope: !1891, file: !42, line: 592, column: 60)
!1899 = !DILocation(line: 596, column: 17, scope: !1900)
!1900 = distinct !DILexicalBlock(scope: !1873, file: !42, line: 596, column: 17)
!1901 = !DILocation(line: 594, column: 17, scope: !1898)
!1902 = !DILocation(line: 596, column: 28, scope: !1900)
!1903 = !DILocation(line: 596, column: 43, scope: !1900)
!1904 = !DILocation(line: 596, column: 50, scope: !1900, atomGroup: 22, atomRank: 2)
!1905 = !DILocation(line: 596, column: 50, scope: !1900, atomGroup: 22, atomRank: 1)
!1906 = !DILocation(line: 597, column: 50, scope: !1907, atomGroup: 23, atomRank: 1)
!1907 = distinct !DILexicalBlock(scope: !1900, file: !42, line: 596, column: 56)
!1908 = !DILocation(line: 599, column: 31, scope: !1873)
!1909 = !DILocation(line: 599, column: 42, scope: !1873)
!1910 = !DILocation(line: 598, column: 13, scope: !1907)
!1911 = !DILocation(line: 599, column: 13, scope: !1873)
!1912 = !DILocation(line: 600, column: 13, scope: !1873)
!1913 = !DILocation(line: 600, column: 24, scope: !1873)
!1914 = !DILocation(line: 600, column: 31, scope: !1873, atomGroup: 24, atomRank: 1)
!1915 = !DILocation(line: 600, column: 59, scope: !1873)
!1916 = !DILocation(line: 600, column: 70, scope: !1873)
!1917 = !DILocation(line: 600, column: 77, scope: !1873, atomGroup: 25, atomRank: 2)
!1918 = !DILocation(line: 600, column: 47, scope: !1873)
!1919 = !DILocation(line: 600, column: 57, scope: !1873, atomGroup: 25, atomRank: 1)
!1920 = !DILocation(line: 600, column: 105, scope: !1873)
!1921 = !DILocation(line: 600, column: 116, scope: !1873)
!1922 = !DILocation(line: 600, column: 146, scope: !1873)
!1923 = !DILocation(line: 600, column: 82, scope: !1873)
!1924 = !DILocation(line: 601, column: 13, scope: !1873)
!1925 = !DILocation(line: 602, column: 9, scope: !1873)
!1926 = !DILocation(line: 602, column: 28, scope: !1738)
!1927 = !DILocation(line: 602, column: 40, scope: !1738)
!1928 = !DILocation(line: 602, column: 40, scope: !1738, atomGroup: 26, atomRank: 2)
!1929 = !DILocation(line: 602, column: 40, scope: !1738, atomGroup: 26, atomRank: 1)
!1930 = !DILocation(line: 603, column: 24, scope: !1737)
!1931 = !DILocation(line: 603, column: 29, scope: !1737, atomGroup: 27, atomRank: 1)
!1932 = !DILocation(line: 604, column: 21, scope: !1737)
!1933 = !DILocation(line: 604, column: 32, scope: !1737)
!1934 = !DILocation(line: 604, column: 47, scope: !1737)
!1935 = !DILocation(line: 604, column: 21, scope: !1737, atomGroup: 28, atomRank: 2)
!1936 = !DILocation(line: 604, column: 13, scope: !1737, atomGroup: 28, atomRank: 1)
!1937 = !DILocation(line: 606, column: 17, scope: !1735)
!1938 = !DILocation(line: 608, column: 17, scope: !1735)
!1939 = !DILocation(line: 609, column: 45, scope: !1735)
!1940 = !DILocation(line: 609, column: 56, scope: !1735)
!1941 = !DILocation(line: 609, column: 71, scope: !1735)
!1942 = !DILocation(line: 609, column: 78, scope: !1735)
!1943 = !DILocation(line: 609, column: 17, scope: !1735)
!1944 = !DILocation(line: 610, column: 34, scope: !1735)
!1945 = !DILocation(line: 610, column: 45, scope: !1735)
!1946 = !DILocation(line: 610, column: 33, scope: !1735)
!1947 = !DILocation(line: 610, column: 17, scope: !1735)
!1948 = !DILocation(line: 611, column: 17, scope: !1735)
!1949 = !DILocation(line: 611, column: 28, scope: !1735)
!1950 = !DILocation(line: 611, column: 34, scope: !1735, atomGroup: 29, atomRank: 1)
!1951 = !DILocation(line: 612, column: 17, scope: !1735)
!1952 = !DILocation(line: 613, column: 32, scope: !1735)
!1953 = !DILocation(line: 613, column: 43, scope: !1735)
!1954 = !DILocation(line: 613, column: 17, scope: !1735)
!1955 = !DILocation(line: 614, column: 40, scope: !1735)
!1956 = !DILocation(line: 614, column: 58, scope: !1735, atomGroup: 30, atomRank: 2)
!1957 = !DILocation(line: 614, column: 28, scope: !1735)
!1958 = !DILocation(line: 614, column: 38, scope: !1735, atomGroup: 30, atomRank: 1)
!1959 = !DILocation(line: 615, column: 17, scope: !1735)
!1960 = !DILocation(line: 616, column: 35, scope: !1735)
!1961 = !DILocation(line: 616, column: 46, scope: !1735)
!1962 = !DILocation(line: 616, column: 17, scope: !1735)
!1963 = !DILocation(line: 617, column: 17, scope: !1735)
!1964 = !DILocation(line: 619, column: 13, scope: !1736)
!1965 = !DILocation(line: 621, column: 32, scope: !1966)
!1966 = distinct !DILexicalBlock(scope: !1736, file: !42, line: 621, column: 21)
!1967 = !DILocation(line: 621, column: 38, scope: !1966)
!1968 = !DILocation(line: 621, column: 38, scope: !1966, atomGroup: 32, atomRank: 2)
!1969 = !DILocation(line: 621, column: 38, scope: !1966, atomGroup: 32, atomRank: 1)
!1970 = !DILocation(line: 622, column: 21, scope: !1971)
!1971 = distinct !DILexicalBlock(scope: !1966, file: !42, line: 621, column: 46)
!1972 = !DILocation(line: 623, column: 21, scope: !1971, atomGroup: 33, atomRank: 1)
!1973 = !DILocation(line: 626, column: 17, scope: !1743)
!1974 = !DILocation(line: 628, column: 17, scope: !1743)
!1975 = !DILocation(line: 629, column: 45, scope: !1743)
!1976 = !DILocation(line: 629, column: 56, scope: !1743)
!1977 = !DILocation(line: 629, column: 71, scope: !1743)
!1978 = !DILocation(line: 629, column: 78, scope: !1743)
!1979 = !DILocation(line: 629, column: 17, scope: !1743)
!1980 = !DILocation(line: 630, column: 34, scope: !1743)
!1981 = !DILocation(line: 630, column: 45, scope: !1743)
!1982 = !DILocation(line: 630, column: 33, scope: !1743)
!1983 = !DILocation(line: 630, column: 17, scope: !1743)
!1984 = !DILocation(line: 631, column: 17, scope: !1743)
!1985 = !DILocation(line: 631, column: 28, scope: !1743)
!1986 = !DILocation(line: 631, column: 34, scope: !1743, atomGroup: 34, atomRank: 1)
!1987 = !DILocation(line: 632, column: 17, scope: !1743)
!1988 = !DILocation(line: 632, column: 28, scope: !1743)
!1989 = !DILocation(line: 632, column: 35, scope: !1743, atomGroup: 35, atomRank: 1)
!1990 = !DILocation(line: 632, column: 63, scope: !1743)
!1991 = !DILocation(line: 632, column: 81, scope: !1743, atomGroup: 36, atomRank: 2)
!1992 = !DILocation(line: 632, column: 51, scope: !1743)
!1993 = !DILocation(line: 632, column: 61, scope: !1743, atomGroup: 36, atomRank: 1)
!1994 = !DILocation(line: 632, column: 109, scope: !1743)
!1995 = !DILocation(line: 632, column: 120, scope: !1743)
!1996 = !DILocation(line: 632, column: 150, scope: !1743)
!1997 = !DILocation(line: 632, column: 86, scope: !1743)
!1998 = !DILocation(line: 633, column: 35, scope: !1743)
!1999 = !DILocation(line: 633, column: 46, scope: !1743)
!2000 = !DILocation(line: 633, column: 17, scope: !1743)
!2001 = !DILocation(line: 634, column: 17, scope: !1743)
!2002 = !DILocation(line: 636, column: 13, scope: !1736)
!2003 = !DILocation(line: 638, column: 40, scope: !2004)
!2004 = distinct !DILexicalBlock(scope: !1738, file: !42, line: 638, column: 20)
!2005 = !DILocation(line: 638, column: 40, scope: !2004, atomGroup: 38, atomRank: 2)
!2006 = !DILocation(line: 638, column: 40, scope: !2004, atomGroup: 38, atomRank: 1)
!2007 = !DILocation(line: 639, column: 24, scope: !2008)
!2008 = distinct !DILexicalBlock(scope: !2004, file: !42, line: 638, column: 54)
!2009 = !DILocation(line: 639, column: 29, scope: !2008, atomGroup: 39, atomRank: 1)
!2010 = !DILocation(line: 640, column: 13, scope: !2008)
!2011 = !DILocation(line: 641, column: 21, scope: !2008, atomGroup: 40, atomRank: 1)
!2012 = !DILocation(line: 642, column: 30, scope: !2008)
!2013 = !DILocation(line: 642, column: 41, scope: !2008)
!2014 = !DILocation(line: 642, column: 29, scope: !2008)
!2015 = !DILocation(line: 642, column: 13, scope: !2008)
!2016 = !DILocation(line: 643, column: 13, scope: !2008)
!2017 = !DILocation(line: 644, column: 9, scope: !2008)
!2018 = !DILocation(line: 645, column: 13, scope: !2019)
!2019 = distinct !DILexicalBlock(scope: !2004, file: !42, line: 644, column: 16)
!2020 = !DILocation(line: 649, column: 21, scope: !1748)
!2021 = !DILocation(line: 649, column: 32, scope: !1748)
!2022 = !DILocation(line: 649, column: 32, scope: !1748, atomGroup: 42, atomRank: 2)
!2023 = !DILocation(line: 649, column: 32, scope: !1748, atomGroup: 42, atomRank: 1)
!2024 = !DILocation(line: 650, column: 24, scope: !2025)
!2025 = distinct !DILexicalBlock(scope: !1748, file: !42, line: 649, column: 46)
!2026 = !DILocation(line: 650, column: 29, scope: !2025, atomGroup: 43, atomRank: 1)
!2027 = !DILocation(line: 651, column: 31, scope: !2025)
!2028 = !DILocation(line: 651, column: 42, scope: !2025)
!2029 = !DILocation(line: 651, column: 13, scope: !2025)
!2030 = !DILocation(line: 652, column: 13, scope: !2025)
!2031 = !DILocation(line: 652, column: 24, scope: !2025)
!2032 = !DILocation(line: 652, column: 39, scope: !2025)
!2033 = !DILocation(line: 652, column: 45, scope: !2025)
!2034 = !DILocation(line: 652, column: 45, scope: !2025, atomGroup: 44, atomRank: 2)
!2035 = !DILocation(line: 652, column: 45, scope: !2025, atomGroup: 44, atomRank: 1)
!2036 = !DILocation(line: 653, column: 17, scope: !2037)
!2037 = distinct !DILexicalBlock(scope: !2025, file: !42, line: 653, column: 17)
!2038 = !DILocation(line: 653, column: 28, scope: !2037)
!2039 = !DILocation(line: 653, column: 43, scope: !2037)
!2040 = !DILocation(line: 653, column: 50, scope: !2037, atomGroup: 45, atomRank: 2)
!2041 = !DILocation(line: 653, column: 50, scope: !2037, atomGroup: 45, atomRank: 1)
!2042 = !DILocation(line: 654, column: 50, scope: !2043, atomGroup: 46, atomRank: 1)
!2043 = distinct !DILexicalBlock(scope: !2037, file: !42, line: 653, column: 55)
!2044 = !DILocation(line: 656, column: 31, scope: !2025)
!2045 = !DILocation(line: 656, column: 42, scope: !2025)
!2046 = !DILocation(line: 655, column: 13, scope: !2043)
!2047 = !DILocation(line: 656, column: 13, scope: !2025)
!2048 = !DILocation(line: 657, column: 13, scope: !2025)
!2049 = !DILocation(line: 657, column: 24, scope: !2025)
!2050 = !DILocation(line: 657, column: 31, scope: !2025, atomGroup: 47, atomRank: 1)
!2051 = !DILocation(line: 657, column: 59, scope: !2025)
!2052 = !DILocation(line: 657, column: 77, scope: !2025, atomGroup: 48, atomRank: 2)
!2053 = !DILocation(line: 657, column: 47, scope: !2025)
!2054 = !DILocation(line: 657, column: 57, scope: !2025, atomGroup: 48, atomRank: 1)
!2055 = !DILocation(line: 657, column: 105, scope: !2025)
!2056 = !DILocation(line: 657, column: 116, scope: !2025)
!2057 = !DILocation(line: 657, column: 146, scope: !2025)
!2058 = !DILocation(line: 657, column: 82, scope: !2025)
!2059 = !DILocation(line: 658, column: 13, scope: !2025)
!2060 = !DILocation(line: 659, column: 9, scope: !2025)
!2061 = !DILocation(line: 659, column: 39, scope: !1747)
!2062 = !DILocation(line: 659, column: 39, scope: !1747, atomGroup: 49, atomRank: 2)
!2063 = !DILocation(line: 659, column: 39, scope: !1747, atomGroup: 49, atomRank: 1)
!2064 = !DILocation(line: 660, column: 24, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !1747, file: !42, line: 659, column: 53)
!2066 = !DILocation(line: 660, column: 29, scope: !2065, atomGroup: 50, atomRank: 1)
!2067 = !DILocation(line: 661, column: 31, scope: !2065)
!2068 = !DILocation(line: 661, column: 42, scope: !2065)
!2069 = !DILocation(line: 661, column: 13, scope: !2065)
!2070 = !DILocation(line: 662, column: 13, scope: !2065)
!2071 = !DILocation(line: 662, column: 24, scope: !2065)
!2072 = !DILocation(line: 662, column: 39, scope: !2065)
!2073 = !DILocation(line: 662, column: 45, scope: !2065)
!2074 = !DILocation(line: 662, column: 45, scope: !2065, atomGroup: 51, atomRank: 2)
!2075 = !DILocation(line: 662, column: 45, scope: !2065, atomGroup: 51, atomRank: 1)
!2076 = !DILocation(line: 663, column: 17, scope: !2077)
!2077 = distinct !DILexicalBlock(scope: !2065, file: !42, line: 663, column: 17)
!2078 = !DILocation(line: 663, column: 28, scope: !2077)
!2079 = !DILocation(line: 663, column: 43, scope: !2077)
!2080 = !DILocation(line: 663, column: 50, scope: !2077, atomGroup: 52, atomRank: 2)
!2081 = !DILocation(line: 663, column: 50, scope: !2077, atomGroup: 52, atomRank: 1)
!2082 = !DILocation(line: 664, column: 50, scope: !2083, atomGroup: 53, atomRank: 1)
!2083 = distinct !DILexicalBlock(scope: !2077, file: !42, line: 663, column: 56)
!2084 = !DILocation(line: 666, column: 31, scope: !2065)
!2085 = !DILocation(line: 666, column: 42, scope: !2065)
!2086 = !DILocation(line: 665, column: 13, scope: !2083)
!2087 = !DILocation(line: 666, column: 13, scope: !2065)
!2088 = !DILocation(line: 667, column: 13, scope: !2065)
!2089 = !DILocation(line: 667, column: 24, scope: !2065)
!2090 = !DILocation(line: 667, column: 31, scope: !2065, atomGroup: 54, atomRank: 1)
!2091 = !DILocation(line: 667, column: 59, scope: !2065)
!2092 = !DILocation(line: 667, column: 77, scope: !2065, atomGroup: 55, atomRank: 2)
!2093 = !DILocation(line: 667, column: 47, scope: !2065)
!2094 = !DILocation(line: 667, column: 57, scope: !2065, atomGroup: 55, atomRank: 1)
!2095 = !DILocation(line: 667, column: 105, scope: !2065)
!2096 = !DILocation(line: 667, column: 116, scope: !2065)
!2097 = !DILocation(line: 667, column: 146, scope: !2065)
!2098 = !DILocation(line: 667, column: 82, scope: !2065)
!2099 = !DILocation(line: 668, column: 13, scope: !2065)
!2100 = !DILocation(line: 669, column: 9, scope: !2065)
!2101 = !DILocation(line: 669, column: 28, scope: !1746)
!2102 = !DILocation(line: 669, column: 40, scope: !1746)
!2103 = !DILocation(line: 669, column: 40, scope: !1746, atomGroup: 56, atomRank: 2)
!2104 = !DILocation(line: 669, column: 40, scope: !1746, atomGroup: 56, atomRank: 1)
!2105 = !DILocation(line: 670, column: 13, scope: !1745)
!2106 = !DILocation(line: 672, column: 24, scope: !1745)
!2107 = !DILocation(line: 672, column: 29, scope: !1745, atomGroup: 57, atomRank: 1)
!2108 = !DILocation(line: 673, column: 17, scope: !2109)
!2109 = distinct !DILexicalBlock(scope: !1745, file: !42, line: 673, column: 17)
!2110 = !DILocation(line: 673, column: 28, scope: !2109)
!2111 = !DILocation(line: 673, column: 35, scope: !2109, atomGroup: 58, atomRank: 2)
!2112 = !DILocation(line: 673, column: 40, scope: !2109, atomGroup: 58, atomRank: 1)
!2113 = !DILocation(line: 673, column: 55, scope: !2109)
!2114 = !DILocation(line: 673, column: 61, scope: !2109)
!2115 = !DILocation(line: 673, column: 61, scope: !2109, atomGroup: 59, atomRank: 2)
!2116 = !DILocation(line: 673, column: 40, scope: !2109, atomGroup: 59, atomRank: 1)
!2117 = !DILocation(line: 677, column: 42, scope: !1745)
!2118 = !DILocation(line: 677, column: 13, scope: !1745)
!2119 = !DILocation(line: 678, column: 17, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !1745, file: !42, line: 678, column: 17)
!2121 = !DILocation(line: 678, column: 28, scope: !2120)
!2122 = !DILocation(line: 678, column: 43, scope: !2120)
!2123 = !DILocation(line: 678, column: 50, scope: !2120, atomGroup: 61, atomRank: 2)
!2124 = !DILocation(line: 678, column: 50, scope: !2120, atomGroup: 61, atomRank: 1)
!2125 = !DILocation(line: 679, column: 34, scope: !2126, atomGroup: 62, atomRank: 1)
!2126 = distinct !DILexicalBlock(scope: !2120, file: !42, line: 678, column: 56)
!2127 = !DILocation(line: 680, column: 35, scope: !2126)
!2128 = !DILocation(line: 680, column: 46, scope: !2126)
!2129 = !DILocation(line: 680, column: 17, scope: !2126)
!2130 = !DILocation(line: 681, column: 43, scope: !2126)
!2131 = !DILocation(line: 681, column: 54, scope: !2126)
!2132 = !DILocation(line: 681, column: 61, scope: !2126)
!2133 = !DILocation(line: 681, column: 17, scope: !2126)
!2134 = !DILocation(line: 682, column: 34, scope: !2126)
!2135 = !DILocation(line: 682, column: 45, scope: !2126)
!2136 = !DILocation(line: 682, column: 33, scope: !2126)
!2137 = !DILocation(line: 682, column: 17, scope: !2126)
!2138 = !DILocation(line: 683, column: 13, scope: !2126)
!2139 = !DILocation(line: 684, column: 28, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2120, file: !42, line: 683, column: 20)
!2141 = !DILocation(line: 684, column: 39, scope: !2140, atomGroup: 63, atomRank: 1)
!2142 = !DILocation(line: 687, column: 9, scope: !1746)
!2143 = !DILocation(line: 687, column: 40, scope: !1751)
!2144 = !DILocation(line: 687, column: 40, scope: !1751, atomGroup: 64, atomRank: 2)
!2145 = !DILocation(line: 687, column: 40, scope: !1751, atomGroup: 64, atomRank: 1)
!2146 = !DILocation(line: 688, column: 13, scope: !1750)
!2147 = !DILocation(line: 690, column: 24, scope: !1750)
!2148 = !DILocation(line: 690, column: 29, scope: !1750, atomGroup: 65, atomRank: 1)
!2149 = !DILocation(line: 691, column: 31, scope: !1750)
!2150 = !DILocation(line: 691, column: 42, scope: !1750)
!2151 = !DILocation(line: 691, column: 13, scope: !1750)
!2152 = !DILocation(line: 692, column: 13, scope: !1750)
!2153 = !DILocation(line: 692, column: 24, scope: !1750)
!2154 = !DILocation(line: 692, column: 30, scope: !1750, atomGroup: 66, atomRank: 1)
!2155 = !DILocation(line: 693, column: 31, scope: !1750)
!2156 = !DILocation(line: 693, column: 42, scope: !1750)
!2157 = !DILocation(line: 693, column: 13, scope: !1750)
!2158 = !DILocation(line: 694, column: 48, scope: !1750)
!2159 = !DILocation(line: 694, column: 59, scope: !1750)
!2160 = !DILocation(line: 694, column: 74, scope: !1750)
!2161 = !DILocation(line: 694, column: 81, scope: !1750)
!2162 = !DILocation(line: 694, column: 13, scope: !1750)
!2163 = !DILocation(line: 695, column: 30, scope: !1750)
!2164 = !DILocation(line: 695, column: 41, scope: !1750)
!2165 = !DILocation(line: 695, column: 29, scope: !1750)
!2166 = !DILocation(line: 695, column: 13, scope: !1750)
!2167 = !DILocation(line: 696, column: 13, scope: !1750)
!2168 = !DILocation(line: 696, column: 24, scope: !1750)
!2169 = !DILocation(line: 696, column: 31, scope: !1750, atomGroup: 67, atomRank: 1)
!2170 = !DILocation(line: 696, column: 59, scope: !1750)
!2171 = !DILocation(line: 696, column: 70, scope: !1750)
!2172 = !DILocation(line: 696, column: 77, scope: !1750, atomGroup: 68, atomRank: 2)
!2173 = !DILocation(line: 696, column: 47, scope: !1750)
!2174 = !DILocation(line: 696, column: 57, scope: !1750, atomGroup: 68, atomRank: 1)
!2175 = !DILocation(line: 696, column: 105, scope: !1750)
!2176 = !DILocation(line: 696, column: 116, scope: !1750)
!2177 = !DILocation(line: 696, column: 146, scope: !1750)
!2178 = !DILocation(line: 696, column: 82, scope: !1750)
!2179 = !DILocation(line: 697, column: 13, scope: !1750)
!2180 = !DILocation(line: 698, column: 9, scope: !1751)
!2181 = !DILocation(line: 698, column: 9, scope: !1750)
!2182 = !DILocation(line: 699, column: 13, scope: !2183)
!2183 = distinct !DILexicalBlock(scope: !1751, file: !42, line: 698, column: 16)
!2184 = !DILocation(line: 703, column: 21, scope: !1757)
!2185 = !DILocation(line: 703, column: 32, scope: !1757)
!2186 = !DILocation(line: 703, column: 32, scope: !1757, atomGroup: 70, atomRank: 2)
!2187 = !DILocation(line: 703, column: 32, scope: !1757, atomGroup: 70, atomRank: 1)
!2188 = !DILocation(line: 704, column: 24, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !1757, file: !42, line: 703, column: 46)
!2190 = !DILocation(line: 704, column: 29, scope: !2189, atomGroup: 71, atomRank: 1)
!2191 = !DILocation(line: 705, column: 31, scope: !2189)
!2192 = !DILocation(line: 705, column: 42, scope: !2189)
!2193 = !DILocation(line: 705, column: 13, scope: !2189)
!2194 = !DILocation(line: 706, column: 13, scope: !2189)
!2195 = !DILocation(line: 706, column: 24, scope: !2189)
!2196 = !DILocation(line: 706, column: 39, scope: !2189)
!2197 = !DILocation(line: 706, column: 45, scope: !2189)
!2198 = !DILocation(line: 706, column: 45, scope: !2189, atomGroup: 72, atomRank: 2)
!2199 = !DILocation(line: 706, column: 45, scope: !2189, atomGroup: 72, atomRank: 1)
!2200 = !DILocation(line: 707, column: 17, scope: !2201)
!2201 = distinct !DILexicalBlock(scope: !2189, file: !42, line: 707, column: 17)
!2202 = !DILocation(line: 707, column: 28, scope: !2201)
!2203 = !DILocation(line: 707, column: 43, scope: !2201)
!2204 = !DILocation(line: 707, column: 50, scope: !2201, atomGroup: 73, atomRank: 2)
!2205 = !DILocation(line: 707, column: 50, scope: !2201, atomGroup: 73, atomRank: 1)
!2206 = !DILocation(line: 708, column: 50, scope: !2207, atomGroup: 74, atomRank: 1)
!2207 = distinct !DILexicalBlock(scope: !2201, file: !42, line: 707, column: 55)
!2208 = !DILocation(line: 710, column: 31, scope: !2189)
!2209 = !DILocation(line: 710, column: 42, scope: !2189)
!2210 = !DILocation(line: 709, column: 13, scope: !2207)
!2211 = !DILocation(line: 710, column: 13, scope: !2189)
!2212 = !DILocation(line: 711, column: 13, scope: !2189)
!2213 = !DILocation(line: 712, column: 9, scope: !2189)
!2214 = !DILocation(line: 712, column: 39, scope: !1756)
!2215 = !DILocation(line: 712, column: 39, scope: !1756, atomGroup: 75, atomRank: 2)
!2216 = !DILocation(line: 712, column: 39, scope: !1756, atomGroup: 75, atomRank: 1)
!2217 = !DILocation(line: 713, column: 24, scope: !2218)
!2218 = distinct !DILexicalBlock(scope: !1756, file: !42, line: 712, column: 53)
!2219 = !DILocation(line: 713, column: 29, scope: !2218, atomGroup: 76, atomRank: 1)
!2220 = !DILocation(line: 714, column: 31, scope: !2218)
!2221 = !DILocation(line: 714, column: 42, scope: !2218)
!2222 = !DILocation(line: 714, column: 13, scope: !2218)
!2223 = !DILocation(line: 715, column: 13, scope: !2218)
!2224 = !DILocation(line: 715, column: 24, scope: !2218)
!2225 = !DILocation(line: 715, column: 39, scope: !2218)
!2226 = !DILocation(line: 715, column: 45, scope: !2218)
!2227 = !DILocation(line: 715, column: 45, scope: !2218, atomGroup: 77, atomRank: 2)
!2228 = !DILocation(line: 715, column: 45, scope: !2218, atomGroup: 77, atomRank: 1)
!2229 = !DILocation(line: 716, column: 17, scope: !2230)
!2230 = distinct !DILexicalBlock(scope: !2218, file: !42, line: 716, column: 17)
!2231 = !DILocation(line: 716, column: 28, scope: !2230)
!2232 = !DILocation(line: 716, column: 43, scope: !2230)
!2233 = !DILocation(line: 716, column: 50, scope: !2230, atomGroup: 78, atomRank: 2)
!2234 = !DILocation(line: 716, column: 50, scope: !2230, atomGroup: 78, atomRank: 1)
!2235 = !DILocation(line: 717, column: 50, scope: !2236, atomGroup: 79, atomRank: 1)
!2236 = distinct !DILexicalBlock(scope: !2230, file: !42, line: 716, column: 56)
!2237 = !DILocation(line: 719, column: 31, scope: !2218)
!2238 = !DILocation(line: 719, column: 42, scope: !2218)
!2239 = !DILocation(line: 718, column: 13, scope: !2236)
!2240 = !DILocation(line: 719, column: 13, scope: !2218)
!2241 = !DILocation(line: 720, column: 13, scope: !2218)
!2242 = !DILocation(line: 721, column: 9, scope: !2218)
!2243 = !DILocation(line: 721, column: 28, scope: !1755)
!2244 = !DILocation(line: 721, column: 40, scope: !1755)
!2245 = !DILocation(line: 721, column: 40, scope: !1755, atomGroup: 80, atomRank: 2)
!2246 = !DILocation(line: 721, column: 40, scope: !1755, atomGroup: 80, atomRank: 1)
!2247 = !DILocation(line: 722, column: 24, scope: !2248)
!2248 = distinct !DILexicalBlock(scope: !1755, file: !42, line: 721, column: 54)
!2249 = !DILocation(line: 722, column: 29, scope: !2248, atomGroup: 81, atomRank: 1)
!2250 = !DILocation(line: 723, column: 17, scope: !2251)
!2251 = distinct !DILexicalBlock(scope: !2248, file: !42, line: 723, column: 17)
!2252 = !DILocation(line: 723, column: 28, scope: !2251)
!2253 = !DILocation(line: 723, column: 35, scope: !2251, atomGroup: 82, atomRank: 2)
!2254 = !DILocation(line: 723, column: 40, scope: !2251, atomGroup: 82, atomRank: 1)
!2255 = !DILocation(line: 723, column: 55, scope: !2251)
!2256 = !DILocation(line: 723, column: 61, scope: !2251)
!2257 = !DILocation(line: 723, column: 61, scope: !2251, atomGroup: 83, atomRank: 2)
!2258 = !DILocation(line: 723, column: 40, scope: !2251, atomGroup: 83, atomRank: 1)
!2259 = !DILocation(line: 724, column: 17, scope: !2260)
!2260 = distinct !DILexicalBlock(scope: !2251, file: !42, line: 723, column: 70)
!2261 = !DILocation(line: 725, column: 17, scope: !2260, atomGroup: 84, atomRank: 1)
!2262 = !DILocation(line: 727, column: 42, scope: !2248)
!2263 = !DILocation(line: 727, column: 13, scope: !2248)
!2264 = !DILocation(line: 728, column: 13, scope: !2248)
!2265 = !DILocation(line: 728, column: 24, scope: !2248)
!2266 = !DILocation(line: 728, column: 35, scope: !2248, atomGroup: 85, atomRank: 1)
!2267 = !DILocation(line: 729, column: 13, scope: !2248)
!2268 = !DILocation(line: 730, column: 9, scope: !2248)
!2269 = !DILocation(line: 730, column: 40, scope: !1754)
!2270 = !DILocation(line: 730, column: 40, scope: !1754, atomGroup: 86, atomRank: 2)
!2271 = !DILocation(line: 730, column: 40, scope: !1754, atomGroup: 86, atomRank: 1)
!2272 = !DILocation(line: 731, column: 13, scope: !1753)
!2273 = !DILocation(line: 733, column: 24, scope: !1753)
!2274 = !DILocation(line: 733, column: 29, scope: !1753, atomGroup: 87, atomRank: 1)
!2275 = !DILocation(line: 734, column: 31, scope: !1753)
!2276 = !DILocation(line: 734, column: 42, scope: !1753)
!2277 = !DILocation(line: 734, column: 13, scope: !1753)
!2278 = !DILocation(line: 735, column: 13, scope: !1753)
!2279 = !DILocation(line: 735, column: 24, scope: !1753)
!2280 = !DILocation(line: 735, column: 30, scope: !1753, atomGroup: 88, atomRank: 1)
!2281 = !DILocation(line: 736, column: 31, scope: !1753)
!2282 = !DILocation(line: 736, column: 42, scope: !1753)
!2283 = !DILocation(line: 736, column: 13, scope: !1753)
!2284 = !DILocation(line: 737, column: 46, scope: !1753)
!2285 = !DILocation(line: 737, column: 57, scope: !1753)
!2286 = !DILocation(line: 737, column: 64, scope: !1753)
!2287 = !DILocation(line: 737, column: 13, scope: !1753)
!2288 = !DILocation(line: 738, column: 30, scope: !1753)
!2289 = !DILocation(line: 738, column: 41, scope: !1753)
!2290 = !DILocation(line: 738, column: 29, scope: !1753)
!2291 = !DILocation(line: 738, column: 13, scope: !1753)
!2292 = !DILocation(line: 739, column: 13, scope: !1753)
!2293 = !DILocation(line: 740, column: 9, scope: !1754)
!2294 = !DILocation(line: 740, column: 9, scope: !1753)
!2295 = !DILocation(line: 741, column: 13, scope: !2296)
!2296 = distinct !DILexicalBlock(scope: !1754, file: !42, line: 740, column: 16)
!2297 = !DILocation(line: 745, column: 21, scope: !1763)
!2298 = !DILocation(line: 745, column: 32, scope: !1763)
!2299 = !DILocation(line: 745, column: 32, scope: !1763, atomGroup: 90, atomRank: 2)
!2300 = !DILocation(line: 745, column: 32, scope: !1763, atomGroup: 90, atomRank: 1)
!2301 = !DILocation(line: 746, column: 24, scope: !2302)
!2302 = distinct !DILexicalBlock(scope: !1763, file: !42, line: 745, column: 46)
!2303 = !DILocation(line: 746, column: 29, scope: !2302, atomGroup: 91, atomRank: 1)
!2304 = !DILocation(line: 747, column: 31, scope: !2302)
!2305 = !DILocation(line: 747, column: 42, scope: !2302)
!2306 = !DILocation(line: 747, column: 13, scope: !2302)
!2307 = !DILocation(line: 748, column: 13, scope: !2302)
!2308 = !DILocation(line: 748, column: 24, scope: !2302)
!2309 = !DILocation(line: 748, column: 39, scope: !2302)
!2310 = !DILocation(line: 748, column: 45, scope: !2302)
!2311 = !DILocation(line: 748, column: 45, scope: !2302, atomGroup: 92, atomRank: 2)
!2312 = !DILocation(line: 748, column: 45, scope: !2302, atomGroup: 92, atomRank: 1)
!2313 = !DILocation(line: 749, column: 17, scope: !2314)
!2314 = distinct !DILexicalBlock(scope: !2302, file: !42, line: 749, column: 17)
!2315 = !DILocation(line: 749, column: 28, scope: !2314)
!2316 = !DILocation(line: 749, column: 43, scope: !2314)
!2317 = !DILocation(line: 749, column: 50, scope: !2314, atomGroup: 93, atomRank: 2)
!2318 = !DILocation(line: 749, column: 50, scope: !2314, atomGroup: 93, atomRank: 1)
!2319 = !DILocation(line: 750, column: 50, scope: !2320, atomGroup: 94, atomRank: 1)
!2320 = distinct !DILexicalBlock(scope: !2314, file: !42, line: 749, column: 55)
!2321 = !DILocation(line: 752, column: 31, scope: !2302)
!2322 = !DILocation(line: 752, column: 42, scope: !2302)
!2323 = !DILocation(line: 751, column: 13, scope: !2320)
!2324 = !DILocation(line: 752, column: 13, scope: !2302)
!2325 = !DILocation(line: 753, column: 36, scope: !2302)
!2326 = !DILocation(line: 753, column: 54, scope: !2302, atomGroup: 95, atomRank: 2)
!2327 = !DILocation(line: 753, column: 24, scope: !2302)
!2328 = !DILocation(line: 753, column: 34, scope: !2302, atomGroup: 95, atomRank: 1)
!2329 = !DILocation(line: 754, column: 13, scope: !2302)
!2330 = !DILocation(line: 755, column: 9, scope: !2302)
!2331 = !DILocation(line: 755, column: 39, scope: !1762)
!2332 = !DILocation(line: 755, column: 39, scope: !1762, atomGroup: 96, atomRank: 2)
!2333 = !DILocation(line: 755, column: 39, scope: !1762, atomGroup: 96, atomRank: 1)
!2334 = !DILocation(line: 756, column: 24, scope: !2335)
!2335 = distinct !DILexicalBlock(scope: !1762, file: !42, line: 755, column: 53)
!2336 = !DILocation(line: 756, column: 29, scope: !2335, atomGroup: 97, atomRank: 1)
!2337 = !DILocation(line: 757, column: 31, scope: !2335)
!2338 = !DILocation(line: 757, column: 42, scope: !2335)
!2339 = !DILocation(line: 757, column: 13, scope: !2335)
!2340 = !DILocation(line: 758, column: 13, scope: !2335)
!2341 = !DILocation(line: 758, column: 24, scope: !2335)
!2342 = !DILocation(line: 758, column: 39, scope: !2335)
!2343 = !DILocation(line: 758, column: 45, scope: !2335)
!2344 = !DILocation(line: 758, column: 45, scope: !2335, atomGroup: 98, atomRank: 2)
!2345 = !DILocation(line: 758, column: 45, scope: !2335, atomGroup: 98, atomRank: 1)
!2346 = !DILocation(line: 759, column: 17, scope: !2347)
!2347 = distinct !DILexicalBlock(scope: !2335, file: !42, line: 759, column: 17)
!2348 = !DILocation(line: 759, column: 28, scope: !2347)
!2349 = !DILocation(line: 759, column: 43, scope: !2347)
!2350 = !DILocation(line: 759, column: 50, scope: !2347, atomGroup: 99, atomRank: 2)
!2351 = !DILocation(line: 759, column: 50, scope: !2347, atomGroup: 99, atomRank: 1)
!2352 = !DILocation(line: 760, column: 50, scope: !2353, atomGroup: 100, atomRank: 1)
!2353 = distinct !DILexicalBlock(scope: !2347, file: !42, line: 759, column: 56)
!2354 = !DILocation(line: 762, column: 31, scope: !2335)
!2355 = !DILocation(line: 762, column: 42, scope: !2335)
!2356 = !DILocation(line: 761, column: 13, scope: !2353)
!2357 = !DILocation(line: 762, column: 13, scope: !2335)
!2358 = !DILocation(line: 763, column: 36, scope: !2335)
!2359 = !DILocation(line: 763, column: 54, scope: !2335, atomGroup: 101, atomRank: 2)
!2360 = !DILocation(line: 763, column: 24, scope: !2335)
!2361 = !DILocation(line: 763, column: 34, scope: !2335, atomGroup: 101, atomRank: 1)
!2362 = !DILocation(line: 764, column: 13, scope: !2335)
!2363 = !DILocation(line: 765, column: 9, scope: !2335)
!2364 = !DILocation(line: 765, column: 28, scope: !1761)
!2365 = !DILocation(line: 765, column: 40, scope: !1761)
!2366 = !DILocation(line: 765, column: 40, scope: !1761, atomGroup: 102, atomRank: 2)
!2367 = !DILocation(line: 765, column: 40, scope: !1761, atomGroup: 102, atomRank: 1)
!2368 = !DILocation(line: 766, column: 24, scope: !2369)
!2369 = distinct !DILexicalBlock(scope: !1761, file: !42, line: 765, column: 54)
!2370 = !DILocation(line: 766, column: 29, scope: !2369, atomGroup: 103, atomRank: 1)
!2371 = !DILocation(line: 767, column: 31, scope: !2369)
!2372 = !DILocation(line: 767, column: 42, scope: !2369)
!2373 = !DILocation(line: 767, column: 13, scope: !2369)
!2374 = !DILocation(line: 768, column: 17, scope: !2375)
!2375 = distinct !DILexicalBlock(scope: !2369, file: !42, line: 768, column: 17)
!2376 = !DILocation(line: 768, column: 28, scope: !2375)
!2377 = !DILocation(line: 768, column: 43, scope: !2375)
!2378 = !DILocation(line: 768, column: 50, scope: !2375, atomGroup: 104, atomRank: 2)
!2379 = !DILocation(line: 768, column: 50, scope: !2375, atomGroup: 104, atomRank: 1)
!2380 = !DILocation(line: 769, column: 28, scope: !2381)
!2381 = distinct !DILexicalBlock(scope: !2375, file: !42, line: 768, column: 56)
!2382 = !DILocation(line: 769, column: 40, scope: !2381, atomGroup: 105, atomRank: 1)
!2383 = !DILocation(line: 770, column: 13, scope: !2381)
!2384 = !DILocation(line: 771, column: 17, scope: !2385)
!2385 = distinct !DILexicalBlock(scope: !2375, file: !42, line: 770, column: 20)
!2386 = !DILocation(line: 772, column: 17, scope: !2385)
!2387 = !DILocation(line: 772, column: 28, scope: !2385)
!2388 = !DILocation(line: 772, column: 34, scope: !2385, atomGroup: 106, atomRank: 1)
!2389 = !DILocation(line: 773, column: 52, scope: !2385)
!2390 = !DILocation(line: 773, column: 63, scope: !2385)
!2391 = !DILocation(line: 773, column: 52, scope: !2385, atomGroup: 107, atomRank: 2)
!2392 = !DILocation(line: 773, column: 43, scope: !2385)
!2393 = !DILocation(line: 773, column: 17, scope: !2385)
!2394 = !DILocation(line: 773, column: 50, scope: !2385, atomGroup: 107, atomRank: 1)
!2395 = !DILocation(line: 774, column: 35, scope: !2385)
!2396 = !DILocation(line: 774, column: 46, scope: !2385)
!2397 = !DILocation(line: 774, column: 17, scope: !2385)
!2398 = !DILocation(line: 775, column: 21, scope: !2399)
!2399 = distinct !DILexicalBlock(scope: !2385, file: !42, line: 775, column: 21)
!2400 = !DILocation(line: 775, column: 32, scope: !2399)
!2401 = !DILocation(line: 775, column: 47, scope: !2399)
!2402 = !DILocation(line: 775, column: 54, scope: !2399, atomGroup: 108, atomRank: 2)
!2403 = !DILocation(line: 775, column: 54, scope: !2399, atomGroup: 108, atomRank: 1)
!2404 = !DILocation(line: 776, column: 32, scope: !2405)
!2405 = distinct !DILexicalBlock(scope: !2399, file: !42, line: 775, column: 60)
!2406 = !DILocation(line: 776, column: 39, scope: !2405)
!2407 = !DILocation(line: 776, column: 39, scope: !2405, atomGroup: 109, atomRank: 2)
!2408 = !DILocation(line: 776, column: 39, scope: !2405, atomGroup: 109, atomRank: 1)
!2409 = !DILocation(line: 777, column: 39, scope: !2405)
!2410 = !DILocation(line: 777, column: 50, scope: !2405)
!2411 = !DILocation(line: 777, column: 21, scope: !2405)
!2412 = !DILocation(line: 778, column: 21, scope: !2405)
!2413 = !DILocation(line: 778, column: 32, scope: !2405)
!2414 = !DILocation(line: 778, column: 39, scope: !2405)
!2415 = !DILocation(line: 778, column: 39, scope: !2405, atomGroup: 110, atomRank: 2)
!2416 = !DILocation(line: 778, column: 39, scope: !2405, atomGroup: 110, atomRank: 1)
!2417 = !DILocation(line: 780, column: 34, scope: !2385)
!2418 = !DILocation(line: 779, column: 17, scope: !2405)
!2419 = !DILocation(line: 780, column: 45, scope: !2385)
!2420 = !DILocation(line: 780, column: 33, scope: !2385)
!2421 = !DILocation(line: 780, column: 17, scope: !2385)
!2422 = !DILocation(line: 782, column: 13, scope: !2369)
!2423 = !DILocation(line: 783, column: 9, scope: !2369)
!2424 = !DILocation(line: 783, column: 40, scope: !1760)
!2425 = !DILocation(line: 783, column: 40, scope: !1760, atomGroup: 111, atomRank: 2)
!2426 = !DILocation(line: 783, column: 40, scope: !1760, atomGroup: 111, atomRank: 1)
!2427 = !DILocation(line: 784, column: 13, scope: !1759)
!2428 = !DILocation(line: 786, column: 24, scope: !1759)
!2429 = !DILocation(line: 786, column: 29, scope: !1759, atomGroup: 112, atomRank: 1)
!2430 = !DILocation(line: 787, column: 31, scope: !1759)
!2431 = !DILocation(line: 787, column: 42, scope: !1759)
!2432 = !DILocation(line: 787, column: 13, scope: !1759)
!2433 = !DILocation(line: 788, column: 13, scope: !1759)
!2434 = !DILocation(line: 788, column: 24, scope: !1759)
!2435 = !DILocation(line: 788, column: 30, scope: !1759, atomGroup: 113, atomRank: 1)
!2436 = !DILocation(line: 789, column: 31, scope: !1759)
!2437 = !DILocation(line: 789, column: 42, scope: !1759)
!2438 = !DILocation(line: 789, column: 13, scope: !1759)
!2439 = !DILocation(line: 790, column: 48, scope: !1759)
!2440 = !DILocation(line: 790, column: 59, scope: !1759)
!2441 = !DILocation(line: 790, column: 74, scope: !1759)
!2442 = !DILocation(line: 790, column: 81, scope: !1759)
!2443 = !DILocation(line: 790, column: 13, scope: !1759)
!2444 = !DILocation(line: 791, column: 30, scope: !1759)
!2445 = !DILocation(line: 791, column: 41, scope: !1759)
!2446 = !DILocation(line: 791, column: 29, scope: !1759)
!2447 = !DILocation(line: 791, column: 13, scope: !1759)
!2448 = !DILocation(line: 792, column: 13, scope: !1759)
!2449 = !DILocation(line: 793, column: 28, scope: !1759)
!2450 = !DILocation(line: 793, column: 39, scope: !1759)
!2451 = !DILocation(line: 793, column: 13, scope: !1759)
!2452 = !DILocation(line: 794, column: 13, scope: !1759)
!2453 = !DILocation(line: 794, column: 24, scope: !1759)
!2454 = !DILocation(line: 794, column: 31, scope: !1759, atomGroup: 114, atomRank: 1)
!2455 = !DILocation(line: 794, column: 59, scope: !1759)
!2456 = !DILocation(line: 794, column: 70, scope: !1759)
!2457 = !DILocation(line: 794, column: 77, scope: !1759, atomGroup: 115, atomRank: 2)
!2458 = !DILocation(line: 794, column: 47, scope: !1759)
!2459 = !DILocation(line: 794, column: 57, scope: !1759, atomGroup: 115, atomRank: 1)
!2460 = !DILocation(line: 794, column: 105, scope: !1759)
!2461 = !DILocation(line: 794, column: 116, scope: !1759)
!2462 = !DILocation(line: 794, column: 146, scope: !1759)
!2463 = !DILocation(line: 794, column: 82, scope: !1759)
!2464 = !DILocation(line: 795, column: 13, scope: !1759)
!2465 = !DILocation(line: 796, column: 9, scope: !1760)
!2466 = !DILocation(line: 796, column: 9, scope: !1759)
!2467 = !DILocation(line: 799, column: 21, scope: !2468)
!2468 = distinct !DILexicalBlock(scope: !1741, file: !42, line: 799, column: 13)
!2469 = !DILocation(line: 799, column: 32, scope: !2468)
!2470 = !DILocation(line: 799, column: 32, scope: !2468, atomGroup: 117, atomRank: 2)
!2471 = !DILocation(line: 799, column: 32, scope: !2468, atomGroup: 117, atomRank: 1)
!2472 = !DILocation(line: 800, column: 24, scope: !2473)
!2473 = distinct !DILexicalBlock(scope: !2468, file: !42, line: 799, column: 46)
!2474 = !DILocation(line: 800, column: 29, scope: !2473, atomGroup: 118, atomRank: 1)
!2475 = !DILocation(line: 801, column: 31, scope: !2473)
!2476 = !DILocation(line: 801, column: 42, scope: !2473)
!2477 = !DILocation(line: 801, column: 13, scope: !2473)
!2478 = !DILocation(line: 802, column: 13, scope: !2473)
!2479 = !DILocation(line: 802, column: 24, scope: !2473)
!2480 = !DILocation(line: 802, column: 41, scope: !2473)
!2481 = !DILocation(line: 802, column: 48, scope: !2473)
!2482 = !DILocation(line: 802, column: 48, scope: !2473, atomGroup: 119, atomRank: 2)
!2483 = !DILocation(line: 802, column: 48, scope: !2473, atomGroup: 119, atomRank: 1)
!2484 = !DILocation(line: 803, column: 17, scope: !2485)
!2485 = distinct !DILexicalBlock(scope: !2473, file: !42, line: 803, column: 17)
!2486 = !DILocation(line: 803, column: 28, scope: !2485)
!2487 = !DILocation(line: 803, column: 45, scope: !2485)
!2488 = !DILocation(line: 803, column: 53, scope: !2485, atomGroup: 120, atomRank: 2)
!2489 = !DILocation(line: 803, column: 53, scope: !2485, atomGroup: 120, atomRank: 1)
!2490 = !DILocation(line: 804, column: 66, scope: !2491)
!2491 = distinct !DILexicalBlock(scope: !2485, file: !42, line: 803, column: 58)
!2492 = !DILocation(line: 804, column: 77, scope: !2491, atomGroup: 121, atomRank: 2)
!2493 = !DILocation(line: 804, column: 53, scope: !2491, atomGroup: 121, atomRank: 1)
!2494 = !DILocation(line: 806, column: 31, scope: !2473)
!2495 = !DILocation(line: 805, column: 13, scope: !2491)
!2496 = !DILocation(line: 806, column: 42, scope: !2473)
!2497 = !DILocation(line: 806, column: 13, scope: !2473)
!2498 = !DILocation(line: 807, column: 13, scope: !2473)
!2499 = !DILocation(line: 808, column: 9, scope: !2473)
!2500 = !DILocation(line: 808, column: 39, scope: !2501)
!2501 = distinct !DILexicalBlock(scope: !2468, file: !42, line: 808, column: 20)
!2502 = !DILocation(line: 808, column: 39, scope: !2501, atomGroup: 122, atomRank: 2)
!2503 = !DILocation(line: 808, column: 39, scope: !2501, atomGroup: 122, atomRank: 1)
!2504 = !DILocation(line: 809, column: 24, scope: !2505)
!2505 = distinct !DILexicalBlock(scope: !2501, file: !42, line: 808, column: 53)
!2506 = !DILocation(line: 809, column: 29, scope: !2505, atomGroup: 123, atomRank: 1)
!2507 = !DILocation(line: 810, column: 31, scope: !2505)
!2508 = !DILocation(line: 810, column: 42, scope: !2505)
!2509 = !DILocation(line: 810, column: 13, scope: !2505)
!2510 = !DILocation(line: 811, column: 13, scope: !2505)
!2511 = !DILocation(line: 811, column: 24, scope: !2505)
!2512 = !DILocation(line: 811, column: 41, scope: !2505)
!2513 = !DILocation(line: 811, column: 48, scope: !2505)
!2514 = !DILocation(line: 811, column: 48, scope: !2505, atomGroup: 124, atomRank: 2)
!2515 = !DILocation(line: 811, column: 48, scope: !2505, atomGroup: 124, atomRank: 1)
!2516 = !DILocation(line: 812, column: 17, scope: !2517)
!2517 = distinct !DILexicalBlock(scope: !2505, file: !42, line: 812, column: 17)
!2518 = !DILocation(line: 812, column: 28, scope: !2517)
!2519 = !DILocation(line: 812, column: 45, scope: !2517)
!2520 = !DILocation(line: 812, column: 67, scope: !2517)
!2521 = !DILocation(line: 812, column: 53, scope: !2517, atomGroup: 125, atomRank: 2)
!2522 = !DILocation(line: 812, column: 53, scope: !2517, atomGroup: 125, atomRank: 1)
!2523 = !DILocation(line: 813, column: 53, scope: !2524, atomGroup: 126, atomRank: 1)
!2524 = distinct !DILexicalBlock(scope: !2517, file: !42, line: 812, column: 79)
!2525 = !DILocation(line: 815, column: 31, scope: !2505)
!2526 = !DILocation(line: 814, column: 13, scope: !2524)
!2527 = !DILocation(line: 815, column: 42, scope: !2505)
!2528 = !DILocation(line: 815, column: 13, scope: !2505)
!2529 = !DILocation(line: 816, column: 13, scope: !2505)
!2530 = !DILocation(line: 817, column: 9, scope: !2505)
!2531 = !DILocation(line: 817, column: 39, scope: !2532)
!2532 = distinct !DILexicalBlock(scope: !2501, file: !42, line: 817, column: 20)
!2533 = !DILocation(line: 817, column: 39, scope: !2532, atomGroup: 127, atomRank: 2)
!2534 = !DILocation(line: 817, column: 39, scope: !2532, atomGroup: 127, atomRank: 1)
!2535 = !DILocation(line: 818, column: 24, scope: !2536)
!2536 = distinct !DILexicalBlock(scope: !2532, file: !42, line: 817, column: 68)
!2537 = !DILocation(line: 818, column: 29, scope: !2536, atomGroup: 128, atomRank: 1)
!2538 = !DILocation(line: 819, column: 17, scope: !2539)
!2539 = distinct !DILexicalBlock(scope: !2536, file: !42, line: 819, column: 17)
!2540 = !DILocation(line: 819, column: 35, scope: !2539, atomGroup: 129, atomRank: 2)
!2541 = !DILocation(line: 819, column: 35, scope: !2539, atomGroup: 129, atomRank: 1)
!2542 = !DILocation(line: 820, column: 46, scope: !2543)
!2543 = distinct !DILexicalBlock(scope: !2539, file: !42, line: 819, column: 41)
!2544 = !DILocation(line: 820, column: 17, scope: !2543)
!2545 = !DILocation(line: 821, column: 17, scope: !2543)
!2546 = !DILocation(line: 821, column: 28, scope: !2543)
!2547 = !DILocation(line: 821, column: 35, scope: !2543)
!2548 = !DILocation(line: 821, column: 35, scope: !2543, atomGroup: 130, atomRank: 2)
!2549 = !DILocation(line: 821, column: 35, scope: !2543, atomGroup: 130, atomRank: 1)
!2550 = !DILocation(line: 822, column: 35, scope: !2543)
!2551 = !DILocation(line: 822, column: 46, scope: !2543)
!2552 = !DILocation(line: 822, column: 17, scope: !2543)
!2553 = !DILocation(line: 823, column: 17, scope: !2543)
!2554 = !DILocation(line: 824, column: 13, scope: !2543)
!2555 = !DILocation(line: 825, column: 28, scope: !2556)
!2556 = distinct !DILexicalBlock(scope: !2532, file: !42, line: 825, column: 20)
!2557 = !DILocation(line: 825, column: 40, scope: !2556)
!2558 = !DILocation(line: 825, column: 40, scope: !2556, atomGroup: 131, atomRank: 2)
!2559 = !DILocation(line: 825, column: 40, scope: !2556, atomGroup: 131, atomRank: 1)
!2560 = !DILocation(line: 826, column: 24, scope: !2561)
!2561 = distinct !DILexicalBlock(scope: !2556, file: !42, line: 825, column: 54)
!2562 = !DILocation(line: 826, column: 29, scope: !2561, atomGroup: 132, atomRank: 1)
!2563 = !DILocation(line: 827, column: 31, scope: !2561)
!2564 = !DILocation(line: 827, column: 42, scope: !2561)
!2565 = !DILocation(line: 827, column: 13, scope: !2561)
!2566 = !DILocation(line: 828, column: 17, scope: !2567)
!2567 = distinct !DILexicalBlock(scope: !2561, file: !42, line: 828, column: 17)
!2568 = !DILocation(line: 828, column: 28, scope: !2567)
!2569 = !DILocation(line: 828, column: 43, scope: !2567)
!2570 = !DILocation(line: 828, column: 50, scope: !2567, atomGroup: 133, atomRank: 2)
!2571 = !DILocation(line: 828, column: 50, scope: !2567, atomGroup: 133, atomRank: 1)
!2572 = !DILocation(line: 829, column: 28, scope: !2573)
!2573 = distinct !DILexicalBlock(scope: !2567, file: !42, line: 828, column: 56)
!2574 = !DILocation(line: 829, column: 35, scope: !2573)
!2575 = !DILocation(line: 829, column: 35, scope: !2573, atomGroup: 134, atomRank: 2)
!2576 = !DILocation(line: 829, column: 35, scope: !2573, atomGroup: 134, atomRank: 1)
!2577 = !DILocation(line: 830, column: 35, scope: !2573)
!2578 = !DILocation(line: 830, column: 46, scope: !2573)
!2579 = !DILocation(line: 830, column: 17, scope: !2573)
!2580 = !DILocation(line: 831, column: 17, scope: !2573)
!2581 = !DILocation(line: 831, column: 28, scope: !2573)
!2582 = !DILocation(line: 831, column: 35, scope: !2573)
!2583 = !DILocation(line: 831, column: 35, scope: !2573, atomGroup: 135, atomRank: 2)
!2584 = !DILocation(line: 831, column: 35, scope: !2573, atomGroup: 135, atomRank: 1)
!2585 = !DILocation(line: 832, column: 56, scope: !2573)
!2586 = !DILocation(line: 832, column: 56, scope: !2573, atomGroup: 136, atomRank: 2)
!2587 = !DILocation(line: 832, column: 17, scope: !2573)
!2588 = !DILocation(line: 832, column: 44, scope: !2573)
!2589 = !DILocation(line: 832, column: 54, scope: !2573, atomGroup: 136, atomRank: 1)
!2590 = !DILocation(line: 834, column: 48, scope: !2561)
!2591 = !DILocation(line: 833, column: 13, scope: !2573)
!2592 = !DILocation(line: 834, column: 59, scope: !2561)
!2593 = !DILocation(line: 834, column: 48, scope: !2561, atomGroup: 137, atomRank: 2)
!2594 = !DILocation(line: 834, column: 13, scope: !2561)
!2595 = !DILocation(line: 834, column: 24, scope: !2561)
!2596 = !DILocation(line: 834, column: 40, scope: !2561)
!2597 = !DILocation(line: 834, column: 46, scope: !2561, atomGroup: 137, atomRank: 1)
!2598 = !DILocation(line: 835, column: 13, scope: !2561)
!2599 = !DILocation(line: 835, column: 24, scope: !2561)
!2600 = !DILocation(line: 835, column: 30, scope: !2561, atomGroup: 138, atomRank: 1)
!2601 = !DILocation(line: 836, column: 31, scope: !2561)
!2602 = !DILocation(line: 836, column: 42, scope: !2561)
!2603 = !DILocation(line: 836, column: 13, scope: !2561)
!2604 = !DILocation(line: 837, column: 30, scope: !2561)
!2605 = !DILocation(line: 837, column: 41, scope: !2561)
!2606 = !DILocation(line: 837, column: 29, scope: !2561)
!2607 = !DILocation(line: 837, column: 13, scope: !2561)
!2608 = !DILocation(line: 838, column: 13, scope: !2561)
!2609 = !DILocation(line: 839, column: 9, scope: !2561)
!2610 = !DILocation(line: 839, column: 40, scope: !2611)
!2611 = distinct !DILexicalBlock(scope: !2556, file: !42, line: 839, column: 20)
!2612 = !DILocation(line: 839, column: 40, scope: !2611, atomGroup: 139, atomRank: 2)
!2613 = !DILocation(line: 839, column: 40, scope: !2611, atomGroup: 139, atomRank: 1)
!2614 = !DILocation(line: 840, column: 24, scope: !2615)
!2615 = distinct !DILexicalBlock(scope: !2611, file: !42, line: 839, column: 54)
!2616 = !DILocation(line: 840, column: 29, scope: !2615, atomGroup: 140, atomRank: 1)
!2617 = !DILocation(line: 841, column: 31, scope: !2615)
!2618 = !DILocation(line: 841, column: 42, scope: !2615)
!2619 = !DILocation(line: 841, column: 13, scope: !2615)
!2620 = !DILocation(line: 842, column: 17, scope: !2621)
!2621 = distinct !DILexicalBlock(scope: !2615, file: !42, line: 842, column: 17)
!2622 = !DILocation(line: 842, column: 28, scope: !2621)
!2623 = !DILocation(line: 842, column: 43, scope: !2621)
!2624 = !DILocation(line: 842, column: 50, scope: !2621, atomGroup: 141, atomRank: 2)
!2625 = !DILocation(line: 842, column: 50, scope: !2621, atomGroup: 141, atomRank: 1)
!2626 = !DILocation(line: 843, column: 28, scope: !2627)
!2627 = distinct !DILexicalBlock(scope: !2621, file: !42, line: 842, column: 56)
!2628 = !DILocation(line: 843, column: 35, scope: !2627)
!2629 = !DILocation(line: 843, column: 35, scope: !2627, atomGroup: 142, atomRank: 2)
!2630 = !DILocation(line: 843, column: 35, scope: !2627, atomGroup: 142, atomRank: 1)
!2631 = !DILocation(line: 844, column: 35, scope: !2627)
!2632 = !DILocation(line: 844, column: 46, scope: !2627)
!2633 = !DILocation(line: 844, column: 17, scope: !2627)
!2634 = !DILocation(line: 845, column: 17, scope: !2627)
!2635 = !DILocation(line: 845, column: 28, scope: !2627)
!2636 = !DILocation(line: 845, column: 35, scope: !2627)
!2637 = !DILocation(line: 845, column: 35, scope: !2627, atomGroup: 143, atomRank: 2)
!2638 = !DILocation(line: 845, column: 35, scope: !2627, atomGroup: 143, atomRank: 1)
!2639 = !DILocation(line: 847, column: 13, scope: !2615)
!2640 = !DILocation(line: 846, column: 13, scope: !2627)
!2641 = !DILocation(line: 847, column: 24, scope: !2615)
!2642 = !DILocation(line: 847, column: 30, scope: !2615, atomGroup: 144, atomRank: 1)
!2643 = !DILocation(line: 848, column: 31, scope: !2615)
!2644 = !DILocation(line: 848, column: 42, scope: !2615)
!2645 = !DILocation(line: 848, column: 13, scope: !2615)
!2646 = !DILocation(line: 849, column: 30, scope: !2615)
!2647 = !DILocation(line: 849, column: 41, scope: !2615)
!2648 = !DILocation(line: 849, column: 29, scope: !2615)
!2649 = !DILocation(line: 849, column: 13, scope: !2615)
!2650 = !DILocation(line: 850, column: 13, scope: !2615)
!2651 = !DILocation(line: 851, column: 9, scope: !2615)
!2652 = !DILocation(line: 854, column: 1, scope: !1729, atomGroup: 146, atomRank: 1)
!2653 = !DISubprogram(name: "Snd_PlaySe", scope: !14, file: !14, line: 130, type: !2654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2654 = !DISubroutineType(types: !2655)
!2655 = !{!19, !9, !19}
!2656 = !DISubprogram(name: "Flash_GotoLabel", scope: !14, file: !14, line: 104, type: !2657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2657 = !DISubroutineType(types: !2658)
!2658 = !{null, !518, !512, !19}
!2659 = !DISubprogram(name: "IconWin_Close", scope: !14, file: !14, line: 123, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2660 = !DISubprogram(name: "MsgWin_SetText", scope: !26, file: !26, line: 20, type: !1268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2661 = !DISubprogram(name: "Voice_StopWithLip", scope: !26, file: !26, line: 21, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2662 = !DISubprogram(name: "ColorFade_StartOut", scope: !14, file: !14, line: 140, type: !2663, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2663 = !DISubroutineType(types: !2664)
!2664 = !{null, !19, !19, !19, !19}
!2665 = distinct !DISubprogram(name: "DuelMenu_UpdateStart", scope: !42, file: !42, line: 857, type: !274, scopeLine: 857, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2666 = !DILocation(line: 858, column: 9, scope: !2667)
!2667 = distinct !DILexicalBlock(scope: !2665, file: !42, line: 858, column: 9)
!2668 = !DILocation(line: 858, column: 20, scope: !2667)
!2669 = !DILocation(line: 858, column: 31, scope: !2667, atomGroup: 1, atomRank: 1)
!2670 = !DILocation(line: 863, column: 28, scope: !2671)
!2671 = distinct !DILexicalBlock(scope: !2665, file: !42, line: 861, column: 36)
!2672 = !DILocation(line: 863, column: 28, scope: !2671, atomGroup: 4, atomRank: 2)
!2673 = !DILocation(line: 863, column: 9, scope: !2671, atomGroup: 4, atomRank: 1)
!2674 = !DILocation(line: 865, column: 21, scope: !2675)
!2675 = distinct !DILexicalBlock(scope: !2671, file: !42, line: 863, column: 35)
!2676 = !DILocation(line: 865, column: 21, scope: !2675, atomGroup: 5, atomRank: 2)
!2677 = !DILocation(line: 865, column: 13, scope: !2675, atomGroup: 5, atomRank: 1)
!2678 = !DILocation(line: 871, column: 17, scope: !2679, atomGroup: 11, atomRank: 1)
!2679 = distinct !DILexicalBlock(scope: !2675, file: !42, line: 865, column: 40)
!2680 = !DILocation(line: 0, scope: !2675)
!2681 = !DILocation(line: 878, column: 9, scope: !2671)
!2682 = !DILocation(line: 878, column: 20, scope: !2671)
!2683 = !DILocation(line: 878, column: 30, scope: !2671)
!2684 = !DILocation(line: 878, column: 30, scope: !2671, atomGroup: 16, atomRank: 2)
!2685 = !DILocation(line: 878, column: 30, scope: !2671, atomGroup: 16, atomRank: 1)
!2686 = !DILocation(line: 879, column: 9, scope: !2671, atomGroup: 17, atomRank: 1)
!2687 = !DILocation(line: 881, column: 13, scope: !2688)
!2688 = distinct !DILexicalBlock(scope: !2671, file: !42, line: 881, column: 13)
!2689 = !DILocation(line: 881, column: 30, scope: !2688, atomGroup: 18, atomRank: 2)
!2690 = !DILocation(line: 881, column: 30, scope: !2688, atomGroup: 18, atomRank: 1)
!2691 = !DILocation(line: 882, column: 13, scope: !2692)
!2692 = distinct !DILexicalBlock(scope: !2688, file: !42, line: 881, column: 36)
!2693 = !DILocation(line: 882, column: 24, scope: !2692)
!2694 = !DILocation(line: 882, column: 34, scope: !2692)
!2695 = !DILocation(line: 882, column: 34, scope: !2692, atomGroup: 19, atomRank: 2)
!2696 = !DILocation(line: 882, column: 34, scope: !2692, atomGroup: 19, atomRank: 1)
!2697 = !DILocation(line: 883, column: 9, scope: !2692)
!2698 = !DILocation(line: 883, column: 28, scope: !2699)
!2699 = distinct !DILexicalBlock(scope: !2688, file: !42, line: 883, column: 20)
!2700 = !DILocation(line: 883, column: 40, scope: !2699)
!2701 = !DILocation(line: 883, column: 40, scope: !2699, atomGroup: 20, atomRank: 2)
!2702 = !DILocation(line: 883, column: 40, scope: !2699, atomGroup: 20, atomRank: 1)
!2703 = !DILocation(line: 884, column: 13, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2699, file: !42, line: 883, column: 54)
!2705 = !DILocation(line: 884, column: 24, scope: !2704)
!2706 = !DILocation(line: 884, column: 34, scope: !2704)
!2707 = !DILocation(line: 884, column: 34, scope: !2704, atomGroup: 21, atomRank: 2)
!2708 = !DILocation(line: 884, column: 34, scope: !2704, atomGroup: 21, atomRank: 1)
!2709 = !DILocation(line: 885, column: 13, scope: !2704)
!2710 = !DILocation(line: 886, column: 9, scope: !2704)
!2711 = !DILocation(line: 889, column: 20, scope: !2671)
!2712 = !DILocation(line: 889, column: 26, scope: !2671)
!2713 = !DILocation(line: 889, column: 26, scope: !2671, atomGroup: 23, atomRank: 2)
!2714 = !DILocation(line: 889, column: 26, scope: !2671, atomGroup: 23, atomRank: 1)
!2715 = !DILocation(line: 890, column: 9, scope: !2671)
!2716 = !DILocation(line: 890, column: 20, scope: !2671)
!2717 = !DILocation(line: 890, column: 26, scope: !2671)
!2718 = !DILocation(line: 890, column: 26, scope: !2671, atomGroup: 24, atomRank: 2)
!2719 = !DILocation(line: 890, column: 26, scope: !2671, atomGroup: 24, atomRank: 1)
!2720 = !DILocation(line: 891, column: 9, scope: !2671)
!2721 = !DILocation(line: 891, column: 20, scope: !2671)
!2722 = !DILocation(line: 891, column: 26, scope: !2671, atomGroup: 25, atomRank: 1)
!2723 = !DILocation(line: 892, column: 9, scope: !2671)
!2724 = !DILocation(line: 892, column: 20, scope: !2671)
!2725 = !DILocation(line: 892, column: 31, scope: !2671, atomGroup: 26, atomRank: 1)
!2726 = !DILocation(line: 893, column: 9, scope: !2671, atomGroup: 27, atomRank: 1)
!2727 = !DILocation(line: 895, column: 1, scope: !2665, atomGroup: 28, atomRank: 1)
!2728 = distinct !DISubprogram(name: "DuelMenu_UpdateReset", scope: !42, file: !42, line: 898, type: !274, scopeLine: 898, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2729, keyInstructions: true)
!2729 = !{!2730}
!2730 = !DILocalVariable(name: "r", scope: !2728, file: !42, line: 899, type: !2731)
!2731 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !258, size: 32)
!2732 = !DILocation(line: 899, column: 37, scope: !2728)
!2733 = !DILocation(line: 899, column: 48, scope: !2728, atomGroup: 1, atomRank: 2)
!2734 = !DILocation(line: 0, scope: !2728)
!2735 = !DILocation(line: 901, column: 12, scope: !2736)
!2736 = distinct !DILexicalBlock(scope: !2728, file: !42, line: 901, column: 9)
!2737 = !DILocation(line: 901, column: 18, scope: !2736, atomGroup: 2, atomRank: 1)
!2738 = !DILocation(line: 906, column: 18, scope: !2739, atomGroup: 5, atomRank: 1)
!2739 = distinct !DILexicalBlock(scope: !2728, file: !42, line: 904, column: 23)
!2740 = !DILocation(line: 907, column: 9, scope: !2739)
!2741 = !DILocation(line: 908, column: 9, scope: !2739)
!2742 = !DILocation(line: 909, column: 9, scope: !2739)
!2743 = !DILocation(line: 910, column: 12, scope: !2739)
!2744 = !DILocation(line: 910, column: 19, scope: !2739, atomGroup: 6, atomRank: 1)
!2745 = !DILocation(line: 910, column: 9, scope: !2739)
!2746 = !DILocation(line: 912, column: 9, scope: !2739)
!2747 = !DILocation(line: 913, column: 9, scope: !2739)
!2748 = !DILocation(line: 914, column: 12, scope: !2739)
!2749 = !DILocation(line: 914, column: 16, scope: !2739, atomGroup: 7, atomRank: 1)
!2750 = !DILocation(line: 915, column: 16, scope: !2751)
!2751 = distinct !DILexicalBlock(scope: !2739, file: !42, line: 915, column: 13)
!2752 = !DILocation(line: 915, column: 23, scope: !2751, atomGroup: 8, atomRank: 2)
!2753 = !DILocation(line: 915, column: 23, scope: !2751, atomGroup: 8, atomRank: 1)
!2754 = !DILocation(line: 916, column: 16, scope: !2755)
!2755 = distinct !DILexicalBlock(scope: !2751, file: !42, line: 915, column: 28)
!2756 = !DILocation(line: 916, column: 21, scope: !2755)
!2757 = !DILocation(line: 916, column: 21, scope: !2755, atomGroup: 9, atomRank: 2)
!2758 = !DILocation(line: 916, column: 21, scope: !2755, atomGroup: 9, atomRank: 1)
!2759 = !DILocation(line: 917, column: 26, scope: !2760, atomGroup: 10, atomRank: 2)
!2760 = distinct !DILexicalBlock(scope: !2755, file: !42, line: 917, column: 17)
!2761 = !DILocation(line: 917, column: 26, scope: !2760, atomGroup: 10, atomRank: 1)
!2762 = !DILocation(line: 918, column: 17, scope: !2763)
!2763 = distinct !DILexicalBlock(scope: !2760, file: !42, line: 917, column: 31)
!2764 = !DILocation(line: 919, column: 26, scope: !2763, atomGroup: 11, atomRank: 1)
!2765 = !DILocation(line: 920, column: 26, scope: !2763, atomGroup: 12, atomRank: 1)
!2766 = !DILocation(line: 921, column: 13, scope: !2763)
!2767 = !DILocation(line: 922, column: 30, scope: !2768, atomGroup: 13, atomRank: 2)
!2768 = distinct !DILexicalBlock(scope: !2751, file: !42, line: 922, column: 20)
!2769 = !DILocation(line: 922, column: 30, scope: !2768, atomGroup: 13, atomRank: 1)
!2770 = !DILocation(line: 923, column: 13, scope: !2771)
!2771 = distinct !DILexicalBlock(scope: !2768, file: !42, line: 922, column: 35)
!2772 = !DILocation(line: 924, column: 16, scope: !2771)
!2773 = !DILocation(line: 924, column: 22, scope: !2771, atomGroup: 14, atomRank: 1)
!2774 = !DILocation(line: 925, column: 22, scope: !2771, atomGroup: 15, atomRank: 1)
!2775 = !DILocation(line: 926, column: 9, scope: !2771)
!2776 = !DILocation(line: 927, column: 25, scope: !2777, atomGroup: 16, atomRank: 2)
!2777 = distinct !DILexicalBlock(scope: !2768, file: !42, line: 926, column: 16)
!2778 = !DILocation(line: 927, column: 23, scope: !2777, atomGroup: 16, atomRank: 1)
!2779 = !DILocation(line: 928, column: 16, scope: !2777)
!2780 = !DILocation(line: 928, column: 22, scope: !2777, atomGroup: 17, atomRank: 1)
!2781 = !DILocation(line: 932, column: 9, scope: !2739)
!2782 = !DILocation(line: 933, column: 27, scope: !2739)
!2783 = !DILocation(line: 933, column: 38, scope: !2739)
!2784 = !DILocation(line: 933, column: 9, scope: !2739)
!2785 = !DILocation(line: 934, column: 9, scope: !2739)
!2786 = !DILocation(line: 935, column: 9, scope: !2739)
!2787 = !DILocation(line: 936, column: 18, scope: !2739, atomGroup: 19, atomRank: 1)
!2788 = !DILocation(line: 937, column: 9, scope: !2739, atomGroup: 20, atomRank: 1)
!2789 = !DILocation(line: 939, column: 9, scope: !2739)
!2790 = !DILocation(line: 940, column: 13, scope: !2791)
!2791 = distinct !DILexicalBlock(scope: !2739, file: !42, line: 940, column: 13)
!2792 = !DILocation(line: 940, column: 13, scope: !2791, atomGroup: 21, atomRank: 2)
!2793 = !DILocation(line: 940, column: 13, scope: !2791, atomGroup: 21, atomRank: 1)
!2794 = !DILocation(line: 941, column: 22, scope: !2795, atomGroup: 22, atomRank: 1)
!2795 = distinct !DILexicalBlock(scope: !2791, file: !42, line: 940, column: 32)
!2796 = !DILocation(line: 942, column: 9, scope: !2795)
!2797 = !DILocation(line: 945, column: 22, scope: !2728)
!2798 = !DILocation(line: 945, column: 5, scope: !2728)
!2799 = !DILocation(line: 946, column: 5, scope: !2728)
!2800 = !DILocation(line: 947, column: 1, scope: !2728)
!2801 = !DILocation(line: 947, column: 1, scope: !2728, atomGroup: 24, atomRank: 1)
!2802 = !DISubprogram(name: "Dialog_Start", scope: !26, file: !26, line: 23, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2803 = !DISubprogram(name: "Dialog_SetCursor", scope: !26, file: !26, line: 26, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2804 = !DISubprogram(name: "Dialog_SetChoices", scope: !26, file: !26, line: 27, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2805 = !DISubprogram(name: "Save_ResetRules", scope: !2806, file: !2806, line: 151, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2806 = !DIFile(filename: "include/sys/save.h", directory: "/src")
!2807 = !DISubprogram(name: "Dialog_Input", scope: !26, file: !26, line: 24, type: !1726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2808 = !DISubprogram(name: "Dialog_IsClosed", scope: !26, file: !26, line: 29, type: !2809, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2809 = !DISubroutineType(types: !2810)
!2810 = !{!19}
!2811 = !DISubprogram(name: "Dialog_SetMsg", scope: !26, file: !26, line: 28, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2812 = !DISubprogram(name: "Dialog_Draw", scope: !26, file: !26, line: 30, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2813 = distinct !DISubprogram(name: "DuelMenu_Run", scope: !42, file: !42, line: 956, type: !1726, scopeLine: 956, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2814, keyInstructions: true)
!2814 = !{!2815, !2816}
!2815 = !DILocalVariable(name: "section", arg: 1, scope: !2813, file: !42, line: 956, type: !19)
!2816 = !DILocalVariable(name: "result", scope: !2813, file: !42, line: 957, type: !19)
!2817 = distinct !DIAssignID()
!2818 = !DILocation(line: 0, scope: !2813)
!2819 = !DILocation(line: 957, column: 5, scope: !2813)
!2820 = !DILocation(line: 957, column: 9, scope: !2813, atomGroup: 1, atomRank: 1)
!2821 = distinct !DIAssignID()
!2822 = !DILocation(line: 959, column: 5, scope: !2813)
!2823 = !DILocation(line: 960, column: 5, scope: !2813)
!2824 = !DILocation(line: 961, column: 5, scope: !2813)
!2825 = !DILocation(line: 962, column: 9, scope: !2826)
!2826 = distinct !DILexicalBlock(scope: !2813, file: !42, line: 961, column: 15)
!2827 = !DILocation(line: 963, column: 9, scope: !2826)
!2828 = !DILocation(line: 964, column: 9, scope: !2826)
!2829 = !DILocation(line: 965, column: 9, scope: !2826)
!2830 = !DILocation(line: 966, column: 15, scope: !2831)
!2831 = distinct !DILexicalBlock(scope: !2826, file: !42, line: 966, column: 13)
!2832 = !DILocation(line: 966, column: 26, scope: !2831)
!2833 = !DILocation(line: 966, column: 32, scope: !2831)
!2834 = !DILocation(line: 966, column: 32, scope: !2831, atomGroup: 2, atomRank: 2)
!2835 = !DILocation(line: 966, column: 13, scope: !2831, atomGroup: 2, atomRank: 1)
!2836 = !DILocation(line: 967, column: 13, scope: !2837)
!2837 = distinct !DILexicalBlock(scope: !2831, file: !42, line: 966, column: 42)
!2838 = !DILocation(line: 968, column: 13, scope: !2837)
!2839 = !DILocation(line: 969, column: 9, scope: !2837)
!2840 = !DILocation(line: 970, column: 9, scope: !2826)
!2841 = !DILocation(line: 971, column: 9, scope: !2826)
!2842 = !DILocation(line: 972, column: 9, scope: !2826)
!2843 = !DILocation(line: 973, column: 9, scope: !2826)
!2844 = !DILocation(line: 974, column: 9, scope: !2826)
!2845 = !DILocation(line: 975, column: 9, scope: !2826)
!2846 = !DILocation(line: 976, column: 13, scope: !2847)
!2847 = distinct !DILexicalBlock(scope: !2826, file: !42, line: 976, column: 13)
!2848 = !DILocation(line: 976, column: 24, scope: !2847)
!2849 = !DILocation(line: 976, column: 30, scope: !2847)
!2850 = !DILocation(line: 976, column: 30, scope: !2847, atomGroup: 3, atomRank: 2)
!2851 = !DILocation(line: 976, column: 30, scope: !2847, atomGroup: 3, atomRank: 1)
!2852 = !DILocation(line: 979, column: 13, scope: !2853)
!2853 = distinct !DILexicalBlock(scope: !2826, file: !42, line: 979, column: 13)
!2854 = !DILocation(line: 979, column: 13, scope: !2853, atomGroup: 5, atomRank: 2)
!2855 = !DILocation(line: 979, column: 13, scope: !2853, atomGroup: 5, atomRank: 1)
!2856 = !DILocation(line: 980, column: 19, scope: !2857)
!2857 = distinct !DILexicalBlock(scope: !2858, file: !42, line: 980, column: 17)
!2858 = distinct !DILexicalBlock(scope: !2853, file: !42, line: 979, column: 35)
!2859 = !DILocation(line: 980, column: 30, scope: !2857)
!2860 = !DILocation(line: 980, column: 36, scope: !2857)
!2861 = !DILocation(line: 980, column: 36, scope: !2857, atomGroup: 6, atomRank: 2)
!2862 = !DILocation(line: 980, column: 41, scope: !2857, atomGroup: 6, atomRank: 1)
!2863 = !DILocation(line: 980, column: 65, scope: !2857)
!2864 = !DILocation(line: 980, column: 71, scope: !2857)
!2865 = !DILocation(line: 980, column: 71, scope: !2857, atomGroup: 7, atomRank: 2)
!2866 = !DILocation(line: 980, column: 41, scope: !2857, atomGroup: 7, atomRank: 1)
!2867 = !DILocation(line: 981, column: 34, scope: !2868, atomGroup: 8, atomRank: 2)
!2868 = distinct !DILexicalBlock(scope: !2857, file: !42, line: 980, column: 77)
!2869 = !DILocation(line: 981, column: 34, scope: !2868, atomGroup: 8, atomRank: 1)
!2870 = !DILocation(line: 982, column: 17, scope: !2868)
!2871 = !DILocation(line: 982, column: 28, scope: !2868)
!2872 = !DILocation(line: 982, column: 35, scope: !2868, atomGroup: 9, atomRank: 1)
!2873 = !DILocation(line: 983, column: 17, scope: !2868)
!2874 = !DILocation(line: 983, column: 28, scope: !2868)
!2875 = !DILocation(line: 983, column: 38, scope: !2868, atomGroup: 10, atomRank: 1)
!2876 = !DILocation(line: 984, column: 40, scope: !2868)
!2877 = !DILocation(line: 984, column: 51, scope: !2868)
!2878 = !DILocation(line: 984, column: 81, scope: !2868)
!2879 = !DILocation(line: 984, column: 17, scope: !2868)
!2880 = !DILocation(line: 985, column: 13, scope: !2868)
!2881 = !DILocation(line: 987, column: 13, scope: !2882)
!2882 = distinct !DILexicalBlock(scope: !2826, file: !42, line: 987, column: 13)
!2883 = !DILocation(line: 987, column: 13, scope: !2882, atomGroup: 11, atomRank: 2)
!2884 = !DILocation(line: 987, column: 13, scope: !2882, atomGroup: 11, atomRank: 1)
!2885 = !DILocation(line: 988, column: 13, scope: !2886)
!2886 = distinct !DILexicalBlock(scope: !2882, file: !42, line: 987, column: 38)
!2887 = !DILocation(line: 989, column: 13, scope: !2886)
!2888 = !DILocation(line: 990, column: 13, scope: !2886, atomGroup: 12, atomRank: 1)
!2889 = !DILocation(line: 992, column: 13, scope: !2890)
!2890 = distinct !DILexicalBlock(scope: !2826, file: !42, line: 992, column: 13)
!2891 = !DILocation(line: 992, column: 13, scope: !2890, atomGroup: 13, atomRank: 2)
!2892 = !DILocation(line: 992, column: 13, scope: !2890, atomGroup: 13, atomRank: 1)
!2893 = !DILocation(line: 995, column: 13, scope: !2894)
!2894 = distinct !DILexicalBlock(scope: !2826, file: !42, line: 995, column: 13)
!2895 = !DILocation(line: 995, column: 24, scope: !2894)
!2896 = !DILocation(line: 995, column: 30, scope: !2894)
!2897 = !DILocation(line: 995, column: 30, scope: !2894, atomGroup: 15, atomRank: 2)
!2898 = !DILocation(line: 995, column: 30, scope: !2894, atomGroup: 15, atomRank: 1)
!2899 = !DILocation(line: 996, column: 30, scope: !2900)
!2900 = distinct !DILexicalBlock(scope: !2901, file: !42, line: 996, column: 17)
!2901 = distinct !DILexicalBlock(scope: !2894, file: !42, line: 995, column: 35)
!2902 = !DILocation(line: 996, column: 17, scope: !2900)
!2903 = !DILocation(line: 996, column: 17, scope: !2900, atomGroup: 16, atomRank: 2)
!2904 = !DILocation(line: 996, column: 17, scope: !2900, atomGroup: 16, atomRank: 1)
!2905 = !DILocation(line: 996, column: 36, scope: !2900, atomGroup: 17, atomRank: 2)
!2906 = !DILocation(line: 996, column: 36, scope: !2900, atomGroup: 17, atomRank: 1)
!2907 = !DILocation(line: 997, column: 17, scope: !2908)
!2908 = distinct !DILexicalBlock(scope: !2900, file: !42, line: 996, column: 43)
!2909 = !DILocation(line: 998, column: 71, scope: !2908)
!2910 = !DILocation(line: 998, column: 82, scope: !2908)
!2911 = !DILocation(line: 998, column: 71, scope: !2908, atomGroup: 18, atomRank: 2)
!2912 = !DILocation(line: 998, column: 50, scope: !2908)
!2913 = !DILocation(line: 998, column: 62, scope: !2908)
!2914 = !DILocation(line: 998, column: 69, scope: !2908, atomGroup: 18, atomRank: 1)
!2915 = !DILocation(line: 999, column: 75, scope: !2908)
!2916 = !DILocation(line: 999, column: 75, scope: !2908, atomGroup: 19, atomRank: 2)
!2917 = !DILocation(line: 999, column: 50, scope: !2908)
!2918 = !DILocation(line: 999, column: 62, scope: !2908)
!2919 = !DILocation(line: 999, column: 73, scope: !2908, atomGroup: 19, atomRank: 1)
!2920 = !DILocation(line: 1000, column: 72, scope: !2908)
!2921 = !DILocation(line: 1000, column: 72, scope: !2908, atomGroup: 20, atomRank: 2)
!2922 = !DILocation(line: 1000, column: 50, scope: !2908)
!2923 = !DILocation(line: 1000, column: 62, scope: !2908)
!2924 = !DILocation(line: 1000, column: 70, scope: !2908, atomGroup: 20, atomRank: 1)
!2925 = !DILocation(line: 1001, column: 13, scope: !2908)
!2926 = !DILocation(line: 1002, column: 31, scope: !2927)
!2927 = distinct !DILexicalBlock(scope: !2894, file: !42, line: 1002, column: 20)
!2928 = !DILocation(line: 1002, column: 42, scope: !2927, atomGroup: 21, atomRank: 2)
!2929 = !DILocation(line: 1002, column: 47, scope: !2927, atomGroup: 21, atomRank: 1)
!2930 = !DILocation(line: 1002, column: 61, scope: !2927)
!2931 = !DILocation(line: 1002, column: 67, scope: !2927)
!2932 = !DILocation(line: 1002, column: 73, scope: !2927, atomGroup: 22, atomRank: 2)
!2933 = !DILocation(line: 1002, column: 47, scope: !2927, atomGroup: 22, atomRank: 1)
!2934 = !DILocation(line: 1003, column: 13, scope: !2935)
!2935 = distinct !DILexicalBlock(scope: !2927, file: !42, line: 1002, column: 79)
!2936 = !DILocation(line: 1004, column: 9, scope: !2935)
!2937 = !DILocation(line: 1006, column: 5, scope: !2813)
!2938 = !DILocation(line: 1007, column: 5, scope: !2813)
!2939 = !DILocation(line: 1008, column: 12, scope: !2813, atomGroup: 24, atomRank: 2)
!2940 = !DILocation(line: 1009, column: 1, scope: !2813)
!2941 = !DILocation(line: 1008, column: 5, scope: !2813, atomGroup: 24, atomRank: 1)
!2942 = !DISubprogram(name: "ColorFade_StartIn", scope: !14, file: !14, line: 139, type: !2663, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2943 = !DISubprogram(name: "Gfx_BeginFrame", scope: !14, file: !14, line: 133, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2944 = !DISubprogram(name: "Pad_Update", scope: !2945, file: !2945, line: 145, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2945 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!2946 = !DISubprogram(name: "Snd_Update", scope: !14, file: !14, line: 131, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2947 = !DISubprogram(name: "ColorFade_Update", scope: !14, file: !14, line: 141, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2948 = !DISubprogram(name: "ColorFade_Draw", scope: !14, file: !14, line: 142, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2949 = !DISubprogram(name: "Gfx_EndFrame", scope: !14, file: !14, line: 134, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2950 = !DISubprogram(name: "Dma_Flush", scope: !14, file: !14, line: 135, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2951 = !DISubprogram(name: "File_Stub264D90", scope: !14, file: !14, line: 137, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2952 = !DISubprogram(name: "ColorFade_IsInDone", scope: !14, file: !14, line: 143, type: !2809, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2953 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !14, file: !14, line: 145, type: !2809, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2954 = !DISubprogram(name: "Voice_FadeOutStep", scope: !14, file: !14, line: 128, type: !662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2955 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !14, file: !14, line: 129, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2956 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !14, file: !14, line: 144, type: !2809, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2957 = !DISubprogram(name: "Dma_ResetBuffers", scope: !14, file: !14, line: 136, type: !274, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

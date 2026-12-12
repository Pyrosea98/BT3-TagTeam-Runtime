; ModuleID = '/src/src/menu/menu_za_d.c'
source_filename = "/src/src/menu/menu_za_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.ReplaySlot = type { i32, [10 x i32] }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }

@gReplayMenu = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [11 x i8] c"mc_no_data\00", align 1, !dbg !64
@gProgress = external local_unnamed_addr global i32, align 4
@.str.1 = private unnamed_addr constant [17 x i8] c"mc_chara_base_%d\00", align 1, !dbg !71
@.str.2 = private unnamed_addr constant [19 x i8] c"mc_menu_play_plate\00", align 1, !dbg !76
@.str.3 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !81
@.str.4 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !86
@.str.5 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !91
@.str.6 = private unnamed_addr constant [18 x i8] c"fl_no_data_out_in\00", align 1, !dbg !96
@.str.7 = private unnamed_addr constant [15 x i8] c"fl_no_data_out\00", align 1, !dbg !101
@.str.8 = private unnamed_addr constant [14 x i8] c"fl_no_data_in\00", align 1, !dbg !106
@gMenuArc8 = external local_unnamed_addr global i32, align 4
@.str.18 = private unnamed_addr constant [15 x i8] c"mc_yajirusi_up\00", align 1, !dbg !150
@.str.19 = private unnamed_addr constant [20 x i8] c"mc_yajirusi_icon_up\00", align 1, !dbg !152
@.str.20 = private unnamed_addr constant [17 x i8] c"mc_yajirusi_down\00", align 1, !dbg !157
@.str.21 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_down\00", align 1, !dbg !159
@.str.22 = private unnamed_addr constant [15 x i8] c"mc_list_num_%d\00", align 1, !dbg !164
@.str.23 = private unnamed_addr constant [17 x i8] c"mc_menu_text1_on\00", align 1, !dbg !166
@.str.24 = private unnamed_addr constant [18 x i8] c"mc_menu_text1_off\00", align 1, !dbg !168
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.25 = private unnamed_addr constant [13 x i8] c"fl_next_file\00", align 1, !dbg !170
@.str.26 = private unnamed_addr constant [12 x i8] c"fl_list_out\00", align 1, !dbg !172

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_PlayNoData(ptr noundef %0) local_unnamed_addr #0 !dbg !227 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !239
    #dbg_assign(i1 poison, !233, !DIExpression(), !239, ptr %2, !DIExpression(), !240)
    #dbg_value(ptr %0, !232, !DIExpression(), !240)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !241
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !242
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !243
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !244
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %2) #7, !dbg !245
  %6 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !246
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !247
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !248
  call void @Flash_ClipGotoLabel(ptr noundef %8, ptr noundef nonnull %2, ptr noundef %0) #7, !dbg !249
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !250
  ret void, !dbg !251
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !252 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !257 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_DrawChips() local_unnamed_addr #0 !dbg !260 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !278
    #dbg_assign(i1 poison, !264, !DIExpression(), !278, ptr %1, !DIExpression(), !279)
  %2 = alloca [256 x i8], align 16, !DIAssignID !280
    #dbg_assign(i1 poison, !265, !DIExpression(), !280, ptr %2, !DIExpression(), !279)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !281
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !282
    #dbg_value(i32 0, !269, !DIExpression(), !279)
    #dbg_value(i32 0, !269, !DIExpression(), !279)
    #dbg_value(i32 0, !270, !DIExpression(), !279)
  br label %3, !dbg !283

3:                                                ; preds = %0, %3
  %4 = phi i32 [ 0, %0 ], [ %38, %3 ]
    #dbg_value(i32 %4, !270, !DIExpression(), !279)
  %5 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !284
  %6 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !285
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 240, !dbg !286
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !286
  %9 = getelementptr %struct.ReplaySlot, ptr addrspace(271) %5, i32 %8, !dbg !287
  %10 = getelementptr i8, ptr addrspace(271) %9, i32 1696, !dbg !288
  %11 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %4, !dbg !287
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !289
    #dbg_value(i32 %12, !271, !DIExpression(), !290)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !291
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !291
  %15 = getelementptr i32, ptr addrspace(271) %14, i32 %12, !dbg !292
  %16 = getelementptr i8, ptr addrspace(271) %15, i32 4, !dbg !292
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !292
  %18 = and i32 %17, -4, !dbg !293
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 %18, !dbg !294
    #dbg_value(ptr addrspace(271) %19, !276, !DIExpression(), !290)
    #dbg_value(i32 %4, !277, !DIExpression(), !290)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !295
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !296
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 140, !dbg !297
  %23 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %22, i32 %4, !dbg !298
  store ptr addrspace(271) %21, ptr addrspace(271) %23, align 4, !dbg !299
  %24 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.1, i32 noundef %4) #7, !dbg !300
  %25 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !301
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 12, !dbg !302
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !303
  call void @Flash_FindLabel(ptr noundef %27, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #7, !dbg !304
  %28 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !305
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 12, !dbg !306
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !307
  %31 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !308
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1692, !dbg !309
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 240, !dbg !310
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !310
  %35 = getelementptr inbounds %struct.ReplaySlot, ptr addrspace(271) %32, i32 %34, !dbg !311
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !312
  %37 = and i32 %36, 1, !dbg !313
  call void @Flash_ClipSetTex(ptr noundef %30, ptr noundef nonnull %1, i32 noundef %37) #7, !dbg !314
  %38 = add nuw nsw i32 %4, 1, !dbg !315
    #dbg_value(i32 %38, !270, !DIExpression(), !279)
  %39 = icmp eq i32 %38, 5, !dbg !316
  br i1 %39, label %40, label %3, !dbg !317, !llvm.loop !318

40:                                               ; preds = %3, %40
  %41 = phi i32 [ %76, %40 ], [ 0, %3 ]
    #dbg_value(i32 %41, !270, !DIExpression(), !279)
  %42 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !284
  %43 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !285
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 240, !dbg !286
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !286
  %46 = getelementptr %struct.ReplaySlot, ptr addrspace(271) %42, i32 %45, !dbg !287
  %47 = getelementptr i8, ptr addrspace(271) %46, i32 1696, !dbg !288
  %48 = add nuw nsw i32 %41, 5, !dbg !321
  %49 = getelementptr inbounds nuw i32, ptr addrspace(271) %47, i32 %48, !dbg !287
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !322
    #dbg_value(i32 %50, !271, !DIExpression(), !290)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !291
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !291
  %53 = getelementptr i32, ptr addrspace(271) %52, i32 %50, !dbg !292
  %54 = getelementptr i8, ptr addrspace(271) %53, i32 4, !dbg !292
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !292
  %56 = and i32 %55, -4, !dbg !293
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 %56, !dbg !323
    #dbg_value(ptr addrspace(271) %57, !276, !DIExpression(), !290)
    #dbg_value(i32 %48, !277, !DIExpression(), !290)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !295
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !324
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 160, !dbg !298
  %61 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %60, i32 %41, !dbg !298
  store ptr addrspace(271) %59, ptr addrspace(271) %61, align 4, !dbg !325
  %62 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %2, ptr noundef nonnull @.str.1, i32 noundef %48) #7, !dbg !300
  %63 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !301
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 12, !dbg !302
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !303
  call void @Flash_FindLabel(ptr noundef %65, ptr noundef null, ptr noundef nonnull %2, ptr noundef nonnull %1) #7, !dbg !304
  %66 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !305
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 12, !dbg !306
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !307
  %69 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !308
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1692, !dbg !309
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 240, !dbg !310
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !310
  %73 = getelementptr inbounds %struct.ReplaySlot, ptr addrspace(271) %70, i32 %72, !dbg !311
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !312
  %75 = and i32 %74, 1, !dbg !313
  call void @Flash_ClipSetTex(ptr noundef %68, ptr noundef nonnull %1, i32 noundef %75) #7, !dbg !314
  %76 = add nuw nsw i32 %41, 1, !dbg !326
    #dbg_value(i32 %76, !270, !DIExpression(), !279)
  %77 = icmp eq i32 %76, 5, !dbg !327
  br i1 %77, label %78, label %40, !dbg !328, !llvm.loop !318

78:                                               ; preds = %40
    #dbg_value(i32 2, !269, !DIExpression(), !279)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !329
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !329
  ret void, !dbg !330
}

; Function Attrs: noimplicitfloat
declare !dbg !331 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !336 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_ConfirmPlate() local_unnamed_addr #0 !dbg !339 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !342
    #dbg_assign(i1 poison, !341, !DIExpression(), !342, ptr %1, !DIExpression(), !343)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !344
  %2 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !345
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !346
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !347
  call void @Flash_FindLabel(ptr noundef %4, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #7, !dbg !348
  %5 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !349
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !350
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !351
  call void @Flash_ClipGotoLabel(ptr noundef %7, ptr noundef nonnull %1, ptr noundef nonnull @.str.3) #7, !dbg !352
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !353
  ret void, !dbg !354
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_LightPlate(i32 noundef %0) local_unnamed_addr #0 !dbg !355 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !361
    #dbg_assign(i1 poison, !360, !DIExpression(), !361, ptr %2, !DIExpression(), !362)
    #dbg_value(i32 %0, !359, !DIExpression(), !362)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !363
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !364
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !365
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !366
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #7, !dbg !367
  %6 = icmp eq i32 %0, 0, !dbg !368
  %7 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !370
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !370
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !370
  %10 = select i1 %6, ptr @.str.5, ptr @.str.4
  call void @Flash_ClipGotoLabel(ptr noundef %9, ptr noundef nonnull %2, ptr noundef nonnull %10) #7, !dbg !370
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !371
  ret void, !dbg !372
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_SetPlayable(i32 noundef %0) local_unnamed_addr #0 !dbg !373 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !377
    #dbg_assign(i1 poison, !376, !DIExpression(), !377, ptr %2, !DIExpression(), !378)
    #dbg_value(i32 %0, !375, !DIExpression(), !378)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !379
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !380
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !381
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !382
  call void @Flash_FindLabel(ptr noundef %5, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #7, !dbg !383
  %6 = icmp eq i32 %0, 0, !dbg !384
  %7 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !386
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 248, !dbg !386
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !386
  br i1 %6, label %17, label %10, !dbg !387

10:                                               ; preds = %1
  %11 = or i32 %9, 16, !dbg !388
  store i32 %11, ptr addrspace(271) %8, align 4, !dbg !390
  %12 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !391
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 1676, !dbg !393
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !393
  %15 = and i32 %14, 1, !dbg !394
  %16 = icmp eq i32 %15, 0, !dbg !395
  br i1 %16, label %28, label %33, !dbg !396

17:                                               ; preds = %1
  %18 = and i32 %9, 16, !dbg !397
  %19 = icmp eq i32 %18, 0, !dbg !400
  br i1 %19, label %22, label %20, !dbg !401

20:                                               ; preds = %17
  %21 = and i32 %9, -17, !dbg !402
  store i32 %21, ptr addrspace(271) %8, align 4, !dbg !404
  br label %22, !dbg !405

22:                                               ; preds = %20, %17
  %23 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !406
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1676, !dbg !408
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !408
  %26 = and i32 %25, 1, !dbg !409
  %27 = icmp eq i32 %26, 0, !dbg !410
  br i1 %27, label %28, label %33, !dbg !411

28:                                               ; preds = %22, %10
  %29 = phi ptr [ @.str.4, %10 ], [ @.str.5, %22 ]
  %30 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !386
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !386
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !386
  call void @Flash_ClipGotoLabel(ptr noundef %32, ptr noundef nonnull %2, ptr noundef nonnull %29) #7, !dbg !386
  br label %33, !dbg !412

33:                                               ; preds = %28, %22, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !412
  ret void, !dbg !413
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_RefreshSlot() local_unnamed_addr #0 !dbg !414 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !417
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !418
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !419
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !420
  %5 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !421
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 240, !dbg !422
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !422
    #dbg_value(i32 %7, !423, !DIExpression(), !428)
  %8 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !430
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1692, !dbg !432
  %10 = getelementptr inbounds %struct.ReplaySlot, ptr addrspace(271) %9, i32 %7, !dbg !433
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !434
  %12 = and i32 %11, 1, !dbg !435
    #dbg_value(i32 %12, !416, !DIExpression(), !436)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !437
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !437
  %15 = and i32 %14, 16, !dbg !439
  %16 = icmp ne i32 %15, 0, !dbg !440
  %17 = icmp ne i32 %12, 0
  %18 = select i1 %16, i1 true, i1 %17, !dbg !441
  br i1 %18, label %25, label %19, !dbg !441

19:                                               ; preds = %0
    #dbg_assign(i1 poison, !233, !DIExpression(), !420, ptr %4, !DIExpression(), !442)
    #dbg_value(ptr @.str.6, !232, !DIExpression(), !442)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !445
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !446
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !447
  call void @Flash_FindLabel(ptr noundef %21, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %4) #7, !dbg !448
  %22 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !449
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !450
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !451
  call void @Flash_ClipGotoLabel(ptr noundef %24, ptr noundef nonnull %4, ptr noundef nonnull @.str.6) #7, !dbg !452
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !453
  br label %76, !dbg !454

25:                                               ; preds = %0
  %26 = select i1 %16, i1 %17, i1 false, !dbg !455
  br i1 %26, label %76, label %27, !dbg !455

27:                                               ; preds = %25
  %28 = icmp eq i32 %15, 0, !dbg !457
  %29 = select i1 %28, i1 %17, i1 false, !dbg !459
  br i1 %29, label %30, label %36, !dbg !459

30:                                               ; preds = %27
    #dbg_assign(i1 poison, !233, !DIExpression(), !419, ptr %3, !DIExpression(), !460)
    #dbg_value(ptr @.str.7, !232, !DIExpression(), !460)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !463
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !464
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !465
  call void @Flash_FindLabel(ptr noundef %32, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %3) #7, !dbg !466
  %33 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !467
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !468
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !469
  call void @Flash_ClipGotoLabel(ptr noundef %35, ptr noundef nonnull %3, ptr noundef nonnull @.str.7) #7, !dbg !470
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !471
  br label %44, !dbg !472

36:                                               ; preds = %27
  %37 = select i1 %28, i1 true, i1 %17, !dbg !473
  br i1 %37, label %44, label %38, !dbg !473

38:                                               ; preds = %36
    #dbg_assign(i1 poison, !233, !DIExpression(), !418, ptr %2, !DIExpression(), !475)
    #dbg_value(ptr @.str.8, !232, !DIExpression(), !475)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !478
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !479
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !480
  call void @Flash_FindLabel(ptr noundef %40, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %2) #7, !dbg !481
  %41 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !482
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 12, !dbg !483
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !484
  call void @Flash_ClipGotoLabel(ptr noundef %43, ptr noundef nonnull %2, ptr noundef nonnull @.str.8) #7, !dbg !485
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !486
  br label %44, !dbg !487

44:                                               ; preds = %36, %38, %30
    #dbg_assign(i1 poison, !376, !DIExpression(), !417, ptr %1, !DIExpression(), !488)
    #dbg_value(i32 %12, !375, !DIExpression(), !488)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !490
  %45 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !491
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 12, !dbg !492
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !493
  call void @Flash_FindLabel(ptr noundef %47, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #7, !dbg !494
  %48 = icmp eq i32 %12, 0, !dbg !495
  %49 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !496
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 248, !dbg !496
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !496
  br i1 %48, label %59, label %52, !dbg !497

52:                                               ; preds = %44
  %53 = or i32 %51, 16, !dbg !498
  store i32 %53, ptr addrspace(271) %50, align 4, !dbg !499
  %54 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !500
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 1676, !dbg !501
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !501
  %57 = and i32 %56, 1, !dbg !502
  %58 = icmp eq i32 %57, 0, !dbg !503
  br i1 %58, label %70, label %75, !dbg !504

59:                                               ; preds = %44
  %60 = and i32 %51, 16, !dbg !505
  %61 = icmp eq i32 %60, 0, !dbg !506
  br i1 %61, label %64, label %62, !dbg !507

62:                                               ; preds = %59
  %63 = and i32 %51, -17, !dbg !508
  store i32 %63, ptr addrspace(271) %50, align 4, !dbg !509
  br label %64, !dbg !510

64:                                               ; preds = %62, %59
  %65 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !511
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 1676, !dbg !512
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !512
  %68 = and i32 %67, 1, !dbg !513
  %69 = icmp eq i32 %68, 0, !dbg !514
  br i1 %69, label %70, label %75, !dbg !515

70:                                               ; preds = %64, %52
  %71 = phi ptr [ @.str.4, %52 ], [ @.str.5, %64 ]
  %72 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !496
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 12, !dbg !496
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !496
  call void @Flash_ClipGotoLabel(ptr noundef %74, ptr noundef nonnull %1, ptr noundef nonnull %71) #7, !dbg !496
  br label %75, !dbg !516

75:                                               ; preds = %52, %64, %70
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !516
  br label %76, !dbg !517

76:                                               ; preds = %25, %75, %19
  ret void, !dbg !518
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ReplayMenu_OnLoadDone() #3 !dbg !519 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !520
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !521
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !522
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !523
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !524
  store i32 1, ptr addrspace(271) %4, align 4, !dbg !525
  %5 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !526
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !527
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !528
  %8 = or i32 %7, 1, !dbg !529
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !530
  ret void, !dbg !531
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_OnLoadFailed() #0 !dbg !532 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !533
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !534
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !535
  tail call void @Progress_ClearTeams() #7, !dbg !536
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !537
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !538
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !539
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !540
  %5 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !541
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !544
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !545
  %8 = or i32 %7, 1, !dbg !546
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !547
  %9 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !548
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1676, !dbg !550
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !550
  %12 = and i32 %11, 1, !dbg !551
  %13 = icmp eq i32 %12, 0, !dbg !552
  br i1 %13, label %19, label %14, !dbg !553

14:                                               ; preds = %0
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1572, !dbg !554
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !554
  %17 = icmp eq i32 %16, 0, !dbg !556
  %18 = select i1 %17, i32 39, i32 40, !dbg !557
  br label %19, !dbg !558

19:                                               ; preds = %0, %14
  %20 = phi i32 [ %18, %14 ], [ 0, %0 ]
  %21 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !559
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 224, !dbg !559
  store i32 %20, ptr addrspace(271) %22, align 4, !dbg !559
  ret void, !dbg !560
}

; Function Attrs: noimplicitfloat
declare !dbg !561 dso_local void @Progress_ClearTeams() local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ReplayMenu_OnLoadRefused() #4 !dbg !562 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !563
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !564
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !565
  ret void, !dbg !566
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ReplayMenu_OnSaveDone() #3 !dbg !567 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !568
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 236, !dbg !569
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !570
  %3 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !571
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1572, !dbg !572
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !572
  %6 = icmp eq i32 %5, 0, !dbg !573
  %7 = select i1 %6, i32 39, i32 40, !dbg !574
  %8 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !575
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 224, !dbg !576
  store i32 %7, ptr addrspace(271) %9, align 4, !dbg !577
  %10 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !578
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 248, !dbg !579
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !580
  %13 = or i32 %12, 1, !dbg !581
  store i32 %13, ptr addrspace(271) %11, align 4, !dbg !582
  ret void, !dbg !583
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_OnSaveFailed() #0 !dbg !584 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !585
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !586
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !587
  tail call void @Progress_ClearTeams() #7, !dbg !588
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !589
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !590
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !591
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !592
  %5 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !593
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !595
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !596
  %8 = or i32 %7, 1, !dbg !597
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !598
  %9 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !599
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1676, !dbg !600
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !600
  %12 = and i32 %11, 1, !dbg !601
  %13 = icmp eq i32 %12, 0, !dbg !602
  br i1 %13, label %19, label %14, !dbg !603

14:                                               ; preds = %0
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1572, !dbg !604
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !604
  %17 = icmp eq i32 %16, 0, !dbg !605
  %18 = select i1 %17, i32 39, i32 40, !dbg !606
  br label %19, !dbg !607

19:                                               ; preds = %0, %14
  %20 = phi i32 [ %18, %14 ], [ 0, %0 ]
  %21 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !608
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 224, !dbg !608
  store i32 %20, ptr addrspace(271) %22, align 4, !dbg !608
  ret void, !dbg !609
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ReplayMenu_OnSaveRefused() #4 !dbg !610 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !611
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !612
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !613
  ret void, !dbg !614
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_OnScanDone() #0 !dbg !615 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !616
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !617
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !618
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !619
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 236, !dbg !620
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !621
  %5 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !622
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !623
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !624
  %8 = or i32 %7, 8, !dbg !625
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !626
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !627
  ret void, !dbg !628
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_OnScanFailed() #0 !dbg !629 {
  tail call void @Progress_ClearTeams() #7, !dbg !630
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !631
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !632
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !633
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !634
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !635
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 248, !dbg !637
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !638
  %6 = or i32 %5, 1, !dbg !639
  store i32 %6, ptr addrspace(271) %4, align 4, !dbg !640
  %7 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !641
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1676, !dbg !642
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !642
  %10 = and i32 %9, 1, !dbg !643
  %11 = icmp eq i32 %10, 0, !dbg !644
  br i1 %11, label %17, label %12, !dbg !645

12:                                               ; preds = %0
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1572, !dbg !646
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !646
  %15 = icmp eq i32 %14, 0, !dbg !647
  %16 = select i1 %15, i32 39, i32 40, !dbg !648
  br label %17, !dbg !649

17:                                               ; preds = %0, %12
  %18 = phi i32 [ %16, %12 ], [ 0, %0 ]
  %19 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !650
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 224, !dbg !650
  store i32 %18, ptr addrspace(271) %20, align 4, !dbg !650
  ret void, !dbg !651
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ReplayMenu_OnScanRefused() #5 !dbg !652 {
  ret void, !dbg !653
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_OnAskYes() #0 !dbg !654 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !655
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !656
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !657
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !658
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !659
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !660
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !661
  %5 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !662
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !664
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !665
  %8 = or i32 %7, 1, !dbg !666
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !667
  %9 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !668
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1676, !dbg !669
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !669
  %12 = and i32 %11, 1, !dbg !670
  %13 = icmp eq i32 %12, 0, !dbg !671
  br i1 %13, label %19, label %14, !dbg !672

14:                                               ; preds = %0
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1572, !dbg !673
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !673
  %17 = icmp eq i32 %16, 0, !dbg !674
  %18 = select i1 %17, i32 39, i32 40, !dbg !675
  br label %19, !dbg !676

19:                                               ; preds = %0, %14
  %20 = phi i32 [ %18, %14 ], [ 0, %0 ]
  %21 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !677
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 224, !dbg !677
  store i32 %20, ptr addrspace(271) %22, align 4, !dbg !677
  ret void, !dbg !678
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_OnAskFailed() #0 !dbg !679 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !680
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !681
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !682
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !683
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !684
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 232, !dbg !685
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !686
  %5 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !687
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 248, !dbg !689
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !690
  %8 = or i32 %7, 1, !dbg !691
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !692
  %9 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !693
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1676, !dbg !694
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !694
  %12 = and i32 %11, 1, !dbg !695
  %13 = icmp eq i32 %12, 0, !dbg !696
  br i1 %13, label %19, label %14, !dbg !697

14:                                               ; preds = %0
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1572, !dbg !698
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !698
  %17 = icmp eq i32 %16, 0, !dbg !699
  %18 = select i1 %17, i32 39, i32 40, !dbg !700
  br label %19, !dbg !701

19:                                               ; preds = %0, %14
  %20 = phi i32 [ %18, %14 ], [ 0, %0 ]
  %21 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !702
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 224, !dbg !702
  store i32 %20, ptr addrspace(271) %22, align 4, !dbg !702
  ret void, !dbg !703
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ReplayMenu_OnAskNo() #4 !dbg !704 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !705
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !706
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !707
  ret void, !dbg !708
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_OnRemovedDone() #0 !dbg !709 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !710
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !711
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !712
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !713
  ret void, !dbg !714
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ReplayMenu_OnRemovedFailed() #3 !dbg !715 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !716
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !717
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !718
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !719
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 248, !dbg !721
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !722
  %6 = or i32 %5, 1, !dbg !723
  store i32 %6, ptr addrspace(271) %4, align 4, !dbg !724
  %7 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !725
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1676, !dbg !726
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !726
  %10 = and i32 %9, 1, !dbg !727
  %11 = icmp eq i32 %10, 0, !dbg !728
  br i1 %11, label %17, label %12, !dbg !729

12:                                               ; preds = %0
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1572, !dbg !730
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !730
  %15 = icmp eq i32 %14, 0, !dbg !731
  %16 = select i1 %15, i32 39, i32 40, !dbg !732
  br label %17, !dbg !733

17:                                               ; preds = %0, %12
  %18 = phi i32 [ %16, %12 ], [ 0, %0 ]
  %19 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !734
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 224, !dbg !734
  store i32 %18, ptr addrspace(271) %20, align 4, !dbg !734
  ret void, !dbg !735
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @ReplayMenu_OnRemovedRefused() #5 !dbg !736 {
  ret void, !dbg !737
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_OnCardRemoved() #0 !dbg !738 {
  tail call void @Progress_ClearTeams() #7, !dbg !739
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !740
  ret void, !dbg !741
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !742 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !756
    #dbg_assign(i1 poison, !745, !DIExpression(), !756, ptr %2, !DIExpression(), !757)
    #dbg_value(i32 %0, !744, !DIExpression(), !757)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !758
    #dbg_assign(ptr addrspace(271) null, !745, !DIExpression(), !759, ptr %2, !DIExpression(), !757)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 260, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !760
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !761
  store ptr addrspace(271) %4, ptr @gReplayMenu, align 4, !dbg !762
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 260) #7, !dbg !763
  %6 = load ptr addrspace(271), ptr @gMenuArc8, align 4, !dbg !764
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !765
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !765
  %9 = and i32 %8, -4, !dbg !766
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !767
  %11 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !768
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !769
  %12 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !770
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !771
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !770
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #7, !dbg !772
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !773
  %17 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !774
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !775
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !776
    #dbg_value(i32 6, !777, !DIExpression(), !783)
    #dbg_value(ptr poison, !782, !DIExpression(), !783)
  %19 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !785
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !786
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !786
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 24, !dbg !787
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !787
  %24 = and i32 %23, -4, !dbg !788
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !789
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !790
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !791, !DIAssignID !792
    #dbg_assign(ptr addrspace(271) %25, !745, !DIExpression(), !792, ptr %2, !DIExpression(), !757)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #7, !dbg !793
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !794
  %28 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !795
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 56, !dbg !796
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !797
    #dbg_value(i32 7, !777, !DIExpression(), !798)
    #dbg_value(ptr poison, !782, !DIExpression(), !798)
  %30 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !800
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !801
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !801
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !802
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !802
  %35 = and i32 %34, -4, !dbg !803
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !804
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !805
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !806, !DIAssignID !807
    #dbg_assign(ptr addrspace(271) %36, !745, !DIExpression(), !807, ptr %2, !DIExpression(), !757)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #7, !dbg !808
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !809
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !810
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !810
  %41 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !811
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 60, !dbg !812
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !813
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !814
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !815
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !815
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !816
  %47 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !817
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 64, !dbg !817
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !818
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !819
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !820
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !820
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 128, !dbg !821
  %53 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !822
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 68, !dbg !822
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !823
  %55 = load ptr addrspace(271), ptr %2, align 4, !dbg !824
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !825
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !825
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 192, !dbg !826
  %59 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !827
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 72, !dbg !827
  store ptr addrspace(271) %58, ptr addrspace(271) %60, align 4, !dbg !828
  %61 = load ptr addrspace(271), ptr %2, align 4, !dbg !829
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !830
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !830
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 256, !dbg !831
  %65 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !832
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 76, !dbg !832
  store ptr addrspace(271) %64, ptr addrspace(271) %66, align 4, !dbg !833
  %67 = load ptr addrspace(271), ptr %2, align 4, !dbg !834
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 16, !dbg !835
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !835
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 320, !dbg !836
  %71 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !837
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 80, !dbg !837
  store ptr addrspace(271) %70, ptr addrspace(271) %72, align 4, !dbg !838
  %73 = load ptr addrspace(271), ptr %2, align 4, !dbg !839
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !840
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !840
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 384, !dbg !841
  %77 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !842
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 84, !dbg !842
  store ptr addrspace(271) %76, ptr addrspace(271) %78, align 4, !dbg !843
    #dbg_value(i32 3, !777, !DIExpression(), !844)
    #dbg_value(ptr poison, !782, !DIExpression(), !844)
  %79 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !846
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 4, !dbg !847
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !847
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 12, !dbg !848
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !848
  %84 = and i32 %83, -4, !dbg !849
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 %84, !dbg !850
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !851
  store ptr addrspace(271) %85, ptr %2, align 4, !dbg !852, !DIAssignID !853
    #dbg_assign(ptr addrspace(271) %85, !745, !DIExpression(), !853, ptr %2, !DIExpression(), !757)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %86, ptr noundef %86) #7, !dbg !854
  %87 = load ptr addrspace(271), ptr %2, align 4, !dbg !855
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 16, !dbg !856
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !856
  %90 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !857
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 88, !dbg !857
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !858
  %92 = load ptr addrspace(271), ptr %2, align 4, !dbg !859
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !860
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !860
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 64, !dbg !861
  %96 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !862
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 92, !dbg !862
  store ptr addrspace(271) %95, ptr addrspace(271) %97, align 4, !dbg !863
  %98 = load ptr addrspace(271), ptr %2, align 4, !dbg !864
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !865
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !865
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 128, !dbg !866
  %102 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !867
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 104, !dbg !867
  store ptr addrspace(271) %101, ptr addrspace(271) %103, align 4, !dbg !868
  %104 = load ptr addrspace(271), ptr %2, align 4, !dbg !869
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !870
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !870
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 192, !dbg !871
  %108 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !872
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 108, !dbg !872
  store ptr addrspace(271) %107, ptr addrspace(271) %109, align 4, !dbg !873
  %110 = load ptr addrspace(271), ptr %2, align 4, !dbg !874
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 16, !dbg !875
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !875
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 256, !dbg !876
  %114 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !877
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 112, !dbg !877
  store ptr addrspace(271) %113, ptr addrspace(271) %115, align 4, !dbg !878
  %116 = load ptr addrspace(271), ptr %2, align 4, !dbg !879
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !880
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !880
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 320, !dbg !881
  %120 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !882
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 120, !dbg !882
  store ptr addrspace(271) %119, ptr addrspace(271) %121, align 4, !dbg !883
  %122 = load ptr addrspace(271), ptr %2, align 4, !dbg !884
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !885
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !885
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 384, !dbg !886
  %126 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !887
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 124, !dbg !887
  store ptr addrspace(271) %125, ptr addrspace(271) %127, align 4, !dbg !888
  %128 = load ptr addrspace(271), ptr %2, align 4, !dbg !889
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !890
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !890
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 448, !dbg !891
  %132 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !892
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 128, !dbg !892
  store ptr addrspace(271) %131, ptr addrspace(271) %133, align 4, !dbg !893
  %134 = load ptr addrspace(271), ptr %2, align 4, !dbg !894
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !895
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !895
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 512, !dbg !896
  %138 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !897
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 184, !dbg !897
  store ptr addrspace(271) %137, ptr addrspace(271) %139, align 4, !dbg !898
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !899
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 16, !dbg !900
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !900
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 576, !dbg !901
  %144 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !902
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 188, !dbg !902
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !903
  %146 = load ptr addrspace(271), ptr %2, align 4, !dbg !904
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !905
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !905
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 640, !dbg !906
  %150 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !907
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 196, !dbg !907
  store ptr addrspace(271) %149, ptr addrspace(271) %151, align 4, !dbg !908
  %152 = load ptr addrspace(271), ptr %2, align 4, !dbg !909
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 16, !dbg !910
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !910
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 704, !dbg !911
  %156 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !912
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 204, !dbg !912
  store ptr addrspace(271) %155, ptr addrspace(271) %157, align 4, !dbg !913
  %158 = load ptr addrspace(271), ptr %2, align 4, !dbg !914
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 16, !dbg !915
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !915
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 768, !dbg !916
  %162 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !917
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 208, !dbg !917
  store ptr addrspace(271) %161, ptr addrspace(271) %163, align 4, !dbg !918
  %164 = load ptr addrspace(271), ptr %2, align 4, !dbg !919
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 16, !dbg !920
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !920
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 832, !dbg !921
  %168 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !922
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 212, !dbg !922
  store ptr addrspace(271) %167, ptr addrspace(271) %169, align 4, !dbg !923
    #dbg_value(i32 4, !777, !DIExpression(), !924)
    #dbg_value(ptr poison, !782, !DIExpression(), !924)
  %170 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !926
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 4, !dbg !927
  %172 = load ptr addrspace(271), ptr addrspace(271) %171, align 4, !dbg !927
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 16, !dbg !928
  %174 = load i32, ptr addrspace(271) %173, align 4, !dbg !928
  %175 = and i32 %174, -4, !dbg !929
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 %175, !dbg !930
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !931
  store ptr addrspace(271) %176, ptr %2, align 4, !dbg !932, !DIAssignID !933
    #dbg_assign(ptr addrspace(271) %176, !745, !DIExpression(), !933, ptr %2, !DIExpression(), !757)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %177, ptr noundef %177) #7, !dbg !934
  %178 = load ptr addrspace(271), ptr %2, align 4, !dbg !935
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 16, !dbg !936
  %180 = load ptr addrspace(271), ptr addrspace(271) %179, align 4, !dbg !936
  %181 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !937
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 96, !dbg !937
  store ptr addrspace(271) %180, ptr addrspace(271) %182, align 4, !dbg !938
  %183 = load ptr addrspace(271), ptr %2, align 4, !dbg !939
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 16, !dbg !940
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !940
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 64, !dbg !941
  %187 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !942
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 100, !dbg !942
  store ptr addrspace(271) %186, ptr addrspace(271) %188, align 4, !dbg !943
  %189 = load ptr addrspace(271), ptr %2, align 4, !dbg !944
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 16, !dbg !945
  %191 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !945
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 128, !dbg !946
  %193 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !947
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 116, !dbg !947
  store ptr addrspace(271) %192, ptr addrspace(271) %194, align 4, !dbg !948
  %195 = load ptr addrspace(271), ptr %2, align 4, !dbg !949
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 16, !dbg !950
  %197 = load ptr addrspace(271), ptr addrspace(271) %196, align 4, !dbg !950
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 192, !dbg !951
  %199 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !952
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 132, !dbg !952
  store ptr addrspace(271) %198, ptr addrspace(271) %200, align 4, !dbg !953
  %201 = load ptr addrspace(271), ptr %2, align 4, !dbg !954
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 16, !dbg !955
  %203 = load ptr addrspace(271), ptr addrspace(271) %202, align 4, !dbg !955
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 256, !dbg !956
  %205 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !957
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 180, !dbg !958
  store ptr addrspace(271) %204, ptr addrspace(271) %206, align 4, !dbg !959
  %207 = load ptr addrspace(271), ptr %2, align 4, !dbg !960
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 16, !dbg !961
  %209 = load ptr addrspace(271), ptr addrspace(271) %208, align 4, !dbg !961
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 320, !dbg !962
  %211 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !963
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 192, !dbg !963
  store ptr addrspace(271) %210, ptr addrspace(271) %212, align 4, !dbg !964
  %213 = load ptr addrspace(271), ptr %2, align 4, !dbg !965
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 16, !dbg !966
  %215 = load ptr addrspace(271), ptr addrspace(271) %214, align 4, !dbg !966
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 384, !dbg !967
  %217 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !968
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 200, !dbg !968
  store ptr addrspace(271) %216, ptr addrspace(271) %218, align 4, !dbg !969
    #dbg_value(i32 2, !777, !DIExpression(), !970)
    #dbg_value(ptr poison, !782, !DIExpression(), !970)
  %219 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !972
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 4, !dbg !973
  %221 = load ptr addrspace(271), ptr addrspace(271) %220, align 4, !dbg !973
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 8, !dbg !974
  %223 = load i32, ptr addrspace(271) %222, align 4, !dbg !974
  %224 = and i32 %223, -4, !dbg !975
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 %224, !dbg !976
  %226 = addrspacecast ptr addrspace(271) %225 to ptr, !dbg !977
  store ptr addrspace(271) %225, ptr %2, align 4, !dbg !978, !DIAssignID !979
    #dbg_assign(ptr addrspace(271) %225, !745, !DIExpression(), !979, ptr %2, !DIExpression(), !757)
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %226, ptr noundef %226) #7, !dbg !980
  %227 = load ptr addrspace(271), ptr %2, align 4, !dbg !981
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 16, !dbg !982
  %229 = load ptr addrspace(271), ptr addrspace(271) %228, align 4, !dbg !982
  %230 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !983
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 136, !dbg !983
  store ptr addrspace(271) %229, ptr addrspace(271) %231, align 4, !dbg !984
    #dbg_value(i32 8, !777, !DIExpression(), !985)
    #dbg_value(ptr poison, !782, !DIExpression(), !985)
  %232 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !987
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 4, !dbg !988
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !988
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 32, !dbg !989
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !989
  %237 = and i32 %236, -4, !dbg !990
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 %237, !dbg !991
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 8, !dbg !992
  store ptr addrspace(271) %238, ptr addrspace(271) %239, align 4, !dbg !993
    #dbg_value(i32 0, !746, !DIExpression(), !757)
  br label %240, !dbg !994

240:                                              ; preds = %1, %240
  %241 = phi i32 [ 0, %1 ], [ %245, %240 ]
    #dbg_value(i32 %241, !746, !DIExpression(), !757)
  %242 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !995
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 8, !dbg !998
  %244 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !998
  %245 = add nuw nsw i32 %241, 1, !dbg !999
  %246 = getelementptr inbounds nuw i32, ptr addrspace(271) %244, i32 %245, !dbg !1000
  %247 = load i32, ptr addrspace(271) %246, align 4, !dbg !1000
  %248 = and i32 %247, -4, !dbg !1001
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 %248, !dbg !1002
  store ptr addrspace(271) %249, ptr %2, align 4, !dbg !1003, !DIAssignID !1004
    #dbg_assign(ptr addrspace(271) %249, !745, !DIExpression(), !1004, ptr %2, !DIExpression(), !757)
  %250 = addrspacecast ptr addrspace(271) %249 to ptr, !dbg !1005
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %250, ptr noundef %250) #7, !dbg !1006
    #dbg_value(i32 %245, !746, !DIExpression(), !757)
  %251 = icmp eq i32 %245, 165, !dbg !1007
  br i1 %251, label %252, label %240, !dbg !1008, !llvm.loop !1009

252:                                              ; preds = %240
  %253 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1012
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 60, !dbg !1013
    #dbg_value(ptr addrspace(271) %254, !747, !DIExpression(), !1014)
    #dbg_value(i32 1, !777, !DIExpression(), !1015)
    #dbg_value(ptr poison, !782, !DIExpression(), !1015)
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 4, !dbg !1017
  %256 = load ptr addrspace(271), ptr addrspace(271) %255, align 4, !dbg !1017
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 4, !dbg !1018
  %258 = load i32, ptr addrspace(271) %257, align 4, !dbg !1018
  %259 = and i32 %258, -4, !dbg !1019
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 %259, !dbg !1020
  %261 = addrspacecast ptr addrspace(271) %260 to ptr, !dbg !1021
    #dbg_value(ptr %261, !750, !DIExpression(), !1014)
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 12, !dbg !1022
    #dbg_value(ptr addrspace(271) %262, !752, !DIExpression(), !1014)
  %263 = addrspacecast ptr addrspace(271) %262 to ptr, !dbg !1023
  %264 = addrspacecast ptr addrspace(271) %254 to ptr, !dbg !1024
  call void @Flash_Create(ptr noundef %263, ptr noundef %261, ptr noundef %264) #7, !dbg !1025
  %265 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1026
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 12, !dbg !1027
  %267 = addrspacecast ptr addrspace(271) %266 to ptr, !dbg !1028
  call void @Flash_Play(ptr noundef %267, i32 noundef 1) #7, !dbg !1029
    #dbg_value(i32 9, !777, !DIExpression(), !1030)
    #dbg_value(ptr poison, !782, !DIExpression(), !1030)
  %268 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1032
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 4, !dbg !1033
  %270 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !1033
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 36, !dbg !1034
  %272 = load i32, ptr addrspace(271) %271, align 4, !dbg !1034
  %273 = and i32 %272, -4, !dbg !1035
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 %273, !dbg !1036
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 216, !dbg !1037
  store ptr addrspace(271) %274, ptr addrspace(271) %275, align 4, !dbg !1038
    #dbg_value(i32 5, !777, !DIExpression(), !1039)
    #dbg_value(ptr poison, !782, !DIExpression(), !1039)
  %276 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1041
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 4, !dbg !1042
  %278 = load ptr addrspace(271), ptr addrspace(271) %277, align 4, !dbg !1042
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 20, !dbg !1043
  %280 = load i32, ptr addrspace(271) %279, align 4, !dbg !1043
  %281 = and i32 %280, -4, !dbg !1044
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 %281, !dbg !1045
  %283 = addrspacecast ptr addrspace(271) %282 to ptr, !dbg !1046
    #dbg_value(ptr %283, !754, !DIExpression(), !1047)
  call void @Dialog_Init(ptr noundef %283, ptr noundef null, i32 noundef 0) #7, !dbg !1048
  call void @McFlow_Init(i32 noundef 1) #7, !dbg !1049
  call void @McFlow_SetModeCb(i32 noundef 7, i32 noundef 0, ptr noundef nonnull @ReplayMenu_OnScanDone, i32 noundef 0) #7, !dbg !1050
  call void @McFlow_SetModeCb(i32 noundef 7, i32 noundef 1, ptr noundef nonnull @ReplayMenu_OnScanFailed, i32 noundef 0) #7, !dbg !1051
  call void @McFlow_SetModeCb(i32 noundef 7, i32 noundef 2, ptr noundef nonnull @ReplayMenu_OnScanRefused, i32 noundef 0) #7, !dbg !1052
  call void @McFlow_SetModeCb(i32 noundef 7, i32 noundef 3, ptr noundef nonnull @ReplayMenu_OnCardRemoved, i32 noundef 0) #7, !dbg !1053
  call void @McFlow_SetModeCb(i32 noundef 8, i32 noundef 0, ptr noundef nonnull @ReplayMenu_OnAskYes, i32 noundef 0) #7, !dbg !1054
  call void @McFlow_SetModeCb(i32 noundef 8, i32 noundef 1, ptr noundef nonnull @ReplayMenu_OnAskFailed, i32 noundef 0) #7, !dbg !1055
  call void @McFlow_SetModeCb(i32 noundef 8, i32 noundef 2, ptr noundef nonnull @ReplayMenu_OnAskNo, i32 noundef 0) #7, !dbg !1056
  call void @McFlow_SetModeCb(i32 noundef 8, i32 noundef 3, ptr noundef nonnull @ReplayMenu_OnCardRemoved, i32 noundef 0) #7, !dbg !1057
  call void @McFlow_SetModeCb(i32 noundef 9, i32 noundef 0, ptr noundef nonnull @ReplayMenu_OnRemovedDone, i32 noundef 0) #7, !dbg !1058
  call void @McFlow_SetModeCb(i32 noundef 9, i32 noundef 1, ptr noundef nonnull @ReplayMenu_OnRemovedFailed, i32 noundef 0) #7, !dbg !1059
  call void @McFlow_SetModeCb(i32 noundef 9, i32 noundef 2, ptr noundef nonnull @ReplayMenu_OnRemovedRefused, i32 noundef 0) #7, !dbg !1060
  call void @McFlow_SetModeCb(i32 noundef 9, i32 noundef 3, ptr noundef nonnull @ReplayMenu_OnCardRemoved, i32 noundef 0) #7, !dbg !1061
  call void @McFlow_SetModeCb(i32 noundef 6, i32 noundef 0, ptr noundef nonnull @ReplayMenu_OnLoadDone, i32 noundef 0) #7, !dbg !1062
  call void @McFlow_SetModeCb(i32 noundef 6, i32 noundef 1, ptr noundef nonnull @ReplayMenu_OnLoadFailed, i32 noundef 0) #7, !dbg !1063
  call void @McFlow_SetModeCb(i32 noundef 6, i32 noundef 2, ptr noundef nonnull @ReplayMenu_OnLoadRefused, i32 noundef 0) #7, !dbg !1064
  call void @McFlow_SetModeCb(i32 noundef 6, i32 noundef 3, ptr noundef nonnull @ReplayMenu_OnCardRemoved, i32 noundef 0) #7, !dbg !1065
  call void @McFlow_SetModeCb(i32 noundef 5, i32 noundef 0, ptr noundef nonnull @ReplayMenu_OnSaveDone, i32 noundef 0) #7, !dbg !1066
  call void @McFlow_SetModeCb(i32 noundef 5, i32 noundef 1, ptr noundef nonnull @ReplayMenu_OnSaveFailed, i32 noundef 0) #7, !dbg !1067
  call void @McFlow_SetModeCb(i32 noundef 5, i32 noundef 2, ptr noundef nonnull @ReplayMenu_OnSaveRefused, i32 noundef 0) #7, !dbg !1068
  call void @McFlow_SetModeCb(i32 noundef 5, i32 noundef 3, ptr noundef nonnull @ReplayMenu_OnCardRemoved, i32 noundef 0) #7, !dbg !1069
  call void @Progress_ClearTeams() #7, !dbg !1070
  %284 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1071
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 244, !dbg !1072
  store i32 30, ptr addrspace(271) %285, align 4, !dbg !1073
  %286 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1074
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 1688, !dbg !1075
  %288 = load i32, ptr addrspace(271) %287, align 4, !dbg !1076
  %289 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1077
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 240, !dbg !1078
  store i32 %288, ptr addrspace(271) %290, align 4, !dbg !1079
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1080
  ret void, !dbg !1081
}

; Function Attrs: noimplicitfloat
declare !dbg !1082 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1086 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1089 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1093 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1096 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1099 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1102 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1105 dso_local void @McFlow_Init(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1106 dso_local void @McFlow_SetModeCb(i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_Update() local_unnamed_addr #0 !dbg !1109 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1112
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1113
    #dbg_value(i32 0, !1111, !DIExpression(), !1114)
    #dbg_value(i32 poison, !1111, !DIExpression(), !1114)
  %3 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1115
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1118
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1119
  tail call void @Flash_Advance(ptr noundef %5) #7, !dbg !1120
    #dbg_value(i32 poison, !1111, !DIExpression(), !1114)
  %6 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1121
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 248, !dbg !1123
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1123
  %9 = and i32 %8, 4, !dbg !1124
  %10 = icmp eq i32 %9, 0, !dbg !1125
  br i1 %10, label %11, label %36, !dbg !1126

11:                                               ; preds = %0
  tail call void @Progress_ClearTeams() #7, !dbg !1127
    #dbg_assign(i1 poison, !233, !DIExpression(), !1113, ptr %2, !DIExpression(), !1129)
    #dbg_value(ptr @.str.8, !232, !DIExpression(), !1129)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1131
  %12 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1132
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !1133
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1134
  call void @Flash_FindLabel(ptr noundef %14, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %2) #7, !dbg !1135
  %15 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1136
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 12, !dbg !1137
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1138
  call void @Flash_ClipGotoLabel(ptr noundef %17, ptr noundef nonnull %2, ptr noundef nonnull @.str.8) #7, !dbg !1139
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1140
  %18 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1141
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1676, !dbg !1142
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1142
  %21 = and i32 %20, 1, !dbg !1143
    #dbg_assign(i1 poison, !360, !DIExpression(), !1112, ptr %1, !DIExpression(), !1144)
    #dbg_value(i32 %21, !359, !DIExpression(), !1144)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !1146
  %22 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1147
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !1148
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1149
  call void @Flash_FindLabel(ptr noundef %24, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #7, !dbg !1150
  %25 = icmp eq i32 %21, 0, !dbg !1151
  %26 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1152
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 12, !dbg !1152
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1152
  %29 = select i1 %25, ptr @.str.5, ptr @.str.4
  call void @Flash_ClipGotoLabel(ptr noundef %28, ptr noundef nonnull %1, ptr noundef nonnull %29) #7, !dbg !1152
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !1153
  %30 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1154
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 232, !dbg !1155
  store i32 1, ptr addrspace(271) %31, align 4, !dbg !1156
  call void @Dialog_SetLayout(i32 noundef 1) #7, !dbg !1157
  call void @McFlow_Start(i32 noundef 7) #7, !dbg !1158
  %32 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1159
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 248, !dbg !1160
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1161
  %35 = or i32 %34, 4, !dbg !1162
  store i32 %35, ptr addrspace(271) %33, align 4, !dbg !1163
  br label %36, !dbg !1164

36:                                               ; preds = %11, %0
  ret void, !dbg !1165
}

; Function Attrs: noimplicitfloat
declare !dbg !1166 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1169 dso_local void @Dialog_SetLayout(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1170 dso_local void @McFlow_Start(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_Term() local_unnamed_addr #0 !dbg !1171 {
  tail call void @Dialog_Term() #7, !dbg !1174
  tail call void @McFlow_Term() #7, !dbg !1175
    #dbg_value(i32 0, !1173, !DIExpression(), !1176)
    #dbg_value(i32 poison, !1173, !DIExpression(), !1176)
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1177
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !1180
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1181
  tail call void @Flash_Destroy(ptr noundef %3) #7, !dbg !1182
    #dbg_value(i32 poison, !1173, !DIExpression(), !1176)
  %4 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1183
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1185
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1185
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1186
  br i1 %7, label %13, label %8, !dbg !1187

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1188
  tail call void @Heap_Free(ptr noundef %9) #7, !dbg !1190
  %10 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1191
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1192
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !1193
  %12 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1194
  br label %13, !dbg !1196

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !1194
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1197
  br i1 %15, label %18, label %16, !dbg !1198

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1199
  tail call void @Heap_Free(ptr noundef %17) #7, !dbg !1201
  store ptr addrspace(271) null, ptr @gReplayMenu, align 4, !dbg !1202
  br label %18, !dbg !1203

18:                                               ; preds = %16, %13
  ret void, !dbg !1204
}

; Function Attrs: noimplicitfloat
declare !dbg !1205 dso_local void @Dialog_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1206 dso_local void @McFlow_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1207 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1208 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_Draw() local_unnamed_addr #0 !dbg !1211 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1230
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1231
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !1232
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1233
  %5 = alloca %struct.MFlashRef, align 4, !DIAssignID !1234
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1235
    #dbg_assign(i1 poison, !1213, !DIExpression(), !1235, ptr %6, !DIExpression(), !1236)
  %7 = alloca [256 x i8], align 16, !DIAssignID !1237
    #dbg_assign(i1 poison, !1214, !DIExpression(), !1237, ptr %7, !DIExpression(), !1236)
  %8 = alloca [256 x i8], align 16, !DIAssignID !1238
    #dbg_assign(i1 poison, !1215, !DIExpression(), !1238, ptr %8, !DIExpression(), !1236)
  %9 = alloca %struct.MFlashUv, align 4, !DIAssignID !1239
    #dbg_assign(i1 poison, !1216, !DIExpression(), !1239, ptr %9, !DIExpression(), !1236)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !1240
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !1241
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !1242
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !1243
    #dbg_value(ptr %9, !1244, !DIExpression(), !1254)
    #dbg_value(i32 0, !1250, !DIExpression(), !1254)
    #dbg_value(i32 1, !1251, !DIExpression(), !1254)
    #dbg_value(i32 32, !1252, !DIExpression(), !1254)
    #dbg_value(i32 32, !1253, !DIExpression(), !1254)
  store i32 0, ptr %9, align 4, !dbg !1257, !DIAssignID !1258
    #dbg_assign(i32 0, !1216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1258, ptr %9, !DIExpression(), !1236)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !1259
  store i32 32, ptr %10, align 4, !dbg !1260, !DIAssignID !1261
    #dbg_assign(i32 32, !1216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1261, ptr %10, !DIExpression(), !1236)
  %11 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !1262
  store i32 32, ptr %11, align 4, !dbg !1263, !DIAssignID !1264
    #dbg_assign(i32 32, !1216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1264, ptr %11, !DIExpression(), !1236)
  %12 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !1265
  store i32 64, ptr %12, align 4, !dbg !1266, !DIAssignID !1267
    #dbg_assign(i32 64, !1216, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1267, ptr %12, !DIExpression(), !1236)
    #dbg_assign(i1 poison, !1268, !DIExpression(), !1234, ptr %5, !DIExpression(), !1276)
    #dbg_value(ptr @.str.18, !1273, !DIExpression(), !1276)
    #dbg_value(ptr @.str.19, !1274, !DIExpression(), !1276)
    #dbg_value(ptr %9, !1275, !DIExpression(), !1276)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1278
  %13 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1279
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !1280
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1281
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull @.str.18, ptr noundef nonnull @.str.19, ptr noundef nonnull %5) #7, !dbg !1282
  %16 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1283
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !1284
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1285
  call void @Flash_ClipSetUv(ptr noundef %18, ptr noundef nonnull %5, ptr noundef nonnull %9) #7, !dbg !1286
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1287
    #dbg_value(ptr %9, !1244, !DIExpression(), !1288)
    #dbg_value(i32 1, !1250, !DIExpression(), !1288)
    #dbg_value(i32 1, !1251, !DIExpression(), !1288)
    #dbg_value(i32 32, !1252, !DIExpression(), !1288)
    #dbg_value(i32 32, !1253, !DIExpression(), !1288)
  store i32 32, ptr %9, align 4, !dbg !1290, !DIAssignID !1291
    #dbg_assign(i32 32, !1216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1291, ptr %9, !DIExpression(), !1236)
  store i32 64, ptr %10, align 4, !dbg !1292, !DIAssignID !1293
    #dbg_assign(i32 64, !1216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1293, ptr %10, !DIExpression(), !1236)
  store i32 32, ptr %11, align 4, !dbg !1294, !DIAssignID !1295
    #dbg_assign(i32 32, !1216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1295, ptr %11, !DIExpression(), !1236)
  store i32 64, ptr %12, align 4, !dbg !1296, !DIAssignID !1297
    #dbg_assign(i32 64, !1216, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1297, ptr %12, !DIExpression(), !1236)
    #dbg_assign(i1 poison, !1268, !DIExpression(), !1233, ptr %4, !DIExpression(), !1298)
    #dbg_value(ptr @.str.20, !1273, !DIExpression(), !1298)
    #dbg_value(ptr @.str.21, !1274, !DIExpression(), !1298)
    #dbg_value(ptr %9, !1275, !DIExpression(), !1298)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1300
  %19 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1301
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !1302
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1303
  call void @Flash_FindLabel(ptr noundef %21, ptr noundef nonnull @.str.20, ptr noundef nonnull @.str.21, ptr noundef nonnull %4) #7, !dbg !1304
  %22 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1305
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 12, !dbg !1306
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1307
  call void @Flash_ClipSetUv(ptr noundef %24, ptr noundef nonnull %4, ptr noundef nonnull %9) #7, !dbg !1308
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1309
  %25 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1310
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 240, !dbg !1312
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1312
  switch i32 %27, label %34 [
    i32 0, label %29
    i32 6, label %28
  ], !dbg !1313

28:                                               ; preds = %0
  br label %29, !dbg !1314

29:                                               ; preds = %0, %28
  %30 = phi ptr [ @.str.20, %28 ], [ @.str.18, %0 ]
  %31 = phi ptr [ @.str.21, %28 ], [ @.str.19, %0 ]
  %32 = call i32 @strcpy(ptr noundef nonnull %7, ptr noundef nonnull %30) #7, !dbg !1317
  %33 = call i32 @strcpy(ptr noundef nonnull %8, ptr noundef nonnull %31) #7, !dbg !1317
  br label %34, !dbg !1318

34:                                               ; preds = %29, %0
  %35 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1318
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !1319
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1320
  call void @Flash_FindLabel(ptr noundef %37, ptr noundef nonnull %7, ptr noundef nonnull %8, ptr noundef nonnull %6) #7, !dbg !1321
  %38 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1322
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !1323
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !1324
  call void @Flash_ClipSetFlags(ptr noundef %40, ptr noundef nonnull %6, i32 noundef 2, i32 noundef 0) #7, !dbg !1325
  %41 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1326
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 240, !dbg !1327
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1327
  %44 = add nsw i32 %43, 1, !dbg !1328
    #dbg_value(i32 %44, !1225, !DIExpression(), !1236)
    #dbg_value(i32 1, !1226, !DIExpression(), !1236)
    #dbg_value(i32 %44, !1225, !DIExpression(), !1236)
    #dbg_value(i32 1, !1226, !DIExpression(), !1236)
  %45 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.22, i32 noundef 1) #7, !dbg !1329
  %46 = call double @Port_pow(double noundef 1.000000e+01, double noundef 1.000000e+00) #7, !dbg !1330
  %47 = fptosi double %46 to i32, !dbg !1331
  %48 = sdiv i32 %44, %47, !dbg !1332
    #dbg_value(i32 %48, !1227, !DIExpression(), !1333)
  %49 = call double @Port_pow(double noundef 1.000000e+01, double noundef 1.000000e+00) #7, !dbg !1334
  %50 = fptosi double %49 to i32, !dbg !1335
  %51 = mul nsw i32 %48, %50, !dbg !1336
  %52 = sub nsw i32 %44, %51, !dbg !1337
    #dbg_value(i32 %52, !1225, !DIExpression(), !1236)
  %53 = srem i32 %48, 4, !dbg !1338
  %54 = sdiv i32 %48, 4, !dbg !1339
    #dbg_value(ptr %9, !1244, !DIExpression(), !1340)
    #dbg_value(i32 %53, !1250, !DIExpression(), !1340)
    #dbg_value(i32 %54, !1251, !DIExpression(), !1340)
    #dbg_value(i32 32, !1252, !DIExpression(), !1340)
    #dbg_value(i32 32, !1253, !DIExpression(), !1340)
  %55 = shl nsw i32 %53, 5, !dbg !1342
  store i32 %55, ptr %9, align 4, !dbg !1343, !DIAssignID !1344
    #dbg_assign(i32 %55, !1216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1344, ptr %9, !DIExpression(), !1236)
  %56 = add nsw i32 %55, 32, !dbg !1345
  store i32 %56, ptr %10, align 4, !dbg !1346, !DIAssignID !1347
    #dbg_assign(i32 %56, !1216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1347, ptr %10, !DIExpression(), !1236)
  %57 = shl nsw i32 %54, 5, !dbg !1348
  store i32 %57, ptr %11, align 4, !dbg !1349, !DIAssignID !1350
    #dbg_assign(i32 %57, !1216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1350, ptr %11, !DIExpression(), !1236)
  %58 = add nsw i32 %57, 32, !dbg !1351
  store i32 %58, ptr %12, align 4, !dbg !1352, !DIAssignID !1353
    #dbg_assign(i32 %58, !1216, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1353, ptr %12, !DIExpression(), !1236)
    #dbg_assign(i1 poison, !1268, !DIExpression(), !1232, ptr %3, !DIExpression(), !1354)
    #dbg_value(ptr null, !1273, !DIExpression(), !1354)
    #dbg_value(ptr %7, !1274, !DIExpression(), !1354)
    #dbg_value(ptr %9, !1275, !DIExpression(), !1354)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1356
  %59 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1357
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 12, !dbg !1358
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1359
  call void @Flash_FindLabel(ptr noundef %61, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %3) #7, !dbg !1360
  %62 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1361
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 12, !dbg !1362
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !1363
  call void @Flash_ClipSetUv(ptr noundef %64, ptr noundef nonnull %3, ptr noundef nonnull %9) #7, !dbg !1364
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1365
    #dbg_value(i32 0, !1226, !DIExpression(), !1236)
  %65 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.22, i32 noundef 0) #7, !dbg !1329
  %66 = call double @Port_pow(double noundef 1.000000e+01, double noundef 0.000000e+00) #7, !dbg !1330
  %67 = fptosi double %66 to i32, !dbg !1331
  %68 = sdiv i32 %52, %67, !dbg !1366
    #dbg_value(i32 %68, !1227, !DIExpression(), !1333)
  %69 = call double @Port_pow(double noundef 1.000000e+01, double noundef 0.000000e+00) #7, !dbg !1334
    #dbg_value(!DIArgList(i32 poison, i32 poison, i32 poison), !1225, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_arg, 2, DW_OP_mul, DW_OP_minus, DW_OP_stack_value), !1236)
  %70 = srem i32 %68, 4, !dbg !1338
  %71 = sdiv i32 %68, 4, !dbg !1339
    #dbg_value(i32 %70, !1250, !DIExpression(), !1340)
    #dbg_value(i32 %71, !1251, !DIExpression(), !1340)
  %72 = shl nsw i32 %70, 5, !dbg !1367
  store i32 %72, ptr %9, align 4, !dbg !1368, !DIAssignID !1344
    #dbg_assign(i32 %72, !1216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1344, ptr %9, !DIExpression(), !1236)
  %73 = add nsw i32 %72, 32, !dbg !1369
  store i32 %73, ptr %10, align 4, !dbg !1370, !DIAssignID !1347
    #dbg_assign(i32 %73, !1216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1347, ptr %10, !DIExpression(), !1236)
  %74 = shl nsw i32 %71, 5, !dbg !1371
  store i32 %74, ptr %11, align 4, !dbg !1372, !DIAssignID !1350
    #dbg_assign(i32 %74, !1216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1350, ptr %11, !DIExpression(), !1236)
  %75 = add nsw i32 %74, 32, !dbg !1373
  store i32 %75, ptr %12, align 4, !dbg !1374, !DIAssignID !1353
    #dbg_assign(i32 %75, !1216, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1353, ptr %12, !DIExpression(), !1236)
    #dbg_assign(i1 poison, !1268, !DIExpression(), !1232, ptr %3, !DIExpression(), !1354)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1356
  %76 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1357
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 12, !dbg !1358
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1359
  call void @Flash_FindLabel(ptr noundef %78, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %3) #7, !dbg !1360
  %79 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1361
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 12, !dbg !1362
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !1363
  call void @Flash_ClipSetUv(ptr noundef %81, ptr noundef nonnull %3, ptr noundef nonnull %9) #7, !dbg !1364
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1365
    #dbg_value(i32 -1, !1226, !DIExpression(), !1236)
  %82 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1375
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 1676, !dbg !1377
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1377
    #dbg_value(ptr %9, !1244, !DIExpression(), !1378)
    #dbg_value(i32 0, !1250, !DIExpression(), !1378)
    #dbg_value(i32 %84, !1251, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1378)
    #dbg_value(i32 256, !1252, !DIExpression(), !1378)
    #dbg_value(i32 32, !1253, !DIExpression(), !1378)
  store i32 0, ptr %9, align 4, !dbg !1380, !DIAssignID !1381
    #dbg_assign(i32 0, !1216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1381, ptr %9, !DIExpression(), !1236)
  store i32 256, ptr %10, align 4, !dbg !1382, !DIAssignID !1383
    #dbg_assign(i32 256, !1216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1383, ptr %10, !DIExpression(), !1236)
  %85 = shl i32 %84, 5, !dbg !1384
  %86 = and i32 %85, 32, !dbg !1384
  store i32 %86, ptr %11, align 4, !dbg !1385, !DIAssignID !1386
    #dbg_assign(i32 %86, !1216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1386, ptr %11, !DIExpression(), !1236)
  %87 = add nuw nsw i32 %86, 32, !dbg !1387
  store i32 %87, ptr %12, align 4, !dbg !1388, !DIAssignID !1389
    #dbg_assign(i32 %87, !1216, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1389, ptr %12, !DIExpression(), !1236)
    #dbg_assign(i1 poison, !1268, !DIExpression(), !1231, ptr %2, !DIExpression(), !1390)
    #dbg_value(ptr @.str.2, !1273, !DIExpression(), !1390)
    #dbg_value(ptr @.str.23, !1274, !DIExpression(), !1390)
    #dbg_value(ptr %9, !1275, !DIExpression(), !1390)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1392
  %88 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1393
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 12, !dbg !1394
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1395
  call void @Flash_FindLabel(ptr noundef %90, ptr noundef nonnull @.str.2, ptr noundef nonnull @.str.23, ptr noundef nonnull %2) #7, !dbg !1396
  %91 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1397
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 12, !dbg !1398
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !1399
  call void @Flash_ClipSetUv(ptr noundef %93, ptr noundef nonnull %2, ptr noundef nonnull %9) #7, !dbg !1400
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1401
  %94 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1402
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1676, !dbg !1403
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1403
    #dbg_value(ptr %9, !1244, !DIExpression(), !1404)
    #dbg_value(i32 0, !1250, !DIExpression(), !1404)
    #dbg_value(i32 %96, !1251, !DIExpression(DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1404)
    #dbg_value(i32 256, !1252, !DIExpression(), !1404)
    #dbg_value(i32 32, !1253, !DIExpression(), !1404)
  store i32 0, ptr %9, align 4, !dbg !1406, !DIAssignID !1407
    #dbg_assign(i32 0, !1216, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1407, ptr %9, !DIExpression(), !1236)
  store i32 256, ptr %10, align 4, !dbg !1408, !DIAssignID !1409
    #dbg_assign(i32 256, !1216, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1409, ptr %10, !DIExpression(), !1236)
  %97 = shl i32 %96, 5, !dbg !1410
  %98 = and i32 %97, 32, !dbg !1410
  store i32 %98, ptr %11, align 4, !dbg !1411, !DIAssignID !1412
    #dbg_assign(i32 %98, !1216, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1412, ptr %11, !DIExpression(), !1236)
  %99 = add nuw nsw i32 %98, 32, !dbg !1413
  store i32 %99, ptr %12, align 4, !dbg !1414, !DIAssignID !1415
    #dbg_assign(i32 %99, !1216, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1415, ptr %12, !DIExpression(), !1236)
    #dbg_assign(i1 poison, !1268, !DIExpression(), !1230, ptr %1, !DIExpression(), !1416)
    #dbg_value(ptr @.str.2, !1273, !DIExpression(), !1416)
    #dbg_value(ptr @.str.24, !1274, !DIExpression(), !1416)
    #dbg_value(ptr %9, !1275, !DIExpression(), !1416)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !1418
  %100 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1419
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 12, !dbg !1420
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !1421
  call void @Flash_FindLabel(ptr noundef %102, ptr noundef nonnull @.str.2, ptr noundef nonnull @.str.24, ptr noundef nonnull %1) #7, !dbg !1422
  %103 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1423
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 12, !dbg !1424
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1425
  call void @Flash_ClipSetUv(ptr noundef %105, ptr noundef nonnull %1, ptr noundef nonnull %9) #7, !dbg !1426
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !1427
  call void @ReplayMenu_DrawChips() #8, !dbg !1428
  %106 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1429
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 56, !dbg !1430
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !1430
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !1429
  call void @Sprite_DrawPicture(ptr noundef %109, i32 noundef 0, i32 noundef 0, i32 noundef 128) #7, !dbg !1431
  %110 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1432
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 12, !dbg !1433
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !1434
  call void @Flash_Draw(ptr noundef %112) #7, !dbg !1435
  %113 = call i32 @McFlow_Update() #7, !dbg !1436
  %114 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1437
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 256, !dbg !1438
  store i32 %113, ptr addrspace(271) %115, align 4, !dbg !1439
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !1440
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !1440
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !1440
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1440
  ret void, !dbg !1441
}

; Function Attrs: noimplicitfloat
declare !dbg !1442 dso_local i32 @strcpy(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1445 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1448 dso_local double @Port_pow(double noundef, double noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1452 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1455 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1456 dso_local i32 @McFlow_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_WatchCard() local_unnamed_addr #0 !dbg !1459 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1462
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !1464
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1464
  %4 = add i32 %3, -1, !dbg !1465
  %5 = icmp ult i32 %4, 4, !dbg !1465
  br i1 %5, label %41, label %6, !dbg !1465

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 248, !dbg !1466
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1466
  %9 = and i32 %8, 1, !dbg !1468
  %10 = icmp eq i32 %9, 0, !dbg !1469
  br i1 %10, label %11, label %41, !dbg !1470

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 256, !dbg !1471
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1471
  %14 = icmp eq i32 %13, 0, !dbg !1473
  br i1 %14, label %15, label %41, !dbg !1474

15:                                               ; preds = %11
  %16 = tail call i32 @McFlow_PollCard() #7, !dbg !1475
    #dbg_value(i32 %16, !1461, !DIExpression(), !1476)
  switch i32 %16, label %41 [
    i32 1, label %24
    i32 2, label %17
  ], !dbg !1477

17:                                               ; preds = %15
  %18 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1479
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 248, !dbg !1482
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1482
  %21 = and i32 %20, 8, !dbg !1483
  %22 = icmp eq i32 %21, 0, !dbg !1484
  br i1 %22, label %41, label %23, !dbg !1485

23:                                               ; preds = %17
  tail call void @Progress_ClearTeams() #7, !dbg !1486
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !1488
  br label %36, !dbg !1489

24:                                               ; preds = %15
  %25 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1490
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 248, !dbg !1492
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1492
  %28 = and i32 %27, 8, !dbg !1493
  %29 = icmp eq i32 %28, 0, !dbg !1494
  br i1 %29, label %30, label %41, !dbg !1495

30:                                               ; preds = %24
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 232, !dbg !1496
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1496
  %33 = icmp eq i32 %32, 3, !dbg !1497
  br i1 %33, label %41, label %34, !dbg !1498

34:                                               ; preds = %30
  %35 = or disjoint i32 %27, 8, !dbg !1499
  store i32 %35, ptr addrspace(271) %26, align 4, !dbg !1501
  br label %36, !dbg !1502

36:                                               ; preds = %34, %23
  %37 = phi i32 [ 4, %23 ], [ 1, %34 ]
  %38 = phi i32 [ 9, %23 ], [ 7, %34 ]
  %39 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1503
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 232, !dbg !1503
  store i32 %37, ptr addrspace(271) %40, align 4, !dbg !1503
  tail call void @Dialog_SetLayout(i32 noundef 1) #7, !dbg !1503
  tail call void @McFlow_Start(i32 noundef %38) #7, !dbg !1503
  br label %41, !dbg !1504

41:                                               ; preds = %36, %0, %17, %30, %24, %15, %11, %6
  ret void, !dbg !1504
}

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local i32 @McFlow_PollCard() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ReplayMenu_Input() local_unnamed_addr #0 !dbg !1506 {
  %1 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1507
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 232, !dbg !1509
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1509
  %4 = icmp eq i32 %3, 3, !dbg !1510
  br i1 %4, label %5, label %12, !dbg !1511

5:                                                ; preds = %0
  %6 = tail call i32 @Dialog_IsClosed() #7, !dbg !1512
  %7 = icmp eq i32 %6, 0, !dbg !1513
  %8 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1514
  br i1 %7, label %12, label %9, !dbg !1516

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 232, !dbg !1517
  store i32 0, ptr addrspace(271) %10, align 4, !dbg !1519
  %11 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1514
  br label %12, !dbg !1520

12:                                               ; preds = %9, %5, %0
  %13 = phi ptr addrspace(271) [ %11, %9 ], [ %8, %5 ], [ %1, %0 ], !dbg !1514
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !1521
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1521
  %16 = and i32 %15, 2, !dbg !1522
  %17 = icmp eq i32 %16, 0, !dbg !1523
  br i1 %17, label %124, label %18, !dbg !1524

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 248, !dbg !1525
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1525
  %21 = and i32 %20, 1, !dbg !1527
  %22 = icmp eq i32 %21, 0, !dbg !1528
  br i1 %22, label %23, label %124, !dbg !1529

23:                                               ; preds = %18
  %24 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1530
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 20, !dbg !1532
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1532
  %27 = and i32 %26, 256, !dbg !1533
  %28 = icmp eq i32 %27, 0, !dbg !1534
  br i1 %28, label %29, label %124, !dbg !1535

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 256, !dbg !1536
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1536
  %32 = icmp eq i32 %31, 0, !dbg !1538
  br i1 %32, label %33, label %124, !dbg !1539

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 232, !dbg !1540
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1540
  %36 = icmp eq i32 %35, 0, !dbg !1542
  br i1 %36, label %37, label %124, !dbg !1543

37:                                               ; preds = %33
  %38 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1544
  %39 = and i32 %38, 8, !dbg !1546
  %40 = icmp eq i32 %39, 0, !dbg !1547
  br i1 %40, label %59, label %41, !dbg !1548

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 240, !dbg !1549
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1551
  %44 = add nsw i32 %43, -1, !dbg !1552
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !1553
  %45 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1554
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 240, !dbg !1556
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1557
    #dbg_value(ptr %47, !1558, !DIExpression(), !1564)
    #dbg_value(i32 6, !1563, !DIExpression(), !1564)
  %48 = load i32, ptr %47, align 4, !dbg !1566
  %49 = icmp slt i32 %48, 0, !dbg !1568
  br i1 %49, label %52, label %50, !dbg !1569

50:                                               ; preds = %41
  %51 = icmp samesign ugt i32 %48, 6, !dbg !1570
  br i1 %51, label %52, label %54, !dbg !1572

52:                                               ; preds = %41, %50
  %53 = phi i32 [ 0, %41 ], [ 6, %50 ]
  store i32 %53, ptr %47, align 4, !dbg !1564
  br label %124, !dbg !1573

54:                                               ; preds = %50
  %55 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #7, !dbg !1574
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !1576
  %56 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1577
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 12, !dbg !1578
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1579
  tail call void @Flash_GotoLabel(ptr noundef %58, ptr noundef nonnull @.str.25, i32 noundef 1) #7, !dbg !1580
  br label %124, !dbg !1581

59:                                               ; preds = %37
  %60 = and i32 %38, 4, !dbg !1582
  %61 = icmp eq i32 %60, 0, !dbg !1584
  br i1 %61, label %80, label %62, !dbg !1585

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 240, !dbg !1586
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1588
  %65 = add nsw i32 %64, 1, !dbg !1589
  store i32 %65, ptr addrspace(271) %63, align 4, !dbg !1590
  %66 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1591
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 240, !dbg !1593
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1594
    #dbg_value(ptr %68, !1558, !DIExpression(), !1595)
    #dbg_value(i32 6, !1563, !DIExpression(), !1595)
  %69 = load i32, ptr %68, align 4, !dbg !1597
  %70 = icmp slt i32 %69, 0, !dbg !1598
  br i1 %70, label %73, label %71, !dbg !1599

71:                                               ; preds = %62
  %72 = icmp samesign ugt i32 %69, 6, !dbg !1600
  br i1 %72, label %73, label %75, !dbg !1601

73:                                               ; preds = %62, %71
  %74 = phi i32 [ 0, %62 ], [ 6, %71 ]
  store i32 %74, ptr %68, align 4, !dbg !1595
  br label %124, !dbg !1602

75:                                               ; preds = %71
  %76 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #7, !dbg !1603
  tail call void @ReplayMenu_RefreshSlot() #8, !dbg !1605
  %77 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1606
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 12, !dbg !1607
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !1608
  tail call void @Flash_GotoLabel(ptr noundef %79, ptr noundef nonnull @.str.25, i32 noundef 1) #7, !dbg !1609
  br label %124, !dbg !1610

80:                                               ; preds = %59
  %81 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1611
  %82 = and i32 %81, 512, !dbg !1613
  %83 = icmp eq i32 %82, 0, !dbg !1614
  br i1 %83, label %109, label %84, !dbg !1615

84:                                               ; preds = %80
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1676, !dbg !1616
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1616
  %87 = and i32 %86, 1, !dbg !1619
  %88 = icmp eq i32 %87, 0, !dbg !1620
  br i1 %88, label %94, label %89, !dbg !1621

89:                                               ; preds = %84
  store i32 2, ptr addrspace(271) %34, align 4, !dbg !1622
  tail call void @Dialog_SetLayout(i32 noundef 1) #7, !dbg !1624
  %90 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1625
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 240, !dbg !1626
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !1626
  tail call void @McFlow_SetSlot(i32 noundef %92) #7, !dbg !1627
  tail call void @McFlow_Start(i32 noundef 5) #7, !dbg !1628
  tail call void @ReplayMenu_ConfirmPlate() #8, !dbg !1629
  %93 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1630
  br label %124, !dbg !1631

94:                                               ; preds = %84
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1692, !dbg !1632
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 240, !dbg !1634
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1634
  %98 = getelementptr inbounds %struct.ReplaySlot, ptr addrspace(271) %95, i32 %97, !dbg !1635
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1636
  %100 = and i32 %99, 1, !dbg !1637
  %101 = icmp eq i32 %100, 0, !dbg !1638
  br i1 %101, label %107, label %102, !dbg !1639

102:                                              ; preds = %94
  store i32 2, ptr addrspace(271) %34, align 4, !dbg !1640
  tail call void @Dialog_SetLayout(i32 noundef 1) #7, !dbg !1642
  %103 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1643
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 240, !dbg !1644
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1644
  tail call void @McFlow_SetSlot(i32 noundef %105) #7, !dbg !1645
  tail call void @McFlow_Start(i32 noundef 6) #7, !dbg !1646
  tail call void @ReplayMenu_ConfirmPlate() #8, !dbg !1647
  %106 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1648
  br label %124, !dbg !1649

107:                                              ; preds = %94
  %108 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 7) #7, !dbg !1650
  br label %124

109:                                              ; preds = %80
  %110 = and i32 %81, 1024, !dbg !1652
  %111 = icmp eq i32 %110, 0, !dbg !1654
  br i1 %111, label %124, label %112, !dbg !1655

112:                                              ; preds = %109
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1676, !dbg !1656
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !1656
  %115 = and i32 %114, 1, !dbg !1659
  %116 = icmp eq i32 %115, 0, !dbg !1660
  br i1 %116, label %118, label %117, !dbg !1661

117:                                              ; preds = %112
  store i32 3, ptr addrspace(271) %34, align 4, !dbg !1662
  tail call void @Dialog_SetLayout(i32 noundef 1) #7, !dbg !1664
  tail call void @McFlow_Start(i32 noundef 8) #7, !dbg !1665
  br label %122, !dbg !1666

118:                                              ; preds = %112
  %119 = or disjoint i32 %20, 1, !dbg !1667
  store i32 %119, ptr addrspace(271) %19, align 4, !dbg !1669
  %120 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1670
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 224, !dbg !1671
  store i32 0, ptr addrspace(271) %121, align 4, !dbg !1672
  br label %122

122:                                              ; preds = %118, %117
  %123 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #7, !dbg !1673
  br label %124, !dbg !1674

124:                                              ; preds = %73, %52, %75, %109, %122, %89, %107, %102, %54, %33, %29, %23, %18, %12
  ret void, !dbg !1675
}

; Function Attrs: noimplicitfloat
declare !dbg !1676 dso_local i32 @Dialog_IsClosed() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1677 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1680 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1683 dso_local void @McFlow_SetSlot(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ReplayMenu_CheckLeave(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !1684 {
    #dbg_value(ptr %0, !1686, !DIExpression(), !1687)
  %2 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1688
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 248, !dbg !1690
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1690
  %5 = and i32 %4, 1, !dbg !1691
  %6 = icmp eq i32 %5, 0, !dbg !1692
  br i1 %6, label %39, label %7, !dbg !1693

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 232, !dbg !1694
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1694
  %10 = icmp eq i32 %9, 3, !dbg !1695
  br i1 %10, label %39, label %11, !dbg !1696

11:                                               ; preds = %7
  %12 = and i32 %4, 2, !dbg !1697
  %13 = icmp eq i32 %12, 0, !dbg !1700
  br i1 %13, label %14, label %20, !dbg !1701

14:                                               ; preds = %11
  %15 = or disjoint i32 %4, 2, !dbg !1702
  store i32 %15, ptr addrspace(271) %3, align 4, !dbg !1704
  %16 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1705
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 12, !dbg !1706
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1707
  tail call void @Flash_GotoLabel(ptr noundef %18, ptr noundef nonnull @.str.26, i32 noundef 1) #7, !dbg !1708
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !1709
  %19 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1710
  br label %20, !dbg !1712

20:                                               ; preds = %14, %11
  %21 = phi ptr addrspace(271) [ %19, %14 ], [ %2, %11 ], !dbg !1710
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 244, !dbg !1713
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1714
  %24 = add nsw i32 %23, -1, !dbg !1715
  store i32 %24, ptr addrspace(271) %22, align 4, !dbg !1716
  %25 = icmp eq i32 %24, 0, !dbg !1717
  br i1 %25, label %26, label %35, !dbg !1718

26:                                               ; preds = %20
  %27 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1719
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 224, !dbg !1721
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1722
  store i32 %29, ptr %0, align 4, !dbg !1723
  %30 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1724
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 240, !dbg !1725
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1726
  %33 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1727
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1688, !dbg !1728
  store i32 %32, ptr addrspace(271) %34, align 4, !dbg !1729
  br label %39, !dbg !1730

35:                                               ; preds = %20
  %36 = tail call i32 @ColorFade_IsFadingOut() #7, !dbg !1731
  %37 = icmp eq i32 %36, 0, !dbg !1733
  br i1 %37, label %39, label %38, !dbg !1734

38:                                               ; preds = %35
  tail call void @Bgm_FadeOutStep() #7, !dbg !1735
  br label %39, !dbg !1737

39:                                               ; preds = %1, %7, %38, %35, %26
  %40 = phi i32 [ 1, %26 ], [ 0, %35 ], [ 0, %38 ], [ 0, %7 ], [ 0, %1 ], !dbg !1687
  ret i32 %40, !dbg !1738
}

; Function Attrs: noimplicitfloat
declare !dbg !1739 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1742 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1743 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @ReplayMenu_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !1744 {
  %2 = alloca i32, align 4, !DIAssignID !1748
    #dbg_assign(i1 poison, !1747, !DIExpression(), !1748, ptr %2, !DIExpression(), !1749)
    #dbg_value(i32 %0, !1746, !DIExpression(), !1749)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1750
  tail call void @ReplayMenu_Init(i32 noundef %0) #8, !dbg !1751
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !1752
  tail call void @Gfx_BeginFrame() #7, !dbg !1753
  tail call void @Pad_Update() #7, !dbg !1755
  tail call void @ColorFade_Update() #7, !dbg !1756
  tail call void @Snd_Update() #7, !dbg !1757
  tail call void @ReplayMenu_Update() #8, !dbg !1758
  tail call void @ReplayMenu_Draw() #8, !dbg !1759
  tail call void @ColorFade_Draw() #7, !dbg !1760
  tail call void @Gfx_EndFrame(i32 noundef 1) #7, !dbg !1761
  tail call void @Dma_Flush() #7, !dbg !1762
  tail call void @File_Stub264D90() #7, !dbg !1763
  %3 = call i32 @ReplayMenu_CheckLeave(ptr noundef nonnull %2) #8, !dbg !1764
  %4 = icmp eq i32 %3, 0, !dbg !1766
  br i1 %4, label %5, label %8, !dbg !1767

5:                                                ; preds = %1, %5
  tail call void @ReplayMenu_Input() #8, !dbg !1768
  tail call void @ReplayMenu_WatchCard() #8, !dbg !1769
  tail call void @Gfx_BeginFrame() #7, !dbg !1753
  tail call void @Pad_Update() #7, !dbg !1755
  tail call void @ColorFade_Update() #7, !dbg !1756
  tail call void @Snd_Update() #7, !dbg !1757
  tail call void @ReplayMenu_Update() #8, !dbg !1758
  tail call void @ReplayMenu_Draw() #8, !dbg !1759
  tail call void @ColorFade_Draw() #7, !dbg !1760
  tail call void @Gfx_EndFrame(i32 noundef 1) #7, !dbg !1761
  tail call void @Dma_Flush() #7, !dbg !1762
  tail call void @File_Stub264D90() #7, !dbg !1763
  %6 = call i32 @ReplayMenu_CheckLeave(ptr noundef nonnull %2) #8, !dbg !1764
  %7 = icmp eq i32 %6, 0, !dbg !1770
  br i1 %7, label %5, label %8, !dbg !1771, !llvm.loop !1772

8:                                                ; preds = %5, %1
  tail call void @Dialog_Term() #7, !dbg !1775
  tail call void @McFlow_Term() #7, !dbg !1777
    #dbg_value(i32 poison, !1173, !DIExpression(), !1778)
  %9 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1779
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1780
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1781
  tail call void @Flash_Destroy(ptr noundef %11) #7, !dbg !1782
  %12 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1783
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !1784
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1784
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1785
  br i1 %15, label %21, label %16, !dbg !1786

16:                                               ; preds = %8
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1787
  tail call void @Heap_Free(ptr noundef %17) #7, !dbg !1788
  %18 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1789
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !1790
  store ptr addrspace(271) null, ptr addrspace(271) %19, align 4, !dbg !1791
  %20 = load ptr addrspace(271), ptr @gReplayMenu, align 4, !dbg !1792
  br label %21, !dbg !1793

21:                                               ; preds = %16, %8
  %22 = phi ptr addrspace(271) [ %20, %16 ], [ %12, %8 ], !dbg !1792
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !1794
  br i1 %23, label %26, label %24, !dbg !1795

24:                                               ; preds = %21
  %25 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1796
  tail call void @Heap_Free(ptr noundef %25) #7, !dbg !1797
  store ptr addrspace(271) null, ptr @gReplayMenu, align 4, !dbg !1798
  br label %26, !dbg !1799

26:                                               ; preds = %21, %24
  tail call void @Dma_ResetBuffers() #7, !dbg !1800
  %27 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1801
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1676, !dbg !1803
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1803
  %30 = and i32 %29, 1, !dbg !1804
  %31 = icmp eq i32 %30, 0, !dbg !1805
  br i1 %31, label %34, label %32, !dbg !1806

32:                                               ; preds = %26
  %33 = and i32 %29, -2, !dbg !1807
  store i32 %33, ptr addrspace(271) %28, align 4, !dbg !1809
  br label %34, !dbg !1810

34:                                               ; preds = %32, %26
  %35 = load i32, ptr %2, align 4, !dbg !1811
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1812
  ret i32 %35, !dbg !1813
}

; Function Attrs: noimplicitfloat
declare !dbg !1814 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1815 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1816 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1818 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1819 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1820 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1821 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1822 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1823 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1824 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1825 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!219, !220, !221, !222, !223, !224, !225}
!llvm.ident = !{!226}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gReplayMenu", scope: !2, file: !66, line: 5, type: !174, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !63, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_za_d.c", directory: "/src")
!4 = !{!5, !49, !59, !60, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "ZaProgress", file: !7, line: 176, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_za.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ZaProgress", file: !7, line: 162, size: 16000, elements: !9)
!9 = !{!10, !14, !15, !20, !21, !22, !28, !29, !33, !34, !35, !36, !37}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 163, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !8, file: !7, line: 164, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !8, file: !7, line: 165, baseType: !16, size: 96, offset: 64)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 96, elements: !18)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!18 = !{!19}
!19 = !DISubrange(count: 3)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !8, file: !7, line: 166, baseType: !11, size: 32, offset: 160)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !8, file: !7, line: 167, baseType: !11, size: 32, offset: 192)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !8, file: !7, line: 168, baseType: !23, size: 12352, offset: 224)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 12352, elements: !26)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !25)
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !{!27}
!27 = !DISubrange(count: 1544)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "battleType", scope: !8, file: !7, line: 169, baseType: !11, size: 32, offset: 12576)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk628", scope: !8, file: !7, line: 170, baseType: !30, size: 800, offset: 12608)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 800, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 100)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "replayFlags", scope: !8, file: !7, line: 171, baseType: !11, size: 32, offset: 13408)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "dcVisits", scope: !8, file: !7, line: 172, baseType: !11, size: 32, offset: 13440)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "dcCursor", scope: !8, file: !7, line: 173, baseType: !11, size: 32, offset: 13472)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "replayCursor", scope: !8, file: !7, line: 174, baseType: !11, size: 32, offset: 13504)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "replay", scope: !8, file: !7, line: 175, baseType: !38, size: 2464, offset: 13536)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 2464, elements: !47)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "ReplaySlot", file: !7, line: 159, baseType: !40)
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ReplaySlot", file: !7, line: 156, size: 352, elements: !41)
!41 = !{!42, !43}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !40, file: !7, line: 157, baseType: !11, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !40, file: !7, line: 158, baseType: !44, size: 320, offset: 32)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 320, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 10)
!47 = !{!48}
!48 = !DISubrange(count: 7)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !51, line: 50, baseType: !52)
!51 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !51, line: 47, size: 160, elements: !53)
!53 = !{!54, !58}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !52, file: !51, line: 48, baseType: !55, size: 128)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 4)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !52, file: !51, line: 49, baseType: !59, size: 32, offset: 128)
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !61, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !62)
!62 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!63 = !{!0, !64, !71, !76, !81, !86, !91, !96, !101, !106, !111, !116, !121, !126, !131, !136, !138, !143, !148, !150, !152, !157, !159, !164, !166, !168, !170, !172}
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !66, line: 32, type: !67, isLocal: true, isDefinition: true)
!66 = !DIFile(filename: "src/menu/menu_za_d.c", directory: "/src")
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 88, elements: !69)
!68 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!69 = !{!70}
!70 = !DISubrange(count: 11)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(scope: null, file: !66, line: 50, type: !73, isLocal: true, isDefinition: true)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 136, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 17)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(scope: null, file: !66, line: 61, type: !78, isLocal: true, isDefinition: true)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 152, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 19)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !66, line: 62, type: !83, isLocal: true, isDefinition: true)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 48, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 6)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !66, line: 71, type: !88, isLocal: true, isDefinition: true)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 96, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 12)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !66, line: 73, type: !93, isLocal: true, isDefinition: true)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 104, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 13)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !66, line: 110, type: !98, isLocal: true, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 144, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 18)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !66, line: 115, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 120, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 15)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !66, line: 117, type: !108, isLocal: true, isDefinition: true)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 112, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 14)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !66, line: 255, type: !113, isLocal: true, isDefinition: true)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 448, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 56)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !66, line: 257, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 432, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 54)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !66, line: 265, type: !123, isLocal: true, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 456, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 57)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !66, line: 280, type: !128, isLocal: true, isDefinition: true)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 488, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 61)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !66, line: 288, type: !133, isLocal: true, isDefinition: true)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 504, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 63)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !66, line: 290, type: !118, isLocal: true, isDefinition: true)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(scope: null, file: !66, line: 295, type: !140, isLocal: true, isDefinition: true)
!140 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 440, elements: !141)
!141 = !{!142}
!142 = !DISubrange(count: 55)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(scope: null, file: !66, line: 297, type: !145, isLocal: true, isDefinition: true)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 472, elements: !146)
!146 = !{!147}
!147 = !DISubrange(count: 59)
!148 = !DIGlobalVariableExpression(var: !149, expr: !DIExpression())
!149 = distinct !DIGlobalVariable(scope: null, file: !66, line: 298, type: !133, isLocal: true, isDefinition: true)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !66, line: 389, type: !103, isLocal: true, isDefinition: true)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !66, line: 389, type: !154, isLocal: true, isDefinition: true)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 160, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 20)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !66, line: 391, type: !73, isLocal: true, isDefinition: true)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(scope: null, file: !66, line: 391, type: !161, isLocal: true, isDefinition: true)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 176, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 22)
!164 = !DIGlobalVariableExpression(var: !165, expr: !DIExpression())
!165 = distinct !DIGlobalVariable(scope: null, file: !66, line: 408, type: !103, isLocal: true, isDefinition: true)
!166 = !DIGlobalVariableExpression(var: !167, expr: !DIExpression())
!167 = distinct !DIGlobalVariable(scope: null, file: !66, line: 417, type: !73, isLocal: true, isDefinition: true)
!168 = !DIGlobalVariableExpression(var: !169, expr: !DIExpression())
!169 = distinct !DIGlobalVariable(scope: null, file: !66, line: 419, type: !98, isLocal: true, isDefinition: true)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !66, line: 511, type: !93, isLocal: true, isDefinition: true)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !66, line: 558, type: !88, isLocal: true, isDefinition: true)
!174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !175, size: 32)
!175 = !DIDerivedType(tag: DW_TAG_typedef, name: "ReplayMenu", file: !7, line: 203, baseType: !176)
!176 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ReplayMenu", file: !7, line: 183, size: 2080, elements: !177)
!177 = !{!178, !179, !180, !181, !196, !197, !199, !204, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218}
!178 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !176, file: !7, line: 184, baseType: !17, size: 32)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !176, file: !7, line: 185, baseType: !60, size: 32, offset: 32)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "chips", scope: !176, file: !7, line: 186, baseType: !60, size: 32, offset: 64)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !176, file: !7, line: 187, baseType: !182, size: 352, offset: 96)
!182 = !DICompositeType(tag: DW_TAG_array_type, baseType: !183, size: 352, elements: !194)
!183 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !51, line: 27, baseType: !184)
!184 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !51, line: 20, size: 352, elements: !185)
!185 = !{!186, !187, !189, !190, !191, !192}
!186 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !184, file: !51, line: 21, baseType: !59, size: 32)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !184, file: !51, line: 22, baseType: !188, size: 32, offset: 32)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !184, file: !51, line: 23, baseType: !61, size: 32, offset: 64)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !184, file: !51, line: 24, baseType: !61, size: 32, offset: 96)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !184, file: !51, line: 25, baseType: !61, size: 32, offset: 128)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !184, file: !51, line: 26, baseType: !193, size: 192, offset: 160)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 192, elements: !84)
!194 = !{!195}
!195 = !DISubrange(count: 1)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !176, file: !7, line: 188, baseType: !49, size: 32, offset: 448)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !176, file: !7, line: 189, baseType: !198, size: 640, offset: 480)
!198 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 640, elements: !155)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "chip", scope: !176, file: !7, line: 190, baseType: !200, size: 320, offset: 1120)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 320, elements: !201)
!201 = !{!202, !203}
!202 = !DISubrange(count: 2)
!203 = !DISubrange(count: 5)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !176, file: !7, line: 191, baseType: !205, size: 288, offset: 1440)
!205 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 288, elements: !206)
!206 = !{!207}
!207 = !DISubrange(count: 9)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "font", scope: !176, file: !7, line: 192, baseType: !17, size: 32, offset: 1728)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC", scope: !176, file: !7, line: 193, baseType: !11, size: 32, offset: 1760)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !176, file: !7, line: 194, baseType: !11, size: 32, offset: 1792)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unkE4", scope: !176, file: !7, line: 195, baseType: !11, size: 32, offset: 1824)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "busy", scope: !176, file: !7, line: 196, baseType: !11, size: 32, offset: 1856)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unkEC", scope: !176, file: !7, line: 197, baseType: !11, size: 32, offset: 1888)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !176, file: !7, line: 198, baseType: !11, size: 32, offset: 1920)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !176, file: !7, line: 199, baseType: !11, size: 32, offset: 1952)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !176, file: !7, line: 200, baseType: !11, size: 32, offset: 1984)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "unkFC", scope: !176, file: !7, line: 201, baseType: !11, size: 32, offset: 2016)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "mcState", scope: !176, file: !7, line: 202, baseType: !11, size: 32, offset: 2048)
!219 = !{i32 7, !"Dwarf Version", i32 4}
!220 = !{i32 2, !"Debug Info Version", i32 3}
!221 = !{i32 1, !"wchar_size", i32 2}
!222 = !{i32 8, !"PIC Level", i32 2}
!223 = !{i32 7, !"uwtable", i32 2}
!224 = !{i32 1, !"MaxTLSAlign", i32 65536}
!225 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!226 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!227 = distinct !DISubprogram(name: "ReplayMenu_PlayNoData", scope: !66, file: !66, line: 29, type: !228, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !231, keyInstructions: true)
!228 = !DISubroutineType(types: !229)
!229 = !{null, !230}
!230 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!231 = !{!232, !233}
!232 = !DILocalVariable(name: "label", arg: 1, scope: !227, file: !66, line: 29, type: !230)
!233 = !DILocalVariable(name: "ref", scope: !227, file: !66, line: 30, type: !234)
!234 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !51, line: 35, baseType: !235)
!235 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !51, line: 32, size: 64, elements: !236)
!236 = !{!237, !238}
!237 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !235, file: !51, line: 33, baseType: !11, size: 32)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !235, file: !51, line: 34, baseType: !11, size: 32, offset: 32)
!239 = distinct !DIAssignID()
!240 = !DILocation(line: 0, scope: !227)
!241 = !DILocation(line: 30, column: 5, scope: !227)
!242 = !DILocation(line: 32, column: 22, scope: !227)
!243 = !DILocation(line: 32, column: 35, scope: !227)
!244 = !DILocation(line: 32, column: 21, scope: !227)
!245 = !DILocation(line: 32, column: 5, scope: !227)
!246 = !DILocation(line: 33, column: 26, scope: !227)
!247 = !DILocation(line: 33, column: 39, scope: !227)
!248 = !DILocation(line: 33, column: 25, scope: !227)
!249 = !DILocation(line: 33, column: 5, scope: !227)
!250 = !DILocation(line: 34, column: 1, scope: !227)
!251 = !DILocation(line: 34, column: 1, scope: !227, atomGroup: 1, atomRank: 1)
!252 = !DISubprogram(name: "Flash_FindLabel", scope: !51, file: !51, line: 105, type: !253, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!253 = !DISubroutineType(types: !254)
!254 = !{null, !255, !230, !230, !256}
!255 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 64)
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !234, size: 64)
!257 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !51, file: !51, line: 106, type: !258, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!258 = !DISubroutineType(types: !259)
!259 = !{null, !255, !256, !230}
!260 = distinct !DISubprogram(name: "ReplayMenu_DrawChips", scope: !66, file: !66, line: 37, type: !261, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !263, keyInstructions: true)
!261 = !DISubroutineType(types: !262)
!262 = !{null}
!263 = !{!264, !265, !269, !270, !271, !276, !277}
!264 = !DILocalVariable(name: "ref", scope: !260, file: !66, line: 38, type: !234)
!265 = !DILocalVariable(name: "name", scope: !260, file: !66, line: 39, type: !266)
!266 = !DICompositeType(tag: DW_TAG_array_type, baseType: !68, size: 2048, elements: !267)
!267 = !{!268}
!268 = !DISubrange(count: 256)
!269 = !DILocalVariable(name: "team", scope: !260, file: !66, line: 40, type: !11)
!270 = !DILocalVariable(name: "i", scope: !260, file: !66, line: 41, type: !11)
!271 = !DILocalVariable(name: "chara", scope: !272, file: !66, line: 45, type: !11)
!272 = distinct !DILexicalBlock(scope: !273, file: !66, line: 44, column: 33)
!273 = distinct !DILexicalBlock(scope: !274, file: !66, line: 44, column: 9)
!274 = distinct !DILexicalBlock(scope: !275, file: !66, line: 43, column: 38)
!275 = distinct !DILexicalBlock(scope: !260, file: !66, line: 43, column: 5)
!276 = !DILocalVariable(name: "res", scope: !272, file: !66, line: 46, type: !49)
!277 = !DILocalVariable(name: "slot", scope: !272, file: !66, line: 47, type: !11)
!278 = distinct !DIAssignID()
!279 = !DILocation(line: 0, scope: !260)
!280 = distinct !DIAssignID()
!281 = !DILocation(line: 38, column: 5, scope: !260)
!282 = !DILocation(line: 39, column: 5, scope: !260)
!283 = !DILocation(line: 44, column: 9, scope: !274, atomGroup: 56, atomRank: 1)
!284 = !DILocation(line: 45, column: 56, scope: !272)
!285 = !DILocation(line: 45, column: 75, scope: !272)
!286 = !DILocation(line: 45, column: 88, scope: !272)
!287 = !DILocation(line: 45, column: 25, scope: !272)
!288 = !DILocation(line: 45, column: 96, scope: !272)
!289 = !DILocation(line: 45, column: 25, scope: !272, atomGroup: 7, atomRank: 2)
!290 = !DILocation(line: 0, scope: !272)
!291 = !DILocation(line: 46, column: 108, scope: !272)
!292 = !DILocation(line: 46, column: 119, scope: !272)
!293 = !DILocation(line: 46, column: 182, scope: !272)
!294 = !DILocation(line: 46, column: 115, scope: !272, atomGroup: 8, atomRank: 2)
!295 = !DILocation(line: 49, column: 47, scope: !272)
!296 = !DILocation(line: 49, column: 47, scope: !272, atomGroup: 10, atomRank: 2)
!297 = !DILocation(line: 49, column: 26, scope: !272)
!298 = !DILocation(line: 49, column: 13, scope: !272)
!299 = !DILocation(line: 49, column: 40, scope: !272, atomGroup: 10, atomRank: 1)
!300 = !DILocation(line: 50, column: 13, scope: !272)
!301 = !DILocation(line: 51, column: 30, scope: !272)
!302 = !DILocation(line: 51, column: 43, scope: !272)
!303 = !DILocation(line: 51, column: 29, scope: !272)
!304 = !DILocation(line: 51, column: 13, scope: !272)
!305 = !DILocation(line: 52, column: 31, scope: !272)
!306 = !DILocation(line: 52, column: 44, scope: !272)
!307 = !DILocation(line: 52, column: 30, scope: !272)
!308 = !DILocation(line: 52, column: 91, scope: !272)
!309 = !DILocation(line: 52, column: 103, scope: !272)
!310 = !DILocation(line: 52, column: 123, scope: !272)
!311 = !DILocation(line: 52, column: 60, scope: !272)
!312 = !DILocation(line: 52, column: 131, scope: !272)
!313 = !DILocation(line: 52, column: 137, scope: !272)
!314 = !DILocation(line: 52, column: 13, scope: !272)
!315 = !DILocation(line: 44, column: 29, scope: !273, atomGroup: 11, atomRank: 2)
!316 = !DILocation(line: 44, column: 23, scope: !273, atomGroup: 5, atomRank: 1)
!317 = !DILocation(line: 44, column: 9, scope: !274, atomGroup: 6, atomRank: 1)
!318 = distinct !{!318, !319, !320}
!319 = !DILocation(line: 44, column: 9, scope: !274)
!320 = !DILocation(line: 53, column: 9, scope: !274)
!321 = !DILocation(line: 45, column: 111, scope: !272)
!322 = !DILocation(line: 45, column: 25, scope: !272, atomGroup: 60, atomRank: 2)
!323 = !DILocation(line: 46, column: 115, scope: !272, atomGroup: 61, atomRank: 2)
!324 = !DILocation(line: 49, column: 47, scope: !272, atomGroup: 62, atomRank: 2)
!325 = !DILocation(line: 49, column: 40, scope: !272, atomGroup: 62, atomRank: 1)
!326 = !DILocation(line: 44, column: 29, scope: !273, atomGroup: 63, atomRank: 2)
!327 = !DILocation(line: 44, column: 23, scope: !273, atomGroup: 64, atomRank: 1)
!328 = !DILocation(line: 44, column: 9, scope: !274, atomGroup: 65, atomRank: 1)
!329 = !DILocation(line: 55, column: 1, scope: !260)
!330 = !DILocation(line: 55, column: 1, scope: !260, atomGroup: 15, atomRank: 1)
!331 = !DISubprogram(name: "sprintf", scope: !51, file: !51, line: 87, type: !332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!332 = !DISubroutineType(types: !333)
!333 = !{!11, !230, !334, null}
!334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !335, size: 64)
!335 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !68)
!336 = !DISubprogram(name: "Flash_ClipSetTex", scope: !51, file: !51, line: 109, type: !337, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!337 = !DISubroutineType(types: !338)
!338 = !{null, !255, !256, !11}
!339 = distinct !DISubprogram(name: "ReplayMenu_ConfirmPlate", scope: !66, file: !66, line: 58, type: !261, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !340, keyInstructions: true)
!340 = !{!341}
!341 = !DILocalVariable(name: "ref", scope: !339, file: !66, line: 59, type: !234)
!342 = distinct !DIAssignID()
!343 = !DILocation(line: 0, scope: !339)
!344 = !DILocation(line: 59, column: 5, scope: !339)
!345 = !DILocation(line: 61, column: 22, scope: !339)
!346 = !DILocation(line: 61, column: 35, scope: !339)
!347 = !DILocation(line: 61, column: 21, scope: !339)
!348 = !DILocation(line: 61, column: 5, scope: !339)
!349 = !DILocation(line: 62, column: 26, scope: !339)
!350 = !DILocation(line: 62, column: 39, scope: !339)
!351 = !DILocation(line: 62, column: 25, scope: !339)
!352 = !DILocation(line: 62, column: 5, scope: !339)
!353 = !DILocation(line: 63, column: 1, scope: !339)
!354 = !DILocation(line: 63, column: 1, scope: !339, atomGroup: 1, atomRank: 1)
!355 = distinct !DISubprogram(name: "ReplayMenu_LightPlate", scope: !66, file: !66, line: 66, type: !356, scopeLine: 66, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !358, keyInstructions: true)
!356 = !DISubroutineType(types: !357)
!357 = !{null, !11}
!358 = !{!359, !360}
!359 = !DILocalVariable(name: "on", arg: 1, scope: !355, file: !66, line: 66, type: !11)
!360 = !DILocalVariable(name: "ref", scope: !355, file: !66, line: 67, type: !234)
!361 = distinct !DIAssignID()
!362 = !DILocation(line: 0, scope: !355)
!363 = !DILocation(line: 67, column: 5, scope: !355)
!364 = !DILocation(line: 69, column: 22, scope: !355)
!365 = !DILocation(line: 69, column: 35, scope: !355)
!366 = !DILocation(line: 69, column: 21, scope: !355)
!367 = !DILocation(line: 69, column: 5, scope: !355)
!368 = !DILocation(line: 70, column: 9, scope: !369, atomGroup: 1, atomRank: 2)
!369 = distinct !DILexicalBlock(scope: !355, file: !66, line: 70, column: 9)
!370 = !DILocation(line: 0, scope: !369)
!371 = !DILocation(line: 75, column: 1, scope: !355)
!372 = !DILocation(line: 75, column: 1, scope: !355, atomGroup: 2, atomRank: 1)
!373 = distinct !DISubprogram(name: "ReplayMenu_SetPlayable", scope: !66, file: !66, line: 78, type: !356, scopeLine: 78, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !374, keyInstructions: true)
!374 = !{!375, !376}
!375 = !DILocalVariable(name: "on", arg: 1, scope: !373, file: !66, line: 78, type: !11)
!376 = !DILocalVariable(name: "ref", scope: !373, file: !66, line: 79, type: !234)
!377 = distinct !DIAssignID()
!378 = !DILocation(line: 0, scope: !373)
!379 = !DILocation(line: 79, column: 5, scope: !373)
!380 = !DILocation(line: 81, column: 22, scope: !373)
!381 = !DILocation(line: 81, column: 35, scope: !373)
!382 = !DILocation(line: 81, column: 21, scope: !373)
!383 = !DILocation(line: 81, column: 5, scope: !373)
!384 = !DILocation(line: 82, column: 9, scope: !385, atomGroup: 1, atomRank: 2)
!385 = distinct !DILexicalBlock(scope: !373, file: !66, line: 82, column: 9)
!386 = !DILocation(line: 0, scope: !385)
!387 = !DILocation(line: 82, column: 9, scope: !385, atomGroup: 1, atomRank: 1)
!388 = !DILocation(line: 83, column: 28, scope: !389, atomGroup: 2, atomRank: 2)
!389 = distinct !DILexicalBlock(scope: !385, file: !66, line: 82, column: 13)
!390 = !DILocation(line: 83, column: 28, scope: !389, atomGroup: 2, atomRank: 1)
!391 = !DILocation(line: 84, column: 46, scope: !392)
!392 = distinct !DILexicalBlock(scope: !389, file: !66, line: 84, column: 13)
!393 = !DILocation(line: 84, column: 58, scope: !392)
!394 = !DILocation(line: 84, column: 70, scope: !392)
!395 = !DILocation(line: 84, column: 70, scope: !392, atomGroup: 3, atomRank: 2)
!396 = !DILocation(line: 84, column: 13, scope: !392, atomGroup: 3, atomRank: 1)
!397 = !DILocation(line: 88, column: 32, scope: !398)
!398 = distinct !DILexicalBlock(scope: !399, file: !66, line: 88, column: 13)
!399 = distinct !DILexicalBlock(scope: !385, file: !66, line: 87, column: 12)
!400 = !DILocation(line: 88, column: 32, scope: !398, atomGroup: 4, atomRank: 2)
!401 = !DILocation(line: 88, column: 32, scope: !398, atomGroup: 4, atomRank: 1)
!402 = !DILocation(line: 89, column: 32, scope: !403, atomGroup: 5, atomRank: 2)
!403 = distinct !DILexicalBlock(scope: !398, file: !66, line: 88, column: 40)
!404 = !DILocation(line: 89, column: 32, scope: !403, atomGroup: 5, atomRank: 1)
!405 = !DILocation(line: 90, column: 9, scope: !403)
!406 = !DILocation(line: 91, column: 46, scope: !407)
!407 = distinct !DILexicalBlock(scope: !399, file: !66, line: 91, column: 13)
!408 = !DILocation(line: 91, column: 58, scope: !407)
!409 = !DILocation(line: 91, column: 70, scope: !407)
!410 = !DILocation(line: 91, column: 70, scope: !407, atomGroup: 6, atomRank: 2)
!411 = !DILocation(line: 91, column: 13, scope: !407, atomGroup: 6, atomRank: 1)
!412 = !DILocation(line: 95, column: 1, scope: !373)
!413 = !DILocation(line: 95, column: 1, scope: !373, atomGroup: 7, atomRank: 1)
!414 = distinct !DISubprogram(name: "ReplayMenu_RefreshSlot", scope: !66, file: !66, line: 106, type: !261, scopeLine: 106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !415, keyInstructions: true)
!415 = !{!416}
!416 = !DILocalVariable(name: "has", scope: !414, file: !66, line: 107, type: !11)
!417 = distinct !DIAssignID()
!418 = distinct !DIAssignID()
!419 = distinct !DIAssignID()
!420 = distinct !DIAssignID()
!421 = !DILocation(line: 107, column: 34, scope: !414)
!422 = !DILocation(line: 107, column: 47, scope: !414)
!423 = !DILocalVariable(name: "slot", arg: 1, scope: !424, file: !66, line: 98, type: !11)
!424 = distinct !DISubprogram(name: "ReplayMenu_HasData", scope: !66, file: !66, line: 98, type: !425, scopeLine: 98, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !427, keyInstructions: true)
!425 = !DISubroutineType(types: !426)
!426 = !{!11, !11}
!427 = !{!423}
!428 = !DILocation(line: 0, scope: !424, inlinedAt: !429)
!429 = distinct !DILocation(line: 107, column: 15, scope: !414)
!430 = !DILocation(line: 99, column: 40, scope: !431, inlinedAt: !429)
!431 = distinct !DILexicalBlock(scope: !424, file: !66, line: 99, column: 9)
!432 = !DILocation(line: 99, column: 52, scope: !431, inlinedAt: !429)
!433 = !DILocation(line: 99, column: 9, scope: !431, inlinedAt: !429)
!434 = !DILocation(line: 99, column: 65, scope: !431, inlinedAt: !429)
!435 = !DILocation(line: 99, column: 71, scope: !431, inlinedAt: !429)
!436 = !DILocation(line: 0, scope: !414)
!437 = !DILocation(line: 109, column: 24, scope: !438)
!438 = distinct !DILexicalBlock(scope: !414, file: !66, line: 109, column: 9)
!439 = !DILocation(line: 109, column: 30, scope: !438)
!440 = !DILocation(line: 109, column: 30, scope: !438, atomGroup: 2, atomRank: 2)
!441 = !DILocation(line: 109, column: 38, scope: !438, atomGroup: 2, atomRank: 1)
!442 = !DILocation(line: 0, scope: !227, inlinedAt: !443)
!443 = distinct !DILocation(line: 110, column: 9, scope: !444)
!444 = distinct !DILexicalBlock(scope: !438, file: !66, line: 109, column: 47)
!445 = !DILocation(line: 30, column: 5, scope: !227, inlinedAt: !443)
!446 = !DILocation(line: 32, column: 35, scope: !227, inlinedAt: !443)
!447 = !DILocation(line: 32, column: 21, scope: !227, inlinedAt: !443)
!448 = !DILocation(line: 32, column: 5, scope: !227, inlinedAt: !443)
!449 = !DILocation(line: 33, column: 26, scope: !227, inlinedAt: !443)
!450 = !DILocation(line: 33, column: 39, scope: !227, inlinedAt: !443)
!451 = !DILocation(line: 33, column: 25, scope: !227, inlinedAt: !443)
!452 = !DILocation(line: 33, column: 5, scope: !227, inlinedAt: !443)
!453 = !DILocation(line: 34, column: 1, scope: !227, inlinedAt: !443)
!454 = !DILocation(line: 111, column: 9, scope: !444, atomGroup: 4, atomRank: 1)
!455 = !DILocation(line: 112, column: 44, scope: !456, atomGroup: 5, atomRank: 1)
!456 = distinct !DILexicalBlock(scope: !438, file: !66, line: 112, column: 16)
!457 = !DILocation(line: 114, column: 37, scope: !458, atomGroup: 8, atomRank: 2)
!458 = distinct !DILexicalBlock(scope: !456, file: !66, line: 114, column: 16)
!459 = !DILocation(line: 114, column: 45, scope: !458, atomGroup: 8, atomRank: 1)
!460 = !DILocation(line: 0, scope: !227, inlinedAt: !461)
!461 = distinct !DILocation(line: 115, column: 9, scope: !462)
!462 = distinct !DILexicalBlock(scope: !458, file: !66, line: 114, column: 53)
!463 = !DILocation(line: 30, column: 5, scope: !227, inlinedAt: !461)
!464 = !DILocation(line: 32, column: 35, scope: !227, inlinedAt: !461)
!465 = !DILocation(line: 32, column: 21, scope: !227, inlinedAt: !461)
!466 = !DILocation(line: 32, column: 5, scope: !227, inlinedAt: !461)
!467 = !DILocation(line: 33, column: 26, scope: !227, inlinedAt: !461)
!468 = !DILocation(line: 33, column: 39, scope: !227, inlinedAt: !461)
!469 = !DILocation(line: 33, column: 25, scope: !227, inlinedAt: !461)
!470 = !DILocation(line: 33, column: 5, scope: !227, inlinedAt: !461)
!471 = !DILocation(line: 34, column: 1, scope: !227, inlinedAt: !461)
!472 = !DILocation(line: 116, column: 5, scope: !462)
!473 = !DILocation(line: 116, column: 44, scope: !474, atomGroup: 10, atomRank: 1)
!474 = distinct !DILexicalBlock(scope: !458, file: !66, line: 116, column: 16)
!475 = !DILocation(line: 0, scope: !227, inlinedAt: !476)
!476 = distinct !DILocation(line: 117, column: 9, scope: !477)
!477 = distinct !DILexicalBlock(scope: !474, file: !66, line: 116, column: 53)
!478 = !DILocation(line: 30, column: 5, scope: !227, inlinedAt: !476)
!479 = !DILocation(line: 32, column: 35, scope: !227, inlinedAt: !476)
!480 = !DILocation(line: 32, column: 21, scope: !227, inlinedAt: !476)
!481 = !DILocation(line: 32, column: 5, scope: !227, inlinedAt: !476)
!482 = !DILocation(line: 33, column: 26, scope: !227, inlinedAt: !476)
!483 = !DILocation(line: 33, column: 39, scope: !227, inlinedAt: !476)
!484 = !DILocation(line: 33, column: 25, scope: !227, inlinedAt: !476)
!485 = !DILocation(line: 33, column: 5, scope: !227, inlinedAt: !476)
!486 = !DILocation(line: 34, column: 1, scope: !227, inlinedAt: !476)
!487 = !DILocation(line: 118, column: 5, scope: !477)
!488 = !DILocation(line: 0, scope: !373, inlinedAt: !489)
!489 = distinct !DILocation(line: 119, column: 5, scope: !414)
!490 = !DILocation(line: 79, column: 5, scope: !373, inlinedAt: !489)
!491 = !DILocation(line: 81, column: 22, scope: !373, inlinedAt: !489)
!492 = !DILocation(line: 81, column: 35, scope: !373, inlinedAt: !489)
!493 = !DILocation(line: 81, column: 21, scope: !373, inlinedAt: !489)
!494 = !DILocation(line: 81, column: 5, scope: !373, inlinedAt: !489)
!495 = !DILocation(line: 82, column: 9, scope: !385, inlinedAt: !489, atomGroup: 1, atomRank: 2)
!496 = !DILocation(line: 0, scope: !385, inlinedAt: !489)
!497 = !DILocation(line: 82, column: 9, scope: !385, inlinedAt: !489, atomGroup: 1, atomRank: 1)
!498 = !DILocation(line: 83, column: 28, scope: !389, inlinedAt: !489, atomGroup: 2, atomRank: 2)
!499 = !DILocation(line: 83, column: 28, scope: !389, inlinedAt: !489, atomGroup: 2, atomRank: 1)
!500 = !DILocation(line: 84, column: 46, scope: !392, inlinedAt: !489)
!501 = !DILocation(line: 84, column: 58, scope: !392, inlinedAt: !489)
!502 = !DILocation(line: 84, column: 70, scope: !392, inlinedAt: !489)
!503 = !DILocation(line: 84, column: 70, scope: !392, inlinedAt: !489, atomGroup: 3, atomRank: 2)
!504 = !DILocation(line: 84, column: 13, scope: !392, inlinedAt: !489, atomGroup: 3, atomRank: 1)
!505 = !DILocation(line: 88, column: 32, scope: !398, inlinedAt: !489)
!506 = !DILocation(line: 88, column: 32, scope: !398, inlinedAt: !489, atomGroup: 4, atomRank: 2)
!507 = !DILocation(line: 88, column: 32, scope: !398, inlinedAt: !489, atomGroup: 4, atomRank: 1)
!508 = !DILocation(line: 89, column: 32, scope: !403, inlinedAt: !489, atomGroup: 5, atomRank: 2)
!509 = !DILocation(line: 89, column: 32, scope: !403, inlinedAt: !489, atomGroup: 5, atomRank: 1)
!510 = !DILocation(line: 90, column: 9, scope: !403, inlinedAt: !489)
!511 = !DILocation(line: 91, column: 46, scope: !407, inlinedAt: !489)
!512 = !DILocation(line: 91, column: 58, scope: !407, inlinedAt: !489)
!513 = !DILocation(line: 91, column: 70, scope: !407, inlinedAt: !489)
!514 = !DILocation(line: 91, column: 70, scope: !407, inlinedAt: !489, atomGroup: 6, atomRank: 2)
!515 = !DILocation(line: 91, column: 13, scope: !407, inlinedAt: !489, atomGroup: 6, atomRank: 1)
!516 = !DILocation(line: 95, column: 1, scope: !373, inlinedAt: !489)
!517 = !DILocation(line: 120, column: 1, scope: !414)
!518 = !DILocation(line: 120, column: 1, scope: !414, atomGroup: 12, atomRank: 1)
!519 = distinct !DISubprogram(name: "ReplayMenu_OnLoadDone", scope: !66, file: !66, line: 133, type: !261, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!520 = !DILocation(line: 134, column: 5, scope: !519)
!521 = !DILocation(line: 134, column: 18, scope: !519)
!522 = !DILocation(line: 134, column: 24, scope: !519, atomGroup: 1, atomRank: 1)
!523 = !DILocation(line: 135, column: 5, scope: !519)
!524 = !DILocation(line: 135, column: 18, scope: !519)
!525 = !DILocation(line: 135, column: 25, scope: !519, atomGroup: 2, atomRank: 1)
!526 = !DILocation(line: 136, column: 5, scope: !519)
!527 = !DILocation(line: 136, column: 18, scope: !519)
!528 = !DILocation(line: 136, column: 24, scope: !519)
!529 = !DILocation(line: 136, column: 24, scope: !519, atomGroup: 3, atomRank: 2)
!530 = !DILocation(line: 136, column: 24, scope: !519, atomGroup: 3, atomRank: 1)
!531 = !DILocation(line: 137, column: 1, scope: !519, atomGroup: 4, atomRank: 1)
!532 = distinct !DISubprogram(name: "ReplayMenu_OnLoadFailed", scope: !66, file: !66, line: 140, type: !261, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!533 = !DILocation(line: 141, column: 5, scope: !532)
!534 = !DILocation(line: 141, column: 18, scope: !532)
!535 = !DILocation(line: 141, column: 23, scope: !532, atomGroup: 1, atomRank: 1)
!536 = !DILocation(line: 142, column: 5, scope: !532)
!537 = !DILocation(line: 143, column: 5, scope: !532)
!538 = !DILocation(line: 144, column: 5, scope: !532)
!539 = !DILocation(line: 144, column: 18, scope: !532)
!540 = !DILocation(line: 144, column: 23, scope: !532, atomGroup: 2, atomRank: 1)
!541 = !DILocation(line: 124, column: 5, scope: !542, inlinedAt: !543)
!542 = distinct !DISubprogram(name: "ReplayMenu_Leave", scope: !66, file: !66, line: 123, type: !261, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!543 = distinct !DILocation(line: 145, column: 5, scope: !532)
!544 = !DILocation(line: 124, column: 18, scope: !542, inlinedAt: !543)
!545 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !543)
!546 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !543, atomGroup: 1, atomRank: 2)
!547 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !543, atomGroup: 1, atomRank: 1)
!548 = !DILocation(line: 125, column: 40, scope: !549, inlinedAt: !543)
!549 = distinct !DILexicalBlock(scope: !542, file: !66, line: 125, column: 9)
!550 = !DILocation(line: 125, column: 52, scope: !549, inlinedAt: !543)
!551 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !543)
!552 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !543, atomGroup: 2, atomRank: 2)
!553 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !543, atomGroup: 2, atomRank: 1)
!554 = !DILocation(line: 126, column: 74, scope: !555, inlinedAt: !543)
!555 = distinct !DILexicalBlock(scope: !549, file: !66, line: 125, column: 69)
!556 = !DILocation(line: 126, column: 85, scope: !555, inlinedAt: !543)
!557 = !DILocation(line: 126, column: 31, scope: !555, inlinedAt: !543, atomGroup: 3, atomRank: 2)
!558 = !DILocation(line: 127, column: 5, scope: !555, inlinedAt: !543)
!559 = !DILocation(line: 0, scope: !549, inlinedAt: !543)
!560 = !DILocation(line: 146, column: 1, scope: !532, atomGroup: 3, atomRank: 1)
!561 = !DISubprogram(name: "Progress_ClearTeams", scope: !7, file: !7, line: 48, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!562 = distinct !DISubprogram(name: "ReplayMenu_OnLoadRefused", scope: !66, file: !66, line: 149, type: !261, scopeLine: 149, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!563 = !DILocation(line: 150, column: 5, scope: !562)
!564 = !DILocation(line: 150, column: 18, scope: !562)
!565 = !DILocation(line: 150, column: 23, scope: !562, atomGroup: 1, atomRank: 1)
!566 = !DILocation(line: 151, column: 1, scope: !562, atomGroup: 2, atomRank: 1)
!567 = distinct !DISubprogram(name: "ReplayMenu_OnSaveDone", scope: !66, file: !66, line: 154, type: !261, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!568 = !DILocation(line: 155, column: 5, scope: !567)
!569 = !DILocation(line: 155, column: 18, scope: !567)
!570 = !DILocation(line: 155, column: 24, scope: !567, atomGroup: 1, atomRank: 1)
!571 = !DILocation(line: 156, column: 58, scope: !567)
!572 = !DILocation(line: 156, column: 70, scope: !567)
!573 = !DILocation(line: 156, column: 81, scope: !567)
!574 = !DILocation(line: 156, column: 27, scope: !567, atomGroup: 2, atomRank: 2)
!575 = !DILocation(line: 156, column: 5, scope: !567)
!576 = !DILocation(line: 156, column: 18, scope: !567)
!577 = !DILocation(line: 156, column: 25, scope: !567, atomGroup: 2, atomRank: 1)
!578 = !DILocation(line: 157, column: 5, scope: !567)
!579 = !DILocation(line: 157, column: 18, scope: !567)
!580 = !DILocation(line: 157, column: 24, scope: !567)
!581 = !DILocation(line: 157, column: 24, scope: !567, atomGroup: 3, atomRank: 2)
!582 = !DILocation(line: 157, column: 24, scope: !567, atomGroup: 3, atomRank: 1)
!583 = !DILocation(line: 158, column: 1, scope: !567, atomGroup: 4, atomRank: 1)
!584 = distinct !DISubprogram(name: "ReplayMenu_OnSaveFailed", scope: !66, file: !66, line: 161, type: !261, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!585 = !DILocation(line: 162, column: 5, scope: !584)
!586 = !DILocation(line: 162, column: 18, scope: !584)
!587 = !DILocation(line: 162, column: 23, scope: !584, atomGroup: 1, atomRank: 1)
!588 = !DILocation(line: 163, column: 5, scope: !584)
!589 = !DILocation(line: 164, column: 5, scope: !584)
!590 = !DILocation(line: 165, column: 5, scope: !584)
!591 = !DILocation(line: 165, column: 18, scope: !584)
!592 = !DILocation(line: 165, column: 23, scope: !584, atomGroup: 2, atomRank: 1)
!593 = !DILocation(line: 124, column: 5, scope: !542, inlinedAt: !594)
!594 = distinct !DILocation(line: 166, column: 5, scope: !584)
!595 = !DILocation(line: 124, column: 18, scope: !542, inlinedAt: !594)
!596 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !594)
!597 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !594, atomGroup: 1, atomRank: 2)
!598 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !594, atomGroup: 1, atomRank: 1)
!599 = !DILocation(line: 125, column: 40, scope: !549, inlinedAt: !594)
!600 = !DILocation(line: 125, column: 52, scope: !549, inlinedAt: !594)
!601 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !594)
!602 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !594, atomGroup: 2, atomRank: 2)
!603 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !594, atomGroup: 2, atomRank: 1)
!604 = !DILocation(line: 126, column: 74, scope: !555, inlinedAt: !594)
!605 = !DILocation(line: 126, column: 85, scope: !555, inlinedAt: !594)
!606 = !DILocation(line: 126, column: 31, scope: !555, inlinedAt: !594, atomGroup: 3, atomRank: 2)
!607 = !DILocation(line: 127, column: 5, scope: !555, inlinedAt: !594)
!608 = !DILocation(line: 0, scope: !549, inlinedAt: !594)
!609 = !DILocation(line: 167, column: 1, scope: !584, atomGroup: 3, atomRank: 1)
!610 = distinct !DISubprogram(name: "ReplayMenu_OnSaveRefused", scope: !66, file: !66, line: 170, type: !261, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!611 = !DILocation(line: 171, column: 5, scope: !610)
!612 = !DILocation(line: 171, column: 18, scope: !610)
!613 = !DILocation(line: 171, column: 23, scope: !610, atomGroup: 1, atomRank: 1)
!614 = !DILocation(line: 172, column: 1, scope: !610, atomGroup: 2, atomRank: 1)
!615 = distinct !DISubprogram(name: "ReplayMenu_OnScanDone", scope: !66, file: !66, line: 175, type: !261, scopeLine: 175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!616 = !DILocation(line: 176, column: 5, scope: !615)
!617 = !DILocation(line: 176, column: 18, scope: !615)
!618 = !DILocation(line: 176, column: 23, scope: !615, atomGroup: 1, atomRank: 1)
!619 = !DILocation(line: 177, column: 5, scope: !615)
!620 = !DILocation(line: 177, column: 18, scope: !615)
!621 = !DILocation(line: 177, column: 24, scope: !615, atomGroup: 2, atomRank: 1)
!622 = !DILocation(line: 178, column: 5, scope: !615)
!623 = !DILocation(line: 178, column: 18, scope: !615)
!624 = !DILocation(line: 178, column: 24, scope: !615)
!625 = !DILocation(line: 178, column: 24, scope: !615, atomGroup: 3, atomRank: 2)
!626 = !DILocation(line: 178, column: 24, scope: !615, atomGroup: 3, atomRank: 1)
!627 = !DILocation(line: 179, column: 5, scope: !615)
!628 = !DILocation(line: 180, column: 1, scope: !615, atomGroup: 4, atomRank: 1)
!629 = distinct !DISubprogram(name: "ReplayMenu_OnScanFailed", scope: !66, file: !66, line: 183, type: !261, scopeLine: 183, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!630 = !DILocation(line: 184, column: 5, scope: !629)
!631 = !DILocation(line: 185, column: 5, scope: !629)
!632 = !DILocation(line: 186, column: 5, scope: !629)
!633 = !DILocation(line: 186, column: 18, scope: !629)
!634 = !DILocation(line: 186, column: 23, scope: !629, atomGroup: 1, atomRank: 1)
!635 = !DILocation(line: 124, column: 5, scope: !542, inlinedAt: !636)
!636 = distinct !DILocation(line: 187, column: 5, scope: !629)
!637 = !DILocation(line: 124, column: 18, scope: !542, inlinedAt: !636)
!638 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !636)
!639 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !636, atomGroup: 1, atomRank: 2)
!640 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !636, atomGroup: 1, atomRank: 1)
!641 = !DILocation(line: 125, column: 40, scope: !549, inlinedAt: !636)
!642 = !DILocation(line: 125, column: 52, scope: !549, inlinedAt: !636)
!643 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !636)
!644 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !636, atomGroup: 2, atomRank: 2)
!645 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !636, atomGroup: 2, atomRank: 1)
!646 = !DILocation(line: 126, column: 74, scope: !555, inlinedAt: !636)
!647 = !DILocation(line: 126, column: 85, scope: !555, inlinedAt: !636)
!648 = !DILocation(line: 126, column: 31, scope: !555, inlinedAt: !636, atomGroup: 3, atomRank: 2)
!649 = !DILocation(line: 127, column: 5, scope: !555, inlinedAt: !636)
!650 = !DILocation(line: 0, scope: !549, inlinedAt: !636)
!651 = !DILocation(line: 188, column: 1, scope: !629, atomGroup: 2, atomRank: 1)
!652 = distinct !DISubprogram(name: "ReplayMenu_OnScanRefused", scope: !66, file: !66, line: 191, type: !261, scopeLine: 191, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!653 = !DILocation(line: 192, column: 1, scope: !652, atomGroup: 1, atomRank: 1)
!654 = distinct !DISubprogram(name: "ReplayMenu_OnAskYes", scope: !66, file: !66, line: 195, type: !261, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!655 = !DILocation(line: 196, column: 5, scope: !654)
!656 = !DILocation(line: 196, column: 18, scope: !654)
!657 = !DILocation(line: 196, column: 23, scope: !654, atomGroup: 1, atomRank: 1)
!658 = !DILocation(line: 197, column: 5, scope: !654)
!659 = !DILocation(line: 198, column: 5, scope: !654)
!660 = !DILocation(line: 198, column: 18, scope: !654)
!661 = !DILocation(line: 198, column: 23, scope: !654, atomGroup: 2, atomRank: 1)
!662 = !DILocation(line: 124, column: 5, scope: !542, inlinedAt: !663)
!663 = distinct !DILocation(line: 199, column: 5, scope: !654)
!664 = !DILocation(line: 124, column: 18, scope: !542, inlinedAt: !663)
!665 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !663)
!666 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !663, atomGroup: 1, atomRank: 2)
!667 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !663, atomGroup: 1, atomRank: 1)
!668 = !DILocation(line: 125, column: 40, scope: !549, inlinedAt: !663)
!669 = !DILocation(line: 125, column: 52, scope: !549, inlinedAt: !663)
!670 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !663)
!671 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !663, atomGroup: 2, atomRank: 2)
!672 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !663, atomGroup: 2, atomRank: 1)
!673 = !DILocation(line: 126, column: 74, scope: !555, inlinedAt: !663)
!674 = !DILocation(line: 126, column: 85, scope: !555, inlinedAt: !663)
!675 = !DILocation(line: 126, column: 31, scope: !555, inlinedAt: !663, atomGroup: 3, atomRank: 2)
!676 = !DILocation(line: 127, column: 5, scope: !555, inlinedAt: !663)
!677 = !DILocation(line: 0, scope: !549, inlinedAt: !663)
!678 = !DILocation(line: 200, column: 1, scope: !654, atomGroup: 3, atomRank: 1)
!679 = distinct !DISubprogram(name: "ReplayMenu_OnAskFailed", scope: !66, file: !66, line: 203, type: !261, scopeLine: 203, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!680 = !DILocation(line: 204, column: 5, scope: !679)
!681 = !DILocation(line: 204, column: 18, scope: !679)
!682 = !DILocation(line: 204, column: 23, scope: !679, atomGroup: 1, atomRank: 1)
!683 = !DILocation(line: 205, column: 5, scope: !679)
!684 = !DILocation(line: 206, column: 5, scope: !679)
!685 = !DILocation(line: 206, column: 18, scope: !679)
!686 = !DILocation(line: 206, column: 23, scope: !679, atomGroup: 2, atomRank: 1)
!687 = !DILocation(line: 124, column: 5, scope: !542, inlinedAt: !688)
!688 = distinct !DILocation(line: 207, column: 5, scope: !679)
!689 = !DILocation(line: 124, column: 18, scope: !542, inlinedAt: !688)
!690 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !688)
!691 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !688, atomGroup: 1, atomRank: 2)
!692 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !688, atomGroup: 1, atomRank: 1)
!693 = !DILocation(line: 125, column: 40, scope: !549, inlinedAt: !688)
!694 = !DILocation(line: 125, column: 52, scope: !549, inlinedAt: !688)
!695 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !688)
!696 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !688, atomGroup: 2, atomRank: 2)
!697 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !688, atomGroup: 2, atomRank: 1)
!698 = !DILocation(line: 126, column: 74, scope: !555, inlinedAt: !688)
!699 = !DILocation(line: 126, column: 85, scope: !555, inlinedAt: !688)
!700 = !DILocation(line: 126, column: 31, scope: !555, inlinedAt: !688, atomGroup: 3, atomRank: 2)
!701 = !DILocation(line: 127, column: 5, scope: !555, inlinedAt: !688)
!702 = !DILocation(line: 0, scope: !549, inlinedAt: !688)
!703 = !DILocation(line: 208, column: 1, scope: !679, atomGroup: 3, atomRank: 1)
!704 = distinct !DISubprogram(name: "ReplayMenu_OnAskNo", scope: !66, file: !66, line: 211, type: !261, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!705 = !DILocation(line: 212, column: 5, scope: !704)
!706 = !DILocation(line: 212, column: 18, scope: !704)
!707 = !DILocation(line: 212, column: 23, scope: !704, atomGroup: 1, atomRank: 1)
!708 = !DILocation(line: 213, column: 1, scope: !704, atomGroup: 2, atomRank: 1)
!709 = distinct !DISubprogram(name: "ReplayMenu_OnRemovedDone", scope: !66, file: !66, line: 216, type: !261, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!710 = !DILocation(line: 217, column: 5, scope: !709)
!711 = !DILocation(line: 217, column: 18, scope: !709)
!712 = !DILocation(line: 217, column: 23, scope: !709, atomGroup: 1, atomRank: 1)
!713 = !DILocation(line: 218, column: 5, scope: !709)
!714 = !DILocation(line: 219, column: 1, scope: !709, atomGroup: 2, atomRank: 1)
!715 = distinct !DISubprogram(name: "ReplayMenu_OnRemovedFailed", scope: !66, file: !66, line: 222, type: !261, scopeLine: 222, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!716 = !DILocation(line: 223, column: 5, scope: !715)
!717 = !DILocation(line: 223, column: 18, scope: !715)
!718 = !DILocation(line: 223, column: 23, scope: !715, atomGroup: 1, atomRank: 1)
!719 = !DILocation(line: 124, column: 5, scope: !542, inlinedAt: !720)
!720 = distinct !DILocation(line: 224, column: 5, scope: !715)
!721 = !DILocation(line: 124, column: 18, scope: !542, inlinedAt: !720)
!722 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !720)
!723 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !720, atomGroup: 1, atomRank: 2)
!724 = !DILocation(line: 124, column: 24, scope: !542, inlinedAt: !720, atomGroup: 1, atomRank: 1)
!725 = !DILocation(line: 125, column: 40, scope: !549, inlinedAt: !720)
!726 = !DILocation(line: 125, column: 52, scope: !549, inlinedAt: !720)
!727 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !720)
!728 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !720, atomGroup: 2, atomRank: 2)
!729 = !DILocation(line: 125, column: 64, scope: !549, inlinedAt: !720, atomGroup: 2, atomRank: 1)
!730 = !DILocation(line: 126, column: 74, scope: !555, inlinedAt: !720)
!731 = !DILocation(line: 126, column: 85, scope: !555, inlinedAt: !720)
!732 = !DILocation(line: 126, column: 31, scope: !555, inlinedAt: !720, atomGroup: 3, atomRank: 2)
!733 = !DILocation(line: 127, column: 5, scope: !555, inlinedAt: !720)
!734 = !DILocation(line: 0, scope: !549, inlinedAt: !720)
!735 = !DILocation(line: 225, column: 1, scope: !715, atomGroup: 2, atomRank: 1)
!736 = distinct !DISubprogram(name: "ReplayMenu_OnRemovedRefused", scope: !66, file: !66, line: 228, type: !261, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!737 = !DILocation(line: 229, column: 1, scope: !736, atomGroup: 1, atomRank: 1)
!738 = distinct !DISubprogram(name: "ReplayMenu_OnCardRemoved", scope: !66, file: !66, line: 232, type: !261, scopeLine: 232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!739 = !DILocation(line: 233, column: 5, scope: !738)
!740 = !DILocation(line: 234, column: 5, scope: !738)
!741 = !DILocation(line: 235, column: 1, scope: !738, atomGroup: 1, atomRank: 1)
!742 = distinct !DISubprogram(name: "ReplayMenu_Init", scope: !66, file: !66, line: 247, type: !356, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !743, keyInstructions: true)
!743 = !{!744, !745, !746, !747, !750, !752, !754}
!744 = !DILocalVariable(name: "section", arg: 1, scope: !742, file: !66, line: 247, type: !11)
!745 = !DILocalVariable(name: "res", scope: !742, file: !66, line: 248, type: !49)
!746 = !DILocalVariable(name: "i", scope: !742, file: !66, line: 249, type: !11)
!747 = !DILocalVariable(name: "__r2l1", scope: !748, file: !66, line: 295, type: !749)
!748 = distinct !DILexicalBlock(scope: !742, file: !66, line: 295, column: 6)
!749 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 32)
!750 = !DILocalVariable(name: "__r2l2", scope: !748, file: !66, line: 295, type: !751)
!751 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!752 = !DILocalVariable(name: "__r2l3", scope: !748, file: !66, line: 295, type: !753)
!753 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !183, size: 32)
!754 = !DILocalVariable(name: "__r2l4", scope: !755, file: !66, line: 298, type: !751)
!755 = distinct !DILexicalBlock(scope: !742, file: !66, line: 298, column: 6)
!756 = distinct !DIAssignID()
!757 = !DILocation(line: 0, scope: !742)
!758 = !DILocation(line: 248, column: 5, scope: !742)
!759 = distinct !DIAssignID()
!760 = !DILocation(line: 251, column: 19, scope: !742, atomGroup: 2, atomRank: 3)
!761 = !DILocation(line: 251, column: 19, scope: !742, atomGroup: 2, atomRank: 2)
!762 = !DILocation(line: 251, column: 17, scope: !742, atomGroup: 2, atomRank: 1)
!763 = !DILocation(line: 252, column: 5, scope: !742)
!764 = !DILocation(line: 253, column: 49, scope: !742)
!765 = !DILocation(line: 253, column: 64, scope: !742)
!766 = !DILocation(line: 253, column: 116, scope: !742)
!767 = !DILocation(line: 253, column: 60, scope: !742, atomGroup: 3, atomRank: 2)
!768 = !DILocation(line: 253, column: 5, scope: !742)
!769 = !DILocation(line: 253, column: 23, scope: !742, atomGroup: 3, atomRank: 1)
!770 = !DILocation(line: 254, column: 38, scope: !742)
!771 = !DILocation(line: 254, column: 51, scope: !742)
!772 = !DILocation(line: 254, column: 24, scope: !742, atomGroup: 4, atomRank: 3)
!773 = !DILocation(line: 254, column: 24, scope: !742, atomGroup: 4, atomRank: 2)
!774 = !DILocation(line: 254, column: 5, scope: !742)
!775 = !DILocation(line: 254, column: 18, scope: !742)
!776 = !DILocation(line: 254, column: 22, scope: !742, atomGroup: 4, atomRank: 1)
!777 = !DILocalVariable(name: "n", arg: 1, scope: !778, file: !66, line: 238, type: !11)
!778 = distinct !DISubprogram(name: "ReplayMenu_Section", scope: !66, file: !66, line: 238, type: !779, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !781, keyInstructions: true)
!779 = !DISubroutineType(types: !780)
!780 = !{!751, !11, !334}
!781 = !{!777, !782}
!782 = !DILocalVariable(name: "host", arg: 2, scope: !778, file: !66, line: 238, type: !334)
!783 = !DILocation(line: 0, scope: !778, inlinedAt: !784)
!784 = distinct !DILocation(line: 255, column: 38, scope: !742)
!785 = !DILocation(line: 239, column: 36, scope: !778, inlinedAt: !784)
!786 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !784)
!787 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !784)
!788 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !784)
!789 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !784, atomGroup: 1, atomRank: 3)
!790 = !DILocation(line: 239, column: 12, scope: !778, inlinedAt: !784, atomGroup: 1, atomRank: 2)
!791 = !DILocation(line: 255, column: 9, scope: !742, atomGroup: 5, atomRank: 1)
!792 = distinct !DIAssignID()
!793 = !DILocation(line: 255, column: 123, scope: !742)
!794 = !DILocation(line: 256, column: 23, scope: !742, atomGroup: 6, atomRank: 2)
!795 = !DILocation(line: 256, column: 5, scope: !742)
!796 = !DILocation(line: 256, column: 18, scope: !742)
!797 = !DILocation(line: 256, column: 21, scope: !742, atomGroup: 6, atomRank: 1)
!798 = !DILocation(line: 0, scope: !778, inlinedAt: !799)
!799 = distinct !DILocation(line: 257, column: 38, scope: !742)
!800 = !DILocation(line: 239, column: 36, scope: !778, inlinedAt: !799)
!801 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !799)
!802 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !799)
!803 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !799)
!804 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !799, atomGroup: 1, atomRank: 3)
!805 = !DILocation(line: 239, column: 12, scope: !778, inlinedAt: !799, atomGroup: 1, atomRank: 2)
!806 = !DILocation(line: 257, column: 9, scope: !742, atomGroup: 7, atomRank: 1)
!807 = distinct !DIAssignID()
!808 = !DILocation(line: 257, column: 121, scope: !742)
!809 = !DILocation(line: 258, column: 29, scope: !742)
!810 = !DILocation(line: 258, column: 35, scope: !742)
!811 = !DILocation(line: 258, column: 5, scope: !742)
!812 = !DILocation(line: 258, column: 18, scope: !742)
!813 = !DILocation(line: 258, column: 25, scope: !742, atomGroup: 8, atomRank: 1)
!814 = !DILocation(line: 259, column: 29, scope: !742)
!815 = !DILocation(line: 259, column: 35, scope: !742)
!816 = !DILocation(line: 259, column: 39, scope: !742, atomGroup: 9, atomRank: 2)
!817 = !DILocation(line: 259, column: 5, scope: !742)
!818 = !DILocation(line: 259, column: 25, scope: !742, atomGroup: 9, atomRank: 1)
!819 = !DILocation(line: 260, column: 29, scope: !742)
!820 = !DILocation(line: 260, column: 35, scope: !742)
!821 = !DILocation(line: 260, column: 39, scope: !742, atomGroup: 10, atomRank: 2)
!822 = !DILocation(line: 260, column: 5, scope: !742)
!823 = !DILocation(line: 260, column: 25, scope: !742, atomGroup: 10, atomRank: 1)
!824 = !DILocation(line: 261, column: 29, scope: !742)
!825 = !DILocation(line: 261, column: 35, scope: !742)
!826 = !DILocation(line: 261, column: 39, scope: !742, atomGroup: 11, atomRank: 2)
!827 = !DILocation(line: 261, column: 5, scope: !742)
!828 = !DILocation(line: 261, column: 25, scope: !742, atomGroup: 11, atomRank: 1)
!829 = !DILocation(line: 262, column: 29, scope: !742)
!830 = !DILocation(line: 262, column: 35, scope: !742)
!831 = !DILocation(line: 262, column: 39, scope: !742, atomGroup: 12, atomRank: 2)
!832 = !DILocation(line: 262, column: 5, scope: !742)
!833 = !DILocation(line: 262, column: 25, scope: !742, atomGroup: 12, atomRank: 1)
!834 = !DILocation(line: 263, column: 29, scope: !742)
!835 = !DILocation(line: 263, column: 35, scope: !742)
!836 = !DILocation(line: 263, column: 39, scope: !742, atomGroup: 13, atomRank: 2)
!837 = !DILocation(line: 263, column: 5, scope: !742)
!838 = !DILocation(line: 263, column: 25, scope: !742, atomGroup: 13, atomRank: 1)
!839 = !DILocation(line: 264, column: 29, scope: !742)
!840 = !DILocation(line: 264, column: 35, scope: !742)
!841 = !DILocation(line: 264, column: 39, scope: !742, atomGroup: 14, atomRank: 2)
!842 = !DILocation(line: 264, column: 5, scope: !742)
!843 = !DILocation(line: 264, column: 25, scope: !742, atomGroup: 14, atomRank: 1)
!844 = !DILocation(line: 0, scope: !778, inlinedAt: !845)
!845 = distinct !DILocation(line: 265, column: 38, scope: !742)
!846 = !DILocation(line: 239, column: 36, scope: !778, inlinedAt: !845)
!847 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !845)
!848 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !845)
!849 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !845)
!850 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !845, atomGroup: 1, atomRank: 3)
!851 = !DILocation(line: 239, column: 12, scope: !778, inlinedAt: !845, atomGroup: 1, atomRank: 2)
!852 = !DILocation(line: 265, column: 9, scope: !742, atomGroup: 15, atomRank: 1)
!853 = distinct !DIAssignID()
!854 = !DILocation(line: 265, column: 124, scope: !742)
!855 = !DILocation(line: 266, column: 29, scope: !742)
!856 = !DILocation(line: 266, column: 35, scope: !742)
!857 = !DILocation(line: 266, column: 5, scope: !742)
!858 = !DILocation(line: 266, column: 25, scope: !742, atomGroup: 16, atomRank: 1)
!859 = !DILocation(line: 267, column: 29, scope: !742)
!860 = !DILocation(line: 267, column: 35, scope: !742)
!861 = !DILocation(line: 267, column: 39, scope: !742, atomGroup: 17, atomRank: 2)
!862 = !DILocation(line: 267, column: 5, scope: !742)
!863 = !DILocation(line: 267, column: 25, scope: !742, atomGroup: 17, atomRank: 1)
!864 = !DILocation(line: 268, column: 30, scope: !742)
!865 = !DILocation(line: 268, column: 36, scope: !742)
!866 = !DILocation(line: 268, column: 40, scope: !742, atomGroup: 18, atomRank: 2)
!867 = !DILocation(line: 268, column: 5, scope: !742)
!868 = !DILocation(line: 268, column: 26, scope: !742, atomGroup: 18, atomRank: 1)
!869 = !DILocation(line: 269, column: 30, scope: !742)
!870 = !DILocation(line: 269, column: 36, scope: !742)
!871 = !DILocation(line: 269, column: 40, scope: !742, atomGroup: 19, atomRank: 2)
!872 = !DILocation(line: 269, column: 5, scope: !742)
!873 = !DILocation(line: 269, column: 26, scope: !742, atomGroup: 19, atomRank: 1)
!874 = !DILocation(line: 270, column: 30, scope: !742)
!875 = !DILocation(line: 270, column: 36, scope: !742)
!876 = !DILocation(line: 270, column: 40, scope: !742, atomGroup: 20, atomRank: 2)
!877 = !DILocation(line: 270, column: 5, scope: !742)
!878 = !DILocation(line: 270, column: 26, scope: !742, atomGroup: 20, atomRank: 1)
!879 = !DILocation(line: 271, column: 30, scope: !742)
!880 = !DILocation(line: 271, column: 36, scope: !742)
!881 = !DILocation(line: 271, column: 40, scope: !742, atomGroup: 21, atomRank: 2)
!882 = !DILocation(line: 271, column: 5, scope: !742)
!883 = !DILocation(line: 271, column: 26, scope: !742, atomGroup: 21, atomRank: 1)
!884 = !DILocation(line: 272, column: 30, scope: !742)
!885 = !DILocation(line: 272, column: 36, scope: !742)
!886 = !DILocation(line: 272, column: 40, scope: !742, atomGroup: 22, atomRank: 2)
!887 = !DILocation(line: 272, column: 5, scope: !742)
!888 = !DILocation(line: 272, column: 26, scope: !742, atomGroup: 22, atomRank: 1)
!889 = !DILocation(line: 273, column: 30, scope: !742)
!890 = !DILocation(line: 273, column: 36, scope: !742)
!891 = !DILocation(line: 273, column: 40, scope: !742, atomGroup: 23, atomRank: 2)
!892 = !DILocation(line: 273, column: 5, scope: !742)
!893 = !DILocation(line: 273, column: 26, scope: !742, atomGroup: 23, atomRank: 1)
!894 = !DILocation(line: 274, column: 30, scope: !742)
!895 = !DILocation(line: 274, column: 36, scope: !742)
!896 = !DILocation(line: 274, column: 40, scope: !742, atomGroup: 24, atomRank: 2)
!897 = !DILocation(line: 274, column: 5, scope: !742)
!898 = !DILocation(line: 274, column: 26, scope: !742, atomGroup: 24, atomRank: 1)
!899 = !DILocation(line: 275, column: 30, scope: !742)
!900 = !DILocation(line: 275, column: 36, scope: !742)
!901 = !DILocation(line: 275, column: 40, scope: !742, atomGroup: 25, atomRank: 2)
!902 = !DILocation(line: 275, column: 5, scope: !742)
!903 = !DILocation(line: 275, column: 26, scope: !742, atomGroup: 25, atomRank: 1)
!904 = !DILocation(line: 276, column: 30, scope: !742)
!905 = !DILocation(line: 276, column: 36, scope: !742)
!906 = !DILocation(line: 276, column: 40, scope: !742, atomGroup: 26, atomRank: 2)
!907 = !DILocation(line: 276, column: 5, scope: !742)
!908 = !DILocation(line: 276, column: 26, scope: !742, atomGroup: 26, atomRank: 1)
!909 = !DILocation(line: 277, column: 30, scope: !742)
!910 = !DILocation(line: 277, column: 36, scope: !742)
!911 = !DILocation(line: 277, column: 40, scope: !742, atomGroup: 27, atomRank: 2)
!912 = !DILocation(line: 277, column: 5, scope: !742)
!913 = !DILocation(line: 277, column: 26, scope: !742, atomGroup: 27, atomRank: 1)
!914 = !DILocation(line: 278, column: 30, scope: !742)
!915 = !DILocation(line: 278, column: 36, scope: !742)
!916 = !DILocation(line: 278, column: 40, scope: !742, atomGroup: 28, atomRank: 2)
!917 = !DILocation(line: 278, column: 5, scope: !742)
!918 = !DILocation(line: 278, column: 26, scope: !742, atomGroup: 28, atomRank: 1)
!919 = !DILocation(line: 279, column: 30, scope: !742)
!920 = !DILocation(line: 279, column: 36, scope: !742)
!921 = !DILocation(line: 279, column: 40, scope: !742, atomGroup: 29, atomRank: 2)
!922 = !DILocation(line: 279, column: 5, scope: !742)
!923 = !DILocation(line: 279, column: 26, scope: !742, atomGroup: 29, atomRank: 1)
!924 = !DILocation(line: 0, scope: !778, inlinedAt: !925)
!925 = distinct !DILocation(line: 280, column: 38, scope: !742)
!926 = !DILocation(line: 239, column: 36, scope: !778, inlinedAt: !925)
!927 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !925)
!928 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !925)
!929 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !925)
!930 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !925, atomGroup: 1, atomRank: 3)
!931 = !DILocation(line: 239, column: 12, scope: !778, inlinedAt: !925, atomGroup: 1, atomRank: 2)
!932 = !DILocation(line: 280, column: 9, scope: !742, atomGroup: 30, atomRank: 1)
!933 = distinct !DIAssignID()
!934 = !DILocation(line: 280, column: 128, scope: !742)
!935 = !DILocation(line: 281, column: 29, scope: !742)
!936 = !DILocation(line: 281, column: 35, scope: !742)
!937 = !DILocation(line: 281, column: 5, scope: !742)
!938 = !DILocation(line: 281, column: 25, scope: !742, atomGroup: 31, atomRank: 1)
!939 = !DILocation(line: 282, column: 30, scope: !742)
!940 = !DILocation(line: 282, column: 36, scope: !742)
!941 = !DILocation(line: 282, column: 40, scope: !742, atomGroup: 32, atomRank: 2)
!942 = !DILocation(line: 282, column: 5, scope: !742)
!943 = !DILocation(line: 282, column: 26, scope: !742, atomGroup: 32, atomRank: 1)
!944 = !DILocation(line: 283, column: 30, scope: !742)
!945 = !DILocation(line: 283, column: 36, scope: !742)
!946 = !DILocation(line: 283, column: 40, scope: !742, atomGroup: 33, atomRank: 2)
!947 = !DILocation(line: 283, column: 5, scope: !742)
!948 = !DILocation(line: 283, column: 26, scope: !742, atomGroup: 33, atomRank: 1)
!949 = !DILocation(line: 284, column: 30, scope: !742)
!950 = !DILocation(line: 284, column: 36, scope: !742)
!951 = !DILocation(line: 284, column: 40, scope: !742, atomGroup: 34, atomRank: 2)
!952 = !DILocation(line: 284, column: 5, scope: !742)
!953 = !DILocation(line: 284, column: 26, scope: !742, atomGroup: 34, atomRank: 1)
!954 = !DILocation(line: 285, column: 30, scope: !742)
!955 = !DILocation(line: 285, column: 36, scope: !742)
!956 = !DILocation(line: 285, column: 40, scope: !742, atomGroup: 35, atomRank: 2)
!957 = !DILocation(line: 285, column: 5, scope: !742)
!958 = !DILocation(line: 285, column: 18, scope: !742)
!959 = !DILocation(line: 285, column: 26, scope: !742, atomGroup: 35, atomRank: 1)
!960 = !DILocation(line: 286, column: 30, scope: !742)
!961 = !DILocation(line: 286, column: 36, scope: !742)
!962 = !DILocation(line: 286, column: 40, scope: !742, atomGroup: 36, atomRank: 2)
!963 = !DILocation(line: 286, column: 5, scope: !742)
!964 = !DILocation(line: 286, column: 26, scope: !742, atomGroup: 36, atomRank: 1)
!965 = !DILocation(line: 287, column: 30, scope: !742)
!966 = !DILocation(line: 287, column: 36, scope: !742)
!967 = !DILocation(line: 287, column: 40, scope: !742, atomGroup: 37, atomRank: 2)
!968 = !DILocation(line: 287, column: 5, scope: !742)
!969 = !DILocation(line: 287, column: 26, scope: !742, atomGroup: 37, atomRank: 1)
!970 = !DILocation(line: 0, scope: !778, inlinedAt: !971)
!971 = distinct !DILocation(line: 288, column: 38, scope: !742)
!972 = !DILocation(line: 239, column: 36, scope: !778, inlinedAt: !971)
!973 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !971)
!974 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !971)
!975 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !971)
!976 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !971, atomGroup: 1, atomRank: 3)
!977 = !DILocation(line: 239, column: 12, scope: !778, inlinedAt: !971, atomGroup: 1, atomRank: 2)
!978 = !DILocation(line: 288, column: 9, scope: !742, atomGroup: 38, atomRank: 1)
!979 = distinct !DIAssignID()
!980 = !DILocation(line: 288, column: 130, scope: !742)
!981 = !DILocation(line: 289, column: 30, scope: !742)
!982 = !DILocation(line: 289, column: 36, scope: !742)
!983 = !DILocation(line: 289, column: 5, scope: !742)
!984 = !DILocation(line: 289, column: 26, scope: !742, atomGroup: 39, atomRank: 1)
!985 = !DILocation(line: 0, scope: !778, inlinedAt: !986)
!986 = distinct !DILocation(line: 290, column: 49, scope: !742)
!987 = !DILocation(line: 239, column: 36, scope: !778, inlinedAt: !986)
!988 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !986)
!989 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !986)
!990 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !986)
!991 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !986, atomGroup: 1, atomRank: 3)
!992 = !DILocation(line: 290, column: 18, scope: !742)
!993 = !DILocation(line: 290, column: 24, scope: !742, atomGroup: 40, atomRank: 1)
!994 = !DILocation(line: 291, column: 5, scope: !742, atomGroup: 70, atomRank: 1)
!995 = !DILocation(line: 292, column: 66, scope: !996)
!996 = distinct !DILexicalBlock(scope: !997, file: !66, line: 291, column: 32)
!997 = distinct !DILexicalBlock(scope: !742, file: !66, line: 291, column: 5)
!998 = !DILocation(line: 292, column: 79, scope: !996)
!999 = !DILocation(line: 292, column: 138, scope: !996)
!1000 = !DILocation(line: 292, column: 90, scope: !996)
!1001 = !DILocation(line: 292, column: 149, scope: !996)
!1002 = !DILocation(line: 292, column: 86, scope: !996, atomGroup: 44, atomRank: 2)
!1003 = !DILocation(line: 292, column: 13, scope: !996, atomGroup: 44, atomRank: 1)
!1004 = distinct !DIAssignID()
!1005 = !DILocation(line: 293, column: 35, scope: !996)
!1006 = !DILocation(line: 293, column: 9, scope: !996)
!1007 = !DILocation(line: 291, column: 19, scope: !997, atomGroup: 42, atomRank: 1)
!1008 = !DILocation(line: 291, column: 5, scope: !742, atomGroup: 43, atomRank: 1)
!1009 = distinct !{!1009, !1010, !1011}
!1010 = !DILocation(line: 291, column: 5, scope: !742)
!1011 = !DILocation(line: 294, column: 5, scope: !742)
!1012 = !DILocation(line: 295, column: 30, scope: !748)
!1013 = !DILocation(line: 295, column: 43, scope: !748)
!1014 = !DILocation(line: 0, scope: !748)
!1015 = !DILocation(line: 0, scope: !778, inlinedAt: !1016)
!1016 = distinct !DILocation(line: 295, column: 71, scope: !748)
!1017 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !1016)
!1018 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !1016)
!1019 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !1016)
!1020 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !1016, atomGroup: 1, atomRank: 3)
!1021 = !DILocation(line: 239, column: 12, scope: !778, inlinedAt: !1016, atomGroup: 1, atomRank: 2)
!1022 = !DILocation(line: 295, column: 192, scope: !748)
!1023 = !DILocation(line: 295, column: 216, scope: !748)
!1024 = !DILocation(line: 295, column: 232, scope: !748)
!1025 = !DILocation(line: 295, column: 203, scope: !748)
!1026 = !DILocation(line: 296, column: 17, scope: !742)
!1027 = !DILocation(line: 296, column: 30, scope: !742)
!1028 = !DILocation(line: 296, column: 16, scope: !742)
!1029 = !DILocation(line: 296, column: 5, scope: !742)
!1030 = !DILocation(line: 0, scope: !778, inlinedAt: !1031)
!1031 = distinct !DILocation(line: 297, column: 25, scope: !742)
!1032 = !DILocation(line: 239, column: 36, scope: !778, inlinedAt: !1031)
!1033 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !1031)
!1034 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !1031)
!1035 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !1031)
!1036 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !1031, atomGroup: 1, atomRank: 3)
!1037 = !DILocation(line: 297, column: 18, scope: !742)
!1038 = !DILocation(line: 297, column: 23, scope: !742, atomGroup: 50, atomRank: 1)
!1039 = !DILocation(line: 0, scope: !778, inlinedAt: !1040)
!1040 = distinct !DILocation(line: 298, column: 30, scope: !755)
!1041 = !DILocation(line: 239, column: 36, scope: !778, inlinedAt: !1040)
!1042 = !DILocation(line: 239, column: 49, scope: !778, inlinedAt: !1040)
!1043 = !DILocation(line: 239, column: 58, scope: !778, inlinedAt: !1040)
!1044 = !DILocation(line: 239, column: 111, scope: !778, inlinedAt: !1040)
!1045 = !DILocation(line: 239, column: 54, scope: !778, inlinedAt: !1040, atomGroup: 1, atomRank: 3)
!1046 = !DILocation(line: 239, column: 12, scope: !778, inlinedAt: !1040, atomGroup: 1, atomRank: 2)
!1047 = !DILocation(line: 0, scope: !755)
!1048 = !DILocation(line: 298, column: 123, scope: !755)
!1049 = !DILocation(line: 299, column: 5, scope: !742)
!1050 = !DILocation(line: 300, column: 5, scope: !742)
!1051 = !DILocation(line: 301, column: 5, scope: !742)
!1052 = !DILocation(line: 302, column: 5, scope: !742)
!1053 = !DILocation(line: 303, column: 5, scope: !742)
!1054 = !DILocation(line: 304, column: 5, scope: !742)
!1055 = !DILocation(line: 305, column: 5, scope: !742)
!1056 = !DILocation(line: 306, column: 5, scope: !742)
!1057 = !DILocation(line: 307, column: 5, scope: !742)
!1058 = !DILocation(line: 308, column: 5, scope: !742)
!1059 = !DILocation(line: 309, column: 5, scope: !742)
!1060 = !DILocation(line: 310, column: 5, scope: !742)
!1061 = !DILocation(line: 311, column: 5, scope: !742)
!1062 = !DILocation(line: 312, column: 5, scope: !742)
!1063 = !DILocation(line: 313, column: 5, scope: !742)
!1064 = !DILocation(line: 314, column: 5, scope: !742)
!1065 = !DILocation(line: 315, column: 5, scope: !742)
!1066 = !DILocation(line: 316, column: 5, scope: !742)
!1067 = !DILocation(line: 317, column: 5, scope: !742)
!1068 = !DILocation(line: 318, column: 5, scope: !742)
!1069 = !DILocation(line: 319, column: 5, scope: !742)
!1070 = !DILocation(line: 320, column: 5, scope: !742)
!1071 = !DILocation(line: 321, column: 5, scope: !742)
!1072 = !DILocation(line: 321, column: 18, scope: !742)
!1073 = !DILocation(line: 321, column: 24, scope: !742, atomGroup: 52, atomRank: 1)
!1074 = !DILocation(line: 322, column: 58, scope: !742)
!1075 = !DILocation(line: 322, column: 70, scope: !742)
!1076 = !DILocation(line: 322, column: 70, scope: !742, atomGroup: 53, atomRank: 2)
!1077 = !DILocation(line: 322, column: 5, scope: !742)
!1078 = !DILocation(line: 322, column: 18, scope: !742)
!1079 = !DILocation(line: 322, column: 25, scope: !742, atomGroup: 53, atomRank: 1)
!1080 = !DILocation(line: 323, column: 1, scope: !742)
!1081 = !DILocation(line: 323, column: 1, scope: !742, atomGroup: 54, atomRank: 1)
!1082 = !DISubprogram(name: "Heap_Alloc", scope: !51, file: !51, line: 90, type: !1083, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1083 = !DISubroutineType(types: !1084)
!1084 = !{!1085, !11, !61, !11, !11}
!1085 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1086 = !DISubprogram(name: "memset", scope: !51, file: !51, line: 88, type: !1087, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1087 = !DISubroutineType(types: !1088)
!1088 = !{!1085, !1085, !11, !61}
!1089 = !DISubprogram(name: "Sprite_Unpack", scope: !51, file: !51, line: 92, type: !1090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1090 = !DISubroutineType(types: !1091)
!1091 = !{!1085, !1085, !1085, !1092}
!1092 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!1093 = !DISubprogram(name: "Res_RelocateOffsets", scope: !51, file: !51, line: 94, type: !1094, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1094 = !DISubroutineType(types: !1095)
!1095 = !{null, !1085, !1085, !1085}
!1096 = !DISubprogram(name: "Flash_Create", scope: !51, file: !51, line: 99, type: !1097, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1097 = !DISubroutineType(types: !1098)
!1098 = !{null, !255, !1085, !1085}
!1099 = !DISubprogram(name: "Flash_Play", scope: !51, file: !51, line: 103, type: !1100, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1100 = !DISubroutineType(types: !1101)
!1101 = !{null, !255, !11}
!1102 = !DISubprogram(name: "Dialog_Init", scope: !51, file: !51, line: 148, type: !1103, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1103 = !DISubroutineType(types: !1104)
!1104 = !{null, !1085, !1085, !11}
!1105 = !DISubprogram(name: "McFlow_Init", scope: !51, file: !51, line: 150, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1106 = !DISubprogram(name: "McFlow_SetModeCb", scope: !7, file: !7, line: 45, type: !1107, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1107 = !DISubroutineType(types: !1108)
!1108 = !{null, !11, !11, !1085, !11}
!1109 = distinct !DISubprogram(name: "ReplayMenu_Update", scope: !66, file: !66, line: 326, type: !261, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1110, keyInstructions: true)
!1110 = !{!1111}
!1111 = !DILocalVariable(name: "i", scope: !1109, file: !66, line: 327, type: !11)
!1112 = distinct !DIAssignID()
!1113 = distinct !DIAssignID()
!1114 = !DILocation(line: 0, scope: !1109)
!1115 = !DILocation(line: 330, column: 24, scope: !1116)
!1116 = distinct !DILexicalBlock(scope: !1117, file: !66, line: 329, column: 29)
!1117 = distinct !DILexicalBlock(scope: !1109, file: !66, line: 329, column: 5)
!1118 = !DILocation(line: 330, column: 37, scope: !1116)
!1119 = !DILocation(line: 330, column: 23, scope: !1116)
!1120 = !DILocation(line: 330, column: 9, scope: !1116)
!1121 = !DILocation(line: 332, column: 11, scope: !1122)
!1122 = distinct !DILexicalBlock(scope: !1109, file: !66, line: 332, column: 9)
!1123 = !DILocation(line: 332, column: 24, scope: !1122)
!1124 = !DILocation(line: 332, column: 30, scope: !1122)
!1125 = !DILocation(line: 332, column: 30, scope: !1122, atomGroup: 6, atomRank: 2)
!1126 = !DILocation(line: 332, column: 9, scope: !1122, atomGroup: 6, atomRank: 1)
!1127 = !DILocation(line: 333, column: 9, scope: !1128)
!1128 = distinct !DILexicalBlock(scope: !1122, file: !66, line: 332, column: 36)
!1129 = !DILocation(line: 0, scope: !227, inlinedAt: !1130)
!1130 = distinct !DILocation(line: 334, column: 9, scope: !1128)
!1131 = !DILocation(line: 30, column: 5, scope: !227, inlinedAt: !1130)
!1132 = !DILocation(line: 32, column: 22, scope: !227, inlinedAt: !1130)
!1133 = !DILocation(line: 32, column: 35, scope: !227, inlinedAt: !1130)
!1134 = !DILocation(line: 32, column: 21, scope: !227, inlinedAt: !1130)
!1135 = !DILocation(line: 32, column: 5, scope: !227, inlinedAt: !1130)
!1136 = !DILocation(line: 33, column: 26, scope: !227, inlinedAt: !1130)
!1137 = !DILocation(line: 33, column: 39, scope: !227, inlinedAt: !1130)
!1138 = !DILocation(line: 33, column: 25, scope: !227, inlinedAt: !1130)
!1139 = !DILocation(line: 33, column: 5, scope: !227, inlinedAt: !1130)
!1140 = !DILocation(line: 34, column: 1, scope: !227, inlinedAt: !1130)
!1141 = !DILocation(line: 335, column: 62, scope: !1128)
!1142 = !DILocation(line: 335, column: 74, scope: !1128)
!1143 = !DILocation(line: 335, column: 86, scope: !1128)
!1144 = !DILocation(line: 0, scope: !355, inlinedAt: !1145)
!1145 = distinct !DILocation(line: 335, column: 9, scope: !1128)
!1146 = !DILocation(line: 67, column: 5, scope: !355, inlinedAt: !1145)
!1147 = !DILocation(line: 69, column: 22, scope: !355, inlinedAt: !1145)
!1148 = !DILocation(line: 69, column: 35, scope: !355, inlinedAt: !1145)
!1149 = !DILocation(line: 69, column: 21, scope: !355, inlinedAt: !1145)
!1150 = !DILocation(line: 69, column: 5, scope: !355, inlinedAt: !1145)
!1151 = !DILocation(line: 70, column: 9, scope: !369, inlinedAt: !1145, atomGroup: 1, atomRank: 2)
!1152 = !DILocation(line: 0, scope: !369, inlinedAt: !1145)
!1153 = !DILocation(line: 75, column: 1, scope: !355, inlinedAt: !1145)
!1154 = !DILocation(line: 336, column: 9, scope: !1128)
!1155 = !DILocation(line: 336, column: 22, scope: !1128)
!1156 = !DILocation(line: 336, column: 27, scope: !1128, atomGroup: 7, atomRank: 1)
!1157 = !DILocation(line: 337, column: 9, scope: !1128)
!1158 = !DILocation(line: 338, column: 9, scope: !1128)
!1159 = !DILocation(line: 339, column: 9, scope: !1128)
!1160 = !DILocation(line: 339, column: 22, scope: !1128)
!1161 = !DILocation(line: 339, column: 28, scope: !1128)
!1162 = !DILocation(line: 339, column: 28, scope: !1128, atomGroup: 8, atomRank: 2)
!1163 = !DILocation(line: 339, column: 28, scope: !1128, atomGroup: 8, atomRank: 1)
!1164 = !DILocation(line: 340, column: 5, scope: !1128)
!1165 = !DILocation(line: 341, column: 1, scope: !1109, atomGroup: 9, atomRank: 1)
!1166 = !DISubprogram(name: "Flash_Advance", scope: !51, file: !51, line: 101, type: !1167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1167 = !DISubroutineType(types: !1168)
!1168 = !{null, !255}
!1169 = !DISubprogram(name: "Dialog_SetLayout", scope: !7, file: !7, line: 43, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1170 = !DISubprogram(name: "McFlow_Start", scope: !51, file: !51, line: 152, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1171 = distinct !DISubprogram(name: "ReplayMenu_Term", scope: !66, file: !66, line: 344, type: !261, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1172, keyInstructions: true)
!1172 = !{!1173}
!1173 = !DILocalVariable(name: "i", scope: !1171, file: !66, line: 345, type: !11)
!1174 = !DILocation(line: 347, column: 5, scope: !1171)
!1175 = !DILocation(line: 348, column: 5, scope: !1171)
!1176 = !DILocation(line: 0, scope: !1171)
!1177 = !DILocation(line: 350, column: 24, scope: !1178)
!1178 = distinct !DILexicalBlock(scope: !1179, file: !66, line: 349, column: 29)
!1179 = distinct !DILexicalBlock(scope: !1171, file: !66, line: 349, column: 5)
!1180 = !DILocation(line: 350, column: 37, scope: !1178)
!1181 = !DILocation(line: 350, column: 23, scope: !1178)
!1182 = !DILocation(line: 350, column: 9, scope: !1178)
!1183 = !DILocation(line: 352, column: 9, scope: !1184)
!1184 = distinct !DILexicalBlock(scope: !1171, file: !66, line: 352, column: 9)
!1185 = !DILocation(line: 352, column: 22, scope: !1184)
!1186 = !DILocation(line: 352, column: 26, scope: !1184, atomGroup: 6, atomRank: 2)
!1187 = !DILocation(line: 352, column: 26, scope: !1184, atomGroup: 6, atomRank: 1)
!1188 = !DILocation(line: 353, column: 19, scope: !1189)
!1189 = distinct !DILexicalBlock(scope: !1184, file: !66, line: 352, column: 32)
!1190 = !DILocation(line: 353, column: 9, scope: !1189)
!1191 = !DILocation(line: 354, column: 9, scope: !1189)
!1192 = !DILocation(line: 354, column: 22, scope: !1189)
!1193 = !DILocation(line: 354, column: 26, scope: !1189, atomGroup: 7, atomRank: 1)
!1194 = !DILocation(line: 356, column: 9, scope: !1195)
!1195 = distinct !DILexicalBlock(scope: !1171, file: !66, line: 356, column: 9)
!1196 = !DILocation(line: 355, column: 5, scope: !1189)
!1197 = !DILocation(line: 356, column: 21, scope: !1195, atomGroup: 8, atomRank: 2)
!1198 = !DILocation(line: 356, column: 21, scope: !1195, atomGroup: 8, atomRank: 1)
!1199 = !DILocation(line: 357, column: 19, scope: !1200)
!1200 = distinct !DILexicalBlock(scope: !1195, file: !66, line: 356, column: 27)
!1201 = !DILocation(line: 357, column: 9, scope: !1200)
!1202 = !DILocation(line: 358, column: 21, scope: !1200, atomGroup: 9, atomRank: 1)
!1203 = !DILocation(line: 359, column: 5, scope: !1200)
!1204 = !DILocation(line: 360, column: 1, scope: !1171, atomGroup: 10, atomRank: 1)
!1205 = !DISubprogram(name: "Dialog_Term", scope: !51, file: !51, line: 149, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1206 = !DISubprogram(name: "McFlow_Term", scope: !51, file: !51, line: 151, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1207 = !DISubprogram(name: "Flash_Destroy", scope: !51, file: !51, line: 100, type: !1167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1208 = !DISubprogram(name: "Heap_Free", scope: !51, file: !51, line: 91, type: !1209, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1209 = !DISubroutineType(types: !1210)
!1210 = !{null, !1085}
!1211 = distinct !DISubprogram(name: "ReplayMenu_Draw", scope: !66, file: !66, line: 379, type: !261, scopeLine: 379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1212, keyInstructions: true)
!1212 = !{!1213, !1214, !1215, !1216, !1225, !1226, !1227}
!1213 = !DILocalVariable(name: "ref", scope: !1211, file: !66, line: 380, type: !234)
!1214 = !DILocalVariable(name: "parent", scope: !1211, file: !66, line: 381, type: !266)
!1215 = !DILocalVariable(name: "name", scope: !1211, file: !66, line: 382, type: !266)
!1216 = !DILocalVariable(name: "uv", scope: !1211, file: !66, line: 383, type: !1217)
!1217 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !51, line: 44, baseType: !1218)
!1218 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !51, line: 38, size: 160, elements: !1219)
!1219 = !{!1220, !1221, !1222, !1223, !1224}
!1220 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !1218, file: !51, line: 39, baseType: !11, size: 32)
!1221 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !1218, file: !51, line: 40, baseType: !11, size: 32, offset: 32)
!1222 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !1218, file: !51, line: 41, baseType: !11, size: 32, offset: 64)
!1223 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !1218, file: !51, line: 42, baseType: !11, size: 32, offset: 96)
!1224 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1218, file: !51, line: 43, baseType: !11, size: 32, offset: 128)
!1225 = !DILocalVariable(name: "num", scope: !1211, file: !66, line: 384, type: !11)
!1226 = !DILocalVariable(name: "i", scope: !1211, file: !66, line: 385, type: !11)
!1227 = !DILocalVariable(name: "digit", scope: !1228, file: !66, line: 406, type: !11)
!1228 = distinct !DILexicalBlock(scope: !1229, file: !66, line: 405, column: 30)
!1229 = distinct !DILexicalBlock(scope: !1211, file: !66, line: 405, column: 5)
!1230 = distinct !DIAssignID()
!1231 = distinct !DIAssignID()
!1232 = distinct !DIAssignID()
!1233 = distinct !DIAssignID()
!1234 = distinct !DIAssignID()
!1235 = distinct !DIAssignID()
!1236 = !DILocation(line: 0, scope: !1211)
!1237 = distinct !DIAssignID()
!1238 = distinct !DIAssignID()
!1239 = distinct !DIAssignID()
!1240 = !DILocation(line: 380, column: 5, scope: !1211)
!1241 = !DILocation(line: 381, column: 5, scope: !1211)
!1242 = !DILocation(line: 382, column: 5, scope: !1211)
!1243 = !DILocation(line: 383, column: 5, scope: !1211)
!1244 = !DILocalVariable(name: "uv", arg: 1, scope: !1245, file: !66, line: 371, type: !1248)
!1245 = distinct !DISubprogram(name: "ReplayMenu_SetCell", scope: !66, file: !66, line: 371, type: !1246, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1249, keyInstructions: true)
!1246 = !DISubroutineType(types: !1247)
!1247 = !{null, !1248, !11, !11, !11, !11}
!1248 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1217, size: 64)
!1249 = !{!1244, !1250, !1251, !1252, !1253}
!1250 = !DILocalVariable(name: "col", arg: 2, scope: !1245, file: !66, line: 371, type: !11)
!1251 = !DILocalVariable(name: "row", arg: 3, scope: !1245, file: !66, line: 371, type: !11)
!1252 = !DILocalVariable(name: "w", arg: 4, scope: !1245, file: !66, line: 371, type: !11)
!1253 = !DILocalVariable(name: "h", arg: 5, scope: !1245, file: !66, line: 371, type: !11)
!1254 = !DILocation(line: 0, scope: !1245, inlinedAt: !1255)
!1255 = distinct !DILocation(line: 388, column: 9, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1211, file: !66, line: 387, column: 5)
!1257 = !DILocation(line: 372, column: 12, scope: !1245, inlinedAt: !1255, atomGroup: 1, atomRank: 1)
!1258 = distinct !DIAssignID()
!1259 = !DILocation(line: 373, column: 9, scope: !1245, inlinedAt: !1255)
!1260 = !DILocation(line: 373, column: 12, scope: !1245, inlinedAt: !1255, atomGroup: 2, atomRank: 1)
!1261 = distinct !DIAssignID()
!1262 = !DILocation(line: 374, column: 9, scope: !1245, inlinedAt: !1255)
!1263 = !DILocation(line: 374, column: 12, scope: !1245, inlinedAt: !1255, atomGroup: 3, atomRank: 1)
!1264 = distinct !DIAssignID()
!1265 = !DILocation(line: 375, column: 9, scope: !1245, inlinedAt: !1255)
!1266 = !DILocation(line: 375, column: 12, scope: !1245, inlinedAt: !1255, atomGroup: 4, atomRank: 1)
!1267 = distinct !DIAssignID()
!1268 = !DILocalVariable(name: "ref", scope: !1269, file: !66, line: 364, type: !234)
!1269 = distinct !DISubprogram(name: "ReplayMenu_SetUv", scope: !66, file: !66, line: 363, type: !1270, scopeLine: 363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1272, keyInstructions: true)
!1270 = !DISubroutineType(types: !1271)
!1271 = !{null, !230, !230, !1248}
!1272 = !{!1273, !1274, !1275, !1268}
!1273 = !DILocalVariable(name: "parent", arg: 1, scope: !1269, file: !66, line: 363, type: !230)
!1274 = !DILocalVariable(name: "name", arg: 2, scope: !1269, file: !66, line: 363, type: !230)
!1275 = !DILocalVariable(name: "uv", arg: 3, scope: !1269, file: !66, line: 363, type: !1248)
!1276 = !DILocation(line: 0, scope: !1269, inlinedAt: !1277)
!1277 = distinct !DILocation(line: 389, column: 9, scope: !1256)
!1278 = !DILocation(line: 364, column: 5, scope: !1269, inlinedAt: !1277)
!1279 = !DILocation(line: 366, column: 22, scope: !1269, inlinedAt: !1277)
!1280 = !DILocation(line: 366, column: 35, scope: !1269, inlinedAt: !1277)
!1281 = !DILocation(line: 366, column: 21, scope: !1269, inlinedAt: !1277)
!1282 = !DILocation(line: 366, column: 5, scope: !1269, inlinedAt: !1277)
!1283 = !DILocation(line: 367, column: 22, scope: !1269, inlinedAt: !1277)
!1284 = !DILocation(line: 367, column: 35, scope: !1269, inlinedAt: !1277)
!1285 = !DILocation(line: 367, column: 21, scope: !1269, inlinedAt: !1277)
!1286 = !DILocation(line: 367, column: 5, scope: !1269, inlinedAt: !1277)
!1287 = !DILocation(line: 368, column: 1, scope: !1269, inlinedAt: !1277)
!1288 = !DILocation(line: 0, scope: !1245, inlinedAt: !1289)
!1289 = distinct !DILocation(line: 390, column: 9, scope: !1256)
!1290 = !DILocation(line: 372, column: 12, scope: !1245, inlinedAt: !1289, atomGroup: 1, atomRank: 1)
!1291 = distinct !DIAssignID()
!1292 = !DILocation(line: 373, column: 12, scope: !1245, inlinedAt: !1289, atomGroup: 2, atomRank: 1)
!1293 = distinct !DIAssignID()
!1294 = !DILocation(line: 374, column: 12, scope: !1245, inlinedAt: !1289, atomGroup: 3, atomRank: 1)
!1295 = distinct !DIAssignID()
!1296 = !DILocation(line: 375, column: 12, scope: !1245, inlinedAt: !1289, atomGroup: 4, atomRank: 1)
!1297 = distinct !DIAssignID()
!1298 = !DILocation(line: 0, scope: !1269, inlinedAt: !1299)
!1299 = distinct !DILocation(line: 391, column: 9, scope: !1256)
!1300 = !DILocation(line: 364, column: 5, scope: !1269, inlinedAt: !1299)
!1301 = !DILocation(line: 366, column: 22, scope: !1269, inlinedAt: !1299)
!1302 = !DILocation(line: 366, column: 35, scope: !1269, inlinedAt: !1299)
!1303 = !DILocation(line: 366, column: 21, scope: !1269, inlinedAt: !1299)
!1304 = !DILocation(line: 366, column: 5, scope: !1269, inlinedAt: !1299)
!1305 = !DILocation(line: 367, column: 22, scope: !1269, inlinedAt: !1299)
!1306 = !DILocation(line: 367, column: 35, scope: !1269, inlinedAt: !1299)
!1307 = !DILocation(line: 367, column: 21, scope: !1269, inlinedAt: !1299)
!1308 = !DILocation(line: 367, column: 5, scope: !1269, inlinedAt: !1299)
!1309 = !DILocation(line: 368, column: 1, scope: !1269, inlinedAt: !1299)
!1310 = !DILocation(line: 394, column: 9, scope: !1311)
!1311 = distinct !DILexicalBlock(scope: !1211, file: !66, line: 394, column: 9)
!1312 = !DILocation(line: 394, column: 22, scope: !1311)
!1313 = !DILocation(line: 394, column: 29, scope: !1311, atomGroup: 1, atomRank: 1)
!1314 = !DILocation(line: 400, column: 5, scope: !1315)
!1315 = distinct !DILexicalBlock(scope: !1316, file: !66, line: 397, column: 46)
!1316 = distinct !DILexicalBlock(scope: !1311, file: !66, line: 397, column: 16)
!1317 = !DILocation(line: 0, scope: !1311)
!1318 = !DILocation(line: 401, column: 22, scope: !1211)
!1319 = !DILocation(line: 401, column: 35, scope: !1211)
!1320 = !DILocation(line: 401, column: 21, scope: !1211)
!1321 = !DILocation(line: 401, column: 5, scope: !1211)
!1322 = !DILocation(line: 402, column: 25, scope: !1211)
!1323 = !DILocation(line: 402, column: 38, scope: !1211)
!1324 = !DILocation(line: 402, column: 24, scope: !1211)
!1325 = !DILocation(line: 402, column: 5, scope: !1211)
!1326 = !DILocation(line: 404, column: 11, scope: !1211)
!1327 = !DILocation(line: 404, column: 24, scope: !1211)
!1328 = !DILocation(line: 404, column: 31, scope: !1211, atomGroup: 3, atomRank: 2)
!1329 = !DILocation(line: 408, column: 9, scope: !1228)
!1330 = !DILocation(line: 409, column: 28, scope: !1228)
!1331 = !DILocation(line: 409, column: 23, scope: !1228)
!1332 = !DILocation(line: 409, column: 21, scope: !1228, atomGroup: 7, atomRank: 2)
!1333 = !DILocation(line: 0, scope: !1228)
!1334 = !DILocation(line: 410, column: 29, scope: !1228)
!1335 = !DILocation(line: 410, column: 24, scope: !1228)
!1336 = !DILocation(line: 410, column: 22, scope: !1228)
!1337 = !DILocation(line: 410, column: 13, scope: !1228, atomGroup: 8, atomRank: 2)
!1338 = !DILocation(line: 411, column: 39, scope: !1228)
!1339 = !DILocation(line: 411, column: 50, scope: !1228)
!1340 = !DILocation(line: 0, scope: !1245, inlinedAt: !1341)
!1341 = distinct !DILocation(line: 411, column: 9, scope: !1228)
!1342 = !DILocation(line: 372, column: 18, scope: !1245, inlinedAt: !1341, atomGroup: 1, atomRank: 2)
!1343 = !DILocation(line: 372, column: 12, scope: !1245, inlinedAt: !1341, atomGroup: 1, atomRank: 1)
!1344 = distinct !DIAssignID()
!1345 = !DILocation(line: 373, column: 21, scope: !1245, inlinedAt: !1341, atomGroup: 2, atomRank: 2)
!1346 = !DILocation(line: 373, column: 12, scope: !1245, inlinedAt: !1341, atomGroup: 2, atomRank: 1)
!1347 = distinct !DIAssignID()
!1348 = !DILocation(line: 374, column: 18, scope: !1245, inlinedAt: !1341, atomGroup: 3, atomRank: 2)
!1349 = !DILocation(line: 374, column: 12, scope: !1245, inlinedAt: !1341, atomGroup: 3, atomRank: 1)
!1350 = distinct !DIAssignID()
!1351 = !DILocation(line: 375, column: 21, scope: !1245, inlinedAt: !1341, atomGroup: 4, atomRank: 2)
!1352 = !DILocation(line: 375, column: 12, scope: !1245, inlinedAt: !1341, atomGroup: 4, atomRank: 1)
!1353 = distinct !DIAssignID()
!1354 = !DILocation(line: 0, scope: !1269, inlinedAt: !1355)
!1355 = distinct !DILocation(line: 412, column: 9, scope: !1228)
!1356 = !DILocation(line: 364, column: 5, scope: !1269, inlinedAt: !1355)
!1357 = !DILocation(line: 366, column: 22, scope: !1269, inlinedAt: !1355)
!1358 = !DILocation(line: 366, column: 35, scope: !1269, inlinedAt: !1355)
!1359 = !DILocation(line: 366, column: 21, scope: !1269, inlinedAt: !1355)
!1360 = !DILocation(line: 366, column: 5, scope: !1269, inlinedAt: !1355)
!1361 = !DILocation(line: 367, column: 22, scope: !1269, inlinedAt: !1355)
!1362 = !DILocation(line: 367, column: 35, scope: !1269, inlinedAt: !1355)
!1363 = !DILocation(line: 367, column: 21, scope: !1269, inlinedAt: !1355)
!1364 = !DILocation(line: 367, column: 5, scope: !1269, inlinedAt: !1355)
!1365 = !DILocation(line: 368, column: 1, scope: !1269, inlinedAt: !1355)
!1366 = !DILocation(line: 409, column: 21, scope: !1228, atomGroup: 75, atomRank: 2)
!1367 = !DILocation(line: 372, column: 18, scope: !1245, inlinedAt: !1341, atomGroup: 77, atomRank: 2)
!1368 = !DILocation(line: 372, column: 12, scope: !1245, inlinedAt: !1341, atomGroup: 77, atomRank: 1)
!1369 = !DILocation(line: 373, column: 21, scope: !1245, inlinedAt: !1341, atomGroup: 78, atomRank: 2)
!1370 = !DILocation(line: 373, column: 12, scope: !1245, inlinedAt: !1341, atomGroup: 78, atomRank: 1)
!1371 = !DILocation(line: 374, column: 18, scope: !1245, inlinedAt: !1341, atomGroup: 79, atomRank: 2)
!1372 = !DILocation(line: 374, column: 12, scope: !1245, inlinedAt: !1341, atomGroup: 79, atomRank: 1)
!1373 = !DILocation(line: 375, column: 21, scope: !1245, inlinedAt: !1341, atomGroup: 80, atomRank: 2)
!1374 = !DILocation(line: 375, column: 12, scope: !1245, inlinedAt: !1341, atomGroup: 80, atomRank: 1)
!1375 = !DILocation(line: 416, column: 67, scope: !1376)
!1376 = distinct !DILexicalBlock(scope: !1211, file: !66, line: 415, column: 5)
!1377 = !DILocation(line: 416, column: 79, scope: !1376)
!1378 = !DILocation(line: 0, scope: !1245, inlinedAt: !1379)
!1379 = distinct !DILocation(line: 416, column: 9, scope: !1376)
!1380 = !DILocation(line: 372, column: 12, scope: !1245, inlinedAt: !1379, atomGroup: 1, atomRank: 1)
!1381 = distinct !DIAssignID()
!1382 = !DILocation(line: 373, column: 12, scope: !1245, inlinedAt: !1379, atomGroup: 2, atomRank: 1)
!1383 = distinct !DIAssignID()
!1384 = !DILocation(line: 374, column: 18, scope: !1245, inlinedAt: !1379, atomGroup: 3, atomRank: 2)
!1385 = !DILocation(line: 374, column: 12, scope: !1245, inlinedAt: !1379, atomGroup: 3, atomRank: 1)
!1386 = distinct !DIAssignID()
!1387 = !DILocation(line: 375, column: 21, scope: !1245, inlinedAt: !1379, atomGroup: 4, atomRank: 2)
!1388 = !DILocation(line: 375, column: 12, scope: !1245, inlinedAt: !1379, atomGroup: 4, atomRank: 1)
!1389 = distinct !DIAssignID()
!1390 = !DILocation(line: 0, scope: !1269, inlinedAt: !1391)
!1391 = distinct !DILocation(line: 417, column: 9, scope: !1376)
!1392 = !DILocation(line: 364, column: 5, scope: !1269, inlinedAt: !1391)
!1393 = !DILocation(line: 366, column: 22, scope: !1269, inlinedAt: !1391)
!1394 = !DILocation(line: 366, column: 35, scope: !1269, inlinedAt: !1391)
!1395 = !DILocation(line: 366, column: 21, scope: !1269, inlinedAt: !1391)
!1396 = !DILocation(line: 366, column: 5, scope: !1269, inlinedAt: !1391)
!1397 = !DILocation(line: 367, column: 22, scope: !1269, inlinedAt: !1391)
!1398 = !DILocation(line: 367, column: 35, scope: !1269, inlinedAt: !1391)
!1399 = !DILocation(line: 367, column: 21, scope: !1269, inlinedAt: !1391)
!1400 = !DILocation(line: 367, column: 5, scope: !1269, inlinedAt: !1391)
!1401 = !DILocation(line: 368, column: 1, scope: !1269, inlinedAt: !1391)
!1402 = !DILocation(line: 418, column: 67, scope: !1376)
!1403 = !DILocation(line: 418, column: 79, scope: !1376)
!1404 = !DILocation(line: 0, scope: !1245, inlinedAt: !1405)
!1405 = distinct !DILocation(line: 418, column: 9, scope: !1376)
!1406 = !DILocation(line: 372, column: 12, scope: !1245, inlinedAt: !1405, atomGroup: 1, atomRank: 1)
!1407 = distinct !DIAssignID()
!1408 = !DILocation(line: 373, column: 12, scope: !1245, inlinedAt: !1405, atomGroup: 2, atomRank: 1)
!1409 = distinct !DIAssignID()
!1410 = !DILocation(line: 374, column: 18, scope: !1245, inlinedAt: !1405, atomGroup: 3, atomRank: 2)
!1411 = !DILocation(line: 374, column: 12, scope: !1245, inlinedAt: !1405, atomGroup: 3, atomRank: 1)
!1412 = distinct !DIAssignID()
!1413 = !DILocation(line: 375, column: 21, scope: !1245, inlinedAt: !1405, atomGroup: 4, atomRank: 2)
!1414 = !DILocation(line: 375, column: 12, scope: !1245, inlinedAt: !1405, atomGroup: 4, atomRank: 1)
!1415 = distinct !DIAssignID()
!1416 = !DILocation(line: 0, scope: !1269, inlinedAt: !1417)
!1417 = distinct !DILocation(line: 419, column: 9, scope: !1376)
!1418 = !DILocation(line: 364, column: 5, scope: !1269, inlinedAt: !1417)
!1419 = !DILocation(line: 366, column: 22, scope: !1269, inlinedAt: !1417)
!1420 = !DILocation(line: 366, column: 35, scope: !1269, inlinedAt: !1417)
!1421 = !DILocation(line: 366, column: 21, scope: !1269, inlinedAt: !1417)
!1422 = !DILocation(line: 366, column: 5, scope: !1269, inlinedAt: !1417)
!1423 = !DILocation(line: 367, column: 22, scope: !1269, inlinedAt: !1417)
!1424 = !DILocation(line: 367, column: 35, scope: !1269, inlinedAt: !1417)
!1425 = !DILocation(line: 367, column: 21, scope: !1269, inlinedAt: !1417)
!1426 = !DILocation(line: 367, column: 5, scope: !1269, inlinedAt: !1417)
!1427 = !DILocation(line: 368, column: 1, scope: !1269, inlinedAt: !1417)
!1428 = !DILocation(line: 421, column: 5, scope: !1211)
!1429 = !DILocation(line: 422, column: 24, scope: !1211)
!1430 = !DILocation(line: 422, column: 37, scope: !1211)
!1431 = !DILocation(line: 422, column: 5, scope: !1211)
!1432 = !DILocation(line: 423, column: 17, scope: !1211)
!1433 = !DILocation(line: 423, column: 30, scope: !1211)
!1434 = !DILocation(line: 423, column: 16, scope: !1211)
!1435 = !DILocation(line: 423, column: 5, scope: !1211)
!1436 = !DILocation(line: 424, column: 28, scope: !1211, atomGroup: 11, atomRank: 2)
!1437 = !DILocation(line: 424, column: 5, scope: !1211)
!1438 = !DILocation(line: 424, column: 18, scope: !1211)
!1439 = !DILocation(line: 424, column: 26, scope: !1211, atomGroup: 11, atomRank: 1)
!1440 = !DILocation(line: 425, column: 1, scope: !1211)
!1441 = !DILocation(line: 425, column: 1, scope: !1211, atomGroup: 12, atomRank: 1)
!1442 = !DISubprogram(name: "strcpy", scope: !66, file: !66, line: 395, type: !1443, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!1443 = !DISubroutineType(types: !1444)
!1444 = !{!13}
!1445 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !51, file: !51, line: 107, type: !1446, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1446 = !DISubroutineType(types: !1447)
!1447 = !{null, !255, !256, !11, !11}
!1448 = !DISubprogram(name: "Port_pow", scope: !7, file: !7, line: 49, type: !1449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1449 = !DISubroutineType(types: !1450)
!1450 = !{!1451, !1451, !1451}
!1451 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!1452 = !DISubprogram(name: "Sprite_DrawPicture", scope: !51, file: !51, line: 93, type: !1453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1453 = !DISubroutineType(types: !1454)
!1454 = !{null, !1085, !11, !11, !11}
!1455 = !DISubprogram(name: "Flash_Draw", scope: !51, file: !51, line: 102, type: !1167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1456 = !DISubprogram(name: "McFlow_Update", scope: !51, file: !51, line: 153, type: !1457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1457 = !DISubroutineType(types: !1458)
!1458 = !{!11}
!1459 = distinct !DISubprogram(name: "ReplayMenu_WatchCard", scope: !66, file: !66, line: 428, type: !261, scopeLine: 428, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1460, keyInstructions: true)
!1460 = !{!1461}
!1461 = !DILocalVariable(name: "ret", scope: !1459, file: !66, line: 429, type: !11)
!1462 = !DILocation(line: 431, column: 9, scope: !1463)
!1463 = distinct !DILexicalBlock(scope: !1459, file: !66, line: 431, column: 9)
!1464 = !DILocation(line: 431, column: 22, scope: !1463)
!1465 = !DILocation(line: 431, column: 32, scope: !1463, atomGroup: 1, atomRank: 1)
!1466 = !DILocation(line: 440, column: 22, scope: !1467)
!1467 = distinct !DILexicalBlock(scope: !1459, file: !66, line: 440, column: 9)
!1468 = !DILocation(line: 440, column: 28, scope: !1467)
!1469 = !DILocation(line: 440, column: 28, scope: !1467, atomGroup: 8, atomRank: 2)
!1470 = !DILocation(line: 440, column: 28, scope: !1467, atomGroup: 8, atomRank: 1)
!1471 = !DILocation(line: 443, column: 22, scope: !1472)
!1472 = distinct !DILexicalBlock(scope: !1459, file: !66, line: 443, column: 9)
!1473 = !DILocation(line: 443, column: 30, scope: !1472, atomGroup: 10, atomRank: 2)
!1474 = !DILocation(line: 443, column: 30, scope: !1472, atomGroup: 10, atomRank: 1)
!1475 = !DILocation(line: 446, column: 11, scope: !1459, atomGroup: 12, atomRank: 2)
!1476 = !DILocation(line: 0, scope: !1459)
!1477 = !DILocation(line: 447, column: 13, scope: !1478, atomGroup: 13, atomRank: 1)
!1478 = distinct !DILexicalBlock(scope: !1459, file: !66, line: 447, column: 9)
!1479 = !DILocation(line: 452, column: 13, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1481, file: !66, line: 452, column: 13)
!1481 = distinct !DILexicalBlock(scope: !1459, file: !66, line: 450, column: 18)
!1482 = !DILocation(line: 452, column: 26, scope: !1480)
!1483 = !DILocation(line: 452, column: 32, scope: !1480)
!1484 = !DILocation(line: 452, column: 32, scope: !1480, atomGroup: 16, atomRank: 2)
!1485 = !DILocation(line: 452, column: 32, scope: !1480, atomGroup: 16, atomRank: 1)
!1486 = !DILocation(line: 453, column: 13, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1480, file: !66, line: 452, column: 37)
!1488 = !DILocation(line: 454, column: 13, scope: !1487)
!1489 = !DILocation(line: 458, column: 9, scope: !1487)
!1490 = !DILocation(line: 461, column: 15, scope: !1491)
!1491 = distinct !DILexicalBlock(scope: !1481, file: !66, line: 461, column: 13)
!1492 = !DILocation(line: 461, column: 28, scope: !1491)
!1493 = !DILocation(line: 461, column: 34, scope: !1491)
!1494 = !DILocation(line: 461, column: 34, scope: !1491, atomGroup: 19, atomRank: 2)
!1495 = !DILocation(line: 461, column: 39, scope: !1491, atomGroup: 19, atomRank: 1)
!1496 = !DILocation(line: 461, column: 55, scope: !1491)
!1497 = !DILocation(line: 461, column: 60, scope: !1491, atomGroup: 20, atomRank: 2)
!1498 = !DILocation(line: 461, column: 39, scope: !1491, atomGroup: 20, atomRank: 1)
!1499 = !DILocation(line: 462, column: 32, scope: !1500, atomGroup: 21, atomRank: 2)
!1500 = distinct !DILexicalBlock(scope: !1491, file: !66, line: 461, column: 66)
!1501 = !DILocation(line: 462, column: 32, scope: !1500, atomGroup: 21, atomRank: 1)
!1502 = !DILocation(line: 466, column: 9, scope: !1500)
!1503 = !DILocation(line: 0, scope: !1481)
!1504 = !DILocation(line: 469, column: 1, scope: !1459, atomGroup: 24, atomRank: 1)
!1505 = !DISubprogram(name: "McFlow_PollCard", scope: !7, file: !7, line: 47, type: !1457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = distinct !DISubprogram(name: "ReplayMenu_Input", scope: !66, file: !66, line: 487, type: !261, scopeLine: 487, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1507 = !DILocation(line: 488, column: 9, scope: !1508)
!1508 = distinct !DILexicalBlock(scope: !1506, file: !66, line: 488, column: 9)
!1509 = !DILocation(line: 488, column: 22, scope: !1508)
!1510 = !DILocation(line: 488, column: 27, scope: !1508, atomGroup: 1, atomRank: 2)
!1511 = !DILocation(line: 488, column: 32, scope: !1508, atomGroup: 1, atomRank: 1)
!1512 = !DILocation(line: 488, column: 35, scope: !1508)
!1513 = !DILocation(line: 488, column: 35, scope: !1508, atomGroup: 2, atomRank: 2)
!1514 = !DILocation(line: 491, column: 11, scope: !1515)
!1515 = distinct !DILexicalBlock(scope: !1506, file: !66, line: 491, column: 9)
!1516 = !DILocation(line: 488, column: 32, scope: !1508, atomGroup: 2, atomRank: 1)
!1517 = !DILocation(line: 489, column: 22, scope: !1518)
!1518 = distinct !DILexicalBlock(scope: !1508, file: !66, line: 488, column: 54)
!1519 = !DILocation(line: 489, column: 27, scope: !1518, atomGroup: 3, atomRank: 1)
!1520 = !DILocation(line: 490, column: 5, scope: !1518)
!1521 = !DILocation(line: 491, column: 33, scope: !1515)
!1522 = !DILocation(line: 491, column: 39, scope: !1515)
!1523 = !DILocation(line: 491, column: 39, scope: !1515, atomGroup: 4, atomRank: 2)
!1524 = !DILocation(line: 491, column: 9, scope: !1515, atomGroup: 4, atomRank: 1)
!1525 = !DILocation(line: 494, column: 22, scope: !1526)
!1526 = distinct !DILexicalBlock(scope: !1506, file: !66, line: 494, column: 9)
!1527 = !DILocation(line: 494, column: 28, scope: !1526)
!1528 = !DILocation(line: 494, column: 28, scope: !1526, atomGroup: 6, atomRank: 2)
!1529 = !DILocation(line: 494, column: 28, scope: !1526, atomGroup: 6, atomRank: 1)
!1530 = !DILocation(line: 497, column: 40, scope: !1531)
!1531 = distinct !DILexicalBlock(scope: !1506, file: !66, line: 497, column: 9)
!1532 = !DILocation(line: 497, column: 52, scope: !1531)
!1533 = !DILocation(line: 497, column: 58, scope: !1531)
!1534 = !DILocation(line: 497, column: 58, scope: !1531, atomGroup: 8, atomRank: 2)
!1535 = !DILocation(line: 497, column: 58, scope: !1531, atomGroup: 8, atomRank: 1)
!1536 = !DILocation(line: 500, column: 22, scope: !1537)
!1537 = distinct !DILexicalBlock(scope: !1506, file: !66, line: 500, column: 9)
!1538 = !DILocation(line: 500, column: 30, scope: !1537, atomGroup: 10, atomRank: 2)
!1539 = !DILocation(line: 500, column: 30, scope: !1537, atomGroup: 10, atomRank: 1)
!1540 = !DILocation(line: 503, column: 22, scope: !1541)
!1541 = distinct !DILexicalBlock(scope: !1506, file: !66, line: 503, column: 9)
!1542 = !DILocation(line: 503, column: 27, scope: !1541, atomGroup: 12, atomRank: 2)
!1543 = !DILocation(line: 503, column: 27, scope: !1541, atomGroup: 12, atomRank: 1)
!1544 = !DILocation(line: 506, column: 17, scope: !1545)
!1545 = distinct !DILexicalBlock(scope: !1506, file: !66, line: 506, column: 9)
!1546 = !DILocation(line: 506, column: 28, scope: !1545)
!1547 = !DILocation(line: 506, column: 28, scope: !1545, atomGroup: 14, atomRank: 2)
!1548 = !DILocation(line: 506, column: 28, scope: !1545, atomGroup: 14, atomRank: 1)
!1549 = !DILocation(line: 507, column: 22, scope: !1550)
!1550 = distinct !DILexicalBlock(scope: !1545, file: !66, line: 506, column: 42)
!1551 = !DILocation(line: 507, column: 28, scope: !1550)
!1552 = !DILocation(line: 507, column: 28, scope: !1550, atomGroup: 15, atomRank: 2)
!1553 = !DILocation(line: 507, column: 28, scope: !1550, atomGroup: 15, atomRank: 1)
!1554 = !DILocation(line: 508, column: 37, scope: !1555)
!1555 = distinct !DILexicalBlock(scope: !1550, file: !66, line: 508, column: 13)
!1556 = !DILocation(line: 508, column: 50, scope: !1555)
!1557 = !DILocation(line: 508, column: 36, scope: !1555)
!1558 = !DILocalVariable(name: "cursor", arg: 1, scope: !1559, file: !66, line: 472, type: !1092)
!1559 = distinct !DISubprogram(name: "ReplayMenu_ClampCursor", scope: !66, file: !66, line: 472, type: !1560, scopeLine: 472, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1562, keyInstructions: true)
!1560 = !DISubroutineType(types: !1561)
!1561 = !{!11, !1092}
!1562 = !{!1558, !1563}
!1563 = !DILocalVariable(name: "max", scope: !1559, file: !66, line: 473, type: !11)
!1564 = !DILocation(line: 0, scope: !1559, inlinedAt: !1565)
!1565 = distinct !DILocation(line: 508, column: 13, scope: !1555)
!1566 = !DILocation(line: 475, column: 9, scope: !1567, inlinedAt: !1565)
!1567 = distinct !DILexicalBlock(scope: !1559, file: !66, line: 475, column: 9)
!1568 = !DILocation(line: 475, column: 17, scope: !1567, inlinedAt: !1565, atomGroup: 2, atomRank: 2)
!1569 = !DILocation(line: 475, column: 17, scope: !1567, inlinedAt: !1565, atomGroup: 2, atomRank: 1)
!1570 = !DILocation(line: 479, column: 17, scope: !1571, inlinedAt: !1565, atomGroup: 5, atomRank: 2)
!1571 = distinct !DILexicalBlock(scope: !1559, file: !66, line: 479, column: 9)
!1572 = !DILocation(line: 479, column: 17, scope: !1571, inlinedAt: !1565, atomGroup: 5, atomRank: 1)
!1573 = !DILocation(line: 508, column: 13, scope: !1555, atomGroup: 84, atomRank: 1)
!1574 = !DILocation(line: 509, column: 13, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1555, file: !66, line: 508, column: 59)
!1576 = !DILocation(line: 510, column: 13, scope: !1575)
!1577 = !DILocation(line: 511, column: 30, scope: !1575)
!1578 = !DILocation(line: 511, column: 43, scope: !1575)
!1579 = !DILocation(line: 511, column: 29, scope: !1575)
!1580 = !DILocation(line: 511, column: 13, scope: !1575)
!1581 = !DILocation(line: 512, column: 9, scope: !1575)
!1582 = !DILocation(line: 513, column: 35, scope: !1583)
!1583 = distinct !DILexicalBlock(scope: !1545, file: !66, line: 513, column: 16)
!1584 = !DILocation(line: 513, column: 35, scope: !1583, atomGroup: 17, atomRank: 2)
!1585 = !DILocation(line: 513, column: 35, scope: !1583, atomGroup: 17, atomRank: 1)
!1586 = !DILocation(line: 514, column: 22, scope: !1587)
!1587 = distinct !DILexicalBlock(scope: !1583, file: !66, line: 513, column: 49)
!1588 = !DILocation(line: 514, column: 28, scope: !1587)
!1589 = !DILocation(line: 514, column: 28, scope: !1587, atomGroup: 18, atomRank: 2)
!1590 = !DILocation(line: 514, column: 28, scope: !1587, atomGroup: 18, atomRank: 1)
!1591 = !DILocation(line: 515, column: 37, scope: !1592)
!1592 = distinct !DILexicalBlock(scope: !1587, file: !66, line: 515, column: 13)
!1593 = !DILocation(line: 515, column: 50, scope: !1592)
!1594 = !DILocation(line: 515, column: 36, scope: !1592)
!1595 = !DILocation(line: 0, scope: !1559, inlinedAt: !1596)
!1596 = distinct !DILocation(line: 515, column: 13, scope: !1592)
!1597 = !DILocation(line: 475, column: 9, scope: !1567, inlinedAt: !1596)
!1598 = !DILocation(line: 475, column: 17, scope: !1567, inlinedAt: !1596, atomGroup: 2, atomRank: 2)
!1599 = !DILocation(line: 475, column: 17, scope: !1567, inlinedAt: !1596, atomGroup: 2, atomRank: 1)
!1600 = !DILocation(line: 479, column: 17, scope: !1571, inlinedAt: !1596, atomGroup: 5, atomRank: 2)
!1601 = !DILocation(line: 479, column: 17, scope: !1571, inlinedAt: !1596, atomGroup: 5, atomRank: 1)
!1602 = !DILocation(line: 515, column: 13, scope: !1592, atomGroup: 85, atomRank: 1)
!1603 = !DILocation(line: 516, column: 13, scope: !1604)
!1604 = distinct !DILexicalBlock(scope: !1592, file: !66, line: 515, column: 59)
!1605 = !DILocation(line: 517, column: 13, scope: !1604)
!1606 = !DILocation(line: 518, column: 30, scope: !1604)
!1607 = !DILocation(line: 518, column: 43, scope: !1604)
!1608 = !DILocation(line: 518, column: 29, scope: !1604)
!1609 = !DILocation(line: 518, column: 13, scope: !1604)
!1610 = !DILocation(line: 519, column: 9, scope: !1604)
!1611 = !DILocation(line: 520, column: 24, scope: !1612)
!1612 = distinct !DILexicalBlock(scope: !1583, file: !66, line: 520, column: 16)
!1613 = !DILocation(line: 520, column: 36, scope: !1612)
!1614 = !DILocation(line: 520, column: 36, scope: !1612, atomGroup: 20, atomRank: 2)
!1615 = !DILocation(line: 520, column: 36, scope: !1612, atomGroup: 20, atomRank: 1)
!1616 = !DILocation(line: 521, column: 56, scope: !1617)
!1617 = distinct !DILexicalBlock(scope: !1618, file: !66, line: 521, column: 13)
!1618 = distinct !DILexicalBlock(scope: !1612, file: !66, line: 520, column: 50)
!1619 = !DILocation(line: 521, column: 68, scope: !1617)
!1620 = !DILocation(line: 521, column: 68, scope: !1617, atomGroup: 21, atomRank: 2)
!1621 = !DILocation(line: 521, column: 68, scope: !1617, atomGroup: 21, atomRank: 1)
!1622 = !DILocation(line: 523, column: 31, scope: !1623, atomGroup: 22, atomRank: 1)
!1623 = distinct !DILexicalBlock(scope: !1617, file: !66, line: 521, column: 73)
!1624 = !DILocation(line: 524, column: 13, scope: !1623)
!1625 = !DILocation(line: 525, column: 28, scope: !1623)
!1626 = !DILocation(line: 525, column: 41, scope: !1623)
!1627 = !DILocation(line: 525, column: 13, scope: !1623)
!1628 = !DILocation(line: 526, column: 13, scope: !1623)
!1629 = !DILocation(line: 527, column: 13, scope: !1623)
!1630 = !DILocation(line: 528, column: 13, scope: !1623)
!1631 = !DILocation(line: 529, column: 9, scope: !1623)
!1632 = !DILocation(line: 529, column: 63, scope: !1633)
!1633 = distinct !DILexicalBlock(scope: !1617, file: !66, line: 529, column: 20)
!1634 = !DILocation(line: 529, column: 83, scope: !1633)
!1635 = !DILocation(line: 529, column: 20, scope: !1633)
!1636 = !DILocation(line: 529, column: 91, scope: !1633)
!1637 = !DILocation(line: 529, column: 97, scope: !1633)
!1638 = !DILocation(line: 529, column: 97, scope: !1633, atomGroup: 23, atomRank: 2)
!1639 = !DILocation(line: 529, column: 97, scope: !1633, atomGroup: 23, atomRank: 1)
!1640 = !DILocation(line: 531, column: 31, scope: !1641, atomGroup: 24, atomRank: 1)
!1641 = distinct !DILexicalBlock(scope: !1633, file: !66, line: 529, column: 102)
!1642 = !DILocation(line: 532, column: 13, scope: !1641)
!1643 = !DILocation(line: 533, column: 28, scope: !1641)
!1644 = !DILocation(line: 533, column: 41, scope: !1641)
!1645 = !DILocation(line: 533, column: 13, scope: !1641)
!1646 = !DILocation(line: 534, column: 13, scope: !1641)
!1647 = !DILocation(line: 535, column: 13, scope: !1641)
!1648 = !DILocation(line: 536, column: 13, scope: !1641)
!1649 = !DILocation(line: 537, column: 9, scope: !1641)
!1650 = !DILocation(line: 538, column: 13, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1633, file: !66, line: 537, column: 16)
!1652 = !DILocation(line: 540, column: 36, scope: !1653)
!1653 = distinct !DILexicalBlock(scope: !1612, file: !66, line: 540, column: 16)
!1654 = !DILocation(line: 540, column: 36, scope: !1653, atomGroup: 25, atomRank: 2)
!1655 = !DILocation(line: 540, column: 36, scope: !1653, atomGroup: 25, atomRank: 1)
!1656 = !DILocation(line: 541, column: 56, scope: !1657)
!1657 = distinct !DILexicalBlock(scope: !1658, file: !66, line: 541, column: 13)
!1658 = distinct !DILexicalBlock(scope: !1653, file: !66, line: 540, column: 50)
!1659 = !DILocation(line: 541, column: 68, scope: !1657)
!1660 = !DILocation(line: 541, column: 68, scope: !1657, atomGroup: 26, atomRank: 2)
!1661 = !DILocation(line: 541, column: 68, scope: !1657, atomGroup: 26, atomRank: 1)
!1662 = !DILocation(line: 542, column: 31, scope: !1663, atomGroup: 27, atomRank: 1)
!1663 = distinct !DILexicalBlock(scope: !1657, file: !66, line: 541, column: 73)
!1664 = !DILocation(line: 543, column: 13, scope: !1663)
!1665 = !DILocation(line: 544, column: 13, scope: !1663)
!1666 = !DILocation(line: 545, column: 9, scope: !1663)
!1667 = !DILocation(line: 546, column: 32, scope: !1668, atomGroup: 28, atomRank: 2)
!1668 = distinct !DILexicalBlock(scope: !1657, file: !66, line: 545, column: 16)
!1669 = !DILocation(line: 546, column: 32, scope: !1668, atomGroup: 28, atomRank: 1)
!1670 = !DILocation(line: 547, column: 13, scope: !1668)
!1671 = !DILocation(line: 547, column: 26, scope: !1668)
!1672 = !DILocation(line: 547, column: 33, scope: !1668, atomGroup: 29, atomRank: 1)
!1673 = !DILocation(line: 549, column: 9, scope: !1658)
!1674 = !DILocation(line: 550, column: 5, scope: !1658)
!1675 = !DILocation(line: 551, column: 1, scope: !1506, atomGroup: 30, atomRank: 1)
!1676 = !DISubprogram(name: "Dialog_IsClosed", scope: !7, file: !7, line: 37, type: !1457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1677 = !DISubprogram(name: "Snd_PlaySe", scope: !7, file: !7, line: 9, type: !1678, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1678 = !DISubroutineType(types: !1679)
!1679 = !{!11, !61, !11}
!1680 = !DISubprogram(name: "Flash_GotoLabel", scope: !51, file: !51, line: 104, type: !1681, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1681 = !DISubroutineType(types: !1682)
!1682 = !{null, !255, !230, !11}
!1683 = !DISubprogram(name: "McFlow_SetSlot", scope: !7, file: !7, line: 46, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1684 = distinct !DISubprogram(name: "ReplayMenu_CheckLeave", scope: !66, file: !66, line: 554, type: !1560, scopeLine: 554, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1685, keyInstructions: true)
!1685 = !{!1686}
!1686 = !DILocalVariable(name: "result", arg: 1, scope: !1684, file: !66, line: 554, type: !1092)
!1687 = !DILocation(line: 0, scope: !1684)
!1688 = !DILocation(line: 555, column: 10, scope: !1689)
!1689 = distinct !DILexicalBlock(scope: !1684, file: !66, line: 555, column: 9)
!1690 = !DILocation(line: 555, column: 23, scope: !1689)
!1691 = !DILocation(line: 555, column: 29, scope: !1689)
!1692 = !DILocation(line: 555, column: 29, scope: !1689, atomGroup: 1, atomRank: 2)
!1693 = !DILocation(line: 555, column: 34, scope: !1689, atomGroup: 1, atomRank: 1)
!1694 = !DILocation(line: 555, column: 50, scope: !1689)
!1695 = !DILocation(line: 555, column: 55, scope: !1689, atomGroup: 2, atomRank: 2)
!1696 = !DILocation(line: 555, column: 34, scope: !1689, atomGroup: 2, atomRank: 1)
!1697 = !DILocation(line: 556, column: 34, scope: !1698)
!1698 = distinct !DILexicalBlock(scope: !1699, file: !66, line: 556, column: 13)
!1699 = distinct !DILexicalBlock(scope: !1689, file: !66, line: 555, column: 61)
!1700 = !DILocation(line: 556, column: 34, scope: !1698, atomGroup: 3, atomRank: 2)
!1701 = !DILocation(line: 556, column: 13, scope: !1698, atomGroup: 3, atomRank: 1)
!1702 = !DILocation(line: 557, column: 32, scope: !1703, atomGroup: 4, atomRank: 2)
!1703 = distinct !DILexicalBlock(scope: !1698, file: !66, line: 556, column: 40)
!1704 = !DILocation(line: 557, column: 32, scope: !1703, atomGroup: 4, atomRank: 1)
!1705 = !DILocation(line: 558, column: 30, scope: !1703)
!1706 = !DILocation(line: 558, column: 43, scope: !1703)
!1707 = !DILocation(line: 558, column: 29, scope: !1703)
!1708 = !DILocation(line: 558, column: 13, scope: !1703)
!1709 = !DILocation(line: 559, column: 13, scope: !1703)
!1710 = !DILocation(line: 561, column: 15, scope: !1711)
!1711 = distinct !DILexicalBlock(scope: !1699, file: !66, line: 561, column: 13)
!1712 = !DILocation(line: 560, column: 9, scope: !1703)
!1713 = !DILocation(line: 561, column: 28, scope: !1711)
!1714 = !DILocation(line: 561, column: 13, scope: !1711)
!1715 = !DILocation(line: 561, column: 13, scope: !1711, atomGroup: 5, atomRank: 2)
!1716 = !DILocation(line: 561, column: 13, scope: !1711, atomGroup: 5, atomRank: 1)
!1717 = !DILocation(line: 561, column: 34, scope: !1711, atomGroup: 6, atomRank: 2)
!1718 = !DILocation(line: 561, column: 34, scope: !1711, atomGroup: 6, atomRank: 1)
!1719 = !DILocation(line: 562, column: 23, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1711, file: !66, line: 561, column: 40)
!1721 = !DILocation(line: 562, column: 36, scope: !1720)
!1722 = !DILocation(line: 562, column: 36, scope: !1720, atomGroup: 7, atomRank: 2)
!1723 = !DILocation(line: 562, column: 21, scope: !1720, atomGroup: 7, atomRank: 1)
!1724 = !DILocation(line: 563, column: 71, scope: !1720)
!1725 = !DILocation(line: 563, column: 84, scope: !1720)
!1726 = !DILocation(line: 563, column: 84, scope: !1720, atomGroup: 8, atomRank: 2)
!1727 = !DILocation(line: 563, column: 44, scope: !1720)
!1728 = !DILocation(line: 563, column: 56, scope: !1720)
!1729 = !DILocation(line: 563, column: 69, scope: !1720, atomGroup: 8, atomRank: 1)
!1730 = !DILocation(line: 564, column: 13, scope: !1720, atomGroup: 9, atomRank: 1)
!1731 = !DILocation(line: 566, column: 13, scope: !1732)
!1732 = distinct !DILexicalBlock(scope: !1699, file: !66, line: 566, column: 13)
!1733 = !DILocation(line: 566, column: 13, scope: !1732, atomGroup: 10, atomRank: 2)
!1734 = !DILocation(line: 566, column: 13, scope: !1732, atomGroup: 10, atomRank: 1)
!1735 = !DILocation(line: 567, column: 13, scope: !1736)
!1736 = distinct !DILexicalBlock(scope: !1732, file: !66, line: 566, column: 38)
!1737 = !DILocation(line: 568, column: 9, scope: !1736)
!1738 = !DILocation(line: 571, column: 1, scope: !1684, atomGroup: 12, atomRank: 1)
!1739 = !DISubprogram(name: "ColorFade_StartOut", scope: !51, file: !51, line: 140, type: !1740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1740 = !DISubroutineType(types: !1741)
!1741 = !{null, !11, !11, !11, !11}
!1742 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !51, file: !51, line: 145, type: !1457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1743 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !51, file: !51, line: 129, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1744 = distinct !DISubprogram(name: "ReplayMenu_Run", scope: !66, file: !66, line: 578, type: !425, scopeLine: 578, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1745, keyInstructions: true)
!1745 = !{!1746, !1747}
!1746 = !DILocalVariable(name: "section", arg: 1, scope: !1744, file: !66, line: 578, type: !11)
!1747 = !DILocalVariable(name: "result", scope: !1744, file: !66, line: 579, type: !11)
!1748 = distinct !DIAssignID()
!1749 = !DILocation(line: 0, scope: !1744)
!1750 = !DILocation(line: 579, column: 5, scope: !1744)
!1751 = !DILocation(line: 581, column: 5, scope: !1744)
!1752 = !DILocation(line: 582, column: 5, scope: !1744)
!1753 = !DILocation(line: 584, column: 9, scope: !1754)
!1754 = distinct !DILexicalBlock(scope: !1744, file: !66, line: 583, column: 15)
!1755 = !DILocation(line: 585, column: 9, scope: !1754)
!1756 = !DILocation(line: 586, column: 9, scope: !1754)
!1757 = !DILocation(line: 587, column: 9, scope: !1754)
!1758 = !DILocation(line: 588, column: 9, scope: !1754)
!1759 = !DILocation(line: 589, column: 9, scope: !1754)
!1760 = !DILocation(line: 590, column: 9, scope: !1754)
!1761 = !DILocation(line: 591, column: 9, scope: !1754)
!1762 = !DILocation(line: 592, column: 9, scope: !1754)
!1763 = !DILocation(line: 593, column: 9, scope: !1754)
!1764 = !DILocation(line: 594, column: 13, scope: !1765)
!1765 = distinct !DILexicalBlock(scope: !1754, file: !66, line: 594, column: 13)
!1766 = !DILocation(line: 594, column: 13, scope: !1765, atomGroup: 86, atomRank: 2)
!1767 = !DILocation(line: 594, column: 13, scope: !1765, atomGroup: 86, atomRank: 1)
!1768 = !DILocation(line: 597, column: 9, scope: !1754)
!1769 = !DILocation(line: 598, column: 9, scope: !1754)
!1770 = !DILocation(line: 594, column: 13, scope: !1765, atomGroup: 1, atomRank: 2)
!1771 = !DILocation(line: 594, column: 13, scope: !1765, atomGroup: 1, atomRank: 1)
!1772 = distinct !{!1772, !1773, !1774}
!1773 = !DILocation(line: 583, column: 5, scope: !1744)
!1774 = !DILocation(line: 599, column: 5, scope: !1744)
!1775 = !DILocation(line: 347, column: 5, scope: !1171, inlinedAt: !1776)
!1776 = distinct !DILocation(line: 600, column: 5, scope: !1744)
!1777 = !DILocation(line: 348, column: 5, scope: !1171, inlinedAt: !1776)
!1778 = !DILocation(line: 0, scope: !1171, inlinedAt: !1776)
!1779 = !DILocation(line: 350, column: 24, scope: !1178, inlinedAt: !1776)
!1780 = !DILocation(line: 350, column: 37, scope: !1178, inlinedAt: !1776)
!1781 = !DILocation(line: 350, column: 23, scope: !1178, inlinedAt: !1776)
!1782 = !DILocation(line: 350, column: 9, scope: !1178, inlinedAt: !1776)
!1783 = !DILocation(line: 352, column: 9, scope: !1184, inlinedAt: !1776)
!1784 = !DILocation(line: 352, column: 22, scope: !1184, inlinedAt: !1776)
!1785 = !DILocation(line: 352, column: 26, scope: !1184, inlinedAt: !1776, atomGroup: 6, atomRank: 2)
!1786 = !DILocation(line: 352, column: 26, scope: !1184, inlinedAt: !1776, atomGroup: 6, atomRank: 1)
!1787 = !DILocation(line: 353, column: 19, scope: !1189, inlinedAt: !1776)
!1788 = !DILocation(line: 353, column: 9, scope: !1189, inlinedAt: !1776)
!1789 = !DILocation(line: 354, column: 9, scope: !1189, inlinedAt: !1776)
!1790 = !DILocation(line: 354, column: 22, scope: !1189, inlinedAt: !1776)
!1791 = !DILocation(line: 354, column: 26, scope: !1189, inlinedAt: !1776, atomGroup: 7, atomRank: 1)
!1792 = !DILocation(line: 356, column: 9, scope: !1195, inlinedAt: !1776)
!1793 = !DILocation(line: 355, column: 5, scope: !1189, inlinedAt: !1776)
!1794 = !DILocation(line: 356, column: 21, scope: !1195, inlinedAt: !1776, atomGroup: 8, atomRank: 2)
!1795 = !DILocation(line: 356, column: 21, scope: !1195, inlinedAt: !1776, atomGroup: 8, atomRank: 1)
!1796 = !DILocation(line: 357, column: 19, scope: !1200, inlinedAt: !1776)
!1797 = !DILocation(line: 357, column: 9, scope: !1200, inlinedAt: !1776)
!1798 = !DILocation(line: 358, column: 21, scope: !1200, inlinedAt: !1776, atomGroup: 9, atomRank: 1)
!1799 = !DILocation(line: 359, column: 5, scope: !1200, inlinedAt: !1776)
!1800 = !DILocation(line: 601, column: 5, scope: !1744)
!1801 = !DILocation(line: 602, column: 40, scope: !1802)
!1802 = distinct !DILexicalBlock(scope: !1744, file: !66, line: 602, column: 9)
!1803 = !DILocation(line: 602, column: 52, scope: !1802)
!1804 = !DILocation(line: 602, column: 64, scope: !1802)
!1805 = !DILocation(line: 602, column: 64, scope: !1802, atomGroup: 3, atomRank: 2)
!1806 = !DILocation(line: 602, column: 64, scope: !1802, atomGroup: 3, atomRank: 1)
!1807 = !DILocation(line: 603, column: 64, scope: !1808, atomGroup: 4, atomRank: 2)
!1808 = distinct !DILexicalBlock(scope: !1802, file: !66, line: 602, column: 69)
!1809 = !DILocation(line: 603, column: 64, scope: !1808, atomGroup: 4, atomRank: 1)
!1810 = !DILocation(line: 604, column: 5, scope: !1808)
!1811 = !DILocation(line: 605, column: 12, scope: !1744, atomGroup: 6, atomRank: 2)
!1812 = !DILocation(line: 606, column: 1, scope: !1744)
!1813 = !DILocation(line: 605, column: 5, scope: !1744, atomGroup: 6, atomRank: 1)
!1814 = !DISubprogram(name: "ColorFade_StartIn", scope: !51, file: !51, line: 139, type: !1740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1815 = !DISubprogram(name: "Gfx_BeginFrame", scope: !51, file: !51, line: 133, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1816 = !DISubprogram(name: "Pad_Update", scope: !1817, file: !1817, line: 145, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1817 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!1818 = !DISubprogram(name: "ColorFade_Update", scope: !51, file: !51, line: 141, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1819 = !DISubprogram(name: "Snd_Update", scope: !51, file: !51, line: 131, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1820 = !DISubprogram(name: "ColorFade_Draw", scope: !51, file: !51, line: 142, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1821 = !DISubprogram(name: "Gfx_EndFrame", scope: !51, file: !51, line: 134, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1822 = !DISubprogram(name: "Dma_Flush", scope: !51, file: !51, line: 135, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1823 = !DISubprogram(name: "File_Stub264D90", scope: !51, file: !51, line: 137, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1824 = !DISubprogram(name: "Dma_ResetBuffers", scope: !51, file: !51, line: 136, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1825 = !DISubprogram(name: "Flash_ClipSetUv", scope: !51, file: !51, line: 108, type: !1826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1826 = !DISubroutineType(types: !1827)
!1827 = !{null, !255, !256, !1248}

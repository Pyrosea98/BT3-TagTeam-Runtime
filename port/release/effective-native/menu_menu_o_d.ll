; ModuleID = '/tmp/bt3/src/menu/menu_o_d.c'
source_filename = "/tmp/bt3/src/menu/menu_o_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MisSelDef = type { i32, i32, i32, i32, i32, i32, i32, i32, [5 x i32] }
%struct.MisSelOpp = type { i32, i32, i32, i32, [7 x i32] }
%struct.MTextBox = type { [140 x i8] }
%struct.UoMissionRec = type { i8, i8, i8, i8, i8, [3 x i8], i32 }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }
%struct.Mission100View = type { i32, i32, i32, i32, i32, i32, i32, i32, [5 x i32], [5 x i32], [5 x i32], [5 x i32], i32, i32, [3 x i32], [1800 x i8], [5 x [160 x i8]], [192 x i8], [192 x i8] }

@gMisSel = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMisSelFaceTex = dso_local local_unnamed_addr global [5 x i32] [i32 19, i32 22, i32 23, i32 24, i32 25], align 16, !dbg !107
@.str = private unnamed_addr constant [20 x i8] c"mc_window_plate%02d\00", align 1, !dbg !110
@.str.1 = private unnamed_addr constant [12 x i8] c"mc_rankmoji\00", align 1, !dbg !116
@.str.2 = private unnamed_addr constant [8 x i8] c"mc_rank\00", align 1, !dbg !121
@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc3 = external local_unnamed_addr global i32, align 4
@gSaveData = external local_unnamed_addr global i32, align 4
@.str.3 = private unnamed_addr constant [14 x i8] c"mc_guide_17go\00", align 1, !dbg !124
@.str.4 = private unnamed_addr constant [18 x i8] c"mc_guide_17go_eye\00", align 1, !dbg !129
@.str.5 = private unnamed_addr constant [20 x i8] c"mc_guide_17go_mouth\00", align 1, !dbg !134
@.str.6 = private unnamed_addr constant [15 x i8] c"mc_pt_suji%02d\00", align 1, !dbg !136
@.str.7 = private unnamed_addr constant [14 x i8] c"mc_yajirusi_r\00", align 1, !dbg !141
@.str.8 = private unnamed_addr constant [14 x i8] c"mc_yajirusi_l\00", align 1, !dbg !143
@.str.9 = private unnamed_addr constant [21 x i8] c"mc_window_text_off%d\00", align 1, !dbg !145
@.str.10 = private unnamed_addr constant [18 x i8] c"mc_window_text1_0\00", align 1, !dbg !150
@.str.11 = private unnamed_addr constant [17 x i8] c"mc_missionkari01\00", align 1, !dbg !152
@.str.12 = private unnamed_addr constant [17 x i8] c"mc_missionkari02\00", align 1, !dbg !157
@.str.13 = private unnamed_addr constant [19 x i8] c"mc_mission_plate01\00", align 1, !dbg !159
@.str.14 = private unnamed_addr constant [21 x i8] c"mc_misson_plate_text\00", align 1, !dbg !164
@.str.15 = private unnamed_addr constant [17 x i8] c"mc_time_suji%02d\00", align 1, !dbg !166
@.str.16 = private unnamed_addr constant [15 x i8] c"mc_time_text02\00", align 1, !dbg !168
@.str.17 = private unnamed_addr constant [18 x i8] c"mc_score_suji%02d\00", align 1, !dbg !170
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.18 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !172
@.str.19 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !174
@.str.20 = private unnamed_addr constant [12 x i8] c"fl_rank_out\00", align 1, !dbg !179
@.str.21 = private unnamed_addr constant [19 x i8] c"fl_mission_%02d_in\00", align 1, !dbg !181
@.str.22 = private unnamed_addr constant [26 x i8] c"fl_mission100_menu_cansel\00", align 1, !dbg !183
@.str.23 = private unnamed_addr constant [11 x i8] c"fl_rank_in\00", align 1, !dbg !188
@.str.24 = private unnamed_addr constant [23 x i8] c"fl_mission_%02d_cansel\00", align 1, !dbg !193
@switch.table.MisSel_SetupBattle = private unnamed_addr constant [11 x i32] [i32 1, i32 2, i32 3, i32 4, i32 0, i32 0, i32 5, i32 5, i32 0, i32 0, i32 5], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_SetRank(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !265 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !292
    #dbg_assign(i1 poison, !271, !DIExpression(), !292, ptr %3, !DIExpression(), !293)
  %4 = alloca [64 x i8], align 16, !DIAssignID !294
    #dbg_assign(i1 poison, !277, !DIExpression(), !294, ptr %4, !DIExpression(), !293)
  %5 = alloca %struct.MFlashUv, align 4, !DIAssignID !295
    #dbg_assign(i1 poison, !281, !DIExpression(), !295, ptr %5, !DIExpression(), !293)
    #dbg_value(i32 %0, !269, !DIExpression(), !293)
    #dbg_value(i32 %1, !270, !DIExpression(), !293)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !296
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !297
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !298
  %6 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !299
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1008, !dbg !300
    #dbg_value(ptr addrspace(271) %7, !290, !DIExpression(), !293)
  %8 = shl nsw i32 %1, 5, !dbg !301
  store i32 %8, ptr %5, align 4, !dbg !302, !DIAssignID !303
    #dbg_assign(i32 %8, !281, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !303, ptr %5, !DIExpression(), !293)
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !304
  store i32 0, ptr %9, align 4, !dbg !305, !DIAssignID !306
    #dbg_assign(i32 0, !281, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !306, ptr %9, !DIExpression(), !293)
  %10 = add nsw i32 %8, 32, !dbg !307
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !308
  store i32 %10, ptr %11, align 4, !dbg !309, !DIAssignID !310
    #dbg_assign(i32 %10, !281, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !310, ptr %11, !DIExpression(), !293)
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !311
  store i32 32, ptr %12, align 4, !dbg !312, !DIAssignID !313
    #dbg_assign(i32 32, !281, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !313, ptr %12, !DIExpression(), !293)
  %13 = add nsw i32 %0, 1, !dbg !314
  %14 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str, i32 noundef %13) #5, !dbg !315
  %15 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !316
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %4, ptr noundef nonnull @.str.1, ptr noundef nonnull %3) #5, !dbg !317
  call void @Flash_ClipSetUv(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull %5) #5, !dbg !318
  %16 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !319
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 1216, !dbg !321
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !319
  %19 = icmp eq i32 %0, %18, !dbg !322
  br i1 %19, label %20, label %23, !dbg !323

20:                                               ; preds = %2
  %21 = shl nsw i32 %1, 6, !dbg !324
  store i32 %21, ptr %5, align 4, !dbg !326, !DIAssignID !327
    #dbg_assign(i32 %21, !281, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !327, ptr %5, !DIExpression(), !293)
  store i32 0, ptr %9, align 4, !dbg !328, !DIAssignID !329
    #dbg_assign(i32 0, !281, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !329, ptr %9, !DIExpression(), !293)
  %22 = add nsw i32 %21, 64, !dbg !330
  store i32 %22, ptr %11, align 4, !dbg !331, !DIAssignID !332
    #dbg_assign(i32 %22, !281, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !332, ptr %11, !DIExpression(), !293)
  store i32 64, ptr %12, align 4, !dbg !333, !DIAssignID !334
    #dbg_assign(i32 64, !281, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !334, ptr %12, !DIExpression(), !293)
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %3) #5, !dbg !335
  call void @Flash_ClipSetUv(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull %5) #5, !dbg !336
  br label %23, !dbg !337

23:                                               ; preds = %20, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !338
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !338
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !338
  ret void, !dbg !339
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !340 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !346 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !351 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_SetupBattle() local_unnamed_addr #0 !dbg !355 {
  %1 = alloca [8 x i16], align 16, !DIAssignID !379
    #dbg_assign(i1 poison, !359, !DIExpression(), !379, ptr %1, !DIExpression(), !380)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !381
  %2 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !382
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1000, !dbg !383
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !383
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1284, !dbg !384
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !384
  %7 = getelementptr inbounds %struct.MisSelDef, ptr addrspace(271) %4, i32 %6, !dbg !385
    #dbg_value(ptr addrspace(271) %7, !362, !DIExpression(), !380)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !386
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !386
  %10 = icmp ne i32 %9, 0, !dbg !387
  %11 = zext i1 %10 to i32, !dbg !388
    #dbg_value(i32 %11, !361, !DIExpression(), !380)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !389
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !389
  %14 = icmp ne i32 %13, 0, !dbg !390
  %15 = zext i1 %14 to i32, !dbg !391
    #dbg_value(i32 %15, !360, !DIExpression(), !380)
  %16 = load i32, ptr addrspace(271) %7, align 4, !dbg !392
    #dbg_value(i32 %16, !363, !DIExpression(), !380)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !393
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !394
    #dbg_value(i32 %18, !364, !DIExpression(), !380)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !395
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !396
    #dbg_value(i32 %20, !365, !DIExpression(), !380)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !397
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !398
    #dbg_value(i32 %22, !366, !DIExpression(), !380)
  %23 = icmp eq i32 %16, 998, !dbg !399
  br i1 %23, label %24, label %26, !dbg !401

24:                                               ; preds = %0
  %25 = tail call i32 @Rand_Range(i32 noundef 8) #5, !dbg !402
    #dbg_value(i32 %25, !363, !DIExpression(), !380)
  br label %26, !dbg !404

26:                                               ; preds = %24, %0
  %27 = phi i32 [ %25, %24 ], [ %16, %0 ], !dbg !380
    #dbg_value(i32 %27, !363, !DIExpression(), !380)
  %28 = icmp eq i32 %20, 998, !dbg !405
  br i1 %28, label %29, label %31, !dbg !407

29:                                               ; preds = %26
  %30 = tail call i32 @Rand_Range(i32 noundef 35) #5, !dbg !408
    #dbg_value(i32 %30, !365, !DIExpression(), !380)
  br label %31, !dbg !410

31:                                               ; preds = %29, %26
  %32 = phi i32 [ %30, %29 ], [ %20, %26 ], !dbg !380
    #dbg_value(i32 %32, !365, !DIExpression(), !380)
  %33 = icmp eq i32 %22, 998, !dbg !411
  %34 = select i1 %33, i32 24, i32 %22, !dbg !413
    #dbg_value(i32 %34, !366, !DIExpression(), !380)
    #dbg_value(i32 0, !367, !DIExpression(), !380)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !414
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !415
  %37 = icmp ult i32 %36, 11, !dbg !416
  br i1 %37, label %38, label %42, !dbg !416

38:                                               ; preds = %31
  %39 = zext nneg i32 %36 to i64, !dbg !416
  %40 = getelementptr inbounds nuw i32, ptr @switch.table.MisSel_SetupBattle, i64 %39, !dbg !416
  %41 = load i32, ptr %40, align 4, !dbg !416
  br label %42, !dbg !416

42:                                               ; preds = %38, %31
  %43 = phi i32 [ 0, %31 ], [ %41, %38 ], !dbg !380
    #dbg_value(i32 %43, !367, !DIExpression(), !380)
    #dbg_value(i32 0, !368, !DIExpression(), !380)
    #dbg_value(i32 0, !369, !DIExpression(), !380)
  %44 = load ptr addrspace(271), ptr @gMisSel, align 4
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1004
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !417
  %49 = getelementptr inbounds %struct.MisSelOpp, ptr addrspace(271) %46, i32 %48, !dbg !421
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !422
  %51 = icmp eq i32 %50, 999, !dbg !423
  br i1 %51, label %164, label %52, !dbg !424

52:                                               ; preds = %42
    #dbg_value(i32 1, !368, !DIExpression(), !380)
    #dbg_value(i32 1, !369, !DIExpression(), !380)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !417
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !417
  %55 = getelementptr inbounds %struct.MisSelOpp, ptr addrspace(271) %46, i32 %54, !dbg !421
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !422
  %57 = icmp eq i32 %56, 999, !dbg !425
  br i1 %57, label %77, label %58, !dbg !426

58:                                               ; preds = %52
    #dbg_value(i32 2, !368, !DIExpression(), !380)
    #dbg_value(i32 2, !369, !DIExpression(), !380)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !417
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !417
  %61 = getelementptr inbounds %struct.MisSelOpp, ptr addrspace(271) %46, i32 %60, !dbg !421
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !422
  %63 = icmp eq i32 %62, 999, !dbg !427
  br i1 %63, label %77, label %64, !dbg !428

64:                                               ; preds = %58
    #dbg_value(i32 3, !368, !DIExpression(), !380)
    #dbg_value(i32 3, !369, !DIExpression(), !380)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !417
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !417
  %67 = getelementptr inbounds %struct.MisSelOpp, ptr addrspace(271) %46, i32 %66, !dbg !421
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !422
  %69 = icmp eq i32 %68, 999, !dbg !429
  br i1 %69, label %77, label %70, !dbg !430

70:                                               ; preds = %64
    #dbg_value(i32 4, !368, !DIExpression(), !380)
    #dbg_value(i32 4, !369, !DIExpression(), !380)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !417
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !417
  %73 = getelementptr inbounds %struct.MisSelOpp, ptr addrspace(271) %46, i32 %72, !dbg !421
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !422
  %75 = icmp eq i32 %74, 999, !dbg !431
  %76 = select i1 %75, i32 4, i32 5, !dbg !432
  br label %77, !dbg !432

77:                                               ; preds = %70, %64, %58, %52
  %78 = phi i32 [ 2, %58 ], [ 3, %64 ], [ 1, %52 ], [ %76, %70 ], !dbg !380
  tail call void @Battle_ClearWork() #5, !dbg !433
  tail call void @BattleSetup_SetRule(i32 noundef 0, i32 noundef 2, i32 noundef %34, i32 noundef %18, i32 noundef %27, i32 noundef %32, i32 noundef %11) #5, !dbg !434
  tail call void @BattleSetup_SetSide(i32 noundef 1, i32 noundef 2, i32 noundef 1, i32 noundef %78, i32 noundef %15, i32 noundef 1, i32 noundef 0, ptr noundef null) #5, !dbg !435
    #dbg_value(i32 0, !369, !DIExpression(), !380)
  %79 = addrspacecast ptr %1 to ptr addrspace(271)
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 2
  br label %82, !dbg !436

82:                                               ; preds = %77, %150
  %83 = phi i32 [ 0, %77 ], [ %162, %150 ]
    #dbg_value(i32 %83, !369, !DIExpression(), !380)
  %84 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !437
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1004, !dbg !438
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !438
  %87 = getelementptr inbounds nuw i32, ptr addrspace(271) %47, i32 %83, !dbg !439
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !439
  %89 = getelementptr inbounds %struct.MisSelOpp, ptr addrspace(271) %86, i32 %88, !dbg !440
    #dbg_value(ptr addrspace(271) %89, !371, !DIExpression(), !380)
  %90 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 16) #5, !dbg !441
    #dbg_value(ptr addrspace(271) %79, !372, !DIExpression(), !380)
    #dbg_value(i32 0, !370, !DIExpression(), !380)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 16
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !442
    #dbg_value(i32 %92, !374, !DIExpression(), !443)
  %93 = icmp eq i32 %92, 999, !dbg !444
  br i1 %93, label %97, label %94, !dbg !446

94:                                               ; preds = %82
  %95 = trunc i32 %92 to i16, !dbg !447
  %96 = add i16 %95, 1, !dbg !447
    #dbg_value(ptr addrspace(271) %81, !372, !DIExpression(), !380)
  store i16 %96, ptr addrspace(271) %79, align 2, !dbg !449
  br label %97, !dbg !450

97:                                               ; preds = %94, %82
  %98 = phi ptr addrspace(271) [ %81, %94 ], [ %79, %82 ], !dbg !451
    #dbg_value(ptr addrspace(271) %98, !372, !DIExpression(), !380)
    #dbg_value(i32 1, !370, !DIExpression(), !380)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 20, !dbg !452
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !453
    #dbg_value(i32 %100, !374, !DIExpression(), !443)
  %101 = icmp eq i32 %100, 999, !dbg !454
  br i1 %101, label %106, label %102, !dbg !455

102:                                              ; preds = %97
  %103 = trunc i32 %100 to i16, !dbg !456
  %104 = add i16 %103, 1, !dbg !456
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 2, !dbg !457
    #dbg_value(ptr addrspace(271) %105, !372, !DIExpression(), !380)
  store i16 %104, ptr addrspace(271) %98, align 2, !dbg !458
  br label %106, !dbg !450

106:                                              ; preds = %102, %97
  %107 = phi ptr addrspace(271) [ %105, %102 ], [ %98, %97 ], !dbg !451
    #dbg_value(ptr addrspace(271) %107, !372, !DIExpression(), !380)
    #dbg_value(i32 2, !370, !DIExpression(), !380)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 24, !dbg !452
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !459
    #dbg_value(i32 %109, !374, !DIExpression(), !443)
  %110 = icmp eq i32 %109, 999, !dbg !460
  br i1 %110, label %115, label %111, !dbg !461

111:                                              ; preds = %106
  %112 = trunc i32 %109 to i16, !dbg !462
  %113 = add i16 %112, 1, !dbg !462
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 2, !dbg !463
    #dbg_value(ptr addrspace(271) %114, !372, !DIExpression(), !380)
  store i16 %113, ptr addrspace(271) %107, align 2, !dbg !464
  br label %115, !dbg !450

115:                                              ; preds = %111, %106
  %116 = phi ptr addrspace(271) [ %114, %111 ], [ %107, %106 ], !dbg !451
    #dbg_value(ptr addrspace(271) %116, !372, !DIExpression(), !380)
    #dbg_value(i32 3, !370, !DIExpression(), !380)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 28, !dbg !452
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !465
    #dbg_value(i32 %118, !374, !DIExpression(), !443)
  %119 = icmp eq i32 %118, 999, !dbg !466
  br i1 %119, label %124, label %120, !dbg !467

120:                                              ; preds = %115
  %121 = trunc i32 %118 to i16, !dbg !468
  %122 = add i16 %121, 1, !dbg !468
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 2, !dbg !469
    #dbg_value(ptr addrspace(271) %123, !372, !DIExpression(), !380)
  store i16 %122, ptr addrspace(271) %116, align 2, !dbg !470
  br label %124, !dbg !450

124:                                              ; preds = %120, %115
  %125 = phi ptr addrspace(271) [ %123, %120 ], [ %116, %115 ], !dbg !451
    #dbg_value(ptr addrspace(271) %125, !372, !DIExpression(), !380)
    #dbg_value(i32 4, !370, !DIExpression(), !380)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 32, !dbg !452
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !471
    #dbg_value(i32 %127, !374, !DIExpression(), !443)
  %128 = icmp eq i32 %127, 999, !dbg !472
  br i1 %128, label %133, label %129, !dbg !473

129:                                              ; preds = %124
  %130 = trunc i32 %127 to i16, !dbg !474
  %131 = add i16 %130, 1, !dbg !474
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 2, !dbg !475
    #dbg_value(ptr addrspace(271) %132, !372, !DIExpression(), !380)
  store i16 %131, ptr addrspace(271) %125, align 2, !dbg !476
  br label %133, !dbg !450

133:                                              ; preds = %129, %124
  %134 = phi ptr addrspace(271) [ %132, %129 ], [ %125, %124 ], !dbg !451
    #dbg_value(ptr addrspace(271) %134, !372, !DIExpression(), !380)
    #dbg_value(i32 5, !370, !DIExpression(), !380)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 36, !dbg !452
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !477
    #dbg_value(i32 %136, !374, !DIExpression(), !443)
  %137 = icmp eq i32 %136, 999, !dbg !478
  br i1 %137, label %142, label %138, !dbg !479

138:                                              ; preds = %133
  %139 = trunc i32 %136 to i16, !dbg !480
  %140 = add i16 %139, 1, !dbg !480
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 2, !dbg !481
    #dbg_value(ptr addrspace(271) %141, !372, !DIExpression(), !380)
  store i16 %140, ptr addrspace(271) %134, align 2, !dbg !482
  br label %142, !dbg !450

142:                                              ; preds = %138, %133
  %143 = phi ptr addrspace(271) [ %141, %138 ], [ %134, %133 ], !dbg !451
    #dbg_value(ptr addrspace(271) %143, !372, !DIExpression(), !380)
    #dbg_value(i32 6, !370, !DIExpression(), !380)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 40, !dbg !452
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !483
    #dbg_value(i32 %145, !374, !DIExpression(), !443)
  %146 = icmp eq i32 %145, 999, !dbg !484
  br i1 %146, label %150, label %147, !dbg !485

147:                                              ; preds = %142
  %148 = trunc i32 %145 to i16, !dbg !486
  %149 = add i16 %148, 1, !dbg !486
    #dbg_value(ptr addrspace(271) %143, !372, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !380)
  store i16 %149, ptr addrspace(271) %143, align 2, !dbg !487
  br label %150, !dbg !450

150:                                              ; preds = %147, %142
    #dbg_value(ptr addrspace(271) poison, !372, !DIExpression(), !380)
    #dbg_value(i32 7, !370, !DIExpression(), !380)
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 12, !dbg !488
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !488
  %153 = icmp eq i32 %152, 999, !dbg !490
  %154 = trunc i32 %152 to i16, !dbg !491
  %155 = add i16 %154, 1, !dbg !491
  %156 = select i1 %153, i16 0, i16 %155, !dbg !491
  store i16 %156, ptr %80, align 2, !dbg !492, !DIAssignID !493
  %157 = load i32, ptr addrspace(271) %89, align 4, !dbg !494
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !495
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !495
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 8, !dbg !496
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !496
  call void @BattleSetup_SetMember(i32 noundef 1, i32 noundef %83, i32 noundef %157, i32 noundef %159, i32 noundef 0, i32 noundef %161, float noundef 1.000000e+02, ptr noundef nonnull %1) #5, !dbg !497
  %162 = add nuw nsw i32 %83, 1, !dbg !498
    #dbg_value(i32 %162, !369, !DIExpression(), !380)
  %163 = icmp eq i32 %162, %78, !dbg !499
  br i1 %163, label %165, label %82, !dbg !500, !llvm.loop !501

164:                                              ; preds = %42
  tail call void @Battle_ClearWork() #5, !dbg !433
  tail call void @BattleSetup_SetRule(i32 noundef 0, i32 noundef 2, i32 noundef %34, i32 noundef %18, i32 noundef %27, i32 noundef %32, i32 noundef %11) #5, !dbg !434
  tail call void @BattleSetup_SetSide(i32 noundef 1, i32 noundef 2, i32 noundef 1, i32 noundef 0, i32 noundef %15, i32 noundef 1, i32 noundef 0, ptr noundef null) #5, !dbg !435
    #dbg_value(i32 0, !369, !DIExpression(), !380)
  br label %165, !dbg !436

165:                                              ; preds = %150, %164
  %166 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !504
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 1604, !dbg !505
  store i32 %43, ptr addrspace(271) %167, align 4, !dbg !506
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !507
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !508
  %170 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !509
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 1608, !dbg !510
  store i32 %169, ptr addrspace(271) %171, align 4, !dbg !511
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !512
  ret void, !dbg !513
}

; Function Attrs: noimplicitfloat
declare !dbg !514 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !517 dso_local void @Battle_ClearWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !518 dso_local void @BattleSetup_SetRule(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !521 dso_local void @BattleSetup_SetSide(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !525 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !528 dso_local void @BattleSetup_SetMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !533 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !540
    #dbg_assign(i1 poison, !538, !DIExpression(), !540, ptr %2, !DIExpression(), !541)
    #dbg_value(i32 %0, !537, !DIExpression(), !541)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !542
    #dbg_assign(ptr addrspace(271) null, !538, !DIExpression(), !543, ptr %2, !DIExpression(), !541)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 1292, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !544
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !545
  store ptr addrspace(271) %4, ptr @gMisSel, align 4, !dbg !546
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 1292) #5, !dbg !547
  %6 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !548
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !549
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !549
  %9 = and i32 %8, -4, !dbg !550
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !551
  %11 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !552
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !553
  %12 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !554
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !555
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !554
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #5, !dbg !556
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !557
  %17 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !558
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !559
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !560
  %19 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !561
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !562
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !562
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 40, !dbg !563
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !563
  %24 = and i32 %23, -4, !dbg !564
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !565
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1000, !dbg !566
  store ptr addrspace(271) %25, ptr addrspace(271) %26, align 4, !dbg !567
  %27 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !568
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !569
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !569
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 44, !dbg !570
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !570
  %32 = and i32 %31, -4, !dbg !571
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 %32, !dbg !572
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1004, !dbg !573
  store ptr addrspace(271) %33, ptr addrspace(271) %34, align 4, !dbg !574
  %35 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !575
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !576
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !576
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 16, !dbg !577
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !577
  %40 = and i32 %39, -4, !dbg !578
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 %40, !dbg !579
  store ptr addrspace(271) %41, ptr %2, align 4, !dbg !580, !DIAssignID !581
    #dbg_assign(ptr addrspace(271) %41, !538, !DIExpression(), !581, ptr %2, !DIExpression(), !541)
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !582
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %42, ptr noundef %42) #5, !dbg !583
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !584
  %44 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !585
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 1052, !dbg !586
  store ptr addrspace(271) %43, ptr addrspace(271) %45, align 4, !dbg !587
  %46 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !588
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !589
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !589
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 20, !dbg !590
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !590
  %51 = and i32 %50, -4, !dbg !591
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 %51, !dbg !592
  store ptr addrspace(271) %52, ptr %2, align 4, !dbg !593, !DIAssignID !594
    #dbg_assign(ptr addrspace(271) %52, !538, !DIExpression(), !594, ptr %2, !DIExpression(), !541)
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !595
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %53, ptr noundef %53) #5, !dbg !596
  %54 = load ptr addrspace(271), ptr %2, align 4, !dbg !597
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 16, !dbg !598
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !598
  %57 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !599
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1188, !dbg !599
  store ptr addrspace(271) %56, ptr addrspace(271) %58, align 4, !dbg !600
  %59 = load ptr addrspace(271), ptr %2, align 4, !dbg !601
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 16, !dbg !602
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !602
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 64, !dbg !603
  %63 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !604
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1192, !dbg !604
  store ptr addrspace(271) %62, ptr addrspace(271) %64, align 4, !dbg !605
  %65 = load ptr addrspace(271), ptr %2, align 4, !dbg !606
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !607
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !607
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 192, !dbg !608
  %69 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !609
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1196, !dbg !609
  store ptr addrspace(271) %68, ptr addrspace(271) %70, align 4, !dbg !610
  %71 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !611
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !612
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !612
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 12, !dbg !613
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !613
  %76 = and i32 %75, -4, !dbg !614
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 %76, !dbg !615
  store ptr addrspace(271) %77, ptr %2, align 4, !dbg !616, !DIAssignID !617
    #dbg_assign(ptr addrspace(271) %77, !538, !DIExpression(), !617, ptr %2, !DIExpression(), !541)
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !618
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %78, ptr noundef %78) #5, !dbg !619
  %79 = load ptr addrspace(271), ptr %2, align 4, !dbg !620
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !621
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !621
  %82 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !622
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 1056, !dbg !623
  store ptr addrspace(271) %81, ptr addrspace(271) %83, align 4, !dbg !624
  %84 = load ptr addrspace(271), ptr %2, align 4, !dbg !625
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 16, !dbg !626
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !626
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 64, !dbg !627
  %88 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !628
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1060, !dbg !628
  store ptr addrspace(271) %87, ptr addrspace(271) %89, align 4, !dbg !629
  %90 = load ptr addrspace(271), ptr %2, align 4, !dbg !630
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 16, !dbg !631
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !631
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 128, !dbg !632
  %94 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !633
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1108, !dbg !633
  store ptr addrspace(271) %93, ptr addrspace(271) %95, align 4, !dbg !634
  %96 = load ptr addrspace(271), ptr %2, align 4, !dbg !635
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 16, !dbg !636
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !636
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 192, !dbg !637
  %100 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !638
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 1136, !dbg !638
  store ptr addrspace(271) %99, ptr addrspace(271) %101, align 4, !dbg !639
  %102 = load ptr addrspace(271), ptr %2, align 4, !dbg !640
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !641
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !641
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 256, !dbg !642
  %106 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !643
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 1140, !dbg !643
  store ptr addrspace(271) %105, ptr addrspace(271) %107, align 4, !dbg !644
  %108 = load ptr addrspace(271), ptr %2, align 4, !dbg !645
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 16, !dbg !646
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !646
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 320, !dbg !647
  %112 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !648
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 1124, !dbg !648
  store ptr addrspace(271) %111, ptr addrspace(271) %113, align 4, !dbg !649
  %114 = load ptr addrspace(271), ptr %2, align 4, !dbg !650
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 16, !dbg !651
  %116 = load ptr addrspace(271), ptr addrspace(271) %115, align 4, !dbg !651
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 384, !dbg !652
  %118 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !653
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 1120, !dbg !653
  store ptr addrspace(271) %117, ptr addrspace(271) %119, align 4, !dbg !654
  %120 = load ptr addrspace(271), ptr %2, align 4, !dbg !655
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 16, !dbg !656
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !656
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 448, !dbg !657
  %124 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !658
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 1128, !dbg !658
  store ptr addrspace(271) %123, ptr addrspace(271) %125, align 4, !dbg !659
  %126 = load ptr addrspace(271), ptr %2, align 4, !dbg !660
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 16, !dbg !661
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !661
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 512, !dbg !662
  %130 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !663
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1180, !dbg !663
  store ptr addrspace(271) %129, ptr addrspace(271) %131, align 4, !dbg !664
  %132 = load ptr addrspace(271), ptr %2, align 4, !dbg !665
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 16, !dbg !666
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !666
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 576, !dbg !667
  %136 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !668
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1116, !dbg !668
  store ptr addrspace(271) %135, ptr addrspace(271) %137, align 4, !dbg !669
  %138 = load ptr addrspace(271), ptr %2, align 4, !dbg !670
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 16, !dbg !671
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !671
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 640, !dbg !672
  %142 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !673
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 1176, !dbg !673
  store ptr addrspace(271) %141, ptr addrspace(271) %143, align 4, !dbg !674
  %144 = load ptr addrspace(271), ptr %2, align 4, !dbg !675
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 16, !dbg !676
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 4, !dbg !676
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 704, !dbg !677
  %148 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !678
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 1088, !dbg !678
  store ptr addrspace(271) %147, ptr addrspace(271) %149, align 4, !dbg !679
  %150 = load ptr addrspace(271), ptr %2, align 4, !dbg !680
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 16, !dbg !681
  %152 = load ptr addrspace(271), ptr addrspace(271) %151, align 4, !dbg !681
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 768, !dbg !682
  %154 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !683
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1184, !dbg !683
  store ptr addrspace(271) %153, ptr addrspace(271) %155, align 4, !dbg !684
  %156 = load ptr addrspace(271), ptr %2, align 4, !dbg !685
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 16, !dbg !686
  %158 = load ptr addrspace(271), ptr addrspace(271) %157, align 4, !dbg !686
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 832, !dbg !687
  %160 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !688
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1160, !dbg !688
  store ptr addrspace(271) %159, ptr addrspace(271) %161, align 4, !dbg !689
  %162 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 16, !dbg !691
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !691
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 896, !dbg !692
  %166 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !693
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 1068, !dbg !693
  store ptr addrspace(271) %165, ptr addrspace(271) %167, align 4, !dbg !694
  %168 = load ptr addrspace(271), ptr %2, align 4, !dbg !695
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 16, !dbg !696
  %170 = load ptr addrspace(271), ptr addrspace(271) %169, align 4, !dbg !696
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 960, !dbg !697
  %172 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !698
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 1064, !dbg !698
  store ptr addrspace(271) %171, ptr addrspace(271) %173, align 4, !dbg !699
  %174 = load ptr addrspace(271), ptr %2, align 4, !dbg !700
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 16, !dbg !701
  %176 = load ptr addrspace(271), ptr addrspace(271) %175, align 4, !dbg !701
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1024, !dbg !702
  %178 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !703
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 1112, !dbg !703
  store ptr addrspace(271) %177, ptr addrspace(271) %179, align 4, !dbg !704
  %180 = load ptr addrspace(271), ptr %2, align 4, !dbg !705
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 16, !dbg !706
  %182 = load ptr addrspace(271), ptr addrspace(271) %181, align 4, !dbg !706
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 1088, !dbg !707
  %184 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !708
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 1172, !dbg !708
  store ptr addrspace(271) %183, ptr addrspace(271) %185, align 4, !dbg !709
  %186 = load ptr addrspace(271), ptr %2, align 4, !dbg !710
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 16, !dbg !711
  %188 = load ptr addrspace(271), ptr addrspace(271) %187, align 4, !dbg !711
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 1152, !dbg !712
  %190 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !713
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1072, !dbg !713
  store ptr addrspace(271) %189, ptr addrspace(271) %191, align 4, !dbg !714
  %192 = load ptr addrspace(271), ptr %2, align 4, !dbg !715
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 16, !dbg !716
  %194 = load ptr addrspace(271), ptr addrspace(271) %193, align 4, !dbg !716
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 1216, !dbg !717
  %196 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !718
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1076, !dbg !718
  store ptr addrspace(271) %195, ptr addrspace(271) %197, align 4, !dbg !719
  %198 = load ptr addrspace(271), ptr %2, align 4, !dbg !720
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 16, !dbg !721
  %200 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !721
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 1280, !dbg !722
  %202 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !723
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 1084, !dbg !723
  store ptr addrspace(271) %201, ptr addrspace(271) %203, align 4, !dbg !724
  %204 = load ptr addrspace(271), ptr %2, align 4, !dbg !725
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 16, !dbg !726
  %206 = load ptr addrspace(271), ptr addrspace(271) %205, align 4, !dbg !726
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 1344, !dbg !727
  %208 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !728
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 1104, !dbg !728
  store ptr addrspace(271) %207, ptr addrspace(271) %209, align 4, !dbg !729
  %210 = load ptr addrspace(271), ptr %2, align 4, !dbg !730
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 16, !dbg !731
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !731
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 1408, !dbg !732
  %214 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !733
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 1100, !dbg !733
  store ptr addrspace(271) %213, ptr addrspace(271) %215, align 4, !dbg !734
  %216 = load ptr addrspace(271), ptr %2, align 4, !dbg !735
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 16, !dbg !736
  %218 = load ptr addrspace(271), ptr addrspace(271) %217, align 4, !dbg !736
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 1472, !dbg !737
  %220 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !738
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 1080, !dbg !738
  store ptr addrspace(271) %219, ptr addrspace(271) %221, align 4, !dbg !739
  %222 = load ptr addrspace(271), ptr %2, align 4, !dbg !740
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 16, !dbg !741
  %224 = load ptr addrspace(271), ptr addrspace(271) %223, align 4, !dbg !741
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 1536, !dbg !742
  %226 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !743
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 1168, !dbg !743
  store ptr addrspace(271) %225, ptr addrspace(271) %227, align 4, !dbg !744
  %228 = load ptr addrspace(271), ptr %2, align 4, !dbg !745
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 16, !dbg !746
  %230 = load ptr addrspace(271), ptr addrspace(271) %229, align 4, !dbg !746
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 1600, !dbg !747
  %232 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !748
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 1200, !dbg !748
  store ptr addrspace(271) %231, ptr addrspace(271) %233, align 4, !dbg !749
  %234 = load ptr addrspace(271), ptr %2, align 4, !dbg !750
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 16, !dbg !751
  %236 = load ptr addrspace(271), ptr addrspace(271) %235, align 4, !dbg !751
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 1664, !dbg !752
  %238 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !753
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 1204, !dbg !753
  store ptr addrspace(271) %237, ptr addrspace(271) %239, align 4, !dbg !754
  %240 = load ptr addrspace(271), ptr %2, align 4, !dbg !755
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 16, !dbg !756
  %242 = load ptr addrspace(271), ptr addrspace(271) %241, align 4, !dbg !756
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 1728, !dbg !757
  %244 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !758
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 1208, !dbg !758
  store ptr addrspace(271) %243, ptr addrspace(271) %245, align 4, !dbg !759
  %246 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !760
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 1096, !dbg !760
  store ptr addrspace(271) null, ptr addrspace(271) %247, align 4, !dbg !761
  %248 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !762
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 1132, !dbg !762
  store ptr addrspace(271) null, ptr addrspace(271) %249, align 4, !dbg !763
  %250 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !764
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 1144, !dbg !764
  store ptr addrspace(271) null, ptr addrspace(271) %251, align 4, !dbg !765
  %252 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !766
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 1148, !dbg !766
  store ptr addrspace(271) null, ptr addrspace(271) %253, align 4, !dbg !767
  %254 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !768
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 1152, !dbg !768
  store ptr addrspace(271) null, ptr addrspace(271) %255, align 4, !dbg !769
  %256 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !770
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 1156, !dbg !770
  store ptr addrspace(271) null, ptr addrspace(271) %257, align 4, !dbg !771
  %258 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !772
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 1164, !dbg !772
  store ptr addrspace(271) null, ptr addrspace(271) %259, align 4, !dbg !773
  %260 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !774
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 4, !dbg !775
  %262 = load ptr addrspace(271), ptr addrspace(271) %261, align 4, !dbg !775
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 60, !dbg !776
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !776
  %265 = and i32 %264, -4, !dbg !777
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 %265, !dbg !778
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 8, !dbg !779
  store ptr addrspace(271) %266, ptr addrspace(271) %267, align 4, !dbg !780
    #dbg_value(i32 0, !539, !DIExpression(), !541)
  br label %268, !dbg !781

268:                                              ; preds = %1, %268
  %269 = phi i32 [ 0, %1 ], [ %273, %268 ]
    #dbg_value(i32 %269, !539, !DIExpression(), !541)
  %270 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !782
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 8, !dbg !785
  %272 = load ptr addrspace(271), ptr addrspace(271) %271, align 4, !dbg !785
  %273 = add nuw nsw i32 %269, 1, !dbg !786
  %274 = getelementptr inbounds nuw i32, ptr addrspace(271) %272, i32 %273, !dbg !787
  %275 = load i32, ptr addrspace(271) %274, align 4, !dbg !787
  %276 = and i32 %275, -4, !dbg !788
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 %276, !dbg !789
  store ptr addrspace(271) %277, ptr %2, align 4, !dbg !790, !DIAssignID !791
    #dbg_assign(ptr addrspace(271) %277, !538, !DIExpression(), !791, ptr %2, !DIExpression(), !541)
  %278 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !792
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %278, ptr noundef %278) #5, !dbg !793
    #dbg_value(i32 %273, !539, !DIExpression(), !541)
  %279 = icmp eq i32 %273, 165, !dbg !794
  br i1 %279, label %280, label %268, !dbg !795, !llvm.loop !796

280:                                              ; preds = %268
  %281 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !799
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %281, i32 1008, !dbg !800
  %283 = addrspacecast ptr addrspace(271) %282 to ptr, !dbg !801
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %281, i32 4, !dbg !802
  %285 = load ptr addrspace(271), ptr addrspace(271) %284, align 4, !dbg !802
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 4, !dbg !803
  %287 = load i32, ptr addrspace(271) %286, align 4, !dbg !803
  %288 = and i32 %287, -4, !dbg !804
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 %288, !dbg !805
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !806
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %281, i32 1056, !dbg !807
  %292 = addrspacecast ptr addrspace(271) %291 to ptr, !dbg !808
  call void @Flash_Create(ptr noundef %283, ptr noundef %290, ptr noundef %292) #5, !dbg !809
  %293 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !810
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 1008, !dbg !811
  %295 = addrspacecast ptr addrspace(271) %294 to ptr, !dbg !812
  call void @Flash_Play(ptr noundef %295, i32 noundef 1) #5, !dbg !813
  %296 = call i32 @Rand_Libc() #5, !dbg !814
  %297 = srem i32 %296, 32, !dbg !815
  %298 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !816
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 1268, !dbg !817
  store i32 %297, ptr addrspace(271) %299, align 4, !dbg !818
  %300 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !819
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 4, !dbg !820
  %302 = load ptr addrspace(271), ptr addrspace(271) %301, align 4, !dbg !820
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 32, !dbg !821
  %304 = load i32, ptr addrspace(271) %303, align 4, !dbg !821
  %305 = and i32 %304, -4, !dbg !822
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 %305, !dbg !823
  store ptr addrspace(271) %306, ptr %2, align 4, !dbg !824, !DIAssignID !825
    #dbg_assign(ptr addrspace(271) %306, !538, !DIExpression(), !825, ptr %2, !DIExpression(), !541)
  %307 = addrspacecast ptr addrspace(271) %306 to ptr, !dbg !826
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %307, ptr noundef %307) #5, !dbg !827
  %308 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !828
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 4, !dbg !829
  %310 = load ptr addrspace(271), ptr addrspace(271) %309, align 4, !dbg !829
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 28, !dbg !830
  %312 = load i32, ptr addrspace(271) %311, align 4, !dbg !830
  %313 = and i32 %312, -4, !dbg !831
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 %313, !dbg !832
  %315 = addrspacecast ptr addrspace(271) %314 to ptr, !dbg !833
  %316 = load ptr addrspace(271), ptr %2, align 4, !dbg !834
  %317 = addrspacecast ptr addrspace(271) %316 to ptr, !dbg !834
  call void @IconWin_Init(ptr noundef %315, ptr noundef %317) #5, !dbg !835
  call void @IconWin_Open() #5, !dbg !836
  %318 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !837
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 4, !dbg !838
  %320 = load ptr addrspace(271), ptr addrspace(271) %319, align 4, !dbg !838
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %320, i32 72, !dbg !839
  %322 = load i32, ptr addrspace(271) %321, align 4, !dbg !839
  %323 = and i32 %322, -4, !dbg !840
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %320, i32 %323, !dbg !841
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 12, !dbg !842
  store ptr addrspace(271) %324, ptr addrspace(271) %325, align 4, !dbg !843
  %326 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !844
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 4, !dbg !845
  %328 = load ptr addrspace(271), ptr addrspace(271) %327, align 4, !dbg !845
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 68, !dbg !846
  %330 = load i32, ptr addrspace(271) %329, align 4, !dbg !846
  %331 = and i32 %330, -4, !dbg !847
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 %331, !dbg !848
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 16, !dbg !849
  store ptr addrspace(271) %332, ptr addrspace(271) %333, align 4, !dbg !850
    #dbg_value(i32 0, !539, !DIExpression(), !541)
  br label %334, !dbg !851

334:                                              ; preds = %280, %357
  %335 = phi i32 [ 0, %280 ], [ %358, %357 ]
    #dbg_value(i32 %335, !539, !DIExpression(), !541)
  %336 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !852
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %336, i32 20, !dbg !855
  %338 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %337, i32 %335, !dbg !852
  %339 = addrspacecast ptr addrspace(271) %338 to ptr, !dbg !856
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %336, i32 12, !dbg !857
  %341 = load ptr addrspace(271), ptr addrspace(271) %340, align 4, !dbg !857
  %342 = addrspacecast ptr addrspace(271) %341 to ptr, !dbg !858
  call void @TextBox_Init(ptr noundef %339, ptr noundef %342, i32 noundef 0) #5, !dbg !859
  %343 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !860
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 20, !dbg !861
  %345 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %344, i32 %335, !dbg !860
  %346 = addrspacecast ptr addrspace(271) %345 to ptr, !dbg !862
  call void @TextBox_SetUnk50(ptr noundef %346, i32 noundef 0) #5, !dbg !863
  %347 = icmp samesign ult i32 %335, 5, !dbg !864
  br i1 %347, label %348, label %357, !dbg !866

348:                                              ; preds = %334
  %349 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !867
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 20, !dbg !869
  %351 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %350, i32 %335, !dbg !867
  %352 = addrspacecast ptr addrspace(271) %351 to ptr, !dbg !870
  call void @TextBox_SetMaxWidth(ptr noundef %352, i32 noundef 235) #5, !dbg !871
  %353 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !872
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 20, !dbg !873
  %355 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %354, i32 %335, !dbg !872
  %356 = addrspacecast ptr addrspace(271) %355 to ptr, !dbg !874
  call void @TextBox_SetLineOffsets(ptr noundef %356, i32 noundef 0, i32 noundef -10, i32 noundef 0, i32 noundef 0, i32 noundef 0) #5, !dbg !875
  br label %357, !dbg !876

357:                                              ; preds = %334, %348
  %358 = add nuw nsw i32 %335, 1, !dbg !877
    #dbg_value(i32 %358, !539, !DIExpression(), !541)
  %359 = icmp eq i32 %358, 7, !dbg !878
  br i1 %359, label %360, label %334, !dbg !879, !llvm.loop !880

360:                                              ; preds = %357
  %361 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !883
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 1260, !dbg !884
  store i32 -1, ptr addrspace(271) %362, align 4, !dbg !885
  %363 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !886
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 1596, !dbg !887
  %365 = load i32, ptr addrspace(271) %364, align 4, !dbg !888
  %366 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !889
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %366, i32 1280, !dbg !890
  store i32 %365, ptr addrspace(271) %367, align 4, !dbg !891
  %368 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !892
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 1600, !dbg !893
  %370 = load i32, ptr addrspace(271) %369, align 4, !dbg !894
  %371 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !895
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %371, i32 1216, !dbg !896
  store i32 %370, ptr addrspace(271) %372, align 4, !dbg !897
  %373 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !898
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 1256, !dbg !899
  store i32 0, ptr addrspace(271) %374, align 4, !dbg !900
  %375 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !901
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %375, i32 524, !dbg !902
  %377 = load i32, ptr addrspace(271) %376, align 4, !dbg !903
  %378 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !904
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %378, i32 1276, !dbg !905
  store i32 %377, ptr addrspace(271) %379, align 4, !dbg !906
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !907
  ret void, !dbg !908
}

; Function Attrs: noimplicitfloat
declare !dbg !909 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !912 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !916 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !919 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !922 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !925 dso_local i32 @Rand_Libc() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !928 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !931 dso_local void @IconWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !932 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !936 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !939 dso_local void @TextBox_SetMaxWidth(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !940 dso_local void @TextBox_SetLineOffsets(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_Term() local_unnamed_addr #0 !dbg !943 {
  tail call void @IconWin_Term() #5, !dbg !946
    #dbg_value(i32 0, !945, !DIExpression(), !947)
    #dbg_value(i32 poison, !945, !DIExpression(), !947)
  %1 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !948
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1008, !dbg !951
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !952
  tail call void @Flash_Destroy(ptr noundef %3) #5, !dbg !953
    #dbg_value(i32 poison, !945, !DIExpression(), !947)
  %4 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !954
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !956
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !956
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !957
  br i1 %7, label %13, label %8, !dbg !958

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !959
  tail call void @Heap_Free(ptr noundef %9) #5, !dbg !961
  %10 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !962
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !963
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !964
  %12 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !965
  br label %13, !dbg !967

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !965
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !968
  br i1 %15, label %18, label %16, !dbg !969

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !970
  tail call void @Heap_Free(ptr noundef %17) #5, !dbg !972
  store ptr addrspace(271) null, ptr @gMisSel, align 4, !dbg !973
  br label %18, !dbg !974

18:                                               ; preds = %16, %13
  ret void, !dbg !975
}

; Function Attrs: noimplicitfloat
declare !dbg !976 dso_local void @IconWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !977 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !980 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_Draw() local_unnamed_addr #0 !dbg !983 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1010
    #dbg_assign(i1 poison, !985, !DIExpression(), !1010, ptr %1, !DIExpression(), !1011)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !1012
    #dbg_assign(i1 poison, !986, !DIExpression(), !1012, ptr %2, !DIExpression(), !1011)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1013
    #dbg_assign(i1 poison, !987, !DIExpression(), !1013, ptr %3, !DIExpression(), !1011)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !1014
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1015
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1016
  %4 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1017
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1052, !dbg !1018
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1018
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1017
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #5, !dbg !1019
  %8 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1020
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 1008, !dbg !1021
    #dbg_value(ptr addrspace(271) %9, !988, !DIExpression(), !1011)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1022
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #5, !dbg !1023
  %11 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1024
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1268, !dbg !1025
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1026
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %13, i32 noundef 0) #5, !dbg !1027
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #5, !dbg !1028
  %14 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1029
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1272, !dbg !1030
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1031
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %16, i32 noundef 0) #5, !dbg !1032
  %17 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1033
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1276, !dbg !1034
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1034
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.6, i32 noundef 0, i32 noundef 2, i32 noundef %19, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1035
  %20 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1036
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 1280, !dbg !1037
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1037
  %23 = add nsw i32 %22, 1, !dbg !1038
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.6, i32 noundef 2, i32 noundef 2, i32 noundef %23, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1039
  store i32 32, ptr %2, align 4, !dbg !1040, !DIAssignID !1041
    #dbg_assign(i32 32, !986, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1041, ptr %2, !DIExpression(), !1011)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1042
  store i32 0, ptr %24, align 4, !dbg !1043, !DIAssignID !1044
    #dbg_assign(i32 0, !986, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1044, ptr %24, !DIExpression(), !1011)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1045
  store i32 64, ptr %25, align 4, !dbg !1046, !DIAssignID !1047
    #dbg_assign(i32 64, !986, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1047, ptr %25, !DIExpression(), !1011)
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1048
  store i32 32, ptr %26, align 4, !dbg !1049, !DIAssignID !1050
    #dbg_assign(i32 32, !986, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1050, ptr %26, !DIExpression(), !1011)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #5, !dbg !1051
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1052
  %27 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1053
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1280, !dbg !1055
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1055
  %30 = icmp eq i32 %29, 0, !dbg !1056
  br i1 %30, label %31, label %35, !dbg !1057

31:                                               ; preds = %0
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #5, !dbg !1058
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1060
  %32 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1061
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 1280
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1063
  br label %35, !dbg !1064

35:                                               ; preds = %31, %0
  %36 = phi i32 [ %34, %31 ], [ %29, %0 ], !dbg !1063
  %37 = phi ptr addrspace(271) [ %32, %31 ], [ %27, %0 ], !dbg !1061
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1276, !dbg !1065
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1065
  %40 = add nsw i32 %39, -1, !dbg !1066
  %41 = icmp eq i32 %36, %40, !dbg !1067
  br i1 %41, label %42, label %43, !dbg !1068

42:                                               ; preds = %35
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #5, !dbg !1069
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !1071
  br label %43, !dbg !1072

43:                                               ; preds = %42, %35
  br label %44, !dbg !1073

44:                                               ; preds = %43, %44
  %45 = phi i32 [ %56, %44 ], [ 0, %43 ]
    #dbg_value(i32 %45, !989, !DIExpression(), !1011)
  %46 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1074
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1280, !dbg !1075
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1075
  %49 = mul nsw i32 %48, 5, !dbg !1076
  %50 = add nsw i32 %49, %45, !dbg !1077
    #dbg_value(i32 %50, !992, !DIExpression(), !1078)
  %51 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1079
  %52 = getelementptr %struct.UoMissionRec, ptr addrspace(271) %51, i32 %50, !dbg !1079
  %53 = getelementptr i8, ptr addrspace(271) %52, i32 653, !dbg !1080
  %54 = load i8, ptr addrspace(271) %53, align 1, !dbg !1081
  %55 = zext i8 %54 to i32, !dbg !1082
    #dbg_value(i32 %55, !995, !DIExpression(), !1078)
  %56 = add nuw nsw i32 %45, 1, !dbg !1083
  %57 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef %56) #5, !dbg !1084
  %58 = add nsw i32 %50, 1, !dbg !1085
  call void @Num_DrawChild(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.9, i32 noundef 0, i32 noundef 3, i32 noundef %58, i32 noundef 32, i32 noundef 32, i32 noundef 1, i32 noundef 0) #5, !dbg !1086
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.10, ptr noundef nonnull %1) #5, !dbg !1087
  %59 = add nsw i32 %50, 216, !dbg !1088
  %60 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1089
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 20, !dbg !1090
  %62 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %61, i32 %45, !dbg !1089
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1091
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %59, ptr noundef %63) #5, !dbg !1092
  call void @MisSel_SetRank(i32 noundef %45, i32 noundef %55) #6, !dbg !1093
    #dbg_value(i32 %56, !989, !DIExpression(), !1011)
  %64 = icmp eq i32 %56, 5, !dbg !1094
  br i1 %64, label %65, label %44, !dbg !1095, !llvm.loop !1096

65:                                               ; preds = %44
  %66 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1098
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 1284, !dbg !1099
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1100
    #dbg_value(i32 %68, !990, !DIExpression(), !1011)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.11, ptr noundef nonnull %1) #5, !dbg !1101
  %69 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1102
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1000, !dbg !1103
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !1103
  %72 = getelementptr inbounds %struct.MisSelDef, ptr addrspace(271) %71, i32 %68, !dbg !1102
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 24, !dbg !1104
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1104
  %75 = add nsw i32 %74, 328, !dbg !1105
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 720, !dbg !1106
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1107
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %75, ptr noundef %77) #5, !dbg !1108
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #5, !dbg !1109
  %78 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1110
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 1000, !dbg !1112
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !1112
  %81 = getelementptr inbounds %struct.MisSelDef, ptr addrspace(271) %80, i32 %68, !dbg !1110
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 28, !dbg !1113
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !1113
  %84 = icmp eq i32 %83, 0, !dbg !1114
  br i1 %84, label %89, label %85, !dbg !1115

85:                                               ; preds = %65
  %86 = add nsw i32 %83, 342, !dbg !1116
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 860, !dbg !1118
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !1119
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %86, ptr noundef %88) #5, !dbg !1120
  br label %89, !dbg !1121

89:                                               ; preds = %85, %65
  br label %90, !dbg !1122

90:                                               ; preds = %89, %132
  %91 = phi i64 [ %141, %132 ], [ 0, %89 ]
    #dbg_value(i64 %91, !989, !DIExpression(), !1011)
  %92 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1123
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 1004, !dbg !1124
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !1124
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 1000, !dbg !1125
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !1125
  %97 = getelementptr inbounds %struct.MisSelDef, ptr addrspace(271) %96, i32 %68, !dbg !1126
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 32, !dbg !1127
  %99 = trunc nuw nsw i64 %91 to i32, !dbg !1126
  %100 = getelementptr inbounds nuw i32, ptr addrspace(271) %98, i32 %99, !dbg !1126
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1126
  %102 = getelementptr inbounds %struct.MisSelOpp, ptr addrspace(271) %94, i32 %101, !dbg !1123
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !1128
  %104 = icmp eq i32 %103, 999, !dbg !1129
  br i1 %104, label %105, label %112, !dbg !1130

105:                                              ; preds = %90
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 8, !dbg !1131
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !1131
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 660, !dbg !1133
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1133
  %110 = and i32 %109, -4, !dbg !1134
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 %110, !dbg !1135
    #dbg_value(ptr addrspace(271) %111, !991, !DIExpression(), !1011)
  br label %132, !dbg !1136

112:                                              ; preds = %90
    #dbg_value(i32 %103, !996, !DIExpression(), !1137)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !1138
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !1138
  %115 = call ptr @Port_MenuChip(i32 noundef %103, i32 noundef %114) #5, !dbg !1139
  %116 = addrspacecast ptr %115 to ptr addrspace(271), !dbg !1140
    #dbg_value(ptr addrspace(271) %116, !991, !DIExpression(), !1011)
  %117 = icmp eq ptr addrspace(271) %116, null, !dbg !1141
  br i1 %117, label %120, label %118, !dbg !1142

118:                                              ; preds = %112
  %119 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1143
  br label %132, !dbg !1142

120:                                              ; preds = %112
  %121 = call i32 @Port_Beta8StockAlias(i32 noundef %103) #5, !dbg !1144
    #dbg_value(i32 %121, !1002, !DIExpression(), !1145)
  %122 = icmp ugt i32 %121, 160, !dbg !1146
    #dbg_value(i32 poison, !1002, !DIExpression(), !1145)
  %123 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1148
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 8, !dbg !1149
  %125 = load ptr addrspace(271), ptr addrspace(271) %124, align 4, !dbg !1149
  %126 = add nsw i32 %121, 1, !dbg !1150
  %127 = select i1 %122, i32 1, i32 %126, !dbg !1146
  %128 = getelementptr inbounds i32, ptr addrspace(271) %125, i32 %127, !dbg !1151
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1151
  %130 = and i32 %129, -4, !dbg !1152
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 %130, !dbg !1153
    #dbg_value(ptr addrspace(271) %131, !991, !DIExpression(), !1011)
  br label %132, !dbg !1154

132:                                              ; preds = %118, %120, %105
  %133 = phi ptr addrspace(271) [ %92, %105 ], [ %119, %118 ], [ %123, %120 ], !dbg !1143
  %134 = phi ptr addrspace(271) [ %111, %105 ], [ %116, %118 ], [ %131, %120 ], !dbg !1155
    #dbg_value(ptr addrspace(271) %134, !991, !DIExpression(), !1011)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !1156
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !1157
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 1056, !dbg !1158
  %138 = getelementptr inbounds nuw i32, ptr @gMisSelFaceTex, i64 %91, !dbg !1159
  %139 = load i32, ptr %138, align 4, !dbg !1159
  %140 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %137, i32 %139, !dbg !1143
  store ptr addrspace(271) %136, ptr addrspace(271) %140, align 4, !dbg !1160
  %141 = add nuw nsw i64 %91, 1, !dbg !1161
    #dbg_value(i64 %141, !989, !DIExpression(), !1011)
  %142 = icmp eq i64 %141, 5, !dbg !1162
  br i1 %142, label %143, label %90, !dbg !1163, !llvm.loop !1164

143:                                              ; preds = %132
  store i32 0, ptr %2, align 4, !dbg !1166, !DIAssignID !1167
    #dbg_assign(i32 0, !986, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1167, ptr %2, !DIExpression(), !1011)
  store i32 32, ptr %24, align 4, !dbg !1168, !DIAssignID !1169
    #dbg_assign(i32 32, !986, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1169, ptr %24, !DIExpression(), !1011)
  store i32 256, ptr %25, align 4, !dbg !1170, !DIAssignID !1171
    #dbg_assign(i32 256, !986, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1171, ptr %25, !DIExpression(), !1011)
  store i32 64, ptr %26, align 4, !dbg !1172, !DIAssignID !1173
    #dbg_assign(i32 64, !986, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1173, ptr %26, !DIExpression(), !1011)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.13, ptr noundef nonnull @.str.14, ptr noundef nonnull %1) #5, !dbg !1174
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1175
  %144 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1176
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 652, !dbg !1177
  %146 = getelementptr inbounds %struct.UoMissionRec, ptr addrspace(271) %145, i32 %68, !dbg !1176
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 3, !dbg !1178
  %148 = load i8, ptr addrspace(271) %147, align 1, !dbg !1179
  %149 = zext i8 %148 to i32, !dbg !1180
    #dbg_value(i32 %149, !1005, !DIExpression(), !1181)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 2, !dbg !1182
  %151 = load i8, ptr addrspace(271) %150, align 2, !dbg !1183
  %152 = zext i8 %151 to i32, !dbg !1184
    #dbg_value(i32 %152, !1007, !DIExpression(), !1181)
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 4, !dbg !1185
  %154 = load i8, ptr addrspace(271) %153, align 4, !dbg !1186
  %155 = zext i8 %154 to i32, !dbg !1187
    #dbg_value(i32 %155, !1008, !DIExpression(), !1181)
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.15, i32 noundef 4, i32 noundef 2, i32 noundef %152, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1188
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.15, i32 noundef 2, i32 noundef 2, i32 noundef %149, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1189
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.15, i32 noundef 0, i32 noundef 2, i32 noundef %155, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !1190
  %156 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1191
  %157 = getelementptr %struct.UoMissionRec, ptr addrspace(271) %156, i32 %68, !dbg !1191
  %158 = getelementptr i8, ptr addrspace(271) %157, i32 660, !dbg !1192
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1192
  %160 = mul nsw i32 %159, 100, !dbg !1193
    #dbg_value(i32 %160, !1009, !DIExpression(), !1181)
  store i32 0, ptr %2, align 4, !dbg !1194, !DIAssignID !1195
    #dbg_assign(i32 0, !986, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1195, ptr %2, !DIExpression(), !1011)
  store i32 32, ptr %24, align 4, !dbg !1196, !DIAssignID !1197
    #dbg_assign(i32 32, !986, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1197, ptr %24, !DIExpression(), !1011)
  store i32 256, ptr %25, align 4, !dbg !1198, !DIAssignID !1199
    #dbg_assign(i32 256, !986, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1199, ptr %25, !DIExpression(), !1011)
  store i32 64, ptr %26, align 4, !dbg !1200, !DIAssignID !1201
    #dbg_assign(i32 64, !986, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1201, ptr %26, !DIExpression(), !1011)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1202
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1203
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.17, i32 noundef 0, i32 noundef 9, i32 noundef %160, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1204
  %161 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1205
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 1008, !dbg !1206
  %163 = addrspacecast ptr addrspace(271) %162 to ptr, !dbg !1207
  call void @Flash_Draw(ptr noundef %163) #5, !dbg !1208
  call void @IconWin_Draw() #5, !dbg !1209
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1210
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1210
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !1210
  ret void, !dbg !1211
}

; Function Attrs: noimplicitfloat
declare !dbg !1212 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1215 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1218 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1219 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1222 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1225 dso_local void @Num_DrawChild(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1228 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1231 dso_local ptr @Port_MenuChip(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1235 dso_local i32 @Port_Beta8StockAlias(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1239 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1240 dso_local void @IconWin_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_Update() local_unnamed_addr #0 !dbg !1241 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1244
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1246
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1246
  %4 = and i32 %3, 256, !dbg !1247
  %5 = icmp eq i32 %4, 0, !dbg !1248
  br i1 %5, label %6, label %18, !dbg !1249

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1250
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1232, !dbg !1252
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1252
  %10 = icmp sgt i32 %9, 0, !dbg !1253
  br i1 %10, label %11, label %14, !dbg !1254

11:                                               ; preds = %6
  %12 = add nsw i32 %9, -1, !dbg !1255
  store i32 %12, ptr addrspace(271) %8, align 4, !dbg !1257
  %13 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1258
  br label %14, !dbg !1261

14:                                               ; preds = %6, %11
  %15 = phi ptr addrspace(271) [ %7, %6 ], [ %13, %11 ], !dbg !1258
    #dbg_value(i32 0, !1243, !DIExpression(), !1262)
    #dbg_value(i32 poison, !1243, !DIExpression(), !1262)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1008, !dbg !1263
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1264
  tail call void @Flash_Advance(ptr noundef %17) #5, !dbg !1265
    #dbg_value(i32 poison, !1243, !DIExpression(), !1262)
  br label %18, !dbg !1266

18:                                               ; preds = %14, %0
  ret void, !dbg !1266
}

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_UpdateVoice() local_unnamed_addr #0 !dbg !1268 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1269
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1271
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1271
  %4 = and i32 %3, 256, !dbg !1272
  %5 = icmp eq i32 %4, 0, !dbg !1273
  br i1 %5, label %6, label %60, !dbg !1274

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1275
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1256, !dbg !1277
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1277
  %10 = icmp eq i32 %9, 0, !dbg !1278
  br i1 %10, label %11, label %37, !dbg !1279

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1248, !dbg !1280
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1280
  %14 = icmp eq i32 %13, 0, !dbg !1283
  br i1 %14, label %60, label %15, !dbg !1284

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1260, !dbg !1285
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1285
  %18 = icmp eq i32 %17, -1, !dbg !1287
  br i1 %18, label %39, label %19, !dbg !1288

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1289
  %21 = icmp eq i32 %20, 5, !dbg !1290
  %22 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1291
  br i1 %21, label %39, label %23, !dbg !1292

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1248, !dbg !1293
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1293
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1252, !dbg !1294
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1294
  %28 = icmp eq i32 %25, %27, !dbg !1295
  br i1 %28, label %29, label %39, !dbg !1296

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1297
  %31 = and i32 %30, 512, !dbg !1300
  %32 = icmp eq i32 %31, 0, !dbg !1301
  br i1 %32, label %60, label %33, !dbg !1302

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1303
  %35 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1305
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1256, !dbg !1306
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !1307
  br label %60, !dbg !1308

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1309
  %38 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1291
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !1291
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1248, !dbg !1311
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1312
  switch i32 %42, label %47 [
    i32 1, label %44
    i32 2, label %43
  ], !dbg !1313

43:                                               ; preds = %39
  br label %44, !dbg !1314

44:                                               ; preds = %39, %43
  %45 = phi i32 [ 53, %43 ], [ 51, %39 ]
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1260, !dbg !1316
  store i32 %45, ptr addrspace(271) %46, align 4, !dbg !1316
  br label %47, !dbg !1317

47:                                               ; preds = %44, %39
  %48 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1317
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1248, !dbg !1318
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !1319
  %50 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1320
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !1321
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !1321
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1320
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1260, !dbg !1322
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1322
  tail call void @Voice_PlayWithSubtitle(ptr noundef %53, i32 noundef 34661, i32 noundef %55) #5, !dbg !1323
  %56 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1324
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1248, !dbg !1325
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1326
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1252, !dbg !1327
  store i32 %58, ptr addrspace(271) %59, align 4, !dbg !1328
  br label %60, !dbg !1329

60:                                               ; preds = %29, %33, %11, %0, %47
  ret void, !dbg !1330
}

; Function Attrs: noimplicitfloat
declare !dbg !1331 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1334 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1337 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !1340 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1352
    #dbg_assign(i1 poison, !1353, !DIExpression(), !1352, ptr %2, !DIExpression(), !1363)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1369
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1370
    #dbg_assign(i1 poison, !1353, !DIExpression(), !1370, ptr %4, !DIExpression(), !1371)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1376
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1377
    #dbg_assign(i1 poison, !1353, !DIExpression(), !1377, ptr %6, !DIExpression(), !1378)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1380
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1381
    #dbg_assign(i1 poison, !1353, !DIExpression(), !1381, ptr %8, !DIExpression(), !1382)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1385
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1386
    #dbg_assign(i1 poison, !1353, !DIExpression(), !1386, ptr %10, !DIExpression(), !1387)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1389
  %12 = alloca %struct.MFlashRef, align 4, !DIAssignID !1390
    #dbg_assign(i1 poison, !1353, !DIExpression(), !1390, ptr %12, !DIExpression(), !1391)
  %13 = alloca [64 x i8], align 16, !DIAssignID !1395
  %14 = alloca [64 x i8], align 16, !DIAssignID !1396
    #dbg_assign(i1 poison, !1345, !DIExpression(), !1396, ptr %14, !DIExpression(), !1397)
    #dbg_value(ptr %0, !1344, !DIExpression(), !1397)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #4, !dbg !1398
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1399
  %16 = and i32 %15, 8, !dbg !1400
    #dbg_value(i32 %16, !1346, !DIExpression(), !1397)
  %17 = and i32 %15, 4, !dbg !1401
    #dbg_value(i32 %17, !1347, !DIExpression(), !1397)
  %18 = and i32 %15, 1, !dbg !1402
    #dbg_value(i32 %18, !1348, !DIExpression(), !1397)
  %19 = and i32 %15, 2, !dbg !1403
    #dbg_value(i32 %19, !1349, !DIExpression(), !1397)
  %20 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1404
  %21 = and i32 %20, 512, !dbg !1405
    #dbg_value(i32 %21, !1350, !DIExpression(), !1397)
  %22 = and i32 %20, 1024, !dbg !1406
    #dbg_value(i32 %22, !1351, !DIExpression(), !1397)
  %23 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1407
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1016, !dbg !1409
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1409
  %26 = and i32 %25, 2, !dbg !1410
  %27 = icmp eq i32 %26, 0, !dbg !1411
  br i1 %27, label %236, label %28, !dbg !1412

28:                                               ; preds = %1
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1212, !dbg !1413
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1413
  %31 = and i32 %30, 4, !dbg !1414
  %32 = icmp eq i32 %31, 0, !dbg !1415
  br i1 %32, label %33, label %47, !dbg !1416

33:                                               ; preds = %28
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1248, !dbg !1417
  store i32 1, ptr addrspace(271) %34, align 4, !dbg !1418
    #dbg_assign(i1 poison, !1361, !DIExpression(), !1395, ptr %13, !DIExpression(), !1391)
    #dbg_value(i32 0, !1358, !DIExpression(), !1391)
    #dbg_value(i32 0, !1359, !DIExpression(), !1391)
    #dbg_value(ptr @.str.18, !1360, !DIExpression(), !1391)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #4, !dbg !1419
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #4, !dbg !1420
  %35 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1421
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1008, !dbg !1422
    #dbg_value(ptr addrspace(271) %36, !1362, !DIExpression(), !1391)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1216, !dbg !1423
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1424
  %39 = add nsw i32 %38, 1, !dbg !1425
  %40 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str, i32 noundef %39) #5, !dbg !1426
  %41 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1427
  call void @Flash_FindLabel(ptr noundef %41, ptr noundef null, ptr noundef nonnull %13, ptr noundef nonnull %12) #5, !dbg !1428
  call void @Flash_ClipGotoLabel(ptr noundef %41, ptr noundef nonnull %12, ptr noundef nonnull @.str.18) #5, !dbg !1429
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #4, !dbg !1430
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #4, !dbg !1430
  %42 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1431
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 1212, !dbg !1432
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1433
  %45 = or i32 %44, 4, !dbg !1434
  store i32 %45, ptr addrspace(271) %43, align 4, !dbg !1435
  %46 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1436
  br label %47, !dbg !1437

47:                                               ; preds = %33, %28
  %48 = phi ptr addrspace(271) [ %46, %33 ], [ %23, %28 ], !dbg !1436
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1244, !dbg !1438
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1439
  switch i32 %50, label %236 [
    i32 0, label %51
    i32 1, label %191
  ], !dbg !1440

51:                                               ; preds = %47
  %52 = icmp eq i32 %16, 0, !dbg !1441
  br i1 %52, label %85, label %53, !dbg !1442

53:                                               ; preds = %51
    #dbg_assign(i1 poison, !1361, !DIExpression(), !1389, ptr %11, !DIExpression(), !1387)
    #dbg_value(i32 0, !1358, !DIExpression(), !1387)
    #dbg_value(i32 0, !1359, !DIExpression(), !1387)
    #dbg_value(ptr @.str.19, !1360, !DIExpression(), !1387)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #4, !dbg !1443
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #4, !dbg !1444
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1008, !dbg !1445
    #dbg_value(ptr addrspace(271) %54, !1362, !DIExpression(), !1387)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1216, !dbg !1446
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1447
  %57 = add nsw i32 %56, 1, !dbg !1448
  %58 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str, i32 noundef %57) #5, !dbg !1449
  %59 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1450
  call void @Flash_FindLabel(ptr noundef %59, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #5, !dbg !1451
  call void @Flash_ClipGotoLabel(ptr noundef %59, ptr noundef nonnull %10, ptr noundef nonnull @.str.19) #5, !dbg !1452
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #4, !dbg !1453
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #4, !dbg !1453
  %60 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1454
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1216, !dbg !1456
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 1244, !dbg !1457
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1457
  %64 = getelementptr inbounds i32, ptr addrspace(271) %61, i32 %63, !dbg !1454
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1458
  %66 = add nsw i32 %65, -1, !dbg !1459
  store i32 %66, ptr addrspace(271) %64, align 4, !dbg !1460
  %67 = icmp slt i32 %65, 1, !dbg !1461
  br i1 %67, label %68, label %74, !dbg !1462

68:                                               ; preds = %53
  %69 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1463
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1216, !dbg !1465
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1244, !dbg !1466
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1466
  %73 = getelementptr inbounds i32, ptr addrspace(271) %70, i32 %72, !dbg !1463
  store i32 4, ptr addrspace(271) %73, align 4, !dbg !1467
  br label %74, !dbg !1468

74:                                               ; preds = %68, %53
    #dbg_assign(i1 poison, !1361, !DIExpression(), !1385, ptr %9, !DIExpression(), !1382)
    #dbg_value(i32 0, !1358, !DIExpression(), !1382)
    #dbg_value(i32 0, !1359, !DIExpression(), !1382)
    #dbg_value(ptr @.str.18, !1360, !DIExpression(), !1382)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !1469
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #4, !dbg !1470
  %75 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1471
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 1008, !dbg !1472
    #dbg_value(ptr addrspace(271) %76, !1362, !DIExpression(), !1382)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 1216, !dbg !1473
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !1474
  %79 = add nsw i32 %78, 1, !dbg !1475
  %80 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str, i32 noundef %79) #5, !dbg !1476
  %81 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1477
  call void @Flash_FindLabel(ptr noundef %81, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #5, !dbg !1478
  call void @Flash_ClipGotoLabel(ptr noundef %81, ptr noundef nonnull %8, ptr noundef nonnull @.str.18) #5, !dbg !1479
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #4, !dbg !1480
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !1480
  %82 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1481
  %83 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1482
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1288, !dbg !1483
  store i32 0, ptr addrspace(271) %84, align 4, !dbg !1484
  br label %236, !dbg !1485

85:                                               ; preds = %51
  %86 = icmp eq i32 %17, 0, !dbg !1486
  br i1 %86, label %119, label %87, !dbg !1487

87:                                               ; preds = %85
    #dbg_assign(i1 poison, !1361, !DIExpression(), !1380, ptr %7, !DIExpression(), !1378)
    #dbg_value(i32 0, !1358, !DIExpression(), !1378)
    #dbg_value(i32 0, !1359, !DIExpression(), !1378)
    #dbg_value(ptr @.str.19, !1360, !DIExpression(), !1378)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !1488
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !1489
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1008, !dbg !1490
    #dbg_value(ptr addrspace(271) %88, !1362, !DIExpression(), !1378)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1216, !dbg !1491
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1492
  %91 = add nsw i32 %90, 1, !dbg !1493
  %92 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str, i32 noundef %91) #5, !dbg !1494
  %93 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !1495
  call void @Flash_FindLabel(ptr noundef %93, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #5, !dbg !1496
  call void @Flash_ClipGotoLabel(ptr noundef %93, ptr noundef nonnull %6, ptr noundef nonnull @.str.19) #5, !dbg !1497
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !1498
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !1498
  %94 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1499
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1216, !dbg !1501
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1244, !dbg !1502
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1502
  %98 = getelementptr inbounds i32, ptr addrspace(271) %95, i32 %97, !dbg !1499
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1503
  %100 = add nsw i32 %99, 1, !dbg !1504
  store i32 %100, ptr addrspace(271) %98, align 4, !dbg !1505
  %101 = icmp sgt i32 %99, 3, !dbg !1506
  br i1 %101, label %102, label %108, !dbg !1507

102:                                              ; preds = %87
  %103 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1508
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1216, !dbg !1510
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1244, !dbg !1511
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1511
  %107 = getelementptr inbounds i32, ptr addrspace(271) %104, i32 %106, !dbg !1508
  store i32 0, ptr addrspace(271) %107, align 4, !dbg !1512
  br label %108, !dbg !1513

108:                                              ; preds = %102, %87
    #dbg_assign(i1 poison, !1361, !DIExpression(), !1376, ptr %5, !DIExpression(), !1371)
    #dbg_value(i32 0, !1358, !DIExpression(), !1371)
    #dbg_value(i32 0, !1359, !DIExpression(), !1371)
    #dbg_value(ptr @.str.18, !1360, !DIExpression(), !1371)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1514
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1515
  %109 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1516
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 1008, !dbg !1517
    #dbg_value(ptr addrspace(271) %110, !1362, !DIExpression(), !1371)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 1216, !dbg !1518
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !1519
  %113 = add nsw i32 %112, 1, !dbg !1520
  %114 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef %113) #5, !dbg !1521
  %115 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !1522
  call void @Flash_FindLabel(ptr noundef %115, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1523
  call void @Flash_ClipGotoLabel(ptr noundef %115, ptr noundef nonnull %4, ptr noundef nonnull @.str.18) #5, !dbg !1524
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1525
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1525
  %116 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1526
  %117 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1527
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 1288, !dbg !1528
  store i32 0, ptr addrspace(271) %118, align 4, !dbg !1529
  br label %236, !dbg !1530

119:                                              ; preds = %85
  %120 = icmp eq i32 %18, 0, !dbg !1531
  br i1 %120, label %130, label %121, !dbg !1533

121:                                              ; preds = %119
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1280, !dbg !1534
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !1534
  %124 = icmp eq i32 %123, 0, !dbg !1537
  br i1 %124, label %236, label %125, !dbg !1538

125:                                              ; preds = %121
  %126 = add nsw i32 %123, -1, !dbg !1539
  store i32 %126, ptr addrspace(271) %122, align 4, !dbg !1541
  %127 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1542
  %128 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1543
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 1288, !dbg !1544
  store i32 0, ptr addrspace(271) %129, align 4, !dbg !1545
  br label %236, !dbg !1546

130:                                              ; preds = %119
  %131 = icmp eq i32 %19, 0, !dbg !1547
  br i1 %131, label %144, label %132, !dbg !1549

132:                                              ; preds = %130
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1280, !dbg !1550
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !1550
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1276, !dbg !1553
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !1553
  %137 = add nsw i32 %136, -1, !dbg !1554
  %138 = icmp ult i32 %134, %137, !dbg !1555
  br i1 %138, label %139, label %236, !dbg !1556

139:                                              ; preds = %132
  %140 = add nuw nsw i32 %134, 1, !dbg !1557
  store i32 %140, ptr addrspace(271) %133, align 4, !dbg !1559
  %141 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1560
  %142 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1561
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 1288, !dbg !1562
  store i32 0, ptr addrspace(271) %143, align 4, !dbg !1563
  br label %236, !dbg !1564

144:                                              ; preds = %130
  %145 = icmp eq i32 %21, 0, !dbg !1565
  br i1 %145, label %170, label %146, !dbg !1567

146:                                              ; preds = %144
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1280, !dbg !1568
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !1568
  %149 = mul nsw i32 %148, 5, !dbg !1570
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1216, !dbg !1571
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !1572
  %152 = add nsw i32 %149, %151, !dbg !1573
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1284, !dbg !1574
  store i32 %152, ptr addrspace(271) %153, align 4, !dbg !1575
  call void @MisSel_ClipGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.20) #6, !dbg !1576
  %154 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1577
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1216, !dbg !1578
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1244, !dbg !1579
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !1579
  %158 = getelementptr inbounds i32, ptr addrspace(271) %155, i32 %157, !dbg !1577
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1577
  %160 = add nsw i32 %159, 1, !dbg !1580
  %161 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %14, ptr noundef nonnull @.str.21, i32 noundef %160) #5, !dbg !1581
  %162 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1582
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 1008, !dbg !1583
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !1584
  call void @Flash_GotoLabel(ptr noundef %164, ptr noundef nonnull %14, i32 noundef 1) #5, !dbg !1585
  %165 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1586
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 1244, !dbg !1587
  store i32 1, ptr addrspace(271) %166, align 4, !dbg !1588
  %167 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1589
  %168 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1590
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 1288, !dbg !1591
  store i32 0, ptr addrspace(271) %169, align 4, !dbg !1592
  br label %236, !dbg !1593

170:                                              ; preds = %144
  %171 = icmp eq i32 %22, 0, !dbg !1594
  br i1 %171, label %179, label %172, !dbg !1596

172:                                              ; preds = %170
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1597
  store i32 0, ptr %0, align 4, !dbg !1599
  %173 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1600
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 1008, !dbg !1601
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !1602
  call void @Flash_GotoLabel(ptr noundef %175, ptr noundef nonnull @.str.22, i32 noundef 1) #5, !dbg !1603
  %176 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !1604
  %177 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1605
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1288, !dbg !1606
  store i32 0, ptr addrspace(271) %178, align 4, !dbg !1607
  br label %236, !dbg !1608

179:                                              ; preds = %170
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1288, !dbg !1609
  %181 = load i32, ptr addrspace(271) %180, align 4, !dbg !1611
  %182 = add nsw i32 %181, 1, !dbg !1612
  store i32 %182, ptr addrspace(271) %180, align 4, !dbg !1613
  %183 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1614
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 1288, !dbg !1616
  %185 = load i32, ptr addrspace(271) %184, align 4, !dbg !1616
  %186 = icmp eq i32 %185, 1800, !dbg !1617
  br i1 %186, label %187, label %236, !dbg !1618

187:                                              ; preds = %179
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 1248, !dbg !1619
  store i32 2, ptr addrspace(271) %188, align 4, !dbg !1621
  %189 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1622
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 1288, !dbg !1623
  store i32 0, ptr addrspace(271) %190, align 4, !dbg !1624
  br label %236, !dbg !1625

191:                                              ; preds = %47
  %192 = icmp eq i32 %21, 0, !dbg !1626
  br i1 %192, label %214, label %193, !dbg !1627

193:                                              ; preds = %191
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1212, !dbg !1628
  %195 = load i32, ptr addrspace(271) %194, align 4, !dbg !1630
  %196 = or i32 %195, 1, !dbg !1631
  store i32 %196, ptr addrspace(271) %194, align 4, !dbg !1632
  %197 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1633
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 1212, !dbg !1634
  %199 = load i32, ptr addrspace(271) %198, align 4, !dbg !1635
  %200 = or i32 %199, 2, !dbg !1636
  store i32 %200, ptr addrspace(271) %198, align 4, !dbg !1637
  %201 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1638
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 1232, !dbg !1639
  store i32 15, ptr addrspace(271) %202, align 4, !dbg !1640
  %203 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1641
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 1280, !dbg !1642
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !1643
  %206 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1644
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 1596, !dbg !1645
  store i32 %205, ptr addrspace(271) %207, align 4, !dbg !1646
  %208 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1647
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 1216, !dbg !1648
  %210 = load i32, ptr addrspace(271) %209, align 4, !dbg !1649
  %211 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1650
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 1600, !dbg !1651
  store i32 %210, ptr addrspace(271) %212, align 4, !dbg !1652
  %213 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1653
  br label %236, !dbg !1654

214:                                              ; preds = %191
  %215 = icmp eq i32 %22, 0, !dbg !1655
  br i1 %215, label %236, label %216, !dbg !1656

216:                                              ; preds = %214
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !1657
    #dbg_assign(i1 poison, !1361, !DIExpression(), !1369, ptr %3, !DIExpression(), !1363)
    #dbg_value(i32 0, !1358, !DIExpression(), !1363)
    #dbg_value(i32 0, !1359, !DIExpression(), !1363)
    #dbg_value(ptr @.str.23, !1360, !DIExpression(), !1363)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1658
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1659
  %217 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1660
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 1008, !dbg !1661
    #dbg_value(ptr addrspace(271) %218, !1362, !DIExpression(), !1363)
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 1216, !dbg !1662
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1663
  %221 = add nsw i32 %220, 1, !dbg !1664
  %222 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef %221) #5, !dbg !1665
  %223 = addrspacecast ptr addrspace(271) %218 to ptr, !dbg !1666
  call void @Flash_FindLabel(ptr noundef %223, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !1667
  call void @Flash_ClipGotoLabel(ptr noundef %223, ptr noundef nonnull %2, ptr noundef nonnull @.str.23) #5, !dbg !1668
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1669
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1669
  %224 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1670
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 1216, !dbg !1671
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 1244, !dbg !1672
  %227 = load i32, ptr addrspace(271) %226, align 4, !dbg !1672
  %228 = getelementptr inbounds i32, ptr addrspace(271) %225, i32 %227, !dbg !1670
  %229 = load i32, ptr addrspace(271) %228, align 4, !dbg !1670
  %230 = add nsw i32 %229, 1, !dbg !1673
  %231 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %14, ptr noundef nonnull @.str.24, i32 noundef %230) #5, !dbg !1674
  %232 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1675
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 1008, !dbg !1676
  %234 = addrspacecast ptr addrspace(271) %233 to ptr, !dbg !1677
  call void @Flash_GotoLabel(ptr noundef %234, ptr noundef nonnull %14, i32 noundef 1) #5, !dbg !1678
  %235 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !1679
  br label %236, !dbg !1680

236:                                              ; preds = %47, %108, %139, %132, %172, %187, %179, %146, %121, %125, %74, %214, %216, %193, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #4, !dbg !1681
  ret void, !dbg !1682
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MisSel_ClipGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1354 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1683
    #dbg_assign(i1 poison, !1353, !DIExpression(), !1683, ptr %4, !DIExpression(), !1684)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1685
    #dbg_assign(i1 poison, !1361, !DIExpression(), !1685, ptr %5, !DIExpression(), !1684)
    #dbg_value(i32 %0, !1358, !DIExpression(), !1684)
    #dbg_value(i32 %1, !1359, !DIExpression(), !1684)
    #dbg_value(ptr %2, !1360, !DIExpression(), !1684)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1686
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1687
  %6 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1688
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1008, !dbg !1689
  %8 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %7, i32 %0, !dbg !1690
    #dbg_value(ptr addrspace(271) %8, !1362, !DIExpression(), !1684)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1216, !dbg !1691
  %10 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %1, !dbg !1692
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1692
  %12 = add nsw i32 %11, 1, !dbg !1693
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef %12) #5, !dbg !1694
  %14 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1695
  call void @Flash_FindLabel(ptr noundef %14, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1696
  call void @Flash_ClipGotoLabel(ptr noundef %14, ptr noundef nonnull %4, ptr noundef %2) #5, !dbg !1697
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1698
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1698
  ret void, !dbg !1699
}

; Function Attrs: noimplicitfloat
declare !dbg !1700 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1703 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1706 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @MisSel_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !1709 {
  %2 = alloca %struct.Mission100View, align 4, !DIAssignID !1713
  %3 = alloca i32, align 4, !DIAssignID !1714
    #dbg_assign(i1 poison, !1712, !DIExpression(), !1714, ptr %3, !DIExpression(), !1715)
    #dbg_value(i32 %0, !1711, !DIExpression(), !1715)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1716
  store i32 1, ptr %3, align 4, !dbg !1717, !DIAssignID !1718
    #dbg_assign(i32 1, !1712, !DIExpression(), !1718, ptr %3, !DIExpression(), !1715)
  tail call void @MisSel_Init(i32 noundef %0) #6, !dbg !1719
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1720
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 1932
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 52
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 2732
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 2924
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 92
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 112
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 72
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 116
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 120
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 124
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 128
  br label %20, !dbg !1721

20:                                               ; preds = %316, %1
  call void @Gfx_BeginFrame() #5, !dbg !1722
  call void @Pad_Update() #5, !dbg !1724
  call void @Snd_Update() #5, !dbg !1725
  call void @ColorFade_Update() #5, !dbg !1726
  %21 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1727
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 20, !dbg !1729
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1729
  %24 = and i32 %23, 256, !dbg !1730
  %25 = icmp eq i32 %24, 0, !dbg !1731
  br i1 %25, label %26, label %38, !dbg !1732

26:                                               ; preds = %20
  %27 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1733
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1232, !dbg !1734
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1734
  %30 = icmp sgt i32 %29, 0, !dbg !1735
  br i1 %30, label %31, label %34, !dbg !1736

31:                                               ; preds = %26
  %32 = add nsw i32 %29, -1, !dbg !1737
  store i32 %32, ptr addrspace(271) %28, align 4, !dbg !1738
  %33 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1739
  br label %34, !dbg !1740

34:                                               ; preds = %31, %26
  %35 = phi ptr addrspace(271) [ %27, %26 ], [ %33, %31 ], !dbg !1739
    #dbg_value(i32 0, !1243, !DIExpression(), !1741)
    #dbg_value(i32 poison, !1243, !DIExpression(), !1741)
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1008, !dbg !1742
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1743
  call void @Flash_Advance(ptr noundef %37) #5, !dbg !1744
    #dbg_value(i32 poison, !1243, !DIExpression(), !1741)
  br label %38, !dbg !1745

38:                                               ; preds = %20, %34
  call void @MisSel_UpdateVoice() #6, !dbg !1746
  call void @MisSel_Draw() #6, !dbg !1747
    #dbg_assign(i1 poison, !1748, !DIExpression(), !1713, ptr %2, !DIExpression(), !1808)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1810
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(3116) %2, i8 0, i64 3116, i1 false), !dbg !1811, !DIAssignID !1812
    #dbg_assign(i8 0, !1748, !DIExpression(), !1812, ptr %2, !DIExpression(), !1808)
  %39 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1813
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1280, !dbg !1814
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1815
  store i32 %41, ptr %4, align 4, !dbg !1816, !DIAssignID !1817
    #dbg_assign(i32 %41, !1748, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1817, ptr %4, !DIExpression(), !1808)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1276, !dbg !1818
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1819
  store i32 %43, ptr %5, align 4, !dbg !1820, !DIAssignID !1821
    #dbg_assign(i32 %43, !1748, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1821, ptr %5, !DIExpression(), !1808)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1216, !dbg !1822
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1823
  store i32 %45, ptr %6, align 4, !dbg !1824, !DIAssignID !1825
    #dbg_assign(i32 %45, !1748, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1825, ptr %6, !DIExpression(), !1808)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1244, !dbg !1826
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1827
  store i32 %47, ptr %7, align 4, !dbg !1828, !DIAssignID !1829
    #dbg_assign(i32 %47, !1748, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1829, ptr %7, !DIExpression(), !1808)
  %48 = call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1830
  %49 = icmp eq i32 %48, 5, !dbg !1832
  br i1 %49, label %55, label %50, !dbg !1833

50:                                               ; preds = %38
  %51 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1834
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 1260, !dbg !1835
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1835
  %54 = add nsw i32 %53, 1, !dbg !1836
  store i32 %54, ptr %2, align 4, !dbg !1837, !DIAssignID !1838
    #dbg_assign(i32 %54, !1748, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1838, ptr %2, !DIExpression(), !1808)
  br label %55, !dbg !1839

55:                                               ; preds = %50, %38
  %56 = icmp ugt i32 %41, 19, !dbg !1840
  %57 = icmp ugt i32 %45, 4
  %58 = select i1 %56, i1 true, i1 %57, !dbg !1842
  br i1 %58, label %281, label %59, !dbg !1842

59:                                               ; preds = %55
    #dbg_value(i32 0, !1752, !DIExpression(), !1808)
  %60 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1843
  br label %61, !dbg !1846

61:                                               ; preds = %93, %59
  %62 = phi ptr addrspace(271) [ %60, %59 ], [ %94, %93 ], !dbg !1843
  %63 = phi i64 [ 0, %59 ], [ %106, %93 ]
    #dbg_value(i64 %63, !1752, !DIExpression(), !1808)
  %64 = load i32, ptr %4, align 4, !dbg !1847
  %65 = mul nsw i32 %64, 5, !dbg !1848
  %66 = trunc nuw nsw i64 %63 to i32, !dbg !1849
  %67 = add nsw i32 %65, %66, !dbg !1849
    #dbg_value(i32 %67, !1753, !DIExpression(), !1808)
  %68 = getelementptr inbounds nuw [160 x i8], ptr %8, i64 %63, !dbg !1850
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 12, !dbg !1851
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !1851
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !1843
    #dbg_value(ptr %68, !1852, !DIExpression(), !1863)
    #dbg_value(i32 160, !1858, !DIExpression(), !1863)
    #dbg_value(ptr %71, !1859, !DIExpression(), !1863)
    #dbg_value(i32 %67, !1860, !DIExpression(DW_OP_plus_uconst, 216, DW_OP_stack_value), !1863)
    #dbg_value(ptr %71, !1861, !DIExpression(), !1863)
  %72 = icmp eq ptr %71, null, !dbg !1865
  %73 = icmp slt i32 %67, -216
  %74 = or i1 %73, %72, !dbg !1867
  br i1 %74, label %93, label %75, !dbg !1867

75:                                               ; preds = %61
    #dbg_value(i32 %67, !1860, !DIExpression(DW_OP_plus_uconst, 216, DW_OP_stack_value), !1863)
  %76 = add nsw i32 %67, 217, !dbg !1868
  %77 = getelementptr inbounds nuw i8, ptr %71, i64 4, !dbg !1869
  %78 = load i32, ptr %77, align 4, !dbg !1869
  %79 = lshr i32 %78, 2, !dbg !1870
  %80 = icmp samesign ult i32 %76, %79, !dbg !1871
  br i1 %80, label %81, label %93, !dbg !1872

81:                                               ; preds = %75
  %82 = zext nneg i32 %76 to i64, !dbg !1873
  %83 = getelementptr inbounds nuw i32, ptr %71, i64 %82, !dbg !1873
  %84 = load i32, ptr %83, align 4, !dbg !1873
  %85 = and i32 %84, -4, !dbg !1874
  %86 = zext i32 %85 to i64, !dbg !1875
  %87 = getelementptr inbounds nuw i8, ptr %71, i64 %86, !dbg !1876
    #dbg_value(ptr %87, !1862, !DIExpression(), !1863)
  %88 = load i16, ptr %87, align 2, !dbg !1877
  %89 = icmp eq i16 %88, -257, !dbg !1879
  br i1 %89, label %90, label %93, !dbg !1880

90:                                               ; preds = %81
  %91 = call i32 @PortA11y_Utf8(ptr noundef nonnull %68, i32 noundef 160, ptr noundef nonnull %87) #5, !dbg !1881
  %92 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !1843
  br label %93, !dbg !1881

93:                                               ; preds = %90, %81, %75, %61
  %94 = phi ptr addrspace(271) [ %62, %61 ], [ %62, %75 ], [ %62, %81 ], [ %92, %90 ]
  %95 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1882
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 652, !dbg !1883
  %97 = getelementptr inbounds %struct.UoMissionRec, ptr addrspace(271) %96, i32 %67, !dbg !1882
  %98 = load i8, ptr addrspace(271) %97, align 4, !dbg !1884
  %99 = zext i8 %98 to i32, !dbg !1885
  %100 = getelementptr inbounds nuw i32, ptr %9, i64 %63, !dbg !1886
  store i32 %99, ptr %100, align 4, !dbg !1887
  %101 = getelementptr %struct.UoMissionRec, ptr addrspace(271) %95, i32 %67, !dbg !1888
  %102 = getelementptr i8, ptr addrspace(271) %101, i32 653, !dbg !1889
  %103 = load i8, ptr addrspace(271) %102, align 1, !dbg !1890
  %104 = zext i8 %103 to i32, !dbg !1891
  %105 = getelementptr inbounds nuw i32, ptr %10, i64 %63, !dbg !1892
  store i32 %104, ptr %105, align 4, !dbg !1893
  %106 = add nuw nsw i64 %63, 1, !dbg !1894
    #dbg_value(i64 %106, !1752, !DIExpression(), !1808)
  %107 = icmp eq i64 %106, 5, !dbg !1895
  br i1 %107, label %108, label %61, !dbg !1896, !llvm.loop !1897

108:                                              ; preds = %93
  %109 = load i32, ptr %4, align 4, !dbg !1900
  %110 = mul nsw i32 %109, 5, !dbg !1901
  %111 = load i32, ptr %6, align 4, !dbg !1902
  %112 = add nsw i32 %110, %111, !dbg !1903
    #dbg_value(i32 %112, !1753, !DIExpression(), !1808)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1000, !dbg !1904
  %114 = load ptr addrspace(271), ptr addrspace(271) %113, align 4, !dbg !1904
  %115 = getelementptr inbounds %struct.MisSelDef, ptr addrspace(271) %114, i32 %112, !dbg !1905
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !1906
    #dbg_value(ptr %116, !1754, !DIExpression(), !1808)
  %117 = getelementptr inbounds %struct.UoMissionRec, ptr addrspace(271) %96, i32 %112, !dbg !1907
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !1908
    #dbg_value(ptr %118, !1757, !DIExpression(), !1808)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 12, !dbg !1909
  %120 = load ptr addrspace(271), ptr addrspace(271) %119, align 4, !dbg !1909
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1910
  %122 = getelementptr inbounds nuw i8, ptr %116, i64 24, !dbg !1911
  %123 = load i32, ptr %122, align 4, !dbg !1911
    #dbg_value(ptr %11, !1852, !DIExpression(), !1912)
    #dbg_value(i32 192, !1858, !DIExpression(), !1912)
    #dbg_value(ptr %121, !1859, !DIExpression(), !1912)
    #dbg_value(i32 %123, !1860, !DIExpression(DW_OP_plus_uconst, 328, DW_OP_stack_value), !1912)
    #dbg_value(ptr %121, !1861, !DIExpression(), !1912)
  %124 = icmp eq ptr %121, null, !dbg !1914
  %125 = icmp slt i32 %123, -328
  %126 = or i1 %124, %125, !dbg !1915
  br i1 %126, label %145, label %127, !dbg !1915

127:                                              ; preds = %108
    #dbg_value(i32 %123, !1860, !DIExpression(DW_OP_plus_uconst, 328, DW_OP_stack_value), !1912)
  %128 = add nsw i32 %123, 329, !dbg !1916
  %129 = getelementptr inbounds nuw i8, ptr %121, i64 4, !dbg !1917
  %130 = load i32, ptr %129, align 4, !dbg !1917
  %131 = lshr i32 %130, 2, !dbg !1918
  %132 = icmp samesign ult i32 %128, %131, !dbg !1919
  br i1 %132, label %133, label %145, !dbg !1920

133:                                              ; preds = %127
  %134 = zext nneg i32 %128 to i64, !dbg !1921
  %135 = getelementptr inbounds nuw i32, ptr %121, i64 %134, !dbg !1921
  %136 = load i32, ptr %135, align 4, !dbg !1921
  %137 = and i32 %136, -4, !dbg !1922
  %138 = zext i32 %137 to i64, !dbg !1923
  %139 = getelementptr inbounds nuw i8, ptr %121, i64 %138, !dbg !1924
    #dbg_value(ptr %139, !1862, !DIExpression(), !1912)
  %140 = load i16, ptr %139, align 2, !dbg !1925
  %141 = icmp eq i16 %140, -257, !dbg !1926
  br i1 %141, label %142, label %145, !dbg !1927

142:                                              ; preds = %133
  %143 = call i32 @PortA11y_Utf8(ptr noundef nonnull %11, i32 noundef 192, ptr noundef nonnull %139) #5, !dbg !1928
  %144 = load ptr addrspace(271), ptr @gMisSel, align 4
  br label %145, !dbg !1928

145:                                              ; preds = %142, %133, %127, %108
  %146 = phi ptr addrspace(271) [ %94, %108 ], [ %94, %127 ], [ %94, %133 ], [ %144, %142 ]
  %147 = getelementptr inbounds nuw i8, ptr %116, i64 28, !dbg !1929
  %148 = load i32, ptr %147, align 4, !dbg !1929
  %149 = icmp eq i32 %148, 0, !dbg !1931
  br i1 %149, label %175, label %150, !dbg !1932

150:                                              ; preds = %145
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 12, !dbg !1933
  %152 = load ptr addrspace(271), ptr addrspace(271) %151, align 4, !dbg !1933
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !1934
    #dbg_value(ptr %12, !1852, !DIExpression(), !1935)
    #dbg_value(i32 192, !1858, !DIExpression(), !1935)
    #dbg_value(ptr %153, !1859, !DIExpression(), !1935)
    #dbg_value(i32 %148, !1860, !DIExpression(DW_OP_plus_uconst, 342, DW_OP_stack_value), !1935)
    #dbg_value(ptr %153, !1861, !DIExpression(), !1935)
  %154 = icmp eq ptr %153, null, !dbg !1937
  %155 = icmp slt i32 %148, -342
  %156 = or i1 %155, %154, !dbg !1938
  br i1 %156, label %175, label %157, !dbg !1938

157:                                              ; preds = %150
    #dbg_value(i32 %148, !1860, !DIExpression(DW_OP_plus_uconst, 342, DW_OP_stack_value), !1935)
  %158 = add nsw i32 %148, 343, !dbg !1939
  %159 = getelementptr inbounds nuw i8, ptr %153, i64 4, !dbg !1940
  %160 = load i32, ptr %159, align 4, !dbg !1940
  %161 = lshr i32 %160, 2, !dbg !1941
  %162 = icmp samesign ult i32 %158, %161, !dbg !1942
  br i1 %162, label %163, label %175, !dbg !1943

163:                                              ; preds = %157
  %164 = zext nneg i32 %158 to i64, !dbg !1944
  %165 = getelementptr inbounds nuw i32, ptr %153, i64 %164, !dbg !1944
  %166 = load i32, ptr %165, align 4, !dbg !1944
  %167 = and i32 %166, -4, !dbg !1945
  %168 = zext i32 %167 to i64, !dbg !1946
  %169 = getelementptr inbounds nuw i8, ptr %153, i64 %168, !dbg !1947
    #dbg_value(ptr %169, !1862, !DIExpression(), !1935)
  %170 = load i16, ptr %169, align 2, !dbg !1948
  %171 = icmp eq i16 %170, -257, !dbg !1949
  br i1 %171, label %172, label %175, !dbg !1950

172:                                              ; preds = %163
  %173 = call i32 @PortA11y_Utf8(ptr noundef nonnull %12, i32 noundef 192, ptr noundef nonnull %169) #5, !dbg !1951
  %174 = load ptr addrspace(271), ptr @gMisSel, align 4
  br label %175, !dbg !1951

175:                                              ; preds = %172, %163, %157, %150, %145
  %176 = phi ptr addrspace(271) [ %174, %172 ], [ %146, %163 ], [ %146, %157 ], [ %146, %150 ], [ %146, %145 ]
    #dbg_value(i32 0, !1752, !DIExpression(), !1808)
  %177 = getelementptr inbounds nuw i8, ptr %116, i64 32, !dbg !1952
    #dbg_value(i32 0, !1752, !DIExpression(), !1808)
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1004
    #dbg_value(i64 0, !1752, !DIExpression(), !1808)
  %179 = load i32, ptr %177, align 4, !dbg !1953
  %180 = icmp ult i32 %179, 1024, !dbg !1954
  br i1 %180, label %181, label %268, !dbg !1955

181:                                              ; preds = %175
  %182 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1956
  %183 = getelementptr inbounds nuw %struct.MisSelOpp, ptr addrspace(271) %182, i32 %179, !dbg !1957
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !1958
    #dbg_value(i32 %184, !1771, !DIExpression(), !1959)
  %185 = icmp eq i32 %184, 999, !dbg !1960
  br i1 %185, label %268, label %186, !dbg !1962

186:                                              ; preds = %181
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 4, !dbg !1963
  %188 = load i32, ptr addrspace(271) %187, align 4, !dbg !1964
  %189 = load i32, ptr %14, align 4, !dbg !1965
  %190 = sext i32 %189 to i64, !dbg !1966
  %191 = getelementptr inbounds i32, ptr %13, i64 %190, !dbg !1966
  store i32 %188, ptr %191, align 4, !dbg !1967
  %192 = load i32, ptr %14, align 4, !dbg !1968
  %193 = add nsw i32 %192, 1, !dbg !1969
  store i32 %193, ptr %14, align 4, !dbg !1970, !DIAssignID !1971
    #dbg_assign(i32 %193, !1748, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1971, ptr %14, !DIExpression(), !1808)
  %194 = sext i32 %192 to i64, !dbg !1972
  %195 = getelementptr inbounds i32, ptr %15, i64 %194, !dbg !1972
  store i32 %184, ptr %195, align 4, !dbg !1973
    #dbg_value(i64 1, !1752, !DIExpression(), !1808)
  %196 = getelementptr inbounds nuw i8, ptr %116, i64 36, !dbg !1953
  %197 = load i32, ptr %196, align 4, !dbg !1953
  %198 = icmp ult i32 %197, 1024, !dbg !1954
  br i1 %198, label %199, label %268, !dbg !1974

199:                                              ; preds = %186
  %200 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1956
  %201 = getelementptr inbounds nuw %struct.MisSelOpp, ptr addrspace(271) %200, i32 %197, !dbg !1957
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1975
    #dbg_value(i32 %202, !1771, !DIExpression(), !1959)
  %203 = icmp eq i32 %202, 999, !dbg !1976
  br i1 %203, label %268, label %204, !dbg !1977

204:                                              ; preds = %199
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 4, !dbg !1963
  %206 = load i32, ptr addrspace(271) %205, align 4, !dbg !1978
  %207 = load i32, ptr %14, align 4, !dbg !1965
  %208 = sext i32 %207 to i64, !dbg !1966
  %209 = getelementptr inbounds i32, ptr %13, i64 %208, !dbg !1966
  store i32 %206, ptr %209, align 4, !dbg !1979
  %210 = load i32, ptr %14, align 4, !dbg !1968
  %211 = add nsw i32 %210, 1, !dbg !1980
  store i32 %211, ptr %14, align 4, !dbg !1981, !DIAssignID !1971
    #dbg_assign(i32 %211, !1748, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1971, ptr %14, !DIExpression(), !1808)
  %212 = sext i32 %210 to i64, !dbg !1972
  %213 = getelementptr inbounds i32, ptr %15, i64 %212, !dbg !1972
  store i32 %202, ptr %213, align 4, !dbg !1982
    #dbg_value(i64 2, !1752, !DIExpression(), !1808)
  %214 = getelementptr inbounds nuw i8, ptr %116, i64 40, !dbg !1953
  %215 = load i32, ptr %214, align 4, !dbg !1953
  %216 = icmp ult i32 %215, 1024, !dbg !1954
  br i1 %216, label %217, label %268, !dbg !1983

217:                                              ; preds = %204
  %218 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1956
  %219 = getelementptr inbounds nuw %struct.MisSelOpp, ptr addrspace(271) %218, i32 %215, !dbg !1957
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1984
    #dbg_value(i32 %220, !1771, !DIExpression(), !1959)
  %221 = icmp eq i32 %220, 999, !dbg !1985
  br i1 %221, label %268, label %222, !dbg !1986

222:                                              ; preds = %217
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 4, !dbg !1963
  %224 = load i32, ptr addrspace(271) %223, align 4, !dbg !1987
  %225 = load i32, ptr %14, align 4, !dbg !1965
  %226 = sext i32 %225 to i64, !dbg !1966
  %227 = getelementptr inbounds i32, ptr %13, i64 %226, !dbg !1966
  store i32 %224, ptr %227, align 4, !dbg !1988
  %228 = load i32, ptr %14, align 4, !dbg !1968
  %229 = add nsw i32 %228, 1, !dbg !1989
  store i32 %229, ptr %14, align 4, !dbg !1990, !DIAssignID !1971
    #dbg_assign(i32 %229, !1748, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1971, ptr %14, !DIExpression(), !1808)
  %230 = sext i32 %228 to i64, !dbg !1972
  %231 = getelementptr inbounds i32, ptr %15, i64 %230, !dbg !1972
  store i32 %220, ptr %231, align 4, !dbg !1991
    #dbg_value(i64 3, !1752, !DIExpression(), !1808)
  %232 = getelementptr inbounds nuw i8, ptr %116, i64 44, !dbg !1953
  %233 = load i32, ptr %232, align 4, !dbg !1953
  %234 = icmp ult i32 %233, 1024, !dbg !1954
  br i1 %234, label %235, label %268, !dbg !1992

235:                                              ; preds = %222
  %236 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1956
  %237 = getelementptr inbounds nuw %struct.MisSelOpp, ptr addrspace(271) %236, i32 %233, !dbg !1957
  %238 = load i32, ptr addrspace(271) %237, align 4, !dbg !1993
    #dbg_value(i32 %238, !1771, !DIExpression(), !1959)
  %239 = icmp eq i32 %238, 999, !dbg !1994
  br i1 %239, label %268, label %240, !dbg !1995

240:                                              ; preds = %235
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 4, !dbg !1963
  %242 = load i32, ptr addrspace(271) %241, align 4, !dbg !1996
  %243 = load i32, ptr %14, align 4, !dbg !1965
  %244 = sext i32 %243 to i64, !dbg !1966
  %245 = getelementptr inbounds i32, ptr %13, i64 %244, !dbg !1966
  store i32 %242, ptr %245, align 4, !dbg !1997
  %246 = load i32, ptr %14, align 4, !dbg !1968
  %247 = add nsw i32 %246, 1, !dbg !1998
  store i32 %247, ptr %14, align 4, !dbg !1999, !DIAssignID !1971
    #dbg_assign(i32 %247, !1748, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1971, ptr %14, !DIExpression(), !1808)
  %248 = sext i32 %246 to i64, !dbg !1972
  %249 = getelementptr inbounds i32, ptr %15, i64 %248, !dbg !1972
  store i32 %238, ptr %249, align 4, !dbg !2000
    #dbg_value(i64 4, !1752, !DIExpression(), !1808)
  %250 = getelementptr inbounds nuw i8, ptr %116, i64 48, !dbg !1953
  %251 = load i32, ptr %250, align 4, !dbg !1953
  %252 = icmp ult i32 %251, 1024, !dbg !1954
  br i1 %252, label %253, label %268, !dbg !2001

253:                                              ; preds = %240
  %254 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1956
  %255 = getelementptr inbounds nuw %struct.MisSelOpp, ptr addrspace(271) %254, i32 %251, !dbg !1957
  %256 = load i32, ptr addrspace(271) %255, align 4, !dbg !2002
    #dbg_value(i32 %256, !1771, !DIExpression(), !1959)
  %257 = icmp eq i32 %256, 999, !dbg !2003
  br i1 %257, label %268, label %258, !dbg !2004

258:                                              ; preds = %253
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 4, !dbg !1963
  %260 = load i32, ptr addrspace(271) %259, align 4, !dbg !2005
  %261 = load i32, ptr %14, align 4, !dbg !1965
  %262 = sext i32 %261 to i64, !dbg !1966
  %263 = getelementptr inbounds i32, ptr %13, i64 %262, !dbg !1966
  store i32 %260, ptr %263, align 4, !dbg !2006
  %264 = load i32, ptr %14, align 4, !dbg !1968
  %265 = add nsw i32 %264, 1, !dbg !2007
  store i32 %265, ptr %14, align 4, !dbg !2008, !DIAssignID !1971
    #dbg_assign(i32 %265, !1748, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1971, ptr %14, !DIExpression(), !1808)
  %266 = sext i32 %264 to i64, !dbg !1972
  %267 = getelementptr inbounds i32, ptr %15, i64 %266, !dbg !1972
  store i32 %256, ptr %267, align 4, !dbg !2009
    #dbg_value(i64 5, !1752, !DIExpression(), !1808)
  br label %268, !dbg !2010

268:                                              ; preds = %258, %253, %240, %235, %222, %217, %204, %199, %186, %181, %175
  %269 = getelementptr inbounds nuw i8, ptr %118, i64 8, !dbg !2011
  %270 = load i32, ptr %269, align 4, !dbg !2011
  %271 = mul nsw i32 %270, 100, !dbg !2012
  store i32 %271, ptr %16, align 4, !dbg !2013, !DIAssignID !2014
    #dbg_assign(i32 %271, !1748, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !2014, ptr %16, !DIExpression(), !1808)
  %272 = getelementptr inbounds nuw i8, ptr %118, i64 2, !dbg !2015
  %273 = load i8, ptr %272, align 2, !dbg !2016
  %274 = zext i8 %273 to i32, !dbg !2017
  store i32 %274, ptr %17, align 4, !dbg !2018, !DIAssignID !2019
    #dbg_assign(i32 %274, !1748, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !2019, ptr %17, !DIExpression(), !1808)
  %275 = getelementptr inbounds nuw i8, ptr %118, i64 3, !dbg !2020
  %276 = load i8, ptr %275, align 1, !dbg !2021
  %277 = zext i8 %276 to i32, !dbg !2022
  store i32 %277, ptr %18, align 4, !dbg !2023, !DIAssignID !2024
    #dbg_assign(i32 %277, !1748, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !2024, ptr %18, !DIExpression(), !1808)
  %278 = getelementptr inbounds nuw i8, ptr %118, i64 4, !dbg !2025
  %279 = load i8, ptr %278, align 4, !dbg !2026
  %280 = zext i8 %279 to i32, !dbg !2027
  store i32 %280, ptr %19, align 4, !dbg !2028, !DIAssignID !2029
    #dbg_assign(i32 %280, !1748, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !2029, ptr %19, !DIExpression(), !1808)
  br label %281, !dbg !2030

281:                                              ; preds = %55, %268
  %282 = phi ptr [ %2, %268 ], [ null, %55 ]
  call void @Port_Mission100Publish(ptr noundef %282) #5, !dbg !1808
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !2030
  call void @ColorFade_Draw() #5, !dbg !2031
  call void @Gfx_EndFrame(i32 noundef 1) #5, !dbg !2032
  call void @Dma_Flush() #5, !dbg !2033
  call void @File_Stub264D90() #5, !dbg !2034
  %283 = call i32 @ColorFade_IsInDone() #5, !dbg !2035
  %284 = icmp eq i32 %283, 0, !dbg !2037
  br i1 %284, label %298, label %285, !dbg !2038

285:                                              ; preds = %281
  %286 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !2039
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 1212, !dbg !2042
  %288 = load i32, ptr addrspace(271) %287, align 4, !dbg !2042
  %289 = and i32 %288, 8, !dbg !2043
  %290 = icmp eq i32 %289, 0, !dbg !2044
  br i1 %290, label %291, label %298, !dbg !2045

291:                                              ; preds = %285
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 1016, !dbg !2046
  %293 = load i32, ptr addrspace(271) %292, align 4, !dbg !2046
  %294 = and i32 %293, 2, !dbg !2047
  %295 = icmp eq i32 %294, 0, !dbg !2048
  br i1 %295, label %298, label %296, !dbg !2049

296:                                              ; preds = %291
  %297 = or disjoint i32 %288, 8, !dbg !2050
  store i32 %297, ptr addrspace(271) %287, align 4, !dbg !2052
  br label %298, !dbg !2053

298:                                              ; preds = %285, %291, %296, %281
  %299 = call i32 @ColorFade_IsFadingOut() #5, !dbg !2054
  %300 = icmp eq i32 %299, 0, !dbg !2056
  br i1 %300, label %302, label %301, !dbg !2057

301:                                              ; preds = %298
  call void @Bgm_FadeOutStep() #5, !dbg !2058
  call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !2060
  br label %316, !dbg !2061

302:                                              ; preds = %298
  %303 = call i32 @ColorFade_IsOutDone() #5, !dbg !2062
  %304 = icmp eq i32 %303, 0, !dbg !2064
  br i1 %304, label %305, label %322, !dbg !2065

305:                                              ; preds = %302
  %306 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !2066
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 1212, !dbg !2068
  %308 = load i32, ptr addrspace(271) %307, align 4, !dbg !2068
  %309 = and i32 %308, 2, !dbg !2069
  %310 = icmp eq i32 %309, 0, !dbg !2070
  br i1 %310, label %317, label %311, !dbg !2071

311:                                              ; preds = %305
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 1232, !dbg !2072
  %313 = load i32, ptr addrspace(271) %312, align 4, !dbg !2072
  %314 = icmp eq i32 %313, 0, !dbg !2075
  br i1 %314, label %315, label %316, !dbg !2076

315:                                              ; preds = %311
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !2077
  br label %316, !dbg !2079

316:                                              ; preds = %315, %311, %321, %317, %301
  br label %20, !dbg !1722

317:                                              ; preds = %305
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 1248, !dbg !2080
  %319 = load i32, ptr addrspace(271) %318, align 4, !dbg !2080
  %320 = icmp eq i32 %319, 0, !dbg !2082
  br i1 %320, label %321, label %316, !dbg !2083

321:                                              ; preds = %317
  call void @MisSel_Input(ptr noundef nonnull %3) #6, !dbg !2084
  br label %316, !dbg !2086

322:                                              ; preds = %302
  %323 = load i32, ptr %3, align 4, !dbg !2087
  %324 = icmp eq i32 %323, 0, !dbg !2089
  br i1 %324, label %326, label %325, !dbg !2090

325:                                              ; preds = %322
  call void @MisSel_SetupBattle() #6, !dbg !2091
  br label %326, !dbg !2093

326:                                              ; preds = %325, %322
  call void @Port_Mission100Publish(ptr noundef null) #5, !dbg !2094
  call void @IconWin_Term() #5, !dbg !2095
    #dbg_value(i32 0, !945, !DIExpression(), !2097)
    #dbg_value(i32 poison, !945, !DIExpression(), !2097)
  %327 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !2098
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 1008, !dbg !2099
  %329 = addrspacecast ptr addrspace(271) %328 to ptr, !dbg !2100
  call void @Flash_Destroy(ptr noundef %329) #5, !dbg !2101
    #dbg_value(i32 poison, !945, !DIExpression(), !2097)
  %330 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !2102
  %331 = getelementptr inbounds nuw i8, ptr addrspace(271) %330, i32 4, !dbg !2103
  %332 = load ptr addrspace(271), ptr addrspace(271) %331, align 4, !dbg !2103
  %333 = icmp eq ptr addrspace(271) %332, null, !dbg !2104
  br i1 %333, label %339, label %334, !dbg !2105

334:                                              ; preds = %326
  %335 = addrspacecast ptr addrspace(271) %332 to ptr, !dbg !2106
  call void @Heap_Free(ptr noundef %335) #5, !dbg !2107
  %336 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !2108
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %336, i32 4, !dbg !2109
  store ptr addrspace(271) null, ptr addrspace(271) %337, align 4, !dbg !2110
  %338 = load ptr addrspace(271), ptr @gMisSel, align 4, !dbg !2111
  br label %339, !dbg !2112

339:                                              ; preds = %334, %326
  %340 = phi ptr addrspace(271) [ %338, %334 ], [ %330, %326 ], !dbg !2111
  %341 = icmp eq ptr addrspace(271) %340, null, !dbg !2113
  br i1 %341, label %344, label %342, !dbg !2114

342:                                              ; preds = %339
  %343 = addrspacecast ptr addrspace(271) %340 to ptr, !dbg !2115
  call void @Heap_Free(ptr noundef %343) #5, !dbg !2116
  store ptr addrspace(271) null, ptr @gMisSel, align 4, !dbg !2117
  br label %344, !dbg !2118

344:                                              ; preds = %339, %342
  call void @Dma_ResetBuffers() #5, !dbg !2119
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !2120
  ret i32 %323, !dbg !2121
}

; Function Attrs: noimplicitfloat
declare !dbg !2122 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2123 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2124 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2126 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2127 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2128 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2129 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2130 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2131 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2132 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2133 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2134 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2135 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2136 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2137 dso_local void @Port_Mission100Publish(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2142 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !2143 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!257, !258, !259, !260, !261, !262, !263}
!llvm.ident = !{!264}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gMisSel", scope: !2, file: !109, line: 19, type: !198, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !106, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_o_d.c", directory: "/tmp/bt3")
!4 = !{!5, !62, !65, !66, !80, !92, !63, !64, !102, !103, !105}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoProgress", file: !7, line: 95, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_o.h", directory: "/tmp/bt3")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoProgress", file: !7, line: 75, size: 13408, elements: !9)
!9 = !{!10, !14, !15, !19, !20, !21, !27, !46, !50, !51, !52, !53, !54, !58, !59, !60, !61}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 76, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !8, file: !7, line: 77, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !8, file: !7, line: 78, baseType: !16, size: 96, offset: 64)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 96, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 3)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !8, file: !7, line: 79, baseType: !11, size: 32, offset: 160)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !8, file: !7, line: 80, baseType: !11, size: 32, offset: 192)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !8, file: !7, line: 81, baseType: !22, size: 8480, offset: 224)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 8480, elements: !25)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !24)
!24 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!25 = !{!26}
!26 = !DISubrange(count: 1060)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !8, file: !7, line: 82, baseType: !28, size: 1920, offset: 8704)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 1920, elements: !44)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoMember", file: !7, line: 73, baseType: !30)
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoMember", file: !7, line: 68, size: 384, elements: !31)
!31 = !{!32, !36, !37, !38}
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !30, file: !7, line: 69, baseType: !33, size: 192)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 192, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 6)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !30, file: !7, line: 70, baseType: !11, size: 32, offset: 192)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !30, file: !7, line: 71, baseType: !11, size: 32, offset: 224)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !30, file: !7, line: 72, baseType: !39, size: 128, offset: 256)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 128, elements: !42)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !41)
!41 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!42 = !{!43}
!43 = !DISubrange(count: 8)
!44 = !{!45}
!45 = !DISubrange(count: 5)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk530", scope: !8, file: !7, line: 83, baseType: !47, size: 2144, offset: 10624)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 2144, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 268)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "missionPage", scope: !8, file: !7, line: 84, baseType: !11, size: 32, offset: 12768)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !8, file: !7, line: 85, baseType: !11, size: 32, offset: 12800)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "teamSize", scope: !8, file: !7, line: 87, baseType: !11, size: 32, offset: 12832)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !8, file: !7, line: 88, baseType: !11, size: 32, offset: 12864)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk64C", scope: !8, file: !7, line: 89, baseType: !55, size: 320, offset: 12896)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 320, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 40)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk674", scope: !8, file: !7, line: 90, baseType: !11, size: 32, offset: 13216)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk678", scope: !8, file: !7, line: 91, baseType: !16, size: 96, offset: 13248)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "discFlags", scope: !8, file: !7, line: 92, baseType: !11, size: 32, offset: 13344)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "course", scope: !8, file: !7, line: 94, baseType: !11, size: 32, offset: 13376)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !64)
!64 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "MisSelDef", file: !7, line: 358, baseType: !68)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MisSelDef", file: !7, line: 348, size: 416, elements: !69)
!69 = !{!70, !71, !72, !73, !74, !75, !76, !77, !78}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !68, file: !7, line: 349, baseType: !11, size: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !68, file: !7, line: 350, baseType: !11, size: 32, offset: 32)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !68, file: !7, line: 351, baseType: !11, size: 32, offset: 64)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !68, file: !7, line: 352, baseType: !11, size: 32, offset: 96)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !68, file: !7, line: 353, baseType: !11, size: 32, offset: 128)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !68, file: !7, line: 354, baseType: !11, size: 32, offset: 160)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !68, file: !7, line: 355, baseType: !11, size: 32, offset: 192)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !68, file: !7, line: 356, baseType: !11, size: 32, offset: 224)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "opp", scope: !68, file: !7, line: 357, baseType: !79, size: 160, offset: 256)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 160, elements: !44)
!80 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "MisSelOpp", file: !7, line: 367, baseType: !82)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MisSelOpp", file: !7, line: 361, size: 352, elements: !83)
!83 = !{!84, !85, !86, !87, !88}
!84 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !82, file: !7, line: 362, baseType: !11, size: 32)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !82, file: !7, line: 363, baseType: !11, size: 32, offset: 32)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !82, file: !7, line: 364, baseType: !11, size: 32, offset: 64)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "item7", scope: !82, file: !7, line: 365, baseType: !11, size: 32, offset: 96)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !82, file: !7, line: 366, baseType: !89, size: 224, offset: 128)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 224, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 7)
!92 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !94, line: 50, baseType: !95)
!94 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !94, line: 47, size: 160, elements: !96)
!96 = !{!97, !101}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !95, file: !94, line: 48, baseType: !98, size: 128)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 4)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !95, file: !94, line: 49, baseType: !65, size: 32, offset: 128)
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!104 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !40)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!106 = !{!0, !107, !110, !116, !121, !124, !129, !134, !136, !141, !143, !145, !150, !152, !157, !159, !164, !166, !168, !170, !172, !174, !179, !181, !183, !188, !193}
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(name: "gMisSelFaceTex", scope: !2, file: !109, line: 25, type: !79, isLocal: false, isDefinition: true)
!109 = !DIFile(filename: "src/menu/menu_o_d.c", directory: "/tmp/bt3")
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !109, line: 41, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 160, elements: !114)
!113 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!114 = !{!115}
!115 = !DISubrange(count: 20)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !109, line: 42, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 96, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 12)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !109, line: 49, type: !123, isLocal: true, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 64, elements: !42)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !109, line: 258, type: !126, isLocal: true, isDefinition: true)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 112, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 14)
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(scope: null, file: !109, line: 258, type: !131, isLocal: true, isDefinition: true)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 144, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 18)
!134 = !DIGlobalVariableExpression(var: !135, expr: !DIExpression())
!135 = distinct !DIGlobalVariable(scope: null, file: !109, line: 260, type: !112, isLocal: true, isDefinition: true)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !109, line: 262, type: !138, isLocal: true, isDefinition: true)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 120, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 15)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(scope: null, file: !109, line: 268, type: !126, isLocal: true, isDefinition: true)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(scope: null, file: !109, line: 271, type: !126, isLocal: true, isDefinition: true)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !109, line: 283, type: !147, isLocal: true, isDefinition: true)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 168, elements: !148)
!148 = !{!149}
!149 = !DISubrange(count: 21)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !109, line: 284, type: !131, isLocal: true, isDefinition: true)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !109, line: 289, type: !154, isLocal: true, isDefinition: true)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 136, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 17)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !109, line: 291, type: !154, isLocal: true, isDefinition: true)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(scope: null, file: !109, line: 311, type: !161, isLocal: true, isDefinition: true)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 152, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 19)
!164 = !DIGlobalVariableExpression(var: !165, expr: !DIExpression())
!165 = distinct !DIGlobalVariable(scope: null, file: !109, line: 311, type: !147, isLocal: true, isDefinition: true)
!166 = !DIGlobalVariableExpression(var: !167, expr: !DIExpression())
!167 = distinct !DIGlobalVariable(scope: null, file: !109, line: 319, type: !154, isLocal: true, isDefinition: true)
!168 = !DIGlobalVariableExpression(var: !169, expr: !DIExpression())
!169 = distinct !DIGlobalVariable(scope: null, file: !109, line: 327, type: !138, isLocal: true, isDefinition: true)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !109, line: 329, type: !131, isLocal: true, isDefinition: true)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !109, line: 397, type: !118, isLocal: true, isDefinition: true)
!174 = !DIGlobalVariableExpression(var: !175, expr: !DIExpression())
!175 = distinct !DIGlobalVariable(scope: null, file: !109, line: 403, type: !176, isLocal: true, isDefinition: true)
!176 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 104, elements: !177)
!177 = !{!178}
!178 = !DISubrange(count: 13)
!179 = !DIGlobalVariableExpression(var: !180, expr: !DIExpression())
!180 = distinct !DIGlobalVariable(scope: null, file: !109, line: 432, type: !118, isLocal: true, isDefinition: true)
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(scope: null, file: !109, line: 433, type: !161, isLocal: true, isDefinition: true)
!183 = !DIGlobalVariableExpression(var: !184, expr: !DIExpression())
!184 = distinct !DIGlobalVariable(scope: null, file: !109, line: 441, type: !185, isLocal: true, isDefinition: true)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 208, elements: !186)
!186 = !{!187}
!187 = !DISubrange(count: 26)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !109, line: 462, type: !190, isLocal: true, isDefinition: true)
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 88, elements: !191)
!191 = !{!192}
!192 = !DISubrange(count: 11)
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(scope: null, file: !109, line: 463, type: !195, isLocal: true, isDefinition: true)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 184, elements: !196)
!196 = !{!197}
!197 = !DISubrange(count: 23)
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !199, size: 32)
!199 = !DIDerivedType(tag: DW_TAG_typedef, name: "MisSel", file: !7, line: 397, baseType: !200)
!200 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MisSel", file: !7, line: 369, size: 10336, elements: !201)
!201 = !{!202, !203, !204, !205, !207, !208, !217, !218, !219, !233, !234, !238, !239, !240, !241, !245, !246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256}
!202 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !200, file: !7, line: 370, baseType: !62, size: 32)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !200, file: !7, line: 371, baseType: !62, size: 32, offset: 32)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "chips", scope: !200, file: !7, line: 372, baseType: !62, size: 32, offset: 64)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !200, file: !7, line: 373, baseType: !206, size: 32, offset: 96)
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !200, file: !7, line: 374, baseType: !206, size: 32, offset: 128)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !200, file: !7, line: 375, baseType: !209, size: 7840, offset: 160)
!209 = !DICompositeType(tag: DW_TAG_array_type, baseType: !210, size: 7840, elements: !90)
!210 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !94, line: 270, baseType: !211)
!211 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !94, line: 268, size: 1120, elements: !212)
!212 = !{!213}
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !211, file: !94, line: 269, baseType: !214, size: 1120)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 1120, elements: !215)
!215 = !{!216}
!216 = !DISubrange(count: 140)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "missions", scope: !200, file: !7, line: 376, baseType: !66, size: 32, offset: 8000)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "opps", scope: !200, file: !7, line: 377, baseType: !80, size: 32, offset: 8032)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !200, file: !7, line: 378, baseType: !220, size: 352, offset: 8064)
!220 = !DICompositeType(tag: DW_TAG_array_type, baseType: !221, size: 352, elements: !231)
!221 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !94, line: 27, baseType: !222)
!222 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !94, line: 20, size: 352, elements: !223)
!223 = !{!224, !225, !227, !228, !229, !230}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !222, file: !94, line: 21, baseType: !65, size: 32)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !222, file: !94, line: 22, baseType: !226, size: 32, offset: 32)
!226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !206, size: 32)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !222, file: !94, line: 23, baseType: !63, size: 32, offset: 64)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !222, file: !94, line: 24, baseType: !63, size: 32, offset: 96)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !222, file: !94, line: 25, baseType: !63, size: 32, offset: 128)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !222, file: !94, line: 26, baseType: !33, size: 192, offset: 160)
!231 = !{!232}
!232 = !DISubrange(count: 1)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !200, file: !7, line: 379, baseType: !206, size: 32, offset: 8416)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !200, file: !7, line: 380, baseType: !235, size: 1248, offset: 8448)
!235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 1248, elements: !236)
!236 = !{!237}
!237 = !DISubrange(count: 39)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !200, file: !7, line: 381, baseType: !11, size: 32, offset: 9696)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !200, file: !7, line: 382, baseType: !98, size: 128, offset: 9728)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !200, file: !7, line: 383, baseType: !11, size: 32, offset: 9856)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "unk4D4", scope: !200, file: !7, line: 384, baseType: !242, size: 64, offset: 9888)
!242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !243)
!243 = !{!244}
!244 = !DISubrange(count: 2)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !200, file: !7, line: 385, baseType: !11, size: 32, offset: 9952)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "voiceReq", scope: !200, file: !7, line: 386, baseType: !11, size: 32, offset: 9984)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLast", scope: !200, file: !7, line: 387, baseType: !11, size: 32, offset: 10016)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "voiceSkip", scope: !200, file: !7, line: 388, baseType: !11, size: 32, offset: 10048)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !200, file: !7, line: 389, baseType: !11, size: 32, offset: 10080)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "unk4F0", scope: !200, file: !7, line: 390, baseType: !11, size: 32, offset: 10112)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !200, file: !7, line: 391, baseType: !11, size: 32, offset: 10144)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !200, file: !7, line: 392, baseType: !11, size: 32, offset: 10176)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "pageCount", scope: !200, file: !7, line: 393, baseType: !11, size: 32, offset: 10208)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !200, file: !7, line: 394, baseType: !11, size: 32, offset: 10240)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "mission", scope: !200, file: !7, line: 395, baseType: !11, size: 32, offset: 10272)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !200, file: !7, line: 396, baseType: !11, size: 32, offset: 10304)
!257 = !{i32 7, !"Dwarf Version", i32 4}
!258 = !{i32 2, !"Debug Info Version", i32 3}
!259 = !{i32 1, !"wchar_size", i32 2}
!260 = !{i32 8, !"PIC Level", i32 2}
!261 = !{i32 7, !"uwtable", i32 2}
!262 = !{i32 1, !"MaxTLSAlign", i32 65536}
!263 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!264 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!265 = distinct !DISubprogram(name: "MisSel_SetRank", scope: !109, file: !109, line: 31, type: !266, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !268, keyInstructions: true)
!266 = !DISubroutineType(types: !267)
!267 = !{null, !11, !11}
!268 = !{!269, !270, !271, !277, !281, !290}
!269 = !DILocalVariable(name: "row", arg: 1, scope: !265, file: !109, line: 31, type: !11)
!270 = !DILocalVariable(name: "rank", arg: 2, scope: !265, file: !109, line: 31, type: !11)
!271 = !DILocalVariable(name: "ref", scope: !265, file: !109, line: 32, type: !272)
!272 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !94, line: 35, baseType: !273)
!273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !94, line: 32, size: 64, elements: !274)
!274 = !{!275, !276}
!275 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !273, file: !94, line: 33, baseType: !11, size: 32)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !273, file: !94, line: 34, baseType: !11, size: 32, offset: 32)
!277 = !DILocalVariable(name: "name", scope: !265, file: !109, line: 33, type: !278)
!278 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 512, elements: !279)
!279 = !{!280}
!280 = !DISubrange(count: 64)
!281 = !DILocalVariable(name: "uv", scope: !265, file: !109, line: 34, type: !282)
!282 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !94, line: 44, baseType: !283)
!283 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !94, line: 38, size: 160, elements: !284)
!284 = !{!285, !286, !287, !288, !289}
!285 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !283, file: !94, line: 39, baseType: !11, size: 32)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !283, file: !94, line: 40, baseType: !11, size: 32, offset: 32)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !283, file: !94, line: 41, baseType: !11, size: 32, offset: 64)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !283, file: !94, line: 42, baseType: !11, size: 32, offset: 96)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !283, file: !94, line: 43, baseType: !11, size: 32, offset: 128)
!290 = !DILocalVariable(name: "flash", scope: !265, file: !109, line: 35, type: !291)
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !221, size: 32)
!292 = distinct !DIAssignID()
!293 = !DILocation(line: 0, scope: !265)
!294 = distinct !DIAssignID()
!295 = distinct !DIAssignID()
!296 = !DILocation(line: 32, column: 5, scope: !265)
!297 = !DILocation(line: 33, column: 5, scope: !265)
!298 = !DILocation(line: 34, column: 5, scope: !265)
!299 = !DILocation(line: 35, column: 38, scope: !265)
!300 = !DILocation(line: 35, column: 47, scope: !265)
!301 = !DILocation(line: 37, column: 18, scope: !265, atomGroup: 2, atomRank: 2)
!302 = !DILocation(line: 37, column: 11, scope: !265, atomGroup: 2, atomRank: 1)
!303 = distinct !DIAssignID()
!304 = !DILocation(line: 38, column: 8, scope: !265)
!305 = !DILocation(line: 38, column: 11, scope: !265, atomGroup: 3, atomRank: 1)
!306 = distinct !DIAssignID()
!307 = !DILocation(line: 39, column: 19, scope: !265, atomGroup: 4, atomRank: 2)
!308 = !DILocation(line: 39, column: 8, scope: !265)
!309 = !DILocation(line: 39, column: 11, scope: !265, atomGroup: 4, atomRank: 1)
!310 = distinct !DIAssignID()
!311 = !DILocation(line: 40, column: 8, scope: !265)
!312 = !DILocation(line: 40, column: 11, scope: !265, atomGroup: 5, atomRank: 1)
!313 = distinct !DIAssignID()
!314 = !DILocation(line: 41, column: 46, scope: !265)
!315 = !DILocation(line: 41, column: 5, scope: !265)
!316 = !DILocation(line: 42, column: 21, scope: !265)
!317 = !DILocation(line: 42, column: 5, scope: !265)
!318 = !DILocation(line: 43, column: 5, scope: !265)
!319 = !DILocation(line: 44, column: 16, scope: !320)
!320 = distinct !DILexicalBlock(scope: !265, file: !109, line: 44, column: 9)
!321 = !DILocation(line: 44, column: 25, scope: !320)
!322 = !DILocation(line: 44, column: 13, scope: !320, atomGroup: 6, atomRank: 2)
!323 = !DILocation(line: 44, column: 13, scope: !320, atomGroup: 6, atomRank: 1)
!324 = !DILocation(line: 45, column: 22, scope: !325, atomGroup: 7, atomRank: 2)
!325 = distinct !DILexicalBlock(scope: !320, file: !109, line: 44, column: 36)
!326 = !DILocation(line: 45, column: 15, scope: !325, atomGroup: 7, atomRank: 1)
!327 = distinct !DIAssignID()
!328 = !DILocation(line: 46, column: 15, scope: !325, atomGroup: 8, atomRank: 1)
!329 = distinct !DIAssignID()
!330 = !DILocation(line: 47, column: 23, scope: !325, atomGroup: 9, atomRank: 2)
!331 = !DILocation(line: 47, column: 15, scope: !325, atomGroup: 9, atomRank: 1)
!332 = distinct !DIAssignID()
!333 = !DILocation(line: 48, column: 15, scope: !325, atomGroup: 10, atomRank: 1)
!334 = distinct !DIAssignID()
!335 = !DILocation(line: 49, column: 9, scope: !325)
!336 = !DILocation(line: 50, column: 9, scope: !325)
!337 = !DILocation(line: 51, column: 5, scope: !325)
!338 = !DILocation(line: 52, column: 1, scope: !265)
!339 = !DILocation(line: 52, column: 1, scope: !265, atomGroup: 11, atomRank: 1)
!340 = !DISubprogram(name: "sprintf", scope: !94, file: !94, line: 87, type: !341, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!341 = !DISubroutineType(types: !342)
!342 = !{!11, !343, !344, null}
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!344 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !345, size: 64)
!345 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !113)
!346 = !DISubprogram(name: "Flash_FindLabel", scope: !94, file: !94, line: 105, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!347 = !DISubroutineType(types: !348)
!348 = !{null, !349, !343, !343, !350}
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !221, size: 64)
!350 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !272, size: 64)
!351 = !DISubprogram(name: "Flash_ClipSetUv", scope: !94, file: !94, line: 108, type: !352, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!352 = !DISubroutineType(types: !353)
!353 = !{null, !349, !350, !354}
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !282, size: 64)
!355 = distinct !DISubprogram(name: "MisSel_SetupBattle", scope: !109, file: !109, line: 59, type: !356, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !358, keyInstructions: true)
!356 = !DISubroutineType(types: !357)
!357 = !{null}
!358 = !{!359, !360, !361, !362, !363, !364, !365, !366, !367, !368, !369, !370, !371, !372, !374}
!359 = !DILocalVariable(name: "items", scope: !355, file: !109, line: 60, type: !39)
!360 = !DILocalVariable(name: "unk1FC", scope: !355, file: !109, line: 61, type: !11)
!361 = !DILocalVariable(name: "unk10", scope: !355, file: !109, line: 62, type: !11)
!362 = !DILocalVariable(name: "def", scope: !355, file: !109, line: 63, type: !66)
!363 = !DILocalVariable(name: "announcer", scope: !355, file: !109, line: 64, type: !11)
!364 = !DILocalVariable(name: "timeLimit", scope: !355, file: !109, line: 65, type: !11)
!365 = !DILocalVariable(name: "stage", scope: !355, file: !109, line: 66, type: !11)
!366 = !DILocalVariable(name: "bgm", scope: !355, file: !109, line: 67, type: !11)
!367 = !DILocalVariable(name: "teamSize", scope: !355, file: !109, line: 68, type: !11)
!368 = !DILocalVariable(name: "count", scope: !355, file: !109, line: 69, type: !63)
!369 = !DILocalVariable(name: "i", scope: !355, file: !109, line: 70, type: !11)
!370 = !DILocalVariable(name: "j", scope: !355, file: !109, line: 71, type: !11)
!371 = !DILocalVariable(name: "opp", scope: !355, file: !109, line: 72, type: !80)
!372 = !DILocalVariable(name: "item", scope: !355, file: !109, line: 73, type: !373)
!373 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!374 = !DILocalVariable(name: "id", scope: !375, file: !109, line: 126, type: !11)
!375 = distinct !DILexicalBlock(scope: !376, file: !109, line: 125, column: 33)
!376 = distinct !DILexicalBlock(scope: !377, file: !109, line: 125, column: 9)
!377 = distinct !DILexicalBlock(scope: !378, file: !109, line: 121, column: 33)
!378 = distinct !DILexicalBlock(scope: !355, file: !109, line: 121, column: 5)
!379 = distinct !DIAssignID()
!380 = !DILocation(line: 0, scope: !355)
!381 = !DILocation(line: 60, column: 5, scope: !355)
!382 = !DILocation(line: 63, column: 39, scope: !355)
!383 = !DILocation(line: 63, column: 48, scope: !355)
!384 = !DILocation(line: 63, column: 66, scope: !355)
!385 = !DILocation(line: 63, column: 39, scope: !355, atomGroup: 1, atomRank: 2)
!386 = !DILocation(line: 75, column: 18, scope: !355)
!387 = !DILocation(line: 75, column: 23, scope: !355, atomGroup: 2, atomRank: 3)
!388 = !DILocation(line: 75, column: 23, scope: !355, atomGroup: 2, atomRank: 2)
!389 = !DILocation(line: 76, column: 19, scope: !355)
!390 = !DILocation(line: 76, column: 25, scope: !355, atomGroup: 3, atomRank: 3)
!391 = !DILocation(line: 76, column: 25, scope: !355, atomGroup: 3, atomRank: 2)
!392 = !DILocation(line: 77, column: 22, scope: !355, atomGroup: 4, atomRank: 2)
!393 = !DILocation(line: 78, column: 22, scope: !355)
!394 = !DILocation(line: 78, column: 22, scope: !355, atomGroup: 5, atomRank: 2)
!395 = !DILocation(line: 79, column: 18, scope: !355)
!396 = !DILocation(line: 79, column: 18, scope: !355, atomGroup: 6, atomRank: 2)
!397 = !DILocation(line: 80, column: 16, scope: !355)
!398 = !DILocation(line: 80, column: 16, scope: !355, atomGroup: 7, atomRank: 2)
!399 = !DILocation(line: 81, column: 19, scope: !400, atomGroup: 8, atomRank: 2)
!400 = distinct !DILexicalBlock(scope: !355, file: !109, line: 81, column: 9)
!401 = !DILocation(line: 81, column: 19, scope: !400, atomGroup: 8, atomRank: 1)
!402 = !DILocation(line: 82, column: 21, scope: !403, atomGroup: 9, atomRank: 2)
!403 = distinct !DILexicalBlock(scope: !400, file: !109, line: 81, column: 29)
!404 = !DILocation(line: 83, column: 5, scope: !403)
!405 = !DILocation(line: 84, column: 15, scope: !406, atomGroup: 10, atomRank: 2)
!406 = distinct !DILexicalBlock(scope: !355, file: !109, line: 84, column: 9)
!407 = !DILocation(line: 84, column: 15, scope: !406, atomGroup: 10, atomRank: 1)
!408 = !DILocation(line: 85, column: 17, scope: !409, atomGroup: 11, atomRank: 2)
!409 = distinct !DILexicalBlock(scope: !406, file: !109, line: 84, column: 25)
!410 = !DILocation(line: 86, column: 5, scope: !409)
!411 = !DILocation(line: 87, column: 13, scope: !412, atomGroup: 12, atomRank: 2)
!412 = distinct !DILexicalBlock(scope: !355, file: !109, line: 87, column: 9)
!413 = !DILocation(line: 87, column: 13, scope: !412, atomGroup: 12, atomRank: 1)
!414 = !DILocation(line: 91, column: 18, scope: !355)
!415 = !DILocation(line: 91, column: 18, scope: !355, atomGroup: 15, atomRank: 2)
!416 = !DILocation(line: 91, column: 5, scope: !355, atomGroup: 15, atomRank: 1)
!417 = !DILocation(line: 112, column: 27, scope: !418)
!418 = distinct !DILexicalBlock(scope: !419, file: !109, line: 112, column: 13)
!419 = distinct !DILexicalBlock(scope: !420, file: !109, line: 111, column: 29)
!420 = distinct !DILexicalBlock(scope: !355, file: !109, line: 111, column: 5)
!421 = !DILocation(line: 112, column: 13, scope: !418)
!422 = !DILocation(line: 112, column: 40, scope: !418)
!423 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 30, atomRank: 2)
!424 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 30, atomRank: 1)
!425 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 78, atomRank: 2)
!426 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 78, atomRank: 1)
!427 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 82, atomRank: 2)
!428 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 82, atomRank: 1)
!429 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 86, atomRank: 2)
!430 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 86, atomRank: 1)
!431 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 90, atomRank: 2)
!432 = !DILocation(line: 112, column: 46, scope: !418, atomGroup: 90, atomRank: 1)
!433 = !DILocation(line: 118, column: 5, scope: !355)
!434 = !DILocation(line: 119, column: 5, scope: !355)
!435 = !DILocation(line: 120, column: 5, scope: !355)
!436 = !DILocation(line: 121, column: 5, scope: !355, atomGroup: 77, atomRank: 1)
!437 = !DILocation(line: 122, column: 16, scope: !377)
!438 = !DILocation(line: 122, column: 25, scope: !377)
!439 = !DILocation(line: 122, column: 30, scope: !377)
!440 = !DILocation(line: 122, column: 16, scope: !377, atomGroup: 38, atomRank: 2)
!441 = !DILocation(line: 123, column: 9, scope: !377)
!442 = !DILocation(line: 126, column: 22, scope: !375, atomGroup: 43, atomRank: 2)
!443 = !DILocation(line: 0, scope: !375)
!444 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 44, atomRank: 2)
!445 = distinct !DILexicalBlock(scope: !375, file: !109, line: 128, column: 17)
!446 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 44, atomRank: 1)
!447 = !DILocation(line: 129, column: 27, scope: !448, atomGroup: 45, atomRank: 2)
!448 = distinct !DILexicalBlock(scope: !445, file: !109, line: 128, column: 30)
!449 = !DILocation(line: 129, column: 25, scope: !448, atomGroup: 45, atomRank: 1)
!450 = !DILocation(line: 130, column: 13, scope: !448)
!451 = !DILocation(line: 0, scope: !377)
!452 = !DILocation(line: 126, column: 22, scope: !375)
!453 = !DILocation(line: 126, column: 22, scope: !375, atomGroup: 94, atomRank: 2)
!454 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 95, atomRank: 2)
!455 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 95, atomRank: 1)
!456 = !DILocation(line: 129, column: 27, scope: !448, atomGroup: 96, atomRank: 2)
!457 = !DILocation(line: 129, column: 22, scope: !448, atomGroup: 97, atomRank: 2)
!458 = !DILocation(line: 129, column: 25, scope: !448, atomGroup: 96, atomRank: 1)
!459 = !DILocation(line: 126, column: 22, scope: !375, atomGroup: 101, atomRank: 2)
!460 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 102, atomRank: 2)
!461 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 102, atomRank: 1)
!462 = !DILocation(line: 129, column: 27, scope: !448, atomGroup: 103, atomRank: 2)
!463 = !DILocation(line: 129, column: 22, scope: !448, atomGroup: 104, atomRank: 2)
!464 = !DILocation(line: 129, column: 25, scope: !448, atomGroup: 103, atomRank: 1)
!465 = !DILocation(line: 126, column: 22, scope: !375, atomGroup: 108, atomRank: 2)
!466 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 109, atomRank: 2)
!467 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 109, atomRank: 1)
!468 = !DILocation(line: 129, column: 27, scope: !448, atomGroup: 110, atomRank: 2)
!469 = !DILocation(line: 129, column: 22, scope: !448, atomGroup: 111, atomRank: 2)
!470 = !DILocation(line: 129, column: 25, scope: !448, atomGroup: 110, atomRank: 1)
!471 = !DILocation(line: 126, column: 22, scope: !375, atomGroup: 115, atomRank: 2)
!472 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 116, atomRank: 2)
!473 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 116, atomRank: 1)
!474 = !DILocation(line: 129, column: 27, scope: !448, atomGroup: 117, atomRank: 2)
!475 = !DILocation(line: 129, column: 22, scope: !448, atomGroup: 118, atomRank: 2)
!476 = !DILocation(line: 129, column: 25, scope: !448, atomGroup: 117, atomRank: 1)
!477 = !DILocation(line: 126, column: 22, scope: !375, atomGroup: 122, atomRank: 2)
!478 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 123, atomRank: 2)
!479 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 123, atomRank: 1)
!480 = !DILocation(line: 129, column: 27, scope: !448, atomGroup: 124, atomRank: 2)
!481 = !DILocation(line: 129, column: 22, scope: !448, atomGroup: 125, atomRank: 2)
!482 = !DILocation(line: 129, column: 25, scope: !448, atomGroup: 124, atomRank: 1)
!483 = !DILocation(line: 126, column: 22, scope: !375, atomGroup: 129, atomRank: 2)
!484 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 130, atomRank: 2)
!485 = !DILocation(line: 128, column: 20, scope: !445, atomGroup: 130, atomRank: 1)
!486 = !DILocation(line: 129, column: 27, scope: !448, atomGroup: 131, atomRank: 2)
!487 = !DILocation(line: 129, column: 25, scope: !448, atomGroup: 131, atomRank: 1)
!488 = !DILocation(line: 132, column: 18, scope: !489)
!489 = distinct !DILexicalBlock(scope: !377, file: !109, line: 132, column: 13)
!490 = !DILocation(line: 132, column: 24, scope: !489, atomGroup: 49, atomRank: 2)
!491 = !DILocation(line: 132, column: 24, scope: !489, atomGroup: 49, atomRank: 1)
!492 = !DILocation(line: 0, scope: !489)
!493 = distinct !DIAssignID()
!494 = !DILocation(line: 137, column: 42, scope: !377)
!495 = !DILocation(line: 137, column: 54, scope: !377)
!496 = !DILocation(line: 137, column: 71, scope: !377)
!497 = !DILocation(line: 137, column: 9, scope: !377)
!498 = !DILocation(line: 121, column: 29, scope: !378, atomGroup: 52, atomRank: 2)
!499 = !DILocation(line: 121, column: 19, scope: !378, atomGroup: 36, atomRank: 1)
!500 = !DILocation(line: 121, column: 5, scope: !355, atomGroup: 37, atomRank: 1)
!501 = distinct !{!501, !502, !503}
!502 = !DILocation(line: 121, column: 5, scope: !355)
!503 = !DILocation(line: 138, column: 5, scope: !355)
!504 = !DILocation(line: 139, column: 36, scope: !355)
!505 = !DILocation(line: 139, column: 48, scope: !355)
!506 = !DILocation(line: 139, column: 57, scope: !355, atomGroup: 54, atomRank: 1)
!507 = !DILocation(line: 140, column: 62, scope: !355)
!508 = !DILocation(line: 140, column: 62, scope: !355, atomGroup: 55, atomRank: 2)
!509 = !DILocation(line: 140, column: 36, scope: !355)
!510 = !DILocation(line: 140, column: 48, scope: !355)
!511 = !DILocation(line: 140, column: 55, scope: !355, atomGroup: 55, atomRank: 1)
!512 = !DILocation(line: 141, column: 1, scope: !355)
!513 = !DILocation(line: 141, column: 1, scope: !355, atomGroup: 56, atomRank: 1)
!514 = !DISubprogram(name: "Rand_Range", scope: !94, file: !94, line: 98, type: !515, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!515 = !DISubroutineType(types: !516)
!516 = !{!63, !63}
!517 = !DISubprogram(name: "Battle_ClearWork", scope: !7, file: !7, line: 46, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!518 = !DISubprogram(name: "BattleSetup_SetRule", scope: !7, file: !7, line: 47, type: !519, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!519 = !DISubroutineType(types: !520)
!520 = !{null, !11, !11, !11, !11, !11, !11, !11}
!521 = !DISubprogram(name: "BattleSetup_SetSide", scope: !7, file: !7, line: 49, type: !522, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!522 = !DISubroutineType(types: !523)
!523 = !{null, !11, !11, !11, !11, !11, !11, !11, !524}
!524 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!525 = !DISubprogram(name: "memset", scope: !94, file: !94, line: 88, type: !526, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!526 = !DISubroutineType(types: !527)
!527 = !{!524, !524, !11, !63}
!528 = !DISubprogram(name: "BattleSetup_SetMember", scope: !7, file: !7, line: 51, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!529 = !DISubroutineType(types: !530)
!530 = !{null, !11, !11, !11, !11, !11, !11, !531, !524}
!531 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !532)
!532 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!533 = distinct !DISubprogram(name: "MisSel_Init", scope: !109, file: !109, line: 148, type: !534, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !536, keyInstructions: true)
!534 = !DISubroutineType(types: !535)
!535 = !{null, !11}
!536 = !{!537, !538, !539}
!537 = !DILocalVariable(name: "section", arg: 1, scope: !533, file: !109, line: 148, type: !11)
!538 = !DILocalVariable(name: "res", scope: !533, file: !109, line: 149, type: !92)
!539 = !DILocalVariable(name: "i", scope: !533, file: !109, line: 150, type: !11)
!540 = distinct !DIAssignID()
!541 = !DILocation(line: 0, scope: !533)
!542 = !DILocation(line: 149, column: 5, scope: !533)
!543 = distinct !DIAssignID()
!544 = !DILocation(line: 152, column: 15, scope: !533, atomGroup: 2, atomRank: 3)
!545 = !DILocation(line: 152, column: 15, scope: !533, atomGroup: 2, atomRank: 2)
!546 = !DILocation(line: 152, column: 13, scope: !533, atomGroup: 2, atomRank: 1)
!547 = !DILocation(line: 153, column: 5, scope: !533)
!548 = !DILocation(line: 154, column: 68, scope: !533)
!549 = !DILocation(line: 154, column: 83, scope: !533)
!550 = !DILocation(line: 154, column: 135, scope: !533)
!551 = !DILocation(line: 154, column: 79, scope: !533, atomGroup: 3, atomRank: 2)
!552 = !DILocation(line: 154, column: 5, scope: !533)
!553 = !DILocation(line: 154, column: 19, scope: !533, atomGroup: 3, atomRank: 1)
!554 = !DILocation(line: 155, column: 34, scope: !533)
!555 = !DILocation(line: 155, column: 43, scope: !533)
!556 = !DILocation(line: 155, column: 20, scope: !533, atomGroup: 4, atomRank: 3)
!557 = !DILocation(line: 155, column: 20, scope: !533, atomGroup: 4, atomRank: 2)
!558 = !DILocation(line: 155, column: 5, scope: !533)
!559 = !DILocation(line: 155, column: 14, scope: !533)
!560 = !DILocation(line: 155, column: 18, scope: !533, atomGroup: 4, atomRank: 1)
!561 = !DILocation(line: 156, column: 78, scope: !533)
!562 = !DILocation(line: 156, column: 87, scope: !533)
!563 = !DILocation(line: 156, column: 96, scope: !533)
!564 = !DILocation(line: 156, column: 146, scope: !533)
!565 = !DILocation(line: 156, column: 92, scope: !533, atomGroup: 5, atomRank: 2)
!566 = !DILocation(line: 156, column: 14, scope: !533)
!567 = !DILocation(line: 156, column: 23, scope: !533, atomGroup: 5, atomRank: 1)
!568 = !DILocation(line: 157, column: 74, scope: !533)
!569 = !DILocation(line: 157, column: 83, scope: !533)
!570 = !DILocation(line: 157, column: 92, scope: !533)
!571 = !DILocation(line: 157, column: 142, scope: !533)
!572 = !DILocation(line: 157, column: 88, scope: !533, atomGroup: 6, atomRank: 2)
!573 = !DILocation(line: 157, column: 14, scope: !533)
!574 = !DILocation(line: 157, column: 19, scope: !533, atomGroup: 6, atomRank: 1)
!575 = !DILocation(line: 158, column: 62, scope: !533)
!576 = !DILocation(line: 158, column: 71, scope: !533)
!577 = !DILocation(line: 158, column: 80, scope: !533)
!578 = !DILocation(line: 158, column: 129, scope: !533)
!579 = !DILocation(line: 158, column: 76, scope: !533, atomGroup: 7, atomRank: 2)
!580 = !DILocation(line: 158, column: 9, scope: !533, atomGroup: 7, atomRank: 1)
!581 = distinct !DIAssignID()
!582 = !DILocation(line: 158, column: 163, scope: !533)
!583 = !DILocation(line: 158, column: 137, scope: !533)
!584 = !DILocation(line: 159, column: 19, scope: !533, atomGroup: 8, atomRank: 2)
!585 = !DILocation(line: 159, column: 5, scope: !533)
!586 = !DILocation(line: 159, column: 14, scope: !533)
!587 = !DILocation(line: 159, column: 17, scope: !533, atomGroup: 8, atomRank: 1)
!588 = !DILocation(line: 160, column: 62, scope: !533)
!589 = !DILocation(line: 160, column: 71, scope: !533)
!590 = !DILocation(line: 160, column: 80, scope: !533)
!591 = !DILocation(line: 160, column: 129, scope: !533)
!592 = !DILocation(line: 160, column: 76, scope: !533, atomGroup: 9, atomRank: 2)
!593 = !DILocation(line: 160, column: 9, scope: !533, atomGroup: 9, atomRank: 1)
!594 = distinct !DIAssignID()
!595 = !DILocation(line: 160, column: 163, scope: !533)
!596 = !DILocation(line: 160, column: 137, scope: !533)
!597 = !DILocation(line: 161, column: 26, scope: !533)
!598 = !DILocation(line: 161, column: 32, scope: !533)
!599 = !DILocation(line: 161, column: 5, scope: !533)
!600 = !DILocation(line: 161, column: 22, scope: !533, atomGroup: 10, atomRank: 1)
!601 = !DILocation(line: 162, column: 26, scope: !533)
!602 = !DILocation(line: 162, column: 32, scope: !533)
!603 = !DILocation(line: 162, column: 36, scope: !533, atomGroup: 11, atomRank: 2)
!604 = !DILocation(line: 162, column: 5, scope: !533)
!605 = !DILocation(line: 162, column: 22, scope: !533, atomGroup: 11, atomRank: 1)
!606 = !DILocation(line: 163, column: 26, scope: !533)
!607 = !DILocation(line: 163, column: 32, scope: !533)
!608 = !DILocation(line: 163, column: 36, scope: !533, atomGroup: 12, atomRank: 2)
!609 = !DILocation(line: 163, column: 5, scope: !533)
!610 = !DILocation(line: 163, column: 22, scope: !533, atomGroup: 12, atomRank: 1)
!611 = !DILocation(line: 164, column: 62, scope: !533)
!612 = !DILocation(line: 164, column: 71, scope: !533)
!613 = !DILocation(line: 164, column: 80, scope: !533)
!614 = !DILocation(line: 164, column: 129, scope: !533)
!615 = !DILocation(line: 164, column: 76, scope: !533, atomGroup: 13, atomRank: 2)
!616 = !DILocation(line: 164, column: 9, scope: !533, atomGroup: 13, atomRank: 1)
!617 = distinct !DIAssignID()
!618 = !DILocation(line: 164, column: 163, scope: !533)
!619 = !DILocation(line: 164, column: 137, scope: !533)
!620 = !DILocation(line: 165, column: 25, scope: !533)
!621 = !DILocation(line: 165, column: 31, scope: !533)
!622 = !DILocation(line: 165, column: 5, scope: !533)
!623 = !DILocation(line: 165, column: 14, scope: !533)
!624 = !DILocation(line: 165, column: 21, scope: !533, atomGroup: 14, atomRank: 1)
!625 = !DILocation(line: 166, column: 25, scope: !533)
!626 = !DILocation(line: 166, column: 31, scope: !533)
!627 = !DILocation(line: 166, column: 35, scope: !533, atomGroup: 15, atomRank: 2)
!628 = !DILocation(line: 166, column: 5, scope: !533)
!629 = !DILocation(line: 166, column: 21, scope: !533, atomGroup: 15, atomRank: 1)
!630 = !DILocation(line: 167, column: 26, scope: !533)
!631 = !DILocation(line: 167, column: 32, scope: !533)
!632 = !DILocation(line: 167, column: 36, scope: !533, atomGroup: 16, atomRank: 2)
!633 = !DILocation(line: 167, column: 5, scope: !533)
!634 = !DILocation(line: 167, column: 22, scope: !533, atomGroup: 16, atomRank: 1)
!635 = !DILocation(line: 168, column: 26, scope: !533)
!636 = !DILocation(line: 168, column: 32, scope: !533)
!637 = !DILocation(line: 168, column: 36, scope: !533, atomGroup: 17, atomRank: 2)
!638 = !DILocation(line: 168, column: 5, scope: !533)
!639 = !DILocation(line: 168, column: 22, scope: !533, atomGroup: 17, atomRank: 1)
!640 = !DILocation(line: 169, column: 26, scope: !533)
!641 = !DILocation(line: 169, column: 32, scope: !533)
!642 = !DILocation(line: 169, column: 36, scope: !533, atomGroup: 18, atomRank: 2)
!643 = !DILocation(line: 169, column: 5, scope: !533)
!644 = !DILocation(line: 169, column: 22, scope: !533, atomGroup: 18, atomRank: 1)
!645 = !DILocation(line: 170, column: 26, scope: !533)
!646 = !DILocation(line: 170, column: 32, scope: !533)
!647 = !DILocation(line: 170, column: 36, scope: !533, atomGroup: 19, atomRank: 2)
!648 = !DILocation(line: 170, column: 5, scope: !533)
!649 = !DILocation(line: 170, column: 22, scope: !533, atomGroup: 19, atomRank: 1)
!650 = !DILocation(line: 171, column: 26, scope: !533)
!651 = !DILocation(line: 171, column: 32, scope: !533)
!652 = !DILocation(line: 171, column: 36, scope: !533, atomGroup: 20, atomRank: 2)
!653 = !DILocation(line: 171, column: 5, scope: !533)
!654 = !DILocation(line: 171, column: 22, scope: !533, atomGroup: 20, atomRank: 1)
!655 = !DILocation(line: 172, column: 26, scope: !533)
!656 = !DILocation(line: 172, column: 32, scope: !533)
!657 = !DILocation(line: 172, column: 36, scope: !533, atomGroup: 21, atomRank: 2)
!658 = !DILocation(line: 172, column: 5, scope: !533)
!659 = !DILocation(line: 172, column: 22, scope: !533, atomGroup: 21, atomRank: 1)
!660 = !DILocation(line: 173, column: 26, scope: !533)
!661 = !DILocation(line: 173, column: 32, scope: !533)
!662 = !DILocation(line: 173, column: 36, scope: !533, atomGroup: 22, atomRank: 2)
!663 = !DILocation(line: 173, column: 5, scope: !533)
!664 = !DILocation(line: 173, column: 22, scope: !533, atomGroup: 22, atomRank: 1)
!665 = !DILocation(line: 174, column: 26, scope: !533)
!666 = !DILocation(line: 174, column: 32, scope: !533)
!667 = !DILocation(line: 174, column: 36, scope: !533, atomGroup: 23, atomRank: 2)
!668 = !DILocation(line: 174, column: 5, scope: !533)
!669 = !DILocation(line: 174, column: 22, scope: !533, atomGroup: 23, atomRank: 1)
!670 = !DILocation(line: 175, column: 26, scope: !533)
!671 = !DILocation(line: 175, column: 32, scope: !533)
!672 = !DILocation(line: 175, column: 36, scope: !533, atomGroup: 24, atomRank: 2)
!673 = !DILocation(line: 175, column: 5, scope: !533)
!674 = !DILocation(line: 175, column: 22, scope: !533, atomGroup: 24, atomRank: 1)
!675 = !DILocation(line: 176, column: 25, scope: !533)
!676 = !DILocation(line: 176, column: 31, scope: !533)
!677 = !DILocation(line: 176, column: 35, scope: !533, atomGroup: 25, atomRank: 2)
!678 = !DILocation(line: 176, column: 5, scope: !533)
!679 = !DILocation(line: 176, column: 21, scope: !533, atomGroup: 25, atomRank: 1)
!680 = !DILocation(line: 177, column: 26, scope: !533)
!681 = !DILocation(line: 177, column: 32, scope: !533)
!682 = !DILocation(line: 177, column: 36, scope: !533, atomGroup: 26, atomRank: 2)
!683 = !DILocation(line: 177, column: 5, scope: !533)
!684 = !DILocation(line: 177, column: 22, scope: !533, atomGroup: 26, atomRank: 1)
!685 = !DILocation(line: 178, column: 26, scope: !533)
!686 = !DILocation(line: 178, column: 32, scope: !533)
!687 = !DILocation(line: 178, column: 36, scope: !533, atomGroup: 27, atomRank: 2)
!688 = !DILocation(line: 178, column: 5, scope: !533)
!689 = !DILocation(line: 178, column: 22, scope: !533, atomGroup: 27, atomRank: 1)
!690 = !DILocation(line: 179, column: 25, scope: !533)
!691 = !DILocation(line: 179, column: 31, scope: !533)
!692 = !DILocation(line: 179, column: 35, scope: !533, atomGroup: 28, atomRank: 2)
!693 = !DILocation(line: 179, column: 5, scope: !533)
!694 = !DILocation(line: 179, column: 21, scope: !533, atomGroup: 28, atomRank: 1)
!695 = !DILocation(line: 180, column: 25, scope: !533)
!696 = !DILocation(line: 180, column: 31, scope: !533)
!697 = !DILocation(line: 180, column: 35, scope: !533, atomGroup: 29, atomRank: 2)
!698 = !DILocation(line: 180, column: 5, scope: !533)
!699 = !DILocation(line: 180, column: 21, scope: !533, atomGroup: 29, atomRank: 1)
!700 = !DILocation(line: 181, column: 26, scope: !533)
!701 = !DILocation(line: 181, column: 32, scope: !533)
!702 = !DILocation(line: 181, column: 36, scope: !533, atomGroup: 30, atomRank: 2)
!703 = !DILocation(line: 181, column: 5, scope: !533)
!704 = !DILocation(line: 181, column: 22, scope: !533, atomGroup: 30, atomRank: 1)
!705 = !DILocation(line: 182, column: 26, scope: !533)
!706 = !DILocation(line: 182, column: 32, scope: !533)
!707 = !DILocation(line: 182, column: 36, scope: !533, atomGroup: 31, atomRank: 2)
!708 = !DILocation(line: 182, column: 5, scope: !533)
!709 = !DILocation(line: 182, column: 22, scope: !533, atomGroup: 31, atomRank: 1)
!710 = !DILocation(line: 183, column: 25, scope: !533)
!711 = !DILocation(line: 183, column: 31, scope: !533)
!712 = !DILocation(line: 183, column: 35, scope: !533, atomGroup: 32, atomRank: 2)
!713 = !DILocation(line: 183, column: 5, scope: !533)
!714 = !DILocation(line: 183, column: 21, scope: !533, atomGroup: 32, atomRank: 1)
!715 = !DILocation(line: 184, column: 25, scope: !533)
!716 = !DILocation(line: 184, column: 31, scope: !533)
!717 = !DILocation(line: 184, column: 35, scope: !533, atomGroup: 33, atomRank: 2)
!718 = !DILocation(line: 184, column: 5, scope: !533)
!719 = !DILocation(line: 184, column: 21, scope: !533, atomGroup: 33, atomRank: 1)
!720 = !DILocation(line: 185, column: 25, scope: !533)
!721 = !DILocation(line: 185, column: 31, scope: !533)
!722 = !DILocation(line: 185, column: 35, scope: !533, atomGroup: 34, atomRank: 2)
!723 = !DILocation(line: 185, column: 5, scope: !533)
!724 = !DILocation(line: 185, column: 21, scope: !533, atomGroup: 34, atomRank: 1)
!725 = !DILocation(line: 186, column: 26, scope: !533)
!726 = !DILocation(line: 186, column: 32, scope: !533)
!727 = !DILocation(line: 186, column: 36, scope: !533, atomGroup: 35, atomRank: 2)
!728 = !DILocation(line: 186, column: 5, scope: !533)
!729 = !DILocation(line: 186, column: 22, scope: !533, atomGroup: 35, atomRank: 1)
!730 = !DILocation(line: 187, column: 26, scope: !533)
!731 = !DILocation(line: 187, column: 32, scope: !533)
!732 = !DILocation(line: 187, column: 36, scope: !533, atomGroup: 36, atomRank: 2)
!733 = !DILocation(line: 187, column: 5, scope: !533)
!734 = !DILocation(line: 187, column: 22, scope: !533, atomGroup: 36, atomRank: 1)
!735 = !DILocation(line: 188, column: 25, scope: !533)
!736 = !DILocation(line: 188, column: 31, scope: !533)
!737 = !DILocation(line: 188, column: 35, scope: !533, atomGroup: 37, atomRank: 2)
!738 = !DILocation(line: 188, column: 5, scope: !533)
!739 = !DILocation(line: 188, column: 21, scope: !533, atomGroup: 37, atomRank: 1)
!740 = !DILocation(line: 189, column: 26, scope: !533)
!741 = !DILocation(line: 189, column: 32, scope: !533)
!742 = !DILocation(line: 189, column: 36, scope: !533, atomGroup: 38, atomRank: 2)
!743 = !DILocation(line: 189, column: 5, scope: !533)
!744 = !DILocation(line: 189, column: 22, scope: !533, atomGroup: 38, atomRank: 1)
!745 = !DILocation(line: 190, column: 26, scope: !533)
!746 = !DILocation(line: 190, column: 32, scope: !533)
!747 = !DILocation(line: 190, column: 36, scope: !533, atomGroup: 39, atomRank: 2)
!748 = !DILocation(line: 190, column: 5, scope: !533)
!749 = !DILocation(line: 190, column: 22, scope: !533, atomGroup: 39, atomRank: 1)
!750 = !DILocation(line: 191, column: 26, scope: !533)
!751 = !DILocation(line: 191, column: 32, scope: !533)
!752 = !DILocation(line: 191, column: 36, scope: !533, atomGroup: 40, atomRank: 2)
!753 = !DILocation(line: 191, column: 5, scope: !533)
!754 = !DILocation(line: 191, column: 22, scope: !533, atomGroup: 40, atomRank: 1)
!755 = !DILocation(line: 192, column: 26, scope: !533)
!756 = !DILocation(line: 192, column: 32, scope: !533)
!757 = !DILocation(line: 192, column: 36, scope: !533, atomGroup: 41, atomRank: 2)
!758 = !DILocation(line: 192, column: 5, scope: !533)
!759 = !DILocation(line: 192, column: 22, scope: !533, atomGroup: 41, atomRank: 1)
!760 = !DILocation(line: 193, column: 5, scope: !533)
!761 = !DILocation(line: 193, column: 22, scope: !533, atomGroup: 42, atomRank: 1)
!762 = !DILocation(line: 194, column: 5, scope: !533)
!763 = !DILocation(line: 194, column: 22, scope: !533, atomGroup: 43, atomRank: 1)
!764 = !DILocation(line: 195, column: 5, scope: !533)
!765 = !DILocation(line: 195, column: 22, scope: !533, atomGroup: 44, atomRank: 1)
!766 = !DILocation(line: 196, column: 5, scope: !533)
!767 = !DILocation(line: 196, column: 22, scope: !533, atomGroup: 45, atomRank: 1)
!768 = !DILocation(line: 197, column: 5, scope: !533)
!769 = !DILocation(line: 197, column: 22, scope: !533, atomGroup: 46, atomRank: 1)
!770 = !DILocation(line: 198, column: 5, scope: !533)
!771 = !DILocation(line: 198, column: 22, scope: !533, atomGroup: 47, atomRank: 1)
!772 = !DILocation(line: 199, column: 5, scope: !533)
!773 = !DILocation(line: 199, column: 22, scope: !533, atomGroup: 48, atomRank: 1)
!774 = !DILocation(line: 200, column: 69, scope: !533)
!775 = !DILocation(line: 200, column: 78, scope: !533)
!776 = !DILocation(line: 200, column: 87, scope: !533)
!777 = !DILocation(line: 200, column: 137, scope: !533)
!778 = !DILocation(line: 200, column: 83, scope: !533, atomGroup: 49, atomRank: 2)
!779 = !DILocation(line: 200, column: 14, scope: !533)
!780 = !DILocation(line: 200, column: 20, scope: !533, atomGroup: 49, atomRank: 1)
!781 = !DILocation(line: 201, column: 5, scope: !533, atomGroup: 137, atomRank: 1)
!782 = !DILocation(line: 202, column: 66, scope: !783)
!783 = distinct !DILexicalBlock(scope: !784, file: !109, line: 201, column: 31)
!784 = distinct !DILexicalBlock(scope: !533, file: !109, line: 201, column: 5)
!785 = !DILocation(line: 202, column: 75, scope: !783)
!786 = !DILocation(line: 202, column: 130, scope: !783)
!787 = !DILocation(line: 202, column: 86, scope: !783)
!788 = !DILocation(line: 202, column: 141, scope: !783)
!789 = !DILocation(line: 202, column: 82, scope: !783, atomGroup: 53, atomRank: 2)
!790 = !DILocation(line: 202, column: 13, scope: !783, atomGroup: 53, atomRank: 1)
!791 = distinct !DIAssignID()
!792 = !DILocation(line: 203, column: 35, scope: !783)
!793 = !DILocation(line: 203, column: 9, scope: !783)
!794 = !DILocation(line: 201, column: 19, scope: !784, atomGroup: 51, atomRank: 1)
!795 = !DILocation(line: 201, column: 5, scope: !533, atomGroup: 52, atomRank: 1)
!796 = distinct !{!796, !797, !798}
!797 = !DILocation(line: 201, column: 5, scope: !533)
!798 = !DILocation(line: 204, column: 5, scope: !533)
!799 = !DILocation(line: 205, column: 19, scope: !533)
!800 = !DILocation(line: 205, column: 28, scope: !533)
!801 = !DILocation(line: 205, column: 18, scope: !533)
!802 = !DILocation(line: 205, column: 71, scope: !533)
!803 = !DILocation(line: 205, column: 80, scope: !533)
!804 = !DILocation(line: 205, column: 129, scope: !533)
!805 = !DILocation(line: 205, column: 76, scope: !533)
!806 = !DILocation(line: 205, column: 38, scope: !533)
!807 = !DILocation(line: 205, column: 146, scope: !533)
!808 = !DILocation(line: 205, column: 137, scope: !533)
!809 = !DILocation(line: 205, column: 5, scope: !533)
!810 = !DILocation(line: 206, column: 17, scope: !533)
!811 = !DILocation(line: 206, column: 26, scope: !533)
!812 = !DILocation(line: 206, column: 16, scope: !533)
!813 = !DILocation(line: 206, column: 5, scope: !533)
!814 = !DILocation(line: 207, column: 22, scope: !533)
!815 = !DILocation(line: 207, column: 34, scope: !533, atomGroup: 56, atomRank: 2)
!816 = !DILocation(line: 207, column: 5, scope: !533)
!817 = !DILocation(line: 207, column: 14, scope: !533)
!818 = !DILocation(line: 207, column: 20, scope: !533, atomGroup: 56, atomRank: 1)
!819 = !DILocation(line: 208, column: 62, scope: !533)
!820 = !DILocation(line: 208, column: 71, scope: !533)
!821 = !DILocation(line: 208, column: 80, scope: !533)
!822 = !DILocation(line: 208, column: 129, scope: !533)
!823 = !DILocation(line: 208, column: 76, scope: !533, atomGroup: 57, atomRank: 2)
!824 = !DILocation(line: 208, column: 9, scope: !533, atomGroup: 57, atomRank: 1)
!825 = distinct !DIAssignID()
!826 = !DILocation(line: 208, column: 163, scope: !533)
!827 = !DILocation(line: 208, column: 137, scope: !533)
!828 = !DILocation(line: 209, column: 42, scope: !533)
!829 = !DILocation(line: 209, column: 51, scope: !533)
!830 = !DILocation(line: 209, column: 60, scope: !533)
!831 = !DILocation(line: 209, column: 109, scope: !533)
!832 = !DILocation(line: 209, column: 56, scope: !533)
!833 = !DILocation(line: 209, column: 18, scope: !533)
!834 = !DILocation(line: 209, column: 117, scope: !533)
!835 = !DILocation(line: 209, column: 5, scope: !533)
!836 = !DILocation(line: 210, column: 5, scope: !533)
!837 = !DILocation(line: 211, column: 45, scope: !533)
!838 = !DILocation(line: 211, column: 54, scope: !533)
!839 = !DILocation(line: 211, column: 63, scope: !533)
!840 = !DILocation(line: 211, column: 113, scope: !533)
!841 = !DILocation(line: 211, column: 59, scope: !533, atomGroup: 58, atomRank: 2)
!842 = !DILocation(line: 211, column: 14, scope: !533)
!843 = !DILocation(line: 211, column: 19, scope: !533, atomGroup: 58, atomRank: 1)
!844 = !DILocation(line: 212, column: 50, scope: !533)
!845 = !DILocation(line: 212, column: 59, scope: !533)
!846 = !DILocation(line: 212, column: 68, scope: !533)
!847 = !DILocation(line: 212, column: 118, scope: !533)
!848 = !DILocation(line: 212, column: 64, scope: !533, atomGroup: 59, atomRank: 2)
!849 = !DILocation(line: 212, column: 14, scope: !533)
!850 = !DILocation(line: 212, column: 24, scope: !533, atomGroup: 59, atomRank: 1)
!851 = !DILocation(line: 213, column: 5, scope: !533, atomGroup: 139, atomRank: 1)
!852 = !DILocation(line: 214, column: 23, scope: !853)
!853 = distinct !DILexicalBlock(scope: !854, file: !109, line: 213, column: 29)
!854 = distinct !DILexicalBlock(scope: !533, file: !109, line: 213, column: 5)
!855 = !DILocation(line: 214, column: 32, scope: !853)
!856 = !DILocation(line: 214, column: 22, scope: !853)
!857 = !DILocation(line: 214, column: 49, scope: !853)
!858 = !DILocation(line: 214, column: 40, scope: !853)
!859 = !DILocation(line: 214, column: 9, scope: !853)
!860 = !DILocation(line: 215, column: 27, scope: !853)
!861 = !DILocation(line: 215, column: 36, scope: !853)
!862 = !DILocation(line: 215, column: 26, scope: !853)
!863 = !DILocation(line: 215, column: 9, scope: !853)
!864 = !DILocation(line: 216, column: 15, scope: !865, atomGroup: 63, atomRank: 2)
!865 = distinct !DILexicalBlock(scope: !853, file: !109, line: 216, column: 13)
!866 = !DILocation(line: 216, column: 15, scope: !865, atomGroup: 63, atomRank: 1)
!867 = !DILocation(line: 217, column: 34, scope: !868)
!868 = distinct !DILexicalBlock(scope: !865, file: !109, line: 216, column: 20)
!869 = !DILocation(line: 217, column: 43, scope: !868)
!870 = !DILocation(line: 217, column: 33, scope: !868)
!871 = !DILocation(line: 217, column: 13, scope: !868)
!872 = !DILocation(line: 218, column: 37, scope: !868)
!873 = !DILocation(line: 218, column: 46, scope: !868)
!874 = !DILocation(line: 218, column: 36, scope: !868)
!875 = !DILocation(line: 218, column: 13, scope: !868)
!876 = !DILocation(line: 219, column: 9, scope: !868)
!877 = !DILocation(line: 213, column: 25, scope: !854, atomGroup: 64, atomRank: 2)
!878 = !DILocation(line: 213, column: 19, scope: !854, atomGroup: 61, atomRank: 1)
!879 = !DILocation(line: 213, column: 5, scope: !533, atomGroup: 62, atomRank: 1)
!880 = distinct !{!880, !881, !882}
!881 = !DILocation(line: 213, column: 5, scope: !533)
!882 = !DILocation(line: 220, column: 5, scope: !533)
!883 = !DILocation(line: 221, column: 5, scope: !533)
!884 = !DILocation(line: 221, column: 14, scope: !533)
!885 = !DILocation(line: 221, column: 24, scope: !533, atomGroup: 66, atomRank: 1)
!886 = !DILocation(line: 222, column: 52, scope: !533)
!887 = !DILocation(line: 222, column: 64, scope: !533)
!888 = !DILocation(line: 222, column: 64, scope: !533, atomGroup: 67, atomRank: 2)
!889 = !DILocation(line: 222, column: 5, scope: !533)
!890 = !DILocation(line: 222, column: 14, scope: !533)
!891 = !DILocation(line: 222, column: 19, scope: !533, atomGroup: 67, atomRank: 1)
!892 = !DILocation(line: 223, column: 57, scope: !533)
!893 = !DILocation(line: 223, column: 69, scope: !533)
!894 = !DILocation(line: 223, column: 69, scope: !533, atomGroup: 68, atomRank: 2)
!895 = !DILocation(line: 223, column: 5, scope: !533)
!896 = !DILocation(line: 223, column: 14, scope: !533)
!897 = !DILocation(line: 223, column: 24, scope: !533, atomGroup: 68, atomRank: 1)
!898 = !DILocation(line: 224, column: 5, scope: !533)
!899 = !DILocation(line: 224, column: 14, scope: !533)
!900 = !DILocation(line: 224, column: 24, scope: !533, atomGroup: 69, atomRank: 1)
!901 = !DILocation(line: 225, column: 26, scope: !533)
!902 = !DILocation(line: 225, column: 37, scope: !533)
!903 = !DILocation(line: 225, column: 37, scope: !533, atomGroup: 70, atomRank: 2)
!904 = !DILocation(line: 225, column: 5, scope: !533)
!905 = !DILocation(line: 225, column: 14, scope: !533)
!906 = !DILocation(line: 225, column: 24, scope: !533, atomGroup: 70, atomRank: 1)
!907 = !DILocation(line: 226, column: 1, scope: !533)
!908 = !DILocation(line: 226, column: 1, scope: !533, atomGroup: 71, atomRank: 1)
!909 = !DISubprogram(name: "Heap_Alloc", scope: !94, file: !94, line: 90, type: !910, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!910 = !DISubroutineType(types: !911)
!911 = !{!524, !11, !63, !11, !11}
!912 = !DISubprogram(name: "Sprite_Unpack", scope: !94, file: !94, line: 92, type: !913, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!913 = !DISubroutineType(types: !914)
!914 = !{!524, !524, !524, !915}
!915 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!916 = !DISubprogram(name: "Res_RelocateOffsets", scope: !94, file: !94, line: 94, type: !917, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!917 = !DISubroutineType(types: !918)
!918 = !{null, !524, !524, !524}
!919 = !DISubprogram(name: "Flash_Create", scope: !94, file: !94, line: 99, type: !920, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!920 = !DISubroutineType(types: !921)
!921 = !{null, !349, !524, !524}
!922 = !DISubprogram(name: "Flash_Play", scope: !94, file: !94, line: 103, type: !923, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!923 = !DISubroutineType(types: !924)
!924 = !{null, !349, !11}
!925 = !DISubprogram(name: "Rand_Libc", scope: !7, file: !7, line: 25, type: !926, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!926 = !DISubroutineType(types: !927)
!927 = !{!11}
!928 = !DISubprogram(name: "IconWin_Init", scope: !94, file: !94, line: 121, type: !929, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!929 = !DISubroutineType(types: !930)
!930 = !{null, !524, !524}
!931 = !DISubprogram(name: "IconWin_Open", scope: !94, file: !94, line: 122, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!932 = !DISubprogram(name: "TextBox_Init", scope: !7, file: !7, line: 26, type: !933, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!933 = !DISubroutineType(types: !934)
!934 = !{null, !935, !524, !63}
!935 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 64)
!936 = !DISubprogram(name: "TextBox_SetUnk50", scope: !7, file: !7, line: 27, type: !937, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!937 = !DISubroutineType(types: !938)
!938 = !{null, !935, !11}
!939 = !DISubprogram(name: "TextBox_SetMaxWidth", scope: !7, file: !7, line: 28, type: !937, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!940 = !DISubprogram(name: "TextBox_SetLineOffsets", scope: !7, file: !7, line: 29, type: !941, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!941 = !DISubroutineType(types: !942)
!942 = !{null, !935, !11, !11, !11, !11, !11}
!943 = distinct !DISubprogram(name: "MisSel_Term", scope: !109, file: !109, line: 229, type: !356, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !944, keyInstructions: true)
!944 = !{!945}
!945 = !DILocalVariable(name: "i", scope: !943, file: !109, line: 230, type: !11)
!946 = !DILocation(line: 232, column: 5, scope: !943)
!947 = !DILocation(line: 0, scope: !943)
!948 = !DILocation(line: 234, column: 24, scope: !949)
!949 = distinct !DILexicalBlock(scope: !950, file: !109, line: 233, column: 29)
!950 = distinct !DILexicalBlock(scope: !943, file: !109, line: 233, column: 5)
!951 = !DILocation(line: 234, column: 33, scope: !949)
!952 = !DILocation(line: 234, column: 23, scope: !949)
!953 = !DILocation(line: 234, column: 9, scope: !949)
!954 = !DILocation(line: 236, column: 9, scope: !955)
!955 = distinct !DILexicalBlock(scope: !943, file: !109, line: 236, column: 9)
!956 = !DILocation(line: 236, column: 18, scope: !955)
!957 = !DILocation(line: 236, column: 22, scope: !955, atomGroup: 6, atomRank: 2)
!958 = !DILocation(line: 236, column: 22, scope: !955, atomGroup: 6, atomRank: 1)
!959 = !DILocation(line: 237, column: 19, scope: !960)
!960 = distinct !DILexicalBlock(scope: !955, file: !109, line: 236, column: 28)
!961 = !DILocation(line: 237, column: 9, scope: !960)
!962 = !DILocation(line: 238, column: 9, scope: !960)
!963 = !DILocation(line: 238, column: 18, scope: !960)
!964 = !DILocation(line: 238, column: 22, scope: !960, atomGroup: 7, atomRank: 1)
!965 = !DILocation(line: 240, column: 9, scope: !966)
!966 = distinct !DILexicalBlock(scope: !943, file: !109, line: 240, column: 9)
!967 = !DILocation(line: 239, column: 5, scope: !960)
!968 = !DILocation(line: 240, column: 17, scope: !966, atomGroup: 8, atomRank: 2)
!969 = !DILocation(line: 240, column: 17, scope: !966, atomGroup: 8, atomRank: 1)
!970 = !DILocation(line: 241, column: 19, scope: !971)
!971 = distinct !DILexicalBlock(scope: !966, file: !109, line: 240, column: 23)
!972 = !DILocation(line: 241, column: 9, scope: !971)
!973 = !DILocation(line: 242, column: 17, scope: !971, atomGroup: 9, atomRank: 1)
!974 = !DILocation(line: 243, column: 5, scope: !971)
!975 = !DILocation(line: 244, column: 1, scope: !943, atomGroup: 10, atomRank: 1)
!976 = !DISubprogram(name: "IconWin_Term", scope: !94, file: !94, line: 125, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!977 = !DISubprogram(name: "Flash_Destroy", scope: !94, file: !94, line: 100, type: !978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!978 = !DISubroutineType(types: !979)
!979 = !{null, !349}
!980 = !DISubprogram(name: "Heap_Free", scope: !94, file: !94, line: 91, type: !981, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!981 = !DISubroutineType(types: !982)
!982 = !{null, !524}
!983 = distinct !DISubprogram(name: "MisSel_Draw", scope: !109, file: !109, line: 247, type: !356, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !984, keyInstructions: true)
!984 = !{!985, !986, !987, !988, !989, !990, !991, !992, !995, !996, !1002, !1005, !1007, !1008, !1009}
!985 = !DILocalVariable(name: "ref", scope: !983, file: !109, line: 248, type: !272)
!986 = !DILocalVariable(name: "uv", scope: !983, file: !109, line: 249, type: !282)
!987 = !DILocalVariable(name: "name", scope: !983, file: !109, line: 250, type: !278)
!988 = !DILocalVariable(name: "flash", scope: !983, file: !109, line: 251, type: !291)
!989 = !DILocalVariable(name: "i", scope: !983, file: !109, line: 252, type: !11)
!990 = !DILocalVariable(name: "cur", scope: !983, file: !109, line: 253, type: !11)
!991 = !DILocalVariable(name: "chip", scope: !983, file: !109, line: 254, type: !92)
!992 = !DILocalVariable(name: "n", scope: !993, file: !109, line: 279, type: !11)
!993 = distinct !DILexicalBlock(scope: !994, file: !109, line: 278, column: 29)
!994 = distinct !DILexicalBlock(scope: !983, file: !109, line: 278, column: 5)
!995 = !DILocalVariable(name: "rank", scope: !993, file: !109, line: 280, type: !11)
!996 = !DILocalVariable(name: "c", scope: !997, file: !109, line: 300, type: !11)
!997 = distinct !DILexicalBlock(scope: !998, file: !109, line: 300, column: 13)
!998 = distinct !DILexicalBlock(scope: !999, file: !109, line: 298, column: 16)
!999 = distinct !DILexicalBlock(scope: !1000, file: !109, line: 296, column: 13)
!1000 = distinct !DILexicalBlock(scope: !1001, file: !109, line: 295, column: 29)
!1001 = distinct !DILexicalBlock(scope: !983, file: !109, line: 295, column: 5)
!1002 = !DILocalVariable(name: "donor", scope: !1003, file: !109, line: 300, type: !11)
!1003 = distinct !DILexicalBlock(scope: !1004, file: !109, line: 300, column: 155)
!1004 = distinct !DILexicalBlock(scope: !997, file: !109, line: 300, column: 149)
!1005 = !DILocalVariable(name: "m", scope: !1006, file: !109, line: 314, type: !11)
!1006 = distinct !DILexicalBlock(scope: !983, file: !109, line: 313, column: 5)
!1007 = !DILocalVariable(name: "h", scope: !1006, file: !109, line: 315, type: !11)
!1008 = !DILocalVariable(name: "sec", scope: !1006, file: !109, line: 316, type: !11)
!1009 = !DILocalVariable(name: "score", scope: !1006, file: !109, line: 317, type: !11)
!1010 = distinct !DIAssignID()
!1011 = !DILocation(line: 0, scope: !983)
!1012 = distinct !DIAssignID()
!1013 = distinct !DIAssignID()
!1014 = !DILocation(line: 248, column: 5, scope: !983)
!1015 = !DILocation(line: 249, column: 5, scope: !983)
!1016 = !DILocation(line: 250, column: 5, scope: !983)
!1017 = !DILocation(line: 256, column: 24, scope: !983)
!1018 = !DILocation(line: 256, column: 33, scope: !983)
!1019 = !DILocation(line: 256, column: 5, scope: !983)
!1020 = !DILocation(line: 257, column: 14, scope: !983)
!1021 = !DILocation(line: 257, column: 23, scope: !983)
!1022 = !DILocation(line: 258, column: 21, scope: !983)
!1023 = !DILocation(line: 258, column: 5, scope: !983)
!1024 = !DILocation(line: 259, column: 35, scope: !983)
!1025 = !DILocation(line: 259, column: 44, scope: !983)
!1026 = !DILocation(line: 259, column: 34, scope: !983)
!1027 = !DILocation(line: 259, column: 5, scope: !983)
!1028 = !DILocation(line: 260, column: 5, scope: !983)
!1029 = !DILocation(line: 261, column: 34, scope: !983)
!1030 = !DILocation(line: 261, column: 43, scope: !983)
!1031 = !DILocation(line: 261, column: 33, scope: !983)
!1032 = !DILocation(line: 261, column: 5, scope: !983)
!1033 = !DILocation(line: 262, column: 45, scope: !983)
!1034 = !DILocation(line: 262, column: 54, scope: !983)
!1035 = !DILocation(line: 262, column: 5, scope: !983)
!1036 = !DILocation(line: 263, column: 45, scope: !983)
!1037 = !DILocation(line: 263, column: 54, scope: !983)
!1038 = !DILocation(line: 263, column: 59, scope: !983)
!1039 = !DILocation(line: 263, column: 5, scope: !983)
!1040 = !DILocation(line: 264, column: 11, scope: !983, atomGroup: 2, atomRank: 1)
!1041 = distinct !DIAssignID()
!1042 = !DILocation(line: 265, column: 8, scope: !983)
!1043 = !DILocation(line: 265, column: 11, scope: !983, atomGroup: 3, atomRank: 1)
!1044 = distinct !DIAssignID()
!1045 = !DILocation(line: 266, column: 8, scope: !983)
!1046 = !DILocation(line: 266, column: 11, scope: !983, atomGroup: 4, atomRank: 1)
!1047 = distinct !DIAssignID()
!1048 = !DILocation(line: 267, column: 8, scope: !983)
!1049 = !DILocation(line: 267, column: 11, scope: !983, atomGroup: 5, atomRank: 1)
!1050 = distinct !DIAssignID()
!1051 = !DILocation(line: 268, column: 5, scope: !983)
!1052 = !DILocation(line: 269, column: 5, scope: !983)
!1053 = !DILocation(line: 270, column: 9, scope: !1054)
!1054 = distinct !DILexicalBlock(scope: !983, file: !109, line: 270, column: 9)
!1055 = !DILocation(line: 270, column: 18, scope: !1054)
!1056 = !DILocation(line: 270, column: 23, scope: !1054, atomGroup: 6, atomRank: 2)
!1057 = !DILocation(line: 270, column: 23, scope: !1054, atomGroup: 6, atomRank: 1)
!1058 = !DILocation(line: 271, column: 9, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !1054, file: !109, line: 270, column: 29)
!1060 = !DILocation(line: 272, column: 9, scope: !1059)
!1061 = !DILocation(line: 274, column: 9, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !983, file: !109, line: 274, column: 9)
!1063 = !DILocation(line: 274, column: 18, scope: !1062)
!1064 = !DILocation(line: 273, column: 5, scope: !1059)
!1065 = !DILocation(line: 274, column: 35, scope: !1062)
!1066 = !DILocation(line: 274, column: 45, scope: !1062)
!1067 = !DILocation(line: 274, column: 23, scope: !1062, atomGroup: 7, atomRank: 2)
!1068 = !DILocation(line: 274, column: 23, scope: !1062, atomGroup: 7, atomRank: 1)
!1069 = !DILocation(line: 275, column: 9, scope: !1070)
!1070 = distinct !DILexicalBlock(scope: !1062, file: !109, line: 274, column: 50)
!1071 = !DILocation(line: 276, column: 9, scope: !1070)
!1072 = !DILocation(line: 277, column: 5, scope: !1070)
!1073 = !DILocation(line: 278, column: 5, scope: !983)
!1074 = !DILocation(line: 279, column: 17, scope: !993)
!1075 = !DILocation(line: 279, column: 26, scope: !993)
!1076 = !DILocation(line: 279, column: 31, scope: !993)
!1077 = !DILocation(line: 279, column: 35, scope: !993, atomGroup: 11, atomRank: 2)
!1078 = !DILocation(line: 0, scope: !993)
!1079 = !DILocation(line: 280, column: 20, scope: !993)
!1080 = !DILocation(line: 280, column: 42, scope: !993)
!1081 = !DILocation(line: 280, column: 42, scope: !993, atomGroup: 12, atomRank: 3)
!1082 = !DILocation(line: 280, column: 20, scope: !993, atomGroup: 12, atomRank: 2)
!1083 = !DILocation(line: 282, column: 48, scope: !993)
!1084 = !DILocation(line: 282, column: 9, scope: !993)
!1085 = !DILocation(line: 283, column: 68, scope: !993)
!1086 = !DILocation(line: 283, column: 9, scope: !993)
!1087 = !DILocation(line: 284, column: 9, scope: !993)
!1088 = !DILocation(line: 285, column: 49, scope: !993)
!1089 = !DILocation(line: 285, column: 58, scope: !993)
!1090 = !DILocation(line: 285, column: 67, scope: !993)
!1091 = !DILocation(line: 285, column: 57, scope: !993)
!1092 = !DILocation(line: 285, column: 9, scope: !993)
!1093 = !DILocation(line: 286, column: 9, scope: !993)
!1094 = !DILocation(line: 278, column: 19, scope: !994, atomGroup: 9, atomRank: 1)
!1095 = !DILocation(line: 278, column: 5, scope: !983, atomGroup: 10, atomRank: 1)
!1096 = distinct !{!1096, !1073, !1097}
!1097 = !DILocation(line: 287, column: 5, scope: !983)
!1098 = !DILocation(line: 288, column: 11, scope: !983)
!1099 = !DILocation(line: 288, column: 20, scope: !983)
!1100 = !DILocation(line: 288, column: 20, scope: !983, atomGroup: 15, atomRank: 2)
!1101 = !DILocation(line: 289, column: 5, scope: !983)
!1102 = !DILocation(line: 290, column: 43, scope: !983)
!1103 = !DILocation(line: 290, column: 52, scope: !983)
!1104 = !DILocation(line: 290, column: 66, scope: !983)
!1105 = !DILocation(line: 290, column: 71, scope: !983)
!1106 = !DILocation(line: 290, column: 81, scope: !983)
!1107 = !DILocation(line: 290, column: 80, scope: !983)
!1108 = !DILocation(line: 290, column: 5, scope: !983)
!1109 = !DILocation(line: 291, column: 5, scope: !983)
!1110 = !DILocation(line: 292, column: 9, scope: !1111)
!1111 = distinct !DILexicalBlock(scope: !983, file: !109, line: 292, column: 9)
!1112 = !DILocation(line: 292, column: 18, scope: !1111)
!1113 = !DILocation(line: 292, column: 32, scope: !1111)
!1114 = !DILocation(line: 292, column: 39, scope: !1111, atomGroup: 16, atomRank: 2)
!1115 = !DILocation(line: 292, column: 39, scope: !1111, atomGroup: 16, atomRank: 1)
!1116 = !DILocation(line: 293, column: 77, scope: !1117)
!1117 = distinct !DILexicalBlock(scope: !1111, file: !109, line: 292, column: 45)
!1118 = !DILocation(line: 293, column: 87, scope: !1117)
!1119 = !DILocation(line: 293, column: 86, scope: !1117)
!1120 = !DILocation(line: 293, column: 9, scope: !1117)
!1121 = !DILocation(line: 294, column: 5, scope: !1117)
!1122 = !DILocation(line: 295, column: 5, scope: !983)
!1123 = !DILocation(line: 296, column: 13, scope: !999)
!1124 = !DILocation(line: 296, column: 22, scope: !999)
!1125 = !DILocation(line: 296, column: 36, scope: !999)
!1126 = !DILocation(line: 296, column: 27, scope: !999)
!1127 = !DILocation(line: 296, column: 50, scope: !999)
!1128 = !DILocation(line: 296, column: 58, scope: !999)
!1129 = !DILocation(line: 296, column: 64, scope: !999, atomGroup: 20, atomRank: 2)
!1130 = !DILocation(line: 296, column: 64, scope: !999, atomGroup: 20, atomRank: 1)
!1131 = !DILocation(line: 297, column: 80, scope: !1132)
!1132 = distinct !DILexicalBlock(scope: !999, file: !109, line: 296, column: 74)
!1133 = !DILocation(line: 297, column: 91, scope: !1132)
!1134 = !DILocation(line: 297, column: 144, scope: !1132)
!1135 = !DILocation(line: 297, column: 87, scope: !1132, atomGroup: 21, atomRank: 2)
!1136 = !DILocation(line: 298, column: 9, scope: !1132)
!1137 = !DILocation(line: 0, scope: !997)
!1138 = !DILocation(line: 300, column: 137, scope: !997)
!1139 = !DILocation(line: 300, column: 76, scope: !997, atomGroup: 23, atomRank: 3)
!1140 = !DILocation(line: 300, column: 76, scope: !997, atomGroup: 23, atomRank: 2)
!1141 = !DILocation(line: 300, column: 150, scope: !1004, atomGroup: 24, atomRank: 2)
!1142 = !DILocation(line: 300, column: 149, scope: !1004, atomGroup: 24, atomRank: 1)
!1143 = !DILocation(line: 305, column: 9, scope: !1000)
!1144 = !DILocation(line: 300, column: 166, scope: !1003, atomGroup: 25, atomRank: 2)
!1145 = !DILocation(line: 0, scope: !1003)
!1146 = !DILocation(line: 300, column: 200, scope: !1147, atomGroup: 26, atomRank: 1)
!1147 = distinct !DILexicalBlock(scope: !1003, file: !109, line: 300, column: 193)
!1148 = !DILocation(line: 300, column: 276, scope: !1003)
!1149 = !DILocation(line: 300, column: 285, scope: !1003)
!1150 = !DILocation(line: 300, column: 343, scope: !1003)
!1151 = !DILocation(line: 300, column: 296, scope: !1003)
!1152 = !DILocation(line: 300, column: 353, scope: !1003)
!1153 = !DILocation(line: 300, column: 292, scope: !1003, atomGroup: 29, atomRank: 2)
!1154 = !DILocation(line: 300, column: 360, scope: !1003)
!1155 = !DILocation(line: 0, scope: !999)
!1156 = !DILocation(line: 305, column: 49, scope: !1000)
!1157 = !DILocation(line: 305, column: 49, scope: !1000, atomGroup: 30, atomRank: 2)
!1158 = !DILocation(line: 305, column: 18, scope: !1000)
!1159 = !DILocation(line: 305, column: 22, scope: !1000)
!1160 = !DILocation(line: 305, column: 41, scope: !1000, atomGroup: 30, atomRank: 1)
!1161 = !DILocation(line: 295, column: 25, scope: !1001, atomGroup: 31, atomRank: 2)
!1162 = !DILocation(line: 295, column: 19, scope: !1001, atomGroup: 18, atomRank: 1)
!1163 = !DILocation(line: 295, column: 5, scope: !983, atomGroup: 19, atomRank: 1)
!1164 = distinct !{!1164, !1122, !1165}
!1165 = !DILocation(line: 306, column: 5, scope: !983)
!1166 = !DILocation(line: 307, column: 11, scope: !983, atomGroup: 33, atomRank: 1)
!1167 = distinct !DIAssignID()
!1168 = !DILocation(line: 308, column: 11, scope: !983, atomGroup: 34, atomRank: 1)
!1169 = distinct !DIAssignID()
!1170 = !DILocation(line: 309, column: 11, scope: !983, atomGroup: 35, atomRank: 1)
!1171 = distinct !DIAssignID()
!1172 = !DILocation(line: 310, column: 11, scope: !983, atomGroup: 36, atomRank: 1)
!1173 = distinct !DIAssignID()
!1174 = !DILocation(line: 311, column: 5, scope: !983)
!1175 = !DILocation(line: 312, column: 5, scope: !983)
!1176 = !DILocation(line: 314, column: 17, scope: !1006)
!1177 = !DILocation(line: 314, column: 28, scope: !1006)
!1178 = !DILocation(line: 314, column: 41, scope: !1006)
!1179 = !DILocation(line: 314, column: 41, scope: !1006, atomGroup: 37, atomRank: 3)
!1180 = !DILocation(line: 314, column: 17, scope: !1006, atomGroup: 37, atomRank: 2)
!1181 = !DILocation(line: 0, scope: !1006)
!1182 = !DILocation(line: 315, column: 41, scope: !1006)
!1183 = !DILocation(line: 315, column: 41, scope: !1006, atomGroup: 38, atomRank: 3)
!1184 = !DILocation(line: 315, column: 17, scope: !1006, atomGroup: 38, atomRank: 2)
!1185 = !DILocation(line: 316, column: 43, scope: !1006)
!1186 = !DILocation(line: 316, column: 43, scope: !1006, atomGroup: 39, atomRank: 3)
!1187 = !DILocation(line: 316, column: 19, scope: !1006, atomGroup: 39, atomRank: 2)
!1188 = !DILocation(line: 319, column: 9, scope: !1006)
!1189 = !DILocation(line: 320, column: 9, scope: !1006)
!1190 = !DILocation(line: 321, column: 9, scope: !1006)
!1191 = !DILocation(line: 322, column: 17, scope: !1006)
!1192 = !DILocation(line: 322, column: 41, scope: !1006)
!1193 = !DILocation(line: 322, column: 47, scope: !1006, atomGroup: 40, atomRank: 2)
!1194 = !DILocation(line: 323, column: 15, scope: !1006, atomGroup: 41, atomRank: 1)
!1195 = distinct !DIAssignID()
!1196 = !DILocation(line: 324, column: 15, scope: !1006, atomGroup: 42, atomRank: 1)
!1197 = distinct !DIAssignID()
!1198 = !DILocation(line: 325, column: 15, scope: !1006, atomGroup: 43, atomRank: 1)
!1199 = distinct !DIAssignID()
!1200 = !DILocation(line: 326, column: 15, scope: !1006, atomGroup: 44, atomRank: 1)
!1201 = distinct !DIAssignID()
!1202 = !DILocation(line: 327, column: 9, scope: !1006)
!1203 = !DILocation(line: 328, column: 9, scope: !1006)
!1204 = !DILocation(line: 329, column: 9, scope: !1006)
!1205 = !DILocation(line: 331, column: 17, scope: !983)
!1206 = !DILocation(line: 331, column: 26, scope: !983)
!1207 = !DILocation(line: 331, column: 16, scope: !983)
!1208 = !DILocation(line: 331, column: 5, scope: !983)
!1209 = !DILocation(line: 332, column: 5, scope: !983)
!1210 = !DILocation(line: 333, column: 1, scope: !983)
!1211 = !DILocation(line: 333, column: 1, scope: !983, atomGroup: 45, atomRank: 1)
!1212 = !DISubprogram(name: "Sprite_DrawPicture", scope: !94, file: !94, line: 93, type: !1213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1213 = !DISubroutineType(types: !1214)
!1214 = !{null, !524, !11, !11, !11}
!1215 = !DISubprogram(name: "FlashAnim_Blink", scope: !94, file: !94, line: 110, type: !1216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1216 = !DISubroutineType(types: !1217)
!1217 = !{null, !349, !350, !915, !11}
!1218 = !DISubprogram(name: "FlashAnim_Talk", scope: !94, file: !94, line: 111, type: !1216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1219 = !DISubprogram(name: "Num_Draw", scope: !7, file: !7, line: 31, type: !1220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1220 = !DISubroutineType(types: !1221)
!1221 = !{null, !349, !343, !11, !11, !11, !11, !11, !11}
!1222 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !94, file: !94, line: 107, type: !1223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1223 = !DISubroutineType(types: !1224)
!1224 = !{null, !349, !350, !11, !11}
!1225 = !DISubprogram(name: "Num_DrawChild", scope: !7, file: !7, line: 32, type: !1226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1226 = !DISubroutineType(types: !1227)
!1227 = !{null, !349, !343, !343, !11, !11, !11, !11, !11, !11, !11}
!1228 = !DISubprogram(name: "TextBox_AttachLine", scope: !7, file: !7, line: 30, type: !1229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1229 = !DISubroutineType(types: !1230)
!1230 = !{null, !349, !350, !11, !11, !11, !935}
!1231 = !DISubprogram(name: "Port_MenuChip", scope: !109, file: !109, line: 7, type: !1232, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1232 = !DISubroutineType(types: !1233)
!1233 = !{!1234, !11, !11}
!1234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 64)
!1235 = !DISubprogram(name: "Port_Beta8StockAlias", scope: !1236, file: !1236, line: 28, type: !1237, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1236 = !DIFile(filename: "port/include/plat_beta8.h", directory: "/tmp/bt3")
!1237 = !DISubroutineType(types: !1238)
!1238 = !{!13, !13}
!1239 = !DISubprogram(name: "Flash_Draw", scope: !94, file: !94, line: 102, type: !978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1240 = !DISubprogram(name: "IconWin_Draw", scope: !94, file: !94, line: 124, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1241 = distinct !DISubprogram(name: "MisSel_Update", scope: !109, file: !109, line: 336, type: !356, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1242, keyInstructions: true)
!1242 = !{!1243}
!1243 = !DILocalVariable(name: "i", scope: !1241, file: !109, line: 337, type: !11)
!1244 = !DILocation(line: 339, column: 9, scope: !1245)
!1245 = distinct !DILexicalBlock(scope: !1241, file: !109, line: 339, column: 9)
!1246 = !DILocation(line: 339, column: 20, scope: !1245)
!1247 = !DILocation(line: 339, column: 26, scope: !1245)
!1248 = !DILocation(line: 339, column: 26, scope: !1245, atomGroup: 1, atomRank: 2)
!1249 = !DILocation(line: 339, column: 26, scope: !1245, atomGroup: 1, atomRank: 1)
!1250 = !DILocation(line: 342, column: 9, scope: !1251)
!1251 = distinct !DILexicalBlock(scope: !1241, file: !109, line: 342, column: 9)
!1252 = !DILocation(line: 342, column: 18, scope: !1251)
!1253 = !DILocation(line: 342, column: 24, scope: !1251, atomGroup: 3, atomRank: 2)
!1254 = !DILocation(line: 342, column: 24, scope: !1251, atomGroup: 3, atomRank: 1)
!1255 = !DILocation(line: 343, column: 23, scope: !1256, atomGroup: 4, atomRank: 2)
!1256 = distinct !DILexicalBlock(scope: !1251, file: !109, line: 342, column: 29)
!1257 = !DILocation(line: 343, column: 23, scope: !1256, atomGroup: 4, atomRank: 1)
!1258 = !DILocation(line: 346, column: 24, scope: !1259)
!1259 = distinct !DILexicalBlock(scope: !1260, file: !109, line: 345, column: 29)
!1260 = distinct !DILexicalBlock(scope: !1241, file: !109, line: 345, column: 5)
!1261 = !DILocation(line: 344, column: 5, scope: !1256)
!1262 = !DILocation(line: 0, scope: !1241)
!1263 = !DILocation(line: 346, column: 33, scope: !1259)
!1264 = !DILocation(line: 346, column: 23, scope: !1259)
!1265 = !DILocation(line: 346, column: 9, scope: !1259)
!1266 = !DILocation(line: 348, column: 1, scope: !1241, atomGroup: 10, atomRank: 1)
!1267 = !DISubprogram(name: "Flash_Advance", scope: !94, file: !94, line: 101, type: !978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = distinct !DISubprogram(name: "MisSel_UpdateVoice", scope: !109, file: !109, line: 351, type: !356, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1269 = !DILocation(line: 352, column: 9, scope: !1270)
!1270 = distinct !DILexicalBlock(scope: !1268, file: !109, line: 352, column: 9)
!1271 = !DILocation(line: 352, column: 20, scope: !1270)
!1272 = !DILocation(line: 352, column: 26, scope: !1270)
!1273 = !DILocation(line: 352, column: 26, scope: !1270, atomGroup: 1, atomRank: 2)
!1274 = !DILocation(line: 352, column: 26, scope: !1270, atomGroup: 1, atomRank: 1)
!1275 = !DILocation(line: 355, column: 9, scope: !1276)
!1276 = distinct !DILexicalBlock(scope: !1268, file: !109, line: 355, column: 9)
!1277 = !DILocation(line: 355, column: 18, scope: !1276)
!1278 = !DILocation(line: 355, column: 28, scope: !1276, atomGroup: 3, atomRank: 2)
!1279 = !DILocation(line: 355, column: 28, scope: !1276, atomGroup: 3, atomRank: 1)
!1280 = !DILocation(line: 356, column: 22, scope: !1281)
!1281 = distinct !DILexicalBlock(scope: !1282, file: !109, line: 356, column: 13)
!1282 = distinct !DILexicalBlock(scope: !1276, file: !109, line: 355, column: 34)
!1283 = !DILocation(line: 356, column: 31, scope: !1281, atomGroup: 4, atomRank: 2)
!1284 = !DILocation(line: 356, column: 31, scope: !1281, atomGroup: 4, atomRank: 1)
!1285 = !DILocation(line: 359, column: 22, scope: !1286)
!1286 = distinct !DILexicalBlock(scope: !1282, file: !109, line: 359, column: 13)
!1287 = !DILocation(line: 359, column: 32, scope: !1286, atomGroup: 6, atomRank: 2)
!1288 = !DILocation(line: 359, column: 38, scope: !1286, atomGroup: 6, atomRank: 1)
!1289 = !DILocation(line: 359, column: 41, scope: !1286)
!1290 = !DILocation(line: 359, column: 58, scope: !1286, atomGroup: 7, atomRank: 2)
!1291 = !DILocation(line: 369, column: 13, scope: !1268)
!1292 = !DILocation(line: 359, column: 63, scope: !1286, atomGroup: 7, atomRank: 1)
!1293 = !DILocation(line: 359, column: 75, scope: !1286)
!1294 = !DILocation(line: 359, column: 96, scope: !1286)
!1295 = !DILocation(line: 359, column: 84, scope: !1286, atomGroup: 8, atomRank: 2)
!1296 = !DILocation(line: 359, column: 63, scope: !1286, atomGroup: 8, atomRank: 1)
!1297 = !DILocation(line: 360, column: 25, scope: !1298)
!1298 = distinct !DILexicalBlock(scope: !1299, file: !109, line: 360, column: 17)
!1299 = distinct !DILexicalBlock(scope: !1286, file: !109, line: 359, column: 107)
!1300 = !DILocation(line: 360, column: 37, scope: !1298)
!1301 = !DILocation(line: 360, column: 37, scope: !1298, atomGroup: 9, atomRank: 2)
!1302 = !DILocation(line: 360, column: 37, scope: !1298, atomGroup: 9, atomRank: 1)
!1303 = !DILocation(line: 361, column: 17, scope: !1304)
!1304 = distinct !DILexicalBlock(scope: !1298, file: !109, line: 360, column: 51)
!1305 = !DILocation(line: 362, column: 17, scope: !1304)
!1306 = !DILocation(line: 362, column: 26, scope: !1304)
!1307 = !DILocation(line: 362, column: 36, scope: !1304, atomGroup: 10, atomRank: 1)
!1308 = !DILocation(line: 363, column: 13, scope: !1304)
!1309 = !DILocation(line: 367, column: 28, scope: !1310, atomGroup: 12, atomRank: 1)
!1310 = distinct !DILexicalBlock(scope: !1276, file: !109, line: 366, column: 12)
!1311 = !DILocation(line: 369, column: 22, scope: !1268)
!1312 = !DILocation(line: 369, column: 22, scope: !1268, atomGroup: 13, atomRank: 2)
!1313 = !DILocation(line: 369, column: 5, scope: !1268, atomGroup: 13, atomRank: 1)
!1314 = !DILocation(line: 375, column: 9, scope: !1315, atomGroup: 17, atomRank: 1)
!1315 = distinct !DILexicalBlock(scope: !1268, file: !109, line: 369, column: 32)
!1316 = !DILocation(line: 0, scope: !1315)
!1317 = !DILocation(line: 377, column: 5, scope: !1268)
!1318 = !DILocation(line: 377, column: 14, scope: !1268)
!1319 = !DILocation(line: 377, column: 23, scope: !1268, atomGroup: 18, atomRank: 1)
!1320 = !DILocation(line: 378, column: 28, scope: !1268)
!1321 = !DILocation(line: 378, column: 37, scope: !1268)
!1322 = !DILocation(line: 378, column: 65, scope: !1268)
!1323 = !DILocation(line: 378, column: 5, scope: !1268)
!1324 = !DILocation(line: 379, column: 26, scope: !1268)
!1325 = !DILocation(line: 379, column: 35, scope: !1268)
!1326 = !DILocation(line: 379, column: 35, scope: !1268, atomGroup: 19, atomRank: 2)
!1327 = !DILocation(line: 379, column: 14, scope: !1268)
!1328 = !DILocation(line: 379, column: 24, scope: !1268, atomGroup: 19, atomRank: 1)
!1329 = !DILocation(line: 380, column: 1, scope: !1268)
!1330 = !DILocation(line: 380, column: 1, scope: !1268, atomGroup: 20, atomRank: 1)
!1331 = !DISubprogram(name: "Voice_GetStat", scope: !94, file: !94, line: 126, type: !1332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1332 = !DISubroutineType(types: !1333)
!1333 = !{!11, !11}
!1334 = !DISubprogram(name: "Snd_PlaySe", scope: !94, file: !94, line: 130, type: !1335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1335 = !DISubroutineType(types: !1336)
!1336 = !{!11, !63, !11}
!1337 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !94, file: !94, line: 127, type: !1338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1338 = !DISubroutineType(types: !1339)
!1339 = !{null, !524, !11, !11}
!1340 = distinct !DISubprogram(name: "MisSel_Input", scope: !109, file: !109, line: 383, type: !1341, scopeLine: 383, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1343, keyInstructions: true)
!1341 = !DISubroutineType(types: !1342)
!1342 = !{null, !915}
!1343 = !{!1344, !1345, !1346, !1347, !1348, !1349, !1350, !1351}
!1344 = !DILocalVariable(name: "result", arg: 1, scope: !1340, file: !109, line: 383, type: !915)
!1345 = !DILocalVariable(name: "name", scope: !1340, file: !109, line: 384, type: !278)
!1346 = !DILocalVariable(name: "up", scope: !1340, file: !109, line: 385, type: !11)
!1347 = !DILocalVariable(name: "down", scope: !1340, file: !109, line: 386, type: !11)
!1348 = !DILocalVariable(name: "left", scope: !1340, file: !109, line: 387, type: !11)
!1349 = !DILocalVariable(name: "right", scope: !1340, file: !109, line: 388, type: !11)
!1350 = !DILocalVariable(name: "confirm", scope: !1340, file: !109, line: 389, type: !11)
!1351 = !DILocalVariable(name: "cancel", scope: !1340, file: !109, line: 390, type: !11)
!1352 = distinct !DIAssignID()
!1353 = !DILocalVariable(name: "ref", scope: !1354, file: !109, line: 473, type: !272)
!1354 = distinct !DISubprogram(name: "MisSel_ClipGoto", scope: !109, file: !109, line: 472, type: !1355, scopeLine: 472, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1357, keyInstructions: true)
!1355 = !DISubroutineType(types: !1356)
!1356 = !{null, !11, !11, !343}
!1357 = !{!1358, !1359, !1360, !1353, !1361, !1362}
!1358 = !DILocalVariable(name: "movie", arg: 1, scope: !1354, file: !109, line: 472, type: !11)
!1359 = !DILocalVariable(name: "level", arg: 2, scope: !1354, file: !109, line: 472, type: !11)
!1360 = !DILocalVariable(name: "label", arg: 3, scope: !1354, file: !109, line: 472, type: !343)
!1361 = !DILocalVariable(name: "name", scope: !1354, file: !109, line: 474, type: !278)
!1362 = !DILocalVariable(name: "flash", scope: !1354, file: !109, line: 475, type: !291)
!1363 = !DILocation(line: 0, scope: !1354, inlinedAt: !1364)
!1364 = distinct !DILocation(line: 462, column: 13, scope: !1365)
!1365 = distinct !DILexicalBlock(scope: !1366, file: !109, line: 460, column: 28)
!1366 = distinct !DILexicalBlock(scope: !1367, file: !109, line: 460, column: 20)
!1367 = distinct !DILexicalBlock(scope: !1368, file: !109, line: 453, column: 13)
!1368 = distinct !DILexicalBlock(scope: !1340, file: !109, line: 400, column: 29)
!1369 = distinct !DIAssignID()
!1370 = distinct !DIAssignID()
!1371 = !DILocation(line: 0, scope: !1354, inlinedAt: !1372)
!1372 = distinct !DILocation(line: 415, column: 13, scope: !1373)
!1373 = distinct !DILexicalBlock(scope: !1374, file: !109, line: 410, column: 26)
!1374 = distinct !DILexicalBlock(scope: !1375, file: !109, line: 410, column: 20)
!1375 = distinct !DILexicalBlock(scope: !1368, file: !109, line: 402, column: 13)
!1376 = distinct !DIAssignID()
!1377 = distinct !DIAssignID()
!1378 = !DILocation(line: 0, scope: !1354, inlinedAt: !1379)
!1379 = distinct !DILocation(line: 411, column: 13, scope: !1373)
!1380 = distinct !DIAssignID()
!1381 = distinct !DIAssignID()
!1382 = !DILocation(line: 0, scope: !1354, inlinedAt: !1383)
!1383 = distinct !DILocation(line: 407, column: 13, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1375, file: !109, line: 402, column: 17)
!1385 = distinct !DIAssignID()
!1386 = distinct !DIAssignID()
!1387 = !DILocation(line: 0, scope: !1354, inlinedAt: !1388)
!1388 = distinct !DILocation(line: 403, column: 13, scope: !1384)
!1389 = distinct !DIAssignID()
!1390 = distinct !DIAssignID()
!1391 = !DILocation(line: 0, scope: !1354, inlinedAt: !1392)
!1392 = distinct !DILocation(line: 397, column: 9, scope: !1393)
!1393 = distinct !DILexicalBlock(scope: !1394, file: !109, line: 395, column: 32)
!1394 = distinct !DILexicalBlock(scope: !1340, file: !109, line: 395, column: 9)
!1395 = distinct !DIAssignID()
!1396 = distinct !DIAssignID()
!1397 = !DILocation(line: 0, scope: !1340)
!1398 = !DILocation(line: 384, column: 5, scope: !1340)
!1399 = !DILocation(line: 385, column: 22, scope: !1340)
!1400 = !DILocation(line: 385, column: 33, scope: !1340, atomGroup: 1, atomRank: 2)
!1401 = !DILocation(line: 386, column: 35, scope: !1340, atomGroup: 2, atomRank: 2)
!1402 = !DILocation(line: 387, column: 35, scope: !1340, atomGroup: 3, atomRank: 2)
!1403 = !DILocation(line: 388, column: 36, scope: !1340, atomGroup: 4, atomRank: 2)
!1404 = !DILocation(line: 389, column: 27, scope: !1340)
!1405 = !DILocation(line: 389, column: 39, scope: !1340, atomGroup: 5, atomRank: 2)
!1406 = !DILocation(line: 390, column: 38, scope: !1340, atomGroup: 6, atomRank: 2)
!1407 = !DILocation(line: 392, column: 11, scope: !1408)
!1408 = distinct !DILexicalBlock(scope: !1340, file: !109, line: 392, column: 9)
!1409 = !DILocation(line: 392, column: 29, scope: !1408)
!1410 = !DILocation(line: 392, column: 35, scope: !1408)
!1411 = !DILocation(line: 392, column: 35, scope: !1408, atomGroup: 7, atomRank: 2)
!1412 = !DILocation(line: 392, column: 9, scope: !1408, atomGroup: 7, atomRank: 1)
!1413 = !DILocation(line: 395, column: 20, scope: !1394)
!1414 = !DILocation(line: 395, column: 26, scope: !1394)
!1415 = !DILocation(line: 395, column: 26, scope: !1394, atomGroup: 9, atomRank: 2)
!1416 = !DILocation(line: 395, column: 9, scope: !1394, atomGroup: 9, atomRank: 1)
!1417 = !DILocation(line: 396, column: 18, scope: !1393)
!1418 = !DILocation(line: 396, column: 27, scope: !1393, atomGroup: 10, atomRank: 1)
!1419 = !DILocation(line: 473, column: 5, scope: !1354, inlinedAt: !1392)
!1420 = !DILocation(line: 474, column: 5, scope: !1354, inlinedAt: !1392)
!1421 = !DILocation(line: 475, column: 38, scope: !1354, inlinedAt: !1392)
!1422 = !DILocation(line: 475, column: 47, scope: !1354, inlinedAt: !1392)
!1423 = !DILocation(line: 477, column: 51, scope: !1354, inlinedAt: !1392)
!1424 = !DILocation(line: 477, column: 42, scope: !1354, inlinedAt: !1392)
!1425 = !DILocation(line: 477, column: 65, scope: !1354, inlinedAt: !1392)
!1426 = !DILocation(line: 477, column: 5, scope: !1354, inlinedAt: !1392)
!1427 = !DILocation(line: 478, column: 21, scope: !1354, inlinedAt: !1392)
!1428 = !DILocation(line: 478, column: 5, scope: !1354, inlinedAt: !1392)
!1429 = !DILocation(line: 479, column: 5, scope: !1354, inlinedAt: !1392)
!1430 = !DILocation(line: 480, column: 1, scope: !1354, inlinedAt: !1392)
!1431 = !DILocation(line: 398, column: 9, scope: !1393)
!1432 = !DILocation(line: 398, column: 18, scope: !1393)
!1433 = !DILocation(line: 398, column: 24, scope: !1393)
!1434 = !DILocation(line: 398, column: 24, scope: !1393, atomGroup: 11, atomRank: 2)
!1435 = !DILocation(line: 398, column: 24, scope: !1393, atomGroup: 11, atomRank: 1)
!1436 = !DILocation(line: 400, column: 13, scope: !1340)
!1437 = !DILocation(line: 399, column: 5, scope: !1393)
!1438 = !DILocation(line: 400, column: 22, scope: !1340)
!1439 = !DILocation(line: 400, column: 22, scope: !1340, atomGroup: 12, atomRank: 2)
!1440 = !DILocation(line: 400, column: 5, scope: !1340, atomGroup: 12, atomRank: 1)
!1441 = !DILocation(line: 402, column: 13, scope: !1375, atomGroup: 13, atomRank: 2)
!1442 = !DILocation(line: 402, column: 13, scope: !1375, atomGroup: 13, atomRank: 1)
!1443 = !DILocation(line: 473, column: 5, scope: !1354, inlinedAt: !1388)
!1444 = !DILocation(line: 474, column: 5, scope: !1354, inlinedAt: !1388)
!1445 = !DILocation(line: 475, column: 47, scope: !1354, inlinedAt: !1388)
!1446 = !DILocation(line: 477, column: 51, scope: !1354, inlinedAt: !1388)
!1447 = !DILocation(line: 477, column: 42, scope: !1354, inlinedAt: !1388)
!1448 = !DILocation(line: 477, column: 65, scope: !1354, inlinedAt: !1388)
!1449 = !DILocation(line: 477, column: 5, scope: !1354, inlinedAt: !1388)
!1450 = !DILocation(line: 478, column: 21, scope: !1354, inlinedAt: !1388)
!1451 = !DILocation(line: 478, column: 5, scope: !1354, inlinedAt: !1388)
!1452 = !DILocation(line: 479, column: 5, scope: !1354, inlinedAt: !1388)
!1453 = !DILocation(line: 480, column: 1, scope: !1354, inlinedAt: !1388)
!1454 = !DILocation(line: 404, column: 19, scope: !1455)
!1455 = distinct !DILexicalBlock(scope: !1384, file: !109, line: 404, column: 17)
!1456 = !DILocation(line: 404, column: 28, scope: !1455)
!1457 = !DILocation(line: 404, column: 44, scope: !1455)
!1458 = !DILocation(line: 404, column: 17, scope: !1455)
!1459 = !DILocation(line: 404, column: 17, scope: !1455, atomGroup: 14, atomRank: 2)
!1460 = !DILocation(line: 404, column: 17, scope: !1455, atomGroup: 14, atomRank: 1)
!1461 = !DILocation(line: 404, column: 51, scope: !1455, atomGroup: 15, atomRank: 2)
!1462 = !DILocation(line: 404, column: 51, scope: !1455, atomGroup: 15, atomRank: 1)
!1463 = !DILocation(line: 405, column: 17, scope: !1464)
!1464 = distinct !DILexicalBlock(scope: !1455, file: !109, line: 404, column: 56)
!1465 = !DILocation(line: 405, column: 26, scope: !1464)
!1466 = !DILocation(line: 405, column: 42, scope: !1464)
!1467 = !DILocation(line: 405, column: 49, scope: !1464, atomGroup: 16, atomRank: 1)
!1468 = !DILocation(line: 406, column: 13, scope: !1464)
!1469 = !DILocation(line: 473, column: 5, scope: !1354, inlinedAt: !1383)
!1470 = !DILocation(line: 474, column: 5, scope: !1354, inlinedAt: !1383)
!1471 = !DILocation(line: 475, column: 38, scope: !1354, inlinedAt: !1383)
!1472 = !DILocation(line: 475, column: 47, scope: !1354, inlinedAt: !1383)
!1473 = !DILocation(line: 477, column: 51, scope: !1354, inlinedAt: !1383)
!1474 = !DILocation(line: 477, column: 42, scope: !1354, inlinedAt: !1383)
!1475 = !DILocation(line: 477, column: 65, scope: !1354, inlinedAt: !1383)
!1476 = !DILocation(line: 477, column: 5, scope: !1354, inlinedAt: !1383)
!1477 = !DILocation(line: 478, column: 21, scope: !1354, inlinedAt: !1383)
!1478 = !DILocation(line: 478, column: 5, scope: !1354, inlinedAt: !1383)
!1479 = !DILocation(line: 479, column: 5, scope: !1354, inlinedAt: !1383)
!1480 = !DILocation(line: 480, column: 1, scope: !1354, inlinedAt: !1383)
!1481 = !DILocation(line: 408, column: 13, scope: !1384)
!1482 = !DILocation(line: 409, column: 13, scope: !1384)
!1483 = !DILocation(line: 409, column: 22, scope: !1384)
!1484 = !DILocation(line: 409, column: 27, scope: !1384, atomGroup: 17, atomRank: 1)
!1485 = !DILocation(line: 410, column: 9, scope: !1384)
!1486 = !DILocation(line: 410, column: 20, scope: !1374, atomGroup: 18, atomRank: 2)
!1487 = !DILocation(line: 410, column: 20, scope: !1374, atomGroup: 18, atomRank: 1)
!1488 = !DILocation(line: 473, column: 5, scope: !1354, inlinedAt: !1379)
!1489 = !DILocation(line: 474, column: 5, scope: !1354, inlinedAt: !1379)
!1490 = !DILocation(line: 475, column: 47, scope: !1354, inlinedAt: !1379)
!1491 = !DILocation(line: 477, column: 51, scope: !1354, inlinedAt: !1379)
!1492 = !DILocation(line: 477, column: 42, scope: !1354, inlinedAt: !1379)
!1493 = !DILocation(line: 477, column: 65, scope: !1354, inlinedAt: !1379)
!1494 = !DILocation(line: 477, column: 5, scope: !1354, inlinedAt: !1379)
!1495 = !DILocation(line: 478, column: 21, scope: !1354, inlinedAt: !1379)
!1496 = !DILocation(line: 478, column: 5, scope: !1354, inlinedAt: !1379)
!1497 = !DILocation(line: 479, column: 5, scope: !1354, inlinedAt: !1379)
!1498 = !DILocation(line: 480, column: 1, scope: !1354, inlinedAt: !1379)
!1499 = !DILocation(line: 412, column: 19, scope: !1500)
!1500 = distinct !DILexicalBlock(scope: !1373, file: !109, line: 412, column: 17)
!1501 = !DILocation(line: 412, column: 28, scope: !1500)
!1502 = !DILocation(line: 412, column: 44, scope: !1500)
!1503 = !DILocation(line: 412, column: 17, scope: !1500)
!1504 = !DILocation(line: 412, column: 17, scope: !1500, atomGroup: 19, atomRank: 2)
!1505 = !DILocation(line: 412, column: 17, scope: !1500, atomGroup: 19, atomRank: 1)
!1506 = !DILocation(line: 412, column: 51, scope: !1500, atomGroup: 20, atomRank: 2)
!1507 = !DILocation(line: 412, column: 51, scope: !1500, atomGroup: 20, atomRank: 1)
!1508 = !DILocation(line: 413, column: 17, scope: !1509)
!1509 = distinct !DILexicalBlock(scope: !1500, file: !109, line: 412, column: 57)
!1510 = !DILocation(line: 413, column: 26, scope: !1509)
!1511 = !DILocation(line: 413, column: 42, scope: !1509)
!1512 = !DILocation(line: 413, column: 49, scope: !1509, atomGroup: 21, atomRank: 1)
!1513 = !DILocation(line: 414, column: 13, scope: !1509)
!1514 = !DILocation(line: 473, column: 5, scope: !1354, inlinedAt: !1372)
!1515 = !DILocation(line: 474, column: 5, scope: !1354, inlinedAt: !1372)
!1516 = !DILocation(line: 475, column: 38, scope: !1354, inlinedAt: !1372)
!1517 = !DILocation(line: 475, column: 47, scope: !1354, inlinedAt: !1372)
!1518 = !DILocation(line: 477, column: 51, scope: !1354, inlinedAt: !1372)
!1519 = !DILocation(line: 477, column: 42, scope: !1354, inlinedAt: !1372)
!1520 = !DILocation(line: 477, column: 65, scope: !1354, inlinedAt: !1372)
!1521 = !DILocation(line: 477, column: 5, scope: !1354, inlinedAt: !1372)
!1522 = !DILocation(line: 478, column: 21, scope: !1354, inlinedAt: !1372)
!1523 = !DILocation(line: 478, column: 5, scope: !1354, inlinedAt: !1372)
!1524 = !DILocation(line: 479, column: 5, scope: !1354, inlinedAt: !1372)
!1525 = !DILocation(line: 480, column: 1, scope: !1354, inlinedAt: !1372)
!1526 = !DILocation(line: 416, column: 13, scope: !1373)
!1527 = !DILocation(line: 417, column: 13, scope: !1373)
!1528 = !DILocation(line: 417, column: 22, scope: !1373)
!1529 = !DILocation(line: 417, column: 27, scope: !1373, atomGroup: 22, atomRank: 1)
!1530 = !DILocation(line: 418, column: 9, scope: !1373)
!1531 = !DILocation(line: 418, column: 20, scope: !1532, atomGroup: 23, atomRank: 2)
!1532 = distinct !DILexicalBlock(scope: !1374, file: !109, line: 418, column: 20)
!1533 = !DILocation(line: 418, column: 20, scope: !1532, atomGroup: 23, atomRank: 1)
!1534 = !DILocation(line: 419, column: 26, scope: !1535)
!1535 = distinct !DILexicalBlock(scope: !1536, file: !109, line: 419, column: 17)
!1536 = distinct !DILexicalBlock(scope: !1532, file: !109, line: 418, column: 26)
!1537 = !DILocation(line: 419, column: 31, scope: !1535, atomGroup: 24, atomRank: 2)
!1538 = !DILocation(line: 419, column: 31, scope: !1535, atomGroup: 24, atomRank: 1)
!1539 = !DILocation(line: 420, column: 30, scope: !1540, atomGroup: 25, atomRank: 2)
!1540 = distinct !DILexicalBlock(scope: !1535, file: !109, line: 419, column: 37)
!1541 = !DILocation(line: 420, column: 30, scope: !1540, atomGroup: 25, atomRank: 1)
!1542 = !DILocation(line: 421, column: 17, scope: !1540)
!1543 = !DILocation(line: 422, column: 17, scope: !1540)
!1544 = !DILocation(line: 422, column: 26, scope: !1540)
!1545 = !DILocation(line: 422, column: 31, scope: !1540, atomGroup: 26, atomRank: 1)
!1546 = !DILocation(line: 423, column: 13, scope: !1540)
!1547 = !DILocation(line: 424, column: 20, scope: !1548, atomGroup: 27, atomRank: 2)
!1548 = distinct !DILexicalBlock(scope: !1532, file: !109, line: 424, column: 20)
!1549 = !DILocation(line: 424, column: 20, scope: !1548, atomGroup: 27, atomRank: 1)
!1550 = !DILocation(line: 425, column: 31, scope: !1551)
!1551 = distinct !DILexicalBlock(scope: !1552, file: !109, line: 425, column: 17)
!1552 = distinct !DILexicalBlock(scope: !1548, file: !109, line: 424, column: 27)
!1553 = !DILocation(line: 425, column: 53, scope: !1551)
!1554 = !DILocation(line: 425, column: 63, scope: !1551)
!1555 = !DILocation(line: 425, column: 36, scope: !1551, atomGroup: 28, atomRank: 2)
!1556 = !DILocation(line: 425, column: 36, scope: !1551, atomGroup: 28, atomRank: 1)
!1557 = !DILocation(line: 426, column: 30, scope: !1558, atomGroup: 29, atomRank: 2)
!1558 = distinct !DILexicalBlock(scope: !1551, file: !109, line: 425, column: 69)
!1559 = !DILocation(line: 426, column: 30, scope: !1558, atomGroup: 29, atomRank: 1)
!1560 = !DILocation(line: 427, column: 17, scope: !1558)
!1561 = !DILocation(line: 428, column: 17, scope: !1558)
!1562 = !DILocation(line: 428, column: 26, scope: !1558)
!1563 = !DILocation(line: 428, column: 31, scope: !1558, atomGroup: 30, atomRank: 1)
!1564 = !DILocation(line: 429, column: 13, scope: !1558)
!1565 = !DILocation(line: 430, column: 20, scope: !1566, atomGroup: 31, atomRank: 2)
!1566 = distinct !DILexicalBlock(scope: !1548, file: !109, line: 430, column: 20)
!1567 = !DILocation(line: 430, column: 20, scope: !1566, atomGroup: 31, atomRank: 1)
!1568 = !DILocation(line: 431, column: 41, scope: !1569)
!1569 = distinct !DILexicalBlock(scope: !1566, file: !109, line: 430, column: 29)
!1570 = !DILocation(line: 431, column: 46, scope: !1569)
!1571 = !DILocation(line: 431, column: 61, scope: !1569)
!1572 = !DILocation(line: 431, column: 52, scope: !1569)
!1573 = !DILocation(line: 431, column: 50, scope: !1569, atomGroup: 32, atomRank: 2)
!1574 = !DILocation(line: 431, column: 22, scope: !1569)
!1575 = !DILocation(line: 431, column: 30, scope: !1569, atomGroup: 32, atomRank: 1)
!1576 = !DILocation(line: 432, column: 13, scope: !1569)
!1577 = !DILocation(line: 433, column: 49, scope: !1569)
!1578 = !DILocation(line: 433, column: 58, scope: !1569)
!1579 = !DILocation(line: 433, column: 74, scope: !1569)
!1580 = !DILocation(line: 433, column: 81, scope: !1569)
!1581 = !DILocation(line: 433, column: 13, scope: !1569)
!1582 = !DILocation(line: 434, column: 30, scope: !1569)
!1583 = !DILocation(line: 434, column: 39, scope: !1569)
!1584 = !DILocation(line: 434, column: 29, scope: !1569)
!1585 = !DILocation(line: 434, column: 13, scope: !1569)
!1586 = !DILocation(line: 435, column: 13, scope: !1569)
!1587 = !DILocation(line: 435, column: 22, scope: !1569)
!1588 = !DILocation(line: 435, column: 28, scope: !1569, atomGroup: 33, atomRank: 1)
!1589 = !DILocation(line: 436, column: 13, scope: !1569)
!1590 = !DILocation(line: 437, column: 13, scope: !1569)
!1591 = !DILocation(line: 437, column: 22, scope: !1569)
!1592 = !DILocation(line: 437, column: 27, scope: !1569, atomGroup: 34, atomRank: 1)
!1593 = !DILocation(line: 438, column: 9, scope: !1569)
!1594 = !DILocation(line: 438, column: 20, scope: !1595, atomGroup: 35, atomRank: 2)
!1595 = distinct !DILexicalBlock(scope: !1566, file: !109, line: 438, column: 20)
!1596 = !DILocation(line: 438, column: 20, scope: !1595, atomGroup: 35, atomRank: 1)
!1597 = !DILocation(line: 439, column: 13, scope: !1598)
!1598 = distinct !DILexicalBlock(scope: !1595, file: !109, line: 438, column: 28)
!1599 = !DILocation(line: 440, column: 21, scope: !1598, atomGroup: 36, atomRank: 1)
!1600 = !DILocation(line: 441, column: 30, scope: !1598)
!1601 = !DILocation(line: 441, column: 39, scope: !1598)
!1602 = !DILocation(line: 441, column: 29, scope: !1598)
!1603 = !DILocation(line: 441, column: 13, scope: !1598)
!1604 = !DILocation(line: 442, column: 13, scope: !1598)
!1605 = !DILocation(line: 443, column: 13, scope: !1598)
!1606 = !DILocation(line: 443, column: 22, scope: !1598)
!1607 = !DILocation(line: 443, column: 27, scope: !1598, atomGroup: 37, atomRank: 1)
!1608 = !DILocation(line: 444, column: 9, scope: !1598)
!1609 = !DILocation(line: 445, column: 22, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1595, file: !109, line: 444, column: 16)
!1611 = !DILocation(line: 445, column: 26, scope: !1610)
!1612 = !DILocation(line: 445, column: 26, scope: !1610, atomGroup: 38, atomRank: 2)
!1613 = !DILocation(line: 445, column: 26, scope: !1610, atomGroup: 38, atomRank: 1)
!1614 = !DILocation(line: 446, column: 17, scope: !1615)
!1615 = distinct !DILexicalBlock(scope: !1610, file: !109, line: 446, column: 17)
!1616 = !DILocation(line: 446, column: 26, scope: !1615)
!1617 = !DILocation(line: 446, column: 31, scope: !1615, atomGroup: 39, atomRank: 2)
!1618 = !DILocation(line: 446, column: 31, scope: !1615, atomGroup: 39, atomRank: 1)
!1619 = !DILocation(line: 447, column: 26, scope: !1620)
!1620 = distinct !DILexicalBlock(scope: !1615, file: !109, line: 446, column: 41)
!1621 = !DILocation(line: 447, column: 35, scope: !1620, atomGroup: 40, atomRank: 1)
!1622 = !DILocation(line: 448, column: 17, scope: !1620)
!1623 = !DILocation(line: 448, column: 26, scope: !1620)
!1624 = !DILocation(line: 448, column: 31, scope: !1620, atomGroup: 41, atomRank: 1)
!1625 = !DILocation(line: 449, column: 13, scope: !1620)
!1626 = !DILocation(line: 453, column: 13, scope: !1367, atomGroup: 43, atomRank: 2)
!1627 = !DILocation(line: 453, column: 13, scope: !1367, atomGroup: 43, atomRank: 1)
!1628 = !DILocation(line: 454, column: 22, scope: !1629)
!1629 = distinct !DILexicalBlock(scope: !1367, file: !109, line: 453, column: 22)
!1630 = !DILocation(line: 454, column: 28, scope: !1629)
!1631 = !DILocation(line: 454, column: 28, scope: !1629, atomGroup: 44, atomRank: 2)
!1632 = !DILocation(line: 454, column: 28, scope: !1629, atomGroup: 44, atomRank: 1)
!1633 = !DILocation(line: 455, column: 13, scope: !1629)
!1634 = !DILocation(line: 455, column: 22, scope: !1629)
!1635 = !DILocation(line: 455, column: 28, scope: !1629)
!1636 = !DILocation(line: 455, column: 28, scope: !1629, atomGroup: 45, atomRank: 2)
!1637 = !DILocation(line: 455, column: 28, scope: !1629, atomGroup: 45, atomRank: 1)
!1638 = !DILocation(line: 456, column: 13, scope: !1629)
!1639 = !DILocation(line: 456, column: 22, scope: !1629)
!1640 = !DILocation(line: 456, column: 28, scope: !1629, atomGroup: 46, atomRank: 1)
!1641 = !DILocation(line: 457, column: 70, scope: !1629)
!1642 = !DILocation(line: 457, column: 79, scope: !1629)
!1643 = !DILocation(line: 457, column: 79, scope: !1629, atomGroup: 47, atomRank: 2)
!1644 = !DILocation(line: 457, column: 44, scope: !1629)
!1645 = !DILocation(line: 457, column: 56, scope: !1629)
!1646 = !DILocation(line: 457, column: 68, scope: !1629, atomGroup: 47, atomRank: 1)
!1647 = !DILocation(line: 458, column: 65, scope: !1629)
!1648 = !DILocation(line: 458, column: 74, scope: !1629)
!1649 = !DILocation(line: 458, column: 65, scope: !1629, atomGroup: 48, atomRank: 2)
!1650 = !DILocation(line: 458, column: 44, scope: !1629)
!1651 = !DILocation(line: 458, column: 56, scope: !1629)
!1652 = !DILocation(line: 458, column: 63, scope: !1629, atomGroup: 48, atomRank: 1)
!1653 = !DILocation(line: 459, column: 13, scope: !1629)
!1654 = !DILocation(line: 460, column: 9, scope: !1629)
!1655 = !DILocation(line: 460, column: 20, scope: !1366, atomGroup: 49, atomRank: 2)
!1656 = !DILocation(line: 460, column: 20, scope: !1366, atomGroup: 49, atomRank: 1)
!1657 = !DILocation(line: 461, column: 28, scope: !1365, atomGroup: 50, atomRank: 1)
!1658 = !DILocation(line: 473, column: 5, scope: !1354, inlinedAt: !1364)
!1659 = !DILocation(line: 474, column: 5, scope: !1354, inlinedAt: !1364)
!1660 = !DILocation(line: 475, column: 38, scope: !1354, inlinedAt: !1364)
!1661 = !DILocation(line: 475, column: 47, scope: !1354, inlinedAt: !1364)
!1662 = !DILocation(line: 477, column: 51, scope: !1354, inlinedAt: !1364)
!1663 = !DILocation(line: 477, column: 42, scope: !1354, inlinedAt: !1364)
!1664 = !DILocation(line: 477, column: 65, scope: !1354, inlinedAt: !1364)
!1665 = !DILocation(line: 477, column: 5, scope: !1354, inlinedAt: !1364)
!1666 = !DILocation(line: 478, column: 21, scope: !1354, inlinedAt: !1364)
!1667 = !DILocation(line: 478, column: 5, scope: !1354, inlinedAt: !1364)
!1668 = !DILocation(line: 479, column: 5, scope: !1354, inlinedAt: !1364)
!1669 = !DILocation(line: 480, column: 1, scope: !1354, inlinedAt: !1364)
!1670 = !DILocation(line: 463, column: 53, scope: !1365)
!1671 = !DILocation(line: 463, column: 62, scope: !1365)
!1672 = !DILocation(line: 463, column: 78, scope: !1365)
!1673 = !DILocation(line: 463, column: 85, scope: !1365)
!1674 = !DILocation(line: 463, column: 13, scope: !1365)
!1675 = !DILocation(line: 464, column: 30, scope: !1365)
!1676 = !DILocation(line: 464, column: 39, scope: !1365)
!1677 = !DILocation(line: 464, column: 29, scope: !1365)
!1678 = !DILocation(line: 464, column: 13, scope: !1365)
!1679 = !DILocation(line: 465, column: 13, scope: !1365)
!1680 = !DILocation(line: 466, column: 9, scope: !1365)
!1681 = !DILocation(line: 469, column: 1, scope: !1340)
!1682 = !DILocation(line: 469, column: 1, scope: !1340, atomGroup: 52, atomRank: 1)
!1683 = distinct !DIAssignID()
!1684 = !DILocation(line: 0, scope: !1354)
!1685 = distinct !DIAssignID()
!1686 = !DILocation(line: 473, column: 5, scope: !1354)
!1687 = !DILocation(line: 474, column: 5, scope: !1354)
!1688 = !DILocation(line: 475, column: 38, scope: !1354)
!1689 = !DILocation(line: 475, column: 47, scope: !1354)
!1690 = !DILocation(line: 475, column: 38, scope: !1354, atomGroup: 1, atomRank: 2)
!1691 = !DILocation(line: 477, column: 51, scope: !1354)
!1692 = !DILocation(line: 477, column: 42, scope: !1354)
!1693 = !DILocation(line: 477, column: 65, scope: !1354)
!1694 = !DILocation(line: 477, column: 5, scope: !1354)
!1695 = !DILocation(line: 478, column: 21, scope: !1354)
!1696 = !DILocation(line: 478, column: 5, scope: !1354)
!1697 = !DILocation(line: 479, column: 5, scope: !1354)
!1698 = !DILocation(line: 480, column: 1, scope: !1354)
!1699 = !DILocation(line: 480, column: 1, scope: !1354, atomGroup: 2, atomRank: 1)
!1700 = !DISubprogram(name: "Flash_GotoLabel", scope: !94, file: !94, line: 104, type: !1701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1701 = !DISubroutineType(types: !1702)
!1702 = !{null, !349, !343, !11}
!1703 = !DISubprogram(name: "ColorFade_StartOut", scope: !94, file: !94, line: 140, type: !1704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1704 = !DISubroutineType(types: !1705)
!1705 = !{null, !11, !11, !11, !11}
!1706 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !94, file: !94, line: 106, type: !1707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1707 = !DISubroutineType(types: !1708)
!1708 = !{null, !349, !350, !343}
!1709 = distinct !DISubprogram(name: "MisSel_Run", scope: !109, file: !109, line: 486, type: !1332, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1710, keyInstructions: true)
!1710 = !{!1711, !1712}
!1711 = !DILocalVariable(name: "section", arg: 1, scope: !1709, file: !109, line: 486, type: !11)
!1712 = !DILocalVariable(name: "result", scope: !1709, file: !109, line: 487, type: !11)
!1713 = distinct !DIAssignID()
!1714 = distinct !DIAssignID()
!1715 = !DILocation(line: 0, scope: !1709)
!1716 = !DILocation(line: 487, column: 5, scope: !1709)
!1717 = !DILocation(line: 487, column: 9, scope: !1709, atomGroup: 1, atomRank: 1)
!1718 = distinct !DIAssignID()
!1719 = !DILocation(line: 489, column: 5, scope: !1709)
!1720 = !DILocation(line: 490, column: 5, scope: !1709)
!1721 = !DILocation(line: 491, column: 5, scope: !1709)
!1722 = !DILocation(line: 492, column: 9, scope: !1723)
!1723 = distinct !DILexicalBlock(scope: !1709, file: !109, line: 491, column: 15)
!1724 = !DILocation(line: 493, column: 9, scope: !1723)
!1725 = !DILocation(line: 494, column: 9, scope: !1723)
!1726 = !DILocation(line: 495, column: 9, scope: !1723)
!1727 = !DILocation(line: 339, column: 9, scope: !1245, inlinedAt: !1728)
!1728 = distinct !DILocation(line: 496, column: 9, scope: !1723)
!1729 = !DILocation(line: 339, column: 20, scope: !1245, inlinedAt: !1728)
!1730 = !DILocation(line: 339, column: 26, scope: !1245, inlinedAt: !1728)
!1731 = !DILocation(line: 339, column: 26, scope: !1245, inlinedAt: !1728, atomGroup: 1, atomRank: 2)
!1732 = !DILocation(line: 339, column: 26, scope: !1245, inlinedAt: !1728, atomGroup: 1, atomRank: 1)
!1733 = !DILocation(line: 342, column: 9, scope: !1251, inlinedAt: !1728)
!1734 = !DILocation(line: 342, column: 18, scope: !1251, inlinedAt: !1728)
!1735 = !DILocation(line: 342, column: 24, scope: !1251, inlinedAt: !1728, atomGroup: 3, atomRank: 2)
!1736 = !DILocation(line: 342, column: 24, scope: !1251, inlinedAt: !1728, atomGroup: 3, atomRank: 1)
!1737 = !DILocation(line: 343, column: 23, scope: !1256, inlinedAt: !1728, atomGroup: 4, atomRank: 2)
!1738 = !DILocation(line: 343, column: 23, scope: !1256, inlinedAt: !1728, atomGroup: 4, atomRank: 1)
!1739 = !DILocation(line: 346, column: 24, scope: !1259, inlinedAt: !1728)
!1740 = !DILocation(line: 344, column: 5, scope: !1256, inlinedAt: !1728)
!1741 = !DILocation(line: 0, scope: !1241, inlinedAt: !1728)
!1742 = !DILocation(line: 346, column: 33, scope: !1259, inlinedAt: !1728)
!1743 = !DILocation(line: 346, column: 23, scope: !1259, inlinedAt: !1728)
!1744 = !DILocation(line: 346, column: 9, scope: !1259, inlinedAt: !1728)
!1745 = !DILocation(line: 348, column: 1, scope: !1241, inlinedAt: !1728, atomGroup: 10, atomRank: 1)
!1746 = !DILocation(line: 497, column: 9, scope: !1723)
!1747 = !DILocation(line: 498, column: 9, scope: !1723)
!1748 = !DILocalVariable(name: "view", scope: !1749, file: !1750, line: 3, type: !1774)
!1749 = distinct !DISubprogram(name: "mission100_publish", scope: !1750, file: !1750, line: 2, type: !356, scopeLine: 2, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1751, keyInstructions: true)
!1750 = !DIFile(filename: "port/include/mission100_publish.inc", directory: "/tmp/bt3")
!1751 = !{!1752, !1753, !1748, !1754, !1757, !1771}
!1752 = !DILocalVariable(name: "i", scope: !1749, file: !1750, line: 3, type: !13)
!1753 = !DILocalVariable(name: "index", scope: !1749, file: !1750, line: 3, type: !13)
!1754 = !DILocalVariable(name: "mission", scope: !1749, file: !1750, line: 15, type: !1755)
!1755 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1756, size: 64)
!1756 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !67)
!1757 = !DILocalVariable(name: "record", scope: !1749, file: !1750, line: 16, type: !1758)
!1758 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1759, size: 64)
!1759 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1760)
!1760 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoMissionRec", file: !7, line: 113, baseType: !1761)
!1761 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoMissionRec", file: !7, line: 104, size: 96, elements: !1762)
!1762 = !{!1763, !1764, !1765, !1766, !1767, !1768, !1770}
!1763 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1761, file: !7, line: 105, baseType: !23, size: 8)
!1764 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !1761, file: !7, line: 106, baseType: !23, size: 8, offset: 8)
!1765 = !DIDerivedType(tag: DW_TAG_member, name: "time0", scope: !1761, file: !7, line: 107, baseType: !23, size: 8, offset: 16)
!1766 = !DIDerivedType(tag: DW_TAG_member, name: "time1", scope: !1761, file: !7, line: 109, baseType: !23, size: 8, offset: 24)
!1767 = !DIDerivedType(tag: DW_TAG_member, name: "time2", scope: !1761, file: !7, line: 110, baseType: !23, size: 8, offset: 32)
!1768 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !1761, file: !7, line: 111, baseType: !1769, size: 24, offset: 40)
!1769 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 24, elements: !17)
!1770 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !1761, file: !7, line: 112, baseType: !11, size: 32, offset: 64)
!1771 = !DILocalVariable(name: "cid", scope: !1772, file: !1750, line: 20, type: !13)
!1772 = distinct !DILexicalBlock(scope: !1773, file: !1750, line: 19, column: 53)
!1773 = distinct !DILexicalBlock(scope: !1749, file: !1750, line: 19, column: 5)
!1774 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mission100View", file: !1775, line: 8, baseType: !1776)
!1775 = !DIFile(filename: "port/include/mission100_view.h", directory: "/tmp/bt3")
!1776 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1775, line: 3, size: 24928, elements: !1777)
!1777 = !{!1778, !1779, !1780, !1781, !1782, !1783, !1784, !1785, !1786, !1788, !1789, !1790, !1791, !1792, !1793, !1795, !1799, !1803, !1807}
!1778 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !1776, file: !1775, line: 4, baseType: !13, size: 32)
!1779 = !DIDerivedType(tag: DW_TAG_member, name: "speaker", scope: !1776, file: !1775, line: 5, baseType: !13, size: 32, offset: 32)
!1780 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !1776, file: !1775, line: 5, baseType: !13, size: 32, offset: 64)
!1781 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !1776, file: !1775, line: 5, baseType: !13, size: 32, offset: 96)
!1782 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1776, file: !1775, line: 5, baseType: !13, size: 32, offset: 128)
!1783 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1776, file: !1775, line: 5, baseType: !13, size: 32, offset: 160)
!1784 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !1776, file: !1775, line: 5, baseType: !13, size: 32, offset: 192)
!1785 = !DIDerivedType(tag: DW_TAG_member, name: "detail", scope: !1776, file: !1775, line: 5, baseType: !13, size: 32, offset: 224)
!1786 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !1776, file: !1775, line: 5, baseType: !1787, size: 160, offset: 256)
!1787 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 160, elements: !44)
!1788 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !1776, file: !1775, line: 5, baseType: !1787, size: 160, offset: 416)
!1789 = !DIDerivedType(tag: DW_TAG_member, name: "opponents", scope: !1776, file: !1775, line: 5, baseType: !1787, size: 160, offset: 576)
!1790 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !1776, file: !1775, line: 5, baseType: !1787, size: 160, offset: 736)
!1791 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1776, file: !1775, line: 5, baseType: !13, size: 32, offset: 896)
!1792 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !1776, file: !1775, line: 6, baseType: !13, size: 32, offset: 928)
!1793 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1776, file: !1775, line: 6, baseType: !1794, size: 96, offset: 960)
!1794 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 96, elements: !17)
!1795 = !DIDerivedType(tag: DW_TAG_member, name: "help", scope: !1776, file: !1775, line: 7, baseType: !1796, size: 14400, offset: 1056)
!1796 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 14400, elements: !1797)
!1797 = !{!1798}
!1798 = !DISubrange(count: 1800)
!1799 = !DIDerivedType(tag: DW_TAG_member, name: "names", scope: !1776, file: !1775, line: 7, baseType: !1800, size: 6400, offset: 15456)
!1800 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 6400, elements: !1801)
!1801 = !{!45, !1802}
!1802 = !DISubrange(count: 160)
!1803 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !1776, file: !1775, line: 7, baseType: !1804, size: 1536, offset: 21856)
!1804 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 1536, elements: !1805)
!1805 = !{!1806}
!1806 = !DISubrange(count: 192)
!1807 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1776, file: !1775, line: 7, baseType: !1804, size: 1536, offset: 23392)
!1808 = !DILocation(line: 0, scope: !1749, inlinedAt: !1809)
!1809 = distinct !DILocation(line: 500, column: 9, scope: !1723)
!1810 = !DILocation(line: 3, column: 18, scope: !1749, inlinedAt: !1809)
!1811 = !DILocation(line: 3, column: 33, scope: !1749, inlinedAt: !1809, atomGroup: 1, atomRank: 1)
!1812 = distinct !DIAssignID()
!1813 = !DILocation(line: 4, column: 15, scope: !1749, inlinedAt: !1809)
!1814 = !DILocation(line: 4, column: 24, scope: !1749, inlinedAt: !1809)
!1815 = !DILocation(line: 4, column: 24, scope: !1749, inlinedAt: !1809, atomGroup: 2, atomRank: 2)
!1816 = !DILocation(line: 4, column: 14, scope: !1749, inlinedAt: !1809, atomGroup: 2, atomRank: 1)
!1817 = distinct !DIAssignID()
!1818 = !DILocation(line: 4, column: 49, scope: !1749, inlinedAt: !1809)
!1819 = !DILocation(line: 4, column: 49, scope: !1749, inlinedAt: !1809, atomGroup: 3, atomRank: 2)
!1820 = !DILocation(line: 4, column: 39, scope: !1749, inlinedAt: !1809, atomGroup: 3, atomRank: 1)
!1821 = distinct !DIAssignID()
!1822 = !DILocation(line: 4, column: 77, scope: !1749, inlinedAt: !1809)
!1823 = !DILocation(line: 4, column: 68, scope: !1749, inlinedAt: !1809, atomGroup: 4, atomRank: 2)
!1824 = !DILocation(line: 4, column: 67, scope: !1749, inlinedAt: !1809, atomGroup: 4, atomRank: 1)
!1825 = distinct !DIAssignID()
!1826 = !DILocation(line: 5, column: 26, scope: !1749, inlinedAt: !1809)
!1827 = !DILocation(line: 5, column: 26, scope: !1749, inlinedAt: !1809, atomGroup: 5, atomRank: 2)
!1828 = !DILocation(line: 5, column: 16, scope: !1749, inlinedAt: !1809, atomGroup: 5, atomRank: 1)
!1829 = distinct !DIAssignID()
!1830 = !DILocation(line: 6, column: 8, scope: !1831, inlinedAt: !1809)
!1831 = distinct !DILexicalBlock(scope: !1749, file: !1750, line: 6, column: 8)
!1832 = !DILocation(line: 6, column: 24, scope: !1831, inlinedAt: !1809, atomGroup: 6, atomRank: 2)
!1833 = !DILocation(line: 6, column: 24, scope: !1831, inlinedAt: !1809, atomGroup: 6, atomRank: 1)
!1834 = !DILocation(line: 6, column: 42, scope: !1831, inlinedAt: !1809)
!1835 = !DILocation(line: 6, column: 51, scope: !1831, inlinedAt: !1809)
!1836 = !DILocation(line: 6, column: 41, scope: !1831, inlinedAt: !1809, atomGroup: 7, atomRank: 2)
!1837 = !DILocation(line: 6, column: 39, scope: !1831, inlinedAt: !1809, atomGroup: 7, atomRank: 1)
!1838 = distinct !DIAssignID()
!1839 = !DILocation(line: 6, column: 28, scope: !1831, inlinedAt: !1809)
!1840 = !DILocation(line: 7, column: 27, scope: !1841, inlinedAt: !1809, atomGroup: 8, atomRank: 2)
!1841 = distinct !DILexicalBlock(scope: !1749, file: !1750, line: 7, column: 8)
!1842 = !DILocation(line: 7, column: 31, scope: !1841, inlinedAt: !1809, atomGroup: 8, atomRank: 1)
!1843 = !DILocation(line: 10, column: 61, scope: !1844, inlinedAt: !1809)
!1844 = distinct !DILexicalBlock(scope: !1845, file: !1750, line: 8, column: 21)
!1845 = distinct !DILexicalBlock(scope: !1749, file: !1750, line: 8, column: 5)
!1846 = !DILocation(line: 8, column: 5, scope: !1749, inlinedAt: !1809, atomGroup: 147, atomRank: 1)
!1847 = !DILocation(line: 9, column: 20, scope: !1844, inlinedAt: !1809)
!1848 = !DILocation(line: 9, column: 24, scope: !1844, inlinedAt: !1809)
!1849 = !DILocation(line: 9, column: 26, scope: !1844, inlinedAt: !1809, atomGroup: 14, atomRank: 2)
!1850 = !DILocation(line: 10, column: 25, scope: !1844, inlinedAt: !1809)
!1851 = !DILocation(line: 10, column: 70, scope: !1844, inlinedAt: !1809)
!1852 = !DILocalVariable(name: "out", arg: 1, scope: !1853, file: !1854, line: 3, type: !343)
!1853 = distinct !DISubprogram(name: "mission100_line", scope: !1854, file: !1854, line: 3, type: !1855, scopeLine: 3, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1857, keyInstructions: true)
!1854 = !DIFile(filename: "port/include/ultimate_text.inc", directory: "/tmp/bt3")
!1855 = !DISubroutineType(types: !1856)
!1856 = !{null, !343, !13, !524, !13}
!1857 = !{!1852, !1858, !1859, !1860, !1861, !1862}
!1858 = !DILocalVariable(name: "capacity", arg: 2, scope: !1853, file: !1854, line: 3, type: !13)
!1859 = !DILocalVariable(name: "table", arg: 3, scope: !1853, file: !1854, line: 3, type: !524)
!1860 = !DILocalVariable(name: "line", arg: 4, scope: !1853, file: !1854, line: 3, type: !13)
!1861 = !DILocalVariable(name: "entries", scope: !1853, file: !1854, line: 4, type: !102)
!1862 = !DILocalVariable(name: "source", scope: !1853, file: !1854, line: 6, type: !103)
!1863 = !DILocation(line: 0, scope: !1853, inlinedAt: !1864)
!1864 = distinct !DILocation(line: 10, column: 9, scope: !1844, inlinedAt: !1809)
!1865 = !DILocation(line: 5, column: 9, scope: !1866, inlinedAt: !1864, atomGroup: 2, atomRank: 2)
!1866 = distinct !DILexicalBlock(scope: !1853, file: !1854, line: 5, column: 8)
!1867 = !DILocation(line: 5, column: 14, scope: !1866, inlinedAt: !1864, atomGroup: 2, atomRank: 1)
!1868 = !DILocation(line: 5, column: 39, scope: !1866, inlinedAt: !1864)
!1869 = !DILocation(line: 5, column: 44, scope: !1866, inlinedAt: !1864)
!1870 = !DILocation(line: 5, column: 54, scope: !1866, inlinedAt: !1864)
!1871 = !DILocation(line: 5, column: 42, scope: !1866, inlinedAt: !1864, atomGroup: 4, atomRank: 2)
!1872 = !DILocation(line: 5, column: 22, scope: !1866, inlinedAt: !1864, atomGroup: 4, atomRank: 1)
!1873 = !DILocation(line: 6, column: 56, scope: !1853, inlinedAt: !1864)
!1874 = !DILocation(line: 6, column: 89, scope: !1853, inlinedAt: !1864)
!1875 = !DILocation(line: 6, column: 52, scope: !1853, inlinedAt: !1864)
!1876 = !DILocation(line: 6, column: 52, scope: !1853, inlinedAt: !1864, atomGroup: 6, atomRank: 2)
!1877 = !DILocation(line: 7, column: 8, scope: !1878, inlinedAt: !1864)
!1878 = distinct !DILexicalBlock(scope: !1853, file: !1854, line: 7, column: 8)
!1879 = !DILocation(line: 7, column: 15, scope: !1878, inlinedAt: !1864, atomGroup: 7, atomRank: 2)
!1880 = !DILocation(line: 7, column: 15, scope: !1878, inlinedAt: !1864, atomGroup: 7, atomRank: 1)
!1881 = !DILocation(line: 7, column: 24, scope: !1878, inlinedAt: !1864)
!1882 = !DILocation(line: 11, column: 25, scope: !1844, inlinedAt: !1809)
!1883 = !DILocation(line: 11, column: 36, scope: !1844, inlinedAt: !1809)
!1884 = !DILocation(line: 11, column: 51, scope: !1844, inlinedAt: !1809, atomGroup: 15, atomRank: 3)
!1885 = !DILocation(line: 11, column: 25, scope: !1844, inlinedAt: !1809, atomGroup: 15, atomRank: 2)
!1886 = !DILocation(line: 11, column: 9, scope: !1844, inlinedAt: !1809)
!1887 = !DILocation(line: 11, column: 24, scope: !1844, inlinedAt: !1809, atomGroup: 15, atomRank: 1)
!1888 = !DILocation(line: 12, column: 22, scope: !1844, inlinedAt: !1809)
!1889 = !DILocation(line: 12, column: 48, scope: !1844, inlinedAt: !1809)
!1890 = !DILocation(line: 12, column: 48, scope: !1844, inlinedAt: !1809, atomGroup: 16, atomRank: 3)
!1891 = !DILocation(line: 12, column: 22, scope: !1844, inlinedAt: !1809, atomGroup: 16, atomRank: 2)
!1892 = !DILocation(line: 12, column: 9, scope: !1844, inlinedAt: !1809)
!1893 = !DILocation(line: 12, column: 21, scope: !1844, inlinedAt: !1809, atomGroup: 16, atomRank: 1)
!1894 = !DILocation(line: 8, column: 18, scope: !1845, inlinedAt: !1809, atomGroup: 17, atomRank: 2)
!1895 = !DILocation(line: 8, column: 14, scope: !1845, inlinedAt: !1809, atomGroup: 12, atomRank: 1)
!1896 = !DILocation(line: 8, column: 5, scope: !1749, inlinedAt: !1809, atomGroup: 13, atomRank: 1)
!1897 = distinct !{!1897, !1898, !1899}
!1898 = !DILocation(line: 8, column: 5, scope: !1749, inlinedAt: !1809)
!1899 = !DILocation(line: 13, column: 5, scope: !1749, inlinedAt: !1809)
!1900 = !DILocation(line: 14, column: 16, scope: !1749, inlinedAt: !1809)
!1901 = !DILocation(line: 14, column: 20, scope: !1749, inlinedAt: !1809)
!1902 = !DILocation(line: 14, column: 28, scope: !1749, inlinedAt: !1809)
!1903 = !DILocation(line: 14, column: 22, scope: !1749, inlinedAt: !1809, atomGroup: 19, atomRank: 2)
!1904 = !DILocation(line: 15, column: 40, scope: !1749, inlinedAt: !1809)
!1905 = !DILocation(line: 15, column: 31, scope: !1749, inlinedAt: !1809, atomGroup: 20, atomRank: 3)
!1906 = !DILocation(line: 15, column: 30, scope: !1749, inlinedAt: !1809, atomGroup: 20, atomRank: 2)
!1907 = !DILocation(line: 16, column: 33, scope: !1749, inlinedAt: !1809, atomGroup: 21, atomRank: 3)
!1908 = !DILocation(line: 16, column: 32, scope: !1749, inlinedAt: !1809, atomGroup: 21, atomRank: 2)
!1909 = !DILocation(line: 17, column: 58, scope: !1749, inlinedAt: !1809)
!1910 = !DILocation(line: 17, column: 49, scope: !1749, inlinedAt: !1809)
!1911 = !DILocation(line: 17, column: 78, scope: !1749, inlinedAt: !1809)
!1912 = !DILocation(line: 0, scope: !1853, inlinedAt: !1913)
!1913 = distinct !DILocation(line: 17, column: 5, scope: !1749, inlinedAt: !1809)
!1914 = !DILocation(line: 5, column: 9, scope: !1866, inlinedAt: !1913, atomGroup: 2, atomRank: 2)
!1915 = !DILocation(line: 5, column: 14, scope: !1866, inlinedAt: !1913, atomGroup: 2, atomRank: 1)
!1916 = !DILocation(line: 5, column: 39, scope: !1866, inlinedAt: !1913)
!1917 = !DILocation(line: 5, column: 44, scope: !1866, inlinedAt: !1913)
!1918 = !DILocation(line: 5, column: 54, scope: !1866, inlinedAt: !1913)
!1919 = !DILocation(line: 5, column: 42, scope: !1866, inlinedAt: !1913, atomGroup: 4, atomRank: 2)
!1920 = !DILocation(line: 5, column: 22, scope: !1866, inlinedAt: !1913, atomGroup: 4, atomRank: 1)
!1921 = !DILocation(line: 6, column: 56, scope: !1853, inlinedAt: !1913)
!1922 = !DILocation(line: 6, column: 89, scope: !1853, inlinedAt: !1913)
!1923 = !DILocation(line: 6, column: 52, scope: !1853, inlinedAt: !1913)
!1924 = !DILocation(line: 6, column: 52, scope: !1853, inlinedAt: !1913, atomGroup: 6, atomRank: 2)
!1925 = !DILocation(line: 7, column: 8, scope: !1878, inlinedAt: !1913)
!1926 = !DILocation(line: 7, column: 15, scope: !1878, inlinedAt: !1913, atomGroup: 7, atomRank: 2)
!1927 = !DILocation(line: 7, column: 15, scope: !1878, inlinedAt: !1913, atomGroup: 7, atomRank: 1)
!1928 = !DILocation(line: 7, column: 24, scope: !1878, inlinedAt: !1913)
!1929 = !DILocation(line: 18, column: 17, scope: !1930, inlinedAt: !1809)
!1930 = distinct !DILexicalBlock(scope: !1749, file: !1750, line: 18, column: 8)
!1931 = !DILocation(line: 18, column: 8, scope: !1930, inlinedAt: !1809, atomGroup: 22, atomRank: 2)
!1932 = !DILocation(line: 18, column: 8, scope: !1930, inlinedAt: !1809, atomGroup: 22, atomRank: 1)
!1933 = !DILocation(line: 18, column: 77, scope: !1930, inlinedAt: !1809)
!1934 = !DILocation(line: 18, column: 68, scope: !1930, inlinedAt: !1809)
!1935 = !DILocation(line: 0, scope: !1853, inlinedAt: !1936)
!1936 = distinct !DILocation(line: 18, column: 24, scope: !1930, inlinedAt: !1809)
!1937 = !DILocation(line: 5, column: 9, scope: !1866, inlinedAt: !1936, atomGroup: 2, atomRank: 2)
!1938 = !DILocation(line: 5, column: 14, scope: !1866, inlinedAt: !1936, atomGroup: 2, atomRank: 1)
!1939 = !DILocation(line: 5, column: 39, scope: !1866, inlinedAt: !1936)
!1940 = !DILocation(line: 5, column: 44, scope: !1866, inlinedAt: !1936)
!1941 = !DILocation(line: 5, column: 54, scope: !1866, inlinedAt: !1936)
!1942 = !DILocation(line: 5, column: 42, scope: !1866, inlinedAt: !1936, atomGroup: 4, atomRank: 2)
!1943 = !DILocation(line: 5, column: 22, scope: !1866, inlinedAt: !1936, atomGroup: 4, atomRank: 1)
!1944 = !DILocation(line: 6, column: 56, scope: !1853, inlinedAt: !1936)
!1945 = !DILocation(line: 6, column: 89, scope: !1853, inlinedAt: !1936)
!1946 = !DILocation(line: 6, column: 52, scope: !1853, inlinedAt: !1936)
!1947 = !DILocation(line: 6, column: 52, scope: !1853, inlinedAt: !1936, atomGroup: 6, atomRank: 2)
!1948 = !DILocation(line: 7, column: 8, scope: !1878, inlinedAt: !1936)
!1949 = !DILocation(line: 7, column: 15, scope: !1878, inlinedAt: !1936, atomGroup: 7, atomRank: 2)
!1950 = !DILocation(line: 7, column: 15, scope: !1878, inlinedAt: !1936, atomGroup: 7, atomRank: 1)
!1951 = !DILocation(line: 7, column: 24, scope: !1878, inlinedAt: !1936)
!1952 = !DILocation(line: 19, column: 37, scope: !1773, inlinedAt: !1809)
!1953 = !DILocation(line: 19, column: 28, scope: !1773, inlinedAt: !1809)
!1954 = !DILocation(line: 19, column: 43, scope: !1773, inlinedAt: !1809)
!1955 = !DILocation(line: 19, column: 5, scope: !1749, inlinedAt: !1809, atomGroup: 25, atomRank: 1)
!1956 = !DILocation(line: 20, column: 26, scope: !1772, inlinedAt: !1809)
!1957 = !DILocation(line: 20, column: 17, scope: !1772, inlinedAt: !1809)
!1958 = !DILocation(line: 20, column: 48, scope: !1772, inlinedAt: !1809, atomGroup: 26, atomRank: 2)
!1959 = !DILocation(line: 0, scope: !1772, inlinedAt: !1809)
!1960 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 27, atomRank: 2)
!1961 = distinct !DILexicalBlock(scope: !1772, file: !1750, line: 21, column: 12)
!1962 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 27, atomRank: 1)
!1963 = !DILocation(line: 22, column: 66, scope: !1772, inlinedAt: !1809)
!1964 = !DILocation(line: 22, column: 66, scope: !1772, inlinedAt: !1809, atomGroup: 29, atomRank: 2)
!1965 = !DILocation(line: 22, column: 28, scope: !1772, inlinedAt: !1809)
!1966 = !DILocation(line: 22, column: 9, scope: !1772, inlinedAt: !1809)
!1967 = !DILocation(line: 22, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 29, atomRank: 1)
!1968 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809)
!1969 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 31, atomRank: 2)
!1970 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 31, atomRank: 1)
!1971 = distinct !DIAssignID()
!1972 = !DILocation(line: 23, column: 9, scope: !1772, inlinedAt: !1809)
!1973 = !DILocation(line: 23, column: 37, scope: !1772, inlinedAt: !1809, atomGroup: 30, atomRank: 1)
!1974 = !DILocation(line: 19, column: 5, scope: !1749, inlinedAt: !1809, atomGroup: 149, atomRank: 1)
!1975 = !DILocation(line: 20, column: 48, scope: !1772, inlinedAt: !1809, atomGroup: 150, atomRank: 2)
!1976 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 151, atomRank: 2)
!1977 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 151, atomRank: 1)
!1978 = !DILocation(line: 22, column: 66, scope: !1772, inlinedAt: !1809, atomGroup: 152, atomRank: 2)
!1979 = !DILocation(line: 22, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 152, atomRank: 1)
!1980 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 153, atomRank: 2)
!1981 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 153, atomRank: 1)
!1982 = !DILocation(line: 23, column: 37, scope: !1772, inlinedAt: !1809, atomGroup: 154, atomRank: 1)
!1983 = !DILocation(line: 19, column: 5, scope: !1749, inlinedAt: !1809, atomGroup: 157, atomRank: 1)
!1984 = !DILocation(line: 20, column: 48, scope: !1772, inlinedAt: !1809, atomGroup: 158, atomRank: 2)
!1985 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 159, atomRank: 2)
!1986 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 159, atomRank: 1)
!1987 = !DILocation(line: 22, column: 66, scope: !1772, inlinedAt: !1809, atomGroup: 160, atomRank: 2)
!1988 = !DILocation(line: 22, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 160, atomRank: 1)
!1989 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 161, atomRank: 2)
!1990 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 161, atomRank: 1)
!1991 = !DILocation(line: 23, column: 37, scope: !1772, inlinedAt: !1809, atomGroup: 162, atomRank: 1)
!1992 = !DILocation(line: 19, column: 5, scope: !1749, inlinedAt: !1809, atomGroup: 165, atomRank: 1)
!1993 = !DILocation(line: 20, column: 48, scope: !1772, inlinedAt: !1809, atomGroup: 166, atomRank: 2)
!1994 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 167, atomRank: 2)
!1995 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 167, atomRank: 1)
!1996 = !DILocation(line: 22, column: 66, scope: !1772, inlinedAt: !1809, atomGroup: 168, atomRank: 2)
!1997 = !DILocation(line: 22, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 168, atomRank: 1)
!1998 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 169, atomRank: 2)
!1999 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 169, atomRank: 1)
!2000 = !DILocation(line: 23, column: 37, scope: !1772, inlinedAt: !1809, atomGroup: 170, atomRank: 1)
!2001 = !DILocation(line: 19, column: 5, scope: !1749, inlinedAt: !1809, atomGroup: 173, atomRank: 1)
!2002 = !DILocation(line: 20, column: 48, scope: !1772, inlinedAt: !1809, atomGroup: 174, atomRank: 2)
!2003 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 175, atomRank: 2)
!2004 = !DILocation(line: 21, column: 15, scope: !1961, inlinedAt: !1809, atomGroup: 175, atomRank: 1)
!2005 = !DILocation(line: 22, column: 66, scope: !1772, inlinedAt: !1809, atomGroup: 176, atomRank: 2)
!2006 = !DILocation(line: 22, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 176, atomRank: 1)
!2007 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 177, atomRank: 2)
!2008 = !DILocation(line: 23, column: 34, scope: !1772, inlinedAt: !1809, atomGroup: 177, atomRank: 1)
!2009 = !DILocation(line: 23, column: 37, scope: !1772, inlinedAt: !1809, atomGroup: 178, atomRank: 1)
!2010 = !DILocation(line: 19, column: 16, scope: !1773, inlinedAt: !1809, atomGroup: 180, atomRank: 1)
!2011 = !DILocation(line: 25, column: 24, scope: !1749, inlinedAt: !1809)
!2012 = !DILocation(line: 25, column: 29, scope: !1749, inlinedAt: !1809, atomGroup: 34, atomRank: 2)
!2013 = !DILocation(line: 25, column: 15, scope: !1749, inlinedAt: !1809, atomGroup: 34, atomRank: 1)
!2014 = distinct !DIAssignID()
!2015 = !DILocation(line: 26, column: 26, scope: !1749, inlinedAt: !1809)
!2016 = !DILocation(line: 26, column: 26, scope: !1749, inlinedAt: !1809, atomGroup: 35, atomRank: 3)
!2017 = !DILocation(line: 26, column: 18, scope: !1749, inlinedAt: !1809, atomGroup: 35, atomRank: 2)
!2018 = !DILocation(line: 26, column: 17, scope: !1749, inlinedAt: !1809, atomGroup: 35, atomRank: 1)
!2019 = distinct !DIAssignID()
!2020 = !DILocation(line: 26, column: 53, scope: !1749, inlinedAt: !1809)
!2021 = !DILocation(line: 26, column: 53, scope: !1749, inlinedAt: !1809, atomGroup: 36, atomRank: 3)
!2022 = !DILocation(line: 26, column: 45, scope: !1749, inlinedAt: !1809, atomGroup: 36, atomRank: 2)
!2023 = !DILocation(line: 26, column: 44, scope: !1749, inlinedAt: !1809, atomGroup: 36, atomRank: 1)
!2024 = distinct !DIAssignID()
!2025 = !DILocation(line: 26, column: 80, scope: !1749, inlinedAt: !1809)
!2026 = !DILocation(line: 26, column: 80, scope: !1749, inlinedAt: !1809, atomGroup: 37, atomRank: 3)
!2027 = !DILocation(line: 26, column: 72, scope: !1749, inlinedAt: !1809, atomGroup: 37, atomRank: 2)
!2028 = !DILocation(line: 26, column: 71, scope: !1749, inlinedAt: !1809, atomGroup: 37, atomRank: 1)
!2029 = distinct !DIAssignID()
!2030 = !DILocation(line: 28, column: 1, scope: !1749, inlinedAt: !1809)
!2031 = !DILocation(line: 502, column: 9, scope: !1723)
!2032 = !DILocation(line: 503, column: 9, scope: !1723)
!2033 = !DILocation(line: 504, column: 9, scope: !1723)
!2034 = !DILocation(line: 505, column: 9, scope: !1723)
!2035 = !DILocation(line: 506, column: 13, scope: !2036)
!2036 = distinct !DILexicalBlock(scope: !1723, file: !109, line: 506, column: 13)
!2037 = !DILocation(line: 506, column: 13, scope: !2036, atomGroup: 2, atomRank: 2)
!2038 = !DILocation(line: 506, column: 13, scope: !2036, atomGroup: 2, atomRank: 1)
!2039 = !DILocation(line: 507, column: 19, scope: !2040)
!2040 = distinct !DILexicalBlock(scope: !2041, file: !109, line: 507, column: 17)
!2041 = distinct !DILexicalBlock(scope: !2036, file: !109, line: 506, column: 35)
!2042 = !DILocation(line: 507, column: 28, scope: !2040)
!2043 = !DILocation(line: 507, column: 34, scope: !2040)
!2044 = !DILocation(line: 507, column: 34, scope: !2040, atomGroup: 3, atomRank: 2)
!2045 = !DILocation(line: 507, column: 39, scope: !2040, atomGroup: 3, atomRank: 1)
!2046 = !DILocation(line: 507, column: 61, scope: !2040)
!2047 = !DILocation(line: 507, column: 67, scope: !2040)
!2048 = !DILocation(line: 507, column: 67, scope: !2040, atomGroup: 4, atomRank: 2)
!2049 = !DILocation(line: 507, column: 39, scope: !2040, atomGroup: 4, atomRank: 1)
!2050 = !DILocation(line: 508, column: 32, scope: !2051, atomGroup: 5, atomRank: 2)
!2051 = distinct !DILexicalBlock(scope: !2040, file: !109, line: 507, column: 73)
!2052 = !DILocation(line: 508, column: 32, scope: !2051, atomGroup: 5, atomRank: 1)
!2053 = !DILocation(line: 509, column: 13, scope: !2051)
!2054 = !DILocation(line: 511, column: 13, scope: !2055)
!2055 = distinct !DILexicalBlock(scope: !1723, file: !109, line: 511, column: 13)
!2056 = !DILocation(line: 511, column: 13, scope: !2055, atomGroup: 6, atomRank: 2)
!2057 = !DILocation(line: 511, column: 13, scope: !2055, atomGroup: 6, atomRank: 1)
!2058 = !DILocation(line: 512, column: 13, scope: !2059)
!2059 = distinct !DILexicalBlock(scope: !2055, file: !109, line: 511, column: 38)
!2060 = !DILocation(line: 513, column: 13, scope: !2059)
!2061 = !DILocation(line: 514, column: 13, scope: !2059, atomGroup: 7, atomRank: 1)
!2062 = !DILocation(line: 516, column: 13, scope: !2063)
!2063 = distinct !DILexicalBlock(scope: !1723, file: !109, line: 516, column: 13)
!2064 = !DILocation(line: 516, column: 13, scope: !2063, atomGroup: 8, atomRank: 2)
!2065 = !DILocation(line: 516, column: 13, scope: !2063, atomGroup: 8, atomRank: 1)
!2066 = !DILocation(line: 519, column: 13, scope: !2067)
!2067 = distinct !DILexicalBlock(scope: !1723, file: !109, line: 519, column: 13)
!2068 = !DILocation(line: 519, column: 22, scope: !2067)
!2069 = !DILocation(line: 519, column: 28, scope: !2067)
!2070 = !DILocation(line: 519, column: 28, scope: !2067, atomGroup: 10, atomRank: 2)
!2071 = !DILocation(line: 519, column: 28, scope: !2067, atomGroup: 10, atomRank: 1)
!2072 = !DILocation(line: 520, column: 26, scope: !2073)
!2073 = distinct !DILexicalBlock(scope: !2074, file: !109, line: 520, column: 17)
!2074 = distinct !DILexicalBlock(scope: !2067, file: !109, line: 519, column: 33)
!2075 = !DILocation(line: 520, column: 32, scope: !2073, atomGroup: 11, atomRank: 2)
!2076 = !DILocation(line: 520, column: 32, scope: !2073, atomGroup: 11, atomRank: 1)
!2077 = !DILocation(line: 521, column: 17, scope: !2078)
!2078 = distinct !DILexicalBlock(scope: !2073, file: !109, line: 520, column: 38)
!2079 = !DILocation(line: 522, column: 13, scope: !2078)
!2080 = !DILocation(line: 523, column: 29, scope: !2081)
!2081 = distinct !DILexicalBlock(scope: !2067, file: !109, line: 523, column: 20)
!2082 = !DILocation(line: 523, column: 38, scope: !2081, atomGroup: 12, atomRank: 2)
!2083 = !DILocation(line: 523, column: 38, scope: !2081, atomGroup: 12, atomRank: 1)
!2084 = !DILocation(line: 524, column: 13, scope: !2085)
!2085 = distinct !DILexicalBlock(scope: !2081, file: !109, line: 523, column: 44)
!2086 = !DILocation(line: 525, column: 9, scope: !2085)
!2087 = !DILocation(line: 527, column: 9, scope: !2088)
!2088 = distinct !DILexicalBlock(scope: !1709, file: !109, line: 527, column: 9)
!2089 = !DILocation(line: 527, column: 9, scope: !2088, atomGroup: 13, atomRank: 2)
!2090 = !DILocation(line: 527, column: 9, scope: !2088, atomGroup: 13, atomRank: 1)
!2091 = !DILocation(line: 528, column: 9, scope: !2092)
!2092 = distinct !DILexicalBlock(scope: !2088, file: !109, line: 527, column: 17)
!2093 = !DILocation(line: 529, column: 5, scope: !2092)
!2094 = !DILocation(line: 531, column: 5, scope: !1709)
!2095 = !DILocation(line: 232, column: 5, scope: !943, inlinedAt: !2096)
!2096 = distinct !DILocation(line: 533, column: 5, scope: !1709)
!2097 = !DILocation(line: 0, scope: !943, inlinedAt: !2096)
!2098 = !DILocation(line: 234, column: 24, scope: !949, inlinedAt: !2096)
!2099 = !DILocation(line: 234, column: 33, scope: !949, inlinedAt: !2096)
!2100 = !DILocation(line: 234, column: 23, scope: !949, inlinedAt: !2096)
!2101 = !DILocation(line: 234, column: 9, scope: !949, inlinedAt: !2096)
!2102 = !DILocation(line: 236, column: 9, scope: !955, inlinedAt: !2096)
!2103 = !DILocation(line: 236, column: 18, scope: !955, inlinedAt: !2096)
!2104 = !DILocation(line: 236, column: 22, scope: !955, inlinedAt: !2096, atomGroup: 6, atomRank: 2)
!2105 = !DILocation(line: 236, column: 22, scope: !955, inlinedAt: !2096, atomGroup: 6, atomRank: 1)
!2106 = !DILocation(line: 237, column: 19, scope: !960, inlinedAt: !2096)
!2107 = !DILocation(line: 237, column: 9, scope: !960, inlinedAt: !2096)
!2108 = !DILocation(line: 238, column: 9, scope: !960, inlinedAt: !2096)
!2109 = !DILocation(line: 238, column: 18, scope: !960, inlinedAt: !2096)
!2110 = !DILocation(line: 238, column: 22, scope: !960, inlinedAt: !2096, atomGroup: 7, atomRank: 1)
!2111 = !DILocation(line: 240, column: 9, scope: !966, inlinedAt: !2096)
!2112 = !DILocation(line: 239, column: 5, scope: !960, inlinedAt: !2096)
!2113 = !DILocation(line: 240, column: 17, scope: !966, inlinedAt: !2096, atomGroup: 8, atomRank: 2)
!2114 = !DILocation(line: 240, column: 17, scope: !966, inlinedAt: !2096, atomGroup: 8, atomRank: 1)
!2115 = !DILocation(line: 241, column: 19, scope: !971, inlinedAt: !2096)
!2116 = !DILocation(line: 241, column: 9, scope: !971, inlinedAt: !2096)
!2117 = !DILocation(line: 242, column: 17, scope: !971, inlinedAt: !2096, atomGroup: 9, atomRank: 1)
!2118 = !DILocation(line: 243, column: 5, scope: !971, inlinedAt: !2096)
!2119 = !DILocation(line: 534, column: 5, scope: !1709)
!2120 = !DILocation(line: 536, column: 1, scope: !1709)
!2121 = !DILocation(line: 535, column: 5, scope: !1709, atomGroup: 15, atomRank: 1)
!2122 = !DISubprogram(name: "ColorFade_StartIn", scope: !94, file: !94, line: 139, type: !1704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2123 = !DISubprogram(name: "Gfx_BeginFrame", scope: !94, file: !94, line: 133, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2124 = !DISubprogram(name: "Pad_Update", scope: !2125, file: !2125, line: 145, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2125 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!2126 = !DISubprogram(name: "Snd_Update", scope: !94, file: !94, line: 131, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2127 = !DISubprogram(name: "ColorFade_Update", scope: !94, file: !94, line: 141, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2128 = !DISubprogram(name: "ColorFade_Draw", scope: !94, file: !94, line: 142, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2129 = !DISubprogram(name: "Gfx_EndFrame", scope: !94, file: !94, line: 134, type: !534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2130 = !DISubprogram(name: "Dma_Flush", scope: !94, file: !94, line: 135, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2131 = !DISubprogram(name: "File_Stub264D90", scope: !94, file: !94, line: 137, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2132 = !DISubprogram(name: "ColorFade_IsInDone", scope: !94, file: !94, line: 143, type: !926, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2133 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !94, file: !94, line: 145, type: !926, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2134 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !94, file: !94, line: 129, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2135 = !DISubprogram(name: "Voice_FadeOutStep", scope: !94, file: !94, line: 128, type: !534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2136 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !94, file: !94, line: 144, type: !926, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2137 = !DISubprogram(name: "Port_Mission100Publish", scope: !1775, file: !1775, line: 12, type: !2138, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2138 = !DISubroutineType(types: !2139)
!2139 = !{null, !2140}
!2140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2141, size: 64)
!2141 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1774)
!2142 = !DISubprogram(name: "Dma_ResetBuffers", scope: !94, file: !94, line: 136, type: !356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2143 = !DISubprogram(name: "PortA11y_Utf8", scope: !1854, file: !1854, line: 2, type: !2144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2144 = !DISubroutineType(types: !2145)
!2145 = !{!13, !343, !13, !103}

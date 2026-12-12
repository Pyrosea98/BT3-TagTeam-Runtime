; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.BtlActAttackRec = type { i8, i8, [2 x i8], i8, i8, i16, float, i8, [2 x i8], [2 x i8], i8, i8, i8, i16, [2 x i8] }

@__const.BtlAct_SetFormRandom.forms = private unnamed_addr constant [6 x [2 x i32]] [[2 x i32] [i32 1, i32 0], [2 x i32] [i32 13, i32 2], [2 x i32] [i32 25, i32 1], [2 x i32] [i32 29, i32 1], [2 x i32] [i32 24, i32 0], [2 x i32] [i32 89, i32 0]], align 16
@gBtlActHandlers = external local_unnamed_addr global [316 x i32], align 16
@gBtlChars = external local_unnamed_addr global i32, align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlAct_Request(ptr noundef writeonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !244 {
    #dbg_value(ptr %0, !251, !DIExpression(), !253)
    #dbg_value(i32 %1, !252, !DIExpression(), !253)
  %3 = icmp eq i32 %1, -1, !dbg !254
  br i1 %3, label %6, label %4, !dbg !256

4:                                                ; preds = %2
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !257
  store i32 %1, ptr %5, align 4, !dbg !259
  br label %6, !dbg !260

6:                                                ; preds = %4, %2
  ret void, !dbg !261
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable
define dso_local void @BtlAct_SetQueue(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !262 {
    #dbg_value(ptr %0, !266, !DIExpression(), !270)
    #dbg_value(i32 %1, !267, !DIExpression(), !270)
    #dbg_value(i32 %2, !268, !DIExpression(), !270)
  %4 = icmp ult i32 %1, 4, !dbg !271
  %5 = icmp ne i32 %2, -1
  %6 = and i1 %4, %5, !dbg !273
  br i1 %6, label %7, label %21, !dbg !273

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2388, !dbg !274
  %9 = zext nneg i32 %1 to i64, !dbg !276
  %10 = getelementptr inbounds nuw i32, ptr %8, i64 %9, !dbg !276
  store i32 %2, ptr %10, align 4, !dbg !277
    #dbg_value(i32 %1, !269, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !270)
  %11 = icmp samesign ult i32 %1, 3, !dbg !278
  br i1 %11, label %12, label %21, !dbg !280

12:                                               ; preds = %7
  %13 = sub nuw nsw i32 3, %1, !dbg !281
  br label %14, !dbg !281

14:                                               ; preds = %14, %12
  %15 = phi i64 [ %17, %14 ], [ %9, %12 ]
  %16 = phi i32 [ %19, %14 ], [ 0, %12 ]
    #dbg_value(i64 %15, !269, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !270)
  %17 = add nuw nsw i64 %15, 1, !dbg !282
    #dbg_value(i64 %17, !269, !DIExpression(), !270)
  %18 = getelementptr inbounds nuw i32, ptr %8, i64 %17, !dbg !283
  store i32 -1, ptr %18, align 4, !dbg !285
    #dbg_value(i64 %17, !269, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !270)
  %19 = add i32 %16, 1, !dbg !286
  %20 = icmp eq i32 %19, %13, !dbg !286
  br i1 %20, label %21, label %14, !dbg !286, !llvm.loop !287

21:                                               ; preds = %14, %7, %3
  ret void, !dbg !289
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlAct_ClearQueue(ptr noundef writeonly captures(none) initializes((2388, 2404)) %0) local_unnamed_addr #0 !dbg !290 {
    #dbg_value(ptr %0, !294, !DIExpression(), !296)
    #dbg_value(i32 0, !295, !DIExpression(), !296)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2388
    #dbg_value(i32 0, !295, !DIExpression(), !296)
    #dbg_value(i64 0, !295, !DIExpression(), !296)
  store i32 -1, ptr %2, align 4, !dbg !297
    #dbg_value(i64 1, !295, !DIExpression(), !296)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2392, !dbg !300
  store i32 -1, ptr %3, align 4, !dbg !301
    #dbg_value(i64 2, !295, !DIExpression(), !296)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2396, !dbg !300
  store i32 -1, ptr %4, align 4, !dbg !302
    #dbg_value(i64 3, !295, !DIExpression(), !296)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2400, !dbg !300
  store i32 -1, ptr %5, align 4, !dbg !303
    #dbg_value(i64 4, !295, !DIExpression(), !296)
  ret void, !dbg !304
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @BtlAct_HasQueued(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !305 {
    #dbg_value(ptr %0, !309, !DIExpression(), !310)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2388, !dbg !311
  %3 = load i32, ptr %2, align 4, !dbg !312
  %4 = icmp ne i32 %3, -1, !dbg !313
  %5 = zext i1 %4 to i32, !dbg !314
  ret i32 %5, !dbg !315
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlAct_GetCurrent(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !316 {
    #dbg_value(ptr %0, !318, !DIExpression(), !319)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !320
  %3 = load i32, ptr %2, align 4, !dbg !321
  ret i32 %3, !dbg !322
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlAct_GetRequested(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !323 {
    #dbg_value(ptr %0, !325, !DIExpression(), !326)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !327
  %3 = load i32, ptr %2, align 4, !dbg !328
  ret i32 %3, !dbg !329
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlAct_GetPrev(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !330 {
    #dbg_value(ptr %0, !332, !DIExpression(), !333)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !334
  %3 = load i32, ptr %2, align 4, !dbg !335
  ret i32 %3, !dbg !336
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlAct_GetQueued(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !337 {
    #dbg_value(ptr %0, !339, !DIExpression(), !340)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2388, !dbg !341
  %3 = load i32, ptr %2, align 4, !dbg !342
  ret i32 %3, !dbg !343
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlAct_PopQueue(ptr noundef captures(none) initializes((2388, 2392)) %0) local_unnamed_addr #4 !dbg !344 {
    #dbg_value(ptr %0, !346, !DIExpression(), !348)
    #dbg_value(i32 0, !347, !DIExpression(), !348)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2388
    #dbg_value(i32 0, !347, !DIExpression(), !348)
    #dbg_value(i64 0, !347, !DIExpression(), !348)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2392, !dbg !349
  %4 = load i32, ptr %3, align 4, !dbg !352
  store i32 %4, ptr %2, align 4, !dbg !353
    #dbg_value(i64 1, !347, !DIExpression(), !348)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2396, !dbg !349
  %6 = load i32, ptr %5, align 4, !dbg !354
  store i32 %6, ptr %3, align 4, !dbg !355
    #dbg_value(i64 2, !347, !DIExpression(), !348)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2400, !dbg !349
  %8 = load i32, ptr %7, align 4, !dbg !356
  store i32 %8, ptr %5, align 4, !dbg !357
    #dbg_value(i64 3, !347, !DIExpression(), !348)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 2400, !dbg !358
  store i32 -1, ptr %9, align 4, !dbg !359
  ret void, !dbg !360
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @BtlAct_IsTechniqueId(i32 noundef %0) local_unnamed_addr #5 !dbg !361 {
    #dbg_value(i32 %0, !365, !DIExpression(), !366)
  %2 = add i32 %0, -261, !dbg !367
  %3 = icmp ult i32 %2, 46, !dbg !367
  %4 = zext i1 %3 to i32, !dbg !367
  ret i32 %4, !dbg !369
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 -1, 5) i32 @BtlAct_GetIdClass(ptr noundef readnone captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !370 {
    #dbg_value(ptr %0, !374, !DIExpression(), !376)
    #dbg_value(i32 %1, !375, !DIExpression(), !376)
  %3 = icmp eq i32 %1, 261, !dbg !377
  br i1 %3, label %17, label %4, !dbg !379

4:                                                ; preds = %2
  %5 = add nsw i32 %1, -253, !dbg !380
  %6 = icmp ult i32 %5, 6, !dbg !382
  br i1 %6, label %7, label %9, !dbg !383

7:                                                ; preds = %4
  %8 = and i32 %5, 1, !dbg !384
  br label %17, !dbg !386

9:                                                ; preds = %4
  %10 = add nsw i32 %1, -262, !dbg !387
  %11 = icmp ult i32 %10, 54, !dbg !389
  br i1 %11, label %12, label %17, !dbg !390

12:                                               ; preds = %9
  %13 = trunc nuw nsw i32 %10 to i8, !dbg !391
  %14 = urem i8 %13, 3, !dbg !391
  %15 = add nuw nsw i8 %14, 2, !dbg !393
  %16 = zext nneg i8 %15 to i32, !dbg !393
  br label %17, !dbg !394

17:                                               ; preds = %9, %2, %12, %7
  %18 = phi i32 [ 4, %2 ], [ %8, %7 ], [ %16, %12 ], [ -1, %9 ], !dbg !376
  ret i32 %18, !dbg !395
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -1, 5) i32 @BtlAct_GetCurrentClass(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !396 {
    #dbg_value(ptr %0, !398, !DIExpression(), !402)
    #dbg_value(ptr %0, !318, !DIExpression(), !403)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !405
  %3 = load i32, ptr %2, align 4, !dbg !406
    #dbg_value(i32 %3, !399, !DIExpression(), !407)
    #dbg_value(ptr %0, !401, !DIExpression(), !407)
    #dbg_value(ptr %0, !374, !DIExpression(), !408)
    #dbg_value(i32 %3, !375, !DIExpression(), !408)
  %4 = icmp eq i32 %3, 261, !dbg !410
  br i1 %4, label %18, label %5, !dbg !411

5:                                                ; preds = %1
  %6 = add nsw i32 %3, -253, !dbg !412
  %7 = icmp ult i32 %6, 6, !dbg !413
  br i1 %7, label %8, label %10, !dbg !414

8:                                                ; preds = %5
  %9 = and i32 %6, 1, !dbg !415
  br label %18, !dbg !416

10:                                               ; preds = %5
  %11 = add nsw i32 %3, -262, !dbg !417
  %12 = icmp ult i32 %11, 54, !dbg !418
  br i1 %12, label %13, label %18, !dbg !419

13:                                               ; preds = %10
  %14 = trunc nuw nsw i32 %11 to i8, !dbg !420
  %15 = urem i8 %14, 3, !dbg !420
  %16 = add nuw nsw i8 %15, 2, !dbg !421
  %17 = zext nneg i8 %16 to i32, !dbg !421
  br label %18, !dbg !422

18:                                               ; preds = %1, %8, %10, %13
  %19 = phi i32 [ 4, %1 ], [ %9, %8 ], [ %17, %13 ], [ -1, %10 ], !dbg !408
  ret i32 %19, !dbg !423
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 -1, 5) i32 @BtlAct_GetPrevClass(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !424 {
    #dbg_value(ptr %0, !426, !DIExpression(), !430)
    #dbg_value(ptr %0, !332, !DIExpression(), !431)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !433
  %3 = load i32, ptr %2, align 4, !dbg !434
    #dbg_value(i32 %3, !427, !DIExpression(), !435)
    #dbg_value(ptr %0, !429, !DIExpression(), !435)
    #dbg_value(ptr %0, !374, !DIExpression(), !436)
    #dbg_value(i32 %3, !375, !DIExpression(), !436)
  %4 = icmp eq i32 %3, 261, !dbg !438
  br i1 %4, label %18, label %5, !dbg !439

5:                                                ; preds = %1
  %6 = add nsw i32 %3, -253, !dbg !440
  %7 = icmp ult i32 %6, 6, !dbg !441
  br i1 %7, label %8, label %10, !dbg !442

8:                                                ; preds = %5
  %9 = and i32 %6, 1, !dbg !443
  br label %18, !dbg !444

10:                                               ; preds = %5
  %11 = add nsw i32 %3, -262, !dbg !445
  %12 = icmp ult i32 %11, 54, !dbg !446
  br i1 %12, label %13, label %18, !dbg !447

13:                                               ; preds = %10
  %14 = trunc nuw nsw i32 %11 to i8, !dbg !448
  %15 = urem i8 %14, 3, !dbg !448
  %16 = add nuw nsw i8 %15, 2, !dbg !449
  %17 = zext nneg i8 %16 to i32, !dbg !449
  br label %18, !dbg !450

18:                                               ; preds = %1, %8, %10, %13
  %19 = phi i32 [ 4, %1 ], [ %9, %8 ], [ %17, %13 ], [ -1, %10 ], !dbg !436
  ret i32 %19, !dbg !451
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 5) i32 @BtlAct_GetMotionLevel(ptr noundef readnone captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !452 {
    #dbg_value(ptr %0, !454, !DIExpression(), !456)
    #dbg_value(i32 %1, !455, !DIExpression(), !456)
  %3 = add nsw i32 %1, -284, !dbg !457
  %4 = icmp ult i32 %3, 5, !dbg !459
  br i1 %4, label %21, label %5, !dbg !460

5:                                                ; preds = %2
  %6 = add nsw i32 %1, -318, !dbg !461
  %7 = icmp ult i32 %6, 5, !dbg !463
  br i1 %7, label %21, label %8, !dbg !464

8:                                                ; preds = %5
  %9 = add nsw i32 %1, -352, !dbg !465
  %10 = icmp ult i32 %9, 5, !dbg !467
  br i1 %10, label %21, label %11, !dbg !468

11:                                               ; preds = %8
  %12 = add nsw i32 %1, -289, !dbg !469
  %13 = icmp ult i32 %12, 5, !dbg !471
  br i1 %13, label %21, label %14, !dbg !472

14:                                               ; preds = %11
  %15 = add nsw i32 %1, -323, !dbg !473
  %16 = icmp ult i32 %15, 5, !dbg !475
  br i1 %16, label %21, label %17, !dbg !476

17:                                               ; preds = %14
  %18 = add nsw i32 %1, -357, !dbg !477
  %19 = icmp ult i32 %18, 5, !dbg !479
  %20 = select i1 %19, i32 %18, i32 0, !dbg !456
  br label %21, !dbg !456

21:                                               ; preds = %17, %14, %11, %8, %5, %2
  %22 = phi i32 [ %15, %14 ], [ %3, %2 ], [ %6, %5 ], [ %9, %8 ], [ %12, %11 ], [ %20, %17 ], !dbg !456
  ret i32 %22, !dbg !480
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_GetGroundY(ptr noundef %0) local_unnamed_addr #6 !dbg !481 {
    #dbg_value(ptr %0, !485, !DIExpression(), !486)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !487
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 180, !dbg !488
  %4 = load float, ptr %3, align 4, !dbg !489
  ret float %4, !dbg !490
}

; Function Attrs: noimplicitfloat
declare !dbg !491 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_GetHeight(ptr noundef %0) local_unnamed_addr #6 !dbg !516 {
    #dbg_value(ptr %0, !518, !DIExpression(), !520)
    #dbg_value(ptr %0, !485, !DIExpression(), !521)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !523
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 180, !dbg !524
  %4 = load float, ptr %3, align 4, !dbg !525
    #dbg_value(float %4, !519, !DIExpression(), !520)
  %5 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !526
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !527
  %7 = load float, ptr %6, align 4, !dbg !527
  %8 = fsub float %4, %7, !dbg !528
  ret float %8, !dbg !529
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_GetHeightRatio(ptr noundef %0) local_unnamed_addr #6 !dbg !530 {
    #dbg_value(ptr %0, !532, !DIExpression(), !540)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !541
  %3 = load i32, ptr %2, align 4, !dbg !541
  %4 = tail call float @BtlCharApi_GetHeight(i32 noundef %3) #11, !dbg !542
    #dbg_value(float %4, !533, !DIExpression(), !540)
  %5 = tail call float @BtlStage_GetTop() #11, !dbg !543
  %6 = fmul float %4, 5.000000e-01, !dbg !544
    #dbg_value(float poison, !534, !DIExpression(), !540)
  %7 = tail call float @BtlStage_GetBottom() #11, !dbg !545
  %8 = fadd float %6, %7, !dbg !546
    #dbg_value(float %8, !535, !DIExpression(), !540)
    #dbg_value(ptr %0, !485, !DIExpression(), !547)
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !549
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 180, !dbg !550
  %11 = load float, ptr %10, align 4, !dbg !551
    #dbg_value(float %11, !536, !DIExpression(), !540)
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !552
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !553
    #dbg_value(ptr addrspace(271) %13, !537, !DIExpression(), !540)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !554
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !555
    #dbg_value(float %15, !539, !DIExpression(), !540)
  %16 = fcmp olt float %8, %11, !dbg !556
  %17 = select i1 %16, float %8, float %11, !dbg !558
  %18 = fadd float %5, %6, !dbg !559
    #dbg_value(float %18, !534, !DIExpression(), !540)
    #dbg_value(float %17, !536, !DIExpression(), !540)
  %19 = fsub float %17, %15, !dbg !560
  %20 = fsub float %17, %18, !dbg !561
  %21 = fdiv float %19, %20, !dbg !562
  ret float %21, !dbg !563
}

; Function Attrs: noimplicitfloat
declare !dbg !564 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !567 dso_local float @BtlStage_GetTop() local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !570 dso_local float @BtlStage_GetBottom() local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_GetFramesToGround(ptr noundef %0) local_unnamed_addr #6 !dbg !571 {
    #dbg_value(ptr %0, !573, !DIExpression(), !576)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #11, !dbg !577
  %3 = icmp eq i32 %2, 0, !dbg !579
  br i1 %3, label %4, label %20, !dbg !580

4:                                                ; preds = %1
  %5 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !581
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 68, !dbg !582
  %7 = load float, ptr %6, align 4, !dbg !583
    #dbg_value(float %7, !574, !DIExpression(), !576)
  %8 = fcmp olt float %7, 0x3F50624DC0000000, !dbg !584
  br i1 %8, label %20, label %9, !dbg !586

9:                                                ; preds = %4
    #dbg_value(ptr %0, !518, !DIExpression(), !587)
    #dbg_value(ptr %0, !485, !DIExpression(), !589)
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !591
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 180, !dbg !592
  %12 = load float, ptr %11, align 4, !dbg !593
    #dbg_value(float %12, !519, !DIExpression(), !587)
  %13 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !594
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !595
  %15 = load float, ptr %14, align 4, !dbg !595
  %16 = fsub float %12, %15, !dbg !596
    #dbg_value(float %16, !575, !DIExpression(), !576)
  %17 = fcmp olt float %16, 0.000000e+00, !dbg !597
  br i1 %17, label %20, label %18, !dbg !599

18:                                               ; preds = %9
  %19 = fdiv float %16, %7, !dbg !600
  br label %20, !dbg !601

20:                                               ; preds = %9, %4, %1, %18
  %21 = phi float [ %19, %18 ], [ 0.000000e+00, %1 ], [ 1.000000e+06, %4 ], [ 0.000000e+00, %9 ], !dbg !576
  ret float %21, !dbg !602
}

; Function Attrs: noimplicitfloat
declare !dbg !603 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_GetRotYRelCam(ptr noundef %0) local_unnamed_addr #6 !dbg !604 {
    #dbg_value(ptr %0, !606, !DIExpression(), !607)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !608
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !609
  %4 = load float, ptr %3, align 4, !dbg !609
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !610
  %6 = load float, ptr %5, align 4, !dbg !610
  %7 = fsub float %4, %6, !dbg !611
  %8 = tail call float @BtlUtil_WrapAngle(float noundef %7) #11, !dbg !612
  ret float %8, !dbg !613
}

; Function Attrs: noimplicitfloat
declare !dbg !614 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_GetFacingRelCam(ptr noundef %0) local_unnamed_addr #6 !dbg !617 {
    #dbg_value(ptr %0, !619, !DIExpression(), !620)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !621
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 148, !dbg !622
  %4 = load float, ptr %3, align 4, !dbg !622
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !623
  %6 = load float, ptr %5, align 4, !dbg !623
  %7 = fsub float %4, %6, !dbg !624
  %8 = tail call float @BtlUtil_WrapAngle(float noundef %7) #11, !dbg !625
  ret float %8, !dbg !626
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_GetVelDirRelCam(ptr noundef %0) local_unnamed_addr #6 !dbg !627 {
    #dbg_value(ptr %0, !629, !DIExpression(), !631)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !632
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !633
    #dbg_value(ptr addrspace(271) %3, !630, !DIExpression(), !631)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !634
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !635
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 136, !dbg !636
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !636
  %8 = tail call float @Port_atan2f(float noundef %5, float noundef %7) #11, !dbg !637
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !638
  %10 = load float, ptr %9, align 4, !dbg !638
  %11 = fsub float %8, %10, !dbg !639
  %12 = tail call float @BtlUtil_WrapAngle(float noundef %11) #11, !dbg !640
  ret float %12, !dbg !641
}

; Function Attrs: noimplicitfloat
declare !dbg !642 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_ScaleSpeedByApproach(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #6 !dbg !645 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !662
    #dbg_assign(i1 poison, !652, !DIExpression(), !662, ptr %4, !DIExpression(), !663)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !664
    #dbg_assign(i1 poison, !653, !DIExpression(), !664, ptr %5, !DIExpression(), !663)
    #dbg_value(ptr %0, !649, !DIExpression(), !663)
    #dbg_value(float %1, !650, !DIExpression(), !663)
    #dbg_value(float %2, !651, !DIExpression(), !663)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !665
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !666
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #11, !dbg !667
  %7 = icmp eq i32 %6, 0, !dbg !669
  br i1 %7, label %27, label %8, !dbg !670

8:                                                ; preds = %3
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %4) #11, !dbg !671
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !672
  store float 0.000000e+00, ptr %9, align 4, !dbg !673, !DIAssignID !674
    #dbg_assign(float 0.000000e+00, !652, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !674, ptr %9, !DIExpression(), !663)
  %10 = call float @Vec3_Length(ptr noundef nonnull %4) #11, !dbg !675
    #dbg_value(float %10, !654, !DIExpression(), !663)
  %11 = fcmp olt float %10, 0x3F847AE140000000, !dbg !676
  %12 = select i1 %11, float 0x3F847AE140000000, float %10, !dbg !678
    #dbg_value(float %12, !654, !DIExpression(), !663)
  %13 = fcmp olt float %12, %2, !dbg !679
  br i1 %13, label %14, label %27, !dbg !680

14:                                               ; preds = %8
  %15 = call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !681
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 128, !dbg !682
    #dbg_value(ptr %16, !656, !DIExpression(), !683)
    #dbg_value(ptr %5, !661, !DIExpression(), !683)
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %16) #11, !dbg !684
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !685
  store float 0.000000e+00, ptr %17, align 4, !dbg !686, !DIAssignID !687
    #dbg_assign(float 0.000000e+00, !653, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !687, ptr %17, !DIExpression(), !663)
  %18 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %4) #11, !dbg !688
  %19 = fdiv float %18, %12, !dbg !689
  %20 = call float @llvm.fabs.f32(float %19), !dbg !690
    #dbg_value(float %20, !655, !DIExpression(), !663)
  %21 = fmul float %1, %20, !dbg !691
  %22 = fsub float 1.000000e+00, %20, !dbg !692
  %23 = fmul float %1, %22, !dbg !693
  %24 = fdiv float %12, %2, !dbg !694
  %25 = fmul float %24, %23, !dbg !695
  %26 = fadd float %21, %25, !dbg !696
    #dbg_value(float %26, !650, !DIExpression(), !663)
  br label %27, !dbg !697

27:                                               ; preds = %8, %14, %3
  %28 = phi float [ %1, %3 ], [ %26, %14 ], [ %1, %8 ], !dbg !663
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !698
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !698
  ret float %28, !dbg !699
}

; Function Attrs: noimplicitfloat
declare !dbg !700 dso_local void @BtlOpp_GetDelta(ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !703 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !706 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !709 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #8

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAct_ScaleSpeedByDist(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #6 !dbg !712 {
    #dbg_value(ptr %0, !716, !DIExpression(), !723)
    #dbg_value(float %1, !717, !DIExpression(), !723)
    #dbg_value(float %2, !718, !DIExpression(), !723)
    #dbg_value(float %3, !719, !DIExpression(), !723)
  %5 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #11, !dbg !724
  %6 = icmp eq i32 %5, 0, !dbg !726
  br i1 %6, label %17, label %7, !dbg !727

7:                                                ; preds = %4
  %8 = fmul float %1, %3, !dbg !728
    #dbg_value(float %8, !721, !DIExpression(), !723)
  %9 = tail call float @BtlOpp_GetDistanceXZ(ptr noundef %0) #11, !dbg !729
  %10 = fmul float %2, %9, !dbg !730
    #dbg_value(float %10, !720, !DIExpression(), !723)
    #dbg_value(float 1.000000e+00, !722, !DIExpression(), !723)
  %11 = fcmp olt float %10, %8, !dbg !731
  %12 = fcmp ogt float %8, 0x3F847AE140000000
  %13 = and i1 %12, %11, !dbg !733
  %14 = fdiv float %10, %8, !dbg !733
  %15 = select i1 %13, float %14, float 1.000000e+00, !dbg !733
    #dbg_value(float %15, !722, !DIExpression(), !723)
  %16 = fmul float %1, %15, !dbg !734
  br label %17, !dbg !735

17:                                               ; preds = %4, %7
  %18 = phi float [ %16, %7 ], [ %1, %4 ], !dbg !723
  ret float %18, !dbg !736
}

; Function Attrs: noimplicitfloat
declare !dbg !737 dso_local float @BtlOpp_GetDistanceXZ(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #6 !dbg !738 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !751
    #dbg_assign(i1 poison, !746, !DIExpression(), !751, ptr %5, !DIExpression(), !752)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !753
    #dbg_assign(i1 poison, !747, !DIExpression(), !753, ptr %6, !DIExpression(), !752)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !754
    #dbg_assign(i1 poison, !748, !DIExpression(), !754, ptr %7, !DIExpression(), !752)
    #dbg_value(ptr %0, !742, !DIExpression(), !752)
    #dbg_value(i32 %1, !743, !DIExpression(), !752)
    #dbg_value(i32 %2, !744, !DIExpression(), !752)
    #dbg_value(i32 %3, !745, !DIExpression(), !752)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !755
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !756
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !757
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #11, !dbg !758
  %9 = icmp eq i32 %8, 0, !dbg !760
  br i1 %9, label %10, label %12, !dbg !761

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2412, !dbg !762
  store float 0.000000e+00, ptr %11, align 4, !dbg !764
  br label %42, !dbg !765

12:                                               ; preds = %4
  %13 = icmp eq i32 %3, 0, !dbg !766
  br i1 %13, label %14, label %17, !dbg !768

14:                                               ; preds = %12
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 2412
  %16 = load float, ptr %15, align 4, !dbg !769
  br label %31, !dbg !768

17:                                               ; preds = %12
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !770
  %19 = load i32, ptr %18, align 4, !dbg !770
  call void @BtlCharApi_GetNodePos(i32 noundef %19, i32 noundef 17, ptr noundef nonnull %5) #11, !dbg !772
  call void @BtlOpp_GetNodePos(ptr noundef %0, i32 noundef 17, ptr noundef nonnull %6) #11, !dbg !773
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef nonnull %5) #11, !dbg !774
  %20 = call float @Vec3_Length(ptr noundef nonnull %7) #11, !dbg !775
    #dbg_value(float %20, !749, !DIExpression(), !752)
  %21 = fcmp ogt float %20, 0x3F1A36E2E0000000, !dbg !776
  br i1 %21, label %22, label %24, !dbg !778

22:                                               ; preds = %17
  %23 = fdiv float 1.000000e+00, %20, !dbg !779
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %7, float noundef %23) #11, !dbg !781
  br label %24, !dbg !782

24:                                               ; preds = %22, %17
  %25 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !783
  %26 = load float, ptr %25, align 4, !dbg !783
  %27 = call float @BtlUtil_ClampF(float noundef %26, float noundef -1.000000e+00, float noundef 1.000000e+00) #11, !dbg !784
  store float %27, ptr %25, align 4, !dbg !785, !DIAssignID !786
    #dbg_assign(float %27, !748, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !786, ptr %25, !DIExpression(), !752)
  %28 = call float @Mathf_Asin(float noundef %27) #11, !dbg !787
  %29 = fneg float %28, !dbg !788
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 2412, !dbg !789
  store float %29, ptr %30, align 4, !dbg !790
  br label %31, !dbg !791

31:                                               ; preds = %14, %24
  %32 = phi float [ %16, %14 ], [ %29, %24 ], !dbg !769
  %33 = fdiv float %32, 0x3FE921FB40000000, !dbg !792
    #dbg_value(float %33, !750, !DIExpression(), !752)
  %34 = fcmp olt float %33, -1.000000e+00, !dbg !793
  %35 = select i1 %34, float -1.000000e+00, float %33, !dbg !795
    #dbg_value(float %35, !750, !DIExpression(), !752)
  %36 = fcmp ogt float %35, 1.000000e+00, !dbg !796
  %37 = select i1 %36, float 1.000000e+00, float %35, !dbg !798
    #dbg_value(float %37, !750, !DIExpression(), !752)
  %38 = fcmp olt float %37, 0.000000e+00, !dbg !799
  br i1 %38, label %39, label %41, !dbg !801

39:                                               ; preds = %31
  %40 = fneg float %37, !dbg !802
  call void @BtlAnim_SetUnkC8C(ptr noundef nonnull %0, float noundef %40) #11, !dbg !804
  call void @BtlAnim_PlaySub(ptr noundef nonnull %0, i32 noundef %2) #11, !dbg !805
  br label %42, !dbg !806

41:                                               ; preds = %31
  call void @BtlAnim_SetUnkC8C(ptr noundef nonnull %0, float noundef %37) #11, !dbg !807
  call void @BtlAnim_PlaySub(ptr noundef nonnull %0, i32 noundef %1) #11, !dbg !809
  br label %42

42:                                               ; preds = %39, %41, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !810
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !810
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !810
  ret void, !dbg !811
}

; Function Attrs: noimplicitfloat
declare !dbg !812 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !815 dso_local void @BtlOpp_GetNodePos(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !818 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !821 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !824 dso_local float @BtlUtil_ClampF(float noundef, float noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !827 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !828 dso_local void @BtlAnim_SetUnkC8C(ptr noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !831 dso_local void @BtlAnim_PlaySub(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_IsAirMotion(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !832 {
    #dbg_value(ptr %0, !834, !DIExpression(), !836)
    #dbg_value(i32 %1, !835, !DIExpression(), !836)
  %3 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 53) #11, !dbg !837
  %4 = icmp eq i32 %3, 0, !dbg !839
  br i1 %4, label %5, label %22, !dbg !840

5:                                                ; preds = %2
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 54) #11, !dbg !841
  %7 = icmp eq i32 %6, 0, !dbg !843
  br i1 %7, label %8, label %22, !dbg !844

8:                                                ; preds = %5
  %9 = icmp eq i32 %1, 0, !dbg !845
  br i1 %9, label %17, label %10, !dbg !847

10:                                               ; preds = %8
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !848
  %12 = load i32, ptr %11, align 4, !dbg !848
  %13 = icmp eq i32 %12, 1, !dbg !849
  br i1 %13, label %17, label %14, !dbg !850

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !851
  %16 = load i32, ptr %15, align 4, !dbg !853
  br label %22, !dbg !854

17:                                               ; preds = %10, %8
  %18 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #11, !dbg !855
  %19 = tail call i32 @BtlAnim_GetFlags(i32 noundef %18) #11, !dbg !857
  %20 = lshr i32 %19, 15, !dbg !836
  %21 = and i32 %20, 1, !dbg !836
  br label %22, !dbg !836

22:                                               ; preds = %17, %5, %2, %14
  %23 = phi i32 [ 0, %5 ], [ 1, %2 ], [ %16, %14 ], [ %21, %17 ], !dbg !836
  ret i32 %23, !dbg !858
}

; Function Attrs: noimplicitfloat
declare !dbg !859 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !862 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_PrepareSwitch(ptr noundef %0) local_unnamed_addr #6 !dbg !863 {
    #dbg_value(ptr %0, !865, !DIExpression(), !866)
  %2 = tail call i32 @BtlMember_GetSwitchTarget(ptr noundef %0) #11, !dbg !867
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3288, !dbg !868
  store i32 %2, ptr %3, align 4, !dbg !869
  %4 = tail call ptr @BtlMember_Get(ptr noundef %0, i32 noundef %2) #11, !dbg !870
  %5 = load i32, ptr %4, align 4, !dbg !871
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3292, !dbg !872
  store i32 %5, ptr %6, align 4, !dbg !873
  %7 = load i32, ptr %3, align 4, !dbg !874
  %8 = tail call ptr @BtlMember_Get(ptr noundef %0, i32 noundef %7) #11, !dbg !875
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !876
  %10 = load i32, ptr %9, align 4, !dbg !877
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3296, !dbg !878
  store i32 %10, ptr %11, align 4, !dbg !879
  %12 = load i32, ptr %3, align 4, !dbg !880
  %13 = tail call ptr @BtlMember_GetGauge(ptr noundef %0, i32 noundef %12) #11, !dbg !881
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !882
  %15 = load i32, ptr %14, align 4, !dbg !883
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3300, !dbg !884
  store i32 %15, ptr %16, align 4, !dbg !885
  %17 = load i32, ptr %3, align 4, !dbg !886
  %18 = tail call ptr @BtlMember_GetGauge(ptr noundef %0, i32 noundef %17) #11, !dbg !888
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 48, !dbg !889
  %20 = load i32, ptr %19, align 4, !dbg !889
  %21 = icmp eq i32 %20, 0, !dbg !890
  br i1 %21, label %22, label %24, !dbg !891

22:                                               ; preds = %1
  %23 = load i32, ptr %6, align 4, !dbg !892
  br label %24

24:                                               ; preds = %1, %22
  %25 = phi i32 [ %23, %22 ], [ 86, %1 ], !dbg !894
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3304, !dbg !894
  store i32 %25, ptr %26, align 4, !dbg !894
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 3308, !dbg !894
  store i32 %25, ptr %27, align 4, !dbg !894
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 3312, !dbg !894
  store i32 %25, ptr %28, align 4, !dbg !894
  ret void, !dbg !895
}

; Function Attrs: noimplicitfloat
declare !dbg !896 dso_local i32 @BtlMember_GetSwitchTarget(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !897 dso_local ptr @BtlMember_Get(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !926 dso_local ptr @BtlMember_GetGauge(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_PushAngle(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #6 !dbg !930 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !944
    #dbg_assign(i1 poison, !938, !DIExpression(), !944, ptr %5, !DIExpression(), !945)
    #dbg_value(ptr %0, !934, !DIExpression(), !945)
    #dbg_value(float %1, !935, !DIExpression(), !945)
    #dbg_value(float %2, !936, !DIExpression(), !945)
    #dbg_value(float %3, !937, !DIExpression(), !945)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !946
  %6 = tail call float @Mathf_Sin(float noundef %1) #11, !dbg !947
  %7 = fmul float %2, %6, !dbg !948
  store float %7, ptr %5, align 4, !dbg !949, !DIAssignID !950
    #dbg_assign(float %7, !938, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !950, ptr %5, !DIExpression(), !945)
  %8 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !951
  store float 0.000000e+00, ptr %8, align 4, !dbg !952, !DIAssignID !953
    #dbg_assign(float 0.000000e+00, !938, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !953, ptr %8, !DIExpression(), !945)
  %9 = tail call float @Mathf_Cos(float noundef %1) #11, !dbg !954
  %10 = fmul float %2, %9, !dbg !955
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !956
  store float %10, ptr %11, align 4, !dbg !957, !DIAssignID !958
    #dbg_assign(float %10, !938, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !958, ptr %11, !DIExpression(), !945)
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !959
  store float 0.000000e+00, ptr %12, align 4, !dbg !960, !DIAssignID !961
    #dbg_assign(float 0.000000e+00, !938, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !961, ptr %12, !DIExpression(), !945)
    #dbg_value(float %3, !939, !DIExpression(), !962)
    #dbg_value(ptr %5, !941, !DIExpression(), !962)
  %13 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #11, !dbg !963
    #dbg_value(ptr %13, !942, !DIExpression(), !962)
  call void @BtlObj_AddPush(ptr noundef %13, ptr noundef nonnull %5, float noundef %3) #11, !dbg !964
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !965
  ret void, !dbg !966
}

; Function Attrs: noimplicitfloat
declare !dbg !967 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !968 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !969 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !972 dso_local void @BtlObj_AddPush(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_PushDir(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #6 !dbg !975 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !991
    #dbg_assign(i1 poison, !983, !DIExpression(), !991, ptr %5, !DIExpression(), !992)
    #dbg_value(ptr %0, !979, !DIExpression(), !992)
    #dbg_value(ptr %1, !980, !DIExpression(), !992)
    #dbg_value(float %2, !981, !DIExpression(), !992)
    #dbg_value(float %3, !982, !DIExpression(), !992)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !993
  %6 = tail call float @Vec3_Length(ptr noundef %1) #11, !dbg !994
    #dbg_value(float %6, !984, !DIExpression(), !992)
  %7 = fcmp olt float %6, 0x3F1A36E2E0000000, !dbg !995
  br i1 %7, label %11, label %8, !dbg !996

8:                                                ; preds = %4
  %9 = fdiv float 1.000000e+00, %6, !dbg !997
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef %1, float noundef %9) #11, !dbg !998
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %2) #11, !dbg !999
    #dbg_value(float %3, !985, !DIExpression(), !1000)
    #dbg_value(ptr %5, !989, !DIExpression(), !1000)
  %10 = call ptr @BtlChar_GetObj(ptr noundef %0) #11, !dbg !1001
    #dbg_value(ptr %10, !990, !DIExpression(), !1000)
  call void @BtlObj_AddPush(ptr noundef %10, ptr noundef nonnull %5, float noundef %3) #11, !dbg !1002
  br label %11, !dbg !1003

11:                                               ; preds = %8, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1004
  ret void, !dbg !1005
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SetObjUnk(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #6 !dbg !1006 {
    #dbg_value(ptr %0, !1010, !DIExpression(), !1017)
    #dbg_value(float %1, !1011, !DIExpression(), !1017)
    #dbg_value(float %2, !1012, !DIExpression(), !1017)
    #dbg_value(float %2, !1013, !DIExpression(), !1018)
    #dbg_value(float %1, !1015, !DIExpression(), !1018)
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #11, !dbg !1019
    #dbg_value(ptr %4, !1016, !DIExpression(), !1018)
  tail call void @BtlObj_AddSway(ptr noundef %4, float noundef %1, float noundef %2) #11, !dbg !1020
  ret void, !dbg !1021
}

; Function Attrs: noimplicitfloat
declare !dbg !1022 dso_local void @BtlObj_AddSway(ptr noundef, float noundef, float noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @BtlAct_IsAttackId(i32 noundef %0) local_unnamed_addr #5 !dbg !1025 {
    #dbg_value(i32 %0, !1027, !DIExpression(), !1028)
  %2 = add nsw i32 %0, -112, !dbg !1029
  %3 = icmp ult i32 %2, 62, !dbg !1030
  %4 = zext i1 %3 to i32, !dbg !1031
  ret i32 %4, !dbg !1032
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAct_TestAttackSkill(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !1033 {
    #dbg_value(ptr %0, !1035, !DIExpression(), !1038)
    #dbg_value(i32 %1, !1036, !DIExpression(), !1038)
    #dbg_value(i32 %1, !1039, !DIExpression(), !1066)
  %3 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1068
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !1069
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1069
  %6 = getelementptr inbounds %struct.BtlActAttackRec, ptr addrspace(271) %5, i32 %1, !dbg !1070
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1071
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 19, !dbg !1072
  %9 = load i8, ptr %8, align 1, !dbg !1073
  %10 = sext i8 %9 to i32, !dbg !1074
    #dbg_value(i32 %10, !1037, !DIExpression(), !1038)
  %11 = icmp sgt i8 %9, -1, !dbg !1075
  br i1 %11, label %12, label %26, !dbg !1077

12:                                               ; preds = %2
  %13 = icmp samesign ugt i8 %9, 31, !dbg !1078
  br i1 %13, label %14, label %20, !dbg !1081

14:                                               ; preds = %12
  %15 = add nsw i32 %10, -32, !dbg !1082
    #dbg_value(ptr %0, !1085, !DIExpression(), !1089)
    #dbg_value(i32 %15, !1088, !DIExpression(), !1089)
  %16 = tail call i32 @BtlParam_GetFlags3(ptr noundef %0) #11, !dbg !1091
  %17 = shl nuw i32 1, %15, !dbg !1092
  %18 = and i32 %16, %17, !dbg !1093
  %19 = icmp eq i32 %18, 0, !dbg !1094
  br i1 %19, label %25, label %26, !dbg !1095

20:                                               ; preds = %12
    #dbg_value(ptr %0, !1096, !DIExpression(), !1100)
    #dbg_value(i32 %10, !1099, !DIExpression(), !1100)
  %21 = tail call i32 @BtlParam_GetFlags2(ptr noundef %0) #11, !dbg !1103
  %22 = shl nuw i32 1, %10, !dbg !1104
  %23 = and i32 %21, %22, !dbg !1105
  %24 = icmp eq i32 %23, 0, !dbg !1106
  br i1 %24, label %25, label %26, !dbg !1107

25:                                               ; preds = %20, %14
  br label %26, !dbg !1108

26:                                               ; preds = %2, %20, %14, %25
  %27 = phi i32 [ 1, %20 ], [ 0, %25 ], [ 1, %14 ], [ 1, %2 ], !dbg !1038
  ret i32 %27, !dbg !1109
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_PrepareAttack(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !1110 {
    #dbg_value(ptr %0, !1112, !DIExpression(), !1118)
    #dbg_value(i32 %1, !1113, !DIExpression(), !1118)
    #dbg_value(i32 %1, !1027, !DIExpression(), !1119)
  %3 = add nsw i32 %1, -112, !dbg !1122
  %4 = icmp ugt i32 %3, 61, !dbg !1123
  br i1 %4, label %149, label %5, !dbg !1124

5:                                                ; preds = %2
    #dbg_value(i32 %3, !1039, !DIExpression(), !1125)
  %6 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1128
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 44, !dbg !1129
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !1129
  %9 = getelementptr inbounds nuw %struct.BtlActAttackRec, ptr addrspace(271) %8, i32 %3, !dbg !1130
    #dbg_value(ptr addrspace(271) %9, !1114, !DIExpression(), !1118)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1131
  %11 = load i8, ptr addrspace(271) %10, align 4, !dbg !1131
  %12 = icmp sgt i8 %11, 1, !dbg !1133
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 6, !dbg !1134
  %14 = load i16, ptr addrspace(271) %13, align 2, !dbg !1134
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 3360, !dbg !1134
  store i16 %14, ptr %15, align 4, !dbg !1134
  %16 = add i16 %14, 2, !dbg !1135
  %17 = select i1 %12, i16 %16, i16 -1, !dbg !1135
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3362, !dbg !1134
  store i16 %17, ptr %18, align 2, !dbg !1134
  %19 = load i8, ptr addrspace(271) %10, align 4, !dbg !1136
  %20 = sext i8 %19 to i32, !dbg !1137
  %21 = tail call i32 @BtlUtil_Max(i32 noundef %20, i32 noundef 1) #11, !dbg !1138
  %22 = trunc i32 %21 to i8, !dbg !1139
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 3356, !dbg !1140
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 3364, !dbg !1141
  store i8 %22, ptr %24, align 4, !dbg !1142
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !1143
  %26 = load i16, ptr addrspace(271) %25, align 4, !dbg !1144
  %27 = zext i16 %26 to i32, !dbg !1145
  store i32 %27, ptr %23, align 4, !dbg !1146
  %28 = load i8, ptr addrspace(271) %9, align 4, !dbg !1147
  %29 = uitofp i8 %28 to float, !dbg !1148
  %30 = fmul float %29, 1.000000e+01, !dbg !1149
  %31 = fmul float %30, 0x3F82F684A0000000, !dbg !1150
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3384, !dbg !1151
  store float %31, ptr %32, align 4, !dbg !1152
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1, !dbg !1153
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !1154
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 3365, !dbg !1155
  store i8 %34, ptr %35, align 1, !dbg !1156
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1157
  %37 = load i8, ptr addrspace(271) %36, align 4, !dbg !1157
  %38 = icmp sgt i8 %37, 0, !dbg !1159
  %39 = sext i8 %37 to i32, !dbg !1160
  %40 = uitofp nneg i32 %39 to float, !dbg !1160
  %41 = fmul float %40, 0x3FB9999980000000, !dbg !1160
  %42 = select i1 %38, float %41, float 1.000000e+00, !dbg !1160
    #dbg_value(float %42, !1117, !DIExpression(), !1118)
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 3372, !dbg !1161
  store float %42, ptr %43, align 4, !dbg !1162
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1163
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !1164
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 3376, !dbg !1165
  store float %45, ptr %46, align 4, !dbg !1166
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 3380, !dbg !1167
  store float 0.000000e+00, ptr %47, align 4, !dbg !1168
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 3388, !dbg !1169
  store i32 0, ptr %48, align 4, !dbg !1170
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 18, !dbg !1171
  %50 = load i8, ptr addrspace(271) %49, align 2, !dbg !1171
  %51 = icmp slt i8 %50, 0, !dbg !1173
  br i1 %51, label %52, label %55, !dbg !1174

52:                                               ; preds = %5
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 17, !dbg !1175
  %54 = load i8, ptr addrspace(271) %53, align 1, !dbg !1177
  br label %72, !dbg !1178

55:                                               ; preds = %5
  %56 = load i16, ptr addrspace(271) %25, align 4, !dbg !1179
  %57 = and i16 %56, 32, !dbg !1182
  %58 = icmp eq i16 %57, 0, !dbg !1183
  br i1 %58, label %66, label %59, !dbg !1184

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 1192, !dbg !1185
  %61 = load float, ptr %60, align 4, !dbg !1185
  %62 = fcmp olt float %61, 0.000000e+00, !dbg !1188
  br i1 %62, label %63, label %72, !dbg !1189

63:                                               ; preds = %59
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 17, !dbg !1190
  %65 = load i8, ptr addrspace(271) %64, align 1, !dbg !1192
  br label %72, !dbg !1193

66:                                               ; preds = %55
  %67 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #11, !dbg !1194
  %68 = icmp eq i32 %67, 0, !dbg !1196
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 17, !dbg !1197
  %70 = select i1 %68, ptr addrspace(271) %49, ptr addrspace(271) %69, !dbg !1197
  %71 = load i8, ptr addrspace(271) %70, align 1, !dbg !1198
  br label %72

72:                                               ; preds = %59, %66, %63, %52
  %73 = phi i8 [ %71, %66 ], [ %54, %52 ], [ %65, %63 ], [ %50, %59 ]
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 3366, !dbg !1199
  store i8 %73, ptr %74, align 2, !dbg !1199
  %75 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 6) #11, !dbg !1200
  %76 = icmp eq i32 %75, 0, !dbg !1202
  br i1 %76, label %139, label %77, !dbg !1203

77:                                               ; preds = %72
  %78 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef nonnull %0) #11, !dbg !1204
  %79 = icmp eq i32 %78, 0, !dbg !1205
  br i1 %79, label %80, label %139, !dbg !1206

80:                                               ; preds = %77
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 15
    #dbg_value(i32 0, !1116, !DIExpression(), !1118)
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 3367
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 13
    #dbg_value(i64 0, !1116, !DIExpression(), !1118)
  %84 = load i8, ptr addrspace(271) %81, align 1, !dbg !1207
  %85 = sext i8 %84 to i32, !dbg !1207
    #dbg_value(ptr %0, !1035, !DIExpression(), !1212)
    #dbg_value(i32 %85, !1036, !DIExpression(), !1212)
    #dbg_value(i32 %85, !1039, !DIExpression(), !1214)
  %86 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1216
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 44, !dbg !1217
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !1217
  %89 = getelementptr inbounds %struct.BtlActAttackRec, ptr addrspace(271) %88, i32 %85, !dbg !1218
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1219
  %91 = getelementptr inbounds nuw i8, ptr %90, i64 19, !dbg !1220
  %92 = load i8, ptr %91, align 1, !dbg !1221
  %93 = sext i8 %92 to i32, !dbg !1222
    #dbg_value(i32 %93, !1037, !DIExpression(), !1212)
  %94 = icmp sgt i8 %92, -1, !dbg !1223
  br i1 %94, label %95, label %109, !dbg !1224

95:                                               ; preds = %80
  %96 = icmp samesign ugt i8 %92, 31, !dbg !1225
  br i1 %96, label %97, label %103, !dbg !1226

97:                                               ; preds = %95
  %98 = add nsw i32 %93, -32, !dbg !1227
    #dbg_value(ptr %0, !1085, !DIExpression(), !1228)
    #dbg_value(i32 %98, !1088, !DIExpression(), !1228)
  %99 = tail call i32 @BtlParam_GetFlags3(ptr noundef nonnull %0) #11, !dbg !1230
  %100 = shl nuw i32 1, %98, !dbg !1231
  %101 = and i32 %99, %100, !dbg !1232
  %102 = icmp eq i32 %101, 0, !dbg !1233
  br i1 %102, label %108, label %109, !dbg !1234

103:                                              ; preds = %95
    #dbg_value(ptr %0, !1096, !DIExpression(), !1235)
    #dbg_value(i32 %93, !1099, !DIExpression(), !1235)
  %104 = tail call i32 @BtlParam_GetFlags2(ptr noundef nonnull %0) #11, !dbg !1237
  %105 = shl nuw i32 1, %93, !dbg !1238
  %106 = and i32 %104, %105, !dbg !1239
  %107 = icmp eq i32 %106, 0, !dbg !1240
  br i1 %107, label %108, label %109, !dbg !1241

108:                                              ; preds = %103, %97
  br label %109

109:                                              ; preds = %80, %97, %103, %108
  %110 = phi ptr addrspace(271) [ %83, %108 ], [ %81, %103 ], [ %81, %97 ], [ %81, %80 ]
  %111 = load i8, ptr addrspace(271) %110, align 1, !dbg !1242
  store i8 %111, ptr %82, align 1, !dbg !1242
    #dbg_value(i64 1, !1116, !DIExpression(), !1118)
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !1207
  %113 = load i8, ptr addrspace(271) %112, align 1, !dbg !1207
  %114 = sext i8 %113 to i32, !dbg !1207
    #dbg_value(ptr %0, !1035, !DIExpression(), !1212)
    #dbg_value(i32 %114, !1036, !DIExpression(), !1212)
    #dbg_value(i32 %114, !1039, !DIExpression(), !1214)
  %115 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1216
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 44, !dbg !1217
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !1217
  %118 = getelementptr inbounds %struct.BtlActAttackRec, ptr addrspace(271) %117, i32 %114, !dbg !1243
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !1244
  %120 = getelementptr inbounds nuw i8, ptr %119, i64 19, !dbg !1220
  %121 = load i8, ptr %120, align 1, !dbg !1245
  %122 = sext i8 %121 to i32, !dbg !1246
    #dbg_value(i32 %122, !1037, !DIExpression(), !1212)
  %123 = icmp sgt i8 %121, -1, !dbg !1247
  br i1 %123, label %124, label %144, !dbg !1248

124:                                              ; preds = %109
  %125 = icmp samesign ugt i8 %121, 31, !dbg !1249
  br i1 %125, label %131, label %126, !dbg !1250

126:                                              ; preds = %124
    #dbg_value(ptr %0, !1096, !DIExpression(), !1235)
    #dbg_value(i32 %122, !1099, !DIExpression(), !1235)
  %127 = tail call i32 @BtlParam_GetFlags2(ptr noundef nonnull %0) #11, !dbg !1237
  %128 = shl nuw i32 1, %122, !dbg !1238
  %129 = and i32 %127, %128, !dbg !1251
  %130 = icmp eq i32 %129, 0, !dbg !1252
  br i1 %130, label %137, label %144, !dbg !1253

131:                                              ; preds = %124
  %132 = add nsw i32 %122, -32, !dbg !1227
    #dbg_value(ptr %0, !1085, !DIExpression(), !1228)
    #dbg_value(i32 %132, !1088, !DIExpression(), !1228)
  %133 = tail call i32 @BtlParam_GetFlags3(ptr noundef nonnull %0) #11, !dbg !1230
  %134 = shl nuw i32 1, %132, !dbg !1231
  %135 = and i32 %133, %134, !dbg !1254
  %136 = icmp eq i32 %135, 0, !dbg !1255
  br i1 %136, label %137, label %144, !dbg !1256

137:                                              ; preds = %131, %126
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 14, !dbg !1257
  br label %144

139:                                              ; preds = %77, %72
    #dbg_value(i32 0, !1116, !DIExpression(), !1118)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 13
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 3367
    #dbg_value(i64 0, !1116, !DIExpression(), !1118)
  %142 = load i8, ptr addrspace(271) %140, align 1, !dbg !1259
  store i8 %142, ptr %141, align 1, !dbg !1263
    #dbg_value(i64 1, !1116, !DIExpression(), !1118)
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 14, !dbg !1264
    #dbg_value(i64 2, !1116, !DIExpression(), !1118)
  br label %144

144:                                              ; preds = %109, %126, %131, %137, %139
  %145 = phi ptr addrspace(271) [ %143, %139 ], [ %138, %137 ], [ %112, %131 ], [ %112, %126 ], [ %112, %109 ]
  %146 = load i8, ptr addrspace(271) %145, align 1, !dbg !1265
  %147 = getelementptr inbounds nuw i8, ptr %0, i64 3368, !dbg !1265
  store i8 %146, ptr %147, align 1, !dbg !1265
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 3472, !dbg !1265
  store i32 %1, ptr %148, align 4, !dbg !1265
  br label %149, !dbg !1266

149:                                              ; preds = %144, %2
  ret void, !dbg !1266
}

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local i32 @BtlUtil_Max(i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1270 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1271 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #7

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlAct_ResetAttack(ptr noundef writeonly captures(none) initializes((3356, 3369), (3372, 3392)) %0) local_unnamed_addr #0 !dbg !1272 {
    #dbg_value(ptr %0, !1274, !DIExpression(), !1276)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3356, !dbg !1277
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3360, !dbg !1278
  store i16 -1, ptr %3, align 4, !dbg !1279
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 3362, !dbg !1280
  store i16 -1, ptr %4, align 2, !dbg !1281
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 3364, !dbg !1282
  store i8 0, ptr %5, align 4, !dbg !1283
  store i32 0, ptr %2, align 4, !dbg !1284
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3384, !dbg !1285
  store float 0.000000e+00, ptr %6, align 4, !dbg !1286
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3365, !dbg !1287
  store i8 0, ptr %7, align 1, !dbg !1288
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3372, !dbg !1289
  store float 1.000000e+00, ptr %8, align 4, !dbg !1290
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3376, !dbg !1291
  store float 1.000000e+00, ptr %9, align 4, !dbg !1292
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3380, !dbg !1293
  store float 1.500000e+01, ptr %10, align 4, !dbg !1294
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3388, !dbg !1295
  store i32 0, ptr %11, align 4, !dbg !1296
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 3366, !dbg !1297
  store i8 -1, ptr %12, align 2, !dbg !1298
    #dbg_value(i32 0, !1275, !DIExpression(), !1276)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3367
    #dbg_value(i32 0, !1275, !DIExpression(), !1276)
    #dbg_value(i64 0, !1275, !DIExpression(), !1276)
  store i8 -1, ptr %13, align 1, !dbg !1299
    #dbg_value(i64 1, !1275, !DIExpression(), !1276)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 3368, !dbg !1302
  store i8 -1, ptr %14, align 4, !dbg !1303
    #dbg_value(i64 2, !1275, !DIExpression(), !1276)
  ret void, !dbg !1304
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlAct_LatchAttack(ptr noundef captures(none) %0) local_unnamed_addr #4 !dbg !1305 {
    #dbg_value(ptr %0, !1307, !DIExpression(), !1308)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3320, !dbg !1309
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3356, !dbg !1310
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %2, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false), !dbg !1311
  ret void, !dbg !1312
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAct_TestPoweredSkill(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !1313 {
    #dbg_value(ptr %0, !1317, !DIExpression(), !1319)
    #dbg_value(i32 %1, !1318, !DIExpression(), !1319)
  %3 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 6) #11, !dbg !1320
  %4 = icmp eq i32 %3, 0, !dbg !1322
  br i1 %4, label %10, label %5, !dbg !1323

5:                                                ; preds = %2
  %6 = tail call i32 @BtlParam_GetFlags3(ptr noundef %0) #11, !dbg !1324
  %7 = and i32 %6, %1, !dbg !1326
  %8 = icmp ne i32 %7, 0, !dbg !1327
  %9 = zext i1 %8 to i32, !dbg !1328
  br label %10, !dbg !1329

10:                                               ; preds = %2, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %2 ], !dbg !1319
  ret i32 %11, !dbg !1330
}

; Function Attrs: noimplicitfloat
declare !dbg !1331 dso_local i32 @BtlParam_GetFlags3(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SetFormCurrent(ptr noundef initializes((4812, 4816)) %0) local_unnamed_addr #6 !dbg !1334 {
    #dbg_value(ptr %0, !1336, !DIExpression(), !1337)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4812, !dbg !1338
  store i32 -1, ptr %2, align 4, !dbg !1339
  %3 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #11, !dbg !1340
  %4 = load i32, ptr %3, align 4, !dbg !1341
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !1342
  store i32 %4, ptr %5, align 4, !dbg !1343
  %6 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #11, !dbg !1344
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1345
  %8 = load i32, ptr %7, align 4, !dbg !1346
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !1347
  store i32 %8, ptr %9, align 4, !dbg !1348
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !1349
  store i32 1, ptr %10, align 4, !dbg !1350
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !1351
  store i32 0, ptr %11, align 4, !dbg !1352
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4828, !dbg !1353
  store i32 0, ptr %12, align 4, !dbg !1354
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4848, !dbg !1355
  store i32 -1, ptr %13, align 4, !dbg !1356
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4856, !dbg !1357
  store i32 -1, ptr %14, align 4, !dbg !1358
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4852, !dbg !1359
  store i32 0, ptr %15, align 4, !dbg !1360
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !1361
  store i32 -1, ptr %16, align 4, !dbg !1362
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !1363
  store i32 -1, ptr %17, align 4, !dbg !1364
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !1365
  store i32 -1, ptr %18, align 4, !dbg !1366
  ret void, !dbg !1367
}

; Function Attrs: noimplicitfloat
declare !dbg !1368 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_SetFormRandom(ptr noundef %0) local_unnamed_addr #6 !dbg !1371 {
    #dbg_assign(i1 poison, !1374, !DIExpression(), !1379, ptr @__const.BtlAct_SetFormRandom.forms, !DIExpression(), !1380)
    #dbg_value(ptr %0, !1373, !DIExpression(), !1380)
  %2 = tail call i32 @Port_BodyChangeForm(ptr noundef %0) #11, !dbg !1381
  %3 = icmp eq i32 %2, 0, !dbg !1384
  br i1 %3, label %4, label %23, !dbg !1385

4:                                                ; preds = %1
    #dbg_assign(i1 poison, !1374, !DIExpression(), !1386, ptr @__const.BtlAct_SetFormRandom.forms, !DIExpression(), !1380)
  %5 = tail call i32 @BtlChar_FrameMod(i32 noundef 6) #11, !dbg !1387
    #dbg_value(i32 %5, !1378, !DIExpression(), !1380)
  %6 = sext i32 %5 to i64, !dbg !1388
  %7 = getelementptr inbounds [2 x i32], ptr @__const.BtlAct_SetFormRandom.forms, i64 %6, !dbg !1388
  %8 = load i32, ptr %7, align 8, !dbg !1389
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4812, !dbg !1390
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4816, !dbg !1391
  store i32 %8, ptr %10, align 4, !dbg !1392
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1393
  %12 = load i32, ptr %11, align 4, !dbg !1394
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4820, !dbg !1395
  store i32 %12, ptr %13, align 4, !dbg !1396
  store i32 -1, ptr %9, align 4, !dbg !1397
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4824, !dbg !1398
  store i32 0, ptr %14, align 4, !dbg !1399
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4828, !dbg !1400
  store i32 0, ptr %15, align 4, !dbg !1401
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4848, !dbg !1402
  store i32 -1, ptr %16, align 4, !dbg !1403
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4856, !dbg !1404
  store i32 -1, ptr %17, align 4, !dbg !1405
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 4852, !dbg !1406
  store i32 0, ptr %18, align 4, !dbg !1407
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4832, !dbg !1408
  store i32 0, ptr %19, align 4, !dbg !1409
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 4836, !dbg !1410
  store i32 -1, ptr %20, align 4, !dbg !1411
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4840, !dbg !1412
  store i32 -1, ptr %21, align 4, !dbg !1413
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 4844, !dbg !1414
  store i32 -1, ptr %22, align 4, !dbg !1415
  br label %23, !dbg !1416

23:                                               ; preds = %1, %4
  ret void, !dbg !1417
}

; Function Attrs: noimplicitfloat
declare !dbg !1418 dso_local i32 @Port_BodyChangeForm(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_CountAndMarkOpponent(ptr noundef %0) local_unnamed_addr #6 !dbg !1421 {
    #dbg_value(ptr %0, !1423, !DIExpression(), !1424)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3664, !dbg !1425
  %3 = load i32, ptr %2, align 4, !dbg !1426
  %4 = add nsw i32 %3, 1, !dbg !1427
  store i32 %4, ptr %2, align 4, !dbg !1428
  %5 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %0) #11, !dbg !1429
  %6 = tail call ptr @BtlChar_Get(i32 noundef %5) #11, !dbg !1430
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 3404, !dbg !1431
  store i32 1, ptr %7, align 4, !dbg !1432
  ret void, !dbg !1433
}

; Function Attrs: noimplicitfloat
declare !dbg !1434 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1437 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_EndFlag98(ptr noundef %0) local_unnamed_addr #6 !dbg !1438 {
    #dbg_value(ptr %0, !1440, !DIExpression(), !1443)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 152) #11, !dbg !1444
  %3 = icmp eq i32 %2, 0, !dbg !1446
  br i1 %3, label %6, label %4, !dbg !1447

4:                                                ; preds = %1
  %5 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #11, !dbg !1448
    #dbg_value(ptr addrspace(271) poison, !1441, !DIExpression(), !1443)
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 152) #11, !dbg !1450
  tail call void @BtlObj_SetColorMode(ptr noundef %5, i32 noundef 2, i32 noundef 0) #11, !dbg !1451
  tail call void @BtlStat_EndKind4(ptr noundef %0) #11, !dbg !1452
  br label %6, !dbg !1453

6:                                                ; preds = %4, %1
  ret void, !dbg !1454
}

; Function Attrs: noimplicitfloat
declare !dbg !1455 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1456 dso_local void @BtlObj_SetColorMode(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1459 dso_local void @BtlStat_EndKind4(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_ApplyFlag94(ptr noundef %0) local_unnamed_addr #6 !dbg !1460 {
    #dbg_value(ptr %0, !1462, !DIExpression(), !1463)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 148) #11, !dbg !1464
  %3 = icmp eq i32 %2, 0, !dbg !1466
  br i1 %3, label %9, label %4, !dbg !1467

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !1468
  %6 = load float, ptr %5, align 4, !dbg !1468
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !1470
  %8 = load float, ptr %7, align 4, !dbg !1470
  tail call void @BtlMove_SetHeading(ptr noundef %0, float noundef %6, float noundef %8) #11, !dbg !1471
  br label %9, !dbg !1472

9:                                                ; preds = %4, %1
  ret void, !dbg !1473
}

; Function Attrs: noimplicitfloat
declare !dbg !1474 dso_local void @BtlMove_SetHeading(ptr noundef, float noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_CheckForced(ptr noundef %0) local_unnamed_addr #6 !dbg !1475 {
    #dbg_value(ptr %0, !1477, !DIExpression(), !1513)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !1514
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1515
    #dbg_value(ptr addrspace(271) %3, !1478, !DIExpression(), !1513)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1516
  %5 = icmp eq i32 %4, 4, !dbg !1519
  br i1 %5, label %13, label %6, !dbg !1520

6:                                                ; preds = %1
  %7 = load i32, ptr %0, align 4, !dbg !1521
  %8 = tail call i32 @Port_StorySceneActorShown(i32 noundef %7) #11, !dbg !1522
  %9 = icmp eq i32 %8, 0, !dbg !1523
  br i1 %9, label %13, label %10, !dbg !1524

10:                                               ; preds = %6
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 250) #11, !dbg !1525
  %12 = icmp eq i32 %11, 0, !dbg !1526
  br i1 %12, label %13, label %199, !dbg !1527

13:                                               ; preds = %10, %6, %1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2416, !dbg !1528
  %15 = load i32, ptr %14, align 4, !dbg !1528
  %16 = icmp eq i32 %15, 0, !dbg !1530
  br i1 %16, label %17, label %202, !dbg !1531

17:                                               ; preds = %13
  %18 = load i32, ptr addrspace(271) %3, align 4, !dbg !1532
  %19 = icmp eq i32 %18, 0, !dbg !1534
  br i1 %19, label %20, label %22, !dbg !1535

20:                                               ; preds = %17
    #dbg_value(ptr %0, !251, !DIExpression(), !1536)
    #dbg_value(i32 11, !252, !DIExpression(), !1536)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1539
  store i32 11, ptr %21, align 4, !dbg !1540
  br label %22, !dbg !1541

22:                                               ; preds = %20, %17
  %23 = tail call i32 @BtlChar_IsFree(ptr noundef nonnull %0) #11, !dbg !1542
  %24 = icmp eq i32 %23, 0, !dbg !1543
  br i1 %24, label %52, label %25, !dbg !1544

25:                                               ; preds = %22
  %26 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 116) #11, !dbg !1545
  %27 = icmp eq i32 %26, 0, !dbg !1547
  br i1 %27, label %30, label %28, !dbg !1548

28:                                               ; preds = %25
    #dbg_value(ptr %0, !251, !DIExpression(), !1549)
    #dbg_value(i32 33, !252, !DIExpression(), !1549)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1552
  store i32 33, ptr %29, align 4, !dbg !1553
  br label %30, !dbg !1554

30:                                               ; preds = %28, %25
  %31 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 117) #11, !dbg !1555
  %32 = icmp eq i32 %31, 0, !dbg !1557
  br i1 %32, label %35, label %33, !dbg !1558

33:                                               ; preds = %30
    #dbg_value(ptr %0, !251, !DIExpression(), !1559)
    #dbg_value(i32 34, !252, !DIExpression(), !1559)
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1562
  store i32 34, ptr %34, align 4, !dbg !1563
  br label %35, !dbg !1564

35:                                               ; preds = %33, %30
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 118) #11, !dbg !1565
  %37 = icmp eq i32 %36, 0, !dbg !1567
  br i1 %37, label %40, label %38, !dbg !1568

38:                                               ; preds = %35
    #dbg_value(ptr %0, !251, !DIExpression(), !1569)
    #dbg_value(i32 32, !252, !DIExpression(), !1569)
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1572
  store i32 32, ptr %39, align 4, !dbg !1573
  br label %40, !dbg !1574

40:                                               ; preds = %38, %35
  %41 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 119) #11, !dbg !1575
  %42 = icmp eq i32 %41, 0, !dbg !1576
  br i1 %42, label %52, label %43, !dbg !1577

43:                                               ; preds = %40
  %44 = tail call i32 @BtlChar_IsStage4Or27() #11, !dbg !1578
  %45 = icmp eq i32 %44, 0, !dbg !1578
  %46 = select i1 %45, i32 121, i32 122, !dbg !1579
    #dbg_value(i32 %46, !1480, !DIExpression(), !1580)
    #dbg_value(ptr %0, !1486, !DIExpression(), !1580)
  tail call void @BtlDecide_QueueAttack(ptr noundef nonnull %0, i32 noundef %46) #11, !dbg !1581
    #dbg_value(ptr %0, !339, !DIExpression(), !1582)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 2388, !dbg !1584
  %48 = load i32, ptr %47, align 4, !dbg !1585
    #dbg_value(i32 %48, !1487, !DIExpression(), !1586)
    #dbg_value(ptr %0, !1489, !DIExpression(), !1586)
    #dbg_value(ptr %0, !251, !DIExpression(), !1587)
    #dbg_value(i32 %48, !252, !DIExpression(), !1587)
  %49 = icmp eq i32 %48, -1, !dbg !1589
  br i1 %49, label %52, label %50, !dbg !1590

50:                                               ; preds = %43
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1591
  store i32 %48, ptr %51, align 4, !dbg !1592
  br label %52, !dbg !1593

52:                                               ; preds = %50, %43, %40, %22
  %53 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 124) #11, !dbg !1594
  %54 = icmp eq i32 %53, 0, !dbg !1595
  br i1 %54, label %62, label %55, !dbg !1596

55:                                               ; preds = %52
  %56 = tail call i32 @BtlAct_GetEvasionAttack(ptr noundef nonnull %0) #11, !dbg !1597
    #dbg_value(i32 %56, !1490, !DIExpression(), !1598)
    #dbg_value(ptr %0, !1494, !DIExpression(), !1598)
  tail call void @BtlDecide_QueueAttack(ptr noundef nonnull %0, i32 noundef %56) #11, !dbg !1599
    #dbg_value(ptr %0, !339, !DIExpression(), !1600)
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 2388, !dbg !1602
  %58 = load i32, ptr %57, align 4, !dbg !1603
    #dbg_value(i32 %58, !1495, !DIExpression(), !1604)
    #dbg_value(ptr %0, !1497, !DIExpression(), !1604)
    #dbg_value(ptr %0, !251, !DIExpression(), !1605)
    #dbg_value(i32 %58, !252, !DIExpression(), !1605)
  %59 = icmp eq i32 %58, -1, !dbg !1607
  br i1 %59, label %62, label %60, !dbg !1608

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1609
  store i32 %58, ptr %61, align 4, !dbg !1610
  br label %62, !dbg !1611

62:                                               ; preds = %60, %55, %52
  %63 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 109) #11, !dbg !1612
  %64 = icmp eq i32 %63, 0, !dbg !1614
  br i1 %64, label %67, label %65, !dbg !1615

65:                                               ; preds = %62
    #dbg_value(ptr %0, !251, !DIExpression(), !1616)
    #dbg_value(i32 201, !252, !DIExpression(), !1616)
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1619
  store i32 201, ptr %66, align 4, !dbg !1620
  br label %67, !dbg !1621

67:                                               ; preds = %65, %62
  %68 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 111) #11, !dbg !1622
  %69 = icmp eq i32 %68, 0, !dbg !1624
  br i1 %69, label %72, label %70, !dbg !1625

70:                                               ; preds = %67
    #dbg_value(ptr %0, !251, !DIExpression(), !1626)
    #dbg_value(i32 202, !252, !DIExpression(), !1626)
  %71 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1629
  store i32 202, ptr %71, align 4, !dbg !1630
  br label %72, !dbg !1631

72:                                               ; preds = %70, %67
  %73 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 104) #11, !dbg !1632
  %74 = icmp eq i32 %73, 0, !dbg !1634
  br i1 %74, label %75, label %81, !dbg !1635

75:                                               ; preds = %72
  %76 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 105) #11, !dbg !1636
  %77 = icmp eq i32 %76, 0, !dbg !1637
  br i1 %77, label %78, label %81, !dbg !1638

78:                                               ; preds = %75
  %79 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 106) #11, !dbg !1639
  %80 = icmp eq i32 %79, 0, !dbg !1640
  br i1 %80, label %83, label %81, !dbg !1641

81:                                               ; preds = %78, %75, %72
    #dbg_value(ptr %0, !251, !DIExpression(), !1642)
    #dbg_value(i32 56, !252, !DIExpression(), !1642)
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1645
  store i32 56, ptr %82, align 4, !dbg !1646
  br label %83, !dbg !1647

83:                                               ; preds = %81, %78
  %84 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 123) #11, !dbg !1648
  %85 = icmp eq i32 %84, 0, !dbg !1650
  br i1 %85, label %88, label %86, !dbg !1651

86:                                               ; preds = %83
    #dbg_value(ptr %0, !251, !DIExpression(), !1652)
    #dbg_value(i32 57, !252, !DIExpression(), !1652)
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1655
  store i32 57, ptr %87, align 4, !dbg !1656
  br label %88, !dbg !1657

88:                                               ; preds = %86, %83
  %89 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 107) #11, !dbg !1658
  %90 = icmp eq i32 %89, 0, !dbg !1660
  br i1 %90, label %96, label %91, !dbg !1661

91:                                               ; preds = %88
  %92 = tail call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #11, !dbg !1662
  %93 = and i32 %92, 2, !dbg !1665
    #dbg_value(ptr %0, !251, !DIExpression(), !1666)
    #dbg_value(ptr %0, !251, !DIExpression(), !1669)
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1672
  %95 = add nuw nsw i32 %93, 59
  store i32 %95, ptr %94, align 4, !dbg !1674
  br label %96, !dbg !1675

96:                                               ; preds = %91, %88
  %97 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 121) #11, !dbg !1675
  %98 = icmp eq i32 %97, 0, !dbg !1677
  br i1 %98, label %101, label %99, !dbg !1678

99:                                               ; preds = %96
    #dbg_value(ptr %0, !251, !DIExpression(), !1679)
    #dbg_value(i32 189, !252, !DIExpression(), !1679)
  %100 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1682
  store i32 189, ptr %100, align 4, !dbg !1683
  br label %101, !dbg !1684

101:                                              ; preds = %99, %96
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1685
  %103 = load i32, ptr %102, align 4, !dbg !1685
  %104 = tail call i32 @BtlAct_QueueReaction(ptr noundef nonnull %0, i32 noundef %103) #11, !dbg !1686
  %105 = icmp eq i32 %104, 0, !dbg !1687
  br i1 %105, label %112, label %106, !dbg !1688

106:                                              ; preds = %101
    #dbg_value(ptr %0, !339, !DIExpression(), !1689)
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 2388, !dbg !1691
  %108 = load i32, ptr %107, align 4, !dbg !1692
    #dbg_value(i32 %108, !1498, !DIExpression(), !1693)
    #dbg_value(ptr %0, !1502, !DIExpression(), !1693)
    #dbg_value(ptr %0, !251, !DIExpression(), !1694)
    #dbg_value(i32 %108, !252, !DIExpression(), !1694)
  %109 = icmp eq i32 %108, -1, !dbg !1696
  br i1 %109, label %112, label %110, !dbg !1697

110:                                              ; preds = %106
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1698
  store i32 %108, ptr %111, align 4, !dbg !1699
  br label %112, !dbg !1700

112:                                              ; preds = %110, %106, %101
  %113 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 127) #11, !dbg !1701
  %114 = icmp eq i32 %113, 0, !dbg !1703
  br i1 %114, label %117, label %115, !dbg !1704

115:                                              ; preds = %112
    #dbg_value(ptr %0, !251, !DIExpression(), !1705)
    #dbg_value(i32 190, !252, !DIExpression(), !1705)
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1708
  store i32 190, ptr %116, align 4, !dbg !1709
  br label %117, !dbg !1710

117:                                              ; preds = %115, %112
  %118 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 97) #11, !dbg !1711
  %119 = icmp eq i32 %118, 0, !dbg !1713
  br i1 %119, label %122, label %120, !dbg !1714

120:                                              ; preds = %117
    #dbg_value(ptr %0, !251, !DIExpression(), !1715)
    #dbg_value(i32 250, !252, !DIExpression(), !1715)
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1718
  store i32 250, ptr %121, align 4, !dbg !1719
  br label %122, !dbg !1720

122:                                              ; preds = %120, %117
  %123 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 98) #11, !dbg !1721
  %124 = icmp eq i32 %123, 0, !dbg !1723
  br i1 %124, label %127, label %125, !dbg !1724

125:                                              ; preds = %122
    #dbg_value(ptr %0, !251, !DIExpression(), !1725)
    #dbg_value(i32 251, !252, !DIExpression(), !1725)
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1728
  store i32 251, ptr %126, align 4, !dbg !1729
  br label %127, !dbg !1730

127:                                              ; preds = %125, %122
  %128 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 170) #11, !dbg !1731
  %129 = icmp eq i32 %128, 0, !dbg !1732
  br i1 %129, label %152, label %130, !dbg !1733

130:                                              ; preds = %127
    #dbg_value(ptr %0, !398, !DIExpression(), !1734)
    #dbg_value(ptr %0, !318, !DIExpression(), !1736)
  %131 = load i32, ptr %2, align 4, !dbg !1738
    #dbg_value(i32 %131, !399, !DIExpression(), !1739)
    #dbg_value(ptr %0, !401, !DIExpression(), !1739)
    #dbg_value(ptr %0, !374, !DIExpression(), !1740)
    #dbg_value(i32 %131, !375, !DIExpression(), !1740)
  %132 = icmp eq i32 %131, 261, !dbg !1742
  br i1 %132, label %149, label %133, !dbg !1743

133:                                              ; preds = %130
  %134 = add nsw i32 %131, -253, !dbg !1744
  %135 = icmp ult i32 %134, 6, !dbg !1745
  br i1 %135, label %136, label %138, !dbg !1746

136:                                              ; preds = %133
  %137 = and i32 %134, 1, !dbg !1747
  br label %146, !dbg !1748

138:                                              ; preds = %133
  %139 = add nsw i32 %131, -262, !dbg !1749
  %140 = icmp ult i32 %139, 54, !dbg !1750
  br i1 %140, label %141, label %149, !dbg !1751

141:                                              ; preds = %138
  %142 = trunc nuw nsw i32 %139 to i8, !dbg !1752
  %143 = urem i8 %142, 3, !dbg !1752
  %144 = add nuw nsw i8 %143, 2, !dbg !1753
  %145 = zext nneg i8 %144 to i32, !dbg !1753
  br label %146, !dbg !1754

146:                                              ; preds = %136, %141
  %147 = phi i32 [ %145, %141 ], [ %137, %136 ], !dbg !1740
  %148 = add nuw nsw i32 %147, 302, !dbg !1755
    #dbg_value(i32 %148, !1503, !DIExpression(), !1756)
    #dbg_value(ptr %0, !1507, !DIExpression(), !1756)
    #dbg_value(ptr %0, !251, !DIExpression(), !1757)
    #dbg_value(i32 %148, !252, !DIExpression(), !1757)
  br label %149, !dbg !1759

149:                                              ; preds = %138, %130, %146
  %150 = phi i32 [ %148, %146 ], [ 301, %138 ], [ 306, %130 ]
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1760
  store i32 %150, ptr %151, align 4, !dbg !1761
  br label %152, !dbg !1762

152:                                              ; preds = %149, %127
  %153 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 171) #11, !dbg !1763
  %154 = icmp eq i32 %153, 0, !dbg !1765
  br i1 %154, label %157, label %155, !dbg !1766

155:                                              ; preds = %152
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 171) #11, !dbg !1767
    #dbg_value(ptr %0, !251, !DIExpression(), !1769)
    #dbg_value(i32 260, !252, !DIExpression(), !1769)
  %156 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1771
  store i32 260, ptr %156, align 4, !dbg !1772
  br label %157, !dbg !1773

157:                                              ; preds = %155, %152
  %158 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 125) #11, !dbg !1774
  %159 = icmp eq i32 %158, 0, !dbg !1776
  br i1 %159, label %162, label %160, !dbg !1777

160:                                              ; preds = %157
    #dbg_value(ptr %0, !251, !DIExpression(), !1778)
    #dbg_value(i32 65, !252, !DIExpression(), !1778)
  %161 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1781
  store i32 65, ptr %161, align 4, !dbg !1782
  br label %162, !dbg !1783

162:                                              ; preds = %160, %157
  %163 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 126) #11, !dbg !1784
  %164 = icmp eq i32 %163, 0, !dbg !1786
  br i1 %164, label %167, label %165, !dbg !1787

165:                                              ; preds = %162
    #dbg_value(ptr %0, !251, !DIExpression(), !1788)
    #dbg_value(i32 69, !252, !DIExpression(), !1788)
  %166 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1791
  store i32 69, ptr %166, align 4, !dbg !1792
  br label %167, !dbg !1793

167:                                              ; preds = %165, %162
  %168 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 313) #11, !dbg !1794
  %169 = icmp eq i32 %168, 0, !dbg !1796
  br i1 %169, label %172, label %170, !dbg !1797

170:                                              ; preds = %167
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 313) #11, !dbg !1798
    #dbg_value(ptr %0, !251, !DIExpression(), !1800)
    #dbg_value(i32 11, !252, !DIExpression(), !1800)
  %171 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1802
  store i32 11, ptr %171, align 4, !dbg !1803
  br label %172, !dbg !1804

172:                                              ; preds = %170, %167
  %173 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 314) #11, !dbg !1805
  %174 = icmp eq i32 %173, 0, !dbg !1807
  br i1 %174, label %177, label %175, !dbg !1808

175:                                              ; preds = %172
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 314) #11, !dbg !1809
    #dbg_value(ptr %0, !251, !DIExpression(), !1811)
    #dbg_value(i32 216, !252, !DIExpression(), !1811)
  %176 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1813
  store i32 216, ptr %176, align 4, !dbg !1814
  br label %177, !dbg !1815

177:                                              ; preds = %175, %172
  %178 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 239) #11, !dbg !1816
  %179 = icmp eq i32 %178, 0, !dbg !1818
  br i1 %179, label %182, label %180, !dbg !1819

180:                                              ; preds = %177
    #dbg_value(ptr %0, !251, !DIExpression(), !1820)
    #dbg_value(i32 1, !252, !DIExpression(), !1820)
  %181 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1823
  store i32 1, ptr %181, align 4, !dbg !1824
  br label %182, !dbg !1825

182:                                              ; preds = %180, %177
  %183 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 241) #11, !dbg !1826
  %184 = icmp eq i32 %183, 0, !dbg !1828
  br i1 %184, label %187, label %185, !dbg !1829

185:                                              ; preds = %182
    #dbg_value(ptr %0, !251, !DIExpression(), !1830)
    #dbg_value(i32 2, !252, !DIExpression(), !1830)
  %186 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1833
  store i32 2, ptr %186, align 4, !dbg !1834
  br label %187, !dbg !1835

187:                                              ; preds = %185, %182
  %188 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 242) #11, !dbg !1836
  %189 = icmp eq i32 %188, 0, !dbg !1838
  br i1 %189, label %192, label %190, !dbg !1839

190:                                              ; preds = %187
    #dbg_value(ptr %0, !251, !DIExpression(), !1840)
    #dbg_value(i32 3, !252, !DIExpression(), !1840)
  %191 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1843
  store i32 3, ptr %191, align 4, !dbg !1844
  br label %192, !dbg !1845

192:                                              ; preds = %190, %187
  %193 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #11, !dbg !1846
  %194 = icmp eq i32 %193, 0, !dbg !1847
  br i1 %194, label %202, label %195, !dbg !1848

195:                                              ; preds = %192
    #dbg_value(ptr %0, !339, !DIExpression(), !1849)
  %196 = getelementptr inbounds nuw i8, ptr %0, i64 2388, !dbg !1851
  %197 = load i32, ptr %196, align 4, !dbg !1852
    #dbg_value(i32 %197, !1508, !DIExpression(), !1853)
    #dbg_value(ptr %0, !1512, !DIExpression(), !1853)
    #dbg_value(ptr %0, !251, !DIExpression(), !1854)
    #dbg_value(i32 %197, !252, !DIExpression(), !1854)
  %198 = icmp eq i32 %197, -1, !dbg !1856
  br i1 %198, label %202, label %199, !dbg !1857

199:                                              ; preds = %195, %10
  %200 = phi i32 [ 4, %10 ], [ %197, %195 ]
  %201 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !1858
  store i32 %200, ptr %201, align 4, !dbg !1859
  br label %202, !dbg !1860

202:                                              ; preds = %199, %195, %192, %13
  ret void, !dbg !1860
}

; Function Attrs: noimplicitfloat
declare !dbg !1861 dso_local i32 @Port_StorySceneActorShown(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1862 dso_local i32 @BtlChar_IsFree(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1863 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1866 dso_local void @BtlDecide_QueueAttack(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1867 dso_local i32 @BtlAct_GetEvasionAttack(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1868 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1869 dso_local i32 @BtlAct_QueueReaction(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !1870 dso_local i32 @BtlAct_CheckStoryForced(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_UpdateGauges(ptr noundef %0) local_unnamed_addr #6 !dbg !1871 {
    #dbg_value(ptr %0, !1873, !DIExpression(), !1907)
    #dbg_value(i32 0, !1874, !DIExpression(), !1907)
  %2 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #11, !dbg !1908
  %3 = tail call i32 @BtlAnim_GetFlags(i32 noundef %2) #11, !dbg !1909
    #dbg_value(i32 %3, !1875, !DIExpression(), !1907)
  %4 = tail call i32 @BtlChars_IsTimeStopped() #11, !dbg !1910
  %5 = icmp eq i32 %4, 0, !dbg !1912
  br i1 %5, label %6, label %257, !dbg !1913

6:                                                ; preds = %1
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 3) #11, !dbg !1914
  %8 = icmp eq i32 %7, 0, !dbg !1916
  br i1 %8, label %257, label %9, !dbg !1917

9:                                                ; preds = %6
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 293) #11, !dbg !1918
  %11 = icmp eq i32 %10, 0, !dbg !1920
  br i1 %11, label %12, label %257, !dbg !1921

12:                                               ; preds = %9
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 294) #11, !dbg !1922
  %14 = icmp eq i32 %13, 0, !dbg !1924
  br i1 %14, label %15, label %257, !dbg !1925

15:                                               ; preds = %12
  %16 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 296) #11, !dbg !1926
  %17 = icmp eq i32 %16, 0, !dbg !1928
  br i1 %17, label %18, label %257, !dbg !1929

18:                                               ; preds = %15
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 187) #11, !dbg !1930
  %20 = icmp eq i32 %19, 0, !dbg !1932
  br i1 %20, label %21, label %48, !dbg !1933

21:                                               ; preds = %18
  %22 = tail call i32 @BtlParam_GetMaxPowerDrain(ptr noundef %0) #11, !dbg !1934
    #dbg_value(i32 %22, !1876, !DIExpression(), !1907)
  %23 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 188) #11, !dbg !1936
  %24 = icmp eq i32 %23, 0, !dbg !1938
  br i1 %24, label %27, label %25, !dbg !1939

25:                                               ; preds = %21
  %26 = mul nsw i32 %22, 3, !dbg !1940
    #dbg_value(i32 %26, !1876, !DIExpression(), !1907)
  br label %43, !dbg !1942

27:                                               ; preds = %21
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 189) #11, !dbg !1943
  %29 = icmp eq i32 %28, 0, !dbg !1945
  br i1 %29, label %32, label %30, !dbg !1946

30:                                               ; preds = %27
  %31 = shl nsw i32 %22, 1, !dbg !1947
    #dbg_value(i32 %31, !1876, !DIExpression(), !1907)
  br label %43, !dbg !1949

32:                                               ; preds = %27
  %33 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef 66) #11, !dbg !1950
  %34 = icmp eq i32 %33, 0, !dbg !1952
  br i1 %34, label %37, label %35, !dbg !1953

35:                                               ; preds = %32
  %36 = shl nsw i32 %22, 1, !dbg !1954
    #dbg_value(i32 %36, !1876, !DIExpression(), !1907)
  br label %43, !dbg !1956

37:                                               ; preds = %32
  %38 = tail call i32 @BtlMember_HasAbility(ptr noundef %0, i32 noundef 65) #11, !dbg !1957
  %39 = icmp eq i32 %38, 0, !dbg !1959
  br i1 %39, label %43, label %40, !dbg !1960

40:                                               ; preds = %37
  %41 = shl nsw i32 %22, 1, !dbg !1961
  %42 = sdiv i32 %41, 3, !dbg !1963
    #dbg_value(i32 %42, !1876, !DIExpression(), !1907)
  br label %43, !dbg !1964

43:                                               ; preds = %30, %37, %40, %35, %25
  %44 = phi i32 [ %26, %25 ], [ %31, %30 ], [ %36, %35 ], [ %42, %40 ], [ %22, %37 ], !dbg !1965
    #dbg_value(i32 %44, !1876, !DIExpression(), !1907)
  tail call void @BtlMember_SubMaxPower(ptr noundef %0, i32 noundef %44) #11, !dbg !1966
  %45 = tail call i32 @BtlMember_IsMaxPowerEmpty(ptr noundef %0) #11, !dbg !1967
  %46 = icmp eq i32 %45, 0, !dbg !1969
  br i1 %46, label %48, label %47, !dbg !1970

47:                                               ; preds = %43
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 6) #11, !dbg !1971
  tail call void @BtlStat_EndKind3(ptr noundef %0) #11, !dbg !1973
  br label %48, !dbg !1974

48:                                               ; preds = %43, %47, %18
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 152) #11, !dbg !1975
  %50 = icmp eq i32 %49, 0, !dbg !1977
  br i1 %50, label %65, label %51, !dbg !1978

51:                                               ; preds = %48
  %52 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 153) #11, !dbg !1979
  %53 = icmp eq i32 %52, 0, !dbg !1980
  br i1 %53, label %54, label %65, !dbg !1981

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1982
  %56 = load i32, ptr %55, align 4, !dbg !1982
  %57 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %56) #11, !dbg !1983
  %58 = icmp eq i32 %57, 0, !dbg !1984
  br i1 %58, label %59, label %65, !dbg !1985

59:                                               ; preds = %54
  %60 = getelementptr inbounds nuw i8, ptr %0, i64 3600, !dbg !1986
  %61 = load i32, ptr %60, align 4, !dbg !1986
  tail call void @BtlMember_SpendKi(ptr noundef nonnull %0, i32 noundef %61, i32 noundef 0) #11, !dbg !1988
  %62 = tail call i32 @BtlMember_IsKiEmpty(ptr noundef nonnull %0) #11, !dbg !1989
  %63 = icmp eq i32 %62, 0, !dbg !1991
  br i1 %63, label %65, label %64, !dbg !1992

64:                                               ; preds = %59
  tail call void @BtlAct_EndFlag98(ptr noundef nonnull %0) #13, !dbg !1993
  br label %65, !dbg !1995

65:                                               ; preds = %59, %64, %54, %51, %48
  %66 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #11, !dbg !1996
  %67 = icmp eq i32 %66, 0, !dbg !1998
  br i1 %67, label %68, label %257, !dbg !1999

68:                                               ; preds = %65
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 4908, !dbg !2000
  %70 = load i32, ptr %69, align 4, !dbg !2002
  %71 = add nsw i32 %70, 1, !dbg !2003
  %72 = icmp slt i32 %70, 29, !dbg !2004
  %73 = select i1 %72, i32 %71, i32 0, !dbg !2005
  store i32 %73, ptr %69, align 4, !dbg !2006
    #dbg_value(i32 poison, !1874, !DIExpression(), !1907)
  %74 = and i32 %3, 65536, !dbg !2007
  %75 = icmp eq i32 %74, 0, !dbg !2008
  br i1 %75, label %128, label %76, !dbg !2009

76:                                               ; preds = %68
  %77 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 190) #11, !dbg !2010
  %78 = icmp eq i32 %77, 0, !dbg !2011
  br i1 %78, label %89, label %79, !dbg !2012

79:                                               ; preds = %76
  %80 = tail call i32 @BtlParam_GetKiRecoverRate(ptr noundef nonnull %0) #11, !dbg !2013
    #dbg_value(i32 %80, !1876, !DIExpression(), !1907)
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 231) #11, !dbg !2014
  %81 = tail call i32 @BtlInput_IsPressed(ptr noundef nonnull %0, i32 noundef 1048576) #11, !dbg !2015
  %82 = icmp eq i32 %81, 0, !dbg !2017
  %83 = shl nsw i32 %80, 2
  %84 = select i1 %82, i32 %80, i32 %83, !dbg !2018
    #dbg_value(i32 %84, !1876, !DIExpression(), !1907)
  tail call void @BtlMember_AddKi(ptr noundef nonnull %0, i32 noundef %84) #11, !dbg !2019
  %85 = tail call i32 @BtlParam_GetGaugeB(ptr noundef nonnull %0) #11, !dbg !2020
    #dbg_value(i32 %85, !1884, !DIExpression(), !2021)
    #dbg_value(ptr %0, !1891, !DIExpression(), !2021)
  %86 = tail call i32 @BtlMember_HasKi(ptr noundef nonnull %0, i32 noundef %85) #11, !dbg !2022
  %87 = icmp eq i32 %86, 0, !dbg !2023
  br i1 %87, label %128, label %88, !dbg !2024

88:                                               ; preds = %79
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 190) #11, !dbg !2025
  br label %128, !dbg !2027

89:                                               ; preds = %76
  %90 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 152) #11, !dbg !2028
  %91 = icmp eq i32 %90, 0, !dbg !2029
  br i1 %91, label %92, label %128, !dbg !2030

92:                                               ; preds = %89
  %93 = tail call i32 @BtlParam_GetKiRegenLimit(ptr noundef nonnull %0) #11, !dbg !2031
    #dbg_value(i32 %93, !1892, !DIExpression(), !2032)
    #dbg_value(ptr %0, !1897, !DIExpression(), !2032)
  %94 = tail call i32 @BtlMember_HasKi(ptr noundef nonnull %0, i32 noundef %93) #11, !dbg !2033
  %95 = icmp eq i32 %94, 0, !dbg !2034
  br i1 %95, label %96, label %98, !dbg !2035

96:                                               ; preds = %92
  %97 = tail call i32 @BtlParam_GetKiRegenRate(ptr noundef nonnull %0) #11, !dbg !2036
    #dbg_value(i32 %97, !1898, !DIExpression(), !2037)
    #dbg_value(ptr %0, !1901, !DIExpression(), !2037)
  tail call void @BtlMember_AddKi(ptr noundef nonnull %0, i32 noundef %97) #11, !dbg !2038
  br label %98, !dbg !2039

98:                                               ; preds = %96, %92
  %99 = tail call i32 @Battle_GetMode() #11, !dbg !2040
  %100 = icmp eq i32 %99, 5, !dbg !2042
  br i1 %100, label %104, label %101, !dbg !2043

101:                                              ; preds = %98
  %102 = tail call i32 @Battle_GetMode() #11, !dbg !2044
  %103 = icmp eq i32 %102, 6, !dbg !2045
  br i1 %103, label %104, label %105, !dbg !2046

104:                                              ; preds = %101, %98
  tail call void @BtlMember_AddKi(ptr noundef nonnull %0, i32 noundef 1000) #11, !dbg !2047
  br label %105, !dbg !2049

105:                                              ; preds = %104, %101
  br i1 %72, label %128, label %106, !dbg !2050

106:                                              ; preds = %105
  %107 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 120) #11, !dbg !2052
  %108 = icmp eq i32 %107, 0, !dbg !2055
  br i1 %108, label %109, label %115, !dbg !2056

109:                                              ; preds = %106
  %110 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 31) #11, !dbg !2057
  %111 = icmp eq i32 %110, 0, !dbg !2059
  br i1 %111, label %112, label %115, !dbg !2060

112:                                              ; preds = %109
  %113 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 30) #11, !dbg !2061
  %114 = icmp eq i32 %113, 0, !dbg !2063
  br i1 %114, label %117, label %115, !dbg !2064

115:                                              ; preds = %112, %109, %106
  %116 = phi i32 [ 20000, %106 ], [ 900, %109 ], [ 600, %112 ]
  tail call void @BtlMember_AddKi(ptr noundef nonnull %0, i32 noundef %116) #11, !dbg !2065
  br label %117, !dbg !2066

117:                                              ; preds = %115, %112
  %118 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 87) #11, !dbg !2066
  %119 = icmp eq i32 %118, 0, !dbg !2068
  br i1 %119, label %121, label %120, !dbg !2069

120:                                              ; preds = %117
  tail call void @BtlMember_AddKi(ptr noundef nonnull %0, i32 noundef 300) #11, !dbg !2070
  br label %121, !dbg !2072

121:                                              ; preds = %120, %117
  %122 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #11, !dbg !2073
  %123 = icmp eq i32 %122, 0, !dbg !2075
  br i1 %123, label %128, label %124, !dbg !2076

124:                                              ; preds = %121
  %125 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 92) #11, !dbg !2077
  %126 = icmp eq i32 %125, 0, !dbg !2078
  br i1 %126, label %128, label %127, !dbg !2079

127:                                              ; preds = %124
  tail call void @BtlMember_AddKi(ptr noundef nonnull %0, i32 noundef 900) #11, !dbg !2080
  br label %128, !dbg !2082

128:                                              ; preds = %88, %79, %105, %127, %124, %121, %89, %68
  %129 = and i32 %3, 131072, !dbg !2083
  %130 = icmp eq i32 %129, 0, !dbg !2084
  br i1 %130, label %139, label %131, !dbg !2085

131:                                              ; preds = %128
  %132 = tail call i32 @BtlParam_GetBlastGainRate(ptr noundef nonnull %0) #11, !dbg !2086
    #dbg_value(i32 %132, !1902, !DIExpression(), !2087)
    #dbg_value(ptr %0, !1906, !DIExpression(), !2087)
  tail call void @BtlMember_AddBlast(ptr noundef nonnull %0, i32 noundef %132) #11, !dbg !2088
  %133 = tail call i32 @Battle_GetMode() #11, !dbg !2089
  %134 = icmp eq i32 %133, 5, !dbg !2091
  br i1 %134, label %138, label %135, !dbg !2092

135:                                              ; preds = %131
  %136 = tail call i32 @Battle_GetMode() #11, !dbg !2093
  %137 = icmp eq i32 %136, 6, !dbg !2094
  br i1 %137, label %138, label %139, !dbg !2095

138:                                              ; preds = %135, %131
  tail call void @BtlMember_AddBlast(ptr noundef nonnull %0, i32 noundef 3333) #11, !dbg !2096
  br label %139, !dbg !2098

139:                                              ; preds = %135, %138, %128
  tail call void @BtlStat_Update(ptr noundef nonnull %0) #11, !dbg !2099
  tail call void @BtlSkill_UpdateTimers(ptr noundef nonnull %0) #11, !dbg !2100
  %140 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !2101
  %141 = load i32, ptr %140, align 4, !dbg !2102
  %142 = add nsw i32 %141, -400, !dbg !2103
  store i32 %142, ptr %140, align 4, !dbg !2104
  %143 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef nonnull %0, i32 noundef 1) #13, !dbg !2105
  %144 = icmp eq i32 %143, 0, !dbg !2105
  %145 = select i1 %144, i32 0, i32 50000, !dbg !2106
    #dbg_value(i32 %145, !1877, !DIExpression(), !1907)
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 3616, !dbg !2107
  %147 = load i32, ptr %146, align 4, !dbg !2107
  %148 = icmp sgt i32 %147, 0, !dbg !2109
  %149 = tail call i32 @llvm.smax.i32(i32 %145, i32 %147), !dbg !2110
  %150 = select i1 %148, i32 %149, i32 %145, !dbg !2110
    #dbg_value(i32 %150, !1877, !DIExpression(), !1907)
  %151 = load i32, ptr %140, align 4, !dbg !2111
  %152 = icmp slt i32 %151, %150, !dbg !2113
  br i1 %152, label %153, label %154, !dbg !2114

153:                                              ; preds = %139
  store i32 %150, ptr %140, align 4, !dbg !2115
  br label %154, !dbg !2117

154:                                              ; preds = %153, %139
  %155 = load i32, ptr %0, align 4, !dbg !2118
  %156 = tail call i32 @BattleSide_GetUnk200(i32 noundef %155) #11, !dbg !2120
  %157 = icmp eq i32 %156, 0, !dbg !2121
  br i1 %157, label %180, label %158, !dbg !2122

158:                                              ; preds = %154
  %159 = tail call float @BtlParam_GetGauge99CTime(ptr noundef nonnull %0) #11, !dbg !2123
  %160 = fmul float %159, 3.000000e+01, !dbg !2125
  %161 = fdiv float 1.000000e+05, %160, !dbg !2126
  %162 = fptosi float %161 to i32, !dbg !2127
  %163 = getelementptr inbounds nuw i8, ptr %0, i64 2460, !dbg !2128
  %164 = load i32, ptr %163, align 4, !dbg !2129
  %165 = add nsw i32 %164, %162, !dbg !2130
  store i32 %165, ptr %163, align 4, !dbg !2131
  %166 = tail call i32 @Battle_GetMode() #11, !dbg !2132
  %167 = icmp eq i32 %166, 5, !dbg !2134
  br i1 %167, label %171, label %168, !dbg !2135

168:                                              ; preds = %158
  %169 = tail call i32 @Battle_GetMode() #11, !dbg !2136
  %170 = icmp eq i32 %169, 6, !dbg !2137
  br i1 %170, label %171, label %174, !dbg !2138

171:                                              ; preds = %168, %158
  %172 = load i32, ptr %163, align 4, !dbg !2139
  %173 = add nsw i32 %172, 1111, !dbg !2141
  store i32 %173, ptr %163, align 4, !dbg !2142
  br label %176, !dbg !2143

174:                                              ; preds = %168
  %175 = load i32, ptr %163, align 4, !dbg !2144
  br label %176, !dbg !2144

176:                                              ; preds = %174, %171
  %177 = phi i32 [ %175, %174 ], [ %173, %171 ], !dbg !2144
  %178 = icmp sgt i32 %177, 100000, !dbg !2146
  br i1 %178, label %179, label %180, !dbg !2147

179:                                              ; preds = %176
  store i32 100000, ptr %163, align 4, !dbg !2148
  br label %180, !dbg !2150

180:                                              ; preds = %176, %179, %154
  %181 = tail call i32 @Battle_GetMode() #11, !dbg !2151
  %182 = icmp eq i32 %181, 5, !dbg !2153
  br i1 %182, label %186, label %183, !dbg !2154

183:                                              ; preds = %180
  %184 = tail call i32 @Battle_GetMode() #11, !dbg !2155
  %185 = icmp eq i32 %184, 6, !dbg !2156
  br i1 %185, label %186, label %190, !dbg !2157

186:                                              ; preds = %183, %180
  %187 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 149) #11, !dbg !2158
  %188 = icmp eq i32 %187, 0, !dbg !2161
  br i1 %188, label %189, label %190, !dbg !2162

189:                                              ; preds = %186
  tail call void @BtlMember_AddHealth(ptr noundef nonnull %0, i32 noundef 200) #11, !dbg !2163
  br label %190, !dbg !2165

190:                                              ; preds = %186, %189, %183
  br i1 %72, label %257, label %191, !dbg !2166

191:                                              ; preds = %190
  %192 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 29) #11, !dbg !2168
  %193 = icmp eq i32 %192, 0, !dbg !2171
  br i1 %193, label %194, label %197, !dbg !2172

194:                                              ; preds = %191
  %195 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 28) #11, !dbg !2173
  %196 = icmp eq i32 %195, 0, !dbg !2175
  br i1 %196, label %199, label %197, !dbg !2176

197:                                              ; preds = %194, %191
  %198 = phi i32 [ 100, %191 ], [ 50, %194 ]
  tail call void @BtlMember_AddHealth(ptr noundef nonnull %0, i32 noundef %198) #11, !dbg !2177
  br label %199, !dbg !2178

199:                                              ; preds = %197, %194
  %200 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 17) #11, !dbg !2178
  %201 = icmp eq i32 %200, 0, !dbg !2180
  br i1 %201, label %206, label %202, !dbg !2181

202:                                              ; preds = %199
  %203 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 92) #11, !dbg !2182
  %204 = icmp eq i32 %203, 0, !dbg !2183
  br i1 %204, label %206, label %205, !dbg !2184

205:                                              ; preds = %202
  tail call void @BtlMember_AddHealth(ptr noundef nonnull %0, i32 noundef 100) #11, !dbg !2185
  br label %206, !dbg !2187

206:                                              ; preds = %205, %202, %199
    #dbg_value(i32 0, !1878, !DIExpression(), !1907)
  %207 = getelementptr inbounds nuw i8, ptr %0, i64 2456
  %208 = load i32, ptr %207, align 4, !dbg !2188
  %209 = icmp sgt i32 %208, 0, !dbg !2190
  br i1 %209, label %210, label %257, !dbg !2191

210:                                              ; preds = %206
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 2452
  br label %212, !dbg !2191

212:                                              ; preds = %210, %253
  %213 = phi i32 [ 0, %210 ], [ %254, %253 ]
    #dbg_value(i32 %213, !1878, !DIExpression(), !1907)
  %214 = load i32, ptr %211, align 4, !dbg !2192
  %215 = icmp eq i32 %213, %214, !dbg !2195
  br i1 %215, label %253, label %216, !dbg !2196

216:                                              ; preds = %212
  %217 = tail call ptr @BtlMember_Get(ptr noundef nonnull %0, i32 noundef %213) #11, !dbg !2197
  %218 = addrspacecast ptr %217 to ptr addrspace(271), !dbg !2199
    #dbg_value(ptr addrspace(271) %218, !1879, !DIExpression(), !1907)
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 64, !dbg !2200
    #dbg_value(ptr addrspace(271) %219, !1881, !DIExpression(), !1907)
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 8, !dbg !2201
  %221 = load i32, ptr addrspace(271) %220, align 4, !dbg !2201
  %222 = icmp eq i32 %221, 0, !dbg !2203
  br i1 %222, label %253, label %223, !dbg !2204

223:                                              ; preds = %216
  %224 = load i32, ptr addrspace(271) %219, align 4, !dbg !2205
  %225 = freeze i32 %224, !dbg !2208
  %226 = icmp sgt i32 %225, 0, !dbg !2210
  br i1 %226, label %227, label %253, !dbg !2211

227:                                              ; preds = %223
  %228 = add nuw i32 %225, 9999, !dbg !2208
  %229 = urem i32 %228, 10000, !dbg !2212
  %230 = sub nuw i32 %228, %229, !dbg !2212
    #dbg_value(i32 %230, !1883, !DIExpression(), !1907)
  %231 = add nuw nsw i32 %225, 100, !dbg !2213
  %232 = tail call i32 @BtlUtil_Min(i32 noundef %231, i32 noundef %230) #11, !dbg !2214
  store i32 %232, ptr addrspace(271) %219, align 4, !dbg !2215
  %233 = tail call i32 @BtlMember_HasAbilityOf(ptr noundef nonnull %0, i32 noundef %213, i32 noundef 95) #11, !dbg !2216
  %234 = icmp eq i32 %233, 0, !dbg !2218
  br i1 %234, label %239, label %235, !dbg !2219

235:                                              ; preds = %227
  %236 = load i32, ptr addrspace(271) %219, align 4, !dbg !2220
  %237 = add nsw i32 %236, 200, !dbg !2222
  %238 = tail call i32 @BtlUtil_Min(i32 noundef %237, i32 noundef %230) #11, !dbg !2223
  store i32 %238, ptr addrspace(271) %219, align 4, !dbg !2224
  br label %239, !dbg !2225

239:                                              ; preds = %235, %227
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 76, !dbg !2226
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !2226
  %242 = add nsw i32 %241, 1000, !dbg !2227
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 80, !dbg !2228
  %244 = load i32, ptr addrspace(271) %243, align 4, !dbg !2228
  %245 = tail call i32 @BtlUtil_Min(i32 noundef %242, i32 noundef %244) #11, !dbg !2229
  store i32 %245, ptr addrspace(271) %240, align 4, !dbg !2230
  %246 = tail call i32 @BtlMember_HasAbilityOf(ptr noundef nonnull %0, i32 noundef %213, i32 noundef 96) #11, !dbg !2231
  %247 = icmp eq i32 %246, 0, !dbg !2233
  br i1 %247, label %253, label %248, !dbg !2234

248:                                              ; preds = %239
  %249 = load i32, ptr addrspace(271) %240, align 4, !dbg !2235
  %250 = add nsw i32 %249, 2000, !dbg !2237
  %251 = load i32, ptr addrspace(271) %243, align 4, !dbg !2238
  %252 = tail call i32 @BtlUtil_Min(i32 noundef %250, i32 noundef %251) #11, !dbg !2239
  store i32 %252, ptr addrspace(271) %240, align 4, !dbg !2240
  br label %253, !dbg !2241

253:                                              ; preds = %212, %223, %248, %239, %216
  %254 = add nuw nsw i32 %213, 1, !dbg !2242
    #dbg_value(i32 %254, !1878, !DIExpression(), !1907)
  %255 = load i32, ptr %207, align 4, !dbg !2188
  %256 = icmp slt i32 %254, %255, !dbg !2243
  br i1 %256, label %212, label %257, !dbg !2244, !llvm.loop !2245

257:                                              ; preds = %253, %206, %190, %65, %15, %12, %9, %6, %1
  ret void, !dbg !2248
}

; Function Attrs: noimplicitfloat
declare !dbg !2249 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2250 dso_local i32 @BtlParam_GetMaxPowerDrain(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2251 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2252 dso_local void @BtlMember_SubMaxPower(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2253 dso_local i32 @BtlMember_IsMaxPowerEmpty(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2254 dso_local void @BtlStat_EndKind3(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2255 dso_local i32 @BtlCharApi_IsInTechnique(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2256 dso_local void @BtlMember_SpendKi(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2259 dso_local i32 @BtlMember_IsKiEmpty(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2260 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2261 dso_local i32 @BtlParam_GetKiRecoverRate(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2262 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2263 dso_local i32 @BtlInput_IsPressed(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2264 dso_local void @BtlMember_AddKi(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2265 dso_local i32 @BtlParam_GetGaugeB(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2266 dso_local i32 @BtlMember_HasKi(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2267 dso_local i32 @BtlParam_GetKiRegenLimit(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2268 dso_local i32 @BtlParam_GetKiRegenRate(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2269 dso_local i32 @Battle_GetMode() local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2270 dso_local i32 @BtlParam_GetBlastGainRate(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2271 dso_local void @BtlMember_AddBlast(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2272 dso_local void @BtlStat_Update(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2273 dso_local void @BtlSkill_UpdateTimers(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2274 dso_local i32 @BattleSide_GetUnk200(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2275 dso_local float @BtlParam_GetGauge99CTime(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2276 dso_local void @BtlMember_AddHealth(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2277 dso_local i32 @BtlUtil_Min(i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2278 dso_local i32 @BtlMember_HasAbilityOf(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_UpdateTimers(ptr noundef %0) local_unnamed_addr #6 !dbg !2281 {
    #dbg_value(ptr %0, !2283, !DIExpression(), !2321)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #11, !dbg !2322
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2323
    #dbg_value(ptr addrspace(271) %3, !2284, !DIExpression(), !2321)
  %4 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #11, !dbg !2324
  %5 = tail call i32 @BtlAnim_GetFlags(i32 noundef %4) #11, !dbg !2325
    #dbg_value(i32 %5, !2294, !DIExpression(), !2321)
  tail call void @BtlMove_ApplyImpulse(ptr noundef %0) #11, !dbg !2326
  tail call void @BtlMove_UpdateHoverOffset(ptr noundef %0) #11, !dbg !2327
  tail call void @BtlMove_UpdateDefenseTimers(ptr noundef %0) #11, !dbg !2328
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 139) #11, !dbg !2329
  %7 = icmp eq i32 %6, 0, !dbg !2330
  br i1 %7, label %12, label %8, !dbg !2331

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 3888, !dbg !2332
    #dbg_value(ptr %9, !2299, !DIExpression(), !2333)
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !2334
    #dbg_value(ptr %10, !2303, !DIExpression(), !2333)
  %11 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !2335
    #dbg_value(ptr %11, !2304, !DIExpression(), !2333)
  tail call void @Vec4_Add(ptr noundef %11, ptr noundef %10, ptr noundef nonnull %9) #11, !dbg !2336
  br label %12, !dbg !2337

12:                                               ; preds = %8, %1
  %13 = tail call i32 @BtlChars_IsTimeStopped() #11, !dbg !2338
  %14 = icmp eq i32 %13, 0, !dbg !2340
  br i1 %14, label %15, label %285, !dbg !2341

15:                                               ; preds = %12
  %16 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 130) #11, !dbg !2342
  %17 = icmp eq i32 %16, 0, !dbg !2344
  br i1 %17, label %18, label %19, !dbg !2345

18:                                               ; preds = %15
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 138) #11, !dbg !2346
  br label %19, !dbg !2348

19:                                               ; preds = %18, %15
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 136) #11, !dbg !2349
  %21 = icmp eq i32 %20, 0, !dbg !2351
  br i1 %21, label %22, label %27, !dbg !2352

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 3424, !dbg !2353
  store i32 0, ptr %23, align 4, !dbg !2355
  %24 = and i32 %5, 2, !dbg !2356
  %25 = icmp eq i32 %24, 0, !dbg !2358
  br i1 %25, label %26, label %27, !dbg !2359

26:                                               ; preds = %22
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 134) #11, !dbg !2360
  br label %27, !dbg !2362

27:                                               ; preds = %22, %26, %19
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 137) #11, !dbg !2363
  %29 = icmp eq i32 %28, 0, !dbg !2365
  br i1 %29, label %30, label %33, !dbg !2366

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !2367
  store i32 0, ptr %31, align 4, !dbg !2369
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 3440, !dbg !2370
  store i32 0, ptr %32, align 4, !dbg !2371
  br label %33, !dbg !2372

33:                                               ; preds = %30, %27
  %34 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 149) #11, !dbg !2373
  %35 = icmp eq i32 %34, 0, !dbg !2374
  br i1 %35, label %36, label %62, !dbg !2375

36:                                               ; preds = %33
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 3392, !dbg !2376
  store i32 0, ptr %37, align 4, !dbg !2377
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 3396, !dbg !2378
  store i32 0, ptr %38, align 4, !dbg !2379
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3400, !dbg !2380
  %40 = load i32, ptr %39, align 4, !dbg !2380
  %41 = icmp sgt i32 %40, 0, !dbg !2382
  br i1 %41, label %42, label %44, !dbg !2383

42:                                               ; preds = %36
  %43 = add nsw i32 %40, -1, !dbg !2384
  store i32 %43, ptr %39, align 4, !dbg !2386
  br label %44, !dbg !2387

44:                                               ; preds = %42, %36
  %45 = tail call i32 @BtlChar_TestPrevFlag(ptr noundef nonnull %0, i32 noundef 149) #11, !dbg !2388
  %46 = icmp eq i32 %45, 0, !dbg !2389
  br i1 %46, label %62, label %47, !dbg !2390

47:                                               ; preds = %44
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 4100
    #dbg_value(i32 0, !2305, !DIExpression(), !2391)
  br label %49, !dbg !2392

49:                                               ; preds = %49, %47
  %50 = phi i64 [ 0, %47 ], [ %60, %49 ]
    #dbg_value(i64 %50, !2305, !DIExpression(), !2391)
  %51 = getelementptr inbounds nuw i8, ptr %48, i64 %50, !dbg !2393
  store i8 0, ptr %51, align 1, !dbg !2396
    #dbg_value(i64 %50, !2305, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2391)
  %52 = getelementptr inbounds nuw i8, ptr %48, i64 %50, !dbg !2393
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 1, !dbg !2393
  store i8 0, ptr %53, align 1, !dbg !2397
    #dbg_value(i64 %50, !2305, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !2391)
  %54 = getelementptr inbounds nuw i8, ptr %48, i64 %50, !dbg !2393
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 2, !dbg !2393
  store i8 0, ptr %55, align 1, !dbg !2398
    #dbg_value(i64 %50, !2305, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !2391)
  %56 = getelementptr inbounds nuw i8, ptr %48, i64 %50, !dbg !2393
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 3, !dbg !2393
  store i8 0, ptr %57, align 1, !dbg !2399
    #dbg_value(i64 %50, !2305, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2391)
  %58 = getelementptr inbounds nuw i8, ptr %48, i64 %50, !dbg !2393
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 4, !dbg !2393
  store i8 0, ptr %59, align 1, !dbg !2400
  %60 = add nuw nsw i64 %50, 5, !dbg !2401
    #dbg_value(i64 %60, !2305, !DIExpression(), !2391)
  %61 = icmp eq i64 %60, 50, !dbg !2402
  br i1 %61, label %62, label %49, !dbg !2403, !llvm.loop !2404

62:                                               ; preds = %49, %44, %33
    #dbg_value(i32 0, !2296, !DIExpression(), !2321)
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 4150
  br label %64, !dbg !2407

64:                                               ; preds = %78, %62
  %65 = phi i64 [ 0, %62 ], [ %79, %78 ]
    #dbg_value(i64 %65, !2296, !DIExpression(), !2321)
  %66 = getelementptr inbounds nuw i8, ptr %63, i64 %65, !dbg !2408
  %67 = load i8, ptr %66, align 1, !dbg !2408
  %68 = icmp slt i8 %67, 100, !dbg !2412
  br i1 %68, label %69, label %71, !dbg !2413

69:                                               ; preds = %64
  %70 = add nsw i8 %67, 1, !dbg !2414
  store i8 %70, ptr %66, align 1, !dbg !2416
  br label %71, !dbg !2417

71:                                               ; preds = %64, %69
    #dbg_value(i64 %65, !2296, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !2321)
  %72 = getelementptr inbounds nuw i8, ptr %63, i64 %65, !dbg !2408
  %73 = getelementptr inbounds nuw i8, ptr %72, i64 1, !dbg !2408
  %74 = load i8, ptr %73, align 1, !dbg !2408
  %75 = icmp slt i8 %74, 100, !dbg !2418
  br i1 %75, label %76, label %78, !dbg !2419

76:                                               ; preds = %71
  %77 = add nsw i8 %74, 1, !dbg !2420
  store i8 %77, ptr %73, align 1, !dbg !2421
  br label %78, !dbg !2417

78:                                               ; preds = %76, %71
  %79 = add nuw nsw i64 %65, 2, !dbg !2422
    #dbg_value(i64 %79, !2296, !DIExpression(), !2321)
  %80 = icmp eq i64 %79, 50, !dbg !2423
  br i1 %80, label %81, label %64, !dbg !2424, !llvm.loop !2425

81:                                               ; preds = %78
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !2428
  %83 = load i32, ptr %82, align 4, !dbg !2428
  %84 = icmp sgt i32 %83, 0, !dbg !2430
  br i1 %84, label %85, label %101, !dbg !2431

85:                                               ; preds = %81
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 26) #11, !dbg !2432
  %86 = and i32 %5, 65536, !dbg !2434
  %87 = icmp eq i32 %86, 0, !dbg !2436
  br i1 %87, label %97, label %88, !dbg !2437

88:                                               ; preds = %85
  %89 = load i32, ptr %82, align 4, !dbg !2438
  %90 = add nsw i32 %89, -1, !dbg !2440
  store i32 %90, ptr %82, align 4, !dbg !2441
  tail call void @BtlChar_SetSmallVibration(ptr noundef nonnull %0, float noundef 0x3FB9999980000000) #11, !dbg !2442
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 231) #11, !dbg !2443
  %91 = tail call i32 @BtlInput_IsPressed(ptr noundef nonnull %0, i32 noundef 1048576) #11, !dbg !2444
  %92 = icmp eq i32 %91, 0, !dbg !2446
  br i1 %92, label %97, label %93, !dbg !2447

93:                                               ; preds = %88
  %94 = load i32, ptr %82, align 4, !dbg !2448
  %95 = tail call i32 @llvm.smax.i32(i32 %94, i32 3), !dbg !2450
  %96 = add nsw i32 %95, -3, !dbg !2450
  store i32 %96, ptr %82, align 4, !dbg !2452
  br label %97, !dbg !2450

97:                                               ; preds = %93, %88, %85
  %98 = tail call i32 @BtlChar_IsDead(ptr noundef nonnull %0) #11, !dbg !2453
  %99 = icmp eq i32 %98, 0, !dbg !2455
  br i1 %99, label %101, label %100, !dbg !2456

100:                                              ; preds = %97
  store i32 0, ptr %82, align 4, !dbg !2457
  br label %101, !dbg !2459

101:                                              ; preds = %97, %100, %81
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 4088, !dbg !2460
  %103 = load i32, ptr %102, align 4, !dbg !2460
  %104 = icmp sgt i32 %103, 0, !dbg !2462
  br i1 %104, label %105, label %108, !dbg !2463

105:                                              ; preds = %101
  %106 = add nsw i32 %103, -1, !dbg !2464
  store i32 %106, ptr %102, align 4, !dbg !2466
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 147) #11, !dbg !2467
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 311) #11, !dbg !2468
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #11, !dbg !2469
  %107 = load i32, ptr %102, align 4, !dbg !2470
  br label %108, !dbg !2471

108:                                              ; preds = %105, %101
  %109 = phi i32 [ %107, %105 ], [ %103, %101 ], !dbg !2470
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 4092, !dbg !2472
  %111 = load i32, ptr %110, align 4, !dbg !2472
  %112 = shl nsw i32 %109, 1, !dbg !2473
  %113 = tail call i32 @BtlUtil_Approach(i32 noundef %111, i32 noundef %112, i32 noundef 15) #11, !dbg !2474
  store i32 %113, ptr %110, align 4, !dbg !2475
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 4072, !dbg !2476
  %115 = load i32, ptr %114, align 4, !dbg !2476
  %116 = icmp sgt i32 %115, 0, !dbg !2478
  br i1 %116, label %117, label %122, !dbg !2479

117:                                              ; preds = %108
  %118 = add nsw i32 %115, -1, !dbg !2480
  store i32 %118, ptr %114, align 4, !dbg !2482
  %119 = tail call i32 @BtlChar_IsDead(ptr noundef nonnull %0) #11, !dbg !2483
  %120 = icmp eq i32 %119, 0, !dbg !2485
  br i1 %120, label %122, label %121, !dbg !2486

121:                                              ; preds = %117
  store i32 0, ptr %114, align 4, !dbg !2487
  br label %122, !dbg !2489

122:                                              ; preds = %117, %121, %108
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 4068, !dbg !2490
  %124 = load i32, ptr %123, align 4, !dbg !2490
  %125 = icmp sgt i32 %124, 0, !dbg !2492
  br i1 %125, label %126, label %128, !dbg !2493

126:                                              ; preds = %122
  %127 = add nsw i32 %124, -1, !dbg !2494
  store i32 %127, ptr %123, align 4, !dbg !2496
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #11, !dbg !2497
  br label %128, !dbg !2498

128:                                              ; preds = %126, %122
  %129 = getelementptr inbounds nuw i8, ptr %0, i64 3556, !dbg !2499
  %130 = load i32, ptr %129, align 4, !dbg !2499
  %131 = icmp sgt i32 %130, 0, !dbg !2501
  br i1 %131, label %132, label %137, !dbg !2502

132:                                              ; preds = %128
  %133 = and i32 %5, 4, !dbg !2503
  %134 = icmp eq i32 %133, 0, !dbg !2506
  br i1 %134, label %135, label %139, !dbg !2507

135:                                              ; preds = %132
  %136 = add nsw i32 %130, -1, !dbg !2508
  store i32 %136, ptr %129, align 4, !dbg !2510
  br label %139, !dbg !2511

137:                                              ; preds = %128
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !2512
  store i32 0, ptr %138, align 4, !dbg !2514
  br label %139

139:                                              ; preds = %132, %135, %137
  %140 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2515
  %141 = load i32, ptr %140, align 4, !dbg !2515
  %142 = tail call i32 @BtlCharApi_IsInTechnique(i32 noundef %141) #11, !dbg !2517
  %143 = icmp eq i32 %142, 0, !dbg !2518
  br i1 %143, label %144, label %150, !dbg !2519

144:                                              ; preds = %139
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 3648, !dbg !2520
  %146 = load i32, ptr %145, align 4, !dbg !2520
  %147 = icmp sgt i32 %146, 0, !dbg !2523
  br i1 %147, label %148, label %150, !dbg !2524

148:                                              ; preds = %144
  %149 = add nsw i32 %146, -1, !dbg !2525
  store i32 %149, ptr %145, align 4, !dbg !2527
  br label %150, !dbg !2528

150:                                              ; preds = %144, %148, %139
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !2529
  %152 = load i32, ptr %151, align 4, !dbg !2529
  %153 = icmp sgt i32 %152, 0, !dbg !2531
  br i1 %153, label %154, label %159, !dbg !2532

154:                                              ; preds = %150
  %155 = add nsw i32 %152, -1, !dbg !2533
  store i32 %155, ptr %151, align 4, !dbg !2535
  %156 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 19) #11, !dbg !2536
  %157 = icmp eq i32 %156, 0, !dbg !2538
  br i1 %157, label %158, label %159, !dbg !2539

158:                                              ; preds = %154
  store i32 0, ptr %151, align 4, !dbg !2540
  br label %159, !dbg !2542

159:                                              ; preds = %154, %158, %150
  %160 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #11, !dbg !2543
  %161 = addrspacecast ptr %160 to ptr addrspace(271), !dbg !2544
    #dbg_value(ptr addrspace(271) %161, !2295, !DIExpression(), !2321)
    #dbg_value(ptr %0, !318, !DIExpression(), !2545)
  %162 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !2547
  %163 = load i32, ptr %162, align 4, !dbg !2548
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 172, !dbg !2549
  switch i32 %163, label %168 [
    i32 15, label %165
    i32 62, label %165
    i32 88, label %165
    i32 176, label %165
    i32 177, label %165
  ], !dbg !2551

165:                                              ; preds = %159, %159, %159, %159, %159
  %166 = load float, ptr addrspace(271) %164, align 4, !dbg !2552
  %167 = tail call float @BtlUtil_MaxF(float noundef %166, float noundef 1.000000e+00) #11, !dbg !2553
  br label %168, !dbg !2554

168:                                              ; preds = %159, %165
  %169 = phi float [ %167, %165 ], [ 1.000000e+00, %159 ]
  store float %169, ptr addrspace(271) %164, align 4, !dbg !2549
  %170 = and i32 %5, 2064, !dbg !2555
  %171 = icmp eq i32 %170, 0, !dbg !2557
  br i1 %171, label %172, label %173, !dbg !2558

172:                                              ; preds = %168
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 29) #11, !dbg !2559
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 30) #11, !dbg !2561
  br label %173, !dbg !2562

173:                                              ; preds = %172, %168
  %174 = load i32, ptr %0, align 4, !dbg !2563
  %175 = tail call i32 @BattleSide_GetUnk200(i32 noundef %174) #11, !dbg !2565
  %176 = icmp eq i32 %175, 0, !dbg !2566
  br i1 %176, label %194, label %177, !dbg !2567

177:                                              ; preds = %173
  %178 = tail call i32 @Battle_GetMode() #11, !dbg !2568
  %179 = icmp eq i32 %178, 1, !dbg !2569
  br i1 %179, label %194, label %180, !dbg !2570

180:                                              ; preds = %177
  %181 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 308) #11, !dbg !2571
  %182 = icmp eq i32 %181, 0, !dbg !2572
  br i1 %182, label %183, label %194, !dbg !2573

183:                                              ; preds = %180
  %184 = tail call i32 @BtlMember_CountAlive(ptr noundef nonnull %0) #11, !dbg !2574
  %185 = icmp sgt i32 %184, 2, !dbg !2575
  br i1 %185, label %186, label %194, !dbg !2576

186:                                              ; preds = %183
  %187 = tail call i32 @BtlInput_IsPressed(ptr noundef nonnull %0, i32 noundef 33554432) #11, !dbg !2577
  %188 = icmp eq i32 %187, 0, !dbg !2580
  br i1 %188, label %190, label %189, !dbg !2581

189:                                              ; preds = %186
  tail call void @BtlMember_PrevSwitchTarget(ptr noundef nonnull %0) #11, !dbg !2582
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 228) #11, !dbg !2584
  br label %190, !dbg !2585

190:                                              ; preds = %189, %186
  %191 = tail call i32 @BtlInput_IsPressed(ptr noundef nonnull %0, i32 noundef 67108864) #11, !dbg !2586
  %192 = icmp eq i32 %191, 0, !dbg !2588
  br i1 %192, label %194, label %193, !dbg !2589

193:                                              ; preds = %190
  tail call void @BtlMember_NextSwitchTarget(ptr noundef nonnull %0) #11, !dbg !2590
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 229) #11, !dbg !2592
  br label %194, !dbg !2593

194:                                              ; preds = %190, %193, %183, %180, %177, %173
    #dbg_value(ptr %0, !318, !DIExpression(), !2594)
  %195 = load i32, ptr %162, align 4, !dbg !2596
  switch i32 %195, label %203 [
    i32 137, label %196
    i32 138, label %196
    i32 139, label %196
    i32 140, label %196
    i32 43, label %205
    i32 45, label %205
    i32 46, label %205
  ], !dbg !2597

196:                                              ; preds = %194, %194, %194, %194
  %197 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 8) #11, !dbg !2598
  %198 = icmp eq i32 %197, 0, !dbg !2601
  br i1 %198, label %205, label %199, !dbg !2602

199:                                              ; preds = %196
  %200 = getelementptr inbounds nuw i8, ptr %0, i64 3464, !dbg !2603
  %201 = load i32, ptr %200, align 4, !dbg !2605
  %202 = add nsw i32 %201, 1, !dbg !2606
  store i32 %202, ptr %200, align 4, !dbg !2607
  br label %205, !dbg !2608

203:                                              ; preds = %194
  %204 = getelementptr inbounds nuw i8, ptr %0, i64 3464, !dbg !2609
  store i32 0, ptr %204, align 4, !dbg !2610
  br label %205, !dbg !2611

205:                                              ; preds = %194, %194, %194, %196, %199, %203
  %206 = tail call i32 @BtlOpp_GetParamByte2(ptr noundef nonnull %0) #11, !dbg !2612
    #dbg_value(i32 %206, !2298, !DIExpression(), !2321)
  %207 = icmp eq i32 %206, 4, !dbg !2613
  br i1 %207, label %208, label %214, !dbg !2614

208:                                              ; preds = %205
  %209 = tail call i32 @BtlParam_GetUnk2(ptr noundef nonnull %0) #11, !dbg !2615
  %210 = icmp eq i32 %209, 4, !dbg !2616
  %211 = tail call float @BtlAnim_GetObjRate(ptr noundef nonnull %0) #11, !dbg !2617
  %212 = select i1 %210, float 2.000000e+00, float 3.000000e+00
  %213 = fmul float %211, %212, !dbg !2617
  tail call void @BtlAnim_SetObjRate(ptr noundef nonnull %0, float noundef %213) #11, !dbg !2617
  br label %214, !dbg !2618

214:                                              ; preds = %208, %205
    #dbg_value(ptr %0, !318, !DIExpression(), !2621)
  %215 = load i32, ptr %162, align 4, !dbg !2618
    #dbg_value(i32 %215, !365, !DIExpression(), !2622)
  %216 = add i32 %215, -307, !dbg !2624
  %217 = icmp ult i32 %216, -46, !dbg !2624
  br i1 %217, label %218, label %234, !dbg !2625

218:                                              ; preds = %214
    #dbg_value(i32 -1, !2297, !DIExpression(), !2321)
  %219 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 65536) #11, !dbg !2626
  %220 = icmp eq i32 %219, 0, !dbg !2629
  br i1 %220, label %221, label %231, !dbg !2630

221:                                              ; preds = %218
  %222 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 262144) #11, !dbg !2631
  %223 = icmp eq i32 %222, 0, !dbg !2634
  br i1 %223, label %224, label %231, !dbg !2635

224:                                              ; preds = %221
  %225 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 524288) #11, !dbg !2636
  %226 = icmp eq i32 %225, 0, !dbg !2638
  br i1 %226, label %227, label %231, !dbg !2639

227:                                              ; preds = %224
  %228 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %0, i32 noundef 131072) #11, !dbg !2640
  %229 = icmp eq i32 %228, 0, !dbg !2642
  %230 = select i1 %229, i32 -1, i32 4, !dbg !2643
  br label %231, !dbg !2643

231:                                              ; preds = %227, %224, %221, %218
  %232 = phi i32 [ -1, %218 ], [ %230, %227 ], [ 2, %221 ], [ 3, %224 ], !dbg !2644
    #dbg_value(i32 %232, !2297, !DIExpression(), !2321)
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 5520, !dbg !2645
  store i32 %232, ptr %233, align 4, !dbg !2646
  br label %234, !dbg !2647

234:                                              ; preds = %231, %214
  %235 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 6) #11, !dbg !2648
  %236 = icmp eq i32 %235, 0, !dbg !2650
  br i1 %236, label %241, label %237, !dbg !2651

237:                                              ; preds = %234
  %238 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 66) #11, !dbg !2652
  %239 = icmp eq i32 %238, 0, !dbg !2653
  br i1 %239, label %241, label %240, !dbg !2654

240:                                              ; preds = %237
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 87) #11, !dbg !2655
  br label %241, !dbg !2657

241:                                              ; preds = %240, %237, %234
  %242 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #11, !dbg !2658
  %243 = tail call i32 @BtlAnim_GetFlags(i32 noundef %242) #11, !dbg !2660
  %244 = and i32 %243, 2048, !dbg !2661
  %245 = icmp eq i32 %244, 0, !dbg !2662
  br i1 %245, label %260, label %246, !dbg !2663

246:                                              ; preds = %241
  %247 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 57) #11, !dbg !2664
  %248 = icmp eq i32 %247, 0, !dbg !2667
  br i1 %248, label %250, label %249, !dbg !2668

249:                                              ; preds = %246
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 87) #11, !dbg !2669
  br label %250, !dbg !2671

250:                                              ; preds = %249, %246
  %251 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #11, !dbg !2672
  %252 = getelementptr inbounds nuw i8, ptr %251, i64 40, !dbg !2674
  %253 = load i32, ptr %252, align 4, !dbg !2674
  %254 = icmp eq i32 %253, 0, !dbg !2675
  br i1 %254, label %260, label %255, !dbg !2676

255:                                              ; preds = %250
  %256 = tail call i32 @BtlAnim_GetPrevId(ptr noundef nonnull %0) #11, !dbg !2677
  %257 = tail call i32 @BtlAnim_GetFlags(i32 noundef %256) #11, !dbg !2679
  %258 = and i32 %257, 2048, !dbg !2680
  %259 = icmp eq i32 %258, 0, !dbg !2681
  br i1 %259, label %260, label %263, !dbg !2682

260:                                              ; preds = %241, %255, %250
  %261 = phi i32 [ 4, %255 ], [ 0, %250 ], [ 0, %241 ]
  %262 = getelementptr inbounds nuw i8, ptr %0, i64 4096, !dbg !2683
  store i32 %261, ptr %262, align 4, !dbg !2683
  br label %263, !dbg !2684

263:                                              ; preds = %260, %255
  %264 = tail call i32 @BtlChar_IsDead(ptr noundef nonnull %0) #11, !dbg !2684
  %265 = icmp eq i32 %264, 0, !dbg !2686
  br i1 %265, label %272, label %266, !dbg !2687

266:                                              ; preds = %263
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !2688
  %268 = load i32, ptr addrspace(271) %267, align 4, !dbg !2688
  %269 = and i32 %268, 262144, !dbg !2689
  %270 = icmp eq i32 %269, 0, !dbg !2690
  br i1 %270, label %272, label %271, !dbg !2691

271:                                              ; preds = %266
  tail call void @BtlObj_SetColorMode(ptr noundef %2, i32 noundef 2, i32 noundef 0) #11, !dbg !2692
  br label %272, !dbg !2694

272:                                              ; preds = %271, %266, %263
  %273 = tail call i32 @Battle_GetMode() #11, !dbg !2695
  %274 = icmp eq i32 %273, 1, !dbg !2697
  br i1 %274, label %275, label %281, !dbg !2698

275:                                              ; preds = %272
  %276 = getelementptr inbounds nuw i8, ptr %0, i64 5504, !dbg !2699
  %277 = load i32, ptr %276, align 4, !dbg !2699
  %278 = icmp sgt i32 %277, 0, !dbg !2700
  br i1 %278, label %279, label %281, !dbg !2701

279:                                              ; preds = %275
  %280 = add nsw i32 %277, -1, !dbg !2702
  store i32 %280, ptr %276, align 4, !dbg !2704
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 286) #11, !dbg !2705
  br label %281, !dbg !2706

281:                                              ; preds = %279, %275, %272
  %282 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2707
  %283 = load i32, ptr %282, align 4, !dbg !2708
  %284 = add nsw i32 %283, 1, !dbg !2709
  store i32 %284, ptr %282, align 4, !dbg !2710
  br label %285, !dbg !2711

285:                                              ; preds = %12, %281
  ret void, !dbg !2712
}

; Function Attrs: noimplicitfloat
declare !dbg !2713 dso_local void @BtlMove_ApplyImpulse(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2714 dso_local void @BtlMove_UpdateHoverOffset(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2715 dso_local void @BtlMove_UpdateDefenseTimers(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2716 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2717 dso_local i32 @BtlChar_TestPrevFlag(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2718 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2719 dso_local void @BtlChar_SetSmallVibration(ptr noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2720 dso_local i32 @BtlUtil_Approach(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2723 dso_local float @BtlUtil_MaxF(float noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2726 dso_local i32 @BtlMember_CountAlive(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2727 dso_local void @BtlMember_PrevSwitchTarget(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2728 dso_local void @BtlMember_NextSwitchTarget(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2729 dso_local i32 @BtlOpp_GetParamByte2(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2730 dso_local i32 @BtlParam_GetUnk2(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2731 dso_local float @BtlAnim_GetObjRate(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2732 dso_local void @BtlAnim_SetObjRate(ptr noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2733 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2734 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2737 dso_local i32 @BtlAnim_GetPrevId(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_Update(ptr noundef %0) local_unnamed_addr #6 !dbg !2738 {
    #dbg_value(ptr %0, !2740, !DIExpression(), !2749)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !2750
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2751
    #dbg_value(ptr addrspace(271) %3, !2741, !DIExpression(), !2749)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gBtlActHandlers to ptr addrspace(271)), !2742, !DIExpression(), !2749)
  tail call void @BtlChar_SetStage(ptr noundef %0, i32 noundef 4) #11, !dbg !2752
  %4 = load i32, ptr %0, align 4, !dbg !2753
  %5 = tail call i32 @Port_FighterObjId(i32 noundef %4) #11, !dbg !2754
    #dbg_value(i32 %5, !2745, !DIExpression(), !2755)
  %6 = load i32, ptr %0, align 4, !dbg !2756
    #dbg_value(i32 %6, !2748, !DIExpression(), !2755)
  %7 = tail call i32 @Port_Case07ConsumeRelease(i32 noundef %6, i32 noundef %5) #11, !dbg !2757
  %8 = icmp eq i32 %7, 0, !dbg !2758
  br i1 %8, label %9, label %13, !dbg !2759

9:                                                ; preds = %1
  %10 = load i32, ptr %0, align 4, !dbg !2760
  %11 = tail call i32 @Port_GrabInterrupted(i32 noundef %10) #11, !dbg !2761
  %12 = icmp eq i32 %11, 0, !dbg !2762
  br i1 %12, label %19, label %13, !dbg !2763

13:                                               ; preds = %9, %1
    #dbg_value(ptr %0, !294, !DIExpression(), !2764)
    #dbg_value(i32 0, !295, !DIExpression(), !2764)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2388
    #dbg_value(i32 0, !295, !DIExpression(), !2764)
    #dbg_value(i64 0, !295, !DIExpression(), !2764)
  store i32 -1, ptr %14, align 4, !dbg !2767
    #dbg_value(i64 1, !295, !DIExpression(), !2764)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 2392, !dbg !2768
  store i32 -1, ptr %15, align 4, !dbg !2769
    #dbg_value(i64 2, !295, !DIExpression(), !2764)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 2396, !dbg !2768
  store i32 -1, ptr %16, align 4, !dbg !2770
    #dbg_value(i64 3, !295, !DIExpression(), !2764)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 2400, !dbg !2768
  store i32 -1, ptr %17, align 4, !dbg !2771
    #dbg_value(i64 4, !295, !DIExpression(), !2764)
    #dbg_value(ptr %0, !251, !DIExpression(), !2772)
    #dbg_value(i32 11, !252, !DIExpression(), !2772)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !2774
  store i32 11, ptr %18, align 4, !dbg !2775
  br label %26, !dbg !2776

19:                                               ; preds = %9
  %20 = load i32, ptr addrspace(271) %3, align 4, !dbg !2777
  %21 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gBtlActHandlers to ptr addrspace(271)), i32 %20, !dbg !2779
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2779
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !2780
  br i1 %23, label %26, label %24, !dbg !2781

24:                                               ; preds = %19
  %p32fix.1 = addrspacecast ptr addrspace(271) %22 to ptr
  %25 = tail call i32 %p32fix.1(ptr noundef nonnull %0, i32 noundef 2) #11, !dbg !2782
  br label %26, !dbg !2784

26:                                               ; preds = %19, %24, %13
  tail call void @BtlAct_CheckForced(ptr noundef nonnull %0) #13, !dbg !2785
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2786
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2786
  %29 = icmp eq i32 %28, -1, !dbg !2788
  br i1 %29, label %73, label %30, !dbg !2789

30:                                               ; preds = %26
  %31 = load i32, ptr addrspace(271) %3, align 4, !dbg !2790
  %32 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gBtlActHandlers to ptr addrspace(271)), i32 %31, !dbg !2793
  %33 = load ptr addrspace(271), ptr addrspace(271) %32, align 4, !dbg !2793
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !2794
  br i1 %34, label %37, label %35, !dbg !2795

35:                                               ; preds = %30
  %p32fix.2 = addrspacecast ptr addrspace(271) %33 to ptr
  %36 = tail call i32 %p32fix.2(ptr noundef nonnull %0, i32 noundef 3) #11, !dbg !2796
  br label %37, !dbg !2798

37:                                               ; preds = %35, %30
  %38 = load i32, ptr %0, align 4, !dbg !2799
  tail call void @Port_GrabClearInterruption(i32 noundef %38) #11, !dbg !2800
  tail call void @BtlChar_ApplyRootYaw(ptr noundef nonnull %0) #11, !dbg !2801
  %39 = load i32, ptr addrspace(271) %27, align 4, !dbg !2802
  store i32 %39, ptr addrspace(271) %3, align 4, !dbg !2803
  store i32 -1, ptr addrspace(271) %27, align 4, !dbg !2804
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2805
  %41 = tail call ptr @memset(ptr noundef nonnull %40, i32 noundef 0, i32 noundef 80) #11, !dbg !2806
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !2807
  store i32 0, ptr %42, align 4, !dbg !2808
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !2809
  store i32 0, ptr %43, align 4, !dbg !2810
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 3452, !dbg !2811
  store i32 0, ptr %44, align 4, !dbg !2812
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 3460, !dbg !2813
  store i32 0, ptr %45, align 4, !dbg !2814
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 3564, !dbg !2815
  store i32 0, ptr %46, align 4, !dbg !2816
  %47 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 221) #11, !dbg !2817
  %48 = icmp eq i32 %47, 0, !dbg !2819
  br i1 %48, label %49, label %50, !dbg !2820

49:                                               ; preds = %37
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #11, !dbg !2821
  br label %50, !dbg !2823

50:                                               ; preds = %49, %37
    #dbg_value(ptr %0, !346, !DIExpression(), !2824)
    #dbg_value(i32 0, !347, !DIExpression(), !2824)
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 2388
    #dbg_value(i32 0, !347, !DIExpression(), !2824)
    #dbg_value(i64 0, !347, !DIExpression(), !2824)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 2392, !dbg !2826
  %53 = load i32, ptr %52, align 4, !dbg !2827
  store i32 %53, ptr %51, align 4, !dbg !2828
    #dbg_value(i64 1, !347, !DIExpression(), !2824)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 2396, !dbg !2826
  %55 = load i32, ptr %54, align 4, !dbg !2829
  store i32 %55, ptr %52, align 4, !dbg !2830
    #dbg_value(i64 2, !347, !DIExpression(), !2824)
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 2400, !dbg !2826
  %57 = load i32, ptr %56, align 4, !dbg !2831
  store i32 %57, ptr %54, align 4, !dbg !2832
    #dbg_value(i64 3, !347, !DIExpression(), !2824)
  store i32 -1, ptr %56, align 4, !dbg !2833
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 129, i32 noundef 132) #11, !dbg !2834
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 91, i32 noundef 93) #11, !dbg !2835
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 221, i32 noundef 221) #11, !dbg !2836
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 3912, !dbg !2837
  store i32 0, ptr %58, align 4, !dbg !2838
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 8) #11, !dbg !2839
    #dbg_value(ptr %0, !1462, !DIExpression(), !2840)
  %59 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 148) #11, !dbg !2842
  %60 = icmp eq i32 %59, 0, !dbg !2843
  br i1 %60, label %66, label %61, !dbg !2844

61:                                               ; preds = %50
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !2845
  %63 = load float, ptr %62, align 4, !dbg !2845
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !2846
  %65 = load float, ptr %64, align 4, !dbg !2846
  tail call void @BtlMove_SetHeading(ptr noundef nonnull %0, float noundef %63, float noundef %65) #11, !dbg !2847
  br label %66, !dbg !2848

66:                                               ; preds = %50, %61
  %67 = load i32, ptr addrspace(271) %3, align 4, !dbg !2849
  %68 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) addrspacecast (ptr @gBtlActHandlers to ptr addrspace(271)), i32 %67, !dbg !2851
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !2851
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !2852
  br i1 %70, label %74, label %71, !dbg !2853

71:                                               ; preds = %66
  %p32fix.3 = addrspacecast ptr addrspace(271) %69 to ptr
  %72 = tail call i32 %p32fix.3(ptr noundef nonnull %0, i32 noundef 0) #11, !dbg !2854
  br label %74, !dbg !2856

73:                                               ; preds = %26
  tail call void @BtlAnim_FlushRequest(ptr noundef nonnull %0) #11, !dbg !2857
  tail call void @BtlAnim_FlushRequestKeep(ptr noundef nonnull %0) #11, !dbg !2859
  tail call void @BtlAnim_FlushSubToMain(ptr noundef nonnull %0) #11, !dbg !2860
  tail call void @BtlChar_ApplyRootYaw(ptr noundef nonnull %0) #11, !dbg !2861
  br label %74

74:                                               ; preds = %66, %71, %73
  tail call void @BtlChar_SetStage(ptr noundef nonnull %0, i32 noundef 5) #11, !dbg !2862
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 2416, !dbg !2863
  store i32 0, ptr %75, align 4, !dbg !2864
  %76 = load i32, ptr addrspace(271) %3, align 4, !dbg !2865
  %77 = sext i32 %76 to i64, !dbg !2867
  %78 = getelementptr inbounds ptr addrspace(271), ptr @gBtlActHandlers, i64 %77, !dbg !2867
  %79 = load ptr addrspace(271), ptr %78, align 4, !dbg !2867
  %80 = icmp eq ptr addrspace(271) %79, null, !dbg !2868
  br i1 %80, label %83, label %81, !dbg !2869

81:                                               ; preds = %74
  %p32fix.4 = addrspacecast ptr addrspace(271) %79 to ptr
  %82 = tail call i32 %p32fix.4(ptr noundef nonnull %0, i32 noundef 1) #11, !dbg !2870
  br label %83, !dbg !2872

83:                                               ; preds = %81, %74
  tail call void @BtlAct_UpdateGauges(ptr noundef nonnull %0) #13, !dbg !2873
  tail call void @BtlAct_UpdateTimers(ptr noundef nonnull %0) #13, !dbg !2874
  ret void, !dbg !2875
}

; Function Attrs: noimplicitfloat
declare !dbg !2876 dso_local void @BtlChar_SetStage(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2877 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2880 dso_local i32 @Port_Case07ConsumeRelease(i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2883 dso_local i32 @Port_GrabInterrupted(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2885 dso_local void @Port_GrabClearInterruption(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2888 dso_local void @BtlChar_ApplyRootYaw(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2889 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2892 dso_local void @ChrCam_EndCut(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2893 dso_local void @BtlChar_ClearFlagRange(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2894 dso_local void @BtlAnim_FlushRequest(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2895 dso_local void @BtlAnim_FlushRequestKeep(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2896 dso_local void @BtlAnim_FlushSubToMain(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action01(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2897 {
    #dbg_value(ptr %0, !2899, !DIExpression(), !2917)
    #dbg_value(i32 %1, !2900, !DIExpression(), !2917)
  switch i32 %1, label %37 [
    i32 0, label %3
    i32 1, label %4
    i32 2, label %32
  ], !dbg !2918

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 384, float noundef 0.000000e+00) #11, !dbg !2920
  br label %37, !dbg !2922

4:                                                ; preds = %2
  %5 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #11, !dbg !2923
  switch i32 %5, label %9 [
    i32 384, label %6
    i32 385, label %8
  ], !dbg !2924

6:                                                ; preds = %4
  %7 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 385, float noundef 0.000000e+00, i32 noundef 0) #11, !dbg !2925
  br label %9, !dbg !2927

8:                                                ; preds = %4
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #11, !dbg !2928
  br label %9, !dbg !2929

9:                                                ; preds = %4, %8, %6
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #11, !dbg !2930
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #11, !dbg !2931
  %10 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #11, !dbg !2932
    #dbg_value(ptr addrspace(271) poison, !2901, !DIExpression(), !2917)
  %11 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %10, i64 noundef 512, i32 noundef 0, i32 noundef 0) #11, !dbg !2933
    #dbg_value(float poison, !2902, !DIExpression(), !2917)
  %12 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %10, i64 noundef 1024, i32 noundef 0, i32 noundef 0) #11, !dbg !2934
  %13 = sitofp i32 %12 to float, !dbg !2935
    #dbg_value(float %13, !2903, !DIExpression(), !2917)
  %14 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #11, !dbg !2936
    #dbg_value(float %14, !2904, !DIExpression(), !2917)
  %15 = icmp sgt i32 %11, -1, !dbg !2937
  %16 = sitofp i32 %11 to float
    #dbg_value(float %16, !2902, !DIExpression(), !2917)
  %17 = fcmp ogt float %14, %16
  %18 = select i1 %15, i1 %17, i1 false, !dbg !2938
  br i1 %18, label %19, label %25, !dbg !2938

19:                                               ; preds = %9
  %20 = icmp slt i32 %12, 0, !dbg !2939
  %21 = fcmp olt float %14, %13
  %22 = select i1 %20, i1 true, i1 %21, !dbg !2940
  br i1 %22, label %23, label %27, !dbg !2940

23:                                               ; preds = %19
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 7) #11, !dbg !2941
  %24 = tail call i32 @BtlParam_GetChargeLoopSound(ptr noundef %0) #11, !dbg !2942
    #dbg_value(i32 %24, !2905, !DIExpression(), !2943)
    #dbg_value(ptr %0, !2911, !DIExpression(), !2943)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %24) #11, !dbg !2944
  br label %25, !dbg !2945

25:                                               ; preds = %23, %9
  %26 = icmp sgt i32 %12, -1, !dbg !2946
  br i1 %26, label %27, label %37, !dbg !2947

27:                                               ; preds = %19, %25
  %28 = tail call i32 @BtlAnim_PassedFrame(ptr noundef %0, float noundef %13) #11, !dbg !2948
  %29 = icmp eq i32 %28, 0, !dbg !2949
  br i1 %29, label %37, label %30, !dbg !2950

30:                                               ; preds = %27
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 7) #11, !dbg !2951
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 65) #11, !dbg !2952
  %31 = tail call i32 @BtlParam_GetMaxPowerSound(ptr noundef %0) #11, !dbg !2953
    #dbg_value(i32 %31, !2912, !DIExpression(), !2954)
    #dbg_value(ptr %0, !2916, !DIExpression(), !2954)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %31) #11, !dbg !2955
  br label %37, !dbg !2956

32:                                               ; preds = %2
  %33 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 240) #11, !dbg !2957
  %34 = icmp eq i32 %33, 0, !dbg !2961
  br i1 %34, label %37, label %35, !dbg !2962

35:                                               ; preds = %32
    #dbg_value(ptr %0, !251, !DIExpression(), !2963)
    #dbg_value(i32 11, !252, !DIExpression(), !2963)
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !2966
  store i32 11, ptr %36, align 4, !dbg !2967
  br label %37, !dbg !2968

37:                                               ; preds = %30, %27, %25, %3, %2, %32, %35
  ret i32 undef, !dbg !2969
}

; Function Attrs: noimplicitfloat
declare !dbg !2970 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2973 dso_local i32 @BtlAnim_AdvanceThen(ptr noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2976 dso_local void @BtlAnim_AdvanceLoop(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2977 dso_local void @BtlMove_Step(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2980 dso_local void @BtlMove_ApplyGravity(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2981 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2986 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2987 dso_local i32 @BtlParam_GetChargeLoopSound(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2988 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2989 dso_local i32 @BtlAnim_PassedFrame(ptr noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !2992 dso_local i32 @BtlParam_GetMaxPowerSound(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action02(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !2993 {
    #dbg_value(ptr %0, !2995, !DIExpression(), !2998)
    #dbg_value(i32 %1, !2996, !DIExpression(), !2998)
  switch i32 %1, label %22 [
    i32 0, label %3
    i32 1, label %16
  ], !dbg !2999

3:                                                ; preds = %2
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #11, !dbg !3001
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3003
    #dbg_value(ptr addrspace(271) %5, !2997, !DIExpression(), !2998)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 386, float noundef 0x3FC3333320000000) #11, !dbg !3004
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 243) #11, !dbg !3005
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #11, !dbg !3006
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3007
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 152, !dbg !3008
  store float 0.000000e+00, ptr %7, align 4, !dbg !3009
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3010
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 156, !dbg !3011
  store float 0.000000e+00, ptr %9, align 4, !dbg !3012
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !3013
  store i32 0, ptr %10, align 4, !dbg !3014
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2624, !dbg !3015
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !3015
  %13 = and i32 %12, 262144, !dbg !3017
  %14 = icmp eq i32 %13, 0, !dbg !3018
  br i1 %14, label %22, label %15, !dbg !3019

15:                                               ; preds = %3
  tail call void @BtlObj_SetColorMode(ptr noundef %4, i32 noundef 2, i32 noundef 0) #11, !dbg !3020
  br label %22, !dbg !3022

16:                                               ; preds = %2
  %17 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #11, !dbg !3023
  switch i32 %17, label %21 [
    i32 386, label %18
    i32 387, label %20
  ], !dbg !3026

18:                                               ; preds = %16
  %19 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 387, float noundef 0.000000e+00, i32 noundef 0) #11, !dbg !3027
  br label %21, !dbg !3029

20:                                               ; preds = %16
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #11, !dbg !3030
  br label %21, !dbg !3031

21:                                               ; preds = %16, %20, %18
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #11, !dbg !3032
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #11, !dbg !3033
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #11, !dbg !3034
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #11, !dbg !3035
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #11, !dbg !3036
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #11, !dbg !3037
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #11, !dbg !3038
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #11, !dbg !3039
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #11, !dbg !3040
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #11, !dbg !3041
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #11, !dbg !3042
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 59) #11, !dbg !3043
  br label %22, !dbg !3044

22:                                               ; preds = %15, %3, %2, %21
  ret i32 undef, !dbg !3045
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action03(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !3046 {
    #dbg_value(ptr %0, !3048, !DIExpression(), !3050)
    #dbg_value(i32 %1, !3049, !DIExpression(), !3050)
  switch i32 %1, label %12 [
    i32 0, label %3
    i32 1, label %10
  ], !dbg !3051

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 388, float noundef 0x3FC3333320000000) #11, !dbg !3053
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 243) #11, !dbg !3055
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #11, !dbg !3056
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3057
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 152, !dbg !3058
  store float 0.000000e+00, ptr %5, align 4, !dbg !3059
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3060
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 156, !dbg !3061
  store float 0.000000e+00, ptr %7, align 4, !dbg !3062
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4088, !dbg !3063
  store i32 0, ptr %8, align 4, !dbg !3064
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4092, !dbg !3065
  store i32 0, ptr %9, align 4, !dbg !3066
  br label %12, !dbg !3067

10:                                               ; preds = %2
  %11 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #11, !dbg !3069
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #11, !dbg !3071
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #11, !dbg !3072
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #11, !dbg !3073
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #11, !dbg !3074
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #11, !dbg !3075
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #11, !dbg !3076
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #11, !dbg !3077
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 293) #11, !dbg !3078
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 187) #11, !dbg !3079
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #11, !dbg !3080
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 298) #11, !dbg !3081
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 20) #11, !dbg !3082
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 59) #11, !dbg !3083
  br label %12, !dbg !3084

12:                                               ; preds = %3, %2, %10
  ret i32 undef, !dbg !3085
}

; Function Attrs: noimplicitfloat
declare !dbg !3086 dso_local i32 @BtlAnim_Advance(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action04(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !3087 {
    #dbg_value(ptr %0, !3089, !DIExpression(), !3115)
    #dbg_value(i32 %1, !3090, !DIExpression(), !3115)
  switch i32 %1, label %110 [
    i32 0, label %3
    i32 1, label %22
    i32 2, label %64
    i32 3, label %87
  ], !dbg !3116

3:                                                ; preds = %2
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 5456, !dbg !3118
  %5 = load i32, ptr %4, align 4, !dbg !3120
    #dbg_value(i32 %5, !3091, !DIExpression(), !3115)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 5460, !dbg !3121
  %7 = load float, ptr %6, align 4, !dbg !3122
    #dbg_value(float %7, !3092, !DIExpression(), !3115)
    #dbg_value(ptr %0, !332, !DIExpression(), !3123)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !3126
  %9 = load i32, ptr %8, align 4, !dbg !3127
  %10 = icmp eq i32 %9, 4, !dbg !3128
  %11 = select i1 %10, float %7, float 0.000000e+00, !dbg !3129
    #dbg_value(float %11, !3092, !DIExpression(), !3115)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %5, float noundef %11) #11, !dbg !3130
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3131
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 152, !dbg !3132
  store float 0.000000e+00, ptr %13, align 4, !dbg !3133
  %14 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3134
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 156, !dbg !3135
  store float 0.000000e+00, ptr %15, align 4, !dbg !3136
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 41) #11, !dbg !3137
    #dbg_value(ptr %0, !1440, !DIExpression(), !3138)
  %16 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 152) #11, !dbg !3140
  %17 = icmp eq i32 %16, 0, !dbg !3141
  br i1 %17, label %20, label %18, !dbg !3142

18:                                               ; preds = %3
  %19 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #11, !dbg !3143
    #dbg_value(ptr addrspace(271) poison, !1441, !DIExpression(), !3138)
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 152) #11, !dbg !3144
  tail call void @BtlObj_SetColorMode(ptr noundef %19, i32 noundef 2, i32 noundef 0) #11, !dbg !3145
  tail call void @BtlStat_EndKind4(ptr noundef nonnull %0) #11, !dbg !3146
  br label %20, !dbg !3147

20:                                               ; preds = %3, %18
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 190) #11, !dbg !3148
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !3149
  store i32 0, ptr %21, align 4, !dbg !3150
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 250) #11, !dbg !3151
  br label %110, !dbg !3152

22:                                               ; preds = %2
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 5464, !dbg !3153
  %24 = load i32, ptr %23, align 4, !dbg !3154
  switch i32 %24, label %28 [
    i32 0, label %25
    i32 1, label %27
  ], !dbg !3155

25:                                               ; preds = %22
  %26 = tail call i32 @BtlAnim_Advance(ptr noundef nonnull %0, i32 noundef 0) #11, !dbg !3156
  br label %28, !dbg !3158

27:                                               ; preds = %22
  tail call void @BtlAnim_AdvanceLoop(ptr noundef nonnull %0, i32 noundef 0) #11, !dbg !3159
  br label %28, !dbg !3160

28:                                               ; preds = %22, %27, %25
  %29 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #11, !dbg !3161
  %30 = getelementptr inbounds nuw i8, ptr %29, i64 112, !dbg !3162
  tail call void @Vec4_SetZero(ptr noundef nonnull %30) #11, !dbg !3163
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 2416, !dbg !3164
  store i32 1, ptr %31, align 4, !dbg !3165
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 63) #11, !dbg !3166
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 296) #11, !dbg !3167
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 66) #11, !dbg !3168
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 67) #11, !dbg !3169
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #11, !dbg !3170
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #11, !dbg !3171
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #11, !dbg !3172
  %32 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 254) #11, !dbg !3173
  %33 = icmp eq i32 %32, 0, !dbg !3175
  br i1 %33, label %35, label %34, !dbg !3176

34:                                               ; preds = %28
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 19) #11, !dbg !3177
  br label %35, !dbg !3179

35:                                               ; preds = %34, %28
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 255) #11, !dbg !3180
  %37 = icmp eq i32 %36, 0, !dbg !3182
  br i1 %37, label %39, label %38, !dbg !3183

38:                                               ; preds = %35
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 20) #11, !dbg !3184
  br label %39, !dbg !3186

39:                                               ; preds = %38, %35
  %40 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 256) #11, !dbg !3187
  %41 = icmp eq i32 %40, 0, !dbg !3189
  br i1 %41, label %43, label %42, !dbg !3190

42:                                               ; preds = %39
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 48) #11, !dbg !3191
  br label %43, !dbg !3193

43:                                               ; preds = %42, %39
  %44 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 257) #11, !dbg !3194
  %45 = icmp eq i32 %44, 0, !dbg !3195
  br i1 %45, label %48, label %46, !dbg !3196

46:                                               ; preds = %43
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 7) #11, !dbg !3197
  %47 = tail call i32 @BtlParam_GetChargeLoopSound(ptr noundef nonnull %0) #11, !dbg !3198
    #dbg_value(i32 %47, !3094, !DIExpression(), !3199)
    #dbg_value(ptr %0, !3100, !DIExpression(), !3199)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %47) #11, !dbg !3200
  br label %48, !dbg !3201

48:                                               ; preds = %46, %43
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 258) #11, !dbg !3202
  %50 = icmp eq i32 %49, 0, !dbg !3203
  br i1 %50, label %53, label %51, !dbg !3204

51:                                               ; preds = %48
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 258) #11, !dbg !3205
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 257) #11, !dbg !3206
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 7) #11, !dbg !3207
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 8) #11, !dbg !3208
  %52 = tail call i32 @BtlParam_GetMaxPowerSound(ptr noundef nonnull %0) #11, !dbg !3209
    #dbg_value(i32 %52, !3101, !DIExpression(), !3210)
    #dbg_value(ptr %0, !3105, !DIExpression(), !3210)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %52) #11, !dbg !3211
  br label %53, !dbg !3212

53:                                               ; preds = %51, %48
    #dbg_value(ptr %0, !518, !DIExpression(), !3213)
    #dbg_value(ptr %0, !485, !DIExpression(), !3216)
  %54 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #11, !dbg !3218
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 180, !dbg !3219
  %56 = load float, ptr %55, align 4, !dbg !3220
    #dbg_value(float %56, !519, !DIExpression(), !3213)
  %57 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #11, !dbg !3221
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 4, !dbg !3222
  %59 = load float, ptr %58, align 4, !dbg !3222
  %60 = fsub float %56, %59, !dbg !3223
  %61 = fcmp ogt float %60, 5.000000e+00, !dbg !3224
  %62 = select i1 %61, i32 58, i32 59
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef %62) #11, !dbg !3225
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 5504, !dbg !3226
  store i32 3, ptr %63, align 4, !dbg !3227
  br label %110, !dbg !3228

64:                                               ; preds = %2
  %65 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 250) #11, !dbg !3229
  %66 = icmp eq i32 %65, 0, !dbg !3231
  br i1 %66, label %69, label %67, !dbg !3232

67:                                               ; preds = %64
    #dbg_value(ptr %0, !251, !DIExpression(), !3233)
    #dbg_value(i32 4, !252, !DIExpression(), !3233)
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !3236
  store i32 4, ptr %68, align 4, !dbg !3237
  br label %69, !dbg !3238

69:                                               ; preds = %67, %64
  %70 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 251) #11, !dbg !3239
  %71 = icmp eq i32 %70, 0, !dbg !3240
  br i1 %71, label %110, label %72, !dbg !3241

72:                                               ; preds = %69
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 5456, !dbg !3242
  %74 = load i32, ptr %73, align 4, !dbg !3242
  %75 = tail call i32 @BtlAnim_GetFlags(i32 noundef %74) #11, !dbg !3244
  %76 = and i32 %75, 2048, !dbg !3245
  %77 = icmp eq i32 %76, 0, !dbg !3246
  %78 = select i1 %77, i32 11, i32 216, !dbg !3247
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !3248
  store i32 %78, ptr %79, align 4, !dbg !3250
  %80 = tail call i32 @BtlAct_CheckStoryForced(ptr noundef nonnull %0) #11, !dbg !3251
  %81 = icmp eq i32 %80, 0, !dbg !3252
  br i1 %81, label %110, label %82, !dbg !3253

82:                                               ; preds = %72
    #dbg_value(ptr %0, !339, !DIExpression(), !3254)
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 2388, !dbg !3256
  %84 = load i32, ptr %83, align 4, !dbg !3257
    #dbg_value(i32 %84, !3106, !DIExpression(), !3258)
    #dbg_value(ptr %0, !3114, !DIExpression(), !3258)
    #dbg_value(ptr %0, !251, !DIExpression(), !3259)
    #dbg_value(i32 %84, !252, !DIExpression(), !3259)
  %85 = icmp eq i32 %84, -1, !dbg !3261
  br i1 %85, label %110, label %86, !dbg !3262

86:                                               ; preds = %82
  store i32 %84, ptr %79, align 4, !dbg !3263
  br label %110, !dbg !3264

87:                                               ; preds = %2
    #dbg_value(ptr %0, !325, !DIExpression(), !3265)
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !3270
  %89 = load i32, ptr %88, align 4, !dbg !3271
  %90 = icmp eq i32 %89, 4, !dbg !3272
  br i1 %90, label %110, label %91, !dbg !3273

91:                                               ; preds = %87
    #dbg_value(ptr %0, !518, !DIExpression(), !3274)
    #dbg_value(ptr %0, !485, !DIExpression(), !3278)
  %92 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #11, !dbg !3280
  %93 = getelementptr inbounds nuw i8, ptr %92, i64 180, !dbg !3281
  %94 = load float, ptr %93, align 4, !dbg !3282
    #dbg_value(float %94, !519, !DIExpression(), !3274)
  %95 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #11, !dbg !3283
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 4, !dbg !3284
  %97 = load float, ptr %96, align 4, !dbg !3284
  %98 = fsub float %94, %97, !dbg !3285
  %99 = fcmp olt float %98, 5.000000e+00, !dbg !3286
  br i1 %99, label %100, label %107, !dbg !3287

100:                                              ; preds = %91
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 15) #11, !dbg !3288
  %101 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #11, !dbg !3290
  %102 = addrspacecast ptr %101 to ptr addrspace(271), !dbg !3291
    #dbg_value(ptr addrspace(271) %102, !3093, !DIExpression(), !3115)
  %103 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3292
  %104 = load i32, ptr %103, align 4, !dbg !3292
  %105 = tail call float @BtlCharApi_GetGroundY(i32 noundef %104) #11, !dbg !3293
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 4, !dbg !3294
  store float %105, ptr addrspace(271) %106, align 4, !dbg !3295
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 14) #11, !dbg !3296
  br label %108, !dbg !3297

107:                                              ; preds = %91
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #11, !dbg !3298
  br label %108

108:                                              ; preds = %107, %100
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 254) #11, !dbg !3300
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 255) #11, !dbg !3301
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 257) #11, !dbg !3302
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 258) #11, !dbg !3303
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 256) #11, !dbg !3304
  %109 = tail call i32 @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 55) #11, !dbg !3305
  br label %110, !dbg !3306

110:                                              ; preds = %72, %69, %82, %86, %53, %20, %87, %2, %108
  %111 = phi i32 [ %109, %108 ], [ undef, %2 ], [ undef, %20 ], [ undef, %53 ], [ undef, %87 ], [ undef, %86 ], [ undef, %82 ], [ undef, %69 ], [ undef, %72 ]
  ret i32 %111, !dbg !3307
}

; Function Attrs: noimplicitfloat
declare !dbg !3308 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !3311 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !3312 dso_local float @BtlCharApi_GetGroundY(i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_Action05(ptr noundef %0, i32 noundef %1) local_unnamed_addr #6 !dbg !3313 {
    #dbg_value(ptr %0, !3315, !DIExpression(), !3337)
    #dbg_value(i32 %1, !3316, !DIExpression(), !3337)
  switch i32 %1, label %49 [
    i32 0, label %3
    i32 1, label %4
  ], !dbg !3338

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 24, float noundef 0x3FC3333320000000) #11, !dbg !3340
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 36) #11, !dbg !3342
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #11, !dbg !3343
  br label %49, !dbg !3344

4:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !3317, !DIExpression(), !3337)
    #dbg_value(i32 1, !3318, !DIExpression(), !3337)
    #dbg_value(i32 1, !3319, !DIExpression(), !3337)
  %5 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #11, !dbg !3345
  switch i32 %5, label %33 [
    i32 24, label %6
    i32 25, label %9
    i32 26, label %23
  ], !dbg !3346

6:                                                ; preds = %4
  %7 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 25, float noundef 0x3FC9999980000000, i32 noundef 0) #11, !dbg !3347
  %8 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #11, !dbg !3348
    #dbg_value(float %8, !3317, !DIExpression(), !3337)
    #dbg_value(i32 0, !3318, !DIExpression(), !3337)
  br label %36, !dbg !3349

9:                                                ; preds = %4
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #11, !dbg !3350
  %10 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #11, !dbg !3351
  %11 = icmp eq i32 %10, 0, !dbg !3352
  br i1 %11, label %33, label %12, !dbg !3353

12:                                               ; preds = %9
  %13 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #11, !dbg !3354
    #dbg_value(i32 %13, !3320, !DIExpression(), !3355)
    #dbg_value(ptr %0, !3327, !DIExpression(), !3355)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %13) #11, !dbg !3356
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 209) #11, !dbg !3357
    #dbg_value(ptr %0, !518, !DIExpression(), !3358)
    #dbg_value(ptr %0, !485, !DIExpression(), !3361)
  %14 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3363
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 180, !dbg !3364
  %16 = load float, ptr %15, align 4, !dbg !3365
    #dbg_value(float %16, !519, !DIExpression(), !3358)
  %17 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3366
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !3367
  %19 = load float, ptr %18, align 4, !dbg !3367
  %20 = fsub float %16, %19, !dbg !3368
  %21 = fcmp olt float %20, 2.000000e+01, !dbg !3369
  br i1 %21, label %22, label %33, !dbg !3370

22:                                               ; preds = %12
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 53) #11, !dbg !3371
  br label %33, !dbg !3373

23:                                               ; preds = %4
  %24 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #11, !dbg !3374
  %25 = icmp eq i32 %24, 0, !dbg !3376
  br i1 %25, label %30, label %26, !dbg !3377

26:                                               ; preds = %23
    #dbg_value(ptr %0, !251, !DIExpression(), !3378)
    #dbg_value(i32 11, !252, !DIExpression(), !3378)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 2380, !dbg !3381
  store i32 11, ptr %27, align 4, !dbg !3382
  %28 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3383
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 152, !dbg !3384
  store float 0.000000e+00, ptr %29, align 4, !dbg !3385
  br label %30, !dbg !3386

30:                                               ; preds = %26, %23
    #dbg_value(i32 0, !3318, !DIExpression(), !3337)
  %31 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #11, !dbg !3387
  %32 = fsub float 1.000000e+00, %31, !dbg !3388
    #dbg_value(float %32, !3317, !DIExpression(), !3337)
    #dbg_value(i32 0, !3319, !DIExpression(), !3337)
  br label %36, !dbg !3389

33:                                               ; preds = %4, %12, %22, %9
  %34 = phi float [ 1.000000e+00, %9 ], [ 1.000000e+00, %22 ], [ 1.000000e+00, %12 ], [ 0.000000e+00, %4 ]
    #dbg_value(float %34, !3317, !DIExpression(), !3337)
    #dbg_value(i32 poison, !3318, !DIExpression(), !3337)
    #dbg_value(i32 poison, !3319, !DIExpression(), !3337)
    #dbg_value(float 1.000000e+04, !3328, !DIExpression(), !3390)
  %35 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 6) #11, !dbg !3391
    #dbg_value(float %35, !3332, !DIExpression(), !3390)
    #dbg_value(ptr %0, !3333, !DIExpression(), !3390)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 1, i32 noundef 3, float noundef %35, float noundef 1.000000e+04) #11, !dbg !3392
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #11, !dbg !3393
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #11, !dbg !3394
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 80) #11, !dbg !3395
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 81) #11, !dbg !3396
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #11, !dbg !3397
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 9) #11, !dbg !3398
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #11, !dbg !3399
  br label %39, !dbg !3400

36:                                               ; preds = %6, %30
  %37 = phi i32 [ 6, %30 ], [ 2, %6 ], !dbg !3401
  %38 = phi float [ %32, %30 ], [ %8, %6 ], !dbg !3401
    #dbg_value(float %38, !3317, !DIExpression(), !3337)
    #dbg_value(i32 poison, !3318, !DIExpression(), !3337)
    #dbg_value(i32 poison, !3319, !DIExpression(), !3337)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %37, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #11, !dbg !3402
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #11, !dbg !3404
  br label %39

39:                                               ; preds = %36, %33
  %40 = phi float [ %38, %36 ], [ %34, %33 ]
  %41 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #11, !dbg !3405
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 144, !dbg !3406
  %43 = load float, ptr %42, align 4, !dbg !3406
  %44 = fmul float %40, %43, !dbg !3407
    #dbg_value(float %44, !3334, !DIExpression(), !3408)
    #dbg_value(ptr %0, !3336, !DIExpression(), !3408)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %44) #11, !dbg !3409
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 66) #11, !dbg !3410
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 67) #11, !dbg !3411
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 68) #11, !dbg !3412
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 69) #11, !dbg !3413
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 70) #11, !dbg !3414
    #dbg_value(ptr %0, !318, !DIExpression(), !3415)
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 2376, !dbg !3417
  %46 = load i32, ptr %45, align 4, !dbg !3418
  switch i32 %46, label %49 [
    i32 5, label %47
    i32 6, label %48
  ], !dbg !3419

47:                                               ; preds = %39
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 71) #11, !dbg !3420
  br label %49, !dbg !3422

48:                                               ; preds = %39
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 72) #11, !dbg !3423
  br label %49, !dbg !3424

49:                                               ; preds = %3, %2, %47, %48, %39
  ret i32 undef, !dbg !3425
}

; Function Attrs: noimplicitfloat
declare !dbg !3426 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !3427 dso_local float @BtlAnim_GetProgress(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !3428 dso_local i32 @BtlAnim_IsNew(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !3429 dso_local i32 @BtlParam_GetDashSound(ptr noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !3430 dso_local float @BtlMoveParam_GetSpeed(ptr noundef, i32 noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !3433 dso_local void @BtlMove_SetLeanX(ptr noundef, float noundef) local_unnamed_addr #7

; Function Attrs: noimplicitfloat
declare !dbg !3434 dso_local i32 @BtlParam_GetFlags2(ptr noundef) local_unnamed_addr #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nounwind }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!236, !237, !238, !239, !240, !241, !242}
!llvm.ident = !{!243}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_action.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!2 = !{!3, !6, !8}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !7)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DISubroutineType(types: !10)
!10 = !{!6, !11, !6}
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActChr", file: !13, line: 134, size: 45056, elements: !14)
!13 = !DIFile(filename: "include/battle/btl_char_action.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!14 = !{!15, !16, !17, !18, !19, !25, !29, !33, !36, !37, !38, !42, !53, !54, !55, !56, !57, !58, !62, !63, !64, !65, !66, !70, !71, !72, !73, !74, !75, !76, !77, !78, !105, !106, !107, !108, !109, !110, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !131, !132, !133, !134, !135, !139, !140, !144, !145, !146, !147, !148, !149, !153, !162, !166, !167, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187, !191, !193, !197, !213, !217, !218, !222, !223, !224, !225, !229, !230, !231, !232}
!15 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !12, file: !13, line: 135, baseType: !6, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !12, file: !13, line: 136, baseType: !6, size: 32, offset: 32)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !12, file: !13, line: 137, baseType: !6, size: 32, offset: 64)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !12, file: !13, line: 138, baseType: !6, size: 32, offset: 96)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !12, file: !13, line: 139, baseType: !20, size: 7680, offset: 128)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 7680, elements: !23)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !22)
!22 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 960)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !12, file: !13, line: 140, baseType: !26, size: 640, offset: 7808)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 640, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 20)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !12, file: !13, line: 141, baseType: !30, size: 1024, offset: 8448)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 1024, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 128)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "camYaw", scope: !12, file: !13, line: 142, baseType: !34, size: 32, offset: 9472)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !35)
!35 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A4", scope: !12, file: !13, line: 143, baseType: !34, size: 32, offset: 9504)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "camSide", scope: !12, file: !13, line: 144, baseType: !34, size: 32, offset: 9536)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk4AC", scope: !12, file: !13, line: 145, baseType: !39, size: 9440, offset: 9568)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 9440, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 1180)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "act", scope: !12, file: !13, line: 146, baseType: !43, size: 224, offset: 19008)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActState", file: !13, line: 131, baseType: !44)
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActState", file: !13, line: 126, size: 224, elements: !45)
!45 = !{!46, !47, !48, !49}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "current", scope: !44, file: !13, line: 127, baseType: !6, size: 32)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "request", scope: !44, file: !13, line: 128, baseType: !6, size: 32, offset: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !44, file: !13, line: 129, baseType: !6, size: 32, offset: 64)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "queue", scope: !44, file: !13, line: 130, baseType: !50, size: 128, offset: 96)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 128, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 4)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !12, file: !13, line: 147, baseType: !6, size: 32, offset: 19232)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !12, file: !13, line: 148, baseType: !6, size: 32, offset: 19264)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !12, file: !13, line: 149, baseType: !34, size: 32, offset: 19296)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "holdAction", scope: !12, file: !13, line: 150, baseType: !6, size: 32, offset: 19328)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !12, file: !13, line: 151, baseType: !6, size: 32, offset: 19360)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk978", scope: !12, file: !13, line: 152, baseType: !59, size: 224, offset: 19392)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 224, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 28)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !12, file: !13, line: 153, baseType: !6, size: 32, offset: 19616)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !12, file: !13, line: 154, baseType: !6, size: 32, offset: 19648)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk99C", scope: !12, file: !13, line: 155, baseType: !6, size: 32, offset: 19680)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "unk9A0", scope: !12, file: !13, line: 156, baseType: !6, size: 32, offset: 19712)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !12, file: !13, line: 157, baseType: !67, size: 6560, offset: 19744)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 6560, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 820)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "switchMember", scope: !12, file: !13, line: 158, baseType: !6, size: 32, offset: 26304)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "switchChara", scope: !12, file: !13, line: 159, baseType: !6, size: 32, offset: 26336)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "switchCostume", scope: !12, file: !13, line: 160, baseType: !6, size: 32, offset: 26368)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "switchUnk20", scope: !12, file: !13, line: 161, baseType: !6, size: 32, offset: 26400)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unkCE8", scope: !12, file: !13, line: 162, baseType: !6, size: 32, offset: 26432)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "unkCEC", scope: !12, file: !13, line: 163, baseType: !6, size: 32, offset: 26464)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF0", scope: !12, file: !13, line: 164, baseType: !6, size: 32, offset: 26496)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unkCF4", scope: !12, file: !13, line: 165, baseType: !6, size: 32, offset: 26528)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "attack", scope: !12, file: !13, line: 166, baseType: !79, size: 288, offset: 26560)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActAttack", file: !13, line: 65, baseType: !80)
!80 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActAttack", file: !13, line: 51, size: 288, elements: !81)
!81 = !{!82, !83, !86, !87, !90, !91, !92, !96, !100, !101, !102, !103, !104}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !80, file: !13, line: 52, baseType: !6, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !80, file: !13, line: 53, baseType: !84, size: 16, offset: 32)
!84 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !85)
!85 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "motion2", scope: !80, file: !13, line: 54, baseType: !84, size: 16, offset: 48)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !80, file: !13, line: 55, baseType: !88, size: 8, offset: 64)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !89)
!89 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !80, file: !13, line: 56, baseType: !21, size: 8, offset: 72)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !80, file: !13, line: 57, baseType: !88, size: 8, offset: 80)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !80, file: !13, line: 58, baseType: !93, size: 16, offset: 88)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !88, size: 16, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 2)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "padD", scope: !80, file: !13, line: 59, baseType: !97, size: 24, offset: 104)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 24, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 3)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !80, file: !13, line: 60, baseType: !34, size: 32, offset: 128)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !80, file: !13, line: 61, baseType: !34, size: 32, offset: 160)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !80, file: !13, line: 62, baseType: !34, size: 32, offset: 192)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !80, file: !13, line: 63, baseType: !34, size: 32, offset: 224)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !80, file: !13, line: 64, baseType: !6, size: 32, offset: 256)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "nextAttack", scope: !12, file: !13, line: 167, baseType: !79, size: 288, offset: 26848)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "unkD40", scope: !12, file: !13, line: 168, baseType: !6, size: 32, offset: 27136)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unkD44", scope: !12, file: !13, line: 169, baseType: !6, size: 32, offset: 27168)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unkD48", scope: !12, file: !13, line: 170, baseType: !6, size: 32, offset: 27200)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4C", scope: !12, file: !13, line: 171, baseType: !6, size: 32, offset: 27232)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unkD50", scope: !12, file: !13, line: 172, baseType: !111, size: 128, offset: 27264)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 128, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 16)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unkD60", scope: !12, file: !13, line: 173, baseType: !6, size: 32, offset: 27392)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unkD64", scope: !12, file: !13, line: 174, baseType: !6, size: 32, offset: 27424)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unkD68", scope: !12, file: !13, line: 175, baseType: !6, size: 32, offset: 27456)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unkD6C", scope: !12, file: !13, line: 176, baseType: !6, size: 32, offset: 27488)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "unkD70", scope: !12, file: !13, line: 177, baseType: !6, size: 32, offset: 27520)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unkD74", scope: !12, file: !13, line: 178, baseType: !6, size: 32, offset: 27552)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unkD78", scope: !12, file: !13, line: 179, baseType: !6, size: 32, offset: 27584)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unkD7C", scope: !12, file: !13, line: 180, baseType: !6, size: 32, offset: 27616)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "unkD80", scope: !12, file: !13, line: 181, baseType: !6, size: 32, offset: 27648)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "unkD84", scope: !12, file: !13, line: 182, baseType: !6, size: 32, offset: 27680)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unkD88", scope: !12, file: !13, line: 183, baseType: !6, size: 32, offset: 27712)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8C", scope: !12, file: !13, line: 184, baseType: !6, size: 32, offset: 27744)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "attackId", scope: !12, file: !13, line: 185, baseType: !6, size: 32, offset: 27776)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unkD94", scope: !12, file: !13, line: 186, baseType: !128, size: 608, offset: 27808)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 608, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 76)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE0", scope: !12, file: !13, line: 187, baseType: !6, size: 32, offset: 28416)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE4", scope: !12, file: !13, line: 188, baseType: !6, size: 32, offset: 28448)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE8", scope: !12, file: !13, line: 189, baseType: !6, size: 32, offset: 28480)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unkDEC", scope: !12, file: !13, line: 190, baseType: !6, size: 32, offset: 28512)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unkDF0", scope: !12, file: !13, line: 191, baseType: !136, size: 256, offset: 28544)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 256, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 32)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unkE10", scope: !12, file: !13, line: 192, baseType: !6, size: 32, offset: 28800)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unkE14", scope: !12, file: !13, line: 193, baseType: !141, size: 96, offset: 28832)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 12)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unkE20", scope: !12, file: !13, line: 194, baseType: !6, size: 32, offset: 28928)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unkE24", scope: !12, file: !13, line: 195, baseType: !59, size: 224, offset: 28960)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unkE40", scope: !12, file: !13, line: 196, baseType: !6, size: 32, offset: 29184)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unkE44", scope: !12, file: !13, line: 197, baseType: !141, size: 96, offset: 29216)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unkE50", scope: !12, file: !13, line: 198, baseType: !6, size: 32, offset: 29312)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unkE54", scope: !12, file: !13, line: 199, baseType: !150, size: 1760, offset: 29344)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 1760, elements: !151)
!151 = !{!152}
!152 = !DISubrange(count: 220)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unkF30", scope: !12, file: !13, line: 200, baseType: !154, size: 128, offset: 31104)
!154 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !155, line: 13, baseType: !156)
!155 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!156 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !155, line: 8, size: 128, elements: !157)
!157 = !{!158, !159, !160, !161}
!158 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !156, file: !155, line: 9, baseType: !35, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !156, file: !155, line: 10, baseType: !35, size: 32, offset: 32)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !156, file: !155, line: 11, baseType: !35, size: 32, offset: 64)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !156, file: !155, line: 12, baseType: !35, size: 32, offset: 96)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unkF40", scope: !12, file: !13, line: 201, baseType: !163, size: 64, offset: 31232)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 8)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unkF48", scope: !12, file: !13, line: 202, baseType: !6, size: 32, offset: 31296)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unkF4C", scope: !12, file: !13, line: 203, baseType: !168, size: 800, offset: 31328)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 800, elements: !169)
!169 = !{!170}
!170 = !DISubrange(count: 100)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !12, file: !13, line: 204, baseType: !6, size: 32, offset: 32128)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !12, file: !13, line: 205, baseType: !163, size: 64, offset: 32160)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unkFBC", scope: !12, file: !13, line: 206, baseType: !6, size: 32, offset: 32224)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unkFC0", scope: !12, file: !13, line: 207, baseType: !111, size: 128, offset: 32256)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unkFD0", scope: !12, file: !13, line: 208, baseType: !34, size: 32, offset: 32384)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "unkFD4", scope: !12, file: !13, line: 209, baseType: !34, size: 32, offset: 32416)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unkFD8", scope: !12, file: !13, line: 210, baseType: !163, size: 64, offset: 32448)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !12, file: !13, line: 211, baseType: !6, size: 32, offset: 32512)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !12, file: !13, line: 212, baseType: !6, size: 32, offset: 32544)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE8", scope: !12, file: !13, line: 213, baseType: !6, size: 32, offset: 32576)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "unkFEC", scope: !12, file: !13, line: 214, baseType: !6, size: 32, offset: 32608)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF0", scope: !12, file: !13, line: 215, baseType: !6, size: 32, offset: 32640)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF4", scope: !12, file: !13, line: 216, baseType: !6, size: 32, offset: 32672)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF8", scope: !12, file: !13, line: 217, baseType: !6, size: 32, offset: 32704)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unkFFC", scope: !12, file: !13, line: 218, baseType: !6, size: 32, offset: 32736)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "unk1000", scope: !12, file: !13, line: 219, baseType: !6, size: 32, offset: 32768)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "unk1004", scope: !12, file: !13, line: 220, baseType: !188, size: 400, offset: 32800)
!188 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 400, elements: !189)
!189 = !{!190}
!190 = !DISubrange(count: 50)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk1036", scope: !12, file: !13, line: 221, baseType: !192, size: 400, offset: 33200)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !88, size: 400, elements: !189)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unk1068", scope: !12, file: !13, line: 222, baseType: !194, size: 4896, offset: 33600)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 4896, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 612)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !12, file: !13, line: 223, baseType: !198, size: 384, offset: 38496)
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActForm", file: !13, line: 123, baseType: !199)
!199 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActForm", file: !13, line: 110, size: 384, elements: !200)
!200 = !{!201, !202, !203, !204, !205, !206, !207, !208, !209, !210, !211, !212}
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !199, file: !13, line: 111, baseType: !6, size: 32)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !199, file: !13, line: 112, baseType: !6, size: 32, offset: 32)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !199, file: !13, line: 113, baseType: !6, size: 32, offset: 64)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !199, file: !13, line: 114, baseType: !6, size: 32, offset: 96)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !199, file: !13, line: 115, baseType: !6, size: 32, offset: 128)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !199, file: !13, line: 116, baseType: !6, size: 32, offset: 160)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !199, file: !13, line: 117, baseType: !6, size: 32, offset: 192)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !199, file: !13, line: 118, baseType: !6, size: 32, offset: 224)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !199, file: !13, line: 119, baseType: !6, size: 32, offset: 256)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !199, file: !13, line: 120, baseType: !6, size: 32, offset: 288)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !199, file: !13, line: 121, baseType: !6, size: 32, offset: 320)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !199, file: !13, line: 122, baseType: !6, size: 32, offset: 352)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unk12FC", scope: !12, file: !13, line: 224, baseType: !214, size: 384, offset: 38880)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 384, elements: !215)
!215 = !{!216}
!216 = !DISubrange(count: 48)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "secTimer", scope: !12, file: !13, line: 225, baseType: !6, size: 32, offset: 39264)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "unk1330", scope: !12, file: !13, line: 226, baseType: !219, size: 4352, offset: 39296)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 4352, elements: !220)
!220 = !{!221}
!221 = !DISubrange(count: 544)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "unk1550", scope: !12, file: !13, line: 227, baseType: !6, size: 32, offset: 43648)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "unk1554", scope: !12, file: !13, line: 228, baseType: !34, size: 32, offset: 43680)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "unk1558", scope: !12, file: !13, line: 229, baseType: !6, size: 32, offset: 43712)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "unk155C", scope: !12, file: !13, line: 230, baseType: !226, size: 288, offset: 43744)
!226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 288, elements: !227)
!227 = !{!228}
!228 = !DISubrange(count: 36)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "unk1580", scope: !12, file: !13, line: 231, baseType: !6, size: 32, offset: 44032)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unk1584", scope: !12, file: !13, line: 232, baseType: !141, size: 96, offset: 44064)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "unk1590", scope: !12, file: !13, line: 233, baseType: !6, size: 32, offset: 44160)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk1594", scope: !12, file: !13, line: 234, baseType: !233, size: 864, offset: 44192)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 864, elements: !234)
!234 = !{!235}
!235 = !DISubrange(count: 108)
!236 = !{i32 7, !"Dwarf Version", i32 4}
!237 = !{i32 2, !"Debug Info Version", i32 3}
!238 = !{i32 1, !"wchar_size", i32 2}
!239 = !{i32 8, !"PIC Level", i32 2}
!240 = !{i32 7, !"uwtable", i32 2}
!241 = !{i32 1, !"MaxTLSAlign", i32 65536}
!242 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!243 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!244 = distinct !DISubprogram(name: "BtlAct_Request", scope: !245, file: !245, line: 156, type: !246, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !250, keyInstructions: true)
!245 = !DIFile(filename: "src/battle/btl_char_action.c", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!246 = !DISubroutineType(types: !247)
!247 = !{null, !248, !6}
!248 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !249, size: 64)
!249 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActChr", file: !13, line: 235, baseType: !12)
!250 = !{!251, !252}
!251 = !DILocalVariable(name: "chr", arg: 1, scope: !244, file: !245, line: 156, type: !248)
!252 = !DILocalVariable(name: "id", arg: 2, scope: !244, file: !245, line: 156, type: !6)
!253 = !DILocation(line: 0, scope: !244)
!254 = !DILocation(line: 157, column: 12, scope: !255, atomGroup: 1, atomRank: 2)
!255 = distinct !DILexicalBlock(scope: !244, file: !245, line: 157, column: 9)
!256 = !DILocation(line: 157, column: 12, scope: !255, atomGroup: 1, atomRank: 1)
!257 = !DILocation(line: 158, column: 18, scope: !258)
!258 = distinct !DILexicalBlock(scope: !255, file: !245, line: 157, column: 19)
!259 = !DILocation(line: 158, column: 26, scope: !258, atomGroup: 2, atomRank: 1)
!260 = !DILocation(line: 159, column: 5, scope: !258)
!261 = !DILocation(line: 160, column: 1, scope: !244, atomGroup: 3, atomRank: 1)
!262 = distinct !DISubprogram(name: "BtlAct_SetQueue", scope: !245, file: !245, line: 163, type: !263, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !265, keyInstructions: true)
!263 = !DISubroutineType(types: !264)
!264 = !{null, !248, !3, !6}
!265 = !{!266, !267, !268, !269}
!266 = !DILocalVariable(name: "chr", arg: 1, scope: !262, file: !245, line: 163, type: !248)
!267 = !DILocalVariable(name: "slot", arg: 2, scope: !262, file: !245, line: 163, type: !3)
!268 = !DILocalVariable(name: "id", arg: 3, scope: !262, file: !245, line: 163, type: !6)
!269 = !DILocalVariable(name: "i", scope: !262, file: !245, line: 164, type: !6)
!270 = !DILocation(line: 0, scope: !262)
!271 = !DILocation(line: 166, column: 14, scope: !272, atomGroup: 1, atomRank: 2)
!272 = distinct !DILexicalBlock(scope: !262, file: !245, line: 166, column: 9)
!273 = !DILocation(line: 166, column: 18, scope: !272, atomGroup: 1, atomRank: 1)
!274 = !DILocation(line: 167, column: 18, scope: !275)
!275 = distinct !DILexicalBlock(scope: !272, file: !245, line: 166, column: 31)
!276 = !DILocation(line: 167, column: 9, scope: !275)
!277 = !DILocation(line: 167, column: 30, scope: !275, atomGroup: 3, atomRank: 1)
!278 = !DILocation(line: 168, column: 30, scope: !279, atomGroup: 117, atomRank: 1)
!279 = distinct !DILexicalBlock(scope: !275, file: !245, line: 168, column: 9)
!280 = !DILocation(line: 168, column: 9, scope: !275, atomGroup: 118, atomRank: 1)
!281 = !DILocation(line: 168, column: 9, scope: !275)
!282 = !DILocation(line: 168, scope: !275, atomGroup: 182, atomRank: 2)
!283 = !DILocation(line: 169, column: 13, scope: !284)
!284 = distinct !DILexicalBlock(scope: !279, file: !245, line: 168, column: 40)
!285 = !DILocation(line: 169, column: 31, scope: !284, atomGroup: 183, atomRank: 1)
!286 = !DILocation(line: 168, column: 9, scope: !275, atomGroup: 185, atomRank: 1)
!287 = distinct !{!287, !288}
!288 = !{!"llvm.loop.unroll.disable"}
!289 = !DILocation(line: 172, column: 1, scope: !262, atomGroup: 10, atomRank: 1)
!290 = distinct !DISubprogram(name: "BtlAct_ClearQueue", scope: !245, file: !245, line: 175, type: !291, scopeLine: 175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !293, keyInstructions: true)
!291 = !DISubroutineType(types: !292)
!292 = !{null, !248}
!293 = !{!294, !295}
!294 = !DILocalVariable(name: "chr", arg: 1, scope: !290, file: !245, line: 175, type: !248)
!295 = !DILocalVariable(name: "i", scope: !290, file: !245, line: 176, type: !6)
!296 = !DILocation(line: 0, scope: !290)
!297 = !DILocation(line: 179, column: 27, scope: !298, atomGroup: 4, atomRank: 1)
!298 = distinct !DILexicalBlock(scope: !299, file: !245, line: 178, column: 29)
!299 = distinct !DILexicalBlock(scope: !290, file: !245, line: 178, column: 5)
!300 = !DILocation(line: 179, column: 9, scope: !298)
!301 = !DILocation(line: 179, column: 27, scope: !298, atomGroup: 121, atomRank: 1)
!302 = !DILocation(line: 179, column: 27, scope: !298, atomGroup: 125, atomRank: 1)
!303 = !DILocation(line: 179, column: 27, scope: !298, atomGroup: 129, atomRank: 1)
!304 = !DILocation(line: 181, column: 1, scope: !290, atomGroup: 7, atomRank: 1)
!305 = distinct !DISubprogram(name: "BtlAct_HasQueued", scope: !245, file: !245, line: 184, type: !306, scopeLine: 184, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !308, keyInstructions: true)
!306 = !DISubroutineType(types: !307)
!307 = !{!6, !248}
!308 = !{!309}
!309 = !DILocalVariable(name: "chr", arg: 1, scope: !305, file: !245, line: 184, type: !248)
!310 = !DILocation(line: 0, scope: !305)
!311 = !DILocation(line: 185, column: 21, scope: !305)
!312 = !DILocation(line: 185, column: 12, scope: !305)
!313 = !DILocation(line: 185, column: 30, scope: !305, atomGroup: 1, atomRank: 3)
!314 = !DILocation(line: 185, column: 30, scope: !305, atomGroup: 1, atomRank: 2)
!315 = !DILocation(line: 185, column: 5, scope: !305, atomGroup: 1, atomRank: 1)
!316 = distinct !DISubprogram(name: "BtlAct_GetCurrent", scope: !245, file: !245, line: 189, type: !306, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !317, keyInstructions: true)
!317 = !{!318}
!318 = !DILocalVariable(name: "chr", arg: 1, scope: !316, file: !245, line: 189, type: !248)
!319 = !DILocation(line: 0, scope: !316)
!320 = !DILocation(line: 190, column: 17, scope: !316)
!321 = !DILocation(line: 190, column: 21, scope: !316, atomGroup: 1, atomRank: 2)
!322 = !DILocation(line: 190, column: 5, scope: !316, atomGroup: 1, atomRank: 1)
!323 = distinct !DISubprogram(name: "BtlAct_GetRequested", scope: !245, file: !245, line: 194, type: !306, scopeLine: 194, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !324, keyInstructions: true)
!324 = !{!325}
!325 = !DILocalVariable(name: "chr", arg: 1, scope: !323, file: !245, line: 194, type: !248)
!326 = !DILocation(line: 0, scope: !323)
!327 = !DILocation(line: 195, column: 21, scope: !323)
!328 = !DILocation(line: 195, column: 21, scope: !323, atomGroup: 1, atomRank: 2)
!329 = !DILocation(line: 195, column: 5, scope: !323, atomGroup: 1, atomRank: 1)
!330 = distinct !DISubprogram(name: "BtlAct_GetPrev", scope: !245, file: !245, line: 199, type: !306, scopeLine: 199, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !331, keyInstructions: true)
!331 = !{!332}
!332 = !DILocalVariable(name: "chr", arg: 1, scope: !330, file: !245, line: 199, type: !248)
!333 = !DILocation(line: 0, scope: !330)
!334 = !DILocation(line: 200, column: 21, scope: !330)
!335 = !DILocation(line: 200, column: 21, scope: !330, atomGroup: 1, atomRank: 2)
!336 = !DILocation(line: 200, column: 5, scope: !330, atomGroup: 1, atomRank: 1)
!337 = distinct !DISubprogram(name: "BtlAct_GetQueued", scope: !245, file: !245, line: 204, type: !306, scopeLine: 204, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !338, keyInstructions: true)
!338 = !{!339}
!339 = !DILocalVariable(name: "chr", arg: 1, scope: !337, file: !245, line: 204, type: !248)
!340 = !DILocation(line: 0, scope: !337)
!341 = !DILocation(line: 205, column: 21, scope: !337)
!342 = !DILocation(line: 205, column: 12, scope: !337, atomGroup: 1, atomRank: 2)
!343 = !DILocation(line: 205, column: 5, scope: !337, atomGroup: 1, atomRank: 1)
!344 = distinct !DISubprogram(name: "BtlAct_PopQueue", scope: !245, file: !245, line: 209, type: !291, scopeLine: 209, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !345, keyInstructions: true)
!345 = !{!346, !347}
!346 = !DILocalVariable(name: "chr", arg: 1, scope: !344, file: !245, line: 209, type: !248)
!347 = !DILocalVariable(name: "i", scope: !344, file: !245, line: 210, type: !6)
!348 = !DILocation(line: 0, scope: !344)
!349 = !DILocation(line: 213, column: 29, scope: !350)
!350 = distinct !DILexicalBlock(scope: !351, file: !245, line: 212, column: 29)
!351 = distinct !DILexicalBlock(scope: !344, file: !245, line: 212, column: 5)
!352 = !DILocation(line: 213, column: 29, scope: !350, atomGroup: 4, atomRank: 2)
!353 = !DILocation(line: 213, column: 27, scope: !350, atomGroup: 4, atomRank: 1)
!354 = !DILocation(line: 213, column: 29, scope: !350, atomGroup: 135, atomRank: 2)
!355 = !DILocation(line: 213, column: 27, scope: !350, atomGroup: 135, atomRank: 1)
!356 = !DILocation(line: 213, column: 29, scope: !350, atomGroup: 138, atomRank: 2)
!357 = !DILocation(line: 213, column: 27, scope: !350, atomGroup: 138, atomRank: 1)
!358 = !DILocation(line: 215, column: 5, scope: !344)
!359 = !DILocation(line: 215, column: 23, scope: !344, atomGroup: 7, atomRank: 1)
!360 = !DILocation(line: 216, column: 1, scope: !344, atomGroup: 8, atomRank: 1)
!361 = distinct !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !245, file: !245, line: 219, type: !362, scopeLine: 219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !364, keyInstructions: true)
!362 = !DISubroutineType(types: !363)
!363 = !{!6, !6}
!364 = !{!365}
!365 = !DILocalVariable(name: "id", arg: 1, scope: !361, file: !245, line: 219, type: !6)
!366 = !DILocation(line: 0, scope: !361)
!367 = !DILocation(line: 220, column: 27, scope: !368, atomGroup: 1, atomRank: 1)
!368 = distinct !DILexicalBlock(scope: !361, file: !245, line: 220, column: 9)
!369 = !DILocation(line: 224, column: 1, scope: !361, atomGroup: 4, atomRank: 1)
!370 = distinct !DISubprogram(name: "BtlAct_GetIdClass", scope: !245, file: !245, line: 227, type: !371, scopeLine: 227, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !373, keyInstructions: true)
!371 = !DISubroutineType(types: !372)
!372 = !{!6, !248, !6}
!373 = !{!374, !375}
!374 = !DILocalVariable(name: "chr", arg: 1, scope: !370, file: !245, line: 227, type: !248)
!375 = !DILocalVariable(name: "id", arg: 2, scope: !370, file: !245, line: 227, type: !6)
!376 = !DILocation(line: 0, scope: !370)
!377 = !DILocation(line: 228, column: 12, scope: !378, atomGroup: 1, atomRank: 2)
!378 = distinct !DILexicalBlock(scope: !370, file: !245, line: 228, column: 9)
!379 = !DILocation(line: 228, column: 12, scope: !378, atomGroup: 1, atomRank: 1)
!380 = !DILocation(line: 231, column: 18, scope: !381)
!381 = distinct !DILexicalBlock(scope: !370, file: !245, line: 231, column: 9)
!382 = !DILocation(line: 231, column: 26, scope: !381, atomGroup: 3, atomRank: 2)
!383 = !DILocation(line: 231, column: 26, scope: !381, atomGroup: 3, atomRank: 1)
!384 = !DILocation(line: 232, column: 28, scope: !385, atomGroup: 4, atomRank: 2)
!385 = distinct !DILexicalBlock(scope: !381, file: !245, line: 231, column: 31)
!386 = !DILocation(line: 232, column: 9, scope: !385, atomGroup: 4, atomRank: 1)
!387 = !DILocation(line: 234, column: 18, scope: !388)
!388 = distinct !DILexicalBlock(scope: !370, file: !245, line: 234, column: 9)
!389 = !DILocation(line: 234, column: 27, scope: !388, atomGroup: 5, atomRank: 2)
!390 = !DILocation(line: 234, column: 27, scope: !388, atomGroup: 5, atomRank: 1)
!391 = !DILocation(line: 235, column: 29, scope: !392)
!392 = distinct !DILexicalBlock(scope: !388, file: !245, line: 234, column: 35)
!393 = !DILocation(line: 235, column: 33, scope: !392, atomGroup: 6, atomRank: 2)
!394 = !DILocation(line: 235, column: 9, scope: !392, atomGroup: 6, atomRank: 1)
!395 = !DILocation(line: 238, column: 1, scope: !370, atomGroup: 8, atomRank: 1)
!396 = distinct !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !245, file: !245, line: 241, type: !306, scopeLine: 241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !397, keyInstructions: true)
!397 = !{!398, !399, !401}
!398 = !DILocalVariable(name: "chr", arg: 1, scope: !396, file: !245, line: 241, type: !248)
!399 = !DILocalVariable(name: "__r2l1", scope: !400, file: !245, line: 242, type: !6)
!400 = distinct !DILexicalBlock(scope: !396, file: !245, line: 242, column: 13)
!401 = !DILocalVariable(name: "__r2l2", scope: !400, file: !245, line: 242, type: !248)
!402 = !DILocation(line: 0, scope: !396)
!403 = !DILocation(line: 0, scope: !316, inlinedAt: !404)
!404 = distinct !DILocation(line: 242, column: 37, scope: !400)
!405 = !DILocation(line: 190, column: 17, scope: !316, inlinedAt: !404)
!406 = !DILocation(line: 190, column: 21, scope: !316, inlinedAt: !404, atomGroup: 1, atomRank: 2)
!407 = !DILocation(line: 0, scope: !400)
!408 = !DILocation(line: 0, scope: !370, inlinedAt: !409)
!409 = distinct !DILocation(line: 242, column: 90, scope: !400)
!410 = !DILocation(line: 228, column: 12, scope: !378, inlinedAt: !409, atomGroup: 1, atomRank: 2)
!411 = !DILocation(line: 228, column: 12, scope: !378, inlinedAt: !409, atomGroup: 1, atomRank: 1)
!412 = !DILocation(line: 231, column: 18, scope: !381, inlinedAt: !409)
!413 = !DILocation(line: 231, column: 26, scope: !381, inlinedAt: !409, atomGroup: 3, atomRank: 2)
!414 = !DILocation(line: 231, column: 26, scope: !381, inlinedAt: !409, atomGroup: 3, atomRank: 1)
!415 = !DILocation(line: 232, column: 28, scope: !385, inlinedAt: !409, atomGroup: 4, atomRank: 2)
!416 = !DILocation(line: 232, column: 9, scope: !385, inlinedAt: !409, atomGroup: 4, atomRank: 1)
!417 = !DILocation(line: 234, column: 18, scope: !388, inlinedAt: !409)
!418 = !DILocation(line: 234, column: 27, scope: !388, inlinedAt: !409, atomGroup: 5, atomRank: 2)
!419 = !DILocation(line: 234, column: 27, scope: !388, inlinedAt: !409, atomGroup: 5, atomRank: 1)
!420 = !DILocation(line: 235, column: 29, scope: !392, inlinedAt: !409)
!421 = !DILocation(line: 235, column: 33, scope: !392, inlinedAt: !409, atomGroup: 6, atomRank: 2)
!422 = !DILocation(line: 235, column: 9, scope: !392, inlinedAt: !409, atomGroup: 6, atomRank: 1)
!423 = !DILocation(line: 242, column: 5, scope: !396, atomGroup: 1, atomRank: 1)
!424 = distinct !DISubprogram(name: "BtlAct_GetPrevClass", scope: !245, file: !245, line: 246, type: !306, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !425, keyInstructions: true)
!425 = !{!426, !427, !429}
!426 = !DILocalVariable(name: "chr", arg: 1, scope: !424, file: !245, line: 246, type: !248)
!427 = !DILocalVariable(name: "__r2l3", scope: !428, file: !245, line: 247, type: !6)
!428 = distinct !DILexicalBlock(scope: !424, file: !245, line: 247, column: 13)
!429 = !DILocalVariable(name: "__r2l4", scope: !428, file: !245, line: 247, type: !248)
!430 = !DILocation(line: 0, scope: !424)
!431 = !DILocation(line: 0, scope: !330, inlinedAt: !432)
!432 = distinct !DILocation(line: 247, column: 37, scope: !428)
!433 = !DILocation(line: 200, column: 21, scope: !330, inlinedAt: !432)
!434 = !DILocation(line: 200, column: 21, scope: !330, inlinedAt: !432, atomGroup: 1, atomRank: 2)
!435 = !DILocation(line: 0, scope: !428)
!436 = !DILocation(line: 0, scope: !370, inlinedAt: !437)
!437 = distinct !DILocation(line: 247, column: 87, scope: !428)
!438 = !DILocation(line: 228, column: 12, scope: !378, inlinedAt: !437, atomGroup: 1, atomRank: 2)
!439 = !DILocation(line: 228, column: 12, scope: !378, inlinedAt: !437, atomGroup: 1, atomRank: 1)
!440 = !DILocation(line: 231, column: 18, scope: !381, inlinedAt: !437)
!441 = !DILocation(line: 231, column: 26, scope: !381, inlinedAt: !437, atomGroup: 3, atomRank: 2)
!442 = !DILocation(line: 231, column: 26, scope: !381, inlinedAt: !437, atomGroup: 3, atomRank: 1)
!443 = !DILocation(line: 232, column: 28, scope: !385, inlinedAt: !437, atomGroup: 4, atomRank: 2)
!444 = !DILocation(line: 232, column: 9, scope: !385, inlinedAt: !437, atomGroup: 4, atomRank: 1)
!445 = !DILocation(line: 234, column: 18, scope: !388, inlinedAt: !437)
!446 = !DILocation(line: 234, column: 27, scope: !388, inlinedAt: !437, atomGroup: 5, atomRank: 2)
!447 = !DILocation(line: 234, column: 27, scope: !388, inlinedAt: !437, atomGroup: 5, atomRank: 1)
!448 = !DILocation(line: 235, column: 29, scope: !392, inlinedAt: !437)
!449 = !DILocation(line: 235, column: 33, scope: !392, inlinedAt: !437, atomGroup: 6, atomRank: 2)
!450 = !DILocation(line: 235, column: 9, scope: !392, inlinedAt: !437, atomGroup: 6, atomRank: 1)
!451 = !DILocation(line: 247, column: 5, scope: !424, atomGroup: 1, atomRank: 1)
!452 = distinct !DISubprogram(name: "BtlAct_GetMotionLevel", scope: !245, file: !245, line: 251, type: !371, scopeLine: 251, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !453, keyInstructions: true)
!453 = !{!454, !455}
!454 = !DILocalVariable(name: "chr", arg: 1, scope: !452, file: !245, line: 251, type: !248)
!455 = !DILocalVariable(name: "motion", arg: 2, scope: !452, file: !245, line: 251, type: !6)
!456 = !DILocation(line: 0, scope: !452)
!457 = !DILocation(line: 252, column: 22, scope: !458)
!458 = distinct !DILexicalBlock(scope: !452, file: !245, line: 252, column: 9)
!459 = !DILocation(line: 252, column: 31, scope: !458, atomGroup: 1, atomRank: 2)
!460 = !DILocation(line: 252, column: 31, scope: !458, atomGroup: 1, atomRank: 1)
!461 = !DILocation(line: 255, column: 22, scope: !462)
!462 = distinct !DILexicalBlock(scope: !452, file: !245, line: 255, column: 9)
!463 = !DILocation(line: 255, column: 31, scope: !462, atomGroup: 3, atomRank: 2)
!464 = !DILocation(line: 255, column: 31, scope: !462, atomGroup: 3, atomRank: 1)
!465 = !DILocation(line: 258, column: 22, scope: !466)
!466 = distinct !DILexicalBlock(scope: !452, file: !245, line: 258, column: 9)
!467 = !DILocation(line: 258, column: 31, scope: !466, atomGroup: 5, atomRank: 2)
!468 = !DILocation(line: 258, column: 31, scope: !466, atomGroup: 5, atomRank: 1)
!469 = !DILocation(line: 261, column: 22, scope: !470)
!470 = distinct !DILexicalBlock(scope: !452, file: !245, line: 261, column: 9)
!471 = !DILocation(line: 261, column: 31, scope: !470, atomGroup: 7, atomRank: 2)
!472 = !DILocation(line: 261, column: 31, scope: !470, atomGroup: 7, atomRank: 1)
!473 = !DILocation(line: 264, column: 22, scope: !474)
!474 = distinct !DILexicalBlock(scope: !452, file: !245, line: 264, column: 9)
!475 = !DILocation(line: 264, column: 31, scope: !474, atomGroup: 9, atomRank: 2)
!476 = !DILocation(line: 264, column: 31, scope: !474, atomGroup: 9, atomRank: 1)
!477 = !DILocation(line: 267, column: 22, scope: !478)
!478 = distinct !DILexicalBlock(scope: !452, file: !245, line: 267, column: 9)
!479 = !DILocation(line: 267, column: 31, scope: !478, atomGroup: 11, atomRank: 2)
!480 = !DILocation(line: 271, column: 1, scope: !452, atomGroup: 14, atomRank: 1)
!481 = distinct !DISubprogram(name: "BtlAct_GetGroundY", scope: !245, file: !245, line: 274, type: !482, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !484, keyInstructions: true)
!482 = !DISubroutineType(types: !483)
!483 = !{!34, !248}
!484 = !{!485}
!485 = !DILocalVariable(name: "chr", arg: 1, scope: !481, file: !245, line: 274, type: !248)
!486 = !DILocation(line: 0, scope: !481)
!487 = !DILocation(line: 275, column: 12, scope: !481)
!488 = !DILocation(line: 275, column: 33, scope: !481)
!489 = !DILocation(line: 275, column: 33, scope: !481, atomGroup: 1, atomRank: 2)
!490 = !DILocation(line: 275, column: 5, scope: !481, atomGroup: 1, atomRank: 1)
!491 = !DISubprogram(name: "BtlChar_GetPos", scope: !245, file: !245, line: 42, type: !492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!492 = !DISubroutineType(types: !493)
!493 = !{!494, !248}
!494 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !495, size: 64)
!495 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActPose", file: !13, line: 48, baseType: !496)
!496 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActPose", file: !13, line: 32, size: 1472, elements: !497)
!497 = !{!498, !499, !500, !501, !502, !506, !507, !508, !509, !510, !511, !512, !513, !514, !515}
!498 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !496, file: !13, line: 33, baseType: !154, size: 128)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !496, file: !13, line: 34, baseType: !154, size: 128, offset: 128)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !496, file: !13, line: 35, baseType: !226, size: 288, offset: 256)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !496, file: !13, line: 36, baseType: !34, size: 32, offset: 544)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !496, file: !13, line: 37, baseType: !503, size: 320, offset: 576)
!503 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 320, elements: !504)
!504 = !{!505}
!505 = !DISubrange(count: 40)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !496, file: !13, line: 38, baseType: !154, size: 128, offset: 896)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !496, file: !13, line: 39, baseType: !154, size: 128, offset: 1024)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !496, file: !13, line: 40, baseType: !34, size: 32, offset: 1152)
!509 = !DIDerivedType(tag: DW_TAG_member, name: "facing", scope: !496, file: !13, line: 41, baseType: !34, size: 32, offset: 1184)
!510 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !496, file: !13, line: 42, baseType: !34, size: 32, offset: 1216)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !496, file: !13, line: 43, baseType: !34, size: 32, offset: 1248)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !496, file: !13, line: 44, baseType: !141, size: 96, offset: 1280)
!513 = !DIDerivedType(tag: DW_TAG_member, name: "unkAC", scope: !496, file: !13, line: 45, baseType: !34, size: 32, offset: 1376)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !496, file: !13, line: 46, baseType: !34, size: 32, offset: 1408)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "groundY", scope: !496, file: !13, line: 47, baseType: !34, size: 32, offset: 1440)
!516 = distinct !DISubprogram(name: "BtlAct_GetHeight", scope: !245, file: !245, line: 279, type: !482, scopeLine: 279, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !517, keyInstructions: true)
!517 = !{!518, !519}
!518 = !DILocalVariable(name: "chr", arg: 1, scope: !516, file: !245, line: 279, type: !248)
!519 = !DILocalVariable(name: "ground", scope: !516, file: !245, line: 280, type: !34)
!520 = !DILocation(line: 0, scope: !516)
!521 = !DILocation(line: 0, scope: !481, inlinedAt: !522)
!522 = distinct !DILocation(line: 280, column: 18, scope: !516)
!523 = !DILocation(line: 275, column: 12, scope: !481, inlinedAt: !522)
!524 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !522)
!525 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !522, atomGroup: 1, atomRank: 2)
!526 = !DILocation(line: 282, column: 21, scope: !516)
!527 = !DILocation(line: 282, column: 46, scope: !516)
!528 = !DILocation(line: 282, column: 19, scope: !516, atomGroup: 3, atomRank: 2)
!529 = !DILocation(line: 282, column: 5, scope: !516, atomGroup: 3, atomRank: 1)
!530 = distinct !DISubprogram(name: "BtlAct_GetHeightRatio", scope: !245, file: !245, line: 286, type: !482, scopeLine: 286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !531, keyInstructions: true)
!531 = !{!532, !533, !534, !535, !536, !537, !539}
!532 = !DILocalVariable(name: "chr", arg: 1, scope: !530, file: !245, line: 286, type: !248)
!533 = !DILocalVariable(name: "half", scope: !530, file: !245, line: 287, type: !34)
!534 = !DILocalVariable(name: "top", scope: !530, file: !245, line: 288, type: !34)
!535 = !DILocalVariable(name: "bottom", scope: !530, file: !245, line: 289, type: !34)
!536 = !DILocalVariable(name: "ground", scope: !530, file: !245, line: 290, type: !34)
!537 = !DILocalVariable(name: "pose", scope: !530, file: !245, line: 292, type: !538)
!538 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !495, size: 32)
!539 = !DILocalVariable(name: "y", scope: !530, file: !245, line: 293, type: !34)
!540 = !DILocation(line: 0, scope: !530)
!541 = !DILocation(line: 295, column: 38, scope: !530)
!542 = !DILocation(line: 295, column: 12, scope: !530, atomGroup: 1, atomRank: 2)
!543 = !DILocation(line: 296, column: 11, scope: !530)
!544 = !DILocation(line: 296, column: 36, scope: !530)
!545 = !DILocation(line: 297, column: 14, scope: !530)
!546 = !DILocation(line: 297, column: 35, scope: !530, atomGroup: 3, atomRank: 2)
!547 = !DILocation(line: 0, scope: !481, inlinedAt: !548)
!548 = distinct !DILocation(line: 298, column: 14, scope: !530)
!549 = !DILocation(line: 275, column: 12, scope: !481, inlinedAt: !548)
!550 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !548)
!551 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !548, atomGroup: 1, atomRank: 2)
!552 = !DILocation(line: 299, column: 12, scope: !530, atomGroup: 5, atomRank: 3)
!553 = !DILocation(line: 299, column: 12, scope: !530, atomGroup: 5, atomRank: 2)
!554 = !DILocation(line: 300, column: 19, scope: !530)
!555 = !DILocation(line: 300, column: 19, scope: !530, atomGroup: 6, atomRank: 2)
!556 = !DILocation(line: 301, column: 16, scope: !557, atomGroup: 7, atomRank: 2)
!557 = distinct !DILexicalBlock(scope: !530, file: !245, line: 301, column: 9)
!558 = !DILocation(line: 301, column: 16, scope: !557, atomGroup: 7, atomRank: 1)
!559 = !DILocation(line: 296, column: 29, scope: !530, atomGroup: 2, atomRank: 2)
!560 = !DILocation(line: 304, column: 20, scope: !530)
!561 = !DILocation(line: 304, column: 35, scope: !530)
!562 = !DILocation(line: 304, column: 25, scope: !530, atomGroup: 10, atomRank: 2)
!563 = !DILocation(line: 304, column: 5, scope: !530, atomGroup: 10, atomRank: 1)
!564 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !245, file: !245, line: 126, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!565 = !DISubroutineType(types: !566)
!566 = !{!34, !6}
!567 = !DISubprogram(name: "BtlStage_GetTop", scope: !245, file: !245, line: 145, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!568 = !DISubroutineType(types: !569)
!569 = !{!34}
!570 = !DISubprogram(name: "BtlStage_GetBottom", scope: !245, file: !245, line: 146, type: !568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!571 = distinct !DISubprogram(name: "BtlAct_GetFramesToGround", scope: !245, file: !245, line: 308, type: !482, scopeLine: 308, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !572, keyInstructions: true)
!572 = !{!573, !574, !575}
!573 = !DILocalVariable(name: "chr", arg: 1, scope: !571, file: !245, line: 308, type: !248)
!574 = !DILocalVariable(name: "fall", scope: !571, file: !245, line: 309, type: !34)
!575 = !DILocalVariable(name: "height", scope: !571, file: !245, line: 310, type: !34)
!576 = !DILocation(line: 0, scope: !571)
!577 = !DILocation(line: 312, column: 9, scope: !578)
!578 = distinct !DILexicalBlock(scope: !571, file: !245, line: 312, column: 9)
!579 = !DILocation(line: 312, column: 9, scope: !578, atomGroup: 1, atomRank: 2)
!580 = !DILocation(line: 312, column: 9, scope: !578, atomGroup: 1, atomRank: 1)
!581 = !DILocation(line: 315, column: 12, scope: !571)
!582 = !DILocation(line: 315, column: 33, scope: !571)
!583 = !DILocation(line: 315, column: 33, scope: !571, atomGroup: 3, atomRank: 2)
!584 = !DILocation(line: 316, column: 14, scope: !585, atomGroup: 4, atomRank: 2)
!585 = distinct !DILexicalBlock(scope: !571, file: !245, line: 316, column: 9)
!586 = !DILocation(line: 316, column: 14, scope: !585, atomGroup: 4, atomRank: 1)
!587 = !DILocation(line: 0, scope: !516, inlinedAt: !588)
!588 = distinct !DILocation(line: 319, column: 14, scope: !571)
!589 = !DILocation(line: 0, scope: !481, inlinedAt: !590)
!590 = distinct !DILocation(line: 280, column: 18, scope: !516, inlinedAt: !588)
!591 = !DILocation(line: 275, column: 12, scope: !481, inlinedAt: !590)
!592 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !590)
!593 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !590, atomGroup: 1, atomRank: 2)
!594 = !DILocation(line: 282, column: 21, scope: !516, inlinedAt: !588)
!595 = !DILocation(line: 282, column: 46, scope: !516, inlinedAt: !588)
!596 = !DILocation(line: 282, column: 19, scope: !516, inlinedAt: !588, atomGroup: 3, atomRank: 2)
!597 = !DILocation(line: 320, column: 16, scope: !598, atomGroup: 7, atomRank: 2)
!598 = distinct !DILexicalBlock(scope: !571, file: !245, line: 320, column: 9)
!599 = !DILocation(line: 320, column: 16, scope: !598, atomGroup: 7, atomRank: 1)
!600 = !DILocation(line: 323, column: 19, scope: !571, atomGroup: 9, atomRank: 2)
!601 = !DILocation(line: 323, column: 5, scope: !571, atomGroup: 9, atomRank: 1)
!602 = !DILocation(line: 324, column: 1, scope: !571, atomGroup: 10, atomRank: 1)
!603 = !DISubprogram(name: "BtlChar_TestFlag", scope: !245, file: !245, line: 50, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!604 = distinct !DISubprogram(name: "BtlAct_GetRotYRelCam", scope: !245, file: !245, line: 327, type: !482, scopeLine: 327, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !605, keyInstructions: true)
!605 = !{!606}
!606 = !DILocalVariable(name: "chr", arg: 1, scope: !604, file: !245, line: 327, type: !248)
!607 = !DILocation(line: 0, scope: !604)
!608 = !DILocation(line: 328, column: 30, scope: !604)
!609 = !DILocation(line: 328, column: 55, scope: !604)
!610 = !DILocation(line: 328, column: 64, scope: !604)
!611 = !DILocation(line: 328, column: 57, scope: !604)
!612 = !DILocation(line: 328, column: 12, scope: !604, atomGroup: 1, atomRank: 2)
!613 = !DILocation(line: 328, column: 5, scope: !604, atomGroup: 1, atomRank: 1)
!614 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !245, file: !245, line: 34, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!615 = !DISubroutineType(types: !616)
!616 = !{!34, !34}
!617 = distinct !DISubprogram(name: "BtlAct_GetFacingRelCam", scope: !245, file: !245, line: 332, type: !482, scopeLine: 332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !618, keyInstructions: true)
!618 = !{!619}
!619 = !DILocalVariable(name: "chr", arg: 1, scope: !617, file: !245, line: 332, type: !248)
!620 = !DILocation(line: 0, scope: !617)
!621 = !DILocation(line: 333, column: 30, scope: !617)
!622 = !DILocation(line: 333, column: 51, scope: !617)
!623 = !DILocation(line: 333, column: 65, scope: !617)
!624 = !DILocation(line: 333, column: 58, scope: !617)
!625 = !DILocation(line: 333, column: 12, scope: !617, atomGroup: 1, atomRank: 2)
!626 = !DILocation(line: 333, column: 5, scope: !617, atomGroup: 1, atomRank: 1)
!627 = distinct !DISubprogram(name: "BtlAct_GetVelDirRelCam", scope: !245, file: !245, line: 337, type: !482, scopeLine: 337, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !628, keyInstructions: true)
!628 = !{!629, !630}
!629 = !DILocalVariable(name: "chr", arg: 1, scope: !627, file: !245, line: 337, type: !248)
!630 = !DILocalVariable(name: "pose", scope: !627, file: !245, line: 338, type: !538)
!631 = !DILocation(line: 0, scope: !627)
!632 = !DILocation(line: 338, column: 40, scope: !627, atomGroup: 1, atomRank: 3)
!633 = !DILocation(line: 338, column: 40, scope: !627, atomGroup: 1, atomRank: 2)
!634 = !DILocation(line: 340, column: 48, scope: !627)
!635 = !DILocation(line: 340, column: 52, scope: !627)
!636 = !DILocation(line: 340, column: 65, scope: !627)
!637 = !DILocation(line: 340, column: 30, scope: !627)
!638 = !DILocation(line: 340, column: 75, scope: !627)
!639 = !DILocation(line: 340, column: 68, scope: !627)
!640 = !DILocation(line: 340, column: 12, scope: !627, atomGroup: 3, atomRank: 2)
!641 = !DILocation(line: 340, column: 5, scope: !627, atomGroup: 3, atomRank: 1)
!642 = !DISubprogram(name: "Port_atan2f", scope: !245, file: !245, line: 18, type: !643, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!643 = !DISubroutineType(types: !644)
!644 = !{!35, !34, !34}
!645 = distinct !DISubprogram(name: "BtlAct_ScaleSpeedByApproach", scope: !245, file: !245, line: 344, type: !646, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !648, keyInstructions: true)
!646 = !DISubroutineType(types: !647)
!647 = !{!34, !248, !34, !34}
!648 = !{!649, !650, !651, !652, !653, !654, !655, !656, !661}
!649 = !DILocalVariable(name: "chr", arg: 1, scope: !645, file: !245, line: 344, type: !248)
!650 = !DILocalVariable(name: "speed", arg: 2, scope: !645, file: !245, line: 344, type: !34)
!651 = !DILocalVariable(name: "range", arg: 3, scope: !645, file: !245, line: 344, type: !34)
!652 = !DILocalVariable(name: "to", scope: !645, file: !245, line: 345, type: !154)
!653 = !DILocalVariable(name: "dir", scope: !645, file: !245, line: 346, type: !154)
!654 = !DILocalVariable(name: "dist", scope: !645, file: !245, line: 347, type: !34)
!655 = !DILocalVariable(name: "along", scope: !645, file: !245, line: 348, type: !34)
!656 = !DILocalVariable(name: "__r2l5", scope: !657, file: !245, line: 360, type: !660)
!657 = distinct !DILexicalBlock(scope: !658, file: !245, line: 360, column: 10)
!658 = distinct !DILexicalBlock(scope: !659, file: !245, line: 359, column: 23)
!659 = distinct !DILexicalBlock(scope: !645, file: !245, line: 359, column: 9)
!660 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !154, size: 64)
!661 = !DILocalVariable(name: "__r2l6", scope: !657, file: !245, line: 360, type: !660)
!662 = distinct !DIAssignID()
!663 = !DILocation(line: 0, scope: !645)
!664 = distinct !DIAssignID()
!665 = !DILocation(line: 345, column: 5, scope: !645)
!666 = !DILocation(line: 346, column: 5, scope: !645)
!667 = !DILocation(line: 350, column: 10, scope: !668)
!668 = distinct !DILexicalBlock(scope: !645, file: !245, line: 350, column: 9)
!669 = !DILocation(line: 350, column: 10, scope: !668, atomGroup: 1, atomRank: 2)
!670 = !DILocation(line: 350, column: 9, scope: !668, atomGroup: 1, atomRank: 1)
!671 = !DILocation(line: 353, column: 5, scope: !645)
!672 = !DILocation(line: 354, column: 8, scope: !645)
!673 = !DILocation(line: 354, column: 10, scope: !645, atomGroup: 3, atomRank: 1)
!674 = distinct !DIAssignID()
!675 = !DILocation(line: 355, column: 12, scope: !645, atomGroup: 4, atomRank: 2)
!676 = !DILocation(line: 356, column: 14, scope: !677, atomGroup: 5, atomRank: 2)
!677 = distinct !DILexicalBlock(scope: !645, file: !245, line: 356, column: 9)
!678 = !DILocation(line: 356, column: 14, scope: !677, atomGroup: 5, atomRank: 1)
!679 = !DILocation(line: 359, column: 14, scope: !659, atomGroup: 7, atomRank: 2)
!680 = !DILocation(line: 359, column: 14, scope: !659, atomGroup: 7, atomRank: 1)
!681 = !DILocation(line: 360, column: 35, scope: !657)
!682 = !DILocation(line: 360, column: 56, scope: !657, atomGroup: 8, atomRank: 2)
!683 = !DILocation(line: 0, scope: !657)
!684 = !DILocation(line: 360, column: 91, scope: !657)
!685 = !DILocation(line: 361, column: 13, scope: !658)
!686 = !DILocation(line: 361, column: 15, scope: !658, atomGroup: 10, atomRank: 1)
!687 = distinct !DIAssignID()
!688 = !DILocation(line: 362, column: 33, scope: !658)
!689 = !DILocation(line: 362, column: 53, scope: !658)
!690 = !DILocation(line: 362, column: 17, scope: !658, atomGroup: 11, atomRank: 2)
!691 = !DILocation(line: 363, column: 23, scope: !658)
!692 = !DILocation(line: 363, column: 56, scope: !658)
!693 = !DILocation(line: 363, column: 39, scope: !658)
!694 = !DILocation(line: 363, column: 73, scope: !658)
!695 = !DILocation(line: 363, column: 65, scope: !658)
!696 = !DILocation(line: 363, column: 31, scope: !658, atomGroup: 12, atomRank: 2)
!697 = !DILocation(line: 364, column: 5, scope: !658)
!698 = !DILocation(line: 366, column: 1, scope: !645)
!699 = !DILocation(line: 366, column: 1, scope: !645, atomGroup: 14, atomRank: 1)
!700 = !DISubprogram(name: "BtlOpp_GetDelta", scope: !245, file: !245, line: 108, type: !701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!701 = !DISubroutineType(types: !702)
!702 = !{null, !248, !660}
!703 = !DISubprogram(name: "Vec3_Length", scope: !245, file: !245, line: 23, type: !704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DISubroutineType(types: !705)
!705 = !{!34, !660}
!706 = !DISubprogram(name: "Vec3_Normalize", scope: !245, file: !245, line: 24, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!707 = !DISubroutineType(types: !708)
!708 = !{null, !660, !660}
!709 = !DISubprogram(name: "Vec3_Dot", scope: !245, file: !245, line: 25, type: !710, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!710 = !DISubroutineType(types: !711)
!711 = !{!34, !660, !660}
!712 = distinct !DISubprogram(name: "BtlAct_ScaleSpeedByDist", scope: !245, file: !245, line: 369, type: !713, scopeLine: 369, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !715, keyInstructions: true)
!713 = !DISubroutineType(types: !714)
!714 = !{!34, !248, !34, !34, !34}
!715 = !{!716, !717, !718, !719, !720, !721, !722}
!716 = !DILocalVariable(name: "chr", arg: 1, scope: !712, file: !245, line: 369, type: !248)
!717 = !DILocalVariable(name: "speed", arg: 2, scope: !712, file: !245, line: 369, type: !34)
!718 = !DILocalVariable(name: "range", arg: 3, scope: !712, file: !245, line: 369, type: !34)
!719 = !DILocalVariable(name: "frames", arg: 4, scope: !712, file: !245, line: 369, type: !34)
!720 = !DILocalVariable(name: "limit", scope: !712, file: !245, line: 370, type: !34)
!721 = !DILocalVariable(name: "travel", scope: !712, file: !245, line: 371, type: !34)
!722 = !DILocalVariable(name: "scale", scope: !712, file: !245, line: 372, type: !34)
!723 = !DILocation(line: 0, scope: !712)
!724 = !DILocation(line: 374, column: 10, scope: !725)
!725 = distinct !DILexicalBlock(scope: !712, file: !245, line: 374, column: 9)
!726 = !DILocation(line: 374, column: 10, scope: !725, atomGroup: 1, atomRank: 2)
!727 = !DILocation(line: 374, column: 9, scope: !725, atomGroup: 1, atomRank: 1)
!728 = !DILocation(line: 377, column: 20, scope: !712, atomGroup: 3, atomRank: 2)
!729 = !DILocation(line: 378, column: 21, scope: !712)
!730 = !DILocation(line: 378, column: 19, scope: !712, atomGroup: 4, atomRank: 2)
!731 = !DILocation(line: 380, column: 15, scope: !732, atomGroup: 6, atomRank: 2)
!732 = distinct !DILexicalBlock(scope: !712, file: !245, line: 380, column: 9)
!733 = !DILocation(line: 380, column: 24, scope: !732, atomGroup: 6, atomRank: 1)
!734 = !DILocation(line: 383, column: 18, scope: !712, atomGroup: 9, atomRank: 2)
!735 = !DILocation(line: 383, column: 5, scope: !712, atomGroup: 9, atomRank: 1)
!736 = !DILocation(line: 384, column: 1, scope: !712, atomGroup: 10, atomRank: 1)
!737 = !DISubprogram(name: "BtlOpp_GetDistanceXZ", scope: !245, file: !245, line: 109, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!738 = distinct !DISubprogram(name: "BtlAct_SetPitchMotion", scope: !245, file: !245, line: 387, type: !739, scopeLine: 387, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !741, keyInstructions: true)
!739 = !DISubroutineType(types: !740)
!740 = !{null, !248, !6, !6, !6}
!741 = !{!742, !743, !744, !745, !746, !747, !748, !749, !750}
!742 = !DILocalVariable(name: "chr", arg: 1, scope: !738, file: !245, line: 387, type: !248)
!743 = !DILocalVariable(name: "motionUp", arg: 2, scope: !738, file: !245, line: 387, type: !6)
!744 = !DILocalVariable(name: "motionDown", arg: 3, scope: !738, file: !245, line: 387, type: !6)
!745 = !DILocalVariable(name: "recalc", arg: 4, scope: !738, file: !245, line: 387, type: !6)
!746 = !DILocalVariable(name: "own", scope: !738, file: !245, line: 388, type: !154)
!747 = !DILocalVariable(name: "other", scope: !738, file: !245, line: 389, type: !154)
!748 = !DILocalVariable(name: "dir", scope: !738, file: !245, line: 390, type: !154)
!749 = !DILocalVariable(name: "len", scope: !738, file: !245, line: 391, type: !34)
!750 = !DILocalVariable(name: "t", scope: !738, file: !245, line: 392, type: !34)
!751 = distinct !DIAssignID()
!752 = !DILocation(line: 0, scope: !738)
!753 = distinct !DIAssignID()
!754 = distinct !DIAssignID()
!755 = !DILocation(line: 388, column: 5, scope: !738)
!756 = !DILocation(line: 389, column: 5, scope: !738)
!757 = !DILocation(line: 390, column: 5, scope: !738)
!758 = !DILocation(line: 394, column: 10, scope: !759)
!759 = distinct !DILexicalBlock(scope: !738, file: !245, line: 394, column: 9)
!760 = !DILocation(line: 394, column: 10, scope: !759, atomGroup: 1, atomRank: 2)
!761 = !DILocation(line: 394, column: 9, scope: !759, atomGroup: 1, atomRank: 1)
!762 = !DILocation(line: 395, column: 14, scope: !763)
!763 = distinct !DILexicalBlock(scope: !759, file: !245, line: 394, column: 36)
!764 = !DILocation(line: 395, column: 20, scope: !763, atomGroup: 2, atomRank: 1)
!765 = !DILocation(line: 396, column: 9, scope: !763, atomGroup: 3, atomRank: 1)
!766 = !DILocation(line: 398, column: 9, scope: !767, atomGroup: 4, atomRank: 2)
!767 = distinct !DILexicalBlock(scope: !738, file: !245, line: 398, column: 9)
!768 = !DILocation(line: 398, column: 9, scope: !767, atomGroup: 4, atomRank: 1)
!769 = !DILocation(line: 409, column: 14, scope: !738)
!770 = !DILocation(line: 399, column: 36, scope: !771)
!771 = distinct !DILexicalBlock(scope: !767, file: !245, line: 398, column: 17)
!772 = !DILocation(line: 399, column: 9, scope: !771)
!773 = !DILocation(line: 400, column: 9, scope: !771)
!774 = !DILocation(line: 401, column: 9, scope: !771)
!775 = !DILocation(line: 402, column: 15, scope: !771, atomGroup: 5, atomRank: 2)
!776 = !DILocation(line: 403, column: 27, scope: !777, atomGroup: 6, atomRank: 2)
!777 = distinct !DILexicalBlock(scope: !771, file: !245, line: 403, column: 13)
!778 = !DILocation(line: 403, column: 27, scope: !777, atomGroup: 6, atomRank: 1)
!779 = !DILocation(line: 404, column: 50, scope: !780)
!780 = distinct !DILexicalBlock(scope: !777, file: !245, line: 403, column: 34)
!781 = !DILocation(line: 404, column: 13, scope: !780)
!782 = !DILocation(line: 405, column: 9, scope: !780)
!783 = !DILocation(line: 406, column: 36, scope: !771)
!784 = !DILocation(line: 406, column: 17, scope: !771, atomGroup: 7, atomRank: 2)
!785 = !DILocation(line: 406, column: 15, scope: !771, atomGroup: 7, atomRank: 1)
!786 = distinct !DIAssignID()
!787 = !DILocation(line: 407, column: 23, scope: !771)
!788 = !DILocation(line: 407, column: 22, scope: !771, atomGroup: 8, atomRank: 2)
!789 = !DILocation(line: 407, column: 14, scope: !771)
!790 = !DILocation(line: 407, column: 20, scope: !771, atomGroup: 8, atomRank: 1)
!791 = !DILocation(line: 408, column: 5, scope: !771)
!792 = !DILocation(line: 409, column: 20, scope: !738, atomGroup: 9, atomRank: 2)
!793 = !DILocation(line: 410, column: 11, scope: !794, atomGroup: 10, atomRank: 2)
!794 = distinct !DILexicalBlock(scope: !738, file: !245, line: 410, column: 9)
!795 = !DILocation(line: 410, column: 11, scope: !794, atomGroup: 10, atomRank: 1)
!796 = !DILocation(line: 413, column: 23, scope: !797, atomGroup: 12, atomRank: 2)
!797 = distinct !DILexicalBlock(scope: !738, file: !245, line: 413, column: 9)
!798 = !DILocation(line: 413, column: 23, scope: !797, atomGroup: 12, atomRank: 1)
!799 = !DILocation(line: 416, column: 11, scope: !800, atomGroup: 14, atomRank: 2)
!800 = distinct !DILexicalBlock(scope: !738, file: !245, line: 416, column: 9)
!801 = !DILocation(line: 416, column: 11, scope: !800, atomGroup: 14, atomRank: 1)
!802 = !DILocation(line: 417, column: 32, scope: !803)
!803 = distinct !DILexicalBlock(scope: !800, file: !245, line: 416, column: 21)
!804 = !DILocation(line: 417, column: 9, scope: !803)
!805 = !DILocation(line: 418, column: 9, scope: !803)
!806 = !DILocation(line: 419, column: 5, scope: !803)
!807 = !DILocation(line: 420, column: 9, scope: !808)
!808 = distinct !DILexicalBlock(scope: !800, file: !245, line: 419, column: 12)
!809 = !DILocation(line: 421, column: 9, scope: !808)
!810 = !DILocation(line: 423, column: 1, scope: !738)
!811 = !DILocation(line: 423, column: 1, scope: !738, atomGroup: 15, atomRank: 1)
!812 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !245, file: !245, line: 128, type: !813, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!813 = !DISubroutineType(types: !814)
!814 = !{null, !6, !6, !660}
!815 = !DISubprogram(name: "BtlOpp_GetNodePos", scope: !245, file: !245, line: 112, type: !816, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!816 = !DISubroutineType(types: !817)
!817 = !{null, !248, !6, !660}
!818 = !DISubprogram(name: "Vec4_Sub", scope: !245, file: !245, line: 27, type: !819, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!819 = !DISubroutineType(types: !820)
!820 = !{null, !660, !660, !660}
!821 = !DISubprogram(name: "Vec4_Scale", scope: !245, file: !245, line: 28, type: !822, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!822 = !DISubroutineType(types: !823)
!823 = !{null, !660, !660, !34}
!824 = !DISubprogram(name: "BtlUtil_ClampF", scope: !245, file: !245, line: 36, type: !825, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!825 = !DISubroutineType(types: !826)
!826 = !{!34, !34, !34, !34}
!827 = !DISubprogram(name: "Mathf_Asin", scope: !245, file: !245, line: 22, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!828 = !DISubprogram(name: "BtlAnim_SetUnkC8C", scope: !245, file: !245, line: 67, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!829 = !DISubroutineType(types: !830)
!830 = !{null, !248, !34}
!831 = !DISubprogram(name: "BtlAnim_PlaySub", scope: !245, file: !245, line: 66, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!832 = distinct !DISubprogram(name: "BtlAct_IsAirMotion", scope: !245, file: !245, line: 426, type: !371, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !833, keyInstructions: true)
!833 = !{!834, !835}
!834 = !DILocalVariable(name: "chr", arg: 1, scope: !832, file: !245, line: 426, type: !248)
!835 = !DILocalVariable(name: "useSaved", arg: 2, scope: !832, file: !245, line: 426, type: !6)
!836 = !DILocation(line: 0, scope: !832)
!837 = !DILocation(line: 427, column: 9, scope: !838)
!838 = distinct !DILexicalBlock(scope: !832, file: !245, line: 427, column: 9)
!839 = !DILocation(line: 427, column: 9, scope: !838, atomGroup: 1, atomRank: 2)
!840 = !DILocation(line: 427, column: 9, scope: !838, atomGroup: 1, atomRank: 1)
!841 = !DILocation(line: 430, column: 9, scope: !842)
!842 = distinct !DILexicalBlock(scope: !832, file: !245, line: 430, column: 9)
!843 = !DILocation(line: 430, column: 9, scope: !842, atomGroup: 3, atomRank: 2)
!844 = !DILocation(line: 430, column: 9, scope: !842, atomGroup: 3, atomRank: 1)
!845 = !DILocation(line: 433, column: 9, scope: !846, atomGroup: 5, atomRank: 2)
!846 = distinct !DILexicalBlock(scope: !832, file: !245, line: 433, column: 9)
!847 = !DILocation(line: 433, column: 18, scope: !846, atomGroup: 5, atomRank: 1)
!848 = !DILocation(line: 433, column: 26, scope: !846)
!849 = !DILocation(line: 433, column: 33, scope: !846, atomGroup: 6, atomRank: 2)
!850 = !DILocation(line: 433, column: 18, scope: !846, atomGroup: 6, atomRank: 1)
!851 = !DILocation(line: 434, column: 21, scope: !852)
!852 = distinct !DILexicalBlock(scope: !846, file: !245, line: 433, column: 39)
!853 = !DILocation(line: 434, column: 21, scope: !852, atomGroup: 7, atomRank: 2)
!854 = !DILocation(line: 434, column: 9, scope: !852, atomGroup: 7, atomRank: 1)
!855 = !DILocation(line: 436, column: 26, scope: !856)
!856 = distinct !DILexicalBlock(scope: !832, file: !245, line: 436, column: 9)
!857 = !DILocation(line: 436, column: 9, scope: !856)
!858 = !DILocation(line: 440, column: 1, scope: !832, atomGroup: 11, atomRank: 1)
!859 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !245, file: !245, line: 71, type: !860, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!860 = !DISubroutineType(types: !861)
!861 = !{!3, !6}
!862 = !DISubprogram(name: "BtlAnim_GetId", scope: !245, file: !245, line: 69, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!863 = distinct !DISubprogram(name: "BtlAct_PrepareSwitch", scope: !245, file: !245, line: 443, type: !291, scopeLine: 443, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !864, keyInstructions: true)
!864 = !{!865}
!865 = !DILocalVariable(name: "chr", arg: 1, scope: !863, file: !245, line: 443, type: !248)
!866 = !DILocation(line: 0, scope: !863)
!867 = !DILocation(line: 444, column: 25, scope: !863, atomGroup: 1, atomRank: 2)
!868 = !DILocation(line: 444, column: 10, scope: !863)
!869 = !DILocation(line: 444, column: 23, scope: !863, atomGroup: 1, atomRank: 1)
!870 = !DILocation(line: 445, column: 24, scope: !863)
!871 = !DILocation(line: 445, column: 63, scope: !863, atomGroup: 2, atomRank: 2)
!872 = !DILocation(line: 445, column: 10, scope: !863)
!873 = !DILocation(line: 445, column: 22, scope: !863, atomGroup: 2, atomRank: 1)
!874 = !DILocation(line: 446, column: 50, scope: !863)
!875 = !DILocation(line: 446, column: 26, scope: !863)
!876 = !DILocation(line: 446, column: 65, scope: !863)
!877 = !DILocation(line: 446, column: 65, scope: !863, atomGroup: 3, atomRank: 2)
!878 = !DILocation(line: 446, column: 10, scope: !863)
!879 = !DILocation(line: 446, column: 24, scope: !863, atomGroup: 3, atomRank: 1)
!880 = !DILocation(line: 447, column: 53, scope: !863)
!881 = !DILocation(line: 447, column: 24, scope: !863)
!882 = !DILocation(line: 447, column: 68, scope: !863)
!883 = !DILocation(line: 447, column: 68, scope: !863, atomGroup: 4, atomRank: 2)
!884 = !DILocation(line: 447, column: 10, scope: !863)
!885 = !DILocation(line: 447, column: 22, scope: !863, atomGroup: 4, atomRank: 1)
!886 = !DILocation(line: 448, column: 38, scope: !887)
!887 = distinct !DILexicalBlock(scope: !863, file: !245, line: 448, column: 9)
!888 = !DILocation(line: 448, column: 9, scope: !887)
!889 = !DILocation(line: 448, column: 53, scope: !887)
!890 = !DILocation(line: 448, column: 59, scope: !887, atomGroup: 5, atomRank: 2)
!891 = !DILocation(line: 448, column: 59, scope: !887, atomGroup: 5, atomRank: 1)
!892 = !DILocation(line: 453, column: 28, scope: !893, atomGroup: 9, atomRank: 2)
!893 = distinct !DILexicalBlock(scope: !887, file: !245, line: 452, column: 12)
!894 = !DILocation(line: 0, scope: !887)
!895 = !DILocation(line: 457, column: 1, scope: !863, atomGroup: 12, atomRank: 1)
!896 = !DISubprogram(name: "BtlMember_GetSwitchTarget", scope: !245, file: !245, line: 87, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!897 = !DISubprogram(name: "BtlMember_Get", scope: !245, file: !245, line: 82, type: !898, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!898 = !DISubroutineType(types: !899)
!899 = !{!900, !248, !6}
!900 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !901, size: 64)
!901 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActMember", file: !13, line: 107, baseType: !902)
!902 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActMember", file: !13, line: 101, size: 928, elements: !903)
!903 = !{!904, !905, !906, !907, !911}
!904 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !902, file: !13, line: 102, baseType: !6, size: 32)
!905 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !902, file: !13, line: 103, baseType: !6, size: 32, offset: 32)
!906 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !902, file: !13, line: 104, baseType: !6, size: 32, offset: 64)
!907 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !902, file: !13, line: 105, baseType: !908, size: 416, offset: 96)
!908 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 416, elements: !909)
!909 = !{!910}
!910 = !DISubrange(count: 52)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "vitals", scope: !902, file: !13, line: 106, baseType: !912, size: 416, offset: 512)
!912 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActVitals", file: !13, line: 99, baseType: !913)
!913 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActVitals", file: !13, line: 87, size: 416, elements: !914)
!914 = !{!915, !916, !917, !918, !919, !920, !921, !922, !923, !924, !925}
!915 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !913, file: !13, line: 88, baseType: !6, size: 32)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "hpMax", scope: !913, file: !13, line: 89, baseType: !6, size: 32, offset: 32)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !913, file: !13, line: 90, baseType: !6, size: 32, offset: 64)
!918 = !DIDerivedType(tag: DW_TAG_member, name: "gaugeB", scope: !913, file: !13, line: 91, baseType: !6, size: 32, offset: 96)
!919 = !DIDerivedType(tag: DW_TAG_member, name: "gaugeBMax", scope: !913, file: !13, line: 92, baseType: !6, size: 32, offset: 128)
!920 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !913, file: !13, line: 93, baseType: !141, size: 96, offset: 160)
!921 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !913, file: !13, line: 94, baseType: !6, size: 32, offset: 256)
!922 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !913, file: !13, line: 95, baseType: !6, size: 32, offset: 288)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !913, file: !13, line: 96, baseType: !6, size: 32, offset: 320)
!924 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !913, file: !13, line: 97, baseType: !6, size: 32, offset: 352)
!925 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !913, file: !13, line: 98, baseType: !6, size: 32, offset: 384)
!926 = !DISubprogram(name: "BtlMember_GetGauge", scope: !245, file: !245, line: 84, type: !927, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!927 = !DISubroutineType(types: !928)
!928 = !{!929, !248, !6}
!929 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !912, size: 64)
!930 = distinct !DISubprogram(name: "BtlAct_PushAngle", scope: !245, file: !245, line: 460, type: !931, scopeLine: 460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !933, keyInstructions: true)
!931 = !DISubroutineType(types: !932)
!932 = !{null, !248, !34, !34, !34}
!933 = !{!934, !935, !936, !937, !938, !939, !941, !942}
!934 = !DILocalVariable(name: "chr", arg: 1, scope: !930, file: !245, line: 460, type: !248)
!935 = !DILocalVariable(name: "angle", arg: 2, scope: !930, file: !245, line: 460, type: !34)
!936 = !DILocalVariable(name: "speed", arg: 3, scope: !930, file: !245, line: 460, type: !34)
!937 = !DILocalVariable(name: "arg", arg: 4, scope: !930, file: !245, line: 460, type: !34)
!938 = !DILocalVariable(name: "v", scope: !930, file: !245, line: 461, type: !154)
!939 = !DILocalVariable(name: "__r2l7", scope: !940, file: !245, line: 467, type: !34)
!940 = distinct !DILexicalBlock(scope: !930, file: !245, line: 467, column: 6)
!941 = !DILocalVariable(name: "__r2l8", scope: !940, file: !245, line: 467, type: !660)
!942 = !DILocalVariable(name: "__r2l9", scope: !940, file: !245, line: 467, type: !943)
!943 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!944 = distinct !DIAssignID()
!945 = !DILocation(line: 0, scope: !930)
!946 = !DILocation(line: 461, column: 5, scope: !930)
!947 = !DILocation(line: 463, column: 11, scope: !930)
!948 = !DILocation(line: 463, column: 28, scope: !930, atomGroup: 1, atomRank: 2)
!949 = !DILocation(line: 463, column: 9, scope: !930, atomGroup: 1, atomRank: 1)
!950 = distinct !DIAssignID()
!951 = !DILocation(line: 464, column: 7, scope: !930)
!952 = !DILocation(line: 464, column: 9, scope: !930, atomGroup: 2, atomRank: 1)
!953 = distinct !DIAssignID()
!954 = !DILocation(line: 465, column: 11, scope: !930)
!955 = !DILocation(line: 465, column: 28, scope: !930, atomGroup: 3, atomRank: 2)
!956 = !DILocation(line: 465, column: 7, scope: !930)
!957 = !DILocation(line: 465, column: 9, scope: !930, atomGroup: 3, atomRank: 1)
!958 = distinct !DIAssignID()
!959 = !DILocation(line: 466, column: 7, scope: !930)
!960 = !DILocation(line: 466, column: 9, scope: !930, atomGroup: 4, atomRank: 1)
!961 = distinct !DIAssignID()
!962 = !DILocation(line: 0, scope: !940)
!963 = !DILocation(line: 467, column: 85, scope: !940, atomGroup: 7, atomRank: 2)
!964 = !DILocation(line: 467, column: 107, scope: !940)
!965 = !DILocation(line: 468, column: 1, scope: !930)
!966 = !DILocation(line: 468, column: 1, scope: !930, atomGroup: 8, atomRank: 1)
!967 = !DISubprogram(name: "Mathf_Sin", scope: !245, file: !245, line: 20, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!968 = !DISubprogram(name: "Mathf_Cos", scope: !245, file: !245, line: 21, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!969 = !DISubprogram(name: "BtlChar_GetObj", scope: !245, file: !245, line: 41, type: !970, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!970 = !DISubroutineType(types: !971)
!971 = !{!943, !248}
!972 = !DISubprogram(name: "BtlObj_AddPush", scope: !245, file: !245, line: 149, type: !973, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!973 = !DISubroutineType(types: !974)
!974 = !{null, !943, !660, !34}
!975 = distinct !DISubprogram(name: "BtlAct_PushDir", scope: !245, file: !245, line: 471, type: !976, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !978, keyInstructions: true)
!976 = !DISubroutineType(types: !977)
!977 = !{null, !248, !660, !34, !34}
!978 = !{!979, !980, !981, !982, !983, !984, !985, !989, !990}
!979 = !DILocalVariable(name: "chr", arg: 1, scope: !975, file: !245, line: 471, type: !248)
!980 = !DILocalVariable(name: "dir", arg: 2, scope: !975, file: !245, line: 471, type: !660)
!981 = !DILocalVariable(name: "speed", arg: 3, scope: !975, file: !245, line: 471, type: !34)
!982 = !DILocalVariable(name: "arg", arg: 4, scope: !975, file: !245, line: 471, type: !34)
!983 = !DILocalVariable(name: "v", scope: !975, file: !245, line: 472, type: !154)
!984 = !DILocalVariable(name: "len", scope: !975, file: !245, line: 473, type: !34)
!985 = !DILocalVariable(name: "__r2l10", scope: !986, file: !245, line: 479, type: !34)
!986 = distinct !DILexicalBlock(scope: !987, file: !245, line: 479, column: 10)
!987 = distinct !DILexicalBlock(scope: !988, file: !245, line: 476, column: 33)
!988 = distinct !DILexicalBlock(scope: !975, file: !245, line: 476, column: 9)
!989 = !DILocalVariable(name: "__r2l11", scope: !986, file: !245, line: 479, type: !660)
!990 = !DILocalVariable(name: "__r2l12", scope: !986, file: !245, line: 479, type: !943)
!991 = distinct !DIAssignID()
!992 = !DILocation(line: 0, scope: !975)
!993 = !DILocation(line: 472, column: 5, scope: !975)
!994 = !DILocation(line: 475, column: 11, scope: !975, atomGroup: 1, atomRank: 2)
!995 = !DILocation(line: 476, column: 15, scope: !988, atomGroup: 2, atomRank: 2)
!996 = !DILocation(line: 476, column: 9, scope: !988, atomGroup: 2, atomRank: 1)
!997 = !DILocation(line: 477, column: 43, scope: !987)
!998 = !DILocation(line: 477, column: 9, scope: !987)
!999 = !DILocation(line: 478, column: 9, scope: !987)
!1000 = !DILocation(line: 0, scope: !986)
!1001 = !DILocation(line: 479, column: 92, scope: !986, atomGroup: 5, atomRank: 2)
!1002 = !DILocation(line: 479, column: 114, scope: !986)
!1003 = !DILocation(line: 480, column: 5, scope: !987)
!1004 = !DILocation(line: 481, column: 1, scope: !975)
!1005 = !DILocation(line: 481, column: 1, scope: !975, atomGroup: 6, atomRank: 1)
!1006 = distinct !DISubprogram(name: "BtlAct_SetObjUnk", scope: !245, file: !245, line: 484, type: !1007, scopeLine: 484, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1009, keyInstructions: true)
!1007 = !DISubroutineType(types: !1008)
!1008 = !{null, !248, !34, !34}
!1009 = !{!1010, !1011, !1012, !1013, !1015, !1016}
!1010 = !DILocalVariable(name: "chr", arg: 1, scope: !1006, file: !245, line: 484, type: !248)
!1011 = !DILocalVariable(name: "a", arg: 2, scope: !1006, file: !245, line: 484, type: !34)
!1012 = !DILocalVariable(name: "b", arg: 3, scope: !1006, file: !245, line: 484, type: !34)
!1013 = !DILocalVariable(name: "__r2l13", scope: !1014, file: !245, line: 485, type: !34)
!1014 = distinct !DILexicalBlock(scope: !1006, file: !245, line: 485, column: 6)
!1015 = !DILocalVariable(name: "__r2l14", scope: !1014, file: !245, line: 485, type: !34)
!1016 = !DILocalVariable(name: "__r2l15", scope: !1014, file: !245, line: 485, type: !943)
!1017 = !DILocation(line: 0, scope: !1006)
!1018 = !DILocation(line: 0, scope: !1014)
!1019 = !DILocation(line: 485, column: 85, scope: !1014, atomGroup: 3, atomRank: 2)
!1020 = !DILocation(line: 485, column: 107, scope: !1014)
!1021 = !DILocation(line: 486, column: 1, scope: !1006, atomGroup: 4, atomRank: 1)
!1022 = !DISubprogram(name: "BtlObj_AddSway", scope: !245, file: !245, line: 150, type: !1023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1023 = !DISubroutineType(types: !1024)
!1024 = !{null, !943, !34, !34}
!1025 = distinct !DISubprogram(name: "BtlAct_IsAttackId", scope: !245, file: !245, line: 489, type: !362, scopeLine: 489, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1026, keyInstructions: true)
!1026 = !{!1027}
!1027 = !DILocalVariable(name: "id", arg: 1, scope: !1025, file: !245, line: 489, type: !6)
!1028 = !DILocation(line: 0, scope: !1025)
!1029 = !DILocation(line: 490, column: 21, scope: !1025)
!1030 = !DILocation(line: 490, column: 29, scope: !1025, atomGroup: 1, atomRank: 3)
!1031 = !DILocation(line: 490, column: 29, scope: !1025, atomGroup: 1, atomRank: 2)
!1032 = !DILocation(line: 490, column: 5, scope: !1025, atomGroup: 1, atomRank: 1)
!1033 = distinct !DISubprogram(name: "BtlAct_TestAttackSkill", scope: !245, file: !245, line: 506, type: !371, scopeLine: 506, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1034, keyInstructions: true)
!1034 = !{!1035, !1036, !1037}
!1035 = !DILocalVariable(name: "chr", arg: 1, scope: !1033, file: !245, line: 506, type: !248)
!1036 = !DILocalVariable(name: "attack", arg: 2, scope: !1033, file: !245, line: 506, type: !6)
!1037 = !DILocalVariable(name: "bit", scope: !1033, file: !245, line: 507, type: !6)
!1038 = !DILocation(line: 0, scope: !1033)
!1039 = !DILocalVariable(name: "attack", arg: 1, scope: !1040, file: !245, line: 494, type: !6)
!1040 = distinct !DISubprogram(name: "BtlAct_GetAttackRec", scope: !245, file: !245, line: 494, type: !1041, scopeLine: 494, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1065, keyInstructions: true)
!1041 = !DISubroutineType(types: !1042)
!1042 = !{!1043, !6}
!1043 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1044, size: 64)
!1044 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActAttackRec", file: !13, line: 84, baseType: !1045)
!1045 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActAttackRec", file: !13, line: 68, size: 192, elements: !1046)
!1046 = !{!1047, !1048, !1049, !1051, !1052, !1053, !1056, !1057, !1058, !1059, !1060, !1061, !1062, !1063, !1064}
!1047 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1045, file: !13, line: 69, baseType: !21, size: 8)
!1048 = !DIDerivedType(tag: DW_TAG_member, name: "unk1", scope: !1045, file: !13, line: 70, baseType: !21, size: 8, offset: 8)
!1049 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !1045, file: !13, line: 71, baseType: !1050, size: 16, offset: 16)
!1050 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 16, elements: !94)
!1051 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !1045, file: !13, line: 72, baseType: !88, size: 8, offset: 32)
!1052 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !1045, file: !13, line: 73, baseType: !88, size: 8, offset: 40)
!1053 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !1045, file: !13, line: 74, baseType: !1054, size: 16, offset: 48)
!1054 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !4, line: 16, baseType: !1055)
!1055 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1056 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1045, file: !13, line: 75, baseType: !34, size: 32, offset: 64)
!1057 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !1045, file: !13, line: 76, baseType: !88, size: 8, offset: 96)
!1058 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !1045, file: !13, line: 77, baseType: !93, size: 16, offset: 104)
!1059 = !DIDerivedType(tag: DW_TAG_member, name: "followAlt", scope: !1045, file: !13, line: 78, baseType: !93, size: 16, offset: 120)
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !1045, file: !13, line: 79, baseType: !88, size: 8, offset: 136)
!1061 = !DIDerivedType(tag: DW_TAG_member, name: "cutAlt", scope: !1045, file: !13, line: 80, baseType: !88, size: 8, offset: 144)
!1062 = !DIDerivedType(tag: DW_TAG_member, name: "needSkill", scope: !1045, file: !13, line: 81, baseType: !88, size: 8, offset: 152)
!1063 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1045, file: !13, line: 82, baseType: !1054, size: 16, offset: 160)
!1064 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !1045, file: !13, line: 83, baseType: !1050, size: 16, offset: 176)
!1065 = !{!1039}
!1066 = !DILocation(line: 0, scope: !1040, inlinedAt: !1067)
!1067 = distinct !DILocation(line: 507, column: 15, scope: !1033)
!1068 = !DILocation(line: 495, column: 13, scope: !1040, inlinedAt: !1067)
!1069 = !DILocation(line: 495, column: 24, scope: !1040, inlinedAt: !1067)
!1070 = !DILocation(line: 495, column: 13, scope: !1040, inlinedAt: !1067, atomGroup: 1, atomRank: 3)
!1071 = !DILocation(line: 495, column: 12, scope: !1040, inlinedAt: !1067, atomGroup: 1, atomRank: 2)
!1072 = !DILocation(line: 507, column: 44, scope: !1033)
!1073 = !DILocation(line: 507, column: 44, scope: !1033, atomGroup: 1, atomRank: 3)
!1074 = !DILocation(line: 507, column: 15, scope: !1033, atomGroup: 1, atomRank: 2)
!1075 = !DILocation(line: 509, column: 13, scope: !1076, atomGroup: 2, atomRank: 2)
!1076 = distinct !DILexicalBlock(scope: !1033, file: !245, line: 509, column: 9)
!1077 = !DILocation(line: 509, column: 13, scope: !1076, atomGroup: 2, atomRank: 1)
!1078 = !DILocation(line: 510, column: 22, scope: !1079, atomGroup: 3, atomRank: 2)
!1079 = distinct !DILexicalBlock(scope: !1080, file: !245, line: 510, column: 13)
!1080 = distinct !DILexicalBlock(scope: !1076, file: !245, line: 509, column: 19)
!1081 = !DILocation(line: 510, column: 22, scope: !1079, atomGroup: 3, atomRank: 1)
!1082 = !DILocation(line: 511, column: 45, scope: !1083)
!1083 = distinct !DILexicalBlock(scope: !1084, file: !245, line: 511, column: 17)
!1084 = distinct !DILexicalBlock(scope: !1079, file: !245, line: 510, column: 31)
!1085 = !DILocalVariable(name: "chr", arg: 1, scope: !1086, file: !245, line: 502, type: !248)
!1086 = distinct !DISubprogram(name: "BtlAct_TestSkillHi", scope: !245, file: !245, line: 502, type: !371, scopeLine: 502, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1087, keyInstructions: true)
!1087 = !{!1085, !1088}
!1088 = !DILocalVariable(name: "bit", arg: 2, scope: !1086, file: !245, line: 502, type: !6)
!1089 = !DILocation(line: 0, scope: !1086, inlinedAt: !1090)
!1090 = distinct !DILocation(line: 511, column: 17, scope: !1083)
!1091 = !DILocation(line: 503, column: 12, scope: !1086, inlinedAt: !1090)
!1092 = !DILocation(line: 503, column: 41, scope: !1086, inlinedAt: !1090)
!1093 = !DILocation(line: 503, column: 36, scope: !1086, inlinedAt: !1090, atomGroup: 1, atomRank: 2)
!1094 = !DILocation(line: 511, column: 17, scope: !1083, atomGroup: 4, atomRank: 2)
!1095 = !DILocation(line: 511, column: 17, scope: !1083, atomGroup: 4, atomRank: 1)
!1096 = !DILocalVariable(name: "chr", arg: 1, scope: !1097, file: !245, line: 498, type: !248)
!1097 = distinct !DISubprogram(name: "BtlAct_TestSkillLo", scope: !245, file: !245, line: 498, type: !371, scopeLine: 498, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1098, keyInstructions: true)
!1098 = !{!1096, !1099}
!1099 = !DILocalVariable(name: "bit", arg: 2, scope: !1097, file: !245, line: 498, type: !6)
!1100 = !DILocation(line: 0, scope: !1097, inlinedAt: !1101)
!1101 = distinct !DILocation(line: 514, column: 20, scope: !1102)
!1102 = distinct !DILexicalBlock(scope: !1079, file: !245, line: 514, column: 20)
!1103 = !DILocation(line: 499, column: 12, scope: !1097, inlinedAt: !1101)
!1104 = !DILocation(line: 499, column: 41, scope: !1097, inlinedAt: !1101)
!1105 = !DILocation(line: 499, column: 36, scope: !1097, inlinedAt: !1101, atomGroup: 1, atomRank: 2)
!1106 = !DILocation(line: 514, column: 20, scope: !1102, atomGroup: 6, atomRank: 2)
!1107 = !DILocation(line: 514, column: 20, scope: !1102, atomGroup: 6, atomRank: 1)
!1108 = !DILocation(line: 517, column: 9, scope: !1080, atomGroup: 8, atomRank: 1)
!1109 = !DILocation(line: 520, column: 1, scope: !1033, atomGroup: 10, atomRank: 1)
!1110 = distinct !DISubprogram(name: "BtlAct_PrepareAttack", scope: !245, file: !245, line: 523, type: !246, scopeLine: 523, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1111, keyInstructions: true)
!1111 = !{!1112, !1113, !1114, !1116, !1117}
!1112 = !DILocalVariable(name: "chr", arg: 1, scope: !1110, file: !245, line: 523, type: !248)
!1113 = !DILocalVariable(name: "id", arg: 2, scope: !1110, file: !245, line: 523, type: !6)
!1114 = !DILocalVariable(name: "rec", scope: !1110, file: !245, line: 524, type: !1115)
!1115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1044, size: 32)
!1116 = !DILocalVariable(name: "i", scope: !1110, file: !245, line: 525, type: !6)
!1117 = !DILocalVariable(name: "v", scope: !1110, file: !245, line: 526, type: !34)
!1118 = !DILocation(line: 0, scope: !1110)
!1119 = !DILocation(line: 0, scope: !1025, inlinedAt: !1120)
!1120 = distinct !DILocation(line: 528, column: 9, scope: !1121)
!1121 = distinct !DILexicalBlock(scope: !1110, file: !245, line: 528, column: 9)
!1122 = !DILocation(line: 490, column: 21, scope: !1025, inlinedAt: !1120)
!1123 = !DILocation(line: 490, column: 29, scope: !1025, inlinedAt: !1120, atomGroup: 1, atomRank: 3)
!1124 = !DILocation(line: 528, column: 9, scope: !1121, atomGroup: 1, atomRank: 1)
!1125 = !DILocation(line: 0, scope: !1040, inlinedAt: !1126)
!1126 = distinct !DILocation(line: 529, column: 15, scope: !1127)
!1127 = distinct !DILexicalBlock(scope: !1121, file: !245, line: 528, column: 32)
!1128 = !DILocation(line: 495, column: 13, scope: !1040, inlinedAt: !1126)
!1129 = !DILocation(line: 495, column: 24, scope: !1040, inlinedAt: !1126)
!1130 = !DILocation(line: 495, column: 13, scope: !1040, inlinedAt: !1126, atomGroup: 1, atomRank: 3)
!1131 = !DILocation(line: 530, column: 18, scope: !1132)
!1132 = distinct !DILexicalBlock(scope: !1127, file: !245, line: 530, column: 13)
!1133 = !DILocation(line: 530, column: 24, scope: !1132, atomGroup: 3, atomRank: 2)
!1134 = !DILocation(line: 0, scope: !1132)
!1135 = !DILocation(line: 530, column: 24, scope: !1132, atomGroup: 3, atomRank: 1)
!1136 = !DILocation(line: 537, column: 50, scope: !1127)
!1137 = !DILocation(line: 537, column: 45, scope: !1127)
!1138 = !DILocation(line: 537, column: 33, scope: !1127, atomGroup: 8, atomRank: 3)
!1139 = !DILocation(line: 537, column: 33, scope: !1127, atomGroup: 8, atomRank: 2)
!1140 = !DILocation(line: 537, column: 14, scope: !1127)
!1141 = !DILocation(line: 537, column: 25, scope: !1127)
!1142 = !DILocation(line: 537, column: 31, scope: !1127, atomGroup: 8, atomRank: 1)
!1143 = !DILocation(line: 538, column: 38, scope: !1127)
!1144 = !DILocation(line: 538, column: 38, scope: !1127, atomGroup: 9, atomRank: 3)
!1145 = !DILocation(line: 538, column: 33, scope: !1127, atomGroup: 9, atomRank: 2)
!1146 = !DILocation(line: 538, column: 31, scope: !1127, atomGroup: 9, atomRank: 1)
!1147 = !DILocation(line: 539, column: 38, scope: !1127)
!1148 = !DILocation(line: 539, column: 33, scope: !1127)
!1149 = !DILocation(line: 539, column: 43, scope: !1127)
!1150 = !DILocation(line: 539, column: 59, scope: !1127, atomGroup: 10, atomRank: 2)
!1151 = !DILocation(line: 539, column: 25, scope: !1127)
!1152 = !DILocation(line: 539, column: 31, scope: !1127, atomGroup: 10, atomRank: 1)
!1153 = !DILocation(line: 540, column: 37, scope: !1127)
!1154 = !DILocation(line: 540, column: 37, scope: !1127, atomGroup: 11, atomRank: 2)
!1155 = !DILocation(line: 540, column: 25, scope: !1127)
!1156 = !DILocation(line: 540, column: 30, scope: !1127, atomGroup: 11, atomRank: 1)
!1157 = !DILocation(line: 541, column: 18, scope: !1158)
!1158 = distinct !DILexicalBlock(scope: !1127, file: !245, line: 541, column: 13)
!1159 = !DILocation(line: 541, column: 23, scope: !1158, atomGroup: 12, atomRank: 2)
!1160 = !DILocation(line: 541, column: 23, scope: !1158, atomGroup: 12, atomRank: 1)
!1161 = !DILocation(line: 546, column: 25, scope: !1127)
!1162 = !DILocation(line: 546, column: 31, scope: !1127, atomGroup: 15, atomRank: 1)
!1163 = !DILocation(line: 547, column: 38, scope: !1127)
!1164 = !DILocation(line: 547, column: 38, scope: !1127, atomGroup: 16, atomRank: 2)
!1165 = !DILocation(line: 547, column: 25, scope: !1127)
!1166 = !DILocation(line: 547, column: 31, scope: !1127, atomGroup: 16, atomRank: 1)
!1167 = !DILocation(line: 548, column: 25, scope: !1127)
!1168 = !DILocation(line: 548, column: 31, scope: !1127, atomGroup: 17, atomRank: 1)
!1169 = !DILocation(line: 549, column: 25, scope: !1127)
!1170 = !DILocation(line: 549, column: 31, scope: !1127, atomGroup: 18, atomRank: 1)
!1171 = !DILocation(line: 553, column: 18, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1127, file: !245, line: 553, column: 13)
!1173 = !DILocation(line: 553, column: 25, scope: !1172, atomGroup: 19, atomRank: 2)
!1174 = !DILocation(line: 553, column: 25, scope: !1172, atomGroup: 19, atomRank: 1)
!1175 = !DILocation(line: 554, column: 40, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !1172, file: !245, line: 553, column: 30)
!1177 = !DILocation(line: 554, column: 40, scope: !1176, atomGroup: 20, atomRank: 2)
!1178 = !DILocation(line: 555, column: 9, scope: !1176)
!1179 = !DILocation(line: 556, column: 22, scope: !1180)
!1180 = distinct !DILexicalBlock(scope: !1181, file: !245, line: 556, column: 17)
!1181 = distinct !DILexicalBlock(scope: !1172, file: !245, line: 555, column: 16)
!1182 = !DILocation(line: 556, column: 28, scope: !1180)
!1183 = !DILocation(line: 556, column: 28, scope: !1180, atomGroup: 21, atomRank: 2)
!1184 = !DILocation(line: 556, column: 28, scope: !1180, atomGroup: 21, atomRank: 1)
!1185 = !DILocation(line: 557, column: 26, scope: !1186)
!1186 = distinct !DILexicalBlock(scope: !1187, file: !245, line: 557, column: 21)
!1187 = distinct !DILexicalBlock(scope: !1180, file: !245, line: 556, column: 36)
!1188 = !DILocation(line: 557, column: 34, scope: !1186, atomGroup: 22, atomRank: 2)
!1189 = !DILocation(line: 557, column: 34, scope: !1186, atomGroup: 22, atomRank: 1)
!1190 = !DILocation(line: 558, column: 48, scope: !1191)
!1191 = distinct !DILexicalBlock(scope: !1186, file: !245, line: 557, column: 59)
!1192 = !DILocation(line: 558, column: 48, scope: !1191, atomGroup: 23, atomRank: 2)
!1193 = !DILocation(line: 559, column: 17, scope: !1191)
!1194 = !DILocation(line: 563, column: 39, scope: !1195)
!1195 = distinct !DILexicalBlock(scope: !1180, file: !245, line: 562, column: 20)
!1196 = !DILocation(line: 563, column: 39, scope: !1195, atomGroup: 26, atomRank: 2)
!1197 = !DILocation(line: 563, column: 39, scope: !1195, atomGroup: 26, atomRank: 1)
!1198 = !DILocation(line: 563, scope: !1195)
!1199 = !DILocation(line: 0, scope: !1172)
!1200 = !DILocation(line: 566, column: 13, scope: !1201)
!1201 = distinct !DILexicalBlock(scope: !1127, file: !245, line: 566, column: 13)
!1202 = !DILocation(line: 566, column: 13, scope: !1201, atomGroup: 27, atomRank: 2)
!1203 = !DILocation(line: 566, column: 38, scope: !1201, atomGroup: 27, atomRank: 1)
!1204 = !DILocation(line: 566, column: 42, scope: !1201)
!1205 = !DILocation(line: 566, column: 42, scope: !1201, atomGroup: 28, atomRank: 2)
!1206 = !DILocation(line: 566, column: 38, scope: !1201, atomGroup: 28, atomRank: 1)
!1207 = !DILocation(line: 568, column: 49, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1209, file: !245, line: 568, column: 21)
!1209 = distinct !DILexicalBlock(scope: !1210, file: !245, line: 567, column: 37)
!1210 = distinct !DILexicalBlock(scope: !1211, file: !245, line: 567, column: 13)
!1211 = distinct !DILexicalBlock(scope: !1201, file: !245, line: 566, column: 72)
!1212 = !DILocation(line: 0, scope: !1033, inlinedAt: !1213)
!1213 = distinct !DILocation(line: 568, column: 21, scope: !1208)
!1214 = !DILocation(line: 0, scope: !1040, inlinedAt: !1215)
!1215 = distinct !DILocation(line: 507, column: 15, scope: !1033, inlinedAt: !1213)
!1216 = !DILocation(line: 495, column: 13, scope: !1040, inlinedAt: !1215)
!1217 = !DILocation(line: 495, column: 24, scope: !1040, inlinedAt: !1215)
!1218 = !DILocation(line: 495, column: 13, scope: !1040, inlinedAt: !1215, atomGroup: 1, atomRank: 3)
!1219 = !DILocation(line: 495, column: 12, scope: !1040, inlinedAt: !1215, atomGroup: 1, atomRank: 2)
!1220 = !DILocation(line: 507, column: 44, scope: !1033, inlinedAt: !1213)
!1221 = !DILocation(line: 507, column: 44, scope: !1033, inlinedAt: !1213, atomGroup: 1, atomRank: 3)
!1222 = !DILocation(line: 507, column: 15, scope: !1033, inlinedAt: !1213, atomGroup: 1, atomRank: 2)
!1223 = !DILocation(line: 509, column: 13, scope: !1076, inlinedAt: !1213, atomGroup: 2, atomRank: 2)
!1224 = !DILocation(line: 509, column: 13, scope: !1076, inlinedAt: !1213, atomGroup: 2, atomRank: 1)
!1225 = !DILocation(line: 510, column: 22, scope: !1079, inlinedAt: !1213, atomGroup: 3, atomRank: 2)
!1226 = !DILocation(line: 510, column: 22, scope: !1079, inlinedAt: !1213, atomGroup: 3, atomRank: 1)
!1227 = !DILocation(line: 511, column: 45, scope: !1083, inlinedAt: !1213)
!1228 = !DILocation(line: 0, scope: !1086, inlinedAt: !1229)
!1229 = distinct !DILocation(line: 511, column: 17, scope: !1083, inlinedAt: !1213)
!1230 = !DILocation(line: 503, column: 12, scope: !1086, inlinedAt: !1229)
!1231 = !DILocation(line: 503, column: 41, scope: !1086, inlinedAt: !1229)
!1232 = !DILocation(line: 503, column: 36, scope: !1086, inlinedAt: !1229, atomGroup: 1, atomRank: 2)
!1233 = !DILocation(line: 511, column: 17, scope: !1083, inlinedAt: !1213, atomGroup: 4, atomRank: 2)
!1234 = !DILocation(line: 511, column: 17, scope: !1083, inlinedAt: !1213, atomGroup: 4, atomRank: 1)
!1235 = !DILocation(line: 0, scope: !1097, inlinedAt: !1236)
!1236 = distinct !DILocation(line: 514, column: 20, scope: !1102, inlinedAt: !1213)
!1237 = !DILocation(line: 499, column: 12, scope: !1097, inlinedAt: !1236)
!1238 = !DILocation(line: 499, column: 41, scope: !1097, inlinedAt: !1236)
!1239 = !DILocation(line: 499, column: 36, scope: !1097, inlinedAt: !1236, atomGroup: 1, atomRank: 2)
!1240 = !DILocation(line: 514, column: 20, scope: !1102, inlinedAt: !1213, atomGroup: 6, atomRank: 2)
!1241 = !DILocation(line: 514, column: 20, scope: !1102, inlinedAt: !1213, atomGroup: 6, atomRank: 1)
!1242 = !DILocation(line: 0, scope: !1208)
!1243 = !DILocation(line: 495, column: 13, scope: !1040, inlinedAt: !1215, atomGroup: 146, atomRank: 3)
!1244 = !DILocation(line: 495, column: 12, scope: !1040, inlinedAt: !1215, atomGroup: 146, atomRank: 2)
!1245 = !DILocation(line: 507, column: 44, scope: !1033, inlinedAt: !1213, atomGroup: 147, atomRank: 3)
!1246 = !DILocation(line: 507, column: 15, scope: !1033, inlinedAt: !1213, atomGroup: 147, atomRank: 2)
!1247 = !DILocation(line: 509, column: 13, scope: !1076, inlinedAt: !1213, atomGroup: 148, atomRank: 2)
!1248 = !DILocation(line: 509, column: 13, scope: !1076, inlinedAt: !1213, atomGroup: 148, atomRank: 1)
!1249 = !DILocation(line: 510, column: 22, scope: !1079, inlinedAt: !1213, atomGroup: 149, atomRank: 2)
!1250 = !DILocation(line: 510, column: 22, scope: !1079, inlinedAt: !1213, atomGroup: 149, atomRank: 1)
!1251 = !DILocation(line: 499, column: 36, scope: !1097, inlinedAt: !1236, atomGroup: 150, atomRank: 2)
!1252 = !DILocation(line: 514, column: 20, scope: !1102, inlinedAt: !1213, atomGroup: 151, atomRank: 2)
!1253 = !DILocation(line: 514, column: 20, scope: !1102, inlinedAt: !1213, atomGroup: 151, atomRank: 1)
!1254 = !DILocation(line: 503, column: 36, scope: !1086, inlinedAt: !1229, atomGroup: 152, atomRank: 2)
!1255 = !DILocation(line: 511, column: 17, scope: !1083, inlinedAt: !1213, atomGroup: 153, atomRank: 2)
!1256 = !DILocation(line: 511, column: 17, scope: !1083, inlinedAt: !1213, atomGroup: 153, atomRank: 1)
!1257 = !DILocation(line: 571, column: 49, scope: !1258)
!1258 = distinct !DILexicalBlock(scope: !1208, file: !245, line: 570, column: 24)
!1259 = !DILocation(line: 577, column: 45, scope: !1260, atomGroup: 41, atomRank: 2)
!1260 = distinct !DILexicalBlock(scope: !1261, file: !245, line: 576, column: 37)
!1261 = distinct !DILexicalBlock(scope: !1262, file: !245, line: 576, column: 13)
!1262 = distinct !DILexicalBlock(scope: !1201, file: !245, line: 575, column: 16)
!1263 = !DILocation(line: 577, column: 43, scope: !1260, atomGroup: 41, atomRank: 1)
!1264 = !DILocation(line: 577, column: 45, scope: !1260)
!1265 = !DILocation(line: 0, scope: !1201)
!1266 = !DILocation(line: 582, column: 1, scope: !1110, atomGroup: 45, atomRank: 1)
!1267 = !DISubprogram(name: "BtlUtil_Max", scope: !245, file: !245, line: 39, type: !1268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubroutineType(types: !1269)
!1269 = !{!6, !6, !6}
!1270 = !DISubprogram(name: "BtlChar_FrameMod", scope: !245, file: !245, line: 46, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1271 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !245, file: !245, line: 45, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1272 = distinct !DISubprogram(name: "BtlAct_ResetAttack", scope: !245, file: !245, line: 585, type: !291, scopeLine: 585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1273, keyInstructions: true)
!1273 = !{!1274, !1275}
!1274 = !DILocalVariable(name: "chr", arg: 1, scope: !1272, file: !245, line: 585, type: !248)
!1275 = !DILocalVariable(name: "i", scope: !1272, file: !245, line: 586, type: !6)
!1276 = !DILocation(line: 0, scope: !1272)
!1277 = !DILocation(line: 587, column: 10, scope: !1272)
!1278 = !DILocation(line: 587, column: 21, scope: !1272)
!1279 = !DILocation(line: 587, column: 28, scope: !1272, atomGroup: 1, atomRank: 1)
!1280 = !DILocation(line: 588, column: 21, scope: !1272)
!1281 = !DILocation(line: 588, column: 29, scope: !1272, atomGroup: 2, atomRank: 1)
!1282 = !DILocation(line: 589, column: 21, scope: !1272)
!1283 = !DILocation(line: 589, column: 27, scope: !1272, atomGroup: 3, atomRank: 1)
!1284 = !DILocation(line: 590, column: 27, scope: !1272, atomGroup: 4, atomRank: 1)
!1285 = !DILocation(line: 591, column: 21, scope: !1272)
!1286 = !DILocation(line: 591, column: 27, scope: !1272, atomGroup: 5, atomRank: 1)
!1287 = !DILocation(line: 592, column: 21, scope: !1272)
!1288 = !DILocation(line: 592, column: 26, scope: !1272, atomGroup: 6, atomRank: 1)
!1289 = !DILocation(line: 593, column: 21, scope: !1272)
!1290 = !DILocation(line: 593, column: 27, scope: !1272, atomGroup: 7, atomRank: 1)
!1291 = !DILocation(line: 594, column: 21, scope: !1272)
!1292 = !DILocation(line: 594, column: 27, scope: !1272, atomGroup: 8, atomRank: 1)
!1293 = !DILocation(line: 595, column: 21, scope: !1272)
!1294 = !DILocation(line: 595, column: 27, scope: !1272, atomGroup: 9, atomRank: 1)
!1295 = !DILocation(line: 596, column: 21, scope: !1272)
!1296 = !DILocation(line: 596, column: 27, scope: !1272, atomGroup: 10, atomRank: 1)
!1297 = !DILocation(line: 597, column: 21, scope: !1272)
!1298 = !DILocation(line: 597, column: 25, scope: !1272, atomGroup: 11, atomRank: 1)
!1299 = !DILocation(line: 599, column: 35, scope: !1300, atomGroup: 15, atomRank: 1)
!1300 = distinct !DILexicalBlock(scope: !1301, file: !245, line: 598, column: 29)
!1301 = distinct !DILexicalBlock(scope: !1272, file: !245, line: 598, column: 5)
!1302 = !DILocation(line: 599, column: 9, scope: !1300)
!1303 = !DILocation(line: 599, column: 35, scope: !1300, atomGroup: 165, atomRank: 1)
!1304 = !DILocation(line: 601, column: 1, scope: !1272, atomGroup: 18, atomRank: 1)
!1305 = distinct !DISubprogram(name: "BtlAct_LatchAttack", scope: !245, file: !245, line: 604, type: !291, scopeLine: 604, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1306, keyInstructions: true)
!1306 = !{!1307}
!1307 = !DILocalVariable(name: "chr", arg: 1, scope: !1305, file: !245, line: 604, type: !248)
!1308 = !DILocation(line: 0, scope: !1305)
!1309 = !DILocation(line: 605, column: 10, scope: !1305)
!1310 = !DILocation(line: 605, column: 24, scope: !1305)
!1311 = !DILocation(line: 605, column: 24, scope: !1305, atomGroup: 1, atomRank: 1)
!1312 = !DILocation(line: 606, column: 1, scope: !1305, atomGroup: 2, atomRank: 1)
!1313 = distinct !DISubprogram(name: "BtlAct_TestPoweredSkill", scope: !245, file: !245, line: 609, type: !1314, scopeLine: 609, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1316, keyInstructions: true)
!1314 = !DISubroutineType(types: !1315)
!1315 = !{!6, !248, !3}
!1316 = !{!1317, !1318}
!1317 = !DILocalVariable(name: "chr", arg: 1, scope: !1313, file: !245, line: 609, type: !248)
!1318 = !DILocalVariable(name: "mask", arg: 2, scope: !1313, file: !245, line: 609, type: !3)
!1319 = !DILocation(line: 0, scope: !1313)
!1320 = !DILocation(line: 610, column: 9, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1313, file: !245, line: 610, column: 9)
!1322 = !DILocation(line: 610, column: 9, scope: !1321, atomGroup: 1, atomRank: 2)
!1323 = !DILocation(line: 610, column: 9, scope: !1321, atomGroup: 1, atomRank: 1)
!1324 = !DILocation(line: 611, column: 17, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !1321, file: !245, line: 610, column: 35)
!1326 = !DILocation(line: 611, column: 41, scope: !1325)
!1327 = !DILocation(line: 611, column: 49, scope: !1325, atomGroup: 2, atomRank: 3)
!1328 = !DILocation(line: 611, column: 49, scope: !1325, atomGroup: 2, atomRank: 2)
!1329 = !DILocation(line: 611, column: 9, scope: !1325, atomGroup: 2, atomRank: 1)
!1330 = !DILocation(line: 614, column: 1, scope: !1313, atomGroup: 4, atomRank: 1)
!1331 = !DISubprogram(name: "BtlParam_GetFlags3", scope: !245, file: !245, line: 132, type: !1332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1332 = !DISubroutineType(types: !1333)
!1333 = !{!3, !248}
!1334 = distinct !DISubprogram(name: "BtlAct_SetFormCurrent", scope: !245, file: !245, line: 617, type: !291, scopeLine: 617, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1335, keyInstructions: true)
!1335 = !{!1336}
!1336 = !DILocalVariable(name: "chr", arg: 1, scope: !1334, file: !245, line: 617, type: !248)
!1337 = !DILocation(line: 0, scope: !1334)
!1338 = !DILocation(line: 618, column: 10, scope: !1334)
!1339 = !DILocation(line: 618, column: 20, scope: !1334, atomGroup: 1, atomRank: 1)
!1340 = !DILocation(line: 619, column: 23, scope: !1334)
!1341 = !DILocation(line: 619, column: 49, scope: !1334, atomGroup: 2, atomRank: 2)
!1342 = !DILocation(line: 619, column: 15, scope: !1334)
!1343 = !DILocation(line: 619, column: 21, scope: !1334, atomGroup: 2, atomRank: 1)
!1344 = !DILocation(line: 620, column: 25, scope: !1334)
!1345 = !DILocation(line: 620, column: 51, scope: !1334)
!1346 = !DILocation(line: 620, column: 51, scope: !1334, atomGroup: 3, atomRank: 2)
!1347 = !DILocation(line: 620, column: 15, scope: !1334)
!1348 = !DILocation(line: 620, column: 23, scope: !1334, atomGroup: 3, atomRank: 1)
!1349 = !DILocation(line: 621, column: 15, scope: !1334)
!1350 = !DILocation(line: 621, column: 21, scope: !1334, atomGroup: 4, atomRank: 1)
!1351 = !DILocation(line: 622, column: 15, scope: !1334)
!1352 = !DILocation(line: 622, column: 20, scope: !1334, atomGroup: 5, atomRank: 1)
!1353 = !DILocation(line: 623, column: 15, scope: !1334)
!1354 = !DILocation(line: 623, column: 21, scope: !1334, atomGroup: 6, atomRank: 1)
!1355 = !DILocation(line: 624, column: 15, scope: !1334)
!1356 = !DILocation(line: 624, column: 21, scope: !1334, atomGroup: 7, atomRank: 1)
!1357 = !DILocation(line: 625, column: 15, scope: !1334)
!1358 = !DILocation(line: 625, column: 21, scope: !1334, atomGroup: 8, atomRank: 1)
!1359 = !DILocation(line: 626, column: 15, scope: !1334)
!1360 = !DILocation(line: 626, column: 21, scope: !1334, atomGroup: 9, atomRank: 1)
!1361 = !DILocation(line: 627, column: 15, scope: !1334)
!1362 = !DILocation(line: 627, column: 21, scope: !1334, atomGroup: 10, atomRank: 1)
!1363 = !DILocation(line: 628, column: 15, scope: !1334)
!1364 = !DILocation(line: 628, column: 21, scope: !1334, atomGroup: 11, atomRank: 1)
!1365 = !DILocation(line: 629, column: 15, scope: !1334)
!1366 = !DILocation(line: 629, column: 21, scope: !1334, atomGroup: 12, atomRank: 1)
!1367 = !DILocation(line: 630, column: 1, scope: !1334, atomGroup: 13, atomRank: 1)
!1368 = !DISubprogram(name: "BtlMember_GetActive", scope: !245, file: !245, line: 83, type: !1369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1369 = !DISubroutineType(types: !1370)
!1370 = !{!900, !248}
!1371 = distinct !DISubprogram(name: "BtlAct_SetFormRandom", scope: !245, file: !245, line: 633, type: !291, scopeLine: 633, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1372, keyInstructions: true)
!1372 = !{!1373, !1374, !1378}
!1373 = !DILocalVariable(name: "chr", arg: 1, scope: !1371, file: !245, line: 633, type: !248)
!1374 = !DILocalVariable(name: "forms", scope: !1371, file: !245, line: 637, type: !1375)
!1375 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 384, elements: !1376)
!1376 = !{!1377, !95}
!1377 = !DISubrange(count: 6)
!1378 = !DILocalVariable(name: "i", scope: !1371, file: !245, line: 638, type: !6)
!1379 = distinct !DIAssignID()
!1380 = !DILocation(line: 0, scope: !1371)
!1381 = !DILocation(line: 635, column: 47, scope: !1382)
!1382 = distinct !DILexicalBlock(scope: !1383, file: !245, line: 635, column: 47)
!1383 = distinct !DILexicalBlock(scope: !1371, file: !245, line: 635, column: 5)
!1384 = !DILocation(line: 635, column: 47, scope: !1382, atomGroup: 1, atomRank: 2)
!1385 = !DILocation(line: 635, column: 47, scope: !1382, atomGroup: 1, atomRank: 1)
!1386 = distinct !DIAssignID()
!1387 = !DILocation(line: 638, column: 13, scope: !1371, atomGroup: 4, atomRank: 2)
!1388 = !DILocation(line: 640, column: 23, scope: !1371)
!1389 = !DILocation(line: 640, column: 23, scope: !1371, atomGroup: 5, atomRank: 2)
!1390 = !DILocation(line: 640, column: 10, scope: !1371)
!1391 = !DILocation(line: 640, column: 15, scope: !1371)
!1392 = !DILocation(line: 640, column: 21, scope: !1371, atomGroup: 5, atomRank: 1)
!1393 = !DILocation(line: 641, column: 25, scope: !1371)
!1394 = !DILocation(line: 641, column: 25, scope: !1371, atomGroup: 6, atomRank: 2)
!1395 = !DILocation(line: 641, column: 15, scope: !1371)
!1396 = !DILocation(line: 641, column: 23, scope: !1371, atomGroup: 6, atomRank: 1)
!1397 = !DILocation(line: 642, column: 20, scope: !1371, atomGroup: 7, atomRank: 1)
!1398 = !DILocation(line: 643, column: 15, scope: !1371)
!1399 = !DILocation(line: 643, column: 20, scope: !1371, atomGroup: 8, atomRank: 1)
!1400 = !DILocation(line: 644, column: 15, scope: !1371)
!1401 = !DILocation(line: 644, column: 21, scope: !1371, atomGroup: 9, atomRank: 1)
!1402 = !DILocation(line: 645, column: 15, scope: !1371)
!1403 = !DILocation(line: 645, column: 21, scope: !1371, atomGroup: 10, atomRank: 1)
!1404 = !DILocation(line: 646, column: 15, scope: !1371)
!1405 = !DILocation(line: 646, column: 21, scope: !1371, atomGroup: 11, atomRank: 1)
!1406 = !DILocation(line: 647, column: 15, scope: !1371)
!1407 = !DILocation(line: 647, column: 21, scope: !1371, atomGroup: 12, atomRank: 1)
!1408 = !DILocation(line: 648, column: 15, scope: !1371)
!1409 = !DILocation(line: 648, column: 21, scope: !1371, atomGroup: 13, atomRank: 1)
!1410 = !DILocation(line: 649, column: 15, scope: !1371)
!1411 = !DILocation(line: 649, column: 21, scope: !1371, atomGroup: 14, atomRank: 1)
!1412 = !DILocation(line: 650, column: 15, scope: !1371)
!1413 = !DILocation(line: 650, column: 21, scope: !1371, atomGroup: 15, atomRank: 1)
!1414 = !DILocation(line: 651, column: 15, scope: !1371)
!1415 = !DILocation(line: 651, column: 21, scope: !1371, atomGroup: 16, atomRank: 1)
!1416 = !DILocation(line: 652, column: 1, scope: !1371)
!1417 = !DILocation(line: 652, column: 1, scope: !1371, atomGroup: 17, atomRank: 1)
!1418 = !DISubprogram(name: "Port_BodyChangeForm", scope: !245, file: !245, line: 635, type: !1419, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1419 = !DISubroutineType(types: !1420)
!1420 = !{!7, !943}
!1421 = distinct !DISubprogram(name: "BtlAct_CountAndMarkOpponent", scope: !245, file: !245, line: 655, type: !291, scopeLine: 655, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1422, keyInstructions: true)
!1422 = !{!1423}
!1423 = !DILocalVariable(name: "chr", arg: 1, scope: !1421, file: !245, line: 655, type: !248)
!1424 = !DILocation(line: 0, scope: !1421)
!1425 = !DILocation(line: 656, column: 10, scope: !1421)
!1426 = !DILocation(line: 656, column: 16, scope: !1421)
!1427 = !DILocation(line: 656, column: 16, scope: !1421, atomGroup: 1, atomRank: 2)
!1428 = !DILocation(line: 656, column: 16, scope: !1421, atomGroup: 1, atomRank: 1)
!1429 = !DILocation(line: 657, column: 17, scope: !1421)
!1430 = !DILocation(line: 657, column: 5, scope: !1421)
!1431 = !DILocation(line: 657, column: 41, scope: !1421)
!1432 = !DILocation(line: 657, column: 48, scope: !1421, atomGroup: 2, atomRank: 1)
!1433 = !DILocation(line: 658, column: 1, scope: !1421, atomGroup: 3, atomRank: 1)
!1434 = !DISubprogram(name: "BtlChar_Get", scope: !245, file: !245, line: 40, type: !1435, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1435 = !DISubroutineType(types: !1436)
!1436 = !{!248, !6}
!1437 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !245, file: !245, line: 111, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1438 = distinct !DISubprogram(name: "BtlAct_EndFlag98", scope: !245, file: !245, line: 661, type: !291, scopeLine: 661, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1439, keyInstructions: true)
!1439 = !{!1440, !1441}
!1440 = !DILocalVariable(name: "chr", arg: 1, scope: !1438, file: !245, line: 661, type: !248)
!1441 = !DILocalVariable(name: "obj", scope: !1438, file: !245, line: 662, type: !1442)
!1442 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!1443 = !DILocation(line: 0, scope: !1438)
!1444 = !DILocation(line: 664, column: 9, scope: !1445)
!1445 = distinct !DILexicalBlock(scope: !1438, file: !245, line: 664, column: 9)
!1446 = !DILocation(line: 664, column: 9, scope: !1445, atomGroup: 1, atomRank: 2)
!1447 = !DILocation(line: 664, column: 9, scope: !1445, atomGroup: 1, atomRank: 1)
!1448 = !DILocation(line: 665, column: 15, scope: !1449, atomGroup: 2, atomRank: 3)
!1449 = distinct !DILexicalBlock(scope: !1445, file: !245, line: 664, column: 38)
!1450 = !DILocation(line: 666, column: 9, scope: !1449)
!1451 = !DILocation(line: 667, column: 9, scope: !1449)
!1452 = !DILocation(line: 668, column: 9, scope: !1449)
!1453 = !DILocation(line: 669, column: 5, scope: !1449)
!1454 = !DILocation(line: 670, column: 1, scope: !1438, atomGroup: 3, atomRank: 1)
!1455 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !245, file: !245, line: 53, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1456 = !DISubprogram(name: "BtlObj_SetColorMode", scope: !245, file: !245, line: 148, type: !1457, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1457 = !DISubroutineType(types: !1458)
!1458 = !{null, !943, !6, !6}
!1459 = !DISubprogram(name: "BtlStat_EndKind4", scope: !245, file: !245, line: 60, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1460 = distinct !DISubprogram(name: "BtlAct_ApplyFlag94", scope: !245, file: !245, line: 673, type: !291, scopeLine: 673, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1461, keyInstructions: true)
!1461 = !{!1462}
!1462 = !DILocalVariable(name: "chr", arg: 1, scope: !1460, file: !245, line: 673, type: !248)
!1463 = !DILocation(line: 0, scope: !1460)
!1464 = !DILocation(line: 674, column: 9, scope: !1465)
!1465 = distinct !DILexicalBlock(scope: !1460, file: !245, line: 674, column: 9)
!1466 = !DILocation(line: 674, column: 9, scope: !1465, atomGroup: 1, atomRank: 2)
!1467 = !DILocation(line: 674, column: 9, scope: !1465, atomGroup: 1, atomRank: 1)
!1468 = !DILocation(line: 675, column: 38, scope: !1469)
!1469 = distinct !DILexicalBlock(scope: !1465, file: !245, line: 674, column: 38)
!1470 = !DILocation(line: 675, column: 51, scope: !1469)
!1471 = !DILocation(line: 675, column: 9, scope: !1469)
!1472 = !DILocation(line: 676, column: 5, scope: !1469)
!1473 = !DILocation(line: 677, column: 1, scope: !1460, atomGroup: 2, atomRank: 1)
!1474 = !DISubprogram(name: "BtlMove_SetHeading", scope: !245, file: !245, line: 113, type: !1007, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1475 = distinct !DISubprogram(name: "BtlAct_CheckForced", scope: !245, file: !245, line: 702, type: !291, scopeLine: 702, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1476, keyInstructions: true)
!1476 = !{!1477, !1478, !1480, !1486, !1487, !1489, !1490, !1494, !1495, !1497, !1498, !1502, !1503, !1507, !1508, !1512}
!1477 = !DILocalVariable(name: "chr", arg: 1, scope: !1475, file: !245, line: 702, type: !248)
!1478 = !DILocalVariable(name: "act", scope: !1475, file: !245, line: 703, type: !1479)
!1479 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!1480 = !DILocalVariable(name: "__r2l16", scope: !1481, file: !245, line: 730, type: !7)
!1481 = distinct !DILexicalBlock(scope: !1482, file: !245, line: 730, column: 14)
!1482 = distinct !DILexicalBlock(scope: !1483, file: !245, line: 729, column: 42)
!1483 = distinct !DILexicalBlock(scope: !1484, file: !245, line: 729, column: 13)
!1484 = distinct !DILexicalBlock(scope: !1485, file: !245, line: 719, column: 30)
!1485 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 719, column: 9)
!1486 = !DILocalVariable(name: "__r2l17", scope: !1481, file: !245, line: 730, type: !248)
!1487 = !DILocalVariable(name: "__r2l18", scope: !1488, file: !245, line: 731, type: !6)
!1488 = distinct !DILexicalBlock(scope: !1482, file: !245, line: 731, column: 14)
!1489 = !DILocalVariable(name: "__r2l19", scope: !1488, file: !245, line: 731, type: !248)
!1490 = !DILocalVariable(name: "__r2l20", scope: !1491, file: !245, line: 735, type: !6)
!1491 = distinct !DILexicalBlock(scope: !1492, file: !245, line: 735, column: 10)
!1492 = distinct !DILexicalBlock(scope: !1493, file: !245, line: 734, column: 38)
!1493 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 734, column: 9)
!1494 = !DILocalVariable(name: "__r2l21", scope: !1491, file: !245, line: 735, type: !248)
!1495 = !DILocalVariable(name: "__r2l22", scope: !1496, file: !245, line: 736, type: !6)
!1496 = distinct !DILexicalBlock(scope: !1492, file: !245, line: 736, column: 10)
!1497 = !DILocalVariable(name: "__r2l23", scope: !1496, file: !245, line: 736, type: !248)
!1498 = !DILocalVariable(name: "__r2l24", scope: !1499, file: !245, line: 761, type: !6)
!1499 = distinct !DILexicalBlock(scope: !1500, file: !245, line: 761, column: 10)
!1500 = distinct !DILexicalBlock(scope: !1501, file: !245, line: 760, column: 49)
!1501 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 760, column: 9)
!1502 = !DILocalVariable(name: "__r2l25", scope: !1499, file: !245, line: 761, type: !248)
!1503 = !DILocalVariable(name: "__r2l26", scope: !1504, file: !245, line: 773, type: !7)
!1504 = distinct !DILexicalBlock(scope: !1505, file: !245, line: 773, column: 10)
!1505 = distinct !DILexicalBlock(scope: !1506, file: !245, line: 772, column: 38)
!1506 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 772, column: 9)
!1507 = !DILocalVariable(name: "__r2l27", scope: !1504, file: !245, line: 773, type: !248)
!1508 = !DILocalVariable(name: "__r2l28", scope: !1509, file: !245, line: 803, type: !6)
!1509 = distinct !DILexicalBlock(scope: !1510, file: !245, line: 803, column: 10)
!1510 = distinct !DILexicalBlock(scope: !1511, file: !245, line: 802, column: 39)
!1511 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 802, column: 9)
!1512 = !DILocalVariable(name: "__r2l29", scope: !1509, file: !245, line: 803, type: !248)
!1513 = !DILocation(line: 0, scope: !1475)
!1514 = !DILocation(line: 703, column: 46, scope: !1475, atomGroup: 1, atomRank: 3)
!1515 = !DILocation(line: 703, column: 40, scope: !1475, atomGroup: 1, atomRank: 2)
!1516 = !DILocation(line: 709, column: 14, scope: !1517)
!1517 = distinct !DILexicalBlock(scope: !1518, file: !245, line: 709, column: 9)
!1518 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 708, column: 5)
!1519 = !DILocation(line: 709, column: 21, scope: !1517, atomGroup: 2, atomRank: 2)
!1520 = !DILocation(line: 709, column: 25, scope: !1517, atomGroup: 2, atomRank: 1)
!1521 = !DILocation(line: 709, column: 59, scope: !1517)
!1522 = !DILocation(line: 709, column: 28, scope: !1517)
!1523 = !DILocation(line: 709, column: 28, scope: !1517, atomGroup: 3, atomRank: 2)
!1524 = !DILocation(line: 709, column: 67, scope: !1517, atomGroup: 3, atomRank: 1)
!1525 = !DILocation(line: 709, column: 70, scope: !1517)
!1526 = !DILocation(line: 709, column: 70, scope: !1517, atomGroup: 4, atomRank: 2)
!1527 = !DILocation(line: 709, column: 67, scope: !1517, atomGroup: 4, atomRank: 1)
!1528 = !DILocation(line: 713, column: 14, scope: !1529)
!1529 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 713, column: 9)
!1530 = !DILocation(line: 713, column: 25, scope: !1529, atomGroup: 6, atomRank: 2)
!1531 = !DILocation(line: 713, column: 25, scope: !1529, atomGroup: 6, atomRank: 1)
!1532 = !DILocation(line: 716, column: 14, scope: !1533)
!1533 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 716, column: 9)
!1534 = !DILocation(line: 716, column: 22, scope: !1533, atomGroup: 8, atomRank: 2)
!1535 = !DILocation(line: 716, column: 22, scope: !1533, atomGroup: 8, atomRank: 1)
!1536 = !DILocation(line: 0, scope: !244, inlinedAt: !1537)
!1537 = distinct !DILocation(line: 717, column: 9, scope: !1538)
!1538 = distinct !DILexicalBlock(scope: !1533, file: !245, line: 716, column: 28)
!1539 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1537)
!1540 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1537, atomGroup: 2, atomRank: 1)
!1541 = !DILocation(line: 718, column: 5, scope: !1538)
!1542 = !DILocation(line: 719, column: 9, scope: !1485)
!1543 = !DILocation(line: 719, column: 9, scope: !1485, atomGroup: 9, atomRank: 2)
!1544 = !DILocation(line: 719, column: 9, scope: !1485, atomGroup: 9, atomRank: 1)
!1545 = !DILocation(line: 720, column: 13, scope: !1546)
!1546 = distinct !DILexicalBlock(scope: !1484, file: !245, line: 720, column: 13)
!1547 = !DILocation(line: 720, column: 13, scope: !1546, atomGroup: 10, atomRank: 2)
!1548 = !DILocation(line: 720, column: 13, scope: !1546, atomGroup: 10, atomRank: 1)
!1549 = !DILocation(line: 0, scope: !244, inlinedAt: !1550)
!1550 = distinct !DILocation(line: 721, column: 13, scope: !1551)
!1551 = distinct !DILexicalBlock(scope: !1546, file: !245, line: 720, column: 42)
!1552 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1550)
!1553 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1550, atomGroup: 2, atomRank: 1)
!1554 = !DILocation(line: 722, column: 9, scope: !1551)
!1555 = !DILocation(line: 723, column: 13, scope: !1556)
!1556 = distinct !DILexicalBlock(scope: !1484, file: !245, line: 723, column: 13)
!1557 = !DILocation(line: 723, column: 13, scope: !1556, atomGroup: 11, atomRank: 2)
!1558 = !DILocation(line: 723, column: 13, scope: !1556, atomGroup: 11, atomRank: 1)
!1559 = !DILocation(line: 0, scope: !244, inlinedAt: !1560)
!1560 = distinct !DILocation(line: 724, column: 13, scope: !1561)
!1561 = distinct !DILexicalBlock(scope: !1556, file: !245, line: 723, column: 42)
!1562 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1560)
!1563 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1560, atomGroup: 2, atomRank: 1)
!1564 = !DILocation(line: 725, column: 9, scope: !1561)
!1565 = !DILocation(line: 726, column: 13, scope: !1566)
!1566 = distinct !DILexicalBlock(scope: !1484, file: !245, line: 726, column: 13)
!1567 = !DILocation(line: 726, column: 13, scope: !1566, atomGroup: 12, atomRank: 2)
!1568 = !DILocation(line: 726, column: 13, scope: !1566, atomGroup: 12, atomRank: 1)
!1569 = !DILocation(line: 0, scope: !244, inlinedAt: !1570)
!1570 = distinct !DILocation(line: 727, column: 13, scope: !1571)
!1571 = distinct !DILexicalBlock(scope: !1566, file: !245, line: 726, column: 42)
!1572 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1570)
!1573 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1570, atomGroup: 2, atomRank: 1)
!1574 = !DILocation(line: 728, column: 9, scope: !1571)
!1575 = !DILocation(line: 729, column: 13, scope: !1483)
!1576 = !DILocation(line: 729, column: 13, scope: !1483, atomGroup: 13, atomRank: 2)
!1577 = !DILocation(line: 729, column: 13, scope: !1483, atomGroup: 13, atomRank: 1)
!1578 = !DILocation(line: 730, column: 39, scope: !1481)
!1579 = !DILocation(line: 730, column: 39, scope: !1481, atomGroup: 14, atomRank: 2)
!1580 = !DILocation(line: 0, scope: !1481)
!1581 = !DILocation(line: 730, column: 107, scope: !1481)
!1582 = !DILocation(line: 0, scope: !337, inlinedAt: !1583)
!1583 = distinct !DILocation(line: 731, column: 39, scope: !1488)
!1584 = !DILocation(line: 205, column: 21, scope: !337, inlinedAt: !1583)
!1585 = !DILocation(line: 205, column: 12, scope: !337, inlinedAt: !1583, atomGroup: 1, atomRank: 2)
!1586 = !DILocation(line: 0, scope: !1488)
!1587 = !DILocation(line: 0, scope: !244, inlinedAt: !1588)
!1588 = distinct !DILocation(line: 731, column: 93, scope: !1488)
!1589 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1588, atomGroup: 1, atomRank: 2)
!1590 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1588, atomGroup: 1, atomRank: 1)
!1591 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1588)
!1592 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1588, atomGroup: 2, atomRank: 1)
!1593 = !DILocation(line: 159, column: 5, scope: !258, inlinedAt: !1588)
!1594 = !DILocation(line: 734, column: 9, scope: !1493)
!1595 = !DILocation(line: 734, column: 9, scope: !1493, atomGroup: 18, atomRank: 2)
!1596 = !DILocation(line: 734, column: 9, scope: !1493, atomGroup: 18, atomRank: 1)
!1597 = !DILocation(line: 735, column: 35, scope: !1491, atomGroup: 19, atomRank: 2)
!1598 = !DILocation(line: 0, scope: !1491)
!1599 = !DILocation(line: 735, column: 95, scope: !1491)
!1600 = !DILocation(line: 0, scope: !337, inlinedAt: !1601)
!1601 = distinct !DILocation(line: 736, column: 35, scope: !1496)
!1602 = !DILocation(line: 205, column: 21, scope: !337, inlinedAt: !1601)
!1603 = !DILocation(line: 205, column: 12, scope: !337, inlinedAt: !1601, atomGroup: 1, atomRank: 2)
!1604 = !DILocation(line: 0, scope: !1496)
!1605 = !DILocation(line: 0, scope: !244, inlinedAt: !1606)
!1606 = distinct !DILocation(line: 736, column: 89, scope: !1496)
!1607 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1606, atomGroup: 1, atomRank: 2)
!1608 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1606, atomGroup: 1, atomRank: 1)
!1609 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1606)
!1610 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1606, atomGroup: 2, atomRank: 1)
!1611 = !DILocation(line: 159, column: 5, scope: !258, inlinedAt: !1606)
!1612 = !DILocation(line: 738, column: 9, scope: !1613)
!1613 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 738, column: 9)
!1614 = !DILocation(line: 738, column: 9, scope: !1613, atomGroup: 23, atomRank: 2)
!1615 = !DILocation(line: 738, column: 9, scope: !1613, atomGroup: 23, atomRank: 1)
!1616 = !DILocation(line: 0, scope: !244, inlinedAt: !1617)
!1617 = distinct !DILocation(line: 739, column: 9, scope: !1618)
!1618 = distinct !DILexicalBlock(scope: !1613, file: !245, line: 738, column: 38)
!1619 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1617)
!1620 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1617, atomGroup: 2, atomRank: 1)
!1621 = !DILocation(line: 740, column: 5, scope: !1618)
!1622 = !DILocation(line: 741, column: 9, scope: !1623)
!1623 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 741, column: 9)
!1624 = !DILocation(line: 741, column: 9, scope: !1623, atomGroup: 24, atomRank: 2)
!1625 = !DILocation(line: 741, column: 9, scope: !1623, atomGroup: 24, atomRank: 1)
!1626 = !DILocation(line: 0, scope: !244, inlinedAt: !1627)
!1627 = distinct !DILocation(line: 742, column: 9, scope: !1628)
!1628 = distinct !DILexicalBlock(scope: !1623, file: !245, line: 741, column: 38)
!1629 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1627)
!1630 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1627, atomGroup: 2, atomRank: 1)
!1631 = !DILocation(line: 743, column: 5, scope: !1628)
!1632 = !DILocation(line: 744, column: 9, scope: !1633)
!1633 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 744, column: 9)
!1634 = !DILocation(line: 744, column: 9, scope: !1633, atomGroup: 25, atomRank: 2)
!1635 = !DILocation(line: 744, column: 37, scope: !1633, atomGroup: 25, atomRank: 1)
!1636 = !DILocation(line: 744, column: 40, scope: !1633)
!1637 = !DILocation(line: 744, column: 40, scope: !1633, atomGroup: 26, atomRank: 2)
!1638 = !DILocation(line: 744, column: 68, scope: !1633, atomGroup: 26, atomRank: 1)
!1639 = !DILocation(line: 744, column: 71, scope: !1633)
!1640 = !DILocation(line: 744, column: 71, scope: !1633, atomGroup: 27, atomRank: 2)
!1641 = !DILocation(line: 744, column: 68, scope: !1633, atomGroup: 27, atomRank: 1)
!1642 = !DILocation(line: 0, scope: !244, inlinedAt: !1643)
!1643 = distinct !DILocation(line: 745, column: 9, scope: !1644)
!1644 = distinct !DILexicalBlock(scope: !1633, file: !245, line: 744, column: 100)
!1645 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1643)
!1646 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1643, atomGroup: 2, atomRank: 1)
!1647 = !DILocation(line: 746, column: 5, scope: !1644)
!1648 = !DILocation(line: 747, column: 9, scope: !1649)
!1649 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 747, column: 9)
!1650 = !DILocation(line: 747, column: 9, scope: !1649, atomGroup: 28, atomRank: 2)
!1651 = !DILocation(line: 747, column: 9, scope: !1649, atomGroup: 28, atomRank: 1)
!1652 = !DILocation(line: 0, scope: !244, inlinedAt: !1653)
!1653 = distinct !DILocation(line: 748, column: 9, scope: !1654)
!1654 = distinct !DILexicalBlock(scope: !1649, file: !245, line: 747, column: 38)
!1655 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1653)
!1656 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1653, atomGroup: 2, atomRank: 1)
!1657 = !DILocation(line: 749, column: 5, scope: !1654)
!1658 = !DILocation(line: 750, column: 9, scope: !1659)
!1659 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 750, column: 9)
!1660 = !DILocation(line: 750, column: 9, scope: !1659, atomGroup: 29, atomRank: 2)
!1661 = !DILocation(line: 750, column: 9, scope: !1659, atomGroup: 29, atomRank: 1)
!1662 = !DILocation(line: 751, column: 13, scope: !1663)
!1663 = distinct !DILexicalBlock(scope: !1664, file: !245, line: 751, column: 13)
!1664 = distinct !DILexicalBlock(scope: !1659, file: !245, line: 750, column: 38)
!1665 = !DILocation(line: 751, column: 36, scope: !1663)
!1666 = !DILocation(line: 0, scope: !244, inlinedAt: !1667)
!1667 = distinct !DILocation(line: 754, column: 13, scope: !1668)
!1668 = distinct !DILexicalBlock(scope: !1663, file: !245, line: 753, column: 16)
!1669 = !DILocation(line: 0, scope: !244, inlinedAt: !1670)
!1670 = distinct !DILocation(line: 752, column: 13, scope: !1671)
!1671 = distinct !DILexicalBlock(scope: !1663, file: !245, line: 751, column: 41)
!1672 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1673)
!1673 = !DILocation(line: 0, scope: !1663)
!1674 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1673, atomGroup: 171, atomRank: 1)
!1675 = !DILocation(line: 757, column: 9, scope: !1676)
!1676 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 757, column: 9)
!1677 = !DILocation(line: 757, column: 9, scope: !1676, atomGroup: 31, atomRank: 2)
!1678 = !DILocation(line: 757, column: 9, scope: !1676, atomGroup: 31, atomRank: 1)
!1679 = !DILocation(line: 0, scope: !244, inlinedAt: !1680)
!1680 = distinct !DILocation(line: 758, column: 9, scope: !1681)
!1681 = distinct !DILexicalBlock(scope: !1676, file: !245, line: 757, column: 38)
!1682 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1680)
!1683 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1680, atomGroup: 2, atomRank: 1)
!1684 = !DILocation(line: 759, column: 5, scope: !1681)
!1685 = !DILocation(line: 760, column: 40, scope: !1501)
!1686 = !DILocation(line: 760, column: 9, scope: !1501)
!1687 = !DILocation(line: 760, column: 9, scope: !1501, atomGroup: 32, atomRank: 2)
!1688 = !DILocation(line: 760, column: 9, scope: !1501, atomGroup: 32, atomRank: 1)
!1689 = !DILocation(line: 0, scope: !337, inlinedAt: !1690)
!1690 = distinct !DILocation(line: 761, column: 35, scope: !1499)
!1691 = !DILocation(line: 205, column: 21, scope: !337, inlinedAt: !1690)
!1692 = !DILocation(line: 205, column: 12, scope: !337, inlinedAt: !1690, atomGroup: 1, atomRank: 2)
!1693 = !DILocation(line: 0, scope: !1499)
!1694 = !DILocation(line: 0, scope: !244, inlinedAt: !1695)
!1695 = distinct !DILocation(line: 761, column: 89, scope: !1499)
!1696 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1695, atomGroup: 1, atomRank: 2)
!1697 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1695, atomGroup: 1, atomRank: 1)
!1698 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1695)
!1699 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1695, atomGroup: 2, atomRank: 1)
!1700 = !DILocation(line: 159, column: 5, scope: !258, inlinedAt: !1695)
!1701 = !DILocation(line: 763, column: 9, scope: !1702)
!1702 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 763, column: 9)
!1703 = !DILocation(line: 763, column: 9, scope: !1702, atomGroup: 35, atomRank: 2)
!1704 = !DILocation(line: 763, column: 9, scope: !1702, atomGroup: 35, atomRank: 1)
!1705 = !DILocation(line: 0, scope: !244, inlinedAt: !1706)
!1706 = distinct !DILocation(line: 764, column: 9, scope: !1707)
!1707 = distinct !DILexicalBlock(scope: !1702, file: !245, line: 763, column: 38)
!1708 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1706)
!1709 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1706, atomGroup: 2, atomRank: 1)
!1710 = !DILocation(line: 765, column: 5, scope: !1707)
!1711 = !DILocation(line: 766, column: 9, scope: !1712)
!1712 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 766, column: 9)
!1713 = !DILocation(line: 766, column: 9, scope: !1712, atomGroup: 36, atomRank: 2)
!1714 = !DILocation(line: 766, column: 9, scope: !1712, atomGroup: 36, atomRank: 1)
!1715 = !DILocation(line: 0, scope: !244, inlinedAt: !1716)
!1716 = distinct !DILocation(line: 767, column: 9, scope: !1717)
!1717 = distinct !DILexicalBlock(scope: !1712, file: !245, line: 766, column: 38)
!1718 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1716)
!1719 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1716, atomGroup: 2, atomRank: 1)
!1720 = !DILocation(line: 768, column: 5, scope: !1717)
!1721 = !DILocation(line: 769, column: 9, scope: !1722)
!1722 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 769, column: 9)
!1723 = !DILocation(line: 769, column: 9, scope: !1722, atomGroup: 37, atomRank: 2)
!1724 = !DILocation(line: 769, column: 9, scope: !1722, atomGroup: 37, atomRank: 1)
!1725 = !DILocation(line: 0, scope: !244, inlinedAt: !1726)
!1726 = distinct !DILocation(line: 770, column: 9, scope: !1727)
!1727 = distinct !DILexicalBlock(scope: !1722, file: !245, line: 769, column: 38)
!1728 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1726)
!1729 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1726, atomGroup: 2, atomRank: 1)
!1730 = !DILocation(line: 771, column: 5, scope: !1727)
!1731 = !DILocation(line: 772, column: 9, scope: !1506)
!1732 = !DILocation(line: 772, column: 9, scope: !1506, atomGroup: 38, atomRank: 2)
!1733 = !DILocation(line: 772, column: 9, scope: !1506, atomGroup: 38, atomRank: 1)
!1734 = !DILocation(line: 0, scope: !396, inlinedAt: !1735)
!1735 = distinct !DILocation(line: 773, column: 35, scope: !1504)
!1736 = !DILocation(line: 0, scope: !316, inlinedAt: !1737)
!1737 = distinct !DILocation(line: 242, column: 37, scope: !400, inlinedAt: !1735)
!1738 = !DILocation(line: 190, column: 21, scope: !316, inlinedAt: !1737, atomGroup: 1, atomRank: 2)
!1739 = !DILocation(line: 0, scope: !400, inlinedAt: !1735)
!1740 = !DILocation(line: 0, scope: !370, inlinedAt: !1741)
!1741 = distinct !DILocation(line: 242, column: 90, scope: !400, inlinedAt: !1735)
!1742 = !DILocation(line: 228, column: 12, scope: !378, inlinedAt: !1741, atomGroup: 1, atomRank: 2)
!1743 = !DILocation(line: 228, column: 12, scope: !378, inlinedAt: !1741, atomGroup: 1, atomRank: 1)
!1744 = !DILocation(line: 231, column: 18, scope: !381, inlinedAt: !1741)
!1745 = !DILocation(line: 231, column: 26, scope: !381, inlinedAt: !1741, atomGroup: 3, atomRank: 2)
!1746 = !DILocation(line: 231, column: 26, scope: !381, inlinedAt: !1741, atomGroup: 3, atomRank: 1)
!1747 = !DILocation(line: 232, column: 28, scope: !385, inlinedAt: !1741, atomGroup: 4, atomRank: 2)
!1748 = !DILocation(line: 232, column: 9, scope: !385, inlinedAt: !1741, atomGroup: 4, atomRank: 1)
!1749 = !DILocation(line: 234, column: 18, scope: !388, inlinedAt: !1741)
!1750 = !DILocation(line: 234, column: 27, scope: !388, inlinedAt: !1741, atomGroup: 5, atomRank: 2)
!1751 = !DILocation(line: 234, column: 27, scope: !388, inlinedAt: !1741, atomGroup: 5, atomRank: 1)
!1752 = !DILocation(line: 235, column: 29, scope: !392, inlinedAt: !1741)
!1753 = !DILocation(line: 235, column: 33, scope: !392, inlinedAt: !1741, atomGroup: 6, atomRank: 2)
!1754 = !DILocation(line: 235, column: 9, scope: !392, inlinedAt: !1741, atomGroup: 6, atomRank: 1)
!1755 = !DILocation(line: 773, column: 64, scope: !1504, atomGroup: 39, atomRank: 2)
!1756 = !DILocation(line: 0, scope: !1504)
!1757 = !DILocation(line: 0, scope: !244, inlinedAt: !1758)
!1758 = distinct !DILocation(line: 773, column: 103, scope: !1504)
!1759 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1758, atomGroup: 1, atomRank: 1)
!1760 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1758)
!1761 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1758, atomGroup: 2, atomRank: 1)
!1762 = !DILocation(line: 159, column: 5, scope: !258, inlinedAt: !1758)
!1763 = !DILocation(line: 775, column: 9, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 775, column: 9)
!1765 = !DILocation(line: 775, column: 9, scope: !1764, atomGroup: 41, atomRank: 2)
!1766 = !DILocation(line: 775, column: 9, scope: !1764, atomGroup: 41, atomRank: 1)
!1767 = !DILocation(line: 776, column: 9, scope: !1768)
!1768 = distinct !DILexicalBlock(scope: !1764, file: !245, line: 775, column: 38)
!1769 = !DILocation(line: 0, scope: !244, inlinedAt: !1770)
!1770 = distinct !DILocation(line: 777, column: 9, scope: !1768)
!1771 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1770)
!1772 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1770, atomGroup: 2, atomRank: 1)
!1773 = !DILocation(line: 778, column: 5, scope: !1768)
!1774 = !DILocation(line: 779, column: 9, scope: !1775)
!1775 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 779, column: 9)
!1776 = !DILocation(line: 779, column: 9, scope: !1775, atomGroup: 42, atomRank: 2)
!1777 = !DILocation(line: 779, column: 9, scope: !1775, atomGroup: 42, atomRank: 1)
!1778 = !DILocation(line: 0, scope: !244, inlinedAt: !1779)
!1779 = distinct !DILocation(line: 780, column: 9, scope: !1780)
!1780 = distinct !DILexicalBlock(scope: !1775, file: !245, line: 779, column: 38)
!1781 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1779)
!1782 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1779, atomGroup: 2, atomRank: 1)
!1783 = !DILocation(line: 781, column: 5, scope: !1780)
!1784 = !DILocation(line: 782, column: 9, scope: !1785)
!1785 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 782, column: 9)
!1786 = !DILocation(line: 782, column: 9, scope: !1785, atomGroup: 43, atomRank: 2)
!1787 = !DILocation(line: 782, column: 9, scope: !1785, atomGroup: 43, atomRank: 1)
!1788 = !DILocation(line: 0, scope: !244, inlinedAt: !1789)
!1789 = distinct !DILocation(line: 783, column: 9, scope: !1790)
!1790 = distinct !DILexicalBlock(scope: !1785, file: !245, line: 782, column: 38)
!1791 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1789)
!1792 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1789, atomGroup: 2, atomRank: 1)
!1793 = !DILocation(line: 784, column: 5, scope: !1790)
!1794 = !DILocation(line: 785, column: 9, scope: !1795)
!1795 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 785, column: 9)
!1796 = !DILocation(line: 785, column: 9, scope: !1795, atomGroup: 44, atomRank: 2)
!1797 = !DILocation(line: 785, column: 9, scope: !1795, atomGroup: 44, atomRank: 1)
!1798 = !DILocation(line: 786, column: 9, scope: !1799)
!1799 = distinct !DILexicalBlock(scope: !1795, file: !245, line: 785, column: 39)
!1800 = !DILocation(line: 0, scope: !244, inlinedAt: !1801)
!1801 = distinct !DILocation(line: 787, column: 9, scope: !1799)
!1802 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1801)
!1803 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1801, atomGroup: 2, atomRank: 1)
!1804 = !DILocation(line: 788, column: 5, scope: !1799)
!1805 = !DILocation(line: 789, column: 9, scope: !1806)
!1806 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 789, column: 9)
!1807 = !DILocation(line: 789, column: 9, scope: !1806, atomGroup: 45, atomRank: 2)
!1808 = !DILocation(line: 789, column: 9, scope: !1806, atomGroup: 45, atomRank: 1)
!1809 = !DILocation(line: 790, column: 9, scope: !1810)
!1810 = distinct !DILexicalBlock(scope: !1806, file: !245, line: 789, column: 39)
!1811 = !DILocation(line: 0, scope: !244, inlinedAt: !1812)
!1812 = distinct !DILocation(line: 791, column: 9, scope: !1810)
!1813 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1812)
!1814 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1812, atomGroup: 2, atomRank: 1)
!1815 = !DILocation(line: 792, column: 5, scope: !1810)
!1816 = !DILocation(line: 793, column: 9, scope: !1817)
!1817 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 793, column: 9)
!1818 = !DILocation(line: 793, column: 9, scope: !1817, atomGroup: 46, atomRank: 2)
!1819 = !DILocation(line: 793, column: 9, scope: !1817, atomGroup: 46, atomRank: 1)
!1820 = !DILocation(line: 0, scope: !244, inlinedAt: !1821)
!1821 = distinct !DILocation(line: 794, column: 9, scope: !1822)
!1822 = distinct !DILexicalBlock(scope: !1817, file: !245, line: 793, column: 38)
!1823 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1821)
!1824 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1821, atomGroup: 2, atomRank: 1)
!1825 = !DILocation(line: 795, column: 5, scope: !1822)
!1826 = !DILocation(line: 796, column: 9, scope: !1827)
!1827 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 796, column: 9)
!1828 = !DILocation(line: 796, column: 9, scope: !1827, atomGroup: 47, atomRank: 2)
!1829 = !DILocation(line: 796, column: 9, scope: !1827, atomGroup: 47, atomRank: 1)
!1830 = !DILocation(line: 0, scope: !244, inlinedAt: !1831)
!1831 = distinct !DILocation(line: 797, column: 9, scope: !1832)
!1832 = distinct !DILexicalBlock(scope: !1827, file: !245, line: 796, column: 38)
!1833 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1831)
!1834 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1831, atomGroup: 2, atomRank: 1)
!1835 = !DILocation(line: 798, column: 5, scope: !1832)
!1836 = !DILocation(line: 799, column: 9, scope: !1837)
!1837 = distinct !DILexicalBlock(scope: !1475, file: !245, line: 799, column: 9)
!1838 = !DILocation(line: 799, column: 9, scope: !1837, atomGroup: 48, atomRank: 2)
!1839 = !DILocation(line: 799, column: 9, scope: !1837, atomGroup: 48, atomRank: 1)
!1840 = !DILocation(line: 0, scope: !244, inlinedAt: !1841)
!1841 = distinct !DILocation(line: 800, column: 9, scope: !1842)
!1842 = distinct !DILexicalBlock(scope: !1837, file: !245, line: 799, column: 38)
!1843 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1841)
!1844 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1841, atomGroup: 2, atomRank: 1)
!1845 = !DILocation(line: 801, column: 5, scope: !1842)
!1846 = !DILocation(line: 802, column: 9, scope: !1511)
!1847 = !DILocation(line: 802, column: 9, scope: !1511, atomGroup: 49, atomRank: 2)
!1848 = !DILocation(line: 802, column: 9, scope: !1511, atomGroup: 49, atomRank: 1)
!1849 = !DILocation(line: 0, scope: !337, inlinedAt: !1850)
!1850 = distinct !DILocation(line: 803, column: 35, scope: !1509)
!1851 = !DILocation(line: 205, column: 21, scope: !337, inlinedAt: !1850)
!1852 = !DILocation(line: 205, column: 12, scope: !337, inlinedAt: !1850, atomGroup: 1, atomRank: 2)
!1853 = !DILocation(line: 0, scope: !1509)
!1854 = !DILocation(line: 0, scope: !244, inlinedAt: !1855)
!1855 = distinct !DILocation(line: 803, column: 89, scope: !1509)
!1856 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1855, atomGroup: 1, atomRank: 2)
!1857 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !1855, atomGroup: 1, atomRank: 1)
!1858 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !1513)
!1859 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !1513, atomGroup: 172, atomRank: 1)
!1860 = !DILocation(line: 805, column: 1, scope: !1475, atomGroup: 52, atomRank: 1)
!1861 = !DISubprogram(name: "Port_StorySceneActorShown", scope: !245, file: !245, line: 708, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1862 = !DISubprogram(name: "BtlChar_IsFree", scope: !245, file: !245, line: 43, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1863 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !245, file: !245, line: 47, type: !1864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1864 = !DISubroutineType(types: !1865)
!1865 = !{!6}
!1866 = !DISubprogram(name: "BtlDecide_QueueAttack", scope: !245, file: !245, line: 122, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1867 = !DISubprogram(name: "BtlAct_GetEvasionAttack", scope: !245, file: !245, line: 125, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1868 = !DISubprogram(name: "BtlParam_GetFlags", scope: !245, file: !245, line: 130, type: !1332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1869 = !DISubprogram(name: "BtlAct_QueueReaction", scope: !245, file: !245, line: 123, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1870 = !DISubprogram(name: "BtlAct_CheckStoryForced", scope: !245, file: !245, line: 124, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1871 = distinct !DISubprogram(name: "BtlAct_UpdateGauges", scope: !245, file: !245, line: 818, type: !291, scopeLine: 818, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1872, keyInstructions: true)
!1872 = !{!1873, !1874, !1875, !1876, !1877, !1878, !1879, !1881, !1883, !1884, !1891, !1892, !1897, !1898, !1901, !1902, !1906}
!1873 = !DILocalVariable(name: "chr", arg: 1, scope: !1871, file: !245, line: 818, type: !248)
!1874 = !DILocalVariable(name: "tick", scope: !1871, file: !245, line: 819, type: !6)
!1875 = !DILocalVariable(name: "mflags", scope: !1871, file: !245, line: 820, type: !3)
!1876 = !DILocalVariable(name: "amount", scope: !1871, file: !245, line: 821, type: !6)
!1877 = !DILocalVariable(name: "floor", scope: !1871, file: !245, line: 822, type: !6)
!1878 = !DILocalVariable(name: "i", scope: !1871, file: !245, line: 823, type: !6)
!1879 = !DILocalVariable(name: "member", scope: !1871, file: !245, line: 824, type: !1880)
!1880 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !901, size: 32)
!1881 = !DILocalVariable(name: "v", scope: !1871, file: !245, line: 825, type: !1882)
!1882 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !912, size: 32)
!1883 = !DILocalVariable(name: "cap", scope: !1871, file: !245, line: 826, type: !6)
!1884 = !DILocalVariable(name: "__r2l30", scope: !1885, file: !245, line: 881, type: !6)
!1885 = distinct !DILexicalBlock(scope: !1886, file: !245, line: 881, column: 18)
!1886 = distinct !DILexicalBlock(scope: !1887, file: !245, line: 881, column: 17)
!1887 = distinct !DILexicalBlock(scope: !1888, file: !245, line: 874, column: 42)
!1888 = distinct !DILexicalBlock(scope: !1889, file: !245, line: 874, column: 13)
!1889 = distinct !DILexicalBlock(scope: !1890, file: !245, line: 873, column: 27)
!1890 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 873, column: 9)
!1891 = !DILocalVariable(name: "__r2l31", scope: !1885, file: !245, line: 881, type: !248)
!1892 = !DILocalVariable(name: "__r2l32", scope: !1893, file: !245, line: 885, type: !6)
!1893 = distinct !DILexicalBlock(scope: !1894, file: !245, line: 885, column: 19)
!1894 = distinct !DILexicalBlock(scope: !1895, file: !245, line: 885, column: 17)
!1895 = distinct !DILexicalBlock(scope: !1896, file: !245, line: 884, column: 50)
!1896 = distinct !DILexicalBlock(scope: !1888, file: !245, line: 884, column: 20)
!1897 = !DILocalVariable(name: "__r2l33", scope: !1893, file: !245, line: 885, type: !248)
!1898 = !DILocalVariable(name: "__r2l34", scope: !1899, file: !245, line: 886, type: !6)
!1899 = distinct !DILexicalBlock(scope: !1900, file: !245, line: 886, column: 18)
!1900 = distinct !DILexicalBlock(scope: !1894, file: !245, line: 885, column: 144)
!1901 = !DILocalVariable(name: "__r2l35", scope: !1899, file: !245, line: 886, type: !248)
!1902 = !DILocalVariable(name: "__r2l36", scope: !1903, file: !245, line: 909, type: !6)
!1903 = distinct !DILexicalBlock(scope: !1904, file: !245, line: 909, column: 10)
!1904 = distinct !DILexicalBlock(scope: !1905, file: !245, line: 908, column: 27)
!1905 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 908, column: 9)
!1906 = !DILocalVariable(name: "__r2l37", scope: !1903, file: !245, line: 909, type: !248)
!1907 = !DILocation(line: 0, scope: !1871)
!1908 = !DILocation(line: 820, column: 35, scope: !1871)
!1909 = !DILocation(line: 820, column: 18, scope: !1871, atomGroup: 2, atomRank: 2)
!1910 = !DILocation(line: 828, column: 9, scope: !1911)
!1911 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 828, column: 9)
!1912 = !DILocation(line: 828, column: 9, scope: !1911, atomGroup: 3, atomRank: 2)
!1913 = !DILocation(line: 828, column: 9, scope: !1911, atomGroup: 3, atomRank: 1)
!1914 = !DILocation(line: 831, column: 10, scope: !1915)
!1915 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 831, column: 9)
!1916 = !DILocation(line: 831, column: 10, scope: !1915, atomGroup: 5, atomRank: 2)
!1917 = !DILocation(line: 831, column: 9, scope: !1915, atomGroup: 5, atomRank: 1)
!1918 = !DILocation(line: 834, column: 9, scope: !1919)
!1919 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 834, column: 9)
!1920 = !DILocation(line: 834, column: 9, scope: !1919, atomGroup: 7, atomRank: 2)
!1921 = !DILocation(line: 834, column: 9, scope: !1919, atomGroup: 7, atomRank: 1)
!1922 = !DILocation(line: 837, column: 9, scope: !1923)
!1923 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 837, column: 9)
!1924 = !DILocation(line: 837, column: 9, scope: !1923, atomGroup: 9, atomRank: 2)
!1925 = !DILocation(line: 837, column: 9, scope: !1923, atomGroup: 9, atomRank: 1)
!1926 = !DILocation(line: 840, column: 9, scope: !1927)
!1927 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 840, column: 9)
!1928 = !DILocation(line: 840, column: 9, scope: !1927, atomGroup: 11, atomRank: 2)
!1929 = !DILocation(line: 840, column: 9, scope: !1927, atomGroup: 11, atomRank: 1)
!1930 = !DILocation(line: 843, column: 10, scope: !1931)
!1931 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 843, column: 9)
!1932 = !DILocation(line: 843, column: 10, scope: !1931, atomGroup: 13, atomRank: 2)
!1933 = !DILocation(line: 843, column: 9, scope: !1931, atomGroup: 13, atomRank: 1)
!1934 = !DILocation(line: 844, column: 18, scope: !1935, atomGroup: 14, atomRank: 2)
!1935 = distinct !DILexicalBlock(scope: !1931, file: !245, line: 843, column: 39)
!1936 = !DILocation(line: 845, column: 13, scope: !1937)
!1937 = distinct !DILexicalBlock(scope: !1935, file: !245, line: 845, column: 13)
!1938 = !DILocation(line: 845, column: 13, scope: !1937, atomGroup: 15, atomRank: 2)
!1939 = !DILocation(line: 845, column: 13, scope: !1937, atomGroup: 15, atomRank: 1)
!1940 = !DILocation(line: 846, column: 20, scope: !1941, atomGroup: 16, atomRank: 2)
!1941 = distinct !DILexicalBlock(scope: !1937, file: !245, line: 845, column: 42)
!1942 = !DILocation(line: 847, column: 9, scope: !1941)
!1943 = !DILocation(line: 847, column: 20, scope: !1944)
!1944 = distinct !DILexicalBlock(scope: !1937, file: !245, line: 847, column: 20)
!1945 = !DILocation(line: 847, column: 20, scope: !1944, atomGroup: 17, atomRank: 2)
!1946 = !DILocation(line: 847, column: 20, scope: !1944, atomGroup: 17, atomRank: 1)
!1947 = !DILocation(line: 848, column: 20, scope: !1948, atomGroup: 18, atomRank: 2)
!1948 = distinct !DILexicalBlock(scope: !1944, file: !245, line: 847, column: 49)
!1949 = !DILocation(line: 849, column: 9, scope: !1948)
!1950 = !DILocation(line: 849, column: 20, scope: !1951)
!1951 = distinct !DILexicalBlock(scope: !1944, file: !245, line: 849, column: 20)
!1952 = !DILocation(line: 849, column: 20, scope: !1951, atomGroup: 19, atomRank: 2)
!1953 = !DILocation(line: 849, column: 20, scope: !1951, atomGroup: 19, atomRank: 1)
!1954 = !DILocation(line: 850, column: 20, scope: !1955, atomGroup: 20, atomRank: 2)
!1955 = distinct !DILexicalBlock(scope: !1951, file: !245, line: 849, column: 53)
!1956 = !DILocation(line: 851, column: 9, scope: !1955)
!1957 = !DILocation(line: 851, column: 20, scope: !1958)
!1958 = distinct !DILexicalBlock(scope: !1951, file: !245, line: 851, column: 20)
!1959 = !DILocation(line: 851, column: 20, scope: !1958, atomGroup: 21, atomRank: 2)
!1960 = !DILocation(line: 851, column: 20, scope: !1958, atomGroup: 21, atomRank: 1)
!1961 = !DILocation(line: 852, column: 29, scope: !1962)
!1962 = distinct !DILexicalBlock(scope: !1958, file: !245, line: 851, column: 53)
!1963 = !DILocation(line: 852, column: 33, scope: !1962, atomGroup: 22, atomRank: 2)
!1964 = !DILocation(line: 853, column: 9, scope: !1962)
!1965 = !DILocation(line: 0, scope: !1935)
!1966 = !DILocation(line: 854, column: 9, scope: !1935)
!1967 = !DILocation(line: 855, column: 13, scope: !1968)
!1968 = distinct !DILexicalBlock(scope: !1935, file: !245, line: 855, column: 13)
!1969 = !DILocation(line: 855, column: 13, scope: !1968, atomGroup: 23, atomRank: 2)
!1970 = !DILocation(line: 855, column: 13, scope: !1968, atomGroup: 23, atomRank: 1)
!1971 = !DILocation(line: 856, column: 13, scope: !1972)
!1972 = distinct !DILexicalBlock(scope: !1968, file: !245, line: 855, column: 45)
!1973 = !DILocation(line: 857, column: 13, scope: !1972)
!1974 = !DILocation(line: 858, column: 9, scope: !1972)
!1975 = !DILocation(line: 860, column: 9, scope: !1976)
!1976 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 860, column: 9)
!1977 = !DILocation(line: 860, column: 9, scope: !1976, atomGroup: 24, atomRank: 2)
!1978 = !DILocation(line: 860, column: 37, scope: !1976, atomGroup: 24, atomRank: 1)
!1979 = !DILocation(line: 860, column: 41, scope: !1976)
!1980 = !DILocation(line: 860, column: 41, scope: !1976, atomGroup: 25, atomRank: 2)
!1981 = !DILocation(line: 860, column: 69, scope: !1976, atomGroup: 25, atomRank: 1)
!1982 = !DILocation(line: 860, column: 103, scope: !1976)
!1983 = !DILocation(line: 860, column: 73, scope: !1976)
!1984 = !DILocation(line: 860, column: 73, scope: !1976, atomGroup: 26, atomRank: 2)
!1985 = !DILocation(line: 860, column: 69, scope: !1976, atomGroup: 26, atomRank: 1)
!1986 = !DILocation(line: 861, column: 37, scope: !1987)
!1987 = distinct !DILexicalBlock(scope: !1976, file: !245, line: 860, column: 111)
!1988 = !DILocation(line: 861, column: 9, scope: !1987)
!1989 = !DILocation(line: 862, column: 13, scope: !1990)
!1990 = distinct !DILexicalBlock(scope: !1987, file: !245, line: 862, column: 13)
!1991 = !DILocation(line: 862, column: 13, scope: !1990, atomGroup: 27, atomRank: 2)
!1992 = !DILocation(line: 862, column: 13, scope: !1990, atomGroup: 27, atomRank: 1)
!1993 = !DILocation(line: 863, column: 13, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !1990, file: !245, line: 862, column: 39)
!1995 = !DILocation(line: 864, column: 9, scope: !1994)
!1996 = !DILocation(line: 866, column: 9, scope: !1997)
!1997 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 866, column: 9)
!1998 = !DILocation(line: 866, column: 9, scope: !1997, atomGroup: 28, atomRank: 2)
!1999 = !DILocation(line: 866, column: 9, scope: !1997, atomGroup: 28, atomRank: 1)
!2000 = !DILocation(line: 869, column: 16, scope: !2001)
!2001 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 869, column: 9)
!2002 = !DILocation(line: 869, column: 9, scope: !2001)
!2003 = !DILocation(line: 869, column: 9, scope: !2001, atomGroup: 30, atomRank: 2)
!2004 = !DILocation(line: 869, column: 25, scope: !2001, atomGroup: 31, atomRank: 2)
!2005 = !DILocation(line: 869, column: 25, scope: !2001, atomGroup: 31, atomRank: 1)
!2006 = !DILocation(line: 0, scope: !2001)
!2007 = !DILocation(line: 873, column: 16, scope: !1890)
!2008 = !DILocation(line: 873, column: 16, scope: !1890, atomGroup: 34, atomRank: 2)
!2009 = !DILocation(line: 873, column: 16, scope: !1890, atomGroup: 34, atomRank: 1)
!2010 = !DILocation(line: 874, column: 13, scope: !1888)
!2011 = !DILocation(line: 874, column: 13, scope: !1888, atomGroup: 35, atomRank: 2)
!2012 = !DILocation(line: 874, column: 13, scope: !1888, atomGroup: 35, atomRank: 1)
!2013 = !DILocation(line: 875, column: 22, scope: !1887, atomGroup: 36, atomRank: 2)
!2014 = !DILocation(line: 876, column: 13, scope: !1887)
!2015 = !DILocation(line: 877, column: 17, scope: !2016)
!2016 = distinct !DILexicalBlock(scope: !1887, file: !245, line: 877, column: 17)
!2017 = !DILocation(line: 877, column: 17, scope: !2016, atomGroup: 37, atomRank: 2)
!2018 = !DILocation(line: 877, column: 17, scope: !2016, atomGroup: 37, atomRank: 1)
!2019 = !DILocation(line: 880, column: 13, scope: !1887)
!2020 = !DILocation(line: 881, column: 43, scope: !1885, atomGroup: 39, atomRank: 2)
!2021 = !DILocation(line: 0, scope: !1885)
!2022 = !DILocation(line: 881, column: 98, scope: !1885)
!2023 = !DILocation(line: 881, column: 17, scope: !1886, atomGroup: 41, atomRank: 2)
!2024 = !DILocation(line: 881, column: 17, scope: !1886, atomGroup: 41, atomRank: 1)
!2025 = !DILocation(line: 882, column: 17, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !1886, file: !245, line: 881, column: 137)
!2027 = !DILocation(line: 883, column: 13, scope: !2026)
!2028 = !DILocation(line: 884, column: 21, scope: !1896)
!2029 = !DILocation(line: 884, column: 21, scope: !1896, atomGroup: 42, atomRank: 2)
!2030 = !DILocation(line: 884, column: 20, scope: !1896, atomGroup: 42, atomRank: 1)
!2031 = !DILocation(line: 885, column: 44, scope: !1893, atomGroup: 43, atomRank: 2)
!2032 = !DILocation(line: 0, scope: !1893)
!2033 = !DILocation(line: 885, column: 105, scope: !1893)
!2034 = !DILocation(line: 885, column: 18, scope: !1894, atomGroup: 45, atomRank: 2)
!2035 = !DILocation(line: 885, column: 17, scope: !1894, atomGroup: 45, atomRank: 1)
!2036 = !DILocation(line: 886, column: 43, scope: !1899, atomGroup: 46, atomRank: 2)
!2037 = !DILocation(line: 0, scope: !1899)
!2038 = !DILocation(line: 886, column: 103, scope: !1899)
!2039 = !DILocation(line: 887, column: 13, scope: !1900)
!2040 = !DILocation(line: 888, column: 17, scope: !2041)
!2041 = distinct !DILexicalBlock(scope: !1895, file: !245, line: 888, column: 17)
!2042 = !DILocation(line: 888, column: 34, scope: !2041, atomGroup: 48, atomRank: 2)
!2043 = !DILocation(line: 888, column: 39, scope: !2041, atomGroup: 48, atomRank: 1)
!2044 = !DILocation(line: 888, column: 42, scope: !2041)
!2045 = !DILocation(line: 888, column: 59, scope: !2041, atomGroup: 49, atomRank: 2)
!2046 = !DILocation(line: 888, column: 39, scope: !2041, atomGroup: 49, atomRank: 1)
!2047 = !DILocation(line: 889, column: 17, scope: !2048)
!2048 = distinct !DILexicalBlock(scope: !2041, file: !245, line: 888, column: 65)
!2049 = !DILocation(line: 890, column: 13, scope: !2048)
!2050 = !DILocation(line: 891, column: 17, scope: !2051, atomGroup: 50, atomRank: 1)
!2051 = distinct !DILexicalBlock(scope: !1895, file: !245, line: 891, column: 17)
!2052 = !DILocation(line: 892, column: 21, scope: !2053)
!2053 = distinct !DILexicalBlock(scope: !2054, file: !245, line: 892, column: 21)
!2054 = distinct !DILexicalBlock(scope: !2051, file: !245, line: 891, column: 23)
!2055 = !DILocation(line: 892, column: 21, scope: !2053, atomGroup: 51, atomRank: 2)
!2056 = !DILocation(line: 892, column: 21, scope: !2053, atomGroup: 51, atomRank: 1)
!2057 = !DILocation(line: 894, column: 28, scope: !2058)
!2058 = distinct !DILexicalBlock(scope: !2053, file: !245, line: 894, column: 28)
!2059 = !DILocation(line: 894, column: 28, scope: !2058, atomGroup: 52, atomRank: 2)
!2060 = !DILocation(line: 894, column: 28, scope: !2058, atomGroup: 52, atomRank: 1)
!2061 = !DILocation(line: 896, column: 28, scope: !2062)
!2062 = distinct !DILexicalBlock(scope: !2058, file: !245, line: 896, column: 28)
!2063 = !DILocation(line: 896, column: 28, scope: !2062, atomGroup: 53, atomRank: 2)
!2064 = !DILocation(line: 896, column: 28, scope: !2062, atomGroup: 53, atomRank: 1)
!2065 = !DILocation(line: 0, scope: !2053)
!2066 = !DILocation(line: 899, column: 21, scope: !2067)
!2067 = distinct !DILexicalBlock(scope: !2054, file: !245, line: 899, column: 21)
!2068 = !DILocation(line: 899, column: 21, scope: !2067, atomGroup: 54, atomRank: 2)
!2069 = !DILocation(line: 899, column: 21, scope: !2067, atomGroup: 54, atomRank: 1)
!2070 = !DILocation(line: 900, column: 21, scope: !2071)
!2071 = distinct !DILexicalBlock(scope: !2067, file: !245, line: 899, column: 54)
!2072 = !DILocation(line: 901, column: 17, scope: !2071)
!2073 = !DILocation(line: 902, column: 21, scope: !2074)
!2074 = distinct !DILexicalBlock(scope: !2054, file: !245, line: 902, column: 21)
!2075 = !DILocation(line: 902, column: 21, scope: !2074, atomGroup: 55, atomRank: 2)
!2076 = !DILocation(line: 902, column: 49, scope: !2074, atomGroup: 55, atomRank: 1)
!2077 = !DILocation(line: 902, column: 52, scope: !2074)
!2078 = !DILocation(line: 902, column: 52, scope: !2074, atomGroup: 56, atomRank: 2)
!2079 = !DILocation(line: 902, column: 49, scope: !2074, atomGroup: 56, atomRank: 1)
!2080 = !DILocation(line: 903, column: 21, scope: !2081)
!2081 = distinct !DILexicalBlock(scope: !2074, file: !245, line: 902, column: 85)
!2082 = !DILocation(line: 904, column: 17, scope: !2081)
!2083 = !DILocation(line: 908, column: 16, scope: !1905)
!2084 = !DILocation(line: 908, column: 16, scope: !1905, atomGroup: 57, atomRank: 2)
!2085 = !DILocation(line: 908, column: 16, scope: !1905, atomGroup: 57, atomRank: 1)
!2086 = !DILocation(line: 909, column: 35, scope: !1903, atomGroup: 58, atomRank: 2)
!2087 = !DILocation(line: 0, scope: !1903)
!2088 = !DILocation(line: 909, column: 97, scope: !1903)
!2089 = !DILocation(line: 910, column: 13, scope: !2090)
!2090 = distinct !DILexicalBlock(scope: !1904, file: !245, line: 910, column: 13)
!2091 = !DILocation(line: 910, column: 30, scope: !2090, atomGroup: 60, atomRank: 2)
!2092 = !DILocation(line: 910, column: 35, scope: !2090, atomGroup: 60, atomRank: 1)
!2093 = !DILocation(line: 910, column: 38, scope: !2090)
!2094 = !DILocation(line: 910, column: 55, scope: !2090, atomGroup: 61, atomRank: 2)
!2095 = !DILocation(line: 910, column: 35, scope: !2090, atomGroup: 61, atomRank: 1)
!2096 = !DILocation(line: 911, column: 13, scope: !2097)
!2097 = distinct !DILexicalBlock(scope: !2090, file: !245, line: 910, column: 61)
!2098 = !DILocation(line: 912, column: 9, scope: !2097)
!2099 = !DILocation(line: 914, column: 5, scope: !1871)
!2100 = !DILocation(line: 915, column: 5, scope: !1871)
!2101 = !DILocation(line: 916, column: 10, scope: !1871)
!2102 = !DILocation(line: 916, column: 17, scope: !1871)
!2103 = !DILocation(line: 916, column: 17, scope: !1871, atomGroup: 62, atomRank: 2)
!2104 = !DILocation(line: 916, column: 17, scope: !1871, atomGroup: 62, atomRank: 1)
!2105 = !DILocation(line: 917, column: 13, scope: !1871)
!2106 = !DILocation(line: 917, column: 13, scope: !1871, atomGroup: 63, atomRank: 2)
!2107 = !DILocation(line: 918, column: 14, scope: !2108)
!2108 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 918, column: 9)
!2109 = !DILocation(line: 918, column: 21, scope: !2108, atomGroup: 64, atomRank: 2)
!2110 = !DILocation(line: 918, column: 21, scope: !2108, atomGroup: 64, atomRank: 1)
!2111 = !DILocation(line: 923, column: 14, scope: !2112)
!2112 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 923, column: 9)
!2113 = !DILocation(line: 923, column: 21, scope: !2112, atomGroup: 67, atomRank: 2)
!2114 = !DILocation(line: 923, column: 21, scope: !2112, atomGroup: 67, atomRank: 1)
!2115 = !DILocation(line: 924, column: 21, scope: !2116, atomGroup: 68, atomRank: 1)
!2116 = distinct !DILexicalBlock(scope: !2112, file: !245, line: 923, column: 30)
!2117 = !DILocation(line: 925, column: 5, scope: !2116)
!2118 = !DILocation(line: 926, column: 35, scope: !2119)
!2119 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 926, column: 9)
!2120 = !DILocation(line: 926, column: 9, scope: !2119)
!2121 = !DILocation(line: 926, column: 9, scope: !2119, atomGroup: 69, atomRank: 2)
!2122 = !DILocation(line: 926, column: 9, scope: !2119, atomGroup: 69, atomRank: 1)
!2123 = !DILocation(line: 927, column: 46, scope: !2124)
!2124 = distinct !DILexicalBlock(scope: !2119, file: !245, line: 926, column: 44)
!2125 = !DILocation(line: 927, column: 76, scope: !2124)
!2126 = !DILocation(line: 927, column: 43, scope: !2124)
!2127 = !DILocation(line: 927, column: 24, scope: !2124)
!2128 = !DILocation(line: 927, column: 14, scope: !2124)
!2129 = !DILocation(line: 927, column: 21, scope: !2124)
!2130 = !DILocation(line: 927, column: 21, scope: !2124, atomGroup: 70, atomRank: 2)
!2131 = !DILocation(line: 927, column: 21, scope: !2124, atomGroup: 70, atomRank: 1)
!2132 = !DILocation(line: 928, column: 13, scope: !2133)
!2133 = distinct !DILexicalBlock(scope: !2124, file: !245, line: 928, column: 13)
!2134 = !DILocation(line: 928, column: 30, scope: !2133, atomGroup: 71, atomRank: 2)
!2135 = !DILocation(line: 928, column: 35, scope: !2133, atomGroup: 71, atomRank: 1)
!2136 = !DILocation(line: 928, column: 38, scope: !2133)
!2137 = !DILocation(line: 928, column: 55, scope: !2133, atomGroup: 72, atomRank: 2)
!2138 = !DILocation(line: 928, column: 35, scope: !2133, atomGroup: 72, atomRank: 1)
!2139 = !DILocation(line: 929, column: 25, scope: !2140)
!2140 = distinct !DILexicalBlock(scope: !2133, file: !245, line: 928, column: 61)
!2141 = !DILocation(line: 929, column: 25, scope: !2140, atomGroup: 73, atomRank: 2)
!2142 = !DILocation(line: 929, column: 25, scope: !2140, atomGroup: 73, atomRank: 1)
!2143 = !DILocation(line: 930, column: 9, scope: !2140)
!2144 = !DILocation(line: 931, column: 18, scope: !2145)
!2145 = distinct !DILexicalBlock(scope: !2124, file: !245, line: 931, column: 13)
!2146 = !DILocation(line: 931, column: 25, scope: !2145, atomGroup: 74, atomRank: 2)
!2147 = !DILocation(line: 931, column: 25, scope: !2145, atomGroup: 74, atomRank: 1)
!2148 = !DILocation(line: 932, column: 25, scope: !2149, atomGroup: 75, atomRank: 1)
!2149 = distinct !DILexicalBlock(scope: !2145, file: !245, line: 931, column: 35)
!2150 = !DILocation(line: 933, column: 9, scope: !2149)
!2151 = !DILocation(line: 935, column: 9, scope: !2152)
!2152 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 935, column: 9)
!2153 = !DILocation(line: 935, column: 26, scope: !2152, atomGroup: 76, atomRank: 2)
!2154 = !DILocation(line: 935, column: 31, scope: !2152, atomGroup: 76, atomRank: 1)
!2155 = !DILocation(line: 935, column: 34, scope: !2152)
!2156 = !DILocation(line: 935, column: 51, scope: !2152, atomGroup: 77, atomRank: 2)
!2157 = !DILocation(line: 935, column: 31, scope: !2152, atomGroup: 77, atomRank: 1)
!2158 = !DILocation(line: 936, column: 14, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2160, file: !245, line: 936, column: 13)
!2160 = distinct !DILexicalBlock(scope: !2152, file: !245, line: 935, column: 57)
!2161 = !DILocation(line: 936, column: 14, scope: !2159, atomGroup: 78, atomRank: 2)
!2162 = !DILocation(line: 936, column: 13, scope: !2159, atomGroup: 78, atomRank: 1)
!2163 = !DILocation(line: 937, column: 13, scope: !2164)
!2164 = distinct !DILexicalBlock(scope: !2159, file: !245, line: 936, column: 43)
!2165 = !DILocation(line: 938, column: 9, scope: !2164)
!2166 = !DILocation(line: 940, column: 9, scope: !2167, atomGroup: 79, atomRank: 1)
!2167 = distinct !DILexicalBlock(scope: !1871, file: !245, line: 940, column: 9)
!2168 = !DILocation(line: 941, column: 13, scope: !2169)
!2169 = distinct !DILexicalBlock(scope: !2170, file: !245, line: 941, column: 13)
!2170 = distinct !DILexicalBlock(scope: !2167, file: !245, line: 940, column: 15)
!2171 = !DILocation(line: 941, column: 13, scope: !2169, atomGroup: 80, atomRank: 2)
!2172 = !DILocation(line: 941, column: 13, scope: !2169, atomGroup: 80, atomRank: 1)
!2173 = !DILocation(line: 943, column: 20, scope: !2174)
!2174 = distinct !DILexicalBlock(scope: !2169, file: !245, line: 943, column: 20)
!2175 = !DILocation(line: 943, column: 20, scope: !2174, atomGroup: 81, atomRank: 2)
!2176 = !DILocation(line: 943, column: 20, scope: !2174, atomGroup: 81, atomRank: 1)
!2177 = !DILocation(line: 0, scope: !2169)
!2178 = !DILocation(line: 946, column: 13, scope: !2179)
!2179 = distinct !DILexicalBlock(scope: !2170, file: !245, line: 946, column: 13)
!2180 = !DILocation(line: 946, column: 13, scope: !2179, atomGroup: 82, atomRank: 2)
!2181 = !DILocation(line: 946, column: 41, scope: !2179, atomGroup: 82, atomRank: 1)
!2182 = !DILocation(line: 946, column: 44, scope: !2179)
!2183 = !DILocation(line: 946, column: 44, scope: !2179, atomGroup: 83, atomRank: 2)
!2184 = !DILocation(line: 946, column: 41, scope: !2179, atomGroup: 83, atomRank: 1)
!2185 = !DILocation(line: 947, column: 13, scope: !2186)
!2186 = distinct !DILexicalBlock(scope: !2179, file: !245, line: 946, column: 77)
!2187 = !DILocation(line: 948, column: 9, scope: !2186)
!2188 = !DILocation(line: 950, column: 30, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !2170, file: !245, line: 950, column: 9)
!2190 = !DILocation(line: 950, column: 23, scope: !2189, atomGroup: 173, atomRank: 1)
!2191 = !DILocation(line: 950, column: 9, scope: !2170, atomGroup: 174, atomRank: 1)
!2192 = !DILocation(line: 951, column: 27, scope: !2193)
!2193 = distinct !DILexicalBlock(scope: !2194, file: !245, line: 951, column: 17)
!2194 = distinct !DILexicalBlock(scope: !2189, file: !245, line: 950, column: 48)
!2195 = !DILocation(line: 951, column: 19, scope: !2193, atomGroup: 87, atomRank: 2)
!2196 = !DILocation(line: 951, column: 19, scope: !2193, atomGroup: 87, atomRank: 1)
!2197 = !DILocation(line: 952, column: 26, scope: !2198, atomGroup: 88, atomRank: 3)
!2198 = distinct !DILexicalBlock(scope: !2193, file: !245, line: 951, column: 35)
!2199 = !DILocation(line: 952, column: 26, scope: !2198, atomGroup: 88, atomRank: 2)
!2200 = !DILocation(line: 953, column: 30, scope: !2198, atomGroup: 89, atomRank: 2)
!2201 = !DILocation(line: 954, column: 29, scope: !2202)
!2202 = distinct !DILexicalBlock(scope: !2198, file: !245, line: 954, column: 21)
!2203 = !DILocation(line: 954, column: 21, scope: !2202, atomGroup: 90, atomRank: 2)
!2204 = !DILocation(line: 954, column: 21, scope: !2202, atomGroup: 90, atomRank: 1)
!2205 = !DILocation(line: 955, column: 28, scope: !2206)
!2206 = distinct !DILexicalBlock(scope: !2207, file: !245, line: 955, column: 25)
!2207 = distinct !DILexicalBlock(scope: !2202, file: !245, line: 954, column: 38)
!2208 = !DILocation(line: 956, column: 38, scope: !2209)
!2209 = distinct !DILexicalBlock(scope: !2206, file: !245, line: 955, column: 36)
!2210 = !DILocation(line: 955, column: 31, scope: !2206, atomGroup: 91, atomRank: 2)
!2211 = !DILocation(line: 955, column: 31, scope: !2206, atomGroup: 91, atomRank: 1)
!2212 = !DILocation(line: 956, column: 54, scope: !2209, atomGroup: 92, atomRank: 2)
!2213 = !DILocation(line: 957, column: 51, scope: !2209)
!2214 = !DILocation(line: 957, column: 33, scope: !2209, atomGroup: 93, atomRank: 2)
!2215 = !DILocation(line: 957, column: 31, scope: !2209, atomGroup: 93, atomRank: 1)
!2216 = !DILocation(line: 958, column: 29, scope: !2217)
!2217 = distinct !DILexicalBlock(scope: !2209, file: !245, line: 958, column: 29)
!2218 = !DILocation(line: 958, column: 29, scope: !2217, atomGroup: 94, atomRank: 2)
!2219 = !DILocation(line: 958, column: 29, scope: !2217, atomGroup: 94, atomRank: 1)
!2220 = !DILocation(line: 959, column: 52, scope: !2221)
!2221 = distinct !DILexicalBlock(scope: !2217, file: !245, line: 958, column: 67)
!2222 = !DILocation(line: 959, column: 55, scope: !2221)
!2223 = !DILocation(line: 959, column: 37, scope: !2221, atomGroup: 95, atomRank: 2)
!2224 = !DILocation(line: 959, column: 35, scope: !2221, atomGroup: 95, atomRank: 1)
!2225 = !DILocation(line: 960, column: 25, scope: !2221)
!2226 = !DILocation(line: 961, column: 52, scope: !2209)
!2227 = !DILocation(line: 961, column: 59, scope: !2209)
!2228 = !DILocation(line: 961, column: 70, scope: !2209)
!2229 = !DILocation(line: 961, column: 37, scope: !2209, atomGroup: 96, atomRank: 2)
!2230 = !DILocation(line: 961, column: 35, scope: !2209, atomGroup: 96, atomRank: 1)
!2231 = !DILocation(line: 962, column: 29, scope: !2232)
!2232 = distinct !DILexicalBlock(scope: !2209, file: !245, line: 962, column: 29)
!2233 = !DILocation(line: 962, column: 29, scope: !2232, atomGroup: 97, atomRank: 2)
!2234 = !DILocation(line: 962, column: 29, scope: !2232, atomGroup: 97, atomRank: 1)
!2235 = !DILocation(line: 963, column: 56, scope: !2236)
!2236 = distinct !DILexicalBlock(scope: !2232, file: !245, line: 962, column: 67)
!2237 = !DILocation(line: 963, column: 63, scope: !2236)
!2238 = !DILocation(line: 963, column: 74, scope: !2236)
!2239 = !DILocation(line: 963, column: 41, scope: !2236, atomGroup: 98, atomRank: 2)
!2240 = !DILocation(line: 963, column: 39, scope: !2236, atomGroup: 98, atomRank: 1)
!2241 = !DILocation(line: 964, column: 25, scope: !2236)
!2242 = !DILocation(line: 950, column: 44, scope: !2189, atomGroup: 99, atomRank: 2)
!2243 = !DILocation(line: 950, column: 23, scope: !2189, atomGroup: 85, atomRank: 1)
!2244 = !DILocation(line: 950, column: 9, scope: !2170, atomGroup: 86, atomRank: 1)
!2245 = distinct !{!2245, !2246, !2247}
!2246 = !DILocation(line: 950, column: 9, scope: !2170)
!2247 = !DILocation(line: 968, column: 9, scope: !2170)
!2248 = !DILocation(line: 970, column: 1, scope: !1871, atomGroup: 101, atomRank: 1)
!2249 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !245, file: !245, line: 102, type: !1864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2250 = !DISubprogram(name: "BtlParam_GetMaxPowerDrain", scope: !245, file: !245, line: 139, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2251 = !DISubprogram(name: "BtlMember_HasAbility", scope: !245, file: !245, line: 98, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2252 = !DISubprogram(name: "BtlMember_SubMaxPower", scope: !245, file: !245, line: 95, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2253 = !DISubprogram(name: "BtlMember_IsMaxPowerEmpty", scope: !245, file: !245, line: 97, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2254 = !DISubprogram(name: "BtlStat_EndKind3", scope: !245, file: !245, line: 59, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2255 = !DISubprogram(name: "BtlCharApi_IsInTechnique", scope: !245, file: !245, line: 129, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2256 = !DISubprogram(name: "BtlMember_SpendKi", scope: !245, file: !245, line: 93, type: !2257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2257 = !DISubroutineType(types: !2258)
!2258 = !{null, !248, !6, !6}
!2259 = !DISubprogram(name: "BtlMember_IsKiEmpty", scope: !245, file: !245, line: 96, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2260 = !DISubprogram(name: "BtlChar_IsDead", scope: !245, file: !245, line: 44, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2261 = !DISubprogram(name: "BtlParam_GetKiRecoverRate", scope: !245, file: !245, line: 137, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2262 = !DISubprogram(name: "BtlChar_SetFlag", scope: !245, file: !245, line: 51, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2263 = !DISubprogram(name: "BtlInput_IsPressed", scope: !245, file: !245, line: 55, type: !1314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2264 = !DISubprogram(name: "BtlMember_AddKi", scope: !245, file: !245, line: 91, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2265 = !DISubprogram(name: "BtlParam_GetGaugeB", scope: !245, file: !245, line: 135, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2266 = !DISubprogram(name: "BtlMember_HasKi", scope: !245, file: !245, line: 92, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2267 = !DISubprogram(name: "BtlParam_GetKiRegenLimit", scope: !245, file: !245, line: 134, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2268 = !DISubprogram(name: "BtlParam_GetKiRegenRate", scope: !245, file: !245, line: 136, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2269 = !DISubprogram(name: "Battle_GetMode", scope: !245, file: !245, line: 31, type: !1864, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2270 = !DISubprogram(name: "BtlParam_GetBlastGainRate", scope: !245, file: !245, line: 138, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2271 = !DISubprogram(name: "BtlMember_AddBlast", scope: !245, file: !245, line: 94, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2272 = !DISubprogram(name: "BtlStat_Update", scope: !245, file: !245, line: 61, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2273 = !DISubprogram(name: "BtlSkill_UpdateTimers", scope: !245, file: !245, line: 121, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2274 = !DISubprogram(name: "BattleSide_GetUnk200", scope: !245, file: !245, line: 32, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2275 = !DISubprogram(name: "BtlParam_GetGauge99CTime", scope: !245, file: !245, line: 140, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2276 = !DISubprogram(name: "BtlMember_AddHealth", scope: !245, file: !245, line: 90, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2277 = !DISubprogram(name: "BtlUtil_Min", scope: !245, file: !245, line: 38, type: !1268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2278 = !DISubprogram(name: "BtlMember_HasAbilityOf", scope: !245, file: !245, line: 99, type: !2279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2279 = !DISubroutineType(types: !2280)
!2280 = !{!6, !248, !6, !6}
!2281 = distinct !DISubprogram(name: "BtlAct_UpdateTimers", scope: !245, file: !245, line: 977, type: !291, scopeLine: 977, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2282, keyInstructions: true)
!2282 = !{!2283, !2284, !2294, !2295, !2296, !2297, !2298, !2299, !2303, !2304, !2305, !2310, !2316, !2317, !2320}
!2283 = !DILocalVariable(name: "chr", arg: 1, scope: !2281, file: !245, line: 977, type: !248)
!2284 = !DILocalVariable(name: "obj", scope: !2281, file: !245, line: 978, type: !2285)
!2285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2286, size: 32)
!2286 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActObj", file: !245, line: 811, baseType: !2287)
!2287 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActObj", file: !245, line: 808, size: 21024, elements: !2288)
!2288 = !{!2289, !2293}
!2289 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2287, file: !245, line: 809, baseType: !2290, size: 20992)
!2290 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 20992, elements: !2291)
!2291 = !{!2292}
!2292 = !DISubrange(count: 2624)
!2293 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2287, file: !245, line: 810, baseType: !3, size: 32, offset: 20992)
!2294 = !DILocalVariable(name: "mflags", scope: !2281, file: !245, line: 979, type: !3)
!2295 = !DILocalVariable(name: "pose", scope: !2281, file: !245, line: 980, type: !538)
!2296 = !DILocalVariable(name: "i", scope: !2281, file: !245, line: 981, type: !6)
!2297 = !DILocalVariable(name: "dir", scope: !2281, file: !245, line: 982, type: !6)
!2298 = !DILocalVariable(name: "kind", scope: !2281, file: !245, line: 983, type: !6)
!2299 = !DILocalVariable(name: "__r2l38", scope: !2300, file: !245, line: 989, type: !660)
!2300 = distinct !DILexicalBlock(scope: !2301, file: !245, line: 989, column: 10)
!2301 = distinct !DILexicalBlock(scope: !2302, file: !245, line: 988, column: 38)
!2302 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 988, column: 9)
!2303 = !DILocalVariable(name: "__r2l39", scope: !2300, file: !245, line: 989, type: !660)
!2304 = !DILocalVariable(name: "__r2l40", scope: !2300, file: !245, line: 989, type: !660)
!2305 = !DILocalVariable(name: "j", scope: !2306, file: !245, line: 1014, type: !6)
!2306 = distinct !DILexicalBlock(scope: !2307, file: !245, line: 1013, column: 46)
!2307 = distinct !DILexicalBlock(scope: !2308, file: !245, line: 1013, column: 13)
!2308 = distinct !DILexicalBlock(scope: !2309, file: !245, line: 1007, column: 39)
!2309 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1007, column: 9)
!2310 = !DILocalVariable(name: "__r2l41", scope: !2311, file: !245, line: 1128, type: !35)
!2311 = distinct !DILexicalBlock(scope: !2312, file: !245, line: 1128, column: 14)
!2312 = distinct !DILexicalBlock(scope: !2313, file: !245, line: 1127, column: 44)
!2313 = distinct !DILexicalBlock(scope: !2314, file: !245, line: 1127, column: 13)
!2314 = distinct !DILexicalBlock(scope: !2315, file: !245, line: 1126, column: 20)
!2315 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1126, column: 9)
!2316 = !DILocalVariable(name: "__r2l42", scope: !2311, file: !245, line: 1128, type: !248)
!2317 = !DILocalVariable(name: "__r2l43", scope: !2318, file: !245, line: 1130, type: !35)
!2318 = distinct !DILexicalBlock(scope: !2319, file: !245, line: 1130, column: 14)
!2319 = distinct !DILexicalBlock(scope: !2313, file: !245, line: 1129, column: 16)
!2320 = !DILocalVariable(name: "__r2l44", scope: !2318, file: !245, line: 1130, type: !248)
!2321 = !DILocation(line: 0, scope: !2281)
!2322 = !DILocation(line: 978, column: 38, scope: !2281, atomGroup: 1, atomRank: 3)
!2323 = !DILocation(line: 978, column: 38, scope: !2281, atomGroup: 1, atomRank: 2)
!2324 = !DILocation(line: 979, column: 35, scope: !2281)
!2325 = !DILocation(line: 979, column: 18, scope: !2281, atomGroup: 2, atomRank: 2)
!2326 = !DILocation(line: 985, column: 5, scope: !2281)
!2327 = !DILocation(line: 986, column: 5, scope: !2281)
!2328 = !DILocation(line: 987, column: 5, scope: !2281)
!2329 = !DILocation(line: 988, column: 9, scope: !2302)
!2330 = !DILocation(line: 988, column: 9, scope: !2302, atomGroup: 3, atomRank: 2)
!2331 = !DILocation(line: 988, column: 9, scope: !2302, atomGroup: 3, atomRank: 1)
!2332 = !DILocation(line: 989, column: 41, scope: !2300, atomGroup: 4, atomRank: 2)
!2333 = !DILocation(line: 0, scope: !2300)
!2334 = !DILocation(line: 989, column: 74, scope: !2300)
!2335 = !DILocation(line: 989, column: 125, scope: !2300)
!2336 = !DILocation(line: 989, column: 152, scope: !2300)
!2337 = !DILocation(line: 990, column: 5, scope: !2301)
!2338 = !DILocation(line: 991, column: 9, scope: !2339)
!2339 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 991, column: 9)
!2340 = !DILocation(line: 991, column: 9, scope: !2339, atomGroup: 7, atomRank: 2)
!2341 = !DILocation(line: 991, column: 9, scope: !2339, atomGroup: 7, atomRank: 1)
!2342 = !DILocation(line: 994, column: 10, scope: !2343)
!2343 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 994, column: 9)
!2344 = !DILocation(line: 994, column: 10, scope: !2343, atomGroup: 9, atomRank: 2)
!2345 = !DILocation(line: 994, column: 9, scope: !2343, atomGroup: 9, atomRank: 1)
!2346 = !DILocation(line: 995, column: 9, scope: !2347)
!2347 = distinct !DILexicalBlock(scope: !2343, file: !245, line: 994, column: 39)
!2348 = !DILocation(line: 996, column: 5, scope: !2347)
!2349 = !DILocation(line: 997, column: 10, scope: !2350)
!2350 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 997, column: 9)
!2351 = !DILocation(line: 997, column: 10, scope: !2350, atomGroup: 10, atomRank: 2)
!2352 = !DILocation(line: 997, column: 9, scope: !2350, atomGroup: 10, atomRank: 1)
!2353 = !DILocation(line: 998, column: 14, scope: !2354)
!2354 = distinct !DILexicalBlock(scope: !2350, file: !245, line: 997, column: 39)
!2355 = !DILocation(line: 998, column: 21, scope: !2354, atomGroup: 11, atomRank: 1)
!2356 = !DILocation(line: 999, column: 22, scope: !2357)
!2357 = distinct !DILexicalBlock(scope: !2354, file: !245, line: 999, column: 13)
!2358 = !DILocation(line: 999, column: 22, scope: !2357, atomGroup: 12, atomRank: 2)
!2359 = !DILocation(line: 999, column: 13, scope: !2357, atomGroup: 12, atomRank: 1)
!2360 = !DILocation(line: 1000, column: 13, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !2357, file: !245, line: 999, column: 28)
!2362 = !DILocation(line: 1001, column: 9, scope: !2361)
!2363 = !DILocation(line: 1003, column: 10, scope: !2364)
!2364 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1003, column: 9)
!2365 = !DILocation(line: 1003, column: 10, scope: !2364, atomGroup: 13, atomRank: 2)
!2366 = !DILocation(line: 1003, column: 9, scope: !2364, atomGroup: 13, atomRank: 1)
!2367 = !DILocation(line: 1004, column: 14, scope: !2368)
!2368 = distinct !DILexicalBlock(scope: !2364, file: !245, line: 1003, column: 39)
!2369 = !DILocation(line: 1004, column: 21, scope: !2368, atomGroup: 14, atomRank: 1)
!2370 = !DILocation(line: 1005, column: 14, scope: !2368)
!2371 = !DILocation(line: 1005, column: 21, scope: !2368, atomGroup: 15, atomRank: 1)
!2372 = !DILocation(line: 1006, column: 5, scope: !2368)
!2373 = !DILocation(line: 1007, column: 10, scope: !2309)
!2374 = !DILocation(line: 1007, column: 10, scope: !2309, atomGroup: 16, atomRank: 2)
!2375 = !DILocation(line: 1007, column: 9, scope: !2309, atomGroup: 16, atomRank: 1)
!2376 = !DILocation(line: 1008, column: 14, scope: !2308)
!2377 = !DILocation(line: 1008, column: 21, scope: !2308, atomGroup: 17, atomRank: 1)
!2378 = !DILocation(line: 1009, column: 14, scope: !2308)
!2379 = !DILocation(line: 1009, column: 21, scope: !2308, atomGroup: 18, atomRank: 1)
!2380 = !DILocation(line: 1010, column: 18, scope: !2381)
!2381 = distinct !DILexicalBlock(scope: !2308, file: !245, line: 1010, column: 13)
!2382 = !DILocation(line: 1010, column: 25, scope: !2381, atomGroup: 19, atomRank: 2)
!2383 = !DILocation(line: 1010, column: 25, scope: !2381, atomGroup: 19, atomRank: 1)
!2384 = !DILocation(line: 1011, column: 24, scope: !2385, atomGroup: 20, atomRank: 2)
!2385 = distinct !DILexicalBlock(scope: !2381, file: !245, line: 1010, column: 30)
!2386 = !DILocation(line: 1011, column: 24, scope: !2385, atomGroup: 20, atomRank: 1)
!2387 = !DILocation(line: 1012, column: 9, scope: !2385)
!2388 = !DILocation(line: 1013, column: 13, scope: !2307)
!2389 = !DILocation(line: 1013, column: 13, scope: !2307, atomGroup: 21, atomRank: 2)
!2390 = !DILocation(line: 1013, column: 13, scope: !2307, atomGroup: 21, atomRank: 1)
!2391 = !DILocation(line: 0, scope: !2306)
!2392 = !DILocation(line: 1016, column: 13, scope: !2306, atomGroup: 176, atomRank: 1)
!2393 = !DILocation(line: 1017, column: 17, scope: !2394)
!2394 = distinct !DILexicalBlock(scope: !2395, file: !245, line: 1016, column: 40)
!2395 = distinct !DILexicalBlock(scope: !2306, file: !245, line: 1016, column: 13)
!2396 = !DILocation(line: 1017, column: 33, scope: !2394, atomGroup: 25, atomRank: 1)
!2397 = !DILocation(line: 1017, column: 33, scope: !2394, atomGroup: 214, atomRank: 1)
!2398 = !DILocation(line: 1017, column: 33, scope: !2394, atomGroup: 218, atomRank: 1)
!2399 = !DILocation(line: 1017, column: 33, scope: !2394, atomGroup: 222, atomRank: 1)
!2400 = !DILocation(line: 1017, column: 33, scope: !2394, atomGroup: 226, atomRank: 1)
!2401 = !DILocation(line: 1016, column: 36, scope: !2395, atomGroup: 227, atomRank: 2)
!2402 = !DILocation(line: 1016, column: 27, scope: !2395, atomGroup: 228, atomRank: 1)
!2403 = !DILocation(line: 1016, column: 13, scope: !2306, atomGroup: 229, atomRank: 1)
!2404 = distinct !{!2404, !2405, !2406}
!2405 = !DILocation(line: 1016, column: 13, scope: !2306)
!2406 = !DILocation(line: 1018, column: 13, scope: !2306)
!2407 = !DILocation(line: 1021, column: 5, scope: !2281, atomGroup: 178, atomRank: 1)
!2408 = !DILocation(line: 1022, column: 13, scope: !2409)
!2409 = distinct !DILexicalBlock(scope: !2410, file: !245, line: 1022, column: 13)
!2410 = distinct !DILexicalBlock(scope: !2411, file: !245, line: 1021, column: 32)
!2411 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1021, column: 5)
!2412 = !DILocation(line: 1022, column: 29, scope: !2409, atomGroup: 31, atomRank: 2)
!2413 = !DILocation(line: 1022, column: 29, scope: !2409, atomGroup: 31, atomRank: 1)
!2414 = !DILocation(line: 1023, column: 28, scope: !2415, atomGroup: 32, atomRank: 2)
!2415 = distinct !DILexicalBlock(scope: !2409, file: !245, line: 1022, column: 36)
!2416 = !DILocation(line: 1023, column: 28, scope: !2415, atomGroup: 32, atomRank: 1)
!2417 = !DILocation(line: 1024, column: 9, scope: !2415)
!2418 = !DILocation(line: 1022, column: 29, scope: !2409, atomGroup: 230, atomRank: 2)
!2419 = !DILocation(line: 1022, column: 29, scope: !2409, atomGroup: 230, atomRank: 1)
!2420 = !DILocation(line: 1023, column: 28, scope: !2415, atomGroup: 231, atomRank: 2)
!2421 = !DILocation(line: 1023, column: 28, scope: !2415, atomGroup: 231, atomRank: 1)
!2422 = !DILocation(line: 1021, column: 28, scope: !2411, atomGroup: 232, atomRank: 2)
!2423 = !DILocation(line: 1021, column: 19, scope: !2411, atomGroup: 233, atomRank: 1)
!2424 = !DILocation(line: 1021, column: 5, scope: !2281, atomGroup: 234, atomRank: 1)
!2425 = distinct !{!2425, !2426, !2427}
!2426 = !DILocation(line: 1021, column: 5, scope: !2281)
!2427 = !DILocation(line: 1025, column: 5, scope: !2281)
!2428 = !DILocation(line: 1027, column: 14, scope: !2429)
!2429 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1027, column: 9)
!2430 = !DILocation(line: 1027, column: 21, scope: !2429, atomGroup: 35, atomRank: 2)
!2431 = !DILocation(line: 1027, column: 21, scope: !2429, atomGroup: 35, atomRank: 1)
!2432 = !DILocation(line: 1028, column: 9, scope: !2433)
!2433 = distinct !DILexicalBlock(scope: !2429, file: !245, line: 1027, column: 26)
!2434 = !DILocation(line: 1029, column: 20, scope: !2435)
!2435 = distinct !DILexicalBlock(scope: !2433, file: !245, line: 1029, column: 13)
!2436 = !DILocation(line: 1029, column: 20, scope: !2435, atomGroup: 36, atomRank: 2)
!2437 = !DILocation(line: 1029, column: 20, scope: !2435, atomGroup: 36, atomRank: 1)
!2438 = !DILocation(line: 1030, column: 24, scope: !2439)
!2439 = distinct !DILexicalBlock(scope: !2435, file: !245, line: 1029, column: 31)
!2440 = !DILocation(line: 1030, column: 24, scope: !2439, atomGroup: 37, atomRank: 2)
!2441 = !DILocation(line: 1030, column: 24, scope: !2439, atomGroup: 37, atomRank: 1)
!2442 = !DILocation(line: 1031, column: 13, scope: !2439)
!2443 = !DILocation(line: 1032, column: 13, scope: !2439)
!2444 = !DILocation(line: 1033, column: 17, scope: !2445)
!2445 = distinct !DILexicalBlock(scope: !2439, file: !245, line: 1033, column: 17)
!2446 = !DILocation(line: 1033, column: 17, scope: !2445, atomGroup: 38, atomRank: 2)
!2447 = !DILocation(line: 1033, column: 17, scope: !2445, atomGroup: 38, atomRank: 1)
!2448 = !DILocation(line: 1034, column: 29, scope: !2449)
!2449 = distinct !DILexicalBlock(scope: !2445, file: !245, line: 1033, column: 52)
!2450 = !DILocation(line: 1035, column: 33, scope: !2451, atomGroup: 40, atomRank: 1)
!2451 = distinct !DILexicalBlock(scope: !2449, file: !245, line: 1035, column: 21)
!2452 = !DILocation(line: 0, scope: !2451)
!2453 = !DILocation(line: 1040, column: 13, scope: !2454)
!2454 = distinct !DILexicalBlock(scope: !2433, file: !245, line: 1040, column: 13)
!2455 = !DILocation(line: 1040, column: 13, scope: !2454, atomGroup: 42, atomRank: 2)
!2456 = !DILocation(line: 1040, column: 13, scope: !2454, atomGroup: 42, atomRank: 1)
!2457 = !DILocation(line: 1041, column: 25, scope: !2458, atomGroup: 43, atomRank: 1)
!2458 = distinct !DILexicalBlock(scope: !2454, file: !245, line: 1040, column: 34)
!2459 = !DILocation(line: 1042, column: 9, scope: !2458)
!2460 = !DILocation(line: 1044, column: 14, scope: !2461)
!2461 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1044, column: 9)
!2462 = !DILocation(line: 1044, column: 21, scope: !2461, atomGroup: 44, atomRank: 2)
!2463 = !DILocation(line: 1044, column: 21, scope: !2461, atomGroup: 44, atomRank: 1)
!2464 = !DILocation(line: 1045, column: 20, scope: !2465, atomGroup: 45, atomRank: 2)
!2465 = distinct !DILexicalBlock(scope: !2461, file: !245, line: 1044, column: 26)
!2466 = !DILocation(line: 1045, column: 20, scope: !2465, atomGroup: 45, atomRank: 1)
!2467 = !DILocation(line: 1046, column: 9, scope: !2465)
!2468 = !DILocation(line: 1047, column: 9, scope: !2465)
!2469 = !DILocation(line: 1048, column: 9, scope: !2465)
!2470 = !DILocation(line: 1050, column: 54, scope: !2281)
!2471 = !DILocation(line: 1049, column: 5, scope: !2465)
!2472 = !DILocation(line: 1050, column: 41, scope: !2281)
!2473 = !DILocation(line: 1050, column: 61, scope: !2281)
!2474 = !DILocation(line: 1050, column: 19, scope: !2281, atomGroup: 46, atomRank: 2)
!2475 = !DILocation(line: 1050, column: 17, scope: !2281, atomGroup: 46, atomRank: 1)
!2476 = !DILocation(line: 1051, column: 14, scope: !2477)
!2477 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1051, column: 9)
!2478 = !DILocation(line: 1051, column: 21, scope: !2477, atomGroup: 47, atomRank: 2)
!2479 = !DILocation(line: 1051, column: 21, scope: !2477, atomGroup: 47, atomRank: 1)
!2480 = !DILocation(line: 1052, column: 20, scope: !2481, atomGroup: 48, atomRank: 2)
!2481 = distinct !DILexicalBlock(scope: !2477, file: !245, line: 1051, column: 26)
!2482 = !DILocation(line: 1052, column: 20, scope: !2481, atomGroup: 48, atomRank: 1)
!2483 = !DILocation(line: 1053, column: 13, scope: !2484)
!2484 = distinct !DILexicalBlock(scope: !2481, file: !245, line: 1053, column: 13)
!2485 = !DILocation(line: 1053, column: 13, scope: !2484, atomGroup: 49, atomRank: 2)
!2486 = !DILocation(line: 1053, column: 13, scope: !2484, atomGroup: 49, atomRank: 1)
!2487 = !DILocation(line: 1054, column: 25, scope: !2488, atomGroup: 50, atomRank: 1)
!2488 = distinct !DILexicalBlock(scope: !2484, file: !245, line: 1053, column: 34)
!2489 = !DILocation(line: 1055, column: 9, scope: !2488)
!2490 = !DILocation(line: 1057, column: 14, scope: !2491)
!2491 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1057, column: 9)
!2492 = !DILocation(line: 1057, column: 21, scope: !2491, atomGroup: 51, atomRank: 2)
!2493 = !DILocation(line: 1057, column: 21, scope: !2491, atomGroup: 51, atomRank: 1)
!2494 = !DILocation(line: 1058, column: 20, scope: !2495, atomGroup: 52, atomRank: 2)
!2495 = distinct !DILexicalBlock(scope: !2491, file: !245, line: 1057, column: 26)
!2496 = !DILocation(line: 1058, column: 20, scope: !2495, atomGroup: 52, atomRank: 1)
!2497 = !DILocation(line: 1059, column: 9, scope: !2495)
!2498 = !DILocation(line: 1060, column: 5, scope: !2495)
!2499 = !DILocation(line: 1061, column: 14, scope: !2500)
!2500 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1061, column: 9)
!2501 = !DILocation(line: 1061, column: 21, scope: !2500, atomGroup: 53, atomRank: 2)
!2502 = !DILocation(line: 1061, column: 21, scope: !2500, atomGroup: 53, atomRank: 1)
!2503 = !DILocation(line: 1062, column: 22, scope: !2504)
!2504 = distinct !DILexicalBlock(scope: !2505, file: !245, line: 1062, column: 13)
!2505 = distinct !DILexicalBlock(scope: !2500, file: !245, line: 1061, column: 26)
!2506 = !DILocation(line: 1062, column: 22, scope: !2504, atomGroup: 54, atomRank: 2)
!2507 = !DILocation(line: 1062, column: 13, scope: !2504, atomGroup: 54, atomRank: 1)
!2508 = !DILocation(line: 1063, column: 24, scope: !2509, atomGroup: 55, atomRank: 2)
!2509 = distinct !DILexicalBlock(scope: !2504, file: !245, line: 1062, column: 28)
!2510 = !DILocation(line: 1063, column: 24, scope: !2509, atomGroup: 55, atomRank: 1)
!2511 = !DILocation(line: 1064, column: 9, scope: !2509)
!2512 = !DILocation(line: 1066, column: 14, scope: !2513)
!2513 = distinct !DILexicalBlock(scope: !2500, file: !245, line: 1065, column: 12)
!2514 = !DILocation(line: 1066, column: 21, scope: !2513, atomGroup: 56, atomRank: 1)
!2515 = !DILocation(line: 1068, column: 40, scope: !2516)
!2516 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1068, column: 9)
!2517 = !DILocation(line: 1068, column: 10, scope: !2516)
!2518 = !DILocation(line: 1068, column: 10, scope: !2516, atomGroup: 57, atomRank: 2)
!2519 = !DILocation(line: 1068, column: 9, scope: !2516, atomGroup: 57, atomRank: 1)
!2520 = !DILocation(line: 1069, column: 18, scope: !2521)
!2521 = distinct !DILexicalBlock(scope: !2522, file: !245, line: 1069, column: 13)
!2522 = distinct !DILexicalBlock(scope: !2516, file: !245, line: 1068, column: 48)
!2523 = !DILocation(line: 1069, column: 25, scope: !2521, atomGroup: 58, atomRank: 2)
!2524 = !DILocation(line: 1069, column: 25, scope: !2521, atomGroup: 58, atomRank: 1)
!2525 = !DILocation(line: 1070, column: 24, scope: !2526, atomGroup: 59, atomRank: 2)
!2526 = distinct !DILexicalBlock(scope: !2521, file: !245, line: 1069, column: 30)
!2527 = !DILocation(line: 1070, column: 24, scope: !2526, atomGroup: 59, atomRank: 1)
!2528 = !DILocation(line: 1071, column: 9, scope: !2526)
!2529 = !DILocation(line: 1073, column: 14, scope: !2530)
!2530 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1073, column: 9)
!2531 = !DILocation(line: 1073, column: 21, scope: !2530, atomGroup: 60, atomRank: 2)
!2532 = !DILocation(line: 1073, column: 21, scope: !2530, atomGroup: 60, atomRank: 1)
!2533 = !DILocation(line: 1074, column: 20, scope: !2534, atomGroup: 61, atomRank: 2)
!2534 = distinct !DILexicalBlock(scope: !2530, file: !245, line: 1073, column: 26)
!2535 = !DILocation(line: 1074, column: 20, scope: !2534, atomGroup: 61, atomRank: 1)
!2536 = !DILocation(line: 1075, column: 14, scope: !2537)
!2537 = distinct !DILexicalBlock(scope: !2534, file: !245, line: 1075, column: 13)
!2538 = !DILocation(line: 1075, column: 14, scope: !2537, atomGroup: 62, atomRank: 2)
!2539 = !DILocation(line: 1075, column: 13, scope: !2537, atomGroup: 62, atomRank: 1)
!2540 = !DILocation(line: 1076, column: 25, scope: !2541, atomGroup: 63, atomRank: 1)
!2541 = distinct !DILexicalBlock(scope: !2537, file: !245, line: 1075, column: 43)
!2542 = !DILocation(line: 1077, column: 9, scope: !2541)
!2543 = !DILocation(line: 1079, column: 12, scope: !2281, atomGroup: 64, atomRank: 3)
!2544 = !DILocation(line: 1079, column: 12, scope: !2281, atomGroup: 64, atomRank: 2)
!2545 = !DILocation(line: 0, scope: !316, inlinedAt: !2546)
!2546 = distinct !DILocation(line: 1080, column: 13, scope: !2281)
!2547 = !DILocation(line: 190, column: 17, scope: !316, inlinedAt: !2546)
!2548 = !DILocation(line: 190, column: 21, scope: !316, inlinedAt: !2546, atomGroup: 1, atomRank: 2)
!2549 = !DILocation(line: 0, scope: !2550)
!2550 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1080, column: 38)
!2551 = !DILocation(line: 1080, column: 5, scope: !2281, atomGroup: 65, atomRank: 1)
!2552 = !DILocation(line: 1086, column: 46, scope: !2550)
!2553 = !DILocation(line: 1086, column: 27, scope: !2550, atomGroup: 66, atomRank: 2)
!2554 = !DILocation(line: 1087, column: 13, scope: !2550, atomGroup: 67, atomRank: 1)
!2555 = !DILocation(line: 1092, column: 18, scope: !2556)
!2556 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1092, column: 9)
!2557 = !DILocation(line: 1092, column: 18, scope: !2556, atomGroup: 70, atomRank: 2)
!2558 = !DILocation(line: 1092, column: 9, scope: !2556, atomGroup: 70, atomRank: 1)
!2559 = !DILocation(line: 1093, column: 9, scope: !2560)
!2560 = distinct !DILexicalBlock(scope: !2556, file: !245, line: 1092, column: 28)
!2561 = !DILocation(line: 1094, column: 9, scope: !2560)
!2562 = !DILocation(line: 1095, column: 5, scope: !2560)
!2563 = !DILocation(line: 1097, column: 35, scope: !2564)
!2564 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1097, column: 9)
!2565 = !DILocation(line: 1097, column: 9, scope: !2564)
!2566 = !DILocation(line: 1097, column: 9, scope: !2564, atomGroup: 71, atomRank: 2)
!2567 = !DILocation(line: 1097, column: 43, scope: !2564, atomGroup: 71, atomRank: 1)
!2568 = !DILocation(line: 1097, column: 46, scope: !2564)
!2569 = !DILocation(line: 1097, column: 63, scope: !2564, atomGroup: 72, atomRank: 2)
!2570 = !DILocation(line: 1097, column: 68, scope: !2564, atomGroup: 72, atomRank: 1)
!2571 = !DILocation(line: 1097, column: 72, scope: !2564)
!2572 = !DILocation(line: 1097, column: 72, scope: !2564, atomGroup: 73, atomRank: 2)
!2573 = !DILocation(line: 1097, column: 101, scope: !2564, atomGroup: 73, atomRank: 1)
!2574 = !DILocation(line: 1098, column: 9, scope: !2564)
!2575 = !DILocation(line: 1098, column: 35, scope: !2564, atomGroup: 74, atomRank: 2)
!2576 = !DILocation(line: 1097, column: 101, scope: !2564, atomGroup: 74, atomRank: 1)
!2577 = !DILocation(line: 1099, column: 13, scope: !2578)
!2578 = distinct !DILexicalBlock(scope: !2579, file: !245, line: 1099, column: 13)
!2579 = distinct !DILexicalBlock(scope: !2564, file: !245, line: 1098, column: 41)
!2580 = !DILocation(line: 1099, column: 13, scope: !2578, atomGroup: 75, atomRank: 2)
!2581 = !DILocation(line: 1099, column: 13, scope: !2578, atomGroup: 75, atomRank: 1)
!2582 = !DILocation(line: 1100, column: 13, scope: !2583)
!2583 = distinct !DILexicalBlock(scope: !2578, file: !245, line: 1099, column: 49)
!2584 = !DILocation(line: 1101, column: 13, scope: !2583)
!2585 = !DILocation(line: 1102, column: 9, scope: !2583)
!2586 = !DILocation(line: 1103, column: 13, scope: !2587)
!2587 = distinct !DILexicalBlock(scope: !2579, file: !245, line: 1103, column: 13)
!2588 = !DILocation(line: 1103, column: 13, scope: !2587, atomGroup: 76, atomRank: 2)
!2589 = !DILocation(line: 1103, column: 13, scope: !2587, atomGroup: 76, atomRank: 1)
!2590 = !DILocation(line: 1104, column: 13, scope: !2591)
!2591 = distinct !DILexicalBlock(scope: !2587, file: !245, line: 1103, column: 49)
!2592 = !DILocation(line: 1105, column: 13, scope: !2591)
!2593 = !DILocation(line: 1106, column: 9, scope: !2591)
!2594 = !DILocation(line: 0, scope: !316, inlinedAt: !2595)
!2595 = distinct !DILocation(line: 1108, column: 13, scope: !2281)
!2596 = !DILocation(line: 190, column: 21, scope: !316, inlinedAt: !2595, atomGroup: 1, atomRank: 2)
!2597 = !DILocation(line: 1108, column: 5, scope: !2281, atomGroup: 77, atomRank: 1)
!2598 = !DILocation(line: 1113, column: 17, scope: !2599)
!2599 = distinct !DILexicalBlock(scope: !2600, file: !245, line: 1113, column: 17)
!2600 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1108, column: 38)
!2601 = !DILocation(line: 1113, column: 17, scope: !2599, atomGroup: 78, atomRank: 2)
!2602 = !DILocation(line: 1113, column: 17, scope: !2599, atomGroup: 78, atomRank: 1)
!2603 = !DILocation(line: 1114, column: 22, scope: !2604)
!2604 = distinct !DILexicalBlock(scope: !2599, file: !245, line: 1113, column: 43)
!2605 = !DILocation(line: 1114, column: 28, scope: !2604)
!2606 = !DILocation(line: 1114, column: 28, scope: !2604, atomGroup: 79, atomRank: 2)
!2607 = !DILocation(line: 1114, column: 28, scope: !2604, atomGroup: 79, atomRank: 1)
!2608 = !DILocation(line: 1115, column: 13, scope: !2604)
!2609 = !DILocation(line: 1122, column: 18, scope: !2600)
!2610 = !DILocation(line: 1122, column: 25, scope: !2600, atomGroup: 82, atomRank: 1)
!2611 = !DILocation(line: 1123, column: 13, scope: !2600, atomGroup: 83, atomRank: 1)
!2612 = !DILocation(line: 1125, column: 12, scope: !2281, atomGroup: 84, atomRank: 2)
!2613 = !DILocation(line: 1126, column: 14, scope: !2315, atomGroup: 85, atomRank: 2)
!2614 = !DILocation(line: 1126, column: 14, scope: !2315, atomGroup: 85, atomRank: 1)
!2615 = !DILocation(line: 1127, column: 13, scope: !2313)
!2616 = !DILocation(line: 1127, column: 35, scope: !2313, atomGroup: 86, atomRank: 2)
!2617 = !DILocation(line: 0, scope: !2313)
!2618 = !DILocation(line: 190, column: 21, scope: !316, inlinedAt: !2619, atomGroup: 1, atomRank: 2)
!2619 = distinct !DILocation(line: 1133, column: 32, scope: !2620)
!2620 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1133, column: 9)
!2621 = !DILocation(line: 0, scope: !316, inlinedAt: !2619)
!2622 = !DILocation(line: 0, scope: !361, inlinedAt: !2623)
!2623 = distinct !DILocation(line: 1133, column: 10, scope: !2620)
!2624 = !DILocation(line: 220, column: 27, scope: !368, inlinedAt: !2623, atomGroup: 1, atomRank: 1)
!2625 = !DILocation(line: 1133, column: 9, scope: !2620, atomGroup: 91, atomRank: 1)
!2626 = !DILocation(line: 1135, column: 14, scope: !2627)
!2627 = distinct !DILexicalBlock(scope: !2628, file: !245, line: 1135, column: 13)
!2628 = distinct !DILexicalBlock(scope: !2620, file: !245, line: 1133, column: 58)
!2629 = !DILocation(line: 1135, column: 14, scope: !2627, atomGroup: 93, atomRank: 2)
!2630 = !DILocation(line: 1135, column: 13, scope: !2627, atomGroup: 93, atomRank: 1)
!2631 = !DILocation(line: 1136, column: 17, scope: !2632)
!2632 = distinct !DILexicalBlock(scope: !2633, file: !245, line: 1136, column: 17)
!2633 = distinct !DILexicalBlock(scope: !2627, file: !245, line: 1135, column: 45)
!2634 = !DILocation(line: 1136, column: 17, scope: !2632, atomGroup: 94, atomRank: 2)
!2635 = !DILocation(line: 1136, column: 17, scope: !2632, atomGroup: 94, atomRank: 1)
!2636 = !DILocation(line: 1138, column: 24, scope: !2637)
!2637 = distinct !DILexicalBlock(scope: !2632, file: !245, line: 1138, column: 24)
!2638 = !DILocation(line: 1138, column: 24, scope: !2637, atomGroup: 96, atomRank: 2)
!2639 = !DILocation(line: 1138, column: 24, scope: !2637, atomGroup: 96, atomRank: 1)
!2640 = !DILocation(line: 1140, column: 24, scope: !2641)
!2641 = distinct !DILexicalBlock(scope: !2637, file: !245, line: 1140, column: 24)
!2642 = !DILocation(line: 1140, column: 24, scope: !2641, atomGroup: 98, atomRank: 2)
!2643 = !DILocation(line: 1140, column: 24, scope: !2641, atomGroup: 98, atomRank: 1)
!2644 = !DILocation(line: 0, scope: !2628)
!2645 = !DILocation(line: 1144, column: 14, scope: !2628)
!2646 = !DILocation(line: 1144, column: 22, scope: !2628, atomGroup: 100, atomRank: 1)
!2647 = !DILocation(line: 1145, column: 5, scope: !2628)
!2648 = !DILocation(line: 1146, column: 9, scope: !2649)
!2649 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1146, column: 9)
!2650 = !DILocation(line: 1146, column: 9, scope: !2649, atomGroup: 101, atomRank: 2)
!2651 = !DILocation(line: 1146, column: 34, scope: !2649, atomGroup: 101, atomRank: 1)
!2652 = !DILocation(line: 1146, column: 37, scope: !2649)
!2653 = !DILocation(line: 1146, column: 37, scope: !2649, atomGroup: 102, atomRank: 2)
!2654 = !DILocation(line: 1146, column: 34, scope: !2649, atomGroup: 102, atomRank: 1)
!2655 = !DILocation(line: 1147, column: 9, scope: !2656)
!2656 = distinct !DILexicalBlock(scope: !2649, file: !245, line: 1146, column: 70)
!2657 = !DILocation(line: 1148, column: 5, scope: !2656)
!2658 = !DILocation(line: 1149, column: 26, scope: !2659)
!2659 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1149, column: 9)
!2660 = !DILocation(line: 1149, column: 9, scope: !2659)
!2661 = !DILocation(line: 1149, column: 46, scope: !2659)
!2662 = !DILocation(line: 1149, column: 46, scope: !2659, atomGroup: 103, atomRank: 2)
!2663 = !DILocation(line: 1149, column: 46, scope: !2659, atomGroup: 103, atomRank: 1)
!2664 = !DILocation(line: 1150, column: 13, scope: !2665)
!2665 = distinct !DILexicalBlock(scope: !2666, file: !245, line: 1150, column: 13)
!2666 = distinct !DILexicalBlock(scope: !2659, file: !245, line: 1149, column: 55)
!2667 = !DILocation(line: 1150, column: 13, scope: !2665, atomGroup: 104, atomRank: 2)
!2668 = !DILocation(line: 1150, column: 13, scope: !2665, atomGroup: 104, atomRank: 1)
!2669 = !DILocation(line: 1151, column: 13, scope: !2670)
!2670 = distinct !DILexicalBlock(scope: !2665, file: !245, line: 1150, column: 46)
!2671 = !DILocation(line: 1152, column: 9, scope: !2670)
!2672 = !DILocation(line: 1153, column: 13, scope: !2673)
!2673 = distinct !DILexicalBlock(scope: !2666, file: !245, line: 1153, column: 13)
!2674 = !DILocation(line: 1153, column: 44, scope: !2673)
!2675 = !DILocation(line: 1153, column: 50, scope: !2673, atomGroup: 105, atomRank: 2)
!2676 = !DILocation(line: 1153, column: 50, scope: !2673, atomGroup: 105, atomRank: 1)
!2677 = !DILocation(line: 1155, column: 39, scope: !2678)
!2678 = distinct !DILexicalBlock(scope: !2673, file: !245, line: 1155, column: 20)
!2679 = !DILocation(line: 1155, column: 22, scope: !2678)
!2680 = !DILocation(line: 1155, column: 63, scope: !2678)
!2681 = !DILocation(line: 1155, column: 63, scope: !2678, atomGroup: 107, atomRank: 2)
!2682 = !DILocation(line: 1155, column: 20, scope: !2678, atomGroup: 107, atomRank: 1)
!2683 = !DILocation(line: 0, scope: !2659)
!2684 = !DILocation(line: 1161, column: 9, scope: !2685)
!2685 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1161, column: 9)
!2686 = !DILocation(line: 1161, column: 9, scope: !2685, atomGroup: 110, atomRank: 2)
!2687 = !DILocation(line: 1161, column: 29, scope: !2685, atomGroup: 110, atomRank: 1)
!2688 = !DILocation(line: 1161, column: 38, scope: !2685)
!2689 = !DILocation(line: 1161, column: 44, scope: !2685)
!2690 = !DILocation(line: 1161, column: 44, scope: !2685, atomGroup: 111, atomRank: 2)
!2691 = !DILocation(line: 1161, column: 29, scope: !2685, atomGroup: 111, atomRank: 1)
!2692 = !DILocation(line: 1162, column: 9, scope: !2693)
!2693 = distinct !DILexicalBlock(scope: !2685, file: !245, line: 1161, column: 56)
!2694 = !DILocation(line: 1163, column: 5, scope: !2693)
!2695 = !DILocation(line: 1164, column: 9, scope: !2696)
!2696 = distinct !DILexicalBlock(scope: !2281, file: !245, line: 1164, column: 9)
!2697 = !DILocation(line: 1164, column: 26, scope: !2696, atomGroup: 112, atomRank: 2)
!2698 = !DILocation(line: 1164, column: 31, scope: !2696, atomGroup: 112, atomRank: 1)
!2699 = !DILocation(line: 1164, column: 39, scope: !2696)
!2700 = !DILocation(line: 1164, column: 47, scope: !2696, atomGroup: 113, atomRank: 2)
!2701 = !DILocation(line: 1164, column: 31, scope: !2696, atomGroup: 113, atomRank: 1)
!2702 = !DILocation(line: 1165, column: 21, scope: !2703, atomGroup: 114, atomRank: 2)
!2703 = distinct !DILexicalBlock(scope: !2696, file: !245, line: 1164, column: 52)
!2704 = !DILocation(line: 1165, column: 21, scope: !2703, atomGroup: 114, atomRank: 1)
!2705 = !DILocation(line: 1166, column: 9, scope: !2703)
!2706 = !DILocation(line: 1167, column: 5, scope: !2703)
!2707 = !DILocation(line: 1168, column: 10, scope: !2281)
!2708 = !DILocation(line: 1168, column: 21, scope: !2281)
!2709 = !DILocation(line: 1168, column: 21, scope: !2281, atomGroup: 115, atomRank: 2)
!2710 = !DILocation(line: 1168, column: 21, scope: !2281, atomGroup: 115, atomRank: 1)
!2711 = !DILocation(line: 1169, column: 1, scope: !2281)
!2712 = !DILocation(line: 1169, column: 1, scope: !2281, atomGroup: 116, atomRank: 1)
!2713 = !DISubprogram(name: "BtlMove_ApplyImpulse", scope: !245, file: !245, line: 117, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2714 = !DISubprogram(name: "BtlMove_UpdateHoverOffset", scope: !245, file: !245, line: 118, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2715 = !DISubprogram(name: "BtlMove_UpdateDefenseTimers", scope: !245, file: !245, line: 119, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2716 = !DISubprogram(name: "Vec4_Add", scope: !245, file: !245, line: 26, type: !819, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2717 = !DISubprogram(name: "BtlChar_TestPrevFlag", scope: !245, file: !245, line: 107, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2718 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !245, file: !245, line: 100, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2719 = !DISubprogram(name: "BtlChar_SetSmallVibration", scope: !245, file: !245, line: 48, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2720 = !DISubprogram(name: "BtlUtil_Approach", scope: !245, file: !245, line: 35, type: !2721, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2721 = !DISubroutineType(types: !2722)
!2722 = !{!6, !6, !6, !6}
!2723 = !DISubprogram(name: "BtlUtil_MaxF", scope: !245, file: !245, line: 37, type: !2724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2724 = !DISubroutineType(types: !2725)
!2725 = !{!34, !34, !34}
!2726 = !DISubprogram(name: "BtlMember_CountAlive", scope: !245, file: !245, line: 86, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2727 = !DISubprogram(name: "BtlMember_PrevSwitchTarget", scope: !245, file: !245, line: 89, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2728 = !DISubprogram(name: "BtlMember_NextSwitchTarget", scope: !245, file: !245, line: 88, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2729 = !DISubprogram(name: "BtlOpp_GetParamByte2", scope: !245, file: !245, line: 110, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2730 = !DISubprogram(name: "BtlParam_GetUnk2", scope: !245, file: !245, line: 133, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2731 = !DISubprogram(name: "BtlAnim_GetObjRate", scope: !245, file: !245, line: 74, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2732 = !DISubprogram(name: "BtlAnim_SetObjRate", scope: !245, file: !245, line: 68, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2733 = !DISubprogram(name: "BtlInput_IsHeld", scope: !245, file: !245, line: 54, type: !1314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2734 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !245, file: !245, line: 85, type: !2735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2735 = !DISubroutineType(types: !2736)
!2736 = !{!929, !248}
!2737 = !DISubprogram(name: "BtlAnim_GetPrevId", scope: !245, file: !245, line: 70, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2738 = distinct !DISubprogram(name: "BtlAct_Update", scope: !245, file: !245, line: 1178, type: !291, scopeLine: 1178, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2739, keyInstructions: true)
!2739 = !{!2740, !2741, !2742, !2745, !2748}
!2740 = !DILocalVariable(name: "chr", arg: 1, scope: !2738, file: !245, line: 1178, type: !248)
!2741 = !DILocalVariable(name: "act", scope: !2738, file: !245, line: 1179, type: !1479)
!2742 = !DILocalVariable(name: "tbl", scope: !2738, file: !245, line: 1180, type: !2743)
!2743 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2744, size: 32)
!2744 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActHandler", file: !13, line: 29, baseType: !8)
!2745 = !DILocalVariable(name: "__r2l45", scope: !2746, file: !245, line: 1186, type: !7)
!2746 = distinct !DILexicalBlock(scope: !2747, file: !245, line: 1186, column: 10)
!2747 = distinct !DILexicalBlock(scope: !2738, file: !245, line: 1186, column: 9)
!2748 = !DILocalVariable(name: "__r2l46", scope: !2746, file: !245, line: 1186, type: !6)
!2749 = !DILocation(line: 0, scope: !2738)
!2750 = !DILocation(line: 1179, column: 46, scope: !2738, atomGroup: 1, atomRank: 3)
!2751 = !DILocation(line: 1179, column: 40, scope: !2738, atomGroup: 1, atomRank: 2)
!2752 = !DILocation(line: 1182, column: 5, scope: !2738)
!2753 = !DILocation(line: 1186, column: 58, scope: !2746)
!2754 = !DILocation(line: 1186, column: 35, scope: !2746, atomGroup: 3, atomRank: 2)
!2755 = !DILocation(line: 0, scope: !2746)
!2756 = !DILocation(line: 1186, column: 96, scope: !2746, atomGroup: 4, atomRank: 2)
!2757 = !DILocation(line: 1186, column: 105, scope: !2746)
!2758 = !DILocation(line: 1186, column: 9, scope: !2747, atomGroup: 5, atomRank: 2)
!2759 = !DILocation(line: 1186, column: 153, scope: !2747, atomGroup: 5, atomRank: 1)
!2760 = !DILocation(line: 1187, column: 35, scope: !2747)
!2761 = !DILocation(line: 1187, column: 9, scope: !2747)
!2762 = !DILocation(line: 1187, column: 9, scope: !2747, atomGroup: 6, atomRank: 2)
!2763 = !DILocation(line: 1186, column: 153, scope: !2747, atomGroup: 6, atomRank: 1)
!2764 = !DILocation(line: 0, scope: !290, inlinedAt: !2765)
!2765 = distinct !DILocation(line: 1188, column: 9, scope: !2766)
!2766 = distinct !DILexicalBlock(scope: !2747, file: !245, line: 1187, column: 44)
!2767 = !DILocation(line: 179, column: 27, scope: !298, inlinedAt: !2765, atomGroup: 4, atomRank: 1)
!2768 = !DILocation(line: 179, column: 9, scope: !298, inlinedAt: !2765)
!2769 = !DILocation(line: 179, column: 27, scope: !298, inlinedAt: !2765, atomGroup: 121, atomRank: 1)
!2770 = !DILocation(line: 179, column: 27, scope: !298, inlinedAt: !2765, atomGroup: 125, atomRank: 1)
!2771 = !DILocation(line: 179, column: 27, scope: !298, inlinedAt: !2765, atomGroup: 129, atomRank: 1)
!2772 = !DILocation(line: 0, scope: !244, inlinedAt: !2773)
!2773 = distinct !DILocation(line: 1189, column: 9, scope: !2766)
!2774 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !2773)
!2775 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !2773, atomGroup: 2, atomRank: 1)
!2776 = !DILocation(line: 1190, column: 5, scope: !2766)
!2777 = !DILocation(line: 1192, column: 18, scope: !2778)
!2778 = distinct !DILexicalBlock(scope: !2747, file: !245, line: 1192, column: 9)
!2779 = !DILocation(line: 1192, column: 9, scope: !2778)
!2780 = !DILocation(line: 1192, column: 27, scope: !2778, atomGroup: 7, atomRank: 2)
!2781 = !DILocation(line: 1192, column: 27, scope: !2778, atomGroup: 7, atomRank: 1)
!2782 = !DILocation(line: 1193, column: 9, scope: !2783)
!2783 = distinct !DILexicalBlock(scope: !2778, file: !245, line: 1192, column: 33)
!2784 = !DILocation(line: 1194, column: 5, scope: !2783)
!2785 = !DILocation(line: 1195, column: 5, scope: !2738)
!2786 = !DILocation(line: 1196, column: 14, scope: !2787)
!2787 = distinct !DILexicalBlock(scope: !2738, file: !245, line: 1196, column: 9)
!2788 = !DILocation(line: 1196, column: 22, scope: !2787, atomGroup: 8, atomRank: 2)
!2789 = !DILocation(line: 1196, column: 22, scope: !2787, atomGroup: 8, atomRank: 1)
!2790 = !DILocation(line: 1197, column: 22, scope: !2791)
!2791 = distinct !DILexicalBlock(scope: !2792, file: !245, line: 1197, column: 13)
!2792 = distinct !DILexicalBlock(scope: !2787, file: !245, line: 1196, column: 29)
!2793 = !DILocation(line: 1197, column: 13, scope: !2791)
!2794 = !DILocation(line: 1197, column: 31, scope: !2791, atomGroup: 9, atomRank: 2)
!2795 = !DILocation(line: 1197, column: 31, scope: !2791, atomGroup: 9, atomRank: 1)
!2796 = !DILocation(line: 1198, column: 13, scope: !2797)
!2797 = distinct !DILexicalBlock(scope: !2791, file: !245, line: 1197, column: 37)
!2798 = !DILocation(line: 1199, column: 9, scope: !2797)
!2799 = !DILocation(line: 1201, column: 41, scope: !2792)
!2800 = !DILocation(line: 1201, column: 9, scope: !2792)
!2801 = !DILocation(line: 1203, column: 9, scope: !2792)
!2802 = !DILocation(line: 1204, column: 29, scope: !2792, atomGroup: 10, atomRank: 2)
!2803 = !DILocation(line: 1204, column: 22, scope: !2792, atomGroup: 10, atomRank: 1)
!2804 = !DILocation(line: 1205, column: 22, scope: !2792, atomGroup: 11, atomRank: 1)
!2805 = !DILocation(line: 1206, column: 21, scope: !2792)
!2806 = !DILocation(line: 1206, column: 9, scope: !2792)
!2807 = !DILocation(line: 1207, column: 14, scope: !2792)
!2808 = !DILocation(line: 1207, column: 26, scope: !2792, atomGroup: 12, atomRank: 1)
!2809 = !DILocation(line: 1208, column: 14, scope: !2792)
!2810 = !DILocation(line: 1208, column: 21, scope: !2792, atomGroup: 13, atomRank: 1)
!2811 = !DILocation(line: 1209, column: 14, scope: !2792)
!2812 = !DILocation(line: 1209, column: 21, scope: !2792, atomGroup: 14, atomRank: 1)
!2813 = !DILocation(line: 1210, column: 14, scope: !2792)
!2814 = !DILocation(line: 1210, column: 21, scope: !2792, atomGroup: 15, atomRank: 1)
!2815 = !DILocation(line: 1211, column: 14, scope: !2792)
!2816 = !DILocation(line: 1211, column: 21, scope: !2792, atomGroup: 16, atomRank: 1)
!2817 = !DILocation(line: 1212, column: 14, scope: !2818)
!2818 = distinct !DILexicalBlock(scope: !2792, file: !245, line: 1212, column: 13)
!2819 = !DILocation(line: 1212, column: 14, scope: !2818, atomGroup: 17, atomRank: 2)
!2820 = !DILocation(line: 1212, column: 13, scope: !2818, atomGroup: 17, atomRank: 1)
!2821 = !DILocation(line: 1213, column: 13, scope: !2822)
!2822 = distinct !DILexicalBlock(scope: !2818, file: !245, line: 1212, column: 43)
!2823 = !DILocation(line: 1214, column: 9, scope: !2822)
!2824 = !DILocation(line: 0, scope: !344, inlinedAt: !2825)
!2825 = distinct !DILocation(line: 1215, column: 9, scope: !2792)
!2826 = !DILocation(line: 213, column: 29, scope: !350, inlinedAt: !2825)
!2827 = !DILocation(line: 213, column: 29, scope: !350, inlinedAt: !2825, atomGroup: 4, atomRank: 2)
!2828 = !DILocation(line: 213, column: 27, scope: !350, inlinedAt: !2825, atomGroup: 4, atomRank: 1)
!2829 = !DILocation(line: 213, column: 29, scope: !350, inlinedAt: !2825, atomGroup: 135, atomRank: 2)
!2830 = !DILocation(line: 213, column: 27, scope: !350, inlinedAt: !2825, atomGroup: 135, atomRank: 1)
!2831 = !DILocation(line: 213, column: 29, scope: !350, inlinedAt: !2825, atomGroup: 138, atomRank: 2)
!2832 = !DILocation(line: 213, column: 27, scope: !350, inlinedAt: !2825, atomGroup: 138, atomRank: 1)
!2833 = !DILocation(line: 215, column: 23, scope: !344, inlinedAt: !2825, atomGroup: 7, atomRank: 1)
!2834 = !DILocation(line: 1216, column: 9, scope: !2792)
!2835 = !DILocation(line: 1217, column: 9, scope: !2792)
!2836 = !DILocation(line: 1218, column: 9, scope: !2792)
!2837 = !DILocation(line: 1219, column: 14, scope: !2792)
!2838 = !DILocation(line: 1219, column: 21, scope: !2792, atomGroup: 18, atomRank: 1)
!2839 = !DILocation(line: 1220, column: 9, scope: !2792)
!2840 = !DILocation(line: 0, scope: !1460, inlinedAt: !2841)
!2841 = distinct !DILocation(line: 1221, column: 9, scope: !2792)
!2842 = !DILocation(line: 674, column: 9, scope: !1465, inlinedAt: !2841)
!2843 = !DILocation(line: 674, column: 9, scope: !1465, inlinedAt: !2841, atomGroup: 1, atomRank: 2)
!2844 = !DILocation(line: 674, column: 9, scope: !1465, inlinedAt: !2841, atomGroup: 1, atomRank: 1)
!2845 = !DILocation(line: 675, column: 38, scope: !1469, inlinedAt: !2841)
!2846 = !DILocation(line: 675, column: 51, scope: !1469, inlinedAt: !2841)
!2847 = !DILocation(line: 675, column: 9, scope: !1469, inlinedAt: !2841)
!2848 = !DILocation(line: 676, column: 5, scope: !1469, inlinedAt: !2841)
!2849 = !DILocation(line: 1222, column: 22, scope: !2850)
!2850 = distinct !DILexicalBlock(scope: !2792, file: !245, line: 1222, column: 13)
!2851 = !DILocation(line: 1222, column: 13, scope: !2850)
!2852 = !DILocation(line: 1222, column: 31, scope: !2850, atomGroup: 19, atomRank: 2)
!2853 = !DILocation(line: 1222, column: 31, scope: !2850, atomGroup: 19, atomRank: 1)
!2854 = !DILocation(line: 1223, column: 13, scope: !2855)
!2855 = distinct !DILexicalBlock(scope: !2850, file: !245, line: 1222, column: 37)
!2856 = !DILocation(line: 1224, column: 9, scope: !2855)
!2857 = !DILocation(line: 1226, column: 9, scope: !2858)
!2858 = distinct !DILexicalBlock(scope: !2787, file: !245, line: 1225, column: 12)
!2859 = !DILocation(line: 1227, column: 9, scope: !2858)
!2860 = !DILocation(line: 1228, column: 9, scope: !2858)
!2861 = !DILocation(line: 1229, column: 9, scope: !2858)
!2862 = !DILocation(line: 1231, column: 5, scope: !2738)
!2863 = !DILocation(line: 1232, column: 10, scope: !2738)
!2864 = !DILocation(line: 1232, column: 21, scope: !2738, atomGroup: 20, atomRank: 1)
!2865 = !DILocation(line: 1233, column: 30, scope: !2866)
!2866 = distinct !DILexicalBlock(scope: !2738, file: !245, line: 1233, column: 9)
!2867 = !DILocation(line: 1233, column: 9, scope: !2866)
!2868 = !DILocation(line: 1233, column: 39, scope: !2866, atomGroup: 21, atomRank: 2)
!2869 = !DILocation(line: 1233, column: 39, scope: !2866, atomGroup: 21, atomRank: 1)
!2870 = !DILocation(line: 1234, column: 9, scope: !2871)
!2871 = distinct !DILexicalBlock(scope: !2866, file: !245, line: 1233, column: 45)
!2872 = !DILocation(line: 1235, column: 5, scope: !2871)
!2873 = !DILocation(line: 1236, column: 5, scope: !2738)
!2874 = !DILocation(line: 1237, column: 5, scope: !2738)
!2875 = !DILocation(line: 1238, column: 1, scope: !2738, atomGroup: 22, atomRank: 1)
!2876 = !DISubprogram(name: "BtlChar_SetStage", scope: !245, file: !245, line: 105, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2877 = !DISubprogram(name: "Port_FighterObjId", scope: !245, file: !245, line: 1185, type: !2878, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2878 = !DISubroutineType(types: !2879)
!2879 = !{!7, !7}
!2880 = !DISubprogram(name: "Port_Case07ConsumeRelease", scope: !245, file: !245, line: 1184, type: !2881, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2881 = !DISubroutineType(types: !2882)
!2882 = !{!7, !7, !7}
!2883 = !DISubprogram(name: "Port_GrabInterrupted", scope: !2884, file: !2884, line: 7, type: !2878, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2884 = !DIFile(filename: "port/include/mod_grab_interrupt.h", directory: "/tmp/bt3-regresiones-ea69fb99-v2")
!2885 = !DISubprogram(name: "Port_GrabClearInterruption", scope: !2884, file: !2884, line: 8, type: !2886, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2886 = !DISubroutineType(types: !2887)
!2887 = !{null, !7}
!2888 = !DISubprogram(name: "BtlChar_ApplyRootYaw", scope: !245, file: !245, line: 103, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2889 = !DISubprogram(name: "memset", scope: !245, file: !245, line: 19, type: !2890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2890 = !DISubroutineType(types: !2891)
!2891 = !{!943, !943, !6, !3}
!2892 = !DISubprogram(name: "ChrCam_EndCut", scope: !245, file: !245, line: 56, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2893 = !DISubprogram(name: "BtlChar_ClearFlagRange", scope: !245, file: !245, line: 106, type: !2257, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2894 = !DISubprogram(name: "BtlAnim_FlushRequest", scope: !245, file: !245, line: 63, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2895 = !DISubprogram(name: "BtlAnim_FlushRequestKeep", scope: !245, file: !245, line: 64, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2896 = !DISubprogram(name: "BtlAnim_FlushSubToMain", scope: !245, file: !245, line: 65, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2897 = distinct !DISubprogram(name: "BtlAct_Action01", scope: !245, file: !245, line: 1241, type: !371, scopeLine: 1241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2898, keyInstructions: true)
!2898 = !{!2899, !2900, !2901, !2902, !2903, !2904, !2905, !2911, !2912, !2916}
!2899 = !DILocalVariable(name: "chr", arg: 1, scope: !2897, file: !245, line: 1241, type: !248)
!2900 = !DILocalVariable(name: "phase", arg: 2, scope: !2897, file: !245, line: 1241, type: !6)
!2901 = !DILocalVariable(name: "obj", scope: !2897, file: !245, line: 1242, type: !1442)
!2902 = !DILocalVariable(name: "frameA", scope: !2897, file: !245, line: 1243, type: !34)
!2903 = !DILocalVariable(name: "frameB", scope: !2897, file: !245, line: 1244, type: !34)
!2904 = !DILocalVariable(name: "frame", scope: !2897, file: !245, line: 1245, type: !34)
!2905 = !DILocalVariable(name: "__r2l47", scope: !2906, file: !245, line: 1267, type: !6)
!2906 = distinct !DILexicalBlock(scope: !2907, file: !245, line: 1267, column: 14)
!2907 = distinct !DILexicalBlock(scope: !2908, file: !245, line: 1265, column: 88)
!2908 = distinct !DILexicalBlock(scope: !2909, file: !245, line: 1265, column: 13)
!2909 = distinct !DILexicalBlock(scope: !2910, file: !245, line: 1250, column: 21)
!2910 = distinct !DILexicalBlock(scope: !2897, file: !245, line: 1250, column: 9)
!2911 = !DILocalVariable(name: "__r2l48", scope: !2906, file: !245, line: 1267, type: !248)
!2912 = !DILocalVariable(name: "__r2l49", scope: !2913, file: !245, line: 1272, type: !6)
!2913 = distinct !DILexicalBlock(scope: !2914, file: !245, line: 1272, column: 14)
!2914 = distinct !DILexicalBlock(scope: !2915, file: !245, line: 1269, column: 67)
!2915 = distinct !DILexicalBlock(scope: !2909, file: !245, line: 1269, column: 13)
!2916 = !DILocalVariable(name: "__r2l50", scope: !2913, file: !245, line: 1272, type: !248)
!2917 = !DILocation(line: 0, scope: !2897)
!2918 = !DILocation(line: 1247, column: 15, scope: !2919, atomGroup: 1, atomRank: 1)
!2919 = distinct !DILexicalBlock(scope: !2897, file: !245, line: 1247, column: 9)
!2920 = !DILocation(line: 1248, column: 9, scope: !2921)
!2921 = distinct !DILexicalBlock(scope: !2919, file: !245, line: 1247, column: 21)
!2922 = !DILocation(line: 1250, column: 15, scope: !2910, atomGroup: 2, atomRank: 1)
!2923 = !DILocation(line: 1251, column: 17, scope: !2909, atomGroup: 3, atomRank: 2)
!2924 = !DILocation(line: 1251, column: 9, scope: !2909, atomGroup: 3, atomRank: 1)
!2925 = !DILocation(line: 1253, column: 17, scope: !2926)
!2926 = distinct !DILexicalBlock(scope: !2909, file: !245, line: 1251, column: 37)
!2927 = !DILocation(line: 1254, column: 17, scope: !2926, atomGroup: 4, atomRank: 1)
!2928 = !DILocation(line: 1256, column: 17, scope: !2926)
!2929 = !DILocation(line: 1257, column: 17, scope: !2926, atomGroup: 5, atomRank: 1)
!2930 = !DILocation(line: 1259, column: 9, scope: !2909)
!2931 = !DILocation(line: 1260, column: 9, scope: !2909)
!2932 = !DILocation(line: 1261, column: 15, scope: !2909, atomGroup: 6, atomRank: 3)
!2933 = !DILocation(line: 1262, column: 18, scope: !2909, atomGroup: 7, atomRank: 3)
!2934 = !DILocation(line: 1263, column: 18, scope: !2909, atomGroup: 8, atomRank: 3)
!2935 = !DILocation(line: 1263, column: 18, scope: !2909, atomGroup: 8, atomRank: 2)
!2936 = !DILocation(line: 1264, column: 17, scope: !2909, atomGroup: 9, atomRank: 2)
!2937 = !DILocation(line: 1265, column: 20, scope: !2908, atomGroup: 10, atomRank: 2)
!2938 = !DILocation(line: 1265, column: 30, scope: !2908, atomGroup: 10, atomRank: 1)
!2939 = !DILocation(line: 1265, column: 59, scope: !2908, atomGroup: 12, atomRank: 2)
!2940 = !DILocation(line: 1265, column: 68, scope: !2908, atomGroup: 12, atomRank: 1)
!2941 = !DILocation(line: 1266, column: 13, scope: !2907)
!2942 = !DILocation(line: 1267, column: 39, scope: !2906, atomGroup: 14, atomRank: 2)
!2943 = !DILocation(line: 0, scope: !2906)
!2944 = !DILocation(line: 1267, column: 103, scope: !2906)
!2945 = !DILocation(line: 1268, column: 9, scope: !2907)
!2946 = !DILocation(line: 1269, column: 20, scope: !2915, atomGroup: 16, atomRank: 2)
!2947 = !DILocation(line: 1269, column: 30, scope: !2915, atomGroup: 16, atomRank: 1)
!2948 = !DILocation(line: 1269, column: 33, scope: !2915)
!2949 = !DILocation(line: 1269, column: 33, scope: !2915, atomGroup: 17, atomRank: 2)
!2950 = !DILocation(line: 1269, column: 30, scope: !2915, atomGroup: 17, atomRank: 1)
!2951 = !DILocation(line: 1270, column: 13, scope: !2914)
!2952 = !DILocation(line: 1271, column: 13, scope: !2914)
!2953 = !DILocation(line: 1272, column: 39, scope: !2913, atomGroup: 18, atomRank: 2)
!2954 = !DILocation(line: 0, scope: !2913)
!2955 = !DILocation(line: 1272, column: 101, scope: !2913)
!2956 = !DILocation(line: 1273, column: 9, scope: !2914)
!2957 = !DILocation(line: 1276, column: 13, scope: !2958)
!2958 = distinct !DILexicalBlock(scope: !2959, file: !245, line: 1276, column: 13)
!2959 = distinct !DILexicalBlock(scope: !2960, file: !245, line: 1275, column: 21)
!2960 = distinct !DILexicalBlock(scope: !2897, file: !245, line: 1275, column: 9)
!2961 = !DILocation(line: 1276, column: 13, scope: !2958, atomGroup: 21, atomRank: 2)
!2962 = !DILocation(line: 1276, column: 13, scope: !2958, atomGroup: 21, atomRank: 1)
!2963 = !DILocation(line: 0, scope: !244, inlinedAt: !2964)
!2964 = distinct !DILocation(line: 1277, column: 13, scope: !2965)
!2965 = distinct !DILexicalBlock(scope: !2958, file: !245, line: 1276, column: 42)
!2966 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !2964)
!2967 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !2964, atomGroup: 2, atomRank: 1)
!2968 = !DILocation(line: 1278, column: 9, scope: !2965)
!2969 = !DILocation(line: 1280, column: 1, scope: !2897, atomGroup: 22, atomRank: 1)
!2970 = !DISubprogram(name: "BtlAnim_Play", scope: !245, file: !245, line: 62, type: !2971, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2971 = !DISubroutineType(types: !2972)
!2972 = !{null, !248, !6, !34}
!2973 = !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !245, file: !245, line: 76, type: !2974, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2974 = !DISubroutineType(types: !2975)
!2975 = !{!6, !248, !6, !34, !6}
!2976 = !DISubprogram(name: "BtlAnim_AdvanceLoop", scope: !245, file: !245, line: 77, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2977 = !DISubprogram(name: "BtlMove_Step", scope: !245, file: !245, line: 114, type: !2978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2978 = !DISubroutineType(types: !2979)
!2979 = !{null, !248, !6, !6, !6, !34, !34}
!2980 = !DISubprogram(name: "BtlMove_ApplyGravity", scope: !245, file: !245, line: 115, type: !291, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2981 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !245, file: !245, line: 147, type: !2982, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2982 = !DISubroutineType(types: !2983)
!2983 = !{!6, !943, !2984, !6, !6}
!2984 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !2985)
!2985 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!2986 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !245, file: !245, line: 72, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2987 = !DISubprogram(name: "BtlParam_GetChargeLoopSound", scope: !245, file: !245, line: 142, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2988 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !245, file: !245, line: 104, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2989 = !DISubprogram(name: "BtlAnim_PassedFrame", scope: !245, file: !245, line: 78, type: !2990, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2990 = !DISubroutineType(types: !2991)
!2991 = !{!6, !248, !34}
!2992 = !DISubprogram(name: "BtlParam_GetMaxPowerSound", scope: !245, file: !245, line: 143, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2993 = distinct !DISubprogram(name: "BtlAct_Action02", scope: !245, file: !245, line: 1283, type: !371, scopeLine: 1283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2994, keyInstructions: true)
!2994 = !{!2995, !2996, !2997}
!2995 = !DILocalVariable(name: "chr", arg: 1, scope: !2993, file: !245, line: 1283, type: !248)
!2996 = !DILocalVariable(name: "phase", arg: 2, scope: !2993, file: !245, line: 1283, type: !6)
!2997 = !DILocalVariable(name: "obj", scope: !2993, file: !245, line: 1284, type: !2285)
!2998 = !DILocation(line: 0, scope: !2993)
!2999 = !DILocation(line: 1286, column: 15, scope: !3000, atomGroup: 1, atomRank: 1)
!3000 = distinct !DILexicalBlock(scope: !2993, file: !245, line: 1286, column: 9)
!3001 = !DILocation(line: 1287, column: 15, scope: !3002, atomGroup: 2, atomRank: 3)
!3002 = distinct !DILexicalBlock(scope: !3000, file: !245, line: 1286, column: 21)
!3003 = !DILocation(line: 1287, column: 15, scope: !3002, atomGroup: 2, atomRank: 2)
!3004 = !DILocation(line: 1288, column: 9, scope: !3002)
!3005 = !DILocation(line: 1289, column: 9, scope: !3002)
!3006 = !DILocation(line: 1290, column: 9, scope: !3002)
!3007 = !DILocation(line: 1291, column: 9, scope: !3002)
!3008 = !DILocation(line: 1291, column: 30, scope: !3002)
!3009 = !DILocation(line: 1291, column: 36, scope: !3002, atomGroup: 3, atomRank: 1)
!3010 = !DILocation(line: 1292, column: 9, scope: !3002)
!3011 = !DILocation(line: 1292, column: 30, scope: !3002)
!3012 = !DILocation(line: 1292, column: 36, scope: !3002, atomGroup: 4, atomRank: 1)
!3013 = !DILocation(line: 1293, column: 14, scope: !3002)
!3014 = !DILocation(line: 1293, column: 21, scope: !3002, atomGroup: 5, atomRank: 1)
!3015 = !DILocation(line: 1294, column: 18, scope: !3016)
!3016 = distinct !DILexicalBlock(scope: !3002, file: !245, line: 1294, column: 13)
!3017 = !DILocation(line: 1294, column: 24, scope: !3016)
!3018 = !DILocation(line: 1294, column: 24, scope: !3016, atomGroup: 6, atomRank: 2)
!3019 = !DILocation(line: 1294, column: 24, scope: !3016, atomGroup: 6, atomRank: 1)
!3020 = !DILocation(line: 1295, column: 13, scope: !3021)
!3021 = distinct !DILexicalBlock(scope: !3016, file: !245, line: 1294, column: 35)
!3022 = !DILocation(line: 1296, column: 9, scope: !3021)
!3023 = !DILocation(line: 1299, column: 17, scope: !3024, atomGroup: 8, atomRank: 2)
!3024 = distinct !DILexicalBlock(scope: !3025, file: !245, line: 1298, column: 21)
!3025 = distinct !DILexicalBlock(scope: !2993, file: !245, line: 1298, column: 9)
!3026 = !DILocation(line: 1299, column: 9, scope: !3024, atomGroup: 8, atomRank: 1)
!3027 = !DILocation(line: 1301, column: 17, scope: !3028)
!3028 = distinct !DILexicalBlock(scope: !3024, file: !245, line: 1299, column: 37)
!3029 = !DILocation(line: 1302, column: 17, scope: !3028, atomGroup: 9, atomRank: 1)
!3030 = !DILocation(line: 1304, column: 17, scope: !3028)
!3031 = !DILocation(line: 1305, column: 17, scope: !3028, atomGroup: 10, atomRank: 1)
!3032 = !DILocation(line: 1307, column: 9, scope: !3024)
!3033 = !DILocation(line: 1308, column: 9, scope: !3024)
!3034 = !DILocation(line: 1309, column: 9, scope: !3024)
!3035 = !DILocation(line: 1310, column: 9, scope: !3024)
!3036 = !DILocation(line: 1311, column: 9, scope: !3024)
!3037 = !DILocation(line: 1312, column: 9, scope: !3024)
!3038 = !DILocation(line: 1313, column: 9, scope: !3024)
!3039 = !DILocation(line: 1314, column: 9, scope: !3024)
!3040 = !DILocation(line: 1315, column: 9, scope: !3024)
!3041 = !DILocation(line: 1316, column: 9, scope: !3024)
!3042 = !DILocation(line: 1317, column: 9, scope: !3024)
!3043 = !DILocation(line: 1318, column: 9, scope: !3024)
!3044 = !DILocation(line: 1319, column: 5, scope: !3024)
!3045 = !DILocation(line: 1320, column: 1, scope: !2993, atomGroup: 11, atomRank: 1)
!3046 = distinct !DISubprogram(name: "BtlAct_Action03", scope: !245, file: !245, line: 1323, type: !371, scopeLine: 1323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3047, keyInstructions: true)
!3047 = !{!3048, !3049}
!3048 = !DILocalVariable(name: "chr", arg: 1, scope: !3046, file: !245, line: 1323, type: !248)
!3049 = !DILocalVariable(name: "phase", arg: 2, scope: !3046, file: !245, line: 1323, type: !6)
!3050 = !DILocation(line: 0, scope: !3046)
!3051 = !DILocation(line: 1324, column: 15, scope: !3052, atomGroup: 1, atomRank: 1)
!3052 = distinct !DILexicalBlock(scope: !3046, file: !245, line: 1324, column: 9)
!3053 = !DILocation(line: 1325, column: 9, scope: !3054)
!3054 = distinct !DILexicalBlock(scope: !3052, file: !245, line: 1324, column: 21)
!3055 = !DILocation(line: 1326, column: 9, scope: !3054)
!3056 = !DILocation(line: 1327, column: 9, scope: !3054)
!3057 = !DILocation(line: 1328, column: 9, scope: !3054)
!3058 = !DILocation(line: 1328, column: 30, scope: !3054)
!3059 = !DILocation(line: 1328, column: 36, scope: !3054, atomGroup: 2, atomRank: 1)
!3060 = !DILocation(line: 1329, column: 9, scope: !3054)
!3061 = !DILocation(line: 1329, column: 30, scope: !3054)
!3062 = !DILocation(line: 1329, column: 36, scope: !3054, atomGroup: 3, atomRank: 1)
!3063 = !DILocation(line: 1330, column: 14, scope: !3054)
!3064 = !DILocation(line: 1330, column: 21, scope: !3054, atomGroup: 4, atomRank: 1)
!3065 = !DILocation(line: 1331, column: 14, scope: !3054)
!3066 = !DILocation(line: 1331, column: 21, scope: !3054, atomGroup: 5, atomRank: 1)
!3067 = !DILocation(line: 1333, column: 15, scope: !3068, atomGroup: 6, atomRank: 1)
!3068 = distinct !DILexicalBlock(scope: !3046, file: !245, line: 1333, column: 9)
!3069 = !DILocation(line: 1334, column: 9, scope: !3070)
!3070 = distinct !DILexicalBlock(scope: !3068, file: !245, line: 1333, column: 21)
!3071 = !DILocation(line: 1335, column: 9, scope: !3070)
!3072 = !DILocation(line: 1336, column: 9, scope: !3070)
!3073 = !DILocation(line: 1337, column: 9, scope: !3070)
!3074 = !DILocation(line: 1338, column: 9, scope: !3070)
!3075 = !DILocation(line: 1339, column: 9, scope: !3070)
!3076 = !DILocation(line: 1340, column: 9, scope: !3070)
!3077 = !DILocation(line: 1341, column: 9, scope: !3070)
!3078 = !DILocation(line: 1342, column: 9, scope: !3070)
!3079 = !DILocation(line: 1343, column: 9, scope: !3070)
!3080 = !DILocation(line: 1344, column: 9, scope: !3070)
!3081 = !DILocation(line: 1345, column: 9, scope: !3070)
!3082 = !DILocation(line: 1346, column: 9, scope: !3070)
!3083 = !DILocation(line: 1347, column: 9, scope: !3070)
!3084 = !DILocation(line: 1348, column: 5, scope: !3070)
!3085 = !DILocation(line: 1349, column: 1, scope: !3046, atomGroup: 7, atomRank: 1)
!3086 = !DISubprogram(name: "BtlAnim_Advance", scope: !245, file: !245, line: 75, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3087 = distinct !DISubprogram(name: "BtlAct_Action04", scope: !245, file: !245, line: 1355, type: !371, scopeLine: 1355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3088, keyInstructions: true)
!3088 = !{!3089, !3090, !3091, !3092, !3093, !3094, !3100, !3101, !3105, !3106, !3114}
!3089 = !DILocalVariable(name: "chr", arg: 1, scope: !3087, file: !245, line: 1355, type: !248)
!3090 = !DILocalVariable(name: "phase", arg: 2, scope: !3087, file: !245, line: 1355, type: !6)
!3091 = !DILocalVariable(name: "motion", scope: !3087, file: !245, line: 1356, type: !6)
!3092 = !DILocalVariable(name: "blend", scope: !3087, file: !245, line: 1357, type: !34)
!3093 = !DILocalVariable(name: "pose", scope: !3087, file: !245, line: 1358, type: !538)
!3094 = !DILocalVariable(name: "__r2l51", scope: !3095, file: !245, line: 1404, type: !6)
!3095 = distinct !DILexicalBlock(scope: !3096, file: !245, line: 1404, column: 14)
!3096 = distinct !DILexicalBlock(scope: !3097, file: !245, line: 1402, column: 43)
!3097 = distinct !DILexicalBlock(scope: !3098, file: !245, line: 1402, column: 13)
!3098 = distinct !DILexicalBlock(scope: !3099, file: !245, line: 1375, column: 21)
!3099 = distinct !DILexicalBlock(scope: !3087, file: !245, line: 1375, column: 9)
!3100 = !DILocalVariable(name: "__r2l52", scope: !3095, file: !245, line: 1404, type: !248)
!3101 = !DILocalVariable(name: "__r2l53", scope: !3102, file: !245, line: 1411, type: !6)
!3102 = distinct !DILexicalBlock(scope: !3103, file: !245, line: 1411, column: 14)
!3103 = distinct !DILexicalBlock(scope: !3104, file: !245, line: 1406, column: 43)
!3104 = distinct !DILexicalBlock(scope: !3098, file: !245, line: 1406, column: 13)
!3105 = !DILocalVariable(name: "__r2l54", scope: !3102, file: !245, line: 1411, type: !248)
!3106 = !DILocalVariable(name: "__r2l55", scope: !3107, file: !245, line: 1431, type: !6)
!3107 = distinct !DILexicalBlock(scope: !3108, file: !245, line: 1431, column: 18)
!3108 = distinct !DILexicalBlock(scope: !3109, file: !245, line: 1430, column: 47)
!3109 = distinct !DILexicalBlock(scope: !3110, file: !245, line: 1430, column: 17)
!3110 = distinct !DILexicalBlock(scope: !3111, file: !245, line: 1424, column: 42)
!3111 = distinct !DILexicalBlock(scope: !3112, file: !245, line: 1424, column: 13)
!3112 = distinct !DILexicalBlock(scope: !3113, file: !245, line: 1420, column: 21)
!3113 = distinct !DILexicalBlock(scope: !3087, file: !245, line: 1420, column: 9)
!3114 = !DILocalVariable(name: "__r2l56", scope: !3107, file: !245, line: 1431, type: !248)
!3115 = !DILocation(line: 0, scope: !3087)
!3116 = !DILocation(line: 1360, column: 15, scope: !3117, atomGroup: 1, atomRank: 1)
!3117 = distinct !DILexicalBlock(scope: !3087, file: !245, line: 1360, column: 9)
!3118 = !DILocation(line: 1361, column: 23, scope: !3119)
!3119 = distinct !DILexicalBlock(scope: !3117, file: !245, line: 1360, column: 21)
!3120 = !DILocation(line: 1361, column: 23, scope: !3119, atomGroup: 2, atomRank: 2)
!3121 = !DILocation(line: 1362, column: 22, scope: !3119)
!3122 = !DILocation(line: 1362, column: 22, scope: !3119, atomGroup: 3, atomRank: 2)
!3123 = !DILocation(line: 0, scope: !330, inlinedAt: !3124)
!3124 = distinct !DILocation(line: 1363, column: 13, scope: !3125)
!3125 = distinct !DILexicalBlock(scope: !3119, file: !245, line: 1363, column: 13)
!3126 = !DILocation(line: 200, column: 21, scope: !330, inlinedAt: !3124)
!3127 = !DILocation(line: 200, column: 21, scope: !330, inlinedAt: !3124, atomGroup: 1, atomRank: 2)
!3128 = !DILocation(line: 1363, column: 34, scope: !3125, atomGroup: 4, atomRank: 2)
!3129 = !DILocation(line: 1363, column: 34, scope: !3125, atomGroup: 4, atomRank: 1)
!3130 = !DILocation(line: 1366, column: 9, scope: !3119)
!3131 = !DILocation(line: 1367, column: 9, scope: !3119)
!3132 = !DILocation(line: 1367, column: 30, scope: !3119)
!3133 = !DILocation(line: 1367, column: 36, scope: !3119, atomGroup: 6, atomRank: 1)
!3134 = !DILocation(line: 1368, column: 9, scope: !3119)
!3135 = !DILocation(line: 1368, column: 30, scope: !3119)
!3136 = !DILocation(line: 1368, column: 36, scope: !3119, atomGroup: 7, atomRank: 1)
!3137 = !DILocation(line: 1369, column: 9, scope: !3119)
!3138 = !DILocation(line: 0, scope: !1438, inlinedAt: !3139)
!3139 = distinct !DILocation(line: 1370, column: 9, scope: !3119)
!3140 = !DILocation(line: 664, column: 9, scope: !1445, inlinedAt: !3139)
!3141 = !DILocation(line: 664, column: 9, scope: !1445, inlinedAt: !3139, atomGroup: 1, atomRank: 2)
!3142 = !DILocation(line: 664, column: 9, scope: !1445, inlinedAt: !3139, atomGroup: 1, atomRank: 1)
!3143 = !DILocation(line: 665, column: 15, scope: !1449, inlinedAt: !3139, atomGroup: 2, atomRank: 3)
!3144 = !DILocation(line: 666, column: 9, scope: !1449, inlinedAt: !3139)
!3145 = !DILocation(line: 667, column: 9, scope: !1449, inlinedAt: !3139)
!3146 = !DILocation(line: 668, column: 9, scope: !1449, inlinedAt: !3139)
!3147 = !DILocation(line: 669, column: 5, scope: !1449, inlinedAt: !3139)
!3148 = !DILocation(line: 1371, column: 9, scope: !3119)
!3149 = !DILocation(line: 1372, column: 14, scope: !3119)
!3150 = !DILocation(line: 1372, column: 21, scope: !3119, atomGroup: 8, atomRank: 1)
!3151 = !DILocation(line: 1373, column: 9, scope: !3119)
!3152 = !DILocation(line: 1375, column: 15, scope: !3099, atomGroup: 9, atomRank: 1)
!3153 = !DILocation(line: 1376, column: 22, scope: !3098)
!3154 = !DILocation(line: 1376, column: 22, scope: !3098, atomGroup: 10, atomRank: 2)
!3155 = !DILocation(line: 1376, column: 9, scope: !3098, atomGroup: 10, atomRank: 1)
!3156 = !DILocation(line: 1378, column: 17, scope: !3157)
!3157 = distinct !DILexicalBlock(scope: !3098, file: !245, line: 1376, column: 31)
!3158 = !DILocation(line: 1379, column: 17, scope: !3157, atomGroup: 11, atomRank: 1)
!3159 = !DILocation(line: 1381, column: 17, scope: !3157)
!3160 = !DILocation(line: 1382, column: 17, scope: !3157, atomGroup: 12, atomRank: 1)
!3161 = !DILocation(line: 1384, column: 23, scope: !3098)
!3162 = !DILocation(line: 1384, column: 44, scope: !3098)
!3163 = !DILocation(line: 1384, column: 9, scope: !3098)
!3164 = !DILocation(line: 1385, column: 14, scope: !3098)
!3165 = !DILocation(line: 1385, column: 25, scope: !3098, atomGroup: 13, atomRank: 1)
!3166 = !DILocation(line: 1386, column: 9, scope: !3098)
!3167 = !DILocation(line: 1387, column: 9, scope: !3098)
!3168 = !DILocation(line: 1388, column: 9, scope: !3098)
!3169 = !DILocation(line: 1389, column: 9, scope: !3098)
!3170 = !DILocation(line: 1390, column: 9, scope: !3098)
!3171 = !DILocation(line: 1391, column: 9, scope: !3098)
!3172 = !DILocation(line: 1392, column: 9, scope: !3098)
!3173 = !DILocation(line: 1393, column: 13, scope: !3174)
!3174 = distinct !DILexicalBlock(scope: !3098, file: !245, line: 1393, column: 13)
!3175 = !DILocation(line: 1393, column: 13, scope: !3174, atomGroup: 14, atomRank: 2)
!3176 = !DILocation(line: 1393, column: 13, scope: !3174, atomGroup: 14, atomRank: 1)
!3177 = !DILocation(line: 1394, column: 13, scope: !3178)
!3178 = distinct !DILexicalBlock(scope: !3174, file: !245, line: 1393, column: 42)
!3179 = !DILocation(line: 1395, column: 9, scope: !3178)
!3180 = !DILocation(line: 1396, column: 13, scope: !3181)
!3181 = distinct !DILexicalBlock(scope: !3098, file: !245, line: 1396, column: 13)
!3182 = !DILocation(line: 1396, column: 13, scope: !3181, atomGroup: 15, atomRank: 2)
!3183 = !DILocation(line: 1396, column: 13, scope: !3181, atomGroup: 15, atomRank: 1)
!3184 = !DILocation(line: 1397, column: 13, scope: !3185)
!3185 = distinct !DILexicalBlock(scope: !3181, file: !245, line: 1396, column: 42)
!3186 = !DILocation(line: 1398, column: 9, scope: !3185)
!3187 = !DILocation(line: 1399, column: 13, scope: !3188)
!3188 = distinct !DILexicalBlock(scope: !3098, file: !245, line: 1399, column: 13)
!3189 = !DILocation(line: 1399, column: 13, scope: !3188, atomGroup: 16, atomRank: 2)
!3190 = !DILocation(line: 1399, column: 13, scope: !3188, atomGroup: 16, atomRank: 1)
!3191 = !DILocation(line: 1400, column: 13, scope: !3192)
!3192 = distinct !DILexicalBlock(scope: !3188, file: !245, line: 1399, column: 43)
!3193 = !DILocation(line: 1401, column: 9, scope: !3192)
!3194 = !DILocation(line: 1402, column: 13, scope: !3097)
!3195 = !DILocation(line: 1402, column: 13, scope: !3097, atomGroup: 17, atomRank: 2)
!3196 = !DILocation(line: 1402, column: 13, scope: !3097, atomGroup: 17, atomRank: 1)
!3197 = !DILocation(line: 1403, column: 13, scope: !3096)
!3198 = !DILocation(line: 1404, column: 39, scope: !3095, atomGroup: 18, atomRank: 2)
!3199 = !DILocation(line: 0, scope: !3095)
!3200 = !DILocation(line: 1404, column: 103, scope: !3095)
!3201 = !DILocation(line: 1405, column: 9, scope: !3096)
!3202 = !DILocation(line: 1406, column: 13, scope: !3104)
!3203 = !DILocation(line: 1406, column: 13, scope: !3104, atomGroup: 20, atomRank: 2)
!3204 = !DILocation(line: 1406, column: 13, scope: !3104, atomGroup: 20, atomRank: 1)
!3205 = !DILocation(line: 1407, column: 13, scope: !3103)
!3206 = !DILocation(line: 1408, column: 13, scope: !3103)
!3207 = !DILocation(line: 1409, column: 13, scope: !3103)
!3208 = !DILocation(line: 1410, column: 13, scope: !3103)
!3209 = !DILocation(line: 1411, column: 39, scope: !3102, atomGroup: 21, atomRank: 2)
!3210 = !DILocation(line: 0, scope: !3102)
!3211 = !DILocation(line: 1411, column: 101, scope: !3102)
!3212 = !DILocation(line: 1412, column: 9, scope: !3103)
!3213 = !DILocation(line: 0, scope: !516, inlinedAt: !3214)
!3214 = distinct !DILocation(line: 1413, column: 29, scope: !3215)
!3215 = distinct !DILexicalBlock(scope: !3098, file: !245, line: 1413, column: 13)
!3216 = !DILocation(line: 0, scope: !481, inlinedAt: !3217)
!3217 = distinct !DILocation(line: 280, column: 18, scope: !516, inlinedAt: !3214)
!3218 = !DILocation(line: 275, column: 12, scope: !481, inlinedAt: !3217)
!3219 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !3217)
!3220 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !3217, atomGroup: 1, atomRank: 2)
!3221 = !DILocation(line: 282, column: 21, scope: !516, inlinedAt: !3214)
!3222 = !DILocation(line: 282, column: 46, scope: !516, inlinedAt: !3214)
!3223 = !DILocation(line: 282, column: 19, scope: !516, inlinedAt: !3214, atomGroup: 3, atomRank: 2)
!3224 = !DILocation(line: 1413, column: 27, scope: !3215, atomGroup: 23, atomRank: 2)
!3225 = !DILocation(line: 0, scope: !3215)
!3226 = !DILocation(line: 1418, column: 14, scope: !3098)
!3227 = !DILocation(line: 1418, column: 22, scope: !3098, atomGroup: 24, atomRank: 1)
!3228 = !DILocation(line: 1420, column: 15, scope: !3113, atomGroup: 25, atomRank: 1)
!3229 = !DILocation(line: 1421, column: 13, scope: !3230)
!3230 = distinct !DILexicalBlock(scope: !3112, file: !245, line: 1421, column: 13)
!3231 = !DILocation(line: 1421, column: 13, scope: !3230, atomGroup: 26, atomRank: 2)
!3232 = !DILocation(line: 1421, column: 13, scope: !3230, atomGroup: 26, atomRank: 1)
!3233 = !DILocation(line: 0, scope: !244, inlinedAt: !3234)
!3234 = distinct !DILocation(line: 1422, column: 13, scope: !3235)
!3235 = distinct !DILexicalBlock(scope: !3230, file: !245, line: 1421, column: 42)
!3236 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !3234)
!3237 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !3234, atomGroup: 2, atomRank: 1)
!3238 = !DILocation(line: 1423, column: 9, scope: !3235)
!3239 = !DILocation(line: 1424, column: 13, scope: !3111)
!3240 = !DILocation(line: 1424, column: 13, scope: !3111, atomGroup: 27, atomRank: 2)
!3241 = !DILocation(line: 1424, column: 13, scope: !3111, atomGroup: 27, atomRank: 1)
!3242 = !DILocation(line: 1425, column: 39, scope: !3243)
!3243 = distinct !DILexicalBlock(scope: !3110, file: !245, line: 1425, column: 17)
!3244 = !DILocation(line: 1425, column: 17, scope: !3243)
!3245 = !DILocation(line: 1425, column: 48, scope: !3243)
!3246 = !DILocation(line: 1425, column: 48, scope: !3243, atomGroup: 28, atomRank: 2)
!3247 = !DILocation(line: 1425, column: 48, scope: !3243, atomGroup: 28, atomRank: 1)
!3248 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !3249)
!3249 = !DILocation(line: 0, scope: !3243)
!3250 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !3249, atomGroup: 180, atomRank: 1)
!3251 = !DILocation(line: 1430, column: 17, scope: !3109)
!3252 = !DILocation(line: 1430, column: 17, scope: !3109, atomGroup: 29, atomRank: 2)
!3253 = !DILocation(line: 1430, column: 17, scope: !3109, atomGroup: 29, atomRank: 1)
!3254 = !DILocation(line: 0, scope: !337, inlinedAt: !3255)
!3255 = distinct !DILocation(line: 1431, column: 43, scope: !3107)
!3256 = !DILocation(line: 205, column: 21, scope: !337, inlinedAt: !3255)
!3257 = !DILocation(line: 205, column: 12, scope: !337, inlinedAt: !3255, atomGroup: 1, atomRank: 2)
!3258 = !DILocation(line: 0, scope: !3107)
!3259 = !DILocation(line: 0, scope: !244, inlinedAt: !3260)
!3260 = distinct !DILocation(line: 1431, column: 97, scope: !3107)
!3261 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !3260, atomGroup: 1, atomRank: 2)
!3262 = !DILocation(line: 157, column: 12, scope: !255, inlinedAt: !3260, atomGroup: 1, atomRank: 1)
!3263 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !3260, atomGroup: 2, atomRank: 1)
!3264 = !DILocation(line: 159, column: 5, scope: !258, inlinedAt: !3260)
!3265 = !DILocation(line: 0, scope: !323, inlinedAt: !3266)
!3266 = distinct !DILocation(line: 1436, column: 13, scope: !3267)
!3267 = distinct !DILexicalBlock(scope: !3268, file: !245, line: 1436, column: 13)
!3268 = distinct !DILexicalBlock(scope: !3269, file: !245, line: 1435, column: 21)
!3269 = distinct !DILexicalBlock(scope: !3087, file: !245, line: 1435, column: 9)
!3270 = !DILocation(line: 195, column: 21, scope: !323, inlinedAt: !3266)
!3271 = !DILocation(line: 195, column: 21, scope: !323, inlinedAt: !3266, atomGroup: 1, atomRank: 2)
!3272 = !DILocation(line: 1436, column: 39, scope: !3267, atomGroup: 33, atomRank: 2)
!3273 = !DILocation(line: 1436, column: 39, scope: !3267, atomGroup: 33, atomRank: 1)
!3274 = !DILocation(line: 0, scope: !516, inlinedAt: !3275)
!3275 = distinct !DILocation(line: 1437, column: 17, scope: !3276)
!3276 = distinct !DILexicalBlock(scope: !3277, file: !245, line: 1437, column: 17)
!3277 = distinct !DILexicalBlock(scope: !3267, file: !245, line: 1436, column: 45)
!3278 = !DILocation(line: 0, scope: !481, inlinedAt: !3279)
!3279 = distinct !DILocation(line: 280, column: 18, scope: !516, inlinedAt: !3275)
!3280 = !DILocation(line: 275, column: 12, scope: !481, inlinedAt: !3279)
!3281 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !3279)
!3282 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !3279, atomGroup: 1, atomRank: 2)
!3283 = !DILocation(line: 282, column: 21, scope: !516, inlinedAt: !3275)
!3284 = !DILocation(line: 282, column: 46, scope: !516, inlinedAt: !3275)
!3285 = !DILocation(line: 282, column: 19, scope: !516, inlinedAt: !3275, atomGroup: 3, atomRank: 2)
!3286 = !DILocation(line: 1437, column: 40, scope: !3276, atomGroup: 34, atomRank: 2)
!3287 = !DILocation(line: 1437, column: 40, scope: !3276, atomGroup: 34, atomRank: 1)
!3288 = !DILocation(line: 1438, column: 17, scope: !3289)
!3289 = distinct !DILexicalBlock(scope: !3276, file: !245, line: 1437, column: 57)
!3290 = !DILocation(line: 1439, column: 24, scope: !3289, atomGroup: 35, atomRank: 3)
!3291 = !DILocation(line: 1439, column: 24, scope: !3289, atomGroup: 35, atomRank: 2)
!3292 = !DILocation(line: 1440, column: 58, scope: !3289)
!3293 = !DILocation(line: 1440, column: 31, scope: !3289, atomGroup: 36, atomRank: 2)
!3294 = !DILocation(line: 1440, column: 27, scope: !3289)
!3295 = !DILocation(line: 1440, column: 29, scope: !3289, atomGroup: 36, atomRank: 1)
!3296 = !DILocation(line: 1441, column: 17, scope: !3289)
!3297 = !DILocation(line: 1442, column: 13, scope: !3289)
!3298 = !DILocation(line: 1443, column: 17, scope: !3299)
!3299 = distinct !DILexicalBlock(scope: !3276, file: !245, line: 1442, column: 20)
!3300 = !DILocation(line: 1445, column: 13, scope: !3277)
!3301 = !DILocation(line: 1446, column: 13, scope: !3277)
!3302 = !DILocation(line: 1447, column: 13, scope: !3277)
!3303 = !DILocation(line: 1448, column: 13, scope: !3277)
!3304 = !DILocation(line: 1449, column: 13, scope: !3277)
!3305 = !DILocation(line: 1450, column: 20, scope: !3277, atomGroup: 37, atomRank: 2)
!3306 = !DILocation(line: 1450, column: 13, scope: !3277, atomGroup: 37, atomRank: 1)
!3307 = !DILocation(line: 1453, column: 1, scope: !3087, atomGroup: 38, atomRank: 1)
!3308 = !DISubprogram(name: "Vec4_SetZero", scope: !245, file: !245, line: 29, type: !3309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3309 = !DISubroutineType(types: !3310)
!3310 = !{null, !660}
!3311 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !245, file: !245, line: 52, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3312 = !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !245, file: !245, line: 127, type: !565, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3313 = distinct !DISubprogram(name: "BtlAct_Action05", scope: !245, file: !245, line: 1456, type: !371, scopeLine: 1456, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !3314, keyInstructions: true)
!3314 = !{!3315, !3316, !3317, !3318, !3319, !3320, !3327, !3328, !3332, !3333, !3334, !3336}
!3315 = !DILocalVariable(name: "chr", arg: 1, scope: !3313, file: !245, line: 1456, type: !248)
!3316 = !DILocalVariable(name: "phase", arg: 2, scope: !3313, file: !245, line: 1456, type: !6)
!3317 = !DILocalVariable(name: "rate", scope: !3313, file: !245, line: 1457, type: !34)
!3318 = !DILocalVariable(name: "moving", scope: !3313, file: !245, line: 1458, type: !6)
!3319 = !DILocalVariable(name: "flag", scope: !3313, file: !245, line: 1459, type: !6)
!3320 = !DILocalVariable(name: "__r2l57", scope: !3321, file: !245, line: 1479, type: !6)
!3321 = distinct !DILexicalBlock(scope: !3322, file: !245, line: 1479, column: 22)
!3322 = distinct !DILexicalBlock(scope: !3323, file: !245, line: 1478, column: 41)
!3323 = distinct !DILexicalBlock(scope: !3324, file: !245, line: 1478, column: 21)
!3324 = distinct !DILexicalBlock(scope: !3325, file: !245, line: 1470, column: 37)
!3325 = distinct !DILexicalBlock(scope: !3326, file: !245, line: 1466, column: 21)
!3326 = distinct !DILexicalBlock(scope: !3313, file: !245, line: 1466, column: 9)
!3327 = !DILocalVariable(name: "__r2l58", scope: !3321, file: !245, line: 1479, type: !248)
!3328 = !DILocalVariable(name: "__r2l59", scope: !3329, file: !245, line: 1499, type: !35)
!3329 = distinct !DILexicalBlock(scope: !3330, file: !245, line: 1499, column: 14)
!3330 = distinct !DILexicalBlock(scope: !3331, file: !245, line: 1498, column: 21)
!3331 = distinct !DILexicalBlock(scope: !3325, file: !245, line: 1498, column: 13)
!3332 = !DILocalVariable(name: "__r2l60", scope: !3329, file: !245, line: 1499, type: !34)
!3333 = !DILocalVariable(name: "__r2l61", scope: !3329, file: !245, line: 1499, type: !248)
!3334 = !DILocalVariable(name: "__r2l62", scope: !3335, file: !245, line: 1511, type: !34)
!3335 = distinct !DILexicalBlock(scope: !3325, file: !245, line: 1511, column: 10)
!3336 = !DILocalVariable(name: "__r2l63", scope: !3335, file: !245, line: 1511, type: !248)
!3337 = !DILocation(line: 0, scope: !3313)
!3338 = !DILocation(line: 1461, column: 15, scope: !3339, atomGroup: 1, atomRank: 1)
!3339 = distinct !DILexicalBlock(scope: !3313, file: !245, line: 1461, column: 9)
!3340 = !DILocation(line: 1462, column: 9, scope: !3341)
!3341 = distinct !DILexicalBlock(scope: !3339, file: !245, line: 1461, column: 21)
!3342 = !DILocation(line: 1463, column: 9, scope: !3341)
!3343 = !DILocation(line: 1464, column: 9, scope: !3341)
!3344 = !DILocation(line: 1466, column: 15, scope: !3326, atomGroup: 2, atomRank: 1)
!3345 = !DILocation(line: 1470, column: 17, scope: !3325, atomGroup: 6, atomRank: 2)
!3346 = !DILocation(line: 1470, column: 9, scope: !3325, atomGroup: 6, atomRank: 1)
!3347 = !DILocation(line: 1472, column: 17, scope: !3324)
!3348 = !DILocation(line: 1473, column: 24, scope: !3324, atomGroup: 7, atomRank: 2)
!3349 = !DILocation(line: 1475, column: 17, scope: !3324, atomGroup: 9, atomRank: 1)
!3350 = !DILocation(line: 1477, column: 17, scope: !3324)
!3351 = !DILocation(line: 1478, column: 21, scope: !3323)
!3352 = !DILocation(line: 1478, column: 21, scope: !3323, atomGroup: 10, atomRank: 2)
!3353 = !DILocation(line: 1478, column: 21, scope: !3323, atomGroup: 10, atomRank: 1)
!3354 = !DILocation(line: 1479, column: 47, scope: !3321, atomGroup: 11, atomRank: 2)
!3355 = !DILocation(line: 0, scope: !3321)
!3356 = !DILocation(line: 1479, column: 105, scope: !3321)
!3357 = !DILocation(line: 1480, column: 21, scope: !3322)
!3358 = !DILocation(line: 0, scope: !516, inlinedAt: !3359)
!3359 = distinct !DILocation(line: 1481, column: 25, scope: !3360)
!3360 = distinct !DILexicalBlock(scope: !3322, file: !245, line: 1481, column: 25)
!3361 = !DILocation(line: 0, scope: !481, inlinedAt: !3362)
!3362 = distinct !DILocation(line: 280, column: 18, scope: !516, inlinedAt: !3359)
!3363 = !DILocation(line: 275, column: 12, scope: !481, inlinedAt: !3362)
!3364 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !3362)
!3365 = !DILocation(line: 275, column: 33, scope: !481, inlinedAt: !3362, atomGroup: 1, atomRank: 2)
!3366 = !DILocation(line: 282, column: 21, scope: !516, inlinedAt: !3359)
!3367 = !DILocation(line: 282, column: 46, scope: !516, inlinedAt: !3359)
!3368 = !DILocation(line: 282, column: 19, scope: !516, inlinedAt: !3359, atomGroup: 3, atomRank: 2)
!3369 = !DILocation(line: 1481, column: 48, scope: !3360, atomGroup: 13, atomRank: 2)
!3370 = !DILocation(line: 1481, column: 48, scope: !3360, atomGroup: 13, atomRank: 1)
!3371 = !DILocation(line: 1482, column: 25, scope: !3372)
!3372 = distinct !DILexicalBlock(scope: !3360, file: !245, line: 1481, column: 65)
!3373 = !DILocation(line: 1483, column: 21, scope: !3372)
!3374 = !DILocation(line: 1489, column: 21, scope: !3375)
!3375 = distinct !DILexicalBlock(scope: !3324, file: !245, line: 1489, column: 21)
!3376 = !DILocation(line: 1489, column: 21, scope: !3375, atomGroup: 17, atomRank: 2)
!3377 = !DILocation(line: 1489, column: 21, scope: !3375, atomGroup: 17, atomRank: 1)
!3378 = !DILocation(line: 0, scope: !244, inlinedAt: !3379)
!3379 = distinct !DILocation(line: 1490, column: 21, scope: !3380)
!3380 = distinct !DILexicalBlock(scope: !3375, file: !245, line: 1489, column: 46)
!3381 = !DILocation(line: 158, column: 18, scope: !258, inlinedAt: !3379)
!3382 = !DILocation(line: 158, column: 26, scope: !258, inlinedAt: !3379, atomGroup: 2, atomRank: 1)
!3383 = !DILocation(line: 1491, column: 21, scope: !3380)
!3384 = !DILocation(line: 1491, column: 42, scope: !3380)
!3385 = !DILocation(line: 1491, column: 48, scope: !3380, atomGroup: 18, atomRank: 1)
!3386 = !DILocation(line: 1492, column: 17, scope: !3380)
!3387 = !DILocation(line: 1494, column: 40, scope: !3324)
!3388 = !DILocation(line: 1494, column: 38, scope: !3324, atomGroup: 20, atomRank: 2)
!3389 = !DILocation(line: 1496, column: 17, scope: !3324, atomGroup: 22, atomRank: 1)
!3390 = !DILocation(line: 0, scope: !3329)
!3391 = !DILocation(line: 1499, column: 78, scope: !3329, atomGroup: 25, atomRank: 2)
!3392 = !DILocation(line: 1499, column: 139, scope: !3329)
!3393 = !DILocation(line: 1500, column: 13, scope: !3330)
!3394 = !DILocation(line: 1501, column: 13, scope: !3330)
!3395 = !DILocation(line: 1502, column: 13, scope: !3330)
!3396 = !DILocation(line: 1503, column: 13, scope: !3330)
!3397 = !DILocation(line: 1504, column: 13, scope: !3330)
!3398 = !DILocation(line: 1505, column: 13, scope: !3330)
!3399 = !DILocation(line: 1506, column: 13, scope: !3330)
!3400 = !DILocation(line: 1507, column: 9, scope: !3330)
!3401 = !DILocation(line: 0, scope: !3325)
!3402 = !DILocation(line: 1508, column: 13, scope: !3403)
!3403 = distinct !DILexicalBlock(scope: !3331, file: !245, line: 1507, column: 16)
!3404 = !DILocation(line: 1509, column: 13, scope: !3403)
!3405 = !DILocation(line: 1511, column: 35, scope: !3335)
!3406 = !DILocation(line: 1511, column: 56, scope: !3335)
!3407 = !DILocation(line: 1511, column: 62, scope: !3335, atomGroup: 27, atomRank: 2)
!3408 = !DILocation(line: 0, scope: !3335)
!3409 = !DILocation(line: 1511, column: 100, scope: !3335)
!3410 = !DILocation(line: 1512, column: 9, scope: !3325)
!3411 = !DILocation(line: 1513, column: 9, scope: !3325)
!3412 = !DILocation(line: 1514, column: 9, scope: !3325)
!3413 = !DILocation(line: 1515, column: 9, scope: !3325)
!3414 = !DILocation(line: 1516, column: 9, scope: !3325)
!3415 = !DILocation(line: 0, scope: !316, inlinedAt: !3416)
!3416 = distinct !DILocation(line: 1517, column: 17, scope: !3325)
!3417 = !DILocation(line: 190, column: 17, scope: !316, inlinedAt: !3416)
!3418 = !DILocation(line: 190, column: 21, scope: !316, inlinedAt: !3416, atomGroup: 1, atomRank: 2)
!3419 = !DILocation(line: 1517, column: 9, scope: !3325, atomGroup: 29, atomRank: 1)
!3420 = !DILocation(line: 1519, column: 17, scope: !3421)
!3421 = distinct !DILexicalBlock(scope: !3325, file: !245, line: 1517, column: 42)
!3422 = !DILocation(line: 1520, column: 17, scope: !3421, atomGroup: 30, atomRank: 1)
!3423 = !DILocation(line: 1522, column: 17, scope: !3421)
!3424 = !DILocation(line: 1523, column: 17, scope: !3421, atomGroup: 31, atomRank: 1)
!3425 = !DILocation(line: 1526, column: 1, scope: !3313, atomGroup: 32, atomRank: 1)
!3426 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !245, file: !245, line: 49, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3427 = !DISubprogram(name: "BtlAnim_GetProgress", scope: !245, file: !245, line: 73, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3428 = !DISubprogram(name: "BtlAnim_IsNew", scope: !245, file: !245, line: 79, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3429 = !DISubprogram(name: "BtlParam_GetDashSound", scope: !245, file: !245, line: 141, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3430 = !DISubprogram(name: "BtlMoveParam_GetSpeed", scope: !245, file: !245, line: 144, type: !3431, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3431 = !DISubroutineType(types: !3432)
!3432 = !{!34, !248, !6}
!3433 = !DISubprogram(name: "BtlMove_SetLeanX", scope: !245, file: !245, line: 116, type: !829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3434 = !DISubprogram(name: "BtlParam_GetFlags2", scope: !245, file: !245, line: 131, type: !1332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

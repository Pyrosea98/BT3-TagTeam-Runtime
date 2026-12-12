; ModuleID = '/src/src/battle/btl_ai_mgr.c'
source_filename = "/src/src/battle/btl_ai_mgr.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlAiWork = type { i32, i32, i32, i32, [2 x i32], i32, [2 x i32], i32, %struct.BtlAiSeq, %struct.BtlAiMoveWork, %struct.BtlAiOutput, %struct.BtlAiStatus, %struct.BtlAiPlan }
%struct.BtlAiSeq = type { i32, i32, i32, i32, i32, [8 x %struct.BtlAiSeqEntry], i32, i32, [3 x i32], i32, [2 x i32], float, float, i32, i32, i32, i32, [3 x i32] }
%struct.BtlAiSeqEntry = type { i32, i8, [3 x i8] }
%struct.BtlAiMoveWork = type { [5 x float], [12 x i8], %struct.BtlAiMovePath, [12 x i8], i32, i32, [8 x i8], %struct.BtlAiVec, float, i32, i32, i32, [20 x i8], i32, [48 x i8] }
%struct.BtlAiMovePath = type { [16 x %struct.BtlAiMovePoint], i32 }
%struct.BtlAiMovePoint = type { float, float, float, float }
%struct.BtlAiVec = type { float, float, float, float }
%struct.BtlAiOutput = type { i32, float, float, [14 x i32], i32, i32, i32, i32, i32 }
%struct.BtlAiStatus = type { i64, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.BtlAiPlan = type { i32, i32, i32, i32, i32, [8 x %struct.anon], i32, [14 x i8], [62 x i8], i32, i8, i8, i8, i8, [392 x i8], [4 x i8] }
%struct.anon = type { i32, i32 }
%struct.BtlAiSegment = type { %struct.BtlAiVec, %struct.BtlAiVec }
%struct.anon.0 = type { [8 x i32] }

@gBtlAi = external local_unnamed_addr global i32, align 4
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@.str = private unnamed_addr constant [126 x i8] c"bt3: story sacrifice AI chapter%d event%d actor%d param%d level%d type%d depth%d phase%d step%d timer%d cooldown%d buttons%x\0A\00", align 1, !dbg !0

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_Reset() local_unnamed_addr #0 !dbg !46 {
  %1 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !211
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 21012, !dbg !213
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !213
  %4 = and i32 %3, 1, !dbg !214
  %5 = icmp eq i32 %4, 0, !dbg !215
  br i1 %5, label %13, label %6, !dbg !216

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr addrspace(271) %1, align 8, !dbg !217
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !220
  br i1 %8, label %13, label %9, !dbg !221

9:                                                ; preds = %6
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !222
  tail call void @Heap_Free(ptr noundef %10) #6, !dbg !224
  %11 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !225
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 8, !dbg !226
  %12 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !227
  br label %13, !dbg !228

13:                                               ; preds = %0, %9, %6
  %14 = phi ptr addrspace(271) [ %1, %6 ], [ %12, %9 ], [ %1, %0 ], !dbg !227
    #dbg_value(ptr addrspace(271) %14, !50, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !229)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !230
    #dbg_value(ptr addrspace(271) %15, !50, !DIExpression(), !229)
  br label %16, !dbg !231

16:                                               ; preds = %13, %30
  %17 = phi ptr addrspace(271) [ %31, %30 ], [ %14, %13 ]
  %18 = phi ptr addrspace(271) [ %32, %30 ], [ %15, %13 ]
    #dbg_value(ptr addrspace(271) %18, !50, !DIExpression(), !229)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 36, !dbg !232
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !232
  %21 = and i32 %20, 1, !dbg !236
  %22 = icmp eq i32 %21, 0, !dbg !237
  br i1 %22, label %30, label %23, !dbg !238

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !239
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 8, !dbg !239
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !242
  br i1 %26, label %30, label %27, !dbg !243

27:                                               ; preds = %23
  %28 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !244
  tail call void @Heap_Free(ptr noundef %28) #6, !dbg !246
  store ptr addrspace(271) null, ptr addrspace(271) %24, align 8, !dbg !247
  %29 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !248
  br label %30, !dbg !249

30:                                               ; preds = %16, %27, %23
  %31 = phi ptr addrspace(271) [ %17, %16 ], [ %29, %27 ], [ %17, %23 ], !dbg !248
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1312, !dbg !250
    #dbg_value(ptr addrspace(271) %32, !50, !DIExpression(), !229)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 21008, !dbg !248
  %34 = icmp eq ptr addrspace(271) %32, %33, !dbg !251
  br i1 %34, label %35, label %16, !dbg !252, !llvm.loop !253

35:                                               ; preds = %30
  tail call void @AiThink_BindData(i32 noundef 0) #6, !dbg !255
    #dbg_value(i32 0, !210, !DIExpression(), !229)
  tail call void @AiThink_ResetSide(i32 noundef 0, i32 noundef 0) #6, !dbg !256
    #dbg_value(i32 1, !210, !DIExpression(), !229)
  tail call void @AiThink_ResetSide(i32 noundef 1, i32 noundef 0) #6, !dbg !256
    #dbg_value(i32 2, !210, !DIExpression(), !229)
  %36 = tail call i32 @BtlChar_GetCount() #6, !dbg !259
  %37 = icmp sgt i32 %36, 2, !dbg !261
  br i1 %37, label %38, label %45, !dbg !262

38:                                               ; preds = %35, %38
  %39 = phi i32 [ %40, %38 ], [ 2, %35 ]
    #dbg_value(i32 %39, !210, !DIExpression(), !229)
  tail call void @AiThink_ResetSide(i32 noundef %39, i32 noundef 0) #6, !dbg !263
  %40 = add nuw nsw i32 %39, 1, !dbg !265
    #dbg_value(i32 %40, !210, !DIExpression(), !229)
  %41 = tail call i32 @BtlChar_GetCount() #6, !dbg !259
  %42 = icmp slt i32 %40, %41, !dbg !266
  %43 = icmp samesign ult i32 %39, 15, !dbg !267
  %44 = select i1 %42, i1 %43, i1 false, !dbg !267
  br i1 %44, label %38, label %45, !dbg !268, !llvm.loop !269

45:                                               ; preds = %38, %35
  ret void, !dbg !272
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !273 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !278 dso_local void @AiThink_BindData(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !281 dso_local void @AiThink_ResetSide(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !284 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_ResetSide(i32 noundef %0) local_unnamed_addr #0 !dbg !287 {
    #dbg_value(i32 %0, !289, !DIExpression(), !290)
  tail call void @AiThink_ResetSide(i32 noundef %0, i32 noundef 0) #6, !dbg !291
  ret void, !dbg !292
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_Init() local_unnamed_addr #0 !dbg !293 {
  %1 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !347
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !348
  br i1 %2, label %3, label %7, !dbg !349

3:                                                ; preds = %0
    #dbg_value(i64 21024, !295, !DIExpression(), !350)
  %4 = tail call ptr @Heap_Alloc(i32 noundef 21024, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !351
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !352
  store ptr addrspace(271) %5, ptr @gBtlAi, align 4, !dbg !353
    #dbg_value(ptr addrspace(271) %5, !299, !DIExpression(), !350)
  %6 = tail call ptr @memset(ptr noundef %4, i32 noundef 0, i32 noundef 21024) #6, !dbg !354
  br label %7, !dbg !355

7:                                                ; preds = %3, %0
  tail call void @BtlAiMgr_Reset() #7, !dbg !356
  ret void, !dbg !357
}

; Function Attrs: noimplicitfloat
declare !dbg !358 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !361 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_Term() local_unnamed_addr #0 !dbg !364 {
  %1 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !367
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 21012, !dbg !369
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !369
  %4 = and i32 %3, 1, !dbg !370
  %5 = icmp eq i32 %4, 0, !dbg !371
  br i1 %5, label %13, label %6, !dbg !372

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr addrspace(271) %1, align 8, !dbg !373
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !376
  br i1 %8, label %13, label %9, !dbg !377

9:                                                ; preds = %6
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !378
  tail call void @Heap_Free(ptr noundef %10) #6, !dbg !380
  %11 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !381
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 8, !dbg !382
  %12 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !383
  br label %13, !dbg !384

13:                                               ; preds = %6, %9, %0
  %14 = phi ptr addrspace(271) [ %1, %6 ], [ %12, %9 ], [ %1, %0 ], !dbg !383
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !385
    #dbg_value(ptr addrspace(271) %15, !366, !DIExpression(), !386)
  br label %16, !dbg !387

16:                                               ; preds = %13, %30
  %17 = phi ptr addrspace(271) [ %14, %13 ], [ %31, %30 ]
  %18 = phi ptr addrspace(271) [ %15, %13 ], [ %32, %30 ]
    #dbg_value(ptr addrspace(271) %18, !366, !DIExpression(), !386)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 36, !dbg !388
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !388
  %21 = and i32 %20, 1, !dbg !392
  %22 = icmp eq i32 %21, 0, !dbg !393
  br i1 %22, label %30, label %23, !dbg !394

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !395
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 8, !dbg !395
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !398
  br i1 %26, label %30, label %27, !dbg !399

27:                                               ; preds = %23
  %28 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !400
  tail call void @Heap_Free(ptr noundef %28) #6, !dbg !402
  store ptr addrspace(271) null, ptr addrspace(271) %24, align 8, !dbg !403
  %29 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !404
  br label %30, !dbg !405

30:                                               ; preds = %16, %27, %23
  %31 = phi ptr addrspace(271) [ %17, %16 ], [ %29, %27 ], [ %17, %23 ], !dbg !404
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 1312, !dbg !406
    #dbg_value(ptr addrspace(271) %32, !366, !DIExpression(), !386)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 21008, !dbg !404
  %34 = icmp eq ptr addrspace(271) %32, %33, !dbg !407
  br i1 %34, label %35, label %16, !dbg !408, !llvm.loop !409

35:                                               ; preds = %30
  %36 = icmp eq ptr addrspace(271) %31, null, !dbg !412
  br i1 %36, label %39, label %37, !dbg !414

37:                                               ; preds = %35
  %38 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !415
  tail call void @Heap_Free(ptr noundef %38) #6, !dbg !417
  store ptr addrspace(271) null, ptr @gBtlAi, align 4, !dbg !418
  br label %39, !dbg !419

39:                                               ; preds = %37, %35
  ret void, !dbg !420
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_BuildRates(ptr noundef %0) local_unnamed_addr #0 !dbg !421 {
    #dbg_value(ptr %0, !426, !DIExpression(), !432)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !433
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !434
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 200, !dbg !435
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !436
  %6 = load i32, ptr %5, align 4, !dbg !436
  %7 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %4, i32 %6, !dbg !433
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !437
    #dbg_value(ptr addrspace(271) %8, !427, !DIExpression(), !432)
    #dbg_value(i32 0, !428, !DIExpression(), !432)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 832
    #dbg_value(i32 0, !428, !DIExpression(), !432)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4
  %11 = addrspacecast ptr addrspace(271) %10 to ptr
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 708
  %13 = addrspacecast ptr addrspace(271) %12 to ptr
  br label %14, !dbg !438

14:                                               ; preds = %1, %23
  %15 = phi i64 [ 0, %1 ], [ %24, %23 ]
    #dbg_value(i64 %15, !428, !DIExpression(), !432)
  %16 = getelementptr inbounds nuw i8, ptr %9, i64 %15, !dbg !439
  store i8 0, ptr %16, align 1, !dbg !440
  %17 = trunc nuw nsw i64 %15 to i32, !dbg !441
  %18 = tail call i32 @AiThink_FindBasicColumn(i32 noundef %17, i32 noundef 3) #6, !dbg !441
    #dbg_value(i32 %18, !429, !DIExpression(), !442)
  %19 = icmp eq i32 %18, -1, !dbg !443
  br i1 %19, label %23, label %20, !dbg !445

20:                                               ; preds = %14
  %21 = tail call i32 @BtlAi_GetPairRate(ptr noundef nonnull %0, i32 noundef %17, i32 noundef %18, ptr noundef %11, ptr noundef %13, i32 noundef 0) #6, !dbg !446
  %22 = trunc i32 %21 to i8, !dbg !448
  store i8 %22, ptr %16, align 1, !dbg !449
  br label %23, !dbg !450

23:                                               ; preds = %20, %14
  %24 = add nuw nsw i64 %15, 1, !dbg !451
    #dbg_value(i64 %24, !428, !DIExpression(), !432)
  %25 = icmp eq i64 %24, 14, !dbg !452
  br i1 %25, label %26, label %14, !dbg !453, !llvm.loop !454

26:                                               ; preds = %23
  ret void, !dbg !457
}

; Function Attrs: noimplicitfloat
declare !dbg !458 dso_local i32 @AiThink_FindBasicColumn(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !461 dso_local i32 @BtlAi_GetPairRate(ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlAiMgr_GetType(i32 noundef %0) local_unnamed_addr #3 !dbg !465 {
    #dbg_value(i32 %0, !469, !DIExpression(), !470)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !471
  %3 = getelementptr %struct.BtlAiWork, ptr addrspace(271) %2, i32 %0, !dbg !471
  %4 = getelementptr i8, ptr addrspace(271) %3, i32 20, !dbg !472
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !473
  ret i32 %5, !dbg !474
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_SetType(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !475 {
    #dbg_value(i32 %0, !477, !DIExpression(), !480)
    #dbg_value(i32 %1, !478, !DIExpression(), !480)
  %3 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !481
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !482
  %5 = getelementptr inbounds %struct.BtlAiWork, ptr addrspace(271) %4, i32 %0, !dbg !483
    #dbg_value(ptr addrspace(271) %5, !479, !DIExpression(), !480)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !484
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !485
  %7 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !486
    #dbg_value(ptr %7, !426, !DIExpression(), !487)
  %8 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !489
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !490
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 200, !dbg !491
  %11 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %10, i32 %1, !dbg !489
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !492
    #dbg_value(ptr addrspace(271) %12, !427, !DIExpression(), !487)
    #dbg_value(i32 0, !428, !DIExpression(), !487)
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 832
    #dbg_value(i32 0, !428, !DIExpression(), !487)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4
  %15 = addrspacecast ptr addrspace(271) %14 to ptr
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 708
  %17 = addrspacecast ptr addrspace(271) %16 to ptr
  br label %18, !dbg !493

18:                                               ; preds = %27, %2
  %19 = phi i64 [ 0, %2 ], [ %28, %27 ]
    #dbg_value(i64 %19, !428, !DIExpression(), !487)
  %20 = getelementptr inbounds nuw i8, ptr %13, i64 %19, !dbg !494
  store i8 0, ptr %20, align 1, !dbg !495
  %21 = trunc nuw nsw i64 %19 to i32, !dbg !496
  %22 = tail call i32 @AiThink_FindBasicColumn(i32 noundef %21, i32 noundef 3) #6, !dbg !496
    #dbg_value(i32 %22, !429, !DIExpression(), !497)
  %23 = icmp eq i32 %22, -1, !dbg !498
  br i1 %23, label %27, label %24, !dbg !499

24:                                               ; preds = %18
  %25 = tail call i32 @BtlAi_GetPairRate(ptr noundef nonnull %7, i32 noundef %21, i32 noundef %22, ptr noundef %15, ptr noundef %17, i32 noundef 0) #6, !dbg !500
  %26 = trunc i32 %25 to i8, !dbg !501
  store i8 %26, ptr %20, align 1, !dbg !502
  br label %27, !dbg !503

27:                                               ; preds = %24, %18
  %28 = add nuw nsw i64 %19, 1, !dbg !504
    #dbg_value(i64 %28, !428, !DIExpression(), !487)
  %29 = icmp eq i64 %28, 14, !dbg !505
  br i1 %29, label %30, label %18, !dbg !506, !llvm.loop !507

30:                                               ; preds = %27
  tail call void @AiThink_BuildTotals(ptr noundef nonnull %7) #6, !dbg !510
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 916, !dbg !511
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !512
  %33 = tail call ptr @memset(ptr noundef %32, i32 noundef 0, i32 noundef 392) #6, !dbg !513
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !514
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !515
  tail call void @BtlAiSeq_Reset(ptr noundef %35) #6, !dbg !516
  ret void, !dbg !517
}

; Function Attrs: noimplicitfloat
declare !dbg !518 dso_local void @AiThink_BuildTotals(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !519 dso_local void @BtlAiSeq_Reset(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlAiMgr_GetLevel(i32 noundef %0) local_unnamed_addr #3 !dbg !523 {
    #dbg_value(i32 %0, !525, !DIExpression(), !526)
  %2 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !527
  %3 = getelementptr %struct.BtlAiWork, ptr addrspace(271) %2, i32 %0, !dbg !527
  %4 = getelementptr i8, ptr addrspace(271) %3, i32 24, !dbg !528
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !529
  ret i32 %5, !dbg !530
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_SetLevel(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !531 {
    #dbg_value(i32 %0, !533, !DIExpression(), !536)
    #dbg_value(i32 %1, !534, !DIExpression(), !536)
  %3 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !537
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !538
  %5 = getelementptr inbounds %struct.BtlAiWork, ptr addrspace(271) %4, i32 %0, !dbg !539
    #dbg_value(ptr addrspace(271) %5, !535, !DIExpression(), !536)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !540
  store i32 %1, ptr addrspace(271) %6, align 8, !dbg !541
  %7 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !542
    #dbg_value(ptr %7, !426, !DIExpression(), !543)
  %8 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !545
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 8, !dbg !546
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 200, !dbg !547
  %11 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !548
  %12 = load i32, ptr %11, align 4, !dbg !548
  %13 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %10, i32 %12, !dbg !545
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !549
    #dbg_value(ptr addrspace(271) %14, !427, !DIExpression(), !543)
    #dbg_value(i32 0, !428, !DIExpression(), !543)
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 832
    #dbg_value(i32 0, !428, !DIExpression(), !543)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4
  %17 = addrspacecast ptr addrspace(271) %16 to ptr
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 708
  %19 = addrspacecast ptr addrspace(271) %18 to ptr
  br label %20, !dbg !550

20:                                               ; preds = %29, %2
  %21 = phi i64 [ 0, %2 ], [ %30, %29 ]
    #dbg_value(i64 %21, !428, !DIExpression(), !543)
  %22 = getelementptr inbounds nuw i8, ptr %15, i64 %21, !dbg !551
  store i8 0, ptr %22, align 1, !dbg !552
  %23 = trunc nuw nsw i64 %21 to i32, !dbg !553
  %24 = tail call i32 @AiThink_FindBasicColumn(i32 noundef %23, i32 noundef 3) #6, !dbg !553
    #dbg_value(i32 %24, !429, !DIExpression(), !554)
  %25 = icmp eq i32 %24, -1, !dbg !555
  br i1 %25, label %29, label %26, !dbg !556

26:                                               ; preds = %20
  %27 = tail call i32 @BtlAi_GetPairRate(ptr noundef nonnull %7, i32 noundef %23, i32 noundef %24, ptr noundef %17, ptr noundef %19, i32 noundef 0) #6, !dbg !557
  %28 = trunc i32 %27 to i8, !dbg !558
  store i8 %28, ptr %22, align 1, !dbg !559
  br label %29, !dbg !560

29:                                               ; preds = %26, %20
  %30 = add nuw nsw i64 %21, 1, !dbg !561
    #dbg_value(i64 %30, !428, !DIExpression(), !543)
  %31 = icmp eq i64 %30, 14, !dbg !562
  br i1 %31, label %32, label %20, !dbg !563, !llvm.loop !564

32:                                               ; preds = %29
  tail call void @AiThink_BuildTotals(ptr noundef nonnull %7) #6, !dbg !567
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 916, !dbg !568
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !569
  %35 = tail call ptr @memset(ptr noundef %34, i32 noundef 0, i32 noundef 392) #6, !dbg !570
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !571
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !572
  tail call void @BtlAiSeq_Reset(ptr noundef %37) #6, !dbg !573
  ret void, !dbg !574
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiMgr_IsIdleState() local_unnamed_addr #0 !dbg !575 {
  %1 = tail call i32 @BtlSeq_GetState() #6, !dbg !578
    #dbg_value(i32 %1, !577, !DIExpression(), !579)
  %2 = and i32 %1, -2, !dbg !580
  %3 = icmp ne i32 %2, 2, !dbg !580
  %4 = zext i1 %3 to i32, !dbg !579
  ret i32 %4, !dbg !582
}

; Function Attrs: noimplicitfloat
declare !dbg !583 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_UpdateSight() local_unnamed_addr #0 !dbg !585 {
  %1 = alloca %struct.BtlAiVec, align 8, !DIAssignID !597
    #dbg_assign(i1 poison, !587, !DIExpression(), !597, ptr %1, !DIExpression(), !598)
  %2 = alloca %struct.BtlAiVec, align 8, !DIAssignID !599
    #dbg_assign(i1 poison, !588, !DIExpression(), !599, ptr %2, !DIExpression(), !598)
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !600
    #dbg_assign(i1 poison, !589, !DIExpression(), !600, ptr %3, !DIExpression(), !598)
  %4 = alloca %struct.BtlAiSegment, align 8, !DIAssignID !601
    #dbg_assign(i1 poison, !590, !DIExpression(), !601, ptr %4, !DIExpression(), !598)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !602
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !603
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !604
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !605
  call void @BtlCharApi_GetPos(i32 noundef 0, ptr noundef nonnull %1) #6, !dbg !606
  %5 = call float @BtlCharApi_GetHeight(i32 noundef 0) #6, !dbg !607
  %6 = fmul float %5, 5.000000e-01, !dbg !608
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !609
  %8 = load float, ptr %7, align 4, !dbg !610
  %9 = fsub float %8, %6, !dbg !611
  store float %9, ptr %7, align 4, !dbg !612, !DIAssignID !613
    #dbg_assign(float %9, !587, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !613, ptr %7, !DIExpression(), !598)
  call void @BtlCharApi_GetPos(i32 noundef 1, ptr noundef nonnull %2) #6, !dbg !614
  %10 = call float @BtlCharApi_GetHeight(i32 noundef 1) #6, !dbg !615
  %11 = fmul float %10, 5.000000e-01, !dbg !616
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !617
  %13 = load float, ptr %12, align 4, !dbg !618
  %14 = fsub float %13, %11, !dbg !619
  store float %14, ptr %12, align 4, !dbg !620, !DIAssignID !621
    #dbg_assign(float %14, !588, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !621, ptr %12, !DIExpression(), !598)
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !622
  %15 = call float @Vec3_Length(ptr noundef nonnull %3) #6, !dbg !623
  %16 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !624
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !625
  store float %15, ptr addrspace(271) %17, align 4, !dbg !626
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull align 8 dereferenceable(16) %1, i64 16, i1 false), !dbg !627, !DIAssignID !628
    #dbg_assign(i1 poison, !590, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !628, ptr %4, !DIExpression(), !598)
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !629
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %18, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false), !dbg !630, !DIAssignID !631
    #dbg_assign(i1 poison, !590, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !631, ptr %18, !DIExpression(), !598)
  %19 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !632
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !633
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !634
  %21 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %4) #6, !dbg !635
  %22 = icmp eq i32 %21, 0, !dbg !637
  br i1 %22, label %37, label %23, !dbg !638

23:                                               ; preds = %0
  %24 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !639
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !641
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !642
  %27 = or i32 %26, 1, !dbg !643
  store i32 %27, ptr addrspace(271) %25, align 4, !dbg !644
  %28 = call ptr @StgCol_GetHit() #6, !dbg !645
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 64, !dbg !647
  %30 = load i32, ptr %29, align 8, !dbg !647
  %31 = icmp eq i32 %30, -1, !dbg !648
  br i1 %31, label %37, label %32, !dbg !649

32:                                               ; preds = %23
  %33 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !650
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 12, !dbg !652
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !653
  %36 = or i32 %35, 2, !dbg !654
  store i32 %36, ptr addrspace(271) %34, align 4, !dbg !655
  br label %37, !dbg !656

37:                                               ; preds = %23, %32, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !657
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !657
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !657
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !657
  ret void, !dbg !658
}

; Function Attrs: noimplicitfloat
declare !dbg !659 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local void @Vec3_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !669 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !672 dso_local i32 @StgCol_TraceSegment(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !676 dso_local ptr @StgCol_GetHit() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_AiMeasure(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !689 {
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !697
    #dbg_assign(i1 poison, !693, !DIExpression(), !697, ptr %3, !DIExpression(), !698)
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !699
    #dbg_assign(i1 poison, !694, !DIExpression(), !699, ptr %4, !DIExpression(), !698)
  %5 = alloca %struct.BtlAiVec, align 8, !DIAssignID !700
    #dbg_assign(i1 poison, !695, !DIExpression(), !700, ptr %5, !DIExpression(), !698)
  %6 = alloca %struct.BtlAiSegment, align 8, !DIAssignID !701
    #dbg_assign(i1 poison, !696, !DIExpression(), !701, ptr %6, !DIExpression(), !698)
    #dbg_value(i32 %0, !691, !DIExpression(), !698)
    #dbg_value(i32 %1, !692, !DIExpression(), !698)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !702
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !703
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !704
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !705
  call void @BtlCharApi_GetPos(i32 noundef %0, ptr noundef nonnull %3) #6, !dbg !706
  %7 = call float @BtlCharApi_GetHeight(i32 noundef %0) #6, !dbg !707
  %8 = fmul float %7, 5.000000e-01, !dbg !708
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !709
  %10 = load float, ptr %9, align 4, !dbg !710
  %11 = fsub float %10, %8, !dbg !711
  store float %11, ptr %9, align 4, !dbg !712, !DIAssignID !713
    #dbg_assign(float %11, !693, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !713, ptr %9, !DIExpression(), !698)
  call void @BtlCharApi_GetPos(i32 noundef %1, ptr noundef nonnull %4) #6, !dbg !714
  %12 = call float @BtlCharApi_GetHeight(i32 noundef %1) #6, !dbg !715
  %13 = fmul float %12, 5.000000e-01, !dbg !716
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !717
  %15 = load float, ptr %14, align 4, !dbg !718
  %16 = fsub float %15, %13, !dbg !719
  store float %16, ptr %14, align 4, !dbg !720, !DIAssignID !721
    #dbg_assign(float %16, !694, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !721, ptr %14, !DIExpression(), !698)
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %4) #6, !dbg !722
  %17 = call float @Vec3_Length(ptr noundef nonnull %5) #6, !dbg !723
  %18 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !724
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !725
  store float %17, ptr addrspace(271) %19, align 4, !dbg !726
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) %3, i64 16, i1 false), !dbg !727, !DIAssignID !728
    #dbg_assign(i1 poison, !696, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !728, ptr %6, !DIExpression(), !698)
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !729
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %20, ptr noundef nonnull align 8 dereferenceable(16) %4, i64 16, i1 false), !dbg !730, !DIAssignID !731
    #dbg_assign(i1 poison, !696, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !731, ptr %20, !DIExpression(), !698)
  %21 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !732
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !733
  store i32 0, ptr addrspace(271) %22, align 4, !dbg !734
  %23 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %6) #6, !dbg !735
  %24 = icmp eq i32 %23, 0, !dbg !737
  br i1 %24, label %39, label %25, !dbg !738

25:                                               ; preds = %2
  %26 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !739
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 12, !dbg !741
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !742
  %29 = or i32 %28, 1, !dbg !743
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !744
  %30 = call ptr @StgCol_GetHit() #6, !dbg !745
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 64, !dbg !747
  %32 = load i32, ptr %31, align 8, !dbg !747
  %33 = icmp eq i32 %32, -1, !dbg !748
  br i1 %33, label %39, label %34, !dbg !749

34:                                               ; preds = %25
  %35 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !750
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !752
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !753
  %38 = or i32 %37, 2, !dbg !754
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !755
  br label %39, !dbg !756

39:                                               ; preds = %25, %34, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !757
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !757
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !757
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !757
  ret void, !dbg !758
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlAiMgr_GetFrame() local_unnamed_addr #3 !dbg !759 {
  %1 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !760
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 21008, !dbg !761
  %3 = load i32, ptr addrspace(271) %2, align 8, !dbg !762
  ret i32 %3, !dbg !763
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMgr_Update() local_unnamed_addr #0 !dbg !764 {
  %1 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !770
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !772
  br i1 %2, label %56, label %3, !dbg !773

3:                                                ; preds = %0
  %4 = tail call ptr @Battle_GetWork() #6, !dbg !774
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 6640, !dbg !776
  %6 = load i64, ptr %5, align 8, !dbg !776
  %7 = and i64 %6, 256, !dbg !777
  %8 = icmp eq i64 %7, 0, !dbg !778
  br i1 %8, label %9, label %56, !dbg !779

9:                                                ; preds = %3
  %10 = tail call ptr @Battle_GetWork() #6, !dbg !780
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 6640, !dbg !782
  %12 = load i64, ptr %11, align 8, !dbg !782
  %13 = and i64 %12, 4096, !dbg !783
  %14 = icmp eq i64 %13, 0, !dbg !784
  br i1 %14, label %15, label %56, !dbg !785

15:                                               ; preds = %9
  %16 = tail call i32 @BtlStage_IsReady() #6, !dbg !786
  %17 = icmp eq i32 %16, 0, !dbg !788
  br i1 %17, label %56, label %18, !dbg !789

18:                                               ; preds = %15
  %19 = tail call i32 @BtlSeq_GetState() #6, !dbg !790
    #dbg_value(i32 %19, !577, !DIExpression(), !793)
  %20 = and i32 %19, -2, !dbg !794
  %21 = icmp eq i32 %20, 2, !dbg !794
  br i1 %21, label %22, label %56, !dbg !795

22:                                               ; preds = %18
  tail call void @BtlAiMgr_UpdateSight() #7, !dbg !796
  %23 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !797
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 21008, !dbg !798
  %25 = load i32, ptr addrspace(271) %24, align 8, !dbg !799
  %26 = add nsw i32 %25, 1, !dbg !800
  store i32 %26, ptr addrspace(271) %24, align 8, !dbg !801
    #dbg_value(i32 0, !766, !DIExpression(), !802)
  %27 = tail call i32 @BtlChar_GetCount() #6, !dbg !803
  %28 = icmp sgt i32 %27, 0, !dbg !804
  br i1 %28, label %29, label %56, !dbg !805

29:                                               ; preds = %22, %49
  %30 = phi i64 [ %50, %49 ], [ 0, %22 ]
    #dbg_value(i64 %30, !766, !DIExpression(), !802)
  %31 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !806
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 16, !dbg !807
  %33 = trunc nuw nsw i64 %30 to i32, !dbg !808
  %34 = getelementptr inbounds nuw %struct.BtlAiWork, ptr addrspace(271) %32, i32 %33, !dbg !808
    #dbg_value(ptr addrspace(271) %34, !767, !DIExpression(), !809)
  %35 = tail call i32 @BtlChar_GetCount() #6, !dbg !810
  %36 = icmp sgt i32 %35, 2, !dbg !812
  br i1 %36, label %37, label %40, !dbg !813

37:                                               ; preds = %29
  %38 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %30, !dbg !814
  %39 = load i32, ptr %38, align 4, !dbg !814
  tail call void @Port_AiMeasure(i32 noundef %33, i32 noundef %39) #7, !dbg !816
  br label %40, !dbg !817

40:                                               ; preds = %37, %29
  %41 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %33) #6, !dbg !818
  %42 = icmp eq i32 %41, 0, !dbg !820
  br i1 %42, label %49, label %43, !dbg !821

43:                                               ; preds = %40
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 24, !dbg !822
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 8, !dbg !822
  %46 = icmp eq ptr addrspace(271) %45, null, !dbg !823
  br i1 %46, label %49, label %47, !dbg !824

47:                                               ; preds = %43
  %48 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !825
  tail call void @BtlAiSense_Update(ptr noundef %48) #6, !dbg !827
  tail call void @AiThink_Think(ptr noundef %48) #6, !dbg !828
  tail call void @BtlAi_RunSeq(ptr noundef %48) #6, !dbg !829
  tail call void @BtlAi_SendInput(ptr noundef %48) #6, !dbg !830
  br label %49, !dbg !831

49:                                               ; preds = %47, %43, %40
  %50 = add nuw nsw i64 %30, 1, !dbg !832
    #dbg_value(i64 %50, !766, !DIExpression(), !802)
  %51 = tail call i32 @BtlChar_GetCount() #6, !dbg !803
  %52 = sext i32 %51 to i64, !dbg !833
  %53 = icmp slt i64 %50, %52, !dbg !833
  %54 = icmp samesign ult i64 %30, 15, !dbg !834
  %55 = select i1 %53, i1 %54, i1 false, !dbg !834
  br i1 %55, label %29, label %56, !dbg !835, !llvm.loop !836

56:                                               ; preds = %49, %22, %18, %15, %9, %3, %0
  ret void, !dbg !839
}

; Function Attrs: noimplicitfloat
declare !dbg !840 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !992 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !993 dso_local i32 @BtlCharApi_IsInputInjected(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !994 dso_local void @BtlAiSense_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local void @AiThink_Think(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !996 dso_local void @BtlAi_RunSeq(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !997 dso_local void @BtlAi_SendInput(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAiMove_PickDir(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !998 {
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1021
    #dbg_assign(i1 poison, !1004, !DIExpression(), !1021, ptr %3, !DIExpression(), !1022)
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1023
    #dbg_assign(i1 poison, !1005, !DIExpression(), !1023, ptr %4, !DIExpression(), !1022)
  %5 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1024
    #dbg_assign(i1 poison, !1006, !DIExpression(), !1024, ptr %5, !DIExpression(), !1022)
  %6 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1025
    #dbg_assign(i1 poison, !1007, !DIExpression(), !1025, ptr %6, !DIExpression(), !1022)
  %7 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1026
    #dbg_assign(i1 poison, !1008, !DIExpression(), !1026, ptr %7, !DIExpression(), !1022)
  %8 = alloca %struct.anon.0, align 4, !DIAssignID !1027
    #dbg_assign(i1 poison, !1009, !DIExpression(), !1027, ptr %8, !DIExpression(), !1022)
    #dbg_value(ptr %0, !1002, !DIExpression(), !1022)
    #dbg_value(i32 %1, !1003, !DIExpression(), !1022)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1028
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1029
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1030
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !1031
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !1032
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !1033
    #dbg_value(i32 1, !1015, !DIExpression(), !1022)
  %9 = tail call float @BtlStage_GetTop() #6, !dbg !1034
    #dbg_value(float poison, !1016, !DIExpression(), !1022)
  %10 = tail call float @BtlStage_GetInnerRadius() #6, !dbg !1035
  %11 = fadd float %10, -1.000000e+02, !dbg !1036
    #dbg_value(float %11, !1017, !DIExpression(), !1022)
  %12 = load i32, ptr %0, align 8, !dbg !1037
  call void @BtlCharApi_GetPos(i32 noundef %12, ptr noundef nonnull %3) #6, !dbg !1038
  %13 = load i32, ptr %0, align 8, !dbg !1039
  %14 = sext i32 %13 to i64, !dbg !1040
  %15 = getelementptr inbounds i32, ptr @gPortTarget, i64 %14, !dbg !1040
  %16 = load i32, ptr %15, align 4, !dbg !1040
  call void @BtlCharApi_GetPos(i32 noundef %16, ptr noundef nonnull %4) #6, !dbg !1041
  %17 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1042
    #dbg_value(ptr addrspace(271) %17, !1013, !DIExpression(), !1022)
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !1043
  %18 = icmp eq i32 %1, 2, !dbg !1044
  br i1 %18, label %19, label %48, !dbg !1046

19:                                               ; preds = %2
  %20 = fadd float %9, 2.000000e+01, !dbg !1047
    #dbg_value(float %20, !1016, !DIExpression(), !1022)
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1048
  %22 = load float, ptr %21, align 4, !dbg !1048
  %23 = fcmp olt float %20, %22, !dbg !1051
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %25 = load float, ptr %24, align 4
  %26 = fcmp olt float %20, %25
  %27 = select i1 %23, i1 true, i1 %26, !dbg !1052
  br i1 %27, label %28, label %30, !dbg !1052

28:                                               ; preds = %19
  %29 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1053
  store i32 1, ptr %29, align 4, !dbg !1055, !DIAssignID !1056
    #dbg_assign(i32 1, !1009, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1056, ptr %29, !DIExpression(), !1022)
    #dbg_value(i32 2, !1015, !DIExpression(), !1022)
  br label %30, !dbg !1057

30:                                               ; preds = %19, %28
  %31 = phi i32 [ 2, %28 ], [ 1, %19 ], !dbg !1022
    #dbg_value(i32 %31, !1015, !DIExpression(), !1022)
  %32 = load i32, ptr %0, align 8, !dbg !1058
  %33 = call float @BtlCharApi_GetGroundY(i32 noundef %32) #6, !dbg !1060
  %34 = fadd float %33, -2.000000e+01, !dbg !1061
  %35 = fcmp olt float %22, %34, !dbg !1062
  br i1 %35, label %45, label %36, !dbg !1063

36:                                               ; preds = %30
  %37 = load float, ptr %24, align 4, !dbg !1064
  %38 = load i32, ptr %0, align 8, !dbg !1065
  %39 = sext i32 %38 to i64, !dbg !1066
  %40 = getelementptr inbounds i32, ptr @gPortTarget, i64 %39, !dbg !1066
  %41 = load i32, ptr %40, align 4, !dbg !1066
  %42 = call float @BtlCharApi_GetGroundY(i32 noundef %41) #6, !dbg !1067
  %43 = fadd float %42, -2.000000e+01, !dbg !1068
  %44 = fcmp olt float %37, %43, !dbg !1069
  br i1 %44, label %45, label %48, !dbg !1070

45:                                               ; preds = %36, %30
  %46 = add nuw nsw i32 %31, 1, !dbg !1071
    #dbg_value(i32 %46, !1015, !DIExpression(), !1022)
  %47 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %31, !dbg !1073
  store i32 2, ptr addrspace(271) %47, align 4, !dbg !1074
  br label %48, !dbg !1075

48:                                               ; preds = %36, %45, %2
  %49 = phi i32 [ %46, %45 ], [ %31, %36 ], [ 1, %2 ], !dbg !1022
    #dbg_value(i32 %49, !1015, !DIExpression(), !1022)
  %50 = call float @Vec3_Length(ptr noundef nonnull %3) #6, !dbg !1076
  %51 = fcmp olt float %11, %50, !dbg !1077
  br i1 %51, label %52, label %75, !dbg !1078

52:                                               ; preds = %48
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %3) #6, !dbg !1079
  %53 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1081
  store float 0.000000e+00, ptr %53, align 4, !dbg !1082, !DIAssignID !1083
    #dbg_assign(float 0.000000e+00, !1006, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1083, ptr %53, !DIExpression(), !1022)
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #6, !dbg !1084
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %3) #6, !dbg !1085
  %54 = call float @Vec3_Length(ptr noundef nonnull %5) #6, !dbg !1086
  %55 = fcmp ogt float %54, 0.000000e+00, !dbg !1088
  br i1 %55, label %56, label %79, !dbg !1089

56:                                               ; preds = %52
  %57 = call float @Vec3_Length(ptr noundef nonnull %6) #6, !dbg !1090
  %58 = fcmp ogt float %57, 0.000000e+00, !dbg !1091
  br i1 %58, label %59, label %79, !dbg !1092

59:                                               ; preds = %56
  %60 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %5) #6, !dbg !1093
  %61 = fcmp ogt float %60, 0.000000e+00, !dbg !1096
  br i1 %61, label %75, label %62, !dbg !1097

62:                                               ; preds = %59
  call void @Vec3_RotateY(ptr noundef nonnull %7, ptr noundef nonnull %5, float noundef 0xBFF0C15220000000) #6, !dbg !1098
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #6, !dbg !1099
  %63 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %7) #6, !dbg !1100
  %64 = fcmp ogt float %63, 0.000000e+00, !dbg !1102
  br i1 %64, label %65, label %68, !dbg !1103

65:                                               ; preds = %62
  %66 = add nuw nsw i32 %49, 1, !dbg !1104
    #dbg_value(i32 %66, !1015, !DIExpression(), !1022)
  %67 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %49, !dbg !1106
  store i32 3, ptr addrspace(271) %67, align 4, !dbg !1107
  br label %68, !dbg !1108

68:                                               ; preds = %65, %62
  %69 = phi i32 [ %66, %65 ], [ %49, %62 ], !dbg !1022
    #dbg_value(i32 %69, !1015, !DIExpression(), !1022)
  call void @Vec3_RotateY(ptr noundef nonnull %7, ptr noundef nonnull %5, float noundef 0x3FF0C15220000000) #6, !dbg !1109
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %7) #6, !dbg !1110
  %70 = call float @Vec3_Dot(ptr noundef nonnull %6, ptr noundef nonnull %7) #6, !dbg !1111
  %71 = fcmp ogt float %70, 0.000000e+00, !dbg !1113
  br i1 %71, label %72, label %79, !dbg !1114

72:                                               ; preds = %68
  %73 = add nuw nsw i32 %69, 1, !dbg !1115
    #dbg_value(i32 %73, !1015, !DIExpression(), !1022)
  %74 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %69, !dbg !1117
  store i32 4, ptr addrspace(271) %74, align 4, !dbg !1118
  br label %79, !dbg !1119

75:                                               ; preds = %48, %59
    #dbg_label(!1018, !1120)
    #dbg_value(i32 %49, !1015, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1022)
  %76 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %49, !dbg !1121
  store i32 3, ptr addrspace(271) %76, align 4, !dbg !1122
  %77 = add nuw nsw i32 %49, 2, !dbg !1123
    #dbg_value(i32 %77, !1015, !DIExpression(), !1022)
  %78 = getelementptr i8, ptr addrspace(271) %76, i32 4, !dbg !1124
  store i32 4, ptr addrspace(271) %78, align 4, !dbg !1125
  br label %79

79:                                               ; preds = %52, %56, %72, %68, %75
  %80 = phi i32 [ %77, %75 ], [ %73, %72 ], [ %69, %68 ], [ %49, %56 ], [ %49, %52 ], !dbg !1022
    #dbg_value(i32 %80, !1015, !DIExpression(), !1022)
  %81 = call i32 @Rand_Range(i32 noundef %80) #6, !dbg !1126
  %82 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %81, !dbg !1127
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !1128
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !1129
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !1129
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1129
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1129
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1129
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1129
  ret i32 %83, !dbg !1130
}

; Function Attrs: noimplicitfloat
declare !dbg !1131 dso_local float @BtlStage_GetTop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1134 dso_local float @BtlStage_GetInnerRadius() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1135 dso_local float @BtlCharApi_GetGroundY(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1136 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1139 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1142 dso_local void @Vec3_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1145 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMove_CalcTarget(ptr noundef %0) local_unnamed_addr #0 !dbg !1149 {
  %2 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1178
    #dbg_assign(i1 poison, !1152, !DIExpression(), !1178, ptr %2, !DIExpression(), !1179)
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1180
    #dbg_assign(i1 poison, !1153, !DIExpression(), !1180, ptr %3, !DIExpression(), !1179)
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1181
    #dbg_assign(i1 poison, !1154, !DIExpression(), !1181, ptr %4, !DIExpression(), !1179)
  %5 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1182
    #dbg_assign(i1 poison, !1155, !DIExpression(), !1182, ptr %5, !DIExpression(), !1179)
  %6 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1183
    #dbg_assign(i1 poison, !1156, !DIExpression(), !1183, ptr %6, !DIExpression(), !1179)
  %7 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1184
    #dbg_assign(i1 poison, !1157, !DIExpression(), !1184, ptr %7, !DIExpression(), !1179)
  %8 = alloca %struct.BtlAiSegment, align 8, !DIAssignID !1185
    #dbg_assign(i1 poison, !1158, !DIExpression(), !1185, ptr %8, !DIExpression(), !1179)
    #dbg_value(ptr %0, !1151, !DIExpression(), !1179)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1186
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1187
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1188
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1189
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !1190
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !1191
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !1192
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1193
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1194
    #dbg_value(ptr addrspace(271) %10, !1159, !DIExpression(), !1179)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1195
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !1196
    #dbg_value(ptr addrspace(271) %12, !1161, !DIExpression(), !1179)
  %13 = tail call float @BtlStage_GetRadius() #6, !dbg !1197
    #dbg_value(float %13, !1163, !DIExpression(), !1179)
  %14 = tail call i32 @BtlChar_IsStage4Or27() #6, !dbg !1198
    #dbg_value(i32 %14, !1164, !DIExpression(), !1179)
  %15 = load i32, ptr %0, align 8, !dbg !1199
  call void @BtlCharApi_GetPos(i32 noundef %15, ptr noundef nonnull %2) #6, !dbg !1200
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %4, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false), !dbg !1201, !DIAssignID !1202
    #dbg_assign(i1 poison, !1154, !DIExpression(), !1202, ptr %4, !DIExpression(), !1179)
  %16 = load i32, ptr %0, align 8, !dbg !1203
  %17 = sext i32 %16 to i64, !dbg !1204
  %18 = getelementptr inbounds i32, ptr @gPortTarget, i64 %17, !dbg !1204
  %19 = load i32, ptr %18, align 4, !dbg !1204
  call void @BtlCharApi_GetPos(i32 noundef %19, ptr noundef nonnull %3) #6, !dbg !1205
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1206
  %21 = load float, ptr %20, align 4, !dbg !1207
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1208
  store float %21, ptr %22, align 4, !dbg !1209, !DIAssignID !1210
    #dbg_assign(float %21, !1154, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1210, ptr %22, !DIExpression(), !1179)
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %3) #6, !dbg !1211
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #6, !dbg !1212
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 308, !dbg !1213
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1213
  %25 = getelementptr inbounds float, ptr addrspace(271) %12, i32 %24, !dbg !1214
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1214
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %5, float noundef %26) #6, !dbg !1215
  %27 = icmp eq i32 %14, 0, !dbg !1216
  %28 = load i32, ptr addrspace(271) %23, align 4, !dbg !1218
  br i1 %27, label %36, label %29, !dbg !1219

29:                                               ; preds = %1
  %30 = icmp ugt i32 %28, 1, !dbg !1220
  br i1 %30, label %31, label %52, !dbg !1221

31:                                               ; preds = %29
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 320, !dbg !1222
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1224
  call void @Vec4_SetZero(ptr noundef %33) #6, !dbg !1225
  %34 = load float, ptr %20, align 4, !dbg !1226
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 324, !dbg !1227
  store float %34, ptr addrspace(271) %35, align 4, !dbg !1228
  br label %55, !dbg !1229

36:                                               ; preds = %1
  %37 = icmp eq i32 %28, 4, !dbg !1230
  br i1 %37, label %38, label %52, !dbg !1232

38:                                               ; preds = %36
  %39 = load i32, ptr %0, align 8, !dbg !1233
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 320, !dbg !1235
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1236
  call void @BtlStage_GetStartPlace(i32 noundef %39, ptr noundef %41, ptr noundef nonnull %7, i32 noundef 0) #6, !dbg !1237
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 324, !dbg !1238
  %43 = load float, ptr addrspace(271) %42, align 4, !dbg !1239
  %44 = fadd float %43, -2.000000e+01, !dbg !1240
  store float %44, ptr addrspace(271) %42, align 4, !dbg !1241
  %45 = call i32 @Rand_Range(i32 noundef 400) #6, !dbg !1242
  %46 = add i32 %45, -200, !dbg !1243
  %47 = sitofp i32 %46 to float, !dbg !1244
  store float %47, ptr addrspace(271) %40, align 8, !dbg !1245
  %48 = call i32 @Rand_Range(i32 noundef 400) #6, !dbg !1246
  %49 = add i32 %48, -200, !dbg !1247
  %50 = sitofp i32 %49 to float, !dbg !1248
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 328, !dbg !1249
  store float %50, ptr addrspace(271) %51, align 8, !dbg !1250
  br label %55, !dbg !1251

52:                                               ; preds = %29, %36
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 320, !dbg !1252
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1254
  call void @Vec3_Add(ptr noundef %54, ptr noundef nonnull %3, ptr noundef nonnull %4) #6, !dbg !1255
  br label %55

55:                                               ; preds = %38, %52, %31
  %56 = phi ptr [ %41, %38 ], [ %54, %52 ], [ %33, %31 ], !dbg !1256
  %57 = load i32, ptr %0, align 8, !dbg !1257
  %58 = call float @BtlCharApi_GetHeight(i32 noundef %57) #6, !dbg !1258
  %59 = fmul float %58, 5.000000e-01, !dbg !1259
  %60 = load float, ptr %20, align 4, !dbg !1260
  %61 = fsub float %60, %59, !dbg !1261
  store float %61, ptr %20, align 4, !dbg !1262, !DIAssignID !1263
    #dbg_assign(float %61, !1152, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1263, ptr %20, !DIExpression(), !1179)
  %62 = load i32, ptr addrspace(271) %10, align 8, !dbg !1264
  %63 = and i32 %62, -25, !dbg !1265
  store i32 %63, ptr addrspace(271) %10, align 8, !dbg !1266
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 320, !dbg !1267
  %65 = call float @Vec3_Length(ptr noundef %56) #6, !dbg !1268
  %66 = fcmp olt float %13, %65, !dbg !1269
  br i1 %66, label %67, label %70, !dbg !1270

67:                                               ; preds = %55
  %68 = call float @Vec3_Length(ptr noundef nonnull %2) #6, !dbg !1271
  %69 = fsub float %13, %68, !dbg !1272
    #dbg_value(float %69, !1166, !DIExpression(), !1273)
    #dbg_value(ptr %5, !1170, !DIExpression(), !1273)
    #dbg_value(ptr %4, !1171, !DIExpression(), !1273)
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %5, float noundef %69) #6, !dbg !1274
  call void @Vec3_Add(ptr noundef nonnull %56, ptr noundef nonnull %2, ptr noundef nonnull %4) #6, !dbg !1275
  br label %70, !dbg !1276

70:                                               ; preds = %67, %55
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false), !dbg !1277, !DIAssignID !1278
    #dbg_assign(i1 poison, !1158, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1278, ptr %8, !DIExpression(), !1179)
  %71 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !1279
  %p32fix.1 = addrspacecast ptr addrspace(271) %64 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %71, ptr noundef nonnull align 8 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !1280, !DIAssignID !1281
    #dbg_assign(i1 poison, !1158, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !1281, ptr %71, !DIExpression(), !1179)
  %72 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %8) #6, !dbg !1282
  %73 = icmp eq i32 %72, 0, !dbg !1284
  br i1 %73, label %84, label %74, !dbg !1285

74:                                               ; preds = %70
  %75 = load i32, ptr addrspace(271) %10, align 4, !dbg !1286
  %76 = or i32 %75, 8, !dbg !1288
  store i32 %76, ptr addrspace(271) %10, align 4, !dbg !1289
  %77 = call ptr @StgCol_GetHit() #6, !dbg !1290
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 64, !dbg !1292
  %79 = load i32, ptr %78, align 8, !dbg !1292
  %80 = icmp eq i32 %79, -1, !dbg !1293
  br i1 %80, label %84, label %81, !dbg !1294

81:                                               ; preds = %74
  %82 = load i32, ptr addrspace(271) %10, align 4, !dbg !1295
  %83 = or i32 %82, 16, !dbg !1297
  store i32 %83, ptr addrspace(271) %10, align 4, !dbg !1298
  br label %84, !dbg !1299

84:                                               ; preds = %74, %81, %70
  %85 = load i32, ptr %0, align 8, !dbg !1300
  %86 = call float @BtlCharApi_GetRadius(i32 noundef %85) #6, !dbg !1301
    #dbg_value(float %86, !1165, !DIExpression(), !1179)
  %87 = load i32, ptr %0, align 8, !dbg !1302
  %88 = call float @BtlCharApi_GetSpeed(i32 noundef %87) #6, !dbg !1303
  %89 = fmul float %88, 3.000000e+00, !dbg !1304
  %90 = fadd float %86, %89, !dbg !1305
    #dbg_value(float %90, !1165, !DIExpression(), !1179)
  %91 = load i32, ptr %0, align 8, !dbg !1306
  call void @BtlCharApi_GetVelocity(i32 noundef %91, ptr noundef nonnull %5) #6, !dbg !1307
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #6, !dbg !1308
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %5, float noundef %90) #6, !dbg !1309
  call void @Vec3_Add(ptr noundef nonnull %6, ptr noundef nonnull %2, ptr noundef nonnull %4) #6, !dbg !1310
  %92 = call float @Vec3_Length(ptr noundef nonnull %6) #6, !dbg !1311
  %93 = fcmp olt float %13, %92, !dbg !1312
  br i1 %93, label %94, label %97, !dbg !1313

94:                                               ; preds = %84
  %95 = call float @Vec3_Length(ptr noundef nonnull %2) #6, !dbg !1314
  %96 = fsub float %13, %95, !dbg !1315
    #dbg_value(float %96, !1172, !DIExpression(), !1316)
    #dbg_value(ptr %5, !1176, !DIExpression(), !1316)
    #dbg_value(ptr %4, !1177, !DIExpression(), !1316)
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %5, float noundef %96) #6, !dbg !1317
  call void @Vec3_Add(ptr noundef nonnull %6, ptr noundef nonnull %2, ptr noundef nonnull %4) #6, !dbg !1318
  br label %97, !dbg !1319

97:                                               ; preds = %94, %84
  %98 = load i32, ptr addrspace(271) %10, align 4, !dbg !1320
  %99 = and i32 %98, -5, !dbg !1321
  store i32 %99, ptr addrspace(271) %10, align 4, !dbg !1322
  %100 = load float, ptr %20, align 4, !dbg !1323
  %101 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1324
  store float %100, ptr %101, align 4, !dbg !1325, !DIAssignID !1326
    #dbg_assign(float %100, !1156, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1326, ptr %101, !DIExpression(), !1179)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %8, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false), !dbg !1327, !DIAssignID !1328
    #dbg_assign(i1 poison, !1158, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1328, ptr %8, !DIExpression(), !1179)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %71, ptr noundef nonnull align 8 dereferenceable(16) %6, i64 16, i1 false), !dbg !1329, !DIAssignID !1330
    #dbg_assign(i1 poison, !1158, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !1330, ptr %71, !DIExpression(), !1179)
  %102 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %8) #6, !dbg !1331
  %103 = icmp eq i32 %102, 0, !dbg !1333
  br i1 %103, label %107, label %104, !dbg !1334

104:                                              ; preds = %97
  %105 = load i32, ptr addrspace(271) %10, align 4, !dbg !1335
  %106 = or i32 %105, 4, !dbg !1337
  store i32 %106, ptr addrspace(271) %10, align 4, !dbg !1338
  br label %107, !dbg !1339

107:                                              ; preds = %104, %97
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !1340
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !1340
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1340
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1340
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1340
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1340
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1340
  ret void, !dbg !1341
}

; Function Attrs: noimplicitfloat
declare !dbg !1342 dso_local float @BtlStage_GetRadius() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1343 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1344 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1345 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1348 dso_local void @BtlStage_GetStartPlace(i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1351 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1352 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1353 dso_local float @BtlCharApi_GetSpeed(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1354 dso_local void @BtlCharApi_GetVelocity(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiMove_IsNear(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1355 {
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1366
    #dbg_assign(i1 poison, !1362, !DIExpression(), !1366, ptr %4, !DIExpression(), !1367)
  %5 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1368
    #dbg_assign(i1 poison, !1363, !DIExpression(), !1368, ptr %5, !DIExpression(), !1367)
    #dbg_value(ptr %0, !1359, !DIExpression(), !1367)
    #dbg_value(ptr %1, !1360, !DIExpression(), !1367)
    #dbg_value(i32 %2, !1361, !DIExpression(), !1367)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1369
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1370
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1371
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1372
    #dbg_value(ptr addrspace(271) %7, !1364, !DIExpression(), !1367)
  %8 = load i32, ptr %0, align 8, !dbg !1373
  call void @BtlCharApi_GetPos(i32 noundef %8, ptr noundef nonnull %4) #6, !dbg !1374
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef %1) #6, !dbg !1375
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 308, !dbg !1376
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1376
  %11 = icmp ne i32 %10, 1, !dbg !1378
  %12 = icmp ne i32 %2, 0
  %13 = or i1 %12, %11, !dbg !1379
  br i1 %13, label %14, label %16, !dbg !1379

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1380
  store float 0.000000e+00, ptr %15, align 4, !dbg !1382, !DIAssignID !1383
    #dbg_assign(float 0.000000e+00, !1363, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1383, ptr %15, !DIExpression(), !1367)
  br label %16, !dbg !1384

16:                                               ; preds = %3, %14
  %17 = call float @Vec3_Length(ptr noundef nonnull %5) #6, !dbg !1385
    #dbg_value(float %17, !1365, !DIExpression(), !1367)
  %18 = fcmp olt float %17, 2.000000e+01, !dbg !1386
  br i1 %18, label %25, label %19, !dbg !1388

19:                                               ; preds = %16
  %20 = load i32, ptr %0, align 8, !dbg !1389
  %21 = call float @BtlCharApi_GetSpeed(i32 noundef %20) #6, !dbg !1391
  %22 = fmul float %21, 5.000000e+00, !dbg !1392
  %23 = fcmp olt float %17, %22, !dbg !1393
  %24 = zext i1 %23 to i32, !dbg !1367
  br label %25, !dbg !1367

25:                                               ; preds = %19, %16
  %26 = phi i32 [ 1, %16 ], [ %24, %19 ], !dbg !1367
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1394
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1394
  ret i32 %26, !dbg !1395
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAiMove_BuildPath(ptr noundef %0) local_unnamed_addr #0 !dbg !1396 {
  %2 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1406
    #dbg_assign(i1 poison, !1401, !DIExpression(), !1406, ptr %2, !DIExpression(), !1407)
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1408
    #dbg_assign(i1 poison, !1402, !DIExpression(), !1408, ptr %3, !DIExpression(), !1407)
    #dbg_value(ptr %0, !1400, !DIExpression(), !1407)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1409
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1410
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1411
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1412
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1413
    #dbg_value(ptr addrspace(271) %6, !1403, !DIExpression(), !1407)
  %7 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1414
    #dbg_value(ptr addrspace(271) %7, !1405, !DIExpression(), !1407)
  %8 = load i32, ptr %0, align 8, !dbg !1415
  call void @BtlCharApi_GetPos(i32 noundef %8, ptr noundef nonnull %2) #6, !dbg !1416
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !1417
  call void @StgNav_FindPath(ptr noundef nonnull %2, ptr noundef nonnull %9, ptr noundef nonnull %5) #6, !dbg !1418
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 304, !dbg !1419
  store i32 60, ptr addrspace(271) %10, align 8, !dbg !1420
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 256, !dbg !1421
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !1421
  %13 = icmp sgt i32 %12, 0, !dbg !1423
  br i1 %13, label %14, label %19, !dbg !1424

14:                                               ; preds = %1
  %15 = getelementptr %struct.BtlAiMovePoint, ptr addrspace(271) %6, i32 %12, !dbg !1425
  %16 = getelementptr i8, ptr addrspace(271) %15, i32 -16, !dbg !1425
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1427
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef %17, ptr noundef nonnull %2) #6, !dbg !1428
  %18 = call float @Vec3_Length(ptr noundef nonnull %3) #6, !dbg !1429
  br label %19, !dbg !1430

19:                                               ; preds = %1, %14
  %20 = phi float [ %18, %14 ], [ 0.000000e+00, %1 ], !dbg !1407
  %21 = phi i32 [ 0, %14 ], [ 1, %1 ], !dbg !1407
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 336, !dbg !1407
  store float %20, ptr addrspace(271) %22, align 8, !dbg !1407
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1431
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1431
  ret i32 %21, !dbg !1432
}

; Function Attrs: noimplicitfloat
declare !dbg !1433 dso_local void @StgNav_FindPath(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 5) i32 @BtlAiMove_Check(ptr noundef %0) local_unnamed_addr #0 !dbg !1437 {
  %2 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1449
    #dbg_assign(i1 poison, !1401, !DIExpression(), !1449, ptr %2, !DIExpression(), !1450)
  %3 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1452
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1453
    #dbg_assign(i1 poison, !1362, !DIExpression(), !1453, ptr %4, !DIExpression(), !1454)
  %5 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1457
  %6 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1458
    #dbg_assign(i1 poison, !1362, !DIExpression(), !1458, ptr %6, !DIExpression(), !1459)
  %7 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1464
  %8 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1465
    #dbg_assign(i1 poison, !1440, !DIExpression(), !1465, ptr %8, !DIExpression(), !1466)
  %9 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1467
    #dbg_assign(i1 poison, !1441, !DIExpression(), !1467, ptr %9, !DIExpression(), !1466)
  %10 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1468
    #dbg_assign(i1 poison, !1442, !DIExpression(), !1468, ptr %10, !DIExpression(), !1466)
  %11 = alloca %struct.BtlAiSegment, align 8, !DIAssignID !1469
    #dbg_assign(i1 poison, !1443, !DIExpression(), !1469, ptr %11, !DIExpression(), !1466)
    #dbg_value(ptr %0, !1439, !DIExpression(), !1466)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #8, !dbg !1470
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #8, !dbg !1471
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #8, !dbg !1472
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #8, !dbg !1473
    #dbg_value(i32 0, !1444, !DIExpression(), !1466)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1474
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1475
    #dbg_value(ptr addrspace(271) %13, !1445, !DIExpression(), !1466)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1476
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1477
    #dbg_value(ptr addrspace(271) %15, !1446, !DIExpression(), !1466)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1478
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1479
    #dbg_value(ptr addrspace(271) %17, !1447, !DIExpression(), !1466)
  %18 = load i32, ptr %0, align 8, !dbg !1480
  %19 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %18) #6, !dbg !1481
    #dbg_value(i32 %19, !1448, !DIExpression(), !1466)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 304, !dbg !1482
  %21 = load i32, ptr addrspace(271) %20, align 8, !dbg !1482
  %22 = icmp sgt i32 %21, 0, !dbg !1484
  br i1 %22, label %23, label %25, !dbg !1485

23:                                               ; preds = %1
  %24 = add nsw i32 %21, -1, !dbg !1486
  store i32 %24, ptr addrspace(271) %20, align 8, !dbg !1488
  br label %25, !dbg !1489

25:                                               ; preds = %23, %1
  %26 = load i32, ptr addrspace(271) %15, align 4, !dbg !1490
  %27 = and i32 %26, 2, !dbg !1491
  %28 = icmp eq i32 %27, 0, !dbg !1492
  br i1 %28, label %93, label %29, !dbg !1493

29:                                               ; preds = %25
  %30 = and i32 %26, 8, !dbg !1494
  %31 = icmp eq i32 %30, 0, !dbg !1496
  br i1 %31, label %142, label %32, !dbg !1497

32:                                               ; preds = %29
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 256, !dbg !1498
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1498
  %35 = icmp eq i32 %34, 0, !dbg !1500
  br i1 %35, label %142, label %36, !dbg !1501

36:                                               ; preds = %32
  %37 = load i32, ptr %0, align 8, !dbg !1502
  call void @BtlCharApi_GetPos(i32 noundef %37, ptr noundef nonnull %8) #6, !dbg !1503
  %38 = load i32, ptr addrspace(271) %33, align 8, !dbg !1504
  %39 = icmp sgt i32 %38, 1, !dbg !1506
  br i1 %39, label %40, label %49, !dbg !1507

40:                                               ; preds = %36
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %11, ptr noundef nonnull align 8 dereferenceable(16) %8, i64 16, i1 false), !dbg !1508, !DIAssignID !1510
    #dbg_assign(i1 poison, !1443, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !1510, ptr %11, !DIExpression(), !1466)
  %41 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !1511
  %42 = addrspacecast ptr %41 to ptr addrspace(271), !dbg !1512
  %43 = getelementptr %struct.BtlAiMovePoint, ptr addrspace(271) %17, i32 %38, !dbg !1513
  %44 = getelementptr i8, ptr addrspace(271) %43, i32 -32, !dbg !1513
  %p32fix.2 = addrspacecast ptr addrspace(271) %42 to ptr
  %p32fix.3 = addrspacecast ptr addrspace(271) %44 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef align 8 dereferenceable(16) %p32fix.2, ptr noundef align 4 dereferenceable(16) %p32fix.3, i64 16, i1 false), !dbg !1514, !DIAssignID !1515
    #dbg_assign(i1 poison, !1443, !DIExpression(DW_OP_LLVM_fragment, 128, 128), !1515, ptr addrspace(271) %42, !DIExpression(), !1466)
  %45 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %11) #6, !dbg !1516
  %46 = icmp eq i32 %45, 0, !dbg !1517
    #dbg_value(i32 poison, !1444, !DIExpression(), !1466)
  br i1 %46, label %64, label %47, !dbg !1518

47:                                               ; preds = %40
  %48 = load i32, ptr addrspace(271) %33, align 4, !dbg !1519
  br label %49, !dbg !1518

49:                                               ; preds = %47, %36
  %50 = phi i32 [ %48, %47 ], [ %38, %36 ], !dbg !1519
  %51 = getelementptr %struct.BtlAiMovePoint, ptr addrspace(271) %17, i32 %50, !dbg !1520
  %52 = getelementptr i8, ptr addrspace(271) %51, i32 -16, !dbg !1520
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1521
    #dbg_assign(i1 poison, !1363, !DIExpression(), !1464, ptr %7, !DIExpression(), !1459)
    #dbg_value(ptr %0, !1359, !DIExpression(), !1459)
    #dbg_value(ptr %53, !1360, !DIExpression(), !1459)
    #dbg_value(i32 1, !1361, !DIExpression(), !1459)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !1522
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #8, !dbg !1523
    #dbg_value(ptr addrspace(271) %13, !1364, !DIExpression(), !1459)
  %54 = load i32, ptr %0, align 8, !dbg !1524
  call void @BtlCharApi_GetPos(i32 noundef %54, ptr noundef nonnull %6) #6, !dbg !1525
  call void @Vec3_Sub(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef %53) #6, !dbg !1526
  %55 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1527
  store float 0.000000e+00, ptr %55, align 4, !dbg !1528, !DIAssignID !1529
    #dbg_assign(float 0.000000e+00, !1363, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1529, ptr %55, !DIExpression(), !1459)
  %56 = call float @Vec3_Length(ptr noundef nonnull %7) #6, !dbg !1530
    #dbg_value(float %56, !1365, !DIExpression(), !1459)
  %57 = fcmp olt float %56, 2.000000e+01, !dbg !1531
  br i1 %57, label %58, label %59, !dbg !1532

58:                                               ; preds = %49
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !1533
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1533
  br label %64, !dbg !1534

59:                                               ; preds = %49
  %60 = load i32, ptr %0, align 8, !dbg !1535
  %61 = call float @BtlCharApi_GetSpeed(i32 noundef %60) #6, !dbg !1536
  %62 = fmul float %61, 5.000000e+00, !dbg !1537
  %63 = fcmp uge float %56, %62, !dbg !1538
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #8, !dbg !1533
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1533
  br i1 %63, label %79, label %64, !dbg !1539

64:                                               ; preds = %58, %59, %40
  %65 = load i32, ptr addrspace(271) %33, align 4, !dbg !1540
  %66 = add nsw i32 %65, -1, !dbg !1542
  store i32 %66, ptr addrspace(271) %33, align 4, !dbg !1543
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 372, !dbg !1544
  store i32 0, ptr addrspace(271) %67, align 4, !dbg !1545
  %68 = load i32, ptr addrspace(271) %33, align 4, !dbg !1546
  %69 = icmp eq i32 %68, 0, !dbg !1548
  br i1 %69, label %142, label %70, !dbg !1549

70:                                               ; preds = %64
  %71 = add nsw i32 %19, -31, !dbg !1550
  %72 = icmp ult i32 %71, 4, !dbg !1552
  br i1 %72, label %142, label %73, !dbg !1553

73:                                               ; preds = %70
  %74 = getelementptr %struct.BtlAiMovePoint, ptr addrspace(271) %17, i32 %68, !dbg !1554
  %75 = getelementptr i8, ptr addrspace(271) %74, i32 -16, !dbg !1554
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !1555
  call void @Vec3_Sub(ptr noundef nonnull %10, ptr noundef %76, ptr noundef nonnull %8) #6, !dbg !1556
  %77 = call float @Vec3_Length(ptr noundef nonnull %10) #6, !dbg !1557
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 336, !dbg !1558
  store float %77, ptr addrspace(271) %78, align 8, !dbg !1559
  br label %79, !dbg !1560

79:                                               ; preds = %73, %59
  %80 = load i32, ptr addrspace(271) %20, align 8, !dbg !1561
  %81 = icmp eq i32 %80, 0, !dbg !1563
  br i1 %81, label %82, label %92, !dbg !1564

82:                                               ; preds = %79
  %83 = load i32, ptr %0, align 8, !dbg !1565
  %84 = sext i32 %83 to i64, !dbg !1567
  %85 = getelementptr inbounds i32, ptr @gPortTarget, i64 %84, !dbg !1567
  %86 = load i32, ptr %85, align 4, !dbg !1567
  call void @BtlCharApi_GetPos(i32 noundef %86, ptr noundef nonnull %9) #6, !dbg !1568
  call void @Vec3_Sub(ptr noundef nonnull %10, ptr noundef nonnull %9, ptr noundef nonnull %16) #6, !dbg !1569
  %87 = call float @Vec3_Length(ptr noundef nonnull %10) #6, !dbg !1570
  %88 = fcmp ogt float %87, 5.000000e+01, !dbg !1572
  br i1 %88, label %89, label %92, !dbg !1573

89:                                               ; preds = %82
  %90 = call i32 @BtlAiMove_BuildPath(ptr noundef nonnull %0) #7, !dbg !1574
  %91 = icmp eq i32 %90, 0, !dbg !1577
  br i1 %91, label %92, label %142, !dbg !1578

92:                                               ; preds = %82, %89, %79
  br label %142, !dbg !1579

93:                                               ; preds = %25
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 320, !dbg !1580
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !1581
    #dbg_assign(i1 poison, !1363, !DIExpression(), !1457, ptr %5, !DIExpression(), !1454)
    #dbg_value(ptr %0, !1359, !DIExpression(), !1454)
    #dbg_value(ptr %95, !1360, !DIExpression(), !1454)
    #dbg_value(i32 0, !1361, !DIExpression(), !1454)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1582
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1583
    #dbg_value(ptr addrspace(271) %13, !1364, !DIExpression(), !1454)
  %96 = load i32, ptr %0, align 8, !dbg !1584
  call void @BtlCharApi_GetPos(i32 noundef %96, ptr noundef nonnull %4) #6, !dbg !1585
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef %95) #6, !dbg !1586
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 308, !dbg !1587
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1587
  %99 = icmp eq i32 %98, 1, !dbg !1588
  br i1 %99, label %102, label %100, !dbg !1589

100:                                              ; preds = %93
  %101 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1590
  store float 0.000000e+00, ptr %101, align 4, !dbg !1591, !DIAssignID !1592
    #dbg_assign(float 0.000000e+00, !1363, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1592, ptr %101, !DIExpression(), !1454)
  br label %102, !dbg !1593

102:                                              ; preds = %100, %93
  %103 = call float @Vec3_Length(ptr noundef nonnull %5) #6, !dbg !1594
    #dbg_value(float %103, !1365, !DIExpression(), !1454)
  %104 = fcmp olt float %103, 2.000000e+01, !dbg !1595
  br i1 %104, label %105, label %106, !dbg !1596

105:                                              ; preds = %102
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1597
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1597
  br label %111, !dbg !1598

106:                                              ; preds = %102
  %107 = load i32, ptr %0, align 8, !dbg !1599
  %108 = call float @BtlCharApi_GetSpeed(i32 noundef %107) #6, !dbg !1600
  %109 = fmul float %108, 5.000000e+00, !dbg !1601
  %110 = fcmp uge float %103, %109, !dbg !1602
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1597
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1597
  br i1 %110, label %117, label %111, !dbg !1603

111:                                              ; preds = %105, %106
  %112 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1604
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 12, !dbg !1607
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !1607
  %115 = and i32 %114, 1, !dbg !1608
  %116 = icmp eq i32 %115, 0, !dbg !1609
  br i1 %116, label %142, label %117, !dbg !1610

117:                                              ; preds = %111, %106
  %118 = load i32, ptr addrspace(271) %15, align 4, !dbg !1611
  %119 = and i32 %118, 8, !dbg !1613
  %120 = icmp eq i32 %119, 0, !dbg !1614
  br i1 %120, label %142, label %121, !dbg !1615

121:                                              ; preds = %117
  %122 = and i32 %118, 16, !dbg !1616
  %123 = icmp eq i32 %122, 0, !dbg !1618
  br i1 %123, label %128, label %124, !dbg !1619

124:                                              ; preds = %121
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 340, !dbg !1620
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !1620
  %127 = icmp eq i32 %126, 2, !dbg !1621
  br i1 %127, label %142, label %128, !dbg !1622

128:                                              ; preds = %124, %121
    #dbg_assign(i1 poison, !1402, !DIExpression(), !1452, ptr %3, !DIExpression(), !1450)
    #dbg_value(ptr %0, !1400, !DIExpression(), !1450)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1623
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1624
    #dbg_value(ptr addrspace(271) %17, !1403, !DIExpression(), !1450)
    #dbg_value(ptr addrspace(271) %13, !1405, !DIExpression(), !1450)
  %129 = load i32, ptr %0, align 8, !dbg !1625
  call void @BtlCharApi_GetPos(i32 noundef %129, ptr noundef nonnull %2) #6, !dbg !1626
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 512, !dbg !1627
  call void @StgNav_FindPath(ptr noundef nonnull %2, ptr noundef nonnull %130, ptr noundef nonnull %16) #6, !dbg !1628
  store i32 60, ptr addrspace(271) %20, align 8, !dbg !1629
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 256, !dbg !1630
  %132 = load i32, ptr addrspace(271) %131, align 8, !dbg !1630
  %133 = icmp sgt i32 %132, 0, !dbg !1631
  br i1 %133, label %136, label %134, !dbg !1632

134:                                              ; preds = %128
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 336, !dbg !1450
  store float 0.000000e+00, ptr addrspace(271) %135, align 8, !dbg !1450
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1633
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1633
  br label %142, !dbg !1634

136:                                              ; preds = %128
  %137 = getelementptr %struct.BtlAiMovePoint, ptr addrspace(271) %17, i32 %132, !dbg !1635
  %138 = getelementptr i8, ptr addrspace(271) %137, i32 -16, !dbg !1635
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !1636
  call void @Vec3_Sub(ptr noundef nonnull %3, ptr noundef %139, ptr noundef nonnull %2) #6, !dbg !1637
  %140 = call float @Vec3_Length(ptr noundef nonnull %3) #6, !dbg !1638
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 336, !dbg !1450
  store float %140, ptr addrspace(271) %141, align 8, !dbg !1450
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1633
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1633
  br label %142, !dbg !1639

142:                                              ; preds = %136, %134, %124, %117, %111, %89, %70, %64, %32, %29, %92
  %143 = phi i32 [ 0, %29 ], [ 0, %32 ], [ 1, %64 ], [ 4, %70 ], [ 3, %92 ], [ 0, %89 ], [ 2, %117 ], [ 2, %124 ], [ 1, %111 ], [ 3, %136 ], [ 0, %134 ], !dbg !1466
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #8, !dbg !1640
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #8, !dbg !1640
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #8, !dbg !1640
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #8, !dbg !1640
  ret i32 %143, !dbg !1641
}

; Function Attrs: noimplicitfloat
declare !dbg !1642 dso_local i32 @BtlCharApi_GetUnk974(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMove_Steer(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1643 {
  %4 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1678
    #dbg_assign(i1 poison, !1650, !DIExpression(), !1678, ptr %4, !DIExpression(), !1679)
  %5 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1680
    #dbg_assign(i1 poison, !1651, !DIExpression(), !1680, ptr %5, !DIExpression(), !1679)
  %6 = alloca %struct.BtlAiVec, align 8, !DIAssignID !1681
    #dbg_assign(i1 poison, !1652, !DIExpression(), !1681, ptr %6, !DIExpression(), !1679)
    #dbg_value(ptr %0, !1647, !DIExpression(), !1679)
    #dbg_value(ptr %1, !1648, !DIExpression(), !1679)
    #dbg_value(i32 %2, !1649, !DIExpression(), !1679)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1682
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !1683
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #8, !dbg !1684
    #dbg_value(i32 0, !1656, !DIExpression(), !1679)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1685
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1686
    #dbg_value(ptr addrspace(271) %8, !1657, !DIExpression(), !1679)
    #dbg_value(i32 0, !1658, !DIExpression(), !1679)
  %9 = load i32, ptr %0, align 8, !dbg !1687
  %10 = tail call ptr @BtlChar_Get(i32 noundef %9) #6, !dbg !1688
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1689
    #dbg_value(ptr addrspace(271) %11, !1659, !DIExpression(), !1679)
  %12 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1690
    #dbg_value(ptr addrspace(271) %12, !1671, !DIExpression(), !1679)
  %13 = load i32, ptr %0, align 8, !dbg !1691
    #dbg_value(i32 %13, !1670, !DIExpression(), !1679)
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1692
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1693
    #dbg_value(ptr addrspace(271) %15, !1653, !DIExpression(), !1679)
  %16 = load ptr addrspace(271), ptr addrspace(271) %12, align 8, !dbg !1694
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 164, !dbg !1695
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !1696
    #dbg_value(ptr addrspace(271) %18, !1669, !DIExpression(), !1679)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 904, !dbg !1697
  %20 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %13) #6, !dbg !1698
  %21 = getelementptr inbounds i8, ptr addrspace(271) %19, i32 %20, !dbg !1699
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !1700
    #dbg_value(i8 %22, !1655, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1679)
  %23 = load i32, ptr %0, align 8, !dbg !1701
  %24 = tail call i32 @BtlCharApi_TestFlag0F(i32 noundef %23) #6, !dbg !1702
    #dbg_value(i32 %24, !1672, !DIExpression(), !1679)
  %25 = load i32, ptr %0, align 8, !dbg !1703
  call void @BtlCharApi_GetPos(i32 noundef %25, ptr noundef nonnull %4) #6, !dbg !1704
  %26 = load i32, ptr %0, align 8, !dbg !1705
  %27 = sext i32 %26 to i64, !dbg !1706
  %28 = getelementptr inbounds i32, ptr @gPortTarget, i64 %27, !dbg !1706
  %29 = load i32, ptr %28, align 4, !dbg !1706
  call void @BtlCharApi_GetPos(i32 noundef %29, ptr noundef nonnull %6) #6, !dbg !1707
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1708
  %31 = load float, ptr %30, align 4, !dbg !1708
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1709
  %33 = load float, ptr %32, align 4, !dbg !1709
  %34 = fsub float %31, %33, !dbg !1710
    #dbg_value(float %34, !1673, !DIExpression(), !1679)
  call void @Vec3_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef nonnull %4) #6, !dbg !1711
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1712
  store float 0.000000e+00, ptr %35, align 4, !dbg !1713, !DIAssignID !1714
    #dbg_assign(float 0.000000e+00, !1651, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1714, ptr %35, !DIExpression(), !1679)
  %36 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1715
  store float 0.000000e+00, ptr %36, align 4, !dbg !1716, !DIAssignID !1717
    #dbg_assign(float 0.000000e+00, !1651, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1717, ptr %36, !DIExpression(), !1679)
  %37 = call float @Vec3_Length(ptr noundef nonnull %5) #6, !dbg !1718
    #dbg_value(float %37, !1674, !DIExpression(), !1679)
  %38 = load i32, ptr %0, align 8, !dbg !1719
  %39 = call float @BtlCharApi_GetRadius(i32 noundef %38) #6, !dbg !1721
  %40 = fcmp olt float %37, %39, !dbg !1722
  br i1 %40, label %41, label %44, !dbg !1723

41:                                               ; preds = %3
  %42 = load i32, ptr %0, align 8, !dbg !1724
  %43 = call float @BtlCharApi_GetRadius(i32 noundef %42) #6, !dbg !1726
    #dbg_value(float %43, !1674, !DIExpression(), !1679)
  br label %44, !dbg !1727

44:                                               ; preds = %41, %3
  %45 = phi float [ %43, %41 ], [ %37, %3 ], !dbg !1679
    #dbg_value(float %45, !1674, !DIExpression(), !1679)
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #6, !dbg !1728
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1092, !dbg !1729
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !1730
    #dbg_value(float %47, !1675, !DIExpression(), !1679)
  %48 = call float @Mathf_Cos(float noundef %47) #6, !dbg !1731
  %49 = load float, ptr %5, align 8, !dbg !1732
  %50 = fmul float %48, %49, !dbg !1733
  %51 = call float @Mathf_Sin(float noundef %47) #6, !dbg !1734
  %52 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1735
  %53 = load float, ptr %52, align 8, !dbg !1735
  %54 = fmul float %51, %53, !dbg !1736
  %55 = fsub float %50, %54, !dbg !1737
    #dbg_value(float %55, !1676, !DIExpression(), !1679)
  %56 = call float @Mathf_Sin(float noundef %47) #6, !dbg !1738
  %57 = load float, ptr %5, align 8, !dbg !1739
  %58 = fmul float %56, %57, !dbg !1740
  %59 = call float @Mathf_Cos(float noundef %47) #6, !dbg !1741
  %60 = load float, ptr %52, align 8, !dbg !1742
  %61 = fmul float %59, %60, !dbg !1743
  %62 = fadd float %58, %61, !dbg !1744
  %63 = fneg float %62, !dbg !1745
    #dbg_value(float %63, !1677, !DIExpression(), !1679)
  %64 = fcmp ogt float %55, 1.000000e+00, !dbg !1746
  br i1 %64, label %68, label %65, !dbg !1748

65:                                               ; preds = %44
  %66 = fcmp olt float %55, -1.000000e+00, !dbg !1749
  br i1 %66, label %67, label %68, !dbg !1751

67:                                               ; preds = %65
    #dbg_value(float -1.000000e+00, !1676, !DIExpression(), !1679)
  br label %68, !dbg !1752

68:                                               ; preds = %44, %65, %67
  %69 = phi float [ %55, %65 ], [ -1.000000e+00, %67 ], [ 1.000000e+00, %44 ], !dbg !1679
    #dbg_value(float %69, !1676, !DIExpression(), !1679)
  %70 = fcmp olt float %62, -1.000000e+00, !dbg !1754
  br i1 %70, label %74, label %71, !dbg !1756

71:                                               ; preds = %68
  %72 = fcmp ogt float %62, 1.000000e+00, !dbg !1757
  br i1 %72, label %73, label %74, !dbg !1759

73:                                               ; preds = %71
    #dbg_value(float -1.000000e+00, !1677, !DIExpression(), !1679)
  br label %74, !dbg !1760

74:                                               ; preds = %68, %71, %73
  %75 = phi float [ %63, %71 ], [ -1.000000e+00, %73 ], [ 1.000000e+00, %68 ], !dbg !1679
    #dbg_value(float %75, !1677, !DIExpression(), !1679)
  %76 = load i32, ptr %0, align 8, !dbg !1762
  %77 = call i32 @BtlCharApi_IsClose(i32 noundef %76) #6, !dbg !1764
  %78 = icmp ne i32 %77, 0, !dbg !1765
  %79 = icmp ne i32 %24, 0
  %80 = select i1 %78, i1 true, i1 %79, !dbg !1766
  %81 = select i1 %80, i32 0, i32 2
    #dbg_value(i32 %81, !1656, !DIExpression(), !1679)
    #dbg_value(i32 poison, !1658, !DIExpression(), !1679)
  %82 = icmp eq i32 %2, 0, !dbg !1767
  br i1 %82, label %83, label %98, !dbg !1769

83:                                               ; preds = %74
  %84 = fcmp olt float %34, -3.000000e+01, !dbg !1770
  br i1 %84, label %85, label %94, !dbg !1773

85:                                               ; preds = %83
  %86 = icmp eq i32 %24, 0, !dbg !1774
  br i1 %86, label %92, label %87, !dbg !1777

87:                                               ; preds = %85
  %88 = load float, ptr %32, align 4, !dbg !1778
  %89 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1779
  %90 = load float, ptr %89, align 4, !dbg !1779
  %91 = fcmp olt float %88, %90, !dbg !1780
  br i1 %91, label %98, label %92, !dbg !1781

92:                                               ; preds = %87, %85
  %93 = or disjoint i32 %81, 2048, !dbg !1782
    #dbg_value(i32 %93, !1656, !DIExpression(), !1679)
  br label %98, !dbg !1784

94:                                               ; preds = %83
  %95 = fcmp ogt float %34, 3.000000e+01, !dbg !1785
  br i1 %95, label %96, label %98, !dbg !1787

96:                                               ; preds = %94
  %97 = or disjoint i32 %81, 4096, !dbg !1788
    #dbg_value(i32 %97, !1656, !DIExpression(), !1679)
  br label %98, !dbg !1790

98:                                               ; preds = %92, %87, %96, %94, %74
  %99 = phi i32 [ %93, %92 ], [ %81, %87 ], [ %97, %96 ], [ %81, %94 ], [ %81, %74 ], !dbg !1679
    #dbg_value(i32 %99, !1656, !DIExpression(), !1679)
  %100 = load i32, ptr addrspace(271) %15, align 4, !dbg !1791
  %101 = and i32 %100, 4, !dbg !1793
  %102 = icmp ne i32 %101, 0, !dbg !1794
  %103 = and i32 %99, 4096
  %104 = icmp eq i32 %103, 0
  %105 = select i1 %102, i1 %104, i1 false, !dbg !1795
  %106 = or i32 %99, 2048, !dbg !1795
  %107 = select i1 %105, i32 %106, i32 %99, !dbg !1795
    #dbg_value(i32 %107, !1656, !DIExpression(), !1679)
    #dbg_value(i32 poison, !1658, !DIExpression(), !1679)
  %108 = load i32, ptr %0, align 8, !dbg !1796
  %109 = call i32 @BtlCharApi_TestFlag0F(i32 noundef %108) #6, !dbg !1798
  %110 = icmp eq i32 %109, 0, !dbg !1799
  br i1 %110, label %124, label %111, !dbg !1800

111:                                              ; preds = %98
  %112 = load i32, ptr %0, align 8, !dbg !1801
  %113 = sext i32 %112 to i64, !dbg !1802
  %114 = getelementptr inbounds i32, ptr @gPortTarget, i64 %113, !dbg !1802
  %115 = load i32, ptr %114, align 4, !dbg !1802
  %116 = call i32 @BtlCharApi_TestFlag0F(i32 noundef %115) #6, !dbg !1803
  %117 = icmp eq i32 %116, 0, !dbg !1804
  br i1 %117, label %118, label %124, !dbg !1805

118:                                              ; preds = %111
  %119 = load float, ptr %32, align 4, !dbg !1806
  %120 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1809
  %121 = load float, ptr %120, align 4, !dbg !1809
  %122 = fcmp ogt float %119, %121, !dbg !1810
  br i1 %122, label %123, label %124, !dbg !1811

123:                                              ; preds = %118
    #dbg_value(i32 %106, !1656, !DIExpression(), !1679)
  br label %124, !dbg !1812

124:                                              ; preds = %118, %123, %111, %98
  %125 = phi i32 [ %107, %111 ], [ %106, %123 ], [ %107, %118 ], [ %107, %98 ], !dbg !1679
    #dbg_value(i32 %125, !1656, !DIExpression(), !1679)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !1814
  %127 = load float, ptr addrspace(271) %126, align 8, !dbg !1814
  %128 = fcmp olt float %45, %127, !dbg !1816
  %129 = icmp eq i32 %2, 1
  %130 = and i1 %129, %128, !dbg !1817
  br i1 %130, label %131, label %137, !dbg !1817

131:                                              ; preds = %124
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 308, !dbg !1818
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !1818
  %134 = icmp ult i32 %133, 2, !dbg !1819
  br i1 %134, label %135, label %137, !dbg !1820

135:                                              ; preds = %131
    #dbg_value(float 0.000000e+00, !1677, !DIExpression(), !1679)
  %136 = or i32 %125, 16, !dbg !1821
    #dbg_value(i32 %136, !1656, !DIExpression(), !1679)
    #dbg_value(float 0.000000e+00, !1676, !DIExpression(), !1679)
  br label %137, !dbg !1823

137:                                              ; preds = %135, %131, %124
  %138 = phi i32 [ %136, %135 ], [ %125, %131 ], [ %125, %124 ], !dbg !1679
  %139 = phi float [ 0.000000e+00, %135 ], [ %69, %131 ], [ %69, %124 ], !dbg !1679
  %140 = phi float [ 0.000000e+00, %135 ], [ %75, %131 ], [ %75, %124 ], !dbg !1679
    #dbg_value(float %140, !1677, !DIExpression(), !1679)
    #dbg_value(float %139, !1676, !DIExpression(), !1679)
    #dbg_value(i32 %138, !1656, !DIExpression(), !1679)
  %141 = load i32, ptr %0, align 8, !dbg !1824
  %142 = call i32 @BtlCharApi_IsClose(i32 noundef %141) #6, !dbg !1826
  %143 = icmp ne i32 %142, 0, !dbg !1827
  %144 = and i32 %138, 2048
  %145 = icmp eq i32 %144, 0
  %146 = select i1 %143, i1 %145, i1 false, !dbg !1828
  br i1 %146, label %147, label %157, !dbg !1828

147:                                              ; preds = %137
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 308, !dbg !1829
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1829
  %150 = icmp ugt i32 %149, 1, !dbg !1834
  %151 = or i32 %138, 512
  %152 = select i1 %150, i32 %151, i32 %138, !dbg !1835
    #dbg_value(i32 %152, !1656, !DIExpression(), !1679)
  %153 = call float @llvm.fabs.f32(float %139), !dbg !1836
  %154 = call float @llvm.fabs.f32(float %140), !dbg !1838
  %155 = fcmp ogt float %153, %154, !dbg !1839
  br i1 %155, label %157, label %156, !dbg !1840

156:                                              ; preds = %147
    #dbg_value(float 0.000000e+00, !1676, !DIExpression(), !1679)
  br label %157

157:                                              ; preds = %147, %156, %137
  %158 = phi i32 [ %138, %137 ], [ %152, %156 ], [ %152, %147 ], !dbg !1679
  %159 = phi float [ %139, %137 ], [ 0.000000e+00, %156 ], [ %139, %147 ], !dbg !1679
  %160 = phi float [ %140, %137 ], [ %140, %156 ], [ 0.000000e+00, %147 ], !dbg !1679
  %161 = icmp eq i8 %22, 11, !dbg !1841
  %162 = select i1 %80, i32 2, i32 0
    #dbg_value(i32 %162, !1658, !DIExpression(), !1679)
  %163 = select i1 %161, i32 0, i32 %162, !dbg !1843
    #dbg_value(i32 %163, !1658, !DIExpression(), !1679)
    #dbg_value(float %160, !1677, !DIExpression(), !1679)
    #dbg_value(float %159, !1676, !DIExpression(), !1679)
    #dbg_value(i32 %158, !1656, !DIExpression(), !1679)
  call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef %158, i32 noundef %163, i32 noundef 0, i16 noundef 0, float noundef %159, float noundef %160) #6, !dbg !1844
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #8, !dbg !1845
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !1845
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1845
  ret void, !dbg !1846
}

; Function Attrs: noimplicitfloat
declare !dbg !1847 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1851 dso_local i32 @BtlCharApi_TestFlag0F(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1852 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1855 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1856 dso_local i32 @BtlCharApi_IsClose(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1857 dso_local void @BtlAiPad_Set(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i16 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMove_Hold(ptr noundef %0) local_unnamed_addr #0 !dbg !1860 {
    #dbg_value(ptr %0, !1862, !DIExpression(), !1871)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1872
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1873
    #dbg_value(ptr addrspace(271) %3, !1863, !DIExpression(), !1871)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1874
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1875
    #dbg_value(ptr addrspace(271) %5, !1864, !DIExpression(), !1871)
    #dbg_value(float 0.000000e+00, !1865, !DIExpression(), !1871)
  %6 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1876
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 8, !dbg !1877
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 164, !dbg !1878
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1879
    #dbg_value(ptr addrspace(271) %9, !1867, !DIExpression(), !1871)
  %10 = load i32, ptr %0, align 8, !dbg !1880
  %11 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %10) #6, !dbg !1881
    #dbg_value(i32 %11, !1870, !DIExpression(), !1871)
    #dbg_value(i32 2, !1868, !DIExpression(), !1871)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 340, !dbg !1882
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1882
  %14 = icmp eq i32 %13, 2, !dbg !1884
  %15 = select i1 %14, i32 514, i32 2, !dbg !1885
    #dbg_value(i32 %15, !1868, !DIExpression(), !1871)
  %16 = load i32, ptr addrspace(271) %5, align 8, !dbg !1886
  %17 = shl i32 %16, 9, !dbg !1888
  %18 = and i32 %17, 2048, !dbg !1888
  %19 = or disjoint i32 %18, %15, !dbg !1888
    #dbg_value(i32 %19, !1868, !DIExpression(), !1871)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 904, !dbg !1889
  %21 = getelementptr inbounds i8, ptr addrspace(271) %20, i32 %11, !dbg !1890
  %22 = load i8, ptr addrspace(271) %21, align 1, !dbg !1891
    #dbg_value(i8 %22, !1869, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1871)
    #dbg_value(float 0.000000e+00, !1866, !DIExpression(), !1871)
  %23 = icmp eq i8 %22, 10, !dbg !1892
  %24 = select i1 %23, float -1.000000e+00, float 0.000000e+00, !dbg !1894
    #dbg_value(float %24, !1865, !DIExpression(), !1871)
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef %19, i32 noundef 0, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef %24) #6, !dbg !1895
  ret void, !dbg !1896
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMove_Init(ptr noundef initializes((48, 52)) %0) local_unnamed_addr #0 !dbg !1897 {
    #dbg_value(ptr %0, !1899, !DIExpression(), !1900)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1901
  store i32 1, ptr %2, align 8, !dbg !1902
  tail call void @BtlAiMove_Start(ptr noundef %0) #7, !dbg !1903
  ret void, !dbg !1904
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMove_Start(ptr noundef %0) local_unnamed_addr #0 !dbg !1905 {
    #dbg_value(ptr %0, !1907, !DIExpression(), !1916)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1917
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1918
    #dbg_value(ptr addrspace(271) %3, !1908, !DIExpression(), !1916)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1919
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1920
    #dbg_value(ptr addrspace(271) %5, !1909, !DIExpression(), !1916)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1921
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1921
  %8 = getelementptr %struct.BtlAiSeqEntry, ptr addrspace(271) %3, i32 %7, !dbg !1922
    #dbg_value(ptr addrspace(271) %8, !1910, !DIExpression(), !1916)
  %9 = getelementptr i8, ptr addrspace(271) %8, i32 16, !dbg !1923
  %10 = load i8, ptr addrspace(271) %9, align 4, !dbg !1923
    #dbg_value(i8 %10, !1924, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1928)
    #dbg_value(i32 10, !1927, !DIExpression(), !1928)
  %11 = sdiv i8 %10, 10, !dbg !1930
  %12 = sext i8 %11 to i32, !dbg !1930
    #dbg_value(i32 %12, !1912, !DIExpression(), !1916)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !1931
  tail call void @BtlAiPad_Clear(ptr noundef nonnull %13, i32 noundef 0) #6, !dbg !1932
  %14 = add nsw i32 %12, -1, !dbg !1933
  %15 = icmp ult i32 %14, 2, !dbg !1933
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 340
  br i1 %15, label %19, label %17, !dbg !1933

17:                                               ; preds = %1
  %18 = load i32, ptr addrspace(271) %16, align 4, !dbg !1935
  br label %20, !dbg !1933

19:                                               ; preds = %1
    #dbg_label(!1913, !1936)
  store i32 %12, ptr addrspace(271) %16, align 4, !dbg !1937
  br label %20, !dbg !1938

20:                                               ; preds = %17, %19
  %21 = phi i32 [ %18, %17 ], [ %12, %19 ], !dbg !1935
  %22 = load i8, ptr addrspace(271) %9, align 4, !dbg !1939
    #dbg_value(i8 %22, !1940, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1944)
    #dbg_value(i32 10, !1943, !DIExpression(), !1944)
  %23 = srem i8 %22, 10, !dbg !1946
  %24 = sext i8 %23 to i32, !dbg !1946
    #dbg_value(i32 %24, !1912, !DIExpression(), !1916)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 308, !dbg !1947
  store i32 %24, ptr addrspace(271) %25, align 4, !dbg !1948
  %26 = tail call i32 @BtlAiMove_PickDir(ptr noundef nonnull %0, i32 noundef %21) #7, !dbg !1949
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 344, !dbg !1950
  store i32 %26, ptr addrspace(271) %27, align 8, !dbg !1951
  %28 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !1952
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 4, !dbg !1953
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !1954
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 336, !dbg !1955
  store float %30, ptr addrspace(271) %31, align 8, !dbg !1956
  %32 = load i32, ptr addrspace(271) %3, align 8, !dbg !1957
  %33 = and i32 %32, -3, !dbg !1958
  store i32 %33, ptr addrspace(271) %3, align 8, !dbg !1959
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 372, !dbg !1960
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !1961
  tail call void @BtlAiMove_CalcTarget(ptr noundef nonnull %0) #7, !dbg !1962
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1963
  store i32 2, ptr addrspace(271) %35, align 8, !dbg !1964
  tail call void @BtlAiMove_Run(ptr noundef nonnull %0) #7, !dbg !1965
  ret void, !dbg !1966
}

; Function Attrs: noimplicitfloat
declare !dbg !1967 dso_local void @BtlAiPad_Clear(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMove_Run(ptr noundef %0) local_unnamed_addr #0 !dbg !1971 {
    #dbg_value(ptr %0, !1973, !DIExpression(), !1977)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1978
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1979
    #dbg_value(ptr addrspace(271) %3, !1974, !DIExpression(), !1977)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !1980
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1981
    #dbg_value(ptr addrspace(271) %5, !1975, !DIExpression(), !1977)
    #dbg_value(ptr addrspace(271) poison, !1976, !DIExpression(), !1977)
  %6 = tail call i32 @BtlAiMove_Check(ptr noundef %0) #7, !dbg !1982
  switch i32 %6, label %52 [
    i32 0, label %7
    i32 1, label %9
    i32 2, label %11
    i32 3, label %41
    i32 4, label %51
  ], !dbg !1983

7:                                                ; preds = %1
  tail call void @BtlAiMove_CalcTarget(ptr noundef %0) #7, !dbg !1984
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1986
  store i32 1, ptr addrspace(271) %8, align 4, !dbg !1987
  br label %53, !dbg !1988

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1989
  store i32 3, ptr addrspace(271) %10, align 4, !dbg !1990
  br label %53, !dbg !1991

11:                                               ; preds = %1
  %12 = load i32, ptr addrspace(271) %5, align 4, !dbg !1992
  %13 = and i32 %12, -3, !dbg !1993
  store i32 %13, ptr addrspace(271) %5, align 4, !dbg !1994
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !1995
  tail call void @BtlAiPad_Clear(ptr noundef nonnull %14, i32 noundef 1) #6, !dbg !1996
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 308, !dbg !1997
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1997
  %17 = icmp eq i32 %16, 0, !dbg !1999
  br i1 %17, label %18, label %38, !dbg !2000

18:                                               ; preds = %11
    #dbg_value(ptr %0, !1862, !DIExpression(), !2001)
    #dbg_value(ptr addrspace(271) %3, !1863, !DIExpression(), !2001)
    #dbg_value(ptr addrspace(271) %5, !1864, !DIExpression(), !2001)
    #dbg_value(float 0.000000e+00, !1865, !DIExpression(), !2001)
  %19 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2004
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !2005
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 164, !dbg !2006
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2007
    #dbg_value(ptr addrspace(271) %22, !1867, !DIExpression(), !2001)
  %23 = load i32, ptr %0, align 8, !dbg !2008
  %24 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %23) #6, !dbg !2009
    #dbg_value(i32 %24, !1870, !DIExpression(), !2001)
    #dbg_value(i32 2, !1868, !DIExpression(), !2001)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 340, !dbg !2010
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !2010
  %27 = icmp eq i32 %26, 2, !dbg !2011
  %28 = select i1 %27, i32 514, i32 2, !dbg !2012
    #dbg_value(i32 %28, !1868, !DIExpression(), !2001)
  %29 = load i32, ptr addrspace(271) %5, align 8, !dbg !2013
  %30 = shl i32 %29, 9, !dbg !2014
  %31 = and i32 %30, 2048, !dbg !2014
  %32 = or disjoint i32 %31, %28, !dbg !2014
    #dbg_value(i32 %32, !1868, !DIExpression(), !2001)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 904, !dbg !2015
  %34 = getelementptr inbounds i8, ptr addrspace(271) %33, i32 %24, !dbg !2016
  %35 = load i8, ptr addrspace(271) %34, align 1, !dbg !2017
    #dbg_value(i8 %35, !1869, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2001)
    #dbg_value(float 0.000000e+00, !1866, !DIExpression(), !2001)
  %36 = icmp eq i8 %35, 10, !dbg !2018
  %37 = select i1 %36, float -1.000000e+00, float 0.000000e+00, !dbg !2019
    #dbg_value(float %37, !1865, !DIExpression(), !2001)
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef %32, i32 noundef 0, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef %37) #6, !dbg !2020
  br label %53, !dbg !2021

38:                                               ; preds = %11
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 320, !dbg !2022
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !2024
  tail call void @BtlAiMove_Steer(ptr noundef nonnull %0, ptr noundef %40, i32 noundef 1) #7, !dbg !2025
  br label %53

41:                                               ; preds = %1
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !2026
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !2027
    #dbg_value(ptr addrspace(271) %43, !1976, !DIExpression(), !1977)
  %44 = load i32, ptr addrspace(271) %5, align 4, !dbg !2028
  %45 = or i32 %44, 2, !dbg !2029
  store i32 %45, ptr addrspace(271) %5, align 4, !dbg !2030
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 256, !dbg !2031
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !2031
  %48 = getelementptr %struct.BtlAiMovePoint, ptr addrspace(271) %43, i32 %47, !dbg !2032
  %49 = getelementptr i8, ptr addrspace(271) %48, i32 -16, !dbg !2032
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !2033
  tail call void @BtlAiMove_Steer(ptr noundef %0, ptr noundef %50, i32 noundef 0) #7, !dbg !2034
  br label %53, !dbg !2035

51:                                               ; preds = %1
  tail call void @BtlAiPad_Set(ptr noundef %0, i32 noundef 0, i32 noundef 0, i32 noundef 2048, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #6, !dbg !2036
  br label %53, !dbg !2037

52:                                               ; preds = %1
  unreachable

53:                                               ; preds = %18, %38, %51, %41, %9, %7
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 348, !dbg !2038
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !2038
  %56 = and i32 %55, 1, !dbg !2040
  %57 = icmp eq i32 %56, 0, !dbg !2041
  br i1 %57, label %62, label %58, !dbg !2042

58:                                               ; preds = %53
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2043
  store i32 3, ptr addrspace(271) %59, align 4, !dbg !2045
  %60 = load i32, ptr addrspace(271) %54, align 4, !dbg !2046
  %61 = and i32 %60, -2, !dbg !2047
  store i32 %61, ptr addrspace(271) %54, align 4, !dbg !2048
  br label %62, !dbg !2049

62:                                               ; preds = %58, %53
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 372, !dbg !2050
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !2052
  %65 = add nsw i32 %64, 1, !dbg !2053
  store i32 %65, ptr addrspace(271) %63, align 4, !dbg !2054
  %66 = icmp sgt i32 %64, 59, !dbg !2055
  br i1 %66, label %67, label %69, !dbg !2056

67:                                               ; preds = %62
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2057
  store i32 3, ptr addrspace(271) %68, align 4, !dbg !2059
  br label %69, !dbg !2060

69:                                               ; preds = %67, %62
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 308, !dbg !2061
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !2061
  %72 = icmp eq i32 %71, 4, !dbg !2063
  br i1 %72, label %73, label %82, !dbg !2064

73:                                               ; preds = %69
  %74 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2065
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 4, !dbg !2068
  %76 = load float, ptr addrspace(271) %75, align 4, !dbg !2068
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2069
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !2069
  %79 = fcmp olt float %76, %78, !dbg !2070
  br i1 %79, label %80, label %82, !dbg !2071

80:                                               ; preds = %73
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2072
  store i32 3, ptr addrspace(271) %81, align 4, !dbg !2074
  br label %82, !dbg !2075

82:                                               ; preds = %73, %80, %69
  ret void, !dbg !2076
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAiMove_End(ptr noundef %0) local_unnamed_addr #0 !dbg !2077 {
    #dbg_value(ptr %0, !2079, !DIExpression(), !2084)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2085
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2086
    #dbg_value(ptr addrspace(271) %3, !2080, !DIExpression(), !2084)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2087
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 8, !dbg !2088
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 164, !dbg !2089
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2090
    #dbg_value(ptr addrspace(271) %7, !2081, !DIExpression(), !2084)
  %8 = load i32, ptr %0, align 8, !dbg !2091
  %9 = tail call i32 @BtlCharApi_GetUnk974(i32 noundef %8) #6, !dbg !2092
    #dbg_value(i32 %9, !2082, !DIExpression(), !2084)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 904, !dbg !2093
  %11 = getelementptr inbounds i8, ptr addrspace(271) %10, i32 %9, !dbg !2094
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !2095
    #dbg_value(i8 %12, !2083, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !2084)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 616, !dbg !2096
  tail call void @BtlAiPad_Clear(ptr noundef nonnull %13, i32 noundef 1) #6, !dbg !2097
  %14 = icmp eq i8 %12, 10, !dbg !2098
  br i1 %14, label %15, label %16, !dbg !2100

15:                                               ; preds = %1
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 2, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #6, !dbg !2101
  br label %16, !dbg !2103

16:                                               ; preds = %15, %1
  %17 = add nsw i32 %9, -31, !dbg !2104
  %18 = icmp ult i32 %17, 4, !dbg !2106
  br i1 %18, label %19, label %20, !dbg !2107

19:                                               ; preds = %16
  tail call void @BtlAiPad_Set(ptr noundef nonnull %0, i32 noundef 2048, i32 noundef 0, i32 noundef 0, i16 noundef 0, float noundef 0.000000e+00, float noundef 0.000000e+00) #6, !dbg !2108
  br label %20, !dbg !2110

20:                                               ; preds = %19, %16
  %21 = icmp eq i8 %12, 0, !dbg !2111
  br i1 %21, label %22, label %26, !dbg !2113

22:                                               ; preds = %20
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2114
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2116
  %25 = add nsw i32 %24, -1, !dbg !2117
  store i32 %25, ptr addrspace(271) %23, align 4, !dbg !2118
  br label %26, !dbg !2119

26:                                               ; preds = %22, %20
  ret void, !dbg !2120
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryAiAudit(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2121 {
    #dbg_value(i32 %0, !2125, !DIExpression(), !2158)
    #dbg_value(i32 %1, !2126, !DIExpression(), !2158)
    #dbg_value(i32 %2, !2127, !DIExpression(), !2158)
  %4 = load ptr addrspace(271), ptr @gBtlAi, align 4, !dbg !2159
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2161
  %6 = icmp ugt i32 %0, 15, !dbg !2162
  %7 = or i1 %6, %5, !dbg !2162
  br i1 %7, label %33, label %8, !dbg !2162

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2163
  %10 = getelementptr inbounds nuw %struct.BtlAiWork, ptr addrspace(271) %9, i32 %0, !dbg !2164
    #dbg_value(ptr addrspace(271) %10, !2128, !DIExpression(), !2158)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 616, !dbg !2165
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !2166
    #dbg_value(i32 %12, !2129, !DIExpression(), !2167)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 908, !dbg !2168
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2169
    #dbg_value(i32 %14, !2131, !DIExpression(), !2167)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 124, !dbg !2170
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2171
    #dbg_value(i32 %16, !2132, !DIExpression(), !2167)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !2172
  %18 = load i32, ptr addrspace(271) %17, align 8, !dbg !2173
    #dbg_value(i32 %18, !2133, !DIExpression(), !2167)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !2174
  %20 = load i32, ptr addrspace(271) %19, align 8, !dbg !2175
    #dbg_value(i32 %20, !2134, !DIExpression(), !2167)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !2176
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2177
    #dbg_value(i32 %22, !2135, !DIExpression(), !2167)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2178
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2179
    #dbg_value(i32 %24, !2136, !DIExpression(), !2167)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 8, !dbg !2180
  %26 = load i32, ptr addrspace(271) %25, align 8, !dbg !2181
    #dbg_value(i32 %26, !2137, !DIExpression(), !2167)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !2182
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 8, !dbg !2182
  %29 = icmp ne ptr addrspace(271) %28, null, !dbg !2183
  %30 = zext i1 %29 to i32, !dbg !2184
    #dbg_value(i32 %30, !2138, !DIExpression(), !2167)
    #dbg_value(i32 %0, !2139, !DIExpression(), !2167)
    #dbg_value(i32 %2, !2140, !DIExpression(), !2167)
    #dbg_value(i32 %1, !2141, !DIExpression(), !2167)
    #dbg_value(ptr @.str, !2142, !DIExpression(), !2167)
  %31 = tail call ptr @__acrt_iob_func(i32 noundef 2) #6, !dbg !2185
    #dbg_value(ptr %31, !2144, !DIExpression(), !2167)
  %32 = tail call i32 (ptr, ptr, ...) @fprintf(ptr noundef %31, ptr noundef nonnull @.str, i32 noundef %1, i32 noundef %2, i32 noundef %0, i32 noundef %30, i32 noundef %26, i32 noundef %24, i32 noundef %22, i32 noundef %20, i32 noundef %18, i32 noundef %16, i32 noundef %14, i32 noundef %12) #6, !dbg !2186
  br label %33, !dbg !2187

33:                                               ; preds = %3, %8
  ret void, !dbg !2188
}

; Function Attrs: noimplicitfloat
declare !dbg !2189 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2192 dso_local i32 @fprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #5

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!38, !39, !40, !41, !42, !43, !44}
!llvm.ident = !{!45}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 798, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/battle/btl_ai_mgr.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 1008, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 126)
!7 = distinct !DICompileUnit(language: DW_LANG_C89, file: !8, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !9, globals: !37, splitDebugInlining: false, nameTableKind: None)
!8 = !DIFile(filename: "/src/src/battle/btl_ai_mgr.c", directory: "/src")
!9 = !{!10, !14, !16, !18, !29}
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !12, line: 13, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!13 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !15)
!15 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !17)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiVec", file: !20, line: 21, baseType: !21)
!20 = !DIFile(filename: "include/battle/btl_ai.h", directory: "/src")
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiVec", file: !20, line: 16, size: 128, align: 64, elements: !22)
!22 = !{!23, !26, !27, !28}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !21, file: !20, line: 17, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !25)
!25 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !21, file: !20, line: 18, baseType: !24, size: 32, offset: 32)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !21, file: !20, line: 19, baseType: !24, size: 32, offset: 64)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !21, file: !20, line: 20, baseType: !24, size: 32, offset: 96)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMovePoint", file: !20, line: 30, baseType: !31)
!31 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMovePoint", file: !20, line: 25, size: 128, elements: !32)
!32 = !{!33, !34, !35, !36}
!33 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !31, file: !20, line: 26, baseType: !24, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !31, file: !20, line: 27, baseType: !24, size: 32, offset: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !31, file: !20, line: 28, baseType: !24, size: 32, offset: 64)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !31, file: !20, line: 29, baseType: !24, size: 32, offset: 96)
!37 = !{!0}
!38 = !{i32 7, !"Dwarf Version", i32 4}
!39 = !{i32 2, !"Debug Info Version", i32 3}
!40 = !{i32 1, !"wchar_size", i32 2}
!41 = !{i32 8, !"PIC Level", i32 2}
!42 = !{i32 7, !"uwtable", i32 2}
!43 = !{i32 1, !"MaxTLSAlign", i32 65536}
!44 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!45 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!46 = distinct !DISubprogram(name: "BtlAiMgr_Reset", scope: !2, file: !2, line: 113, type: !47, scopeLine: 113, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !49, keyInstructions: true)
!47 = !DISubroutineType(types: !48)
!48 = !{null}
!49 = !{!50, !210}
!50 = !DILocalVariable(name: "s", scope: !46, file: !2, line: 114, type: !51)
!51 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiWork", file: !20, line: 162, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiWork", file: !20, line: 148, size: 10496, elements: !54)
!54 = !{!55, !56, !57, !58, !59, !63, !67, !68, !69, !104, !144, !160, !175}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !53, file: !20, line: 149, baseType: !16, size: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !53, file: !20, line: 150, baseType: !16, size: 32, offset: 32)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !53, file: !20, line: 151, baseType: !16, size: 32, offset: 64)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !53, file: !20, line: 152, baseType: !16, size: 32, offset: 96)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !53, file: !20, line: 153, baseType: !60, size: 64, offset: 128)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 64, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 2)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "param", scope: !53, file: !20, line: 154, baseType: !64, size: 32, offset: 192)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !65, size: 32)
!65 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !66)
!66 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !53, file: !20, line: 155, baseType: !60, size: 64, offset: 224)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !53, file: !20, line: 156, baseType: !16, size: 32, offset: 288)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !53, file: !20, line: 157, baseType: !70, size: 1216, offset: 320)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeq", file: !20, line: 63, baseType: !71)
!71 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeq", file: !20, line: 41, size: 1216, elements: !72)
!72 = !{!73, !74, !75, !76, !77, !78, !91, !92, !93, !95, !96, !97, !98, !99, !100, !101, !102, !103}
!73 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !71, file: !20, line: 42, baseType: !16, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !71, file: !20, line: 44, baseType: !16, size: 32, offset: 32)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !71, file: !20, line: 46, baseType: !16, size: 32, offset: 64)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "stepCount", scope: !71, file: !20, line: 47, baseType: !16, size: 32, offset: 96)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !71, file: !20, line: 48, baseType: !16, size: 32, offset: 128)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "stack", scope: !71, file: !20, line: 50, baseType: !79, size: 512, offset: 160)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !80, size: 512, elements: !89)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSeqEntry", file: !20, line: 38, baseType: !81)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSeqEntry", file: !20, line: 33, size: 64, elements: !82)
!82 = !{!83, !84, !85}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !81, file: !20, line: 34, baseType: !14, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !81, file: !20, line: 36, baseType: !11, size: 8, offset: 32)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "pad05", scope: !81, file: !20, line: 37, baseType: !86, size: 24, offset: 40)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 24, elements: !87)
!87 = !{!88}
!88 = !DISubrange(count: 3)
!89 = !{!90}
!90 = !DISubrange(count: 8)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !71, file: !20, line: 51, baseType: !16, size: 32, offset: 672)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !71, file: !20, line: 52, baseType: !16, size: 32, offset: 704)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !71, file: !20, line: 53, baseType: !94, size: 96, offset: 736)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 96, elements: !87)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "ruleSet", scope: !71, file: !20, line: 54, baseType: !16, size: 32, offset: 832)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !71, file: !20, line: 55, baseType: !60, size: 64, offset: 864)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "dirX", scope: !71, file: !20, line: 56, baseType: !24, size: 32, offset: 928)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "dirZ", scope: !71, file: !20, line: 57, baseType: !24, size: 32, offset: 960)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk7C", scope: !71, file: !20, line: 58, baseType: !16, size: 32, offset: 992)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !71, file: !20, line: 59, baseType: !16, size: 32, offset: 1024)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !71, file: !20, line: 60, baseType: !16, size: 32, offset: 1056)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "threshold", scope: !71, file: !20, line: 61, baseType: !16, size: 32, offset: 1088)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !71, file: !20, line: 62, baseType: !94, size: 96, offset: 1120)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "move", scope: !53, file: !20, line: 158, baseType: !105, size: 3392, offset: 1536)
!105 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMoveWork", file: !20, line: 95, baseType: !106)
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMoveWork", file: !20, line: 77, size: 3392, elements: !107)
!107 = !{!108, !112, !116, !125, !126, !127, !128, !130, !131, !132, !133, !134, !135, !139, !140}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !106, file: !20, line: 78, baseType: !109, size: 160)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 160, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 5)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unk014", scope: !106, file: !20, line: 81, baseType: !113, size: 96, offset: 160)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 96, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 12)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !106, file: !20, line: 82, baseType: !117, size: 2080, offset: 256)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMovePath", file: !20, line: 74, baseType: !118)
!118 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMovePath", file: !20, line: 71, size: 2080, elements: !119)
!119 = !{!120, !124}
!120 = !DIDerivedType(tag: DW_TAG_member, name: "pts", scope: !118, file: !20, line: 72, baseType: !121, size: 2048)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 2048, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 16)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !118, file: !20, line: 73, baseType: !16, size: 32, offset: 2048)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unk124", scope: !106, file: !20, line: 83, baseType: !113, size: 96, offset: 2336)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "pathTimer", scope: !106, file: !20, line: 84, baseType: !16, size: 32, offset: 2432)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !106, file: !20, line: 85, baseType: !16, size: 32, offset: 2464)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !106, file: !20, line: 86, baseType: !129, size: 64, offset: 2496)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 64, elements: !89)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !106, file: !20, line: 87, baseType: !19, size: 128, align: 64, offset: 2560)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "remain", scope: !106, file: !20, line: 88, baseType: !24, size: 32, offset: 2688)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !106, file: !20, line: 89, baseType: !16, size: 32, offset: 2720)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !106, file: !20, line: 90, baseType: !16, size: 32, offset: 2752)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !106, file: !20, line: 91, baseType: !16, size: 32, offset: 2784)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unk160", scope: !106, file: !20, line: 92, baseType: !136, size: 160, offset: 2816)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 160, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 20)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "stuckTimer", scope: !106, file: !20, line: 93, baseType: !16, size: 32, offset: 2976)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk178", scope: !106, file: !20, line: 94, baseType: !141, size: 384, offset: 3008)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 384, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 48)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "out", scope: !53, file: !20, line: 159, baseType: !145, size: 704, offset: 4928)
!145 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiOutput", file: !20, line: 109, baseType: !146)
!146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiOutput", file: !20, line: 99, size: 704, elements: !147)
!147 = !{!148, !149, !150, !151, !155, !156, !157, !158, !159}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "buttons", scope: !146, file: !20, line: 100, baseType: !14, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "stickX", scope: !146, file: !20, line: 101, baseType: !24, size: 32, offset: 32)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "stickY", scope: !146, file: !20, line: 102, baseType: !24, size: 32, offset: 64)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "toggle", scope: !146, file: !20, line: 103, baseType: !152, size: 448, offset: 96)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 448, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 14)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "toggle44", scope: !146, file: !20, line: 104, baseType: !16, size: 32, offset: 544)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !146, file: !20, line: 105, baseType: !16, size: 32, offset: 576)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !146, file: !20, line: 106, baseType: !16, size: 32, offset: 608)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !146, file: !20, line: 107, baseType: !16, size: 32, offset: 640)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !146, file: !20, line: 108, baseType: !16, size: 32, offset: 672)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !53, file: !20, line: 160, baseType: !161, size: 320, offset: 5632)
!161 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiStatus", file: !20, line: 122, baseType: !162)
!162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiStatus", file: !20, line: 112, size: 320, elements: !163)
!163 = !{!164, !167, !168, !169, !170, !171, !172, !173, !174}
!164 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !162, file: !20, line: 113, baseType: !165, size: 64)
!165 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !12, line: 20, baseType: !166)
!166 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !162, file: !20, line: 114, baseType: !16, size: 32, offset: 64)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "oppClass", scope: !162, file: !20, line: 115, baseType: !16, size: 32, offset: 96)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "oppAction", scope: !162, file: !20, line: 116, baseType: !16, size: 32, offset: 128)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !162, file: !20, line: 117, baseType: !16, size: 32, offset: 160)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "timer18", scope: !162, file: !20, line: 118, baseType: !16, size: 32, offset: 192)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "timer1C", scope: !162, file: !20, line: 119, baseType: !16, size: 32, offset: 224)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "timer20", scope: !162, file: !20, line: 120, baseType: !16, size: 32, offset: 256)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !162, file: !20, line: 121, baseType: !16, size: 32, offset: 288)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "plan", scope: !53, file: !20, line: 161, baseType: !176, size: 4544, offset: 5952)
!176 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiPlan", file: !20, line: 145, baseType: !177)
!177 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiPlan", file: !20, line: 125, size: 4544, elements: !178)
!178 = !{!179, !180, !181, !182, !183, !184, !190, !191, !193, !197, !198, !199, !200, !201, !202, !206}
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !177, file: !20, line: 126, baseType: !16, size: 32)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !177, file: !20, line: 127, baseType: !16, size: 32, offset: 32)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !177, file: !20, line: 128, baseType: !16, size: 32, offset: 64)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "cond", scope: !177, file: !20, line: 129, baseType: !16, size: 32, offset: 96)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "condNo", scope: !177, file: !20, line: 130, baseType: !16, size: 32, offset: 128)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "rolls", scope: !177, file: !20, line: 134, baseType: !185, size: 512, offset: 160)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !186, size: 512, elements: !89)
!186 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !177, file: !20, line: 131, size: 64, elements: !187)
!187 = !{!188, !189}
!188 = !DIDerivedType(tag: DW_TAG_member, name: "roll", scope: !186, file: !20, line: 132, baseType: !16, size: 32)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !186, file: !20, line: 133, baseType: !16, size: 32, offset: 32)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !177, file: !20, line: 135, baseType: !16, size: 32, offset: 672)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !177, file: !20, line: 136, baseType: !192, size: 112, offset: 704)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 112, elements: !153)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unk66", scope: !177, file: !20, line: 137, baseType: !194, size: 496, offset: 816)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 496, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 62)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "cooldown", scope: !177, file: !20, line: 138, baseType: !16, size: 32, offset: 1312)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "ruleNo", scope: !177, file: !20, line: 139, baseType: !65, size: 8, offset: 1344)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unkA9", scope: !177, file: !20, line: 140, baseType: !65, size: 8, offset: 1352)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unkAA", scope: !177, file: !20, line: 141, baseType: !65, size: 8, offset: 1360)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unkAB", scope: !177, file: !20, line: 142, baseType: !65, size: 8, offset: 1368)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "scratch", scope: !177, file: !20, line: 143, baseType: !203, size: 3136, offset: 1376)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 3136, elements: !204)
!204 = !{!205}
!205 = !DISubrange(count: 392)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk234", scope: !177, file: !20, line: 144, baseType: !207, size: 32, offset: 4512)
!207 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 32, elements: !208)
!208 = !{!209}
!209 = !DISubrange(count: 4)
!210 = !DILocalVariable(name: "i", scope: !46, file: !2, line: 115, type: !16)
!211 = !DILocation(line: 117, column: 9, scope: !212)
!212 = distinct !DILexicalBlock(scope: !46, file: !2, line: 117, column: 9)
!213 = !DILocation(line: 117, column: 17, scope: !212)
!214 = !DILocation(line: 117, column: 23, scope: !212)
!215 = !DILocation(line: 117, column: 23, scope: !212, atomGroup: 1, atomRank: 2)
!216 = !DILocation(line: 117, column: 23, scope: !212, atomGroup: 1, atomRank: 1)
!217 = !DILocation(line: 118, column: 21, scope: !218)
!218 = distinct !DILexicalBlock(scope: !219, file: !2, line: 118, column: 13)
!219 = distinct !DILexicalBlock(scope: !212, file: !2, line: 117, column: 28)
!220 = !DILocation(line: 118, column: 26, scope: !218, atomGroup: 2, atomRank: 2)
!221 = !DILocation(line: 118, column: 26, scope: !218, atomGroup: 2, atomRank: 1)
!222 = !DILocation(line: 119, column: 23, scope: !223)
!223 = distinct !DILexicalBlock(scope: !218, file: !2, line: 118, column: 32)
!224 = !DILocation(line: 119, column: 13, scope: !223)
!225 = !DILocation(line: 120, column: 13, scope: !223)
!226 = !DILocation(line: 120, column: 26, scope: !223, atomGroup: 3, atomRank: 1)
!227 = !DILocation(line: 123, column: 14, scope: !46)
!228 = !DILocation(line: 121, column: 9, scope: !223)
!229 = !DILocation(line: 0, scope: !46)
!230 = !DILocation(line: 123, column: 22, scope: !46)
!231 = !DILocation(line: 123, column: 5, scope: !46)
!232 = !DILocation(line: 124, column: 16, scope: !233)
!233 = distinct !DILexicalBlock(scope: !234, file: !2, line: 124, column: 13)
!234 = distinct !DILexicalBlock(scope: !235, file: !2, line: 123, column: 57)
!235 = distinct !DILexicalBlock(scope: !46, file: !2, line: 123, column: 5)
!236 = !DILocation(line: 124, column: 22, scope: !233)
!237 = !DILocation(line: 124, column: 22, scope: !233, atomGroup: 7, atomRank: 2)
!238 = !DILocation(line: 124, column: 22, scope: !233, atomGroup: 7, atomRank: 1)
!239 = !DILocation(line: 125, column: 20, scope: !240)
!240 = distinct !DILexicalBlock(scope: !241, file: !2, line: 125, column: 17)
!241 = distinct !DILexicalBlock(scope: !233, file: !2, line: 124, column: 27)
!242 = !DILocation(line: 125, column: 26, scope: !240, atomGroup: 8, atomRank: 2)
!243 = !DILocation(line: 125, column: 26, scope: !240, atomGroup: 8, atomRank: 1)
!244 = !DILocation(line: 126, column: 27, scope: !245)
!245 = distinct !DILexicalBlock(scope: !240, file: !2, line: 125, column: 32)
!246 = !DILocation(line: 126, column: 17, scope: !245)
!247 = !DILocation(line: 127, column: 26, scope: !245, atomGroup: 9, atomRank: 1)
!248 = !DILocation(line: 123, column: 34, scope: !235)
!249 = !DILocation(line: 128, column: 13, scope: !245)
!250 = !DILocation(line: 123, column: 53, scope: !235, atomGroup: 10, atomRank: 2)
!251 = !DILocation(line: 123, column: 30, scope: !235, atomGroup: 5, atomRank: 1)
!252 = !DILocation(line: 123, column: 5, scope: !46, atomGroup: 6, atomRank: 1)
!253 = distinct !{!253, !231, !254}
!254 = !DILocation(line: 130, column: 5, scope: !46)
!255 = !DILocation(line: 131, column: 5, scope: !46)
!256 = !DILocation(line: 133, column: 9, scope: !257)
!257 = distinct !DILexicalBlock(scope: !258, file: !2, line: 132, column: 29)
!258 = distinct !DILexicalBlock(scope: !46, file: !2, line: 132, column: 5)
!259 = !DILocation(line: 136, column: 21, scope: !260)
!260 = distinct !DILexicalBlock(scope: !46, file: !2, line: 136, column: 5)
!261 = !DILocation(line: 136, column: 19, scope: !260, atomGroup: 68, atomRank: 2)
!262 = !DILocation(line: 136, column: 5, scope: !46, atomGroup: 69, atomRank: 1)
!263 = !DILocation(line: 137, column: 9, scope: !264)
!264 = distinct !DILexicalBlock(scope: !260, file: !2, line: 136, column: 56)
!265 = !DILocation(line: 136, column: 52, scope: !260, atomGroup: 20, atomRank: 2)
!266 = !DILocation(line: 136, column: 19, scope: !260, atomGroup: 18, atomRank: 2)
!267 = !DILocation(line: 136, column: 40, scope: !260, atomGroup: 18, atomRank: 1)
!268 = !DILocation(line: 136, column: 5, scope: !46, atomGroup: 19, atomRank: 1)
!269 = distinct !{!269, !270, !271}
!270 = !DILocation(line: 136, column: 5, scope: !46)
!271 = !DILocation(line: 138, column: 5, scope: !46)
!272 = !DILocation(line: 140, column: 1, scope: !46, atomGroup: 22, atomRank: 1)
!273 = !DISubprogram(name: "Heap_Free", scope: !274, file: !274, line: 24, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!274 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!275 = !DISubroutineType(types: !276)
!276 = !{null, !277}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!278 = !DISubprogram(name: "AiThink_BindData", scope: !2, file: !2, line: 90, type: !279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!279 = !DISubroutineType(types: !280)
!280 = !{null, !16}
!281 = !DISubprogram(name: "AiThink_ResetSide", scope: !2, file: !2, line: 91, type: !282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!282 = !DISubroutineType(types: !283)
!283 = !{null, !16, !16}
!284 = !DISubprogram(name: "BtlChar_GetCount", scope: !2, file: !2, line: 60, type: !285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!285 = !DISubroutineType(types: !286)
!286 = !{!16}
!287 = distinct !DISubprogram(name: "BtlAiMgr_ResetSide", scope: !2, file: !2, line: 143, type: !279, scopeLine: 143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !288, keyInstructions: true)
!288 = !{!289}
!289 = !DILocalVariable(name: "side", arg: 1, scope: !287, file: !2, line: 143, type: !16)
!290 = !DILocation(line: 0, scope: !287)
!291 = !DILocation(line: 144, column: 5, scope: !287)
!292 = !DILocation(line: 145, column: 1, scope: !287, atomGroup: 1, atomRank: 1)
!293 = distinct !DISubprogram(name: "BtlAiMgr_Init", scope: !2, file: !2, line: 148, type: !47, scopeLine: 148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !294, keyInstructions: true)
!294 = !{!295, !299}
!295 = !DILocalVariable(name: "__r2l1", scope: !296, file: !2, line: 150, type: !166)
!296 = distinct !DILexicalBlock(scope: !297, file: !2, line: 150, column: 10)
!297 = distinct !DILexicalBlock(scope: !298, file: !2, line: 149, column: 22)
!298 = distinct !DILexicalBlock(scope: !293, file: !2, line: 149, column: 9)
!299 = !DILocalVariable(name: "__r2l2", scope: !296, file: !2, line: 150, type: !300)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !301, size: 32)
!301 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAi", file: !20, line: 196, baseType: !302)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAi", file: !20, line: 181, size: 168192, elements: !303)
!303 = !{!304, !339, !340, !341, !342, !344, !345, !346}
!304 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !302, file: !20, line: 182, baseType: !305, size: 32)
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !306, size: 32)
!306 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiData", file: !20, line: 178, baseType: !307)
!307 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiData", file: !20, line: 172, size: 2624, elements: !308)
!308 = !{!309, !313, !332, !335}
!309 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !307, file: !20, line: 173, baseType: !310, size: 1312)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 1312, elements: !311)
!311 = !{!312}
!312 = !DISubrange(count: 41)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "act", scope: !307, file: !20, line: 174, baseType: !314, size: 32, offset: 1312)
!314 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !315, size: 32)
!315 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiActTable", file: !20, line: 169, baseType: !316)
!316 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiActTable", file: !20, line: 165, size: 7248, elements: !317)
!317 = !{!318, !322, !328}
!318 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !316, file: !20, line: 166, baseType: !319, size: 5184)
!319 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 5184, elements: !320)
!320 = !{!321}
!321 = !DISubrange(count: 648)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "seqFlags", scope: !316, file: !20, line: 167, baseType: !323, size: 2048, offset: 5184)
!323 = !DICompositeType(tag: DW_TAG_array_type, baseType: !324, size: 2048, elements: !326)
!324 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !325)
!325 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!326 = !{!327}
!327 = !DISubrange(count: 128)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "actClass", scope: !316, file: !20, line: 168, baseType: !329, size: 8, offset: 7232)
!329 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 8, elements: !330)
!330 = !{!331}
!331 = !DISubrange(count: 1)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "rules", scope: !307, file: !20, line: 175, baseType: !333, size: 256, offset: 1344)
!333 = !DICompositeType(tag: DW_TAG_array_type, baseType: !334, size: 256, elements: !89)
!334 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !307, file: !20, line: 176, baseType: !336, size: 1024, offset: 1600)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 1024, elements: !337)
!337 = !{!338}
!338 = !DISubrange(count: 32)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !302, file: !20, line: 183, baseType: !24, size: 32, offset: 32)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "radiusSum", scope: !302, file: !20, line: 184, baseType: !24, size: 32, offset: 64)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "sight", scope: !302, file: !20, line: 185, baseType: !16, size: 32, offset: 96)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !302, file: !20, line: 192, baseType: !343, size: 167936, offset: 128)
!343 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 167936, elements: !122)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !302, file: !20, line: 193, baseType: !16, size: 32, offset: 168064)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !302, file: !20, line: 194, baseType: !16, size: 32, offset: 168096)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "unkA58", scope: !302, file: !20, line: 195, baseType: !60, size: 64, offset: 168128)
!347 = !DILocation(line: 149, column: 9, scope: !298)
!348 = !DILocation(line: 149, column: 16, scope: !298, atomGroup: 1, atomRank: 2)
!349 = !DILocation(line: 149, column: 16, scope: !298, atomGroup: 1, atomRank: 1)
!350 = !DILocation(line: 0, scope: !296)
!351 = !DILocation(line: 150, column: 81, scope: !296, atomGroup: 3, atomRank: 3)
!352 = !DILocation(line: 150, column: 81, scope: !296, atomGroup: 3, atomRank: 2)
!353 = !DILocation(line: 150, column: 79, scope: !296, atomGroup: 4, atomRank: 1)
!354 = !DILocation(line: 150, column: 121, scope: !296)
!355 = !DILocation(line: 151, column: 5, scope: !297)
!356 = !DILocation(line: 152, column: 5, scope: !293)
!357 = !DILocation(line: 153, column: 1, scope: !293, atomGroup: 5, atomRank: 1)
!358 = !DISubprogram(name: "Heap_Alloc", scope: !274, file: !274, line: 23, type: !359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!359 = !DISubroutineType(types: !360)
!360 = !{!277, !16, !14, !16, !16}
!361 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 46, type: !362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!362 = !DISubroutineType(types: !363)
!363 = !{!277, !277, !16, !14}
!364 = distinct !DISubprogram(name: "BtlAiMgr_Term", scope: !2, file: !2, line: 156, type: !47, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !365, keyInstructions: true)
!365 = !{!366}
!366 = !DILocalVariable(name: "s", scope: !364, file: !2, line: 157, type: !51)
!367 = !DILocation(line: 159, column: 9, scope: !368)
!368 = distinct !DILexicalBlock(scope: !364, file: !2, line: 159, column: 9)
!369 = !DILocation(line: 159, column: 17, scope: !368)
!370 = !DILocation(line: 159, column: 23, scope: !368)
!371 = !DILocation(line: 159, column: 23, scope: !368, atomGroup: 1, atomRank: 2)
!372 = !DILocation(line: 159, column: 23, scope: !368, atomGroup: 1, atomRank: 1)
!373 = !DILocation(line: 160, column: 21, scope: !374)
!374 = distinct !DILexicalBlock(scope: !375, file: !2, line: 160, column: 13)
!375 = distinct !DILexicalBlock(scope: !368, file: !2, line: 159, column: 28)
!376 = !DILocation(line: 160, column: 26, scope: !374, atomGroup: 2, atomRank: 2)
!377 = !DILocation(line: 160, column: 26, scope: !374, atomGroup: 2, atomRank: 1)
!378 = !DILocation(line: 161, column: 23, scope: !379)
!379 = distinct !DILexicalBlock(scope: !374, file: !2, line: 160, column: 32)
!380 = !DILocation(line: 161, column: 13, scope: !379)
!381 = !DILocation(line: 162, column: 13, scope: !379)
!382 = !DILocation(line: 162, column: 26, scope: !379, atomGroup: 3, atomRank: 1)
!383 = !DILocation(line: 165, column: 14, scope: !364)
!384 = !DILocation(line: 163, column: 9, scope: !379)
!385 = !DILocation(line: 165, column: 22, scope: !364)
!386 = !DILocation(line: 0, scope: !364)
!387 = !DILocation(line: 165, column: 5, scope: !364, atomGroup: 74, atomRank: 1)
!388 = !DILocation(line: 166, column: 16, scope: !389)
!389 = distinct !DILexicalBlock(scope: !390, file: !2, line: 166, column: 13)
!390 = distinct !DILexicalBlock(scope: !391, file: !2, line: 165, column: 57)
!391 = distinct !DILexicalBlock(scope: !364, file: !2, line: 165, column: 5)
!392 = !DILocation(line: 166, column: 22, scope: !389)
!393 = !DILocation(line: 166, column: 22, scope: !389, atomGroup: 7, atomRank: 2)
!394 = !DILocation(line: 166, column: 22, scope: !389, atomGroup: 7, atomRank: 1)
!395 = !DILocation(line: 167, column: 20, scope: !396)
!396 = distinct !DILexicalBlock(scope: !397, file: !2, line: 167, column: 17)
!397 = distinct !DILexicalBlock(scope: !389, file: !2, line: 166, column: 27)
!398 = !DILocation(line: 167, column: 26, scope: !396, atomGroup: 8, atomRank: 2)
!399 = !DILocation(line: 167, column: 26, scope: !396, atomGroup: 8, atomRank: 1)
!400 = !DILocation(line: 168, column: 27, scope: !401)
!401 = distinct !DILexicalBlock(scope: !396, file: !2, line: 167, column: 32)
!402 = !DILocation(line: 168, column: 17, scope: !401)
!403 = !DILocation(line: 169, column: 26, scope: !401, atomGroup: 9, atomRank: 1)
!404 = !DILocation(line: 165, column: 34, scope: !391)
!405 = !DILocation(line: 170, column: 13, scope: !401)
!406 = !DILocation(line: 165, column: 53, scope: !391, atomGroup: 10, atomRank: 2)
!407 = !DILocation(line: 165, column: 30, scope: !391, atomGroup: 5, atomRank: 1)
!408 = !DILocation(line: 165, column: 5, scope: !364, atomGroup: 6, atomRank: 1)
!409 = distinct !{!409, !410, !411}
!410 = !DILocation(line: 165, column: 5, scope: !364)
!411 = !DILocation(line: 172, column: 5, scope: !364)
!412 = !DILocation(line: 173, column: 16, scope: !413, atomGroup: 12, atomRank: 2)
!413 = distinct !DILexicalBlock(scope: !364, file: !2, line: 173, column: 9)
!414 = !DILocation(line: 173, column: 16, scope: !413, atomGroup: 12, atomRank: 1)
!415 = !DILocation(line: 174, column: 19, scope: !416)
!416 = distinct !DILexicalBlock(scope: !413, file: !2, line: 173, column: 22)
!417 = !DILocation(line: 174, column: 9, scope: !416)
!418 = !DILocation(line: 175, column: 16, scope: !416, atomGroup: 13, atomRank: 1)
!419 = !DILocation(line: 176, column: 5, scope: !416)
!420 = !DILocation(line: 177, column: 1, scope: !364, atomGroup: 14, atomRank: 1)
!421 = distinct !DISubprogram(name: "BtlAiMgr_BuildRates", scope: !2, file: !2, line: 180, type: !422, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !425, keyInstructions: true)
!422 = !DISubroutineType(types: !423)
!423 = !{null, !424}
!424 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!425 = !{!426, !427, !428, !429}
!426 = !DILocalVariable(name: "s", arg: 1, scope: !421, file: !2, line: 180, type: !424)
!427 = !DILocalVariable(name: "tbl", scope: !421, file: !2, line: 181, type: !64)
!428 = !DILocalVariable(name: "i", scope: !421, file: !2, line: 182, type: !16)
!429 = !DILocalVariable(name: "r", scope: !430, file: !2, line: 185, type: !16)
!430 = distinct !DILexicalBlock(scope: !431, file: !2, line: 184, column: 30)
!431 = distinct !DILexicalBlock(scope: !421, file: !2, line: 184, column: 5)
!432 = !DILocation(line: 0, scope: !421)
!433 = !DILocation(line: 181, column: 31, scope: !421)
!434 = !DILocation(line: 181, column: 39, scope: !421)
!435 = !DILocation(line: 181, column: 45, scope: !421)
!436 = !DILocation(line: 181, column: 56, scope: !421)
!437 = !DILocation(line: 181, column: 31, scope: !421, atomGroup: 1, atomRank: 2)
!438 = !DILocation(line: 184, column: 5, scope: !421, atomGroup: 76, atomRank: 1)
!439 = !DILocation(line: 187, column: 9, scope: !430)
!440 = !DILocation(line: 187, column: 25, scope: !430, atomGroup: 5, atomRank: 1)
!441 = !DILocation(line: 188, column: 13, scope: !430, atomGroup: 6, atomRank: 2)
!442 = !DILocation(line: 0, scope: !430)
!443 = !DILocation(line: 189, column: 15, scope: !444, atomGroup: 7, atomRank: 2)
!444 = distinct !DILexicalBlock(scope: !430, file: !2, line: 189, column: 13)
!445 = !DILocation(line: 189, column: 15, scope: !444, atomGroup: 7, atomRank: 1)
!446 = !DILocation(line: 190, column: 31, scope: !447, atomGroup: 8, atomRank: 3)
!447 = distinct !DILexicalBlock(scope: !444, file: !2, line: 189, column: 22)
!448 = !DILocation(line: 190, column: 31, scope: !447, atomGroup: 8, atomRank: 2)
!449 = !DILocation(line: 190, column: 29, scope: !447, atomGroup: 8, atomRank: 1)
!450 = !DILocation(line: 191, column: 9, scope: !447)
!451 = !DILocation(line: 184, column: 26, scope: !431, atomGroup: 9, atomRank: 2)
!452 = !DILocation(line: 184, column: 19, scope: !431, atomGroup: 3, atomRank: 1)
!453 = !DILocation(line: 184, column: 5, scope: !421, atomGroup: 4, atomRank: 1)
!454 = distinct !{!454, !455, !456}
!455 = !DILocation(line: 184, column: 5, scope: !421)
!456 = !DILocation(line: 192, column: 5, scope: !421)
!457 = !DILocation(line: 193, column: 1, scope: !421, atomGroup: 11, atomRank: 1)
!458 = !DISubprogram(name: "AiThink_FindBasicColumn", scope: !2, file: !2, line: 87, type: !459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!459 = !DISubroutineType(types: !460)
!460 = !{!16, !16, !16}
!461 = !DISubprogram(name: "BtlAi_GetPairRate", scope: !20, file: !20, line: 212, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!462 = !DISubroutineType(types: !463)
!463 = !{!16, !424, !14, !16, !464, !464, !16}
!464 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!465 = distinct !DISubprogram(name: "BtlAiMgr_GetType", scope: !2, file: !2, line: 196, type: !466, scopeLine: 196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !468, keyInstructions: true)
!466 = !DISubroutineType(types: !467)
!467 = !{!16, !16}
!468 = !{!469}
!469 = !DILocalVariable(name: "side", arg: 1, scope: !465, file: !2, line: 196, type: !16)
!470 = !DILocation(line: 0, scope: !465)
!471 = !DILocation(line: 197, column: 12, scope: !465)
!472 = !DILocation(line: 197, column: 31, scope: !465)
!473 = !DILocation(line: 197, column: 31, scope: !465, atomGroup: 1, atomRank: 2)
!474 = !DILocation(line: 197, column: 5, scope: !465, atomGroup: 1, atomRank: 1)
!475 = distinct !DISubprogram(name: "BtlAiMgr_SetType", scope: !2, file: !2, line: 201, type: !282, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !476, keyInstructions: true)
!476 = !{!477, !478, !479}
!477 = !DILocalVariable(name: "side", arg: 1, scope: !475, file: !2, line: 201, type: !16)
!478 = !DILocalVariable(name: "aiType", arg: 2, scope: !475, file: !2, line: 201, type: !16)
!479 = !DILocalVariable(name: "s", scope: !475, file: !2, line: 202, type: !51)
!480 = !DILocation(line: 0, scope: !475)
!481 = !DILocation(line: 202, column: 37, scope: !475)
!482 = !DILocation(line: 202, column: 45, scope: !475)
!483 = !DILocation(line: 202, column: 37, scope: !475, atomGroup: 1, atomRank: 2)
!484 = !DILocation(line: 204, column: 8, scope: !475)
!485 = !DILocation(line: 204, column: 13, scope: !475, atomGroup: 2, atomRank: 1)
!486 = !DILocation(line: 205, column: 25, scope: !475)
!487 = !DILocation(line: 0, scope: !421, inlinedAt: !488)
!488 = distinct !DILocation(line: 205, column: 5, scope: !475)
!489 = !DILocation(line: 181, column: 31, scope: !421, inlinedAt: !488)
!490 = !DILocation(line: 181, column: 39, scope: !421, inlinedAt: !488)
!491 = !DILocation(line: 181, column: 45, scope: !421, inlinedAt: !488)
!492 = !DILocation(line: 181, column: 31, scope: !421, inlinedAt: !488, atomGroup: 1, atomRank: 2)
!493 = !DILocation(line: 184, column: 5, scope: !421, inlinedAt: !488, atomGroup: 76, atomRank: 1)
!494 = !DILocation(line: 187, column: 9, scope: !430, inlinedAt: !488)
!495 = !DILocation(line: 187, column: 25, scope: !430, inlinedAt: !488, atomGroup: 5, atomRank: 1)
!496 = !DILocation(line: 188, column: 13, scope: !430, inlinedAt: !488, atomGroup: 6, atomRank: 2)
!497 = !DILocation(line: 0, scope: !430, inlinedAt: !488)
!498 = !DILocation(line: 189, column: 15, scope: !444, inlinedAt: !488, atomGroup: 7, atomRank: 2)
!499 = !DILocation(line: 189, column: 15, scope: !444, inlinedAt: !488, atomGroup: 7, atomRank: 1)
!500 = !DILocation(line: 190, column: 31, scope: !447, inlinedAt: !488, atomGroup: 8, atomRank: 3)
!501 = !DILocation(line: 190, column: 31, scope: !447, inlinedAt: !488, atomGroup: 8, atomRank: 2)
!502 = !DILocation(line: 190, column: 29, scope: !447, inlinedAt: !488, atomGroup: 8, atomRank: 1)
!503 = !DILocation(line: 191, column: 9, scope: !447, inlinedAt: !488)
!504 = !DILocation(line: 184, column: 26, scope: !431, inlinedAt: !488, atomGroup: 9, atomRank: 2)
!505 = !DILocation(line: 184, column: 19, scope: !431, inlinedAt: !488, atomGroup: 3, atomRank: 1)
!506 = !DILocation(line: 184, column: 5, scope: !421, inlinedAt: !488, atomGroup: 4, atomRank: 1)
!507 = distinct !{!507, !508, !509}
!508 = !DILocation(line: 184, column: 5, scope: !421, inlinedAt: !488)
!509 = !DILocation(line: 192, column: 5, scope: !421, inlinedAt: !488)
!510 = !DILocation(line: 206, column: 5, scope: !475)
!511 = !DILocation(line: 207, column: 20, scope: !475)
!512 = !DILocation(line: 207, column: 12, scope: !475)
!513 = !DILocation(line: 207, column: 5, scope: !475)
!514 = !DILocation(line: 208, column: 24, scope: !475)
!515 = !DILocation(line: 208, column: 20, scope: !475)
!516 = !DILocation(line: 208, column: 5, scope: !475)
!517 = !DILocation(line: 209, column: 1, scope: !475, atomGroup: 3, atomRank: 1)
!518 = !DISubprogram(name: "AiThink_BuildTotals", scope: !2, file: !2, line: 88, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!519 = !DISubprogram(name: "BtlAiSeq_Reset", scope: !2, file: !2, line: 86, type: !520, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!520 = !DISubroutineType(types: !521)
!521 = !{null, !522}
!522 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!523 = distinct !DISubprogram(name: "BtlAiMgr_GetLevel", scope: !2, file: !2, line: 212, type: !466, scopeLine: 212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !524, keyInstructions: true)
!524 = !{!525}
!525 = !DILocalVariable(name: "side", arg: 1, scope: !523, file: !2, line: 212, type: !16)
!526 = !DILocation(line: 0, scope: !523)
!527 = !DILocation(line: 213, column: 12, scope: !523)
!528 = !DILocation(line: 213, column: 31, scope: !523)
!529 = !DILocation(line: 213, column: 31, scope: !523, atomGroup: 1, atomRank: 2)
!530 = !DILocation(line: 213, column: 5, scope: !523, atomGroup: 1, atomRank: 1)
!531 = distinct !DISubprogram(name: "BtlAiMgr_SetLevel", scope: !2, file: !2, line: 217, type: !282, scopeLine: 217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !532, keyInstructions: true)
!532 = !{!533, !534, !535}
!533 = !DILocalVariable(name: "side", arg: 1, scope: !531, file: !2, line: 217, type: !16)
!534 = !DILocalVariable(name: "cpuLevel", arg: 2, scope: !531, file: !2, line: 217, type: !16)
!535 = !DILocalVariable(name: "s", scope: !531, file: !2, line: 218, type: !51)
!536 = !DILocation(line: 0, scope: !531)
!537 = !DILocation(line: 218, column: 37, scope: !531)
!538 = !DILocation(line: 218, column: 45, scope: !531)
!539 = !DILocation(line: 218, column: 37, scope: !531, atomGroup: 1, atomRank: 2)
!540 = !DILocation(line: 220, column: 8, scope: !531)
!541 = !DILocation(line: 220, column: 14, scope: !531, atomGroup: 2, atomRank: 1)
!542 = !DILocation(line: 221, column: 25, scope: !531)
!543 = !DILocation(line: 0, scope: !421, inlinedAt: !544)
!544 = distinct !DILocation(line: 221, column: 5, scope: !531)
!545 = !DILocation(line: 181, column: 31, scope: !421, inlinedAt: !544)
!546 = !DILocation(line: 181, column: 39, scope: !421, inlinedAt: !544)
!547 = !DILocation(line: 181, column: 45, scope: !421, inlinedAt: !544)
!548 = !DILocation(line: 181, column: 56, scope: !421, inlinedAt: !544)
!549 = !DILocation(line: 181, column: 31, scope: !421, inlinedAt: !544, atomGroup: 1, atomRank: 2)
!550 = !DILocation(line: 184, column: 5, scope: !421, inlinedAt: !544, atomGroup: 76, atomRank: 1)
!551 = !DILocation(line: 187, column: 9, scope: !430, inlinedAt: !544)
!552 = !DILocation(line: 187, column: 25, scope: !430, inlinedAt: !544, atomGroup: 5, atomRank: 1)
!553 = !DILocation(line: 188, column: 13, scope: !430, inlinedAt: !544, atomGroup: 6, atomRank: 2)
!554 = !DILocation(line: 0, scope: !430, inlinedAt: !544)
!555 = !DILocation(line: 189, column: 15, scope: !444, inlinedAt: !544, atomGroup: 7, atomRank: 2)
!556 = !DILocation(line: 189, column: 15, scope: !444, inlinedAt: !544, atomGroup: 7, atomRank: 1)
!557 = !DILocation(line: 190, column: 31, scope: !447, inlinedAt: !544, atomGroup: 8, atomRank: 3)
!558 = !DILocation(line: 190, column: 31, scope: !447, inlinedAt: !544, atomGroup: 8, atomRank: 2)
!559 = !DILocation(line: 190, column: 29, scope: !447, inlinedAt: !544, atomGroup: 8, atomRank: 1)
!560 = !DILocation(line: 191, column: 9, scope: !447, inlinedAt: !544)
!561 = !DILocation(line: 184, column: 26, scope: !431, inlinedAt: !544, atomGroup: 9, atomRank: 2)
!562 = !DILocation(line: 184, column: 19, scope: !431, inlinedAt: !544, atomGroup: 3, atomRank: 1)
!563 = !DILocation(line: 184, column: 5, scope: !421, inlinedAt: !544, atomGroup: 4, atomRank: 1)
!564 = distinct !{!564, !565, !566}
!565 = !DILocation(line: 184, column: 5, scope: !421, inlinedAt: !544)
!566 = !DILocation(line: 192, column: 5, scope: !421, inlinedAt: !544)
!567 = !DILocation(line: 222, column: 5, scope: !531)
!568 = !DILocation(line: 223, column: 20, scope: !531)
!569 = !DILocation(line: 223, column: 12, scope: !531)
!570 = !DILocation(line: 223, column: 5, scope: !531)
!571 = !DILocation(line: 224, column: 24, scope: !531)
!572 = !DILocation(line: 224, column: 20, scope: !531)
!573 = !DILocation(line: 224, column: 5, scope: !531)
!574 = !DILocation(line: 225, column: 1, scope: !531, atomGroup: 3, atomRank: 1)
!575 = distinct !DISubprogram(name: "BtlAiMgr_IsIdleState", scope: !2, file: !2, line: 228, type: !285, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !576, keyInstructions: true)
!576 = !{!577}
!577 = !DILocalVariable(name: "state", scope: !575, file: !2, line: 229, type: !16)
!578 = !DILocation(line: 229, column: 17, scope: !575, atomGroup: 1, atomRank: 2)
!579 = !DILocation(line: 0, scope: !575)
!580 = !DILocation(line: 231, column: 20, scope: !581, atomGroup: 2, atomRank: 1)
!581 = distinct !DILexicalBlock(scope: !575, file: !2, line: 231, column: 9)
!582 = !DILocation(line: 235, column: 1, scope: !575, atomGroup: 6, atomRank: 1)
!583 = !DISubprogram(name: "BtlSeq_GetState", scope: !584, file: !584, line: 120, type: !285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!584 = !DIFile(filename: "include/battle/btl_seq.h", directory: "/src")
!585 = distinct !DISubprogram(name: "BtlAiMgr_UpdateSight", scope: !2, file: !2, line: 238, type: !47, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !586, keyInstructions: true)
!586 = !{!587, !588, !589, !590}
!587 = !DILocalVariable(name: "a", scope: !585, file: !2, line: 239, type: !19)
!588 = !DILocalVariable(name: "b", scope: !585, file: !2, line: 240, type: !19)
!589 = !DILocalVariable(name: "d", scope: !585, file: !2, line: 241, type: !19)
!590 = !DILocalVariable(name: "seg", scope: !585, file: !2, line: 242, type: !591)
!591 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiSegment", file: !592, line: 20, baseType: !593)
!592 = !DIFile(filename: "include/battle/btl_ai_mgr.h", directory: "/src")
!593 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiSegment", file: !592, line: 17, size: 256, elements: !594)
!594 = !{!595, !596}
!595 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !593, file: !592, line: 18, baseType: !19, size: 128, align: 64)
!596 = !DIDerivedType(tag: DW_TAG_member, name: "to", scope: !593, file: !592, line: 19, baseType: !19, size: 128, align: 64, offset: 128)
!597 = distinct !DIAssignID()
!598 = !DILocation(line: 0, scope: !585)
!599 = distinct !DIAssignID()
!600 = distinct !DIAssignID()
!601 = distinct !DIAssignID()
!602 = !DILocation(line: 239, column: 5, scope: !585)
!603 = !DILocation(line: 240, column: 5, scope: !585)
!604 = !DILocation(line: 241, column: 5, scope: !585)
!605 = !DILocation(line: 242, column: 5, scope: !585)
!606 = !DILocation(line: 244, column: 5, scope: !585)
!607 = !DILocation(line: 245, column: 12, scope: !585)
!608 = !DILocation(line: 245, column: 36, scope: !585)
!609 = !DILocation(line: 245, column: 7, scope: !585)
!610 = !DILocation(line: 245, column: 9, scope: !585)
!611 = !DILocation(line: 245, column: 9, scope: !585, atomGroup: 1, atomRank: 2)
!612 = !DILocation(line: 245, column: 9, scope: !585, atomGroup: 1, atomRank: 1)
!613 = distinct !DIAssignID()
!614 = !DILocation(line: 246, column: 5, scope: !585)
!615 = !DILocation(line: 247, column: 12, scope: !585)
!616 = !DILocation(line: 247, column: 36, scope: !585)
!617 = !DILocation(line: 247, column: 7, scope: !585)
!618 = !DILocation(line: 247, column: 9, scope: !585)
!619 = !DILocation(line: 247, column: 9, scope: !585, atomGroup: 2, atomRank: 2)
!620 = !DILocation(line: 247, column: 9, scope: !585, atomGroup: 2, atomRank: 1)
!621 = distinct !DIAssignID()
!622 = !DILocation(line: 248, column: 5, scope: !585)
!623 = !DILocation(line: 249, column: 20, scope: !585, atomGroup: 3, atomRank: 2)
!624 = !DILocation(line: 249, column: 5, scope: !585)
!625 = !DILocation(line: 249, column: 13, scope: !585)
!626 = !DILocation(line: 249, column: 18, scope: !585, atomGroup: 3, atomRank: 1)
!627 = !DILocation(line: 250, column: 16, scope: !585, atomGroup: 4, atomRank: 1)
!628 = distinct !DIAssignID()
!629 = !DILocation(line: 251, column: 9, scope: !585)
!630 = !DILocation(line: 251, column: 14, scope: !585, atomGroup: 5, atomRank: 1)
!631 = distinct !DIAssignID()
!632 = !DILocation(line: 252, column: 5, scope: !585)
!633 = !DILocation(line: 252, column: 13, scope: !585)
!634 = !DILocation(line: 252, column: 19, scope: !585, atomGroup: 6, atomRank: 1)
!635 = !DILocation(line: 253, column: 9, scope: !636)
!636 = distinct !DILexicalBlock(scope: !585, file: !2, line: 253, column: 9)
!637 = !DILocation(line: 253, column: 9, scope: !636, atomGroup: 7, atomRank: 2)
!638 = !DILocation(line: 253, column: 9, scope: !636, atomGroup: 7, atomRank: 1)
!639 = !DILocation(line: 254, column: 9, scope: !640)
!640 = distinct !DILexicalBlock(scope: !636, file: !2, line: 253, column: 36)
!641 = !DILocation(line: 254, column: 17, scope: !640)
!642 = !DILocation(line: 254, column: 23, scope: !640)
!643 = !DILocation(line: 254, column: 23, scope: !640, atomGroup: 8, atomRank: 2)
!644 = !DILocation(line: 254, column: 23, scope: !640, atomGroup: 8, atomRank: 1)
!645 = !DILocation(line: 255, column: 13, scope: !646)
!646 = distinct !DILexicalBlock(scope: !640, file: !2, line: 255, column: 13)
!647 = !DILocation(line: 255, column: 30, scope: !646)
!648 = !DILocation(line: 255, column: 33, scope: !646, atomGroup: 9, atomRank: 2)
!649 = !DILocation(line: 255, column: 33, scope: !646, atomGroup: 9, atomRank: 1)
!650 = !DILocation(line: 256, column: 13, scope: !651)
!651 = distinct !DILexicalBlock(scope: !646, file: !2, line: 255, column: 40)
!652 = !DILocation(line: 256, column: 21, scope: !651)
!653 = !DILocation(line: 256, column: 27, scope: !651)
!654 = !DILocation(line: 256, column: 27, scope: !651, atomGroup: 10, atomRank: 2)
!655 = !DILocation(line: 256, column: 27, scope: !651, atomGroup: 10, atomRank: 1)
!656 = !DILocation(line: 257, column: 9, scope: !651)
!657 = !DILocation(line: 259, column: 1, scope: !585)
!658 = !DILocation(line: 259, column: 1, scope: !585, atomGroup: 11, atomRank: 1)
!659 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !2, file: !2, line: 65, type: !660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!660 = !DISubroutineType(types: !661)
!661 = !{null, !16, !662}
!662 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!663 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !2, file: !2, line: 66, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubroutineType(types: !665)
!665 = !{!24, !16}
!666 = !DISubprogram(name: "Vec3_Sub", scope: !2, file: !2, line: 49, type: !667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = !DISubroutineType(types: !668)
!668 = !{null, !662, !662, !662}
!669 = !DISubprogram(name: "Vec3_Length", scope: !2, file: !2, line: 52, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!670 = !DISubroutineType(types: !671)
!671 = !{!24, !662}
!672 = !DISubprogram(name: "StgCol_TraceSegment", scope: !2, file: !2, line: 83, type: !673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!673 = !DISubroutineType(types: !674)
!674 = !{!16, !675}
!675 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !591, size: 64)
!676 = !DISubprogram(name: "StgCol_GetHit", scope: !2, file: !2, line: 84, type: !677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!677 = !DISubroutineType(types: !678)
!678 = !{!679}
!679 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !680, size: 64)
!680 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiHit", file: !592, line: 29, baseType: !681)
!681 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiHit", file: !592, line: 23, size: 576, elements: !682)
!682 = !{!683, !684, !685, !686, !688}
!683 = !DIDerivedType(tag: DW_TAG_member, name: "hit", scope: !681, file: !592, line: 24, baseType: !16, size: 32)
!684 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !681, file: !592, line: 25, baseType: !113, size: 96, offset: 32)
!685 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !681, file: !592, line: 26, baseType: !19, size: 128, align: 64, offset: 128)
!686 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !681, file: !592, line: 27, baseType: !687, size: 256, offset: 256)
!687 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 256, elements: !337)
!688 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !681, file: !592, line: 28, baseType: !16, size: 32, offset: 512)
!689 = distinct !DISubprogram(name: "Port_AiMeasure", scope: !2, file: !2, line: 263, type: !282, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !690, keyInstructions: true)
!690 = !{!691, !692, !693, !694, !695, !696}
!691 = !DILocalVariable(name: "ia", arg: 1, scope: !689, file: !2, line: 263, type: !16)
!692 = !DILocalVariable(name: "ib", arg: 2, scope: !689, file: !2, line: 263, type: !16)
!693 = !DILocalVariable(name: "a", scope: !689, file: !2, line: 264, type: !19)
!694 = !DILocalVariable(name: "b", scope: !689, file: !2, line: 265, type: !19)
!695 = !DILocalVariable(name: "d", scope: !689, file: !2, line: 266, type: !19)
!696 = !DILocalVariable(name: "seg", scope: !689, file: !2, line: 267, type: !591)
!697 = distinct !DIAssignID()
!698 = !DILocation(line: 0, scope: !689)
!699 = distinct !DIAssignID()
!700 = distinct !DIAssignID()
!701 = distinct !DIAssignID()
!702 = !DILocation(line: 264, column: 5, scope: !689)
!703 = !DILocation(line: 265, column: 5, scope: !689)
!704 = !DILocation(line: 266, column: 5, scope: !689)
!705 = !DILocation(line: 267, column: 5, scope: !689)
!706 = !DILocation(line: 269, column: 5, scope: !689)
!707 = !DILocation(line: 270, column: 12, scope: !689)
!708 = !DILocation(line: 270, column: 37, scope: !689)
!709 = !DILocation(line: 270, column: 7, scope: !689)
!710 = !DILocation(line: 270, column: 9, scope: !689)
!711 = !DILocation(line: 270, column: 9, scope: !689, atomGroup: 1, atomRank: 2)
!712 = !DILocation(line: 270, column: 9, scope: !689, atomGroup: 1, atomRank: 1)
!713 = distinct !DIAssignID()
!714 = !DILocation(line: 271, column: 5, scope: !689)
!715 = !DILocation(line: 272, column: 12, scope: !689)
!716 = !DILocation(line: 272, column: 37, scope: !689)
!717 = !DILocation(line: 272, column: 7, scope: !689)
!718 = !DILocation(line: 272, column: 9, scope: !689)
!719 = !DILocation(line: 272, column: 9, scope: !689, atomGroup: 2, atomRank: 2)
!720 = !DILocation(line: 272, column: 9, scope: !689, atomGroup: 2, atomRank: 1)
!721 = distinct !DIAssignID()
!722 = !DILocation(line: 273, column: 5, scope: !689)
!723 = !DILocation(line: 274, column: 20, scope: !689, atomGroup: 3, atomRank: 2)
!724 = !DILocation(line: 274, column: 5, scope: !689)
!725 = !DILocation(line: 274, column: 13, scope: !689)
!726 = !DILocation(line: 274, column: 18, scope: !689, atomGroup: 3, atomRank: 1)
!727 = !DILocation(line: 275, column: 16, scope: !689, atomGroup: 4, atomRank: 1)
!728 = distinct !DIAssignID()
!729 = !DILocation(line: 276, column: 9, scope: !689)
!730 = !DILocation(line: 276, column: 14, scope: !689, atomGroup: 5, atomRank: 1)
!731 = distinct !DIAssignID()
!732 = !DILocation(line: 277, column: 5, scope: !689)
!733 = !DILocation(line: 277, column: 13, scope: !689)
!734 = !DILocation(line: 277, column: 19, scope: !689, atomGroup: 6, atomRank: 1)
!735 = !DILocation(line: 278, column: 9, scope: !736)
!736 = distinct !DILexicalBlock(scope: !689, file: !2, line: 278, column: 9)
!737 = !DILocation(line: 278, column: 9, scope: !736, atomGroup: 7, atomRank: 2)
!738 = !DILocation(line: 278, column: 9, scope: !736, atomGroup: 7, atomRank: 1)
!739 = !DILocation(line: 279, column: 9, scope: !740)
!740 = distinct !DILexicalBlock(scope: !736, file: !2, line: 278, column: 36)
!741 = !DILocation(line: 279, column: 17, scope: !740)
!742 = !DILocation(line: 279, column: 23, scope: !740)
!743 = !DILocation(line: 279, column: 23, scope: !740, atomGroup: 8, atomRank: 2)
!744 = !DILocation(line: 279, column: 23, scope: !740, atomGroup: 8, atomRank: 1)
!745 = !DILocation(line: 280, column: 13, scope: !746)
!746 = distinct !DILexicalBlock(scope: !740, file: !2, line: 280, column: 13)
!747 = !DILocation(line: 280, column: 30, scope: !746)
!748 = !DILocation(line: 280, column: 33, scope: !746, atomGroup: 9, atomRank: 2)
!749 = !DILocation(line: 280, column: 33, scope: !746, atomGroup: 9, atomRank: 1)
!750 = !DILocation(line: 281, column: 13, scope: !751)
!751 = distinct !DILexicalBlock(scope: !746, file: !2, line: 280, column: 40)
!752 = !DILocation(line: 281, column: 21, scope: !751)
!753 = !DILocation(line: 281, column: 27, scope: !751)
!754 = !DILocation(line: 281, column: 27, scope: !751, atomGroup: 10, atomRank: 2)
!755 = !DILocation(line: 281, column: 27, scope: !751, atomGroup: 10, atomRank: 1)
!756 = !DILocation(line: 282, column: 9, scope: !751)
!757 = !DILocation(line: 284, column: 1, scope: !689)
!758 = !DILocation(line: 284, column: 1, scope: !689, atomGroup: 11, atomRank: 1)
!759 = distinct !DISubprogram(name: "BtlAiMgr_GetFrame", scope: !2, file: !2, line: 288, type: !285, scopeLine: 288, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, keyInstructions: true)
!760 = !DILocation(line: 289, column: 12, scope: !759)
!761 = !DILocation(line: 289, column: 20, scope: !759)
!762 = !DILocation(line: 289, column: 20, scope: !759, atomGroup: 1, atomRank: 2)
!763 = !DILocation(line: 289, column: 5, scope: !759, atomGroup: 1, atomRank: 1)
!764 = distinct !DISubprogram(name: "BtlAiMgr_Update", scope: !2, file: !2, line: 293, type: !47, scopeLine: 293, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !765, keyInstructions: true)
!765 = !{!766, !767}
!766 = !DILocalVariable(name: "i", scope: !764, file: !2, line: 294, type: !16)
!767 = !DILocalVariable(name: "s", scope: !768, file: !2, line: 314, type: !51)
!768 = distinct !DILexicalBlock(scope: !769, file: !2, line: 313, column: 56)
!769 = distinct !DILexicalBlock(scope: !764, file: !2, line: 313, column: 5)
!770 = !DILocation(line: 296, column: 9, scope: !771)
!771 = distinct !DILexicalBlock(scope: !764, file: !2, line: 296, column: 9)
!772 = !DILocation(line: 296, column: 16, scope: !771, atomGroup: 1, atomRank: 2)
!773 = !DILocation(line: 296, column: 16, scope: !771, atomGroup: 1, atomRank: 1)
!774 = !DILocation(line: 299, column: 9, scope: !775)
!775 = distinct !DILexicalBlock(scope: !764, file: !2, line: 299, column: 9)
!776 = !DILocation(line: 299, column: 27, scope: !775)
!777 = !DILocation(line: 299, column: 33, scope: !775)
!778 = !DILocation(line: 299, column: 33, scope: !775, atomGroup: 3, atomRank: 2)
!779 = !DILocation(line: 299, column: 33, scope: !775, atomGroup: 3, atomRank: 1)
!780 = !DILocation(line: 302, column: 9, scope: !781)
!781 = distinct !DILexicalBlock(scope: !764, file: !2, line: 302, column: 9)
!782 = !DILocation(line: 302, column: 27, scope: !781)
!783 = !DILocation(line: 302, column: 33, scope: !781)
!784 = !DILocation(line: 302, column: 33, scope: !781, atomGroup: 5, atomRank: 2)
!785 = !DILocation(line: 302, column: 33, scope: !781, atomGroup: 5, atomRank: 1)
!786 = !DILocation(line: 305, column: 10, scope: !787)
!787 = distinct !DILexicalBlock(scope: !764, file: !2, line: 305, column: 9)
!788 = !DILocation(line: 305, column: 10, scope: !787, atomGroup: 7, atomRank: 2)
!789 = !DILocation(line: 305, column: 9, scope: !787, atomGroup: 7, atomRank: 1)
!790 = !DILocation(line: 229, column: 17, scope: !575, inlinedAt: !791, atomGroup: 1, atomRank: 2)
!791 = distinct !DILocation(line: 308, column: 9, scope: !792)
!792 = distinct !DILexicalBlock(scope: !764, file: !2, line: 308, column: 9)
!793 = !DILocation(line: 0, scope: !575, inlinedAt: !791)
!794 = !DILocation(line: 231, column: 20, scope: !581, inlinedAt: !791, atomGroup: 2, atomRank: 1)
!795 = !DILocation(line: 308, column: 9, scope: !792, atomGroup: 9, atomRank: 1)
!796 = !DILocation(line: 311, column: 5, scope: !764)
!797 = !DILocation(line: 312, column: 5, scope: !764)
!798 = !DILocation(line: 312, column: 13, scope: !764)
!799 = !DILocation(line: 312, column: 18, scope: !764)
!800 = !DILocation(line: 312, column: 18, scope: !764, atomGroup: 11, atomRank: 2)
!801 = !DILocation(line: 312, column: 18, scope: !764, atomGroup: 11, atomRank: 1)
!802 = !DILocation(line: 0, scope: !764)
!803 = !DILocation(line: 313, column: 21, scope: !769)
!804 = !DILocation(line: 313, column: 19, scope: !769, atomGroup: 77, atomRank: 2)
!805 = !DILocation(line: 313, column: 5, scope: !764, atomGroup: 78, atomRank: 1)
!806 = !DILocation(line: 314, column: 41, scope: !768)
!807 = !DILocation(line: 314, column: 49, scope: !768)
!808 = !DILocation(line: 314, column: 41, scope: !768, atomGroup: 15, atomRank: 2)
!809 = !DILocation(line: 0, scope: !768)
!810 = !DILocation(line: 317, column: 13, scope: !811)
!811 = distinct !DILexicalBlock(scope: !768, file: !2, line: 317, column: 13)
!812 = !DILocation(line: 317, column: 32, scope: !811, atomGroup: 16, atomRank: 2)
!813 = !DILocation(line: 317, column: 32, scope: !811, atomGroup: 16, atomRank: 1)
!814 = !DILocation(line: 322, column: 31, scope: !815)
!815 = distinct !DILexicalBlock(scope: !811, file: !2, line: 317, column: 38)
!816 = !DILocation(line: 322, column: 13, scope: !815)
!817 = !DILocation(line: 323, column: 9, scope: !815)
!818 = !DILocation(line: 326, column: 13, scope: !819)
!819 = distinct !DILexicalBlock(scope: !768, file: !2, line: 326, column: 13)
!820 = !DILocation(line: 326, column: 13, scope: !819, atomGroup: 17, atomRank: 2)
!821 = !DILocation(line: 326, column: 43, scope: !819, atomGroup: 17, atomRank: 1)
!822 = !DILocation(line: 326, column: 49, scope: !819)
!823 = !DILocation(line: 326, column: 55, scope: !819, atomGroup: 18, atomRank: 2)
!824 = !DILocation(line: 326, column: 43, scope: !819, atomGroup: 18, atomRank: 1)
!825 = !DILocation(line: 327, column: 31, scope: !826)
!826 = distinct !DILexicalBlock(scope: !819, file: !2, line: 326, column: 61)
!827 = !DILocation(line: 327, column: 13, scope: !826)
!828 = !DILocation(line: 328, column: 13, scope: !826)
!829 = !DILocation(line: 329, column: 13, scope: !826)
!830 = !DILocation(line: 330, column: 13, scope: !826)
!831 = !DILocation(line: 331, column: 9, scope: !826)
!832 = !DILocation(line: 313, column: 52, scope: !769, atomGroup: 19, atomRank: 2)
!833 = !DILocation(line: 313, column: 19, scope: !769, atomGroup: 13, atomRank: 2)
!834 = !DILocation(line: 313, column: 40, scope: !769, atomGroup: 13, atomRank: 1)
!835 = !DILocation(line: 313, column: 5, scope: !764, atomGroup: 14, atomRank: 1)
!836 = distinct !{!836, !837, !838}
!837 = !DILocation(line: 313, column: 5, scope: !764)
!838 = !DILocation(line: 332, column: 5, scope: !764)
!839 = !DILocation(line: 333, column: 1, scope: !764, atomGroup: 21, atomRank: 1)
!840 = !DISubprogram(name: "Battle_GetWork", scope: !841, file: !841, line: 263, type: !842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!841 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!842 = !DISubroutineType(types: !843)
!843 = !{!844}
!844 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !845, size: 64)
!845 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !841, line: 260, baseType: !846)
!846 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !841, line: 252, size: 53248, elements: !847)
!847 = !{!848, !934, !944, !972, !989, !990, !991}
!848 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !846, file: !841, line: 253, baseType: !849, size: 11584)
!849 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !841, line: 210, baseType: !850)
!850 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !841, line: 201, size: 11584, elements: !851)
!851 = !{!852, !853, !854, !867, !879, !880, !932, !933}
!852 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !850, file: !841, line: 202, baseType: !207, size: 32)
!853 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !850, file: !841, line: 203, baseType: !16, size: 32, offset: 32)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !850, file: !841, line: 204, baseType: !855, size: 288, offset: 64)
!855 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !841, line: 189, baseType: !856)
!856 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !841, line: 179, size: 288, elements: !857)
!857 = !{!858, !859, !860, !861, !862, !863, !864, !865, !866}
!858 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !856, file: !841, line: 180, baseType: !16, size: 32)
!859 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !856, file: !841, line: 181, baseType: !16, size: 32, offset: 32)
!860 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !856, file: !841, line: 182, baseType: !16, size: 32, offset: 64)
!861 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !856, file: !841, line: 183, baseType: !16, size: 32, offset: 96)
!862 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !856, file: !841, line: 184, baseType: !16, size: 32, offset: 128)
!863 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !856, file: !841, line: 185, baseType: !16, size: 32, offset: 160)
!864 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !856, file: !841, line: 186, baseType: !16, size: 32, offset: 192)
!865 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !856, file: !841, line: 187, baseType: !16, size: 32, offset: 224)
!866 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !856, file: !841, line: 188, baseType: !16, size: 32, offset: 256)
!867 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !850, file: !841, line: 205, baseType: !868, size: 1152, offset: 352)
!868 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !841, line: 198, baseType: !869)
!869 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !841, line: 192, size: 1152, elements: !870)
!870 = !{!871, !872, !873, !874, !875}
!871 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !869, file: !841, line: 193, baseType: !16, size: 32)
!872 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !869, file: !841, line: 194, baseType: !60, size: 64, offset: 32)
!873 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !869, file: !841, line: 195, baseType: !60, size: 64, offset: 96)
!874 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !869, file: !841, line: 196, baseType: !16, size: 32, offset: 160)
!875 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !869, file: !841, line: 197, baseType: !876, size: 960, offset: 192)
!876 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 960, elements: !877)
!877 = !{!878}
!878 = !DISubrange(count: 120)
!879 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !850, file: !841, line: 206, baseType: !16, size: 32, offset: 1504)
!880 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !850, file: !841, line: 207, baseType: !881, size: 9984, offset: 1536)
!881 = !DICompositeType(tag: DW_TAG_array_type, baseType: !882, size: 9984, elements: !61)
!882 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !841, line: 176, baseType: !883)
!883 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !841, line: 162, size: 4992, elements: !884)
!884 = !{!885, !886, !910, !911, !912, !913, !914, !915, !916, !922, !929, !930, !931}
!885 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !883, file: !841, line: 163, baseType: !16, size: 32)
!886 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !883, file: !841, line: 164, baseType: !887, size: 4000, offset: 32)
!887 = !DICompositeType(tag: DW_TAG_array_type, baseType: !888, size: 4000, elements: !110)
!888 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !841, line: 147, baseType: !889)
!889 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !841, line: 132, size: 800, elements: !890)
!890 = !{!891, !892, !893, !894, !895, !896, !902, !904, !905, !907, !908}
!891 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !889, file: !841, line: 133, baseType: !16, size: 32)
!892 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !889, file: !841, line: 134, baseType: !16, size: 32, offset: 32)
!893 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !889, file: !841, line: 135, baseType: !16, size: 32, offset: 64)
!894 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !889, file: !841, line: 136, baseType: !16, size: 32, offset: 96)
!895 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !889, file: !841, line: 137, baseType: !24, size: 32, offset: 128)
!896 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !889, file: !841, line: 138, baseType: !897, size: 128, offset: 160)
!897 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !841, line: 129, baseType: !898)
!898 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !841, line: 127, size: 128, elements: !899)
!899 = !{!900}
!900 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !898, file: !841, line: 128, baseType: !901, size: 128)
!901 = !DICompositeType(tag: DW_TAG_array_type, baseType: !324, size: 128, elements: !89)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !889, file: !841, line: 139, baseType: !903, size: 256, offset: 288)
!903 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 256, elements: !89)
!904 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !889, file: !841, line: 141, baseType: !16, size: 32, offset: 544)
!905 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !889, file: !841, line: 143, baseType: !906, size: 128, offset: 576)
!906 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 128, elements: !208)
!907 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !889, file: !841, line: 144, baseType: !334, size: 32, offset: 704)
!908 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !889, file: !841, line: 146, baseType: !909, size: 64, offset: 736)
!909 = !DICompositeType(tag: DW_TAG_array_type, baseType: !334, size: 64, elements: !61)
!910 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !883, file: !841, line: 165, baseType: !16, size: 32, offset: 4032)
!911 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !883, file: !841, line: 166, baseType: !16, size: 32, offset: 4064)
!912 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !883, file: !841, line: 167, baseType: !16, size: 32, offset: 4096)
!913 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !883, file: !841, line: 168, baseType: !16, size: 32, offset: 4128)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !883, file: !841, line: 169, baseType: !16, size: 32, offset: 4160)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !883, file: !841, line: 170, baseType: !16, size: 32, offset: 4192)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !883, file: !841, line: 171, baseType: !917, size: 512, offset: 4224)
!917 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !841, line: 159, baseType: !918)
!918 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !841, line: 157, size: 512, elements: !919)
!919 = !{!920}
!920 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !918, file: !841, line: 158, baseType: !921, size: 512)
!921 = !DICompositeType(tag: DW_TAG_array_type, baseType: !165, size: 512, elements: !89)
!922 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !883, file: !841, line: 172, baseType: !923, size: 96, offset: 4736)
!923 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !841, line: 154, baseType: !924)
!924 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !841, line: 150, size: 96, elements: !925)
!925 = !{!926, !927, !928}
!926 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !924, file: !841, line: 151, baseType: !16, size: 32)
!927 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !924, file: !841, line: 152, baseType: !16, size: 32, offset: 32)
!928 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !924, file: !841, line: 153, baseType: !16, size: 32, offset: 64)
!929 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !883, file: !841, line: 173, baseType: !923, size: 96, offset: 4832)
!930 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !883, file: !841, line: 174, baseType: !16, size: 32, offset: 4928)
!931 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !883, file: !841, line: 175, baseType: !16, size: 32, offset: 4960)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !850, file: !841, line: 208, baseType: !16, size: 32, offset: 11520)
!933 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !850, file: !841, line: 209, baseType: !16, size: 32, offset: 11552)
!934 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !846, file: !841, line: 254, baseType: !935, size: 40064, offset: 11584)
!935 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !841, line: 217, baseType: !936)
!936 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !841, line: 213, size: 40064, elements: !937)
!937 = !{!938, !939, !940}
!938 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !936, file: !841, line: 214, baseType: !16, size: 32)
!939 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !936, file: !841, line: 215, baseType: !16, size: 32, offset: 32)
!940 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !936, file: !841, line: 216, baseType: !941, size: 40000, offset: 64)
!941 = !DICompositeType(tag: DW_TAG_array_type, baseType: !888, size: 40000, elements: !942)
!942 = !{!943}
!943 = !DISubrange(count: 50)
!944 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !846, file: !841, line: 255, baseType: !945, size: 576, offset: 51648)
!945 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !841, line: 233, baseType: !946)
!946 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !841, line: 221, size: 576, elements: !947)
!947 = !{!948, !949, !950, !951, !952, !953, !954, !955, !956, !958, !971}
!948 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !946, file: !841, line: 222, baseType: !16, size: 32)
!949 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !946, file: !841, line: 223, baseType: !16, size: 32, offset: 32)
!950 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !946, file: !841, line: 224, baseType: !16, size: 32, offset: 64)
!951 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !946, file: !841, line: 225, baseType: !16, size: 32, offset: 96)
!952 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !946, file: !841, line: 226, baseType: !165, size: 64, offset: 128)
!953 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !946, file: !841, line: 227, baseType: !16, size: 32, offset: 192)
!954 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !946, file: !841, line: 228, baseType: !60, size: 64, offset: 224)
!955 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !946, file: !841, line: 229, baseType: !60, size: 64, offset: 288)
!956 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !946, file: !841, line: 230, baseType: !957, size: 64, offset: 352)
!957 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !61)
!958 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !946, file: !841, line: 231, baseType: !959, size: 128, offset: 416)
!959 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !841, line: 124, baseType: !960)
!960 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !841, line: 116, size: 128, elements: !961)
!961 = !{!962, !963, !966, !967, !968, !969, !970}
!962 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !960, file: !841, line: 117, baseType: !14, size: 32)
!963 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !960, file: !841, line: 118, baseType: !964, size: 16, offset: 32)
!964 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !12, line: 15, baseType: !965)
!965 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!966 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !960, file: !841, line: 119, baseType: !964, size: 16, offset: 48)
!967 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !960, file: !841, line: 120, baseType: !964, size: 16, offset: 64)
!968 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !960, file: !841, line: 121, baseType: !964, size: 16, offset: 80)
!969 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !960, file: !841, line: 122, baseType: !964, size: 16, offset: 96)
!970 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !960, file: !841, line: 123, baseType: !964, size: 16, offset: 112)
!971 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !946, file: !841, line: 232, baseType: !16, size: 32, offset: 544)
!972 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !846, file: !841, line: 256, baseType: !973, size: 896, offset: 52224)
!973 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !841, line: 249, baseType: !974)
!974 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !841, line: 243, size: 896, elements: !975)
!975 = !{!976, !977, !978, !987, !988}
!976 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !974, file: !841, line: 244, baseType: !16, size: 32)
!977 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !974, file: !841, line: 245, baseType: !16, size: 32, offset: 32)
!978 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !974, file: !841, line: 246, baseType: !979, size: 768, offset: 64)
!979 = !DICompositeType(tag: DW_TAG_array_type, baseType: !980, size: 768, elements: !61)
!980 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !841, line: 240, baseType: !981)
!981 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !841, line: 236, size: 384, elements: !982)
!982 = !{!983, !985, !986}
!983 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !981, file: !841, line: 237, baseType: !984, size: 128)
!984 = !DICompositeType(tag: DW_TAG_array_type, baseType: !165, size: 128, elements: !61)
!985 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !981, file: !841, line: 238, baseType: !984, size: 128, offset: 128)
!986 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !981, file: !841, line: 239, baseType: !984, size: 128, offset: 256)
!987 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !974, file: !841, line: 247, baseType: !16, size: 32, offset: 832)
!988 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !974, file: !841, line: 248, baseType: !16, size: 32, offset: 864)
!989 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !846, file: !841, line: 257, baseType: !165, size: 64, offset: 53120)
!990 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !846, file: !841, line: 258, baseType: !16, size: 32, offset: 53184)
!991 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !846, file: !841, line: 259, baseType: !16, size: 32, offset: 53216)
!992 = !DISubprogram(name: "BtlStage_IsReady", scope: !2, file: !2, line: 59, type: !285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!993 = !DISubprogram(name: "BtlCharApi_IsInputInjected", scope: !2, file: !2, line: 74, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!994 = !DISubprogram(name: "BtlAiSense_Update", scope: !2, file: !2, line: 108, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!995 = !DISubprogram(name: "AiThink_Think", scope: !2, file: !2, line: 89, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = !DISubprogram(name: "BtlAi_RunSeq", scope: !20, file: !20, line: 208, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!997 = !DISubprogram(name: "BtlAi_SendInput", scope: !20, file: !20, line: 209, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!998 = distinct !DISubprogram(name: "BtlAiMove_PickDir", scope: !2, file: !2, line: 338, type: !999, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1001, keyInstructions: true)
!999 = !DISubroutineType(types: !1000)
!1000 = !{!16, !424, !16}
!1001 = !{!1002, !1003, !1004, !1005, !1006, !1007, !1008, !1009, !1013, !1015, !1016, !1017, !1018}
!1002 = !DILocalVariable(name: "s", arg: 1, scope: !998, file: !2, line: 338, type: !424)
!1003 = !DILocalVariable(name: "mode", arg: 2, scope: !998, file: !2, line: 338, type: !16)
!1004 = !DILocalVariable(name: "pos", scope: !998, file: !2, line: 339, type: !19)
!1005 = !DILocalVariable(name: "opp", scope: !998, file: !2, line: 340, type: !19)
!1006 = !DILocalVariable(name: "d", scope: !998, file: !2, line: 341, type: !19)
!1007 = !DILocalVariable(name: "out", scope: !998, file: !2, line: 342, type: !19)
!1008 = !DILocalVariable(name: "r", scope: !998, file: !2, line: 343, type: !19)
!1009 = !DILocalVariable(name: "cand", scope: !998, file: !2, line: 346, type: !1010)
!1010 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !998, file: !2, line: 344, size: 256, elements: !1011)
!1011 = !{!1012}
!1012 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !1010, file: !2, line: 345, baseType: !903, size: 256)
!1013 = !DILocalVariable(name: "list", scope: !998, file: !2, line: 347, type: !1014)
!1014 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1010, size: 32)
!1015 = !DILocalVariable(name: "n", scope: !998, file: !2, line: 348, type: !16)
!1016 = !DILocalVariable(name: "top", scope: !998, file: !2, line: 349, type: !24)
!1017 = !DILocalVariable(name: "rad", scope: !998, file: !2, line: 350, type: !24)
!1018 = !DILabel(scope: !1019, name: "both", file: !2, line: 386, column: 5)
!1019 = distinct !DILexicalBlock(scope: !1020, file: !2, line: 385, column: 12)
!1020 = distinct !DILexicalBlock(scope: !998, file: !2, line: 365, column: 9)
!1021 = distinct !DIAssignID()
!1022 = !DILocation(line: 0, scope: !998)
!1023 = distinct !DIAssignID()
!1024 = distinct !DIAssignID()
!1025 = distinct !DIAssignID()
!1026 = distinct !DIAssignID()
!1027 = distinct !DIAssignID()
!1028 = !DILocation(line: 339, column: 5, scope: !998)
!1029 = !DILocation(line: 340, column: 5, scope: !998)
!1030 = !DILocation(line: 341, column: 5, scope: !998)
!1031 = !DILocation(line: 342, column: 5, scope: !998)
!1032 = !DILocation(line: 343, column: 5, scope: !998)
!1033 = !DILocation(line: 344, column: 5, scope: !998)
!1034 = !DILocation(line: 349, column: 15, scope: !998)
!1035 = !DILocation(line: 350, column: 15, scope: !998)
!1036 = !DILocation(line: 350, column: 41, scope: !998, atomGroup: 3, atomRank: 2)
!1037 = !DILocation(line: 352, column: 26, scope: !998)
!1038 = !DILocation(line: 352, column: 5, scope: !998)
!1039 = !DILocation(line: 353, column: 39, scope: !998)
!1040 = !DILocation(line: 353, column: 24, scope: !998)
!1041 = !DILocation(line: 353, column: 5, scope: !998)
!1042 = !DILocation(line: 354, column: 12, scope: !998, atomGroup: 4, atomRank: 2)
!1043 = !DILocation(line: 355, column: 16, scope: !998, atomGroup: 5, atomRank: 1)
!1044 = !DILocation(line: 356, column: 14, scope: !1045, atomGroup: 6, atomRank: 2)
!1045 = distinct !DILexicalBlock(scope: !998, file: !2, line: 356, column: 9)
!1046 = !DILocation(line: 356, column: 14, scope: !1045, atomGroup: 6, atomRank: 1)
!1047 = !DILocation(line: 349, column: 33, scope: !998, atomGroup: 2, atomRank: 2)
!1048 = !DILocation(line: 357, column: 23, scope: !1049)
!1049 = distinct !DILexicalBlock(scope: !1050, file: !2, line: 357, column: 13)
!1050 = distinct !DILexicalBlock(scope: !1045, file: !2, line: 356, column: 20)
!1051 = !DILocation(line: 357, column: 17, scope: !1049, atomGroup: 7, atomRank: 2)
!1052 = !DILocation(line: 357, column: 25, scope: !1049, atomGroup: 7, atomRank: 1)
!1053 = !DILocation(line: 358, column: 13, scope: !1054)
!1054 = distinct !DILexicalBlock(scope: !1049, file: !2, line: 357, column: 41)
!1055 = !DILocation(line: 358, column: 23, scope: !1054, atomGroup: 9, atomRank: 1)
!1056 = distinct !DIAssignID()
!1057 = !DILocation(line: 360, column: 9, scope: !1054)
!1058 = !DILocation(line: 361, column: 46, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !1050, file: !2, line: 361, column: 13)
!1060 = !DILocation(line: 361, column: 21, scope: !1059)
!1061 = !DILocation(line: 361, column: 53, scope: !1059)
!1062 = !DILocation(line: 361, column: 19, scope: !1059, atomGroup: 11, atomRank: 2)
!1063 = !DILocation(line: 361, column: 69, scope: !1059, atomGroup: 11, atomRank: 1)
!1064 = !DILocation(line: 361, column: 76, scope: !1059)
!1065 = !DILocation(line: 361, column: 118, scope: !1059)
!1066 = !DILocation(line: 361, column: 103, scope: !1059)
!1067 = !DILocation(line: 361, column: 80, scope: !1059)
!1068 = !DILocation(line: 361, column: 127, scope: !1059)
!1069 = !DILocation(line: 361, column: 78, scope: !1059, atomGroup: 12, atomRank: 2)
!1070 = !DILocation(line: 361, column: 69, scope: !1059, atomGroup: 12, atomRank: 1)
!1071 = !DILocation(line: 362, column: 22, scope: !1072, atomGroup: 14, atomRank: 2)
!1072 = distinct !DILexicalBlock(scope: !1059, file: !2, line: 361, column: 144)
!1073 = !DILocation(line: 362, column: 13, scope: !1072)
!1074 = !DILocation(line: 362, column: 26, scope: !1072, atomGroup: 13, atomRank: 1)
!1075 = !DILocation(line: 363, column: 9, scope: !1072)
!1076 = !DILocation(line: 365, column: 15, scope: !1020)
!1077 = !DILocation(line: 365, column: 13, scope: !1020, atomGroup: 15, atomRank: 2)
!1078 = !DILocation(line: 365, column: 13, scope: !1020, atomGroup: 15, atomRank: 1)
!1079 = !DILocation(line: 366, column: 9, scope: !1080)
!1080 = distinct !DILexicalBlock(scope: !1020, file: !2, line: 365, column: 34)
!1081 = !DILocation(line: 367, column: 11, scope: !1080)
!1082 = !DILocation(line: 367, column: 13, scope: !1080, atomGroup: 16, atomRank: 1)
!1083 = distinct !DIAssignID()
!1084 = !DILocation(line: 368, column: 9, scope: !1080)
!1085 = !DILocation(line: 369, column: 9, scope: !1080)
!1086 = !DILocation(line: 370, column: 22, scope: !1087)
!1087 = distinct !DILexicalBlock(scope: !1080, file: !2, line: 370, column: 13)
!1088 = !DILocation(line: 370, column: 20, scope: !1087, atomGroup: 17, atomRank: 2)
!1089 = !DILocation(line: 370, column: 38, scope: !1087, atomGroup: 17, atomRank: 1)
!1090 = !DILocation(line: 370, column: 50, scope: !1087)
!1091 = !DILocation(line: 370, column: 48, scope: !1087, atomGroup: 18, atomRank: 2)
!1092 = !DILocation(line: 370, column: 38, scope: !1087, atomGroup: 18, atomRank: 1)
!1093 = !DILocation(line: 371, column: 26, scope: !1094)
!1094 = distinct !DILexicalBlock(scope: !1095, file: !2, line: 371, column: 17)
!1095 = distinct !DILexicalBlock(scope: !1087, file: !2, line: 370, column: 69)
!1096 = !DILocation(line: 371, column: 24, scope: !1094, atomGroup: 19, atomRank: 2)
!1097 = !DILocation(line: 371, column: 24, scope: !1094, atomGroup: 19, atomRank: 1)
!1098 = !DILocation(line: 374, column: 13, scope: !1095)
!1099 = !DILocation(line: 375, column: 13, scope: !1095)
!1100 = !DILocation(line: 376, column: 26, scope: !1101)
!1101 = distinct !DILexicalBlock(scope: !1095, file: !2, line: 376, column: 17)
!1102 = !DILocation(line: 376, column: 24, scope: !1101, atomGroup: 21, atomRank: 2)
!1103 = !DILocation(line: 376, column: 24, scope: !1101, atomGroup: 21, atomRank: 1)
!1104 = !DILocation(line: 377, column: 26, scope: !1105, atomGroup: 23, atomRank: 2)
!1105 = distinct !DILexicalBlock(scope: !1101, file: !2, line: 376, column: 46)
!1106 = !DILocation(line: 377, column: 17, scope: !1105)
!1107 = !DILocation(line: 377, column: 30, scope: !1105, atomGroup: 22, atomRank: 1)
!1108 = !DILocation(line: 378, column: 13, scope: !1105)
!1109 = !DILocation(line: 379, column: 13, scope: !1095)
!1110 = !DILocation(line: 380, column: 13, scope: !1095)
!1111 = !DILocation(line: 381, column: 26, scope: !1112)
!1112 = distinct !DILexicalBlock(scope: !1095, file: !2, line: 381, column: 17)
!1113 = !DILocation(line: 381, column: 24, scope: !1112, atomGroup: 24, atomRank: 2)
!1114 = !DILocation(line: 381, column: 24, scope: !1112, atomGroup: 24, atomRank: 1)
!1115 = !DILocation(line: 382, column: 26, scope: !1116, atomGroup: 26, atomRank: 2)
!1116 = distinct !DILexicalBlock(scope: !1112, file: !2, line: 381, column: 46)
!1117 = !DILocation(line: 382, column: 17, scope: !1116)
!1118 = !DILocation(line: 382, column: 30, scope: !1116, atomGroup: 25, atomRank: 1)
!1119 = !DILocation(line: 383, column: 13, scope: !1116)
!1120 = !DILocation(line: 386, column: 5, scope: !1019)
!1121 = !DILocation(line: 387, column: 9, scope: !1019)
!1122 = !DILocation(line: 387, column: 22, scope: !1019, atomGroup: 27, atomRank: 1)
!1123 = !DILocation(line: 388, column: 18, scope: !1019, atomGroup: 30, atomRank: 2)
!1124 = !DILocation(line: 388, column: 9, scope: !1019)
!1125 = !DILocation(line: 388, column: 22, scope: !1019, atomGroup: 29, atomRank: 1)
!1126 = !DILocation(line: 390, column: 20, scope: !998)
!1127 = !DILocation(line: 390, column: 12, scope: !998)
!1128 = !DILocation(line: 390, column: 12, scope: !998, atomGroup: 32, atomRank: 2)
!1129 = !DILocation(line: 391, column: 1, scope: !998)
!1130 = !DILocation(line: 390, column: 5, scope: !998, atomGroup: 32, atomRank: 1)
!1131 = !DISubprogram(name: "BtlStage_GetTop", scope: !2, file: !2, line: 79, type: !1132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1132 = !DISubroutineType(types: !1133)
!1133 = !{!24}
!1134 = !DISubprogram(name: "BtlStage_GetInnerRadius", scope: !2, file: !2, line: 78, type: !1132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1135 = !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !2, file: !2, line: 67, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1136 = !DISubprogram(name: "Vec3_Normalize", scope: !2, file: !2, line: 51, type: !1137, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1137 = !DISubroutineType(types: !1138)
!1138 = !{null, !662, !662}
!1139 = !DISubprogram(name: "Vec3_Dot", scope: !2, file: !2, line: 53, type: !1140, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1140 = !DISubroutineType(types: !1141)
!1141 = !{!24, !662, !662}
!1142 = !DISubprogram(name: "Vec3_RotateY", scope: !2, file: !2, line: 55, type: !1143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1143 = !DISubroutineType(types: !1144)
!1144 = !{null, !662, !662, !24}
!1145 = !DISubprogram(name: "Rand_Range", scope: !1146, file: !1146, line: 17, type: !1147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1146 = !DIFile(filename: "include/sys/rand.h", directory: "/src")
!1147 = !DISubroutineType(types: !1148)
!1148 = !{!14, !14}
!1149 = distinct !DISubprogram(name: "BtlAiMove_CalcTarget", scope: !2, file: !2, line: 395, type: !422, scopeLine: 395, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1150, keyInstructions: true)
!1150 = !{!1151, !1152, !1153, !1154, !1155, !1156, !1157, !1158, !1159, !1161, !1163, !1164, !1165, !1166, !1170, !1171, !1172, !1176, !1177}
!1151 = !DILocalVariable(name: "s", arg: 1, scope: !1149, file: !2, line: 395, type: !424)
!1152 = !DILocalVariable(name: "pos", scope: !1149, file: !2, line: 396, type: !19)
!1153 = !DILocalVariable(name: "opp", scope: !1149, file: !2, line: 397, type: !19)
!1154 = !DILocalVariable(name: "a", scope: !1149, file: !2, line: 398, type: !19)
!1155 = !DILocalVariable(name: "dir", scope: !1149, file: !2, line: 399, type: !19)
!1156 = !DILocalVariable(name: "ahead", scope: !1149, file: !2, line: 400, type: !19)
!1157 = !DILocalVariable(name: "tmp", scope: !1149, file: !2, line: 401, type: !19)
!1158 = !DILocalVariable(name: "seg", scope: !1149, file: !2, line: 402, type: !591)
!1159 = !DILocalVariable(name: "act", scope: !1149, file: !2, line: 403, type: !1160)
!1160 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!1161 = !DILocalVariable(name: "m", scope: !1149, file: !2, line: 404, type: !1162)
!1162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 32)
!1163 = !DILocalVariable(name: "rad", scope: !1149, file: !2, line: 405, type: !24)
!1164 = !DILocalVariable(name: "special", scope: !1149, file: !2, line: 406, type: !16)
!1165 = !DILocalVariable(name: "reach", scope: !1149, file: !2, line: 407, type: !24)
!1166 = !DILocalVariable(name: "__r2l3", scope: !1167, file: !2, line: 430, type: !24)
!1167 = distinct !DILexicalBlock(scope: !1168, file: !2, line: 430, column: 10)
!1168 = distinct !DILexicalBlock(scope: !1169, file: !2, line: 429, column: 40)
!1169 = distinct !DILexicalBlock(scope: !1149, file: !2, line: 429, column: 9)
!1170 = !DILocalVariable(name: "__r2l4", scope: !1167, file: !2, line: 430, type: !662)
!1171 = !DILocalVariable(name: "__r2l5", scope: !1167, file: !2, line: 430, type: !662)
!1172 = !DILocalVariable(name: "__r2l6", scope: !1173, file: !2, line: 448, type: !24)
!1173 = distinct !DILexicalBlock(scope: !1174, file: !2, line: 448, column: 10)
!1174 = distinct !DILexicalBlock(scope: !1175, file: !2, line: 447, column: 36)
!1175 = distinct !DILexicalBlock(scope: !1149, file: !2, line: 447, column: 9)
!1176 = !DILocalVariable(name: "__r2l7", scope: !1173, file: !2, line: 448, type: !662)
!1177 = !DILocalVariable(name: "__r2l8", scope: !1173, file: !2, line: 448, type: !662)
!1178 = distinct !DIAssignID()
!1179 = !DILocation(line: 0, scope: !1149)
!1180 = distinct !DIAssignID()
!1181 = distinct !DIAssignID()
!1182 = distinct !DIAssignID()
!1183 = distinct !DIAssignID()
!1184 = distinct !DIAssignID()
!1185 = distinct !DIAssignID()
!1186 = !DILocation(line: 396, column: 5, scope: !1149)
!1187 = !DILocation(line: 397, column: 5, scope: !1149)
!1188 = !DILocation(line: 398, column: 5, scope: !1149)
!1189 = !DILocation(line: 399, column: 5, scope: !1149)
!1190 = !DILocation(line: 400, column: 5, scope: !1149)
!1191 = !DILocation(line: 401, column: 5, scope: !1149)
!1192 = !DILocation(line: 402, column: 5, scope: !1149)
!1193 = !DILocation(line: 403, column: 41, scope: !1149, atomGroup: 1, atomRank: 3)
!1194 = !DILocation(line: 403, column: 37, scope: !1149, atomGroup: 1, atomRank: 2)
!1195 = !DILocation(line: 404, column: 44, scope: !1149, atomGroup: 2, atomRank: 3)
!1196 = !DILocation(line: 404, column: 40, scope: !1149, atomGroup: 2, atomRank: 2)
!1197 = !DILocation(line: 405, column: 15, scope: !1149, atomGroup: 3, atomRank: 2)
!1198 = !DILocation(line: 406, column: 19, scope: !1149, atomGroup: 4, atomRank: 2)
!1199 = !DILocation(line: 409, column: 26, scope: !1149)
!1200 = !DILocation(line: 409, column: 5, scope: !1149)
!1201 = !DILocation(line: 410, column: 9, scope: !1149, atomGroup: 5, atomRank: 1)
!1202 = distinct !DIAssignID()
!1203 = !DILocation(line: 411, column: 39, scope: !1149)
!1204 = !DILocation(line: 411, column: 24, scope: !1149)
!1205 = !DILocation(line: 411, column: 5, scope: !1149)
!1206 = !DILocation(line: 412, column: 15, scope: !1149)
!1207 = !DILocation(line: 412, column: 15, scope: !1149, atomGroup: 6, atomRank: 2)
!1208 = !DILocation(line: 412, column: 7, scope: !1149)
!1209 = !DILocation(line: 412, column: 9, scope: !1149, atomGroup: 6, atomRank: 1)
!1210 = distinct !DIAssignID()
!1211 = !DILocation(line: 413, column: 5, scope: !1149)
!1212 = !DILocation(line: 414, column: 5, scope: !1149)
!1213 = !DILocation(line: 415, column: 37, scope: !1149)
!1214 = !DILocation(line: 415, column: 26, scope: !1149)
!1215 = !DILocation(line: 415, column: 5, scope: !1149)
!1216 = !DILocation(line: 416, column: 17, scope: !1217, atomGroup: 7, atomRank: 2)
!1217 = distinct !DILexicalBlock(scope: !1149, file: !2, line: 416, column: 9)
!1218 = !DILocation(line: 0, scope: !1217)
!1219 = !DILocation(line: 416, column: 22, scope: !1217, atomGroup: 7, atomRank: 1)
!1220 = !DILocation(line: 416, column: 38, scope: !1217, atomGroup: 8, atomRank: 2)
!1221 = !DILocation(line: 416, column: 22, scope: !1217, atomGroup: 8, atomRank: 1)
!1222 = !DILocation(line: 417, column: 26, scope: !1223)
!1223 = distinct !DILexicalBlock(scope: !1217, file: !2, line: 416, column: 44)
!1224 = !DILocation(line: 417, column: 22, scope: !1223)
!1225 = !DILocation(line: 417, column: 9, scope: !1223)
!1226 = !DILocation(line: 418, column: 27, scope: !1223, atomGroup: 9, atomRank: 2)
!1227 = !DILocation(line: 418, column: 19, scope: !1223)
!1228 = !DILocation(line: 418, column: 21, scope: !1223, atomGroup: 9, atomRank: 1)
!1229 = !DILocation(line: 419, column: 5, scope: !1223)
!1230 = !DILocation(line: 419, column: 24, scope: !1231, atomGroup: 10, atomRank: 2)
!1231 = distinct !DILexicalBlock(scope: !1217, file: !2, line: 419, column: 16)
!1232 = !DILocation(line: 419, column: 24, scope: !1231, atomGroup: 10, atomRank: 1)
!1233 = !DILocation(line: 420, column: 35, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !1231, file: !2, line: 419, column: 30)
!1235 = !DILocation(line: 420, column: 46, scope: !1234)
!1236 = !DILocation(line: 420, column: 42, scope: !1234)
!1237 = !DILocation(line: 420, column: 9, scope: !1234)
!1238 = !DILocation(line: 421, column: 19, scope: !1234)
!1239 = !DILocation(line: 421, column: 21, scope: !1234)
!1240 = !DILocation(line: 421, column: 21, scope: !1234, atomGroup: 11, atomRank: 2)
!1241 = !DILocation(line: 421, column: 21, scope: !1234, atomGroup: 11, atomRank: 1)
!1242 = !DILocation(line: 422, column: 29, scope: !1234)
!1243 = !DILocation(line: 422, column: 45, scope: !1234, atomGroup: 12, atomRank: 3)
!1244 = !DILocation(line: 422, column: 23, scope: !1234, atomGroup: 12, atomRank: 2)
!1245 = !DILocation(line: 422, column: 21, scope: !1234, atomGroup: 12, atomRank: 1)
!1246 = !DILocation(line: 423, column: 29, scope: !1234)
!1247 = !DILocation(line: 423, column: 45, scope: !1234, atomGroup: 13, atomRank: 3)
!1248 = !DILocation(line: 423, column: 23, scope: !1234, atomGroup: 13, atomRank: 2)
!1249 = !DILocation(line: 423, column: 19, scope: !1234)
!1250 = !DILocation(line: 423, column: 21, scope: !1234, atomGroup: 13, atomRank: 1)
!1251 = !DILocation(line: 424, column: 5, scope: !1234)
!1252 = !DILocation(line: 425, column: 22, scope: !1253)
!1253 = distinct !DILexicalBlock(scope: !1231, file: !2, line: 424, column: 12)
!1254 = !DILocation(line: 425, column: 18, scope: !1253)
!1255 = !DILocation(line: 425, column: 9, scope: !1253)
!1256 = !DILocation(line: 429, column: 27, scope: !1169)
!1257 = !DILocation(line: 427, column: 38, scope: !1149)
!1258 = !DILocation(line: 427, column: 14, scope: !1149)
!1259 = !DILocation(line: 427, column: 45, scope: !1149)
!1260 = !DILocation(line: 427, column: 11, scope: !1149)
!1261 = !DILocation(line: 427, column: 11, scope: !1149, atomGroup: 14, atomRank: 2)
!1262 = !DILocation(line: 427, column: 11, scope: !1149, atomGroup: 14, atomRank: 1)
!1263 = distinct !DIAssignID()
!1264 = !DILocation(line: 428, column: 16, scope: !1149)
!1265 = !DILocation(line: 428, column: 16, scope: !1149, atomGroup: 15, atomRank: 2)
!1266 = !DILocation(line: 428, column: 16, scope: !1149, atomGroup: 15, atomRank: 1)
!1267 = !DILocation(line: 429, column: 31, scope: !1169)
!1268 = !DILocation(line: 429, column: 15, scope: !1169)
!1269 = !DILocation(line: 429, column: 13, scope: !1169, atomGroup: 16, atomRank: 2)
!1270 = !DILocation(line: 429, column: 13, scope: !1169, atomGroup: 16, atomRank: 1)
!1271 = !DILocation(line: 430, column: 40, scope: !1167)
!1272 = !DILocation(line: 430, column: 38, scope: !1167, atomGroup: 17, atomRank: 2)
!1273 = !DILocation(line: 0, scope: !1167)
!1274 = !DILocation(line: 430, column: 116, scope: !1167)
!1275 = !DILocation(line: 431, column: 9, scope: !1168)
!1276 = !DILocation(line: 432, column: 5, scope: !1168)
!1277 = !DILocation(line: 433, column: 16, scope: !1149, atomGroup: 20, atomRank: 1)
!1278 = distinct !DIAssignID()
!1279 = !DILocation(line: 434, column: 9, scope: !1149)
!1280 = !DILocation(line: 434, column: 17, scope: !1149, atomGroup: 21, atomRank: 1)
!1281 = distinct !DIAssignID()
!1282 = !DILocation(line: 435, column: 9, scope: !1283)
!1283 = distinct !DILexicalBlock(scope: !1149, file: !2, line: 435, column: 9)
!1284 = !DILocation(line: 435, column: 9, scope: !1283, atomGroup: 22, atomRank: 2)
!1285 = !DILocation(line: 435, column: 9, scope: !1283, atomGroup: 22, atomRank: 1)
!1286 = !DILocation(line: 436, column: 20, scope: !1287)
!1287 = distinct !DILexicalBlock(scope: !1283, file: !2, line: 435, column: 36)
!1288 = !DILocation(line: 436, column: 20, scope: !1287, atomGroup: 23, atomRank: 2)
!1289 = !DILocation(line: 436, column: 20, scope: !1287, atomGroup: 23, atomRank: 1)
!1290 = !DILocation(line: 437, column: 13, scope: !1291)
!1291 = distinct !DILexicalBlock(scope: !1287, file: !2, line: 437, column: 13)
!1292 = !DILocation(line: 437, column: 30, scope: !1291)
!1293 = !DILocation(line: 437, column: 33, scope: !1291, atomGroup: 24, atomRank: 2)
!1294 = !DILocation(line: 437, column: 33, scope: !1291, atomGroup: 24, atomRank: 1)
!1295 = !DILocation(line: 438, column: 24, scope: !1296)
!1296 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 437, column: 40)
!1297 = !DILocation(line: 438, column: 24, scope: !1296, atomGroup: 25, atomRank: 2)
!1298 = !DILocation(line: 438, column: 24, scope: !1296, atomGroup: 25, atomRank: 1)
!1299 = !DILocation(line: 439, column: 9, scope: !1296)
!1300 = !DILocation(line: 441, column: 37, scope: !1149)
!1301 = !DILocation(line: 441, column: 13, scope: !1149, atomGroup: 26, atomRank: 2)
!1302 = !DILocation(line: 442, column: 37, scope: !1149)
!1303 = !DILocation(line: 442, column: 14, scope: !1149)
!1304 = !DILocation(line: 442, column: 44, scope: !1149)
!1305 = !DILocation(line: 442, column: 11, scope: !1149, atomGroup: 27, atomRank: 2)
!1306 = !DILocation(line: 443, column: 31, scope: !1149)
!1307 = !DILocation(line: 443, column: 5, scope: !1149)
!1308 = !DILocation(line: 444, column: 5, scope: !1149)
!1309 = !DILocation(line: 445, column: 5, scope: !1149)
!1310 = !DILocation(line: 446, column: 5, scope: !1149)
!1311 = !DILocation(line: 447, column: 15, scope: !1175)
!1312 = !DILocation(line: 447, column: 13, scope: !1175, atomGroup: 28, atomRank: 2)
!1313 = !DILocation(line: 447, column: 13, scope: !1175, atomGroup: 28, atomRank: 1)
!1314 = !DILocation(line: 448, column: 40, scope: !1173)
!1315 = !DILocation(line: 448, column: 38, scope: !1173, atomGroup: 29, atomRank: 2)
!1316 = !DILocation(line: 0, scope: !1173)
!1317 = !DILocation(line: 448, column: 116, scope: !1173)
!1318 = !DILocation(line: 449, column: 9, scope: !1174)
!1319 = !DILocation(line: 450, column: 5, scope: !1174)
!1320 = !DILocation(line: 451, column: 16, scope: !1149)
!1321 = !DILocation(line: 451, column: 16, scope: !1149, atomGroup: 32, atomRank: 2)
!1322 = !DILocation(line: 451, column: 16, scope: !1149, atomGroup: 32, atomRank: 1)
!1323 = !DILocation(line: 452, column: 19, scope: !1149, atomGroup: 33, atomRank: 2)
!1324 = !DILocation(line: 452, column: 11, scope: !1149)
!1325 = !DILocation(line: 452, column: 13, scope: !1149, atomGroup: 33, atomRank: 1)
!1326 = distinct !DIAssignID()
!1327 = !DILocation(line: 453, column: 16, scope: !1149, atomGroup: 34, atomRank: 1)
!1328 = distinct !DIAssignID()
!1329 = !DILocation(line: 454, column: 14, scope: !1149, atomGroup: 35, atomRank: 1)
!1330 = distinct !DIAssignID()
!1331 = !DILocation(line: 455, column: 9, scope: !1332)
!1332 = distinct !DILexicalBlock(scope: !1149, file: !2, line: 455, column: 9)
!1333 = !DILocation(line: 455, column: 9, scope: !1332, atomGroup: 36, atomRank: 2)
!1334 = !DILocation(line: 455, column: 9, scope: !1332, atomGroup: 36, atomRank: 1)
!1335 = !DILocation(line: 456, column: 20, scope: !1336)
!1336 = distinct !DILexicalBlock(scope: !1332, file: !2, line: 455, column: 36)
!1337 = !DILocation(line: 456, column: 20, scope: !1336, atomGroup: 37, atomRank: 2)
!1338 = !DILocation(line: 456, column: 20, scope: !1336, atomGroup: 37, atomRank: 1)
!1339 = !DILocation(line: 457, column: 5, scope: !1336)
!1340 = !DILocation(line: 458, column: 1, scope: !1149)
!1341 = !DILocation(line: 458, column: 1, scope: !1149, atomGroup: 38, atomRank: 1)
!1342 = !DISubprogram(name: "BtlStage_GetRadius", scope: !2, file: !2, line: 77, type: !1132, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1343 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !2, file: !2, line: 62, type: !285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1344 = !DISubprogram(name: "Vec4_Scale", scope: !2, file: !2, line: 50, type: !1143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1345 = !DISubprogram(name: "Vec4_SetZero", scope: !2, file: !2, line: 54, type: !1346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1346 = !DISubroutineType(types: !1347)
!1347 = !{null, !662}
!1348 = !DISubprogram(name: "BtlStage_GetStartPlace", scope: !2, file: !2, line: 80, type: !1349, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1349 = !DISubroutineType(types: !1350)
!1350 = !{null, !16, !662, !662, !16}
!1351 = !DISubprogram(name: "Vec3_Add", scope: !2, file: !2, line: 48, type: !667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1352 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !2, file: !2, line: 69, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1353 = !DISubprogram(name: "BtlCharApi_GetSpeed", scope: !2, file: !2, line: 68, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1354 = !DISubprogram(name: "BtlCharApi_GetVelocity", scope: !2, file: !2, line: 70, type: !660, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1355 = distinct !DISubprogram(name: "BtlAiMove_IsNear", scope: !2, file: !2, line: 462, type: !1356, scopeLine: 462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1358, keyInstructions: true)
!1356 = !DISubroutineType(types: !1357)
!1357 = !{!16, !424, !662, !16}
!1358 = !{!1359, !1360, !1361, !1362, !1363, !1364, !1365}
!1359 = !DILocalVariable(name: "s", arg: 1, scope: !1355, file: !2, line: 462, type: !424)
!1360 = !DILocalVariable(name: "p", arg: 2, scope: !1355, file: !2, line: 462, type: !662)
!1361 = !DILocalVariable(name: "flat", arg: 3, scope: !1355, file: !2, line: 462, type: !16)
!1362 = !DILocalVariable(name: "pos", scope: !1355, file: !2, line: 463, type: !19)
!1363 = !DILocalVariable(name: "d", scope: !1355, file: !2, line: 464, type: !19)
!1364 = !DILocalVariable(name: "m", scope: !1355, file: !2, line: 465, type: !1162)
!1365 = !DILocalVariable(name: "len", scope: !1355, file: !2, line: 466, type: !24)
!1366 = distinct !DIAssignID()
!1367 = !DILocation(line: 0, scope: !1355)
!1368 = distinct !DIAssignID()
!1369 = !DILocation(line: 463, column: 5, scope: !1355)
!1370 = !DILocation(line: 464, column: 5, scope: !1355)
!1371 = !DILocation(line: 465, column: 44, scope: !1355, atomGroup: 1, atomRank: 3)
!1372 = !DILocation(line: 465, column: 40, scope: !1355, atomGroup: 1, atomRank: 2)
!1373 = !DILocation(line: 468, column: 26, scope: !1355)
!1374 = !DILocation(line: 468, column: 5, scope: !1355)
!1375 = !DILocation(line: 469, column: 5, scope: !1355)
!1376 = !DILocation(line: 470, column: 12, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1355, file: !2, line: 470, column: 9)
!1378 = !DILocation(line: 470, column: 17, scope: !1377, atomGroup: 2, atomRank: 2)
!1379 = !DILocation(line: 470, column: 22, scope: !1377, atomGroup: 2, atomRank: 1)
!1380 = !DILocation(line: 471, column: 11, scope: !1381)
!1381 = distinct !DILexicalBlock(scope: !1377, file: !2, line: 470, column: 36)
!1382 = !DILocation(line: 471, column: 13, scope: !1381, atomGroup: 4, atomRank: 1)
!1383 = distinct !DIAssignID()
!1384 = !DILocation(line: 472, column: 5, scope: !1381)
!1385 = !DILocation(line: 473, column: 11, scope: !1355, atomGroup: 5, atomRank: 2)
!1386 = !DILocation(line: 474, column: 13, scope: !1387, atomGroup: 6, atomRank: 2)
!1387 = distinct !DILexicalBlock(scope: !1355, file: !2, line: 474, column: 9)
!1388 = !DILocation(line: 474, column: 13, scope: !1387, atomGroup: 6, atomRank: 1)
!1389 = !DILocation(line: 477, column: 38, scope: !1390)
!1390 = distinct !DILexicalBlock(scope: !1355, file: !2, line: 477, column: 9)
!1391 = !DILocation(line: 477, column: 15, scope: !1390)
!1392 = !DILocation(line: 477, column: 45, scope: !1390)
!1393 = !DILocation(line: 477, column: 13, scope: !1390, atomGroup: 8, atomRank: 2)
!1394 = !DILocation(line: 481, column: 1, scope: !1355)
!1395 = !DILocation(line: 481, column: 1, scope: !1355, atomGroup: 11, atomRank: 1)
!1396 = distinct !DISubprogram(name: "BtlAiMove_BuildPath", scope: !2, file: !2, line: 484, type: !1397, scopeLine: 484, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1399, keyInstructions: true)
!1397 = !DISubroutineType(types: !1398)
!1398 = !{!16, !424}
!1399 = !{!1400, !1401, !1402, !1403, !1405}
!1400 = !DILocalVariable(name: "s", arg: 1, scope: !1396, file: !2, line: 484, type: !424)
!1401 = !DILocalVariable(name: "pos", scope: !1396, file: !2, line: 485, type: !19)
!1402 = !DILocalVariable(name: "d", scope: !1396, file: !2, line: 486, type: !19)
!1403 = !DILocalVariable(name: "path", scope: !1396, file: !2, line: 487, type: !1404)
!1404 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 32)
!1405 = !DILocalVariable(name: "m", scope: !1396, file: !2, line: 488, type: !1162)
!1406 = distinct !DIAssignID()
!1407 = !DILocation(line: 0, scope: !1396)
!1408 = distinct !DIAssignID()
!1409 = !DILocation(line: 485, column: 5, scope: !1396)
!1410 = !DILocation(line: 486, column: 5, scope: !1396)
!1411 = !DILocation(line: 487, column: 47, scope: !1396)
!1412 = !DILocation(line: 487, column: 52, scope: !1396, atomGroup: 1, atomRank: 3)
!1413 = !DILocation(line: 487, column: 43, scope: !1396, atomGroup: 1, atomRank: 2)
!1414 = !DILocation(line: 488, column: 40, scope: !1396, atomGroup: 2, atomRank: 2)
!1415 = !DILocation(line: 490, column: 26, scope: !1396)
!1416 = !DILocation(line: 490, column: 5, scope: !1396)
!1417 = !DILocation(line: 491, column: 36, scope: !1396)
!1418 = !DILocation(line: 491, column: 5, scope: !1396)
!1419 = !DILocation(line: 492, column: 8, scope: !1396)
!1420 = !DILocation(line: 492, column: 18, scope: !1396, atomGroup: 3, atomRank: 1)
!1421 = !DILocation(line: 493, column: 15, scope: !1422)
!1422 = distinct !DILexicalBlock(scope: !1396, file: !2, line: 493, column: 9)
!1423 = !DILocation(line: 493, column: 21, scope: !1422, atomGroup: 4, atomRank: 2)
!1424 = !DILocation(line: 493, column: 21, scope: !1422, atomGroup: 4, atomRank: 1)
!1425 = !DILocation(line: 494, column: 51, scope: !1426)
!1426 = distinct !DILexicalBlock(scope: !1422, file: !2, line: 493, column: 26)
!1427 = !DILocation(line: 494, column: 22, scope: !1426)
!1428 = !DILocation(line: 494, column: 9, scope: !1426)
!1429 = !DILocation(line: 495, column: 21, scope: !1426, atomGroup: 5, atomRank: 2)
!1430 = !DILocation(line: 496, column: 9, scope: !1426, atomGroup: 6, atomRank: 1)
!1431 = !DILocation(line: 500, column: 1, scope: !1396)
!1432 = !DILocation(line: 500, column: 1, scope: !1396, atomGroup: 9, atomRank: 1)
!1433 = !DISubprogram(name: "StgNav_FindPath", scope: !2, file: !2, line: 85, type: !1434, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1434 = !DISubroutineType(types: !1435)
!1435 = !{null, !662, !662, !1436}
!1436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 64)
!1437 = distinct !DISubprogram(name: "BtlAiMove_Check", scope: !2, file: !2, line: 504, type: !1397, scopeLine: 504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1438, keyInstructions: true)
!1438 = !{!1439, !1440, !1441, !1442, !1443, !1444, !1445, !1446, !1447, !1448}
!1439 = !DILocalVariable(name: "s", arg: 1, scope: !1437, file: !2, line: 504, type: !424)
!1440 = !DILocalVariable(name: "pos", scope: !1437, file: !2, line: 505, type: !19)
!1441 = !DILocalVariable(name: "opp", scope: !1437, file: !2, line: 506, type: !19)
!1442 = !DILocalVariable(name: "d", scope: !1437, file: !2, line: 507, type: !19)
!1443 = !DILocalVariable(name: "seg", scope: !1437, file: !2, line: 508, type: !591)
!1444 = !DILocalVariable(name: "skip", scope: !1437, file: !2, line: 509, type: !16)
!1445 = !DILocalVariable(name: "m", scope: !1437, file: !2, line: 510, type: !1162)
!1446 = !DILocalVariable(name: "act", scope: !1437, file: !2, line: 511, type: !1160)
!1447 = !DILocalVariable(name: "path", scope: !1437, file: !2, line: 512, type: !1404)
!1448 = !DILocalVariable(name: "state", scope: !1437, file: !2, line: 513, type: !16)
!1449 = distinct !DIAssignID()
!1450 = !DILocation(line: 0, scope: !1396, inlinedAt: !1451)
!1451 = distinct !DILocation(line: 565, column: 12, scope: !1437)
!1452 = distinct !DIAssignID()
!1453 = distinct !DIAssignID()
!1454 = !DILocation(line: 0, scope: !1355, inlinedAt: !1455)
!1455 = distinct !DILocation(line: 554, column: 9, scope: !1456)
!1456 = distinct !DILexicalBlock(scope: !1437, file: !2, line: 554, column: 9)
!1457 = distinct !DIAssignID()
!1458 = distinct !DIAssignID()
!1459 = !DILocation(line: 0, scope: !1355, inlinedAt: !1460)
!1460 = distinct !DILocation(line: 531, column: 21, scope: !1461)
!1461 = distinct !DILexicalBlock(scope: !1462, file: !2, line: 531, column: 13)
!1462 = distinct !DILexicalBlock(scope: !1463, file: !2, line: 518, column: 28)
!1463 = distinct !DILexicalBlock(scope: !1437, file: !2, line: 518, column: 9)
!1464 = distinct !DIAssignID()
!1465 = distinct !DIAssignID()
!1466 = !DILocation(line: 0, scope: !1437)
!1467 = distinct !DIAssignID()
!1468 = distinct !DIAssignID()
!1469 = distinct !DIAssignID()
!1470 = !DILocation(line: 505, column: 5, scope: !1437)
!1471 = !DILocation(line: 506, column: 5, scope: !1437)
!1472 = !DILocation(line: 507, column: 5, scope: !1437)
!1473 = !DILocation(line: 508, column: 5, scope: !1437)
!1474 = !DILocation(line: 510, column: 44, scope: !1437, atomGroup: 2, atomRank: 3)
!1475 = !DILocation(line: 510, column: 40, scope: !1437, atomGroup: 2, atomRank: 2)
!1476 = !DILocation(line: 511, column: 41, scope: !1437, atomGroup: 3, atomRank: 3)
!1477 = !DILocation(line: 511, column: 37, scope: !1437, atomGroup: 3, atomRank: 2)
!1478 = !DILocation(line: 512, column: 52, scope: !1437, atomGroup: 4, atomRank: 3)
!1479 = !DILocation(line: 512, column: 43, scope: !1437, atomGroup: 4, atomRank: 2)
!1480 = !DILocation(line: 513, column: 41, scope: !1437)
!1481 = !DILocation(line: 513, column: 17, scope: !1437, atomGroup: 5, atomRank: 2)
!1482 = !DILocation(line: 515, column: 12, scope: !1483)
!1483 = distinct !DILexicalBlock(scope: !1437, file: !2, line: 515, column: 9)
!1484 = !DILocation(line: 515, column: 22, scope: !1483, atomGroup: 6, atomRank: 2)
!1485 = !DILocation(line: 515, column: 22, scope: !1483, atomGroup: 6, atomRank: 1)
!1486 = !DILocation(line: 516, column: 21, scope: !1487, atomGroup: 7, atomRank: 2)
!1487 = distinct !DILexicalBlock(scope: !1483, file: !2, line: 515, column: 27)
!1488 = !DILocation(line: 516, column: 21, scope: !1487, atomGroup: 7, atomRank: 1)
!1489 = !DILocation(line: 517, column: 5, scope: !1487)
!1490 = !DILocation(line: 518, column: 14, scope: !1463)
!1491 = !DILocation(line: 518, column: 20, scope: !1463)
!1492 = !DILocation(line: 518, column: 20, scope: !1463, atomGroup: 8, atomRank: 2)
!1493 = !DILocation(line: 518, column: 20, scope: !1463, atomGroup: 8, atomRank: 1)
!1494 = !DILocation(line: 519, column: 26, scope: !1495)
!1495 = distinct !DILexicalBlock(scope: !1462, file: !2, line: 519, column: 13)
!1496 = !DILocation(line: 519, column: 26, scope: !1495, atomGroup: 9, atomRank: 2)
!1497 = !DILocation(line: 519, column: 13, scope: !1495, atomGroup: 9, atomRank: 1)
!1498 = !DILocation(line: 522, column: 19, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1462, file: !2, line: 522, column: 13)
!1500 = !DILocation(line: 522, column: 25, scope: !1499, atomGroup: 11, atomRank: 2)
!1501 = !DILocation(line: 522, column: 25, scope: !1499, atomGroup: 11, atomRank: 1)
!1502 = !DILocation(line: 525, column: 30, scope: !1462)
!1503 = !DILocation(line: 525, column: 9, scope: !1462)
!1504 = !DILocation(line: 526, column: 19, scope: !1505)
!1505 = distinct !DILexicalBlock(scope: !1462, file: !2, line: 526, column: 13)
!1506 = !DILocation(line: 526, column: 25, scope: !1505, atomGroup: 13, atomRank: 2)
!1507 = !DILocation(line: 526, column: 25, scope: !1505, atomGroup: 13, atomRank: 1)
!1508 = !DILocation(line: 527, column: 24, scope: !1509, atomGroup: 14, atomRank: 1)
!1509 = distinct !DILexicalBlock(scope: !1505, file: !2, line: 526, column: 31)
!1510 = distinct !DIAssignID()
!1511 = !DILocation(line: 528, column: 53, scope: !1509)
!1512 = !DILocation(line: 528, column: 13, scope: !1509)
!1513 = !DILocation(line: 528, column: 58, scope: !1509)
!1514 = !DILocation(line: 528, column: 58, scope: !1509, atomGroup: 15, atomRank: 1)
!1515 = distinct !DIAssignID()
!1516 = !DILocation(line: 529, column: 20, scope: !1509)
!1517 = !DILocation(line: 529, column: 46, scope: !1509, atomGroup: 16, atomRank: 3)
!1518 = !DILocation(line: 531, column: 18, scope: !1461, atomGroup: 17, atomRank: 1)
!1519 = !DILocation(line: 531, column: 86, scope: !1461)
!1520 = !DILocation(line: 531, column: 70, scope: !1461)
!1521 = !DILocation(line: 531, column: 41, scope: !1461)
!1522 = !DILocation(line: 463, column: 5, scope: !1355, inlinedAt: !1460)
!1523 = !DILocation(line: 464, column: 5, scope: !1355, inlinedAt: !1460)
!1524 = !DILocation(line: 468, column: 26, scope: !1355, inlinedAt: !1460)
!1525 = !DILocation(line: 468, column: 5, scope: !1355, inlinedAt: !1460)
!1526 = !DILocation(line: 469, column: 5, scope: !1355, inlinedAt: !1460)
!1527 = !DILocation(line: 471, column: 11, scope: !1381, inlinedAt: !1460)
!1528 = !DILocation(line: 471, column: 13, scope: !1381, inlinedAt: !1460, atomGroup: 4, atomRank: 1)
!1529 = distinct !DIAssignID()
!1530 = !DILocation(line: 473, column: 11, scope: !1355, inlinedAt: !1460, atomGroup: 5, atomRank: 2)
!1531 = !DILocation(line: 474, column: 13, scope: !1387, inlinedAt: !1460, atomGroup: 6, atomRank: 2)
!1532 = !DILocation(line: 474, column: 13, scope: !1387, inlinedAt: !1460, atomGroup: 6, atomRank: 1)
!1533 = !DILocation(line: 481, column: 1, scope: !1355, inlinedAt: !1460)
!1534 = !DILocation(line: 531, column: 18, scope: !1461, atomGroup: 80, atomRank: 1)
!1535 = !DILocation(line: 477, column: 38, scope: !1390, inlinedAt: !1460)
!1536 = !DILocation(line: 477, column: 15, scope: !1390, inlinedAt: !1460)
!1537 = !DILocation(line: 477, column: 45, scope: !1390, inlinedAt: !1460)
!1538 = !DILocation(line: 477, column: 13, scope: !1390, inlinedAt: !1460, atomGroup: 8, atomRank: 2)
!1539 = !DILocation(line: 531, column: 18, scope: !1461, atomGroup: 18, atomRank: 1)
!1540 = !DILocation(line: 532, column: 24, scope: !1541)
!1541 = distinct !DILexicalBlock(scope: !1461, file: !2, line: 531, column: 102)
!1542 = !DILocation(line: 532, column: 24, scope: !1541, atomGroup: 19, atomRank: 2)
!1543 = !DILocation(line: 532, column: 24, scope: !1541, atomGroup: 19, atomRank: 1)
!1544 = !DILocation(line: 533, column: 16, scope: !1541)
!1545 = !DILocation(line: 533, column: 27, scope: !1541, atomGroup: 20, atomRank: 1)
!1546 = !DILocation(line: 534, column: 23, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1541, file: !2, line: 534, column: 17)
!1548 = !DILocation(line: 534, column: 29, scope: !1547, atomGroup: 21, atomRank: 2)
!1549 = !DILocation(line: 534, column: 29, scope: !1547, atomGroup: 21, atomRank: 1)
!1550 = !DILocation(line: 537, column: 29, scope: !1551)
!1551 = distinct !DILexicalBlock(scope: !1541, file: !2, line: 537, column: 17)
!1552 = !DILocation(line: 537, column: 37, scope: !1551, atomGroup: 23, atomRank: 2)
!1553 = !DILocation(line: 537, column: 37, scope: !1551, atomGroup: 23, atomRank: 1)
!1554 = !DILocation(line: 540, column: 55, scope: !1541)
!1555 = !DILocation(line: 540, column: 26, scope: !1541)
!1556 = !DILocation(line: 540, column: 13, scope: !1541)
!1557 = !DILocation(line: 541, column: 25, scope: !1541, atomGroup: 25, atomRank: 2)
!1558 = !DILocation(line: 541, column: 16, scope: !1541)
!1559 = !DILocation(line: 541, column: 23, scope: !1541, atomGroup: 25, atomRank: 1)
!1560 = !DILocation(line: 542, column: 9, scope: !1541)
!1561 = !DILocation(line: 543, column: 16, scope: !1562)
!1562 = distinct !DILexicalBlock(scope: !1462, file: !2, line: 543, column: 13)
!1563 = !DILocation(line: 543, column: 26, scope: !1562, atomGroup: 26, atomRank: 2)
!1564 = !DILocation(line: 543, column: 26, scope: !1562, atomGroup: 26, atomRank: 1)
!1565 = !DILocation(line: 544, column: 47, scope: !1566)
!1566 = distinct !DILexicalBlock(scope: !1562, file: !2, line: 543, column: 32)
!1567 = !DILocation(line: 544, column: 32, scope: !1566)
!1568 = !DILocation(line: 544, column: 13, scope: !1566)
!1569 = !DILocation(line: 545, column: 13, scope: !1566)
!1570 = !DILocation(line: 546, column: 33, scope: !1571)
!1571 = distinct !DILexicalBlock(scope: !1566, file: !2, line: 546, column: 17)
!1572 = !DILocation(line: 546, column: 31, scope: !1571, atomGroup: 27, atomRank: 2)
!1573 = !DILocation(line: 546, column: 31, scope: !1571, atomGroup: 27, atomRank: 1)
!1574 = !DILocation(line: 547, column: 21, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1576, file: !2, line: 547, column: 21)
!1576 = distinct !DILexicalBlock(scope: !1571, file: !2, line: 546, column: 50)
!1577 = !DILocation(line: 547, column: 21, scope: !1575, atomGroup: 28, atomRank: 2)
!1578 = !DILocation(line: 547, column: 21, scope: !1575, atomGroup: 28, atomRank: 1)
!1579 = !DILocation(line: 552, column: 9, scope: !1462, atomGroup: 30, atomRank: 1)
!1580 = !DILocation(line: 554, column: 33, scope: !1456)
!1581 = !DILocation(line: 554, column: 29, scope: !1456)
!1582 = !DILocation(line: 463, column: 5, scope: !1355, inlinedAt: !1455)
!1583 = !DILocation(line: 464, column: 5, scope: !1355, inlinedAt: !1455)
!1584 = !DILocation(line: 468, column: 26, scope: !1355, inlinedAt: !1455)
!1585 = !DILocation(line: 468, column: 5, scope: !1355, inlinedAt: !1455)
!1586 = !DILocation(line: 469, column: 5, scope: !1355, inlinedAt: !1455)
!1587 = !DILocation(line: 470, column: 12, scope: !1377, inlinedAt: !1455)
!1588 = !DILocation(line: 470, column: 17, scope: !1377, inlinedAt: !1455, atomGroup: 2, atomRank: 2)
!1589 = !DILocation(line: 470, column: 22, scope: !1377, inlinedAt: !1455, atomGroup: 2, atomRank: 1)
!1590 = !DILocation(line: 471, column: 11, scope: !1381, inlinedAt: !1455)
!1591 = !DILocation(line: 471, column: 13, scope: !1381, inlinedAt: !1455, atomGroup: 4, atomRank: 1)
!1592 = distinct !DIAssignID()
!1593 = !DILocation(line: 472, column: 5, scope: !1381, inlinedAt: !1455)
!1594 = !DILocation(line: 473, column: 11, scope: !1355, inlinedAt: !1455, atomGroup: 5, atomRank: 2)
!1595 = !DILocation(line: 474, column: 13, scope: !1387, inlinedAt: !1455, atomGroup: 6, atomRank: 2)
!1596 = !DILocation(line: 474, column: 13, scope: !1387, inlinedAt: !1455, atomGroup: 6, atomRank: 1)
!1597 = !DILocation(line: 481, column: 1, scope: !1355, inlinedAt: !1455)
!1598 = !DILocation(line: 554, column: 9, scope: !1456, atomGroup: 81, atomRank: 1)
!1599 = !DILocation(line: 477, column: 38, scope: !1390, inlinedAt: !1455)
!1600 = !DILocation(line: 477, column: 15, scope: !1390, inlinedAt: !1455)
!1601 = !DILocation(line: 477, column: 45, scope: !1390, inlinedAt: !1455)
!1602 = !DILocation(line: 477, column: 13, scope: !1390, inlinedAt: !1455, atomGroup: 8, atomRank: 2)
!1603 = !DILocation(line: 554, column: 9, scope: !1456, atomGroup: 31, atomRank: 1)
!1604 = !DILocation(line: 555, column: 15, scope: !1605)
!1605 = distinct !DILexicalBlock(scope: !1606, file: !2, line: 555, column: 13)
!1606 = distinct !DILexicalBlock(scope: !1456, file: !2, line: 554, column: 45)
!1607 = !DILocation(line: 555, column: 23, scope: !1605)
!1608 = !DILocation(line: 555, column: 29, scope: !1605)
!1609 = !DILocation(line: 555, column: 29, scope: !1605, atomGroup: 32, atomRank: 2)
!1610 = !DILocation(line: 555, column: 13, scope: !1605, atomGroup: 32, atomRank: 1)
!1611 = !DILocation(line: 559, column: 16, scope: !1612)
!1612 = distinct !DILexicalBlock(scope: !1437, file: !2, line: 559, column: 9)
!1613 = !DILocation(line: 559, column: 22, scope: !1612)
!1614 = !DILocation(line: 559, column: 22, scope: !1612, atomGroup: 34, atomRank: 2)
!1615 = !DILocation(line: 559, column: 9, scope: !1612, atomGroup: 34, atomRank: 1)
!1616 = !DILocation(line: 562, column: 21, scope: !1617)
!1617 = distinct !DILexicalBlock(scope: !1437, file: !2, line: 562, column: 9)
!1618 = !DILocation(line: 562, column: 21, scope: !1617, atomGroup: 36, atomRank: 2)
!1619 = !DILocation(line: 562, column: 29, scope: !1617, atomGroup: 36, atomRank: 1)
!1620 = !DILocation(line: 562, column: 35, scope: !1617)
!1621 = !DILocation(line: 562, column: 40, scope: !1617, atomGroup: 37, atomRank: 2)
!1622 = !DILocation(line: 562, column: 29, scope: !1617, atomGroup: 37, atomRank: 1)
!1623 = !DILocation(line: 485, column: 5, scope: !1396, inlinedAt: !1451)
!1624 = !DILocation(line: 486, column: 5, scope: !1396, inlinedAt: !1451)
!1625 = !DILocation(line: 490, column: 26, scope: !1396, inlinedAt: !1451)
!1626 = !DILocation(line: 490, column: 5, scope: !1396, inlinedAt: !1451)
!1627 = !DILocation(line: 491, column: 36, scope: !1396, inlinedAt: !1451)
!1628 = !DILocation(line: 491, column: 5, scope: !1396, inlinedAt: !1451)
!1629 = !DILocation(line: 492, column: 18, scope: !1396, inlinedAt: !1451, atomGroup: 3, atomRank: 1)
!1630 = !DILocation(line: 493, column: 15, scope: !1422, inlinedAt: !1451)
!1631 = !DILocation(line: 493, column: 21, scope: !1422, inlinedAt: !1451, atomGroup: 4, atomRank: 2)
!1632 = !DILocation(line: 493, column: 21, scope: !1422, inlinedAt: !1451, atomGroup: 4, atomRank: 1)
!1633 = !DILocation(line: 500, column: 1, scope: !1396, inlinedAt: !1451)
!1634 = !DILocation(line: 565, column: 12, scope: !1437)
!1635 = !DILocation(line: 494, column: 51, scope: !1426, inlinedAt: !1451)
!1636 = !DILocation(line: 494, column: 22, scope: !1426, inlinedAt: !1451)
!1637 = !DILocation(line: 494, column: 9, scope: !1426, inlinedAt: !1451)
!1638 = !DILocation(line: 495, column: 21, scope: !1426, inlinedAt: !1451, atomGroup: 5, atomRank: 2)
!1639 = !DILocation(line: 565, column: 12, scope: !1437, atomGroup: 39, atomRank: 2)
!1640 = !DILocation(line: 566, column: 1, scope: !1437)
!1641 = !DILocation(line: 566, column: 1, scope: !1437, atomGroup: 40, atomRank: 1)
!1642 = !DISubprogram(name: "BtlCharApi_GetUnk974", scope: !2, file: !2, line: 73, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1643 = distinct !DISubprogram(name: "BtlAiMove_Steer", scope: !2, file: !2, line: 572, type: !1644, scopeLine: 572, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1646, keyInstructions: true)
!1644 = !DISubroutineType(types: !1645)
!1645 = !{null, !424, !662, !16}
!1646 = !{!1647, !1648, !1649, !1650, !1651, !1652, !1653, !1655, !1656, !1657, !1658, !1659, !1669, !1670, !1671, !1672, !1673, !1674, !1675, !1676, !1677}
!1647 = !DILocalVariable(name: "s", arg: 1, scope: !1643, file: !2, line: 572, type: !424)
!1648 = !DILocalVariable(name: "to", arg: 2, scope: !1643, file: !2, line: 572, type: !662)
!1649 = !DILocalVariable(name: "kind", arg: 3, scope: !1643, file: !2, line: 572, type: !16)
!1650 = !DILocalVariable(name: "pos", scope: !1643, file: !2, line: 573, type: !19)
!1651 = !DILocalVariable(name: "d", scope: !1643, file: !2, line: 574, type: !19)
!1652 = !DILocalVariable(name: "opp", scope: !1643, file: !2, line: 575, type: !19)
!1653 = !DILocalVariable(name: "flags", scope: !1643, file: !2, line: 576, type: !1654)
!1654 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!1655 = !DILocalVariable(name: "cls", scope: !1643, file: !2, line: 577, type: !16)
!1656 = !DILocalVariable(name: "hold", scope: !1643, file: !2, line: 578, type: !16)
!1657 = !DILocalVariable(name: "m", scope: !1643, file: !2, line: 579, type: !1162)
!1658 = !DILocalVariable(name: "press", scope: !1643, file: !2, line: 580, type: !16)
!1659 = !DILocalVariable(name: "chr", scope: !1643, file: !2, line: 581, type: !1660)
!1660 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1661, size: 32)
!1661 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAiMgrChr", file: !592, line: 44, baseType: !1662)
!1662 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAiMgrChr", file: !592, line: 41, size: 8768, elements: !1663)
!1663 = !{!1664, !1668}
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "unk000", scope: !1662, file: !592, line: 42, baseType: !1665, size: 8736)
!1665 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 8736, elements: !1666)
!1666 = !{!1667}
!1667 = !DISubrange(count: 1092)
!1668 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !1662, file: !592, line: 43, baseType: !24, size: 32, offset: 8736)
!1669 = !DILocalVariable(name: "tbl", scope: !1643, file: !2, line: 582, type: !314)
!1670 = !DILocalVariable(name: "side", scope: !1643, file: !2, line: 583, type: !16)
!1671 = !DILocalVariable(name: "mgr", scope: !1643, file: !2, line: 584, type: !300)
!1672 = !DILocalVariable(name: "fly", scope: !1643, file: !2, line: 585, type: !16)
!1673 = !DILocalVariable(name: "dy", scope: !1643, file: !2, line: 586, type: !24)
!1674 = !DILocalVariable(name: "len", scope: !1643, file: !2, line: 587, type: !24)
!1675 = !DILocalVariable(name: "yaw", scope: !1643, file: !2, line: 588, type: !24)
!1676 = !DILocalVariable(name: "x", scope: !1643, file: !2, line: 589, type: !24)
!1677 = !DILocalVariable(name: "y", scope: !1643, file: !2, line: 590, type: !24)
!1678 = distinct !DIAssignID()
!1679 = !DILocation(line: 0, scope: !1643)
!1680 = distinct !DIAssignID()
!1681 = distinct !DIAssignID()
!1682 = !DILocation(line: 573, column: 5, scope: !1643)
!1683 = !DILocation(line: 574, column: 5, scope: !1643)
!1684 = !DILocation(line: 575, column: 5, scope: !1643)
!1685 = !DILocation(line: 579, column: 44, scope: !1643, atomGroup: 2, atomRank: 3)
!1686 = !DILocation(line: 579, column: 40, scope: !1643, atomGroup: 2, atomRank: 2)
!1687 = !DILocation(line: 581, column: 55, scope: !1643)
!1688 = !DILocation(line: 581, column: 40, scope: !1643, atomGroup: 4, atomRank: 3)
!1689 = !DILocation(line: 581, column: 40, scope: !1643, atomGroup: 4, atomRank: 2)
!1690 = !DILocation(line: 592, column: 11, scope: !1643, atomGroup: 5, atomRank: 2)
!1691 = !DILocation(line: 593, column: 15, scope: !1643, atomGroup: 6, atomRank: 2)
!1692 = !DILocation(line: 594, column: 17, scope: !1643)
!1693 = !DILocation(line: 594, column: 13, scope: !1643, atomGroup: 7, atomRank: 2)
!1694 = !DILocation(line: 595, column: 16, scope: !1643)
!1695 = !DILocation(line: 595, column: 22, scope: !1643)
!1696 = !DILocation(line: 595, column: 22, scope: !1643, atomGroup: 8, atomRank: 2)
!1697 = !DILocation(line: 596, column: 16, scope: !1643)
!1698 = !DILocation(line: 596, column: 25, scope: !1643)
!1699 = !DILocation(line: 596, column: 11, scope: !1643)
!1700 = !DILocation(line: 596, column: 11, scope: !1643, atomGroup: 9, atomRank: 3)
!1701 = !DILocation(line: 597, column: 36, scope: !1643)
!1702 = !DILocation(line: 597, column: 11, scope: !1643, atomGroup: 10, atomRank: 2)
!1703 = !DILocation(line: 598, column: 26, scope: !1643)
!1704 = !DILocation(line: 598, column: 5, scope: !1643)
!1705 = !DILocation(line: 599, column: 39, scope: !1643)
!1706 = !DILocation(line: 599, column: 24, scope: !1643)
!1707 = !DILocation(line: 599, column: 5, scope: !1643)
!1708 = !DILocation(line: 600, column: 14, scope: !1643)
!1709 = !DILocation(line: 600, column: 22, scope: !1643)
!1710 = !DILocation(line: 600, column: 16, scope: !1643, atomGroup: 11, atomRank: 2)
!1711 = !DILocation(line: 601, column: 5, scope: !1643)
!1712 = !DILocation(line: 602, column: 13, scope: !1643)
!1713 = !DILocation(line: 602, column: 15, scope: !1643, atomGroup: 13, atomRank: 1)
!1714 = distinct !DIAssignID()
!1715 = !DILocation(line: 602, column: 7, scope: !1643)
!1716 = !DILocation(line: 602, column: 9, scope: !1643, atomGroup: 12, atomRank: 1)
!1717 = distinct !DIAssignID()
!1718 = !DILocation(line: 603, column: 11, scope: !1643, atomGroup: 14, atomRank: 2)
!1719 = !DILocation(line: 604, column: 39, scope: !1720)
!1720 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 604, column: 9)
!1721 = !DILocation(line: 604, column: 15, scope: !1720)
!1722 = !DILocation(line: 604, column: 13, scope: !1720, atomGroup: 15, atomRank: 2)
!1723 = !DILocation(line: 604, column: 13, scope: !1720, atomGroup: 15, atomRank: 1)
!1724 = !DILocation(line: 605, column: 39, scope: !1725)
!1725 = distinct !DILexicalBlock(scope: !1720, file: !2, line: 604, column: 47)
!1726 = !DILocation(line: 605, column: 15, scope: !1725, atomGroup: 16, atomRank: 2)
!1727 = !DILocation(line: 606, column: 5, scope: !1725)
!1728 = !DILocation(line: 607, column: 5, scope: !1643)
!1729 = !DILocation(line: 608, column: 16, scope: !1643)
!1730 = !DILocation(line: 608, column: 16, scope: !1643, atomGroup: 17, atomRank: 2)
!1731 = !DILocation(line: 609, column: 9, scope: !1643)
!1732 = !DILocation(line: 609, column: 28, scope: !1643)
!1733 = !DILocation(line: 609, column: 24, scope: !1643)
!1734 = !DILocation(line: 609, column: 32, scope: !1643)
!1735 = !DILocation(line: 609, column: 51, scope: !1643)
!1736 = !DILocation(line: 609, column: 47, scope: !1643)
!1737 = !DILocation(line: 609, column: 30, scope: !1643, atomGroup: 18, atomRank: 2)
!1738 = !DILocation(line: 610, column: 11, scope: !1643)
!1739 = !DILocation(line: 610, column: 30, scope: !1643)
!1740 = !DILocation(line: 610, column: 26, scope: !1643)
!1741 = !DILocation(line: 610, column: 34, scope: !1643)
!1742 = !DILocation(line: 610, column: 53, scope: !1643)
!1743 = !DILocation(line: 610, column: 49, scope: !1643)
!1744 = !DILocation(line: 610, column: 32, scope: !1643)
!1745 = !DILocation(line: 610, column: 9, scope: !1643, atomGroup: 19, atomRank: 2)
!1746 = !DILocation(line: 611, column: 23, scope: !1747, atomGroup: 20, atomRank: 2)
!1747 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 611, column: 9)
!1748 = !DILocation(line: 611, column: 23, scope: !1747, atomGroup: 20, atomRank: 1)
!1749 = !DILocation(line: 613, column: 18, scope: !1750, atomGroup: 22, atomRank: 2)
!1750 = distinct !DILexicalBlock(scope: !1747, file: !2, line: 613, column: 16)
!1751 = !DILocation(line: 613, column: 18, scope: !1750, atomGroup: 22, atomRank: 1)
!1752 = !DILocation(line: 615, column: 5, scope: !1753)
!1753 = distinct !DILexicalBlock(scope: !1750, file: !2, line: 613, column: 38)
!1754 = !DILocation(line: 616, column: 23, scope: !1755, atomGroup: 24, atomRank: 2)
!1755 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 616, column: 9)
!1756 = !DILocation(line: 616, column: 23, scope: !1755, atomGroup: 24, atomRank: 1)
!1757 = !DILocation(line: 618, column: 18, scope: !1758, atomGroup: 26, atomRank: 2)
!1758 = distinct !DILexicalBlock(scope: !1755, file: !2, line: 618, column: 16)
!1759 = !DILocation(line: 618, column: 18, scope: !1758, atomGroup: 26, atomRank: 1)
!1760 = !DILocation(line: 620, column: 5, scope: !1761)
!1761 = distinct !DILexicalBlock(scope: !1758, file: !2, line: 618, column: 38)
!1762 = !DILocation(line: 621, column: 31, scope: !1763)
!1763 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 621, column: 9)
!1764 = !DILocation(line: 621, column: 9, scope: !1763)
!1765 = !DILocation(line: 621, column: 9, scope: !1763, atomGroup: 28, atomRank: 2)
!1766 = !DILocation(line: 621, column: 38, scope: !1763, atomGroup: 28, atomRank: 1)
!1767 = !DILocation(line: 626, column: 14, scope: !1768, atomGroup: 32, atomRank: 2)
!1768 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 626, column: 9)
!1769 = !DILocation(line: 626, column: 14, scope: !1768, atomGroup: 32, atomRank: 1)
!1770 = !DILocation(line: 627, column: 16, scope: !1771, atomGroup: 33, atomRank: 2)
!1771 = distinct !DILexicalBlock(scope: !1772, file: !2, line: 627, column: 13)
!1772 = distinct !DILexicalBlock(scope: !1768, file: !2, line: 626, column: 20)
!1773 = !DILocation(line: 627, column: 16, scope: !1771, atomGroup: 33, atomRank: 1)
!1774 = !DILocation(line: 628, column: 21, scope: !1775, atomGroup: 34, atomRank: 2)
!1775 = distinct !DILexicalBlock(scope: !1776, file: !2, line: 628, column: 17)
!1776 = distinct !DILexicalBlock(scope: !1771, file: !2, line: 627, column: 36)
!1777 = !DILocation(line: 628, column: 26, scope: !1775, atomGroup: 34, atomRank: 1)
!1778 = !DILocation(line: 628, column: 35, scope: !1775)
!1779 = !DILocation(line: 628, column: 43, scope: !1775)
!1780 = !DILocation(line: 628, column: 37, scope: !1775, atomGroup: 35, atomRank: 2)
!1781 = !DILocation(line: 628, column: 26, scope: !1775, atomGroup: 35, atomRank: 1)
!1782 = !DILocation(line: 629, column: 22, scope: !1783, atomGroup: 36, atomRank: 2)
!1783 = distinct !DILexicalBlock(scope: !1775, file: !2, line: 628, column: 47)
!1784 = !DILocation(line: 630, column: 13, scope: !1783)
!1785 = !DILocation(line: 631, column: 34, scope: !1786, atomGroup: 37, atomRank: 2)
!1786 = distinct !DILexicalBlock(scope: !1771, file: !2, line: 631, column: 20)
!1787 = !DILocation(line: 631, column: 34, scope: !1786, atomGroup: 37, atomRank: 1)
!1788 = !DILocation(line: 632, column: 18, scope: !1789, atomGroup: 38, atomRank: 2)
!1789 = distinct !DILexicalBlock(scope: !1786, file: !2, line: 631, column: 40)
!1790 = !DILocation(line: 633, column: 9, scope: !1789)
!1791 = !DILocation(line: 635, column: 9, scope: !1792)
!1792 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 635, column: 9)
!1793 = !DILocation(line: 635, column: 16, scope: !1792)
!1794 = !DILocation(line: 635, column: 16, scope: !1792, atomGroup: 39, atomRank: 2)
!1795 = !DILocation(line: 635, column: 16, scope: !1792, atomGroup: 39, atomRank: 1)
!1796 = !DILocation(line: 643, column: 34, scope: !1797)
!1797 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 643, column: 9)
!1798 = !DILocation(line: 643, column: 9, scope: !1797)
!1799 = !DILocation(line: 643, column: 9, scope: !1797, atomGroup: 44, atomRank: 2)
!1800 = !DILocation(line: 643, column: 41, scope: !1797, atomGroup: 44, atomRank: 1)
!1801 = !DILocation(line: 643, column: 83, scope: !1797)
!1802 = !DILocation(line: 643, column: 68, scope: !1797)
!1803 = !DILocation(line: 643, column: 45, scope: !1797)
!1804 = !DILocation(line: 643, column: 45, scope: !1797, atomGroup: 45, atomRank: 2)
!1805 = !DILocation(line: 643, column: 41, scope: !1797, atomGroup: 45, atomRank: 1)
!1806 = !DILocation(line: 644, column: 17, scope: !1807)
!1807 = distinct !DILexicalBlock(scope: !1808, file: !2, line: 644, column: 13)
!1808 = distinct !DILexicalBlock(scope: !1797, file: !2, line: 643, column: 93)
!1809 = !DILocation(line: 644, column: 25, scope: !1807)
!1810 = !DILocation(line: 644, column: 19, scope: !1807, atomGroup: 46, atomRank: 2)
!1811 = !DILocation(line: 644, column: 19, scope: !1807, atomGroup: 46, atomRank: 1)
!1812 = !DILocation(line: 646, column: 9, scope: !1813)
!1813 = distinct !DILexicalBlock(scope: !1807, file: !2, line: 644, column: 28)
!1814 = !DILocation(line: 648, column: 15, scope: !1815)
!1815 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 648, column: 9)
!1816 = !DILocation(line: 648, column: 13, scope: !1815, atomGroup: 48, atomRank: 2)
!1817 = !DILocation(line: 648, column: 26, scope: !1815, atomGroup: 48, atomRank: 1)
!1818 = !DILocation(line: 648, column: 50, scope: !1815)
!1819 = !DILocation(line: 648, column: 55, scope: !1815, atomGroup: 50, atomRank: 2)
!1820 = !DILocation(line: 648, column: 39, scope: !1815, atomGroup: 50, atomRank: 1)
!1821 = !DILocation(line: 650, column: 14, scope: !1822, atomGroup: 52, atomRank: 2)
!1822 = distinct !DILexicalBlock(scope: !1815, file: !2, line: 648, column: 60)
!1823 = !DILocation(line: 652, column: 5, scope: !1822)
!1824 = !DILocation(line: 653, column: 31, scope: !1825)
!1825 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 653, column: 9)
!1826 = !DILocation(line: 653, column: 9, scope: !1825)
!1827 = !DILocation(line: 653, column: 9, scope: !1825, atomGroup: 54, atomRank: 2)
!1828 = !DILocation(line: 653, column: 9, scope: !1825, atomGroup: 54, atomRank: 1)
!1829 = !DILocation(line: 655, column: 25, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1831, file: !2, line: 655, column: 17)
!1831 = distinct !DILexicalBlock(scope: !1832, file: !2, line: 654, column: 31)
!1832 = distinct !DILexicalBlock(scope: !1833, file: !2, line: 654, column: 13)
!1833 = distinct !DILexicalBlock(scope: !1825, file: !2, line: 653, column: 39)
!1834 = !DILocation(line: 655, column: 30, scope: !1830, atomGroup: 56, atomRank: 2)
!1835 = !DILocation(line: 655, column: 30, scope: !1830, atomGroup: 56, atomRank: 1)
!1836 = !DILocation(line: 658, column: 18, scope: !1837, atomGroup: 58, atomRank: 1)
!1837 = distinct !DILexicalBlock(scope: !1831, file: !2, line: 658, column: 17)
!1838 = !DILocation(line: 658, column: 44, scope: !1837, atomGroup: 59, atomRank: 1)
!1839 = !DILocation(line: 658, column: 41, scope: !1837, atomGroup: 60, atomRank: 2)
!1840 = !DILocation(line: 658, column: 41, scope: !1837, atomGroup: 60, atomRank: 1)
!1841 = !DILocation(line: 640, column: 13, scope: !1842, atomGroup: 42, atomRank: 2)
!1842 = distinct !DILexicalBlock(scope: !1643, file: !2, line: 640, column: 9)
!1843 = !DILocation(line: 640, column: 13, scope: !1842, atomGroup: 42, atomRank: 1)
!1844 = !DILocation(line: 665, column: 5, scope: !1643)
!1845 = !DILocation(line: 666, column: 1, scope: !1643)
!1846 = !DILocation(line: 666, column: 1, scope: !1643, atomGroup: 63, atomRank: 1)
!1847 = !DISubprogram(name: "BtlChar_Get", scope: !2, file: !2, line: 61, type: !1848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1848 = !DISubroutineType(types: !1849)
!1849 = !{!1850, !16}
!1850 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1661, size: 64)
!1851 = !DISubprogram(name: "BtlCharApi_TestFlag0F", scope: !2, file: !2, line: 72, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1852 = !DISubprogram(name: "Mathf_Cos", scope: !2, file: !2, line: 56, type: !1853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1853 = !DISubroutineType(types: !1854)
!1854 = !{!24, !24}
!1855 = !DISubprogram(name: "Mathf_Sin", scope: !2, file: !2, line: 57, type: !1853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1856 = !DISubprogram(name: "BtlCharApi_IsClose", scope: !2, file: !2, line: 71, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1857 = !DISubprogram(name: "BtlAiPad_Set", scope: !2, file: !2, line: 97, type: !1858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1858 = !DISubroutineType(types: !1859)
!1859 = !{null, !424, !16, !16, !16, !964, !24, !24}
!1860 = distinct !DISubprogram(name: "BtlAiMove_Hold", scope: !2, file: !2, line: 670, type: !422, scopeLine: 670, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1861, keyInstructions: true)
!1861 = !{!1862, !1863, !1864, !1865, !1866, !1867, !1868, !1869, !1870}
!1862 = !DILocalVariable(name: "s", arg: 1, scope: !1860, file: !2, line: 670, type: !424)
!1863 = !DILocalVariable(name: "m", scope: !1860, file: !2, line: 671, type: !1162)
!1864 = !DILocalVariable(name: "act", scope: !1860, file: !2, line: 672, type: !1160)
!1865 = !DILocalVariable(name: "y", scope: !1860, file: !2, line: 673, type: !24)
!1866 = !DILocalVariable(name: "x", scope: !1860, file: !2, line: 674, type: !24)
!1867 = !DILocalVariable(name: "tbl", scope: !1860, file: !2, line: 675, type: !314)
!1868 = !DILocalVariable(name: "hold", scope: !1860, file: !2, line: 676, type: !16)
!1869 = !DILocalVariable(name: "cls", scope: !1860, file: !2, line: 677, type: !16)
!1870 = !DILocalVariable(name: "state", scope: !1860, file: !2, line: 678, type: !16)
!1871 = !DILocation(line: 0, scope: !1860)
!1872 = !DILocation(line: 671, column: 44, scope: !1860, atomGroup: 1, atomRank: 3)
!1873 = !DILocation(line: 671, column: 40, scope: !1860, atomGroup: 1, atomRank: 2)
!1874 = !DILocation(line: 672, column: 41, scope: !1860, atomGroup: 2, atomRank: 3)
!1875 = !DILocation(line: 672, column: 37, scope: !1860, atomGroup: 2, atomRank: 2)
!1876 = !DILocation(line: 675, column: 42, scope: !1860)
!1877 = !DILocation(line: 675, column: 50, scope: !1860)
!1878 = !DILocation(line: 675, column: 56, scope: !1860)
!1879 = !DILocation(line: 675, column: 56, scope: !1860, atomGroup: 4, atomRank: 2)
!1880 = !DILocation(line: 678, column: 41, scope: !1860)
!1881 = !DILocation(line: 678, column: 17, scope: !1860, atomGroup: 5, atomRank: 2)
!1882 = !DILocation(line: 681, column: 12, scope: !1883)
!1883 = distinct !DILexicalBlock(scope: !1860, file: !2, line: 681, column: 9)
!1884 = !DILocation(line: 681, column: 17, scope: !1883, atomGroup: 7, atomRank: 2)
!1885 = !DILocation(line: 681, column: 17, scope: !1883, atomGroup: 7, atomRank: 1)
!1886 = !DILocation(line: 684, column: 14, scope: !1887)
!1887 = distinct !DILexicalBlock(scope: !1860, file: !2, line: 684, column: 9)
!1888 = !DILocation(line: 684, column: 20, scope: !1887, atomGroup: 9, atomRank: 1)
!1889 = !DILocation(line: 687, column: 16, scope: !1860)
!1890 = !DILocation(line: 687, column: 11, scope: !1860)
!1891 = !DILocation(line: 687, column: 11, scope: !1860, atomGroup: 11, atomRank: 3)
!1892 = !DILocation(line: 689, column: 13, scope: !1893, atomGroup: 13, atomRank: 2)
!1893 = distinct !DILexicalBlock(scope: !1860, file: !2, line: 689, column: 9)
!1894 = !DILocation(line: 689, column: 13, scope: !1893, atomGroup: 13, atomRank: 1)
!1895 = !DILocation(line: 692, column: 5, scope: !1860)
!1896 = !DILocation(line: 693, column: 1, scope: !1860, atomGroup: 15, atomRank: 1)
!1897 = distinct !DISubprogram(name: "BtlAiMove_Init", scope: !2, file: !2, line: 696, type: !422, scopeLine: 696, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1898, keyInstructions: true)
!1898 = !{!1899}
!1899 = !DILocalVariable(name: "s", arg: 1, scope: !1897, file: !2, line: 696, type: !424)
!1900 = !DILocation(line: 0, scope: !1897)
!1901 = !DILocation(line: 697, column: 12, scope: !1897)
!1902 = !DILocation(line: 697, column: 18, scope: !1897, atomGroup: 1, atomRank: 1)
!1903 = !DILocation(line: 698, column: 5, scope: !1897)
!1904 = !DILocation(line: 699, column: 1, scope: !1897, atomGroup: 2, atomRank: 1)
!1905 = distinct !DISubprogram(name: "BtlAiMove_Start", scope: !2, file: !2, line: 702, type: !422, scopeLine: 702, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1906, keyInstructions: true)
!1906 = !{!1907, !1908, !1909, !1910, !1912, !1913}
!1907 = !DILocalVariable(name: "s", arg: 1, scope: !1905, file: !2, line: 702, type: !424)
!1908 = !DILocalVariable(name: "act", scope: !1905, file: !2, line: 703, type: !1160)
!1909 = !DILocalVariable(name: "m", scope: !1905, file: !2, line: 704, type: !1162)
!1910 = !DILocalVariable(name: "e", scope: !1905, file: !2, line: 705, type: !1911)
!1911 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 32)
!1912 = !DILocalVariable(name: "v", scope: !1905, file: !2, line: 706, type: !16)
!1913 = !DILabel(scope: !1914, name: "set", file: !2, line: 714, column: 5)
!1914 = distinct !DILexicalBlock(scope: !1915, file: !2, line: 713, column: 17)
!1915 = distinct !DILexicalBlock(scope: !1905, file: !2, line: 713, column: 9)
!1916 = !DILocation(line: 0, scope: !1905)
!1917 = !DILocation(line: 703, column: 41, scope: !1905, atomGroup: 1, atomRank: 3)
!1918 = !DILocation(line: 703, column: 37, scope: !1905, atomGroup: 1, atomRank: 2)
!1919 = !DILocation(line: 704, column: 44, scope: !1905, atomGroup: 2, atomRank: 3)
!1920 = !DILocation(line: 704, column: 40, scope: !1905, atomGroup: 2, atomRank: 2)
!1921 = !DILocation(line: 705, column: 57, scope: !1905)
!1922 = !DILocation(line: 705, column: 41, scope: !1905, atomGroup: 3, atomRank: 2)
!1923 = !DILocation(line: 708, column: 26, scope: !1905)
!1924 = !DILocalVariable(name: "a", arg: 1, scope: !1925, file: !2, line: 101, type: !16)
!1925 = distinct !DISubprogram(name: "BtlAiMove_Div", scope: !2, file: !2, line: 101, type: !459, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1926, keyInstructions: true)
!1926 = !{!1924, !1927}
!1927 = !DILocalVariable(name: "b", arg: 2, scope: !1925, file: !2, line: 101, type: !16)
!1928 = !DILocation(line: 0, scope: !1925, inlinedAt: !1929)
!1929 = distinct !DILocation(line: 708, column: 9, scope: !1905)
!1930 = !DILocation(line: 102, column: 14, scope: !1925, inlinedAt: !1929, atomGroup: 1, atomRank: 2)
!1931 = !DILocation(line: 709, column: 24, scope: !1905)
!1932 = !DILocation(line: 709, column: 5, scope: !1905)
!1933 = !DILocation(line: 710, column: 11, scope: !1934, atomGroup: 5, atomRank: 1)
!1934 = distinct !DILexicalBlock(scope: !1905, file: !2, line: 710, column: 9)
!1935 = !DILocation(line: 719, column: 38, scope: !1905)
!1936 = !DILocation(line: 714, column: 5, scope: !1914)
!1937 = !DILocation(line: 715, column: 17, scope: !1914, atomGroup: 8, atomRank: 1)
!1938 = !DILocation(line: 716, column: 5, scope: !1914)
!1939 = !DILocation(line: 717, column: 26, scope: !1905)
!1940 = !DILocalVariable(name: "a", arg: 1, scope: !1941, file: !2, line: 105, type: !16)
!1941 = distinct !DISubprogram(name: "BtlAiMove_Mod", scope: !2, file: !2, line: 105, type: !459, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1942, keyInstructions: true)
!1942 = !{!1940, !1943}
!1943 = !DILocalVariable(name: "b", arg: 2, scope: !1941, file: !2, line: 105, type: !16)
!1944 = !DILocation(line: 0, scope: !1941, inlinedAt: !1945)
!1945 = distinct !DILocation(line: 717, column: 9, scope: !1905)
!1946 = !DILocation(line: 106, column: 14, scope: !1941, inlinedAt: !1945, atomGroup: 1, atomRank: 2)
!1947 = !DILocation(line: 718, column: 8, scope: !1905)
!1948 = !DILocation(line: 718, column: 13, scope: !1905, atomGroup: 10, atomRank: 1)
!1949 = !DILocation(line: 719, column: 14, scope: !1905, atomGroup: 11, atomRank: 2)
!1950 = !DILocation(line: 719, column: 8, scope: !1905)
!1951 = !DILocation(line: 719, column: 12, scope: !1905, atomGroup: 11, atomRank: 1)
!1952 = !DILocation(line: 720, column: 17, scope: !1905)
!1953 = !DILocation(line: 720, column: 25, scope: !1905)
!1954 = !DILocation(line: 720, column: 25, scope: !1905, atomGroup: 12, atomRank: 2)
!1955 = !DILocation(line: 720, column: 8, scope: !1905)
!1956 = !DILocation(line: 720, column: 15, scope: !1905, atomGroup: 12, atomRank: 1)
!1957 = !DILocation(line: 721, column: 16, scope: !1905)
!1958 = !DILocation(line: 721, column: 16, scope: !1905, atomGroup: 13, atomRank: 2)
!1959 = !DILocation(line: 721, column: 16, scope: !1905, atomGroup: 13, atomRank: 1)
!1960 = !DILocation(line: 722, column: 8, scope: !1905)
!1961 = !DILocation(line: 722, column: 19, scope: !1905, atomGroup: 14, atomRank: 1)
!1962 = !DILocation(line: 723, column: 5, scope: !1905)
!1963 = !DILocation(line: 724, column: 10, scope: !1905)
!1964 = !DILocation(line: 724, column: 16, scope: !1905, atomGroup: 15, atomRank: 1)
!1965 = !DILocation(line: 725, column: 5, scope: !1905)
!1966 = !DILocation(line: 726, column: 1, scope: !1905, atomGroup: 16, atomRank: 1)
!1967 = !DISubprogram(name: "BtlAiPad_Clear", scope: !2, file: !2, line: 92, type: !1968, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1968 = !DISubroutineType(types: !1969)
!1969 = !{null, !1970, !16}
!1970 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!1971 = distinct !DISubprogram(name: "BtlAiMove_Run", scope: !2, file: !2, line: 730, type: !422, scopeLine: 730, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !1972, keyInstructions: true)
!1972 = !{!1973, !1974, !1975, !1976}
!1973 = !DILocalVariable(name: "s", arg: 1, scope: !1971, file: !2, line: 730, type: !424)
!1974 = !DILocalVariable(name: "m", scope: !1971, file: !2, line: 731, type: !1162)
!1975 = !DILocalVariable(name: "act", scope: !1971, file: !2, line: 732, type: !1160)
!1976 = !DILocalVariable(name: "path", scope: !1971, file: !2, line: 733, type: !1404)
!1977 = !DILocation(line: 0, scope: !1971)
!1978 = !DILocation(line: 731, column: 44, scope: !1971, atomGroup: 1, atomRank: 3)
!1979 = !DILocation(line: 731, column: 40, scope: !1971, atomGroup: 1, atomRank: 2)
!1980 = !DILocation(line: 732, column: 41, scope: !1971, atomGroup: 2, atomRank: 3)
!1981 = !DILocation(line: 732, column: 37, scope: !1971, atomGroup: 2, atomRank: 2)
!1982 = !DILocation(line: 735, column: 13, scope: !1971, atomGroup: 4, atomRank: 2)
!1983 = !DILocation(line: 735, column: 5, scope: !1971, atomGroup: 4, atomRank: 1)
!1984 = !DILocation(line: 737, column: 9, scope: !1985)
!1985 = distinct !DILexicalBlock(scope: !1971, file: !2, line: 735, column: 33)
!1986 = !DILocation(line: 738, column: 14, scope: !1985)
!1987 = !DILocation(line: 738, column: 20, scope: !1985, atomGroup: 5, atomRank: 1)
!1988 = !DILocation(line: 739, column: 9, scope: !1985, atomGroup: 6, atomRank: 1)
!1989 = !DILocation(line: 741, column: 14, scope: !1985)
!1990 = !DILocation(line: 741, column: 20, scope: !1985, atomGroup: 7, atomRank: 1)
!1991 = !DILocation(line: 742, column: 9, scope: !1985, atomGroup: 8, atomRank: 1)
!1992 = !DILocation(line: 744, column: 20, scope: !1985)
!1993 = !DILocation(line: 744, column: 20, scope: !1985, atomGroup: 9, atomRank: 2)
!1994 = !DILocation(line: 744, column: 20, scope: !1985, atomGroup: 9, atomRank: 1)
!1995 = !DILocation(line: 745, column: 28, scope: !1985)
!1996 = !DILocation(line: 745, column: 9, scope: !1985)
!1997 = !DILocation(line: 746, column: 16, scope: !1998)
!1998 = distinct !DILexicalBlock(scope: !1985, file: !2, line: 746, column: 13)
!1999 = !DILocation(line: 746, column: 21, scope: !1998, atomGroup: 10, atomRank: 2)
!2000 = !DILocation(line: 746, column: 21, scope: !1998, atomGroup: 10, atomRank: 1)
!2001 = !DILocation(line: 0, scope: !1860, inlinedAt: !2002)
!2002 = distinct !DILocation(line: 747, column: 13, scope: !2003)
!2003 = distinct !DILexicalBlock(scope: !1998, file: !2, line: 746, column: 27)
!2004 = !DILocation(line: 675, column: 42, scope: !1860, inlinedAt: !2002)
!2005 = !DILocation(line: 675, column: 50, scope: !1860, inlinedAt: !2002)
!2006 = !DILocation(line: 675, column: 56, scope: !1860, inlinedAt: !2002)
!2007 = !DILocation(line: 675, column: 56, scope: !1860, inlinedAt: !2002, atomGroup: 4, atomRank: 2)
!2008 = !DILocation(line: 678, column: 41, scope: !1860, inlinedAt: !2002)
!2009 = !DILocation(line: 678, column: 17, scope: !1860, inlinedAt: !2002, atomGroup: 5, atomRank: 2)
!2010 = !DILocation(line: 681, column: 12, scope: !1883, inlinedAt: !2002)
!2011 = !DILocation(line: 681, column: 17, scope: !1883, inlinedAt: !2002, atomGroup: 7, atomRank: 2)
!2012 = !DILocation(line: 681, column: 17, scope: !1883, inlinedAt: !2002, atomGroup: 7, atomRank: 1)
!2013 = !DILocation(line: 684, column: 14, scope: !1887, inlinedAt: !2002)
!2014 = !DILocation(line: 684, column: 20, scope: !1887, inlinedAt: !2002, atomGroup: 9, atomRank: 1)
!2015 = !DILocation(line: 687, column: 16, scope: !1860, inlinedAt: !2002)
!2016 = !DILocation(line: 687, column: 11, scope: !1860, inlinedAt: !2002)
!2017 = !DILocation(line: 687, column: 11, scope: !1860, inlinedAt: !2002, atomGroup: 11, atomRank: 3)
!2018 = !DILocation(line: 689, column: 13, scope: !1893, inlinedAt: !2002, atomGroup: 13, atomRank: 2)
!2019 = !DILocation(line: 689, column: 13, scope: !1893, inlinedAt: !2002, atomGroup: 13, atomRank: 1)
!2020 = !DILocation(line: 692, column: 5, scope: !1860, inlinedAt: !2002)
!2021 = !DILocation(line: 748, column: 9, scope: !2003)
!2022 = !DILocation(line: 749, column: 36, scope: !2023)
!2023 = distinct !DILexicalBlock(scope: !1998, file: !2, line: 748, column: 16)
!2024 = !DILocation(line: 749, column: 32, scope: !2023)
!2025 = !DILocation(line: 749, column: 13, scope: !2023)
!2026 = !DILocation(line: 733, column: 52, scope: !1971, atomGroup: 3, atomRank: 3)
!2027 = !DILocation(line: 733, column: 43, scope: !1971, atomGroup: 3, atomRank: 2)
!2028 = !DILocation(line: 753, column: 20, scope: !1985)
!2029 = !DILocation(line: 753, column: 20, scope: !1985, atomGroup: 12, atomRank: 2)
!2030 = !DILocation(line: 753, column: 20, scope: !1985, atomGroup: 12, atomRank: 1)
!2031 = !DILocation(line: 754, column: 73, scope: !1985)
!2032 = !DILocation(line: 754, column: 57, scope: !1985)
!2033 = !DILocation(line: 754, column: 28, scope: !1985)
!2034 = !DILocation(line: 754, column: 9, scope: !1985)
!2035 = !DILocation(line: 755, column: 9, scope: !1985, atomGroup: 13, atomRank: 1)
!2036 = !DILocation(line: 757, column: 9, scope: !1985)
!2037 = !DILocation(line: 758, column: 9, scope: !1985, atomGroup: 14, atomRank: 1)
!2038 = !DILocation(line: 760, column: 12, scope: !2039)
!2039 = distinct !DILexicalBlock(scope: !1971, file: !2, line: 760, column: 9)
!2040 = !DILocation(line: 760, column: 18, scope: !2039)
!2041 = !DILocation(line: 760, column: 18, scope: !2039, atomGroup: 15, atomRank: 2)
!2042 = !DILocation(line: 760, column: 18, scope: !2039, atomGroup: 15, atomRank: 1)
!2043 = !DILocation(line: 761, column: 14, scope: !2044)
!2044 = distinct !DILexicalBlock(scope: !2039, file: !2, line: 760, column: 23)
!2045 = !DILocation(line: 761, column: 20, scope: !2044, atomGroup: 16, atomRank: 1)
!2046 = !DILocation(line: 762, column: 18, scope: !2044)
!2047 = !DILocation(line: 762, column: 18, scope: !2044, atomGroup: 17, atomRank: 2)
!2048 = !DILocation(line: 762, column: 18, scope: !2044, atomGroup: 17, atomRank: 1)
!2049 = !DILocation(line: 763, column: 5, scope: !2044)
!2050 = !DILocation(line: 764, column: 14, scope: !2051)
!2051 = distinct !DILexicalBlock(scope: !1971, file: !2, line: 764, column: 9)
!2052 = !DILocation(line: 764, column: 9, scope: !2051)
!2053 = !DILocation(line: 764, column: 9, scope: !2051, atomGroup: 18, atomRank: 2)
!2054 = !DILocation(line: 764, column: 9, scope: !2051, atomGroup: 18, atomRank: 1)
!2055 = !DILocation(line: 764, column: 25, scope: !2051, atomGroup: 19, atomRank: 2)
!2056 = !DILocation(line: 764, column: 25, scope: !2051, atomGroup: 19, atomRank: 1)
!2057 = !DILocation(line: 765, column: 14, scope: !2058)
!2058 = distinct !DILexicalBlock(scope: !2051, file: !2, line: 764, column: 31)
!2059 = !DILocation(line: 765, column: 20, scope: !2058, atomGroup: 20, atomRank: 1)
!2060 = !DILocation(line: 766, column: 5, scope: !2058)
!2061 = !DILocation(line: 767, column: 12, scope: !2062)
!2062 = distinct !DILexicalBlock(scope: !1971, file: !2, line: 767, column: 9)
!2063 = !DILocation(line: 767, column: 17, scope: !2062, atomGroup: 21, atomRank: 2)
!2064 = !DILocation(line: 767, column: 17, scope: !2062, atomGroup: 21, atomRank: 1)
!2065 = !DILocation(line: 768, column: 13, scope: !2066)
!2066 = distinct !DILexicalBlock(scope: !2067, file: !2, line: 768, column: 13)
!2067 = distinct !DILexicalBlock(scope: !2062, file: !2, line: 767, column: 23)
!2068 = !DILocation(line: 768, column: 21, scope: !2066)
!2069 = !DILocation(line: 768, column: 28, scope: !2066)
!2070 = !DILocation(line: 768, column: 26, scope: !2066, atomGroup: 22, atomRank: 2)
!2071 = !DILocation(line: 768, column: 26, scope: !2066, atomGroup: 22, atomRank: 1)
!2072 = !DILocation(line: 769, column: 18, scope: !2073)
!2073 = distinct !DILexicalBlock(scope: !2066, file: !2, line: 768, column: 40)
!2074 = !DILocation(line: 769, column: 24, scope: !2073, atomGroup: 23, atomRank: 1)
!2075 = !DILocation(line: 770, column: 9, scope: !2073)
!2076 = !DILocation(line: 772, column: 1, scope: !1971, atomGroup: 24, atomRank: 1)
!2077 = distinct !DISubprogram(name: "BtlAiMove_End", scope: !2, file: !2, line: 776, type: !422, scopeLine: 776, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2078, keyInstructions: true)
!2078 = !{!2079, !2080, !2081, !2082, !2083}
!2079 = !DILocalVariable(name: "s", arg: 1, scope: !2077, file: !2, line: 776, type: !424)
!2080 = !DILocalVariable(name: "act", scope: !2077, file: !2, line: 777, type: !1160)
!2081 = !DILocalVariable(name: "tbl", scope: !2077, file: !2, line: 778, type: !314)
!2082 = !DILocalVariable(name: "state", scope: !2077, file: !2, line: 779, type: !16)
!2083 = !DILocalVariable(name: "cls", scope: !2077, file: !2, line: 780, type: !16)
!2084 = !DILocation(line: 0, scope: !2077)
!2085 = !DILocation(line: 777, column: 41, scope: !2077, atomGroup: 1, atomRank: 3)
!2086 = !DILocation(line: 777, column: 37, scope: !2077, atomGroup: 1, atomRank: 2)
!2087 = !DILocation(line: 778, column: 42, scope: !2077)
!2088 = !DILocation(line: 778, column: 50, scope: !2077)
!2089 = !DILocation(line: 778, column: 56, scope: !2077)
!2090 = !DILocation(line: 778, column: 56, scope: !2077, atomGroup: 2, atomRank: 2)
!2091 = !DILocation(line: 779, column: 41, scope: !2077)
!2092 = !DILocation(line: 779, column: 17, scope: !2077, atomGroup: 3, atomRank: 2)
!2093 = !DILocation(line: 780, column: 20, scope: !2077)
!2094 = !DILocation(line: 780, column: 15, scope: !2077)
!2095 = !DILocation(line: 780, column: 15, scope: !2077, atomGroup: 4, atomRank: 3)
!2096 = !DILocation(line: 782, column: 24, scope: !2077)
!2097 = !DILocation(line: 782, column: 5, scope: !2077)
!2098 = !DILocation(line: 783, column: 13, scope: !2099, atomGroup: 5, atomRank: 2)
!2099 = distinct !DILexicalBlock(scope: !2077, file: !2, line: 783, column: 9)
!2100 = !DILocation(line: 783, column: 13, scope: !2099, atomGroup: 5, atomRank: 1)
!2101 = !DILocation(line: 784, column: 9, scope: !2102)
!2102 = distinct !DILexicalBlock(scope: !2099, file: !2, line: 783, column: 20)
!2103 = !DILocation(line: 785, column: 5, scope: !2102)
!2104 = !DILocation(line: 786, column: 21, scope: !2105)
!2105 = distinct !DILexicalBlock(scope: !2077, file: !2, line: 786, column: 9)
!2106 = !DILocation(line: 786, column: 29, scope: !2105, atomGroup: 6, atomRank: 2)
!2107 = !DILocation(line: 786, column: 29, scope: !2105, atomGroup: 6, atomRank: 1)
!2108 = !DILocation(line: 787, column: 9, scope: !2109)
!2109 = distinct !DILexicalBlock(scope: !2105, file: !2, line: 786, column: 34)
!2110 = !DILocation(line: 788, column: 5, scope: !2109)
!2111 = !DILocation(line: 789, column: 13, scope: !2112, atomGroup: 7, atomRank: 2)
!2112 = distinct !DILexicalBlock(scope: !2077, file: !2, line: 789, column: 9)
!2113 = !DILocation(line: 789, column: 13, scope: !2112, atomGroup: 7, atomRank: 1)
!2114 = !DILocation(line: 790, column: 14, scope: !2115)
!2115 = distinct !DILexicalBlock(scope: !2112, file: !2, line: 789, column: 19)
!2116 = !DILocation(line: 790, column: 19, scope: !2115)
!2117 = !DILocation(line: 790, column: 19, scope: !2115, atomGroup: 8, atomRank: 2)
!2118 = !DILocation(line: 790, column: 19, scope: !2115, atomGroup: 8, atomRank: 1)
!2119 = !DILocation(line: 791, column: 5, scope: !2115)
!2120 = !DILocation(line: 792, column: 1, scope: !2077, atomGroup: 9, atomRank: 1)
!2121 = distinct !DISubprogram(name: "Port_StoryAiAudit", scope: !2, file: !2, line: 795, type: !2122, scopeLine: 795, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !7, retainedNodes: !2124, keyInstructions: true)
!2122 = !DISubroutineType(types: !2123)
!2123 = !{null, !17, !17, !17}
!2124 = !{!2125, !2126, !2127, !2128, !2129, !2131, !2132, !2133, !2134, !2135, !2136, !2137, !2138, !2139, !2140, !2141, !2142, !2144}
!2125 = !DILocalVariable(name: "actor", arg: 1, scope: !2121, file: !2, line: 795, type: !17)
!2126 = !DILocalVariable(name: "chapter", arg: 2, scope: !2121, file: !2, line: 795, type: !17)
!2127 = !DILocalVariable(name: "event", arg: 3, scope: !2121, file: !2, line: 795, type: !17)
!2128 = !DILocalVariable(name: "w", scope: !2121, file: !2, line: 796, type: !51)
!2129 = !DILocalVariable(name: "__r2l9", scope: !2130, file: !2, line: 798, type: !14)
!2130 = distinct !DILexicalBlock(scope: !2121, file: !2, line: 798, column: 3)
!2131 = !DILocalVariable(name: "__r2l10", scope: !2130, file: !2, line: 798, type: !16)
!2132 = !DILocalVariable(name: "__r2l11", scope: !2130, file: !2, line: 798, type: !16)
!2133 = !DILocalVariable(name: "__r2l12", scope: !2130, file: !2, line: 798, type: !16)
!2134 = !DILocalVariable(name: "__r2l13", scope: !2130, file: !2, line: 798, type: !16)
!2135 = !DILocalVariable(name: "__r2l14", scope: !2130, file: !2, line: 798, type: !16)
!2136 = !DILocalVariable(name: "__r2l15", scope: !2130, file: !2, line: 798, type: !16)
!2137 = !DILocalVariable(name: "__r2l16", scope: !2130, file: !2, line: 798, type: !16)
!2138 = !DILocalVariable(name: "__r2l17", scope: !2130, file: !2, line: 798, type: !17)
!2139 = !DILocalVariable(name: "__r2l18", scope: !2130, file: !2, line: 798, type: !17)
!2140 = !DILocalVariable(name: "__r2l19", scope: !2130, file: !2, line: 798, type: !17)
!2141 = !DILocalVariable(name: "__r2l20", scope: !2130, file: !2, line: 798, type: !17)
!2142 = !DILocalVariable(name: "__r2l21", scope: !2130, file: !2, line: 798, type: !2143)
!2143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!2144 = !DILocalVariable(name: "__r2l22", scope: !2130, file: !2, line: 798, type: !2145)
!2145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2146, size: 64)
!2146 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !2147, line: 34, baseType: !2148)
!2147 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!2148 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !2147, line: 24, size: 384, align: 64, elements: !2149)
!2149 = !{!2150, !2151, !2152, !2153, !2154, !2155, !2156, !2157}
!2150 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !2148, file: !2147, line: 25, baseType: !2143, size: 64)
!2151 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !2148, file: !2147, line: 26, baseType: !17, size: 32, offset: 64)
!2152 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !2148, file: !2147, line: 27, baseType: !2143, size: 64, offset: 128)
!2153 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !2148, file: !2147, line: 28, baseType: !17, size: 32, offset: 192)
!2154 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !2148, file: !2147, line: 29, baseType: !17, size: 32, offset: 224)
!2155 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !2148, file: !2147, line: 30, baseType: !17, size: 32, offset: 256)
!2156 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !2148, file: !2147, line: 31, baseType: !17, size: 32, offset: 288)
!2157 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !2148, file: !2147, line: 32, baseType: !2143, size: 64, offset: 320)
!2158 = !DILocation(line: 0, scope: !2121)
!2159 = !DILocation(line: 797, column: 6, scope: !2160)
!2160 = distinct !DILexicalBlock(scope: !2121, file: !2, line: 797, column: 5)
!2161 = !DILocation(line: 797, column: 6, scope: !2160, atomGroup: 1, atomRank: 2)
!2162 = !DILocation(line: 797, column: 12, scope: !2160, atomGroup: 1, atomRank: 1)
!2163 = !DILocation(line: 797, column: 51, scope: !2121)
!2164 = !DILocation(line: 797, column: 43, scope: !2121, atomGroup: 5, atomRank: 2)
!2165 = !DILocation(line: 798, column: 30, scope: !2130)
!2166 = !DILocation(line: 798, column: 34, scope: !2130, atomGroup: 6, atomRank: 2)
!2167 = !DILocation(line: 0, scope: !2130)
!2168 = !DILocation(line: 798, column: 75, scope: !2130)
!2169 = !DILocation(line: 798, column: 75, scope: !2130, atomGroup: 7, atomRank: 2)
!2170 = !DILocation(line: 798, column: 116, scope: !2130)
!2171 = !DILocation(line: 798, column: 116, scope: !2130, atomGroup: 8, atomRank: 2)
!2172 = !DILocation(line: 798, column: 154, scope: !2130)
!2173 = !DILocation(line: 798, column: 154, scope: !2130, atomGroup: 9, atomRank: 2)
!2174 = !DILocation(line: 798, column: 191, scope: !2130)
!2175 = !DILocation(line: 798, column: 191, scope: !2130, atomGroup: 10, atomRank: 2)
!2176 = !DILocation(line: 798, column: 229, scope: !2130)
!2177 = !DILocation(line: 798, column: 229, scope: !2130, atomGroup: 11, atomRank: 2)
!2178 = !DILocation(line: 798, column: 263, scope: !2130)
!2179 = !DILocation(line: 798, column: 263, scope: !2130, atomGroup: 12, atomRank: 2)
!2180 = !DILocation(line: 798, column: 296, scope: !2130)
!2181 = !DILocation(line: 798, column: 296, scope: !2130, atomGroup: 13, atomRank: 2)
!2182 = !DILocation(line: 798, column: 330, scope: !2130)
!2183 = !DILocation(line: 798, column: 335, scope: !2130, atomGroup: 14, atomRank: 3)
!2184 = !DILocation(line: 798, column: 335, scope: !2130, atomGroup: 14, atomRank: 2)
!2185 = !DILocation(line: 798, column: 614, scope: !2130, atomGroup: 19, atomRank: 2)
!2186 = !DILocation(line: 798, column: 636, scope: !2130)
!2187 = !DILocation(line: 799, column: 1, scope: !2121)
!2188 = !DILocation(line: 799, column: 1, scope: !2121, atomGroup: 20, atomRank: 1)
!2189 = !DISubprogram(name: "__acrt_iob_func", scope: !2147, file: !2147, line: 80, type: !2190, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2190 = !DISubroutineType(types: !2191)
!2191 = !{!2145, !15}
!2192 = !DISubprogram(name: "fprintf", scope: !2147, file: !2147, line: 561, type: !2193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2193 = !DISubroutineType(types: !2194)
!2194 = !{!17, !2195, !2196, null}
!2195 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !2145)
!2196 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !2197)
!2197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2198, size: 64)
!2198 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
